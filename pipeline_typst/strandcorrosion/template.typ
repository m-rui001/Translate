// ============================================================
//  《预应力混凝土结构中的钢绞线腐蚀》中文译本版式
//  Lei Wang, Strand Corrosion in Prestressed Concrete Structures
//  Springer, 2023 (CC BY 4.0)
// ============================================================

#let accent = rgb("#1f4f63")
#let accent2 = rgb("#8a3b2c")
#let ink-soft = luma(82)

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.62em,
  below: 0.62em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#num)]),
  )
]

// 无编号行间公式
#let deq(body) = block(
  width: 100%,
  breakable: false,
  above: 0.62em,
  below: 0.62em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------- 图块（图注 88% 宽、两端对齐、0.72em 行距） ----------
#let figblock(num, caption, body, sub: none, width: 100%) = block(
  width: 100%,
  breakable: false,
  above: 0.92em,
  below: 0.92em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, body)
  #if sub != none {
    v(0.16em)
    align(center, text(size: 8.8pt, fill: luma(55), sub))
  }
  #v(0.28em)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[图 #num]　#caption
    ]
  ]
]

#let imgfig(num, caption, path, width: 78%, sub: none) = figblock(num, caption, image(path, width: width), sub: sub)

#let cetzfig(num, caption, body, sub: none, width: 100%) = figblock(num, caption, body, sub: sub)

// ---------- 表块（表注在上，中文表题） ----------
#let tableblock(num, caption, body, breakable: true, note: none) = block(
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
  #v(0.28em)
  #set text(size: 8.8pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #align(center, body)
  #if note != none {
    v(0.18em)
    align(center)[
      #block(width: 92%)[
        #set text(size: 8.3pt, fill: luma(70))
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
        #note
      ]
    ]
  }
]

#let datatable(headers, rows, widths: none, align: none, size: 8.6pt) = {
  let w = if widths == none { range(headers.len()).map(_ => 1fr) } else { widths }
  set text(size: size)
  table(
    columns: w,
    stroke: 0.45pt + luma(185),
    inset: (x: 3.6pt, y: 3.0pt),
    align: (x, y) => if align != none { align.at(x) } else if y == 0 { center + horizon } else { center + top },
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..headers.map(h => text(weight: "bold", h)),
    ..rows.flatten(),
  )
}

// ---------- 参考文献 ----------
#let refentry(num, body) = block(above: 0.16em, below: 0.16em)[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    align: (right + top, left + top),
    text(size: 9.1pt, fill: ink-soft)[[#num]],
    par(first-line-indent: 0pt, justify: true, leading: 0.72em, text(size: 9.1pt, body)),
  )
]

#let refs-heading() = block(above: 1.1em, below: 0.45em)[
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 12pt, fill: accent2)[参考文献]
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "预应力混凝土结构中的钢绞线腐蚀", author: "Lei Wang")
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
    block(above: 0.15em, below: 1.0em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18pt, fill: accent, it)
      #v(0.26em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.08em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.38em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it)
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
  #v(2.1cm)
  #align(center)[
    #text(size: 10.6pt, fill: accent2, weight: "bold")[SPRINGER · 土木工程与结构耐久性]
    #v(0.85cm)
    #text(size: 29pt, weight: "bold", fill: accent)[预应力混凝土结构中的\ 钢绞线腐蚀]
    #v(0.55cm)
    #text(size: 13.2pt, fill: luma(60))[Strand Corrosion in Prestressed Concrete Structures]
  ]
  #v(1.1cm)
  #align(center)[
    #line(length: 62%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 15pt)[Lei Wang　著]
    #v(0.35cm)
    #text(size: 12.2pt, fill: luma(60))[长沙理工大学]
    #v(0.85cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    © 2023 The Editor(s) (if applicable) and The Author(s)，Springer Nature Singapore Pte Ltd.\
    依 Creative Commons Attribution 4.0 International（CC BY 4.0）许可开放获取发表。\
    本中文译本为原著的衍生物，依同一许可发布。\
    #link("https://creativecommons.org/licenses/by/4.0/")[creativecommons.org/licenses/by/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.9cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[预应力混凝土结构中的钢绞线腐蚀]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[Strand Corrosion in Prestressed Concrete Structures]
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[著者]：Lei Wang（长沙理工大学）\
    #strong[译者]：坟头草\
    #strong[原著出版]：Springer Nature Singapore，2023 年\
    #strong[ISBN]：978-981-99-2056-3（印刷版）；978-981-99-2054-9（电子版）\
    #strong[DOI]：#link("https://doi.org/10.1007/978-981-99-2054-9")[10.1007/978-981-99-2054-9]\
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  本书系统总结预应力混凝土（PC）结构中钢绞线腐蚀的研究成果，阐明腐蚀钢绞线的力学性能、锈蚀诱导混凝土开裂、钢绞线与混凝土界面黏结退化、预应力损失以及结构性能劣化规律，并建立相应的预测模型。全书共 9 章，内容涵盖：预应力混凝土结构的发展与工程应用；人工气候环境下锈蚀钢绞线的形貌、蚀坑概率分布、拉伸力学性能与本构模型；锈蚀产物填充与锈胀开裂试验、理论模型及细观数值模拟；锈胀开裂后钢绞线与混凝土的黏结性能；考虑钢绞线旋转效应的黏结强度与黏结—滑移模型；锈胀开裂下先张法构件的预应力损失与传递长度预测；后张法梁中钢绞线断裂后的二次锚固与残余预应力；灌浆缺陷及不同锈蚀程度下后张法梁的抗弯性能；考虑灌浆缺陷与黏结退化的锈蚀梁承载力预测。本中文译本保留原书章节、公式、图、表与参考文献结构；示意图以 CeTZ 重绘并配中文标注，数据图与照片采用原图紧边界裁切并配中文图注。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章节、图、表与公式编号均与原始英文版对应。
  ]
]
