@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>&1 && (set "PY=py -3") || (set "PY=python")
%PY% -m venv .venv || goto err
.venv\Scripts\python -m pip install --upgrade pip || goto err
.venv\Scripts\python -m pip install PySide6 pyinstaller psutil || goto err
.venv\Scripts\python nexus.py --make-icon || goto err
.venv\Scripts\pyinstaller --noconfirm --onefile --windowed --uac-admin --icon nexus.ico --name NEXUS-Windows-Setup --paths . --collect-submodules nexus_core --add-data "nexus_core\locales;nexus_core\locales" nexus.py || goto err
echo.
echo Done: dist\NEXUS-Windows-Setup.exe
pause
exit /b 0
:err
echo.
echo Build failed. Send a screenshot of this window.
pause
exit /b 1
