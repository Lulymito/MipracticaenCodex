# Architecture

## Overview

The firmware is a single-file, event-driven loop:

1. Initialize output pins for 12 LEDs.
2. Poll keypad for a pressed key.
3. Execute a switch-case action for that key.
4. Delay 10 ms and repeat.

## Code Modules

Even though everything is in one file, the structure is logically split:

- **Pin and matrix definitions**: keypad matrix and GPIO arrays.
- **Initialization (`setup`)**: configure LEDs as output and default OFF.
- **Runtime (`loop`)**: key scan + action dispatch.

## Data Structures

- `keys[4][4]`: physical keypad layout.
- `ledPins[12]`: LED GPIO order used by actions.
- `rowPins[4]`, `colPins[4]`: keypad wiring map.

## Behavioral Guarantees (Preserved)

- No key press (`NO_KEY`) produces no LED change.
- Actions only set targeted LED groups ON/OFF; no hidden toggles.
- Polling interval remains `delay(10)`.

## Extensibility (Without Breaking Behavior)

Safe improvements for future iterations:

- Split constants and mappings into a header under `include/`.
- Add compile-time checks for array sizes.
- Add a test harness for key-to-action mapping.

These improvements should keep key-action semantics identical.
