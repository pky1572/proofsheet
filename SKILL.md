---
name: proofsheet
description: "校样（Proofsheet）网页设计作业流程与质量门禁：给网页建立设计方向、生成页面，再用可执行的 lint 与真实浏览器渲染检查逐条校验，避免交出千篇一律的 AI 味页面。当用户要求做落地页、官网、产品页、活动页、博客/作品集页面，或要求重设计/改版/审计现有页面，或提到校样、proofsheet、反 AI 味、slop、sloplint、hallmark 时使用。"
version: 3.0.0
tags: [web-design, landing-page, design-review, lint, anti-slop, proofsheet, 网页设计, 落地页, 校样]
allowed-tools: [exec, python]
---

# 校样 Proofsheet v3

给网页设计用的作业流程：先定方向，再建页面，最后用能跑的检查器逐条校。判定引擎与素材库来自 Nutlope/hallmark v2.0.0，中文层负责流程话术、中文主题与中文文案口径。

## 何时使用

- 要交一个网页，且不想交出"一看就是 AI 做的"那种：紫蓝渐变、眉题、卡片套卡片、编造数据、空泛订阅框。
- 要给已有页面做改版或审计。
- 用户提到校样、proofsheet、反 AI 味、slop、sloplint。

不适用：只改一两行样式、纯后端任务、非网页产物。

## 入口文件

**先读 `docs/SKILL-zh.md`**（流程主文件的中文版，含完整步骤与判定口径），门禁中文对照读 `docs/gates-zh.md`，原版英文细则见 `docs/SKILL-en-upstream.md` 与 `references/gates.md`。

## 流程骨架

0. 预检：先读项目（根目录 `design.md`、`package.json`、Tailwind 配置、`:root`、现有字体与配色），再问。
1. 只问一轮：素材、受众、用途、调性（四件事一次问完；用户说"你决定"就自行推断并声明）。
2. 定形：先设计页面要讲的一件事，再给它起名。
3. 定方向：抽一张主题牌；用户要自定义时自由设计。
4. 读布局、图像、工艺、体裁与主题文件，以及 `references/gates.md` §1–§4。
5. 施工：先首屏，再整页；写 stamp、`tokens.css`、决策日志。
6. 收尾：`sloplint` 跑到干净，过判定门禁，做完成度复核。

## 硬门槛（不可豁免，摘要）

每个颜色和字体都走 `:root` 声明过的 token；不用 `transition: all`，不动 `width/height/top/left`；`html` 与 `body` 用 `overflow-x: clip`；网格轨道用 `minmax(0,1fr)`；交互元素有 `:focus-visible`；动效有 `prefers-reduced-motion` 兜底且关 JS 可见；不编造数据、引语、logo 墙、案例数字；不出现眉题、字距拉开的小号标签、中点点缀元信息、箭头粘链接、装饰状态点；不用紫蓝渐变、卡片套卡片、emoji 当图标、手绘浏览器窗口；1280×800 首屏内能看到标题+一句话+主行动；单屏文案约 80 词；容器封顶居中。完整 88 条见 `docs/gates-zh.md`。

## 常用命令

在本 skill 目录下执行（相对路径以本目录为根）：

```bash
# 抽主题牌：提示词 + 体裁，抽 3 张
node scripts/theme.mjs deal --prompt "城西面包房，凌晨四点和面，手写价签" --genre modern-minimal --n 3

# 列出全部主题
node scripts/theme.mjs index

# 静态检查页面
node scripts/sloplint.mjs path/to/page.html

# 静态 + 真实浏览器渲染检查（需先装渲染依赖）
node scripts/sloplint-render.mjs path/to/page.html

# 渲染依赖安装（约 130MB，写入本包内 .render/，不污染系统）
bash scripts/setup-render.sh
bash scripts/render-check.sh demo/bakery-zh.html
```

未安装渲染依赖时只跑静态层，并在交付说明里注明"未跑渲染层"。

## 目录

```
proofsheet/
  SKILL.md                    本文件（Marvis 入口）
  scripts/                    sloplint.mjs  sloplint-render.mjs  refcheck.mjs
                              theme.mjs  capture.mjs  picture.mjs  imagegen.mjs
  references/                 24 篇写作指导 + 21 种宏观结构 + 4 类体裁
  references/themes/          50 张原版主题牌 + letterpress-zh 铅字 / night-flight-zh 夜航
                              / terracotta-zh 陶土 / tracing-paper-zh 硫酸纸
  docs/SKILL-zh.md            中文流程主文件
  docs/gates-zh.md            88 条门禁中文对照
  docs/SKILL-en-upstream.md   原版英文流程主文件
  demo/bakery-zh.html         陶土主题中式示例页（0 FAIL / 0 REFLEX / 0 WARN）
  patches/0001-cjk-prompt-words.patch   唯一代码改动：theme.mjs 中文分词
```

## 交付口径

产物必须是真实写盘的 HTML（含 `tokens.css` 或内联 token 块、stamp 与决策日志）；检查结果按 FAIL / REFLEX / WARN 三档汇报，不得声称"检查通过"而未实际运行脚本。

Powered by Together AI 的 Hallmark，MIT 许可。
