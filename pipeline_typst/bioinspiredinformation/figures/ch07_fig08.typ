// =====================================================================
//  图 ch07_fig08 —— Type 1 / Type 2 / Type 3 的 Memory window 箱线图，
//  每类含 C1（实线箱）与 C50（虚线箱）两组数据
//  原图：figures/ch07_fig08.png（685×538），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 538, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 538 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let blue = rgb("#1f4ea8")

// 箱线图：cx 中心，w 半宽，lo, q1, med, q3, hi
#let boxplot(cx, w, lo, q1, med, q3, hi, col, dashed: false, mean: none) = {
  let dash = if dashed { "dashed" } else { none }
  let s = st(col, 3.0pt, dash: dash)
  draw.line(P(cx, lo), P(cx, hi), stroke: s)
  draw.line(P(cx - w * 0.55, lo), P(cx + w * 0.55, lo), stroke: s)
  draw.line(P(cx - w * 0.55, hi), P(cx + w * 0.55, hi), stroke: s)
  draw.line(P(cx - w, q1), P(cx + w, q1), P(cx + w, q3), P(cx - w, q3), close: true, stroke: s, fill: white)
  draw.line(P(cx - w, med), P(cx + w, med), stroke: s)
  if mean != none {
    draw.rect(P(cx - 5, mean - 5), P(cx + 5, mean + 5), fill: white, stroke: st(ink, 1.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 538), fill: white, stroke: none)

  let ax0 = 92
  let ax1 = 672
  let ay0 = 12
  let ay1 = 444
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.8pt))
  let Y(v) = ay1 - (ay1 - ay0) * v / 25
  for v in (0, 5, 10, 15, 20, 25) {
    ln((ax0 - 8, Y(v)), (ax0, Y(v)), stroke: st(ink, 1.8pt))
    ln((ax1, Y(v)), (ax1 + 8, Y(v)), stroke: st(ink, 1.8pt))
    ln((ax0, Y(v)), (ax0 + 8, Y(v)), stroke: st(ink, 1.8pt))
    ln((ax1, Y(v)), (ax1 - 8, Y(v)), stroke: st(ink, 1.8pt))
    txt(ax0 - 14, Y(v), str(v), size: 18pt, anchor: "east")
  }
  txt(28, (ay0 + ay1) / 2, [存储窗口], size: 20pt, angle: 90deg)
  txt(146, ay1 + 32, [类型 1], size: 22pt)
  txt(368, ay1 + 32, [类型 2], size: 22pt)
  txt(588, ay1 + 32, [类型 3], size: 22pt)

  // Type 1
  boxplot(146, 35, 1.0, 4.6, 6.8, 10.1, 18.6, ink, mean: 7.9)
  txt(146, Y(19.7), [×], size: 17pt, fill: rgb("#333333"))
  boxplot(258, 35, 0.7, 1.0, 4.8, 8.4, 11.3, ink, dashed: true, mean: 4.9)
  txt(258, Y(11.6), [×], size: 17pt, fill: rgb("#333333"))
  // Type 2
  boxplot(346, 35, 1.2, 3.4, 4.7, 7.4, 12.3, red, mean: 5.2)
  boxplot(458, 35, 0.9, 3.8, 6.0, 8.3, 11.4, red, dashed: true, mean: 6.1)
  txt(458, Y(11.6), [×], size: 17pt, fill: red)
  // Type 3
  boxplot(546, 35, 1.1, 4.5, 5.9, 7.4, 11.1, blue, mean: 6.0)
  boxplot(658, 35, 1.0, 5.1, 6.4, 8.8, 11.0, blue, dashed: true, mean: 6.9)

  // 图例（右上）
  let lg(y, col, dashed) = {
    let s = st(col, 3.0pt, dash: if dashed { "dashed" } else { none })
    draw.line(P(570, y + 11), P(618, y + 11), P(618, y), P(570, y), close: true, stroke: s)
    draw.line(P(570, y + 5), P(618, y + 5), stroke: s)
    txt(626, y + 5, if dashed { [C50] } else { [C1] }, size: 15pt, anchor: "west")
  }
  lg(30, ink, false)
  lg(60, ink, true)
  lg(92, red, false)
  lg(122, red, true)
  lg(152, blue, false)
  lg(184, blue, true)
  txt(553, 88, [×], size: 14pt, fill: rgb("#333333"))
  txt(588, 88, [×], size: 14pt, fill: rgb("#333333"))
})
