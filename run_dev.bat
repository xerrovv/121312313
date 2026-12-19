@echo off
setlocal
cd /d "%~dp0"
net session >nul 2>&1 || (echo Run this file as Administrator ^(right click, Run as administrator^). & pause & exit /b 1)
where py >nul 2>&1 && (set "PY=py -3") || (set "PY=python")
if not exist .venv (%PY% -m venv .venv || goto err)
.venv\Scripts\python -m pip install -q PySide6 psutil || goto err
.venv\Scripts\python nexus.py
exit /b 0
:err
echo Setup failed.
pause
exit /b 1
