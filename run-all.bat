@echo off
cd /d "%~dp0"
rem Tai ma nguon tu GitHub ve se thieu .env (khong dua len GitHub): tao tu tep mau va tao khoa JWT ngau nhien.
set "PY=python"
if exist ".venv\Scripts\python.exe" set "PY=%~dp0.venv\Scripts\python.exe"
if exist "back-end-python\.venv\Scripts\python.exe" set "PY=%~dp0back-end-python\.venv\Scripts\python.exe"
"%PY%" "back-end-python\tao_env.py"
if errorlevel 1 (
    echo Khong chay duoc Python. Hay cai Python 3.11 tro len, chon "Add python.exe to PATH", roi chay lai.
    pause
    exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0giai-phong-cong.ps1"
if errorlevel 1 (
    pause
    exit /b 1
)
start "Backend - port 8000" cmd /k "back-end-python\run-server.bat"
start "Client - port 5500" cmd /k "front-end\run-client.bat"
