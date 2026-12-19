// 可微编程要义 —— 版式与自定义组件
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
  set par(justify: true, leading: 0.78em, spacing: 0.72em, first-line-indent: (amount: 2em, all: true))
  set heading(numbering: (..nums) => {
    let n = nums.pos()
    if n.len() == 1 { "第 " + str(n.at(0)) + " 章" }
    else if n.len() == 2 { str(n.at(0)) + "." + str(n.at(1)) }
    else if n.len() == 3 { str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) }
    else if n.len() == 4 { str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) + "." + str(n.at(3)) }
    else if n.len() == 5 { "" }
    else { n.map(str).join(".") }
  })
  show heading: set text(font: ("Arial", "Noto Sans SC"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.5em, below: 1.4em)[
      #text(size: 18pt, fill: rgb("#1a3c6e"))[#it]
    ]
  }
  show heading.where(level: 2): it => block(above: 1.5em, below: 0.85em)[
    #text(size: 14pt, fill: rgb("#1a3c6e"))[#it]
  ]
  show heading.where(level: 3): it => block(above: 1.25em, below: 0.65em)[
    #text(size: 12pt, fill: rgb("#233d5c"))[#it]
  ]
  show heading.where(level: 4): it => block(above: 1.0em, below: 0.5em)[
    #text(size: 11pt, weight: "bold", fill: rgb("#233d5c"))[#it]
  ]
  show heading.where(level: 5): it => block(above: 0.9em, below: 0.45em)[
    #text(size: 10.5pt, weight: "bold", fill: rgb("#233d5c"))[#it]
  ]
  set math.equation(numbering: none)
  set cite(form: "normal")
  set bibliography(style: "ieee")
  body
}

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

#let thmbox(kind, num, body) = {
  block(
    width: 100%,
    fill: rgb("#f4f8fd"),
    stroke: (left: 2.4pt + rgb("#2f6497")),
    inset: (left: 0.9em, right: 0.8em, top: 0.65em, bottom: 0.65em),
    above: 1.0em,
    below: 1.0em,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt)
    #text(weight: "bold", fill: rgb("#1a3c6e"))[#kind #num]
    #h(0.55em)
    #body
  ]
}

#let eqblock(num, body) = {
  block(width: 100%, above: 0.65em, below: 0.65em)[
    #set math.equation(numbering: _ => num)
    #math.equation(block: true, body)
  ]
}

#let abstract-title = {
  block(width: 100%, above: 1.5em, below: 1.0em)[
    #align(center)[#text(size: 16pt, weight: "bold", font: ("Arial", "Noto Sans SC"))[摘要]]
  ]
}
