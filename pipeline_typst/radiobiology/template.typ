#import "figures.typ": figmap, figsize, capmap

// ===== 全书统一版式（通过 #show: book 生效）=====
#let book(body) = {
  set document(
    title: "放射生物学教程",
    author: "Sarah Baatout（编）",
  )
  set page(
    paper: "a4",
    margin: (left: 2.15cm, right: 2.32cm, top: 2.3cm, bottom: 2.1cm),
    numbering: "1",
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.2pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
    overhang: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.75em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.65em, spacing: 0.5em)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.5em, below: 1.2em, width: 100%)[
      #set text(size: 16pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 2): it => {
    block(above: 1.05em, below: 0.5em, width: 100%)[
      #set text(size: 12.4pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 3): it => {
    block(above: 0.85em, below: 0.4em, width: 100%)[
      #set text(size: 10.9pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 4): it => {
    block(above: 0.7em, below: 0.3em, width: 100%)[
      #set text(size: 10.3pt, weight: "bold")
      #it
    ]
  }
  show figure: set block(breakable: false, above: 0.85em, below: 1.35em)
  show table: set block(breakable: false)
  show figure.caption: it => block(width: 88%, align(left)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
    #set text(size: 9pt)
    #it.body
  ])
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  show footnote.entry: set text(size: 8.5pt)
  body
}

// ===== 标题辅助函数 =====
#let ch-title(t) = heading(level: 1, t)
#let sec(t) = heading(level: 2, t)
#let subsec(t) = heading(level: 3, t)
#let subsubsec(t) = heading(level: 4, t)

// ===== 章首导语/学习目标 =====
#let chintro(body) = block(width: 100%, inset: (x: 0.2em, y: 0.3em), below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.45em)
  #set text(size: 9.5pt)
  #body
]

// ===== 插图与图注 =====
#let fig(id, cap: none, width: none) = {
  let path = figmap.at(id)
  let sz = figsize.at(id)
  let ar = sz.at(1) / sz.at(0)
  let w = if width != none {
    width
  } else if ar > 1.75 {
    94%
  } else if ar > 1.3 {
    84%
  } else if ar > 0.95 {
    70%
  } else if ar > 0.68 {
    56%
  } else {
    43%
  }
  let caption = if cap != none { cap } else { capmap.at(id) }
  figure(
    image(path, width: w),
    caption: caption,
    numbering: none,
    supplement: none,
    gap: 0.45em,
  )
}

// ===== 表注与表题 =====
#let tabcap(body) = block(width: 88%, above: 0.55em, below: 0.35em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
  #set text(size: 9pt)
  #body
])
#let tabnote(body) = block(width: 88%, above: 0.3em, below: 0.8em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.7em, spacing: 0.25em)
  #set text(size: 8.2pt, fill: rgb("#444444"))
  #body
])
#let th(body) = text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 8.8pt, body)
#let td(body) = text(size: 8.8pt, body)

// ===== 行间公式（带编号，防溢出）=====
#let eqn(num, body) = block(width: 100%, above: 0.7em, below: 0.7em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, auto), column-gutter: 0.7em, align: (center + horizon, right + horizon),
    block(width: 100%, align(center, body)),
    text(size: 9.4pt)[(#num)]
  )
]

// ===== 列表辅助函数（grid 两列）=====
#let blist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.35em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    row-gutter: 0.32em,
    align: (left + top, left + top),
    ..arr.map(it => ([•], block(width: 100%, it))).flatten(),
  )
}

#let nlist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.35em)
  let cells = ()
  for (i, it) in arr.enumerate() {
    cells.push(text(font: ("Times New Roman", "Noto Serif SC"))[#(i + 1).])
    cells.push(block(width: 100%, it))
  }
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.32em,
    align: (left + top, left + top),
    ..cells,
  )
}

// ===== 专题框 =====
#let boxp(title, body) = block(
  width: 100%,
  breakable: false,
  stroke: (left: 2.4pt + rgb("#3b6ea5")),
  fill: rgb("#eef3f8"),
  inset: (x: 0.85em, y: 0.6em),
  above: 0.8em,
  below: 0.8em,
  radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.45em)
  #set text(size: 9.4pt)
  #block(below: 0.35em)[#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.2pt, fill: rgb("#234d78"), title)]
  #body
]

// ===== 学习目标框 =====
#let goals(body) = block(
  width: 100%,
  stroke: (left: 2.2pt + rgb("#5a7d4a")),
  fill: rgb("#f0f6ec"),
  inset: (x: 0.85em, y: 0.55em),
  above: 0.7em,
  below: 0.8em,
  radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.35em)
  #set text(size: 9.4pt)
  #block(below: 0.3em)[#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10pt, fill: rgb("#3d5c31"))[学习目标]]
  #body
]

// ===== 参考文献 =====
#let reflist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.45em)
  set text(size: 8.8pt)
  block(above: 0.4em, below: 0.9em)[
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.45em,
      row-gutter: 0.78em,
      align: (right + top, left + top),
      ..arr.flatten(),
    )
  ]
}

// ===== 封面 =====
#let cover() = [
  #align(center)[
    #v(1.6cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 11.5pt, fill: rgb("#4a4a4a"))[Sarah Baatout　编]
    #v(1.1cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 34pt, weight: "bold", fill: rgb("#1d3f63"))[放射生物学教程]
    #v(0.55cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 15pt, fill: rgb("#315d85"))[从辐射物理到临床与空间应用]
    #v(1.1cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 13.5pt)[*Radiobiology Textbook*]
    #v(0.55cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt)[Springer · Cham · 2023]
    #v(1.0cm)
    #line(length: 55%, stroke: 0.6pt + rgb("#8aa4bd"))
    #v(0.65cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 15pt)[坟头草　译]
    #v(0.3cm)
    #text(size: 9.5pt, fill: rgb("#555555"))[中文译本 · 依据 CC BY 4.0 许可译出]
    #v(1.4cm)
    #box(inset: 12pt, radius: 4pt, stroke: 0.5pt + rgb("#b8c7d6"), fill: rgb("#f6f9fc"))[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #align(center)[#text(size: 9pt, fill: rgb("#425466"))[原书：S. Baatout (ed.), *Radiobiology Textbook*, Springer, 2023\
        ISBN 978-3-031-18810-7 · DOI 10.1007/978-3-031-18810-7]]
    ]
    #v(1.2cm)
  ]
]
