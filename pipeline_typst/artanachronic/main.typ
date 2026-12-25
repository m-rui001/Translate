#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《艺术、历史与1990年以来的时代错位干预》中文译本 —— 主文件
//  原作者：Eva Kernbauer（埃娃·克恩鲍尔）
//  中文翻译：坟头草
//  原书：Art, History, and Anachronic Interventions Since 1990
//        Routledge, 2022（CC BY-NC 4.0）
// ============================================================

#import "template.typ": *
#import "figures.typ": *

#show: book

// ---------------- 封面、扉页、版权页（无页码） ----------------
#frontmatter()

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i")
#counter(page).update(1)
#toc-page()

#include "chapters/00_front.typ"

// ---------------- 正文（阿拉伯页码，从 1 开始） ----------------
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/01_intro.typ"
#include "chapters/02_ch01.typ"
#include "chapters/03_ch02.typ"
#include "chapters/04_ch03.typ"
#include "chapters/05_ch04.typ"
#include "chapters/06_ch05.typ"
#include "chapters/07_ch06.typ"
#include "chapters/08_ch07.typ"
#include "chapters/09_ch08.typ"
#include "chapters/10_ch09.typ"
#include "chapters/11_ch10.typ"
#include "chapters/12_bib.typ"
#include "chapters/13_index.typ"
