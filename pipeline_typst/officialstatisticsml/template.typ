// ============================================================
//  《官方统计中的机器学习：基础与进展》中文译本 —— 版式与自定义组件
//  Foundations and Advances of Machine Learning in Official Statistics
//  Florian Dumpert (ed.), Springer, 2025
// ============================================================

#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#173a5e")
#let accent2 = rgb("#2b6a94")
#let accent3 = rgb("#8a4b2a")
#let ink-soft = luma(92)
#let rule-gray = luma(178)
#let box-bg = luma(248)
#let note-bg = luma(250)

#let book-title = "官方统计中的机器学习：基础与进展"

// ---------- 封面 ----------
#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm), header: none)[
    #set par(first-line-indent: 0pt, justify: false)
    #v(4.0cm)
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 11pt, fill: accent2, tracking: 2pt)[SOCIETY, ENVIRONMENT AND STATISTICS]
      #v(1.2em)
      #text(font: ("Times New Roman", "Noto Sans SC", "Microsoft YaHei"), size: 21pt, fill: accent2, tracking: 1pt)[官方统计中的]
      #v(0.35em)
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 31pt, weight: "bold", fill: accent)[机器学习：基础与进展]
      #v(1.0em)
      #line(length: 40%, stroke: 1.2pt + accent2)
      #v(0.9em)
      #text(font: "Times New Roman", size: 15pt, fill: luma(60))[Foundations and Advances of Machine Learning in Official Statistics]
    ]
    #v(3.6em)
    #align(center)[
      #text(size: 12.5pt, fill: luma(45))[Florian Dumpert　编]
      #v(0.55em)
      #text(size: 12pt, fill: luma(70))[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[Springer　·　2025]
      #v(0.25em)
      #text(size: 9pt, fill: luma(110))[Society, Environment and Statistics]
    ]
  ]
}

// ---------- 扉页 ----------
#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.8cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 25pt, weight: "bold", fill: accent)[官方统计中的机器学习：基础与进展]
      #v(0.55em)
      #text(font: "Times New Roman", size: 14pt, fill: luma(70))[Foundations and Advances of Machine Learning in Official Statistics]
      #v(1.6em)
      #text(size: 12.5pt)[Florian Dumpert　编]
      #v(0.45em)
      #text(size: 12.5pt)[坟头草　译]
      #v(2.2em)
      #block(width: 80%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.4pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.8em)
        #text(size: 9.5pt, fill: luma(70))[
          本书据 Florian Dumpert 编 *Foundations and Advances of Machine Learning in Official Statistics*（Springer，2025，Society, Environment and Statistics 丛书）译出。
          原书为开放获取出版物，以知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（CC BY-NC-ND 4.0）发布，DOI：10.1007/978-3-032-10004-7。
          译文仅供学习与研究交流，保留原著署名。
        ]
      ]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版　·　2026]
    ]
  ]
}

// ---------- 编扉页 ----------
#let part-page(num-zh, title-zh, title-en) = {
  pagebreak(weak: true)
  page(numbering: none, header: none, margin: (x: 2.4cm, y: 2.4cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(4.2cm)
    #heading(level: 1, numbering: none, outlined: true, bookmarked: true)[#num-zh　#title-zh]
    #v(0.4em)
    #line(length: 42%, stroke: 1.1pt + accent2)
    #v(0.8em)
    #text(font: "Times New Roman", size: 14pt, fill: luma(85))[#title-en]
  ]
}

// ---------- 章标题（单行纯文本，进目录/书签） ----------
#let chapter-head(num, title-zh, title-en) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第 #num 章　#title-zh]
  v(-0.25em)
  block(below: 1.0em)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10.2pt, fill: luma(112), tracking: 0.3pt)[#title-en]
    #v(0.25em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
}

#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true)[#title]
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true)[#title]
#let subsubsec(title) = heading(level: 4, numbering: none, outlined: true, bookmarked: true)[#title]

// ---------- 图注 ----------
#let cap-block(kind, num, body) = block(width: 88%, above: 0.35em, below: 0.65em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
  #set text(size: 9.2pt, fill: luma(50))
  #text(weight: "bold", fill: luma(35))[#kind #num　]#body
]

// ---------- 图 ----------
#let fig(num, body, cap, width: 100%, breakable: false) = block(width: 100%, breakable: breakable, above: 0.95em, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, block(width: width, body))
  #align(center, cap-block("图", num, cap))
]

// ---------- 表 ----------
#let tab(num, cap, body, note: none, breakable: false, size: 9pt, width: 100%) = block(width: 100%, breakable: breakable, above: 0.95em, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, cap-block("表", num, cap))
  #v(0.15em)
  #set text(size: size)
  #set par(first-line-indent: 0pt, leading: 0.72em, justify: false)
  #body
  #if note != none [
    #v(0.15em)
    #align(center, block(width: 88%)[
      #set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
      #set text(size: 8.6pt, fill: luma(65))
      #note
    ])
  ]
]

// ---------- 列表 ----------
#let num-list(..args, marker-fmt: (i) => [#(i).], indent: 1.6em) = {
  let items = args.pos()
  set par(first-line-indent: 0pt, leading: 0.84em, spacing: 0.45em, justify: true)
  for (i, item) in items.enumerate() {
    grid(columns: (indent, 1fr), column-gutter: 0.25em, align: (left + top, left + top),
      marker-fmt(i + 1), item)
  }
}

#let bullet-list(..items, indent: 1.35em) = {
  set par(first-line-indent: 0pt, leading: 0.84em, spacing: 0.45em, justify: true)
  for item in items.pos() {
    grid(columns: (indent, 1fr), column-gutter: 0.1em, align: (left + top, left + top),
      box(width: 1em)[•], item)
  }
}

#let refs(entries, title: "参考文献") = {
  block(above: 1.2em, below: 0.6em)[
    #set par(first-line-indent: 0pt)
    #heading(level: 2, numbering: none, outlined: true, bookmarked: true)[#title]
  ]
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.52em)
    #set text(size: 9.1pt)
    #for e in entries {
      grid(columns: (1.1em, 1fr), column-gutter: 0.2em, align: (left + top, left + top), [], e)
    }
  ]
}

// ---------- 行间公式（带编号） ----------
#let eqn(n, body) = block(width: 100%, above: 0.8em, below: 0.8em, breakable: false)[
  #set par(first-line-indent: 0pt)
  #align(center, math.equation(body, block: true, numbering: none))
  #place(top + right, dy: 0.45em, text(size: 9.6pt)[(#n)])
]

#let dmath(body) = block(width: 100%, above: 0.75em, below: 0.75em, breakable: false)[
  #set par(first-line-indent: 0pt)
  #align(center, math.equation(body, block: true, numbering: none))
]

// ---------- 要点框 ----------
#let keybox(title, body) = block(
  width: 100%,
  breakable: true,
  fill: rgb("#f1f5f8"),
  stroke: (left: 2.2pt + accent2),
  inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
  radius: 2pt,
  above: 0.85em,
  below: 0.85em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.45em)
  #set text(size: 9.4pt)
  #text(weight: "bold", fill: accent2)[#title]
  #v(0.2em)
  #body
]

// ---------- 正文主函数 ----------
#let book(body) = {
  set document(title: book-title, author: "Florian Dumpert（编）；坟头草 译")
  set page(
    paper: "a4",
    margin: (inside: 2.2cm, outside: 1.9cm, top: 2.15cm, bottom: 2.0cm),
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
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => block(above: 0.2em, below: 1.05em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 19.5pt, fill: accent)
    #it
  ]
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.6em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 13.2pt, fill: accent2)
    #it
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 11.3pt, fill: accent2)
    #it
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.38em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #set text(size: 10.6pt, fill: accent3)
    #it
  ]
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  show raw.where(block: false): it => box(
    fill: luma(242), inset: (x: 2pt, y: 0.5pt), radius: 1.5pt,
    text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 0.9em, it),
  )
  show raw.where(block: true): it => block(
    width: 100%, fill: luma(247), inset: (left: 8pt, right: 8pt, top: 5pt, bottom: 5pt),
    radius: 2pt, above: 0.55em, below: 0.65em, breakable: true,
    text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 8.3pt, it),
  )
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
        align(left)[官方统计中的机器学习：基础与进展],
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
  page(numbering: "i", header: none)[
    #counter(page).update(1)
    #set par(first-line-indent: 0pt)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent)[目　录]
    ]
    #v(0.55em)
    #set text(size: 9.7pt)
    #outline(title: none, depth: 2, indent: 1.2em)
  ]
}

// ---------- 引文块 ----------
#let qblock(body) = block(
  width: 92%,
  inset: (left: 1.2em, right: 0.6em),
  above: 0.75em,
  below: 0.75em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
  #set text(size: 9.6pt, fill: luma(45))
  #body
]
