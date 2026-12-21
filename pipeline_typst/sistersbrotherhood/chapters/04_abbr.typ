#import "../template.typ": *
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[缩略语]

#v(0.2em)

#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
  #grid(
    columns: (3.1em, 1fr),
    column-gutter: 0.6em,
    row-gutter: 0.65em,
    align: (left + top, left + top),
    [*AP*], [Anthologia Palatina（《帕拉提纳选集》，即《希腊选集》）],
    [*DL*], [第欧根尼·拉尔修（Diogenes Laertius），《名哲言行录》（Lives of Eminent Philosophers）],
    [*NE*], [亚里士多德，《尼各马可伦理学》（Nicomachean Ethics）],
    [*Rep.*], [柏拉图，《理想国》（The Republic）],
  )
]

#v(0.9em)

#block(width: 100%, inset: (left: 0.9em, right: 0.4em), stroke: (left: 1.8pt + c-line))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.5pt, fill: luma(60))
  说明：正文与脚注中的古籍出处沿用以上缩写（如 DL 6.7.96–98、NE X:7、Rep. 455e）。
]
