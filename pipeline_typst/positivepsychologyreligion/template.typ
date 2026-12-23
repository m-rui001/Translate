// ============================================================
//  《积极心理学、宗教与灵性手册》中文译本模板
//  Handbook of Positive Psychology, Religion, and Spirituality
//  E. B. Davis, E. L. Worthington Jr., S. A. Schnitker (eds.), Springer 2023
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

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
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.2em, below: 0.48em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 13.2pt, fill: c-main-d, it.body)
    #v(0.18em)
    #line(length: 100%, stroke: 0.5pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.36em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 11.3pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.28em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 10.5pt, fill: c-accent, weight: "bold", it.body)
  ]
  show heading.where(level: 5): it => block(above: 0.65em, below: 0.22em, width: 100%)[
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
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#eef3f5"), stroke: none))
  #place(top + left, rect(width: 100%, height: 14.0cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.38cm, fill: c-accent, stroke: none))
  // 装饰：上升螺旋与交汇节点（象征积极心理学与宗教/灵性研究的整合）
  #place(top + left, dx: 10.2cm, dy: 1.1cm, canvas({
    import draw: *
    let pts = ((0,2.5),(1.0,2.9),(2.1,2.4),(3.1,1.6),(4.0,0.55),(4.6,-0.55),(4.8,-1.8),(4.4,-3.0))
    for i in range(pts.len() - 1) {
      line(pts.at(i), pts.at(i+1), stroke: (paint: rgb("#79bdb4"), thickness: 1.0pt), mark: if i > 0 { none } else { none })
    }
    line((0,2.5),(4.4,-3.0), stroke: (paint: rgb("#d9a45b"), thickness: 0.75pt, dash: "dashed"))
    for p in pts {
      circle(p, radius: if p == pts.at(3) { 0.19 } else { 0.1 }, fill: if p == pts.at(3) { rgb("#e9a94f") } else { rgb("#d5e8e5") }, stroke: none)
    }
    circle((3.3,-2.4), radius: 0.7, fill: none, stroke: (paint: rgb("#79bdb4"), thickness: 0.65pt))
    circle((3.3,-2.4), radius: 0.38, fill: none, stroke: (paint: rgb("#79bdb4"), thickness: 0.65pt))
  }))
  #place(top + left, dx: 1.95cm, dy: 1.35cm, box(width: 14cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.3pt, fill: rgb("#cfe0e8"), font: "Times New Roman")[
      HANDBOOK OF POSITIVE PSYCHOLOGY, RELIGION, AND SPIRITUALITY
    ]
  ])
  #place(top + left, dx: 1.95cm, dy: 2.9cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 31pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[积极心理学、宗教]
    #v(0.26em)
    #text(size: 31pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[与灵性手册]
    #v(0.62em)
    #text(size: 13.5pt, fill: rgb("#cfe6e3"), font: ("Noto Serif SC", "Times New Roman"))[历史、方法、文化、发展与应用的整合视野]
    #v(0.78em)
    #text(size: 9.6pt, fill: rgb("#9fc6ce"), font: "Times New Roman", style: "italic")[
      Handbook of Positive Psychology, Religion, and Spirituality
    ]
    #v(0.82em)
    #line(length: 24%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.95cm, dy: 14.55cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 11pt, weight: "bold", fill: c-main-d)[
      Edward B. Davis　·　Everett L. Worthington Jr.　·　Sarah A. Schnitker　编
    ]
    #v(0.85em)
    #text(size: 13pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.95cm, dy: -1.55cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.3pt, fill: luma(80))[
      原著由 Springer（Cham）于 2023 年出版，开放获取（CC BY 4.0）\
      DOI: 10.1007/978-3-031-10274-5　·　中文译本供学习研究使用，署名原作者与译者
    ]
  ])
]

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
