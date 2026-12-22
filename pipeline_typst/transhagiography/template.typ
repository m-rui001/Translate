// ============================================================
//  《中世纪圣徒传记中的跨性别与性别酷儿主体》中文译本
//  Trans and Genderqueer Subjects in Medieval Hagiography
//  ed. Alicia Spencer-Hall & Blake Gutt
//  Amsterdam University Press, 2021 (CC BY-NC-ND 4.0)
//  中文翻译：坟头草
// ============================================================

// ---------------- 配色 ----------------
#let c-main = rgb("#2e2440")
#let c-main-d = rgb("#1c1529")
#let c-accent = rgb("#a4476b")
#let c-accent-l = rgb("#f8eef2")
#let c-teal = rgb("#2c6e63")
#let c-sand = rgb("#f6f2f0")
#let c-soft = rgb("#efeaf3")
#let c-soft2 = rgb("#f7f4f9")
#let c-line = rgb("#c4b9ce")
#let c-ink = luma(22)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "中世纪圣徒传记中的跨性别与性别酷儿主体",
    author: ("阿莉西亚·斯宾塞-霍尔", "布莱克·古特", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[中世纪圣徒传记中的跨性别与性别酷儿主体　·　斯宾塞-霍尔、古特 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  // 一级标题：章 / 导论 / 尾声 / 附录 / 索引
  show heading.where(level: 1): it => {
    if it.body == [循迹而行] or it.body == [边缘视角] or it.body == [文类、性别与跨文本性] {
      block(above: 0.1em, below: 0.1em, width: 100%)[
        #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
        #align(center, text(size: 22pt, weight: "bold", fill: c-main-d, it.body))
      ]
    } else {
      pagebreak(weak: true)
      block(above: 1.8cm, below: 1.25em, width: 100%)[
        #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
        #line(length: 100%, stroke: 2.2pt + c-main)
        #v(0.62em)
        #text(size: 17.5pt, fill: c-main-d, it.body)
        #v(0.5em)
        #line(length: 26%, stroke: 1.3pt + c-accent)
      ]
    }
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.45em, below: 0.62em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 14.2pt, fill: c-main-d, it.body)
    #v(0.26em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题
  show heading.where(level: 3): it => block(above: 1.15em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 12.2pt, fill: c-main, it.body)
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
  show footnote.entry: set text(size: 8.5pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 9pt)
  body
}

// ---------------- 标题辅助 ----------------
#let chap(num, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  if num == none { title } else { [第 #num 章　#title] },
)
#let h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)

// 章首副标题（不进目录）
#let subtitle(body) = block(above: 0.15em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(size: 12.4pt, fill: luma(55), body)
]

#let byline(body) = align(center, block(above: 0.3em, below: 0.25em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 11.0pt, fill: luma(60), body)
])

// 摘要
#let abstract(body) = block(
  width: 100%, above: 0.55em, below: 1.0em,
  inset: (left: 0.9em, right: 0.3em),
  stroke: (left: 2.2pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.8pt, fill: luma(40))
  #body
]

#let keywords(body) = block(width: 100%, above: 0.15em, below: 1.2em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #set text(size: 9.6pt, fill: luma(50))
  #body
]

// ---------------- 分编扉页 ----------------
#let divider(en, zh, sub) = page(numbering: none, header: none)[
  #v(4.6cm)
  #align(center)[
    #block(width: 86%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
      #line(length: 18%, stroke: 1.4pt + c-accent)
      #v(0.55em)
      #text(size: 9.6pt, fill: luma(120), font: "Times New Roman")[#en]
      #v(0.35em)
      #heading(level: 1, numbering: none, outlined: true, bookmarked: true)[#zh] <divider>
      #v(0.35em)
      #text(size: 11.4pt, fill: luma(65))[#sub]
      #v(0.75em)
      #line(length: 18%, stroke: 1.4pt + c-accent)
    ]
  ]
]

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]
#let figimg(num, cap, src, width: 72%, credit: none, above: 1.0em) = block(width: 100%, breakable: false, above: above, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.4em)
  #figcap(num, cap)
  #if credit != none {
    v(0.18em)
    align(center)[
      #block(width: 86%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.7em)
        #text(size: 8.2pt, fill: luma(95))[#credit]
      ]
    ]
  }
]

// ---------------- 参考文献列表 ----------------
#let refhead() = heading(level: 2, numbering: none, outlined: true, bookmarked: true, [参考文献])
#let refs-list(..items) = block(width: 100%, above: 0.45em, below: 1.0em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: false, leading: 0.74em, spacing: 0.52em)
  #set text(size: 9.2pt)
  #for (i, it) in items.pos().enumerate() {
    if i > 0 { parbreak() }
    it
  }
]

// ---------------- 索引条目 ----------------
#let idx(term, pages) = block(width: 100%, above: 0.15em, below: 0.28em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #set text(size: 8.3pt)
  #term #h(0.35em) #text(fill: luma(70))[#pages]
]
#let idxsub(term, pages) = block(width: 100%, above: 0.1em, below: 0.2em, inset: (left: 1.0em))[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #set text(size: 8.3pt)
  #term #h(0.35em) #text(fill: luma(70))[#pages]
]

// ---------------- 封面 / 扉页 / 版权 / 目录 / 图目 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.42cm, fill: c-accent, stroke: none))
  #place(top + center, dy: 1.05cm, box(width: 16.4cm)[
    #align(center)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #text(size: 8.4pt, fill: rgb("#d8bfd0"), tracking: 0.12em)[HAGIOGRAPHY BEYOND TRADITION　·　圣徒传记：超越传统]
    ]
  ])
  #place(top + center, dy: 1.75cm, box(width: 11.0cm, clip: true)[
    #image("figures/cover_art.png", width: 100%)
  ])
  #place(top + center, dy: 12.6cm, box(width: 15.6cm)[
    #align(center)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #text(size: 27pt, weight: "bold", fill: white)[中世纪圣徒传记中的]
      #v(0.25em)
      #text(size: 27pt, weight: "bold", fill: white)[跨性别与性别酷儿主体]
      #v(0.55em)
      #text(size: 12.4pt, fill: rgb("#e7d3df"), font: "Times New Roman", style: "italic")[Trans and Genderqueer Subjects in Medieval Hagiography]
      #v(0.8em)
      #line(length: 22%, stroke: 1.4pt + rgb("#c987a8"))
      #v(0.8em)
      #text(size: 12.6pt, fill: white)[阿莉西亚·斯宾塞-霍尔　布莱克·古特　编]
      #v(0.3em)
      #text(size: 9.4pt, fill: rgb("#e7d3df"), font: "Times New Roman")[Alicia Spencer-Hall and Blake Gutt (eds.)]
      #v(0.75em)
      #text(size: 11.6pt, fill: rgb("#efc6d8"), weight: "bold")[坟头草　译]
    ]
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.3cm, box(width: 16.4cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.52em)
    #set text(size: 8.2pt, fill: rgb("#ddc9d6"))
    阿姆斯特丹大学出版社（Amsterdam University Press）2021 年版中文全译本\
    原作以 CC BY-NC-ND 4.0 许可开放获取；本译本依同一许可发布，署名原作者与译者
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.5cm)
  #align(center)[
    #text(size: 8.6pt, fill: luma(110), tracking: 0.1em)[HAGIOGRAPHY BEYOND TRADITION　·　圣徒传记：超越传统]
    #v(1.0em)
    #text(size: 24pt, weight: "bold", fill: c-main-d)[中世纪圣徒传记中的]
    #v(0.2em)
    #text(size: 24pt, weight: "bold", fill: c-main-d)[跨性别与性别酷儿主体]
    #v(0.65em)
    #text(size: 12.6pt, font: "Times New Roman", style: "italic", fill: luma(60))[Trans and Genderqueer Subjects in Medieval Hagiography]
    #v(1.5em)
    #text(size: 11.6pt)[阿莉西亚·斯宾塞-霍尔　布莱克·古特　编]
    #v(0.4em)
    #text(size: 10.8pt)[坟头草　译]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #text(size: 9.4pt, fill: luma(50))[
        圣徒传记书写了无数跨越性别边界的人：被当作修士接纳、最终以女性身份死去的约瑟夫；借由圣女形象宣讲神学的卡普格雷夫；肉身与灵魂皆逾越二元框架的基督；以及墓葬、手稿与圣徒传中那些难以归类的身体。本书汇集十篇专题论文与一份面向研究与公共讨论的跨性别术语指南，重新追问：中世纪的人如何理解、实践并想象超越二元性别的神圣生命？当代跨性别与性别酷儿理论又能从中读出怎样的过去与未来？
      ]
    ]
  ]
  #v(0.95cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 8.7pt, fill: luma(72))[
        原作信息：Spencer-Hall, Alicia, and Blake Gutt (eds). *Trans and Genderqueer Subjects in Medieval Hagiography*. Amsterdam: Amsterdam University Press, 2021 (Hagiography Beyond Tradition). DOI: 10.5117/9789462988248。\
        原作许可：Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0）。本译本依同一许可发布；各章版权归各章作者所有。封面插画为 Jonah Coman 的 “We have always been here”，取自原书封面（经裁切，仅保留图形部分）。书中图像均取自原书，经紧边界裁切并配中文图注，图号与原书一致。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #v(0.8cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.5em)
  #text(size: 9.2pt)[
    © Alicia Spencer-Hall & Blake Gutt / Amsterdam University Press B.V., Amsterdam 2021。*Trans and Genderqueer Subjects in Medieval Hagiography* 由阿姆斯特丹大学出版社出版，为 “Hagiography Beyond Tradition” 丛书之一，以开放获取方式依 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License（CC BY-NC-ND 4.0）发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.5em)
  #text(size: 9.2pt)[
    原书出版信息：ISBN 978 94 6298 824 8（纸本）；e-ISBN 978 90 4854 026 6（PDF）；DOI 10.5117/9789462988248；NUR 684。封面插画：“We have always been here”，作者 Jonah Coman；封面设计：Coördesign, Leiden；版式：Crius Group, Hulshout。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    您可自由分享、复制、分发和传播本书，但须适当署名，不得将本书用于商业目的，且不得对内容作改编。许可见 https://creativecommons.org/licenses/by-nc-nd/4.0/ 。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    中文译本说明：本译本据阿姆斯特丹大学出版社 2021 年英文版译出，译文力求忠实原文；专名与拉丁语、中世纪术语首次出现时附原文并加中文解说。书中各章脚注编号与原书一致，按章重新起算。参考文献保留原文著录格式，索引条目译为中文并按原文字母顺序排列，所注页码为英文原版页码。书末附录《跨性别与性别酷儿研究术语、语言与用法指南》由原编者编写，供译者与读者参考。
  ]
]

// 目录页
#let toc-page() = page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #v(0.2cm)
    #text(size: 18pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.6em)
    #line(length: 22%, stroke: 1.2pt + c-accent)
  ]
  #v(0.8em)
  #set text(size: 10.5pt)
  #outline(title: none, depth: 2)
]

// 图目
#let figlist-page(..items) = page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #v(0.2cm)
    #text(size: 18pt, weight: "bold", fill: c-main-d)[图　目]
    #v(0.6em)
    #line(length: 22%, stroke: 1.2pt + c-accent)
  ]
  #v(0.9em)
  #set text(size: 9.6pt)
  #grid(columns: (auto, 1fr, auto), column-gutter: 1.0em, row-gutter: 0.6em,
    ..items.pos().flatten()
  )
]

// 术语条目
#let entry(head, body) = block(above: 0.55em, below: 0.12em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.32em)
  #text(size: 9.6pt)[#text(weight: "bold", fill: c-main-d, head)　#body]
]
