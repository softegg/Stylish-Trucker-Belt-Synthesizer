# Stylish! – User Manual (English)

*Deutsche Version: [MANUAL.de.md](MANUAL.de.md)*

This manual describes the firmware in [`src/Stylish/Stylish.pde`](../../src/Stylish/Stylish.pde).
It is based on the original [Quick Manual (PDF)](../Stylish%20Belt%20Synthesizer%20Quick%20Manual.pdf) and on the source code.
Where the two disagree, this manual follows the code.

---

## 1. What is this? – Quick start

**Stylish!** is a small synthesizer you can wear as a belt buckle.
You play it like a Stylophone: you touch a metal pen (the **stylus**) to the keys.

- It plays **one note at a time** (it is "monophonic").
- It has **25 keys** (two octaves, from C to C, including the black keys).
- It has **25 built-in sounds**. You can change them and save your own.
- A **ring of 16 coloured lights** around the speaker shows what is going on.
- There are **4 round touch pads** (the "buttons") next to the speaker. You "press" them by touching them with the stylus, too.

### Quick start

1. **Batteries in.** Stylish! needs its batteries, even when you use USB power. (On USB power only, it may make a high whistling noise.)
2. **Switch on and set the volume.** Turn the **volume / power wheel** on the top edge. The first bit of turning switches it on, turning further makes it louder.
3. **Play.** Touch a key with the stylus. Lift the stylus to stop the note. Slide or tap to play a melody.
4. **Headphones** (optional): plug them into the headphone jack. The speaker turns off.

When nothing is playing, a little rainbow light runs around the ring. When you play, one light shows which key you play (low keys on one side, high keys further around the ring), in a colour that depends on the key.

After switching on, Stylish! always starts with **sound 0** (the lowest key).

**Care:** the amplifier can get warm when you play for a long time – give it a break now and then. Keep it away from heat (hot car, direct sun), because the 3D-printed parts can melt. The wood does not like water. The stylus wire is delicate.

### The keyboard

The keys are numbered **0 to 24** from the lowest (left) to the highest (right).
These numbers are used everywhere in this manual: you also use the keys to pick sounds, settings and values.

```
Black keys:   1   3       6   8  10      13  15      18  20  22
White keys: 0   2   4   5   7   9  11  12  14  16  17  19  21  23  24
Note:       C   D   E   F   G   A   B   C   D   E   F   G   A   B   C
```

Tip: key **12** is the C in the middle, key **24** is the last key on the right.

---

## 2. The 4 buttons (touch pads)

The four round pads sit in a row next to the speaker. From the outside in (see page 3 of the Quick Manual):

| Pad | Name in this manual | Name in the Quick Manual | Ring colour | What it does |
|---|---|---|---|---|
| 1st | **Sound** | Patch Select | blue | Choose one of the 25 sounds |
| 2nd | **Save** | Patch Write | red | Save the current sound into one of the 25 slots |
| 3rd | **Edit** | Parameter Edit | green | Change a setting of the current sound |
| 4th | **System** | System Parameter Edit | yellow | Change a global setting (LED brightness, tuning) |

All four work the same way:

1. **Tap the pad** (touch it with the stylus, then lift). The ring flashes in the pad's colour.
2. **Tap keys** to choose. You hear a note each time. You can tap as often as you like until you are happy. **Lift the stylus between taps** – sliding from key to key does not count as a new choice.
3. **Tap the same pad again** to confirm. The ring goes back to normal and you can play.
4. To **cancel**, tap one of the *other* pads instead (see the warnings below – cancelling does not always work as expected).

While you are choosing, the keys do not play normally. Always finish with step 3 (or 4).

> Note about the 4th pad: inside, the 4th pad is connected to the 2nd and 3rd pad through two tiny diodes. To the computer, touching the 4th pad looks like "touching pad 2 and pad 3 at the same time". That is a normal design trick, not a fault.

### 2.1 Sound pad – choose a sound

1. Tap **Sound**. The ring flashes **blue**. In between, a white bar shows the number of the sound you have now.
2. Tap a key **0–24**. Stylish! loads that sound and plays a note so you can hear it.
3. Try other keys until you like one.
4. Tap **Sound** again to keep it.

*Cancel:* tap another pad. You get back the sound you had before – as it is stored in memory. **Changes you made with Edit and did not save are lost.**

**Example:** "I want sound 5." → tap *Sound*, tap key *5*, tap *Sound*.

### 2.2 Save pad – save your sound

1. Tap **Save**. The ring flashes **red** (quite dim). A white bar shows the current slot number.
2. Tap a key **0–24** to pick the **slot** you want to overwrite. You hear the sound that is *currently* in that slot (so you know what you will replace).
3. Tap **Save** again. Your sound is written into that slot and stored permanently (it survives switching off). That slot is now your current sound.

*Cancel:* tap another pad. Nothing is saved and you keep your current sound, including your unsaved changes.

**Quick save to the same slot:** tap *Save*, then tap *Save* again right away (without touching a key). Your changes are saved into the slot you are using now.

**Example:** "Save my sound as sound 20." → tap *Save*, tap key *20*, tap *Save*.

### 2.3 Edit pad – change a setting of the sound

This takes two steps: first choose **which setting**, then choose **its value**.

1. Tap **Edit**. **One half** of the ring flashes **green**.
2. Tap a key to choose the **setting** (see the list in [section 4](#4-settings--what-every-setting-does)). For example key 11 = filter brightness.
3. Now the **other half** of the ring flashes green. In between, the ring shows two white bars one after the other: first the setting number, then its current value.
4. Tap keys **0–24** to choose the **value**. The change happens immediately and you hear a note. Try as many values as you like.
5. Tap **Edit** again to keep the value.

To change another setting, start again at step 1.

**Important:** your change is only kept until you choose another sound or switch off. To keep it, **save it** with the Save pad.

> **Warning – cancelling does not undo here.** If you tap another pad while choosing a value, the firmware does *not* go back to the old value. Instead it sets the setting to some other, more or less random value (a number it remembered from earlier). If you made a mistake, it is better to tap the old value again and confirm with *Edit*. Or reload the saved sound: tap *Sound*, tap the key of your current sound, tap *Sound*.

**Example:** "Make the sound fade out slowly when I lift the stylus." → tap *Edit*, tap key *9* (release), tap key *20*, tap *Edit*.

### 2.4 System pad – global settings

Works exactly like *Edit*, but the ring flashes **yellow** and you change settings of the whole device, not of the sound.

1. Tap **System**. Half of the ring flashes **yellow**.
2. Tap key **0**, **1** or **2** to choose the setting (see [section 4.3](#43-system-settings-system-pad)).
3. The other half of the ring flashes yellow. Tap a key to choose the value.
4. Tap **System** again to keep it.

System settings are **not stored**. After switching off and on, they are back to normal.

> **Warning – cancelling does not undo here either.** Just like with Edit, cancelling may set a wrong value (for example, the whole keyboard may suddenly be an octave lower). To fix it, set the value again: key **12** is "normal" for both tuning settings.

**Example:** "Play everything one octave higher." → tap *System*, tap key *1*, tap key *24*, tap *System*.

---

## 3. The 25 sounds

These are the sounds built into the firmware. **The names are our own guesses** from looking at the settings in the code – nobody gave them official names. Your unit may also have different sounds if someone saved over them.

To choose one: tap *Sound*, tap the key, tap *Sound*.

| Key | Name (guess) | What it probably sounds like |
|---|---|---|
| 0 | Fifth Lead | Two bright sawtooth waves, the second one a fifth higher. Full, classic synth sound. Long fade-out. The sound you get after switching on. |
| 1 | Sine Organ | Two soft, pure sine waves an octave apart, a bit of noise. Like a simple organ or flute. Stops instantly. |
| 2 | Chip Pluck | Two square waves a fifth apart, short and plucky, a little gritty. Like an old video game. |
| 3 | Soft Square Organ | Two square waves an octave apart, starts softly, long fade-out. Reedy, organ-like. |
| 4 | Muffled Square | Like the chip sound but darker and held, with a long fade-out. |
| 5 | Bright Square | Two square waves one octave higher, bright, brass-like. |
| 6 | Hollow Pad | Soft triangle and sine waves, mellow and round, with a very long fade-out. |
| 7 | High Whistle | Very high sawtooth sounds, squeaky and bright, with a slow drift. |
| 8 | Slow Swell | Dark square waves that slowly fade in (almost 1 second). Pad-like. |
| 9 | Wah Wobble | Square waves with a "wah" that moves up and down and a clear vibrato (wobbling pitch). |
| 10 | Ambient Pad | Sawtooth and triangle, fades in slowly (1 s) and fades out very slowly (5 s). Spacey. |
| 11 | Click / Kick | Very short, dark noise click. Probably meant as a drum (kick-like). |
| 12 | Snare | Short, bright noise burst. Probably meant as a snare drum. |
| 13 | Siren | Slowly fading in, then the pitch jumps up and down between two notes. Like a siren. |
| 14 | Fading Pluck | Two saws a fifth apart that start bright and slowly fade and darken, with a gentle vibrato. |
| 15 | Tremolo | Sawtooth sound whose volume pulses rhythmically (about 1.5 times per second). |
| 16 | Swoop Lead | Like sound 0, but the pitch slides down when you lift the stylus. |
| 17 | Crash / Wind | Long noise that slowly fades away (5 s). Probably a cymbal or wind effect. |
| 18 | Vibrato Lead | Saw plus a square one octave lower, with vibrato. A typical lead sound. |
| 19 | Trill | Square waves where the pitch jumps quickly between two notes. Stops instantly. |
| 20 | Bell Blip | Very short, bright triangle "plink", like a small bell or marimba. |
| 21 | Seasick Pluck | Plucky saws an octave apart with a slow, wide vibrato. |
| 22 | Rattle | Extremely low buzzing / rattling, with noise. More an effect than a note. |
| 23 | Wide Pad | High saw on top of a very deep triangle, soft start, darker. |
| 24 | Bright Organ | Two square waves two octaves apart, bright and organ-like, slight vibrato. Stops instantly. |

The sounds 11, 12, 17 and 22 use oscillators that are tuned so low that you do not really hear a note – you mainly hear clicks and noise. That is why they work as drum and effect sounds.

---

## 4. Settings – what every setting does

### 4.1 A tiny synthesizer lesson

A synthesizer creates sound from scratch. Stylish! has these building blocks:

| Building block | What it is | Everyday picture |
|---|---|---|
| **Oscillator** (2×) | The part that makes the tone. It vibrates very fast. | The string of a guitar. Stylish! has two "strings" playing at the same time. |
| **Waveform** | The shape of the vibration. It decides the basic colour of the sound. | Sine = soft whistle. Triangle = soft flute. Square = hollow, video-game-like. Sawtooth = bright, buzzy, like a brass instrument. |
| **Octave** | Same note, but higher or lower. One octave up = twice as fast vibration. | A man and a child singing the same song. |
| **Note offset** | Moves oscillator 2 (or 1) up by some semitones (keys). | Two people singing different notes at the same time – a chord. |
| **Detune** | Puts the two oscillators very slightly out of tune with each other. | Two violins that are never exactly in tune – sounds fuller, "wobblier". |
| **Noise** | Hiss, like a badly tuned radio. | Wind, breath, snare drum. |
| **Filter** | Takes away the high, bright parts of the sound. | Putting your hand over your mouth while you talk – the sound gets muffled. |
| **Resonance** | Makes the filter "sing" or "whistle" at its edge. | Like saying "wah" or "yoy". |
| **Envelope (ADSR)** | Controls how the sound changes over time: how it starts, how it holds and how it ends. | Piano: loud right away, then slowly quieter. Violin: can start softly and grow. |
| **LFO** ("low frequency oscillator") | A slow, invisible wave that moves another setting up and down all the time. | A hand slowly turning a knob back and forth. |

**The envelope (ADSR)** has four parts:

- **A – Attack**: how long the sound takes to get loud after you touch a key. Short = "click, there it is". Long = slowly fading in.
- **D – Decay**: how long it then takes to drop to the Sustain level.
- **S – Sustain**: how loud the sound stays while you keep holding the key. 0 = it dies away even while you hold the key (like a piano or drum).
- **R – Release**: how long the sound takes to fade out after you lift the stylus.

### 4.2 Sound settings (Edit pad)

Tap *Edit*, then the key from the first column, then a value key (0–24), then *Edit*.

"Value 0" means the leftmost key, "value 24" the rightmost key.

| Key | Setting | What the values do |
|---|---|---|
| 0 | **Oscillator 1 waveform + octave** | See the table below. |
| 1 | **Oscillator 1 note offset** | Moves oscillator 1 up by 0–24 semitones. 0 = no change, 7 = a fifth, 12 = one octave, 24 = two octaves. |
| 2 | **Oscillator 2 waveform + octave** | Same as key 0, for oscillator 2. |
| 3 | **Oscillator 2 note offset** | Same as key 1, for oscillator 2. Use 7 or 12 for a "fat" two-note sound, 0 for unison. |
| 4 | **Noise** | 0 = no noise, 24 = a lot. The noise is mixed into oscillator 2, so you only hear it when oscillator 2 makes sound. |
| 5 | **Detune** | 0 = both oscillators perfectly in tune. Higher = more out of tune (up to about half a semitone each). Small values (1–5) make the sound "fatter". |
| 6 | **Attack** (envelope) | Fade-in time. 0 = 10 ms (instant) … 12 = 0.2 s … 21 = 1 s … 24 = 8 s. |
| 7 | **Decay** (envelope) | Time to drop to the Sustain level. Same times as Attack. |
| 8 | **Sustain** (envelope) | Loudness while holding the key. 0 = silent (sound dies away), 12 = about half, 24 = almost full. |
| 9 | **Release** (envelope) | Fade-out time after lifting the stylus. Same times as Attack. |
| 10 | **Filter resonance** | How much the filter "whistles". **0 = strongest**, 24 = weakest. (Yes, backwards.) |
| 11 | **Filter brightness** (cutoff) | **0 = fully open (brightest)**, 24 = very muffled. (Also backwards.) |
| 12 | **LFO waveform** | The shape of the slow wobble: 0–5 sawtooth, 6–11 square, 12–17 triangle, 18–24 sine. Square makes the pitch jump between two notes instead of gliding. |
| 13 | **LFO speed** | 0 = very slow (once every 10 seconds) … 9 = once per second … 19 = 4 times per second … 24 = 20 times per second. |
| 14 | *(no effect yet)* | Reserved – "LFO ramp". Listed as *FUTURE* in the Quick Manual. |
| 15 | *(no effect yet)* | Reserved – "pulse width". |
| 16 | **Envelope → filter** | How much the envelope opens the filter during a note. 0 = none, 24 = a lot. Gives a "pluck" or "wah" at the start of a note. |
| 17 | **Envelope → pitch** | The pitch bends with the envelope: it swoops up into the note and slides down after you lift the stylus. 0–12: both oscillators, 13–24: only oscillator 1. Bigger numbers within each group = bigger swoop. *In the current firmware the small values (1–6 and 13–18) have no audible effect.* |
| 18 | *(no effect yet)* | Reserved – "envelope → pulse width". |
| 19 | *(no effect yet)* | Reserved – "envelope → noise". |
| 20 | **LFO → filter** | The LFO moves the filter brightness. 0 = none, 24 = a lot. Only while a note sounds. |
| 21 | **LFO → pitch** (vibrato) | How far the pitch wobbles. 0 = none, 4 = a tiny bit, 19 = one semitone, 22 = 5 semitones, 24 = a whole octave. |
| 22 | **LFO → volume** (tremolo) | How much the volume pulses. 0 = none, 24 = strong. |
| 23 | *(no effect yet)* | Reserved – "LFO → pulse width". |
| 24 | **LFO → noise** | In the current firmware this does *not* make the noise pulse. It only turns the noise down a bit (up to about half). |

**Waveform + octave (keys 0 and 2):**

| Value keys | Waveform | Sound |
|---|---|---|
| 0–5 | Sawtooth | bright, buzzy |
| 6–11 | Square | hollow, video-game-like |
| 12–17 | Triangle | soft, flute-like |
| 18–23 | Sine | very soft, pure |
| 24 | Sine | (same as 18) |

Inside each group, the first key is the lowest octave and the last is the highest (octave 1 to 6).
Octaves 1–3 are very low – often more of a rumble or click than a note. Most built-in sounds use octave 4 (value 3, 9, 15 or 21), where the lowest key is a low C (about 65 Hz).

### 4.3 System settings (System pad)

Tap *System*, then the key from the first column, then a value key, then *System*.
These settings are lost when you switch off.

| Key | Setting | What the values do | Normal value |
|---|---|---|---|
| 0 | **LED brightness** | **0 = brightest**, 24 = darkest. (Backwards!) | about 22 |
| 1 | **Coarse tuning** (transpose) | Moves the whole keyboard up or down in semitones. 12 = normal, 0 = one octave lower, 24 = one octave higher, 13 = one semitone higher. | 12 |
| 2 | **Fine tuning** | Moves the pitch a tiny bit, in steps of 1/12 semitone (about 8 cents). 12 = normal, 0 = one semitone lower, 24 = one semitone higher. Use it to tune to another instrument. | 12 |
| 3–24 | *(no effect)* | Not used. | – |

---

## 5. Saving, restoring, lights, troubleshooting

### 5.1 Making and saving your own sound – a full example

1. Choose a starting sound: *Sound* → key **0** → *Sound*.
2. Make the second oscillator a square wave: *Edit* → key **2** → key **9** → *Edit*.
3. Add a slow fade-out: *Edit* → key **9** → key **21** → *Edit*.
4. Add some vibrato: *Edit* → key **21** → key **10** → *Edit*.
5. Save it into slot 24: *Save* → key **24** → *Save*.

From now on, *Sound* → key **24** → *Sound* gives you your sound – even after switching off.

### 5.2 Undo / getting a sound back

- **Unsaved changes:** just load the sound again (*Sound* → its key → *Sound*). You get the saved version back.
- **Saved over a built-in sound:** there is **no "factory reset" button**. The built-in sounds from section 3 are only in the firmware. To get them back you have to erase the microcontroller's flash memory completely and upload the firmware again (needs a programmer/computer – for advanced users). Or rebuild the sound by hand with the settings.
- **Do not hold the Sound pad while switching on.** This is *not* a reset. In the current firmware it loads the stored sounds from memory even if none were ever saved, which can give you broken sounds.

### 5.3 What the lights mean

| What you see | Meaning |
|---|---|
| A rainbow dot running round the ring | Ready, nothing is playing. |
| One coloured light, fading with the sound | A note is playing. Its position and colour show which key (low keys near the start of the ring, high keys further round). |
| Whole ring flashes **blue** | Sound pad: choosing a sound. |
| Whole ring flashes **red** (dim) | Save pad: choosing a slot to save to. |
| **Half** the ring flashes **green** | Edit pad, step 1: choose a setting. |
| **Other half** flashes **green** | Edit pad, step 2: choose a value. |
| **Half** / **other half** flashes **yellow** | System pad, step 1 / step 2. |
| White bar (white tip, grey tail) between the flashes | A number as a "bar graph": the longer the bar, the higher the number (0–24 around the ring). In step 2 you see two bars one after the other: first the setting number, then its value. |

### 5.4 Troubleshooting

| Problem | Try this |
|---|---|
| No sound at all | Turn the volume wheel further. Check the batteries. Unplug headphones (they switch the speaker off). |
| High whistling noise | You are on USB power without batteries. Put batteries in. |
| Keys play nothing / play strange notes | You may still be in a menu (the ring is flashing). Tap the pad of that colour again to finish. |
| A tapped key is not accepted while choosing | Lift the stylus completely between taps. Hold the stylus still for a moment – very short touches are ignored. |
| Everything is suddenly higher or lower | Coarse/fine tuning was changed (maybe by cancelling a System setting). Set both to 12: *System* → **1** → **12** → *System*, and *System* → **2** → **12** → *System*. Or switch off and on. |
| A setting jumped to a strange value after cancelling | Known firmware quirk (see 2.3). Set the value again, or reload the sound. |
| My changes are gone | Changes are only kept after *Save*. Choosing another sound or switching off throws away unsaved changes. |
| Some settings do nothing | Settings 14, 15, 18, 19 and 23 are not implemented yet. Some also only matter together with others: e.g. LFO → pitch needs an LFO speed; noise needs oscillator 2. |
| The LEDs are too bright / too dark | *System* → **0** → value → *System*. Remember: lower number = brighter. |
| The sound gets quiet or the device gets warm | The amplifier can overheat. Let it rest. |
| The 4th pad (System) does not react | It works through the 2nd and 3rd pad internally. If the 2nd and 3rd pads work but the 4th does not, a diode or solder joint may be broken. |
| Changing batteries | Remove the two screws on the back, take off the front, lift the circuit board carefully, change the batteries underneath, put everything back. Do not over-tighten the screws (they are in wood). |
