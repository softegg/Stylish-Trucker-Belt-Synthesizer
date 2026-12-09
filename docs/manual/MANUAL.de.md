# Stylish! – Bedienungsanleitung (Deutsch)

*English version: [MANUAL.en.md](MANUAL.en.md)*

Diese Anleitung beschreibt die Firmware in [`src/Stylish/Stylish.pde`](../../src/Stylish/Stylish.pde).
Sie basiert auf dem originalen [Quick Manual (PDF)](../Stylish%20Belt%20Synthesizer%20Quick%20Manual.pdf) und auf dem Quellcode.
Wo sich beide widersprechen, gilt hier der Code.

---

## 1. Was ist das? – Schnellstart

**Stylish!** ist ein kleiner Synthesizer, den du als Gürtelschnalle tragen kannst.
Du spielst ihn wie ein Stylophone: Du tippst mit einem Metallstift (dem **Stylus**) auf die Tasten.

- Er spielt **immer nur einen Ton gleichzeitig** (er ist „monophon“).
- Er hat **25 Tasten** (zwei Oktaven von C bis C, mit den schwarzen Tasten).
- Er hat **25 eingebaute Sounds**. Du kannst sie verändern und eigene speichern.
- Ein **Ring aus 16 bunten Lämpchen** um den Lautsprecher zeigt dir, was gerade passiert.
- Neben dem Lautsprecher gibt es **4 runde Kontaktflächen** (die „Knöpfe“). Die „drückst“ du ebenfalls, indem du sie mit dem Stylus berührst.

### Schnellstart

1. **Batterien rein.** Stylish! braucht seine Batterien, auch wenn du ihn per USB mit Strom versorgst. (Nur mit USB kann er hoch pfeifen.)
2. **Einschalten und Lautstärke einstellen.** Dreh am **Lautstärke-/Ein-Rad** an der oberen Kante. Das erste Stück schaltet ihn ein, weiterdrehen macht ihn lauter.
3. **Spielen.** Berühre eine Taste mit dem Stylus. Heb den Stylus ab, um den Ton zu beenden. Tippe oder gleite über die Tasten, um eine Melodie zu spielen.
4. **Kopfhörer** (optional): in die Kopfhörerbuchse stecken. Der Lautsprecher geht dann aus.

Wenn nichts spielt, läuft ein kleines Regenbogenlicht im Kreis. Wenn du spielst, zeigt ein Lämpchen, welche Taste du spielst (tiefe Tasten am Anfang des Rings, hohe Tasten weiter herum), in einer Farbe, die von der Taste abhängt.

Nach dem Einschalten startet Stylish! immer mit **Sound 0** (der tiefsten Taste).

**Pflege:** Der Verstärker kann bei langem Spielen warm werden – gönn ihm ab und zu eine Pause. Halte das Gerät von Hitze fern (heißes Auto, pralle Sonne), denn die 3D-gedruckten Teile können schmelzen. Das Holz mag kein Wasser. Das Kabel vom Stylus ist empfindlich.

### Die Tastatur

Die Tasten sind von **0 bis 24** durchnummeriert, von der tiefsten (links) bis zur höchsten (rechts).
Diese Nummern findest du überall in dieser Anleitung: Mit den Tasten wählst du auch Sounds, Einstellungen und Werte aus.

```
Schwarze Tasten:  1   3       6   8  10      13  15      18  20  22
Weiße Tasten:   0   2   4   5   7   9  11  12  14  16  17  19  21  23  24
Ton:            C   D   E   F   G   A   H   C   D   E   F   G   A   H   C
```

Tipp: Taste **12** ist das C in der Mitte, Taste **24** ist die letzte Taste rechts.

---

## 2. Die 4 Knöpfe (Kontaktflächen)

Die vier runden Flächen liegen in einer Reihe neben dem Lautsprecher. Von außen nach innen (siehe Seite 3 im Quick Manual):

| Fläche | Name in dieser Anleitung | Name im Quick Manual | Farbe im Ring | Was sie macht |
|---|---|---|---|---|
| 1. | **Sound** | Patch Select | blau | Einen der 25 Sounds auswählen |
| 2. | **Speichern** | Patch Write | rot | Den aktuellen Sound in einen der 25 Plätze speichern |
| 3. | **Bearbeiten** | Parameter Edit | grün | Eine Einstellung des aktuellen Sounds ändern |
| 4. | **System** | System Parameter Edit | gelb | Eine allgemeine Einstellung ändern (LED-Helligkeit, Stimmung) |

Alle vier funktionieren gleich:

1. **Tippe auf die Fläche** (mit dem Stylus berühren, dann abheben). Der Ring blinkt in der Farbe der Fläche.
2. **Tippe auf Tasten**, um auszuwählen. Du hörst jedes Mal einen Ton. Du kannst so oft tippen, wie du willst, bis es dir gefällt. **Heb den Stylus zwischen zwei Tipps ab** – von Taste zu Taste gleiten zählt nicht als neue Auswahl.
3. **Tippe noch einmal auf dieselbe Fläche**, um zu bestätigen. Der Ring wird wieder normal und du kannst spielen.
4. Zum **Abbrechen** tippst du stattdessen auf eine *andere* Fläche (beachte die Warnungen unten – Abbrechen klappt nicht immer so, wie man denkt).

Solange du auswählst, spielen die Tasten nicht normal. Schließ immer mit Schritt 3 (oder 4) ab.

> Hinweis zur 4. Fläche: Innen ist die 4. Fläche über zwei winzige Dioden mit der 2. und 3. Fläche verbunden. Für den Computer sieht das Berühren der 4. Fläche so aus, als würdest du die 2. und 3. Fläche gleichzeitig berühren. Das ist ein normaler Trick in der Schaltung, kein Fehler.

### 2.1 Sound-Fläche – einen Sound auswählen

1. Tippe auf **Sound**. Der Ring blinkt **blau**. Dazwischen zeigt ein weißer Balken die Nummer deines aktuellen Sounds.
2. Tippe auf eine Taste **0–24**. Stylish! lädt diesen Sound und spielt einen Ton, damit du ihn hörst.
3. Probier andere Tasten, bis dir einer gefällt.
4. Tippe noch einmal auf **Sound**, um ihn zu behalten.

*Abbrechen:* Tippe auf eine andere Fläche. Du bekommst den Sound zurück, den du vorher hattest – so, wie er gespeichert ist. **Änderungen, die du mit Bearbeiten gemacht und nicht gespeichert hast, sind dann weg.**

**Beispiel:** „Ich will Sound 5.“ → tippe *Sound*, tippe Taste *5*, tippe *Sound*.

### 2.2 Speichern-Fläche – deinen Sound speichern

1. Tippe auf **Speichern**. Der Ring blinkt **rot** (ziemlich schwach). Ein weißer Balken zeigt die aktuelle Platznummer.
2. Tippe auf eine Taste **0–24**, um den **Platz** zu wählen, den du überschreiben willst. Du hörst den Sound, der *gerade* auf diesem Platz liegt (damit du weißt, was du ersetzt).
3. Tippe noch einmal auf **Speichern**. Dein Sound wird auf diesen Platz geschrieben und dauerhaft gespeichert (er bleibt auch nach dem Ausschalten erhalten). Dieser Platz ist jetzt dein aktueller Sound.

*Abbrechen:* Tippe auf eine andere Fläche. Es wird nichts gespeichert und du behältst deinen aktuellen Sound, auch mit deinen ungespeicherten Änderungen.

**Schnell auf denselben Platz speichern:** Tippe *Speichern* und gleich danach noch einmal *Speichern* (ohne eine Taste zu berühren). Deine Änderungen landen dann auf dem Platz, den du gerade benutzt.

**Beispiel:** „Meinen Sound als Sound 20 speichern.“ → tippe *Speichern*, tippe Taste *20*, tippe *Speichern*.

### 2.3 Bearbeiten-Fläche – eine Einstellung des Sounds ändern

Das geht in zwei Schritten: Erst wählst du, **welche Einstellung**, dann **ihren Wert**.

1. Tippe auf **Bearbeiten**. **Eine Hälfte** des Rings blinkt **grün**.
2. Tippe auf eine Taste, um die **Einstellung** zu wählen (siehe Liste in [Abschnitt 4](#4-einstellungen--was-jede-einstellung-macht)). Zum Beispiel Taste 11 = Filter-Helligkeit.
3. Jetzt blinkt die **andere Hälfte** des Rings grün. Dazwischen zeigt der Ring nacheinander zwei weiße Balken: zuerst die Nummer der Einstellung, dann ihren aktuellen Wert.
4. Tippe auf die Tasten **0–24**, um den **Wert** zu wählen. Die Änderung passiert sofort und du hörst einen Ton. Probier so viele Werte, wie du willst.
5. Tippe noch einmal auf **Bearbeiten**, um den Wert zu behalten.

Für eine weitere Einstellung fängst du wieder bei Schritt 1 an.

**Wichtig:** Deine Änderung bleibt nur so lange, bis du einen anderen Sound wählst oder ausschaltest. Damit sie bleibt, **speichere sie** mit der Speichern-Fläche.

> **Achtung – Abbrechen macht hier nichts rückgängig.** Wenn du beim Wählen eines Werts auf eine andere Fläche tippst, geht die Firmware *nicht* zum alten Wert zurück. Stattdessen stellt sie die Einstellung auf einen anderen, mehr oder weniger zufälligen Wert (eine Zahl, die sie sich vorher gemerkt hat). Wenn du dich vertippt hast, tippe lieber den alten Wert nochmal und bestätige mit *Bearbeiten*. Oder lade den gespeicherten Sound neu: *Sound* tippen, die Taste deines aktuellen Sounds tippen, *Sound* tippen.

**Beispiel:** „Der Sound soll langsam ausklingen, wenn ich den Stylus abhebe.“ → tippe *Bearbeiten*, tippe Taste *9* (Release), tippe Taste *20*, tippe *Bearbeiten*.

### 2.4 System-Fläche – allgemeine Einstellungen

Funktioniert genau wie *Bearbeiten*, aber der Ring blinkt **gelb** und du änderst Einstellungen für das ganze Gerät, nicht für den Sound.

1. Tippe auf **System**. Eine Hälfte des Rings blinkt **gelb**.
2. Tippe Taste **0**, **1** oder **2**, um die Einstellung zu wählen (siehe [Abschnitt 4.3](#43-system-einstellungen-system-fläche)).
3. Die andere Hälfte des Rings blinkt gelb. Tippe eine Taste, um den Wert zu wählen.
4. Tippe noch einmal auf **System**, um ihn zu behalten.

System-Einstellungen werden **nicht gespeichert**. Nach Aus- und Einschalten sind sie wieder normal.

> **Achtung – Abbrechen macht auch hier nichts rückgängig.** Wie bei Bearbeiten kann Abbrechen einen falschen Wert einstellen (zum Beispiel ist dann plötzlich die ganze Tastatur eine Oktave tiefer). Zum Reparieren stellst du den Wert einfach neu ein: Taste **12** ist bei beiden Stimmungs-Einstellungen „normal“.

**Beispiel:** „Alles eine Oktave höher spielen.“ → tippe *System*, tippe Taste *1*, tippe Taste *24*, tippe *System*.

---

## 3. Die 25 Sounds

Das sind die Sounds, die in der Firmware eingebaut sind. **Die Namen sind unsere eigenen Vermutungen** – wir haben sie aus den Einstellungen im Code abgeleitet. Offizielle Namen gibt es nicht. Auf deinem Gerät können auch andere Sounds liegen, falls jemand sie überschrieben hat.

So wählst du einen aus: *Sound* tippen, Taste tippen, *Sound* tippen.

| Taste | Name (Vermutung) | Wie es wahrscheinlich klingt |
|---|---|---|
| 0 | Quinten-Lead | Zwei helle Sägezahn-Wellen, die zweite eine Quinte höher. Voller, klassischer Synthie-Sound. Klingt lange aus. Das ist der Sound nach dem Einschalten. |
| 1 | Sinus-Orgel | Zwei weiche, reine Sinus-Wellen im Oktavabstand, etwas Rauschen. Wie eine einfache Orgel oder Flöte. Hört sofort auf. |
| 2 | Chip-Zupfer | Zwei Rechteck-Wellen im Quintabstand, kurz und gezupft, etwas kratzig. Wie ein altes Videospiel. |
| 3 | Sanfte Rechteck-Orgel | Zwei Rechteck-Wellen im Oktavabstand, setzt sanft ein, klingt lange aus. Näselnd, orgelartig. |
| 4 | Gedämpftes Rechteck | Wie der Chip-Sound, aber dunkler und gehalten, mit langem Ausklang. |
| 5 | Helles Rechteck | Zwei Rechteck-Wellen eine Oktave höher, hell, blechbläserartig. |
| 6 | Hohler Teppich | Weiche Dreieck- und Sinus-Wellen, sanft und rund, mit sehr langem Ausklang. |
| 7 | Hohes Pfeifen | Sehr hohe Sägezahn-Töne, quietschig und hell, mit langsamem Schweben. |
| 8 | Langsames Anschwellen | Dunkle Rechteck-Wellen, die langsam einblenden (fast 1 Sekunde). Flächig. |
| 9 | Wah-Wackler | Rechteck-Wellen mit einem „Wah“, das auf und ab geht, und deutlichem Vibrato (wackelnde Tonhöhe). |
| 10 | Ambient-Fläche | Sägezahn und Dreieck, blendet langsam ein (1 s) und sehr langsam aus (5 s). Spacig. |
| 11 | Klick / Kick | Sehr kurzer, dunkler Rausch-Klick. Wahrscheinlich als Trommel gedacht (Bassdrum-artig). |
| 12 | Snare | Kurzer, heller Rausch-Stoß. Wahrscheinlich als Snare-Trommel gedacht. |
| 13 | Sirene | Blendet langsam ein, dann springt die Tonhöhe zwischen zwei Tönen hin und her. Wie eine Sirene. |
| 14 | Verklingender Zupfer | Zwei Sägezähne im Quintabstand, die hell anfangen und langsam leiser und dunkler werden, mit sanftem Vibrato. |
| 15 | Tremolo | Sägezahn-Sound, dessen Lautstärke rhythmisch pulsiert (etwa 1,5-mal pro Sekunde). |
| 16 | Sturzflug-Lead | Wie Sound 0, aber die Tonhöhe rutscht nach unten, wenn du den Stylus abhebst. |
| 17 | Becken / Wind | Langes Rauschen, das langsam verklingt (5 s). Wahrscheinlich ein Becken- oder Wind-Effekt. |
| 18 | Vibrato-Lead | Sägezahn plus Rechteck eine Oktave tiefer, mit Vibrato. Ein typischer Solo-Sound. |
| 19 | Triller | Rechteck-Wellen, deren Tonhöhe schnell zwischen zwei Tönen springt. Hört sofort auf. |
| 20 | Glöckchen | Sehr kurzes, helles Dreieck-„Pling“, wie eine kleine Glocke oder ein Marimbaphon. |
| 21 | Seekranker Zupfer | Gezupfte Sägezähne im Oktavabstand mit langsamem, weitem Vibrato. |
| 22 | Rattern | Extrem tiefes Brummen / Rattern mit Rauschen. Eher ein Effekt als ein Ton. |
| 23 | Breite Fläche | Hoher Sägezahn über einem sehr tiefen Dreieck, sanfter Einsatz, eher dunkel. |
| 24 | Helle Orgel | Zwei Rechteck-Wellen im Abstand von zwei Oktaven, hell und orgelartig, leichtes Vibrato. Hört sofort auf. |

Die Sounds 11, 12, 17 und 22 benutzen Oszillatoren, die so tief gestimmt sind, dass du eigentlich keinen Ton hörst – vor allem Klicks und Rauschen. Deshalb taugen sie als Schlagzeug- und Effekt-Sounds.

---

## 4. Einstellungen – was jede Einstellung macht

### 4.1 Eine winzige Synthesizer-Stunde

Ein Synthesizer erzeugt Klang aus dem Nichts. Stylish! hat diese Bausteine:

| Baustein | Was das ist | Bild aus dem Alltag |
|---|---|---|
| **Oszillator** (2×) | Der Teil, der den Ton macht. Er schwingt sehr schnell. | Die Saite einer Gitarre. Stylish! hat zwei „Saiten“, die gleichzeitig spielen. |
| **Wellenform** | Die Form der Schwingung. Sie bestimmt die Grundfarbe des Klangs. | Sinus = weiches Pfeifen. Dreieck = weiche Flöte. Rechteck = hohl, wie ein Videospiel. Sägezahn = hell, schnarrend, wie eine Trompete. |
| **Oktave** | Derselbe Ton, nur höher oder tiefer. Eine Oktave höher = doppelt so schnelle Schwingung. | Ein Mann und ein Kind singen dasselbe Lied. |
| **Notenversatz** | Verschiebt Oszillator 2 (oder 1) um ein paar Halbtöne (Tasten) nach oben. | Zwei Leute singen gleichzeitig verschiedene Töne – ein Akkord. |
| **Verstimmung** (Detune) | Verstimmt die beiden Oszillatoren ganz leicht gegeneinander. | Zwei Geigen, die nie ganz genau gleich gestimmt sind – klingt voller, „schwebender“. |
| **Rauschen** | Zischen, wie ein schlecht eingestelltes Radio. | Wind, Atem, Snare-Trommel. |
| **Filter** | Nimmt die hohen, hellen Anteile aus dem Klang. | Wie wenn du beim Sprechen die Hand vor den Mund hältst – der Klang wird dumpf. |
| **Resonanz** | Lässt den Filter an seiner Kante „singen“ oder „pfeifen“. | Wie wenn du „wah“ oder „joi“ sagst. |
| **Hüllkurve (ADSR)** | Steuert, wie sich der Klang mit der Zeit ändert: wie er anfängt, wie er gehalten wird und wie er endet. | Klavier: sofort laut, dann langsam leiser. Geige: kann leise anfangen und lauter werden. |
| **LFO** („Low Frequency Oscillator“, langsamer Oszillator) | Eine langsame, unhörbare Welle, die eine andere Einstellung ständig hoch und runter bewegt. | Eine Hand, die langsam an einem Knopf hin und her dreht. |

**Die Hüllkurve (ADSR)** hat vier Teile:

- **A – Attack (Anstieg)**: wie lange der Klang braucht, um laut zu werden, nachdem du eine Taste berührst. Kurz = „klick, da ist er“. Lang = langsames Einblenden.
- **D – Decay (Abfall)**: wie lange er danach braucht, um auf den Sustain-Pegel zu fallen.
- **S – Sustain (Halten)**: wie laut der Klang bleibt, solange du die Taste hältst. 0 = er verklingt, auch wenn du die Taste hältst (wie ein Klavier oder eine Trommel).
- **R – Release (Ausklang)**: wie lange der Klang zum Ausklingen braucht, nachdem du den Stylus abhebst.

### 4.2 Sound-Einstellungen (Bearbeiten-Fläche)

Tippe *Bearbeiten*, dann die Taste aus der ersten Spalte, dann eine Wert-Taste (0–24), dann *Bearbeiten*.

„Wert 0“ heißt die Taste ganz links, „Wert 24“ die Taste ganz rechts.

| Taste | Einstellung | Was die Werte machen |
|---|---|---|
| 0 | **Oszillator 1: Wellenform + Oktave** | Siehe Tabelle unten. |
| 1 | **Oszillator 1: Notenversatz** | Verschiebt Oszillator 1 um 0–24 Halbtöne nach oben. 0 = keine Änderung, 7 = eine Quinte, 12 = eine Oktave, 24 = zwei Oktaven. |
| 2 | **Oszillator 2: Wellenform + Oktave** | Wie Taste 0, für Oszillator 2. |
| 3 | **Oszillator 2: Notenversatz** | Wie Taste 1, für Oszillator 2. Nimm 7 oder 12 für einen „fetten“ Zweiklang, 0 für Gleichklang. |
| 4 | **Rauschen** | 0 = kein Rauschen, 24 = viel. Das Rauschen wird in Oszillator 2 gemischt – du hörst es also nur, wenn Oszillator 2 klingt. |
| 5 | **Verstimmung** (Detune) | 0 = beide Oszillatoren genau gleich gestimmt. Höher = stärker verstimmt (bis etwa einen halben Halbton pro Oszillator). Kleine Werte (1–5) machen den Klang „fetter“. |
| 6 | **Attack** (Hüllkurve) | Einblendzeit. 0 = 10 ms (sofort) … 12 = 0,2 s … 21 = 1 s … 24 = 8 s. |
| 7 | **Decay** (Hüllkurve) | Zeit bis zum Sustain-Pegel. Gleiche Zeiten wie Attack. |
| 8 | **Sustain** (Hüllkurve) | Lautstärke beim Halten der Taste. 0 = still (Klang verklingt), 12 = etwa halb, 24 = fast voll. |
| 9 | **Release** (Hüllkurve) | Ausklingzeit nach dem Abheben. Gleiche Zeiten wie Attack. |
| 10 | **Filter-Resonanz** | Wie stark der Filter „pfeift“. **0 = am stärksten**, 24 = am schwächsten. (Ja, verkehrt herum.) |
| 11 | **Filter-Helligkeit** (Cutoff) | **0 = ganz offen (am hellsten)**, 24 = sehr dumpf. (Auch verkehrt herum.) |
| 12 | **LFO-Wellenform** | Die Form des langsamen Wackelns: 0–5 Sägezahn, 6–11 Rechteck, 12–17 Dreieck, 18–24 Sinus. Rechteck lässt die Tonhöhe zwischen zwei Tönen springen statt zu gleiten. |
| 13 | **LFO-Tempo** | 0 = sehr langsam (einmal in 10 Sekunden) … 9 = einmal pro Sekunde … 19 = 4-mal pro Sekunde … 24 = 20-mal pro Sekunde. |
| 14 | *(noch ohne Wirkung)* | Reserviert – „LFO-Rampe“. Im Quick Manual als *FUTURE* markiert. |
| 15 | *(noch ohne Wirkung)* | Reserviert – „Pulsbreite“. |
| 16 | **Hüllkurve → Filter** | Wie stark die Hüllkurve den Filter während eines Tons öffnet. 0 = gar nicht, 24 = stark. Ergibt ein „Zupfen“ oder „Wah“ am Anfang des Tons. |
| 17 | **Hüllkurve → Tonhöhe** | Die Tonhöhe folgt der Hüllkurve: Sie gleitet in den Ton hinein und rutscht nach dem Abheben nach unten. 0–12: beide Oszillatoren, 13–24: nur Oszillator 1. Größere Zahl innerhalb der Gruppe = stärkeres Gleiten. *In der aktuellen Firmware haben die kleinen Werte (1–6 und 13–18) keine hörbare Wirkung.* |
| 18 | *(noch ohne Wirkung)* | Reserviert – „Hüllkurve → Pulsbreite“. |
| 19 | *(noch ohne Wirkung)* | Reserviert – „Hüllkurve → Rauschen“. |
| 20 | **LFO → Filter** | Der LFO bewegt die Filter-Helligkeit. 0 = gar nicht, 24 = stark. Nur während ein Ton klingt. |
| 21 | **LFO → Tonhöhe** (Vibrato) | Wie weit die Tonhöhe wackelt. 0 = gar nicht, 4 = ein kleines bisschen, 19 = ein Halbton, 22 = 5 Halbtöne, 24 = eine ganze Oktave. |
| 22 | **LFO → Lautstärke** (Tremolo) | Wie stark die Lautstärke pulsiert. 0 = gar nicht, 24 = stark. |
| 23 | *(noch ohne Wirkung)* | Reserviert – „LFO → Pulsbreite“. |
| 24 | **LFO → Rauschen** | In der aktuellen Firmware lässt das das Rauschen *nicht* pulsieren. Es macht das Rauschen nur etwas leiser (bis etwa zur Hälfte). |

**Wellenform + Oktave (Tasten 0 und 2):**

| Wert-Tasten | Wellenform | Klang |
|---|---|---|
| 0–5 | Sägezahn | hell, schnarrend |
| 6–11 | Rechteck | hohl, wie ein Videospiel |
| 12–17 | Dreieck | weich, flötenartig |
| 18–23 | Sinus | sehr weich, rein |
| 24 | Sinus | (wie 18) |

Innerhalb jeder Gruppe ist die erste Taste die tiefste Oktave und die letzte die höchste (Oktave 1 bis 6).
Die Oktaven 1–3 sind sehr tief – oft eher ein Brummen oder Klicken als ein Ton. Die meisten eingebauten Sounds benutzen Oktave 4 (Wert 3, 9, 15 oder 21). Dort ist die tiefste Taste ein tiefes C (etwa 65 Hz).

### 4.3 System-Einstellungen (System-Fläche)

Tippe *System*, dann die Taste aus der ersten Spalte, dann eine Wert-Taste, dann *System*.
Diese Einstellungen gehen beim Ausschalten verloren.

| Taste | Einstellung | Was die Werte machen | Normalwert |
|---|---|---|---|
| 0 | **LED-Helligkeit** | **0 = am hellsten**, 24 = am dunkelsten. (Verkehrt herum!) | etwa 22 |
| 1 | **Grobstimmung** (Transponieren) | Verschiebt die ganze Tastatur in Halbtönen nach oben oder unten. 12 = normal, 0 = eine Oktave tiefer, 24 = eine Oktave höher, 13 = einen Halbton höher. | 12 |
| 2 | **Feinstimmung** | Verschiebt die Tonhöhe ein winziges Stück, in Schritten von 1/12 Halbton (etwa 8 Cent). 12 = normal, 0 = einen Halbton tiefer, 24 = einen Halbton höher. Damit stimmst du dich auf ein anderes Instrument ein. | 12 |
| 3–24 | *(ohne Wirkung)* | Nicht belegt. | – |

---

## 5. Speichern, Wiederherstellen, Lichter, Fehlersuche

### 5.1 Eigenen Sound bauen und speichern – ein komplettes Beispiel

1. Wähl einen Start-Sound: *Sound* → Taste **0** → *Sound*.
2. Mach den zweiten Oszillator zur Rechteck-Welle: *Bearbeiten* → Taste **2** → Taste **9** → *Bearbeiten*.
3. Gib ihm einen langsamen Ausklang: *Bearbeiten* → Taste **9** → Taste **21** → *Bearbeiten*.
4. Füg etwas Vibrato hinzu: *Bearbeiten* → Taste **21** → Taste **10** → *Bearbeiten*.
5. Speichere ihn auf Platz 24: *Speichern* → Taste **24** → *Speichern*.

Ab jetzt bekommst du mit *Sound* → Taste **24** → *Sound* deinen Sound – auch nach dem Ausschalten.

### 5.2 Rückgängig machen / einen Sound zurückholen

- **Ungespeicherte Änderungen:** Lade den Sound einfach neu (*Sound* → seine Taste → *Sound*). Dann hast du wieder die gespeicherte Version.
- **Einen eingebauten Sound überschrieben:** Es gibt **keinen „Werkseinstellungen“-Knopf**. Die eingebauten Sounds aus Abschnitt 3 stecken nur in der Firmware. Um sie zurückzubekommen, musst du den Flash-Speicher des Mikrocontrollers komplett löschen und die Firmware neu aufspielen (dafür brauchst du einen Programmer/Computer – eher etwas für Fortgeschrittene). Oder du baust den Sound mit den Einstellungen von Hand nach.
- **Halte die Sound-Fläche beim Einschalten nicht gedrückt.** Das ist *kein* Reset. In der aktuellen Firmware lädt das die Sounds aus dem Speicher, selbst wenn dort noch nie etwas gespeichert wurde – das kann kaputte Sounds ergeben.

### 5.3 Was die Lichter bedeuten

| Was du siehst | Bedeutung |
|---|---|
| Ein Regenbogen-Punkt läuft im Kreis | Bereit, nichts spielt. |
| Ein farbiges Licht, das mit dem Ton verblasst | Ein Ton spielt. Position und Farbe zeigen die Taste (tiefe Tasten am Anfang des Rings, hohe weiter herum). |
| Ganzer Ring blinkt **blau** | Sound-Fläche: Sound auswählen. |
| Ganzer Ring blinkt **rot** (schwach) | Speichern-Fläche: Speicherplatz auswählen. |
| **Eine Hälfte** blinkt **grün** | Bearbeiten-Fläche, Schritt 1: Einstellung wählen. |
| **Andere Hälfte** blinkt **grün** | Bearbeiten-Fläche, Schritt 2: Wert wählen. |
| **Eine Hälfte** / **andere Hälfte** blinkt **gelb** | System-Fläche, Schritt 1 / Schritt 2. |
| Weißer Balken (weiße Spitze, grauer Schweif) zwischen dem Blinken | Eine Zahl als „Balkenanzeige“: Je länger der Balken, desto höher die Zahl (0–24 einmal rund um den Ring). In Schritt 2 siehst du nacheinander zwei Balken: zuerst die Nummer der Einstellung, dann ihren Wert. |

### 5.4 Fehlersuche

| Problem | Probier das |
|---|---|
| Gar kein Ton | Dreh das Lautstärke-Rad weiter auf. Prüf die Batterien. Zieh die Kopfhörer raus (die schalten den Lautsprecher ab). |
| Hohes Pfeifen | Du bist nur über USB versorgt, ohne Batterien. Leg Batterien ein. |
| Tasten spielen nichts / spielen komische Töne | Du bist vielleicht noch in einem Menü (der Ring blinkt). Tippe noch einmal auf die Fläche mit dieser Farbe, um abzuschließen. |
| Eine Taste wird beim Auswählen nicht angenommen | Heb den Stylus zwischen den Tipps ganz ab. Halt den Stylus einen Moment ruhig – sehr kurze Berührungen werden ignoriert. |
| Plötzlich ist alles höher oder tiefer | Grob- oder Feinstimmung wurde verändert (vielleicht durch Abbrechen einer System-Einstellung). Stell beide auf 12: *System* → **1** → **12** → *System* und *System* → **2** → **12** → *System*. Oder aus- und wieder einschalten. |
| Eine Einstellung springt nach dem Abbrechen auf einen komischen Wert | Bekannte Eigenheit der Firmware (siehe 2.3). Stell den Wert neu ein oder lade den Sound neu. |
| Meine Änderungen sind weg | Änderungen bleiben nur nach *Speichern*. Einen anderen Sound wählen oder Ausschalten verwirft ungespeicherte Änderungen. |
| Manche Einstellungen bewirken nichts | Die Einstellungen 14, 15, 18, 19 und 23 sind noch nicht eingebaut. Manche wirken auch nur zusammen mit anderen: z. B. braucht LFO → Tonhöhe ein LFO-Tempo, und Rauschen braucht Oszillator 2. |
| Die LEDs sind zu hell / zu dunkel | *System* → **0** → Wert → *System*. Denk dran: kleinere Zahl = heller. |
| Der Ton wird leise oder das Gerät warm | Der Verstärker kann überhitzen. Lass ihn ausruhen. |
| Die 4. Fläche (System) reagiert nicht | Sie arbeitet intern über die 2. und 3. Fläche. Wenn die 2. und 3. Fläche gehen, die 4. aber nicht, ist vielleicht eine Diode oder Lötstelle kaputt. |
| Batterien wechseln | Die zwei Schrauben auf der Rückseite rausdrehen, die Front abnehmen, die Platine vorsichtig anheben, die Batterien darunter wechseln, alles wieder zusammenbauen. Die Schrauben nicht zu fest anziehen (sie sitzen im Holz). |
