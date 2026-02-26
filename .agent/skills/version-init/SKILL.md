---
name: version-init
description: 新版本初始化 — 阶段0一键创建目录结构、更新 OVERVIEW.md、生成版本回顾模板
---

# 新版本初始化

> 适用角色: B（阶段0版本回顾时执行）
> 触发时机: 启动新版本开发（如 V4→V5）

## 执行步骤

### 第 1 步：创建版本目录

```bash
# 将 N 替换为实际版本号
N=5
cd ~/文档/GitHub/ArbiFlow

mkdir -p .ai/reviews/v${N}
mkdir -p .ai/tests/plans
mkdir -p .ai/tests/results/v${N}
mkdir -p .ai/tests/reports/v${N}

echo "✅ V${N} 目录已创建"
```

### 第 2 步：归档上一版本交接文件

```bash
PREV=$((N-1))
mv .ai/reviews/v${PREV}/context-handover-*.md .ai/archive/ 2>/dev/null
echo "✅ V${PREV} 交接文件已归档"
```

### 第 3 步：更新 OVERVIEW.md

在 OVERVIEW.md 中更新以下字段：
- `当前版本` → `V${N}`
- `当前阶段` → `阶段0 - 版本回顾`
- `近期变更` → 清空旧内容，写入 `V${N} 开发启动`

### 第 4 步：执行 metrics-collector

调用 `metrics-collector` skill 采集上一版本的指标快照，存为 `.ai/product/v${PREV}-metrics.md`。

### 第 5 步：生成版本回顾模板

创建 `.ai/product/v${PREV}-retrospective.md`：

```markdown
# V${PREV} 版本回顾

## 效率指标
（粘贴 metrics-collector 输出）

## 流程改进点
- 哪些阶段耗时最长？
- 哪些 review 发现可以提前预防？
- 任务拆分粒度是否合适？

## 带入下一版本的教训
1. ...
2. ...

## CLAUDE.md 更新建议
- 是否需要新增/修改规则？
- 是否需要新增/修改 skill？
```

## 完成标志

- [ ] 版本子目录已创建
- [ ] 上一版本交接文件已归档
- [ ] OVERVIEW.md 已更新版本号
- [ ] 上一版本指标快照已保存
- [ ] 版本回顾模板已生成
