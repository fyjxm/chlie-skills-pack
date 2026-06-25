# ⚔️ 本技能包 vs Cursor Rules

## Cursor Rules 是什么

Cursor 是一个 AI 优先的独立 IDE（不是 VS Code 插件）。它的 **Rules for AI** 功能让用户可以自定义 AI 行为规则。

社区有很多人分享 Cursor Rules 模板，比如：
- `.cursorrules` 文件（项目级）
- Cursor 设置中的 Rules（全局级）

---

## 核心区别

| 维度 | Cursor Rules | 本技能包 |
|------|-------------|---------|
| **平台** | 仅 Cursor IDE | **跨平台**（Cline/Cursor/Copilot 等） |
| **配置方式** | Cursor 专属格式 | **标准 VS Code settings.json** |
| **技能手册** | 写在规则里 | **独立 .md 文件**，AI 读取 |
| **安装方式** | 手动复制粘贴 | **一键安装脚本** |
| **省Token** | 无专门策略 | **内置省Token方法论** |
| **生态** | 已有社区模板 | **空白市场** |

---

## 为什么本技能包有优势

### 1. 跨平台

Cursor Rules 只能在 Cursor 上用。而本技能包：

```
VS Code + Roo Cline  → ✅
VS Code + Cline      → ✅
VS Code + Copilot    → ✅
VS Code + Continue   → ✅
Cursor               → ✅（手动配置 Rules）
Windsurf             → ✅（手动配置 Rules）
```

### 2. 技能手册独立

Cursor Rules 是把所有内容写在规则里，规则会变得很长。

本技能包是：
```
customInstructions（简短）→ 告诉 AI 去读文件
.cline_skills_manual.md（详细）→ 系统能力清单
```

**好处：** 技能手册可以随时更新，不需要改配置。

### 3. 省Token策略

Cursor Rules 没有专门的省Token设计。本技能包内置：
- PDF → pypdf2 提取（省90%）
- 图片 → OCR 识别（省95%）
- Excel → openpyxl 处理（省99%）

---

## 可以结合使用

**最佳实践：**

```
Cursor Rules（项目级规则）
  + 代码风格、框架约定
  + 构建命令、测试规范

本技能包（系统级技能）
  + Python 库能力
  + Git/SSH 配置
  + 省Token策略
  + 常用脚本模板
```

两者不冲突，互补使用效果更好！

---

## 市场定位

| 产品 | 定位 | 价格 |
|------|------|------|
| Cursor Rules 模板 | Cursor 用户专用 | 免费/付费 |
| **本技能包** | **跨平台通用** | **空白市场** |
| .clinerules 合集 | Cline 用户专用 | 免费 |

**结论：不是竞争关系，而是互补。本技能包填补了"跨平台系统级技能配置"这个空白。**
