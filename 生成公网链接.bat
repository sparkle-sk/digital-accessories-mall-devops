@echo off
title 生成公网链接 - 毕业设计商城
echo ============================================
echo   生成公网访问链接
echo ============================================
echo.
echo 说明：这个窗口要一直开着，链接才有效。
echo 出现 https 开头的网址后，复制发给别人即可。
echo 关闭窗口 = 链接失效；重开 = 换新链接。
echo.
echo 正在连接，请稍候 15-30 秒...
echo.
ssh -o StrictHostKeyChecking=no -o ServerAliveInterval=30 -R 80:localhost:8082 nokey@localhost.run
echo.
echo 隧道已断开。
pause
