# Wiring and GPIO Mapping (Raspberry Pi Pico W)

This document describes the exact electrical mapping derived from the provided Wokwi `diagram.json`.

## Components

- Raspberry Pi Pico / Pico W
- 4x4 membrane keypad
- 12 LEDs (8 blue, 4 red)
- 12 × 220Ω resistors (series with LEDs)
- 4 × 1kΩ resistors (row pull-up chain to 3V3)

## Keypad Connections

| Keypad Pin | Pico W GPIO |
|---|---|
| C1 | GP19 |
| C2 | GP18 |
| C3 | GP17 |
| C4 | GP16 |
| R1 | GP26 |
| R2 | GP22 |
| R3 | GP21 |
| R4 | GP20 |

### Keypad Pull-ups (as in diagram)

Rows R1..R4 are linked through four 1kΩ resistors to 3V3 in a chained pull-up network:

- R1 ↔ 1kΩ ↔ R2 ↔ 1kΩ ↔ R3 ↔ 1kΩ ↔ R4 ↔ 1kΩ ↔ 3V3

## LED Connections

All LED cathodes go to GND. Each anode goes through a 220Ω resistor to a GPIO pin.

| Logical LED | Label | GPIO |
|---|---|---|
| ledPins[0] | 1 | GP11 |
| ledPins[1] | 2 | GP10 |
| ledPins[2] | 3 | GP9 |
| ledPins[3] | 4 | GP8 |
| ledPins[4] | 5 | GP7 |
| ledPins[5] | 6 | GP6 |
| ledPins[6] | 7 | GP5 |
| ledPins[7] | 8 | GP4 |
| ledPins[8] | A | GP3 |
| ledPins[9] | B | GP2 |
| ledPins[10] | C | GP28 |
| ledPins[11] | D | GP27 |

## Functional Mapping

- `1..8`: turns ON the corresponding blue LED.
- `9`: turns ON all blue LEDs (`1..8`).
- `0`: turns OFF all blue LEDs (`1..8`).
- `A..D`: turns ON corresponding red LED.
- `*`: turns ON all red LEDs (`A..D`).
- `#`: turns OFF all red LEDs (`A..D`).

## Wokwi Run Notes

1. Use Pico/Pico W board.
2. Recreate the above GPIO map.
3. Ensure LED orientation: anode -> resistor -> GPIO, cathode -> GND.
4. Start simulation and test each keypad key.
