# Pico W Keypad-to-LED Controller

Firmware and documentation for a **Raspberry Pi Pico W** project where a **4x4 matrix keypad** controls **12 LEDs**.

> This repository was reorganized for clarity and reproducibility. The core control logic was preserved.

## Project Overview

The program scans a 4x4 keypad and maps each pressed key to one or more LEDs:

- Numeric keys `1..8`: turn on one blue LED each.
- Key `9`: turn on all blue LEDs (`1..8`).
- Key `0`: turn off all blue LEDs (`1..8`).
- Keys `A..D`: turn on one red LED each.
- Key `*`: turn on all red LEDs (`A..D`).
- Key `#`: turn off all red LEDs (`A..D`).

## Repository Structure

```text
.
├── CMakeLists.txt
├── include/
│   └── README.md
├── src/
│   └── main.cpp
├── docs/
│   ├── architecture.md
│   └── wiring.md
└── README.md
```

## Features

- Clear one-key-to-action LED behavior.
- Deterministic GPIO mapping for keypad rows/columns and LEDs.
- Compatible wiring guide for **Wokwi simulation** and **real hardware**.
- Documentation-first structure for maintenance and extension.

## Hardware Components

Derived from `diagram.json` (Wokwi):

- 1x Raspberry Pi Pico / Pico W
- 1x 4x4 membrane keypad
- 12x LEDs (8 blue + 4 red)
- 12x resistors, 220Ω (LED current limiting)
- 4x resistors, 1kΩ (keypad row pull-up network to 3V3)
- Jumper wires

## GPIO Summary

See full mapping in [`docs/wiring.md`](docs/wiring.md).

- Keypad columns: `GP19, GP18, GP17, GP16`
- Keypad rows: `GP26, GP22, GP21, GP20`
- LEDs: `GP11, GP10, GP9, GP8, GP7, GP6, GP5, GP4, GP3, GP2, GP28, GP27`

## Build / Flash

## Option A: Wokwi (fastest)

1. Create a new Pico/Pico W project in Wokwi.
2. Copy `src/main.cpp` logic into your Wokwi sketch (or adapt to your existing project file).
3. Recreate wiring from [`docs/wiring.md`](docs/wiring.md) or import your `diagram.json`.
4. Start simulation and press keypad keys to validate behavior.

## Option B: Real hardware (Pico W)

Because the provided source uses `Keypad.h` with `setup()`/`loop()`, it follows an **Arduino-style runtime**. Use the Pico W Arduino core workflow:

1. Install Arduino IDE 2.x.
2. Install "Raspberry Pi Pico/RP2040" board package.
3. Select board: **Raspberry Pi Pico W**.
4. Copy `src/main.cpp` into your sketch.
5. Wire exactly as shown in [`docs/wiring.md`](docs/wiring.md).
6. Upload and test with keypad input.

> If you prefer pure Pico SDK (`pico/stdlib`), keep logic identical and port only framework glue.

## Wi-Fi Notes

This project does **not** use Wi-Fi currently. No credentials are required.

If Wi-Fi is added later:

- Store credentials in a separate ignored config file.
- Never hardcode SSID/password in source control.
- Provide placeholders in examples (e.g., `WIFI_SSID`, `WIFI_PASS`).

## Behavior Preservation

- LED/key mapping arrays and switch-case actions were preserved.
- No functional changes were introduced to key handling behavior.

## Assumptions

- The supplied wiring and code are the source of truth.
- `diagram.json` references `wokwi-pi-pico`; documentation targets Pico W as requested (pinout-compatible for used GPIOs).
