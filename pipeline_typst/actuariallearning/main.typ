#show "…": it => text(font: "Noto Serif SC", it)
// 精算学习与应用的统计基础
// Mario V. Wüthrich, Michael Merz 著，坟头草 译
#import "template.typ": *

#show: book

// ---------- 封面 ----------
#coverpage()
// ---------- 前置部分（罗马数字页码） ----------
#set page(numbering: "i")
#counter(page).update(1)

#align(center)[
  #v(2.0cm)
  #text(size: 11pt, fill: rgb("#2e5a88"), tracking: 0.08em)[SPRINGER ACTUARIAL]
  #v(1.0cm)
  #text(size: 24pt, weight: "bold", fill: rgb("#1f3a5f"))[精算学习与应用的统计基础]
  #v(0.6cm)
  #text(size: 12pt, fill: luma(70))[Statistical Foundations of Actuarial Learning and its Applications]
  #v(2.2cm)
  #text(size: 13pt)[Mario V. Wüthrich　•　Michael Merz　著]
  #v(0.8cm)
  #text(size: 12pt)[坟头草　译]
  #v(3.2cm)
  #text(size: 10.5pt, fill: luma(100))[Springer]
]

#pagebreak()

// ---------- 版权页 ----------
#align(center)[
  #text(size: 15pt, weight: "bold", fill: rgb("#1f3a5f"))[版权与开放获取信息]
]
#v(0.6cm)
#{
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  set text(size: 9.3pt)
  [
    *原书信息*：Mario V. Wüthrich, Michael Merz. _Statistical Foundations of Actuarial Learning and its Applications_. Springer Actuarial. Cham: Springer, 2023. XII + 605 pp.

    *ISSN*：2523-3262（印刷版）；e-ISSN：2523-3270　　*ISBN*：978-3-031-12408-2；e-ISBN：978-3-031-12409-9

    *DOI*：https://doi.org/10.1007/978-3-031-12409-9

    *数学主题分类（2010）*：62F10, 62F12, 62J07, 62J12, 62M45, 62P05, 68T01, 68T50

    *资助*：本书由瑞士精算师协会（SAV）与 Swiss Re 资助开放获取。

    *版权*：© The Authors 2023。本书为开放获取出版物，依据 Creative Commons Attribution 4.0 International License（CC BY 4.0，https://creativecommons.org/licenses/by/4.0/）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，前提是适当署名原作者与来源、提供该许可链接，并说明是否作出修改。

    *中文译本*：译者为坟头草。中译本依据原书 2023 年开放获取版翻译，保留原书章节、图表、公式与参考文献的完整结构；译文中的术语与表述由译者负责。原书中的图片及其他第三方材料均纳入原书 CC BY 4.0 许可范围，除非在材料说明中另有标注。

    *出版者*：Springer Nature Switzerland AG，注册地址 Gewerbestrasse 11, 6330 Cham, Switzerland。
  ]
}

#pagebreak()

// ---------- 致谢 ----------
#align(center)[#text(size: 16pt, weight: "bold", fill: rgb("#1f3a5f"))[致谢]]
#v(0.3cm)
#{
  set par(first-line-indent: 2em, justify: true, leading: 0.85em, spacing: 0.7em)
  [
    我们衷心感谢慷慨的赞助方——瑞士精算师协会（SAA）与 Swiss Re——资助本书电子版的开放获取。特别感谢 Sabine Betz（SAA 主席）、Adrian Kolly（Swiss Re）和 Holger Walz（SAA），他们从一开始就对本书项目给予热情关注与支持，并促成了各自机构对开放获取基金的资助。

    特别感谢 Hans Bühlmann 在过去 30 年中对我们的持续支持。这些年来，我们进行了许多富有启发的讨论，并从 Hans 渊博的知识与敏锐的直觉中获益良多。

    我们与 Christoph Buser 于 2018 年在苏黎世联邦理工学院共同开设了“非寿险定价数据分析”课程。我们的数据分析课程（仅）聚焦于泊松索赔次数情形，但其讲义为本书项目提供了初稿。此后，初稿逐步扩展为指数族的一般情形。自首次开课以来，我们与众多同事和学生的交流使我们受益良多。特别值得一提的是瑞士精算师协会的数据科学倡议“Actuarial Data Science”（由 Jürg Schelldorfer 主持），其教程为本书提供了重要启发。此外，我们也感谢年度保险数据科学会议（由 Markus Gesmann 与 Andreas Tsanakas 主持）以及 ASTIN 读书会（由 Ronald Richman 与 Dimitri Semenovich 主持）。我们还要感谢 Ronald Richman，他始终是学习和采用新机器学习技术的推动力量；并感谢 Simon Rentzmann 就如何将这些技术应用于实际保险问题所进行的有益讨论。

    我们谨向以下同事致以谢意（按姓氏字母顺序排列）。在统计学习领域，我们与以下同事合作并进行了富有启发的讨论：Johannes Abegglen、Hansjörg Albrecher、Davide Apolloni、Peter Bühlmann、Christoph Buser、Patrick Cheridito、Łukasz Delong、Paul Embrechts、Andrea Ferrario、Tobias Fissler、Luca Fontana、Daisuke Frei、Tsz Chai Fung、Guangyuan Gao、Yan-Xing Lan、Gee Lee、Mathias Lindholm、Christian Lorentzen、Friedrich Loser、Michael Mayer、Daniel Meier、Alexander Noll、Gareth Peters、Jan Rabenseifner、Peter Reinhard、Simon Rentzmann、Ronald Richman、Ludger Rüschendorf、Robert Salzmann、Marc Sarbach、Jürg Schelldorfer、Pavel Shevchenko、Joël Thomann、Andreas Tsanakas、George Tzougas、Emiliano Valdez、Tim Verdonck 和 Patrick Zöchbauer。
  ]
}

#pagebreak()

// ---------- 目录 ----------
#outline(title: [目录], depth: 2)

// ---------- 正文 ----------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/refs.typ"
