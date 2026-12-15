#!/usr/bin/env bash
# 校样 proofsheet · 带渲染层的检查
# 等价于 sloplint.mjs --render，但自动带上浏览器路径。
# 查找顺序：$PROOFSHEET_RENDER/env.sh → 包内 .render/env.sh
# 例：scripts/render-check.sh demo/bakery-zh.html --genre modern-minimal

set -euo pipefail
PKG="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# v3 起包根即引擎根；v2 及更早把引擎放在 engine/ 下。两种布局都支持。
if [ -f "$PKG/scripts/sloplint.mjs" ]; then LINT="$PKG/scripts/sloplint.mjs"
elif [ -f "$PKG/engine/scripts/sloplint.mjs" ]; then LINT="$PKG/engine/scripts/sloplint.mjs"
else echo "找不到 sloplint.mjs，包结构不完整" >&2; exit 2; fi

for DIR in "${PROOFSHEET_RENDER:-}" "$PKG/.render"; do
  if [ -n "$DIR" ] && [ -f "$DIR/env.sh" ]; then
    # shellcheck disable=SC1090
    . "$DIR/env.sh"
    exec node "$LINT" "$@" --render
  fi
done

echo "渲染层未安装。先跑：$PKG/scripts/setup-render.sh" >&2
echo "（已装在别处时，设 PROOFSHEET_RENDER 指向该目录）" >&2
exit 2
