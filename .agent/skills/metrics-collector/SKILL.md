---
name: metrics-collector
description: 项目指标采集 — 自动统计代码行数、测试覆盖率、用例数等量化指标
---

# 项目指标采集

> 适用角色: B（阶段0版本回顾时）
> 触发时机: 版本交付后统计，或人工要求时

## 采集命令

### 1. 代码行数统计

```bash
cd ~/文档/GitHub/ArbiFlow

echo "=== 源码统计 ==="
find src -name "*.py" | xargs wc -l | tail -1

echo "=== 测试代码统计 ==="
find tests -name "*.py" | xargs wc -l | tail -1

echo "=== 前端代码统计 ==="
find frontend -name "*.py" | xargs wc -l | tail -1
```

### 2. 测试用例数

```bash
echo "=== pytest 用例数 ==="
uv run pytest tests/ --collect-only -q 2>/dev/null | tail -1

echo "=== 测试计划用例数 ==="
grep -r "TC-" .ai/test-plans/ | grep -c "^\|"
```

### 3. 文档统计

```bash
echo "=== .ai 文档统计 ==="
find .ai -name "*.md" | wc -l
echo "=== 任务卡数量 ==="
ls .ai/task-cards/TASK-*.md 2>/dev/null | wc -l
echo "=== Review 轮次 ==="
find .ai -name "review-log-r*.md" | wc -l
```

## 输出格式

```markdown
# 📊 ArbiFlow vN 项目指标

| 指标 | 数值 |
|------|------|
| 源码行数 | XXX |
| 测试代码行数 | XXX |
| 前端代码行数 | XXX |
| pytest 用例数 | XXX |
| 测试计划用例数 | XXX |
| AI 协作文档数 | XXX |
| 任务卡总数 | XXX |
| Review 轮次 | XXX |
```

存放路径: `.ai/product/vN-metrics.md`
