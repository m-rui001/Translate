// ============================================================
// 《大脑与人体建模 2020：计算人体模型》中文译本
// Brain and Human Body Modeling 2020: Computational Human
// Models Presented at EMBC 2019 and the BRAIN Initiative 2019 Meeting
// S. N. Makarov, G. M. Noetscher, A. Nummenmaa (eds.) · Springer 2021
// 中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#1c4f6e")
#let c-main-d = rgb("#12364f")
#let c-accent = rgb("#2b8a7e")
#let c-accent-l = rgb("#eaf4f2")
#let c-amber = rgb("#b06a1f")
#let c-amber-l = rgb("#fbf4e8")
#let c-soft = rgb("#edf3f6")
#let c-soft2 = rgb("#f7fafb")
#let c-line = rgb("#b9ccd6")
#let c-ink = luma(24)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.05cm, top: 2.15cm, bottom: 1.9cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.4pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[大脑与人体建模 2020：计算人体模型　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.3pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.78em,
          first-line-indent: (amount: 2em, all: true))
  set heading(outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.8cm, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #line(length: 100%, stroke: 2pt + c-main)
      #v(0.5em)
      #text(size: 20.5pt, fill: c-main-d, it.body)
      #v(0.42em)
      #line(length: 28%, stroke: 1.1pt + c-accent)
    ]
  }
  // 二级标题：节 / 参考文献
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.48em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13.8pt, fill: c-main-d, it.body)
    #v(0.18em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.36em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 11.7pt, fill: c-main, it.body)
  ]
  // 四级标题：小小节
  show heading.where(level: 4): it => block(above: 0.75em, below: 0.3em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.64em)
    #text(size: 10.8pt, fill: c-main-d, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.8pt)
  show raw.where(block: true): it => block(
    width: 100%, fill: luma(246), stroke: 0.5pt + luma(220),
    inset: (x: 8pt, y: 6pt), radius: 2pt, breakable: true, above: 0.7em, below: 0.7em
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.56em)
    #set text(font: ("Consolas", "Noto Sans SC"), size: 8.0pt)
    #it
  ]
  body
}

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

#let fitimg(src, width: 82%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

// 位图插图
#let figimg(num, cap, src, width: 82%, above: 0.8em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, fitimg(src, width: width))
  #v(0.3em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图或任意绘图块
#let figcetz(num, cap, body, width: 88%, above: 0.8em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.32em)
  #figcap(num, cap)
]

// 以表格/文字排版重绘的图
#let figt(num, cap, body, above: 0.8em, breakable: false) = block(
  width: 100%, breakable: breakable, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.28em)
  #figcap(num, cap)
]

// 多面板子图（同一图注）
#let subfig(img, label, width: 100%) = align(center)[
  #box(width: width, image(img, width: 100%))
  #v(0.15em)
  #text(size: 8.6pt, fill: luma(55))[#label]
]

// ---------------- 表格样式 ----------------
#let tab(num, cap, body, note: none, size: 8.8pt, breakable: false, above: 0.85em) = block(
  width: 100%, breakable: breakable, above: above, below: 0.9em
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
    ]
  ]
  #v(0.35em)
  #align(center)[
    #set text(size: size)
    #body
  ]
  #if note != none [
    #v(0.25em)
    #block(width: 92%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
      #text(size: 8.0pt, fill: luma(70), note)
    ]
  ]
]

// 三线表辅助线
#let tline = table.hline(stroke: 0.7pt + c-main-d)
#let tmid = table.hline(stroke: 0.45pt + luma(130))
#let tbot = table.hline(stroke: 0.7pt + c-main-d)

// ---------------- 公式块 ----------------
#let eq(n, body, above: 0.55em, below: 0.55em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.4em,
    align: (center + horizon, right + horizon),
    body,
    text(size: 9.6pt)[(#n)]
  )
]

// 无编号行间公式
#let eqn(body, above: 0.45em, below: 0.45em) = block(
  width: 100%, breakable: false, above: above, below: below
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------------- 提示 / 说明框 ----------------
#let notebox(body) = block(
  width: 100%, breakable: true, above: 0.75em, below: 0.75em,
  stroke: 0.6pt + c-line, fill: c-soft2,
  inset: (x: 10pt, y: 7pt), radius: 2pt
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.6pt)
  #body
]

// ---------------- 列表 ----------------
#let glist(..items, marker: "•") = block(width: 100%, grid(
  columns: (1.15em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glistx(items, start: 1) = block(width: 100%, grid(
  columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + start).], it)).flatten()
))
#let glistm(pairs) = block(width: 100%, grid(
  columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em,
  align: (left + top, left + top),
  ..pairs.map(((m, it)) => (text(fill: c-main-d)[#m], it)).flatten()
))

// ---------------- 参考文献 ----------------
#let reflist(items, size: 8.9pt) = block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #grid(
    columns: (1.4em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    row-gutter: 0.3em,
    ..items.enumerate().map(((i, it)) => (
      text(size: size, fill: c-main-d)[\[#(i + 1)\]], text(size: size, it)
    )).flatten()
  )
]

// 小号注释段落
#let smalltext(body) = block(width: 100%)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.78em, spacing: 0.6em)
  #set text(size: 9.4pt)
  #body
]

// ---------------- 封面 / 扉页 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#eef4f7"), stroke: none))
  #place(top + left, rect(width: 100%, height: 13.4cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.38cm, fill: c-accent, stroke: none))
  // 大脑/电磁场示意装饰
  #place(top + left, dx: 10.4cm, dy: 1.15cm, canvas({
    import draw: *
    // 头部轮廓
    arc((2.9, 1.9), start: 100deg, stop: 460deg, radius: 1.55, stroke: (paint: rgb("#7fc1b4"), thickness: 1.1pt))
    // 电场线
    for i in range(5) {
      let y = 0.45 + i * 0.55
      line((0.2, y), (4.9, y - 0.25), stroke: (paint: rgb("#5fb3a6"), thickness: 0.6pt, dash: "dashed"))
    }
    // 电极点
    for p in ((1.15, 1.05), (1.4, 2.9), (3.7, 0.85), (4.3, 2.7)) {
      circle(p, radius: 0.09, fill: rgb("#f2c078"), stroke: none)
    }
  }))
  #place(top + left, dx: 1.9cm, dy: 1.5cm, box(width: 14cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 8.6pt, fill: rgb("#cfe3e9"), font: "Times New Roman")[
      COMPUTATIONAL HUMAN MODELS · EMBC 2019 & BRAIN INITIATIVE 2019
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 3.65cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.46em)
    #text(size: 35pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[大脑与人体建模 2020]
    #v(0.5em)
    #text(size: 17.5pt, fill: rgb("#d6e9ee"), font: ("Noto Serif SC", "Times New Roman"))[计算人体模型]
    #v(0.65em)
    #text(size: 10.2pt, fill: rgb("#a9cfd8"), font: "Times New Roman", style: "italic")[
      Brain and Human Body Modeling 2020
    ]
    #v(0.18em)
    #text(size: 9.2pt, fill: rgb("#a9cfd8"), font: "Times New Roman")[
      Computational Human Models Presented at EMBC 2019 and the BRAIN Initiative 2019 Meeting
    ]
    #v(0.8em)
    #line(length: 26%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.9cm, dy: 14.05cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 11.5pt, weight: "bold", fill: c-main-d)[Sergey N. Makarov　Gregory M. Noetscher　Aapo Nummenmaa　编]
    #v(0.9em)
    #text(size: 13pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.45cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.2pt, fill: luma(90))[
      原著由 Springer 于 2021 年出版（CC BY 4.0 开放获取）\
      原作：S. N. Makarov et al. (eds.), Brain and Human Body Modeling 2020, DOI: 10.1007/978-3-030-45623-8
    ]
  ])
]

#let imprint-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.1cm)
  #align(center)[
    #text(size: 24pt, weight: "bold", fill: c-main-d)[大脑与人体建模 2020]
    #v(0.45em)
    #text(size: 13.5pt)[计算人体模型]
    #v(0.4em)
    #text(size: 10.2pt, font: "Times New Roman", style: "italic", fill: luma(70))[
      Brain and Human Body Modeling 2020: Computational Human Models Presented at EMBC 2019 and the BRAIN Initiative 2019 Meeting
    ]
  ]
  #v(1.1em)
  #align(center)[
    #text(size: 11pt)[Sergey N. Makarov、Gregory M. Noetscher、Aapo Nummenmaa　编]
    #v(0.35em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(1.25cm)
  #block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
    #set text(size: 9.2pt, fill: luma(55))
      本书汇集 EMBC 2019 第四届计算人体模型特邀分会与 BRAIN Initiative 2019 会议的研究成果，共 23 章，分七个主题：肿瘤治疗电场、脑部无创神经刺激、脊髓与外周神经系统无创刺激、神经生理信号记录建模、神经回路与连接组、高频与射频建模，以及边界元—快速多极子等建模方法。内容涵盖有限元与边界元方法、真实人体模型、比吸收率与电场计算、神经通路与视网膜神经节细胞模型，以及植入式医疗器械的射频安全评估。
  ]
  #v(0.95cm)
  #block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
    #set text(size: 8.5pt, fill: luma(75))
      原著信息：S. N. Makarov, G. M. Noetscher, A. Nummenmaa (eds.), *Brain and Human Body Modeling 2020: Computational Human Models Presented at EMBC 2019 and the BRAIN Initiative 2019 Meeting*, Springer, Cham, 2021. ISBN 978-3-030-45622-1; eBook ISBN 978-3-030-45623-8. DOI: 10.1007/978-3-030-45623-8.\
      开放获取许可：Creative Commons Attribution 4.0 International (CC BY 4.0)。\
      中文翻译：坟头草。译文仅供学习与研究使用；原文所有权利归原作者与出版者所有。
  ]
]

// 前置部分标题（不进目录）
#let fmhead(title) = block(above: 1.2cm, below: 0.95em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(size: 18pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#title]
  ]
  #v(0.95em)
]

// 部分扉页（不进目录）
#let partpage(part: "第一部分", title: "", en: "", items: ()) = page(header: none, numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(5.2cm)
  #align(center)[
    #text(size: 12pt, fill: c-accent, weight: "bold", tracking: 0.12em)[#part]
    #v(0.65em)
    #text(size: 25pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#title]
    #v(0.5em)
    #text(size: 10.5pt, fill: luma(80), font: "Times New Roman", style: "italic")[#en]
    #v(1.2em)
    #line(length: 22%, stroke: 1pt + c-accent)
    #v(1.1em)
    #block(width: 72%)[
      #set par(first-line-indent: 0pt, leading: 0.9em)
      #set text(size: 10.2pt, fill: luma(45))
      #items.join(linebreak())
    ]
  ]
]

// 目录页
#let toc-page() = page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#text(size: 19pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[目　录]]
  #v(0.7em)
  #show outline.entry: set text(size: 9.6pt)
  #outline(title: none, depth: 2, indent: auto)
]

// 索引条目列表
#let indexlist(items, size: 9.2pt) = block(width: 100%, above: 0.35em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  #grid(
    columns: (1.1em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    row-gutter: 0.32em,
    ..items.map(it => (text(size: 8.4pt, fill: c-accent)[▪], text(size: size, it))).flatten()
  )
]
