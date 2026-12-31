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
| SBUS / CPPM / UART Lua input | GPIO18, pin 11 of the ESP32-S3 module |
| SDA to POD360 option | GPIO19 (J2) |
| SCL to POD360 option | GPIO20 (J2) |
| POD360 option power | 3.3 V and GND (J2) |
| BURC screen power | +5 V on the left pad of D3 and GND |

The +5 V connection shown applies to the BURC V2 assembly: solder the wire to the left pad of D3, without bridging the diode's two pads.

## Choose a radio connection

BURC is not limited to the TX16S. BURC output and transmitter channel input are independent. Both are configured **per model** in RCUL Studio Screens, under **Trainer and transmission · This model**.

| Requirement | BURC output (GPIO17) | BURC input (GPIO18) |
| --- | --- | --- |
| EdgeTX radio with a LUA serial port and SBUS trainer input | SBUS OUT matching the radio | UART — EdgeTX Lua (AUX1) |
| Radio with separate SBUS trainer input and SBUS output | SBUS OUT matching the radio | SBUS IN |
| Radio with separate CPPM trainer input and CPPM output | CPPM OUT | CPPM IN |
| Radio with a trainer input only, no need to read radio channels | SBUS OUT or CPPM OUT | Input disabled |

You can also combine a SBUS output with CPPM input, or CPPM output with SBUS or UART Lua input, when the radio provides the required interfaces. A radio without EdgeTX does not need Lua if it provides a compatible SBUS or CPPM output. A trainer socket is not necessarily bidirectional.

> [!WARNING]
> **BURC GPIO17 and GPIO18 use 3.3 V logic. Never apply 5 V, VBAT or RS-232 levels to these pins.** If the radio output is 5 V, use suitable level translation, for example a 5 V-tolerant input buffer powered at 3.3 V ([SN74LVC1G125](https://www.ti.com/lit/ds/symlink/sn74lvc1g125.pdf) with OE connected to GND). Check pinout, levels and polarity against the manufacturer's documentation. Connect a common ground. The display's 5 V supply (D3) is separate from the logic levels. See the [Espressif ESP32-S3 datasheet](https://documentation.espressif.com/esp32-s3_datasheet_en.pdf).

### When is GPIO18 needed?

GPIO18 is optional for buttons, sliders, Xany/Sextet controls, touchscreen POD360 and physical POD360 in manual mode using AS5600/ADS1115. It is necessary to read transmitter joystick axes or a radio channel used as the POD power source. If these functions are not needed, select **Input disabled** and leave GPIO18 disconnected.

### TX16S connection — JR bay only

This uses three connections: **VBAT, GND and S.PORT**, without an AUX1 cable. It suits installations where BURC does not need to read radio channels.

| TX16S JR bay | Interface / BURC V2 |
| --- | --- |
| VBAT | IN+ of MP1584 buck converter |
| GND | MP1584 IN− and OUT−, BURC GND |
| S.PORT | GPIO17 (BURC SBUS output to trainer input) |
| MP1584 OUT+ | +5 V on the left pad of D3 |

> [!IMPORTANT]
> Adjust and measure the MP1584 output at **5 V** before connecting the display. Never connect VBAT directly to D3 or bridge both D3 pads.

### TX16S connection — JR bay + AUX1 Lua

![TX16S and BURC AUX1 Lua wiring](liaison-lua.en.svg)

BURC sends its commands to the TX16S through the JR bay and receives all 16 radio output channels through AUX1. The Lua script does not modify EdgeTX or its mixers. The TX16S remains the transmitter to the model. This method requires an EdgeTX radio with a hardware serial port supporting LUA mode.

#### 1. Copy the script onto the radio SD card

1. [Download **rcul.lua**](rcul.lua?raw=1). Ensure the filename is exactly `rcul.lua`, not `rcul.lua.txt`.
2. Connect the radio to the computer in USB storage mode or insert its microSD card into the computer.
3. Copy the script to `/SCRIPTS/FUNCTIONS/` on **the transmitter's SD card**, not the BURC card.
4. Safely eject the card and restart the transmitter.

```text
TX16S SD/
└── SCRIPTS/
    └── FUNCTIONS/
        └── rcul.lua
```

#### 2. Set AUX1 — on the transmitter

- Press **SYS** and open the **Hardware** tab.
- Under **Serial Port**, set **AUX1 = LUA**.
- Leave the other serial port unassigned to LUA for this connection.
- Switch **Port Power** off if not needed; BURC is powered separately by the JR bay regulator.

Connect only **AUX1 TX → GPIO18** and common ground; do not connect AUX1 RX or its +5 V pin. The script sets the link to 115200 baud, 8N1, non-inverted.

#### 3. Enable the script in the EdgeTX model

Press **MDL**, select the active model and open **Special Functions**. Add a new line:

![EdgeTX Lua special function settings](fonction-lua.en.svg)

| Field | Setting |
| --- | --- |
| Switch | ON (or a spare switch) |
| Function | Lua Script |
| Script | rcul |
| Repeat | ON, if the field is provided |
| Enable | Yes |

This special function must be active in every model using BURC in UART Lua mode. Running a standalone script may suspend function scripts: do not do so while operating the model.

#### 4. Set trainer mode — on the TX16S transmitter

These settings are identical with or without AUX1:

| EdgeTX model setting | Value |
| --- | --- |
| Internal RF module | According to the receiver used |
| External RF module | OFF |
| Trainer mode | Master / SBUS Module |

Configure the model mixers to use only trainer channels corresponding to BURC commands (TR1 to TR16 sources as appropriate). Check them in the TX16S channel monitor. Keep the POD axes and power channels assigned to the intended radio sources.

#### 5. Configure BURC — on the PC, in Screens

Select the model and open **Trainer and transmission · This model**.

| Setting | JR bay only | JR bay + AUX1 Lua |
| --- | --- | --- |
| GPIO17 radio output | SBUS OUT Futaba — non-inverted TX | SBUS OUT Futaba — non-inverted TX |
| GPIO18 radio input | Input disabled | **UART — EdgeTX Lua (AUX1)** |
| SBUS speed | NORMAL — 14 ms | NORMAL — 14 ms |
| REP | REP 2 — 3 frames per symbol | REP 2 — 3 frames per symbol |
| Radio serial debug | No | Yes during setup, then No |

Use BURC firmware and Screens software that provide the selected mode. Export the configuration to `/CONFIG/burc_config.json` on the **BURC SD card**, then restart BURC.

#### 6. Check communication

With serial debug enabled, connect BURC to the computer and open the serial monitor at 115200 baud. `[LUA RX]` provides reception status (~20 frames/s), and `[LUA CH]` shows the 16 internal channel values.

- `LIVE`: reception active; `OK` increases by approximately 20 per second.
- For a standard EdgeTX channel, minimum/centre/maximum are **173 / 992 / 1811**.
- `WAIT/LOST`: no valid frame. Check the script, port, wiring and special function.
- After 250 ms without a valid frame, reception is invalidated; POD power relying on incoming channels is set to zero when commands are updated. Reception resumes automatically when frames return. Touchscreen commands are independent of this input.

Perform setup and disconnection/reconnection checks with propulsion disconnected. Lua carries EdgeTX mixer output values, not physical SBUS frames on AUX1.

### Other transmitters — SBUS or CPPM

**SBUS:** connect the transmitter's SBUS output to GPIO18 if radio channels are needed, and select **SBUS IN**. Choose the receive polarity according to the provided signal. To transmit BURC commands, connect GPIO17 to a compatible SBUS trainer input and choose SBUS OUT Futaba or SBUS OUT according to the polarity expected by the radio.

**CPPM:** connect GPIO17 to the transmitter's CPPM trainer input and select **CPPM OUT**. If the transmitter provides a separate CPPM output, connect it to GPIO18 and choose **CPPM IN**. Adjust receive edge, channel count, output polarity and CPPM period to match the equipment. The frame period must accommodate all channels. If only a trainer input is available, disable BURC GPIO18 input.

Always refer to the transmitter's manual for pinout and trainer activation. The interface must be 3.3 V logic-compatible and share ground. USB serial, telemetry, CRSF and iBUS ports are not directly SBUS or CPPM trainer inputs/outputs.

**EdgeTX documentation:** [Hardware and serial ports](https://manual.edgetx.org/color-radios/radio-settings/hardware) · [Special functions](https://manual.edgetx.org/color-radios/model-settings/special-functions) · [Trainer](https://manual.edgetx.org/color-radios/model-settings/model-setup/trainer).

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

In RCUL Studio Screens, under **Models (Modèles)**, select the home-screen photo or enter its path on the SD card (e.g. `/IMAGES/porto.png`). The JSON file stores the image path; also copy the photo into the `IMAGES` folder.

Screens automatically generates the 800 × 480 PNG boat-view background and both custom-icon sizes in its SD export ZIP. The JSON refers to the `_56.png` file, and BURC selects the `_32.png` version for small buttons. Home-screen photos currently need to be copied separately.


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
