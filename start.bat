@echo off
setlocal
title MY AI SHORTS STUDIO

if not exist "venv\Scripts\python.exe" (
    echo [ERROR] Virtual environment not found. Please run setup.bat first.
    pause
    exit /b 1
)

call venv\Scripts\activate.bat

python -c "import streamlit, faster_whisper, google.genai, cv2" >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Missing required packages. Please run setup.bat.
    pause
    exit /b 1
)

echo Starting MY AI SHORTS STUDIO at http://localhost:8501 ...
start "" "http://localhost:8501"
python -m streamlit run app.py --server.address localhost --server.port 8501 --server.headless true

if errorlevel 1 (
    echo [ERROR] Application exited with an error. Run diagnose.bat to inspect your environment.
    pause
)
