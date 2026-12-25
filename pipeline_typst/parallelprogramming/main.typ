#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

#cover-page()
#title-page()
#copyright-page()
#toc-page()

// ==================== 正文 ====================
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#part-page("第一部分", "MPI", "MPI", blurb: [消息传递接口是大规模分布式内存并行的基础；本部分从入门到高级专题系统介绍 MPI。])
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
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#part-page("第二部分", "OpenMP", "OpenMP", blurb: [共享内存并行编程的开放标准；本部分涵盖并行区域、循环、数据环境、同步与任务。])
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"
#part-page("第三部分", "PETSc", "PETSc", blurb: [可移植的科学计算工具包为并行线性代数提供更高层抽象，贯穿偏微分方程建模的各类计算。])
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"
#include "chapters/ch34.typ"
#include "chapters/ch35.typ"
#include "chapters/ch36.typ"
#include "chapters/ch37.typ"
#include "chapters/ch38.typ"
#part-page("第四部分", "其他编程模型", "Other programming models", blurb: [Fortran 协数组、Kokkos、SYCL、GPU 编程与 Python 多进程等模型拓展并行编程的视野。])
#include "chapters/ch42.typ"
#include "chapters/ch40.typ"
#include "chapters/ch41.typ"
#include "chapters/ch39.typ"
#include "chapters/ch43.typ"
#part-page("第五部分", "其他内容", "The Rest", blurb: [体系结构探查、混合并行与支撑库等补充主题。])
#include "chapters/ch44.typ"
#include "chapters/ch45.typ"
#include "chapters/ch46.typ"
#part-page("第六部分", "课程项目", "Class projects", blurb: [项目写作规范与面向课程实践的 MPI/OpenMP 编程项目。])
#include "chapters/ch47.typ"
#include "chapters/ch48.typ"
#include "chapters/ch49.typ"
#include "chapters/ch50.typ"
#include "chapters/ch51.typ"
#part-page("第七部分", "教学法", "Didactics", blurb: [课程教学指南以及围绕 SPMD 心智模型的 MPI 教学方法。])
#include "chapters/ch52.typ"
#include "chapters/ch53.typ"
#part-page("第八部分", "参考文献、索引与缩写词表", "Bibliography, index, and list of acronyms")
#include "chapters/ch54.typ"
#include "chapters/ch55.typ"
#include "chapters/ch56.typ"
#include "chapters/ch57.typ"
#include "chapters/ch58.typ"
#include "chapters/ch59.typ"
#include "chapters/ch60.typ"
#include "chapters/ch61.typ"
#include "chapters/ch62.typ"
