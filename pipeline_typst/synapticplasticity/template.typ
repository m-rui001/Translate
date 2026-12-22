// ============================================================
//  《突触可塑性：神经生物学、神经解剖学与临床神经科学》中文译本
//  Synaptic Plasticity: Neurobiology, Neuroanatomy, and Clinical Neuroscience
//  Ioannis Mavroudis (ed.) · IntechOpen 2025 · CC BY 4.0
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#1c4f6e")
#let c-main-d = rgb("#12364f")
#let c-accent = rgb("#2b8a7e")
#let c-accent-l = rgb("#eaf4f2")
#let c-amber = rgb("#b06a1f")
#let c-amber-l = rgb("#fbf4e8")
#let c-rose = rgb("#a84a5b")
#let c-rose-l = rgb("#fbeff1")
#let c-soft = rgb("#edf3f6")
#let c-soft2 = rgb("#f7fafb")
#let c-line = rgb("#b9ccd6")
#let c-ink = luma(24)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.05cm, top: 2.15cm, bottom: 1.95cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.4pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[突触可塑性　·　神经生物学、神经解剖学与临床神经科学　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set heading(outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.75cm, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #line(length: 100%, stroke: 2pt + c-main)
      #v(0.55em)
      #text(size: 19.5pt, fill: c-main-d, it.body)
      #v(0.45em)
      #line(length: 28%, stroke: 1.1pt + c-accent)
    ]
  }
  // 二级标题：节 / 参考文献
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.48em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 14pt, fill: c-main-d, it.body)
    #v(0.2em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.36em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.8pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.3em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10.8pt, fill: c-ink, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em)
  body
}

// ---------------- 章副标题（不进目录） ----------------
#let chap-sub(body) = block(above: -0.55em, below: 1.35em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #align(center)[#text(size: 12.2pt, fill: luma(70), font: ("Noto Sans SC", "Times New Roman"))[#body]]
]

// ---------------- 摘要 / 关键词 ----------------
#let abstract-block(body) = block(
  width: 100%, breakable: true, above: 0.35em, below: 0.9em,
  fill: c-soft2, stroke: (left: 2.2pt + c-accent),
  inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.7pt)
  #text(weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[摘　要]
  #v(0.35em)
  #body
]

#let keywords-block(body) = block(
  width: 100%, above: 0.15em, below: 0.95em, inset: (left: 11pt, right: 10pt)
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #set text(size: 9.3pt, fill: luma(55))
  #text(weight: "bold", fill: c-main)[关键词：]#body
]

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set align(left)
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
    #text(size: 9.15pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（紧边界裁剪）
#let figimg(num, cap, src, width: 80%, above: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.32em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图
#let figcetz(num, cap, body, width: 92%, above: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.34em)
  #figcap(num, cap)
]

// 以表格/文字排版重绘的图（不进入表格编号）
#let figt(num, cap, body, above: 0.8em) = block(
  width: 100%, breakable: false, above: above, below: 0.85em
)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.28em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let tab(num, cap, body, note: none, size: 9.0pt, cols: none) = block(
  width: 100%, breakable: false, above: 0.85em, below: 0.9em
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #align(center)[
    #block(width: 88%)[
      #set align(left)
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.15pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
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

// ---------------- 列表 ----------------
#let glist(..items, marker: "•") = block(width: 100%, above: 0.55em, below: 0.65em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.42em)
  #grid(
    columns: (1.05em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em,
    align: (left + top, left + top),
    ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
  )
]

#let glistx(items, start: 1) = block(width: 100%, above: 0.5em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.42em)
  #grid(
    columns: (1.5em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em,
    align: (left + top, left + top),
    ..items.enumerate().map(((i, it)) => (
      text(fill: c-main-d, weight: "bold")[#(i + start).], it)).flatten()
  )
]

// ---------------- 参考文献 ----------------
// items 为字符串数组（原样输出，避免标记解析）
#let refs-section(items, size: 9.2pt) = {
  heading(level: 2)[参考文献]
  block(width: 100%, above: 0.35em, below: 0.6em)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    #grid(
      columns: (1.55em, 1fr), column-gutter: 0.3em,
      align: (left + top, left + top),
      row-gutter: 0.28em,
      ..items.enumerate().map(((i, it)) => (
        text(size: 8.3pt, fill: c-accent, weight: "bold")[\[#(i + 1)\],],
        text(size: size, font: ("Times New Roman", "Noto Serif SC"), it)
      )).flatten()
    )
  ]
}

// 小型信息块（基金、致谢、作者简介等）
#let smallhead(title, body) = block(
  width: 100%, breakable: false, above: 0.85em, below: 0.55em
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.45em)
  #text(size: 10.4pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#title]
  #v(0.22em)
  #body
]

// ---------------- 封面 / 扉页 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#eef4f7"), stroke: none))
  #place(top + left, rect(width: 100%, height: 14.2cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.36cm, fill: c-accent, stroke: none))
  // 装饰性神经网络
  #place(top + left, dx: 10.6cm, dy: 1.25cm, canvas({
    import draw: *
    let pts = ((0,0),(1.3,-0.65),(2.6,0.15),(3.9,-0.5),(5.2,0.25),(6.4,-0.3))
    for i in range(pts.len()-1) {
      line(pts.at(i), pts.at(i+1), stroke: (paint: rgb("#5fb3a6"), thickness: 0.8pt))
    }
    for p in pts {
      circle(p, radius: 0.075, fill: rgb("#f2c078"), stroke: none)
    }
  }))
  #place(top + left, dx: 1.9cm, dy: 1.55cm, box(width: 14cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #text(size: 8.6pt, fill: rgb("#cfe3e9"), font: "Times New Roman")[
      NEUROBIOLOGY · NEUROANATOMY · CLINICAL NEUROSCIENCE
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 3.5cm, box(width: 15.8cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.44em)
    #text(size: 46pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[突触可塑性]
    #v(0.55em)
    #text(size: 19pt, fill: rgb("#d6e9ee"), font: ("Noto Serif SC", "Times New Roman"))[神经生物学、神经解剖学与临床神经科学]
    #v(0.75em)
    #text(size: 10.8pt, fill: rgb("#a9cfd8"), font: "Times New Roman", style: "italic")[
      Synaptic Plasticity: Neurobiology, Neuroanatomy, and Clinical Neuroscience
    ]
    #v(0.95em)
    #line(length: 26%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.9cm, dy: 12.0cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 11.5pt, fill: rgb("#d6e9ee"))[Ioannis Mavroudis　主编]
  ])
  #place(top + left, dx: 1.9cm, dy: 14.8cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 13pt, fill: c-main-d, weight: "bold")[IntechOpen　2025]
    #v(0.55em)
    #text(size: 13pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.55cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.4pt, fill: luma(90))[
      原著由 IntechOpen 于 2025 年出版，以 CC BY 4.0 许可开放获取；本译本依相同许可发布，署名原作者、编者与译者
    ]
  ])
]

// 扉页题记 / 版权与内容简介
#let imprint-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(0.9cm)
  #align(center)[
    #text(size: 23pt, weight: "bold", fill: c-main-d, font: ("Noto Serif SC", "Times New Roman"))[突触可塑性]
    #v(0.5em)
    #text(size: 13.5pt)[神经生物学、神经解剖学与临床神经科学]
    #v(0.45em)
    #text(size: 10.2pt, font: "Times New Roman", style: "italic", fill: luma(70))[
      Synaptic Plasticity: Neurobiology, Neuroanatomy, and Clinical Neuroscience
    ]
  ]
  #v(1.0em)
  #align(center)[
    #text(size: 11pt)[Ioannis Mavroudis　主编]\
    #v(0.3em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(1.1cm)
  #block(width: 86%, inset: (x: 2pt))[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.6em)
    #set text(size: 9.6pt, fill: luma(40))
    #text(weight: "bold", fill: c-main-d)[内容简介]
    #v(0.3em)
    本书探讨大脑通过突触强度与连接性的改变而适应变化的非凡能力，汇集多位专家，考察学习、记忆、发育以及损伤后恢复背后的机制。全书横跨分子生物学、结构神经解剖学与临床实践，对突触变化如何塑造行为、如何影响神经与精神疾病给出整合性视角，主题涵盖长时程增强、突触重塑、神经递质系统、网络层面的可塑性以及靶向突触功能的新兴疗法。本书面向神经科学家、临床医生与高年级学生，分为三个部分：一、突触可塑性与功能障碍的机制；二、可塑性的治疗性调控；三、特定系统与疾病中的突触可塑性。无论读者正在开展研究、诊治患者，还是培养下一代科学家，本书都为神经科学这一最具活力的领域之一提供了全面而易于理解的资源。
  ]
  #v(0.85cm)
  #block(width: 86%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.4em)
    #set text(size: 8.7pt, fill: luma(65))
    #text(weight: "bold", fill: c-main-d)[原著信息]
    #v(0.25em)
    原著书名：*Synaptic Plasticity: Neurobiology, Neuroanatomy, and Clinical Neuroscience*\
    主编：Ioannis Mavroudis（Leeds Teaching Hospitals NHS Trust，英国）\
    出版者：IntechOpen，2025 年 9 月 3 日；140 页\
    ISBN：978-1-83634-139-0（印刷本 978-1-83634-140-6；PDF 978-1-83634-141-3）\
    DOI：10.5772/intechopen.1003581\
    开放获取许可：Creative Commons Attribution 4.0 International（CC BY 4.0）\
    中文翻译：坟头草。译文依 CC BY 4.0 许可发布，署名原作者、编者与译者。
  ]
]

// 前置部分标题（不进目录）
#let fmhead(title) = block(above: 1.2cm, below: 0.9em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(size: 18pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#title]
  ]
  #v(0.85em)
]

// 目录页
#let toc-page() = page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(size: 19pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[目　录]
  ]
  #v(0.85em)
  #show outline.entry: set text(size: 9.9pt)
  #show outline.entry: set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #outline(title: none, depth: 2, indent: auto)
]
