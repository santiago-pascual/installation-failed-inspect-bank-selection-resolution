@echo off
setlocal
title BlakMod - VR04 HD non-Pro
set "BLAKMOD_FW=%~dp0fpvos-vr04-hd-2026.11.beta1-blakmod.fwu"
set "EXPECTED=FC5963AFB50E42AF44243B1A2F1A8742B9B205DC1BBAC4CA3E67DD5BC551371B"
if not exist "%BLAKMOD_FW%" (
  echo Missing firmware. Extract the complete installation ZIP.
  goto fail
)
powershell -NoProfile -Command "if ((Get-FileHash -LiteralPath $env:BLAKMOD_FW -Algorithm SHA256).Hash -ne $env:EXPECTED) { exit 1 }"
if errorlevel 1 (
  echo Firmware SHA256 mismatch. Installation stopped.
  goto fail
)
echo.
echo ONLY BetaFPV VR04 HD standard, NON-PRO.
echo Base fpvOS must already be installed and booting.
echo See GUIA_INSTALACION_ES.md for first-time setup.
echo.
choice /c SN /n /m "Confirmas que son VR04 HD NON-PRO? [S/N] "
if errorlevel 2 exit /b 1
set "VENV=%LOCALAPPDATA%\BlakModInstaller\venv"
set "PY=%VENV%\Scripts\python.exe"
if exist "%PY%" goto deps
py -3 -c "import sys; assert sys.version_info >= (3,10)" >nul 2>&1
if errorlevel 1 goto python
py -3 -m venv "%VENV%"
if errorlevel 1 goto fail
goto deps
:python
python -c "import sys; assert sys.version_info >= (3,10)" >nul 2>&1
if errorlevel 1 (
  echo Install Python 3.10 or newer with pip from https://www.python.org/downloads/windows/
  goto fail
)
python -m venv "%VENV%"
if errorlevel 1 goto fail
:deps
"%PY%" -c "import serial" >nul 2>&1
if not errorlevel 1 goto info
"%PY%" -m pip install pyserial
if errorlevel 1 goto fail
:info
echo Connect powered goggles in fpvOS HD mode using a USB data cable.
pause
"%PY%" "%~dp0tools\client_win.py" --board p1-gnd info
if errorlevel 1 goto fail
echo Check hardware P1_GND and unit_tree betafpv,p1-goggle above.
choice /c SN /n /m "Coinciden el modelo y la identidad? [S/N] "
if errorlevel 2 exit /b 1
echo Verifying package in RAM. Goggles may reboot.
"%PY%" "%~dp0tools\client_win.py" --board p1-gnd verify "%BLAKMOD_FW%"
if errorlevel 1 (
  echo Verification failed. No installation was requested.
  goto fail
)
echo Verification passed. Installation writes internal flash.
echo Keep USB and power connected until boot verification completes.
choice /c SN /n /m "Instalar ahora? [S/N] "
if errorlevel 2 exit /b 0
"%PY%" "%~dp0tools\client_win.py" --board p1-gnd install "%BLAKMOD_FW%"
if errorlevel 1 goto fail
echo Check installed and boot_verified are both true above.
pause
exit /b 0
:fail
echo Stopped. Review the message above and the Spanish guide.
pause
exit /b 1
