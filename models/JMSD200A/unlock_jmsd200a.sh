#!/usr/bin/env bash
# ==============================================================================
# JIO STB (JMSD200A) MASTER UNLOCK & OPTIMIZATION SCRIPT
# Researched & Engineered by DC VOLTAGE (@dc-voltage)
# ==============================================================================
set -e

echo "[*] Checking ADB connection..."
adb devices

echo "[1/4] Neutralizing TR-069 Watchdogs and Telemetry Bloatware..."
adb shell pm uninstall --user 0 com.jio.tr069client || true
adb shell pm uninstall --user 0 com.jiostb.inactivitytimer || true
adb shell pm uninstall --user 0 com.jio.backgroundscheduler || true
adb shell pm uninstall --user 0 com.jio.stbadservice || true
adb shell pm uninstall --user 0 com.jio.systemstats || true
adb shell pm uninstall --user 0 com.jio.stb.bot || true

echo "[2/4] Activating Developer Options & 2x Speed Optimization..."
adb shell settings put global development_settings_enabled 1
adb shell settings put global window_animation_scale 0.5
adb shell settings put global transition_animation_scale 0.5
adb shell settings put global animator_duration_scale 0.5
adb shell settings put global stay_on_while_plugged_in 3

echo "[3/4] Enabling Reference-Grade Dolby Atmos & DTS Master Audio Bitstream..."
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
