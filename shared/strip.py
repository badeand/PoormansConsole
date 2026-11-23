"""
Shared builder for VST3 strips: a ClassicStrip-style Max for Live panel on top of a VST3
plug-in hosted by the vst3host~ external (SSL4KGE, FGStress).

  plugin~ -> vst3host~ "<plug-in>" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> <id>_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> <id>_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set
  PoormansConsole link: live.thisdevice -> init, [r pmc_cmd] -> editor, GR -> pmc_meter

Each strip's other/build_device.py lays out its own panel with a Strip and the
plugin_dial / plugin_button / plugin_enum factories, which map a Live parameter onto a
plug-in parameter through the taper in other/<id>_params.json (tools/build_dump.sh).
The map script's SPEC (one entry per mapped control) is generated into code/<id>_map.js
from other/<id>_map_template.js.
"""
import json, os, re

import m4l


def rgba(h, a=1.0):
    h = h.lstrip("#")
    return [int(h[i:i + 2], 16) / 255.0 for i in (0, 2, 4)] + [a]


# --------------------------------------------------------------- palette (ClassicStrip)
BG = rgba("#2b2e31")
SECTION = rgba("#35393d")
SECTION_BORDER = rgba("#4a4f55")
TEXT = rgba("#e8e6df")
TEXT_DIM = rgba("#a9a8a2")
TICK = rgba("#e0e0db", 0.85)   # knob scale ticks (cs_knob.js reads the dial's tricolor)
CAP = {
    "red": rgba("#c42a2a"), "green": rgba("#2e8a45"), "blue": rgba("#2c5fb0"),
    "black": rgba("#1d1d1f"), "brown": rgba("#6b4a32"), "grey": rgba("#9a9c9e"),
    "white": rgba("#e6e4dc"), "gate": rgba("#3f7d4f"), "orange": rgba("#c8762a"),
    "navy": rgba("#00558a"), "lightblue": rgba("#5fa8dc"),
}
# docs/knob-style-guide.md: a ring round the cap marks a knob's place in the signal path, and
# on dynamics controls the needle's colour marks what it does. cs_knob.js draws the ring from
# the dial's dialcolor, and the needle from its needlecolor on a dark cap or its
# activeneedlecolor on a light one (luminance above 0.55), so the needle always stands out.
RIM = rgba("#202224")                      # no ring: the default dark rim
RING = {"input": rgba("#7f430e"), "output": rgba("#163870"), "mix": rgba("#185727")}
# (on a dark cap, on a light cap)
NEEDLE_DEFAULT = (rgba("#f7f7f2"), rgba("#121214"))
NEEDLE = {"threshold": (rgba("#ff8a7a"), rgba("#8a1408")), "ratio": (rgba("#7fd0ff"), rgba("#0a4a75")),
          "attack": (rgba("#8ee05c"), rgba("#1f5a0a")), "release": (rgba("#ffeb5a"), rgba("#5a4a00"))}
LED = {"red": rgba("#e0362c"), "green": rgba("#35c25a"), "amber": rgba("#e8a81e"),
       "white": rgba("#f0eee6")}
UNIT = {"int": 0, "float": 1, "time": 2, "hz": 3, "db": 4, "pct": 5, "custom": 9}


def profile_roles(profile_id):
    """{longname: {"ring": ..., "needle": ...}} from the knobs of PoormansConsole/profiles/
    <profile_id>.json, so a wrapper's panel marks the same knobs as its console column."""
    path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                        "PoormansConsole", "profiles", profile_id + ".json")
    roles = {}
    for sec in json.load(open(path, encoding="utf-8"))["sections"]:
        for row in sec["rows"]:
            for it in row:
                if it.get("knob") and (it.get("ring") or it.get("needle")):
                    roles[it["knob"]] = {k: it[k] for k in ("ring", "needle") if it.get(k)}
    return roles


def load_params(path):
    """The "params" list of a tools/vst3dump JSON file."""
    return json.load(open(path, encoding="utf-8"))["params"]


# =============================================================== plug-in parameter tapers
# A display string is a number, optionally followed by a unit ("-24.0dB", "50%", "100Hz").
NUM = re.compile(r"^([-+]?\d+(\.\d+)?)\s*(dB|%|Hz|s)?$")


def raw_table(params, index, scale=1.0, inf=None):
    """[(norm, physical)] from the plug-in's own display strings; 'OUT' entries dropped.
    Also returns the display resolution (one step of the last shown digit, scaled)."""
    pts, quantum = [], 1.0
    for v, s in params[index]["display"]:
        s = s.strip()
        m = NUM.match(s)
        if s.lower() in ("∞", "inf") and inf is not None:
            pts.append((v, float(inf)))
        elif m:
            num = m.group(1)
            pts.append((v, float(num) * scale))
            dec = len(num.split(".")[1]) if "." in num else 0
            quantum = min(quantum, 10.0 ** -dec)
    return pts, quantum * scale


def simplify(raw, tol=0.002):
    """Ramer-Douglas-Peucker on (norm, phys/range) – keeps the taper's breakpoints but ignores
    the display strings' rounding (tolerance >= one display step)."""
    pts, quantum = raw
    ys = [p[1] for p in pts]
    rng = (max(ys) - min(ys)) or 1.0
    tol = max(tol, quantum / rng)

    def rdp(a, b):
        (x0, y0), (x1, y1) = pts[a], pts[b]
        worst, wi = 0.0, None
        for i in range(a + 1, b):
            x, y = pts[i]
            yl = y0 + (y1 - y0) * (x - x0) / (x1 - x0)
            d = abs(y - yl) / rng
            if d > worst:
                worst, wi = d, i
        if wi is None or worst <= tol:
            return [a, b]
        left = rdp(a, wi)
        return left[:-1] + rdp(wi, b)

    return [[round(pts[i][0], 5), round(pts[i][1], 4)] for i in rdp(0, len(pts) - 1)]


def norm_to_phys(t, n):
    if n <= t[0][0]:
        return t[0][1]
    for (x0, y0), (x1, y1) in zip(t, t[1:]):
        if x0 <= n <= x1:
            return y0 + (y1 - y0) * (n - x0) / (x1 - x0)
    return t[-1][1]


def fit_exponent(t, mn, mx):
    """Best live.dial exponent so the Live knob position follows the plug-in knob (normalized) taper."""
    dec = t[-1][1] < t[0][1]
    best, be = 1e9, 1.0
    for k in range(20, 401):
        e = k / 100.0
        err = 0.0
        for i in range(1, 50):
            pos = i / 50.0
            val = mn + (mx - mn) * pos ** e
            # where the plug-in knob would be for this value
            target = None
            for (x0, y0), (x1, y1) in zip(t, t[1:]):
                if (val - y0) * (val - y1) <= 0 and y0 != y1:
                    target = x0 + (x1 - x0) * (val - y0) / (y1 - y0)
                    break
            if target is None:
                continue
            t0, t1 = t[0][0], t[-1][0]
            plugpos = (target - t0) / (t1 - t0)
            if dec:
                plugpos = 1 - plugpos
            err += (plugpos - pos) ** 2
        if err < best:
            best, be = err, e
    return round(be, 2)


# =============================================================== the patcher
class Strip:
    def __init__(self, params, text_dim=TEXT_DIM, tick=TICK, meter_ink=None,
                 meter_script="cs_grmeter.js", roles=None):
        """text_dim: default knob-label colour; tick: knob scale ticks; meter_ink: colour of the
        GR meter's numbers and captions (None keeps cs_grmeter.js's light default). A strip on a
        light panel passes dark ones. meter_script: the jsui that draws the GR meter, in the
        strip's code/ folder; it takes the same inlets and "label" message as cs_grmeter.js.
        roles: {longname: {"ring": ..., "needle": ...}} (profile_roles), the ring and needle
        of each knob that has one."""
        self.params = params
        self.roles = roles or {}
        self.meter_script = meter_script
        self.text_dim, self.tick, self.meter_ink = text_dim, tick, meter_ink
        self.boxes, self.lines = [], []
        self.spec = []          # goes into <id>_map.js
        self.controls = []      # (box id, varname) of every control that drives the plug-in
        self._n = 0

    # ----------------------------------------------------------- object helpers
    def nid(self):
        self._n += 1
        return "obj-%d" % self._n

    def add(self, box):
        box.setdefault("id", self.nid())
        self.boxes.append({"box": box})
        return box["id"]

    def box(self, bid):
        return next(b["box"] for b in self.boxes if b["box"]["id"] == bid)

    def link(self, src, so, dst, di):
        self.lines.append({"patchline": {"source": [src, so], "destination": [dst, di]}})

    def obj(self, text, ninl, nout, outtype=None, x=900, y=20, w=None, **kw):
        b = {"maxclass": "newobj", "text": text, "numinlets": ninl, "numoutlets": nout,
             "outlettype": outtype if outtype is not None else [""] * nout,
             "patching_rect": [x, y, w or max(60, 7 * len(text)), 22]}
        b.update(kw)
        return self.add(b)

    def msg(self, text, x, y):
        return self.add({"maxclass": "message", "text": text, "numinlets": 2, "numoutlets": 1,
                         "outlettype": [""], "patching_rect": [x, y, max(50, 7 * len(text)), 22]})

    def comment(self, text, rect, size=9.0, color=TEXT, just=1, bold=True, **kw):
        b = {"maxclass": "comment", "text": text, "numinlets": 1, "numoutlets": 0,
             "patching_rect": [rect[0], rect[1] + 600, rect[2], rect[3]],
             "presentation": 1, "presentation_rect": rect,
             "fontsize": size, "fontname": "Arial Bold" if bold else "Arial",
             "textcolor": color, "textjustification": just}
        b.update(kw)
        return self.add(b)

    def panel(self, rect, color, border=None, rounded=0):
        b = {"maxclass": "panel", "numinlets": 1, "numoutlets": 0, "background": 1,
             "patching_rect": [rect[0], rect[1] + 600, rect[2], rect[3]],
             "presentation": 1, "presentation_rect": rect, "bgcolor": color, "rounded": rounded,
             "mode": 0, "ignoreclick": 1}
        if border:
            b["border"] = 1
            b["bordercolor"] = border
        return self.add(b)

    def dial(self, name, longname, short, rect, mn, mx, init, unit="float", exp=1.0, cap="grey",
             units=None):
        role = self.roles.get(longname, {})
        b = self.add({
            "maxclass": "live.dial", "varname": name,
            "numinlets": 1, "numoutlets": 2, "outlettype": ["", "float"], "parameter_enable": 1,
            "patching_rect": [rect[0], rect[1] + 400, rect[2], rect[3]],
            "presentation": 1, "presentation_rect": rect,
            # Large appearance + diameter in fontsize: see cs_knob.js
            "appearance": 3, "fontsize": float(rect[2]),
            "showname": 0, "shownumber": 0, "valuepopup": 1, "valuepopuplabel": 3,
            "jspainterfile": "cs_knob.js",
            "activedialcolor": CAP[cap], "dialcolor": RING[role["ring"]] if "ring" in role else RIM,
            "needlecolor": NEEDLE.get(role.get("needle"), NEEDLE_DEFAULT)[0],
            "activeneedlecolor": NEEDLE.get(role.get("needle"), NEEDLE_DEFAULT)[1],
            "tricolor": self.tick,
            "saved_attribute_attributes": {"valueof": {
                "parameter_longname": longname, "parameter_shortname": short,
                "parameter_type": 0, "parameter_mmin": mn, "parameter_mmax": mx,
                "parameter_initial": [init], "parameter_initial_enable": 1,
                "parameter_unitstyle": UNIT[unit], "parameter_exponent": exp,
                **({"parameter_units": units} if units else {}),
            }},
        })
        self.controls.append((b, name))
        return b

    def make_enum(self, bid, labels, initial):
        """Turns a dial into an enum parameter (index 0..len(labels)-1)."""
        v = self.box(bid)["saved_attribute_attributes"]["valueof"]
        v.update({"parameter_type": 2, "parameter_enum": labels,
                  "parameter_mmin": 0, "parameter_mmax": len(labels) - 1,
                  "parameter_initial": [initial], "parameter_exponent": 1.0})
        v.pop("parameter_unitstyle", None)

    def button(self, name, longname, rect, off, on, init=0, led="red", param=True):
        oncol = LED[led]
        b = {
            "maxclass": "live.text", "varname": name, "mode": 1 if param else 0,
            "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""], "parameter_enable": 1 if param else 0,
            "patching_rect": [rect[0], rect[1] + 400, rect[2], rect[3]],
            "presentation": 1, "presentation_rect": rect,
            "text": off, "texton": on, "fontname": "Arial Bold", "fontsize": 8.0,
            "bgcolor": rgba("#1f2124"), "bgoncolor": oncol,
            "activebgcolor": rgba("#1f2124"), "activebgoncolor": oncol,
            "bordercolor": rgba("#5a5f66"), "focusbordercolor": rgba("#8a9099"),
            "textcolor": TEXT_DIM, "textoncolor": rgba("#111111"),
            "activetextcolor": TEXT_DIM, "activetextoncolor": rgba("#111111"),
        }
        if param:
            b["saved_attribute_attributes"] = {"valueof": {
                "parameter_longname": longname, "parameter_shortname": longname,
                "parameter_type": 2, "parameter_mmax": 1, "parameter_enum": ["off", "on"],
                "parameter_initial": [init], "parameter_initial_enable": 1,
            }}
        bid = self.add(b)
        if param:
            self.controls.append((bid, name))
        return bid

    # ----------------------------------------------------------- plug-in-backed controls
    def spec_for(self, key, index, table=None, **extra):
        s = {"name": key, "index": index}
        if table is not None:
            s["table"] = table
        s.update(extra)
        self.spec.append(s)
        return s

    def default_norm(self, index):
        return self.params[index]["default"]

    def plugin_dial(self, label, x, ylbl, yk, size, key, index, longname, short, unit, cap,
                    scale=1.0, inf=None, rng=None, out=None, units=None, lblcol=None, bold=False,
                    tol=0.002):
        """A live.dial in physical units mapped onto plug-in parameter `index`.
        rng=(min,max) overrides the table range; out='low'/'high' = that end of the dial is OUT.
        tol = simplify's tolerance (fraction of the range): raise it when the display strings
        lose a digit part-way (9.98 -> 10.0) and would leave rounding steps in the table."""
        raw = raw_table(self.params, index, scale, inf)
        t = simplify(raw, tol)
        ys = [p[1] for p in t]
        mn, mx = rng if rng else (min(ys), max(ys))
        extra = {}
        if out == "low":
            extra["outLow"] = mn
        elif out == "high":
            extra["outHigh"] = mx
        self.spec_for(key, index, t, **extra)
        dn = self.default_norm(index)
        if out and dn < t[0][0]:
            init = mn if out == "low" else mx
        else:
            init = min(mx, max(mn, norm_to_phys(t, dn)))
        exp = fit_exponent([p for p in t if mn <= p[1] <= mx] or t, mn, mx)
        self.comment(label, [x - 8, ylbl, size + 16, 11], size=7.5, color=lblcol or self.text_dim, bold=bold)
        return self.dial(key, longname, short, [x, yk, size, size], mn, mx, round(init, 3),
                         unit=unit, exp=exp, cap=cap, units=units)

    def plugin_enum(self, label, x, ylbl, yk, size, key, index, longname, short, cap, labels=None,
                    lblcol=None, bold=False):
        """A stepped dial for a list parameter (stepCount > 0): enum index i <-> norm i/steps.
        labels default to the plug-in's own display strings."""
        p = self.params[index]
        steps = p["steps"]
        labels = labels or [s for _, s in p["display"]]
        if len(labels) != steps + 1:
            raise SystemExit("%s: %d labels for %d steps" % (longname, len(labels), steps + 1))
        self.spec_for(key, index, steps=steps)
        self.comment(label, [x - 8, ylbl, size + 16, 11], size=7.5, color=lblcol or self.text_dim, bold=bold)
        bid = self.dial(key, longname, short, [x, yk, size, size], 0, steps, 0, cap=cap)
        self.make_enum(bid, labels, int(round(self.default_norm(index) * steps)))
        return bid

    def plugin_button(self, key, index, longname, rect, off, on, led):
        self.spec_for(key, index)
        init = 1 if self.default_norm(index) >= 0.5 else 0
        return self.button(key, longname, rect, off, on, init, led=led)

    # ----------------------------------------------------------- DSP + PoormansConsole link
    def host(self, plugin_name, host_var, state_var, state_longname, map_js, host_w=260):
        """plugin~ -> vst3host~ -> plugout~, the pattr state blob, the map script and the
        PoormansConsole link. Returns (host, mapper) box ids. plugin_name None: the host starts
        empty, and the map script loads a plug-in with "plug <path>"."""
        X = 40
        plugin = self.obj("plugin~", 2, 2, ["signal", "signal"], x=X, y=20)
        host_text = 'vst3host~ "%s" @grinterval 30' % plugin_name if plugin_name else "vst3host~ @grinterval 30"
        host = self.obj(host_text, 4, 4,
                        ["signal", "signal", "float", ""], x=X, y=80, w=host_w, varname=host_var)
        plugout = self.obj("plugout~", 2, 0, [], x=X, y=200)
        self.link(plugin, 0, host, 0); self.link(plugin, 1, host, 1)
        self.link(host, 0, plugout, 0); self.link(host, 1, plugout, 1)

        # full plug-in state (incl. settings only reachable in the editor) saved with the Live Set
        self.add({"maxclass": "newobj", "text": "pattr %s @bindto %s" % (state_var, host_var),
                  "varname": state_var,
                  "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", ""],
                  "patching_rect": [X + 280, 80, 190, 22], "parameter_enable": 1,
                  "saved_attribute_attributes": {"valueof": {
                      "parameter_longname": state_longname, "parameter_shortname": state_longname,
                      "parameter_type": 3, "parameter_invisible": 1}}})

        mapper = self.obj("js %s" % map_js, 4, 2, ["", ""], x=X, y=140, w=120)
        self.link(mapper, 0, host, 0)
        self.link(host, 3, mapper, 1)
        self.link(host, 2, mapper, 2)        # GR -> PoormansConsole (global receive pmc_meter)

        # PoormansConsole link: learn our Live device id, take "editor <id>" commands
        thisdev = self.obj("live.thisdevice", 1, 3, ["bang", "int", "int"], x=X + 280, y=120, w=100)
        initm = self.msg("init", X + 280, 150)
        pmccmd = self.obj("r pmc_cmd", 1, 1, [""], x=X + 340, y=150, w=70)
        self.link(thisdev, 0, initm, 0)
        self.link(initm, 0, mapper, 3)
        self.link(pmccmd, 0, mapper, 3)
        return host, mapper

    def gr_meter(self, host, mapper, rect):
        """The GR meter jsui: GR in dB from vst3host~, bottom LED from the map's outlet 1."""
        grm = self.add({"maxclass": "jsui", "filename": self.meter_script, "numinlets": 2, "numoutlets": 0,
                        "parameter_enable": 0, "border": 0,
                        "patching_rect": [640, 430, 30, 140], "presentation": 1,
                        "presentation_rect": rect})
        self.link(host, 2, grm, 0)          # gain reduction in dB from IGainReductionInfo
        self.link(mapper, 1, grm, 1)        # bottom LED
        return grm

    def output_meters(self, host, xs, y, h):
        meters = []
        for i, mxp in enumerate(xs):
            meters.append(self.add({
                "maxclass": "live.meter~", "numinlets": 1, "numoutlets": 1, "outlettype": ["float"],
                "patching_rect": [400 + 20 * i, 520, 8, 100], "presentation": 1,
                "presentation_rect": [mxp, y, 8, h]}))
        self.link(host, 0, meters[0], 0); self.link(host, 1, meters[1], 0)
        return meters

    def editor_button(self, rect):
        return self.button("Editor", "Editor", rect, "EDIT", "EDIT", led="white", param=False)

    def finish(self, host, mapper, editor, grm, meter_label):
        """EDIT -> open, the meter's bottom-LED caption, and every control -> [prepend] -> map.
        grm None: the strip has no GR meter."""
        ed_t = self.obj("t b", 1, 1, ["bang"], x=1100, y=640, w=40)
        ed_m = self.msg("open", 1100, 670)
        self.link(editor, 0, ed_t, 0); self.link(ed_t, 0, ed_m, 0); self.link(ed_m, 0, host, 0)

        if grm:
            lb = self.obj("loadbang", 1, 1, ["bang"], x=1200, y=640)
            lbl = self.msg("label %s" % meter_label, 1200, 670)
            self.link(lb, 0, lbl, 0); self.link(lbl, 0, grm, 0)
            if self.meter_ink:
                ink = self.msg("ink %s" % " ".join("%.4f" % c for c in self.meter_ink[:3]), 1300, 670)
                self.link(lb, 0, ink, 0); self.link(ink, 0, grm, 0)

        for k, (cid, name) in enumerate(self.controls):
            p = self.obj("prepend %s" % name, 1, 1, [""], x=1100 + 170 * (k % 4), y=720 + 30 * (k // 4), w=150)
            self.link(cid, 0, p, 0)
            self.link(p, 0, mapper, 0)

    # ----------------------------------------------------------- output
    def write(self, root, name, map_template, map_js, device_w, device_h, description, extra_js=""):
        """Writes code/<map_js> (SPEC into the template), patchers/<name>.maxpat,
        the frozen dist/PoormansConsole/<name>.amxd (with vst3host~.mxo embedded) and
        patchers/<name>_test.maxpat.
        extra_js: more generated declarations, placed after the SPEC."""
        code = os.path.join(root, "code")
        tmpl = open(map_template, encoding="utf-8").read()
        spec_js = "var SPEC = " + json.dumps(self.spec, separators=(",", ":")) + ";" + extra_js
        with open(os.path.join(code, map_js), "w", encoding="utf-8") as f:
            f.write(tmpl.replace("/*SPEC*/", spec_js))

        embed = [("cs_knob.js", "TEXT"), (self.meter_script, "TEXT"), (map_js, "TEXT")]
        externals = [m4l.vst3host_mxo()]
        patcher = {
            "patcher": {
                "fileversion": 1,
                "appversion": {"major": 9, "minor": 0, "revision": 0, "architecture": "x64", "modernui": 1},
                "classnamespace": "box",
                "rect": [80, 80, 1500, 900],
                "openrect": [0.0, 0.0, float(device_w), float(device_h)],
                "bglocked": 0, "openinpresentation": 1,
                "default_fontsize": 10.0, "default_fontface": 0, "default_fontname": "Arial Bold",
                "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1,
                "toolbarvisible": 1, "lefttoolbarpinned": 0, "toptoolbarpinned": 0,
                "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
                "tallnewobj": 0, "boxanimatetime": 200, "enablehscroll": 1, "enablevscroll": 1,
                "devicewidth": float(device_w),
                "description": description,
                "digest": "", "tags": "", "style": "", "subpatcher_template": "",
                "assistshowspatchername": 0,
                "boxes": self.boxes, "lines": self.lines,
                "dependency_cache": [{"name": n, "bootpath": ".", "type": t, "implicit": 1} for n, t in embed]
                                    + [m4l.external_dependency(x) for x in externals],
                "autosave": 0,
            }
        }
        m4l.write_maxpat(os.path.join(root, "patchers", name + ".maxpat"), patcher)
        m4l.write_amxd(m4l.dist_path(name), patcher, embed, code, externals=externals)
        m4l.write_maxpat(os.path.join(root, "patchers", name + "_test.maxpat"), test_host(name, device_w))


def test_host(name, device_w):
    """Standalone test patcher: plugin~/plugout~ are silent outside Live, so it hosts the
    device in amxd~."""
    amxd = name + ".amxd"
    tb, tl = [], []

    def tbox(i, b):
        b["id"] = i
        tb.append({"box": b})

    def tlink(a, ao, c, ci):
        tl.append({"patchline": {"source": [a, ao], "destination": [c, ci]}})

    tbox("t-c1", {"maxclass": "comment", "text": "%s test host - plugin~/plugout~ are silent outside Live, so the device is hosted in amxd~ here." % name,
                  "numinlets": 1, "numoutlets": 0, "patching_rect": [20, 10, 700, 20]})
    tbox("t-c2", {"maxclass": "comment", "text": "1. drop an audio file on the playlist  2. turn on audio  3. press play (loop is on)",
                  "numinlets": 1, "numoutlets": 0, "patching_rect": [20, 30, 640, 20]})
    tbox("t-pl", {"maxclass": "playlist~", "numinlets": 1, "numoutlets": 5,
                  "outlettype": ["signal", "signal", "signal", "", "dictionary"],
                  "patching_rect": [20, 60, 300, 60], "loop": 1})
    tbox("t-in", {"maxclass": "ezadc~", "numinlets": 1, "numoutlets": 2, "outlettype": ["signal", "signal"],
                  "patching_rect": [340, 60, 45, 45]})
    tbox("t-dev", {"maxclass": "newobj", "text": "amxd~ %s" % amxd, "numinlets": 3, "numoutlets": 4,
                   "outlettype": ["signal", "signal", "", ""], "patching_rect": [20, 150, device_w + 12, 190],
                   "bgmode": 0, "border": 0, "clickthrough": 0, "enablehscroll": 0, "enablevscroll": 0,
                   "lockeddragscroll": 0, "offset": [0.0, 0.0], "viewvisibility": 1,
                   "saved_object_attributes": {"parameter_enable": 1, "patchername": amxd,
                                               "patchername_fallback": amxd},
                   "varname": name.lower()})
    tbox("t-gain", {"maxclass": "live.gain~", "numinlets": 2, "numoutlets": 5,
                    "outlettype": ["signal", "signal", "", "float", "list"], "parameter_enable": 1,
                    "patching_rect": [20, 360, 60, 140], "orientation": 1,
                    "saved_attribute_attributes": {"valueof": {"parameter_longname": "monitor", "parameter_shortname": "monitor",
                                                               "parameter_type": 0, "parameter_mmin": -70.0, "parameter_mmax": 6.0,
                                                               "parameter_initial": [-6.0], "parameter_initial_enable": 1,
                                                               "parameter_unitstyle": 4}}})
    tbox("t-dac", {"maxclass": "ezdac~", "numinlets": 2, "numoutlets": 0, "patching_rect": [20, 520, 45, 45]})
    for o in (0, 1):
        tlink("t-pl", o, "t-dev", o)
        tlink("t-in", o, "t-dev", o)
        tlink("t-dev", o, "t-gain", o)
        tlink("t-gain", o, "t-dac", o)
    return {"patcher": {"fileversion": 1,
                        "appversion": {"major": 9, "minor": 0, "revision": 0, "architecture": "x64", "modernui": 1},
                        "classnamespace": "box", "rect": [100, 100, device_w + 80, 620], "bglocked": 0,
                        "openinpresentation": 0, "default_fontsize": 12.0, "default_fontface": 0,
                        "default_fontname": "Arial", "gridonopen": 1, "gridsize": [15.0, 15.0],
                        "boxes": tb, "lines": tl}}
