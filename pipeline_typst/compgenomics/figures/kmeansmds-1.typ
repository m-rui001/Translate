// k-means 结果的 MDS 二维投影（5 个簇以颜色区分）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 162
  let x1 = 880
  let y0 = 156
  let y1 = 760
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x ∈ [-55, 50]，y ∈ [-45, 35]
  let px(v) = x0 + (x1 - x0) * (v + 55) / 105
  let py(v) = y1 - (y1 - y0) * (v + 45) / 80
  // 各簇中心与散布
  let clusters = (
    (rgb("#f00000"), (-33, -24), 14, 9, 12),     // clu 1 红（左下）
    (rgb("#a020e0"), (-8, -10), 15, 8, 12),      // clu 5 紫（中部）
    (rgb("#c8e000"), (33, 4), 10, 6, 8),         // clu 2 黄绿（右侧）
    (rgb("#1020e0"), (-42, 24), 10, 8, 8),       // clu 4 蓝（左上）
    (rgb("#20e020"), (39, 4), 6, 5, 5),          // clu 3 绿（右侧）
  )
  for (ci, (col, ctr, cnt, sx, sy)) in clusters.enumerate() {
    for k in range(cnt) {
      let dx = (rnd(ci * 100 + k, 1) - 0.5) * 2 * sx
      let dy = (rnd(ci * 100 + k, 2) - 0.5) * 2 * sy
      let x = ctr.at(0) + dx
      let y = ctr.at(1) + dy
      // 避免左下簇与中部簇重叠过甚
      if ci == 0 and y > -12 { y = -14 - 8 * rnd(ci * 100 + k, 3) }
      draw.circle(P(px(x), py(y)), radius: 7 * u, fill: col, stroke: none)
    }
  }
  for v in (-40, -20, 0, 20, 40) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 42), text(size: 6.0pt)[#v], anchor: "center")
  }
  for v in (-40, -20, 0, 20) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 42, py(v)), text(size: 6.0pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(520, 910), text(size: 6.4pt)[mds[, 1]], anchor: "center")
  draw.content(P(54, 458), text(size: 6.4pt, rot(-90deg, reflow: true)[mds[, 2]]), anchor: "center")
  // 图例（右下）
  let leg = (("簇 1", "#f00000"), ("簇 5", "#a020e0"), ("簇 2", "#c8e000"), ("簇 4", "#1020e0"), ("簇 3", "#20e020"))
  for (i, (nm, col)) in leg.enumerate() {
    draw.rect(P(742, 630 + i * 28), P(776, 656 + i * 28), fill: rgb(col), stroke: none)
    draw.content(P(790, 643 + i * 28), text(size: 5.7pt)[#nm], anchor: "west")
  }
})
