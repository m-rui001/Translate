#import "_b1_cover.typ": b1-cover
// ============================================================
//  《应用随机微分方程》中文译本 —— 版式与组件
//  Simo Särkkä, Arno Solin, Applied Stochastic Differential Equations
//  Cambridge University Press, IMS Textbooks, 2019
//  Typst 0.15.1
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let accent = rgb("#153450")
#let accent2 = rgb("#2d6493")
#let ink-soft = luma(92)
#let rule-gray = luma(170)
#let figroot = "figures/"

// 常用数学简写，避免与 Typst 内置冲突
#let E = math.upright("E")
#let Var = math.upright("Var")
#let Cov = math.upright("Cov")
#let TT = math.upright("T")
#let tr = math.upright("tr")
#let diag = math.upright("diag")
#let det = math.upright("det")
#let exp = math.upright("exp")
#let log = math.upright("log")
#let sin = math.upright("sin")
#let cos = math.upright("cos")
#let tan = math.upright("tan")
#let sgn = math.upright("sgn")
#let argmin = math.upright("arg min")
#let argmax = math.upright("arg max")
#let pmin = math.upright("min")
#let pmax = math.upright("max")
#let d = math.upright("d")

#let h1(body) = heading(level: 1, body)
#let h2(body) = heading(level: 2, body)
#let h3(body) = heading(level: 3, body)

#let book(body) = {
  set document(title: "应用随机微分方程", author: "西莫·萨尔卡、阿尔诺·索林 著；坟头草 译")
  set page(
    paper: "a4",
    margin: (inside: 2.05cm, outside: 1.85cm, top: 2.05cm, bottom: 1.9cm),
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

  // 一级标题：章 / 参考文献等
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.25em, below: 1.35em, breakable: false)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, fill: accent, it.body)
      #v(0.34em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.12em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it.body)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: accent2, weight: "bold", it.body)
  ]

  // 页眉
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur-page = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur-page)
      let before = query(heading.where(level: 1).before(here()))
      let chs = if onpage.len() > 0 { onpage } else { before }
      let name = if chs.len() > 0 { chs.last().body } else { [应用随机微分方程] }
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[应用随机微分方程],
        align(right)[#name],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  show outline.entry.where(level: 1): it => {
    v(0.35em, weak: true)
    text(size: 10.6pt, weight: "bold", it)
  }
  show outline.entry.where(level: 2): it => pad(left: 1.3em, text(size: 9.8pt, it))
  show figure: set par(first-line-indent: 0pt, justify: false)
  show table: set par(first-line-indent: 0pt)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show footnote.entry: set text(size: 8.5pt)
  body
}

// ---------- 标题辅助 ----------
#let chap(num, title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, [第 #num 章　#title])
#let h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)

// ---------- 编号公式（整组不拆页） ----------
#let eqn(num, body) = block(width: 100%, above: 0.55em, below: 0.55em, breakable: false)[
  #set text(size: 9.5pt)
  #grid(
    columns: (1fr, 3.4em),
    align(center + horizon)[#body],
    align(right + horizon, text(size: 9pt, fill: ink-soft)[(#num)]),
  )
]

// ---------- 无编号行间公式 ----------
#let eqx(body) = block(width: 100%, above: 0.5em, below: 0.5em, breakable: false)[
  #set text(size: 9.5pt)
  #align(center)[#body]
]

// ---------- 图片（数据图裁切） ----------
#let fig(num, body, src: "", width: 82%, above: 0.85em) = block(
  width: 100%, above: above, below: 0.85em, breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#image(if src == "" { figroot + "fig_" + num.replace(".", "_") + ".png" } else { src }, width: width)]
  #v(0.28em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(65))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- CeTZ 重绘插图 ----------
#let figc(num, body, graphic, width: 88%, above: 0.85em) = block(
  width: 100%, above: above, below: 0.85em, breakable: false,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #align(center)[#block(width: width, graphic)]
  #v(0.28em)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(65))[#text(weight: "bold", fill: accent)[图 #num]　#body]
  ]
]

// ---------- 定义 / 定理 / 性质块 ----------
#let defblock(name, body, num: none) = block(
  width: 100%, above: 0.65em, below: 0.65em, breakable: false,
  inset: (left: 0.8em, right: 0.4em), stroke: (left: 1.6pt + accent2),
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.55em)
  #if num == none { strong(name + "　") } else { strong(name + " " + num + "　") }
  #body
]

// ---------- 例题 ----------
#let example(num, title, body) = block(
  width: 100%, above: 0.75em, below: 0.75em, breakable: false,
  inset: (left: 0.75em, right: 0.35em), stroke: (left: 2pt + accent),
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.55em)
  #text(weight: "bold", fill: accent)[例 #num#h(0.35em)#title]
  #v(0.12em)
  #body
]

// ---------- 算法 ----------
#let algo(num, title, body) = block(
  width: 100%, above: 0.75em, below: 0.8em, breakable: false,
  inset: (x: 0.7em, y: 0.55em), stroke: 0.6pt + luma(140),
)[
  #set par(first-line-indent: 0pt, leading: 0.76em, spacing: 0.45em)
  #set text(size: 9.5pt)
  #grid(
    columns: (1fr, auto),
    text(weight: "bold", fill: accent)[算法 #num　#title],
    text(size: 9pt, fill: ink-soft)[#h(0.5em)],
  )
  #v(-0.2em)
  #line(length: 100%, stroke: 0.4pt + luma(170))
  #v(0.1em)
  #body
]

// ---------- 习题 ----------
#let exer(num, body) = block(
  width: 100%, above: 0.45em, below: 0.45em,
)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.5em)
  #grid(columns: (2.0em, 1fr), column-gutter: 0.25em, align: (left + top, left + top),
    text(weight: "bold", fill: accent)[#num.], body)
]

// ---------- 表格 ----------
#let th(body, size: 8.6pt) = table.cell(fill: rgb("#eef3f8"), text(weight: "bold", size: size, fill: accent, body))
#let tc(body, size: 8.6pt) = text(size: size, body)
#let tabcap(num, body) = block(width: 100%, above: 0.7em, below: 0.35em, breakable: false)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 8.9pt, fill: luma(65))[#text(weight: "bold", fill: accent)[表 #num]　#body]
  ]
]

// ---------- 参考文献 ----------
#let refitem(key, body) = block(
  width: 100%, above: 1.0em, below: 0.9em,
)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.6em, justify: false, leading: 0.82em)
  #set text(size: 9.2pt)
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, align: (left + top, left + top),
    label(key), body)
]

// ---------- 封面 / 扉页 / 版权 / 目录 ----------
#let cover-page() = b1-cover(
  layout: "dark",
  motif: "sde",
  bg: rgb("#12294a"),
  bg2: rgb("#1d3d6b"),
  accent: rgb("#e3a857"),
  paper: rgb("#f4f0e7"),
  ink: rgb("#16202e"),
  light-ink: rgb("#e9e2d8"),
  serif: true,
  tag: "IMS TEXTBOOKS · 数理统计教材系列",
  title: "应用随机微分方程",
  subtitle: "",
  orig: "Applied Stochastic Differential Equations",
  authors: "西莫·萨尔卡　阿尔诺·索林　著",
  authors-en: "Simo Särkkä · Arno Solin",
  translator: "坟头草　译",
  source: "原著：Cambridge University Press，2019 · 作者公开 PDF（仅限个人使用，不得改编、出售或再分发）",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 40pt,
  sub-size: 18pt,
  auth-size: 12.5pt,
  en-size: 9pt,
  motif-x: 104mm,
  motif-y: 114mm,
  motif-scale: 0.98,
)

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #v(3.0cm)
  #align(center)[
    #text(size: 9.5pt, fill: ink-soft, tracking: 0.18em)[IMS 数理统计教材系列　第 10 种]
    #v(1.0em)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 28pt, weight: "bold", fill: accent)[应用随机微分方程]
    #v(0.8em)
    #text(size: 13pt, fill: luma(70))[Applied Stochastic Differential Equations]
    #v(2.0em)
    #line(length: 6cm, stroke: 0.8pt + rule-gray)
    #v(2.0em)
    #text(size: 13pt)[西莫·萨尔卡　阿尔诺·索林　著]
    #v(0.5em)
    #text(size: 11pt, fill: luma(80))[Simo Särkkä and Arno Solin]
    #v(1.5em)
    #text(size: 11.5pt)[坟头草　译]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #v(0.5cm)
  #block(width: 88%)[
    #set align(left)
    #text(size: 9.5pt)[
      原书名：#emph("Applied Stochastic Differential Equations") \
      作者：Simo Särkkä、Arno Solin \
      丛书：Institute of Mathematical Statistics Textbooks（IMS Textbooks），第 10 种 \
      原出版社：Cambridge University Press \
      出版年份：2019 年 \
      ISBN：978-1-316-51008-7（精装）／978-1-316-64946-6（平装）／978-1-108-18673-5（在线版） \
      DOI：10.1017/9781108186735 \

      中文书名：应用随机微分方程 \
      译者：坟头草 \
      中文版出版：坟头草译，2026 年 \
    ]
    #v(1.2em)
    #text(size: 8.8pt, fill: luma(70))[
      本书中文版由坟头草根据作者公开提供的原书 PDF（2019 年 5 月 3 日编译版）翻译，仅供学习交流使用。 \
      原书版权归 Simo Särkkä、Arno Solin 与 Cambridge University Press 所有。 \
      书中的数学符号、公式编号、算法与例题编号均与原书保持一致。
    ]
  ]
]

#let toc-page() = page(numbering: "i", number-align: center, header: none)[
  #set par(first-line-indent: 0pt)
  #v(0.2cm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目录]
  #v(0.6em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.7em)
  #outline(title: none, depth: 2, indent: auto)
]
