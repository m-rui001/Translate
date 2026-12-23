#import "figures.typ": figdata

// ===== 全书统一版式（通过 #show: book 生效）=====
#let book(body) = {
  set document(
    title: "人机交互导论（坟头草译）",
    author: "Kasper Hornbæk, Per Ola Kristensson, Antti Oulasvirta（坟头草 译）",
  )
  set page(
    paper: "a4",
    margin: (x: 2.25cm, top: 2.35cm, bottom: 2.2cm),
    numbering: "1",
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
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.55em)
  show heading.where(level: 1): it => {
    block(above: 0.55em, below: 1.15em, width: 100%)[
      #set text(size: 18pt, weight: "bold", fill: rgb("#1f3345"))
      #it
    ]
  }
  show heading.where(level: 2): it => {
    block(above: 1.2em, below: 0.55em, width: 100%)[
      #set text(size: 13pt, weight: "bold", fill: rgb("#23384d"))
      #it
    ]
  }
  show heading.where(level: 3): it => {
    block(above: 0.95em, below: 0.45em, width: 100%)[
      #set text(size: 11.3pt, weight: "bold", fill: rgb("#28425a"))
      #it
    ]
  }
  show figure: set block(breakable: false)
  show figure.caption: it => block(width: 88%, align(left)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
    #set text(size: 9.2pt)
    #it.body
  ])
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  show footnote.entry: set text(size: 8.6pt)
  set list(marker: [•], indent: 1.05em, body-indent: 0.55em, spacing: 0.45em)
  set enum(indent: 1.05em, body-indent: 0.55em, spacing: 0.45em, numbering: "1.")
  show list: set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.35em)
  show enum: set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.35em)
  body
}

// ===== 章首 =====
#let chapter(n, zh, en: none) = {
  pagebreak(weak: true)
  v(0.25cm)
  heading(level: 1, outlined: true, bookmarked: true)[第 #n 章　#zh]
  if en != none {
    block(above: 0.1em, below: 0.95em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.2pt, fill: rgb("#5f6b75"), style: "italic")[#en]
    ]
  }
  v(0.1em)
}

// ===== 部分扉页 =====
#let partpage(part, zh, en) = {
  pagebreak(weak: true)
  v(4.4cm)
  align(center)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 11.5pt, weight: "bold", fill: rgb("#8a6a35"), tracking: 0.12em)[#part]
  ]
  v(0.4cm)
  align(center)[
    #heading(level: 1, outlined: true, bookmarked: true)[#part　#zh]
  ]
  v(0.35cm)
  align(center)[
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 11.5pt, fill: rgb("#5f6b75"), style: "italic")[#en]
  ]
  v(0.9cm)
  align(center)[
    #line(length: 26%, stroke: 0.5pt + rgb("#a08a63"))
  ]
}

// ===== 插图：矢量 SVG 保留原图，中文标注叠加；位图直接使用裁图 =====
#let figscale = 1.279

#let figrender(id) = {
  let d = figdata.at(id)
  let W = d.w * figscale
  let H = d.h * figscale
  if W > 467.7 {
    W = 467.7
    H = d.h * (467.7 / (d.w * figscale)) * figscale
  }
  let k = W / d.w
  box(width: W * 1pt, height: H * 1pt, {
    if d.rot {
      // 原书整页横排图：顺时针旋转 90° 后按宽高比排入
      place(top + left, dx: (W + H) / 2 * 1pt, rotate(90deg, origin: top + left, image(d.file, width: H * 1pt)))
    } else {
      place(top + left, image(d.file, width: W * 1pt))
    }
    for (bb, sz, bold, bg, txt) in d.labels {
      let (x0, y0, x1, y1) = bb
      let dx = (x0 - d.x0) * k
      let dy = (y0 - d.y0) * k
      let lw = (x1 - x0) * k
      let lh = (y1 - y0) * k
      if bg != none {
        place(top + left, dx: (dx - 0.8) * 1pt, dy: (dy - 0.3) * 1pt,
          rect(width: (lw + 1.6) * 1pt, height: (lh + 0.6) * 1pt, fill: rgb(bg.at(0), bg.at(1), bg.at(2)), stroke: none))
      }
      let s0 = sz * k * 0.96
      let stxt = if type(txt) == str { txt } else { repr(txt) }
      let ncj = stxt.matches(regex("[\u{2e80}-\u{10ffff}]")).len()
      let noth = stxt.clusters().len() - ncj
      let want = (ncj * 0.98 + noth * 0.56) * s0
      let fs2 = s0
      let bw = lw
      if want > lw - 0.6 {
        if want <= lw * 1.45 {
          bw = want + 0.6
        } else {
          bw = lw * 1.45
          fs2 = s0 * (lw * 1.42) / want
        }
      }
      place(top + left, dx: (dx + lw / 2 - bw / 2) * 1pt, dy: dy * 1pt,
        box(width: bw * 1pt, height: lh * 1pt, align(center + horizon,
          text(font: ("Noto Sans SC", "Times New Roman"), size: fs2 * 1pt,
            weight: if bold { "bold" } else { "regular" },
            fill: rgb("#111111"), stxt))))
    }
  })
}

#let fig(id, caption) = figure(
  block(width: 100%, align(center, figrender(id))),
  caption: caption,
  numbering: none,
  supplement: none,
  gap: 0.6em,
)

#let figimg(id, width: 100%) = figure(
  block(width: width, align(center, figrender(id))),
  caption: none,
  numbering: none,
  supplement: none,
)

// ===== 图注/表注/公式 =====
#let tcap(body) = block(width: 88%, above: 0.45em, below: 0.55em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.2pt)
  #body
])

#let th(body) = text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 8.9pt, body)

#let tbl(body) = {
  set text(size: 8.9pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.3em)
  body
}

#let eqn(num, body) = block(width: 100%, above: 0.62em, below: 0.62em, {
  set par(first-line-indent: 0pt, justify: false)
  align(center, body)
  place(right + horizon, text(size: 9.4pt)[(#num)])
})

// ===== 论文案例框 =====
#let paperbox(title, body, breakable: true) = block(
  width: 100%,
  fill: rgb("#f5f2ea"),
  stroke: (left: 2.5pt + rgb("#8a6a35")),
  inset: (x: 0.85em, y: 0.65em),
  above: 0.9em,
  below: 0.9em,
  radius: 2pt,
  breakable: breakable,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.45em)
  #block(below: 0.4em)[#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.2pt, fill: rgb("#6b4f1d"), title)]
  #body
]

// ===== 封面 =====
#let cover() = [
  #align(center)[
    #v(2.4cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 12.5pt, fill: rgb("#444444"))[Kasper Hornbæk　Per Ola Kristensson　Antti Oulasvirta　著]
    #v(1.5cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 34pt, weight: "bold", fill: rgb("#1f3345"))[人机交互导论]
    #v(0.7cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, fill: rgb("#333333"))[*Introduction to Human-Computer Interaction*]
    #v(1.0cm)
    #line(length: 46%, stroke: 0.7pt + rgb("#8a6a35"))
    #v(0.7cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, fill: rgb("#555555"))[牛津大学出版社 · 2025]
    #v(2.2cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 16pt)[坟头草　译]
    #v(0.4cm)
    #text(size: 10pt, fill: rgb("#555555"))[中文译本 · 依据 CC BY-NC-ND 4.0 许可译出]
  ]
  #align(center)[
    #v(2.0cm)
    #text(size: 9.3pt, fill: rgb("#666666"))[原书：Kasper Hornbæk, Per Ola Kristensson, and Antti Oulasvirta, *Introduction to Human-Computer Interaction*, Oxford University Press, 2025]
  ]
]
