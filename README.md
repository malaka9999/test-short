# MY AI SHORTS STUDIO

A complete, local, zero-cost AI-powered Long Video to Vertical Shorts platform built for Windows 11 (CPU-only, 8 GB RAM friendly).

## Features

- **Video Import**: Upload local videos (MP4, MOV, MKV, AVI, WebM, M4V) or download authorized YouTube videos via `yt-dlp`.
- **CPU-Optimized Speech Transcription**: Uses `faster-whisper` (CPU INT8, `tiny`/`base`/`small`) with word-level timestamps, English & Sinhala support, and automatic memory cleanup.
- **Intelligent Highlight Detection**:
  - **Google Gemini API Free Tier** via the official `google-genai` SDK with dynamic model discovery (`client.models.list()`), structured JSON responses, and exponential backoff.
  - **Local Rule-Based Fallback** when no API key is set or free-tier quota is exhausted.
- **Smart 9:16 Vertical Cropping**: OpenCV Haar-cascade speaker face detection with smoothed tracking, center-crop fallback, and manual offset adjustment.
- **5 Professional Editing Presets (A–E)**: Viral Captions, Podcast Style, MrBeast-Inspired, Clean Professional, and Educational — plus full caption customization (font, size, colors, highlight color, words per line, animation, Sinhala Unicode font support).
- **Audio & Effects**: Loudness normalization (`loudnorm`), voice clarity EQ, optional noise reduction, fade-in/out, royalty-free background music mixing, dynamic zoom, progress bar, and intro/end text overlays.
- **Project Management & Exports**: Local SQLite database (`shorts_studio.db`), individual MP4 downloads, batch ZIP export, SRT/ASS subtitles, TXT transcript, and JSON metadata.

## Windows 11 Installation

1. Install **Python 3.11** (64-bit) from [python.org](https://www.python.org/downloads/) (check **Add python.exe to PATH**).
2. Double-click **`setup.bat`** to create the virtual environment, install dependencies, verify FFmpeg/FFprobe, and create `.env`.
3. Double-click **`start.bat`** to launch the app and open Google Chrome at `http://localhost:8501`.
4. (Optional) Run **`diagnose.bat`** anytime to verify Python, FFmpeg, packages, Gemini configuration, and disk space.

## Configuring Google Gemini API (Free Tier)

1. Get a free API key from [Google AI Studio](https://aistudio.google.com/).
2. Open the app (`http://localhost:8501`), go to **Settings**, paste your key, and click **Save API Key** -> **Test Connection & Refresh Models**.
3. Your key is stored locally in `.env` (excluded from Git via `.gitignore`) and is never logged or exposed in browser HTML/JS.
