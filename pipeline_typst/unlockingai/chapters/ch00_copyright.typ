#import "../template.typ": *

// 前置部分：版权页、前言、致谢
#let copyright-page() = block(width: 100%, above: 2.6cm, below: 1cm)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.75em)
  #set text(size: 9.4pt, fill: luma(45))
  #align(center)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 15pt, weight: "bold", fill: accent)[解锁人工智能：从理论到应用]
    #v(0.25em)
    #text(size: 10.2pt)[Unlocking Artificial Intelligence: From Theory to Applications]
  ]
  #v(1.2em)
  #line(length: 70%, stroke: 0.6pt + rule-gray)
  #v(1.0em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.4em,
    row-gutter: 0.62em,
    [原书编者：], [Christopher Mutschler、Christian Münzenmayer、Norman Uhlmann、Alexander Martin],
    [出版信息：], [Springer Nature，2024 年，XVI + 380 页],
    [原书 ISBN：], [978-3-031-64831-1（印刷版）\\ 978-3-031-64832-8（电子版）],
    [原书 DOI：], [10.1007/978-3-031-64832-8],
    [中文翻译：], [坟头草],
  )
  #v(1.0em)
  #line(length: 70%, stroke: 0.6pt + rule-gray)
  #v(0.9em)
  #block(width: 86%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #set text(size: 8.4pt, fill: luma(58))
    原书以开放获取方式出版，采用知识共享署名 4.0 国际许可协议（Creative Commons Attribution 4.0 International License，http://creativecommons.org/licenses/by/4.0/）。在符合许可条款的前提下，允许以任何媒介或格式使用、共享、改编、分发与复制，但须注明原作者与来源、提供许可协议链接，并说明是否作出修改。本书中由第三方提供的图片或其他材料，其许可情况可能另作说明；凡未在材料署名中另行注明者，均纳入本书的 CC BY 4.0 许可范围。本中文译本在忠实传达原意的基础上对正文、图题、表题与公式作了中文处理，原书图表版权归原作者所有。
  ]
  #v(1.2em)
  #block(width: 86%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
    #set text(size: 8.4pt, fill: luma(58))
    中文版排版使用 Typst 0.15.1。译本仅供学习、研究与交流使用；如发现译文或排版疏漏，欢迎指正。
  ]
]

