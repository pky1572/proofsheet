---
name: 硫酸纸
slug: tracing-paper-zh
genre: modern-minimal
paper: light 98 220
display: grotesk-sans Noto Sans SC
accent: cool 232
posture: restrained
keywords: 设计工作室, 建筑事务所, 工程, 图纸, 产品手册, 文档, 规格, 参数, 系统, 工具, 开发, 说明书, 白皮书, 结构, 剖面, 施工, 节点, 标准, 流程, 组件, 接口
material: 冷的近白纸 oklch(98% 0.006 220)，蓝灰墨与发丝线，思源黑体做标题与正文，网格背景用 8px 点阵且只在 hero 之下出现一次，尺寸与规格用等宽数字，蓝只做焦点与当前状态，所有面板是 1px 发丝框而不填色
photo: muted
pictured: 规格表, 剖面网格
---

# 硫酸纸

硫酸纸的纸面：近白、微冷、半透，所有结构靠 1px 发丝线画出来，像一张还没填满的图纸。重量来自网格与对齐，不来自颜色。蓝只做焦点与"选中"这件事。

适合：设计工作室、建筑与工程、产品手册、规格页、文档站。不适合情绪型页面：这里没有暖色，也没有留白以外的呼吸。

## Tokens

```css
:root {
  --color-paper: oklch(98.4% 0.005 220); --color-paper-2: oklch(96% 0.008 222); --color-paper-3: oklch(93% 0.011 224);
  --color-ink: oklch(22% 0.02 240); --color-ink-2: oklch(38% 0.018 238); --color-muted: oklch(50% 0.016 236);
  --color-rule: oklch(90% 0.008 226); --color-rule-2: oklch(82% 0.012 228);
  --color-accent: oklch(52% 0.16 232); --color-accent-2: oklch(74% 0.11 230); --color-accent-wash: oklch(96% 0.02 232); --color-accent-ink: oklch(98.4% 0.005 220); --color-focus: oklch(46% 0.15 232);
  --color-success: oklch(54% 0.11 155); --color-error: oklch(52% 0.17 25);
  --font-display: "Noto Sans SC", "PingFang SC", system-ui, sans-serif; --font-body: "Noto Sans SC", "PingFang SC", system-ui, sans-serif;
  --font-outlier: "IBM Plex Mono", ui-monospace, monospace;
  --radius-card: 6px; --radius-input: 4px; --radius-pill: 999px;
  --rule-hair: 1px; --grid-cell: 8px; --shadow-card: 0 1px 2px oklch(22% 0.02 240 / 0.05);
  --text-display: clamp(34px, 4.4vw, 58px); --text-section: 38px; --text-lead: 19px; --text-body: 16px; --text-xs: 14px;
  --tracking-display: -0.02em; --display-weight: 600;
}
```

## Type

- **Display:** 思源黑体 600，行高 1.08，字距 `--tracking-display`，允许断行。标题不进框、不加底色。
- **Body:** 思源黑体 400，16px / 1.65，栏宽 64ch。
- **Labels:** 与正文同族，小一档，`--color-muted`。不用全大写，不用加大字距。
- **Figures and units:** IBM Plex Mono 仅用于尺寸、编号、机器值，左侧留一档间距。

## Surfaces

- 面板一律 1px `--color-rule` 发丝框、6px 圆角、不填色；`--color-paper-2` 只用于表头行与代码块。
- 网格背景：8px 点阵，只出现在 hero 之下的一次，颜色 `--color-rule`，透明度不超过 0.5，其余段落留白。
- 蓝出现在焦点环、选中行、以及唯一的主动作。别处不给。
- 图最多一张，冷调工程照，圆角 6px，图注在下方，14px。

## Range

- **规格表**：左列参数名，右列数值加单位，1px 横线，等宽数字右对齐。
- **剖面网格**：两栏，左栏线描结构，右栏尺寸标注，线宽统一 1px。
- **步骤条**：横向编号 01 到 04，仅当步骤是内容本身时使用。

## Controls

- 按钮高 40px，1px `--color-rule` 边框、`--color-paper` 底，hover 边框转 `--color-accent`，active 填充 `--color-accent-wash`。
- 输入框 1px 边框，聚焦 2px `--color-focus`，标签在框上方，小一档。
- 焦点环 2px、偏移 2px、立即出现。

## Motion

- 只过渡 `border-color`、`background-color`、`opacity`，140ms `ease-out`。
- 网格与微光不随滚动动。`prefers-reduced-motion` 下关闭全部过渡。

## Voice

- 用可核对的单位与规格：8px 网格、1px 线、240V、ISO 400。
- 句子短，先说结论再说条件。

## Do-nots

- 不用大色块、不用玻璃拟态、不用彩色外发光。
- 不把网格背景铺满全页，它只在 hero 之下出现一次。
- 不用图标替代标签文字。

## Build hint

- 先画网格与栏，再放发丝框；所有边缘对齐到 8px。
