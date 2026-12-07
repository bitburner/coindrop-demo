@echo off
rem Serves this folder locally (browsers block reading the WAV from file://) and opens the demo.
cd /d "%~dp0"
start "" http://127.0.0.1:8517/coindrop.html
python -m http.server 8517 --bind 127.0.0.1
