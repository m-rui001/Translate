// 封面、扉页、版权页、前言
#import "template.typ": *

// ---------- 封面 ----------
#page(header: none, numbering: none, margin: 0pt)[
  #block(width: 100%, height: 297mm, fill: rgb("#f3f6fa"), {
    place(top + left, dx: 18mm, dy: 20mm, box(width: 174mm)[
      #set par(first-line-indent: 0em)
      #text(font: ("Noto Sans SC", "Arial"), size: 10pt, tracking: 0.22em, fill: rgb("#1f4e79"))[材料科学 · 金属物理 · 译本]
    ])
    place(top + left, dx: 20mm, dy: 58mm, box(width: 170mm)[
      #set par(first-line-indent: 0em, leading: 1.1em)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 34pt, weight: "bold", fill: rgb("#16324f"))[塑变子概念]
      #v(4mm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 22pt, weight: "bold", fill: rgb("#16324f"))[结构材料的塑性变形]
      #v(8mm)
      #box(width: 40mm, height: 1.6pt, fill: rgb("#b07a2a"))
      #v(8mm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, fill: luma(45))[The Plaston Concept]
      #linebreak()
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, fill: luma(75))[Plastic Deformation in Structural Materials]
    ])
    place(top + left, dx: 20mm, dy: 190mm, box(width: 170mm)[
      #set par(first-line-indent: 0em, leading: 1.45em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 12.5pt, fill: luma(35))[Isao Tanaka　Nobuhiro Tsuji　Haruyuki Inui　编]
      #v(3mm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, fill: luma(65))[京都大学 ESISM]
      #v(18mm)
      #text(font: ("Noto Serif SC", "SimSun"), size: 14pt, fill: luma(30))[坟头草　译]
    ])
    place(bottom + left, dx: 20mm, dy: -18mm, box(width: 170mm)[
      #set par(first-line-indent: 0em)
      #text(size: 9.5pt, fill: luma(95))[Springer 2022 · 开放获取（CC BY 4.0）]
    ])
  })
]

// ---------- 扉页 ----------
#page(header: none, numbering: none, margin: (x: 22mm, y: 25mm))[
  #set par(first-line-indent: 0em)
  #v(22mm)
  #align(center)[
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, fill: luma(80))[The Plaston Concept]
    #linebreak()
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: luma(100))[Plastic Deformation in Structural Materials]
    #v(12mm)
    #text(font: ("Noto Serif SC", "Times New Roman"), size: 25pt, weight: "bold", fill: rgb("#16324f"))[塑变子概念：结构材料的塑性变形]
    #v(22mm)
    #text(size: 13pt)[Isao Tanaka、Nobuhiro Tsuji、Haruyuki Inui　编]
    #v(5mm)
    #text(size: 11pt, fill: luma(70))[京都大学元素战略倡议：结构材料（ESISM）]
    #v(34mm)
    #text(size: 12pt)[坟头草　译]
    #v(8mm)
    #line(length: 35%, stroke: 0.6pt + luma(150))
    #v(8mm)
    #text(size: 10pt, fill: luma(90))[Springer Nature Singapore　2022]
  ]
]

// ---------- 版权页 ----------
#page(header: none, numbering: none)[
  #set par(first-line-indent: 0em, leading: 0.95em)
  #v(1cm)
  #text(size: 9.5pt, fill: luma(60))[
    *The Plaston Concept: Plastic Deformation in Structural Materials*
    #linebreak()
    Editors: Isao Tanaka, Nobuhiro Tsuji, Haruyuki Inui
    #linebreak()
    Springer Nature Singapore Pte Ltd., 2022
    #linebreak()
    ISBN 978-981-16-7714-4（印刷版）　ISBN 978-981-16-7715-1（电子版）
    #linebreak()
    https://doi.org/10.1007/978-981-16-7715-1
  ]
  #v(0.8cm)
  #text(size: 9.5pt)[
    原书版权 © The Editor(s) (if applicable) and The Author(s) 2022。本作品以开放获取方式出版。原书依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名作者与来源、提供该许可的链接，并说明是否作出修改。原书中的图片及其他第三方材料亦纳入本书的知识共享许可，除非在材料的许可说明中另有注明。如材料的许可说明中未包含在本书的知识共享许可之内，且预期用途不受法定法规允许或超出许可范围，则需向版权持有人另行取得许可。原书使用通用描述性名称、注册名称、商标、服务标记等，即使没有特定声明，也不意味着这些名称不受相关法律和法规保护而可自由使用。出版商、作者和编辑认为本书中的建议和信息在出版之日真实准确。出版商、作者和编辑均不对本书所含材料或其中的任何错误或遗漏承担明示或默示的法律责任。
  ]
  #v(0.7cm)
  #text(size: 9.5pt)[
    *中文译本说明* 本书由坟头草依据原书 CC BY 4.0 许可翻译为简体中文，供学习与研究之用。译文力求忠实原文，术语统一；图、表、公式编号均沿用原书。原书中作者—年份引文格式予以保留，章末参考文献按原顺序编号。译本中的图表由原书页面裁剪或由 CeTZ 重绘，并在图注中说明来源。
  ]
]

// ---------- 前言 ----------
#page(header: none, numbering: none)[
  #v(0.3cm)
  #heading(level: 1, numbering: none)[前言]
  #v(0.2cm)
  #set par(leading: 0.86em, spacing: 0.78em)
  本书介绍了一个新概念——*塑变子*（plaston），用以解释新兴高性能结构材料（包括块体纳米结构金属、异质纳米结构材料、金属玻璃、金属间化合物和陶瓷）所具有的高延性或大塑性变形。塑变子概念最初是在日本文部科学省（MEXT）资助的国家项目“元素战略倡议：结构材料”（ESISM，2012—2021年）成员之间深入讨论与合作中提出的。此后，这一概念在 ESISM 组织的年度“结构材料基础问题”国际研讨会以及日本金属学会年会的研讨会上持续得到讨论。本书各章的作者在这些讨论中发挥了积极作用。

  本书由四个部分组成。第一部分仅含一章，基于块体纳米结构金属独特的力学性能，介绍塑变子概念以及兼顾先进结构材料高强度与大延展性的策略。

  第二部分综述塑变子及其诱导现象的模拟。第2章从塑性应变载体的角度，介绍基于自由能的金属缺陷形核动力学与热力学原子尺度研究。第3章介绍纳米结构金属中向错的原子尺度研究。第4、5章分别通过声子计算和大型计算，介绍原子集体运动与位错的第一性原理计算。

  第三部分由五章组成，介绍基于各种实验对塑变子的分析。第6章将塑变子解释为涉及原子协同运动的基本变形过程。第7章介绍利用透射电子显微镜（TEM）对氧化铝中与变形和断裂相关晶格缺陷的表征。第8章介绍利用纳米压痕技术和 TEM 开展的纳米力学表征。第9章介绍金属中塑变子的同步辐射 X 射线研究。第10章聚焦控制小疲劳裂纹扩展的微观结构裂纹尖端塑性。

  第四部分致力于基于塑变子概念设计和开发高性能结构材料。第11、12章分别介绍高锰钢和镁合金。

  这是第一本从理论和实验两方面全面阐述塑变子这一结构材料研究重要新概念的著作。尽管结构材料的研究已开展多年，但仍有新的重要问题有待解决。我们相信，本书将为学术界和产业界致力于应对这些问题的研究人员提供有益信息。

  感谢 ESISM 全体成员和指导委员会的热烈讨论以及对本书出版的鼓励。感谢京都大学 ESISM 管理办公室，特别是 Shojiro Ochiai 教授、Lina Kawaguchi 教授和 Kiichiro Oishi 教授的奉献。没有他们的辛勤努力，本书不可能问世。感谢日本文部科学省通过京都大学 ESISM 对本书开放获取出版的资助。

  #v(0.8em)
  #align(right)[
    京都，日本
    #linebreak()
    Isao Tanaka　　Nobuhiro Tsuji　　Haruyuki Inui
  ]
]

// ---------- 目录 ----------
#page(header: none, numbering: "i")[
  #outline(title: [目　录], depth: 2, indent: 1.2em)
]
