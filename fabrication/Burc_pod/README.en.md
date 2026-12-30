# BURC POD — POD360 expansion board

[Français](README.md) · **English**

**PCB revision: v1.0**

This optional board allows BURC V2 to manage up to two POD360 controls, each fitted with an AS5600 magnetic angle sensor and a throttle potentiometer.

## Manufacturing files

- [BURC POD v1.0 — ZIP archive](./Burc_pod_v1.0.zip)

## PCB view

![BURC POD v1.0 PCB — component side](./BURC_POD_v1.0.png)

## Components to install

| Quantity | Component | Location / function |
| ---: | --- | --- |
| 1 | TCA9548A module | Left footprint: I²C multiplexer for AS5600 sensors |
| 1 | ADS1115 module | Right footprint: conversion of analogue potentiometer signals |
| 2 | 5-pin connectors | POD_1 and POD_2, on the left |
| 1 | 4-pin connector | I²C and power connection to the BURC screen, on the right |

Observe the module orientation and pin markings before soldering.

## Wiring

### To the POD360 controls

POD_1 and POD_2 have the same pin order, from top to bottom in the PCB view.

| Pin | Signal |
| ---: | --- |
| 1 | VCC (3.3 V) |
| 2 | GND |
| 3 | SDA |
| 4 | SCL |
| 5 | ANA — analogue potentiometer signal |

### To the BURC V2 screen

| Connector on the right of the PCB | BURC V2 screen |
| --- | --- |
| VCC | 3.3 V |
| GND | GND |
| SDA | GPIO19 |
| SCL | GPIO20 |

> [!IMPORTANT]
> Power the BURC POD board with **3.3 V**, in accordance with the intended BURC V2 screen connection.

## Enclosure assembly

![BURC POD board assembly and wiring](../../impression-3d/BURC/Boitier/montage-carte-option-pod360.png)

The PCB mounts on the four internal standoffs of the optional BURC enclosure extension. The two POD connectors fit into the side recesses provided for them.

## Related documentation

- [BURC V2 — screen and wiring](../BURC_V2/README.en.md)
- [BURC enclosure — POD360 option](../../impression-3d/BURC/Boitier/README.en.md#pod360-option--as5600-management-board)
- [POD360 control — AS5600 and printed parts](../../impression-3d/BURC/POD360/README.en.md)
- [POD360 extension for TX16S](../../impression-3d/BURC/Extension%20pod360%20TX16S/README.en.md)
