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

## Anti-AI Notice ##

AI submissions will not be considered or accepted. Please do not send them to us, or create forks of our products using them.

We do not consent to the use of this project's code or other files in AI training data, or for it being input to AI based tools. If you have done so, we require that you remove the project from your dataset and wipe anything you have created using our content.

Programming, 3d design, etc. are real work that deserves compensation. We make the project open-source so that users can learn and make their own modifications, not so that other companies can benefit off of our work for free.

Even if you are running an open model on your own hardware, do not submit our code or files to it.
