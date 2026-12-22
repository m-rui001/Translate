// ============================================================
//  《单纯与树状同伦理论》中文译本 —— 版式与组件
//  Simplicial and Dendroidal Homotopy Theory
//  Gijs Heuts · Ieke Moerdijk (Springer, 2022)
// ============================================================

#let accent = rgb("#1d3b5c")
#let accent2 = rgb("#2f6690")
#let ink-soft = luma(95)
#let rule-gray = luma(178)
#let box-bg = luma(247)

#let book-title = "单纯与树状同伦理论"

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm), fill: rgb("#12283d"))[
    #set par(first-line-indent: 0pt, justify: false)
    #set text(fill: white)
    #v(2.4cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, tracking: 2.2pt, fill: rgb("#bcd3e6"))[ERGEBNISSE DER MATHEMATIK UND IHRER GRENZGEBIETE · 75]
      #v(1.6em)
      #line(length: 30%, stroke: 0.8pt + rgb("#7fa6c4"))
      #v(1.6em)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 37pt, weight: "bold")[单纯与树状同伦理论]
      #v(1.15em)
      #text(font: "Times New Roman", size: 19pt, fill: rgb("#d7e6f2"))[Simplicial and Dendroidal]
      #v(0.15em)
      #text(font: "Times New Roman", size: 19pt, fill: rgb("#d7e6f2"))[Homotopy Theory]
    ]
    #v(1fr)
    #align(center)[
      #line(length: 24%, stroke: 0.6pt + rgb("#7fa6c4"))
      #v(1.2em)
      #text(font: "Times New Roman", size: 14.5pt)[Gijs Heuts　·　Ieke Moerdijk　著]
      #v(0.6em)
      #text(size: 13pt, fill: rgb("#d7e6f2"))[坟头草　译]
      #v(2.6em)
    ]
  ]
}

// ---------- 扉页 ----------
#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(2.6cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 27pt, weight: "bold", fill: accent)[单纯与树状同伦理论]
      #v(0.5em)
      #text(font: "Times New Roman", size: 15pt, fill: luma(70))[Simplicial and Dendroidal Homotopy Theory]
      #v(1.7em)
      #text(size: 12.5pt)[Gijs Heuts　Ieke Moerdijk　著]
      #v(0.45em)
      #text(size: 12.5pt)[坟头草　译]
      #v(2.2em)
      #block(width: 78%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.4pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.8em)
        #text(size: 9.5pt, fill: luma(70))[
          本书根据 Gijs Heuts 与 Ieke Moerdijk 所著 *Simplicial and Dendroidal Homotopy Theory*（Springer, 2022）译出。
          原书为 Ergebnisse der Mathematik und ihrer Grenzgebiete 第 3 辑第 75 卷，以 Creative Commons Attribution 4.0 国际许可协议开放获取。
        ]
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[2026]]
  ]
}

// ---------- 章标题 ----------
#let chapter-head(num, title-zh, title-en) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第 #num 章　#title-zh]
  v(-0.25em)
  block(below: 1.1em)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.3pt)[#title-en]
    #v(0.25em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
}

// ---------- 节标题 ----------
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true)[#title]
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true)[#title]

// ---------- 定理类环境 ----------
#let thmbox(kind, num, body, extra: none) = block(
  width: 100%,
  above: 0.85em, below: 0.85em,
  inset: (left: 9pt, right: 2pt, top: 2pt, bottom: 2pt),
  stroke: (left: 1.5pt + accent2),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em, spacing: 0.75em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent)[#kind #num#extra]　#body
]

#let defn(num, body) = thmbox("定义", num, body)
#let thm(num, body) = thmbox("定理", num, body)
#let prop(num, body) = thmbox("命题", num, body)
#let lemma(num, body) = thmbox("引理", num, body)
#let cor(num, body) = thmbox("推论", num, body)
#let rem(num, body) = thmbox("注记", num, body)
#let ex(num, body) = thmbox("例", num, body)
#let constr(title, body) = block(
  width: 100%, above: 0.85em, below: 0.85em,
  inset: (left: 9pt, right: 2pt, top: 2pt, bottom: 2pt),
  stroke: (left: 1.5pt + luma(150)),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em, spacing: 0.75em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent)[#title]　#body
]

#let pf(body) = block(
  width: 100%, above: 0.6em, below: 0.85em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em, spacing: 0.75em)
  #text(style: "italic", font: ("Times New Roman", "Noto Serif SC"))[证明]　#body #h(0.4em)#text(style: "italic")[□]
]

// ---------- 编号公式 ----------
#let eqn(num, body) = block(width: 100%, above: 0.75em, below: 0.75em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, auto), column-gutter: 1em,
    align(center + horizon)[#body],
    align(right + horizon)[#text(size: 10pt)[(#num)]])
]

// ---------- 图 ----------
#let fig(num, body, cap: none) = block(width: 100%, breakable: false, above: 0.8em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#body]
  #if cap != none [
    #v(0.35em)
    #align(center)[
      #block(width: 88%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
        #set text(size: 9pt, fill: luma(55))[#cap]
      ]
    ]
  ]
  #v(-0.2em)
  #align(center)[#text(size: 9pt, fill: luma(60))[图 #num]]
]

#let figplain(body) = block(width: 100%, breakable: false, above: 0.7em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#body]
]

// ---------- 列表 ----------
#let items(..args) = {
  let a = args.pos()
  grid(columns: (1.5em, 1fr), column-gutter: 0.25em, row-gutter: 0.55em,
    ..a.map(((i, x)) => (text(fill: accent)[(#i)], x)).flatten())
}

// ---------- 边注/历史注记 ----------
#let hist(body) = block(
  width: 100%, breakable: true, fill: rgb("#f4f7fa"),
  stroke: (left: 2pt + accent2),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt),
  above: 1em, below: 0.9em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.72em)
  #set text(size: 9.6pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent)[历史注记]　#body
]

// ---------- 正文主函数 ----------
#let book(body) = {
  set document(title: "单纯与树状同伦理论", author: "Gijs Heuts, Ieke Moerdijk（坟头草 译）")
  set page(
    paper: "a4",
    margin: (inside: 2.2cm, outside: 1.9cm, top: 2.15cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt, lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.88em, first-line-indent: (amount: 2em, all: true))
  set heading(numbering: none)
  show heading: set text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading.where(level: 1): it => block(above: 0.2em, below: 1.0em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 20pt, fill: accent, it)
  ]
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.6em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent2, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it)
  ]
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      let ht = if hs.len() > 0 { hs.last().body } else { [] }
      set text(font: ("Times New Roman", "Noto Sans SC", "Noto Serif SC"), size: 8pt, fill: ink-soft)
      grid(columns: (1fr, auto), align(left)[单纯与树状同伦理论], align(right)[#ht])
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

// ---------- 目录 ----------
#let toc-page() = {
  page(numbering: "i")[
    #counter(page).update(1)
    #set par(first-line-indent: 0pt)
    #set text(size: 10pt)
    #block(above: 0.3em, below: 1.1em)[
      #heading(level: 1, numbering: none, outlined: false, bookmarked: false)[目录]
    ]
    #outline(title: none, depth: 2, indent: auto)
  ]
}
