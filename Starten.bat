@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
echo.
echo  Teilefinder laeuft. Auf diesem PC: http://localhost:8080
echo  Auf Tablet/Handy (gleiches WLAN) eine dieser Adressen oeffnen:
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
  set ip=%%a
  echo     http://!ip: =!:8080
)
echo.
echo  Fenster schliessen = App beenden.
start "" http://localhost:8080
python -m http.server 8080
