// 本书表格位图重绘公共样式：Times New Roman、浅蓝表头、细灰网格线（与原书表格一致）。
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt, lang: "zh", region: "cn")

#let tab(
  cols: none,
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  head: (),
  rows: (),
  fs: 8.4pt,
  fill-head: rgb("#e8eef7"),
) = {
  set text(size: fs)
  table(
    columns: cols,
    align: align,
    stroke: (x, y) => if y == 0 {
      (top: 1.1pt + luma(70), bottom: 0.8pt + luma(70), left: 0.35pt + luma(160), right: 0.35pt + luma(160))
    } else {
      (top: 0.35pt + luma(150), bottom: 0.35pt + luma(150), left: 0.35pt + luma(160), right: 0.35pt + luma(160))
    },
    inset: (x: 3.2pt, y: 2.1pt),
    fill: (x, y) => if y == 0 { fill-head } else { white },
    table.header(..head.map(h => text(weight: "bold")[#h])),
    ..rows.flatten(),
  )
}
