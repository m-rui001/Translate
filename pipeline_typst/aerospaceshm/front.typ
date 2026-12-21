#import "@preview/cetz:0.5.3": canvas
#import "template.typ": *
// ============================================================
//  前置部分：封面、扉页、版权页、前言、致谢、贡献者
// ============================================================

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: rgb("#eef3f8"), {
  // 顶部装饰带
  place(top + left, dx: 0mm, dy: 0mm, block(width: 210mm, height: 7mm, fill: accent))
  // 右侧抽象无损检测波形
  place(top + right, dx: -18mm, dy: 30mm, canvas({
    import "@preview/cetz:0.5.3": canvas, draw
    import "@preview/cetz:0.5.3": draw
    import draw: *
    set-style(stroke: (paint: rgb("#2f6497").lighten(25%), thickness: 1.1pt))
    let pts = range(0, 26).map(i => (i * 0.28, if i > 6 and i < 20 { calc.sin(i * 1.3) * calc.exp(-((i - 12.5)/3.5) * ((i - 12.5)/3.5)) * 0.85 } else { 0 }))
    line(..pts)
    set-style(stroke: (paint: rgb("#16324f").lighten(55%), thickness: 0.6pt))
    line((0, -0.15), (7.1, -0.15))
    for i in range(0, 4) {
      line((i * 2.2 + 0.2, -1.05), (i * 2.2 + 1.9, -1.05))
      rect((i * 2.2 + 0.1, -1.0), (i * 2.2 + 2.1, -0.8), fill: rgb("#2f6497").lighten(55%), stroke: none)
    }
  }))
  pad(left: 24mm, right: 22mm, top: 86mm, bottom: 16mm)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 10.5pt, tracking: 0.22em, fill: accent2)[Springer 航空航天技术丛书]
    #v(8mm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 35pt, weight: "bold", fill: accent)[航空航天结构健康监测]
    #v(2mm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 35pt, weight: "bold", fill: accent)[损伤检测系统]
    #v(8mm)
    #block(width: 42mm, height: 1pt, fill: rgb("#b07a2a"))
    #v(7mm)
    #block(width: 140mm)[
      #set par(leading: 0.9em, first-line-indent: 0pt)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, fill: luma(55))[Structural Health Monitoring Damage Detection Systems for Aerospace]
      #v(2mm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: luma(65))[Markus G. R. Sause　Elena Jasiūnienė　编]
    ]
    #v(30mm)
    #text(size: 13pt, fill: luma(35))[Markus G. R. Sause　Elena Jasiūnienė　编]
    #v(2mm)
    #text(size: 9.5pt, fill: luma(60))[奥格斯堡大学　考纳斯理工大学]
    #v(12mm)
    #text(size: 12pt, fill: luma(40))[坟头草　译]
    #v(8mm)
    #text(size: 9pt, fill: luma(60))[Springer　Open Access　2021（2022 年更正版）]
  ]
})

// ---------- 扉页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(20mm)
  #text(size: 9pt, fill: luma(60), tracking: 0.2em)[SPRINGER AEROSPACE TECHNOLOGY]
  #v(14mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 29pt, weight: "bold", fill: accent)[航空航天结构健康监测]
  #v(2mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 29pt, weight: "bold", fill: accent)[损伤检测系统]
  #v(5mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt, fill: luma(50))[Structural Health Monitoring Damage Detection Systems for Aerospace]
  #v(28mm)
  #text(size: 14pt)[Markus G. R. Sause　Elena Jasiūnienė　编]
  #v(3mm)
  #text(size: 10.5pt, fill: luma(55))[奥格斯堡大学 · 考纳斯理工大学]
  #v(30mm)
  #text(size: 12pt)[坟头草　译]
  #v(16mm)
  #text(size: 10pt, fill: luma(55))[依据 Springer 2021 年开放获取版（2022 年更正重印）译出]
]

// ---------- 版权与出版信息 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 20mm, y: 24mm))
#v(20mm)
#block(inset: (left: 6mm, right: 6mm))[
  #set par(first-line-indent: 0pt, leading: 0.95em, spacing: 0.8em)
  #set text(size: 9.2pt, fill: luma(50))
  *航空航天结构健康监测损伤检测系统*\
  Markus G. R. Sause、Elena Jasiūnienė 编；坟头草 译。
  #v(4mm)
  原书：*Structural Health Monitoring Damage Detection Systems for Aerospace*，\
  Springer Aerospace Technology，ISBN 978-3-030-72191-6（印刷版），ISBN 978-3-030-72192-3（电子版）。\
  https://doi.org/10.1007/978-3-030-72192-3
  #v(4mm)
  © 编者（如适用）及作者 2021，更正出版 2022。本书为开放获取出版物，依据知识共享署名 4.0 国际许可协议（CC BY 4.0，http://creativecommons.org/licenses/by/4.0/）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，前提是适当署名原作者和来源、提供知识共享许可协议链接，并说明是否作了修改。
  #v(4mm)
  原书获得 COST Action 18203（Optimized Design for Inspection，ODIN）支持，由 COST（欧洲科学与技术合作组织）资助。
  #v(4mm)
  本书中文译本为学习与研究用途的译文；公式采用 Typst 数学排版，插图保留原书图序并配中文图题；关键传感器与损伤示意图以中文重绘（CeTZ），其余位图数据与照片按原图紧边界裁剪。参考文献保留原文著录格式。
]

// ---------- 前言 ----------
#pagebreak()
#set page(
  paper: "a4",
  margin: (inside: 2.1cm, outside: 1.8cm, top: 2.1cm, bottom: 1.9cm),
  header: none,
  numbering: "i",
  number-align: center,
)
#heading(level: 1, outlined: true, bookmarked: true)[前言]

我们为什么需要结构健康监测？结构健康监测（structural health monitoring，SHM）是一项重要的技术，有助于避免失效与事故并提高各类结构的安全性，因为它能够连续监测结构的健康状况，并能够立即识别出临界损伤。SHM 还有助于降低维护成本：它连续监测结构健康状况并识别维护需求，从而能够以基于状态的维护取代按计划执行的维护。因此，近年来 SHM 领域的研究持续增长。

然而，尽管 SHM 看起来是一项很有前景的技术，但由于并非所有的问题、缺点和局限都得到了解决，它在实际应用中仍未得到广泛使用，目前仅限于实验室应用。

本出版物的范围是界定 SHM 在航空航天应用中当前的技术水平。在 COST ACTION 18203——面向检测的优化设计（Optimized Design for Inspection，ODIN）框架内，我们邀请结构健康监测领域的专家梳理当前的技术水平，并整理成一份完整的文献。本文件力求成为未来 SHM 研究的出发点，并作为 2020 年当前技术水平的参考。本出版物侧重于 SHM 在航空领域的应用、相关挑战以及随之而来的技术法规和限制。

本出版物旨在为初入该领域者和有经验的用户提供各类状态监测系统的概览。其重点在于清晰地呈现基础与基本概念，并阐述当前的挑战。只要可能，文中都会引述该领域的标准文献以及该领域已有的应用实例。

全书共分 10 章。开篇是对主题的简要介绍、航空航天应用背景下结构健康监测的定义以及典型缺陷的阐述，随后讨论航空业的具体要求。主要内容聚焦于各种结构健康监测方法以及信号精简与处理方法。最后，对当前技术水平进行评估和总结。

#align(right)[
  德国奥格斯堡\
  Markus G. R. Sause
]
#v(-0.4em)
#align(right)[
  立陶宛考纳斯\
  Elena Jasiūnienė
]
#v(1em)
#block(width: 88%)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #text(size: 8.6pt, fill: luma(60))[更新后的在线版本已作修订。本章的更正信息见 https://doi.org/10.1007/978-3-030-72192-3_11 。]
]

// ---------- 致谢 ----------
#pagebreak()
#heading(level: 1, outlined: true, bookmarked: true)[致谢]

本文/本出版物基于 COST Action 18203——面向检测的优化设计（ODIN）的工作，并得到 COST（欧洲科学与技术合作组织）的支持。

COST（European Cooperation in Science and Technology）是一个资助研究与创新网络的机构。我们的行动帮助连接全欧洲的研究倡议，并使科学家能够通过彼此分享来发展他们的想法。这促进了他们的研究、事业与创新。

#align(center)[www.cost.eu]

// ---------- 贡献者 ----------
#pagebreak()
#heading(level: 1, outlined: true, bookmarked: true)[贡献者]

#let contrib(name, aff) = block(
  width: 100%,
  above: 0.32em,
  below: 0.32em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #set text(size: 9.5pt)
  #grid(
    columns: (10.2em, 1fr),
    column-gutter: 0.5em,
    align: (left + top, left + top),
    text(weight: "bold")[#name],
    aff,
  )
]

#contrib("Dimitrios G. Aggelis", [布鲁塞尔自由大学，比利时布鲁塞尔])
#contrib("Muhammed Latif Bekci", [卡拉代尼兹技术大学，土耳其特拉布宗])
#contrib("Basuraj Bhowmik", [都柏林大学学院，爱尔兰都柏林])
#contrib("Alfredo Cigada", [米兰理工大学，意大利米兰])
#contrib("Ömer Necati Cora", [卡拉代尼兹技术大学，土耳其特拉布宗])
#contrib("Richard Degenhardt", [德国航空航天中心（DLR），德国不伦瑞克])
#contrib("Mohamad Ghazi Droubi", [罗伯特戈登大学，英国阿伯丁])
#contrib("Nadimul Faisal", [罗伯特戈登大学，英国阿伯丁])
#contrib("Pier Francesco Giordano", [米兰理工大学，意大利米兰])
#contrib("Stephen Grigg", [卡迪夫大学，英国卡迪夫])
#contrib("Alfredo Güemes", [马德里理工大学，西班牙马德里])
#contrib("Elena Jasiūnienė", [考纳斯理工大学 K. Baršauskas 超声研究所，立陶宛考纳斯])
#contrib("Tomaž Kek", [卢布尔雅那大学，斯洛文尼亚卢布尔雅那])
#contrib("Yu-Kun Lai", [卡迪夫大学，英国卡迪夫])
#contrib("Maria Pina Limongelli", [米兰理工大学，意大利米兰])
#contrib("Emil Manoach", [保加利亚科学院力学研究所，保加利亚索非亚])
#contrib("Pawel Packo", [AGH 科技大学，波兰克拉科夫])
#contrib("Vikram Pakrashi", [都柏林大学学院，爱尔兰都柏林])
#contrib("Shashank Pant", [加拿大国家研究委员会，加拿大渥太华])
#contrib("Anil Prathuru", [罗伯特戈登大学，英国阿伯丁])
#contrib("Rhys Pullin", [卡迪夫大学，英国卡迪夫])
#contrib("Said Quqa", [博洛尼亚大学，意大利博洛尼亚])
#contrib("Vykintas Samaitis", [考纳斯理工大学，立陶宛考纳斯])
#contrib("Markus G. R. Sause", [奥格斯堡大学材料资源管理研究所，德国奥格斯堡])
#contrib("Zahra Sharif Khodaei", [帝国理工学院，英国伦敦])
#contrib("Romana Ewa Śliwa", [热舒夫理工大学，波兰热舒夫])
#contrib("Damira Smagulova", [考纳斯理工大学，立陶宛考纳斯])
#contrib("Mario Sorgente", [Optics 11，荷兰阿姆斯特丹])
#contrib("Yehuda Sternberg", [以色列航空航天工业公司，以色列本古里安])
#contrib("Steve Vanlanduit", [安特卫普大学，比利时安特卫普])
#contrib("Aydin R. Zadeh", [Optics 11，荷兰阿姆斯特丹])
