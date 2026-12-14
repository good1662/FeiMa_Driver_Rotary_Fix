# FeiMa Driver Rotary Fix

[한국어](README.md) · **English**

A Windows patch for rotary knob configuration in FeiMa Driver.

| Model | USB ID | Fix |
| --- | --- | --- |
| **F_K6** · 6 keys, 1 knob | `VID_6D80&PID_DC81` | Fixes missing or incorrectly saved knob press, clockwise, and counterclockwise assignments. |
| **F_K16HUB** | `VID_6D83&PID_DC85` | Renames the second knob's rotation labels to `CW2` and `CCW2`. Does not change how assignments are saved. |

## Apply the fix

1. Get **FeiMa Driver for Windows** from your seller. Close it if it is running.
2. Extract the [latest patch ZIP](https://github.com/good1662/FeiMa_Driver_Rotary_Fix/releases/latest) and run `Start-Fix.cmd`.
3. Choose your model and the FeiMa Driver folder containing `device`, then apply the fix. It updates one JSON file and saves a `.rotary-fix.bak` backup next to it.

### Check your keypad

The USB ID is how Windows identifies the device. Plug in the keypad and open **Device Manager → keypad Properties → Details → Hardware Ids**. If you see a line such as `HID\VID_6D80&PID_DC81&MI_00`, compare the `VID_6D80&PID_DC81` portion with the table. Do not apply the patch unless both numbers match, even if the keypad looks identical.

[Temu](https://www.temu.com/macro-programmable-keyboard-one-handed-programmable-mechanical-keyboard-rgb-hot-swicking-6-key-1-knob-backlit-keyboard-suitable-for-work-and-gaming-g-601101893900305.html) and [CSX Keys](https://csxkeys.com/products/hcy-k006-r6) list similar six-key products; these listings are not verified for compatibility.

To undo the fix, close the driver and restore the backup under the original JSON filename. Both fixes were checked against configuration files; this release was not retested on physical hardware.

## License

The independent patch and documentation in this repository are [MIT licensed](LICENSE). The manufacturer's driver and firmware are not included or covered by the MIT license. Obtain the original driver from your seller. [SDCX WEB HUB](https://www.sdcx-tech.com/) is a separate web configurator and is not a target of this patch.

If a rights issue is confirmed, the affected material will be removed. Please report it in [Issues](https://github.com/good1662/FeiMa_Driver_Rotary_Fix/issues).
