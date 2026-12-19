// 高级宏观经济学：简明指南
// 原作者：Filipe Campante, Federico Sturzenegger, Andrés Velasco
// 中文翻译：坟头草
// 原书：Advanced Macroeconomics: An Easy Guide, LSE Press, 2021/2024, CC BY-NC 4.0
#import "template.typ": *

#set document(
  title: "高级宏观经济学：简明指南",
  author: ("Filipe Campante", "Federico Sturzenegger", "Andrés Velasco", "坟头草（译）"),
)
#set page(
  paper: "a4",
  margin: (x: 2.15cm, top: 2.35cm, bottom: 2.2cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 8pt, fill: luma(130))
      align(center)[高级宏观经济学：简明指南]
    }
  },
)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.82em, first-line-indent: (amount: 2em, all: true))
#set heading(numbering: none)

#show link: set text(fill: rgb("#1f4e79"))

// ---------- 封面 ----------
#page(numbering: none)[
  #v(2.8cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(110), tracking: 0.28em)[ADVANCED MACROECONOMICS]
    #v(0.25cm)
    #text(size: 10pt, fill: luma(120), tracking: 0.3em)[AN EASY GUIDE]
    #v(1.1cm)
    #text(size: 31pt, weight: "bold")[高级宏观经济学]
    #v(0.45cm)
    #text(size: 17pt)[简明指南]
    #v(2.0cm)
    #text(size: 15pt)[Filipe Campante　Federico Sturzenegger　Andrés Velasco　著]
    #v(0.45cm)
    #text(size: 11pt, fill: luma(90))[Johns Hopkins University　Universidad de San Andrés　London School of Economics]
    #v(0.35cm)
    #text(size: 11pt, fill: luma(90))[LSE Press　2021 年初版 / 2024 年修订重印]
    #v(2.2cm)
    #text(size: 14pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center, text(size: 8.5pt, fill: luma(130))[原文 © 2021 作者，LSE Press 出版，CC BY-NC 4.0 许可；本译本仅供学习交流。])
]

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(5.5cm)
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #text(size: 10pt)[
      *高级宏观经济学：简明指南*\
      原著：Filipe Campante, Federico Sturzenegger, Andrés Velasco\
      *Advanced Macroeconomics: An Easy Guide*\
      LSE Press, London, 2021（2024 年修订重印）\
      ISBN 9781909890688（平装）/ 9781909890695（PDF）\
      DOI: \#link("https://doi.org/10.31389/lsepress.ame")[https://doi.org/10.31389/lsepress.ame] \
      原文采用知识共享署名—非商业性使用 4.0 国际许可协议（CC BY-NC 4.0）。\
      中译本由坟头草翻译，仅供学习交流；原文版权归作者所有。
    ]
  ]
]

// ---------- 献词 ----------
#page(numbering: none)[
  #v(6.5cm)
  #align(center)[
    #set par(first-line-indent: 0em)
    #text(size: 11.5pt, style: "italic")[
      谨以此书献给我们各自的家人——\
      Renata、Sofia、Marina、Isabel\
      Josefina、Felipe、Agustín、Sofía\
      Consuelo、Rosa、Ema、Gaspar\
      你们对我们意味着一切。\
      \
      也献给三位挚爱的良师益友，\
      感念他们慷慨分享的智慧：\
      Alberto Alesina\
      Rudiger Dornbusch\
      Carlos Diaz Alejandro\
      谢谢你们。
    ]
  ]
]

// ---------- 前言、致谢、作者简介 ----------
#page(numbering: "i")[
  #set heading(numbering: none)
  #include "chapters/front.typ"
]

// ---------- 目录 ----------
#page(numbering: "i")[
  #show heading: set text(size: 20pt, weight: "bold")
  #outline(title: [目录], depth: 3, indent: 1.2em)
]
#set page(numbering: "1")
#counter(page).update(1)

// ==================== 第一部分 ====================
#part-page("第一部分", [增长理论], [PART I · GROWTH THEORY])
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

// ==================== 第二部分 ====================
#part-page("第二部分", [世代交叠模型], [PART II · OVERLAPPING GENERATIONS MODELS])
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"

// ==================== 第三部分 ====================
#part-page("第三部分", [消费与投资], [PART III · CONSUMPTION AND INVESTMENT])
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"

// ==================== 第四部分 ====================
#part-page("第四部分", [短期波动], [PART IV · SHORT TERM FLUCTUATIONS])
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"

// ==================== 第五部分 ====================
#part-page("第五部分", [货币与财政政策], [PART V · MONETARY AND FISCAL POLICY])
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"

// ==================== 附录 ====================
#include "chapters/appA.typ"
#include "chapters/appB.typ"
#include "chapters/appC.typ"
