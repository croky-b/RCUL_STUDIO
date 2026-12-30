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

## Simplified RadioMaster TX16S connection via the JR bay

This proposed arrangement allows BURC to plug into the TX16S JR bay without an AUX1 cable. It uses only three connections: **VBAT, GND and S.PORT**.

### Power and signal

| TX16S JR bay | Interface / BURC V2 |
| --- | --- |
| VBAT | IN+ of the MP1584 buck converter |
| GND | MP1584 IN− and OUT−, BURC GND (common ground) |
| S.PORT | GPIO17 (BURC SBUS output, TX16S trainer input) |
| MP1584 OUT+ | +5 V on the left pad of BURC D3 |

> [!IMPORTANT]
> Do not connect JR bay VBAT directly to BURC. Adjust and measure the MP1584 output at **5 V** before connecting the screen. Do not bridge both D3 pads. Also check the available voltage under load and S.PORT logic levels.

### EdgeTX and BURC configuration

#### 1. On the TX16S transmitter — EdgeTX

In the transmitter's active model settings:

| Setting | Value |
| --- | --- |
| Internal RF module | According to the receiver used |
| External RF module | OFF |
| Trainer mode | Master / SBUS Module |

In this mode, EdgeTX powers the bay when the trainer interface is initialised, even though the external RF module is disabled. This behaviour is present in the source code of [EdgeTX 2.10.0](https://github.com/EdgeTX/edgetx/blob/v2.10.0/radio/src/trainer.cpp#L179-L205) and [EdgeTX 2.11.4](https://github.com/EdgeTX/edgetx/blob/v2.11.4/radio/src/trainer.cpp#L176-L209). See also the [EdgeTX Trainer manual](https://manual.edgetx.org/color-radios/model-settings/model-setup/trainer).

Configure the model's EdgeTX mixers to use only the required BURC trainer channels, and check their operation in the channel monitor.

#### 2. On the PC — RCUL Studio Screens (Écrans)

In the BURC model, under **Trainer and transmission · This model** (French interface: Écolage et transmission · Ce modèle):

| Setting | Value |
| --- | --- |
| Radio output (GPIO17) | **SBUS OUT Futaba — non-inverted TX** |
| Radio input (GPIO18) | Disabled (`radio.input = none`) |
| SBUS speed | NORMAL — 14 ms |
| Additional repetitions (REP) | REP 2 — 3 frames per symbol |
| Radio serial debug | No |

### GPIO18: optional SBUS input

GPIO18 input (TX16S to BURC) is not required for buttons, sliders, Xany/Sextet commands, touchscreen POD360 controls or physical POD360 controls in manual mode using AS5600 and ADS1115. It is required if BURC must receive transmitter joystick axes or a radio channel used as the POD power source.

With the three-connection arrangement, leave GPIO18 disconnected, disable the radio input and **do not use POD modes that depend on incoming radio channels**.

> [!NOTE]
> **Validation status:** the radio settings above have been tested on a TX16S. Trainer mode compatibility and power switching have been verified in EdgeTX source code. The complete three-wire arrangement and MP1584 power supply still need to be verified on both TX16S MK1 and MK2. Perform initial tests with propulsion and actuators disconnected.

## microSD card — configuration and images

**[Download the BURC example SD card archive (ZIP)](BURC_SD_exemple.zip?raw=1)**

The archive provides the folder structure and the previously published [PORTO](../../exemples/PORTO/README.en.md) example configuration. PORTO retains its original settings and uses built-in icons, so no external image file is required for the example. No firmware is included.

### Prepare the card

1. Back up the existing SD card. For a new card, **FAT32** is recommended.
2. Extract the archive directly to the root of the SD card, without an extra enclosing folder.
3. To use your own models, replace only `CONFIG/burc_config.json` with the file exported from RCUL Studio Screens (Écrans). Do not accidentally overwrite an existing custom configuration.
4. Restart BURC. Check the transmission settings and commands before connecting propulsion and actuators.

```text
SD/
├── CONFIG/
│   ├── burc_config.json
│   └── podjoy.json       (optional, not included)
├── IMAGES/              (photos and boat views)
├── ICONS/               (custom icons)
└── UPDATE/              (firmware update option)
```

- **`/CONFIG/burc_config.json`**: models, pages, commands and radio settings; 1 to 10 models, 512 KiB maximum.
- `/CONFIG/podjoy.json`: optional POD joystick settings; defaults are used if absent.
- `/UPDATE/fw.bin`: reserved for the application firmware binary when an SD update is intended. Do not copy a ZIP archive or full flash image here. The firmware removes the file following a successful installation.

### Image formats

| Resource | Format | Dimensions and location |
| --- | --- | --- |
| Home-screen model photo | PNG recommended, JPEG possible | Maximum 2048 × 2048 px; displayed within 100 × 90 px. Example: `/IMAGES/porto.png` |
| Interactive boat view | PNG | **Exactly 800 × 480 px**, under `/IMAGES/` |
| Large custom icon | PNG, transparent background recommended | **56 × 56 px**, example `/ICONS/burc_001_56.png` |
| Small custom icon | PNG, transparent background recommended | **32 × 32 px**, example `/ICONS/burc_001_32.png` |

Specify the photo path explicitly in the Screens model (`model.image`, e.g. `/IMAGES/porto.png`). The JSON stores the path, not the image itself. This also avoids the legacy naming difference between `modèle1.png` and `modele1.png`.

Screens automatically generates the 800 × 480 PNG boat-view background and both custom-icon sizes in its SD export ZIP. The JSON refers to the `_56.png` file, and BURC selects the `_32.png` version for small buttons. Home-screen photos currently need to be copied separately.

> [!NOTE]
> The actual configuration path is `/CONFIG/burc_config.json`. Some older on-screen help text incorrectly refers to `/burc_config.json` at the root. The legacy `/sextet/modele.json` path is only relevant for older configurations.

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
