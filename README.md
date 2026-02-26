# AI Multi-Model Collaboration Scaffold v3.2

> **基于 Google Antigravity 环境的多模型协作脚手架 v3.2**

## 🚀 一键初始化新项目

```bash
# 克隆脚手架仓库
git clone https://github.com/tp1-Pascal/antigravity-template.git
cd antigravity-template

# 一键创建新项目（自动生成完整目录、复制模板、初始化 Git）
bash start.sh MyProjectName ~/文档/GitHub/MyProjectName
```

完成后直接打开 Antigravity，告诉 AI：

```
请阅读 OVERVIEW.md 和 CLAUDE.md，我们开始阶段1（产品沟通）
```

## 📂 生成的项目结构

```
新项目/
├── CLAUDE.md                       ← AI 协作规则（15阶段流程 + 8角色）
├── OVERVIEW.md                     ← 项目状态仪表盘（填写项目信息即可）
├── .ai/
│   ├── doc-routing.md              ← 文档路由规则（输出存放规范）
│   ├── workflow-planner-rules.md   ← 工作流调度规则
│   ├── model-roster.md             ← 模型选型参考
│   ├── product/                    ← 产品文档（A 产出）
│   │   └── project-brief-template.md
│   ├── architecture/api-contracts/ ← 架构文档（B 产出）
│   ├── task-cards/                 ← 任务卡（C 产出）
│   │   └── _TEMPLATE.md
│   ├── reviews/v1/                 ← 审查记录（B 产出）
│   ├── tests/{plans,results,reports}/  ← 测试文档（E 产出）
│   └── archive/                    ← 旧版本归档
├── .agent/
│   ├── skills/                     ← 3 个内置 Skills
│   │   ├── pydantic-validator/     ← Pydantic 校验规范
│   │   ├── metrics-collector/      ← 项目指标自动采集
│   │   └── version-init/           ← 新版本一键初始化
│   └── workflows/                  ← 工作流定义（C 产出）
├── src/                            ← 源码目录
└── tests/                          ← 测试目录
```

## 🌟 核心特性

| 特性 | 说明 |
|------|------|
| **15阶段流程** | 从版本回顾到部署验证的完整闭环 |
| **8专业角色** | A/B/C/D-Dev/D-Senior/E-Plan/E-Exec |
| **快速导航表** | 各角色只读相关章节，减少上下文污染 |
| **文档路由** | 独立文件管理各角色输出存放路径 |
| **审查协议** | review文档异步沟通 + ≤5轮封顶 |
| **Bug修复闭环** | P0/P1/P2 分级搁置策略 |
| **分批读写** | 所有文件读写 ≤150行/次（默认规则） |
| **3个Skills** | Pydantic校验 / 指标采集 / 版本初始化 |

## 📋 开发流程概览

```mermaid
graph LR
    S0[阶段0 版本回顾] --> S1[阶段1 产品沟通]
    S1 --> S2[阶段2 架构设计+Review]
    S2 --> S3[阶段3 任务分解+Review]
    S3 --> S5[阶段5 执行工作流]
    S5 --> S6[阶段6 代码Review]
    S6 -->|循环| S5
    S6 -->|完成| S8[阶段8 测试+Bug修复]
    S8 --> S12[阶段12 部署验证]
    S12 -.->|下一版本| S0
```

## 🔄 版本历史

| 版本 | 变更 |
|------|------|
| v3.2 | 15阶段流程、8角色英文缩写、导航表、doc-routing、3 skills、start.sh |
| v2.1 | 星级模型标准、窗口轮次管理、精简规则 |
