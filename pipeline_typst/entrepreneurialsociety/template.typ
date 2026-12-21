// ============================================================
//  《创业型社会：欧盟改革战略》中文译本 —— 统一版式与组件
//  The Entrepreneurial Society: A Reform Strategy for the European Union
//  Niklas Elert, Magnus Henrekson, Mark Sanders
//  Springer, International Studies in Entrepreneurship 98, 2019
//  开放获取：CC BY 4.0
// ============================================================

#let accent = rgb("#1b4d3e")
#let accent2 = rgb("#2e6f5b")
#let accent3 = rgb("#8a5a2b")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let note-bg = luma(248)

#let book-title = "创业型社会：欧盟改革战略"
#let book-title-short = "创业型社会"

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(3.4cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 11.5pt, fill: accent2, tracking: 2.2pt)[THE ENTREPRENEURIAL SOCIETY]
      #v(0.5em)
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, fill: luma(90), tracking: 0.8pt)[A REFORM STRATEGY FOR THE EUROPEAN UNION]
      #v(1.0em)
      #line(length: 30%, stroke: 1.2pt + accent2)
      #v(1.0em)
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 42pt, weight: "bold", fill: accent)[创业型社会]
      #v(0.55em)
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 22pt, weight: "bold", fill: accent2)[欧盟改革战略]
    ]
    #v(4.2em)
    #align(center)[
      #text(size: 13pt, fill: luma(45))[尼克拉斯·埃勒特　马格努斯·亨雷克松　马克·桑德斯　著]
      #v(0.55em)
      #text(font: "Times New Roman", size: 11.5pt, fill: luma(75))[Niklas Elert, Magnus Henrekson and Mark Sanders]
      #v(1.2em)
      #text(size: 12.5pt, fill: luma(70))[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9.5pt, fill: luma(110))[施普林格出版社　2019]
      #v(0.3em)
      #text(size: 9pt, fill: luma(115))[国际创业研究丛书　第 98 卷]
    ]
  ]
}

// ---------- 扉页 ----------
#let title-page() = {
  page(header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.4cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 27pt, weight: "bold", fill: accent)[创业型社会：欧盟改革战略]
      #v(0.6em)
      #text(font: "Times New Roman", size: 14pt, fill: luma(70))[The Entrepreneurial Society: A Reform Strategy for the European Union]
      #v(1.8em)
      #text(size: 12.5pt)[尼克拉斯·埃勒特　马格努斯·亨雷克松　马克·桑德斯　著]
      #v(0.45em)
      #text(size: 12.5pt)[坟头草　译]
      #v(2.2em)
      #block(width: 80%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.4pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.8em, justify: true)
        #text(size: 9.4pt, fill: luma(65))[
          本书根据 Niklas Elert、Magnus Henrekson 与 Mark Sanders 合著之 *The Entrepreneurial Society: A Reform Strategy for the European Union*（Springer，2019 年，International Studies in Entrepreneurship 第 98 卷）译出。
          原书为开放获取出版物，以知识共享署名 4.0 国际许可协议（CC BY 4.0）发布。中文译本仅供学习与研究交流。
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
    #block(width: 82%, inset: (left: 10pt), stroke: (left: 0.8pt + rule-gray))[
      #set text(size: 8.7pt, fill: luma(55))
      *The Entrepreneurial Society: A Reform Strategy for the European Union*
      \ Niklas Elert, Magnus Henrekson and Mark Sanders
      \ International Studies in Entrepreneurship, Volume 98
      \ Springer-Verlag GmbH, DE, 2019
      \ ISSN 1572-1922 · ISSN 2197-5884 (electronic)
      \ ISBN 978-3-662-59585-5 · ISBN 978-3-662-59586-2 (eBook)
      \ https://doi.org/10.1007/978-3-662-59586-2
      \ © The Editor(s) (if applicable) and The Author(s) 2019
      \ Open Access: licensed under the Creative Commons Attribution 4.0 International License (CC BY 4.0), http://creativecommons.org/licenses/by/4.0/
      #v(0.8em)
      中文译本：*创业型社会：欧盟改革战略*，坟头草 译，2026 年。
      \ 译稿依据施普林格 2019 年开放获取版译出；书中引文、注释与参考文献保留原书体例，专有名词首次出现时附原文。译文仅供学习与研究交流。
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

// ---------- 前置页（无编号页眉） ----------
#let front-page(title, body) = {
  page(header: none)[
    #set par(first-line-indent: 0pt)
    #align(center)[
      #heading(level: 1, numbering: none, outlined: true, bookmarked: true)[#title]
    ]
    #v(0.45em)
    #line(length: 24%, stroke: 0.8pt + accent2)
    #v(1.0em)
    #set par(first-line-indent: (amount: 2em, all: true), justify: true, leading: 0.82em, spacing: 0.70em)
    #body
  ]
}

// ---------- 章标题（目录中只保留单行标题） ----------
#let chapter-head(num, title-zh, title-en) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[#if num == "附录" [附录　#title-zh] else if num == "参考文献" [#title-zh] else [第 #num 章　#title-zh]]
  v(-0.15em)
  block(below: 1.1em)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.25pt)[#title-en]
    #v(0.28em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
}

// ---------- 图块（图注 88% 宽、两端对齐、0.72em） ----------
#let fig-block(num, title, body, note: "") = {
  block(width: 100%, breakable: false, above: 0.95em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, body)
    #v(0.42em)
    #align(center)[
      #block(width: 88%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.42em)
        #set text(size: 9.2pt, fill: luma(45))
        图 #num　#title
        #if note != "" [
          #v(0.15em)
          #set text(size: 8.7pt, fill: luma(75))
          #note
        ]
      ]
    ]
  ]
}

// ---------- 表题与表块 ----------
#let tab-caption(num, title) = {
  align(center)[
    #block(width: 90%)[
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
    #v(0.45em)
    #align(center, body)
    #if note != "" [
      #v(0.28em)
      #align(center)[
        #block(width: 90%)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
          #set text(size: 8.5pt, fill: luma(75))
          #note
        ]
      ]
    ]
  ]
}

// ---------- 通用数据表 ----------
#let data-table(columns, header, rows, size: 8.9pt, align-map: none, inset-y: 2.6pt) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.3em)
  set text(size: size)
  block(width: 100%, table(
    columns: columns,
    stroke: none,
    inset: (x: 3.5pt, y: inset-y),
    align: if align-map != none { align-map } else { left + top },
    table.hline(stroke: 0.9pt),
    table.header(..header),
    table.hline(stroke: 0.45pt),
    ..rows.flatten(),
    table.hline(stroke: 0.9pt),
  ))
}

// ---------- 提案汇总表（编号/原则/政策领域/提案/政策层级） ----------
#let sum-table(rows) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.28em)
  set text(size: 8.4pt)
  table(
    columns: (1.7em, 5.3em, 6.3em, 1fr, 5.6em),
    stroke: none,
    inset: (x: 3.2pt, y: 2.9pt),
    align: (center + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.9pt),
    table.header([*编号*], [*原则*], [*政策领域*], [*提案*], [*政策层级*#super[a]]),
    table.hline(stroke: 0.45pt),
    ..rows.flatten(),
    table.hline(stroke: 0.9pt),
  )
}

// ---------- 提案框 ----------
#let proposal(num, body) = {
  block(width: 100%, breakable: false, above: 0.8em, below: 0.85em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.5em)
    #set text(size: 9.7pt)
    #block(width: 100%, fill: note-bg, stroke: (left: 2.2pt + accent2), inset: (left: 10pt, right: 9pt, y: 7pt))[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 9.2pt, weight: "bold", fill: accent)[提案 #num]
      #h(0.5em)
      #body
    ]
  ]
}

// ---------- 开放获取声明 ----------
#let open-access() = {
  block(width: 100%, above: 1.2em, below: 0.4em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.42em)
    #set text(size: 8.3pt, fill: luma(85))
    #line(length: 100%, stroke: 0.4pt + rule-gray)
    #v(0.35em)
    *开放获取声明*　本章依据知识共享署名 4.0 国际许可协议（CC BY 4.0，http://creativecommons.org/licenses/by/4.0/）授权，允许以任何媒介或格式共享、改编、分发和复制，只要适当署名原作者与来源、提供许可证链接并说明是否作过修改。本章中的图像或其他第三方材料均包含在本章的知识共享许可之内，除非在材料致谢中另有说明；若材料未包含在本章许可之内而拟议使用超出许可范围，须另行取得版权持有者许可。
  ]
}

// ---------- 参考文献 ----------
#let refs-heading() = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[参考文献]
}

#let ref-entry(body) = {
  block(above: 0.22em, below: 0.22em, width: 100%)[
    #set par(first-line-indent: 0pt, hanging-indent: 1.5em, justify: true, leading: 0.72em)
    #set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt)
    #body
  ]
}

// ---------- 列表项 ----------
#let item-list(items) = {
  set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.55em)
  for (n, body) in items.enumerate() {
    grid(
      columns: (auto, 1fr),
      column-gutter: 0.55em,
      align: (right + top, left + top),
      [#(n + 1).],
      body,
    )
    v(0.28em)
  }
}

// ---------- 正文主函数 ----------
#let book(body) = {
  set document(title: "创业型社会：欧盟改革战略", author: "Niklas Elert, Magnus Henrekson, Mark Sanders（坟头草 译）")
  set page(
    paper: "a4",
    margin: (inside: 2.25cm, outside: 1.95cm, top: 2.15cm, bottom: 2.0cm),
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
    spacing: 0.82em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold")
  show heading.where(level: 1): it => block(above: 0.1em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 19.5pt, fill: accent)
    #it
  ]
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 12.8pt, fill: accent2)
    #it
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 11.1pt, fill: accent2)
    #it
  ]
  // 脚注
  show footnote.entry: it => block(above: 0.32em, below: 0.12em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.71em, spacing: 0.32em)
    #set text(size: 8.0pt, fill: luma(55))
    #it
  ]
  show footnote: set text(size: 8.7pt)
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
        align(left)[创业型社会：欧盟改革战略],
        align(right)[#ht],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}
