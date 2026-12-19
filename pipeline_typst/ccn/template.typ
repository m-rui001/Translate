// ============================================================
//  《计算认知神经科学》（第五版）中文译本 —— 版式与自定义组件
// ============================================================

#let accent = rgb("#1b4a6b")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(175)

#let book(body) = {
  set document(title: "计算认知神经科学（第五版）", author: "Randall C. O'Reilly 等")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Times New Roman", "Noto Serif SC", "SimSun"),
    size: 10.2pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.82em,
    spacing: 1.0em,
    first-line-indent: (amount: 2em, all: true),
  )
  set math.equation(numbering: none)
  set heading(numbering: (..nums) => {
    let n = nums.pos()
    if n.len() == 1 { str(n.at(0)) }
    else if n.len() == 2 { str(n.at(0)) + "." + str(n.at(1)) }
    else if n.len() == 3 { str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2)) }
    else if n.len() == 4 { n.map(str).join(".") }
    else { n.map(str).join(".") }
  })
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.35em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 21pt, fill: accent, it)
      #v(0.35em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.72em)[
    #set par(first-line-indent: 0pt)
    #text(size: 14pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.55em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12pt, fill: rgb("#24496f"), it)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.45em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11pt, fill: rgb("#24496f"), it)
  ]
  // 页眉：书名 + 当前章名；页脚：页码
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let hs = query(heading.where(level: 1).before(here()))
      let name = if hs.len() > 0 { hs.last().body } else { [计算认知神经科学] }
      set text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 8.2pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[计算认知神经科学（第五版）],
        align(right)[#name],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  show figure: set block(breakable: false)
  show figure.caption: set text(size: 8.8pt, fill: luma(70))
  show figure.caption: set par(first-line-indent: 0pt, leading: 0.75em, justify: true)
  show figure.where(kind: image): set figure(supplement: [图], numbering: "1")
  show figure.where(kind: table): set figure(supplement: [表], numbering: "1")
  set figure(gap: 0.55em)
  show ref: set text(fill: accent)
  body
}

// ---------- 章首导语 / 要点框 ----------
#let keybox(title: "核心要点", body) = block(
  width: 100%,
  fill: accent-soft,
  stroke: (left: 2.2pt + accent),
  inset: (left: 0.85em, right: 0.75em, top: 0.6em, bottom: 0.6em),
  above: 0.9em,
  below: 0.9em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(weight: "bold", fill: accent)[#title]
  #v(0.2em)
  #body
]

// ---------- 模拟探索框 ----------
#let explor(body) = block(
  width: 100%,
  fill: rgb("#f6f4ee"),
  stroke: (left: 2.0pt + rgb("#8a6d3b")),
  inset: (left: 0.85em, right: 0.75em, top: 0.5em, bottom: 0.5em),
  above: 0.8em,
  below: 0.8em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #body
]

// ---------- 插图简写（无交叉引用编号时使用；需引用请用 figure + <label>） ----------
#let fig(path, caption, width: 70%) = figure(image(path, width: width), caption: caption)

// ---------- 部分扉页（不计入章号） ----------
#let partpage(part, title, body) = {
  pagebreak()
  block(width: 100%, height: 82%, {
    align(center + horizon)[
      #set par(first-line-indent: 0pt)
      #text(size: 13pt, tracking: 0.25em, fill: accent, font: ("Noto Sans SC", "Microsoft YaHei"))[#part]
      #v(6mm)
      #text(size: 30pt, weight: "bold", fill: rgb("#16324f"), font: ("Noto Sans SC", "Microsoft YaHei"))[#title]
      #v(6mm)
      #box(width: 34mm, height: 1.4pt, fill: rgb("#b07a2a"))
      #v(8mm)
      #block(width: 128mm)[
        #set par(justify: true, leading: 0.85em)
        #text(size: 10.5pt, fill: luma(65))[#body]
      ]
    ]
  })
}
