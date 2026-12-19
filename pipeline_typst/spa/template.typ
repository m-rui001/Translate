// 静态程序分析 —— 中文版式与组件（Typst 0.15+）
// Anders Møller & Michael I. Schwartzbach, Static Program Analysis (2026)

#let book-style(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.2cm, top: 2.35cm, bottom: 2.25cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 2 {
        set text(size: 8.5pt, fill: luma(120), font: ("Noto Sans SC", "Times New Roman"))
        let all = query(heading.where(level: 1))
        let cand = all.filter(h => h.location().page() == here().page())
        let cur = if cand.len() > 0 { cand.last() } else {
          let before = all.filter(h => h.location().page() < here().page())
          if before.len() > 0 { before.last() } else { none }
        }
        if cur != none [#cur.body #h(1fr) 坟头草译]
      }
    },
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.5pt,
    lang: "zh",
    region: "cn",
    hyphenate: true,
  )
  set par(justify: true, leading: 0.82em, spacing: 0.82em, first-line-indent: (amount: 2em, all: true))
  set heading(numbering: "1.1")
  show heading: set text(font: ("Arial", "Noto Sans SC"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.8em, below: 1.4em, width: 100%)[
      #set par(first-line-indent: 0em, justify: false)
      #align(center)[
        #if it.numbering != none {
          let n = counter(heading).display(it.numbering)
          text(size: 10pt, fill: luma(110), tracking: 0.2em)[第 #n 章]
          v(0.2em)
        }
        #text(size: 19pt, fill: rgb("#1a3c6e"))[#it.body]
      ]
    ]
  }
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.7em)[
    #set par(first-line-indent: 0em, justify: false)
    #text(size: 13.5pt, fill: rgb("#1a3c6e"))[#it]
  ]
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.5em)[
    #set par(first-line-indent: 0em, justify: false)
    #text(size: 11.5pt, fill: rgb("#233d5c"))[#it]
  ]
  set math.equation(numbering: none)
  show math.equation.where(block: true): set block(above: 0.65em, below: 0.65em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.6pt)
  show raw.where(block: true): it => block(
    width: 100%, above: 0.7em, below: 0.7em, breakable: true,
    inset: (left: 8pt, right: 4pt, y: 5pt),
    fill: luma(247),
    radius: 2pt,
  )[#set par(justify: false, leading: 0.58em, first-line-indent: 0em); #it]
  set list(indent: 1.2em, body-indent: 0.5em)
  set enum(indent: 1.2em, body-indent: 0.5em)
  show link: set text(fill: rgb("#1f4e79"))
  body
}

// 练习框
#let ex(num, body) = block(
  width: 100%, above: 0.95em, below: 0.95em, breakable: true,
  stroke: 0.6pt + luma(90),
  inset: (left: 10pt, right: 8pt, y: 6pt),
  [
    #set par(first-line-indent: 0em, justify: true, leading: 0.72em)
    #text(weight: "bold")[练习 #num：] #body
  ]
)

// 居中图示：自动编号并显示中文图注
#let _fig-counter = counter("fig")
#let fig(body, caption: none) = {
  _fig-counter.step()
  block(width: 100%, above: 0.9em, below: 0.9em, breakable: true)[
    #set par(first-line-indent: 0em, justify: false)
    #align(center)[#body]
    #context {
      let n = _fig-counter.get().first()
      v(0.25em)
      align(center, text(size: 9pt)[
        #text(weight: "bold")[图 #n]#if caption != none [：#caption]
      ])
    }
  ]
}

// 居中表格：自动编号并显示中文表注
#let _tab-counter = counter("tab")
#let tab(body, caption: none) = {
  _tab-counter.step()
  block(width: 100%, above: 0.8em, below: 0.8em, breakable: true)[
    #set par(first-line-indent: 0em, justify: false)
    #context {
      let n = _tab-counter.get().first()
      align(center, text(size: 9pt)[
        #text(weight: "bold")[表 #n]#if caption != none [：#caption]
      ])
    }
    #v(0.2em)
    #align(center)[#body]
  ]
}

// 小号图注/说明
#let note(body) = block(above: 0.5em, below: 0.7em, inset: (left: 12pt), text(size: 9.2pt, fill: luma(80))[#body])

// 算法/规则块
#let rulebox(body) = block(
  width: 100%, above: 0.7em, below: 0.7em, breakable: true,
  inset: (x: 10pt, y: 6pt),
  stroke: (left: 1.5pt + rgb("#1a3c6e")),
)[#set par(first-line-indent: 0em, justify: false, leading: 0.7em); #body]
