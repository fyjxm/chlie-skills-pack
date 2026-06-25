# ✏️ 如何自定义技能手册

技能手册 `.cline_skills_manual.md` 是 AI 了解你系统能力的核心文件。你需要根据自己的环境修改它。

---

## 1. 修改 Python 库列表

打开 `.cline_skills_manual.md`，找到 `已安装的 Python 库` 部分：

```markdown
### 图片处理
| 库 | 用途 | 省Token策略 |
|----|------|------------|
| **pillow** | 图片生成、编辑、封面制作 | 本地生成，不消耗token |
```

**操作：**
- 删除你没有安装的库
- 添加你实际安装的库
- 更新版本号

### 查看你安装了哪些 Python 库

打开终端执行：

```bash
pip list
```

或者只查特定库：

```bash
pip list --format=columns | findstr pillow
```

---

## 2. 修改系统环境

找到 `系统环境` 部分：

```markdown
| 工具 | 版本/状态 |
|------|----------|
| Python | ✅ 已安装 |
| Node.js | ✅ 已安装 |
```

**操作：**
- 删除你没有的工具
- 添加你特有的工具（如 Docker、Java、Go 等）
- 更新版本信息

### 查看版本命令

```bash
python --version
node --version
npm --version
git --version
dotnet --version
```

---

## 3. 修改 Git/SSH 配置

在 `customInstructions` 中更新你的 Git 信息：

```markdown
## Git/SSH 配置
- **SSH 密钥**：`C:\Users\你的用户名\.ssh\id_ed25519`
- **Git 用户**：你的用户名 / 你的邮箱
```

---

## 4. 添加你的专属工作流

在 `任务 → 最优工具映射` 部分添加你常用的工作流：

```markdown
### 你的专属任务
```
任务: 描述你的任务
工具: 用什么工具
流程: 具体步骤
省token: 能省多少
```
```

---

## 5. 添加常用脚本模板

在 `常用脚本模板` 部分添加你经常用的代码片段，这样 AI 可以直接复用。

---

## 完整示例

以下是一个自媒体创作者的自定义示例：

```markdown
# 🛠️ 系统技能手册

## 1. 📦 已安装的 Python 库

### 图片处理
| 库 | 用途 |
|----|------|
| pillow | 封面图制作 |
| qrcode | 二维码生成 |

### 视频处理
| 库 | 用途 |
|----|------|
| moviepy | 视频剪辑 |
| yt-dlp | 视频下载 |

## 2. ⚙️ 系统环境

| 工具 | 版本 |
|------|------|
| Python | 3.12 |
| FFmpeg | 6.0 |
| OBS Studio | 30.0 |

## 3. 🎯 常用工作流

### 短视频制作
1. yt-dlp 下载素材
2. moviepy 剪辑拼接
3. pillow 生成封面
4. AI 写文案
```
