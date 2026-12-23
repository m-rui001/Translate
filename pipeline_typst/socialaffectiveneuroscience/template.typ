// ============================================================
//  《日常人际互动的社会与情感神经科学：从理论到方法》中文译本
//  Social and Affective Neuroscience of Everyday Human Interaction:
//  From Theory to Methodology
//  P. S. Boggio, T. S. H. Wingenbach, M. L. da Silveira Coêlho,
//  W. E. Comfort, L. Murrins Marques, M. V. C. Alves (eds.) · Springer 2023
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#24405f")
#let c-main-d = rgb("#16283d")
#let c-accent = rgb("#2f8f83")
#let c-accent-l = rgb("#e9f4f2")
#let c-amber = rgb("#b06a1f")
#let c-amber-l = rgb("#fbf4e8")
#let c-rose = rgb("#a64b5a")
#let c-rose-l = rgb("#f9eef0")
#let c-soft = rgb("#edf2f6")
#let c-soft2 = rgb("#f7f9fb")
#let c-line = rgb("#b8c8d6")
#let c-ink = luma(24)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.05cm, top: 2.15cm, bottom: 1.9cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.4pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[日常人际互动的社会与情感神经科学　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set heading(outlined: true, bookmarked: true, numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章
  show heading.where(level: 1): it => {
    block(above: 1.85cm, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em, linebreaks: "optimized")
      #line(length: 100%, stroke: 2pt + c-main)
      #v(0.55em)
      #text(size: 20.5pt, fill: c-main-d, it.body)
      #v(0.45em)
      #line(length: 28%, stroke: 1.1pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 14pt, fill: c-main-d, it.body)
    #v(0.22em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.38em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.8pt, fill: c-main, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em)
  show figure.caption: it => align(center)[
    #block(width: 88%)[
      #set align(left)
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.1pt, font: ("Times New Roman", "Noto Serif SC"))
      #it.body
    ]
  ]
  body
}

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set align(left)
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（紧边界裁剪；题注宽度 88%）
#let figimg(num, cap, src, width: 80%, above: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: 0.9em
)[
  #figure(
    align(center, box(width: width, image(src, width: 100%))),
    caption: [#text(weight: "bold", fill: c-main-d)[图 #num]　#cap],
    supplement: none, numbering: none, gap: 0.36em
  )
]

// CeTZ 矢量重绘插图
#let figcetz(num, cap, body, width: 88%, above: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: 0.9em
)[
  #figure(
    align(center, box(width: width, align(center, body))),
    caption: [#text(weight: "bold", fill: c-main-d)[图 #num]　#cap],
    supplement: none, numbering: none, gap: 0.36em
  )
]

// 表格（三线表）
#let tab(num, cap, body, note: none, size: 8.8pt, breakable: false) = block(
  width: 100%, breakable: breakable, above: 0.9em, below: 0.95em
)[
  #figure(
    {
      align(center)[
        #set text(size: size)
        #body
      ]
      if note != none {
        v(0.25em)
        block(width: 92%)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
          #text(size: 8.0pt, fill: luma(70), note)
        ]
      }
    },
    caption: [#text(weight: "bold", fill: c-main-d)[表 #num]　#cap],
    supplement: none, numbering: none, kind: table, gap: 0.42em
  )
]

// 三线表辅助线
#let tline = table.hline(stroke: 0.7pt + c-main-d)
#let tmid = table.hline(stroke: 0.45pt + luma(130))
#let tbot = table.hline(stroke: 0.7pt + c-main-d)

// ---------------- 公式块 ----------------
#let eq(n, body, above: 0.55em, below: 0.55em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.4em,
    align: (center + horizon, right + horizon),
    body,
    text(size: 9.6pt)[(#n)]
  )
]

#let eqn(body, above: 0.45em, below: 0.45em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------------- 摘要 / 说明框 ----------------
#let abstractbox(body, keywords: none) = block(
  width: 100%, breakable: false, above: 0.7em, below: 0.95em,
  fill: c-soft2, stroke: (left: 2.4pt + c-accent),
  inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
  #set text(size: 9.5pt)
  #text(weight: "bold", fill: c-main-d, size: 9.8pt)[摘　要]　#body
  #if keywords != none {
    v(0.3em)
    text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[关键词]　#keywords]
  }
]

#let notebox(body) = block(
  width: 100%, breakable: true, above: 0.75em, below: 0.75em,
  stroke: 0.6pt + c-line, fill: c-soft2,
  inset: (x: 10pt, y: 7pt), radius: 2pt
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.6pt)
  #body
]

#let epigraph(body, source) = block(
  width: 86%, above: 0.7em, below: 1.0em,
  inset: (left: 14pt, right: 6pt), stroke: (left: 1.2pt + c-line)
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.6pt, fill: luma(55), style: "italic")
  #body
  #v(0.25em)
  #align(right)[#text(size: 9.4pt, style: "normal", fill: luma(70))[——#source]]
]

// ---------------- 列表 ----------------
#let glist(..items, marker: "•") = block(width: 100%, grid(
  columns: (1.15em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glistx(items, start: 1) = block(width: 100%, grid(
  columns: (1.5em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + start).], it)).flatten()
))
#let glistm(pairs) = block(width: 100%, grid(
  columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..pairs.map(((m, it)) => (text(fill: c-main-d)[#m], it)).flatten()
))

// ---------------- 参考文献 ----------------
#let reflist(items, size: 8.8pt) = block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #grid(
    columns: (1.0em, 1fr), column-gutter: 0.3em,
    align: (left + top, left + top),
    row-gutter: 0.28em,
    ..items.map(it => (text(size: 7.4pt, fill: c-accent)[▸], text(size: size, it))).flatten()
  )
]

#let smalltext(body) = block(width: 100%)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.78em, spacing: 0.6em)
  #set text(size: 9.4pt)
  #body
]

// 作者行
#let authorline(names) = align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #v(-0.25em)
  #text(size: 10.2pt, fill: luma(55), font: ("Times New Roman", "Noto Serif SC"))[#names]
]

// ---------------- 封面 / 扉页 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#eef3f6"), stroke: none))
  #place(top + left, rect(width: 100%, height: 13.0cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.4cm, fill: c-accent, stroke: none))
  // 装饰性社交脑网络：节点与连线
  #place(top + left, dx: 13.3cm, dy: 1.15cm, canvas({
    import draw: *
    let nodes = ((0,0),(1.6,-0.9),(3.2,0.2),(4.9,-0.7),(6.3,0.3),(2.4,-1.9),(4.2,-2.0),(5.6,-1.4),(1.0,-2.6),(6.8,-0.6))
    let edges = ((0,1),(1,2),(2,3),(3,4),(1,5),(5,6),(6,7),(7,4),(2,6),(0,8),(8,5),(2,7),(3,7))
    for (a,b) in edges {
      line(nodes.at(a), nodes.at(b), stroke: (paint: rgb("#6fb5ab"), thickness: 0.7pt))
    }
    for (i,p) in nodes.enumerate() {
      circle(p, radius: if i in (2,5) {0.15} else {0.09}, fill: if i in (2,5) {rgb("#f0b46a")} else {rgb("#d7e8ea")}, stroke: none)
    }
  }))
  #place(top + left, dx: 1.9cm, dy: 1.35cm, box(width: 14cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.4pt, fill: rgb("#cfe0e8"), font: "Times New Roman")[
      SOCIAL AND AFFECTIVE NEUROSCIENCE OF EVERYDAY HUMAN INTERACTION
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 2.9cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 33pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[日常人际互动的]
    #v(0.28em)
    #text(size: 33pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[社会与情感]
    #v(0.28em)
    #text(size: 33pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[神经科学]
    #v(0.62em)
    #text(size: 15.5pt, fill: rgb("#cfe6e3"), font: ("Noto Serif SC", "Times New Roman"))[从理论到方法]
    #v(0.75em)
    #text(size: 9.8pt, fill: rgb("#9fc6ce"), font: "Times New Roman", style: "italic")[
      Social and Affective Neuroscience of Everyday Human Interaction: From Theory to Methodology
    ]
    #v(0.85em)
    #line(length: 24%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.9cm, dy: 13.65cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 11pt, weight: "bold", fill: c-main-d)[
      Paulo Sérgio Boggio　·　Tanja S. H. Wingenbach　·　Marília Lira da Silveira Coêlho
    ]
    #v(0.18em)
    #text(size: 11pt, weight: "bold", fill: c-main-d)[
      William Edgar Comfort　·　Lucas Murrins Marques　·　Marcus Vinicius C. Alves　编
    ]
    #v(0.9em)
    #text(size: 13pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.55cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.4pt, fill: luma(80))[
      原著由 Springer（Cham）于 2023 年出版，开放获取（CC BY 4.0）\
      DOI: 10.1007/978-3-031-08651-9　·　中文译本供学习研究使用，署名原作者与译者
    ]
  ])
]

#let imprint-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.2cm)
  #align(center)[
    #text(size: 24pt, weight: "bold", fill: c-main-d)[日常人际互动的社会与情感神经科学]
    #v(0.5em)
    #text(size: 14pt)[从理论到方法]
    #v(0.4em)
    #text(size: 10.5pt, font: "Times New Roman", style: "italic", fill: luma(70))[
      Social and Affective Neuroscience of Everyday Human Interaction: From Theory to Methodology
    ]
  ]
  #v(1.2em)
  #align(center)[
    #text(size: 11pt)[Paulo Sérgio Boggio、Tanja S. H. Wingenbach、]\
    #text(size: 11pt)[Marília Lira da Silveira Coêlho、William Edgar Comfort、]\
    #text(size: 11pt)[Lucas Murrins Marques、Marcus Vinicius C. Alves　编]
    #v(0.4em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(1.4cm)
  #block(width: 82%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
    #set text(size: 9.2pt, fill: luma(55))
      本书系统呈现了社会与情感神经科学这一交叉领域的理论、基础与临床研究及研究方法。全书分为四篇：第一篇“情感神经科学”，第二篇“社会神经科学与道德情绪”，第三篇“临床神经科学”，第四篇“社会与情感神经科学中的研究方法”，共 17 章，既讨论人类情绪环路的分子成像、无意识情绪反应、具身性、美感、镜像神经元、社会认知的性别差异、道德与情绪加工的发展、社会互动中的信任，也涵盖心智游移、儿童青少年社会认知发展、第二人称神经精神病学，以及 EEG/ERP、机器学习、fMRI 与 fNIRS 超扫描、经颅刺激、眼动与瞳孔测量、面部 EMG 等方法。
  ]
  #v(0.9cm)
  #block(width: 82%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #set text(size: 8.6pt, fill: luma(75))
      原著信息：P. S. Boggio, T. S. H. Wingenbach, M. L. da Silveira Coêlho, W. E. Comfort, L. Murrins Marques, M. V. C. Alves (eds.), *Social and Affective Neuroscience of Everyday Human Interaction: From Theory to Methodology*, Springer, Cham, 2023, XXXIII + 302 pp. DOI: 10.1007/978-3-031-08651-9.\
      开放获取许可：Creative Commons Attribution 4.0 International (CC BY 4.0)。本书出版获得瑞士国家科学基金会（Swiss National Science Foundation）支持。\
      中文翻译：坟头草。译文仅供学习与研究使用；原文所有权利归原作者与出版者所有。
  ]
]

// 前置部分标题（不进目录）
#let fmhead(title) = block(above: 1.3cm, below: 1.0em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(size: 18pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#title]
  ]
  #v(0.9em)
]

#let fm-sub(title) = block(above: 1.0em, below: 0.5em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 12.4pt, weight: "bold", fill: c-main, font: ("Noto Sans SC", "Times New Roman"))[#title]
  #v(0.35em)
]

// 目录页
#let toc-page() = {
  page(numbering: "i", header: none)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[#text(size: 19pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[目　录]]
    #v(0.9em)
    #show outline.entry: set text(size: 10pt)
    #show outline.entry.where(level: 1): set text(size: 10.6pt, weight: "bold")
    #outline(title: none, depth: 2, indent: auto)
  ]
}
