// 《核与中微子天体物理学中的现代问题》版式与公共组件
// 原作者：Arak M. Mathai, Hans J. Haubold
// 原书：Modern Problems in Nuclear and Neutrino Astrophysics, 2nd ed., Springer 2026, CC BY 4.0
// 中文翻译：坟头草

#import "@preview/cetz:0.5.0": canvas, draw

#let c-accent = rgb("#1f4e79")
#let c-soft = rgb("#eef3f8")

// 带编号的行间公式：编号右对齐
#let eqn(num, body) = block(width: 100%, above: 0.85em, below: 0.85em)[
  #grid(columns: (1fr, 3.2em), align(center + top, body), align(right + top, text(size: 9.5pt, fill: luma(60))[#("(" + num + ")")]))
]

// 图题（居中，小字号）
#let figcap-block(num, cap) = align(center)[
  #block(width: 92%)[
    #set par(first-line-indent: 0em, justify: false, leading: 0.72em)
    #text(size: 9pt)[#text(weight: "bold")[图 #num]：#cap]
  ]
]

// 插图：图片居中，图注置于下方
#let figimg(num, cap, file, width: 78%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, image(file, width: width))
  #v(0.25em)
  #figcap-block(num, cap)
]

// 两页拼接的插图（单张合并图）
#let figtall(num, cap, file, width: 56%) = block(width: 100%, breakable: true, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, image(file, width: width))
  #v(0.25em)
  #figcap-block(num, cap)
]

// CeTZ 重绘插图：图注格式与原图一致
#let figcetz(num, cap, body, width: 80%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #let orig = (
    "2.3": "figures/fig2.3.png",
    "2.4": "figures/fig2.4.png",
    "4.7": "figures/fig4.7.png",
  )
  #align(center, box(width: width, if num in orig { image(orig.at(num), width: 100%) } else { body }))
  #v(0.25em)
  #figcap-block(num, cap)
]

// 表题（置于表格上方）
#let tabcap(num, cap) = block(width: 100%, above: 0.9em, below: 0.3em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.72em)
      #text(size: 9pt)[#text(weight: "bold")[表 #num]：#cap]
    ]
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

// 参考文献环境：悬挂缩进、编号 [1]
#let reflist(body) = block(width: 100%, above: 0.5em, below: 0.8em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.66em, spacing: 0.62em)
  #set text(size: 9.2pt)
  #body
]

#let refitem(n, body) = block(width: 100%, above: 1.0em, below: 0.9em)[
  #grid(columns: (2.4em, 1fr), text(size: 9.2pt, fill: luma(40))[#("[" + str(n) + "]")], body)
]
