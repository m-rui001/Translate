// 大语言模型基础 —— 版式与组件
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, y: 2.25cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.5pt,
    lang: "zh",
    region: "cn",
    hyphenate: true,
  )
  set par(justify: true, leading: 0.82em, spacing: 0.78em, first-line-indent: (amount: 2em, all: true))
  set heading(numbering: (..nums) => {
    let n = nums.pos()
    if n.len() == 1 { "第 " + str(n.at(0)) + " 章" }
    else if n.len() == 2 { str(n.at(0)) + "." + str(n.at(1)) }
    else if n.len() == 3 { str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) }
    else if n.len() == 4 { str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) + "." + str(n.at(3)) }
    else { n.map(str).join(".") }
  })
  show heading: set text(font: ("Arial", "Noto Sans SC"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    counter(math.equation).update(0)
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    block(above: 0.6em, below: 1.4em)[
      #text(size: 18pt, fill: rgb("#1a3c6e"))[#it]
    ]
  }
  show heading.where(level: 2): it => block(above: 1.55em, below: 0.85em)[
    #text(size: 14pt, fill: rgb("#1a3c6e"))[#it]
  ]
  show heading.where(level: 3): it => block(above: 1.25em, below: 0.65em)[
    #text(size: 12pt, fill: rgb("#233d5c"))[#it]
  ]
  show heading.where(level: 4): it => block(above: 1.05em, below: 0.55em)[
    #text(size: 10.8pt, weight: "bold", fill: rgb("#233d5c"))[#it]
  ]
  show heading.where(level: 5): it => block(above: 0.9em, below: 0.45em)[
    #text(size: 10.5pt, weight: "bold", fill: rgb("#233d5c"))[#it]
  ]
  set math.equation(numbering: n => context {
    let ch = counter(heading).get()
    if ch.len() > 0 { "(" + str(ch.first()) + "." + str(n) + ")" } else { "(" + str(n) + ")" }
  })
  set figure(numbering: n => context {
    let ch = counter(heading).get()
    if ch.len() > 0 { str(ch.first()) + "." + str(n) } else { str(n) }
  })
  show figure: it => {
    set par(first-line-indent: 0pt)
    block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
      #align(center)[#it.body]
      #v(0.15em)
      #if it.kind == table {
        align(center)[#text(size: 9.5pt)[#it.caption]]
      } else {
        align(center)[#text(size: 9.5pt)[#it.caption]]
      }
    ]
  }
  show figure.caption: it => {
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt)
    [#it.supplement #if it.numbering != none { it.counter.display(it.numbering) }#h(0.4em)#it.body]
  }
  set table(inset: 4pt, align: center + horizon)
  set cite(form: "normal")
  set bibliography(style: "ieee")
  body
}

#let uneq(body) = math.equation(body, block: true, numbering: none)

#let blank(w) = box(width: w, height: 0.85em, stroke: (bottom: 0.6pt + rgb("#333333")), outset: (bottom: 0.05em))

#let promptbox(body) = block(
  width: 100%,
  fill: rgb("#f6f8fb"),
  stroke: (left: 2.2pt + rgb("#5b7fa6")),
  inset: (left: 1.0em, right: 0.9em, top: 0.65em, bottom: 0.65em),
  above: 0.9em,
  below: 0.9em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.7em)
  #set text(size: 9.8pt)
  #body
]

#let part-page(p1, p2) = {
  pagebreak(weak: true)
  block(width: 100%, height: 11cm, above: 0pt, below: 0pt)[
    #align(center + horizon)[
      #text(size: 15pt, fill: rgb("#446688"), font: ("Arial", "Noto Sans SC"))[#p1]
      #v(0.8em)
      #text(size: 26pt, weight: "bold", fill: rgb("#1a3c6e"), font: ("Arial", "Noto Sans SC"))[#p2]
    ]
  ]
}
