// ============================================================
//  《变化世界中的全球治理》中文译本 —— 版式与组件
//  Global Governance in a World of Change
//  Barnett, Pevehouse & Raustiala (eds.), Cambridge University Press, 2022
// ============================================================

#let accent = rgb("#1f4e5f")
#let accent2 = rgb("#2f7183")
#let accent3 = rgb("#8a4b2a")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let note-bg = luma(249)

#let book-title = "变化世界中的全球治理"

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(4.2cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 12.5pt, fill: accent2, tracking: 2.5pt)[GLOBAL GOVERNANCE IN A WORLD OF CHANGE]
      #v(0.6em)
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 34pt, weight: "bold", fill: accent)[变化世界中的全球治理]
      #v(0.9em)
      #line(length: 36%, stroke: 1.3pt + accent2)
      #v(0.9em)
      #text(font: "Times New Roman", size: 18pt, fill: luma(60))[Global Governance in a World of Change]
    ]
    #v(4.8em)
    #align(center)[
      #text(size: 13pt, fill: luma(45))[迈克尔·N·巴尼特　乔恩·C·W·皮夫豪斯　卡尔·劳斯蒂亚拉　编]
      #v(0.55em)
      #text(size: 12pt, fill: luma(70))[Michael N. Barnett, Jon C.W. Pevehouse, and Kal Raustiala]
      #v(1.1em)
      #text(size: 12.5pt, fill: luma(70))[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[剑桥大学出版社　2022]
      #v(0.25em)
      #text(size: 9pt, fill: luma(110))[中文译本仅供学习与研究交流]
    ]
  ]
}

// ---------- 扉页 ----------
#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.4cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 26pt, weight: "bold", fill: accent)[变化世界中的全球治理]
      #v(0.55em)
      #text(font: "Times New Roman", size: 14.5pt, fill: luma(70))[Global Governance in a World of Change]
      #v(1.8em)
      #text(size: 12.5pt)[迈克尔·N·巴尼特　乔恩·C·W·皮夫豪斯　卡尔·劳斯蒂亚拉　编]
      #v(0.45em)
      #text(size: 12.5pt)[坟头草　译]
      #v(2.4em)
      #block(width: 78%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.4pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.8em)
        #text(size: 9.5pt, fill: luma(70))[
          本书根据 Michael N. Barnett、Jon C.W. Pevehouse 与 Kal Raustiala 编 *Global Governance in a World of Change*（剑桥大学出版社，2022 年）译出。
          原书以知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（CC BY-NC-ND 4.0）开放获取。中译本仅供学习与研究交流。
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
    #block(width: 78%, inset: (left: 10pt), stroke: (left: 0.8pt + rule-gray))[
      #set text(size: 8.8pt, fill: luma(55))
      *Global Governance in a World of Change*
      \ Edited by Michael N. Barnett, Jon C.W. Pevehouse, and Kal Raustiala
      \ First published 2022 by Cambridge University Press
      \ ISBN 978-1-108-84323-2 (Hardback) · 978-1-108-82411-8 (Paperback)
      \ DOI: 10.1017/9781108915199
      \ This work is licensed under the Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License (CC BY-NC-ND 4.0).
      #v(0.8em)
      中文译本：*变化世界中的全球治理*，坟头草 译，2026 年。
      \ 译稿依据剑桥大学出版社 2022 年开放获取版译出；书中引文、注释与参考文献保留原书体例，专有名词首次出现时附原文。译文仅供学习与研究交流。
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
    #counter(page).update(1)
    #set par(first-line-indent: 0pt)
    #set text(size: 10pt)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 21pt, weight: "bold", fill: accent)[目　录]
    ]
    #v(0.6em)
    #outline(title: none, depth: 2, indent: 1.15em)
  ]
}

// ---------- 前置页（无编号） ----------
#let front-page(title, body) = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 17pt, weight: "bold", fill: accent)[#title]
    ]
    #v(0.5em)
    #line(length: 24%, stroke: 0.8pt + accent2)
    #v(1.1em)
    #body
  ]
}

// ---------- 章标题 ----------
#let chapter-head(num, title-zh, title-en, author) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[#if num == "" [导论　#title-zh] else if num == "结论" [结论　#title-zh] else if num == "索引" [索引] else [第 #num 章　#title-zh]]
  v(-0.2em)
  block(below: 1.1em)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.25pt)[#title-en]
    #v(0.28em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
  if author != "" [
    #align(right)[
      #text(size: 10.4pt, fill: luma(65))[#author]
    ]
    #v(0.4em)
  ]
}

#let chapter-head-cn(num, title-zh, title-en, author, en-hint: "") = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[#if num == "" [导论　#title-zh] else if num == "结论" [结论　#title-zh] else if num == "索引" [索引] else [第 #num 章　#title-zh]]
  v(-0.2em)
  block(below: 1.1em)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.25pt)[#title-en]
    #if en-hint != "" [
      #v(0.18em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 9.6pt, fill: luma(95))[#en-hint]
    ]
    #v(0.28em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
  if author != "" [
    #align(right)[
      #text(size: 10.4pt, fill: luma(65))[#author]
    ]
    #v(0.4em)
  ]
}

// ---------- 图 ----------
#let fig-block(num, title, body, note: "") = {
  block(width: 100%, breakable: false, above: 0.95em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, body)
    #v(0.45em)
    #align(center)[
      #block(width: 88%)[
        #set align(left)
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

// ---------- 表 ----------
#let tab-caption(num, title) = {
  align(center)[
    #block(width: 88%)[
      #set align(left)
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(40))
      表 #num　#title
    ]
  ]
}

#let tab-block(num, title, body, note: "") = {
  block(width: 100%, breakable: false, above: 0.95em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #tab-caption(num, title)
    #v(0.5em)
    #align(center, body)
    #if note != "" [
      #v(0.3em)
      #align(center)[
        #block(width: 88%)[
          #set align(left)
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(size: 8.8pt, fill: luma(75))
          #note
        ]
      ]
    ]
  ]
}

// ---------- 表格通用样式 ----------
#let book-table(columns, header, rows, align-map: none) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  set text(size: 9.0pt)
  table(
    columns: columns,
    stroke: none,
    inset: (x: 4pt, y: 3.2pt),
    align: if align-map != none { align-map } else { left + top },
    table.hline(stroke: 0.9pt),
    table.header(..header),
    table.hline(stroke: 0.45pt),
    ..rows,
    table.hline(stroke: 0.9pt),
  )
}

// ---------- 参考文献 ----------
#let refs-heading() = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true)[参考文献]
}

#let ref-entry(body) = {
  block(above: 0.24em, below: 0.24em, width: 100%)[
    #set par(first-line-indent: 0pt, hanging-indent: 1.6em, justify: true, leading: 0.72em)
    #set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.1pt)
    #body
  ]
}

// ---------- 正文主函数 ----------
#let book(body) = {
  set document(title: "变化世界中的全球治理", author: "Michael N. Barnett, Jon C.W. Pevehouse, Kal Raustiala（坟头草 译）")
  set page(
    paper: "a4",
    margin: (inside: 2.25cm, outside: 1.95cm, top: 2.2cm, bottom: 2.0cm),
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
    spacing: 0.86em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => block(above: 0.1em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 19.5pt, fill: accent)
    #it
  ]
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 12.6pt, fill: accent2)
    #it
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 11.1pt, fill: accent2, style: "italic")
    #it
  ]
  // 脚注：紧凑、不缩进
  show footnote.entry: it => block(above: 0.35em, below: 0.15em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
    #set text(size: 8.1pt, fill: luma(55))
    #it
  ]
  show footnote.entry: set text(size: 8.8pt)
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      let ht = if hs.len() > 0 { hs.last().body } else { [] }
      set text(font: ("Times New Roman", "Noto Sans SC", "Noto Serif SC"), size: 8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[变化世界中的全球治理],
        align(right)[#ht],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}
