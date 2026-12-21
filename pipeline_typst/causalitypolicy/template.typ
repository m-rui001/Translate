// ============================================================
//  《政策研究中的因果推断：多元工具箱》中文译本 —— 版式与组件
//  Causality in Policy Studies: A Pluralist Toolbox
//  Damonte & Negri (eds.), Springer, 2023
// ============================================================

#let accent = rgb("#153e5c")
#let accent2 = rgb("#2a6b8f")
#let accent3 = rgb("#8a4b2a")
#let ink-soft = luma(85)
#let rule-gray = luma(180)
#let box-bg = luma(247)
#let note-bg = luma(250)

#let book-title = "政策研究中的因果推断：多元工具箱"
#let in-body = state("in-body", false)

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm), header: none)[
    #set par(first-line-indent: 0pt, justify: false)
    #v(3.6cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 11.5pt, fill: accent2, tracking: 2.4pt)[TEXTS IN QUANTITATIVE POLITICAL ANALYSIS]
      #v(1.2em)
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 31pt, weight: "bold", fill: accent)[政策研究中的因果推断]
      #v(0.55em)
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 31pt, weight: "bold", fill: accent)[多元工具箱]
      #v(0.85em)
      #line(length: 38%, stroke: 1.2pt + accent2)
      #v(0.8em)
      #text(font: "Times New Roman", size: 17pt, fill: luma(55))[Causality in Policy Studies]
      #v(0.25em)
      #text(font: "Times New Roman", size: 14pt, fill: luma(75))[A Pluralist Toolbox]
    ]
    #v(3.6em)
    #align(center)[
      #text(size: 13pt, fill: luma(40))[Alessia Damonte　·　Fedra Negri　编]
      #v(0.7em)
      #text(size: 12.5pt, fill: luma(70))[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(font: "Times New Roman", size: 9.2pt, fill: luma(105))[Springer　·　2023]
      #v(0.25em)
      #text(size: 8.8pt, fill: luma(115))[中文译本依据 CC BY 4.0 许可译出]
    ]
  ]
}

// ---------- 扉页 ----------
#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.2cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 25pt, weight: "bold", fill: accent)[政策研究中的因果推断：多元工具箱]
      #v(0.55em)
      #text(font: "Times New Roman", size: 14.5pt, fill: luma(70))[Causality in Policy Studies: A Pluralist Toolbox]
      #v(1.5em)
      #text(size: 12.5pt)[Alessia Damonte　Fedra Negri　编]
      #v(0.4em)
      #text(size: 12.5pt)[坟头草　译]
      #v(2.0em)
      #block(width: 80%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.4pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
        #text(size: 9.4pt, fill: luma(65))[
          本书根据 Alessia Damonte 与 Fedra Negri 编 *Causality in Policy Studies: A Pluralist Toolbox*（Springer, 2023）译出。
          原书为开放获取出版物，采用 Creative Commons Attribution 4.0 International（CC BY 4.0）许可。
          Original © The Editor(s) (if applicable) and The Author(s) 2023.
        ]
      ]
    ]
    #v(1fr)
    #align(center)[
      #text(font: "Times New Roman", size: 9pt, fill: luma(110))[2023]
    ]
  ]
}

// ---------- 版权页 ----------
#let license-page() = {
  page(numbering: "i", header: none)[
    #set par(first-line-indent: 0pt, leading: 0.8em, justify: true)
    #set text(size: 9pt, fill: luma(55))
    #v(1.2cm)
    #block(width: 88%)[
      *书名*　政策研究中的因果推断：多元工具箱（Causality in Policy Studies: A Pluralist Toolbox）\
      *编者*　Alessia Damonte，Fedra Negri\
      *译者*　坟头草\
      *原出版社*　Springer（Cham）\
      *丛书*　Texts in Quantitative Political Analysis\
      #v(0.7em)
      原书 ISBN 978-3-031-12981-0（精装）；ISBN 978-3-031-12982-7（电子版）；https://doi.org/10.1007/978-3-031-12982-7 。
      原书 © The Editor(s) (if applicable) and The Author(s) 2023，开放获取，遵循 CC BY 4.0 许可（http://creativecommons.org/licenses/by/4.0/）。
      #v(0.5em)
      本书为中文译本，依 CC BY 4.0 许可发表；原书章节各自亦标注了同一许可。译本中的改动包括：文字译为中文、图表与公式改用 Typst 重建与排版、部分图片以 CeTZ 重绘。
    ]
  ]
}

// ---------- 目录页 ----------
#let toc-page() = {
  page(numbering: "i", header: none)[
    #counter(page).update(2)
    #set par(first-line-indent: 0pt)
    #set text(size: 10pt)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent)[目　录]
    ]
    #v(0.6em)
    #outline(title: none, depth: 2, indent: 1.3em)
  ]
}

// ---------- 章标题 ----------
#let chapter-head(num, zh, en, authors) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第 #num 章　#zh]
  v(-0.35em)
  block(below: 0.9em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.25pt)[#en]
    #v(0.3em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
  if authors != none {
    block(below: 1.2em)[
      #set par(first-line-indent: 0pt, justify: false)
      #text(size: 11pt, fill: luma(45))[#authors]
    ]
  }
}

#let sec(title) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true)[#title]
}
#let subsec(title) = {
  heading(level: 3, numbering: none, outlined: true, bookmarked: true)[#title]
}
#let subsubsec(title) = {
  heading(level: 4, numbering: none, outlined: true, bookmarked: true)[#title]
}

// ---------- 摘要 / 学习目标 ----------
#let abstract-box(body) = {
  block(width: 96%, above: 0.5em, below: 1.0em, inset: (left: 10pt, right: 8pt, top: 7pt, bottom: 7pt),
    fill: box-bg, stroke: (left: 2pt + accent2), radius: 1pt)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.5em)
    #set text(size: 9.5pt, fill: luma(45))
    #text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", size: 9.5pt, fill: accent2)[摘要　]
    #body
  ]
}

#let objective-box(title: "学习目标", items: ()) = {
  block(width: 100%, above: 0.6em, below: 0.9em, inset: (left: 12pt, right: 10pt, top: 7pt, bottom: 7pt),
    fill: rgb("#f3f7f2"), stroke: (left: 2.2pt + rgb("#3b6e4c")), radius: 1pt)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.45em)
    #set text(size: 9.5pt)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", size: 9.8pt, fill: rgb("#2f5a3d"))[#title]
    #v(0.15em)
    #for it in items [
      #grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
        text(fill: rgb("#3b6e4c"))[•], it)
      #v(0.18em)
    ]
  ]
}

#let point-box(title, body) = {
  block(width: 96%, breakable: true, fill: rgb("#eef3f7"), stroke: (left: 2.2pt + accent2),
    inset: (left: 11pt, right: 9pt, top: 6pt, bottom: 6pt), radius: 1pt, above: 0.8em, below: 0.9em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.45em)
    #set text(size: 9.4pt)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", size: 9.6pt, fill: accent2)[#title]
    #v(0.1em)
    #body
  ]
}

#let note-box(title, body) = {
  block(width: 96%, breakable: true, fill: luma(244), stroke: (left: 2pt + luma(150)),
    inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt), radius: 1pt, above: 0.8em, below: 0.85em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.42em)
    #set text(size: 9.3pt, fill: luma(35))
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", size: 9.5pt, fill: luma(30))[#title]
    #v(0.1em)
    #body
  ]
}

#let quote-block(body, source: none) = {
  block(width: 88%, breakable: true, above: 0.8em, below: 0.9em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.4em)
    #set text(size: 9.6pt, fill: luma(40), style: "italic")
    #body
    #if source != none [
      #h(1fr) #text(style: "normal", size: 8.8pt)[—— #source]
    ]
  ]
}

#let bullet-list(items) = {
  block(above: 0.4em, below: 0.6em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.4em)
    #for it in items [
      #grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
        text(fill: accent2)[•], it)
      #v(0.22em)
    ]
  ]
}

#let num-list(items, numbering: "1.") = {
  block(above: 0.4em, below: 0.6em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.4em)
    #for (i, it) in items.enumerate() [
      #grid(columns: (1.6em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
        text(fill: accent2)[#(i + 1).], it)
      #v(0.22em)
    ]
  ]
}

// ---------- 图 ----------
#let fig(num, caption, body, width: 100%) = {
  block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, block(width: width, body))
    #v(0.32em)
    #align(center, block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
      #set text(size: 9.2pt, fill: luma(45))
      #text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", fill: accent)[图 #num]　#caption
    ])
  ]
}

// ---------- 表 ----------
#let tab(num, caption, body) = {
  block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
      #set text(size: 9.2pt, fill: luma(45))
      #text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", fill: accent)[表 #num]　#caption
    ])
    #v(0.35em)
    #align(center, body)
  ]
}

// ---------- 公式 ----------
#let eqn(n, body) = {
  block(width: 100%, above: 0.75em, below: 0.75em, breakable: false)[
    #set par(first-line-indent: 0pt)
    #grid(columns: (1fr, auto), column-gutter: 0.9em, align: (center + horizon, right + horizon),
      body, text(size: 9.6pt)[(#n)])
  ]
}

// ---------- 参考文献 ----------
#let ref-entry(body) = {
  block(above: 0.18em, below: 0.18em, width: 100%)[
    #set par(first-line-indent: 0pt, hanging-indent: 1.5em, justify: true, leading: 0.74em, spacing: 0.2em)
    #set text(size: 9.1pt)
    #body
  ]
}

#let refs-heading() = {
  block(above: 1.3em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #heading(level: 2, numbering: none, outlined: true, bookmarked: true)[参考文献]
  ]
}

// ---------- 正文主函数 ----------
#let book(body) = {
  set document(title: "政策研究中的因果推断：多元工具箱", author: "Alessia Damonte, Fedra Negri 编；坟头草 译")
  set page(
    paper: "a4",
    margin: (inside: 2.2cm, outside: 1.95cm, top: 2.2cm, bottom: 2.0cm),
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
  show heading: set text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading.where(level: 1): it => block(above: 0.15em, below: 0.75em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 19.5pt, fill: accent, it)
  ]
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.58em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent2, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.42em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: luma(45), it)
  ]
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  // 代码块样式
  show raw.where(block: true): it => block(
    width: 100%, fill: luma(246), stroke: (left: 1.6pt + luma(185)),
    inset: (left: 9pt, right: 8pt, top: 6pt, bottom: 6pt),
    radius: 1pt, above: 0.7em, below: 0.8em,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #set text(font: "DejaVu Sans Mono", size: 7.7pt)
    #it
  ]
  show raw.where(block: false): set text(font: "DejaVu Sans Mono", size: 8.6pt)
  // 脚注样式
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, justify: true)
  // 页眉
  set page(header: context {
    if in-body.get() {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      let ht = if hs.len() > 0 { hs.last().body } else { [] }
      set text(font: ("Times New Roman", "Noto Sans SC", "Noto Serif SC"), size: 7.8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[政策研究中的因果推断：多元工具箱],
        align(right)[#ht],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}
