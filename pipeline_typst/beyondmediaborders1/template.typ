// 超越媒介边界（第一卷）——中文版式模板
#let book-title = "超越媒介边界（第一卷）"
#let book-subtitle = "多模态媒介间的跨媒介关系"
#let book-title-en = "Beyond Media Borders, Volume 1: Intermedial Relations among Multimodal Media"
#let book-author = "Lars Elleström　编"
#let book-translator = "坟头草　译"
#let running-head = "超越媒介边界（第一卷）　·　多模态媒介间的跨媒介关系"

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
// 不编号的二级标题（如“参考文献”“结论”等）
#let sec-plain(title) = heading(
  level: 2, numbering: none, outlined: true, bookmarked: true, title,
)

#let book(body) = {
  set document(
    title: book-title + "：" + book-subtitle,
    author: ("Lars Elleström", "坟头草"),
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
        #h(1fr) #running-head #h(1fr)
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
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0pt, justify: false)
  // 一级标题：另起一页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.2em, below: 1.5em)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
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
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.4em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 10.4pt, weight: "bold", style: "italic", fill: rgb("#233d5c"), it)
  ]
  // 目录条目样式（单行、点线、右对齐页码）
  show outline.entry.where(level: 1): it => {
    v(0.42em, weak: true)
    text(weight: "bold", size: 10.6pt, it)
  }
  show outline.entry.where(level: 2): it => {
    v(0.12em, weak: true)
    pad(left: 1.4em, it)
  }
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(leading: 0.68em, spacing: 0.4em)
  body
}

// 章扉页上的作者行
#let byline(author) = align(center, block(above: 0.3em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 11.5pt, font: ("Times New Roman", "Noto Serif SC"), style: "italic", fill: rgb("#333333"))[#author]
])

// 章首提要框（章内小节标题列表）
#let chap-outline(items) = align(center, block(width: 78%, above: 1.0em, below: 1.2em, stroke: (top: 0.6pt + rgb("#9aa8b8"), bottom: 0.6pt + rgb("#9aa8b8")), inset: (y: 0.7em))[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.78em, spacing: 0.35em)
  #set text(size: 9.2pt, fill: rgb("#333333"))
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.32em, align: (left + top, left + top),
    ..items.flatten())
])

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

// 字母标号列表（a. b. c. ...）
#let alpha-list(..args) = {
  let items = args.pos()
  if items.len() == 1 and type(items.at(0)) == array { items = items.at(0) }
  let letters = ("a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p")
  block(above: 0.55em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.62em)
    #grid(
      columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em,
      align: (right + top, left + top),
      ..items.enumerate().map(((i, it)) => (text(size: 9.6pt)[#(letters.at(i)).], [#it])).flatten()
    )
  ]
}

// 插图：content 为图片或 CeTZ 画布；cap 为中文图题
#let fig(id, content, cap) = [
  #block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #align(center, content)
    #v(0.42em, weak: true)
    #align(center, block(width: 88%, inset: 0pt)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
      #set text(size: 9pt)
      #text(weight: "bold", font: ("Times New Roman", "Noto Sans SC"))[图 #id]#h(0.5em)#cap
    ])
  ]
  #label("fig-" + id)
]

// 表格：content 为 table/grid；cap 为中文表题
#let tab(id, content, cap) = [
  #block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #align(center, content)
    #v(0.4em, weak: true)
    #align(center, block(width: 88%, inset: 0pt)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
      #set text(size: 9pt)
      #text(weight: "bold", font: ("Times New Roman", "Noto Sans SC"))[表 #id]#h(0.5em)#cap
    ])
  ]
  #label("tab-" + id)
]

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

// 参考文献条目（悬挂缩进）
#let bibitem(n, s) = block(
  above: 0.24em, below: 0.24em, breakable: true, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9.1pt)
  #grid(columns: (1.6em, 1fr), column-gutter: 0.3em, align: (left + top, left + top),
    text(size: 9.1pt)[#n], s)
]

// 参考文献条目（作者—年份制，悬挂缩进）
#let ref-item(s) = block(
  above: 0.22em, below: 0.22em, breakable: true, width: 100%,
)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.5em, justify: true, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9.1pt)
  #s
]

// 开放获取说明（章末小字）
#let oa-note() = block(above: 0.8em, below: 0.2em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.2pt, fill: rgb("#555555"))
  本章为开放获取章节，依据知识共享“署名 4.0 国际许可协议”（CC BY 4.0）授权，允许以任何媒介或格式使用、共享、改编、传播与复制，只要适当署名原作者与来源、提供许可协议链接并说明是否作出修改。
]

// 表格用紧凑单元格文本（无首行缩进）
#let cell(body, size: 8.6pt, align-it: left + top) = text(size: size, body)
#let tc(body) = [#set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0.3em, justify: false); #body]

// 图目录 / 表目录条目（自动取页码）
#let lof-item(id, cap) = {
  let lbl = label("fig-" + id)
  context {
    let locs = query(lbl)
    let pg = if locs.len() > 0 { str(locs.first().location().page()) } else { "—" }
    grid(columns: (4.2em, 1fr, 2.0em), column-gutter: 0.4em, align: (left + top, left + top, right + top),
      text(size: 9.4pt, weight: "bold")[图 #id],
      [#set par(first-line-indent: 0pt, leading: 0.72em); #cap],
      text(size: 9.4pt)[#pg])
  }
}
#let lot-item(id, cap) = {
  let lbl = label("tab-" + id)
  context {
    let locs = query(lbl)
    let pg = if locs.len() > 0 { str(locs.first().location().page()) } else { "—" }
    grid(columns: (4.6em, 1fr, 2.0em), column-gutter: 0.4em, align: (left + top, left + top, right + top),
      text(size: 9.4pt, weight: "bold")[表 #id],
      [#set par(first-line-indent: 0pt, leading: 0.72em); #cap],
      text(size: 9.4pt)[#pg])
  }
}
