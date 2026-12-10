@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Co moi truong ao .venv (trong back-end-python hoac thu muc goc) thi dung Python cua .venv, khong thi dung python trong PATH.
set "PY=python"
if exist "%~dp0..\.venv\Scripts\python.exe" set "PY=%~dp0..\.venv\Scripts\python.exe"
if exist "%~dp0.venv\Scripts\python.exe" set "PY=%~dp0.venv\Scripts\python.exe"
"%PY%" tao_env.py
"%PY%" -m uvicorn main:app --reload --host 127.0.0.1 --port 8000
pause
