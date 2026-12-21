#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

// ============================================================
//  封面
// ============================================================
#set page(header: none, numbering: none, margin: (x: 2.3cm, top: 2.2cm, bottom: 2.0cm))
#set par(first-line-indent: 0pt)

#block(height: 100%, width: 100%)[
  #align(center)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 9.5pt, fill: luma(95), tracking: 0.06em)[
      Compact Textbooks in Mathematics
    ]
  ]
  #v(1.25em)
  #line(length: 100%, stroke: 0.6pt + luma(150))
  #v(4.6em)
  #align(center)[
    #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 35pt, fill: accent, tracking: 0.08em)[
      微分几何
    ]
    #v(0.85em)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 18.5pt, fill: accent2)[
      从弹性曲线到 Willmore 曲面
    ]
    #v(1.5em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: luma(95))[
      Differential Geometry: From Elastic Curves to Willmore Surfaces
    ]
    #v(2.4em)
    #canvas({
      import draw: *
      // 抽象曲线与曲面纹样
      let blue = rgb("#2f6f8f")
      let gold = rgb("#b07a45")
      bezier(
        (0.4, 0.7), (2.0, 2.0), (4.2, -0.9), (6.2, 0.9),
        stroke: (paint: blue, thickness: 1.5pt),
      )
      bezier(
        (6.2, 0.9), (7.6, 2.1), (9.2, 0.2), (10.2, 1.0),
        stroke: (paint: blue, thickness: 1.5pt),
        mark: (end: "stealth", fill: blue, scale: 0.7),
      )
      bezier(
        (0.2, -0.4), (2.6, 0.6), (4.0, 1.4), (6.0, 0.2),
        stroke: (paint: gold, thickness: 1.1pt, dash: ("dot", 2pt)),
      )
      bezier(
        (6.0, 0.2), (7.8, -0.8), (9.0, 0.9), (10.4, 0.5),
        stroke: (paint: gold, thickness: 1.1pt, dash: ("dot", 2pt)),
      )
      circle((5.2, 0.75), radius: 0.24, fill: rgb("#eef4f8"), stroke: 1.2pt + blue)
      line((5.2, 0.75), (6.1, 1.25), stroke: 1.1pt + blue, mark: (end: "stealth", fill: blue, scale: 0.55))
    })
    #v(2.3em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, fill: luma(25))[
      Ulrich Pinkall　·　Oliver Gross
    ]
    #v(0.75em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.3pt, fill: luma(85))[
      著　·　Birkhäuser / Springer Nature 2024
    ]
  ]
  #v(1fr)
  #align(center)[
    #line(length: 42%, stroke: 0.50pt + luma(150))
    #v(0.75em)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 12.2pt, fill: accent)[坟头草　译]
    #v(0.5em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, fill: luma(105))[
      中文译本 · 依据 CC BY 4.0 许可译出
    ]
  ]
]

// ============================================================
//  版权与许可页（罗马数字 i）
// ============================================================
#pagebreak()
#set page(numbering: "i", number-align: center, header: none, margin: (inside: 2.1cm, outside: 1.8cm, top: 2.1cm, bottom: 1.9cm))
#counter(page).update(1)
#set par(first-line-indent: 0pt, leading: 0.86em, spacing: 0.7em)
#set text(size: 9.1pt)

#v(1.2em)
#text(font: ("Noto Sans SC", "Times New Roman"), size: 11.2pt, weight: "bold", fill: accent)[图书信息]
#v(0.5em)

#grid(
  columns: (5.8em, 1fr),
  column-gutter: 0.6em,
  row-gutter: 0.38em,
  [原书名], [Differential Geometry: From Elastic Curves to Willmore Surfaces],
  [作者], [Ulrich Pinkall，Oliver Gross],
  [丛书], [Compact Textbooks in Mathematics],
  [出版者], [Birkhäuser, Cham（Springer Nature Switzerland AG）],
  [出版年], [2024],
  [ISBN], [978-3-031-39837-7（纸本）；978-3-031-39838-4（电子版）],
  [DOI], [https://doi.org/10.1007/978-3-031-39838-4],
  [中文译者], [坟头草],
)

#v(1.1em)
#text(font: ("Noto Sans SC", "Times New Roman"), size: 11.2pt, weight: "bold", fill: accent)[版权与许可]
#v(0.4em)

本作品原文以开放获取方式出版，遵循 Creative Commons Attribution 4.0 International License（CC BY 4.0，https://creativecommons.org/licenses/by/4.0/）许可。该许可允许以任何媒介或格式复制、分享、改编、分发与再创作，前提是须适当署名原作者与来源、提供许可协议链接，并说明是否作出修改。本书中文译本依据同一许可译出并发布；书中译名、中文表述与版式调整由译者完成，原文作者不对翻译中的错误负责。

原书中的图片及其他第三方材料，除另有注明外，均纳入本书的 CC BY 4.0 许可；若拟超出本许可范围使用，须另行取得版权持有人许可。

原书由 Birkhäuser（www.birkhauser-science.com）出版，出版公司注册地为 Springer Nature Switzerland AG, Gewerbestrasse 11, 6330 Cham, Switzerland。

#v(1.1em)
#text(font: ("Noto Sans SC", "Times New Roman"), size: 11.2pt, weight: "bold", fill: accent)[致谢与资助]
#v(0.4em)

原书出版得到德国研究基金会（DFG，项目编号 195170736，TRR109 “Discretization in Geometry and Dynamics”）以及柏林工业大学开放获取出版基金资助，并获得 SideFX 软件公司的支持。作者感谢 Javier Villegas、Geoff Goss 与 William Irvine 惠允使用其图像。

#v(1fr)
#align(right)[
  #text(size: 8.8pt, fill: luma(95))[中文译本排版：Typst 0.15.1]
]

// ============================================================
//  前言
// ============================================================
#pagebreak()
#set page(numbering: "i", number-align: center, header: none)
#counter(page).update(2)

#block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold", fill: accent)[前言]
  #v(0.3em)
  #line(length: 100%, stroke: 0.8pt + accent)
]
#set par(first-line-indent: (amount: 2em, all: true), leading: 0.85em, spacing: 0.8em, justify: true)
#set text(size: 10.4pt)

本书源于 2020 年春季学期在柏林工业大学（Technische Universität Berlin）开设的一门曲线与曲面微分几何课程。全书 13 章大致对应那个学期的 13 周教学内容。

像牛顿、伯努利和欧拉这样的微分学先驱，都曾立即把自己的思想应用于曲线与曲面问题。1673 年，牛顿定义了一条平面曲线的曲率 $kappa$；1691 年，雅各布·伯努利刻画了弹性平面曲线（历史概览参见 [30]、[25] 或 [3]），也就是在所有端点固定的曲线中使弯曲能量积分 $integral kappa^2 dif s$ 达到极小的曲线。1859 年，基尔霍夫（Kirchhoff）指出，弹性曲线的切向量遵循旋转陀螺轴的运动规律 [19]。即便在今天，曲线微分几何在其他科学中的许多应用——从 DNA 链的盘绕（参见 [37]）到计算机生成图像中的头发建模（参见 [4]）——仍然围绕弹性曲线展开。我们对曲线理论的阐述强调它与变分法的联系，并将相当深入地探讨弹性曲线。

曲线理论还有动态的一面，即研究曲线随时间的形变。1906 年，列维-奇维塔（Levi-Civita）的学生达·里奥斯（Da Rios）推导出一个演化方程 [33]，即所谓的“细丝流”（filament flow），用来描述流体中涡丝的运动（第 5.3 节）。1932 年，列维-奇维塔写下了细丝在该流动下保持形状不变时应满足的方程 [24]。1991 年，兰格（Langer）与珀尔莱恩（Perline）证明，这类细丝可能的形状恰好由弹性曲线给出 [31]，而这一事实当年未能被列维-奇维塔发现。早在 1972 年，桥本（Hasimoto）就已证明细丝流是一种所谓的孤子方程 [15]。时至今日，这一洞见仍然是曲线理论不断获得灵感的源泉（综述见 [10]）。

极小化曲线的长度会得到直线段；而极小化具有给定边界曲线的曲面面积积分 $integral det$，则会引出一类丰富的曲面，即所谓极小曲面（第 12.4 节）。1744 年，欧拉已经证明，在所有以给定圆周为边界的旋转曲面中，悬链面使面积达到极小（参见 [13]）。在固定所围体积的条件下极小化面积，会得到平均曲率为常数 $H$ 的曲面（第 12.5 节）。对曲面而言，与曲线弯曲能量积分 $integral kappa^2 dif s$ 相对应的量是所谓的 Willmore 泛函 $integral H^2 det$（第 13.1 节）。在曲面的语境下，与弹性曲线相对应的对象是所谓的 Willmore 曲面，我们将在第 13.2 节推导其方程。2012 年，马克斯（Marques）与内维斯（Neves）证明了所谓的 Willmore 猜想（参见 [26]）：$RR^3$ 中任意环面的 Willmore 泛函至少为 $2 pi^2$。这是微分几何发展史上的一个重大里程碑。

微分几何中一个贯穿始终的主题是曲率与拓扑之间的相互作用。在第 3.4 节中，我们将证明闭平面曲线的曲率积分 $integral kappa dif s$ 等于 $2 pi$ 乘以一个整数，即所谓曲线 $gamma$ 的切向绕数。在第 3.6 节中，我们将沿着惠特尼（Whitney）与格劳斯坦（Graustein）的路线，介绍他们在 1937 年证明的结论：这个整数刻画了所有闭平面曲线所成空间的连通分支 [45]。在曲面的语境中，与之对应的结果是闭曲面的高斯-博内定理 [8]，我们将在第 10.2 节证明它。

阅读本书只需要多变量微积分（包括积分的变量代换公式）、常微分方程的 Picard–Lindelöf 定理，以及向量微积分中的格林定理。不需要流形理论，也不需要泛函分析的结果。带约束的变分问题在这些预备知识下即可处理，因为我们对带约束临界点的定义（定义 2.19）比通常的定义略强。同样，我们之所以能够不深入代数拓扑而讨论闭曲面的亏格，要归功于我们对 $RR^2$ 中具有光滑边界的紧区域的定义（定义 6.1）。我们的定义直观且与标准定义等价，但要证明这种等价性则需要额外的大量工作。

#v(1.5em)
#grid(
  columns: (1fr, auto),
  align(left)[柏林，德国],
  align(right)[Ulrich Pinkall],
)
#grid(
  columns: (1fr, auto),
  align(left)[2021 年 1 月],
  align(right)[Oliver Gross],
)

// ============================================================
//  致谢
// ============================================================
#pagebreak()
#set page(numbering: "i", number-align: center, header: none)
#counter(page).update(3)
#block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold", fill: accent)[致谢]
  #v(0.3em)
  #line(length: 100%, stroke: 0.8pt + accent)
]
#set par(first-line-indent: (amount: 2em, all: true), leading: 0.85em, spacing: 0.8em, justify: true)
#set text(size: 10.4pt)

本项工作得到德国研究基金会（DFG——German Research Foundation）项目编号 195170736、TRR109 “Discretization in Geometry and Dynamics” 以及柏林工业大学开放获取出版基金的资助。SideFX 软件公司亦提供了额外支持。作者诚挚感谢 Javier Villegas、Geoff Goss 和 William Irvine 惠允使用他们的图像。

#v(1.4em)
#align(right)[#text(fill: luma(80))[—— 原书作者]]
