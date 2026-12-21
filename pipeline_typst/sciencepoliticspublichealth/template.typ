// ============================================================
//  《为公共卫生融合科学与政治》中文译本版式
//  Patrick Fafard, Adèle Cassola, Evelyne de Leeuw (eds.)
//  Integrating Science and Politics for Public Health
//  Palgrave Macmillan / Springer, 2022 (CC BY 4.0)
// ============================================================

#let accent = rgb("#1e4d7b")
#let accent2 = rgb("#8a3b2a")
#let ink-soft = luma(80)
#let box-bg = rgb("#eef3f8")
#let sans = ("Noto Sans SC", "Times New Roman")

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: false, bookmarked: true, t)
#let h4(t) = heading(level: 4, outlined: false, bookmarked: false, t)

#let part-page(num, title, sub: none) = page[
  #set par(first-line-indent: 0pt, justify: false)
  #v(3.2cm)
  #align(center)[
    #text(font: sans, size: 13pt, fill: accent2, weight: "bold", tracking: 1.5pt)[第 #num 部分]
    #v(0.6cm)
    #heading(level: 1, outlined: true, bookmarked: true, numbering: none)[#title]
    #if sub != none [
      #v(0.4cm)
      #text(size: 12pt, fill: luma(75))[#sub]
    ]
  ]
  #v(1fr)
]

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

#let eqc(body) = block(
  width: 100%,
  breakable: false,
  above: 0.72em,
  below: 0.72em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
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
#let tabblock(num, caption, body, breakable: true) = block(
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
  #set text(size: 9.0pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #body
]
#let tab(num, caption, body, breakable: true) = tabblock(num, caption, body, breakable: breakable)

// ---------- 通用数据表 ----------
#let datatable(headers, rows, widths: none, size: 8.8pt, aligns: none) = {
  let w = if widths == none { range(headers.len()).map(_ => 1fr) } else { widths }
  set text(size: size)
  show table: set par(first-line-indent: 0pt, justify: false, leading: 0.70em)
  table(
    columns: w,
    stroke: 0.45pt + luma(185),
    inset: (x: 4.2pt, y: 3.2pt),
    align: (x, y) => if y == 0 { center + horizon } else if aligns != none { aligns.at(x, default: left) + top } else { left + top },
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..headers.map(h => text(weight: "bold", h)),
    ..rows.flatten(),
  )
}

// ---------- 列表 ----------
#let blist(marker: [•], ..items) = {
  let arr = items.pos()
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.35em,
    align: (left + top, left + top),
    ..arr.map(it => (marker, it)).flatten()
  )
}

#let nlist(..items) = {
  let arr = items.pos()
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.35em,
    align: (left + top, left + top),
    ..arr.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten()
  )
}

// ---------- 参考文献 ----------
#let ref-entry(body) = block(above: 0.20em, below: 0.20em)[
  #par(first-line-indent: 0pt, hanging-indent: 1.35em, leading: 0.72em)[#body]
]

#let refs-title() = h2([参考文献])

// ---------- 带标题的要点框 ----------
#let keybox(title, body) = block(
  width: 100%,
  fill: box-bg,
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

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "为公共卫生融合科学与政治", author: "Patrick Fafard, Adèle Cassola, Evelyne de Leeuw")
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
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.15em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18pt, fill: accent, it)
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

// ---------- 封面 / 扉页 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: sans)
  #v(1.6cm)
  #align(center)[
    #text(size: 10.5pt, fill: accent2, weight: "bold", tracking: 1pt)[PALGRAVE STUDIES IN PUBLIC HEALTH POLICY RESEARCH]
    #v(0.7cm)
    #text(size: 31pt, weight: "bold", fill: accent)[为公共卫生]
    #v(0.12cm)
    #text(size: 31pt, weight: "bold", fill: accent)[融合科学与政治]
    #v(0.7cm)
    #text(size: 12.5pt, fill: luma(60))[Integrating Science and Politics for Public Health]
  ]
  #v(1.0cm)
  #align(center)[
    #line(length: 62%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 14pt)[帕特里克·法法尔（Patrick Fafard）]
    #v(0.15cm)
    #text(size: 14pt)[阿黛尔·卡索拉（Adèle Cassola）]
    #v(0.15cm)
    #text(size: 14pt)[埃芙琳·德·勒乌（Evelyne de Leeuw）　编]
    #v(0.45cm)
    #text(size: 12.5pt, fill: luma(60))[Palgrave Macmillan · Springer Nature]
    #v(0.85cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    © 2022 The Editor(s) and The Author(s)，Springer Nature Switzerland AG。\
    依 CC BY 4.0（署名 4.0 国际）许可出版，开放获取。\
    本中文译本为原著的衍生物，依同一许可发布。\
    #link("https://creativecommons.org/licenses/by/4.0/")[creativecommons.org/licenses/by/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.4cm)
  #align(left)[
    #text(size: 21pt, weight: "bold", fill: accent)[为公共卫生融合科学与政治]
    #v(0.3em)
    #text(size: 11.5pt, fill: luma(70))[Integrating Science and Politics for Public Health]
  ]
  #v(0.9em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.8em)
  #align(left)[
    #set text(size: 10.1pt)
    #set par(leading: 0.82em)
    #strong[编者]：Patrick Fafard（全球战略实验室；渥太华大学社会科学学院、医学院）、Adèle Cassola（约克大学全球战略实验室）、Evelyne de Leeuw（新南威尔士大学）\
    #strong[译者]：坟头草\
    #strong[原著出版]：Palgrave Macmillan（Springer Nature Switzerland AG），2022 年\
    #strong[丛书]：Palgrave Studies in Public Health Policy Research\
    #strong[ISBN]：978-3-030-98984-2（印刷本）；978-3-030-98985-9（电子版）\
    #strong[DOI]：#link("https://doi.org/10.1007/978-3-030-98985-9")[10.1007/978-3-030-98985-9]\
    #strong[许可]：CC BY 4.0，开放获取
  ]
  #v(0.9em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.75em)
  #set text(size: 9.8pt)
  #set par(leading: 0.85em, justify: true)
  公共卫生已日益将其视野拓宽：从十九世纪诞生时的环境卫生与传染病、职业病防治，到二战后对不健康生活方式的关注，再到晚近对健康及其（再）资源分配不均的关切。如今人们认识到，卫生、生活方式与健康公平共同构成了卫生与社会／可持续发展的复杂（乃至“棘手”）政策议程，皆属于“健康的社会决定因素”。这一广阔的新公共卫生议程需要更精细地理解政府与政策过程，而政治学正是系统研究政治与政府的学科。本书汇集来自公共卫生、政策理论与政治学领域的专家，系统阐述政治学“置身于公共卫生之中、关于公共卫生、与公共卫生同行”的三重意涵，考察证据与政治如何相互作用，并借助政策理论、比较政治学与治理研究，提出改善公共卫生政策与人群健康的机制方案。
  #v(0.8em)
  #text(size: 8.8pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.5pt, fill: luma(100))
    书中章、图、表编号均与原始英文版对应；示意性图版以 CeTZ 重绘并附中文标注，数据表格据原文重建为中文表。
  ]
]
