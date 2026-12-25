// ============================================================
//  《词汇功能语法手册》中文译本
//  Handbook of Lexical Functional Grammar, ed. Mary Dalrymple
//  Language Science Press, 2023 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw, tree

// ---------------- 配色 ----------------
#let c-main = rgb("#1d3a5c")
#let c-main-d = rgb("#12273d")
#let c-accent = rgb("#b0652c")
#let c-soft = rgb("#eef3f8")
#let c-line = rgb("#b9c6d4")
#let c-ink = luma(22)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "词汇功能语法手册",
    author: ("玛丽·达尔林普尔 编", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.05cm, right: 2.05cm, top: 2.1cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.4pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[词汇功能语法手册　·　玛丽·达尔林普尔 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.3pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.6cm, below: 1.1em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #line(length: 100%, stroke: 2.0pt + c-main)
      #v(0.55em)
      #text(size: 16.5pt, fill: c-main-d, it.body)
      #v(0.45em)
      #line(length: 24%, stroke: 1.2pt + c-accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 13.5pt, fill: c-main-d, it.body)
    #v(0.24em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.6pt, fill: c-main, it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10.6pt, fill: c-main-d, it.body)
  ]

  show outline.entry.where(level: 1): it => {
    v(0.45em, weak: true)
    text(size: 10.8pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.35em, text(size: 9.6pt, it))
  }
  show outline.entry.where(level: 3): it => {
    pad(left: 2.7em, text(size: 9.0pt, fill: luma(70), it))
  }

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.6pt)
  show math.equation: set par(first-line-indent: 0pt)
  body
}

// ---------------- 标题辅助 ----------------
#let chap(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第 #num 章　#title],
)
#let h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)
#let subsubsec(title) = heading(level: 4, numbering: none, outlined: true, bookmarked: true, title)

#let subtitle(body) = block(above: 0.25em, below: 0.8em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(size: 12.0pt, fill: luma(55), body)
]
#let byline(body) = align(center, block(above: 0.2em, below: 0.8em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 11.0pt, fill: luma(60), body)
])
#let affil(body) = align(center, block(above: 0.1em, below: 0.85em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 9.4pt, fill: luma(95), style: "italic", body)
])
#let abstract(body) = block(
  width: 100%, above: 0.5em, below: 1.0em,
  inset: (left: 0.85em, right: 0.25em),
  stroke: (left: 2.0pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.7pt, fill: luma(40))
  #body
]
#let keywords(body) = block(width: 100%, above: 0.15em, below: 1.1em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #set text(size: 9.5pt, fill: luma(50))
  #body
]


// ---------------- 上下标辅助 ----------------
#let sub(body) = text(size: 0.74em, baseline: -0.26em, body)
#let super(body) = text(size: 0.74em, baseline: 0.42em, body)


// ---------------- LFG 箭头简写（math 模式可用 up/down） ----------------
#let up = math.arrow.t
#let down = math.arrow.b

// ---------------- 编号例句 ----------------
// 用法：#ex[1][例句内容] 或 #ex((1), [例句内容])
#let ex(num, body) = block(
  width: 100%, above: 0.55em, below: 0.55em, breakable: true,
  grid(columns: (2.1em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    text(size: 9.6pt, fill: c-main-d)[(#num)],
    {
      set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.42em)
      body
    }
  )
)
#let exu(num, body) = ex(num, body)
// 缩进续行（例句内部的续行/汉译）：#excont[...]
#let excont(body) = block(above: 0.28em, below: 0.28em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #body
]
// 逐词对照（两层）：
#let gloss(pairs) = grid(
  columns: pairs.len(), column-gutter: 0.38em,
  align: center,
  ..pairs.map(p => text(size: 9.2pt, p.at(0))).flatten(),
  ..pairs.map(p => text(size: 8.6pt, fill: luma(80), p.at(1))).flatten(),
)

// ---------------- F-结构（AVM） ----------------
// 用法：#fs(("pred", "‘see〈(↑ SUBJ)(↑ OBJ)〉’"), ("tense", "prs"),
//           ("subj", fs(("pred", "‘John’"), ("pers", "3"))))
// 每个参数是一行：二元数组 (属性, 值)，或单个跨列内容。
#let fs(..rows) = {
  let rows = rows.pos()
  let body = grid(
    columns: (auto, auto),
    column-gutter: 0.55em,
    row-gutter: 0.36em,
    align: (left + horizon, left + horizon),
    ..rows.map(r => {
      if type(r) == array and r.len() == 2 {
        let k = r.at(0)
        let v = r.at(1)
        let kk = if type(k) == content { k } else { text(weight: "bold", size: 9.4pt, str(k)) }
        let vv = if type(v) == content { v } else { text(size: 9.6pt, str(v)) }
        (kk, vv)
      } else if type(r) == array {
        r.map(c => if type(c) == content { c } else { text(size: 9.6pt, str(c)) })
      } else {
        (if type(r) == content { r } else { text(size: 9.6pt, str(r)) },)
      }
    }).flatten()
  )
  block(
    stroke: (left: 0.65pt + luma(30), right: 0.65pt + luma(30)),
    inset: (left: 0.48em, right: 0.48em, y: 0.28em),
    {
      place(top + left, dx: -0.48em, dy: -0.28em, line(length: 0.30em, stroke: 0.65pt + luma(30)))
      place(bottom + left, dx: -0.48em, dy: 0.28em, line(length: 0.30em, stroke: 0.65pt + luma(30)))
      place(top + right, dx: 0.48em, dy: -0.28em, line(length: 0.30em, stroke: 0.65pt + luma(30)))
      place(bottom + right, dx: 0.48em, dy: 0.28em, line(length: 0.30em, stroke: 0.65pt + luma(30)))
      body
    }
  )
}
// f-结构集合（并列共享/集合值）
#let fset(..items) = {
  math.display(math.mat(
    delim: "{",
    items.pos().map(x => math.display(x))
  ))
}
// 带对齐的表格化 AVM（复杂多列时用）
#let avm(..rows) = block(above: 0.3em, below: 0.3em, {
  grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.28em,
    ..rows.pos().map(r => (text(weight: "bold", size: 9.4pt, r.at(0)), r.at(1))).flatten())
})

// ---------------- 句法树（CeTZ 重绘） ----------------
// 用法：#ctree(([IP], ([NP], ([N], [John])), ([I′], ([I], [has]))))
// 未加脚标的节点直接写字符串或 [...]；分支写成数组（首项为节点标签，其余为子节点）。
#let ctree(root, spread: 1.15) = {
  set text(size: 9.4pt)
  canvas(length: 1cm, {
    tree.tree(root, direction: "down", spread: spread, grow: 0.9,
      draw-edge: (parent, child) => {
        draw.line(parent.group-name, child.group-name, stroke: 0.6pt + luma(40))
      },
      draw-node: (node) => {
        draw.content((0, 0), text(size: 9.2pt, node.content))
      },
    )
  })
}
#let ctreebox(body, above: 0.6em, below: 0.6em) = block(
  width: 100%, above: above, below: below, breakable: false,
  align(center, box(body))
)

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.0pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]
#let figcetz(num, cap, body, width: 88%, above: 0.85em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.32em)
  #figcap(num, cap)
]
#let figblock(num, cap, body, breakable: false, above: 0.85em) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.32em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let th(body, size: 8.4pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.4pt) = text(size: size, body)
#let tabcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.0pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
  ]
]
#let tableblock(num, cap, body, breakable: false, above: 0.8em) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #tabcap(num, cap)
  #v(0.28em)
  #align(center, body)
]
#let tnote(body) = block(width: 96%, above: 0.28em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 7.9pt, fill: luma(70), body)
]

// ---------------- 列表 ----------------
#let glist(..items, marker: "•") = block(width: 100%, above: 0.45em, below: 0.65em, grid(
  columns: (1.1em, 1fr), column-gutter: 0.4em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glist-enum(..items) = block(width: 100%, above: 0.45em, below: 0.65em, grid(
  columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + 1).], it)).flatten()
))

// ---------------- 参考文献列表 ----------------
#let refhead() = heading(level: 2, numbering: none, outlined: true, bookmarked: true, [参考文献])
#let refs-list(..items) = block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: false, leading: 0.72em, spacing: 0.46em)
  #set text(size: 8.9pt)
  #for (i, it) in items.pos().enumerate() {
    if i > 0 { parbreak() }
    it
  }
]
// 参考文献条目：#refitem[作者. 年份. 题名. 出版信息.]
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.55cm, fill: c-accent, stroke: none))
  #place(top + left, dx: 1.9cm, dy: 1.5cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.4pt, fill: rgb("#e3c9a4"), font: "Times New Roman")[
      HANDBOOK OF LEXICAL FUNCTIONAL GRAMMAR　·　LANGUAGE SCIENCE PRESS
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 3.6cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.48em)
    #text(size: 42pt, weight: "bold", fill: white)[词汇功能语法手册]
    #v(0.6em)
    #text(size: 15.5pt, fill: rgb("#f0d9b8"), font: "Times New Roman")[Handbook of Lexical Functional Grammar]
    #v(0.8em)
    #line(length: 22%, stroke: 1.4pt + rgb("#d98a48"))
  ])
  #place(top + left, dx: 1.9cm, dy: 9.5cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13.0pt, weight: "bold", fill: white)[玛丽·达尔林普尔　编]
    #v(0.28em)
    #text(size: 10pt, fill: rgb("#e7d2b4"), font: "Times New Roman")[Mary Dalrymple (ed.)]
    #v(0.8em)
    #text(size: 11.8pt, fill: rgb("#f3c99a"), weight: "bold")[坟头草　译]
  ])
  #place(top + left, dx: 1.9cm, dy: 12.1cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #set text(size: 8.2pt, fill: rgb("#e9d9c0"))
    语言科学出版社（Language Science Press）2023 年版中文全译本\
    原作以 CC BY 4.0 许可发布；本译本依同一许可发布
  ])
  // 底部装饰线
  #place(bottom + center, dy: -2.0cm, line(length: 80%, stroke: 0.7pt + rgb("#8fa6bd")))
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.4cm)
  #align(center)[
    #text(size: 24pt, weight: "bold", fill: c-main-d)[词汇功能语法手册]
    #v(0.55em)
    #text(size: 12.5pt, font: "Times New Roman", style: "italic", fill: luma(60))[Handbook of Lexical Functional Grammar]
    #v(1.4em)
    #text(size: 12pt)[玛丽·达尔林普尔（Mary Dalrymple）　编]
    #v(0.45em)
    #text(size: 11.2pt)[坟头草　译]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #text(size: 9.4pt, fill: luma(50))[
        本书是词汇功能语法（Lexical Functional Grammar, LFG）领域的综合性手册。全书分七编：第一编概述 LFG 的架构与核心概念；第二编讨论照应、一致、格、复合谓语、并列、小句结构、无界依存、否定、名词短语、代词并入、提升与控制等语法现象；第三编处理语义（Glue 语义）、论元结构与映射理论、韵律、信息结构、形态等语法模块与接口；第四编讨论历史语言学与最优性理论；第五编考察形式与计算性质、实现与应用、树库驱动的剖析与语法归纳；第六编按语系与地区综述 LFG 研究；第七编将 LFG 与认知/构式语法、依存语法、HPSG、最简方案、角色与指称语法、更简句法、树邻接语法等理论进行比较。书末附术语表与索引。
      ]
    ]
  ]
  #v(0.8cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.6pt, fill: luma(72))[
        原作信息：Dalrymple, Mary (ed.). (2023). *Handbook of Lexical Functional Grammar* (Empirically Oriented Theoretical Morphology and Syntax 13). Berlin: Language Science Press. ISBN 978-3-96110-424-6. DOI 10.5281/zenodo.10037797。\
        原作许可：Creative Commons Attribution 4.0 International（CC BY 4.0）。本译本依同一许可发布；各章版权归各章作者所有。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #v(0.8cm)
  #text(size: 12.5pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.5em)
  #text(size: 9.2pt)[
    © 2023 各章作者；玛丽·达尔林普尔（Mary Dalrymple）编。*Handbook of Lexical Functional Grammar* 由语言科学出版社（Language Science Press）出版，依 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.5em)
  #text(size: 9.2pt)[
    您可自由地以任何媒介或格式共享、复制、分发和传播本书文本，并可改编文本，只要您适当署名、提供许可链接并说明是否作了修改。许可见 https://creativecommons.org/licenses/by/4.0/ 。
  ]
  #v(0.55em)
  #text(size: 9.1pt)[
    *原书信息*\
    书名：Handbook of Lexical Functional Grammar\
    编者：Mary Dalrymple\
    丛书：Empirically Oriented Theoretical Morphology and Syntax 13\
    出版：Berlin: Language Science Press, 2023\
    ISBN：978-3-96110-424-6\
    DOI：10.5281/zenodo.10037797\
    下载：https://langsci-press.org/catalog/book/312
  ]
  #v(0.55em)
  #text(size: 9.1pt)[
    *中译本说明*\
    本书为全译本，包含原书全部前言、七编四十三章、术语表与索引。语言学例句、词汇功能结构（f-结构）、成分结构（c-结构）与形式语法规则均保留 LFG 原始记法与标注；句法树与 f-结构以 Typst/CeTZ 重绘，图号、表号与例句号原则上与原书一致。参考文献保留原文条目以便检索，正文中所有引证照录。
  ]
  #v(0.55em)
  #text(size: 9.1pt)[
    *译者*　坟头草　·　2026 年
  ]
]

#let toc-page() = page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(0.5cm)
  #text(size: 18pt, weight: "bold", fill: c-main-d)[目　录]
  #v(0.5em)
  #outline(title: none, depth: 2, indent: auto)
]

// ---------------- 编扉页 ----------------
#let part-page(num, title, subtitle: none) = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(7.5cm)
  #align(center)[
    #text(size: 11pt, fill: c-accent, weight: "bold", font: "Times New Roman")[PART #num]
    #v(0.5em)
    #line(length: 22%, stroke: 0.8pt + c-accent)
    #v(0.8em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[#title]
    #if subtitle != none [
      #v(0.5em)
      #text(size: 11pt, fill: luma(80), font: "Times New Roman")[#subtitle]
    ]
  ]
]
