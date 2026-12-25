#show "…": it => text(font: "Noto Serif SC", it)
// 私法理论的新方向 —— 中文 Typst 书稿主文件
#import "template.typ": *
#show: book

#include "frontmatter.typ"

// ===== 正文：阿拉伯数字页码从 1 开始 =====
#set page(numbering: "1")
#counter(page).update(1)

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
#include "chapters/index.typ"
