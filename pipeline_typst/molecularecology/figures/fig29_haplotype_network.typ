// =====================================================================
// 图 29  蓝贻贝（Mytilus edulis）单倍型网络
// 原图：pipeline_typst/molecularecology/figures/fig29_haplotype_network.png（733×360 px）
// 圆圈 = 单倍型，面积 = 频率，扇区颜色 = 种群；连线 = 1 个突变步长，
// 线上的数字 = 额外突变步长，虚线 = 超过 60 个突变步长。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 733
#let H = 360 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "en")

#let c-spc = rgb("#fff2a8")
#let c-pma = rgb("#f6b26b")
#let c-mec = rgb("#b4a7d6")
#let c-pri = rgb("#6fa8dc")
#let c-ggm = rgb("#93c47d")
#let c-sma = rgb("#9fc5e8")

// 单色圆节点
#let node(x, y, r, col) = {
  cir(P(x, y), r * u, fill: col, stroke: 0.9pt + ink)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(733, 360), fill: white, stroke: none)

  // 边（先画，避免盖住节点）
  let edges = (
    ((52, 46), (120, 118), "1"), ((120, 118), (198, 179), "2"),
    ((198, 179), (300, 255), "5"), ((296, 71), (300, 255), "2"),
    ((300, 255), (405, 108), "5"), ((405, 108), (525, 253), "2"),
    ((525, 253), (565, 105), "1"), ((300, 255), (404, 255), "3"),
  )
  for ((x0, y0), (x1, y1), lab) in edges {
    ln(P(x0, y0), P(x1, y1), thick: 0.8pt, fill: rgb("#555555"))
    tx(P((x0 + x1) / 2, (y0 + y1) / 2 - 7), lab, size: 7pt)
  }
  // 虚线：超过 60 个突变步长（连接中心大节点与左下角单倍型）
  ln(P(198, 179), P(155, 333), thick: 0.8pt, fill: rgb("#555555"), dash: "dashed")

  // 节点
  node(52, 46, 21, c-spc)
  node(120, 118, 21, c-spc)
  node(300, 255, 21, c-mec)
  node(405, 108, 21, c-mec)
  node(525, 253, 21, c-mec)
  node(565, 105, 21, c-mec)
  node(296, 71, 21, c-ggm)
  node(404, 255, 21, c-pma)
  node(155, 333, 21, c-pma)

  // 中心大节点（三色饼图：黄 / 蓝 / 淡紫）
  let cx = 198
  let cy = 179
  let R = 43
  wedge(P(cx, cy), R * u, -50, 60, c-spc)
  wedge(P(cx, cy), R * u, 60, 100, c-sma)
  wedge(P(cx, cy), R * u, 100, 310, c-pri)
  wedge(P(cx, cy), R * u, 310, 400, c-mec)
  cir(P(cx, cy), R * u, fill: none, stroke: 1pt + ink)

  // 图例
  let leg = (("SPC", c-spc), ("PMA", c-pma), ("MEC", c-mec), ("PRI", c-pri), ("GGM", c-ggm), ("SMA", c-sma))
  for (i, (name, col)) in leg.enumerate() {
    let y = 135 + i * 27
    rc(P(655, y), P(677, y + 17), fill: col, stroke: 0.8pt + ink)
    tx(P(686, y + 9), name, size: 7pt, anchor: "west")
  }
})
