#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *
#import "cover_b2.typ": b2cover-page

#show: book

#b2cover-page()

// ---------------- 扉页 / 版权页 ----------------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #v(2.6cm)
  #align(center)[
    #text(size: 9.4pt, fill: luma(90), font: ("Times New Roman", "Noto Sans SC"))[实验药理学手册　第 257 卷]
    #v(0.6em)
    #text(size: 9.4pt, fill: luma(90), font: ("Times New Roman", "Noto Sans SC"))[HANDBOOK OF EXPERIMENTAL PHARMACOLOGY · VOLUME 257]
    #v(2.2cm)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[非临床药理学与生物医学的]
    #v(0.35em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[良好研究实践]
    #v(0.85em)
    #line(length: 30%, stroke: 1pt + c-accent)
    #v(0.85em)
    #text(size: 11.6pt, fill: luma(45))[Good Research Practice in Non-Clinical Pharmacology and Biomedicine]
    #v(1.8cm)
    #text(size: 11pt)[编者　安东·别斯帕洛夫　马丁·C·米歇尔　托马斯·施特克勒]
    #v(0.3em)
    #text(size: 10pt, fill: luma(60))[Anton Bespalov　Martin C. Michel　Thomas Steckler]
    #v(2.0cm)
    #text(size: 10.5pt, fill: c-main)[坟头草　译]
  ]
]

#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #v(1.2cm)
  #text(size: 15pt, weight: "bold", fill: c-main-d)[版权与出版信息]
  #v(0.4em)
  #line(length: 100%, stroke: 0.8pt + c-line)
  #v(0.8em)
  #text(size: 9.6pt)[
    原书：Anton Bespalov, Martin C. Michel, Thomas Steckler (eds.), *Good Research Practice in Non-Clinical Pharmacology and Biomedicine*, Handbook of Experimental Pharmacology, Volume 257, Springer, Cham, 2020. DOI: 10.1007/978-3-030-33656-1.\
    #v(0.4em)
    本书原版依据知识共享“署名 4.0 国际许可协议”（CC BY 4.0）授权出版，各章版权归相应作者所有。本中文译本依据同一许可协议发表，译为中文并重组排版，仅用于学术交流与知识传播。\
    #v(0.4em)
    原书封面设计与插图版权见各章图注说明；第三方位图材料的使用许可见相应章节开放获取说明。译本中所有示意图凡标明自绘者，均由译者按原书内容以中文重绘。\
    #v(0.4em)
    本书中出现的通用名、商标、商品名及生产厂商均仅用于识别与说明目的，不表示与任何商业机构存在赞助或关联关系。\
    #v(0.4em)
    中文书名：非临床药理学与生物医学的良好研究实践\
    译者：坟头草\
    出版年份：2026 年\
    许可协议：CC BY 4.0（https://creativecommons.org/licenses/by/4.0/）
  ]
]

// ---------------- 目录 ----------------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #v(0.6cm)
  #align(center)[
    #text(size: 18pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.25em)
    #line(length: 24%, stroke: 1.2pt + c-accent)
  ]
  #v(0.6em)
  #outline(title: none, indent: 1.4em, depth: 2)
]

// ---------------- 正文 ----------------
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
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
