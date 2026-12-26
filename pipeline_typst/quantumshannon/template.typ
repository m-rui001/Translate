// ============================================================
//  《从经典到量子香农理论》中文译本 —— 版式与组件
//  Mark M. Wilde, From Classical to Quantum Shannon Theory
//  2019, arXiv:1106.1445v8, CC BY-NC-SA 3.0
// ============================================================

#let book-accent = rgb("#1a4a6e")
#let book-accent2 = rgb("#28627f")
#let book-title = "从经典到量子香农理论"
#let book-title-en = "From Classical to Quantum Shannon Theory"

#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.0pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.4em)
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Times New Roman"))
  show math.equation.where(block: true): it => scale(x: 85%, reflow: true, it)
  show math.equation.where(block: false): set text(size: 9.0pt, top-edge: "bounds", bottom-edge: "bounds")
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.45em)
  show link: set text(fill: book-accent2)
  body
}

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(3.2cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 33pt, weight: "bold", fill: book-accent)[从经典到]
      #v(0.12em)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 33pt, weight: "bold", fill: book-accent)[量子香农理论]
      #v(0.8em)
      #line(length: 46%, stroke: 1.1pt + book-accent2)
      #v(0.8em)
      #text(font: "Times New Roman", size: 15pt, fill: luma(65))[From Classical to Quantum Shannon Theory]
    ]
    #v(3.2em)
    #align(center)[
      #text(size: 14pt, fill: luma(30))[Mark M. Wilde　著]
      #v(0.55em)
      #text(size: 12pt, fill: luma(60))[路易斯安那州立大学]
      #v(0.8em)
      #text(size: 13pt)[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 8.8pt, fill: luma(120))[2019 年版（arXiv:1106.1445v8）· 知识共享署名-非商业性使用-相同方式共享 3.0 许可]
    ]
  ]
}

// ---------- 版权页 ----------
#let copyright-page() = {
  page(numbering: none, margin: (x: 2.2cm, y: 2.2cm))[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
    #v(1.5cm)
    #text(size: 11pt, weight: "bold")[版权说明]
    #v(0.6em)
    #text(size: 9.6pt)[
      原书：*From Classical to Quantum Shannon Theory*，Mark M. Wilde 著，2019 年 7 月 16 日版（arXiv:1106.1445v8）。该书为作者所著 *Quantum Information Theory*（第 2 版，剑桥大学出版社）的预出版稿，作者以知识共享署名-非商业性使用-相同方式共享 3.0 未本地化版本（CC BY-NC-SA 3.0）许可发布。
    ]
    #v(0.5em)
    #text(size: 9.6pt)[
      本书中文译本依照同一许可发布，仅供学习、研究与教学之用。译本中的术语、公式编号、定理编号与图表编号均尽量忠实于原著。
    ]
    #v(0.5em)
    #text(size: 9.6pt)[译者：坟头草。]
    #v(0.5em)
    #text(size: 9.4pt, fill: luma(90))[许可协议摘要：http://creativecommons.org/licenses/by-nc-sa/3.0/]
    #v(2em)
    #text(size: 9pt, fill: luma(110))[本译本仅供学习交流，原文版权与著作权归 Mark M. Wilde 所有。]
  ]
}

// ---------- 标题样式 ----------
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(3.6cm)
  align(center, block(width: 86%)[
    #set par(justify: false, leading: 0.8em, first-line-indent: 0pt)
    #text(size: 22pt, weight: "bold", fill: book-accent, it.body)
    #v(0.6em)
    #line(length: 38%, stroke: 0.8pt + luma(160))
  ])
  v(1.4cm)
}
#show heading.where(level: 2): it => {
  pagebreak(weak: true)
  block(above: 1.1cm, below: 0.9cm, width: 100%)[
    #set par(justify: false, leading: 0.85em, first-line-indent: 0pt)
    #align(center)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 19pt, weight: "bold", it.body)
    ]
    #v(0.45em)
    #line(length: 100%, stroke: 0.5pt + luma(150))
  ]
}
#show heading.where(level: 3): it => block(above: 1.1em, below: 0.8em, width: 100%)[
  #set par(justify: false, leading: 0.8em, first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 13.3pt, weight: "bold", it.body)
  #v(0.25em)
  #line(length: 100%, stroke: 0.45pt + luma(185))
]
#show heading.where(level: 4): it => block(above: 0.95em, below: 0.8em, width: 100%)[
  #set par(justify: false, leading: 0.8em, first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 11.4pt, weight: "bold", it.body)
]
#show heading.where(level: 5): it => block(above: 0.8em, below: 0.8em, width: 100%)[
  #set par(justify: false, leading: 0.8em, first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 10.7pt, weight: "bold", fill: luma(50), it.body)
]

// ---------- 编号公式 ----------
#let eqn(num, body) = block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, 3.4em), column-gutter: 0.3em, align: (center + horizon, right + horizon),
    body, text(size: 9.2pt)[(#num)])
]
#let eqbody(body) = block(width: 100%, breakable: false, above: 0.55em, below: 0.55em)[
  #set par(first-line-indent: 0pt)
  #align(center, body)
]
#let eqmulti(num, body) = block(width: 100%, breakable: false, above: 0.55em, below: 0.55em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, 3.4em), column-gutter: 0.3em, align: (center + horizon, right + horizon),
    body, if num == "" { [] } else { text(size: 9.2pt)[(#num)] })
]

// ---------- 图 ----------
#let fig(num, caption, body) = block(width: 100%, breakable: false, above: 0.9em, below: 0.9em)[
  #set par(first-line-indent: 0pt)
  #align(center, body)
  #v(0.3em)
  #align(center, block(width: 90%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
    #set text(size: 9.2pt)
    #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.1pt)[图 #num]　#caption
  ])
]

// ---------- 表 ----------
#let tabcap(num, caption) = block(width: 88%, above: 0.5em, below: 0.45em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.2pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.1pt)[表 #num]　#caption
]
#let tbl(body) = block(width: 100%, breakable: false, above: 0.6em, below: 0.7em)[
  #set par(first-line-indent: 0pt)
  #align(center, body)
]

// ---------- 定理类环境 ----------
#let thmbox(kind, num, title, body) = block(width: 100%, breakable: true, fill: luma(249),
  stroke: (left: 2pt + book-accent2), inset: (left: 10pt, right: 9pt, top: 5pt, bottom: 6pt),
  above: 0.62em, below: 0.62em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.7pt, fill: book-accent)[#kind #num#if title != none [（#title）] else []]　#body
]

#let exer(num, body) = block(width: 100%, breakable: true, fill: luma(250),
  stroke: (left: 1.4pt + luma(150)), inset: (left: 9pt, right: 8pt, top: 5pt, bottom: 5pt),
  above: 0.6em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.83em, spacing: 0.5em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.6pt)[习题 #num]　#body
]

#let proofblock(body) = block(width: 100%, breakable: true, above: 0.55em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.83em, spacing: 0.5em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.6pt)[证明.] #h(0.25em)#body#h(0.5em)#box(stroke: 0.4pt, width: 0.55em, height: 0.55em, baseline: -0.02em)
]

// ---------- 列表 / 引用 ----------
#let li(marker, body) = grid(columns: (auto, 1fr), column-gutter: 0.5em,
  align: (left + top, left + top),
  text(size: 9.8pt)[#marker], body)
#let listblock(items) = block(width: 100%, above: 0.45em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.83em, spacing: 0.42em)
  #stack(spacing: 0.42em, ..items)
]
#let quoteblock(body) = block(width: 88%, above: 0.55em, below: 0.55em, inset: (left: 1.2em, right: 0.6em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.45em)
  #set text(size: 9.8pt)
  #body
]

// ---------- 索引元数据 ----------
#let idxterm(term) = metadata((kind: "idx", term: term))
