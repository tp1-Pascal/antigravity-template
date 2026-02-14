#!/bin/bash
# ============================================================
# AI 多模型协作项目初始化脚本
# 用法: 在新项目根目录下运行 bash init-ai-workspace.sh
# ============================================================

set -e

echo "🚀 初始化 AI 协作工作区..."

# 获取脚本所在目录（模板文件应该和脚本放在一起）
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 创建目录结构
mkdir -p .ai/task-cards
mkdir -p .ai/api-contracts
mkdir -p .antigravity
mkdir -p tests

echo "📁 目录结构已创建:"
echo "    .ai/task-cards/"
echo "    .ai/api-contracts/"
echo "    .antigravity/"
echo "    tests/"

# 复制模板文件
cp_template() {
    local src="$1"
    local dest="$2"
    if [ -f "$SCRIPT_DIR/$src" ]; then
        cp "$SCRIPT_DIR/$src" "$dest"
        echo "📄 已复制: $dest"
    else
        echo "⚠️  未找到 $src 模板，请手动创建"
    fi
}

cp_template "project-brief.md" ".ai/project-brief.md"
cp_template "task-card-template.md" ".ai/task-cards/_TEMPLATE.md"
cp_template "ai-collaboration-rules.md" ".antigravity/rules.md"
cp_template "ai-collaboration-rules.md" "CLAUDE.md"
cp_template "model-roster .md" ".ai/model-roster.md"

# 创建占位文件
touch .ai/product-spec.md
touch .ai/tech-architecture.md
touch .ai/api-contracts/interfaces.md
touch .ai/review-log.md
touch OVERVIEW.md

echo ""
echo "✅ AI 协作工作区初始化完成！"
echo ""
echo "下一步:"
echo "  1. 编辑 .ai/project-brief.md，填写你的项目信息"
echo "  2. 打开 Antigravity，发送: \"请阅读 CLAUDE.md 和 .ai/project-brief.md，以产品经理角色分析需求\""
echo ""
