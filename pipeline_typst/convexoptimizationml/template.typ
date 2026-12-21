// ============================================================
//  《面向机器学习的凸优化》中文译本 —— 版式与组件
//  Changho Suh, Convex Optimization for Machine Learning
//  Now Publishers, 2022 (CC BY-NC 4.0)
// ============================================================

#let accent = rgb("#12507a")
#let accent2 = rgb("#1b6f8f")
#let accent3 = rgb("#8a4b2a")
#let ink-soft = luma(85)
#let rule-gray = luma(180)
#let code-bg = luma(248)

#let book-title = "面向机器学习的凸优化"
#let book-title-en = "Convex Optimization for Machine Learning"

// ---------- 全局版式 ----------
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set par(first-line-indent: 0pt, justify: false)
  show heading.where(level: 1): set text(size: 18pt, weight: "bold", fill: accent)
  show heading.where(level: 1): set block(above: 0em, below: 0.25em)
  show heading.where(level: 2): set text(size: 13pt, weight: "bold", fill: accent)
  show heading.where(level: 2): set block(above: 1.15em, below: 0.65em)
  show heading.where(level: 3): set text(size: 11.2pt, weight: "bold", fill: accent2)
  show heading.where(level: 3): set block(above: 0.95em, below: 0.55em)
  set math.equation(numbering: none)
  show raw: set text(font: "Consolas", size: 8.3pt, lang: "en")
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  show footnote.entry: set text(size: 8.6pt)
  body
}

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(3.4cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, fill: accent2, tracking: 2.5pt)[CONVEX OPTIMIZATION FOR MACHINE LEARNING]
      #v(0.7em)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 36pt, weight: "bold", fill: accent)[面向机器学习的]
      #v(0.15em)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 36pt, weight: "bold", fill: accent)[凸优化]
      #v(0.8em)
      #line(length: 42%, stroke: 1.2pt + accent2)
      #v(0.7em)
      #text(font: "Times New Roman", size: 16pt, fill: luma(65))[Convex Optimization for Machine Learning]
    ]
    #v(4.2em)
    #align(center)[
      #text(size: 13.5pt, fill: luma(35))[Changho Suh　著]
      #v(0.55em)
      #text(size: 12.5pt, fill: luma(55))[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9.2pt, fill: luma(105))[Now Publishers　·　2022]
      #v(0.2em)
      #text(size: 8.8pt, fill: luma(120))[中文译本依据 CC BY-NC 4.0 许可译出，仅供学习与研究使用]
    ]
  ]
}

// ---------- 扉页 ----------
#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(2.2cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 25pt, weight: "bold", fill: accent)[面向机器学习的凸优化]
      #v(0.45em)
      #text(font: "Times New Roman", size: 13.5pt, fill: luma(70))[Convex Optimization for Machine Learning]
      #v(1.5em)
      #text(size: 12.5pt)[Changho Suh　著]
      #v(0.4em)
      #text(size: 12.5pt)[坟头草　译]
      #v(2.0em)
      #block(width: 80%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.4pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em)
        #set text(size: 9.3pt, fill: luma(60))
        本书根据 Changho Suh 所著 *Convex Optimization for Machine Learning*（Now Publishers，2022 年，ISBN 978-1-63828-052-1，E-ISBN 978-1-63828-053-8，DOI 10.1561/9781638280538）译出。原书以知识共享“署名—非商业性使用”许可（CC BY-NC 4.0）开放获取。
        #v(0.3em)
        中文译本仅供学习与研究交流，不得用于商业用途。
      ]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[2026]
    ]
  ]
}

// ---------- 目录页 ----------
#let toc-page() = {
  page(numbering: "i", number-align: center, margin: (x: 2.1cm, y: 2.2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #show outline.entry: set block(above: 0.36em, below: 0.36em)
    #show outline.entry: set text(size: 10pt)
    #align(center)[#text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold", fill: accent)[目录]]
    #v(1.0em)
    #outline(title: none, depth: 2, indent: 1.4em)
  ]
}

// ---------- 章标题 ----------
#let chapter(num, title-zh, title-en) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第 #num 章　#title-zh]
  v(-0.1em)
  block(below: 1.0em)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.3pt)[#title-en]
    #v(0.2em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
}


// ---------- 附录标题 ----------
#let appendix(num, title-zh, title-en) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[附录 #num　#title-zh]
  v(-0.1em)
  block(below: 1.0em)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.3pt)[#title-en]
    #v(0.2em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
}

// ---------- 节标题 ----------
#let sec(num, title) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true)[#num　#title]
}

#let subsec(title) = {
  heading(level: 3, numbering: none, outlined: true, bookmarked: true)[#title]
}

#let pset(num) = {
  pagebreak(weak: true)
  heading(level: 2, numbering: none, outlined: true, bookmarked: true)[习题集 #num]
}

// ---------- 提示性小标题（行内加粗） ----------
#let lead(label, body) = {
  [#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.7pt, fill: accent)[#label]　#body]
}

#let lead2(label, body) = {
  [#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.7pt)[#label]　#body]
}

// ---------- 编号公式 ----------
#let eqn(num, body) = block(width: 100%, breakable: false, above: 0.55em, below: 0.55em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, 3em), column-gutter: 0.3em, align: (center + horizon, right + horizon),
    body, text(size: 9.5pt)[(#num)])
]

#let eq(body) = block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
  #set par(first-line-indent: 0pt)
  #align(center, body)
]

// ---------- 图 ----------
#let fig(num, caption, body) = block(width: 100%, breakable: false, above: 0.9em, below: 0.9em)[
  #set par(first-line-indent: 0pt)
  #align(center, body)
  #v(0.25em)
  #align(center, block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
    #set text(size: 9.2pt)
    #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9pt)[图 #num]　#caption
  ])
]

// ---------- 表格标题 ----------
#let tabcap(num, caption) = block(width: 88%, above: 0.5em, below: 0.4em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.2pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9pt)[表 #num]　#caption
]

// ---------- 代码块 ----------
#let code(txt, lang: "python") = block(width: 100%, breakable: true, fill: code-bg,
  stroke: (left: 1.4pt + luma(165)), inset: (left: 9pt, right: 8pt, top: 5pt, bottom: 5pt),
  above: 0.65em, below: 0.65em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.45em)
  #set text(font: "Consolas", size: 8.25pt, lang: "en")
  #raw(txt, lang: lang, block: true)
]

// ---------- 习题 ----------
#let prob(id, title, body) = block(width: 100%, breakable: true, above: 0.75em, below: 0.75em)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.85em, spacing: 0.55em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.8pt)[题 #id（#title）]#h(0.3em)#body
]

#let pit(label, body) = block(above: 0.35em, below: 0.35em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em, spacing: 0.4em)
  #grid(columns: (1.6em, 1fr), column-gutter: 0.3em, align: (left + top, left + top), label, body)
]

// ---------- 列表项 ----------
#let li(marker, body) = grid(columns: (auto, 1fr), column-gutter: 0.5em,
  align: (left + top, left + top), marker, body)

// ---------- 引理/定理类小环境 ----------
#let nicebox(title, body, col: accent2) = block(width: 100%, breakable: true, fill: luma(248),
  stroke: (left: 2pt + col), inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
  above: 0.7em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.6pt, fill: col)[#title]
  #v(0.2em)
  #body
]

// ---------- 参考文献条目 ----------
#let refitem(id, body) = grid(columns: (2.1em, 1fr), column-gutter: 0.45em,
  align: (left + top, left + top), text(size: 9.3pt)[[#id]], text(size: 9.3pt)[#body])

// ---------- 紧凑编号公式（用于多行方程组） ----------
#let eqs(num, body) = block(width: 100%, breakable: false, above: 0.18em, below: 0.18em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, 3em), column-gutter: 0.3em, align: (center + horizon, right + horizon),
    body, text(size: 9.5pt)[(#num)])
]
