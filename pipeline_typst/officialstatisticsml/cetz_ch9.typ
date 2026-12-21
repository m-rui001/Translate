// ============================================================
//  第 9 章 CeTZ 重绘：领域适应与训练流程示意图（图 9.1–9.3）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let _ink = luma(30)
#let _st = (paint: _ink, thickness: 0.7pt)
#let _font = ("Noto Sans SC", "Microsoft YaHei")
#let _arr = (mark: (end: "stealth", scale: 0.7, fill: luma(70)))

#let _b(x, y, w, h, label, fill: luma(120), tc: white, size: 6.8pt) = {
  draw.rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: fill, stroke: (paint: luma(60), thickness: 0.6pt), radius: 0.02)
  draw.content((x, y), text(font: _font, size: size, fill: tc, label), anchor: "center")
}

// ---------- 图 9.1 属性特定模型的领域适应与训练流程 ----------
#let fig_9_1() = canvas({
  import draw: *
  _b(1.25, 2.55, 2.3, 1.25, [gBERT-base\ （基础模型）], fill: luma(45), size: 7.2pt)
  _b(4.7, 2.55, 2.1, 1.25, [SteA-BERT\ （领域适应模型）], fill: luma(120), size: 7.2pt)
  draw.line((2.45, 2.55), (3.6, 2.55), stroke: (paint: luma(80), thickness: 1.5pt), .._arr)
  draw.content((3.0, 3.35), text(font: _font, size: 5.8pt)[使用 580,000 条\ 招聘广告训练一周], anchor: "center")
  // 右侧三个属性模型
  _b(9.4, 4.05, 2.7, 0.95, [SteA-BERT 用于\ “申请类型”\ （属性特定模型）], fill: luma(145), size: 6.2pt)
  _b(9.4, 2.55, 2.7, 0.95, [SteA-BERT 用于\ “合同类型”\ （属性特定模型）], fill: luma(145), size: 6.2pt)
  _b(9.4, 1.05, 2.7, 0.95, […], fill: luma(145), size: 8pt)
  // 分支箭头
  draw.line((5.75, 2.55), (6.65, 2.55), stroke: (paint: luma(80), thickness: 1.5pt))
  draw.line((6.65, 2.55), (6.65, 4.05), stroke: (paint: luma(80), thickness: 1.5pt))
  draw.line((6.65, 2.55), (6.65, 1.05), stroke: (paint: luma(80), thickness: 1.5pt))
  draw.line((6.65, 4.05), (8.0, 4.05), stroke: (paint: luma(80), thickness: 1.5pt), .._arr)
  draw.line((6.65, 2.55), (8.0, 2.55), stroke: (paint: luma(80), thickness: 1.5pt), .._arr)
  draw.line((6.65, 1.05), (8.0, 1.05), stroke: (paint: luma(80), thickness: 1.5pt), .._arr)
  draw.content((7.3, 4.75), text(font: _font, size: 5.8pt)[使用 4,221 条已标注\ 招聘广告训练 20 分钟], anchor: "center")
  draw.content((7.3, 3.25), text(font: _font, size: 5.8pt)[使用 1,584 条已标注\ 招聘广告训练 20 分钟], anchor: "center")
}, padding: 0.2)

// ---------- 图 9.2 基于 gBERT-base 与 SteA-BERT 训练属性特定模型 ----------
#let fig_9_2() = canvas({
  import draw: *
  _b(1.55, 2.5, 2.6, 1.45, [gBERT-base\ （基础模型）], fill: luma(45), size: 7.6pt)
  _b(9.1, 3.95, 2.65, 0.82, [SteA-BERT 用于\ “申请类型”], fill: luma(120), size: 6.6pt)
  _b(9.1, 2.5, 2.65, 0.82, [SteA-BERT 用于\ “合同类型”], fill: luma(120), size: 6.6pt)
  _b(9.1, 1.05, 2.65, 0.82, [SteA-BERT 用于\ ……], fill: luma(120), size: 6.6pt)
  draw.line((2.85, 2.5), (3.7, 2.5), stroke: (paint: luma(80), thickness: 1.5pt))
  draw.line((3.7, 2.5), (3.7, 3.95), stroke: (paint: luma(80), thickness: 1.5pt))
  draw.line((3.7, 2.5), (3.7, 1.05), stroke: (paint: luma(80), thickness: 1.5pt))
  draw.line((3.7, 3.95), (7.7, 3.95), stroke: (paint: luma(80), thickness: 1.5pt), .._arr)
  draw.line((3.7, 2.5), (7.7, 2.5), stroke: (paint: luma(80), thickness: 1.5pt), .._arr)
  draw.line((3.7, 1.05), (7.7, 1.05), stroke: (paint: luma(80), thickness: 1.5pt), .._arr)
  draw.content((5.6, 4.35), text(font: _font, size: 6.4pt)[训练], anchor: "center")
  draw.content((5.6, 2.9), text(font: _font, size: 6.4pt)[训练], anchor: "center")
  draw.content((5.6, 1.45), text(font: _font, size: 6.4pt)[训练], anchor: "center")
}, padding: 0.2)

// ---------- 图 9.3 冻结预训练编码器、仅训练分类层的检验 ----------
#let fig_9_3() = canvas({
  import draw: *
  let stack(x, body-label) = {
    _b(x, 0.35, 1.85, 0.55, [输入], fill: luma(150), size: 7.6pt)
    _b(x, 2.05, 2.75, 1.65, body-label, fill: luma(70), size: 7.6pt)
    _b(x, 3.75, 2.75, 0.68, [分类头], fill: luma(140), size: 7.6pt)
    _b(x, 4.75, 1.6, 0.5, [输出], fill: luma(200), tc: _ink, size: 7.4pt)
    // 向上箭头
    draw.line((x, 0.65), (x, 1.15), stroke: (paint: luma(100), thickness: 1.4pt), .._arr)
    draw.line((x, 2.9), (x, 3.35), stroke: (paint: luma(100), thickness: 1.4pt), .._arr)
    draw.line((x, 4.12), (x, 4.45), stroke: (paint: luma(100), thickness: 1.4pt), .._arr)
  }
  stack(2.25, [gBERT-base 主体\ （冻结）])
  stack(7.35, [SteA-BERT 主体\ （冻结）])
}, padding: 0.2)
