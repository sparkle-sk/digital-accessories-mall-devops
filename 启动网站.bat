@echo off
chcp 65001 >nul
title 数码配件商城 - 一键启动
echo ============================================
echo   数码配件商城 本地启动脚本
echo ============================================
echo.

echo [1/4] 检查 Docker 是否运行...
docker info >nul 2>&1
if errorlevel 1 (
    echo.
    echo   Docker 还没启动！
    echo   请先手动双击打开 Docker Desktop，等它右下角小鲸鱼变成绿色，
    echo   然后再运行本脚本。
    echo.
    pause
    exit /b 1
)
echo   Docker 已运行 OK

echo.
echo [2/4] 检查前端构建文件...
if not exist "digital-accessories-web\dist\index.html" (
    echo   前端还没构建，正在构建（约 30 秒）...
    cd digital-accessories-web
    call npm install --no-audit --no-fund
    call npm run build
    cd ..
) else (
    echo   前端已构建 OK
)

echo.
echo [3/4] 启动所有服务（MySQL + 后端 + Nginx）...
docker compose up -d --build

echo.
echo [4/4] 等待服务就绪...
timeout /t 20 /nobreak >nul

echo.
echo ============================================
echo   启动完成！
echo.
echo   本机访问地址： http://localhost:8082
echo.
echo   如果要让别人也能打开（公网链接），另开一个窗口运行：
echo   cloudflared tunnel --url http://localhost:8082
echo   然后复制出现的 https://xxx.trycloudflare.com 发给对方
echo ============================================
echo.
echo 查看容器状态： docker compose ps
echo 查看日志：     docker compose logs -f
echo 停止服务：     docker compose down
echo.
pause
