// ============================================================
//  《静态分析导论：抽象解释视角》中文译本 —— 版式模板
//  Xavier Rival, Kwangkeun Yi · The MIT Press, 2020
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#123c4a")
#let accent2 = rgb("#1d6a76")
#let accent3 = rgb("#8a5a2b")
#let accent-soft = rgb("#eef5f6")
#let thm-soft = rgb("#f6f4ee")
#let ink-soft = luma(95)
#let rule-gray = luma(175)
#let figroot = "figures/"
#let booktitle = "静态分析导论：抽象解释视角"

#let book(body) = {
  set document(title: booktitle, author: "Xavier Rival、Kwangkeun Yi 著；坟头草 译")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.9cm, top: 2.15cm, bottom: 2.0cm),
    numbering: none,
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

  // 一级标题：章 / 附录 / 参考文献 / 索引
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.25em, below: 1.35em, breakable: false)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, fill: accent, it.body)
      #v(0.32em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.75em, below: 0.32em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: accent2, weight: "bold", it.body)
  ]

  // 代码块
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(247),
    stroke: (left: 1.3pt + luma(170)),
    inset: (x: 0.7em, y: 0.5em),
    radius: 1pt,
    above: 0.55em,
    below: 0.55em,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.42em)
    #set text(font: ("Consolas", "DejaVu Sans Mono", "Noto Sans Mono CJK SC"), size: 8.6pt, lang: "en")
    #it
  ]
  show raw: set text(font: ("Consolas", "DejaVu Sans Mono"), size: 9pt, lang: "en")

  body
}

// ---------- 章题 ----------
#let chead(num, title) = heading(level: 1, outlined: true, bookmarked: true)[#num　#title]

// ---------- 节 / 小节 ----------
#let sec(num, title) = heading(level: 2, outlined: true, bookmarked: true)[#num　#title]
#let subsec(num, title) = heading(level: 3, outlined: true, bookmarked: true)[#num　#title]

// ---------- 章首导语 ----------
#let chapgoal(body) = block(
  width: 100%,
  above: 0.7em,
  below: 0.95em,
  breakable: true,
  fill: luma(248),
  stroke: (left: 1.5pt + accent2),
  inset: (x: 0.8em, y: 0.55em),
  radius: 1pt,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.5em)
  #set text(size: 9.8pt)
  #body
]

#let readingnote(body) = block(
  width: 100%,
  above: 0.5em,
  below: 0.8em,
  inset: (left: 0.7em),
  stroke: (left: 0.9pt + luma(150)),
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.4em)
  #set text(size: 9.6pt, fill: luma(60))
  #body
]

// ---------- 定理类环境 ----------
#let envbox(label, num, title, body, color) = block(
  width: 100%,
  above: 0.62em,
  below: 0.62em,
  breakable: true,
  inset: (left: 0.72em, y: 0.08em),
  stroke: (left: 1.2pt + color),
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.55em)
  #set text(size: 10.0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.8pt, fill: color)[#label #num]
  #if title != none [（#title）]
  #h(0.35em)
  #body
]

#let defn(num, body, title: none) = envbox("定义", num, title, body, accent2)
#let thm(num, body, title: none) = envbox("定理", num, title, body, accent)
#let lem(num, body, title: none) = envbox("引理", num, title, body, accent)
#let prop(num, body, title: none) = envbox("命题", num, title, body, accent)
#let cor(num, body, title: none) = envbox("推论", num, title, body, accent)
#let remark(num, body, title: none) = envbox("注", num, title, body, luma(100))
#let example(num, body, title: none) = envbox("例", num, title, body, accent3)
#let notation(num, body, title: none) = envbox("记号", num, title, body, accent2)

#let proof(body) = block(
  width: 100%,
  above: 0.45em,
  below: 0.55em,
  breakable: true,
  inset: (left: 0.72em),
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.5em)
  #set text(size: 9.9pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.8pt, fill: luma(70))[证明]
  #h(0.4em)
  #body
]

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.55em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.8em,
    align: (center + horizon, right + horizon),
    body,
    text(size: 9.6pt)[(#num)],
  )
]

#let mathblock(body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.55em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt)
  #align(center, body)
]

// ---------- 图（原书位图紧边界裁切） ----------
#let fig(num, body, width: 78%, file: none) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[
    #image(
      if file == none { figroot + "fig_" + num.replace(".", "_") + ".png" } else { figroot + file },
      width: width,
    )
  ]
  #v(0.28em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 图（CeTZ 或其他直接给出内容） ----------
#let figc(num, body, width: 86%, graphic) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#block(width: width, graphic)]
  #v(0.28em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 表题 / 表注 ----------
#let tabcap(num, body) = block(
  width: 100%,
  above: 0.85em,
  below: 0.35em,
  breakable: false,
  sticky: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold", fill: accent)[表 #num]　#body]
  ]
]

#let tabnote(body) = block(
  width: 100%,
  above: 0.35em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.2pt, fill: luma(72), body)
  ]
]

// ---------- 列表 ----------
#let numlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
  for (i, it) in items.pos().enumerate() {
    grid(
      columns: (1.37em, 1fr),
      column-gutter: 0.35em,
      align: (right + top, left + top),
      text(fill: accent)[#(i + 1).],
      it,
    )
  }
}

#let bullets(..items) = {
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

#let romlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
  let nums = ([i], [ii], [iii], [iv], [v], [vi], [vii], [viii])
  for (i, it) in items.pos().enumerate() {
    grid(
      columns: (1.55em, 1fr),
      column-gutter: 0.35em,
      align: (right + top, left + top),
      text(fill: accent)[(#nums.at(i))],
      it,
    )
  }
}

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
    columns: (1.9em, 1fr),
    column-gutter: 0.4em,
    align: (right + top, left + top),
    [#num.],
    body,
  )
]

// ---------- 代码块 ----------
#let codeblock(body) = block(
  width: 100%,
  fill: luma(247),
  stroke: (left: 1.3pt + luma(170)),
  inset: (x: 0.7em, y: 0.5em),
  radius: 1pt,
  above: 0.55em,
  below: 0.55em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.42em)
  #set text(font: ("Consolas", "DejaVu Sans Mono"), size: 8.7pt, lang: "en")
  #body
]
