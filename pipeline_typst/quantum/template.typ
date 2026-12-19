// ============================================================
//  《量子计算讲义》中文译本 —— 版式与自定义组件
// ============================================================

#let accent = rgb("#1a3c6e")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(175)

// 章号映射：第 22、23、24 章分别对应附录 A、B、C
#let chap-label(n) = {
  if n <= 21 { str(n) } else if n == 22 { "A" } else if n == 23 { "B" } else if n == 24 { "C" } else { str(n) }
}
#let chap-prefix(n) = {
  if n <= 21 { "第 " + str(n) + " 章" } else { "附录 " + chap-label(n) }
}

#let book(body) = {
  set document(title: "量子计算讲义", author: "Ronald de Wolf")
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
    leading: 0.82em,
    spacing: 1.0em,
    first-line-indent: (amount: 2em, all: true),
  )
  set math.equation(numbering: none)
  set heading(numbering: (..nums) => {
    let n = nums.pos()
    if n.len() == 1 { chap-prefix(n.at(0)) }
    else if n.len() == 2 { chap-label(n.at(0)) + "." + str(n.at(1)) }
    else if n.len() == 3 { chap-label(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) }
    else if n.len() == 4 { chap-label(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) + "." + str(n.at(3)) }
    else { n.map(str).join(".") }
  })
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.35em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 21pt, fill: accent, it)
      #v(0.35em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.72em)[
    #set par(first-line-indent: 0pt)
    #text(size: 14pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.55em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12pt, fill: rgb("#24496f"), it)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.45em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11pt, fill: rgb("#24496f"), it)
  ]
  // 页眉：书名 + 当前章名；页脚：页码
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let hs = query(heading.where(level: 1).before(here()))
      let name = if hs.len() > 0 { hs.last().body } else { [量子计算讲义] }
      set text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 8.2pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[量子计算讲义],
        align(right)[#name],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

// ---------- 定理类环境 ----------
#let thm-box(kind, num, body, title: none, fill: rgb("#f2f7fc"), bar: rgb("#2f6497")) = {
  block(
    width: 100%,
    fill: fill,
    stroke: (left: 2.2pt + bar),
    inset: (left: 0.85em, right: 0.75em, top: 0.55em, bottom: 0.55em),
    above: 0.85em,
    below: 0.85em,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    #text(weight: "bold", fill: accent)[#kind #num]
    #if title != none [
      #text(fill: accent)[（#title）]
    ]
    #h(0.4em)
    #body
  ]
}

#let proof-box(body) = block(
  width: 100%,
  inset: (left: 0.4em, right: 0.4em, top: 0.2em, bottom: 0.2em),
  above: 0.65em,
  below: 0.75em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(weight: "bold")[证明.] #h(0.3em) #body #h(0.3em) #sym.square
]

// ---------- 习题 ----------
#let exercise-item(num, body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.55em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #grid(
    columns: (4.2em, 1fr),
    column-gutter: 0.35em,
    text(weight: "bold", fill: accent, size: 9.6pt)[习题 #num],
    body,
  )
]

// ---------- 编号公式 ----------
#let eqblock(num, body) = block(
  width: 100%,
  above: 0.62em,
  below: 0.62em,
  breakable: false,
)[
  #grid(
    columns: (1fr, 3.1em),
    align(center)[#body],
    align(right, text(size: 9pt, fill: ink-soft)[#num]),
  )
]

// ---------- 插图 ----------
#let figblock(num, caption, body, width: 88%) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: false,
)[
  #align(center, block(width: width, align(center, body)))
  #v(0.25em)
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, leading: 0.75em)
    #align(center, text(size: 8.8pt, fill: luma(70))[图 #num　#caption])
  ]
]

// ---------- 表格 ----------
#let table-container(body) = block(
  width: 100%,
  above: 0.8em,
  below: 0.8em,
  align(center, body),
)

// ---------- 引文 / 引用块 ----------
#let quote-box(body) = block(
  width: 92%,
  inset: (left: 1.0em, right: 0.5em, top: 0.2em, bottom: 0.2em),
  above: 0.65em,
  below: 0.65em,
  stroke: (left: 1.2pt + rule-gray),
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #set text(size: 9.8pt, fill: luma(50))
  #body
]
