// ============================================================
//  《全球公共卫生的社会科学视角》中文译本
//  Social Science Perspectives on Global Public Health
//  Vincent La Placa and Julia Morgan (eds.)
//  Routledge, 2023（CC BY-NC-ND 4.0）
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-main = rgb("#155a66")
#let c-main-d = rgb("#0c3b45")
#let c-accent = rgb("#2f8a78")
#let c-accent-l = rgb("#e8f4f1")
#let c-amber = rgb("#a56a1a")
#let c-soft = rgb("#edf5f6")
#let c-line = rgb("#b7cdd2")
#let c-ink = luma(22)
#let c-ink2 = luma(72)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 7.8pt, fill: luma(128), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[全球公共卫生的社会科学视角　·　坟头草译]
      }
    },
    footer: context {
      set text(size: 8.2pt, fill: luma(110), font: ("Times New Roman", "Noto Sans SC"))
      align(center, counter(page).display())
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：部分扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 6.0cm, below: 1.4em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #align(center)[
        #line(length: 28%, stroke: 1.4pt + c-accent)
        #v(0.8em)
        #text(size: 22pt, weight: "bold", fill: c-main-d, it.body)
        #v(0.75em)
        #line(length: 20%, stroke: 0.8pt + c-line)
      ]
    ]
  }
  // 二级标题：章
  show heading.where(level: 2): it => {
    block(above: 1.1em, below: 1.0em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
      #line(length: 100%, stroke: 1.5pt + c-main)
      #v(0.72em)
      #text(size: 16.4pt, weight: "bold", fill: c-main-d, it.body)
      #v(0.55em)
      #line(length: 32%, stroke: 0.9pt + c-accent)
    ]
  }
  // 三级标题：节
  show heading.where(level: 3): it => block(above: 1.35em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 12.8pt, weight: "bold", fill: c-main, it.body)
    #v(0.12em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  // 四级标题：小节
  show heading.where(level: 4): it => block(above: 1.0em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
    #text(size: 11.2pt, weight: "bold", fill: c-accent, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  body
}

// 章首：一行标题（进入目录）＋作者行（不进目录）
#let chaphead(num, title, authors: (), en: none, subtitle: none) = {
  pagebreak(weak: true)
  heading(level: 2, outlined: true, bookmarked: true)[第 #num 章　#title]
  block(above: 0.1em, below: 1.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    #text(size: 10.6pt, fill: c-ink2)[#authors.join("　")]
    #if subtitle != none {
      linebreak()
      v(0.16em)
      text(size: 9.4pt, fill: luma(95))[#subtitle]
    }
    #if en != none {
      linebreak()
      v(0.18em)
      text(size: 8.8pt, fill: luma(115), font: "Times New Roman", style: "italic")[#en]
    }
  ]
}

// 部分扉页（一级标题进入目录与书签）
#let partpage(title, en: none, sub: none) = {
  heading(level: 1, outlined: true, bookmarked: true)[#title]
  block(above: 0.2em, below: 0em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
    #align(center)[
      #if en != none { text(size: 10.5pt, fill: luma(110), font: "Times New Roman", style: "italic")[#en] }
      #if sub != none {
        v(0.55em)
        text(size: 10.2pt, fill: luma(85))[#sub]
      }
    ]
  ]
  pagebreak()
}

// 引文块
#let quote(body) = block(
  width: 100%, above: 0.55em, below: 0.62em,
  inset: (left: 11pt, right: 4pt, top: 1pt, bottom: 1pt),
  stroke: (left: 1.8pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.8pt, fill: luma(48))
  #body
]

// 案例框 / 专栏框
#let casebox(title, body, fill: c-soft, stroke: c-line) = block(
  width: 100%, above: 0.95em, below: 0.85em, breakable: false,
  inset: (x: 11pt, y: 9pt),
  fill: fill, stroke: 0.7pt + stroke, radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.62em)
  #set text(size: 9.7pt)
  #if title != none {
    block(below: 0.42em)[
      #set par(first-line-indent: 0pt, justify: false)
      #text(size: 11pt, weight: "bold", fill: c-main-d, title)
    ]
  }
  #body
]

// 图注：88% 宽、两端对齐、行距 0.72em
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（紧边界裁剪）
#let figr(num, cap, src, width: 80%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.35em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图
#let figcetz(num, cap, body, width: 86%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.35em)
  #figcap(num, cap)
]

// 表题（置于表格上方，88% 宽）
#let tabcap(num, cap) = block(width: 100%, above: 0.95em, below: 0.38em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
    ]
  ]
]

// 表格封装：标题 + 表格 + 表注
#let tab(num, cap, cols, body, note: none, size: 8.8pt, widths: auto) = {
  tabcap(num, cap)
  block(width: 100%, breakable: false, above: 0.1em, below: 0.4em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, table(
      columns: if widths == auto { cols } else { widths },
      align: left + horizon,
      stroke: (x, y) => (
        top: if y == 0 { 1pt + c-main } else { 0.35pt + luma(196) },
        bottom: if y == 0 { 0.7pt + c-main } else { 0.35pt + luma(196) },
        left: none, right: none,
      ),
      inset: (x: 4pt, y: 3.2pt),
      ..body
    ))
  ]
  if note != none { tabnote(note) }
}

#let tabnote(body) = block(width: 96%, above: 0.22em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// 列表（grid 两列，避免悬挂错位）
#let glist(..items, marker: "•") = table(
  columns: (1.2em, 1fr), column-gutter: 0.35em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
)
#let glistx(items, markers: none) = table(
  columns: (1.6em, 1fr), column-gutter: 0.35em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(fill: c-main-d)[#if markers == none { (i+1) } else { markers.at(i) }],
    it)).flatten()
)

// 参考文献条目（grid 悬挂缩进，9.3pt，西文优先 Times New Roman）
#let reflist(items, title: [参考文献]) = {
  block(above: 1.15em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 12.6pt, weight: "bold", fill: c-main)[#title]
    #v(0.22em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.42em)
    #set text(size: 9.2pt)
    #table(
      columns: (1.0em, 1fr), column-gutter: 0.32em,
      stroke: none, inset: (x: 0pt, y: 2.1pt),
      align: (left + top, left + top),
      ..items.map(it => ([], it)).flatten()
    )
  ]
}

// 拓展资源 / 阅读条目（与参考文献同风格，字体略小）
#let reslist(items, title: [拓展资源与阅读]) = reflist(items, title: title)

// 封面
#let cover-page() = page(margin: 0cm, numbering: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 14.2cm, fill: c-main-d, stroke: none))
  #place(top + left, dx: 0cm, dy: 0cm, rect(width: 100%, height: 0.5cm, fill: c-accent, stroke: none))
  #place(top + left, dx: 0cm, dy: 14.2cm, rect(width: 100%, height: 0.16cm, fill: rgb("#8fc8bd"), stroke: none))
  #place(top + left, dx: 1.9cm, dy: 2.0cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.3em)
    #text(size: 8.6pt, fill: rgb("#c6dfe5"), font: "Times New Roman")[ROUTLEDGE　·　开放获取（CC BY-NC-ND 4.0）]
  ])
  #place(top + left, dx: 1.9cm, dy: 4.35cm, box(width: 15.6cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.44em)
    #text(size: 29pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[全球公共卫生的\ 社会科学视角]
    #v(0.68em)
    #text(size: 12.6pt, fill: rgb("#d3e8ed"))[Social Science Perspectives on Global Public Health]
    #v(0.85em)
    #line(length: 26%, stroke: 1.2pt + rgb("#7fbfb0"))
    #v(0.72em)
    #text(size: 10.4pt, fill: rgb("#cfe4e9"))[
      文森特·拉普拉卡　朱莉娅·摩根　编
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 15.35cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13.2pt, weight: "bold", fill: c-main-d)[文森特·拉普拉卡　朱莉娅·摩根　编]
    #v(0.45em)
    #text(size: 9.4pt, fill: luma(82), font: "Times New Roman")[
      Vincent La Placa · Julia Morgan (Eds.)
    ]
    #v(1.35em)
    #text(size: 12.4pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.75cm, box(width: 15.6cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.48em)
    #text(size: 8.4pt, fill: luma(108))[
      原书 Routledge 2023 年版（CC BY-NC-ND 4.0）中文全译本\
      本译本供学习研究使用，署名原作者与译者
    ]
  ])
]

// 书名页（附内容简介）
#let title-page() = page(numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.6cm)
  #align(center)[
    #text(size: 22pt, weight: "bold", fill: c-main-d)[全球公共卫生的社会科学视角]
    #v(0.85em)
    #text(size: 10.8pt, font: "Times New Roman", style: "italic")[
      Social Science Perspectives on Global Public Health
    ]
    #v(1.55em)
    #text(size: 11.4pt)[文森特·拉普拉卡（Vincent La Placa）\
      朱莉娅·摩根（Julia Morgan）　编]
    #v(0.55em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(1.6cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.9pt, fill: luma(68))[
        本书以社会正义为视角，探讨当代全球健康与福祉中既有及新兴的议题。全书分为两编：第一编介绍全球公共卫生中的伦理学、经济学、健康差异与全球化等关键概念；第二编各章则探讨公共卫生干预的设计与实施、社会企业的作用、气候变化、可持续性与健康、口腔健康、暴力、安宁疗护、心理健康、孤独感、营养以及多元性别等具体挑战。各章在第一编理论框架的基础上展开，并将实质性内容与更广泛的语境相联结。本书采取包容性的全球视角，是全球健康、公共卫生与医学社会学专业本科生和研究生的重要读物。
      ]
    ]
  ]
  #v(1.4cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(75))[
        原书：Vincent La Placa and Julia Morgan (eds.), *Social Science Perspectives on Global Public Health*, London: Routledge, 2023, https://doi.org/10.4324/9781003128373。\
        原书依 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0）许可开放获取；本中文译本为学习研究用非商业翻译，署名原作者与译者。
      ]
    ]
  ]
]

// 版权页
#let copyright-page() = page(numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #v(10.2cm)
  #block(width: 80%)[
    #text(size: 8.8pt, fill: luma(72))[
      原书 *Social Science Perspectives on Global Public Health* 由 Vincent La Placa 与 Julia Morgan 编辑，Routledge（Taylor & Francis Group）出版，2023 年第一版，ISBN 978-1-032-12837-3（ebk），DOI: 10.4324/9781003128373。原书开放获取版本由 Knowledge Unlatched（KU）资助。\
      原书选编与编辑内容 © 2023 Vincent La Placa and Julia Morgan；各章内容 © 各章作者。原书以 CC BY-NC-ND 4.0 许可发布。\
      中文译本：坟头草译，仅供学习研究之用。
    ]
  ]
]

// 献词页
#let dedication-page() = page(numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.9em)
  #v(6.5cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(55))[
      安奈斯·奈特（Anneyce Knight，1959—2021）——\ 亲爱的母亲与祖母，鼓舞人心的作家与旅人，\ 令人深切怀念的朋友与同事
    ]
  ]
  #v(1.2em)
  #align(center)[
    #text(size: 10.5pt, fill: luma(55))[
      保罗·法默（Paul Farmer，1959—2022）——\ 我们所有人的灵感之源
    ]
  ]
]

#let toc-page() = {
  block(above: 0.4em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #text(size: 20pt, weight: "bold", fill: c-main-d)[目　　录]
    ]
  ]
  outline(title: none, depth: 2, indent: 1.1em)
}
