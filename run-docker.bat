@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo === EN-132-006 Motor Drive e-Learning 2568 : Docker ===
where docker >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Docker not found. Please install and start Docker Desktop first.
  pause
  exit /b 1
)
docker compose up -d --build
if errorlevel 1 (
  echo [ERROR] docker compose failed. Make sure Docker Desktop is running.
  pause
  exit /b 1
)
echo Opening http://localhost:8006 ...
timeout /t 5 >nul
start "" http://localhost:8006
docker compose ps
pause
