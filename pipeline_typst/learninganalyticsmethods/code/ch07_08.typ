// code/ch07_08.png：代码运行结果表格（手写 Typst 表格，内容与原截图逐项一致）
// 原图 833×151 px；页面按原图比例。
#set page(width: 299.88pt, height: 54.36pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 7.2pt, fill: black)
#set par(leading: 0.55em, spacing: 0pt)
#pad(left: 4pt, top: 2pt)[
#raw(block: true, lang: "r", "events |>\n  summarise(across(c(Event.context, Component:Action), n_distinct))")
#v(5pt)
#table(
  columns: (auto, auto, auto, auto, auto, auto),
  align: (right, right, right, right, right, right),
  stroke: (x, y) => if y == 0 or y == 2 { (top: 0.5pt) } else { none },
  inset: (x: 2.5pt, y: 1.2pt),
  [*Event.context*], [*Component*], [*Event.name*], [*Log*], [*Action*],
  [1], [80], [13], [27], [80], [12],
)
]
