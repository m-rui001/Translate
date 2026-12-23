// ============================================================
//  《人类基因组使用指南》中文译本 —— 版式与组件
//  Jonathan K. Pritchard, An Owner's Guide to the Human Genome
// ============================================================

#let accent = rgb("#1f4e5f")
#let accent2 = rgb("#2f6f8f")
#let ink-soft = luma(95)
#let rule-gray = luma(180)

#let book(body) = {
  set document(
    title: "人类基因组使用指南：人类群体遗传学、变异与疾病导论",
    author: "Jonathan K. Pritchard",
  )
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.9cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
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
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.3em, below: 1.3em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false)
      #text(size: 19pt, fill: accent, it)
      #v(0.3em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.62em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 13.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.4em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 10.8pt, fill: accent2, it)
  ]
  show raw.where(block: true): set text(size: 8.3pt)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(247),
    inset: (left: 9pt, right: 9pt, top: 6pt, bottom: 6pt),
    radius: 2pt,
    above: 0.55em,
    below: 0.65em,
    breakable: true,
    it,
  )
  set math.equation(numbering: none)
  set math.equation(block: true, supplement: none)
  show math.equation.where(block: true): it => block(
    width: 100%,
    above: 0.75em,
    below: 0.75em,
    align(center, it),
  )
  set page(header: context {
    let cur = here().page()
    if cur > 3 {
      let hs = query(heading.where(level: 1).before(here()))
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: ink-soft)
      grid(
        columns: (1fr, auto),
        align(left)[人类基因组使用指南],
        align(right)[#if hs.len() > 0 { hs.last().body }],
      )
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

#let fitimg(src, width: 80%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

// 图块：图片/绘图 + 图注（88% 宽、两端对齐、0.72em 行距）
#let fig(id, body, caption, source: none) = {
  block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #set par(first-line-indent: 0pt)
    #align(center, body)
    #if id != none or caption != none [
      #v(0.35em)
      #align(center)[
        #block(width: 88%)[
          #set align(left)
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(size: 9.2pt, fill: luma(55))
          #if id != none [#text(weight: "bold")[图 #id]　]
          #caption
          #if source != none [ #text(size: 8.5pt, fill: luma(90))[（#source）]]
        ]
      ]
    ]
  ]
}

// 表块
#let tab(id, body, caption, source: none) = {
  block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #set par(first-line-indent: 0pt)
    #align(center, body)
    #v(0.35em)
    #align(center)[
      #block(width: 88%)[
        #set align(left)
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
        #set text(size: 9.2pt, fill: luma(55))
        #if id != none [#text(weight: "bold")[表 #id]　]
        #caption
        #if source != none [ #text(size: 8.5pt, fill: luma(90))[（#source）]]
      ]
    ]
  ]
}

// 列表（grid 两列）
#let glist(items, marker: (i) => [#(i).]) = {
  block(width: 100%, above: 0.6em, below: 0.6em)[
    #set par(first-line-indent: 0pt, leading: 0.82em)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.5em,
      row-gutter: 0.35em,
      align: (left + top, left + top),
      ..items.enumerate().map(((i, it)) => (marker(i), it)).flatten()
    )
  ]
}

#let blist(..items) = glist(items.pos(), marker: (i) => sym.bullet)
#let nlist(..items) = glist(items.pos(), marker: (i) => [#(i + 1).])

// 边注 / 旁注
#let sidenote(body) = {
  block(
    width: 100%,
    fill: luma(248),
    stroke: (left: 1.5pt + luma(185)),
    inset: (left: 9pt, right: 8pt, top: 5pt, bottom: 5pt),
    radius: 1pt,
    breakable: true,
    above: 0.7em,
    below: 0.7em,
  )[
    #set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
    #set text(size: 9pt, fill: luma(65))
    #body
  ]
}

// 可选框 / 主题框
#let keybox(title, body, color: accent2) = {
  block(
    width: 100%,
    fill: rgb("#eef4f8"),
    stroke: (left: 2.2pt + color),
    inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt),
    radius: 2pt,
    breakable: true,
    above: 0.85em,
    below: 0.85em,
  )[
    #set par(first-line-indent: 0pt, leading: 0.82em, justify: true)
    #if title != none [
      #text(weight: "bold", fill: color, size: 9.8pt)[#title]
      #v(0.25em)
    ]
    #set par(first-line-indent: (amount: 2em, all: true))
    #body
  ]
}

// 章首导语
#let lead(body) = {
  block(width: 100%, above: 0.4em, below: 1.0em)[
    #set par(first-line-indent: 0pt, leading: 0.8em, justify: true)
    #set text(size: 10pt, style: "italic", fill: luma(45))
    #body
  ]
}

// 章标题（单行纯文本，进入目录与书签）
#let chapter(num, title, en: none) = {
  heading(level: 1)[第 #num 章　#title]
  if en != none [
    #align(center)[
      #set par(first-line-indent: 0pt)
      #text(size: 9pt, fill: luma(110), style: "italic")[#en]
    ]
  ]
}

// 节标题（单行）
#let sec(title) = heading(level: 2)[#title]
#let subsec(title) = heading(level: 3)[#title]

// 参考文献条目（grid 两列）
#let refs(..items) = {
  block(width: 100%, above: 0.5em, below: 0.7em)[
    #set par(first-line-indent: 0pt, leading: 0.74em, justify: true)
    #set text(size: 9.3pt)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.45em,
      row-gutter: 0.3em,
      align: (left + top, left + top),
      ..items.pos().flatten()
    )
  ]
}

#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(4.3cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 12pt, fill: accent2, tracking: 2pt)[斯坦福大学 · 群体遗传学讲义]
      #v(0.6em)
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 33pt, weight: "bold", fill: accent)[人类基因组]
      #v(0.25em)
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 33pt, weight: "bold", fill: accent)[使用指南]
      #v(1.0em)
      #line(length: 42%, stroke: 1.2pt + accent2)
      #v(1.0em)
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 13pt, fill: luma(55))[人类群体遗传学、变异与疾病导论]
      #v(0.6em)
      #text(font: "Times New Roman", size: 13.5pt, fill: luma(65))[An Owner's Guide to the Human Genome]
      #v(0.35em)
      #text(font: "Times New Roman", size: 11pt, fill: luma(80))[An Introduction to Human Population Genetics, Variation and Disease]
    ]
    #v(3.2em)
    #align(center)[
      #text(size: 12.5pt)[Jonathan K. Pritchard　著]
      #v(0.45em)
      #text(size: 12pt)[坟头草　译]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(110))[Stanford University · 2023–2026 在线版（第 1–3 部分已出版，第 4 部分为预发布草稿）]
      #v(0.3em)
      #text(size: 9pt, fill: luma(110))[CC BY 4.0]
    ]
  ]
}

#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(2.8cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[人类基因组使用指南]
      #v(0.6em)
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 13pt, fill: luma(60))[人类群体遗传学、变异与疾病导论]
      #v(1.6em)
      #text(size: 10.5pt, fill: luma(80))[An Owner's Guide to the Human Genome: An Introduction to Human Population Genetics, Variation and Disease]
      #v(2.0em)
      #text(size: 11.5pt)[Jonathan K. Pritchard　著]
      #v(0.45em)
      #text(size: 11.5pt)[坟头草　译]
    ]
    #v(1.4cm)
    #pad(left: 1.2cm, right: 1.2cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em, justify: true)
      #text(size: 9.5pt, fill: luma(70))[
        本书据 Jonathan K. Pritchard 所著 *An Owner's Guide to the Human Genome: An Introduction to Human Population Genetics, Variation and Disease*（Stanford University）译出。
        原书在线发布于 #link("https://web.stanford.edu/group/pritchardlab/HGbook.html")[web.stanford.edu/group/pritchardlab/HGbook.html]，原书材料以 CC BY 4.0 许可协议发布。
      ]
      #v(0.7em)
      #text(size: 9.5pt, fill: luma(70))[
        *翻译底本说明：*第 1 部分与第 2 部分采用 2023 年 9 月发布版；第 3 部分采用 V1.1 发布版（2024 年 4 月/9 月）；第 4 部分采用 2026 年 6 月网站在线版（4.1 为 *StarterPackTraits*，4.2–4.9 为作者 Dropbox 上标注为 Notes / Mature Draft / Early Draft 的预发布稿）。
      ]
      #v(0.7em)
      #text(size: 9.5pt, fill: luma(70))[
        译文按原书章节结构重排为单栏中文版面；数学公式以 Typst 数学重排；位图数据图取自原书并紧边界裁切；示意图与关键概念图以 CeTZ 重绘为中文标注。图、表、公式编号沿用原书章节编号。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}
