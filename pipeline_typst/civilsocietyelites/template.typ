// ============================================================
//  《公民社会精英》中文译本
//  Civil Society Elites — edited by Håkan Johansson & Anna Meeuwisse
//  Palgrave Macmillan / Springer Nature, 2024 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-main = rgb("#1d3c5a")
#let c-main-d = rgb("#10263b")
#let c-accent = rgb("#b5652d")
#let c-line = rgb("#b9c6d4")
#let c-soft = rgb("#eaf0f6")
#let c-ink = luma(22)

#let book(body) = {
  set document(title: "公民社会精英：探索公民社会行动者的构成、再生产、整合与争夺", author: ("奥坎·约翰松", "安娜·米乌维瑟", "坟头草"))
  set page(
    paper: "a4",
    margin: (left: 2.1cm, right: 2.24cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1", number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[公民社会精英　·　奥坎·约翰松、安娜·米乌维瑟 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt, lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.6cm, below: 1.1em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.6em)
      #text(size: 17pt, fill: c-main-d, it.body)
      #v(0.45em)
      #line(length: 26%, stroke: 1.3pt + c-accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.58em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13.6pt, fill: c-main-d, it.body)
    #v(0.22em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 11.8pt, fill: c-main, it.body)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10.8pt, fill: rgb("#2c6e63"), it.body)
  ]
  show outline.entry.where(level: 1): it => {
    v(0.45em, weak: true)
    text(size: 10.8pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => pad(left: 1.4em, text(size: 9.5pt, it))
  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.5pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
  body
}

#let chap(num, title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, [第 #num 章　#title])
#let h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)
#let subtitle(body) = block(above: 0.2em, below: 0.5em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(size: 12.4pt, fill: luma(55), body)
]
#let byline(body) = align(center, block(above: 0.2em, below: 0.15em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 11.2pt, fill: luma(60), body)
])
#let affil(body) = align(center, block(above: 0.1em, below: 0.85em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 9.4pt, fill: luma(90), style: "italic", body)
])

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
#let th(body, size: 8.4pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.4pt) = text(size: size, body)
#let tabcap(num, cap) = align(center)[
  #block(width: 90%)[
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
  #text(size: 7.9pt, fill: luma(70), body)
]
#let refhead() = heading(level: 2, numbering: none, outlined: true, bookmarked: true, [参考文献])
#let refs-list(..items) = block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em, spacing: 0.48em)
  #set text(size: 9.0pt)
  #for (i, it) in items.pos().enumerate() {
    if i > 0 { parbreak() }
    it
  }
]

#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.55cm, fill: c-accent, stroke: none))
  // 抽象网络纹样：象征精英之间的交错联结
  #place(top + left, dx: 0cm, dy: 15.2cm, canvas(length: 21cm, {
    import "@preview/cetz:0.5.3": draw
    let pts = ((2,5),(5,3),(7,6),(10,4),(12.5,6.5),(15,4.2),(18,5),(4,1.2),(8,2),(12,2.2),(16,1.4),(19,2.4),(10,0.6),(6,0.3),(14,0.5))
    for (a,b) in ((0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(0,7),(1,8),(7,8),(8,9),(9,10),(10,11),(6,11),(12,8),(12,13),(13,14),(14,10),(2,8),(4,9),(13,11)) {
      draw.line(pts.at(a), pts.at(b), stroke: 0.7pt + rgb("#5d7f9e"))
    }
    for p in pts { draw.circle(p, radius: 0.11, fill: rgb("#d9a26a"), stroke: none) }
  }))
  #place(top + left, dx: 1.9cm, dy: 1.45cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.8pt, fill: rgb("#e3c9a4"), font: "Times New Roman")[
      PALGRAVE STUDIES IN THIRD SECTOR RESEARCH
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 3.6cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 36pt, weight: "bold", fill: white)[公民社会精英]
    #v(0.5em)
    #text(size: 13pt, fill: rgb("#f0d9b8"))[探索公民社会行动者的构成、再生产、整合与争夺]
    #v(0.7em)
    #text(size: 15pt, fill: rgb("#e7d2b4"), font: "Times New Roman")[Civil Society Elites]
    #v(0.3em)
    #line(length: 24%, stroke: 1.5pt + rgb("#d98a48"))
  ])
  #place(top + left, dx: 1.9cm, dy: 9.9cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 13.5pt, weight: "bold", fill: white)[奥坎·约翰松　安娜·米乌维瑟　编]
    #v(0.3em)
    #text(size: 10pt, fill: rgb("#e7d2b4"), font: "Times New Roman")[Håkan Johansson · Anna Meeuwisse (Eds.)]
    #v(0.8em)
    #text(size: 12pt, fill: rgb("#f3c99a"), weight: "bold")[坟头草　译]
  ])
  #place(top + left, dx: 1.9cm, dy: 12.5cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #set text(size: 8.0pt, fill: rgb("#e9d9c0"))
    Palgrave Macmillan / Springer Nature 2024 年版中文全译本\
    原作以 CC BY 4.0 许可发布；本译本依同一许可发布，署名原作者与译者
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.5cm)
  #align(center)[
    #text(size: 24pt, weight: "bold", fill: c-main-d)[公民社会精英]
    #v(0.4em)
    #text(size: 13pt, fill: luma(55))[探索公民社会行动者的构成、再生产、整合与争夺]
    #v(0.8em)
    #text(size: 12pt, font: "Times New Roman", style: "italic", fill: luma(60))[Civil Society Elites: Exploring the Composition, Reproduction, Integration, and Contestation of Civil Society Actors at the Top]
    #v(1.3em)
    #text(size: 12pt)[奥坎·约翰松（Håkan Johansson）　安娜·米乌维瑟（Anna Meeuwisse）　编]
    #v(0.4em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #text(size: 9.3pt, fill: luma(50))[
        为什么少数公民社会组织及其领导者能够持续掌握权力与资源？本书首次系统提出“公民社会精英”概念，把精英研究与公民社会研究连接起来。全书分为四大议题——构成、再生产、整合与争夺——以丹麦、意大利、波兰、瑞典、英国、美国及欧盟层面的实证研究，考察公民社会组织领导者的社会出身、职业生涯、获奖与荣誉、跨部门流动、董事会交错网络，以及他们面临的来自内部与外部的挑战。本书适合社会学、政治学、公共管理与非营利组织研究领域的学者与学生阅读。
      ]
    ]
  ]
  #v(0.9cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 8.8pt, fill: luma(72))[
        原作信息：Johansson, Håkan & Meeuwisse, Anna (eds.). (2024). *Civil Society Elites: Exploring the Composition, Reproduction, Integration, and Contestation of Civil Society Actors at the Top*. Cham: Palgrave Macmillan. https://doi.org/10.1007/978-3-031-40150-3。\
        原作许可：Creative Commons Attribution 4.0 International（CC BY 4.0）。本译本依同一许可发布；各章版权归各章作者所有。书中示意图与统计图均以 CeTZ 重绘为中文版，图号与原书一致。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #v(0.8cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.45em)
  #text(size: 9.2pt)[
    © 2024 The Editor(s) and The Author(s)。*Civil Society Elites: Exploring the Composition, Reproduction, Integration, and Contestation of Civil Society Actors at the Top* 由 Palgrave Macmillan（Springer Nature Switzerland AG）出版，依 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可开放获取发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    您可自由地以任何媒介或格式共享、复制、分发和传播本书文本，并可改编文本，但须适当署名、提供许可链接并注明是否作出修改。许可见 https://creativecommons.org/licenses/by/4.0/ 。
  ]
  #v(0.5em)
  #text(size: 9.1pt)[
    原作出版者：瑞士 Cham，Palgrave Macmillan（Springer Nature Switzerland AG），2024 年。DOI：10.1007/978-3-031-40150-3。ISSN 2662-690X（印刷版）；ISSN 2662-6918（电子版）。ISBN 978-3-031-40149-7（印刷版）；ISBN 978-3-031-40150-3（电子书）。丛书：Palgrave Studies in Third Sector Research。
  ]
  #v(0.5em)
  #text(size: 9.2pt, weight: "bold", fill: c-main-d)[关于本书]
  #v(0.25em)
  #text(size: 9.1pt)[
    本书把“公民社会精英”作为一支与其他精英群体（如政治精英或经济精英）并列的精英群体加以理论探讨与实证分析，追问经选举产生的会长、受聘的首席执行官与富有的慈善家究竟是谁、来自何处，以及哪些因素解释了他们的权力与特权地位。全书由导论、十四章与附录组成，围绕公民社会精英的构成、再生产、整合与争夺四个主题展开，涵盖丹麦、意大利、波兰、瑞典、英国、美国、香港与欧盟层面的案例。
  ]
  #v(0.5em)
  #text(size: 9.1pt)[
    译名说明：本译本中的国名、机构名与专有名称尽可能采用通行中文译名，并在必要处保留原文；参考文献按学术惯例保留原文，以便读者对照查阅。图号、表号与原书一致；书中的示意图、流程图与统计图均由译者以 CeTZ 重绘为中文版，数据与图例与原图一致。
  ]
]

#let toc-page() = {
  set page(numbering: "i", header: none)
  counter(page).update(1)
  block(above: 0.4cm, below: 0.9em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.3em)
    #line(length: 100%, stroke: 1.6pt + c-main)
  ]
  outline(title: none, depth: 2, indent: 1.4em)
}
