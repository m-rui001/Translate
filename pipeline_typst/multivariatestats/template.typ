// 《实域与复域中的多元统计分析》中文版模板与公共组件
// 原书：Arak M. Mathai, Serge B. Provost, Hans J. Haubold,
//       Multivariate Statistical Analysis in the Real and Complex Domains,
//       Springer 2022（CC BY 4.0）
// 中文翻译：坟头草

#let accent = rgb("#1f3d5c")
#let accent2 = rgb("#2b5d86")
#let accent-soft = rgb("#edf3f8")
#let ink-soft = luma(80)
#let rule-gray = luma(175)

// 统一版式包装器：必须由 main.typ 通过 `#show: book` 应用
#let book(body) = {
  set document(title: "实域与复域中的多元统计分析（坟头草译）",
               author: "Arak M. Mathai, Serge B. Provost, Hans J. Haubold")
  set page(
    paper: "a4",
    margin: (x: 2.1cm, top: 2.35cm, bottom: 2.05cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 8pt, fill: luma(130), font: ("Times New Roman", "Noto Sans SC"))
        let cur-page = here().page()
        let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur-page)
        let before = query(heading.where(level: 1).before(here()))
        let hs = if onpage.len() > 0 { onpage } else { before }
        let cur = if hs.len() > 0 { hs.last().body } else { [实域与复域中的多元统计分析] }
        grid(columns: (1fr, auto), align(left)[实域与复域中的多元统计分析], align(right)[#cur])
        v(-3pt)
        line(length: 100%, stroke: 0.4pt + luma(190))
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.9em, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false)
      #align(center)[
        #text(size: 18.5pt, weight: "bold", fill: accent, it.body)
      ]
      #v(0.38em)
      #line(length: 78%, stroke: 0.9pt + accent2)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, weight: "bold", fill: accent, it.body)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, weight: "bold", fill: accent2, it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, weight: "bold", fill: accent2, it.body)
  ]
  show link: set text(fill: accent2)
  set math.equation(numbering: none)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.2pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.62em)
  body
}

// ---------- 定理类环境 ----------
#let env-box(kind, num, body, title: none, fill: rgb("#f5f8fb"), bar: accent2) = block(
  width: 100%,
  fill: fill,
  stroke: (left: 2pt + bar),
  inset: (left: 0.8em, right: 0.65em, top: 0.5em, bottom: 0.5em),
  above: 0.72em,
  below: 0.72em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
  #text(weight: "bold", fill: accent)[#kind #num]
  #if title != none [ #text(fill: accent)[（#title）] ]
  #h(0.35em)
  #body
]

#let defn(num, body, title: none) = env-box("定义", num, body, title: title, fill: rgb("#f4f8f4"), bar: rgb("#3f6f4a"))
#let thm(num, body, title: none) = env-box("定理", num, body, title: title)
#let lem(num, body, title: none) = env-box("引理", num, body, title: title, fill: rgb("#f4f8f8"), bar: rgb("#3d7373"))
#let cor(num, body, title: none) = env-box("推论", num, body, title: title, fill: rgb("#f5f7fb"), bar: rgb("#48628c"))
#let prop(num, body, title: none) = env-box("命题", num, body, title: title, fill: rgb("#f5f7fb"), bar: rgb("#48628c"))
#let exmp(num, body, title: none) = env-box("例", num, body, title: title, fill: rgb("#fbf8f1"), bar: rgb("#9a7a3c"))
#let note(num, body, title: none) = env-box("注", num, body, title: title, fill: rgb("#f7f7f7"), bar: rgb("#7a7a7a"))
#let remark(body) = block(
  width: 100%, fill: rgb("#f7f7f7"), stroke: (left: 1.6pt + luma(130)),
  inset: (left: 0.75em, right: 0.6em, top: 0.42em, bottom: 0.42em),
  above: 0.65em, below: 0.65em, breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #body
]

// 证明：首行不缩进，末尾 QED 符号
#let proof(body) = block(
  width: 100%,
  inset: (left: 0.25em, right: 0.25em, top: 0.15em, bottom: 0.15em),
  above: 0.55em,
  below: 0.65em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.65em)
  #text(weight: "bold", fill: accent)[证明.] #h(0.3em) #body #h(0.4em) #text(font: "Cambria Math", weight: "bold")[∎]
]

// 无编号证明（例如“解”“验证”）
#let sol(body) = block(
  width: 100%,
  inset: (left: 0.25em, right: 0.25em, top: 0.15em, bottom: 0.15em),
  above: 0.55em, below: 0.65em, breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.65em)
  #body #h(0.4em) #text(font: "Cambria Math", weight: "bold")[∎]
]

// ---------- 编号公式 ----------
#let eqn(num, body) = block(width: 100%, above: 0.62em, below: 0.62em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(columns: (1fr, 3.2em), align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: luma(70))[#("(" + str(num) + ")")]))
]

// 无编号居中公式
#let ceq(body) = block(width: 100%, above: 0.58em, below: 0.58em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------- 图注 ----------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.2pt)[#text(weight: "bold")[图 #num]　#cap]
  ]
]

// CeTZ 重绘插图（图注置于下方）
#let figcetz(num, cap, body, width: 78%) = block(
  width: 100%, breakable: false, above: 0.9em, below: 0.9em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.28em)
  #figcap(num, cap)
]

// 位图插图（紧边界裁切的原图），图注置于下方
#let figimg(num, cap, file, width: 78%) = block(
  width: 100%, breakable: false, above: 0.9em, below: 0.9em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image(file, width: width))
  #v(0.28em)
  #figcap(num, cap)
]

// ---------- 表题与表格 ----------
#let tabcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.2pt)[#text(weight: "bold")[表 #num]　#cap]
  ]
]

#let tabnum(num, cap, body) = block(
  width: 100%, above: 0.85em, below: 0.85em, breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #tabcap(num, cap)
  #v(0.3em)
  #align(center, body)
]

// ---------- 列表 / 参考文献 ----------
#let numlist(items, start: 1) = block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.42em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.55em,
    align: (left + top, left + top),
    ..items.enumerate().map(pair => (
      text(weight: "bold")[#(pair.at(0) + start).],
      pair.at(1),
    )).flatten()
  )
]

#let reflist(body) = block(width: 100%, above: 0.3em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.38em)
  #set text(size: 9.2pt)
  #body
]

#let refitem(n, body) = block(width: 100%, above: 1.0em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.82em)
  #grid(columns: (2.6em, 1fr), column-gutter: 0.35em,
    text(size: 9.2pt, fill: luma(35))[#("[" + str(n) + "]")],
    text(size: 9.2pt, body))
]

// 章首副题/引言块（不进目录）
#let chapter-lead(body) = block(width: 90%, above: 0.2em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.7pt, fill: luma(55))
  #body
]

// 居中单行强调公式或结论
#let disp(body) = block(width: 100%, above: 0.5em, below: 0.5em)[
  #set par(first-line-indent: 0pt)
  #align(center, body)
]
