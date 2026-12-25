// =====================================================================
// 图 11.2  用邻域集合操作求解 right-send 练习
// 原图：pipeline_typst/parallelprogramming/figures/rightgraph.png（1197×252 px）
// 5 个节点的路径图，彩色闭合曲线表示各节点的邻域/集合通信范围（Allgather）。
// =====================================================================
#import "../figkit.typ": *

#let W = 13
#let u = W / 1000
#let H = 210 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.42pt, lang: "en")

#let colors = (rgb("#111111"), rgb("#4caf50"), rgb("#e53935"), rgb("#2f6fd0"))
#let labels = ("Allgather", "Allgather", "Allgather", "Allgather")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 210), fill: white, stroke: none)

  // 5 个节点方框
  let xs = (32, 172, 316, 456, 596)
  for x in xs {
    rc(P(x, 35), P(x + 60, 95), fill: white, stroke: 1.1pt + ink)
  }
  // 竖直分隔线
  for x in (200, 400, 600, 800) {
    ln(P(x, 4), P(x, 165), thick: 0.44pt, fill: rgb("#555555"))
  }

  // 彩色闭合曲线：连接节点 i 与 i+1
  let loops = (
    ((40, 28), (128, 6), (232, 20), (230, 110), (120, 118), (36, 95), (18, 62)),
    ((178, 28), (270, 4), (360, 20), (362, 105), (260, 118), (176, 96), (160, 60)),
    ((320, 28), (415, 4), (500, 20), (504, 108), (400, 120), (318, 96), (302, 60)),
    ((458, 30), (540, 6), (620, 22), (625, 100), (535, 116), (456, 96), (442, 60)),
  )
  for (i, pts) in loops.enumerate() {
    blob(pts.map(p => P(p.at(0), p.at(1))), thick: 0.88pt, stroke-col: colors.at(i), samples: 10)
    // 箭头指向右侧节点内部
    let ax = 92
    ln(P(ax, 24), P(ax + 5, 18), thick: 0.88pt, fill: colors.at(i))
  }
  // 箭头头部（沿曲线指向右侧方框）——用短折线表示
  for (i, ax) in (72, 212, 356, 500).enumerate() {
    let c = colors.at(i)
    ln(P(ax, 28), P(ax + 35, 18), thick: 0.88pt, fill: c, arrow: true, scale: 0.55)
  }

  // 底部标签
  for (i, (x, s)) in ((150, labels.at(0)), (340, labels.at(1)), (520, labels.at(2)), (700, labels.at(3))).enumerate() {
    tx(P(x, 190), s, size: 6.07pt, fill: colors.at(i))
  }
})
