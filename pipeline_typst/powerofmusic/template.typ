// ============================================================
// 《音乐的力量：证据探索》中文译本版式模板
// The Power of Music: An Exploration of the Evidence
// Susan Hallam & Evangelos Himonides · Open Book Publishers 2022
// 中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-navy = rgb("#1b2a49")
#let c-navy-d = rgb("#111c33")
#let c-gold = rgb("#b8892d")
#let c-gold-l = rgb("#f3ead6")
#let c-wine = rgb("#8a3a3a")
#let c-soft = rgb("#f4f1ea")
#let c-soft2 = rgb("#faf8f3")
#let c-line = rgb("#c9bfae")
#let c-ink = rgb("#1d1d1b")
#let c-muted = rgb("#5d5a54")

#let book-title = "音乐的力量"
#let book-subtitle = "证据探索"
#let book-en = "The Power of Music: An Exploration of the Evidence"
#let book-author = "Susan Hallam & Evangelos Himonides"
#let book-translator = "坟头草"

// ---------------- 统一版式入口：main.typ 以 #show: book 启用 ----------------
#let book-header = context {
  let p = counter(page).get().first()
  set text(size: 7.6pt, fill: luma(140), font: ("Times New Roman", "Noto Sans SC"))
  align(center)[音乐的力量：证据探索　·　坟头草 译]
}

#let book(body) = {
  set page(
    paper: "a4",
    margin: (left: 2.25cm, right: 2.25cm, top: 2.25cm, bottom: 2.15cm),
    numbering: "1",
    number-align: center,
    header: book-header,
    footer: none,
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set heading(outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 前言 / 作者简介 / 反思 / 参考文献 / 索引
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.15cm, below: 1.1em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #line(length: 100%, stroke: 1.9pt + c-navy)
      #v(0.55em)
      #text(size: 21pt, fill: c-navy-d, it.body)
      #v(0.45em)
      #line(length: 28%, stroke: 1.2pt + c-gold)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.48em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13.6pt, fill: c-navy-d, it.body)
    #v(0.16em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.34em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 11.7pt, fill: c-navy, it.body)
  ]

  show link: set text(fill: c-navy)
  show strong: set text(fill: c-navy-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  body
}

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
    #text(size: 9.2pt)[#text(weight: "bold", fill: c-navy-d)[图 #num]　#cap]
  ]
]

#let figcetz(num, cap, body, width: 88%, rotated: false, above: 0.9em) = block(
  width: 100%, breakable: false, above: above, below: 0.9em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #if rotated [
    #align(center, rotate(-90deg, reflow: true, box(width: 22.4cm, body)))
  ] else [
    #align(center, box(width: width, body))
  ]
  #v(0.3em)
  #figcap(num, cap)
]

// ---------------- 列表 ----------------
#let glist(items, marker: "•") = block(width: 100%, above: 0.55em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #grid(
    columns: (1.15em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    align: (left + top, left + top),
    ..items.map(it => (text(fill: c-gold)[#marker], it)).flatten()
  )
]

// ---------------- 引文 / 专栏 ----------------
#let quote-block(body) = block(width: 100%, above: 0.6em, below: 0.65em, inset: (left: 1.6em, right: 0.8em))[
  #set par(first-line-indent: (amount: 2em, all: true), justify: true, leading: 0.78em, spacing: 0.5em)
  #set text(size: 9.5pt, fill: luma(45))
  #body
]

#let boxpanel(num, title, body) = block(
  width: 100%, breakable: false, above: 0.85em, below: 0.9em,
  fill: c-soft2, stroke: 0.7pt + c-line, radius: 3pt,
  inset: (x: 13pt, y: 11pt)
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.42em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.2pt)[#text(weight: "bold", fill: c-navy-d)[专栏 #num]　#title]
    ]
  ]
  #v(0.2em)
  #line(length: 100%, stroke: 0.4pt + c-line)
  #v(0.35em)
  #set text(size: 9.5pt, fill: luma(42))
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.9em)
  #body
]

// ---------------- 参考文献 ----------------
#let refentry(body) = block(width: 100%, above: 0.32em, below: 0.32em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em, spacing: 0.3em)
  #set text(size: 9.0pt)
  #body
]
#let refletter(l) = block(width: 100%, above: 1.05em, below: 0.35em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #text(size: 12pt, weight: "bold", fill: c-navy-d, font: ("Noto Sans SC", "Times New Roman"))[#l]
  #v(-0.15em)
  #line(length: 100%, stroke: 0.5pt + c-line)
]

// ---------------- 封面 / 扉页 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f6f2e8"), stroke: none))
  // 上部深蓝区
  #place(top + left, rect(width: 100%, height: 14.6cm, fill: c-navy, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.34cm, fill: c-gold, stroke: none))
  // 金色五线谱装饰
  #place(top + left, dx: 0.9cm, dy: 1.75cm, canvas({
    import draw: *
    let st = rgb("#d9b45e")
    for i in range(5) {
      let y = 0.2 + i * 0.28
      line((0.0, y), (4.6, y + 0.22), (9.2, y - 0.12), (13.4, y + 0.16), (17.6, y - 0.08),
           stroke: (paint: st, thickness: 0.55pt),)
    }
    // 音符
    let notes = ((2.2, 0.15), (4.1, 0.5), (7.0, 0.3), (9.4, 0.72), (12.3, 0.02), (14.8, 0.56), (16.5, 0.38))
    for (x, y) in notes {
      circle((x, y), radius: (0.16, 0.11), fill: st, stroke: none)
      line((x + 0.13, y), (x + 0.13, y + 0.95), stroke: (paint: st, thickness: 0.7pt))
    }
  }))
  #place(top + left, dx: 1.9cm, dy: 4.35cm, box(width: 16.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.44em)
    #text(size: 8.6pt, fill: rgb("#d9c58f"), tracking: 0.14em, font: "Times New Roman")[
      MUSIC · EVIDENCE · WELLBEING
    ]
    #v(1.1em)
    #text(size: 42pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[音乐的力量]
    #v(0.55em)
    #text(size: 20pt, fill: rgb("#e6d7ae"), font: ("Noto Serif SC", "Times New Roman"), tracking: 0.08em)[证据探索]
    #v(1.05em)
    #line(length: 30%, stroke: 1.3pt + rgb("#d9b45e"))
    #v(0.95em)
    #text(size: 10.6pt, fill: rgb("#c8d2e2"), font: "Times New Roman", style: "italic")[
      The Power of Music: An Exploration of the Evidence
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 14.95cm, box(width: 16.4cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 13pt, weight: "bold", fill: c-navy-d, font: ("Times New Roman", "Noto Serif SC"))[
      Susan Hallam　&　Evangelos Himonides　著
    ]
    #v(0.85em)
    #text(size: 13.5pt, weight: "bold", fill: c-wine)[坟头草　译]
  ])
  #place(top + left, dx: 1.9cm, dy: 24.1cm, box(width: 16.4cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #line(length: 100%, stroke: 0.5pt + c-line)
    #v(0.55em)
    #text(size: 8.3pt, fill: luma(90))[
      Open Book Publishers · Cambridge, UK · 2022\
      原著以 CC BY-NC-ND 4.0 许可开放获取　DOI: 10.11647/OBP.0292
    ]
  ])
]

#let imprint-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.3cm)
  #align(center)[
    #text(size: 25pt, weight: "bold", fill: c-navy-d, font: ("Noto Serif SC", "Times New Roman"))[音乐的力量]
    #v(0.35em)
    #text(size: 14pt, fill: c-ink, font: ("Noto Serif SC", "Times New Roman"))[证据探索]
    #v(0.55em)
    #text(size: 10.4pt, font: "Times New Roman", style: "italic", fill: c-muted)[
      The Power of Music: An Exploration of the Evidence
    ]
  ]
  #v(1.2em)
  #align(center)[
    #text(size: 11pt)[Susan Hallam　与　Evangelos Himonides　著]
    #v(0.35em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(1.15cm)
  #block(width: 86%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
    #set text(size: 9.4pt, fill: luma(45))
    本书是 Susan Hallam 与 Evangelos Himonides 对音乐力量之证据的全面梳理。全书十七章按主题展开，涵盖音乐与神经科学、听觉感知、语言与读写、空间推理与数学、记忆、执行功能、智力发展、创造力、学业成就、学习时的背景音乐、重新投入与动机、个人与社会及身体发展、心理幸福感、身心健康、包容与社会凝聚力，以及日常生活中的音乐。作者不仅综述了从大规模人口研究到个案研究、实验与干预评估的广泛证据，也坦诚讨论了研究方法上的难题与结论解释的边界；每章末尾均设“概览”小结，书末附有全书的反思、逾两千五百条参考文献与索引。
  ]
  #v(0.9cm)
  #block(width: 86%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #set text(size: 8.6pt, fill: luma(75))
      原著信息：Susan Hallam and Evangelos Himonides, *The Power of Music: An Exploration of the Evidence*. Cambridge, UK: Open Book Publishers, 2022. ISBN 978-1-80064-416-8（精装）/ 978-1-80064-417-5（平装）/ 978-1-80064-418-2（PDF）. DOI: 10.11647/OBP.0292.\
      开放获取许可：Creative Commons Attribution-NonCommercial-NoDerivs 4.0 International（CC BY-NC-ND 4.0）。\
      中文翻译：坟头草。译文仅供学习与研究使用；原文著作权归原作者与出版者所有。
  ]
]

#let toc-page() = page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(size: 20pt, weight: "bold", fill: c-navy-d, font: ("Noto Sans SC", "Times New Roman"))[目　录]
  ]
  #v(0.8em)
  #show outline.entry: set text(size: 9.7pt)
  #show outline.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.34em)
  #outline(title: none, depth: 2, indent: auto)
]
