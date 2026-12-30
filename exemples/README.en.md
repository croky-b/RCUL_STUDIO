# PORTO — Create your first BURC + Sound & Smoke S3 model

[Français](README.md) · **English**

Tutorial based on the **PORTO** project: Écrans (Screens) 37.10, Cartes (Boards) 0.136, BURC 2.13.8 and Sound & Smoke S3 3.4.9.

The aim is to recreate the project from an empty model, then understand how each on-screen control triggers a Sound function. The supplied project lets you compare settings at any time.

The French interface names are retained in bold where useful so you can find the corresponding menus in RCUL Studio.

## 1. Choose the boat's functions

PORTO uses a BURC and a Sound & Smoke S3 board. The Sound board receives SBUS from the receiver. No ESP-NOW network is needed for this example.

```text
BURC ── SBUS trainer ──> Radio transmitter ──> Receiver ── SBUS ──> Sound & Smoke
                                │
                                └── CH3: throttle (sound engine speed)
```

BURC transmits contacts and volume on channels 6 and 7. Sound interprets these commands. The throttle stick controls the sound engine speed independently of the buttons.

There is no servo control, physical winch, smoke or ESC output in this example. The anchor is an audio simulation.

## 2. Build the screen in Écrans

1. Open **RCUL Studio → Écrans** (Screens).
2. In **Gérer les modèles** (Manage models), add a model and name it `PORTO`.
3. Open **Configuration BURC** and select **Transmission → Xany classique · M1 à M6** (Classic Xany · M1 to M6). Leave automatic format adaptation enabled.
4. Return to **Écrans → Construire** (Build). Create a custom screen (or reuse the initial page), open **Galerie des gabarits** (Template gallery) and select **6 commandes + slider central**. In the screen properties, enter **PORTO - SON** in **Nom affiché** (Displayed name). Keep a single page for this model.
5. Arrange the controls as shown in the table below. Select each control and set its address under **Adresse de la commande** (Control address: Xany message, contact), then its text under **Nom sous la commande** (Name under control).

| Position | Name (French label) | Control type | Address |
| --- | --- | --- | --- |
| Top left | Engine (Moteur) | Permanent (latching) | M2:C1 |
| Middle left | Horn (Corne) | Momentané (momentary) | M1:C1 |
| Bottom left | Bell (Cloche) | Momentané | M1:C5 |
| Top right | Seagulls (Mouettes) | Momentané | M1:C3 |
| Middle right | Anchor (Ancre) | Permanent | M1:C2 |
| Bottom right | Ambience (Ambiance) | Permanent | M1:C4 |
| Centre | Volume | Slider | M2:P |

A **Permanent** control retains its state after release. It is used to keep the engine or ambience enabled. For the anchor, Sound plays a manoeuvre audio sequence each time its state changes.

A **Momentané** control is active only while pressed. Sound duration then depends on the Sound setting (play once or while held).

For the slider, select message M2, **Normal · 0 à 100 %** mode, normal direction and an initial value of **50%**. All switches start OFF.

### Appearance used

- Light theme, black outlines.
- Switches: grey `#526579` when OFF, green `#16844c` when ON.
- Momentary buttons: blue `#146689` when OFF, dark blue `#1f3853` while pressed.
- Icons: speaker/volume for the horn, bell and musical note for the seagulls.

Colours and icons are purely visual. Addresses define the transmitted function.

![Completed PORTO screen (French labels)](https://raw.githubusercontent.com/croky-b/RCUL_STUDIO/main/exemples/PORTO/PORTO_R2.png)

Click **Tester** (Test) to check the switches, buttons and slider. This mode is a local simulation without radio transmission.

Under **Ouverture de START**, select PORTO - SON.

## 3. Configure BURC transmission and the transmitter

In **Configuration BURC**, check the model settings:

| Setting | Value |
| --- | --- |
| Transmission | Xany classique · M1 à M6 |
| Trainer output | SBUS OUT Futaba · TX non inversé (non-inverted TX) |
| SBUS speed | NORMAL · 14 ms |
| Additional repetitions REP | 2 |
| Automatically adapt formats to the model's controls | Enabled |
| ESP-NOW | Disabled |

Under **Formats des messages** (Message formats), assign the radio channels:

| BURC message | Channel | Resulting format | Reason |
| --- | --- | --- | --- |
| M1 | CH6 | SW:8 | Five contacts are used (C1 to C5): SW:4 is insufficient. |
| M2 | CH7 | PROP + SW:4 | One proportional slider and one contact (C1). |
| M3 to M6 | — | Inactive | No controls used. |

`Mx:Cy` identifies contact y of message x. `Mx:P` refers to the proportional value of message x. A slider from 0 to 100% is transmitted using 8 bits.

**On a TX16S with SBUS trainer input adapted to BURC**, configure the EdgeTX model to apply trainer channels 6 and 7 to radio outputs 6 and 7, without curves or travel modifications. Reserve channel 3 for the throttle stick. It must be neutral when the stick is centred. Check the assignments in the transmitter's channel monitor.

Trainer and receiver settings depend on the hardware used. BURC does not automatically program the transmitter.

## 4. Transfer addresses to Cartes

In Écrans, **Configuration BURC → Exporter la liaison pour les cartes** (Export board link) generates `burc_liaison_cartes.json`.

1. Open **RCUL Studio → Cartes** (Boards).
2. In the boat view, create a PORTO project and add a **Sound & Smoke** board.
3. In **Liaison BURC V2 → cartes**, open `burc_liaison_cartes.json`.
4. Tick the Sound & Smoke board, select M1 as **message principal** (primary message) and M2 as **message secondaire** (secondary message).
5. Click **Appliquer la liaison aux cartes cochées** (Apply link to selected boards).

The link imports the channels, formats and control names. It does not choose sound functions, WAV files or engine settings. These still need to be configured in Sound.

In **Réception / RCUL** (Reception / RCUL), check:

| Field | Value |
| --- | --- |
| RC input | Filaire UART (wired UART) |
| Wired protocol | SBUS |
| Engine control source | RCUL |
| Radio channel — primary message | 6 |
| Primary message format | SW:8 |
| Radio channel — secondary message | 7 |
| Secondary message format | PROP + SW:4 |

In Sound, the secondary message decoder uses internal address M5. The builder displays **M2:C1** when the BURC link is imported. Without the link, it may display secondary message C1 (M5C1). These represent the same command in this example, not a third message to transmit.

## 5. Configure Sound & Smoke

### 5.1. SD card and audio files

Download the [SD audio pack](../audio/Sound_Smoke_S3/README.en.md) for Sound 3.4.9. Extract it, then copy its folders to the root of a Sound SD card.

In **Informations Sound / SD → Choisir le dossier de la SD** (Choose SD folder), select the root or extracted folder. This references the WAV files in Cartes. It does not copy the sounds onto the SD card.

### 5.2. Sound engine

On the **Moteur** (Engine) page, use these settings:

| Setting | PORTO value | Effect |
| --- | --- | --- |
| Sound system | MULTIRPM | Uses several recordings at different engine speeds. |
| MultiRPM folder | MR_6M26 | Marine diesel bank, 7 speeds: 600 to 1,800 rpm. |
| Throttle channel | 3 | Sound engine speed follows the throttle stick. |
| Start / stop channel | 0 / unused | No dedicated conventional radio channel for starting. |
| RCUL contact · Engine start/stop | M2:C1 | Engine switch starts and stops the engine. |
| Start by throttle | Disabled | Moving the throttle stick does not start the engine. |
| Mode | BATEAU (boat) | Boat propulsion mode, centre neutral. |
| Number of engines and radio control | One engine — one channel | A single sound engine. |
| Engine 1 throttle source | Conventional radio channel | CH3, not an RCUL pod. |
| Sound output | Mono · two speakers | Same sound engine on left and right. |
| Gain with RPM | 1.5 dB | Raises sound level as engine speed increases. |
| Transient load effect | 3.0 dB | Temporarily increases sound during load changes. |
| Automatic engine stop delay | 5 s | Value retained in the project; start by throttle disabled. |

The bank is located in `ENGINES/MULTIRPM/MR_6M26/`. Keep its `moteur.json` file together with the RPM, startup and shutdown WAV files. Do not rename these files.

### 5.3. Sounds and buttons

In **Sons et boutons** (Sounds and buttons), enable only rows 1, 3 and 5. All others remain disabled.

| No. | Name | RCUL contact | Assignment | File / variant | Playback mode |
| --- | --- | --- | --- | --- | --- |
| 1 | Horn (Corne) | M1:C1 | HORN | Horn 1 — `/HORN/1.wav` | While held (HOLD) |
| 3 | Seagulls (Mouettes) | M1:C3 | User sound | `/USERSOUND/3_SEAGULL.wav` | Once |
| 5 | Bell (Cloche) | M1:C5 | User sound | `/USERSOUND/5_BELL.WAV` | Once |

The horn is a fixed sound with variable duration. The momentary contact must remain active while held. Seagulls and bell trigger a single playback on each new press, even if the button remains held.

USER row numbers correspond to the numbers used by files in `USERSOUND`. USER3 and USER5 were selected for PORTO to reuse existing SD files without renaming them.

### 5.4. Sound functions

On the **Fonctions sonores** (Sound functions) page:

| Setting | PORTO value | Effect |
| --- | --- | --- |
| RCUL contact · Anchor | M1:C2 | Plays a manoeuvre sound each time the switch is toggled. |
| Anchor sound duration | 2 s | Duration of the manoeuvre. |
| RCUL contact · Ambience | M1:C4 | Enables or disables background sound (test at neutral). |
| Ambience volume | 50% | Relative background sound level. |
| RCUL contact · Horn / fog | No contact | Automatic fog mode is not used. |
| HORN / LONG / SHORT variant | 1 | Shared variant selection; HORN uses horn 1. |
| Allow random sounds | Disabled | No random triggering. |

The anchor uses `FIXEDSOUND/ANCRE_START.wav`, `ANCRE_IDLE.wav` and `ANCRE_STOP.wav`. Ambience uses `FIXEDSOUND/AMBIENT.wav` and optionally `AMBIENT2.wav`, both present in the SD pack.

Leave the conventional radio channels controlling anchor, fog and ambience at 0: RCUL contacts are used instead.

### 5.5. Volume and unused functions

In **Options**:

| Setting | Value |
| --- | --- |
| Volume selection | RCUL proportional volume |
| Fallback volume — signal loss | 50% |
| Ambient volume | 50% |

Volume follows M2:P, initialised to 50% on the screen. The 50% fallback is not a volume limit during normal operation. Start testing at low volume.

Also check these pages:

- **Fumée / ESC** (Smoke / ESC): disabled.
- **ESP-NOW**: automatic start disabled, wired radio input.
- **Actions**, **Alarmes**, **Sorties vers L&S** (Alarms, Outputs to L&S): unused.
- **Vérification** (Verification): resolve any assignment conflicts before sending.

## 6. Save and install

The two SD cards serve different roles: the BURC SD card contains its screen configuration; the Sound SD card contains the sounds.

1. Back up current configurations and SD cards. Disconnect ESCs, motors and actuators before installation.
2. In Écrans, **Sauvegarder le projet** (Save project) keeps an editable file (`PORTO.projet.json` in the pack). **Exporter la configuration** (Export configuration) produces the configuration to copy into `CONFIG/burc_config.json` on the BURC SD card. Warning: it replaces the existing model collection.
3. In Cartes, save the boat project (`PORTO.cartes.json` in the pack).
4. If the boards do not yet have RCUL firmware, follow the [first-time installation procedure](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md). Use the complete package corresponding exactly to the board.
5. Connect Sound via USB, open the PORTO project and click **Envoyer à la carte** (Send to board). Cartes 0.136 automatically reads the board's native configuration, checks the hardware identity and applies the project settings.
6. Wait for confirmation of success, disconnect and reconnect the board.
7. With power off, insert the SD cards and start the modules. On BURC, select PORTO, then START.

**Lire la carte** (Read board) replaces the open project's settings with those from the hardware. To make an initial backup, read into a different project before opening PORTO.

## 7. Verify the controls

Test with no propulsion or actuators connected and at low volume.

| Test | Expected result |
| --- | --- |
| Engine ON, throttle at neutral | Startup, then idle. |
| Move CH3 throttle stick | Sound engine speed changes. |
| Engine OFF | Sound engine stops. |
| Horn, hold then release | Horn plays while held, then ends. |
| Seagulls / Bell | One playback per press. |
| Anchor ON then OFF | A manoeuvre sound at each toggle. |
| Ambience ON at neutral | Background sound audible, then stops at OFF. |
| Volume slider | Master volume changes. |

If a control does not work, check the button in Écrans, the trainer channel on the radio, the format received by Sound, the contact assignment and the WAV file on the SD card in that order. In the Sound console, USER_TEST 3 and USER_TEST 5 can also directly test the two user sounds.

## 8. Modify PORTO

To add a control, choose an unused contact, add it to the screen and assign it to a function in Sound. If the addition changes the automatic formats, regenerate and reimport the BURC link before sending settings to the boards.

This method applies to other models: define the functions, create the screen, choose the channels, export the link and configure each board according to the functions it controls.

---

[PORTO example files](PORTO/README.en.md)
