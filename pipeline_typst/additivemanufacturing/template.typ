#import "_b1_cover.typ": b1-cover
// ============================================================
//  《增材制造指南》中文译本版式
//  A Guide to Additive Manufacturing
//  D. Godec, J. Gonzalez-Gutierrez, A. Nordin, E. Pei, J. Ureña Alcázar (eds.)
//  Springer Cham, 2022 (CC BY 4.0)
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
      #metadata((kind: "fig", num: num)) <figm>
    ]
  ]
]

#let fig(num, caption, body) = figblock(num, caption, body)
#let imgfig(num, caption, path, width: 86%) = figblock(num, caption, image(path, width: width))

// ---------- 表块（表题在上，中文表题） ----------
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
      #metadata((kind: "tab", num: num)) <tabm>
    ]
  ]
  #v(0.35em)
  #set text(size: 9.2pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #body
]
#let tab(num, caption, body, breakable: true) = tabblock(num, caption, body, breakable: breakable)

// DfAM 设计准则卡片（含示意图与评注）
#let guidecard(title, tbl, img: none, comments: none) = block(
  width: 100%,
  breakable: false,
  above: 1.05em,
  below: 1.05em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #set text(size: 9pt)
  #line(length: 100%, stroke: 0.55pt + luma(120))
  #v(0.22em)
  #text(font: sans, weight: "bold", size: 9.8pt, fill: accent)[#title]
  #v(0.25em)
  #grid(
    columns: (1fr, 34%),
    column-gutter: 8pt,
    align: (left + top, center + top),
    tbl,
    if img != none { image(img, width: 100%) } else { [] },
  )
  #if comments != none [
    #v(0.15em)
    #line(length: 100%, stroke: 0.4pt + luma(170))
    #v(0.15em)
    #text(weight: "bold")[评注]　#comments
  ]
  #v(0.1em)
  #line(length: 100%, stroke: 0.55pt + luma(120))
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

// 带自定义标号的列表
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

// 引用/要点框
#let keybox(body) = block(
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
  #body
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "增材制造指南", author: "达米尔·戈德茨, 霍阿明·冈萨雷斯-古铁雷斯, 阿克塞尔·诺丁, 裴跃金, 胡莉娅·乌雷尼亚·阿尔卡萨尔")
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

// 参考文献编号列表
#let reflist(items, size: 9.2pt) = {
  set text(size: size)
  set par(first-line-indent: 0pt, leading: 0.72em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.26em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (
      [#(i + 1).],
      block(width: 100%)[#par(first-line-indent: 0pt, justify: true, leading: 0.72em)[#it]],
    )).flatten(),
  )
}

// 章首作者与单位
#let authors(names, affils) = block(width: 100%, above: 0.1em, below: 1.0em)[
  #set par(first-line-indent: 0pt, leading: 0.74em, justify: false)
  #text(size: 10.6pt, fill: luma(35))[#names]
  #v(0.35em)
  #set text(size: 8.9pt, fill: luma(80))
  #affils
]

// ---------- 封面 / 扉页 ----------
#let cover-page() = b1-cover(
  layout: "split",
  motif: "layers",
  bg: rgb("#1c3245"),
  bg2: rgb("#2a4860"),
  accent: rgb("#f0a04b"),
  paper: rgb("#f2f4f5"),
  ink: rgb("#14202a"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "SPRINGER TRACTS IN ADDITIVE MANUFACTURING",
  title: "增材制造指南",
  subtitle: "",
  orig: "A Guide to Additive Manufacturing",
  authors: "达米尔·戈德茨　霍阿明·冈萨雷斯-古铁雷斯　阿克塞尔·诺丁　裴跃金　胡莉娅·乌雷尼亚·阿尔卡萨尔　编",
  authors-en: "Damir Godec · Joamin Gonzalez-Gutierrez · Axel Nordin · Eujin Pei · Julia Ureña Alcázar",
  translator: "坟头草　译",
  source: "原著：Springer Nature Switzerland AG，2022 · CC BY 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 18pt,
  auth-size: 10pt,
  en-size: 8.6pt,
  motif-x: 112mm,
  motif-y: 186mm,
  motif-scale: 0.78,
)

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.5cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[增材制造指南]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[A Guide to Additive Manufacturing]
  ]
  #v(1.0em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.2pt)
    #set par(leading: 0.85em)
    #strong[主编]：Damir Godec（萨格勒布大学机械工程与船舶建筑学院）、Joamin Gonzalez-Gutierrez（莱奥本矿业大学高分子工程与科学系）、Axel Nordin（隆德大学工程学院）、Eujin Pei（伦敦布鲁内尔大学布鲁内尔设计学院）、Julia Ureña Alcázar（AIDIMME 金属加工、家具、木材、包装及相关技术研究所）\
    #strong[译者]：坟头草\
    #strong[原著出版]：Springer Nature Switzerland AG（Cham），2022 年（2022 年更正版）\
    #strong[丛书]：Springer Tracts in Additive Manufacturing（ISSN 2730-9576 / 2730-9584）\
    #strong[ISBN]：978-3-031-05862-2（印刷本）；978-3-031-05863-9（电子版）\
    #strong[DOI]：#link("https://doi.org/10.1007/978-3-031-05863-9")[10.1007/978-3-031-05863-9]\
    #strong[许可]：CC BY 4.0，开放获取
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  本书系统介绍增材制造（AM）的基本概念、工艺分类、通用流程、标准化、面向增材制造的设计（DfAM）、工艺仿真与拓扑优化、典型应用、材料与工艺参数开发，以及功能梯度材料与功能梯度增材制造。全书由欧盟 Horizon 2020 项目 INEX-ADAM 联盟的五所研究机构合作编写，共 8 章，涵盖从 SLA、DLP、PolyJet、粘结剂喷射、粉末床熔融到材料挤出的主要增材制造技术，兼顾聚合物与金属两大材料体系，并配有大量工艺示意图、工程照片与数据图表，可作为增材制造教学与工程实践的参考用书。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章节、图、表与公式编号均与原始英文版对应；工艺示意图与图表以 CeTZ 重绘并附中文标注，照片与三维渲染图采用原文图版并紧边界裁切。
  ]
]

// ---------- 丛书介绍页 ----------
#let series-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
  #v(1.5cm)
  #text(font: sans, weight: "bold", size: 14pt, fill: accent)[Springer Tracts in Additive Manufacturing]
  #v(0.5em)
  #text(font: sans, size: 10.5pt, fill: luma(70))[丛书主编：Henrique de Amorim Almeida（葡萄牙莱里亚理工学院）]
  #v(1.2em)
  本丛书旨在彰显增材制造及其相关工艺、材料与应用的创新特质，并呈现当前与未来的发展。丛书覆盖面广，包括新技术、新工艺、新方法、新材料、硬件与软件系统，以及增材制造领域及其相关主题中的应用：从数据处理（设计工具、数据格式、数值仿真）、材料与多材料、新工艺或工艺组合、增材制造零件的新测试方法、工艺监测、标准化，到数字制造与物理制造技术的结合以及直接数字制造。
  #v(1.5em)
  #line(length: 100%, stroke: 0.6pt + luma(180))
  #v(0.8em)
  #set text(size: 8.8pt, fill: luma(80))
  原著信息：A Guide to Additive Manufacturing，D. Godec、J. Gonzalez-Gutierrez、A. Nordin、E. Pei、J. Ureña Alcázar 编，Springer Tracts in Additive Manufacturing，Springer Nature Switzerland AG，2022。ISSN 2730-9576 / 2730-9584（电子版），ISBN 978-3-031-05862-2 / 978-3-031-05863-9（电子版），DOI 10.1007/978-3-031-05863-9。
]
