// 图 5.13  初始椭圆不变量上的电子：左 135 keV、右 320 MeV 横向相空间分布及匹配椭圆
// 原图 326×95 px（低分辨率双联图）：虚线匹配椭圆 + 横向轴线 + 离散点
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.2cm, height: 3.56cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4pt)
#let W = 326
#let H = 95
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let black = rgb("#222222")

#let ell(cx, cy, rx, ry, n: 72) = range(n + 1).map(i => {
  let t = 2 * calc.pi * i / n
  P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两个面板：左 26..146，右 176..296（坐标框）
  for (ox, cx, rx, ry, seed) in ((26, 86, 38, 27, 1), (176, 236, 38, 27, 2)) {
    // 外框及刻度线
    draw.rect(P(ox, 12), P(ox + 120, 86), stroke: (paint: black, thickness: 0.35pt), fill: none)
    draw.line(P(ox, 45), P(ox + 120, 45), stroke: (paint: black, thickness: 0.35pt))
    draw.line(P(cx, 12), P(cx, 86), stroke: (paint: black, thickness: 0.35pt))
    // 匹配椭圆（虚线）
    draw.line(..ell(cx, 45, rx, ry), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
    // 离散粒子点
    for i in range(0, 26) {
      let ang = (i * 1.37 + seed * 0.6)
      let rr = 0.55 + 0.45 * calc.sin(i * 2.1 + seed)
      let px = cx + rx * rr * calc.cos(ang)
      let py = 45 + ry * 1.25 * calc.sin(ang) + 0.35 * ry * calc.sin(i * 1.1 + seed)
      draw.circle(P(px, py), radius: 0.6 * u, fill: black, stroke: none)
    }
    // 顶部标题
    draw.content(P(ox + 60, 6), anchor: "center", text(size: 4.6pt)[Zgoubi: Spop  13-10-2023])
  }
  // 面板下方轴标（极小字）
  draw.content(P(86, 91), anchor: "center", text(size: 3.6pt)[Y])
  draw.content(P(236, 91), anchor: "center", text(size: 3.6pt)[Y])
})
