// 经典 MDS 与 isotonic MDS 的二维投影对比（5 种颜色簇）。原图 1632×960。
#set page(width: 15cm, height: 8.824cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 15.0 / 1632
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#let pts_color = (rgb("#4daf4a"), rgb("#e41a1c"), rgb("#000000"), rgb("#4dd0e1"), rgb("#1f78b4"))

// 一个小面板：簇中心 + 散布
#let panel(x0, x1, y0, y1, title, xlab, ylab, centers) = {
  draw.content(P((x0 + x1) / 2, 44), text(size: 4.7pt, weight: "bold")[#title], anchor: "center")
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标 x,y ∈ [-60, 55] / [-50, 40]
  let px(v) = x0 + (x1 - x0) * (v + 62) / 118
  let py(v) = y1 - (y1 - y0) * (v + 50) / 95
  for (ci, (col, ctr, cnt, sx, sy)) in centers.enumerate() {
    for k in range(cnt) {
      let x = ctr.at(0) + (rnd(ci * 100 + k, 1) - 0.5) * 2 * sx
      let y = ctr.at(1) + (rnd(ci * 100 + k, 2) - 0.5) * 2 * sy
      draw.circle(P(px(x), py(y)), radius: 7 * u, fill: col, stroke: none)
    }
  }
  // 刻度
  for v in (-40, -20, 0, 20, 40) {
    draw.line(P(px(v), y1), P(px(v), y1 + 12), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 40), text(size: 4.2pt)[#v], anchor: "center")
  }
  for v in (-40, -20, 0, 20) {
    draw.line(P(x0 - 12, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 38, py(v)), text(size: 4.2pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 900), text(size: 4.7pt)[#xlab], anchor: "center")
  draw.content(P(48, (y0 + y1) / 2), text(size: 4.7pt, rot(-90deg, reflow: true)[#ylab]), anchor: "center")
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1632, 960), fill: white, stroke: none)
  let classic = (
    (pts_color.at(0), (-39, 26), 13, 26, 14),    // 绿：左上
    (pts_color.at(1), (10, -10), 13, 18, 14),    // 红：中下
    (pts_color.at(2), (-26, -30), 15, 13, 9),    // 黑：左下
    (pts_color.at(3), (29, 0), 10, 8, 6),        // 青：右中
    (pts_color.at(4), (44, 3), 12, 8, 5),        // 蓝：最右
  )
  let iso = (
    (pts_color.at(0), (-39, 25), 13, 24, 12),
    (pts_color.at(1), (-10, -12), 12, 17, 12),
    (pts_color.at(2), (-27, -32), 15, 14, 10),
    (pts_color.at(3), (22, 1), 9, 8, 6),
    (pts_color.at(4), (42, 3), 13, 9, 5),
  )
  panel(152, 730, 152, 742, "经典 MDS", "mds[, 1]", "mds[,2]", classic)
  panel(975, 1554, 152, 742, "保序 MDS", [isomds#raw("$points[, 1]")], [isomds#raw("$points[,2]")], iso)
})
