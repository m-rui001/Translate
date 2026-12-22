// ============================================================
//  《非临床药理学与生物医学的良好研究实践》中文译本
//  Good Research Practice in Non-Clinical Pharmacology and Biomedicine
//  Anton Bespalov, Martin C. Michel, Thomas Steckler (eds.)
//  Handbook of Experimental Pharmacology 257, Springer 2020 (CC BY 4.0)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#1b3a5c")
#let c-main-d = rgb("#10263d")
#let c-accent = rgb("#a8492a")
#let c-accent-l = rgb("#fbf1ea")
#let c-teal = rgb("#236b68")
#let c-teal-l = rgb("#e9f2f1")
#let c-sand = rgb("#f5f0e6")
#let c-soft = rgb("#e9eef3")
#let c-soft2 = rgb("#f5f7f9")
#let c-line = rgb("#b6c3cf")
#let c-ink = luma(20)

#let book-title = "非临床药理学与生物医学的良好研究实践"
#let book-title-en = "Good Research Practice in Non-Clinical Pharmacology and Biomedicine"
#let book-editors = "安东·别斯帕洛夫　马丁·C·米歇尔　托马斯·施特克勒"
#let book-editors-en = "Anton Bespalov, Martin C. Michel, Thomas Steckler"
#let translator = "坟头草"
#let running-head = "非临床药理学与生物医学的良好研究实践"

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: book-title,
    author: ("Anton Bespalov", "Martin C. Michel", "Thomas Steckler", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (x: 2.2cm, top: 2.25cm, bottom: 2.1cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.8pt, fill: luma(118), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[#running-head]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.45cm, below: 1.0em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #text(size: 19pt, fill: c-main-d, it.body)
      #v(0.42em)
      #line(length: 100%, stroke: 1.4pt + c-main)
      #v(0.1em)
      #line(length: 22%, stroke: 2.0pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.58em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 13.6pt, fill: c-main-d, it.body)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.8pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 10.8pt, fill: c-teal, it.body)
  ]

  // 目录条目样式
  show outline.entry.where(level: 1): it => {
    v(0.46em, weak: true)
    text(size: 10.1pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.5em, text(size: 9.8pt, it))
  }

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.5pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.8pt)
  body
}

// ---------------- 标题辅助 ----------------
#let chap(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  [第 #num 章　#title],
)
#let h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let sec(num, title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, [#num　#title])
#let subsec(num, title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, [#num　#title])
#let subsubsec(num, title) = heading(level: 4, numbering: none, outlined: true, bookmarked: true, [#num　#title])
#let sec-plain(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let boxhead(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)

#let byline(author) = align(center, block(above: 0.25em, below: 0.7em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #text(size: 10.8pt, fill: luma(60), font: ("Times New Roman", "Noto Serif SC"))[#author]
])

#let affil-note(lines) = align(center, block(width: 92%, above: 0.3em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em)
  #set text(size: 7.9pt, fill: luma(88), font: ("Times New Roman", "Noto Serif SC"))
  #for l in lines [ #l \ ]
])

// 章首提要框（原书章首小节列表）
#let chap-outline(items) = align(center, block(width: 80%, above: 0.8em, below: 1.1em,
  stroke: (top: 0.6pt + c-line, bottom: 0.6pt + c-line), inset: (y: 0.62em))[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em, spacing: 0.3em)
  #set text(size: 9.0pt, fill: luma(52))
  #grid(columns: (2.8em, 1fr), column-gutter: 0.55em, row-gutter: 0.28em, align: (right + top, left + top),
    ..items.flatten())
])

// 摘要 / 关键词
#let abstract-box(body) = block(width: 100%, above: 0.4em, below: 0.75em,
  inset: (left: 0.85em, right: 0.4em), stroke: (left: 2.0pt + c-accent))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.5em)
  #set text(size: 9.7pt, fill: luma(35))
  #body
]
#let kw-line(kw) = block(width: 100%, above: 0.55em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.3pt, fill: luma(45))
  #text(weight: "bold", fill: c-main-d)[关键词：] #kw
]

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
    #text(size: 9.0pt)[#text(weight: "bold", fill: c-main-d, font: ("Times New Roman", "Noto Sans SC"))[图 #num]　#cap]
  ]
]
#let figcetz(num, cap, body, width: 86%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.36em)
  #figcap(num, cap)
]
#let figimg(num, cap, src, width: 88%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.36em)
  #figcap(num, cap)
]
#let figblock(num, cap, body, breakable: false, above: 0.9em) = block(width: 100%, breakable: breakable, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.34em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let th(body, size: 8.5pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.5pt) = text(size: size, body)
#let tabcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
    #text(size: 9.0pt)[#text(weight: "bold", fill: c-main-d, font: ("Times New Roman", "Noto Sans SC"))[表 #num]　#cap]
  ]
]
#let tableblock(num, cap, body, breakable: false, above: 0.85em, note: none) = block(width: 100%, breakable: breakable, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #tabcap(num, cap)
  #v(0.32em)
  #align(center, body)
  #if note != none {
    v(0.25em)
    align(left, block(width: 96%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
      #set text(size: 8.0pt, fill: luma(72))
      #note
    ])
  }
]
#let tnote(body) = block(width: 96%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// ---------------- 列表（grid 两列） ----------------
#let glist(..items, marker: "•") = block(width: 100%, above: 0.45em, below: 0.65em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
  #grid(
    columns: (1.1em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em,
    align: (left + top, left + top),
    ..items.pos().map(it => (text(fill: c-accent, font: ("Times New Roman", "Noto Sans SC"))[#marker], it)).flatten()
  )
]
#let glist-enum(..items) = block(width: 100%, above: 0.45em, below: 0.65em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.5em)
  #grid(
    columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em,
    align: (right + top, left + top),
    ..items.pos().enumerate().map(((i, it)) => (
      text(fill: c-main-d, weight: "bold")[#(i + 1).], it)).flatten()
  )
]

// ---------------- 引文块 ----------------
#let quote-block(body) = block(
  width: 100%, inset: (left: 1.3em, right: 0.8em), above: 0.7em, below: 0.7em,
  stroke: (left: 1.1pt + c-line),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.4pt)
  #body
]

// ---------------- 参考文献列表 ----------------
#let refs-list(items) = block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: false, leading: 0.72em, spacing: 0.46em)
  #set text(size: 9.0pt, font: ("Times New Roman", "Noto Serif SC"))
  #for (i, it) in items.enumerate() {
    if i > 0 { parbreak() }
    it
  }
]

// ---------------- 方框（案例框） ----------------
#let casebox(title, body) = block(width: 100%, above: 0.9em, below: 0.9em, breakable: true,
  stroke: (left: 2.2pt + c-teal), inset: (left: 0.9em, right: 0.6em, y: 0.55em), fill: c-teal-l)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.5em)
  #set text(size: 9.6pt)
  #if title != none {
    block(below: 0.4em)[#text(size: 10.2pt, weight: "bold", fill: c-main-d, title)]
  }
  #body
]

// ---------------- 开放获取说明 ----------------
#let oa-note() = block(above: 0.9em, below: 0.2em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.1pt, fill: luma(88))
  本章为开放获取章节，依据知识共享“署名 4.0 国际许可协议”（CC BY 4.0）授权，允许以任何媒介或格式使用、共享、改编、传播与复制，只要适当署名原作者与来源、提供许可协议链接并说明是否作出修改。图中其他第三方材料均包含在章节的知识共享许可之内，除非另有说明；如欲获得许可范围之外的资料使用许可，需直接联系版权持有人。
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f6f2e9"), stroke: none))
  #place(top + left, rect(width: 100%, height: 14.6cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.5cm, fill: c-accent, stroke: none))
  // 装饰：分子/数据点交织图案（CeTZ）
  #place(top + left, dx: 12.2cm, dy: 1.4cm, box(width: 5.8cm, height: 5.8cm)[
    #canvas({
      import draw: *
      let gold = rgb("#d7a56b")
      let lc = rgb("#e8c79b")
      let pts = ((0, 1.0), (0.95, 0.3), (0.6, -0.8), (-0.6, -0.8), (-0.95, 0.3))
      for i in range(pts.len()) {
        let p1 = pts.at(i)
        let p2 = pts.at(calc.rem(i + 1, pts.len()))
        line(p1, p2, stroke: (paint: lc, thickness: 0.8pt))
      }
      for (ang, r) in ((0deg, 2.6), (45deg, 2.6)) {
        let q = range(4).map(i => (r * calc.cos(ang + i * 90deg), r * calc.sin(ang + i * 90deg)))
        line(..q, close: true, stroke: (paint: gold, thickness: 1.0pt), fill: none)
      }
      for p in pts {
        circle(p, radius: 0.16, fill: gold, stroke: none)
      }
      circle((0, 0), radius: 0.55, fill: none, stroke: (paint: lc, thickness: 1.6pt))
      circle((0, 0), radius: 0.22, fill: lc, stroke: none)
    })
  ])
  #place(top + left, dx: 1.85cm, dy: 1.45cm, box(width: 12cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #text(size: 8.4pt, fill: rgb("#d9c7ac"), font: ("Times New Roman", "Noto Sans SC"))[
      HANDBOOK OF EXPERIMENTAL PHARMACOLOGY　·　VOLUME 257
    ]
  ])
  #place(top + left, dx: 1.85cm, dy: 3.5cm, box(width: 12.4cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 25.5pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[非临床药理学与生物医学的]
    #v(0.18em)
    #text(size: 25.5pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[良好研究实践]
    #v(0.65em)
    #text(size: 13.5pt, fill: rgb("#e9d9c0"), font: "Times New Roman")[
      Good Research Practice in Non-Clinical Pharmacology and Biomedicine
    ]
    #v(0.85em)
    #line(length: 26%, stroke: 1.4pt + rgb("#d7a56b"))
  ])
  #place(top + left, dx: 1.85cm, dy: 14.3cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 13.6pt, weight: "bold", fill: c-main-d)[安东·别斯帕洛夫　马丁·C·米歇尔　托马斯·施特克勒　编]
    #v(0.4em)
    #text(size: 10pt, fill: luma(90), font: "Times New Roman")[Anton Bespalov, Martin C. Michel and Thomas Steckler (eds.)]
    #v(1.1em)
    #text(size: 12.5pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.85cm, dy: -1.7cm, box(width: 16.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 8.4pt, fill: luma(92))[
      施普林格（Springer）2020 年版中文全译本　·　Springer 开放获取图书，CC BY 4.0 许可\
      本译本依同一许可发布，署名原作者与译者
    ]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.2cm)
  #align(center)[
    #text(size: 7.5pt, letter-spacing: 0.12em, fill: luma(110), font: "Times New Roman")[HANDBOOK OF EXPERIMENTAL PHARMACOLOGY · VOLUME 257]
    #v(0.5em)
    #text(size: 12pt, fill: c-main)[实验药理学手册　第 257 卷]
    #v(1.5em)
    #text(size: 23pt, weight: "bold", fill: c-main-d)[非临床药理学与生物医学的良好研究实践]
    #v(0.6em)
    #text(size: 12pt, font: "Times New Roman", style: "italic", fill: luma(60))[#book-title-en]
    #v(1.4em)
    #text(size: 11.6pt)[安东·别斯帕洛夫（Anton Bespalov）　马丁·C·米歇尔（Martin C. Michel）　托马斯·施特克勒（Thomas Steckler）　编]
    #v(0.45em)
    #text(size: 11.3pt)[坟头草　译]
  ]
  #v(0.95cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 9.4pt, fill: luma(55))[
        药理学与其他实验生命科学研究人员通过研究样本来推断分子、细胞、器官和/或机体在健康与疾病状态下的运行方式以及药物如何改变这些过程。推断意味着，基于所研究样本报告的一切应当代表所研究的分子、细胞、器官或机体的一般情况。本书由欧洲临床前数据质量计划（EQIPD）的核心作者群体撰写，系统讨论非 GxP 监管环境下研究的质量保证、研究设计、执行、分析与报告规范，涵盖探索性与验证性研究的张力、盲法与随机化、基线变异性、研究工具、遗传背景与性别、体外与体内研究的最低信息、P 值、电子实验记录本、数据存储、荟萃分析、出版者责任、质量治理、动物护理与使用、科研合作以及质量实施成本等主题，为生物医学研究者提供一套务实、可操作的良好研究实践指南。
      ]
    ]
  ]
  #v(0.9cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.7pt, fill: luma(72))[
        原作信息：Bespalov, Anton, Martin C. Michel, and Thomas Steckler (eds). (2020). *Good Research Practice in Non-Clinical Pharmacology and Biomedicine*. Handbook of Experimental Pharmacology, vol. 257. Cham: Springer. https://doi.org/10.1007/978-3-030-33656-1。\
        原作许可：Creative Commons Attribution 4.0 International（CC BY 4.0）。本译本依同一许可发布；各章版权归各章作者所有。\
        书中全部示意图按原书图号以 CeTZ 重绘为中文版；数据图与显微图像按原图紧边界裁切并配中文图注。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #v(1.0cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.5em)
  #text(size: 9.3pt)[
    © 2020 The Editor(s) (if applicable) and The Author(s)。本书为开放获取出版物，以 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.5em)
  #text(size: 9.3pt)[
    您可自由地以任何媒介或格式共享、复制、分发和传播本书文本，并可改编文本、将其用于商业用途，但须适当署名（不得以任何方式暗示作者认可您或您的使用方式）。许可见 https://creativecommons.org/licenses/by/4.0/ 。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    原作出版者：施普林格·自然（Springer Nature Switzerland AG），瑞士卡姆（Cham），2020 年。丛书：Handbook of Experimental Pharmacology，第 257 卷，ISSN 0171-2004、ISSN 1865-0325（电子版）。ISBN 978-3-030-33655-4（精装）；ISBN 978-3-030-33656-1（电子书）。DOI：https://doi.org/10.1007/978-3-030-33656-1 。本书各章列表于 PubMed，并可开放获取。
  ]
  #v(0.55em)
  #text(size: 9.3pt, weight: "bold", fill: c-main-d)[丛书说明：实验药理学手册（Handbook of Experimental Pharmacology）]
  #v(0.3em)
  #text(size: 9.2pt)[
    《实验药理学手册》是药理学领域最权威、最具影响力的丛书之一，由国际知名专家撰写，对药理学研究最重要的领域进行批判性、全面性的论述。每卷都力求提供该主题最新、最具信息量的权威参考，是无可比拟的参考来源。HEP 收录于 PubMed 与 Scopus。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    译名说明：本译本中的药物名、机构名、量表名与法规缩写尽可能采用通行中文译名，并在首次出现或必要处保留原文（拉丁字母），以便读者对照查阅；参考文献按学术惯例保留原文。原书每章的“Contents”小节目录改为章首提要框，与正文标题及全局目录一致。原书部分图、表未给编号，中译本按章次补编为“图 1.1”“表 1.1”等，正文中相应指称同步标注。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    原书电子版可自 SpringerLink 免费下载：https://link.springer.com/book/10.1007/978-3-030-33656-1 。
  ]
]

#let toc-page() = {
  set page(numbering: "i", header: none)
  counter(page).update(1)
  block(above: 0.4cm, below: 0.9em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-main-d, font: ("Noto Serif SC", "Times New Roman"))[目　录]
    #v(0.35em)
    #line(length: 100%, stroke: 1.6pt + c-main)
  ]
  outline(title: none, depth: 2, indent: 1.4em)
}
