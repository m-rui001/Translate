#show "…": it => text(font: "Noto Serif SC", it)
#import "cover_b2.typ": b2cover-page
// ============================================================
//  《兽医预防医学》（Veterinary Preventive Medicine）中文译本
//  原作者：Margaret Root Kustritz
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set document(
  title: "兽医预防医学",
  author: ("Margaret Root Kustritz", "坟头草（译）"),
  keywords: ("兽医预防医学", "Veterinary Preventive Medicine", "疫苗", "寄生虫", "营养", "动物福利"),
)

#show: book

#b2cover-page()
#title-page()
#copyright-page()
#toc-page()

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_front.typ"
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
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18_appendix.typ"
