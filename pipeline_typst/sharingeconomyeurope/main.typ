#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#show: book

#set heading(numbering: none)
#set document(title: "欧洲共享经济：发展、实践与矛盾")

#cover-page-kit((
  layout: "split", motif: "network", seed: 10,
  bg: rgb("#f2efe6"), deep: rgb("#0e3336"), ink: rgb("#f5f1e4"), subink: rgb("#687069"), accent: rgb("#dfa85e"), accent2: rgb("#ecd3a0"), accent_ink: rgb("#9a6522"), bodyink: rgb("#14343a"), m1: rgb("#165257"), m2: rgb("#b77a30"), m3: rgb("#f2efe6"),
  size: 42pt,
  subsize: 18pt,
  series: "PALGRAVE · ECONOMICS",
  title: ("欧洲共享经济",),
  zhsub: "发展、实践与矛盾",
  orig: "The Sharing Economy in Europe: Developments, Practices, and Contradictions",
  tags: "共享经济 · 平台经济 · 欧洲 · 劳动",
  authors: [
    维达·切斯努伊蒂特　安杰伊·克利姆丘克\
    克里斯蒂娜·米格尔　加布里埃拉·阿夫拉姆　编
  ],
  authors_orig: "Česnuitytė · Klimczuk · Miguel · Avram (Eds.)",
  pub: "Palgrave Macmillan　·　2022",
  foot: "开放获取 · CC BY 4.0",
))

// ———— 版权页 ————
#page(numbering: none)[
  #v(1.3cm)
  #set par(first-line-indent: 0pt, leading: 0.82em, justify: true)
  #set text(size: 9.5pt)
  #block(width: 90%)[
    *图书信息* \
    原书名：_The Sharing Economy in Europe: Developments, Practices, and Contradictions_ \
    编者：Vida Česnuitytė、Andrzej Klimczuk、Cristina Miguel、Gabriela Avram \
    出版：Palgrave Macmillan（Springer Nature Switzerland AG），2022 年 \
    ISBN 978-3-030-86896-3（印刷版）；ISBN 978-3-030-86897-0（电子版） \
    DOI：https://doi.org/10.1007/978-3-030-86897-0 \
    #v(0.7em)
    *版权与许可* \
    原书为开放获取出版物，依据知识共享署名 4.0 国际许可协议（Creative Commons Attribution 4.0 International License，http://creativecommons.org/licenses/by/4.0/）授权。允许以任何媒介或格式使用、共享、改编、分发与复制，但须适当注明原作者与出处、提供许可协议链接，并说明是否作出修改。 \
    #v(0.5em)
    原书中的图片或其他第三方材料均纳入本书的知识共享许可，除非在材料出处说明中另有标注。 \
    #v(0.7em)
    *资助说明* \
    本书系欧盟“地平线 2020”研究与创新框架计划资助成果，并基于 COST Action CA16121（“从共享到关怀：考察协作经济的社会技术面向”）的工作，由欧洲科学与技术合作组织（COST，European Cooperation in Science and Technology）支持。 \
    #v(0.7em)
    中译本由坟头草翻译并排版；译文仅供学习研究之用，原书版权归原作者与出版者所有。
  ]
]

// ———— 目录 ————
#set page(numbering: "i")
#counter(page).update(1)
#show outline.entry: set par(leading: 0.72em, first-line-indent: 0pt)
#align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 19pt, weight: "bold")[目　录])
#v(0.5em)
#outline(title: none, depth: 3)

// ———— 前置部分 ————
#include "chapters/front_foreword.typ"
#include "chapters/front_preface.typ"
#include "chapters/front_contributors.typ"
#include "chapters/front_lists.typ"

// ———— 正文（阿拉伯页码） ————
#set page(numbering: "1")
#counter(page).update(1)

#partpage("I", [导论], [Introduction])
#include "chapters/ch01.typ"
#partpage("II", [欧洲共享经济的发展], [Development of the Sharing Economy in Europe])
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#partpage("III", [欧洲国家共享经济部门图谱], [Mapping Sectors of the Sharing Economy in European Countries])
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#partpage("IV", [国别案例研究], [Country-Specific Case Studies])
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#partpage("V", [结论], [Conclusions])
#include "chapters/ch18.typ"
