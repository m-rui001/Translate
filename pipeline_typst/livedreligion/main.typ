#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#cover-page()
#title-page()
#copyright-page()

// ---------------- 目录（罗马页码） ----------------
#toc-page()

// ---------------- 正文（阿拉伯页码） ----------------
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_intro.typ"
#include "chapters/01_intro_sec1.typ"
#include "chapters/02_gordon.typ"
#include "chapters/03_harkins.typ"
#include "chapters/04_dellisola.typ"
#include "chapters/05_belayche.typ"
#include "chapters/06_patzelt.typ"
#include "chapters/07_rutherford.typ"
#include "chapters/08_salvo.typ"
#include "chapters/09_wischmeyer.typ"
#include "chapters/10_intro_sec2.typ"
#include "chapters/11_graham.typ"
#include "chapters/12_petridou.typ"
#include "chapters/13_huntercrawley.typ"
#include "chapters/14_denzey.typ"
#include "chapters/15_intro_sec3.typ"
#include "chapters/16_gasparini.typ"
#include "chapters/17_rieger.typ"
#include "chapters/18_raja.typ"
#include "chapters/19_borg.typ"
#include "chapters/19_borg_refs.typ"
#include "chapters/20_intro_sec4.typ"
#include "chapters/21_degelmann.typ"
#include "chapters/22_arcari.typ"
#include "chapters/23_berthelot.typ"
#include "chapters/24_boin.typ"
#include "chapters/25_bracht.typ"
#include "chapters/26_urciuoli.typ"
#include "chapters/27_bio.typ"
#include "chapters/28_index.typ"
