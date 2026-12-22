// 私法理论的新方向 —— 中文 Typst 版式模板
// New Directions in Private Law Theory
// 编：Fabiana Bettini, Martin Fischer, Charles Mitchell, Prince Saprai　译：坟头草译

#let book-title = "私法理论的新方向"
#let book-en = "New Directions in Private Law Theory"
#let book-editors = "Fabiana Bettini, Martin Fischer, Charles Mitchell, Prince Saprai"
#let book-translator = "坟头草译"

#let book(body) = {
  set document(
    title: "私法理论的新方向",
    author: "Fabiana Bettini, Martin Fischer, Charles Mitchell, Prince Saprai（编）",
  )
  set page(
    paper: "a4",
    margin: (x: 2.25cm, top: 2.1cm, bottom: 2.2cm),
    numbering: "1",
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 8.2pt, fill: rgb("#666666"), font: ("Times New Roman", "Noto Serif SC"))
        align(center)[私法理论的新方向]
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

  show heading.where(level: 1): it => block(above: 0.2em, below: 1.0em, width: 100%)[
      #set align(center)
      #set text(size: 15.5pt, weight: "bold")
      #it
    ]
  show heading.where(level: 2): it => block(
    above: 1.1em, below: 0.5em, width: 100%,
  )[
    #set text(size: 12.6pt, weight: "bold")
    #it
  ]
  show heading.where(level: 3): it => block(
    above: 0.92em, below: 0.4em, width: 100%,
  )[
    #set text(size: 11.2pt, weight: "bold")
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
#let ch-title(t) = { pagebreak(weak: true); heading(level: 1, outlined: true, bookmarked: true, t) }
#let sec(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let subsec(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let subsubsec(t) = heading(level: 4, outlined: true, bookmarked: true, t)

// 章首作者与单位
#let chapinfo(authors, affils: none) = block(width: 100%, above: 0.2em, below: 1.1em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.35em)
  #set align(center)
  #text(size: 11pt, weight: "medium")[#authors]
  #if affils != none [
    #v(0.25em)
    #text(size: 8.8pt, fill: rgb("#555555"))[#affils]
  ]
]

// 图（位图或 CeTZ 重绘体 + 编号题注）
#let fig-full(content, num: "", caption: none, w: 100%) = block(
  breakable: false, width: 100%, above: 0.95em, below: 0.95em,
)[
  #align(center)[#content]
  #if num != "" or caption != none [
    #v(0.3em)
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
      #set text(size: 9.2pt)
      #if num != "" [#text(weight: "bold")[图 #num]　]
      #caption
    ]
  ]
]

#let cetzfig(num, caption, w: 88%, max-scale: 1.5, body) = fig-full(
  layout(size => {
    let natural = measure(body)
    let factor = calc.min(max-scale, size.width * w / natural.width) * 100%
    scale(x: factor, y: factor, reflow: true, body)
  }),
  num: num, caption: caption,
)

// 表题与表注
#let tabcap(num, caption) = block(width: 88%, above: 0.9em, below: 0.35em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
  #set text(size: 9.2pt)
  #if num != none [#text(weight: "bold")[表 #num]　#caption] else [#caption]
]

#let tabnote(body) = block(width: 88%, above: 0.35em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.7em, spacing: 0.25em)
  #set text(size: 8.6pt, fill: rgb("#333333"))
  #body
]

// 章节末注释（保留原编号）
#let notes(items) = block(width: 100%, above: 1.0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.42em)
  #set text(size: 8.9pt)
  #grid(
    columns: (1.6em, 1fr),
    column-gutter: 0.35em,
    row-gutter: 0.4em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (
      text(font: ("Times New Roman", "Noto Serif SC"))[#(i + 1)],
      block(width: 100%, it),
    )).flatten(),
  )
]

// 参考文献列表（悬挂式）
#let reflist(..items) = {
  let arr = items.pos()
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.45em)
    #set text(size: 9.0pt)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.45em,
      row-gutter: 0.42em,
      align: (left + top, left + top),
      ..arr.map(it => ([•], block(width: 100%, it))).flatten(),
    )
  ]
}

// 列表
#let blist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.35em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.4em,
    align: (left + top, left + top),
    ..arr.map(it => ([•], block(width: 100%, it))).flatten(),
  )
}

#let nlist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.35em)
  let cells = ()
  for (i, it) in arr.enumerate() {
    cells.push(text(font: ("Times New Roman", "Noto Serif SC"))[#(i + 1).])
    cells.push(block(width: 100%, it))
  }
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.4em,
    align: (right + top, left + top),
    ..cells,
  )
}

// 缩进引文块
#let quote-block(body) = block(
  width: 92%, above: 0.75em, below: 0.75em, inset: (left: 1.2em),
  stroke: (left: 0.8pt + rgb("#b8b8b8")),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.6pt)
  #body
]

// 表格样式
#let tbl(columns, header: (), ..cells) = block(breakable: false, width: 100%, above: 0.4em, below: 0.3em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 9.2pt)
  #table(
    columns: columns,
    align: center + horizon,
    stroke: 0.5pt + rgb("#444444"),
    inset: (x: 5pt, y: 4pt),
    table.header(..header),
    ..cells,
  )
]
