// ============================================================
//  《仿生信息通路：从神经科学到神经电子学》中文译本版式
//  Martin Ziegler, Thomas Mussenbrock, Hermann Kohlstedt (eds.)
//  Bio-Inspired Information Pathways: From Neuroscience to Neurotronics
//  Springer Series on Bio- and Neurosystems 16, Springer 2024 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#173f5f")
#let accent2 = rgb("#2b7a78")
#let gold = rgb("#c9963a")
#let ink-soft = luma(70)
#let box-bg = rgb("#eef4f7")
#let line-soft = luma(190)

// ---------- 标题辅助：单行文本，进目录与书签 ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let h4(t) = heading(level: 4, outlined: true, bookmarked: true, t)

// ---------- 编号公式 ----------
#let eqblock(n, body, above: 0.62em, below: 0.62em) = block(
  width: 100%,
  breakable: false,
  above: above,
  below: below,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.6em,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#n)]),
  )
]

#let eqn(body, above: 0.52em, below: 0.52em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------- 图注 ----------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.2pt, fill: luma(45))
    #text(weight: "bold")[图 #num]　#cap
  ]
]

#let figimg(num, cap, src, width: 90%, above: 0.95em, below: 0.95em) = block(
  width: 100%,
  breakable: false,
  above: above,
  below: below,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.34em)
  #figcap(num, cap)
]

#let figblock(num, cap, body, above: 0.95em, below: 0.95em) = block(
  width: 100%,
  breakable: false,
  above: above,
  below: below,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.34em)
  #figcap(num, cap)
]

// ---------- 表块 ----------
#let tab(num, cap, body, size: 8.8pt, above: 0.9em, below: 0.95em) = block(
  width: 100%,
  breakable: false,
  above: above,
  below: below,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.2pt, fill: luma(45))
      #text(weight: "bold")[表 #num]　#cap
    ]
  ]
  #v(0.38em)
  #align(center)[
    #set text(size: size)
    #body
  ]
]

#let tline = table.hline(stroke: 0.75pt + accent)
#let tmid = table.hline(stroke: 0.45pt + luma(140))
#let tbot = table.hline(stroke: 0.75pt + accent)

// ---------- 列表 ----------
#let blist(items) = block(width: 100%, grid(
  columns: (auto, 1fr),
  column-gutter: 0.55em,
  row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.map(it => ([•], it)).flatten(),
))

#let nlist(items) = block(width: 100%, grid(
  columns: (auto, 1fr),
  column-gutter: 0.55em,
  row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten(),
))

// ---------- 参考文献：grid 双列 ----------
#let reflist(items, size: 9.0pt) = block(width: 100%, above: 0.4em, below: 0.65em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.28em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (
      text(size: size, fill: luma(60))[[#(i + 1)]],
      text(font: ("Times New Roman", "Noto Serif SC"), size: size, it),
    )).flatten(),
  )
]

// ---------- 页面容器 ----------
#let book(body) = {
  set document(title: "仿生信息通路：从神经科学到神经电子学", author: "坟头草 译（原著 Martin Ziegler、Thomas Mussenbrock、Hermann Kohlstedt 编）")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.05cm, bottom: 1.95cm),
    numbering: "1",
    number-align: center,
    footer: context [
      #set text(size: 8.8pt, fill: luma(125))
      #align(center)[#counter(page).display()]
    ],
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.4pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
    fill: luma(22),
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
    block(above: 0.2em, below: 1.05em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
      #text(size: 17pt, fill: accent, it.body)
      #v(0.34em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.18em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 12.8pt, fill: accent, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.38em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 11.1pt, fill: accent2, it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.3em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 10.4pt, fill: accent2, weight: "bold", it.body)
  ]
  show link: set text(fill: accent)
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  body
}

// 前置部分标题（不编章节号，仍进目录）
#let fmhead(t) = h1(t)

// ---------- 封面 ----------
#let cover-page() = page(margin: 0cm, numbering: none, footer: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#eef4f7"), stroke: none))
  #place(top + left, rect(width: 100%, height: 13.6cm, fill: accent, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.38cm, fill: gold, stroke: none))
  // 神经网络意象：节点与通路
  #place(top + left, dx: 10.0cm, dy: 1.35cm, canvas({
    import draw: *
    let pts = ((0,0),(1.2,-0.75),(2.5,0.15),(3.8,-0.65),(5.0,0.25),(6.3,-0.35))
    for i in range(pts.len()-1) {
      line(pts.at(i), pts.at(i+1), stroke: (paint: rgb("#78b9c4"), thickness: 0.85pt))
    }
    let pts2 = ((0.6,-1.4),(1.9,-1.0),(3.1,-1.55),(4.4,-1.05),(5.6,-1.5))
    for i in range(pts2.len()-1) {
      line(pts2.at(i), pts2.at(i+1), stroke: (paint: rgb("#4f8fa3"), thickness: 0.65pt))
    }
    for p in pts + pts2 { circle(p, radius: 0.09, fill: rgb("#f0c674"), stroke: none) }
    for i in range(5) {
      line(pts.at(i), pts2.at(i), stroke: (paint: rgb("#9fc9d2"), thickness: 0.45pt))
    }
  }))
  #place(top + left, dx: 1.8cm, dy: 1.5cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.3pt, fill: rgb("#cfe3e9"), font: "Times New Roman")[
      SPRINGER SERIES ON BIO- AND NEUROSYSTEMS · VOL. 16\
      FROM NEUROSCIENCE TO NEUROTRONICS
    ]
  ])
  #place(top + left, dx: 1.8cm, dy: 3.45cm, box(width: 15.6cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.44em)
    #set text(fill: white, font: ("Noto Serif SC", "Times New Roman"))
    #text(size: 39pt, weight: "bold")[仿生信息通路]
    #v(0.42em)
    #text(size: 18pt, fill: rgb("#d6e9ee"))[从神经科学到神经电子学]
    #v(0.78em)
    #text(size: 10.6pt, fill: rgb("#a9cfd8"), font: "Times New Roman", style: "italic")[
      Bio-Inspired Information Pathways: From Neuroscience to Neurotronics
    ]
    #v(0.85em)
    #line(length: 30%, stroke: 1.2pt + rgb("#e8c37a"))
  ])
  #place(top + left, dx: 1.8cm, dy: 14.1cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 12pt, weight: "bold", fill: accent)[Martin Ziegler · Thomas Mussenbrock · Hermann Kohlstedt　编]
    #v(0.9em)
    #text(size: 13.2pt, fill: accent2, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.8cm, dy: -1.55cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #set text(size: 8.3pt, fill: luma(90))
    原著由 Springer 于 2024 年出版（Springer Series on Bio- and Neurosystems 第 16 卷）\
    原作以 CC BY 4.0 许可开放获取；本中文译本依同一许可发布
  ])
]

// ---------- 版权页 ----------
#let imprint-page() = page(numbering: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(0.55cm)
  #align(center)[
    #text(size: 21pt, weight: "bold", fill: accent)[仿生信息通路：从神经科学到神经电子学]
    #v(0.42em)
    #text(size: 11.5pt, fill: luma(55))[Martin Ziegler · Thomas Mussenbrock · Hermann Kohlstedt　编]
    #v(0.26em)
    #text(size: 11.5pt)[坟头草　译]
    #v(0.3em)
    #text(size: 9.8pt, font: "Times New Roman", style: "italic", fill: luma(70))[
      Bio-Inspired Information Pathways: From Neuroscience to Neurotronics
    ]
  ]
  #v(0.9cm)
  #block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #set text(size: 9.2pt, fill: luma(48))
    本书围绕神经系统的信息通路及其对未来计算架构的启示展开，汇集了从忆阻材料、器件物理、集成工艺到神经形态电路、仿生传感、脉冲耦合振荡器与海马学习行为仿真的跨学科研究成果。全书共十七章，依次讨论物质与心智、氧化还原忆阻器、浮栅晶体管与金属氧化物忆阻器件、原位与非原位透射电镜表征、银基细丝器件建模、CMOS 集成、波数字计算、纳米粒子网络、光催化沉积、智能传感器阵列、声学传感、知觉决策电路、箱水母神经模式识别、高能效神经元、振荡器同步以及海马学习行为模拟。
  ]
  #v(0.72cm)
  #block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
    #set text(size: 8.5pt, fill: luma(72))
    *原著信息*：M. Ziegler, T. Mussenbrock, H. Kohlstedt (eds.), *Bio-Inspired Information Pathways: From Neuroscience to Neurotronics*, Springer Series on Bio- and Neurosystems 16, Springer, Cham, 2024. ISBN 978-3-031-36704-5, ISBN 978-3-031-36705-2 (eBook). DOI: 10.1007/978-3-031-36705-2.\
    *开放获取许可*：Creative Commons Attribution 4.0 International (CC BY 4.0)，https://creativecommons.org/licenses/by/4.0/。\
    *中文翻译*：坟头草。本译本依 CC BY 4.0 许可发布；原著所有权利归原作者与出版者所有。
  ]
]

// ---------- 目录前标题 ----------
#let toc-head = {
  align(center)[
    #set par(first-line-indent: 0pt)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
  ]
}
