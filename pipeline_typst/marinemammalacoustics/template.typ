// ============================================================
//  《喧闹海洋中的海洋哺乳动物声学》
//  中文译本 —— 版式与组件
//  Marine Mammal Acoustics in a Noisy Ocean
//  Christine Erbe, Dorian Houser, Ann Bowles, Michael B. Porter (eds.)
//  ASA Press / Springer, 2025
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#0b4f6c")
#let accent2 = rgb("#1f7a8c")
#let accent3 = rgb("#8a4f2a")
#let ink-soft = luma(95)
#let rule-gray = luma(180)

// 封面装饰：喧闹海洋中的鲸与声波（CeTZ 手绘风格，平滑曲线）
#let cover-art() = canvas({
  import draw: *
  let deep = rgb("#1b5f7c")
  let deep2 = rgb("#154d65")
  let wavecol = rgb("#2f8aa3")
  let pale = rgb("#eaf4f7")
  // 背景圆角卡片
  rect((-3.55, -2.35), (3.55, 2.35), fill: pale, stroke: none, radius: 0.10)
  // 底部柔和水层（平滑波带）
  let band(base, amp, phase, col) = {
    let pts = ()
    for j in range(0, 61) {
      let x = -3.48 + 6.96 * j / 60
      let y = base + amp * calc.sin(x * 0.95 + phase) + 0.28 * amp * calc.sin(x * 2.1 + phase * 1.7)
      pts.push((x, y))
    }
    pts.push((3.48, -2.28))
    pts.push((-3.48, -2.28))
    line(..pts, close: true, fill: col, stroke: none)
  }
  band(-1.38, 0.20, 0.4, rgb("#dceef3"))
  band(-1.86, 0.16, 2.0, rgb("#cfe6ed"))
  // 海面波线
  for k in range(0, 3) {
    let pts = ()
    for j in range(0, 61) {
      let x = -3.45 + 6.9 * j / 60
      let y = 1.92 - k * 0.13 + 0.055 * calc.sin(x * 1.9 + k * 1.1) + 0.025 * calc.sin(x * 3.7 + k)
      pts.push((x, y))
    }
    line(..pts, stroke: (paint: wavecol.transparentize(42% + k * 14%), thickness: 0.8pt))
  }
  // 三次贝塞尔采样
  let cubic-pts(segs, n: 14) = {
    let pts = ()
    for (p0, p1, p2, p3) in segs {
      let start = if pts.len() == 0 { 0 } else { 1 }
      for k in range(start, n + 1) {
        let tt = k / n
        let u = 1 - tt
        pts.push((
          u*u*u * p0.at(0) + 3*u*u*tt * p1.at(0) + 3*u*tt*tt * p2.at(0) + tt*tt*tt * p3.at(0),
          u*u*u * p0.at(1) + 3*u*u*tt * p1.at(1) + 3*u*tt*tt * p2.at(1) + tt*tt*tt * p3.at(1),
        ))
      }
    }
    pts
  }
  // 声波弧线（从鲸头向左前方扩散）
  for k in range(0, 3) {
    let r = 0.42 + k * 0.33
    let pts = ()
    for j in range(0, 25) {
      let ang = (118 + 124 * j / 24) * 1deg
      pts.push((-2.43 + r * calc.cos(ang), 0.02 + r * calc.sin(ang)))
    }
    line(..pts, stroke: (paint: wavecol.transparentize(30% + k * 18%), thickness: 1.05pt))
  }
  // 鲸身平滑轮廓（面向左）
  let whale = cubic-pts((
    ((-2.55, -0.02), (-2.52, 0.30), (-2.28, 0.60), (-1.78, 0.68)),
    ((-1.78, 0.68), (-1.26, 0.77), (-0.68, 0.58), (-0.10, 0.44)),
    ((-0.10, 0.44), (0.48, 0.30), (1.05, 0.22), (1.50, 0.30)),
    ((1.50, 0.30), (1.80, 0.36), (2.12, 0.55), (2.42, 0.66)),
    ((2.42, 0.66), (2.28, 0.40), (2.12, 0.20), (2.02, 0.02)),
    ((2.02, 0.02), (2.22, -0.06), (2.42, -0.22), (2.52, -0.48)),
    ((2.52, -0.48), (2.20, -0.34), (1.86, -0.20), (1.52, -0.12)),
    ((1.52, -0.12), (1.12, -0.20), (0.62, -0.30), (0.02, -0.42)),
    ((0.02, -0.42), (-0.58, -0.55), (-1.25, -0.64), (-1.85, -0.50)),
    ((-1.85, -0.50), (-2.16, -0.43), (-2.38, -0.26), (-2.55, -0.02)),
  ), n: 16)
  line(..whale, close: true, fill: deep, stroke: (paint: deep2, thickness: 0.85pt))
  // 浅色腹部
  let belly = cubic-pts((
    ((-2.46, -0.10), (-2.34, -0.30), (-2.05, -0.42), (-1.60, -0.45)),
    ((-1.60, -0.45), (-1.00, -0.50), (-0.35, -0.46), (0.36, -0.34)),
    ((0.36, -0.34), (0.75, -0.28), (1.10, -0.22), (1.42, -0.12)),
    ((1.42, -0.12), (0.95, -0.24), (0.42, -0.34), (-0.10, -0.44)),
    ((-0.10, -0.44), (-0.70, -0.56), (-1.35, -0.64), (-1.90, -0.48)),
    ((-1.90, -0.48), (-2.20, -0.40), (-2.42, -0.26), (-2.46, -0.10)),
  ), n: 14)
  line(..belly, close: true, fill: rgb("#cfe7ee"), stroke: none)
  // 胸鳍
  let fin = cubic-pts((
    ((-1.15, -0.30), (-1.30, -0.56), (-1.38, -0.86), (-1.16, -1.10)),
    ((-1.16, -1.10), (-1.01, -0.79), (-0.86, -0.52), (-0.82, -0.27)),
    ((-0.82, -0.27), (-0.93, -0.28), (-1.05, -0.29), (-1.15, -0.30)),
  ), n: 12)
  line(..fin, close: true, fill: rgb("#1b607b"), stroke: (paint: deep2, thickness: 0.7pt))
  // 眼与嘴
  circle((-2.12, 0.17), radius: 0.045, fill: deep2)
  circle((-2.135, 0.185), radius: 0.013, fill: white)
  let mouth = cubic-pts((((-2.52, -0.04), (-2.41, -0.05), (-2.29, -0.07), (-2.19, -0.09)),), n: 10)
  line(..mouth, stroke: (paint: deep2, thickness: 0.65pt))
  // 喉部腹褶
  for k in range(0, 4) {
    let pleat = cubic-pts(((
      (-2.28 + 0.02 * k, -0.12 - 0.028 * k),
      (-2.02, -0.20 - 0.045 * k),
      (-1.65, -0.28 - 0.035 * k),
      (-1.30 + 0.04 * k, -0.35 + 0.01 * k),
    ),), n: 8)
    line(..pleat, stroke: (paint: rgb("#8ebdcd").transparentize(35%), thickness: 0.5pt))
  }
  // 气泡
  let bubbles = (
    (-2.78, 1.05, 0.070), (-2.45, 1.37, 0.052), (-2.10, 1.16, 0.045),
    (-2.98, 0.72, 0.050), (-1.70, 1.47, 0.040), (-1.38, 1.22, 0.048),
    (-0.92, 1.47, 0.035), (-2.62, 1.68, 0.038),
  )
  for (bx, by, br) in bubbles {
    circle((bx, by), radius: br, stroke: (paint: wavecol.transparentize(30%), thickness: 0.65pt), fill: rgb("#ffffff").transparentize(55%))
  }
  // 远处的小船（噪声源，剪影）
  let hull = cubic-pts((
    ((2.05, 1.96), (2.18, 1.88), (2.72, 1.88), (2.88, 1.96)),
    ((2.88, 1.96), (2.80, 1.86), (2.72, 1.82), (2.58, 1.81)),
    ((2.58, 1.81), (2.32, 1.79), (2.14, 1.84), (2.05, 1.96)),
  ), n: 10)
  line(..hull, close: true, fill: rgb("#b67c55"), stroke: none)
  rect((2.38, 1.94), (2.58, 2.02), fill: rgb("#c6936d"), stroke: none)
  rect((2.43, 2.02), (2.50, 2.10), fill: rgb("#d3a580"), stroke: none)
  // 船后淡淡的水波
  for k in range(0, 2) {
    let pts = ()
    for j in range(0, 15) {
      let x = 1.55 - k * 0.22 - j * 0.055
      pts.push((x, 1.86 - k * 0.07 - 0.02 * calc.sin(j * 0.8)))
    }
    line(..pts, stroke: (paint: wavecol.transparentize(55% + k * 12%), thickness: 0.65pt))
  }
}, length: 2.0cm)

#let cover-page() = {
  page(numbering: none, header: none, margin: (x: 2.0cm, y: 1.9cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(0.7cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10.5pt, fill: accent2, tracking: 2.5pt)[海洋声学译丛]
    ]
    #v(0.50em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 29pt, weight: "bold", fill: accent)[喧闹海洋中的]
    ]
    #v(0.10em)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 29pt, weight: "bold", fill: accent)[海洋哺乳动物声学]
    ]
    #v(0.55em)
    #align(center)[#line(length: 42%, stroke: 1.1pt + accent2)]
    #v(0.50em)
    #align(center)[
      #text(font: "Times New Roman", size: 12pt, fill: luma(65))[Marine Mammal Acoustics in a Noisy Ocean]
    ]
    #v(0.65em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[克里斯蒂娜·埃尔贝　多里安·豪泽　安·鲍尔斯　迈克尔·B·波特　编]
    ]
    #v(0.25em)
    #align(center)[
      #text(font: "Times New Roman", size: 9.5pt, fill: luma(75))[Christine Erbe · Dorian Houser · Ann Bowles · Michael B. Porter]
    ]
    #v(0.45em)
    #align(center)[
      #text(size: 11pt, fill: luma(55))[坟头草　译]
    ]
    #v(0.35cm)
    #align(center)[
      #box(width: 14.2cm, height: 9.4cm)[#align(center + horizon)[#cover-art()]]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(100))[ASA Press / Springer，2025　·　DOI: 10.1007/978-3-031-77022-7]
    ]
    #v(0.25em)
    #align(center)[
      #text(size: 8.5pt, fill: luma(120))[CC BY 4.0　·　据原书英文开放获取版译出]
    ]
  ]
}

#let title-page() = {
  page(numbering: none, header: none)[
    #set par(first-line-indent: 0pt)
    #v(2.2cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[喧闹海洋中的海洋哺乳动物声学]
      #v(0.7em)
      #text(font: "Times New Roman", size: 11.5pt, fill: luma(75))[Marine Mammal Acoustics in a Noisy Ocean]
      #v(1.7em)
      #text(size: 11.5pt)[克里斯蒂娜·埃尔贝　多里安·豪泽　安·鲍尔斯　迈克尔·B·波特　编]
      #v(0.35em)
      #text(font: "Times New Roman", size: 10pt, fill: luma(80))[Christine Erbe · Dorian Houser · Ann Bowles · Michael B. Porter (eds.)]
      #v(0.5em)
      #text(size: 11.5pt)[坟头草　译]
    ]
    #v(1.2cm)
    #pad(left: 1.1cm, right: 1.1cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em, justify: true)
      #text(size: 9.3pt, fill: luma(70))[
        本书据 Christine Erbe、Dorian Houser、Ann Bowles 与 Michael B. Porter 编 *Marine Mammal Acoustics in a Noisy Ocean*（Cham: ASA Press / Springer, 2025；#link("https://doi.org/10.1007/978-3-031-77022-7")[doi:10.1007/978-3-031-77022-7]）译出。原书以 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议发布，插图版权与授权信息见各图注。译文保留原著署名；物种学名、文献引用与专有名词首次出现时附原文，位图数据图沿用原书并作紧边界裁切，关键声学示意图以 CeTZ 重绘并配中文标注。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

// 图（位图，中文图注）
#let fig(num, src, cap, width: 88%, maxh: 11.6cm) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: true,
  gap: 0.30em,
  align(center, image(src, width: width, height: maxh, fit: "contain")),
  caption: [#text(weight: "bold", fill: luma(30))[图 #num]　#cap],
)

// 图（CeTZ 重绘，中文标注）
#let fig-cetz(num, body, cap, width: 12.4cm, maxh: 11.4cm) = figure(
  kind: image,
  numbering: none,
  supplement: none,
  outlined: true,
  gap: 0.32em,
  align(center, box(width: width, height: maxh)[#align(center + horizon, body)]),
  caption: [#text(weight: "bold", fill: luma(30))[图 #num]　#cap],
)

// 表（中文表题在表上方）
#let tbl(num, cap, body) = block(
  above: 1.0em,
  below: 1.05em,
  breakable: true,
  width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
  #align(center, block(width: 90%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.2pt, fill: luma(35))[#text(weight: "bold")[表 #num]　#cap]
  ])
  #v(0.35em)
  #align(center, body)
]

// 行间公式（右侧编号）
#let eqn(num, body) = block(above: 0.85em, below: 0.85em, width: 100%)[
  #set par(first-line-indent: 0pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.6em,
    align(center + horizon, body),
    align(right + horizon)[#text(size: 9.6pt)[(#num)]],
  )
]

// 参考文献外层
#let refs-wrap(body) = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.50em, justify: true)
  #set text(size: 9.2pt)
  #body
]

// 参考文献列表（两列网格，编号/作者与题名分列）
#let reflist(..items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.45em,
  row-gutter: 0.34em,
  align: (right + top, left + top),
  ..items.pos().map(it => (
    text(font: "Times New Roman", size: 8.8pt)[#it.at(0)],
    text(font: "Times New Roman", size: 9.1pt, fill: luma(25))[#it.at(1)],
  )).flatten(),
)

// 章首元信息（英文原题、作者；不入目录）
#let chap-meta(en-title, authors) = align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
  #text(font: "Times New Roman", size: 10.2pt, style: "italic", fill: luma(85))[#en-title]
  #v(0.25em)
  #text(size: 9.8pt, fill: luma(70))[#authors]
]

// 摘要框
#let abstract-box(body) = block(
  width: 100%,
  above: 0.9em,
  below: 1.1em,
  inset: (x: 0.2cm, y: 0.15em),
)[
  #set par(first-line-indent: (amount: 2em, all: true), justify: true, leading: 0.78em, spacing: 0.45em)
  #set text(size: 9.6pt)
  #block(inset: (left: 0.55em), stroke: (left: 1.2pt + accent2), width: 100%)[
    #body
  ]
]

// 关键词行
#let keywords(body) = block(
  above: 0.2em,
  below: 0.85em,
  width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.4em)
  #set text(size: 9.4pt, fill: luma(40))
  #text(weight: "bold")[关键词：] #body
]

#let footnote-style() = {
  show footnote.entry: set text(size: 8.1pt, fill: luma(55))
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
}


// 章节标题辅助函数（单行标题，进入书签与目录）
#let section(num, title) = heading(level: 2, outlined: true)[#num　#title]
#let subsection(num, title) = heading(level: 3, outlined: true)[#num　#title]
#let minor(num, title) = heading(level: 4, outlined: true)[#num　#title]

// 表格（Markdown 式竖线行，自动解析单元格；用于章节内容）
#let table-trans(num, cap, rows, fontsize: 8pt) = {
  let lines = rows.trim().split("\n").map(l => l.trim()).filter(l => l != "")
  let data = lines.map(l => l.split("|").map(c => eval(c.trim(), mode: "markup")))
  let n = data.at(0).len()
  block(above: 0.9em, below: 1.0em, width: 100%, breakable: true)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
    #align(center)[#text(size: 9.2pt, weight: "bold")[#num]　#text(size: 9.2pt)[#cap]]
    #v(0.3em)
    #align(center)[
      #table(
        columns: n,
        inset: 2.6pt,
        stroke: 0.4pt + luma(160),
        table.header(..data.at(0).map(c => text(size: fontsize, weight: "bold", c))),
        ..data.slice(1).flatten().map(c => text(size: fontsize, c)),
      )
    ]
  ]
}

// 术语表条目
#let glossary-item(term, def) = block(above: 0.42em, below: 0.30em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.36em)
  #text(size: 9.6pt, weight: "bold")[#term]　#text(size: 9.6pt)[#def]
]

#let book-title = "喧闹海洋中的海洋哺乳动物声学"

#let book(body) = {
  set document(title: book-title, author: "Christine Erbe, Dorian Houser, Ann Bowles, Michael B. Porter")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.9cm, top: 2.15cm, bottom: 2.0cm),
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
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.25em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18pt, fill: accent, it)
      #v(0.30em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.28em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12.8pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: accent2, it)
  ]
  show heading.where(level: 5): it => block(above: 0.8em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.2pt, style: "italic", it)
  ]

  // 图与表
  show figure: set block(above: 0.95em, below: 1.0em, breakable: false)
  show figure.caption: set text(size: 9.0pt, fill: luma(45))
  show figure.caption: set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  show figure.caption: it => align(center, block(width: 88%, it))
  show math.equation.where(block: true): set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.42em)
  show table.cell: set text(size: 8.6pt)
  show table: set text(size: 8.6pt)

  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))

  footnote-style()

  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      set text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 7.8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[喧闹海洋中的海洋哺乳动物声学],
        align(right)[#if hs.len() > 0 { hs.last().body } else []],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}
