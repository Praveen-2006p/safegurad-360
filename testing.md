# Testing plan

1. Run `make test sim`.
2. On the bench, open the serial monitor and confirm sensor, modem and GPS work. Use your own phone as the only contact.
3. Fasten the strap switch and move the board gently. Nothing should trigger.
4. Drop the bare electronics onto a thick cushion, tumbling. Check the LED, buzzer, cancel button and SMS.
5. Log real riding data (never stage a crash) and replay it with `build/replay file.csv` to tune for false triggers.

CSV columns: `t_ms,ax,ay,az,gx,gy,gz` (g and degrees per second). The firmware does not log data yet.

Never test by falling or riding dangerously while wearing it. A real airbag needs a qualified manufacturer and laboratory testing.
