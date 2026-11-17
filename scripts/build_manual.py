#!/usr/bin/env python3
"""
Renders the user manual's pictures into docs/manual/. The manual itself,
docs/manual/README.md, is written by hand; the per-device pictures it shows come from the
device catalogue (scripts/build_catalogue.py, docs/devices/).

  docs/manual/device.png    the PoormansConsole device on the Master track, as Live shows it
  docs/manual/session.png   the console window for an example Live Set: several devices
                            stacked on a track, a folded device, wrappers and native devices

Like the catalogue's, the pictures are rendered from the sources with
scripts/catalogue_render.js, not captured in Live. Run after the device and console builds:
  python3 scripts/build_manual.py
Needs node and rsvg-convert (brew install node librsvg).
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import build_catalogue as cat  # noqa: E402

OUT = os.path.join(cat.REPO, "docs", "manual")
CONSOLE_MAXPAT = os.path.join(cat.CONSOLE_DIR, "patchers", "PoormansConsole.maxpat")

# The example Live Set: (track name, Live colour, [(profile id, folded?), ...]).
# Devices are listed in processing order, as the console stacks them.
SESSION = [
    ("Lead Vox", 0xFF94A6, [("ssl4kg", False), ("fg2a", False)]),
    ("Bass", 0xFFA529, [("live_channeleq", False), ("live_compressor", False)]),
    ("Drum Bus", 0x5480E4, [("fgstress", False), ("live_saturator", False)]),
    ("Keys", 0x25FFA8, [("live_eq8", True), ("live_echo", False)]),
    ("Mix Bus", 0xD86CE4, [("live_glue", False), ("live_utility", False)]),
]


def main():
    os.makedirs(OUT, exist_ok=True)
    profiles = {d["profile"]["id"]: d["profile"] for d in cat.load_devices()}
    tracks = []
    for name, colour, chain in SESSION:
        devices = []
        for pid, fold in chain:
            if pid not in profiles:
                cat.fail("build_manual.py: SESSION names profile %r, which doesn't exist" % pid)
            devices.append(dict(cat.fake_device(profiles[pid]), fold=fold))
        tracks.append((name, colour, devices))
    strips = sum(len(ds) for _, _, ds in tracks)
    cat.draw([
        (cat.strip_job(CONSOLE_MAXPAT, "PoormansConsole", {"status": "%d strips" % strips}),
         os.path.join(OUT, "device.png")),
        (cat.console_job(tracks), os.path.join(OUT, "session.png")),
    ])
    print("docs/manual: device.png, session.png (%d tracks, %d devices)" % (len(tracks), strips))


if __name__ == "__main__":
    main()
