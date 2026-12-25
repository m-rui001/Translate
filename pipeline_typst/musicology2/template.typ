// ============================================================
//  《开放获取音乐学（第二卷）》
//  Open Access Musicology, Volume Two
//  Eds. Daniel Barolsky & Louis Epstein (Lever Press, 2022)
// ============================================================

#let accent = rgb("#4a2a5a")
#let accent2 = rgb("#7a4a8c")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let head-font = ("Noto Sans SC", "Times New Roman")
#let body-font = ("Times New Roman", "Noto Serif SC", "SimSun")

#let book-title = "开放获取音乐学（第二卷）"
#let book-short = "开放获取音乐学"
#let book-subtitle = "第二卷"
#let book-en = "Open Access Musicology, Volume Two"
#let book-editors = "丹尼尔·巴罗尔斯基、路易斯·爱泼斯坦"
#let book-translator = "坟头草"

// 正文内注释序号上标
#let n(x) = super(str(x))

// 图块：紧边界图片 + 中文图注（88% 宽、两端对齐、0.72em 行距）
#let fig-block(img, caption, capw: 88%, above: 0.9em, below: 0.95em) = {
  block(width: 100%, breakable: false, above: above, below: below)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, img)
    #if caption != none and caption != "" [
      #v(0.45em)
      #align(center)[
        #block(width: capw, align(left)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(size: 9.2pt, fill: luma(45))
          #caption
        ])
      ]
    ]
  ]
}

#let fig-img(path, caption, width: 100%, capw: 88%) = fig-block(image(path, width: width), caption, capw: capw)

// 同一图号的多段谱例/图像纵向拼合
#let fig-stack(paths, caption, width: 100%, gap: 0.28em, capw: 88%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #for i in range(paths.len()) [
      #align(center, image(paths.at(i), width: width))
      #if i < paths.len() - 1 [ #v(gap) ]
    ]
    #if caption != none and caption != "" [
      #v(0.45em)
      #align(center)[
        #block(width: capw, align(left)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(size: 9.2pt, fill: luma(45))
          #caption
        ])
      ]
    ]
  ]
}

// 多面板图：整组同页，cols 列网格
#let fig-grid(paths, cols: 2, caption, width: 100%, gutter: 8pt, capw: 88%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #grid(columns: (1fr,) * cols, column-gutter: gutter, row-gutter: 6pt, align: center,
      ..paths.map(p => image(p, width: width)))
    #if caption != none and caption != "" [
      #v(0.45em)
      #align(center)[
        #block(width: capw, align(left)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(size: 9.2pt, fill: luma(45))
          #caption
        ])
      ]
    ]
  ]
}

// 表格块：中文表题在上 + 表格
#let tbl-block(caption, body, capw: 90%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #if caption != none and caption != "" [
      #align(center)[
        #block(width: capw, align(left)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(font: head-font, size: 9.4pt, weight: "bold", fill: luma(40))
          #caption
        ])
      ]
      #v(0.45em)
    ]
    #align(center, body)
  ]
}

#let tnote(body) = block(width: 88%, above: 0.4em, below: 0.2em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.6pt, fill: luma(55))
  #body
]

// 列表：grid 两列，自动标记
#let item-list(items, marker: "•", marker-col: auto, marker-align: left) = {
  block(above: 0.45em, below: 0.55em)[
    #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.45em, justify: true)
    #grid(
      columns: (marker-col, 1fr),
      column-gutter: 0.55em,
      row-gutter: 0.42em,
      align: (marker-align + top, left + top),
      ..items.map(it => (marker, it)).flatten()
    )
  ]
}

#let bullets(items) = item-list(items, marker: "•", marker-col: auto)

// 引用块
#let quote-block(body, source: none) = block(
  width: 92%,
  inset: (left: 1.1em, right: 1.1em, top: 0.35em, bottom: 0.35em),
  stroke: (left: 2pt + accent2),
  above: 0.7em,
  below: 0.7em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.6pt)
  #body
  #if source != none [
    #v(0.25em)
    #text(size: 9pt, fill: luma(80))[——#source]
  ]
]

// 双语诗歌/歌词行（德文—中文等），两列对齐
#let verse-pairs(pairs) = block(above: 0.55em, below: 0.65em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
  #set text(size: 9.7pt)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.2em,
    row-gutter: 0.32em,
    align: (left + top, left + top),
    ..pairs.flatten()
  )
]

// 注释列表：编号 + 内容，悬挂两列
#let note-list(notes) = {
  block(above: 0.45em, below: 0.5em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #for i in range(notes.len()) {
      let num = notes.at(i).at(0)
      let body = notes.at(i).at(1)
      block(above: 0pt, below: 0.42em)[
        #grid(
          columns: (auto, 1fr),
          column-gutter: 0.45em,
          align: (left + top, left + top),
          [#text(size: 8.8pt)[[#num]]],
          [#set text(size: 9.2pt); #body],
        )
      ]
    }
  ]
}

// 参考文献/书目条目：悬挂两列
#let ref-entry(body) = block(above: 0pt, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    align: (left + top, left + top),
    [],
    [#set text(size: 9.3pt); #body],
  )
]

// 章标题：单行纯文本，进入目录与书签
#let chapter-heading(num, title) = {
  heading(level: 1)[第 #num 章　#title]
}

#let front-heading(title) = {
  heading(level: 1, numbering: none)[#title]
}

// 作品信息（作者署名等）
#let byline(body) = block(above: 0.1em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#text(font: ("Times New Roman", "Noto Serif SC"), size: 11.5pt, fill: luma(65))[#body]]
]

#let access-note(body) = block(width: 92%, above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #set text(size: 9.2pt, fill: luma(75))
  #body
]

#let book(body) = {
  set document(title: "开放获取音乐学（第二卷）", author: book-editors, keywords: ("音乐学", "民族音乐学", "音乐史", "开放获取"))
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.15cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: body-font,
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
  set heading(numbering: none, outlined: true, bookmarked: true)
  show heading: set text(font: head-font, weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 18pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.2em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent2, it)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.5pt, fill: accent, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.8pt, fill: accent2, it)
  ]
  set math.equation(numbering: none)
  set figure(numbering: none)
  show figure.caption: it => it.body
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.4pt)
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: ink-soft)
      if hs.len() > 0 {
        grid(
          columns: (1fr, auto),
          align(left)[开放获取音乐学（第二卷）],
          align(right)[#hs.last().body],
        )
      } else {
        grid(columns: (1fr, auto), align(left)[开放获取音乐学（第二卷）], align(right)[])
      }
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

#let cover-page() = {
  page(numbering: none, margin: (x: 2cm, y: 2cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(3.6cm)
    #text(font: head-font, size: 11.5pt, fill: accent2, tracking: 1.8pt)[音乐学 · 民族音乐学 · 开放获取]
    #v(0.5em)
    #text(font: head-font, size: 34pt, weight: "bold", fill: accent)[开放获取音乐学]
    #v(0.25em)
    #text(font: head-font, size: 22pt, weight: "bold", fill: accent2)[第二卷]
    #v(1.0em)
    #line(length: 46%, stroke: 1.2pt + accent2)
    #v(1.0em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, fill: luma(60))[Open Access Musicology]
    #v(0.25em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, fill: luma(70))[Volume Two]
    #v(3.0em)
    #text(size: 12pt, fill: luma(55))[丹尼尔·巴罗尔斯基　·　路易斯·爱泼斯坦　编]
    #v(0.55em)
    #text(size: 12pt, fill: luma(55))[坟头草　译]
    #v(1fr)
    #text(size: 9pt, fill: luma(105))[Lever Press, 2022 / CC BY-NC-ND 4.0]
    #v(0.25em)
    #text(size: 9pt, fill: luma(105))[译文仅供学习交流，保留原著署名]
  ]
}

#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(2.6cm)
    #align(center)[
      #text(font: head-font, size: 24pt, weight: "bold", fill: accent)[开放获取音乐学]
      #v(0.25em)
      #text(font: head-font, size: 16pt, weight: "bold", fill: accent2)[第二卷]
      #v(0.85em)
      #text(size: 10.5pt, fill: luma(80))[Open Access Musicology, Volume Two]
      #v(1.8em)
      #text(size: 11pt)[丹尼尔·巴罗尔斯基　·　路易斯·爱泼斯坦　编]
      #v(0.5em)
      #text(size: 11pt)[坟头草　译]
    ]
    #v(1.4cm)
    #pad(left: 1.2cm, right: 1.2cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.5pt, fill: luma(70))[
        本书据 Daniel Barolsky 与 Louis Epstein 所编 *Open Access Musicology, Volume Two*（Lever Press，2022；开放获取版 #link("https://doi.org/10.3998/mpub.12714424")[doi.org/10.3998/mpub.12714424]）译出。原著以 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0）许可发布。
        全书收录六篇音乐学与民族音乐学论文及前言、致谢，涉及拉丁美洲古典音乐的去殖民化、民族志知识的数字人文呈现、启蒙时代女性音乐沙龙、异域音乐想象中“装饰”的种族化、十六世纪复调音乐的调式范式，以及瓦格纳指挥美学中的反犹主义。译文力求忠实原文，术语与表述以中文学术惯用法为准；疏漏之处敬请读者指正。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

#let copyright-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt, leading: 0.82em)
    #set text(size: 8.8pt, fill: luma(55))
    #v(0.2cm)
    #text(font: head-font, size: 11pt, weight: "bold", fill: accent)[版权与版本说明]
    #v(0.6em)
    #grid(columns: (1fr,), row-gutter: 0.45em,
      [原著：Daniel Barolsky and Louis Epstein, eds., *Open Access Musicology, Volume Two*. Amherst, MA: Lever Press, 2022.],
      [Copyright © 2022 by Louis Epstein and Daniel Barolsky.],
      [出版者：Lever Press（leverpress.org），与 Michigan Publishing 合作出版。],
      [许可：Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0）。许可协议见 #link("https://creativecommons.org/licenses/by-nc-nd/4.0/")[creativecommons.org/licenses/by-nc-nd/4.0/]。],
      [DOI: #link("https://doi.org/10.3998/mpub.12714424")[10.3998/mpub.12714424]],
      [纸本 ISBN：978-1-64315-049-9；开放获取 ISBN：978-1-64315-050-5。],
      [美国国会图书馆控制号：2020564054。],
      [开放获取多媒体资源（音频、视频与图像示例）见 Fulcrum 平台上的原著在线版本。],
      [中文译本由坟头草据开放获取版译出，以 Typst 排版；译文仅供学习交流，原著著作权归原作者与出版者所有。],
    )
    #v(1fr)
    #align(center)[#text(size: 8.4pt, fill: luma(105))[中文译本　2026]]
  ]
}
