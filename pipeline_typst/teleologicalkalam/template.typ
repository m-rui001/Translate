// ============================================================
//  《再论目的论论证与卡拉姆宇宙论论证》中文译本 —— 版式与组件
//  Andrew Loke, The Teleological and Kalam Cosmological Arguments Revisited
//  Palgrave Macmillan / Springer Nature, 2022
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#16283f")
#let accent2 = rgb("#2f5d86")
#let gold = rgb("#a8792c")
#let ink-soft = luma(95)
#let rule-gray = luma(180)

#let book(body) = {
  set document(
    title: "再论目的论论证与卡拉姆宇宙论论证",
    author: "安德鲁·洛克（Andrew Loke）著；坟头草 译",
  )
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.1cm, bottom: 2.0cm),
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
    leading: 0.85em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none, outlined: true, bookmarked: true)

  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 章标题（一级）：单行文本，视觉装饰交给 show 规则
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.25em, below: 1.55em, breakable: false)[
      #set par(first-line-indent: 0pt, leading: 0.65em)
      #text(size: 8.6pt, weight: "regular", fill: luma(95))[PALGRAVE 宗教哲学前沿]
      #v(0.5em)
      #text(size: 19.5pt, fill: accent, it.body)
      #v(0.42em)
      #line(length: 100%, stroke: 1.1pt + accent)
      #v(0.16em)
      #line(length: 26%, stroke: 0.6pt + gold)
    ]
  }
  // 节标题（二级）
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.68em, width: 100%, breakable: false)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.0pt, fill: accent, it.body)
  ]
  // 小节标题（三级）
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.42em, width: 100%, breakable: false)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it.body)
  ]

  // 页眉：书名 + 章名
  set page(header: context {
    let pg = counter(page).get().first()
    if pg > 1 {
      let chs = query(heading.where(level: 1).before(here()))
      let name = if chs.len() > 0 { chs.last().body } else { [再论目的论论证与卡拉姆宇宙论论证] }
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.7pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[再论目的论论证与卡拉姆宇宙论论证],
        align(right)[#name],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })

  // 脚注
  set footnote(numbering: "1")
  show footnote.entry: it => block(width: 100%, above: 0.36em, below: 0.3em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.42em)
    #set text(size: 8.5pt, fill: luma(55))
    #it
  ]

  body
}

// ---------- 图注 ----------
#let figcap(num, body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.9em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.0pt, fill: luma(68))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 表注 ----------
#let tabcap(num, body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.85em,
  breakable: false,
)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.0pt, fill: luma(68))[#text(weight: "bold", fill: accent)[表 #num]　#body]
  ]
]

// ---------- 参考文献条目 ----------
#let bibentry(body) = block(
  width: 100%,
  above: 0.16em,
  below: 0.16em,
  breakable: true,
)[
  #par(first-line-indent: 0pt, justify: false, leading: 0.72em, hanging-indent: 1.2em, text(size: 9.2pt, body))
]

// ---------- 编号列表（1. 2. 3.）----------
#let numlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.42em)
  for (i, it) in items.pos().enumerate() {
    grid(
      columns: (1.55em, 1fr),
      column-gutter: 0.35em,
      align: (right + top, left + top),
      text(fill: accent)[#(i + 1).],
      it,
    )
  }
}

// ---------- 论证前提列表（(1) (2) ...）----------
#let arglist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.38em)
  for (i, it) in items.pos().enumerate() {
    grid(
      columns: (2.15em, 1fr),
      column-gutter: 0.32em,
      align: (right + top, left + top),
      text(fill: accent)[(#(i + 1))],
      it,
    )
  }
}

// ---------- 无编号项目列表 ----------
#let bulletlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.42em)
  for it in items.pos() {
    grid(
      columns: (0.9em, 1fr),
      column-gutter: 0.35em,
      align: (center + top, left + top),
      text(fill: accent)[•],
      it,
    )
  }
}

// ---------- 自定义标号列表（如 P1、1.1.1）----------
#let labellist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.42em)
  for pair in items.pos() {
    let lab = pair.at(0)
    let body = pair.at(1)
    grid(
      columns: (3.1em, 1fr),
      column-gutter: 0.36em,
      align: (right + top, left + top),
      text(fill: accent, size: 9.4pt)[#lab],
      body,
    )
  }
}

// ---------- 悬挂缩进块 ----------
#let hang(body) = block(width: 100%, above: 0.4em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #body
]

// ---------- 引文块 ----------
#let quote(body) = block(
  width: 100%,
  inset: (left: 1.5em, right: 0.5em, y: 0.12em),
  above: 0.62em,
  below: 0.62em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.5em, justify: true)
  #set text(size: 9.6pt)
  #body
]
