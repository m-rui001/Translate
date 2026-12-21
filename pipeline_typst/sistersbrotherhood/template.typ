// ============================================================
//  《兄弟会中的姐妹们：哲学学习中的疏离与包容》中文译本
//  Erika Ruonakoski, Sisters of the Brotherhood: Alienation and
//  Inclusion in Learning Philosophy (Springer, 2023, CC BY 4.0)
//  中文翻译：坟头草
// ============================================================

// ---------------- 配色 ----------------
#let c-blue = rgb("#1d46a0")
#let c-deep = rgb("#132c63")
#let c-accent = rgb("#b8741a")
#let c-accent-l = rgb("#fbf3e6")
#let c-line = rgb("#b9c3d4")
#let c-soft = rgb("#eef2f8")
#let c-ink = luma(24)

// ---------------- 页眉 ----------------
#let runhead = context {
  set text(size: 7.8pt, fill: luma(120), font: ("Times New Roman", "Noto Sans SC"))
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [兄弟会中的姐妹们：哲学学习中的疏离与包容],
    [埃丽卡·鲁奥纳科斯基　著　·　坟头草　译],
  )
  v(-0.3em)
  line(length: 100%, stroke: 0.45pt + luma(188))
}

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "兄弟会中的姐妹们：哲学学习中的疏离与包容",
    author: ("埃丽卡·鲁奥纳科斯基", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (x: 2.2cm, top: 2.35cm, bottom: 2.1cm),
    numbering: "1",
    number-align: center,
    header: runhead,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.4pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
    fill: c-ink,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 致谢 / 缩略语 / 索引
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.15cm, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #line(length: 100%, stroke: 2.0pt + c-blue)
      #v(0.55em)
      #text(size: 18.5pt, fill: c-deep, it.body)
      #v(0.45em)
      #line(length: 22%, stroke: 1.2pt + c-accent)
    ]
  }
  // 二级标题：节 / 参考文献
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.6em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.56em)
    #text(size: 13.2pt, fill: c-deep, it.body)
    #v(0.24em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  // 三级标题
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 11.4pt, fill: c-blue, it.body)
  ]

  // 目录条目样式
  show outline.entry.where(level: 1): it => {
    v(0.42em, weak: true)
    text(size: 10.6pt, weight: "bold", fill: c-deep, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.5em, text(size: 9.7pt, it))
  }

  show link: set text(fill: c-blue)
  show strong: set text(fill: c-deep)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show footnote.entry: set text(size: 8.5pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.32em)
  body
}

// ---------------- 标题辅助 ----------------
#let chapter(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第 #num 章　#title],
)
#let sec(num, title) = heading(
  level: 2, numbering: none, outlined: true, bookmarked: true,
  [#num　#title],
)
#let refs-head() = heading(
  level: 2, numbering: none, outlined: true, bookmarked: true, [参考文献],
)

// ---------------- 章首摘要 ----------------
#let abstract(body) = block(
  width: 100%, above: 0.5em, below: 1.2em,
  inset: (left: 0.95em, right: 0.35em),
  stroke: (left: 2.0pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.8pt, fill: luma(38))
  #text(weight: "bold", fill: c-deep)[摘要]　#body
]

// ---------------- 脚注（与前面字符同盒，防止脚注标记单独落在行首） ----------------
#let fn(pre, body) = [#pre#footnote[#body]]

// ---------------- 引文块 ----------------
#let bq(body) = block(
  width: 100%, above: 0.55em, below: 0.75em,
  inset: (left: 1.6em, right: 0.6em),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.7pt, fill: luma(42))
  #body
]

// ---------------- 列表（grid 两列） ----------------
#let glist(..items, marker: "•") = block(
  width: 100%, above: 0.55em, below: 0.85em,
  grid(
    columns: (1.05em, 1fr), column-gutter: 0.38em, row-gutter: 0.5em,
    align: (left + top, left + top),
    ..items.pos().map(it => (text(fill: c-accent, weight: "bold")[#marker], it)).flatten(),
  ),
)
#let glist-enum(..items) = block(
  width: 100%, above: 0.55em, below: 0.85em,
  grid(
    columns: (1.55em, 1fr), column-gutter: 0.38em, row-gutter: 0.5em,
    align: (left + top, left + top),
    ..items.pos().enumerate().map(((i, it)) => (
      text(fill: c-deep, weight: "bold")[（#(i + 1)）], it,
    )).flatten(),
  ),
)

// ---------------- 参考文献列表 ----------------
#let reflist(entries) = block(width: 100%, above: 0.45em, below: 1.1em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.73em, spacing: 0.45em)
  #set text(size: 9.25pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.42em,
    row-gutter: 0.46em,
    align: (left + top, left + top),
    ..entries.enumerate().map(((i, it)) => (
      text(fill: c-accent, size: 8.6pt)[[#(i + 1)]],
      it,
    )).flatten(),
  )
]

// ---------------- 封面 / 扉页 / 版权页 ----------------
#let cover-page() = page(margin: 0pt, numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #place(top + left, image("figures/orig_cover.png", width: 100%, height: 100%, fit: "stretch"))
  #place(top + left, dx: 2.0cm, dy: 12.2cm, box(width: 17cm)[
    #text(size: 9pt, fill: rgb("#c9d6f2"), tracking: 0.14em, font: "Times New Roman")[SPRINGERBRIEFS IN PHILOSOPHY]
    #v(0.55em)
    #text(size: 31pt, weight: "bold", fill: white)[兄弟会中的姐妹们]
    #v(0.28em)
    #text(size: 18pt, fill: rgb("#e8eefc"))[哲学学习中的疏离与包容]
    #v(0.55em)
    #line(length: 34%, stroke: 1.6pt + rgb("#e7b45a"))
    #v(0.55em)
    #text(size: 11pt, fill: rgb("#dbe4f7"), font: "Times New Roman", style: "italic")[
      Sisters of the Brotherhood: Alienation and Inclusion in Learning Philosophy
    ]
  ])
  #place(top + left, dx: 2.0cm, dy: 21.3cm, box(width: 17cm)[
    #text(size: 12.5pt, fill: white, weight: "bold")[埃丽卡·鲁奥纳科斯基　著]
    #h(0.8em)
    #text(size: 10.5pt, fill: rgb("#dbe4f7"), font: "Times New Roman")[Erika Ruonakoski]
    #v(0.5em)
    #text(size: 13pt, fill: rgb("#f0d49b"), weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 2.0cm, dy: -1.55cm, box(width: 17cm)[
    #text(size: 8.5pt, fill: rgb("#c9d6f2"))[Springer　·　开放获取（CC BY 4.0）　·　中文全译本]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.5cm)
  #align(center)[
    #text(size: 9.5pt, fill: c-blue, tracking: 0.1em, font: "Times New Roman")[SPRINGERBRIEFS IN PHILOSOPHY]
    #v(1.1em)
    #line(length: 16%, stroke: 1.2pt + c-accent)
    #v(1.2em)
    #text(size: 27pt, weight: "bold", fill: c-deep)[兄弟会中的姐妹们]
    #v(0.5em)
    #text(size: 16pt, fill: c-blue)[哲学学习中的疏离与包容]
    #v(1.4em)
    #text(size: 12pt, fill: luma(70), font: "Times New Roman", style: "italic")[
      Sisters of the Brotherhood: Alienation and Inclusion in Learning Philosophy
    ]
    #v(2.5em)
    #text(size: 13pt)[埃丽卡·鲁奥纳科斯基　著]
    #v(0.3em)
    #text(size: 10.5pt, fill: luma(80), font: "Times New Roman")[Erika Ruonakoski]
    #v(1.5em)
    #text(size: 12.5pt, fill: c-accent, weight: "bold")[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #block(width: 80%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #set text(size: 9pt, fill: luma(85))
      SpringerBriefs in Philosophy. Springer Nature Switzerland AG, 2023. 开放获取（CC BY 4.0）。
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
  #grid(
    columns: (1fr, 4.0cm),
    column-gutter: 0.9em,
    [
      #text(size: 13pt, weight: "bold", fill: c-deep)[版权、许可与出版信息]
      #v(0.35em)
      #text(size: 9.2pt)[
        原书：Erika Ruonakoski. *Sisters of the Brotherhood: Alienation and Inclusion in Learning Philosophy*. SpringerBriefs in Philosophy. Cham: Springer Nature Switzerland AG, 2023. XI + 97 pp. 印刷版 ISBN 978-3-031-16669-3；电子版 ISBN 978-3-031-16670-9；ISSN 2211-4548（印刷）、2211-4556（电子）；DOI：https://doi.org/10.1007/978-3-031-16670-9。
      ]
      #v(0.35em)
      #text(size: 9.2pt)[
        原作 © The Author(s) 2023，以 Creative Commons Attribution 4.0 International License（CC BY 4.0）开放获取发布，许可全文见 https://creativecommons.org/licenses/by/4.0/ 。读者可自由共享、复制、分发、传播及改编原作，但须适当署名、附上许可链接并注明是否作出修改。
      ]
      #v(0.35em)
      #text(size: 9.2pt)[
        中文译本 © 坟头草 2026，依同一 CC BY 4.0 许可发布。本译本将原书译为中文并重新排版，章题、节题与正文为中文，脚注按全书连续编号，参考文献保留原书英文条目，索引词条附原文以便检索并沿用原书页码，封面沿用原书封面图版。
      ]
      #v(0.35em)
      #text(size: 9.2pt)[
        原书正文未设编号插图、表格或行间数学公式（出版方元数据所列插图即封面图版）；原书各章末的 CC BY 4.0 声明统一见本页，不再逐章重复。
      ]
      #v(0.35em)
      #text(size: 8.8pt, fill: luma(70))[
        原书出版者对出版物中地名与机构名称的司法管辖权主张、机构归属及出版商版税的立场保持中立；原书出版社地址：Springer Nature Switzerland AG，Gewerbestrasse 11, 6330 Cham, Switzerland。
      ]
    ],
    [
      #block(above: 0.15cm)[
        #image("figures/orig_cover.png", width: 100%)
        #v(-0.15em)
        #align(center, text(size: 7.8pt, fill: luma(95), font: "Times New Roman")[原书封面图版])
      ]
    ],
  )
]

#let series-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.6em)
  #v(0.6cm)
  #text(size: 15pt, weight: "bold", fill: c-deep)[丛书简介]
  #v(-0.2em)
  #line(length: 100%, stroke: 1.2pt + c-blue)
  #v(0.4em)
  #text(size: 9.5pt)[
    “施普林格哲学简报”（SpringerBriefs in Philosophy）以简洁的篇幅概述哲学各领域的前沿研究与实际应用。丛书收录 50 至 125 页的紧凑著作，涵盖从专业研究到学术普及的广泛内容。常见主题包括：对最新分析技术的及时报告；新研究成果（如期刊论文所发表者）与语境化文献综述之间的桥梁；热点或新兴主题的速览；深入的个案研究或临床实例；以及学生为作出独立贡献而必须掌握的核心概念。
  ]
  #v(0.35em)
  #text(size: 9.5pt)[
    丛书涵盖广泛的哲学领域，包括科学哲学、逻辑学、非西方思想与西方哲学，并兼收关键思想家与先驱的传记（无论全传或节传）。施普林格简报以快速的全球电子传播、标准化的出版合同、规范的手稿准备与格式指南以及加急的制作流程为特色。征求意见与未征求意见的手稿均可提交出版。诚邀潜在作者填写并提交简报作者提案表；所有项目均将提交外部顾问进行编辑评审。
  ]
  #v(0.35em)
  #text(size: 9.5pt)[
    施普林格简报力求在录用后 8 至 12 周内出版，并通过 SpringerLink 在线平台实现快速的全球电子传播。标准简明的作者合同保证：每部手稿配有独立 ISBN；每部手稿以作者名义享有版权；作者保留将出版前版本发布在本人或所属机构网站上的权利。
  ]
]

// ---------------- 目录页排版辅助 ----------------
#let toc-title() = block(above: 0.3cm, below: 1.1em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
  #text(size: 22pt, weight: "bold", fill: c-deep)[目　录]
  #v(0.4em)
  #line(length: 100%, stroke: 1.6pt + c-blue)
]

// 简短的引文标记（未使用）
#let src(body) = text(size: 9.2pt, fill: luma(85), body)
