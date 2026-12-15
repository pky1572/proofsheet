# 验收报告

环境：Debian 12，Node v22.23.5，npm 10.9.9，Chromium headless shell 160.0.8195.19。
基线：`temp/upstream/skills/hallmark`（原版 v2.0.0 完整克隆）。

复制以下命令可逐项复现。

## 1. 脚本一致性

```bash
U=temp/upstream/skills/hallmark/scripts; V=output/proofsheet-v3/scripts
for f in sloplint.mjs sloplint-render.mjs refcheck.mjs theme.mjs capture.mjs picture.mjs imagegen.mjs photos.json; do
  cmp -s "$U/$f" "$V/$f" && echo "IDENTICAL $f" || echo "DIFF      $f"
done
```

结果：

```
IDENTICAL sloplint.mjs        IDENTICAL sloplint-render.mjs
IDENTICAL refcheck.mjs        DIFF      theme.mjs      ← 唯一差异，见 patches/
IDENTICAL capture.mjs         IDENTICAL picture.mjs    IDENTICAL imagegen.mjs
IDENTICAL photos.json
```

## 2. 判定输出逐字节对比

```bash
node output/proofsheet-v3/scripts/sloplint.mjs output/proofsheet-v3/scripts/fixtures --json > /tmp/v3.json
node temp/upstream/skills/hallmark/scripts/sloplint.mjs output/proofsheet-v3/scripts/fixtures --json > /tmp/up.json
cmp /tmp/v3.json /tmp/up.json && echo same
```

结果：`same`，36155 字节。fixtures 覆盖 12 个页面，含 eyebrown 正反例、tailwind 正反例、waiver、exemplars 四体裁。

## 3. 英文抽牌分值一致性

对每个 prompt 用 `--n 60 --json` 取出全部主题的 fit，按 slug 排序后差分。

```bash
cmp_fit(){ P="$1"; G="$2"
  A=$(node temp/upstream/skills/hallmark/scripts/theme.mjs deal --prompt "$P" --genre "$G" --n 60 --json | python3 -c "import json,sys;print('\n'.join(sorted(f\"{t['slug']}={t['fit']}\" for t in json.load(sys.stdin)['deal'])))")
  B=$(node output/proofsheet-v3/scripts/theme.mjs deal --prompt "$P" --genre "$G" --n 60 --json | python3 -c "import json,sys;print('\n'.join(sorted(f\"{t['slug']}={t['fit']}\" for t in json.load(sys.stdin)['deal'] if not t['slug'].endswith('-zh'))))")
  [ "$A" = "$B" ] && echo "SAME $P" || echo "DIFF $P"; }
cmp_fit "a coffee roaster landing page for wholesale beans" modern-minimal
cmp_fit "independent film festival programme, screenings and talks" atmospheric
cmp_fit "b2b saas platform for invoicing and payments" modern-minimal
cmp_fit "an architecture studio portfolio with technical drawings" editorial
cmp_fit "a bakery in the west end, sourdough and morning bread" playful
cmp_fit "a poetry journal, long essays and archives" editorial
cmp_fit "a synthwave arcade night, neon and chrome" atmospheric
cmp_fit "a law firm website, partners and practice areas" modern-minimal
cmp_fit "a brutalist record label, posters and releases" playful
cmp_fit "an eyewear shop, frames and fittings" modern-minimal
cmp_fit "a hiking gear shop, trails and weather" atmospheric
cmp_fit "a wedding photographer, portfolio and pricing" editorial
```

结果：12 / 12 `SAME`（50 个主题逐个 fit 值相同）。

## 4. 上游测试套件

```bash
node --test scripts/*.test.mjs
```

结果：`tests 23 / pass 23 / fail 0 / skipped 0`，23.6 秒。含 `sloplint-render.test.mjs` 与 `capture.test.mjs` 的真浏览器用例；须先 `source .render/env.sh` 并设置 `HALLMARK_TEST_PUPPETEER`（指向 puppeteer-core 入口 **文件**，ESM 不接受目录）、`HALLMARK_TEST_CHROME`。

## 5. 中文抽牌

```
"独立出版的杂志，长文专栏，档案馆资料，铅字印刷"  → 1. 铅字 (letterpress-zh)
"livehouse 夜场演出单，深夜音乐现场"              → 1. 夜航 (night-flight-zh)
"建筑事务所的项目图纸与产品手册，技术参数和系统文档" → 1. 硫酸纸 (tracing-paper-zh)
"陶艺工作室，手作器物，周末到店体验"              → 1. 陶土 (terracotta-zh)
```

修补前这四条全部只按 genre 随机，中文牌不会被命中。

## 6. 中文主题校验

```bash
for f in references/themes/*-zh.md; do node scripts/theme.mjs validate "$f"; done
```

结果：

```
letterpress-zh.md: ok (铅字, light/high-contrast-serif/neutral, 2583 bytes)
night-flight-zh.md: ok (夜航, dark/display-condensed/chromatic-amber, 2931 bytes)
terracotta-zh.md:   ok (陶土, light/roman-serif/warm, 2850 bytes)
tracing-paper-zh.md: ok (硫酸纸, light/grotesk-sans/cool, 2793 bytes)
```

## 7. 示例页双层检查

```bash
PROOFSHEET_RENDER=$PWD/.render bash scripts/render-check.sh demo/bakery-zh.html
```

结果：

```
render tier: 5 screenshots ... (1280x800, 1440x900, 1920x1080 folds; 1440 and 375 full pages)
sloplint: clean. 0 FAIL, 0 REFLEX, 0 WARN across 1 file(s).
```

## 8. 门禁对照完整性

```python
up = 从 references/gates.md 抽 (id, tier) 的表格行   # 88 条
zh = 从 docs/gates-zh.md 抽同位置 id                # 88 条
assert up - zh == set()
```

结果：缺失 0 条。分层：Floor 39、Reflex 48、Ledger 1。

## 9. 图片库

```
node scripts/theme.mjs photos --subject "sourdough bread on a wooden counter" --n 2
```

返回 2 张 Wikimedia Commons 图片，含 960/1280/1920 三档 srcset、尺寸、场景标签与逐张署名。中文 subject 返回 "nothing in the library fits"，属预期（库为英文标签）。

## 未覆盖项

- 未做 20 个真实站点的阈值校准（原版阈值本身即来自其作者校准，本包沿用，未二次调整）。
- 未对 50 张主题配图逐张人工比对 4 张中文主题的视觉搭配，中文主题无配图。
