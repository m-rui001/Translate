// 《新事狂》中文版样式与宏
// 原作者：Krist Vaesen
// 中文翻译：坟头草

#let c-accent = rgb("#8a3324")
#let c-deep = rgb("#5a2118")
#let c-muted = luma(110)
#let c-rule = luma(170)
#let c-soft = rgb("#f6f1ea")

// ---------- 全书样式封装 ----------
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.3cm, bottom: 2.15cm),
    numbering: "1",
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 8pt, fill: luma(125), font: ("Times New Roman", "Noto Serif SC"))
        align(center)[新事狂：创新执念如何令科学失灵，又该如何重建信任]
      }
    },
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
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.2pt, font: ("Times New Roman", "Noto Serif SC"))
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.32em)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  show link: set text(fill: c-accent)
  show math.equation: set par(first-line-indent: 0pt)
  body
}

// ---------- 标题样式 ----------
#show heading.where(level: 1): it => block(above: 1.35em, below: 1.15em, align(center, text(size: 19pt, weight: "bold", it.body)))
#show heading.where(level: 2): it => block(above: 1.05em, below: 0.5em, text(size: 13pt, weight: "bold", it.body))
#show heading.where(level: 3): it => block(above: 0.9em, below: 0.4em, text(size: 11.2pt, weight: "bold", it.body))
#show heading.where(level: 4): it => block(above: 0.8em, below: 0.35em, text(size: 10.5pt, weight: "bold", style: "italic", it.body))

// ---------- 章标题（单行纯文本，供目录使用） ----------
#let chapter-heading(num, title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true, [第 #num 章　#title])
}

// ---------- 部分扉页 ----------
#let part-page(label, title) = {
  pagebreak(weak: true)
  v(4.2cm)
  align(center, {
    text(size: 10pt, fill: c-muted, tracking: 0.18em)[PART]
    v(0.45cm)
    heading(level: 1, numbering: none, outlined: true, bookmarked: true, [#label　#title])
  })
  v(1.2cm)
  align(center, line(length: 32%, stroke: 0.6pt + c-rule))
  pagebreak(weak: true)
}

// ---------- 无编号小节 ----------
#let unnum(body) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, body)

// ---------- 带编号的行间公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
  grid(
    columns: (1fr, auto),
    column-gutter: 0.6em,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: luma(70))[(#num)]),
  ),
)

// ---------- 图与图注：图注 88% 宽、0.72em 行距 ----------
#let fig(num, caption, body) = block(
  width: 100%,
  above: 11pt,
  below: 12pt,
  breakable: false,
  {
    align(center, body)
    v(0.55em)
    align(center, block(width: 88%, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
      text(size: 9.2pt, [*图 #num*　#caption])
    }))
  },
)

// ---------- 表与表注 ----------
#let tab(num, caption, body) = block(
  width: 100%,
  above: 10pt,
  below: 12pt,
  breakable: false,
  {
    align(center, block(width: 88%, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
      text(size: 9.2pt, [*表 #num*　#caption])
    }))
    v(0.55em)
    align(center, body)
  },
)

// ---------- 文本框 ----------
#let text-box(num, title, body) = block(
  width: 100%,
  above: 12pt,
  below: 12pt,
  breakable: false,
  fill: c-soft,
  stroke: (left: 2pt + c-accent),
  inset: (x: 12pt, y: 10pt),
  radius: 0pt,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.6em)
    text(size: 10pt, weight: "bold", fill: c-deep)[文本框 #num　#title]
    v(0.5em)
    body
  },
)

// ---------- 参考文献条目（悬挂缩进） ----------
#let refitem(body) = block(
  width: 100%,
  above: 2.2pt,
  below: 2.2pt,
  breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.7em, spacing: 0.25em)
    grid(
      columns: (1.3em, 1fr),
      column-gutter: 0pt,
      align: (left + top, left + top),
      [],
      text(size: 9.2pt, font: ("Times New Roman", "Noto Serif SC"), body),
    )
  },
)

// ---------- 列表 ----------
#let numlist(items) = grid(
  columns: (1.8em, 1fr),
  column-gutter: 0.35em,
  row-gutter: 0.4em,
  align: (right + top, left + top),
  ..items.enumerate().map(((i, item)) => (text(size: 9.8pt)[#(i + 1).], item)).flatten(),
)

#let bulletlist(items) = grid(
  columns: (1.1em, 1fr),
  column-gutter: 0.35em,
  row-gutter: 0.4em,
  align: (left + top, left + top),
  ..items.map(item => ([•], item)).flatten(),
)

// ---------- 引文块 ----------
#let quote-block(body) = block(
  width: 90%,
  above: 0.75em,
  below: 0.75em,
  inset: (left: 0.8em),
  stroke: (left: 0.8pt + c-rule),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.75em, spacing: 0.45em)
    text(size: 9.6pt, body)
  },
)
