// ============================================================
//  《兽医预防医学》中文译本 —— 版式模板
//  原著：Veterinary Preventive Medicine（Margaret Root Kustritz）
//  University of Minnesota Libraries Publishing, 2022（CC BY-NC 4.0）
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------- 配色（兽医绿 / 暖金） ----------
#let c-main = rgb("#1d5c4a")
#let c-main-d = rgb("#123d31")
#let c-accent = rgb("#2f8f6b")
#let c-gold = rgb("#b07a22")
#let c-gold-l = rgb("#fbf4e6")
#let c-soft = rgb("#eaf3ef")
#let c-soft2 = rgb("#f7faf9")
#let c-line = rgb("#b8cfc6")
#let c-ink = luma(22)

// ---------- 统一版式包装器：main.typ 以 #show: book 启用 ----------
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.25cm, bottom: 2.05cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[兽医预防医学　·　玛格丽特·鲁特·库斯特里茨 著　·　坟头草 译]
      }
    },
    footer: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 8.4pt, fill: luma(90), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[#p]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.85em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)

  // 一级标题：章 / 附录扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 0.4cm, below: 1.5em)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.55em)
      #text(size: 22pt, fill: c-main-d, it.body)
      #v(0.45em)
      #line(length: 24%, stroke: 1.2pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 14.2pt, fill: c-main-d, it.body)
    #v(0.2em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.42em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.8pt, fill: c-main, it.body)
  ]
  // 四级标题：更小节
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.32em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 10.8pt, fill: c-accent, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  body
}

// ---------- 章标题 ----------
#let chap(num, title, en: none) = {
  heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
  if en != none {
    block(above: -0.9em, below: 1.3em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #text(size: 10.5pt, fill: luma(105), style: "italic", font: ("Times New Roman", "Noto Serif SC"))[#en]
    ]
  }
}

#let appchap(title, en: none) = {
  heading(level: 1, outlined: true, bookmarked: true)[#title]
  if en != none {
    block(above: -0.9em, below: 1.3em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #text(size: 10.5pt, fill: luma(105), style: "italic", font: ("Times New Roman", "Noto Serif SC"))[#en]
    ]
  }
}

// ---------- 图注 / 图块 ----------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.0pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

#let fitimg(src, width: 78%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

// 位图插图（紧边界裁剪/原始图）
#let figimg(num, cap, src, width: 78%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.85em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, fitimg(src, width: width))
  #v(0.32em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图
#let figcetz(num, cap, body, width: 88%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.85em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.34em)
  #figcap(num, cap)
]

// 以表格/文字排版重绘的图
#let figt(num, cap, body, above: 0.85em, breakable: false) = block(width: 100%, breakable: breakable, above: above, below: 0.85em)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.3em)
  #figcap(num, cap)
]

// ---------- 表格样式与辅助 ----------
#let tblheader(body, size: 8.4pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tblheader-l(body, size: 8.4pt) = table.cell(fill: c-soft, align: left + horizon, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.5pt) = text(size: size, body)
#let tcb(body, size: 8.5pt) = text(size: size, weight: "bold", fill: c-main-d, body)
#let tbl-title(body) = block(width: 100%, above: 0.6em, below: 0.38em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
  #text(size: 9.6pt, weight: "bold", fill: c-main-d, body)
]
#let tnote(body) = block(width: 96%, above: 0.28em, below: 0.85em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.1pt, fill: luma(72), body)
]
#let tblcompact = (
  stroke: (x, y) => (
    top: if y == 0 { 0.9pt + c-main } else { 0.35pt + luma(205) },
    bottom: if y == 0 { 0.6pt + c-main } else { 0.35pt + luma(210) },
    left: none, right: none,
  ),
  inset: (x: 5pt, y: 4.2pt),
)

// ---------- 列表（两列 grid，悬挂整齐） ----------
#let glist(..items, marker: "•") = block(width: 100%, grid(
  columns: (1.2em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glist2(..items, marker: "◦") = block(width: 100%, grid(
  columns: (1.0em, 1fr), column-gutter: 0.3em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent, size: 9.6pt)[#marker], it)).flatten()
))
#let glistx(items, start: 1) = block(width: 100%, grid(
  columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + start).],
    it)).flatten()
))

// ---------- 学习目标 / 随堂自测 / 拓展资源 ----------
#let objectives(items) = block(
  width: 100%, breakable: false, above: 0.5em, below: 1.0em,
  fill: c-soft, stroke: (left: 2.6pt + c-main),
  inset: (left: 12pt, right: 11pt, top: 9pt, bottom: 9pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.8pt)
  #text(weight: "bold", size: 10.6pt, fill: c-main-d)[学习目标]
  #v(0.4em)
  #items
]

#let checkpoint(q) = block(
  width: 100%, breakable: false, above: 0.9em, below: 0.9em,
  fill: c-gold-l, stroke: (left: 2.6pt + c-gold),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.7pt)
  #grid(columns: (1.7em, 1fr), column-gutter: 0.55em, align: (left + top, left + top),
    image("figures/icons/Checkpoint-Icon-300x300.png", width: 1.6em),
    [#text(weight: "bold", fill: rgb("#8a5a12"), font: ("Noto Sans SC", "Times New Roman"))[随堂自测]　#q]
  )
]

#let resbox(body) = block(
  width: 100%, breakable: true, above: 0.9em, below: 0.9em,
  fill: c-soft2, stroke: 0.7pt + c-line,
  inset: (x: 11pt, y: 8pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.4pt)
  #grid(columns: (1.7em, 1fr), column-gutter: 0.55em, align: (left + top, left + top),
    image("figures/icons/Resources-Icon-300x300.png", width: 1.6em),
    [#text(weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[拓展资源]　#v(0.25em) #body]
  )
]

// 无编号小标题（不进目录）
#let subhead(body) = block(above: 1.1em, below: 0.45em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  #text(size: 11.4pt, weight: "bold", fill: c-main, font: ("Noto Sans SC", "Times New Roman"), body)
]

// ---------- 封面 / 扉页 / 版权页 / 目录 ----------
#let cover-page() = page(margin: 0cm, numbering: none, header: none, footer: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f4f8f6"), stroke: none))
  // 顶部深绿区块
  #place(top + left, rect(width: 100%, height: 12.6cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.42cm, fill: c-accent, stroke: none))
  #place(top + left, dx: 1.85cm, dy: 1.55cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.4pt, fill: rgb("#cfe5db"), font: ("Times New Roman", "Noto Sans SC"), tracking: 0.08em)[
      UNIVERSITY OF MINNESOTA LIBRARIES PUBLISHING　·　OPEN TEXTBOOK
    ]
  ])
  #place(top + left, dx: 1.85cm, dy: 3.6cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 40pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[兽医预防医学]
    #v(0.55em)
    #text(size: 17pt, fill: rgb("#d6ebe2"), font: "Times New Roman")[Veterinary Preventive Medicine]
    #v(0.95em)
    #line(length: 24%, stroke: 1.2pt + rgb("#7fc4a6"))
  ])
  // 六枚动物图标装饰
  #place(top + left, dx: 1.85cm, dy: 10.1cm, box(width: 16cm)[
    #grid(columns: (1.55cm,) * 6, column-gutter: 0.35cm,
      ..(("Dog", "Cat", "Horse", "Cow", "Chicken", "Rabbit"),).flatten().map(n => box(
        width: 1.55cm, height: 1.55cm, radius: 50%, fill: rgb("#f4f8f6"), clip: true,
        image("/figures/icons/" + n + "-Icon-300x300.png", width: 100%, height: 100%, fit: "cover")
      )))
    )
  ])
  #place(top + left, dx: 1.85cm, dy: 14.3cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 15.5pt, weight: "bold", fill: c-main-d)[玛格丽特·鲁特·库斯特里茨　著]
    #v(0.35em)
    #text(size: 10.2pt, fill: luma(85), font: "Times New Roman")[Margaret Root Kustritz, DVM, PhD]
    #v(1.05em)
    #text(size: 12.5pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.85cm, dy: -1.75cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.5pt, fill: luma(95))[
      明尼苏达大学出版社（University of Minnesota Libraries Publishing）2022 年版中文全译本\
      原作以 CC BY-NC 4.0 许可发布；本译本依同一许可发布，署名原作者与译者
    ]
  ])
]

#let title-page() = page(numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.3cm)
  #align(center)[
    #text(size: 26pt, weight: "bold", fill: c-main-d)[兽医预防医学]
    #v(0.6em)
    #text(size: 12.5pt, font: "Times New Roman", style: "italic", fill: luma(60))[Veterinary Preventive Medicine]
    #v(1.5em)
    #text(size: 12pt)[玛格丽特·鲁特·库斯特里茨（Margaret Root Kustritz）　著]
    #v(0.45em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.15cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #text(size: 9.4pt, fill: luma(58))[
        预防医学的目标是保护、促进并维持健康与福祉，预防疾病、失能与死亡。兽医预防医学是兽医临床实践的重要组成部分。本书源自明尼苏达大学兽医学院的课程讲义，系统讲解兽医预防医学的核心内容：动物术语与生产术语、疫苗与免疫接种（介绍、个体动物、生产动物）、寄生虫防控、繁殖控制、幼龄动物护理、牙科学、行为学、营养学基础与草食动物、杂食及肉食动物营养、生物安全、庭院家禽/笼养鸟/鱼类/爬行动物/两栖动物、哺乳动物 I 与哺乳动物 II（有袋类）、药物管理，以及非传统宠物物种概览与常见疾病附录。全书兼顾犬猫等伴侣动物与牛、羊、猪、马、家禽等生产动物，突出临床实用性与动物福利。
      ]
    ]
  ]
  #v(0.95cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(72))[
        原作信息：Kustritz, Margaret Root (2022). *Veterinary Preventive Medicine*. Minneapolis: University of Minnesota Libraries Publishing. \
        ISBN：978-1-946135-82-7　·　许可：Creative Commons Attribution-NonCommercial 4.0 International（CC BY-NC 4.0）\
        出版：明尼苏达大学图书馆出版部（University of Minnesota Libraries Publishing）。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #v(1.2cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权与许可]
  #v(0.5em)
  #text(size: 9.3pt)[
    © Margaret Root Kustritz, 2022. *Veterinary Preventive Medicine* 依 Creative Commons Attribution-NonCommercial 4.0 International License（CC BY-NC 4.0）许可发布，另有注明者除外。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.6em)
  #text(size: 9.3pt)[
    您可以自由地：*共享*——以任何媒介或格式复制并分发本材料；*改编*——重新混合、转换并基于本材料进行创作，只要用于非商业目的。但须遵守以下条款：*署名*——适当署名、提供许可链接并说明是否作出修改；*非商业性使用*——不得将本材料用于主要意图为商业利益或金钱报酬的用途；*不得增加额外限制*——不得通过法律条款或技术措施限制他人行使许可允许的权利。
  ]
  #v(0.45em)
  #text(size: 8.8pt, fill: luma(70))[
    许可全文：https://creativecommons.org/licenses/by-nc/4.0/
  ]
  #v(0.85em)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[出版与引用]
  #v(0.45em)
  #text(size: 9.2pt)[
    原作出版者：University of Minnesota Libraries Publishing，地址：Minneapolis, MN。原作以 Pressbooks 制作，可在 https://open.lib.umn.edu/vetprevmed/ 免费获取。中文译本建议引用：库斯特里茨，玛格丽特·鲁特：《兽医预防医学》，坟头草译，2026。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    国际标准书号：ISBN 978-1-946135-82-7（原作）。本书为中文全译本，版式重排并重新绘制插图。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    插图说明：本书部分照片与图表来源于原作者所引用的公开来源，其版权归原权利人所有；中文版对引文、图内标注进行了翻译，对示意图进行了重绘。各图来源标注于相应图注中。
  ]
]

#let toc-page() = {
  set page(numbering: "i", header: none, footer: none)
  counter(page).update(1)
  show outline.entry.where(level: 1): set text(size: 11pt, weight: "bold", fill: c-main-d)
  show outline.entry.where(level: 2): set text(size: 9.8pt)
  block(above: 0.5cm, below: 1.0em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.35em)
    #line(length: 100%, stroke: 1.6pt + c-main)
  ]
  outline(title: none, depth: 2)
}
