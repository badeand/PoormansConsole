# PoormansConsole

**A mixing console for Ableton Live, built from the plug-ins you already own. Free.**

![PoormansConsole with one track for every supported device](docs/devices/console.png)

PoormansConsole lays out the channel strips, compressors, EQs and saturators of a whole
Live Set side by side in one window, the way they would sit on a large-format console.
Every track gets a column with its meter, its devices in signal-flow order, and a fader with
SOLO and MUTE at the bottom. Reach for any knob on any track without opening a single
plug-in window.

It is called the *poor man's* console because you get the console way of mixing without
buying a console, a control surface or a subscription.

## Why mix this way

- **See the whole mix at once.** Is the vocal compressed harder than the bass? Is the snare
  brighter than the overheads? Compare settings across tracks at a glance, instead of
  opening and closing plug-in windows one at a time.
- **Stay in the flow.** Drag a knob on the console and the device on the track moves with
  it. Automation, undo, the device panel and the console always agree, because the console
  edits the device's own Live parameters.
- **One look for many plug-ins.** Channel strips and compressors from different makers get
  the same layout, and the plug-in's own gain-reduction meter. Live's own Compressor, Glue
  Compressor, EQ Eight, Channel EQ, Utility, Echo and Saturator join in with no setup.
- **Nothing in the audio path.** The console only moves knobs. Remove it, and your mix
  sounds exactly the same.
- **Mix from the sofa.** With the Mira app on an iPad, the remote follows the device you
  select in Live, with its knobs, buttons, meter and fader under your fingers.

## What's in the box

<img src="docs/manual/session.png" alt="The console for a five-track Live Set" width="360" align="right">

**The console.** PoormansConsole is a Max for Live device for the Master track. Click
**OPEN CONSOLE** and the window appears, with a column for every track that has a
supported device. It finds new tracks and devices by itself, including devices inside racks.
Fold a device to its title bar to save space, and double-click it to open the plug-in's
editor.

**The wrappers.** Max for Live devices that run a VST3 plug-in inside Live, behind a Live
panel in the plug-in's own colours. Every panel control is a real Live parameter, so you can
automate it, map it to a controller and undo it. The whole plug-in state is saved with the
Live Set.

| Wrapper | Plug-in |
|---|---|
| SSL4KG | SSL 4K G channel strip (Solid State Logic) |
| SSLBC2 | SSL Native Bus Compressor 2 (Solid State Logic) |
| FGStress | VM FG-Stress compressor (Slate Digital) |
| FG2A | VM FG-2A optical leveler (Slate Digital) |
| FG401 | VM FG-401 VCA compressor (Slate Digital) |
| FG116 | VM FG-116 Vintage and Modern FET compressors (Slate Digital) |
| FGDyn | VM FG-Dynamics compressor and gate (Slate Digital) |
| VTC | Virtual Tube Collection: VM New York, London and Hollywood (Slate Digital) |

**Live's own devices.** Compressor, Glue Compressor, EQ Eight, Channel EQ, Utility, Echo
and Saturator appear on the console as they are.

<br clear="right">

![The SSL4KG wrapper in Live](docs/devices/ssl4kg/live.png)

*The SSL4KG wrapper: the SSL 4K G's main controls on a Live panel, with the plug-in's own
GR meter. **EDIT** opens the plug-in's window.*

## Free, with your own plug-ins

PoormansConsole costs nothing: no licence, no subscription, no account. The source is all
in this repository.

PoormansConsole doesn't process audio itself. The sound comes from the plug-ins and Live
devices on your tracks, so **each wrapper needs the plug-in it hosts, installed and
licensed on your Mac**. You only need the plug-ins for the wrappers you use, and the
console works with Live's own devices alone.

You also need:

- **Ableton Live 12** with **Max for Live**, on macOS.
- For the remote, an iPad with the **Mira** app, on the same network as the Mac.

## Getting started

1. Build and install the `vst3host~` Max external, which the wrappers need: run
   `vst3host~/build.sh`.
2. In Live's browser, choose **Places → Add Folder…** and add `dist/PoormansConsole/`.
3. Drop a wrapper or one of Live's devices on a track, and **PoormansConsole** on the
   Master track.
4. Click **OPEN CONSOLE** and start mixing.

The [user manual](docs/manual/README.md) covers each step in detail.

## Learn more

- [User manual](docs/manual/README.md): installing, the console window, the Mira remote,
  the wrappers and troubleshooting.
- [Device catalogue](docs/devices/README.md): every supported device, with its Live panel,
  its console column and what each control edits.
- [All of the above as one PDF](dist/PoormansConsole-UserDocumentation.pdf): this page,
  the user manual and the device catalogue, for reading offline or printing.
- [How the console works](PoormansConsole/README.md): the Live API side, the device
  profiles, and adding a new device type.

---

*The pictures are rendered from the device sources, not captured in Live, so knobs show
their initial values and meters show a steady test signal.*

*SSL, Slate Digital, Ableton Live, Max for Live and Mira are trademarks of their owners.
PoormansConsole is not affiliated with or endorsed by them.*
