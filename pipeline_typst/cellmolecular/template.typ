#import "figures.typ": figmap, figsize

// ===== 全书统一版式（通过 #show: book 生效）=====
#let book(body) = {
  set document(
    title: "细胞与分子生物学：我们所知与如何发现（第五版）",
    author: "Gerald Bergtrom（杰拉尔德·伯格特罗姆）",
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
    block(above: 0.6em, below: 1.3em, width: 100%)[
      #set text(size: 16.5pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 2): it => {
    block(above: 1.15em, below: 0.55em, width: 100%)[
      #set text(size: 12.8pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 3): it => {
    block(above: 0.9em, below: 0.45em, width: 100%)[
      #set text(size: 11.2pt, weight: "bold")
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

// ===== 标题辅助函数 =====
#let ch-title(t) = heading(level: 1, t)
#let sec(t) = heading(level: 2, t)
#let subsec(t) = heading(level: 3, t)
#let subsubsec(t) = heading(level: 4, t)

// ===== 插图与图注 =====
#let fig(id, caption, width: none) = {
  let path = figmap.at(id)
  let sz = figsize.at(id)
  let ar = sz.h / sz.w
  let w = if width != none {
    width
  } else if ar > 1.55 {
    40%
  } else if ar > 1.2 {
    48%
  } else if ar > 0.95 {
    58%
  } else if ar > 0.7 {
    68%
  } else {
    76%
  }
  figure(
    image(path, width: w),
    caption: caption,
    numbering: none,
    supplement: none,
    gap: 0.5em,
  )
}

// ===== 表注与表格 =====
#let tabcap(body) = block(width: 88%, above: 0.5em, below: 0.9em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.2pt)
  #body
])

#let th(body) = text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.2pt, body)

// ===== 列表辅助函数（grid 两列）=====
#let blist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.4em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    row-gutter: 0.4em,
    align: (left + top, left + top),
    ..arr
      .map(it => ([•], block(width: 100%, it)))
      .flatten(),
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
    row-gutter: 0.4em,
    align: (left + top, left + top),
    ..cells,
  )
}

// ===== 实验框/专题框 =====
#let expbox(title, body) = block(
  width: 100%,
  stroke: (left: 2.5pt + rgb("#3b6ea5")),
  fill: rgb("#eef3f8"),
  inset: (x: 0.9em, y: 0.65em),
  above: 0.9em,
  below: 0.9em,
  radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
  #block(below: 0.4em)[#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.6pt, fill: rgb("#234d78"), title)]
  #body
]

// ===== 封面 =====
#let cover() = [
  #align(center)[
    #v(2.2cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 13pt, fill: rgb("#4a4a4a"))[Gerald Bergtrom 著]
    #v(1.4cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 30pt, weight: "bold", fill: rgb("#1d3f63"))[细胞与分子生物学]
    #v(0.5cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 19pt, weight: "bold", fill: rgb("#1d3f63"))[我们所知与如何发现]
    #v(0.9cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt)[*Cell and Molecular Biology:*
    #linebreak() *What We Know & How We Found Out*]
    #v(0.5cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt)[第五版（5e）· 2022 年 10 月修订]
    #v(1.8cm)
    #line(length: 55%, stroke: 0.6pt + rgb("#8aa4bd"))
    #v(0.7cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 15pt)[坟头草 译]
    #v(0.35cm)
    #text(size: 10pt, fill: rgb("#555555"))[中文译本 · 依据 CC BY 4.0 许可译出]
    #v(2cm)
  ]
  #align(center)[
    #text(size: 9.5pt, fill: rgb("#666666"))[原书：Gerald Bergtrom, *Cell and Molecular Biology: What We Know & How We Found Out*, 5th ed., 2022]
  ]
]
