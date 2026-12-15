---
name: 铅字
slug: letterpress-zh
genre: editorial
paper: light 95 100
display: high-contrast-serif Noto Serif SC
accent: neutral 20
posture: restrained
keywords: 出版物, 书店, 杂志, 档案馆, 展览, 讲座, 长文, 专栏, 研究, 报道, 年刊, 诗歌, 印刷, 装帧, 目录, 期刊, 读本, 文库, 版面, 校样, 书目
material: 偏黄的新闻纸 oklch(95% 0.012 100)，墨色近黑但不纯黑，思源宋体大字号压标题、思源黑体做正文，全部靠 1px 细线与留白分栏，没有色块，没有卡片，偶尔一条 2px 的粗线做章节起首
photo: muted sepia=1
pictured: 目录页, 章节起首
---

# 铅字

新闻纸加铅字的气质：纸是偏黄的，字是压进去的，全部结构靠线、栏和留白完成。它默认读者是来读的，不是来看的。整页只允许一种强调，就是那条比正文线粗一档的分隔线。

适合：长文、年刊、展览说明、书店与档案馆、讲座页面。不适合营销页：这里没有 CTA 的语法，主按钮放进来就像贴错了一张纸。

## Tokens

```css
:root {
  --color-paper: oklch(95% 0.012 100); --color-paper-2: oklch(91% 0.016 98); --color-paper-3: oklch(86% 0.02 96);
  --color-ink: oklch(24% 0.012 90); --color-ink-2: oklch(40% 0.012 88); --color-muted: oklch(47% 0.01 86);
  --color-rule: oklch(82% 0.014 92); --color-rule-2: oklch(68% 0.016 90);
  --color-accent: oklch(38% 0.02 80); --color-accent-2: oklch(55% 0.03 78); --color-accent-wash: oklch(92% 0.018 90); --color-accent-ink: oklch(96% 0.01 96); --color-focus: oklch(38% 0.02 80);
  --color-success: oklch(50% 0.09 150); --color-error: oklch(48% 0.15 28);
  --font-display: "Noto Serif SC", "Source Han Serif SC", Georgia, serif; --font-body: "Noto Serif SC", Georgia, serif;
  --font-outlier: "Noto Sans SC", system-ui, sans-serif;
  --radius-card: 0; --radius-input: 0; --radius-pill: 0;
  --rule-hair: 1px; --rule-heavy: 2px; --shadow-card: none;
  --text-display: clamp(34px, 4.2vw, 56px); --text-section: 36px; --text-lead: 20px; --text-body: 18px; --text-xs: 15px;
  --tracking-display: -0.005em; --display-weight: 600;
}
```

## Type

- **Display:** 思源宋体 600，行高 1.12，字距微收。标题靠字号与断行制造重量，不许上色、不许斜体单字、不许加高亮。
- **Body:** 思源宋体 400，18px / 1.75，栏宽 65ch，段落首行不缩进，段间一个空行。
- **Meta:** 思源黑体，小一档，只用于日期、栏目、图注。空一行或断行来表达并列，不用中圆点串起来。
- **Numerals:** 年份与期号用等宽数字，出现在标题右侧时右对齐。

## Surfaces

- 一张纸，没有层级面。需要区分时加 1px 线，再加 2px 粗线做章节起首，仅此两种线宽。
- 没有圆角、没有阴影、没有色块。可选一条 `--color-paper-2` 的淡底做引文段，宽度与正文栏齐。
- 图一张，黑白或偏黄，宽度不加边，图注在下方靠左，思源黑体 15px。

## Range

- **目录页**：两栏，序号与标题左对齐，页码用等宽数字贴右。
- **章节起首**：2px 粗线，其下是标题，再下是 20px 引言，正文从第三行开始。
- **脚注**：正文右栏窄带，1px 线分隔，字号小一档。

## Controls

- 链接带下划线，`text-underline-offset: 0.18em`，focus 时下划线加粗到 2px，不加背景。
- 按钮只在必要时出现，方角、1px 边框、透明底，hover 反转填充 `--color-ink`。
- 焦点环 2px `--color-focus`，立即出现。

## Motion

- 不做过渡。页面切换靠结构，不靠动画。
- 若必须动，只允许 `opacity` 120ms，并在 `prefers-reduced-motion: reduce` 下关闭。

## Voice

- 长句可以，但要具体：年份、地点、人名、金额。不用"深度""赋能""生态"。
- 图注写清楚照片里是什么、什么时候。

## Do-nots

- 不用卡片、色块、圆角、投影。
- 不给标题加高亮、斜体单字或第二颜色。
- 不用中圆点堆元信息，用断行或分栏。

## Build hint

- 先定栏宽与基线，再排标题。章节起首只用 2px 粗线一种强调。
