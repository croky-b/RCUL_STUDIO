# JR bay module V2 — RadioMaster TX16S

[Français](README.md) · **English**

![Exploded view](Baie_JR_V2_Planche_Vue_Eclatee.png)

![Interior views](Baie_JR_V2_Planche_Interieure.png)

### Female header installation

Insert a female pin header into each of the two recesses in the JR bay body: the rectangular opening in the separate insert and the rectangular recess formed in the enclosure itself. The headers are designed for a tight fit. Light sanding is required to adjust the fit. Retain a tight fit to keep the headers securely in place.

### BURC output connector

The **four-pin female XH-type connector** fits into its dedicated mounting piece. It allows the cable between the JR bay module and the BURC display to be disconnected without dismantling the module.

![Parts list](Baie_JR_V2_Planche_Nomenclature.png)

![Pin header assembly](Baie_JR_V2_Planche_Pinheader.png)

## Electrical wiring

![JR bay module V2 wiring diagram](schema-electrique.en.svg)

The JR module takes power and the trainer signal from the original JR bay connector. The small **two-pin male header** fitted in the recess of the TX16S brings out **AUX2** from the internal J2 connector. The removable module receives this link through its matching female header.

### Components

| Component | Purpose |
| --- | --- |
| MP1584 | Buck converter adjusted to 5 V |
| SS12D00 | Two-position, three-terminal slide switch |
| Green LED + 1 kΩ resistor (¼ W) | 5 V power indicator |
| JR bay female header | VBAT, GND and S.PORT |
| Two-pin male header + female header | AUX2 signal connection |
| Four-pin female XH-type connector | Detachable connection to the BURC display |

### XH connector — four signals

| Signal | BURC connection |
| --- | --- |
| Regulated +5 V | D3 left pad |
| GND | Common ground |
| SBUS | GPIO17 (BURC output) |
| AUX2 — UART/Lua | GPIO18 (BURC input) |

The table lists the four signals, not their physical contact order. Identify the corresponding pinout at both ends of the cable before connecting it.

### Connections

| From | To |
| --- | --- |
| JR BAT+ (VBAT) | SS12D00 common terminal (COM) |
| SS12D00 outer ON terminal | MP1584 IN+ |
| Other outer terminal | Not connected |
| JR GND | MP1584 IN− and OUT−, BURC GND and LED cathode |
| MP1584 OUT+ | +5 V on the BURC D3 left pad |
| MP1584 OUT+ | 1 kΩ resistor, then LED anode |
| BURC GPIO17 | JR S.PORT — SBUS trainer (inverted TX) |
| AUX2 actual TX (J2), through the header | BURC GPIO18 — optional UART/Lua |

For AUX2, only actual TX is required if the common ground through the JR bay is established. The second contact can carry ground if wired accordingly. This diagram does not assign a physical left/right pin order: identify the two header contacts using a multimeter. Do not connect AUX power or actual RX to BURC.

> [!IMPORTANT]
> Adjust and measure the MP1584 output to **5 V before connecting BURC**. Do not bridge D3. GPIO17 and GPIO18 are 3.3 V logic signals: never apply 5 V or VBAT. Check for back-powering through data lines: the SS12D00 switches only VBAT. Do not leave active data signals connected to an unpowered BURC without a suitable power-off-protected interface (e.g. buffers with Ioff). Disconnect other power sources before USB programming.


See the [complete BURC TX16S guide](../../../documentation/BURC_TX16S/README.en.md) for J2/AUX2, EdgeTX and Lua setup.
