// ============================================================
//  《数据科学基础》中文译本 · 统一版式模板
//  Foundations of Data Science
//  Avrim Blum, John Hopcroft, Ravindran Kannan · CUP 2020
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#1f3a56")
#let c-main-d = rgb("#12263a")
#let c-accent = rgb("#2c7f78")
#let c-accent-l = rgb("#eaf4f2")
#let c-soft = rgb("#eef2f6")
#let c-soft2 = rgb("#f7f9fb")
#let c-line = rgb("#b9c6d3")
#let c-ink = luma(22)
#let c-muted = luma(105)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.05cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.78em,
          first-line-indent: (amount: 2em, all: true))
  set heading(outlined: true, bookmarked: true, numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)

  // 一级标题：章（单行，outlined + bookmarked）
  show heading.where(level: 1): it => block(
    above: 1.35cm, below: 1.0em, width: 100%, sticky: true
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #line(length: 100%, stroke: 1.8pt + c-main)
    #v(0.42em)
    #text(size: 19.5pt, fill: c-main-d, it.body)
    #v(0.34em)
    #line(length: 26%, stroke: 1.0pt + c-accent)
  ]
  // 二级标题：节（单行）
  show heading.where(level: 2): it => block(
    above: 1.15em, below: 0.46em, width: 100%, sticky: true
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 13.6pt, fill: c-main-d, it.body)
    #v(0.16em)
    #line(length: 100%, stroke: 0.5pt + c-line)
  ]
  // 三级标题：小节（单行）
  show heading.where(level: 3): it => block(
    above: 0.9em, below: 0.34em, width: 100%, sticky: true
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 11.6pt, fill: c-main, it.body)
  ]

  show strong: set text(fill: c-main-d)
  show link: set text(fill: c-main)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show table: set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
  // 脚注小字、紧凑行距
  show footnote.entry: it => block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.42em)
    #set text(size: 8.5pt, fill: luma(50))
    #it
  ]
  body
}

// ---------------- 标题与目录 ----------------
#let toc-page() = {
  page(numbering: "i")[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #text(size: 21pt, weight: "bold", fill: c-main-d,
            font: ("Noto Sans SC", "Times New Roman"))[目　录]
    ]
    #v(0.85em)
    #show outline.entry: set text(size: 9.8pt)
    #show outline.entry.where(level: 1): set text(size: 10.4pt, weight: "bold")
    #outline(title: none, depth: 3, indent: auto)
  ]
}

// ---------------- 插图 / 表格 ----------------
#let figimg(num, cap, src, width: 82%, above: 0.8em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #figure(
    align(center, box(width: width, image(src, width: 100%))),
    caption: [#text(weight: "bold", fill: c-main-d)[图 #num]　#cap],
    supplement: none, numbering: none, gap: 0.32em
  )
]

#let figcetz(num, cap, body, width: 82%, above: 0.8em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #figure(
    align(center, box(width: width, align(center, body))),
    caption: [#text(weight: "bold", fill: c-main-d)[图 #num]　#cap],
    supplement: none, numbering: none, gap: 0.32em
  )
]

#let figbox(num, cap, body, width: 100%, above: 0.8em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #figure(
    align(center, box(width: width, body)),
    caption: [#text(weight: "bold", fill: c-main-d)[图 #num]　#cap],
    supplement: none, numbering: none, gap: 0.32em
  )
]

#let tab(num, cap, body, note: none, size: 8.8pt, breakable: false) = block(
  width: 100%, breakable: breakable, above: 0.9em, below: 0.9em
)[
  #figure(
    {
      align(center)[
        #set text(size: size)
        #body
      ]
      if note != none {
        v(0.25em)
        block(width: 92%)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
          #text(size: 8.0pt, fill: luma(70), note)
        ]
      }
    },
    caption: [#text(weight: "bold", fill: c-main-d)[表 #num]　#cap],
    supplement: none, numbering: none, kind: table, gap: 0.4em
  )
]

// 三线表辅助线
#let tline = table.hline(stroke: 0.75pt + c-main-d)
#let tmid = table.hline(stroke: 0.42pt + luma(140))
#let tbot = table.hline(stroke: 0.75pt + c-main-d)

// ---------------- 公式块 ----------------
#let eq(n, body, above: 0.48em, below: 0.48em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.5em,
    align: (center + horizon, right + horizon),
    body,
    text(size: 9.4pt)[(#n)]
  )
]

#let eqn(body, above: 0.42em, below: 0.42em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// 多行对齐公式（左侧对齐/居中的行组）
#let eqrows(rows, n: none, above: 0.48em, below: 0.48em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #let rows = if type(rows) == array { rows } else { (rows,) }
  #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
  #if n != none {
    grid(columns: (1fr, auto), column-gutter: 0.5em,
      align: (center + horizon, right + horizon),
      stack(dir: ttb, spacing: 0.28em, ..rows),
      text(size: 9.4pt)[(#n)])
  } else {
    align(center, stack(dir: ttb, spacing: 0.28em, ..rows))
  }
]

// ---------------- 列表（grid 悬挂） ----------------
#let glist(items, marker: "•", gap: 0.34em) = block(
  width: 100%, above: 0.4em, below: 0.45em
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #grid(
    columns: (1.15em, 1fr), column-gutter: 0.42em, row-gutter: gap,
    align: (left + top, left + top),
    ..items.map(it => (text(fill: c-accent)[#marker], it)).flatten()
  )
]

#let glistx(items, start: 1, gap: 0.34em) = block(
  width: 100%, above: 0.4em, below: 0.45em
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #grid(
    columns: (1.55em, 1fr), column-gutter: 0.38em, row-gutter: gap,
    align: (right + top, left + top),
    ..range(items.len()).map(i => (
      text(fill: c-main-d, weight: "bold")[#(i + start).], items.at(i)
    )).flatten()
  )
]

#let glistm(pairs, gap: 0.34em) = block(
  width: 100%, above: 0.4em, below: 0.45em
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #grid(
    columns: (2.2em, 1fr), column-gutter: 0.38em, row-gutter: gap,
    align: (right + top, left + top),
    ..pairs.map(((m, it)) => (text(fill: c-main-d)[#m], it)).flatten()
  )
]

// ---------------- 参考文献 ----------------
#let reflist(items, size: 9.0pt) = block(width: 100%, above: 0.25em, below: 0.4em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #grid(
    columns: (3.7em, 1fr), column-gutter: 0.42em,
    align: (left + top, left + top),
    row-gutter: 0.32em,
    ..items.map(((label, entry)) => (
      text(size: 8.7pt, fill: c-main, font: ("Times New Roman", "Noto Serif SC"))[#label],
      text(size: size, font: ("Times New Roman", "Noto Serif SC"))[#entry]
    )).flatten()
  )
]

// 提示/说明框
#let notebox(body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: 0.55pt + c-line, fill: c-soft2,
  inset: (x: 10pt, y: 7pt), radius: 2pt
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.5pt)
  #body
]

// ---------------- 封面 / 版权页 ----------------
#let cover-page() = page(margin: 0cm, numbering: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#eef3f6"), stroke: none))
  #place(top + left, rect(width: 100%, height: 12.6cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.36cm, fill: c-accent, stroke: none))
  // 装饰：高维空间点云与投影示意（CeTZ，中文注释）
  #place(top + left, dx: 10.1cm, dy: 1.1cm, canvas({
    import draw: *
    // 坐标轴与投影平面
    line((0, 0), (6.2, 0), stroke: (paint: rgb("#6fa8a2"), thickness: 0.8pt))
    line((0, 0), (0, 4.4), stroke: (paint: rgb("#6fa8a2"), thickness: 0.8pt))
    line((0, 0), (3.5, 2.6), stroke: (paint: rgb("#4f8b92"), thickness: 0.5pt, dash: "dashed"))
    // 散点（高维数据的二维投影）
    let pts = ((0.8, 0.7), (1.5, 2.9), (2.2, 1.3), (2.9, 3.3), (3.6, 0.9),
               (4.2, 2.2), (4.9, 1.0), (5.3, 2.8), (1.9, 0.3), (5.7, 0.6),
               (0.4, 2.1), (2.6, 2.0), (3.3, 3.9), (4.5, 3.5))
    for (i, p) in pts.enumerate() {
      circle(p, radius: if i in (1, 3, 8, 13) {0.11} else {0.065},
        fill: if i in (1, 3, 8, 13) {rgb("#efb46d")} else {rgb("#cfe5e4")}, stroke: none)
    }
    // 拟合直线
    line((0.25, 0.65), (5.85, 3.35), stroke: (paint: rgb("#8fd0c6"), thickness: 1.1pt))
  }))
  #place(top + left, dx: 1.85cm, dy: 1.25cm, box(width: 14.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.6pt, fill: rgb("#cfe0e8"), font: "Times New Roman", tracking: 1.4pt)[
      FOUNDATIONS OF DATA SCIENCE
    ]
  ])
  #place(top + left, dx: 1.85cm, dy: 2.85cm, box(width: 14.8cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 40pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[数据科学基础]
    #v(0.75em)
    #text(size: 14.2pt, fill: rgb("#cfe6e3"), font: ("Noto Serif SC", "Times New Roman"))[高维空间、随机图与大规模数据算法]
    #v(0.8em)
    #line(length: 24%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.85cm, dy: 13.4cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 12.4pt, weight: "bold", fill: c-main-d)[
      Avrim Blum　·　John Hopcroft　·　Ravindran Kannan　著
    ]
    #v(0.65em)
    #text(size: 13.2pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.85cm, dy: -1.55cm, box(width: 16.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.3pt, fill: luma(80))[
      原著由剑桥大学出版社（Cambridge University Press）于 2020 年出版\
      Foundations of Data Science, Cambridge University Press, 2020\
      中文译本供学习研究使用，署名原作者与译者
    ]
  ])
]

#let imprint-page() = page(numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.15cm)
  #align(center)[
    #text(size: 25pt, weight: "bold", fill: c-main-d)[数据科学基础]
    #v(0.35em)
    #text(size: 12pt, fill: c-muted, font: "Times New Roman", style: "italic")[
      Foundations of Data Science
    ]
  ]
  #v(1.0em)
  #align(center)[
    #text(size: 11.2pt)[Avrim Blum　John Hopcroft　Ravindran Kannan　著]
    #v(0.32em)
    #text(size: 11.2pt)[坟头草　译]
  ]
  #v(1.25cm)
  #block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
    #set text(size: 9.3pt, fill: luma(50))
      本书系统讲述数据科学中的数学基础与核心算法。全书从高维空间的几何与测度现象出发，依次讨论最佳拟合子空间与奇异值分解、随机游走与马尔可夫链、机器学习、数据流与抽样算法、聚类、随机图与相变、主题模型与非负矩阵分解、图模型与信念传播、排序与社会选择、压缩感知、线性与半正定规划，并介绍小波理论及附录中的概率与矩阵工具。书中每章附有丰富的习题与文献注记。
  ]
  #v(0.85cm)
  #block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #set text(size: 8.6pt, fill: luma(72))
      原著信息：Avrim Blum, John Hopcroft, and Ravindran Kannan, *Foundations of Data Science*, Cambridge University Press, 2020, 432 pp.\
      本书原文为出版前预印本（2020 年 2 月 27 日），由作者免费提供供个人阅读与下载。原书版权归 Avrim Blum、John Hopcroft、Ravindran Kannan 及剑桥大学出版社所有。\
      中文翻译：坟头草。译文仅供学习与研究使用；原文所有权利归原作者与出版者所有。
  ]
]

// 章前小标题（前置部分用）
#let fmhead(title) = block(above: 1.15cm, below: 0.9em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(size: 19pt, weight: "bold", fill: c-main-d,
          font: ("Noto Sans SC", "Times New Roman"))[#title]
  ]
  #v(0.85em)
]

#let fm-sub(title) = block(above: 1.0em, below: 0.45em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 12.2pt, weight: "bold", fill: c-main,
        font: ("Noto Sans SC", "Times New Roman"))[#title]
  #v(0.3em)
]
