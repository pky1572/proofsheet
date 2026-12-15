---
AIGC:
    Label: "1"
    ContentProducer: 001191440300708461136T1XGW3
    ProduceID: 2bca3d6a2e54681bfd8176897022a16f_845c9b19f7a011f1aa13525400ffa3eb
    ReservedCode1: 37KM36czvOEXG8tdJTkE8u584bAPTj4MN0G6cwr6ol6vyvLGAmM706CYJc41e6run34B9zC3Bq2NigOjQNbnTTR8CEnbBuJHBPqpK397ChFIHIPTNiOLtbdJxT29eNk9aKiD1mvw7l0jv4qVWIFKlUFlfRaVoPw3m/+6RDxXGbK58pB8E7ejZChJzGM=
    ContentPropagator: 001191440300708461136T1XGW3
    PropagateID: 2bca3d6a2e54681bfd8176897022a16f_845c9b19f7a011f1aa13525400ffa3eb
    ReservedCode2: 37KM36czvOEXG8tdJTkE8u584bAPTj4MN0G6cwr6ol6vyvLGAmM706CYJc41e6run34B9zC3Bq2NigOjQNbnTTR8CEnbBuJHBPqpK397ChFIHIPTNiOLtbdJxT29eNk9aKiD1mvw7l0jv4qVWIFKlUFlfRaVoPw3m/+6RDxXGbK58pB8E7ejZChJzGM=
---

# 校样 proofsheet · 中文层说明

给中文网页用的设计作业流程，配一套能跑的检查器。引擎与全部素材取自 [Nutlope/hallmark](https://github.com/Nutlope/hallmark) v2.0.0（MIT），文件级完整保留；中文主题、中文门禁对照、中文口径、渲染层装配脚本为本包新增。

本文件说明中文层（中文文档、中文主题、中文口径）的构成与用法；引擎、素材与原版的完整对照见根目录 `README.md` 与 `docs/UPSTREAM-DIFF.md`，验收数据见 `docs/VERIFICATION.md`。

## 为什么有 v2

v1 是我的重写版：56 条自拟规则、零依赖 Python 检查器。它看起来能用，但拿原版测试样本一跑就露了底。

| 指标 | v1 | v2（原版引擎） |
| --- | --- | --- |
| 门禁条数 | 56（自拟） | 88（逐条锚定到具体声明与选择器） |
| 已知坏页检出（12 张样本，按条数计） | 28 / 48 = 58% | 48 / 48 = 100% |
| 原版判定合规的 7 张页面 | 7 张全部误报 | 7 张全部通过 |
| 主题 | 12 张自拟，规范与原版不兼容 | 4 张中文主题，通过 `theme.mjs validate`，可被原版抽牌命中 |
| 抽牌 / 账本 / 截图 / 图片库 | 无 | 全部可用 |
| demo 页 | 原版判 5 FAIL（自判通过） | 0 FAIL / 0 REFLEX / 0 WARN |

关键差异不是条数，是判定粒度：原版会指到"第 45 行 `padding: 10px 16px` 处有 `--space-4` 却写死"，v1 只能数"间距 token 用了几个"。这类检查重写不出来，只能复用。

## 目录

```
proofsheet-v3/
  LICENSE                        MIT 原文（保留出处）
  SKILL.md                       原版流程主文件（18 KB）
  scripts/sloplint.mjs           静态检查，88 条门禁
  scripts/sloplint-render.mjs    渲染层：多宽度截图、折叠线、横向滚动、对比度实测
  scripts/theme.mjs              主题抽牌、脚手架、校验、图片库
  scripts/refcheck.mjs           引用与素材核对
  scripts/capture.mjs            真实产品截图
  scripts/photos.json            755 张开放授权照片索引
  references/                    24 篇写作指导（craft / layout / imagery / flow / fonts …）
  references/themes/             50 张原版主题牌 + 4 张中文主题
  references/macrostructures/    21 种页面骨架
  references/genres/             4 类体裁口径
  scripts/setup-render.sh        一次性装渲染层依赖（写包内 .render/）
  scripts/render-check.sh        带渲染层的检查入口
  docs/SKILL-zh.md               六步流程、样签、豁免、中文口径
  docs/gates-zh.md               88 条门禁中文对照
  docs/UPSTREAM-DIFF.md          与原版的差异清单与还原方法
  docs/VERIFICATION.md           验收报告
  patches/                       唯一的代码补丁（CJK 分词）
  demo/bakery-zh.html            陶土主题示例页，静态 + 渲染双层干净
```

## 用法

```bash
# 看哪张主题适合这个需求
node scripts/theme.mjs deal --genre modern-minimal --prompt "城西面包房，每天两炉" --n 3

# 校验中文主题
node scripts/theme.mjs validate references/themes/*-zh.md

# 检查页面（静态）
node scripts/sloplint.mjs demo/bakery-zh.html

# 装渲染层（一次性，只写包内 .render/，约 130 MB 浏览器）
scripts/setup-render.sh

# 检查页面（含真实浏览器渲染）
scripts/render-check.sh demo/bakery-zh.html --genre modern-minimal
```

输出分四类：`FAIL` 底线必须改，`REFLEX` 可记名豁免，`WARN` 只报告，`WAIVED/REJECTED` 是豁免的受理与驳回。有任一 FAIL 即不可交付。

豁免写在样式表首行样签里：

```css
/* Hallmark · waive 47b · guard: 一个真实终端截图 · why: 终端就是产品本身 */
```

## 中文层做了什么

1. **四张中文主题**：陶土（到店型小生意）、铅字（读物与档案）、硫酸纸（规格与文档）、夜航（夜场与演出）。每张含完整 token、字体规则、表面规则、Range、Controls、Motion、Voice、Do-nots，对照度已过 4.5:1。
2. **88 条门禁中文对照**：`docs/gates-zh.md`，按类别排，每条给判据与修法，并注明"哪部分是脚本判、哪部分靠人判"。
3. **中文口径**：中文不用 em/en dash、不做字距拉伸、不用小型大写制造层级、正文字号不低于 16px、文案动词开头。这些引擎不管，写在 `docs/SKILL.md` 里。
4. **示例页**：`demo/bakery-zh.html`，一个面包房页面，用陶土主题，原版引擎判定 0 FAIL / 0 REFLEX / 0 WARN。

## 渲染层实测

v2.0 只做到静态层，渲染层空着，这是当时最大的缺口。现在补上了，并且能证明它有用：示例页在静态层是"全绿"，一上真实浏览器立刻被判出两条。

| 轮次 | 静态层 | 渲染层 | 渲染层判出的问题 |
| --- | --- | --- | --- |
| 修之前 | 0 FAIL / 0 REFLEX | 0 FAIL / 2 REFLEX | hero 在 1440×900 下只占 511px；三段正文 58% / 58% / 36% 宽且无体量 |
| 第一轮修改后 | 0 FAIL / 0 REFLEX | 1 FAIL / 2 REFLEX | 新引入 `min-height: 78vh`（门禁 6a：hero 不许用 vh）；hero 底部空 299px（门禁 79） |
| 收尾 | 0 FAIL / 0 REFLEX | 0 FAIL / 0 REFLEX | — |

也就是说：静态层看不见的问题，渲染层每轮都能抓到，而且是可复现、可定位到行与像素的。截图落在页面同级 `.hallmark/shots/`，共 5 张：1280×800、1440×900、1920×1080 折叠线，1440 与 375 整页。

## 已知边界

- 渲染层依赖不随包分发，首次用 `scripts/setup-render.sh` 装（puppeteer-core + Chromium headless shell，约 130 MB，只写包内 `.render/`）。`.render/` 与 `.hallmark/` 都可随时删，删了重装即可。
- 图片库索引在，但照片文件需按需下载（原版 `picture.mjs` 负责）。
- 中文主题没有配图（原版 50 张主题各带一张 jpg，中文主题未配），抽到中文牌时不给参考图。
- `photos` 的照片库为英文标签，`--subject` 需用英文；中文 subject 会返回"库里没有"。
- 引擎含英文文案检查（门禁 19、63、67），中文页面会漏掉一部分中文字面意义上的空话，这部分靠人读。

## 来源与许可

- 引擎与素材：Nutlope/hallmark v2.0.0，MIT，见 `LICENSE`；唯一代码修改见 `patches/0001-cjk-prompt-words.patch`。
- 中文主题、中文文档：本包原创。
- 本包不改变原版许可，二次分发请保留 `LICENSE` 与主题配图的逐张署名。
*（内容由AI生成，仅供参考）*
