#import "_b1_cover.typ": b1-cover
// ============================================================
//  《社会科学家的数据管理：从文件到数据库》中文译本 —— 版式
//  Data Management for Social Scientists: From Files to Databases
// ============================================================

#let accent = rgb("#153e5c")
#let accent2 = rgb("#2a6b8f")
#let ink-soft = luma(95)
#let rule-gray = luma(178)
#let code-bg = luma(247)

#let book-title = "社会科学家的数据管理：从文件到数据库"

// ---------- 封面 ----------
#let cover-page() = b1-cover(
  layout: "dark",
  motif: "database",
  bg: rgb("#1c3245"),
  bg2: rgb("#2a4860"),
  accent: rgb("#f0a04b"),
  paper: rgb("#f2f4f5"),
  ink: rgb("#14202a"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "SOCIAL DATA SCIENCE · 社会科学方法",
  title: "社会科学家的数据管理",
  subtitle: "从文件到数据库",
  orig: "Data Management for Social Scientists: From Files to Databases",
  authors: "Nils B. Weidmann　著",
  translator: "坟头草　译",
  source: "原著：Cambridge University Press，2023 · CC BY-NC 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 36pt,
  sub-size: 20pt,
  auth-size: 12.5pt,
  en-size: 9pt,
  motif-x: 112mm,
  motif-y: 158mm,
  motif-scale: 0.9,
)

// ---------- 扉页 ----------
#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(2.4cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 26pt, weight: "bold", fill: accent)[社会科学家的数据管理：从文件到数据库]
      #v(0.5em)
      #text(font: "Times New Roman", size: 14pt, fill: luma(70))[Data Management for Social Scientists: From Files to Databases]
      #v(1.6em)
      #text(size: 12.5pt)[Nils B. Weidmann　著]
      #v(0.45em)
      #text(size: 12.5pt)[坟头草　译]
      #v(2.2em)
      #block(width: 80%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.4pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.78em)
        #text(size: 9.4pt, fill: luma(70))[
          本书根据 Nils B. Weidmann 所著 *Data Management for Social Scientists: From Files to Databases*（Cambridge University Press，2023 年，ISBN 978-1-108-84567-0，DOI 10.1017/9781108990424）译出。原著以 CC BY-NC 4.0 许可开放获取，中译本依同一许可用于非商业的学习与研究。
        ]
      ]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[2026]
    ]
  ]
}

// ---------- 编扉页 ----------
#let part-page(num-zh, title-zh, title-en) = {
  pagebreak(weak: true)
  page(numbering: none, margin: (x: 2.4cm, y: 2.4cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #show heading.where(level: 1): set text(size: 24pt)
    #heading(level: 1, numbering: none, outlined: true, bookmarked: true)[#num-zh　#title-zh]
    #v(1.0em)
    #line(length: 42%, stroke: 1.1pt + accent2)
    #v(0.9em)
    #text(font: "Times New Roman", size: 14pt, fill: luma(85))[#title-en]
    #v(1fr)
  ]
}

// ---------- 章标题 ----------
#let chapter-head(num, title-zh, title-en) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第 #num 章　#title-zh]
  v(-0.25em)
  block(below: 1.1em)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.3pt)[#title-en]
    #v(0.25em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
}

#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true)[#title]
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: false)[#title]

// ---------- 参考文献条目 ----------
#let ref-item(n, body) = {
  block(above: 0.32em, below: 0.32em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
    #set text(size: 9.1pt)
    #grid(columns: (2.0em, 1fr), column-gutter: 0.2em,
      text(fill: accent2, weight: "bold")[#n.],
      body)
  ]
}

// ---------- 索引入口 ----------
#let idxterm(term, pages) = {
  block(above: 0.18em, below: 0.18em, width: 100%)[
    #set par(first-line-indent: 0pt, leading: 0.7em)
    #set text(size: 8.8pt)
    #grid(columns: (auto, 1fr), column-gutter: 0.35em,
      term,
      text(fill: luma(110))[#pages])
  ]
}

// ---------- 代码块 ----------
#let code-block(body, caption: none) = {
  block(width: 100%, breakable: true, above: 0.75em, below: 0.75em, fill: code-bg,
    stroke: (left: 2pt + luma(195)), inset: (left: 9pt, right: 7pt, top: 6pt, bottom: 6pt), radius: 1pt)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.5em)
    #set text(font: ("Consolas", "DejaVu Sans Mono", "Noto Sans SC"), size: 8.3pt)
    #raw(body, block: false, lang: "text")
  ]
}

// ---------- 图 ----------
#let fig-box(num, content, caption) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.9em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, content)
    #v(0.4em)
    #block(width: 88%, inset: (x: 0pt))[
      #set align(left)
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.1pt)
      #text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", size: 8.8pt)[图 #num]　#caption
    ]
  ]
}

// ---------- 提示框 ----------
#let keybox(title, body) = {
  block(width: 100%, breakable: true, fill: rgb("#f3f7fa"), stroke: (left: 2.4pt + accent2),
    inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt), radius: 2pt, above: 0.8em, below: 0.8em)[
    #set par(first-line-indent: 1.8em, justify: true, leading: 0.82em, spacing: 0.7em)
    #text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", size: 9.8pt, fill: accent2)[#title]
    #v(0.15em)
    #body
  ]
}

// ---------- 正文主函数 ----------
#let book(body) = {
  set document(title: "社会科学家的数据管理：从文件到数据库", author: "Nils B. Weidmann（坟头草 译）")
  set page(
    paper: "a4",
    margin: (inside: 2.2cm, outside: 1.95cm, top: 2.25cm, bottom: 2.05cm),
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
    spacing: 0.92em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => block(above: 0.2em, below: 1.0em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 19pt, fill: accent, it)
  ]
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.6em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent2, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it)
  ]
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
        align(left)[社会科学家的数据管理：从文件到数据库],
        align(right)[#ht],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

// ---------- 目录页 ----------
#let toc-page() = {
  page(numbering: "i")[
    #counter(page).update(1)
    #set par(first-line-indent: 0pt)
    #set text(size: 10pt)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 21pt, weight: "bold", fill: accent)[目　录]
    ]
    #v(0.6em)
    #outline(title: none, depth: 2, indent: 1.2em)
  ]
}
