// 《引力、宇宙学与天体物理学：与女性先驱者一同探索与发现之旅》
// 原书：Betti Hartmann & Jutta Kunz (eds.), Gravity, Cosmology, and Astrophysics,
//       Lecture Notes in Physics 1022, Springer 2023（CC BY 4.0；2024 年更正）
// 中文翻译：坟头草
#import "template.typ": *

#set document(title: "引力、宇宙学与天体物理学（坟头草译）",
              author: "Betti Hartmann, Jutta Kunz 编")
#show: book

// ---------- 封面 ----------
#page(numbering: none, header: none)[
  #v(2.1cm)
  #align(center)[
    #text(size: 9.4pt, fill: luma(110), tracking: 0.16em)[LECTURE NOTES IN PHYSICS · VOLUME 1022]
    #v(0.35cm)
    #text(size: 9.4pt, fill: luma(110))[Gravity, Cosmology, and Astrophysics]
    #v(0.15cm)
    #text(size: 9.4pt, fill: luma(110))[A Journey of Exploration and Discovery with Female Pioneers]
    #v(0.9cm)
    #text(size: 25.5pt, weight: "bold", font: ("Times New Roman", "Noto Serif SC"))[
      引力、宇宙学与天体物理学
    ]
    #v(0.35cm)
    #text(size: 14pt, weight: "bold", font: ("Times New Roman", "Noto Serif SC"))[
      与女性先驱者一同探索与发现之旅
    ]
    #v(0.75cm)
    #text(size: 12pt, fill: luma(70))[Betti Hartmann　　Jutta Kunz　编]
    #v(0.25cm)
    #text(size: 10pt, fill: luma(100))[Jocelyn Bell Burnell　序]
    #v(0.25cm)
    #text(size: 10pt, fill: luma(100))[Springer，2023（CC BY 4.0）]
    #v(0.85cm)
    #block(width: 55%)[
      #line(length: 100%, stroke: 0.6pt + luma(160))
    ]
    #v(0.45cm)
    #text(size: 13pt)[坟头草　译]
    #v(0.25cm)
    #text(size: 9.4pt, fill: luma(110))[全书十二章均保留原文全部公式、图表与参考文献]
  ]
]

// ---------- 版权信息 ----------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #v(7.6cm)
  #text(size: 9pt, fill: luma(70))[
    原书：Betti Hartmann & Jutta Kunz (eds.), *Gravity, Cosmology, and Astrophysics: A Journey of Exploration and Discovery with Female Pioneers*, Lecture Notes in Physics 1022. Springer, Cham, 2023. ISBN 978-3-031-42095-5（印刷版），ISBN 978-3-031-42096-2（电子版）. DOI: `https://doi.org/10.1007/978-3-031-42096-2`. 2024 年更正见 DOI: `https://doi.org/10.1007/978-3-031-42096-2_13`.\
    版权声明：© The Author(s) 2023, corrected publication 2024，采用知识共享署名—非商业性使用 4.0 国际许可协议（CC BY-NC 4.0）出版，电子版为开放获取。\
    中文译本：坟头草译，仅供学习研究之用。
  ]
]

// ---------- 题献 ----------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #v(7.2cm)
  #align(center)[
    #text(size: 10.8pt, fill: luma(55))[
      谨以此书献给所有来自代表性不足群体的科学家。
    ]
  ]
]

// ---------- 目录 ----------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #show outline.entry.where(level: 1): it => {
    v(0.5em, weak: true)
    strong(it)
  }
  #show outline.entry.where(level: 2): it => {
    set text(size: 9.7pt)
    it
  }
  #align(center, text(size: 18pt, weight: "bold", font: ("Noto Sans SC",), tracking: 0.15em)[目　录])
  #v(0.6em)
  #outline(title: none, depth: 2)
]

// ---------- 正文：前置部分 ----------
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_front.typ"

// ---------- 第一部分 ----------
#include "chapters/01_ch1.typ"
#include "chapters/02_ch2.typ"
#include "chapters/03_ch3.typ"
#include "chapters/04_ch4.typ"
#include "chapters/05_ch5.typ"

// ---------- 第二部分 ----------
#include "chapters/06_ch6.typ"
#include "chapters/07_ch7.typ"

// ---------- 第三部分 ----------
#include "chapters/08_ch8.typ"
#include "chapters/09_ch9.typ"

// ---------- 第四部分 ----------
#include "chapters/10_ch10.typ"
#include "chapters/11_ch11.typ"
#include "chapters/12_ch12.typ"

// ---------- 更正与术语表 ----------
#include "chapters/13_corr_glossary.typ"
