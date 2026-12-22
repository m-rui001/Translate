#import "_b1_cover.typ": b1-cover
// 封面
#b1-cover(
  layout: "dark",
  motif: "network",
  bg: rgb("#2e1a3e"),
  bg2: rgb("#4a2b5e"),
  accent: rgb("#f0a35e"),
  paper: rgb("#f6f1ec"),
  ink: rgb("#1e1628"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "COGNITIVE SCIENCE · 认知科学",
  title: "贝叶斯认知模型",
  subtitle: "逆向工程心智",
  orig: "Bayesian Models of Cognition: Reverse Engineering the Mind",
  authors: "Thomas L. Griffiths　Nick Chater　Joshua B. Tenenbaum　编",
  translator: "坟头草　译",
  source: "原著：The MIT Press，2024 · CC BY-NC-ND 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 24pt,
  auth-size: 10pt,
  en-size: 9pt,
  motif-x: 104mm,
  motif-y: 114mm,
  motif-scale: 0.98,
)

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
