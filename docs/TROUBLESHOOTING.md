# 🔧 常见问题

---

## Q1: 安装后 AI 没有自动读取技能手册

**现象：** 新建对话后，AI 直接问问题，没有先读取技能手册。

**原因：**
1. `customInstructions` 配置名可能不对
2. 配置未正确写入 settings.json
3. 需要重启 VS Code

**解决方法：**

### 1. 检查配置是否写入

打开 VS Code 设置（`Ctrl + ,`），搜索 `roo-cline`，看是否有 `Custom Instructions` 选项。

或者直接查看 settings.json：

```bash
notepad %APPDATA%\Code\User\settings.json
```

搜索 `roo-cline.customInstructions`，确认存在。

### 2. 确认配置名

不同版本的 Cline 配置名可能不同：

| 版本 | 配置名 |
|------|--------|
| Roo Cline | `roo-cline.customInstructions` |
| 原版 Cline | `cline.customInstructions` |
| Claude Dev | 可能不同 |

如果 `roo-cline` 不生效，试试 `cline.customInstructions`。

### 3. 重启 VS Code

修改 settings.json 后，必须重启 VS Code 才能生效。

---

## Q2: 技能手册文件不存在

**现象：** AI 报错说找不到 `.cline_skills_manual.md`

**原因：** 技能手册没有复制到用户目录。

**解决方法：**

```bash
# 手动复制
copy "D:\cline-skills-pack\.cline_skills_manual.md" "%USERPROFILE%\.cline_skills_manual.md"
```

或者重新运行 `install.bat`。

---

## Q3: 安装脚本报错

**现象：** 运行 `install.bat` 时出现错误。

**常见原因：**

### 1. VS Code 未安装

确认 VS Code 已安装并至少运行过一次。

### 2. 路径包含中文

确保 `settings.json` 路径正确：
```
%APPDATA%\Code\User\settings.json
```

### 3. 权限不足

右键 → 以管理员身份运行。

---

## Q4: 配置被 VS Code 覆盖

**现象：** 修改 settings.json 后，下次打开 VS Code 配置被重置。

**原因：** VS Code 的 settings.json 格式错误（如缺少逗号、花括号不匹配）。

**解决方法：**

1. 恢复备份：
```bash
copy "%APPDATA%\Code\User\settings.json.backup" "%APPDATA%\Code\User\settings.json"
```

2. 使用 JSON 验证工具检查格式。

---

## Q5: 只想对特定工作区生效

**现象：** 不想让技能手册在所有工作区生效。

**解决方法：**

使用 `.clinerules` 代替 `customInstructions`：

1. 删除 `customInstructions` 配置
2. 在需要的工作区根目录创建 `.clinerules` 文件
3. 内容：

```markdown
## 【必须执行】每次对话第一步：读取技能手册
在回答用户任何问题之前，必须先执行：
`read_file` 读取 `C:\Users\你的用户名\.cline_skills_manual.md`
```

---

## Q6: 如何验证配置是否生效？

新建 Cline 对话，看 AI 的第一句话是否包含：

```
Cline read 1 file:
C:/Users/你的用户名/.cline_skills_manual.md
```

如果看到这个，说明配置成功！

---

## Q7: 安装脚本中的 PowerShell 命令报错

**现象：** `install.bat` 执行到 PowerShell 部分时报错。

**原因：** PowerShell 执行策略限制。

**解决方法：**

1. 以管理员身份运行 PowerShell
2. 执行：
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```
3. 重新运行 `install.bat`

---

## Q8: 技能手册内容太多，AI 读不完

**现象：** AI 读取技能手册时被截断。

**解决方法：**

精简技能手册内容：
- 只保留你常用的库和工具
- 删除不常用的部分
- 保持文件在 200 行以内
