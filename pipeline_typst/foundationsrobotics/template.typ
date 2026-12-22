// 机器人学基础 —— 中文 Typst 版式模板
// Foundations of Robotics: A Multidisciplinary Approach with Python and ROS
// 编：Damith Herath, David St-Onge　译：坟头草译

#let book-title = "机器人学基础"
#let book-subtitle = "基于 Python 与 ROS 的多学科方法"
#let book-en = "Foundations of Robotics: A Multidisciplinary Approach with Python and ROS"
#let book-editors = "Damith Herath, David St-Onge"
#let book-translator = "坟头草译"

#let book(body) = {
  set document(
    title: "机器人学基础：基于 Python 与 ROS 的多学科方法",
    author: "Damith Herath, David St-Onge（编）",
  )
  set page(
    paper: "a4",
    margin: (x: 2.3cm, top: 2.15cm, bottom: 2.25cm),
    numbering: "1",
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 8.3pt, fill: rgb("#666666"), font: ("Times New Roman", "Noto Serif SC"))
        align(center)[机器人学基础：基于 Python 与 ROS 的多学科方法]
      }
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
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.65em, spacing: 0.55em)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.1em, width: 100%)[
      #set align(center)
      #set text(size: 15.5pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 2): it => block(
    above: 1.15em, below: 0.55em, width: 100%,
  )[
    #set text(size: 13pt, weight: "bold")
    #it
  ]
  show heading.where(level: 3): it => block(
    above: 0.95em, below: 0.42em, width: 100%,
  )[
    #set text(size: 11.3pt, weight: "bold")
    #it
  ]
  show heading.where(level: 4): it => block(
    above: 0.8em, below: 0.35em, width: 100%,
  )[
    #set text(size: 10.5pt, weight: "bold")
    #it
  ]
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  show footnote.entry: set text(size: 8.6pt)
  show math.equation: set text(font: "New Computer Modern Math")
  show raw: set text(font: ("DejaVu Sans Mono", "Noto Serif SC"), size: 8.6pt)
  set outline(indent: 1.5em, depth: 2)
  show outline.entry.where(level: 1): it => {
    v(0.55em)
    strong(it)
  }
  body
}

// 标题辅助
#let ch-title(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let sec(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let subsec(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let subsubsec(t) = heading(level: 4, outlined: true, bookmarked: true, t)

// 章首信息
#let chapinfo(authors, affils) = block(width: 100%, above: 0.2em, below: 1.1em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.35em)
  #set align(center)
  #text(size: 11pt, weight: "medium")[#authors]
  #v(0.25em)
  #text(size: 8.5pt, fill: rgb("#555555"))[#affils]
]

// 作者简介区块
#let biohead() = heading(level: 2, outlined: false, bookmarked: false)[作者简介]

// 图：fig(path, num, caption, width: ...)
#let fig(path, num, caption, w: 80%) = block(
  breakable: false, width: 100%, above: 0.95em, below: 0.95em,
)[
  #align(center)[#image(path, width: w)]
  #if num != "" or caption != [] [
    #v(0.35em)
    #block(width: 88%, breakable: false)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
      #set text(size: 9.2pt)
      #if num != "" [#text(weight: "bold")[图 #num]　]
      #caption
    ]
  ]
]

// 表注（86% 宽，左对齐正文块）
#let tabcap(num, caption) = block(width: 88%, above: 0.9em, below: 0.35em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
  #set text(size: 9.2pt)
  #if num != none [#text(weight: "bold")[表 #num]　#caption] else [#caption]
]

// 表尾注（来源说明等）
#let tabnote(body) = block(width: 88%, above: 0.35em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.7em, spacing: 0.25em)
  #set text(size: 8.6pt, fill: rgb("#333333"))
  #body
]

// 带编号的行间公式
#let eqn(num, body) = block(
  breakable: false, width: 100%, above: 0.75em, below: 0.75em,
)[
  #if num == none {
    align(center, body)
  } else {
    grid(columns: (1fr, auto), column-gutter: 0.7em,
      align(center + horizon, body),
      align(right + horizon, text(size: 9.2pt, font: ("Times New Roman", "Noto Serif SC"))[(#num)]))
  }
]

// 无序 / 有序列表
#let blist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.4em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.42em,
    align: (left + top, left + top),
    ..arr.map(it => ([•], block(width: 100%, it))).flatten(),
  )
}

#let nlist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.4em)
  let cells = ()
  for (i, it) in arr.enumerate() {
    cells.push(text(font: ("Times New Roman", "Noto Serif SC"))[#(i + 1).])
    cells.push(block(width: 100%, it))
  }
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.42em,
    align: (right + top, left + top),
    ..cells,
  )
}

// 代码块
#let codeblock(lang, code) = block(
  width: 100%, breakable: true, above: 0.8em, below: 0.8em,
  fill: rgb("#f7f8fa"), stroke: 0.4pt + rgb("#d4d8de"), radius: 2pt,
  inset: (x: 10pt, y: 7pt),
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.5em)
  #raw(block: true, lang: lang, code)
]

// 开篇小注/开放获取声明
#let oanote(body) = block(
  width: 100%, above: 1.2em, below: 1em,
  fill: rgb("#f6f8f6"), stroke: (left: 1.2pt + rgb("#7a8f66")), inset: (x: 10pt, y: 7pt),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.8pt)
  #body
]

// 章节间分隔用作者简介小标题
#let authorname(body) = block(above: 0.75em, below: 0.25em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.6pt, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))[#body]
]

// 参考文献条目
#let reflist(..items) = {
  let arr = items.pos()
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
    #set text(size: 9.2pt)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.5em,
      row-gutter: 0.42em,
      align: (left + top, left + top),
      ..arr.map(it => ([•], block(width: 100%, it))).flatten(),
    )
  ]
}

// 伪代码/算法框（真正的 Typst 文本，非图片）
#let algobox(title, body) = block(
  width: 100%, breakable: false, above: 0.85em, below: 0.85em,
  stroke: 0.5pt + rgb("#555555"), inset: (x: 9pt, y: 7pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
  #set text(size: 9.1pt)
  #block(below: 0.35em)[#text(weight: "bold", size: 9.8pt)[#title]]
  #body
]
