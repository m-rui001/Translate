// ============================================================
//  《水生寄生虫学：海洋与淡水寄生虫的生态和环境概念及意义》
//  中文译本 —— 版式与组件
//  Aquatic Parasitology: Ecological and Environmental Concepts
//  and Implications of Marine and Freshwater Parasites
//  N. J. Smit, B. Sures (eds.), Springer 2025
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#0f4c5c")
#let accent2 = rgb("#2a7f8f")
#let accent3 = rgb("#7a4e2d")
#let ink-soft = luma(95)
#let rule-gray = luma(180)

// 封面装饰：海洋中的寄生虫与宿主（CeTZ 绘制，原创示意）
#let cover-art() = canvas({
  import draw: *
  // 水波
  for i in range(0, 9) {
    let y = -1.9 + i * 0.48
    let pts = range(0, 61).map(k => {
      let x = -3.0 + k * 0.1
      (x, y + 0.10 * calc.sin(k * 0.42 + i * 0.7) + 0.05 * calc.sin(k * 0.91))
    })
    line(..pts, stroke: (paint: rgb("#8fc7cf").transparentize(55%), thickness: 0.6pt))
  }
  // 鱼形宿主（贝塞尔轮廓）
  let fish = (
    (-1.9, 0.25), (-1.1, 0.85), (0.2, 0.80), (1.1, 0.35), (1.9, 0.05),
    (1.1, -0.30), (0.2, -0.72), (-1.1, -0.78), (-1.9, -0.25), (-1.35, 0.02), (-1.9, 0.25)
  )
  line(..fish, close: true, fill: rgb("#dceff2"), stroke: (paint: accent2, thickness: 1.1pt))
  // 眼
  circle((0.95, 0.22), radius: 0.075, fill: accent)
  circle((0.97, 0.24), radius: 0.022, fill: white)
  // 鳃线
  bezier((0.45, 0.55), (0.30, 0.15), (0.32, -0.15), (0.47, -0.48), stroke: (paint: accent2, thickness: 0.9pt))
  // 体表寄生虫（椭圆形吸虫/桡足类示意）
  let bugs = ((-0.65, 0.18), (-0.15, -0.26), (0.18, 0.32), (-0.95, -0.38), (0.62, -0.05))
  for (i, p) in bugs.enumerate() {
    circle(p, radius: 0.09, fill: rgb("#c46b3a").lighten(10%), stroke: (paint: rgb("#7a3b1c"), thickness: 0.6pt))
    line((p.at(0) - 0.16, p.at(1)), (p.at(0) - 0.32, p.at(1) + 0.08), stroke: (paint: rgb("#7a3b1c"), thickness: 0.6pt))
  }
  // 游离幼虫（纤毛/尾蚴示意）
  for k in range(0, 8) {
    let ang = k * 45deg
    let c = (2.25 * calc.cos(ang) + 0.2, 0.25 + 1.15 * calc.sin(ang))
    circle(c, radius: 0.07, fill: rgb("#2a7f8f").transparentize(15%), stroke: none)
    line(c, (c.at(0) + 0.20 * calc.cos(ang + 20deg), c.at(1) + 0.20 * calc.sin(ang + 20deg)), stroke: (paint: accent2.transparentize(20%), thickness: 0.6pt))
  }
}, length: 1.65cm)

#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2.0cm, y: 2.0cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(1.0cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10.5pt, fill: accent2, tracking: 2.5pt)[生命科学译丛]
    ]
    #v(0.55em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 31pt, weight: "bold", fill: accent)[水生寄生虫学]
    ]
    #v(0.35em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 16.5pt, weight: "bold", fill: accent3)[海洋与淡水寄生虫的生态和环境概念及意义]
    ]
    #v(0.7em)
    #align(center)[#line(length: 40%, stroke: 1.1pt + accent2)]
    #v(0.55em)
    #align(center)[
      #text(font: "Times New Roman", size: 12pt, fill: luma(65))[Aquatic Parasitology: Ecological and Environmental Concepts and Implications of Marine and Freshwater Parasites]
    ]
    #v(0.7em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[尼科·J·斯密特　贝恩德·苏雷斯　编]
    ]
    #v(0.3em)
    #align(center)[
      #text(font: "Times New Roman", size: 10pt, fill: luma(75))[Nico J. Smit · Bernd Sures]
    ]
    #v(0.55em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[坟头草　译]
    ]
    #v(0.5cm)
    #align(center)[
      #box(width: 13.6cm, height: 9.6cm)[#align(center + horizon)[#cover-art()]]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(100))[Springer，2025　·　DOI: 10.1007/978-3-031-83903-0]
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
    #v(2.4cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 23pt, weight: "bold", fill: accent)[水生寄生虫学：海洋与淡水寄生虫的生态和环境概念及意义]
      #v(0.8em)
      #text(font: "Times New Roman", size: 11.5pt, fill: luma(75))[Aquatic Parasitology: Ecological and Environmental Concepts and Implications of Marine and Freshwater Parasites]
      #v(1.9em)
      #text(size: 11.5pt)[尼科·J·斯密特　贝恩德·苏雷斯　编]
      #v(0.35em)
      #text(size: 10pt, fill: luma(80))[Nico J. Smit · Bernd Sures (eds.)]
      #v(0.5em)
      #text(size: 11.5pt)[坟头草　译]
    ]
    #v(1.3cm)
    #pad(left: 1.1cm, right: 1.1cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.3pt, fill: luma(70))[
        本书据 Nico J. Smit 与 Bernd Sures 编 *Aquatic Parasitology: Ecological and Environmental Concepts and Implications of Marine and Freshwater Parasites*（Cham: Springer, 2025；#link("https://doi.org/10.1007/978-3-031-83903-0")[doi:10.1007/978-3-031-83903-0]）译出。原书以 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议发布，插图版权与授权信息见各图注。译文保留原著署名；物种学名、文献引用与专有名词首次出现时附原文，插图沿用原书并对其中的关键示意图以 CeTZ 重绘。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

// 图（位图，中文图注）
#let fig(num, src, cap, width: 88%, maxh: 11.4cm) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: true,
  gap: 0.30em,
  align(center, image(src, width: width, height: maxh, fit: "contain")),
  caption: [#text(weight: "bold", fill: luma(30))[图 #num]　#cap],
)

// 图（CeTZ 重绘）
#let fig-cetz(num, body, cap, width: 12.4cm, maxh: 11.2cm) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: true,
  gap: 0.32em,
  align(center, box(width: width, height: maxh)[#align(center + horizon, body)]),
  caption: [#text(weight: "bold", fill: luma(30))[图 #num]　#cap],
)

// 表（中文表题在表上方）
#let tbl(num, cap, body) = block(
  above: 1.0em,
  below: 1.05em,
  breakable: true,
  width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
  #align(center, block(width: 92%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.2pt, fill: luma(35))[#text(weight: "bold")[表 #num]　#cap]
  ])
  #v(0.35em)
  #align(center, body)
]

// 行间公式（右侧编号）
#let eqn(num, body) = block(above: 0.85em, below: 0.85em, width: 100%)[
  #set par(first-line-indent: 0pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.6em,
    align(center, body),
    align(right)[#text(size: 9.6pt)[(#num)]],
  )
]

// 参考文献缩进块
#let refs-wrap(body) = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.50em, justify: true)
  #set text(size: 9.3pt)
  #body
]

// 章首元信息（英文原题、作者；不入目录）
#let chap-meta(en-title, authors) = align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
  #text(font: "Times New Roman", size: 10.2pt, style: "italic", fill: luma(85))[#en-title]
  #v(0.25em)
  #text(size: 9.8pt, fill: luma(70))[#authors]
]

// 摘要框
#let abstract-box(body) = block(
  width: 100%,
  above: 0.9em,
  below: 1.2em,
  inset: (x: 0.2cm, y: 0.15em),
)[
  #set par(first-line-indent: (amount: 2em, all: true), justify: true, leading: 0.78em, spacing: 0.45em)
  #set text(size: 9.6pt)
  #block(inset: (left: 0.55em), stroke: (left: 1.2pt + accent2), width: 100%)[
    #body
  ]
]

#let footnote-style() = {
  show footnote.entry: set text(size: 8.1pt, fill: luma(55))
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
}

#let book-title = "水生寄生虫学：海洋与淡水寄生虫的生态和环境概念及意义"

#let book(body) = {
  set document(title: book-title, author: "Nico J. Smit, Bernd Sures")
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
    block(above: 0.25em, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, fill: accent, it)
      #v(0.30em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.30em, below: 0.62em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.48em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.40em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.7pt, fill: accent2, it)
  ]
  show heading.where(level: 5): it => block(above: 0.8em, below: 0.35em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.3pt, style: "italic", it)
  ]

  // 图与表
  show figure: set block(above: 0.95em, below: 1.0em, breakable: false)
  show figure.caption: set text(size: 9.0pt, fill: luma(45))
  show figure.caption: set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  show figure.caption: it => align(center, block(width: 88%, it))
  show math.equation.where(block: true): set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.42em)
  show table.cell: set text(size: 8.7pt)
  show table: set text(size: 8.7pt)

  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))

  footnote-style()

  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      set text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 7.8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[水生寄生虫学：海洋与淡水寄生虫的生态和环境概念及意义],
        align(right)[#if hs.len() > 0 { hs.last().body } else []],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}
