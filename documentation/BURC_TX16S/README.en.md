# Installing BURC V2 on a RadioMaster TX16S (EdgeTX)

[Français](README.md) · **English**

This guide starts with a new BURC and a TX16S model. It explains how to send RCUL touchscreen commands to a boat through the transmitter, keep the normal stick controls and, when needed, return radio axes to BURC through AUX1 or AUX2 and Lua.

## 1. Understand the two links

![TX16S and BURC wiring](../../fabrication/BURC_V2/liaison-lua.en.svg)

*The diagram shows AUX1; on the TX16S MK2, J2/AUX2 can provide the same UART link.*

- **GPIO17 → JR bay S.PORT**: BURC sends Xany or Sextet messages to the transmitter's SBUS trainer input. The transmitter sends them to the boat's receiver using its normal RF module.
- **AUX1 or AUX2 (actual TX) → GPIO18** (optional): Lua returns the radio's 16 output channels to BURC, particularly joystick axes and POD360 power. This cable is unnecessary for touchscreen buttons and sliders or physical POD controls in manual AS5600/ADS1115 mode.
- BURC is an additional command source; it does not replace the transmitter, receiver or normal mixes.

## 2. Hardware and software

- RadioMaster TX16S running EdgeTX with **Master / SBUS Module** mode. For Lua, AUX1 or AUX2 must support **LUA** mode.
- VIEWE BURC V2 display `UEDX80480043E-WB-A`, ESP32-S3, **800 × 480** pixels (not the 480 × 272 version).
- MP1584 buck converter, wiring, BURC microSD card and the TX16S's usual EdgeTX SD card.
- [RCUL Studio](https://github.com/croky-b/RCUL_STUDIO/releases/latest), **Boards (Cartes)** and **Screens (Écrans)** applications.
- [BURC firmware](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md) for the exact hardware. Use BURC firmware and Screens software providing the selected radio mode.
- [BURC V2 manufacturing details](../../fabrication/BURC_V2/README.en.md) and [TX16S enclosure/mount](../../impression-3d/BURC/README.en.md).

## 3. Install BURC firmware

If BURC is already operational, proceed to configuration and use a normal firmware update only when needed.

1. Download the complete BURC pack from the [firmware repository](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md). Close serial monitors and other USB-port applications.
2. Connect BURC alone to the PC using a data USB cable. Disconnect other power supplies and keep propulsion/actuators unpowered.
3. In **Studio Boards → Updates → Install on a new board**, load the complete pack and select BURC V2. Check the hardware match.
4. If nothing in internal flash must be retained, choose **Complete reinstall**. This erases the program and internal settings.
5. For BURC, select **Manual BOOT**: hold BOOT, press RESET, release RESET, then release BOOT. Select the programming port and follow the confirmations.
6. Wait for programming and segment verification. Disconnect all power, then reconnect USB without pressing BOOT or RESET.
7. Check that BURC boots. See the [complete firmware installation procedure](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md) for troubleshooting.

## 4. Wire TX16S and BURC

With both devices powered off, make the following connections. Use the [BURC connection points diagram](../../fabrication/BURC_V2/raccordements-ecran-burc.png) and the correct radio pinout.

| TX16S | Destination |
| --- | --- |
| JR VBAT | MP1584 IN+ |
| JR GND | MP1584 IN−/OUT− and BURC GND |
| JR S.PORT | GPIO17 (BURC SBUS output) |
| MP1584 OUT+ | +5 V at the left pad of BURC D3 |
| AUX1 or J2/AUX2: actual TX (optional) | GPIO18 (BURC Lua input) |
| AUX1 or J2/AUX2: GND (optional) | Common GND |

> [!WARNING]
> **GPIO17 and GPIO18: 3.3 V logic only.** Never apply 5 V or VBAT to these pins. The 5 V power supply goes only to the specified D3 pad; do not bridge both D3 pads. Adjust and measure MP1584 output to 5 V before connecting the display. Use level translation for any interface with a 5 V logic output. Do not connect the actual RX input or AUX power pin to BURC.

Do not parallel two 5 V supplies unless specifically designed for it. When connecting USB for programming or diagnostics, respect the display's permitted power arrangement.

### Choose the UART connection: AUX1 or AUX2

| Option | Connection |
| --- | --- |
| **AUX2 (TX16S MK2) — no soldering on the mainboard** | Use the internal four-pin J2 connector (MX1.25) with a matching cable. Connect actual TX to GPIO18 and GND to common ground. Leave the other two pins disconnected. |
| **AUX1 — alternative** | Use AUX1 TX and ground. For internal wiring, solder the two wires to the identified AUX1 points on the mainboard with the transmitter switched off and the battery disconnected. This option allows the Bluetooth-enabled EdgeTX firmware to be retained if desired. |

> [!IMPORTANT]
> The RX and TX labels are reversed on the documented MK2 J2 connector: the actual TX output is marked RX. Check your mainboard revision's pinout before connecting. See the [J2 wiring documented by Head Tracker](https://headtracker.gitbook.io/head-tracker/getting-started/wiring/option-3-bridged/radio-master-tx16s-mk2). Both options use the same BURC GPIO18 input; never connect the two TX outputs together.

If AUX2 is not listed in Hardware settings, follow the EdgeTX procedure in section 8.

## 5. Configure RF and trainer mode on TX16S

Create or duplicate an EdgeTX model to avoid overwriting existing boat settings.

On the transmitter, press **MDL → Model Setup**:

| Setting | Value |
| --- | --- |
| Internal RF module | Usual boat receiver and protocol |
| External RF module | OFF |
| Trainer mode | **Master / SBUS Module** |

The transmitter remains bound to the boat receiver, not BURC. JR S.PORT is used here as a trainer **input**. If Master / SBUS Module is absent, install an EdgeTX version for the exact radio model providing this option, or use another compatible trainer connection.

The **SYS → Trainer** menu is for substituting a student's four stick axes. It is not the channel mapping needed here. If the model does not use a student transmitter, leave all four substitutions OFF. BURC commands are imported using direct TR sources in **Mixes**. A special function such as Trainer — Axes is not needed for this direct mapping and could replace the sticks. Do not change trainer settings used by another model without a backup.

## 6. Choose RCUL channels in Screens

In **RCUL Studio Screens**, open/create the BURC model and select **Trainer and transmission · This model**.

| Setting | JR bay only | JR bay + AUX1 or AUX2 Lua |
| --- | --- | --- |
| GPIO17 output | SBUS OUT Futaba — non-inverted TX | SBUS OUT Futaba — non-inverted TX |
| GPIO18 input | Input disabled | UART — EdgeTX Lua (AUX1) |
| SBUS speed | NORMAL — 14 ms | NORMAL — 14 ms |
| REP | REP 2 — 3 frames per symbol | REP 2 — 3 frames per symbol |
| Radio serial debug | No | Yes during setup |

Select the protocol matching the board reception settings: **Classic Xany** or **Sextet**. Message formats, channels and assignments must match between Screens and Boards.

### Worked example — PORTO, classic Xany

The [PORTO example](../../exemples/PORTO/README.en.md) shows a tug with Sound & Smoke S3. Touchscreen commands are grouped in two messages. Throttle remains a normal TX16S command.

| Item | Screens format/configuration | BURC channel |
| --- | --- | --- |
| M1 | SW: 8 contacts | 6 |
| M2 | 8-bit PROP + SW: 4 contacts | 7 |
| Throttle | Direct transmitter control, not a Xany message | TX16S CH3 |

| Touchscreen command | Assignment |
| --- | --- |
| Horn | M1:C1 |
| Anchor | M1:C2 |
| Seagulls | M1:C3 |
| Ambient sound | M1:C4 |
| Bell | M1:C5 |
| Engine start/stop | M2:C1 |
| Volume | M2:P |

One Xany message carries multiple contacts and optionally a proportional and/or angle value on a single radio channel. **Do not create a separate EdgeTX mix for each button.** One mix per channel carrying a message is sufficient.

### Extension example — up to six Xany messages

The following is a suggested allocation, not a fixed requirement. Enable only the used messages. Select spare channels and keep existing throttle, rudder and other controls.

| Message | BURC channel | TX16S mix source | RF output |
| --- | ---: | --- | --- |
| M1 | 6 | TR6 | CH6 |
| M2 | 7 | TR7 | CH7 |
| M3 | 8 | TR8 | CH8 |
| M4 | 9 | TR9 | CH9 |
| M5 | 10 | TR10 | CH10 |
| M6 | 11 | TR11 | CH11 |

Each message format must match Boards. When POD destinations are included in Xany, they use the channel of the message they are assigned to.

### Example — Sextet and POD360

In Sextet, M1 to M4 can share one main channel. Analogue A1 to A4 can use that common channel (0 in Screens) or dedicated channels. Each POD can be sent on its own channel.

| Function | Example channel in Screens | TX16S source | RF output |
| --- | ---: | --- | --- |
| Common Sextet commands | 6 | TR6 | CH6 |
| Dedicated A1 (if used) | 8 | TR8 | CH8 |
| Left POD | 12 | TR12 | CH12 |
| Right POD | 13 | TR13 | CH13 |

If an analogue value remains on the common channel, no separate mix is needed. These channel choices are configurable; reproduce the same configuration in the receiving boards.

## 7. Map trainer channels in EdgeTX Mixes

![Mapping BURC messages, EdgeTX mixes and receiver channels — PORTO](mappage.en.svg)

**TR6 is not CH6**: TR6 is channel 6 received from the trainer input; CH6 is channel 6 transmitted by the TX16S to the receiver. Matching numbers are deliberately used here for simplicity.

### Add M1 to CH6, step by step

1. On the radio, press **MDL** and open **Mixes**.
2. Select output **CH6**. Check that it does not already control a required function.
3. Add a mix line to CH6 and open its settings.
4. Under **Source**, select the trainer input category and choose **TR6** (equivalent label depending on language). Do not choose CH6 as the source.
5. Apply the following settings and return to the mix list:

![Main settings for CH6 mix](mixage.en.svg)

| Field on the main EdgeTX screen | Value |
| --- | --- |
| Name (optional) | BURCM1 |
| Source | TR6 |
| Weight | 100% |
| Offset | 0% |
| Switch | --- (always active) |
| Curve | Diff 0% (linear) |

See the [actual mix configuration screen in the EdgeTX manual](https://manual.edgetx.org/color-radios/model-settings/inputs-mixes-and-outputs/mixes).

6. Repeat for **CH7**, with source **TR7** and name BURCM2.

The mix list should contain:

```text
CH3    +100%  [usual throttle source]
CH6    +100%  TR6     BURCM1
CH7    +100%  TR7     BURCM2
```

CH1, CH2, CH3, CH4 and other used channels retain their own mixes. The throttle source above is illustrative: keep your model's actual source.

For the protocol channels, under **Outputs**, keep Min −100%, Max +100%, subtrim 0, centre 1500 µs, normal direction and no curve. Do not add trim, expo, additional mixes or slow: these would alter the RCUL symbols.

> [!IMPORTANT]
> RCUL channels carry encoded messages, not servo positions. Reserve each for its own transmission and ensure the RF module and receiver carry all used channels. For example, an allocation using CH13 needs at least 13 channels on the radio link. Never overwrite a propulsion or safety channel.

### Different channel numbers

If BURC outputs M1 on channel 6 but it must arrive at CH10 on the receiver, create CH10 ← TR6 in EdgeTX and configure M1 on CH10 in Boards. Keep a single destination for the message. TR6 → CH6 remains the simplest arrangement.

## 8. Install Lua if BURC needs radio channel values

This section is optional. For touchscreen commands only, keep **Input disabled**.

### Free AUX2 if Bluetooth occupies the port (TX16S MK2)

J2/AUX2 can be used for Lua when EdgeTX firmware is built **without Bluetooth support**. Physically omitting a Bluetooth module or turning Bluetooth off in settings is not enough: with `BLUETOOTH=YES`, AUX2 is reserved and disappears from the Hardware menu. In EdgeTX 2.12.6 for TX16S, Bluetooth is disabled by default and AUX2 is enabled ([EdgeTX source code](https://github.com/EdgeTX/edgetx/blob/v2.12.6/radio/src/targets/horus/CMakeLists.txt)).

If AUX2 is missing and you want to use J2:

1. Back up the entire transmitter SD card (models, settings and scripts) and keep a copy of the current firmware. Keep all actuators unpowered.
2. Open [EdgeTX Buddy — CloudBuild](https://buddy.edgetx.org/#/flash?source=cloudbuild) in Chrome or Edge. Select a compatible stable version (2.12.6 in this procedure), then **RadioMaster TX16S / TX16S Mark II**.
3. Select your preferred language flag, if needed. **Do not add the Bluetooth flag** (or remove it using the − button if present). It is disabled by default for this target; YES enables it and hides AUX2.
4. With the transmitter fully switched off, connect its top USB-C port to the PC to enter DFU mode. Do not touch the trims or power button.
5. Click **Flash via USB**, select **STM32 BOOTLOADER (0483:DF11)**, then start flashing. If Windows shows an exclamation mark next to STM32 BOOTLOADER, follow [EdgeTX driver troubleshooting](https://manual.edgetx.org/installing-and-updating-edgetx/having-trouble-updating) (ImpulseRC Driver Fixer). Wait for the completion confirmation before disconnecting USB.
6. Start the TX16S normally, update its SD content if necessary while retaining models and scripts, then check **SYS → Hardware**: AUX2 is available when the firmware does not reserve it for Bluetooth. Check radio settings, channels and models before operating the boat again.

If Bluetooth support must be retained, use AUX1 with the internal soldered connection described in section 4. No transmitter firmware change is necessary for that option if AUX1 already supports LUA.

### Install and enable the RCUL script

1. [Download rcul.lua](../../fabrication/BURC_V2/rcul.lua?raw=1). The filename must be exactly `rcul.lua`.
2. Connect TX16S in USB storage mode or insert its microSD card into the PC. Copy to **the transmitter's SD card**:
   
   ```text
   SCRIPTS/FUNCTIONS/rcul.lua
   ```

3. On the radio, press **SYS → Hardware → Serial Port**, and set **AUX2 = LUA** for J2 on the MK2, or **AUX1 = LUA** if using AUX1 wiring. Do not assign a second port to LUA. Port Power may remain off if unused.
4. Press **MDL → Special Functions** and add the illustrated setting:

![Lua special function settings](../../fabrication/BURC_V2/fonction-lua.en.svg)

| Field | Value |
| --- | --- |
| Switch | ON |
| Function | Lua Script |
| Script | rcul |
| Repeat | ON if offered |
| Enable | Yes |

5. In Screens, select **UART — EdgeTX Lua (AUX1)** for the model. This label identifies the BURC UART/Lua mode and also applies to AUX2. The `rcul.lua` script does not select a fixed port number and the BURC firmware is unchanged.
6. In BURC's POD settings, assign the **radio output channels CH1 to CH16** corresponding to the desired joystick axes or power. These are not TR channel numbers. For example, if CH3 carries throttle, select 3 for the power source when it should follow throttle. Do not assign a channel carrying an RCUL message to a joystick axis.

The script transmits the 16 final EdgeTX mixer output values around 20 times per second, at 115200 baud, 8N1 non-inverted. It does not add another RF channel. Avoid launching a standalone script during operation, as it may suspend function scripts.

## 9. Prepare the BURC SD card and receiver configuration

1. Format a new microSD card as FAT32 or back up its existing contents. See [folder structure and image formats](../../fabrication/BURC_V2/README.en.md#microsd-card--configuration-and-images).
2. In Screens, export the configuration and required resources. Put `burc_config.json` in **`/CONFIG/`**, plus the exported image/icon folders when needed.
3. Insert the card and restart BURC. Select the model matching the TX16S model.
4. In **Studio Boards**, open/create the boat project, set receiver and Xany/Sextet messages consistently. For PORTO: M1 on CH6 (8 contacts), M2 on CH7 (4 contacts + proportional), throttle on CH3.
5. Configure receiving functions (RCUL contacts, lights, sounds, servos, etc.) according to their assignments. The boat receiver communicates with the boards using its own interface (SBUS or another supported protocol), independently of the trainer SBUS cable. Cards can operate alone or with ESP-NOW depending on configuration.
6. Send and read back board settings. Save the Screens and Boards projects.

## 10. First commissioning

Start **with propulsion and actuators disconnected**, with matching EdgeTX and BURC models.

| Check | Expected behaviour |
| --- | --- |
| Radio alone | Normal throttle and rudder channels respond to usual controls. |
| BURC on | TX16S channel monitor shows used trainer-mapped channels. Xany/Sextet bars can vary rapidly: they carry symbols, not on/off states. |
| BURC button or slider | Receiving board decodes the corresponding contact or proportional value. |
| With AUX1 or AUX2 Lua | BURC serial debug at 115200 baud shows `[LUA RX] LIVE`, approximately +20 valid frames/s and `[LUA CH]` shows channel values. |
| Standard CH3 movement | Approximately 173 to 1811, centre 992. Verify the actual channel assigned to a joystick or power source. |
| Disconnect UART cable only | After 250 ms without a valid frame, `WAIT/LOST` appears and commands relying on radio input enter their safe behaviour. Touchscreen commands continue to be sent. |
| Reconnect UART | Automatically returns to `LIVE` with channel values. |

Zero power applies to POD power relying on incoming radio channels; it does not replace receiver or propulsion controller failsafe. Configure those separately and check radio-link loss with actuators disconnected. Reconnect actuators only after these checks, then disable radio serial debug if not needed.

## Troubleshooting

| Symptom | Check |
| --- | --- |
| BURC does not power on | Measure MP1584 output at 5 V, common ground and Master/SBUS Module mode. |
| No trainer input in the mix | Check model trainer mode, BURC power, S.PORT to GPIO17 wiring and signal polarity. |
| TR6 works but CH6 does not | Check CH6 mix: TR6 source, 100% weight, no curve, no competing mix. |
| Channels move but board receives no RCUL command | Check receiving protocol, message format and channel in Boards, EdgeTX output limits/reversal and RF channel count. |
| `[LUA RX] WAIT/LOST` | Check GPIO18, actual TX and ground, selected AUX port = LUA, script on radio SD, special function ON and enabled. |
| AUX2 missing in Hardware settings | Check whether EdgeTX was built with Bluetooth support; follow the CloudBuild procedure in section 8 or use AUX1. |
| rcul not listed in Special Functions | Check `/SCRIPTS/FUNCTIONS/rcul.lua`, extension and restart EdgeTX. |
| UART Lua cannot be selected | Update BURC and Screens to versions offering this mode. |
| POD joystick does not respond | Check debug values, assign transmitter CH output channels, not TR sources, in POD settings. |

## See also

- [BURC V2 manufacturing and wiring — other radios, SBUS/CPPM](../../fabrication/BURC_V2/README.en.md).
- [PORTO example](../../exemples/PORTO/README.en.md).
- EdgeTX manuals: [model setup](https://manual.edgetx.org/color-radios/model-settings/model-setup), [trainer](https://manual.edgetx.org/color-radios/model-settings/model-setup/trainer), [mixes](https://manual.edgetx.org/v2.10/color-radios/model-settings/inputs-mixes-and-outputs/mixes), [outputs](https://manual.edgetx.org/v2.10/color-radios/model-settings/inputs-mixes-and-outputs/outputs), [hardware](https://manual.edgetx.org/color-radios/radio-settings/hardware), [special functions](https://manual.edgetx.org/color-radios/model-settings/special-functions).
