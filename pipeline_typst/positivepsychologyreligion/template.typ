// ============================================================
//  《积极心理学、宗教与灵性手册》中文译本模板
//  Handbook of Positive Psychology, Religion, and Spirituality
//  E. B. Davis, E. L. Worthington Jr., S. A. Schnitker (eds.), Springer 2023
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_b2coverkit.typ": b2cover

// ---------------- 配色 ----------------
#let c-main = rgb("#234a5e")
#let c-main-d = rgb("#16313f")
#let c-accent = rgb("#2e827a")
#let c-accent-l = rgb("#e9f4f2")
#let c-amber = rgb("#a9661b")
#let c-amber-l = rgb("#fcf4e8")
#let c-rose = rgb("#9b4a5b")
#let c-rose-l = rgb("#f9eef0")
#let c-soft = rgb("#eaf0f4")
#let c-soft2 = rgb("#f6f9fa")
#let c-line = rgb("#b7c7d2")
#let c-ink = luma(22)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.08cm, top: 2.12cm, bottom: 1.88cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.3pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[积极心理学、宗教与灵性手册　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set heading(outlined: true, bookmarked: true, numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：篇 / 章
  show heading.where(level: 1): it => {
    block(above: 0.55cm, below: 0.95em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #line(length: 100%, stroke: 1.8pt + c-main)
      #v(0.5em)
      #text(size: 18.6pt, fill: c-main-d, it.body)
      #v(0.4em)
      #line(length: 26%, stroke: 1.0pt + c-accent)
    ]
  }
  // 二级标题：节（above 明显大于正文段距 0.8em，below 保证标题与正文分离）
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 13.2pt, fill: c-main-d, it.body)
    #v(0.18em)
    #line(length: 100%, stroke: 0.5pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.4em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 11.3pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 1.25em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 10.5pt, fill: c-accent, weight: "bold", it.body)
  ]
  show heading.where(level: 5): it => block(above: 1.15em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.56em)
    #text(size: 10.0pt, fill: c-main, weight: "bold", it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.3pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.65em)
  show figure.caption: it => align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.1pt, font: ("Times New Roman", "Noto Serif SC"))
      #it.body
    ]
  ]
  body
}

// ---------------- 图块与图注 ----------------
#let fig(num, cap, body, width: 92%, above: 0.8em, below: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #figure(
    align(center, box(width: width, align(center, body))),
    caption: [#text(weight: "bold", fill: c-main-d)[图 #num]　#cap],
    supplement: none, numbering: none, kind: image, gap: 0.36em
  )
]

#let figimg(num, cap, src, width: 82%) = fig(num, cap, image(src, width: 100%), width: width)

// ---------------- 表块 ----------------
#let tab(num, cap, body, note: none, size: 8.4pt, breakable: false, above: 0.85em, below: 0.9em) = block(
  width: 100%, breakable: breakable, above: above, below: below
)[
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.1pt, font: ("Times New Roman", "Noto Serif SC"))
      #text(weight: "bold", fill: c-main-d)[表 #num]　#cap
    ]
  ]
  #v(0.38em)
  #align(center)[
    #set text(size: size)
    #body
  ]
  #if note != none {
    v(0.3em)
    block(width: 90%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
      #text(size: 7.9pt, fill: luma(65), note)
    ]
  }
]

#let th(..args) = table.cell(..args, fill: c-soft, inset: (x: 3.2pt, y: 3.4pt))
#let td(..args) = table.cell(..args, inset: (x: 3.2pt, y: 2.9pt))

// ---------------- 公式块 ----------------
#let eq(n, body, above: 0.5em, below: 0.5em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(columns: (1fr, auto), column-gutter: 0.4em,
    align: (center + horizon, right + horizon), body, text(size: 9.6pt)[(#n)])
]
#let eqn(body) = block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------------- 列表与参考文献 ----------------
#let glist(items, marker: "•", size: 10.1pt) = block(width: 100%, grid(
  columns: (1.15em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.map(it => (text(fill: c-accent, size: size)[#marker], text(size: size, it))).flatten()
))
#let glistx(items, start: 1, size: 10.1pt) = block(width: 100%, grid(
  columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (text(fill: c-main-d, weight: "bold", size: size)[#(i + start).], text(size: size, it))).flatten()
))

#let reflist(items) = block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.71em, spacing: 0.32em)
  #grid(
    columns: (0.85em, 1fr), column-gutter: 0.38em,
    align: (left + top, left + top), row-gutter: 0.34em,
    ..items.map(it => (text(size: 7.2pt, fill: c-accent)[•], text(size: 8.35pt, font: ("Times New Roman", "Noto Serif SC"), it))).flatten()
  )
]

// ---------------- 作者行 / 关键词 ----------------
#let authorline(names) = align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #v(-0.2em)
  #text(size: 10.0pt, fill: luma(55), font: ("Times New Roman", "Noto Serif SC"), names)
]

#let keywordline(kw) = align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #v(-0.1em)
  #text(size: 8.8pt, fill: luma(70))[#text(weight: "bold", fill: c-accent)[关键词：]#kw]
]

// ---------------- 封面 / 扉页 / 目录 ----------------
#let cover-page() = b2cover((
  layout: "paper",
  motif: "curve",
  title-font: "serif",
  panel: rgb("#16313f"),
  panel2: rgb("#234a5e"),
  accent: rgb("#c98a45"),
  accent2: rgb("#86c4b6"),
  bg: rgb("#f4f6f3"),
  ink: rgb("#1c2a30"),
  title: ("积极心理学、宗教", "与灵性手册"),
  orig: "Handbook of Positive Psychology, Religion, and Spirituality",
  author: ("Edward B. Davis　Everett L. Worthington Jr.", "Sarah A. Schnitker　编"),
  kicker: "SPRINGER · 2023 · CC BY 4.0",
  footer: (
    "原书 Handbook of Positive Psychology, Religion, and Spirituality · Springer（2023）· CC BY 4.0",
    "中文全译本 · 坟头草 译",
  ),
  tags: ("积极心理学", "宗教与灵性", "心理健康"),
))

#let imprint-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.0cm)
  #align(center)[
    #text(size: 23pt, weight: "bold", fill: c-main-d)[积极心理学、宗教与灵性手册]
    #v(0.55em)
    #text(size: 12.5pt, fill: luma(45))[历史、方法、文化、发展与应用的整合视野]
    #v(0.42em)
    #text(size: 10.2pt, font: "Times New Roman", style: "italic", fill: luma(70))[
      Handbook of Positive Psychology, Religion, and Spirituality
    ]
  ]
  #v(1.05em)
  #align(center)[
    #text(size: 10.8pt)[Edward B. Davis、Everett L. Worthington Jr.、Sarah A. Schnitker　编]\
    #v(0.35em)
    #text(size: 10.8pt)[坟头草　译]
  ]
  #v(1.25cm)
  #block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
    #set text(size: 9.1pt, fill: luma(50))
      本书是积极心理学与宗教 / 灵性心理学交叉领域的综合性手册。全书分为八篇、共 31 章：从历史与理论根基、测量与方法多样性，到文化语境、宗教传统、毕生发展、幸福与福祉、性格优势与美德、临床与应用实践，最后展望领域整合与未来方向。各章系统梳理理论模型、实证证据与实践启示，既呈现两个领域共享的问题意识，也直面概念、方法与文化层面的分歧，为研究者、临床工作者与宗教社群实践者提供权威参考。
  ]
  #v(0.8cm)
  #block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #set text(size: 8.4pt, fill: luma(70))
      原著信息：E. B. Davis, E. L. Worthington Jr., & S. A. Schnitker (Eds.), *Handbook of Positive Psychology, Religion, and Spirituality*, Springer, Cham, 2023, XXIV + 513 pp. DOI: 10.1007/978-3-031-10274-5.\
      开放获取许可：Creative Commons Attribution 4.0 International (CC BY 4.0)，允许使用、共享、改编、传播与复制，惟须适当署名。中文翻译：坟头草。译文仅供学习与研究使用；原文所有权利归原作者与出版者所有。
  ]
]

#let fmhead(title, en: none) = block(above: 1.0cm, below: 1.0em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(size: 18pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#title]
    #if en != none {
      v(0.35em)
      text(size: 9.5pt, fill: luma(95), font: "Times New Roman", style: "italic", en)
    }
    #v(0.8em)
    #line(length: 18%, stroke: 0.8pt + c-accent)
  ]
]

#let toc-page() = {
  page(numbering: "i", header: none)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[#text(size: 19pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[目　录]]
    #v(0.85em)
    #show outline.entry: set block(above: 0.42em, below: 0.42em)
    #show outline.entry: set text(size: 9.4pt)
    #show outline.entry.where(level: 1): set text(size: 10.0pt, weight: "bold")
    #outline(title: none, depth: 2, indent: auto)
  ]
}

#let part-page(num-cn, title, en, chapters) = page[
  #set par(first-line-indent: 0pt)
  #v(0.55cm)
  #heading(level: 1)[#num-cn　#title]
  #v(0.4em)
  #align(center)[
    #text(size: 11pt, fill: luma(95), font: "Times New Roman", style: "italic", en)
    #v(0.9em)
    #line(length: 22%, stroke: 1pt + c-accent)
  ]
  #v(1.1cm)
  #block(width: 78%, inset: (left: 0.8em, right: 0.8em))[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.78em, spacing: 0.55em)
    #glist(chapters, marker: "•", size: 9.9pt)
  ]
]

#let chapter-head(num, title, authors, keywords) = {
  heading(level: 1)[#num　#title]
  authorline(authors)
  if keywords != none and keywords != "" {
    keywordline(keywords)
  }
  v(0.55em)
}
