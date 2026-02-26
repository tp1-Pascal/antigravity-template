#!/bin/bash
# ============================================================
# AI Multi-Model Collaboration Scaffold — 新项目初始化脚本
# 用法: bash start.sh [项目名称] [目标目录]
# 示例: bash start.sh MyTradingBot ~/文档/GitHub/MyTradingBot
# ============================================================

set -e

# ---- 参数处理 ----
PROJECT_NAME="${1:-MyProject}"
TARGET_DIR="${2:-./$PROJECT_NAME}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo "🚀 AI 协作脚手架初始化"
echo "   项目名称: $PROJECT_NAME"
echo "   目标目录: $TARGET_DIR"
echo ""

# ---- 检查目标目录 ----
if [ -d "$TARGET_DIR" ] && [ "$(ls -A "$TARGET_DIR" 2>/dev/null)" ]; then
    echo "⚠️  目标目录已存在且非空: $TARGET_DIR"
    read -p "   是否继续？(y/N): " confirm
    [ "$confirm" != "y" ] && echo "已取消" && exit 0
fi

# ---- 创建项目目录 ----
mkdir -p "$TARGET_DIR"
echo "📁 创建目录结构..."

# AI 协作目录
mkdir -p "$TARGET_DIR/.ai/product"
mkdir -p "$TARGET_DIR/.ai/architecture/api-contracts"
mkdir -p "$TARGET_DIR/.ai/task-cards"
mkdir -p "$TARGET_DIR/.ai/reviews/v1"
mkdir -p "$TARGET_DIR/.ai/tests/plans"
mkdir -p "$TARGET_DIR/.ai/tests/results/v1"
mkdir -p "$TARGET_DIR/.ai/tests/reports/v1"
mkdir -p "$TARGET_DIR/.ai/archive"

# Skills 和 Workflows
mkdir -p "$TARGET_DIR/.agent/skills/pydantic-validator"
mkdir -p "$TARGET_DIR/.agent/skills/metrics-collector"
mkdir -p "$TARGET_DIR/.agent/skills/version-init"
mkdir -p "$TARGET_DIR/.agent/workflows"

# 源码和测试（Python 项目标准结构）
mkdir -p "$TARGET_DIR/src"
mkdir -p "$TARGET_DIR/tests"

# ---- 复制模板文件 ----
echo "📝 复制模板文件..."

cp "$SCRIPT_DIR/CLAUDE.md" "$TARGET_DIR/CLAUDE.md"
cp "$SCRIPT_DIR/OVERVIEW.md" "$TARGET_DIR/OVERVIEW.md"
cp "$SCRIPT_DIR/.ai/doc-routing.md" "$TARGET_DIR/.ai/doc-routing.md"
cp "$SCRIPT_DIR/.ai/workflow-planner-rules.md" "$TARGET_DIR/.ai/workflow-planner-rules.md"

# 可选文件（如果存在则复制）
[ -f "$SCRIPT_DIR/.ai/model-roster.md" ] && cp "$SCRIPT_DIR/.ai/model-roster.md" "$TARGET_DIR/.ai/model-roster.md"
[ -f "$SCRIPT_DIR/.ai/product/project-brief-template.md" ] && cp "$SCRIPT_DIR/.ai/product/project-brief-template.md" "$TARGET_DIR/.ai/product/project-brief-template.md"
[ -f "$SCRIPT_DIR/.ai/task-cards/_TEMPLATE.md" ] && cp "$SCRIPT_DIR/.ai/task-cards/_TEMPLATE.md" "$TARGET_DIR/.ai/task-cards/_TEMPLATE.md"

# Skills
cp "$SCRIPT_DIR/.agent/skills/pydantic-validator/SKILL.md" "$TARGET_DIR/.agent/skills/pydantic-validator/SKILL.md"
cp "$SCRIPT_DIR/.agent/skills/metrics-collector/SKILL.md" "$TARGET_DIR/.agent/skills/metrics-collector/SKILL.md"
cp "$SCRIPT_DIR/.agent/skills/version-init/SKILL.md" "$TARGET_DIR/.agent/skills/version-init/SKILL.md"

# ---- 替换项目名称 ----
echo "✏️  替换项目名称..."

# OVERVIEW.md 中替换占位符
sed -i '' "s/\[项目名称\]/$PROJECT_NAME/g" "$TARGET_DIR/OVERVIEW.md" 2>/dev/null || true
sed -i '' "s/\[一句话描述\]/AI 协作开发项目/g" "$TARGET_DIR/OVERVIEW.md" 2>/dev/null || true

# metrics-collector 中替换项目路径
sed -i '' "s|~/文档/GitHub/ArbiFlow|$TARGET_DIR|g" "$TARGET_DIR/.agent/skills/metrics-collector/SKILL.md" 2>/dev/null || true

# version-init 中替换项目路径
sed -i '' "s|~/文档/GitHub/ArbiFlow|$TARGET_DIR|g" "$TARGET_DIR/.agent/skills/version-init/SKILL.md" 2>/dev/null || true

# ---- 生成 .gitignore ----
echo "📄 生成 .gitignore..."

cat > "$TARGET_DIR/.gitignore" << 'GITIGNORE'
# Python
__pycache__/
*.py[cod]
*.egg-info/
dist/
.venv/
.env

# IDE
.vscode/
.idea/

# OS
.DS_Store
Thumbs.db

# 备份
.backup-*/
GITIGNORE

# ---- 初始化 Git ----
echo "🔧 初始化 Git 仓库..."
cd "$TARGET_DIR"
if [ ! -d ".git" ]; then
    git init
    git add -A
    git commit -m "feat: 初始化 AI 协作项目 $PROJECT_NAME (scaffold v3.2)"
fi

# ---- 完成 ----
echo ""
echo "✅ 项目 $PROJECT_NAME 初始化完成！"
echo ""
echo "📂 目录结构:"
echo "   $TARGET_DIR/"
echo "   ├── CLAUDE.md              ← AI 协作规则 v3.2"
echo "   ├── OVERVIEW.md            ← 项目仪表盘（请填写项目信息）"
echo "   ├── .ai/                   ← AI 协作文档目录"
echo "   │   ├── doc-routing.md     ← 文档路由规则"
echo "   │   ├── product/           ← 产品文档"
echo "   │   ├── architecture/      ← 架构文档"
echo "   │   ├── task-cards/        ← 任务卡"
echo "   │   ├── reviews/v1/        ← 审查记录"
echo "   │   └── tests/             ← 测试文档"
echo "   ├── .agent/skills/         ← 3 个 Skills"
echo "   ├── src/                   ← 源码目录"
echo "   └── tests/                 ← 测试目录"
echo ""
echo "📌 下一步:"
echo "   1. 编辑 OVERVIEW.md — 填写项目信息和技术栈"
echo "   2. 编辑 CLAUDE.md  — 在文件头修改项目名称"
echo "   3. 打开 Antigravity → 开始阶段1（产品沟通）"
echo "   4. 告诉 AI: '请阅读 OVERVIEW.md 和 CLAUDE.md §1-§2，我们开始阶段1'"
echo ""
