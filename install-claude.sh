#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# Claude Code 一键安装脚本 — macOS 26 从零环境
# 用法: chmod +x install-claude.sh && ./install-claude.sh
# ============================================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

log()  { printf "${GREEN}[✓]${NC} %s\n" "$1"; }
warn() { printf "${YELLOW}[!]${NC} %s\n" "$1"; }
err()  { printf "${RED}[✗]${NC} %s\n" "$1"; exit 1; }

echo ""
echo "  ${BOLD}Claude Code 安装脚本${NC}"
echo "  适用于 macOS 26 从零环境"
echo ""

# ---- Step 1: Homebrew ----
if command -v brew &>/dev/null; then
  log "Homebrew 已安装: $(brew --version | head -1)"
else
  warn "Homebrew 未安装，正在安装..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" || err "Homebrew 安装失败"

  # Apple Silicon 机器需要配置 PATH
  if [[ "$(uname -m)" == "arm64" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
  log "Homebrew 安装完成"
fi

# ---- Step 2: Claude Code (官方独立二进制，零依赖) ----
if command -v claude &>/dev/null; then
  log "Claude Code 已安装: $(claude --version 2>/dev/null || echo 'unknown')"
else
  log "正在通过官方安装器安装 Claude Code..."
  curl -fsSL https://claude.ai/install.sh | bash || err "Claude Code 安装失败"
  log "Claude Code 安装完成"
fi

# ---- Step 3: 验证 ----
echo ""
echo "  ${BOLD}安装摘要${NC}"
echo "  ─────────────────────"
printf "  Homebrew   : %s\n" "$(brew --version 2>/dev/null | head -1 || echo '未安装')"
printf "  Claude Code: %s\n" "$(claude --version 2>/dev/null || echo '未安装')"
echo ""
log "全部完成。运行 ${BOLD}claude${NC} 开始使用。"
