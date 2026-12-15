---
name: 陶土
slug: terracotta-zh
genre: modern-minimal
paper: light 96 78
display: roman-serif Noto Serif SC
accent: warm 38
posture: restrained
keywords: 面包房, 面馆, 陶艺, 手作, 小作坊, 咖啡, 烘焙, 农场, 民宿, 花店, 木工, 皮具, 独立店, 本地生意, 订位, 到店, 器物, 窑, 手工, 摊位, 早餐
material: 砂白纸 oklch(96% 0.014 78)，砖红只出现在可点元素与当前状态，Noto Serif SC 压标题、Noto Sans SC 走正文，分隔线一律 1px 暖灰，价目与炉次用等宽数字对齐，全页没有一张装饰图
photo: warm
pictured: 炉次表, 手写黑板
---

# 陶土

砂白的纸，砖红的信号，一种贴着手工的克制：标题用宋体，正文用黑体，所有横向分隔都是 1px 暖灰线，不描边、不投影、不做卡片。砖红只给可点的元素和"现在"这件事，别处不给。它像店里那块手写黑板，不像一个模板。

适合：面包房、面馆、陶艺、木工、花店、民宿这类"到店才成立"的小生意。不适合需要密集数据或强销售压力的页面：砖红一多就成了促销，纸色一深就成了怀旧布景。

## Tokens

```css
:root {
  --color-paper: oklch(96% 0.014 78); --color-paper-2: oklch(92.5% 0.019 78); --color-paper-3: oklch(88% 0.024 76);
  --color-ink: oklch(27% 0.025 60); --color-ink-2: oklch(45% 0.024 62); --color-muted: oklch(51% 0.02 64);
  --color-rule: oklch(85% 0.018 78); --color-rule-2: oklch(77% 0.022 76);
  --color-accent: oklch(56% 0.13 38); --color-accent-2: oklch(70% 0.11 44); --color-accent-wash: oklch(94% 0.03 40); --color-accent-ink: oklch(97% 0.01 78); --color-focus: oklch(45% 0.11 38);
  --color-success: oklch(52% 0.1 150); --color-error: oklch(50% 0.16 25);
  --font-display: "Noto Serif SC", "Source Han Serif SC", Georgia, serif; --font-body: "Noto Sans SC", "PingFang SC", system-ui, sans-serif;
  --radius-card: 4px; --radius-input: 4px; --radius-pill: 999px;
  --rule-hair: 1px; --shadow-card: 0 1px 2px oklch(27% 0.025 60 / 0.06);
  --text-display: clamp(36px, 4.6vw, 60px); --text-section: 40px; --text-lead: 19px; --text-body: 17px; --text-xs: 15px;
  --tracking-display: -0.01em; --display-weight: 600;
}
```

## Type

- **Display:** 思源宋体 600，标题行高 1.06，字距 `--tracking-display`，允许 `text-wrap: balance`。标题只断行，不换字号，不给个别词上色。
- **Body:** 思源黑体 400，17px / 1.62，正文栏宽 62ch。
- **Labels, table heads:** 与正文同族，小一档，`--color-muted`。不用等宽字体做标签。
- **Prices and figures:** `font-variant-numeric: tabular-nums`，右对齐，不套框。

## Surfaces

- 纸只分三级：`--color-paper` 打底，`-2` 用于成组的行，`-3` 只给输入框的陷落面。
- 分隔全部是 1px `--color-rule`，横向切段而不包围。没有卡片套卡片，没有投影堆叠。
- 砖红出现在：主按钮、当前项、可点击的价目。其余地方用墨色与线。
- 无装饰图。需要视觉重量时用一张设备照片或产品实物照片，圆角 4px，不加滤镜。

## Range

- **炉次表**：三列，时间、出炉、数量，等宽数字，表格是内容不是装饰。
- **价目行**：名称加一句注解，右侧价格，行间 1px 线。
- **工序**：带时间的编号清单，一行一步，不加图标。

## Controls

- 按钮高 44px，`--radius-card`，填充 `--color-accent`，文字 `--color-accent-ink`；hover 用 `--color-focus`，active 用 `--color-ink`，disabled 降到 45% 不透明且不接收指针。
- 输入框 1px `--color-rule`，聚焦换 2px `--color-focus`，不加外阴影。
- 焦点环 2px、偏移 3px、立即出现，不淡入。

## Motion

- 只过渡 `background-color` 与 `opacity`，150ms `ease-out`。不做位移、不做缩放。
- `prefers-reduced-motion: reduce` 时全部过渡关闭，状态仍然可见。

## Voice

- 动词开头，一句话说清做什么。"每天两炉，卖完收炉"胜过"用心烘焙每一份美好"。
- 价格、时间、地址写具体数字，不留占位。

## Do-nots

- 不上渐变、不给标题里的个别词上色、不用中圆点把信息串成一行。
- 不做卡片套卡片，不给每张卡片加悬浮放大。
- 不用编造的销量、好评或"本地人都在买"。

## Build hint

- 先写样签，再写 hero。hero 只放三件东西：标题、一句话、一个动作；视觉重量交给旁边那张真实表格或照片。
