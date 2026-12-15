# 变更记录

## v3.0 — 2026-12-14

目标：把"与原版的差距"从约 40% 拉到 100%，只保留一处必要代码修改。

### 纳入
- `references/` 全量：24 篇根级写作指导（226 KB）、50 篇主题牌、50 张主题配图、21 篇宏观结构、4 篇体裁口径。
- `scripts/` 全量：含 `install.mjs`、`install-hook.mjs`、`lint-hook.mjs` 与 4 个测试文件。
- `agents/openai.yaml`、原版 `SKILL.md`、`LICENSE`。

### 修改
- `scripts/theme.mjs`：`promptWords()` 增加 CJK 1–4 元组分词；`deal()` 的 slug 只取 ASCII token。2 个 hunk，+12 / -2 行。补丁见 `patches/0001-cjk-prompt-words.patch`，可 `patch -R` 还原。

### 新增
- `references/themes/` 四张中文主题：铅字、夜航、陶土、硫酸纸，均通过 `theme.mjs validate`。
- `docs/`：`SKILL-zh.md`、`gates-zh.md`（88 条全部对照，缺失 0）、`README-zh.md`、`UPSTREAM-DIFF.md`、`VERIFICATION.md`。
- `demo/bakery-zh.html`：静态 + 渲染双层 0 FAIL / 0 REFLEX / 0 WARN。
- `scripts/setup-render.sh`、`scripts/render-check.sh`：渲染层装配，兼容包根与 `engine/` 两种布局。

### 修复
- `setup-render.sh` 写出的 `env.sh` 中 `HALLMARK_PUPPETEER` 由目录改为 puppeteer-core 的 ESM 入口文件。ESM 不支持目录 `import()`，原写法会让 `--render` 直接抛错。
- `render-check.sh` 硬编码 `engine/scripts/sloplint.mjs`，v3 布局下会 MODULE_NOT_FOUND，改为两种布局自动探测。
- 中文主题的 `keywords` 去掉英文词。英文词会抬高英文词的文档频率，进而改变英文 prompt 的 fit 分值（实测导致 12 个英文场景全部出现 ±1 分差异）。改后 12 / 12 场景分值与原版逐值相同。

### 验收
- 上游测试 23 / 23 通过（含真浏览器）。
- fixtures 静态判定 36155 字节与原版逐字节一致。
- 12 个英文 prompt × 50 主题 fit 逐值一致。
- 中文抽牌 4 / 4 命中第一。
- 示例页 5 档截图 + 0 FAIL / 0 REFLEX / 0 WARN。

## v2.1
补齐渲染层：`setup-render.sh`、`render-check.sh`，示例页由静态全绿推进到双层全绿；文档新增"哪些门禁必须跑渲染层"。

## v2.0
放弃 v1 的重写路线，直接采用原版引擎（MIT），叠加中文主题、中文门禁对照、中文流程说明。

## v1.0
自制重写版：56 条自拟规则、零依赖 Python 校验器。对已知坏页召回 58%，对原版判定合规的 7 张页面全部误报，已废弃。
