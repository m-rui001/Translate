// ============================================================
//  《国际研究的世界史》中文译本
//  World History for International Studies
//  Isabelle Duyvesteyn & Anne Marieke van der Wal (eds.)
//  Leiden University Press 2022 · CC BY-NC-ND 4.0
// ============================================================

// ---------------- 配色 ----------------
#let c-green = rgb("#5f9c45")
#let c-dark = rgb("#2f5526")
#let c-mid = rgb("#79b364")
#let c-light = rgb("#eef6e8")
#let c-pale = rgb("#f7faf4")
#let c-orange = rgb("#b97a2b")
#let c-line = rgb("#c3d5ba")
#let c-ink = luma(28)

#let book-title = "国际研究的世界史"
#let book-title-en = "World History for International Studies"
#let book-editors = "伊莎贝尔·杜伊费斯泰因　安妮·玛丽克·范德瓦尔　编"
#let book-editors-en = "Isabelle Duyvesteyn and Anne Marieke van der Wal (eds.)"
#let translator = "坟头草"
#let running-head = "国际研究的世界史"

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: book-title,
    author: ("Isabelle Duyvesteyn", "Anne Marieke van der Wal", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (x: 2.2cm, top: 2.25cm, bottom: 2.1cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.8pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[#running-head]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 部分
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.15cm, below: 0.85em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #text(size: 19pt, fill: c-dark, it.body)
      #v(0.36em)
      #line(length: 100%, stroke: 1.25pt + c-green)
      #v(0.06em)
      #line(length: 24%, stroke: 2.0pt + c-orange)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 13.8pt, fill: c-dark, it.body)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 11.4pt, fill: c-green, it.body)
  ]

  // 目录
  show outline.entry.where(level: 1): it => {
    v(0.42em, weak: true)
    text(size: 10.6pt, weight: "bold", fill: c-dark, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.4em, text(size: 9.7pt, it))
  }

  show link: set text(fill: c-dark)
  show strong: set text(fill: c-dark)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.2pt, fill: luma(55))
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em, spacing: 0.3em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.8pt)
  body
}

// ---------------- 标题辅助 ----------------
#let chap(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第#(num)章　#title],
)
#let part(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第#(num)部分　#title],
)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(num, title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, [#num　#title])
#let subsec-t(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)

#let byline(author) = align(center, block(above: 0.15em, below: 0.8em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
  #text(size: 10.6pt, fill: luma(70), font: ("Noto Sans SC", "Times New Roman"))[#author]
])

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = block(width: 88%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.1pt, fill: luma(55))
  #text(weight: "bold", fill: c-dark, font: ("Noto Sans SC", "Times New Roman"))[图 #num]　#cap
]
#let figimg(num, cap, src, width: 72%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.42em)
  #align(center, figcap(num, cap))
]
#let figcetz(num, cap, body, width: 86%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, if num == "2.5" { image("figures/fig2.5.jpg", width: 100%) } else { body }))
  #v(0.42em)
  #align(center, figcap(num, cap))
]

// ---------------- 概念界定框 ----------------
#let concept(num, term, defi, body: none) = block(width: 100%, breakable: true,
  above: 0.8em, below: 0.85em, fill: c-light,
  stroke: (left: 3pt + c-green),
  inset: (left: 0.95em, right: 0.85em, y: 0.68em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.42em)
  #block(below: 0.28em)[
    #text(size: 8.9pt, weight: "bold", fill: c-green, font: ("Noto Sans SC", "Times New Roman"))[#num]
  ]
  #text(size: 11.0pt, weight: "bold", fill: c-dark)[#term]
  #parbreak()
  #text(size: 9.7pt, fill: luma(45))[#defi]
  #if body != none {
    parbreak()
    body
  }
]

// ---------------- 列表 ----------------
#let glist(..items, marker: "•") = block(width: 100%, above: 0.45em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (1.05em, 1fr), column-gutter: 0.38em, row-gutter: 0.42em,
    align: (left + top, left + top),
    ..items.pos().map(it => (text(fill: c-green, weight: "bold")[#marker], it)).flatten()
  )
]
#let gnum(..items) = block(width: 100%, above: 0.4em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.45em)
  #grid(
    columns: (1.5em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em,
    align: (right + top, left + top),
    ..items.pos().enumerate().map(((i, it)) => (
      text(fill: c-dark, weight: "bold", font: ("Times New Roman", "Noto Sans SC"))[#(i + 1).], it)).flatten()
  )
]

// ---------------- 思考问题 / 延伸阅读 ----------------
#let gquestions(..items) = [
  #sec([思考问题])
  #gnum(..items)
]
#let further(..items) = [
  #sec([延伸阅读])
  #glist(..items)
]

// ---------------- 引文块 ----------------
#let quote-block(body, source: none) = block(
  width: 100%, inset: (left: 1.2em, right: 0.8em), above: 0.75em, below: 0.75em,
  stroke: (left: 1.2pt + c-mid),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.5em)
  #set text(size: 9.5pt, fill: luma(45))
  #body
  #if source != none {
    linebreak()
    align(right, text(size: 9pt, fill: luma(80))[—— #source])
  }
]

// ---------------- 章首装饰 ----------------
#let chapter-kicker(en) = block(above: 0.2em, below: 0.15em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #text(size: 8.2pt, fill: c-green, tracking: 0.04em, font: ("Noto Sans SC", "Times New Roman"))[#en]
]

// ---------------- 表格 ----------------
#let th(body, size: 8.8pt) = table.cell(fill: c-light, text(weight: "bold", size: size, fill: c-dark, font: ("Noto Sans SC", "Times New Roman"), body))
#let tc(body, size: 8.8pt) = text(size: size, body)

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#000000"), stroke: none))
  #place(top + left, dx: 0cm, dy: 0cm, box(width: 21cm, height: 13.2cm)[
    #align(center + top)[
      #v(1.55cm)
      #text(size: 9.4pt, fill: rgb("#9fbf8f"), tracking: 0.16em, font: ("Noto Sans SC", "Times New Roman"))[WORLD HISTORY FOR INTERNATIONAL STUDIES]
      #v(0.85cm)
      #text(size: 40pt, weight: "bold", fill: rgb("#7fb65a"), font: ("Noto Serif SC", "Times New Roman"))[国际研究的]
      #v(0.1em)
      #text(size: 40pt, weight: "bold", fill: rgb("#7fb65a"), font: ("Noto Serif SC", "Times New Roman"))[世界史]
      #v(0.55cm)
      #text(size: 13.5pt, style: "italic", fill: rgb("#8fbd6e"), font: "Times New Roman")[World History for International Studies]
      #v(1.05cm)
      #text(size: 11.4pt, fill: rgb("#e7e9e4"), font: ("Noto Sans SC", "Times New Roman"))[伊莎贝尔·杜伊费斯泰因　安妮·玛丽克·范德瓦尔　编]
      #v(0.32em)
      #text(size: 9.6pt, fill: rgb("#b9c1b5"), font: "Times New Roman")[Isabelle Duyvesteyn and Anne Marieke van der Wal (eds.)]
    ]
  ])
  #place(bottom + center, dy: 0cm, box(width: 21cm)[
    #align(center)[
      #image("figures/fig11.2.jpg", width: 17.2cm)
    ]
  ])
  #place(top + left, dx: 1.4cm, dy: 13.55cm, box(width: 18.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10pt, fill: rgb("#7a8a72"), font: ("Noto Sans SC", "Times New Roman"))[莱顿大学出版社 · 莱顿大学人文学院]
    #h(1.2em)
    #text(size: 10pt, fill: rgb("#c98a3a"), font: ("Noto Sans SC", "Times New Roman"))[坟头草　译]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.1cm)
  #align(center)[
    #text(size: 8.2pt, tracking: 0.12em, fill: luma(115), font: "Times New Roman")[WORLD HISTORY FOR INTERNATIONAL STUDIES]
    #v(0.9em)
    #text(size: 26pt, weight: "bold", fill: c-dark, font: ("Noto Serif SC", "Times New Roman"))[国际研究的世界史]
    #v(0.7em)
    #text(size: 12pt, font: "Times New Roman", style: "italic", fill: luma(65))[#book-title-en]
    #v(1.6em)
    #text(size: 11.6pt)[伊莎贝尔·杜伊费斯泰因（Isabelle Duyvesteyn）　安妮·玛丽克·范德瓦尔（Anne Marieke van der Wal）　编]
    #v(0.5em)
    #text(size: 11.2pt)[坟头草　译]
  ]
  #v(1.1cm)
  #align(center)[
    #block(width: 80%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 9.4pt, fill: luma(55))[
        本书由莱顿大学国际研究学士项目的“全球史”课程团队撰写，为初涉世界史的学生提供一部融会贯通、兼顾教学法的手册。全书以交流、贸易、政治秩序、奴隶制、宗教、战争、认同、现代性、人权与生态等主题为经，以世界各区域的个案与史料为纬，引导读者在长时段与地方情境之间往返，理解人类经验如何在全球互动中展开。
      ]
    ]
  ]
  #v(0.95cm)
  #align(center)[
    #block(width: 80%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.7pt, fill: luma(75))[
        原作信息：Duyvesteyn, Isabelle, and Anne Marieke van der Wal (eds). (2022). *World History for International Studies*. Leiden: Leiden University Press. DOI: 10.24415/9789087284008。\
        原作许可：Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0）。中文译本依同一许可非商业性发布；各章版权归各章作者所有。\
        书中全部照片、地图与插图按原书图号保留并配中文图注；部分示意图按原意以 CeTZ 重绘为中文版。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #v(0.9cm)
  #text(size: 13pt, weight: "bold", fill: c-dark)[版权、许可与出版信息]
  #v(0.5em)
  #text(size: 9.3pt)[
    © Isabelle Duyvesteyn and Anne Marieke van der Wal / Leiden University Press, 2022。本书为开放获取出版物，依 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0）许可发布。中文译本 © 坟头草，依同一许可非商业性发布。
  ]
  #v(0.5em)
  #text(size: 9.3pt)[
    出版信息：Leiden University Press, Leiden, 2022。ISBN 978 90 8728 400 8；e-ISBN 978 94 0060 445 2；DOI 10.24415/9789087284008；NUR 680。原书封面设计：Andre Klijsen；封面图像：Bill Anders 摄《地出》（Earth Rising，1968 年 12 月 24 日，NASA，CC0）。原书版式：Coco Bookmedia, Amersfoort。
  ]
  #v(0.5em)
  #text(size: 9.3pt)[
    原书出版得到莱顿大学人文学院教学创新基金资助。原书按 CC BY-NC-ND 4.0 许可发布，读者可自由下载、分享和传播本书（非商业用途、不得演绎、须署名作者与出版者）。许可全文见 https://creativecommons.org/licenses/by-nc-nd/4.0/ 。原书电子版可自莱顿大学学术出版库（https://hdl.handle.net/1887/3454936）获取。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    译名说明：本译本中的地名、人名、机构名与专业术语尽可能采用通行中文译名，并在首次出现或必要处保留原文（拉丁字母），以便读者对照查阅；参考文献按学术惯例保留原文，各章“延伸阅读”中的书目保留原题名而书评与说明译为中文。原书以“Image”编号的图版，中译本统一记作“图”；原书“Concept Definition”框统一译作“概念界定”。教材所配在线平台“Things That Talk”上的史料与二维码在原书中随文出现，中译本保留史料出处与说明。
  ]
]

#let toc-page() = {
  block(above: 0.3cm, below: 0.85em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-dark, font: ("Noto Serif SC", "Times New Roman"))[目　录]
    #v(0.35em)
    #line(length: 100%, stroke: 1.5pt + c-green)
  ]
  outline(title: none, depth: 2, indent: 1.4em)
}
