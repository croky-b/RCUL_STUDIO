# JR bay module V2 — RadioMaster TX16S

[Français](README.md) · **English**

![Exploded view](Baie_JR_V2_Planche_Vue_Eclatee.png)

![Interior views](Baie_JR_V2_Planche_Interieure.png)

### Female header installation

Insert a female pin header into each of the two recesses in the JR bay body: the rectangular opening in the separate insert and the rectangular recess formed in the enclosure itself. The headers are designed for a tight fit. Light sanding is required to adjust the fit. Retain a tight fit to keep the headers securely in place.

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

The SS12D00 switches off **the MP1584 input supply**, not its output. The LED is connected across the regulated 5 V supply in parallel with the display, with its series resistor. Identify COM and ON using a continuity meter before soldering.

For AUX2, only actual TX is required if the common ground through the JR bay is established. The second contact can carry ground if wired accordingly. This diagram does not assign a physical left/right pin order: identify the two header contacts using a multimeter. Do not connect AUX power or actual RX to BURC.

> [!IMPORTANT]
> Adjust and measure the MP1584 output to **5 V before connecting BURC**. Do not bridge D3. GPIO17 and GPIO18 are 3.3 V logic signals: never apply 5 V or VBAT. Check for back-powering through data lines: the SS12D00 switches only VBAT. Do not leave active data signals connected to an unpowered BURC without a suitable power-off-protected interface (e.g. buffers with Ioff). Disconnect other power sources before USB programming.

The SS12D00 current rating depends on the manufacturer (e.g. [0.3 A](https://www.gangyuan.com/Products/ss12d00.html) or [0.5 A](https://datasheet.lcsc.com/lcsc/2410121613_SOFNG-SS-12D00-G3_C22355741.pdf)). Direct series wiring is suitable only if the DC rating covers the MP1584 maximum input current, including startup. Measure it with the display and accessories; otherwise use an appropriately rated switch or power switch circuit. The MP1584 module must also be suitable for the actual load.

See the [complete BURC TX16S guide](../../../documentation/BURC_TX16S/README.en.md) for J2/AUX2, EdgeTX and Lua setup.
