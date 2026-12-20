// 《进化生态学中的模型》样式与宏
// 原作者：Alan R. Rogers（2022）
// 中文翻译：坟头草

#let c-accent = rgb("#1f4e79")
#let c-muted = luma(108)
#let c-rule = luma(168)
#let c-note-bg = rgb("#f4f6f8")
#let c-soft = luma(232)

// ---------- 常用数学算符 ----------
#let EE = math.upright("E")
#let Var = math.upright("Var")
#let Cov = math.upright("Cov")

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

#let apphead(letter, title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true,
    [附录 #letter　#title])
}

#let fronthead(title) = {
  heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
}

#let sec(num, title) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true,
    [#num　#title])
}

#let subhead(num, title) = {
  heading(level: 3, numbering: none, outlined: true, bookmarked: true,
    [#num　#title])
}

#let plainhead(title) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
}

// ---------- 章首/标题样式 ----------
#show heading.where(level: 1): it => block(above: 1.15em, below: 1.2em, align(center,
  text(size: 19pt, weight: "bold", it.body)))
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em,
  text(size: 13pt, weight: "bold", it.body))
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em,
  text(size: 11.2pt, weight: "bold", it.body))

// ---------- 带编号的行间公式 ----------
#let eqn(num, body) = block(width: 100%, above: 0.82em, below: 0.82em, breakable: false,
  grid(columns: (1fr, auto), align(center, body),
       align(right + horizon, text(size: 9.4pt, fill: luma(60))[(#num)])))

// ---------- 图 ----------
#let fig(num, cap, body) = block(width: 100%, above: 10pt, below: 11pt, breakable: false, {
  align(center, body)
  v(0.42em)
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9pt)
    [图 #num　#cap]
  })
})

// ---------- 表 ----------
#let tab(num, cap, body) = block(width: 100%, above: 10pt, below: 12pt, breakable: false, {
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9pt, weight: "bold")
    [表 #num　#cap]
  })
  v(0.45em)
  align(center, body)
})

// ---------- 表注 ----------
#let tabnote(body) = block(width: 88%, above: 0.45em, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  set text(size: 8.4pt, fill: luma(70))
  body
})

// ---------- 要点框 / 推导框 ----------
#let notebox(title, body) = block(width: 96%, above: 0.7em, below: 0.75em,
  breakable: true, inset: (x: 9pt, y: 7pt), radius: 2pt,
  fill: c-note-bg, stroke: 0.5pt + luma(205),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
    set text(size: 9.1pt)
    block(below: 0.35em, text(weight: "bold", fill: c-accent, title))
    body
  })

// ---------- 习题 ----------
#let exer(num, body) = block(above: 0.55em, below: 0.55em, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.5em,
       align: (left + top, left + top),
       text(size: 9pt, weight: "bold", fill: c-accent)[习题 #num],
       { set par(first-line-indent: 0pt, justify: true, leading: 0.78em); body }))

#let exerline(num, body) = block(above: 0.25em, below: 0.25em, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.5em,
       align: (left + top, left + top),
       text(size: 9pt, weight: "bold", fill: c-accent)[习题 #num],
       { set par(first-line-indent: 0pt, justify: true, leading: 0.78em); body }))

// ---------- 例题与解答 ----------
#let example(num, body) = block(above: 0.6em, below: 0.3em, breakable: false, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  grid(columns: (auto, 1fr), column-gutter: 0.5em,
       align: (left + top, left + top),
       text(size: 9pt, weight: "bold", fill: c-accent)[例题 #num],
       body)
})

#let answer(body) = block(above: 0.3em, below: 0.6em, inset: (left: 8pt), {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  grid(columns: (auto, 1fr), column-gutter: 0.5em,
       align: (left + top, left + top),
       text(size: 9pt, weight: "bold", fill: luma(90))[解答],
       body)
})

// ---------- 代码块 ----------
#let maple(body) = block(width: 100%, above: 0.5em, below: 0.55em, breakable: true,
  inset: (x: 8pt, y: 6pt), radius: 2pt,
  fill: rgb("#f7f7f5"), stroke: 0.4pt + luma(210),
  {
    set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.35em)
    set text(font: ("Consolas", "Noto Sans SC"), size: 8.2pt)
    body
  })

// ---------- 列表项 ----------
#let item(marker, body) = grid(columns: (auto, 1fr), column-gutter: 0.5em,
  align: (left + top, left + top), marker, body)

// ---------- 参考文献条目 ----------
#let refitem(n, body) = block(width: 100%, above: 2.6pt, below: 2.6pt, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.45em,
       align: (left + top, left + top),
       text(size: 9pt, weight: "bold")[[#n]],
       { set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
         set text(size: 9pt)
         body }))
