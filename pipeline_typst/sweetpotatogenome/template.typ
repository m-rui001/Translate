// ============================================================
//  《甘薯基因组》中文译本 —— 版式与组件
//  The Sweetpotato Genome (Yencho, Olukolu & Isobe eds., Springer 2025)
//  Compendium of Plant Genomes, CC BY 4.0
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#7a4a1f")
#let accent2 = rgb("#b0652a")
#let accent3 = rgb("#6b3f8a")
#let ink-soft = luma(95)
#let rule-gray = luma(180)

// 封面装饰：甘薯块根与藤蔓（CeTZ 绘制）
#let cover-art() = canvas({
  import draw: *
  // 背景暖色光圈
  circle((0, 0.1), radius: 2.35, fill: rgb("#f6ead9"), stroke: none)
  // 藤蔓与心形叶
  let stem = (paint: rgb("#4f7a3a"), thickness: 2.2pt)
  bezier((-2.4, -1.1), (-1.4, 0.1), (-0.5, 0.9), (0.5, 1.55), stroke: stem)
  bezier((0.5, 1.55), (1.3, 1.0), (1.9, 0.3), (2.35, -0.5), stroke: stem)
  bezier((-1.2, 0.35), (-1.0, 0.75), (-0.55, 0.95), (-0.2, 1.05), stroke: (paint: rgb("#6d9b50"), thickness: 1.3pt))
  // 叶片
  let leaf(center, ang, sc, col) = {
    let pts = ()
    for k in range(0, 24) {
      let t = k / 23 * 2 * calc.pi
      // 心形参数方程，旋转缩放
      let x0 = 16 * calc.pow(calc.sin(t), 3) / 16
      let y0 = -(13 * calc.cos(t) - 5 * calc.cos(2 * t) - 2 * calc.cos(3 * t) - calc.cos(4 * t)) / 16
      pts.push((x0 * sc, y0 * sc))
    }
    let rot(p) = {
      let (x, y) = p
      let a = ang * 1deg
      (center.at(0) + x * calc.cos(a) - y * calc.sin(a), center.at(1) + x * calc.sin(a) + y * calc.cos(a))
    }
    let rp = pts.map(rot)
    line(..rp, close: true, fill: col, stroke: (paint: rgb("#3e6429"), thickness: 0.7pt))
  }
  leaf((-0.2, 1.15), -12, 0.78, rgb("#5e9142"))
  leaf((1.45, 0.72), 38, 0.62, rgb("#73a652"))
  leaf((-1.65, 0.1), -62, 0.58, rgb("#6c9e4c"))
  leaf((0.8, 1.7), 18, 0.48, rgb("#86b765"))
  // 三枚甘薯块根
  let root(center, ang, sc, col) = {
    let pts = ()
    for k in range(0, 40) {
      let t = k / 39 * 2 * calc.pi
      let x0 = 0.95 * calc.cos(t)
      let y0 = 0.38 * calc.sin(t) * (1 - 0.18 * calc.cos(t)) + 0.07 * calc.sin(2 * t)
      let a = ang * 1deg
      pts.push((center.at(0) + sc * (x0 * calc.cos(a) - y0 * calc.sin(a)), center.at(1) + sc * (x0 * calc.sin(a) + y0 * calc.cos(a))))
    }
    line(..pts, close: true, fill: col, stroke: (paint: rgb("#8a4a1e"), thickness: 0.9pt))
    // 高光
    let a = ang * 1deg
    let h0 = (center.at(0) + sc * (-0.4 * calc.cos(a) + 0.14 * calc.sin(a)), center.at(1) + sc * (-0.4 * calc.sin(a) - 0.14 * calc.cos(a)))
    let h1 = (center.at(0) + sc * (0.25 * calc.cos(a) + 0.16 * calc.sin(a)), center.at(1) + sc * (0.25 * calc.sin(a) - 0.16 * calc.cos(a)))
    line(h0, h1, stroke: (paint: rgb("#f3c79b").transparentize(20%), thickness: 2.2pt))
  }
  root((-0.55, -0.75), -18, 1.05, rgb("#c06b2f"))
  root((0.95, -0.15), 42, 0.85, rgb("#a8522a"))
  root((-0.1, 0.05), 8, 0.68, rgb("#d08a45"))
}, length: 2cm)

#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2.0cm, y: 2.0cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(0.9cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 11pt, fill: accent2, tracking: 2.5pt)[植物基因组纲要]
    ]
    #v(0.55em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 36pt, weight: "bold", fill: accent)[甘薯基因组]
    ]
    #v(0.85em)
    #align(center)[
      #line(length: 38%, stroke: 1.1pt + accent2)
    ]
    #v(0.6em)
    #align(center)[
      #text(font: "Times New Roman", size: 15pt, fill: luma(65))[The Sweetpotato Genome]
    ]
    #v(0.55em)
    #align(center)[
      #text(size: 11.5pt, fill: luma(55))[G. 克雷格·延乔　博德·A. 奥卢科卢　磯部祥子　编]
    ]
    #v(0.3em)
    #align(center)[
      #text(size: 9.6pt, fill: luma(80))[G. Craig Yencho · Bode A. Olukolu · Sachiko Isobe　Editors]
    ]
    #v(0.5em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[坟头草　译]
    ]
    #v(0.4cm)
    #align(center)[
      #box(width: 13cm, height: 9.2cm)[#align(center + horizon)[#cover-art()]]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(100))[Springer，2025　·　DOI: 10.1007/978-3-031-65003-1]
    ]
    #v(0.25em)
    #align(center)[
      #text(size: 8.5pt, fill: luma(120))[CC BY 4.0　·　据原书英文版译出]
    ]
  ]
}

#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.4cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 25pt, weight: "bold", fill: accent)[甘薯基因组]
      #v(0.75em)
      #text(font: "Times New Roman", size: 12.5pt, fill: luma(75))[The Sweetpotato Genome]
      #v(1.8em)
      #text(size: 11.5pt)[G. 克雷格·延乔　博德·A. 奥卢科卢　磯部祥子　编]
      #v(0.3em)
      #text(size: 9.8pt, fill: luma(80))[G. Craig Yencho · Bode A. Olukolu · Sachiko Isobe　Editors]
      #v(0.5em)
      #text(size: 11.5pt)[坟头草　译]
    ]
    #v(1.3cm)
    #pad(left: 1.1cm, right: 1.1cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.3pt, fill: luma(70))[
        本书据 G. Craig Yencho、Bode A. Olukolu 与 Sachiko Isobe 主编的 *The Sweetpotato Genome*（Cham: Springer, 2025；Compendium of Plant Genomes 丛书；#link("https://doi.org/10.1007/978-3-031-65003-1")[doi:10.1007/978-3-031-65003-1]）译出。原书以 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议开放获取。译文保留原著署名；专业术语首次出现时附原文，基因名、品种名与文献引用保留原文，插图沿用原书或据原图以 CeTZ 重绘为中文标注。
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
  set document(title: "甘薯基因组", author: "G. Craig Yencho, Bode A. Olukolu, Sachiko Isobe")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC", "SimSun"),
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
      #text(size: 19pt, fill: accent, it)
      #v(0.32em)
      #line(length: 100%, stroke: 1.1pt + accent2)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.68em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.4em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.7pt, fill: accent2, it)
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
        align(left)[甘薯基因组],
        align(right)[#if hs.len() > 0 { hs.last().body } else []],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}
