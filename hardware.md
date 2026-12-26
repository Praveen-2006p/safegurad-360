# Hardware and wiring

| Part | Purpose |
|---|---|
| ESP32 DevKit | Controller |
| MPU6050 module | Accelerometer and gyroscope |
| NEO-6M GPS module | Location |
| SIM800L or A7670 module, with SIM | SMS |
| Push button | Cancel / re-arm |
| Chin-strap switch | Arms detection only when worn |
| Buzzer module (3.3 V input) | Warning and locating sound |
| LED with 330 ohm resistor | Stands in for the airbag trigger |

| Signal | ESP32 pin |
|---|---|
| MPU6050 SDA / SCL | 21 / 22 |
| GPS TX / RX | 16 / 17 |
| Modem TXD / RXD | 26 / 27 |
| Cancel button (to GND) | 32 |
| Strap switch (to GND) | 33 |
| Buzzer input | 25 |
| Test LED | 4 |

Connect all grounds together.

## Power and network notes

- A SIM800L needs about 3.4 to 4.4 V and can draw around 2 A in bursts. Do not power it from the ESP32's 3.3 V pin. Check the voltage limits of your breakout board.
- SIM800L is 2G only. It will not work on a 4G-only network such as Jio. Use a 4G module (for example A7670) or a SIM with 2G coverage in your area.
- Lithium cells in a helmet need a protection circuit and must be kept away from where an impact would crush them.
- Do not drill or cut a helmet shell to mount parts. It weakens the helmet.
