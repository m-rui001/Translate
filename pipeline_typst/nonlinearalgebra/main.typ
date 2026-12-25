#show "…": it => text(font: "Noto Serif SC", it)
// 非线性代数导引
// 原书：Mateusz Michałek & Bernd Sturmfels, Invitation to Nonlinear Algebra
// AMS Graduate Studies in Mathematics 211, 2021
// 中文翻译：坟头草
#import "style.typ": *
#import "figures/figs.typ": *
#import "cover_b2.typ": b2cover-page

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

#b2cover-page()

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
