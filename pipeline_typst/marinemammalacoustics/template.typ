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

// 封面装饰：喧闹海洋中的鲸与声波（CeTZ 原创示意）
#let cover-art() = canvas({
  import draw: *
  // 海水渐变层（横向条带）
  for i in range(0, 14) {
    let y0 = -2.2 + i * 0.32
    rect((-3.2, y0), (3.2, y0 + 0.32), fill: rgb("#e6f4f7").darken(i * 1.8%), stroke: none)
  }
  // 海面波纹
  for k in range(0, 3) {
    let pts = range(0, 61).map(j => {
      let x = -3.1 + j * 0.103
      (x, 1.92 - k * 0.14 + 0.06 * calc.sin(j * 0.5 + k * 1.1) + 0.03 * calc.sin(j * 0.93))
    })
    line(..pts, stroke: (paint: rgb("#1f7a8c").transparentize(35% + k * 15%), thickness: 0.8pt))
  }
  // 声波同心弧（鲸的声信号）
  for k in range(0, 4) {
    let r = 0.55 + k * 0.38
    let a0 = -58deg
    let a1 = 68deg
    let pts = range(0, 25).map(j => {
      let a = a0 + (a1 - a0) * j / 24
      (-0.55 + r * calc.cos(a), 0.55 + r * calc.sin(a) * 0.72)
    })
    line(..pts, stroke: (paint: accent2.transparentize(20% + k * 14%), thickness: 0.9pt))
  }
  // 鲸鱼轮廓（座头鲸简化侧影）
  let hull = (
    (-2.45, 0.18), (-2.05, 0.55), (-1.45, 0.72), (-0.80, 0.64), (-0.25, 0.38),
    (0.25, 0.28), (0.72, 0.34), (1.08, 0.50), (1.30, 0.66), (1.55, 0.52),
    (1.38, 0.20), (1.10, -0.02), (0.55, -0.18), (0.10, -0.24), (-0.45, -0.36),
    (-1.15, -0.48), (-1.80, -0.40), (-2.25, -0.18), (-2.45, 0.18)
  )
  line(..hull, close: true, fill: rgb("#2c6e8f").lighten(12%), stroke: (paint: accent, thickness: 1.0pt))
  // 腹部（浅色）
  let belly = (
    (-2.20, -0.10), (-1.65, -0.34), (-1.05, -0.40), (-0.45, -0.30), (0.10, -0.16),
    (0.55, -0.10), (0.10, -0.22), (-0.45, -0.34), (-1.15, -0.46), (-1.80, -0.38), (-2.20, -0.10)
  )
  line(..belly, close: true, fill: rgb("#cfe6ee"), stroke: none)
  // 胸鳍
  line((-1.15, -0.22), (-0.72, -0.62), (-0.48, -0.50), (-0.82, -0.26), close: true,
       fill: rgb("#3d83a3"), stroke: (paint: accent, thickness: 0.8pt))
  // 尾鳍
  line((1.10, 0.10), (1.62, 0.40), (1.92, 0.52), (1.66, 0.22), (1.86, -0.06), (1.42, 0.02), close: true,
       fill: rgb("#2c6e8f").lighten(8%), stroke: (paint: accent, thickness: 0.9pt))
  // 眼与腹褶
  circle((-2.00, 0.28), radius: 0.045, fill: accent)
  for k in range(0, 4) {
    bezier((-1.70 - k * 0.12, -0.24 + k * 0.03), (-1.35 - k * 0.12, -0.36 + k * 0.03),
           (-1.05 - k * 0.12, -0.36 + k * 0.03), (-0.75 - k * 0.12, -0.28 + k * 0.03),
           stroke: (paint: rgb("#7fb3c6"), thickness: 0.6pt))
  }
  // 气泡
  let bubbles = ((-2.35, 1.25, 0.07), (-2.05, 1.60, 0.05), (-1.72, 1.32, 0.04), (-2.55, 0.95, 0.05), (-1.42, 1.70, 0.035), (-0.95, 1.35, 0.05))
  for (bx, by, br) in bubbles {
    circle((bx, by), radius: br, stroke: (paint: accent2.transparentize(35%), thickness: 0.6pt), fill: none)
  }
  // 远处船舶剪影（噪声源）
  line((1.75, 1.90), (2.65, 1.90), (2.55, 1.78), (1.85, 1.78), close: true, fill: rgb("#8a4f2a").lighten(25%), stroke: none)
  rect((2.02, 1.90), (2.38, 2.05), fill: rgb("#8a4f2a").lighten(20%), stroke: none)
  rect((2.12, 2.05), (2.28, 2.16), fill: rgb("#8a4f2a").lighten(30%), stroke: none)
  for k in range(0, 3) {
    line((1.70 - k * 0.28, 1.86 - k * 0.10), (1.62 - k * 0.28, 1.86 - k * 0.10), stroke: (paint: rgb("#8a4f2a").transparentize(25% + k * 15%), thickness: 0.8pt))
  }
}, length: 1.72cm)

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
    align(center, body),
    align(right)[#text(size: 9.6pt)[(#num)]],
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
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.25em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18pt, fill: accent, it)
      #v(0.30em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.28em, below: 0.60em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12.8pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.46em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.38em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: accent2, it)
  ]
  show heading.where(level: 5): it => block(above: 0.8em, below: 0.34em)[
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
