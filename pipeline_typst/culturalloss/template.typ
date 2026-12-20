// 《文化损失的经济学》中文版样式与宏
// 原作者：Mukesh Eswaran
// 中文翻译：坟头草

#let c-accent = rgb("#a8431c")
#let c-deep = rgb("#6e2b12")
#let c-muted = luma(110)
#let c-rule = luma(175)

// ---------- 全书样式封装 ----------
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.35cm, bottom: 2.2cm),
    numbering: "1",
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 8pt, fill: luma(125), font: ("Times New Roman", "Noto Serif SC"))
        align(center)[文化损失的经济学：北美原住民社群的伤害与韧性]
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
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  show footnote.entry: set text(size: 8.3pt, font: ("Times New Roman", "Noto Serif SC"))
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.35em)
  show link: set text(fill: c-accent)
  body
}

// ---------- 标题样式 ----------
#show heading.where(level: 1): it => block(above: 1.35em, below: 1.4em, align(center, text(size: 20pt, weight: "bold", it.body)))
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em, text(size: 13.2pt, weight: "bold", it.body))
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em, text(size: 11.3pt, weight: "bold", it.body))
#show heading.where(level: 4): it => block(above: 0.8em, below: 0.35em, text(size: 10.6pt, weight: "bold", style: "italic", it.body))

// ---------- 无编号章内小标题 ----------
#let unnum(body) = heading(level: 2, numbering: none, outlined: false, bookmarked: true, body)

// ---------- 章标题（标题体保持单行纯文本，供目录使用） ----------
#let chapter-heading(num, title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true, [第 #num 章　#title])
}

// ---------- 部分扉页 ----------
#let part-page(num, title, en) = {
  pagebreak(weak: true)
  page(numbering: none, {
    v(5.0cm)
    align(center, {
      text(size: 9.5pt, fill: c-muted, tracking: 0.16em)[#en]
      v(0.55cm)
      heading(level: 1, numbering: none, outlined: true, bookmarked: true, text(size: 19pt)[#num　#title])
    })
  })
  pagebreak(weak: true)
}

// ---------- 带编号的行间公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
  if num == "" {
    block(width: 100%, align(center, body))
  } else {
    grid(
      columns: (1fr, auto),
      column-gutter: 0.6em,
      align(center + horizon, body),
      align(right + horizon, text(size: 9.2pt, fill: luma(70))[(#num)]),
    )
  },
)

// ---------- 图与图注：图注 88% 宽、0.72em 行距 ----------
#let fig(num, caption, body) = block(
  width: 100%,
  above: 11pt,
  below: 12pt,
  breakable: false,
  {
    align(center, body)
    v(0.5em)
    block(width: 100%, inset: (x: 6%), {
      par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)[
        #text(size: 9.2pt)[*图 #num*　#caption]
      ]
    })
  },
)

// ---------- 表与表注 ----------
#let tab(num, caption, body) = block(
  width: 100%,
  above: 10pt,
  below: 12pt,
  breakable: false,
  {
    align(center, text(size: 9.2pt, weight: "bold")[表 #num　#caption])
    v(0.55em)
    align(center, body)
  },
)

// ---------- 参考文献条目（悬挂缩进） ----------
#let refitem(body) = block(
  width: 100%,
  above: 2.2pt,
  below: 2.2pt,
  breakable: true,
  {
    par(
      first-line-indent: 0pt,
      hanging-indent: 1.25em,
      justify: true,
      leading: 0.7em,
      spacing: 0.25em,
    )[
      #text(size: 9.2pt, font: ("Times New Roman", "Noto Serif SC"), body)
    ]
  },
)

// ---------- 列表 ----------
#let numlist(items) = grid(
  columns: (1.8em, 1fr),
  column-gutter: 0.35em,
  row-gutter: 0.35em,
  align: (right + top, left + top),
  ..items.map(((i, item)) => (text(size: 9.8pt)[#(i).], item)).flatten(),
)

#let bulletlist(items) = grid(
  columns: (1.1em, 1fr),
  column-gutter: 0.35em,
  row-gutter: 0.35em,
  align: (left + top, left + top),
  ..items.map(item => ([•], item)).flatten(),
)

// ---------- 提示框 / 命题 ----------
#let prop(title, body) = block(
  width: 100%,
  above: 0.75em,
  below: 0.8em,
  inset: (x: 0.65em, y: 0.55em),
  stroke: (left: 1.2pt + c-accent),
  fill: rgb("#fbf7f2"),
  breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.5em)
    text(weight: "bold")[#title]
    h(0.5em)
    body
  },
)

#let indexitem(term, pages) = block(
  width: 100%,
  above: 1.8pt,
  below: 1.8pt,
  breakable: true,
  {
    set par(first-line-indent: 0pt, justify: false, leading: 0.7em, spacing: 0.2em)
    grid(
      columns: (0.95fr, 1.55fr),
      column-gutter: 0.55em,
      align: (left + top, left + top),
      text(size: 8.7pt, term),
      text(size: 8.7pt, pages),
    )
  },
)

#let refblock(body) = block(
  width: 100%,
  above: 0.5em,
  below: 0.5em,
  inset: (left: 1.2em),
  stroke: (left: 0.7pt + c-rule),
  breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.45em)
    text(size: 9.3pt, body)
  },
)
