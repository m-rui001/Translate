// 开放岩石学：统一版式模板
// 字体栈：西文 Times New Roman 在前，中文回退思源宋体；标题用思源黑体
#let book(body) = {
  set document(
    title: "开放岩石学：火成岩与变质岩及其过程导论",
    author: "Dexter Perkins（德克斯特·珀金斯）",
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
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.65em, spacing: 0.55em)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.4em, below: 1.2em, width: 100%)[
      #set text(size: 17pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 2): it => {
    block(above: 1.1em, below: 0.5em, width: 100%)[
      #set text(size: 12.6pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 3): it => {
    block(above: 0.85em, below: 0.4em, width: 100%)[
      #set text(size: 11pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 4): it => {
    block(above: 0.7em, below: 0.3em, width: 100%)[
      #set text(size: 10.4pt, weight: "bold")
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
  body
}

// 标题辅助函数
#let ch-title(t) = heading(level: 1, t)
#let sec(t) = heading(level: 2, t)
#let subsec(t) = heading(level: 3, t)
#let subsubsec(t) = heading(level: 4, t)

// 插图：fig("p007_0", [图注], width: 60%)
#let fig(id, caption, width: none) = {
  let path = "figures/" + id + ".jpg"
  figure(
    image(path, width: if width == none { 68% } else { width }),
    caption: caption,
    numbering: none,
    supplement: none,
    gap: 0.5em,
  )
}

// 并排双图：两个图共用一个图注块
#let figrow2(id1, id2, caption, w1: 46%, w2: 46%) = {
  figure(
    grid(
      columns: (1fr, 1fr),
      column-gutter: 0.6em,
      align: center + horizon,
      image("figures/" + id1 + ".jpg", width: w1),
      image("figures/" + id2 + ".jpg", width: w2),
    ),
    caption: caption,
    numbering: none,
    supplement: none,
    gap: 0.5em,
  )
}

#let figrow3(id1, id2, id3, caption, w: 31%) = {
  figure(
    grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 0.5em,
      align: center + horizon,
      image("figures/" + id1 + ".jpg", width: w),
      image("figures/" + id2 + ".jpg", width: w),
      image("figures/" + id3 + ".jpg", width: w),
    ),
    caption: caption,
    numbering: none,
    supplement: none,
    gap: 0.5em,
  )
}

// 表注与表格
#let tabcap(body) = block(width: 88%, above: 0.5em, below: 0.9em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.2pt)
  #body
])

#let th(body) = text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.2pt, body)

// 无序列表（grid 两列）
#let blist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.4em)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    row-gutter: 0.4em,
    align: (left + top, left + top),
    ..arr.map(it => ([•], block(width: 100%, it))).flatten(),
  )
}

// 有序列表（grid 两列）
#let nlist(..items) = {
  let arr = items.pos()
  set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.4em)
  let cells = ()
  for (i, it) in arr.enumerate() {
    cells.push(text(font: ("Times New Roman", "Noto Serif SC"))[#(i + 1).])
    cells.push(block(width: 100%, it))
  }
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.4em,
    align: (left + top, left + top),
    ..cells,
  )
}

// 关键概念框
#let keybox(body) = block(
  width: 100%,
  stroke: (left: 2.5pt + rgb("#7a5a2e")),
  fill: rgb("#f6f1e7"),
  inset: (x: 0.9em, y: 0.6em),
  above: 0.9em,
  below: 0.9em,
  radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.45em)
  #block(below: 0.35em)[#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.4pt, fill: rgb("#5c421d"))[关键概念]]
  #body
]

// 专题框
#let expbox(title, body) = block(
  width: 100%,
  stroke: (left: 2.5pt + rgb("#3b6ea5")),
  fill: rgb("#eef3f8"),
  inset: (x: 0.9em, y: 0.65em),
  above: 0.9em,
  below: 0.9em,
  radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
  #block(below: 0.4em)[#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10.6pt, fill: rgb("#234d78"), title)]
  #body
]

// 封面
#let cover() = [
  #set page(numbering: none, margin: (x: 2.2cm, y: 2.4cm))
  #align(center)[
    #v(1.4cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 13pt, fill: rgb("#4a4a4a"))[Dexter Perkins 著]
    #v(1.0cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 29pt, weight: "bold", fill: rgb("#1d3f63"))[开放岩石学]
    #v(0.45cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 16pt, weight: "bold", fill: rgb("#1d3f63"))[火成岩与变质岩及其过程导论]
    #v(0.75cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt)[*Petrology: An Introduction to Igneous*]
    #linebreak()
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt)[*and Metamorphic Rocks and Processes*]
    #v(0.45cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 11.5pt)[2022 年更新版 · 原书为开放获取教材]
    #v(0.9cm)
    #image("figures/p003_0.jpg", width: 72%)
    #v(0.55cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 9.6pt, fill: rgb("#555555"))[褶皱的太古代片麻岩，怀俄明州提顿山脉；照片视场约 60 cm]
    #v(0.9cm)
    #line(length: 50%, stroke: 0.6pt + rgb("#8aa4bd"))
    #v(0.55cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 14.5pt)[坟头草 译]
    #v(0.3cm)
    #text(size: 9.6pt, fill: rgb("#555555"))[中文译本 · 依据 CC BY-NC-SA 4.0 许可译出]
    #v(1.2cm)
  ]
  #align(center)[
    #text(size: 9pt, fill: rgb("#666666"))[原书：Dexter Perkins, *Petrology: An Introduction to Igneous and Metamorphic Rocks and Processes*, University of North Dakota, 2022]
  ]
]
