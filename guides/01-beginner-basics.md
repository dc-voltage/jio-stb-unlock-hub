# 📖 Lesson 1: The Basics (No Coding Needed)

If you have never modified an Android TV box before, this page explains everything in plain English so you know **what** you are doing and **why** it is safe.

---

## 1. Plain-English Glossary

| Term | What It Actually Means |
| :--- | :--- |
| **ADB (Android Debug Bridge)** | A built-in Android tool that lets your PC (or phone) send commands to the Set-Top Box over Wi-Fi/LAN — like installing apps or hiding bloatware. |
| **TR-069 / CWMP** | A remote-management system Jio uses to control the box over the internet. Since Jio hides the normal "Developer Options" menu, we can use a local TR-069 server (like GenieACS) to turn ADB on. |
| **Debloating** | Removing unwanted background ads, trackers, and operator locks **for your user profile (`--user 0`)**. It does not delete system firmware, so it is safe and reversible. |
| **Launcher** | Your TV's Home Screen. Replacing the ad-heavy Jio Launcher with **Projectivy Launcher** gives you a clean, fast Android TV home screen. |
| **Widevine L1** | The hardware security certificate that lets Netflix, Prime Video, and Hotstar play in **4K / HD** instead of blurry 480p. Our methods keep Widevine L1 100% intact. |

---

## 2. What You Need Before Starting

1. **Your Jio STB** powered on and connected to your home Wi-Fi or Ethernet router.
2. **A Windows PC, Mac, Linux PC** (or an Android phone with Termux/Bugjaeger) on the **same Wi-Fi/network** as the STB.
3. **Your STB's Model Number** (check the sticker on the bottom of the box: `JMSB200Av2`, `JMSC200A`, or `JMSD200A`).
4. **Your STB's IP Address** (for example, `192.168.1.45`).
   - You can find it in your **Router's connected devices list**, or inside **STB Settings → Network → Wi-Fi/Ethernet status**.

---

## 3. Why We Never Flash Custom ROMs

You might see "custom ROMs" online for Amlogic TV boxes. **Do not flash them on Jio STBs** because:
- The bootloader is cryptographically locked (flashing wrong firmware can **brick** the box).
- Wiping partitions permanently erases your **Widevine L1 DRM keys** (Netflix/Prime drop to 480p forever).
- Your Bluetooth voice remote may stop working.

Instead, every guide in this hub modifies **user-space settings only** — safe, reversible, and keeps 4K HDR + Dolby Audio working.

---

➡️ **Next Step:** [**Lesson 2: How to Run Commands & Scripts**](02-how-to-run-scripts.md)
