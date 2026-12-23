#import "@preview/chemformula:0.1.3": ch as chem
// ============================================================
//  《热力学与化学》（Thermodynamics and Chemistry）中文译本版式
//  Howard DeVoe, 2nd ed. v10 (CC BY 4.0), TeXmacs 重排版 (CC BY-SA 4.0)
// ============================================================

#let accent = rgb("#1f4e5f")
#let accent2 = rgb("#2f6f8f")
#let ink-soft = luma(80)
#let box-bg = luma(246)

#let eqblock(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.85em,
  below: 0.85em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.5pt, fill: ink-soft)[(#num)]),
  )
]

#let eqblock-cov(num, body, cov) = block(
  width: 100%,
  breakable: false,
  above: 0.85em,
  below: 0.85em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon)[
      #text(size: 9.5pt, fill: ink-soft)[(#num)]
      #v(-0.1em)
      #text(size: 8.8pt, fill: ink-soft)[#cov]
    ],
  )
]

#let figure-block(num, images, caption) = block(
  width: 100%,
  breakable: false,
  above: 1.0em,
  below: 1.0em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, images)
  #v(0.35em)
  #align(center)[
    #block(width: 88%)[
      #set align(left)
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.4pt, fill: luma(45))
      #if num != none [
        #text(weight: "bold")[图 #num]　#caption
      ] else [
        #caption
      ]
    ]
  ]
]

#let table-block(num, caption, body) = block(
  width: 100%,
  breakable: true,
  above: 1.0em,
  below: 1.0em,
)[
  #if num != none [
    #align(center)[
      #block(width: 88%)[
        #set align(left)
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
        #set text(size: 9.4pt, fill: luma(45))
        #text(weight: "bold")[表 #num]　#caption
      ]
    ]
    #v(0.35em)
  ] else if caption != none [
    #align(center)[
      #block(width: 88%)[
        #set align(left)
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
        #set text(size: 9.4pt)
        #caption
      ]
    ]
    #v(0.3em)
  ]
  #set text(size: 9.2pt)
  #body
]

#let quote-block(body) = block(
  width: 100%,
  fill: box-bg,
  stroke: (left: 2pt + accent2),
  inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
  radius: 1pt,
  breakable: true,
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.6pt, fill: luma(45))
  #body
]

#let example-block(body) = block(
  width: 100%,
  fill: rgb("#f2f6f7"),
  stroke: (left: 2pt + accent),
  inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
  radius: 1pt,
  breakable: true,
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #body
]

#let problem-block(num, body) = block(
  width: 100%,
  breakable: true,
  above: 0.75em,
  below: 0.75em,
)[
  #set par(first-line-indent: 0pt)
  #text(weight: "bold", fill: accent)[题目 #num]　
  #body
]

#let bio-block(body) = block(
  width: 100%,
  fill: luma(250),
  stroke: 0.6pt + luma(185),
  inset: 12pt,
  radius: 2pt,
  breakable: true,
  above: 1.2em,
  below: 1.2em,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.6pt)
  #body
]

#let book(body) = {
  set document(title: "热力学与化学（第二版）", author: "Howard DeVoe")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.1cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    footer: context [
      #set text(size: 9pt, fill: luma(120))
      #align(center)[#counter(page).display()]
    ],
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC", "SimSun", "Times New Roman"),
    size: 10.2pt,
    lang: "zh",
    region: "cn",
    hyphenate: true,
  )
  set par(
    justify: true,
    leading: 0.9em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.25em, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, fill: accent, it)
      #v(0.3em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.62em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.6pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.48em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.6pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.38em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.6pt, it)
  ]
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show footnote.entry: set text(size: 8.8pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  body
}

// ---------- 参考文献与封面组件 ----------
#let refs-block(body) = block(width: 100%, breakable: true)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.7em, leading: 0.72em, spacing: 0.55em)
  #set text(size: 8.7pt)
  #body
]

#let bib-entry(num, body) = par(hanging-indent: 1.7em)[
  #box(width: 1.7em)[[#num]] #body
]

#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: ("Noto Sans SC", "Microsoft YaHei"))
  #v(2.6cm)
  #align(center)[
    #text(size: 12pt, fill: accent2, weight: "bold")[THERMODYNAMICS AND CHEMISTRY]
    #v(0.8cm)
    #text(size: 34pt, weight: "bold", fill: accent)[热力学与化学]
    #v(0.55cm)
    #text(size: 15pt, fill: luma(60))[第二版 · 第 10 版]
  ]
  #v(1.25cm)
  #align(center)[
    #line(length: 62%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 15pt)[Howard DeVoe　著]
    #v(0.35cm)
    #text(size: 13pt, fill: luma(60))[马里兰大学化学系荣休副教授]
    #v(1.0cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    原著第二版第 10 版 © 2020 Howard DeVoe，依 CC BY 4.0 许可发布。\
    TeXmacs 重排版 © 2022 Steven Baltakatei Sandoval，依 CC BY-SA 4.0 许可发布。\
    本中文译本为上述作品的衍生物，依 CC BY-SA 4.0 许可发布。\
    #link("https://creativecommons.org/licenses/by-sa/4.0/")[creativecommons.org/licenses/by-sa/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.2cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[热力学与化学]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[Thermodynamics and Chemistry · Second Edition, Version 10]
  ]
  #v(1.2em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.5pt)
    #set par(leading: 0.85em)
    #strong[著者]：Howard DeVoe，马里兰大学化学系荣休副教授（Associate Professor of Chemistry Emeritus, University of Maryland, College Park）\
    #strong[译者]：坟头草\
    #strong[原著版本]：第二版，第 10 版（2020 年），原由 Pearson Education 于 2001 年出版第一版\
    #strong[重排版本]：Steven Baltakatei Sandoval 于 2022 年用 TeXmacs 2.1.1 重排，源代码见 \
    #link("https://gitlab.com/baltakatei/bk-2021-07-1")[gitlab.com/baltakatei/bk-2021-07-1]\
    #strong[原书网站]：#link("https://reboil.com/thermobook.pdf")[reboil.com/thermobook.pdf]\
    #strong[开放教材条目]：#link("https://open.umn.edu/opentextbooks/textbooks/715")[open.umn.edu/opentextbooks/textbooks/715]
  ]
  #v(1.2em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 10pt)
  #set par(leading: 0.85em)
  本书第一版由 Prentice-Hall, Inc. 于 2001 年出版，版权 © 2001 Pearson Education, Inc.。第二版第 10 版版权 © 2020 Howard DeVoe，依 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可发布。TeXmacs 重排版版权 © 2022 Steven Baltakatei Sandoval，是第二版第 10 版的衍生物，依 Creative Commons Attribution-ShareAlike 4.0 International License（CC BY-SA 4.0）许可发布。本中文译本同样依 CC BY-SA 4.0 许可发布。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0] · #link("https://creativecommons.org/licenses/by-sa/4.0/")[CC BY-SA 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中数学公式、表格、图号与原始英文版保持一致；插图若无特别说明均取自 2022 年 TeXmacs 重排版。
  ]
]
