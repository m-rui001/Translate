// 概率编程导论 —— 版式与自定义组件（Typst 0.15+）
// 全局中文排版：Noto Serif SC 正文，Noto Sans SC 标题，New Computer Modern Math 数学

#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.3cm, bottom: 2.2cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 3 {
        set text(size: 8.5pt, fill: luma(120), font: ("Noto Sans SC", "New Computer Modern"))
        let all = query(heading.where(level: 1))
        let cand = all.filter(h => h.location().page() == here().page())
        let cur = if cand.len() > 0 { cand.last() } else {
          let before = all.filter(h => h.location().page() < here().page())
          if before.len() > 0 { before.last() } else { none }
        }
        if cur != none [#cur.body #h(1fr) 坟头草译]
      }
    },
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.5pt,
    lang: "zh",
    region: "cn",
    hyphenate: true,
  )
  set par(justify: true, leading: 0.78em, spacing: 0.78em, first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Arial", "Noto Sans SC"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.6em, below: 1.25em)[
      #set par(first-line-indent: 0em)
      #text(size: 18pt, fill: rgb("#1a3c6e"))[#it]
    ]
  }
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.75em)[
    #set par(first-line-indent: 0em)
    #text(size: 14pt, fill: rgb("#1a3c6e"))[#it]
  ]
  show heading.where(level: 3): it => block(above: 1.15em, below: 0.6em)[
    #set par(first-line-indent: 0em)
    #text(size: 12pt, fill: rgb("#233d5c"))[#it]
  ]
  show heading.where(level: 4): it => block(above: 0.95em, below: 0.45em)[
    #set par(first-line-indent: 0em)
    #text(size: 10.8pt, fill: rgb("#233d5c"))[#it]
  ]
  set math.equation(numbering: none)
  show math.equation.where(block: true): set block(above: 0.65em, below: 0.65em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.4pt)
  show raw.where(block: true): set par(justify: false, leading: 0.55em, first-line-indent: 0em)
  set list(indent: 1.2em, body-indent: 0.5em)
  set enum(indent: 1.2em, body-indent: 0.5em)
  body
}

// 插图块：图 X.Y：图注
#let figblock(num, cap, body) = block(width: 100%, breakable: true, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[#body]
  #v(0.15em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
      #text(size: 9pt)[#text(weight: "bold")[图 #num]：#cap]
    ]
  ]
]

// 表格块：表 X.Y：表注
#let tabblock(num, cap, body) = block(width: 100%, breakable: true, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
      #text(size: 9pt)[#text(weight: "bold")[表 #num]：#cap]
    ]
  ]
  #v(0.25em)
  #body
]

// 程序块：程序 X.Y：标题（代码等宽）
#let progblock(num, cap, body) = block(width: 100%, breakable: true, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em)
  #body
  #v(-0.15em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
      #text(size: 9pt)[#text(weight: "bold")[程序 #num]：#cap]
    ]
  ]
]

// 算法块：算法 X.Y：标题（伪代码逐步缩进）
#let algblock(num, cap, body) = block(
  width: 100%,
  breakable: true,
  stroke: (top: 0.7pt + luma(110), bottom: 0.7pt + luma(110)),
  inset: (y: 0.65em, x: 0.2em),
  above: 1.1em,
  below: 1.1em,
)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.68em, spacing: 0.55em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em)
      #text(size: 9pt)[#text(weight: "bold")[算法 #num]：#cap]
    ]
  ]
  #v(0.3em)
  #body
]

// 语言语法块：语言 X.Y：标题
#let langblock(num, cap, body) = block(width: 100%, breakable: true, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em)
  #body
  #v(0.2em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
      #text(size: 9pt)[#text(weight: "bold")[语言 #num]：#cap]
    ]
  ]
]

// 无编号代码块（行内程序清单展示）
#let plaincode(body) = block(width: 100%, breakable: true, above: 0.65em, below: 0.65em)[
  #set par(first-line-indent: 0em)
  #body
]

// 反引号包裹内联代码
#let code(s) = raw(s)

#let part-title(p1, p2) = {
  pagebreak(weak: true)
  block(width: 100%, height: 12cm, above: 0pt, below: 0pt)[
    #align(center + horizon)[
      #text(size: 13pt, fill: rgb("#446688"), font: ("Arial", "Noto Sans SC"))[#p1]
      #v(0.6em)
      #text(size: 24pt, weight: "bold", fill: rgb("#1a3c6e"), font: ("Arial", "Noto Sans SC"))[#p2]
    ]
  ]
}
