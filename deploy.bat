@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo [1/4] 本地构建预检（hugo --gc --minify）...
hugo --gc --minify
if errorlevel 1 (
    echo.
    echo [错误] Hugo 构建失败，已取消推送。请先修复上面的报错。
    pause
    exit /b 1
)

echo.
echo [2/4] 当前仓库变更：
git status --short

set "HAS_CHANGE="
for /f "delims=" %%i in ('git status --porcelain') do set "HAS_CHANGE=1"
if not defined HAS_CHANGE (
    echo 没有检测到改动，无需提交。
    pause
    exit /b 0
)

echo.
for /f "tokens=1-4 delims=/ " %%a in ('date /t') do set "TODAY=%%a-%%b-%%c"
set "DEFAULT_MSG=update site %TODAY%"
set /p "COMMIT_MSG=请输入本次提交说明（直接回车使用 "%DEFAULT_MSG%"）："
if "%COMMIT_MSG%"=="" set "COMMIT_MSG=%DEFAULT_MSG%"

echo.
echo [3/4] 提交并推送到 GitHub（main）...
git add -A
git commit -m "%COMMIT_MSG%"
if errorlevel 1 (
    echo [错误] git commit 失败。
    pause
    exit /b 1
)

git push origin main
if errorlevel 1 (
    echo.
    echo [错误] git push 失败，请检查网络或 SSH 密钥配置。
    pause
    exit /b 1
)

echo.
echo [4/4] 推送成功！GitHub Actions 将在 1 分钟内自动重建并发布。
echo   构建进度：https://github.com/yizang215/yizang215.github.io/actions
echo   线上地址：https://yizang215.github.io/
pause
