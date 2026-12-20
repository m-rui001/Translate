// 度量代数几何
// Metric Algebraic Geometry
// Paul Breiding, Kathlén Kohn, Bernd Sturmfels
// 中文翻译：坟头草
#import "style.typ": *
#import "figures.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set document(
  title: "度量代数几何",
  author: ("Paul Breiding", "Kathlén Kohn", "Bernd Sturmfels", "坟头草（译）"),
)

#show: book

// ---------- 封面 ----------
#page(numbering: none, margin: (x: 2cm, top: 2.2cm, bottom: 2cm))[
  #v(1.4cm)
  #align(center)[
    #text(size: 9.5pt, fill: luma(110), tracking: 0.22em)[OBERWOLFACH SEMINARS　53]
    #v(0.7cm)
    #text(size: 11pt, fill: luma(90), font: "Times New Roman")[Metric Algebraic Geometry]
    #v(0.25cm)
    #text(size: 28pt, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))[度量代数几何]
    #v(0.55cm)
    #line(length: 42%, stroke: 0.7pt + luma(150))
    #v(0.45cm)
    #text(size: 13.5pt, font: "Times New Roman")[Paul Breiding　·　Kathlén Kohn　·　Bernd Sturmfels]
  ]
  #v(0.9cm)
  #align(center, canvas({
    import draw: *
    set-style(stroke: (thickness: 0.8pt))
    // 抽象代数曲线与法向距离示意（封面装饰）
    let curve = ((0.0, 0.15), (0.45, 0.68), (1.0, 0.82), (1.55, 0.42), (2.05, 0.36), (2.55, 0.72), (3.1, 0.52), (3.65, 0.05), (4.15, -0.28), (4.7, -0.12), (5.2, 0.18))
    line(..curve, stroke: (paint: rgb("#1f4e79"), thickness: 1.4pt))
    line(..curve.map(p => (p.at(0), p.at(1) - 0.14)), stroke: (paint: rgb("#c0392b"), thickness: 0.7pt, dash: "dashed"))
    let pts = ((1.0, 0.82), (2.05, 0.36), (3.1, 0.52), (4.15, -0.28))
    for p in pts {
      let q = (p.at(0) + 0.3, p.at(1) + 0.42)
      line(p, q, stroke: (paint: rgb("#0f6b5c"), thickness: 0.7pt))
      circle(p, radius: 0.045, fill: rgb("#c0392b"), stroke: none)
      circle(q, radius: 0.035, fill: rgb("#0f6b5c"), stroke: none)
    }
    circle((2.05, 0.36), radius: 0.12, stroke: (paint: rgb("#5a3e7a"), thickness: 0.7pt))
  }))
  #v(1.2cm)
  #align(center)[
    #text(size: 12pt)[坟头草　译]
    #v(0.35cm)
    #text(size: 9pt, fill: luma(105))[Birkhäuser　·　Oberwolfach Seminars 第 53 卷　·　2024]
  ]
  #v(1fr)
  #align(center, text(size: 8.5pt, fill: luma(125))[
    原著以 Creative Commons Attribution 4.0 International 许可发布；本译本供学习与研究使用。
  ])
]

// ---------- 版权与许可 ----------
#page(numbering: none)[
  #v(2.2cm)
  #par(first-line-indent: 0pt)[
    #text(weight: "bold", size: 12pt)[度量代数几何] \
    #text(size: 10pt)[Metric Algebraic Geometry] \
    Paul Breiding、Kathlén Kohn、Bernd Sturmfels 著 \
    中文翻译：坟头草
  ]
  #v(1.2em)
  #line(length: 100%, stroke: 0.5pt + luma(180))
  #v(0.8em)
  #par(first-line-indent: 0pt, leading: 0.78em)[#set text(size: 9.4pt)
    原书信息：Paul Breiding, Kathlén Kohn, Bernd Sturmfels, *Metric Algebraic Geometry*, Oberwolfach Seminars 53, Birkhäuser, 2024. \
    ISBN 978-3-031-51461-6（纸质版）；ISBN 978-3-031-51462-3（电子版）。 \
    DOI: 10.1007/978-3-031-51462-3。
  ]
  #v(0.8em)
  #par(first-line-indent: 0pt, leading: 0.78em)[#set text(size: 9.4pt)
    版权与许可：© The Editor(s)（如适用）与作者，2024。本书为开放获取出版物，依据 Creative Commons Attribution 4.0 International License（CC BY 4.0，http://creativecommons.org/licenses/by/4.0/）的条款授权。允许以任何媒介或格式使用、共享、改编、分发与复制，只要适当署名原作者与来源、提供该许可链接，并说明是否作出修改。书中的图片或其他第三方材料亦包含在本书的 CC BY 许可之内，除非在材料的致谢中另有说明。若不在许可范围内使用材料，或超出许可范围，需直接向版权持有人取得许可。一般性描述名称、注册名称、商标、服务标记等的使用并不表示即使没有特别声明，这些名称也不受相关保护法律与法规的约束。出版商、作者与编辑假定本书中的建议与信息在出版之日准确无误。出版商对地理管辖权的法律地位及机构隶属关系保持中立。
  ]
  #v(0.8em)
  #par(first-line-indent: 0pt, leading: 0.78em)[#set text(size: 9.4pt)
    本书由 Birkhäuser（www.birkhauser-science.com）出版，该品牌隶属于 Springer Nature Switzerland AG；注册地址：Gewerbestrasse 11, 6330 Cham, Switzerland。 \
    本项工作得到 Max-Planck-Institut für Mathematik in den Naturwissenschaften 与 MPDL 的支持。 \
    中文译本由坟头草翻译；封面与插图重绘说明见各图。
  ]
]

// ---------- 献词 ----------
#page(numbering: none)[
  #v(8cm)
  #align(center)[
    #text(size: 12pt, style: "italic")[
      献给 Andrea、Jonas、Hyungsook，以及我们的家人。 \
      ♥
    ]
  ]
]

// ---------- 前言 ----------
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[前言]
#include "front.typ"

// ---------- 目录 ----------
#pagebreak()
#set page(numbering: "i")
#counter(page).update(1)
#show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
#outline(title: [目录], depth: 2, indent: 1.35em)
#pagebreak()

// ---------- 正文 ----------
#counter(heading).update(0)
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
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"

// ---------- 参考文献 ----------
#counter(heading).update(1)
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[参考文献]
#include "chapters/references.typ"
