// =====================================================================
// 图 ch12_fig06 —— 海冰分类混淆矩阵（TP/FP/FN/TN）与 准确率/精确率/召回率/IoU
// 原图 924×924：上部为大 TP/FP/FN/TN 色块与文字定义，下部四个指标的分式示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 924
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#e04040")
#let true-fill = rgb("#f7b0b0")
#let gray = rgb("#b8b8b8")

// 在区域画 TP/FP/FN/TN 示意（size 缩放比例，ov: 重叠比例）
#let confusion(x0, y0, s, show-标签s: false, show-tn: true) = {
  // 灰色背景（真水体）
  rect(x0, y0, x0 + s, y0 + s, fill: gray, stroke: 0.8pt)
  // 真实海冰（浅红实线）：左下偏移
  let t-x0 = x0 + s * 0.12; let t-y0 = y0 + s * 0.28
  let t-w = s * 0.46; let t-h = s * 0.55
  rect(t-x0, t-y0, t-x0 + t-w, t-y0 + t-h, fill: true-fill, stroke: (paint: red, thickness: 1.1pt))
  // 预测海冰（红色虚线框）：右上偏移
  let p-x0 = x0 + s * 0.34; let p-y0 = y0 + s * 0.10
  let p-w = s * 0.52; let p-h = s * 0.60
  // 重叠区 TP 深红
  let ox0 = calc.max(t-x0, p-x0); let oy0 = calc.max(t-y0, p-y0)
  let ox1 = calc.min(t-x0 + t-w, p-x0 + p-w); let oy1 = calc.min(t-y0 + t-h, p-y0 + p-h)
  rect(ox0, oy0, ox1, oy1, fill: rgb("#f06060"), stroke: none)
  // 预测框虚线
  draw.line(P(p-x0, p-y0), P(p-x0 + p-w, p-y0), P(p-x0 + p-w, p-y0 + p-h), P(p-x0, p-y0 + p-h), close: true, fill: none, stroke: (paint: red, thickness: 1.2pt, dash: "dashed"))
  if show-标签s {
    txt((ox0 + ox1) / 2, (oy0 + oy1) / 2, [$bold("TP")$], size: (8 + s * 0.03) * 1pt)
    txt(p-x0 + p-w * 0.78, oy0 + p-h * 0.12, [$bold("FP")$], size: (7 + s * 0.028) * 1pt)
    txt(t-x0 + t-w * 0.2, oy1 + t-h * 0.22, [$bold("FN")$], size: (7 + s * 0.028) * 1pt)
    if show-tn { txt(x0 + s * 0.86, y0 + s * 0.92, [$bold("TN")$], size: (7 + s * 0.022) * 1pt) }
  }
}

// 分式：分子画块、分母画块、横线、左侧名称
#let frac(标签, cx, cy, num, den, h: 88) = {
  txt(cx - 150, cy + 6, 标签, size: 11pt, weight: "bold", anchor: "west")
  txt(cx - 120, cy + 6, [$=$], size: 12pt)
  // 分子
  num((cx - 30, cy - 20 - 52))
  // 分数线
  ln(((cx - 60, cy), (cx + 140, cy)), stroke: (paint: black, thickness: 1.6pt))
  // 分母
  den((cx - 30, cy + 20))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上部：大示意与图例 =================
  confusion(20, 20, 400, show-标签s: true)
  // 图例
  let lx = 470
  // 预测海冰（红虚线）
  draw.line(P(lx, 34), P(lx + 120, 34), P(lx + 120, 76), P(lx, 76), close: true, fill: none, stroke: (paint: red, thickness: 1.2pt, dash: "dashed"))
  txt(lx + 140, 56, [预测海冰], size: 11pt, weight: "bold", anchor: "west")
  rect(lx, 100, lx + 120, 142, fill: true-fill, stroke: (paint: red, thickness: 1.1pt))
  txt(lx + 140, 122, [真实海冰], size: 11pt, weight: "bold", anchor: "west")
  rect(lx, 166, lx + 120, 208, fill: gray, stroke: 0.8pt)
  txt(lx + 140, 188, [真实水体], size: 11pt, weight: "bold", anchor: "west")
  // 四行文字定义
  let defs = (
    [#strong[TP:] true 海冰 pixels which are predicted as #strong[海冰] pixels],
    [#strong[FP:] true 水体 pixels which are predicted as #strong[海冰] pixels],
    [#strong[FN:] true 海冰 pixels which are predicted as #strong[水体] pixels],
    [#strong[TN:] true 水体 pixels which are predicted as #strong[水体] pixels],
  )
  for i in range(4) {
    txt(410, 250 + i * 32, defs.at(i), size: 9pt, anchor: "west")
  }

  // ================= 下部：四个指标 =================
  // 准确率 = (TP+TN)/(TP+FP+FN+TN)
  // 分子：小方块 TP + TN
  txt(10, 492, [准确率], size: 11pt, weight: "bold", anchor: "west")
  txt(120, 492, [$=$], size: 12pt)
  // 分子小图
  rect(250, 400, 320, 470, fill: gray, stroke: 0.6pt)
  rect(268, 416, 306, 452, fill: true-fill, stroke: (paint: red, thickness: 0.7pt))
  rect(278, 426, 300, 446, fill: rgb("#f06060"), stroke: none)
  txt(289, 436, [$bold("TP")$], size: 8pt)
  txt(310, 462, [$bold("TN")$], size: 7pt)
  // 分母大图
  confusion(236, 492, 200)
  ln(((236, 480), (760, 480)), stroke: (paint: black, thickness: 1.6pt))

  // 精确率 = TP/(TP+FP)
  txt(460, 436, [精确率], size: 11pt, weight: "bold", anchor: "west")
  txt(570, 436, [$=$], size: 12pt)
  rect(650, 376, 706, 456, fill: rgb("#f06060"), stroke: none)
  txt(678, 416, [$bold("TP")$], size: 10pt)
  ln(((646, 480), (760, 480)), stroke: (paint: black, thickness: 1.6pt))
  rect(680, 500, 745, 592, fill: true-fill, stroke: (paint: red, thickness: 1pt))
  rect(680, 540, 724, 592, fill: rgb("#f06060"), stroke: none)
  txt(702, 566, [$bold("TP")$], size: 10pt)
  txt(732, 516, [$bold("FP")$], size: 9pt)

  // 召回率 = TP/(TP+FN)
  txt(10, 724, [召回率], size: 11pt, weight: "bold", anchor: "west")
  txt(96, 724, [$=$], size: 12pt)
  rect(250, 676, 330, 762, fill: rgb("#f06060"), stroke: none)
  txt(290, 719, [$bold("TP")$], size: 11pt)
  ln(((220, 780), (420, 780)), stroke: (paint: black, thickness: 1.6pt))
  rect(250, 800, 360, 890, fill: true-fill, stroke: (paint: red, thickness: 1pt))
  rect(258, 812, 342, 880, fill: rgb("#f06060"), stroke: none)
  txt(320, 830, [$bold("TP")$], size: 10pt)
  txt(246, 862, [$bold("FN")$], size: 10pt)

  // IoU = TP/(TP+FP+FN)
  txt(460, 676, [$bold("IoU")$], size: 11pt, anchor: "west")
  txt(530, 676, [$=$], size: 12pt)
  rect(640, 616, 696, 700, fill: rgb("#f06060"), stroke: none)
  txt(668, 658, [$bold("TP")$], size: 10pt)
  ln(((590, 720), (770, 720)), stroke: (paint: black, thickness: 1.6pt))
  // 分母组合图
  rect(620, 770, 760, 890, fill: gray, stroke: 0.6pt)
  rect(620, 790, 710, 890, fill: true-fill, stroke: (paint: red, thickness: 0.9pt))
  rect(650, 740, 755, 840, fill: none, stroke: (paint: red, thickness: 0.9pt, dash: "dashed"))
  rect(620, 830, 710, 890, fill: rgb("#f06060"), stroke: (paint: red, thickness: 0.9pt))
  txt(664, 858, [$bold("TP")$], size: 10pt)
  txt(716, 758, [$bold("FP")$], size: 9pt)
  txt(636, 875, [$bold("FN")$], size: 9pt)
})
