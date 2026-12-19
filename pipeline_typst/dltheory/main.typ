// 深度学习理论原理（The Principles of Deep Learning Theory）中文译本
// Typst 0.15+ 主文件
#import "template.typ": book, chp, heading-numbering

#show: book

// ================= 封面 =================
#page(header: none, footer: none)[
  #v(2.5cm)
  #align(center)[
    #text(size: 28pt, weight: "bold", fill: rgb("#1a3c6e"))[深度学习理论原理]
    #v(0.55cm)
    #text(size: 15pt, fill: rgb("#233d5c"))[理解神经网络的有效理论进路]
    #v(1.8cm)
    #line(length: 55%, stroke: 0.7pt + rgb("#1a3c6e"))
    #v(1.2cm)
    #text(size: 12.5pt, fill: luma(70))[The Principles of Deep Learning Theory]
    #v(0.2cm)
    #text(size: 11pt, fill: luma(95))[An Effective Theory Approach to Understanding Neural Networks]
    #v(2.2cm)
    #text(size: 13pt)[Daniel A. Roberts　Sho Yaida]
    #v(0.35cm)
    #text(size: 10.5pt, fill: luma(85))[与 Boris Hanin 合作研究]
    #v(1.7cm)
    #text(size: 12.5pt)[坟头草　译]
  ]
]

// ================= 目录 =================
#pagebreak()
#set text(size: 10.2pt)
#outline(
  title: [#text(size: 19pt, weight: "bold", fill: rgb("#1a3c6e"))[目录]],
  depth: 3,
)

// ================= 前言（不编号） =================
#set heading(numbering: none)
#include "chapters/preface.typ"

// 重置标题计数器：首章 = 0
#counter(heading).update(0)
#set heading(numbering: heading-numbering)

// ================= 正文各章 =================
#chp.update("0")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch00.typ"

#chp.update("1")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch01.typ"

#chp.update("2")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch02.typ"

#chp.update("3")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch03.typ"

#chp.update("4")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch04.typ"

#chp.update("5")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch05.typ"

#chp.update("6")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch06.typ"

#chp.update("7")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch07.typ"

#chp.update("8")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch08.typ"

#chp.update("9")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch09.typ"

#chp.update("10")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch10.typ"

#chp.update("11")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/ch11.typ"

#chp.update("∞")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/chInfinity.typ"

#chp.update("ε")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/chEpsilon.typ"

#chp.update("A")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/appA.typ"

#chp.update("B")
#counter(math.equation).update(0)
#counter(figure.where(kind: image)).update(0)
#include "chapters/appB.typ"

// ================= 参考文献（不编号） =================
#set heading(numbering: none)
#include "refs.typ"
