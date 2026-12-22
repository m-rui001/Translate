// ============================================================
//  《食物经济学：农业、营养与健康》中文译本
//  Food Economics: Agriculture, Nutrition, and Health
//  William A. Masters & Amelia B. Finaret, Palgrave Macmillan, 2024
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/cetz:0.5.3" as cetz

#let c-green = rgb("#2e6b4f")
#let c-green-d = rgb("#1e4a36")
#let c-amber = rgb("#b5651d")
#let c-amber-l = rgb("#fbf3e7")
#let c-soft = rgb("#eef5ef")
#let c-soft2 = rgb("#f7f9f7")
#let c-line = rgb("#b9cdbd")
#let c-ink = luma(28)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 7.8pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[食物经济学：农业、营养与健康　·　坟头草译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false)

  // 一级标题：章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 2.0em, below: 1.5em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false)
      #align(center)[
        #place(top + center, line(length: 34%, stroke: 1.4pt + c-green))
        #v(0.9em)
        #text(size: 18pt, weight: "bold", fill: c-green-d, it.body)
        #v(0.8em)
        #place(bottom + center, line(length: 34%, stroke: 0.8pt + c-green))
      ]
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.4em, below: 0.6em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 13.6pt, weight: "bold", fill: c-green-d, it.body)
    #v(0.16em)
    #line(length: 100%, stroke: 0.7pt + c-line)
  ]
  // 三级标题
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.4em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 11.2pt, weight: "bold", fill: c-green, it.body)
  ]
  // 四级标题（原书无编号小标题）
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.35em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 10.4pt, weight: "bold", fill: c-ink, it.body)
  ]

  show link: set text(fill: c-green-d)
  show strong: set text(fill: c-green-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  set list(indent: 1.25em, body-indent: 0.45em, marker: text(fill: c-green)[•])
  set enum(indent: 1.35em, body-indent: 0.45em)
  body
}

// 带编号的行间公式
#let eqn(num, body) = block(width: 100%, above: 0.65em, below: 0.65em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(columns: (1fr, 3.2em), align(center, body),
    align(right, text(size: 9.2pt, fill: luma(80))[#("(" + str(num) + ")")]))
]

// 图注：88% 宽、两端对齐、行距 0.72em
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-green-d)[图 #num]　#cap]
  ]
]

// 图片插图（位图紧边界裁切，白底）
#let fig(num, cap, body, width: 82%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.32em)
  #figcap(num, cap)
]

// CeTZ / 矢量重绘插图
#let figcetz(num, cap, body, width: 82%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.32em)
  #figcap(num, cap)
]

// 表题（置于表格上方，88% 宽）
#let tabcap(num, cap) = block(width: 100%, above: 0.95em, below: 0.38em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-green-d)[表 #num]　#cap]
    ]
  ]
]

// 表格通用样式
#let tstyle = (
  stroke: (x, y) => (
    top: if y == 0 { 1pt + c-green } else { 0.35pt + luma(200) },
    bottom: if y == 0 { 0.7pt + c-green } else { 0.35pt + luma(200) },
    left: none, right: none,
  ),
  inset: (x: 4pt, y: 3.1pt),
)

#let tabhead(x) = table.cell(fill: c-soft, text(weight: "bold", size: 8.4pt, fill: c-green-d, x))
#let tabcell(x, size: 8.2pt) = text(size: size, x)
#let tabnote(body) = block(width: 96%, above: 0.22em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.2pt, fill: luma(70), body)
]

// 缩进列表（grid 两列，避免悬挂错位）
#let glist(..items, marker: "•") = {
  let arr = items.pos()
  grid(
    columns: (1.2em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    ..arr.map(it => (text(fill: c-green)[#marker], it)).flatten()
  )
}
#let nlist(..items) = {
  let arr = items.pos()
  grid(
    columns: (1.5em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    ..arr.enumerate().map(((i, it)) => (text(fill: c-green-d)[#(i+1).], it)).flatten()
  )
}

// 案例框（可跨页）
#let casebox(title, body) = block(
  width: 100%, breakable: true, above: 1.0em, below: 0.95em,
  stroke: (left: 2.4pt + c-amber), fill: c-amber-l,
  inset: (left: 12pt, right: 10pt, top: 9pt, bottom: 9pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #set text(size: 9.7pt)
  #text(weight: "bold", size: 10.2pt, fill: c-amber)[#title]
  #v(0.3em)
  #body
]

// 引文块
#let quote-block(body, source: none) = block(
  width: 90%, breakable: false, above: 0.75em, below: 0.85em,
  inset: (left: 12pt, right: 10pt), stroke: (left: 1.8pt + c-line),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #text(size: 9.5pt)[#body]
  #if source != none [#v(0.15em) #align(right)[#text(size: 8.6pt, fill: luma(90))[#source]]]
]

// 提示/摘要框
#let keybox(title, body) = block(
  width: 100%, breakable: false, above: 0.85em, below: 0.85em,
  fill: c-soft, stroke: (left: 2.2pt + c-green), inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.4pt)
  #if title != none [ #text(weight: "bold", fill: c-green-d)[#title] #v(0.2em) ]
  #body
]

// 前置部分标题（序言、致谢等，不进目录）
#let fronthead(t) = block(above: 0.6em, below: 1.4em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #place(top + center, line(length: 30%, stroke: 1.2pt + c-green))
    #v(0.8em)
    #text(size: 19pt, weight: "bold", fill: c-green-d, font: ("Noto Sans SC", "Times New Roman"))[#t]
    #v(0.7em)
    #place(bottom + center, line(length: 30%, stroke: 0.7pt + c-green))
  ]
]

// 封面
#let cover-page() = page(margin: 0cm, numbering: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 13.2cm, fill: c-green-d, stroke: none))
  #place(top + left, dx: 0cm, dy: 0cm, rect(width: 100%, height: 0.55cm, fill: c-amber, stroke: none))
  #place(top + left, dx: 1.8cm, dy: 2.2cm, box(width: 14.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.3em)
    #text(size: 8.5pt, fill: rgb("#cfe3d5"), font: "Times New Roman")[PALGRAVE STUDIES IN AGRICULTURAL ECONOMICS AND FOOD POLICY　·　农业经济学与粮食政策研究丛书]
  ])
  #place(top + left, dx: 1.8cm, dy: 4.4cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 30pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[食物经济学]
    #v(0.5em)
    #text(size: 15.5pt, fill: rgb("#e8f3eb"), weight: "medium")[农业、营养与健康]
    #v(1.0em)
    #line(length: 28%, stroke: 1.2pt + c-amber)
    #v(0.8em)
    #text(size: 10.5pt, fill: rgb("#d6e7da"), font: "Times New Roman", style: "italic")[
      Food Economics: Agriculture, Nutrition, and Health
    ]
  ])
  #place(top + left, dx: 1.8cm, dy: 14.6cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 14pt, weight: "bold", fill: c-green-d)[威廉·A·马斯特斯　阿梅莉亚·B·菲纳雷特　著]
    #v(0.5em)
    #text(size: 10pt, fill: luma(80))[William A. Masters　&　Amelia B. Finaret]
    #v(1.5em)
    #text(size: 12pt, fill: c-amber, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.8cm, dy: -1.7cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.4pt, fill: luma(105))[
      原书 Palgrave Macmillan（Springer Nature）2024 年版（CC BY 4.0）中文全译本\
      本译本依 CC BY 4.0 许可署名原作者与译者
    ]
  ])
]

#let title-page() = page(numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.6cm)
  #align(center)[
    #text(size: 22pt, weight: "bold", fill: c-green-d)[食物经济学]
    #v(0.5em)
    #text(size: 13.5pt, fill: c-green)[农业、营养与健康]
    #v(1.6em)
    #text(size: 10.5pt, font: "Times New Roman", style: "italic")[
      Food Economics: Agriculture, Nutrition, and Health
    ]
    #v(2.0em)
    #text(size: 12pt)[威廉·A·马斯特斯（William A. Masters）\
      阿梅莉亚·B·菲纳雷特（Amelia B. Finaret）　著]
    #v(0.6em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(2.6cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(75))[
        原书：William A. Masters and Amelia B. Finaret, *Food Economics: Agriculture, Nutrition, and Health*, Cham: Palgrave Macmillan, 2024, https://doi.org/10.1007/978-3-031-53840-7。\
        原书依 Creative Commons Attribution 4.0 International（CC BY 4.0）许可出版；本中文译本依同一许可发布。
      ]
    ]
  ]
]

#let toc-page() = {
  set page(numbering: "i")
  counter(page).update(1)
  block(above: 0.6em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #text(size: 20pt, weight: "bold", fill: c-green-d)[目　　录]
    ]
  ]
  outline(title: none, depth: 2, indent: 1.2em)
}
