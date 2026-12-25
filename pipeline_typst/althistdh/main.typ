#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#cover-page()
#title-page()
#copyright-page()

// ---------------- 出版说明 / 致谢 ----------------
#include "chapters/00_frontmatter.typ"

// ---------------- 目录（罗马页码） ----------------
#toc-page()

// ---------------- 正文（阿拉伯页码） ----------------
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/01_intro.typ"
#include "chapters/02_golumbia.typ"
#include "chapters/03_kocurek.typ"
#include "chapters/04_schlundvials.typ"
#include "chapters/05_jacob.typ"
#include "chapters/06_kim.typ"
#include "chapters/07_chang.typ"
#include "chapters/08_juhasz.typ"
#include "chapters/09_salter.typ"
#include "chapters/11_lasmana.typ"
#include "chapters/12_fiormonte.typ"
#include "chapters/13_achang.typ"
#include "chapters/14_senier.typ"
#include "chapters/15_clapper.typ"
#include "chapters/16_stringfield.typ"
#include "chapters/17_hyman.typ"
#include "chapters/18_ross.typ"
#include "chapters/19_russell.typ"
#include "chapters/20_contributors.typ"
