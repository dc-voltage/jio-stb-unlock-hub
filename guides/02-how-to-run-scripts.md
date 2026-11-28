# 💻 Lesson 2: How to Run Commands & Scripts

Every model guide in [`models/`](../models/) gives you copy-paste commands. Here is how to install **ADB** and run them on your device.

---

## Option A: Windows PC (Easiest)

### 1. Install ADB (Platform Tools)
1. Download Google's official **Android SDK Platform Tools** for Windows (a small ZIP file).
2. Extract it to a simple folder like `C:\adb\`.
3. Open **Command Prompt** or **PowerShell** inside `C:\adb\` (click the address bar in File Explorer, type `cmd`, and press **Enter**).

### 2. Connect to Your Jio STB
Replace `<STB_IP>` with your box's IP address (e.g. `192.168.1.45`):
```cmd
adb connect <STB_IP>:5555
```
If it says `connected to <STB_IP>:5555`, you are ready! Verify with:
```cmd
adb devices
```

### 3. Using the 1-Click Windows Unlocker
If you want automated TR-069/GenieACS monitoring + ADB connection, double-click:
- [`tools/windows/Jio_STB_ADB_Unlocker.bat`](../tools/windows/Jio_STB_ADB_Unlocker.bat)

---

## Option B: Linux / macOS

### 1. Install ADB
- **Ubuntu / Debian:** `sudo apt update && sudo apt install -y adb`
- **macOS (Homebrew):** `brew install android-platform-tools`

### 2. Connect & Run Scripts
```bash
adb connect <STB_IP>:5555
adb devices
```
To run a `.sh` script from this repo (for example `scripts/debloat.sh`):
```bash
chmod +x scripts/debloat.sh
./scripts/debloat.sh
```

---

## Option C: Android Phone (No PC Needed)

If you don't have a computer, you can use your Android phone on the same Wi-Fi:
1. Install **Termux** (from F-Droid / GitHub) or **Bugjaeger** (from Play Store).
2. In Termux, install ADB:
   ```bash
   pkg update && pkg install android-tools
   adb connect <STB_IP>:5555
   ```
3. Copy and paste the commands from your model's guide.

---

➡️ **Next Step:** Pick your model in [`models/`](../models/) or check [**Lesson 3: FreeView-IPTV (500+ Live Channels)**](03-free-live-tv-iptv.md).
