// ============================================================
//  《希腊罗马古代的诗歌与数字》中文译本版式
//  Max Leventhal, Poetry and Number in Graeco-Roman Antiquity
//  Cambridge University Press, 2022 (CC BY-NC-ND 4.0)
// ============================================================

#let accent = rgb("#1d3f6e")
#let accent2 = rgb("#7a3524")
#let ink-soft = luma(75)
#let sans = ("Noto Sans SC", "Times New Roman")

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.72em,
  below: 0.72em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9pt, fill: ink-soft)[(#num)]),
  )
]

#let eqc(body) = block(
  width: 100%,
  breakable: false,
  above: 0.68em,
  below: 0.68em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------- 希腊文引诗与译文 ----------
// orig: 希腊文（或拉丁文）原文；trans: 中文译文；cite: 出处
#let gquote(orig, trans, cite, grsize: 9.5pt, body-size: 9.6pt) = block(
  width: 100%,
  breakable: true,
  above: 0.78em,
  below: 0.82em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.78em, spacing: 0.45em)
  #pad(left: 1.5em, right: 0.4em)[
    #set text(size: grsize)
    #block(width: 100%)[#orig]
    #v(0.12em)
    #block(width: 100%)[
      #set text(size: body-size)
      #set par(justify: true, leading: 0.78em)
      #trans
    ]
    #v(0.05em)
    #align(right)[#text(size: 8.6pt, fill: ink-soft)[#cite]]
  ]
]

// 仅原文短引（行内/独立）
#let gonly(orig, cite, grsize: 9.6pt) = block(
  width: 100%,
  breakable: true,
  above: 0.6em,
  below: 0.6em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.78em)
  #pad(left: 1.5em, right: 0.4em)[
    #block(width: 100%)[#set text(size: grsize); #orig]
    #align(right)[#text(size: 8.6pt, fill: ink-soft)[#cite]]
  ]
]

// 诗歌体译文（中文）
#let poem(body, size: 10pt) = block(
  width: 100%,
  breakable: true,
  above: 0.62em,
  below: 0.66em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.82em)
  #set text(size: size)
  #pad(left: 2.2em)[#body]
]

// ---------- 列表 ----------
#let blist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.map(it => ([•], it)).flatten()
)

#let nlist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.32em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten()
)

// ---------- 参考文献条目 ----------
#let ref-entry(body) = block(above: 0.28em, below: 0.28em, width: 100%)[
  #par(first-line-indent: 0pt, hanging-indent: 1.4em, leading: 0.74em, justify: false)[#body]
]

#let refsub(title) = block(above: 0.95em, below: 0.42em)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, weight: "bold", size: 10.5pt, fill: accent)[#title]
]

// ---------- 索引条目 ----------
#let idx-entry(term, refs) = par(
  first-line-indent: 0pt,
  hanging-indent: 1.2em,
  leading: 0.74em,
  spacing: 0.3em,
)[#term #h(0.4em) #text(size: 9.4pt, fill: ink-soft)[#refs]]

// ---------- 章节扉页（部分） ----------
#let part-page(num, title, epigraph) = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1fr)
  #align(center)[
    #text(font: sans, size: 12pt, fill: accent2, weight: "bold", tracking: 1pt)[#num]
    #v(0.45em)
    #text(font: sans, size: 24pt, fill: accent, weight: "bold")[#title]
    #v(1.4em)
    #line(length: 40%, stroke: 1pt + accent)
    #v(1.3em)
    #block(width: 78%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.86em)
      #set text(size: 10pt, fill: luma(55))
      #epigraph
    ]
  ]
  #v(1fr)
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "希腊罗马古代的诗歌与数字", author: "马克斯·莱文塔尔")
  set page(
    paper: "a4",
    margin: (inside: 2.2cm, outside: 1.9cm, top: 2.0cm, bottom: 1.9cm),
    numbering: "1",
    number-align: center,
    footer: context [
      #set text(size: 8.8pt, fill: luma(120))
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
    block(above: 0.25em, below: 1.05em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 17.5pt, fill: accent, it)
      #v(0.24em)
      #line(length: 100%, stroke: 1.0pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.05em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12.6pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.85em, below: 0.38em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11pt, fill: accent2, it)
  ]
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Times New Roman"))
  show footnote.entry: set text(size: 8.7pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
  body
}

// ---------- 封面 / 扉页 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: sans)
  #v(2.0cm)
  #align(center)[
    #text(size: 10.5pt, fill: accent2, weight: "bold", tracking: 1pt)[CAMBRIDGE CLASSICAL STUDIES · 剑桥古典学研究丛书]
    #v(0.85cm)
    #text(size: 32pt, weight: "bold", fill: accent)[希腊罗马古代的]
    #v(0.16cm)
    #text(size: 32pt, weight: "bold", fill: accent)[诗歌与数字]
    #v(0.7cm)
    #text(size: 13pt, fill: luma(60))[Poetry and Number in Graeco-Roman Antiquity]
    #v(0.2cm)
    #text(size: 13pt, fill: luma(60))[Max Leventhal]
  ]
  #v(1.15cm)
  #align(center)[
    #line(length: 58%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 14pt)[马克斯·莱文塔尔　著]
    #v(0.32cm)
    #text(size: 11.5pt, fill: luma(60))[剑桥大学唐宁学院]
    #v(0.85cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    剑桥大学出版社，2022 年\
    依 CC BY-NC-ND 4.0 许可开放获取原版\
    本中文译本为原著的衍生译作，仅供非商业学习交流
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.6cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[希腊罗马古代的诗歌与数字]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[Poetry and Number in Graeco-Roman Antiquity]
  ]
  #v(1.0em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[著者]：Max Leventhal（马克斯·莱文塔尔），剑桥大学唐宁学院古典学研究员、学院讲师，曾任剑桥大学三一学院索尔研究学者、古典学系英国人文与社会科学院博士后研究员\
    #strong[译者]：坟头草\
    #strong[原著出版]：Cambridge University Press（剑桥大学出版社），2022 年\
    #strong[丛书]：Cambridge Classical Studies（剑桥古典学研究丛书）\
    #strong[ISBN]：978-1-009-12304-4（精装）；978-1-009-12417-1（平装）\
    #strong[DOI]：#link("https://doi.org/10.1017/9781009127295")[10.1017/9781009127295]\
    #strong[许可]：CC BY-NC-ND 4.0，开放获取
  ]
  #v(1.0em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  诗歌与数学似乎相隔天壤。然而，不少希腊和罗马诗人把计数与计算织入诗句。本书把卡利马科斯、卡图卢斯、阿基米德等人的作品，与亚历山大里亚的莱奥尼达斯声名不显的等数值体铭辞、以及《帕拉丁铭辞集》第十四卷中保存的匿名算术诗并置对话，揭示了“数”在古代诗歌中所扮演的种种角色。全书尤其聚焦计数与算术，表明对这两种操作的讨论、拒斥或实践，如何与关于诗歌本质的更宽广观念联系在一起。在这些文本中，作诗、读诗、解诗与评诗，都显现出数字的维度。由此得到一条理解希腊与拉丁诗歌的富有启发的新路径，它跨越了现代学科的分界。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by-nc-nd/4.0/")[CC BY-NC-ND 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章节、节次、引诗、公式、脚注与参考文献均依原书完整译出；希腊文引诗保留原文并附中译，散文中的希腊语词、拉丁语词随文保留。索引条目附原书页码。
  ]
]
