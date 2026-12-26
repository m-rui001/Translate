// ============================================================
//  《旅游信息与通信技术 2023》中文译本
//  Information and Communication Technologies in Tourism 2023
//  ENTER 2023 eTourism Conference, January 18–20, 2023
//  Springer Proceedings in Business and Economics, 2023 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#1d2b45")
#let c-main-d = rgb("#121d31")
#let c-accent = rgb("#d96a1e")
#let c-accent-l = rgb("#fdf1e6")
#let c-amber = rgb("#f2a03d")
#let c-soft = rgb("#eef2f7")
#let c-soft2 = rgb("#f7f9fc")
#let c-line = rgb("#c3ccd8")
#let c-ink = luma(20)
#let c-muted = luma(95)

// ---------------- 版式包装器 ----------------
#let book(body) = {
  set document(
    title: "旅游信息与通信技术 2023",
    author: ("贝尔塔·费雷尔-罗塞尔", "大卫·马西莫", "卡特琳娜·贝雷齐娜", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.15cm, right: 2.25cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[旅游信息与通信技术 2023　·　ENTER 2023 会议论文集　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.3pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.78em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：部分 / 前置篇章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.6cm, below: 1.2em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #line(length: 100%, stroke: 2.0pt + c-main)
      #v(0.55em)
      #text(size: 19pt, fill: c-main-d, it.body)
      #v(0.42em)
      #line(length: 24%, stroke: 1.4pt + c-accent)
    ]
  }
  // 二级标题：论文题名
  show heading.where(level: 2): it => {
    block(above: 0.35cm, below: 0.75em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.62em)
      #text(size: 15.2pt, fill: c-main-d, it.body)
      #v(0.34em)
      #line(length: 100%, stroke: 0.7pt + c-line)
    ]
  }
  // 三级标题：节 / 参考文献
  show heading.where(level: 3): it => block(above: 1.15em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 12.1pt, fill: c-main, it.body)
  ]
  // 四级标题：小节
  show heading.where(level: 4): it => block(above: 0.92em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 10.9pt, fill: c-main-d, it.body)
  ]

  // 目录条目
  show outline.entry.where(level: 1): it => {
    v(0.55em, weak: true)
    text(size: 11.0pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.2em, text(size: 9.7pt, it))
  }

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  show math.equation.where(block: true): set par(first-line-indent: 0pt, justify: false)
  body
}

// ---------------- 标题辅助 ----------------
#let part-title(num, title, en, note: none) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [#num　#title],
)
#let group-label(zh, en) = block(above: 0.1em, below: 0.8em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  #text(size: 10.2pt, weight: "bold", fill: c-accent)[#zh]
  #h(0.45em)
  #text(size: 8.4pt, fill: luma(115), font: ("Times New Roman",))[#en]
  #v(0.18em)
  #line(length: 100%, stroke: 0.5pt + luma(175))
]
#let part-en(body) = block(above: 0.1em, below: 1.2em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
  #text(size: 11.6pt, fill: luma(80), font: ("Times New Roman",), style: "italic", body)
]
#let paper-head(title, authors, affils, abstract, keywords, group: none, lbl: none) = {
  pagebreak(weak: true)
  if group != none {
    group-label(group.at(0), group.at(1))
  }
  if lbl != none {
    [#heading(level: 2, numbering: none, outlined: true, bookmarked: true, title) #label(lbl)]
  } else {
    heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
  }
  block(above: 0.1em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.66em, spacing: 0.3em)
    #align(center, text(size: 10.8pt, fill: luma(45), authors))
  ]
  block(above: 0.05em, below: 0.75em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.62em, spacing: 0.22em)
    #align(center, text(size: 8.9pt, fill: luma(90), affils))
  ]
  block(width: 100%, above: 0.4em, below: 0.65em, inset: (left: 0.85em, right: 0.3em), stroke: (left: 2pt + c-accent))[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.5em)
    #set text(size: 9.6pt, fill: luma(38))
    #abstract
  ]
  block(width: 100%, above: 0.15em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.4pt, fill: luma(50))
    *关键词：*#keywords
  ]
}
#let psec(num, title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, [#num　#title])
#let psub(num, title) = heading(level: 4, numbering: none, outlined: true, bookmarked: true, [#num　#title])
#let abs-label(body) = text(weight: "bold", fill: c-main-d, body)
#let srcnote(body) = block(width: 100%, above: 0.35em, below: 0.65em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.66em)
  #set text(size: 8.2pt, fill: luma(105))
  #body
]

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
#let figimg(num, cap, src, width: 84%, above: 0.85em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.32em)
  #figcap(num, cap)
]
#let figblock(num, cap, body, breakable: false, above: 0.85em) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
  #v(0.32em)
  #figcap(num, cap)
]

// ---------------- 表格 ----------------
#let th(body, size: 8.4pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.4pt) = text(size: size, body)
#let tbz(body, size: 8.3pt) = text(size: size, weight: "bold", fill: c-main-d, body)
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
#let tnote(body) = block(width: 96%, above: 0.25em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// ---------------- 列表 ----------------
#let glist(..items, marker: "•") = block(width: 100%, above: 0.45em, below: 0.65em, grid(
  columns: (1.1em, 1fr), column-gutter: 0.4em, row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glist-enum(..items) = block(width: 100%, above: 0.45em, below: 0.65em, grid(
  columns: (1.6em, 1fr), column-gutter: 0.4em, row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + 1).], it)).flatten()
))

// ---------------- 参考文献 ----------------
#let refhead() = heading(level: 3, numbering: none, outlined: true, bookmarked: true, [参考文献])
#let refs-list(..items) = block(width: 100%, above: 0.35em, below: 0.9em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.15em, justify: false, leading: 0.72em, spacing: 0.42em)
  #set text(size: 9.0pt)
  #for (i, it) in items.pos().enumerate() {
    if i > 0 { parbreak() }
    it
  }
]

// ---------------- 封面 / 扉页 / 版权 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%,
    fill: gradient.linear(rgb("#f7b733"), rgb("#e8751a"), angle: 150deg), stroke: none))
  // 装饰色块
  #place(top + left, rect(width: 2.2cm, height: 16.4cm, fill: rgb("#1c2430"), stroke: none))
  #place(top + left, dx: 2.2cm, dy: 15.2cm, rect(width: 18.8cm, height: 1.2cm, fill: rgb("#e46b12"), stroke: none))
  #place(bottom + left, rect(width: 100%, height: 5.8cm, fill: rgb("#1c2430"), stroke: none))
  #place(top + left, dx: 3.1cm, dy: 1.25cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 9.6pt, fill: rgb("#2a2a2a"), font: ("Times New Roman",))[Springer Proceedings in Business and Economics]
  ])
  #place(top + left, dx: 3.1cm, dy: 3.2cm, box(width: 15.6cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.48em)
    #text(size: 9.8pt, fill: rgb("#3a2a12"))[ENTER 2023 电子旅游会议论文集]
    #v(0.35em)
    #text(size: 42pt, weight: "bold", fill: rgb("#151515"), font: ("Noto Sans SC",))[
      旅游信息与通信技术\
      2023
    ]
    #v(0.55em)
    #line(length: 34%, stroke: 1.8pt + rgb("#1c2430"))
    #v(0.75em)
    #text(size: 15.5pt, fill: rgb("#231a0c"), font: ("Times New Roman",))[
      Information and Communication\
      Technologies in Tourism 2023
    ]
    #v(0.55em)
    #text(size: 11.2pt, fill: rgb("#2b1d0a"), font: ("Times New Roman",))[
      Proceedings of the ENTER 2023 eTourism Conference,\
      January 18–20, 2023
    ]
  ])
  #place(top + left, dx: 3.1cm, dy: 16.9cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 10.3pt, fill: rgb("#231a0c"))[
      贝尔塔·费雷尔-罗塞尔　大卫·马西莫　卡特琳娜·贝雷齐娜　编
    ]
  ])
  #place(top + left, dx: 3.1cm, dy: 17.9cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 9.2pt, fill: rgb("#3a2a12"), font: ("Times New Roman",))[
      Berta Ferrer-Rosell · David Massimo · Katerina Berezina (Eds.)
    ]
  ])
  #place(top + left, dx: 3.1cm, dy: 25.1cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 12pt, weight: "bold", fill: white)[坟头草　译]
    #v(0.25em)
    #text(size: 8.8pt, fill: rgb("#e8d7bf"), font: ("Times New Roman",))[
      Open Access · CC BY 4.0 · Springer, Cham, 2023
    ]
  ])
  #place(bottom + right, dx: -1.2cm, dy: -1.05cm, box[
    #set par(first-line-indent: 0pt)
    #text(size: 8.5pt, fill: rgb("#e8d7bf"), font: ("Times New Roman",))[ISBN 978-3-031-25752-0]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.5cm)
  #align(center)[
    #text(size: 8.8pt, fill: luma(90), font: ("Times New Roman",))[Springer Proceedings in Business and Economics]
  ]
  #v(1.1cm)
  #align(center)[
    #text(size: 26pt, weight: "bold", fill: c-main-d)[旅游信息与通信技术 2023]
    #v(0.5em)
    #text(size: 13pt, font: ("Times New Roman",), style: "italic", fill: luma(60))[
      Information and Communication Technologies in Tourism 2023
    ]
    #v(0.45em)
    #text(size: 11pt, fill: luma(50))[ENTER 2023 电子旅游会议论文集（2023 年 1 月 18—20 日）]
    #v(1.35em)
    #text(size: 11.6pt)[贝尔塔·费雷尔-罗塞尔　大卫·马西莫　卡特琳娜·贝雷齐娜　编]
    #v(0.3em)
    #text(size: 9.4pt, fill: luma(80), font: ("Times New Roman",))[
      Berta Ferrer-Rosell · David Massimo · Katerina Berezina (Eds.)
    ]
    #v(0.85em)
    #text(size: 11.4pt)[坟头草　译]
  ]
  #v(1.15cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #set text(size: 9.4pt, fill: luma(45))
      本书为第 30 届国际电子旅游会议 ENTER23\@约翰内斯堡（2023 年 1 月 18—20 日，主题“电子旅游的包容力量：连接文化、技术与可持续性”）的研究论文集，由国际信息技术与旅游联合会（IFITT）与 Seeza Network 联合举办。全书收录经严格双盲评审遴选出的 17 篇全文论文与 24 篇短文，涵盖人工智能驱动的技术、社交媒体与用户生成内容、目的地管理与创新，以及大数据分析与旅游市场预测、酒店业元宇宙、第四次工业革命（4IR）可持续解决方案三个专题研究分会场，集中呈现信息与通信技术在旅游研究中的最新进展。
    ]
  ]
  #v(0.85cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #set text(size: 8.4pt, fill: luma(80))
      原作信息：Ferrer-Rosell, B., Massimo, D., & Berezina, K. (Eds.). (2023). *Information and Communication Technologies in Tourism 2023: Proceedings of the ENTER 2023 eTourism Conference, January 18–20, 2023*. Cham: Springer. Springer Proceedings in Business and Economics. ISBN 978-3-031-25752-0. https://doi.org/10.1007/978-3-031-25752-0。\
      原作许可：Creative Commons Attribution 4.0 International（CC BY 4.0）。本译本依同一许可发布，各章版权归各章作者所有。
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #v(0.8cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.5em)
  #text(size: 9.2pt)[
    © 2023 编者与各章作者。*Information and Communication Technologies in Tourism 2023* 由施普林格·自然（Springer Nature Switzerland AG）出版，为开放获取出版物，依 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.5em)
  #text(size: 9.2pt)[
    您可自由地以任何媒介或格式共享、复制、分发和传播本书，并可改编、转换和基于本书创作，但须适当署名、提供许可证链接，并说明是否作了修改。许可见 https://creativecommons.org/licenses/by/4.0/ 。
  ]
  #v(0.55em)
  #text(size: 9.1pt)[
    原书信息：Ferrer-Rosell, B., Massimo, D., & Berezina, K. (Eds.). (2023). *Information and Communication Technologies in Tourism 2023: Proceedings of the ENTER 2023 eTourism Conference, January 18–20, 2023*. Springer Proceedings in Business and Economics. Cham: Springer. xv + 368 页。ISBN 978-3-031-25751-3（印刷版）；ISBN 978-3-031-25752-0（电子版）。ISSN 2198-7246；ISSN 2198-7254（电子版）。DOI：https://doi.org/10.1007/978-3-031-25752-0 。
  ]
  #v(0.55em)
  #text(size: 9.1pt)[
    出版者地址：Springer Nature Switzerland AG, Gewerbestrasse 11, 6330 Cham, Switzerland。书籍所载一般性描述名称、注册名称、商标、服务标志等，即使未作专门声明，也不意味着这些名称不受相关保护法律和法规的保护，因而可自由使用。出版者、作者与编者假定本书出版之日所载建议与信息真实准确；出版者、作者与编者均不对本书所载内容的错误或遗漏作出明示或默示的担保。出版者对地图中的司法管辖区主张及机构隶属关系保持中立。
  ]
  #v(0.55em)
  #text(size: 9.1pt, weight: "bold", fill: c-main-d)[关于本书]
  #v(0.28em)
  #text(size: 9.1pt)[
    本书汇集 ENTER 2023 会议的研究成果。全书按主题分为技术、社交媒体与用户生成内容、目的地三个部分，并设三个专题研究分会场：旅游市场大数据分析与预测、酒店业元宇宙、第四次工业革命（4IR）在旅游与酒店业中的可持续解决方案。每篇论文均包含摘要、关键词、正文与参考文献；为便于查阅，各篇论文的图、表、式编号均保持原书形式（篇内编号）。书末附作者索引。
  ]
  #v(0.55em)
  #text(size: 9.1pt)[
    译名说明：本译本中的作者姓名、机构名与专有名称尽可能采用通行译名，并在必要处保留原文；参考文献按学术惯例保留原文，以便读者查检。原书各章首页脚注中的作者邮箱与章级版权信息，统一以“原文信息”形式置于各篇首页题名之下；各章末尾的开放获取许可声明已统一移入本版权页，不再逐篇重复。书中的示意图、流程图与统计图尽可能依据原图重绘为中文版，保留全部面板、数据与图例；照片与复杂位图则从原书页面紧边界裁切（去除页眉页脚与英文图注），图注全部译为中文。
  ]
]

// ---------------- 目录 ----------------
#let toc-page() = {
  set page(numbering: "i", header: none)
  block(above: 0.35cm, below: 0.9em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 21pt, weight: "bold", fill: c-main-d)[目　录]
  ]
  outline(title: none, depth: 2, indent: auto)
}

// ---------------- 通用：框内文字居中 ----------------
#let node(cx, cy, w, h, label, fill: rgb("#eef2f7"), stroke: luma(110), fs: 7.4pt, radius: 0.03) = {
  draw.rect((cx - w / 2, cy - h / 2), (cx + w / 2, cy + h / 2),
    fill: fill, stroke: 0.55pt + stroke, radius: radius)
  draw.content((cx, cy), anchor: "center",
    text(size: fs, fill: luma(18), font: ("Times New Roman", "Noto Sans SC"), label))
}
#let arr(from, to, ..args) = draw.line(from, to, mark: (end: "stealth", fill: luma(60), scale: 0.65), stroke: 0.7pt + luma(60), ..args)
