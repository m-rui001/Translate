#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《健康生成论手册（第二版）》中文译本 · main.typ
// ============================================================
#import "template.typ": *
#show: book

// ---------------- 封面 / 扉页 / 版权页 ----------------
#cover-page()
#title-page()
#copyright-page()

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i", header: none)
#counter(page).update(1)
#toc-page()
#include "chapters/f01_foreword.typ"
#include "chapters/f02_preface.typ"
#include "chapters/f03_ack.typ"
#include "chapters/f04_contributors.typ"

// ---------------- 正文（阿拉伯页码） ----------------
#set page(numbering: "1")
#counter(page).update(1)

#part-title("第一部分", "健康生成论：从起源到现在")
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

#part-title("第二部分", "健康生成模型中的核心概念")
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"

#part-title("第三部分", "生命历程中的连贯感")
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"

#part-title("第四部分", "超越健康：健康生成论的拓展")
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"
#include "chapters/ch26.typ"

#part-title("第五部分", "健康促进场所中的健康生成论：组织、社区与环境")
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"
#include "chapters/ch34.typ"
#include "chapters/ch35.typ"

#part-title("第六部分", "医疗保健场所中的健康生成论应用")
#include "chapters/ch36.typ"
#include "chapters/ch37.typ"
#include "chapters/ch38.typ"
#include "chapters/ch39.typ"
#include "chapters/ch40.typ"
#include "chapters/ch41.typ"
#include "chapters/ch42.typ"
#include "chapters/ch43.typ"
#include "chapters/ch44.typ"

#part-title("第七部分", "充满挑战的社会境遇与环境中的健康生成论")
#include "chapters/ch45.typ"
#include "chapters/ch46.typ"
#include "chapters/ch47.typ"
#include "chapters/ch48.typ"
#include "chapters/ch49.typ"
#include "chapters/ch50.typ"
#include "chapters/ch51.typ"

#part-title("第八部分", "健康生成论的理论与方法：发展、创新与下一步")
#include "chapters/ch52.typ"
#include "chapters/ch53.typ"
#include "chapters/ch54.typ"
#include "chapters/ch55.typ"
#include "chapters/ch56.typ"
#include "chapters/ch57.typ"

#include "chapters/f05_index.typ"
