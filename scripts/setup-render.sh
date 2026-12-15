#!/usr/bin/env bash
# 校样 proofsheet · 渲染层依赖安装
# 在包目录下建 .render/，装 puppeteer-core 与 Chromium（headless shell），
# 并写出 .render/env.sh（含 HALLMARK_PUPPETEER 与 CHROME_PATH）。
# 只写本包内的 .render/，不碰系统目录，不做全局安装。

set -euo pipefail
PKG="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RD="$PKG/.render"

command -v node >/dev/null || { echo "需要 Node.js 18+，未找到 node" >&2; exit 1; }
command -v npm >/dev/null || { echo "需要 npm，未找到 npm" >&2; exit 1; }

mkdir -p "$RD"
cd "$RD"
# 目录名以点开头，npm init 会把包名判为非法，直接写最小 manifest
[ -f package.json ] || printf '{"name":"proofsheet-render","private":true,"version":"0.0.0"}\n' > package.json

echo "[1/2] 安装 puppeteer-core 与 playwright（仅解析浏览器）…"
npm i --no-audit --no-fund puppeteer-core playwright >/dev/null

echo "[2/2] 下载 Chromium（约 130 MB，装到 .render/browsers）…"
PLAYWRIGHT_BROWSERS_PATH="$RD/browsers" npx playwright install chromium >/dev/null

BIN="$(find "$RD/browsers" -type f -name 'chrome-headless-shell' | head -1 || true)"
if [ -z "$BIN" ]; then
  BIN="$(find "$RD/browsers" -type f -name 'chrome' | head -1 || true)"
fi
if [ -z "$BIN" ]; then
  echo "Chromium 未落盘，请检查网络后重跑本脚本" >&2
  exit 1
fi

# sloplint-render 用 import() 动态加载 puppeteer-core，目录 import 在 ESM 下不可用，
# 必须给到入口文件；找不到再退回目录（老版本 puppeteer 的 main 走 CJS 时仍可用）。
PUPPETEER_ENTRY="$RD/node_modules/puppeteer-core/lib/puppeteer/puppeteer-core.js"
[ -f "$PUPPETEER_ENTRY" ] || PUPPETEER_ENTRY="$RD"

cat > "$RD/env.sh" <<EOF
# 由 scripts/setup-render.sh 生成
export HALLMARK_PUPPETEER="$PUPPETEER_ENTRY"
export CHROME_PATH="$BIN"
EOF

echo "完成。浏览器：$BIN"
echo "用法：scripts/render-check.sh demo/bakery-zh.html --genre modern-minimal"
