// ============================================================
//  《生命历程健康发育手册》中文译本 —— 版式与自定义组件
//  Handbook of Life Course Health Development (Halfon, Forrest,
//  Lerner & Faustman eds., Springer 2018, CC BY 4.0)
// ============================================================

#let accent = rgb("#1b4d5e")
#let accent2 = rgb("#2e6f8e")
#let ink-soft = luma(95)
#let rule-gray = luma(185)
#let box-bg = rgb("#f2f6f8")
#let box-line = rgb("#9db8c4")

// ---------- 章作者行 ----------
#let authors(names) = {
  align(right)[
    #set par(first-line-indent: 0pt, justify: false, spacing: 0.2em)
    #text(size: 9.6pt, fill: luma(75))[#names]
  ]
}

// ---------- 框内小节（原书 FormalPara）----------
#let boxed(title, body) = {
  block(
    width: 100%,
    fill: box-bg,
    stroke: (left: 2.2pt + accent2),
    inset: (left: 10pt, right: 9pt, top: 7pt, bottom: 7pt),
    radius: 2pt,
    breakable: true,
    above: 0.75em,
    below: 0.75em,
  )[
    #set par(first-line-indent: 0pt, leading: 0.82em, justify: true, spacing: 0.45em)
    #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.2pt, fill: accent)[#title]
    #v(0.25em)
    #body
  ]
}

// ---------- 引文块 ----------
#let bq(body) = {
  block(
    width: 92%,
    inset: (left: 12pt, right: 6pt, top: 3pt, bottom: 3pt),
    stroke: (left: 1.6pt + luma(170)),
    above: 0.8em,
    below: 0.8em,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
    #set text(size: 9.7pt, fill: luma(55))
    #body
  ]
}

// ---------- 图块 ----------
#let fig(path, caption, img-width: 88%) = {
  block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #align(center, image(path, width: img-width))
    #v(0.35em)
    #align(center)[
      #block(width: 88%)[
        #set par(first-line-indent: 0pt, leading: 0.72em, justify: true, spacing: 0.3em)
        #set text(size: 9.1pt, fill: luma(40))
        #caption
      ]
    ]
  ]
}

// ---------- 以内容直接绘制图（CeTZ 等）----------
#let fig-raw(body, caption) = {
  block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #align(center, body)
    #v(0.35em)
    #align(center)[
      #block(width: 88%)[
        #set par(first-line-indent: 0pt, leading: 0.72em, justify: true, spacing: 0.3em)
        #set text(size: 9.1pt, fill: luma(40))
        #caption
      ]
    ]
  ]
}

// ---------- 表块 ----------
#let tab(caption, body) = {
  block(width: 100%, breakable: true, above: 1.0em, below: 1.0em)[
    #align(center)[
      #block(width: 88%)[
        #set par(first-line-indent: 0pt, leading: 0.72em, justify: true, spacing: 0.3em)
        #set text(size: 9.1pt, fill: luma(40))
        #caption
      ]
    ]
    #v(0.3em)
    #align(center, body)
  ]
}

// ---------- 列表 ----------
#let ulist(..items) = block(above: 0.55em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.82em, justify: true, spacing: 0.35em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.35em,
    align: (left + top, left + top),
    ..items.pos().map(it => (text(fill: accent)[•], it)).flatten()
  )
]

#let olist(..items) = {
  let arr = items.pos()
  block(above: 0.55em, below: 0.55em)[
    #set par(first-line-indent: 0pt, leading: 0.82em, justify: true, spacing: 0.35em)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.55em,
      row-gutter: 0.35em,
      align: (right + top, left + top),
      ..range(arr.len()).map(i => (text(fill: accent)[#(i + 1).], arr.at(i))).flatten()
    )
  ]
}

// ---------- 参考文献标题（不进目录，进书签）----------
#let refs-heading() = heading(level: 3, outlined: false, bookmarked: true)[参考文献]

// ---------- 全书样式 ----------
#let book(body) = {
  set document(title: "生命历程健康发育手册", author: "Neal Halfon, Christopher B. Forrest, Richard M. Lerner, Elaine M. Faustman (eds.)")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.15cm, bottom: 1.95cm),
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
  // 一级：部分扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 0.2em, below: 1.4em)[
      #set par(first-line-indent: 0pt, justify: false)
      #align(center)[
        #v(6.5cm)
        #line(length: 32%, stroke: 1.2pt + accent2)
        #v(1.0em)
        #text(size: 23pt, fill: accent, it.body)
        #v(1.0em)
        #line(length: 32%, stroke: 1.2pt + accent2)
      ]
    ]
  }
  // 二级：章标题
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 0.3em, below: 1.25em)[
      #set par(first-line-indent: 0pt, justify: false, spacing: 0.3em)
      #text(size: 19.5pt, fill: accent, it.body)
      #v(0.38em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 三级：节标题
  show heading.where(level: 3): it => block(above: 1.25em, below: 0.62em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it.body)
  ]
  // 四级：小节标题
  show heading.where(level: 4): it => block(above: 1.0em, below: 0.48em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it.body)
  ]
  // 五级：更小一级的小节标题
  show heading.where(level: 5): it => block(above: 0.85em, below: 0.4em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.6pt, fill: accent2, it.body)
  ]
  // 表格全局样式
  show table: set text(size: 8.9pt)
  show table.cell: set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
  // 脚注样式
  show footnote.entry: set text(size: 8.5pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, justify: true)
  // 页眉
  set page(header: context {
    let p = counter(page).get().first()
    let cur = here().page()
    let onpage = query(heading.where(level: 1).or(heading.where(level: 2))).filter(h => h.location().page() == cur)
    let before = query(heading.where(level: 1).or(heading.where(level: 2)).before(here()))
    let hs = if onpage.len() > 0 { onpage } else { before }
    if p > 1 {
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[生命历程健康发育手册],
        align(right)[#if hs.len() > 0 { hs.last().body }],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(4.6cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 13pt, fill: accent2, tracking: 1.5pt)[HANDBOOK OF LIFE COURSE HEALTH DEVELOPMENT]
      #v(1.4em)
      #line(length: 36%, stroke: 1.2pt + accent2)
      #v(1.2em)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 33pt, weight: "bold", fill: accent)[生命历程健康发育手册]
      #v(1.2em)
      #line(length: 36%, stroke: 1.2pt + accent2)
      #v(2.6em)
      #text(size: 12.5pt, fill: luma(55))[尼尔·哈尔丰　克里斯托弗·B. 福雷斯特]
      #v(0.35em)
      #text(size: 12.5pt, fill: luma(55))[理查德·M. 勒纳　伊莱恩·M. 福斯特曼　主编]
      #v(1.5em)
      #text(size: 12pt, fill: luma(60))[坟头草　译]
      #v(1fr)
      #text(size: 9.5pt, fill: luma(100))[Springer, 2018]
      #v(0.3em)
      #text(size: 9.5pt, fill: luma(100))[CC BY 4.0]
    ]
  ]
}

// ---------- 扉页 / 版权页 ----------
#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(3.0cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 22pt, weight: "bold", fill: accent)[生命历程健康发育手册]
      #v(0.8em)
      #text(size: 11pt, fill: luma(70))[Handbook of Life Course Health Development]
      #v(2.3em)
      #text(size: 11pt)[Neal Halfon　·　Christopher B. Forrest　·　Richard M. Lerner　·　Elaine M. Faustman　编]
      #v(0.6em)
      #text(size: 11pt)[坟头草　译]
    ]
    #v(1.8cm)
    #pad(left: 1.1cm, right: 1.1cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.4pt, fill: luma(65))[
        本书据 Neal Halfon、Christopher B. Forrest、Richard M. Lerner 与 Elaine M. Faustman 主编的 *Handbook of Life Course Health Development*（Springer，2018，XXIV＋664 页）译出。
        原书以知识共享署名 4.0 国际许可协议（CC BY 4.0）发布，见 #link("https://doi.org/10.1007/978-3-319-47143-3")[https://doi.org/10.1007/978-3-319-47143-3]。
        译文仅供学习交流，保留原著署名与许可条款。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(105))[坟头草译　·　Typst 排版]]
  ]
}

#let copyright-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    #set text(size: 9.3pt, fill: luma(55))
    #v(9.5cm)
    #block(width: 86%)[
      #text(weight: "bold", size: 9.8pt)[图书信息]
      #v(0.4em)
      书名：生命历程健康发育手册
      #linebreak()
      原书名：Handbook of Life Course Health Development
      #linebreak()
      主编：Neal Halfon、Christopher B. Forrest、Richard M. Lerner、Elaine M. Faustman
      #linebreak()
      出版：Springer International Publishing，2018
      #linebreak()
      DOI：10.1007/978-3-319-47143-3
      #linebreak()
      许可：Creative Commons Attribution 4.0 International License（CC BY 4.0）
      #linebreak()
      译者：坟头草
      #linebreak()
      排版：Typst 0.15
      #v(0.6em)
      原著封面与插图版权归原作者及出版者所有；本书中文译文依 CC BY 4.0 协议发布，允许自由复制、传播与改编，但须保留原作者署名与许可声明。
    ]
  ]
}
