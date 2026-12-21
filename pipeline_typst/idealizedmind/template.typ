// 理想化的心智 —— 中文版式模板
#let book-title = "理想化的心智"
#let book-subtitle = "从基于模型的科学到认知科学"
#let book-author = "Michael D. Kirchhoff"
#let book-translator = "坟头草译"

// 一级标题：章 / 部分 / 前言等（标题体保持单行纯文本，供目录使用）
#let chap(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第 #num 章　#title],
)
#let part(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第 #num 部分　#title],
)
#let plain-h1(title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true, title,
)
#let sec(num, title) = heading(
  level: 2, numbering: none, outlined: true, bookmarked: true,
  [#num　#title],
)
#let subsec(num, title) = heading(
  level: 3, numbering: none, outlined: true, bookmarked: true,
  [#num　#title],
)

#let book(body) = {
  set document(
    title: book-title + "：" + book-subtitle,
    author: (book-author, book-translator),
  )
  set page(
    paper: "a4",
    margin: (left: 2.35cm, right: 2.35cm, top: 2.3cm, bottom: 2.35cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 8pt, fill: rgb("#777777"))
        #h(1fr) 理想化的心智　·　从基于模型的科学到认知科学 #h(1fr)
      ]
    },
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
  show heading: set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh")
  show heading: set par(first-line-indent: 0pt, justify: false)
  // 一级标题：另起一页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.2em, below: 1.6em)[
      #set par(first-line-indent: 0pt, justify: false)
      #align(center, text(size: 20pt, weight: "bold", fill: rgb("#1a3c6e"), it))
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.6em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 13pt, weight: "bold", fill: rgb("#1a3c6e"), it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 11.2pt, weight: "bold", fill: rgb("#233d5c"), it)
  ]
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.6pt)
  body
}

// 引文块
#let quote-block(body) = block(
  width: 100%, inset: (left: 1.4em, right: 0.8em), above: 0.75em, below: 0.75em,
  stroke: (left: 1.1pt + rgb("#b9c4d0")),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.4pt)
  #body
]

// 无序列表
#let bullet-list(..args) = {
  let items = args.pos()
  if items.len() == 1 and type(items.at(0)) == array { items = items.at(0) }
  block(above: 0.55em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.62em)
    #grid(
      columns: (1.1em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em,
      align: (left + top, left + top),
      ..items.map(it => (text(fill: rgb("#1a3c6e"))[•], [#it])).flatten()
    )
  ]
}

// 有序列表
#let num-list(..args) = {
  let items = args.pos()
  if items.len() == 1 and type(items.at(0)) == array { items = items.at(0) }
  block(above: 0.55em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.62em)
    #grid(
      columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em,
      align: (right + top, left + top),
      ..items.enumerate().map(((i, it)) => (text(size: 9.6pt)[#(i + 1).], [#it])).flatten()
    )
  ]
}

// 插图：content 为图片或 CeTZ 画布；caption 为中文图题
#let fig(id, content, cap) = {
  block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #align(center, content)
    #v(0.42em, weak: true)
    #align(center, block(width: 88%, inset: 0pt)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
      #set text(size: 9pt)
      #text(weight: "bold", font: ("Times New Roman", "Noto Sans SC"))[图 #id]#h(0.5em)#cap
    ])
  ]
}

// 表格：content 为 table/grid；caption 为中文表题
#let tab(id, content, cap) = {
  block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #align(center, content)
    #v(0.4em, weak: true)
    #align(center, block(width: 88%, inset: 0pt)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
      #set text(size: 9pt)
      #text(weight: "bold", font: ("Times New Roman", "Noto Sans SC"))[表 #id]#h(0.5em)#cap
    ])
  ]
}

// 带编号的行间公式（原书若有编号时使用）
#let deq(num, body) = block(width: 100%, above: 0.75em, below: 0.75em)[
  #grid(
    columns: (1fr, auto), column-gutter: 0.8em,
    align: (center + horizon, right + horizon),
    $#body$,
    text(size: 9.4pt)[(#num)],
  )
]

// 无编号行间公式
#let eq(body) = block(width: 100%, above: 0.7em, below: 0.7em)[
  #set par(first-line-indent: 0pt)
  #align(center, body)
]

// 参考文献条目
#let bibitem(n, s) = block(
  above: 0.28em, below: 0.28em, breakable: true, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9.1pt)
  #s
]
