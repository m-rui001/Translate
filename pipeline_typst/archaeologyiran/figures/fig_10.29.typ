// =====================================================================
// 图 10.29 —— 刻铭碗（Obv. / Rev.）的铭文摹本与音译
// 原图：figures/fig_10.29.jpg（530×382）
// 说明：左右两个圆形碗的俯视摹本，内分若干横栏，栏内排列楔形文字符号；
//       下方为 Obv.（正面）与 Rev.（背面）的音译释文。
//       楔形符号以简化笔画（三角楔 + 竖/横线）示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 530
#let H = 382
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

// 简化楔形符号：以中心 (cx, cy) 画若干楔形三角形与线条，seed 决定形态
#let wedge(cx, cy, s: 1.0, rot: 0deg) = {
  // 单个楔：尖端朝右的小三角
  draw.line(P(cx - 6 * s, cy - 2.5 * s), P(cx + 5 * s, cy), P(cx - 6 * s, cy + 2.5 * s), close: true, fill: black, stroke: none)
  draw.line(P(cx - 6 * s, cy), P(cx - 10 * s, cy), stroke: (paint: black, thickness: 0.45pt))
}
// 组合符号（若干楔与笔画）
#let sign(cx, cy, sx: 1.0, variant: 0) = {
  if variant == 0 {
    wedge(cx - 3, cy - 4, s: sx)
    wedge(cx - 3, cy + 4, s: sx)
    draw.line(P(cx + 6, cy - 7), P(cx + 6, cy + 7), stroke: (paint: black, thickness: 0.5pt))
  } else if variant == 1 {
    wedge(cx - 2, cy, s: 1.0 * sx)
    draw.line(P(cx - 6, cy - 6), P(cx + 7, cy - 6), stroke: (paint: black, thickness: 0.5pt))
    draw.line(P(cx + 2, cy - 6), P(cx + 2, cy + 7), stroke: (paint: black, thickness: 0.5pt))
  } else if variant == 2 {
    draw.line(P(cx - 7, cy - 5), P(cx + 6, cy - 5), stroke: (paint: black, thickness: 0.45pt))
    draw.line(P(cx - 7, cy), P(cx + 6, cy), stroke: (paint: black, thickness: 0.45pt))
    wedge(cx, cy + 5, s: 0.9 * sx)
  } else if variant == 3 {
    wedge(cx - 4, cy - 5, s: 0.9 * sx)
    wedge(cx - 4, cy + 3, s: 0.9 * sx)
    draw.line(P(cx + 2, cy - 6), P(cx + 8, cy - 6), stroke: (paint: black, thickness: 0.45pt))
    draw.line(P(cx + 6, cy - 6), P(cx + 6, cy + 5), stroke: (paint: black, thickness: 0.45pt))
  } else {
    draw.line(P(cx - 6, cy + 5), P(cx + 6, cy - 5), stroke: (paint: black, thickness: 0.5pt))
    wedge(cx - 2, cy + 3, s: 0.8 * sx)
    draw.line(P(cx + 3, cy - 5), P(cx + 3, cy + 6), stroke: (paint: black, thickness: 0.45pt))
  }
}

// 在一条横栏内均匀布置 5 个符号
#let row(y, xs, variants) = {
  for (i, x) in xs.enumerate() {
    sign(x, y, variant: variants.at(i))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左：Obv.（正面） ----------------
  draw.circle(P(110, 140), radius: 106 * u, fill: white, stroke: (paint: black, thickness: 0.8pt))
  // 内部分栏横线（按碗壁弦长截断）
  let obv-lines = (72, 100, 128, 156, 184, 212)
  for yy in obv-lines {
    let dy = yy - 140
    let half = calc.sqrt(106 * 106 - dy * dy)
    draw.line(P(110 - half + 2, yy), P(110 + half - 2, yy), stroke: (paint: black, thickness: 0.5pt))
  }
  // 栏内符号
  row(86, (55, 78, 104, 140, 168), (3, 0, 4, 3, 0))
  row(114, (44, 72, 100, 130, 158, 176), (0, 4, 1, 4, 0, 3))
  row(142, (42, 68, 96, 128, 156, 176), (0, 1, 4, 3, 4, 0))
  row(170, (44, 72, 100, 132, 158, 176), (0, 4, 1, 3, 0, 4))
  row(198, (48, 76, 106, 138, 166), (0, 4, 3, 0, 4))

  // ---------------- 右：Rev.（背面），左缘有缺口 ----------------
  draw.circle(P(385, 140), radius: 105 * u, fill: white, stroke: (paint: black, thickness: 0.8pt))
  // 左侧缺口（小半圆凹口）
  draw.circle(P(290, 118), radius: 14 * u, fill: white, stroke: (paint: black, thickness: 0.8pt))
  let rev-lines = (68, 98, 126, 154, 182, 210)
  for yy in rev-lines {
    let dy = yy - 140
    let half = calc.sqrt(105 * 105 - dy * dy)
    draw.line(P(385 - half + 2, yy), P(385 + half - 2, yy), stroke: (paint: black, thickness: 0.5pt))
  }
  row(82, (372, 396, 424, 450, 472), (0, 3, 4, 1, 0))
  row(112, (346, 372, 398, 426, 452, 474), (1, 3, 1, 4, 1, 3))
  row(140, (340, 366, 392, 420, 448, 474), (4, 1, 3, 4, 1, 4))
  row(168, (342, 368, 396, 424, 452, 474), (1, 4, 1, 3, 4, 1))
  row(196, (350, 378, 406, 434, 460), (3, 1, 4, 1, 0))

  // ---------------- 图题 ----------------
  draw.content(P(110, 275), text(size: 10pt)[正面], anchor: "center")
  draw.content(P(385, 275), text(size: 10pt)[背面], anchor: "center")

  // ---------------- 音译释文 ----------------
  // Obv.
  draw.content(P(78, 310), text(size: 5.6pt)[1], anchor: "center")
  for (i, line) in (
    "ĝeš nim",
    "ĝeš ᵈtul₂-₂",
    "ĝeš nim",
    "ĝeš ᵈtul₂-₂",
  ).enumerate() {
    draw.content(P(95, 306 + i * 15), text(size: 7.0pt)[#line], anchor: "west")
  }
  // Rev.
  draw.content(P(352, 310), text(size: 5.6pt)[1], anchor: "center")
  for (i, line) in (
    "ḫe-eš ni-im",
    "ḫe-eš tu-ul-",
    "ṣi₂-pa₂-a-tum",
    "u₃ i-ṣi₂ a-pu-ni",
  ).enumerate() {
    draw.content(P(368, 306 + i * 15), text(size: 7.0pt)[#line], anchor: "west")
  }
})