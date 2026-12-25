// =====================================================================
// 图 p124_0 —— 椭圆形湖盆的几何量：长轴 L_max、短轴 L_min、面积 A
// 原图：figures/fig_p124_0.png（607 × 355 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let H = 355 / 607 * W
#let u = W / 607
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(607, 355), fill: white, stroke: none)

  let cx = 340
  let cy = 212
  let rx = 192
  let ry = 86
  let blue = rgb("#3b6fb0")

  // 椭圆
  let epts = ()
  for i in range(73) {
    let a = i / 72 * 2 * calc.pi
    epts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..epts, close: true, stroke: 0.9pt)

  // 长轴双向箭头（椭圆上方）
  let ay = 78
  draw.line(P(cx - rx, ay), P(cx + rx, ay), stroke: 0.8pt + blue,
    mark: (start: "stealth", end: "stealth", fill: blue, scale: 0.75))
  draw.content(P(cx - 8, 56), text(size: 15pt)[L#sub[最大限度]], anchor: "center")

  // 短轴双向箭头（椭圆左侧）
  let ax = 108
  draw.line(P(ax, cy - ry), P(ax, cy + ry), stroke: 0.8pt + blue,
    mark: (start: "stealth", end: "stealth", fill: blue, scale: 0.75))
  draw.content(P(58, cy - 8), text(size: 15pt)[L#sub[分钟]], anchor: "center")

  // 面积 A
  draw.content(P(cx, cy), text(size: 18pt)[A], anchor: "center")
})
