@echo off
chcp 65001 >nul
title GenericAgent Web UI
cd /d "%~dp0"

:restart
echo ============================================================
echo   GenericAgent Web UI (Streamlit)
echo   按 Ctrl+C 停止，关闭窗口后自动重启
echo ============================================================
echo.

python -m streamlit run frontends/stapp2.py --server.port=8501 --server.headless=true

echo.
echo [%date% %time%] Web UI 已停止，5秒后自动重启...
echo 按 Ctrl+C 取消重启
timeout /t 5 /nobreak >nul
goto restart
