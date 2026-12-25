#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
// 文化损失的经济学：北美原住民社群的伤害与韧性
// 原作者：Mukesh Eswaran
// 中文翻译：坟头草
// 原书：The Economics of Cultural Loss: Harm and Resilience in North American Indigenous Communities
// Open Book Publishers, 2025, CC BY 4.0

#import "template.typ": *
#show: book

#set document(
  title: "文化损失的经济学：北美原住民社群的伤害与韧性",
  author: ("Mukesh Eswaran", "坟头草（译）"),
)
#set heading(numbering: none)

// ---------- 封面 ----------
#b1-cover(
  layout: "light",
  motif: "arch",
  bg: rgb("#5a2a1e"),
  bg2: rgb("#7a3c2b"),
  accent: rgb("#e8b86a"),
  paper: rgb("#f7f1e6"),
  ink: rgb("#24150f"),
  light-ink: rgb("#e9e2d8"),
  serif: true,
  tag: "ECONOMIC ANTHROPOLOGY · 经济人类学",
  title: "文化损失的经济学",
  subtitle: "北美原住民社群的伤害与韧性",
  orig: "The Economics of Cultural Loss: Harm and Resilience in North American Indigenous Communities",
  authors: "穆克什·埃斯瓦兰　著",
  authors-en: "Mukesh Eswaran",
  translator: "坟头草　译",
  source: "原著：Open Book Publishers，2025 · CC BY 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 40pt,
  sub-size: 22pt,
  auth-size: 12.5pt,
  en-size: 9pt,
  motif-x: 108mm,
  motif-y: 154mm,
  motif-scale: 0.86,
)

// ---------- 版权页 ----------
#page(numbering: none, header: none)[
  #v(4.8cm)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.8em)
  #align(center)[
    #text(size: 9.6pt)[
      *文化损失的经济学：北美原住民社群的伤害与韧性*\
      原著：Mukesh Eswaran\
      *The Economics of Cultural Loss: Harm and Resilience in North American Indigenous Communities*\
      Open Book Publishers, Cambridge, UK, 2025\
      ISBN（平装）978-1-80511-648-6\
      ISBN（精装）978-1-80511-649-3\
      ISBN（PDF）978-1-80511-650-9\
      DOI: #link("https://doi.org/10.11647/OBP.0477")[https://doi.org/10.11647/OBP.0477]\
      \
      原文 © 2025 Mukesh Eswaran，依据知识共享署名 4.0 国际许可协议（CC BY 4.0）出版。\
      中译本由坟头草翻译，仅供学习交流；原文版权归原作者所有。
    ]
  ]
]

// ---------- 献词 ----------
#page(numbering: none, header: none)[
  #v(6.6cm)
  #align(center)[
    #set par(first-line-indent: 0pt, leading: 1.1em)
    #text(size: 11.5pt)[
      献给不列颠哥伦比亚省马斯奎姆（Musqueam）部族——\
      不列颠哥伦比亚大学坐落于其传统、祖传且未割让的领地上。\
      \
      谨致谢忱。
    ]
  ]
]

// ---------- 序言、前言、目录（罗马数字页码） ----------
#counter(page).update(1)
#page(numbering: "i", header: none)[
  #include "chapters/foreword.typ"
]
#page(numbering: "i", header: none)[
  #include "chapters/preface.typ"
]
#page(numbering: "i", header: none)[
  #show heading: set text(size: 20pt)
  #outline(title: [目录], depth: 2, indent: 1.2em)
]

// ---------- 正文页码重置 ----------
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"

// ==================== 第一部分 ====================
#part-page("第一部分", [原住民土地权利受侵蚀的影响], [PART I])
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"

// ==================== 第二部分 ====================
#part-page("第二部分", [原住民社群受侵蚀的健康后果], [PART II])
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"

// ==================== 后文 ====================
#include "chapters/references.typ"
#include "chapters/material.typ"
#include "chapters/index.typ"
