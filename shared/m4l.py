"""
Shared helpers for building frozen Max for Live devices (.amxd) from Python.

Used by the console build and by the VST3 strips (shared/strip.py). See ClassicStrip-design.md.

Format:
  'ampf' + LE u32 4 + device type, 'meta' + LE u32 4 + LE u32 7, 'ptch' + LE u32 len + mx@c payload.
  mx@c: BE u32 16, 0, offset of dlst; then files back to back (main patch JSON first, '\\n\\0'
  terminated); dlst holds one 'dire' per file (type, fnam, sz32, of32, vers, flag, mdat).
"""
import json, os, struct, time

# Every built device goes here: the one folder to add to Live's browser (Places).
DIST = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "dist", "PoormansConsole")

AUDIO_EFFECT = b"aaaa"
AMXD_TYPES = {AUDIO_EFFECT: 1633771873}


def _mac_time():
    return (int(time.time()) + 2082844800) & 0xFFFFFFFF


def _chunk(tag, data):
    return tag + struct.pack(">I", 8 + len(data)) + data


def _dire(ftype, name, size, offset, flag):
    raw = name.encode("utf-8") + b"\0"
    raw += b"\0" * (-len(raw) % 4)
    body = (_chunk(b"type", ftype.encode("latin1").ljust(4)[:4])
            + _chunk(b"fnam", raw)
            + _chunk(b"sz32", struct.pack(">I", size))
            + _chunk(b"of32", struct.pack(">I", offset))
            + _chunk(b"vers", struct.pack(">I", 0))
            + _chunk(b"flag", struct.pack(">I", flag))
            + _chunk(b"mdat", struct.pack(">I", _mac_time())))
    return _chunk(b"dire", body)


def write_maxpat(path, patcher):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(patcher, f, indent=1)


def dist_path(name):
    """Path of the built device <name>.amxd in DIST."""
    return os.path.join(DIST, name + ".amxd")


def write_amxd(path, patcher, embed, code_dir, devtype=AUDIO_EFFECT):
    """patcher: {"patcher": {...}} dict. embed: [(filename, maxtype)] files in code_dir
    (maxtype 'TEXT' for .js, 'JSON' for patchers, 'svg ' ...). Writes a frozen device.
    path is normally dist_path(name)."""
    os.makedirs(os.path.dirname(path), exist_ok=True)
    frozen = json.loads(json.dumps(patcher))
    p = frozen["patcher"]
    p["dependency_cache"] = [{"name": n, "bootpath": code_dir, "type": t, "implicit": 1}
                             for n, t in embed]
    now = _mac_time() - (1 << 32)
    p["project"] = {
        "version": 1, "creationdate": now, "modificationdate": now,
        "viewrect": [25.0, 69.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
        "showdependencies": 1, "autolocalize": 0,
        "contents": {"patchers": {}, "code": {}}, "layout": {}, "searchpath": {},
        "detailsvisible": 0, "amxdtype": AMXD_TYPES[devtype], "readonly": 0}
    main = json.dumps(frozen, indent=1).encode("utf-8") + b"\n\x00"

    files = [("JSON", os.path.basename(path), main, 0x11)]
    for n, t in embed:
        with open(os.path.join(code_dir, n), "rb") as f:
            files.append((t, n, f.read(), 0))

    blob, dirs, off = b"", b"", 16
    for t, n, data, flag in files:
        dirs += _dire(t, n, len(data), off, flag)
        blob += data
        off += len(data)
    mxc = b"mx@c" + struct.pack(">III", 16, 0, 16 + len(blob)) + blob + _chunk(b"dlst", dirs)
    amxd = (b"ampf" + struct.pack("<I", 4) + devtype
            + b"meta" + struct.pack("<I", 4) + struct.pack("<I", 7)
            + b"ptch" + struct.pack("<I", len(mxc)) + mxc)
    with open(path, "wb") as f:
        f.write(amxd)


def device_params(maxpat_path):
    """{parameter_longname: {min, max, exp, enum, type, visible, short, initial}} of every
    parameter in a device patcher, so a console profile can follow the device's own knob
    tapers. visible = False for 'Stored Only'/'Hidden' parameters: the Live API doesn't list
    those. short = the parameter_shortname, which is what the Live API reports as
    DeviceParameter 'name'. initial = the value a new instance starts with."""
    d = json.load(open(maxpat_path, encoding="utf-8"))
    out = {}
    for b in d["patcher"]["boxes"]:
        b = b["box"]
        v = b.get("saved_attribute_attributes", {}).get("valueof")
        if not v or "parameter_longname" not in v:
            continue
        out[v["parameter_longname"]] = {
            "min": v.get("parameter_mmin", 0), "max": v.get("parameter_mmax", 1),
            "exp": v.get("parameter_exponent", 1.0), "type": v.get("parameter_type", 0),
            "enum": v.get("parameter_enum"),
            "short": v.get("parameter_shortname") or v["parameter_longname"],
            "initial": (v.get("parameter_initial") or [v.get("parameter_mmin", 0)])[0],
            "visible": not v.get("parameter_invisible", 0)}
    return out
