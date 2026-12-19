// ============================================================
//  《现代生物学中的现代统计学》中文译本 —— 版式与自定义组件
//  Modern Statistics for Modern Biology (Holmes & Huber)
// ============================================================

#let accent = rgb("#1f4e5f")
#let accent2 = rgb("#2f6f8f")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let box-bg = luma(247)

#let callout-colors = (
  note: (rgb("#eef4f8"), rgb("#2f6f8f")),
  warning: (rgb("#fdf5e6"), rgb("#c07a1a")),
  important: (rgb("#fdeeee"), rgb("#b03a3a")),
  tip: (rgb("#eef7f0"), rgb("#2e7d4f")),
  caution: (rgb("#fdeeee"), rgb("#b03a3a")),
)

#let callout(kind, title, body) = {
  let cols = callout-colors.at(kind, default: callout-colors.note)
  block(
    width: 100%,
    fill: cols.at(0),
    stroke: (left: 2.2pt + cols.at(1)),
    inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt),
    radius: 2pt,
    breakable: true,
    above: 0.85em,
    below: 0.85em,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em, justify: true)
    #if title != none [
      #text(weight: "bold", fill: cols.at(1), size: 10pt)[#title]
      #v(0.25em)
    ]
    #body
  ]
}

#let aside-note(body) = {
  block(
    width: 100%,
    fill: luma(249),
    stroke: (left: 1.5pt + luma(190)),
    inset: (left: 9pt, right: 8pt, top: 5pt, bottom: 5pt),
    radius: 1pt,
    breakable: true,
    above: 0.6em,
    below: 0.6em,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    #set text(size: 9pt, fill: luma(70))
    #body
  ]
}

#let fig-block(images, caption, subcaps: ()) = {
  block(
    width: 100%,
    breakable: false,
    above: 1.0em,
    below: 1.0em,
  )[
    #set par(first-line-indent: 0pt, justify: false)
    #if images.len() == 1 [
      #align(center, images.at(0))
    ] else if images.len() == 2 [
      #grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom, ..images)
    ] else [
      #grid(columns: (1fr,) * images.len(), column-gutter: 6pt, align: center + bottom, ..images)
    ]
    #if caption != none [
      #v(0.45em)
      #align(center)[
        #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
        #text(size: 9pt, fill: luma(55))[#caption]
      ]
    ]
  ]
}

#let book(body) = {
  set document(title: "现代生物学中的现代统计学", author: "Susan Holmes, Wolfgang Huber")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.3pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 1.0em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.35em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 20pt, fill: accent, it)
      #v(0.32em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.35em, below: 0.68em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.5pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.6pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.4em)[
    #set par(first-line-indent: 0pt)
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
  show raw.where(block: false): it => box(
    fill: luma(243),
    inset: (x: 2.5pt, y: 0.5pt),
    radius: 1.5pt,
    text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 0.9em, it),
  )
  set math.equation(numbering: none)
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      set text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 8pt, fill: ink-soft)
      if hs.len() > 0 {
        grid(
          columns: (1fr, auto),
          align(left)[现代生物学中的现代统计学],
          align(right)[#hs.last().body],
        )
      } else {
        grid(
          columns: (1fr, auto),
          align(left)[现代生物学中的现代统计学],
          align(right)[],
        )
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
    #v(5.2cm)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 12pt, fill: accent2, tracking: 2pt)[现代生物学中的]
    #v(0.4em)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 34pt, weight: "bold", fill: accent)[现代统计学]
    #v(1.2em)
    #line(length: 42%, stroke: 1.2pt + accent2)
    #v(1.2em)
    #text(font: "Times New Roman", size: 15pt, fill: luma(60))[Modern Statistics for Modern Biology]
    #v(3.8em)
    #text(size: 12pt, fill: luma(60))[Susan Holmes　·　Wolfgang Huber　著]
    #v(0.6em)
    #text(size: 12pt, fill: luma(60))[坟头草　译]
    #v(1fr)
    #text(size: 9pt, fill: luma(100))[Cambridge University Press, 2019 / 2026 在线版]
    #v(0.3em)
    #text(size: 9pt, fill: luma(100))[CC BY-NC-SA 2.0]
  ]
}

#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(3.2cm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[现代生物学中的现代统计学]
      #v(0.8em)
      #text(size: 11pt, fill: luma(80))[Modern Statistics for Modern Biology]
      #v(2.2em)
      #text(size: 11pt)[Susan Holmes　·　Wolfgang Huber　著]
      #v(0.5em)
      #text(size: 11pt)[坟头草　译]
    ]
    #v(1.6cm)
    #pad(left: 1.2cm, right: 1.2cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.5pt, fill: luma(70))[
        本书据 Susan Holmes 与 Wolfgang Huber 所著 *Modern Statistics for Modern Biology*（Cambridge University Press，2019；在线更新版，2026）译出。
        原书以 CC BY-NC-SA 2.0 许可协议发布，源代码与数据见 #link("https://www.huber.embl.de/msmb/index.html")[https://www.huber.embl.de/msmb/index.html]。
        译文仅供学习交流，保留原著署名与相同方式共享条款。
      ]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(110))[坟头草译　·　Typst 排版]]
  ]
}

#let chapter-title(num, title) = {
  if num == none {
    heading(level: 1)[#title]
  } else {
    heading(level: 1)[第 #num 章　#title]
  }
}
