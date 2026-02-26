# 文档路由规则 — 各角色输出文档存放规范

> **版本**: v1.0 | **更新**: 2026-02-26
> **索引位置**: CLAUDE.md §4.5 引用本文件
> **用途**: 每个角色完成工作时，按本文件查找输出文档应存放的目录

---

## 全局文档（所有角色共享）

| 文档 | 存放路径 | 维护者 | 说明 |
|------|---------|--------|------|
| 协作规则 | 项目根目录 | `CLAUDE.md` | 各角色必读（按导航表选择章节） |
| 项目仪表盘 | 项目根目录 | `OVERVIEW.md` | 所有角色完成工作后更新，≤150行 |
| 模型花名册 | `.ai/` | `model-roster.md` | B 维护，A/B/C 按需查阅 |
| 文档路由规则 | `.ai/` | `doc-routing.md`（本文件） | 各角色生成交接提示词时查阅 |

## 产品文档（A 产出）

| 文档 | 存放路径 | 命名规范 |
|------|---------|---------|
| 项目概要 | `.ai/product/` | `project-brief.md` |
| 产品需求规格 | `.ai/product/` | `product-spec.md` 或 `vN-product-spec.md` |
| 产品评审 | `.ai/product/` | `product-review.md` |

## 架构文档（B 产出）

| 文档 | 存放路径 | 命名规范 |
|------|---------|---------|
| 技术架构 | `.ai/architecture/` | `tech-architecture.md` 或 `vN-tech-architecture.md` |
| 接口定义 | `.ai/architecture/api-contracts/` | `interfaces.md` 或 `vN-interfaces.md` |

## 审查记录（B 产出）

| 文档 | 存放路径 | 命名规范 | 上限 |
|------|---------|---------|------|
| 审查索引 | `.ai/reviews/` | `index.md` | ≤50行 |
| 审查详情 | `.ai/reviews/vN/` | `review-log-rX.md` | ≤200行/文件 |
| 阶段交接提示词 | `.ai/reviews/vN/` | `context-handover-[角色]-[日期].md` | — |

## 任务卡（C 产出）

| 文档 | 存放路径 | 命名规范 |
|------|---------|---------|
| 任务卡 | `.ai/task-cards/` | `TASK-XXX-标题.md` 或 `TASK-XXX.md` |
| 任务索引 | `.ai/task-cards/` | `vN-task-index.md` |
| 工作流调度规则 | `.ai/` | `workflow-planner-rules.md` |

## 工作流定义（C 产出）

| 文档 | 存放路径 | 命名规范 |
|------|---------|---------|
| 开发工作流 | `.agent/workflows/` | `dev-batch{N}.md` 或 `dev-vN-batch{N}.md` |
| 测试工作流 | `.agent/workflows/` | `test-vN-batch{N}.md` |
| 修复工作流 | `.agent/workflows/` | `dev-vN-fix.md` |

## 代码与测试（D-Dev / D-Senior 产出）

| 文档 | 存放路径 | 命名规范 |
|------|---------|---------|
| 源码 | `src/` 下对应模块 | 英文 `snake_case.py`（见 CLAUDE.md §6） |
| 测试代码 | `tests/` 下同构目录 | `test_模块名.py` |
| 任务卡回填 | `.ai/task-cards/` | 原卡更新状态为 DONE |

## 测试文档（E-Plan / E-Exec 产出）

| 文档 | 存放路径 | 命名规范 | 上限 |
|------|---------|---------|------|
| 测试索引 | `.ai/tests/` | `index.md` | ≤50行 |
| 测试总计划 | `.ai/tests/plans/` | `vN-master-plan.md` | — |
| 测试用例 | `.ai/tests/plans/` | `TC-批次-主题.md` | — |
| 测试执行结果 | `.ai/tests/results/vN/` | `vN-B{N}-results.md` | ≤200行 |
| 测试报告 | `.ai/tests/reports/vN/` | `test-log-roundN.md` | ≤200行/文件 |
| 测试汇总报告 | `.ai/tests/reports/vN/` | `vN-test-report.md` | — |

## 版本迭代规则

### 新版本目录初始化

每次启动新版本开发时（阶段0），由 B 执行以下命令**一次性创建**所有版本目录：

```bash
# 用法：将 N 替换为实际版本号（如 5、6、7…）
N=5
mkdir -p .ai/reviews/v${N}
mkdir -p .ai/tests/plans
mkdir -p .ai/tests/results/v${N}
mkdir -p .ai/tests/reports/v${N}
```

> 上述路径中所有 `vN` 均替换为实际版本号。架构文档、任务卡、工作流等目录为全版本共享，无需新建。

### 版本号使用规范

| 场景 | 规则 | 示例 |
|------|------|------|
| 多版本共存的文档 | 文件名加 `vN-` 前缀 | `v5-tech-architecture.md` |
| 单文件不断迭代 | 直接覆盖旧版，版本记录在文件头 | `product-spec.md`（文件内标注 v5.0） |
| review/test 记录 | 放到对应版本子目录 | `reviews/v5/review-log-r1.md` |
| review 轮次编号 | 每个版本**重新从 r1 开始** | v5 的第一轮审查 = `review-log-r1.md` |

### 上一版本归档

新版本启动后，将上一版本的 context-handover 文件移至 `.ai/archive/`：

```bash
mv .ai/reviews/v4/context-handover-*.md .ai/archive/
```

### 历史兼容

- V1-V4 已有文件保持原位不迁移
- V5+ 严格遵循上述规范

