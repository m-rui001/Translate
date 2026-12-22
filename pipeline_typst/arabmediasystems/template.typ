// ============================================================
//  《阿拉伯媒体体系》中文译本
//  Arab Media Systems — edited by Carola Richter & Claudia Kozman
//  Open Book Publishers, 2021 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#1b3554")
#let c-main-d = rgb("#12243a")
#let c-accent = rgb("#a8532c")
#let c-accent-l = rgb("#fbf1e8")
#let c-teal = rgb("#2d6f6a")
#let c-teal-l = rgb("#eaf3f1")
#let c-sand = rgb("#f6f1e7")
#let c-soft = rgb("#edf1f5")
#let c-soft2 = rgb("#f7f9fb")
#let c-line = rgb("#bcc8d4")
#let c-ink = luma(22)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "阿拉伯媒体体系",
    author: ("卡罗拉·里希特", "克劳迪娅·科兹曼", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[阿拉伯媒体体系　·　卡罗拉·里希特、克劳迪娅·科兹曼 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 引言 / 结论 / 致谢 / 索引
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 2.0cm, below: 1.3em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.62em)
      #text(size: 17.5pt, fill: c-main-d, it.body)
      #v(0.5em)
      #line(length: 26%, stroke: 1.3pt + c-accent)
    ]
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.45em, below: 0.62em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 14.2pt, fill: c-main-d, it.body)
    #v(0.26em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题：小节（参考文献等）
  show heading.where(level: 3): it => block(above: 1.15em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 12.2pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.95em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 11.0pt, fill: c-teal, it.body)
  ]

  // 目录条目样式
  show outline.entry.where(level: 1): it => {
    v(0.5em, weak: true)
    text(size: 11.0pt, weight: "bold", fill: c-main-d, it)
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
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 9pt)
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
#let byline(body) = align(center, block(above: 0.35em, below: 0.8em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #text(size: 11.2pt, fill: luma(65), body)
])

// 章首提要（原书斜体导语段）
#let abstract(body) = block(
  width: 100%, above: 0.55em, below: 1.25em,
  inset: (left: 0.9em, right: 0.3em),
  stroke: (left: 2.2pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.6em)
  #set text(size: 9.9pt, fill: luma(40))
  #body
]

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]
#let figcetz(num, cap, body, width: 88%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.36em)
  #figcap(num, cap)
]
#let figimg(num, cap, src, width: 84%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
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
#let th(body, size: 8.6pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.6pt) = text(size: size, body)
#let tbz(body, size: 8.5pt) = text(size: size, weight: "bold", fill: c-main-d, body)
#let tabcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
  ]
]
#let tableblock(num, cap, body, breakable: false, above: 0.85em) = block(width: 100%, breakable: breakable, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #tabcap(num, cap)
  #v(0.3em)
  #align(center, body)
]
#let tnote(body) = block(width: 96%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// ---------------- 列表（grid 两列） ----------------
#let glist(..items, marker: "•") = block(width: 100%, above: 0.5em, below: 0.7em, grid(
  columns: (1.1em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glist-enum(..items) = block(width: 100%, above: 0.5em, below: 0.7em, grid(
  columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + 1).], it)).flatten()
))

// ---------------- 参考文献列表 ----------------
#let refs-list(..items) = block(width: 100%, above: 0.45em, below: 1.1em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: false, leading: 0.74em, spacing: 0.52em)
  #set text(size: 9.2pt)
  #for (i, it) in items.pos().enumerate() {
    if i > 0 { parbreak() }
    it
  }
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f7f3eb"), stroke: none))
  #place(top + left, rect(width: 100%, height: 13.2cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.5cm, fill: c-accent, stroke: none))
  // 装饰：阿拉伯几何星纹
  #place(top + left, dx: 12.4cm, dy: 1.35cm, box(width: 5.6cm, height: 5.6cm)[
    #canvas({
      import draw: *
      let gold = rgb("#d7a56b")
      let lc = rgb("#e8c79b")
      // 八角星与交错方框
      for (ang, col, th) in ((0deg, gold, 1.4pt), (45deg, lc, 1.0pt)) {
        let pts = range(4).map(i => (2.1 * calc.cos(ang + i * 90deg), 2.1 * calc.sin(ang + i * 90deg)))
        line(..pts, close: true, stroke: (paint: col, thickness: th), fill: none)
      }
      for (ang, r) in ((22.5deg, 2.55), (67.5deg, 2.55), (0deg, 3.0), (45deg, 3.0)) {
        let pts = range(8).map(i => (r * calc.cos(ang + i * 45deg), r * calc.sin(ang + i * 45deg)))
        line(..pts, close: true, stroke: (paint: if r > 2.7 { lc } else { gold }, thickness: 0.7pt), fill: none)
      }
      circle((0, 0), radius: 0.55, fill: gold, stroke: none)
      circle((0, 0), radius: 1.85, stroke: (paint: lc, thickness: 0.8pt))
    })
  ])
  #place(top + left, dx: 1.85cm, dy: 1.45cm, box(width: 12cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #text(size: 8.6pt, fill: rgb("#d9c7ac"), font: "Times New Roman")[
      GLOBAL COMMUNICATIONS　·　OPEN BOOK PUBLISHERS
    ]
  ])
  #place(top + left, dx: 1.85cm, dy: 4.0cm, box(width: 12.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #text(size: 42pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[阿拉伯媒体体系]
    #v(0.55em)
    #text(size: 17pt, fill: rgb("#e9d9c0"), font: "Times New Roman")[Arab Media Systems]
    #v(0.95em)
    #line(length: 26%, stroke: 1.4pt + rgb("#d7a56b"))
  ])
  #place(top + left, dx: 1.85cm, dy: 13.9cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 14.5pt, weight: "bold", fill: c-main-d)[卡罗拉·里希特　克劳迪娅·科兹曼　编]
    #v(0.4em)
    #text(size: 10pt, fill: luma(90), font: "Times New Roman")[Carola Richter and Claudia Kozman (eds.)]
    #v(1.15em)
    #text(size: 12.5pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.85cm, dy: -1.7cm, box(width: 16.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.5pt, fill: luma(92))[
      开放图书出版社（Open Book Publishers）2021 年版中文全译本\
      原作以 CC BY 4.0 许可发布；本译本依同一许可发布，署名原作者与译者
    ]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.2cm)
  #align(center)[
    #text(size: 24pt, weight: "bold", fill: c-main-d)[阿拉伯媒体体系]
    #v(0.6em)
    #text(size: 12.5pt, font: "Times New Roman", style: "italic", fill: luma(60))[Arab Media Systems]
    #v(1.5em)
    #text(size: 12pt)[卡罗拉·里希特（Carola Richter）　克劳迪娅·科兹曼（Claudia Kozman）　编]
    #v(0.45em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 9.4pt, fill: luma(55))[
        本书立足于既有媒体体系研究，提出一套考察阿拉伯国家的分析标准，借此展开比较研究。全书汇集了中东与北非（MENA）地区媒体与传播研究专家的专章论述，超越古典西方媒体体系类型学，从历史根源、政治与法律框架、媒体经济与所有权模式、技术与基础设施，以及社会因素（包括性别、年龄、族群、宗教与语言的多样性与平等）等维度，系统考察黎巴嫩、叙利亚、巴勒斯坦、约旦、伊拉克、沙特阿拉伯、阿联酋、卡塔尔、巴林、科威特、阿曼、也门、埃及、苏丹、利比亚、突尼斯、阿尔及利亚和摩洛哥等 18 个阿拉伯国家的媒体体系，揭示该地区媒体体系的异质性与共同特征。
      ]
    ]
  ]
  #v(0.95cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(72))[
        原作信息：Richter, Carola, and Claudia Kozman (eds). (2021). *Arab Media Systems*. Cambridge, UK: Open Book Publishers. https://doi.org/10.11647/OBP.0238。\
        丛书：Global Communications（总主编：Michael Brüggemann、Merlyna Lim、Sven Engesser、Marie-Soleil Frère、Carola Richter、Ingrid Bachmann）。\
        原作许可：Creative Commons Attribution 4.0 International（CC BY 4.0）。本译本依同一许可发布；各章版权归各章作者所有。\
        封面装饰为阿拉伯几何星纹，由本译本以 CeTZ 绘制；书中示意图亦以 CeTZ 重绘为中文版。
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
    © 2021 Carola Richter and Claudia Kozman。各章版权归该章作者所有。*Arab Media Systems* 依 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.5em)
  #text(size: 9.3pt)[
    您可自由地以任何媒介或格式共享、复制、分发和传播本书文本，并可改编文本、将其用于商业用途，但须适当署名（不得以任何方式暗示作者认可您或您的使用方式）。许可见 https://creativecommons.org/licenses/by/4.0/ 。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    原作出版者：英国剑桥，开放图书出版社（Open Book Publishers），2021 年。书号：ISBN 平装 9781800640597；精装 9781800640603；PDF 数字版 9781800640610；epub 9781800640627；mobi 9781800640634；XML 9781800640641；DOI：10.11647/OBP.0238。出版社网址：https://www.openbookpublishers.com 。封面设计：Anna Gatti（基于 Unsplash 上 Duangphorn Wiriya 的摄影作品）。
  ]
  #v(0.55em)
  #text(size: 9.3pt, weight: "bold", fill: c-main-d)[丛书说明：全球传播（Global Communications）]
  #v(0.3em)
  #text(size: 9.2pt)[
    “全球传播”丛书由 Michael Brüggemann、Merlyna Lim、Sven Engesser、Marie-Soleil Frère、Carola Richter 与 Ingrid Bachmann 共同主编。丛书放眼国界之外，考察公共传播、新闻与媒体的当代变革，聚焦传播在全球生态、社会、政治、经济与技术挑战中的角色，以帮助我们理解迅速变化的媒体环境。丛书欢迎比较研究，也欢迎单一个案研究，尤其是聚焦西欧与北美以外地区的研究。丛书追求理论根基扎实、方法严谨、相关而新颖的研究，并以可读且引人入胜的方式呈现。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    本出版项目得到阿拉伯—德国青年科学与人文学院（AGYA）的支持，该学院由德国联邦教育与研究部（BMBF）第 01DL20003 号拨款资助；本书出版亦部分由柏林自由大学（Freie Universität Berlin）开放获取专著与文集基金资助。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    译名说明：本译本中的国名、机构名与媒体名称尽可能采用通行中文译名，并在首次出现或必要处保留原文（拉丁字母转写），以便读者对照查阅；参考文献按学术惯例保留原文。原书中的框架、图 1 至图 5、表 1 及章首导语等均予以保留；书中所有示意图均由译者以 CeTZ 重绘为中文版，图号与原书一致。原书索引所列页码为原书页码，置于书末供检索参考。
  ]
]

#let toc-page() = {
  set page(numbering: "i", header: none)
  counter(page).update(1)
  block(above: 0.5cm, below: 1.0em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.35em)
    #line(length: 100%, stroke: 1.6pt + c-main)
  ]
  outline(title: none, depth: 2, indent: 1.4em)
}
