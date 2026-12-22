// ============================================================
//  《流行病学》中文译本
//  Epidemiology — Charlotte Baker
//  Virginia Tech Publishing, 2023（CC BY-NC-SA 4.0）
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 配色
#let c-main = rgb("#17546e")
#let c-main-d = rgb("#103c4f")
#let c-accent = rgb("#2f8f7f")
#let c-accent-l = rgb("#eaf5f2")
#let c-amber = rgb("#b46a1c")
#let c-amber-l = rgb("#fbf4e8")
#let c-soft = rgb("#edf4f7")
#let c-soft2 = rgb("#f7fafb")
#let c-line = rgb("#b9cfd7")
#let c-ink = luma(22)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.1cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(130), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[流行病学　·　夏洛特·贝克 著　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 指导页扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 2.4cm, below: 1.5em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.55em)
      #text(size: 23pt, fill: c-main-d, it.body)
      #v(0.42em)
      #line(length: 26%, stroke: 1.1pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 14.6pt, fill: c-main-d, it.body)
    #v(0.22em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.42em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 12.2pt, fill: c-main, it.body)
  ]
  // 四级标题：更小节
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.32em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 11pt, fill: c-accent, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 9pt)
  body
}

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（紧边界裁剪）
#let figimg(num, cap, src, width: 80%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.32em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图（或任意绘图块）
#let figcetz(num, cap, body, width: 88%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.34em)
  #figcap(num, cap)
]

// 以表格/文字排版重绘的图
#let figt(num, cap, body, above: 0.85em, breakable: false) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.3em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let tstroke = (x, y) => (
  top: if y == 0 { 0.95pt + c-main } else { 0.35pt + luma(205) },
  bottom: if y == 0 { 0.65pt + c-main } else { 0.35pt + luma(205) },
  left: none, right: none,
)
#let tstroke-full = (x, y) => (
  top: if y == 0 { 0.95pt + c-main } else { 0.35pt + luma(208) },
  bottom: if y == 0 { 0.65pt + c-main } else { 0.35pt + luma(208) },
  left: if x == 0 { 0.5pt + luma(190) } else { 0.3pt + luma(220) },
  right: if x == 0 { 0.5pt + luma(190) } else { 0.3pt + luma(220) },
)
#let th(body, size: 8.5pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let thl(body, size: 8.5pt) = table.cell(fill: c-soft, align: left + horizon, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.5pt) = text(size: size, body)
#let tbz(body, size: 8.3pt) = text(size: size, weight: "bold", fill: c-main-d, body)

#let tnote(body) = block(width: 96%, above: 0.25em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// ---------------- 公式块 ----------------
#let formula(body) = block(width: 100%, above: 0.5em, below: 0.5em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------------- 示例 / 提示 / 要点框 ----------------
#let exbox(title, body, fill: c-amber-l, stroke-c: c-amber) = block(
  width: 100%, breakable: true, above: 0.9em, below: 0.9em,
  stroke: (left: 2.6pt + stroke-c), fill: fill,
  inset: (left: 12pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #set text(size: 9.8pt)
  #text(weight: "bold", size: 10.2pt, fill: c-amber)[#title]
  #v(0.35em)
  #body
]

#let keybox(title, body) = block(
  width: 100%, breakable: false, above: 0.8em, below: 0.8em,
  fill: c-accent-l, stroke: (left: 2.4pt + c-accent),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.6pt)
  #if title != none [ #text(weight: "bold", fill: c-main-d)[#title] #v(0.28em) ]
  #body
]

#let notebox(body) = block(
  width: 100%, breakable: false, above: 0.75em, below: 0.75em,
  stroke: 0.7pt + c-line, fill: c-soft2,
  inset: (x: 10pt, y: 7pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.7pt)
  #body
]

// ---------------- 列表（grid 两列，避免悬挂错位） ----------------
#let glist(..items, marker: "•") = block(width: 100%, grid(
  columns: (1.2em, 1fr), column-gutter: 0.35em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glist2(..items, marker: "◦") = block(width: 100%, grid(
  columns: (1.0em, 1fr), column-gutter: 0.3em, row-gutter: 0.26em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent, size: 9.6pt)[#marker], it)).flatten()
))
#let glistx(items, start: 1) = block(width: 100%, grid(
  columns: (1.55em, 1fr), column-gutter: 0.35em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + start).],
    it)).flatten()
))
#let glistm(pairs) = block(width: 100%, grid(
  columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..pairs.map(((m, it)) => (text(fill: c-main-d)[#m], it)).flatten()
))

// ---------------- 参考文献 / 注释 ----------------
#let rlist(items, size: 9.0pt) = block(width: 100%, grid(
  columns: (2.0em, 1fr), column-gutter: 0.4em,
  align: (right + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(size: size - 0.2pt)[#(i + 1).],
    text(size: size, it)
  )).flatten()
))
#let reflist(items) = block(above: 0.4em, below: 0.6em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #rlist(items)
]

// 小号说明文字（图注说明）
#let smalltext(body) = block(width: 100%)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.78em, spacing: 0.62em)
  #set text(size: 9.5pt)
  #body
]

// 图注说明条目（每图一段，首行不缩进）
#let figdesc(num, body) = block(width: 100%, above: 0.42em, below: 0.42em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #set text(size: 9.3pt)
  #text(weight: "bold", fill: c-main-d)[图 #num：]#body
]

// 图片来源条目
#let figref(num, body) = block(width: 100%, above: 0.28em, below: 0.28em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.8pt)
  #text(weight: "bold", fill: c-main-d)[图 #num：]#body
]

// ---------------- 封面 / 扉页 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f3f7f8"), stroke: none))
  // 顶部深色色块
  #place(top + left, rect(width: 100%, height: 12.2cm, fill: c-main-d, stroke: none))
  #place(top + left, dx: 0cm, dy: 0cm, rect(width: 100%, height: 0.42cm, fill: c-accent, stroke: none))
  // 装饰性 2×2 四格
  #place(top + left, dx: 15.2cm, dy: 2.3cm, box(width: 3.2cm, height: 3.2cm)[
    #grid(columns: (1.5cm, 1.5cm), rows: (1.5cm, 1.5cm), gutter: 0.12cm,
      rect(fill: rgb("#2f8f7f"), stroke: none),
      rect(fill: rgb("#8fc9bd"), stroke: none),
      rect(fill: rgb("#8fc9bd"), stroke: none),
      rect(fill: rgb("#f2b872"), stroke: none))
  ])
  #place(top + left, dx: 1.85cm, dy: 1.6cm, box(width: 12cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #text(size: 8.6pt, fill: rgb("#cfe3e9"), font: "Times New Roman")[
      VIRGINIA TECH PUBLISHING　·　OPEN TEXTBOOK
    ]
  ])
  #place(top + left, dx: 1.85cm, dy: 4.0cm, box(width: 14.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 40pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[流行病学]
    #v(0.55em)
    #text(size: 16pt, fill: rgb("#d6e9ee"), font: "Times New Roman")[Epidemiology]
    #v(0.9em)
    #line(length: 24%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.85cm, dy: 13.6cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 15pt, weight: "bold", fill: c-main-d)[夏洛特·贝克　著]
    #v(0.35em)
    #text(size: 10pt, fill: luma(85), font: "Times New Roman")[Charlotte Baker, DrPH, MPH, CPH]
    #v(1.15em)
    #text(size: 12.5pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.85cm, dy: -1.75cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.6pt, fill: luma(95))[
      弗吉尼亚理工大学出版社（Virginia Tech Publishing）2023 年版中文全译本\
      原作以 CC BY-NC-SA 4.0 许可发布；本译本依同一许可发布，署名原作者与译者
    ]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.4cm)
  #align(center)[
    #text(size: 25pt, weight: "bold", fill: c-main-d)[流行病学]
    #v(0.65em)
    #text(size: 12.5pt, font: "Times New Roman", style: "italic", fill: luma(60))[Epidemiology]
    #v(1.6em)
    #text(size: 12pt)[夏洛特·贝克（Charlotte Baker）　著]
    #v(0.45em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.2cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 9.4pt, fill: luma(60))[
        《流行病学》是一部开放许可教材，面向没有公共卫生背景的临床医学生，尤其是攻读医学学位的学生。全书以运动医学与损伤预防的示例和应用为线索，介绍流行病学的基本术语与概念，帮助医学生准备美国执业医师资格考试（USMLE）第一步，并完成从学生到临床医生的过渡。内容包括流行病学的一般概念与术语、研究设计及其与临床问题的关系、流行病学在临床诊断与疾病筛查中的应用；结尾部分讨论流行病学研究中的误差来源，包括偏倚、混杂与效应修饰。本书以通俗易懂、包容性强的图表与实例，以及以视觉方式总结各章的学习指南而著称。
      ]
    ]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(72))[
        原作信息：Baker, Charlotte (2023). *Epidemiology*. Blacksburg: Charlotte Baker. \
        DOI: https://doi.org/10.21061/epidemiology　·　ISBN: 978-1-957213-63-7（PDF）\
        出版：Charlotte Baker 与弗吉尼亚理工大学图书馆开放教育计划（Open Education Initiative）合作出版。\
        原作许可：Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International（CC BY-NC-SA 4.0）。\
        封面设计：Kindred Grey；封面图片：Clay Banks（Unsplash）。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #v(1.5cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权与许可]
  #v(0.5em)
  #text(size: 9.3pt)[
    © Charlotte Baker, 2023. *Epidemiology* 依 Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License（CC BY-NC-SA 4.0）许可发布，另有注明者除外。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.6em)
  #text(size: 9.3pt)[
    您可以自由地：*共享*——以任何媒介或格式复制并分发本材料；*改编*——重新混合、转换并基于本材料进行创作，只要用于非商业目的。但须遵守以下条款：*署名*——适当署名、提供许可链接并说明是否作出修改；*相同方式共享*——如对本材料进行重新混合、转换或创作，须以与原作相同的许可分发贡献；*非商业性使用*——不得将本材料用于主要意图为商业利益或金钱报酬的用途；*不得增加额外限制*——不得通过法律条款或技术措施限制他人行使许可允许的权利。
  ]
  #v(0.5em)
  #text(size: 8.8pt, fill: luma(70))[
    许可全文：https://creativecommons.org/licenses/by-nc-sa/4.0/
  ]
  #v(0.9em)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[出版与引用]
  #v(0.45em)
  #text(size: 9.2pt)[
    建议引用：Baker, Charlotte (2023). *Epidemiology*. Blacksburg: Charlotte Baker. https://doi.org/10.21061/epidemiology。中文译本建议引用：贝克，夏洛特：《流行病学》，坟头草译，2026。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    原作出版者：Charlotte Baker 与弗吉尼亚理工大学图书馆开放教育计划合作出版，地址：Open Education Initiative, University Libraries at Virginia Tech, 560 Drillfield Drive, Blacksburg, VA 24061，邮箱：openeducation\@vt.edu。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    国际标准书号：ISBN 978-1-957213-63-7（PDF）；978-1-957213-62-0（纸质版）；978-1-957213-64-4（ePub）；978-1-957213-65-1（Pressbooks）。URI：http://hdl.handle.net/10919/116257。DOI：https://doi.org/10.21061/epidemiology。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    插图说明：本书插图由 Kindred Grey 绘制或改编，依相应 Creative Commons 许可或合理使用条款使用。各图的具体来源与许可见各章末“图片来源”。本书原版 PDF 与 ePub 均带结构化标签与替代文本，以便机器读取；无障碍改进建议可联系 openeducation\@vt.edu。
  ]
]

#let toc-page() = {
  set page(numbering: "i", header: none)
  counter(page).update(1)
  show outline.entry.where(level: 1): set text(size: 11.2pt, weight: "bold", fill: c-main-d)
  show outline.entry.where(level: 2): set text(size: 10.1pt)
  block(above: 0.6cm, below: 1.1em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.35em)
    #line(length: 100%, stroke: 1.6pt + c-main)
  ]
  outline(title: none, depth: 2)
}
