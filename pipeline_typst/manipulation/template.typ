// 机器人操作 —— 中文 Typst 版式模板
// Russ Tedrake, Robotic Manipulation: Perception, Planning, and Control
// 译：坟头草译

#let book-title = "机器人操作"
#let book-subtitle = "感知、规划与控制"
#let book-en = "Robotic Manipulation: Perception, Planning, and Control"
#let book-author = "Russ Tedrake"
#let book-translator = "坟头草译"

#let book-style(body) = {
set page(
  paper: "a4",
  margin: (left: 2.35cm, right: 2.35cm, top: 2.25cm, bottom: 2.35cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#666666"))
      #h(1fr)#book-title#h(1fr)
    ]
  },
)

set text(
  font: ("Times New Roman", "Noto Serif SC", "Libertinus Serif"),
  size: 10.5pt,
  lang: "zh",
  region: "cn",
)

set par(justify: true, leading: 0.68em, first-line-indent: (amount: 2em, all: true))

show math.equation: set text(font: "New Computer Modern Math")
show raw: set text(font: ("DejaVu Sans Mono", "Noto Serif SC"), size: 8.7pt)
set image(width: 70%)
set figure(supplement: [图])
show figure.caption: it => align(center)[#it.supplement #context it.counter.display(it.numbering)：#it.body]

set heading(numbering: none)
show heading: set text(font: "Noto Sans SC", lang: "zh")
show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(0.2em)
  align(center)[
    #set text(size: 19pt, weight: "bold")
    #it.body
  ]
  v(0.85em)
}
show heading.where(level: 2): it => block(
  above: 1.35em,
  below: 0.72em,
)[
  #set text(size: 14pt, weight: "bold")
  #it.body
]
show heading.where(level: 3): it => block(
  above: 1.05em,
  below: 0.5em,
)[
  #set text(size: 11.5pt, weight: "bold")
  #it.body
]
show heading.where(level: 4): it => block(
  above: 0.9em,
  below: 0.4em,
)[
  #set text(size: 10.5pt, weight: "bold")
  #it.body
]

// 目录样式
set outline(indent: 1.4em, depth: 2)
show outline.entry.where(level: 1): it => {
  v(0.45em)
  strong(it)
}


  body
}

// 例：标题框
#let example-box(title: none, body) = block(
  breakable: true,
  width: 100%,
  stroke: (left: 1.4pt + rgb("#6f82ad")),
  fill: rgb("#f7f8fb"),
  inset: (left: 12pt, right: 9pt, y: 8pt),
  above: 1em,
  below: 1em,
)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.64em, justify: true)
  #block(above: 0.15em, below: 0.5em)[
    #set par(first-line-indent: 0em)
    #text(weight: "bold", fill: rgb("#344a77"))[例#if title != none [：#title]]
  ]
  #body
]

// 习题框
#let exercise-box(title: none, body) = block(
  breakable: true,
  width: 100%,
  stroke: (left: 1.4pt + rgb("#7a8f66")),
  fill: rgb("#f8faf5"),
  inset: (left: 12pt, right: 9pt, y: 8pt),
  above: 1em,
  below: 1em,
)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.64em, justify: true)
  #block(above: 0.15em, below: 0.5em)[
    #set par(first-line-indent: 0em)
    #text(weight: "bold", fill: rgb("#465d33"))[习题#if title != none [：#title]]
  ]
  #body
]

// 可展开细节（打印版直接展开）
#let details-box(summary: none, body) = block(
  breakable: true,
  width: 100%,
  stroke: 0.5pt + rgb("#b8b8b8"),
  radius: 2pt,
  inset: 9pt,
  above: 0.9em,
  below: 0.9em,
)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.62em)
  #if summary != none [
    #block(above: 0.1em, below: 0.45em)[
      #set par(first-line-indent: 0em)
      #text(size: 9.5pt, weight: "bold", fill: rgb("#555555"))[#summary]
    ]
  ]
  #body
]

// 作者待补小注
#let todo-note(body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.55em,
)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.5em)
  #text(size: 8.8pt, fill: rgb("#777777"))[【原书待补】#body]
]

// Drake 系统框图（对应原网页的 system_html 小图）
#let sysbox(name, inputs: (), outputs: ()) = align(center)[
  #block(
    width: 100%,
    above: 0.9em,
    below: 0.9em,
    stroke: (top: 0.5pt + rgb("#c8c8c8"), bottom: 0.5pt + rgb("#c8c8c8")),
    inset: (y: 8pt),
  )[
    #grid(
      columns: (1fr, auto, 1fr),
      column-gutter: 12pt,
      align: (right + horizon, center + horizon, left + horizon),
      {
        set text(size: 8.8pt, font: "DejaVu Sans Mono")
        for p in inputs [p#h(4pt)→ #linebreak()]
      },
      block(
        stroke: 0.8pt + rgb("#555555"),
        fill: rgb("#f0f0f0"),
        inset: (x: 14pt, y: 9pt),
        radius: 1.5pt,
      )[#text(size: 9.2pt, weight: "bold", font: "DejaVu Sans Mono")[#name]],
      {
        set text(size: 8.8pt, font: "DejaVu Sans Mono")
        for p in outputs [→#h(4pt)#p#linebreak()]
      },
    )
  ]
]

// 网页交互演示占位说明（印刷版保留标题、说明与链接）
#let web-demo(cap, src: none) = block(
  width: 100%,
  breakable: false,
  stroke: (left: 1.4pt + rgb("#8aa0c0")),
  fill: rgb("#f7f9fc"),
  inset: (left: 12pt, right: 9pt, y: 8pt),
  above: 0.9em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.62em)
  #text(size: 9pt, weight: "bold", fill: rgb("#344a77"))[交互式演示（原书为网页动画）]
  #if cap != none and cap != "" [
    #v(0.1em)
    #text(size: 9pt)[#cap]
  ]
  #if src != none [
    #v(0.1em)
    #text(size: 8pt, fill: rgb("#555555"))[链接：#link(src)[#src]]
  ]
]

// 参考文献条目
#let ref-entry(num, body) = block(
  above: 0.45em,
  below: 0.45em,
  width: 100%,
)[
  #set par(justify: false, first-line-indent: 0em, leading: 0.52em)
  #set text(size: 8.5pt)
  #grid(
    columns: (2.2em, 1fr),
    column-gutter: 0.4em,
    text(weight: "bold")[\[#num\]], body,
  )
]
