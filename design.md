# Design and limitations

## Detection rules

| Rule | Condition | Result |
|---|---|---|
| Airborne | under 0.4 g for 80 ms with rotation of 200 deg/s or more | Deploy |
| Violent hit | 6 g or more with 250 deg/s or more within 200 ms | Deploy |
| Hard hit | 4 g or more, then 3 s of stillness | Crash, no deploy |

After a deployment the alert goes ahead once the rider is still, or after 15 seconds. Values are in `lib/core/crash_detector.h`.

## Differences from the project deck

- A 10-second cancel window was added to limit false alarms. The rider needs to do nothing for the alert to be sent.
- A chin-strap switch was added so a dropped helmet does not trigger.
- The ambulance is one of the contact numbers in `secrets.h`. There is no tested link to public emergency services. India's [ERSS-112](https://112.gov.in/about) accepts SMS, but automatic alerts from an untested prototype could send responders to false alarms, so arrange this with the authorities first.
- The deck mentions pedestrians; this prototype covers two-wheeler riders only.

## Known limitations

- An airbag must be full before the head hits something. Many crashes give only tens of milliseconds, and sensors in a helmet may see them too late. Rider airbags often use sensors on the body or motorcycle as well.
- The MPU6050 tops out at 16 g per axis.
- Sending SMS blocks the main loop for several seconds.
- "Accepted" means the modem accepted the SMS, not that anyone received it.
- No GPS fix (indoors, tunnels) means the message has no location, or an older one with its age shown.
- There is no battery monitoring.
