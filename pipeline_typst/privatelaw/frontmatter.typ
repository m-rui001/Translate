#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#cover-page-kit((
  layout: "split", motif: "rings", seed: 2,
  bg: rgb("#f3f0e8"), deep: rgb("#1b222a"), ink: rgb("#f7f3e9"), subink: rgb("#6d6b63"), accent: rgb("#d9a85e"), accent2: rgb("#ecd2a0"), accent_ink: rgb("#996724"), bodyink: rgb("#1d262d"), m1: rgb("#2a3742"), m2: rgb("#b07a30"), m3: rgb("#f3f0e8"),
  serif: true,
  size: 42pt,
  series: "UCL PRESS · LAW",
  title: ("私法理论的新方向",),
  orig: "New Directions in Private Law Theory",
  tags: "私法 · 法理学 · 侵权法 · 比较法",
  authors: "Fabiana Bettini 等　编",
  authors_orig: "Bettini · Fischer · Mitchell · Saprai (Eds.)",
  pub: "UCL Press　·　2023",
  foot: "开放获取 · CC BY 4.0",
))

// 书名页
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #v(5cm)
    #text(size: 26pt, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))[私法理论的新方向]
    #v(0.8cm)
    #text(size: 13pt, font: ("Times New Roman", "Noto Serif SC"))[New Directions in Private Law Theory]
    #v(1.4cm)
    #text(size: 11.5pt)[#book-editors #h(0.2em)编]
    #v(0.4cm)
    #text(size: 11pt)[坟头草译]
    #v(3cm)
    #text(size: 10.5pt, fill: rgb("#444444"))[UCL Press]
  ]
]

// 版权页
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, leading: 0.75em, spacing: 0.5em)
  #v(0.5em)
  #text(size: 10pt)[
    原书由 UCL Press 于 2023 年出版，并依据知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（CC BY-NC-ND 4.0）开放获取。
    
    原书信息：Bettini, F. el al. (eds.) 2023. _New Directions in Private Law Theory_. London: UCL Press. https://doi.org/10.14324/111.9781800085626
    
    ISBN（精装）：978-1-80008-564-0\
    ISBN（平装）：978-1-80008-563-3\
    ISBN（PDF）：978-1-80008-562-6\
    ISBN（epub）：978-1-80008-565-7\
    DOI：https://doi.org/10.14324/111.9781800085626
    
    中译本：坟头草译，2026 年。仅供学习交流。
  ]
]

// 献词
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #v(7cm)
  #block(width: 82%, inset: (left: 8%))[
    #set text(size: 9.8pt, style: "italic")
    #text(size: 10.4pt, style: "normal")[谨以此书纪念已故的约翰·加德纳（John Gardner）教授（英国国家学术院院士），他于 2019 年逝世。]
    #v(0.5em)
    我们感谢桑迪·斯蒂尔（Sandy Steel）与尼克·麦克布赖德（Nick McBride），他们在本书会议的一次专场会议上就约翰在私法理论中的学术遗产作了报告。约翰对这一领域的贡献巨大。此外，他还指导并激励了一代年轻学者投身私法理论研究，并坚定致力于促进学术生活中的多元声音与包容。基于这些原因，将本卷献给他恰如其分；我们也非常感谢他的妻子珍妮（Jenny）允许我们以这种方式缅怀他。
  ]
]

// 目录
#page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt)
  #set heading(numbering: none)
  #show heading.where(level: 1): it => {
    block(above: 0.2em, below: 0.9em, width: 100%)[
      #set align(center)
      #set text(size: 16pt, weight: "bold")
      #it
    ]
  }
  #heading(level: 1, outlined: false, bookmarked: false)[目录]
  #outline(title: none, depth: 2, indent: 1.2em)
]

// 插图目录
#page(numbering: "i")[
  #set par(first-line-indent: 0pt)
  #heading(level: 1, outlined: true, bookmarked: true)[插图目录]
  #text(size: 10pt)[
    #grid(columns: (3em, 1fr), row-gutter: 0.55em,
      [图 2.1], [两权模型],
      [图 5.1], [《第二次重述》、_Auckenthaler v Grundmeyer_ 与 _Knight v Jewett_ 中风险承担类型的三个层级列表],
    )
  ]
]

// 表格目录
#page(numbering: "i")[
  #set par(first-line-indent: 0pt)
  #heading(level: 1, outlined: true, bookmarked: true)[表格目录]
  #text(size: 10pt)[
    #grid(columns: (3em, 1fr), row-gutter: 0.55em,
      [表 2.1], [霍菲尔德分析框架],
      [表 7.1], [侵权责任与保险责任之比较],
    )
  ]
]

// 作者简介
#page(numbering: "i")[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.65em)
  #heading(level: 1, outlined: true, bookmarked: true)[作者简介]
  #text(size: 10pt)[
    利奥·布恩扎伊尔（Leo Boonzaier），开普敦大学私法系讲师。

    埃迪特·多伊奇（Edit Deutch），Meitar 律师事务所律师。

    马丁·菲舍尔（Martin Fischer），伦敦大学学院商法讲师。

    吉万·哈里哈兰（Jeevan Hariharan），伦敦玛丽女王大学私法讲师。

    蒂莫西·廖（Timothy Liau），伦敦政治经济学院法学助理教授。

    巴勃罗·莱特利尔（Pablo Letelier），智利大学私法系助理教授。

    华金·雷耶斯（Joaquín Reyes），Finis Terrae 大学研究教授。

    尼古拉斯·西纳尼斯（Nicholas Sinanis），莫纳什大学法学院法学讲师。

    奥哈德·索梅赫（Ohad Somech），巴伊兰大学法律、数据科学与数字伦理实验室博士后研究员；采法特学术学院研究员。

    M. 贝丝·瓦伦丁（M. Beth Valentine），北达科他大学平等机会与 Title IX 办公室公平事务专家。

    萨莉·朱（Sally Zhu），谢菲尔德大学私法讲师。
  ]
]

// 致谢
#page(numbering: "i")[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.85em, spacing: 0.8em)
  #heading(level: 1, outlined: true, bookmarked: true)[致谢]
  #text(size: 10.2pt)[
    本卷收录的成果曾在 2021 年法律学者协会（Society of Legal Scholars）以“私法理论的新方向”为主题的年度研讨会上报告。我们感谢法律学者协会的支持，感谢伦敦大学学院法学院承办此次会议。我们还要感谢会议的所有参与者，尤其感谢乐意拨冗担任评论人的诸位：阿迪蒂·巴格奇（Aditi Bagchi）、詹姆斯·古德坎普（James Goudkamp）、保罗·麦克马洪（Paul McMahon）、尼克·麦克布赖德（Nick McBride）、本·麦克法兰（Ben McFarlane）、克里斯·米尔斯（Chris Mills）、阿鲁娜·奈尔（Aruna Nair）、尼克·塞奇（Nick Sage）、伊里特·萨梅特（Irit Samet）、海伦·斯科特（Helen Scott）、伊曼纽尔·沃亚基斯（Emmanuel Voyiakis）与查理·韦布（Charlie Webb）。会后，作为本书各章刊行的论文均经过独立的匿名评审程序，我们谨向担任评审的学者们致谢。
  ]
]
