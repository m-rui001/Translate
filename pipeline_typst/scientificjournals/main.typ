#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// 《科学期刊史：皇家学会的出版事业 1665—2015》
// 原作者：Aileen Fyfe, Noah Moxham, Julie McDougall-Waters, Camilla Mørk Røstvik
// 中文翻译：坟头草
#import "template.typ": *
#import "figures.typ": *

#set document(
  title: "科学期刊史：皇家学会的出版事业 1665—2015",
  author: ("Aileen Fyfe", "Noah Moxham", "Julie McDougall-Waters", "Camilla Mørk Røstvik", "坟头草（译）"),
)

#cover-page-kit((
  layout: "split", motif: "arches", seed: 3,
  bg: rgb("#f7f0e8"), deep: rgb("#3a1220"), ink: rgb("#fbf3e6"), subink: rgb("#766a61"), accent: rgb("#ddad62"), accent2: rgb("#edcd9c"), accent_ink: rgb("#9c5a20"), bodyink: rgb("#33131f"), m1: rgb("#4a1a2c"), m2: rgb("#b3702a"), m3: rgb("#f7f0e8"),
  serif: true,
  size: 44pt,
  subsize: 18pt,
  series: "UCL PRESS · SCIENCE HISTORY",
  title: ("科学期刊史",),
  zhsub: "皇家学会的出版事业 1665—2015",
  orig: "A History of Scientific Journals: Publishing at the Royal Society, 1665–2015",
  tags: "科学史 · 期刊出版 · 皇家学会 · 知识传播",
  authors: "Aileen Fyfe 等　著",
  authors_orig: "Fyfe · Moxham · McDougall-Waters · Røstvik · UCL Press 2022",
  pub: "UCL Press　·　2022",
  foot: "开放获取 · CC BY 4.0",
))

// ---------- 书名页 ----------
#page(numbering: none)[
  #set par(first-line-indent: 0pt)
  #v(4.8cm)
  #align(center)[
    #text(size: 26pt, weight: "bold", fill: accent)[科学期刊史]
    #v(0.5cm)
    #text(size: 15pt, fill: luma(55))[皇家学会的出版事业，1665—2015]
    #v(1.6cm)
    #text(size: 12pt)[艾琳·法伊夫、诺亚·莫克瑟姆、朱莉·麦克杜格尔-沃特斯]
    #v(0.15cm)
    #text(size: 12pt)[卡米拉·默克·勒斯特维克　著]
    #v(0.6cm)
    #text(size: 11.5pt)[坟头草　译]
  ]
]

// ---------- 版权页 ----------
#page(numbering: none)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #v(11.3cm)
  #text(size: 8.7pt, fill: luma(60))[
    *A History of Scientific Journals: Publishing at the Royal Society, 1665–2015* \
    Aileen Fyfe, Noah Moxham, Julie McDougall-Waters and Camilla Mørk Røstvik \
    原版由 UCL Press 于 2022 年出版，以 Creative Commons Attribution-NonCommercial 4.0 International（CC BY-NC 4.0）许可开放获取。 \
    中文译本仅供学习交流；原文文字与图片版权归作者及相关权利人所有。 \
    版权页信息：ISBN 978-1-80008-233-5（平装）；ISBN 978-1-80008-232-8（PDF）；DOI: 10.14324/111.9781800082328。
  ]
]

// ---------- 目录 ----------
#page(numbering: "i")[
  #counter(page).update(1)
  #set par(first-line-indent: 0pt)
  #show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  #outline(title: [目录], depth: 2, indent: auto)
]

// ---------- 正文 ----------
#set page(numbering: "1")
#counter(page).update(1)
#show: book

#include "chapters/front.typ"
#include "chapters/intro.typ"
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
#include "chapters/reflections.typ"
#include "chapters/bibliography.typ"
#include "chapters/index.typ"
