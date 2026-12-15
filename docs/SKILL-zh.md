---
AIGC:
    Label: "1"
    ContentProducer: 001191440300708461136T1XGW3
    ProduceID: 2bca3d6a2e54681bfd8176897022a16f_85268efdf7a011f1aa13525400ffa3eb
    ReservedCode1: Z6LjkTj0s4LCO4i/PiT/YQgkBPbU55yWeSxM0XRsLbzt6rjz0MBpuVyj6n6kUBqaKE8KGE6UGzpg0gTClVM7pzltJ8D/QrIaOt6jUfOmOF+yVDOaxBM04+XtF4ClQzRRSwHmLNb+5ruS6Q9iXItASeuo5Lo8UTY3L3v0cPkkU2dmeIFUP30DMQFFH/M=
    ContentPropagator: 001191440300708461136T1XGW3
    PropagateID: 2bca3d6a2e54681bfd8176897022a16f_85268efdf7a011f1aa13525400ffa3eb
    ReservedCode2: Z6LjkTj0s4LCO4i/PiT/YQgkBPbU55yWeSxM0XRsLbzt6rjz0MBpuVyj6n6kUBqaKE8KGE6UGzpg0gTClVM7pzltJ8D/QrIaOt6jUfOmOF+yVDOaxBM04+XtF4ClQzRRSwHmLNb+5ruS6Q9iXItASeuo5Lo8UTY3L3v0cPkkU2dmeIFUP30DMQFFH/M=
---



# 校样 v3

一个给网页设计用的作业流程：先定方向，再建页面，最后用能跑的检查器逐条校。中文文档、中文主题、中文文案口径，判定引擎与原版一致。

v1 的问题是把规则重写了一遍：56 条自然语言规则，对已知坏页的召回只有 58%，对原版判定合规的 7 张页面全部误报。v2 不再重写规则，直接使用原版引擎，中文层只承担引擎不做的部分：流程话术、中文主题、中文文案与标点口径。

## 构成

```
proofsheet-v3/
  SKILL.md             原版流程主文件
  scripts/             sloplint.mjs  sloplint-render.mjs  refcheck.mjs
                       theme.mjs  capture.mjs  picture.mjs  imagegen.mjs  photos.json
  references/          24 篇写作指导 + 21 种宏观结构 + 4 类体裁
  references/themes/   50 张原版主题牌 + 陶土 · 铅字 · 硫酸纸 · 夜航（中文新增）
  docs/SKILL-zh.md     本文件
  docs/gates-zh.md     88 条门禁中文对照
  demo/bakery-zh.html  用陶土主题做的中式示例页，0 FAIL / 0 REFLEX / 0 WARN
```

引擎与素材为 Nutlope/hallmark v2.0.0 全量保留；唯一代码修改是 `theme.mjs` 增加中文分词（`patches/0001`），其余脚本逐字节相同。中文主题与中文文档为本包新增。

## 什么时候用

- 要交一个网页，且不想交出"一看就是 AI 做的"那一版。
- 已有页面，要判断它到底哪儿露馅。
- 需要给非设计师解释"为什么这版不行"。

不适用：后台管理界面（本流程面向营销页、作品页、活动页、内容页）、纯功能页、需要密集表单与数据表的应用界面。

## 六步

**1. Pre-flight**
只问一次，问清三件事：素材（有没有真实照片、真实数字、真实产品）、受众（谁来看、来了要干什么）、语气（克制、热烈、学究、俏皮）。缺真实素材就先说清楚，后面所有"编数据"的冲动都从这里开始。

**2. Shape**
定页面的任务：订、约、访、场、买、装、用、雇、入、听看、读、信。任务决定结尾落在哪里，不是"再加一个订阅框"。

**3. Direction**
抽三张主题牌，只选一张：

```bash
node scripts/theme.mjs deal --genre modern-minimal --prompt "城西面包房，每天两炉，卖完收炉" --n 3
```

三个可选 genre：`editorial`（读物、档案、长文）、`modern-minimal`（工具、工作室、规格）、`atmospheric`（夜场、演出、放映）、`playful`（玩具、孩子、游戏）。抽到后读该主题文件，看它的 material 与 Range，再决定页面用什么承载重量。

**4. Picks**
写三行：主题、材质的落点、签名动作（整页只出现一次的那个手法）。写不出签名动作，说明方向还没定。

**5. Build**
先写 hero，成立后再往下。CSS 第一行就是样签：

```css
/* Hallmark · v2.0.0 · genre: modern-minimal · theme: 陶土 · hero: Settled · nav: 左字标右一个动作 · footer: 三行地址 · posture: restrained · job: 到店买面包 */
```

样签是给检查器读的声明：没写 `hero:`、`posture:`、`nav:`、`footer:`，对应门禁会直接判。施工顺序：hero → 主体段 → 结尾动作 → 页脚。

**6. Sweep**
跑检查，把报出来的逐条处理：

```bash
node scripts/sloplint.mjs <文件或目录>
scripts/render-check.sh <文件或目录> --genre modern-minimal
```

渲染层首次使用先装一次（只写包内 `.render/`，不动系统目录）：

```bash
scripts/setup-render.sh
```

`--render` 需要 puppeteer-core 与一个 Chromium。静态层能判颜色、间距、字体、结构、文案、动效；渲染层才能判折叠线、横向滚动、对比度实际值与截图。渲染层跑完会在页面同级 `.hallmark/` 下留 5 张截图（1280×800、1440×900、1920×1080 的折叠线，1440 与 375 的整页），交付前自己看一眼这几张。

**渲染层不是选配。** 只用静态层会漏掉整类问题，示例页第一次跑渲染层时被判出两条：

```text
REFLEX 44c [1440px] hero ends at 511px of a 900px screen
REFLEX 77  [1440px] 3 thin sections: "面团在前一晚就开始了" (58% wide); "来店" (58% wide, no mass); "常被问到的" (36% wide, no mass)
```

这两类（首屏空半屏、正文段窄且无体量）静态层判不出来，因为要看真实盒子尺寸。

主题自检：

```bash
node scripts/theme.mjs validate <主题文件...>
```

## 三层结论与豁免

- **底线 Floor**：必须改，不能豁免。
- **惯性 Reflex**：可以不改，但要记名：`/* Hallmark · waive 47b · guard: 一个真实终端截图 · why: 终端就是产品本身 */`。缺 guard 或 why，判 B33。
- **余味 Finish**：只报告，读一遍，答一句，不阻断交付。

**没有任何 FAIL 或未处理的 REFLEX 才算可交付。**

## 中文场景的额外口径

引擎不判中文，这几条由本流程补：

1. 中文不用 em dash 与 en dash，破折号用"——"；英文标点串（`·`、`→`）同样算模板标点（门禁 63 会抓一部分）。
2. 中文标题不做字距拉伸；加字距在中文里只会显得廉价。
3. 中英混排时英文用空格分隔，数字与单位之间留一个细空。
4. 正文字号不小于 16px，行高 1.6 上下；中文 14px 以下在多数字体下发虚。
5. 中文没有小型大写，门禁 67 的意图转成：不靠全大写与小字距制造层级，靠字号与颜色。
6. 语气口径：动词开头，一句话说清做什么；不用"赋能、无缝、一站式、极致体验"。

## 常见误判

- 引擎报 `40` 对比度不足，多是把 `--color-muted` 用在了 `--color-paper-2` 上，两者亮度太近。把 muted 调深一档，不要改纸。
- 报 `24a`，通常是写死了 `padding: 10px 16px`。凡是 token 有的档位就别写裸值。
- 报 `58`，通常是 hero 里塞了两段话。hero 只留标题、一句、一个动作。
- 报 `80`，是画了插画。换照片、产品实拍或大字号排版，别画。

## 与 v1 的关系

v1（`proofsheet/`）保留作对照，不建议再用于交付。它的价值在于中文主题文案与流程叙述，规则判定请一律以 v2 引擎为准。
*（内容由AI生成，仅供参考）*
