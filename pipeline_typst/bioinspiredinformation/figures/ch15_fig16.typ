// =====================================================================
//  图 ch15_fig16 —— 不同集成电路（IC Number 3–9）的单脉冲能耗
//  纵轴 Energy per Spike (fJ)（0–1.4），棒棒糖式竖线 + 圆点标记
//  原图：figures/ch15_fig16.png（685×567）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 567, wcm: 13.0)
#let (P, rect, circle, txt, ln, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.u)
#set page(width: 13.0cm, height: 567 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 567), fill: white, stroke: none)

  let x0 = 96
  let x1 = 640
  let y0 = 28
  let y1 = 486
  let X(i) = x0 + (i - 2.5) / 7.0 * (x1 - x0)
  let Y(v) = y1 - v / 1.4 * (y1 - y0)

  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.9pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.9pt))
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4) {
    let y = Y(v)
    draw.line(P(x0, y), P(x0 - 6, y), stroke: st(ink, 0.7pt))
    txt(x0 - 10, y, [#(calc.round(v, digits: 1))], size: 10pt, anchor: "east")
  }
  for i in (3, 4, 5, 6, 7, 8, 9) {
    let x = X(i)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: st(ink, 0.7pt))
    txt(x, y1 + 18, [#i], size: 10pt)
  }
  txt(x0 - 36, 260, [每个脉冲的能量（fJ）], size: 11pt, angle: 90deg)
  txt((x0 + x1) / 2, y1 + 50, [IC 编号], size: 12pt)

  // 各 IC 的单脉冲能量测量值
  let data = ((3, 0.85), (4, 0.48), (5, 0.46), (6, 0.93), (7, 0.72), (8, 0.93), (9, 1.14))
  for (i, v) in data {
    draw.line(P(X(i), y1), P(X(i), Y(v)), stroke: st(ink, 2pt))
    circle(X(i), Y(v), 4.5, fill: ink, stroke: none)
  }
})