// =====================================================================
//  图 ch03_fig10 —— 电成形电压随 HfOx 厚度变化（2, 5, 8 nm 三个数据点及误差棒）
//  原图：figures/ch03_fig10.png（685×452），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 452, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 452 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let blue = rgb("#1f4e9c")

#context canvas({
  draw.rect(P(0, 0), P(W, 452), fill: white, stroke: none)

  let ax0 = 110
  let ax1 = 680
  let ay0 = 8
  let ay1 = 376
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.1pt))
  let X(v) = ax0 + (ax1 - ax0) * (v - 1.7) / 6.6
  let Y(v) = ay1 - (ay1 - ay0) * (v - 1.95) / 0.88

  for v in (2.0, 2.2, 2.4, 2.6, 2.8) {
    ln((ax0, Y(v)), (ax0 - 8, Y(v)), stroke: st(ink, 1.1pt))
    txt(ax0 - 16, Y(v), str(v), size: 16pt, anchor: "east")
  }
  for v in (2.1, 2.3, 2.5, 2.7) { ln((ax0, Y(v)), (ax0 - 4, Y(v)), stroke: st(ink, 0.9pt)) }
  for v in (2, 4, 6, 8) {
    ln((X(v), ay1), (X(v), ay1 + 9), stroke: st(ink, 1.1pt))
    txt(X(v), ay1 + 30, str(v), size: 16pt)
  }
  for v in (3, 5, 7) { ln((X(v), ay1), (X(v), ay1 + 4), stroke: st(ink, 0.9pt)) }
  txt(34, (ay0 + ay1) / 2, [电铸电压（V）], size: 16pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 72, [HfOx 厚度（nm）], size: 17pt)

  let fit = ((2, 2.35), (5, 2.426), (8, 2.503))
  draw.line(..fit.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#888888"), 2.2pt, dash: "dashed"))

  let data = ((2, 2.35, 0.012), (5, 2.42, 0.078), (8, 2.52, 0.088))
  for (x, v, e) in data {
    draw.line(P(X(x), Y(v - e)), P(X(x), Y(v + e)), stroke: st(blue, 2.0pt))
    ln((X(x) - 12, Y(v - e)), (X(x) + 12, Y(v - e)), stroke: st(blue, 2.0pt))
    ln((X(x) - 12, Y(v + e)), (X(x) + 12, Y(v + e)), stroke: st(blue, 2.0pt))
    circle(X(x), Y(v), 9, fill: blue, stroke: none)
  }
})
