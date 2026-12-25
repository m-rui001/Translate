#show "…": it => text(font: "Noto Serif SC", it)
// 贝叶斯认知模型：逆向工程心智（MIT Press, 2024）
// Thomas L. Griffiths、Nick Chater、Joshua B. Tenenbaum 编，坟头草译
#import "template.typ": *
#import "cetz.typ": *

#show: book

#include "frontmatter.typ"

#include "chapters/preface.typ"

= 第一部分　基础 <part:1>
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

= 第二部分　高级主题 <part:2>
#include "chapters/interlude.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#[
  #set par(spacing: 0.7em)
  #include "chapters/ch11.typ"
]
#[
  #set par(leading: 0.86em, spacing: 0.55em)
  #include "chapters/ch12.typ"
]
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#[
  #set par(spacing: 0.7em)
  #include "chapters/ch21.typ"
]
#include "chapters/ch22.typ"

#include "chapters/conclusion.typ"
#include "chapters/acknowledgments.typ"
#include "chapters/references.typ"
