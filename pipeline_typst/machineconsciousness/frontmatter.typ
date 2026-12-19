// 前置部分：扉页、版权页、献词、题辞、致谢、目录、插图目录
#import "template.typ": *
#page(numbering: none)[
  #set par(first-line-indent: 0pt)
  #v(3.6cm)
  #align(center)[
    #text(font: ("Noto Sans SC", "Arial"), size: 30pt, weight: "bold", fill: rgb("#1a3c6e"))[人与机器意识]
    #v(0.5cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt, fill: rgb("#444444"))[Human and Machine Consciousness]
    #v(2.8cm)
    #text(size: 14.5pt)[David Gamez 著]
    #v(0.55cm)
    #text(size: 13pt)[坟头草译]
  ]
  #v(1fr)
  #align(center)[
    #text(size: 9.5pt, fill: rgb("#666666"))[据 Open Book Publishers 2018 年版译出]
  ]
]

#pagebreak()

#page(numbering: none)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #v(1fr)
  #align(center)[
    #text(size: 13pt, weight: "bold")[版权信息]
  ]
  #v(0.8em)
  #align(center)[
    #set text(size: 9pt, fill: rgb("#555555"))
    #set par(justify: false)
    原书：David Gamez, *Human and Machine Consciousness*, Cambridge, UK: Open Book Publishers, 2018.\
    https://doi.org/10.11647/OBP.0107\
    © 2018 David Gamez。原书依据知识共享署名 4.0 国际许可协议（CC BY 4.0）授权。\
    ISBN（平装）：978-1-78374-298-1；ISBN（精装）：978-1-78374-299-8；\
    ISBN（PDF 数字版）：978-1-78374-300-1\
    中文译文由坟头草翻译，仅供学习研究之用。
  ]
  #v(1fr)
  #align(center)[
    #text(size: 10pt)[谨以此书献给第一个理解它的自己的人工系统。]
  ]
  #v(1fr)
]

#pagebreak()

// 题辞（歌德《浮士德》）
#block(width: 100%, above: 2.4cm, below: 1.0cm)[
  #set par(first-line-indent: 0pt, leading: 1.05em, spacing: 0.55em)
  #align(center)[
    #text(size: 10.5pt, style: "italic")[
      一道闪光，一层浮沫，酵素升腾，\
      于是，在这一刻，希望具象成形，\
      宏大的计划起初或许显得疯狂，\
      但此刻我们欢笑，机遇之道已可预见：\
      一位思想者，身披心灵深处的惊奇，\
      终能赋予会思考的大脑以存在。\
      […] \
      此刻玻璃钟鸣，音符最甜而有力，\
      它浑浊，它澄明，我至高的希望得以证明，\
      因为我渴望的双眼终于看见\
      一个灵巧的身影，活着、呼吸、移动。\
      我的小人儿！世界还能要求什么？\
      奥秘已被带到光天化日之下。\
      如今我们等待的低语传来：\
      他组织语言，有清晰的话语要说。
    ]
    #v(0.9em)
    #text(size: 9.8pt)[——歌德《浮士德》]
  ]
]

// 致谢
#plain-h1([致谢])
我非常感谢 Barry Cooper 与约翰·坦普尔顿基金会（John Templeton Foundation）对这项工作的支持（项目编号 15619：“心灵、机制与数学：图灵百年研究项目”）。这笔资助给了我坐下来写这本书所需的时间。

我非常感谢 Anil Seth 的帮助，他支持我申请图灵研究员职位，并在我于萨塞克斯大学期间给予我热情的欢迎。我也感谢萨塞克斯大学萨克勒意识科学中心（Sackler Centre for Consciousness Science）和信息学系为我提供工作场所。与萨塞克斯的同事们关于意识的交谈令我十分愉快。

我还要感谢 Owen Holland，他的 CRONOS 项目开启了我对人与机器意识的研究；感谢本书的审稿人，他们提出了许多有益的建议。我深深感激我的父母 Alejandro 和 Penny Gamez，他们一直给予我极大的支持和鼓励。

// 目录
#outline(title: [目录], depth: 2)

// 插图目录
#plain-h1([插图目录])
#set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.5em)
#text(size: 9.5pt)[所有插图均 © David Gamez，CC BY 4.0。]
#v(0.4em)
#include "list-of-figures.typ"
