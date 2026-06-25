@echo off
chcp 65001 >nul
title Cline Skills Pack - 一键安装
color 0B

echo ============================================
echo   🧠 Cline Skills Pack - 一键安装脚本
echo ============================================
echo.

:: 检查 VS Code settings.json 是否存在
set "SETTINGS_FILE=%APPDATA%\Code\User\settings.json"
if not exist "%SETTINGS_FILE%" (
    echo ❌ 未找到 VS Code 配置文件！
    echo    预期路径: %SETTINGS_FILE%
    echo.
    echo 请确认 VS Code 已安装并至少运行过一次。
    pause
    exit /b 1
)

:: 获取当前用户名
for /f "tokens=*" %%i in ('echo %USERNAME%') do set "CURRENT_USER=%%i"
echo ✅ 检测到用户: %CURRENT_USER%

:: 复制技能手册到用户目录
echo.
echo 📋 正在复制技能手册...
copy /Y "%~dp0.cline_skills_manual.md" "%USERPROFILE%\.cline_skills_manual.md" >nul
if %errorlevel% equ 0 (
    echo ✅ 技能手册已复制到: %USERPROFILE%\.cline_skills_manual.md
) else (
    echo ❌ 复制技能手册失败！
    pause
    exit /b 1
)

:: 备份原 settings.json
echo.
echo 📦 正在备份原配置...
copy "%SETTINGS_FILE%" "%SETTINGS_FILE%.backup" >nul
echo ✅ 已备份到: %SETTINGS_FILE%.backup

:: 检查是否已有 roo-cline.customInstructions 配置
findstr /C:"roo-cline.customInstructions" "%SETTINGS_FILE%" >nul
if %errorlevel% equ 0 (
    echo.
    echo ⚠️ 检测到已有 customInstructions 配置！
    echo   跳过自动修改，请手动编辑 settings.json。
    echo.
    echo   或者先运行 uninstall.bat 卸载后再安装。
) else (
    :: 在 settings.json 中插入配置
    echo.
    echo 🔧 正在写入配置...
    powershell -Command ^
        "$content = Get-Content '%SETTINGS_FILE%' -Raw;" ^
        "$insert = \"`n    `\"roo-cline.customInstructions`\": `\"## 【必须执行】每次对话第一步：读取技能手册`n在回答用户任何问题之前，必须先执行：`n`\`"read_file`\`" 读取 `\`"%USERPROFILE%\.cline_skills_manual.md`\`"`n了解系统已安装的工具和最佳实践，根据任务类型选择最优工具（省token优先）。`n`n## 省Token原则`n- 能本地处理的绝不传文件给AI`n- 优先使用 Python 库本地处理`n- 只给AI传精简后的文本结果`n`n## 硬性规定`n- **.NET SDK 未安装**：遇到 C# 或 .NET 相关任务，提示用户安装 .NET SDK`n- **npm PowerShell 执行策略**：先检查 Get-ExecutionPolicy，如需管理员权限则提示用户`n`n## Git/SSH 配置`n- **SSH 密钥**：`\`"%USERPROFILE%\.ssh\id_ed25519`\`"（已添加到 GitHub）`n- **SSH config**：`\`"%USERPROFILE%\.ssh\config`\`"（已配置 github.com）`n- **Git 用户**：%CURRENT_USER% / 你的邮箱`n- 必须用 Git 自带的 SSH，PowerShell 中执行：`\`"$env:GIT_SSH=`\`"C:\Program Files\Git\usr\bin\ssh.exe`\`"`\`"`\",`";" ^
        "$content = $content -replace '(\"roo-cline.debug\":)', \"$insert`r`n    $1\";" ^
        "Set-Content '%SETTINGS_FILE%' -Value $content -Encoding UTF8;"
    
    if %errorlevel% equ 0 (
        echo ✅ 配置已写入 settings.json
    ) else (
        echo ❌ 写入配置失败！
        echo   请手动编辑 settings.json 添加配置。
    )
)

echo.
echo ============================================
echo   🎉 安装完成！
echo ============================================
echo.
echo   请重启 VS Code，然后新建 Cline 对话。
echo   AI 将自动先读取技能手册！
echo.
echo   如果遇到问题，请查看 docs/TROUBLESHOOTING.md
echo.
pause
