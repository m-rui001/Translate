// ============================================================
//  《传热学教程》（A Heat Transfer Textbook, Sixth Edition）中文译本版式
//  John H. Lienhard V, John H. Lienhard IV, Phlogiston Press, 2024 (v6.00)
// ============================================================
#import "figures.typ": figmap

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
  #set text(size: 0.72em)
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
  let entry = figmap.at(id)
  let w = if width != none { width } else { entry.w }
  figblock(id, caption, fitimg(entry.file, width: w))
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

#let quote_block(body) = block(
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
#let refs_head() = heading(level: 2, outlined: true, bookmarked: true)[参考文献]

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
#let part_page(num, title, sub) = page(margin: 3.0cm)[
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

// ---------- 编程示例框 ----------
#let codebox(title, body) = block(
  width: 100%,
  breakable: true,
  fill: rgb("#eef3f8"),
  stroke: (left: 2.4pt + accent),
  inset: (left: 9pt, right: 8pt, top: 5pt, bottom: 5pt),
  radius: 1pt,
  above: 0.85em,
  below: 0.85em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(font: sans, weight: "bold", size: 9.6pt, fill: accent)[#title]
  #v(0.25em)
  #set text(size: 8.8pt)
  #body
]

// ---------- 全书版式 ----------

#let book(body) = {
  set document(
    title: "土木工程水力学：含实验与开源代码的教程",
    author: "Christoph Rapp",
    description: "《土木工程水力学：含实验与开源代码的教程》（Hydraulics in Civil Engineering: A Course with Experiments and Open-Source-Codes）中文全译本，涵盖水力学基础、静水力学、管流、明渠流、地下水、习题解答与工程实例。",
    keywords: ("水力学", "流体力学", "静水力学", "管流", "明渠流", "地下水", "水头损失", "堰流"),
  )
  set page(
    paper: "a4",
    margin: (x: 1.8cm, top: 2.3cm, bottom: 2.15cm),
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
#let cover_page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: sans)
  #v(1.5cm)
  #align(center)[
    #text(size: 10.5pt, fill: accent2, weight: "bold", tracking: 1pt)[HYDRAULICS IN CIVIL ENGINEERING · 土木工程水力学]
    #v(0.75cm)
    #text(size: 31pt, weight: "bold", fill: accent)[土木工程水力学]
    #v(0.22cm)
    #text(size: 17pt, weight: "bold", fill: accent)[含实验与开源代码的教程]
    #v(0.7cm)
    #text(size: 13.5pt, fill: luma(55))[Hydraulics in Civil Engineering]
    #v(0.18cm)
    #text(size: 11.5pt, fill: luma(70))[A Course with Experiments and Open-Source-Codes]
  ]
  #v(0.9cm)
  #align(center)[
    #line(length: 60%, stroke: 1.1pt + accent)
    #v(0.5cm)
    #text(size: 14pt)[Christoph Rapp　著]
    #v(0.32cm)
    #text(size: 12pt, fill: luma(65))[Springer · Cham · 2024]
    #v(0.65cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(85))
    #set par(leading: 0.72em)
    © 2024 The Author(s)。开放获取出版，CC BY 4.0 许可。\
    原著由 Springer Nature Switzerland AG 出版，ISBN 978-3-031-54859-8。\
    中文译本：坟头草译。\
    #link("https://doi.org/10.1007/978-3-031-54860-4")[doi.org/10.1007/978-3-031-54860-4]
  ]
]

#let title_page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.4cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[土木工程水力学：含实验与开源代码的教程]
    #v(0.35em)
    #text(size: 12.5pt, fill: luma(70))[Hydraulics in Civil Engineering: A Course with Experiments and Open-Source-Codes]
  ]
  #v(0.8em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.8em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[著　者]：Christoph Rapp（克里斯托夫·拉普，慕尼黑工业大学土木工程系）\
    #strong[译　者]：坟头草\
    #strong[原出版]：Springer Nature Switzerland AG，Cham，2024 年（德文原版 Springer Vieweg, 2021）\
    #strong[版　权]：© 2024 The Author(s)，开放获取出版，CC BY 4.0\
    #strong[I S B N]：978-3-031-54859-8（纸本）／978-3-031-54860-4（电子版）\
    #strong[D O I]：#link("https://doi.org/10.1007/978-3-031-54860-4")[10.1007/978-3-031-54860-4]
  ]
  #v(0.9em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.8em)
  #set text(size: 9.8pt)
  #set par(leading: 0.85em)
  本书是根据作者在慕尼黑工业大学多年教学与实践经验写成的土木工程水力学教材。全书分四部分：第一部分讲述水力学所需的数学与物理基础、势流理论、基本方程与湍流模型；第二部分系统讲解应用水力学，包括静水力学、伯努利方程与能量图、孔口出流、动量方程、恒定与非恒定管流、恒定与非恒定明渠流以及地下水流动导论；第三部分为带详解的习题与解答；第四部分给出四个工程实例。附录补充了势流偶极子、切应力平衡、摩阻系数推导、矩阵行列式、临界流动条件、波浪理论及工程实例的计算细节。全书配有大量根据原书公式与参数编写的 Octave/MATLAB 开源代码、实验与图表。
  #v(0.8em)
  #text(size: 9pt, fill: luma(90))[中图分类号：TV13　｜　学科：水利工程 · 土木工程 · 流体力学]
  #v(1fr)
]

#let copyright_page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em, spacing: 0.6em)
  #set text(size: 9.4pt, fill: luma(40))
  #v(0.3cm)
  #text(size: 11pt, weight: "bold", fill: accent)[版权说明]
  #v(0.4em)
  #line(length: 100%, stroke: 0.5pt + luma(170))
  #v(0.6em)
  原书名：Hydraulics in Civil Engineering: A Course with Experiments and Open-Source-Codes\
  著者：Christoph Rapp\
  出版：Springer Nature Switzerland AG, Cham, Switzerland, 2024\
  ISBN：978-3-031-54859-8（纸本）／978-3-031-54860-4（电子版）\
  DOI：10.1007/978-3-031-54860-4\
  版权：© 2024 The Author(s)。本书为开放获取出版物，依据 Creative Commons Attribution 4.0 International License（CC BY 4.0）授权。\
  德文原版：Hydraulik für Ingenieure und Naturwissenschaftler，© Springer Fachmedien Wiesbaden 2021，Springer Vieweg 出版。\
  中文书名：土木工程水力学：含实验与开源代码的教程\
  译者：坟头草\
  出版者：坟头草译\
  中文版：依据 Springer 2024 年英文开放获取版全文翻译，含前言、全部 21 章、四个工程实例、附录 A 及参考文献。\
  开源代码：本书配套代码见 #link("https://github.com/christophrapp/hydraulics")[github.com/christophrapp/hydraulics]。
  #v(1.2em)
  #text(size: 9pt, fill: luma(90))[本书译文仅供学习与研究使用；原著版权归原作者所有，按 CC BY 4.0 许可发布。]
]

#let toc_page() = page(margin: (x: 2.2cm, top: 2.2cm, bottom: 2.1cm))[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #text(font: sans, size: 20pt, weight: "bold", fill: accent)[目　录]
  ]
  #v(0.55em)
  #outline(title: none, depth: 2, indent: auto)
]
