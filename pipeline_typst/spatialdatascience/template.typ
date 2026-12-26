// ============================================================
// 《空间数据科学：基于 R 的应用》中文译本版式
// Spatial Data Science: With Applications in R
// Edzer Pebesma & Roger Bivand, Chapman and Hall/CRC, 2023
// 中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "cetz_figs.typ": *

#let c-main = rgb("#1f4e5f")
#let c-main-d = rgb("#143a47")
#let c-accent = rgb("#2e7d6b")
#let c-accent-l = rgb("#eaf4f1")
#let c-amber = rgb("#b5651d")
#let c-amber-l = rgb("#fbf3e7")
#let c-soft = rgb("#edf4f6")
#let c-soft2 = rgb("#f6fafb")
#let c-code-bg = rgb("#f5f7f8")
#let c-line = rgb("#b8cdd4")
#let c-ink = luma(24)

#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.1cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[空间数据科学：基于 R 的应用　·　坟头草译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.82em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false)

  // 一级标题：章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.6em, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #line(length: 100%, stroke: 1.6pt + c-main)
      #v(0.65em)
      #text(size: 18pt, weight: "bold", fill: c-main-d, it.body)
      #v(0.5em)
      #line(length: 34%, stroke: 0.9pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 13.4pt, weight: "bold", fill: c-main, it.body)
    #v(0.15em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
    #text(size: 11.4pt, weight: "bold", fill: c-accent, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
    #text(size: 10.6pt, weight: "bold", fill: c-main-d, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  body
}

// 行间公式（编号）
#let eqn(num, body) = block(width: 100%, above: 0.62em, below: 0.62em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(columns: (1fr, 3.2em), align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: luma(80))[#("(" + num + ")")]))
]

// 图注：88% 宽、两端对齐、行距 0.72em（最后一行左对齐）
#let figcap(num, cap) = block(width: 100%, above: 0em, below: 0em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #pad(left: 6%, right: 6%)[
    #align(left)[
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
    ]
  ]
]

// 位图插图（紧边界裁剪）
#let figr(num, cap, src, width: 86%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.85em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.32em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图
#let figcetz(num, cap, body, width: 86%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.85em)[
  #set par(first-line-indent: 0pt, justify: false)
  #let orig = (
    "2.1": "figures/fig_2_1.png",
    "2.3": "figures/fig_2_3.png",
    "3.1": "figures/fig_3_1.png",
    "5.3": "figures/fig_5_3.png",
    "7.1": "figures/fig_7_1.png",
  )
  #align(center, box(width: width, if num in orig { image(orig.at(num), width: 100%) } else { body }))
  #v(0.32em)
  #figcap(num, cap)
]

// 表题（置于表格上方，88% 宽，最后一行左对齐）
#let tabcap(num, cap) = block(width: 100%, above: 0.9em, below: 0.35em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #pad(left: 6%, right: 6%)[
    #align(left)[
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
    ]
  ]
]

// 代码块
#let codeblock(code, size: 7.4pt) = block(
  width: 100%, breakable: true, above: 0.5em, below: 0.65em,
  fill: c-code-bg, stroke: (left: 2pt + c-line), inset: (left: 8pt, right: 6pt, top: 5.5pt, bottom: 5.5pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.52em)
  #set text(font: ("Consolas", "DejaVu Sans Mono", "Noto Sans SC"), size: size, fill: luma(30))
  #raw(code, block: true, lang: "r")
]

// R 输出块
#let outblock(code) = block(
  width: 100%, breakable: true, above: 0.45em, below: 0.65em,
  fill: rgb("#f0f1f2"), stroke: (left: 2pt + luma(180)), inset: (left: 8pt, right: 6pt, top: 5pt, bottom: 5pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.52em)
  #set text(font: ("Consolas", "DejaVu Sans Mono", "Noto Sans SC"), size: 7.2pt, fill: luma(65))
  #raw(code, block: true)
]

// 列表（grid 两列）
#let glist(..items) = block(width: 100%, above: 0.42em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
  #grid(
    columns: (1.1em, 1fr), column-gutter: 0.42em, row-gutter: 0.42em,
    align: (left + top, left + top),
    ..items.pos().map(it => (text(fill: c-accent)[•], it)).flatten()
  )
]
#let glistx(items) = block(width: 100%, above: 0.42em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
  #grid(
    columns: (1.55em, 1fr), column-gutter: 0.42em, row-gutter: 0.42em,
    align: (left + top, left + top),
    ..items.enumerate().map(((i, it)) => (text(fill: c-main-d)[#(i+1)], it)).flatten()
  )
]
#let glistn(items) = block(width: 100%, above: 0.42em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
  #grid(
    columns: (1.55em, 1fr), column-gutter: 0.42em, row-gutter: 0.42em,
    align: (left + top, left + top),
    ..items.enumerate().map(((i, it)) => (text(fill: c-main-d)[#(i+1)], it)).flatten()
  )
]

// 引文块
#let blockquote(body) = block(
  width: 94%, above: 0.75em, below: 0.75em,
  stroke: (left: 2pt + c-line), inset: (left: 12pt, right: 8pt, top: 4pt, bottom: 4pt),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.4pt, fill: luma(55))
  #body
]

// 数据表
#let tab(body, cols: auto, widths: auto, cap: none, align: left) = {
  if cap != none { tabcap("", cap) }
  block(width: 100%, breakable: false, above: 0.35em, below: 0.65em)[
    #set par(first-line-indent: 0pt, justify: false)
    #set text(size: 8.4pt)
    #align(center, table(
      columns: if widths != auto { widths } else { cols },
      align: if align == left { (x, y) => left + horizon } else { align },
      stroke: (x, y) => (
        top: if y == 0 { 1pt + c-main } else { 0.35pt + luma(200) },
        bottom: if y == 0 { 0.7pt + c-main } else { 0.35pt + luma(200) },
        left: none, right: none,
      ),
      inset: (x: 4pt, y: 3pt),
      ..body
    ))
  ]
}

// 数据表（自动生成调用）
#let maketable(cols, cells) = block(width: 100%, breakable: false, above: 0.35em, below: 0.65em)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(size: 8.4pt)
  #align(center, table(
    columns: cols,
    align: (x, y) => left + horizon,
    stroke: (x, y) => (
      top: if y == 0 { 1pt + c-main } else { 0.35pt + luma(200) },
      bottom: if y == 0 { 0.7pt + c-main } else { 0.35pt + luma(200) },
      left: none, right: none,
    ),
    inset: (x: 4pt, y: 3pt),
    ..cells
  ))
]

// 参考文献
#let refletter(l) = block(above: 0.85em, below: 0.25em, width: 100%)[
  #set par(first-line-indent: 0pt)
  #text(size: 11pt, weight: "bold", fill: c-main)[#l]
  #h(0.4em)
  #line(length: 62%, stroke: 0.5pt + c-line)
]
#let refitem(body) = block(width: 100%, above: 1.0em, below: 0.9em, breakable: true)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #set text(size: 9.1pt)
  #block(width: 100%, inset: (left: 1.1em, right: 0pt))[
    #set par(first-line-indent: 0pt, hanging-indent: 1.1em)
    #body
  ]
]

// 封面
#let cover-page() = page(margin: 0cm, numbering: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 14.2cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.45cm, fill: c-accent, stroke: none))
  #place(top + left, dx: 1.8cm, dy: 2.1cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.3em)
    #text(size: 8.6pt, fill: rgb("#c8dde4"), font: "Times New Roman")[CHAPMAN & HALL/CRC　·　数据科学]
  ])
  #place(top + left, dx: 1.8cm, dy: 4.4cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 29pt, weight: "bold", fill: white, font: ("Noto Sans SC", "Times New Roman"))[空间数据科学]
    #v(0.55em)
    #text(size: 17pt, weight: "bold", fill: rgb("#d9ebef"), font: ("Noto Sans SC", "Times New Roman"))[基于 R 的应用]
    #v(0.8em)
    #text(size: 12.2pt, fill: rgb("#cfe3e8"), font: "Times New Roman")[Spatial Data Science: With Applications in R]
    #v(0.8em)
    #line(length: 30%, stroke: 1.2pt + rgb("#7fbfb0"))
    #v(0.65em)
    #text(size: 10.4pt, fill: rgb("#cfe3e8"))[埃德泽·佩贝斯马　罗杰·比万德　著]
  ])
  #place(top + left, dx: 1.8cm, dy: 15.2cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 12pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.8cm, dy: -1.7cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.4pt, fill: luma(105))[
      原书 Chapman and Hall/CRC 2023 年第 1 版（在线更新版）全文中译\
      含 17 章、3 个附录及参考文献；原书在线版：https://r-spatial.org/book/
    ]
  ])
]

#let title-page() = page(numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.6cm)
  #align(center)[
    #text(size: 22pt, weight: "bold", fill: c-main-d)[空间数据科学]
    #v(0.4em)
    #text(size: 15pt, weight: "bold", fill: c-main)[基于 R 的应用]
    #v(0.8em)
    #text(size: 10.8pt, font: "Times New Roman", style: "italic")[Spatial Data Science: With Applications in R]
    #v(1.7em)
    #text(size: 11.5pt)[埃德泽·佩贝斯马（Edzer Pebesma）\
      罗杰·比万德（Roger Bivand）　著]
    #v(0.6em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(2.8cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(75))[
        原书：Edzer Pebesma and Roger Bivand, *Spatial Data Science: With Applications in R*, 1st ed., Boca Raton: Chapman and Hall/CRC, 2023, 314 pp., https://doi.org/10.1201/9780429459016。在线版：https://r-spatial.org/book/。封面原画：Allison Horst。本译本为学习研究用中文全译本。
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
  show outline.entry.where(level: 1): it => {
    v(0.35em, weak: true)
    strong(it)
  }
  show outline.entry.where(level: 2): it => {
    set text(size: 9.8pt)
    it
  }
  outline(title: none, depth: 2, indent: 1.05em)
}

#let partpage(num, title, sub: none, tail: none) = page(numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(6.8cm)
  #align(center)[
    #text(size: 12pt, fill: c-accent, weight: "bold")[#num]
    #v(0.7em)
    #text(size: 25pt, weight: "bold", fill: c-main-d)[#title]
    #if sub != none {
      v(0.8em)
      line(length: 24%, stroke: 0.8pt + c-line)
      v(0.8em)
      block(width: 76%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
        #set text(size: 9.8pt, fill: luma(85))
        #sub
      ]
    }
  ]
  #if tail != none {
    v(1.0em)
    align(center)[
      #block(width: 76%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
        #tail
      ]
    ]
  }
]
