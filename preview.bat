@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo 正在启动本地预览服务器（包含草稿文章，修改内容自动刷新）...
echo 浏览器访问：http://localhost:1313/
echo 按 Ctrl+C 停止预览。
echo.
hugo server -D --navigateToChanged --disableFastRender
pause
