// ============================================================
//  《航空航天结构健康监测损伤检测系统》中文译本 —— 版式与组件
//  Markus G. R. Sause, Elena Jasiūnienė (eds.), Springer 2021
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#16324f")
#let accent2 = rgb("#2f6497")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(170)
#let figroot = "figures/"

#let book(body) = {
  set document(title: "航空航天结构健康监测损伤检测系统", author: "Markus G. R. Sause, Elena Jasiūnienė 编；坟头草 译")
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
    leading: 0.85em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)

  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 章标题（一级）
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.3em, below: 1.4em, breakable: false)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, fill: accent, it.body)
      #v(0.34em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 节标题（二级）
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.4pt, fill: accent, it.body)
  ]
  // 小节标题（三级）
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: accent2, weight: "bold", it.body)
  ]

  // 页眉：书名 + 章名
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let chs = query(heading.where(level: 1).before(here()))
      let name = if chs.len() > 0 { chs.last().body } else { [航空航天结构健康监测损伤检测系统] }
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[航空航天结构健康监测损伤检测系统],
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
  above: 0.55em,
  below: 0.55em,
  breakable: false,
)[
  #grid(
    columns: (1fr, 3.2em),
    align(center + horizon)[#body],
    align(right + horizon, text(size: 9pt, fill: ink-soft)[(#num)]),
  )
]

// ---------- 图片插图 ----------
#let fig(num, body, width: 86%) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#image(figroot + "fig_" + num.replace(".", "_") + ".png", width: width)]
  #v(0.28em)
  #block(width: 88%)[
    #set align(left)
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- CeTZ 重绘插图 ----------
#let figc(num, body, width: 88%, graphic) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#block(width: width, graphic)]
  #v(0.28em)
  #block(width: 88%)[
    #set align(left)
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 表题 ----------
#let tabcap(num, body) = block(
  width: 100%,
  above: 0.9em,
  below: 0.4em,
  breakable: false,
  sticky: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set align(left)
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold", fill: accent)[表 #num]　#body]
  ]
]

// 表注
#let tabnote(body) = block(
  width: 100%,
  above: 0.35em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set align(left)
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.2pt, fill: luma(72), body)
  ]
]

// ---------- 参考文献条目 ----------
#let bibitem(num, body) = block(
  width: 100%,
  above: 0.26em,
  below: 0.26em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  #set text(size: 9.1pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    align(right)[[#num]],
    body,
  )
]

// ---------- 列表 ----------
#let numlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
  let n = items.pos().len()
  for (i, it) in items.pos().enumerate() {
    grid(
      columns: (1.4em, 1fr),
      column-gutter: 0.35em,
      align: (right + top, left + top),
      text(fill: accent)[#(i + 1).],
      it,
    )
  }
}

#let bulletlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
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

// ---------- 小号说明块 ----------
#let notebox(body) = block(
  width: 100%,
  inset: (x: 0.8em, y: 0.55em),
  above: 0.7em,
  below: 0.7em,
  fill: accent-soft,
  radius: 2pt,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.2pt)
  #body
]
