# Waveshare Servo Driver with ESP32 — RCUL integration

[Français](Waveshare.md) · **English**

The **Waveshare Servo Driver with ESP32** board (manufacturer reference 21593) is an ESP32-based serial-bus servo controller. This commercially available Waveshare board is integrated into the RCUL ecosystem through dedicated firmware and **ESP-NOW** communication.

## How it works with RCUL

The board receives commands sent wirelessly by a compatible RCUL module, then controls the connected serial-bus servos.

```text
Radio transmitter → compatible RCUL module → ESP-NOW → Waveshare board → serial servos
```

This enables remote servo control for model mechanisms and animations without a radio signal cable between the two boards. A suitable servo power supply is still required.

## Hardware

- ESP32 microcontroller.
- Serial-bus servo control interface (UART).
- USB Type-C programming connector.
- Waveshare hardware supports SC and ST servo ranges using the manufacturer's appropriate firmware. Compatibility of each model with RCUL firmware must be checked.

Consult the [official Waveshare documentation](https://docs.waveshare.com/Servo_Driver_with_ESP32) for connectors, electrical specifications and wiring precautions.

## RCUL firmware

The [RCUL firmware catalogue](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/catalogue.rcul.json) lists the target `WAVESHARE_SERVO` (variant `WAVESHARE_SERVO_ESP32`), version **0.5.4**, in the **test channel**.

- [RCUL firmware and procedures](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/README.en.md)
- [Download RCUL Studio](https://github.com/croky-b/RCUL_STUDIO/releases/latest)

RCUL firmware is separate from the original Waveshare firmware. Hardware compatibility and the first-time installation procedure must be verified before programming.

## Manufacturing

This is a Waveshare product, not a PCB developed for RCUL. Hardware documentation comes from the manufacturer; no RCUL manufacturing files are required for this board.

- [Official Waveshare documentation](https://docs.waveshare.com/Servo_Driver_with_ESP32)
- [RCUL documentation](README.en.md)
