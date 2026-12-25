// ============================================================
//  《量子场论中的散射振幅》中文译本 —— 版式与组件
//  Simon Badger, Johannes Henn, Jan Christoph Plefka, Simone Zoia
// ============================================================

#let accent = rgb("#1a3c6e")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(175)

// 章号：1–5 为正文/习题解答，第 6 章为附录 A
#let chap-label(n) = {
  if n <= 5 { str(n) } else if n == 6 { "A" } else { str(n) }
}
#let chap-prefix(n) = {
  if n <= 5 { "第 " + str(n) + " 章" } else if n == 6 { "附录 A" } else { str(n) }
}

#let book(body) = {
  set document(title: "量子场论中的散射振幅", author: "Simon Badger 等")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC", "New Computer Modern"),
    size: 10.2pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.8em,
    spacing: 0.95em,
    first-line-indent: (amount: 2em, all: true),
  )
  // 公式按章编号，如 (1.2)
  set math.equation(numbering: n => context {
    let ch = counter(heading).get()
    if ch.len() > 0 {
      "(" + chap-label(ch.first()) + "." + str(n) + ")"
    } else {
      "(" + str(n) + ")"
    }
  })
  set heading(numbering: (..nums) => {
    let n = nums.pos()
    if n.len() == 1 { chap-prefix(n.at(0)) }
    else if n.len() == 2 { chap-label(n.at(0)) + "." + str(n.at(1)) }
    else if n.len() == 3 { chap-label(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) }
    else if n.len() == 4 { chap-label(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) + "." + str(n.at(3)) }
    else { n.map(str).join(".") }
  })
  // 表号按章编号：如 表 1.1、表 4.1
  set figure(numbering: n => context {
    let ch = counter(heading).get()
    if ch.len() > 0 { chap-label(ch.first()) + ".1" } else { str(n) }
  })
  show heading: set text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 21pt, fill: accent, it)
      #v(0.35em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 14pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12pt, fill: rgb("#24496f"), it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11pt, fill: rgb("#24496f"), it)
  ]
  // 页眉：书名 + 当前章名
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let hs = query(heading.where(level: 1).before(here()))
      let name = if hs.len() > 0 { hs.last().body } else { [量子场论中的散射振幅] }
      set text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 8.2pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[量子场论中的散射振幅],
        align(right)[#name],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

// ---------- 盒子与定理类环境 ----------
#let gray-box(body) = block(
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 2.2pt + rgb("#7a9cc0")),
  inset: (left: 0.85em, right: 0.75em, top: 0.55em, bottom: 0.55em),
  above: 0.85em,
  below: 0.85em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #body
]

#let important-box(title, body) = block(
  width: 100%,
  fill: rgb("#f6f2ea"),
  stroke: (left: 2.2pt + rgb("#b07a2a")),
  inset: (left: 0.85em, right: 0.75em, top: 0.55em, bottom: 0.55em),
  above: 0.85em,
  below: 0.85em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(weight: "bold", fill: rgb("#8a5a12"))[#title]
  #v(-0.1em)
  #body
]

#let example-box(title, body) = block(
  width: 100%,
  fill: rgb("#f2f7f3"),
  stroke: (left: 2.2pt + rgb("#4f8a5c")),
  inset: (left: 0.85em, right: 0.75em, top: 0.55em, bottom: 0.55em),
  above: 0.85em,
  below: 0.85em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(weight: "bold", fill: rgb("#2f6b3d"))[#title]
  #v(-0.1em)
  #body
]

#let exer-box(num, body) = block(
  width: 100%,
  fill: rgb("#f2f7fc"),
  stroke: (left: 2.2pt + rgb("#2f6497")),
  inset: (left: 0.85em, right: 0.75em, top: 0.55em, bottom: 0.55em),
  above: 0.85em,
  below: 0.85em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(weight: "bold", fill: accent)[习题 #num]
  #h(0.5em)
  #body
]

// 无编号行间公式
#let equnnum(body) = {
  set math.equation(numbering: none)
  body
}

// 行内公式中嵌入的费曼图
#let inlineimg(path, h: 2.0em) = box(baseline: 12%, image(path, height: h))

#let fig-box-cetz(num, body, caption) = block(
  width: 100%, breakable: false, above: 1.0em, below: 1.0em,
)[
  #set par(first-line-indent: 0pt)
  #align(center)[#body]
  #v(0.35em)
  #block(width: 90%, inset: (left: 5%, right: 5%))[
    #set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
    #set text(size: 8.8pt)
    #text(weight: "bold")[图 #num　]#caption
  ]
]

// 带图注的插图（图号由调用处给出，沿用原书编号）
#let fig-box(num, path, caption, width: 82%, h: auto) = block(
  width: 100%,
  breakable: false,
  above: 1.0em,
  below: 1.0em,
)[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #image(path, width: width, height: h)
  ]
  #v(0.35em)
  #block(width: 90%, inset: (left: 5%, right: 5%))[
    #set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
    #set text(size: 8.8pt)
    #text(weight: "bold")[图 #num　]#caption
  ]
]

// 参考文献条目（悬挂缩进）
#let ref-item(num, body) = block(
  width: 100%,
  above: 0.35em,
  below: 0.35em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em, hanging-indent: 2.2em)
  #set text(size: 9pt)
  #h(0.2em)#text(weight: "bold")[\[#num\]] #h(0.3em)#body
]
