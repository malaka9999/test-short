@echo off
setlocal enabledelayedexpansion
title MY AI SHORTS STUDIO - Setup

echo ============================================================
echo   MY AI SHORTS STUDIO - Automated Windows Setup
echo ============================================================
echo.

REM 1. Check Python installation
set "PY_CMD="
where python >nul 2>nul
if %errorlevel%==0 (
    python -c "import sys; sys.exit(0 if sys.version_info >= (3,10) else 1)" >nul 2>nul
    if !errorlevel!==0 set "PY_CMD=python"
)

if "%PY_CMD%"=="" (
    where py >nul 2>nul
    if !errorlevel!==0 (
        py -3.11 -c "import sys" >nul 2>nul
        if !errorlevel!==0 set "PY_CMD=py -3.11"
    )
)

if "%PY_CMD%"=="" (
    echo [ERROR] Python 3.11+ was not found on PATH.
    echo Please install Python 3.11 from https://www.python.org/downloads/
    echo Make sure to check "Add python.exe to PATH" during installation.
    pause
    exit /b 1
)

for /f "tokens=*" %%v in ('%PY_CMD% --version') do echo [OK] Found %%v

REM 2. Create virtual environment
if not exist "venv\Scripts\python.exe" (
    echo [INFO] Creating virtual environment...
    %PY_CMD% -m venv venv
    if errorlevel 1 (
        echo [ERROR] Failed to create virtual environment.
        pause
        exit /b 1
    )
) else (
    echo [OK] Virtual environment already exists.
)

REM 3. Upgrade pip and install requirements
echo [INFO] Installing Python dependencies (this may take a few minutes)...
call venv\Scripts\activate.bat
python -m pip install --upgrade pip
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Failed to install some dependencies. Check your internet connection.
    pause
    exit /b 1
)

REM 4. Check FFmpeg and FFprobe
where ffmpeg >nul 2>nul
if errorlevel 1 (
    echo [WARN] FFmpeg not found on PATH. Attempting install via winget...
    winget install --id Gyan.FFmpeg.Essentials --source winget --silent --accept-package-agreements --accept-source-agreements
)
where ffmpeg >nul 2>nul
if errorlevel 1 (
    echo [ERROR] FFmpeg is still not on PATH. Please install FFmpeg and restart your terminal.
) else (
    echo [OK] FFmpeg is available.
)

where ffprobe >nul 2>nul
if errorlevel 1 (
    echo [ERROR] FFprobe not found on PATH.
) else (
    echo [OK] FFprobe is available.
)

REM 5. Create required folders
for %%d in (assets assets\fonts assets\icons outputs projects temp) do (
    if not exist "%%d" mkdir "%%d"
)
echo [OK] Required folders verified.

REM 6. Create .env from .env.example if needed
if not exist ".env" (
    if exist ".env.example" (
        copy /Y ".env.example" ".env" >nul
        echo [OK] Created .env from .env.example.
    )
) else (
    echo [OK] .env already exists.
)

REM 7. Verify essential Python packages
echo [INFO] Verifying installed packages...
python -c "import streamlit, faster_whisper, google.genai, cv2, yt_dlp, scenedetect, PIL, dotenv; print('[OK] All essential Python packages verified!')"
if errorlevel 1 (
    echo [ERROR] Package verification failed. Run diagnose.bat for details.
    pause
    exit /b 1
)

echo.
echo ============================================================
echo   Setup Complete! Run start.bat to launch the application.
echo ============================================================
pause
