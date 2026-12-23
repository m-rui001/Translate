// ============================================================
//  《战后意大利与英国之间的建筑：交流与跨文化影响》中文译本 —— 版式与组件
//  Post-war Architecture between Italy and the UK: Exchanges and
//  transcultural influences (UCL Press, 2021)
//  Typst 0.15.1
// ============================================================

#let chapstate = state("chap", none)

#let accent = rgb("#1f3a5f")
#let accent2 = rgb("#3c5a7d")
#let accent-soft = rgb("#eef2f6")
#let ink-soft = luma(95)
#let rule-gray = luma(178)

#let book(body) = {
  set document(
    title: "战后意大利与英国之间的建筑：交流与跨文化影响",
    author: "洛伦佐·奇卡雷利、克莱尔·梅尔休伊什 编；坟头草 译",
    keywords: "建筑史, 战后建筑, 意大利, 英国, 文化交流, 城市规划, 现代建筑",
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
            align(left)[战后意大利与英国之间的建筑],
            align(right)[#st],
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

  // 一级标题（章）
  show heading.where(level: 1): it => block(
    width: 100%,
    above: 0.7em,
    below: 1.25em,
    breakable: false,
    {
      set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
      text(size: 17.5pt, fill: accent, it.body)
      v(0.42em)
      line(length: 100%, stroke: 1.1pt + accent)
    },
  )
  // 二级标题（节）
  show heading.where(level: 2): it => block(
    width: 100%, above: 1.15em, below: 0.55em, breakable: false,
    text(size: 12.8pt, fill: accent, it.body),
  )
  // 三级标题
  show heading.where(level: 3): it => block(
    width: 100%, above: 0.95em, below: 0.42em, breakable: false,
    text(size: 11.2pt, fill: accent2, it.body),
  )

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
  context { chapstate.update(title) }
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true, [第#(num)章　#title])
}

// ---------- 部标题 ----------
#let part-page(num, title, en) = {
  pagebreak(weak: true)
  block(height: 18cm, width: 100%, {
    v(6.5cm)
    set par(first-line-indent: 0pt, justify: false)
    align(center)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, fill: accent2, tracking: 0.15em)[第#num部分]
      #v(0.5cm)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[#title]
      #v(0.6cm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, fill: luma(110), style: "italic")[#en]
    ]
  })
  [#metadata((title: [第#(num)部分　#title])) <partmeta>]
  pagebreak()
}

// ---------- 节标题 ----------
#let sec(heading-text) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, heading-text)
#let sub(heading-text) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, heading-text)

// ---------- 图 ----------
#let fig(num, caption, img, width-ratio: 100%) = block(
  width: 100%,
  above: 0.85em,
  below: 0.95em,
  breakable: false,
  {
    align(center, image(img, width: width-ratio))
    v(0.35em)
    align(center, block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
      #set text(size: 9.0pt, fill: luma(55))
      #text(weight: "bold", fill: accent)[图 #num]　#caption
    ])
    [#metadata((num: num, cap: caption)) <figmeta>]
  },
)

// ---------- 参考文献 ----------
#let refitem(body, first: false) = block(
  width: 100%,
  above: if first { 0.5em } else { 2.2pt },
  below: 2.2pt,
  breakable: true,
  {
    set par(
      first-line-indent: 0pt,
      hanging-indent: 1.25em,
      justify: true,
      leading: 0.72em,
      spacing: 0.28em,
    )
    text(size: 9.0pt, font: ("Times New Roman", "Noto Serif SC"), body)
  },
)

// ---------- 注释 ----------
#let note(body) = block(
  width: 100%, above: 1.6pt, below: 1.6pt, breakable: true, {
    set par(first-line-indent: 0pt, hanging-indent: 1.35em, justify: true, leading: 0.72em, spacing: 0.25em)
    set text(size: 8.8pt, fill: luma(45))
    body
  }
)

// ---------- 索引 ----------
#let indexitem(term, refs) = block(
  width: 100%, above: 1.0pt, below: 1.0pt, breakable: true, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.2em)
    text(size: 8.5pt, font: ("Times New Roman", "Noto Serif SC"))[
      #text(weight: "bold")[#term]　#text(fill: luma(40))[#refs]
    ]
  },
)

// ---------- 插图目录 ----------
#let list-of-figures() = {
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[插图目录]
  context {
    let items = query(<figmeta>)
    set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.22em)
    for it in items {
      let pg = counter(page).at(it.location()).first()
      let val = it.value
      grid(
        columns: (3.0em, 1fr, auto),
        column-gutter: 0.45em,
        align: (left + top, left + top, right + top),
        text(size: 8.1pt, weight: "bold", fill: accent)[#val.num],
        text(size: 8.2pt)[#val.cap],
        text(size: 8.2pt)[#pg],
      )
      v(0.02em)
    }
  }
}
