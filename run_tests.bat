@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>&1 && (set "PY=py -3") || (set "PY=python")
if not exist .venv (%PY% -m venv .venv || goto err)
.venv\Scripts\python -m pip install -q pytest ruff || goto err
.venv\Scripts\python -m ruff check nexus_core tests
.venv\Scripts\python -m pytest -q
pause
exit /b 0
:err
echo Setup failed.
pause
exit /b 1
