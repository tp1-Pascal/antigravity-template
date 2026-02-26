# AI Multi-Model Collaboration Scaffold v3.2

> **基于 Google Antigravity 环境的多模型协作脚手架 v3.2**

## 🌟 核心理念

模拟一个完整的人类开发团队，将复杂任务拆解为 **15 阶段**开发流程，
由 8 个专业角色（A/B/C/D-Dev/D-Senior/E-Plan/E-Exec）分工协作。

## 🚀 快速开始

### 方式一：使用 GitHub 模板（推荐）

点击 **"Use this template"** → Clone 到本地 → 修改 OVERVIEW.md 中的项目信息。

### 方式二：手动复制

```bash
# 复制到新项目
cp -r /path/to/this-repo/* /path/to/new-project/
# 修改 OVERVIEW.md 和 CLAUDE.md 中的项目信息
```

## 📂 文件清单

| 文件 | 说明 |
|------|------|
| `CLAUDE.md` | AI 协作规则 v3.2（15阶段流程 + 8角色 + 导航表） |
| `OVERVIEW.md` | 项目状态仪表盘模板 |
| `.ai/doc-routing.md` | 文档路由规则（各角色输出存放规范） |
| `.ai/workflow-planner-rules.md` | 工作流调度规则 |
| `.ai/product/project-brief-template.md` | 项目启动书模板 |
| `.ai/task-cards/_TEMPLATE.md` | 任务卡模板 |
| `.ai/model-roster.md` | 模型选型与配额策略 |
| `.agent/skills/pydantic-validator/` | Pydantic 校验规范 |
| `.agent/skills/metrics-collector/` | 项目指标自动采集 |
| `.agent/skills/version-init/` | 新版本一键初始化 |

## ✨ v3.2 升级内容（vs v2.1）

- **15阶段流程**（原6步线性 → 含版本回顾/全局集成审查/回归测试/部署验证）
- **8角色体系**（D-Dev/D-Senior/E-Plan/E-Exec 英文缩写）
- **快速导航表**（各角色只读相关章节，减少上下文污染）
- **审查协作协议**（review文档异步沟通 + ≤5轮封顶）
- **Bug修复闭环**（P0/P1/P2分级搁置策略）
- **文档路由规则**（独立文件管理输出存放规范）
- **3个Skills**（Pydantic校验/指标采集/新版本初始化）
- **分批读写默认规则**（获取和写入均≤150行/次）
