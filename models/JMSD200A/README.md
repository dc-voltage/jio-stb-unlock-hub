# 🚀 JioFiber 4K STB (JMSD200A) TeleOS: Complete Reverse-Engineering, Hidden Features & Unlocking Bible

[![Hardware: Flextronics JMSD200A](https://img.shields.io/badge/Hardware-JMSD200A%20(Amlogic%20ARMv8)-0052CC.svg?style=for-the-badge)](#1-hardware-architecture--storage-matrix)
[![OS: Android TV 11](https://img.shields.io/badge/OS-Android%20TV%2011%20(TeleOS)-3DDC84.svg?style=for-the-badge&logo=android)](#teleos-architecture)
[![Audio: Dolby Atmos / DTS-HD Master](https://img.shields.io/badge/Audio-Dolby%20Atmos%20%7C%20DTS--HD%20Bitstream-FFD700.svg?style=for-the-badge)](#5-audiophile-grade-master-audio-suite-marantz-sr7009--high-end-avr)
[![Linux: Debian 13 Trixie](https://img.shields.io/badge/Subsystem-Debian%2013%20PwnBox-A80030.svg?style=for-the-badge&logo=debian)](#8-headless-linux-pwnbox-subsystem-debian-13-trixie)
[![Author: DC VOLTAGE](https://img.shields.io/badge/Reverse--Engineered%20By-DC%20VOLTAGE-7928CA.svg?style=for-the-badge)](#credits--disclaimer)
[![GitHub Stars](https://img.shields.io/github/stars/dc-voltage/JMSD200A-hide-powerfull-fichers?style=for-the-badge&logo=github&color=gold)](https://github.com/dc-voltage/JMSD200A-hide-powerfull-fichers/stargazers)
[![GitHub Forks](https://img.shields.io/github/forks/dc-voltage/JMSD200A-hide-powerfull-fichers?style=for-the-badge&logo=github&color=blue)](https://github.com/dc-voltage/JMSD200A-hide-powerfull-fichers/network/members)

> **Lead Reverse-Engineer & Author:** **[DC VOLTAGE](https://github.com/dc-voltage)** (`dcvoltagepta@gmail.com`)  
> **Target Device:** JioFiber 4K Set-Top Box (**Model JMSD200A** / Flextronics India / Droidlogic Ohm Board)  
> **Firmware:** Android TV 11 (TeleOS `JioSTB-JMSD200A-24.2.15`, SDK 30, Linux Kernel 4.9.269)

> [!TIP]
> **New to ADB or scripts?** Start with [**Lesson 1: The Basics**](../../guides/01-beginner-basics.md) and [**Lesson 2: How to Run Commands**](../../guides/02-how-to-run-scripts.md) first — or run [`unlock_jmsd200a.sh`](unlock_jmsd200a.sh) directly once ADB is connected!

---

## 📖 Executive Summary

The **JioFiber 4K STB (Model JMSD200A)** is widely distributed across India as a carrier-locked streaming client. Behind Jio's heavily restricted custom interface (`JioLauncher` / `JioSettings`) lies a **high-spec Amlogic Quad-Core ARMv8 multimedia powerhouse with an immense 32GB eMMC storage array (over 21GB completely free on `/data`)**, hardware **Dolby Multistream MS12 V2** DSP, 10-bit Deep Color HDMI engine, and a complete suite of hidden system daemons.

This repository serves as the definitive reference guide documenting every hidden subsystem, proprietary daemon, audio/video pipeline tweak, and security neutralization required to transform this device into a high-performance **Unlocked Android TV 11 console, Audiophile Bitstream Audio Transport, and Headless Linux Server**.

---

## 📑 Table of Contents
1. [Hardware Architecture & Storage Matrix](#1-hardware-architecture--storage-matrix)
2. [Forensic Inventory: Every Hidden Feature & Daemon Found in TeleOS](#2-forensic-inventory-every-hidden-feature--daemon-found-in-teleos)
3. [Neutralizing the TR-069 20-Minute Auto-Shutdown Watchdog](#3-neutralizing-the-tr-069-20-minute-auto-shutdown-watchdog)
4. [Unhiding Pure Google Android TV Stock Settings](#4-unhiding-pure-google-android-tv-stock-settings)
5. [Audiophile-Grade Master Audio Suite (Marantz SR7009 / High-End AVR)](#5-audiophile-grade-master-audio-suite-marantz-sr7009--high-end-avr)
6. [Amlogic Hardware Picture Quality (PQ) Engine & Deep Color](#6-amlogic-hardware-picture-quality-pq-engine--deep-color)
7. [Hidden Surveillance Engine (Ivideon CCTV & NVR Integration)](#7-hidden-surveillance-engine-ivideon-cctv--nvr-integration)
8. [Headless Linux PwnBox Subsystem (Debian 13 Trixie)](#8-headless-linux-pwnbox-subsystem-debian-13-trixie)
9. [Developer Options 2x Speed Optimization](#9-developer-options-2x-speed-optimization)
10. [The Master All-In-One ADB Automation Script](#10-the-master-all-in-one-adb-automation-script)
11. [Credits & Disclaimer](#11-credits--disclaimer)

---

## 1. Hardware Architecture & Storage Matrix

Unlike budget streaming sticks (Fire TV Lite, Mi Box) that feature only 8GB flash and 1GB RAM, the **JMSD200A** boasts enterprise-grade set-top box hardware manufactured by Flextronics:

| Hardware Component | Forensic Specification | Hardware Capabilities & Unlock Notes |
| :--- | :--- | :--- |
| **SoC** | Amlogic Quad-Core ARMv8 (Cortex-A55 @ 1.9 GHz) | Hardware AES/SHA/CRC32 crypto acceleration, 64-bit kernel (`4.9.269`) |
| **Userland ABI** | Pure 32-bit (`armeabi-v7a`) | Android userland is strictly 32-bit; `/system/lib64` is omitted |
| **RAM** | 2.0 GB DDR4 Physical + 1.0 GB ZRAM Swap | Total 3.0 GB virtual memory; handles multitasking with ease |
| **Storage (eMMC)** | **32 GB High-Speed eMMC 5.1** | **21+ GB unallocated free space** on `/data` user partition |
| **DRM Security** | Google Widevine L1 + HDCP 2.2 | Factory Widevine L1 preserved; native 4K HDR playback intact |
| **Audio DSP** | Amlogic MS12 V2 Hardware Engine | Multi-stream Dolby Atmos, TrueHD, DTS-HD MA Bitstream Passthrough |
| **Video Engine** | Amlogic 9th Gen Advanced Video Engine | 4K 60fps AV1, VP9 Profile-2, H.265/HEVC 10-bit, ALLM |
| **Networking** | 100 Mbps Fast Ethernet (Full Duplex) | Dedicated RJ45 port; ideal for low-latency server & CCTV traffic |
| **Wireless** | Dual-Band Wi-Fi (2.4/5GHz 802.11ac) + BT 5.0 BLE | Bluetooth Low Energy voice remote + wireless gamepads |
| **Peripherals** | USB 2.0/3.0, Optical S/PDIF, HDMI 2.0b | Dedicated Optical S/PDIF audio port + HDMI-CEC |

```mermaid
graph TD
    A[JMSD200A Motherboard] --> B[Amlogic ARMv8 Quad-Core]
    B --> C[32GB eMMC Flash]
    B --> D[Dolby MS12 V2 DSP]
    B --> E[Widevine L1 4K Video Pipe]
    B --> F[Network Interfaces]
    C --> G[/data User Partition: 21GB Free Linux Subsystem]
    D --> H[HDMI RAW Bitstream Passthrough: Atmos / DTS-HD]
    D --> I[Optical S/PDIF Output]
    E --> J[4K 60fps HDR10 / 10-Bit Deep Color / ALLM]
    F --> K[100Mbps Ethernet + 5GHz Wi-Fi + BT 5.0]
```

---

## 2. Forensic Inventory: Every Hidden Feature & Daemon Found in TeleOS

Through comprehensive system dumps and manifest reverse-engineering, we identified every hidden package, service, and daemon bundled in the TeleOS firmware:

| Subsystem / Package Name | Binary / APK Path | Classification | Hidden Capability & Purpose |
| :--- | :--- | :--- | :--- |
| **Stock Android TV Settings** (`com.android.tv.settings`) | `/system_ext/priv-app/DroidTvSettings/` | Hidden OS Core | Google native Leanback TV Settings menu; suppressed by Jio |
| **Ivideon CCTV Video Server** (`com.jio.jiosmartsecurityserver`) | `/system/priv-app/JioSurveillance/` | Hidden Daemon | Embedded Ivideon Server v4.4.1.681; cloud NVR & local RTSP bridge |
| **Native Root Daemon** (`jioservicenative`) | `/system/bin/jioservicenative` | Privilege Bridge | Persistent root daemon (UID 0) listening on ports `2870` & `2874` |
| **TeamViewer QuickSupport Addon** (`com.teamviewer.quicksupport.addon.jio`) | `/system/priv-app/TeamViewerAddon/` | Remote Access | Built-in TeamViewer remote administration hook for screen control |
| **Touch Emulation Client** (`com.omni.touchclient`) | `/system/priv-app/TouchClient/` | Input Bridge | Virtual touch & pointer emulation service for network input |
| **Mobile Remote Receiver** (`com.rjl.mobileremote.receiver`) | `/system/priv-app/JioMrServer/` | Network Remote | Local LAN remote control socket server for smartphone control apps |
| **Jio Control Centre** (`com.jio.controlcentre`) | `/system/priv-app/ControlCenter/` | Hidden UI | Quick Settings tile drawer and user profile switching manager |
| **Jio Gamepad Utility** (`com.aksys.jiogamepad`) | `/system/priv-app/GamePadUtility/` | Gaming HID | Low-latency wireless Bluetooth HID gamepad calibration & button mapping |
| **Live TV / DVB Tuner Settings** (`com.droidlogic.droidlivetvsettings`) | `/product/priv-app/DroidLiveTvSettings/` | Hardware Tuner | Channel scanner, DVB-C cable frequency tuner & transponder setup |
| **DIAL / Miracast Screen Mirroring** (`com.jio.dialserver` / `JioCast`) | `/system/priv-app/JioCast/` | Casting | Second-screen DIAL casting receiver (compatible with YouTube/Netflix) |
| **Consumer IR Blaster/Receiver** (`consumer_ir`) | `/system/lib/hw/consumerir.amlogic.so` | Hardware Driver | Hardware infrared receiver & transmitter driver for universal learning |
| **Dynamic System Updates** (`DynamicSystemInstallationService`) | `/system/priv-app/DynamicSystemInstallationService/` | Treble Core | Android Treble DSU framework capable of booting Generic System Images (GSI) |
| **Netflix ESN Token Vault** (`com.netflix.partnertoken` / `PADI`) | `/system/priv-app/PADI/` | DRM Security | Hardware-bound Netflix Electronic Serial Number (ESN) token provider |
| **TR-069 Auto-Shutdown Client** (`com.jio.tr069client`) | `/system/priv-app/TR069/` | Surveillance Watchdog | Telemetry and auto-shutdown watchdog that kills session every 20 minutes |

---

## 3. Neutralizing the TR-069 20-Minute Auto-Shutdown Watchdog

When the STB is disconnected from an active Jio broadband subscription, background TR-069 ACS polling fails, causing `com.jio.tr069client` and `com.jiostb.inactivitytimer` to forcibly sleep or turn off the STB after 20 minutes.

### Permanent Neutralization:
```bash
# Uninstall the auto-shutdown watchdog and telemetry pollers for User 0
adb shell pm uninstall --user 0 com.jio.tr069client
adb shell pm uninstall --user 0 com.jiostb.inactivitytimer
adb shell pm uninstall --user 0 com.jio.backgroundscheduler
adb shell pm uninstall --user 0 com.jio.stbadservice
adb shell pm uninstall --user 0 com.jio.systemstats
adb shell pm uninstall --user 0 com.jio.stb.bot
```

---

## 4. Unhiding Pure Google Android TV Stock Settings

Jio intercepts the settings intent and redirects users to their simplified, locked `JioSettings` app (`com.rjil.jiostbsetting`). Google's native Leanback TV Settings APK is pre-installed in the ROM:

```bash
# Launch Google Native Leanback TV Settings
adb shell am start -n com.android.tv.settings/.MainSettings
```

### Unlocked Capabilities:
* **Google Account Sync:** Sign in with Google accounts for YouTube, Play Store, and cloud sync.
* **App Management & Permissions:** Grant special permissions (Display over other apps, Install unknown sources, Modify system settings).
* **Bluetooth Remotes & Peripherals:** Pair third-party Bluetooth gamepads (Xbox, DualShock), mice, keyboards, and Bluetooth headphones without Jio restrictions.
* **Storage Formatting:** Format external USB drives as extended internal storage.

---

## 5. Audiophile-Grade Master Audio Suite (Marantz SR7009 / High-End AVR)

### The Audio Problem on Default TeleOS:
1. **Stereo Downmixing:** TeleOS sets `encoded_surround_output = 0` (Auto) and `nrdp_external_surround_sound_enabled = 0`, squashing multi-channel 5.1/7.1 audio into flat 2.0 PCM stereo.
2. **Dynamic Range Squashing:** TeleOS locks `drc_mode = 2` (RF Compression mode), severely compressing high dynamic range to protect cheap 5W TV speakers.
3. **Artificial Volume Attenuation:** Software limits digital output levels over HDMI.

### The Solution for Reference-Grade AVRs (Marantz SR7009, Denon, Yamaha):
We reconfigure Amlogic's hardware **Dolby MS12 V2** DSP for pure RAW Bitstream Passthrough:

```bash
# 1. Activate Manual Encoded Surround Mode
adb shell settings put global encoded_surround_output 3

# 2. Unlock Every Master Audio Codec ID
# 5: AC3 (Dolby Digital 5.1)
# 6: E_AC3 (Dolby Digital Plus 7.1)
# 7: DTS (DTS Digital Surround 5.1)
# 8: DTS_HD (DTS-HD Master Audio Lossless)
# 14: DOLBY_TRUEHD (Dolby TrueHD Lossless)
# 18: E_AC3_JOC (Dolby Atmos with Joint Object Coding)
# 19: DOLBY_MAT (Dolby Atmos over PCM)
adb shell settings put global encoded_surround_output_enabled_formats "5,6,7,8,14,18,19"

# 3. Enable Pure Bitstream Passthrough to HDMI / Optical SPDIF
adb shell settings put global digital_audio_format 3

# 4. Set Studio Reference Dynamic Range (Line Mode - 100% Uncompressed)
adb shell settings put global drc_mode 0

# 5. Enable External Surround for OTT Apps (Netflix, Prime Video, SmartTube)
adb shell settings put global nrdp_external_surround_sound_enabled 1
adb shell settings put global force_ddp_enable 1

# 6. Bypass Safe Volume Limiter (Prevents signal attenuation to AVR DACs)
adb shell settings put global audio_safe_volume_state 2

# 7. Enable HDMI-CEC System Audio Control (AVR Master Volume Sync)
adb shell settings put global hdmi_control_enabled 1
```

> [!IMPORTANT]
> With these settings applied, connecting `STB HDMI OUT` ➡️ `Marantz SR7009 HDMI IN` will immediately illuminate the blue **`DOLBY ATMOS`** or **`DOLBY D+`** indicator on the front display!

---

## 6. Amlogic Hardware Picture Quality (PQ) Engine & Deep Color

TeleOS hides the hardware display calibration menus that tune the Amlogic video output stage:

```bash
# Launch Amlogic Hardware Display & Sound Engine
adb shell am start -n com.android.tv.settings/.device.displaysound.DisplaySoundActivity
```

### Unlocked Video Enhancements:
* **10-bit Deep Color (YUV 4:4:4 / RGB Full 0-255):** Hardware pushes 1.07 billion colors to eliminate banding across sunsets and skies.
* **Auto Low Latency Mode (ALLM):** Automatically disables TV post-processing lag when playing games or using remote desktop.
* **Dynamic / Adaptive HDR:** Replaces Jio's fake "Always HDR" (which washes out normal SDR YouTube videos) with content-adaptive HDR10/HLG switching.

---

## 7. Hidden Surveillance Engine (Ivideon CCTV & NVR Integration)

Forensic decompilation of `/system/priv-app/JioSurveillance/JioSurveillance.apk` revealed that Jio bundled the full **Ivideon Video Server engine (v4.4.1.681)** with background services:
* `com.ivideon.ivideonserver.VideoServerService`
* `com.ivideon.ivideonserver.RemoteControlService`
* `com.ivideon.ivideonserver.RespawnService`

### Connecting Third-Party NVRs (Prama India, Hikvision, CP Plus, Dahua):
While Jio's Ivideon APK is cloud-restricted, the STB's hardware decoding allows direct connection to any local NVR (such as **Prama India** / `pramaindia.in`) without cloud subscriptions using **Onvifer**, **TinyCam Monitor**, or **VLC for Android**:

#### Prama / Hikvision RTSP Stream URLs:
* **Channel 1 (Main Stream - 4K/1080p HD):**  
  `rtsp://admin:PASSWORD@<NVR_IP>:554/Streaming/Channels/101`
* **Channel 1 (Sub Stream - Smooth Grid View):**  
  `rtsp://admin:PASSWORD@<NVR_IP>:554/Streaming/Channels/102`
* **Channel 2:** `.../Streaming/Channels/201` (Main) | `.../Streaming/Channels/202` (Sub)
* **Channel 3:** `.../Streaming/Channels/301` (Main) | `.../Streaming/Channels/302` (Sub)
* **Channel 4:** `.../Streaming/Channels/401` (Main) | `.../Streaming/Channels/402` (Sub)

---

## 8. Headless Linux PwnBox Subsystem (Debian 13 Trixie)

The JMSD200A provides **21+ GB of unpartitioned free storage** on `/data`. By deploying Termux with `proot-distro`, the STB operates simultaneously as a 4K media player and a 24x7 headless Linux workstation.

### SSH Access:
```bash
# Connect to STB Linux subsystem from any terminal on LAN
ssh -p 8022 dc@192.168.100.29

# Launch Debian 13 Trixie environment
proot-distro login debian
```

### Pre-installed Engineering Stack:
* **Compilers:** GCC 14, G++ 14, `build-essential`, `make`, `cmake`
* **Runtimes:** Python 3.13.5 with pip, Git 2.47
* **Auditing Tools:** Nmap 7.95, curl, htop, tmux, net-tools
* **Persistence:** `Termux:Boot` daemon launches `sshd` on system boot with battery whitelist active.

---

## 9. Developer Options 2x Speed Optimization

To completely eliminate UI animation delay and prevent sleep disconnects:

```bash
# 1. Enable Developer Settings globally
adb shell settings put global development_settings_enabled 1

# 2. Cut animation scales in half (Instant UI reaction speed)
adb shell settings put global window_animation_scale 0.5
adb shell settings put global transition_animation_scale 0.5
adb shell settings put global animator_duration_scale 0.5

# 3. Always Awake on AC Power (Zero network dropouts)
adb shell settings put global stay_on_while_plugged_in 3
```

---

## 10. The Master All-In-One ADB Automation Script

Copy and run this unified block to execute the complete unlock, de-bloat, audio bitstream activation, and speed optimization on any JMSD200A in under 10 seconds:

```bash
#!/usr/bin/env bash
# ==============================================================================
# JIO STB (JMSD200A) MASTER UNLOCK & OPTIMIZATION SCRIPT
# Researched & Engineered by DC VOLTAGE (@dc-voltage)
# ==============================================================================

echo "[*] Connecting and verifying ADB connection..."
adb devices

echo "[1/4] Neutralizing TR-069 Auto-Shutdown Watchdogs & Bloatware..."
adb shell pm uninstall --user 0 com.jio.tr069client
adb shell pm uninstall --user 0 com.jiostb.inactivitytimer
adb shell pm uninstall --user 0 com.jio.backgroundscheduler
adb shell pm uninstall --user 0 com.jio.stbadservice
adb shell pm uninstall --user 0 com.jio.systemstats
adb shell pm uninstall --user 0 com.jio.stb.bot

echo "[2/4] Activating Developer Options & 2x Speed Optimization..."
adb shell settings put global development_settings_enabled 1
adb shell settings put global window_animation_scale 0.5
adb shell settings put global transition_animation_scale 0.5
adb shell settings put global animator_duration_scale 0.5
adb shell settings put global stay_on_while_plugged_in 3

echo "[3/4] Configuring Reference-Grade Dolby Atmos & DTS Master Audio Bitstream..."
adb shell settings put global encoded_surround_output 3
adb shell settings put global encoded_surround_output_enabled_formats "5,6,7,8,14,18,19"
adb shell settings put global digital_audio_format 3
adb shell settings put global drc_mode 0
adb shell settings put global nrdp_external_surround_sound_enabled 1
adb shell settings put global force_ddp_enable 1
adb shell settings put global audio_safe_volume_state 2
adb shell settings put global hdmi_control_enabled 1

echo "[4/4] Launching Stock Android TV Settings..."
adb shell am start -n com.android.tv.settings/.MainSettings

echo "[✓] COMPLETE! Your JMSD200A is fully unlocked, optimized, and audiophile-ready."
```

---


---

## 🔍 Frequently Asked Questions & Troubleshooting (SEO Index)

### Q1: How do I stop my Jio STB from turning off automatically every 20 minutes?
> **Answer:** Run `adb shell pm uninstall --user 0 com.jio.tr069client` and `adb shell pm uninstall --user 0 com.jiostb.inactivitytimer`. This permanently neutralizes the TR-069 background watchdog that forces the STB into standby when an active Jio subscription is missing.

### Q2: Why does my Marantz / Denon AVR show only 'Stereo' when connected to Jio STB?
> **Answer:** By default, Jio TeleOS locks digital audio output to downmixed 2-channel PCM and applies heavy RF dynamic range compression (`drc_mode=2`). Executing the audio commands in [Section 5](#5-audiophile-grade-master-audio-suite-marantz-sr7009--high-end-avr) unlocks hardware bitstream passthrough for Dolby Atmos (E-AC-3 JOC), TrueHD, and DTS-HD Master Audio.

### Q3: How do I speed up the laggy Jio STB user interface?
> **Answer:** Enable Developer Options and reduce window animation scales to 0.5x:
> - `adb shell settings put global window_animation_scale 0.5`
> - `adb shell settings put global transition_animation_scale 0.5`
> - `adb shell settings put global animator_duration_scale 0.5`
> This makes the UI respond twice as fast to remote clicks.

### Q4: Can I use this Jio STB as an always-on 24x7 Linux home server?
> **Answer:** Yes! The JMSD200A features an enormous 32GB eMMC storage array with **over 21 GB of free space** on `/data`. By following [Section 8](#8-headless-linux-pwnbox-subsystem-debian-13-trixie), you can run a full Debian 13 (Trixie) Linux subsystem with OpenSSH, Python 3.13, and GCC 14 without affecting 4K TV playback.

### Q5: Can I view my Prama / Hikvision / CP Plus NVR CCTV cameras on this STB?
> **Answer:** Yes. Sideload **Onvifer**, **TinyCam Monitor**, or **VLC for Android**. Connect via standard RTSP (`rtsp://admin:pass@NVR-IP:554/Streaming/Channels/101`) to view a full multi-camera split-screen grid directly on your TV.

---

## 🏷️ Search Keywords & Indexing Tags
`jio-stb-unlock` • `jmsd200a` • `jmsc200a` • `teleos-android-11` • `jio-stb-auto-turn-off-fix` • `tr069-bypass` • `dolby-atmos-passthrough` • `marantz-sr7009-stb` • `amlogic-pq-engine` • `android-tv-debloat` • `debian-on-stb` • `cctv-nvr-android-tv` • `prama-nvr-rtsp` • `projectivy-launcher-jio` • `amlogic-s905-hacking`

---

## 11. Credits & Disclaimer

* **Lead Reverse-Engineer & Author:** **[DC VOLTAGE](https://github.com/dc-voltage)**
* **Contact:** `dcvoltagepta@gmail.com`
* **Branding:** DC VOLTAGE Hardware Hacking & Custom Kernel Labs
* **Disclaimer:** This research is published strictly for technical education, home lab optimization, and digital interoperability. All trade names and model identifiers belong to their respective holders. Factory Widevine L1 4K DRM keys are strictly preserved throughout this setup.

---
⭐ **Found this guide helpful? Star this repository on GitHub!**
