# PoormansConsole user manual

PoormansConsole puts the channel strips of a whole Live Set into one mixing-console
window. It has two parts:

- **PoormansConsole**: a Max for Live device for the Master track. It opens the console
  window and a [Mira](https://cycling74.com/products/mira) remote for the iPad.
- **The wrappers**: Max for Live devices that host a licensed VST3 plug-in (SSL 4K G or E,
  SSL 4K B, SSL Native Channel Strip 2, SSL Native Bus Compressor 2, VM FG-Stress, VM FG-2A, VM FG-401, VM FG-116, VM FG-Dynamics,
  the Virtual Tube Collection) behind a Live panel, with the plug-in's own gain-reduction
  meter. Live's own Compressor, Glue Compressor, EQ Eight, Channel EQ, Utility, Echo,
  Delay, Reverb and Saturator also appear in the console, with no wrapper needed.

The console changes nothing in the audio path. Every knob on it edits the device's own
Live parameter. The device panel, automation, undo and the console therefore always agree.

![The console window for a Live Set with five tracks, two return tracks and the Master track](session.png)

*The console window for a Live Set with five tracks and two devices on each, two return
tracks (A Reverb and B Delay) and SSLBC2 on the Master track. On the Keys track, EQ Eight
is folded.*

The whole user documentation (the [feature overview](../features/README.md), this manual and the device catalogue) is
also available as one PDF: `dist/PoormansConsole-UserDocumentation.pdf`.

---

## Contents

1. [What you need](#what-you-need)
2. [Installing](#installing)
3. [Quick start](#quick-start)
4. [The PoormansConsole device](#the-poormansconsole-device)
5. [The console window](#the-console-window)
6. [The Mira remote](#the-mira-remote)
7. [The wrappers](#the-wrappers)
8. [Native Live devices](#native-live-devices)
9. [Troubleshooting](#troubleshooting)
10. [Changes](#changes)

---

## What you need

- **Ableton Live 12** with **Max for Live**, on macOS.
- For each wrapper, the plug-in it hosts, installed and licensed:

  | Wrapper | Plug-in | Where Live finds it |
  |---|---|---|
  | SSL4KGE | SSL 4K G or SSL 4K E (Solid State Logic) | `/Library/Audio/Plug-Ins/VST3/SSL 4K G.vst3`, `SSL 4K E.vst3` |
  | FGStress | VM FG-Stress (Slate Digital, iLok) | `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-Stress.vst3` |
  | FG2A | VM FG-2A (Slate Digital, iLok) | `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-2A.vst3` |
  | FG401 | VM FG-401 (Slate Digital, iLok) | `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-401.vst3` |
  | VTC | VM New York, VM London and VM Hollywood (Slate Digital, iLok) | `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM New York.vst3`, `VM London.vst3`, `VM Hollywood.vst3` |
  | FG116 | VM FG-116 Vintage and VM FG-116 Modern (Slate Digital, iLok) | `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-116 Vintage.vst3`, `VM FG-116 Modern.vst3` |
  | SSL4KB | SSL 4K B (Solid State Logic) | `/Library/Audio/Plug-Ins/VST3/SSL 4K B.vst3` |
  | SSLCS2 | SSL Native Channel Strip 2 (Solid State Logic) | `/Library/Audio/Plug-Ins/VST3/SSL Native Channel Strip 2.vst3` |
  | SSLBC2 | SSL Native Bus Compressor 2 (Solid State Logic) | `/Library/Audio/Plug-Ins/VST3/SSL Native Bus Compressor 2.vst3` |
  | FGDyn | VM FG-Dynamics (Slate Digital, iLok) | `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-Dynamics.vst3` |

- For the remote: an iPad with the **Mira** app, on the same network as the Mac.

You only need the plug-ins for the wrappers you use. The console works with Live's own
devices alone.

## Installing

1. **Add the devices to Live's browser.** Every built device is in
   `dist/PoormansConsole/`. In Live's browser, choose **Places → Add Folder…**
   and pick that folder.

The wrappers carry the `vst3host~` Max external that hosts the plug-ins inside them, so
there's nothing else to install.


## Quick start

1. Drag **SSL4KGE**, **SSL4KB**, **SSLCS2**, **FGStress**, **FG2A**, **FG401**, **VTC**, **FG116**, **SSLBC2** or **FGDyn** from the PoormansConsole folder in Live's
   browser onto an audio track. You can also use Live's Compressor, EQ Eight and the other
   [native devices](#native-live-devices) on any track.
2. Drag **PoormansConsole** onto the **Master track**.
3. Click **OPEN CONSOLE**. A window opens, with one column for each track that has a
   supported device, plus the return tracks and the Master track.
4. Drag a knob. The device on the track moves with it.

## The PoormansConsole device

![The PoormansConsole device in Live](device.png)

| Control | What it does |
|---|---|
| **OPEN CONSOLE** | Opens the console window, or brings it to the front. The window resizes to fit the columns each time, up to 1800 × 1200 px. |
| **RESCAN** | Searches the Live Set for devices again. The console normally does this by itself (see [Rescanning](#rescanning)). |
| **MIRA** | Opens the window that the Mira app mirrors (see [The Mira remote](#the-mira-remote)). |
| status line | How many devices the console found, e.g. `10 strips`. |

The device only works on the Master track, and only inside Live.

## The console window

Each **column** is one track. The columns are in the order of the tracks in Live. A track
gets one when it has a supported device; the return tracks and the Master track always get
one, after the other tracks as in Live's mixer. Tracks in a Live group are marked by a
**group bar** above their headers (see [Group tracks](#group-tracks)). A column has, from
top to bottom:

![One column: SSL4KGE on a track](../devices/ssl4kge/console.png)

- **Track header**: the track's name and colour.
- **Track meter**: Live's output meter for the track. It turns amber near full level and
  red near clipping, and holds its peak for 1.5 s. A MIDI track without an instrument
  shows NO AUDIO.
- **Devices**: every supported device on the track, stacked in the order the audio passes
  through them (devices inside racks included). Each one has a title bar with its position
  in the chain, its name and a wrench, followed by its sections, e.g. INPUT, EQ, COMP and
  OUTPUT.
- **Mix section**: labelled with the track's name over a strip in the track's colour, it
  has the track's **sends**, **pan slider**, **SOLO**, **MUTE** and **volume fader**. These
  control the Live track, not a device. The selected track's mix section is lit a lighter
  grey.

A return track or the Master track without a supported device gets a column with just
its header, meter and mix section. The Master track's column shows the PoormansConsole
logo where the other columns have their sends.

### Knobs and buttons

- **Drag** a knob up or down. Hold **Shift** while dragging for fine control.
- **Double-click** a knob to reset it to its default.
- **Click** a button to switch it on or off. A button's light shows its state.
- A section with an on/off switch, such as EQ IN or DYN IN on the SSL, **dims** while it is
  switched off. You can still turn its knobs.
- Each device has an **ON** button: Live's own on/off switch for the device. While a device
  is off, its controls are dimmed and don't respond.
- **GR** meters show the gain reduction the plug-in reports (wrappers only).

Knob colours follow the device's own where it has them. Two more marks are the same on
every device, in the console, on the Mira remote and on the wrapper panels:

- A **ring** round the cap marks the signal path: **orange** for input level, **blue** for
  output and makeup, **green** for mix (dry/wet). Rings are shaded darker towards the lower
  right, like the caps, so every knob looks lit from the upper left.
- On compressors and gates, the **needle** shows what a knob does: **red** for threshold
  (how much), **light blue** for ratio, range and knee, **green** for attack and **yellow**
  for release. Needles are drawn light on dark caps and dark on light caps.

Each step of a knob drag is a separate undo step in Live.

### The mix section

- **SOLO** and **MUTE** work like Live's own. Solo from the console adds to the tracks
  already soloed, like Cmd-click in Live. A **red outline** on MUTE means another track's
  solo is silencing this track.
- The **fader** is the track volume. Drag it, hold Shift for fine control, and double-click
  it for 0 dB.
- The **send knobs** (A, B, ...) are the track's sends to the return tracks, two to a row,
  each in its return track's colour. Drag them like any knob; double-click one to turn the
  send off.
- The **pan slider** under the sends is the track's pan. Drag it left or right, hold Shift
  for fine control, and double-click it to centre it. Its value (C, 25L, 50R) is shown
  under it.
- The Master track has no sends, SOLO or MUTE, but it has a pan slider.

### Selecting, folding and opening editors

- **Click a track header**, or anywhere in a column's mix section (fader, pan, sends,
  SOLO/MUTE or the space between), to select that track in Live.
- **Click a device's title bar** to fold the device to just its title bar (the triangle
  then points right). Click it again to unfold it. The mix section moves to sit below the
  tallest column. The console keeps folds when it rescans, but not when you reopen the Live
  Set.
- **Double-click a title bar** (or the wrench) to open the device's editor:
  - for a wrapper, the plug-in's own window (the SSL, FG-Stress, FG-2A, FG-401 or selected tube model's editor);
  - for a native Live device, Live selects the device and shows it in Device View.

  On a track with one device, double-clicking the track header does the same.

### Group tracks

A Live group shows as a bar in the group's colour, with its name, across the top of its
tracks' columns. A group inside another group gets a second row of bars under the first.
The group track itself gets a column only when it has a supported device.

- **Click a group bar** to fold the group, as clicking its triangle in Live does: the
  group's tracks disappear from the console, and the group track gets a column of its own
  with its meter and mix section. The bar's triangle then points right. Click the bar again to
  unfold the group.
- Folding or unfolding a group in Live does the same in the console.
- A folded group without any supported device on its tracks doesn't show at all.

### Rescanning

The console finds new devices by itself when you add, remove or move tracks or devices.
Changes **inside a rack's chains** are the exception: press **RESCAN** after them. Devices
are found up to four rack levels deep.

If there are more columns than fit, scroll the window sideways. If the devices are taller
than the window, only the device area scrolls, with the scroll bar right of the columns or
the mouse wheel: the group bars, track headers and meters stay at the top, and the mix
sections at the bottom.

## The Mira remote

The Mira app on an iPad shows a remote for **one device at a time**: the **current strip**.

1. Click **MIRA** on the PoormansConsole device. A small window opens.
2. Open Mira on the iPad. It connects to Live and shows the tab **Poormans Console**.

The current strip is the device selected in Live, if it's a supported one. Otherwise it is
the strip already on the remote, if that's on the selected track, or else the selected
track's first strip. Select a track or device in Live, and the remote follows.

| On the remote | What it does |
|---|---|
| Header | The track name and the device, e.g. `(2 of 3)` on a track with three devices. |
| Knobs | Up to 18, in the console's layout and colours, each with its label and value. |
| Buttons | Up to 8, in a row below the knobs. Each lights in its LED colour when on. |
| MIX column | The GR bar (wrappers), the track meter, the volume fader, SOLO and MUTE (not on the Master track). |
| Sends (bottom row) | The track's send knobs A, B, ... (up to 12), in the return tracks' colours. |
| **PREV** / **NEXT** (bottom right) | The previous or next device on the same track. |
| **PREV TRK** / **NEXT TRK** (top right) | The previous or next track that has a strip. |

The remote, the console and the device always agree, because they all edit the same Live
parameters. Navigation buttons only show when there's somewhere to go.

## The wrappers

Each wrapper is a Max for Live audio effect that runs a licensed VST3 plug-in inside Live,
behind a Live panel. They all work the same way:

- **The panel** has the plug-in's main controls, in its real units (dB, Hz, ratios).
  Every panel control is a Live parameter, so you can automate it, map it to a controller
  and undo it like any Live device.
- **EDIT** opens the plug-in's own window. Settings that aren't on the panel can be changed
  there. When you change a panel control in the editor, the panel knob follows.
- **The whole plug-in state is saved with the Live Set**, including settings made only in
  the editor. When the Set loads, the panel's values (and automation) are applied to the
  plug-in.
- **The GR meter** shows the gain reduction the plug-in itself reports, from 1 to 20 dB.
  The same value is sent to the console's GR meter.
- Use **Live's device on/off switch** to bypass a wrapper.

### SSL4KGE: SSL 4K G and 4K E channel strip

![SSL4KGE in Live](../devices/ssl4kge/live.png)

The full SSL 4K G channel strip: input and mic gain, polarity, high- and low-pass filters,
a four-band EQ with E/G colour, compressor and gate/expander, and output with the analogue
VCA switch. The GR meter covers compressor and gate together, and its bottom light shows
DYN IN. In the editor: mic impedance, width, pan, fader, LMF ÷3, HMF ×3, make-up offset
and sidechain routing.

The tabs under the status choose the **SSL 4K G** (grey) or the **SSL 4K E** (dark, brown LF),
and the console and Mira have a MODEL knob for the same choice. Your settings carry over, and
the panel and its console column change to that model's colours. The track plays dry for a
moment while the new plug-in loads, and an open plug-in editor closes. On the 4K E the EQ
gains stop at ±15 dB, and E/G-TYPE is off: set the 4K E's EQ colour (brown, black or orange)
in its editor.

Before 0.6.0 this wrapper was called **SSL4KG**. A Live Set that uses it can't find the
device under its new name: replace it with SSL4KGE and set the panel again.
[Every control and its console column →](../devices/ssl4kge/README.md)

### SSL4KB: SSL 4K B channel strip

The SSL 4K B on the same layout: input and mic gain (+20 to +70 dB), polarity and PRE,
high- and low-pass filters, a four-band EQ (±15 dB, blue gain knobs as on the plug-in),
DYN PRE, the compressor and gate/expander, and output with the analogue VCA switch. As on
the plug-in, the compressor ratio (out, 2, 4, 10:1, ds), its release (ds to 1.6 s, auto)
and the gate release step between positions. The GR meter's bottom light shows DYN IN.
In the editor: width, pan, fader, make-up offset and sidechain routing.
[Every control and its console column →](../devices/ssl4kb/README.md)

### SSLCS2: SSL Native Channel Strip 2

SSL's Native Channel Strip 2 on the same layout: input trim and polarity (it has no mic
preamp), high-pass up to 500 Hz and low-pass from 3 kHz, a four-band EQ with G/E type,
DYN PRE, the compressor with fast attack, peak detection and auto make-up, the gate/expander
with hold and fast attack, and output. The GR meter's bottom light shows DYN IN. In the
editor: width, pan, fader, make-up offset and sidechain routing.
[Every control and its console column →](../devices/sslcs2/README.md)

### FGStress: VM FG-Stress compressor

![FGStress in Live](../devices/fgstress/live.png)

Slate Digital's Distressor-style compressor: input and output (0–10.5 and in dB), attack,
release, the eight ratios up to Nuke, mix, detector HP, peak and stereo link, distortion
(Dist 2 and 3) and audio HP. The bottom light of the GR meter (IN) is lit unless the
plug-in is bypassed in its editor.
[Every control and its console column →](../devices/fgstress/README.md)

### FG2A: VM FG-2A optical leveler

![FG2A in Live](../devices/fg2a/live.png)

Slate Digital's LA-2A-style leveler: peak reduction, gain, HF emphasis, mix, the
COMP/LIMIT switch and stereo link, with input and output trims in dB. Like the hardware,
it reacts slowly: gain reduction builds up over about half a second and recovers over
seconds.
[Every control and its console column →](../devices/fg2a/README.md)

### FG401: VM FG-401 VCA compressor

![FG401 in Live](../devices/fg401/live.png)

Slate Digital's VCA compressor on a red panel: threshold, ratio (1:1 to 10:1), attack and
release (six steps each, fast to slow), mix, make-up gain, the transformer switch and the
choice of circuit 1 or 2, with input and output trims in dB. The bottom light of the GR
meter (IN) is lit unless the plug-in is bypassed in its editor.
[Every control and its console column →](../devices/fg401/README.md)

### VTC: Virtual Tube Collection

![VTC in Live](../devices/vtc/live.png)

Slate Digital's three tube saturators in one device. The tabs at the top choose **New York**,
**London** or **Hollywood**, and the console and Mira have a MODEL knob for the same choice.
Your settings carry over, and the panel and its console column change to that model's colours.
The track plays dry for a moment while the new plug-in loads, and an open plug-in editor
closes. The controls are saturation, high-pass frequency, output, mix, the Preamp/Console and
Push/Normal switches, and input and output trims in dB. This wrapper has no GR meter.
[Every control and its console column →](../devices/vtc/README.md)

### FG116: FG-116 Blue Series FET compressor

![FG116 in Live](../devices/fg116/live.png)

Slate Digital's 1176-style FET compressor in its two finishes. The tabs at the top choose
**Vintage** (silver) or **Modern** (blue), and the console and Mira have a MODEL knob for the
same choice. Your settings carry over, and the panel and its console column change to that
model's colours. The track plays dry for a moment while the new plug-in loads, and an open
plug-in editor closes. The controls are input and output, ratio (4, 8, 12 or 20:1), attack and
release (1 to 7), mix, the COMP switch (the editor's attack OFF), circuit 1 or 2, sidechain
high-pass, and input and output trims in dB. The bottom light of the GR meter (IN) is lit
unless the plug-in is bypassed in its editor.
[Every control and its console column →](../devices/fg116/README.md)

### SSLBC2: SSL Native Bus Compressor 2

![SSLBC2 in Live](../devices/sslbc2/live.png)

Solid State Logic's bus compressor in the colours of its editor: threshold, makeup, attack,
release (with AUTO), ratio, sidechain high-pass filter and mix. An analog needle
shows the gain reduction from 0 to 20 dB, on the panel and in the console column, and its
backlight dims while IN is off in the plug-in's editor. Oversampling stays in the plug-in's editor, because it adds
latency that Live doesn't compensate inside a Max for Live device.
[Every control and its console column →](../devices/sslbc2/README.md)

### FGDyn: VM FG-Dynamics

![FGDyn in Live](../devices/fgdyn/live.png)

Slate Digital's 4K-style channel dynamics on a near-black panel. The compressor has
threshold (+4 to −26 dB), ratio (1:1 to ∞), release, and the HARD knee, LIN release and
fast-attack switches. The gate has threshold, range, release, the GATE/EXP switch and fast
attack. Mix, output and stereo link complete it. The bottom light of the GR meter (IN) is
lit unless the plug-in is bypassed in its editor.
[Every control and its console column →](../devices/fgdyn/README.md)

Not yet supported in any wrapper: external sidechain input. Leave the plug-in's sidechain
setting on *Internal*.

## Native Live devices

These Live devices appear in the console with no setup. Drop them on a track as usual.

| Device | In the console | Page |
|---|---|---|
| Channel EQ | high, mid gain and frequency, low, HPF, output | [Channel EQ](../devices/live_channeleq/README.md) |
| Compressor | threshold, ratio, attack, release, knee, mix, auto release, output, makeup | [Compressor](../devices/live_compressor/README.md) |
| Delay | left delay time, feedback, mix | [Delay](../devices/live_delay/README.md) |
| Echo | left delay time, feedback, reverb, mix | [Echo](../devices/live_echo/README.md) |
| EQ Eight | gain and frequency of the bands switched on, output, scale | [EQ Eight](../devices/live_eq8/README.md) |
| Glue Compressor | threshold, ratio, attack, release, range, mix, soft clip, makeup | [Glue Compressor](../devices/live_glue/README.md) |
| Reverb | size, decay, mix, width, freeze | [Reverb](../devices/live_reverb/README.md) |
| Saturator | drive, type, output, mix | [Saturator](../devices/live_saturator/README.md) |
| Utility | gain, width, balance, mono, left and right phase | [Utility](../devices/live_utility/README.md) |

Native devices have no GR meter in the console. Double-clicking their title bar shows them
in Live's Device View. The [device catalogue](../devices/README.md) has a page for every
supported device, with a picture of its console column and a list of its controls.

## Troubleshooting

| Problem | What to do |
|---|---|
| A track is missing from the console | The track has no supported device, or the device sits inside a rack chain that changed: press **RESCAN**. After each scan, the Max Console (open PoormansConsole in the Max editor, then **Window → Max Console**) lists each Max device that matched no profile, and the parameters it was missing. |
| A wrapper is silent or shows no knobs moving | Check that the plug-in is installed and licensed. Then reload the device. |
| The SSL passes audio unprocessed at first | The SSL plug-ins do that until their licence check completes, which takes a moment after loading. |
| A Set says SSL4KG.amxd is missing | The SSL4KG wrapper is called SSL4KGE since 0.6.0. Replace the device with SSL4KGE and set the panel again. |
| A wrapper's column has no GR meter reading, or its editor won't open from the console | The device was built before the console link was added. Replace it with the one in `dist/PoormansConsole/`. |
| A control in a column is dimmed | The device or section is switched off (ON, EQ IN, DYN IN…). For a native device, it can also mean this Live version doesn't have that parameter. |
| PoormansConsole does nothing | It must be on the **Master track**, inside Live. It doesn't work in standalone Max. |

## Changes

### 0.6.0

#### Features
- Knob rings are shaded darker towards the lower right, like the caps, so every knob looks lit from the upper left on the wrapper panels and in the console
- The SSL wrapper, renamed from SSL4KG to SSL4KGE, switches between the SSL 4K G and the SSL 4K E from a model selector on the panel, the console and Mira, with each model's colours; the SSL 4K B and SSL Native Channel Strip 2 are wrapped as their own devices, SSL4KB and SSLCS2. Live Sets that use the old SSL4KG device need it replaced with SSL4KGE

### 0.5.0

#### Features
- Live group tracks now show in the console as a bar in the group's colour above their tracks' columns; clicking the bar folds or unfolds the group, and folds made in Live are followed
- Clicking anywhere in a column's mix section (fader, pan, sends, SOLO/MUTE, meter or the space between) selects that track in Live
- The mix section's title carries the track's colour, and the selected track's whole mix section is lit
- When the console window is too small, only the device area scrolls (scroll bar or mouse wheel); group bars, headers and meters stay at the top and the mix section at the bottom
- Added a knob colour style guide (docs/knob-style-guide.md) covering cap and LED colours, EQ band colours, and rings and needles that mark a knob's role
- Every wrapper panel, console column and Mira remote follows the style guide: input, output and mix knobs have orange, blue and green rings, and compressor and gate needles show threshold (red), ratio (light blue), attack (green) and release (yellow), drawn light on dark caps and dark on light caps

#### Fixes
- Live's Reverb shows in the console again; its profile looked for a `PreDelay` parameter that Live 12 calls `Predelay`, and the strip now leaves pre-delay out

---

*The pictures in this manual are rendered from the device sources, not captured in Live.
Knobs show their initial values, and meters a steady test signal. `docs/manual/*.png` are
made by `python3 scripts/build_manual.py`, and the pictures under `docs/devices/` by
`python3 scripts/build_catalogue.py`. Rebuild them after changing a device or the console.*
