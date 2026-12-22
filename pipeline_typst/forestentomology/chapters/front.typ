#import "../style.typ": *

// ======================= 原书前言 =======================
#heading(level: 1, outlined: false, bookmarked: true)[前　言]

本书的构想源于编者之间的多次交谈，尤其是 JDA（Jeremy D. Allison）访问南非、与 BS（Bernard Slippers）合作研究人工林害虫及入侵森林昆虫生态学期间。在讨论过程中，我们意识到，近年来森林昆虫学与病理学领域已发生巨大变化。这主要归因于昆虫、真菌病原体与树木之间分布格局及相互作用模式的变化，新技术的涌现，以及对多学科解决问题方式的日益重视。鉴于这些变化，我们感到是时候推出一部更新之作。

本书的涵盖范围有意保持宽广，旨在向读者介绍昆虫的多样性及其在森林生态系统中发挥的作用。尽管研究森林生态系统昆虫的许多动力来自这样一个前提——了解其生态学有助于害虫管理——但本卷同时涵盖了昆虫对森林健康的有益和不利影响。已有若干优秀著作与综述对本书涉及的许多主题作了更深入的论述；不过，本书意在成为森林昆虫学这一学科的一部综合性入门读物。

人们对森林与林地生态系统服务价值的认识仍在不断提高。例如，据估计，全球约有六分之一的人口依赖森林获取食物，还有更多人依赖非食物性的森林生态系统服务（如碳储存、木材及木材产品资源）。随着全球人口增长，森林与林地生态系统服务的重要性预计还将上升。与对森林生态系统服务需求增加相伴而行的，是森林生态系统所经历的干扰在频率和严重程度上的上升。这些干扰导致森林昆虫、真菌病原体与树木之间分布格局和相互作用模式发生改变，进而促成了上述急剧增长。已有大量研究致力于理解这些干扰的驱动因素、其影响，以及如何预防和减轻其影响。众多新兴技术加深了我们对昆虫在森林生态系统中的重要性及影响、影响其分布与多度的因素以及如何减轻害虫影响的认识。本书对这些文献作了入门性介绍。

本书分为四个部分，各部分具有不同的学习目标。

#bullets(
  [第一部分由八章组成，旨在向读者介绍森林昆虫学这一学科。首先介绍昆虫及其重要性（第 1 章），随后概述昆虫形态与其功能之间的直接关系（第 2 章），以及森林生态系统中节肢动物（重点为昆虫）的多样性（第 3 章）。接着向读者介绍昆虫生态学（第 4 章）、种群动态（第 5 章）、昆虫与天敌的相互作用（第 6 章）以及昆虫与植物的相互作用（第 7 章），均以森林昆虫为重点。第一部分以对昆虫与森林演替的全面论述（第 8 章）作结。],
  [第二部分向读者介绍主要的昆虫取食类群：食叶昆虫（第 9 章）、小蠹虫（第 10 章）、食菌小蠹（第 11 章）、蛀干昆虫（第 12 章）、刺吸式昆虫（第 13 章）、造瘿昆虫（第 14 章）、顶梢、枝梢、根系与更新期害虫（第 15 章），以及生殖结构害虫（第 16 章）。本部分旨在对影响森林生态系统的主要昆虫物种作一般性介绍。],
  [第三部分由四章组成，向读者介绍森林昆虫的管理。涵盖的主题包括有害生物综合治理（IPM）在森林生态系统中的应用（第 17 章）、森林昆虫的空间动态（第 18 章）、森林昆虫的监测与监视（第 19 章），以及树木的生长与管理——育林学（第 20 章）。本部分旨在向读者介绍森林昆虫的空间动态，及其在 IPM 与育林学背景下对昆虫监测方法的影响。],
  [最后一部分关注可能日益重要的重大议题与概念。本部分涉及的具体主题包括森林健康（第 21 章）、气候变化对森林昆虫及其影响的作用（第 22 章），以及森林生物安全（第 23 章）。],
)

本书的所有编者都讲授过森林健康方面的内容，与研究生和本科生的讨论也加深了我们对所涵盖主题的理解。本书内容同样得益于许多同事的反馈，包括 Juan Corley、Brett Hurley、Maartje Klapwijk、Brian Strom、James Meeker、Kevin Dodds、Ring Cardé、Jolanda Roux，以及与 IUFRO 第 7 学部（树木健康）众多成员长期以来的讨论。

#v(0.5em)
#block(width: 100%, {
  set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.35em)
  set text(size: 9.6pt, fill: luma(55))
  align(right)[
    加拿大安大略省苏圣玛丽　美国加利福尼亚州里弗赛德\
    南非哈特菲尔德　南非哈特菲尔德\
    2022 年 12 月\
    #v(0.2em)
    Jeremy D. Allison\
    Timothy D. Paine\
    Bernard Slippers\
    Michael J. Wingfield
  ]
})

// ======================= 撰稿人 =======================
#pagebreak()
#heading(level: 1, outlined: false, bookmarked: true)[撰 稿 人]

#let contrib(name, aff) = block(above: 0.52em, below: 0.52em, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.70em, spacing: 0.3em)
  set text(size: 9pt)
  text(font: ("Times New Roman", "Noto Serif SC"), size: 9.6pt, weight: "bold")[#name]
  linebreak()
  text(fill: luma(50))[#aff]
})

#contrib("Jeremy D. Allison", [加拿大自然资源部，加拿大林务局，大湖区林业中心，安大略省苏圣玛丽，加拿大；南非比勒陀利亚大学林业与农业生物技术研究所动物学与昆虫学系，豪登省比勒陀利亚，南非])
#contrib("Matthew P. Ayres", [美国新罕布什尔州汉诺威，达特茅斯学院生物科学系])
#contrib("Andrea Battisti", [意大利帕多瓦，帕多瓦大学 DAFNAE（农业、食品、自然资源、动物与环境系），莱尼亚罗])
#contrib("Jörg Bohlmann", [加拿大不列颠哥伦比亚省温哥华，不列颠哥伦比亚大学迈克尔·史密斯实验室])
#contrib("Manuela Branco", [葡萄牙里斯本，里斯本大学农学院森林研究中心])
#contrib("Eckehard G. Brockerhoff", [瑞士比门斯多夫，瑞士联邦森林、雪与景观研究所（WSL）])
#contrib("Ethan Bucholz", [美国亚利桑那州弗拉格斯塔夫，北亚利桑那大学；美国科罗拉多州柯林斯堡，科罗拉多州立林务局])
#contrib("Jean-Noel Candau", [加拿大自然资源部，加拿大林务局，大湖区林业中心，安大略省苏圣玛丽，加拿大])
#contrib("Angus J. Carnegie", [澳大利亚新南威尔士州悉尼，第一产业部森林科学处])
#contrib("Allan L. Carroll", [加拿大不列颠哥伦比亚省温哥华，不列颠哥伦比亚大学林学院森林与保护科学系])
#contrib("Anthony I. Cognato", [美国密歇根州东兰辛，密歇根州立大学])
#contrib("Juan C. Corley", [阿根廷巴里洛切，IFAB（INTA EEA Bariloche-CONICET）及科马韦国立大学生态学系])
#contrib("David R. Coyle", [美国南卡罗来纳州克莱姆森，克莱姆森大学林业与环境保育系])
#contrib("Gudrun Dittrich-Schröder", [南非比勒陀利亚大学林业与农业生物技术研究所（FABI）动物学与昆虫学系，比勒陀利亚，南非])
#contrib("Kevin J. Dodds", [美国新罕布什尔州达勒姆，美国林务局东部地区州立、私有及部落林业处])
#contrib("Daniel Doucet", [加拿大林务局大湖区林业中心，安大略省苏圣玛丽，加拿大])
#contrib("Joseph Elkinton", [美国马萨诸塞州阿默斯特，马萨诸塞大学])
#contrib("Christopher J. Fettig", [美国加利福尼亚州戴维斯，美国林务局太平洋西南研究站])
#contrib("José Carlos Franco", [葡萄牙里斯本，里斯本大学农学院森林研究中心])
#contrib("Jeff R. Garnas", [美国新罕布什尔州达勒姆，新罕布什尔大学自然资源与环境系；南非比勒陀利亚大学林业与农业生物技术研究所（FABI）动物学与昆虫学系，比勒陀利亚，南非；南非比勒陀利亚大学林业与农业生物技术研究所（FABI），比勒陀利亚，南非])
#contrib("Caitlin R. Gevers", [南非比勒陀利亚大学林业与农业生物技术研究所（FABI）动物学与昆虫学系，比勒陀利亚，南非])
#contrib("Demian F. Gomez", [美国德克萨斯州奥斯汀，德克萨斯农工林务局])
#contrib("Juli R. Gould", [美国马萨诸塞州巴泽兹湾，美国农业部动植物卫生检验局植物保护与检疫处 CPHST 实验室])
#contrib("Jean-Claude Grégoire", [比利时布鲁塞尔自由大学])
#contrib("Laurel J. Haavik", [美国华盛顿特区，美国林务局])
#contrib("Kyle J. Haynes", [美国弗吉尼亚州博伊斯，弗吉尼亚大学环境科学系])
#contrib("Jiri Hulcr", [美国佛罗里达州盖恩斯维尔，佛罗里达大学森林、渔业与地理信息科学学院])
#contrib("Brett P. Hurley", [南非比勒陀利亚大学林业与农业生物技术研究所（FABI）动物学与昆虫学系，比勒陀利亚，南非])
#contrib("Christian Hébert", [加拿大林务局劳伦琴林业中心，魁北克省魁北克市，加拿大])
#contrib("Hervé Jactel", [法国波尔多塞斯塔，INRAE、波尔多大学 BIOGECO 研究所])
#contrib("Paal Krokene", [挪威奥斯，挪威生物经济研究所生物技术与植物健康部])
#contrib("Stig Larsson", [瑞典乌普萨拉，瑞典农业科学大学])
#contrib("Andrew M. Liebhold", [美国西弗吉尼亚州摩根敦，美国林务局北方研究站])
#contrib("Maria J. Lombardero", [西班牙卢戈，圣地亚哥·德孔波斯特拉大学可持续环境与林业管理系])
#contrib("Alex C. Mangini", [美国路易斯安那州派恩维尔，美国林务局南方地区森林健康保护处])
#contrib("Deborah G. McCullough", [美国密歇根州东兰辛，密歇根州立大学昆虫学系与林学系])
#contrib("Zvi Mendel", [以色列贝特达甘，农业研究组织沃尔卡尼中心昆虫学系])
#contrib("Daniel R. Miller", [美国佐治亚州雅典，美国林务局南方研究站])
#contrib("Timothy D. Paine", [美国加利福尼亚州里弗赛德，加利福尼亚大学河滨分校昆虫学系])
#contrib("Robert J. Rabaglia", [美国华盛顿特区，美国林务局州立与私有林业处森林健康保护处])
#contrib("Richard Redak", [美国加利福尼亚州里弗赛德，加利福尼亚大学河滨分校])
#contrib("John J. Riggins", [美国密西西比州斯塔克维尔，密西西比州立大学])
#contrib("Artemis Roehrig", [美国马萨诸塞州阿默斯特，马萨诸塞大学])
#contrib("James Skelton", [美国弗吉尼亚州威廉斯堡，威廉与玛丽学院生物学系])
#contrib("Fred M. Stephen", [美国阿肯色州费耶特维尔，阿肯色大学])
#contrib("Ward B. Strong", [加拿大不列颠哥伦比亚省弗农，不列颠哥伦比亚省森林、土地、自然资源经营与农村发展部（退休）])
#contrib("Jon Sweeney", [加拿大自然资源部，加拿大林务局，大西洋林业中心，新不伦瑞克省弗雷德里克顿，加拿大])
#contrib("Sean C. Thomas", [加拿大多伦多，多伦多大学林业与保护研究所])
#contrib("Patrick C. Tobin", [美国华盛顿州西雅图，华盛顿大学环境与森林科学学院])
#contrib("Kristen M. Waring", [美国亚利桑那州弗拉格斯塔夫，北亚利桑那大学])
#contrib("Justin G. A. Whitehill", [美国北卡罗来纳州罗利，北卡罗来纳州立大学自然资源学院])
