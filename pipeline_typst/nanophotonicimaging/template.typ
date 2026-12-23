#import "@preview/cetz:0.5.3"

// ============================================================
//  《纳米尺度光子成像》中文译本版式
//  Nanoscale Photonic Imaging
//  Tim Salditt, Alexander Egner, D. Russell Luke 编
//  Springer, Topics in Applied Physics 134, 2020 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================

#let c-main = rgb("#17324d")
#let c-main-d = rgb("#0d2135")
#let c-accent = rgb("#0f7b8a")
#let c-accent2 = rgb("#c96a1e")
#let c-soft = rgb("#eef4f7")
#let c-soft2 = rgb("#f7fafc")
#let c-line = rgb("#c4d0da")
#let c-ink = luma(20)
#let ink-soft = luma(82)

// ---------- 版式包装器 ----------
#let book(body) = {
  set document(
    title: "纳米尺度光子成像",
    author: ("Tim Salditt", "Alexander Egner", "D. Russell Luke", "坟头草"),
    keywords: ("纳米光子学", "STED", "X 射线成像", "相位恢复", "逆问题", "层析成像"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.15cm, right: 2.47cm, top: 2.15cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.4pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[纳米尺度光子成像　·　Nanoscale Photonic Imaging　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.86em, spacing: 0.78em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)

  show heading.where(level: 1): it => block(above: 0.55cm, below: 0.9em, width: 100%, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #line(length: 100%, stroke: 1.2pt + c-main)
    #v(0.42em)
    #text(size: 17.5pt, fill: c-main-d, it.body)
    #v(0.35em)
    #line(length: 20%, stroke: 1.6pt + c-accent2)
  ]
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.48em, width: 100%, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.56em)
    #text(size: 12.6pt, fill: c-main, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.38em, width: 100%, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.54em)
    #text(size: 11.3pt, fill: c-main-d, it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.3em, width: 100%, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.54em)
    #text(size: 10.5pt, fill: luma(45), it.body)
  ]

  show outline.entry.where(level: 1): it => {
    v(0.55em, weak: true)
    text(size: 10.6pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => pad(left: 1.2em, text(size: 9.5pt, it))
  show outline.entry.where(level: 3): it => pad(left: 2.4em, text(size: 8.8pt, fill: luma(55), it))

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.5pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em, spacing: 0.3em)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  show math.equation.where(block: true): set par(first-line-indent: 0pt, justify: false)
  body
}

// ---------- 章首 ----------
#let chapter(num, title, body) = {
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第 #num 章　#title]
  body
}

#let chap-author(body) = block(width: 100%, above: 0.15em, below: 1.2em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.64em)
  #text(size: 10.6pt, fill: luma(45), body)
]

#let chap-affil(body) = block(width: 100%, above: -0.6em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.62em)
  #set text(size: 8.7pt, fill: luma(95))
  #body
]

#let epigraph(body, attr: none) = block(width: 86%, above: 0.7em, below: 1.0em, inset: (left: 1.2em, right: 0.2em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.5pt, style: "italic", fill: luma(55))
  #body
  #if attr != none {
    parbreak()
    text(style: "normal", size: 8.8pt)[— #attr]
  }
]

// ---------- 行间公式 ----------
#let eqn(num, body) = block(width: 100%, breakable: false, above: 0.75em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(size: 8.7pt)
  #grid(
    columns: (1fr, 2.8em),
    column-gutter: 6pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9pt, fill: ink-soft)[(#num)]),
  )
]

// ---------- 图 ----------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

#let fig(num, cap, src: none, width: 88%, body: none, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #if body != none {
    align(center, body)
  } else if src != none {
    align(center, box(width: width, image(src, width: 100%)))
  }
  #v(0.32em)
  #figcap(num, cap)
]

#let figfile(num, cap, width: 88%) = {
  let parts = num.split(".")
  fig(num, cap, src: "figures/ch" + parts.at(0) + "/fig" + num + ".png", width: width)
}

// ---------- 表 ----------
#let tabcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
  ]
]
#let tableblock(num, cap, body, breakable: false, above: 0.85em, width: 96%) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #tabcap(num, cap)
  #v(0.28em)
  #align(center, box(width: width, body))
]
#let th(body, size: 8.5pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.5pt) = text(size: size, body)
#let tnote(body) = block(width: 94%, above: 0.15em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.2pt, fill: luma(70), body)
]

// ---------- 参考文献 ----------
#let refhead() = heading(level: 2, numbering: none, outlined: true, bookmarked: true)[参考文献]
#let refs-list(..items) = block(width: 100%, above: 0.35em, below: 0.9em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.55em, justify: false, leading: 0.72em, spacing: 0.42em)
  #set text(size: 9.0pt)
  #for (i, it) in items.pos().enumerate() {
    if i > 0 { parbreak() }
    it
  }
]

// ---------- 列表 ----------
#let glist(..items, marker: "•") = block(width: 100%, above: 0.35em, below: 0.55em, grid(
  columns: (1.1em, 1fr), column-gutter: 0.4em, row-gutter: 0.28em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glist-enum(..items) = block(width: 100%, above: 0.35em, below: 0.55em, grid(
  columns: (1.6em, 1fr), column-gutter: 0.4em, row-gutter: 0.28em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + 1).], it)).flatten()
))

// ---------- 封面 / 扉页 / 版权 ----------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#0d2135"), stroke: none))
  #place(top + left, rect(width: 100%, height: 12.5cm, fill: gradient.linear(rgb("#123a52"), rgb("#0d2135"), angle: 160deg), stroke: none))
  // 纳米尺度光波装饰
  #place(top + left, dx: 1.2cm, dy: 13.1cm, box(width: 18.5cm, height: 7.5cm)[
    #set par(first-line-indent: 0pt)
    #cetz.canvas(length: 1cm, {
      import cetz.draw: *
      for j in range(9) {
        let y0 = 0.5 + j * 0.55
        let amp = 0.16 + j * 0.025
        let col = color.mix((rgb("#39b7c7"), 100% - (j / 8) * 100%), (rgb("#c96a1e"), (j / 8) * 100%))
        line((0.2, y0), (17.5, y0), stroke: 0.4pt + rgb("#2d566d"))
        for k in range(18) {
          let xa = 0.3 + k * 0.98
          let ya = y0 + amp * calc.sin(k * 0.75 + j * 0.45)
          if k == 0 {
            line((xa, ya), (xa + 0.95, y0 + amp * calc.sin((k + 1) * 0.75 + j * 0.45)), stroke: 0.9pt + col)
          } else {
            line((xa - 0.03, y0 + amp * calc.sin((k - 1) * 0.75 + j * 0.45)), (xa + 0.95, y0 + amp * calc.sin((k + 1) * 0.75 + j * 0.45)), stroke: 0.9pt + col)
          }
        }
      }
    })
  ])
  #place(top + left, dx: 2.65cm, dy: 1.75cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 9.6pt, fill: rgb("#b8d3e2"), font: ("Times New Roman",))[Topics in Applied Physics　·　Volume 134]
    #v(3.1em)
    #text(size: 41pt, weight: "bold", fill: rgb("#f5f8fa"), font: ("Noto Sans SC",))[
      纳米尺度\
      光子成像
    ]
    #v(0.55em)
    #line(length: 32%, stroke: 1.8pt + rgb("#d58a3a"))
    #v(0.85em)
    #text(size: 15.5pt, fill: rgb("#d9e6ee"), font: ("Times New Roman",))[
      Nanoscale Photonic Imaging
    ]
    #v(0.55em)
    #text(size: 11.2pt, fill: rgb("#b8d3e2"), font: ("Times New Roman",))[
      Tim Salditt　·　Alexander Egner　·　D. Russell Luke　编
    ]
  ])
  #place(bottom + left, dx: 2.65cm, dy: -2.15cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 12pt, fill: rgb("#e9f0f4"))[坟头草　译]
    #v(0.45em)
    #text(size: 8.8pt, fill: rgb("#9db8c8"))[Springer　·　Topics in Applied Physics 134　·　2020（2021 修正版）]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(3.0cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(100))[Topics in Applied Physics　Volume 134]
    #v(2.0em)
    #text(size: 30pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC",))[纳米尺度光子成像]
    #v(1.0em)
    #text(size: 14pt, fill: luma(75), font: ("Times New Roman",))[Nanoscale Photonic Imaging]
    #v(2.0em)
    #line(length: 36%, stroke: 0.7pt + c-line)
    #v(2.0em)
    #text(size: 12pt)[Tim Salditt　·　Alexander Egner　·　D. Russell Luke　编]
    #v(0.5em)
    #text(size: 10.5pt, fill: luma(85))[格廷根大学]
    #v(2.2em)
    #text(size: 11.5pt)[坟头草　译]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.7pt, fill: luma(55))
  #v(1.2cm)
  #text(weight: "bold", size: 10pt, fill: c-main-d)[图书信息]
  #v(0.35em)
  原书名：*Nanoscale Photonic Imaging*\
  编者：Tim Salditt、Alexander Egner、D. Russell Luke\
  丛书：Topics in Applied Physics，第 134 卷\
  出版：Springer Nature Switzerland AG，2020 年（2021 年修正出版）\
  ISBN：978-3-030-34412-2（印刷版）；978-3-030-34413-9（电子版）\
  DOI：10.1007/978-3-030-34413-9\
  许可：Creative Commons Attribution 4.0 International License（CC BY 4.0）\
  中文译本：坟头草 译，2026 年
  #v(0.8em)
  #text(weight: "bold", size: 10pt, fill: c-main-d)[版权与许可]
  #v(0.35em)
  原著 © The Editor(s)（如适用）及 The Author(s) 2020，2021 年修正出版。本书为开放获取出版物，依据 Creative Commons Attribution 4.0 International License（http://creativecommons.org/licenses/by/4.0/）许可，允许以任何媒介或格式复制、分发、改编、传播与再制作，前提是适当署名原作者与来源、提供许可协议链接，并注明是否作出修改。\
  书中图片及其他第三方材料均包含在本书的 CC BY 4.0 许可之内，除非另有署名说明；若拟用途不被法定条例许可或超出许可范围，需直接向版权持有人取得许可。\
  出版者、作者与编者对本书所含信息的准确性不承担明示或默示保证。出版者在地图上的管辖权主张及机构归属方面保持中立。
  #v(0.8em)
  #text(weight: "bold", size: 10pt, fill: c-main-d)[中译本说明]
  #v(0.35em)
  本书据 Springer 开放获取电子版全文译出，保留原书章节、公式、图、表与参考文献编号；为便于中文阅读，正文中的交叉引用按语义译出，外文人名、机构名与专业术语首次出现时酌情保留原文。原书插图经紧边界裁切并作中文标注，公式以 Typst 重排。
]

#let part-page(num, title, en) = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(5.5cm)
  #align(center)[
    #text(size: 12pt, fill: c-accent2, font: ("Times New Roman",))[PART #num]
    #v(1.0em)
    #text(size: 26pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC",))[#title]
    #v(1.1em)
    #line(length: 28%, stroke: 0.8pt + c-line)
    #v(1.1em)
    #text(size: 11.5pt, fill: luma(95), font: ("Times New Roman",), style: "italic")[#en]
  ]
]

#let toc-page() = page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt)
  #v(0.4cm)
  #text(size: 20pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC",))[目　录]
  #v(0.25em)
  #line(length: 100%, stroke: 0.8pt + c-line)
  #v(0.6em)
  #outline(title: none, depth: 3, indent: auto)
]
