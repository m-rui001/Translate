// =====================================================================
// 图 4.8  4 个元素上的奇偶转置排序（奇偶交换排序）
// 原图：pipeline_typst/parallelprogramming/figures/swapsort1.png（1167×1015 px）
// 4 行展示 4 个阶段；实心双箭头 = 本轮执行一次转置比较，点状双箭头 = 本轮不比较。
// =====================================================================
#import "../figkit.typ": *

#let W = 12
#let u = W / 1167
#let H = 1015 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1167, 1015), fill: white, stroke: none)

  let xs = (10, 355, 700, 1045)
  let ys = (8, 264, 516, 772)
  let rows = (
    (4, 1, 2, 3),
    (1, 4, 2, 3),
    (1, 2, 4, 3),
    (1, 2, 3, 4),
  )
  // 每行需要比较的列对（实线/虚线）
  let solid-pairs = (
    (0, 1), // 第 1 行：比较 (0,1)
  )
  for (ri, row) in rows.enumerate() {
    let y = ys.at(ri)
    for (ci, v) in row.enumerate() {
      rc(P(xs.at(ci), y), P(xs.at(ci) + 118, y + 112), fill: white, stroke: 1.4pt + ink)
      tx(P(xs.at(ci) + 59, y + 56), str(v), size: 12pt)
    }
  }

  // 行内比较箭头：按原图的阶段模式
  // 行 1：实线 (0,1)，点线 (2,3)
  // 行 2：实线 (1,2)
  // 行 3：点线 (0,1)，实线 (2,3)
  // 行 4：无
  let arrows = (
    (0, (0, 1), true), (0, (2, 3), false),
    (1, (1, 2), true),
    (2, (0, 1), false), (2, (2, 3), true),
  )
  for (ri, (a, b), solid) in arrows {
    let x1 = xs.at(a) + 120
    let x2 = xs.at(b) - 2
    let yy = ys.at(ri) + 56
    ln(P(x1, yy), P(x2, yy), thick: 1.6pt, arrow: true, start-arrow: true, scale: 0.6, dash: if solid { none } else { "dotted" })
  }

  // 图例
  ln(P(420, 960), P(620, 960), thick: 1.6pt, arrow: true, start-arrow: true, scale: 0.6)
  tx(P(640, 960), "已执行转置", size: 10pt, anchor: "west")
  ln(P(420, 995), P(620, 995), thick: 1.6pt, arrow: true, start-arrow: true, scale: 0.6, dash: "dotted")
  tx(P(640, 995), "无需转置", size: 10pt, anchor: "west")
})
