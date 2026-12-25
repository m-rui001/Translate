#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page

#set document(
  title: "神经科学基础（Foundations of Neuroscience）",
  author: "凯西·亨利 著；坟头草 译",
)

#show: book

#b2cover-page()
#title-page()
#copyright-page()
#toc-page()

// ---------------- 前置部分 ----------------
#set page(numbering: "i")
#include "chapters/ch00_front.typ"

// ---------------- 正文 ----------------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

= 第一单元　神经元结构与功能
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"

= 第二单元　神经元通信
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"

= 第三单元　神经系统的组织
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"

= 第四单元　感觉系统
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"

= 第五单元　运动系统
#include "chapters/ch34.typ"
#include "chapters/ch35.typ"
#include "chapters/ch36.typ"
#include "chapters/ch37.typ"
#include "chapters/ch38.typ"

= 第六单元　神经内分泌系统
#include "chapters/ch39.typ"
#include "chapters/ch40.typ"
#include "chapters/ch41.typ"
#include "chapters/ch42.typ"
#include "chapters/ch43.typ"
#include "chapters/ch44.typ"

= 第七单元　行为神经科学
#include "chapters/ch45.typ"
#include "chapters/ch46.typ"
#include "chapters/ch47.typ"

= 第八单元　图像与动画的详细替代文本
#include "chapters/alt1.typ"
#include "chapters/alt2.typ"
#include "chapters/alt3.typ"
#include "chapters/alt4.typ"
#include "chapters/alt5.typ"

= 术语表
#include "chapters/glossary1.typ"
