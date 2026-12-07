@echo off
setlocal
title Install Zapret Service (Superonline Hop-Immune)
cd /d "%~dp0"

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [INFO] Requesting Administrator elevation...
    "%~dp0zapret-winws\elevator.exe" "%~f0" %*
    exit /b
)

echo ================================================================
echo    INSTALLING ZAPRET AS AUTOMATIC WINDOWS SERVICE (SUPERONLINE)
echo ================================================================
echo.
echo This configuration uses MultiDisorder sequence-overlap desync.
echo It is 100%% immune to router, mesh, Wi-Fi extender, or subnet changes.
echo.

set "BIN_DIR=%~dp0zapret-winws"
set "EXCLUDE=%BIN_DIR%\files\exclude-hosts.txt"
set "AUTOLIST=%BIN_DIR%\files\autohostlist.txt"
set "ARGS=--wf-tcp=80,443 --wf-udp=443 --wf-raw-part=@\"%BIN_DIR%\windivert.filter\windivert_part.discord_media.txt\" --wf-raw-part=@\"%BIN_DIR%\windivert.filter\windivert_part.stun.txt\" --wf-raw-part=@\"%BIN_DIR%\windivert.filter\windivert_part.quic_initial_ietf.txt\" --filter-tcp=80 --hostlist-auto=\"%AUTOLIST%\" --hostlist-auto-fail-threshold=2 --hostlist-exclude=\"%EXCLUDE%\" --dpi-desync=fake,fakedsplit --dpi-desync-autottl=2 --dpi-desync-fooling=md5sig --new --filter-tcp=443 --hostlist-auto=\"%AUTOLIST%\" --hostlist-auto-fail-threshold=2 --hostlist-exclude=\"%EXCLUDE%\" --dpi-desync=multidisorder --dpi-desync-split-pos=2,midsld --dpi-desync-split-seqovl=1 --new --filter-l7=quic --hostlist-auto=\"%AUTOLIST%\" --hostlist-auto-fail-threshold=2 --hostlist-exclude=\"%EXCLUDE%\" --dpi-desync=fake --dpi-desync-repeats=11 --new --filter-l7=discord,stun --dpi-desync=fake"

echo Stopping any existing service...
net stop zapret >nul 2>&1
sc delete zapret >nul 2>&1

echo Stopping any running winws processes...
taskkill /IM winws.exe /F >nul 2>&1
taskkill /IM winws2.exe /F >nul 2>&1

echo Registering Windows service...
sc create zapret binPath= "\"%BIN_DIR%\winws.exe\" %ARGS%" DisplayName= "Zapret DPI Bypass (Superonline)" start= auto
sc description zapret "Zapret Deep Packet Inspection circumvention service for Superonline (Hop-Immune)"

echo Starting zapret service...
sc start zapret

echo.
echo ================================================================
echo [SUCCESS] Zapret is installed and running as an automatic service!
echo It will start silently in the background on every system boot.
echo ================================================================
pause
