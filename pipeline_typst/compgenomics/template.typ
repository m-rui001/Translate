// ============================================================
//  《基于 R 的计算基因组学》中文译本 —— 版式与自定义组件
//  Computational Genomics with R (Altuna Akalin et al.)
// ============================================================

#let accent = rgb("#14524a")
#let accent2 = rgb("#2d7a6a")
#let ink-soft = luma(95)
#let rule-gray = luma(180)

#let callout(body) = block(
  width: 100%,
  fill: rgb("#eef6f3"),
  stroke: (left: 2.2pt + accent2),
  inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt),
  radius: 2pt,
  breakable: true,
  above: 0.85em,
  below: 0.85em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, justify: true)
  #body
]

#let refs-wrap(body) = block(
  width: 100%,
)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.6em, leading: 0.72em, spacing: 0.62em, justify: true)
  #set text(size: 9.2pt)
  #set block(spacing: 0.62em)
  #body
]

#let book(body) = {
  set document(title: "基于R的计算基因组学", author: "Altuna Akalin 等")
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
    spacing: 1.0em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: "1.1.1")
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.35em, width: 100%)[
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

  // 代码块与行内代码
  show raw.where(block: true): set text(size: 8.1pt)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(247),
    stroke: (left: 1.5pt + luma(215)),
    inset: (left: 9pt, right: 9pt, top: 6pt, bottom: 6pt),
    radius: 2pt,
    above: 0.55em,
    below: 0.65em,
    breakable: true,
    it,
  )
  show raw.where(block: false): it => box(
    fill: luma(243),
    inset: (x: 2.5pt, y: 0.5pt),
    radius: 1.5pt,
    text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 0.88em, it),
  )

  // 图与表
  show figure: set block(above: 1.0em, below: 1.0em, breakable: true)
  show figure.caption: set text(size: 9pt, fill: luma(55))
  show figure.caption: set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  show figure.where(kind: table): set block(above: 0.9em, below: 0.9em, breakable: true)
  show table: set par(first-line-indent: 0pt, leading: 0.7em, spacing: 0.45em)
  show table.cell: set text(size: 8.8pt)
  show table: set text(size: 8.8pt)

  // 图注编号由 Typst 根据语言自动输出为“图/表”
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))

  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      set text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 8pt, fill: ink-soft)
      if hs.len() > 0 {
        grid(
          columns: (1fr, auto),
          align(left)[基于 R 的计算基因组学],
          align(right)[#hs.last().body],
        )
      } else {
        grid(columns: (1fr, auto), align(left)[基于 R 的计算基因组学], align(right)[])
      }
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(4.8cm)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 12pt, fill: accent2, tracking: 2pt)[计算基因组学系列]
    #v(0.5em)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 32pt, weight: "bold", fill: accent)[基于 R 的]
    #v(0.15em)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 36pt, weight: "bold", fill: accent)[计算基因组学]
    #v(1.15em)
    #line(length: 42%, stroke: 1.2pt + accent2)
    #v(1.15em)
    #text(font: "Times New Roman", size: 15pt, fill: luma(60))[Computational Genomics with R]
    #v(3.7em)
    #text(size: 12pt, fill: luma(60))[Altuna Akalin 等　著]
    #v(0.55em)
    #text(size: 12pt, fill: luma(60))[坟头草　译]
    #v(1fr)
    #text(size: 9pt, fill: luma(100))[Chapman \& Hall/CRC，2020　·　在线更新版]
    #v(0.3em)
    #text(size: 9pt, fill: luma(100))[CC BY-NC-SA 4.0]
  ]
}

#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(3.0cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[基于 R 的计算基因组学]
      #v(0.8em)
      #text(size: 11pt, fill: luma(80))[Computational Genomics with R]
      #v(2.0em)
      #text(size: 11pt)[Altuna Akalin　著]
      #v(0.45em)
      #text(size: 10.2pt, fill: luma(65))[Bora Uyar　·　Vedran Franke　·　Jonathan Ronen　等　贡献章节]
      #v(0.5em)
      #text(size: 11pt)[坟头草　译]
    ]
    #v(1.5cm)
    #pad(left: 1.1cm, right: 1.1cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.5pt, fill: luma(70))[
        本书据 Altuna Akalin 主编的 *Computational Genomics with R*（Chapman \& Hall/CRC，2020；在线版 #link("https://compgenomr.github.io/book/")[compgenomr.github.io/book]）译出。
        原书以 CC BY-NC-SA 4.0 许可协议发布，源代码见 #link("https://github.com/compgenomr/book")[github.com/compgenomr/book]。
        译文仅供学习交流，保留原著署名与相同方式共享条款；R 代码、程序输出与图表保持原貌。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}
