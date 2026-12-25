// =====================================================================
// 图 4.9  4 个进程、每个保存 2 个元素的奇偶转置排序
// 原图：pipeline_typst/parallelprogramming/figures/swapsort2.png（1167×955 px）
// 每个进程持有两个相邻元素；四行展示转置排序的各个阶段。
// =====================================================================
#import "../figkit.typ": *

#let W = 12
#let u = W / 1167
#let H = 955 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1167, 955), fill: white, stroke: none)

  let xs = (10, 355, 700, 1045)
  let ys = (8, 242, 476, 710)
  let rows = (
    (47, 16, 25, 38),
    (14, 67, 23, 58),
    (14, 23, 67, 58),
    (12, 34, 56, 78),
  )
  for (ri, row) in rows.enumerate() {
    let y = ys.at(ri)
    for (ci, v) in row.enumerate() {
      rc(P(xs.at(ci), y), P(xs.at(ci) + 118, y + 112), fill: rgb("#eeeeee"), stroke: 1.4pt + ink)
      tx(P(xs.at(ci) + 59, y + 56), str(v), size: 12pt)
    }
  }
  // 各阶段比较箭头（4 个进程两两配对）
  let arrows = (
    (0, (0, 1)), (0, (2, 3)),
    (1, (1, 2)),
    (2, (0, 1)), (2, (2, 3)),
  )
  for (ri, (a, b)) in arrows {
    let x1 = xs.at(a) + 120
    let x2 = xs.at(b) - 2
    let yy = ys.at(ri) + 56
    ln(P(x1, yy), P(x2, yy), thick: 1.6pt, arrow: true, start-arrow: true, scale: 0.6)
  }

  // 图例
  ln(P(420, 900), P(620, 900), thick: 1.6pt, arrow: true, start-arrow: true, scale: 0.6)
  tx(P(640, 900), "已执行转置", size: 10pt, anchor: "west")
})
