#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《面向长期价值的企业金融》中文译本
//  Corporate Finance for Long-Term Value
//  Dirk Schoenmaker & Willem Schramade · Springer 2023
//  编译：typst compile main.typ
// ============================================================
#import "template.typ": *

#set document(
  title: "面向长期价值的企业金融",
  author: ("Dirk Schoenmaker", "Willem Schramade", "坟头草"),
)

#show: book

// ---------------- 封面与扉页 ----------------
#cover-page()
#imprint-page()

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i", header: none)
#counter(page).update(1)

#include "frontmatter.typ"

// ---------------- 正文（阿拉伯页码） ----------------
#set page(numbering: "1", header: context {
  let p = counter(page).get().first()
  if p > 0 {
    set text(size: 7.4pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
    align(center)[面向长期价值的企业金融　·　坟头草 译]
  }
})
#counter(page).update(1)

#part-page([第一部分], [为什么需要面向长期价值的企业金融？])
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"

#part-page([第二部分], [贴现率与估值方法])
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

#part-page([第三部分], [公司估值])
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"

#part-page([第四部分], [风险、收益与影响])
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"

#part-page([第五部分], [公司财务政策])
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"

#include "chapters/index.typ"
