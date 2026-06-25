# 🔄 兼容性分析

## 核心原理

本技能包的核心机制是 **VS Code 的 Custom Instructions（自定义指令）**，这是 VS Code 插件系统提供的标准功能。只要 AI 编程助手插件支持这个功能，就能用。

---

## 兼容列表

### ✅ 完全兼容

| 插件 | 配置项 | 说明 |
|------|--------|------|
| **Roo Cline** | `roo-cline.customInstructions` | ✅ 本方案已验证通过 |
| **Cline** | `cline.customInstructions` | ✅ 原版 Cline，配置名不同 |
| **Continue** | `continue.customInstructions` | ✅ 开源 AI 编程助手 |
| **GitHub Copilot** | `github.copilot.chat.customInstructions` | ✅ 官方支持 |

### ⚠️ 部分兼容

| 插件 | 说明 |
|------|------|
| **Cursor** | 有自己的 AI 规则系统，不是 VS Code 插件 |
| **Windsurf** | 类似 Cursor，独立 IDE |
| **Amazon Q Developer** | 支持类似功能，配置名不同 |

### ❌ 不兼容

| 工具 | 原因 |
|------|------|
| **ChatGPT** | 网页版，没有 VS Code 集成 |
| **Claude.ai** | 网页版 |
| **通义灵码** | 配置机制不同 |

---

## 各平台配置方法

### 1. Roo Cline（已验证 ✅）

```json
// settings.json
{
    "roo-cline.customInstructions": "你的指令"
}
```

### 2. 原版 Cline

```json
// settings.json
{
    "cline.customInstructions": "你的指令"
}
```

### 3. Continue

```json
// settings.json
{
    "continue.customInstructions": "你的指令"
}
```

### 4. GitHub Copilot

```json
// settings.json
{
    "github.copilot.chat.customInstructions": "你的指令"
}
```

### 5. Cursor

Cursor 不是 VS Code 插件，而是独立 IDE。配置方式不同：

1. 打开 Cursor Settings → General → Rules for AI
2. 粘贴指令内容
3. 保存即可

### 6. Windsurf

类似 Cursor，在设置中找 AI Rules 配置。

---

## 跨平台方案

如果你想让这个技能包在**所有 AI 工具**上生效，可以：

### 方案一：统一技能手册

把 `.cline_skills_manual.md` 作为**标准技能文档**，不管用什么 AI 工具，都先让它读这个文件。

### 方案二：浏览器插件

用浏览器 AI 插件（如 Monica、Sider）时，在插件的自定义指令中配置同样的内容。

### 方案三：Prompt 模板

把指令保存为 Prompt 模板，每次手动粘贴：

```
请先读取我的技能手册：C:\Users\用户名\.cline_skills_manual.md
```

---

## 总结

| 平台 | 是否支持 | 配置方式 |
|------|---------|---------|
| VS Code 插件（Roo Cline/Cline/Continue/Copilot） | ✅ | settings.json |
| Cursor | ✅ | 设置 → Rules for AI |
| Windsurf | ✅ | 设置 → AI Rules |
| 网页版 AI（ChatGPT/Claude） | ⚠️ | 手动粘贴 Prompt |
