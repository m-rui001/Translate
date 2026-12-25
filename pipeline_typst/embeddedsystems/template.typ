// ============================================================
//  《嵌入式系统设计：信息物理系统基础与物联网》中文译本
//  Peter Marwedel, Embedded System Design, 4th ed., Springer 2021
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#173f5f")
#let accent2 = rgb("#b5651d")
#let ink-soft = luma(92)
#let rule-gray = luma(178)
#let figroot = "figures/"

#let book(body) = {
  set document(
    title: "嵌入式系统设计：信息物理系统基础与物联网",
    author: "Peter Marwedel 著；坟头草 译",
  )
  set page(
    paper: "a4",
    margin: (inside: 2.05cm, outside: 1.75cm, top: 2.15cm, bottom: 1.95cm),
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

  // 章标题（一级）
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.15em, below: 1.35em, breakable: false)[
      #set par(first-line-indent: 0pt, justify: false)
      #text(size: 20.5pt, fill: accent, it.body)
      #v(0.32em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 节标题（二级）
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 13.6pt, fill: accent, it.body)
  ]
  // 小节标题（三级）
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 11.3pt, fill: rgb("#24496f"), it.body)
  ]
  // 四级标题（不进入目录）
  show heading.where(level: 4): it => block(above: 0.78em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 10.4pt, fill: rgb("#2d5478"), it.body)
  ]

  // 页眉：书名 + 当前章；页脚：页码
  set page(header: context {
    let p = counter(page).get().first()
    let hs = query(heading.where(level: 1))
    let cur = hs.find(h => h.location().page() == here().page())
    let before = hs.filter(h => h.location().page() < here().page())
    if cur != none or before.len() > 0 or p > 1 {
      let name = if cur != none { cur.body } else if before.len() > 0 { before.last().body } else { [嵌入式系统设计] }
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.9pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[嵌入式系统设计：信息物理系统基础与物联网],
        align(right)[#name],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })

  // 代码与原始文本
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.6pt)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: rgb("#f5f6f8"),
    stroke: (left: 1.6pt + accent.lighten(40%)),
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

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.55em,
  breakable: false,
)[
  #grid(
    columns: (1fr, 3.6em),
    align(center + horizon)[#body],
    align(right + horizon, text(size: 8.8pt, fill: ink-soft)[(#num)]),
  )
]

// ---------- 插图（裁切位图） ----------
#let fitimg(src, width: 72%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

#let fig(num, body, path, width: 72%) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center, fitimg(figroot + path, width: width))
  #v(0.28em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(64))[#text(weight: "bold")[图 #num]　#body]
  ]
]

// ---------- 插图（CeTZ 重绘） ----------
#let figc(num, body, content, width: 100%) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#block(width: width)[#content]]
  #v(0.38em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(64))[#text(weight: "bold")[图 #num]　#body]
  ]
]

// ---------- 表题 ----------
#let tabcap(num, body) = block(
  width: 100%,
  above: 0.85em,
  below: 0.4em,
  breakable: false,
  sticky: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(64))[#text(weight: "bold")[表 #num]　#body]
  ]
]

// ---------- 表注（来源/说明） ----------
#let tabnote(body) = block(
  width: 100%,
  above: 0.25em,
  below: 0.8em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #text(size: 8.4pt, fill: luma(82))[#body]
  ]
]

// ---------- 统一风格的表格 ----------
#let styletable(columns: auto, align: left + top, ..cells) = {
  set text(size: 9.2pt)
  set par(first-line-indent: 0pt, leading: 0.7em, justify: false)
  table(
    columns: columns,
    align: align,
    inset: (x: 5pt, y: 4pt),
    stroke: (x, y) => (
      top: if y == 0 { 0.9pt + accent } else { 0.35pt + luma(195) },
      bottom: if y == 0 { 0.65pt + accent } else { 0.35pt + luma(195) },
      left: none,
      right: none,
    ),
    ..cells.pos().map(c => if type(c) == array { c } else { (c,) }).flatten(),
  )
}

// ---------- 定义 / 定理 / 例 / 证明 ----------
#let infobox(kind, num, title, body, color: accent) = block(
  width: 100%,
  above: 0.75em,
  below: 0.75em,
  fill: color.lighten(94%),
  stroke: (left: 2pt + color),
  inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.65em, justify: true)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.6pt, fill: color)[#kind #num#if title != none and title != "" [（#title）]]
  #h(0.35em)
  #body
]

#let definition(num, title, body) = infobox("定义", num, title, body)
#let theorem(num, title, body) = infobox("定理", num, title, body, color: rgb("#7a3b1d"))
#let lemma(num, title, body) = infobox("引理", num, title, body, color: rgb("#7a3b1d"))
#let example(num, title, body) = infobox("例", num, title, body, color: rgb("#23605a"))
#let remark(num, title, body) = infobox("注", num, title, body, color: luma(90))
#let proof(body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.65em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.6em)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.5pt, fill: luma(70))[证明　]
  #body
  #h(0.4em)
  #text(fill: luma(60))[$square$]
]

// ---------- 列表 ----------
#let bullets(items) = block(
  width: 100%,
  above: 0.35em,
  below: 0.45em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.55em, justify: true)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.36em,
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
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.55em, justify: true)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.36em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (text(size: 9.8pt)[#(i + start).], it)).flatten(),
  )
]

// 字母/罗马编号列表（如 a), b)）
#let alist(items, marks: ("a)", "b)", "c)", "d)", "e)", "f)", "g)", "h)")) = block(
  width: 100%,
  above: 0.3em,
  below: 0.4em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.5em, justify: true)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.32em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (marks.at(i, default: str(i + 1) + ")"), it)).flatten(),
  )
]

// ---------- 习题 ----------
#let problems(body) = block(
  width: 100%,
  above: 0.8em,
  below: 0.6em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.84em, spacing: 0.7em, justify: true)
  #body
]

#let prob(num, body) = block(
  width: 100%,
  above: 0.42em,
  below: 0.42em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.84em, spacing: 0.55em, justify: true)
  #grid(
    columns: (2.2em, 1fr),
    column-gutter: 0.5em,
    align: (right + top, left + top),
    text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent)[#num],
    body,
  )
]

// ---------- 参考文献条目 ----------
#let bibitem(num, body) = block(
  width: 100%,
  above: 0.28em,
  below: 0.28em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.73em, spacing: 0.3em)
  #set text(size: 9.15pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    align: (right + top, left + top),
    [#num],
    body,
  )
]

#let refgroup(title) = block(
  width: 100%,
  above: 1.0em,
  below: 0.5em,
  breakable: false,
  sticky: true,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 11pt, fill: accent)[#title]
]

// ---------- 小工具 ----------
#let kw(term) = text(font: ("Noto Sans SC", "Times New Roman"), size: 0.96em, fill: rgb("#1d3550"))[#term]
#let term-en(en) = text(font: ("Times New Roman",), style: "italic", size: 0.95em)[#en]
