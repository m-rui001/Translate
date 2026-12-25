// ============================================================
//  《稀疏线性系统算法》中文译本 —— 版式与自定义组件
//  Jennifer Scott, Miroslav Tůma
//  Algorithms for Sparse Linear Systems (Birkhäuser/Springer, 2023)
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#1f4e5f")
#let accent2 = rgb("#2f6f8f")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let box-bg = luma(247)

// ---------- 书籍包装 ----------
#let book(body) = {
  set document(title: "稀疏线性系统算法", author: "Jennifer Scott, Miroslav Tůma")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.3pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.95em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")

  // 一级标题：章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, fill: accent, it)
      #v(0.3em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.6pt, fill: accent, it)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]

  // 数学公式不自动编号（采用手动 eqn）
  set math.equation(numbering: none)

  // 页眉
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      if hs.len() > 0 {
        let b = hs.last().body
        let name = if b.func() == text { b.text } else { b }
        set text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 8.2pt, fill: ink-soft)
        grid(
          columns: (1fr, auto),
          align(left)[稀疏线性系统算法],
          align(right)[#name],
        )
        v(-3pt)
        line(length: 100%, stroke: 0.4pt + rule-gray)
      }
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
    columns: (1fr, 3.0em),
    align(center + horizon)[#body],
    align(right + horizon, text(size: 9pt, fill: ink-soft)[(#num)]),
  )
]

// ---------- 定理类环境 ----------
#let thm(kind, num, body, note: none, fill: rgb("#f2f7fc"), bar: rgb("#2f6497")) = block(
  width: 100%,
  fill: fill,
  stroke: (left: 2.2pt + bar),
  inset: (left: 0.85em, right: 0.75em, top: 0.5em, bottom: 0.5em),
  above: 0.85em,
  below: 0.85em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(weight: "bold", fill: accent)[#kind #num]
  #if note != none [
    #h(0.35em)#text(weight: "bold", fill: accent)[（#note）]
  ]
  #h(0.45em)#body
]

// 无编号的观察/注记框
#let remark(title, body, fill: luma(247), bar: luma(150), breakable: true) = block(
  width: 100%,
  fill: fill,
  stroke: (left: 1.8pt + bar),
  inset: (left: 0.8em, right: 0.7em, top: 0.45em, bottom: 0.45em),
  above: 0.8em,
  below: 0.8em,
  breakable: breakable,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(weight: "bold", fill: accent)[#title]#h(0.4em)#body
]

// ---------- 证明 ----------
#let proof(body) = block(
  width: 100%,
  inset: (left: 0.4em, right: 0.4em, top: 0.15em, bottom: 0.15em),
  above: 0.6em,
  below: 0.7em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(weight: "bold")[证明]#h(0.35em)#body#h(0.35em)#sym.square
]

// 待证命题（结论 + 证明）
#let prop(kind, num, note: none, body) = thm(kind, num, body, note: note, fill: rgb("#f7f9fb"), bar: rgb("#4a7ba6"))

// ---------- 插图 ----------
#let fig(num, caption, body, width: 86%) = block(
  width: 100%,
  above: 1.0em,
  below: 0.95em,
  breakable: false,
)[
  #align(center, block(width: width, align(center, body)))
  #v(0.45em)
  #align(center, block(width: 88%)[
    #set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
    #set text(size: 9pt, fill: luma(35))
    #text(weight: "bold")[图 #num]　#caption
  ])
]

// 图注中英文对照小字（可选）
#let fignote(body) = block(width: 88%, above: 0.25em)[
  #set par(first-line-indent: 0pt, leading: 0.7em, justify: true)
  #set text(size: 8.4pt, fill: luma(80))
  #body
]

// ---------- 算法伪代码 ----------
// lines 元素为 (indent, code, comment); comment 可为 none
#let algo(num, title, input: none, output: none, lines: ()) = block(
  width: 100%,
  breakable: false,
  above: 0.95em,
  below: 0.95em,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #set text(size: 8.8pt)
  #line(length: 100%, stroke: 0.75pt + luma(60))
  #v(0.2em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.3pt)[算法 #num],
    text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", size: 9.3pt)[#title],
  )
  #if input != none [
    #v(0.12em)
    #text(weight: "bold")[输入：] #input
  ]
  #if output != none [
    #v(0.05em)
    #text(weight: "bold")[输出：] #output
  ]
  #v(0.3em)
  #line(length: 100%, stroke: 0.4pt + luma(150))
  #v(0.28em)
  #for (i, ln) in lines.enumerate() {
    let lvl = ln.at(0, default: 0)
    let code = ln.at(1, default: none)
    let com = ln.at(2, default: none)
    grid(
      columns: (1.7em, 1fr, auto),
      column-gutter: 0.35em,
      align: (right + top, left + top, right + top),
      text(size: 7.8pt, fill: luma(110))[#(i + 1)],
      pad(left: lvl * 1.35em, code),
      if com != none {
        text(size: 7.9pt, fill: luma(80))[▷ #com]
      } else { [] },
    )
  }
  #v(0.28em)
  #line(length: 100%, stroke: 0.75pt + luma(60))
]

// 算法续行/单行（个别行特别长时可手动拆行）
#let AL(lvl, code, com: none) = (lvl, code, com)

// ---------- 项目符号列表（grid 对齐） ----------
#let bullets(items) = {
  set par(first-line-indent: 0pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.55em,
    align: (left + top, left + top),
    ..items.map(it => (text(fill: accent)[•], it)).flatten()
  )
}

// 编号列表：items 为内容数组，自动编号
#let numlist(items, start: 1) = {
  set par(first-line-indent: 0pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.55em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (text(size: 9.5pt)[#(i + start).], it)).flatten()
  )
}

// ---------- 引文块 ----------
#let quote-box(body, source: none) = block(
  width: 92%,
  inset: (left: 1.0em, right: 0.5em, top: 0.2em, bottom: 0.2em),
  above: 0.7em,
  below: 0.7em,
  stroke: (left: 1.3pt + rule-gray),
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #set text(size: 9.7pt, fill: luma(50))
  #body
  #if source != none [
    #h(0.4em)#text(size: 9pt)[—— #source]
  ]
]

// ---------- 矩阵模式图（星号/填充块）辅助 ----------
// 详见各图 CeTZ 代码

// ---------- 封面与扉页 ----------
#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm), header: none)[
    #set par(first-line-indent: 0pt, justify: false)
    #v(3.4cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: luma(90), tracking: 0.08em)[NEČAS CENTER SERIES]
      #v(1.6em)
      #line(length: 30%, stroke: 0.8pt + accent2)
      #v(1.4em)
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 34pt, weight: "bold", fill: accent)[稀疏线性系统算法]
      #v(0.9em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, fill: luma(60))[Algorithms for Sparse Linear Systems]
      #v(1.5em)
      #line(length: 30%, stroke: 0.8pt + accent2)
      #v(2.6em)
      #text(size: 13pt)[Jennifer Scott　·　Miroslav Tůma　著]
      #v(0.7em)
      #text(size: 12pt)[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, fill: luma(105))[Birkhäuser / Springer, 2023（2024 年更正版）]
      #v(0.25em)
      #text(size: 9.5pt, fill: luma(105))[CC BY 4.0 开放获取]
    ]
  ]
}

#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.6cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[稀疏线性系统算法]
      #v(0.8em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 11.5pt, fill: luma(80))[Algorithms for Sparse Linear Systems]
      #v(2.0em)
      #text(size: 11pt)[Jennifer Scott　·　Miroslav Tůma　著]
      #v(0.5em)
      #text(size: 11pt)[坟头草　译]
    ]
    #v(1.5cm)
    #pad(left: 1.2cm, right: 1.2cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.4pt, fill: luma(65))[
        本书据 Jennifer Scott 与 Miroslav Tůma 所著 *Algorithms for Sparse Linear Systems*（Birkhäuser/Springer，2023；2024 年更正版，Nečas Center Series）译出。
        原书以 Creative Commons Attribution 4.0 International License（CC BY 4.0）开放获取，书号 ISBN 978-3-031-25819-0，电子书号 ISBN 978-3-031-25820-6，
        见 #link("https://doi.org/10.1007/978-3-031-25820-6")[https://doi.org/10.1007/978-3-031-25820-6]。
        译文仅供学习交流，保留原著署名并遵循相同许可条款。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

// ---------- 常用算子 ----------
#let nnz = math.upright("nz")
#let adj = math.upright("adj")
#let Reach = math.upright("Reach")
#let parent = math.upright("parent")
#let child = math.upright("child")
#let col = math.upright("col")
#let row = math.upright("row")
#let band = math.upright("band")
#let env = math.upright("env")
#let chol = math.upright("chol")
#let lu = math.upright("lu")
#let nnzl = math.upright("nnz")
#let diag = math.upright("diag")
#let perm = math.upright("perm")
#let trace = math.upright("trace")
#let rank = math.upright("rank")
#let sign = math.upright("sign")
#let argmin = math.upright("arg min")
#let argmax = math.upright("arg max")
#let diam = math.upright("diam")
#let depth = math.upright("depth")
#let level = math.upright("level")
#let mask = math.upright("mask")
#let done = math.upright("done")
#let visited = math.upright("visited")
#let order = math.upright("order")
#let fst = math.upright("fst")
