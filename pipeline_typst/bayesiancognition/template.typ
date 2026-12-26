// 贝叶斯认知模型：逆向工程心智 —— 中文 Typst 版式模板
#import "@preview/cetz:0.5.3" as cetz

#let book-title = "贝叶斯认知模型"
#let book-subtitle = "逆向工程心智"
#let book-en = "Bayesian Models of Cognition: Reverse Engineering the Mind"
#let book-editors = "Thomas L. Griffiths、Nick Chater、Joshua B. Tenenbaum"
#let book-translator = "坟头草译"

#let book(body) = {
  set document(
    title: book-title + "：" + book-subtitle,
    author: (book-editors, book-translator),
  )
  set page(
    paper: "a4",
    margin: (left: 2.15cm, right: 2.15cm, top: 2.3cm, bottom: 2.3cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 8.2pt, fill: rgb("#6f7b8a"), font: ("Times New Roman", "Noto Serif SC"))
        #h(1fr) 贝叶斯认知模型：逆向工程心智 #h(1fr)
      ]
    },
  )
  // 正文：西文优先 Times New Roman，中文回退 Noto Serif SC
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.5pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.88em,
    spacing: 0.82em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none, outlined: true, bookmarked: true)
  show heading: set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh")
  show heading: set block(sticky: true)

  // 第一层：部分（单独起页，居中大标题）
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, height: 13.2cm, above: 0pt, below: 0pt)[
      #align(center + horizon)[
        #set par(first-line-indent: 0pt, justify: false)
        #line(length: 4.2cm, stroke: 1pt + rgb("#4a6a8a"))
        #v(0.7em)
        #text(size: 22pt, weight: "bold", fill: rgb("#17365d"), font: ("Times New Roman", "Noto Serif SC"), tracking: 0.08em)[#it.body]
        #v(0.7em)
        #line(length: 4.2cm, stroke: 1pt + rgb("#4a6a8a"))
      ]
    ]
  }
  // 第二层：章（另起一页）
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(above: 0.35em, below: 1.15em)[
      #set par(first-line-indent: 0pt, justify: false)
      #text(size: 18.5pt, weight: "bold", fill: rgb("#17365d"), font: ("Times New Roman", "Noto Serif SC"))[#it.body]
      #v(0.25em)
      #line(length: 100%, stroke: 0.7pt + rgb("#b7c7d9"))
    ]
  }
  // 第三层：节
  show heading.where(level: 3): it => block(above: 1.35em, below: 0.8em, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 13.2pt, weight: "bold", fill: rgb("#1a3c6e"), font: ("Times New Roman", "Noto Sans SC"))[#it.body]
  ]
  // 第四层：小节
  show heading.where(level: 4): it => block(above: 1.05em, below: 0.8em, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 11.3pt, weight: "bold", fill: rgb("#294b6f"), font: ("Times New Roman", "Noto Sans SC"))[#it.body]
  ]

  // 列表：无首行缩进，行距略紧
  show list: set block(above: 0.4em, below: 0.5em)
  show list: set par(first-line-indent: 0pt, justify: true, leading: 0.84em, spacing: 0.42em)
  set list(indent: 1.1em, marker: [•], spacing: 0.42em)

  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.6pt, font: ("Times New Roman", "Noto Serif SC"))
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.5em)

  body
}

// 正文小工具
#let en(body) = text(font: ("Times New Roman", "Noto Serif SC"))[#body]
#let term(body) = text(weight: "bold", fill: rgb("#233d5c"))[#body]

// 插图：图注为中文，编号形如“图 1.1”
#let fig(img, num, cap, w: 13.2cm) = block(
  above: 0.85em, below: 0.95em, breakable: false, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #image(img, width: w)
  ]
  #v(0.28em)
  #block(width: 94%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
    #text(size: 8.8pt, font: ("Times New Roman", "Noto Sans SC"), fill: rgb("#2f3b48"))[
      #text(weight: "bold", fill: rgb("#17365d"))[图 #num]　#cap
    ]
  ]
]

// 表格：表注中文，编号形如“表 4.1”
#let tbl(num, cap, body, note: none) = block(
  above: 0.9em, below: 0.95em, breakable: false, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #block(width: 94%)[
    #text(size: 8.8pt, font: ("Times New Roman", "Noto Sans SC"), fill: rgb("#2f3b48"))[
      #text(weight: "bold", fill: rgb("#17365d"))[表 #num]　#cap
    ]
  ]
  #v(0.35em)
  #align(center)[#body]
  #if note != none {
    v(0.3em)
    block(width: 94%)[
      #text(size: 8.4pt, font: ("Times New Roman", "Noto Serif SC"), fill: rgb("#4b5563"))[#note]
    ]
  }
]

// 行间公式：居中，编号右对齐
#let eqn(num, body) = block(
  above: 0.72em, below: 0.72em, width: 100%, breakable: false,
)[
  #set par(first-line-indent: 0pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.8em,
    align: (center + horizon, right + horizon),
    body,
    if num != none [
      #text(size: 9pt, font: ("Times New Roman", "Noto Serif SC"), fill: rgb("#333333"))[(#num)]
    ] else [],
  )
]

// 引文 / 要点框（可选）
#let itembox(title, body) = block(
  width: 100%, fill: rgb("#f4f7fa"), stroke: (left: 2pt + rgb("#5b7fa6")),
  inset: (left: 0.9em, right: 0.8em, top: 0.55em, bottom: 0.55em),
  above: 0.85em, below: 0.85em, breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.5em)
  #set text(size: 9.6pt)
  #if title != none {
    block(below: 0.45em)[#text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", size: 10pt, fill: rgb("#17365d"))[#title]]
  }
  #body
]

// 前置部分标题样式
#show heading.where(level: 2, numbering: none): it => {
  pagebreak(weak: true)
  block(above: 0.35em, below: 1.15em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 18.5pt, weight: "bold", fill: rgb("#17365d"), font: ("Times New Roman", "Noto Serif SC"))[#it.body]
    #v(0.25em)
    #line(length: 100%, stroke: 0.7pt + rgb("#b7c7d9"))
  ]
}


// CeTZ 重绘插图：body 为 CeTZ 绘图内容
#let figc(body, num, cap) = block(
  above: 0.85em, below: 0.95em, breakable: false, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #let orig = (
    "2.1": "figures/fig_2_1.png",
    "4.4": "figures/fig_4_4.png",
    "14.4": "figures/fig_14_4.png",
    "16.1": "figures/fig_16_1.png",
    "21.3": "figures/fig_21_3.png",
  )
  #let shown = if num in orig { image(orig.at(num), width: 13cm) } else { body }
  #align(center)[#shown]
  #v(0.28em)
  #block(width: 94%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
    #text(size: 8.8pt, font: ("Times New Roman", "Noto Sans SC"), fill: rgb("#2f3b48"))[
      #text(weight: "bold", fill: rgb("#17365d"))[图 #num]　#cap
    ]
  ]
]
