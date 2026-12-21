// ============================================================
//  《技术科学的大陆哲学》中文译本 —— 版式与组件
//  Hub Zwart, Continental Philosophy of Technoscience (Springer, 2022)
//  Typst 0.15.1
// ============================================================

#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#173a5e")
#let accent2 = rgb("#2d6392")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(175)

#let book(body) = {
  set document(
    title: "技术科学的大陆哲学",
    author: "胡布·兹瓦特（Hub Zwart）著；坟头草 译",
  )
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.1cm, bottom: 2.0cm),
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

  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 章标题（一级）
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.6em, below: 1.7em, breakable: false)[
      #set par(first-line-indent: 0pt)
      #text(size: 18.5pt, fill: accent, it.body)
      #v(0.42em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 节标题（二级）
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.68em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it.body)
  ]
  // 小节标题（三级）
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it.body)
  ]

  // 页眉：书名 + 章名
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let chs = query(heading.where(level: 1).before(here()))
      let name = if chs.len() > 0 { chs.last().body } else { [技术科学的大陆哲学] }
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[技术科学的大陆哲学],
        align(right)[#name],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })

  // 脚注
  set footnote(numbering: "1")
  show footnote.entry: it => block(width: 100%, above: 0.35em, below: 0.3em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
    #set text(size: 8.6pt, fill: luma(55))
    #it
  ]

  body
}

// ---------- 图注组件（本书无图，保留备用） ----------
#let figcap(num, body) = block(
  width: 100%,
  above: 0.5em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(68))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 参考文献条目 ----------
#let bibentry(body) = block(
  width: 100%,
  above: 0.22em,
  below: 0.22em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  #set text(size: 8.9pt)
  #grid(
    columns: (1.1em, 1fr),
    column-gutter: 0.2em,
    [],
    body,
  )
]

// ---------- 编号/项目列表 ----------
#let numlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.5em)
  for (i, it) in items.pos().enumerate() {
    grid(
      columns: (1.5em, 1fr),
      column-gutter: 0.35em,
      align: (right + top, left + top),
      text(fill: accent)[#(i + 1).],
      it,
    )
  }
}

#let bulletlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.5em)
  for it in items.pos() {
    grid(
      columns: (0.9em, 1fr),
      column-gutter: 0.35em,
      align: (center + top, left + top),
      text(fill: accent)[•],
      it,
    )
  }
}

// ---------- 引文块 ----------
#let quote(body) = block(
  width: 100%,
  inset: (left: 2em, right: 0.5em, y: 0.15em),
  above: 0.65em,
  below: 0.65em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em, justify: true)
  #set text(size: 9.7pt)
  #body
]


// ---------- 拉康话语象限图（CeTZ 重绘）----------
#let discourse(cells) = align(center)[#v(0.15em)#canvas(length: 1cm, {
  let W = 8.6
  let H = 2.35
  let stroke-main = 0.65pt + accent
  let stroke-thin = 0.45pt + rule-gray
  draw.line((0, 0), (W, 0), stroke: stroke-main)
  draw.line((0, -H), (W, -H), stroke: stroke-thin)
  draw.line((0, -2 * H), (W, -2 * H), stroke: stroke-main)
  draw.line((0, 0), (0, -2 * H), stroke: stroke-main)
  draw.line((W, 0), (W, -2 * H), stroke: stroke-main)
  draw.line((W / 2, 0), (W / 2, -2 * H), stroke: stroke-thin)
  for (i, c) in cells.enumerate() {
    let col = calc.rem(i, 2)
    let row = calc.floor(i / 2)
    draw.content((W / 2 * (col + 0.5), -H * (row + 0.5)), text(size: 10.2pt, c), anchor: "center")
  }
})#v(0.25em)]

// ---------- 四种话语的依次旋转（CeTZ 重绘）----------
#let discourse-cycle() = align(center)[#v(0.2em)#canvas(length: 1cm, {
  let labels = (
    (([$S_1$], [$S_2$]), ([\$], [$a$])),
    (([$S_2$], [$a$]), ([$S_1$], [\$])),
    (([\$], [$S_1$]), ([$a$], [$S_2$])),
    (([$a$], [\$]), ([$S_2$], [$S_1$])),
  )
  let W = 3.5
  let H = 1.9
  let gap = 0.42
  for (k, rows) in labels.enumerate() {
    let x = k * (W + gap)
    draw.line((x, 0), (x + W, 0), stroke: 0.6pt + accent)
    draw.line((x, -H / 2), (x + W, -H / 2), stroke: 0.4pt + rule-gray)
    draw.line((x, -H), (x + W, -H), stroke: 0.6pt + accent)
    draw.line((x, 0), (x, -H), stroke: 0.6pt + accent)
    draw.line((x + W, 0), (x + W, -H), stroke: 0.6pt + accent)
    for r in range(2) {
      let y = -(r + 0.5) * H / 2
      draw.content((x + 0.62, y), text(size: 9.2pt, rows.at(r).at(0)), anchor: "center")
      draw.content((x + W - 0.62, y), text(size: 9.2pt, rows.at(r).at(1)), anchor: "center")
      draw.content((x + W / 2, y), text(size: 10pt, fill: accent, [→]), anchor: "center")
    }
  }
})#v(0.25em)]
