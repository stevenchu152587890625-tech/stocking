@echo off
chcp 65001 >nul
cd /d "%~dp0"

set PORT=8765
echo ============================================
echo   Pantyhose Simulator (Local Server)
echo   URL: http://127.0.0.1:%PORT%/
echo   Press Ctrl+C in this window to stop.
echo ============================================
echo.

where python >nul 2>nul
if %errorlevel%==0 (
    start "" "http://127.0.0.1:%PORT%/"
    python -m http.server %PORT% --bind 127.0.0.1
    goto :end
)

where py >nul 2>nul
if %errorlevel%==0 (
    start "" "http://127.0.0.1:%PORT%/"
    py -m http.server %PORT% --bind 127.0.0.1
    goto :end
)

echo [ERROR] Python not found. Please install Python 3 to run the local server.
pause

:end
