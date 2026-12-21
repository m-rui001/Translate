// ============================================================
//  《自抗扰控制：从原理到实践》中文译本版式
//  Gernot Herbst, Rafal Madonski, Active Disturbance Rejection Control:
//  From Principles to Practice, Springer, 2025 (CC BY 4.0)
// ============================================================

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

// 无编号行间公式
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

#let fig(num, caption, body) = figblock(num, caption, body)
#let imgfig(num, caption, path, width: 86%) = figblock(num, caption, image(path, width: width))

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

// ---------- “小结”框 ----------
#let bottomline(body) = block(
  width: 100%,
  fill: rgb("#eef3f8"),
  stroke: (left: 2.4pt + accent),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt),
  radius: 1pt,
  breakable: true,
  above: 0.9em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
  #text(font: sans, weight: "bold", size: 9.8pt, fill: accent)[小结]
  #v(0.25em)
  #body
]

// ---------- “烹饪配方”框 ----------
#let recipe(title, body) = block(
  width: 100%,
  fill: rgb("#fbf7ee"),
  stroke: (left: 2.4pt + rgb("#a5762c")),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt),
  radius: 1pt,
  breakable: true,
  above: 1.0em,
  below: 1.0em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.6em)
  #text(font: sans, weight: "bold", size: 9.8pt, fill: rgb("#7a5418"))[烹饪配方（#title）]
  #v(0.25em)
  #body
]

#let blist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.35em,
  align: (left + top, left + top),
  ..items.map(it => ([•], it)).flatten()
)

#let nlist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.35em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten()
)

// 带自定义标号的列表（如 2a. / 2b.）
#let dlist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.35em,
  align: (left + top, left + top),
  ..items.flatten()
)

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
#let codeblock(body, size: 8.5pt) = block(
  width: 100%,
  fill: rgb("#f6f6f4"),
  stroke: 0.5pt + luma(205),
  inset: (x: 8pt, y: 6pt),
  radius: 1.5pt,
  breakable: false,
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  #set text(font: ("DejaVu Sans Mono", "Noto Sans Mono CJK SC"), size: size)
  #body
]



// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "自抗扰控制：从原理到实践", author: "Gernot Herbst, Rafal Madonski")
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
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.35em)[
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
#let ref-entry(body) = block(above: 0.22em, below: 0.22em)[
  #par(first-line-indent: 0pt, hanging-indent: 1.35em, leading: 0.72em)[#body]
]

#let refsub(title) = block(above: 0.85em, below: 0.35em)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, weight: "bold", size: 10pt, fill: accent)[#title]
]

// ---------- 封面 / 扉页 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: sans)
  #v(2.0cm)
  #align(center)[
    #text(size: 11pt, fill: accent2, weight: "bold", tracking: 1pt)[CONTROL ENGINEERING · 控制工程]
    #v(0.7cm)
    #text(size: 33pt, weight: "bold", fill: accent)[自抗扰控制]
    #v(0.25cm)
    #text(size: 20pt, weight: "bold", fill: accent)[从原理到实践]
    #v(0.65cm)
    #text(size: 13pt, fill: luma(60))[Active Disturbance Rejection Control]
    #v(0.18cm)
    #text(size: 13pt, fill: luma(60))[From Principles to Practice]
  ]
  #v(1.0cm)
  #align(center)[
    #line(length: 62%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 15pt)[Gernot Herbst　Rafal Madonski　著]
    #v(0.35cm)
    #text(size: 12.5pt, fill: luma(60))[Springer · Control Engineering]
    #v(0.9cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    © 2025 The Author(s)，Springer Nature Switzerland AG。\
    依 CC BY 4.0（署名 4.0 国际）许可出版，开放获取。\
    本中文译本为原著的衍生物，依同一许可发布。\
    #link("https://creativecommons.org/licenses/by/4.0/")[creativecommons.org/licenses/by/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.8cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[自抗扰控制：从原理到实践]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[Active Disturbance Rejection Control: From Principles to Practice]
  ]
  #v(1.0em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[著者]：Gernot Herbst（西萨克森茨维考应用科学大学电气工程系）与 Rafal Madonski（西里西亚工业大学自动控制、电子与计算机科学学院）\
    #strong[译者]：坟头草\
    #strong[原著出版]：Springer Nature Switzerland AG（Birkhäuser 印记），2025 年\
    #strong[丛书]：Control Engineering（ISSN 2373-7719 / 2373-7727）\
    #strong[ISBN]：978-3-031-72686-6（印刷本）；978-3-031-72687-3（电子版）\
    #strong[DOI]：#link("https://doi.org/10.1007/978-3-031-72687-3")[10.1007/978-3-031-72687-3]\
    #strong[许可]：CC BY 4.0，开放获取
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  本书系统介绍自抗扰控制（ADRC）从基本原理到工程实践的完整体系。全书分为“原理”与“实践”两篇：上篇从水箱液位与加热器温度等直观实例出发，建立一阶、二阶直至 N 阶线性 ADRC 的建模、控制律、扩张状态观测器与带宽参数化整定方法，并从时域、频域与传递函数角度加以诠释，进而讨论模型信息扩展、参考信号微分、非线性 ADRC 与基于误差的 ADRC 等变体；下篇给出离散时间线性 ADRC 的三种实现形式（状态空间、传递函数、双反馈传递函数）、执行器限幅与无扰切换、测量噪声与纯滞后处理、MATLAB/Simulink 与 C 语言实现，以及加热器温度控制和 DC-DC 变换器电压控制两个实验案例。书末附有线性 ADRC 速查手册与 Simulink 实现概览。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章节、图、表与公式编号均与原始英文版对应；关键控制框图与流程示意图以 CeTZ 重绘并附中文标注，仿真数据曲线与实验照片采用原文图版并紧边界裁切。
  ]
]
