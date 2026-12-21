// ============================================================
//  《计算生理学：Simula 暑期学校 2023 学生报告》中文译本版式
//  Kimberly J. McCabe (ed.), Computational Physiology:
//  Simula Summer School 2023 – Student Reports
//  Simula SpringerBriefs on Computing 17, Springer 2024 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#1d4e6b")
#let accent2 = rgb("#2f7d73")
#let ink-soft = luma(75)
#let box-bg = rgb("#f3f7f9")
#let line-soft = luma(190)

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)

// ---------- 编号公式 ----------
#let eq(n, body, above: 0.6em, below: 0.6em) = block(
  width: 100%,
  breakable: false,
  above: above,
  below: below,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.5em,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#n)]),
  )
]

// 无编号行间公式
#let eqn(body, above: 0.5em, below: 0.5em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------- 图注 ----------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.3pt, fill: luma(45))
    #text(weight: "bold")[图 #num]　#cap
  ]
]

// 整幅图（位图）
#let figimg(num, cap, src, width: 88%, above: 0.9em, below: 0.9em) = block(
  width: 100%,
  breakable: false,
  above: above,
  below: below,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.32em)
  #figcap(num, cap)
]

// 任意绘图块 + 图注（CeTZ 或自行拼装的多面板图）
#let figblock(num, cap, body, above: 0.9em, below: 0.9em) = block(
  width: 100%,
  breakable: false,
  above: above,
  below: below,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.32em)
  #figcap(num, cap)
]

// 多面板图中的一个面板：位图 + 子图注
#let panel(src, sub: none, img-w: 100%, sub-w: 96%) = block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: img-w, image(src, width: 100%)))
  #if sub != none {
    v(0.22em)
    align(center, block(width: sub-w)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 8.5pt, fill: luma(55))
      #sub
    ])
  }
]

// CuTZ 面板
#let cetzpanel(body, sub: none, sub-w: 96%) = block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
  #if sub != none {
    v(0.22em)
    align(center, block(width: sub-w)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 8.5pt, fill: luma(55))
      #sub
    ])
  }
]

// ---------- 表块 ----------
#let tab(num, cap, body, note: none, size: 8.8pt, above: 0.85em, below: 0.9em) = block(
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
  #v(0.35em)
  #align(center)[
    #set text(size: size)
    #body
  ]
  #if note != none [
    #v(0.25em)
    #block(width: 90%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.7em)
      #text(size: 8.2pt, fill: luma(70), note)
    ]
  ]
]

#let tline = table.hline(stroke: 0.75pt + accent)
#let tmid = table.hline(stroke: 0.45pt + luma(140))
#let tbot = table.hline(stroke: 0.75pt + accent)

// ---------- 列表 ----------
#let blist(items) = block(width: 100%, grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.map(it => ([•], it)).flatten(),
))

#let nlist(items) = block(width: 100%, grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten(),
))

// ---------- 参考文献（grid，[n] 与正文引用一致） ----------
#let reflist(items, size: 9.0pt) = block(width: 100%, above: 0.4em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.26em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (
      text(size: size, fill: luma(60))[[#(i + 1)]],
      text(font: ("Times New Roman", "Noto Serif SC"), size: size, it),
    )).flatten(),
  )
]

// ---------- 页面容器 ----------
#let book(body) = {
  set document(title: "计算生理学：Simula 暑期学校 2023 学生报告", author: "坟头草 译（原著 Kimberly J. McCabe 编）")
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
    block(above: 0.25em, below: 1.05em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #text(size: 17.5pt, fill: accent, it.body)
      #v(0.32em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 13.0pt, fill: accent, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.38em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 11.2pt, fill: accent2, it.body)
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
  #place(top + left, rect(width: 100%, height: 13.4cm, fill: accent, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.36cm, fill: accent2, stroke: none))
  // 装饰性神经网络/胶质细胞连接线条
  #place(top + left, dx: 10.6cm, dy: 1.5cm, canvas({
    import draw: *
    let pts = ((0,0),(1.3,-0.9),(2.6,0.2),(3.9,-0.6),(5.2,0.3),(6.4,-0.4))
    for i in range(pts.len()-1) {
      line(pts.at(i), pts.at(i+1), stroke: (paint: rgb("#73b7ad"), thickness: 0.8pt))
    }
    for p in pts {
      circle(p, radius: 0.08, fill: rgb("#f2c078"), stroke: none)
    }
  }))
  #place(top + left, dx: 1.85cm, dy: 1.5cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 8.4pt, fill: rgb("#cfe3e9"), font: "Times New Roman")[
      SIMULA SPRINGERBRIEFS ON COMPUTING · VOL. 17\
      REPORTS ON COMPUTATIONAL PHYSIOLOGY
    ]
  ])
  #place(top + left, dx: 1.85cm, dy: 3.7cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.44em)
    #set text(fill: white, font: ("Noto Serif SC", "Times New Roman"))
    #text(size: 42pt, weight: "bold")[计算生理学]
    #v(0.5em)
    #text(size: 19pt, fill: rgb("#d6e9ee"))[Simula 暑期学校 2023 学生报告]
    #v(0.8em)
    #text(size: 10.6pt, fill: rgb("#a9cfd8"), font: "Times New Roman", style: "italic")[
      Computational Physiology: Simula Summer School 2023 – Student Reports
    ]
    #v(0.9em)
    #line(length: 28%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.85cm, dy: 14.1cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 12.5pt, weight: "bold", fill: accent)[Kimberly J. McCabe　编]
    #v(0.95em)
    #text(size: 13.5pt, fill: accent2, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.85cm, dy: -1.6cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #set text(size: 8.4pt, fill: luma(90))
    原著由 Springer 于 2024 年出版（Simula SpringerBriefs on Computing 第 17 卷）\
    原作以 CC BY 4.0 许可开放获取；本中文译本依同一许可发布
  ])
]

// ---------- 版权页 ----------
#let imprint-page() = page(numbering: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(0.6cm)
  #align(center)[
    #text(size: 22pt, weight: "bold", fill: accent)[计算生理学]
    #v(0.4em)
    #text(size: 12.5pt)[Simula 暑期学校 2023 学生报告]
    #v(0.35em)
    #text(size: 10pt, font: "Times New Roman", style: "italic", fill: luma(70))[
      Computational Physiology: Simula Summer School 2023 – Student Reports
    ]
  ]
  #v(0.8em)
  #align(center)[
    #text(size: 11pt)[Kimberly J. McCabe　编]\
    #v(0.25em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(1.0cm)
  #block(width: 86%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #set text(size: 9.0pt, fill: luma(55))
    本书汇集了 2023 年 Simula 计算生理学暑期学校的七篇学生研究报告，内容涵盖星形胶质细胞膜特性与脑组织微观流体流动、有髓与无髓轴突束中的触突耦合、心脏缺血几何增强与心律失常风险分层、经心电图的胎儿缺血无创检测、胰腺 β 细胞网络的重构、心肌机械—电反馈对药物与牵张致心律失常的影响，以及脑动脉瘤破裂状态预测中的血流动力学应力建模假设。每章均附有独立参考文献。
  ]
  #v(0.7cm)
  #block(width: 86%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
    #set text(size: 8.5pt, fill: luma(75))
    *原著信息*：Kimberly J. McCabe (ed.), *Computational Physiology: Simula Summer School 2023 – Student Reports*, Simula SpringerBriefs on Computing 17, Springer, Cham, 2024. ISBN 978-3-031-53144-6, ISBN 978-3-031-53145-3 (eBook). DOI: 10.1007/978-3-031-53145-3.\
    *开放获取许可*：Creative Commons Attribution 4.0 International (CC BY 4.0)，http://creativecommons.org/licenses/by/4.0/。\
    *中文翻译*：坟头草。本译本依 CC BY 4.0 许可发布；原著所有权利归原作者与出版者所有。
  ]
]

// ---------- 封面后目录前的小标题（不进目录） ----------
#let toc-head = {
  align(center)[
    #set par(first-line-indent: 0pt)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
  ]
}
