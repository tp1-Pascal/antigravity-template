# Antigravity Coding Rules v2.1 (Template)

> **Build software with a team of specialized AI agents.**
> **基于 Google Antigravity 环境的多模型协作规范 v2.1**

## 🌟 核心理念
我们不依赖单一的"超级模型"，而是模拟一个人类开发团队。我们将复杂任务拆解，由最合适的模型角色分工协作。本规范通过**星级能力标准**和**严格的窗口管理**，在 Antigravity 环境下实现高效、低成本的 AI 开发。

## 🚀 快速开始

### 方式一：使用 GitHub 模板（推荐）
点击仓库右上角的 **"Use this template"** 按钮，创建一个新仓库。然后 Clone 到本地：

```bash
git clone https://github.com/your-username/your-new-project.git
cd your-new-project
bash init-ai-workspace.sh
```

### 方式二：手动初始化
在任意项目根目录下：

```bash
# 下载初始化脚本
curl -O https://raw.githubusercontent.com/your-username/Antigravity-Rules/main/init-ai-workspace.sh
# 运行初始化
bash init-ai-workspace.sh
```

---

## 📂 包含文件
- **`ai-collaboration-rules.md`**: 核心协作规则（已配置为 `.antigravity/rules.md` 和 `CLAUDE.md`）
- **`project-brief.md`**: 项目启动书模板
- **`task-card-template.md`**: 标准开发任务卡模板
- **`model-roster.md`**: 模型选型与配额策略
- **`init-ai-workspace.sh`**: 工作区初始化脚本

## ✨ v2.1 新特性
- **星级模型标准**：不再硬编码模型名称，而是定义 Role A/B/C/D 的星级能力要求。
- **窗口轮次管理**：明确的角色窗口阈值（如架构师 10 轮重开），防止上下文污染。
- **用户主导切换**：AI 会主动提示 "已达阈值"，由用户决定是否切换窗口。
- **精简规则体积**：核心规则压缩至 ~150 行，节省 Token 消耗。

## 🔄 工作流速览

```mermaid
graph TD
    User[用户: 填写 Project Brief] -->|输入| A[Role A: 产品经理]
    A -->|产出 Product Spec| B[Role B: 架构师]
    B -->|产出 Architecture & Interfaces| C[Role C: 分解师]
    C -->|产出 Task Cards| D[Role D: 开发者]
    D -->|产出 Code & Tests| Code[代码库]
    
    style A fill:#f9f,stroke:#333
    style B fill:#bbf,stroke:#333
    style C fill:#bfb,stroke:#333
    style D fill:#ff9,stroke:#333
```
