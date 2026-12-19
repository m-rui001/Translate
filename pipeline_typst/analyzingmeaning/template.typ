// 分析意义：语义学与语用学导论（第三版）—— 中文 Typst 版式模板
#import "@preview/cetz:0.5.3" as cetz

#let book-title = "分析意义"
#let book-subtitle = "语义学与语用学导论（第三版）"
#let book-en = "Analyzing Meaning: An Introduction to Semantics and Pragmatics"
#let book-author = "Paul R. Kroeger"
#let book-translator = "坟头草译"

// 单元 → 起始章号偏移：各单元章节数 (4, 3, 4, 4, 4, 3)
#let chap-offset = (0, 4, 7, 11, 15, 19)
#let global-chap(n) = {
  let u = n.at(0, default: 1)
  let c = n.at(1, default: 1)
  chap-offset.at(u - 1) + c
}

// 标题编号：第一层＝编，第二层＝章，第三层＝节，第四层＝小节
#let heading-numbering(..nums) = {
  let n = nums.pos()
  if n.len() == 1 {
    "第 " + str(n.at(0)) + " 编"
  } else if n.len() == 2 {
    "第 " + str(global-chap(n)) + " 章"
  } else if n.len() == 3 {
    str(global-chap(n)) + "." + str(n.at(2))
  } else if n.len() == 4 {
    str(global-chap(n)) + "." + str(n.at(2)) + "." + str(n.at(3))
  } else {
    n.slice(0, 4).map(str).join(".")
  }
}

#let book(body) = {
  set document(
    title: book-title + "：" + book-subtitle,
    author: (book-author, book-translator),
  )
  set page(
    paper: "a4",
    margin: (left: 2.25cm, right: 2.25cm, top: 2.3cm, bottom: 2.35cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 8.2pt, fill: rgb("#777777"))
        #h(1fr) 分析意义：语义学与语用学导论 #h(1fr)
      ]
    },
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.5pt,
    lang: "zh",
    region: "cn",
    hyphenate: true,
  )
  set par(
    justify: true,
    leading: 0.78em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: heading-numbering, outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Arial"), lang: "zh")
  // 编：单独起页，居中大标题
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    counter("example").update(0)
    block(width: 100%, height: 12.5cm, above: 0pt, below: 0pt)[
      #align(center + horizon)[
        #text(size: 15pt, fill: rgb("#446688"), weight: "bold")[#it]
      ]
    ]
  }
  // 章：另起一页，重置示例计数器
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    counter("example").update(0)
    block(above: 0.4em, below: 1.3em)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, weight: "bold", fill: rgb("#1a3c6e"))[#it]
    ]
  }
  show heading.where(level: 3): it => block(above: 1.45em, below: 0.75em)[
    #set par(first-line-indent: 0pt)
    #text(size: 14pt, weight: "bold", fill: rgb("#1a3c6e"))[#it]
  ]
  show heading.where(level: 4): it => block(above: 1.15em, below: 0.55em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.8pt, weight: "bold", fill: rgb("#233d5c"))[#it]
  ]
  show footnote.entry: set text(size: 9pt)
  set footnote(numbering: "1")
  body
}

// 正文强调（小型大写，中文语境下用加粗兼字距）
#let sc(body) = text(weight: "bold", fill: rgb("#233d5c"))[#body]
#let term(body) = text(weight: "bold", fill: rgb("#233d5c"))[#body]
#let em(body) = emph(body)
#let en(body) = text(font: ("Times New Roman", "Noto Serif SC"), style: "italic")[#body]

// ---------- 示例排版 ----------
#let ex-counter = counter("example")
#let exblock(num, body) = block(
  above: 0.55em, below: 0.55em, breakable: true, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em, spacing: 0.48em)
  #grid(
    columns: (2.6em, 1fr), column-gutter: 0.4em,
    align: (right + top, left + top),
    text(font: ("Times New Roman", "Noto Serif SC"))[#num],
    body,
  )
]
// 自动编号示例（每章从 1 重新计数）
#let ex(body) = context {
  ex-counter.step()
  let n = ex-counter.get().first() + 1
  exblock("(" + str(n) + ")", body)
}
// 指定编号（用于 12b、12c 等共用上一编号的情形；不推进计数器）
#let exfixed(num, body) = exblock("(" + num + ")", body)
// 无编号示例
#let exnone(body) = block(above: 0.55em, below: 0.55em, breakable: true, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em, spacing: 0.48em)
  #pad(left: 3em, body)
]
// 子示例 a. b. c.
#let sub(label, body) = grid(
  columns: (1.5em, 1fr), column-gutter: 0.35em,
  align: (right + top, left + top),
  text(font: ("Times New Roman", "Noto Serif SC"))[#label],
  body,
)
#let sublist(body) = block(
  above: 0.2em, below: 0.2em, breakable: true, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.4em)
  #pad(left: 1.2em, body)
]

// 带框示例（真值表等）
#let exbox(body) = block(
  above: 0.5em, below: 0.5em, breakable: true, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.35em)
  #pad(left: 3em, body)
]

// 引文块
#let quotebox(body) = block(
  width: 100%, inset: (left: 1.6em, right: 1.2em), above: 0.8em, below: 0.8em,
  stroke: (left: 1.4pt + rgb("#b9c4d0")),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.65em)
  #set text(size: 9.8pt)
  #body
]

// 栏目框：延伸阅读 / 讨论练习 / 家庭作业
#let readingbox(title, body) = block(
  width: 100%, fill: rgb("#f4f7fa"), stroke: (left: 2pt + rgb("#5b7fa6")),
  inset: (left: 1em, right: 0.9em, top: 0.65em, bottom: 0.65em),
  above: 1.0em, below: 1.0em, breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.55em)
  #set text(size: 9.8pt)
  #block(below: 0.55em)[#text(font: ("Noto Sans SC", "Arial"), weight: "bold", size: 10.2pt, fill: rgb("#1a3c6e"))[#title]]
  #body
]

// 列表（无首行缩进）
#let blist(body) = block(above: 0.4em, below: 0.4em, breakable: true)[
  #set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.5em)
  #body
]
#let ilist(body) = blist(list(body))
#let elist(body, label: "1.") = blist(enum(numbering: label, body))
#let dl(body) = blist(terms(body))

// 表格与插图
#let tbl(caption: none, body: none, label: none) = block(
  above: 0.9em, below: 0.9em, breakable: true, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em, spacing: 0.4em)
  #align(center)[#body]
  #if caption != none {
    v(0.35em)
    align(center)[#text(size: 9.2pt, font: ("Noto Sans SC", "Arial"))[#caption]]
  }
]
#let figbox(body, caption) = block(
  above: 0.9em, below: 0.9em, breakable: false, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#body]
  #v(0.35em)
  #align(center)[#text(size: 9.2pt, font: ("Noto Sans SC", "Arial"))[#caption]]
]
#let tnote(body) = block(above: 0.15em, below: 0.35em)[
  #set par(first-line-indent: 0pt)
  #text(size: 9pt, fill: rgb("#555555"))[#body]
]

// 段首小标题（不进入目录与书签）
#let para(body) = block(above: 0.8em, below: 0.35em, sticky: true)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Arial"), weight: "bold", size: 10.5pt, fill: rgb("#233d5c"))[#body]
]

// 真值表专用：等宽居中
#let tt(columns: (), ..cells) = table(
  columns: columns, align: center + horizon, inset: (x: 8pt, y: 3.2pt),
  stroke: none,
  ..cells,
)
#let tr-th(body) = table.header(..body)

// 语义学常用符号
#let llb = math.lr("⟦")
#let rrb = math.lr("⟧")
#let sem(body) = $llb #body rrb$
// 前置部分标题样式覆盖
#show heading.where(level: 1, numbering: none): it => block(above: 1.2em, below: 1em)[
  #set par(first-line-indent: 0pt)
  #if it.body == [参考文献] {
    align(center)[#text(size: 18pt, weight: "bold", fill: rgb("#1a3c6e"))[#it.body]]
  } else {
    text(size: 17pt, weight: "bold", fill: rgb("#1a3c6e"))[#it.body]
  }
]

// 列表辅助函数
#let xenum(items, label: "1.") = blist(enum(numbering: label, ..items))
#let xbullets(items) = blist(list(..items))
// 上下标（正文中用）
#let subs(body) = text(size: 0.72em, baseline: -0.22em)[#body]
#let sups(body) = text(size: 0.72em, baseline: 0.34em)[#body]
