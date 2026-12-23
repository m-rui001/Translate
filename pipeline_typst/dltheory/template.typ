// 《深度学习理论原理》中文译本 —— 版式与全局设置（Typst 0.15+）
// 正文：Noto Serif SC；数学：New Computer Modern Math；标题：Noto Sans SC

#let accent = rgb("#1a3c6e")
#let ink-soft = luma(95)
#let rule-gray = luma(175)

// 章号映射：0..11，随后是 ∞、ε、附录 A、B。
// Typst heading 计数器在“前言”之后重置，因此首章计数为 1。
#let chap-label(n) = {
  if n >= 1 and n <= 12 { str(n - 1) }
  else if n == 13 { "∞" }
  else if n == 14 { "ε" }
  else if n == 15 { "A" }
  else if n == 16 { "B" }
  else { str(n) }
}

// 一级标题为章号（0..11、∞、ε、A、B）；二级、三级为章.节；
// 原书 subsubsection（四级）不编号，也不进入目录。
#let heading-numbering(..nums) = {
  let pos = nums.pos()
  if pos.len() >= 4 { none }
  else if pos.len() == 1 { chap-label(pos.at(0)) }
  else { chap-label(pos.at(0)) + "." + pos.slice(1).map(str).join(".") }
}

// 当前章号标签（用于公式、图编号），由 main.typ 在各章前更新。
#let chp = state("chp", "0")

#let book(body) = {
  set document(title: "深度学习理论原理：理解神经网络的有效理论进路", author: "Daniel A. Roberts, Sho Yaida；坟头草 译")
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.25cm, bottom: 2.1cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 8.5pt, fill: luma(115), font: ("Noto Sans SC", "New Computer Modern"))
        深度学习理论原理 #h(1fr) 坟头草 译
      ]
    },
    footer: context {
      let p = counter(page).get().first()
      if p > 0 [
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
  show heading.where(level: 4): set heading(outlined: false)
  show heading: set text(font: ("Noto Sans SC", "Noto Serif SC"), weight: "bold")
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0em, justify: false, leading: 0.6em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.35em, width: 100%)[
      #set par(first-line-indent: 0em)
      #text(size: 21pt, fill: accent, it)
      #v(0.32em)
      #line(length: 100%, stroke: 1.0pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.72em)[
    #set par(first-line-indent: 0em)
    #text(size: 14.5pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.15em, below: 0.6em)[
    #set par(first-line-indent: 0em)
    #text(size: 12.2pt, fill: rgb("#233d5c"), it)
  ]
  show heading.where(level: 4): it => block(above: 0.95em, below: 0.45em)[
    #set par(first-line-indent: 0em)
    #text(size: 10.9pt, fill: rgb("#233d5c"), it)
  ]

  // 公式按章编号：(章.序号)
  set math.equation(
    numbering: n => context "(" + chp.get() + "." + str(n) + ")",
    supplement: none,
  )
  show math.equation.where(block: true): set block(above: 0.7em, below: 0.7em)

  // 图按章编号：图 章.序号
  set figure(
    numbering: n => context chp.get() + "." + str(n),
    supplement: [图],
  )
  show figure.caption: set par(first-line-indent: 0em, justify: true, leading: 0.65em)
  show figure.caption: set text(size: 9.4pt)

  // 标题引用中文化：第 X 章 / 第 X 节 / 第 X 小节
  show ref: it => {
    if it.element != none and it.element.func() == heading {
      let lvl = it.element.level
      if lvl == 1 { [第 #it 章] }
      else if lvl == 2 { [第 #it 节] }
      else if lvl == 3 { [第 #it 小节] }
      else { it }
    } else { it }
  }

  // 脚注字号略小，脚注正文不首行缩进
  show footnote.entry: set text(size: 8.8pt)
  show footnote.entry: set par(first-line-indent: 0em, leading: 0.55em)

  // 目录条目不缩进首行
  show outline.entry: set par(first-line-indent: 0em)

  body
}
