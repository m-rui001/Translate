// ============================================================
//  《格林尼治皇家天文台 1881–1939》
//  Lee T. Macdonald, The Royal Observatory, Greenwich, 1881–1939
//  UCL Press, 2026 (CC BY-NC 4.0)
// ============================================================

#let accent = rgb("#1f3a5f")
#let accent2 = rgb("#8a5a2b")
#let ink-soft = luma(95)
#let rule-gray = luma(185)
#let head-font = ("Noto Sans SC", "Times New Roman")
#let body-font = ("Times New Roman", "Noto Serif SC", "SimSun")

#let book-title = "格林尼治皇家天文台 1881–1939"
#let book-subtitle = "变动世界中的天文学、天文学家与遗产"
#let book-author = "李·T. 麦克唐纳"
#let book-translator = "坟头草"

// 上标注释序号
#let sn(n) = super(text(size: 6.8pt)[#n])

// 图块：紧边界图片 + 中文图注（88% 宽、两端对齐、0.72em 行距）
#let fig(id, path, caption, width: 100%, capw: 88%) = block(width: 100%, breakable: false, above: 0.95em, below: 0.95em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image(path, width: width))
  #label("fig-" + id)
  #v(0.35em)
  #align(center)[
    #block(width: capw)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.0pt, fill: luma(45))
      #text(weight: "bold")[图 #id]　#caption
    ]
  ]
]

// 无图题号图片（用于封面等）
#let fig-plain(path, width: 100%) = align(center, image(path, width: width))

// 引用块（章首题词、正文长引文）
#let quote-block(body, source: none) = block(
  width: 100%,
  inset: (left: 1.1em, top: 0.25em, bottom: 0.25em),
  stroke: (left: 1.6pt + accent2),
  above: 0.75em, below: 0.85em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.7pt)
  #body
  #if source != none [
    #v(0.25em)
    #align(right)[#text(size: 9.0pt, fill: luma(75))[——#source]]
  ]
]

// 章首题词（居中偏左，不进正文缩进）
#let epigraph(body, source) = block(
  width: 92%, inset: (left: 1.6em, right: 1.0em, top: 0.3em, bottom: 0.4em),
  above: 0.6em, below: 1.1em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.82em)
  #set text(size: 10.0pt, style: "italic", fill: luma(55))
  #body
  #v(0.35em)
  #align(right)[#text(size: 9.2pt, style: "normal", fill: luma(70))[——#source]]
]

// 章标题：heading body 单行纯文本
#let chapter-heading(num, title) = heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
#let chapter-heading-plain(title) = heading(level: 1, outlined: true, bookmarked: true)[#title]

// 注释条目
#let note(n, body) = block(above: 0pt, below: 0.42em)[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    align: (left + top, left + top),
    text(size: 8.6pt, fill: luma(45))[#n.],
    [#set text(size: 9.0pt); #set par(first-line-indent: 0pt, justify: true, leading: 0.72em); #body],
  )
]

#let notes-heading() = heading(level: 2, outlined: true, bookmarked: true)[注释]

// 参考文献条目（悬挂两列）
#let bib-entry(body) = block(above: 0pt, below: 0.48em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.45em,
    align: (left + top, left + top),
    [],
    [#set text(size: 9.1pt); #body],
  )
]

// 索引条目
#let idx-entry(term, pages) = block(above: 0pt, below: 0.25em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #text(size: 8.8pt)[#term　#text(fill: luma(70))[#pages]]
]

// 列表（grid 两列）
#let item-list(items, marker: "•") = {
  block(above: 0.45em, below: 0.55em)[
    #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.45em, justify: true)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.55em,
      row-gutter: 0.38em,
      align: (left + top, left + top),
      ..items.map(it => (marker, it)).flatten()
    )
  ]
}

// 封面
#let cover-page() = {
  page(numbering: none, margin: (x: 1.9cm, y: 1.8cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #grid(columns: (1fr,), rows: (auto, 1fr, auto), row-gutter: 0em,
      [
        #v(0.4cm)
        #align(center)[
          #text(font: head-font, size: 10.5pt, fill: accent2, tracking: 1.2pt)[天文学史 · 科学史 · 文化遗产]
          #v(0.8em)
          #text(font: head-font, size: 30pt, weight: "bold", fill: accent)[格林尼治皇家天文台]
          #v(0.35em)
          #text(font: head-font, size: 24pt, weight: "bold", fill: accent)[1881–1939]
          #v(0.7em)
          #line(length: 38%, stroke: 1.1pt + accent2)
          #v(0.65em)
          #text(font: ("Times New Roman", "Noto Serif SC"), size: 12.5pt, fill: luma(50))[变动世界中的天文学、天文学家与遗产]
        ]
      ],
      [
        #align(center)[
          #image("figures/fig-1.1.jpg", width: 78%)
        ]
      ],
      [
        #align(center)[
          #text(size: 12pt, fill: luma(45))[李·T. 麦克唐纳　著]
          #v(0.35em)
          #text(size: 11.5pt, fill: luma(55))[坟头草　译]
          #v(0.9em)
          #text(size: 8.8pt, fill: luma(105))[UCL Press, 2026　/　CC BY-NC 4.0　/　中文译本]
        ]
      ]
    )
  ]
}

// 书名页
#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(2.4cm)
    #align(center)[
      #text(font: head-font, size: 26pt, weight: "bold", fill: accent)[格林尼治皇家天文台]
      #v(0.25em)
      #text(font: head-font, size: 18pt, weight: "bold", fill: accent2)[1881–1939]
      #v(0.85em)
      #text(size: 11.5pt, fill: luma(65))[变动世界中的天文学、天文学家与遗产]
      #v(1.6em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, fill: luma(80))[The Royal Observatory, Greenwich, 1881–1939:]
      #v(0.15em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, fill: luma(80))[Astronomy, astronomers and heritage in a changing world]
      #v(1.8em)
      #text(size: 12pt)[李·T. 麦克唐纳　著]
      #v(0.55em)
      #text(size: 11.5pt)[坟头草　译]
    ]
  ]
}

// 版权与版本说明
#let copyright-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt, leading: 0.82em)
    #set text(size: 8.8pt, fill: luma(55))
    #v(0.2cm)
    #text(font: head-font, size: 11pt, weight: "bold", fill: accent)[版权与版本说明]
    #v(0.6em)
    #grid(columns: (1fr,), row-gutter: 0.45em,
      [原著：Lee T. Macdonald, *The Royal Observatory, Greenwich, 1881–1939: Astronomy, astronomers and heritage in a changing world*. London: UCL Press, 2026.],
      [Copyright © Author, 2026. 作者保留根据《1988 年版权、外观设计与专利法》被认定为本作品作者的权利。],
      [出版者：UCL Press（伦敦大学学院），地址：Gower Street, London WC1E 6BT；免费下载：www.uclpress.co.uk。本书由格林尼治皇家博物馆与 UCL Press 联合出版。],
      [许可：Creative Commons Attribution-NonCommercial 4.0 International（CC BY-NC 4.0），#link("https://creativecommons.org/licenses/by-nc/4.0/")[creativecommons.org/licenses/by-nc/4.0/]。许可允许为非商业目的共享与改编，但须署名作者与出版者，并说明是否作出修改。],
      [原著 DOI：#link("https://doi.org/10.14324/111.9781806550456")[10.14324/111.9781806550456]],
      [ISBN：978-1-80655-043-2（精装）；978-1-80655-044-9（平装）；978-1-80655-045-6（PDF）；978-1-80655-046-3（epub）。],
      [大英图书馆 CIP 编目数据可查。],
      [中文译本由坟头草据开放获取版译出，以 Typst 排版；译文仅供学习交流，原著著作权归作者与出版者所有。],
    )
    #v(1fr)
    #align(center)[#text(size: 8.4pt, fill: luma(105))[中文译本　2026]]
  ]
}

#let book(body) = {
  set document(title: "格林尼治皇家天文台 1881–1939", author: "Lee T. Macdonald；坟头草译", keywords: ("皇家天文台", "格林尼治", "天文学史", "科学史", "文化遗产"))
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.1cm, bottom: 2.0cm),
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
    block(above: 1.0em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.2em, below: 0.55em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent2, it)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.45em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.5pt, fill: accent, it)
  ]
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
        grid(columns: (1fr, auto), align(left)[格林尼治皇家天文台 1881–1939], align(right)[#hs.last().body])
      } else {
        grid(columns: (1fr, auto), align(left)[格林尼治皇家天文台 1881–1939], align(right)[])
      }
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}
