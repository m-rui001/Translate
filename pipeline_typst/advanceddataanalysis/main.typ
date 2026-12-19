// 《高级数据分析：初等视角》
// 原作者：Cosma Rohilla Shalizi（Advanced Data Analysis from an Elementary Point of View）
// 中文翻译：坟头草
#import "style.typ": *

#set document(
  title: "高级数据分析：初等视角",
  author: ("Cosma Rohilla Shalizi", "坟头草（译）"),
)

// ---------- 封面 ----------
#page(numbering: none)[
  #v(2.7cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(110), tracking: 0.18em)[ADVANCED DATA ANALYSIS]
    #v(0.2cm)
    #text(size: 9.5pt, fill: luma(120), tracking: 0.12em)[FROM AN ELEMENTARY POINT OF VIEW]
    #v(1.2cm)
    #text(size: 30pt, weight: "bold", fill: accent)[高级数据分析]
    #v(0.5cm)
    #text(size: 16pt, fill: luma(50))[初等视角]
    #v(2.0cm)
    #text(size: 15pt)[Cosma Rohilla Shalizi　著]
    #v(0.45cm)
    #text(size: 11.5pt, fill: luma(90))[2025/2026 年草案]
    #v(2.6cm)
    #text(size: 14pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center, text(size: 8.5pt, fill: luma(130))[本译本仅供学习交流；原文版权归作者 Cosma Rohilla Shalizi 所有。])
]

// ---------- 献词 ----------
#page(numbering: none)[
  #v(7cm)
  #align(center)[
    #text(size: 12pt, style: "italic")[
      献给我的父母 \
      并纪念我的祖父母
    ]
  ]
]

// ---------- 目录 ----------
#page(numbering: "i")[
  #show heading: set text(size: 18pt, weight: "bold")
  #outline(title: [目录], depth: 2, indent: auto)
]
#set page(numbering: "1")

// ---------- 引言 ----------
#show: book

// ---------- 引言 ----------
#include "intro.typ"

// ---------- 第一部分 ----------
#partpage("PART I", "回归及其推广")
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

// ---------- 第二部分 ----------
#partpage("PART II", "分布与潜在结构")
#include "ch14.typ"
#include "ch15.typ"
#include "ch16.typ"
#include "ch17.typ"
#include "ch18.typ"

// ---------- 第三部分 ----------
#partpage("PART III", "因果推断")
#include "ch19.typ"
#include "ch20.typ"
#include "ch21.typ"
#include "ch22.typ"

// ---------- 第四部分 ----------
#partpage("PART IV", "相依数据")
#include "ch23.typ"
#include "ch24.typ"

// ---------- 在线附录 ----------
#partpage("ONLINE APPENDICES", "在线附录")
#include "appA.typ"
#include "appB.typ"
#include "appC.typ"
#include "appD.typ"
#include "appE.typ"
#include "appF.typ"
#include "appG.typ"
#include "appH.typ"
#include "appI.typ"
#include "appJ.typ"

// ---------- 数据分析作业 ----------
#include "assignments.typ"

// ---------- 参考文献与索引 ----------
#include "bibliography.typ"
#include "index.typ"
