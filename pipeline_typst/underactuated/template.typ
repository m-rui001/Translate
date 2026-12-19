// 欠驱动机器人 —— 中文 Typst 版式模板
#import "@preview/cetz:0.5.3" as cetz

#let book-title = "欠驱动机器人"
#let book-subtitle = "行走、奔跑、游泳、飞行与操作算法"
#let book-en = "Underactuated Robotics: Algorithms for Walking, Running, Swimming, Flying, and Manipulation"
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

// 插图盒：自动编号"图 N"并配中文图注
#let _fig-counter = counter("fig")
#let ufig-box(body, caption: none) = {
  _fig-counter.step()
  block(
    breakable: false,
    width: 100%,
    above: 1.05em,
    below: 1.05em,
    align(center)[
      #body
      #v(0.35em)
      #block(width: 88%)[
        #set text(size: 9pt)
        #set par(justify: true, first-line-indent: 0em, leading: 0.55em)
        #context {
          let n = _fig-counter.get().first()
          [#text(weight: "bold")[图 #n]#if caption != none [：#caption] else [：原书插图。]]
        }
      ]
    ],
  )
}

// 例 / 习题 / 定理 / 定义 框
#let ubox(kind, title, body) = block(
  breakable: true,
  width: 100%,
  stroke: (left: 1.2pt + rgb("#6f82ad")),
  fill: rgb("#f7f8fb"),
  inset: (left: 12pt, right: 9pt, y: 8pt),
  above: 1em,
  below: 1em,
)[
  #set par(first-line-indent: 0em, leading: 0.64em, justify: true)
  #block(above: 0.2em, below: 0.55em)[
    #set par(first-line-indent: 0em)
    #text(weight: "bold", fill: rgb("#344a77"))[#kind#if title != none [：#title]]
  ]
  #body
]

// 折叠细节（打印版直接展开）
#let udetails(title, body) = block(
  breakable: true,
  width: 100%,
  stroke: 0.5pt + rgb("#b8b8b8"),
  radius: 2pt,
  inset: 9pt,
  above: 0.9em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0em, leading: 0.62em)
  #if title != none [
    #block(above: 0.1em, below: 0.45em)[
      #set par(first-line-indent: 0em)
      #text(size: 9.5pt, weight: "bold", fill: rgb("#555555"))[#title]
    ]
  ]
  #body
]

// 待补小注
#let utodo(body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.55em,
)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.5em)
  #text(size: 8.8pt, fill: rgb("#777777"))[【待补】#body]
]

// 公式：不编号
#let ueq(body) = block(
  above: 0.75em,
  below: 0.75em,
  width: 100%,
  align(center, body),
)

// 公式：右侧编号
#let ueqno(body, num) = block(
  above: 0.75em,
  below: 0.75em,
  width: 100%,
)[
  #grid(
    columns: (1fr, 3.2em),
    align: (center + horizon, right + horizon),
    body,
    text(size: 9pt)[#num],
  )
]

// 参考文献条目
#let uref-entry(key, body) = block(
  above: 0.55em,
  below: 0.55em,
  width: 100%,
)[
  #set par(justify: false, first-line-indent: 0em, leading: 0.52em)
  #set text(size: 8.8pt)
  #grid(
    columns: (3.2em, 1fr),
    column-gutter: 0.5em,
    [#text(weight: "bold")[\[#key\]]], [#body],
  )
]
