// ============================================================
//  《患者安全与临床风险管理教科书》中文译本
//  Textbook of Patient Safety and Clinical Risk Management
//  Liam Donaldson, Walter Ricciardi, Susan Sheridan, Riccardo Tartaglia (eds.)
//  Springer, 2021（CC BY 4.0）
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-main = rgb("#1f4e5f")
#let c-main-d = rgb("#143a47")
#let c-accent = rgb("#2e7d6b")
#let c-accent-l = rgb("#eaf4f1")
#let c-amber = rgb("#b5651d")
#let c-amber-l = rgb("#fbf3e7")
#let c-soft = rgb("#edf4f6")
#let c-soft2 = rgb("#f6fafb")
#let c-line = rgb("#b8cdd4")
#let c-ink = luma(24)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 7.8pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[患者安全与临床风险管理教科书　·　坟头草译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：部分扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 5.2cm, below: 2em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #align(center)[
        #line(length: 30%, stroke: 1.4pt + c-accent)
        #v(0.8em)
        #text(size: 24pt, weight: "bold", fill: c-main-d, it.body)
        #v(0.7em)
        #line(length: 22%, stroke: 0.8pt + c-line)
      ]
    ]
  }
  // 二级标题：章
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(above: 1.0em, below: 1.35em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #line(length: 100%, stroke: 1.6pt + c-main)
      #v(0.72em)
      #text(size: 18pt, weight: "bold", fill: c-main-d, it.body)
      #v(0.55em)
      #line(length: 34%, stroke: 0.9pt + c-accent)
    ]
  }
  // 三级标题：节
  show heading.where(level: 3): it => block(above: 1.35em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 13.4pt, weight: "bold", fill: c-main, it.body)
    #v(0.16em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 四级标题：小节
  show heading.where(level: 4): it => block(above: 1.0em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
    #text(size: 11.4pt, weight: "bold", fill: c-accent, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  body
}

// 带编号的行间公式
#let eqn(num, body) = block(width: 100%, above: 0.62em, below: 0.62em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(columns: (1fr, 3.0em), align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: luma(80))[#("(" + str(num) + ")")]))
]

// 图注：88% 宽、两端对齐、行距 0.72em
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（紧边界裁剪）
#let figr(num, cap, src, width: 86%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(if src.starts-with("../") { src.slice(3) } else if src.starts-with("/") { src.slice(1) } else { src }, width: 100%)))
  #v(0.32em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图
#let figcetz(num, cap, body, width: 86%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.32em)
  #figcap(num, cap)
]

// 表题（置于表格上方，88% 宽）
#let tabcap(num, cap) = block(width: 100%, above: 0.95em, below: 0.38em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
    ]
  ]
]

// 表格通用样式
#let tstyle = (
  stroke: (x, y) => (
    top: if y == 0 { 1pt + c-main } else { 0.35pt + luma(200) },
    bottom: if y == 0 { 0.7pt + c-main } else { 0.35pt + luma(200) },
    left: none, right: none,
  ),
  inset: (x: 4pt, y: 3.1pt),
)

#let tabhead(x) = table.cell(fill: c-soft, text(weight: "bold", size: 8.3pt, fill: c-main-d, x))
#let tabcell(x, size: 8.1pt) = text(size: size, x)
#let tabnote(body) = block(width: 96%, above: 0.22em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// 表格封装：标题 + 表格 + 表注
#let tab(num, cap, cols, body, note: none, size: 8.1pt, widths: auto, talign: left) = {
  block(width: 100%, breakable: false)[
    #set par(first-line-indent: 0pt, justify: false)
    #tabcap(num, cap)
    #block(width: 100%, breakable: false, above: 0.1em, below: 0.4em)[
      #align(center, table(
        columns: if widths == auto { cols } else { widths },
        align: if talign == left { (x, y) => left + horizon } else { talign },
        stroke: (x, y) => (
          top: if y == 0 { 1pt + c-main } else { 0.35pt + luma(200) },
          bottom: if y == 0 { 0.7pt + c-main } else { 0.35pt + luma(200) },
          left: none, right: none,
        ),
        inset: (x: 4pt, y: 3pt),
        ..body
      ))
    ]
    #if note != none { tabnote(note) }
  ]
}

// 缩进列表（逐行 grid 后纵向堆叠，确保行高随内容自适应）
#let glist(..items, marker: "•") = stack(
  dir: ttb, spacing: 0.42em,
  ..items.pos().map(it => grid(
    columns: (1.2em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    text(fill: c-accent)[#marker], it
  ))
)
#let glistx(items, markers: none) = stack(
  dir: ttb, spacing: 0.42em,
  ..items.enumerate().map(((i, it)) => grid(
    columns: (1.6em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    text(fill: c-main-d)[#if markers == none { (i+1) } else { markers.at(i) }], it
  ))
)
#let glistmark(pairs) = stack(
  dir: ttb, spacing: 0.42em,
  ..pairs.map(((m, it)) => grid(
    columns: (1.6em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    text(fill: c-main-d)[#m], it
  ))
)

// 参考文献条目（逐条堆叠，避免行高重叠）
#let rlist(items) = stack(
  dir: ttb, spacing: 0.42em,
  ..items.enumerate().map(((i, it)) => grid(
    columns: (1.9em, 1fr), column-gutter: 0.35em,
    align: (right + top, left + top),
    text(size: 9.0pt)[#[#(i+1)]], text(size: 9.3pt, it)
  ))
)
#let reflist(items) = {
  block(above: 1.1em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 12.6pt, weight: "bold", fill: c-main)[参考文献]
    #v(0.25em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  stack(
    dir: ttb, spacing: 0.3em,
    ..items.enumerate().map(((i, it)) => grid(
      columns: (2.0em, 1fr), column-gutter: 0.35em,
      align: (right + top, left + top),
      text(size: 9.0pt)[#[#(i+1)]],
      text(size: 9.3pt, it)
    ))
  )
}


// 引文块
#let quote-block(body) = block(
  width: 92%, breakable: false, above: 0.75em, below: 0.85em,
  inset: (left: 12pt, right: 10pt), stroke: (left: 1.8pt + c-line),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.6pt)
  #body
]

// 案例框
#let casebox(title, body) = block(
  width: 100%, breakable: true, above: 1.0em, below: 0.95em,
  stroke: (left: 2.4pt + c-amber), fill: c-amber-l,
  inset: (left: 12pt, right: 10pt, top: 9pt, bottom: 9pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #set text(size: 9.7pt)
  #text(weight: "bold", size: 10.2pt, fill: c-amber)[#title]
  #v(0.3em)
  #body
]

// 提示框
#let keybox(title, body) = block(
  width: 100%, breakable: false, above: 0.85em, below: 0.85em,
  fill: c-accent-l, stroke: (left: 2.2pt + c-accent), inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.4pt)
  #if title != none [ #text(weight: "bold", fill: c-main-d)[#title] #v(0.2em) ]
  #body
]

// 封面
#let cover-page() = page(margin: 0cm, numbering: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 13.6cm, fill: c-main-d, stroke: none))
  #place(top + left, dx: 0cm, dy: 0cm, rect(width: 100%, height: 0.5cm, fill: c-accent, stroke: none))
  #place(top + left, dx: 1.8cm, dy: 2.1cm, box(width: 14.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.3em)
    #text(size: 8.5pt, fill: rgb("#c8dde4"), font: "Times New Roman")[SPRINGER　·　开放获取（CC BY 4.0）]
  ])
  #place(top + left, dx: 1.8cm, dy: 4.4cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.48em)
    #text(size: 28.5pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[患者安全与临床风险管理教科书]
    #v(0.65em)
    #text(size: 13.5pt, fill: rgb("#d9ebef"))[Textbook of Patient Safety and Clinical Risk Management]
    #v(0.85em)
    #line(length: 28%, stroke: 1.2pt + rgb("#7fbfb0"))
    #v(0.7em)
    #text(size: 10.2pt, fill: rgb("#cfe3e8"))[
      利亚姆·唐纳森　沃尔特·里恰尔迪\
      苏珊·谢里登　里卡多·塔尔塔利亚　主编
    ]
  ])
  #place(top + left, dx: 1.8cm, dy: 15.0cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 13.5pt, weight: "bold", fill: c-main-d)[利亚姆·唐纳森　沃尔特·里恰尔迪\
      苏珊·谢里登　里卡多·塔尔塔利亚　主编]
    #v(0.5em)
    #text(size: 9.5pt, fill: luma(80), font: "Times New Roman")[
      Liam Donaldson · Walter Ricciardi · Susan Sheridan · Riccardo Tartaglia (Eds.)
    ]
    #v(1.4em)
    #text(size: 12pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.8cm, dy: -1.7cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.4pt, fill: luma(105))[
      原书 Springer 2021 年版（CC BY 4.0）中文全译本\
      本译本依 CC BY 4.0 许可发布，署名原作者与译者
    ]
  ])
]

#let title-page() = page(numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.6cm)
  #align(center)[
    #text(size: 22pt, weight: "bold", fill: c-main-d)[患者安全与临床风险管理教科书]
    #v(0.8em)
    #text(size: 10.8pt, font: "Times New Roman", style: "italic")[
      Textbook of Patient Safety and Clinical Risk Management
    ]
    #v(1.8em)
    #text(size: 11.5pt)[利亚姆·唐纳森（Liam Donaldson）\
      沃尔特·里恰尔迪（Walter Ricciardi）\
      苏珊·谢里登（Susan Sheridan）\
      里卡多·塔尔塔利亚（Riccardo Tartaglia）　主编]
    #v(0.6em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(3.0cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(75))[
        原书：Liam Donaldson, Walter Ricciardi, Susan Sheridan, and Riccardo Tartaglia (eds.), *Textbook of Patient Safety and Clinical Risk Management*, Cham: Springer, 2021, https://doi.org/10.1007/978-3-030-59403-9。\
        原书依 Creative Commons Attribution 4.0 International（CC BY 4.0）许可出版；本中文译本为开放获取翻译，署名原作者与译者，并依同一许可发布。
      ]
    ]
  ]
]

#let toc-page() = {
  set page(numbering: "i")
  counter(page).update(1)
  block(above: 0.4em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #text(size: 20pt, weight: "bold", fill: c-main-d)[目　　录]
    ]
  ]
  outline(title: none, depth: 3, indent: 1.1em)
}

// 部分扉页（不进目录正文，但可作一级标题；由 main 调用）
#let partpage(title, sub: none) = page[
  #set par(first-line-indent: 0pt)
  #v(7.0cm)
  #align(center)[
    #text(size: 24pt, weight: "bold", fill: c-main-d)[#title]
    #if sub != none {
      v(0.7em)
      text(size: 11pt, fill: luma(100))[#sub]
    }
  ]
]
