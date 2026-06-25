# 🔧 原理详解

## 问题

Cline/Roo Cline 每次新建对话时，AI 对你的电脑环境一无所知：
- 不知道你装了什么 Python 库
- 不知道你的 Git 配置
- 不知道你的系统路径
- 每次都要重新说明

## 传统方案：.clinerules

在每个工作区根目录放 `.clinerules` 文件，告诉 AI 规则。

**缺点：**
- 每个工作区都要手动创建
- 换工作区就失效
- 内容重复维护

## 本方案：Custom Instructions

Roo Cline 提供了 `customInstructions` 配置项，存放在 VS Code 的 `settings.json` 中。

### 配置位置

```
VS Code settings.json
  ↓
roo-cline.customInstructions  ← 全局配置
  ↓
每次新建对话自动注入到系统提示
  ↓
AI 看到指令 → 先读取技能手册
  ↓
了解系统能力 → 选择最优工具
```

### 数据流

```
用户新建对话
    ↓
Cline 加载系统提示（含 customInstructions）
    ↓
AI 看到："每次对话第一步：读取技能手册"
    ↓
AI 执行 read_file 读取 .cline_skills_manual.md
    ↓
AI 了解系统能力（Python库、Git配置、省Token原则）
    ↓
AI 开始回答用户问题
```

### 为什么是全局的？

`settings.json` 是 VS Code 的全局配置文件，**所有工作区共享**。所以配置一次，所有工作区都生效。

### 兼容性

| Cline 版本 | 配置项 | 是否支持 |
|------------|--------|---------|
| Roo Cline | `roo-cline.customInstructions` | ✅ |
| 原版 Cline | `cline.customInstructions` | ✅（需确认配置名） |
| Claude Dev | 类似机制 | ⚠️ 需适配 |

---

## 与 .clinerules 对比

| 维度 | .clinerules | customInstructions |
|------|------------|-------------------|
| 作用域 | 工作区级 | **全局级** |
| 配置方式 | 创建文件 | VS Code 设置 |
| 换工作区 | 需重新创建 | **自动继承** |
| 维护成本 | 高（每个项目都要配） | 低（一次配置） |
| 适合场景 | 项目级规则 | **系统级技能** |
