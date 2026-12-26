// 《新兴电池技术助力清洁能源转型：成本、可持续性与性能分析》版式与公共组件
// 原书：Stefano Passerini, Linda Barelli, Manuel Baumann, Jens F. Peters, Marcel Weil (eds.)
// Emerging Battery Technologies to Boost the Clean Energy Transition (Springer, 2024, CC BY 4.0)
// 中文翻译：坟头草

#import "cetz_figs.typ": *

#let c-accent = rgb("#1f4e79")
#let c-soft = rgb("#eef3f8")

// 带编号的独立公式：居中公式 + 右侧编号
#let eqn(num, body) = block(width: 100%, above: 0.85em, below: 0.85em)[
  #grid(columns: (1fr, 3.0em), align(center + horizon, body), align(right + horizon, text(size: 9.5pt, fill: luma(60))[#("(" + num + ")")]))
]

// 无编号独立公式
#let diseq(body) = block(width: 100%, above: 0.8em, below: 0.8em, align(center, body))

// CeTZ 重绘图：居中图形 + 图注
#let figcetz(num, cap, body, width: 96%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #let orig = (
    "1.1": "figures/fig1.1.png",
    "11.1": "figures/fig11.1.png",
    "15.1": "figures/fig15.1.png",
    "16.2": "figures/fig16.2.png",
  )
  #align(center, if num in orig { image(orig.at(num), width: 86%) } else { body })
  #v(0.28em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
      #text(size: 9pt)[#text(weight: "bold")[图 #num]：#cap]
    ]
  ]
]

// 插图：原始图片居中 + 中文图注
#let figimg(num, cap, file, width: 78%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center, image(file, width: width))
  #v(0.28em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
      #text(size: 9pt)[#text(weight: "bold")[图 #num]：#cap]
    ]
  ]
]

// 表题（置于表格上方）
#let tabcap(num, cap) = block(width: 100%, sticky: true, above: 0.9em, below: 0.28em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(width: 94%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
      #text(size: 9pt)[#text(weight: "bold")[表 #num]：#cap]
    ]
  ]
]

// 表注
#let tabnote(body) = block(width: 100%, above: 0.12em, below: 0.42em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.58em)
  #text(size: 8pt, fill: luma(55), body)
]

// 章节作者、单位与关键词
#let chapmeta(authors, affs, kws) = block(width: 100%, above: 0.3em, below: 1.0em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.65em)
  #align(center, text(size: 10pt)[#authors])
  #if affs != none and repr(affs) != "[]" {
    v(0.28em)
    align(center, text(size: 8.2pt, fill: luma(80))[#affs])
  }
  #if kws != none and repr(kws) != "[]" {
    v(0.4em)
    block(width: 100%, inset: (x: 7pt, y: 4pt), fill: c-soft, radius: 2pt)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.62em)
      #text(size: 8.3pt)[#text(weight: "bold", fill: c-accent)[关键词：] #kws]
    ]
  }
]

// 参考文献条目（悬挂缩进）
#let refitem(num, body) = block(width: 100%, above: 1.0em, below: 0.9em, breakable: true)[
  #set par(first-line-indent: 0em, hanging-indent: 1.9em, justify: false, leading: 0.82em)
  #set text(size: 8.7pt)
  [#num. #body]
]

// 索引字母与条目
#let idxletter(l) = block(above: 0.75em, below: 0.25em)[
  #set par(first-line-indent: 0em)
  #text(size: 10.5pt, weight: "bold", fill: c-accent, l)
]
#let idxentry(zh, orig, pages) = block(width: 100%, above: 0em, below: 0.20em)[
  #set par(first-line-indent: 0em, hanging-indent: 1.4em, justify: false, leading: 0.56em)
  #set text(size: 8.8pt)
  #zh（#orig） #h(0.35em) #text(fill: luma(95))[#pages]
]

// 撰稿人条目
#let contribitem(name, affs) = block(width: 100%, above: 0em, below: 0.36em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.58em)
  #set text(size: 8.9pt)
  #text(weight: "bold")[#name]　#affs
]
