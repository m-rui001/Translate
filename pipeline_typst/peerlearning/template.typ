// ============================================================
//  《同伴学习的力量》中文译本
//  The Power of Peer Learning — edited by Omid Noroozi & Bram De Wever
//  Springer Cham, 2023 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#8c1d2f")
#let c-main-d = rgb("#5e1220")
#let c-accent = rgb("#d4573c")
#let c-accent-l = rgb("#fbeceb")
#let c-teal = rgb("#5b3a6b")
#let c-teal-l = rgb("#f0eaf4")
#let c-sand = rgb("#f9f2f2")
#let c-soft = rgb("#f5e9ea")
#let c-soft2 = rgb("#fbf5f5")
#let c-line = rgb("#d9b9bd")
#let c-ink = luma(22)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "同伴学习的力量",
    author: ("奥米德·诺鲁齐、布拉姆·德·韦弗", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.1cm, right: 2.24cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[同伴学习的力量　·　奥米德·诺鲁齐、布拉姆·德·韦弗 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 导论 / 参考文献
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 2.0cm, below: 1.3em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.62em)
      #text(size: 17.5pt, fill: c-main-d, it.body)
      #v(0.5em)
      #line(length: 26%, stroke: 1.3pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.45em, below: 0.62em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 14.2pt, fill: c-main-d, it.body)
    #v(0.26em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题：小节（参考文献等）
  show heading.where(level: 3): it => block(above: 1.15em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 12.2pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.95em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.0pt, fill: c-teal, it.body)
  ]

  // 目录条目样式
  show outline.entry.where(level: 1): it => {
    v(0.5em, weak: true)
    text(size: 11.0pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.5em, text(size: 9.8pt, it))
  }

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 9pt)
  body
}

// ---------------- 标题辅助 ----------------
#let chap(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第 #num 章　#title],
)
#let chap-label(label, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  heading(label: label, [第 #label 章　#title]),
)
#let h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)

// 章首副标题（不进目录）
#let subtitle(body) = block(above: 0.2em, below: 0.6em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(size: 12.6pt, fill: luma(55), body)
]

#let byline(body) = align(center, block(above: 0.2em, below: 0.15em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 11.2pt, fill: luma(60), body)
])

#let affil(body) = align(center, block(above: 0.1em, below: 0.9em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 9.8pt, fill: luma(90), style: "italic", body)
])

// 摘要
#let abstract(body) = block(
  width: 100%, above: 0.55em, below: 1.1em,
  inset: (left: 0.9em, right: 0.3em),
  stroke: (left: 2.2pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.8pt, fill: luma(40))
  #body
]

#let keywords(body) = block(width: 100%, above: 0.15em, below: 1.25em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #set text(size: 9.6pt, fill: luma(50))
  #body
]

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]
#let figcetz(num, cap, body, width: 88%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, layout(size => {
    let natural = measure(body)
    let factor = calc.min(1.5, size.width * width / natural.width) * 100%
    scale(x: factor, y: factor, reflow: true, body)
  }))
  #v(0.36em)
  #figcap(num, cap)
]
#let figimg(num, cap, src, width: 84%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.36em)
  #figcap(num, cap)
]
#let figblock(num, cap, body, breakable: false, above: 0.9em) = block(width: 100%, breakable: breakable, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.34em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let th(body, size: 8.6pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.6pt) = text(size: size, body)
#let tbz(body, size: 8.5pt) = text(size: size, weight: "bold", fill: c-main-d, body)
#let tabcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
  ]
]
#let tableblock(num, cap, body, breakable: false, above: 0.85em) = block(width: 100%, breakable: breakable, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #tabcap(num, cap)
  #v(0.3em)
  #align(center, body)
]
#let tnote(body) = block(width: 96%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// ---------------- 列表（grid 两列） ----------------
#let glist(..items, marker: "•") = block(width: 100%, above: 0.5em, below: 0.7em, grid(
  columns: (1.1em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glist-enum(..items) = block(width: 100%, above: 0.5em, below: 0.7em, grid(
  columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + 1).], it)).flatten()
))

// ---------------- 参考文献列表 ----------------
#let refhead() = heading(level: 2, numbering: none, outlined: true, bookmarked: true, [参考文献])
#let refs-list(..items) = block(width: 100%, above: 0.45em, below: 1.1em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: false, leading: 0.74em, spacing: 0.52em)
  #set text(size: 9.2pt)
  #for (i, it) in items.pos().enumerate() {
    if i > 0 { parbreak() }
    it
  }
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  // 顶部深蓝底
  #place(top + left, rect(width: 100%, height: 100%, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.55cm, fill: c-accent, stroke: none))
  // 底部原封面放射纹样裁图（无文字部分）
  
  #place(top + left, dx: 1.9cm, dy: 1.55cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.8pt, fill: rgb("#e3c9a4"), font: "Times New Roman")[
      THE POWER OF PEER LEARNING　·　SPRINGER
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 4.0cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 44pt, weight: "bold", fill: white)[同伴学习的力量]
    #v(0.55em)
    #text(size: 17pt, fill: rgb("#f0d9b8"), font: "Times New Roman")[The Power of Peer Learning]
    #v(0.85em)
    #line(length: 24%, stroke: 1.5pt + rgb("#d98a48"))
  ])
  #place(top + left, dx: 1.9cm, dy: 10.4cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 13.5pt, weight: "bold", fill: white)[奥米德·诺鲁齐、布拉姆·德·韦弗　编]
    #v(0.3em)
    #text(size: 10pt, fill: rgb("#e7d2b4"), font: "Times New Roman")[Omid Noroozi & Bram De Wever (Eds.)]
    #v(0.85em)
    #text(size: 12pt, fill: rgb("#f3c99a"), weight: "bold")[坟头草　译]
  ])
  #place(top + left, dx: 1.9cm, dy: 12.75cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #set text(size: 8.0pt, fill: rgb("#e9d9c0"))
    施普林格·自然（Springer Cham）2023 年版中文全译本\
    原作以 CC BY 4.0 许可发布；本译本依同一许可发布，署名原作者与译者
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.6cm)
  #align(center)[
    #text(size: 25pt, weight: "bold", fill: c-main-d)[同伴学习的力量]
    #v(0.55em)
    #text(size: 13pt, font: "Times New Roman", style: "italic", fill: luma(60))[The Power of Peer Learning]
    #v(1.6em)
    #text(size: 12pt)[奥米德·诺鲁齐、布拉姆·德·韦弗（Omid Noroozi & Bram De Wever）　编]
    #v(0.45em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.1cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #text(size: 9.5pt, fill: luma(50))[
        本书系统汇集同伴学习领域的前沿研究，探讨书面与口头同伴反馈、同伴评价、同伴评议、同伴互动与同伴对话如何激发教育情境中的学习过程与结果。全书分为概念、方法、技术与实证四部分，共十七章：既提出高等教育合作团队工作中同伴评价的四大支柱框架、开展学习分析范围综述与多源反馈整合研究，也考察比较判断与标准清单、随机行动者导向模型、STEAM 教学设计评价等方法论议题，介绍虚拟现实反馈、网络评价平台、群体意识工具与 Viewbrics 视频增强量规等技术方案，并通过 PeerTeach、同伴反馈取向、在线探究学习、社会与学术整合、在线培训等实证研究，展示同伴学习在多种教育情境中的应用与成效。
      ]
    ]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 8.8pt, fill: luma(72))[
        原作信息：Noroozi, Omid, & De Wever, Bram (Eds.). (2023). *The Power of Peer Learning: Fostering Students' Learning Processes and Outcomes*. Springer Cham. https://doi.org/10.1007/978-3-031-29411-2。\
        原作许可：Creative Commons Attribution 4.0 International（CC BY 4.0）。本译本依同一许可发布；各章版权归各章作者所有。\
        书中示意图、流程图与统计图均由译者重绘或整理为中文版，图号与原书一致。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #v(0.9cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.5em)
  #text(size: 9.3pt)[
    © 2023 Omid Noroozi & Bram De Wever（汇编）；各章 © 各章作者。*The Power of Peer Learning: Fostering Students' Learning Processes and Outcomes* 由施普林格·自然（Springer Cham）出版，依 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.5em)
  #text(size: 9.3pt)[
    您可自由地以任何媒介或格式共享、复制、分发和传播本书文本，并可改编文本，但须适当署名、注明是否作出修改，且不得暗示原作者认可您的使用。许可见 https://creativecommons.org/licenses/by/4.0/ 。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    原作出版者：瑞士 Cham，施普林格·自然（Springer Cham），2023 年。DOI：10.1007/978-3-031-29411-2。书号：ISBN 978-3-031-29411-2（电子版）；978-3-031-29410-5（印刷版）。丛书：Social Interaction in Learning and Development。
  ]
  #v(0.55em)
  #text(size: 9.3pt, weight: "bold", fill: c-main-d)[关于本书]
  #v(0.3em)
  #text(size: 9.2pt)[
    本书系统汇集同伴学习领域的前沿研究，探讨书面与口头同伴反馈、同伴评价、同伴评议、同伴互动与同伴对话如何激发教育情境中的学习过程与结果。全书分为概念、方法、技术与实证四部分，共十七章：既提出高等教育合作团队工作中同伴评价的四大支柱框架、开展学习分析范围综述与多源反馈整合研究，也考察比较判断与标准清单、随机行动者导向模型、STEAM 教学设计评价等方法论议题，介绍虚拟现实反馈、网络评价平台、群体意识工具与 Viewbrics 视频增强量规等技术方案，并通过 PeerTeach、同伴反馈取向、在线探究学习、社会与学术整合、在线培训等实证研究，展示同伴学习在多种教育情境中的应用与成效。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    译名说明：本译本中的国名、机构名与专有名称尽可能采用通行中文译名，并在首次出现或必要处保留原文（拉丁字母转写），以便读者对照查阅；参考文献按学术惯例保留原文。原书中各章的作者简介（脚注形式）置于对应章首页下方。图号、表号与原书一致；书中的示意图、流程图与统计图均由译者以 CeTZ 重绘为中文版，数据与图例与原图一致。
  ]
]

#let toc-page() = {
  set page(numbering: "i", header: none)
  counter(page).update(1)
  block(above: 0.5cm, below: 1.0em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.35em)
    #line(length: 100%, stroke: 1.6pt + c-main)
  ]
  outline(title: none, depth: 2, indent: 1.4em)
}
