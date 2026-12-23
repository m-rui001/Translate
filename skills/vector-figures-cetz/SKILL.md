---
name: vector-figures-cetz
description: '位图插图 → 矢量图（AI 手写 CeTZ / typed-smiles 重绘）与严格自审流程。用于 pipeline_typst/<book>/figures 的模糊位图转矢量、逐图严格审核与修补；成品与原始位图同目录（不再加 `_new`，不再复制 review 目录）.'
---

# 位图 → 矢量图（CeTZ / typed-smiles）重绘与严格自审

用户要求：**每一张矢量图都由 AI 手写代码生成，语义与原图一致，注释详细，代码优雅；禁止自动描摹算法（vtracer 等提取散点）**。有机化学结构必须用社区专业库。

## 1. 硬规则

- **禁止 vtracer 等自动描摹**（尤其禁止算法提取散点）；所有图形用 CeTZ 代码显式绘制。
- **有机化学结构（骨架式/反应式/配体/催化剂/表面活性剂）必须用 `@preview/typed-smiles:0.14.0`**（SMILES → 骨架式），不得手画苯环/碳链/骨架。
- **禁止 `<image>` 引用原图偷懒**；产物必须是纯矢量 SVG。
- 原图所有文字（中文/英文/数字/符号/上下标/单位/编号/图例/轴标刻度/条件/产率/小字注释）必须完整重现；不加原图没有的内容。
- 页面宽高比与原图一致（width 按复杂度 8–20cm）。
- 代码注释用**中文、详细**，常量命名、helper 复用，结构优雅。
- **不替换书内插图**（`.typ`/PDF）直到用户审核通过；只写审核目录。
- 原图 + 新图放同一文件夹（`pipeline_typst/<book>/figures/`）：`<stem>.png` 为原图，`<stem>.typ` 为 AI 手写源码，`<stem>.svg` 为编译产物；**文件名不加 `_new` 后缀**。审核通过后直接把 `figures.typ` 中该图 `path` 改为 `.svg`（保留原 w/h）。

## 2. 目录约定

```
work/vector_review/<book>/
  <name>.png            原图（硬链接/拷贝）
  <stem>.typ        AI 手写 CeTZ / typed-smiles 源码
  <stem>.svg        由上面 .typ 编译的矢量图
  report.json           每图记录 {original,new,source,status,method,code}
  index.html            原图/新图并排对比页（含源码链接）
work/vector_review/index.html     全部书目总览
work/scratch/audit/<stem>_cmp.png   审核用上下对照图（上原图、下重绘）
```

两者（`.typ` + `.svg`）齐全才算 `converted`；缺一个记为 `pending`。

## 3. 工具脚本（都在 `pipeline_typst/tools/`）

| 脚本 | 用途 |
|---|---|
| `vectorize_figures.py` | 旧候选筛选（features/suitable）与 vtracer 版；仅用于找候选清单（`image_features`/`suitable`），不再当最终方案 |
| `vector_review_build.py [--book <book>]` | 扫描审核目录 → 生成 `report.json` + 逐书 `index.html` + 总览 `index.html` |
| `vector_audit_cmp.py <stem>... \| --all` | 重编 SVG、渲染 PNG、拼上下对照图 `work/scratch/audit/<stem>_cmp.png` |

常用：
```bash
cd /e/Translate
python -X utf8 pipeline_typst/tools/vector_review_build.py --book <book>
python -X utf8 pipeline_typst/tools/vector_audit_cmp.py <stem>
python -X utf8 pipeline_typst/tools/vector_audit_cmp.py --all   # ~2 分钟
```

## 4. 重绘技术要点（踩过的坑）

### CeTZ 基础

```typst
#set page(width: W*1cm, height: H*1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.0": canvas, draw   // 用 typed-smiles 时必须 0.5.3
#context canvas({                             // typed-smiles 需要 context
  draw.rect(P(0,0), P(W, H), fill: white, stroke: none)  // 关键：白色满幅底板固定 bbox！
  ...
})
```

- **canvas 第一句画满幅白色矩形**：否则 CeTZ 按内容包围盒自动裁切，整幅坐标漂移（曾漂移 11px/34px）。全部图统一这样做。
- 坐标沿用原图像素（左上原点、y 向下），`#let P(x, y) = (x*u, -y*u)` 换算，便于逐点对照原图；`u = 画布宽cm / 原图宽px`。
- **原图 PNG 常把前一幅图 + 英文图注一起截进来**：`fig_5_40.png` 顶部是整幅 Figure 5.39 + 英文 caption，下面才是 Figure 5.40；`fig_3_16/3_22/3_29/3_39/4_12/4_61/4_94/4_98/5_14/5_31/5_35/5_40/5_43/5_47/5_65/5_69/5_76/6_18` 共 18 张都这样。正文已有前图的中文图注，所以必须裁掉顶部重复内容，否则前图会在成品里出现两次且夹带英文 caption；`fig_3_32` 则相反：顶部多截了正文表 3.3 的整张表（与 Typst 表重复）。审查时先看原始 `.png` 与 `<stem>_preview.png`，确认图内是否只剩当前编号的图。裁剪已验证做法（CeTZ y 向下坐标系）：只保留 `y >= Y0` 时把 `P(x,y)` 改为 `(x*u, (y-Y0)*u)`、page height 改为 `(H-Y0)*u*1cm`，并同步 `figures.typ` 里该图 `h`（w 不变）；**不要只改 page height 不偏移 P，否则裁到的是上半部分**（曾把表 3.32 裁成只剩表格、坐标图消失）。裁剪后必须渲染 PDF 页或预览确认当前图完整、顶部无残留前图/英文图注。
- **`draw.arc` 的 `position` 是弧的起点**（在椭圆上），不是圆心！圆心 = 起点 − r·(cos start, sin start)；角度在 canvas 的 y 向上坐标系里算，换算屏幕 y 时用 `y_screen − r*sin(θ)`。弧方向画反会导致罐顶下凹/罐底上凸。
- **旋转文字坑**：`draw.content(..., rotate: -90deg)` 参数无效；用 `text(size: ..., rotate(-90deg, reflow: true)[...])` 或 `angle:`；`rotate` 文字若 bbox 越出页面会把整幅内容带偏、右缘被裁（典型 `fig_3_21`、`fig_5_79`），加 `reflow: true` 并检查包围盒。
- `box()` 内 `return` 会吞掉所有 `draw.*`（`fig_4_97` 坐标轴全丢）；helper 内不要 return。
- `.map()` 回调内 `draw.*` 静默丢失（见 typst-book-zh skill），用 `for` 循环。
- 箭头方向一致性：箭头翼线方向注意 y 翻转；箭头头部 `mark` 或手画翼线都要渲染核对指向。
- 字号：缩放回原图宽度后应与原图字号接近（原图 14–18px 字高 ≈ 9–12pt，取决于 u）；同一张图字号层级一致。
- **行距必须大于字号**：`lines-at(cx, cy, lh, rows)` 类辅助里 `lh` 要与字体 pt 匹配——`1pt ≈ 2.66px`（14cm/1062px 画布），9.7pt 字高约 26px 而 `lh: 22` 会让相邻行压字（`fig_4_62` 曾整框文字重叠）。多字号混排时按最大字号留 ≥1.15 倍行距，或把 `t-lg/t-md/t-sm` 降到与 `lh` 匹配；改完渲染对照图确认文字不再压线。
- **图内文字可能是图源自带的英文图注/表**：`fig_5_31` 顶部曾把 Figure 5.30 整幅散点图 + 英文图注当成图 5.31 的一部分重绘（原 PNG 是联合截图）；图内出现了其他编号的 `Figure X.Y:`、`Table X` 或整块表格时，先核对当前 `id`，多半是裁剪残留而非原图内容，应裁掉而不是照抄。
- **数据/几何图不要只凭“轮廓正确”判 PASS**：`fig_6_14` 的响应曲面曾画成倾斜平面（高度场未按压力 S 形上升 + 绘制顺序错误），与原图的弯曲 S 面语义不符；曲面/热图要检查 z 值范围、极值位置、曲面弯曲方向和前后遮挡顺序（背面先画、前面后画）。

### typed-smiles（有机结构首选）

```typst
#import "@preview/typed-smiles:0.14.0": smiles-cetz
#context canvas(length: L * 1cm, {   // 关键：键长由 canvas 的 length 决定
  smiles-cetz("{R^(1)}c1ccc(CO)cc1", origin: P(80, 76), color: false,
              font-size: 8pt, bond-stroke: 1.1pt, rotation: 90deg, mirror: "horizontal")
})
```

- **键长由 `canvas(length: …)` 决定，不是 `scale`！** `scale` 只影响字号/线宽。正确做法：令 `bond-px` = 原图一个键长的像素数，`L = bond-px * u`，`P(x,y) = (x/bond-px, -y/bond-px)`，画布 `length: L*1cm`，`smiles-cetz` 坐标直接是键长单位，生成键长/键角天然与原图同尺度。若误用 `scale` 会导致分子巨大被裁（`fig_4_26`）或过小。
- 参数：`origin` = 分子**中心**；`color: false` 单色黑（原书黑色骨架）；`font-size` 原子标签字号；`bond-stroke` 键线粗细（小尺度双键看不清时调小 `bond-stroke`）；`rotation` / `mirror: "horizontal"|"vertical"` 调整朝向与原图一致。
- 自定义标签：`{R^(1)}`（上标，括号语法！不能嵌套花括号）、`{PPh_2}`、`{NH_4^+}`、`{OMe}`、`{Rh}`；电荷 `charge-style: "circled"`（圆圈正负号）；`[O]` 避免多余 H；`abbreviate: ("OMe","CO2Me","OEt","CF3","CO2H","CO2-","NHAc",...)`；`show-h`、`lone-pairs`、`atom-annotations` 按需。
- 原图用 `(CH2)₇`/`(CH2)₈` 等括号缩写时，不要展开整条长链导致挤占版面；可画短链 + 括号下标文字（或 `{R}` 标签）保持与原图一致。
- 大环双膦配体（BiPhePhos 等）或带 NHC/Mes 的配合物（Grubbs–Hoveyda 等）typed-smiles 自动排版会重叠/崩坏时，图例部分可保留 CeTZ 手绘（保留 OMe/tBu/O/P/P∩P 标签与对称结构），主循环里的分子仍优先 SMILES。
- typed-smiles 用了 cetz 0.5.3；同一文件里其余 CeTZ 调用必须统一 `@preview/cetz:0.5.3`，不能与 0.5.0 混用。

### 常见原图语义元素

- 曲线图/柱状图：数据点必须按原图像素逐点量取（别凭印象），柱高/误差棒/图例符号/轴范围/刻度都要核对；散点标记形状（○□△◇×★）与空心/实心别画错。
- 设备/流程/相图：罐体、泵、阀、换热器、塔、仪表位号、管线箭头、两相/三相颜色、循环连接逐一对应。
- 照片类子图：用灰阶/色带矢量示意近似，位置、尺寸、文字须一致，并在汇报里注明「示意近似」。
- 3D 曲面/CFD 云图：定性重绘，峰位、颜色、坐标与标注对应即可，注明近似。

## 5. 并行重绘工作流（subagent）

- 先筛候选（`image_features`/`suitable` 得 40–80% 候选），把适合的图分片写 `work/scratch/<book>_slice_N.txt`。
- **每个 `task` agent 一次 8–12 张**（agent 预算约 200–300 req / 上下文 500K；超过 10 张会提前收尾）。每张给的契约：读原图 → 测量 → 写 `.typ` → `typst compile --format svg` → 渲染 PNG 对照 → 修 → 下一张。范例 `fig_4_14.typ` 可作模板。
- 长任务会分多波（wave）；每波完成后按「文件缺失」重新分片补发。
- 工作完成后全局校验（最后一次编辑后）：
  ```bash
  # 1) 266 个 typ 全部复编，0 error；SVG 无 <image>；无 TODO/@ref
  # 2) vector_review_build.py --book <book>    重生成 report/index
  # 3) vector_audit_cmp.py --all             刷新全部对照图
  ```

## 6. 严格自审（用户不逐张看，AI 必须自己逐张审）

用户明确说「太多了我审核不过来 你自己一张张审核 要严格」。做法：

1. 先 `vector_audit_cmp.py --all` 生成 266 张上下对照图（原图在上、重绘在下）。
2. **20 个审核 agent 并行，每个 13–14 张**，另派收尾 agent 补「只看图未读源码」或未闭环的图。
3. 每张审必须**源码字符串 + 对照图双核对**（只扫一眼对照图不能判 PASS）。

### 审核清单（逐条）

1. **文字完整性**：原图每个文字（中文、英文、数字、符号、上下标、单位、编号、图例、轴标与刻度、条件、产率、小字注释）逐条核对：在？一致？错/漏/多/断行错？特别注意小号上下标、括号、温度/时间/百分比、`°C`、`Y =`、`h`、`min`、`λ`、`ε` 等。
2. **无多余内容**：无原图没有的文字/记号；无占位、`TODO`、`@ref`。
3. **布局与几何**：元素数量、相对位置、顺序、朝向、连线/箭头方向、线型（实/虚/点/双线）、边框、分栏、行列对齐、图例颜色对应；语义一致。
4. **无裁切/重叠/溢出**：最右/最下/最长标签不能出页；元素不相压。
5. **数据与结构正确**：SMILES（环数、取代位置、双键、立体化学、缩写基团、电荷）与原图一致；曲线条数/走势、坐标范围/刻度、柱高数值、表格每格、设备位号、流程连接。
6. **风格合理**：缩放回原图宽度后字号可读且与原图接近，线宽/颜色基本一致，同图字号统一。

### 发现问题的处理

- 直接改 `.typ`（保持中文注释与优雅结构），用 `vector_audit_cmp.py <stem>` 重编并刷新对照图，**再看一次新对照图**确认修好。
- 纯排版差异但语义/文字一致（分子朝向翻转、间距略差）可 PASS，但在备注写明。
- 不可接受的口号式 PASS；汇报必须逐图一行：`<stem>  PASS | FIXED: <改了什么> | 备注`，汇总 `PASS x, FIXED x`。

### 本次（multiphaseprocesses，266 张）审查结果参考

- 266 张全部审核；约 **180+ 张做了实质修正**。
- 典型缺陷：柱高/散点数/曲线数据读错（`fig_4_116`、`fig_4_3`、`fig_4_100`、`fig_4_75`、`fig_2_6`）；错字（`fig_5_4` 转型→转置）；公式上下标/括号错（`fig_2_11`、`fig_3_36`、`fig_3_48`、`fig_5_9`）；方程行号缺失（`fig_5_8`）；图例被裁（`fig_3_73`）；SMILES 基团/链长错（`fig_4_27` (CH2)7、`fig_4_34`、`fig_4_10`）；轴标题旋转方向反（`fig_3_17`、`fig_4_113`）；箭头翼方向反（`fig_5_74`）；弧方向反（`fig_6_13`）；overlap/crop（`fig_3_21`、`fig_5_79`、`fig_5_38`、`fig_4_17`、`fig_4_6`）。
- 可接受差异（需在汇报里注明）：照片渐变/显微图为矢量示意近似；3D 曲面/CFD 云图定性近似；个别分子朝向镜像/旋转但连接正确；等高线/网格简化。
- 终检：`typ` 266 全部 compile 0 error、`<image>` 0、占位符 0、candidate=320 / converted=266、对照图 266/266 重建。

## 7. Subagent prompt 模板

### 重绘 agent（每批 ≤10 张）

> 用 AI 手写 CeTZ 代码把 `<book>` 的候选位图重绘成矢量图。有机结构必须用 `@preview/typed-smiles:0.14.0`（SMILES→骨架式），禁止手画苯环/碳链；禁止 vtracer 与 `<image>`。参考 `fig_4_14.typ`（page 尺寸比例、白色满幅底板固定 bbox、P(x,y) 像素坐标、中文常量与注释、typed-smiles 的 canvas length 键长设置）。每张：read 原图 → PIL 量坐标取色 → 写 `work/vector_review/<book>/<stem>.typ` → `typst compile --format svg`（0 error）→ 生成等宽 PNG 对照原图 → 修 → 下一张。只改分到的文件；不要动 report/index。完成后汇报每张 SMILES 要点与偏差。

### 审核 agent（每批 13–14 张）

> 逐张严格审核 `<book>` 的 CeTZ 重绘图：对照图 `work/scratch/audit/<stem>_cmp.png` + 原图 + `.typ` 源码。按审核清单 1–6 逐条核对（文字完整性、无多余、布局几何线型箭头颜色、无裁切重叠、数据/SMILES 正确、字号风格）。发现问题直接改 `.typ`，跑 `python -X utf8 pipeline_typst/tools/vector_audit_cmp.py <stem>` 重编刷新对照图并再看一次确认。汇报逐图 `<stem> PASS|FIXED … 备注`，汇总 PASS/FIXED，列不确定项。
