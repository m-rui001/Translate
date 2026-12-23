// ============================================================
//  《移动健康的民族志进路》中文译本
//  An Anthropological Approach to mHealth
//  Charlotte Hawkins, Patrick Awondo and Daniel Miller (eds.)
//  UCL Press, 2024（CC BY-NC-ND 4.0）
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-main = rgb("#0f5c73")
#let c-main-d = rgb("#093d4e")
#let c-accent = rgb("#2f8f7a")
#let c-accent-l = rgb("#eaf5f2")
#let c-amber = rgb("#a8641c")
#let c-soft = rgb("#eaf2f5")
#let c-line = rgb("#b6ccd4")
#let c-ink = luma(22)
#let c-ink2 = luma(72)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 7.8pt, fill: luma(128), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[移动健康的民族志进路　·　坟头草译]
      }
    },
    footer: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 8.2pt, fill: luma(110), font: ("Times New Roman", "Noto Sans SC"))
        align(center, counter(page).display())
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：部分扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 6.2cm, below: 1.4em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #align(center)[
        #line(length: 28%, stroke: 1.4pt + c-accent)
        #v(0.8em)
        #text(size: 23pt, weight: "bold", fill: c-main-d, it.body)
        #v(0.75em)
        #line(length: 20%, stroke: 0.8pt + c-line)
      ]
    ]
  }
  // 二级标题：章
  show heading.where(level: 2): it => {
    block(above: 1.1em, below: 1.0em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em, linebreaks: "optimized")
      #line(length: 100%, stroke: 1.5pt + c-main)
      #v(0.75em)
      #text(size: 16.8pt, weight: "bold", fill: c-main-d, it.body)
      #v(0.55em)
      #line(length: 32%, stroke: 0.9pt + c-accent)
    ]
  }
  // 三级标题：节
  show heading.where(level: 3): it => block(above: 1.35em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 13pt, weight: "bold", fill: c-main, it.body)
    #v(0.12em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  // 四级标题：小节
  show heading.where(level: 4): it => block(above: 1.0em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
    #text(size: 11.4pt, weight: "bold", fill: c-accent, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  body
}

// 章首：一行标题（进入目录）＋作者行（不进目录）
#let chaphead(num, title, authors: (), level: 2, en: none) = {
  pagebreak(weak: true)
  if level == 2 {
    heading(level: 2, outlined: true, bookmarked: true)[第 #num 章　#title]
  } else {
    heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
  }
  block(above: 0.1em, below: 1.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    #text(size: 10.6pt, fill: c-ink2)[#authors.join("　")]
    #if en != none {
      linebreak()
      v(0.15em)
      text(size: 8.8pt, fill: luma(115), font: "Times New Roman", style: "italic")[#en]
    }
  ]
}

// 部分扉页（一级标题进入目录与书签）
#let partpage(title, en: none, sub: none) = {
  heading(level: 1, outlined: true, bookmarked: true)[#title]
  block(above: 0.2em, below: 0em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
    #align(center)[
      #if en != none { text(size: 10.5pt, fill: luma(110), font: "Times New Roman", style: "italic")[#en] }
      #if sub != none {
        v(0.55em)
        text(size: 10.2pt, fill: luma(85))[#sub]
      }
    ]
  ]
  pagebreak()
}

// 引文块（用于访谈与文献引语）
#let quote(body) = block(
  width: 100%, above: 0.55em, below: 0.62em,
  inset: (left: 11pt, right: 4pt, top: 1pt, bottom: 1pt),
  stroke: (left: 1.8pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.8pt, fill: luma(48))
  #body
]

// 图注：88% 宽、两端对齐、行距 0.72em
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set align(left)
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（紧边界裁剪）
#let figr(num, cap, src, width: 80%, above: 0.95em, label: none) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.35em)
  #figcap(num, cap)
]

// 双联图
#let figpair(num, cap, src1, src2, w1: 32%, w2: 32%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (w1, w2), column-gutter: 1.4em,
    box(width: 100%, image(src1, width: 100%)),
    box(width: 100%, image(src2, width: 100%))))
  #v(0.35em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图
#let figcetz(num, cap, body, width: 86%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.35em)
  #figcap(num, cap)
]

// 表题（置于表格上方，88% 宽）
#let tabcap(num, cap) = block(width: 100%, above: 0.95em, below: 0.38em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #block(width: 88%)[
      #set align(left)
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
    ]
  ]
]

// 表格封装：标题 + 表格 + 表注
#let tab(num, cap, cols, body, note: none, size: 8.8pt, widths: auto) = {
  tabcap(num, cap)
  block(width: 100%, breakable: false, above: 0.1em, below: 0.4em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, table(
      columns: if widths == auto { cols } else { widths },
      align: left + horizon,
      stroke: (x, y) => (
        top: if y == 0 { 1pt + c-main } else { 0.35pt + luma(196) },
        bottom: if y == 0 { 0.7pt + c-main } else { 0.35pt + luma(196) },
        left: none, right: none,
      ),
      inset: (x: 4pt, y: 3.2pt),
      ..body
    ))
  ]
  if note != none { tabnote(note) }
}

#let tabnote(body) = block(width: 96%, above: 0.22em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// 列表（grid 两列，避免悬挂错位）
#let glist(..items, marker: "•") = table(
  columns: (1.2em, 1fr), column-gutter: 0.35em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
)
#let glistx(items, markers: none) = table(
  columns: (1.6em, 1fr), column-gutter: 0.35em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(fill: c-main-d)[#if markers == none { (i+1) } else { markers.at(i) }],
    it)).flatten()
)

// 参考文献条目（grid 悬挂缩进，9.3pt，西文优先 Times New Roman）
#let reflist(items, title: [参考文献]) = {
  block(above: 1.15em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 12.6pt, weight: "bold", fill: c-main)[#title]
    #v(0.22em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.42em)
    #set text(size: 9.2pt)
    #table(
      columns: (1.0em, 1fr), column-gutter: 0.32em,
      stroke: none, inset: (x: 0pt, y: 2.1pt),
      align: (left + top, left + top),
      ..items.map(it => ([], it)).flatten()
    )
  ]
}

// 注释条目
#let notelist(items) = {
  block(above: 1.15em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 12.6pt, weight: "bold", fill: c-main)[注释]
    #v(0.22em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.38em)
    #set text(size: 8.7pt)
    #table(
      columns: (1.7em, 1fr), column-gutter: 0.32em,
      stroke: none, inset: (x: 0pt, y: 2pt),
      align: (right + top, left + top),
      ..items.map(((n, it)) => ([#n.], it)).flatten()
    )
  ]
}

// 封面
#let cover-page() = page(margin: 0cm, numbering: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 14.2cm, fill: c-main-d, stroke: none))
  #place(top + left, dx: 0cm, dy: 0cm, rect(width: 100%, height: 0.5cm, fill: c-accent, stroke: none))
  // 装饰性手机信号/网格元素
  #place(top + left, dx: 0cm, dy: 14.2cm, rect(width: 100%, height: 0.16cm, fill: rgb("#8fc8bd"), stroke: none))
  #place(top + left, dx: 1.9cm, dy: 2.0cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.3em)
    #text(size: 8.6pt, fill: rgb("#c6dfe5"), font: "Times New Roman")[UCL PRESS　·　开放获取（CC BY-NC-ND 4.0）]
  ])
  #place(top + left, dx: 1.9cm, dy: 4.5cm, box(width: 15.4cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.46em)
    #text(size: 30pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[移动健康的\ 民族志进路]
    #v(0.7em)
    #text(size: 13.5pt, fill: rgb("#d3e8ed"))[An Anthropological Approach to mHealth]
    #v(0.85em)
    #line(length: 26%, stroke: 1.2pt + rgb("#7fbfb0"))
    #v(0.72em)
    #text(size: 10.4pt, fill: rgb("#cfe4e9"))[
      夏洛特·霍金斯　帕特里克·阿旺多\
      丹尼尔·米勒　编
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 15.35cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13.2pt, weight: "bold", fill: c-main-d)[夏洛特·霍金斯　帕特里克·阿旺多　丹尼尔·米勒　编]
    #v(0.45em)
    #text(size: 9.4pt, fill: luma(82), font: "Times New Roman")[
      Charlotte Hawkins · Patrick Awondo · Daniel Miller (Eds.)
    ]
    #v(1.35em)
    #text(size: 12.4pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.75cm, box(width: 15.6cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.48em)
    #text(size: 8.4pt, fill: luma(108))[
      原书 UCL Press 2024 年版（CC BY-NC-ND 4.0）中文全译本\
      本译本供学习研究使用，署名原作者与译者
    ]
  ])
]

// 书名页
#let title-page() = page(numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.7cm)
  #align(center)[
    #text(size: 23pt, weight: "bold", fill: c-main-d)[移动健康的民族志进路]
    #v(0.85em)
    #text(size: 10.8pt, font: "Times New Roman", style: "italic")[
      An Anthropological Approach to mHealth
    ]
    #v(1.9em)
    #text(size: 11.6pt)[夏洛特·霍金斯（Charlotte Hawkins）\
      帕特里克·阿旺多（Patrick Awondo）\
      丹尼尔·米勒（Daniel Miller）　编]
    #v(0.65em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(3.0cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(75))[
        原书：Charlotte Hawkins, Patrick Awondo and Daniel Miller (eds.), *An Anthropological Approach to mHealth*, London: UCL Press, 2024, https://doi.org/10.14324/111.9781787354234。\
        原书依 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0）许可出版；本中文译本为学习研究用非商业翻译，署名原作者与译者。
      ]
    ]
  ]
]

// 版权页
#let copyright-page() = page(numbering: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #v(10.5cm)
  #block(width: 78%)[
    #text(size: 8.8pt, fill: luma(72))[
      原书 *An Anthropological Approach to mHealth* 由 Charlotte Hawkins、Patrick Awondo 与 Daniel Miller 编辑，2024 年由伦敦大学学院出版社（UCL Press）出版，ISBN 978-1-78735-423-4（PDF），DOI: 10.14324/111.9781787354234。\
      原书内容 © Editors, 2024；各章文字 © Contributors, 2024；图片 © Contributors and copyright holders named in captions, 2024。原书以 CC BY-NC-ND 4.0 许可发布。\
      中文译本：坟头草译，仅供学习研究之用。
    ]
  ]
]

#let toc-page() = {
  block(above: 0.4em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #text(size: 20pt, weight: "bold", fill: c-main-d)[目　　录]
    ]
  ]
  outline(title: none, depth: 2, indent: 1.1em)
}

// 动态页码引用（用于插图目录）
#let pnum(key) = context {
  let locs = query(label(key))
  if locs.len() == 0 { [—] } else {
    let loc = locs.at(0).location()
    counter(page).at(loc).first()
  }
}

// 静态目录条目（图/表目录）
#let listentry(title, key, kind: [图]) = table(
  columns: (2.4em, 1fr, 2.2em), column-gutter: 0.4em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top, right + top),
  [#kind], [#title], [#pnum(key)],
)
