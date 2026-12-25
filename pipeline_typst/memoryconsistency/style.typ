// 《内存一致性与缓存一致性引论（第二版）》版式与公共组件
// 中文排版：正文 Noto Serif SC / Times New Roman，标题 Noto Sans SC

#let c-accent = rgb("#1f4e79")
#let c-shade = rgb("#d8e8dc")

// 插图块：图号与图注位于图下方
#let fig(num, cap, body) = block(width: 100%, breakable: false, above: 1.05em, below: 1.05em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, body)
  #v(0.25em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
      #text(size: 9pt)[#text(weight: "bold")[图 #num]：#cap]
    ]
  ]
]

// 表格块：表号与表注位于表上方
#let tab(num, cap, body) = block(width: 100%, breakable: true, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(width: 94%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
      #text(size: 9pt)[#text(weight: "bold")[表 #num]：#cap]
    ]
  ]
  #v(0.25em)
  #body
]

// 代码/协议伪代码块
#let codeblk(num, cap, body) = block(width: 100%, breakable: true, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(width: 94%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
      #text(size: 9pt)[#text(weight: "bold")[程序 #num]：#cap]
    ]
  ]
  #v(0.25em)
  #body
]

// 无编号代码块（小型片段）
#let snippet(body) = block(width: 100%, breakable: true, above: 0.7em, below: 0.7em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
  #text(font: ("Consolas", "Noto Sans SC"), size: 8.6pt, body)
]

// 术语框 / 提示框
#let keybox(title, body) = block(
  width: 100%, breakable: true, above: 0.9em, below: 0.9em,
  inset: (x: 10pt, y: 7pt),
  fill: rgb("#f4f7fa"),
  stroke: (left: 2pt + c-accent),
)[
  #set par(first-line-indent: 0em)
  #text(weight: "bold", fill: c-accent)[#title]
  #v(0.15em)
  #body
]

// 协议表：小字号、可跨页；传入 table 内容
#let ptable(body) = text(size: 7.6pt, body)

// 参考文献列表
#let refs-list(body) = block(width: 100%)[
  #set par(first-line-indent: 0em, leading: 0.58em, spacing: 0.18em, hanging-indent: 1.6em, justify: false)
  #set text(size: 9.2pt)
  #body
]
