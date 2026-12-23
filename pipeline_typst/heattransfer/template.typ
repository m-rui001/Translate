// ============================================================
//  《传热学教程》（A Heat Transfer Textbook, Sixth Edition）中文译本版式
//  John H. Lienhard V, John H. Lienhard IV, Phlogiston Press, 2024 (v6.00)
// ============================================================
#import "figures.typ": figmap, figw

#let accent = rgb("#1e4d7b")
#let accent2 = rgb("#8a3b2a")
#let ink-soft = luma(80)
#let box-bg = luma(247)
#let sans = ("Noto Sans SC", "Times New Roman")

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let h4(t) = heading(level: 4, outlined: false, bookmarked: false, t)

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.75em,
  below: 0.75em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 9pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#num)]),
  )
]

// 无编号行间公式
#let eqc(body) = block(
  width: 100%,
  breakable: false,
  above: 0.7em,
  below: 0.7em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------- 图块（图注 88% 宽、两端对齐、0.72em 行距） ----------
#let figblock(num, caption, body) = block(
  width: 100%,
  breakable: false,
  above: 0.95em,
  below: 0.95em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, body)
  #v(0.3em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.3pt, fill: luma(45))
    #text(weight: "bold")[图 #num]　#caption
  ]
]

#let fitimg(src, width: 80%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

#let fig(id, caption, width: none) = {
  let path = "/" + figmap.at(id)
  let w = if width != none { width } else { figw.at(id) }
  figblock(id, caption, fitimg(path, width: w))
}
#let figraw(num, caption, body) = figblock(num, caption, body)

// ---------- 表块（表注在上，中文表题） ----------
#let tab(num, caption, body, breakable: true) = block(
  width: 100%,
  breakable: breakable,
  above: 0.9em,
  below: 0.9em,
)[
  #align(center)[
    #block(width: 89%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[表 #num]　#caption
    ]
  ]
  #v(0.32em)
  #set text(size: 9.0pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #body
]

// ---------- 例题 / 解答 ----------
#let example(num, title, body) = block(
  width: 100%,
  breakable: true,
  above: 0.95em,
  below: 0.85em,
)[
  #block(width: 100%, fill: rgb("#eef3f8"), stroke: (left: 2.4pt + accent),
    inset: (left: 10pt, right: 9pt, top: 5pt, bottom: 5pt), radius: 1pt)[
    #set par(first-line-indent: 0pt, leading: 0.72em)
    #text(font: sans, weight: "bold", size: 10pt, fill: accent)[例 #num]#h(0.6em)
    #text(font: sans, weight: "bold", size: 10pt)[#title]
  ]
  #v(0.3em)
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.55em)
    #body
  ]
]

#let sol(body) = block(
  width: 100%,
  breakable: true,
  above: 0.45em,
  below: 0.55em,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.55em)
  #text(font: sans, weight: "bold", size: 9.8pt)[解]#h(0.6em)#body
]

// ---------- 习题 ----------
#let prob(n, body) = block(
  width: 100%,
  breakable: true,
  above: 0.34em,
  below: 0.42em,
  grid(
    columns: (2.5em, 1fr),
    column-gutter: 0.25em,
    align: (left + top, left + top),
    text(size: 9.8pt, weight: "bold")[#n],
    {
      set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.35em)
      set text(size: 9.8pt)
      body
    },
  ),
)

// ---------- 列表 ----------
#let blist(items, marker: "•") = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.map(it => ([#marker], it)).flatten()
)

#let nlist(items, numbering: none) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => ([#if numbering == none [#(i + 1).] else [#numbering.replace("{}", str(i + 1))]], it)).flatten()
)

#let dlist(markers, items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.55em,
  row-gutter: 0.3em,
  align: (left + top, left + top),
  ..markers.zip(items).map(((m, it)) => ([#m], it)).flatten()
)

// ---------- 引用/要点框 ----------
#let keybox(body) = block(
  width: 100%,
  fill: rgb("#f7f5ef"),
  stroke: (left: 2.2pt + rgb("#8a6d2a")),
  inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
  radius: 1pt,
  breakable: true,
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.55em)
  #body
]

#let quote-block(body) = block(
  width: 100%,
  fill: luma(246),
  stroke: (left: 2pt + accent),
  inset: (left: 10pt, right: 10pt, top: 6pt, bottom: 6pt),
  radius: 1pt,
  breakable: true,
  above: 0.85em,
  below: 0.85em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.5em)
  #set text(size: 9.8pt, fill: luma(40))
  #body
]

// ---------- 参考文献 ----------
#let refs-head() = heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#let refs(items) = {
  set par(first-line-indent: 0pt)
  for i in range(0, items.len(), step: 2) {
    let n = items.at(i)
    let body = items.at(i + 1)
    grid(
      columns: (2.2em, 1fr),
      column-gutter: 0.1em,
      align: (left + top, left + top),
      text(size: 9.2pt)[[#n]],
      block(width: 100%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.28em)
        #set text(size: 9.2pt)
        #body
      ],
    )
    v(0.22em)
  }
}

// ---------- 章 / 部分扉页 ----------
#let ch(title) = heading(level: 1, outlined: true, bookmarked: true, title)
#let part-page(num, title, sub) = page(margin: 3.0cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(5.0cm)
  #align(center)[
    #text(font: sans, size: 12pt, fill: accent2, weight: "bold", tracking: 1.5pt)[第 #num 部分]
    #v(0.9cm)
    #text(font: sans, size: 24pt, weight: "bold", fill: accent)[#title]
    #v(0.7cm)
    #line(length: 45%, stroke: 1.0pt + accent)
    #v(0.6cm)
    #text(size: 11pt, fill: luma(80))[#sub]
  ]
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(
    title: "传热学教程（第6版）",
    author: "John H. Lienhard V, John H. Lienhard IV",
    description: "《传热学教程》（A Heat Transfer Textbook）第六版中文全译本，涵盖导热、对流、沸腾与凝结、辐射、传质及附录物性数据。",
    keywords: ("传热学", "热传导", "对流换热", "辐射换热", "传质", "沸腾", "凝结", "换热器"),
  )
  set page(
    paper: "a4",
    margin: (x: 2.2cm, top: 2.3cm, bottom: 2.15cm),
    numbering: "1",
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
  show heading: set text(font: sans, weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.65em, spacing: 0.55em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.0em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18pt, fill: accent, it)
      #v(0.26em)
      #line(length: 100%, stroke: 1.0pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.32em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: luma(40), it)
  ]
  show figure: set block(breakable: false)
  show figure.caption: it => block(width: 88%, align(left)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
    #set text(size: 9.2pt)
    #it.body
  ])
  show table: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  body
}

// ---------- 封面 / 扉页 / 版权 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: sans)
  #v(1.5cm)
  #align(center)[
    #text(size: 10.5pt, fill: accent2, weight: "bold", tracking: 1pt)[HEAT AND MASS TRANSFER · 传热与传质]
    #v(0.75cm)
    #text(size: 33pt, weight: "bold", fill: accent)[传热学教程]
    #v(0.22cm)
    #text(size: 18pt, weight: "bold", fill: accent)[第 6 版]
    #v(0.7cm)
    #text(size: 14pt, fill: luma(55))[A Heat Transfer Textbook]
    #v(0.18cm)
    #text(size: 12.5pt, fill: luma(70))[Sixth Edition]
  ]
  #v(0.9cm)
  #align(center)[
    #line(length: 60%, stroke: 1.1pt + accent)
    #v(0.5cm)
    #text(size: 14pt)[John H. Lienhard V　John H. Lienhard IV　著]
    #v(0.32cm)
    #text(size: 12pt, fill: luma(65))[Phlogiston Press · Cambridge, Massachusetts · 2024]
    #v(0.65cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(85))
    #set par(leading: 0.72em)
    © 2024 John H. Lienhard V and John H. Lienhard IV。保留所有权利。\
    原著第 6 版，版本号 6.00，2024 年 4 月 19 日，Phlogiston Press 出版。\
    中文译本：坟头草译。\
    #link("https://ahtt.mit.edu")[ahtt.mit.edu]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.4cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[传热学教程（第 6 版）]
    #v(0.35em)
    #text(size: 12.5pt, fill: luma(70))[A Heat Transfer Textbook, Sixth Edition]
  ]
  #v(0.8em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.8em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[著　者]：John H. Lienhard V（约翰·H. 林哈德五世，麻省理工学院机械工程系）、John H. Lienhard IV（约翰·H. 林哈德四世，休斯敦大学机械工程系）\
    #strong[译　者]：坟头草\
    #strong[原出版]：Phlogiston Press，Cambridge, Massachusetts，2024 年，第 6 版（版本 6.00，2024 年 4 月 19 日）\
    #strong[原著网址]：#link("https://ahtt.mit.edu")[https://ahtt.mit.edu]\
    #strong[版　权]：© 2024 John H. Lienhard V and John H. Lienhard IV
  ]
  #v(0.9em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.8em)
  #set text(size: 9.8pt)
  #set par(leading: 0.85em)
  本书是经典的工程传热学教材，自 1981 年初版以来已使用四十余年，长期作为美国多所高校高年级本科生与研究生的传热与传质课程教材。全书共 11 章，分为五大部分：第一部分给出热交换问题的总体框架，讲述传热的基本模式、导热方程、热阻与总传热系数以及换热器设计；第二部分分析热传导，包括导热方程的求解、量纲分析、翅片设计、非稳态与多维导热；第三部分讨论对流传热，涵盖层流与湍流边界层、管内与绕流强制对流、自然对流与膜状凝结、沸腾及其他相变传热；第四部分讲述热辐射；第五部分介绍传质。书末附有材料热物性数据、单位换算与符号表。全书配有大量例题与习题，中文译本完整保留了原著的公式体系、图表与习题。
  #v(0.8em)
  #text(size: 9pt, fill: luma(90))[中图分类号：TK124　｜　学科：动力工程及工程热物理 · 传热学]
  #v(1fr)
]

#let copyright-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em, spacing: 0.6em)
  #set text(size: 9.4pt, fill: luma(40))
  #v(0.3cm)
  #text(size: 11pt, weight: "bold", fill: accent)[版权说明]
  #v(0.4em)
  #line(length: 100%, stroke: 0.5pt + luma(170))
  #v(0.6em)
  原书名：A Heat Transfer Textbook, Sixth Edition\
  著者：John H. Lienhard V、John H. Lienhard IV\
  出版：Phlogiston Press, Cambridge, Massachusetts, U.S.A.\
  版本：Version 6.00, 19 April 2024\
  版权：© 2024 by John H. Lienhard V and John H. Lienhard IV。All rights reserved.\
  作者授权读者出于个人使用或非营利教学目的下载和打印本书。\
  原书网址：#link("https://ahtt.mit.edu")[http://ahtt.mit.edu]\
  中文书名：传热学教程（第 6 版）\
  译者：坟头草\
  出版者：坟头草译\
  中文版：依据原著第 6 版（2024 年 4 月 19 日版本 6.00）全文翻译，含前言、全部 11 章、附录 A–C 及引文索引与主题索引。
  #v(1.2em)
  #text(size: 9pt, fill: luma(90))[本书译文仅供学习与研究使用；原著版权归原作者所有。]
]

#let toc-page() = page(margin: (x: 2.2cm, top: 2.2cm, bottom: 2.1cm))[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #text(font: sans, size: 20pt, weight: "bold", fill: accent)[目　录]
  ]
  #v(0.55em)
  #outline(title: none, depth: 2, indent: auto)
]
