// ============================================================
//  《非线性声学》（Nonlinear Acoustics, 3rd ed.）中文译本版式
//  原著编者：Mark F. Hamilton, David T. Blackstock
//  中文翻译：坟头草
// ============================================================

#import "figure_map.typ": fig-files, tab-files
#import "cetz_figs.typ": *

#let cetz-figs = (
  "4.3": fig-cetz-4-3,
  "4.8": fig-cetz-4-8,
  "12.1": fig-cetz-12-1,
  "14.1": fig-cetz-14-1,
)

#let c-accent = rgb("#1b3a5b")
#let c-soft = rgb("#eef2f7")
#let ink-soft = luma(75)

// ---------- 行间公式（编号右对齐） ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0em, justify: false)
  #grid(
    columns: (1fr, 2.6em),
    column-gutter: 8pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9pt, fill: ink-soft)[（#num）]),
  )
]

// ---------- 插图 ----------
#let fig(num, cap) = {
  let entry = fig-files.at(num, default: none)
  block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #set par(first-line-indent: 0em, justify: false)
    #if num in cetz-figs {
      align(center, cetz-figs.at(num)())
    } else if entry != none {
      align(center, image(entry.at(0), width: entry.at(1) * 100%))
    } else {
      align(center)[#text(fill: red)[[缺图 #num]]]
    }
    #v(0.35em)
    #align(center, block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.72em)
      #set text(size: 9.2pt)
      #text(weight: "bold")[图 #num]　#cap
    ])
  ]
}

// ---------- 表格（表题在上，表身以原书表格图片给出） ----------
#let tab(num, cap) = {
  let entry = tab-files.at(num, default: none)
  block(width: 100%, breakable: false, above: 1.0em, below: 0.7em)[
    #set par(first-line-indent: 0em, justify: false)
    #align(center, block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.72em)
      #set text(size: 9.2pt)
      #text(weight: "bold")[表 #num]　#cap
    ])
    #v(0.35em)
    #if entry != none {
      align(center, image(entry.at(0), width: entry.at(1) * 100%))
    } else {
      align(center)[#text(fill: red)[[缺表 #num]]]
    }
  ]
}

#let tabnote(body) = block(
  width: 92%,
  above: 0.15em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.68em)
  #set text(size: 8.8pt, fill: ink-soft)
  #body
]

// ---------- 脚注 ----------
#set footnote(numbering: "1")
#show footnote.entry: set text(size: 8.6pt)
#show footnote.entry: set par(first-line-indent: 0em, justify: true, leading: 0.7em)

// ---------- 标题 ----------
#set heading(numbering: none)
#show heading: set text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", fill: c-accent)
#show heading: set block(sticky: true)
#show heading.where(level: 1): it => block(
  width: 100%, above: 0.1em, below: 1.2em, sticky: true,
  align(center)[
    #text(size: 17pt, it)
    #v(0.55em)
    #line(length: 32%, stroke: 0.6pt + c-accent)
  ],
)
#show heading.where(level: 2): it => block(
  above: 1.15em, below: 0.55em, sticky: true,
  text(size: 13.5pt, it),
)
#show heading.where(level: 3): it => block(
  above: 0.95em, below: 0.45em, sticky: true,
  text(size: 11.6pt, it),
)
#show heading.where(level: 4): it => block(
  above: 0.8em, below: 0.35em, sticky: true,
  text(size: 10.6pt, it),
)

// ---------- 目录样式 ----------
#show outline.entry.where(level: 1): it => {
  v(0.55em, weak: true)
  strong(it)
}
#show outline.entry.where(level: 2): it => {
  pad(left: 1.2em, it)
}
#show outline.entry.where(level: 3): it => {
  pad(left: 2.4em, text(size: 9.6pt, it))
}

// ---------- 章首引言/提示框（备用） ----------
#let keybox(title, body) = block(
  width: 100%, breakable: true, above: 0.8em, below: 0.8em,
  fill: c-soft, stroke: (left: 2pt + c-accent),
  inset: (x: 10pt, y: 7pt),
)[
  #set par(first-line-indent: 0em, leading: 0.82em)
  #if title != none {
    text(weight: "bold", fill: c-accent, title)
    v(0.25em)
  }
  body
]

// 开放获取许可说明（章末）
#let openaccess(body) = block(
  width: 100%, above: 0.9em, below: 0.6em,
)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.72em)
  #set text(size: 8.6pt, fill: luma(85))
  #body
]

// 引文块
#let bquote(body) = block(
  width: 94%, above: 0.7em, below: 0.7em,
  inset: (left: 12pt, right: 8pt, top: 4pt, bottom: 4pt),
  stroke: (left: 1.6pt + luma(185)),
)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.85em)
  #set text(size: 9.8pt)
  #body
]
