// ============================================================
//  《解锁人工智能：从理论到应用》中文译本 —— 版式与组件
//  Christopher Mutschler, Christian Münzenmayer, Norman Uhlmann,
//  Alexander Martin (eds.), Springer 2024, CC BY 4.0
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#163b5c")
#let accent2 = rgb("#2d6a94")
#let accent-soft = rgb("#edf3f8")
#let gold = rgb("#d7a642")
#let ink-soft = luma(92)
#let rule-gray = luma(172)
#let figroot = "figures/"

#let book-mark = state("book-main", false)
#let mainmatter() = book-mark.update(true)

#let book(body) = {
  set document(title: "解锁人工智能：从理论到应用", author: "Christopher Mutschler 等编；坟头草 译")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.15cm, bottom: 1.9cm),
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

  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, leading: 0.85em)

  // 一级标题：章 / 部分
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 0.85em, below: 1.15em, breakable: false)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, fill: accent, it.body)
      #v(0.30em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 二级标题
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it.body)
  ]
  // 三级标题
  show heading.where(level: 3): it => block(above: 0.92em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.78em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: accent2, weight: "bold", it.body)
  ]

  // 页眉
  set page(header: context {
    if book-mark.get() {
      let p = counter(page).get().first()
      if p > 1 {
        let chs = query(heading.where(level: 1).before(here()))
        let name = if chs.len() > 0 { chs.last().body } else { [解锁人工智能：从理论到应用] }
        set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.8pt, fill: ink-soft)
        grid(
          columns: (1fr, auto),
          align(left)[解锁人工智能：从理论到应用],
          align(right)[#name],
        )
        v(-3pt)
        line(length: 100%, stroke: 0.4pt + rule-gray)
      }
    }
  })

  // 表格统一样式
  show table: set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.35em)
  show table: set text(size: 8.9pt)
  show table: set align(horizon)

  body
}

// ---------- 封面 ----------
#let cover() = page(margin: 0pt, header: none, footer: none, numbering: none)[
  #rect(width: 100%, height: 100%, fill: accent)[
    #place(top + left, dx: 0pt, dy: 0pt)[
      #rect(width: 100%, height: 0.55cm, fill: gold)
    ]
    #place(top + left, dx: 1.5cm, dy: 1.35cm)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, fill: rgb("#cfe0ee"), tracking: 0.08em)[
        UNLOCKING ARTIFICIAL INTELLIGENCE
      ]
    ]
    #place(top + center, dx: 0pt, dy: 5.1cm)[
      #block(width: 15.8cm)[
        #set align(left)
        #set par(first-line-indent: 0pt, leading: 0.95em, spacing: 1.25em)
        #text(font: ("Noto Sans SC", "Times New Roman"), size: 36pt, weight: "bold", fill: white)[解锁人工智能]
        #v(0.18cm)
        #line(length: 4.4cm, stroke: 2.2pt + gold)
        #v(0.30cm)
        #text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, fill: rgb("#e8f0f7"))[从理论到应用]
      ]
    ]
    #place(top + center, dx: 0pt, dy: 11.2cm)[
      #block(width: 15.8cm)[
        #set align(left)
        #set par(first-line-indent: 0pt, leading: 0.95em, spacing: 0.65em)
        #text(size: 12.5pt, fill: rgb("#d8e4ef"))[
          Christopher Mutschler · Christian Münzenmayer
          #linebreak()
          Norman Uhlmann · Alexander Martin　编
        ]
        #v(0.2cm)
        #text(size: 10.5pt, fill: rgb("#b9cede"))[中文译本 · 坟头草 译]
      ]
    ]
    #place(bottom + left, dx: 1.5cm, dy: -1.55cm)[
      #block(width: 15.8cm)[
        #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.4em)
        #line(length: 100%, stroke: 0.6pt + rgb("#6d8aa3"))
        #v(0.22cm)
        #text(size: 8.8pt, fill: rgb("#c4d5e3"))[
          原书由 Springer Nature 出版，2024 年 · 开放获取（CC BY 4.0）
          #linebreak()
          据 Springer 2024 年版 *Unlocking Artificial Intelligence: From Theory to Applications* 译出
        ]
      ]
    ]
  ]
]

// ---------- 前置部分标题 ----------
#let fronthead(title) = heading(level: 1, outlined: true, bookmarked: true, title)

// ---------- 部标题 ----------
#let parthead(num, title) = heading(level: 1, outlined: true, bookmarked: true)[#num　#title]

// ---------- 章标题及作者、摘要 ----------
#let chapterhead(num, title, authors, abstract: none, keywords: none) = {
  heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
  block(width: 100%, above: 0.15em, below: 0.95em, breakable: false)[
    #set par(first-line-indent: 0pt, leading: 0.76em, spacing: 0.4em)
    #set align(left)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 9.6pt, fill: luma(72), authors)
    #if abstract != none [
      #v(0.55em)
      #block(width: 92%, inset: (left: 0.9em, right: 0.6em), stroke: (left: 1.6pt + accent2))[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.45em)
        #set text(size: 9.3pt)
        #text(weight: "bold", fill: accent)[摘　要　]#abstract
      ]
    ]
    #if keywords != none [
      #v(0.45em)
      #block(width: 92%, inset: (left: 0.9em, right: 0.6em))[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
        #set text(size: 9.2pt, fill: luma(58))
        #text(weight: "bold", fill: accent)[关键词：]#keywords
      ]
    ]
  ]
}

// ---------- 节标题（单行纯文本进目录） ----------
#let sec(num, title) = heading(level: 2, outlined: true, bookmarked: true)[#num　#title]
#let subsec(num, title) = heading(level: 3, outlined: true, bookmarked: true)[#num　#title]
#let subsubsec(num, title) = heading(level: 4, outlined: true, bookmarked: false)[#num　#title]

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.55em,
  breakable: false,
)[
  #grid(
    columns: (1fr, 3.1em),
    align(center + horizon)[#body],
    align(right + horizon, text(size: 9pt, fill: ink-soft)[(#num)]),
  )
]

// ---------- 图：裁切原图 ----------
#let figimg(num, body, file, width: auto, maxh: 19.5cm) = block(
  width: 100%,
  above: 0.85em,
  below: 0.8em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[
    #image(figroot + file, width: if width == auto { 86% } else { width })
  ]
  #v(0.28em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(65))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 图：CeTZ 重绘 ----------
#let figc(num, body, graphic, width: 88%) = block(
  width: 100%,
  above: 0.85em,
  below: 0.8em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#block(width: width, graphic)]
  #v(0.22em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(65))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 表题 ----------
#let tabcap(num, body) = block(
  width: 100%,
  above: 0.85em,
  below: 0.35em,
  breakable: false,
  sticky: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(65))[#text(weight: "bold", fill: accent)[表 #num]　#body]
  ]
]

// 表头 / 数据单元格
#let th(body) = table.cell(fill: accent-soft, inset: 4.2pt, align: center + horizon)[
  #text(weight: "bold", fill: accent, body)
]
#let td(body) = table.cell(inset: 4pt)[#body]
#let tdc(body) = table.cell(inset: 4pt, align: center + horizon)[#body]

#let tabnote(body) = block(
  width: 100%,
  above: 0.32em,
  below: 0.8em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.2pt, fill: luma(72), body)
  ]
]

// ---------- 参考文献 ----------
#let refhead() = heading(level: 2, outlined: true, bookmarked: true)[参考文献]
#let refs(items) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  for (num, body) in items {
    block(width: 100%, above: 0.26em, below: 0.26em, breakable: true)[
      #set text(size: 9.1pt)
      #grid(
        columns: (2.0em, 1fr),
        column-gutter: 0.42em,
        align: (right + top, left + top),
        [#text(fill: accent)[[#num]]],
        [#body],
      )
    ]
  }
}

// ---------- 列表 ----------
#let numlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
  for (i, it) in items.pos().enumerate() {
    grid(
      columns: (1.5em, 1fr),
      column-gutter: 0.35em,
      align: (right + top, left + top),
      text(fill: accent)[#(i + 1).],
      it,
    )
  }
}

#let bulletlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
  for it in items.pos() {
    grid(
      columns: (0.95em, 1fr),
      column-gutter: 0.32em,
      align: (center + top, left + top),
      text(fill: accent)[•],
      it,
    )
  }
}

#let notebox(body) = block(
  width: 100%,
  inset: (x: 0.8em, y: 0.55em),
  above: 0.7em,
  below: 0.7em,
  fill: accent-soft,
  radius: 2pt,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.2pt)
  #body
]
