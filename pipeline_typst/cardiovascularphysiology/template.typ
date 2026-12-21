// ============================================================
//  《临床前学生的心血管病理生理学》中文译本版式
//  Andrew Binks, Cardiovascular Pathophysiology for Pre-Clinical Students
//  Virginia Tech Publishing, 2022 (CC BY-NC-SA 4.0)
// ============================================================

#let accent = rgb("#8f2d2d")
#let accent2 = rgb("#2f5d7c")
#let ink-soft = luma(80)
#let box-bg = luma(247)

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)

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
    v(0.2em)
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

#let imgfig(num, caption, path, width: 86%, sub: none) = figblock(num, caption, image(path, width: width), sub: sub)

#let cetzfig(num, caption, body, sub: none) = figblock(num, caption, body, sub: sub)

// 双面板图：上下排列
#let panelfig(num, caption, body) = block(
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

// ---------- 表块（表注在上，中文表题） ----------
#let tableblock(num, caption, body, breakable: false) = block(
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

// ---------- 学习目标 / 提示框 ----------
#let objectives(items) = block(
  width: 100%,
  fill: rgb("#f7eeee"),
  stroke: (left: 2.2pt + accent),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt),
  radius: 1pt,
  breakable: true,
  above: 0.9em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.8pt, fill: accent)[学习目标]
  #v(0.25em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.32em,
    align: (left + top, left + top),
    ..items.map(it => ([•], it)).flatten()
  )
]

#let notebox(title, body) = block(
  width: 100%,
  fill: rgb("#f7f3e8"),
  stroke: (left: 2.2pt + rgb("#b0863a")),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt),
  radius: 1pt,
  breakable: true,
  above: 0.85em,
  below: 0.85em,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.8pt, fill: rgb("#7a5a22"))[#title]
  #v(0.2em)
  #body
]

#let refbox(body) = block(
  width: 100%,
  fill: box-bg,
  stroke: 0.5pt + luma(205),
  inset: (left: 12pt, right: 12pt, top: 9pt, bottom: 9pt),
  radius: 1.5pt,
  breakable: true,
  above: 1.1em,
  below: 0.7em,
)[
  #set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.55em)
  #set text(size: 8.6pt, fill: luma(55))
  #body
]

#let refsub(title) = block(above: 0.75em, below: 0.3em)[
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.2pt)[#title]
]

// ---------- 列表 ----------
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

// 通用数据表（首行浅色表头）
#let datatable(headers, rows, widths: none) = {
  let w = if widths == none { range(headers.len()).map(_ => 1fr) } else { widths }
  table(
    columns: w,
    stroke: 0.5pt + luma(190),
    inset: (x: 5pt, y: 4pt),
    align: (x, y) => if y == 0 { center + horizon } else { left + top },
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..headers.map(h => text(weight: "bold", h)),
    ..rows.flatten(),
  )
}

// 两列表格中使用的项目符号段
#let cell-list(items) = {
  set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.35em)
  for it in items {
    grid(columns: (auto, 1fr), column-gutter: 0.35em,
         align: (left + top, left + top), [•], it)
  }
}

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "临床前学生的心血管病理生理学", author: "Andrew Binks")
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
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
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
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show footnote.entry: set text(size: 8.8pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  body
}

// ---------- 参考文献条目 ----------
#let ref-entry(body) = block(above: 0.22em, below: 0.22em)[
  #par(first-line-indent: 0pt, hanging-indent: 1.2em, leading: 0.72em)[#body]
]

// ---------- 封面 / 扉页 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: ("Noto Sans SC", "Times New Roman"))
  #v(2.2cm)
  #align(center)[
    #text(size: 11.5pt, fill: accent2, weight: "bold")[CARDIOVASCULAR PATHOPHYSIOLOGY FOR PRE-CLINICAL STUDENTS]
    #v(0.8cm)
    #text(size: 32pt, weight: "bold", fill: accent)[临床前学生的\ 心血管病理生理学]
    #v(0.55cm)
    #text(size: 14pt, fill: luma(60))[Cardiovascular Pathophysiology for Pre-Clinical Students]
  ]
  #v(1.1cm)
  #align(center)[
    #line(length: 62%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 15pt)[Andrew Binks　著]
    #v(0.35cm)
    #text(size: 12.5pt, fill: luma(60))[弗吉尼亚理工大学（Virginia Tech）]
    #v(0.9cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    © 2022 Andrew Binks，Virginia Tech Publishing。\
    依 CC BY-NC-SA 4.0（署名—非商业性使用—相同方式共享）许可发布。\
    本中文译本为原著的衍生物，依同一许可发布。\
    #link("https://creativecommons.org/licenses/by-nc-sa/4.0/")[creativecommons.org/licenses/by-nc-sa/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.0cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[临床前学生的心血管病理生理学]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[Cardiovascular Pathophysiology for Pre-Clinical Students]
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[著者]：Andrew Binks（心肺生理学家，曾任职于哈佛大学公共卫生学院与新英格兰大学）\
    #strong[译者]：坟头草\
    #strong[原著出版]：Virginia Tech Publishing，2022 年\
    #strong[开放教材条目]：#link("https://doi.org/10.21061/cardiovascularpathophysiology")[doi.org/10.21061/cardiovascularpathophysiology]\
    #strong[原书网站]：#link("https://pressbooks.lib.vt.edu/cardiovascularphysiology/")[pressbooks.lib.vt.edu/cardiovascularphysiology]\
    #strong[资源库]：#link("https://hdl.handle.net/10919/105409")[hdl.handle.net/10919/105409]（VTechWorks）
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  本书是面向本科医学预科（pre-clinical）学生的心血管病理生理学基础教材，依据 USMLE 内容指南编写，按疾病逐章介绍心律失常、心力衰竭、高血压、瓣膜病、心音与杂音、先天性心脏病与缺血性心脏病，并附前言、作者简介与教师资源。原书由 Virginia Tech Publishing 于 2022 年出版，依 Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License（CC BY-NC-SA 4.0）许可发布。本中文译本同样依 CC BY-NC-SA 4.0 许可发布。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by-nc-sa/4.0/")[CC BY-NC-SA 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章节、图、表与公式编号均与原始英文版对应；关键示意图以 CeTZ 重绘并附中文标注，心电图片段与临床/组织学照片采用原文图版并紧凑裁剪。
  ]
]
