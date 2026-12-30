# Light & Servo

[Français](README.md) · **English**

## Assembled PCB view

![Illustration of the Light & Servo PCB with ESP32 D1 MINI and SX1509 modules](Light_Servo_PCB.png)

*Reconstructed illustration of the assembled PCB. Refer to the wiring documentation for pinouts.*

## Required modules

- **ESP32 D1 MINI**: development board based on ESP32-WROOM-32. Choose the ESP32 version, not the ESP8266-based D1 MINI. Check pinout compatibility with the PCB.
- **SX1509 Breakout**: 16-input/output I²C expansion module.

## Documentation and wiring

- [Light & Servo — A4 PDF (3 pages, French)](../../documentation/Light_Servo/ls_A4.pdf)

> [!IMPORTANT]
> **Correction of L connector markings — revision 1.1B.** The mapping table in section 6 of the A4 guide applies to the old PCB markings. On revision **1.1B**, the markings have been corrected: the L connector number directly matches the SX1509 output number in RCUL Studio (L1 = output 1, …, L16 = output 16). Do not apply the old conversion table to this revision.

![Light & Servo PCB revision 1.1B with corrected L1 to L16 markings](Light_Servo_PCB_1.1B.png)

*Revision 1.1B — updated L connector markings.*

## Manufacturing files

This folder contains manufacturing files for the hardware revisions of Light & Servo.

For programming, see the [RCUL installation procedure](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md).
