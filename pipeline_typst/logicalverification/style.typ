// 《逻辑验证指南》（The Hitchhiker's Guide to Logical Verification，2026 版）中文样式

#let c-main = rgb("#1f3f66")
#let c-def = rgb("#7a3e3e")
#let c-thm = rgb("#1f4e79")
#let c-exe = rgb("#2e5a88")
#let c-note = rgb("#5a5a5a")

#let book(body) = {
set page(
  paper: "a4",
  margin: (x: 2.2cm, top: 2.2cm, bottom: 2.4cm),
  numbering: "1",
  number-align: center,
)
set text(
  lang: "zh",
  font: ("Times New Roman", "Noto Serif SC", "SimSun", "Noto Serif SC"),
  size: 10.5pt,
  hyphenate: false,
)
set par(
  first-line-indent: (amount: 2em, all: true),
  leading: 0.85em,
  justify: true,
  spacing: 0.75em,
)
set heading(numbering: (..nums) => {
  let n = nums.pos()
  if n.len() == 1 { "第 " + str(n.at(0)) + " 章" }
  else { n.map(str).join(".") }
})
show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei", "SimHei"), weight: "bold")
show heading: set block(sticky: true)
show heading.where(level: 1): it => block(
  width: 100%, above: 1.1em, below: 0.9em, breakable: false,
)[
  #set par(first-line-indent: 0em)
  #if it.numbering != none [
    #text(size: 12pt, fill: c-main, tracking: 1pt)[#counter(heading).display(it.numbering)]
    #v(0.25em)
  ]
  #text(size: 20pt, fill: c-main)[#it.body]
]
show heading.where(level: 2): it => block(
  width: 100%, above: 0.9em, below: 0.55em, breakable: false,
)[
  #if it.numbering != none [#text(size: 14pt, fill: c-main)[#counter(heading).display(it.numbering)　]]
  #text(size: 14pt, fill: c-main)[#it.body]
]
show heading.where(level: 3): it => block(
  width: 100%, above: 0.75em, below: 0.45em, breakable: false,
)[#text(size: 11.5pt, fill: c-main)[#it.body]]

set outline(title: none, depth: 2, indent: 1.2em)
show outline.entry.where(level: 1): it => {
  v(0.5em, weak: true)
  strong(it)
}
show outline.entry.where(level: 2): it => text(size: 9.5pt, it)
show outline.entry.where(level: 3): it => text(size: 9pt, it)

// Lean 代码块
show raw: set text(font: ("Consolas", "Courier New"), size: 9pt)
show raw.where(block: false): it => box(
  fill: luma(242), inset: (x: 1.5pt), outset: (y: 1.2pt), radius: 1pt, it,
)
show raw.where(block: true): it => block(
  width: 100%,
  fill: luma(247),
  stroke: (left: 1.2pt + luma(185)),
  inset: (x: 8pt, y: 6pt),
  radius: 2pt,
  above: 6pt,
  below: 8pt,
  breakable: true,
  {
    set par(first-line-indent: 0em, justify: false, leading: 0.65em)
    it
  },
)

body
}

#let _env(title, color, body) = block(
  width: 100%, above: 8pt, below: 8pt,
  inset: (left: 9pt, right: 6pt, y: 5pt),
  stroke: (left: 1.4pt + color),
  breakable: true,
)[
  #text(weight: "bold", fill: color)[#title]
  #if title != "" { [。#h(0.35em)] }
  #body
]
#let defn(body) = _env("定义", c-def, body)
#let thm(title: none, body) = _env(if title == none { "定理" } else { "定理（" + title + "）" }, c-thm, body)
#let lem(title: none, body) = _env(if title == none { "引理" } else { "引理（" + title + "）" }, c-thm, body)
#let prop(title: none, body) = _env(if title == none { "命题" } else { "命题（" + title + "）" }, c-thm, body)
#let cor(body) = _env("推论", c-thm, body)
#let exm(title: none, body) = _env(if title == none { "例" } else { "例（" + title + "）" }, c-def, body)
#let exercise(body) = _env("练习", c-exe, body)
#let remark(body) = _env("注", c-note, body)
#let proof(body) = block(
  width: 100%, above: 4pt, below: 7pt,
  inset: (left: 9pt), breakable: true,
)[#text(weight: "bold")[证明。]#h(0.35em)#body#h(0.5em)#box[∎]]
#let note(body) = block(
  width: 100%, above: 7pt, below: 7pt,
  inset: (x: 8pt, y: 6pt), stroke: 0.6pt + luma(170),
  radius: 2pt, fill: luma(249), breakable: true, body,
)

// 部分封面
#let part-page(num, title, body) = {
  pagebreak(weak: true)
  block(width: 100%, height: 70%, align(center + horizon)[
    #text(size: 14pt, fill: c-main)[第 #num 部分]
    #v(0.6em)
    #text(size: 26pt, weight: "bold", fill: c-main)[#title]
    #v(1.2em)
    #text(size: 10pt, fill: luma(90))[#body]
  ])
  pagebreak(weak: true)
}

// 数学模式下的 Lean 关键字
#let fun = math.upright("fun")
#let opaque = math.upright("opaque")
#let inductive = math.upright("inductive")
#let theorem = math.upright("theorem")
#let def = math.upright("def")
