#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *
#import "cover_b2.typ": b2cover-page

#show: book

// 封面与扉页不编页码
#set page(numbering: none, footer: none)
#b2cover-page()
#title-page()

// 前言部分：罗马数字页码
#set page(numbering: "i", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display("i")]
])
#counter(page).update(1)
#include "chapters/ch00.typ"

// 目录：罗马数字页码
#pagebreak(weak: true)
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　录]
]
#v(0.55em)
#outline(title: none, depth: 2, indent: auto)

// 正文：阿拉伯数字页码从 1 开始
#pagebreak()
#set page(numbering: "1", footer: context [
  #set text(size: 9pt, fill: luma(120))
  #align(center)[#counter(page).display("1")]
])
#counter(page).update(1)

#include "chapters/ch01.typ"

#partpage("一", "入门", [
  本篇为学习分析的方法与工具打下基础：首先介绍全书配套的丰富教育数据集，随后引导读者从零开始学习 R 语言、使用 R 进行数据清洗与整理，掌握面向教育研究者的入门统计学，并学会用 R 对教育数据进行可视化与规范报告。
])

#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"

#partpage("二", "机器学习方法", [
  本篇介绍学习分析中两类核心的无监督与监督学习范式：预测建模（包括特征工程、模型训练、评估与可解释性）以及聚类分析——既比较基于相异度的方法（K 均值、K 中心点、层次聚类等），也深入讲解基于模型的潜在剖面分析。
])

#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"

#partpage("三", "时序方法", [
  学习是一个随时间展开的过程。本篇系统讲解刻画学习时序动态的方法：序列分析、VaSSTra 纵向过程建模、马尔可夫模型与隐马尔可夫模型、多通道序列分析，以及教育过程挖掘。
])

#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"

#partpage("四", "网络分析", [
  关系性数据揭示了学习者、教师与内容之间的互动结构。本篇介绍社会网络分析基础与 R 教程、学习网络中的社区检测、时序网络分析，以及认知网络分析（ENA）与有序网络分析（ONA）。
])

#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"

#partpage("五", "心理测量", [
  心理测量学为学习分析提供了效度与信度的基石。本篇涵盖心理网络分析、因子分析（探索性与验证性）与结构方程模型，并在末章以复杂系统视角反思教育研究对个体差异、异质性与不确定性的关注。
])

#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"

#include "chapters/ch99.typ"
