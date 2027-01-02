# PORTO — BURC and Sound & Smoke S3

[Français](README.md) · **English**

PORTO is an example tugboat with a BURC touchscreen and a Sound & Smoke S3 board connected to the receiver via SBUS. The sound engine uses the MultiRPM bank `MR_6M26`, with seven engine speeds from 600 to 1,800 rpm.

## Example files

| File | Use |
| --- | --- |
| `PORTO_R2.png` | BURC screen preview |
| `PORTO_Essai_R2.html` | Download and open in Chrome to test the controls and sounds without hardware |
| `PORTO_RCUL_R2.zip` | Écrans (Screens) and Cartes (Boards) projects, BURC link, BURC SD configuration and instructions |

## Controls

| Control (French screen label) | Assignment | Use |
| --- | --- | --- |
| Engine (Moteur) | M2:C1 | Start or stop the sound engine |
| Horn (Corne) | M1:C1 | Hold the button to prolong the sound |
| Anchor (Ancre) | M1:C2 | Toggle the switch to play an anchor manoeuvre sound |
| Seagulls (Mouettes) | M1:C3 | Play USER3 sound |
| Ambience (Ambiance) | M1:C4 | Enable or disable background sound at neutral |
| Bell (Cloche) | M1:C5 | Play USER5 sound |
| Volume (Volume) | M2:P | Adjust volume with the central slider |
| Throttle (Gaz) | CH3 | Vary the engine sound speed |

## Installation

Reference versions — BURC 2.13.8, Sound & Smoke 3.4.9, Écrans 37.10 and Cartes 0.136.

1. Extract `PORTO_RCUL_R2.zip` and open `README.md` in the `PORTO_R2` folder (original instructions in French).
2. In Écrans, open `PORTO.projet.json`. In Cartes, open `PORTO.cartes.json` as a boat project.
3. Back up your settings and both SD cards. This example's BURC configuration replaces the existing model collection.
4. For the Sound & Smoke board, use the [SD audio pack](../../audio/Sound_Smoke_S3/README.en.md). The example's `SD_BURC` folder is reserved for BURC.
5. On the transmitter, send M1 on CH6 (SW:8) and M2 on CH7 (PROP + SW:4). Keep CH3 for throttle.

For a TX16S using the JR bay S.PORT trainer input, select **SBUS OUT — inverted TX** in Screens (not Futaba). The supplied project and SD configuration use this polarity. For other radios, select the polarity they require.

For a step-by-step explanation, see the [PORTO tutorial](../README.en.md).
