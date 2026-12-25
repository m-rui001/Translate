// 《气候变化：地球科学视角》版式与公共组件
// 原书：Kristen St. John & Lawrence Krissek (eds.), Climate Change: A Geoscience Perspective
// Springer, 2025, CC BY 4.0
// 中文翻译：坟头草

#let c-accent = rgb("#1f4e6f")
#let c-accent2 = rgb("#2d6a8f")
#let c-soft = rgb("#eef3f8")
#let c-warm = rgb("#f7f3eb")

// 全局版式封装：必须由 main.typ 的 #show: book 调用才会生效
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.8em)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  set math.equation(numbering: none)
  body
}

// 图注/表注：88% 宽块内两端对齐，行距 0.72em
#let caption-block(kind, num, cap, width: 88%) = align(center, block(width: width)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
  #set text(size: 9.2pt)
  #text(weight: "bold", fill: c-accent, kind + " " + num)　#cap
])

// 带编号的行间公式
#let eqn(num, body) = block(width: 100%, above: 0.75em, below: 0.75em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, 2.8em), align(center + horizon, body), align(right + horizon, text(size: 9.3pt, fill: luma(70))[#("(" + num + ")")]))
]

// 限高插图：只给宽度时高瘦图会溢出页脚；按最大高度等比缩放
#let fitimg(src, width: 82%, maxh: 522pt) = layout(size => {
  let w = width * size.width
  let nat = measure(image(src, width: w))
  if nat.height > maxh { align(center, image(src, height: maxh)) } else { align(center, image(src, width: w)) }
})

// 位图插图（数据图、照片、地图）：紧边界裁切后的原图 + 中文图注
#let fig(num, cap, path, width: 82%, capw: 88%, maxh: 522pt) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, fitimg(path, width: width, maxh: maxh))
  #v(0.28em)
  #caption-block("图", num, cap, width: capw)
]

// CeTZ 重绘示意图 + 中文图注
#let figcetz(num, cap, body, width: 78%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.28em)
  #caption-block("图", num, cap)
]

// 表：题注在上，表格居中
#let tbl(num, cap, body) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #caption-block("表", num, cap)
  #v(0.35em)
  #align(center, text(size: 8.8pt, body))
]

// 表头单元格
#let th(body) = text(weight: "bold", fill: luma(25), body)
#let td(body) = body

// 专栏（Box）
#let boxed(label, title, byline: none, body) = block(
  width: 100%, breakable: true, above: 1.0em, below: 1.0em,
  inset: (x: 12pt, y: 9pt), fill: c-soft, stroke: (left: 2.6pt + c-accent), radius: 1pt
)[
  #set par(justify: true, leading: 0.8em, spacing: 0.65em, first-line-indent: (amount: 2em, all: true))
  #set text(size: 9.8pt)
  #block(above: 0pt, below: 0.45em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(weight: "bold", size: 10.4pt, fill: c-accent)[#label　#title]
    #if byline != none {
      linebreak()
      text(size: 9.2pt, fill: luma(80), byline)
    }
  ]
  #body
]

// 导读问题框
#let guiding(body) = block(
  width: 100%, breakable: false, above: 0.7em, below: 0.9em,
  inset: (x: 11pt, y: 7pt), fill: c-warm, stroke: (left: 2.6pt + c-accent2)
)[
  #set par(justify: true, leading: 0.76em, first-line-indent: 0pt)
  #set text(size: 9.6pt)
  #body
]

// 章首作者行
#let authorline(body) = block(width: 100%, above: 0.1em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, text(size: 10.2pt, fill: luma(60))[#body])
]

// 无序列表：grid 两列
#let items(..b) = {
  let xs = b.pos()
  set text(size: 10.0pt)
  grid(columns: (auto, 1fr), column-gutter: 0.55em, row-gutter: 0.32em,
    ..xs.map(x => (text(fill: c-accent)[•], { set par(first-line-indent: 0pt, justify: true, leading: 0.82em); x })).flatten())
}

// 有序列表：grid 两列
#let numitems(..b) = {
  let xs = b.pos()
  set text(size: 10.0pt)
  grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.32em,
    ..xs.enumerate().map(p => {
      let i = p.at(0); let x = p.at(1)
      (text(fill: c-accent)[#(i + 1).], { set par(first-line-indent: 0pt, justify: true, leading: 0.82em); x })
    }).flatten())
}

// 章末注释
#let notes(..b) = {
  let xs = b.pos()
  set text(size: 9.2pt)
  grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.28em,
    ..xs.enumerate().map(p => {
      let i = p.at(0); let x = p.at(1)
      (text(fill: c-accent)[#(i + 1).], { set par(first-line-indent: 0pt, justify: true, leading: 0.74em); x })
    }).flatten())
}

// 参考文献：悬挂缩进
#let refs(..b) = {
  let xs = b.pos()
  set text(size: 9.2pt)
  grid(columns: (1.1em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
    ..xs.map(x => ([], { set par(first-line-indent: 0pt, justify: true, leading: 0.74em); x })).flatten())
}

// 小节内小结/答题式小标题
#let subhead(body) = block(above: 0.85em, below: 0.8em)[
  #set par(first-line-indent: 0pt)
  #text(weight: "bold", size: 10.4pt, fill: c-accent2, body)
]
