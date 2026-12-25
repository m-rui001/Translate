// ============================================================
//  《揭示太平洋的过去：大洋洲考古学史》中文译本
//  Uncovering Pacific Pasts: Histories of Archaeology in Oceania
//  ed. Hilary Howes, Tristen Jones, Matthew Spriggs
//  ANU Press, Pacific Series, 2022 (CC BY-NC-ND 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#1c3f4a")
#let c-main-d = rgb("#102830")
#let c-accent = rgb("#a85a2a")
#let c-accent-l = rgb("#fbf1e7")
#let c-teal = rgb("#2f6d63")
#let c-sand = rgb("#f6f1e7")
#let c-soft = rgb("#e8f0f0")
#let c-line = rgb("#b9c7c9")
#let c-ink = luma(20)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "揭示太平洋的过去：大洋洲考古学史",
    author: ("希拉里·豪斯", "特里斯坦·琼斯", "马修·斯普里格斯", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.1cm, right: 2.45cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[揭示太平洋的过去　·　豪斯、琼斯、斯普里格斯 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级：编（Part）——居中扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0pt, below: 1.1em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
      #v(5.4cm)
  #align(center)[
  #text(size: 16.5pt, fill: c-main-d, it.body)
  ]
    ]
  }
  // 二级：章
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(above: 1.35cm, below: 0.85em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.55em)
      #text(size: 17pt, fill: c-main-d, it.body)
      #v(0.45em)
      #line(length: 24%, stroke: 1.3pt + c-accent)
    ]
  }
  // 三级：节
  show heading.where(level: 3): it => block(above: 1.3em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 13.2pt, fill: c-main-d, it.body)
    #v(0.18em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 四级：小节
  show heading.where(level: 4): it => block(above: 1.05em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 11.4pt, fill: c-main, it.body)
  ]

  // 目录条目样式
  show outline.entry.where(level: 1): it => {
    v(0.55em, weak: true)
    text(size: 10.8pt, weight: "bold", fill: c-main-d, it)
  }
  show outline.entry.where(level: 2): it => {
    pad(left: 1.1em, text(size: 9.8pt, it))
  }

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.35em)
  show enum: set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.35em)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.66em, spacing: 0.32em)
  body
}

// ---------------- 标题辅助 ----------------
#let part(title, en: none) = {
  heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
  if en != none {
    align(center, block(above: 0.2em, width: 88%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
      #text(size: 10pt, fill: luma(95), style: "italic", font: ("Times New Roman", "Noto Serif SC"), en)
    ])
  }
}

#let chstart(n, title, authors, en: none) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true, [第 #n 章　#title])
  if en != none {
    align(center, block(above: 0.15em, below: 0.15em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
      #text(size: 10pt, fill: luma(95), style: "italic", font: "Times New Roman", en)
    ])
  }
  align(center, block(above: 0.2em, below: 0.85em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.64em)
    #text(size: 11.2pt, fill: luma(55), authors)
  ])
}

#let sec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 4, numbering: none, outlined: true, bookmarked: true, title)
#let frontsec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)

// 编号条目（用于参展机构等）
#let numitem(n, body) = block(above: 0.45em, below: 0.45em, width: 100%)[
  #grid(columns: (1.7em, 1fr), column-gutter: 0.25em, align: (right + top, left + top),
    text(weight: "bold", fill: c-main-d)[#n.], body)
]

// 缩略语条目
#let abbr(short, long) = block(above: 0.32em, below: 0.32em, width: 100%)[
  #grid(columns: (5.2em, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
    text(weight: "bold", fill: c-main-d)[#short], long)
]

// 撰稿人条目
#let contr(name, bio) = block(above: 0.45em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #text(weight: "bold", fill: c-main-d)[#name]　#bio
]

// 索引条目
#let idxentry(body) = par(first-line-indent: 0pt, hanging-indent: 0.8em, leading: 0.68em, spacing: 0.28em, body)

// 章首题引
#let epigraph(body, source: none) = block(width: 88%, above: 0.35em, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.4em)
  #set text(size: 9.5pt, fill: luma(65))
  #body
  #if source != none { parbreak(); align(right)[— #source] }
]

// 正文引文块
#let quote-block(body, attribution: none) = block(
  width: 100%, above: 0.55em, below: 0.78em,
  inset: (left: 1.1em, right: 0.5em),
  stroke: (left: 2pt + c-line),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.45em)
  #set text(size: 9.7pt, fill: luma(35))
  #body
  #if attribution != none { parbreak(); align(right, text(size: 9.2pt)[— #attribution]) }
]

// ---------------- 图片 / 图注 ----------------
#let fitimg(src, width: 88%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

#let figimg(num, cap, img, source: none, width: 88%, height: none, above: 0.8em, below: 0.85em) = block(
  width: 100%, breakable: false, above: above, below: below,
)[
  #figure(
    block(width: 100%, breakable: false)[
      #align(center, box(width: width, {
        if height != none {
          image(img, width: 100%, height: height, fit: "contain")
        } else {
          fitimg(img, width: 100%)
        }
      }))
    ],
    caption: [
      #text(weight: "bold", fill: c-main-d)[图 #num]　#cap
    ],
    kind: image,
    numbering: none,
    supplement: none,
    gap: 0.34em,
    outlined: true,
  )
  #if source != none {
    align(center, block(width: 88%, above: 0.15em)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
      #set text(size: 8.2pt, fill: luma(105), font: ("Times New Roman", "Noto Serif SC"))
      #source
    ])
  }
]

// 无图题注（用于图内已有编号或组合图）
#let figcap(num, cap, source: none) = align(center, block(width: 88%, above: 0.35em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.0pt)
  #text(weight: "bold", fill: c-main-d)[图 #num]　#cap
  #if source != none { parbreak(); text(size: 8.2pt, fill: luma(105))[#source] }
])

// ---------------- 参考文献 ----------------
#let refs(body) = block(above: 0.55em, below: 0.65em, width: 100%)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.45em, justify: true, leading: 0.72em, spacing: 0.6em)
  #set text(size: 9.3pt)
  #body
]
#let refentry(body) = par(first-line-indent: 0pt, hanging-indent: 1.45em, body)

// ---------------- 列表辅助 ----------------
#let blist(..args) = list(..args)
#let nlist(..args) = enum(..args)

// ---------------- 封面 / 扉页 / 版权 ----------------
#let cover-page() = page(margin: 0pt, numbering: none, header: none, footer: none, paper: "a4")[
  #block(width: 100%, height: 7.0cm, fill: c-main-d)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #align(center + horizon)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 8.6pt, fill: rgb("#e8d5c0"), tracking: 0.14em)[ANU PRESS　·　PACIFIC SERIES　太平洋丛书]
      #v(0.9cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 36pt, weight: "bold", fill: rgb("#fbf6ef"))[揭示太平洋的过去]
      #v(0.38cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 16pt, fill: rgb("#f0dfcc"))[大洋洲考古学史]
    ]
  ]
  #block(width: 100%, height: 12.2cm, clip: true, fill: c-sand)[
    #align(center + horizon, box(width: 90%, clip: true, image("figures/fig22_2.jpg", width: 100%)))
  ]
  #block(width: 100%, height: 9.6cm, fill: rgb("#17323b"))[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #align(center + horizon)[
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 13pt, fill: rgb("#f3e6d8"))[希拉里·豪斯　特里斯坦·琼斯　马修·斯普里格斯　编]
      #v(0.32cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 12pt, fill: rgb("#dcc7ae"))[坟头草　译]
      #v(1.05cm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 8.8pt, fill: rgb("#c4b09a"))[UNCOVERING PACIFIC PASTS: HISTORIES OF ARCHAEOLOGY IN OCEANIA]
      #v(0.28cm)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 8.4pt, fill: rgb("#c4b09a"), tracking: 0.1em)[ANU PRESS　2022]
    ]
  ]
]

#let title-page() = page(margin: 0pt, numbering: none, header: none, footer: none, paper: "a4")[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #v(5.0cm)
    #text(font: ("Noto Serif SC", "Times New Roman"), size: 25pt, weight: "bold", fill: c-main)[揭示太平洋的过去]
    #v(0.65cm)
    #text(font: ("Noto Serif SC", "Times New Roman"), size: 15pt, fill: luma(50))[大洋洲考古学史]
    #v(2.2cm)
    #text(font: ("Noto Serif SC", "Times New Roman"), size: 12.5pt)[希拉里·豪斯　特里斯坦·琼斯　马修·斯普里格斯　编]
    #v(0.4cm)
    #text(font: ("Noto Serif SC", "Times New Roman"), size: 11pt, fill: luma(60))[坟头草　译]
    #v(2.4cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 9.5pt, fill: luma(75), tracking: 0.12em)[ANU PRESS　·　PACIFIC SERIES]
    #v(0.4cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, fill: luma(105), style: "italic")[Uncovering Pacific Pasts: Histories of Archaeology in Oceania]
  ]
]

#let copyright-page() = page(numbering: "i")[
  #v(1.2cm)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
  #set text(size: 8.8pt, fill: luma(45), font: ("Times New Roman", "Noto Serif SC"))
  #text(weight: "bold", size: 9.8pt)[揭示太平洋的过去：大洋洲考古学史]

  原著：Hilary Howes, Tristen Jones and Matthew Spriggs (eds), *Uncovering Pacific Pasts: Histories of Archaeology in Oceania*. Canberra: ANU Press (Pacific Series), 2022.

  Published by ANU Press, The Australian National University, Canberra ACT 2600, Australia. Available to download for free at press.anu.edu.au.

  © 2022 ANU Press. 本译本依据知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（CC BY-NC-ND 4.0，creativecommons.org/licenses/by-nc-nd/4.0/legalcode）译出。

  ISBN（印刷版）：9781760464868；ISBN（在线版）：9781760464875；DOI：10.22459/UPP.2021。

  封面设计参考原书版式；中文版封面采用原书图 22.2（“朗戈朗戈木板”，拉帕努伊/复活节岛）。

  中文译本由坟头草翻译、整理并排版，仅供学术研究与学习交流之用；原著权利归原作者与 ANU Press 所有。译文如有疏漏，敬请读者指正。
]

#let toc-page() = {
  page(numbering: "i")[
    #set par(first-line-indent: 0pt)
    #v(0.6cm)
    #align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold", fill: c-main-d)[目　录])
    #v(0.7cm)
    #outline(title: none, depth: 2, indent: 0pt)
  ]
}

#let figs-page() = {
  set page(numbering: "i")
  frontsec[插图目录]
  outline(title: none, target: figure.where(kind: image), depth: 1)
}
