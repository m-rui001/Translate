// 配置、分配与政策：微观经济学笔记、习题与解答
// 原作者：Samuel Bowles, Weikai Chen
// 中文翻译：坟头草
// 原书：Allocation, Distribution, and Policy: Notes, Problems, and Solutions in Microeconomics
// Open Book Publishers in collaboration with the Santa Fe Institute, 2025
// CC BY-NC 4.0

#import "template.typ": *
#import "figures.typ": *

#set document(
  title: "配置、分配与政策：微观经济学笔记、习题与解答",
  author: ("Samuel Bowles", "Weikai Chen", "坟头草（译）"),
)
#set page(paper: "a4", margin: (x: 2.15cm, top: 2.25cm, bottom: 2.1cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
         lang: "zh", region: "cn", hyphenate: false)
#set par(justify: true, leading: 0.85em, spacing: 0.8em,
        first-line-indent: (amount: 2em, all: true))
#set heading(numbering: none)
#show: book

// ---------- 封面 ----------
#page(numbering: none, margin: (x: 2.2cm, top: 2.4cm, bottom: 2.2cm))[
  #v(2.5cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(110), tracking: 0.18em)[ALLOCATION, DISTRIBUTION, AND POLICY]
    #v(0.3cm)
    #text(size: 9.5pt, fill: luma(120), tracking: 0.12em)[NOTES, PROBLEMS, AND SOLUTIONS IN MICROECONOMICS]
    #v(1.2cm)
    #text(size: 31pt, weight: "bold")[配置、分配与政策]
    #v(0.55cm)
    #text(size: 17pt)[微观经济学笔记、习题与解答]
    #v(2.2cm)
    #text(size: 15pt)[塞缪尔·鲍尔斯　陈伟凯　著]
    #v(0.45cm)
    #text(size: 11pt, fill: luma(80))[Samuel Bowles　Weikai Chen]
    #v(0.55cm)
    #text(size: 11pt, fill: luma(90))[Open Book Publishers　与圣塔菲研究所（Santa Fe Institute）合作出版]
    #v(0.35cm)
    #text(size: 11pt, fill: luma(90))[2025]
    #v(2.0cm)
    #text(size: 14pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center, text(size: 8.5pt, fill: luma(120))[原文 © 2025 Samuel Bowles and Weikai Chen，CC BY-NC 4.0 许可；本译本仅供学习交流。])
]

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(4.8cm)
  #set par(first-line-indent: 0em, justify: false, leading: 0.85em)
  #align(center)[
    #text(size: 10pt)[
      *配置、分配与政策：微观经济学笔记、习题与解答*\
      原著：Samuel Bowles, Weikai Chen\
      *Allocation, Distribution, and Policy:\
      Notes, Problems, and Solutions in Microeconomics*\
      Open Book Publishers in collaboration with the Santa Fe Institute\
      2025\
      DOI: \#link("https://doi.org/10.11647/OBP.0466")[https://doi.org/10.11647/OBP.0466] \
      原文采用知识共享署名—非商业性使用 4.0 国际许可协议（CC BY-NC 4.0）。\
      中译本由坟头草翻译，仅供学习交流；原文版权归作者所有。
    ]
  ]
]

// ---------- 目录 ----------
#set page(numbering: "i", header: none)
#show outline.entry.where(level: 1): it => {
  v(0.45em, weak: true)
  strong(it)
}
#outline(title: [目　录], depth: 2, indent: auto)

// ---------- 前言（罗马页码） ----------
#page(numbering: "i")[
  #fronthead("前　言")
  #set par(first-line-indent: (amount: 2em, all: true))
  许多人参与了本书的编写。首先要感谢我们多年来的学生们：Bridget Diana、Suresh Naidu、Ceren Soylu、Katie Baird、Sung-Ha Hwang、Seung-yun Oh、Shih-Yen Pan、Meghana Prasad Nuthanapati、Jung-Kyoo Choi、Jesus Lara Jauregui、Nicolas Bohme Olivera 以及 Diogo Martins。Daniele Cassese 和 Max Greenberg 通读了全部手稿，提出了许多改进意见，并贡献了新的习题。Hong Xu 细致认真地编制了索引。圣塔菲研究所图书馆的 Caroline Seigel 提供了极为宝贵的支持。

  Wendy Carlin、Luka Crnjakovic 和 Giacomo Piccoli（CORE Econ 项目）以及 Electric Book Works 团队给予了宝贵的建议。马萨诸塞大学阿默斯特分校、锡耶纳大学以及圣塔菲研究所的经济学项目为本书思想的酝酿提供了理想的学术环境。感谢 Omidyar Network 为圣塔菲研究所“新兴政治经济学”（Emerging Political Economy）项目提供的慷慨资助。

  Weikai Chen 感谢中国人民大学经济学院的支持，也感谢人大同事和师长的建议与鼓励，这些对他的学术工作至关重要。他还感谢在思想旅程的不同阶段给予指引的老师们，包括 Zhang Junshan、Liu Fengyi、Chen Shu-Heng、Juang Wei-Torng、David Kotz、Peter Skott、Deepankar Basu、Naoki Yoshihara、Itai Sher 等。特别感谢 Qi Hao、Huang Biao、Liang Junshang 和 Zhao Junfu 一直以来的支持。最后，他深深感谢 Sam Bowles——不仅因为本书的合作，更因为从 Sam 的教学、宽厚以及对世界作为学者和教师的投入方式中获得的启发。

  欢迎读者协助完善本书。任何错误或不一致之处，可通过勘误与反馈表（\#link("https://tinyurl.com/3p27ye53")[https://tinyurl.com/3p27ye53]）报告，该表将用于指导临时更新与未来版本。

  #v(0.8em)
  #align(right)[
    Samuel Bowles，圣塔菲研究所与 CORE Econ #h(1em)\
    Weikai Chen，中国人民大学 #h(1em)
  ]
  #v(0.8em)
  #align(right)[2025 年 10 月]
]

// ---------- 正文 ----------
#set page(numbering: "1", header: context {
  if counter(page).get().first() > 1 {
    set text(size: 8pt, fill: luma(125))
    align(center)[配置、分配与政策：微观经济学笔记、习题与解答]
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
#include "chapters/bibliography.typ"
#include "chapters/glossary.typ"
#include "chapters/index.typ"
