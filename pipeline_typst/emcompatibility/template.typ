#import "_b1_cover.typ": b1-cover
// ============================================================
//  《电磁兼容设计精要：理论与实践》中文译本版式
//  Reto B. Keller, Design for Electromagnetic Compatibility—In a Nutshell:
//  Theory and Practice, Springer Cham, 2023 (CC BY 4.0)
// ============================================================

#let accent = rgb("#1e4d7b")
#let accent2 = rgb("#8a3b2a")
#let ink-soft = luma(80)
#let box-bg = luma(247)
#let sans = ("Noto Sans SC", "Times New Roman")

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let h4(t) = heading(level: 4, outlined: false, bookmarked: false, t)

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.78em,
  below: 0.78em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#num)]),
  )
]

// 无编号行间公式
#let eqc(body) = block(
  width: 100%,
  breakable: false,
  above: 0.72em,
  below: 0.72em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// 长公式多行（左侧对齐中心块，右侧编号居中于最后一行）
#let eqnlines(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.2pt, fill: ink-soft)[(#num)]),
  )
]

// ---------- 图块（图注 88% 宽、两端对齐、0.72em 行距） ----------
#let figblock(num, caption, body) = block(
  width: 100%,
  breakable: false,
  above: 0.95em,
  below: 0.95em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, body)
  #v(0.32em)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[图 #num]　#caption
    ]
  ]
]

#let fig(num, caption, body) = figblock(num, caption, body)
#let imgfig(num, caption, path, width: 86%) = figblock(num, caption, image(path, width: width))

// ---------- 表块（表注在上，中文表题） ----------
#let tabblock(num, caption, body, breakable: false) = block(
  width: 100%,
  breakable: breakable,
  above: 0.9em,
  below: 0.9em,
)[
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[表 #num]　#caption
    ]
  ]
  #v(0.35em)
  #set text(size: 9.2pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #body
]
#let tab(num, caption, body, breakable: false) = tabblock(num, caption, body, breakable: breakable)

// ---------- 提示框 / 要点框 ----------
#let keybox(title, body) = block(
  width: 100%,
  fill: rgb("#eef3f8"),
  stroke: (left: 2.4pt + accent),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt),
  radius: 1pt,
  breakable: true,
  above: 0.9em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
  #text(font: sans, weight: "bold", size: 9.8pt, fill: accent)[#title]
  #v(0.25em)
  #body
]

// ---------- 列表 ----------
#let blist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.35em,
  align: (left + top, left + top),
  ..items.map(it => ([•], it)).flatten()
)

#let nlist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.35em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten()
)

// 带自定义标号（如 – 、2a. 等）
#let dlist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.35em,
  align: (left + top, left + top),
  ..items.flatten()
)

// 通用数据表（首行浅色表头）
#let datatable(headers, rows, widths: none, size: 8.6pt, align-x: left) = {
  let w = if widths == none { range(headers.len()).map(_ => 1fr) } else { widths }
  set text(size: size)
  table(
    columns: w,
    stroke: 0.45pt + luma(185),
    inset: (x: 4pt, y: 3.2pt),
    align: (x, y) => if y == 0 { center + horizon } else { align-x + top },
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..headers.map(h => text(weight: "bold", h)),
    ..rows.flatten(),
  )
}

// 无表头表格（用于纯数据表）
#let gridtable(rows, widths: none, size: 8.6pt, header: 1) = {
  let w = if widths == none { range(rows.first().len()).map(_ => 1fr) } else { widths }
  set text(size: size)
  table(
    columns: w,
    stroke: 0.45pt + luma(185),
    inset: (x: 4pt, y: 3pt),
    align: (x, y) => if y < header { center + horizon } else { left + top },
    fill: (x, y) => if y < header { luma(236) } else { none },
    ..rows.flatten(),
  )
}

// 代码块
#let codeblock(body, size: 8.5pt) = block(
  width: 100%,
  fill: rgb("#f6f6f4"),
  stroke: 0.5pt + luma(205),
  inset: (x: 8pt, y: 6pt),
  radius: 1.5pt,
  breakable: false,
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  #set text(font: ("DejaVu Sans Mono", "Noto Sans Mono CJK SC"), size: size)
  #body
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "电磁兼容设计精要：理论与实践", author: "Reto B. Keller")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.0cm, bottom: 1.9cm),
    numbering: "1",
    number-align: center,
    footer: context [
      #set text(size: 9pt, fill: luma(120))
      #align(center)[#counter(page).display()]
    ],
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.4pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: sans, weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.15em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18.5pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.35em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: luma(40), it)
  ]
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show footnote.entry: set text(size: 8.8pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  body
}

// ---------- 参考文献条目 ----------
#let ref-entry(body) = block(above: 0.22em, below: 0.22em)[
  #par(first-line-indent: 0pt, hanging-indent: 1.35em, leading: 0.72em)[#body]
]

#let refsub(title) = block(above: 0.85em, below: 0.35em)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, weight: "bold", size: 10pt, fill: accent)[#title]
]

// ---------- 封面 / 扉页 ----------
#let cover-page() = b1-cover(
  layout: "dark",
  motif: "waves",
  bg: rgb("#12294a"),
  bg2: rgb("#1d3d6b"),
  accent: rgb("#e3a857"),
  paper: rgb("#f4f0e7"),
  ink: rgb("#16202e"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "ELECTROMAGNETIC COMPATIBILITY · 电磁兼容",
  title: "电磁兼容设计精要",
  subtitle: "理论与实践",
  orig: "Design for Electromagnetic Compatibility-In a Nutshell: Theory and Practice",
  authors: "Reto B. Keller　著",
  translator: "坟头草　译",
  source: "原著：Springer Cham，2023 · CC BY 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 40pt,
  sub-size: 22pt,
  auth-size: 12.5pt,
  en-size: 9pt,
  motif-x: 104mm,
  motif-y: 114mm,
  motif-scale: 0.98,
)

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.7cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[电磁兼容设计精要：理论与实践]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[Design for Electromagnetic Compatibility—In a Nutshell: Theory and Practice]
  ]
  #v(1.0em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[著者]：Reto B. Keller（瑞士 Trachslau）\
    #strong[译者]：坟头草\
    #strong[原著出版]：Springer Nature Switzerland AG（Springer Cham 印记），2023 年\
    #strong[ISBN]：978-3-031-14185-0（印刷本）；978-3-031-14186-7（电子版）\
    #strong[DOI]：#link("https://doi.org/10.1007/978-3-031-14186-7")[10.1007/978-3-031-14186-7]\
    #strong[许可]：CC BY 4.0，开放获取
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  本书是一部面向硬件开发工程师的电磁兼容（EMC）设计实用指南，既可作为初学者的入门教材，也可作为资深工程师的案头速查手册。全书从 EMC 的基本概念、法规与标准、分贝、频率与波长、时域与频域、射频参数等基础工具讲起，系统阐述传输线、电磁场、天线、趋肤效应、元器件、噪声耦合、屏蔽、接地与滤波等核心主题，并在末章归纳通用的 EMC 设计准则；附录则汇集常数、复数、矢量、电磁学、麦克斯韦方程与洛伦兹力定律、积分变换、材料特性、电偶序、摩擦电效应、各国 EMC 法规、EMC 测试布置与设备、美国线规（AWG）以及工程经验法则等速查资料。书中将理论与工程实践紧密结合，帮助读者在产品开发早期建立正确的 EMC 设计概念，避免代价高昂的后期整改。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章节、图、表与公式编号均与原始英文版对应；电路原理图、框图与示意图以 CeTZ 重绘并附中文标注，数据曲线与照片采用原文图版并紧边界裁切。
  ]
]

#let copyright-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 8.8pt)
  #v(1.2cm)
  #text(weight: "bold", size: 10pt)[原书版权信息]\
  #v(0.4em)
  Reto B. Keller, *Design for Electromagnetic Compatibility—In a Nutshell: Theory and Practice*, Springer Nature Switzerland AG, Cham, 2023.\
  ISBN 978-3-031-14185-0（印刷本）；ISBN 978-3-031-14186-7（电子版）；DOI 10.1007/978-3-031-14186-7。\
  #v(0.6em)
  © The Editor(s) (if applicable) and The Author(s) 2023. This book is an open access publication.\
  本作品以知识共享署名 4.0 国际许可协议（CC BY 4.0，http://creativecommons.org/licenses/by/4.0/）发布，允许以任何媒介或格式使用、共享、改编与传播，只要适当署名原作者、提供许可协议链接并说明是否作出修改。原书中的图片或其他第三方材料均包含在本书的 CC BY 4.0 许可之内，除非在材料署名处另有说明。\
  #v(0.6em)
  本书中的通用描述性名称、注册名称、商标、服务标志等，即使未作特别声明，也不意味着它们不受相关保护法律和法规的约束，因此可自由使用。出版商、作者与编者假设本书中的建议和信息在出版之日真实准确；出版商、作者与编者对本书中可能存在的错误或遗漏不作明示或暗示的担保。出版商对已出版地图中的司法管辖区主张及机构隶属关系保持中立。\
  #v(0.6em)
  Springer 印记由 Springer Nature Switzerland AG（注册地址：Gewerbestrasse 11, 6330 Cham, Switzerland）出版。\
  #v(1.0em)
  #text(weight: "bold", size: 10pt)[中文译本说明]\
  本中文译本依据原书 CC BY 4.0 许可协议翻译出版，为原著的衍生物，依同一许可发布。译文力求忠实于原文的技术内容与表述，术语、单位与公式符号尽量与原文及国内工程习惯保持一致；原书章节、图、表与公式编号均予保留。原书中的商品名称、标准编号、机构名称与部分商标名按原样保留。若译文与原著有出入，以原著为准。\
  #v(0.6em)
  译者：坟头草\
  译本出版：坟头草译
]

#let dedication-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(4.5cm)
  #align(center)[
    #set text(size: 11.5pt, fill: luma(40))
    #set par(leading: 1.0em)
    献给我的父母 Martha 与 Hans\
    Keller-Camenzind，我的妻子 Nicole\
    Keller-Holdener，以及我们的女儿\
    Valeria Svenja Keller。\
    感谢你们的爱与支持。
  ]
]
