@echo off
REM One-time setup for Glide on Windows.
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (set PY=py -3) else (set PY=python)
%PY% -c "import tkinter" 2>nul
if errorlevel 1 (
  echo Python with tkinter was not found.
  echo Install Python 3.11 or newer from https://www.python.org/downloads/
  echo and tick "Add python.exe to PATH" during install. Then run setup.bat again.
  pause
  exit /b 1
)
%PY% -m venv .venv || (echo Could not create the virtual environment. & pause & exit /b 1)
.venv\Scripts\python -m pip install --upgrade pip -q
.venv\Scripts\python -m pip install -r requirements.txt -q || (echo Package install failed. & pause & exit /b 1)
echo.
echo Done. Start Glide by double-clicking glide.bat
pause
