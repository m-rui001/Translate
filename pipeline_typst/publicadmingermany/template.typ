// ============================================================
//  《德国公共行政》中文译本 —— 版式与组件
//  Public Administration in Germany
//  Sabine Kuhlmann, Isabella Proeller, Dieter Schimanke, Jan Ziekow (eds.)
//  Palgrave Macmillan, 2021 (Governance and Public Management)
// ============================================================

#let accent = rgb("#1f3a5f")
#let accent2 = rgb("#2f6b8a")
#let accent3 = rgb("#8a4b2a")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let note-bg = luma(249)

#let book-title = "德国公共行政"

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(3.2cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, fill: accent2, tracking: 2pt)[GOVERNANCE AND PUBLIC MANAGEMENT]
      #v(0.7em)
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 11.5pt, fill: accent2, tracking: 2pt)[PUBLIC ADMINISTRATION IN GERMANY]
      #v(0.9em)
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 34pt, weight: "bold", fill: accent)[德国公共行政]
      #v(0.75em)
      #line(length: 38%, stroke: 1.3pt + accent2)
      #v(0.9em)
      #text(font: "Times New Roman", size: 16pt, fill: luma(60))[Public Administration in Germany]
    ]
    #v(4.0em)
    #align(center)[
      #text(size: 13pt, fill: luma(45))[萨宾·库尔曼　伊莎贝拉·普罗勒　编]
      #text(size: 13pt, fill: luma(45))[迪特·希曼克　扬·齐科　编]
      #v(0.45em)
      #text(size: 11.5pt, fill: luma(70))[Sabine Kuhlmann · Isabella Proeller · Dieter Schimanke · Jan Ziekow (eds.)]
      #v(1.1em)
      #text(size: 12.5pt, fill: luma(70))[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[帕尔格雷夫·麦克米伦出版社　2021]
      #v(0.25em)
      #text(size: 9pt, fill: luma(110))[中文译本依据开放获取版译出，仅供学习与研究交流]
    ]
  ]
}

// ---------- 扉页 ----------
#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.4cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 26pt, weight: "bold", fill: accent)[德国公共行政]
      #v(0.55em)
      #text(font: "Times New Roman", size: 14pt, fill: luma(70))[Public Administration in Germany]
      #v(1.4em)
      #text(size: 12.5pt)[萨宾·库尔曼　伊莎贝拉·普罗勒　迪特·希曼克　扬·齐科　编]
      #v(0.45em)
      #text(size: 12.5pt)[坟头草　译]
      #v(2.0em)
      #block(width: 79%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.4pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.8em)
        #text(size: 9.5pt, fill: luma(70))[
          本书根据 Sabine Kuhlmann、Isabella Proeller、Dieter Schimanke 与 Jan Ziekow 编 *Public Administration in Germany*（Palgrave Macmillan，2021 年，Governance and Public Management 丛书）译出。
          原书以知识共享署名 4.0 国际许可协议（CC BY 4.0）开放获取。中译本仅供学习与研究交流。
        ]
      ]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[2026]
    ]
  ]
}

// ---------- 版权与出版信息 ----------
#let copyright-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.8em)
    #v(1fr)
    #block(width: 80%, inset: (left: 10pt), stroke: (left: 0.8pt + rule-gray))[
      #set text(size: 8.8pt, fill: luma(55))
      *Public Administration in Germany*
      \ Edited by Sabine Kuhlmann, Isabella Proeller, Dieter Schimanke and Jan Ziekow
      \ First published 2021 by Palgrave Macmillan
      \ ISSN 2524-728X · ISSN 2524-7298 (electronic)
      \ ISBN 978-3-030-53696-1 · ISBN 978-3-030-53697-8 (eBook)
      \ DOI: 10.1007/978-3-030-53697-8
      \ Open Access: Creative Commons Attribution 4.0 International License (CC BY 4.0).
      #v(0.8em)
      中文译本：*德国公共行政*，坟头草 译，2026 年。
      \ 译稿依据帕尔格雷夫·麦克米伦出版社 2021 年开放获取版译出；书中引用、注释与参考文献保留原书体例，专有名词首次出现时附原文。译文仅供学习与研究交流。
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[坟头草 译]
    ]
  ]
}

// ---------- 目录 ----------
#let toc-page() = {
  page(numbering: "i", header: none)[
    #set par(first-line-indent: 0pt)
    #set text(size: 10pt)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 21pt, weight: "bold", fill: accent)[目　录]
    ]
    #v(0.6em)
    #outline(title: none, depth: 2, indent: 1.15em)
  ]
}

// ---------- 章标题（目录中单行） ----------
#let chapter-head(num, title-zh, title-en, author) = {
  pagebreak(weak: true)
  heading(level: 2, numbering: none, outlined: true, bookmarked: true)[第 #num 章　#title-zh]
  v(-0.35em)
  block(below: 1.1em)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.2pt)[#title-en]
    #v(0.28em)
    #line(length: 100%, stroke: 0.9pt + accent2)
    #if author != "" [
      #v(0.32em)
      #align(right)[
        #text(size: 10.2pt, fill: luma(65))[#author]
      ]
    ]
  ]
}

// ---------- 编标题 ----------
#let part-head(partno, title-zh, title-en) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第 #partno 编　#title-zh]
  v(-0.2em)
  text(font: "Times New Roman", size: 10.2pt, fill: luma(112))[#title-en]
  v(0.8em)
  line(length: 100%, stroke: 0.9pt + accent2)
}

// ---------- 图 ----------
#let fig-block(num, title, body, note: "") = {
  block(width: 100%, breakable: false, above: 0.95em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, body)
    #v(0.45em)
    #align(center)[
      #block(width: 88%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
        #set text(size: 9.2pt, fill: luma(45))
        图 #num　#title
        #if note != "" [
          #v(0.18em)
          #set text(size: 8.8pt, fill: luma(75))
          #note
        ]
      ]
    ]
  ]
}

// ---------- 图（位图） ----------
#let fig-image(num, title, path, w: 90%, note: "") = fig-block(
  num, title,
  [#image(path, width: w)],
  note: note,
)

// ---------- 表 ----------
#let tab-caption(num, title) = {
  align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(40))
      表 #num　#title
    ]
  ]
}

#let tab-block(num, title, body, note: "", size: 8.4pt) = {
  block(width: 100%, breakable: true, above: 0.95em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #tab-caption(num, title)
    #v(0.5em)
    #set text(size: size)
    #align(center, body)
    #if note != "" [
      #v(0.32em)
      #align(center)[
        #block(width: 88%)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(size: 8.4pt, fill: luma(75))
          #note
        ]
      ]
    ]
  ]
}

// ---------- 列表 ----------
#let list-item(marker, body) = {
  block(above: 1.15em, below: 1.15em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    #pad(left: 2em)[
      #grid(
        columns: (0.95em, 1fr),
        column-gutter: 0.25em,
        align: (left + top, left + top),
        marker,
        body,
      )
    ]
  ]
}

// ---------- 专栏 ----------
#let box-block(title, body) = {
  block(width: 100%, breakable: true, above: 0.9em, below: 0.95em, inset: (x: 11pt, y: 9pt), fill: rgb("#f3f6f9"), stroke: (left: 1.6pt + accent2))[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
    #set text(size: 9.7pt)
    #text(weight: "bold", fill: accent)[#title]
    #v(0.25em)
    #body
  ]
}

// ---------- 参考文献 ----------
#let refs-heading() = {
  heading(level: 3, numbering: none, outlined: false, bookmarked: false)[参考文献]
}

#let ref-entry(body) = {
  block(above: 1.0em, below: 0.9em, width: 100%)[
    #set par(first-line-indent: 0pt, hanging-indent: 1.4em, justify: true, leading: 0.82em)
    #set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.1pt)
    #body
  ]
}

// ---------- 正文主函数 ----------
#let book(body) = {
  set document(title: "德国公共行政", author: "Sabine Kuhlmann, Isabella Proeller, Dieter Schimanke, Jan Ziekow（编）；坟头草 译")
  set page(
    paper: "a4",
    margin: (inside: 2.25cm, outside: 1.95cm, top: 2.15cm, bottom: 1.95cm),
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
  show heading: set text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold")
  show heading.where(level: 1): it => block(above: 0.2em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 18pt, fill: accent)
    #it
  ]
  show heading.where(level: 2): it => block(above: 0.2em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 17pt, fill: accent)
    #it
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 12.2pt, fill: accent2)
    #it
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 10.9pt, fill: luma(30))
    #it
  ]
  show heading.where(level: 5): it => block(above: 0.75em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 10.4pt, fill: luma(40), style: "italic")
    #it
  ]
  show footnote.entry: it => block(above: 0.35em, below: 0.15em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
    #set text(size: 8.1pt, fill: luma(55))
    #it
  ]
  show footnote.entry: set text(size: 8.8pt)
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  set page(header: context {
    let pg = counter(page).get().first()
    if pg > 1 {
      let cur = here().page()
      let hsall = query(heading).filter(h => h.level <= 2)
      let onpage = hsall.filter(h => h.location().page() == cur)
      let before = hsall.filter(h => h.location().page() < cur)
      let ht = if onpage.len() > 0 { onpage.first().body } else if before.len() > 0 { before.last().body } else { [] }
      set text(font: ("Times New Roman", "Noto Sans SC", "Noto Serif SC"), size: 8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[德国公共行政],
        align(right)[#ht],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}
