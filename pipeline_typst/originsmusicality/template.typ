// ============================================================
//  《音乐性的起源》
//  The Origins of Musicality
//  Edited by Henkjan Honing (MIT Press, 2018)
//  中文翻译：坟头草
// ============================================================

#import "@preview/cetz:0.5.3": canvas

#let accent = rgb("#1d3a5f")
#let accent2 = rgb("#2c6e7f")
#let gold = rgb("#b5772e")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let head-font = ("Times New Roman", "Noto Sans SC", "Microsoft YaHei")
#let body-font = ("Times New Roman", "Noto Serif SC", "SimSun")

#let book-title = "音乐性的起源"
#let book-title-full = "音乐性的起源"
#let book-en = "The Origins of Musicality"
#let book-editor = "Henkjan Honing"
#let book-translator = "坟头草"

// ---------- 章标题、部分扉页、节标题 ----------
#let chapter-heading(num, title) = {
  heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
}
#let chapter-authors(names) = {
  block(above: 0.1em, below: 1.0em)[
    #set par(first-line-indent: 0pt, leading: 0.78em)
    #set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, fill: luma(75))
    #names
  ]
}
#let part-heading(num, title) = {
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第#(num)部分　#title]
}
#let sec(title) = {
  heading(level: 2, outlined: false, bookmarked: true)[#title]
}
#let subsec(title) = {
  heading(level: 3, outlined: false, bookmarked: true)[#title]
}
#let refs-heading(title: "参考文献") = {
  heading(level: 3, outlined: false, bookmarked: false)[#title]
}
#let notes-heading(title: "注释") = {
  heading(level: 3, outlined: false, bookmarked: false)[#title]
}
#let ack-heading(title: "致谢") = {
  heading(level: 3, outlined: false, bookmarked: false)[#title]
}

// ---------- 图 ----------
#let cap-common(body, capw: 88%) = {
  align(center)[
    #block(width: capw)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.2pt, fill: luma(45))
      #body
    ]
  ]
}

#let fig-block(img, num: none, caption: none, width: 100%, capw: 88%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, img)
    #if caption != none or num != none [
      #v(0.45em)
      #cap-common[
        #if num != none [#text(weight: "bold")[图 #num]　]
        #caption
      ]
    ]
  ]
}

#let fig-multi(imgs, num: none, caption: none, cols: 1, widths: none, capw: 88%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #if cols == 1 [
      #for im in imgs [ #align(center, im); #v(0.35em) ]
    ] else [
      #grid(columns: (1fr,) * cols, column-gutter: 10pt, row-gutter: 8pt, align: center + bottom, ..imgs)
    ]
    #if caption != none or num != none [
      #v(0.45em)
      #cap-common[
        #if num != none [#text(weight: "bold")[图 #num]　]
        #caption
      ]
    ]
  ]
}

// CeTZ 绘图按可用宽度缩放（上限 1.5 倍），避免缩成小块
#let cetz-draw(body, width: 82%, max-scale: 1.5) = {
  layout(size => {
    let natural = measure(body)
    let nw = natural.width
    let factor = if nw <= 0pt { 100% } else { calc.min(max-scale, size.width * width / nw) * 100% }
    align(center, scale(x: factor, y: factor, reflow: true, body))
  })
}

#let cetz-fig(drawing, num: none, caption: none, capw: 88%, draw-width: 82%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #cetz-draw(drawing, width: draw-width)
    #if caption != none or num != none [
      #v(0.45em)
      #cap-common[
        #if num != none [#text(weight: "bold")[图 #num]　]
        #caption
      ]
    ]
  ]
}

// ---------- 表 ----------
#let tbl-block(num: none, caption: none, body, capw: 88%, width: 100%) = {
  block(width: width, breakable: false, above: 0.9em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #if caption != none or num != none [
      #align(center)[
        #block(width: capw)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(font: head-font, size: 9.4pt, weight: "bold", fill: luma(40))
          #if num != none [表 #num　]
          #caption
        ]
      ]
      #v(0.4em)
    ]
    #align(center, body)
  ]
}

#let tbl-long(num: none, caption: none, body, capw: 88%) = {
  block(width: 100%, breakable: true, above: 0.9em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #if caption != none or num != none [
      #align(center)[
        #block(width: capw)[
          #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
          #set text(font: head-font, size: 9.4pt, weight: "bold", fill: luma(40))
          #if num != none [表 #num　]
          #caption
        ]
      ]
      #v(0.4em)
    ]
    #align(center, body)
  ]
}

#let tnote(body) = block(width: 88%, above: 0.45em, below: 0.2em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.6pt, fill: luma(55))
  #body
]

// ---------- 列表 ----------
#let item-list(items) = {
  block(above: 0.5em, below: 0.6em)[
    #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.5em, justify: true)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.5em,
      row-gutter: 0.42em,
      align: (right + top, left + top),
      ..items.flatten(),
    )
  ]
}
#let bullets(items) = item-list(items.map((it, i) => ("•", it)).flatten())
#let numbered(items) = item-list(items.enumerate().map(((i, it)) => (str(i + 1) + ".", it)).flatten())

// ---------- 参考文献条目 ----------
#let ref-entry(body) = {
  block(above: 1.0em, below: 0.9em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.45em,
      align: (left + top, left + top),
      [],
      [#set text(size: 9.1pt); #body],
    )
  ]
}
#let refs-list(body) = {
  block(above: 0.5em, below: 0.6em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #body
  ]
}

// ---------- 注释条目（章末注） ----------
#let note-entry(num, body) = {
  block(above: 0em, below: 0.45em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.5em,
      align: (left + top, left + top),
      [#text(size: 9.1pt)[#num]],
      [#set text(size: 9.1pt); #body],
    )
  ]
}

// ---------- 引用块 ----------
#let quote-block(body) = block(
  width: 92%,
  inset: (left: 1.1em, right: 1.1em, top: 0.35em, bottom: 0.35em),
  stroke: (left: 2pt + accent2),
  above: 0.7em,
  below: 0.7em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.6pt)
  #body
]

// ---------- 全书样式 ----------
#let book(body) = {
  set document(title: book-title-full, author: book-editor, keywords: ("音乐性", "音乐认知", "音乐起源", "生物音乐学", "进化"))
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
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
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.1em, width: 100%)[
      #set par(first-line-indent: 0pt, leading: 0.72em)
      #text(size: 18pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.25em, below: 0.8em)[
    #set par(first-line-indent: 0pt, leading: 0.75em)
    #text(size: 13pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.8em)[
    #set par(first-line-indent: 0pt, leading: 0.75em)
    #text(size: 11.5pt, fill: accent2, it)
  ]
  set math.equation(numbering: none)
  set figure(numbering: none)
  show figure.caption: it => it.body
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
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
          align(left)[音乐性的起源],
          align(right)[#hs.last().body],
        )
      } else {
        grid(columns: (1fr, auto), align(left)[音乐性的起源], align(right)[])
      }
      v(-3pt)
      line(length: 100%, stroke: 0.4pt + rule-gray)
    }
  })
  body
}

// ---------- 封面 / 扉页 ----------
#import "../_b2coverkit.typ": b2cover

#let cover-page() = b2cover((
  layout: "dark",
  motif: "soundbars",
  title-font: "serif",
  panel: rgb("#101d33"),
  panel2: rgb("#1c3352"),
  accent: rgb("#e0a458"),
  accent2: rgb("#7fb7be"),
  kicker: "MIT PRESS · 2018 · 音乐认知与生物音乐学",
  title: ("音乐性的起源",),
  sub: ("The Origins of Musicality",),
  orig: "Edited by Henkjan Honing · Foreword by W. Tecumseh Fitch",
  author: ("Henkjan Honing　编",),
  author-en: ("W. Tecumseh Fitch　序",),
  trans: "坟头草　译",
  edition: "中文全译本",
  footer: ("原著 The Origins of Musicality, edited by Henkjan Honing, The MIT Press (2018)", "译文仅供学习交流，保留原著署名"),
))

#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(3.2cm)
    #align(center)[
      #text(font: head-font, size: 25pt, weight: "bold", fill: accent)[音乐性的起源]
      #v(0.55em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 13.5pt, fill: accent2)[The Origins of Musicality]
      #v(1.2em)
      #line(length: 30%, stroke: 1pt + gold)
      #v(1.4em)
      #text(size: 11.5pt)[Henkjan Honing　编]
      #v(0.45em)
      #text(size: 10.8pt, fill: luma(70))[W. Tecumseh Fitch　序]
      #v(0.55em)
      #text(size: 11.5pt)[坟头草　译]
    ]
    #v(2.2cm)
    #pad(left: 1.2cm, right: 1.2cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.5pt, fill: luma(70))[
        本书据 Henkjan Honing 编 *The Origins of Musicality*（The MIT Press，2018；ISBN 978-0-262-03745-7）译出。全书由导论、三组专题研究与历史案例共十四章构成，汇集认知生物学、认知神经科学、动物认知、民族音乐学、分子遗传学、人类学、发展心理学与计算认知等领域的国际学者，围绕音乐性的构成要素、比较研究路径、生物与遗传基础、结构建模及研究史展开，系统勾勒出"音乐性的起源"这一新兴交叉领域的研究议程。
        译文力求忠实原文，术语以中文音乐学、心理学与神经科学惯用法为准；疏漏之处敬请读者指正。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

#let imprint-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    #v(2.5cm)
    #align(center)[
      #text(font: head-font, size: 12pt, weight: "bold", fill: accent)[版权与版本说明]
    ]
    #v(1.2em)
    #pad(left: 1.0cm, right: 1.0cm)[
      #set text(size: 9.4pt, fill: luma(55))
      原书名：#text(font: ("Times New Roman", "Noto Serif SC"))[The Origins of Musicality]
      \ 编者：Henkjan Honing
      \ 序言：W. Tecumseh Fitch
      \ 原出版社：The MIT Press（Cambridge, Massachusetts；London, England）
      \ 出版年份：2018
      \ 精装 ISBN：978-0-262-03745-7；电子书 ISBN：978-0-262-34453-1
      \ 美国国会图书馆控制号：LCCN 2017033345
      \ 原著版权：© 2018 Massachusetts Institute of Technology
      #v(0.9em)
      中文译名：《音乐性的起源》
      \ 译者：坟头草
      \ 版式：Typst（A4）
      \ 译文仅供学习、研究与交流之用，保留原著署名；原著版权归 Massachusetts Institute of Technology 所有。
    ]
    #v(1fr)
    #align(center)[#text(size: 8.8pt, fill: luma(110))[坟头草译　2026]]
  ]
}

// ---------- 目录页 ----------
#let toc-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt, justify: false)
    #v(1.2cm)
    #align(center)[#text(font: head-font, size: 21pt, weight: "bold", fill: accent)[目　录]]
    #v(0.7em)
    #line(length: 24%, stroke: 0.8pt + gold)
    #v(1.1em)
    #set text(size: 10pt)
    #outline(title: none, depth: 2, indent: auto)
  ]
}
