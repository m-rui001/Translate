// 前置部分：封面、扉页、版权页、题献、目录、图表目录、致谢
#import "../template.typ": *
#import "../figures/figures.typ": *

// ===================== 封面 =====================
#let cover-page() = page(
  margin: 0pt,
  numbering: none,
  header: none,
  fill: gradient.linear(rgb("#0b1c2e"), rgb("#17384f"), angle: 145deg),
)[
  #set text(font: ("Times New Roman", "Noto Serif SC"), fill: rgb("#f4f1ea"), lang: "zh")
  // 顶部丛书条
  #place(top + center, dy: 1.55cm, align(center, block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.3em)
    #text(size: 8.5pt, fill: rgb("#d9c08a"), tracking: 0.18em)[GLOBAL COMPETITION LAW AND ECONOMICS POLICY] \
    #text(size: 9pt, fill: rgb("#cfc3a5"), tracking: 0.10em)[全球竞争法与经济学政策丛书]
  ]))
  #place(top + center, dy: 2.65cm, line(length: 46%, stroke: 0.5pt + rgb("#d9c08a")))
  // 主标题区
  #place(top + center, dy: 4.35cm, align(center, block(width: 84%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.25em)
    #text(size: 42pt, weight: "bold", fill: rgb("#f7f3ea"), tracking: 0.03em)[民粹主义与反垄断]
    #v(0.42cm)
    #text(size: 18pt, fill: rgb("#d9c08a"), tracking: 0.06em)[民粹政府对竞争法体系的影响]
    #v(0.50cm)
    #line(length: 12%, stroke: 0.5pt + rgb("#8fa3b5"))
    #v(0.42cm)
    #block(width: 76%)[
      #set par(leading: 0.72em)
      #text(size: 10pt, style: "italic", fill: rgb("#c7d0d9"))[Populism and Antitrust: The Illiberal Influence of Populist Government on the Competition Law System]
    ]
  ]))
  // 主视觉：四节点关系网络
  #place(top + center, dy: 11.1cm, cover-motif())
  // 作者与译者
  #place(top + center, dy: 19.1cm, align(center, block(width: 80%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.35em)
    #text(size: 14pt, fill: rgb("#f4f1ea"))[马切伊·贝尔纳特　著] \
    #text(size: 11.5pt, fill: rgb("#c9d2da"))[Maciej Bernatt　|　华沙大学]
    #v(0.35cm)
    #text(size: 12pt, fill: rgb("#d9c08a"))[坟头草　译]
  ]))
  // 底部出版信息
  #place(bottom + center, dy: -1.55cm, align(center, block(width: 86%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.75em, spacing: 0.28em)
    #line(length: 60%, stroke: 0.4pt + rgb("#6f8599"))
    #v(0.26cm)
    #text(size: 8.6pt, fill: rgb("#b9c5d0"), tracking: 0.05em)[原著由剑桥大学出版社于 2022 年出版　·　中文全译本] \
    #text(size: 8.6pt, fill: rgb("#d9c08a"), tracking: 0.12em)[坟头草译　·　2026]
  ]))
]

// ===================== 扉页 =====================
#let title-page() = page(
  margin: (x: 2.6cm, top: 3.2cm, bottom: 2.4cm),
  numbering: none,
  header: none,
  fill: rgb("#fbf9f4"),
)[
  #set text(font: ("Times New Roman", "Noto Serif SC"), fill: rgb("#1d232a"), lang: "zh")
  #align(center)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.4em)
    #text(size: 9pt, fill: rgb("#7a6a4f"), tracking: 0.14em)[全球竞争法与经济学政策丛书]
    #v(2.2cm)
    #text(size: 28pt, weight: "bold", fill: rgb("#12314c"), tracking: 0.02em)[民粹主义与反垄断]
    #v(0.5cm)
    #text(size: 15pt, fill: rgb("#7a2a22"))[民粹政府对竞争法体系的影响]
    #v(0.9cm)
    #line(length: 22%, stroke: 0.6pt + rgb("#b8bfc6"))
    #v(0.8cm)
    #block(width: 76%)[
      #text(size: 10pt, style: "italic", fill: rgb("#555e68"))[Populism and Antitrust: The Illiberal Influence of Populist Government on the Competition Law System]
    ]
    #v(2.6cm)
    #text(size: 13pt)[马切伊·贝尔纳特　著] \
    #text(size: 10pt, fill: rgb("#555e68"))[Maciej Bernatt（华沙大学）]
    #v(1.4cm)
    #text(size: 12pt)[坟头草　译]
    #v(3.2cm)
    #text(size: 10.5pt, fill: rgb("#555e68"))[坟头草译]
  ]
]

// ===================== 版权页 =====================
#let copyright-page() = page(
  margin: (x: 2.5cm, top: 2.5cm, bottom: 2.2cm),
  numbering: none,
  header: none,
  fill: rgb("#fbf9f4"),
)[
  #set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.8pt, fill: rgb("#2b3138"), lang: "zh")
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em)
  #v(2.6cm)
  #text(size: 10pt, weight: "bold", fill: rgb("#12314c"))[图书信息]
  #v(0.5em)
  #line(length: 100%, stroke: 0.4pt + rgb("#b8bfc6"))
  #v(0.5em)
  *书名：*民粹主义与反垄断：民粹政府对竞争法体系的影响 \
  *原书名：*Populism and Antitrust: The Illiberal Influence of Populist Government on the Competition Law System \
  *作者：*马切伊·贝尔纳特（Maciej Bernatt） \
  *译者：*坟头草 \
  *原出版社：*Cambridge University Press（剑桥大学出版社） \
  *出版年份：*2022 年 \
  *ISBN：*978-1-108-48283-7（精装） \
  *DOI：*10.1017/9781108609548 \
  *丛书：*Global Competition Law and Economics Policy \
  #v(0.8em)
  #line(length: 100%, stroke: 0.4pt + rgb("#b8bfc6"))
  #v(0.5em)
  原著 © Maciej Bernatt 2022。 \
  First published 2022 by Cambridge University Press. \
  中文翻译版权归“坟头草译”所有。本译本仅供学习、研究与交流使用；原著专有权利归原作者及原出版者所有。
  #v(1.2em)
  #text(size: 8.2pt, fill: rgb("#555e68"))[封面设计、版式与插图重绘：坟头草译。本书各章图表均依据原书重绘或重新排印，脚注编号与原著保持一致。]
]

// ===================== 题献 =====================
#let dedication-page() = page(
  margin: (x: 2.6cm, top: 3cm, bottom: 2.4cm),
  numbering: none,
  header: none,
  fill: rgb("#fbf9f4"),
)[
  #set text(font: ("Times New Roman", "Noto Serif SC"), fill: rgb("#1d232a"), lang: "zh")
  #v(9.2cm)
  #align(center)[
    #text(size: 12pt, style: "italic", fill: rgb("#33404d"))[献给我的一切——玛格达]
  ]
]

// 输出封面、扉页、版权页、题献
#cover-page()
#title-page()
#copyright-page()
#dedication-page()

// ===================== 目录与前置 =====================
#set page(
  paper: "a4",
  margin: (left: 2.35cm, right: 2.35cm, top: 2.3cm, bottom: 2.35cm),
  numbering: "i",
  number-align: center,
  header: none,
)
#counter(page).update(1)

#heading(level: 1, numbering: none, outlined: false, bookmarked: true, [目录])

#outline(title: none, depth: 2)

#pagebreak(weak: true)
#heading(level: 1, numbering: none, outlined: false, bookmarked: true, [插图与表格目录])

#let front-sub(title) = block(width: 100%, above: 1.4em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #text(size: 12.4pt, weight: "bold", fill: rgb("#12314c"))[#title]
]

#front-sub[插图]
#grid(
  columns: (2.4em, 1fr, auto),
  column-gutter: 0.5em,
  row-gutter: 0.55em,
  align: (left, left, right),
  [#text(size: 9.6pt)[1.1]], [民粹主义、民主、竞争法与市场之间的关系], [#context counter(page).at(label("fig11")).first()],
  [#text(size: 9.6pt)[3.1]], [影响情景], [#context counter(page).at(label("fig31")).first()],
  [#text(size: 9.6pt)[7.1]], [民粹主义、民主、市场与竞争法之间的相互关系], [#context counter(page).at(label("fig71")).first()],
  [#text(size: 9.6pt)[7.2]], [影响情景], [#context counter(page).at(label("fig72")).first()],
)

#v(1.4em)
#front-sub[表格]
#grid(
  columns: (2.4em, 1fr, auto),
  column-gutter: 0.5em,
  row-gutter: 0.55em,
  align: (left, left, right),
  [#text(size: 9.6pt)[4.1]], [波兰违法决定的数量], [#context counter(page).at(label("tab41")).first()],
  [#text(size: 9.6pt)[4.2]], [匈牙利以实体裁决结案的条件数量（不含合并案件）], [#context counter(page).at(label("tab42")).first()],
  [#text(size: 9.6pt)[5.1]], [PCA 作出的违法决定数量], [#context counter(page).at(label("tab51")).first()],
  [#text(size: 9.6pt)[5.2]], [提交给 HCA 的立法草案数量], [#context counter(page).at(label("tab52")).first()],
  [#text(size: 9.6pt)[7.1]], [民粹政府影响竞争法体系的各种表现], [#context counter(page).at(label("tab71")).first()],
  [#text(size: 9.6pt)[7.2]], [与各情景相联系的表现], [#context counter(page).at(label("tab72")).first()],
)

#pagebreak(weak: true)
#plain-h1[致谢]

#set par(first-line-indent: (amount: 2em, all: true))

我对法学的兴趣始终来自多个视角。在华沙大学攻读法学与国际关系期间，我既乐于研习各个部门法，也一直珍视自己对历史与对外政治的热情。我的职业经历——先是从人权律师做起，随后在波兰宪法法院与波兰最高法院担任 référendaire（法官助理）——使我更加确信：法律不能脱离政治、社会与经济的动态而被孤立地理解，而仅仅聚焦于法律条文的文本，很少有助于解决现实生活中的法律问题。这大概就是为什么，作为一名学者，我如此钟爱竞争法。它建立在开放式的法律条文之上，并随着判例法和竞争主管机构的实践而不断演化。竞争法体系的机构与程序组织——这始终是我兴趣的核心——在很大程度上决定了一个国家中竞争法的真正作用。事实上，我在海外的学术访问总会激起我的好奇：是什么促成了竞争法在一个国家的成功与主流地位，又是什么导致它在另一个国家相对边缘化？本书正是建立在这样一种一般性的法律进路之上，并将竞争法置于更广阔的背景中加以审视。

写作本书的念头萌生于 2015 年，当时我亲眼目睹了波兰因政治转向而发生的深远法律变革。这些变革让许多人措手不及，包括外国观察者；他们往往将波兰视为 1989 年之后民主与经济转型成功的一个典范。竞争法将如何在新的现实中运作这一问题，越来越令我着迷。我同时也问自己：波兰的事态发展是否契合世界其他国家——尤其是那些具有相似转型历史的国家——中存在的更广泛进程？的确，21 世纪第二个十年在世界许多国家带来了很少有人能够预见的变革。自由民主与自由市场常常承受着压力。

从最初研究这一主题，到拟定研究计划、开展研究，再到最终完成本书，我在职业与个人层面都得到了许多人的支持与／或启发。在众多人士之中，我尤其感谢 Marco Botta 与 Eleanor Fox，以及 Caron Beaton Wells、Kati Cseres、Josef Drexl、Deborah Healey、Michael Jacobs、Barry Sullivan、Tihamér Tóth、Márton Varju、Spencer Waller、Peter Whelan 和 Laura Zoboli。我也感谢所有给予我反馈或以其他方式提供帮助的人。这份名单当然并不完整，其中包括 Francisco Beneke、Or Brook、Tom Daly、Amber Darr、Ros Dixon、Łukasz Grzejdziak、Allan Fels、János Gyekiczki、James Hartzell、Katharine Kemp、Tarun Khaitan、Imre Kovács、Martin Krygier、Bartosz Kwiecień、Marek Martyniszyn、Csongor Nagy、Wendy Ng、Martyna Obarska、William Partlett、Yane Svetiev 和 Haris Tsilikas。我还要感谢我的访谈对象，他们极大地帮助我理解推动竞争法体系运作的实际动态。我也感谢剑桥大学出版社编辑团队的支持。

在写作本书期间，我有幸获得了德国马克斯·普朗克创新与竞争研究所和波兰国家学术交流局的奖学金。我的研究还得到了华沙大学研究基金的资助。这些经费支持帮助我开展研究，并使我得以在马克斯·普朗克创新与竞争研究所、墨尔本大学（澳大利亚）以及新南威尔士大学（悉尼，澳大利亚）这些富有智识激励的环境中长期访问。

最后但同样重要的是，我要特别感谢 Magda Kubecka 和 Michał Ziółkowski。没有你们始终如一的支持，这本书大概永远不会写成。

书中任何疏漏或错误均由我本人负责。

#v(1.6em)
#align(right)[Maciej Bernatt]
#align(right)[于华沙]
