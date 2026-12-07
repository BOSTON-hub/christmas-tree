@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Christmas Tree

powershell -NoProfile -Command "try{Invoke-WebRequest 'http://127.0.0.1:5173/' -UseBasicParsing -TimeoutSec 1 ^| Out-Null; exit 0}catch{exit 1}"
if not errorlevel 1 goto open

powershell -NoProfile -WindowStyle Hidden -Command "Start-Process -FilePath 'node' -ArgumentList 'server.js' -WorkingDirectory '%~dp0' -WindowStyle Hidden"
timeout /t 3 >nul

:open
start "" http://127.0.0.1:5173
echo.
echo   圣诞树已启动：http://127.0.0.1:5173
echo   浏览器会自动打开；首次点「开启摄像头」并允许权限。
echo.
echo   把照片（jpg / png）放进本文件夹，刷新页面就会挂到树上。
echo   关掉这个黑窗口不会停服务；想停止请关掉任务管理器里的 node。
echo.
pause >nul
