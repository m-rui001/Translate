// 《暗物质导论：证据、候选者与实验搜寻》版式与公共组件
// 原作者：Laura Baudis（Springer, Lecture Notes in Physics 1052, 2026, CC BY 4.0）
// 中文翻译：坟头草

#let c-accent = rgb("#1f4e79")
#let c-soft = rgb("#eef3f8")

// 带编号的行间公式：编号右对齐
#let eqn(num, body) = block(width: 100%, above: 0.7em, below: 0.7em)[
  #set par(first-line-indent: 0em, justify: false)
  #grid(columns: (1fr, 2.9em), align(center + horizon, body), align(right + horizon, text(size: 9.5pt, fill: luma(60))[#("(" + num + ")")]))
]

// 图：图注置于固定 88% 宽块内，正文式两端对齐
#let figbox(num, cap, body, width: 80%) = block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, body)
  #v(0.22em)
  #block(width: 88%)[
    #set par(first-line-indent: 0em, justify: true, leading: 0.72em, spacing: 0.72em)
    #text(size: 9pt)[#text(weight: "bold")[图 #num]　#cap]
  ]
]

#let figimg(num, body, width: 80%) = figbox(num, body, image("figures/fig_" + num.replace(".", "_") + ".png", width: width), width: width)
#let figcetz(num, cap, drawing, width: 78%) = {
  let orig = (
    "3.1": "figures/fig_3_1.png",
    "5.10": "figures/fig_5_10.png",
    "6.1": "figures/fig_6_1.png",
    "6.6": "figures/fig_6_6.png",
  )
  figbox(num, cap, if num in orig { image(orig.at(num), width: 76%) } else { drawing }, width: width)
}

// 表题（置于表格上方）
#let tabcap(num, cap) = block(width: 100%, above: 0.85em, below: 0.25em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0em, justify: true, leading: 0.72em)
      #text(size: 9pt)[#text(weight: "bold")[表 #num]　#cap]
    ]
  ]
]

// 章首摘要
#let chapabstract(body) = block(width: 92%, above: 0.5em, below: 0.9em, inset: (x: 10pt, y: 7pt), fill: c-soft, stroke: (left: 2pt + c-accent))[
  #set par(first-line-indent: 0em, leading: 0.78em, justify: true)
  #text(size: 9.6pt)[#text(weight: "bold", fill: c-accent)[摘要]　#body]
]

// 参考文献条目：grid 悬挂对齐
#let refs(body) = block(width: 100%, above: 0.65em, below: 0.65em)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.78em, spacing: 0.48em)
  #set text(size: 9.4pt)
  #body
]
#let ref(n, body) = grid(columns: (1.8em, 1fr), column-gutter: 0.4em, align(right, text(size: 9.4pt)[#n.]), text(size: 9.4pt, body))

// 延伸阅读列表
#let further(body) = block(width: 100%, above: 0.55em, below: 0.7em)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.8em, spacing: 0.55em)
  #body
]

// 习题解答小标题
#let prob(body) = block(above: 0.85em, below: 0.35em)[
  #set par(first-line-indent: 0em)
  #text(weight: "bold", fill: c-accent, body)
]

// 常用表格样式
#let booktable(columns: 1, ..args) = table(
  columns: columns,
  stroke: 0.4pt + luma(170),
  inset: (x: 5pt, y: 4pt),
  align: left + horizon,
  ..args
)
