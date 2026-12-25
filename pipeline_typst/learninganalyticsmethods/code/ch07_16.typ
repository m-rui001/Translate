// code/ch07_16.png：代码运行结果表格（手写 Typst 表格，内容与原截图逐项一致）
// 原图 688×128 px；页面按原图比例。
#set page(width: 247.68pt, height: 46.08pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 7.2pt, fill: black)
#set par(leading: 0.55em, spacing: 0pt)
#pad(left: 4pt, top: 2pt)[
#raw(block: true, lang: "r", "summary(results$Final_grade)")
#v(4pt)
#table(
  columns: (auto, auto, auto, auto, auto, auto),
  align: (right, right, right, right, right, right),
  stroke: (x, y) => if y == 0 { (top: 0.5pt) } else if y == 2 { (bottom: 0.5pt) } else { none },
  inset: (x: 3pt, y: 1.2pt),
  [*Min.*], [*1st Qu.*], [*Median*], [*Mean*], [*3rd Qu.*], [*Max.*],
  [0.000], [5.666], [7.954], [7.254], [9.006], [10.000],
)
]
