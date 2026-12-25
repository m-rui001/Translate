// ============================================================
//  《反馈系统：面向科学家与工程师的导论》中文译本 —— 版式与组件
//  Karl Johan Åström & Richard M. Murray, Feedback Systems, 2nd ed.
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#1a3c6e")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(175)
#let figroot = "/figures/"

#let book(body) = {
  set document(title: "反馈系统：面向科学家与工程师的导论", author: "Karl Johan Åström, Richard M. Murray；坟头草 译")
  set page(
    paper: "a4",
    margin: (inside: 2.05cm, outside: 1.75cm, top: 2.15cm, bottom: 1.95cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.2pt,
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

  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")

  // 章标题（一级）
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.4em, below: 1.5em, breakable: false)[
      #set par(first-line-indent: 0pt)
      #text(size: 21pt, fill: accent, it.body)
      #v(0.35em)
      #line(length: 100%, stroke: 1.15pt + accent)
    ]
  }
  // 节标题（二级）
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 14pt, fill: accent, it.body)
  ]
  // 小节标题（三级）
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: rgb("#24496f"), it.body)
  ]

  // 页眉：书名 + 章名；页脚：页码
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let chs = query(heading.where(level: 1).before(here()))
      let name = if chs.len() > 0 { chs.last().body } else { [反馈系统] }
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[反馈系统：面向科学家与工程师的导论],
        align(right)[#name],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 0.5em,
  below: 0.5em,
  breakable: false,
)[
  #grid(
    columns: (1fr, 3.4em),
    align(center + horizon)[#body],
    align(right + horizon, text(size: 8.8pt, fill: ink-soft)[#if num != "" [(#num)]]),
  )
]

// ---------- 题记（章首引语） ----------
#let epigraph(body) = block(
  width: 96%,
  inset: (left: 1.1em, right: 0.6em, top: 0.35em, bottom: 0.35em),
  above: 0.85em,
  below: 0.95em,
  stroke: (left: 1.6pt + accent.lighten(35%)),
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.6pt, fill: luma(58))
  #body
]

// ---------- 插图 ----------
#let fig(num, width: 80%, body) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#image(figroot + "f_" + num.replace(".", "_") + ".png", width: width)]
  #v(0.28em)
  #align(center)[
    #block(width: 88%)[
      #set align(left)
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold")[图 #num]　#body]
    ]
  ]
]

// ---------- 表格（图像版，或上表题 + 原生表格） ----------
#let tab(num, width: 15cm, body) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[
    #block(width: 88%)[
      #set align(left)
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold")[表 #num]　#body]
    ]
  ]
  #v(0.3em)
  #align(center)[#image(figroot + "t_" + num.replace(".", "_") + ".png", width: width)]
]

// 原生表格标题（表格内容用 Typst table 排版时）
#let tabcap(num, body) = block(
  width: 100%,
  above: 0.9em,
  below: 0.35em,
  breakable: false,
  sticky: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[
    #block(width: 88%)[
      #set align(left)
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold")[表 #num]　#body]
    ]
  ]
]

// ---------- 参考文献条目 ----------
#let bibitem(num, body) = block(
  width: 100%,
  above: 0.3em,
  below: 0.3em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.76em)
  #set text(size: 9.2pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    align(right)[[#num]],
    body,
  )
]
