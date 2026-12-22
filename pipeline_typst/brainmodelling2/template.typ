// ============================================================
//  《人脑的数学建模 II：从类淋巴系统到深度学习》中文译本
//  Mathematical Modelling of the Human Brain II:
//  From Glymphatics to Deep Learning
//  J. S. Dokken, K.-A. Mardal, M. E. Rognes,
//  L. M. Valnes, V. Vinje (eds.) · Springer 2026
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#1c4f6e")
#let c-main-d = rgb("#12364f")
#let c-accent = rgb("#2b8a7e")
#let c-accent-l = rgb("#eaf4f2")
#let c-amber = rgb("#b06a1f")
#let c-amber-l = rgb("#fbf4e8")
#let c-soft = rgb("#edf3f6")
#let c-soft2 = rgb("#f7fafb")
#let c-line = rgb("#b9ccd6")
#let c-ink = luma(24)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.05cm, top: 2.15cm, bottom: 1.9cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.4pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[人脑的数学建模 II：从类淋巴系统到深度学习　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.3pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.78em,
          first-line-indent: (amount: 2em, all: true))
  set heading(outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.9cm, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #line(length: 100%, stroke: 2pt + c-main)
      #v(0.55em)
      #text(size: 21.5pt, fill: c-main-d, it.body)
      #v(0.45em)
      #line(length: 28%, stroke: 1.1pt + c-accent)
    ]
  }
  // 二级标题：节 / 参考文献
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 14.2pt, fill: c-main-d, it.body)
    #v(0.2em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.38em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.9pt, fill: c-main, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.8pt)
  show raw.where(block: true): it => block(
    width: 100%, fill: luma(246), stroke: 0.5pt + luma(220),
    inset: (x: 8pt, y: 6pt), radius: 2pt, breakable: true, above: 0.7em, below: 0.7em
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.56em)
    #set text(font: ("Consolas", "Noto Sans SC"), size: 8.0pt)
    #it
  ]
  body
}

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（紧边界裁剪）
#let figimg(num, cap, src, width: 80%, above: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.3em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图或任意绘图块
#let figcetz(num, cap, body, width: 88%, above: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.32em)
  #figcap(num, cap)
]

// 以表格/文字排版重绘的图
#let figt(num, cap, body, above: 0.8em, breakable: false) = block(
  width: 100%, breakable: breakable, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.28em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let tab(num, cap, body, note: none, size: 8.8pt) = block(
  width: 100%, breakable: false, above: 0.85em, below: 0.9em
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
    ]
  ]
  #v(0.35em)
  #align(center)[
    #set text(size: size)
    #body
  ]
  #if note != none [
    #v(0.25em)
    #block(width: 92%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
      #text(size: 8.0pt, fill: luma(70), note)
    ]
  ]
]

// 三线表辅助线
#let tline = table.hline(stroke: 0.7pt + c-main-d)
#let tmid = table.hline(stroke: 0.45pt + luma(130))
#let tbot = table.hline(stroke: 0.7pt + c-main-d)

// ---------------- 公式块 ----------------
#let eq(n, body, above: 0.55em, below: 0.55em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.4em,
    align: (center + horizon, right + horizon),
    body,
    text(size: 9.6pt)[(#n)]
  )
]

// 无编号行间公式
#let eqn(body, above: 0.45em, below: 0.45em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------------- 提示 / 说明框 ----------------
#let notebox(body) = block(
  width: 100%, breakable: true, above: 0.75em, below: 0.75em,
  stroke: 0.6pt + c-line, fill: c-soft2,
  inset: (x: 10pt, y: 7pt), radius: 2pt
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.6pt)
  #body
]

#let keybox(title, body) = block(
  width: 100%, breakable: false, above: 0.75em, below: 0.8em,
  fill: c-accent-l, stroke: (left: 2.4pt + c-accent),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt), radius: 2pt
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.6pt)
  #text(weight: "bold", fill: c-main-d)[#title]
  #v(0.25em)
  #body
]

// ---------------- 列表 ----------------
#let glist(..items, marker: "•") = block(width: 100%, grid(
  columns: (1.15em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glistx(items, start: 1) = block(width: 100%, grid(
  columns: (1.5em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + start).], it)).flatten()
))
#let glistm(pairs) = block(width: 100%, grid(
  columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..pairs.map(((m, it)) => (text(fill: c-main-d)[#m], it)).flatten()
))

// ---------------- 参考文献 ----------------
// items 为字符串或内容；每章一个 grid 列表
#let reflist(items, size: 8.9pt) = block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #grid(
    columns: (1.05em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    row-gutter: 0.3em,
    ..items.map(it => (text(size: 7.6pt, fill: c-accent)[▸], text(size: size, it))).flatten()
  )
]

// 小号注释段落
#let smalltext(body) = block(width: 100%)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.78em, spacing: 0.6em)
  #set text(size: 9.4pt)
  #body
]

// ---------------- 封面 / 扉页 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#eef4f7"), stroke: none))
  #place(top + left, rect(width: 100%, height: 13.2cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.38cm, fill: c-accent, stroke: none))
  // 装饰性神经纤维/网络线条
  #place(top + left, dx: 11.2cm, dy: 1.4cm, canvas({
    import draw: *
    let pts = ((0,0),(1.4,-0.75),(2.7,0.15),(4.1,-0.55),(5.4,0.25),(6.6,-0.35))
    for i in range(pts.len()-1) {
      line(pts.at(i), pts.at(i+1), stroke: (paint: rgb("#5fb3a6"), thickness: 0.8pt))
    }
    for p in pts {
      circle(p, radius: 0.075, fill: rgb("#f2c078"), stroke: none)
    }
  }))
  #place(top + left, dx: 1.9cm, dy: 1.55cm, box(width: 14cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #text(size: 8.4pt, fill: rgb("#cfe3e9"), font: "Times New Roman")[
      SIMULA SPRINGERBRIEFS ON COMPUTING · VOLUME 18
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 3.7cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.44em)
    #text(size: 36pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[人脑的数学建模 II]
    #v(0.55em)
    #text(size: 17pt, fill: rgb("#d6e9ee"), font: ("Noto Serif SC", "Times New Roman"))[从类淋巴系统到深度学习]
    #v(0.7em)
    #text(size: 10.5pt, fill: rgb("#a9cfd8"), font: "Times New Roman", style: "italic")[
      Mathematical Modelling of the Human Brain II: From Glymphatics to Deep Learning
    ]
    #v(0.9em)
    #line(length: 26%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.9cm, dy: 13.9cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 12pt, weight: "bold", fill: c-main-d)[Jørgen S. Dokken　Kent-Andre Mardal　Marie E. Rognes]
    #v(0.2em)
    #text(size: 12pt, weight: "bold", fill: c-main-d)[Lars Magnus Valnes　Vegard Vinje　编]
    #v(0.95em)
    #text(size: 13pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.6cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.4pt, fill: luma(90))[
      原著由 Springer（Simula SpringerBriefs on Computing 第 18 卷）于 2026 年出版，开放获取\
      原作以 CC BY-NC-ND 4.0 许可发布；本译本供学习研究使用，署名原作者与译者
    ]
  ])
]

// 扉页题记 / 版权信息
#let imprint-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.2cm)
  #align(center)[
    #text(size: 24pt, weight: "bold", fill: c-main-d)[人脑的数学建模 II]
    #v(0.5em)
    #text(size: 13pt)[从类淋巴系统到深度学习]
    #v(0.4em)
    #text(size: 10.5pt, font: "Times New Roman", style: "italic", fill: luma(70))[
      Mathematical Modelling of the Human Brain II: From Glymphatics to Deep Learning
    ]
  ]
  #v(1.2em)
  #align(center)[
    #text(size: 11pt)[Jørgen S. Dokken、Kent-Andre Mardal、Marie E. Rognes、]\
    #text(size: 11pt)[Lars Magnus Valnes、Vegard Vinje　编]
    #v(0.4em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(1.4cm)
  #block(width: 82%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
    #set text(size: 9.2pt, fill: luma(55))
      本书是《人脑的数学建模：从磁共振图像到有限元模拟》的续篇，由 10 篇相对独立而又相互呼应的短章组成，介绍从脑生理到脑物理、颅内区室网格生成、脑脊液有限元模拟、流固耦合、对比增强磁共振示踪剂定量、卷积神经网络预测、物理信息神经网络与反问题参数估计、双区室输运模型、PDE 约束优化速度场识别，以及神经退行性疾病网络模型的数学与计算方法。
  ]
  #v(1.0cm)
  #block(width: 82%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #set text(size: 8.6pt, fill: luma(75))
      原著信息：J. S. Dokken, K.-A. Mardal, M. E. Rognes, L. M. Valnes, V. Vinje (eds.), *Mathematical Modelling of the Human Brain II: From Glymphatics to Deep Learning*, Simula SpringerBriefs on Computing 18, Springer, Cham, 2026. DOI: 10.1007/978-3-032-00679-0.\
      开放获取许可：Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)。\
      中文翻译：坟头草。译文仅供学习与研究使用；原文所有权利归原作者与出版者所有。
  ]
]

// 前置部分标题（不进目录）
#let fmhead(title) = block(above: 1.4cm, below: 1.0em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(size: 18pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#title]
  ]
  #v(1.0em)
]

// 目录页
#let toc-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[#text(size: 19pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[目　录]]
    #v(0.9em)
    #show outline.entry: set text(size: 10pt)
    #outline(title: none, depth: 2, indent: auto)
  ]
}
