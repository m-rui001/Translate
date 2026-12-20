// 《科学期刊史：皇家学会的出版事业 1665—2015》版式与辅助函数
#import "@preview/cetz:0.5.3": canvas, draw

#let book-title = "科学期刊史：皇家学会的出版事业 1665—2015"
#let ink = rgb("#1b1b1b")
#let accent = rgb("#5a2d12")
#let soft = rgb("#fff8ec")

#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.1cm, bottom: 2.0cm),
    numbering: "1",
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 8pt, fill: luma(145))
        align(center)[科学期刊史：皇家学会的出版事业 1665—2015]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.3em, below: 1.15em, sticky: true, {
      align(center, text(size: 18.5pt, weight: "bold", fill: accent, it.body))
    })
  }
  show heading.where(level: 2): it => {
    block(above: 1.15em, below: 0.55em, sticky: true, {
      text(size: 12.6pt, weight: "bold", fill: ink, it.body)
    })
  }
  show heading.where(level: 3): it => {
    block(above: 0.9em, below: 0.4em, sticky: true, {
      text(size: 11pt, weight: "bold", fill: ink, it.body)
    })
  }
  show link: set text(fill: rgb("#21537a"))
  body
}

#let h1body(body) = heading(level: 1, outlined: true, bookmarked: true, body)
#let h2body(body) = heading(level: 2, outlined: true, bookmarked: true, body)

#let ch-head(num, title, author: none) = {
  heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
  if author != none {
    align(center, text(size: 9.6pt, fill: luma(82))[#author 著])
    v(0.45em)
  }
}

#let unnumbered-head(title) = {
  heading(level: 1, outlined: true, bookmarked: true, title)
}

#let partpage(num, title, era) = {
  pagebreak(weak: true)
  v(6.2cm)
  align(center)[
    #text(size: 11pt, fill: luma(110), tracking: 0.18em)[第#num部分]
    #v(0.65cm)
    #heading(level: 1, outlined: true, bookmarked: true, title, block(
      above: 0em, below: 0.4em,
      text(size: 24pt, weight: "bold", fill: accent)[#title]
    ))
    #v(0.35cm)
    #text(size: 12pt, fill: luma(90))[#era]
  ]
}

#let source-line(body) = {
  align(center, block(width: 90%, text(size: 9pt, fill: luma(90), body)))
}

// 图片图：紧贴内容；图注 88% 宽、两端对齐、0.72em
#let fig(num, caption, path, maxh: 19.6cm, w: 88%) = block(
  width: 100%, above: 0.85em, below: 0.95em, breakable: false,
  {
    set par(first-line-indent: 0pt, justify: true)
    align(center, image(path, width: w, height: maxh, fit: "contain"))
    v(0.4em)
    align(center, block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.6em)
      #text(size: 9.2pt)[#text(weight: "bold")[图 #num]　#caption]
    ])
  }
)

// CeTZ 重绘插图
#let figc(num, caption, body, maxh: 19.6cm) = block(
  width: 100%, above: 0.85em, below: 0.95em, breakable: false,
  {
    set par(first-line-indent: 0pt, justify: true)
    align(center, body)
    v(0.4em)
    align(center, block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.6em)
      #text(size: 9.2pt)[#text(weight: "bold")[图 #num]　#caption]
    ])
  }
)

// 表题（表上方）与表格块
#let tablecap(num, caption) = block(
  width: 100%, above: 0.8em, below: 0.35em, breakable: false, sticky: true,
  {
    set par(first-line-indent: 0pt, justify: true)
    align(center, block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.2pt)[#text(weight: "bold")[表 #num]　#caption]
    ])
  }
)

#let tableblock(body) = block(
  width: 100%, above: 0.25em, below: 0.9em, breakable: false,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.7em)
    set text(size: 8.5pt)
    set table(stroke: 0.45pt + luma(165), inset: (x: 4pt, y: 3.2pt))
    align(center, body)
  }
)

// 章末注释
#let endnotes(notes) = {
  v(0.9em)
  block(above: 0.4em, below: 0.5em, sticky: true, text(size: 12pt, weight: "bold", fill: ink)[注释])
  set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  set text(size: 8.35pt)
  grid(
    columns: (1.8em, 1fr),
    column-gutter: 0.45em,
    row-gutter: 0.42em,
    align: (right + top, left + top),
    ..notes.enumerate().map(((i, n)) => (
      text(size: 7.9pt, fill: luma(70))[#(i + 1)],
      if type(n) == str { text(size: 8.35pt, n) } else { n }
    )).flatten()
  )
}

// 列表
#let blist(items) = grid(
  columns: (auto, 1fr), column-gutter: 0.55em,
  align: (left + top, left + top),
  ..items.map(it => ([•], it)).flatten()
)

#let blockquote(body) = block(
  width: 100%, above: 0.6em, below: 0.65em,
  inset: (left: 1.5em, right: 1em),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
    set text(size: 9.5pt, fill: luma(52))
    body
  }
)
