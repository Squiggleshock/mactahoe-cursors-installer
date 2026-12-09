@echo off
setlocal DisableDelayedExpansion
echo Choose your Normal Select pointer:
echo   1. Original
echo   2. Approved gradient
echo   3. Subtle glow
"%SystemRoot%\System32\choice.exe" /c 123 /n /m "Select 1, 2, or 3: "
if errorlevel 4 exit /b 1
if not errorlevel 1 exit /b 1
set "ArrowChoice=%ERRORLEVEL%"
if "%ArrowChoice%"=="1" set "ArrowVariant=Original"
if "%ArrowChoice%"=="2" set "ArrowVariant=Gradient"
if "%ArrowChoice%"=="3" set "ArrowVariant=Subtle"

rem Use Windows PowerShell modules even when launched from PowerShell 7.
set "PSModulePath=%SystemRoot%\System32\WindowsPowerShell\v1.0\Modules"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%~dp0Install-TahoeCursors.ps1" -ArrowVariant "%ArrowVariant%"
set "TahoeExitCode=%ERRORLEVEL%"
echo.
pause
exit /b %TahoeExitCode%
