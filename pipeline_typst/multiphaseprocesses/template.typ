#import "@preview/chemformula:0.1.3": ch as chem

#import "figures.typ": figmeta
#import "@preview/cetz:0.5.0": canvas, draw

// ===== 全书统一版式（通过 #show: book 生效）=====
#let book(body) = {
  set document(
    title: "多相液体系统中的集成化学过程：从化学反应到过程设计与操作",
    author: "Matthias Kraume, Sabine Enders, Anja Drews, Reinhard Schomäcker, Sebastian Engell, Kai Sundmacher（编）",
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
    leading: 0.86em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.65em, spacing: 0.55em)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.8em, below: 1.3em, width: 100%)[
      #set text(size: 17pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 2): it => {
    block(above: 1.1em, below: 0.55em, width: 100%)[
      #set text(size: 13pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 3): it => {
    block(above: 0.9em, below: 0.45em, width: 100%)[
      #set text(size: 11.3pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 4): it => {
    block(above: 0.75em, below: 0.35em, width: 100%)[
      #set text(size: 10.6pt, weight: "bold")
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
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  body
}

// ===== 标题辅助函数 =====
#let ch-title(t) = heading(level: 1, t)
#let sec(t) = heading(level: 2, t)
#let subsec(t) = heading(level: 3, t)
#let subsubsec(t) = heading(level: 4, t)

#let fitimg(src, width: 80%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

// ===== 插图（位图，紧边界裁切） =====
#let figimg(id, caption, width: none) = {
  let m = figmeta.at(id)
  let ar = m.h / m.w
  let w = if width != none { width } else if ar > 1.5 { 44% } else if ar > 1.1 { 52% } else if ar > 0.85 { 62% } else if ar > 0.6 { 72% } else { 84% }
  figure(
    fitimg(m.path, width: w),
    caption: [图 #id：#caption],
    numbering: none,
    supplement: none,
    gap: 0.45em,
  )
}

// ===== 插图（CeTZ 重绘内容） =====
#let figc(id, body, caption, width: 88%) = {
  figure(
    block(width: width, align(center, body)),
    caption: [图 #id：#caption],
    numbering: none,
    supplement: none,
    gap: 0.45em,
  )
}

// ===== 表注与表/表caption =====
#let tabcap(body) = block(width: 92%, above: 0.6em, below: 0.75em, align(left)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.2pt)
  #body
])

#let th(body) = text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.0pt, body)
#let td(body) = text(size: 9.0pt, body)

// ===== 正式表格 =====
#let dtable(caption, columns, align: center + horizon, ..cells) = {
  let t = table(
    columns: columns,
    align: align,
    stroke: (x, y) => if y == 0 { (bottom: 0.8pt + black) } else { (bottom: 0.35pt + rgb("#b8b8b8")) },
    inset: (x: 4pt, y: 3.5pt),
    ..cells,
  )
  block(breakable: true, width: 100%, above: 0.8em, below: 0.9em)[
    #tabcap(caption)
    #align(center, t)
  ]
}

// ===== 列表辅助函数（grid 两列） =====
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

// ===== 参考文献条目 =====
#let refitem(num, body) = {
  set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
  set text(size: 9.1pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    row-gutter: 0.42em,
    align: (left + top, left + top),
    text(font: ("Times New Roman", "Noto Serif SC"))[\[#num\]],
    block(width: 100%, body),
  )
}

// ===== 封面 =====
#let cover() = [
  #align(center)[
    #v(1.6cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 11.5pt, fill: rgb("#4a4a4a"))[
      Matthias Kraume · Sabine Enders · Anja Drews · Reinhard Schomäcker · Sebastian Engell · Kai Sundmacher  编
    ]
    #v(1.2cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 27pt, weight: "bold", fill: rgb("#173d55"))[多相液体系统中的]
    #v(0.35cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 27pt, weight: "bold", fill: rgb("#173d55"))[集成化学过程]
    #v(0.6cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 15.5pt, fill: rgb("#2b5a78"))[从化学反应到过程设计与操作]
    #v(0.75cm)
    #line(length: 58%, stroke: 0.8pt + rgb("#8aa4bd"))
    #v(0.55cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt)[*Integrated Chemical Processes in Liquid Multiphase Systems:*
    #linebreak() *From Chemical Reaction to Process Design and Operation*]
    #v(0.3cm)
    #text(size: 10.5pt, fill: rgb("#555555"))[Walter de Gruyter GmbH · 2022]
    #v(1.7cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 15pt)[坟头草 译]
    #v(0.35cm)
    #text(size: 10pt, fill: rgb("#555555"))[中文译本 · 依据 CC BY 4.0 国际许可译出]
    #v(1.0cm)
    #text(size: 9pt, fill: rgb("#666666"))[原书 DOI：10.1515/9783110709858 · ISBN 978-3-11-070985-8]
  ]
]

// ===== 带编号的行间公式 =====
#let eqn(num, body) = block(width: 100%, above: 0.9em, below: 0.9em)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.8em,
    align: (center + horizon, right + horizon),
    // 强制行间公式（display style），避免分式上下标挤压/相邻公式重叠
    math.equation(block: true, body),
    text(size: 9.4pt)[(#num)],
  )
]
