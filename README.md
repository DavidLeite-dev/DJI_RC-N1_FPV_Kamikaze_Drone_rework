# DJI RC-N1 -> FPV Kamikaze Drone Rework

Free community rework to use DJI RC-N1 as a controller for FPV Kamikaze Drone on Windows.

This project is a rework based on the original DJI RC-N1 simulator bridge code.

## Credits

- Original project and reverse-engineering base: ivanyakymenko (DJI RC-N1 simulator bridge)
- This rework: gameplay-focused mapping and setup flow for FPV Kamikaze Drone

If you reuse or redistribute this project, keep the original credit.

## What This Rework Changes

- Keeps the original RC serial decoding approach
- Uses Xbox/XInput output path by default (best working path for FPV Kamikaze Drone)
- Includes one-click launcher (`start.bat`)
- Includes a mapping profile tuned for:
  - Left vertical: forward/back
  - Left horizontal: strafe right/left
  - Right vertical: altitude
  - Right horizontal: yaw (spin left/right)
- Uses the RC native camera wheel for zoom-related trigger input

## Requirements

- Windows 10/11
- DJI RC-N1 remote controller
- USB-C data cable
- Python 3.9+ (3.10/3.11/3.12 also fine)
- DJI Assistant 2 (Consumer Drones Series)

Links:

- Python: https://www.python.org/downloads/
- DJI Assistant 2 (Consumer Drones Series): https://www.dji.com/downloads/softwares/dji-assistant-2-consumer-drones-series

## Fresh Setup (From Zero)

1. Install Python from the official site.
2. Install DJI Assistant 2 (Consumer Drones Series), then close it.
3. Open terminal in this folder.
4. Install dependencies:
   - `py -m pip install -r requirements.txt`
5. Power on RC-N1.
6. Connect RC-N1 to PC using the **bottom USB-C port**.
7. Run:
   - `start.bat`

## Manual Run Commands

Default (recommended):

- `py main.py --profile kamikaze --output xinput`

If you want to force a specific COM port:

- `py main.py --profile kamikaze --output xinput --port COM7`

To list serial ports:

- `py main.py --list-ports`

## In-Game Setup (FPV Kamikaze Drone)

1. Open game controls menu.
2. Enable standard gamepad mode first.
3. Bind controls as:
   - Throttle -> right vertical axis
   - Yaw -> right horizontal axis
   - Pitch -> left vertical axis
   - Roll -> left horizontal axis
4. Bind zoom using controller triggers if needed (mapped from RC camera wheel).
5. Apply settings and test in free flight.

## Troubleshooting

### Controller not detected

- Make sure RC is powered on.
- Use bottom USB-C port on RC-N1.
- Use a USB-C data cable (not charge-only).
- Replug USB and relaunch app.

### Wrong COM port opens

- Run `py main.py --list-ports`
- Use the port labeled similar to `For Protocol`.
- Avoid debug port entries.

### Game opens but no control input

- Relaunch emulator first, then launch game.
- Rebind all axes from scratch in game settings.
- Try toggling standard gamepad setting in game and retest.

### Python command not found

- Install Python and enable PATH option during installation.
- Or use `py` launcher instead of `python`.

## Notes

- This is an unofficial community tool.
- Not affiliated with DJI or FPV Kamikaze Drone developers.
- Use at your own risk.
