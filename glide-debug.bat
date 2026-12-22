@echo off
REM Same as glide.bat, but keeps a console window open so you can see errors.
cd /d "%~dp0"
.venv\Scripts\python.exe glide.py %*
pause
