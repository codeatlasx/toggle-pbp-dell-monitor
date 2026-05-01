@echo off
setlocal

cd /d "%~dp0"

REM ===== CONFIG =====
set "CMM=%~dp0ControlMyMonitor.exe"
set "MONITOR=Primary"

REM --- Mode (E9) ---
set "MODE_PBP=36"
set "MODE_NORMAL=0"

REM --- Input Values (used by BOTH 60 and E8) ---
set "INPUT_DP=15"
set "INPUT_HDMI=17"
set "INPUT_TBT=25"
REM ===================

echo Checking current mode (E9)...

"%CMM%" /GetValue "%MONITOR%" E9
set "E9=%ERRORLEVEL%"

echo Current E9 = %E9%

if "%E9%"=="%MODE_PBP%" (
    goto SET_NORMAL
) else (
    goto SET_PBP
)

:SET_PBP

echo Applying PBP layout...
"%CMM%" /SetValue "%MONITOR%" 60 %INPUT_TBT%
"%CMM%" /SetValue "%MONITOR%" E8 %INPUT_DP%
timeout /t 1 >nul
"%CMM%" /SetValue "%MONITOR%" E9 %MODE_PBP%

goto END

:SET_NORMAL

echo Applying NORMAL layout...
"%CMM%" /SetValue "%MONITOR%" E9 %MODE_NORMAL%
timeout /t 1 >nul
"%CMM%" /SetValue "%MONITOR%" 60 %INPUT_DP%

goto END

:END
echo Done.
endlocal
