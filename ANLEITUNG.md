# Mini-Boombox

**[Auf MakerWorld drucken · Bambu Lab](https://makerworld.com/de/models/3872449) · [Montageanleitung (PDF)](Mini_Boombox_Montage_DE.pdf) · [English](README.md) · [Assembly guide (PDF)](Mini_Boombox_Assembly_EN.pdf)**

Mein Sohn war von den kleinen Boomboxen bei McDonald’s begeistert. Zu Weihnachten wollte ich ihm eine bauen, bei der ich die Musik selbst aussuchen kann. Auf seine Box musste ODB vom Wu-Tang Clan. Meine Nichte ist KATSEYE-Fan, also bekam sie eine violette Box mit einem rosa Auge und Sternen. Innen sind beide gleich. Über die USB-C-Buchse an der Seite lässt sich die Musik austauschen, ohne die Box aufzuschrauben.

![CAD-Ansicht der leeren Gehäuse für KATSEYE und ODB mit Vergleich der Farbwechsel](Mini-Boombox-CAD.png)

*Das Gehäuse mit Griff misst 66 × 63 × 20 mm. Taste und Rückwand kommen separat dazu.*

## Ein Profil auswählen und beide Platten drucken

Öffne eine der 3MF-Dateien **als Projekt** in Bambu Studio. Alle sechs Profile sind für den Bambu Lab A1 mit „Textured PEI Plate“ vorbereitet. Prüfe vor dem Slicen, ob Düse, Druckplatte und Filament zu deinem Drucker passen. Die geschätzten Zeiten gelten für beide Platten zusammen.

| Front | 0,4-mm-Düse · 0,20 mm Schichthöhe | 0,2-mm-Düse · 0,10 mm Schichthöhe |
|---|---|---|
| Basis ohne Motiv | [3MF · 1 h 30 min](Boombox_Basis_A1_0-4mm.3mf) | [3MF · 6 h 09 min](Boombox_Basis_A1_0-2mm.3mf) |
| KATSEYE · Violett und Rosa | [3MF · 1 h 40 min](Boombox_KATSEYE_A1_0-4mm.3mf) | [3MF · 7 h 02 min](Boombox_KATSEYE_A1_0-2mm.3mf) |
| Wu-Tang Clan · ODB · Schwarz und Goldgelb | [3MF · 1 h 43 min](Boombox_ODB_A1_0-4mm.3mf) | [3MF · 7 h 17 min](Boombox_ODB_A1_0-2mm.3mf) |

Für kleine Schrift empfehle ich die **0,2-mm-Düse**. Der rosa Streifen am Griff braucht keinen zusätzlichen Farbwechsel, weil er auf dem Druckbett in denselben Schichten wie die Schrift entsteht. Bei beiden Motiven wechselt der A1 auf Platte 1 mit der 0,4-mm-Düse dreimal die Farbe, mit der 0,2-mm-Düse siebenmal. Die Basis braucht auf keiner der beiden Platten einen Farbwechsel.

- **Platte 1** enthält das Gehäuse und die glatte Rückwand. Die Front liegt auf dem Druckbett. Kontrolliere Schrift und Motiv in der Vorschau von unten. Bei den beiden Motivvarianten bestimmt Filament 3 die Gehäusefarbe und Filament 4 die Akzentfarbe.
- **Platte 2** enthält Taste, Tasterbrücke und bereits beide Lautsprecherclips. Drucke sie einmal in der Akzentfarbe.

## Material und Montage

- [DONGKER GC01 mit Tastensteuerung](https://www.amazon.de/dp/B0D4VHZ3JP) und 36-mm-Lautsprecher. Vergleiche bei einem anderen Modul zuerst die Platinenmaße, die Position der USB-C-Buchse und den Lautsprecherrand.
- Acht Schrauben für Kunststoff, davon vier mit 2 × 6 mm für Brücke und Clips sowie vier mit 3 × 8 mm für die Rückwand. Prüfe die Länge am Druckteil.
- PLA, Schraubendreher und ein USB-C-Datenkabel. Am Prototyp kam auch etwas Heißkleber zum Einsatz.

Die **[Montageanleitung mit Fotos](Mini_Boombox_Montage_DE.pdf)** zeigt die Lage von Taster, Clips, Kabeln und Platine. Stelle vor dem Zuschrauben den kleinen Schiebeschalter zwischen den Batteriehaltern auf **Order** (Mitte, Non-loop Playback). Kopiere deine eigenen MP3- oder WAV-Dateien per USB-C auf das Modul. Wirf das Laufwerk sicher aus, ziehe das Kabel ab und schalte das Modul ein. Ein Druck spielt die Dateien einmal der Reihe nach ab. Ein zweiter Druck stoppt die Wiedergabe.

Halte lose Knopfzellen von Kindern fern. Verschraube alle vier Ecken der Rückwand und prüfe, dass die Batterien unzugänglich sind. [Hinweise zu Knopfzellen (englisch)](https://www.cpsc.gov/Safety-Education/Safety-Education-Centers/Button-Cell-Coin-Battery-Information-Center)

## Andere Drucker und eigene Anpassungen

Die neutralen STL-Dateien sind in Millimetern angelegt. Drucke den Clip zweimal und alle anderen Teile jeweils einmal.

| Teil | Anzahl | OpenSCAD-Auswahl `part` |
|---|---:|---|
| [Gehäuse mit Griff und Gitter](shell.stl) | 1 | `shell` |
| [Rückwand mit USB-C-Ausschnitt](back.stl) | 1 | `back` |
| [Taste mit 0,35-mm-Stift](button.stl) | 1 | `button` |
| [Tasterbrücke](bracket.stl) | 1 | `bracket` |
| [Lautsprecherclip für 2,0 mm Randhöhe](clip.stl) | **2** | `clip` |

Öffne [mini-boombox.scad](mini-boombox.scad) in OpenSCAD. Mit `layout` siehst du alle sechs Druckteile nebeneinander, mit `assembly` das zusammengebaute Gehäuse. Wähle zum Exportieren ein einzelnes Teil aus. Die Standardwerte entsprechen den fünf STL-Dateien. Für `rim_height` misst du die Höhe des äußeren Metallrands am Lautsprecher.

Für eine eigene Front kannst du mit der Basis ohne Motiv starten. Lass Lautsprecherlöcher und Taste frei und kontrolliere die Schrift von unten. Die KATSEYE- und ODB-Motive stecken in den jeweiligen 3MF-Projekten. Alle Rückwände sind neutral. Audiodateien sind im Download nicht enthalten.
