// ============================================================
//  《基因组预测的多元统计机器学习方法》中文译本 —— 版式模板
//  Multivariate Statistical Machine Learning Methods for
//  Genomic Prediction (Montesinos López, Montesinos López, Crossa; Springer 2022)
// ============================================================
#import "@preview/cetz:0.5.3" as cetz

#let book-title = "基因组预测的多元统计机器学习方法"
#let book-subtitle = "Multivariate Statistical Machine Learning Methods for Genomic Prediction"
#let book-authors = "奥斯瓦尔·安东尼奥·蒙特西诺斯·洛佩斯　阿韦拉多·蒙特西诺斯·洛佩斯　何塞·克罗斯"
#let book-authors-en = "Osval A. Montesinos López, Abelardo Montesinos López, José Crossa"
#let book-translator = "坟头草"

#let accent = rgb("#14524a")
#let accent2 = rgb("#2d7a6a")
#let accent3 = rgb("#0f3d38")
#let ink-soft = luma(95)
#let rule-gray = luma(185)

// 页眉
#let book-header() = context {
  let p = counter(page).get().first()
  if p > 1 {
    let cur = here().page()
    let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
    let before = query(heading.where(level: 1).before(here()))
    let hs = if onpage.len() > 0 { onpage } else { before }
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: ink-soft)
    grid(
      columns: (1fr, auto),
      align(left)[基因组预测的多元统计机器学习方法],
      align(right)[#if hs.len() > 0 { hs.last().body } else []],
    )
    v(-3pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
}

#let book(body) = {
  set document(
    title: book-title,
    author: (book-authors, book-authors-en, book-translator),
  )
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.9cm, top: 2.15cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Times New Roman", "Noto Serif SC", "SimSun"),
    size: 10.4pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.84em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none, outlined: true, bookmarked: true)
  show heading: set text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), lang: "zh")
  show heading: set block(sticky: true)

  // 一级标题：章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.25em, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false)
      #text(size: 19.5pt, weight: "bold", fill: accent)[#it.body]
      #v(0.32em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.62em, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 13.2pt, weight: "bold", fill: accent)[#it.body]
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.48em, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 11.5pt, weight: "bold", fill: accent2)[#it.body]
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.38em, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 10.8pt, weight: "bold", fill: accent2)[#it.body]
  ]
  // 五级标题
  show heading.where(level: 5): it => block(above: 0.8em, below: 0.32em, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 10.4pt, weight: "bold", style: "italic", fill: accent2)[#it.body]
  ]

  // 正文中的 R 代码与行内代码
  show raw.where(block: true): set text(size: 7.9pt, font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC", "SimSun"))
  show raw.where(block: true): set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.42em)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(247),
    stroke: (left: 1.6pt + luma(205)),
    inset: (left: 8pt, right: 8pt, top: 5.5pt, bottom: 5.5pt),
    radius: 1.5pt,
    above: 0.55em,
    below: 0.65em,
    breakable: true,
  )[#it]
  show raw.where(block: false): it => box(
    fill: luma(242),
    inset: (x: 2.2pt, y: 0.3pt),
    radius: 1.5pt,
    text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 0.87em, it),
  )

  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math", "Times New Roman"))
  show math.equation: set block(breakable: false)

  set page(header: book-header())

  body
}

#let en(body) = text(font: ("Times New Roman", "Noto Serif SC"))[#body]

// 行间公式：居中，右侧编号
#let eqn(num, body) = block(
  above: 0.68em, below: 0.68em, width: 100%, breakable: false,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.7em,
    align: (center + horizon, right + horizon),
    body,
    if num != none [
      #text(size: 9pt, font: ("Times New Roman", "Noto Serif SC"), fill: luma(55))[(#num)]
    ] else [],
  )
]

// 位图插图：中文图注（88% 宽，0.72em 行距，不逐行居中）
#let figx(img, num, cap, width: auto) = block(
  above: 0.85em, below: 0.95em, breakable: false, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #if width == auto { image(img) } else { image(img, width: width) }
  ]
  #v(0.25em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.38em)
    #text(size: 9pt, font: ("Times New Roman", "Noto Sans SC"), fill: luma(50))[
      #text(weight: "bold", fill: accent)[图 #num]　#cap
    ]
  ]
]

// CeTZ 重绘插图：body 为绘图内容
#let figc(body, num, cap) = block(
  above: 0.85em, below: 0.95em, breakable: false, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#body]
  #v(0.25em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.38em)
    #text(size: 9pt, font: ("Times New Roman", "Noto Sans SC"), fill: luma(50))[
      #text(weight: "bold", fill: accent)[图 #num]　#cap
    ]
  ]
]

// 表格：表注在上方，88% 宽
#let tabx(num, cap, body, size: 8.8pt, long: false) = block(
  above: 0.9em, below: 0.95em, width: 100%, breakable: long,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
  #block(width: 88%)[
    #text(size: 9pt, font: ("Times New Roman", "Noto Sans SC"), fill: luma(50))[
      #text(weight: "bold", fill: accent)[表 #num]　#cap
    ]
  ]
  #v(0.32em)
  #align(center)[#text(size: size)[#body]]
]

// 列表：两列表格布局（grid 在 0.15 中对多行段落行高计算有缺陷，改用无边框 table）
#let listblock(..cells) = block(
  above: 0.42em, below: 0.55em, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.84em, spacing: 0.42em)
  #table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (left: 0pt, right: 0.55em, top: 0.16em, bottom: 0.16em),
    align: (left + top, left + top),
    ..cells,
  )
]

// 参考文献：两列表格布局，紧行距
#let refblock(..cells) = block(
  above: 0.5em, below: 0.75em, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.42em)
  #set text(size: 9.2pt)
  #table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (left: 0pt, right: 0.45em, top: 0.12em, bottom: 0.12em),
    align: (right + top, left + top),
    ..cells,
  )
]

// 封面
#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(3.6cm)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 11.5pt, fill: accent2, tracking: 1.5pt)[基因组预测与统计机器学习系列]
    #v(0.7em)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 29pt, weight: "bold", fill: accent)[基因组预测的]
    #v(0.18em)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 31pt, weight: "bold", fill: accent)[多元统计机器学习方法]
    #v(1.05em)
    #line(length: 46%, stroke: 1.2pt + accent2)
    #v(1.0em)
    #text(font: "Times New Roman", size: 14.5pt, fill: luma(62))[Multivariate Statistical Machine Learning Methods]
    #v(0.15em)
    #text(font: "Times New Roman", size: 14.5pt, fill: luma(62))[for Genomic Prediction]
    #v(3.2em)
    #text(size: 11.8pt, fill: luma(55))[Osval A. Montesinos López　·　Abelardo Montesinos López　·　José Crossa　著]
    #v(0.5em)
    #text(size: 11.8pt, fill: luma(55))[坟头草　译]
    #v(1fr)
    #text(size: 8.8pt, fill: luma(105))[Springer，2022　·　Open Access（CC BY 4.0）]
    #v(0.25em)
    #text(size: 8.8pt, fill: luma(105))[Foreword by Fred van Eeuwijk]
  ]
}

// 扉页
#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.8cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent)[基因组预测的多元统计机器学习方法]
      #v(0.75em)
      #text(font: "Times New Roman", size: 11pt, fill: luma(80))[Multivariate Statistical Machine Learning Methods for Genomic Prediction]
      #v(1.9em)
      #text(size: 11pt)[Osval Antonio Montesinos López　著]
      #v(0.35em)
      #text(size: 11pt)[Abelardo Montesinos López　著]
      #v(0.35em)
      #text(size: 11pt)[José Crossa　著]
      #v(0.55em)
      #text(size: 11pt)[坟头草　译]
    ]
    #v(1.3cm)
    #pad(left: 1.0cm, right: 1.0cm)[
      #set par(first-line-indent: 0pt, leading: 0.84em)
      #text(size: 9.3pt, fill: luma(70))[
        本书据 Osval Antonio Montesinos López、Abelardo Montesinos López 与 José Crossa 所著 *Multivariate Statistical Machine Learning Methods for Genomic Prediction*（Springer，2022，XXIV+691 页）译出。
        原书为 Open Access 出版物，依 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议发布。
        译文保留原著署名与许可信息；书中的数学公式、R 代码、数据表与图题均按原书顺序完整译出，关键示意图以 CeTZ 重绘。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}
