@echo off
title Immich Backup

echo.
echo ========================================
echo          IMMICH BACKUP
echo ========================================
echo.

choice /C YN /M "Run Immich backup now?"

if errorlevel 2 exit
if errorlevel 1 goto backup

:backup
rclone sync Immich:/srv/immich/library "D:\Immich Backup\immich-uploads" --progress

echo.
echo Backup complete.
pause
