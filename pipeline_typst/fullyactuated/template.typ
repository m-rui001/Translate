// 全驱系统方法（第一卷）：全局全驱系统 —— 中文 Typst 版式模板
// Fully Actuated System Approach: Volume I. Global Fully Actuated Systems
// Guang-Ren Duan 著，坟头草译

#let book-title = "全驱系统方法（第一卷）：全局全驱系统"
#let book-short = "全驱系统方法（第一卷）"
#let book-en = "Fully Actuated System Approach: Volume I. Global Fully Actuated Systems"
#let book-author = "Guang-Ren Duan"
#let book-translator = "坟头草译"

#let book(body) = {
  set page(
    paper: "a4",
    margin: (left: 2.4cm, right: 2.4cm, top: 2.2cm, bottom: 2.3cm),
    numbering: "1",
    header: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 8.4pt, fill: rgb("#666666"), font: ("Times New Roman", "Noto Serif SC"))
        #h(1fr)#book-short#h(1fr)
      ]
    },
    footer: context {
      align(center, text(size: 8.5pt, fill: rgb("#555555"), counter(page).display("1")))
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set math.equation(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.4em, below: 1.0em, width: 100%)[
      #align(center, text(size: 18pt, it.body))
    ]
  }
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.55em)[
    #text(size: 13.5pt, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.45em)[
    #text(size: 11.6pt, it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.75em, below: 0.35em)[
    #text(size: 10.6pt, it.body)
  ]
  set outline(indent: 1.2em, depth: 2)
  show outline.entry.where(level: 1): it => { v(0.4em); strong(it) }
  body
}

// 带编号行间公式：编号右对齐，公式居中
#let eqn(num, body) = block(breakable: false, width: 100%, above: 0.75em, below: 0.75em)[
  #set par(first-line-indent: 0pt, leading: 0.7em, justify: false)
  #grid(columns: (1fr, auto), column-gutter: 0.6em, align: (center + horizon, right + horizon),
    body, text(size: 9.2pt)[(#num)])
]

// 无编号行间公式
#let eq0(body) = block(breakable: false, width: 100%, above: 0.75em, below: 0.75em, align(center, body))

// 图：图片 + 中文图注（88% 宽，两端对齐，0.72em 行距）
#let fig(path, cap, width: 80%) = figure(
  block(breakable: false, width: 100%)[
    #align(center, image(path, width: width))
  ],
  caption: cap,
  kind: image,
  supplement: [图],
  numbering: none,
  gap: 0.5em,
)
#show figure.caption: it => block(width: 88%, breakable: false, above: 0.4em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
  #set text(size: 9.2pt)
  #it.body
]

// 表题
#let tabcap(body) = block(width: 88%, breakable: false, above: 0.7em, below: 0.35em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.2pt)
  #body
]

// 列表项（grid 两列）
#let li(marker, body) = grid(
  columns: (auto, 1fr), column-gutter: 0.55em,
  align: (left + top, left + top),
  [#marker], [#body]
)

// 定理类段落标签
#let thm(label, body) = block(above: 0.55em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.85em, spacing: 0.6em)
  #block(above: 0.1em, below: 0.35em)[#strong(label)]#body
]

// 封面
#let cover() = page(paper: "a4", margin: 2.5cm, numbering: none, header: none, footer: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #align(center)[
    #v(3.0cm)
    #text(size: 13pt, fill: rgb("#444444"))[全驱系统方法]
    #v(0.5em)
    #text(size: 26pt, weight: "bold")[全驱系统方法]
    #v(0.6em)
    #text(size: 20pt, weight: "bold")[（第一卷）]
    #v(0.8em)
    #text(size: 22pt, weight: "bold")[全局全驱系统]
    #v(1.5em)
    #line(length: 55%, stroke: 0.6pt + rgb("#888888"))
    #v(1.2em)
    #text(size: 12pt)[#book-en]
    #v(2.2em)
    #text(size: 14pt)[#book-author 著]
    #v(1.0em)
    #text(size: 12pt)[#book-translator 译]
    #v(3.4cm)
    #text(size: 10.5pt, fill: rgb("#555555"))[Springer · 2026]
  ]
]

// CeTZ 重绘示意图容器
#let figcetz(body, cap, width: 90%) = block(breakable: false, width: 100%, above: 0.9em, below: 0.9em)[
  #align(center, box(width: width, scale(115%, reflow: true, body)))
  #v(0.25em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
    #set text(size: 9.2pt)
    #cap
  ]
]
