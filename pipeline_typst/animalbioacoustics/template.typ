#import "_b1_cover.typ": b1-cover
// ============================================================
//  《通过声音探索动物行为：第一卷：方法》中文译本版式
//  Exploring Animal Behavior Through Sound: Volume 1: Methods
//  Christine Erbe, Jeanette A. Thomas (eds.), Springer 2022 (CC BY 4.0)
// ============================================================

#let accent = rgb("#0f4c5c")
#let accent2 = rgb("#2a6f7f")
#let sand = rgb("#c98a2e")
#let ink-soft = luma(85)
#let sans = ("Noto Sans SC", "Times New Roman")

#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let h4(t) = heading(level: 4, outlined: false, bookmarked: false, t)

#let eqn(num, body) = block(
  width: 100%, breakable: false, above: 0.72em, below: 0.72em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(columns: (1fr, auto), column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#num)]))
]

#let eqc(body) = block(width: 100%, breakable: false, above: 0.62em, below: 0.62em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// 图注：约 88% 宽、两端对齐、0.72em 行距
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.2pt, fill: luma(45))
    #text(weight: "bold")[图 #num]　#cap
  ]
]

#let imgfig(num, cap, path, width: 86%, above: 0.9em, below: 0.9em) = block(
  width: 100%, breakable: false, above: above, below: below,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image(path, width: width))
  #v(0.35em)
  #figcap(num, cap)
]

#let tabcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.2pt, fill: luma(45))
    #text(weight: "bold")[表 #num]　#cap
  ]
]

#let datatable(rows, widths: none, size: 8.6pt) = {
  let ncol = calc.max(..rows.map(r => r.len()))
  let w = if widths == none { range(ncol).map(_ => 1fr) } else { widths }
  set text(size: size)
  set par(first-line-indent: 0pt, justify: true, leading: 0.66em)
  table(
    columns: w,
    stroke: 0.4pt + luma(185),
    inset: (x: 3.8pt, y: 3.0pt),
    align: (x, y) => if y == 0 { center + horizon } else { left + top },
    fill: (x, y) => if y == 0 { luma(235) } else { none },
    table.header(..rows.first().map(c => text(weight: "bold", c))),
    ..rows.slice(1).flatten(),
  )
}

#let tabblock(num, cap, rows, breakable: true, size: 8.6pt) = block(
  width: 100%, breakable: breakable, above: 0.9em, below: 0.9em,
)[
  #tabcap(num, cap)
  #v(0.3em)
  #align(center, datatable(rows, size: size))
]

#let fnblock(body) = block(
  width: 100%, above: 0.25em, below: 0.45em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.70em)
  #set text(size: 8.5pt, fill: luma(70))
  #body
]

#let refsub(title) = block(above: 0.85em, below: 0.35em)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, weight: "bold", size: 10pt, fill: accent)[#title]
]

#let ref-entry(body) = block(above: 0.25em, below: 0.25em, width: 100%)[
  #par(first-line-indent: 0pt, justify: false, hanging-indent: 1.3em, leading: 0.70em)[
    #set text(size: 9.0pt)
    #body
  ]
]

#let blist(items) = grid(
  columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.map(it => ([•], it)).flatten()
)

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "通过声音探索动物行为：第一卷：方法", author: "Christine Erbe, Jeanette A. Thomas")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.0cm, bottom: 1.9cm),
    numbering: "1", number-align: center,
    footer: context [#set text(size: 9pt, fill: luma(120)); #align(center, counter(page).display())],
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt, lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))
  set heading(numbering: none)
  show heading: set text(font: sans, weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.1em, below: 1.05em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18.5pt, fill: accent, it)
      #v(0.25em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.05em, below: 0.48em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12.8pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.85em, below: 0.36em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.75em, below: 0.3em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.4pt, fill: luma(40), it)
  ]
  show table: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  body
}

// ---------- 封面 / 扉页 / 版权页 ----------
#let cover-page() = b1-cover(
  layout: "dark",
  motif: "waves",
  bg: rgb("#1d3a24"),
  bg2: rgb("#2c5636"),
  accent: rgb("#e6c15a"),
  paper: rgb("#f5f2e8"),
  ink: rgb("#132018"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "ANIMAL BIOACOUSTICS · 动物生物声学",
  title: "通过声音探索动物行为",
  subtitle: "第一卷：方法",
  orig: "Exploring Animal Behavior Through Sound: Volume 1: Methods",
  authors: "Christine Erbe　Jeanette A. Thomas　编",
  translator: "坟头草　译",
  source: "原著：Springer Nature Switzerland AG（联合 ASA Press），2022 · CC BY 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 36pt,
  sub-size: 20pt,
  auth-size: 10pt,
  en-size: 9pt,
  motif-x: 112mm,
  motif-y: 158mm,
  motif-scale: 0.9,
)

#let title-page() = page(margin: 2.3cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.2cm)
  #text(size: 22pt, weight: "bold", fill: accent)[通过声音探索动物行为：第一卷：方法]
  #v(0.28em)
  #text(size: 12pt, fill: luma(70))[Exploring Animal Behavior Through Sound: Volume 1: Methods]
  #v(0.9em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.8em)
  #set text(size: 10.2pt)
  #set par(leading: 0.85em)
  #strong[编者]：Christine Erbe（澳大利亚科廷大学海洋科学与技术中心）、Jeanette A. Thomas（已故）\
  #strong[译者]：坟头草\
  #strong[原著出版]：Springer Nature Switzerland AG（联合 ASA Press 出版），2022 年\
  #strong[ISBN]：978-3-030-97538-8（印刷本）；978-3-030-97540-1（电子版）\
  #strong[DOI]：#link("https://doi.org/10.1007/978-3-030-97540-1")[10.1007/978-3-030-97540-1]\
  #strong[许可]：CC BY 4.0，开放获取
  #v(0.8em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.8em)
  #set text(size: 9.8pt)
  本书是动物生物声学方法学的系统教材。全书共 13 章，从声音记录与分析设备的历史、设备选型与校准、数据采集与元数据归档、声学基本术语与信号处理讲起，继而阐述空气与水下声传播的源—路径—接收器模型、声景生态分析、动物声音的自动检测与分类、基础数据分析工具、行为与生理听力测量、动物的振动与声通信、蝙蝠、齿鲸、鸟类与食虫动物的回声定位，以及噪声对各类动物的影响。书中配有大量设备照片、声谱图、示意图与数据图表，是生物声学、生态学与保护生物学研究者与学生的实用参考书。
  #v(1fr)
  #align(center)[
    #set text(size: 8.7pt, fill: luma(100))
    书中章节、图、表编号均与原始英文版对应。设备照片、声谱图与数据图采用原文图版紧边界裁切并保留中文图注；示意图中的英文标注已译成中文。
  ]
]

#let imprint-page() = page(margin: 2.3cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(0.8cm)
  #text(size: 15pt, weight: "bold", fill: accent)[版权信息]
  #v(0.7em)
  #set text(size: 9.4pt)
  #set par(leading: 0.85em)
  #strong[原书书名]：Exploring Animal Behavior Through Sound: Volume 1: Methods\
  #strong[编者]：Christine Erbe，Jeanette A. Thomas（已故）\
  #strong[原著出版]：Springer Nature Switzerland AG，2022 年（联合 ASA Press）\
  #strong[ISBN]：978-3-030-97538-8（印刷本）；978-3-030-97540-1（电子版）\
  #strong[DOI]：#link("https://doi.org/10.1007/978-3-030-97540-1")[10.1007/978-3-030-97540-1]\
  #strong[开放获取许可]：#link("https://creativecommons.org/licenses/by/4.0/")[Creative Commons Attribution 4.0 International (CC BY 4.0)]\
  #v(0.8em)
  © 2022 The Author(s)。本书为开放获取出版物，依据 CC BY 4.0 许可条款出版，允许以任何媒介或格式使用、共享、改编、分发与复制，只要适当署名原作者与来源、提供许可链接，并说明是否作出修改。\
  #v(0.6em)
  本中文译本为原著的衍生物，依同一 CC BY 4.0 许可发布。译本中的图、表、章节编号与英文原著对应；原文中的图片与第三方材料保留其原许可声明。\
  #v(0.8em)
  谨以此书纪念 Jeanette A. Thomas——动物生物声学的先驱。
]
