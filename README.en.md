# FeiMa Driver Rotary Fix

[한국어](README.md) · **English** · [Download patch](https://github.com/good1662/FeiMa_Driver_Rotary_Fix/releases/latest)

| Model | Windows hardware ID | Fix |
| --- | --- | --- |
| **F_K6** (6 keys, 1 knob) | `VID_6D80&PID_DC81` | Fixes incorrectly saved knob press and rotation assignments |
| **F_K16HUB** | `VID_6D83&PID_DC85` | Changes only the second knob's rotation labels to `CW2` and `CCW2` |

**Check your keypad:** Device Manager → keypad Properties → Details → Hardware Ids. Compare the `VID_…&PID_…` portion with the table. Both values must match.

## Apply

1. Get FeiMa Driver for Windows from your seller. Close it if it is running.
2. Extract the patch ZIP and run `Start-Fix.cmd`.
3. Choose the model and the driver folder containing `device`, then apply.

To undo the fix, close FeiMa Driver and restore the `.rotary-fix.bak` backup under the original JSON filename. Both fixes were checked against configuration files, but not retested on hardware.

Similar products: [Temu](https://www.temu.com/macro-programmable-keyboard-one-handed-programmable-mechanical-keyboard-rgb-hot-swicking-6-key-1-knob-backlit-keyboard-suitable-for-work-and-gaming-g-601101893900305.html) · [CSX Keys](https://csxkeys.com/products/hcy-k006-r6) (compatibility unverified).

The patch and docs are [MIT licensed](LICENSE). Vendor drivers and firmware are not included. Report rights concerns in [Issues](https://github.com/good1662/FeiMa_Driver_Rotary_Fix/issues). Confirmed issues will result in removal of the affected material.
