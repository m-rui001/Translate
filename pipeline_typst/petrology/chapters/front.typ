// 卷首说明
#set par(first-line-indent: 0pt)
#align(center)[
  #v(0.4cm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 22pt, weight: "bold", fill: rgb("#1d3f63"))[开放岩石学]
  #v(0.35cm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 13pt)[火成岩与变质岩及其过程导论]
  #v(0.6cm)
  #text(size: 10.8pt)[Dexter Perkins（德克斯特·珀金斯）　著]
  #v(0.25cm)
  #text(size: 10pt)[北达科他大学（University of North Dakota）]
  #v(0.25cm)
  #text(size: 10pt)[2022 年 4 月版（开放获取教材）]
]
#v(0.8cm)
#align(center)[
  #image("../figures/p003_0.jpg", width: 76%)
  #v(0.25cm)
  #text(size: 9.2pt, fill: rgb("#444444"))[褶皱的太古代片麻岩，怀俄明州提顿山脉；照片视场约 60 cm]
]
#v(1.0cm)
#align(center)[
  #text(size: 9.2pt)[原书名：*Petrology: An Introduction to Igneous and Metamorphic Rocks and Processes*]
  #linebreak()
  #text(size: 9.2pt)[DOI：10.31356/oers030　·　许可：CC BY-NC-SA 4.0]
]
#pagebreak()

#let frontsec(t) = heading(level: 2, outlined: false, t)

#frontsec[撰稿人]
本书是团队合作的成果。除主要作者外，Elizabeth Perkins、Rebecca May、Sarah Brandt、Morgan Rach、Paige Tibke、Douglas Perkins 和 Kevin Henke 也作出了重要贡献。

#frontsec[本书范围]
如今市面上有许多优秀而全面的岩石学教材，内容大多相近。本书则有所不同。例如，我们纳入了更多的火山学内容。总体而言，本书聚焦于岩石——它们如何形成、在哪里形成以及长什么样。与某些同类书相比，本书包含的热力学、地球化学和岩石物理学内容较少。

#frontsec[配套教材]
如果你觉得本书有价值，不妨参阅配套的《开放矿物学》（Open Mineralogy）教材。

#frontsec[知识共享许可]
#align(left)[#image("../figures/p004_0.jpg", width: 24%)]

本作品采用知识共享署名—非商业性使用—相同方式共享 4.0 国际许可协议（Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License）授权。本书仅用于教育目的。课堂与教学使用无需署名。你可随意复印用于讲义，也可将书中的图片和绘图加入实验或讲座——尽可放心使用。关于使用限制的更多说明，请点击上方蓝色的知识共享链接查看。

#frontsec[图片与图形致谢]
视觉材料，尤其是照片，是成就本书的重要因素之一。截至 2022 年 3 月，本书包含约 1000 幅图，其中大多数为全彩照片。半数照片来自维基共享资源（Wikimedia Commons）或其他网站，许多无私的个人以知识共享许可将其素材用于教育。尽管我们在每章末尾都列出了图片来源，但仍有一些个人因提供了大量精彩照片而值得特别致谢。大量岩石照片来自 James St. John 和 Siim Sepp；许多薄片照片来自 Alessandro Da Mommio 和 Frank Mazdab。提供两幅或更多各类图像的有：Woudloper、Chmee2、Kurt Hollocher、Arlette、Brocken Inaglory、Kurt Hollacher、Marli Miller、Mx Granger、Robert M. Lavinsky、alavignenet、Amcyrus、B. Domangue、C.E. Jones、Daniel Mayer、Didier Descouens、Ethan Baxter、Graeme Churchard、Kent G. Budge、Lysippos、Madereugeneandrew、Michael C. Rygel、Quentin Scouflaire 和 Ra’ike。感谢所有这些乐于分享的个人。

#frontsec[资料来源]
本书的大部分内容都可在其他许多教材中找到。写作时，我特别参考了以下著作（由新到旧）：*Principles of Igneous and Metamorphic Petrology*（Philpotts and Ague, 2022）、*An Introduction to Metamorphic Petrology*（Yardley, 2021）、*Earth Materials*（Perkins et al., 2019）、*Essentials of Igneous and Metamorphic Petrology*（Frost and Frost, 2019）、*Mind over Magma: The Story of Igneous Petrology*（Young, 2019）、*Principles of Igneous and Metamorphic Petrology*（Winter, 2015）、*Volcanoes: Global Perspectives*（Lockwood and Hazlett, 2010）、*Petrology: The Study of Igneous, Sedimentary, and Metamorphic Rocks*（Raymond, 2007）、*Mineralogy*（Perkins, 2011）、*Mineralogy and Optical Mineralogy*（Dyar et al., 2008）、*Petrology*（Blatt et al., 2005）、*Metamorphic Phase Equilibria and Pressure-Temperature-Time Paths*（Spear, 1993）、*Using Geochemical Data-Evaluation, Presentation, Interpretations*（Rollinson, 1993）。

#frontsec[导航与网页浏览器]
为便于导航，本书附有内容详尽的目录，始终显示在屏幕右侧。页面中还包含许多内部链接。除最后一章的部分链接外，书中所有页面都在同一窗口中打开。这意味着你可以使用浏览器的后退按钮或箭头返回原处。不过，不同浏览器各有各的怪癖，许多人的浏览器默认设置也各不相同。因此，关键在于多试几个浏览器，选用最适合你的那个。它们的效果绝不会完全相同，图形分辨率和版式都会随浏览器而变化。此外需要提醒的是，许多表格在小屏幕上显示效果不佳，在手机上甚至完全无法正常显示。

#frontsec[印刷与 PDF 版本]
许多人希望我们提供可打印的文件或 PDF 版本。这并不容易，因为每一章都是一个单独的网页，没有分页。我们在每章末尾添加了按钮（类似于本页底部的按钮），用于打印或生成 PDF 文件，但效果并不理想。如果有人有更好的插件或建议，请告诉我们。

#frontsec[持续更新的项目]
这类书的性质决定了它始终是一个进行中的项目。欢迎将任何意见或建议发送至 dexter[dot]perkins\@und[dot]edu。

#pagebreak()
#set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))
