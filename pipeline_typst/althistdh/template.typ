// ============================================================
//  《数字人文的另类历史书写》中文译本
//  Alternative Historiographies of the Digital Humanities
//  ed. Dorothy Kim & Adeline Koh
//  punctum books, 2021 (CC BY-NC-SA 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#7a3b24")      // 陶土红
#let c-main-d = rgb("#23201d")    // 墨黑
#let c-ink = rgb("#1c1a18")
#let c-accent = rgb("#b06a3b")    // 赭石
#let c-soft = rgb("#f3ece4")
#let c-line = rgb("#cbbfb2")
#let c-sand = rgb("#f7f3ec")

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "数字人文的另类历史书写",
    author: ("多萝西·金", "阿德琳·科"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.1cm, right: 2.2cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[数字人文的另类历史书写　·　多萝西·金、阿德琳·科 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：编 / 部标题页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 5.2cm, below: 1.2cm, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
      #align(center)[
        #line(length: 18%, stroke: 1.4pt + c-accent)
        #v(0.7em)
        #text(size: 26pt, fill: c-main-d, it.body)
        #v(0.7em)
        #line(length: 18%, stroke: 1.4pt + c-accent)
      ]
    ]
  }
  // 二级标题：章 / 导论 / 参考文献 / 索引
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(above: 1.5cm, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.66em, linebreaks: "optimized")
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.55em)
      #text(size: 16.5pt, fill: c-main-d, it.body)
      #v(0.5em)
      #line(length: 25%, stroke: 1.3pt + c-accent)
    ]
  }
  // 三级标题：节
  show heading.where(level: 3): it => block(above: 1.3em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 13pt, fill: c-main-d, it.body)
    #v(0.2em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 1.05em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.4pt, fill: c-main, it.body)
  ]

  // 目录条目样式
  show outline.entry.where(level: 1): it => {
    v(0.6em, weak: true)
    text(size: 10.8pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.4em, text(size: 9.8pt, it))
  }

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.2pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.64em, spacing: 0.3em)
  body
}

// ---------------- 标题与章首辅助 ----------------
#let part(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let ch(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let sec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 4, numbering: none, outlined: true, bookmarked: true, title)
#let introhead(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)

// 章首原书英文标题（不进目录）
#let origtitle(body) = block(above: 0.1em, below: 0.3em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
  #text(size: 9.6pt, fill: luma(95), style: "italic", font: "Times New Roman", body)
]

#let byline(body) = align(center, block(above: 0.15em, below: 0.85em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.64em)
  #text(size: 11pt, fill: luma(55), body)
])

// 引文块（正文中的块引用）
#let bq(body) = block(
  width: 100%, above: 0.55em, below: 0.72em,
  inset: (left: 1.0em, right: 0.5em),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.45em)
  #set text(size: 9.5pt, fill: luma(35))
  #body
]

// 章首题引（epigraph）
#let epigraph(body) = block(
  width: 100%, above: 0.4em, below: 0.9em,
  inset: (left: 1.0em, right: 0.5em),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.45em)
  #set text(size: 9.4pt, fill: luma(60), style: "italic")
  #body
]

// 代码块（用于以 BASIC 写成的章节等）
#let codeblock(body) = block(
  width: 100%, above: 0.6em, below: 0.8em,
  inset: (left: 0.8em, right: 0.5em, y: 0.4em),
  stroke: (left: 1.6pt + c-accent),
  fill: c-soft,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em, spacing: 0.3em)
  #set text(size: 8.6pt, font: ("Courier New", "Noto Sans SC"))
  #body
]

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set align(left)
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.0pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]
#let figimg(num, cap, src, width: 88%, above: 0.85em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.34em)
  #figcap(num, cap)
]
#let figcetz(num, cap, body, width: 88%, above: 0.85em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.34em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let th(body, size: 8.4pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.4pt) = text(size: size, body)
#let tableblock(num, cap, body, breakable: false, above: 0.85em) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #block(width: 92%, align(left, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    text(size: 9.0pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
  }))
  #v(0.28em)
  #align(center, body)
]

// ---------------- 列表（grid 两列） ----------------
#let glist(..items, marker: "•") = block(width: 100%, above: 0.45em, below: 0.65em, grid(
  columns: (1.1em, 1fr), column-gutter: 0.4em, row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))

// ---------------- 参考文献列表 ----------------
#let refhead() = heading(level: 3, numbering: none, outlined: true, bookmarked: true, [参考文献])
#let refs-body(body) = block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: false, leading: 0.72em, spacing: 0.42em)
  #set text(size: 9.0pt)
  #body
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none, footer: none)[
  #place(top + left, image("figures/cover_quipu.png", width: 100%))
  #place(top + left, dy: 0cm, rect(width: 100%, height: 46%, fill: none, stroke: none))
  #place(bottom + left, rect(width: 100%, height: 54%, fill: rgb("#24211e"), stroke: none))
  #place(top + left, dx: 0cm, dy: 42.5%, rect(width: 100%, height: 0.28cm, fill: c-accent, stroke: none))
  #place(top + left, dx: 1.9cm, dy: 47.5%, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 34pt, weight: "bold", fill: white, font: ("Noto Sans SC", "Times New Roman"))[数字人文的另类历史书写]
  ])
  #place(top + left, dx: 1.9cm, dy: 58.5%, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11pt, fill: rgb("#d9c7b4"), font: ("Times New Roman", "Noto Serif SC"), style: "italic")[
      Alternative Historiographies of the Digital Humanities
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 65.5%, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #line(length: 22%, stroke: 1.2pt + rgb("#d08a55"))
    #v(0.8em)
    #text(size: 13pt, fill: white)[多萝西·金　阿德琳·科　编]
    #v(0.3em)
    #text(size: 9.2pt, fill: rgb("#c9b8a6"), font: "Times New Roman")[Edited by Dorothy Kim & Adeline Koh]
    #v(0.9em)
    #text(size: 12pt, fill: rgb("#e6b27a"), weight: "bold")[坟头草　译]
  ])
  #place(bottom + center, dy: -1.25cm, box[
    #text(size: 8.4pt, fill: rgb("#a8998a"), font: "Times New Roman")[punctum books　·　2021　·　中文全译本]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.2cm)
  #align(center)[
    #text(size: 28pt, weight: "bold", fill: c-main-d)[数字人文的另类历史书写]
    #v(0.7em)
    #text(size: 11pt, fill: luma(80), font: "Times New Roman", style: "italic")[
      Alternative Historiographies of the Digital Humanities
    ]
    #v(1.8em)
    #line(length: 22%, stroke: 1pt + c-accent)
    #v(1.2em)
    #text(size: 12pt)[多萝西·金（Dorothy Kim）　阿德琳·科（Adeline Koh）　编]
    #v(0.55em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #text(size: 9.6pt, fill: luma(70))[punctum books　·　Earth, Milky Way　·　2021]
    #v(0.3em)
    #text(size: 8.8pt, fill: luma(90))[中文全译本　CC BY-NC-SA 4.0]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.65em)
  #set text(size: 9pt, fill: luma(45))
  #v(4.5cm)
  #block(width: 82%)[
    *数字人文的另类历史书写*（*Alternative Historiographies of the Digital Humanities*）\
    版权所有 © 2021 编者与各位作者。\
    本书采用知识共享署名—非商业性使用—相同方式共享 4.0 国际许可协议（CC BY-NC-SA 4.0）。\
    原书由 punctum books 于 2021 年出版，Earth, Milky Way。https://punctumbooks.com \
    原书 ISBN-13：978-1-953035-57-8（印刷版）；978-1-953035-58-5（ePDF）\
    原书 DOI：10.53288/0274.1.00 \
    原书 LCCN：2021937406 \
    原书装帧设计：Vincent W.J. van Gerven Oei \
    原书封面图：印加结绳（Quipu），1400—1532 年，棉线，52 × 88 厘米。布鲁克林博物馆藏，Mrs. Eugene Schaefer 捐赠，36.413。CC-BY。\
    中文翻译：坟头草。译文以原书 CC BY-NC-SA 4.0 许可发布。
  ]
  #v(1fr)
]

#let toc-page() = page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(0.5cm)
  #align(center)[
    #text(size: 19pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[目　录]
    #v(0.4em)
    #line(length: 16%, stroke: 1pt + c-accent)
  ]
  #v(0.9em)
  #outline(title: none, depth: 2, indent: 0pt)
]

// 作者简介条目
#let contrib(body) = block(width: 100%, above: 0.4em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.62em)
  #body
]
