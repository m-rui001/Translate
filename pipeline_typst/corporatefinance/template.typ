// ============================================================
//  《面向长期价值的企业金融》中文译本模板
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-main = rgb("#123b52")
#let c-main-d = rgb("#0a2738")
#let c-accent = rgb("#1f8a7a")
#let c-gold = rgb("#c89b3c")
#let c-soft = rgb("#eef4f6")
#let c-soft2 = rgb("#f7fafb")
#let c-line = rgb("#b7cad3")
#let c-ink = luma(22)

#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.05cm, top: 2.15cm, bottom: 1.95cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.4pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[面向长期价值的企业金融　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.3pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.86em, spacing: 0.78em,
          first-line-indent: (amount: 2em, all: true))
  set heading(outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.55cm, below: 1.1em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #line(length: 100%, stroke: 2pt + c-main)
      #v(0.5em)
      #text(size: 20.5pt, fill: c-main-d, it.body)
      #v(0.4em)
      #line(length: 28%, stroke: 1.1pt + c-accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.48em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 13.8pt, fill: c-main-d, it.body)
    #v(0.18em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.4pt, fill: c-main, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.3pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em)
  body
}

// ---------------- 封面 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f4f7f8"), stroke: none))
  #place(top + left, rect(width: 100%, height: 15.5cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.42cm, fill: c-gold, stroke: none))
  // 价值流动示意图：三条价值流汇入综合价值
  #place(top + left, dx: 10.8cm, dy: 1.5cm, canvas({
    import draw: *
    let cols = (rgb("#6fb7a8"), rgb("#d89b6a"), rgb("#9fc3d8"))
    for i in range(3) {
      let x0 = i * 1.5
      line((x0, 0), (x0 + 0.8, 1.6), (3.25, 2.4), stroke: (paint: cols.at(i), thickness: 1.2pt))
      circle((x0, 0), radius: 0.11, fill: cols.at(i), stroke: none)
    }
    circle((3.55, 2.4), radius: 0.34, fill: rgb("#c89b3c"), stroke: white + 1.2pt)
    circle((3.55, 2.4), radius: 0.12, fill: c-main-d, stroke: none)
  }))
  #place(top + left, dx: 1.9cm, dy: 1.65cm, box(width: 14cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #text(size: 8.4pt, fill: rgb("#cfe0e6"), font: "Times New Roman")[
      SPRINGER TEXTS IN BUSINESS AND ECONOMICS
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 4.0cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.46em)
    #text(size: 37pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[面向长期价值的]
    #v(0.18em)
    #text(size: 37pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[企业金融]
    #v(0.62em)
    #text(size: 16.5pt, fill: rgb("#d7e8ed"), font: ("Noto Serif SC", "Times New Roman"))[Corporate Finance for Long-Term Value]
    #v(0.85em)
    #line(length: 26%, stroke: 1.3pt + c-gold)
  ])
  #place(top + left, dx: 1.9cm, dy: 15.9cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13pt, weight: "bold", fill: c-main-d)[Dirk Schoenmaker　Willem Schramade　著]
    #v(0.3em)
    #text(size: 11pt, fill: luma(70))[鹿特丹管理学院（RSM）· 鹿特丹伊拉斯谟大学]
    #v(0.95em)
    #text(size: 13.5pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.65cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.52em)
    #text(size: 8.2pt, fill: luma(85))[
      原著由 Springer（Cham）于 2023 年出版，开放获取，CC BY 4.0 许可\
      原作 ISBN 978-3-031-35009-2 · DOI 10.1007/978-3-031-35009-2 · 本译本供学习研究使用
    ]
  ])
]

#let imprint-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.2cm)
  #align(center)[
    #text(size: 25pt, weight: "bold", fill: c-main-d)[面向长期价值的企业金融]
    #v(0.45em)
    #text(size: 13pt, fill: luma(60))[Corporate Finance for Long-Term Value]
    #v(0.35em)
    #line(length: 30%, stroke: 0.8pt + c-accent)
    #v(1.5em)
    #text(size: 11.5pt)[Dirk Schoenmaker　Willem Schramade　著]
    #v(0.3em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(2.6cm)
  #block(width: 84%, align(center)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #text(size: 8.8pt, fill: luma(60))[
      原文：*Corporate Finance for Long-Term Value* by Dirk Schoenmaker and Willem Schramade.\
      © 2023 The Author(s), under exclusive licence to Springer Nature Switzerland AG.\
      Open Access. This work is licensed under the terms of the Creative Commons Attribution 4.0 International License (http://creativecommons.org/licenses/by/4.0/).\
      Published by Springer, Cham. ISBN 978-3-031-35009-2. DOI: 10.1007/978-3-031-35009-2.\
      Translated into Simplified Chinese by 坟头草 (坟头草译), 2026. 译文遵循 CC BY 4.0 许可，署名原作者与译者。
    ]
  ])
]

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]
#let figimg(num, cap, src, width: 86%, above: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.28em)
  #figcap(num, cap)
]
#let figcetz(num, cap, body, width: 86%, above: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.26em)
  #figcap(num, cap)
]
#let figplain(body, width: 82%) = block(
  width: 100%, breakable: false, above: 0.85em, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
]

// ---------------- 表格样式 ----------------
#let tab(num, cap, body, note: none, size: 8.4pt, breakable: false) = block(
  width: 100%, breakable: breakable, above: 0.85em, below: 0.9em
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #if num != "" or cap != "" [
    #align(center)[
      #block(width: 90%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
        #text(size: 9.1pt)[#if num != "" [#text(weight: "bold", fill: c-main-d)[表 #num]　]#cap]
      ]
    ]
    #v(0.3em)
  ]
  #align(center)[
    #set text(size: size)
    #body
  ]
  #if note != none and note != "" [
    #v(0.22em)
    #block(width: 92%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
      #text(size: 7.9pt, fill: luma(70), note)
    ]
  ]
]

// 表内单元格小字号
#let tiny(size: 7.2pt, body) = text(size: size, body)

// ---------------- 公式块 ----------------
#let eq(n, body, above: 0.55em, below: 0.55em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.5em,
    align: (center + horizon, right + horizon),
    body,
    text(size: 9.4pt)[(#n)]
  )
]
#let eqn(body, above: 0.45em, below: 0.45em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------------- 列表 ----------------
#let glist(..items, marker: "•") = block(width: 100%, grid(
  columns: (1.1em, 1fr), column-gutter: 0.35em, row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glistx(items, start: 1) = block(width: 100%, grid(
  columns: (1.55em, 1fr), column-gutter: 0.38em, row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + start).], it)).flatten()
))

#let glistm(pairs) = block(width: 100%, grid(
  columns: (1.6em, 1fr), column-gutter: 0.38em, row-gutter: 0.32em,
  align: (left + top, left + top),
  ..pairs.chunks(2).map(((m, it)) => (text(fill: c-main-d)[#m], it)).flatten()
))

// ---------------- 参考文献 ----------------
#let reflist(items, size: 8.8pt) = block(width: 100%, above: 0.3em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #grid(
    columns: (0.85em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    row-gutter: 0.3em,
    ..items.map(it => (text(size: 7pt, fill: c-accent)[▸], text(size: size, it))).flatten()
  )
]

// ---------------- 提示 / 专栏框 ----------------
#let boxblock(title, body) = block(
  width: 100%, breakable: true, above: 0.8em, below: 0.85em,
  fill: c-soft2, stroke: (left: 2.4pt + c-accent, rest: 0.5pt + c-line),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt), radius: 2pt
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.62em)
  #set text(size: 9.6pt)
  #text(weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"), size: 10.2pt)[#title]
  #v(0.25em)
  #body
]

// ---------------- 前置部分标题 ----------------
#let fmhead(body) = align(center)[
  #v(0.3cm)
  #text(size: 19pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#body]
  #v(0.35em)
  #line(length: 24%, stroke: 1pt + c-accent)
  #v(0.8em)
]
#let fmh2(body) = block(above: 1.1em, below: 0.45em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 13.2pt, weight: "bold", fill: c-main, font: ("Noto Sans SC", "Times New Roman"))[#body]
]

// ---------------- 部分扉页 ----------------
#let part-page(kicker, title) = page(margin: (x: 2.2cm, top: 6.5cm, bottom: 2cm), numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #block(width: 100%)[
    #line(length: 100%, stroke: 1.5pt + c-main)
    #v(0.8em)
    #text(size: 11pt, fill: c-accent, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))[#kicker]
    #v(0.5em)
    #text(size: 26pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#title]
    #v(0.8em)
    #line(length: 28%, stroke: 1.1pt + c-gold)
  ]
]
