@echo off
chcp 65001 >nul
title Cline Skills Pack - 卸载
color 0C

echo ============================================
echo   🧠 Cline Skills Pack - 卸载脚本
echo ============================================
echo.

set "SETTINGS_FILE=%APPDATA%\Code\User\settings.json"

:: 删除技能手册
echo 📋 正在删除技能手册...
if exist "%USERPROFILE%\.cline_skills_manual.md" (
    del "%USERPROFILE%\.cline_skills_manual.md"
    echo ✅ 已删除: %USERPROFILE%\.cline_skills_manual.md
) else (
    echo ⚠️ 技能手册不存在，跳过
)

:: 从 settings.json 移除配置
echo.
echo 🔧 正在移除配置...
powershell -Command ^
    "$content = Get-Content '%SETTINGS_FILE%' -Raw;" ^
    "$content = $content -replace '`"roo-cline\.customInstructions`": `"[^`"]*`",\s*', '';" ^
    "Set-Content '%SETTINGS_FILE%' -Value $content -Encoding UTF8;"

if %errorlevel% equ 0 (
    echo ✅ 配置已从 settings.json 移除
) else (
    echo ❌ 移除配置失败，请手动编辑 settings.json
)

:: 恢复备份
echo.
echo 📦 是否恢复备份配置？
set /p RESTORE="恢复备份? (y/N): "
if /i "%RESTORE%"=="y" (
    if exist "%SETTINGS_FILE%.backup" (
        copy /Y "%SETTINGS_FILE%.backup" "%SETTINGS_FILE%" >nul
        echo ✅ 已恢复备份配置
    ) else (
        echo ❌ 未找到备份文件
    )
)

echo.
echo ============================================
echo   🎉 卸载完成！
echo ============================================
echo.
echo   请重启 VS Code 生效。
echo.
pause
