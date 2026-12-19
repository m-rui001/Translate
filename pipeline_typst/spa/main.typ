// 静态程序分析 —— 中文 Typst 书稿主文件
// 原著：Anders Møller、Michael I. Schwartzbach, Static Program Analysis (2026 修订版)
// 翻译：坟头草译
#import "template.typ": *

#set document(title: "静态程序分析", author: "Anders Møller, Michael I. Schwartzbach；坟头草 译")

#show: book-style

// ---------- 封面 ----------
#page(numbering: none)[
  #v(3.2cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(110), tracking: 0.28em)[STATIC PROGRAM ANALYSIS]
    #v(1.0cm)
    #text(size: 32pt, weight: "bold", font: ("Noto Serif SC",))[静态程序分析]
    #v(0.7cm)
    #text(size: 13pt, fill: luma(80))[Anders Møller　Michael I. Schwartzbach　著]
    #v(0.35cm)
    #text(size: 10.5pt, fill: luma(100))[奥胡斯大学计算机科学系]
    #v(2.8cm)
    #text(size: 15pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center, text(size: 8.8pt, fill: luma(130))[
    原文版权 © 2008–2026 Anders Møller & Michael I. Schwartzbach \
    采用 CC BY-NC-ND 4.0 许可协议发布；本译本仅供学习交流。\
    2026 年 10 月 15 日修订版
  ])
]

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(1fr)
  #align(center)[
    #text(size: 10pt)[
      原书名：Static Program Analysis \
      作者：Anders Møller、Michael I. Schwartzbach \
      版本：2026 年 10 月 15 日 \
      原书网站：#link("https://cs.au.dk/~amoeller/spa/")[cs.au.dk/~amoeller/spa/]
    ]
    #v(1.2em)
    #text(size: 9.5pt, fill: luma(90))[
      原著采用 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 \
      国际许可协议（CC BY-NC-ND 4.0）发布。中文译本仅供学习交流。
    ]
  ]
  #v(1fr)
]

// ---------- 目录 ----------
#set page(numbering: "i")
#show outline.entry.where(level: 1): it => {
  v(0.8em, weak: true)
  set block(above: 0.45em, below: 0.2em)
  text(weight: "bold", it)
}
#outline(title: [目　录], depth: 2, indent: auto)

// ---------- 正文 ----------
#counter(page).update(1)
#set page(numbering: "1")

#include "front.typ"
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
#include "notation.typ"
#include "bib.typ"
