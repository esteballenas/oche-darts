@echo off
rem Startet Darts Wars als eigenes Fenster auf diesem PC (nur lokal erreichbar)
cd /d "%~dp0"
start "Darts Wars Server" /min python -m http.server 8765 --bind 127.0.0.1
timeout /t 2 /nobreak >nul
start "" msedge --app=http://localhost:8765/index.html
