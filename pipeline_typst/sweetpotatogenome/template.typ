// ============================================================
//  《甘薯基因组》中文译本 —— 版式与组件
//  The Sweetpotato Genome (Yencho, Olukolu & Isobe eds., Springer 2025)
//  Compendium of Plant Genomes, CC BY 4.0
// ============================================================

#let accent = rgb("#7a4a1f")
#let accent2 = rgb("#b0652a")
#let accent3 = rgb("#6b3f8a")
#let ink-soft = luma(95)
#let rule-gray = luma(180)

// 封面装饰：1846 年 Étienne Denisse《Flore d'Amérique》甘薯植物学图版（公有领域），裁切羽化
#let cover-art() = image("figures/cover_botanical.png", width: 11.2cm)

#let cover-page() = {
  page(numbering: none, header: none, margin: 0pt)[
    #block(width: 100%, height: 100%, fill: rgb("#f5f0e6"))[
      #set par(first-line-indent: 0pt, leading: 0.7em, justify: false)
      // 左侧色带
      #place(top + left, rect(width: 1.0cm, height: 100%, fill: rgb("#1c4737")))
      #place(top + left, dx: 1.0cm, rect(width: 0.12cm, height: 100%, fill: rgb("#c5843e")))

      // 书名区
      #place(top + left, dx: 2.7cm, dy: 2.1cm, block(width: 14.8cm)[
        #text(size: 8.2pt, tracking: 0.18em, fill: rgb("#526874"), font: "Times New Roman")[COMPENDIUM OF PLANT GENOMES]
        #h(0.7em)
        #text(size: 8.2pt, tracking: 0.12em, fill: rgb("#526874"), font: ("Noto Sans SC", "Times New Roman"))[植物基因组纲要]
        #v(0.42cm)
        #line(length: 100%, stroke: 0.55pt + rgb("#c9c0ad"))
        #v(0.75cm)
        #text(size: 11.5pt, fill: rgb("#5a6770"), font: "Times New Roman")[The Sweetpotato Genome]
        #v(0.32cm)
        #text(size: 36pt, weight: "bold", fill: rgb("#14342a"), font: ("Noto Serif SC", "Noto Sans SC"))[甘薯基因组]
        #v(0.5cm)
        #text(size: 12pt, fill: rgb("#243b46"), font: ("Noto Serif SC", "Noto Sans SC"))[G. 克雷格·延乔　博德·A. 奥卢科卢　磯部祥子　编]
        #v(0.2cm)
        #text(size: 9.5pt, fill: rgb("#5a6770"), font: "Times New Roman")[G. Craig Yencho · Bode A. Olukolu · Sachiko Isobe　Editors]
      ])

      // 植物学装饰
      #place(top + right, dx: -1.1cm, dy: 13.2cm, cover-art())

      // 底部信息
      #place(bottom + left, dx: 2.7cm, dy: -2.0cm, block(width: 14.8cm)[
        #line(length: 100%, stroke: 0.5pt + rgb("#c9c0ad"))
        #v(0.38cm)
        #grid(columns: (1fr, auto), align: (left + bottom, right + bottom),
          [#text(size: 12.5pt, fill: rgb("#14342a"), font: ("Noto Serif SC", "Noto Sans SC"))[坟头草　译]],
          [#text(size: 8.5pt, fill: rgb("#5b6a72"), font: "Times New Roman")[Springer · Compendium of Plant Genomes · 2025　·　CC BY 4.0]],
        )
      ])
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

        封面图版取自 Étienne Denisse《Flore d'Amérique》（1843–1846）甘薯（*Ipomoea batatas*）植物学插图，属公有领域。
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
