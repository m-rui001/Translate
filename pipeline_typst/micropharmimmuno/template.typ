// ============================================================
//  《临床前学生的微生物学、药理学与免疫学》中文译本
//  Microbiology, Pharmacology, and Immunology for Pre-Clinical Students
//  Jennifer L. Cleveland, Andrew P. Binks, Renée J. LeClair
//  Virginia Tech Publishing, 2025（CC BY 4.0）
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 配色（深青 + 青绿 + 琥珀）
#let c-main = rgb("#1c4e63")
#let c-main-d = rgb("#123746")
#let c-accent = rgb("#2b8a78")
#let c-accent-l = rgb("#eaf5f2")
#let c-amber = rgb("#b46a1c")
#let c-amber-l = rgb("#fbf4e8")
#let c-soft = rgb("#eaf1f5")
#let c-soft2 = rgb("#f6f9fb")
#let c-line = rgb("#b9cfd9")
#let c-ink = luma(24)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.0cm, top: 2.15cm, bottom: 1.95cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[临床前学生的微生物学、药理学与免疫学　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 附录 / 前置部分
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.7cm, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #line(length: 100%, stroke: 2.2pt + c-main)
      #v(0.55em)
      #text(size: 21.5pt, fill: c-main-d, it.body)
      #v(0.4em)
      #line(length: 26%, stroke: 1.1pt + c-accent)
    ]
  }
  // 二级标题：节（如 3.1）
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 14.2pt, fill: c-main-d, it.body)
    #v(0.2em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 12.1pt, fill: c-main, it.body)
  ]
  // 四级标题：更小节
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.8em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 11pt, fill: c-accent, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 9pt)
  body
}

// 章标题（中文标题进目录/书签；英文副题不进目录）
#let chopen(cn, en) = {
  heading(level: 1, outlined: true, bookmarked: true, cn)
  block(above: 0em, below: 1.15em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10.6pt, font: "Times New Roman", style: "italic", fill: luma(95), en)
  ]
}
#let frontopen(cn, en) = {
  heading(level: 1, outlined: true, bookmarked: true, cn)
  block(above: 0em, below: 1.1em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10.6pt, font: "Times New Roman", style: "italic", fill: luma(95), en)
  ]
}

// 章末辅助小标题（不进目录，但进书签）
#let endsection(t) = heading(level: 2, outlined: false, bookmarked: true, t)

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.2pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（已紧边界裁剪）
#let figimg(num, cap, src, width: 82%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: 100%, align(center, image(src, width: width))))
  #v(0.32em)
  #figcap(num, cap)
]

// CeTZ / 矢量重绘插图
#let figcetz(num, cap, body, width: 88%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #let orig = (
    "2.74": "figures/2.74.jpg",
    "2.95": "figures/2.95.png",
  )
  #align(center, box(width: width, align(center, if num in orig { image(orig.at(num), width: 100%) } else { body })))
  #v(0.34em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let tstroke = (x, y) => (
  top: if y == 0 { 0.9pt + c-main } else { 0.35pt + luma(205) },
  bottom: if y == 0 { 0.65pt + c-main } else { 0.35pt + luma(208) },
  left: none, right: none,
)
#let tstroke-full = (x, y) => (
  top: if y == 0 { 0.9pt + c-main } else { 0.35pt + luma(208) },
  bottom: if y == 0 { 0.65pt + c-main } else { 0.35pt + luma(208) },
  left: if x == 0 { 0.5pt + luma(190) } else { 0.3pt + luma(220) },
  right: if x == 0 { 0.5pt + luma(190) } else { 0.3pt + luma(220) },
)

// 表题
#let tabcap(num, cap) = align(center)[
  #block(width: 92%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
  ]
]

// 表格块（可跨页；表头由 table.header 重复）
#let tabwrap(body, above: 0.95em, below: 0.95em) = block(
  width: 100%, breakable: true, above: above, below: below,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
]

// 表格单元格文字
#let tcell(body, size: 8.3pt, head: false) = [#set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.25em)
  #set text(size: size, weight: if head { "bold" } else { "regular" }, fill: if head { c-main-d } else { c-ink })
  #body]

// ---------------- 小结框 / 提示框 ----------------
#let summarybox(body) = block(
  width: 100%, breakable: true, above: 1.0em, below: 1.0em,
  fill: c-soft2, stroke: 0.8pt + c-line,
  inset: (left: 14pt, right: 14pt, top: 11pt, bottom: 11pt), radius: 2pt,
)[
  #set par(first-line-indent: (amount: 2em, all: true), justify: true, leading: 0.82em, spacing: 0.7em)
  #set text(size: 9.7pt)
  #body
]
#let boxheading(body) = block(above: 0.1em, below: 0.8em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
  #text(size: 13pt, weight: "bold", fill: c-main-d, body)
  #v(0.18em)
  #line(length: 100%, stroke: 0.6pt + c-line)
]
#let boxsub(body) = block(above: 0.75em, below: 0.3em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  #text(size: 10.8pt, weight: "bold", fill: c-main, body)
]

#let notebox(body) = block(
  width: 100%, breakable: true, above: 0.9em, below: 0.9em,
  fill: c-accent-l, stroke: (left: 2.4pt + c-accent),
  inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
  #set text(size: 9.4pt)
  #body
]

// ---------------- 列表（grid 两列） ----------------
#let glist(items, ordered: false, size: 9.8pt) = block(width: 100%, above: 0.55em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #grid(
    columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.32em,
    align: (right + top, left + top),
    ..items.enumerate().map(((i, it)) => (
      text(size: size, fill: c-main-d, weight: if ordered { "bold" } else { "regular" })[#if ordered [#(i + 1).] else [•]],
      text(size: size, it),
    )).flatten()
  )
]

// ---------------- 章末：图像说明 / 图片出处 / 参考文献 ----------------
#let descitem(num, body) = block(width: 100%, above: 0.34em, below: 0.34em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.73em)
  #set text(size: 9.1pt)
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, align: (left + top, left + top),
    text(weight: "bold", fill: c-main-d)[图 #num],
    body
  )
]
#let frefitem(num, body) = block(width: 100%, above: 0.24em, below: 0.24em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.0pt)
  #text(weight: "bold", fill: c-main-d)[图 #num：]#body
]
#let refitem(n, body) = block(width: 100%, above: 1.0em, below: 0.9em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.82em)
  #set text(size: 8.2pt)
  #grid(columns: (1.9em, 1fr), column-gutter: 0.35em, align: (right + top, left + top),
    text(fill: c-main-d)[#n.],
    body
  )
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f2f7f8"), stroke: none))
  #place(top + left, rect(width: 100%, height: 11.6cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.42cm, fill: c-accent, stroke: none))
  // 装饰性菌落/细胞图案
  #place(top + left, dx: 14.0cm, dy: 2.1cm, box(width: 4.6cm, height: 4.0cm)[
    #grid(columns: (1.35cm, 1.35cm, 1.35cm), rows: (1.35cm, 1.35cm, 1.35cm), gutter: 0.14cm,
      circle(radius: 0.5cm, fill: rgb("#2b8a78"), stroke: none),
      rect(width: 1.0cm, height: 1.0cm, radius: 0.5cm, fill: rgb("#8fc9bd"), stroke: none),
      circle(radius: 0.42cm, fill: rgb("#f2b872"), stroke: none),
      rect(width: 1.0cm, height: 1.0cm, radius: 0.5cm, fill: rgb("#f2b872"), stroke: none),
      circle(radius: 0.5cm, fill: rgb("#8fc9bd"), stroke: none),
      rect(width: 1.0cm, height: 1.0cm, radius: 0.5cm, fill: rgb("#2b8a78"), stroke: none),
      circle(radius: 0.42cm, fill: rgb("#8fc9bd"), stroke: none),
      rect(width: 1.0cm, height: 1.0cm, radius: 0.5cm, fill: rgb("#f2b872"), stroke: none),
      circle(radius: 0.5cm, fill: rgb("#2b8a78"), stroke: none),
    )
  ])
  #place(top + left, dx: 1.85cm, dy: 1.55cm, box(width: 12cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #text(size: 8.6pt, fill: rgb("#cfe3e9"), font: "Times New Roman")[
      VIRGINIA TECH PUBLISHING　·　OPEN TEXTBOOK
    ]
  ])
  #place(top + left, dx: 1.85cm, dy: 3.4cm, box(width: 14.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 15pt, fill: rgb("#cfe3e9"))[临床前学生的]
    #v(0.42em)
    #text(size: 29pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[
      微生物学、药理学与免疫学
    ]
    #v(0.7em)
    #text(size: 12.5pt, fill: rgb("#d6e9ee"), font: "Times New Roman", style: "italic")[
      Microbiology, Pharmacology, and Immunology for Pre-Clinical Students
    ]
    #v(0.75em)
    #line(length: 24%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.85cm, dy: 13.1cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 13pt, weight: "bold", fill: c-main-d)[珍妮弗·L·克利夫兰　安德鲁·P·宾克斯　勒妮·J·勒克莱尔　著]
    #v(0.3em)
    #text(size: 9.2pt, fill: luma(85), font: "Times New Roman")[
      Jennifer L. Cleveland · Andrew P. Binks · Renée J. LeClair
    ]
    #v(1.0em)
    #text(size: 12.5pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(top + left, dx: 1.85cm, dy: 20.1cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 8.8pt, fill: luma(95))[
      弗吉尼亚理工大学出版社（Virginia Tech Publishing）2025 年版中文全译本\
      原作以 CC BY 4.0 许可发布；本译本依同一许可发布，署名原作者与译者\
      DOI: https://doi.org/10.21061/micropharmimmuno
    ]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.2cm)
  #align(center)[
    #text(size: 14pt, fill: luma(75))[临床前学生的]
    #v(0.35em)
    #text(size: 25pt, weight: "bold", fill: c-main-d)[微生物学、药理学与免疫学]
    #v(0.65em)
    #text(size: 11.8pt, font: "Times New Roman", style: "italic", fill: luma(60))[
      Microbiology, Pharmacology, and Immunology for Pre-Clinical Students
    ]
    #v(1.5em)
    #text(size: 12pt)[珍妮弗·L·克利夫兰（Jennifer L. Cleveland）　著]
    #v(0.3em)
    #text(size: 12pt)[安德鲁·P·宾克斯（Andrew P. Binks）　著]
    #v(0.3em)
    #text(size: 12pt)[勒妮·J·勒克莱尔（Renée J. LeClair）　著]
    #v(0.55em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 9.4pt, fill: luma(55))[
        本书是一部经同行评议的开放获取教材，旨在填补本科医学教育（UME）的空白，支持医学院临床前阶段的免疫学、微生物学、系统感染与药物治疗总论教学。内容对标美国执业医师资格考试（USMLE®），改编自久负盛名的 OpenStax 微生物学教材。与传统的按学科编排的教材不同，本书依据课程结构组织内容，以促进综合、跨学科的知识传递。全书共 9 章及 2 个附录，配有大量显微照片、示意图、病例联系表格与章末小结，便于学生在整合式课程中快速查阅与复习。
      ]
    ]
  ]
  #v(0.9cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.6pt, fill: luma(72))[
        原作信息：Cleveland, Jennifer L., Binks, Andrew P., and LeClair, Renée J. (2025). *Microbiology, Pharmacology, and Immunology for Pre-Clinical Students*. Roanoke: Virginia Tech Carilion School of Medicine. \
        DOI: https://doi.org/10.21061/micropharmimmuno　·　ISBN: 978-1-962841-05-4（Pressbooks）\
        URI: https://hdl.handle.net/10919/118480\
        原作许可：Creative Commons Attribution 4.0 International（CC BY 4.0）。封面图片：Luna Girolamini 等，Wikimedia Commons（CC BY 4.0）。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #v(1.2cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权与许可]
  #v(0.45em)
  #text(size: 9.2pt)[
    © Jennifer L. Cleveland, Andrew P. Binks, and Renée J. LeClair, 2025. *Microbiology, Pharmacology, and Immunology for Pre-Clinical Students* 依 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可发布，另有注明者除外。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    您可以自由地以任何媒介或格式复制、分发本材料，并对其进行混合、转换和再创作，用于任何目的，只要您遵守许可条款：*署名*——给予适当署名、提供许可链接，并说明是否作出了修改；您可以以任何合理方式署名，但不得以暗示许可人认可您或您的使用的方式署名。许可全文见 https://creativecommons.org/licenses/by/4.0/。
  ]
  #v(0.55em)
  #text(size: 8.8pt, fill: luma(65))[
    原作改编说明：本书基础内容来自 Nina Parker 等人的 *OpenStax Microbiology*（CC BY 4.0），其中许多内容经过改写与重新组织。本书的插图、引文等部分组件可能不受上述许可覆盖；每章末均列出来源与许可信息，再分发前请查阅各章参考文献或 OpenStax 原始材料。
  ]
  #v(0.8em)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[出版与引用]
  #v(0.4em)
  #text(size: 9.2pt)[
    建议引用：Cleveland, Jennifer L., Binks, Andrew P., and LeClair, Renée J. (2025). *Microbiology, Pharmacology, and Immunology for Pre-Clinical Students*. Roanoke: Virginia Tech Carilion School of Medicine. https://doi.org/10.21061/micropharmimmuno。中文译本建议引用：克利夫兰、宾克斯、勒克莱尔：《临床前学生的微生物学、药理学与免疫学》，坟头草译，2026。
  ]
  #v(0.4em)
  #text(size: 9.2pt)[
    出版者：本书由弗吉尼亚理工卡里利恩医学院（Virginia Tech Carilion School of Medicine）与开放教育计划（Open Education Initiative）及弗吉尼亚理工大学出版社（Virginia Tech Publishing）合作出版。地址：https://publishing.vt.edu　·　邮箱：publishing\@vt.edu。
  ]
  #v(0.4em)
  #text(size: 9.2pt)[
    同行评议：本书经过单匿名同行评议与学生评议。无障碍声明：弗吉尼亚理工致力于依照《1990 年美国残疾人法》使其出版物便于获取；原版 PDF 的文本、图像与链接均带有结构化标签和替代文本，以便机器读取。
  ]
  #v(0.4em)
  #text(size: 9.2pt)[
    国际标准书号：ISBN 978-1-962841-05-4（Pressbooks）。URI：https://hdl.handle.net/10919/118480。DOI：https://doi.org/10.21061/micropharmimmuno。
  ]
  #v(0.4em)
  #text(size: 9.2pt)[
    插图说明：本书各图的具体来源与许可见各章末“图片出处”；部分关键示意图由译者以中文重绘。原书各图的替代文本（图像说明）见各章末“图像说明”。
  ]
]

#let toc-page() = {
  set page(numbering: "i", header: none)
  counter(page).update(1)
  show outline.entry.where(level: 1): set text(size: 11.2pt, weight: "bold", fill: c-main-d)
  show outline.entry.where(level: 2): set text(size: 10.1pt)
  block(above: 0.6cm, below: 1.1em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.35em)
    #line(length: 100%, stroke: 1.6pt + c-main)
  ]
  outline(title: none, depth: 2)
}

// ---------------- 行内辅助 ----------------
#let figrefnum(n) = text(weight: "bold", fill: c-main-d)[图 #n]
