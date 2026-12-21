#import "template.typ": *

// ============================================================
//  前置部分：封面、扉页、版权页、丛书简介
// ============================================================

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: rgb("#f1f5f9"), {
  place(top + left, dx: 0mm, dy: 0mm, block(width: 210mm, height: 9mm, fill: accent))
  // 抽象几何装饰：循环—否定—扬弃的三角关系
  place(top + right, dx: -20mm, dy: 26mm, {
    let w = 58mm
    let h = 58mm
    place(top + left, dx: 0mm, dy: 0mm, circle(radius: 2.2mm, fill: rgb("#2d6392").lighten(20%), stroke: none))
    place(top + right, dx: 0mm, dy: 0mm, circle(radius: 2.2mm, fill: rgb("#2d6392").lighten(55%), stroke: none))
    place(bottom + center, dx: 0mm, dy: 0mm, circle(radius: 2.2mm, fill: rgb("#b07a2a").lighten(15%), stroke: none))
    place(top + left, dx: 58mm, dy: 58mm, line(start: (-58mm, 0mm), end: (-29mm, -58mm), stroke: 0.7pt + rgb("#2d6392").lighten(35%)))
    place(top + left, dx: 58mm, dy: 58mm, line(start: (0mm, 0mm), end: (-29mm, -58mm), stroke: 0.7pt + rgb("#2d6392").lighten(35%)))
    place(top + left, dx: 58mm, dy: 58mm, line(start: (0mm, 0mm), end: (-58mm, 0mm), stroke: 0.7pt + rgb("#2d6392").lighten(35%)))
  })
  pad(left: 24mm, right: 24mm, top: 92mm, bottom: 16mm)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, tracking: 0.18em, fill: accent2)[工程技术哲学系列　第 38 卷]
    #v(9mm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 37pt, weight: "bold", fill: accent)[技术科学的]
    #v(1.5mm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 37pt, weight: "bold", fill: accent)[大陆哲学]
    #v(8mm)
    #block(width: 42mm, height: 1.2pt, fill: rgb("#b07a2a"))
    #v(7mm)
    #block(width: 148mm)[
      #set par(leading: 0.95em, first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 13.5pt, fill: luma(55))[Continental Philosophy of Technoscience]
      #v(2.5mm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, fill: luma(68))[Hub Zwart]
    ]
    #v(28mm)
    #text(size: 12.5pt, fill: luma(35))[胡布·兹瓦特　著]
    #v(2.5mm)
    #text(size: 9.6pt, fill: luma(60))[鹿特丹伊拉斯谟大学　哲学学院]
    #v(14mm)
    #text(size: 12pt, fill: luma(40))[坟头草　译]
    #v(9mm)
    #text(size: 9pt, fill: luma(60))[Springer　开放获取（CC BY 4.0）　2022]
  ]
})

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 23mm, y: 25mm))
#align(center)[
  #v(22mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, fill: luma(60), tracking: 0.18em)[PHILOSOPHY OF ENGINEERING AND TECHNOLOGY · 38]
  #v(16mm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 31pt, weight: "bold", fill: accent)[技术科学的]
  #v(2mm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 31pt, weight: "bold", fill: accent)[大陆哲学]
  #v(9mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, fill: luma(55))[Continental Philosophy of Technoscience]
  #v(22mm)
  #text(size: 14pt, fill: luma(30))[胡布·兹瓦特　著]
  #v(4mm)
  #text(size: 10pt, fill: luma(60))[Hub Zwart]
  #v(2mm)
  #text(size: 10pt, fill: luma(60))[ Erasmus School of Philosophy, Erasmus University Rotterdam ]
  #v(20mm)
  #text(size: 12pt, fill: luma(40))[坟头草　译]
  #v(30mm)
  #text(size: 10pt, fill: luma(55))[Springer]
]

// ---------- 版权页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 24mm, y: 28mm))
#v(150mm)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em)
  #set text(size: 8.8pt, fill: luma(45))
  原书名：Continental Philosophy of Technoscience

  作者：Hub Zwart（胡布·兹瓦特），鹿特丹伊拉斯谟大学哲学学院

  丛书：Philosophy of Engineering and Technology, Vol. 38

  出版：Springer Nature Switzerland AG，2022

  ISBN 978-3-030-84569-8（纸本）；ISBN 978-3-030-84570-4（电子版）

  DOI: https://doi.org/10.1007/978-3-030-84570-4

  #v(2mm)
  本书原版以知识共享署名 4.0 国际许可协议（CC BY 4.0）开放获取出版，
  许可条款见 http://creativecommons.org/licenses/by/4.0/。

  中文译本由坟头草翻译，仅用于学术交流；译文随原书采用 CC BY 4.0 许可。
  书中引用的观点、术语与文献均忠实于原著；译名与行文由译者负责。
]

// ---------- 丛书简介 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 24mm, y: 26mm))
#block(above: 0.2em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 16pt, weight: "bold", fill: accent)[丛书简介]
]
#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.7em)
  #set text(size: 9.6pt, fill: luma(40))
  “工程技术哲学”丛书为方兴未艾的工程技术哲学学科提供一个具有统摄性与整合性的核心平台。丛书出版专著与文集，主要涵盖：技术与工程的现象学、人类学与社会政治学研究；人工物、设计、知识基础与仪器的本体论与认识论等新兴领域；工程伦理以及从核技术到会聚的纳米、生物、信息与认知技术等具体技术伦理学的研究。丛书兼收哲学家与实践者视角的著作，作者亦兼有哲学家与实践者。

  丛书亦欢迎将上述领域贯通起来或以其他整合方式推进工程技术哲学的选题。选题建议应包括：著作或导论章的内容提要；拟定的目录；第一作者或主要作者的简历；若有可能，提供一章样章。丛书力求在收到投稿后一个月内给出初审意见；初审通过后将暂定签约，最终出版决定取决于对完整书稿的匿名同行评审结果。丛书力求在投稿后三个月内完成对完整书稿的同行评审。丛书不鼓励提交已发表过的旧文汇编，或不满足 15 万词／约 150 页篇幅要求的书稿。

  有关咨询与选题投稿，请联系主编 Pieter E. Vermaas（p.e.vermaas\@tudelft.nl）或一位副主编。更多信息见 http://www.springer.com/series/8657。
]

#v(4mm)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.6em)
  #set text(size: 9.6pt, fill: luma(40))
  主编：Pieter E. Vermaas（代尔夫特理工大学哲学系）；副主编：Darryl Cressman（马斯特里赫特大学哲学系）、Neelke Doorn（代尔夫特理工大学技术、政策与管理学院）、Byron Newberry（贝勒大学）。
]
