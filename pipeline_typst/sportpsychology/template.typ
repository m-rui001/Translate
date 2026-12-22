// 《运动与锻炼心理学精要：开放获取教材》样式与宏
// 原书：Essentials of Exercise and Sport Psychology: An Open Access Textbook
// 编者：Zachary Zenko, Leighton Jones（Society for Transparency, Openness, and Replication in Kinesiology, 2021）
// 中文翻译：坟头草

#let c-accent = rgb("#1f5c8a")
#let c-muted = luma(105)
#let c-rule = luma(180)
#let c-note-bg = rgb("#f2f6fa")
#let c-obj-bg = rgb("#eef5fb")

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
  body
}

// ---------- 标题 ----------
#let chead(num, title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true,
    [第 #num 章　#title])
}

#let fronthead(title) = {
  heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
}

#let sec(num, title) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true,
    [#num　#title])
}

#let subhead(title) = {
  heading(level: 3, numbering: none, outlined: false, bookmarked: true, title)
}

#show heading.where(level: 1): it => block(above: 1.15em, below: 1.2em, align(center,
  text(size: 19pt, weight: "bold", it.body)))
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em,
  text(size: 13pt, weight: "bold", fill: c-accent, it.body))
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em,
  text(size: 11.2pt, weight: "bold", it.body))

// ---------- 学习目标框 ----------
#let objbox(body) = block(width: 100%, above: 0.7em, below: 0.9em,
  breakable: false, inset: (x: 11pt, y: 9pt), radius: 2pt,
  fill: c-obj-bg, stroke: 0.6pt + rgb("#b8d2e6"),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.5em)
    set text(size: 9.4pt)
    body
  })

#let objtitle(title) = block(below: 0.35em, text(weight: "bold", fill: c-accent, size: 10.4pt, title))

// ---------- 普通提示框 / 专栏 ----------
#let aside(title, body) = block(width: 96%, above: 0.65em, below: 0.75em,
  breakable: true, inset: (x: 10pt, y: 8pt), radius: 2pt,
  fill: c-note-bg, stroke: 0.5pt + luma(200),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.48em)
    set text(size: 9.3pt)
    if title != none { block(below: 0.28em, text(weight: "bold", fill: c-accent, title)) }
    body
  })

// ---------- 列表 ----------
#let bullets(items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.42em)
  grid(columns: (auto, 1fr), column-gutter: 0.5em,
       align: (left + top, left + top),
       ..items.map(it => ([•], it)).flatten())
}

#let numlist(items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.42em)
  grid(columns: (auto, 1fr), column-gutter: 0.55em,
       align: (right + top, left + top),
       ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten())
}

// ---------- 图 ----------
#let fig(num, cap, body) = block(width: 100%, above: 12pt, below: 13pt, breakable: false, {
  align(center, body)
  v(0.45em)
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9.2pt)
    [*图 #num*　#cap]
  })
})

// ---------- 表 ----------
#let tab(num, cap, body) = block(width: 100%, above: 11pt, below: 13pt, breakable: false, {
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9.2pt)
    [*表 #num*　#cap]
  })
  v(0.45em)
  align(center, body)
})

// 表格通用样式
#let tbl(cols, header, ..rows) = {
  set text(size: 8.6pt)
  set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
  table(
    columns: cols,
    inset: 4.5pt,
    stroke: 0.4pt + luma(175),
    align: (left + top, left + top, left + top, left + top, left + top),
    table.header(..header.map(h => text(weight: "bold", h))),
    ..rows.pos()
  )
}

// 跨页长表
#let longtbl(cols, header, ..rows) = {
  set text(size: 8.4pt)
  set par(first-line-indent: 0pt, leading: 0.66em, justify: false)
  table(
    columns: cols,
    inset: 4pt,
    stroke: 0.4pt + luma(175),
    align: (left + top, left + top, left + top, left + top, left + top),
    table.header(..header.map(h => text(weight: "bold", h))),
    ..rows.pos()
  )
}

// ---------- 章内参考文献 ----------
#let refitem(body) = block(width: 100%, above: 2pt, below: 2pt, breakable: true,
  { set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.3em, justify: true)
    set text(size: 8.8pt)
    body })

#let refhead(title) = block(above: 0.75em, below: 0.35em, text(weight: "bold", size: 10pt, fill: c-accent, title))

// ---------- 索引条目 ----------
#let idxterm(term, pages) = block(width: 100%, above: 2.5pt, below: 2.5pt, breakable: false,
  { set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
    set text(size: 8.8pt)
    [#term #h(0.3em) #text(fill: luma(70))[#pages]] })

// ---------- 术语表条目 ----------
#let glossterm(term, body) = block(width: 100%, above: 3pt, below: 3pt, breakable: true,
  { set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9.2pt)
    [*#term*　#body] })
