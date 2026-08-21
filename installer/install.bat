@echo off
echo ==============================================================================
echo Installing Note for Windows...
echo ==============================================================================

set "TARGET_DIR=%APPDATA%\Note"
set "BIN_DIR=%USERPROFILE%\.local\bin"

if not exist "%TARGET_DIR%" mkdir "%TARGET_DIR%"
if not exist "%BIN_DIR%" mkdir "%BIN_DIR%"

copy /Y "%~dp0bin\note" "%BIN_DIR%\note.py" >nul

echo @echo off > "%BIN_DIR%\note.cmd"
echo python "%BIN_DIR%\note.py" %%* >> "%BIN_DIR%\note.cmd"

echo.
echo [OK] Note installed successfully!
echo Executable located at: %BIN_DIR%\note.cmd
echo Ensure %BIN_DIR% is in your system PATH.
pause
