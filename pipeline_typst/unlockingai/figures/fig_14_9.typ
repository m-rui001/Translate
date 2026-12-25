// =====================================================================
// 图 14.9  两种工况下的频域响应放大图（上/下两面板）
// 原图：fig_14_9.png（851×640 px）。蓝色实测曲线（含毛刺），顶部红色
// 阈值带，x≈1.5e4 Hz 处黑色竖直虚线，左图两侧有短竖线标记。
// 曲线按原图走势合成近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 851
#let H = 640
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#0a10f0")
#let red = rgb("#e86a6a")

#let interp(f, pts) = {
  if f <= pts.at(0).at(0) { return pts.at(0).at(1) }
  for i in range(pts.len() - 1) {
    let a = pts.at(i); let b = pts.at(i + 1)
    if f <= b.at(0) {
      let t = (f - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + (b.at(1) - a.at(1)) * t
    }
  }
  pts.at(pts.len() - 1).at(1)
}

#canvas({
  draw.rect(P(0, 0), P(851, 640), fill: white, stroke: none)
  let X(f) = 60 + ((calc.log(f) / calc.log(10)) - 2) / ((calc.log(40000) / calc.log(10)) - 2) * 760
  // 两面板
  let panels = (
    (y0: 20, ph: 262, top: 0.62, cy: 0.42,
      pts: ((100, 0.38), (200, 0.36), (400, 0.42), (1000, 0.48), (3000, 0.48), (6000, 0.42), (9000, 0.30), (13000, 0.30), (17000, 0.45), (20000, 0.62), (26000, 0.62), (32000, 0.55), (40000, 0.50))),
    (y0: 360, ph: 260, top: 0.58, cy: 0.40,
      pts: ((100, 0.62), (200, 0.58), (400, 0.50), (800, 0.42), (1600, 0.36), (3000, 0.35), (6000, 0.36), (10000, 0.42), (15000, 0.56), (18000, 0.50), (22000, 0.58), (28000, 0.44), (34000, 0.40), (40000, 0.38))),
  )
  for (pi, pn) in panels.enumerate() {
    let y0 = pn.y0; let ph = pn.ph
    let Y(v) = y0 + ph - v * ph
    // 红色阈值带
    draw.rect(P(60, y0), P(820, Y(pn.top)), fill: red, stroke: none)
    // 网格
    for f in (100, 1000, 10000) {
      draw.line(P(X(f), y0), P(X(f), y0 + ph), stroke: 0.4pt + luma(190))
      draw.content(P(X(f), y0 + ph + 14), text(size: 10pt)[$10^#(calc.floor((calc.log(f) / calc.log(10))))$], anchor: "center")
    }
    for k in range(1, 6) {
      let yy = y0 + ph * k / 6
      draw.line(P(60, yy), P(820, yy), stroke: (paint: luma(180), thickness: 0.4pt, dash: "dotted"))
    }
    draw.rect(P(60, y0), P(820, y0 + ph), fill: none, stroke: 0.9pt + luma(60))
    // 蓝色曲线 + 毛刺
    let pts = ()
    for i in range(0, 241) {
      let lf = 2.0 + i * ((calc.log(40000) / calc.log(10)) - 2) / 240
      let v = interp(lf, pn.pts)
      let noise = if lf < 2.6 or (lf > 3.7 and lf < 4.0) { 0.03 * calc.sin(i * 13.7) * calc.sin(i * 3.1) } else { 0.004 * calc.sin(i * 9.1) }
      pts.push(P(60 + i * 760 / 240, Y(calc.min(0.98, calc.max(0.02, v + noise)))))
    }
    draw.line(..pts, stroke: 1.4pt + blue)
    // 黑色竖虚线 x≈1.5e4
    draw.line(P(X(15000), y0), P(X(15000), y0 + ph), stroke: (paint: black, thickness: 1pt, dash: (4pt, 4pt)))
    // 左侧短竖线标记（两处）
    draw.line(P(94, Y(0.52)), P(94, Y(0.66)), stroke: 1.6pt + blue)
    if pi == 1 {
      draw.line(P(810, Y(0.36)), P(810, Y(0.28)), stroke: 1.6pt + blue)
    }
    // 轴标题
    draw.content(P(440, y0 + ph + 40), text(size: 13pt)[频率（Hz）], anchor: "center")
  }
})
