#show "…": it => text(font: "Noto Serif SC", it)
// 《词汇功能语法手册》
// 原书：Handbook of Lexical Functional Grammar, ed. Mary Dalrymple
//       Language Science Press, 2023（CC BY 4.0）
// 中文翻译：坟头草
#import "template.typ": *
#import "cover_b2.typ": b2cover-page

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#b2cover-page()
#title-page()
#copyright-page()
#include "chapters/00_series.typ"

// ---------------- 目录（罗马页码） ----------------
#toc-page()

// ---------------- 正文（阿拉伯页码） ----------------
#set page(numbering: "1", margin: (left: 2.05cm, right: 2.05cm, top: 2.1cm, bottom: 2.0cm))
#counter(page).update(1)

#include "chapters/00_preface.typ"

#part-page(1, [概览与导论], subtitle: "Overview and introduction")
#include "chapters/01_ch01.typ"
#include "chapters/02_ch02.typ"
#include "chapters/03_ch03.typ"

#part-page(2, [语法现象], subtitle: "Grammatical phenomena")
#include "chapters/04_ch04.typ"
#include "chapters/05_ch05.typ"
#include "chapters/06_ch06.typ"
#include "chapters/07_ch07.typ"
#include "chapters/08_ch08.typ"
#include "chapters/09_ch09.typ"
#include "chapters/10_ch10.typ"
#include "chapters/11_ch11.typ"
#include "chapters/12_ch12.typ"
#include "chapters/13_ch13.typ"
#include "chapters/14_ch14.typ"

#part-page(3, [语法模块与接口], subtitle: "Grammatical modules and interfaces")
#include "chapters/15_ch15.typ"
#include "chapters/16_ch16.typ"
#include "chapters/17_ch17.typ"
#include "chapters/18_ch18.typ"
#include "chapters/19_ch19.typ"

#part-page(4, [语言学学科], subtitle: "Linguistic disciplines")
#include "chapters/20_ch20.typ"
#include "chapters/21_ch21.typ"

#part-page(5, [形式与计算问题及应用], subtitle: "Formal and computational issues and applications")
#include "chapters/22_ch22.typ"
#include "chapters/23_ch23.typ"
#include "chapters/24_ch24.typ"
#include "chapters/25_ch25.typ"

#part-page(6, [语系与地区], subtitle: "Language families and regions")
#include "chapters/26_ch26.typ"
#include "chapters/27_ch27.typ"
#include "chapters/28_ch28.typ"
#include "chapters/29_ch29.typ"
#include "chapters/30_ch30.typ"
#include "chapters/31_ch31.typ"
#include "chapters/32_ch32.typ"
#include "chapters/33_ch33.typ"
#include "chapters/34_ch34.typ"
#include "chapters/35_ch35.typ"
#include "chapters/36_ch36.typ"

#part-page(7, [与其他语言学理论的比较], subtitle: "Comparing LFG with other linguistic theories")
#include "chapters/37_ch37.typ"
#include "chapters/38_ch38.typ"
#include "chapters/39_ch39.typ"
#include "chapters/40_ch40.typ"
#include "chapters/41_ch41.typ"
#include "chapters/42_ch42.typ"
#include "chapters/43_ch43.typ"

#include "chapters/44_glossary.typ"
#include "chapters/45_index.typ"
