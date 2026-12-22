#import "_b1_cover.typ": b1-cover
#import "figures.typ": figmap, figsize

// ===== 全书统一版式 =====
#let book(body) = {
  set document(
    title: "人工智能海洋学",
    author: "李雪峰、王凡 编",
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
    block(above: 0.5em, below: 1.4em, width: 100%)[
      #set text(size: 17pt, weight: "bold")
      #set par(leading: 0.7em, spacing: 0.3em)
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
    block(above: 0.9em, below: 0.4em, width: 100%)[
      #set text(size: 11.2pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 4): it => {
    block(above: 0.75em, below: 0.3em, width: 100%)[
      #set text(size: 10.6pt, weight: "bold")
      #it
    ]
  }
  show figure: set block(breakable: false)
  show figure.caption: it => block(width: 88%, align(left)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
    #set text(size: 9.2pt)
    #it.body
  ])
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  show footnote.entry: set text(size: 8.6pt)
  body
}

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
  } else if ar > 1.9 {
    35%
  } else if ar > 1.5 {
    42%
  } else if ar > 1.2 {
    50%
  } else if ar > 0.95 {
    58%
  } else if ar > 0.75 {
    66%
  } else if ar > 0.55 {
    75%
  } else if ar > 0.35 {
    86%
  } else {
    100%
  }
  figure(
    image(path, width: w),
    caption: caption,
    numbering: none,
    supplement: none,
    gap: 0.45em,
  )
}

// ===== 图注/表注 =====
#let tabcap(body) = block(width: 88%, above: 0.55em, below: 0.55em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
  #set text(size: 9.2pt)
  #body
])

#let th(body) = text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9pt, body)
#let td(body) = text(size: 8.9pt, body)

// ===== 公式编号辅助 =====
#let eqn(n, body) = block(
  width: 100%,
  above: 0.7em,
  below: 0.7em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.6em,
    align: (center + horizon, right + horizon),
    body,
    text(size: 10pt)[(#n)],
  )
]

// ===== 列表辅助 =====
#let blist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.4em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    row-gutter: 0.4em,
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
    row-gutter: 0.4em,
    align: (left + top, left + top),
    ..cells,
  )
}

// ===== 参考文献条目 =====
#let refitem(n, body) = {
  set par(first-line-indent: 0pt, justify: true, leading: 0.7em, spacing: 0.32em)
  set text(size: 9.2pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    align: (left + top, left + top),
    text(font: ("Times New Roman", "Noto Serif SC"))[#n.],
    block(width: 100%, body),
  )
}

// ===== 封面 =====
#let cover() = b1-cover(
  layout: "split",
  motif: "waves",
  bg: rgb("#0d3b4f"),
  bg2: rgb("#14546b"),
  accent: rgb("#f2a65a"),
  paper: rgb("#f4f1ea"),
  ink: rgb("#13232e"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "OCEANOGRAPHY & AI · 海洋科学",
  title: "人工智能海洋学",
  subtitle: "",
  orig: "Artificial Intelligence Oceanography",
  authors: "李雪峰　王凡　编",
  authors-en: "Xiaofeng Li · Fan Wang",
  translator: "坟头草　译",
  source: "原著：Springer Singapore，2023 · CC BY-NC-ND 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 18pt,
  auth-size: 12.5pt,
  en-size: 9pt,
  motif-x: 112mm,
  motif-y: 186mm,
  motif-scale: 0.78,
)
