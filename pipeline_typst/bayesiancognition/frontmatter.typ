// 封面
#page(margin: (x: 2cm, y: 1.8cm), header: none, footer: none)[
  #align(center + horizon)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 10pt, fill: rgb("#5a6b7c"), font: ("Times New Roman", "Noto Sans SC"), tracking: 0.12em)[MIT PRESS · 开放获取]
    #v(2.2cm)
    #text(size: 33pt, weight: "bold", fill: rgb("#17365d"), font: ("Times New Roman", "Noto Serif SC"), tracking: 0.06em)[贝叶斯认知模型]
    #v(0.55cm)
    #text(size: 19pt, fill: rgb("#2c5282"), font: ("Times New Roman", "Noto Serif SC"), tracking: 0.12em)[逆向工程心智]
    #v(0.5cm)
    #line(length: 5.2cm, stroke: 1.1pt + rgb("#4a6a8a"))
    #v(1.4cm)
    #text(size: 10.5pt, fill: rgb("#4b5563"), font: ("Times New Roman", "Noto Serif SC"))[
      #text(weight: "bold", size: 11pt)[Thomas L. Griffiths　Nick Chater　Joshua B. Tenenbaum]　编
    ]
    #v(0.35cm)
    #text(size: 10pt, fill: rgb("#4b5563"), font: ("Times New Roman", "Noto Serif SC"))[
      #emph[Bayesian Models of Cognition: Reverse Engineering the Mind]
    ]
    #v(3.4cm)
    #text(size: 11.5pt, fill: rgb("#17365d"), font: ("Times New Roman", "Noto Serif SC"), tracking: 0.08em)[坟头草　译]
  ]
]

// 版权页
#page(margin: (x: 2.4cm, y: 2.4cm), header: none, numbering: none)[
  #align(center + horizon)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.85em, spacing: 0.7em)
      #set text(size: 9.2pt, fill: rgb("#3b4652"), font: ("Times New Roman", "Noto Serif SC"))
      #text(size: 11pt, weight: "bold", fill: rgb("#17365d"))[贝叶斯认知模型：逆向工程心智]
      #v(0.2em)
      #text(size: 9.6pt)[#emph[Bayesian Models of Cognition: Reverse Engineering the Mind]]
      #v(0.8em)
      原书编者：Thomas L. Griffiths、Nick Chater、Joshua B. Tenenbaum
      #v(0.2em)
      原书出版：The MIT Press，2024 年（开放获取，ISBN 978-0-262-04941-2；DOI: 10.7551/mitpress/8765.001.0001）
      #v(0.2em)
      原书按 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0）许可发布。
      #v(0.8em)
      中文译本由「坟头草译」翻译制作；译文仅供学习与研究使用，引用请以原书为准。
      #v(0.8em)
      #text(size: 8.6pt, fill: rgb("#6b7280"))[
        本书正文与图注中的作者—年份引用及参考文献保留原文，以便读者核对原书；数学公式均以 Typst 数学排版。
      ]
    ]
  ]
]

// 目录页
#block(above: 0.4em, below: 1.1em)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 18.5pt, weight: "bold", fill: rgb("#17365d"), font: ("Times New Roman", "Noto Serif SC"))[目录]
  #v(0.25em)
  #line(length: 100%, stroke: 0.7pt + rgb("#b7c7d9"))
]
#set par(first-line-indent: 0pt)
#set text(size: 9.8pt, font: ("Times New Roman", "Noto Serif SC"))
#outline(title: none, depth: 3)
