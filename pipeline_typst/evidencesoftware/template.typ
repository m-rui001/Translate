// ===== 全书统一版式 =====
#let book(body) = {
  set document(title: "实证软件工程：基于公开可用数据", author: "Derek M. Jones")
  set page(paper: "a4", margin: (x: 2.2cm, top: 2.3cm, bottom: 2.2cm), numbering: "1")
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt, lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.78em, first-line-indent: (amount: 2em, all: true))
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.55em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.4em, below: 1.3em, width: 100%)[
      #set text(size: 16.5pt, weight: "bold")
      #it
    ]
  }
  show heading.where(level: 2): it => block(above: 1.0em, below: 0.5em, width: 100%)[
    #set text(size: 12.6pt, weight: "bold")
    #it
  ]
  show heading.where(level: 3): it => block(above: 0.8em, below: 0.35em, width: 100%)[
    #set text(size: 11pt, weight: "bold")
    #it
  ]
  show heading.where(level: 4): it => block(above: 0.7em, below: 0.3em, width: 100%)[
    #set text(size: 10.5pt, weight: "bold")
    #it
  ]
  show figure: set block(breakable: false, above: 0.85em, below: 0.85em)
  show figure.caption: it => block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
    #set text(size: 9.2pt)
    #it.body
  ]
  set list(marker: ([•], [–]), indent: 0.6em, body-indent: 0.4em, spacing: 0.45em)
  set enum(indent: 0.6em, body-indent: 0.4em, spacing: 0.45em)
  body
}

#let ch-title(t) = heading(level: 1, t)
#let sec(t) = heading(level: 2, t)
#let subsec(t) = heading(level: 3, t)
#let subsubsec(t) = heading(level: 4, t)

#let cover() = {
  set par(first-line-indent: 0pt, justify: false)
  v(2.6cm)
  align(center)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 27pt, weight: "bold")[
      实证软件工程
    ]
    #v(0.35cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 16pt, weight: "bold")[
      基于公开可用数据
    ]
  ]
  v(3.0cm)
  align(center)[
    #text(size: 13.5pt)[Derek M. Jones 著]
    #v(0.5cm)
    #text(size: 12pt)[坟头草 译]
  ]
  v(1fr)
  align(center)[
    #text(size: 10.5pt)[基于公开可用的软件工程数据]
    #v(0.2cm)
    #text(size: 10pt)[Knowledge Software, Ltd · 2020]
  ]
}

#let fig(path, caption, w) = figure(
  image(path, width: w),
  caption: caption,
  numbering: none,
  supplement: none,
  gap: 0.42em,
)

#let tabcap(body) = block(width: 100%, above: 0.6em, below: 0.45em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
  #set text(size: 9.1pt)
  #body
]

#let codeblock(b) = block(
  width: 100%, inset: (x: 8pt, y: 6pt), fill: luma(246), stroke: 0.4pt + luma(210), radius: 2pt,
  above: 0.6em, below: 0.6em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em, spacing: 0.5em)
  #set text(font: ("Consolas", "DejaVu Sans Mono"), size: 8.0pt)
  #b
]

#let footnotes(body) = block(width: 100%, above: 0.85em, below: 0.6em)[
  #line(length: 35%, stroke: 0.4pt + luma(150))
  #v(0.15em)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.66em, spacing: 0.38em)
  #set text(size: 8.4pt)
  #body
]
