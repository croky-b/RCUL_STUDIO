<p align="center">
  <img src="assets/RCUL_Original.jpg" alt="RCUL logo" width="170">
</p>

<h1 align="center">RCUL Studio</h1>

<p align="center"><a href="README.md">Français</a> · <strong>English</strong></p>

<p align="center"><strong>An ecosystem for configuring and managing the functions of your radio-controlled models.</strong></p>

<p align="center"><a href="https://github.com/croky-b/RCUL_STUDIO/releases/latest"><img src="https://img.shields.io/badge/Download-RCUL%20Studio-1f883d?style=for-the-badge&logo=github&logoColor=white" alt="Download RCUL Studio"></a></p>

> **Credits:** the **RC Universal Link (RCUL)** protocol — *Radio Controlled Universal Link* — was created by **[Philippe Loussouarn (RC-NAVY)](http://p.loussouarn.free.fr/)**. RCUL Studio builds on this protocol and its radio-controlled modelling ecosystem.

RCUL Studio supports a modular system designed especially for functional model boats: lighting, servos, propulsion, sequences, sound simulation, smoke and on-screen controls.

The RCUL Studio suite allows you to configure, program and maintain compatible boards from a computer without compiling their firmware.

## Download and get started

- **[Download RCUL Studio 2.1 (ZIP, 88.2 MB)](https://github.com/croky-b/RCUL_STUDIO/releases/download/V2.1/RCUL_Studio_Suite_2_1_distribution.zip)** — complete distribution.
- **[RCUL Studio 2.2.2 patch (ZIP)](studio/RCUL_Studio_2_2_2_mise_a_niveau.zip?raw=1)** — differential Boards, Audio and Screens updates, with direct launch and integrated updates. [Patch installation](studio/README.en.md).
- **[Latest release](https://github.com/croky-b/RCUL_STUDIO/releases/latest)** — access the latest downloads.
- **[Firmware and first-time installation procedure](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md)** — initial installation on an ESP32 board and subsequent updates.
- **[Documentation](documentation/README.en.md)** — guides and useful links.

The **RCUL Studio 2.1** suite includes an application update manager independent of the firmware update manager. The complete 2.1 distribution is available in this repository's Releases.

## Applications

| Application | Main function |
| --- | --- |
| **Cartes (Boards)** | Configure RCUL boards, radio channels, servos, lighting effects, sequences and compatible networks. Install and update firmware via USB. |
| **Audio** | Create, prepare, edit and export engine sounds and audio effects for Sound & Smoke boards. |
| **Écrans (Screens)** | Design pages and controls for the BURC interface. |
| **Console** | Communicate with boards over USB and send configuration commands. |
| **Wiki** | Consult the documentation integrated into the suite. |

## RCUL modules

RCUL is designed as a set of modules that can operate independently or together depending on the model. Roles and connection methods depend on the hardware and its configuration.

| Module | Functions | Manufacturing |
| --- | --- | --- |
| **Light & Servo** | Lighting, servos, auxiliary functions and sequences. | [Folder](fabrication/Light_Servo/README.en.md) |
| **Mini Light & Servo** | Compact module for controlling functions and servos. | [Folder](fabrication/Mini_Light_Servo/README.en.md) |
| **[Sound & Smoke S3](documentation/Sound_Smoke_S3.en.md)** | Engine simulation, sound effects and smoke control. | [Folder](fabrication/Sound_Smoke_S3/README.en.md) |
| **BURC V2** | Touchscreen control interface for RC models. | [Folder](fabrication/BURC_V2/README.en.md) |
| **[SX1509 expansion](documentation/SX1509/README.en.md)** | 16-output I²C expansion for Mini L&S and Sound & Smoke. | [Folder](fabrication/SX1509/README.en.md) |
| **[Waveshare Servo Driver with ESP32](documentation/Waveshare.en.md)** | Remote serial-bus servo controller, integrated with RCUL via ESP-NOW. | Waveshare hardware |

Manufacturing files are added progressively, by board and hardware revision. The existence of a folder does not necessarily mean a PCB version is available to manufacture.

## History and credits

- **[Philippe Loussouarn (RC-NAVY)](http://p.loussouarn.free.fr/)**: creator of the RCUL protocol.
- **[Boîtier Universel RC — Modelisme.com](https://www.modelisme.com/forum/threads/boitier-universel-rc.214196/)**: reference discussion introducing the BURC/RCUL system, with explanations from RC-NAVY.
- **[pierrotm777](https://github.com/pierrotm777)**: major contribution to PCB design for the RCUL ecosystem.
- **[ESP32-BURC-Screen](https://github.com/pierrotm777/ESP32-BURC-Screen)**: historical BURC screen repository, introducing the original project and its contributors.

Many thanks to RC-NAVY and the contributors to the RCUL ecosystem.

## Files and documentation

- [Electronic board manufacturing](fabrication/README.en.md): Gerber archives, drill files, bills of materials and assembly information when published.
- [3D printing](impression-3d/README.en.md): compatible mechanical parts and accessories when available.
- [Documentation](documentation/README.en.md): installation, operation and wiring guides.
- [Studio](studio/README.en.md): suite installation and updates.
- [Examples](exemples/README.en.md): PORTO step-by-step tutorial.
- [Sound & Smoke SD audio](audio/Sound_Smoke_S3/README.en.md): audio packs and SD card preparation.

## Installation and updates

1. Download the complete Studio archive from the [latest release](https://github.com/croky-b/RCUL_STUDIO/releases/latest).
2. Extract the entire archive into a writable folder.
3. On Windows, run `Ouvrir_RCUL_Studio.cmd` with Python 3 installed. After applying the 2.2.2 patch, `Ouvrir_RCUL_Studio_Direct.cmd` also opens Studio with integrated updates, without the browser selector. Prefer Chrome or Edge for USB functions.
4. In **Studio Cartes (Boards)**, install the appropriate firmware on a new board, then configure it.
5. For future updates, use **Mises à jour de Studio** (Studio updates) on the home screen or **Mises à jour** (Updates) in Cartes for firmware.

Installed applications remain usable locally. An Internet connection is required to retrieve updates and downloads.

## About the distribution

RCUL firmware is distributed as compiled packages. Firmware and decoder source code are not part of this public distribution.

Hardware files are identified by reference and revision. Always check that the hardware, manufacturing files and firmware match before assembling and programming.

## Two complementary repositories

| Repository | Role |
| --- | --- |
| **RCUL_STUDIO** (here) | Public home page, Studio distributions, documentation and manufacturing files. |
| [RCUL_STUDIO_UPDATE](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md) | Application and firmware catalogue, downloads and technical updates. |

> English Markdown documentation is available alongside the French originals. Existing PDF wiring sheets, some illustrations and software interface labels remain in French; hardware files and downloads are shared between both languages.
