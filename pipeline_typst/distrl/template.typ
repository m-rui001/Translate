// 《分布强化学习》中文译本 —— 版式与全局设置（Typst 0.15+）
// 正文：Noto Serif SC；数学：New Computer Modern Math；标题：Noto Sans SC
#import "@preview/cetz:0.5.0": canvas, draw, coordinate

#let accent = rgb("#1a3c6e")
#let accent2 = rgb("#233d5c")
#let ink-soft = luma(95)

#let chp = state("chp", "0")

#let heading-numbering(..nums) = {
  let p = nums.pos()
  if p.len() >= 4 { none }
  else if p.len() == 1 { str(p.at(0)) }
  else { p.slice(0, 1).map(str).join(".") + "." + p.slice(1).map(str).join(".") }
}

#let book(body) = {
  set document(title: "分布强化学习", author: "Marc G. Bellemare, Will Dabney, Mark Rowland；坟头草 译")
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.25cm, bottom: 2.1cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 3 {
        set text(size: 8.5pt, fill: luma(115), font: ("Noto Sans SC", "New Computer Modern"))
        let all = query(heading.where(level: 1))
        let cand = all.filter(h => h.location().page() == here().page())
        let cur = if cand.len() > 0 { cand.last() } else {
          let before = all.filter(h => h.location().page() < here().page())
          if before.len() > 0 { before.last() } else { none }
        }
        if cur != none [#cur.body #h(1fr) 坟头草 译]
      }
    },
    footer: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 8.5pt, fill: luma(115))
        #align(center)[#counter(page).display("1")]
      ]
    },
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC", "New Computer Modern"),
    size: 10.5pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.82em,
    spacing: 0.95em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: heading-numbering, supplement: none)
  show heading: set text(font: ("Noto Sans SC", "Noto Serif SC"), weight: "bold")
  show heading: set par(first-line-indent: 0em, justify: false, leading: 0.6em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.3em, width: 100%)[
      #set par(first-line-indent: 0em)
      #text(size: 21pt, fill: accent, it)
      #v(0.32em)
      #line(length: 100%, stroke: 1.0pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.68em)[
    #set par(first-line-indent: 0em)
    #text(size: 14.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.55em)[
    #set par(first-line-indent: 0em)
    #text(size: 12pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.42em)[
    #set par(first-line-indent: 0em)
    #text(size: 10.8pt, fill: accent2, it)
  ]
  show figure.caption: set par(first-line-indent: 0em, justify: true, leading: 0.65em)
  show figure.caption: set text(size: 9.2pt)
  show footnote.entry: set text(size: 8.7pt)
  show footnote.entry: set par(first-line-indent: 0em, leading: 0.55em, justify: true)
  show outline.entry: set par(first-line-indent: 0em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.6pt)
  set list(indent: 1.2em, body-indent: 0.45em)
  set enum(indent: 1.2em, body-indent: 0.45em)
  body
}

// 带原书编号的公式块：右边显示 (章.序号)
#let eqn(num, body) = block(width: 100%, above: 0.68em, below: 0.68em, breakable: false)[
  #set par(first-line-indent: 0em)
  #grid(columns: (1fr, auto), align: (center + horizon, right + horizon), column-gutter: 0.7em,
    body, text(size: 9.5pt, fill: luma(55))[(#num)])
]

// 插图：使用 PDF 裁切图，图注中文
#let fig(fid, cap, w: 88%) = {
  let fname = "/figures/fig_" + fid.replace(".", "_") + ".png"
  figure(
    kind: image,
    supplement: [图],
    caption: cap,
    numbering: none,
  )[
    #image(fname, width: w)
    #v(-0.1em)
    #align(center)[#text(size: 9.2pt, weight: "bold")[图 #fid]]
  ]
}

// CeTZ 重绘：统一处理特殊示意图（若有）
#let cetzfig(fid, cap, body, w: 78%) = figure(
  kind: image,
  supplement: [图],
  caption: cap,
  numbering: none,
)[
  #align(center)[#body]
  #v(-0.1em)
  #align(center)[#text(size: 9.2pt, weight: "bold")[图 #fid]]
]

// 小号脚注式补充（用于无法挂锚的脚注）
#let note(body) = block(
  width: 92%, above: 0.35em, below: 0.8em, inset: (left: 1.2em),
  stroke: (left: 0.6pt + luma(180)),
)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.6em)
  #set text(size: 8.8pt, fill: luma(65))
  #body
]
