#import "figures.typ": figdims
#import "cetz_figs.typ": cetz_fig85c, cetz_fig91

// ===== 全书统一版式（通过 #show: book 生效）=====
#let book(body) = {
  set document(
    title: "表观遗传学导论",
    author: "Renato Paro、Ueli Grossniklaus、Raffaella Santoro、Anton Wutz",
  )
  set page(
    paper: "a4",
    margin: (x: 2.25cm, top: 2.35cm, bottom: 2.2cm),
    numbering: "1",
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
    block(above: 0.5em, below: 1.35em, width: 100%)[
      #set text(size: 16.8pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 2): it => {
    block(above: 1.15em, below: 0.55em, width: 100%)[
      #set text(size: 13pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 3): it => {
    block(above: 0.9em, below: 0.45em, width: 100%)[
      #set text(size: 11.3pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 4): it => {
    block(above: 0.75em, below: 0.35em, width: 100%)[
      #set text(size: 10.6pt, weight: "bold")
      #it
    ]
  }
  show figure: set block(breakable: false)
  show figure.caption: it => block(width: 88%, align(left)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
    #set text(size: 9.2pt)
    #it.body
  ])
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  show footnote.entry: set text(size: 8.6pt)
  body
}

// ===== 标题辅助 =====
#let ch(num, title) = heading(level: 1)[第 #num 章　#title]
#let sec(title) = heading(level: 2, title)
#let subsec(title) = heading(level: 3, title)
#let subsubsec(title) = heading(level: 4, title)
#let refhead() = heading(level: 2, outlined: true, bookmarked: true)[参考文献]

// ===== 位图插图（紧裁剪原图）=====
#let fig(id, caption, width: none) = {
  let d = figdims.at(id)
  let ar = d.h / d.w
  let w = if width != none { width } else { calc.min(14.4cm, 16.8cm / ar) }
  figure(
    image(d.path, width: w),
    caption: caption,
    numbering: none,
    supplement: none,
    gap: 0.55em,
  )
}

// ===== CeTZ 重绘插图 =====
#let cfig(content, caption, width: 100%) = figure(
  block(width: width, align(center, content)),
  caption: caption,
  numbering: none,
  supplement: none,
  gap: 0.55em,
)

// ===== 表格辅助 =====
#let tabcap(body) = block(width: 88%, above: 0.5em, below: 0.75em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.2pt)
  #body
])
#let th(body) = text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.2pt, body)

// ===== 列表辅助（grid 两列，避免换行错位）=====
#let blist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.42em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.42em,
    align: (left + top, left + top),
    ..arr
      .map(it => ([•], block(width: 100%, it)))
      .flatten(),
  )
}

#let nlist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.42em)
  let cells = ()
  for (i, it) in arr.enumerate() {
    cells.push(text(font: ("Times New Roman", "Noto Serif SC"))[#(i + 1).])
    cells.push(block(width: 100%, it))
  }
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.42em,
    align: (left + top, left + top),
    ..cells,
  )
}

// ===== 本章导读 =====
#let learn-box(body) = block(
  width: 100%,
  fill: rgb("#f1f6fb"),
  stroke: (left: 2.8pt + rgb("#2f6b9a")),
  inset: (x: 0.95em, y: 0.65em),
  above: 0.3em,
  below: 1.0em,
  radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.84em, spacing: 0.45em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.8pt, fill: rgb("#1f4e78"))[本章导读]
  #v(-0.15em)
  #body
]

// ===== 方法专栏 =====
#let method-box(title, body) = block(
  width: 100%,
  fill: rgb("#f7f7f2"),
  stroke: 0.6pt + rgb("#b9b58f"),
  inset: (x: 0.85em, y: 0.6em),
  above: 1.0em,
  below: 1.0em,
  radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
  #block(below: 0.45em)[
    #set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.4pt, fill: rgb("#5a5220"))
    #title
  ]
  #body
]

// ===== 要点小结 =====
#let takehome-box(items) = block(
  width: 100%,
  breakable: false,
  fill: rgb("#eef6ef"),
  stroke: (left: 2.8pt + rgb("#2e7d4f")),
  inset: (x: 0.95em, y: 0.65em),
  above: 1.0em,
  below: 0.8em,
  radius: 2pt,
)[
  #set text(size: 9.8pt)
  #block(below: 0.5em)[
    #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.8pt, fill: rgb("#1e5c38"))[要点小结]
  ]
  #{
    let cells = ()
    for it in items {
      cells.push(text(fill: rgb("#2e7d4f"), font: ("Noto Sans SC", "Times New Roman"))[✓])
      cells.push(block(width: 100%, it))
    }
    set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.45em)
    grid(
      columns: (auto, 1fr),
      column-gutter: 0.55em,
      row-gutter: 0.45em,
      align: (left + top, left + top),
      ..cells,
    )
  }
]

// ===== 普通提示框 =====
#let note-box(title, body) = block(
  width: 92%,
  fill: rgb("#fafafa"),
  stroke: (left: 2pt + rgb("#888888")),
  inset: (x: 0.8em, y: 0.5em),
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.4em)
  #set text(size: 9.6pt)
  #if title != none [
    #block(below: 0.35em)[#text(weight: "bold", body: title)]
  ]
  #body
]

// ===== 参考文献 =====
#let reflist(entries) = {
  set text(size: 9.25pt)
  for e in entries {
    block(width: 100%, inset: (left: 1.35em), above: 0.3em, below: 0.3em)[
      #set par(first-line-indent: -1.35em, justify: true, leading: 0.74em, spacing: 0.3em)
      #set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.25pt)
      #e
    ]
  }
}

// ===== 封面 =====
#let cover() = [
  #align(center)[
    #v(1.9cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, fill: rgb("#555555"))[Learning Materials in Biosciences]
    #v(1.1cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 31pt, weight: "bold", fill: rgb("#1d3f63"))[表观遗传学导论]
    #v(0.55cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt, fill: rgb("#35556f"))[*Introduction to Epigenetics*]
    #v(1.5cm)
    #text(font: ("Noto Serif SC", "Times New Roman"), size: 13pt)[Renato Paro　Ueli Grossniklaus
    #linebreak() Raffaella Santoro　Anton Wutz　著]
    #v(1.5cm)
    #line(length: 52%, stroke: 0.6pt + rgb("#8aa4bd"))
    #v(0.7cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 15pt)[坟头草　译]
    #v(0.4cm)
    #text(size: 10pt, fill: rgb("#555555"))[中文译本 · 依据 CC BY 4.0 许可译出]
    #v(1.9cm)
  ]
  #align(center)[
    #text(size: 9.5pt, fill: rgb("#666666"))[原书：R. Paro, U. Grossniklaus, R. Santoro, A. Wutz,
    *Introduction to Epigenetics*, Springer, 2021]
  ]
]
