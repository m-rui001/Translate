// ============================================================
//  《古代地中海世界的活态宗教》中文译本
//  Lived Religion in the Ancient Mediterranean World
//  ed. Gasparini, Patzelt, Raja, Rieger, Rüpke, Urciuoli
//  De Gruyter, 2020 (CC BY-NC-ND 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#1d3b45")
#let c-main-d = rgb("#12282f")
#let c-accent = rgb("#b5562f")
#let c-accent-l = rgb("#fbf0e6")
#let c-teal = rgb("#2c6e63")
#let c-sand = rgb("#f6f1e8")
#let c-soft = rgb("#e9f0f1")
#let c-line = rgb("#b7c5c8")
#let c-ink = luma(20)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "古代地中海世界的活态宗教：从考古学、历史学与古典学进路看宗教转型",
    author: ("瓦伦蒂诺·加斯帕里尼", "迈克·帕策尔特", "鲁比娜·拉亚", "安娜-卡塔琳娜·里格尔", "约尔格·吕普克", "埃米利亚诺·鲁本斯·乌尔丘奥利", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.1cm, right: 2.2cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[古代地中海世界的活态宗教　·　加斯帕里尼等 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 导论 / 参考文献 / 索引
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.7cm, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.55em)
      #text(size: 17pt, fill: c-main-d, it.body)
      #v(0.45em)
      #line(length: 25%, stroke: 1.3pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13.4pt, fill: c-main-d, it.body)
    #v(0.22em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.6pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10.6pt, fill: c-teal, it.body)
  ]

  // 目录条目样式
  show outline.entry.where(level: 1): it => {
    v(0.45em, weak: true)
    text(size: 10.6pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.5em, text(size: 9.4pt, it))
  }

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em, spacing: 0.32em)
  body
}

// ---------------- 标题辅助 ----------------
#let h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)
#let subsub(title) = heading(level: 4, numbering: none, outlined: true, bookmarked: true, title)

// 章首英文标题（不进目录）
#let origtitle(body) = block(above: 0.1em, below: 0.35em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
  #text(size: 10pt, fill: luma(90), style: "italic", font: "Times New Roman", body)
]

#let byline(body) = align(center, block(above: 0.15em, below: 0.1em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.64em)
  #text(size: 11.2pt, fill: luma(55), body)
])

#let affil(body) = align(center, block(above: 0.1em, below: 0.85em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.64em)
  #text(size: 9.6pt, fill: luma(95), style: "italic", body)
])

// 摘要
#let abstract(body) = block(
  width: 100%, above: 0.55em, below: 1.0em,
  inset: (left: 0.9em, right: 0.3em),
  stroke: (left: 2.2pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.7pt, fill: luma(40))
  #body
]

#let keywords(body) = block(width: 100%, above: 0.1em, below: 1.1em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #set text(size: 9.5pt, fill: luma(50))
  #body
]

// 章首题引（epigraph）
#let epigraph(body, source: none) = block(width: 86%, above: 0.5em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.4em)
  #set text(size: 9.3pt, fill: luma(60))
  #body
  #if source != none { parbreak(); align(right)[— #source] }
]

// 引文块（正文中的块引用）
#let bq(body) = block(
  width: 100%, above: 0.5em, below: 0.72em,
  inset: (left: 1.0em, right: 0.5em),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.45em)
  #set text(size: 9.4pt, fill: luma(35))
  #body
]

// 铭文 / 原文引录（居中或缩进的小字块）
#let inscription(body) = block(width: 92%, above: 0.5em, below: 0.72em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.76em, spacing: 0.4em)
  #set text(size: 9.2pt, font: ("Times New Roman", "Noto Serif SC"))
  #body
]

// 诗歌 / 颂诗行（逐行左对齐，保留分行）
#let poem(body) = block(
  width: 100%, above: 0.45em, below: 0.72em,
  inset: (left: 1.4em, right: 0.4em),
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.78em, spacing: 0.35em)
  #set text(size: 9.6pt)
  #body
]

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.0pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]
#let figimg(num, cap, src, width: 82%, above: 0.85em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.34em)
  #figcap(num, cap)
]
#let figcetz(num, cap, body, width: 88%, above: 0.85em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.34em)
  #figcap(num, cap)
]
#let figblock(num, cap, body, breakable: false, above: 0.85em) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.32em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let th(body, size: 8.5pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.5pt) = text(size: size, body)
#let tabcap(num, cap) = align(center)[
  #block(width: 90%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.0pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
  ]
]
#let tableblock(num, cap, body, breakable: false, above: 0.85em) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #tabcap(num, cap)
  #v(0.28em)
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
#let refs-list(..items) = block(width: 100%, above: 0.45em, below: 1.0em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: false, leading: 0.74em, spacing: 0.5em)
  #set text(size: 9.0pt)
  #for (i, it) in items.pos().enumerate() {
    if i > 0 { parbreak() }
    it
  }
]

#let refs-body(body) = block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: false, leading: 0.74em, spacing: 0.5em)
  #set text(size: 9.0pt)
  #body
]

// ---------------- 索引样式 ----------------
#let indexletter(body) = block(above: 0.75em, below: 0.25em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 12pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#body]
]
#let indexentry(body) = block(width: 100%, above: 0.12em, below: 0.12em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.0em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.5cm, fill: c-accent, stroke: none))
  #place(bottom + center, dy: 0cm, image("figures/cover_art.jpg", width: 100%))
  #place(top + left, dx: 1.9cm, dy: 1.5cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.6pt, fill: rgb("#e3c9a4"), font: "Times New Roman")[
      DE GRUYTER　·　2020　·　OPEN ACCESS
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 3.7cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 42pt, weight: "bold", fill: white)[古代地中海世界的]
    #v(0.12em)
    #text(size: 42pt, weight: "bold", fill: white)[活态宗教]
    #v(0.65em)
    #text(size: 14.5pt, fill: rgb("#f0d9b8"))[从考古学、历史学与古典学进路看宗教转型]
    #v(0.45em)
    #text(size: 10.4pt, fill: rgb("#e3c9a4"), font: "Times New Roman", style: "italic")[
      Lived Religion in the Ancient Mediterranean World: Approaching Religious Transformations from Archaeology, History and Classics
    ]
    #v(0.9em)
    #line(length: 24%, stroke: 1.5pt + rgb("#d98a48"))
  ])
  #place(top + left, dx: 1.9cm, dy: 11.5cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 12pt, weight: "bold", fill: white)[瓦伦蒂诺·加斯帕里尼　等 编]
    #v(0.25em)
    #text(size: 9pt, fill: rgb("#e7d2b4"))[
      V. Gasparini · M. Patzelt · R. Raja · A.-K. Rieger · J. Rüpke · E. R. Urciuoli
    ]
    #v(0.75em)
    #text(size: 11.5pt, fill: rgb("#f3c99a"), weight: "bold")[坟头草　译]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.5cm)
  #align(center)[
    #text(size: 26pt, weight: "bold", fill: c-main-d)[古代地中海世界的活态宗教]
    #v(0.5em)
    #text(size: 13.5pt, fill: luma(45))[从考古学、历史学与古典学进路看宗教转型]
    #v(0.8em)
    #text(size: 10.5pt, font: "Times New Roman", style: "italic", fill: luma(75))[
      Lived Religion in the Ancient Mediterranean World:\
      Approaching Religious Transformations from Archaeology, History and Classics
    ]
    #v(1.5em)
    #text(size: 11.5pt)[瓦伦蒂诺·加斯帕里尼、迈克·帕策尔特、鲁比娜·拉亚、]
    #v(0.15em)
    #text(size: 11.5pt)[安娜-卡塔琳娜·里格尔、约尔格·吕普克、埃米利亚诺·鲁本斯·乌尔丘奥利　编]
    #v(0.3em)
    #text(size: 10pt, fill: luma(70))[与伊丽莎白·贝格曼（Elisabeth Begemann）合作]
    #v(0.55em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(0.9cm)
  #align(center)[
    #block(width: 86%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.84em)
      #text(size: 9.4pt, fill: luma(45))[
        本书汇集“活态古代宗教”（Lived Ancient Religion）研究项目的阶段性成果，从考古学、历史学与古典学等多学科视角，考察古代地中海世界宗教实践、经验、身体与空间的动态转型。全书分为四编：第一编“体验宗教”关注宗教经验的语言表达、赞美诗形式、出神预言、对神明的称呼、朝圣与诅咒仪式；第二编“一种名为身体的‘物’”探讨解剖还愿物、疼痛中的身体、圣徒崇拜的物质中介与殉道者的身体消费；第三编“活态场所”分析圣地挪用、地方神祇认同、帕尔米拉宴饮邀请与罗马郊区墓葬空间；第四编“转换符码”则讨论象征性哀悼、异象文本、非犹太人的犹太仪式实践、尤利安皇帝与早期基督教的经典挪用。各章均附详细注释与参考文献，是理解古代宗教“活态”转向的重要参考。
      ]
    ]
  ]
  #v(0.8cm)
  #align(center)[
    #block(width: 86%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 8.6pt, fill: luma(72))[
        原作信息：Gasparini, Valentino; Patzelt, Maik; Raja, Rubina; Rieger, Anna-Katharina; Rüpke, Jörg; Urciuoli, Emiliano Rubens (eds.). (2020). *Lived Religion in the Ancient Mediterranean World: Approaching Religious Transformations from Archaeology, History and Classics*. Berlin/Boston: De Gruyter. DOI: 10.1515/9783110557596。\
        原作许可：Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0）。本译本为中文全译本；各章版权归各章作者所有。\
        封面插画取自原书封面：献祭场景，罗马壁画，庞贝/穆雷奇内（Murecine）B 建筑，公元 1 世纪（庞贝考古公园）。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #v(0.7cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.45em)
  #text(size: 9.2pt)[
    © 2020 Gasparini, Patzelt, Raja, Rieger, Rüpke, Urciuoli（编）；各章 © 各章作者。*Lived Religion in the Ancient Mediterranean World: Approaching Religious Transformations from Archaeology, History and Classics* 由瓦尔特·德·格鲁伊特有限公司（Walter de Gruyter GmbH, Berlin/Boston）出版，依 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License（CC BY-NC-ND 4.0）许可开放获取。中文译本 © 坟头草。
  ]
  #v(0.4em)
  #text(size: 9.2pt)[
    您可自由地共享、复制、分发和传播本书文本，但须适当署名、不得用于商业目的，且不得改编、转换或基于本书创作衍生作品。许可见 https://creativecommons.org/licenses/by-nc-nd/4.0/ 。本书在 European Research Council（ERC）支持下出版。
  ]
  #v(0.45em)
  #text(size: 9.1pt)[
    原书书号：ISBN 978-3-11-055757-2（印刷本）；e-ISBN (PDF) 978-3-11-055759-6；e-ISBN (EPUB) 978-3-11-055794-7。DOI：https://doi.org/10.1515/9783110557596。美国国会图书馆控制号：2019953611。原书封面图像：献祭场景，罗马壁画，Murecine/Pompeii B 建筑，公元 1 世纪（Parco Archeologico di Pompei）。原书排版：Integra Software Services Pvt. Ltd.；印刷与装订：CPI books GmbH, Leck。
  ]
  #v(0.45em)
  #text(size: 9.3pt, weight: "bold", fill: c-main-d)[关于本书]
  #v(0.25em)
  #text(size: 9.1pt)[
    “活态宗教”是研究遥远过去宗教实践、观念与制度的新路径。本书将这一路径运用于古代地中海世界，主张宗教变迁始于家庭与个体实践，而非群体与城邦之间的竞争；全书围绕宗教经验、身体表达、场所挪用与符码转换四组议题，汇集考古学、历史学、古典学与宗教学者的专题研究，并附有详尽的作者简介与索引。
  ]
  #v(0.45em)
  #text(size: 9.3pt, weight: "bold", fill: c-main-d)[译名与体例说明]
  #v(0.25em)
  #text(size: 9.1pt)[
    本译本中的专有名词、神名、人名与地名尽可能采用通行中文译名，并在首次出现处保留拉丁字母或希腊文原文，以便读者对照查阅；古代文献缩写、铭文编号与参考文献条目按学术惯例保留原文。原书注释为页下脚注，本译本以 Typst 脚注形式保留在对应位置。图号、表号与原书一致；图片为原书插图的紧边界裁切（已合成透明蒙版并铺白底），地图与平面图按原方向旋转摆正，统计图以 CeTZ 重绘为中文版。索引条目标注原书页码。
  ]
]

#let toc-page() = {
  set page(numbering: "i", header: none)
  counter(page).update(1)
  block(above: 0.4cm, below: 0.95em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.32em)
    #line(length: 100%, stroke: 1.6pt + c-main)
  ]
  outline(title: none, depth: 2, indent: 1.4em)
}
