// ============================================================
//  《学习分析方法与教程：基于 R 的实用指南》中文译本版式
//  Mohammed Saqr, Sonsoles López-Pernas (eds.),
//  Learning Analytics Methods and Tutorials: A Practical Guide Using R
//  Springer, 2024 (CC BY 4.0)
// ============================================================

#let accent = rgb("#1e4d7b")
#let accent2 = rgb("#8a3b2a")
#let ink-soft = luma(80)
#let sans = ("Noto Sans SC", "Times New Roman")
#let mono = ("DejaVu Sans Mono",)
#let bg-code = rgb("#f6f6f4")

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let h4(t) = heading(level: 4, outlined: false, bookmarked: false, t)

// ---------- 章首 ----------
#let chead(num, title) = {
  heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
}

#let authorline(body) = block(above: 0.2em, below: 1.0em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.8pt, fill: luma(50))
  #body
]

#let affil(body) = block(above: 0.6em, below: 1.0em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  #set text(size: 8.8pt, fill: luma(70))
  #body
]

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.78em,
  below: 0.78em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#num)]),
  )
]

#let eqc(body) = block(
  width: 100%,
  breakable: false,
  above: 0.72em,
  below: 0.72em,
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
  #v(0.32em)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[图 #num]　#caption
    ]
  ]
]

#let fitimg(src, width: 86%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

#let fig(num, caption, body) = figblock(num, caption, body)
#let imgfig(num, caption, path, width: 86%) = figblock(num, caption, fitimg(path, width: width))

// ---------- 表块（表注在上，中文表题） ----------
#let tabblock(num, caption, body, breakable: true) = block(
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
  #v(0.35em)
  #set text(size: 9.2pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #body
]
#let tab(num, caption, body, breakable: true) = tabblock(num, caption, body, breakable: breakable)
#let imgtab(num, caption, path, width: 96%) = tabblock(num, caption, fitimg(path, width: width), breakable: false)

// ---------- 提示 / 要点框 ----------
#let notebox(title, body, col: accent) = block(
  width: 100%,
  fill: rgb("#eef3f8"),
  stroke: (left: 2.4pt + col),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt),
  radius: 1pt,
  breakable: true,
  above: 0.9em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
  #text(font: sans, weight: "bold", size: 9.8pt, fill: col)[#title]
  #v(0.25em)
  #body
]

#let blist(items) = {
  let arr = if type(items) == array { items } else { (items,) }
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.35em,
    align: (left + top, left + top),
    ..arr.map(it => ([•], it)).flatten()
  )
}

#let nlist(items) = {
  let arr = if type(items) == array { items } else { (items,) }
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.35em,
    align: (left + top, left + top),
    ..arr.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten()
  )
}

#let dlist(items) = {
  let arr = if type(items) == array { items } else { (items,) }
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.35em,
    align: (left + top, left + top),
    ..arr.flatten()
  )
}

// 通用数据表（首行浅色表头）
#let datatable(headers, rows, widths: none, size: 8.8pt) = {
  let w = if widths == none { range(headers.len()).map(_ => 1fr) } else { widths }
  set text(size: size)
  table(
    columns: w,
    stroke: 0.45pt + luma(185),
    inset: (x: 4.5pt, y: 3.6pt),
    align: (x, y) => if y == 0 { center + horizon } else { left + top },
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..headers.map(h => text(weight: "bold", h)),
    ..rows.flatten(),
  )
}

// 代码块
#let codeblock(body, size: 8.5pt, breakable: false) = block(
  width: 100%,
  fill: bg-code,
  stroke: 0.5pt + luma(205),
  inset: (x: 8pt, y: 6pt),
  radius: 1.5pt,
  breakable: breakable,
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  #set text(font: mono, size: size)
  #body
]

#import "code/widths.typ": codewidths

// 代码截图（原书代码为矢量轮廓，使用紧边界裁图保持代码原貌）
// 代码截图的宽度查表：兼容早期 code/chXX_YY.png 键与新的 figures/code_chXX_YY.svg 路径
#let codeimg(path, maxw: 100%) = {
  let k-png = path
  let k-code = path.replace("figures/", "code/").replace(".svg", ".png")
  let k-vec = path.replace("figures/code_", "code/").replace(".svg", ".png")
  let w = if codewidths.at(k-png, default: none) != none {
    codewidths.at(k-png)
  } else if codewidths.at(k-code, default: none) != none {
    codewidths.at(k-code)
  } else if codewidths.at(k-vec, default: none) != none {
    codewidths.at(k-vec)
  } else {
    100%
  }
  block(width: 100%, above: 0.55em, below: 0.78em, breakable: false)[
    #align(left, image(path, width: w))
  ]
}

// 代码输出（较浅、无边框）
#let outblock(body, size: 8.4pt) = block(
  width: 100%,
  fill: rgb("#fafafa"),
  stroke: (left: 1.6pt + luma(150)),
  inset: (x: 8pt, y: 5pt),
  breakable: false,
  above: 0.55em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  #set text(font: mono, size: size, fill: luma(35))
  #body
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "学习分析方法与教程：基于 R 的实用指南", author: "Mohammed Saqr, Sonsoles López-Pernas (eds.)")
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
  set heading(numbering: none)
  show heading: set text(font: sans, weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.15em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18.5pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: luma(40), it)
  ]
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show footnote.entry: set text(size: 8.8pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  body
}

// ---------- 参考文献条目 ----------
#let ref-entry(body) = block(above: 1.0em, below: 0.9em)[
  #par(first-line-indent: 0pt, hanging-indent: 1.35em, leading: 0.82em)[#body]
]

#let ref-item(num, body) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.45em,
  align: (right + top, left + top),
  text(size: 9.2pt)[[#num]],
  block(above: 0.15em, below: 0.15em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, hanging-indent: 1.0em)
    #set text(size: 9.2pt)
    #body
  ],
)

#let refs-head(title: "参考文献") = block(above: 1.3em, below: 0.6em, width: 100%)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, weight: "bold", size: 12.5pt, fill: accent)[#title]
  #v(0.2em)
  #line(length: 100%, stroke: 0.6pt + luma(150))
]

// ---------- 封面 / 扉页 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: sans)
  #v(2.0cm)
  #align(center)[
    #text(size: 11pt, fill: accent2, weight: "bold", tracking: 1pt)[LEARNING ANALYTICS · 学习分析]
    #v(0.7cm)
    #text(size: 32pt, weight: "bold", fill: accent)[学习分析方法与教程]
    #v(0.25cm)
    #text(size: 19pt, weight: "bold", fill: accent)[基于 R 的实用指南]
    #v(0.65cm)
    #text(size: 12.5pt, fill: luma(60))[Learning Analytics Methods and Tutorials]
    #v(0.18cm)
    #text(size: 12.5pt, fill: luma(60))[A Practical Guide Using R]
  ]
  #v(1.0cm)
  #align(center)[
    #line(length: 62%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 15pt)[Mohammed Saqr　Sonsoles López-Pernas　编]
    #v(0.35cm)
    #text(size: 12.5pt, fill: luma(60))[Springer · 开放获取]
    #v(0.9cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    © 2024 The Editor(s) and The Author(s)，Springer Nature Switzerland AG。\
    依 CC BY 4.0（署名 4.0 国际）许可出版，开放获取。\
    本中文译本为原著的衍生物，依同一许可发布。\
    #link("https://creativecommons.org/licenses/by/4.0/")[creativecommons.org/licenses/by/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.8cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[学习分析方法与教程：基于 R 的实用指南]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[Learning Analytics Methods and Tutorials: A Practical Guide Using R]
  ]
  #v(1.0em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[编者]：Mohammed Saqr、Sonsoles López-Pernas（东芬兰大学计算学院，芬兰约恩苏）\
    #strong[译者]：坟头草\
    #strong[原著出版]：Springer Nature Switzerland AG，2024 年\
    #strong[ISBN]：978-3-031-54463-7（印刷本）；978-3-031-54464-4（电子版）\
    #strong[DOI]：#link("https://doi.org/10.1007/978-3-031-54464-4")[10.1007/978-3-031-54464-4]\
    #strong[许可]：CC BY 4.0，开放获取\
    #strong[配套代码]：#link("https://github.com/sn-code-inside/labook-code")[github.com/sn-code-inside/labook-code]
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  本书是一本面向学习分析研究者与实践者的完整方法与教程指南。全书分为五篇共 22 章：入门篇介绍教育数据集、R 语言入门、数据清洗与整理、入门统计学以及数据可视化与报告；机器学习篇涵盖预测建模、基于相异度的聚类与潜在剖面分析；时序方法篇介绍序列分析、VaSSTra 纵向动力学建模、马尔可夫模型与过程挖掘、多通道序列分析及教育过程挖掘；网络分析篇讨论社会网络分析、社区检测、时序网络分析、认知网络分析与有序网络分析；心理测量篇讲述心理网络、因子分析与结构方程模型，并以复杂系统视角展望教育研究的未来。每章均结合真实学习分析数据与完整 R 代码，读者可动手复现全部分析。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章节、图、表与公式编号均与原始英文版对应；关键示意图以 CeTZ 重绘并附中文标注，数据图与数据表采用原文图版并紧边界裁切。
  ]
]

#let partpage(num, title, body) = {
  h1[第 #num 篇　#title]
  block(above: 0.3em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    #set text(size: 10.4pt)
    #body
  ]
}
