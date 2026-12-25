#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#cover-page()
#title-page()
#copyright-page()

// ---------------- 目录（罗马页码） ----------------
#counter(page).update(1)
#toc-page()
#figlist-page(
  [图 4.1], [哈吉亚·索菲亚教堂北侧鼓室伊格纳提奥斯马赛克肖像], [64],
  [图 5.1], [卢森堡的邦娜的《诗篇与祈祷书》], [74],
  [图 5.2], [卢森堡的邦娜的《诗篇与祈祷书》], [78],
  [图 6.1], [巴黎军械库图书馆藏 MS 5204，fol. 87v], [88],
  [图 6.2], [布鲁塞尔比利时皇家图书馆藏 MS 9229-30，fol. 61v], [90],
  [图 6.3], [海牙荷兰皇家图书馆藏 MS 71A 24，fol. 61v], [91],
  [图 6.4], [慕尼黑巴伐利亚州立图书馆藏 MS Clm 10177，fol. 373v], [93],
  [图 E.1], [《基督哀悼》], [150],
)

// ---------------- 正文（阿拉伯页码） ----------------
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_ack.typ"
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
#include "chapters/12_epilogue.typ"
#include "chapters/13_appendix.typ"
#include "chapters/14_index.typ"
