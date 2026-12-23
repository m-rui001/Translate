// ============================================================
//  《用 R 做元分析：实践指南》中文译本 —— 版式与自定义组件
//  Doing Meta-Analysis in R: A Hands-On Guide
//  Harrer, Cuijpers, Furukawa & Ebert (2021)
// ============================================================

#let accent = rgb("#1f5f8b")
#let accent2 = rgb("#277db0")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let head-font = ("Times New Roman", "Noto Sans SC", "Microsoft YaHei")
#let mono-font = ("Consolas", "DejaVu Sans Mono", "Noto Sans SC")

#let callout-colors = (
  boxinfo: (rgb("#eef4f8"), rgb("#277db0"), "提示"),
  boximportant: (rgb("#fdf3e6"), rgb("#c07a1a"), "重要提示"),
  boxdmetar: (rgb("#eaf6f0"), rgb("#2e7d4f"), "dmetar 说明"),
  boxquestion: (rgb("#f1eef8"), rgb("#6a4fa3"), "问题与练习"),
  boxreport: (rgb("#eef2f5"), rgb("#445c73"), "结果报告"),
  boxempty: (luma(249), luma(150), none),
)

#let callout(kind, title, body) = {
  let cols = callout-colors.at(kind, default: callout-colors.boxinfo)
  block(
    width: 100%,
    fill: cols.at(0),
    stroke: (left: 2.4pt + cols.at(1)),
    inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt),
    radius: 2pt,
    breakable: true,
    above: 0.85em,
    below: 0.85em,
  )[
    #set par(first-line-indent: 0pt, leading: 0.76em, justify: true)
    #if kind != "boxempty" {
      let t = if title != none and title != "" { title } else { cols.at(2) }
      if t != none [
        #text(font: head-font, weight: "bold", fill: cols.at(1), size: 10pt)[#t]
        #v(0.25em)
      ]
    }
    #body
  ]
}

#let r-code(code) = block(
  width: 100%,
  fill: luma(247),
  stroke: (left: 2pt + accent2),
  inset: (left: 9pt, right: 8pt, top: 5pt, bottom: 5pt),
  radius: 2pt,
  breakable: true,
  above: 0.55em,
  below: 0.55em,
)[
  #set par(first-line-indent: 0pt)
  #set text(font: mono-font, size: 8.1pt, lang: "en", region: "us", hyphenate: false)
  #raw(code, lang: "r", block: true)
]

#let r-output(out) = block(
  width: 100%,
  fill: luma(250),
  stroke: (left: 2pt + luma(175)),
  inset: (left: 9pt, right: 8pt, top: 5pt, bottom: 5pt),
  radius: 2pt,
  breakable: true,
  above: 0.5em,
  below: 0.6em,
)[
  #set par(first-line-indent: 0pt)
  #set text(font: mono-font, size: 7.6pt, lang: "en", region: "us", hyphenate: false)
  #raw(out, block: true)
]

#let fig-block(images, caption, cols: 1, width: 100%) = {
  block(width: 100%, breakable: false, above: 0.9em, below: 0.9em)[
    #set par(first-line-indent: 0pt, justify: false)
    #if images.len() == 1 [
      #align(center, images.at(0))
    ] else [
      #grid(columns: (1fr,) * cols, column-gutter: 8pt, row-gutter: 8pt, align: center + bottom, ..images)
    ]
    #if caption != none and caption != "" [
      #v(0.45em)
      #align(center)[
        #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
        #text(size: 9pt, fill: luma(50))[#caption]
      ]
    ]
  ]
}

#let tbl-block(body, caption) = {
  block(width: 100%, breakable: true, above: 0.85em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #if caption != none and caption != "" [
      #align(center)[
        #text(font: head-font, size: 9pt, weight: "bold", fill: luma(45))[#caption]
      ]
      #v(0.38em)
    ]
    #align(center, body)
  ]
}

#let part-heading(text) = heading(level: 1, numbering: none)[#text(fill: accent2, size: 11pt, tracking: 1.5pt)[#text(fill: accent, size: 11pt)[]#text(size: 11pt)[　]] #text(size: 22pt, fill: accent, text)]

#let book(body) = {
  set document(title: "用 R 做元分析：实践指南", author: "Mathias Harrer, Pim Cuijpers, Toshi A. Furukawa, David D. Ebert")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.15cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Times New Roman", "Noto Serif SC", "SimSun"),
    size: 10.3pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.95em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: head-font, weight: "bold")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 19pt, fill: accent, it)
      #v(0.3em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.62em)[
    #set par(first-line-indent: 0pt)
    #text(size: 13.2pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.0em, below: 0.48em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.4pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.85em, below: 0.4em)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.6pt, fill: accent2, it)
  ]
  set math.equation(numbering: n => context {
    let c = counter("chap").get().first()
    if c == 0 { "(" + str(n) + ")" } else { "(" + str(c) + "." + str(n) + ")" }
  })
  show raw.where(block: false): it => box(
    fill: luma(243),
    inset: (x: 2.2pt, y: 0.4pt),
    radius: 1.5pt,
    text(font: mono-font, size: 0.88em, it),
  )
  set figure(numbering: none)
  show figure.caption: it => it.body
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
          align(left)[用 R 做元分析：实践指南],
          align(right)[#hs.last().body],
        )
      } else {
        grid(columns: (1fr, auto), align(left)[用 R 做元分析：实践指南], align(right)[])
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
    #v(4.6cm)
    #text(font: head-font, size: 11.5pt, fill: accent2, tracking: 2pt)[用 R 做元分析]
    #v(0.35em)
    #text(font: head-font, size: 33pt, weight: "bold", fill: accent)[实践指南]
    #v(1.15em)
    #line(length: 42%, stroke: 1.2pt + accent2)
    #v(1.15em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 14.5pt, fill: luma(60))[Doing Meta-Analysis in R: A Hands-On Guide]
    #v(3.6em)
    #text(size: 12pt, fill: luma(60))[Mathias Harrer　·　Pim Cuijpers　·　Toshi A. Furukawa　·　David D. Ebert　著]
    #v(0.6em)
    #text(size: 12pt, fill: luma(60))[坟头草　译]
    #v(1fr)
    #text(size: 9pt, fill: luma(100))[Chapman & Hall/CRC Press, 2021 / 译自在线开放版]
    #v(0.3em)
    #text(size: 9pt, fill: luma(100))[译文仅供学习交流，保留原著署名]
  ]
}

#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(3.0cm)
    #align(center)[
      #text(font: head-font, size: 22pt, weight: "bold", fill: accent)[用 R 做元分析：实践指南]
      #v(0.75em)
      #text(size: 11pt, fill: luma(80))[Doing Meta-Analysis in R: A Hands-On Guide]
      #v(2.0em)
      #text(size: 11pt)[Mathias Harrer　·　Pim Cuijpers　·　Toshi A. Furukawa　·　David D. Ebert　著]
      #v(0.5em)
      #text(size: 11pt)[坟头草　译]
    ]
    #v(1.5cm)
    #pad(left: 1.2cm, right: 1.2cm)[
      #set par(first-line-indent: 0pt, leading: 0.85em)
      #text(size: 9.5pt, fill: luma(70))[
        本书据 Mathias Harrer、Pim Cuijpers、Toshi A. Furukawa 与 David D. Ebert 所著 *Doing Meta-Analysis in R: A Hands-On Guide*（Chapman & Hall/CRC Press，2021；在线开放版 #link("https://doing-meta.guide/")[doing-meta.guide]）译出。
        原书配套 R 包为 #strong[{dmetar}]，示例数据与代码可从原著配套网站获取。译文力求忠实原文，术语与表述以中文统计学与循证医学惯用法为准；疏漏之处敬请读者指正。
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
