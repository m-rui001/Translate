// ============================================================
//  《细菌基因组：树与网络》中文译本 —— 版式与组件
//  Bacterial Genomes: Trees and Networks (Aswin Sai Narain Seshasayee, 2025)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#21574a")
#let accent2 = rgb("#3d8a6b")
#let accent3 = rgb("#6b4f8a")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let cover-green = rgb("#4c9a6a")
#let cover-purple = rgb("#6b4f8a")
#let cover-gold = rgb("#b07a2a")

// 封面装饰：树与网络（CeTZ 绘制）
#let cover-art() = canvas({
  import draw: *
  // 中心节点
  let c = (0, 0)
  let cols = (rgb("#3d8a6b"), rgb("#6b4f8a"), rgb("#b5653a"), rgb("#2f6f8f"), rgb("#7aa63a"))
  // 向外辐射的树枝
  let dirs = range(0, 60).map(k => {
    let ang = k * 6deg
    let r0 = 0.55 + 0.25 * calc.sin(k * 2.1)
    let r1 = 2.6 + 0.9 * calc.sin(k * 1.7 + 0.5)
    let p0 = (c.at(0) + r0 * calc.cos(ang), c.at(1) + r0 * calc.sin(ang))
    let p1 = (c.at(0) + r1 * calc.cos(ang), c.at(1) + r1 * calc.sin(ang))
    let col = cols.at(calc.rem(k, cols.len()))
    line(p0, p1, stroke: (paint: col.lighten(10%), thickness: 0.8pt))
  })
  // 分枝小枝
  for k in range(0, 30) {
    let ang = (k * 12 + 3) * 1deg
    let r0 = 1.2 + 0.3 * calc.sin(k * 1.3)
    let r1 = 2.2 + 0.5 * calc.cos(k * 1.1)
    let col = cols.at(calc.rem(k + 1, cols.len()))
    let p0 = (r0 * calc.cos(ang) + 0.05, r0 * calc.sin(ang) + 0.03)
    let p1 = (r1 * calc.cos(ang + 7deg), r1 * calc.sin(ang + 7deg))
    line(p0, p1, stroke: (paint: col.lighten(25%), thickness: 0.6pt))
  }
  // 横向转移弧线
  bezier((-1.9, 0.6), (-0.6, 1.9), (0.8, 1.8), (1.8, 0.8), stroke: (paint: luma(35), thickness: 0.8pt))
  bezier((-2.2, -0.4), (-0.5, -1.7), (1.0, -1.5), (2.2, -0.2), stroke: (paint: luma(35), thickness: 0.8pt))
  // 淡色调控网络背景
  let nodes = ((1.4, -1.8), (2.0, -1.5), (1.7, -1.0), (2.5, -0.9), (2.2, -1.9), (1.0, -1.3), (2.7, -1.4), (1.5, -2.2), (2.4, -2.2), (0.9, -2.0))
  for i in range(nodes.len()) {
    for j in range(i + 1, nodes.len()) {
      if calc.rem(i * 3 + j * 5, 7) < 3 {
        line(nodes.at(i), nodes.at(j), stroke: (paint: rgb("#d9a0a0").transparentize(35%), thickness: 0.45pt))
      }
    }
  }
  for nd in nodes {
    circle(nd, radius: 0.07, fill: rgb("#c47a8a").transparentize(20%), stroke: none)
  }
}, length: 1.9cm)

#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2.0cm, y: 2.0cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(1.2cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 11pt, fill: accent2, tracking: 2.5pt)[生命科学译丛]
    ]
    #v(0.6em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 34pt, weight: "bold", fill: accent)[细菌基因组]
    ]
    #v(0.15em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 25pt, weight: "bold", fill: accent3)[树与网络]
    ]
    #v(0.8em)
    #align(center)[
      #line(length: 38%, stroke: 1.1pt + accent2)
    ]
    #v(0.6em)
    #align(center)[
      #text(font: "Times New Roman", size: 14pt, fill: luma(65))[Bacterial Genomes: Trees and Networks]
    ]
    #v(0.6em)
    #align(center)[
      #text(size: 11.5pt, fill: luma(55))[阿斯温·赛·纳拉因·塞沙萨耶　著]
    ]
    #v(0.35em)
    #align(center)[
      #text(size: 10.5pt, fill: luma(75))[Aswin Sai Narain Seshasayee]
    ]
    #v(0.6em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[坟头草　译]
    ]
    #v(0.7cm)
    #align(center)[
      #box(width: 13cm, height: 9.8cm)[#align(center + horizon)[#cover-art()]]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(100))[Open Book Publishers，2025　·　DOI: 10.11647/OBP.0446]
    ]
    #v(0.25em)
    #align(center)[
      #text(size: 8.5pt, fill: luma(120))[CC BY-NC 4.0　·　据原书英文版译出]
    ]
  ]
}

#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.6cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 24pt, weight: "bold", fill: accent)[细菌基因组：树与网络]
      #v(0.8em)
      #text(font: "Times New Roman", size: 12pt, fill: luma(75))[Bacterial Genomes: Trees and Networks]
      #v(2.0em)
      #text(size: 11.5pt)[阿斯温·赛·纳拉因·塞沙萨耶　著]
      #v(0.35em)
      #text(size: 10pt, fill: luma(80))[Aswin Sai Narain Seshasayee]
      #v(0.5em)
      #text(size: 11.5pt)[坟头草　译]
    ]
    #v(1.4cm)
    #pad(left: 1.1cm, right: 1.1cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.3pt, fill: luma(70))[
        本书据 Aswin Sai Narain Seshasayee 的 *Bacterial Genomes: Trees and Networks*（Cambridge, UK: Open Book Publishers, 2025；#link("https://doi.org/10.11647/OBP.0446")[doi:10.11647/OBP.0446]）译出。原书以 Creative Commons Attribution-NonCommercial 4.0 International（CC BY-NC 4.0）许可协议发布，插图版权与授权信息见各图注。译文仅供学习交流，保留原著署名；专有名词、基因名与文献引用保留原文，插图沿用原书并对其中的关键示意图以 CeTZ 重绘。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

// 图（位图，中文图注；figure 元素进入插图目录）
#let fig-block(num, src, cap, width: 88%) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: true,
  gap: 0.30em,
  align(center, image(src, width: width)),
  caption: [#text(weight: "bold", fill: luma(30))[图 #num]　#cap],
)

// 图（CeTZ 重绘）
#let fig-cetz(num, body, cap, width: 12.2cm) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: true,
  gap: 0.32em,
  align(center, box(width: width, body)),
  caption: [#text(weight: "bold", fill: luma(30))[图 #num]　#cap],
)

// 表（中文表题与表注；进入表格目录）
#let table-block(num, cap, body) = figure(
  kind: table,
  numbering: none,
  supplement: none,
  outlined: true,
  gap: 0.45em,
  align(center, body),
  caption: [#text(weight: "bold", fill: luma(30))[表 #num]　#cap],
)

// 参考文献缩进块
#let refs-wrap(body) = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.75em, spacing: 0.60em, justify: true)
  #set text(size: 9.4pt)
  #body
]

// 脚注样式
#let footnote-style() = {
  show footnote.entry: set text(size: 8.1pt, fill: luma(55))
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
}

#let book(body) = {
  set document(title: "细菌基因组：树与网络", author: "Aswin Sai Narain Seshasayee")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Times New Roman", "Noto Serif SC", "SimSun"),
    size: 10.3pt,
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
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.25em, below: 1.35em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 20pt, fill: accent, it)
      #v(0.32em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.68em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.5pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.6pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.4em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.8pt, fill: accent2, it)
  ]
  show heading.where(level: 5): it => block(above: 0.8em, below: 0.35em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.3pt, style: "italic", it)
  ]

  // 图与表
  show figure: set block(above: 1.0em, below: 1.05em, breakable: false)
  show figure.where(kind: table): set block(above: 1.0em, below: 1.0em, breakable: true)
  show figure.caption: set text(size: 8.8pt, fill: luma(45))
  show figure.caption: set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
  show figure.caption: it => align(center, block(width: 88%, it))
  show math.equation.where(block: true): set par(first-line-indent: 0pt)
  show figure.where(kind: table): set block(above: 0.9em, below: 0.9em, breakable: true)
  show table: set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.45em)
  show table.cell: set text(size: 8.8pt)
  show table: set text(size: 8.8pt)

  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))

  footnote-style()

  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      set text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[细菌基因组：树与网络],
        align(right)[#if hs.len() > 0 { hs.last().body } else []],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}
