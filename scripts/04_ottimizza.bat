@echo off
rem Glass TV - ottimizzazioni xiaomi tv box s 2nd gen (c) 2026 Alen Henjas
call "%~dp0_env.bat"
set "B=%~dp0backup_impostazioni.txt"
if not exist "%B%" (
  %S% "for k in window_animation_scale transition_animation_scale animator_duration_scale wifi_scan_always_enabled ble_scan_always_enabled wifi_networks_available_notification_on private_dns_mode private_dns_specifier; do echo global $k $(settings get global $k); done; for k in screensaver_components screensaver_default_component; do echo secure $k $(settings get secure $k); done" > "%B%"
  echo backup salvato in backup_impostazioni.txt
)
echo [1/5] animazioni rapide (0.35x finestre, 0.5x app)
%S% settings put global window_animation_scale 0.35
%S% settings put global transition_animation_scale 0.35
%S% settings put global animator_duration_scale 0.5
echo [2/5] niente scansioni wi-fi e bluetooth in background
%S% settings put global wifi_scan_always_enabled 0
%S% settings put global ble_scan_always_enabled 0
%S% settings put global wifi_networks_available_notification_on 0
echo [3/5] dns automatico del router (la modalita' privata rigida puo' bloccare lo streaming)
%S% settings put global private_dns_mode opportunistic
%S% settings delete global private_dns_specifier
echo [4/5] salvaschermo leggero al posto dello sfondo animato di google (~270 MB di ram)
%S% settings put secure screensaver_components com.android.dreams.basic/com.android.dreams.basic.Colors
%S% settings put secure screensaver_default_component com.android.dreams.basic/com.android.dreams.basic.Colors
echo [5/5] hdmi-cec: spegnimento tv insieme al box, lingua non sovrascritta dalla tv
%S% settings put global hdmi_control_enabled 1
%S% settings put global hdmi_control_auto_device_off_enabled 1
%S% settings put global hdmi_control_auto_language_change_enabled 0
echo ottimizzazione delle app in background (qualche minuto)...
%S% cmd package bg-dexopt-job
echo fatto.
pause
