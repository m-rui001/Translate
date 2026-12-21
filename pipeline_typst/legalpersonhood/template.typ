// 《法律人格理论》中文版统一版式
#let book(body) = {
  set document(title: "法律人格理论", author: "Visa A. J. Kurki")
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: rgb("#1c1c1c"))
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.5em)
  show heading: set block(above: 1.15em, below: 0.68em, sticky: true)
  show heading.where(level: 1): set text(size: 17pt)
  show heading.where(level: 2): set text(size: 11.8pt)
  show heading.where(level: 3): set text(size: 10.8pt)
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.5pt)
  show footnote.entry: set par(justify: true, leading: 0.72em, first-line-indent: 0pt, spacing: 0.42em)
  body
}

// 节标题（二级标题，进入目录）
#let sec(body) = heading(level: 2, outlined: true, bookmarked: true, body)

// 三级小标题（不进入目录）
#let subsec(body) = heading(level: 3, outlined: false, bookmarked: false, body)

// 章标题（一级标题，进入目录）
#let chap(body) = heading(level: 1, outlined: true, bookmarked: true, body)

// 长引文块
#let quote-block(body) = block(
  width: 100%,
  inset: (left: 2.2em, right: 1.2em),
  above: 0.75em, below: 0.75em,
  par(justify: true, leading: 0.78em, first-line-indent: 0pt, spacing: 0.55em,
      text(size: 9.7pt, body))
)

// 图/表题注：居中 88% 宽块，块内两端对齐、行距 0.72em
#let caption-block(label, body) = align(center, block(width: 88%, above: 0.55em, below: 0.55em,
  par(justify: true, leading: 0.72em, first-line-indent: 0pt, spacing: 0.35em,
      text(size: 9.2pt)[*#label*　#body])))

// 表格通用字体与段落设置
#let tbl-style(body) = {
  set text(size: 8.9pt)
  set par(leading: 0.72em, first-line-indent: 0pt, justify: false, spacing: 0.35em)
  body
}

// 参考文献条目：两列 grid，悬挂对齐
#let bib-item(body) = grid(columns: (1.5em, 1fr), column-gutter: 0.45em,
  [], par(justify: true, leading: 0.74em, first-line-indent: 0pt, spacing: 0.42em,
          text(size: 9.35pt, body)))
