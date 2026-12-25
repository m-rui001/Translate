#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《积极心理学、宗教与灵性手册》中文 Typst 工程
//  编译：typst compile main.typ "../../out/积极心理学、宗教与灵性手册（坟头草译）.pdf"
// ============================================================
#import "template.typ": *

#show: book

#set document(
  title: "积极心理学、宗教与灵性手册",
  author: ("Edward B. Davis", "Everett L. Worthington Jr.", "Sarah A. Schnitker", "坟头草"),
)

#cover-page()
#imprint-page()

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i", header: none)
#counter(page).update(1)

#include "chapters/00_dedication.typ"
#include "chapters/00_foreword.typ"
#include "chapters/00_ack.typ"

// ---------------- 目录与贡献者 ----------------
#pagebreak()
#toc-page()
#include "chapters/00_contributors.typ"

// ---------------- 正文（阿拉伯页码，从 1 开始） ----------------
#pagebreak()
#set page(numbering: "1", header: context {
  let p = counter(page).get().first()
  if p > 0 {
    set text(size: 7.3pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
    align(center)[积极心理学、宗教与灵性手册　·　坟头草 译]
  }
})
#counter(page).update(1)

#part-page([第一篇], [历史与理论考量], [Historical and Theoretical Considerations], (
  [第 1 章　整合积极心理学与宗教及灵性心理学：超越共存，激发共同演化],
  [第 2 章　历史视角下的积极心理学与宗教/灵性心理学],
  [第 3 章　论积极心理学与宗教/灵性心理学的整合：逻辑、规范与方法问题],
  [第 4 章　积极心理学与宗教及灵性心理学中的美德],
  [第 5 章　适用于宗教与灵性积极心理学的健康与福祉理论],
  [第 6 章　意义作为整合积极心理学与宗教性及灵性心理学的框架],
))

#pagebreak()
#include "chapters/ch01.typ"

#pagebreak()
#include "chapters/ch02.typ"

#pagebreak()
#include "chapters/ch03.typ"

#pagebreak()
#include "chapters/ch04.typ"

#pagebreak()
#include "chapters/ch05.typ"

#pagebreak()
#include "chapters/ch06.typ"

#pagebreak()
#part-page([第二篇], [方法论考量], [Methodological Considerations], (
  [第 7 章　积极心理学与宗教/灵性心理学交汇处的测量],
  [第 8 章　积极心理学与宗教及灵性心理学中的方法多样性],
))

#pagebreak()
#include "chapters/ch07.typ"

#pagebreak()
#include "chapters/ch08.typ"

#pagebreak()
#part-page([第三篇], [文化考量], [Cultural Considerations], (
  [第 9 章　积极心理学与宗教及灵性心理学中的文化考量],
  [第 10 章　积极心理学与基督教],
  [第 11 章　积极心理学与犹太教],
  [第 12 章　过好生活：积极心理学的伊斯兰视角],
  [第 13 章　积极心理学与印度教],
  [第 14 章　积极心理学与佛教],
  [第 15 章　欧洲、美国以外的北美洲与南美洲文化中的积极心理学与宗教/灵性],
  [第 16 章　非洲、亚洲与大洋洲文化中的积极心理学与宗教/灵性],
))

#pagebreak()
#include "chapters/ch09.typ"

#pagebreak()
#include "chapters/ch10.typ"

#pagebreak()
#include "chapters/ch11.typ"

#pagebreak()
#include "chapters/ch12.typ"

#pagebreak()
#include "chapters/ch13.typ"

#pagebreak()
#include "chapters/ch14.typ"

#pagebreak()
#include "chapters/ch15.typ"

#pagebreak()
#include "chapters/ch16.typ"

#pagebreak()
#part-page([第四篇], [发展考量], [Developmental Considerations], (
  [第 17 章　宗教、灵性与青少年蓬勃发展：发展中的心智与意义建构的作用],
  [第 18 章　宗教/灵性发展与积极心理学：走向一种整合理论],
))

#pagebreak()
#include "chapters/ch17.typ"

#pagebreak()
#include "chapters/ch18.typ"

#pagebreak()
#part-page([第五篇], [幸福与福祉], [Happiness and Well-Being], (
  [第 19 章　生活满意度与宗教/灵性的科学研究],
  [第 20 章　积极情绪与宗教/灵性的科学研究],
  [第 21 章　积极心理学、宗教/灵性与身体健康的科学研究],
  [第 22 章　积极心理学、宗教/灵性与心理健康的科学研究],
))

#pagebreak()
#include "chapters/ch19.typ"

#pagebreak()
#include "chapters/ch20.typ"

#pagebreak()
#include "chapters/ch21.typ"

#pagebreak()
#include "chapters/ch22.typ"

#pagebreak()
#part-page([第六篇], [性格优势与美德], [Character Strengths and Virtues], (
  [第 23 章　宗教/灵性、宽恕与希望的科学研究],
  [第 24 章　宗教/灵性与谦逊和感恩这对孪生美德],
  [第 25 章　神学德性、健康与福祉：理论、研究与公共卫生],
))

#pagebreak()
#include "chapters/ch23.typ"

#pagebreak()
#include "chapters/ch24.typ"

#pagebreak()
#include "chapters/ch25.typ"

#pagebreak()
#part-page([第七篇], [临床与应用考量], [Clinical and Applied Considerations], (
  [第 26 章　在文化回应性心理健康照护中整合积极心理学、宗教/灵性与美德取向],
  [第 27 章　工作中的意义感与宗教/灵性意义系统：多层次框架],
  [第 28 章　伴侣与家庭语境中的积极心理学与宗教性/灵性],
  [第 29 章　宗教社群语境中的积极心理学],
  [第 30 章　灾后灵性坚毅与韧性的培养：整合积极心理学与宗教/灵性的贡献],
))

#pagebreak()
#include "chapters/ch26.typ"

#pagebreak()
#include "chapters/ch27.typ"

#pagebreak()
#include "chapters/ch28.typ"

#pagebreak()
#include "chapters/ch29.typ"

#pagebreak()
#include "chapters/ch30.typ"

#pagebreak()
#part-page([第八篇], [领域整合与推进], [Field Unification and Advancement], (
  [第 31 章　宗教与灵性积极心理学的未来方向],
))

#pagebreak()
#include "chapters/ch31.typ"

