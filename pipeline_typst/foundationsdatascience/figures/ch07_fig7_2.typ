// 图 7.2：球面上的两个点簇及其在平面上的投影
#set page(width: 15cm, height: 8.52cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1243.0
#let PH = 706.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

// 实线椭圆（用于左右两个投影簇）
#let ell(cx, cy, rx, ry, stroke: 1.2pt, fill: none, dash: none) = {
  let pts = range(0, 65).map(i => {
    let t = i / 64 * 2 * calc.pi
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: (paint: black, thickness: 1.2pt, dash: dash), fill: fill)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(360, 5), P(360, 690), stroke: 1.0pt)
  draw.line(P(160, 238), P(1080, 238), stroke: 1.0pt)

  // 左侧虚线椭圆与两个黑点簇
  ell(360, 267, 132, 268, dash: "dashed")
  // 顶部簇（位于 (0,1) 附近）
  let top-pts = ((-38, 32), (-16, 24), (8, 27), (28, 20), (40, 40), (-26, 12), (18, 8))
  for (dx, dy) in top-pts {
    draw.circle(P(360 + dx, 52 + dy), radius: 9 * u, stroke: 1.1pt, fill: white)
  }
  // 底部簇（位于 (0,-1) 附近）
  let bot-pts = ((-34, 6), (-20, 25), (4, 17), (28, 30), (38, 9), (18, -8), (-8, -9))
  for (dx, dy) in bot-pts {
    draw.circle(P(360 + dx, 465 + dy), radius: 9 * u, stroke: 1.1pt, fill: white)
  }
  // 中心红点
  draw.circle(P(360, 238), radius: 10 * u, fill: rgb("#cc2222"))

  // 标签
  draw.content(P(255, 45), anchor: "center", text(size: 13pt)[$(0, 1)$])
  draw.content(P(255, 420), anchor: "center", text(size: 13pt)[$(0, -1)$])

  // 右侧两个重叠的小椭圆（两个簇的投影）
  ell(805, 212, 46, 38)
  ell(810, 288, 46, 38)
  // 上方（绿）簇
  for (dx, dy) in ((-20, -6), (-6, -13), (10, -11), (19, -2), (-12, 8), (4, 9)) {
    draw.circle(P(800 + dx, 210 + dy), radius: 5 * u, stroke: 1.0pt, fill: white)
  }
  draw.circle(P(800, 204), radius: 5 * u, fill: rgb("#2e8b57"))
  // 下方（蓝）簇
  for (dx, dy) in ((-18, 7), (-4, 0), (12, 4), (20, 14), (-8, 18), (7, 20)) {
    draw.circle(P(810 + dx, 288 + dy), radius: 5 * u, stroke: 1.0pt, fill: white)
  }
  draw.circle(P(810, 295), radius: 5 * u, fill: rgb("#1f4e9f"))
  draw.content(P(940, 238), anchor: "center", text(size: 13pt)[$(3, 0)$])
})
