@echo off
rem Code-Navigator HTML5: starts a local web server and opens the game in the browser.
cd /d "%~dp0"
echo Starting local server on http://localhost:8000 ...
echo Keep this window open while playing. Close it to stop the server.
echo.
start "" /b powershell -NoProfile -Command "Start-Sleep -Seconds 2; Start-Process http://localhost:8000/index.html"
python -m http.server 8000
if errorlevel 1 py -m http.server 8000
if errorlevel 1 (
  echo.
  echo Python was not found. Install it from https://www.python.org
  echo or upload this folder to any web hosting.
  pause
)
