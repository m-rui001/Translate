#import "template.typ": *

#set document(
  title: "互联世界的在线与远程教育",
  author: ("Linda Amrane-Cooper", "David Baume", "Stephen Brown", "Stylianos Hatzipanagos", "Philip Powell", "Sarah Sherman", "Alan Tait"),
)

#set page(
  paper: "a4",
  margin: (x: 2.15cm, top: 2.15cm, bottom: 2.0cm),
  numbering: "1",
  header: context {
    set par(first-line-indent: 0pt)
    set text(size: 8pt, fill: luma(120), font: ("Times New Roman", "Noto Sans SC"))
    align(center)[互联世界的在线与远程教育]
  },
  footer: context {
    set par(first-line-indent: 0pt)
    align(center, text(size: 8.8pt, fill: luma(90), counter(page).display("1")))
  },
)

#show: book

// 目录样式
#show outline.entry: set text(size: 9.6pt)
#show outline.entry.where(level: 1): set text(weight: "bold", size: 10pt)

// ==================== 封面 ====================
#page(header: none, footer: none, margin: (x: 2.2cm, y: 2.2cm))[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #align(center + horizon)[
    #text(size: 10.5pt, fill: luma(100), font: ("Times New Roman", "Noto Sans SC"))[ONLINE AND DISTANCE EDUCATION FOR A CONNECTED WORLD]
    #v(1.2em)
    #line(length: 30%, stroke: 0.8pt + luma(150))
    #v(1.4em)
    #text(size: 26pt, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))[互联世界的#linebreak()在线与远程教育]
    #v(1.6em)
    #text(size: 12pt, fill: luma(70))[琳达·阿姆拉内-库珀　大卫·鲍姆　斯蒂芬·布朗#linebreak()斯蒂利亚诺斯·哈齐帕纳戈斯　菲利普·鲍威尔#linebreak()莎拉·舍曼　艾伦·泰特　编]
    #v(2.2em)
    #text(size: 11pt, fill: luma(90))[坟头草　译]
    #v(3.0em)
    #text(size: 10pt, fill: luma(110), font: ("Times New Roman", "Noto Sans SC"))[UCL Press · 2023]
  ]
]

// ==================== 版权页 ====================
#page(header: none, footer: none)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.5em)
  #set text(size: 9pt)
  #align(center)[
    #text(size: 11pt, weight: "bold")[互联世界的在线与远程教育]
    #v(1.0em)
  ]
  #block(width: 88%, inset: (x: 0pt, y: 0pt))[
    *原书信息*\
    Online and Distance Education for a Connected World\
    Edited by Linda Amrane-Cooper, David Baume, Stephen Brown, Stylianos Hatzipanagos, Philip Powell, Sarah Sherman and Alan Tait\
    London: UCL Press, 2023\
    DOI: https://doi.org/10.14324/111.9781800084797\
    ISBN: 978-1-80008-481-0（精装）　978-1-80008-480-3（平装）　978-1-80008-479-7（PDF）　978-1-80008-482-7（epub）
    #v(0.7em)
    *版权与许可*\
    原书各章文本 © 各位撰稿人，2023；图片 © 各撰稿人及图注中所列版权所有者，2023；汇编 © 各位编者，2023。原书依据“知识共享 署名—非商业性使用 4.0 国际许可协议”（CC BY-NC 4.0）出版：https://creativecommons.org/licenses/by-nc/4.0/。第三方素材不在该许可范围内，详见原书图注中的出处说明。
    #v(0.7em)
    *中文译本说明*\
    本书为原书的中文全译本，依 CC BY-NC 4.0 许可翻译；书中插图经重新绘制，图题、表题、标题与行文均已译为中文，参考文献保留原文著录格式。译文中的人名、机构名与术语首次出现时附原文，以便对照。
  ]
]

// ==================== 目录 ====================
#set page(numbering: "i")
#counter(page).update(1)
#outline(title: [目录], depth: 2)

// ==================== 插图与表格目录 ====================
#pagebreak(weak: true)
#heading(level: 1, numbering: none, outlined: false, bookmarked: false)[插图目录]
#set par(first-line-indent: 0pt)
#v(0.3em)
#block(width: 100%, {
  set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.5em)
  set text(size: 9.6pt)
  grid(columns: (1fr, auto), column-gutter: 12pt,
    [图 5.1　英国高等教育学会（Advance HE）将就业能力融入高等教育的框架], context counter(page).at(<fig-5-1>).first(),
    [图 6.1　利益相关者显著性模型], context counter(page).at(<fig-6-1>).first(),
    [图 12.1　项目评估的重点], context counter(page).at(<fig-12-1>).first(),
    [图 15.1　贯穿 MOOC 制作周期的质量评估], context counter(page).at(<fig-15-1>).first(),
  )
})

#v(1.8em)
#heading(level: 1, numbering: none, outlined: false, bookmarked: false)[表格目录]
#block(width: 100%, {
  set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.42em)
  set text(size: 9.6pt)
  grid(columns: (1fr, auto), column-gutter: 12pt,
    [表 5.1　远程学生预期的职业转换与就业能力需求], context counter(page).at(<tab-5-1>).first(),
    [表 6.1　在线学习是否具有战略性？], context counter(page).at(<tab-6-1>).first(),
    [表 8.1　布鲁姆分类学], context counter(page).at(<tab-8-1>).first(),
    [表 9.1　最大化学习者在异步在线讨论论坛中参与的关键特征], context counter(page).at(<tab-9-1>).first(),
    [表 10.1　目的性抽样调查中的问题/重点领域及回应], context counter(page).at(<tab-10-1>).first(),
    [表 12.1　发现与启示：学生行为], context counter(page).at(<tab-12-1>).first(),
    [表 12.2　发现与启示：来自问卷调查与访谈的学生情绪], context counter(page).at(<tab-12-2>).first(),
    [表 12.3　发现与启示：学术诚信], context counter(page).at(<tab-12-3>).first(),
    [表 12.4　发现与启示：学术人员情绪（来自项目主任访谈）], context counter(page).at(<tab-12-4>).first(),
    [表 12.5　发现与启示：学术人员情绪（来自考官问卷调查）], context counter(page).at(<tab-12-5>).first(),
    [表 14.1　高成就者参与讨论论坛和同伴评审情况细分（n=15）], context counter(page).at(<tab-14-1>).first(),
    [表 14.2　中等成就者参与讨论论坛和同伴评审情况细分（n=18）], context counter(page).at(<tab-14-2>).first(),
    [表 14.3　低成就者参与讨论论坛和同伴评审情况细分（n=19）], context counter(page).at(<tab-14-3>).first(),
    [表 15.1　“全球失明”用户类型：目标学习者与关键利益相关者], context counter(page).at(<tab-15-1>).first(),
    [表 15.2　“全球失明”用户目标与需求的三个示例], context counter(page).at(<tab-15-2>).first(),
    [表 19.1　11 个参与阶段的目标], context counter(page).at(<tab-19-1>).first(),
  )
})

// ==================== 前置内容 ====================
#pagebreak(weak: true)
#include "chapters/contrib.typ"

#pagebreak(weak: true)
#include "chapters/preface.typ"

#pagebreak(weak: true)
#include "chapters/centre.typ"

// ==================== 正文 ====================
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/sec1.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/sec2.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/sec3.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
