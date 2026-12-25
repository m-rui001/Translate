// 图 4.2：Schwarzschild 时空中光线弯折的 3D 示意图
#set page(width: 12cm, height: (12 * 240 / 534) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 534
#let H = 240
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 3D 嵌入图：中心黑洞、弯曲空间网格与一条红色光线
  let cx = 270
  let cy = 125
  // 网格椭圆（纬向）
  for k in range(0, 10) {
    let rxy = 30 + k * 22
    let ry = 10 + k * 7
    draw.circle(P(cx, cy + 10), radius: rxy * u, stroke: 0.5pt + rgb("#7a7a7a"))
  }
  // 经向线
  for a in range(0, 24) {
    let th = a / 24 * 2 * calc.pi
    let pts = ()
    for k in range(0, 10) {
      let r = 20 + k * 22
      pts.push((cx + r * calc.cos(th), cy + 10 - r * 0.32 * calc.sin(th) - 20 * calc.exp(-k / 4) * 2.2 * (0.5 + 0.5 * calc.sin(th))))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.45pt + rgb("#8a8a8a"))
  }
  // 中央黑洞
  draw.circle(P(cx, cy + 8), radius: 18 * u, fill: ink)
  // 红色光线：从右侧射入，绕过黑洞后向左上方偏折
  draw.catmull(P(520, 80), P(430, 85), P(360, 95), P(310, 108), P(280, 125), P(268, 150), P(280, 172), P(310, 185), P(350, 190), P(390, 194), stroke: 1.5pt + red)
  // 观测者/光源位置标记
  draw.circle(P(520, 80), radius: 3 * u, fill: ink)
  draw.content(P(520, 62), text(size: 7pt)[观测者])
})
