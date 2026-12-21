// ============================================================
//  《金属材料蠕变的基本建模与理论》中文译本版式
//  Rolf Sandström, Basic Modeling and Theory of Creep of Metallic Materials
//  Springer, 2024 (CC BY 4.0)
// ============================================================

#let accent = rgb("#1f4f63")
#let accent2 = rgb("#8a3b2c")
#let ink-soft = luma(82)
#let box-bg = luma(247)
#let pale = rgb("#eef4f6")

// ---------- 列表 ----------
#let blist(items) = block(width: 100%, above: 0.55em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.32em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.32em,
    align: (left + top, left + top),
    ..items.map(it => ([•], it)).flatten()
  )
]

#let nlist(items) = block(width: 100%, above: 0.55em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.32em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.32em,
    align: (left + top, left + top),
    ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten()
  )
]

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.72em,
  below: 0.72em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#num)]),
  )
]

// ---------- 图块（图注 88% 宽、两端对齐、0.72em 行距） ----------
#let figblock(num, caption, body, sub: none) = block(
  width: 100%,
  breakable: false,
  above: 0.95em,
  below: 0.95em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, body)
  #if sub != none {
    v(0.18em)
    align(center, text(size: 8.8pt, fill: luma(55), sub))
  }
  #v(0.32em)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[图 #num]　#caption
    ]
  ]
]

#let imgfig(num, caption, path, width: 82%, sub: none) = figblock(num, caption, image(path, width: width), sub: sub)

#let cetzfig(num, caption, body, sub: none) = figblock(num, caption, body, sub: sub)

// ---------- 表块（表注在上，中文表题） ----------
#let tableblock(num, caption, body, breakable: true) = block(
  width: 100%,
  breakable: breakable,
  above: 0.9em,
  below: 0.9em,
)[
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[表 #num]　#caption
    ]
  ]
  #v(0.32em)
  #set text(size: 8.9pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #body
]

#let datatable(headers, rows, widths: none, align: none) = {
  let w = if widths == none { range(headers.len()).map(_ => 1fr) } else { widths }
  table(
    columns: w,
    stroke: 0.45pt + luma(185),
    inset: (x: 4.5pt, y: 3.8pt),
    align: (x, y) => if align != none { align } else if y == 0 { center + horizon } else { left + top },
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..headers.map(h => text(weight: "bold", h)),
    ..rows.flatten(),
  )
}

#let celllist(items) = {
  set par(first-line-indent: 0pt, leading: 0.7em, spacing: 0.28em)
  for it in items {
    grid(columns: (auto, 1fr), column-gutter: 0.35em,
         align: (left + top, left + top), [•], it)
  }
}

// ---------- 摘要框 ----------
#let abstractbox(body) = block(
  width: 100%,
  fill: box-bg,
  stroke: (left: 2.2pt + accent),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt),
  radius: 1pt,
  breakable: true,
  above: 0.7em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.4pt, fill: luma(55))
  #body
]

// ---------- 参考文献 ----------
#let refentry(num, body) = block(above: 0.16em, below: 0.16em)[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    align: (right + top, left + top),
    text(size: 9.1pt, fill: ink-soft)[[#num]],
    par(first-line-indent: 0pt, justify: true, leading: 0.72em, text(size: 9.15pt, body)),
  )
]

#let refs-heading() = block(above: 1.1em, below: 0.45em)[
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 12pt, fill: accent2)[参考文献]
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "金属材料蠕变的基本建模与理论", author: "Rolf Sandström")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.0cm, bottom: 1.9cm),
    numbering: "1",
    number-align: center,
    footer: context [
      #set text(size: 9pt, fill: luma(120))
      #align(center)[#counter(page).display()]
    ],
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
  set heading(numbering: none, outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.15em, below: 1.1em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18.5pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.12em, below: 0.52em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.92em, below: 0.4em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it)
  ]
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show footnote.entry: set text(size: 8.8pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  body
}

// ---------- 封面 / 扉页 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: ("Noto Sans SC", "Times New Roman"))
  #v(2.0cm)
  #align(center)[
    #text(size: 10.8pt, fill: accent2, weight: "bold")[SPRINGER SERIES IN MATERIALS SCIENCE · 339]
    #v(0.85cm)
    #text(size: 30pt, weight: "bold", fill: accent)[金属材料蠕变的\ 基本建模与理论]
    #v(0.55cm)
    #text(size: 13.2pt, fill: luma(60))[Basic Modeling and Theory of Creep of Metallic Materials]
  ]
  #v(1.05cm)
  #align(center)[
    #line(length: 62%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 15pt)[Rolf Sandström　著]
    #v(0.35cm)
    #text(size: 12.2pt, fill: luma(60))[瑞典皇家理工学院（KTH）材料科学与工程系]
    #v(0.85cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    © 2024 The Editor(s) (if applicable) and The Author(s)，Springer Nature。\
    依 Creative Commons Attribution 4.0 International（CC BY 4.0）许可开放获取发表。\
    本中文译本为原著的衍生物，依同一许可发布。\
    #link("https://creativecommons.org/licenses/by/4.0/")[creativecommons.org/licenses/by/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.9cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[金属材料蠕变的基本建模与理论]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[Basic Modeling and Theory of Creep of Metallic Materials]
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[著者]：Rolf Sandström（瑞典皇家理工学院材料科学与工程系）\
    #strong[译者]：坟头草\
    #strong[原著出版]：Springer Nature，2024 年（Springer Series in Materials Science，第 339 卷）\
    #strong[ISBN]：978-3-031-49506-9（印刷版）；978-3-031-49507-6（电子版）\
    #strong[DOI]：#link("https://doi.org/10.1007/978-3-031-49507-6")[10.1007/978-3-031-49507-6]\
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  本书系统建立金属材料蠕变的基础物理模型：从位错密度演化方程出发，推导稳态蠕变、应力—应变曲线、初始蠕变、低应力指数蠕变、固溶强化、析出强化、胞状结构与亚晶、晶界滑动、空洞化、蠕变—疲劳交互、第三阶段蠕变、蠕变延性以及长期外推的定量关系，并以铜、铝、镍及多种铁素体/奥氏体耐热钢的实验数据加以检验。全书共 14 章，含 160 幅图与 12 张表，附神经网络导数附录与各章参考文献。本中文译本保留原书章节、公式、图、表与参考文献结构；关键示意图以 CeTZ 重绘并配中文标注，其余图版采用原图紧边界版本并配中文图注。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章节、图、表与公式编号均与原始英文版对应。
  ]
]
