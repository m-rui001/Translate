// 《分子生态学与进化：导论》样式与宏
// 原作者：Drew Davinack（Wheaton College OpenPress，2024）
// 中文翻译：坟头草
// 许可：CC BY-NC 4.0

#let c-accent = rgb("#1f4e79")
#let c-accent2 = rgb("#2e6b4f")
#let c-muted = luma(105)
#let c-rule = luma(170)
#let c-note-bg = rgb("#f3f7fa")
#let c-soft = luma(235)

// ---------- 常用数学算符 ----------
#let EE = math.upright("E")

// ---------- 统一版式入口：必须在 main.typ 中 #show: book ----------
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show link: set text(fill: c-accent)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, justify: true)
  show footnote.entry: set text(size: 8.6pt)
  show raw: set text(font: ("Consolas", "Noto Sans SC"))
  body
}

// ---------- 标题 ----------
#let parthead(cn, title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true,
    [第#(cn)编　#title])
}

#let fronthead(title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
}

#let sec(title) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
}

#let subhead(title) = {
  heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)
}

#show heading.where(level: 1): it => block(above: 1.15em, below: 1.25em,
  align(center, text(size: 20pt, weight: "bold", it.body)))
#show heading.where(level: 2): it => block(above: 1.2em, below: 0.55em,
  text(size: 13.2pt, weight: "bold", fill: c-accent, it.body))
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em,
  text(size: 11.1pt, weight: "bold", fill: luma(35), it.body))

// ---------- 带编号的行间公式 ----------
#let eqn(num, body) = block(width: 100%, above: 0.82em, below: 0.82em, breakable: false,
  grid(columns: (1fr, auto), align(center, body),
       align(right + horizon, text(size: 9.4pt, fill: luma(60))[(#num)])))

#let formule(body) = block(width: 100%, above: 0.72em, below: 0.78em, breakable: false,
  align(center, text(size: 11pt, body)))

// ---------- 图 ----------
#let fig(num, cap, body, w: 100%) = block(width: 100%, above: 10pt, below: 11pt, breakable: false, {
  align(center, block(width: w, body))
  v(0.45em)
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9pt)
    [图 #num　#cap]
  })
})

#let figplain(cap, body, w: 100%) = block(width: 100%, above: 10pt, below: 11pt, breakable: false, {
  align(center, block(width: w, body))
  if cap != none {
    v(0.45em)
    block(width: 88%, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      set text(size: 9pt)
      cap
    })
  }
})

// ---------- 表 ----------
#let tab(num, cap, body, w: 100%) = block(width: 100%, above: 10pt, below: 12pt, breakable: false, {
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9pt, weight: "bold")
    [表 #num　#cap]
  })
  v(0.5em)
  align(center, block(width: w, body))
})

#let tabnote(body) = block(width: 88%, above: 0.45em, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  set text(size: 8.4pt, fill: luma(70))
  body
})

// ---------- 通用表格样式 ----------
#let tbl(columns, header, rows, sizes: none, align-x: center) = {
  set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.3em, justify: true)
  set text(size: 8.8pt)
  let cols = if sizes == none { columns } else { sizes }
  let total = if type(cols) == array { cols.sum() } else { cols }
  table(
    columns: cols,
    align: (x, y) => if y == 0 { align-x + horizon } else { left + horizon },
    stroke: (x, y) => (
      top: if y == 0 { 0.9pt + luma(60) } else { 0.35pt + luma(185) },
      bottom: if y == rows.len() { 0.9pt + luma(60) } else { 0.35pt + luma(185) },
      left: none, right: none,
    ),
    inset: (x: 5pt, y: 4.2pt),
    table.header(..header.map(h => text(weight: "bold", h))),
    ..rows.flatten().map(cell => if type(cell) == content { cell } else { [#cell] }),
  )
}

// ---------- 框：定义框 / 思考题 / 案例 / 学习目标 ----------
#let lbox(title, body, fill: c-note-bg, stroke-col: c-accent) = block(width: 96%, above: 0.75em, below: 0.85em,
  breakable: true, inset: (x: 10pt, y: 8pt), radius: 2.5pt,
  fill: fill, stroke: (left: 2pt + stroke-col),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.48em)
    set text(size: 9.4pt)
    block(below: 0.4em, text(weight: "bold", fill: stroke-col, size: 10pt, title))
    body
  })

#let defbox(title, body) = lbox(title, body, fill: rgb("#f4f8f2"), stroke-col: c-accent2)

#let casebox(title, body) = lbox(title, body, fill: rgb("#fbf7ef"), stroke-col: rgb("#8a5a1a"))

#let tps(body) = lbox([思考·配对·分享], body, fill: rgb("#f6f4fa"), stroke-col: rgb("#5b4b8a"))

#let groupq(title, body) = lbox(title, body, fill: rgb("#f6f4fa"), stroke-col: rgb("#5b4b8a"))

#let lobjs(body) = lbox([学习目标], body, fill: rgb("#eef4f9"), stroke-col: c-accent)

// ---------- 列表 ----------
#let item(marker, body) = grid(columns: (auto, 1fr), column-gutter: 0.5em,
  align: (left + top, left + top), marker, body)

#let plainlist(body) = {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.34em)
  body
}

#let ulist(..items) = {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.34em)
  for it in items.pos() {
    item(text(fill: c-accent)[•], it)
    v(0.18em)
  }
}

#let olist(start: 1, marker-fill: c-accent, ..items) = {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.34em)
  for (i, it) in items.pos().enumerate() {
    item(text(fill: marker-fill, weight: "bold")[#(i + start).], it)
    v(0.18em)
  }
}

#let dlist(marker, items) = {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.34em)
  for it in items {
    item(marker, it)
    v(0.18em)
  }
}

// ---------- 参考文献条目 ----------
#let refitem(n, body) = block(width: 100%, above: 2.8pt, below: 2.8pt, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.45em,
       align: (left + top, left + top),
       text(size: 9.2pt, weight: "bold")[[#n]],
       { set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
         set text(size: 9.2pt)
         body }))

#let refplain(body) = block(width: 100%, above: 2.8pt, below: 2.8pt, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.45em,
       align: (left + top, left + top),
       [],
       { set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
         set text(size: 9.2pt)
         body }))

#let refs(numbered: true, ..items) = {
  if numbered {
    for (i, it) in items.pos().enumerate() { refitem(i + 1, it) }
  } else {
    for it in items.pos() { refplain(it) }
  }
}

#let bibitem(body) = block(width: 100%, above: 2.2pt, below: 2.2pt, breakable: true, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.7em, hanging-indent: 1.5em)
  set text(size: 9pt)
  body
})

// ---------- 媒体署名 ----------
#let medattrib(..items) = block(width: 92%, above: 0.7em, below: 0.6em, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.7em, spacing: 0.3em)
  set text(size: 8.3pt, fill: luma(85))
  block(below: 0.3em, text(weight: "bold", size: 8.8pt, fill: luma(70))[媒体署名])
  for it in items.pos() {
    item([•], it)
    v(0.12em)
  }
})

// ---------- 英文学术术语首次出现辅助 ----------
#let en(body) = text(font: "Times New Roman", style: "italic", body)
