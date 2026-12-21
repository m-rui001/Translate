// ============================================================
//  《印欧语系：系统发育视角》中文译本版式
//  Thomas Olander (ed.), The Indo-European Language Family:
//  A Phylogenetic Perspective, Cambridge University Press, 2022 (CC BY-NC-ND 4.0)
// ============================================================

#let accent = rgb("#1e4d7b")
#let accent2 = rgb("#8a3b2a")
#let ink-soft = luma(80)
#let box-bg = luma(247)
#let sans = ("Noto Sans SC", "Times New Roman")
#let serif = ("Times New Roman", "DejaVu Serif", "Noto Serif SC")
#let ling = ("Times New Roman", "DejaVu Serif", "Noto Serif SC")

// ---------- 标题辅助 ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let h4(t) = heading(level: 4, outlined: false, bookmarked: false, t)

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.78em,
  below: 0.78em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#num)]),
  )
]
#let eqc(body) = block(
  width: 100%,
  breakable: false,
  above: 0.72em,
  below: 0.72em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------- 图块 ----------
#let figblock(num, caption, body) = block(
  width: 100%,
  breakable: false,
  above: 0.95em,
  below: 0.95em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, body)
  #v(0.32em)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[图 #num]　#caption
    ]
  ]
]
#let fig(num, caption, body) = figblock(num, caption, body)
#let imgfig(num, caption, path, width: 86%) = figblock(num, caption, image(path, width: width))

// ---------- 表块（表题在上） ----------
#let tabblock(num, caption, body, breakable: true) = block(
  width: 100%,
  breakable: breakable,
  above: 0.9em,
  below: 0.9em,
)[
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[表 #num]　#caption
    ]
  ]
  #v(0.35em)
  #set text(size: 9.0pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #body
]
#let tab(num, caption, body, breakable: true) = tabblock(num, caption, body, breakable: breakable)

// ---------- 引文块 / 例证块 ----------
#let exblock(body, size: 9.4pt, fill: none) = block(
  width: 100%,
  fill: fill,
  inset: if fill == none { (left: 1.6em, right: 0.2em, top: 0.15em, bottom: 0.15em) } else { (x: 8pt, y: 5pt) },
  breakable: false,
  above: 0.55em,
  below: 0.55em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em, spacing: 0.55em)
  #set text(size: size)
  #body
]

// 语言学例证行（原文—释义），用 grid 对齐
#let exrow(items, widths: none, size: 9.3pt) = {
  let w = if widths == none { (auto,) * items.len() } else { widths }
  grid(columns: w, column-gutter: 0.7em, row-gutter: 0.25em,
    align: left + top,
    ..items.map(it => text(size: size, it)))
}

// ---------- 引文块 ----------
#let quoteblock(body, size: 9.3pt) = block(
  width: 92%,
  inset: (left: 10pt, right: 4pt, top: 2pt, bottom: 2pt),
  stroke: (left: 1.2pt + luma(170)),
  breakable: false,
  above: 0.6em,
  below: 0.6em,
)[
  #set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
  #set text(size: size, fill: luma(35))
  #body
]

// ---------- 列表 ----------
#let blist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.map(it => ([•], it)).flatten()
)
#let nlist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten()
)
#let dlist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.flatten()
)

// 通用数据表
#let datatable(headers, rows, widths: none, size: 8.8pt) = {
  let w = if widths == none { range(headers.len()).map(_ => 1fr) } else { widths }
  set text(size: size)
  table(
    columns: w,
    stroke: 0.45pt + luma(185),
    inset: (x: 4.5pt, y: 3.4pt),
    align: (x, y) => if y == 0 { center + horizon } else { left + top },
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..headers.map(h => text(weight: "bold", h)),
    ..rows.flatten(),
  )
}

// ---------- 参考文献 ----------
#let ref-entry(body) = block(above: 0.22em, below: 0.22em)[
  #par(first-line-indent: 0pt, hanging-indent: 1.35em, leading: 0.72em)[#body]
]
#let refhead() = block(above: 1.1em, below: 0.45em)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, weight: "bold", size: 11.5pt, fill: accent)[参考文献]
]
#let refsub(title) = block(above: 0.85em, below: 0.35em)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, weight: "bold", size: 10pt, fill: accent)[#title]
]

// 脚注样式
#let fnote(body) = footnote(body)

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "印欧语系：系统发育视角", author: "Thomas Olander（编）")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.0cm, bottom: 1.9cm),
    numbering: "1",
    number-align: center,
    footer: context [
      #set text(size: 9pt, fill: luma(120))
      #align(center)[#counter(page).display()]
    ],
  )
  set text(
    font: serif,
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
  show heading: set text(font: sans, weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.15em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18.5pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.35em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: luma(40), it)
  ]
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show footnote.entry: set text(size: 8.8pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  body
}

// ---------- 封面 / 扉页 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: sans)
  #v(2.0cm)
  #align(center)[
    #text(size: 11pt, fill: accent2, weight: "bold", tracking: 1pt)[历史语言学 · 语言谱系学]
    #v(0.7cm)
    #text(size: 33pt, weight: "bold", fill: accent)[印欧语系]
    #v(0.25cm)
    #text(size: 20pt, weight: "bold", fill: accent)[系统发育视角]
    #v(0.65cm)
    #text(size: 12.5pt, fill: luma(60))[The Indo-European Language Family]
    #v(0.18cm)
    #text(size: 12.5pt, fill: luma(60))[A Phylogenetic Perspective]
  ]
  #v(1.0cm)
  #align(center)[
    #line(length: 62%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 15pt)[托马斯·奥兰德（Thomas Olander）　编]
    #v(0.35cm)
    #text(size: 12.5pt, fill: luma(60))[Cambridge University Press · 2022]
    #v(0.9cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    © 2022 Cambridge University Press。\
    依 CC BY-NC-ND 4.0（署名—非商业性使用—禁止演绎 4.0 国际）许可出版，开放获取。\
    本中文译本为原著的翻译作品，供非商业学习研究使用。\
    #link("https://creativecommons.org/licenses/by-nc-nd/4.0/")[creativecommons.org/licenses/by-nc-nd/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.6cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[印欧语系：系统发育视角]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[The Indo-European Language Family: A Phylogenetic Perspective]
  ]
  #v(1.0em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em, spacing: 0.6em)
    #strong[编者]：托马斯·奥兰德（Thomas Olander，哥本哈根大学）\
    #strong[著者]：Lucien van Beek、James Clackson、Bjarne Simmelkjær Sandgaard Hansen、Adam Hyllested、Brian D. Joseph、Anders Richardt Jørgensen、Alwin Kloekhorst、Guus Jan Kroonen、Martin Joachim Kümmel、Thomas Olander、Birgit Anette Olsen、Michaël Peyrot、Dariusz Piwowarczyk、Tijmen Pronk、Don Ringe、Rasmus Thorsø、Michael Weiss\
    #strong[译者]：坟头草\
    #strong[原著出版]：Cambridge University Press，2022 年（2023 年印次）\
    #strong[DOI]：10.1017/9781108758666\
    #strong[许可]：CC BY-NC-ND 4.0\
  ]
  #v(1.2em)
  #set par(leading: 0.85em)
  #set text(size: 9.8pt)
  本书原版为开放获取出版物，可从剑桥大学出版社在线获取。全书共十五章，另有导论所附的术语说明与各章参考文献；正文含 19 幅插图、9 张表格及大量印欧语历史比较语言学例证。\
  #v(0.8em)
  #text(size: 9.2pt, fill: luma(80))[中文版说明：书中转写保留原著使用的国际音标、希腊文、梵文、楔形文字转写及历史语言学重建记号（带星号形式）。语法术语与语言名称采用汉语学界通行译名；部分专门术语首次出现时附原文，以便对照。]
]

// ---------- 版权页 ----------
#let copyright-page() = page(margin: 2.2cm)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.82em, spacing: 0.8em)
  #set text(size: 9.2pt)
  #text(font: sans, weight: "bold", size: 14pt, fill: accent)[版权与许可]
  #v(0.8em)
  原书：Thomas Olander (ed.), _The Indo-European Language Family: A Phylogenetic Perspective_. Cambridge: Cambridge University Press, 2022. ISBN 978-1-108-49979-8（精装）；978-1-108-73152-2（平装）；978-1-108-75866-6（电子书）。DOI: 10.1017/9781108758666。\
  #v(0.4em)
  © Cambridge University Press 2022。原书以知识共享许可协议 CC BY-NC-ND 4.0 开放获取出版，允许为非商业目的复制、分发和传播，须署名原作者并注明出处；不得分发演绎作品。许可全文见 creativecommons.org/licenses/by-nc-nd/4.0。\
  #v(0.4em)
  本书中文译本系根据上述开放获取版本翻译，供非商业学习与研究使用。译本中保留原书章节结构、图、表、例证与参考文献；语言学术语及例证的汉语释义由译者根据上下文译出。原书个别章末附注及参考文献中提到的出版年份、卷期与页码均按原文保留。\
  #v(0.4em)
  剑桥大学出版社对本书中引用的外部网址的持久性及准确性不承担责任。\
  #v(1.2em)
  #text(weight: "bold")[原著目录]
  #v(0.3em)
  #set text(size: 9.2pt)
  #par(leading: 0.72em)[
  第一章　导论（托马斯·奥兰德）\
  第二章　语言分组的方论（詹姆斯·克拉克森）\
  第三章　语言年代与分组的计算方法（达留什·皮沃瓦奇克）\
  第四章　从计算支序学中能学到（与学不到）什么（唐·林奇）\
  第五章　安纳托利亚语族（阿尔温·克卢克霍斯特）\
  第六章　吐火罗语族（米夏埃尔·佩罗）\
  第七章　意大利—凯尔特语（托马斯·奥兰德）\
  第八章　意大利语族（迈克尔·韦斯）\
  第九章　凯尔特语族（吕西安·范贝克）\
  第十章　日耳曼语族（比亚内·S. S. 汉森、胡斯·J. 克罗宁）\
  第十一章　希腊语族（吕西安·范贝克）\
  第十二章　亚美尼亚语族（比尔吉特·A. 奥尔森、拉斯穆斯·托尔瑟）\
  第十三章　阿尔巴尼亚语族（亚当·希勒斯特德、布莱恩·D. 约瑟夫）\
  第十四章　印度—伊朗语族（马丁·约阿希姆·屈梅尔）\
  第十五章　波罗的—斯拉夫语族（泰门·普龙克）\
  索引
  ]
]

// ---------- 罗马数字页脚（目录等前置页） ----------
#let roman-page() = {
  set page(numbering: "i", footer: context [
    #set text(size: 9pt, fill: luma(120))
    #align(center)[#counter(page).display("i")]
  ])
}
