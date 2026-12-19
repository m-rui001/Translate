// 人与机器意识 —— 中文 Typst 版式模板
#import "figs.typ": fig-content, tab-content
#import "captions.typ": fig-captions, tab-captions

#let book-title = "人与机器意识"
#let book-en = "Human and Machine Consciousness"
#let book-author = "David Gamez"
#let book-translator = "坟头草译"

// 标题编号：一级＝章，二级＝节（章.节），三级＝小节
#let heading-numbering(..nums) = {
  let n = nums.pos()
  if n.len() == 1 {
    "第 " + str(n.at(0)) + " 章"
  } else if n.len() == 2 {
    str(n.at(0)) + "." + str(n.at(1))
  } else if n.len() == 3 {
    str(n.at(0)) + "." + str(n.at(1)) + "." + str(n.at(2))
  } else {
    n.slice(0, 3).map(str).join(".")
  }
}

#let book(body) = {
  set document(
    title: book-title + "：" + book-en,
    author: (book-author, book-translator),
  )
  set page(
    paper: "a4",
    margin: (left: 2.2cm, right: 2.2cm, top: 2.25cm, bottom: 2.3cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 8pt, fill: rgb("#777777"))
        #h(1fr) 人与机器意识 #h(1fr)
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
    leading: 0.86em,
    spacing: 0.9em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: heading-numbering, outlined: true, bookmarked: true)
  show heading: set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh")
  // 章标题：另起一页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.4em, below: 1.5em)[
      #set par(first-line-indent: 0pt)
      #text(size: 21pt, weight: "bold", fill: rgb("#1a3c6e"))[#it]
    ]
  }
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.65em)[
    #set par(first-line-indent: 0pt)
    #text(size: 14pt, weight: "bold", fill: rgb("#1a3c6e"))[#it]
  ]
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12pt, weight: "bold", fill: rgb("#233d5c"))[#it]
  ]
  set list(indent: 1.2em, body-indent: 0.45em, marker: text(fill: rgb("#1a3c6e"))[•])
  set enum(indent: 1.2em, body-indent: 0.45em)
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.6pt)
  body
}

// 无编号标题（附录、尾注、参考文献等）
#let plain-h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let plain-h2(title) = heading(level: 2, numbering: none, outlined: false, bookmarked: true, title)

// 引文块
#let quote-block(body) = block(
  width: 100%, inset: (left: 1.5em, right: 1.0em), above: 0.8em, below: 0.8em,
  stroke: (left: 1.3pt + rgb("#b9c4d0")),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.6em)
  #set text(size: 9.6pt)
  #body
]

// 插图（图注自带“图 x.y”编号，figure 关闭自动编号）
#let fig(id) = {
  figure(
    kind: image,
    fig-content(id),
    caption: [图 #id #h(0.4em) #fig-captions.at(id, default: [])],
    numbering: none,
  )
}

// 表格（表注自带“表 x.y”编号）
#let tab(id) = {
  figure(
    kind: table,
    tab-content(id),
    caption: [表 #id #h(0.4em) #tab-captions.at(id, default: [])],
    numbering: none,
  )
}

// 尾注引用与条目
#let enref(ch, n) = super[#link(label("en-" + str(ch) + "-" + str(n)))[#str(n)]]
#let enrefs(ch, ns) = super[
  #ns.map(n => link(label("en-" + str(ch) + "-" + str(n)))[#str(n)]).join(",")
]
#let enitem(ch, n, body) = block(
  above: 0.45em, below: 0.45em, breakable: true, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.7em, spacing: 0.5em)
  #grid(
    columns: (2.3em, 1fr), column-gutter: 0.4em,
    align: (right + top, left + top),
    text(size: 8.6pt, weight: "bold")[#str(n)],
    [#body #label("en-" + str(ch) + "-" + str(n))],
  )
]

// 参考文献条目（编号 + 悬挂缩进）
#let bibitem(n, s) = block(
  above: 0.3em, below: 0.3em, breakable: true, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.66em, spacing: 0.38em)
  #grid(
    columns: (2.8em, 1fr), column-gutter: 0.4em,
    align: (right + top, left + top),
    text(size: 8.3pt)[[#n]],
    text(size: 8.8pt)[#s],
  )
]
