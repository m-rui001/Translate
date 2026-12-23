// ============================================================
//  《健康生成论手册（第二版）》中文译本
//  The Handbook of Salutogenesis, 2nd Edition
//  Edited by Maurice B. Mittelmark et al. · Springer 2022 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "refs.typ": refs-data
#import "tables.typ": tab-data

// ---------------- 配色（健康生成：深青、鼠尾草绿、暖琥珀） ----------------
#let c-deep = rgb("#123f3d")
#let c-main = rgb("#1d5c57")
#let c-teal = rgb("#2f7d72")
#let c-sage = rgb("#5b9a86")
#let c-sage-l = rgb("#e8f1ed")
#let c-amber = rgb("#c07a2c")
#let c-amber-l = rgb("#fbf2e5")
#let c-sand = rgb("#f7f4ec")
#let c-soft = rgb("#eaf2ef")
#let c-soft2 = rgb("#f4f8f6")
#let c-line = rgb("#b6c9c3")
#let c-ink = luma(24)
#let c-muted = luma(88)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "健康生成论手册（第二版）",
    author: (
      "莫里斯·B·米特尔马克", "格奥尔格·F·鲍尔", "伦内克·范德拉赫", "于尔根·M·佩利坎",
      "希夫拉·萨吉", "莫妮卡·埃里克松", "本特·林德斯特伦", "克劳迪娅·迈尔·马吉斯特雷蒂", "坟头草",
    ),
    keywords: ("健康生成论", "连贯感", "健康促进", "Antonovsky", "Salutogenesis"),
  )
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.2cm, bottom: 1.95cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.4pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[健康生成论手册（第二版）　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.3pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.78em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: c-deep)
  show heading: set block(sticky: true)

  // 一级标题：章 / 部分 / 前置文章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.85cm, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
      #line(length: 100%, stroke: 2.0pt + c-main)
      #v(0.58em)
      #text(size: 20.5pt, fill: c-deep, it.body)
      #v(0.5em)
      #line(length: 24%, stroke: 1.4pt + c-amber)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.4em, below: 0.6em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13.8pt, fill: c-deep, it.body)
    #v(0.24em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.48em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 11.9pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.38em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10.9pt, fill: c-teal, it.body)
  ]

  // 目录条目
  show outline.entry.where(level: 1): it => {
    v(0.42em, weak: true)
    text(size: 10.8pt, weight: "bold", fill: c-deep, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.4em, text(size: 9.7pt, it))
  }

  show link: set text(fill: c-main)
  show strong: set text(fill: c-deep)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.5pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.3em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.8pt)
  body
}

// ---------------- 标题辅助 ----------------
#let chap(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第 #num 章　#title],
)
#let part-title(label, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [#label　#title],
)
#let front-title(title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true, title,
)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)
#let h4(title) = heading(level: 4, numbering: none, outlined: true, bookmarked: true, title)

// 作者署名行
#let byline(body) = align(center, block(above: 0.1em, below: 0.6em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 10.8pt, fill: luma(62), font: ("Times New Roman", "Noto Serif SC"), body)
])

// 关键词块
#let kwblock(..items) = block(
  width: 100%, above: 0.35em, below: 1.05em,
  inset: (left: 0.75em, right: 0.4em, top: 0.3em, bottom: 0.3em),
  fill: c-soft2, stroke: (left: 2pt + c-sage),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.3em)
  #set text(size: 8.9pt, fill: luma(52))
  #text(weight: "bold", fill: c-main)[关键词：] #items.pos().join([；])
]

// 章首导语（原书斜体摘要/说明）
#let chap-intro(body) = block(
  width: 100%, above: 0.5em, below: 1.0em,
  inset: (left: 0.85em, right: 0.35em, top: 0.2em, bottom: 0.2em),
  stroke: (left: 2.2pt + c-amber),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.5em)
  #set text(size: 9.7pt, fill: luma(40))
  #body
]

// ---------------- 图 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-deep)[图 #num]　#cap]
  ]
]
#let figcetz(num, cap, body, width: 86%, above: 0.85em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.32em)
  #figcap(num, cap)
]
#let figimg(num, cap, src, width: 82%, above: 0.85em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image("figures/" + src, width: 100%)))
  #v(0.3em)
  #figcap(num, cap)
]
#let figmulti(num, cap, srcs, widths: none, above: 0.85em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #let ws = if widths == none { srcs.map(_ => 1fr) } else { widths }
  #grid(columns: ws, column-gutter: 0.5em, align: center + bottom,
    ..srcs.enumerate().map(((i, s)) => box(width: 100%, image("figures/" + s, width: 100%))).flatten())
  #v(0.3em)
  #figcap(num, cap)
]
// 无编号插图（原书装饰/无题图）
#let figplain(src, width: 78%, above: 0.7em) = block(width: 100%, breakable: false, above: above, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image("figures/" + src, width: 100%)))
]

// ---------------- 表 ----------------
#let tabcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-deep)[表 #num]　#cap]
  ]
]
#let render-tab(key, size: 8.4pt) = {
  let d = tab-data.at(key)
  let head-cells = ()
  let body-cells = ()
  let idx = 0
  for r in d.rows {
    for c in r {
      let ishead = c.at("h", default: false)
      let cs = c.at("colspan", default: 1)
      let rs = c.at("rowspan", default: 1)
      let cell = table.cell(
        colspan: cs, rowspan: rs,
        fill: if ishead { c-soft } else { none },
        inset: (x: 3.6pt, y: 3.4pt),
        align: left + horizon,
      )[#text(size: size, weight: if ishead { "bold" } else { "regular" }, fill: if ishead { c-deep } else { c-ink }, c.text)]
      if idx < d.nhead {
        head-cells.push(cell)
      } else {
        body-cells.push(cell)
      }
    }
    idx += 1
  }
  let cols = if d.at("colw", default: none) != none { d.colw.map(w => w * 1fr) } else { d.ncols }
  let tbl = if head-cells.len() > 0 {
    table(columns: cols, stroke: (x, y) => if y == 0 { 1pt + c-main } else { 0.45pt + c-line },
      table.header(..head-cells), ..body-cells)
  } else {
    table(columns: cols, stroke: 0.45pt + c-line, ..body-cells)
  }
  if d.ncols >= 12 {
    text(size: size, tbl)
  } else {
    tbl
  }
}
#let tnote(body) = block(width: 96%, above: 0.2em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.25em)
  #text(size: 8.0pt, fill: luma(72), body)
]
#let tab(key, cap, size: 8.4pt, breakable: true, above: 0.8em, notes: none) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #tabcap(key, cap)
  #v(0.24em)
  #align(center, render-tab(key, size: size))
  #if notes != none {
    v(0.18em)
    tnote(notes)
  }
]

// ---------------- 列表（grid 两列） ----------------
#let blist(..items) = block(width: 100%, above: 0.45em, below: 0.62em, grid(
  columns: (1.1em, 1fr), column-gutter: 0.42em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-amber)[•], it)).flatten()
))
#let olist(..items) = block(width: 100%, above: 0.45em, below: 0.62em, grid(
  columns: (1.7em, 1fr), column-gutter: 0.42em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (text(fill: c-deep, weight: "bold")[#(i + 1).], it)).flatten()
))
#let dlist(..items) = block(width: 100%, above: 0.45em, below: 0.62em, grid(
  columns: (auto, 1fr), column-gutter: 0.7em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.pos().map(it => it).flatten()
))

// ---------------- 引文 / 提要框 ----------------
#let quoteblock(body, by: none) = block(
  width: 100%, above: 0.55em, below: 0.65em,
  inset: (left: 0.9em, right: 0.45em, top: 0.12em, bottom: 0.12em),
  stroke: (left: 2pt + c-sage),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.45em)
  #set text(size: 9.55pt, fill: luma(38))
  #body
  #if by != none { h(0.3em); text(size: 9pt, fill: luma(80), by) }
]
#let fpbox(label, body) = block(
  width: 100%, above: 0.5em, below: 0.6em,
  inset: (left: 0.8em, right: 0.4em, top: 0.25em, bottom: 0.25em),
  fill: c-amber-l, stroke: (left: 2.2pt + c-amber),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em, spacing: 0.4em)
  #set text(size: 9.6pt, fill: luma(36))
  #if label != none { text(weight: "bold", fill: c-amber, size: 9.2pt, label); h(0.4em) }
  #body
]

// ---------------- 参考文献 ----------------
#let refs-block(key) = {
  let items = refs-data.at(key, default: ())
  if items.len() > 0 {
    heading(level: 2, numbering: none, outlined: false, bookmarked: true)[参考文献]
    block(width: 100%, above: 0.35em, below: 0.95em)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.73em, spacing: 0.32em)
      #set text(size: 9.0pt, font: ("Times New Roman", "Noto Serif SC"))
      #grid(
        columns: (1.55em, 1fr), column-gutter: 0.42em,
        align: (left + top, left + top), row-gutter: 0.22em,
        ..items.enumerate().map(((i, it)) => (text(size: 8.8pt, fill: c-main)[#(i + 1).], it)).flatten()
      )
    ]
  }
}

// ---------------- 章末注释 ----------------
#let notes-block(..items) = {
  if items.pos().len() > 0 {
    heading(level: 2, numbering: none, outlined: false, bookmarked: true)[注释]
    block(width: 100%, above: 0.35em, below: 0.9em)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.34em)
      #set text(size: 9.0pt, fill: luma(50))
      #grid(
        columns: (1.35em, 1fr), column-gutter: 0.4em,
        align: (left + top, left + top), row-gutter: 0.26em,
        ..items.pos().enumerate().map(((i, it)) => (text(size: 8.6pt, fill: c-main)[#(i + 1).], it)).flatten()
      )
    ]
  }
}

// ---------------- 封面 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f6f2e9"), stroke: none))
  #place(top + left, rect(width: 100%, height: 13.6cm, fill: c-deep, stroke: none))
  // 顶部细线
  #place(top + left, rect(width: 100%, height: 0.34cm, fill: c-amber, stroke: none))
  // 装饰性 CeTZ：河流与凝聚的同心弧线（象征“生命之河”与连贯感）
  #place(top + left, dx: 2.0cm, dy: 1.15cm, box(width: 17cm, height: 11.2cm)[
    #canvas({
      import draw: *
      let n = 7
      for i in range(n) {
        let r = 1.15 + i * 0.62
        let col = if i == 0 { rgb("#e9b872") } else if calc.rem(i, 2) == 0 { rgb("#7fb8a5") } else { rgb("#a8d0c1") }
        draw.circle((11.2, 5.2), radius: r, stroke: (paint: col, thickness: if i == 0 { 2.0pt } else { 1.1pt }))
      }
      // 生命之河：几条流动曲线
      for k in range(3) {
        draw.bezier(
          (0.4, 8.6 - k * 0.5), (4.2, 7.2 - k * 0.55), (7.0, 9.7 - k * 0.45), (11.2, 8.4 - k * 0.4),
          stroke: (paint: rgb("#cfe6dc"), thickness: 1.3pt),
        )
        draw.bezier(
          (11.2, 8.4 - k * 0.4), (14.8, 7.2 - k * 0.35), (16.4, 6.0 - k * 0.3), (18.6, 4.8 - k * 0.3),
          stroke: (paint: rgb("#cfe6dc"), thickness: 1.3pt),
        )
      }
      // 节点
      for (x, y) in ((1.5, 6.4), (4.3, 4.2), (7.6, 6.9), (14.5, 6.2), (16.8, 4.1), (13.0, 3.4)) {
        draw.circle((x, y), radius: 0.11, fill: rgb("#e9b872"), stroke: none)
        draw.circle((x, y), radius: 0.22, stroke: (paint: rgb("#e9b872"), thickness: 0.7pt))
      }
    })
  ])
  // 标题文字
  #place(top + left, dx: 2.1cm, dy: 14.9cm, box(width: 17cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
    #text(size: 10pt, fill: c-amber, weight: "bold", tracking: 2.2pt)[健康促进与公共卫生前沿译丛]
    #v(0.55cm)
    #text(size: 40pt, fill: c-deep, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))[健康生成论手册]
    #v(0.12cm)
    #text(size: 19pt, fill: c-main, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))[（第二版）]
    #v(0.55cm)
    #line(length: 30%, stroke: 1.6pt + c-amber)
    #v(0.45cm)
    #text(size: 13.2pt, fill: luma(48), font: ("Noto Serif SC", "Times New Roman"))[从起源到当代的健康生成理论、研究与实践]
    #v(1.25cm)
    #text(size: 11pt, fill: luma(58), font: ("Noto Serif SC", "Times New Roman"))[
      莫里斯·B·米特尔马克　等 编\
      坟头草　译
    ]
  ])
  #place(bottom + left, dx: 2.1cm, dy: -1.25cm, box(width: 17cm)[
    #set par(first-line-indent: 0pt, justify: false)
    #line(length: 100%, stroke: 0.5pt + c-line)
    #v(0.25cm)
    #grid(columns: (1fr, auto), align: (left, right),
      text(size: 8.6pt, fill: luma(95), font: ("Times New Roman", "Noto Serif SC"))[The Handbook of Salutogenesis · Second Edition · Springer 2022],
      text(size: 8.6pt, fill: luma(95), font: ("Times New Roman", "Noto Serif SC"))[CC BY 4.0 开放获取],
    )
  ])
]

// ---------------- 扉页 / 版权页 ----------------
#let title-page() = page(numbering: none, header: none, margin: (x: 2.6cm, top: 4.2cm, bottom: 2.2cm))[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.8em)
  #align(center)[
    #text(size: 10pt, fill: c-amber, weight: "bold", tracking: 1.5pt)[健康促进与公共卫生前沿译丛]
    #v(1.2cm)
    #text(size: 32pt, weight: "bold", fill: c-deep, font: ("Noto Sans SC", "Times New Roman"))[健康生成论手册]
    #v(0.2cm)
    #text(size: 16pt, weight: "bold", fill: c-main, font: ("Noto Sans SC", "Times New Roman"))[（第二版）]
    #v(0.7cm)
    #line(length: 26%, stroke: 1.3pt + c-amber)
    #v(0.6cm)
    #text(size: 12pt, fill: luma(55))[The Handbook of Salutogenesis · Second Edition]
    #v(1.4cm)
    #text(size: 10.6pt, fill: luma(40))[
      莫里斯·B·米特尔马克（Maurice B. Mittelmark）\
      格奥尔格·F·鲍尔（Georg F. Bauer）\
      伦内克·范德拉赫（Lenneke Vaandrager）\
      于尔根·M·佩利坎（Jürgen M. Pelikan）\
      希夫拉·萨吉（Shifra Sagy）\
      莫妮卡·埃里克松（Monica Eriksson）\
      本特·林德斯特伦（Bengt Lindström）\
      克劳迪娅·迈尔·马吉斯特雷蒂（Claudia Meier Magistretti）\
    ]
    #v(0.35cm)
    #text(size: 10.2pt, fill: luma(60))[编]
    #v(1.3cm)
    #text(size: 12pt, fill: c-deep)[坟头草　译]
    #v(2.6cm)
    #text(size: 9.4pt, fill: luma(85))[施普林格·自然出版社　2022]
  ]
]

#let copyright-page() = page(numbering: none, header: none, margin: (x: 2.4cm, top: 2.2cm, bottom: 2.0cm))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.7em)
  #set text(size: 8.9pt, fill: luma(45))
  #v(1cm)
  #block(width: 100%)[
    #text(size: 10.5pt, weight: "bold", fill: c-deep)[健康生成论手册（第二版）]
  ]
  #line(length: 100%, stroke: 0.5pt + c-line)
  #v(0.3cm)
  原书名：*The Handbook of Salutogenesis, Second Edition*\
  编者：Maurice B. Mittelmark, Georg F. Bauer, Lenneke Vaandrager, Jürgen M. Pelikan, Shifra Sagy, Monica Eriksson, Bengt Lindström, Claudia Meier Magistretti\
  出版：Springer Nature Switzerland AG, 2022\
  开放获取许可：Creative Commons Attribution 4.0 International License（CC BY 4.0）\
  中文翻译：坟头草\
  #v(0.5cm)
  #text(size: 8.4pt, fill: luma(70))[
    本书根据 Springer 2022 年开放获取版 *The Handbook of Salutogenesis*（2nd ed.）译出。原书以 CC BY 4.0 许可发布，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当注明原作者与来源、提供许可协议链接，并说明是否作出修改。书中图片及其他第三方材料的许可情况以原书标注为准。\
  ]
  #v(0.4cm)
  #text(size: 8.4pt, fill: luma(70))[
    中文版权归译者所有。本书仅供学习与研究使用；引用请注明原书出处。\
  ]
]

// ---------------- 目录页 ----------------
#let toc-page() = page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #text(size: 19pt, weight: "bold", fill: c-deep, font: ("Noto Sans SC", "Times New Roman"))[目　录]
    #v(0.25em)
    #line(length: 18%, stroke: 1.2pt + c-amber)
  ]
  #v(0.9em)
  #outline(title: none, depth: 2)
]

// ---------------- 部分扉页（可选装饰，不单独产生标题） ----------------
#let part-banner(kicker, title, lead: none) = block(width: 100%, above: 3.0cm, below: 1.6cm)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #text(size: 10.5pt, fill: c-amber, weight: "bold", tracking: 1.2pt)[#kicker]
  #v(0.42cm)
  #line(length: 100%, stroke: 1.8pt + c-main)
  #v(0.38cm)
  #text(size: 23pt, fill: c-deep)[#title]
  #v(0.4cm)
  #line(length: 22%, stroke: 1.3pt + c-amber)
  #if lead != none {
    v(0.9cm)
    block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #text(size: 10.6pt, fill: luma(45), lead)
    ]
  }
]
