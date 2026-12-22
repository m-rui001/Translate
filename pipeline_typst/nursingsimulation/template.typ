// ============================================================
//  《如何利用模拟提升护理胜任力？》中文译本
//  How Can we Use Simulation to Improve Competencies in Nursing?
//  Edited by Iben Akselbo & Ingvild Aune
//  Springer Cham, 2023 (CC BY 4.0)
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------------- 配色 ----------------
#let c-main = rgb("#13506b")
#let c-main-d = rgb("#0b3244")
#let c-accent = rgb("#2f8f83")
#let c-accent-l = rgb("#e8f3f1")
#let c-sky = rgb("#5b9bd5")
#let c-sand = rgb("#f7f4ee")
#let c-soft = rgb("#e6f0f4")
#let c-soft2 = rgb("#f3f8fa")
#let c-line = rgb("#b6cad4")
#let c-ink = luma(22)

// ---------------- 统一版式包装器 ----------------
#let book(body) = {
  set document(
    title: "如何利用模拟提升护理胜任力？",
    author: ("伊本·阿克塞尔博", "英格维尔德·奥内", "坟头草"),
  )
  set page(
    paper: "a4",
    margin: (left: 2.0cm, right: 1.9cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(125), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[如何利用模拟提升护理胜任力？　·　阿克塞尔博、奥内 编　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, overhang: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：章 / 前言 / 参考文献
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.6cm, below: 1.2em, width: 100%)[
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
    #text(size: 14.0pt, fill: c-main-d, it.body)
    #v(0.26em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 三级标题：小节
  show heading.where(level: 3): it => block(above: 1.15em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 12.0pt, fill: c-main, it.body)
  ]
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.95em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 10.9pt, fill: c-accent, it.body)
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

// 章首副标题（不进目录）
#let subtitle(body) = block(above: 0.2em, below: 0.6em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(size: 12.4pt, fill: luma(55), body)
]

#let byline(body) = block(above: 0.2em, below: 0.18em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
  #text(size: 10.8pt, fill: luma(40), body)
]

#let affil(body) = block(above: 0.1em, below: 0.9em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
  #text(size: 9.2pt, fill: luma(90), style: "italic", body)
]

// 章首摘要式导语
#let lead(body) = block(
  width: 100%, above: 0.55em, below: 0.9em,
  inset: (left: 0.9em, right: 0.3em),
  stroke: (left: 2.2pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.8pt, fill: luma(40))
  #body
]

// 学生引语 / 访谈引文
#let stuquote(body) = block(width: 92%, above: 0.45em, below: 0.65em, inset: (left: 0.9em, right: 0.3em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.4em)
  #set text(size: 9.4pt, fill: luma(48), style: "italic")
  #body
]

// 情境框（场景描述、要点）
#let scenbox(title, body) = block(
  width: 100%, above: 0.7em, below: 0.8em, breakable: false,
  fill: c-accent-l, stroke: (left: 2.4pt + c-accent), inset: (left: 0.9em, right: 0.8em, top: 0.65em, bottom: 0.65em),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  #set text(size: 9.6pt)
  #if title != none {
    text(weight: "bold", fill: c-main-d, size: 10pt, title)
    v(0.3em)
  }
  #body
]

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]
#let figcetz(num, cap, body, width: 100%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.36em)
  #figcap(num, cap)
]
#let figblock(num, cap, body, breakable: false, above: 0.9em) = block(width: 100%, breakable: breakable, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.34em)
  #figcap(num, cap)
]
#let figimg(num, cap, src, width: 84%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.36em)
  #figcap(num, cap)
]
#let picimg(num, cap, src, width: 88%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.36em)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[照片 #num]　#cap]
    ]
  ]
]

// ---------------- 表格样式 ----------------
#let th(body, size: 8.6pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.8pt) = text(size: size, body)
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

// 行内编号定义（如 "1  Introduction" 的小节题）
#let secline(num, title) = block(above: 1.4em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #text(size: 13.4pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[#num　#title]
  #v(0.22em)
  #line(length: 100%, stroke: 0.6pt + c-line)
]

// ---------------- 参考文献列表 ----------------
#let refhead() = heading(level: 2, numbering: none, outlined: true, bookmarked: true, [参考文献])
#let reflist2(..items) = block(width: 100%, above: 0.45em, below: 1.0em)[
  #set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.44em, justify: false)
  #set text(size: 9.1pt)
  #for (i, it) in items.pos().enumerate() {
    if i > 0 { parbreak() }
    grid(columns: (1.55em, 1fr), column-gutter: 0.35em,
      align: (right + top, left + top),
      text(size: 9.0pt, fill: c-main-d)[#(i + 1).], it)
  }
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.55cm, fill: c-accent, stroke: none))
  // 装饰：右侧同心圆与点阵
  #place(top + right, dx: -1.2cm, dy: 2.0cm)[
    #canvas({
      import draw: *
      let cx = 0
      let cy = 0
      for r in (2.9, 2.1, 1.35) {
        circle((cx, cy), radius: r, stroke: 1.2pt + rgb("#2f8f83").lighten(12%), fill: none)
      }
      for a in range(0, 12) {
        let ang = a * 30deg
        circle((cx + 2.9 * calc.cos(ang), cy + 2.9 * calc.sin(ang)), radius: 0.045, fill: rgb("#e3c9a4"), stroke: none)
      }
      circle((cx, cy), radius: 0.55, fill: rgb("#2f8f83").lighten(6%), stroke: none)
      content((cx, cy), anchor: "center", text(size: 12pt, fill: white, weight: "bold", "模拟"))
    })
  ]
  #place(top + left, dx: 1.9cm, dy: 1.55cm, box(width: 13cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
    #text(size: 8.8pt, fill: rgb("#e3c9a4"), font: "Times New Roman")[
      SPRINGER CHAM　·　OPEN ACCESS　·　CC BY 4.0
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 4.1cm, box(width: 13.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 40pt, weight: "bold", fill: white)[如何利用模拟]
    #v(0.25em)
    #text(size: 40pt, weight: "bold", fill: white)[提升护理胜任力？]
    #v(0.65em)
    #text(size: 15pt, fill: rgb("#f0d9b8"), font: "Times New Roman")[
      How Can we Use Simulation to Improve\
      Competencies in Nursing?
    ]
    #v(0.75em)
    #line(length: 26%, stroke: 1.5pt + rgb("#5fc2b4"))
  ])
  #place(top + left, dx: 1.9cm, dy: 11.0cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 13.5pt, weight: "bold", fill: white)[伊本·阿克塞尔博　英格维尔德·奥内　编]
    #v(0.3em)
    #text(size: 10pt, fill: rgb("#e7d2b4"), font: "Times New Roman")[
      Iben Akselbo & Ingvild Aune (Eds.)
    ]
    #v(0.85em)
    #text(size: 12pt, fill: rgb("#f3c99a"), weight: "bold")[坟头草　译]
  ])
  #place(top + left, dx: 1.9cm, dy: 25.0cm, line(length: 30%, stroke: 1.2pt + rgb("#5fc2b4")))
  #place(top + left, dx: 1.9cm, dy: 25.55cm, box(width: 16.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #set text(size: 8.0pt, fill: rgb("#e9d9c0"))
    施普林格·占（Springer Cham）2023 年版中文全译本\
    原作以 CC BY 4.0 许可发布；本译本依同一许可发布，署名原作者与译者
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.5cm)
  #align(center)[
    #text(size: 24pt, weight: "bold", fill: c-main-d)[如何利用模拟提升护理胜任力？]
    #v(0.5em)
    #text(size: 12.5pt, font: "Times New Roman", style: "italic", fill: luma(60))[
      How Can we Use Simulation to Improve Competencies in Nursing?
    ]
    #v(1.4em)
    #text(size: 12pt)[伊本·阿克塞尔博（Iben Akselbo）　英格维尔德·奥内（Ingvild Aune）　编]
    #v(0.45em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      #text(size: 9.5pt, fill: luma(50))[
        医疗系统日益复杂，护理人员必须在复杂、多变且难以预测的情境中迅速做出正确判断。模拟教学以贴近真实的临床情境，让护理学生在不危及患者安全的前提下反复练习技术性与非技术性技能、沟通协作与临床决策。本书由挪威科技大学（NTNU）等机构的教育者与研究者合作编写，系统梳理模拟教学的历史与教育学基础，并汇集肿瘤护理、手术室护理、安宁疗护、精神科护理、解剖学教学等领域的实证研究与课程案例，讨论引导者培训、结构化复盘、同伴学习、360° 视频与虚拟现实等前沿方法。全书共十章，每章均附参考文献，适合护理与助产教育工作者、临床带教教师及医疗模拟中心管理者阅读。
      ]
    ]
  ]
  #v(0.9cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 8.8pt, fill: luma(72))[
        原作信息：Akselbo, Iben, & Aune, Ingvild (Eds.). (2023). *How Can we Use Simulation to Improve Competencies in Nursing?* Cham: Springer. https://doi.org/10.1007/978-3-031-10399-5。\
        原作许可：Creative Commons Attribution 4.0 International（CC BY 4.0）。本译本依同一许可发布；各章版权归各章作者所有。\
        图号、表号与原书一致。书中的示意图与流程图均以 CeTZ 重绘为中文版；照片与词云按原书内容处理。参考文献按学术惯例保留原文。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #v(0.85cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权、许可与出版信息]
  #v(0.5em)
  #text(size: 9.3pt)[
    © 2023 编者（如适用）与各章作者。*How Can we Use Simulation to Improve Competencies in Nursing?* 由施普林格·占（Springer Cham）出版，依 Creative Commons Attribution 4.0 International License（CC BY 4.0）许可发布。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.5em)
  #text(size: 9.3pt)[
    您可自由地以任何媒介或格式共享、复制、分发和传播本书文本，并可改编文本，但须适当署名、提供许可链接，并说明是否作出修改。许可见 https://creativecommons.org/licenses/by/4.0/ 。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    原作出版者：施普林格·占（Springer Cham），瑞士卡姆（Cham）。DOI：10.1007/978-3-031-10399-5。书号：ISBN 978-3-031-10398-8（纸本）；978-3-031-10399-5（电子版）。本书为开放获取出版物，并经同行评审，属科学文集。
  ]
  #v(0.55em)
  #text(size: 9.3pt, weight: "bold", fill: c-main-d)[关于本书]
  #v(0.3em)
  #text(size: 9.2pt)[
    本书面向高等医疗教育教师，尤其是计划将模拟作为学习方法用于护理与助产教育的教师。全书由前言、序言与十章组成，各章分别讨论模拟的不同主题：模拟的历史与教育学视角；模拟在护理本科及研究生/硕士教育中的运用；肿瘤护理进修与硕士课程中的学习活动；手术室护理教育中以非技术性技能为重点的术前准备模拟；安宁疗护中的跨专业团队合作在线模拟；批判性回应过程（CRP）作为复盘结构；模拟训练中的同伴互学；引导者培训课程；VR-SIMI 模型与 360° 视频在精神科模拟教学中的应用；以及虚拟现实在高等医疗教育解剖学教学中的应用。
  ]
  #v(0.55em)
  #text(size: 9.2pt)[
    译名说明：本译本中的北欧人名、机构名与专有名称尽可能采用通行中文译名，并在首次出现或必要处保留原文（拉丁字母转写），以便读者对照查阅；参考文献按学术惯例保留原文。原书各章作者联系方式置于章首作者署名之后。书中示意图均保留原图全部面板、箭头与标签，并将图内英文译为中文。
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
