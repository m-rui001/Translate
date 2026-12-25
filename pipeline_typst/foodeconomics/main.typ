#show "…": it => text(font: "Noto Serif SC", it)
// 食物经济学：农业、营养与健康
// 原书：Food Economics: Agriculture, Nutrition, and Health
// 作者：William A. Masters, Amelia B. Finaret
// Palgrave Macmillan, 2024（开放获取，CC BY 4.0）
// 中文翻译：坟头草

#import "template.typ": *
#import "cover_b2.typ": b2cover-page

#set document(
  title: "食物经济学：农业、营养与健康",
  author: ("William A. Masters", "Amelia B. Finaret", "坟头草（译）"),
)
#set heading(numbering: none)
#show: book

// ---------- 封面 ----------
#b2cover-page()

// ---------- 扉页 ----------
#title-page()

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(3.6cm)
  #set par(first-line-indent: 0em, justify: false, leading: 0.85em)
  #align(center)[
    #text(size: 9.6pt)[
      *食物经济学：农业、营养与健康*\
      原著：William A. Masters, Amelia B. Finaret\
      *Food Economics: Agriculture, Nutrition, and Health*\
      Palgrave Macmillan（Springer Nature Switzerland AG），2024\
      ISBN 978-3-031-53839-1　ISBN 978-3-031-53840-7（电子书）\
      DOI: #link("https://doi.org/10.1007/978-3-031-53840-7")[https://doi.org/10.1007/978-3-031-53840-7] \
      原文采用知识共享署名4.0国际许可协议（CC BY 4.0）出版。\
      封面照片：W. A. Masters（2011年摄），乌干达一座农民的粮仓。\
      中译本由坟头草翻译，依 CC BY 4.0 许可发布；原文版权归作者所有。
    ]
  ]
]

// ---------- 前置部分 ----------
#include "chapters/front.typ"

// ---------- 目录 ----------
#toc-page()

// ---------- 图表目录 ----------
#include "chapters/figlist.typ"

// ---------- 正文 ----------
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
#include "chapters/epilogue.typ"
#include "chapters/index.typ"
