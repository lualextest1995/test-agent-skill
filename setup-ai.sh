#!/bin/bash

# ╔══════════════════════════════════════╗
# ║         AI Tools Setup Script        ║
# ╚══════════════════════════════════════╝

CLAUDE_SKILLS=".claude/skills"

print_menu() {
  echo ""
  echo "╔══════════════════════════════════════╗"
  echo "║         AI Tools Setup Script        ║"
  echo "╠══════════════════════════════════════╣"
  echo "║  選擇要適配的 AI 工具（可複選）        ║"
  echo "║                                      ║"
  echo "║  1) Codex                            ║"
  echo "║  2) Copilot                          ║"
  echo "║  3) Gemini                           ║"
  echo "║  4) 全部                             ║"
  echo "║  0) 離開                             ║"
  echo "╚══════════════════════════════════════╝"
  echo ""
  echo -n "請輸入選項（例如 1 2 或 4）："
}

setup_codex() {
  echo ""
  echo "▶ 設定 Codex..."
  cp CLAUDE.md AGENTS.md
  echo "  ✓ CLAUDE.md → AGENTS.md"
  mkdir -p .agents/skills
  cp -r $CLAUDE_SKILLS/. .agents/skills/
  echo "  ✓ .claude/skills/ → .agents/skills/"
}

setup_copilot() {
  echo ""
  echo "▶ 設定 Copilot..."
  mkdir -p .github/skills
  cp CLAUDE.md .github/copilot-instructions.md
  echo "  ✓ CLAUDE.md → .github/copilot-instructions.md"
  cp -r $CLAUDE_SKILLS/. .github/skills/
  echo "  ✓ .claude/skills/ → .github/skills/"
}

setup_gemini() {
  echo ""
  echo "▶ 設定 Gemini..."
  cp CLAUDE.md GEMINI.md
  echo "  ✓ CLAUDE.md → GEMINI.md"
  mkdir -p .agents/skills
  cp -r $CLAUDE_SKILLS/. .agents/skills/
  echo "  ✓ .claude/skills/ → .agents/skills/"
}

run_setup() {
  local choices=$1
  local done=false

  for choice in $choices; do
    case $choice in
      1) setup_codex; done=true ;;
      2) setup_copilot; done=true ;;
      3) setup_gemini; done=true ;;
      4)
        setup_codex
        setup_copilot
        setup_gemini
        done=true
        ;;
      0)
        echo ""
        echo "離開。"
        exit 0
        ;;
      *)
        echo "  ⚠ 無效選項：$choice，跳過"
        ;;
    esac
  done

  if [ "$done" = true ]; then
    echo ""
    echo "╔══════════════════════════════════════╗"
    echo "║           ✓ 設定完成                 ║"
    echo "╚══════════════════════════════════════╝"
  fi
}

# 檢查 CLAUDE.md 存在
if [ ! -f "CLAUDE.md" ]; then
  echo "❌ 找不到 CLAUDE.md，請在專案根目錄執行此 script"
  exit 1
fi

# 檢查 .claude/skills 存在
if [ ! -d "$CLAUDE_SKILLS" ]; then
  echo "❌ 找不到 $CLAUDE_SKILLS，請確認 skill 資料夾存在"
  exit 1
fi

print_menu
read -r input
run_setup "$input"