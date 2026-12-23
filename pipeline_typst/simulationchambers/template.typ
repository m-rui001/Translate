// ============================================================
#import "@preview/chemformula:0.1.3": ch as chem

//  《大气模拟舱实用指南》（A Practical Guide to Atmospheric Simulation Chambers）中文译本版式
//  Jean-François Doussin 等编，Springer Cham 2023，CC BY 4.0
// ============================================================

#let accent = rgb("#145a73")
#let accent2 = rgb("#2e7f8f")
#let ink-soft = luma(78)
#let box-bg = luma(247)
#let sans = ("Noto Sans SC", "Times New Roman")

// ---------- 图文件映射 ----------
#let figfile(id) = "figures/fig" + id.replace(".", "_") + ".png"
#let figwidth(id) = {
  let w = (
    "1.11": 72%, "2.10": 74%, "4.2": 94%, "4.7": 86%, "4.9": 96%,
    "5.3": 62%, "5.10": 74%, "5.11": 96%, "5.12": 96%, "5.13": 92%,
    "5.15": 78%, "5.16": 92%, "5.17": 96%, "5.18": 92%,
    "6.3": 44%, "6.4": 96%, "6.6": 94%, "6.7": 96%, "6.9": 94%, "6.10": 78%,
    "7.4": 88%, "7.8": 100%, "7.13": 92%,
    "8.1": 80%, "8.2": 96%, "8.3": 76%, "8.4": 76%, "8.5": 72%, "8.6": 96%,
    "8.7": 82%, "8.9": 96%, "8.10": 76%, "8.13": 94%, "8.14": 74%,
    "8.15": 72%, "8.16": 74%,
  )
  if id in w { w.at(id) } else { 100% }
}

// ---------- 标题辅助（单行、进目录、进书签） ----------
#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)
#let h4(t) = heading(level: 4, outlined: false, bookmarked: false, t)

#let ch(num, title) = heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
#let refs_head() = heading(level: 2, outlined: true, bookmarked: true)[参考文献]

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  breakable: false,
  above: 0.7em,
  below: 0.7em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    align(center + horizon, body),
    align(right + horizon, text(size: 9.0pt, fill: ink-soft)[(#num)]),
  )
]

// 无编号行间公式
#let eqc(body) = block(
  width: 100%,
  breakable: false,
  above: 0.6em,
  below: 0.6em,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
]

// ---------- 图块（图注 88% 宽、两端对齐、0.72em 行距） ----------
#let figblock(num, caption, body, gap: 0.3em) = block(
  width: 100%,
  breakable: false,
  above: 0.9em,
  below: 0.9em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, body)
  #v(gap)
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.3pt, fill: luma(45))
    #text(weight: "bold")[图 #num]　#caption
  ]
]

#let fig(id, caption, width: none) = {
  let w = if width != none { width } else { figwidth(id) }
  figblock(id, caption, image(figfile(id), width: w))
}
#let figraw(num, caption, body, width: 100%) = figblock(num, caption, block(width: width, body))

// ---------- 表块（表注在上，中文表题） ----------
#let tab(num, caption, body, breakable: true, size: none) = block(
  width: 100%,
  breakable: breakable,
  above: 0.9em,
  below: 0.9em,
)[
  #block(width: 90%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.3pt, fill: luma(45))
    #text(weight: "bold")[表 #num]　#caption
  ]
  #v(0.35em)
  #if size != none { set text(size: size) } else { set text(size: 8.6pt) }
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #body
]

// ---------- 长数据表（跨页重复表头） ----------
#let _list-items(..args) = {
  let arr = args.pos()
  if arr.len() == 1 and type(arr.at(0)) == array {
    return arr.at(0)
  }
  if arr.len() == 1 and type(arr.at(0)) == content {
    let ch = arr.at(0).fields().at("children", default: ())
    if ch.any(c => c.fields().at("text", default: "") == "[") {
      let out = ()
      let cur = ()
      let depth = 0
      for c in ch {
        let t = c.fields().at("text", default: none)
        if t == "[" {
          depth += 1
          if depth == 1 { cur = (); continue }
        }
        if t == "]" and depth > 0 {
          depth -= 1
          if depth == 0 { out.push(cur.join()); continue }
        }
        if depth > 0 { cur.push(c) }
      }
      if out.len() > 0 { return out }
    }
  }
  arr
}

#let lt(columns, header, rows, size: 7.4pt, align: auto) = {
  let hh = _list-items(header)
  let rr = _list-items(rows)
  set text(size: size)
  set par(first-line-indent: 0pt, justify: false, leading: 0.6em, spacing: 0.62em)
  table(
    columns: columns,
    stroke: (x, y) => (
      top: if y == 0 { 0.75pt + luma(70) } else { 0pt },
      bottom: if y == rr.len() { 0.75pt + luma(70) } else { 0.3pt + luma(175) },
    ),
    inset: (x: 3pt, y: 2.6pt),
    align: (x, y) => if align == auto { left + top } else { align },
    table.header(..hh.map(h => text(weight: "bold")[#h])),
    ..rr.flatten(),
  )
}

// ---------- 列表 ----------
#let blist(..items, marker: "•") = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.3em,
  align: (left + top, left + top),
  .._list-items(..items).map(it => ([#marker], it)).flatten()
)

#let nlist(..items, numbering: none) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.3em,
  align: (left + top, left + top),
  .._list-items(..items).enumerate().map(((i, it)) => ([#if numbering == none [#(i + 1).] else [#numbering.replace("{}", str(i + 1))]], it)).flatten()
)

#let dlist(markers, ..items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.55em,
  row-gutter: 0.3em,
  align: (left + top, left + top),
  ..markers.zip(_list-items(..items)).map(((m, it)) => ([#m], it)).flatten()
)

// ---------- 引用/要点框 ----------
#let keybox(body) = block(
  width: 100%,
  fill: rgb("#f2f7f8"),
  stroke: (left: 2.2pt + accent),
  inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
  radius: 1pt,
  breakable: true,
  above: 0.8em,
  below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.55em)
  #set text(size: 9.8pt)
  #body
]

#let quote_block(body) = block(
  width: 100%,
  fill: luma(246),
  stroke: (left: 2pt + accent),
  inset: (left: 10pt, right: 10pt, top: 6pt, bottom: 6pt),
  radius: 1pt,
  breakable: true,
  above: 0.85em,
  below: 0.85em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.5em)
  #set text(size: 9.8pt, fill: luma(40))
  #body
]

// ---------- 参考文献 ----------
#let refs(items) = {
  let items = if items.len() > 0 and type(items.at(0)) == array { items.flatten() } else { items }
  set par(first-line-indent: 0pt)
  for i in range(0, items.len(), step: 2) {
    let n = items.at(i)
    let body = items.at(i + 1)
    grid(
      columns: (2.0em, 1fr),
      column-gutter: 0.1em,
      align: (left + top, left + top),
      text(size: 9.2pt)[[#n]],
      block(width: 100%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.28em)
        #set text(size: 9.2pt)
        #body
      ],
    )
    v(0.2em)
  }
}

// ---------- 全书版式 ----------
#let book(body) = {
  set document(
    title: "大气模拟舱实用指南",
    author: "Jean-François Doussin; Hendrik Fuchs; Astrid Kiendler-Scharr; Paul Seakins; John Wenger（编）",
    description: "《大气模拟舱实用指南》（A Practical Guide to Atmospheric Simulation Chambers）中文全译本，系统介绍大气模拟舱的历史、设计、物理化学表征、实验制备、离线采样、数据分析及界面过程应用。",
    keywords: ("大气化学", "模拟舱", "烟雾箱", "气溶胶", "光化学", "空气质量", "云物理", "EUROCHAMP"),
  )
  set page(
    paper: "a4",
    margin: (x: 2.2cm, top: 2.3cm, bottom: 2.15cm),
    numbering: "1",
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
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.65em, spacing: 0.55em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.0em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18pt, fill: accent, it)
      #v(0.26em)
      #line(length: 100%, stroke: 1.0pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.05em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.4em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.3pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.32em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.5pt, fill: luma(40), it)
  ]
  show figure: set block(breakable: false)
  show figure.caption: it => block(width: 88%, align(left)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
    #set text(size: 9.2pt)
    #it.body
  ])
  show table: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  body
}

// ---------- 封面 / 扉页 / 版权 ----------
#let cover_page() = page(margin: 2.2cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: sans)
  #v(1.1cm)
  #align(center)[
    #text(size: 9.8pt, fill: accent2, weight: "bold", tracking: 1.2pt)[A PRACTICAL GUIDE TO ATMOSPHERIC SIMULATION CHAMBERS]
    #v(0.7cm)
    #text(size: 32pt, weight: "bold", fill: accent)[大气模拟舱实用指南]
    #v(0.25cm)
    #text(size: 13.5pt, fill: luma(55))[实验设计、物理化学表征与数据分析]
    #v(0.55cm)
    #line(length: 46%, stroke: 1.1pt + accent)
    #v(0.5cm)
    #text(size: 12pt, fill: luma(60))[A Practical Guide to Atmospheric]
    #v(0.1cm)
    #text(size: 12pt, fill: luma(60))[Simulation Chambers]
  ]
  #v(0.7cm)
  #align(center)[
    #image("figures/fig1_3.png", width: 92%, height: 9.2cm, fit: "cover")
  ]
  #v(0.75cm)
  #align(center)[
    #text(size: 11.5pt)[Jean-François Doussin · Hendrik Fuchs · Astrid Kiendler-Scharr]\
    #v(0.08cm)
    #text(size: 11.5pt)[Paul Seakins · John Wenger　编]\
    #v(0.38cm)
    #text(size: 11.5pt, fill: luma(55))[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(90))
    #set par(leading: 0.7em)
    © 2023 The Editor(s) and The Author(s)，开放获取出版，CC BY 4.0 许可。\
    原著由 Springer Nature Switzerland AG 出版，ISBN 978-3-031-22276-4。\
    中文译本：坟头草译。DOI: 10.1007/978-3-031-22277-1
  ]
]

#let title_page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.4cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[大气模拟舱实用指南]
    #v(0.35em)
    #text(size: 12.5pt, fill: luma(70))[A Practical Guide to Atmospheric Simulation Chambers]
  ]
  #v(0.8em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.8em)
  #align(left)[
    #set text(size: 10.3pt)
    #set par(leading: 0.85em)
    #strong[编　者]：Jean-François Doussin、Hendrik Fuchs、Astrid Kiendler-Scharr、Paul Seakins、John Wenger\
    #strong[译　者]：坟头草\
    #strong[原出版]：Springer Nature Switzerland AG，Cham，2023 年\
    #strong[版　权]：© 2023 The Editor(s) and The Author(s)，开放获取出版，CC BY 4.0\
    #strong[I S B N]：978-3-031-22276-4（纸本）／978-3-031-22277-1（电子版）\
    #strong[D O I]：#link("https://doi.org/10.1007/978-3-031-22277-1")[10.1007/978-3-031-22277-1]
  ]
  #v(0.9em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.8em)
  #set text(size: 9.8pt)
  #set par(leading: 0.85em, justify: true)
  本书由 EUROCHAMP 社区组织欧洲大气模拟舱领域的众多研究者合作编写，是首部系统覆盖大气模拟舱全流程的实用指南。全书共九章：从模拟舱的历史沿革、应用场景与设计考量入手，依次介绍模拟舱温度、压力、湿度、混合时间、稀释速率、光解频率及气相/颗粒物壁损失的物理化学表征方法；模拟舱的清洗与实验前准备；气相痕量气体与氧化剂（OH、NO₃、Cl、O₃ 等）的加入与原位产生；颗粒物、矿物尘、黑碳、生物气溶胶及真实排放源的引入；离线分析的气相与颗粒物采样技术；相对速率、产物产率、SOA 产率、新粒子生成及箱式模型等数据处理方法；以及云过程、海–气界面和冰冻圈–大气界面等界面过程的研究应用；最后总结提高模拟舱实验稳健性的方向。全书配有大量装置示意图、实验数据图与汇总表，并列出详尽的参考文献。
  #v(0.8em)
  #text(size: 9pt, fill: luma(90))[中图分类号：X51　｜　学科：大气科学 · 环境科学 · 大气化学]
  #v(1fr)
]

#let copyright_page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em, spacing: 0.6em)
  #set text(size: 9.4pt, fill: luma(40))
  #v(0.3cm)
  #text(size: 11pt, weight: "bold", fill: accent)[版权说明]
  #v(0.4em)
  #line(length: 100%, stroke: 0.5pt + luma(170))
  #v(0.6em)
  原书名：A Practical Guide to Atmospheric Simulation Chambers\
  编　者：Jean-François Doussin、Hendrik Fuchs、Astrid Kiendler-Scharr、Paul Seakins、John Wenger\
  出版：Springer Nature Switzerland AG，Cham，Switzerland，2023\
  ISBN：978-3-031-22276-4（纸本）／978-3-031-22277-1（电子版）\
  DOI：10.1007/978-3-031-22277-1\
  版权：© 2023 The Editor(s) (if applicable) and The Author(s)。本书为开放获取出版物，依据 Creative Commons Attribution 4.0 International License（CC BY 4.0，http://creativecommons.org/licenses/by/4.0/）授权。\
  资助：本研究得到欧盟“地平线 2020”研究与创新计划 EUROCHAMP-2020 基础设施活动资助（资助协议号 730997）。\
  中文书名：大气模拟舱实用指南\
  译者：坟头草\
  中文版说明：本译本依据原著开放获取版本翻译。图、表、公式编号与原著保持一致；参考文献保留原书著录形式。原书封面图片：于利希研究中心 SAPHIR 户外模拟舱（© Forschungszentrum Jülich/Sascha Kreklau）。\
  免责声明：原著中使用的通用描述性名称、注册名称、商标、服务标记等，即使未特别声明，也不意味着其不受相关保护法律和法规的约束。出版者、作者和编者相信书中的建议和信息在出版之日是真实准确的，但不对其作任何明示或默示的担保。\
  #v(1fr)
]
