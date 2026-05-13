@echo off
setlocal
cd /d "%~dp0"

set "VENV_DIR=%~dp0.venv"
set "VENV_PY=%VENV_DIR%\Scripts\python.exe"
set "VENV_PYW=%VENV_DIR%\Scripts\pythonw.exe"
set "STAMP=%VENV_DIR%\.codex-plus-plus-installed"

echo ========================================
echo              Codex++ Launcher
echo ========================================
echo.

call :ensure_venv
if errorlevel 1 goto error

call :ensure_package
if errorlevel 1 goto error

echo Starting Codex++...
echo.
if exist "%VENV_PYW%" (
    "%VENV_PYW%" -m codex_session_delete launch
) else (
    "%VENV_PY%" -m codex_session_delete launch
)
if errorlevel 1 goto error
goto end

:ensure_venv
if exist "%VENV_PY%" exit /b 0
echo Creating Python virtual environment...
python -m venv "%VENV_DIR%"
if errorlevel 1 (
    echo Failed to create venv. Make sure Python 3.11+ is installed and available on PATH.
    exit /b 1
)
echo Upgrading pip / setuptools / wheel...
"%VENV_PY%" -m pip install --upgrade pip setuptools wheel
if errorlevel 1 exit /b 1
exit /b 0

:ensure_package
if exist "%STAMP%" exit /b 0
echo Installing Codex++ into the local venv...
"%VENV_PY%" -m pip install -e .
if errorlevel 1 exit /b 1
echo installed>"%STAMP%"
exit /b 0

:error
echo.
echo Codex++ failed to start. Please check the error output above.
echo You can also inspect:
echo %USERPROFILE%\.codex-session-delete\launcher.log
pause
exit /b 1

:end
endlocal
