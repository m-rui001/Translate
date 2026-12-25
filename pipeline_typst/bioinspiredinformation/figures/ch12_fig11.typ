// =====================================================================
//  图 ch12_fig11 —— 静态偏置电压 u_DC 对悬臂梁静态位移 x 的调谐曲线
//  纵轴 x [nm]（0–600），横轴 u_DC [mV]（−300–0）；
//  蓝色拟合曲线随偏置电压升高单调衰减，橙色点为实验数据
//  原图：figures/ch12_fig11.png（685×458）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 458, wcm: 13.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 13.0cm, height: 458 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let bluec = rgb("#1f6fb5")
#let orangec = rgb("#e87820")

#context canvas({
  draw.rect(P(0, 0), P(685, 458), fill: white, stroke: none)

  let x0 = 70
  let x1 = 640
  let y0 = 28
  let y1 = 392
  let X(v) = x0 + (v + 300) / 300 * (x1 - x0)
  let Y(v) = y1 - v / 600 * (y1 - y0)

  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  for v in (-300, -250, -200, -150, -100, -50, 0) {
    let x = X(v)
    draw.line(P(x, y1), P(x, y1 - 5), stroke: st(ink, 0.7pt))
    txt(x, y1 + 18, [#v], size: 10pt)
  }
  for v in (0, 100, 200, 300, 400, 500, 600) {
    let y = Y(v)
    draw.line(P(x0, y), P(x0 + 5, y), stroke: st(ink, 0.7pt))
    txt(x0 - 8, y, [#v], size: 10pt, anchor: "east")
  }
  txt(x0 - 30, 210, [x [nm]], size: 12pt, angle: 90deg)
  txt(530, 436, [u], size: 13pt, style: "italic")
  txt(548, 442, [直流], size: 10pt)
  txt(610, 436, [[mV]], size: 12pt)

  // 蓝色拟合曲线：近似 exp((u+170)/150) 型衰减
  let pts = ()
  for i in range(61) {
    let v = -300 + i * 5
    let x = 600 * calc.pow(calc.max(0, 1 - (v + 300) / 300), 3.0)
    pts.push((X(v), Y(x)))
  }
  pl(pts, stroke: st(bluec, 1.2pt))

  // 实验数据点
  let data = ((-250, 395), (-200, 265), (-150, 150), (-100, 65), (-50, 20), (0, 0))
  for (v, x) in data {
    circle(X(v), Y(x), 3.6, fill: orangec, stroke: st(rgb("#8a4a10"), 0.5pt))
  }
})