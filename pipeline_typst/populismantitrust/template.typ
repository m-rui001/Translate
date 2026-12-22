// 《民粹主义与反垄断：民粹政府对竞争法体系的影响》中文版式模板
// 原著：Maciej Bernatt, Populism and Antitrust: The Illiberal Influence of Populist Government
//       on the Competition Law System (Cambridge University Press, 2022)
// 中文翻译：坟头草

#let book-title = "民粹主义与反垄断"
#let book-subtitle = "民粹政府对竞争法体系的影响"
#let book-title-full = book-title + "：" + book-subtitle
#let book-title-en = "Populism and Antitrust: The Illiberal Influence of Populist Government on the Competition Law System"
#let book-author = "马切伊·贝尔纳特（Maciej Bernatt）"
#let book-translator = "坟头草　译"
#let running-head = "民粹主义与反垄断　·　民粹政府对竞争法体系的影响"

// 主题色
#let c-accent = rgb("#7a2a22")     // 深绛红
#let c-deep = rgb("#12314c")       // 墨蓝
#let c-ink = rgb("#1d232a")
#let c-muted = rgb("#555e68")
#let c-rule = rgb("#b8bfc6")

// ---------- 全书样式封装 ----------
#let book(body) = {
  set document(
    title: book-title-full,
    author: ("Maciej Bernatt", "坟头草"),
    keywords: ("民粹主义", "反垄断", "竞争法", "非自由主义", "法治", "欧盟"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.35cm, right: 2.35cm, top: 2.3cm, bottom: 2.35cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 8pt, fill: rgb("#7f8790"), font: ("Times New Roman", "Noto Serif SC"))
        #h(1fr) #running-head #h(1fr)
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
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  show heading: set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh")
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  // 一级标题：章 / 部分 / 参考文献 / 索引 / 致谢
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 1.5em, below: 1.3em)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
      #align(center, text(size: 19pt, weight: "bold", fill: c-deep, it))
    ]
  }
  show heading.where(level: 2): it => block(above: 1.2em, below: 0.65em)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 12.8pt, weight: "bold", fill: c-deep, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.0pt, weight: "bold", fill: c-ink, it)
  ]
  // 目录条目
  show outline.entry.where(level: 1): it => block(
    width: 100%, above: 0.62em, below: 0.16em,
    text(weight: "bold", size: 10.6pt, it),
  )
  show outline.entry.where(level: 2): it => block(
    width: 100%, above: 0.16em, below: 0.16em,
    pad(left: 1.6em, text(size: 9.7pt, it)),
  )
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.4pt, font: ("Times New Roman", "Noto Serif SC"))
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.35em)
  show figure.caption: it => align(center, block(width: 88%, above: 0.5em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
    #set text(size: 9.2pt)
    #it.body
  ])
  show link: set text(fill: c-accent)
  body
}

// ---------- 页码标记与交叉页码 ----------
#let pgmark(n) = [#metadata(n)#label("p" + str(n))]
#let pg(n) = context counter(page).at(label("p" + str(n))).first()

// ---------- 标题构件（标题体保持单行纯文本，供目录使用） ----------
#let ch(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第 #num 章　#title],
)
#let part(label, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [#label　#title],
)
#let plain-h1(title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true, title,
)
#let sec(letter, title) = heading(
  level: 2, numbering: none, outlined: true, bookmarked: true,
  [#letter　#title],
)
#let subsec(title) = heading(
  level: 3, numbering: none, outlined: false, bookmarked: true, title,
)

// ---------- 部分扉页 ----------
#let part-page(label, title, en-title) = {
  pagebreak(weak: true)
  v(4.6cm)
  align(center, block(width: 80%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    #text(size: 10pt, fill: c-muted, tracking: 0.14em)[#label]
  ])
  v(0.5cm)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true,
    [#label　#title])
  v(1.2cm)
  align(center, line(length: 30%, stroke: 0.6pt + c-rule))
  v(0.8cm)
  align(center, block(width: 78%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    #text(size: 10pt, style: "italic", fill: c-muted, en-title)
  ])
}

// ---------- 脚注（保留原书编号） ----------
#let fn(num, body) = footnote(numbering: _ => [#num], body)

// ---------- 引文块 ----------
#let quote-block(body) = block(
  width: 100%, inset: (left: 1.4em, right: 0.8em), above: 0.75em, below: 0.75em,
  stroke: (left: 1.1pt + rgb("#b9c4d0")),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.5pt)
  #body
]

// ---------- 无序列表 ----------
#let bullet-list(..args) = {
  let items = args.pos()
  if items.len() == 1 and type(items.at(0)) == array { items = items.at(0) }
  block(above: 0.55em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.62em)
    #grid(
      columns: (1.1em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em,
      align: (left + top, left + top),
      ..items.map(it => (text(fill: c-deep)[•], [#it])).flatten()
    )
  ]
}

// ---------- 有序列表 ----------
#let num-list(..args) = {
  let items = args.pos()
  if items.len() == 1 and type(items.at(0)) == array { items = items.at(0) }
  block(above: 0.55em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.62em)
    #grid(
      columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.5em,
      align: (right + top, left + top),
      ..items.enumerate().map(((i, it)) => (text(size: 9.6pt)[#(i + 1).], [#it])).flatten()
    )
  ]
}

// ---------- 图（图注在下） ----------
#let fig-block(num, cap, body) = figure(
  block(width: 100%, breakable: false, above: 1.0em, below: 0.2em, align(center, body)),
  caption: [#num　#cap],
  numbering: none,
)

// ---------- 表（表注在上） ----------
#let tab-block(num, cap, body) = block(
  width: 100%, breakable: true, above: 1.0em, below: 0.9em,
)[
  #align(center, block(width: 92%, above: 0.2em, below: 0.55em)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
    #set text(size: 9.3pt, weight: "bold")
    #text(fill: c-ink)[#num　#cap]
  ])
  #body
]

// ---------- 表格通用单元 ----------
#let tcell(body, align: center + horizon, size: 9pt) = align(align,
  text(size: size, font: ("Times New Roman", "Noto Serif SC"), body))
#let thead(body) = text(weight: "bold", size: 8.9pt, body)
