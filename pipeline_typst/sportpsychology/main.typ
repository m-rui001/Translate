#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// 运动与锻炼心理学精要：开放获取教材
// 原书：Essentials of Exercise and Sport Psychology: An Open Access Textbook
// 编者：Zachary Zenko, Leighton Jones
// 中文翻译：坟头草
// Society for Transparency, Openness, and Replication in Kinesiology, 2021
// CC BY 4.0

#import "template.typ": *
#import "figures.typ": *

#set document(
  title: "运动与锻炼心理学精要：开放获取教材",
  author: ("Zachary Zenko", "Leighton Jones", "坟头草（译）"),
)
#set page(paper: "a4", margin: (x: 2.15cm, top: 2.25cm, bottom: 2.1cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
         lang: "zh", region: "cn", hyphenate: false)
#set par(justify: true, leading: 0.85em, spacing: 0.8em,
        first-line-indent: (amount: 2em, all: true))
#set heading(numbering: none)
#show: book

#cover-page-kit((
  layout: "split", motif: "bars", seed: 9,
  bg: rgb("#f7f1e6"), deep: rgb("#1d2b45"), ink: rgb("#f8f3e8"), subink: rgb("#706a5e"), accent: rgb("#e39a4e"), accent2: rgb("#edd2a8"), accent_ink: rgb("#a5641f"), bodyink: rgb("#1f2a3e"), m1: rgb("#243a5e"), m2: rgb("#b96a28"), m3: rgb("#f7f1e6"),
  size: 36pt,
  subsize: 19pt,
  series: "STORK · OPEN TEXTBOOK",
  title: ("运动与锻炼心理学精要",),
  zhsub: "开放获取教材",
  orig: "Essentials of Exercise and Sport Psychology: An Open Access Textbook",
  tags: "运动心理学 · 锻炼 · 心理健康 · 开放获取",
  authors: "扎卡里·曾科　莱顿·琼斯　编",
  authors_orig: "Society for Transparency, Openness, and Replication in Kinesiology · 2021",
  pub: "STORK　·　2021",
  foot: "开放获取 · 中文全译本",
))

// ---------- 书名页 ----------
#page(numbering: none)[
  #v(4.2cm)
  #set par(first-line-indent: 0em, justify: false, leading: 0.9em)
  #align(center)[
    #text(size: 22pt, weight: "bold")[运动与锻炼心理学精要] \
    #v(0.4cm)
    #text(size: 14pt)[开放获取教材] \
    #v(1.2cm)
    #text(size: 12pt)[Essentials of Exercise and Sport Psychology: An Open Access Textbook] \
    #v(0.8cm)
    #text(size: 11.5pt)[Zachary Zenko and Leighton Jones (Eds.)] \
    #v(0.35cm)
    #text(size: 11pt)[Society for Transparency, Openness, and Replication in Kinesiology] \
    #v(0.35cm)
    #text(size: 11pt)[2021] \
    #v(1.6cm)
    #text(size: 12pt)[坟头草　译]
  ]
]

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(4.6cm)
  #set par(first-line-indent: 0em, justify: false, leading: 0.88em)
  #align(center)[
    #text(size: 10pt)[
      *运动与锻炼心理学精要：开放获取教材* \
      原著：*Essentials of Exercise and Sport Psychology:\
      An Open Access Textbook* \
      编者：Zachary Zenko, Leighton Jones \
      出版：Society for Transparency, Openness, and Replication in Kinesiology（STORK） \
      2021 年 \
      ISBN：978-0-578-93236-1 \
      DOI：#link("https://doi.org/10.51224/B1000")[https://doi.org/10.51224/B1000] \
      原文采用知识共享署名 4.0 国际许可协议（CC BY 4.0）。 \
      中译本由坟头草翻译；原文版权归原作者与出版者所有。 \
      \  \
      本译本依据 LibreTexts 开放教材平台整理的全书英文原文翻译。 \
      LibreTexts 平台说明：本教材通过开放教育资源 LibreTexts 项目发布，\
      可在遵守适用许可的前提下自由阅读、打印与使用；\
      平台由 NICE CXone Expert 提供技术支持，并得到美国教育部开放教材试点项目、\
      加州教育学习实验室、加州大学戴维斯分校教务长办公室与图书馆、\
      加州州立大学可负担学习解决方案项目以及 Merlot 的支持。 \
      本书中的任何观点、发现、结论或建议均为作者本人的观点，\
      不一定反映美国国家科学基金会或美国教育部的立场。
    ]
  ]
]

// ---------- 目录 ----------
#set page(numbering: "i", header: none)
#counter(page).update(1)
#show outline.entry.where(level: 1): it => {
  v(0.45em, weak: true)
  strong(it)
}
#outline(title: [目　录], depth: 2, indent: auto)

// ---------- 正文 ----------
#set page(numbering: "1", header: context {
  if counter(page).get().first() > 1 {
    set text(size: 8pt, fill: luma(125))
    align(center)[运动与锻炼心理学精要：开放获取教材]
  }
})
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
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"
#include "chapters/index.typ"
#include "chapters/glossary.typ"
#include "chapters/licensing.typ"
