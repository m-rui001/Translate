// 《塑变子概念：结构材料的塑性变形》版式与公共组件
// 原著：Isao Tanaka, Nobuhiro Tsuji, Haruyuki Inui (eds.), The Plaston Concept, Springer 2022
// 中文翻译：坟头草

#let c-accent = rgb("#1f4e79")
#let c-soft = rgb("#eef3f8")

// 带编号的行间公式：编号右对齐
#let eqn(num, body) = block(width: 100%, above: 0.85em, below: 0.85em)[
  #grid(columns: (1fr, 3.4em), align(center + horizon, body), align(right + horizon, text(size: 9pt, fill: luma(60))[#("(" + num + ")")]))
]

// 原始插图（裁剪自原书）：图片居中，中文图注置于下方
#let figimg(num, cap, file, width: 90%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, image(file, width: width))
  #v(0.25em)
  #align(center)[
    #block(width: 94%)[
      #set align(left)
      #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
      #text(size: 9pt)[#text(weight: "bold")[图 #num]：#cap]
    ]
  ]
]

// CeTZ 重绘插图
#let figcetz(num, cap, body, width: 82%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, box(width: width, body))
  #v(0.25em)
  #align(center)[
    #block(width: 94%)[
      #set align(left)
      #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
      #text(size: 9pt)[#text(weight: "bold")[图 #num]：#cap]
    ]
  ]
]

// 表题（置于表格上方）
#let tabcap(num, cap) = block(width: 100%, above: 0.9em, below: 0.25em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
      #block(width: 94%)[
        #set align(left)
        #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
        #text(size: 9pt)[#text(weight: "bold")[表 #num]：#cap]
    ]
  ]
]

// 表格通用样式
#let booktable(columns: none, ..cells) = block(width: 100%, above: 0.35em, below: 0.9em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
  #text(size: 9pt)[
    #table(
      columns: columns,
      stroke: (x, y) => if y == 0 { (top: 0.9pt + luma(70), bottom: 0.7pt + luma(70)) } else { (bottom: 0.35pt + luma(180)) },
      inset: (x: 4pt, y: 3.5pt),
      align: (x, y) => if y == 0 { center + horizon } else { left + top },
      ..cells,
    )
  ]
]

// 参考文献条目：编号 + 悬挂缩进
#let refitem(n, body) = block(width: 100%, above: 1.0em, below: 0.9em)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.82em)
  #text(size: 8.8pt)[
    #grid(columns: (2.1em, 1fr), align(left)[[#n]], body)
  ]
]

// 提示/要点框
#let keybox(title, body) = block(
  width: 100%, breakable: true, above: 0.9em, below: 0.9em,
  inset: (x: 10pt, y: 7pt),
  fill: c-soft,
  stroke: (left: 2pt + c-accent),
)[
  #set par(first-line-indent: 0em)
  #text(weight: "bold", fill: c-accent)[#title]
  #v(0.15em)
  #body
]

// 章标题块：居中章号与标题，下方作者行；level 1 进入目录与书签
#let chapter-head(num, title, authors) = {
  v(0.25cm)
  align(center)[
    #text(size: 10pt, fill: luma(110), tracking: 0.08em)[第 #num 章]
    #v(0.28cm)
    #text(size: 17pt, weight: "bold")[#title]
    #v(0.35cm)
    #text(size: 9.8pt, fill: luma(70))[#authors]
  ]
  v(0.55cm)
}

// 部首页：包含 level 1 标题，进入目录与书签
#let part-page(roman, zh, en) = page(header: none, numbering: none)[
  #v(5.0cm)
  #align(center)[#line(length: 30%, stroke: 0.7pt + luma(150))]
  #v(0.35cm)
  #heading(level: 1, numbering: none)[第 #roman 部分　#zh]
  #align(center)[#text(size: 11pt, fill: luma(90))[#en]]
  #v(0.35cm)
  #align(center)[#line(length: 30%, stroke: 0.7pt + luma(150))]
]

// 图注来源等小字说明
#let figsrc(body) = text(size: 8.4pt, fill: luma(80), body)

// 章末开放获取说明
#let oa-note() = block(above: 1.2em, below: 0.6em)[
  #set par(first-line-indent: 0em, leading: 0.68em)
  #text(size: 8.5pt, fill: luma(95))[*开放获取说明* 本章依据知识共享署名 4.0 国际许可协议（CC BY 4.0）授权开放获取，许可全文见 http://creativecommons.org/licenses/by/4.0/。]
]
