# RCUL Sound & Smoke S3

[Français](Sound_Smoke_S3.md) · **English**

**Sound simulation and smoke control module for radio-controlled models.**

Sound & Smoke S3 is an ESP32-S3-based electronic board developed primarily for functional model boats. Its aim is to reproduce the sound environment of a real model by synchronising sounds and visual effects with the operator's commands.

## 🔊 Engine simulation

- Control of one or two independent engines.
- Simulation of startup, idle, acceleration, deceleration and shutdown.
- Sound adapted to engine RPM.
- Classic mode with pitch variation according to RPM.
- **MultiRPM** mode using samples at several engine speeds and smooth transitions between them.
- Support for different engine types through sound banks: diesel, petrol, turbo diesel, etc.

## 🎵 Sound effects

- Fog horns and horns.
- Sirens and alarms.
- Mechanical noises, accessory sounds and ambient sounds.
- Customisable sounds triggered from the radio transmitter.
- Simultaneous playback of several effects.
- Volume and stereo balancing.

Sound banks are customisable, allowing the sound environment to be adapted to each model.

## 💨 Smoke control

- Control of smoke generators compatible with the board.
- Smoke output adjusted according to engine RPM.
- Smoke effects synchronised with engine operating phases.

Electrical characteristics and smoke generator connections depend on the PCB revision and the hardware used.

## 📡 Communication and RCUL integration

Sound & Smoke S3 can operate independently or as part of a group of RCUL boards.

- Receives radio commands via compatible modes.
- Supports RCUL protocol commands.
- Wireless board-to-board communication via ESP-NOW.
- Interaction with Light & Servo and Mini Light & Servo boards.
- Control from a compatible BURC interface.
- Ability to synchronise lighting animations with sound events via other RCUL boards.

## ⚙️ Configuration with RCUL Studio

Settings are accessible through **RCUL Studio**, without modifying or recompiling firmware.

The suite allows you to:

- Configure radio and RCUL commands.
- Adjust engines, sound effects and smoke.
- Prepare and customise audio banks.
- Save and restore configurations.
- Install and update firmware directly via USB.

## An evolving system

Sound & Smoke S3 is developed as part of the RCUL ecosystem, with a modular architecture allowing its features to grow progressively. It is suitable for small models as well as complex vessels such as tugboats, barges, workboats or boats with multiple engines.

## Wiring guide

- **[Sound & Smoke S3 — A4 PDF, PCB V1.1 (French)](Sound_Smoke_S3/sound_A4.pdf)**: connectors, jumpers, power supplies, audio connections and peripherals.
- [SX1509 expansion — 16 outputs](SX1509/README.en.md).

## Useful links

- [Sound & Smoke S3 manufacturing files](../fabrication/Sound_Smoke_S3/README.en.md)
- [Download RCUL Studio](https://github.com/croky-b/RCUL_STUDIO/releases/latest)
- [First-time firmware installation and updates](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md)
- [RCUL documentation](README.en.md)

The **RC Universal Link (RCUL)** protocol — *Radio Controlled Universal Link* — was created by [Philippe Loussouarn (RC-NAVY)](http://p.loussouarn.free.fr/). See the [introduction to the BURC/RCUL system on Modelisme.com](https://www.modelisme.com/forum/threads/boitier-universel-rc.214196/).
