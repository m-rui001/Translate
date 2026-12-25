#show "…": it => text(font: "Noto Serif SC", it)
// 《临床前学生的微生物学、药理学与免疫学》中文译本
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#b2cover-page()
#title-page()
#copyright-page()
#toc-page()

// ===== 前置部分（罗马页码） =====
#set page(numbering: "i")
#include "chapters/00_intro.typ"
#include "chapters/00_authors.typ"
#include "chapters/00_ack.typ"
#include "chapters/00_instr.typ"

// ===== 正文（阿拉伯页码，从 1 开始） =====
#set page(numbering: "1")
#counter(page).update(1)
#include "chapters/01_immune.typ"
#include "chapters/02_micro.typ"
#include "chapters/03_skin.typ"
#include "chapters/04_gi.typ"
#include "chapters/05_resp.typ"
#include "chapters/06_circ.typ"
#include "chapters/07_urinary.typ"
#include "chapters/08_nervous.typ"
#include "chapters/09_pharm.typ"
#include "chapters/10_appA.typ"
#include "chapters/11_appB.typ"
