#show "…": it => text(font: "Noto Serif SC", it)
// 度量代数几何
// Metric Algebraic Geometry
// Paul Breiding, Kathlén Kohn, Bernd Sturmfels
// 中文翻译：坟头草
#import "style.typ": *
#import "figures.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#import "cover_b2.typ": b2cover-page

#set document(
  title: "度量代数几何",
  author: ("Paul Breiding", "Kathlén Kohn", "Bernd Sturmfels", "坟头草（译）"),
)

#show: book

#b2cover-page()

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
