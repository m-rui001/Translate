// ============================================================
//  《海洋污染：监测、管理与减缓》中文译本 —— 版式与组件
//  Marine Pollution—Monitoring, Management and Mitigation
//  Amanda Reichelt-Brushett (ed.), Springer 2023
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#0b4f6c")
#let accent2 = rgb("#1b7a8c")
#let accent3 = rgb("#8a5a2b")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let box-bg = rgb("#e8f1f8")

#let book-title = "海洋污染：监测、管理与减缓"

// 封面装饰：海浪、浮游生物与油滴（CeTZ 原创示意）
#let cover-art() = canvas({
  import draw: *
  // 水体渐变条带
  for i in range(0, 8) {
    let y = -2.0 + i * 0.55
    let pts = range(0, 61).map(k => {
      let x = -3.2 + k * 0.107
      (x, y + 0.11 * calc.sin(k * 0.36 + i * 0.8) + 0.05 * calc.sin(k * 0.88))
    })
    line(..pts, stroke: (paint: rgb("#6fb6cf").transparentize(50% + i * 4%), thickness: 0.7pt))
  }
  // 海面油膜
  circle((0.2, 0.55), radius: 0.28, fill: rgb("#2c3e50").transparentize(25%), stroke: none)
  circle((0.1, 0.58), radius: 0.16, fill: rgb("#d4a373").transparentize(20%), stroke: none)
  // 塑料碎片与微塑料
  let pts = ((-2.2, 0.9), (-1.4, -0.3), (-0.4, 1.2), (1.6, -0.6), (2.3, 0.7), (-0.9, -1.2), (0.8, 1.3), (2.0, -1.3))
  for (i, p) in pts.enumerate() {
    let sz = 0.06 + 0.025 * calc.rem(i, 3)
    if calc.rem(i, 2) == 0 {
      circle(p, radius: sz, fill: rgb("#c46b3a").lighten(12%), stroke: (paint: rgb("#7a3b1c"), thickness: 0.4pt))
    } else {
      rect((p.at(0) - sz, p.at(1) - sz * 0.6), (p.at(0) + sz, p.at(1) + sz * 0.6),
           fill: rgb("#e9c46a").lighten(8%), stroke: (paint: rgb("#8a5a2b"), thickness: 0.4pt))
    }
  }
  // 鱼
  let fish = (
    (-1.8, -0.75), (-1.0, -0.35), (0.2, -0.40), (1.1, -0.80), (1.8, -1.05),
    (1.1, -1.30), (0.2, -1.72), (-1.0, -1.78), (-1.8, -1.35), (-1.35, -1.08), (-1.8, -0.75)
  )
  line(..fish, close: true, fill: rgb("#dceff2"), stroke: (paint: accent2, thickness: 1.0pt))
  circle((0.9, -1.05), radius: 0.07, fill: accent)
  circle((0.92, -1.03), radius: 0.02, fill: white)
}, length: 1.65cm)

#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2.0cm, y: 2.0cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(1.0cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10.5pt, fill: accent2, tracking: 2.5pt)[地球科学与环境科学译丛]
    ]
    #v(0.55em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 32pt, weight: "bold", fill: accent)[海洋污染]
    ]
    #v(0.35em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 17pt, weight: "bold", fill: accent3)[监测、管理与减缓]
    ]
    #v(0.7em)
    #align(center)[#line(length: 40%, stroke: 1.1pt + accent2)]
    #v(0.55em)
    #align(center)[
      #text(font: "Times New Roman", size: 12pt, fill: luma(65))[Marine Pollution—Monitoring, Management and Mitigation]
    ]
    #v(0.7em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[阿曼达·赖歇尔特-布鲁谢特　编]
    ]
    #v(0.3em)
    #align(center)[
      #text(font: "Times New Roman", size: 10pt, fill: luma(75))[Amanda Reichelt-Brushett (ed.)]
    ]
    #v(0.55em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[坟头草　译]
    ]
    #v(0.5cm)
    #align(center)[
      #box(width: 13.6cm, height: 9.4cm)[#align(center + horizon)[#cover-art()]]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(100))[Springer，2023　·　DOI: 10.1007/978-3-031-10127-4]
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
    #v(2.1cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 23pt, weight: "bold", fill: accent)[海洋污染：监测、管理与减缓]
      #v(0.8em)
      #text(font: "Times New Roman", size: 11.5pt, fill: luma(75))[Marine Pollution—Monitoring, Management and Mitigation]
      #v(1.6em)
      #text(size: 11.5pt)[阿曼达·赖歇尔特-布鲁谢特　编]
      #v(0.35em)
      #text(size: 10pt, fill: luma(80))[Amanda Reichelt-Brushett (ed.)]
      #v(0.5em)
      #text(size: 11.5pt)[坟头草　译]
    ]
    #v(1.0cm)
    #pad(left: 0.8cm, right: 0.8cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.2pt, fill: luma(70))[
        本书据 Amanda Reichelt-Brushett 编 *Marine Pollution—Monitoring, Management and Mitigation*（Cham: Springer, 2023；Springer Textbooks in Earth Sciences, Geography and Environment；ISBN 978-3-031-10126-7 / 978-3-031-10127-4；#link("https://doi.org/10.1007/978-3-031-10127-4")[doi:10.1007/978-3-031-10127-4]）译出。原书以 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议发布，插图版权与授权信息见各图注。
      ]
      #v(0.45em)
      #text(size: 8.8pt, fill: luma(85))[
        © The Editor(s) and The Author(s) 2023. Open Access. Licensed under CC BY 4.0. 中文译本 © 2026 坟头草译。译文保留原著署名；物种学名、化学式、文献引用及专有名词按原书保留。
      ]
      #v(0.45em)
      #text(size: 8.8pt, fill: luma(85))[
        原书共三篇十六章，内容覆盖海洋污染研究方法、主要污染类型，以及多重压力源、减缓、生态修复与国际法规框架。章节末附学习问题与活动、参考文献；书末含附录与索引。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

// 图（位图，中文图注）
#let fig(num, src, cap, width: 88%, maxh: 10.8cm) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: true,
  gap: 0.30em,
  align(center, if type(src) == str { image(src, width: width, height: maxh, fit: "contain") } else { src }),
  caption: [#text(weight: "bold", fill: luma(30))[图 #num]　#cap],
)

// 表（中文表题在表上方）
#let tbl(num, cap, body, cols: 3) = block(
  above: 1.0em,
  below: 1.05em,
  breakable: false,
  width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
  #block(sticky: true, width: 100%)[
    #align(center, block(width: 92%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.2pt, fill: luma(35))[#text(weight: "bold")[表 #num]　#cap]
    ])
  ]
  #v(0.35em)
  #align(center, body)
]

// 跨页长表（表头自动重复）
#let tbll(num, cap, body) = block(
  above: 1.0em,
  below: 1.05em,
  breakable: true,
  width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
  #block(sticky: true, width: 100%)[
    #align(center, block(width: 92%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.2pt, fill: luma(35))[#text(weight: "bold")[表 #num]　#cap]
    ])
  ]
  #v(0.35em)
  #align(center, body)
]

#let tbl-plain(body) = block(above: 0.9em, below: 0.95em, breakable: true, width: 100%)[
  #align(center, body)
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

#let author-line(authors) = align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
  #text(size: 10pt, fill: luma(65))[#authors]
]

#let refs-wrap(body) = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.48em, justify: true)
  #set text(size: 9.2pt)
  #body
]

#let ref-entry(body) = block(above: 1.0em, below: 0.9em, width: 100%)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.25em, leading: 0.82em, spacing: 0.35em, justify: true)
  #set text(size: 9.0pt)
  #body
]

#let book(body) = {
  set document(title: book-title, author: "Amanda Reichelt-Brushett (ed.)")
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
      #set par(first-line-indent: 0pt)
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
  show table: set par(first-line-indent: 0pt, leading: 0.70em, spacing: 0.38em)
  show table.cell: set text(size: 8.3pt)
  show table: set text(size: 8.3pt)
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      set par(first-line-indent: 0pt)
      set text(size: 8.4pt, fill: luma(90))
      grid(columns: (1fr, auto), align(left)[海洋污染：监测、管理与减缓], align(right)[坟头草译])
    }
  })
  body
}
