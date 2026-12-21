// 《精算学习与应用的统计基础》中文版样式
// 原著：Mario V. Wüthrich, Michael Merz, Statistical Foundations of Actuarial Learning and its Applications (Springer, 2023)
// 中文翻译：坟头草

#let c-main = rgb("#1f3a5f")
#let c-accent = rgb("#2e5a88")
#let c-soft = rgb("#f3f6f9")

// ---------- 书级版式 ----------
#let book(body) = {
  set document(
    title: "精算学习与应用的统计基础",
    author: ("Mario V. Wüthrich", "Michael Merz"),
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set page(paper: "a4", margin: (x: 2.15cm, top: 2.35cm, bottom: 2.15cm),
           numbering: "1")
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.35em)

  // 章标题：单行纯文本，进入目录与书签
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.9em, below: 1.25em, sticky: true,
      align(center, text(size: 17.5pt, weight: "bold", it.body)))
  }
  show heading.where(level: 2): it => block(above: 1.0em, below: 0.58em, sticky: true,
    text(size: 12.8pt, weight: "bold", fill: c-main, it.body))
  show heading.where(level: 3): it => block(above: 0.85em, below: 0.42em, sticky: true,
    text(size: 11.2pt, weight: "bold", fill: c-accent, it.body))
  show heading.where(level: 4): it => block(above: 0.65em, below: 0.32em, sticky: true,
    text(size: 10.5pt, weight: "bold", it.body))

  show link: set text(fill: c-accent)

  // 脚注
  show footnote.entry: set text(size: 9pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em, justify: true)

  body
}

// ---------- 公式 ----------
#let eqn(num, body) = math.equation(block: true, numbering: _ => "(" + num + ")", body)
#let dmath(body) = math.equation(block: true, numbering: none, body)

// ---------- 图 ----------
#let fig(num, caption, body) = block(
  width: 100%, above: 10pt, below: 10pt, breakable: false, {
    align(center, body)
    v(0.38em)
    block(width: 88%, breakable: false, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      text(size: 9.2pt)[#text(weight: "bold")[图 #num]#if caption != none and caption != [] [　#caption]]
    })
  },
)

// ---------- 表 ----------
#let tab(num, caption, body) = block(
  width: 100%, above: 10pt, below: 10pt, breakable: false, {
    block(width: 88%, breakable: false, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      text(size: 9.2pt)[#text(weight: "bold")[表 #num]#if caption != none and caption != [] [　#caption]]
    })
    v(0.42em)
    align(center, body)
  },
)

#let tablebody(body) = {
  set text(size: 8.8pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.70em, spacing: 0.4em)
  body
}

// ---------- 重要结论灰框 ----------
#let overview(body) = block(
  width: 100%, above: 6pt, below: 6pt, breakable: true,
  fill: c-soft, stroke: (left: 1.5pt + c-accent),
  inset: (left: 9pt, right: 6pt, y: 5pt),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.84em)
    body
  },
)

// ---------- 定理/定义/注/证明/代码清单环境 ----------
#let envblock(title, body, listing: false) = block(
  width: 100%, above: 7pt, below: 7pt, breakable: true,
  inset: (left: 8pt, right: 4pt, y: 4pt),
  stroke: (left: if listing { 0.9pt + luma(190) } else { 1.4pt + c-main }),
  fill: if listing { luma(248) } else { none },
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.84em)
    if title != none and title != [] {
      block(above: 2pt, below: 4pt, text(weight: "bold", fill: c-main, title))
    }
    body
  },
)

// ---------- 算法标题（带上下分隔线） ----------
#let algotitle(title) = block(
  width: 100%, above: 9pt, below: 4pt,
  stroke: (top: 0.6pt + luma(160), bottom: 0.6pt + luma(160)),
  inset: (y: 4pt),
  text(weight: "bold", fill: c-main, title),
)

// ---------- 列表（原著条目已自带 (1)、(a) 等编号，不再重复自动编号） ----------
#let numlist(items) = grid(
  columns: (1.15em, 1fr), column-gutter: 0.12em, row-gutter: 0.34em,
  ..items.map(it => (
    [],
    block({ set par(first-line-indent: 0pt, justify: true, leading: 0.84em); it })
  )).flatten()
)

#let bullist(items) = grid(
  columns: (auto, 1fr), column-gutter: 0.55em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.map(it => (
    text[•],
    block({ set par(first-line-indent: 0pt, justify: true, leading: 0.84em); it })
  )).flatten()
)

// ---------- 结构页 ----------
#let coverpage() = {
  set page(numbering: none, margin: 0cm)
  block(width: 100%, height: 100%, {
    place(top + left, rect(width: 100%, height: 1.05cm, fill: c-main, stroke: none))
    place(top + left, dx: 1.2cm, dy: 1.6cm,
      text(size: 10pt, fill: c-accent, tracking: 0.08em)[SPRINGER ACTUARIAL])
    v(7.1cm)
    align(center, {
      text(size: 12.5pt, fill: luma(90))[Springer Actuarial 系列]
      v(0.7cm)
      text(size: 27pt, weight: "bold", fill: c-main)[精算学习与应用的统计基础]
      v(0.55cm)
      text(size: 12.4pt, fill: luma(70))[Statistical Foundations of Actuarial Learning and its Applications]
      v(1.3cm)
      text(size: 12pt)[Mario V. Wüthrich　•　Michael Merz　著]
      v(0.45cm)
      text(size: 11.2pt)[坟头草　译]
      v(2.0cm)
      text(size: 10pt, fill: luma(110))[Springer]
    })
    place(bottom + center, dy: -1.1cm,
      text(size: 9pt, fill: luma(110))[开放获取（CC BY 4.0）中文译本])
    place(bottom + left, rect(width: 100%, height: 0.55cm, fill: c-accent, stroke: none))
  })
}

#let partpage(title, sub: none) = {
  pagebreak(weak: false)
  show heading.where(level: 1): it => block(
    width: 100%, above: 0pt, below: 0pt,
    align(center, text(size: 17.5pt, weight: "bold", it.body)),
  )
  v(6.8cm)
  align(center, heading(level: 1, numbering: none, outlined: true, bookmarked: true, title))
  if sub != none {
    v(0.45cm)
    align(center, text(size: 10.5pt, fill: luma(100), sub))
  }
  v(1fr)
}

#let chapter(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let section(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsection(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)
