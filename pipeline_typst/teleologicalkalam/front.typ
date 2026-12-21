#import "template.typ": *

// ============================================================
//  前置部分：封面、扉页、版权页、献词、致谢、插图目录
// ============================================================

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: rgb("#f2f1ec"), {
  place(top + left, dx: 0mm, dy: 0mm, block(width: 210mm, height: 10mm, fill: accent))
  // 宇宙—秩序—设计的抽象同心弧与星点
  place(top + right, dx: -18mm, dy: 24mm, {
    let c = rgb("#2f5d86")
    for r in (13mm, 23mm, 33mm, 44mm) {
      place(top + left, dx: 44mm - r, dy: 0mm,
        circle(radius: r, stroke: (paint: c.lighten(68%), thickness: 0.7pt), fill: none))
    }
    place(top + left, dx: 41mm, dy: 3mm, circle(radius: 2.8mm, fill: gold.lighten(15%), stroke: none))
    place(top + left, dx: 23mm, dy: 17mm, circle(radius: 1.5mm, fill: accent.lighten(40%), stroke: none))
    place(top + left, dx: 65mm, dy: 15mm, circle(radius: 1.1mm, fill: accent.lighten(55%), stroke: none))
    place(top + left, dx: 72mm, dy: 30mm, circle(radius: 0.9mm, fill: gold.lighten(30%), stroke: none))
    place(top + left, dx: 10mm, dy: 35mm, circle(radius: 1.2mm, fill: accent.lighten(50%), stroke: none))
    place(top + left, dx: 51mm, dy: 9mm, line(start: (0mm, 0mm), end: (11mm, 8mm), stroke: 0.5pt + c.lighten(55%)))
  })
  pad(left: 23mm, right: 23mm, top: 94mm, bottom: 15mm)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 9.5pt, tracking: 0.14em, fill: accent2)[PALGRAVE 宗教哲学前沿]
    #v(8mm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 33pt, weight: "bold", fill: accent)[再论目的论论证与]
    #v(1.2mm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 33pt, weight: "bold", fill: accent)[卡拉姆宇宙论论证]
    #v(7.5mm)
    #block(width: 44mm, height: 1.2pt, fill: gold)
    #v(7mm)
    #block(width: 150mm)[
      #set par(leading: 0.95em, first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, fill: luma(55))[The Teleological and Kalam]
      #linebreak()
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, fill: luma(55))[Cosmological Arguments Revisited]
      #v(2.5mm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, fill: luma(68))[Andrew Loke]
    ]
    #v(25mm)
    #text(size: 12.5pt, fill: luma(30))[安德鲁·洛克　著]
    #v(2.8mm)
    #text(size: 9.5pt, fill: luma(58))[香港浸会大学宗教与哲学系]
    #v(13mm)
    #text(size: 12pt, fill: luma(38))[坟头草　译]
    #v(8mm)
    #text(size: 9pt, fill: luma(58))[Palgrave Macmillan / Springer Nature　开放获取（CC BY 4.0）　2022]
  ]
})

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 23mm, y: 25mm))
#align(center)[
  #v(20mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, fill: luma(60), tracking: 0.13em)[PALGRAVE FRONTIERS IN PHILOSOPHY OF RELIGION]
  #v(15mm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 29pt, weight: "bold", fill: accent)[再论目的论论证与]
  #v(2mm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 29pt, weight: "bold", fill: accent)[卡拉姆宇宙论论证]
  #v(9mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 13.5pt, fill: luma(55))[The Teleological and Kalam Cosmological]
  #linebreak()
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 13.5pt, fill: luma(55))[Arguments Revisited]
  #v(22mm)
  #text(size: 14pt, fill: luma(28))[安德鲁·洛克　著]
  #v(4mm)
  #text(size: 10pt, fill: luma(58))[Andrew Loke]
  #v(2mm)
  #text(size: 10pt, fill: luma(58))[香港浸会大学宗教与哲学系]
  #v(20mm)
  #text(size: 12pt, fill: luma(38))[坟头草　译]
  #v(30mm)
  #text(size: 10pt, fill: luma(55))[Palgrave Macmillan]
]

// ---------- 版权页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 24mm, y: 27mm))
#v(140mm)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.48em)
  #set text(size: 8.7pt, fill: luma(45))
  原书名：The Teleological and Kalam Cosmological Arguments Revisited

  作者：Andrew Loke（安德鲁·洛克），香港浸会大学宗教与哲学系

  丛书：Palgrave Frontiers in Philosophy of Religion

  出版：Palgrave Macmillan / Springer Nature Switzerland AG，2022

  ISSN 2634-6176；ISSN 2634-6184（电子版）

  ISBN 978-3-030-94402-5（纸本）；ISBN 978-3-030-94403-2（电子版）

  DOI: https://doi.org/10.1007/978-3-030-94403-2

  #v(2mm)
  原书以知识共享署名 4.0 国际许可协议（CC BY 4.0）开放获取出版，
  许可条款见 http://creativecommons.org/licenses/by/4.0/。

  中文译本由坟头草翻译，仅用于学术交流；译文随原书采用 CC BY 4.0 许可。
  书中引文、术语与文献均力求忠实于原著；译名与行文由译者负责。
]

// ---------- 献词 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 24mm, y: 28mm))
#v(105mm)
#align(center)[
  #set par(first-line-indent: 0pt, leading: 0.9em)
  #text(size: 11pt, fill: luma(40))[谨献给 J. P. 莫兰]
  #v(4mm)
  #text(size: 9.6pt, fill: luma(55))[感谢他教授我哲学，]
  #linebreak()
  #text(size: 9.6pt, fill: luma(55))[以及多年来予我的启发与鼓励。]
]

// ---------- 致谢 ----------
#pagebreak()
#set page(header: none, numbering: "i", number-align: center, margin: (x: 24mm, y: 24mm))
#block(above: 0.2em, below: 0.9em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold", fill: accent)[致谢]
]
本书的主要构想最早形成于 2007 年我于拜欧拉大学（Biola University）求学期间。当时宗教哲学课上正在讨论目的论论证，我开始思索：一个人如何才能排除对“设计”假说的一切替代方案？一个想法以逻辑三段论的形式浮现出来；本书正是对这一想法的展开。

本书也是我此前著作《上帝与终极起源》（God and Ultimate Origins, Springer Nature, 2017）的续篇。自该书出版以来，我有幸与哲学家亚历克斯·马尔帕斯（Alex Malpass, 2019）和格雷厄姆·奥皮（Graham Oppy, 2020）就卡拉姆宇宙论论证展开辩论，并与许多人就相关争论进行交流。我对他们反对意见的回应，构成本书的一个重要部分。我感谢这些交流，并已在本书脚注中说明他们的贡献。

我还在世界哲学大会（北京大学，2018）、美国宗教学会年会（2020），以及牛津大学、伯明翰大学、新加坡国立大学、南洋理工大学和台湾大学举办的会议与研讨会上报告过自己的论证；感谢所获得的反馈。

本书涵盖的议题具有跨学科性质。我感谢不同学科学者的交流与帮助。尤其要感谢科学家 Aron Wall、Luke Barnes、Peter Bussey、Don Page、Chan Man Ho，数学家 Tung Shi Ping，神学家 Mark Harris 与 Alister McGrath，以及哲学家 William Lane Craig、Graham Oppy、Wes Morriston、Alex Malpass、Josh Rasmussen、Wesley Wildman、Bruce Reichenbach、Garry DeWeese、Jacobus Erasmus、Andres Luco、Frederick Choo、Lee Wang Yen、Jonathan Chan、Mark Boone、Kwan Kai Man、Steve Palmquist、Andrew Brenner、Chan Kai Yan、Brian Wong、Rope Kojonen、Tim Maness、Phil Goff 和张纪基（Zhang Jiji）热情而有助益的通信。

感谢 Yujin Nagasawa 推荐我的选题，感谢 Springer Nature/Palgrave 团队——特别是 Brendan George、Rebecca Hinsley 和 Md Saif——高效率的协助，以及匿名审稿人有益的评论与出版建议。也感谢研究助理 Vincent Chan 在参考文献方面提供的帮助。

本书研究由香港研究资助局早期职业生涯计划（ECS）项目“对上帝存在的宇宙论论证与目的论论证的重新评估”（项目编号 22603119）资助，并部分得到香港特别行政区研究资助局项目（EdUHK 18606721）的支持。

#v(4mm)
#align(right)[
  #set par(first-line-indent: 0pt)
  2021 年 7 月 31 日
  #linebreak()
  于香港
]

// ---------- 插图目录 ----------
#pagebreak()
#set page(header: none, numbering: "i", number-align: center, margin: (x: 24mm, y: 24mm))
#block(above: 0.2em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold", fill: accent)[插图目录]
]
#grid(
  columns: (5.2em, 1fr),
  column-gutter: 1em,
  row-gutter: 0.85em,
  [#text(weight: "bold", fill: accent)[图 5.1]], [带熵反转的反弹宇宙学],
  [#text(weight: "bold", fill: accent)[图 5.2]], [事件被构成的过程],
)
