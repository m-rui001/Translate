#import "../template.typ": *
// 目录页（罗马页码）
#pagebreak()
#set par(first-line-indent: 0pt, justify: false)
#align(center)[
  #text(size: 19pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[目　录]
]
#v(0.8em)
#show outline.entry: set text(size: 10pt)
#outline(title: none, depth: 2, indent: auto)
