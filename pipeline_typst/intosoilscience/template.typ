// ============================================================
//  《土壤科学导论（第二版）》中文译本
#import "@preview/chemformula:0.1.3": ch as chem
//  Introduction to Soil Science, Second Edition
//  Amber Anderson & Rivka Fidel, Iowa State University Digital Press, 2025
//  CC BY 4.0, DOI: 10.31274/isudp.2025.201
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#7a4a1f")
#let accent2 = rgb("#4f6b2f")
#let accent3 = rgb("#b5651d")
#let ink-soft = luma(95)
#let rule-gray = luma(185)
#let box-bg = rgb("#f4ede2")
#let water-bg = rgb("#e6f0f6")

#let book-title = "土壤科学导论（第二版）"
#let book-title-short = "土壤科学导论（第二版）"

// 封面插图：土壤剖面与作物（CeTZ 原创）
#let cover-art() = canvas({
  import draw: *
  // 天空
  rect((-3.6, 0.9), (3.6, 2.5), fill: rgb("#f8efdf"), stroke: none)
  // 太阳
  circle((2.75, 2.05), radius: 0.38, fill: rgb("#e8a33d"), stroke: none)
  // 地表与土层
  rect((-3.6, 0.55), (3.6, 0.9), fill: rgb("#6f8f47"), stroke: none)
  rect((-3.6, 0.15), (3.6, 0.55), fill: rgb("#3f2c1c"), stroke: none)
  rect((-3.6, -0.28), (3.6, 0.15), fill: rgb("#5a3d25"), stroke: none)
  rect((-3.6, -0.78), (3.6, -0.28), fill: rgb("#7d5b38"), stroke: none)
  rect((-3.6, -1.42), (3.6, -0.78), fill: rgb("#a98b64"), stroke: none)
  rect((-3.6, -2.15), (3.6, -1.42), fill: rgb("#9a9385"), stroke: none)
  for (k, y) in ((0, 0.55), (1, 0.15), (2, -0.28), (3, -0.78), (4, -1.42)) {
    let pts = range(0, 61).map(i => {
      let x = -3.6 + i * 0.12
      (x, y + 0.045 * calc.sin(i * 0.38 + k * 1.1) + 0.02 * calc.sin(i * 1.27))
    })
    line(..pts, stroke: (paint: rgb("#332315").transparentize(55%), thickness: 0.55pt))
  }
  // 作物
  for x0 in (-2.35, -1.55, -0.75, 0.55, 1.45, 2.45) {
    line((x0, 0.88), (x0, 1.42), stroke: (paint: rgb("#4c7a31"), thickness: 1.6pt))
    line((x0, 1.25), (x0 - 0.26, 1.55), stroke: (paint: rgb("#5c8a3b"), thickness: 1.2pt))
    line((x0, 1.32), (x0 + 0.27, 1.66), stroke: (paint: rgb("#5c8a3b"), thickness: 1.2pt))
    line((x0, 1.44), (x0 - 0.12, 1.78), stroke: (paint: rgb("#4c7a31"), thickness: 1pt))
  }
  // 根系
  for (x0, d) in ((-1.55, 1.7), (0.55, 2.3), (2.45, 1.5)) {
    line((x0, 0.86), (x0 - 0.10, 0.86 - d * 0.35), (x0 - 0.26, 0.86 - d * 0.62), (x0 - 0.10, 0.86 - d), stroke: (paint: rgb("#d9c39e"), thickness: 1pt))
    line((x0 - 0.14, 0.86 - d * 0.4), (x0 + 0.22, 0.86 - d * 0.55), (x0 + 0.34, 0.86 - d * 0.75), stroke: (paint: rgb("#d9c39e"), thickness: 0.75pt))
    line((x0 - 0.23, 0.86 - d * 0.6), (x0 - 0.48, 0.86 - d * 0.68), stroke: (paint: rgb("#d9c39e"), thickness: 0.6pt))
    line((x0 - 0.12, 0.86 - d * 0.78), (x0 + 0.12, 0.86 - d * 0.92), stroke: (paint: rgb("#d9c39e"), thickness: 0.6pt))
  }
  // 剖面标签
  for (y, lab) in ((0.35, "O"), (-0.05, "A"), (-0.53, "B"), (-1.1, "C"), (-1.78, "R")) {
    circle((-3.15, y), radius: 0.19, fill: rgb("#ffffff").transparentize(15%), stroke: rgb("#3d2a18").transparentize(30%))
    content((-3.15, y), text(size: 7pt, fill: rgb("#33220f"), lab))
  }
  // 雨滴
  for i in range(0, 13) {
    line((-3.2 + i * 0.52, 2.4), (-3.3 + i * 0.52, 2.12), stroke: (paint: rgb("#6f9ab5").transparentize(40%), thickness: 0.6pt))
  }
}, length: 1.3cm)

#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 1.9cm, y: 1.8cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10pt, fill: accent2, tracking: 2.2pt)[农学与土壤科学开放教材译丛]
    ]
    #v(0.45em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 27pt, weight: "bold", fill: accent)[土壤科学导论]
    ]
    #v(0.15em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 16pt, weight: "bold", fill: accent3)[（第二版）]
    ]
    #v(0.55em)
    #align(center)[#line(length: 46%, stroke: 1.2pt + accent2)]
    #v(0.45em)
    #align(center)[
      #text(font: "Times New Roman", size: 12pt, fill: luma(65))[Introduction to Soil Science]
    ]
    #v(0.12em)
    #align(center)[
      #text(font: "Times New Roman", size: 10.5pt, fill: luma(75))[Second Edition]
    ]
    #v(0.5em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[安伯·安德森　瑞芙卡·菲德尔　著]
    ]
    #v(0.2em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[坟头草　译]
    ]
    #v(0.35cm)
    #align(center)[
      #box(width: 13.8cm, height: 8.8cm, radius: 3pt, clip: true)[
        #align(center + horizon)[#cover-art()]
      ]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(95))[Iowa State University Digital Press，2025　·　DOI: 10.31274/isudp.2025.201]
    ]
    #v(0.3em)
    #align(center)[
      #text(size: 8.5pt, fill: luma(120))[CC BY 4.0　·　据原书英文版译出　·　封面插图据原书封面构思重绘]
    ]
  ]
}

#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(1.7cm)
      #align(center)[
        #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 23pt, weight: "bold", fill: accent)[土壤科学导论（第二版）]
        #v(0.7em)
        #text(font: "Times New Roman", size: 11.5pt, fill: luma(75))[Introduction to Soil Science, Second Edition]
        #v(1.5em)
        #text(size: 11.5pt)[安伯·安德森　瑞芙卡·菲德尔　著]
        #v(0.4em)
        #text(size: 11.5pt)[坟头草　译]
      ]
      #v(0.9cm)
      #pad(left: 0.9cm, right: 0.9cm)[
        #set par(first-line-indent: 0pt, leading: 0.88em)
        #text(size: 9.3pt, fill: luma(65))[
          本书据 Amber Anderson 与 Rivka Fidel 所著 *Introduction to Soil Science, Second Edition*（Ames, Iowa: Iowa State University Digital Press, 2025；DOI: 10.31274/isudp.2025.201）译出。原书以 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议发布，插图与照片版权及授权信息见各图注。封面插画原作为 Audrey Jenkins。
        ]
        #v(0.5em)
        #text(size: 8.9pt, fill: luma(80))[
          © 2025 Amber Anderson；中文译本 © 2026 坟头草译。译文保留原著署名。全书包括导言、十一篇五十章、五个案例研究与采用反馈表，系统介绍土壤的功能、发育与分类、物理性质、地理与制图、水分、通气与氧化还原、化学与矿物学、管理、侵蚀、肥力、土壤生物与有机质。
        ]
      ]
      #v(1fr)
      #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

#let license-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt, leading: 0.85em)
    #align(center)[#text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 15pt, weight: "bold", fill: accent)[版权与许可]]
    #v(0.8em)
    #pad(left: 1.0cm, right: 1.0cm)[
      #text(size: 9.4pt)[
        原书名：*Introduction to Soil Science, Second Edition*  
        作者：Amber Anderson、Rivka Fidel  
        出版：Iowa State University Digital Press，Ames, Iowa，2025  
        DOI：#link("https://doi.org/10.31274/isudp.2025.201")[10.31274/isudp.2025.201]  
        许可：Creative Commons Attribution 4.0 International（CC BY 4.0），除非另有说明。  
        封面插画：Audrey Jenkins。  
        第二版说明：本版新增或扩展了土壤水分运移、土壤化学、盐渍化土壤及第 17—36 章关于土壤水分、通气、氧化还原反应与土壤化学的内容，并更新了核心章节。
      ]
      #v(0.7em)
      #text(size: 9pt)[
        您可自由复制、分享、改编、混编、转换及基于本教材创作，但须遵守 CC BY 4.0 许可条款并注明原作者与来源。第三方网站内容由相应网站负责，网址在出版时有效。中文译本在不改变原意的前提下完成术语统一与版式重排；引用文献、物种学名、化学式及单位保留原书形式。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 8.5pt, fill: luma(110))[坟头草译　·　2026 年 12 月]]
  ]
}

#let partpage(num, title) = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #v(6.5cm)
  #align(center)[
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 11pt, fill: accent3, tracking: 2pt)[#num]
    #v(0.5em)
    #line(length: 30%, stroke: 1pt + accent2)
    #v(0.8em)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 24pt, weight: "bold", fill: accent)[#title]
  ]
]

// 章标题块：自动进入目录与书签
#let chap(num, title, author, body) = {
  heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
  align(center)[
    #set par(first-line-indent: 0pt, leading: 0.75em)
    #text(size: 9.8pt, fill: luma(75))[#author]
  ]
  v(0.2em)
  body
}

#let obj(body) = block(above: 0.8em, below: 0.7em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10pt, weight: "bold", fill: accent2)[学习目标]
  #v(0.15em)
  #set list(marker: [•], indent: 0.35em, body-indent: 0.45em)
  #body
]

#let kw(body) = block(above: 0.3em, below: 0.85em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.74em)
  #text(size: 8.8pt, fill: luma(65))[#text(weight: "bold")[关键词：]#body]
]

#let kt(body) = block(
  above: 1.1em, below: 0.9em, width: 100%, inset: (x: 0.75em, y: 0.55em),
  fill: box-bg, stroke: (left: 2.2pt + accent2), radius: 2pt, breakable: false,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.80em, spacing: 0.4em)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10.2pt, weight: "bold", fill: accent)[本章要点]
  #v(0.2em)
  #set list(marker: [•], indent: 0.35em, body-indent: 0.45em)
  #body
]

#let review(items) = block(above: 0.9em, below: 0.7em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.35em)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10pt, weight: "bold", fill: accent)[复习思考题]
  #v(0.25em)
  #set enum(numbering: "1.")
  #for it in items { [#it #linebreak()] }
]

#let refs(entries) = block(above: 1.0em, below: 0.6em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.70em, spacing: 0.35em)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 9.6pt, weight: "bold", fill: luma(45))[注释与参考文献]
  #v(0.25em)
  #for (i, e) in entries.enumerate() {
    text(size: 8.4pt, fill: luma(50))[#(i+1). #e #linebreak()]
  }
]

// 图片与图注
#let fig(src, cap, width: 80%, maxh: 16.5cm) = figure(
  kind: image, numbering: none, supplement: none, outlined: true,
  gap: 0.28em,
  align(center, if type(src) == str { image(src, width: width, height: maxh, fit: "contain") } else { src }),
  caption: [#cap],
)

#let figrow(imgs, cap, h: 4.7cm) = figure(
  kind: image, numbering: none, supplement: none, outlined: true,
  gap: 0.28em,
  align(center, grid(
    columns: imgs.len(),
    column-gutter: 0.45em,
    ..imgs.map(s => align(center + horizon, image(s, height: h, fit: "contain"))),
  )),
  caption: [#cap],
)

// 表格（表题在上）
#let tbl(cap, body, extra: none, notes: (), breakable: false, size: 8.4pt) = block(
  above: 1.0em, below: 0.95em, breakable: breakable, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.70em, spacing: 0.3em)
  #align(center, block(width: 94%)[
    #text(size: 9.1pt)[#text(weight: "bold")[#cap]]
    #if extra != none [#v(0.12em) #linebreak() #text(size: 8.1pt, fill: luma(55))[#extra]]
  ])
  #v(0.3em)
  #align(center, text(size: size, body))
  #if notes != () and notes != none {
    v(0.25em)
    block(width: 94%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.66em, spacing: 0.22em)
      #if type(notes) == array {
        for n in notes { text(size: 7.8pt, fill: luma(55), n); linebreak() }
      } else {
        text(size: 7.8pt, fill: luma(55), notes)
      }
    ]
  }
]

#let tbl-note(body) = block(above: 0.3em, below: 0.8em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.25em)
  #set text(size: 7.9pt, fill: luma(55))
  #body
]

#let small-note(body) = block(above: 0.55em, below: 0.5em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.35em)
  #set text(size: 8.9pt, fill: luma(55))
  #body
]

#let quote-block(body) = block(above: 0.7em, below: 0.7em, width: 88%, inset: (left: 1.1em, right: 0.4em), stroke: (left: 2pt + accent3))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.80em)
  #set text(size: 9.6pt, fill: luma(40))
  #body
]

#let bullet-list(items) = {
  for it in items {
    block(above: 0.16em, below: 0.16em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
      #grid(columns: (1.1em, 1fr), column-gutter: 0.25em, [#h(0.12em)•], [#it])
    ]
  }
}

#let book(body) = {
  set document(title: book-title, author: "Amber Anderson; Rivka Fidel")
  set page(
    paper: "a4",
    margin: (inside: 2.05cm, outside: 1.95cm, top: 2.1cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.4pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.15em, below: 1.05em, width: 100%)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 18.5pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12.8pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: accent2, it)
  ]
  show figure: set block(above: 0.85em, below: 0.9em, breakable: false)
  show figure.caption: set text(size: 8.9pt, fill: luma(45))
  show figure.caption: set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  show figure.caption: it => align(center, block(width: 90%, it))
  show math.equation.where(block: true): set par(first-line-indent: 0pt)
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show table: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.30em)
  show table.cell: set text(size: 8.2pt)
  show table: set text(size: 8.2pt)
  show table: set align(center + horizon)
  set table(stroke: 0.5pt + luma(160))
  set table(inset: (x: 4pt, y: 2.6pt))
  set list(marker: [•], indent: 0.4em, body-indent: 0.5em)
  set enum(indent: 0.4em, body-indent: 0.5em)
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.2pt, fill: luma(55))
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em, spacing: 0.22em)
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      set par(first-line-indent: 0pt)
      set text(size: 8pt, fill: luma(105))
      grid(columns: (1fr, auto), align(left)[土壤科学导论（第二版）], align(right)[坟头草译])
    }
  })
  body
}
