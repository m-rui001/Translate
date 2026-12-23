// ============================================================
//  《社会工作、社会测量与心理剧》中文译本
//  Social Work, Sociometry, and Psychodrama:
//  Experiential Approaches for Group Therapists, Community Leaders,
//  and Social Workers — Scott Giacomucci
//  Springer Nature Singapore, 2021 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#17365d")
#let c-main-d = rgb("#0d2138")
#let c-accent = rgb("#c26a2e")
#let c-accent-l = rgb("#fbf1e8")
#let c-teal = rgb("#2c6e63")
#let c-teal-l = rgb("#e9f2f0")
#let c-sand = rgb("#f7f3ec")
#let c-soft = rgb("#eaf0f6")
#let c-soft2 = rgb("#f5f8fb")
#let c-line = rgb("#b9c6d4")
#let c-ink = luma(22)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "社会工作、社会测量与心理剧",
    author: ("斯科特·贾科穆奇", "坟头草"),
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
        align(center)[社会工作、社会测量与心理剧　·　斯科特·贾科穆奇 著　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)

  // 一级标题：章 / 部分 / 序言 / 参考文献 / 索引
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.7cm, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.6em)
      #text(size: 17.5pt, fill: c-main-d, it.body)
      #v(0.48em)
      #line(length: 26%, stroke: 1.3pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.4em, below: 0.6em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13.8pt, fill: c-main-d, it.body)
    #v(0.25em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.48em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 11.9pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10.8pt, fill: c-teal, it.body)
  ]

  // 目录条目样式
  show outline.entry.where(level: 1): it => {
    v(0.48em, weak: true)
    text(size: 10.8pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.5em, text(size: 9.5pt, it))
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
#let h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)
#let numsec(num, title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, [#num　#title])
#let numsubsec(num, title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, [#num　#title])
#let subsub(title) = heading(level: 4, numbering: none, outlined: true, bookmarked: false, title)

// 章首副标题（不进目录）
#let subtitle(body) = block(above: 0.2em, below: 0.6em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(size: 12.4pt, fill: luma(55), body)
]

// 摘要
#let abstract(body) = block(
  width: 100%, above: 0.55em, below: 0.9em,
  inset: (left: 0.9em, right: 0.3em),
  stroke: (left: 2.2pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.8pt, fill: luma(40))
  #body
]
#let keywords(body) = block(width: 100%, above: 0.15em, below: 1.15em)[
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
#let figcetz(num, cap, body, width: 88%, above: 0.9em, zoom: 100%) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, scale(zoom, reflow: true, body)))
  #v(0.36em)
  #figcap(num, cap)
]
#let figimg(num, cap, src, width: 74%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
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
#let glist(..items, marker: "•") = block(width: 100%, above: 0.45em, below: 0.65em, grid(
  columns: (1.1em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glist-enum(..items) = block(width: 100%, above: 0.45em, below: 0.65em, grid(
  columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + 1).], it)).flatten()
))

// ---------------- 引文 / 案例框 ----------------
#let quoteblock(body) = block(
  width: 94%, above: 0.6em, below: 0.75em,
  inset: (left: 0.9em, right: 0.4em),
  stroke: (left: 2pt + c-line),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.5em)
  #set text(size: 9.7pt, fill: luma(45))
  #body
]
#let casebox(body) = block(
  width: 100%, above: 0.7em, below: 0.85em, breakable: true,
  inset: (left: 0.75em, right: 0.75em, top: 0.55em, bottom: 0.6em),
  fill: c-sand, stroke: (left: 2.2pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
  #set text(size: 9.6pt)
  #body
]
#let keybox(body) = block(
  width: 100%, above: 0.7em, below: 0.85em, breakable: true,
  inset: (left: 0.75em, right: 0.75em, top: 0.55em, bottom: 0.6em),
  fill: c-soft, stroke: (left: 2.2pt + c-main),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
  #set text(size: 9.6pt)
  #body
]

// ---------------- 参考文献列表 ----------------
#let refs-list(items) = block(width: 100%, above: 0.45em, below: 1.1em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: false, leading: 0.74em, spacing: 0.52em)
  #set text(size: 9.2pt)
  #for (i, it) in items.enumerate() {
    if i > 0 { parbreak() }
    it
  }
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.55cm, fill: c-accent, stroke: none))
  // 装饰条
  #place(top + left, dx: 1.9cm, dy: 6.9cm, line(length: 14.5cm, stroke: 0.6pt + rgb("#7a8ba1")))
  #place(top + left, dx: 1.9cm, dy: 17.9cm, line(length: 14.5cm, stroke: 0.6pt + rgb("#7a8ba1")))
  #place(top + left, dx: 1.9cm, dy: 1.55cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.8pt, fill: rgb("#e3c9a4"), font: "Times New Roman")[
      SOCIAL WORK, SOCIOMETRY, AND PSYCHODRAMA　·　SPRINGER NATURE 2021
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 4.15cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.46em)
    #text(size: 31pt, weight: "bold", fill: white)[社会工作、社会测量与心理剧]
    #v(0.62em)
    #text(size: 15.5pt, fill: rgb("#f0d9b8"), font: "Times New Roman")[
      Social Work, Sociometry, and Psychodrama
    ]
    #v(0.35em)
    #text(size: 12pt, fill: rgb("#e7d2b4"), font: "Times New Roman")[
      Experiential Approaches for Group Therapists, Community Leaders, and Social Workers
    ]
    #v(0.9em)
    #line(length: 22%, stroke: 1.5pt + rgb("#d98a48"))
  ])
  #place(top + left, dx: 1.9cm, dy: 10.6cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 14pt, weight: "bold", fill: white)[斯科特·贾科穆奇　著]
    #v(0.32em)
    #text(size: 10pt, fill: rgb("#e7d2b4"), font: "Times New Roman")[Scott Giacomucci]
    #v(0.9em)
    #text(size: 12.5pt, fill: rgb("#f3c99a"), weight: "bold")[坟头草　译]
  ])
  #place(top + left, dx: 1.9cm, dy: 14.1cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.52em)
    #set text(size: 8.4pt, fill: rgb("#e9d9c0"))
    面向团体治疗师、社区领袖与社会工作者的体验式方法\
    施普林格·自然（Springer Nature）2021 年版中文全译本\
    原作以 CC BY 4.0 许可发布；本译本依同一许可发布，署名原作者与译者
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.9cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 9pt, fill: rgb("#c9d3df"), font: "Times New Roman")[
      Psychodrama in Counselling, Coaching and Education · Volume 1
    ]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.5cm)
  #align(center)[
    #text(size: 25pt, weight: "bold", fill: c-main-d)[社会工作、社会测量与心理剧]
    #v(0.55em)
    #text(size: 13.5pt, font: "Times New Roman", style: "italic", fill: luma(60))[
      Social Work, Sociometry, and Psychodrama
    ]
    #v(0.3em)
    #text(size: 10.5pt, font: "Times New Roman", fill: luma(75))[
      Experiential Approaches for Group Therapists, Community Leaders, and Social Workers
    ]
    #v(1.3em)
    #text(size: 12.5pt)[斯科特·贾科穆奇（Scott Giacomucci）　著]
    #v(0.45em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.1cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #text(size: 9.5pt, fill: luma(50))[
        本书首次系统地将雅各布·L·莫雷诺（Jacob L. Moreno）的方法——社会测量、心理剧与团体心理治疗——整合进社会工作领域。作者从社会工作与莫雷诺方法各自的历史、哲学、理论与实务出发，阐明二者在人际关系、自发性与创造性、角色理论、增权与社会主义等主题上的深刻共鸣，并将创伤知情实践、人际神经生物学、优势视角与循证研究纳入这一整合框架。书中以大量案例片段、操作指令、评估工具（社会原子、角色原子、时间线、光谱图、定位图、地板检查、踏入式社会测量等）展示如何与团体、个人、社区、组织和教育场景工作，兼顾临床社会工作者、团体治疗师、社区领袖、督导与教师的需要。
      ]
    ]
  ]
  #v(0.9cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 8.8pt, fill: luma(72))[
        原作信息：Giacomucci, Scott. (2021). *Social Work, Sociometry, and Psychodrama: Experiential Approaches for Group Therapists, Community Leaders, and Social Workers*. Psychodrama in Counselling, Coaching and Education, Vol. 1. Singapore: Springer Nature Singapore. https://doi.org/10.1007/978-981-33-6342-7。\
        原作许可：Creative Commons Attribution 4.0 International（CC BY 4.0）。本译本依同一许可发布。\
        封面由本译本重新设计；书中示意图均以 CeTZ 重绘为中文版，历史照片取自原书并作紧边界裁切，图号与原书一致。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #v(0.8cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.5em)
  #text(size: 9.3pt)[
    © 2021 The Editor(s) (if applicable) and The Author(s)。*Social Work, Sociometry, and Psychodrama* 由施普林格·自然新加坡有限公司（Springer Nature Singapore Pte Ltd.）出版，依 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.5em)
  #text(size: 9.3pt)[
    您可自由地以任何媒介或格式共享、复制、分发和传播本书文本，并可改编文本，但须适当署名、提供许可链接，并说明是否作出修改。许可见 https://creativecommons.org/licenses/by/4.0/ 。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    原作出版者：施普林格·自然新加坡有限公司（Springer Nature Singapore Pte Ltd.），2021 年。丛书：Psychodrama in Counselling, Coaching and Education，第 1 卷，丛书主编 Jochen Becker-Ebel 与 Scott Giacomucci。ISSN 2662-5490；ISSN 2662-5504（电子版）。ISBN 978-981-33-6341-0（印刷版）；ISBN 978-981-33-6342-7（电子版）。DOI：10.1007/978-981-33-6342-7。
  ]
  #v(0.55em)
  #text(size: 9.3pt, weight: "bold", fill: c-main-d)[关于本书]
  #v(0.3em)
  #text(size: 9.2pt)[
    本书是首部将莫雷诺的三大方法——社会测量、心理剧、团体心理治疗——与社会工作历史、哲学、理论及实务系统整合的专著。全书共二十一章，分为六大部分：第一编（第 2–3 章）梳理社会工作团体工作与莫雷诺方法的历史；第二编（第 4–6 章）阐释莫雷诺哲学、社会测量理论与心理剧理论同社会工作价值及理论的交汇；第三编（第 7–10 章）探讨创伤、人际神经生物学、优势与互助视角、循证实践；第四编（第 11–15 章）呈现团体工作中的社会测量与心理剧实务；第五编（第 16–17 章）介绍个别社会工作中的应用；第六编（第 18–20 章）讨论社区、组织与教育中的社会测量、社会剧与角色训练；第 21 章以心理剧书信形式展望未来。每章均附摘要、关键词与参考文献。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    译名说明：本译本中的莫雷诺方法术语尽可能采用中文心理剧界的通行译法（如 sociometry 译“社会测量”、psychodrama 译“心理剧”、sociodrama 译“社会剧”、tele 译“人际拉力”、role reversal 译“角色互换”、double 译“替身”、surplus reality 译“剩余现实”、cultural conserve 译“文化保存物”等），首次出现时酌情附原文以便对照。参考文献按学术惯例保留原文。图号、表号与原书一致；历史照片取自原书并作紧边界裁切，示意图以 CeTZ 重绘为中文版。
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

// ---------------- 部分扉页 ----------------
#let quote(body) = quoteblock(body)

#let dialogueblock(body) = block(
  width: 100%, above: 0.55em, below: 0.75em, breakable: true,
  inset: (left: 0.75em, right: 0.55em, top: 0.35em, bottom: 0.35em),
  fill: c-soft2, stroke: (left: 1.8pt + c-teal),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.5em)
  #set text(size: 9.35pt)
  #body
]

#let part-page(num, title, en, body) = page(numbering: "1")[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.4cm)
  #align(center)[
    #text(size: 12pt, fill: c-accent, weight: "bold", tracking: 0.15em)[第 #num 编]
    #v(0.8em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[#title]
    #v(0.6em)
    #text(size: 10.5pt, font: "Times New Roman", style: "italic", fill: luma(90))[#en]
    #v(0.7em)
    #line(length: 22%, stroke: 1.3pt + c-accent)
    #v(1.2em)
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.9em, spacing: 0.75em)
      #set text(size: 10.2pt, fill: luma(40))
      #body
    ]
  ]
]
