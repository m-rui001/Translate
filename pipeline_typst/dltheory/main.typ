#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
// 深度学习理论原理（The Principles of Deep Learning Theory）中文译本
// Typst 0.15+ 主文件
#import "template.typ": book, chp, heading-numbering

#show: book

// ================= 封面 =================
#b1-cover(
  layout: "dark",
  motif: "network",
  bg: rgb("#1c2228"),
  bg2: rgb("#2c353e"),
  accent: rgb("#e88b3a"),
  paper: rgb("#f4f2ee"),
  ink: rgb("#171b1f"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "DEEP LEARNING THEORY · 深度学习理论",
  title: "深度学习理论原理",
  subtitle: "理解神经网络的有效理论进路",
  orig: "The Principles of Deep Learning Theory: An Effective Theory Approach to Understanding Neural Networks",
  authors: "Daniel A. Roberts　Sho Yaida　著",
  translator: "坟头草　译",
  source: "原著：作者自出版，2021",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 40pt,
  sub-size: 22pt,
  auth-size: 10.8pt,
  en-size: 9pt,
  motif-x: 112mm,
  motif-y: 158mm,
  motif-scale: 0.9,
)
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
