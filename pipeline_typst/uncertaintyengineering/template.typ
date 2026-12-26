// ============================================================
//  《驾驭机械工程中的不确定性》中文译本版式
//  Peter F. Pelz, Peter Groche, Marc E. Pfetsch, Maximilian Schaeffner (eds.),
//  Mastering Uncertainty in Mechanical Engineering, Springer, 2021 (CC BY 4.0)
// ============================================================
#import "figures.typ": figmap, figw
#import "figures_restore.typ": restoremap

#let accent = rgb("#1e4d7b")
#let accent2 = rgb("#8a3b2a")
#let ink-soft = luma(85)
#let sans = ("Noto Sans SC", "Times New Roman")

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let ch(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let sec(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let subsec(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let subsubsec(t) = heading(level: 4, outlined: false, bookmarked: false, t)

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

// 无编号行间公式
#let eqc(body) = block(
  width: 100%,
  breakable: false,
  above: 0.66em,
  below: 0.66em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------- 图块（图注 88% 宽、两端对齐、0.72em 行距） ----------
#let figblock(num, caption, body, width: 100%) = block(
  width: 100%,
  breakable: false,
  above: 0.9em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, body)
  #v(0.28em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.2pt, fill: luma(45))
    #text(weight: "bold")[图 #num]　#caption
  ]
]

#let fig(id, caption, width: none) = {
  let path = "/" + if id in restoremap { restoremap.at(id) } else { figmap.at(id) }
  let w = if width != none { width } else { figw.at(id) }
  figblock(id, caption, image(path, width: w))
}

// 图注不含"图 x.y"前缀的辅助（用于组合图）
#let figraw(num, caption, body) = figblock(num, caption, body)

// ---------- 表块（表注在上，中文表题） ----------
#let tab(num, caption, body, breakable: true) = block(
  width: 100%,
  breakable: breakable,
  above: 0.85em,
  below: 0.85em,
)[
  #align(center)[
    #block(width: 90%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.2pt, fill: luma(45))
      #text(weight: "bold")[表 #num]　#caption
    ]
  ]
  #v(0.35em)
  #set text(size: 9.0pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #body
]

// ---------- 摘要 / 作者 ----------
#let absblock(body) = block(
  width: 92%,
  above: 0.6em,
  below: 1.0em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.45em)
  #set text(size: 9.6pt)
  #text(font: sans, weight: "bold", size: 9.8pt, fill: accent)[摘要]　#body
]

#let authors(names) = block(
  width: 100%,
  above: 0.35em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #set text(size: 10pt, fill: luma(60))
  #names
]

// ---------- 列表 ----------
#let blist(items, marker: "•") = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.map(it => ([#marker], it)).flatten()
)

#let nlist(items, numbering: none) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => ([#if numbering == none [#(i + 1).] else [#numbering.replace("{}", str(i + 1))]], it)).flatten()
)

// 带自定义标号的列表（如 (i) (ii)）
#let dlist(markers, items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.55em,
  row-gutter: 0.32em,
  align: (left + top, left + top),
  ..markers.zip(items).map(((m, it)) => ([#m], it)).flatten()
)

// ---------- 参考文献 ----------
#let refs-head() = heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#let refsub(title) = block(above: 0.7em, below: 0.3em)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, weight: "bold", size: 9.8pt, fill: accent)[#title]
]

#let refitem(n, body) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.45em,
  align: (left + top, left + top),
  text(size: 9.3pt)[[#n]],
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
    #set text(size: 9.3pt)
    #body
  ],
)

#let refs(items) = {
  set par(first-line-indent: 0pt)
  for i in range(0, items.len(), step: 2) {
    let n = items.at(i)
    let body = items.at(i + 1)
    grid(
      columns: (2.1em, 1fr),
      column-gutter: 0.1em,
      align: (left + top, left + top),
      text(size: 9.2pt)[[#n]],
      block(width: 100%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.28em)
        #set text(size: 9.2pt)
        #body
      ],
    )
    v(0.24em)
  }
}

// ---------- 引用/结论框 ----------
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
  #body
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "驾驭机械工程中的不确定性", author: "Peter F. Pelz, Peter Groche, Marc E. Pfetsch, Maximilian Schaeffner (eds.)")
  set page(
    paper: "a4",
    margin: (x: 2.25cm, top: 2.35cm, bottom: 2.2cm),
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
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.65em, spacing: 0.55em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.0em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.0pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.8em, width: 100%)[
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
  #v(1.6cm)
  #align(center)[
    #text(size: 10.5pt, fill: accent2, weight: "bold", tracking: 1pt)[SPRINGER TRACTS IN MECHANICAL ENGINEERING · 机械工程丛书]
    #v(0.75cm)
    #text(size: 32pt, weight: "bold", fill: accent)[驾驭机械工程中的]
    #v(0.22cm)
    #text(size: 32pt, weight: "bold", fill: accent)[不确定性]
    #v(0.65cm)
    #text(size: 14pt, fill: luma(55))[Mastering Uncertainty in Mechanical Engineering]
    #v(0.2cm)
    #text(size: 11.5pt, fill: luma(70))[产品全生命周期中不确定性的分析、量化、评价与驾驭]
  ]
  #v(0.9cm)
  #align(center)[
    #line(length: 60%, stroke: 1.1pt + accent)
    #v(0.5cm)
    #text(size: 13.5pt)[彼得·F. 佩尔茨　彼得·格罗歇]
    #v(0.12cm)
    #text(size: 13.5pt)[马克·E. 普费奇　马克西米利安·舍夫纳　编]
    #v(0.32cm)
    #text(size: 11.5pt, fill: luma(65))[Peter F. Pelz · Peter Groche · Marc E. Pfetsch · Maximilian Schaeffner (Eds.)]
    #v(0.65cm)
    #text(size: 12.5pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(85))
    #set par(leading: 0.72em)
    © 2021 The Editor(s) and The Author(s)，Springer Nature Switzerland AG。\
    依 CC BY 4.0（署名 4.0 国际）许可开放获取出版。\
    本中文译本为原著的衍生物，依同一许可发布。\
    #link("https://creativecommons.org/licenses/by/4.0/")[creativecommons.org/licenses/by/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.3cm)
  #align(left)[
    #text(size: 21pt, weight: "bold", fill: accent)[驾驭机械工程中的不确定性]
    #v(0.35em)
    #text(size: 12pt, fill: luma(70))[Mastering Uncertainty in Mechanical Engineering]
  ]
  #v(0.8em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.75em)
  #align(left)[
    #set text(size: 10.2pt)
    #set par(leading: 0.85em)
    #strong[编　者]：Peter F. Pelz（彼得·F. 佩尔茨）、Peter Groche（彼得·格罗歇）、Marc E. Pfetsch（马克·E. 普费奇）、Maximilian Schaeffner（马克西米利安·舍夫纳），达姆施塔特工业大学（TU Darmstadt）\
    #strong[译　者]：坟头草\
    #strong[原出版]：Springer Nature Switzerland AG，Springer Tracts in Mechanical Engineering，2021 年（2021 年更正重印）\
    #strong[ISBN]：978-3-030-78353-2（印刷本）；978-3-030-78354-9（电子版）\
    #strong[DOI]：#link("https://doi.org/10.1007/978-3-030-78354-9")[10.1007/978-3-030-78354-9]\
    #strong[许　可]：CC BY 4.0，开放获取
  ]
  #v(0.9em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.8em)
  #set text(size: 9.8pt)
  #set par(leading: 0.85em)
  本书由德国达姆施塔特工业大学“机械工程承载系统不确定性驾驭”协同研究中心（SFB 805，2008–2021）的数十位机械工程、数学、法学、历史学与语言学研究者共同撰写。全书从数据不确定性、模型不确定性与结构不确定性三类基本概念出发，提出贯穿产品设计、生产与使用全生命周期的整体性驾驭不确定性框架，系统介绍不确定性识别、量化、传播、评价、可视化与冲突检测的方法与技术，并以模块化主动弹簧—阻尼系统、主动空气弹簧和 3D 伺服压力机三个真实技术系统为例，详细讨论稳健性、灵活性与韧性三大驾驭策略及其在成形、切削、液压、轻量化结构与优化设计中的应用。全书配有 200 余幅原创插图、大量实例与完整参考文献。
  #v(0.8em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章、节、图、表与公式编号均与原始英文版对应；插图依据原著紧边界裁切，图内英文标注已译为中文；公式全部以 Typst 数学重新排版。
  ]
]

#let copyright-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.6em)
  #set text(size: 9.2pt)
  #align(center)[#text(size: 11pt, weight: "bold")[版权与许可]]
  #v(0.8em)
  原书：Peter F. Pelz, Peter Groche, Marc E. Pfetsch, Maximilian Schaeffner (Eds.), *Mastering Uncertainty in Mechanical Engineering*, Springer Tracts in Mechanical Engineering, Springer Nature Switzerland AG, Cham, 2021.\
  ISSN 2195-9862（印刷）；ISSN 2195-9870（电子）。\
  ISBN 978-3-030-78353-2（印刷）；ISBN 978-3-030-78354-9（电子）。\
  DOI: 10.1007/978-3-030-78354-9。
  #v(0.5em)
  © 2021 The Editor(s) (if applicable) and The Author(s)，corrected publication 2021。本书为开放获取出版物。\
  Open Access 本书依据 Creative Commons Attribution 4.0 International License（#link("http://creativecommons.org/licenses/by/4.0/")[creativecommons.org/licenses/by/4.0]）条款授权，允许以任何媒介或格式使用、共享、改编、分发与复制，只要适当署名原作者与来源、提供知识共享许可协议链接，并说明是否作出修改。\
  书中图片或其他第三方材料均包含在本书的 Creative Commons 许可内，除非在材料的致谢行中另有说明。若某材料未包含在本书的 Creative Commons 许可内，且您的预期使用未获法定法规许可或超出许可范围，则需直接向版权持有人取得许可。\
  使用通用描述性名称、注册名称、商标、服务标记等，并不意味出版者假定其不受相关保护性法律和法规约束，也不意味其可随意通用。\
  出版者、作者与编者假定本书中的建议和信息在出版之日真实准确。出版者、作者与编者均不对本书所载内容中的错误或遗漏提供明示或默示担保。出版者对已出版地图中的司法管辖权主张及机构隶属关系保持中立。\
  Springer 印记由注册公司 Springer Nature Switzerland AG 出版，注册地址：Gewerbestrasse 11, 6330 Cham, Switzerland。
  #v(0.5em)
  本中文译本的译文、版式与插图中文标注由译者完成，仅供学习研究；原书术语与编号均予保留，读者可对照原书阅读。若译文与原著有出入，以原著为准。
]

// ---------- 目录 ----------
#let toc-page() = {
  set par(first-line-indent: 0pt)
  show outline.entry: set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  outline(title: text(size: 17pt, weight: "bold", fill: accent)[目　录], depth: 2, indent: auto)
}
