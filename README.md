# MUT-III SE Mini VCI Fix

Install-time patch that lets **M.U.T.-III SE** talk to a generic **Mini VCI (J2534)** cable on Windows.

M.U.T.-III SE ignores registered J2534 drivers and only loads its own `MutVciPassThru.dll`. This fix adds a J2534 shim, the missing runtimes, and a launcher that swaps the shim in after MUT's startup file check, so the stock red `M.U.T.-3_SE` icon works with a Mini VCI cable.

> Tested on a 2009 Lancer (CY4A, 4B11, CVT) with MUT-III SE on Windows 7 SP1 x86.

## What it does

`FIX.BAT` runs as the last step of the MUT-III SE setup and:

1. Installs .NET Framework 4.8 (adds the two Microsoft root certificates a fresh Windows 7 lacks; falls back to .NET 4.0 without SP1).
2. Installs the Visual C++ 2015 x86 runtime (needed by the shim).
3. Installs the Mini VCI J2534 driver silently.
4. Backs up `MutVciPassThru.dll` as `.orig` and stores the shim as `.j2534`.
5. Points the red `M.U.T.-3_SE` desktop icon to the launcher and removes the blue non-SE icon.

The launcher (`LAUNCH.PS1`) starts MUT with the original DLL, waits for the main window, swaps in the shim, then restores the original DLL when MUT exits.

## Repository layout

| File | Purpose |
|---|---|
| `build.py` | Rebuilds the install ISO with the fix added (uses `pycdlib`) |
| `MINIVCI/FIX.BAT` | Post-install fix script |
| `MINIVCI/LAUNCH.PS1` | Launcher that swaps the J2534 shim in and out |
| `MINIVCI/MKLNK.VBS` | Creates the desktop shortcut |
| `MINIVCI/ADAPTER.TXT` | Shim adapter setting (`1` = Mini VCI driver) |

## Usage

**WILL NOT RUN ON WINDOWS 11!**

Made for Windows 7 SP1 x86, but also confirmed working on: Windows 7 SP1 x64, Windows 10 22H2 x86, Windows 10 22H2 x64

1. Download Repo as a .ZIP, extract and run MUT3_Install.bat. The fix runs automatically. (If you see "WARNING: The files listed above are missing or have the wrong size." in the Command Line, run again with your Anti-Virus off for a little bit or put the driver in the allowed list)
2. Connect the Mini VCI cable and turn the ignition on.
3. Open the red **M.U.T.-3_SE** icon, wait a 10 seconds after the main menu appears and starts responding, then click **STV**.
4. When asked *"V.C.I.-Lite is not connected. Is V.C.I. used?"*, click the **check mark**. This prompt is normal and means the cable opened.

A log is written to `C:\MUTSW_SE\fix.log`.

## Known limits

- CAN only (ISO 15765). No K-line.
- The shim reports a fixed VCI firmware version (`03.65`) and battery voltage.
- A "Read Error" after STV with no car connected is expected.

## Disclaimer

Not affiliated with or endorsed by Mitsubishi Motors. M.U.T.-III is Mitsubishi software. Driver provided by ETACSDecoder. Use at your own risk; incorrect use of diagnostic tools can damage vehicle modules.
