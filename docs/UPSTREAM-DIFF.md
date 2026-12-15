# 与原版的差异清单

基线：`Nutlope/hallmark` v2.0.0（MIT），仓库 `skills/hallmark/` 目录，187 个文件。

## 一、文件级差异

| 处理 | 范围 |
| --- | --- |
| 原样复制 | `references/` 全部 100 篇 md、50 张主题 jpg、`macrostructures/` 21 篇、`genres/` 4 篇、`scripts/` 全部脚本与 tests、`agents/openai.yaml`、`SKILL.md`、`LICENSE` |
| 修改 | `scripts/theme.mjs`（1 处 CJK 分词，见下） |
| 新增 | `references/themes/*-zh.md` 4 篇、`docs/` 5 篇、`patches/0001-cjk-prompt-words.patch`、`demo/bakery-zh.html`、`scripts/setup-render.sh`、`scripts/render-check.sh`、`README.md`、`CHANGELOG.md` |
| 重建 | `references/themes/index.json`（由 `theme.mjs index` 生成，含 54 项） |
| 未纳入 | 仓库根的 `site/`、`eval/`、`docs/`（项目站与评测集，与技能运行时无关） |

## 二、代码差异：只有一处

补丁 `patches/0001-cjk-prompt-words.patch`，2 个 hunk，+12 / -2 行。

1. 新增 `cjkWords()`：把每段连续汉字的 1–4 元组作为 token 追加到 `promptWords()` 结果。
2. `deal()` 的 slug 生成增加 ASCII 过滤，避免中文进入 slug 与 `seedBase`。

动机：原版 `words()` 为 `replace(/[^a-z0-9\s-]/g, ' ')`，中文 prompt 经它处理后 token 数为 0，`deal()` 只能按 `--genre` 在主题池里随机取，中文主题的 `keywords` 完全失效。补丁只作用于 `promptWords()`，`photos()` 走的是英文标签库，不受影响。

还原成原版：

```bash
patch -R -p0 scripts/theme.mjs < patches/0001-cjk-prompt-words.patch
```

## 三、数据差异

| 项 | 说明 |
| --- | --- |
| 主题池 | 50 → 54。4 张中文主题的 `keywords` 全为中文，不占用英文词的文档频率，故英文打分不受影响 |
| 门禁条目 | 88 条不变；`docs/gates-zh.md` 是逐条对照，不参与判定 |
| photos.json | 未改，755 条索引 |

## 四、行为等价性证据

| 检查 | 结果 |
| --- | --- |
| 8 个核心脚本 `cmp` | 除 `theme.mjs` 外全部 IDENTICAL |
| fixtures 静态判定 JSON | 36155 字节，与原版逐字节一致 |
| 12 个英文 prompt × 50 主题 fit 值 | 逐条相同（排序受 `.hallmark/salt` 随机影响，原版自身也不可复现） |
| 上游测试套件 | 23 tests / 23 pass / 0 fail / 0 skipped |
| 中文抽牌 | 4 张中文牌在对应中文 prompt 下均排第一 |

## 五、不构成的差异

- 抽牌顺序：`seedBase` 含 `.hallmark/salt`（每项目随机 4 字节）与当天日期，同一 prompt 在不同目录下顺序不同。这是原版设计，非本包改动。
- 渲染截图尺寸：由 `sloplint-render.mjs` 固定为 1280×800 / 1440×900 / 1920×1080 折叠线 + 1440 / 375 整页，与原版一致。
