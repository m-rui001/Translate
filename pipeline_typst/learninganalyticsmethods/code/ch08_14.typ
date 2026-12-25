// code/ch08_14.png：代码运行结果表格（手写 Typst 表格，内容与原截图逐项一致）
// 原图 860×50 px；页面按原图比例。
#set page(width: 309.60pt, height: 18.00pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 7.2pt, fill: black)
#set par(leading: 0.55em, spacing: 0pt)
#pad(left: 3pt, top: 1.5pt)[
#text(size: 5.6pt)[
#table(
  columns: (auto, auto, auto, auto, auto),
  align: center + horizon,
  stroke: (x, y) => if y == 0 { (top: 0.5pt) } else if y == 2 { (bottom: 0.5pt) } else { none },
  inset: (x: 4pt, y: 0.8pt),
  [*International*], [*Midwest*], [*Northeast*], [*South*], [*West*],
  [32], [77], [110], [168], [52],
)
]]
