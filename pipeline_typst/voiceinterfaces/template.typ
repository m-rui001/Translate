// 界面的声音：希伯来语动词的句法、语义与形态学 —— 中文 Typst 版式模板
#import "@preview/cetz:0.5.3": canvas, tree, draw

#let book-title = "界面的声音"
#let book-subtitle = "希伯来语动词的句法、语义与形态学"
#let book-author = "Itamar Kastner"
#let book-translator = "坟头草译"

#let book(body) = {
  set document(
    title: book-title + "：" + book-subtitle,
    author: (book-author, book-translator),
  )
  set page(
    paper: "a4",
    margin: (left: 2.3cm, right: 2.3cm, top: 2.4cm, bottom: 2.4cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 8.2pt, fill: rgb("#777777"), font: ("Times New Roman", "Noto Serif SC"))
        #h(1fr) 界面的声音：希伯来语动词的句法、语义与形态学 #h(1fr)
      ]
    },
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
    spacing: 0.85em,
    first-line-indent: (amount: 2em, all: true),
  )
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), lang: "zh")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.6em, below: 1.6em)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, weight: "bold", fill: rgb("#1a3c6e"))[#it]
    ]
  }
  show heading.where(level: 2): it => block(above: 1.45em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 14.5pt, weight: "bold", fill: rgb("#1a3c6e"))[#it]
  ]
  show heading.where(level: 3): it => block(above: 1.2em, below: 0.6em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12pt, weight: "bold", fill: rgb("#233d5c"))[#it]
  ]
  show heading.where(level: 4): it => block(above: 1.0em, below: 0.45em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11pt, weight: "bold", fill: rgb("#233d5c"))[#it]
  ]
  show heading.where(level: 5): it => block(above: 0.9em, below: 0.4em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.4pt, weight: "bold", style: "italic", fill: rgb("#233d5c"))[#it]
  ]
  show heading.where(level: 1, numbering: none): it => it
  show footnote.entry: set text(size: 9pt)
  set footnote(numbering: "1")
  body
}

#let partpage(title) = {
  pagebreak(weak: true)
  v(5.5cm)
  heading(level: 1, outlined: true, bookmarked: true)[#title]
  pagebreak(weak: true)
}

#let chaptertitle(num, title) = heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
#let sec(num, title) = heading(level: 2, outlined: true, bookmarked: true)[#num　#title]
#let subsec(num, title) = heading(level: 3, outlined: true, bookmarked: true)[#num　#title]
#let subsubsec(num, title) = heading(level: 4, outlined: true, bookmarked: true)[#num　#title]
#let subsubsubsec(num, title) = heading(level: 5, outlined: true, bookmarked: true)[#num　#title]

// ---------- 例子 ----------
#let exitem(num, body) = block(above: 0.55em, below: 0.55em, breakable: true, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.38em)
  #grid(
    columns: (2.6em, 1fr), column-gutter: 0.35em,
    align: (right + top, left + top),
    text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)[(#num)],
    body,
  )
]
#let sublist(body) = block(above: 0.15em, below: 0.15em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.64em, spacing: 0.38em)
  #body
]
#let subitem(letter, body) = grid(
  columns: (1.5em, 1fr), column-gutter: 0.3em,
  align: (left + top, left + top),
  text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)[#letter],
  body,
)

// 逐词对齐的间隔行对照（lines：每行是内容数组；trans：中文自由翻译）
#let gloss(lines, trans: none, note: none) = block(
  above: 0.35em, below: 0.45em, breakable: false, width: 100%,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.52em, spacing: 0.3em)
  #set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.6pt)
  #let ncols = lines.fold(1, (m, l) => calc.max(m, l.len()))
  #let cells = ()
  #for l in lines {
    for i in range(ncols) {
      cells.push(if i < l.len() { l.at(i) } else { [] })
    }
  }
  #grid(columns: (auto,) * ncols, column-gutter: 0.48em, row-gutter: 0.42em, align: left + bottom, ..cells)
  #if note != none {
    v(0.12em)
    align(right)[#text(size: 9pt)[#note]]
  }
  #if trans != none {
    v(0.22em)
    pad(left: 1.8em)[
      #set par(first-line-indent: 0pt, leading: 0.72em, justify: false)
      #text(size: 9.8pt)[#trans]
    ]
  }
]

// ---------- 句法树（CeTZ） ----------
#let stree(root, grow: 1.55, spread: 0.68, size: 8.6pt, pad: 0.11) = layout(region => {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: size)
  set par(first-line-indent: 0pt)
  let c = canvas({
    import draw: *
    set-style(content: (padding: pad, fill: white))
    tree.tree(root, grow: grow, spread: spread)
  })
  let w = measure(c).width
  if w > region.width {
    align(center, scale(x: region.width / w * 100%, reflow: true, c))
  } else {
    align(center, c)
  }
})
#let treebox(body) = block(above: 0.45em, below: 0.45em, breakable: false, width: 100%)[
  #set par(first-line-indent: 0pt)
  #body
]

// ---------- 表格 / 图 ----------
#let capblock(num, label, cap) = align(center)[
  #block(width: 88%, above: 0.32em, below: 0.25em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
    #set text(font: ("Noto Sans SC", "Times New Roman"), size: 9.2pt)
    #strong[#label #num]　#cap
  ]
]
#let tablebox(num, cap, body, size: 9pt) = block(above: 0.9em, below: 0.9em, breakable: false, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.35em)
  #set text(font: ("Times New Roman", "Noto Serif SC"), size: size)
  #align(center)[#body]
  #capblock(num, [表], cap)
]
#let figurebox(num, cap, body) = block(above: 0.9em, below: 0.9em, breakable: false, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.35em)
  #align(center)[#body]
  #capblock(num, [图], cap)
]

// ---------- 引文 / 列表 ----------
#let quotebox(body) = block(
  width: 100%, inset: (left: 1.5em, right: 1em), above: 0.75em, below: 0.75em,
  stroke: (left: 1.2pt + rgb("#b9c4d0")),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em, spacing: 0.55em)
  #set text(size: 9.8pt)
  #body
]
#let mylist(items, numbered: false) = block(above: 0.45em, below: 0.45em, breakable: true)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.45em)
  #grid(
    columns: (1.7em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (
      text(font: ("Times New Roman", "Noto Serif SC"))[#(if numbered { str(i + 1) + "." } else { "•" })],
      it,
    )).flatten()
  )
]
