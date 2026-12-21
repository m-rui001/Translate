// ============================================================
//  《数字人类学看中国》中文译本版式
//  Daniel Miller & Xinyuan Wang (eds.),
//  Understanding China through Digital Anthropology
//  UCL Press, 2026 (CC BY-NC 4.0)
// ============================================================

#let accent = rgb("#1f4e5f")
#let accent2 = rgb("#8a4b2f")
#let ink-soft = luma(85)

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)

// ---------- 插图块（图注 88% 宽、两端对齐、0.72em 行距） ----------
#let figblock(num, caption, body) = block(
  width: 100%,
  breakable: false,
  above: 0.95em,
  below: 0.95em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, body)
  #v(0.35em)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.3pt, fill: luma(45))
      #text(weight: "bold")[图 #num]　#caption
    ]
  ]
]

#let imgfig(num, caption, path, width: 64%) = figblock(num, caption, image(path, width: width))

#let cetzfig(num, caption, body) = figblock(num, caption, body)

// ---------- 表块 ----------
#let tableblock(num, caption, body, breakable: true) = block(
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

// ---------- 引文块 ----------
#let quote-block(body) = block(
  width: 100%,
  inset: (left: 1.1em, right: 0.4em, top: 0.15em, bottom: 0.15em),
  stroke: (left: 1.6pt + luma(185)),
  above: 0.7em,
  below: 0.7em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.65em)
  #set text(size: 9.8pt, fill: luma(40))
  #body
]

// ---------- 注释（章末） ----------
#let notes(title, items) = block(
  width: 100%,
  breakable: true,
  above: 0.9em,
  below: 0.7em,
)[
  #h2(title)
  #set text(size: 9.3pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.45em,
    align: (left + top, left + top),
    ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten()
  )
]

// ---------- 参考文献（悬挂式两列网格，9.3pt，0.72em） ----------
#let reflist(title, entries) = block(
  width: 100%,
  breakable: true,
  above: 0.9em,
  below: 0.7em,
)[
  #h2(title)
  #set text(size: 9.25pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.42em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    row-gutter: 0.42em,
    align: (left + top, left + top),
    ..entries.map(it => (text(fill: luma(135), size: 7pt)[▪], it)).flatten()
  )
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "数字人类学看中国", author: "Daniel Miller、Xinyuan Wang 编；坟头草 译")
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
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.15em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18.5pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.55em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.35em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it)
  ]
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show footnote.entry: set text(size: 8.8pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  show outline.entry: set text(size: 9.8pt)
  show outline.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  body
}

// ---------- 封面 / 扉页 / 版权页 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: ("Noto Sans SC", "Times New Roman"))
  #v(2.0cm)
  #align(center)[
    #text(size: 11pt, fill: accent2, weight: "bold", tracking: 0.08em)[UNDERSTANDING CHINA THROUGH DIGITAL ANTHROPOLOGY]
    #v(0.75cm)
    #text(size: 34pt, weight: "bold", fill: accent)[数字人类学\ 看中国]
    #v(0.5cm)
    #text(size: 13.5pt, fill: luma(55))[透过数字人类学理解中国]
  ]
  #v(1.0cm)
  #align(center)[
    #line(length: 60%, stroke: 1.2pt + accent)
    #v(0.55cm)
    #text(size: 15pt)[Daniel Miller　王心远　编]
    #v(0.3cm)
    #text(size: 11pt, fill: luma(70))[Daniel Miller and Xinyuan Wang (eds.)]
    #v(0.85cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.8pt, fill: luma(90))
    #set par(leading: 0.72em)
    © 2026 编者与各章作者。原书由伦敦大学学院出版社（UCL Press）出版。\
    依 CC BY-NC 4.0（署名—非商业性使用）许可发布。本中文译本为原著的衍生物。\
    #link("https://creativecommons.org/licenses/by-nc/4.0/")[creativecommons.org/licenses/by-nc/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.0cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[数字人类学看中国]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[Understanding China through Digital Anthropology]
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[编者]：Daniel Miller（丹尼尔·米勒，伦敦大学学院人类学教授）、Xinyuan Wang（王心远，伦敦大学学院数字人类学中心）\
    #strong[译者]：坟头草\
    #strong[原著出版]：UCL Press，2026 年\
    #strong[开放获取]：#link("https://uclpress.co.uk/book/understanding-china-through-digital-anthropology/")[uclpress.co.uk/book/understanding-china-through-digital-anthropology]\
    #strong[DOI]：#link("https://doi.org/10.14324/111.9781800089914")[doi.org/10.14324/111.9781800089914]
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  本书是一部以数字人类学视角研究当代中国的民族志文集。全书由导论、八章专题研究与结论组成，分别考察经期追踪应用中的规范性与性道德、社交媒体上的“恩施性”、云南香格里拉松茸贸易的数字网络、草根女性的社交电商实践、上海养老机构中的医疗数据工作、湖南广电到芒果超媒的青春与怀旧建构、算法推荐系统内部的“幽灵”，以及中国数字人类学研究综述。各章作者均为在中国田野中工作的学者，力图从具体的生活经验出发，理解数字技术如何塑造中国人的日常世界。原书由 UCL Press 于 2026 年出版，依 CC BY-NC 4.0 许可发布；本中文译本依同一许可发布。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by-nc/4.0/")[CC BY-NC 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章、图、表编号均与英文原版对应；关键示意图以 CeTZ 重绘并附中文标注，截图与照片采用原书图版并紧边界裁切。
  ]
]

#let copyright-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.7em)
  #set text(size: 9.4pt)
  #v(1.0cm)
  #text(size: 11.5pt, weight: "bold")[图书信息]
  #v(0.5em)
  #line(length: 100%, stroke: 0.5pt + luma(170))
  #v(0.5em)
  #strong[原书名]：Understanding China through Digital Anthropology\
  #strong[编者]：Daniel Miller、Xinyuan Wang\
  #strong[出版]：UCL Press（伦敦），2026 年\
  #strong[ISBN]：978-1-80008-989-1（精装）；978-1-80008-990-7（平装）；978-1-80008-991-4（PDF）；978-1-80008-992-1（epub）\
  #strong[DOI]：#link("https://doi.org/10.14324/111.9781800089914")[10.14324/111.9781800089914]\
  #strong[许可]：Creative Commons Attribution-NonCommercial 4.0 International（CC BY-NC 4.0），#link("https://creativecommons.org/licenses/by-nc/4.0/")[creativecommons.org/licenses/by-nc/4.0]\
  #v(0.6em)
  原书版权归编者所有（Collection © Editors, 2026），各章正文版权归各章作者所有（Text © Contributors, 2026）。书中第三方材料的版权与使用许可详见各图出处说明，不涵盖在原书知识共享许可之内。\
  #v(0.5em)
  本书原版可自 #link("https://uclpress.co.uk")[www.uclpress.co.uk] 免费下载。中文译本仅供非商业性使用，引用时请注明原作者、原书名与出版者，并说明译文系原著的改编。\
  #v(1.6em)
  #text(size: 10.5pt, weight: "bold")[中文版信息]\
  #text(size: 9.2pt)[书名：数字人类学看中国（坟头草译）\ 译者：坟头草\ 译本依 CC BY-NC 4.0 许可发布。]
]
