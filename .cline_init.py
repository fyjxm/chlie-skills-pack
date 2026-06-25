# Cline 工作区初始化脚本
# 用法：在 VS Code 打开新工作区后，运行：
#     python C:\Users\fyjxm\.cline_init.py
# 自动在当前目录生成 .clinerules 文件

import os

def main():
    cwd = os.getcwd()
    target = os.path.join(cwd, ".clinerules")
    
    if os.path.exists(target):
        print(f"警告: {target} 已存在")
        overwrite = input("是否覆盖？(y/N): ").strip().lower()
        if overwrite != 'y':
            print("已取消")
            return
    
    lines = []
    lines.append("# 硬性规则：每次对话必须先执行以下步骤")
    lines.append("")
    lines.append("## 【必须执行】步骤1：立即读取技能手册")
    lines.append("在回答用户任何问题之前，必须先执行：")
    lines.append("`read_file` 读取 `C:\\Users\\fyjxm\\.cline_skills_manual.md`")
    lines.append("了解系统已安装的工具和最佳实践，根据任务类型选择最优工具（省token优先）。")
    lines.append("")
    lines.append("## 【必须执行】步骤2：确认当前工作目录")
    lines.append("当前目录是 VS Code 打开的工作区根目录，所有文件操作都在此目录下进行。")
    lines.append("")
    lines.append("## 【必须执行】步骤3：省Token原则")
    lines.append("- 能本地处理的绝不传文件给AI")
    lines.append("- 优先使用 Python 库本地处理")
    lines.append("- 只给AI传精简后的文本结果")
    lines.append("")
    lines.append("## 【必须执行】步骤4：硬性规定")
    lines.append("- **.NET SDK 未安装**：遇到 C# 或 .NET 相关任务，提示用户安装 .NET SDK")
    lines.append("- **npm PowerShell 执行策略**：先检查 `Get-ExecutionPolicy`，如需管理员权限则提示用户")
    lines.append("")
    lines.append("## 【必须执行】步骤5：Git/SSH 配置")
    lines.append("- **SSH 密钥**：`C:\\Users\\fyjxm\\.ssh\\id_ed25519`（已添加到 GitHub）")
    lines.append("- **SSH config**：`C:\\Users\\fyjxm\\.ssh\\config`（已配置 github.com）")
    lines.append("- **Git 用户**：fyjxm / 744752478@qq.com")
    lines.append("- 必须用 Git 自带的 SSH，PowerShell 中执行：")
    lines.append("  ```")
    lines.append('  $env:GIT_SSH="C:\\Program Files\\Git\\usr\\bin\\ssh.exe"')
    lines.append("  ```")
    lines.append("- **SSH 已测试通过**：`Hi fyjxm! You've successfully authenticated`")
    
    content = "\n".join(lines)
    
    with open(target, "w", encoding="utf-8") as f:
        f.write(content)
    
    print(f"成功创建: {target}")
    print("下次新建 Cline 对话时，会自动加载技能手册！")

if __name__ == "__main__":
    main()
