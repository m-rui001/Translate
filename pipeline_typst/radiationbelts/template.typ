// ============================================================
//  《地球辐射带物理学：理论与观测》中文译本 —— 版式与组件
//  Physics of Earth's Radiation Belts: Theory and Observations
//  Hannu E. J. Koskinen, Emilia K. J. Kilpua
//  Springer, Astronomy and Astrophysics Library, 2022
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#0d3b66")
#let accent2 = rgb("#1d6fa5")
#let accent3 = rgb("#7a4b8f")
#let ink-soft = luma(92)
#let rule-gray = luma(175)
#let box-bg = rgb("#eaf1f7")

#let book-title = "地球辐射带物理学：理论与观测"

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 0cm, y: 0cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #block(width: 100%, height: 100%, fill: rgb("#081a2e"), inset: (x: 2.0cm, top: 1.6cm, bottom: 1.4cm))[
      #set text(fill: white)
      #v(0.4cm)
      #align(center)[
        #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10pt, fill: rgb("#9fd3f0"), tracking: 2.5pt)[天文学与天体物理学文库]
      ]
      #v(1.1cm)
      #align(center)[
        #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 34pt, weight: "bold", fill: white)[地球辐射带物理学]
      ]
      #v(0.42em)
      #align(center)[
        #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 19pt, weight: "bold", fill: rgb("#bfe3f7"))[理论与观测]
      ]
      #v(0.85em)
      #align(center)[#line(length: 42%, stroke: 1.2pt + rgb("#5aa9d6"))]
      #v(0.8em)
      #align(center)[
        #text(font: "Times New Roman", size: 12.5pt, fill: rgb("#d7e9f5"))[Physics of Earth's Radiation Belts: Theory and Observations]
      ]
      #v(1.0cm)
      #align(center)[
        #text(size: 12pt, fill: rgb("#e8f1f7"))[汉努·E. J. 科斯基宁　埃米莉亚·K. J. 基尔普亚　著]
      ]
      #v(0.28em)
      #align(center)[
        #text(font: "Times New Roman", size: 9.8pt, fill: rgb("#a8c6da"))[Hannu E. J. Koskinen　·　Emilia K. J. Kilpua]
      ]
      #v(0.55em)
      #align(center)[
        #text(size: 11pt, fill: rgb("#e8f1f7"))[坟头草　译]
      ]
      #v(0.55cm)
      #align(center)[
        #box(width: 14.2cm, height: 8.2cm, clip: true)[
          #image("figures/fig1_1.png", width: 100%, height: 100%, fit: "cover")
        ]
      ]
      #v(1fr)
      #align(center)[
        #text(size: 9pt, fill: rgb("#a8c6da"))[Springer，2022　·　DOI: 10.1007/978-3-030-82167-8]
      ]
      #v(0.22em)
      #align(center)[
        #text(size: 8.5pt, fill: rgb("#8fb3c9"))[CC BY 4.0　·　据原书英文版译出]
      ]
    ]
  ]
}

#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.1cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 24pt, weight: "bold", fill: accent)[地球辐射带物理学：理论与观测]
      #v(0.8em)
      #text(font: "Times New Roman", size: 11.5pt, fill: luma(75))[Physics of Earth's Radiation Belts: Theory and Observations]
      #v(1.6em)
      #text(size: 11.5pt)[汉努·E. J. 科斯基宁　埃米莉亚·K. J. 基尔普亚　著]
      #v(0.35em)
      #text(font: "Times New Roman", size: 10pt, fill: luma(80))[Hannu E. J. Koskinen and Emilia K. J. Kilpua]
      #v(0.55em)
      #text(size: 11.5pt)[坟头草　译]
    ]
    #v(1.0cm)
    #pad(left: 0.8cm, right: 0.8cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.2pt, fill: luma(70))[
        本书据 Hannu E. J. Koskinen 与 Emilia K. J. Kilpua 著 *Physics of Earth's Radiation Belts: Theory and Observations*（Cham: Springer, 2022；Astronomy and Astrophysics Library；ISSN 0941-7834 / 2196-9698；ISBN 978-3-030-82166-1 / 978-3-030-82167-8；#link("https://doi.org/10.1007/978-3-030-82167-8")[doi:10.1007/978-3-030-82167-8]）译出。原书以 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议发布，插图版权与授权信息见各图注。
      ]
      #v(0.45em)
      #text(size: 8.8pt, fill: luma(85))[
        © The Author(s) 2022. Open Access. Licensed under CC BY 4.0. 中文译本 © 2026 坟头草译。译文保留原著署名；物理术语、卫星名称、文献引用及专有名词按原书惯例处理。
      ]
      #v(0.45em)
      #text(size: 8.8pt, fill: luma(85))[
        原书共七章及两个附录，系统讲述地球辐射带的磁场与等离子体环境、带电粒子运动、等离子体物理基础、内磁层等离子体波、波的驱动机制、粒子的源与损失过程，以及电子辐射带的动力学；附录回顾电磁场与波的基本概念，并介绍本书引用的卫星与数据来源。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

// ---------- 编号行间公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.78em,
  below: 0.78em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.0pt, fill: ink-soft)[（#num）]),
  )
]

// ---------- 图块 ----------
#let fig(num, src, cap, width: 86%, maxh: 11.4cm, dark: false) = block(
  width: 100%, breakable: false, above: 0.95em, below: 0.95em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center)[
    #if type(src) == str {
      image(src, width: width, height: maxh, fit: "contain")
    } else {
      src
    }
  ]
  #v(0.32em)
  #align(center, block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.1pt, fill: luma(45))
    #text(weight: "bold")[图 #num]　#cap
  ])
]

// ---------- 表块（题注在表上方） ----------
#let tbl(num, cap, body, width: 92%) = block(
  width: 100%, breakable: true, above: 0.95em, below: 0.95em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.40em)
  #align(center, block(width: width)[
    #set text(size: 9.1pt, fill: luma(45))
    #text(weight: "bold")[表 #num]　#cap
  ])
  #v(0.35em)
  #align(center, body)
]

#let tbl-note(body) = block(above: 0.35em, below: 0.8em, width: 92%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.70em)
  #set text(size: 8.6pt, fill: luma(60))
  #body
]

#let boxhead(title) = block(
  above: 1.05em,
  below: 0.55em,
  width: 100%,
  inset: (x: 0.5em, y: 0.38em),
  fill: box-bg,
  stroke: (left: 2pt + accent2),
  radius: 0pt,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 10.4pt, weight: "bold", fill: accent)[#title]
]

#let refs-wrap(body) = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.48em, justify: true)
  #set text(size: 9.2pt)
  #body
]

#let ref-entry(body) = block(above: 0.14em, below: 0.14em, width: 100%)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.6em, leading: 0.70em, spacing: 0.32em, justify: true)
  #set text(size: 8.9pt)
  #body
]

// ---------- 章首 ----------
#let chapter-head(num, zh, en) = {
  pagebreak(weak: true)
  block(above: 0.2em, below: 1.0em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 10.5pt, fill: accent2, tracking: 1pt)[第 #num 章]
    #v(0.35em)
    #heading(level: 1, outlined: true, bookmarked: true)[#zh]
    #v(0.30em)
    #line(length: 100%, stroke: 1.1pt + accent)
    #v(0.35em)
    #text(font: "Times New Roman", size: 10.5pt, fill: luma(95))[#en]
  ]
}

#let book(body) = {
  set document(title: book-title, author: "Hannu E. J. Koskinen, Emilia K. J. Kilpua")
  set page(
    paper: "a4",
    margin: (x: 2.1cm + 5.2pt, top: 2.15cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.4pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
    overhang: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => block(above: 0.3em, below: 0.9em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 19pt, fill: accent, it)
  ]
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.58em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.98em, below: 0.45em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.38em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.6pt, fill: accent2, it)
  ]
  show figure: set block(above: 0.9em, below: 0.95em, breakable: false)
  show math.equation.where(block: true): set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, leading: 0.70em, spacing: 0.36em)
  show table.cell: set text(size: 8.6pt)
  show table: set text(size: 8.6pt)
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.4pt)
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      set par(first-line-indent: 0pt)
      set text(size: 8.2pt, fill: luma(105))
      grid(columns: (1fr, auto), align(left)[地球辐射带物理学：理论与观测], align(right)[坟头草译])
    }
  })
  body
}
