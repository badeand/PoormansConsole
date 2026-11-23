# PoormansConsole

A mixing console for Ableton Live, built from the plug-ins you already own.

![PoormansConsole with one track for every supported device](docs/devices/console.png)

PoormansConsole lays out the channel strips, compressors, EQs and saturators of a whole
Live Set side by side in one window, the way they would sit on a large-format console.
Every track gets a column with its meter, its devices in signal-flow order, and a fader with
SOLO and MUTE at the bottom. Reach for any knobs across all tracks without opening a single
plug-in window.

It is called the *poor man's* console because you get the console way of mixing without
buying a console, a control surface or a subscription.

## Why mix this way

- **See the whole mix at once.** Is the vocal compressed harder than the bass? Is the snare
  brighter than the overheads? Compare settings across tracks at a glance, instead of
  opening and closing plug-in windows one at a time.
- **Stay in the flow.** Drag a knob on the console and the device on the track moves with
  it. Automation, undo, the device panel and the console are the same. The console
  edits the device's own Live parameters.
- **One look for many plug-ins.** Channel strips and compressors from different makers get
  the same layout, and the plug-in's own gain-reduction meter. Live's own Compressor, Glue
  Compressor, EQ Eight, Channel EQ, Utility, Echo and Saturator join in with no setup.
  Use your ears, not your eyes when mixing.
- **Use iPad as Control Surface** With the Mira app on an iPad, the remote follows the device you
  select in Live, with its knobs, buttons, meter and fader under your fingers.

## What's in the box

<img src="docs/manual/session.png" alt="The console for a five-track Live Set" width="360" align="right">

**The console.** PoormansConsole is a separate window with a column for every track that has a
supported device. It finds new tracks and devices by itself, including devices inside racks.
Fold a device to its title bar to save space, and double-click it to open the plug-in's
editor.

**The wrappers.** Max for Live devices that run VST3 plug-ins behind a Live
panel in the plug-in's own colours. Every panel control is a real Live parameter, so you can
automate it, map it to a controller and undo it. The whole plug-in state is saved with the
Live Set.

| Wrapper | Plug-in |
|---|---|
| SSL4KGE | SSL 4K G and SSL 4K E channel strips (Solid State Logic) |
| SSL4KB | SSL 4K B channel strip (Solid State Logic) |
| SSLCS2 | SSL Native Channel Strip 2 (Solid State Logic) |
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

![The SSL4KGE wrapper in Live](docs/devices/ssl4kge/live.png)

*The SSL4KGE wrapper: the SSL 4K G's main controls on a Live panel, with the plug-in's own
gain reduction meter. **EDIT** opens the plug-in's window.*

## Free, with your own plug-ins

PoormansConsole is open source. It costs nothing: no licence, no subscription, no account.

PoormansConsole doesn't process audio itself. The sound comes from the plug-ins and Live
devices on your tracks, so **each wrapper needs the plug-in it hosts, installed and
licensed on your Mac**. You only need the plug-ins for the wrappers you use, and the
console works with Live's own devices alone.

You also need:

- **Ableton Live 12 Suite**
- Mac
- For the remote, an iPad with the **Mira** app connected to the mac

## Getting started

1. In Live's browser, choose **Places → Add Folder…** and add `dist/PoormansConsole/`.
1. Drag **PoormansConsole** on the Master track
1. Click **OPEN CONSOLE**
1. Drop a wrapper or one of Live's devices on a track.


The [user manual](docs/manual/README.md) covers each step in detail.

## This software is vibe coded

This software has been generated (vibe- coded) by AI. I am a software developer, but I do not have the available spare time to implement software of this scope and complexity. I understand that this may affend some people and fully respect that. If that is the case, please do not use this software. Please use [SSL 360 Plugin Mixer](https://solidstatelogic.com/products/ssl-360) or similar. It provides most of the same functionality, is of high quality and is free.


## Learn more

- [User manual](docs/manual/README.md): installing, the console window, the Mira remote,
  the wrappers and troubleshooting.
- [Device catalogue](docs/devices/README.md): every supported device, with its Live panel,
  its console column and what each control edits.

*SSL, Slate Digital, Ableton Live, Max for Live and Mira are trademarks of their owners.
PoormansConsole is not affiliated with or endorsed by them.*
