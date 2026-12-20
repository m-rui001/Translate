// 《互联世界的在线与远程教育》样式与宏
// 原书：Online and Distance Education for a Connected World
// 编者：Linda Amrane-Cooper 等（UCL Press, 2023, CC BY-NC 4.0）
// 中文翻译：坟头草

#let c-accent = rgb("#1f4e79")
#let c-muted = luma(105)
#let c-rule = luma(170)
#let c-note-bg = rgb("#f4f6f8")
#let c-ex-bg = rgb("#f7f4ee")

// ---------- 统一版式入口：必须在 main.typ 中 #show: book ----------
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set par(first-line-indent: 0pt, justify: false)
  show heading.where(level: 1): it => block(above: 1.1em, below: 1.0em, width: 100%, align(center,
    text(size: 18pt, weight: "bold", it.body)))
  show heading.where(level: 2): it => block(above: 1.05em, below: 0.5em, width: 100%,
    text(size: 13pt, weight: "bold", fill: c-accent, it.body))
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.38em, width: 100%,
    text(size: 11.2pt, weight: "bold", it.body))
  show link: set text(fill: c-accent)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, justify: true)
  show footnote.entry: set text(size: 8.6pt)
  show raw: set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.2pt)
  body
}

// ---------- 标题 ----------
#let chap(num, title) = {
  pagebreak(weak: true)
  block(above: 0em, below: 1.1em, width: 100%, {
    set par(first-line-indent: 0pt, leading: 0.72em)
    align(center, text(size: 9.6pt, fill: c-muted, font: ("Times New Roman", "Noto Sans SC"))[第 #num 章])
    v(0.25em)
    heading(level: 1, numbering: none, outlined: true, bookmarked: true,
      text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold")[#title])
  })
}

#let fronthead(title) = {
  heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
}

#let sec(title) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
}

#let subhead(title) = {
  heading(level: 3, numbering: none, outlined: false, bookmarked: true, title)
}

// （标题样式已移入 book() 内部，以保证导入后生效）

// ---------- 作者署名 ----------
#let byline(authors) = block(above: 0.2em, below: 1.1em, width: 100%, {
  set par(first-line-indent: 0pt)
  align(center, text(size: 10.6pt, font: ("Noto Sans SC", "Times New Roman"), fill: c-muted, authors))
})

// ---------- 引文 ----------
#let quotebox(body, src: none) = block(width: 94%, above: 0.7em, below: 0.75em,
  inset: (left: 14pt, right: 8pt, y: 3pt), stroke: (left: 1.6pt + c-rule),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.45em)
    set text(size: 9.6pt)
    body
    if src != none { v(0.15em); align(right, text(size: 9pt, fill: c-muted, src)) }
  })

// ---------- 部分扉页 ----------
#let partpage(num, title, en) = {
  pagebreak(weak: true)
  block(above: 0em, below: 0em, width: 100%, height: 70%, {
    set par(first-line-indent: 0pt, leading: 0.65em)
    align(center + horizon, {
      text(size: 11pt, fill: c-muted, font: ("Times New Roman", "Noto Sans SC"))[第 #num 部分]
      v(1.2em)
      heading(level: 1, numbering: none, outlined: true, bookmarked: true,
        text(font: ("Noto Sans SC", "Times New Roman"), size: 24pt, weight: "bold")[#title])
      v(1.0em)
      line(length: 38%, stroke: 0.6pt + c-rule)
      v(0.8em)
      text(size: 10.5pt, fill: c-muted, style: "italic", en)
    })
  })
}

// ---------- 图 ----------
#let fig(num, cap, body) = block(width: 100%, above: 10pt, below: 11pt, breakable: false, {
  align(center, body)
  v(0.45em)
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9.2pt)
    [图 #num　#cap]
  })
})

// ---------- 表 ----------
#let tab(num, cap, body) = block(width: 100%, above: 10pt, below: 12pt, breakable: false, {
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9.2pt)
    [表 #num　#cap]
  })
  v(0.5em)
  align(center, body)
})

// ---------- 表格样式 ----------
#let tset(body) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.35em)
  set text(size: 8.8pt)
  show table.cell.where(y: 0): set text(weight: "bold")
  body
}

#let tbl(columns, header, ..rows) = {
  tset(table(
    columns: columns,
    stroke: (x, y) => (
      top: if y == 0 { 1.0pt + luma(40) } else { 0.35pt + luma(170) },
      bottom: if y == 0 { 0.7pt + luma(60) } else { 0.35pt + luma(170) },
      left: none, right: none,
    ),
    inset: (x: 5pt, y: 4pt),
    align: left + top,
    table.header(..header),
    ..rows,
  ))
}

// ---------- 列表 ----------
#let bullets(items) = block(above: 0.55em, below: 0.65em, width: 100%, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.4em)
  for it in items {
    grid(columns: (auto, 1fr), column-gutter: 0.55em,
      align: (left + top, left + top), text(fill: c-accent)[•], it)
  }
})

#let numitems(items, start: 1) = block(above: 0.55em, below: 0.65em, width: 100%, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.4em)
  for (i, it) in items.enumerate() {
    let n = if type(it) == dictionary { it.n } else { i + start }
    let b = if type(it) == dictionary { it.body } else { it }
    grid(columns: (auto, 1fr), column-gutter: 0.55em,
      align: (left + top, left + top), [#n.], b)
  }
})

// ---------- 示例/案例框 ----------
#let exbox(title, body) = block(width: 96%, above: 0.75em, below: 0.8em,
  breakable: true, inset: (x: 11pt, y: 8pt), radius: 2pt,
  fill: c-ex-bg, stroke: (left: 2.2pt + c-accent, rest: 0.4pt + luma(210)),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.48em)
    set text(size: 9.4pt)
    if title != none { block(below: 0.35em, text(weight: "bold", fill: c-accent, title)) }
    body
  })

// ---------- 注释 ----------
#let notelist(items) = block(width: 100%, above: 0.5em, below: 0.7em, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.70em, spacing: 0.35em)
  set text(size: 8.9pt)
  for (i, it) in items.enumerate() {
    grid(columns: (auto, 1fr), column-gutter: 0.45em,
      align: (left + top, left + top), text(fill: c-muted)[#(i + 1)], it)
  }
})

// ---------- 参考文献 ----------
#let refhead() = { sec("参考文献") }

#let references(items) = block(width: 100%, above: 0.4em, below: 0.6em, {
  set par(first-line-indent: 0pt, hanging-indent: 1.15em, justify: true,
          leading: 0.72em, spacing: 0.42em)
  set text(size: 9.1pt, font: ("Times New Roman", "Noto Serif SC"))
  for it in items {
    block(width: 100%, below: 0.62em, it)
  }
})
