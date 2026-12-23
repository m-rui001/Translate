// 证明、论证与零知识 —— 中文 Typst 版式模板

#let book-title = "证明、论证与零知识"
#let book-subtitle = "Proofs, Arguments, and Zero-Knowledge"
#let book-author = "Justin Thaler"
#let book-translator = "坟头草译"

// 所有版式规则集中在此函数中，由 main.typ 通过 `#show: book` 全局启用。
// （Typst 模块顶层的 set/show 规则不会作用于导入该模块的文档。）
#let book(body) = {
  set page(
    paper: "a4",
    margin: (left: 2.35cm, right: 2.35cm, top: 2.25cm, bottom: 2.35cm),
    numbering: "1",
    header: context {
      if counter(page).get().first() > 1 [
        #set text(size: 8.5pt, fill: rgb("#666666"))
        #h(1fr)#book-title#h(1fr)
      ]
    },
  )

  set text(
    font: ("Times New Roman", "Noto Serif SC", "Libertinus Serif"),
    size: 10.5pt,
    lang: "zh",
    region: "cn",
  )

  set par(justify: true, leading: 0.68em, first-line-indent: (amount: 2em, all: true))

  show math.equation: set text(font: "New Computer Modern Math")

  set heading(numbering: none)
  show heading: set text(font: "Noto Sans SC", lang: "zh")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    v(0.5em)
    align(center)[
      #set text(size: 19pt, weight: "bold")
      #set par(first-line-indent: 0em, justify: false)
      #it.body
    ]
    v(0.9em)
  }
  show heading.where(level: 2): it => block(
    above: 1.4em,
    below: 0.75em,
  )[
    #set text(size: 14pt, weight: "bold")
    #set par(first-line-indent: 0em, justify: false)
    #it.body
  ]
  show heading.where(level: 3): it => block(
    above: 1.1em,
    below: 0.55em,
  )[
    #set text(size: 11.5pt, weight: "bold")
    #set par(first-line-indent: 0em, justify: false)
    #it.body
  ]

  // 目录样式
  set outline(indent: 1.4em, depth: 2)
  show outline.entry.where(level: 1): it => {
    v(0.45em)
    strong(it)
  }
  show outline: set par(first-line-indent: 0em)

  // 表格单元格不缩进
  show table: set par(first-line-indent: 0em)
  show grid: set par(first-line-indent: 0em)

  // 原始文本块（协议/代码框）：不缩进，带边框
  show raw: set text(font: ("DejaVu Sans Mono", "Noto Sans SC"))
  show raw.where(block: true): set par(first-line-indent: 0em)
  show raw.where(block: true): set text(size: 8.7pt)
  show raw.where(block: true): it => block(
    width: 100%,
    inset: 8pt,
    stroke: 0.6pt + rgb("#888888"),
    radius: 2pt,
    above: 0.9em,
    below: 0.9em,
    breakable: false,
    it,
  )

  body
}

// 图：保留原书编号，不用自动编号
#let zfig(path, caption-text, width: 82%) = block(
  breakable: false,
  width: 100%,
  above: 1.1em,
  below: 1.1em,
  align(center)[
    #image(path, width: width)
    #v(0.35em)
    #block(width: 90%)[
      #set text(size: 9pt)
      #set par(justify: true, first-line-indent: 0em)
      #caption-text
    ]
  ],
)

// 内容型图块（CeTZ 重绘）
#let zfigc(body, caption-text, width: 100%) = block(
  breakable: false,
  width: 100%,
  above: 1.1em,
  below: 1.1em,
  align(center)[
    #body
    #v(0.35em)
    #block(width: 90%)[
      #set text(size: 9pt)
      #set par(justify: true, first-line-indent: 0em)
      #caption-text
    ]
  ],
)

// 表题
#let ztabcap(caption-text) = block(
  above: 0.9em,
  below: 0.9em,
  width: 100%,
  align(center)[
    #set text(size: 9pt)
    #set par(justify: true, first-line-indent: 0em)
    #caption-text
  ],
)

// 排版好的协议/定义框（衬线正文 + 数学公式，不缩进）
#let zbox(body) = block(
  breakable: false,
  width: 100%,
  above: 1.1em,
  below: 1.1em,
)[
  #block(width: 96%, inset: 9pt, stroke: 0.6pt + rgb("#888888"), radius: 2pt)[
    #set text(size: 9pt)
    #set par(justify: true, first-line-indent: 0em, leading: 0.62em)
    #body
  ]
]

// 协议/算法块（等宽，不缩进）
#let zprotocol(body) = block(
  width: 100%,
  inset: 8pt,
  stroke: 0.6pt + rgb("#888888"),
  radius: 2pt,
  above: 0.9em,
  below: 0.9em,
  breakable: true,
)[
  #set par(justify: false, first-line-indent: 0em, leading: 0.6em)
  #body
]

// 参考文献条目
#let ref-entry(key, body) = block(
  above: 0.65em,
  below: 0.65em,
  width: 100%,
)[
  #set par(justify: false, first-line-indent: 0em, leading: 0.52em)
  #set text(size: 8.8pt)
  #grid(
    columns: (3.2em, 1fr),
    column-gutter: 0.4em,
    [\[#key\]], [#body],
  )
]
