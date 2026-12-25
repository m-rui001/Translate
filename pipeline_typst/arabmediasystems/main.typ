#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *

#show: book

#include "chapters/00_front.typ"

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i", header: none)
#counter(page).update(1)
#include "chapters/01_bios.typ"

// ---------------- 正文 ----------------
#set page(numbering: "1")
#counter(page).update(1)
#include "chapters/02_intro.typ"
#include "chapters/03_ch01.typ"
#include "chapters/04_ch02.typ"
#include "chapters/05_ch03.typ"
#include "chapters/06_ch04.typ"
#include "chapters/07_ch05.typ"
#include "chapters/08_ch06.typ"
#include "chapters/09_ch07.typ"
#include "chapters/10_ch08.typ"
#include "chapters/11_ch09.typ"
#include "chapters/12_ch10.typ"
#include "chapters/13_ch11.typ"
#include "chapters/14_ch12.typ"
#include "chapters/15_ch13.typ"
#include "chapters/16_ch14.typ"
#include "chapters/17_ch15.typ"
#include "chapters/18_ch16.typ"
#include "chapters/19_ch17.typ"
#include "chapters/20_ch18.typ"
#include "chapters/21_conclusion.typ"
#include "chapters/22_back.typ"
