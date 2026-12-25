// =====================================================================
//  图 ch03_fig12 —— 归一化偏差 σ/μ 随器件面积·厚度（Area · Thickness）变化：
//  LRS（蓝方块）与 HRS（红圆点）及各自拟合虚线
//  原图：figures/ch03_fig12.png（685×391），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 391, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 391 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let blue = rgb("#1f4ea8")

#context canvas({
  draw.rect(P(0, 0), P(W, 391), fill: white, stroke: none)

  let ax0 = 88
  let ax1 = 676
  let ay0 = 20
  let ay1 = 320
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.1pt))
  let X(n) = ax0 + (ax1 - ax0) * (calc.log(n / 100) / calc.log(100))
  let Y(v) = ay1 - (ay1 - ay0) * v / 1.55

  for v in (0, 0.5, 1.0, 1.5) {
    ln((ax0 - 8, Y(v)), (ax0, Y(v)), stroke: st(ink, 1.1pt))
    txt(ax0 - 12, Y(v), str(v), size: 14pt, anchor: "east")
  }
  for e in (2, 3, 4) {
    let xx = ax0 + (ax1 - ax0) * (e - 2) / 2
    ln((xx, ay1), (xx, ay1 + 7), stroke: st(ink, 1.1pt))
    ln((xx, ay0), (xx, ay0 + 5), stroke: st(ink, 1.1pt))
    txt(xx, ay1 + 24, text(size: 13pt)[10#super[#e]], size: 13pt)
  }
  txt(24, (ay0 + ay1) / 2, [Normalized Deviation($σ/μ$)], size: 14pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 62, [面积·厚度（μm²·nm）], size: 15pt)

  // 拟合虚线
  let c-blue = ()
  let c-red = ()
  for k in range(41) {
    let n = calc.pow(10, 2 + k / 40 * 2)
    let bi = 0.12 + 1.0 * calc.pow(100.0 / n, 0.55)
    let ri = 0.35 + 0.75 * calc.pow(100.0 / n, 0.35)
    c-blue.push((X(n), Y(bi)))
    c-red.push((X(n), Y(ri)))
  }
  draw.line(..c-blue.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 2.2pt, dash: "dashed"))
  draw.line(..c-red.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.2pt, dash: "dashed"))

  // 数据点
  let pts-red = ((220, 0.67), (290, 1.0), (470, 0.42), (650, 1.0), (900, 0.42), (1000, 0.30), (1200, 0.42),
    (1300, 0.39), (1500, 0.45), (1800, 0.32), (2200, 0.35), (3000, 0.38), (3500, 0.45), (4300, 0.48),
    (5600, 0.34), (10000, 0.62))
  for (n, v) in pts-red { circle(X(n), Y(v), 6, fill: red, stroke: none) }
  let pts-blue = ((210, 1.1), (380, 0.52), (460, 0.30), (680, 0.35), (800, 0.29), (860, 0.27), (1000, 0.23),
    (1400, 0.25), (1700, 0.15), (1900, 0.16), (2400, 0.19), (3100, 0.31), (3300, 0.13), (4500, 0.22),
    (5500, 0.28), (5700, 0.13), (10000, 0.30))
  for (n, v) in pts-blue { draw.rect(P(X(n) - 6, Y(v) - 6), P(X(n) + 6, Y(v) + 6), fill: blue, stroke: none) }

  // 图例
  draw.rect(P(558, 30), P(570, 42), fill: blue, stroke: none)
  txt(578, 36, [LRS], size: 13pt, anchor: "west")
  circle(564, 68, 6, fill: red, stroke: none)
  txt(578, 68, [HRS], size: 13pt, anchor: "west")
})
