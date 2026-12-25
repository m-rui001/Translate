// ============================================================
//  《变化条件下的美国森林与牧场土壤：综合科学评估》中文译本
//  Forest and Rangeland Soils of the United States Under Changing Conditions
//  Richard V. Pouyat, Deborah S. Page-Dumroese, Toral Patel-Weynand, Linda H. Geiser (eds.), Springer 2020
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "cetz_figs.typ": cetz-fig

#let accent = rgb("#4a3520")
#let accent2 = rgb("#2f6b3f")
#let accent3 = rgb("#8a5a2b")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let box-bg = rgb("#f0eadf")

#let book-title = "变化条件下的美国森林与牧场土壤：综合科学评估"

// 封面：土壤剖面与林木示意图（CeTZ 原创）
#let cover-art() = canvas({
  import draw: *
  // 天空
  rect((-3.4, 0.4), (3.4, 2.6), fill: rgb("#e9f0f4"), stroke: none)
  // 地表与土壤发生层
  rect((-3.4, -0.35), (3.4, 0.4), fill: rgb("#6b8f4e"), stroke: none)
  rect((-3.4, -0.85), (3.4, -0.35), fill: rgb("#4b3521"), stroke: none)
  rect((-3.4, -1.35), (3.4, -0.85), fill: rgb("#7a5a3a"), stroke: none)
  rect((-3.4, -1.95), (3.4, -1.35), fill: rgb("#a58a67"), stroke: none)
  rect((-3.4, -2.45), (3.4, -1.95), fill: rgb("#8f8a80"), stroke: none)
  // 层界起伏
  for (k, y) in ((0, 0.4), (1, -0.35), (2, -0.85), (3, -1.35), (4, -1.95)) {
    let pts = range(0, 49).map(i => {
      let x = -3.4 + i * 0.14
      (x, y + 0.05 * calc.sin(i * 0.42 + k * 1.3) + 0.025 * calc.sin(i * 1.1))
    })
    line(..pts, stroke: (paint: rgb("#3b2a18").transparentize(60%), thickness: 0.6pt))
  }
  // 根系
  for (x0, d) in ((-1.6, 0.9), (0.2, 1.2), (1.9, 1.0)) {
    line((x0, 0.38), (x0 - 0.12, 0.38 - d * 0.5), (x0 - 0.28, 0.38 - d), stroke: (paint: rgb("#2c1e10"), thickness: 1.1pt))
    line((x0 - 0.12, 0.38 - d * 0.5), (x0 + 0.16, 0.38 - d * 0.72), stroke: (paint: rgb("#2c1e10"), thickness: 0.7pt))
    line((x0 - 0.22, 0.38 - d * 0.76), (x0 - 0.05, 0.38 - d * 0.88), stroke: (paint: rgb("#2c1e10"), thickness: 0.6pt))
  }
  // 树木
  for (x0, h, r) in ((-1.6, 1.55, 0.55), (0.2, 2.0, 0.72), (1.9, 1.45, 0.5)) {
    line((x0, 0.38), (x0, 0.38 + h * 0.55), stroke: (paint: rgb("#4a3520"), thickness: 3pt))
    for j in range(0, 4) {
      let yy = 0.38 + h * (0.45 + j * 0.15)
      let ww = r * (1.0 - j * 0.17)
      line((x0 - ww, yy), (x0, yy + 0.28), (x0 + ww, yy), close: true,
           fill: (rgb("#2f6b3f").lighten(j * 7%)), stroke: none)
    }
  }
  // 降水线
  for i in range(0, 12) {
    line((-3.0 + i * 0.55, 2.45), (-3.1 + i * 0.55, 2.15), stroke: (paint: rgb("#4a7fa5").transparentize(45%), thickness: 0.7pt))
  }
}, length: 1.35cm)

#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2.0cm, y: 2.0cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(0.9cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10.5pt, fill: accent2, tracking: 2.5pt)[土壤科学与生态学译丛]
    ]
    #v(0.55em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 23pt, weight: "bold", fill: accent)[变化条件下的美国森林与牧场土壤]
    ]
    #v(0.4em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 16pt, weight: "bold", fill: accent3)[综合科学评估]
    ]
    #v(0.65em)
    #align(center)[#line(length: 42%, stroke: 1.1pt + accent2)]
    #v(0.5em)
    #align(center)[
      #text(font: "Times New Roman", size: 11.5pt, fill: luma(65))[Forest and Rangeland Soils of the United States Under Changing Conditions]
    ]
    #v(0.25em)
    #align(center)[
      #text(font: "Times New Roman", size: 10pt, fill: luma(75))[A Comprehensive Science Synthesis]
    ]
    #v(0.6em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[Richard V. Pouyat　Deborah S. Page-Dumroese　Toral Patel-Weynand　Linda H. Geiser　编]
    ]
    #v(0.35em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[坟头草　译]
    ]
    #v(0.45cm)
    #align(center)[
      #box(width: 13.6cm, height: 8.7cm)[#align(center + horizon)[#cover-art()]]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(100))[Springer，2020　·　DOI: 10.1007/978-3-030-45216-2]
    ]
    #v(0.25em)
    #align(center)[
      #text(size: 8.5pt, fill: luma(120))[CC BY 4.0　·　据原书英文版译出]
    ]
  ]
}

#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.0cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[变化条件下的美国森林与牧场土壤：综合科学评估]
      #v(0.8em)
      #text(font: "Times New Roman", size: 11.5pt, fill: luma(75))[Forest and Rangeland Soils of the United States Under Changing Conditions: A Comprehensive Science Synthesis]
      #v(1.6em)
      #text(size: 11.5pt)[Richard V. Pouyat　Deborah S. Page-Dumroese　Toral Patel-Weynand　Linda H. Geiser　编]
      #v(0.5em)
      #text(size: 11.5pt)[坟头草　译]
    ]
    #v(1.0cm)
    #pad(left: 0.8cm, right: 0.8cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.2pt, fill: luma(70))[
        本书据 Richard V. Pouyat、Deborah S. Page-Dumroese、Toral Patel-Weynand 与 Linda H. Geiser 编 *Forest and Rangeland Soils of the United States Under Changing Conditions: A Comprehensive Science Synthesis*（Cham: Springer, 2020；ISBN 978-3-030-45215-5 / 978-3-030-45216-2；#link("https://doi.org/10.1007/978-3-030-45216-2")[doi:10.1007/978-3-030-45216-2]）译出。原书以 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议发布，插图版权与授权信息见各图注。
      ]
      #v(0.45em)
      #text(size: 8.8pt, fill: luma(85))[
        © The Editor(s) (if applicable) and The Author(s) 2020. Open Access. Licensed under CC BY 4.0. 中文译本 © 2026 坟头草译。译文保留原著署名；物种学名、化学式、文献引用及专有名词按原书保留。
      ]
      #v(0.45em)
      #text(size: 8.8pt, fill: luma(85))[
        全书由执行摘要、十章正文及三个附录组成，系统评估美国森林与牧场土壤的碳循环、水文、生物地球化学、生物多样性、湿地与湿生土壤、城市土壤、管理恢复、制图监测与评估，以及未来挑战与机遇。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

// 图（位图，中文图注）
#let fig(num, src, cap, width: 82%, maxh: 17.5cm) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: true,
  gap: 0.28em,
  align(center, if type(src) == str { image(src, width: width, height: maxh, fit: "contain") } else { pad(bottom: 0.28cm, src) }),
  caption: [#cap],
)

// 表（中文表题在表上方）
#let tbl(num, cap, body, extra: none, notes: (), breakable: false) = block(
  above: 1.0em,
  below: 1.05em,
  breakable: breakable,
  width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.42em)
  #align(center, block(width: 94%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.2pt, fill: luma(35))[#text(weight: "bold")[#cap]]
    #if extra != none [#v(0.15em) #linebreak() #text(size: 8.4pt, fill: luma(55))[#extra]]
  ])
  #v(0.32em)
  #align(center, body)
  #if notes.len() > 0 {
    v(0.28em)
    block(width: 94%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.25em)
      #for n in notes {
        text(size: 7.9pt, fill: luma(55), n)
        linebreak()
      }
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

#let author-line(authors) = align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
  #text(size: 10pt, fill: luma(65))[#authors]
]

#let affil-block(lines) = block(above: 0.6em, below: 0.8em, width: 92%, inset: (x: 0.2em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.25em)
  #set text(size: 8.4pt, fill: luma(70))
  #for l in lines [#l #linebreak()]
]

#let license-note(body) = block(above: 0.8em, below: 0.6em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.25em)
  #set text(size: 8.1pt, fill: luma(75))
  #body
]

#let refs-wrap(body) = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.48em, justify: true)
  #set text(size: 9.2pt)
  #body
]

#let ref-entry(body) = block(above: 1.0em, below: 0.9em, width: 100%)[
  #set text(size: 8.9pt)
  #par(first-line-indent: (amount: 1.25em, all: false), hanging-indent: 1.25em, leading: 0.82em, spacing: 0.35em, justify: true)[#body]
]

#let chapter-title(title) = heading(level: 1, outlined: true, bookmarked: true)[#title]

#let li(body) = block(above: 0.5em, below: 0.5em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.55em)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.25em, align: (left + top, left + top), [#h(0.12em)•], [#body])
]

#let small-note(body) = block(above: 0.55em, below: 0.55em, width: 96%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.0pt, fill: luma(55))
  #body
]

#let book(body) = {
  set document(title: book-title, author: "Richard V. Pouyat et al. (eds.)")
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
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.98em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.8em)[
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
      grid(columns: (1fr, auto), align(left)[变化条件下的美国森林与牧场土壤], align(right)[坟头草译])
    }
  })
  body
}
