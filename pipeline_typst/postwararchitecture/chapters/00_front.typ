#import "../template.typ": *

// ==================== 封面 ====================
#page(margin: 0pt, numbering: none, header: none, footer: none, paper: "a4")[
  #place(top + left, image("../figures/cover_bg.png", width: 100%, height: 100%, fit: "cover"))
  #place(top + left, dy: 0pt, block(width: 100%, height: 100%, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
    align(center)[
      #v(2.35cm)
      #block(width: 92%, fill: rgb(248, 250, 253).transparentize(15%), inset: (x: 0.4cm, y: 0.85cm), radius: 2pt)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 33pt, weight: "bold", fill: rgb(22, 44, 74))[
        战后意大利与英国
      ]
      #v(0.18cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 33pt, weight: "bold", fill: rgb(22, 44, 74))[
        之间的建筑
      ]
      #v(0.55cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 15.5pt, fill: rgb(28, 54, 88))[
        交流与跨文化影响
      ]
      #v(1.1cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 12pt, fill: rgb(28, 54, 88))[
        洛伦佐·奇卡雷利　克莱尔·梅尔休伊什　编
      ]
      #v(0.35cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 11.5pt, fill: rgb(28, 54, 88))[
        坟头草　译
      ]
      ]
      #v(10.6cm)
      #block(width: 100%, fill: rgb(248, 250, 253).transparentize(12%), inset: (y: 0.35cm))[
        #align(center)[
          #text(font: ("Noto Sans SC", "Times New Roman"), size: 9.5pt, fill: rgb(22, 44, 74), tracking: 0.08em)[
            UCL PRESS　·　伦敦
          ]
        ]
      ]
    ]
  }))
]

// ==================== 扉页 ====================
#counter(page).update(1)
#set page(numbering: "i")
#align(center)[
  #v(4.0cm)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 25pt, weight: "bold", fill: accent)[战后意大利与英国之间的建筑]
  #v(0.5cm)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 14pt, fill: luma(55))[交流与跨文化影响]
  #v(1.8cm)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 12pt)[洛伦佐·奇卡雷利　克莱尔·梅尔休伊什　编]
  #v(0.35cm)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 11pt, fill: luma(65))[坟头草　译]
  #v(2.4cm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, fill: luma(105), style: "italic")[
    Post-war Architecture between Italy and the UK: \
    Exchanges and transcultural influences
  ]
  #v(2.2cm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 9.5pt, fill: luma(70), tracking: 0.08em)[UCL PRESS]
]

#pagebreak()
// ==================== 版权页 ====================
#v(0.8cm)
#set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.6em)
#set text(size: 9pt, fill: luma(45), font: ("Times New Roman", "Noto Serif SC"))
#text(weight: "bold", size: 10pt)[战后意大利与英国之间的建筑：交流与跨文化影响]

原著：Lorenzo Ciccarelli and Clare Melhuish (eds), *Post-war Architecture between Italy and the UK: Exchanges and transcultural influences*. London: UCL Press, 2021.

First published in 2021 by UCL Press, University College London, Gower Street, London WC1E 6BT. Available to download free: www.uclpress.co.uk

Collection © Editors, 2021. Text © Contributors, 2021. All chapters were single-blind peer-reviewed. Images © Contributors and copyright holders named in captions, 2021.

本书依据 Creative Commons Attribution-Non-commercial No-derivatives 4.0 International licence（知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议，CC BY-NC-ND 4.0）出版。该许可允许为个人及非商业用途分享、复制、分发和传播本作品，前提是明确标明作者与出版者。署名应包含以下信息：

Ciccarelli, L. and Melhuish, C. (eds). 2021. *Post-war Architecture between Italy and the UK: Exchanges and transcultural influences*. London: UCL Press. https://doi.org/10.14324/111.9781800080836

有关知识共享许可的更多信息，请访问 http://creativecommons.org/licenses/

本书中的任何第三方材料均不在本书知识共享许可的覆盖范围内。第三方材料的版权归属与许可使用详情见图片（或摘录）的致谢说明。如需重复使用不受本书知识共享许可覆盖的第三方材料，须直接向版权所有者取得许可。

ISBN：978-1-80008-085-0（精装）；978-1-80008-084-3（平装）；978-1-80008-083-6（PDF）；978-1-80008-086-7（ePub）；978-1-80008-087-4（Mobi）

DOI：https://doi.org/10.14324/111.9781800080836

中文译本由坟头草翻译、整理并排版，仅供学术研究与学习交流之用；原著权利归原作者与 UCL Press 所有。译文如有疏漏，敬请读者指正。

#pagebreak()
// ==================== 目录 ====================
#outline(title: [目录], depth: 1)

#pagebreak()
// ==================== 插图目录 ====================
#{
  set text(size: 8.9pt)
  set par(leading: 0.64em, spacing: 0.22em)
  list-of-figures()
}

#pagebreak()
// ==================== 贡献者名录 ====================
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[贡献者名录]

#{
  set text(size: 9.5pt)
  set par(leading: 0.56em, spacing: 0.26em)
  [
洛伦佐·奇卡雷利（Lorenzo Ciccarelli）是佛罗伦萨大学建筑史研究员、伦佐·皮亚诺基金会科学委员会成员。2019 年任澳大利亚昆士兰大学访问学者。他研究二十与二十一世纪意大利建筑在全球语境中的发展，尤其关注跨文化交流与劳动组织策略。著有《伦佐·皮亚诺之前的伦佐·皮亚诺：大师与开端》（2017）与《平衡的神话》（2019）。他是《Opus Incertum》《战后建筑史》与《建筑史研究与探索》编辑团队成员。

克莱尔·梅尔休伊什（Clare Melhuish）是伦敦大学学院城市实验室首席研究员兼主任，自 2013 年起研究大学空间发展项目在城市更新以及英国国内外世界主义城市主义与城市想象生产中的作用。她是批判遗产研究中心“策展城市”研究集群的协调人。她的学术背景涵盖建筑史与建筑批评、人类学及文化地理学，运用民族志与视觉研究方法，将建筑与建成环境理解为社会与文化情境。

安东内洛·阿利奇（Antonello Alici）是建筑师、博士，安科纳马尔凯理工大学建筑史副教授，曼谷艺术大学国际建筑遗产管理与旅游博士项目访问教授。曾任剑桥大学圣约翰学院及马丁建筑与城市研究中心访问学者。其研究与教学兴趣主要集中于十九、二十世纪北欧、英国与意大利建筑，以及遗产与建筑保护理论。2019—2020 年，他发起并推动了设在罗马圣卢卡国家科学院的“GDC 100”国际研究项目，探讨吉安卡洛·德·卡洛的遗产。

杰玛·贝利（Gemma Belli）是建筑师、博士，那不勒斯费德里科二世大学建筑系建筑史副教授，讲授城市与景观史、聚落形态史。自 1998 年起在意大利国内外开展研究，参与组织多场展览及国内外会议。其研究在意大利国内外广泛发表并获得认可，专著《向精英讲述城市规划：〈世界〉（1949—1966）与“美丽国度”的现代化》获得国内外十余家专业期刊的书评。自 2018 年起任《城市史》杂志科学委员会成员。

本雅明·沙瓦尔代斯（Benjamin Chavardès）是里昂国立高等建筑学院讲师。其研究聚焦后现代建筑史与理论、建成遗产及宗教建筑。著有《当后现代主义展出之时》（Éditions de l’Espérou，2015）与《后现代意大利：保罗·波尔托盖西——建筑师、历史学家、理论家》（雷恩大学出版社，2022）。曾在巴斯、伦敦、巴黎、里昂、阿维尼翁、科莫、罗马与那不勒斯任教和讲学。

玛丽亚·克拉拉·贾（Maria Clara Ghia）拥有罗马第一大学建筑理论与设计博士学位及里昂第三大学哲学博士学位。现任教于罗马第一大学建筑史专业，曾任瑞典于默奥大学高级讲师。其研究总体涉及二十与二十一世纪建筑史，主要关注战后意大利建筑以及伦理与设计的关系。曾策划多场展览并参加意大利、瑞典与法国的学术会议。著有多篇论文与专著，主要讨论布鲁诺·泽维、路易吉·莫雷蒂与莱昂纳多·里奇的作品。2011 年获布鲁诺·泽维国际奖，2019 年获恩里科·圭多尼奖。

洛伦佐·格里科（Lorenzo Grieco）是罗马第二大学与英国肯特大学建筑史博士候选人。其研究涉及文艺复兴与当代建筑，尤其关注历史建筑的技术观念。目前研究重点为战后英国教堂建筑及其与跨宗派、跨地域因素的关系，这些因素的影响可见于宗教建筑的平面布局、形式与构想。

郑多亨（Da Hyung Jeong，音译）是纽约大学博士候选人兼兼职教授。其博士论文《苏联建筑后现代主义：1977—1991》由让-路易·科恩教授指导，是第一部系统研究该主题的专著。他曾在学术会议上报告超工作室激进设计的国际遗产、苏联“边缘”地区建筑中后现代主义与政治化地域主义的汇合、晚期苏联建筑对日本代谢派的借鉴等议题。其论文《第一次世界大战与俄罗斯建筑中的民族主义原始主义》分析建筑作为战争宣传的运用，将收入勒芬大学出版社即将出版的《紧急状态：建筑、城市主义与第一次世界大战》。

洛伦佐·明加尔迪（Lorenzo Mingardi）于 2016 年获威尼斯建筑大学建筑与城市规划史博士学位，后在卢卡拉吉安蒂基金会获得 fellowship（2018—2019）。现任教于佛罗伦萨大学。主要研究领域为现代与当代欧洲建筑史。著有《我嫉妒这座城市：吉安卡洛·德·卡洛与乌尔比诺》（2018）与《反对建筑文盲：卡罗·卢多维科·拉吉安蒂与二十世纪五十年代的文化论争》（2020）。

加布里埃莱·内里（Gabriele Neri）是建筑史学家、策展人兼建筑师，瑞士门德里西奥建筑学院教学与研究员。自 2011 年起任米兰理工大学设计与建筑史兼职教授，拥有建筑与城市规划史博士学位。现任米兰三年展设计博物馆基金会董事会成员。2020 年获纽约哥伦比亚大学意大利高等研究院建筑史与保护温伯格 fellowship。

杰克·奥康纳（Jack O’Connor）是萨塞克斯大学历史学博士候选人。其项目《大学与公共领域：萨塞克斯与埃塞克斯新大学的pedagogy、建筑与生活经验，1960—1979》是一项批判性历史研究，把大学作为一个整体加以考察：从创办者与建筑师如何构想与看待大学，到教职员与学生如何在此生活。该项目以公共领域概念为框架，将大学理解为行动、辩论与争鸣的多元公共领域的一部分。

保罗·斯克里瓦诺（Paolo Scrivano）是米兰理工大学建筑史副教授，获都灵理工大学建筑史博士学位，曾任教于多伦多大学、波士顿大学与西安利物浦大学。作为二十世纪建筑研究专家，他出版了大量关于历史、史学与批评的著作，包括《现代建筑观念史：亨利-拉塞尔·希区柯克与国际风格》（2001）、《奥利维蒂建造：伊夫雷亚的现代建筑》（2001，合著）与《建设跨大西洋的意大利：与战后美国的建筑对话》（2013）。

达维德·斯皮纳（Davide Spina）是苏黎世联邦理工学院建筑历史与理论研究所博士后研究员，并在该校完成博士学业。此前在伦敦大学学院巴特莱特建筑学院完成建筑史硕士。2016 年获蒙特利尔加拿大建筑中心馆藏研究资助，2017 年为哥伦比亚大学建筑、规划与保护研究生院访问博士生，2018—2019 年为罗马瑞士研究所研究员。在苏黎世联邦理工学院，他联合组织年度研究方法研讨会“研究的建筑”以及面向建筑史与理论青年学者的国际在线平台 DocTalks。其研究成果见于《AA Files》与《gta Papers》。

弗朗切斯科·祖达斯（Francesco Zuddas）是安格利亚鲁斯金大学建筑学高级讲师，曾在卡利亚里大学、建筑联盟学院、中央圣马丁与利兹建筑学院讲授建筑设计、建筑史与理论。2014 年任哥伦比亚大学建筑、规划与保护研究生院访问研究学者。其关于战后意大利城市主义与建筑、空间与高等教育、建筑教育以及生产范式向知识经济转型之空间含义的论述，发表于《AA Files》《Domus》《Oase》《Architecture and Culture》《San Rocco》《Territorio》《Trans》等刊物。专著《作为聚落原则的大学：二十世纪六十年代末意大利的知识地域化》（Routledge）于 2020 年出版。
  ]
}
