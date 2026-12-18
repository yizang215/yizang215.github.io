@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo 请选择新建文章的栏目：
echo   1) 笔记 (content\notes\)
echo   2) 项目 (content\projects\)
echo.
set /p "CHOICE=请输入 1 或 2（默认 1）："
if "%CHOICE%"=="2" (
    set "SECTION=projects"
) else (
    set "SECTION=notes"
)

echo.
set /p "SLUG=请输入英文短名（如 thermo-review，不要带空格或中文）："
if "%SLUG%"=="" (
    echo 未输入短名，已取消。
    pause
    exit /b 1
)

hugo new "%SECTION%/%SLUG%.md"
if errorlevel 1 (
    echo [错误] 创建失败，请检查短名是否合法或文件是否已存在。
    pause
    exit /b 1
)

echo.
echo 已创建：content\%SECTION%\%SLUG%.md
echo 注意：新文章默认 draft = true（仅 preview.bat 可见），写完改为 draft = false 后运行 deploy.bat 即可上线。
pause
