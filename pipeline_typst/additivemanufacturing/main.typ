#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "captions.typ": *
#import "cover_b2.typ": cover-page-b2

#show: book

// 封面、扉页与丛书页不编页码
#set page(numbering: none, footer: none)
#cover-page-b2()
#title-page()
#series-page()

// 编者页（版权与许可）
#page(margin: 2.2cm)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.2pt)
  #v(0.6em)
  #text(font: sans, weight: "bold", size: 12pt, fill: accent)[编者]
  #v(0.35em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 14pt,
    row-gutter: 7pt,
    text(weight: "bold")[Damir Godec], [萨格勒布大学机械工程与船舶建筑学院（UNIZAG FSB），克罗地亚萨格勒布],
    text(weight: "bold")[Joamin Gonzalez-Gutierrez], [莱奥本矿业大学高分子工程与科学系（MUL），奥地利莱奥本],
    text(weight: "bold")[Axel Nordin], [隆德大学工程学院（LTH），瑞典隆德],
    text(weight: "bold")[Eujin Pei], [伦敦布鲁内尔大学布鲁内尔设计学院（UBRUN），英国伦敦],
    text(weight: "bold")[Julia Ureña Alcázar], [AIDIMME 金属加工、家具、木材、包装及相关技术研究所，西班牙瓦伦西亚帕特纳],
  )
  #v(0.8em)
  #line(length: 100%, stroke: 0.5pt + luma(180))
  #v(0.6em)
  本书工作由欧盟资助的 INEX-ADAM 项目（资助协议编号 GA 810708）支持完成。
  #v(0.5em)
  ISSN 2730-9576　　ISSN 2730-9584（电子版）\
  Springer Tracts in Additive Manufacturing\
  ISBN 978-3-031-05862-2　　ISBN 978-3-031-05863-9（电子版）\
  #link("https://doi.org/10.1007/978-3-031-05863-9")[https://doi.org/10.1007/978-3-031-05863-9]
  #v(0.5em)
  © 编者与作者 2022，2022 年更正出版。本书为开放获取出版物。
  #v(0.4em)
  #text(size: 8.6pt)[开放获取　本书依知识共享署名 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by/4.0/")[http://creativecommons.org/licenses/by/4.0]）的条款授权，允许以任何媒介或格式使用、共享、改编、分发与复制，只要恰当地署名原作者与来源、提供知识共享许可协议的链接，并说明是否作了修改。本书中的图片或其他第三方材料均包含在本书的知识共享许可协议之内，除非在材料的署名说明中另有注明。若材料未包含在本书的知识共享许可协议之内，且你的预期使用未获法定法规许可或超出许可范围，则需直接向版权持有人取得许可。]
  #v(0.4em)
  本书中使用的通用描述性名称、注册名称、商标、服务标志等，即使没有明确的声明，也不意味着这些名称不受相关保护性法律与法规的约束，因此可自由用于一般用途。
  #v(0.4em)
  出版方、作者与编者在出版之日有理由相信本书中的建议与信息真实、准确。出版方与作者、编者均不对本书所载材料或其中可能存在的错误或遗漏作出明示或默示的担保。出版方对出版物中地图的管辖权主张及机构隶属关系保持中立。
  #v(0.4em)
  本 Springer 印记由注册公司 Springer Nature Switzerland AG 出版。注册公司地址：Gewerbestrasse 11, 6330 Cham, Switzerland。
  #v(0.4em)
  #text(size: 8.4pt, fill: luma(80))[本中文译本依 CC BY 4.0 许可发布；书中图、表、章编号与原始英文版一致。]
]

// 致谢与引言：罗马数字页码
#set page(numbering: "i", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display("i")]
])
#counter(page).update(1)

#include "chapters/front.typ"

// 目录与图/表目录
#pagebreak()
#set page(numbering: "i")
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.55em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#figlist()

#pagebreak()
#tablist()

// 正文：阿拉伯数字页码从 1 开始
#pagebreak()
#set page(numbering: "1", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display("1")]
])
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/correction.typ"
#include "chapters/conclusion.typ"
