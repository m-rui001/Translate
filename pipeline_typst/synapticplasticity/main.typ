// ============================================================
//  《突触可塑性：神经生物学、神经解剖学与临床神经科学》
//  中文 Typst 源工程 · 编译：typst compile main.typ
// ============================================================
#import "template.typ": *

#set document(
  title: "突触可塑性：神经生物学、神经解剖学与临床神经科学",
  author: ("Ioannis Mavroudis", "坟头草"),
  keywords: ("突触可塑性", "神经生物学", "神经解剖学", "临床神经科学", "神经退行性疾病"),
)

// 统一版式
#show: book

// ---------------- 封面与扉页 ----------------
#cover-page()
#imprint-page()

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i", header: none)
#counter(page).update(1)
#pagebreak()
#toc-page()

// ---------------- 正文（阿拉伯页码，从 1 开始） ----------------
#pagebreak()
#set page(numbering: "1", header: context {
  let p = counter(page).get().first()
  if p > 0 {
    set text(size: 7.4pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
    align(center)[突触可塑性　·　神经生物学、神经解剖学与临床神经科学　·　坟头草 译]
  }
})
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
