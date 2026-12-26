#import "@preview/chemformula:0.1.3": ch as chem

// 《电解槽、燃料电池与电池：分析建模》版式与公共组件
// 原书：J.W. Haverkort, Electrolysers, Fuel Cells and Batteries: Analytical modelling
// TU Delft OPEN Publishing, 2025, v1.2, CC BY 4.0
// 中文翻译：坟头草

#import "cetz_figs.typ": *

#let c-accent = rgb("#1f4e79")
#let c-soft = rgb("#eef3f8")

// 版式总入口，必须在 main.typ 中通过 #show: book 启用
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set heading(outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.4em, below: 1.1em)[
      #set par(first-line-indent: 0em, justify: false)
      #align(center, text(size: 18.5pt, fill: c-accent, it.body))
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em)[
    #set par(first-line-indent: 0em, justify: false)
    #text(size: 13pt, fill: c-accent, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em)[
    #set par(first-line-indent: 0em, justify: false)
    #text(size: 11.2pt, fill: rgb("#233d5c"), it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.8em)[
    #set par(first-line-indent: 0em, justify: false)
    #text(size: 10.4pt, fill: rgb("#1f4e79"), it.body)
  ]
  set math.equation(numbering: none)
  set list(indent: 0.6em, body-indent: 0.35em)
  set enum(indent: 0.6em, body-indent: 0.35em)
  show list: set par(first-line-indent: 0em)
  show enum: set par(first-line-indent: 0em)
  show list.item: it => grid(
    columns: (0.7em, 1fr),
    column-gutter: 0.45em,
    align: (left + top, left + top),
    text(fill: c-accent, weight: "bold")[•],
    [#set par(first-line-indent: 0em, justify: true, leading: 0.85em)
     #it.body]
  )
  show table: set par(first-line-indent: 0em, justify: false)
  show figure: set par(first-line-indent: 0em, justify: false)
  set footnote.entry(separator: line(length: 32%, stroke: 0.4pt + luma(140)))
  show footnote.entry: set par(first-line-indent: 0em, justify: true, leading: 0.68em)
  show footnote.entry: set text(size: 8.4pt)
  body
}

// 带编号的独立公式：居中公式 + 右侧编号
#let eqn(num, body) = block(width: 100%, above: 0.8em, below: 0.8em, breakable: false)[
  #grid(columns: (1fr, 3.2em), align(center + horizon, body),
        align(right + horizon, text(size: 9.5pt, fill: luma(60))[#("(" + num + ")")]))
]

// 无编号独立公式
#let diseq(body) = block(width: 100%, above: 0.7em, below: 0.7em, align(center, body))

// 插图：居中图片 + 88% 宽中文图注
#let figimg(num, cap, file, width: 80%) = block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, image(file, width: width))
  #v(0.28em)
  #align(center, block(width: 88%)[
    #set par(first-line-indent: 0em, justify: true, leading: 0.72em)
    #text(size: 9.2pt)[#text(weight: "bold")[图 #num]　#cap]
  ])
]

// CeTZ 重绘图：居中图形 + 88% 宽中文图注
#let figcetz(num, cap, body, width: 80%) = block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
  #set par(first-line-indent: 0em, justify: false)
  #let orig = (
    "1.2": "figures/fig1.2.png",
    "1.3": "figures/fig1.3.png",
    "2.1": "figures/fig2.1.png",
    "5.5": "figures/fig5.5.png",
    "7.1": "figures/fig7.1.png",
    "8.3": "figures/fig8.3.png",
  )
  #align(center, block(width: width, if num in orig { image(orig.at(num), width: 100%) } else { body }))
  #v(0.28em)
  #align(center, block(width: 88%)[
    #set par(first-line-indent: 0em, justify: true, leading: 0.72em)
    #text(size: 9.2pt)[#text(weight: "bold")[图 #num]　#cap]
  ])
]

// 表题（置于表格上方）
#let tabcap(num, cap) = block(width: 100%, above: 0em, below: 0.3em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, block(width: 88%)[
    #set par(first-line-indent: 0em, justify: true, leading: 0.72em)
    #text(size: 9.2pt)[#text(weight: "bold")[表 #num]　#cap]
  ])
]

// 表注
#let tabnote(body) = block(width: 100%, above: 0.2em, below: 0.5em)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.68em)
  #text(size: 8.2pt, fill: luma(55), body)
]

// 参考文献条目（悬挂缩进）
#let refitem(num, body) = block(width: 100%, above: 1.0em, below: 0.9em, breakable: true)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.82em)
  #set text(size: 9.3pt)
  #grid(columns: (2.3em, 1fr), column-gutter: 0.45em,
    align: (right + top, left + top), num, body)
]

// 习题标题
#let exer(num, title: none) = block(above: 1.0em, below: 0.42em)[
  #set par(first-line-indent: 0em)
  #text(size: 11pt, weight: "bold", fill: c-accent)[练习 #num#{
    if title != none { [　#title] }
  }]
]

// 居中带框重点公式（原书 boxed 公式）
#let boxed(body) = block(width: 100%, above: 0.8em, below: 0.8em)[
  #align(center, rect(inset: (x: 10pt, y: 7pt), stroke: 0.6pt + luma(80), body))
]
