// ============================================================
//  《光线追踪精粹 II》中文译本 —— 版式模板
// ============================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let accent = rgb("#1f3a5f")
#let muted = rgb("#555555")

#let book(body) = {
  set document(
    title: "光线追踪精粹 II：基于 DXR、Vulkan 与 OptiX 的下一代实时渲染",
    author: "Adam Marrs, Peter Shirley, Ingo Wald（编）",
  )
  set page(
    paper: "a4",
    margin: (x: 2.1cm, top: 2.2cm, bottom: 2.1cm),
    numbering: "1",
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 9.7pt,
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
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.55em)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.4em, below: 1.2em, width: 100%)[
      #set text(size: 18pt, weight: "bold", fill: accent)
      #it
    ]
  }
  show heading.where(level: 2): it => block(above: 1.05em, below: 0.5em, width: 100%)[
    #set text(size: 12.4pt, weight: "bold", fill: accent)
    #it
  ]
  show heading.where(level: 3): it => block(above: 0.85em, below: 0.38em, width: 100%)[
    #set text(size: 10.8pt, weight: "bold")
    #it
  ]
  show heading.where(level: 4): it => block(above: 0.7em, below: 0.3em, width: 100%)[
    #set text(size: 10.2pt, weight: "bold")
    #it
  ]

  // 代码块
  show raw: set text(font: ("Consolas", "DejaVu Sans Mono"), size: 8.6pt, lang: "en", ligatures: false)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(247),
    stroke: (left: 1.4pt + luma(175)),
    inset: (x: 0.7em, y: 0.5em),
    radius: 1pt,
    above: 0.55em,
    below: 0.55em,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.4em)
    #set text(size: 8.0pt)
    #align(left, it)
  ]

  // 图
  show figure: set block(breakable: false)
  show figure.caption: it => block(width: 88%, align(left)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
    #set text(size: 9.1pt)
    #it.body
  ])
  show footnote.entry: set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  show footnote.entry: set text(size: 8.4pt)
  body
}

// ===== 辅助函数 =====
#let pchead(n, t) = heading(level: 1)[第 #n 章　#t]
#let phead(t) = heading(level: 1)[#t]
#let sec(t) = heading(level: 2)[#t]
#let subsec(t) = heading(level: 3)[#t]

#let fig(label, cap, img, maxw: 14.5cm) = figure(
  block(width: 100%, align(center, img), above: 0.5em, below: 0.45em),
  caption: [#label　#cap],
  numbering: none,
)

#let eqimg(path, w) = block(above: 0.5em, below: 0.5em, width: 100%, align(center, image(path, width: w)))

#let eqn(num, body) = block(width: 100%, breakable: false, above: 0.45em, below: 0.45em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, 3.2em), column-gutter: 0.3em, align: (center + horizon, right + horizon),
    body, text(size: 9.0pt)[(#num)])
]

#let note(t) = block(
  width: 92%, above: 0.25em, below: 0.4em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
  #set text(size: 8.6pt, fill: luma(60))
  #t
]

#let references(entries) = block(width: 100%, above: 0.5em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.42em)
  #set text(size: 8.7pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.5em,
    align: (left + top, left + top),
    ..entries.flatten(),
  )
]

#let cover() = {
  set page(numbering: none)
  v(1.6cm)
  align(center)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 15pt, fill: accent, tracking: 0.25em)[光线追踪精粹]
    #v(0.25cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 58pt, weight: "bold", fill: accent)[II]
    #v(0.4cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 16.5pt, weight: "bold")[基于 DXR、Vulkan 与 OptiX 的下一代实时渲染]
    #v(0.35cm)
    #line(length: 76%, stroke: 0.8pt + accent)
    #v(0.35cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 11.5pt, fill: muted)[Ray Tracing Gems II: Next Generation Real-Time Rendering with DXR, Vulkan, and OptiX]
  ]
  v(1.1cm)
  align(center)[
    #block(width: 82%, fill: rgb("#eef2f7"), inset: (x: 0.8cm, y: 0.55cm), radius: 3pt)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.5em)
      #align(center)[
        #text(size: 11.2pt)[#text(weight: "bold")[编　者]　Adam Marrs　Peter Shirley　Ingo Wald]
        #v(0.15cm)
        #text(size: 10.2pt)[#text(weight: "bold")[分篇编辑]　Per Christensen　David Hart　Thomas Müller　Jacob Munkberg　Angelo Pesce　Josef Spjut　Michael Vance　Cem Yuksel]
        #v(0.2cm)
        #text(size: 10.2pt)[NVIDIA · Apress · 2021 · 开放获取（CC BY-NC-ND 4.0）]
      ]
    ]
  ]
  v(1fr)
  align(center)[
    #text(size: 12.5pt)[坟头草　译]
    #v(0.2cm)
    #text(size: 9.6pt, fill: muted)[Apress / Springer Nature　2021]
  ]
  v(0.8cm)
}

#let refentry(marker, body) = block(width: 100%, above: 0.22em, below: 0.22em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
  #set text(size: 8.7pt)
  #grid(columns: (2.4em, 1fr), column-gutter: 0.35em, align: (left + top, left + top), marker, body)
]
