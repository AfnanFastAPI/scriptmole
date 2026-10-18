@echo off
title Scrcpy Max Quality 60FPS
echo ===================================================
echo   Memulai Scrcpy dengan Kualitas Terbaik (60 FPS)   
echo ===================================================
echo.
echo Pastikan USB Debugging di HP sudah aktif dan terhubung.
echo.

:: Parameter Kualitas Terbaik:
:: --max-fps=60          : Mengunci frame rate ke 60 FPS
:: --video-bit-rate=32M  : Bitrate video sangat tinggi (32 Mbps) untuk gambar tajam
:: --max-size=0          : Resolusi penuh tanpa kompresi / downscaling
:: --video-codec=h265    : Menggunakan codec H.265 agar kompresi warna & detail lebih baik
:: --tunnel-forward      : Optimalisasi jalur koneksi ADB
:: --power-off-on-close  : Otomatis mematikan layar HP saat aplikasi scrcpy ditutup

scrcpy --max-fps=60 --video-bit-rate=32M --max-size=0 --video-codec=h265 --tunnel-forward --power-off-on-close

if %errorlevel% neq 0 (
    echo.
    echo [Gagal] Terjadi kesalahan saat menjalankan Scrcpy.
    echo Mencoba opsi alternatif (Codec H.264 standar)...
    echo.
    scrcpy --max-fps=60 --video-bit-rate=25M --max-size=0 --tunnel-forward --power-off-on-close
)

pause
