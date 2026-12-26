// 《气象与海洋学中的基本数值方法》版式与公共组件
// 原作者：Kristofer Döös, Peter Lundberg, Aitor Aldama Campino
// 中文翻译：坟头草

#import "cetz_figs.typ": *

#let c-accent = rgb("#1f4e79")
#let c-soft = rgb("#eef3f8")

// 带编号的行间公式：编号右对齐
#let eqn(num, body) = block(width: 100%, above: 0.8em, below: 0.8em)[
  #grid(columns: (1fr, 2.9em), align(center + horizon, body), align(right + horizon, text(size: 9.5pt, fill: luma(60))[#("(" + num + ")")]))
]

// CeTZ 重绘插图：图注格式与原图一致
#let figcetz(num, cap, body, width: 78%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #let orig = (
    "4.1": "figures/fig4.1.png",
    "12.11": "figures/fig12.11.png",
  )
  #align(center, box(width: width, if num in orig { image(orig.at(num), width: 100%) } else { body }))
  #v(0.25em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
      #text(size: 9pt)[#text(weight: "bold")[图 #num]：#cap]
    ]
  ]
]

// 插图：图片居中，图注置于下方
#let figimg(num, cap, file, width: 78%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, image(file, width: width))
  #v(0.25em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
      #text(size: 9pt)[#text(weight: "bold")[图 #num]：#cap]
    ]
  ]
]

// 表题（置于表格上方）
#let tabcap(num, cap) = block(width: 100%, above: 0.9em, below: 0.25em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
      #text(size: 9pt)[#text(weight: "bold")[表 #num]：#cap]
    ]
  ]
]

// 代码块
#let codeblk(body) = block(width: 100%, breakable: true, above: 0.75em, below: 0.75em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
  #text(font: ("Consolas", "Noto Sans SC"), size: 8.6pt, body)
]

// 习题小标题
#let exhead(body) = block(above: 0.9em, below: 0.35em)[
  #set par(first-line-indent: 0em)
  #text(weight: "bold", fill: c-accent, body)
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
