# toggle-pbp-dell-monitor

Toggle a Dell monitor between a normal layout and a Picture-by-Picture (PBP) layout from Windows.

This repository contains `toggle_dell_layout.bat`, a small batch script that uses [NirSoft ControlMyMonitor](https://www.nirsoft.net/utils/control_my_monitor.html) to read and set monitor VCP values. Each time the script runs, it checks the current monitor mode and switches to the other layout.

## What It Does

The script targets the primary monitor:

```bat
set "MONITOR=Primary"
```

It reads VCP code `E9` to determine the current mode:

```bat
set "MODE_PBP=36"
set "MODE_NORMAL=0"
```

If `E9` is `36`, the script applies the normal layout. Otherwise, it applies the PBP layout.

## Current Layout Values

The configurable values are defined near the top of the script:

```bat
set "MODE_PBP=36"
set "MODE_NORMAL=0"

set "INPUT_DP=15"
set "INPUT_HDMI=17"
set "INPUT_TBT=25"
```

When switching to **PBP layout**, the script currently:

- Sets VCP code `60` to `INPUT_TBT` (`25`)
- Sets VCP code `E8` to `INPUT_DP` (`15`)
- Sets VCP code `E9` to `MODE_PBP` (`36`)

When switching to **normal layout**, the script currently:

- Sets VCP code `E9` to `MODE_NORMAL` (`0`)
- Sets VCP code `60` to `INPUT_DP` (`15`)

## Requirements

- Windows
- A Dell monitor that supports DDC/CI
- [ControlMyMonitor](https://www.nirsoft.net/utils/control_my_monitor.html) from NirSoft
- DDC/CI enabled in the monitor's on-screen display settings

## Setup

1. Download `ControlMyMonitor.exe` from NirSoft.
2. Place `ControlMyMonitor.exe` in the same folder as `toggle_dell_layout.bat`.
3. Make sure DDC/CI is enabled on the Dell monitor.
4. Run `toggle_dell_layout.bat`.

## Usage

Double-click `toggle_dell_layout.bat`, or run it from Command Prompt:

```bat
toggle_dell_layout.bat
```

Each run switches the monitor to the opposite layout.

## Finding Values for Your Monitor

The VCP values in this script may be different on specific Dell monitor models, firmware versions, or input configurations.

To find the right values for your monitor:

1. Open ControlMyMonitor.
2. Record the current values for relevant VCP codes such as `60`, `E8`, and `E9`.
3. Change the monitor setting manually in the monitor OSD, for example enable PBP or switch inputs.
4. Refresh ControlMyMonitor and compare the before/after VCP values.
5. Update the config values at the top of `toggle_dell_layout.bat` to match your monitor.

This is the safest way to adapt the script because it uses the values reported by your actual monitor rather than assuming every Dell model behaves the same way.

## Customization

If ControlMyMonitor does not identify your Dell monitor as `Primary`, update this line to the exact monitor name shown by ControlMyMonitor:

```bat
set "MONITOR=Primary"
```

If your input or PBP mode values differ, update these lines:

```bat
set "MODE_PBP=36"
set "MODE_NORMAL=0"
set "INPUT_DP=15"
set "INPUT_HDMI=17"
set "INPUT_TBT=25"
```

You can also adjust the commands inside the `SET_PBP` and `SET_NORMAL` sections if your monitor requires additional VCP codes or a different ordering.

## Notes

- Monitor VCP support varies by model and firmware.
- If the script does nothing, confirm that DDC/CI is enabled and that ControlMyMonitor can read values from the target monitor.
- The included values are specific to the monitor setup this script was created for and may need to be changed for other models.