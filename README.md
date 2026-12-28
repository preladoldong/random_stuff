Its a random repo with random stuff on it:

KILLUSB:
# KillUSBPopup

Automatically closes Windows' annoying **"Please insert the last disk of the Multi-Volume set"** (`Compressed (zipped) Folders`) error pop-ups the moment they appear—without restarting File Explorer or closing your open folders.

## Download & Install
1. Download **`KillUSBPopup_Setup.exe`** from the **[Releases](../../releases)** page.
2. Run the installer. *(If Windows SmartScreen appears, click **More info** > **Run anyway**.)*

## How to Use
1. Open the **Start Menu** and launch **KillUSBPopup**.
2. Plug in your USB drive *(before or after launching)*—any existing or new ZIP pop-ups will close automatically.
3. When finished, open the **Start Menu** and click **Stop KillUSBPopup**.

## Files Included
- **`kill_zip_popup.ps1`** – Scans for `#32770` `"Compressed (zipped) Folders"` error dialogs via `user32.dll` and closes them.
- **`Start_Zip_Guard.bat`** – Starts the background watcher silently.
- **`Stop_KillUSB.bat`** – Cleanly stops the background watcher.

## License
Free to use without any trial, purchase, or copyright restrictions. Provided as-is without warranty.



thats it for now
