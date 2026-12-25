# Mini Boombox

**[Print on MakerWorld · Bambu Lab](https://makerworld.com/en/models/3872449) · [Assembly guide (PDF)](Mini_Boombox_Assembly_EN.pdf) · [Deutsch](ANLEITUNG.md) · [Montage (PDF)](Mini_Boombox_Montage_DE.pdf)**

I wanted to give someone a mixtape they could play with one button. The little McDonald’s boomboxes gave me the idea. For Christmas I made two versions, one for a Wu-Tang fan and one for a KATSEYE fan. They share the same speaker, button and sound board. You can change the music through the USB-C port without opening the case.

![CAD comparison of the violet KATSEYE and black ODB shells, with the last colour change marked for both nozzle sizes](Mini-Boombox-CAD.png)

*CAD view of the two empty shells. The 66 × 63 × 20 mm dimensions include the handle. The button and the back panel are separate parts.*

## Pick one print project

Open one 3MF **as a project** in Bambu Studio and print both plates once. These are Bambu Lab A1 projects with a Textured PEI Plate preset. Check the nozzle, build plate and material against your printer before slicing. Times are slicer estimates for both plates combined.

| Front | 0.4 mm nozzle · 0.20 mm layers | 0.2 mm nozzle · 0.10 mm layers |
|---|---|---|
| Plain, ready for your artwork | [3MF · 1 h 30 min](Boombox_Basis_A1_0-4mm.3mf) | [3MF · 6 h 09 min](Boombox_Basis_A1_0-2mm.3mf) |
| KATSEYE · violet and pink | [3MF · 1 h 40 min](Boombox_KATSEYE_A1_0-4mm.3mf) | [3MF · 7 h 02 min](Boombox_KATSEYE_A1_0-2mm.3mf) |
| Wu-Tang Clan · ODB · black and golden yellow | [3MF · 1 h 43 min](Boombox_ODB_A1_0-4mm.3mf) | [3MF · 7 h 17 min](Boombox_ODB_A1_0-2mm.3mf) |

I use the **0.2 mm nozzle for small lettering**. With the front against the bed, the stripe on the handle prints in the same layers as the lettering. The two themed projects need just three colour changes on plate 1 with the 0.4 mm nozzle, or seven with the 0.2 mm nozzle. Plate 2 stays single-colour. For a print without mid-plate swaps, choose the plain version.

- **Plate 1** has the shell and the plain back panel. View the sliced first layer from below to check the artwork and lettering. In the themed files, map filament 3 to the body and filament 4 to the accents.
- **Plate 2** has the button, bracket and both speaker clips. The plate already includes the second clip.

## Parts and assembly

- [DONGKER GC01 sound kit](https://www.amazon.de/dp/B0D4VHZ3JP), push-button version with a 36 mm speaker. If using another board, compare the USB-C position, board dimensions and speaker rim first.
- Four 2 × 6 mm screws for plastic for the bracket and clips, plus four 3 × 8 mm screws for the back. Check the lengths against your print.
- PLA, a screwdriver and a USB-C data cable. The prototype also uses a little hot glue.

**[Follow the illustrated assembly guide](Mini_Boombox_Assembly_EN.pdf)** for the button orientation, clip placement and wiring. Before closing the case, set the small slider between the battery holders to **Order** (middle position, non-loop playback). Copy your own MP3 or WAV files over USB-C, safely eject the drive, unplug and switch on. One press plays the files once in order. Press again to stop.

Keep loose coin cells away from children. Fit all four back screws and check that the batteries cannot be reached. [Coin cell safety](https://www.cpsc.gov/Safety-Education/Safety-Education-Centers/Button-Cell-Coin-Battery-Information-Center)

## Other printers and CAD

The STLs are the plain version in millimetres. Print one of each part except the clip.

| Part | Quantity | OpenSCAD `part` |
|---|---:|---|
| [Front shell with grille and handle](shell.stl) | 1 | `shell` |
| [Back panel with USB-C opening](back.stl) | 1 | `back` |
| [Button cap with 0.35 mm stem](button.stl) | 1 | `button` |
| [Switch bracket](bracket.stl) | 1 | `bracket` |
| [Speaker clip for a 2.0 mm rim](clip.stl) | **2** | `clip` |

Open [mini-boombox.scad](mini-boombox.scad) in OpenSCAD. Select `layout` to see all six pieces, `assembly` to check the fit, or a single part to render and export. The default parts reproduce the five STLs. Measure the outer metal rim of the speaker before adjusting `rim_height`.

To make your own design, start with the plain 3MF. Keep the grille and button clear and check the text from the underside in Preview. The KATSEYE and ODB artwork is embedded in the themed 3MF files. All back panels are blank. No audio files are included.
