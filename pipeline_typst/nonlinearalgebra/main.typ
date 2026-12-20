// 非线性代数导引
// 原书：Mateusz Michałek & Bernd Sturmfels, Invitation to Nonlinear Algebra
// AMS Graduate Studies in Mathematics 211, 2021
// 中文翻译：坟头草
#import "style.typ": *
#import "figures/figs.typ": *

#set document(
  title: "非线性代数导引",
  author: ("Mateusz Michałek", "Bernd Sturmfels", "坟头草（译）"),
)
#set page(
  paper: "a4",
  margin: (x: 2.15cm, top: 2.35cm, bottom: 2.15cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 8pt, fill: luma(130))
      align(center)[非线性代数导引]
    }
  },
)
#show: book

// ---------- 封面 ----------
#page(numbering: none)[
  #v(2.7cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(110), tracking: 0.28em)[INVITATION TO NONLINEAR ALGEBRA]
    #v(0.3cm)
    #text(size: 9.5pt, fill: luma(120), tracking: 0.14em)[AMS GRADUATE STUDIES IN MATHEMATICS 211]
    #v(1.1cm)
    #text(size: 31pt, weight: "bold")[非线性代数导引]
    #v(0.55cm)
    #text(size: 15pt)[Mateusz Michałek　&　Bernd Sturmfels　著]
    #v(1.9cm)
    #text(size: 12pt, fill: luma(80))[American Mathematical Society · 2021]
    #v(2.4cm)
    #text(size: 14pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center, text(size: 9pt, fill: luma(130))[本译本仅供学习交流，原文版权归作者与 American Mathematical Society 所有。])
]

// ---------- 前言 ----------
#page(numbering: none)[
  #counter(heading).update(0)
  #heading(level: 1, numbering: none)[前言]
  #include "preface.typ"
]

// ---------- 目录 ----------
#page(numbering: "i")[
  #counter(heading).update(0)
  #show heading: set text(size: 18pt, weight: "bold")
  #outline(title: [目录], depth: 2, indent: 1.2em)
]

#set page(numbering: "1")
#counter(heading).update(0)
#counter(page).update(1)

#include "ch01.typ"
#include "ch02.typ"
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#include "ch11.typ"
#include "ch12.typ"
#include "ch13.typ"

// ---------- 参考文献 ----------
#counter(heading).update(0)
#include "refs.typ"
