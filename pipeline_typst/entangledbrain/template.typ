// ============================================================
//  《纠缠的大脑》中文译本 —— 版式与自定义组件
//  Luiz Pessoa, The Entangled Brain (MIT Press, 2022)
//  Typst 0.15.1
// ============================================================

#let accent = rgb("#1f4e79")
#let accent2 = rgb("#b5651d")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(180)

#let running-header = context {
  let p = counter(page).get().first()
  if p > 1 {
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, fill: ink-soft)
    grid(
      columns: (1fr, auto),
      align(left)[纠缠的大脑：知觉、认知与情绪如何交织],
      align(right)[Luiz Pessoa 著　坟头草 译],
    )
    v(-3pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
}

#let body-margin = (inside: 2.15cm, outside: 1.85cm, top: 2.25cm, bottom: 2.0cm)

#let book(body) = {
  set document(title: "纠缠的大脑：知觉、认知与情绪如何交织", author: "Luiz Pessoa")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Times New Roman", "Noto Serif SC", "SimSun"),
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
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, leading: 0.8em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.35em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 20.5pt, fill: accent, it)
      #v(0.35em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.68em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.8pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.6pt, fill: rgb("#24496f"), it)
  ]
  // 页眉与页码
  set page(header: running-header)
  show figure: set block(breakable: false)
  set figure(gap: 0.55em)
  show figure.caption: set text(size: 9.2pt, fill: luma(65))
  show figure.caption: it => align(center, block(width: 88%, {
    set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
    it
  }))
  show ref: set text(fill: accent)
  body
}

// ---------- 章首导语 ----------
#let lead(body) = block(
  width: 100%,
  stroke: (left: 1.8pt + accent.lighten(35%)),
  inset: (left: 0.85em, right: 0.4em, top: 0.1em, bottom: 0.1em),
  above: 0.55em,
  below: 1.0em,
  breakable: true,
)[
  #set text(size: 10.2pt, fill: luma(45))
  #body
]

// ---------- 位图插图（紧边界裁切，中文图注） ----------
#let figx(id, path, cap, width: 78%) = figure(
  image(if path.starts-with("../") { path.slice(3) } else { path }, width: width),
  caption: [#text(weight: "bold", fill: accent)[图 #id]　#cap],
  numbering: none,
)

// ---------- CeTZ 重绘插图 ----------
#let cfig(id, cap, drawing, width: 72%) = figure(
  align(center, box(width: width, drawing)),
  caption: [#text(weight: "bold", fill: accent)[图 #id]　#cap],
  numbering: none,
)

// ---------- 项目列表（grid 两列，避免悬挂缩进错位） ----------
#let bullets(..items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.55em,
  row-gutter: 0.45em,
  align: (left + top, left + top),
  ..items.pos().map(it => ([•], it)).flatten()
)

// ---------- 小标签 ----------
#let tag(body) = box(
  fill: accent-soft,
  inset: (x: 0.35em, y: 0.08em),
  radius: 2pt,
  text(fill: accent, size: 0.92em, body),
)

// ---------- 引文块 ----------
#let quote-block(body) = block(
  width: 90%,
  inset: (left: 1.1em, right: 0.6em, top: 0.5em, bottom: 0.5em),
  stroke: (left: 1.8pt + accent2),
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.8pt, fill: luma(50))
  #body
]
