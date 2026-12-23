// 《二十世纪音系学（第二版，修订扩充版）》样式与宏
// 原作者：Stephen R. Anderson（Language Science Press, 2021, CC BY 4.0）
// 中文翻译：坟头草
#import "figures.typ": figbody

#let c-accent = rgb("#1f3b63")
#let c-muted = luma(105)
#let c-rule = luma(170)
#let c-note-bg = rgb("#f3f5f8")

// 统一版式入口：必须在 main.typ 中 #show: book
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set block(sticky: true)
  show link: set text(fill: c-accent)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, justify: true)
  show footnote.entry: set text(size: 8.5pt)
  show quote.where(block: true): it => block(width: 88%, above: 0.7em, below: 0.7em,
    inset: (left: 12pt, right: 6pt), stroke: (left: 1.2pt + luma(175)),
    { set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
      set text(size: 9.6pt)
      it.body })
  show heading.where(level: 1): it => block(width: 100%, above: 1.25em, below: 1.15em, align(center,
    text(size: 19pt, weight: "bold", it.body)))
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em,
    text(size: 12.6pt, weight: "bold", it.body))
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em,
    text(size: 11.2pt, weight: "bold", it.body))
  show table: set text(size: 8.9pt)
  show table: set par(first-line-indent: 0pt, leading: 0.68em)
  show table: it => block(above: 4pt, below: 12pt, align(center, it))
  body
}

// 章标题 / 前言等一级标题
#let chead(num, title) = {
  pagebreak(weak: true)
  heading(level: 1, outlined: true, bookmarked: true, [第 #num 章　#title])
}
#let fronthead(title) = {
  pagebreak(weak: true)
  heading(level: 1, outlined: true, bookmarked: true, title)
}


// 插图：图号 + 中文图注（图注不逐行居中）
#let fig(num, cap) = block(width: 100%, above: 11pt, below: 12pt, breakable: false, {
  align(center, figbody(num))
  v(0.42em)
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9.1pt)
    [图 #num　#cap]
  })
})

// 表题（紧随表格之前）
#let tabcap(num, cap) = block(width: 88%, above: 10pt, below: 5pt, sticky: true, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  set text(size: 9.1pt, weight: "bold")
  [表 #num　#cap]
})


// 引文块内脚注等保持
#let quote-block(body) = block(width: 88%, above: 0.7em, below: 0.7em,
  inset: (left: 12pt, right: 6pt), stroke: (left: 1.2pt + luma(175)),
  { set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
    set text(size: 9.6pt)
    body })

// 参考文献条目
#let refitem(body) = block(width: 100%, above: 2.2pt, below: 2.2pt, breakable: true, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.71em)
  set text(size: 9.1pt)
  grid(columns: (auto, 1fr), column-gutter: 0.4em,
    align: (left + top, left + top),
    h(1.0em), body)
})
#let refsgroup(body) = block(width: 100%, breakable: true, body)

// 插图来源条目
#let srcitem(num, body) = block(width: 100%, above: 3.2pt, below: 3.2pt, breakable: true, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  set text(size: 9.2pt)
  grid(columns: (auto, 1fr), column-gutter: 0.45em,
    align: (left + top, left + top),
    text(weight: "bold")[图 #num], body)
})

// 索引条目：中文/英文术语 + 页码
#let idxentry(term, pages) = block(width: 100%, above: 1.9pt, below: 1.9pt, breakable: false, {
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  set text(size: 8.9pt)
  [#term #h(0.45em) #text(fill: luma(70))[#pages]]
})
#let idxhead(title) = block(above: 1.2em, below: 0.55em,
  text(size: 13pt, weight: "bold", title))
#let idxletter(ch) = block(above: 0.55em, below: 0.25em,
  text(size: 9.6pt, weight: "bold", fill: c-accent, ch))

// 章首装饰线
#let chapter-title-page(title, en) = {
  pagebreak(weak: true)
  heading(level: 1, outlined: true, bookmarked: true, title)
}
