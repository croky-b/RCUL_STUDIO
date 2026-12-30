# Mini Light & Servo

[Français](README.md) · **English**

## Assembled PCB view

![Mini Light & Servo fitted with an ESP32-S3 Super Mini](Mini_Light_Servo_ESP32S3_face.png)

## JP1 and JP2 jumper configuration

Jumper settings depend on the installed ESP32 module.

> [!IMPORTANT]
> For the **ESP32-S3 Super Mini**, bridge pads **2–3 on JP1 and JP2** before applying power. Do not close both bridges on the same jumper at once.

| Jumper | Signal | S3 path | C3 path |
| --- | --- | --- | --- |
| JP2 | S1 | **2–3** | 1–2 |
| JP1 | S2 | **2–3** | 1–2 |

![JP1 and JP2 jumper settings for ESP32-S3](Mini_Light_Servo_JP1_JP2.png)

*The diagram shows the electrical connections (French illustration). Use the pad numbers on the PCB because the physical orientation of the two jumpers differs.*

## Connector assembly — side view

![Connector assembly: signal, positive and GND](Mini_Light_Servo_Montage_connecteurs.png)

- **Signal:** use a bent resistor lead, formed and soldered in place.
- **Positive:** on the top of the PCB.
- **GND:** on the underside of the PCB.

Observe the order of the three pins: **signal / positive / GND**.

## Documentation and wiring

- [Mini Light & Servo — A4 PDF (2 pages, French)](../../documentation/Mini_Light_Servo/mini_A4.pdf)
- [SX1509 expansion — 16 outputs](../../documentation/SX1509/README.en.md)

## Manufacturing files

This folder contains manufacturing files for the hardware revisions of Mini Light & Servo.

For programming, see the [RCUL installation procedure](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md).
