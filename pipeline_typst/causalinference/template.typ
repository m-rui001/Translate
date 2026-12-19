// ============================================================
//  《因果推断：如果》中文译本 —— 版式与自定义组件
//  Causal Inference: What If (Hernán & Robins)
// ============================================================

#let accent = rgb("#153e5c")
#let accent2 = rgb("#2a6b8f")
#let accent3 = rgb("#8a4b2a")
#let ink-soft = luma(95)
#let rule-gray = luma(178)
#let box-bg = luma(248)
#let note-bg = luma(250)

#let book-title = "因果推断：如果"

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(4.6cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 13pt, fill: accent2, tracking: 3pt)[CAUSAL INFERENCE]
      #v(0.5em)
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 40pt, weight: "bold", fill: accent)[因果推断：如果]
      #v(0.9em)
      #line(length: 36%, stroke: 1.3pt + accent2)
      #v(0.9em)
      #text(font: "Times New Roman", size: 19pt, fill: luma(60))[Causal Inference: What If]
    ]
    #v(5.4em)
    #align(center)[
      #text(size: 13.5pt, fill: luma(45))[Miguel A. Hernán　·　James M. Robins　著]
      #v(0.7em)
      #text(size: 13pt, fill: luma(70))[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[Chapman & Hall/CRC　·　2026 在线版]
      #v(0.25em)
      #text(size: 9pt, fill: luma(110))[中文译本仅供学习交流]
    ]
  ]
}

// ---------- 扉页 ----------
#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(2.6cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 27pt, weight: "bold", fill: accent)[因果推断：如果]
      #v(0.5em)
      #text(font: "Times New Roman", size: 15pt, fill: luma(70))[Causal Inference: What If]
      #v(1.6em)
      #text(size: 12.5pt)[Miguel A. Hernán　James M. Robins　著]
      #v(0.45em)
      #text(size: 12.5pt)[坟头草　译]
      #v(2.4em)
      #block(width: 78%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.4pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.8em)
        #text(size: 9.5pt, fill: luma(70))[
          本书根据 Miguel A. Hernán 与 James M. Robins 所著 *Causal Inference: What If*（2026 年 8 月在线版）译出。
          原书由 Chapman & Hall/CRC 于 2020 年出版，作者保留全部权利。中译本用于学习与研究交流。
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

#let section-head(text) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true)[#text]
}

// ---------- 要点 / 技术要点方框 ----------
#let point-box(kind, num, body) = {
  let is-tech = kind == "技术要点"
  let c1 = if is-tech { rgb("#eef3f7") } else { rgb("#f3f7f2") }
  let c2 = if is-tech { accent2 } else { rgb("#3b6e4c") }
  block(
    width: 100%,
    breakable: true,
    fill: c1,
    stroke: (left: 2.4pt + c2),
    inset: (left: 12pt, right: 11pt, top: 8pt, bottom: 8pt),
    radius: 2pt,
    above: 0.9em,
    below: 0.9em,
  )[
    #set par(first-line-indent: 1.6em, justify: true, leading: 0.8em, spacing: 0.75em)
    #align(center)[
      #set par(first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), weight: "bold", size: 9.6pt, fill: c2)[#kind #num]
    ]
    #v(0.25em)
    #body
  ]
}

// ---------- 边注 ----------
#let note-box(body) = {
  block(
    width: 100%,
    breakable: true,
    fill: note-bg,
    stroke: (left: 1.2pt + luma(175)),
    inset: (left: 9pt, right: 8pt, top: 5pt, bottom: 5pt),
    radius: 1pt,
    above: 0.6em,
    below: 0.7em,
  )[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.75em, spacing: 0.4em)
    #set text(size: 8.8pt, fill: luma(62))
    #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 8.2pt, fill: accent2, weight: "bold")[边注　]
    #body
  ]
}

// ---------- 图 ----------
#let fig-box(num, img) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.9em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, img)
    #v(0.35em)
    #align(center)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 9pt, fill: luma(55))[图 #num]
    ]
  ]
}

// ---------- 表 ----------
#let tab-box(num, img) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.9em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #set par(first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 9pt, fill: luma(55))[表 #num]
    ]
    #v(0.3em)
    #align(center, img)
  ]
}

// ---------- 公式图片 ----------
#let eq-box(img) = {
  block(width: 100%, breakable: false, above: 0.65em, below: 0.65em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, img)
  ]
}

// ---------- 参考文献条目 ----------
#let ref-item(n, body) = {
  block(above: 0.35em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
    #set text(size: 9.1pt)
    #grid(columns: (2.2em, 1fr), column-gutter: 0.2em,
      text(fill: accent2, weight: "bold")[#n.],
      body)
  ]
}

// ---------- 正文主函数 ----------
#let book(body) = {
  set document(title: "因果推断：如果", author: "Miguel A. Hernán, James M. Robins（坟头草 译）")
  set page(
    paper: "a4",
    margin: (inside: 2.25cm, outside: 1.95cm, top: 2.25cm, bottom: 2.05cm),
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
    spacing: 0.96em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading.where(level: 1): it => block(above: 0.2em, below: 1.1em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 20pt, fill: accent, it)
  ]
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.62em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.4pt, fill: accent2, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  // 页眉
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
        align(left)[因果推断：如果],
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
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent)[目　录]
    ]
    #v(0.6em)
    #outline(title: none, depth: 2, indent: 1.2em)
  ]
}
