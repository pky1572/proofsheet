# proofsheet · 校样

**A design-review workflow for web pages that refuses to ship generic "AI-looking" UI.**
Take a design direction, build the page, then verify it item by item with an executable linter and a real browser render pass.

**Not another rewrite.** The engine and asset library are taken wholesale from [Nutlope/hallmark](https://github.com/Nutlope/hallmark) v2.0.0 (MIT) and kept byte-for-byte; proofsheet adds a Chinese layer on top — Chinese prompts, four Chinese theme cards, and a Chinese-language gate reference — plus a 12-line CJK tokenizer patch so Chinese prompts can actually match themes.

- 88 hard gates (39 Floor / 48 Reflex / 1 Ledger), executable, no vibes
- Static lint + real-browser render check (`sloplint` / `sloplint-render`)
- 54 theme cards (50 upstream + 4 Chinese), 21 macro-structure recipes, 4 genre specs, 24 craft documents
- 755-entry photo library with per-image attribution

## Install

```bash
npx skills add pky1572/proofsheet -g
```

Or from a local checkout:

```bash
npx skills add ./ -g
```

No install at all? The scripts are plain Node ESM — clone and run them directly:

```bash
node scripts/theme.mjs deal --prompt "城西面包房，凌晨四点和面，手写价签" --genre modern-minimal --n 3
node scripts/sloplint.mjs demo/bakery-zh.html
```

Requirements: Node 18+, `git`+`patch` for restoring upstream, Chromium only if you want the render layer (`scripts/setup-render.sh`, ~130 MB, writes to `.render/` inside the skill folder).

## What it does

1. Read the project before asking anything.
2. Ask exactly one round: assets, audience, purpose, tone.
3. Name the one thing the page has to say.
4. Deal a theme card (or design your own direction).
5. Read layout / imagery / craft / genre references and the gate list.
6. Build hero first, then the full page; write the stamp, `tokens.css`, decision log.
7. Run `sloplint` to clean, pass the gates, do a finish pass.

Full Chinese walkthrough: [`docs/SKILL-zh.md`](docs/SKILL-zh.md) · gate reference: [`docs/gates-zh.md`](docs/gates-zh.md) · upstream English spec: [`docs/SKILL-en-upstream.md`](docs/SKILL-en-upstream.md)

## Parity with upstream

| Asset | Upstream | proofsheet v3 |
| --- | --- | --- |
| Engine scripts | 8 | 8, identical except a 12-line CJK patch in `theme.mjs` |
| Root-level craft docs | 24 | 24, untouched |
| Theme cards | 50 md + 50 jpg | 50 + 50, plus 4 Chinese-only cards |
| Macro structures | 21 | 21, untouched |
| Genres | 4 | 4, untouched |
| Gates | 88 | 88, plus a line-by-line Chinese translation |
| Chinese layer | none | 4 theme cards, 3 docs, 88 translated gates |

Verified: 12 English prompts × 50 themes produce identical fit scores; 12 fixture pages produce byte-identical static verdicts (36,155 bytes); upstream test suite 23/23 pass, real browser included. Reproduce with [`docs/VERIFICATION.md`](docs/VERIFICATION.md); revert the patch with `patch -R -p1 < patches/0001-cjk-prompt-words.patch`.

## Why the patch exists

Upstream `words()` keeps `[a-z0-9-]` only, so a Chinese prompt tokenizes to nothing and theme selection silently degrades to a random draw by genre. `promptWords()` adds CJK 1–4 gram segmentation. English behaviour is unchanged — that is why it is a patch and not a rewrite.

---

## 中文说明

中文网页设计作业流程 + 可运行的逐条检查器。**引擎与素材全量取自 [Nutlope/hallmark](https://github.com/Nutlope/hallmark) v2.0.0（MIT），文件级完整保留；中文层是在其上叠加的一层，不是重写。**

与只带引擎脚本的早期版本不同，本包把原版 100 篇写作指导、50 张主题牌、50 张主题配图、21 种宏观结构、4 类体裁**全部纳入包内**，只对引擎做了 1 处、12 行的必要修改（中文分词），并保留可还原的 patch。

## 覆盖明细

| 资产 | 原版 | v3 | 覆盖 |
| --- | --- | --- | --- |
| 核心脚本（sloplint / sloplint-render / refcheck / theme / capture / picture / imagegen / photos.json） | 8 | 8，逐字节相同（除 theme.mjs 的 CJK 补丁） | 100% |
| 根级写作指导 | 24 篇 226 KB | 24 篇，原样 | 100% |
| 主题牌 | 50 篇 md + 50 张 jpg | 50 + 中文 4 篇 | 100% + 4 |
| 宏观结构库 | 21 篇 32 KB | 21 篇，原样 | 100% |
| 体裁库 genres | 4 篇 | 4 篇，原样 | 100% |
| 安装 / 钩子 / 测试脚本 | install、install-hook、lint-hook、4 个 test | 全部保留 | 100% |
| 图片库索引 | photos.json 755 条 | 原样 | 100% |
| 门禁条目 | 88 条（Floor 39 / Reflex 48 / Ledger 1） | 88 条，另有中文逐条对照 88 条，缺失 0 | 100% |
| 中文层 | 无 | 4 张主题 + 3 篇中文文档 + 88 条门禁对照 | 净增 |

**实测结论：英文路径的行为与原版完全一致。**12 个英文 prompt × 50 主题的 fit 分值集合逐条相同；12 个 fixtures 页面的静态判定输出 36155 字节与原版逐字节一致；上游测试套件 23 项全过（含真浏览器）。

唯一的行为差异点：`theme.mjs` 的 `promptWords()` 增加 CJK 分词，使中文 prompt 能命中中文主题。原版对中文 prompt 会因 `words()` 只保留 `[a-z0-9-]` 而返回空 token，退化为按体裁随机抽牌。补丁见 `patches/0001-cjk-prompt-words.patch`，`patch -R` 可一键还原成原版。

## 目录

```
.
├── SKILL.md                 技能入口：frontmatter + 中文流程骨架 + 硬门槛摘要
├── references/              原版全部写作指导与素材
│   ├── *.md                 24 篇：craft / layout / gates / imagery / flow / fonts …
│   ├── themes/              50 张主题牌 + 50 张配图 + index.json
│   ├── macrostructures/     21 种页面骨架
│   └── genres/              4 类体裁口径
├── scripts/                 全部脚本（含测试与安装钩子）
├── agents/openai.yaml       原版 agent 描述
├── docs/
│   ├── SKILL-zh.md          中文流程说明（六步、样签、三层结论、豁免）
│   ├── SKILL-en-upstream.md 原版英文主文件（原样）
│   ├── gates-zh.md          88 条门禁中文对照
│   ├── README-zh.md         中文层说明
│   ├── UPSTREAM-DIFF.md     与原版的差异清单与还原方法
│   └── VERIFICATION.md      验收报告（可复现命令与输出）
├── patches/0001-cjk-prompt-words.patch
├── demo/bakery-zh.html      中文示例页（静态 + 渲染双层全绿）
├── LICENSE                  原版 MIT
└── CHANGELOG.md
```

## 用法

```bash
# 1. 抽牌：给一个 prompt，看该用哪张主题牌
node scripts/theme.mjs deal --prompt "城西面包房，凌晨四点和面，手写价签" --genre modern-minimal --n 3

# 2. 建页后自查（静态层）
node scripts/sloplint.mjs path/to/page.html

# 3. 带上渲染层（先装一次依赖，约 130 MB，只写包内 .render/）
scripts/setup-render.sh
scripts/render-check.sh demo/bakery-zh.html

# 4. 图片：从 Wikimedia 开放授权库里按主题取图并带署名
node scripts/theme.mjs photos --subject "sourdough bread on a wooden counter" --n 2

# 5. 跑上游测试套件（含真浏览器回归）
source .render/env.sh
HALLMARK_TEST_PUPPETEER="$HALLMARK_PUPPETEER" HALLMARK_TEST_CHROME="$CHROME_PATH" \
  node --test scripts/*.test.mjs
```

中文 prompt 可直接用于 `deal`；但 `photos` 的 `subject` 必须是英文，照片库标签是英文的（原版同样如此）。

## 三层结论

- **Floor（底线）** 不可豁免，命中即不通过。
- **Reflex（惯性）** 可记名豁免，需给出守卫证据与理由，格式 `waive H07 | guard: … | why: …`，缺 guard 或 why 按不通过处理。
- **Finish / Ledger** 只报告，不阻断；Ledger 用于防止与历史构建雷同。

## 已知边界

1. `setup-render.sh` 需要外网下载 Chromium headless shell（约 130 MB），装不进包内。
2. 照片库依赖 Wikimedia Commons 在线链接，离线环境下 `photos` 只能给出链接不能落盘。
3. 4 张中文主题的关键词为纯中文，英文 prompt 不会命中它们；这是为保持英文打分与原版逐值一致而做的取舍。
4. 中文主题未配 `jpg` 配图，`theme.mjs` 抽到它们时不会给出参考图。

## 许可

原版 Hallmark 为 MIT（Copyright 2026 Hallmark contributors），本包 `LICENSE` 原样保留；新增的中文文档、中文主题与脚本同为 MIT。主题配图来自 Wikimedia Commons，逐张署名见 `references/themes/*.md` 与页面内 credit 行。
