// 《电解槽、燃料电池与电池：分析建模》
// 原书：J.W. Haverkort, Electrolysers, Fuel Cells and Batteries: Analytical modelling
// TU Delft OPEN Publishing, 2025, v1.2, CC BY 4.0
// 中文翻译：坟头草
#import "template.typ": *

#set document(
  title: "电解槽、燃料电池与电池：分析建模（坟头草译）",
  author: "J.W. Haverkort 著；坟头草 译",
)
#show: book

#set page(
  paper: "a4",
  margin: (x: 2.1cm, top: 2.35cm, bottom: 2.15cm),
  numbering: "1",
  number-align: center,
  header: context {
    let p = counter(page).get().first()
    let hs = query(heading.where(level: 1))
    let cur = none
    for h in hs {
      if h.location().page() <= here().page() { cur = h }
    }
    if p > 2 and cur != none {
      set text(size: 8pt, fill: luma(130), font: ("Times New Roman", "Noto Sans SC"))
      align(center)[#cur.body #h(0.4em) · #h(0.4em) 坟头草译]
    }
  },
)

// ---------- 封面 ----------
#page(numbering: none, header: none, margin: (x: 1.8cm, top: 1.8cm, bottom: 1.6cm))[
  #block(width: 100%, height: 100%, fill: rgb("#eef4f9"), inset: 0pt, radius: 0pt)[
    #place(top + left, dx: 1cm, dy: 1cm, rect(width: 1.2cm, height: 18.5cm, fill: rgb("#1f4e79"), stroke: none))
    #place(left + horizon, dx: 3.0cm)[
      #block(width: 14.6cm)[
        #text(size: 9.5pt, fill: rgb("#1f4e79"), tracking: 0.12em, font: ("Times New Roman", "Noto Sans SC"))[TU DELFT OPEN TEXTBOOK · 电化学工程]
        #v(0.55cm)
        #text(size: 27pt, weight: "bold", fill: rgb("#16324f"), font: ("Noto Serif SC", "Times New Roman"))[电解槽、燃料电池与电池]
        #v(0.18cm)
        #text(size: 17pt, weight: "bold", fill: rgb("#1f4e79"), font: ("Noto Serif SC", "Times New Roman"))[分析建模]
        #v(0.7cm)
        #line(length: 7.5cm, stroke: 1.1pt + rgb("#1f4e79"))
        #v(0.55cm)
        #text(size: 12.5pt)[J. W. Haverkort　著]
        #v(0.22cm)
        #text(size: 11.5pt, fill: luma(70))[坟头草　译]
        #v(1.9cm)
        #block(width: 12.5cm, fill: white, inset: (x: 12pt, y: 9pt), radius: 3pt, stroke: none)[
          #set par(first-line-indent: 0em, leading: 0.72em, justify: false)
          #text(size: 8.6pt, fill: luma(90))[Electrolysers, Fuel Cells and Batteries: Analytical modelling]
          #v(0.12cm)
          #text(size: 8.6pt, fill: luma(90))[TU Delft OPEN Publishing · 2025 · v1.2 · CC BY 4.0]
        ]
      ]
    ]
    #place(bottom + left, dx: 3.0cm, dy: -1.3cm)[
      #text(size: 9pt, fill: luma(110))[中文翻译版 · 2026]
    ]
  ]
]

// ---------- 书名页 ----------
#page(numbering: none, header: none)[
  #v(1.8cm)
  #align(center)[
    #text(size: 9.5pt, fill: luma(100), tracking: 0.14em)[TU DELFT OPEN PUBLISHING]
    #v(0.4cm)
    #text(size: 11pt, fill: luma(100))[Open Textbook]
    #v(1.4cm)
    #text(size: 24pt, weight: "bold", fill: rgb("#16324f"))[电解槽、燃料电池与电池]
    #v(0.3cm)
    #text(size: 15pt, fill: rgb("#1f4e79"))[分析建模]
    #v(1.5cm)
    #text(size: 13pt)[J. W. Haverkort　著]
    #v(0.3cm)
    #text(size: 11.5pt)[坟头草　译]
    #v(2.4cm)
    #text(size: 10pt, fill: luma(80))[TU Delft OPEN Publishing]
    #v(0.2cm)
    #text(size: 9.5pt, fill: luma(100))[2025]
  ]
]

// ---------- 版权页 ----------
#page(numbering: none, header: none)[
  #v(1.2cm)
  #block(width: 92%, inset: (x: 4pt))[
    #set par(first-line-indent: 0em, justify: true, leading: 0.78em)
    #text(size: 9.2pt)[
      原书名：*Electrolysers, Fuel Cells and Batteries: Analytical modelling* \
      作者：J. W. Haverkort \
      出版：TU Delft OPEN Publishing \
      出版年：2024；本版：2025，v1.2（对初版作了少量更正） \
      ISBN（平装）：978-94-6366-853-8 \
      ISBN（电子书）：978-94-6366-855-2 \
      DOI：#link("https://doi.org/10.59490/tb.93")[https://doi.org/10.59490/tb.93] \
      封面图：由 W. L. v. d. Does 使用 COMSOL Multiphysics® 制作 \
      \
      本开放教材采用知识共享署名 4.0 国际许可协议（Creative Commons Attribution 4.0 International License，CC BY 4.0）。TU Delft OPEN 对其原创内容适用的上述版权许可，不扩展到或包含权利持有人授予我们的、使用其内容的任何特别许可。我们已尽一切努力查明图像和其他可能受版权保护材料的正确来源，并确保本书包含的所有材料均按相应许可进行了署名和使用。如果您认为部分材料侵犯了某人的版权，请通过 J.W.Haverkort\@tudelft.nl 与作者联系。 \
      \
      中文翻译版：坟头草 译，2026。译文在 CC BY 4.0 许可下提供，保留原文署名。 \
      本书为学术翻译，公式编号与图表编号均与原书一致，便于对照查阅。
    ]
  ]
]

// ---------- 前言（罗马页码） ----------
#set page(numbering: "i")
#counter(page).update(1)
#page(header: none)[
  #v(0.6cm)
  #align(center, text(size: 17pt, weight: "bold", fill: rgb("#1f4e79"), font: ("Noto Sans SC", "Times New Roman"))[前　言])
  #v(0.8cm)

  *先修要求*

  本书为代尔夫特理工大学硕士课程 ME45203“电解槽、燃料电池与电池”的配套教材。其主要目标是建立对电化学装置中电流与电压关系的数学描述的理解。假定读者具备扎实的物理输运现象基础，同时受过一些电化学、电池或燃料电池训练将大有裨益。若缺乏这些背景，建议在继续阅读其他章节之前先阅读并重温第 1 章。

  *读者指南*

  重要方程将以方框标出：
  #block(width: 100%, above: 0.9em, below: 0.9em)[
    #grid(columns: (1fr, 3.2em), align(center, rect(inset: (x: 10pt, y: 6pt), stroke: 0.6pt + luma(60))[$ j_("⊥") = j^* (e^(eta / b_("a")) - e^(- eta / b_("c"))) . $]), align(right, text(size: 9.5pt, fill: luma(60))[(1)]))
  ]
  我们将用蓝色“习题符号” #text(fill: c-accent, weight: "bold")[▷] 标出重要但可能不那么一目了然的逻辑步骤，这些步骤可能需要一两行推导。鼓励学生独立推导这些步骤。脚注、附录以及带星号的小节是可选的补充阅读材料，不属于 ME45203 课程大纲。

  *内容*

  本书前三章分别探讨电化学、输运和多孔电极相关的基本概念。后四章分别以具体应用命名：电池、燃料电池、电解槽和氧化还原液流电池。不过从分析建模的角度看，这些装置之间的相似之处多于差异，因此这些章节侧重于与各自应用密切相关的方面。第 4 章讨论的电池有一个显著特征：其多孔电极作为产物或反应物参与反应。第 5 章关于燃料电池，侧重于反应所生成水的管理，包括如何对扩散层或多孔气体扩散电极中的多相流以及淹没催化剂层内部的流动进行建模。虽然这些方面最常与燃料电池联系在一起，但它们对质子交换膜电解槽或 CO₂ 电解槽等同样重要。第 6 章关于电解槽，考察气泡的影响；与前几章不同，这里对垂直于电流的方向进行建模。最后，第 7 章关于氧化还原液流电池，在考虑反应物通过流场流动的准二维模型中，同时考察平行和垂直于电流的两个方向。

  *致谢*

  本教材总结了数十年乃至数百年发展起来的知识。由于不可能详尽致谢所有对本教材形成产生影响的作者，书中仅列入非常有限的参考文献。感谢许多人通过提供讲义、校对以及纠正许多错误和不清楚之处为本工作做出贡献。特别要提到 Hadi Rajeai、Aviral Rajora、Sohan Phadke、Joe Blake、Wouter van der Does、Nico Valle Marchante、Jelmer Postma、Nikhilesh Kodur Venkatesh、Remco Hartkamp、Emile Craye 以及 Gilles Deiters 的敏锐观察。还要感谢 Saskia Roselaar 在编辑中的专业支持、Isis Verhaag 对插图的巨大帮助，以及 Jacqueline Michielen-van de Riet 在出版过程中的协助。如果读者发现错误或有建议，欢迎通过 J.W.Haverkort\@tudelft.nl 告知作者，作者将不胜感激。

  #v(0.5cm)
  #align(right)[代尔夫特，2024 年 4 月 \ J. W.（Willem）Haverkort]
]

// ---------- 目录 ----------
#set page(numbering: "i")
#outline(title: [目　录], depth: 2, indent: auto)

// ---------- 正文从第 1 页起 ----------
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
#include "chapters/index.typ"
#include "chapters/bibliography.typ"

// ---------- 封底 ----------
#page(numbering: none, header: none, margin: (x: 2.0cm, top: 2.0cm, bottom: 1.8cm))[
  #v(0.6cm)
  #block(width: 100%, fill: rgb("#eef4f9"), inset: (x: 16pt, y: 18pt), radius: 4pt)[
    #set par(first-line-indent: 0em, justify: true, leading: 0.78em, spacing: 0.75em)
    #text(size: 9.8pt)[
      电化学工程涉及电解槽、燃料电池和电池等电化学装置。虽然这一历史悠久且仍在发展的领域中已有若干优秀著作，但它们通常侧重于化学或现象学。本教材侧重于所涉及物理现象的数学建模。本书不诉诸数值模拟，而旨在推导简化解析模型，以最大限度地增进理解。

      多孔电极、离子质量输运和多相流是本书的核心主题。示例包括：模拟燃料电池扩散层中的水饱和度、碱性水电解槽中的气体分数与电流分布、多孔电池电极内二元电解质中的电势分布，以及氧化还原液流电池流道中的浓度分布。对教师、学生和研究者而言，这都是一段多样、富有挑战且激动人心的旅程。
    ]
    #v(0.6cm)
    #align(right)[
      #set par(first-line-indent: 0em, leading: 0.72em)
      #text(size: 9.4pt)[J. W.（Willem）Haverkort \
      代尔夫特理工大学机械工程学院]
    ]
    #v(0.9cm)
    #line(length: 100%, stroke: 0.5pt + luma(170))
    #v(0.55cm)
    #text(size: 9pt)[
      在获得计算核聚变等离子体物理博士学位后，作者曾在工业界工作多年，研究各种流体流动现象。目前他是代尔夫特理工大学副教授，团队从事理论、计算和实验研究，日益围绕碱性水电解的多相流方面展开。
    ]
    #v(0.8cm)
    #text(size: 8.8pt, fill: luma(80))[
      © 2024 TU Delft Open \
      ISBN 978-94-6366-855-2 \
      DOI #link("https://doi.org/10.59490/tb.93")[https://doi.org/10.59490/tb.93] \
      textbooks.open.tudelft.nl \
      封面图：气体析出零间隙电极附近的电流与电势分布，由 W. L. v.d. Does 使用 COMSOL Multiphysics® 制作
    ]
    #v(0.8cm)
    #text(size: 10.5pt, weight: "bold", fill: rgb("#1f4e79"))[电解槽、燃料电池与电池：分析建模]
    #v(0.15cm)
    #text(size: 9pt)[J. W. Haverkort　著　　坟头草　译]
  ]
]
