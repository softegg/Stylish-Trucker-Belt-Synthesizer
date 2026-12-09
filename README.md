# Stylish-Trucker-Belt-Synthesizer
A stylus-based music synthesizer you can wear as a belt! 

Conceived as a piece of premium swag for the MAGwest convention, "Stylish!" investigates how cheaply one can make a real, useful monophonic, digital (virtual analog) music synthesizer! Borrowing the stylus-based keyboard from the venerable Stylophone, and adding complete synthesis features like multiple oscillators, filters, envelopes, vibrato, etc. that are fully adjustable so that you can make your own sounds! It may even end up with a step sequencer and drum loop! 
Let's bring real music synthesis to the masses, stylishly!

Project is based around the "Blue Pill" STM32F103C8T6 microcontroller board that can be obtained from AliExpress for less than $2.

Code is written using Arduino IDE and STM32Duino.

Audio output is via PWM (10k resistor + 1uF capacitor) using the Mozzi library. CC4.0 Share Alike Non-commercial license applies.

LEDs are WS2812B, and the project PCB includes a header to use a standard 16 LED ring.

Amplifier is XH-M125 based on the XPT8871, which you an also buy cheaply from AliExpress. Headers are included to simply mount this board on the unit if you don't want to solder all of those parts.

Speaker is 40-50mm 0.5W 8 Ohm

<a rel="license" href="http://creativecommons.org/licenses/by-nc-sa/4.0/"><img alt="Creative Commons License" style="border-width:0" src="https://i.creativecommons.org/l/by-nc-sa/4.0/88x31.png" /></a><br />This work is licensed under a <a rel="license" href="http://creativecommons.org/licenses/by-nc-sa/4.0/">Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License</a>.

## USB MIDI

The firmware in `src/Stylish` makes the unit a class-compliant USB MIDI device (no drivers needed on macOS, Windows or Linux), alongside a USB serial port for debug output. It requires the [USBComposite for STM32F1](https://github.com/arpruss/USBComposite_stm32f1) library (also installable from the Arduino Library Manager).

* **MIDI out:** stylus notes are sent on MIDI channel 1 at the pitch the synth plays.
* **MIDI in:** note on/off on any channel plays the internal synth (monophonic, last note priority).

To build the original serial-only firmware, comment out `#define USB_MIDI_ENABLED` at the top of `Stylish.pde`.

## Building with Docker

No local toolchain needed, just Docker:

```
docker/build.sh              # USB MIDI firmware  -> build/Stylish.pde.bin
docker/build.sh --no-midi    # serial-only firmware -> build-no-midi/Stylish.pde.bin
```

The image pins the toolchain known to build this code: arduino-cli, Roger Clark's [Arduino_STM32](https://github.com/rogerclarkmelbourne/Arduino_STM32) core (includes USBComposite and WS2812B), the ARM compiler from the Arduino SAM package, and Mozzi 1.1.0 (newer 1.x releases don't detect the libmaple core with that compiler).

Flash with the STM32duino bootloader: press reset on the board, then run

```
dfu-util -d 1eaf:0003 -a 2 -D build/Stylish.pde.bin -R
```
