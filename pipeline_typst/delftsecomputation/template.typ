// ============================================================
//  《代尔夫特计算基础（第二版）》中文译本 —— 版式与组件
//  Stefan Hugtenburg & Neil Yorke-Smith
//  Delftse Foundations of Computation, 2nd ed. (TU Delft OPEN, 2022)
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#0f4c75")
#let accent2 = rgb("#b3541e")
#let green = rgb("#2c6e49")
#let purple = rgb("#5b3a8c")
#let soft = luma(92)
#let rule-gray = luma(178)
#let figroot = "figures/"

#let book(body) = {
  set document(
    title: "代尔夫特计算基础（第二版）",
    author: "Stefan Hugtenburg、Neil Yorke-Smith 著；坟头草 译",
  )
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.85cm, top: 2.15cm, bottom: 1.95cm),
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
  set footnote(numbering: "1")

  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 章标题（一级）：heading body 保持单行纯文本，便于目录与书签
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.25em, below: 1.35em, breakable: false)[
      #set par(first-line-indent: 0pt, justify: false)
      #text(size: 21pt, fill: accent, it.body)
      #v(0.32em)
      #line(length: 100%, stroke: 1.2pt + accent)
    ]
  }
  // 节标题（二级）
  show heading.where(level: 2): it => block(width: 100%, above: 1.15em, below: 0.8em, breakable: false)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 14.2pt, fill: accent, it.body)
  ]
  // 小节标题（三级）
  show heading.where(level: 3): it => block(width: 100%, above: 0.95em, below: 0.8em, breakable: false)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 11.4pt, fill: rgb("#1d5b86"), it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(width: 100%, above: 0.8em, below: 0.8em, breakable: false)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 10.4pt, fill: rgb("#2c5f84"), it.body)
  ]

  // 等宽代码
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.7pt)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: rgb("#f5f7fa"),
    stroke: (left: 1.6pt + accent.lighten(45%)),
    inset: (left: 9pt, right: 8pt, top: 6pt, bottom: 6pt),
    above: 0.7em,
    below: 0.7em,
    radius: 1pt,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
    #it
  ]

  body
}

// 正文页眉：书名 + 当前章；章首页不显示页眉
#let body-header = context {
  let p = counter(page).get().first()
  let hs = query(heading.where(level: 1))
  let cur = hs.find(h => h.location().page() == here().page())
  if cur == none and p > 1 {
    let before = hs.filter(h => h.location().page() < here().page())
    let name = if before.len() > 0 { before.last().body } else { [代尔夫特计算基础（第二版）] }
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.1pt, fill: soft)
    grid(
      columns: (1fr, auto),
      align(left)[代尔夫特计算基础（第二版）],
      align(right)[#name],
    )
    v(-3pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
}

// ---------- 带编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.55em,
  breakable: false,
)[
  #grid(
    columns: (1fr, 3.4em),
    align(center + horizon)[#body],
    align(right + horizon, text(size: 8.8pt, fill: soft)[(#num)]),
  )
]

// ---------- 定义 / 定理 / 引理 / 推论 ----------
#let infobox(kind, num, title, body, color: accent, fill: none) = {
  let bg = if fill == none { color.lighten(95%) } else { fill }
  block(
    width: 100%,
    above: 0.8em,
    below: 0.8em,
    fill: bg,
    stroke: (left: 2pt + color),
    inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, leading: 0.83em, spacing: 0.62em, justify: true)
    #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.6pt, fill: color)[#kind #num#if title != none [（#title）]]
    #h(0.45em)
    #body
  ]
}

#let defn(num, body, title: none) = infobox("定义", num, title, body)
#let thm(num, body, title: none) = infobox("定理", num, title, body, color: rgb("#7a3b1d"))
#let lem(num, body, title: none) = infobox("引理", num, title, body, color: rgb("#7a3b1d"))
#let cor(num, body, title: none) = infobox("推论", num, title, body, color: rgb("#7a3b1d"))

// ---------- 证明 ----------
#let proof(body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.65em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.84em, spacing: 0.58em, justify: true)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.5pt, fill: luma(72))[证明　]
  #body
  #h(0.35em)
  #box(baseline: -0.08em)[#text(fill: luma(60))[□]]
]

// ---------- 旁注 / 提示框 ----------
#let aside(body, kind: "注", color: accent, img: none, img-w: 30mm, fill: none) = {
  let bg = if fill == none { color.lighten(95%) } else { fill }
  block(
    width: 100%,
    above: 0.8em,
    below: 0.8em,
    fill: bg,
    stroke: (left: 2pt + color),
    inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.55em, justify: true)
    #set text(size: 9.25pt)
    #if img == none {
      [#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.1pt, fill: color)[#kind]　#body]
    } else {
      grid(
        columns: (1fr, auto),
        column-gutter: 0.85em,
        align: (left + top, right + top),
        [#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.1pt, fill: color)[#kind]　#body],
        image(figroot + img, width: img-w),
      )
    }
  ]
}

// ---------- 图（CeTZ / 重绘） ----------
#let figc(num, body, caption, width: 100%) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#block(width: width)[#body]]
  #v(0.38em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(64))[#if num != "" [#text(weight: "bold")[图 #num]　]#caption]
  ]
]

// ---------- 图（位图，中文图注） ----------
#let figimg(num, file, caption, width: 60%) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#image(figroot + file, width: width)]
  #v(0.32em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(64))[#if num != "" [#text(weight: "bold")[图 #num]　]#caption]
  ]
]

// ---------- 无编号插图（树、习题配图等） ----------
#let figplain(body, caption: none, width: 100%) = block(
  width: 100%,
  above: 0.7em,
  below: 0.7em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#block(width: width)[#body]]
  #if caption != none [
    #v(0.25em)
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 8.9pt, fill: luma(64))[#caption]
    ]
  ]
]

// ---------- 表题与表格 ----------
#let tabcap(num, caption) = block(
  width: 100%,
  above: 0.8em,
  below: 0.35em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(64))[#if num != "" [#text(weight: "bold")[表 #num]　]#caption]
  ]
]

// 三线表（真值表/运算表等）
#let ttable(cols, rows, cell-size: 8.9pt, col-gutter: 7pt, header: true) = {
  set text(size: cell-size)
  set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
  let hcells = if header {
    (table.header(..cols.map(c => text(weight: "bold")[#c])),)
  } else {
    cols
  }
  align(center, table(
    columns: cols.len(),
    align: center + horizon,
    inset: (x: col-gutter, y: 2.5pt),
    stroke: none,
    table.hline(stroke: 0.9pt),
    ..hcells,
    table.hline(stroke: 0.45pt + luma(150)),
    ..rows.flatten(),
    table.hline(stroke: 0.9pt),
  ))
}

// 通用数据表（带表头、网格线）
#let datatable(cols, rows, header-rows: 1, cell-size: 9pt, stroke-color: luma(185)) = {
  set text(size: cell-size)
  set par(first-line-indent: 0pt, leading: 0.7em, justify: false)
  align(center, table(
    columns: cols.len(),
    align: center + horizon,
    inset: (x: 5pt, y: 3pt),
    stroke: (x, y) => (
      top: if y <= header-rows { 0.75pt + accent } else { 0.35pt + stroke-color },
      bottom: if y == header-rows { 0.55pt + accent } else if y == 0 { 0.75pt + accent } else { 0.35pt + stroke-color },
      left: none,
      right: none,
    ),
    ..cols.map(c => text(weight: "bold")[#c]),
    ..rows.flatten(),
  ))
}

// ---------- 列表 ----------
#let bullets(items) = block(
  width: 100%,
  above: 0.35em,
  below: 0.45em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.83em, spacing: 0.52em, justify: true)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.34em,
    align: (left + top, left + top),
    ..items.map(it => (text(fill: accent)[•], it)).flatten(),
  )
]

#let nlist(items, start: 1) = block(
  width: 100%,
  above: 0.35em,
  below: 0.45em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.83em, spacing: 0.52em, justify: true)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.34em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (text(size: 9.8pt)[#(i + start).], it)).flatten(),
  )
]

#let alist(items, marks: ("a)", "b)", "c)", "d)", "e)", "f)", "g)", "h)")) = block(
  width: 100%,
  above: 0.28em,
  below: 0.38em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.83em, spacing: 0.48em, justify: true)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.3em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (marks.at(i, default: str(i + 1) + ")"), it)).flatten(),
  )
]

// ---------- 习题 ----------
#let exercises(body) = block(
  width: 100%,
  above: 0.9em,
  below: 0.6em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.84em, spacing: 0.66em, justify: true)
  #body
]

#let exhead(title: "习题") = block(
  width: 100%,
  above: 1.0em,
  below: 0.35em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 11.2pt, fill: accent)[#title]
]

#let prob(num, body) = block(
  width: 100%,
  above: 0.36em,
  below: 0.36em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.84em, spacing: 0.5em, justify: true)
  #grid(
    columns: (2.3em, 1fr),
    column-gutter: 0.5em,
    align: (right + top, left + top),
    text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent)[#num],
    body,
  )
]

// ---------- 代码块（带行号，便于与原书对照） ----------
#let codeblock(code, size: 8.5pt) = block(
  width: 100%,
  above: 0.65em,
  below: 0.65em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
  #show raw: set text(font: ("Consolas", "Noto Sans SC"), size: size)
  #raw(code, lang: "java", block: true)
]

// ---------- 主题页（封面装饰用） ----------
#let mp-panel(a: "p", b: "q", width: 5.6cm) = canvas({
  import draw: *
  let w = width / 1cm
  let h = 5.1
  rect((0, 0), (w, h), radius: 0.08, fill: white, stroke: (paint: accent, thickness: 1.1pt))
  content((w / 2, h - 0.82), text(size: 24pt, weight: "bold", fill: accent, {[#a]}))
  content((w / 2, h - 1.78), text(size: 18pt, {text(size: 18pt, fill: accent)[→]}))
  content((w * 0.76, h - 0.82), text(size: 24pt, weight: "bold", fill: accent, {[#b]}))
  content((w / 2, 2.55), text(size: 24pt, weight: "bold", fill: accent, {[#a]}))
  line((0.85, 2.05), (w - 0.85, 2.05), stroke: 1.05pt + accent)
  content((w / 2, 1.35), text(size: 24pt, weight: "bold", fill: accent, {[#b]}))
}, length: 1cm)
