# How to Set Up from Source (`.txt` Files)

Follow these steps to convert the `.txt` source files into runnable Windows scripts inside a single folder:

### 1. Create `kill_zip_popup.ps1`
1. Create a new folder named **`KillUSBPopup`** on your PC.
2. Open **`kill_zip_popup.txt`** in **Notepad**.
3. Click **File** > **Save As** (or press **`Ctrl + Shift + S`**).
4. Change the **Save as type** dropdown at the bottom from `Text Documents (*.txt)` to **`All Files (*.*)`**.
5. Name the file **`kill_zip_popup.ps1`**.
6. Navigate into your **`KillUSBPopup`** folder and click **Save**.

---

### 2. Create `Start_Zip_Guard.bat`
1. Open **`Start_Zip_Guard.txt`** in **Notepad**.
2. Click **File** > **Save As**.
3. Change the **Save as type** dropdown to **`All Files (*.*)`**.
4. Name the file **`Start_Zip_Guard.bat`**.
5. Save it inside the same **`KillUSBPopup`** folder.

---

### 3. Create `Stop_KillUSBPopup.bat`
1. Open **`Stop_KillUSBPopup.txt`** in **Notepad**.
2. Click **File** > **Save As**.
3. Change the **Save as type** dropdown to **`All Files (*.*)`**.
4. Name the file **`Stop_KillUSBPopup.bat`**.
5. Save it inside the same **`KillUSBPopup`** folder.

---

### Running Your Scripts
Once all three files are saved inside the **`KillUSBPopup`** folder, double-click **`Start_Zip_Guard.bat`** to start watching for pop-ups, and double-click **`Stop_KillUSBPopup.bat`** whenever you want to stop it.
