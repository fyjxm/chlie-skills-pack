# 🧠 AI Skills Pack - 让 AI 真正了解你的电脑！

> **🔥 告别重复说明！让 Cline/Cursor/Copilot 每次对话自动了解你的系统能力**
>
> **💡 省Token神器！AI 知道你有 Python 库，就不会傻傻传文件了**
>
> **🚀 一次配置，所有工作区永久生效！**

[![GitHub stars](https://img.shields.io/badge/AI-Skills%20Pack-blue)](https://github.com/fyjxm/cline-skills-pack)
[![Platform](https://img.shields.io/badge/platform-Cline%20%7C%20Cursor%20%7C%20Copilot-green)]()
[![Install](https://img.shields.io/badge/install-1--click%20setup-orange)]()

---

## 🤔 你是不是也遇到过这些问题？

| 问题 | 后果 |
|------|------|
| ❌ AI 不知道你有 Python 库，非要你把图片传给它 | **浪费大量 Token** |
| ❌ 每次换工作区都要重新配置 `.clinerules` | **重复劳动** |
| ❌ AI 不知道你的 Git 配置，每次都要手动说明 | **效率低下** |
| ❌ AI 不知道你有 OCR，非要一张张看图 | **Token 烧得飞快** |

**本技能包一次性解决所有问题！**

---

## 📋 解决的问题

每次新建 Cline 对话时，AI 都不知道你的电脑上装了什么工具、有什么能力。导致：

- ❌ AI 不知道你有 Python 库，非要传文件给它处理
- ❌ 每次换工作区都要重新配置 `.clinerules`
- ❌ 浪费大量 token 在重复说明环境上

**本技能包通过 Roo Cline 的 Custom Instructions 机制，让 AI 每次对话自动先读取技能手册，了解你的系统能力！**

---

## 🎯 原理

```
VS Code settings.json
  └── roo-cline.customInstructions  ← 全局配置，所有工作区生效
        └── 指令：每次对话先读取技能手册
              └── .cline_skills_manual.md  ← 你的系统能力清单
```

Roo Cline 的 `customInstructions` 是**全局配置**，存放在 VS Code 的 `settings.json` 中，**所有工作区共享**，新建对话自动加载。

---

## 🚀 快速安装（30秒）

### 方式一：一键安装（推荐）

1. 下载本仓库
2. 双击运行 `install.bat`
3. 重启 VS Code
4. 新建 Cline 对话 → 自动生效！🎉

### 方式二：手动安装

1. 将 `.cline_skills_manual.md` 复制到 `C:\Users\你的用户名\`
2. 打开 VS Code 设置（`Ctrl + ,`）
3. 搜索 `roo-cline` → 找到 `Custom Instructions`
4. 粘贴以下内容：

```markdown
## 【必须执行】每次对话第一步：读取技能手册
在回答用户任何问题之前，必须先执行：
`read_file` 读取 `C:\Users\你的用户名\.cline_skills_manual.md`
了解系统已安装的工具和最佳实践，根据任务类型选择最优工具（省token优先）。

## 省Token原则
- 能本地处理的绝不传文件给AI
- 优先使用 Python 库本地处理
- 只给AI传精简后的文本结果

## 硬性规定
- **.NET SDK 未安装**：遇到 C# 或 .NET 相关任务，提示用户安装 .NET SDK
- **npm PowerShell 执行策略**：先检查 `Get-ExecutionPolicy`，如需管理员权限则提示用户

## Git/SSH 配置
- **SSH 密钥**：`C:\Users\你的用户名\.ssh\id_ed25519`（已添加到 GitHub）
- **SSH config**：`C:\Users\你的用户名\.ssh\config`（已配置 github.com）
- **Git 用户**：你的用户名 / 你的邮箱
- 必须用 Git 自带的 SSH，PowerShell 中执行：`$env:GIT_SSH="C:\Program Files\Git\usr\bin\ssh.exe"`
```

5. 重启 VS Code → 完成！🎉

---

## 📁 文件结构及用途

```
cline-skills-all/
│
├── 📄 .cline_skills_manual.md    ← ★★★ 核心文件：技能手册
│     用途：AI 每次对话读取这个文件，了解你的系统能力
│     位置：必须放在 C:\Users\你的用户名\ 下才能生效
│     修改后：需重新复制到 C 盘
│
├── 📄 .clinerules                ← 项目级规则（可选）
│     用途：告诉 AI 当前项目的特殊规则
│     注意：放在工作区根目录才生效
│
├── 📄 .cline_init.py             ← 初始化脚本（已废弃）
│     用途：之前尝试用 Python 自动配置的方案
│     状态：不再使用，可删除
│
├── 📄 README.md                  ← GitHub 项目介绍页
│     用途：别人在 GitHub 上看到项目时的说明文档
│
├── 📄 install.bat                ← 一键安装脚本
│     用途：别人下载后双击运行，自动配置
│
├── 📄 uninstall.bat              ← 卸载脚本
│     用途：一键移除配置
│
├── 📄 template_settings.json     ← 配置模板
│     用途：给别人手动配置时参考
│
├── 📄 .gitignore                 ← Git 忽略规则
│     用途：提交代码时忽略临时文件
│
└── 📁 docs\                      ← 说明文档
    ├── HOW_IT_WORKS.md           ← 原理说明
    ├── CUSTOMIZE.md              ← 自定义指南
    ├── TROUBLESHOOTING.md        ← 常见问题
    ├── COMPATIBILITY.md          ← 兼容性说明
    └── VS_CURSOR_RULES.md        ← 与 Cursor 对比
```

### 你日常只需要关注两个文件

| 文件 | 什么时候用 |
|------|-----------|
| **`.cline_skills_manual.md`** | 修改你的系统技能（加新库、改配置） |
| **`README.md`** | 更新 GitHub 项目介绍 |

其他文件（install.bat、docs 等）是给别人用的，你不用管。

---

## ✏️ 自定义技能手册

编辑 `.cline_skills_manual.md`，填入你的系统信息：

- **已安装的 Python 库**：pillow、openpyxl、pypdf2 等
- **系统环境**：Python 版本、Node.js 版本、Git 配置
- **常用工作流**：封面图制作、PDF处理、Excel分析等
- **省Token策略**：什么场景用什么工具最省

详见 [CUSTOMIZE.md](docs/CUSTOMIZE.md)

---

## ✅ 验证是否生效

新建 Cline 对话后，看 AI 的第一句话：

```
Cline read 1 file:
C:/Users/你的用户名/.cline_skills_manual.md · lines 1-163
```

如果看到这个，说明配置成功！🎉

---

## 🔄 与 .clinerules 的关系

| 特性 | `.clinerules` | `customInstructions`（本方案） |
|------|--------------|-------------------------------|
| 作用范围 | 单个工作区 | **全局所有工作区** |
| 配置位置 | 项目根目录 | VS Code settings.json |
| 自动生效 | ❌ 需手动创建 | ✅ 一次配置永久生效 |
| 换工作区 | ❌ 需要重新创建 | ✅ 自动继承 |
| 适合场景 | 项目级特殊规则 | **系统级通用技能** |

**建议组合使用：**
- `customInstructions` → 系统级技能（Python库、Git配置、省Token原则）
- `.clinerules` → 项目级规则（代码风格、构建命令）

---

## 📜 开源协议

MIT License

---

## ⭐ 支持

如果这个项目对你有帮助，请给个 Star ⭐
