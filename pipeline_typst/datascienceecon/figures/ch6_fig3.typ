// 图 6.3 按标的资产类别和基金策略分解的投资基金衍生品投资组合名义金额（2019 年第三季度）
// 原图 1150×538：六根 100% 堆叠柱（Bond、Equities、Hedge、Mixed、Other、All Funds）。
// 类别：COMM（深蓝）、CRDT（黄）、CURR（红橙）、EQUI（绿）、INTR（浅蓝）、OTHR（深绿）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1150
#let H = 538
#let wcm = 14.4
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(35)
#let grid = rgb("#d9d9d9")
#let c-comm = rgb("#2d3b9b")
#let c-crdt = rgb("#f9b017")
#let c-curr = rgb("#ea4b1f")
#let c-equi = rgb("#5fb708")
#let c-intr = rgb("#41a6d2")
#let c-othr = rgb("#006c0f")

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

// 六根柱的类别构成（百分比，自下而上）
#let cats = ("债券", "股票", "对冲", "混合", "其他", "全部基金")
#let centers = (208.5, 378.5, 549, 719.5, 890, 1059.5)
#let segs = (
  (comm: 0.0, crdt: 11.5, curr: 36.5, equi: 2.1, intr: 47.2, othr: 2.7),
  (comm: 0.3, crdt: 0.5, curr: 56.4, equi: 40.9, intr: 1.8, othr: 0.1),
  (comm: 1.6, crdt: 3.1, curr: 29.7, equi: 17.8, intr: 45.1, othr: 2.7),
  (comm: 0.8, crdt: 10.8, curr: 29.0, equi: 15.8, intr: 39.1, othr: 4.5),
  (comm: 1.6, crdt: 1.6, curr: 78.5, equi: 7.6, intr: 10.7, othr: 0.0),
  (comm: 0.3, crdt: 8.1, curr: 39.9, equi: 11.8, intr: 37.3, othr: 2.6),
)
#let colmap = (comm: c-comm, crdt: c-crdt, curr: c-curr, equi: c-equi, intr: c-intr, othr: c-othr)
#let order = ("comm", "crdt", "curr", "equi", "intr", "othr")
#let y0 = 465.0
#let sc = 3.835  // 每 1% 对应像素

#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)

  // 网格线（每 20% 一条水平线）
  for k in range(6) {
    let yy = 81.5 + k * 76.7
    draw.line(P(123.5, yy), P(1146, yy), stroke: 1pt + grid)
  }
  // 各柱的水平分隔网格线
  for xx in (123.5, 293.5, 464, 634.5, 805, 975.5, 1146) {
    draw.line(P(xx, 81.5), P(xx, 465), stroke: 1pt + grid)
  }

  // 堆叠柱
  for (i, d) in segs.enumerate() {
    let cx = centers.at(i)
    let acc = 0.0
    for key in order {
      let v = d.at(key)
      if v > 0 {
        let yb = y0 - acc * sc
        let yt = y0 - (acc + v) * sc
        draw.rect(P(cx - 34, yt), P(cx + 34, yb), fill: colmap.at(key), stroke: none)
      }
      acc += v
    }
  }

  // y 轴百分比刻度与标签
  for k in range(6) {
    let yy = 81.5 + k * 76.7
    draw.line(P(123.5, yy), P(114, yy), stroke: 0.8pt + ink)
    draw.content(P(108, yy), text(size: 13pt)[#(100 - k * 20)%], anchor: "east")
  }
  // 底部基线与左侧轴线
  draw.line(P(123.5, 81.5), P(123.5, 465), stroke: 0.8pt + ink)
  draw.line(P(115, 465), P(1146, 465), stroke: 0.8pt + ink)

  // 类别标签
  for (i, c) in cats.enumerate() {
    draw.content(P(centers.at(i), 497), text(size: 14pt)[#c], anchor: "center")
  }

  // 图例（上方三列两行）
  let items = (
    (64, 15, c-comm, "COMM"), (274, 15, c-curr, "CURR"), (510, 15, c-intr, "INTR"),
    (64, 34, c-crdt, "CRDT"), (274, 34, c-equi, "EQUI"), (510, 34, c-othr, "OTHR"),
  )
  for (lx, ly, col, lab) in items {
    draw.rect(P(lx, ly - 8), P(lx + 48, ly + 8), fill: col, stroke: none)
    draw.content(P(lx + 56, ly), text(size: 11.5pt)[#lab], anchor: "west")
  }
})
