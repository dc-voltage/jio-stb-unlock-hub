# 🛠️ Lesson 4: Troubleshooting & Safe Recovery

Something didn't work as expected? Almost every issue has a simple 1-command fix.

---

## 1. `adb connect` says "Connection Refused" or Times Out
- **Check Network:** Make sure your PC/phone and STB are on the **exact same Wi-Fi/router** (disable VPNs).
- **Check IP Address:** Confirm your STB's current IP address in your router or TV settings.
- **Check ADB Status:** On locked Jio firmware, ADB over port `5555` is disabled by default until enabled via TR-069/GenieACS or Developer Options. Follow your model's ADB unlock section first.

---

## 2. `adb devices` shows `unauthorized`
- Look at your **TV screen** — Android shows a popup: *"Allow USB/Network debugging?"*
- Use your TV remote to check **"Always allow from this computer"** and click **OK**.

---

## 3. Remote "HOME" Button Does Nothing
This happens when Android thinks initial TV setup is incomplete. Run these 3 commands:
```bash
adb shell settings put secure tv_user_setup_complete 1
adb shell settings put secure user_setup_complete 1
adb shell settings put global device_provisioned 1
```

---

## 4. JioTV+ Crashes on Launch
If you removed `com.media.jio.sso.stb` during debloating, JioTV+ will crash because it needs Jio Single Sign-On.
Restore it anytime with:
```bash
adb shell cmd package install-existing com.media.jio.sso.stb
```

---

## 5. STB Turns Off / Sleeps Automatically After 20 Minutes
This is caused by Jio's TR-069 watchdog & inactivity timer when disconnected from Jio broadband. Disable both safely:
```bash
adb shell pm uninstall --user 0 com.jio.tr069client
adb shell pm uninstall --user 0 com.jiostb.inactivitytimer
```

---

## 6. How to Restore ANY Uninstalled App
Because `pm uninstall --user 0` only hides apps for your user profile, you can restore any system app without factory resetting:
```bash
adb shell cmd package install-existing <PACKAGE_NAME>
```
For example, to bring back Jio Settings:
```bash
adb shell cmd package install-existing com.rjil.jiostbsetting
```
