// ============================================================
//  《理解声学：实验主义者视角的声音与振动》中文译本版式
//  Steven L. Garrett, Understanding Acoustics: An Experimentalist's
//  View of Sound and Vibration, 2nd ed., Springer/ASA Press, 2020
// ============================================================

#import "figure_map.typ": fig-map
#import "tab_bodies.typ": tab-bodies

#let accent = rgb("#1e4d7b")
#let accent2 = rgb("#8a3b2a")
#let ink-soft = luma(70)
#let sans = ("Noto Sans SC", "Times New Roman")

// ---------- 全书基础样式（必须通过 #show: book 生效） ----------
#let book(body) = {
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.4pt,
    weight: 400,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.80em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: sans, weight: "bold", fill: accent)
  show heading.where(level: 1): it => block(
    width: 100%, above: 0.35em, below: 1.1em, sticky: true,
    align(center)[
      #text(size: 18pt, it)
      #v(0.45em)
      #line(length: 30%, stroke: 0.7pt + accent)
    ],
  )
  show heading.where(level: 2): it => block(
    above: 1.05em, below: 0.50em, sticky: true,
    text(size: 13.2pt, it),
  )
  show heading.where(level: 3): it => block(
    above: 0.85em, below: 0.40em, sticky: true,
    text(size: 11.4pt, it),
  )
  show heading.where(level: 4): it => block(
    above: 0.70em, below: 0.30em, sticky: true,
    text(size: 10.4pt, it),
  )
  // 目录样式
  show outline.entry.where(level: 1): it => { v(0.45em, weak: true); strong(it) }
  show outline.entry.where(level: 2): it => pad(left: 1.2em, it)
  // 脚注
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.35em)
  // 列表/编号列表行距与缩进
  show enum: set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
  show list: set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
  show table: set text(font: ("Times New Roman", "Noto Serif SC"))
  body
}

// ---------- 章首 ----------
#let chapter-head(n, zh, en) = {
  heading(level: 1, outlined: true, bookmarked: true)[第 #n 章　#zh]
  align(center)[
    #text(size: 9.6pt, fill: luma(95))[#en]
  ]
  v(0.45em)
}

// ---------- 部分扉页 ----------
#let part-page(kicker, zh, en) = block(
  width: 100%, above: 6.2cm, below: 2cm,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(font: sans, size: 13pt, fill: accent)[#kicker]
    #v(0.75em)
    #heading(level: 1, outlined: true, bookmarked: true)[#zh]
    #v(0.35em)
    #text(size: 11pt, fill: luma(95))[#en]
  ]
]

// ---------- 编号行间公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.78em,
  below: 0.78em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.0pt, fill: ink-soft)[#if num != "" [（#num）]]),
  )
]

// ---------- 图块 ----------
#let fitimg(src, width: 80%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

#let fig(num, cap) = {
  let entry = fig-map.at(num, default: none)
  block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
    #if entry != none {
      align(center, fitimg(entry.at(0), width: entry.at(1) * 100%))
    } else {
      align(center)[#text(fill: red)[［缺图 #num］]]
    }
    #v(0.32em)
    #align(center, block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.2pt, fill: luma(45))
      #text(weight: "bold")[图 #num]　#cap
    ])
  ]
}

// ---------- 表块 ----------
#let tab(num, cap) = {
  block(width: 100%, breakable: true, above: 0.95em, below: 0.85em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, block(width: 90%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.2pt, fill: luma(45))
      #text(weight: "bold")[表 #num]　#cap
    ])
    #v(0.30em)
    #if num in tab-bodies {
      set text(size: 8.7pt)
      set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.30em)
      align(center, tab-bodies.at(num))
    } else {
      align(center)[#text(fill: red)[［缺表 #num］]]
    }
  ]
}

#let tabnote(body) = block(
  width: 88%, above: 0.2em, below: 0.8em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.5pt, fill: ink-soft)
  #body
]

// ---------- 习题条目 ----------
#let exer(n, body) = block(
  width: 100%, above: 0.55em, below: 0.45em, breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.42em, hanging-indent: 1.75em)
  #grid(
    columns: (1.75em, 1fr),
    column-gutter: 0pt,
    align: (left + top, left + top),
    text(weight: "bold")[#n.],
    [#body],
  )
]

// ---------- 章首题词 ----------
#let epigraph(body) = block(
  width: 90%, above: 0.9em, below: 1.0em,
  inset: (left: 10pt, right: 4pt),
  stroke: (left: 1.4pt + luma(180)),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.80em, spacing: 0.45em)
  #set text(size: 9.7pt, fill: luma(55))
  #body
]

// ---------- 前置部分辅助 ----------
#let smallblock(body) = block(
  width: 100%, above: 0.6em, below: 0.6em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.45em)
  #set text(size: 8.8pt, fill: luma(45))
  #body
]

#let dedication(body) = block(
  width: 100%, above: 3.2cm, below: 3.2cm,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.9em)
  #set text(size: 12pt)
  #align(center, body)
]

// ---------- 开放获取声明 ----------
#let openaccess(body) = block(
  width: 100%, above: 0.8em, below: 0.4em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.70em)
  #set text(size: 8.4pt, fill: luma(85))
  #body
]

// ---------- 索引条目 ----------
#let idxletter(s) = block(
  width: 100%, above: 0.55em, below: 0.22em, sticky: true,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(font: sans, weight: "bold", size: 9.6pt, fill: accent)[#s]
]

#let idxitem(lvl, body) = block(
  width: 100%, above: 0.26em, below: 0.26em, breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 1.25em, spacing: 0.08em)
  #set text(size: 8.2pt)
  #pad(left: lvl * 0.95em, body)
]
