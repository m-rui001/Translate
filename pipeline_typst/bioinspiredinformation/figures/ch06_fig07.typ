// =====================================================================
//  图 ch06_fig07 —— 置位时间（Set Time）随置位电压（Set Voltage）的变化（半对数坐标）
//  原图：figures/ch06_fig07.png（685×383），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 383, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 383 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let red = rgb("#d02020")

#context canvas({
  draw.rect(P(0, 0), P(W, 383), fill: white, stroke: none)

  let ax0 = 82
  let ax1 = 680
  let ay0 = 12
  let ay1 = 336
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.4pt))
  let X(v) = ax0 + (ax1 - ax0) * v / 4.0
  let Y(l) = ay1 - (ay1 - ay0) * (l + 5) / 7
  for v in (0.0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0) {
    ln((X(v), ay1), (X(v), ay1 + 8), stroke: st(ink, 1.3pt))
    txt(X(v), ay1 + 31, str(v), size: 16pt, anchor: if v == 4.0 { "east" } else { "center" })
  }
  for e in (-5, -4, -3, -2, -1, 0, 1, 2) {
    ln((ax0, Y(e)), (ax0 - 9, Y(e)), stroke: st(ink, 1.3pt))
    txt(ax0 - 14, Y(e), text(size: 14pt)[10#super[#(e)]], size: 14pt, anchor: "east")
  }
  txt(28, (ay0 + ay1) / 2, [置位时间（s）], size: 18pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 64, [置位电压（V）], size: 20pt)

  let data = ((0.15, 10), (0.18, 2), (0.28, 0.35), (0.38, 0.15), (0.8, 0.008), (1.0, 0.0055),
    (1.5, 0.0015), (2.5, 0.00045), (3.0, 0.0002), (3.5, 0.00012))
  let pts = ()
  for (v, t) in data { pts.push((X(v), Y(calc.log(t / 2.302585)))) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.6pt))
  for (v, t) in data {
    circle(X(v), Y(calc.log(t / 2.302585)), 5.5, fill: red, stroke: st(rgb("#7a1010"), 0.5pt))
  }
})
