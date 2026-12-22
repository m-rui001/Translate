#import "_b1_cover.typ": b1-cover
// ============================================================
//  《编译器与语言设计导论》（第二版）中文译本 —— 版式模板
//  原作者：Douglas Thain
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let accent = rgb("#1f3a5f")
#let muted = rgb("#555555")
#let rulecol = luma(150)

// ===== 全书统一版式：通过 #show: book 生效 =====
#let book(body) = {
  set document(
    title: "编译器与语言设计导论（第二版）",
    author: "Douglas Thain（道格拉斯·塞恩）",
  )
  set page(
    paper: "a4",
    margin: (x: 2.2cm, top: 2.25cm, bottom: 2.15cm),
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
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.65em, spacing: 0.55em)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.6em, below: 1.4em, width: 100%)[
      #set text(size: 19pt, weight: "bold", fill: accent)
      #it
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em, width: 100%)[
    #set text(size: 13pt, weight: "bold", fill: accent)
    #it
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.45em, width: 100%)[
    #set text(size: 11.4pt, weight: "bold")
    #it
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.35em, width: 100%)[
    #set text(size: 10.6pt, weight: "bold")
    #it
  ]

  // 代码块样式
  show raw: set text(font: ("Consolas", "DejaVu Sans Mono"), size: 9.2pt, lang: "en", ligatures: false)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(247),
    stroke: (left: 1.5pt + luma(175)),
    inset: (x: 0.75em, y: 0.55em),
    radius: 1pt,
    above: 0.6em,
    below: 0.6em,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.45em)
    #set text(size: 8.5pt)
    #align(left, it)
  ]

  // 图与图注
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
#let chead(n, t) = heading(level: 1)[第 #n 章　#t]
#let ahead(n, t) = heading(level: 1)[附录 #n　#t]
#let sec(n, t) = heading(level: 2)[#n　#t]
#let subsec(n, t) = heading(level: 3)[#n　#t]
#let subsubsec(n, t) = heading(level: 4)[#n　#t]

// ===== 文法框：标题在框上方 =====
#let grammar(title, body) = block(above: 0.9em, below: 0.9em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.4em)
  #align(center)[
    #block(below: 0.5em)[#text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, weight: "bold", title)]
    #block(
      width: auto,
      stroke: 0.7pt + luma(120),
      inset: (x: 1.1em, y: 0.7em),
      radius: 1.5pt,
     )[#set text(size: 10pt); #align(left, body)]
  ]
]

// 无编号示意图（居中）
#let diagram(body) = block(above: 0.8em, below: 0.8em, width: 100%, align(center, body))

// ===== 图：编号 + 图注（中文），整体不跨页 =====
// 无编号示意图（居中）
#let diagram(body) = block(above: 0.8em, below: 0.8em, width: 100%, align(center, body))

// ===== 图：编号 + 图注（中文），整体不跨页 =====
#let fig(label, cap, body, width: 100%) = figure(
  block(width: width, align(center, body)),
  caption: [#label　#cap],
  numbering: none,
  supplement: none,
  gap: 0.55em,
)

// ===== 表：表题在表上方，表下可加注 =====
#let tabcap(label, cap) = block(width: 88%, above: 0.6em, below: 0.45em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.2pt)
  #text(weight: "bold")[#label]　#cap
])

#let tabnote(body) = block(width: 88%, above: 0.35em, below: 0.8em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 8.8pt)
  #body
])

// ===== 列表辅助：无缩进、悬挂对齐 =====
#let bullets(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.42em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.45em,
    align: (left + top, left + top),
    ..arr.map(it => ([•], block(width: 100%, it))).flatten(),
  )
}

#let numbers(..items) = {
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
    row-gutter: 0.45em,
    align: (left + top, left + top),
    ..cells,
  )
}

// 习题条目（带括号编号可手工用 numbers）
#let exercises(body) = block(above: 0.8em, below: 0.8em, body)

// ===== 封面 =====
#let cover() = b1-cover(
  layout: "dark",
  motif: "flow",
  bg: rgb("#1c2228"),
  bg2: rgb("#2c353e"),
  accent: rgb("#e88b3a"),
  paper: rgb("#f4f2ee"),
  ink: rgb("#171b1f"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "COMPILERS & PROGRAMMING LANGUAGES",
  title: "编译器与语言设计导论",
  subtitle: "",
  orig: "Introduction to Compilers and Language Design, Second Edition",
  edition-label: "第二版",
  authors: "道格拉斯·塞恩　著",
  authors-en: "Douglas Thain",
  translator: "坟头草　译",
  source: "原著：作者自出版（University of Notre Dame），2026",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 36pt,
  sub-size: 18pt,
  auth-size: 12.5pt,
  en-size: 9pt,
  motif-x: 112mm,
  motif-y: 158mm,
  motif-scale: 0.9,
)
