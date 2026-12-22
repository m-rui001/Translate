#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#import "cover_b2.typ": b2cover-page
// ============================================================
//  前置部分：封面、扉页、版权页、丛书与编者说明
// ============================================================
#b2cover-page()

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(18mm)
  #text(size: 9pt, fill: luma(60), tracking: 0.2em)[MINERAL RESOURCE REVIEWS]
  #v(14mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 27pt, weight: "bold", fill: accent)[经济地质、成矿与勘查中的]
  #v(2mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 27pt, weight: "bold", fill: accent)[同位素]
  #v(5mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, fill: luma(50))[Isotopes in Economic Geology, Metallogenesis and Exploration]
  #v(26mm)
  #text(size: 14pt)[David Huston　Jens Gutzmer　编]
  #v(3mm)
  #text(size: 10.5pt, fill: luma(55))[澳大利亚地球科学局 · 弗赖贝格 Helmholtz 资源技术研究所]
  #v(28mm)
  #text(size: 12pt)[坟头草　译]
  #v(14mm)
  #text(size: 10pt, fill: luma(55))[依据 Springer 2023 年开放获取版译出]
]

// ---------- 版权与出版信息 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 20mm, y: 24mm))
#v(18mm)
#block(inset: (left: 6mm, right: 6mm))[
  #set par(first-line-indent: 0pt, leading: 0.92em, spacing: 0.8em)
  #set text(size: 9.2pt, fill: luma(50))
  *经济地质、成矿与勘查中的同位素*\
  David Huston、Jens Gutzmer 编；坟头草 译。
  #v(4mm)
  原书：*Isotopes in Economic Geology, Metallogenesis and Exploration*，\
  Mineral Resource Reviews，Springer，2023。\
  ISBN 978-3-031-27896-9（印刷版），ISBN 978-3-031-27897-6（电子版）。\
  https://doi.org/10.1007/978-3-031-27897-6
  #v(4mm)
  © 编者（如适用）及作者 2023。本书为开放获取出版物，依据知识共享署名 4.0 国际许可协议（CC BY 4.0，http://creativecommons.org/licenses/by/4.0/）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，前提是适当署名原作者和来源、提供知识共享许可协议链接，并说明是否作了修改。
  #v(4mm)
  本书中文译本供学习与研究使用；公式采用 Typst 数学排版，插图保留原书图序并配中文图题；关键示意图以 CeTZ 重绘并附中文标注，其余位图数据与照片按原图紧边界裁剪。参考文献保留原文著录格式。书中术语以中国大陆矿床地质与同位素地球化学通行译名为准。
  #v(10mm)
  #block(width: 100%, inset: (x: 0.7em, y: 0.55em), fill: accent-soft, radius: 2pt)[
    #set par(first-line-indent: 0pt, leading: 0.78em)
    #set text(size: 8.8pt, fill: luma(55))
    *丛书简介*　Mineral Resource Reviews 是国际矿床地质学会（Society for Geology Applied to Mineral Deposits，SGA）的官方丛书，出版精选的会议论文集、专著、短期课程教材、深度报告和野外指南，内容涵盖矿产资源及其研究、开发与环境影响，侧重矿床类型、成矿区域、成矿过程以及研究这些对象所需的分析与调查技术。
  ]
]

// ---------- 丛书与编者 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 21mm, y: 24mm))
#heading(level: 1, outlined: false, bookmarked: false)[编者与丛书]
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.86em)
  #set text(size: 10pt)
  *主编*　David Huston（澳大利亚地球科学局，堪培拉）\
  Jens Gutzmer（Helmholtz 弗赖贝格资源技术研究所，弗赖贝格）\
  #v(4mm)
  *丛书主编*　John Slack（美国弗吉尼亚州雷斯顿）\
  #v(4mm)
  *出版信息*　Springer，Cham，2023；Mineral Resource Reviews，ISSN 2365-0559（印刷版），ISSN 2365-0567（电子版）。
]

// ---------- 目录 ----------
#pagebreak()
#set page(
  paper: "a4",
  margin: (inside: 2.0cm, outside: 1.8cm, top: 2.0cm, bottom: 1.8cm),
  numbering: "i",
  number-align: center,
  header: none,
)
#block(above: 0.1em, below: 0.9em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目录]
]
#show outline.entry: set text(size: 9.4pt)
#outline(title: none, depth: 2, indent: auto)

// ---------- 正文 ----------
#pagebreak()
#set page(numbering: "1", number-align: center)
#counter(page).update(1)
