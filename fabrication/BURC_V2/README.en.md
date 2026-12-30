# BURC V2

[Français](README.md) · **English**

## Touchscreen used

| Specification | Reference |
| --- | --- |
| Manufacturer | VIEWE |
| Model | `UEDX80480043E-WB-A` |
| Display kit reference | `PLCM-UEDX80480043E-WB-A` |
| Microcontroller | ESP32-S3 |
| Display | 4.3-inch IPS TFT capacitive touchscreen |
| Resolution | **800 × 480 pixels** |

- [VIEWE manufacturer product page](https://viewedisplay.com/product/esp32-4-3-inch-800x480-rgb-ips-tft-display-touch-screen-arduino-lvgl/)
- [VIEWE store on AliExpress](https://www.aliexpress.com/store/1103793083)

This display is available on AliExpress. Search for **UEDX80480043E-WB-A** or kit reference **PLCM-UEDX80480043E-WB-A**.

> [!WARNING]
> A **480 × 272 pixel** 4.3-inch version also exists. Do not choose this version: the BURC V2 uses the **800 × 480 pixel** display. The reference printed on the PCB may be identical on both versions; always check the resolution and selected variant before ordering.

## BURC screen wiring

![BURC V2 screen wiring](./raccordements-ecran-burc.png)

| Function | Connection point |
| --- | --- |
| CPPM/SBUS Output | GPIO17 (connector J2) |
| SBUS Input | GPIO18, pin 11 of the ESP32-S3 module |
| SDA to POD360 option | GPIO19 (J2) |
| SCL to POD360 option | GPIO20 (J2) |
| POD360 option power | 3.3 V and GND (J2) |
| BURC screen power | +5 V on the left pad of D3 and GND |

The +5 V connection shown applies to the BURC V2 assembly: solder the wire to the left pad of D3, without bridging the diode's two pads.

## POD360 option — AS5600 management board

![POD360 expansion board assembly and wiring](../../impression-3d/BURC/Boitier/montage-carte-option-pod360.png)

The optional expansion supports two POD360 controls. It uses a TCA9548A I²C multiplexer and an ADS1115 analogue-to-digital converter.

| POD360 expansion board | BURC screen |
| --- | --- |
| VCC | 3.3 V |
| GND | GND |
| SDA | GPIO19 |
| SCL | GPIO20 |

Each of the two POD connectors has five signals in the order **VCC, GND, SDA, SCL, ANA**, from top to bottom in the diagram.

See also the [BURC POD manufacturing page](../Burc_pod/README.en.md).

See the [mechanical assembly of the POD360 option](../../impression-3d/BURC/Boitier/README.en.md#pod360-option--as5600-management-board).

## 3D printing

- [Enclosure and TX16S mount for BURC](../../impression-3d/BURC/README.en.md)
