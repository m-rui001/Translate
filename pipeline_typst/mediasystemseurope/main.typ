#import "template.typ": *

#set heading(numbering: none)
#set document(title: "欧洲媒体体系：连续性与非连续性")

// ———— 封面 ————
#page(margin: 0cm, numbering: none)[
  #place(top + left, rect(width: 100%, height: 0.55cm, fill: rgb("#1f3b57"), stroke: none))
  #v(4.2cm)
  #align(center)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, fill: rgb("#5c6b78"), weight: "bold")[Springer 媒体与政治传播研究丛书]
    #v(0.9em)
    #block(width: 82%)[
      #set par(leading: 0.72em, first-line-indent: 0pt, justify: false)
      #align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 33pt, weight: "bold", fill: rgb("#1f3b57"))[欧洲媒体体系])
      #v(0.15em)
      #align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 21pt, fill: rgb("#1f3b57"))[连续性与非连续性])
    ]
    #v(1.8em)
    #line(length: 5cm, stroke: 0.8pt + rgb("#7a8b99"))
    #v(1.6em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt)[The Media Systems in Europe: Continuities and Discontinuities]
    #v(2.4em)
    #text(size: 11.5pt)[
      斯特利亚诺斯·帕帕萨纳索普洛斯　安德烈亚·米科尼　编\
    ]
    #v(0.5em)
    #text(size: 10.3pt, fill: rgb("#4a5661"))[Stylianos Papathanassopoulos · Andrea Miconi（eds.）]
    #v(3.2em)
    #text(size: 10.5pt, fill: rgb("#4a5661"))[中译本　坟头草　译]
  ]
  #place(bottom + center, dy: -1.5cm)[
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 9.2pt, fill: rgb("#7a8b99"))[Springer Studies in Media and Political Communication]
  ]
  #place(bottom + left, rect(width: 100%, height: 0.35cm, fill: rgb("#1f3b57"), stroke: none))
]

// ———— 版权页 ————
#page(numbering: none)[
  #v(1.5cm)
  #set par(first-line-indent: 0pt, leading: 0.82em, justify: true)
  #set text(size: 9.6pt)
  #block(width: 88%)[
    *图书信息* \
    原书名：_The Media Systems in Europe: Continuities and Discontinuities_ \
    编者：Stylianos Papathanassopoulos、Andrea Miconi \
    出版：Springer Nature Switzerland AG，2023 年 \
    丛书：Springer Studies in Media and Political Communication \
    ISBN 978-3-031-32215-0（印刷版）；ISBN 978-3-031-32216-7（电子版） \
    DOI：https://doi.org/10.1007/978-3-031-32216-7 \
    #v(0.8em)
    *版权与许可* \
    原书中文版依据知识共享署名 4.0 国际许可协议（Creative Commons Attribution 4.0 International License，http://creativecommons.org/licenses/by/4.0/）出版。本书为开放获取出版物，允许以任何媒介或格式使用、共享、改编与传播，但须适当注明原作者与出处、提供许可协议链接，并说明是否作出修改。 \
    #v(0.8em)
    本书系欧盟“地平线 2020”研究与创新计划资助项目 EUMEPLAT（European Media Platforms: Assessing Positive and Negative Externalities for European Culture，资助协议编号 101004488）的成果之一。书中所载信息与观点仅代表作者本人，不必然反映欧盟的官方意见。 \
    #v(0.8em)
    中译本由坟头草翻译并排版；译文仅供学习研究之用，原书版权归原作者与出版者所有。 \
  ]
]

// ———— 前置部分（罗马页码） ————
#set page(numbering: "i")
#counter(page).update(1)

= 致谢
#v(-0.4em)
#set par(first-line-indent: 2em)
本书是项目 EUMEPLAT——欧洲媒体平台：评估欧洲文化的正面与负面外部性（European Media Platforms: Assessing Positive and Negative Externalities for European Culture）——的一部分，该项目获得欧盟“地平线 2020”研究与创新计划资助，资助协议编号为 101004488。

书中的信息与观点属于作者，不必然反映欧盟的官方意见。欧盟机构与团体，以及代表其行事的任何个人，均不对书中信息的使用承担责任。

// ———— 目录 ————
#pagebreak()
#outline(title: [目　录], depth: 2)

// ———— 正文（阿拉伯页码） ————
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01_introduction.typ"
#include "chapters/ch02_western_eastern.typ"
#include "chapters/ch03_media_europe.typ"
#include "chapters/ch04_northwestern.typ"
#include "chapters/ch05_nordic.typ"
#include "chapters/ch06_southern.typ"
#include "chapters/ch07_eastern.typ"
#include "chapters/ch08_conclusions.typ"
