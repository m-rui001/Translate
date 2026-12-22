// ============================================================
//  《水文学导论》中文译本
//  Introduction to Hydrology
//  Matti Leppäranta, Juhani Virta, Timo Huttula
//  University of Helsinki, 2022 (CC BY-NC 4.0)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#1f4e6b")
#let accent2 = rgb("#2f7d8c")
#let accent3 = rgb("#3b6e8f")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let box-bg = rgb("#eaf1f5")

#let book-title = "水文学导论"

// 封面装饰：湖泊—山地—降水—径流示意（CeTZ 原创）
#let cover-art() = canvas({
  import draw: *
  // 天空渐变底
  rect((-4.2, -1.6), (4.2, 2.4), fill: rgb("#e8f1f6"), stroke: none)
  // 太阳
  circle((3.0, 1.85), radius: 0.30, fill: rgb("#f4d35e"), stroke: none)
  // 云
  for (cx, cy, s) in ((-2.4, 1.75, 1.0), (0.4, 1.95, 0.85)) {
    circle((cx, cy), radius: 0.30 * s, fill: rgb("#ffffff"), stroke: none)
    circle((cx + 0.30 * s, cy + 0.08), radius: 0.34 * s, fill: rgb("#ffffff"), stroke: none)
    circle((cx + 0.62 * s, cy), radius: 0.26 * s, fill: rgb("#ffffff"), stroke: none)
    rect((cx - 0.30 * s, cy - 0.28 * s), (cx + 0.88 * s, cy), fill: rgb("#ffffff"), stroke: none)
  }
  // 雨丝
  for i in range(0, 9) {
    let x = -2.75 + i * 0.16
    line((x, 1.18), (x - 0.12, 0.72), stroke: (paint: rgb("#3b6e8f").transparentize(35%), thickness: 0.8pt))
  }
  // 山地
  line((-4.2, -0.5), (-2.7, 1.25), (-1.9, 0.45), (-1.2, 1.0), (-0.3, -0.5), close: true,
       fill: rgb("#7d8f9e"), stroke: none)
  line((-2.7, 1.25), (-2.25, 0.72), (-2.7, 0.82), (-3.1, 0.68), close: true,
       fill: rgb("#f5f8fa"), stroke: none)
  // 森林带
  line((-4.2, -0.5), (-4.2, -0.15), (-2.6, -0.05), (-1.4, -0.28), (0.0, -0.10), (1.6, -0.35), (4.2, -0.25), (4.2, -0.5), close: true,
       fill: rgb("#4f8a5b"), stroke: none)
  // 树木
  for (tx, th, tr) in ((-3.5, 0.55, 0.22), (-3.0, 0.72, 0.26), (-2.5, 0.48, 0.20), (1.7, 0.55, 0.22), (2.2, 0.75, 0.27), (2.8, 0.50, 0.20)) {
    line((tx, -0.2), (tx, -0.2 + th * 0.35), stroke: (paint: rgb("#4a3520"), thickness: 1.6pt))
    line((tx - tr, -0.2 + th * 0.25), (tx, -0.2 + th * 1.15), (tx + tr, -0.2 + th * 0.25), close: true,
         fill: rgb("#2f6b45"), stroke: none)
  }
  // 湖面
  line((-4.2, -0.55), (4.2, -0.55), (4.2, -1.15), (0.6, -1.15), (-0.4, -0.85), (-2.0, -1.05), (-4.2, -0.85), close: true,
       fill: rgb("#5b94bd"), stroke: none)
  // 水波
  for j in range(0, 3) {
    let y = -0.72 - j * 0.14
    for i in range(0, 5) {
      let x = -3.6 + i * 0.85 + j * 0.25
      line((x, y), (x + 0.30, y + 0.045), (x + 0.60, y), stroke: (paint: rgb("#ffffff").transparentize(55%), thickness: 0.6pt))
    }
  }
  // 河流入湖
  line((0.3, -0.42), (1.4, -0.62), (0.9, -0.78), (1.7, -0.95), stroke: (paint: rgb("#4a86b0"), thickness: 1.6pt))
  // 地下水位线
  line((-4.2, -1.16), (4.2, -1.16), stroke: (paint: rgb("#8a6d4a").transparentize(30%), thickness: 0.7pt))
  rect((-4.2, -1.6), (4.2, -1.42), fill: rgb("#c9b28f"), stroke: none)
}, length: 1.25cm)

#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2.0cm, y: 2.0cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(0.9cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10.5pt, fill: accent2, tracking: 2.5pt)[水文学与地球物理译丛]
    ]
    #v(0.55em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 28pt, weight: "bold", fill: accent)[水文学导论]
    ]
    #v(0.5em)
    #align(center)[#line(length: 42%, stroke: 1.1pt + accent2)]
    #v(0.6em)
    #align(center)[
      #text(font: "Times New Roman", size: 12.5pt, fill: luma(65))[Introduction to Hydrology]
    ]
    #v(0.9em)
    #align(center)[
      #text(size: 11.5pt, fill: luma(55))[马蒂·莱帕兰塔　尤哈尼·维尔塔　蒂莫·胡图拉　著]
    ]
    #v(0.3em)
    #align(center)[
      #text(size: 10.5pt, fill: luma(70))[约纳坦·阿拉-肯尼　英译]
    ]
    #v(0.35em)
    #align(center)[
      #text(size: 11.5pt, fill: luma(55))[坟头草　中译]
    ]
    #v(0.5cm)
    #align(center)[
      #box(width: 14.2cm, height: 8.8cm)[#align(center + horizon)[#cover-art()]]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(100))[赫尔辛基大学　2022　·　ISBN 978-951-51-8262-3　·　DOI 10.31885/9789515182623]
    ]
    #v(0.25em)
    #align(center)[
      #text(size: 8.5pt, fill: luma(120))[CC BY-NC 4.0　·　据原书英文版译出]
    ]
  ]
}

#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(1.8cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[水文学导论]
      #v(0.8em)
      #text(font: "Times New Roman", size: 12pt, fill: luma(75))[Introduction to Hydrology]
      #v(1.4em)
      #text(size: 11.5pt)[马蒂·莱帕兰塔（Matti Leppäranta）、尤哈尼·维尔塔（Juhani Virta）、蒂莫·胡图拉（Timo Huttula）　著]
      #v(0.45em)
      #text(size: 11pt)[约纳坦·阿拉-肯尼（Joonatan Ala-Könni）　英译]
      #v(0.45em)
      #text(size: 11.5pt)[坟头草　中译]
    ]
    #v(1.0cm)
    #pad(left: 0.8cm, right: 0.8cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.2pt, fill: luma(70))[
        本书据 Matti Leppäranta、Juhani Virta 与 Timo Huttula 著，Joonatan Ala-Könni 英译的 *Introduction to Hydrology*（赫尔辛基：赫尔辛基大学 / 赫尔辛基大学图书馆，2022；Helda Open Books；ISBN 978-951-51-8262-3；#link("https://doi.org/10.31885/9789515182623")[doi:10.31885/9789515182623]）译出。原书以 Creative Commons Attribution-NonCommercial 4.0 International（CC BY-NC 4.0）许可协议发布。
      ]
      #v(0.45em)
      #text(size: 8.8pt, fill: luma(85))[
        © 2022 Matti Leppäranta, Juhani Virta, Timo Huttula；英译 © Joonatan Ala-Könni。原书采用 CC BY-NC 4.0 许可。中文译本 © 2026 坟头草译。译文保留原著署名；符号、单位、文献引用及专有名词按原书保留，部分芬兰语地名与机构名保留原名或附原文。
      ]
      #v(0.45em)
      #text(size: 8.8pt, fill: luma(85))[
        全书共 9 章，另有前言、译者前言、符号表、参考文献、附录（数学基础）与习题，系统介绍水文学的研究方法、水与水循环、水文气象学、湖泊、河流、地球水文学、径流及未来水资源等主题。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

// 图（位图，中文图注）
#let fig(num, src, cap, width: 82%, maxh: 18cm) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: false,
  gap: 0.28em,
  align(center, if type(src) == str { image(src, width: width) } else { src }),
  caption: [#cap],
)

// 图（CeTZ 重绘）
#let cfig(num, body, cap, width: 100%) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: false,
  gap: 0.28em,
  align(center, block(width: width, body)),
  caption: [#cap],
)

// 表（中文表题在表上方）
#let tbl(num, cap, body, extra: none, notes: none, breakable: false) = block(
  above: 1.0em,
  below: 1.05em,
  breakable: breakable,
  width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.42em)
  #align(center, block(width: 94%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.2pt, fill: luma(35))[#cap]
    #if extra != none [#v(0.15em) #linebreak() #text(size: 8.4pt, fill: luma(55))[#extra]]
  ])
  #v(0.32em)
  #align(center, body)
  #if notes != none {
    v(0.28em)
    block(width: 94%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.25em)
      #set text(size: 7.9pt, fill: luma(55))
      #notes
    ]
  }
]

#let tbl-note(body) = block(above: 0.25em, below: 0.9em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.25em)
  #set text(size: 7.9pt, fill: luma(55))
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
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 10.2pt, weight: "bold", fill: accent)[#title]
]

#let example(title, body) = block(
  above: 0.9em,
  below: 0.9em,
  width: 100%,
  inset: (x: 0.55em, y: 0.45em),
  fill: luma(247),
  stroke: (left: 1.6pt + accent2),
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.55em, justify: true)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, weight: "bold", fill: accent2)[#title]
  #v(0.25em)
  #body
]

#let eqn(num, body) = block(above: 0.72em, below: 0.72em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #if num == "" {
    align(center, body)
  } else {
    grid(columns: (1fr, auto), column-gutter: 0.8em, align: (center + horizon, right + horizon), body, [(#num)])
  }
]

#let refs-wrap(body) = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.48em, justify: true)
  #set text(size: 9.0pt)
  #body
]

#let ref-entry(body) = block(above: 0.12em, below: 0.12em, width: 100%)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.25em, leading: 0.70em, spacing: 0.35em, justify: true)
  #set text(size: 8.8pt)
  #body
]

#let chapter-title(title) = heading(level: 1, outlined: true, bookmarked: true)[#title]

#let li(body) = block(above: 0.16em, below: 0.16em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.55em)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.25em, align: (left + top, left + top), [#h(0.12em)•], [#body])
]

#let numlist(n, body) = block(above: 0.16em, below: 0.16em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.55em)
  #grid(columns: (1.6em, 1fr), column-gutter: 0.25em, align: (left + top, left + top), [#n], [#body])
]

#let small-note(body) = block(above: 0.55em, below: 0.55em, width: 96%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.0pt, fill: luma(55))
  #body
]

#let book(body) = {
  set document(title: book-title, author: "Matti Leppäranta, Juhani Virta, Timo Huttula")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.9cm, top: 2.15cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.4pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.25em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 19pt, fill: accent, it)
      #v(0.30em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.58em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.98em, below: 0.45em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.38em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.7pt, fill: accent2, it)
  ]
  show figure: set block(above: 0.9em, below: 0.95em, breakable: false)
  show figure.caption: set text(size: 9.0pt, fill: luma(45))
  show figure.caption: set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  show figure.caption: it => align(center, block(width: 88%, it))
  show math.equation.where(block: true): set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.32em)
  show table.cell: set text(size: 8.1pt)
  show table: set text(size: 8.1pt)
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      set par(first-line-indent: 0pt)
      set text(size: 8.2pt, fill: luma(95))
      grid(columns: (1fr, auto), align(left)[水文学导论], align(right)[坟头草译])
    }
  })
  body
}
