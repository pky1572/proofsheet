---
name: 夜航
slug: night-flight-zh
genre: atmospheric
paper: dark 18 250
display: display-condensed Noto Serif SC
accent: chromatic-amber 65
posture: committed
keywords: 音乐, 演出, 剧场, 夜场, 酒吧, 电台, 播客, 电影, 放映, 俱乐部, 独立音乐, 黑胶, 巡演, 现场, 乐队, 灯光, 舞台, 节目单, 深夜, 录音
material: 深蓝黑的夜色 oklch(18% 0.02 250)，暖琥珀 oklch(72% 0.14 65) 做唯一光源，思源宋体窄字距压标题，正文用思源黑体 300，所有内容坐在同一片暗面上，靠亮度分级而不是靠描边，允许两处固定径向微光且不随滚动动画
photo: natural con=1
pictured: 演出单, 灯位
---

# 夜航

一整片夜色，一处琥珀。页面像一张夜场节目单：所有内容都坐在同一块暗面上，深度由亮度分级表达，边界由亮度差而不是描边给出。允许两处固定的径向微光，都不得超过画布的三成，且不许动。

适合：演出、夜场、电台、放映、巡演、俱乐部。不适合白天场景与需要大量表格的页面：暗面上读长表会失真。

## Tokens

```css
:root {
  --color-paper: oklch(18% 0.02 250); --color-paper-2: oklch(22% 0.024 250); --color-paper-3: oklch(27% 0.028 252);
  --color-ink: oklch(94% 0.008 250); --color-ink-2: oklch(78% 0.012 250); --color-muted: oklch(64% 0.014 250);
  --color-rule: oklch(34% 0.024 252); --color-rule-2: oklch(44% 0.026 252);
  --color-accent: oklch(72% 0.14 65); --color-accent-2: oklch(84% 0.1 70); --color-accent-wash: oklch(26% 0.04 62); --color-accent-ink: oklch(18% 0.02 250); --color-focus: oklch(78% 0.13 70);
  --color-success: oklch(70% 0.1 155); --color-error: oklch(66% 0.16 28);
  --font-display: "Noto Serif SC", "Source Han Serif SC", Georgia, serif; --font-body: "Noto Sans SC", "PingFang SC", system-ui, sans-serif;
  --radius-card: 2px; --radius-input: 2px; --radius-pill: 999px;
  --rule-hair: 1px; --shadow-card: 0 2px 12px oklch(10% 0.02 250 / 0.5);
  --glow-warm: radial-gradient(60% 60% at 20% 0%, oklch(72% 0.14 65 / 0.16), transparent 70%);
  --glow-cool: radial-gradient(50% 50% at 90% 20%, oklch(40% 0.06 250 / 0.5), transparent 72%);
  --text-display: clamp(36px, 5vw, 64px); --text-section: 40px; --text-lead: 19px; --text-body: 17px; --text-xs: 15px;
  --tracking-display: 0.01em; --display-weight: 600;
}
```

## Type

- **Display:** 思源宋体 600，行高 1.1，字距略放；标题用琥珀色或纸白二选一，不混用，不给个别词上色。
- **Body:** 思源黑体 400，17px / 1.7，正文用 `--color-ink-2` 而不是纯白，栏宽 60ch。
- **Labels:** 小一档，`--color-muted`，不用全大写、不加字距。
- **Time and dates:** 等宽数字，琥珀色只给"正在发生"的那一行。

## Surfaces

- 全页一张暗面。层级靠 `--color-paper-2` 与 `-3` 的亮度差，不靠边框；需要边界时用 1px `--color-rule`。
- 两处固定微光（`--glow-warm`、`--glow-cool`），放在 hero 与页脚，不随滚动变化，不重叠文字。
- 不用玻璃拟态、不用彩色外发光、不用模糊浮动光球。阴影只有带偏移的卡片影。
- 照片一张，高感光夜场，圆角 2px，不加暗角滤镜。

## Range

- **演出单**：日期、场地、票价三列，日期等宽，正在上演那一行琥珀色。
- **灯位图**：整幅暗面，两处微光位置与真实灯位对应，文字只在下方说明。
- **曲目**：编号列表，一行一曲，时长右对齐。

## Controls

- 按钮高 44px，填充 `--color-accent`，文字 `--color-accent-ink`；hover 用 `--color-accent-2`，active 降亮度，disabled 40% 不透明。
- 链接用 `--color-ink`，hover 转 `--color-accent`，下划线偏移 0.18em。
- 焦点环 2px `--color-focus`，在暗面上不小于 3:1，立即出现。

## Motion

- 只过渡 `background-color`、`color`、`opacity`，180ms `ease-out`；入场不用位移淡入堆叠。
- 两处微光是静态背景，不做呼吸动画；`prefers-reduced-motion` 下关闭全部过渡。

## Voice

- 像节目单：谁、何时、在哪、多少钱。不做气氛文案。
- 时间与场地写全，日期用等宽数字。

## Do-nots

- 不用紫蓝渐变、不用彩色光晕堆叠、不用模糊光球。
- 不用玻璃卡片、不用霓虹描边。
- 不给标题里的个别词单独打光。

## Build hint

- 先铺满一片暗面，再定两处微光位置，最后才排文字；亮度分级优先于描边。
