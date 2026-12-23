// ============================================================
//  《微分几何：从弹性曲线到 Willmore 曲面》中文译本
//  Ulrich Pinkall, Oliver Gross · Birkhäuser 2024
//  Typst 0.15.1 版式与组件
// ============================================================

#let accent = rgb("#173f5f")
#let accent2 = rgb("#2f6f8f")
#let accent3 = rgb("#8a5a2b")
#let accent-soft = rgb("#eef4f8")
#let thm-soft = rgb("#f5f4ef")
#let ink-soft = luma(95)
#let rule-gray = luma(175)
#let figroot = "figures/"
#let booktitle = "微分几何：从弹性曲线到 Willmore 曲面"

#let book(body) = {
  set document(title: booktitle, author: "Ulrich Pinkall, Oliver Gross 著；坟头草 译")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.1cm, bottom: 1.9cm),
    numbering: none,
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

  // 一级标题：章 / 部分 / 附录 / 参考文献 / 索引
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.35em, below: 1.45em, breakable: false)[
      #set par(first-line-indent: 0pt)
      #text(size: 18.5pt, fill: accent, it.body)
      #v(0.38em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.6em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: accent2, weight: "bold", it.body)
  ]
  body
}

// 正文页眉（由 main.typ 在目录之后启用）
#let body-header = context {
  let p = counter(page).get().first()
  let hs = query(heading.where(level: 1))
  let name = [微分几何]
  for h in hs {
    if h.location().page() <= here().page() { name = h.body }
  }
  // 取标题纯文本，避免页眉过长
  let t = if name.func() == text { name.text } else { name }
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.8pt, fill: ink-soft)
  grid(
    columns: (1fr, auto),
    align(left)[#booktitle],
    align(right)[#t],
  )
  v(-3pt)
  line(length: 100%, stroke: 0.4pt + rule-gray)
}

// ---------- 定理类环境 ----------
#let envbox(label, num, body, fill: none, stroke-color: accent2, label-color: accent2) = block(
  width: 100%,
  above: 0.72em,
  below: 0.72em,
  breakable: true,
  fill: if fill == none { none } else { fill },
  stroke: if fill == none { (left: 1.2pt + stroke-color) } else { none },
  inset: if fill == none { (left: 0.75em, y: 0.12em) } else { (x: 0.78em, y: 0.58em) },
  radius: if fill == none { 0pt } else { 1.5pt },
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.62em)
  #set text(size: 10.1pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    align: (left + top, left + top),
    text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.8pt, fill: label-color)[#label #num],
    body,
  )
]

#let defn(num, body) = envbox("定义", num, body, fill: accent-soft, label-color: accent2)
#let thm(num, body) = envbox("定理", num, body, fill: thm-soft, label-color: accent)
#let lem(num, body) = envbox("引理", num, body, fill: thm-soft, label-color: accent)
#let prop(num, body) = envbox("命题", num, body, fill: thm-soft, label-color: accent)
#let cor(num, body) = envbox("推论", num, body, fill: thm-soft, label-color: accent)
#let remark(num, body) = envbox("注", num, body, fill: none, stroke-color: rule-gray, label-color: luma(75))
#let example(num, body) = envbox("例", num, body, fill: none, stroke-color: accent3, label-color: accent3)
#let notation(num, body) = envbox("记号", num, body, fill: none, stroke-color: accent2, label-color: accent2)

#let proofbox(body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.7em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.58em)
  #set text(size: 10.0pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (left + top, left + top),
    text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.8pt, fill: luma(65))[证明],
    body,
  )
]

// ---------- 图片插图（原书位图/渲染图，紧边界裁切） ----------
#let fig(num, body, width: 76%) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#image(figroot + "fig_" + num.replace(".", "_") + ".png", width: width)]
  #v(0.28em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- CeTZ 重绘插图 ----------
#let figc(num, body, width: 84%, graphic) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#block(width: width, graphic)]
  #v(0.28em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 表 ----------
#let tabcap(num, body) = block(
  width: 100%,
  above: 0.9em,
  below: 0.35em,
  breakable: false,
  sticky: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.8pt, fill: luma(68))[#text(weight: "bold", fill: accent)[表 #num]　#body]
  ]
]

#let tabnote(body) = block(
  width: 100%,
  above: 0.35em,
  below: 0.85em,
  breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.2pt, fill: luma(72), body)
  ]
]

// ---------- 列表 ----------
#let numlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
  let n = items.pos().len()
  for (i, it) in items.pos().enumerate() {
    grid(
      columns: (1.37em, 1fr),
      column-gutter: 0.35em,
      align: (right + top, left + top),
      text(fill: accent)[#(i + 1).],
      it,
    )
  }
}

#let bulletlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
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

// 罗马数字小项 (i), (ii) ...
#let romlist(..items) = {
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
  let nums = ([i], [ii], [iii], [iv], [v], [vi], [vii], [viii])
  for (i, it) in items.pos().enumerate() {
    grid(
      columns: (1.55em, 1fr),
      column-gutter: 0.35em,
      align: (right + top, left + top),
      text(fill: accent)[(#nums.at(i))],
      it,
    )
  }
}

// ---------- 参考文献条目 ----------
#let bibitem(num, body) = block(
  width: 100%,
  above: 0.24em,
  below: 0.24em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  #set text(size: 9.1pt)
  #grid(
    columns: (1.9em, 1fr),
    column-gutter: 0.4em,
    align: (right + top, left + top),
    [#num.],
    body,
  )
]
