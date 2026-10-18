@echo off
title ADB Push MLBB Assets
cd /d "C:\scrcpy"

echo Memulai proses pemindahan file ke perangkat...
echo.

echo [1/4] Mengirim folder Art...
adb push Art /sdcard/Android/data/com.mobile.legends/files/dragon2017/assets/

echo [2/4] Mengirim folder Audio...
adb push Audio /sdcard/Android/data/com.mobile.legends/files/dragon2017/assets/

echo [3/4] Mengirim folder UI...
adb push UI /sdcard/Android/data/com.mobile.legends/files/dragon2017/assets/

echo [4/4] Mengirim folder AstcInPack...
adb push AstcInPack /sdcard/Android/data/com.mobile.legends/files/dragon2017/assets/

echo [4/4] Mengirim folder AstcInPack...
adb push Scenes /sdcard/Android/data/com.mobile.legends/files/dragon2017/Scenes/

echo.
echo Semua folder telah berhasil diproses.
pause
exit