// ============================================================
//  《伊朗考古：从旧石器时代到阿契美尼德帝国》中文译本 —— 版式与组件
//  Roger Matthews & Hassan Fazeli Nashli, The Archaeology of Iran
//  from the Palaeolithic to the Achaemenid Empire (Routledge, 2022)
//  Typst 0.15.1
// ============================================================

#let chapstate = state("chap", none)

#let accent = rgb("#6d3b1e")
#let accent2 = rgb("#8a5229")
#let accent-soft = rgb("#f6f1ea")
#let ink-soft = luma(95)
#let rule-gray = luma(178)

#let book(body) = {
  set document(
    title: "伊朗考古：从旧石器时代到阿契美尼德帝国",
    author: "罗杰·马修斯、哈桑·法泽利·纳什利 著；坟头草 译",
    keywords: "伊朗, 考古学, 旧石器时代, 新石器时代, 青铜时代, 铁器时代, 阿契美尼德",
  )
  set page(
    paper: "a4",
    margin: (inside: 2.05cm, outside: 1.85cm, top: 2.05cm, bottom: 1.95cm),
    numbering: "1",
    number-align: center,
    header: context {
      let st = chapstate.at(here())
      if st != none {
        let onstart = query(heading.where(level: 1)).any(h => h.location().page() == here().page())
        if not onstart {
          set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.9pt, fill: ink-soft)
        grid(
          columns: (1fr, auto),
          align(left)[伊朗考古：从旧石器时代到阿契美尼德帝国],
          align(right)[#st.title],
        )
          v(-2pt)
          line(length: 100%, stroke: 0.4pt + rule-gray)
        }
      }
    },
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
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.4em)

  // 章标题（一级）：标题体只含单行纯文本
  show heading.where(level: 1): it => block(
    width: 100%,
    above: 0.9em,
    below: 1.35em,
    breakable: false,
    {
      set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
      text(size: 17.5pt, fill: accent, it.body)
      v(0.42em)
      line(length: 100%, stroke: 1.1pt + accent)
    },
  )
  // 节标题（二级）
  show heading.where(level: 2): it => block(
    width: 100%, above: 1.15em, below: 0.55em, breakable: false,
    text(size: 13.0pt, fill: accent, it.body),
  )
  // 小节标题（三级）
  show heading.where(level: 3): it => block(
    width: 100%, above: 0.95em, below: 0.42em, breakable: false,
    text(size: 11.4pt, fill: accent2, it.body),
  )
  // 四级标题
  show heading.where(level: 4): it => block(
    width: 100%, above: 0.8em, below: 0.32em, breakable: false,
    text(size: 10.6pt, fill: luma(45), style: "italic", it.body),
  )

  // 脚注
  set footnote(numbering: "1")
  show footnote.entry: it => block(width: 100%, above: 0.35em, below: 0.3em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
    #set text(size: 8.6pt, fill: luma(55))
    #it
  ]
  show link: set text(fill: accent)
  body
}

// ---------- 章标题 ----------
#let chapter-heading(num, title) = {
  context { chapstate.update((title: title)) }
  pagebreak(weak: true)
  [#heading(level: 1, numbering: none, outlined: true, bookmarked: true, [第#(num)章　#title]) <chaphead>]
}

// ---------- 节标题 ----------
#let sec-heading(level, body) = heading(level: level, numbering: none, outlined: true, bookmarked: true, body)

// ---------- 图：整块不可断页，图注 88% 宽、0.72em 行距 ----------
#let fig(num, caption, img, width-ratio: 100%) = block(
  width: 100%,
  above: 0.85em,
  below: 0.95em,
  breakable: false,
  {
    align(center, image(img, width: width-ratio))
    v(0.22em)
    align(center, block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
      #set text(size: 9.0pt, fill: luma(55))
      #text(weight: "bold", fill: accent)[图 #num]　#caption
    ])
    [#metadata((num: num, cap: caption)) <figmeta>]
  },
)

// 仅用于没有图片时的占位（正常不应出现）
#let figph(num) = box(width: 80%, height: 4cm, stroke: 0.5pt + rule-gray, align(center + horizon, text(fill: rule-gray)[图 #num]))

// ---------- 表 ----------
#let tabcaption(num, caption) = align(center, block(width: 92%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.35em)
  #set text(size: 9.0pt, fill: luma(50))
  #text(weight: "bold", fill: accent)[表 #num]　#caption
])

#let tabblock(num, caption, body) = block(
  width: 100%,
  above: 0.9em,
  below: 1.0em,
  breakable: true,
  {
    tabcaption(num, caption)
    v(0.38em)
    align(center, body)
    v(0.15em)
    [#metadata((num: num, cap: caption)) <tabmeta>]
  },
)

// 表格单元格样式
#let tcell(body) = text(size: 8.4pt, body)
#let thead(body) = text(size: 8.4pt, weight: "bold", fill: accent, body)

// ---------- 列表 ----------
#let bulletlist(items) = grid(
  columns: (1.1em, 1fr),
  column-gutter: 0.35em,
  row-gutter: 0.38em,
  align: (left + top, left + top),
  ..items.map(item => ([•], item)).flatten(),
)

#let numlist(items) = grid(
  columns: (1.8em, 1fr),
  column-gutter: 0.35em,
  row-gutter: 0.35em,
  align: (right + top, left + top),
  ..items.map(((i, item)) => (text(size: 9.8pt)[#(i).], item)).flatten(),
)

// ---------- 参考文献条目（悬挂缩进） ----------
#let refitem(body) = block(
  width: 100%,
  above: 1.8pt,
  below: 1.8pt,
  breakable: true,
  {
    par(
      first-line-indent: 0pt,
      hanging-indent: 1.25em,
      justify: true,
      leading: 0.72em,
      spacing: 0.28em,
    )[
      #text(size: 8.9pt, font: ("Times New Roman", "Noto Serif SC"), body)
    ]
  },
)

// ---------- 索引条目 ----------
#let indexitem(term, refs) = block(
  width: 100%,
  above: 1.0pt,
  below: 1.0pt,
  breakable: true,
  {
    set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.2em)
    text(size: 8.5pt, font: ("Times New Roman", "Noto Serif SC"))[
      #text(weight: "bold")[#term]　#text(fill: luma(40))[#refs]
    ]
  },
)

// ---------- 插图目录 / 表格目录（基于元数据自动生成） ----------
#let list-of-figures() = {
  heading(level: 1, numbering: none, [插图目录])
  context {
    let items = query(<figmeta>)
    set par(first-line-indent: 0pt, justify: false, leading: 0.74em, spacing: 0.34em)
    for it in items {
      let pg = counter(page).at(it.location()).first()
      let v = it.value
      grid(
        columns: (3.0em, 1fr, auto),
        column-gutter: 0.5em,
        align: (left + top, left + top, right + top),
        text(size: 8.8pt, weight: "bold", fill: accent)[图 #v.num],
        text(size: 8.8pt)[#v.cap],
        text(size: 8.8pt)[#pg],
      )
    }
  }
}

#let list-of-tables() = {
  heading(level: 1, numbering: none, [表格目录])
  context {
    let items = query(<tabmeta>)
    set par(first-line-indent: 0pt, justify: false, leading: 0.74em, spacing: 0.4em)
    for it in items {
      let pg = counter(page).at(it.location()).first()
      let v = it.value
      grid(
        columns: (3.0em, 1fr, auto),
        column-gutter: 0.5em,
        align: (left + top, left + top, right + top),
        text(size: 8.8pt, weight: "bold", fill: accent)[表 #v.num],
        text(size: 8.8pt)[#v.cap],
        text(size: 8.8pt)[#pg],
      )
    }
  }
}

// ---------- 章首装饰/章前引语（备用） ----------
#let chapterquote(body) = block(
  width: 86%,
  above: 0.8em,
  below: 1.0em,
  inset: (left: 1.1em),
  stroke: (left: 1.5pt + accent),
  breakable: false,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    set text(size: 9.4pt, fill: luma(70))
    body
  },
)

// ---------- 表格占位（待替换为真实重排表格） ----------
#let tabplaceholder(num, caption) = block(
  width: 100%, above: 0.9em, below: 1.0em, breakable: false,
  {
    tabcaption(num, caption)
    v(0.5em)
    align(center, box(width: 70%, height: 2.2cm, stroke: 0.5pt + rule-gray, align(center + horizon, text(fill: rule-gray, size: 9pt)[表 #num（重排中）])))
    [#metadata((num: num, cap: caption)) <tabmeta>]
  },
)
