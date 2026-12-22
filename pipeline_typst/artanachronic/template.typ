// ============================================================
//  《艺术、历史与1990年以来的时代错位干预》中文译本样式
//  Art, History, and Anachronic Interventions Since 1990
//  作者：Eva Kernbauer（埃娃·克恩鲍尔）
//  中文翻译：坟头草
// ============================================================

#let c-main = rgb("#1f3a5f")
#let c-main-d = rgb("#13263f")
#let c-accent = rgb("#9b5b32")
#let c-accent-l = rgb("#fbf3eb")
#let c-soft = rgb("#eef2f6")
#let c-soft2 = rgb("#f7f9fb")
#let c-line = rgb("#b9c5d2")
#let c-ink = luma(20)
#let c-mute = luma(105)

#let book(body) = {
  set document(
    title: "艺术、历史与1990年以来的时代错位干预",
    author: ("埃娃·克恩鲍尔", "坟头草"),
  )
  set page(
    width: 170mm,
    height: 240mm,
    margin: (inside: 20mm, outside: 17mm, top: 19mm, bottom: 18mm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      let hs = query(heading.where(level: 1)).filter(h => counter(page).at(h.location()).first() <= p)
      let name = if hs.len() > 0 { hs.last().body } else { [] }
      set text(size: 7.8pt, fill: c-mute, font: ("Noto Sans SC", "Times New Roman"))
      set par(first-line-indent: 0pt, justify: false)
      grid(
        columns: (1fr, auto),
        column-gutter: 1em,
        align(left, name),
        align(right, text(font: ("Noto Sans SC", "Times New Roman"))[艺术、历史与1990年以来的时代错位干预]),
      )
      v(-2.5pt)
      line(length: 100%, stroke: 0.4pt + c-line)
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.3pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 导论 / 致谢 / 参考文献 / 索引
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.15cm, below: 1.1em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #line(length: 100%, stroke: 1.6pt + c-main)
      #v(0.5em)
      #text(size: 17pt, fill: c-main-d, it.body)
      #v(0.42em)
      #line(length: 24%, stroke: 1.2pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.58em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13pt, fill: c-main-d, it.body)
    #v(0.24em)
    #line(length: 100%, stroke: 0.5pt + c-line)
  ]
  // 三级标题
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.46em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 11.4pt, fill: c-main, it.body)
  ]

  show outline.entry.where(level: 1): it => {
    v(0.42em, weak: true)
    text(size: 10.4pt, weight: "bold", fill: c-main-d, it)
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
  show footnote.entry: set text(size: 8.5pt)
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
#let quote(body, attrib: none) = block(
  width: 88%, above: 0.75em, below: 0.85em, inset: (left: 0.9em, right: 0.4em),
  stroke: (left: 1.6pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.55em)
  #set text(size: 9.8pt, fill: luma(45))
  #body
  #if attrib != none {
    v(0.25em)
    align(right)[—— #attrib]
  }
]
#let epigraph(body, attrib: none) = block(
  width: 90%, above: 0.4em, below: 1.0em, inset: (left: 1.0em, right: 0.5em),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.5em)
  #set text(size: 9.7pt, fill: luma(55))
  #body
  #if attrib != none {
    v(0.3em)
    align(right)[—— #attrib]
  }
]

// ---------------- 上标注释号 ----------------
#let fn(n) = super[#text(size: 0.68em, fill: c-main)[#str(n)]]

// ---------------- 图块 ----------------
// num: 图号；short: 图目录条目；cap: 完整图注；src: 图片；width: 正文区宽度百分比
#let figcap(num, cap) = block(width: 88%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.0pt, fill: luma(35))
  #text(weight: "bold", fill: c-main-d)[图 #num]　#cap
]
#let figimg(num, short, cap, src, width: 88%, tall: false, above: 0.95em, below: 0.95em) = block(
  width: 100%, breakable: false, above: above, below: below,
)[
  #metadata((num: num, short: short))
  #align(center, box(width: if tall { 58% } else { width }, image(src, width: 100%)))
  #v(0.32em)
  #align(center, figcap(num, cap))
]
#let figimg-w(num, short, cap, src, width: 100%, tall: false, above: 0.95em, below: 0.95em) = figimg(
  num, short, cap, src, width: width, tall: tall, above: above, below: below,
)

// ---------------- 章末注释 ----------------
#let notes(title: [注　释]) = block(above: 1.35em, below: 0.5em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #line(length: 32%, stroke: 0.8pt + c-accent)
  #v(0.3em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 11.2pt, fill: c-main-d, title)
]
#let notes-block() = notes()
#let notef(num, body) = block(above: 0.28em, below: 0.28em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.36em)
  #set text(size: 8.9pt, fill: luma(35))
  #text(fill: c-main, weight: "bold")[#num.] #body
]
#let note-list(..items) = block(width: 100%, above: 0.35em, below: 1.0em)[
  #set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.36em)
  #set text(size: 8.9pt, fill: luma(35))
  #grid(
    columns: (1.55em, 1fr),
    column-gutter: 0.35em,
    row-gutter: 0.42em,
    align: (right + top, left + top),
    ..items.pos().enumerate().map(((i, it)) => (
      text(fill: c-main, weight: "bold")[#(i + 1).], it
    )).flatten()
  )
]

// ---------------- 参考文献列表 ----------------
#let refs-list(..items) = block(width: 100%, above: 0.35em, below: 0.9em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.1em, justify: false, leading: 0.72em, spacing: 0.42em)
  #set text(size: 8.9pt)
  #for it in items.pos() {
    [#it]
    parbreak()
  }
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(width: 170mm, height: 240mm, margin: 0pt, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#edf2f6"), stroke: none))
  #place(top + left, rect(width: 100%, height: 8mm, fill: c-main-d, stroke: none))
  #place(top + left, dy: 8mm, rect(width: 100%, height: 1.6mm, fill: c-accent, stroke: none))
  // 封面作品：拉克斯媒体小组《擒纵机构》（局部），图中钟面文字已译成中文
  #place(top + center, dy: 17mm, box(width: 128mm, height: 125mm, clip: true, image("figures/cover_clock_zh.png", width: 128mm)))
  #place(top + left, dx: 17mm, dy: 148mm, box(width: 136mm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 9.2pt, fill: c-main, tracking: 0.05em)[艺术史研究丛书　·　Routledge Studies in Art Historiography]
    #v(0.55cm)
    #text(size: 23.5pt, weight: "bold", fill: c-main-d)[艺术、历史与]
    #linebreak()
    #text(size: 23.5pt, weight: "bold", fill: c-main-d)[1990年以来的]
    #linebreak()
    #text(size: 23.5pt, weight: "bold", fill: c-main-d)[时代错位干预]
    #v(0.42cm)
    #line(length: 38%, stroke: 1.4pt + c-accent)
    #v(0.38cm)
    #text(size: 11.6pt, fill: luma(45))[埃娃·克恩鲍尔　著]
    #v(0.16cm)
    #text(size: 10.2pt, fill: luma(95))[Eva Kernbauer]
  ])
  #place(bottom + left, dx: 17mm, dy: -17mm, box(width: 136mm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #grid(columns: (1fr, auto), align(left)[
      #text(size: 11.4pt, fill: c-main-d)[坟头草　译]
    ], align(right)[
      #text(size: 8.6pt, fill: c-mute)[Routledge　·　2022]
    ])
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(3.0cm)
  #block(width: 100%)[
    #text(size: 10pt, fill: c-main, tracking: 0.08em)[艺术史研究丛书]
    #v(0.25cm)
    #text(size: 8.8pt, fill: c-mute)[Studies in Art Historiography]
    #v(1.3cm)
    #text(size: 26pt, weight: "bold", fill: c-main-d)[艺术、历史与]
    #linebreak()
    #text(size: 26pt, weight: "bold", fill: c-main-d)[1990年以来的]
    #linebreak()
    #text(size: 26pt, weight: "bold", fill: c-main-d)[时代错位干预]
    #v(0.85cm)
    #line(length: 30%, stroke: 1.2pt + c-accent)
    #v(0.6cm)
    #text(size: 11.5pt, fill: luma(55))[埃娃·克恩鲍尔　著]
    #v(0.2cm)
    #text(size: 9.8pt, fill: c-mute)[Eva Kernbauer]
    #v(2.6cm)
    #text(size: 9.4pt, fill: luma(70))[Art, History, and Anachronic Interventions Since 1990]
    #v(0.2cm)
    #text(size: 11pt, fill: c-main-d)[坟头草　译]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.82em, spacing: 0.72em)
  #set text(size: 8.8pt, fill: luma(45))
  #v(5.4cm)
  #block(width: 100%)[
    #text(size: 12.4pt, weight: "bold", fill: c-main-d)[艺术、历史与1990年以来的时代错位干预]
    #v(0.25cm)
    #text(size: 9.2pt, fill: luma(75))[Art, History, and Anachronic Interventions Since 1990]
    #v(0.32cm)
    #text(size: 9.2pt)[埃娃·克恩鲍尔　著　　坟头草　译]
    #v(0.75cm)
    #line(length: 100%, stroke: 0.5pt + c-line)
    #v(0.5cm)
    #text(size: 8.6pt)[
      原书由 Routledge（Taylor & Francis 集团旗下）于 2022 年出版，为“艺术史研究丛书”（Studies in Art Historiography）之一，丛书主编 Richard Woodfield。
    ]
    #v(0.28cm)
    #text(size: 8.6pt)[原书开放获取，依 Creative Commons Attribution Non-Commercial 4.0 Unported Licence（CC BY-NC 4.0）授权，全文 PDF 见 https://www.oapen.org。]
    #v(0.28cm)
    #text(size: 8.6pt)[原书 ISBN：978-0-367-76325-1（精装）；978-0-367-76326-8（平装）；978-1-003-16641-2（电子书）。DOI：10.4324/9781003166412。]
    #v(0.28cm)
    #text(size: 8.6pt)[本中文译本仅用于非商业用途，依原书许可协议译出；书中作品图片版权归各艺术家、收藏机构及摄影者所有。]
    #v(0.75cm)
    #line(length: 100%, stroke: 0.5pt + c-line)
    #v(0.45cm)
    #text(size: 8.4pt, fill: luma(75))[坟头草译　·　2026 年 12 月　·　中文全译本]
  ]
]

#let toc-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #v(0.4cm)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 19pt, fill: c-main-d)[目　录]
  #v(0.35em)
  #line(length: 100%, stroke: 1.2pt + c-main)
  #v(0.7em)
  #show outline.entry.where(level: 1): set text(weight: "bold")
  #outline(title: none, depth: 2)
]

#let series-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.82em, spacing: 0.7em)
  #v(1.6cm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 15pt, weight: "bold", fill: c-main-d)[艺术史研究丛书]
  #v(0.25cm)
  #text(size: 10pt, fill: c-mute)[Studies in Art Historiography]
  #v(0.25cm)
  #text(size: 9.4pt, fill: luma(50))[丛书主编：理查德·伍德菲尔德（Richard Woodfield），伯明翰大学]
  #v(0.6em)
  #line(length: 100%, stroke: 0.8pt + c-line)
  #v(0.5em)
  #text(size: 9.3pt)[
    本丛书旨在支持并推动对艺术史写作的历史与实践的研究，尤其关注其制度与概念基础，涵盖从过去到当下的所有领域与时期。除了讨论历史上的重要革新者，丛书也鼓励重新思考未来可能书写这一学科的方式。它不受英语世界中“art history”一词所设学科边界的限制，鼓励并容纳对最广义视觉艺术的全面探究，以及考古学、人类学、民族志和其他专门学科与方法中的相关议题。
  ]
  #v(1.1cm)
  #text(size: 9.4pt, weight: "bold", fill: c-main-d)[已出书目]
  #v(0.35em)
  #set text(size: 8.9pt)
  #grid(
    columns: (1fr,),
    row-gutter: 0.62em,
    [*概念主义时代的雕塑物质性：意大利的国际实验*　Marin R. Sullivan 著],
    [*艺术史中的比较主义*　Jaś Elsner 编],
    [*建构维也纳现代身体：艺术、歇斯底里与木偶*　Nathan J. Timpano 著],
    [*梅塞施密特的人物头像：令人发狂的雕塑与艺术史的书写*　Michael Yonan 著],
    [*艺术史中的时间：时间性、年代学与时代错位*　Dan Karlholm、Keith Moxey 编],
    [*俄罗斯与东欧艺术的新叙事：在传统与革命之间*　Galina Mardilovich、Maria Taroutina 编],
    [*1945 年后欧洲的艺术史书写*　Noemi de Haro-García、Patricia Mayayo、Jesús Carrillo 编],
    [*米拉德·迈斯、美国艺术史与文物保护：从鉴赏学到图像学与文化史*　Jennifer Cooke 著],
    [*全球战后艺术的新历史：多重现代主义*　Flavia Frigeri、Kristian Handberg 编],
    [#text(fill: c-accent)[*艺术、历史与1990年以来的时代错位干预*]　Eva Kernbauer 著],
  )
  #v(0.8cm)
  #text(size: 8.4pt, fill: c-mute)[更多丛书信息见：https://www.routledge.com/Studies-in-Art-Historiography/book-series/ASHSER2250]
]

// 封面、扉页、版权页、目录等前置部分
#let frontmatter() = {
  cover-page()
  title-page()
  copyright-page()
  series-page()
}
