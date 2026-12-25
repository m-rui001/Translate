// 《自发破缺对称性的有效场论》版式与公共组件
// 原作者：Tomáš Brauner（Springer, Lecture Notes in Physics 1023, 2024）
// 中文翻译：坟头草

#let c-accent = rgb("#1f4e79")
#let c-soft = rgb("#eef3f8")

// 带编号的行间公式：编号右对齐
#let eqn(num, body) = block(width: 100%, above: 0.72em, below: 0.72em)[
  #set par(first-line-indent: 0em, justify: false)
  #grid(columns: (1fr, 3.2em), align(center + horizon, body), align(right + horizon, text(size: 9.4pt, fill: luma(60))[#("(" + num + ")")]))
]

// 无编号行间公式
#let dmath(body) = block(width: 100%, above: 0.62em, below: 0.62em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, body)
]

// 图：图注置于 88% 宽块内，正文式两端对齐
#let figbox(num, cap, body, width: 80%) = block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, body)
  #v(0.2em)
  #block(width: 88%)[
    #set par(first-line-indent: 0em, justify: true, leading: 0.72em, spacing: 0.72em)
    #text(size: 9pt)[#text(weight: "bold")[图 #num]　#cap]
  ]
]

#let figimg(num, body, width: 80%) = figbox(num, body, image("../figures/fig_" + num.replace(".", "_") + ".png", width: width), width: width)
#let figcetz(num, cap, drawing, width: 78%) = figbox(num, cap, layout(size => {
  let natural = measure(drawing)
  let factor = calc.min(1.5, size.width * width / natural.width)
  scale(x: factor * 100%, y: factor * 100%, reflow: true, drawing)
}), width: width)

// 表题（置于表格上方）
#let tabcap(num, cap) = block(width: 100%, above: 0.85em, below: 0.25em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0em, justify: true, leading: 0.72em)
      #text(size: 9pt)[#text(weight: "bold")[表 #num]　#cap]
    ]
  ]
]

// 章首摘要
#let chapabstract(body) = block(width: 92%, above: 0.5em, below: 0.9em, inset: (x: 10pt, y: 7pt), fill: c-soft, stroke: (left: 2pt + c-accent))[
  #set par(first-line-indent: 0em, leading: 0.78em, justify: true)
  #text(size: 9.6pt)[#text(weight: "bold", fill: c-accent)[摘要]　#body]
]

// 重要提示灰块
#let notebox(body) = block(width: 96%, above: 0.65em, below: 0.65em, inset: (x: 9pt, y: 6pt), fill: luma(242))[
  #set par(first-line-indent: 0em, leading: 0.78em, justify: true)
  #text(size: 9.7pt)[#body]
]

// 例题小标题与例题块
#let example(title, body) = block(width: 100%, above: 0.75em, below: 0.75em, inset: (left: 8pt), stroke: (left: 1.6pt + luma(150)))[
  #set par(first-line-indent: 0em, leading: 0.8em, spacing: 0.62em, justify: true)
  #text(size: 9.8pt)[#text(weight: "bold")[例 #title]　#body]
]

// 参考文献条目：grid 悬挂对齐
#let refs(body) = block(width: 100%, above: 0.65em, below: 0.65em)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.76em, spacing: 0.42em)
  #set text(size: 9.2pt)
  #body
]
#let ref(n, body) = grid(columns: (1.9em, 1fr), column-gutter: 0.4em, align(right, text(size: 9.2pt)[#n.]), text(size: 9.2pt, body))

// 小标题（不计入目录）
#let subhead(body) = block(above: 0.9em, below: 0.8em)[
  #set par(first-line-indent: 0em)
  #text(weight: "bold", fill: c-accent, body)
]

// 表格统一样式
#let booktable(columns: 1, ..args) = table(
  columns: columns,
  stroke: 0.4pt + luma(170),
  inset: (x: 5pt, y: 4pt),
  align: left + horizon,
  ..args
)

#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt, lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.4em, below: 1.1em)[
      #set par(first-line-indent: 0em)
      #align(center, text(size: 19pt, weight: "bold", it.body))
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em)[
    #set par(first-line-indent: 0em)
    #text(size: 13.2pt, weight: "bold", fill: c-accent, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.8em)[
    #set par(first-line-indent: 0em)
    #text(size: 11.3pt, weight: "bold", fill: rgb("#233d5c"), it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.75em, below: 0.8em)[
    #set par(first-line-indent: 0em)
    #text(size: 10.5pt, weight: "bold", fill: luma(45), it.body)
  ]
  set math.equation(numbering: none)
  show figure: set par(first-line-indent: 0em, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0em, leading: 0.72em)
  show table: set par(first-line-indent: 0em, justify: false, leading: 0.72em)
  show table.cell: set text(size: 9.2pt)
  show list: set par(first-line-indent: 0em, justify: true, leading: 0.82em)
  show enum: set par(first-line-indent: 0em, justify: true, leading: 0.82em)
  set list(indent: 0.6em, body-indent: 0.45em)
  set enum(indent: 0.6em, body-indent: 0.45em)
  set block(breakable: true)
  body
}
