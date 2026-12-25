// ============================================================
//  《粒子加速器物理导论：使用 ZGOUBI 的束流动力学模拟指南》中文译本
//  François Méot, Springer 2024 (Open Access, CC BY 4.0)
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#1d3f63")
#let accent2 = rgb("#2f6497")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(170)

#let header-line = context {
  let p = counter(page).get().first()
  if p > 1 {
    let chs = query(heading.where(level: 1).before(here()))
    let name = if chs.len() > 0 { chs.last().body } else { [粒子加速器物理导论] }
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, fill: ink-soft)
    grid(
      columns: (1fr, auto),
      align(left)[粒子加速器物理导论],
      align(right)[#name],
    )
    v(-3pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
}

#let book(body) = {
  set document(
    title: "粒子加速器物理导论：使用 ZGOUBI 的束流动力学模拟指南",
    author: "François Méot 著；坟头草 译",
  )
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.1cm, bottom: 1.9cm),
    numbering: "1",
    number-align: center,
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
    // 本书正文含大量行内分式/根式，过小的 leading 会让上下行相撞。
    leading: 1.32em,
    spacing: 0.9em,
    first-line-indent: (amount: 2em, all: true),
  )
  // Typst 0.15 的 grid 行高少算最后一行的高度，导致多行网格项上下重叠；
  // 统一 row-gutter 补回该差值，使列表/符号表各项不再相互压叠。
  set grid(row-gutter: 0.75em)
  set heading(numbering: none)

  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 章标题（一级）
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.25em, below: 1.35em, breakable: false)[
      #set par(first-line-indent: 0pt)
      #text(size: 18.5pt, fill: accent, it.body)
      #v(0.32em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 节标题（二级）
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it.body)
  ]
  // 小节标题（三级）
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.82em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.6pt, fill: accent2, weight: "bold", it.body)
  ]

  // 页眉：书名 + 章名
  set page(header: header-line)
  body
}

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 0.52em,
  below: 0.52em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt)
  #grid(
    columns: (1fr, 3.4em),
    align(center + horizon)[#body],
    align(right + horizon, text(size: 9pt, fill: ink-soft)[#if num != "" [（#num）]]),
  )
]

// 无编号行间公式
#let eqblock(body) = block(
  width: 100%,
  above: 0.5em,
  below: 0.5em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt)
  #align(center)[#body]
]

// ---------- 图片插图 ----------
#let fig(num, body, path, width: 86%) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#image(path, width: width)]
  #v(0.25em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(66))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// 无编号代码图像
#let codefig(path, width: 90%) = block(
  width: 100%,
  above: 0.75em,
  below: 0.75em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt)
  #align(center)[#image(path, width: width)]
]

// ---------- CeTZ 重绘插图 ----------
#let figc(num, body, graphic, width: 86%) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#block(width: width, graphic)]
  #v(0.25em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(66))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 表题 ----------
#let tabcap(num, body) = block(
  width: 100%,
  above: 0.85em,
  below: 0.38em,
  breakable: false,
  sticky: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(66))[#text(weight: "bold", fill: accent)[表 #num]　#body]
  ]
]

// 图像型表格
#let tabimg(num, body, path, width: 90%) = block(
  width: 100%,
  above: 0.7em,
  below: 0.85em,
  breakable: false,
)[
  #tabcap(num, body)
  #align(center)[#image(path, width: width)]
]

// ---------- 参考文献条目 ----------
#let bibitem(num, body) = block(
  width: 100%,
  above: 0.24em,
  below: 0.24em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  #set text(size: 9.1pt)
  #grid(
    columns: (1.8em, 1fr),
    column-gutter: 0.35em,
    align(right + top)[[#num]],
    body,
  )
]

// ---------- 摘要 ----------
#let abstract-box(body) = block(
  width: 100%,
  inset: (x: 0.75em, y: 0.55em),
  above: 0.7em,
  below: 0.85em,
  fill: accent-soft,
  radius: 2pt,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.55em)
  #set text(size: 9.6pt)
  #body
]

// ---------- 练习标题 ----------
#let exer(num, title) = block(
  width: 100%,
  above: 1.0em,
  below: 0.38em,
  breakable: false,
  sticky: true,
)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.8pt, fill: accent)[练习 #num　#title]
]

// ---------- 符号说明/术语表 ----------
#let notation-box(title, body) = block(
  width: 100%,
  above: 0.7em,
  below: 0.9em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.5em)
  #set text(size: 9.2pt)
  #block(below: 0.4em)[#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.4pt, fill: accent)[#title]]
  #body
]

// ---------- 中文列表 ----------
#let zlist(ordered: true, ..items) = block(
  width: 100%,
  above: 0.35em,
  below: 0.55em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #let n = items.pos().len()
  #for (i, it) in items.pos().enumerate() [
    #grid(
      columns: (auto, 1fr),
      row-gutter: 0.72em,
    column-gutter: 0.55em,
      align: (right + top, left + top),
      [#if ordered [#(i + 1).] else [#sym.bullet]],
      it,
    )
    #if i < n - 1 [ #v(0.72em) ]
  ]
]

// 紧凑分隔
#let hsep = h(0.55em)
