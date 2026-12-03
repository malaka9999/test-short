@echo off
setlocal
title MY AI SHORTS STUDIO - Diagnostics

echo ============================================================
echo   MY AI SHORTS STUDIO - System Diagnostics
echo ============================================================
echo.

if exist "venv\Scripts\python.exe" (
    call venv\Scripts\activate.bat
    echo [OK] Using virtual environment Python:
    python --version
) else (
    echo [WARN] venv not found. Checking system Python:
    python --version 2>nul || echo [ERROR] Python not found.
)

echo.
echo --- FFmpeg / FFprobe ---
where ffmpeg >nul 2>nul && (ffmpeg -version | findstr /B "ffmpeg version") || echo [ERROR] ffmpeg not found on PATH
where ffprobe >nul 2>nul && (ffprobe -version | findstr /B "ffprobe version") || echo [ERROR] ffprobe not found on PATH

echo.
echo --- Python Packages ---
python -c "
for mod in ['streamlit','faster_whisper','google.genai','cv2','yt_dlp','scenedetect','PIL','dotenv','pytest']:
    try:
        __import__(mod)
        print(f'[OK] {mod}')
    except Exception as e:
        print(f'[FAIL] {mod}: {e}')
"

echo.
echo --- Gemini Configuration ---
if exist ".env" (
    python -c "from core.gemini_client import load_api_key; k=load_api_key(); print('[OK] GEMINI_API_KEY is set (length=' + str(len(k)) + ')' if k else '[WARN] GEMINI_API_KEY is empty (local fallback active)')"
) else (
    echo [WARN] .env file not found.
)

echo.
echo --- Disk Space & Folders ---
python -c "
import shutil, pathlib
free_gb = shutil.disk_usage('.').free / (1024**3)
print(f'[INFO] Free disk space: {free_gb:.2f} GB')
for d in ['assets/fonts','outputs','projects','temp','core','database','ui']:
    p = pathlib.Path(d)
    print(f'[OK] {d}' if p.exists() else f'[MISSING] {d}')
"

echo.
pause
