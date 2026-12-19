// 应用密码学研究生教程
// 原著：Dan Boneh, Victor Shoup, A Graduate Course in Applied Cryptography (Version 0.6, Jan. 2023)
// 中文翻译：坟头草
#import "style.typ": *

#set document(title: "应用密码学研究生教程", author: "Dan Boneh, Victor Shoup（坟头草 译）")
#set page(
  paper: "a4",
  margin: (x: 2.1cm, top: 2.25cm, bottom: 2.1cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 8pt, fill: luma(130))
      align(center)[应用密码学研究生教程]
    }
  },
)
#set text(font: ("Times New Roman", "Noto Serif SC", "New Computer Modern"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.82em, first-line-indent: (amount: 2em, all: true))
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  if it.numbering == none {
    block(above: 1.5em, below: 1.4em, align(center, text(size: 19pt, weight: "bold", it.body)))
  } else {
    block(above: 1.3em, below: 1.5em)[
      #align(center, text(size: 10.5pt, fill: luma(110), tracking: 0.25em)[第 #counter(heading).display() 章])
      #v(0.3em)
      #align(center, text(size: 19pt, weight: "bold", it.body))
    ]
  }
}
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.6em, text(size: 13.5pt, weight: "bold")[#counter(heading).display()　#it.body])
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.45em, text(size: 11.5pt, weight: "bold")[#counter(heading).display()　#it.body])
#show heading.where(level: 4): it => block(above: 0.8em, below: 0.35em, text(size: 10.5pt, weight: "bold", it.body))
#show link: set text(fill: rgb("#1f4e79"))
#show figure.where(kind: table): set figure.caption(position: top)

#let part-page(num, zh, en) = {
  pagebreak(weak: true)
  block(width: 100%, above: 28%, below: 10%, {
    align(center)[
      #text(size: 11pt, fill: luma(120), tracking: 0.25em)[#num]
      #v(0.6cm)
      #text(size: 24pt, weight: "bold")[#zh]
      #v(0.35cm)
      #text(size: 10.5pt, fill: luma(110))[#en]
    ]
  })
}

// ---------- 封面 ----------
#page(numbering: none)[
  #v(3.0cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(110), tracking: 0.22em)[A GRADUATE COURSE IN APPLIED CRYPTOGRAPHY]
    #v(0.9cm)
    #text(size: 30pt, weight: "bold")[应用密码学研究生教程]
    #v(0.7cm)
    #text(size: 13pt, fill: luma(90))[第 0.6 版（2023 年 1 月）]
    #v(2.2cm)
    #text(size: 15pt)[Dan Boneh　Victor Shoup　著]
    #v(0.5cm)
    #text(size: 13pt)[坟头草　译]
    #v(2.4cm)
    #text(size: 9.5pt, fill: luma(120))[本译本仅供学习交流，原文版权归作者所有。]
  ]
  #v(1fr)
  #align(center, text(size: 9pt, fill: luma(130))[译自：https://toc.cryptobook.us/book.pdf])
]

// ---------- 前言 ----------
#set page(numbering: "i")
#counter(page).update(0)
#show heading.where(level: 1): it => block(above: 1.4em, below: 1.2em, align(center, text(size: 18pt, weight: "bold", it.body)))
#include "preface.typ"

// ---------- 目录 ----------
#page(numbering: "i")[
  #show heading: set text(size: 20pt, weight: "bold")
  #outline(title: [目录], depth: 2, indent: 1.2em)
]

// ---------- 正文 ----------
#set page(numbering: "1")
#counter(page).update(0)
#counter(heading).update(0)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  if it.numbering == none {
    block(above: 1.5em, below: 1.4em, align(center, text(size: 19pt, weight: "bold", it.body)))
  } else {
    block(above: 1.3em, below: 1.5em)[
      #align(center, text(size: 10.5pt, fill: luma(110), tracking: 0.25em)[第 #counter(heading).display() 章])
      #v(0.3em)
      #align(center, text(size: 19pt, weight: "bold", it.body))
    ]
  }
}

#include "ch01.typ"
#part-page("PART I", "私钥密码学", "Secret Key Cryptography")
#include "ch02.typ"
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"

#part-page("PART II", "公钥密码学", "Public Key Cryptography")
// #include "ch10.typ"
// #include "ch11.typ"
// #include "ch12.typ"
// #include "ch13.typ"
// #include "ch14.typ"
// #include "ch15.typ"
// #include "ch16.typ"
#include "ch17.typ"

#part-page("PART III", "密码学协议", "Protocols")
#include "ch18.typ"
#include "ch19.typ"
#include "ch20.typ"
// #include "ch21.typ"
// #include "ch22.typ"
// #include "ch23.typ"

#part-page("PART IV", "附录", "Appendices")
#set heading(numbering: none)
#include "appA.typ"
#include "appB.typ"
#include "appC.typ"
#include "appD.typ"
#include "references.typ"
