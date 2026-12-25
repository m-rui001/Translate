#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
// 《音乐的力量：证据探索》中文译本
// Susan Hallam & Evangelos Himonides, The Power of Music (OBP, 2022)
// 中文翻译：坟头草
// 编译：typst compile main.typ "../../out/音乐的力量：证据探索（坟头草译）.pdf"
// ============================================================
#import "template.typ": *
#import "figures.typ": *

#set document(
  title: "音乐的力量：证据探索",
  author: ("Susan Hallam", "Evangelos Himonides", "坟头草"),
)

#show: book

#cover-page()
#imprint-page()

// ---------------- 前置部分（罗马数字） ----------------
#set page(numbering: "i", header: none)
#counter(page).update(1)
#toc-page()

#include "chapters/ch00_bio.typ"
#include "chapters/ch01_preface.typ"

// ---------------- 正文（阿拉伯数字，从 1 重新计数） ----------------
#set page(numbering: "1", header: book-header)
#counter(page).update(1)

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
#include "chapters/ch18.typ"
#include "chapters/ch19_reflections.typ"

#include "chapters/ch20_bibliography.typ"

#include "chapters/ch21_index.typ"
