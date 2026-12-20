@echo off
cd /d "%~dp0"
echo Calisthenics Duo is running at http://localhost:8000
echo Keep this window open while using the app.
start "" http://localhost:8000
py -m http.server 8000
