// ============================================================
//  《音乐体验与技能的心理视角：西巴尔干与西欧研究》
//  Psychological Perspectives on Musical Experiences and Skills:
//  Research in the Western Balkans and Western Europe
//  Eds. Blanka Bogunović, Renee Timmers & Sanela Nikolić (OBP, 2024)
// ============================================================

#let accent = rgb("#1f5f8b")
#let accent2 = rgb("#277db0")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let head-font = ("Times New Roman", "Noto Sans SC", "Microsoft YaHei")
#let body-font = ("Times New Roman", "Noto Serif SC", "SimSun")

#let book-title = "音乐体验与技能的心理视角"
#let book-subtitle = "西巴尔干与西欧研究"
#let book-title-full = "音乐体验与技能的心理视角：西巴尔干与西欧研究"
#let book-en = "Psychological Perspectives on Musical Experiences and Skills: Research in the Western Balkans and Western Europe"
#let book-editors = "Blanka Bogunović、Renee Timmers、Sanela Nikolić"
#let book-translator = "坟头草"

// 图块：图片 + 中文图注（88% 宽、左对齐两端对齐、0.72em 行距）
#let fig-block(img, caption, width: 100%, capw: 88%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, img)
    #if caption != none and caption != "" [
      #v(0.45em)
      #align(center)[
        #block(width: capw)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(size: 9.2pt, fill: luma(45))
          #caption
        ]
      ]
    ]
  ]
}

// 多面板图块：整组同页
#let fig-multi(imgs, caption, cols: 1, widths: none, capw: 88%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #if cols == 1 [
      #for im in imgs [ #align(center, im); #v(0.35em) ]
    ] else [
      #grid(columns: (1fr,) * cols, column-gutter: 10pt, row-gutter: 8pt, align: center + bottom, ..imgs)
    ]
    #if caption != none and caption != "" [
      #v(0.45em)
      #align(center)[
        #block(width: capw)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(size: 9.2pt, fill: luma(45))
          #caption
        ]
      ]
    ]
  ]
}

// CeTZ 图块
#let cetz-fig(drawing, caption, capw: 88%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, drawing)
    #if caption != none and caption != "" [
      #v(0.45em)
      #align(center)[
        #block(width: capw)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(size: 9.2pt, fill: luma(45))
          #caption
        ]
      ]
    ]
  ]
}

// 表格块：中文表题在上 + grid/table
#let tbl-block(caption, body, capw: 88%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #if caption != none and caption != "" [
      #align(center)[
        #block(width: capw)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(font: head-font, size: 9.4pt, weight: "bold", fill: luma(40))
          #caption
        ]
      ]
      #v(0.4em)
    ]
    #align(center, body)
  ]
}

// 长表（可跨页，带 table.header）
#let tbl-long(caption, body, capw: 88%) = {
  block(width: 100%, breakable: true, above: 0.9em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #if caption != none and caption != "" [
      #align(center)[
        #block(width: capw)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(font: head-font, size: 9.4pt, weight: "bold", fill: luma(40))
          #caption
        ]
      ]
      #v(0.4em)
    ]
    #align(center, body)
  ]
}

// 表格注释
#let tnote(body) = block(width: 88%, above: 0.45em, below: 0.2em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.6pt, fill: luma(55))
  #body
]

// 两列列表：自动编号/标记 + 内容
#let item-list(items) = {
  block(above: 0.5em, below: 0.6em)[
    #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.5em, justify: true)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.5em,
      row-gutter: 0.42em,
      align: (right + top, left + top),
      ..items.flatten(),
    )
  ]
}

// 无序列表用 •；有序列表传入 ("1.", "2.", ...) 或 ("（1）", ...)
#let bullets(items) = item-list(items.map((it, i) => ("•", it)).flatten())

// 参考文献条目：悬挂两列 grid
#let ref-entry(body) = {
  block(above: 1.0em, below: 0.9em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.45em,
      align: (left + top, left + top),
      [],
      [#set text(size: 9.3pt); #body],
    )
  ]
}

#let refs-section(body) = {
  block(above: 0.6em, below: 0.6em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #body
  ]
}

// 章标题（单行纯文本，进入目录与书签）
#let chapter-heading(num, title) = {
  heading(level: 1)[第 #num 章　#title]
}

// 部分扉页（进入目录）
#let part-heading(num, title) = {
  heading(level: 1, numbering: none)[#("第" + num + "部分　")#title]
}

// 引用块
#let quote-block(body) = block(
  width: 92%,
  inset: (left: 1.1em, right: 1.1em, top: 0.35em, bottom: 0.35em),
  stroke: (left: 2pt + accent2),
  above: 0.7em,
  below: 0.7em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.6pt)
  #body
]

#let book(body) = {
  set document(title: book-title-full, author: book-editors, keywords: ("音乐心理学", "西巴尔干", "音乐体验", "音乐技能"))
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.15cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: body-font,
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
  set heading(numbering: none, outlined: true, bookmarked: true)
  show heading: set text(font: head-font, weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.6pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.8pt, fill: accent2, it)
  ]
  set math.equation(numbering: none)
  set figure(numbering: none)
  show figure.caption: it => it.body
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.4pt)
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: ink-soft)
      if hs.len() > 0 {
        grid(
          columns: (1fr, auto),
          align(left)[音乐体验与技能的心理视角],
          align(right)[#hs.last().body],
        )
      } else {
        grid(columns: (1fr, auto), align(left)[音乐体验与技能的心理视角], align(right)[])
      }
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(4.4cm)
    #text(font: head-font, size: 11.5pt, fill: accent2, tracking: 1.8pt)[心理 · 音乐 · 跨文化]
    #v(0.4em)
    #text(font: head-font, size: 30pt, weight: "bold", fill: accent)[音乐体验与技能的心理视角]
    #v(0.35em)
    #text(font: head-font, size: 18pt, weight: "bold", fill: accent2)[西巴尔干与西欧研究]
    #v(1.05em)
    #line(length: 42%, stroke: 1.2pt + accent2)
    #v(1.05em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 12.5pt, fill: luma(60))[Psychological Perspectives on Musical Experiences and Skills]
    #v(0.3em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, fill: luma(70))[Research in the Western Balkans and Western Europe]
    #v(3.4em)
    #text(size: 12pt, fill: luma(55))[Blanka Bogunović　·　Renee Timmers　·　Sanela Nikolić　编]
    #v(0.55em)
    #text(size: 12pt, fill: luma(55))[坟头草　译]
    #v(1fr)
    #text(size: 9pt, fill: luma(105))[Open Book Publishers, 2024 / CC BY-NC 4.0]
    #v(0.25em)
    #text(size: 9pt, fill: luma(105))[译文仅供学习交流，保留原著署名]
  ]
}

#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(3.0cm)
    #align(center)[
      #text(font: head-font, size: 22pt, weight: "bold", fill: accent)[音乐体验与技能的心理视角]
      #v(0.35em)
      #text(font: head-font, size: 14pt, weight: "bold", fill: accent2)[西巴尔干与西欧研究]
      #v(0.85em)
      #text(size: 10.5pt, fill: luma(80))[Psychological Perspectives on Musical Experiences and Skills: Research in the Western Balkans and Western Europe]
      #v(2.0em)
      #text(size: 11pt)[Blanka Bogunović　·　Renee Timmers　·　Sanela Nikolić　编]
      #v(0.5em)
      #text(size: 11pt)[坟头草　译]
    ]
    #v(1.5cm)
    #pad(left: 1.2cm, right: 1.2cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.5pt, fill: luma(70))[
        本书据 Blanka Bogunović、Renee Timmers 与 Sanela Nikolić 所编 *Psychological Perspectives on Musical Experiences and Skills: Research in the Western Balkans and Western Europe*（Open Book Publishers，2024；开放获取版 #link("https://doi.org/10.11647/OBP.0389")[doi.org/10.11647/OBP.0389]）译出。原著以 CC BY-NC 4.0 许可发布。
        全书汇集西巴尔干与西欧音乐心理学研究者的实证研究、理论综述与实践反思，涵盖音乐审美与情感体验、语境中的音乐聆听、表演与实践中的音乐认知，以及音乐家的动机、人格、记忆、表演焦虑与身心健康等主题。译文力求忠实原文，术语与表述以中文心理学、音乐学惯用法为准；疏漏之处敬请读者指正。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}
