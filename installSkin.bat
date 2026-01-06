@echo off
setlocal enabledelayedexpansion

:: --- Configuration ---
set "SKIN_URL=https://cdn.discordapp.com/attachments/1457363010803732616/1457382946901065833/TooltipBorderSkin.zip?ex=695bcd23&is=695a7ba3&hm=041890304ff1115c253b1253f954fab7b985be4fa6d658ac6ce296d57ac7e0ac&"
set "TEMP_ZIP=%TEMP%\TooltipBorderSkin.zip"
set "TARGET_DIR=%USERPROFILE%\Documents\The Lord of the Rings Online\ui\skins"

echo ########################################
echo #    Evaluator Skin Auto-Installer     #
echo ########################################

:: 1. Create the skins directory if it doesn't exist
if not exist "%TARGET_DIR%" (
    echo [*] Creating skins folder...
    mkdir "%TARGET_DIR%"
)

:: 2. Download the skin using curl (standard in Win 10/11)
echo [*] Downloading skin...
curl -sSL -o "%TEMP_ZIP%" "%SKIN_URL%"

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Download failed.
    pause
    exit /b 1
)

:: 3. Extract the ZIP to the skins folder
echo [*] Extracting files...
powershell -Command "Expand-Archive -Path '%TEMP_ZIP%' -DestinationPath '%TARGET_DIR%' -Force"

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Extraction failed.
    pause
    exit /b 1
)

:: 4. Cleanup
del "%TEMP_ZIP%"

echo [SUCCESS] Skin installed successfully!
echo [SUCCESS] Restart LOTRO and go to Options ^> User Interface ^> UI Skin to select your skin.
echo.
pause