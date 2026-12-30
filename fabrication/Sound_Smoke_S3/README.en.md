# Sound & Smoke S3

[Français](README.md) · **English**

**ESP32-S3-based sound simulation and smoke control board for radio-controlled models.**

## Assembled PCB views

**Front view**

![Front view of the Sound & Smoke S3 PCB](Sound_Smoke_S3_PCB.png)

**Rear view — Mini560 module**

![Rear view of the Sound & Smoke S3 PCB with Mini560](Sound_Smoke_S3_PCB_arriere.png)

## ESP32-S3 development board

**Reference: ESP32-S3-N16R8 MINI** — compact development board featuring:

- **16 MB flash memory**.
- **8 MB PSRAM**.
- USB Type-C connector.
- 2.4 GHz Wi-Fi.
- Bluetooth 5 Low Energy (BLE).

Choose the exact **N16R8 (16 MB / 8 MB)** version intended for the Sound & Smoke S3 project and check that its pinout matches the PCB footprint.

## Preparing the PCM5102A module (DAC)

> [!IMPORTANT]
> **Before soldering the PCM5102A module onto the Sound & Smoke S3 PCB, make sure to check and configure its solder jumpers.**
>
> - Close the **SCK** jumper to connect SCK to ground (GND).
> - Configure the four jumpers on the rear of the module as shown below.
> - Do not bridge both the H and L positions of a jumper simultaneously.

![Preparing the PCM5102A DAC: SCK jumper and four configuration jumpers](PCM5102A_configuration.svg)

*Illustrative diagram (French labels): yellow indicates the position to solder. Observe the H and L markings on the module.*

| Jumper | Position | Function |
| --- | :---: | --- |
| SCK | GND | External master clock not used |
| H2L (DEMP) | **L** | De-emphasis disabled |
| H1L (FLT) | **L** | Normal-latency filter |
| H4L (FMT) | **L** | I²S audio format |
| H3L (XSMT) | **H** | Audio output enabled (mute disabled) |

Check these settings with power off before first use: incorrect DAC configuration can prevent proper audio playback.

Reference photos: [MakerGuides — PCM5102A and ESP32](https://www.makerguides.com/fr/playing-audio-with-esp32-and-pcm5102-fr/). Pin functions: [Texas Instruments PCM5102A datasheet](https://www.ti.com/lit/ds/symlink/pcm5102a.pdf).

## Main features

- Sound simulation for one or two engines in classic or MultiRPM mode.
- Sound effects, alarms, fog horns and custom sounds.
- Volume and stereo balancing.
- Control of compatible smoke generators.
- Configuration and updates through RCUL Studio.

**[Explore all Sound & Smoke S3 features](../../documentation/Sound_Smoke_S3.en.md)**

## Documentation and wiring

- [Electrical schematic — PCB V1.1 (PDF)](sound_v1.1.pdf)
- [Sound & Smoke S3 — PCB V1.1, A4 PDF (2 pages, French)](../../documentation/Sound_Smoke_S3/sound_A4.pdf)
- [SX1509 expansion — 16 outputs](../../documentation/SX1509/README.en.md)

## Manufacturing files

This folder contains manufacturing files for the hardware revisions of Sound & Smoke S3.

## Useful links

- [Download RCUL Studio](https://github.com/croky-b/RCUL_STUDIO/releases/latest)
- [Sound & Smoke S3 overview and documentation](../../documentation/Sound_Smoke_S3.en.md)
