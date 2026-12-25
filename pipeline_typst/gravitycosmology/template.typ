// 《引力、宇宙学与天体物理学》中文版模板与公共组件
// 原书：Betti Hartmann, Jutta Kunz (eds.), Gravity, Cosmology, and Astrophysics:
//       A Journey of Exploration and Discovery with Female Pioneers,
//       Lecture Notes in Physics 1022, Springer 2023, CC BY 4.0
// 中文翻译：坟头草

#let c-accent = rgb("#1f4e79")
#let c-soft = rgb("#eef3f8")
#let c-head2 = rgb("#233d5c")

// 统一版式包装器：必须由 main.typ 通过 `#show: book` 应用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.1cm, top: 2.3cm, bottom: 2.1cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 8pt, fill: luma(130), font: ("Times New Roman", "Noto Sans SC"))
        let hs = query(heading.where(level: 1))
        let cur = none
        for h in hs {
          if h.location().page() <= here().page() { cur = h }
        }
        if cur != none {
          align(center)[#cur.body #h(0.3em) · #h(0.3em) 坟头草译]
        }
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 1em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.9em, below: 1.2em)[
      #set par(first-line-indent: 0pt, justify: false)
      #align(center)[#text(size: 18pt, weight: "bold", it.body)]
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, weight: "bold", fill: c-accent, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, weight: "bold", fill: c-head2, it.body)
  ]
  show link: set text(fill: c-accent)
  set math.equation(numbering: none)
  set grid(inset: (x: 0pt, y: 5pt))
  set list(indent: 1.4em, body-indent: 0.5em)
  set enum(indent: 1.4em, body-indent: 0.5em)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.4pt)
  body
}

// 带编号的行间公式：编号右对齐，正文居中，公式内取消首行缩进
#let eqn(num, body) = block(width: 100%, above: 0.7em, below: 0.7em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(inset: (x: 0pt, y: 0pt), columns: (1fr, 3.0em), align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: luma(70))[#("(" + str(num) + ")")]))
]

// 图注：约 88% 宽块、两端对齐、行距 0.72em，禁止逐行居中
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.2pt)[#text(weight: "bold")[图 #num]　#cap]
  ]
]

// 位图插图（数据图/原图紧边界裁切），图注置于下方
#let figimg(num, cap, file, width: 78%) = block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image(file, width: width))
  #v(0.28em)
  #figcap(num, cap)
]

// CeTZ 重绘插图
#let figcetz(num, cap, body, width: 80%) = block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.28em)
  #figcap(num, cap)
]

// 表题（置于表格上方）
#let tabcap(num, cap) = block(width: 100%, above: 0.85em, below: 0.35em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.2pt)[#text(weight: "bold")[表 #num]　#cap]
    ]
  ]
]

// 摘要块
#let abstract-block(body) = block(width: 92%, above: 0.8em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #set text(size: 9.4pt)
  #body
]

// 参考文献环境：悬挂对齐、编号 [n]
#let reflist(body) = block(width: 100%, above: 0.35em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.42em)
  #set text(size: 9.3pt)
  #body
]

#let refitem(n, body) = block(width: 100%, above: 1.0em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(columns: (2.5em, 1fr), column-gutter: 0.35em,
    text(size: 9.3pt, fill: luma(35))[#("[" + str(n) + "]")],
    text(size: 9.3pt, body))
]

// 章首作者与单位
#let chapter-author(author, affil) = block(width: 92%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(size: 11pt, fill: luma(40))[#author]\
    #text(size: 8.8pt, fill: luma(100))[#affil]
  ]
]

// 章节贡献者脚注/单位信息块
#let author-note(body) = block(width: 100%, above: 0.8em, below: 0.3em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 8.8pt, fill: luma(60))
  #body
]
