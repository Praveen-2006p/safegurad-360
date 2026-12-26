# SafeRide 360

A smart-helmet prototype: crash detection, a head and neck airbag trigger, and an automatic GPS alert by SMS.

> **Prototype only. Do not rely on it for protection.** The detection thresholds are untested starting values, no airbag is included, and nothing here is certified. The deploy pin drives a test LED. Always wear a certified helmet (ISI mark, IS 4151 in India).

## How it works

1. **Monitor:** an MPU6050 is sampled 200 times a second while the chin strap is fastened.
2. **Detect:** free fall with rotation, or a violent hit with rotation, triggers the deploy output. A hard hit followed by stillness also counts as a crash.
3. **Inflate:** the deploy output lights a test LED (standing in for the collar).
4. **Alert:** after a 10-second countdown, an SMS with the accident location goes to your family and an ambulance service number. Holding the button for 1 second cancels it.

## Status

| Part | State |
|---|---|
| Detection and alert logic | Unit tested on a computer |
| Ride simulator | Runs on synthetic traces |
| ESP32 firmware | Not yet run on hardware |
| Airbag collar | Concept only |

## Quick start

On a computer (needs `g++`, `make`, `python3`):

```sh
make test   # unit tests
make sim    # replay example rides
```

On an ESP32 (needs [PlatformIO](https://platformio.org/)):

```sh
cp include/secrets.example.h include/secrets.h   # add your contacts
pio run -t upload
pio device monitor
```

## Layout

```
lib/core/   detection and alert logic (no hardware dependencies)
src/        ESP32 firmware
include/    pins, timing, contact template
sim/        trace generator and replay tool
test/       unit tests
docs/       wiring, design notes, testing plan, project deck
```

## Documentation

- [Hardware and wiring](docs/hardware.md)
- [Design and limitations](docs/design.md)
- [Testing plan](docs/testing.md)
- [Project deck](docs/SafeRide_360_deck.pdf)

## License

[MIT](LICENSE)
