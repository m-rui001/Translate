// ============================================================
//  《非洲高校图书馆》中文译本
//  Academic Libraries in Africa — edited by Maria Frahm-Arp
//  UJ Press / University of Johannesburg, 2023 (CC BY-NC 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#16304e")
#let c-main-d = rgb("#0e2038")
#let c-accent = rgb("#c96f2f")
#let c-accent-l = rgb("#fbf0e6")
#let c-teal = rgb("#2c6e63")
#let c-teal-l = rgb("#e9f2f0")
#let c-sand = rgb("#f7f3ec")
#let c-soft = rgb("#eaf0f6")
#let c-soft2 = rgb("#f5f8fb")
#let c-line = rgb("#b9c6d4")
#let c-ink = luma(22)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "非洲高校图书馆",
    author: ("玛丽亚·弗拉姆-阿尔普", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.1cm, right: 2.24cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[非洲高校图书馆　·　玛丽亚·弗拉姆-阿尔普 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)

  // 一级标题：章 / 导论 / 参考文献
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
#let chap-label(label, title) = heading(
  level: 1, numbering: none, outlined: true, bookmarked: true,
  heading(label: label, [第 #label 章　#title]),
)
#let h1(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let sec(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsec(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)

// 章首副标题（不进目录）
#let subtitle(body) = block(above: 0.2em, below: 0.6em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(size: 12.6pt, fill: luma(55), body)
]

#let byline(body) = align(center, block(above: 0.2em, below: 0.15em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 11.2pt, fill: luma(60), body)
])

#let affil(body) = align(center, block(above: 0.1em, below: 0.9em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #text(size: 9.8pt, fill: luma(90), style: "italic", body)
])

// 摘要
#let abstract(body) = block(
  width: 100%, above: 0.55em, below: 1.1em,
  inset: (left: 0.9em, right: 0.3em),
  stroke: (left: 2.2pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.8pt, fill: luma(40))
  #body
]

#let keywords(body) = block(width: 100%, above: 0.15em, below: 1.25em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #set text(size: 9.6pt, fill: luma(50))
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
  #align(center, layout(size => {
    let natural = measure(body)
    let factor = calc.min(1.5, size.width * width / natural.width) * 100%
    scale(x: factor, y: factor, reflow: true, body)
  }))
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
#let refhead() = heading(level: 2, numbering: none, outlined: true, bookmarked: true, [参考文献])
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
  // 顶部深蓝底
  #place(top + left, rect(width: 100%, height: 100%, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.55cm, fill: c-accent, stroke: none))
  // 底部原封面放射纹样裁图（无文字部分）
  #place(bottom + center, dy: 0cm, image("figures/cover_art.png", width: 100%))
  #place(top + left, dx: 1.9cm, dy: 1.55cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.8pt, fill: rgb("#e3c9a4"), font: "Times New Roman")[
      ACADEMIC LIBRARIES IN AFRICA　·　UJ PRESS
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 4.0cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 44pt, weight: "bold", fill: white)[非洲高校图书馆]
    #v(0.55em)
    #text(size: 17pt, fill: rgb("#f0d9b8"), font: "Times New Roman")[Academic Libraries in Africa]
    #v(0.85em)
    #line(length: 24%, stroke: 1.5pt + rgb("#d98a48"))
  ])
  #place(top + left, dx: 1.9cm, dy: 10.4cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 13.5pt, weight: "bold", fill: white)[玛丽亚·弗拉姆-阿尔普　编]
    #v(0.3em)
    #text(size: 10pt, fill: rgb("#e7d2b4"), font: "Times New Roman")[Maria Frahm-Arp (Ed.)]
    #v(0.85em)
    #text(size: 12pt, fill: rgb("#f3c99a"), weight: "bold")[坟头草　译]
  ])
  #place(top + left, dx: 1.9cm, dy: 12.75cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #set text(size: 8.0pt, fill: rgb("#e9d9c0"))
    约翰内斯堡大学出版社（UJ Press）2023 年版中文全译本\
    原作以 CC BY-NC 4.0 许可发布；本译本依同一许可发布，署名原作者与译者
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.6cm)
  #align(center)[
    #text(size: 25pt, weight: "bold", fill: c-main-d)[非洲高校图书馆]
    #v(0.55em)
    #text(size: 13pt, font: "Times New Roman", style: "italic", fill: luma(60))[Academic Libraries in Africa]
    #v(1.6em)
    #text(size: 12pt)[玛丽亚·弗拉姆-阿尔普（Maria Frahm-Arp）　编]
    #v(0.45em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.1cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #text(size: 9.5pt, fill: luma(50))[
        在非洲的高校图书馆，联合国可持续发展目标（SDGs）与第四次工业革命（4IR）或许是图书馆员必须应对的两个最重要议题——唯有如此，才能为所在大学的教职员工与学生提供在二十一世纪蓬勃发展所需的支持。本书汇集非洲多国学者与图书馆员的实证研究与经验总结，考察高校图书馆如何回应阅读素养、信息获取、开放获取、数字媒体、新冠疫情后的在线教学等挑战，并展示第四次工业革命工具（尤其是人工智能与创客空间）如何帮助图书馆以创新方式推动可持续发展。全书共十三章，每章均附摘要、关键词与参考文献，是了解当代非洲高校图书馆实践与研究的重要读本。
      ]
    ]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 8.8pt, fill: luma(72))[
        原作信息：Frahm-Arp, Maria (ed.). (2023). *Academic Libraries in Africa*. Johannesburg: UJ Press, University of Johannesburg. https://doi.org/10.36615/9781776460533。\
        原作许可：Creative Commons Attribution-NonCommercial 4.0 International（CC BY-NC 4.0）。本译本依同一许可发布；各章版权归各章作者所有。\
        封面装饰取自原书封面插画（经裁切，仅保留图形部分），由本译本重新排版；书中示意图与统计图均以 CeTZ 重绘为中文版，图号与原书一致。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #v(0.9cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.5em)
  #text(size: 9.3pt)[
    © 2023 Maria Frahm-Arp（汇编）；各章 © 各章作者。*Academic Libraries in Africa* 由约翰内斯堡大学出版社（UJ Press, University of Johannesburg）出版，依 Creative Commons Attribution-NonCommercial 4.0 International License（CC BY-NC 4.0）许可发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.5em)
  #text(size: 9.3pt)[
    您可自由地以任何媒介或格式共享、复制、分发和传播本书文本，并可改编文本，但须适当署名，且不得将本书用于商业目的。许可见 https://creativecommons.org/licenses/by-nc/4.0/ 。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    原作出版者：南非约翰内斯堡，约翰内斯堡大学出版社（UJ Press），2023 年。DOI：10.36615/9781776460533。书号：ISBN 978-1-7764605-2-6（平装）；978-1-7764605-3-3（PDF）；978-1-7764605-4-0（EPUB）；978-1-7764605-5-7（XML）。本书出版前经严格双盲同行评审，评审意见均经考虑并在出版前落实。文字编辑：Alida Buckle；校对：Mike Leisegang；封面设计：Hester Roets，UJ 平面设计工作室；原书以 9/13pt Merriweather Light 排版。
  ]
  #v(0.55em)
  #text(size: 9.3pt, weight: "bold", fill: c-main-d)[关于本书]
  #v(0.3em)
  #text(size: 9.2pt)[
    本书考察非洲高校图书馆在第四次工业革命与联合国可持续发展目标背景下面临的挑战与机遇。全书由一篇导论与十二章专题研究组成，分别讨论：利用 Web 2.0 技术培养津巴布韦中学生的阅读习惯；尼日利亚四所高校研究生科研活动中的开放获取与图书馆角色；坦桑尼亚高校图书馆通过开放获取促进学术交流；斯里兰卡异步教学中以线上答疑时段增强师生互动；乌干达坎帕拉城市菜农的信息需求与高校图书馆的社区服务；尼日利亚公共图书馆振兴与可持续发展目标；图书馆在弥合普遍识字差距中的作用；津巴布韦高校图书馆数字媒体平台的内容策略；低资源环境下的离线互联网远程学习；新冠疫情期间图书馆与读者保持联系的新技术实践；高校图书馆与学生学业成绩的关系；以及信息通信技术技能对新冠疫情期间学生在线学习参与度的影响。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    译名说明：本译本中的国名、机构名与专有名称尽可能采用通行中文译名，并在首次出现或必要处保留原文（拉丁字母转写），以便读者对照查阅；参考文献按学术惯例保留原文。原书中各章的作者简介（脚注形式）置于对应章首页下方。图号、表号与原书一致；书中的示意图、流程图与统计图均由译者以 CeTZ 重绘为中文版，数据与图例与原图一致。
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
