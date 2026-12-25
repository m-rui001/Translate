#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cetz_dags.typ": *
#show: book

#cover-page()
#title-page()
#toc-page()

#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/intro.typ"
#part-page("第一编", "无模型的因果推断", "Causal inference without models")
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#part-page("第二编", "用模型进行因果推断", "Causal inference with models")
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#[
  #set par(leading: 0.84em, spacing: 0.7em)
  #include "chapters/ch14.typ"
]
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#part-page("第三编", "时变处理的因果推断", "Causal inference for time-varying treatments")
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/refs.typ"
