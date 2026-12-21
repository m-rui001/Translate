#import "../template.typ": *
#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[前言]
#par[《国际能源经济学手册》是一部详尽的汇编，涵盖与能源部门相关的主要经济问题。在一个不断演变的世界中，我们的社会面临着前所未有的挑战，这些挑战必须在未来几十年内加以应对。气候变化在这些挑战中位居前列，而向低碳未来的转型将需要对我们的能源生产、分配和贸易方式进行深刻变革。这将对我们的经济产生多方面影响，需要加以解释、理解和讨论。]
#par[因此，阐明能源转型所涉及的复杂性以及影响能源行业的持续变革，正当其时。本手册是朝着正确方向迈出的重要一步。本书就影响能源政策及其结果的结构性经济因素提供了全面且易于获取的参考。通过汇集该领域顶尖专家的撰稿，本书深入探讨了一些在中短期内不太可能改变的基础性经济因素，并着重阐述了当前可用技术解决方案的经济后果与权衡取舍。]
#par[本书的分析全面审视了构成当今能源部门的所有技术，避免在“旧”能源与“新”能源之间作出先验取舍。这种包罗万象的方法有助于全面评估不同解决方案的经济性，在联合国可持续发展目标（SDGs）的背景下凸显各种备选方案的优缺点。本书还对能源市场进行了细致的分析，阐释其组织方式与价格发现过程，以及可能影响未来供需格局的一些全球趋势。]
#par[此外，本手册还展示了能源转型中全球维度与地方维度之间固有的张力。一方面，它承认气候变化是一个全球性问题，需要开展国际合作与对话，以期推动国际社会作出共同应对。另一方面，它强调了“一刀切”式解决方案的局限性。]
#par[我们所处的世界，各洲之间在能源格局上存在显著不同的视角，这些视角影响着各国和各地区看待能源转型的方式。这反映了全球一次能源可获得性的差异，进而形成了关于应当鼓励或不鼓励哪些解决方案的相互冲突的观点。未来的能源结构只能源于这些视角的结合。在此背景下，能源行业的作用应当是提供多种可替代技术，以向所有人提供充足、脱碳且可负担的能源。]
#par[为实现这一目标，推动关于能源转型的包容性对话至关重要，而且这种对话必须建立在确凿事实和现实可行的措施之上。事实上，实现《巴黎协定》的目标需要具体、迅速且经济上可持续的解决方案，并需要广泛理解支撑每一种能源选项的经济与技术层面。]
#par[本手册应被视为一项重要贡献，有助于改善专业人士、政界人士和广大公众获取相关信息的途径。作为埃尼公司，我们将继续支持学术努力，这是我们坚定承诺的一部分——推动公正转型，创造长期价值，并让每个人都能获得可靠、清洁的能源。罗马，埃尼公司]
#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[致谢]
#par[我们感谢本卷的所有撰稿人，其中许多人是巴黎政治学院巴黎国际事务学院国际能源硕士项目的教员，感谢他们在最终成果漫长的酝酿过程中所表现出的热情与耐心。]
#par[我们特别感谢皮耶尔·保罗·雷蒙迪在编辑过程中以及收集所有授权、完成出版所需全部文书工作方面给予的宝贵帮助。]
#par[最后，我们非常感谢埃尼公司提供慷慨资助，使本著作得以开放获取出版，从而让所有感兴趣的人都能免费在线获取，并让所有希望购买纸质书的人以大幅降低的价格购得。特别感谢拉波·皮斯泰利博士对这一倡议的支持。]
#par[我们希望他们都能对最终成果感到满意。]
#par[曼弗雷德·哈夫纳、贾科莫·卢恰尼]
#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[撰稿人简介]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[马尔科·巴罗尼]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Marco Baroni is an energy expert, a consultant and]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[法国巴黎政治学院（SciencesPo）能源专家、顾问和讲师。巴罗尼在能源领域拥有20多年丰富多样的工作经验，先后任职于广受认可的国际组织（国际能源署，IEA）、一家非常活跃的欧洲电力与天然气公用事业公司、大学，以及最近的能源咨询领域。他合著了11版国际能源署旗舰出版物《世界能源展望》（World Energy Outlook），负责管理电力与可再生能源团队，并负责相关分析、建模和撰写工作。他还共同负责情景设计、气候、天然气、补贴和能源效率分析。在私营部门，他曾在荷兰电力与天然气公用事业公司 Essent Trading 担任高级市场分析师，负责煤炭和电力市场的中长期分析。他拥有意大利帕多瓦大学电气工程硕士学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[德鲁夫·巴特纳加尔]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Dhruv Bhatnagar is a research engineer at Pacific]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[美国太平洋西北国家实验室研究工程师。他拥有加利福尼亚大学学士学位和卡内基梅隆大学硕士学位。他目前的工作领域涉及能源技术的技术经济和监管分析，包括海洋能、海上风电、电动汽车、地热、水电和储能资源。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[艾克·布卢姆-韦里]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Eike Blume-Werry studied in the UK, Paris and Vien]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[曾在英国、巴黎和维也纳学习。在攻读能源经济学博士期间，他曾在瑞士最大的发电公司 Axpo Holding AG 工作。他最近加入柏林的德国工业联合会，担任气候与能源政策高级经理。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[安德烈亚·邦赞尼]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Andrea Bonzanni is an energy policy and regulation]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[能源政策与监管专家，专注于欧洲电力、天然气和排放市场。自2013年起，他受雇于伦敦的 EDF Trading，曾在输电、监管、发起和合规部门工作。加入 EDF 之前，他曾在布鲁塞尔的 Statoil（现 Equinor）和日内瓦的联合国欧洲经济委员会（UNECE）任职。他是巴黎政治学院巴黎国际事务学院和纳托林欧洲学院的访问教授。2016年，他入选《福布斯》“欧洲30位30岁以下精英”榜单。他拥有意大利帕维亚大学和瑞士日内瓦国际与发展研究院的学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[莉兹·博斯利]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Liz Bossley is a trading consultant with 40 years’]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[交易顾问，拥有40年一手国际贸易经验。1999年4月，她创立了交易咨询公司 Consilience Energy Advisory Group Ltd。该公司专注于实物石油和衍生品市场及相关活动，包括石油运输和炼油。她就市场与合同运作相关问题以及原油、成品油和油轮的定价与风险管理，向石油天然气公司、工业企业、公用事业公司、政府实体、监管机构和服务提供商提供咨询建议。她经常在其专业领域内担任法院和仲裁的专家证人。她著有数本书，并在能源媒体和学术期刊发表100多篇文章。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[娜丁·布雷-鲁佐]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Nadine Bret-Rouzaut is an associate professor at v]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[多所大学副教授。此前，她担任 IFP School（能源与运输工业研究生院）经济与管理中心主任，管理五个能源国际硕士项目，其中一些与美国、俄罗斯和欧洲大学合作。加入 IFP School 之前，她曾在法国工业部石油与天然气司担任多个职位。她拥有 IFP School 工程师学位、巴黎地球物理研究所理论地球物理学硕士学位和索邦商学院 MBA。她讲授石油天然气勘探与生产的经济学与管理（参与者战略、盈利能力研究）。她是《石油天然气勘探与生产——储量、成本、合同》（Oil and Gas Exploration and Production—Reserves, Costs, Contracts）一书的协调人和合著者。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[莫斯廷·布朗]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Mostyn Brown is a senior consultant at AFRY Manage]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[AFRY 管理咨询高级顾问，专注于净零排放最低成本路径。他领导 AFRY 对全球最大碳市场的建模，包括欧盟排放交易体系（EU ETS）和自愿抵消市场。他还专长于欧盟可再生电力市场的价格、政策和监管风险，以及数字技术在推动能源市场转型以减少排放方面的作用。加入 AFRY 之前，布朗领导一个生物纳米技术研究项目，研究世界上最小电动机的特性。他拥有牛津大学生物物理学博士学位（DPhil）。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[费德里科·切凯蒂]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Federico Cecchetti is a professional in the field]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[能源与环境政策领域专业人士。他作为欧洲气候变化与可持续转型圆桌会议（ERCST）初级研究员，合著了《碳交易》（The Trading of Carbon）一章。加入 ERCST 之前，他曾在欧洲议会和荷兰智库克林根达尔国际能源项目（CIEP）实习。他现在意大利罗马的埃尼公司（Eni）公共事务部工作。切凯蒂拥有锡耶纳大学政治学学士学位和瑞士日内瓦国际与发展研究院（IHIED）国际事务硕士学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[西莫纳斯·切尔尼奥斯卡斯]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Simonas Cerniauskas studied physics at the Univers]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[曾在莱比锡大学学习物理学，在德国达姆施塔特工业大学（TU Darmstadt）学习能源科学与技术。自2017年起，他在于利希研究中心技术经济系统分析（IEK-3）工作。切尔尼奥斯卡斯正在撰写博士论文《德国氢基础设施引入战略》。他的工作重点是氢需求情景、氢需求本地化、基础设施开发和技术评估。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[贝特朗·沙托]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Bertrand Château received his PhD in Energy Econom]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[1977年在格勒诺布尔获能源经济学博士学位，1971年毕业于里昂中央理工学院（Ecole Centrale de Lyon）。他于1991年创立能源情报机构 Enerdata，并担任首席执行官至2013年退休。此前，他于1988年至1991年任法国能源管理局（AFME）经济部主任，1986年至1988年任亚洲理工学院教授和联合国开发计划署（UNDP）顾问，1973年至1986年在能源经济与政策研究所任研究员，并领导该所两年。沙托与 B. Lapillonne 合著了被称为“MEDEE”的长期能源需求预测方法和模型，参与了面向国际机构、能源公司和政府的许多与能源规划和需求预测相关的研究和任务。他深入参与主要面向法国政府和欧盟委员会的能效与气候变化政策决策支持工具的开发和运用。他还深度参与经济合作与发展组织（OECD）、欧盟委员会和法国当局的多个可持续性研究项目。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[爱德华·C·周]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Edward C. Chow is an international energy expert w]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[国际能源专家，拥有40多年行业经验。他在为政府、国际金融机构、大型石油公司和领先跨国企业提供咨询的同时，制定政府政策和商业战略。他曾在雪佛龙公司（Chevron Corporation）总部和海外岗位工作20年。他曾在乔治城大学和乔治·华盛顿大学任教，并担任俄亥俄大学和上海复旦大学访问教授。他是战略与国际研究中心高级研究员，也是乔治梅森大学兼职教师。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[菲利普·科潘斯基]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Philippe Copinschi is a specialist in political an]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[非洲能源部门政治和社会经济问题专家，近20年来以学者和顾问身份从事能源相关问题工作。他是巴黎政治学院巴黎国际事务学院（PSIA）教员，讲授撒哈拉以南非洲政治经济学和非洲能源地缘政治等多门课程。他的主要研究兴趣包括非洲能源获取挑战、非洲能源生产国的治理与发展战略，以及非洲能源项目的经济和社会影响。他著有大量关于非洲能源问题的科学出版物和面向大众的文章。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[安塞尔姆·艾克]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Anselm Eicke is a PhD candidate and research assoc]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[德国柏林赫尔蒂学院博士候选人和研究助理。他的研究围绕高比例可再生能源电力系统的监管。攻读博士之前，艾克曾在汉诺威莱布尼茨大学、德国国际合作机构（GIZ）墨西哥办事处和布鲁塞尔的德国能源与水工业协会（BDEW）工作。艾克拥有巴黎政治学院国际能源硕士学位和柏林工业大学能源工程学士学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[莱玛·艾克]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Laima Eicke is a research associate and PhD candid]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[德国波茨坦高级可持续性研究所（IASS）研究助理和博士候选人。她的工作聚焦全球能源转型的国际政治经济学，专长于能源转型融资和全球南方。加入 IASS 之前，艾克曾为德国国际合作机构（GIZ）工作，支持各国政府落实《巴黎协定》。此前，艾克曾在多家研究机构、联邦部委、非政府组织和咨询公司工作。她曾在维也纳经济与商业大学、德累斯顿工业大学以及布宜诺斯艾利斯和里斯本学习国际关系与社会生态经济学和政策。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[马丁·埃弗茨]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Martin Everts is Head of Strategy & Transformation]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[Axpo 战略与转型主管。进入能源行业之前，埃弗茨在瑞士伯尔尼大学从事货币宏观经济学研究和教学，并在该校完成经济学博士论文。在圣加仑大学攻读工商管理硕士期间，埃弗茨曾在瑞士、德国和美国的私募股权、风险投资和私人银行业工作。此外，他还联合创办了多家初创企业。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[贾科莫·法尔凯塔]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Giacomo Falchetta is a research fellow at the Fond]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[意大利埃尼·恩里科·马泰基金会（FEEM）研究员和圣心天主教大学博士研究人员。他拥有伦敦政治经济学院理学硕士学位。他曾任国际应用系统分析研究所（IIASA）和荷兰环境评估署（PBL）客座研究员。法尔凯塔开展能源、经济和环境系统分析的应用研究，区域重点强烈放在撒哈拉以南非洲。他在分析电力获取动态和评估气候-水-能源-粮食纽带关系方面拥有丰富专业知识。他在能源和环境领域高影响力同行评审期刊发表大量论文，并为国际编辑的手册撰稿。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[阿拉什·法尔努什]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Arash Farnoosh holds graduate engineer’s degrees (]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[拥有法国 INSA（国立应用科学学院）和 ENSPM（法国石油与发动机学院，IFP-School）两所法国大学校的工程师研究生学位，以及法国图卢兹大学能源与传递工程研究型硕士学位。他获蒙彼利埃大学经济学博士学位。在其“电力经济学与数字转型”教席开展研究活动的同时，他指导两个硕士项目，并在 IFP School、巴黎政治学院和巴黎高科路桥学校讲授能源（石油、天然气和电力）经济学与管理课程。在加入公共研究机构 IFP New Energies 担任经济学家和 IFP School 教员之前，他曾在空客法国公司（Airbus France）、道达尔勘探与生产公司（Total E&P）和法国巴黎银行投资银行集团等多家机构担任技术经济工程师和分析师。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[瓦莱丽·福东]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Valerie Faudon is the Executive Officer of the Fre]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[法国核能学会（SFEN）执行主任、欧洲核能学会（ENS）副主席，并在法国巴黎政治学院巴黎国际事务学院任教。此前，2009年至2012年，她任阿海珐（AREVA）营销总监，之前在美国和法国的惠普（HP）和阿尔卡特朗讯（Alcatel-Lucent）担任多个高管职位。福东毕业于巴黎综合理工学院、国立路桥学校和巴黎政治学院。她还拥有斯坦福大学理学硕士学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[让-皮埃尔·法韦内克]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Jean-Pierre Favennec is an energy specialist, incl]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[能源专家，涵盖能源经济学、地缘政治和战略方面。他还更具体地研究碳氢化合物行业下游部门，并撰写多篇论文。他著有数本书：《炼油经济学与管理》（Refining Economics and Management，2001）；《石油与天然气的勘探与生产：储量、成本、合同》（Research and Production of Oil and Gas: Reserves, Costs, Contracts，2011）；《能源市场》（The Energy Markets，法文版，2013）；《能源地缘政治》（The Geopolitics of Energy，2018）和《世界能源地图集》（World Atlas of Energies，法文版，2015）。法韦内克是公认的非洲能源专家。他是非洲能源发展协会主席。他著有《2050年非洲能源》（Energy in Africa in 2050，2015）。他是每年在非洲举办的非洲能源峰会主任。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[卡洛斯·费尔南德斯·阿尔瓦雷斯]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Carlos Fernández Alvarez joined the International]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[2010年加入国际能源署（IEA）担任高级能源分析师。因此，他参与编写了许多 IEA 出版物，包括 IEA 旗舰出版物《世界能源展望》（World Energy Outlook）、《世界能源投资》（World Energy Investment）报告、《全球能源评论》（Global Energy Review）等。他负责 IEA 煤炭报告。阿尔瓦雷斯在能源领域拥有近30年经验。他的职业生涯始于为发电厂提供咨询的能源顾问，参与多种项目：核电站系统建模与安全评估、控制室设计、辐射防护、许可活动、研发项目和投标评估。2001年，在私营部门工作十年后，他加入西班牙政府，任职十年。作为能源顾问，他参与讨论第二项天然气和电力指令。2003年，他被任命为能源政策与矿业司矿业副局长。从2007年至加入 IEA，他担任西班牙煤炭署署长，该机构负责西班牙煤炭行业和煤矿区替代发展。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[法比奥·杰诺埃塞]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Fabio Genoese is a German-Italian national, has be]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[德国裔意大利籍，在能源行业工作超过12年。他于2008年开始职业生涯，担任能源公用事业公司和德国政府顾问，在制定避免极端负电价的监管措施方面发挥关键作用。2013年至2016年，他负责布鲁塞尔智库欧洲政策研究中心（CEPS）的电力政策分析，撰写大量关于电力市场设计的出版物，并通过 CEPS 特别工作组与企业和机构利益相关方接触。2016\/2017年，他作为绿色天然气以及电动、自动驾驶出行领域的智能能源系统专家，为 ENGIE 的创新战略作出贡献。他现任罗马 Terna 战略主管，2014年至2019年任巴黎政治学院访问教授。杰诺埃塞拥有能源经济学博士学位和物理学硕士学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[曼弗雷德·哈夫纳]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Manfred Hafner is Professor of International Energ]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[国际能源研究教授（能源地缘政治与经济学），在约翰斯·霍普金斯大学高级国际研究学院（SAIS Europe）和巴黎政治学院巴黎国际事务学院（PSIA）担任兼职教授，并参与全球众多高管教育项目。哈夫纳是埃尼·恩里科·马泰基金会（FEEM）“地缘政治与能源转型”（原“未来能源”）研究项目的项目主任。在其30多年的职业生涯中，他为各国政府、国际组织（欧盟委员会\[EC\]、世界银行\[WB\]、国际能源署\[IEA\]、国际可再生能源署\[IRENA\]、七国集团、二十国集团等）和业界广泛提供国际能源问题咨询，并为欧盟委员会协调了多个重大跨学科研究项目。哈夫纳拥有德国慕尼黑工业大学能源工程硕士学位；法国IFPEN下属IFP学院和法国巴黎第二大学\/先贤祠-阿萨斯大学能源经济与商业硕士学位；以及美国宾夕法尼亚大学能源经济、管理与政策硕士学位。他还拥有巴黎矿业学院（MINES ParisTech，即巴黎矿业学校）能源研究博士学位。他撰写了多部关于国际能源问题的著作。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[杰罗姆·阿尔布]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Jerome Halbout is a Managing Partner of 4D Global]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[法国4D Global Energy Advisors（“4D”）管理合伙人，管理超过4.5亿美元投资于石油和天然气行业的中小型私营企业，并创立了新的4DIGITAL投资平台。在2001年创立4D之前，阿尔布曾任Lazard Frères & Cie项目融资主管以及Crédit Lyonnais能源\/公用事业主管。阿尔布毕业于巴黎高等师范学院，拥有巴黎大学地球化学博士学位和科学博士学位。在进入金融行业之前，他在巴黎法国国家科学研究中心（CNRS）进行了十年科学研究，并在芝加哥大学恩里科·费米研究所从事博士后工作。阿尔布在2015年之前一直担任巴黎政治学院巴黎国际事务学院讲师；他曾担任法国石油服务公司协会EVOLEN的董事，并且是巴黎能源俱乐部成员，该智库由法国石油与新能源研究院创立。他主持并参与了众多行业和投资者专题讨论会，包括为国际能源署举办的讨论会。他担任多家4D投资组合公司的董事会成员。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[阿迪·伊姆西罗维奇]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Adi Imsirovic has over 30 years of experience in o]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[拥有30多年石油贸易经验。他曾担任多个高级职位，包括俄罗斯天然气工业股份公司营销与贸易公司（Gazprom Marketing & Trading）全球石油主管、Petraco董事及其新加坡办事处负责人，以及德士古石油贸易公司亚洲区域经理。伊姆西罗维奇还在英国萨里大学任教经济学多年：讲授能源经济学以及资源与环境经济学。他就石油和天然气价格、基准价格和能源安全等主题撰写了多篇论文和文章。他拥有英国萨里大学经济学荣誉学士学位（BSc）和能源经济学理学硕士学位（MSc）。他还是一名富布赖特学者，曾就读于哈佛大学文理研究生院。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[克里斯蒂娜·科克尔]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Christina Kockel is a research associate at the Ch]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[德国亚琛工业大学（RWTH Aachen University）能源资源与创新经济学讲席研究助理。她毕业于亚琛工业大学工商管理与电气工程专业。她的研究重点是从环境、社会和经济角度评估能源系统的可持续性。因其研究，她在2019年能源、生态与环境国际会议（ICEEE）上获得最佳论文奖。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[埃利耶斯·拉赫马尔]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Elies Lahmar is Senior Market Designer at the Euro]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[法国欧洲电力交易所EPEX SPOT高级市场设计师。拉赫马尔对能源转型和电力行业当前挑战充满热情，拥有巴黎矿业学院机械工程学位，并在该校学习能源经济学和电力市场。作为课程的一部分，拉赫马尔曾在安赛乐米塔尔（ArcelorMittal）担任能源分析师，具体负责该钢铁制造商欧洲电力和天然气消费组合的采购优化。此外，他曾在活跃于欧洲短期电力和天然气市场的Danske Commodities工作，担任量化分析师，设计并实施自动化交易策略。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[贾科莫·卢恰尼]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Giacomo Luciani created and is responsible for the]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[在法国巴黎政治学院巴黎国际事务学院创建并负责国际能源硕士项目的科学内容。他还在瑞士日内瓦国际与发展研究生院以及瑞士日内瓦大学国际贸易理学硕士项目任教。2010—2013年，他是普林斯顿大学的全球学者。他的大规模开放在线课程（MOOC）“国际能源的政治与经济学”可在Coursera上获取（https:\/\/www.coursera.org\/learn\/global-energy?）。他的工作聚焦于中东北非（MENA）政治经济学和全球能源问题。他最新合编的著作《石油经济何时可被视为可持续？》（When Can Oil Economies Be Deemed Sustainable?，Palgrave Macmillan，2020；开放获取地址：https:\/\/link.springer.com\/book\/10.1007\/978-981-15-5728-6）探讨了海湾合作委员会（GCC）经济体可持续性的含义与挑战。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[赖因哈德·马德勒纳]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Reinhard Madlener is Full Professor of Energy Econ]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[德国亚琛工业大学（RWTH Aachen University）商业与经济学院能源经济学与管理正教授；挪威科技大学（NTNU）工业经济学与技术管理系兼职教授；E.ON能源研究中心联合主任，并因此担任未来能源消费者需求与行为研究所（FCN）的创始主任和现任主任。他过去25年广泛著述的主要研究兴趣领域包括：能源经济学与政策；可持续能源系统；能源效率与回弹效应；创新的采用、时间与空间扩散；以及不确定性下创新能源技术与投资组合的投资。马德勒纳的主要教学活动包括能源经济学、环境与资源经济学、技术扩散经济学、行为能源与环境经济学、技术变迁经济学、智能电网经济与管理以及公共选择。他担任瑞士能源经济学会（SAEE）副主席、《Energy Policy》期刊高级编辑，并担任众多国际科学期刊编委会成员，包括《Advances in Applied Energy》《Applied Energy》《Energy Efficiency》《Energy Systems》《Energy, Sustainability and Society》《International Journal of Energy Sector Management》和《Journal of Energy Storage》。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[安德烈·马尔库]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Andrei Marcu is the founder and Executive Director]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[欧洲气候变化与可持续转型圆桌会议（ERCST）创始人兼执行主任。他在管理以政策为重点的组织方面拥有丰富经验。他的工作重点一直是可持续发展、气候变化和能源。他曾担任发展中国家谈判代表、七十七国集团加中国协调员以及国际商界代表。在担任联合国开发计划署私营部门合作经理期间，他开创了联合国系统与跨国公司之间的合作。在其职业生涯中，马尔库曾在商业组织和非营利组织中都担任最高管理层职务。这包括摩科瑞能源集团（Mercuria Energy Group）高级副总裁兼监管与政策事务主管；总部位于巴黎的交易所BlueNext首席执行官；世界可持续发展工商理事会（WBCSD）气候与能源董事总经理，负责能源与气候事务，并担任巴黎国际商会能源与环境委员会副主席；国际贸易与可持续发展中心（ICTSD）高级研究员；加拿大Bennett Jones LLP气候变化与排放交易高级顾问；以及国际排放交易协会（IETA）创始人、总裁兼首席执行官，该商业协会在日内瓦、布鲁塞尔、华盛顿和多伦多设有办事处。马尔库创立了该组织，并使其成为全球领先的商业非政府组织之一及其领域内商界的代言人。马尔库在安大略水电公司（Ontario Hydro）开始职业生涯，其间除其他职责外，还担任董事长兼首席执行官办公厅主任。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[米哈尔·梅丹]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Michal Meidan is Director of the China Energy Prog]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[牛津能源研究所（OIES）中国能源项目主任。在2019年7月加入OIES之前，她领导Energy Aspects的跨大宗商品中国研究。在此之前，她领导China Matters，这是一家提供中国能源政治分析的独立研究咨询公司。梅丹还曾在纽约和伦敦的欧亚集团（Eurasia Group）以及巴黎的亚洲中心-巴黎政治学院（Asia Centre-SciencesPo）担任高级分析职务。她曾在耶路撒冷希伯来大学讲授中国政治经济学本科课程，并撰写了多篇学术文章。梅丹还定期为各类媒体提供评论，并在行业会议上担任演讲嘉宾。她拥有巴黎政治学院政治学与东亚研究博士学位。她精通普通话和法语。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[塔季扬娜·米特罗娃]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Tatiana Mitrova is Director, Energy Center, Moscow]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[俄罗斯莫斯科斯科尔科沃管理学院能源中心主任。她拥有20多年分析全球和俄罗斯能源市场的经验。她是牛津能源研究所（OIES）高级研究员；俄罗斯科学院能源研究所（ERI RAS）科学顾问；哥伦比亚大学全球能源政策中心访问研究员；日本能源经济研究所（IEEJ）杰出研究员。她还是斯伦贝谢公司（Schlumberger NV）和诺瓦泰克公司（NOVATEK）非执行董事，以及巴黎政治学院（Institut d’études politiques de Paris，SciencesPo）巴黎国际事务学院访问教授。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[汤姆·穆伦豪特]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Tom Moerenhout teaches at Columbia University’s Sc]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[在哥伦比亚大学国际与公共事务学院任教，并且是该校国际与公共事务学院（SIPA）全球能源政策中心的学者。他作为世界银行、国际可持续发展研究所和比尔及梅琳达·盖茨基金会等机构的顾问，以实践者身份参与能源部门和结构性改革。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[盖尔盖伊·莫尔纳尔]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Gergely Molnar is a gas analyst at the Internation]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[国际能源署天然气分析师，隶属于能源市场与安全司下的天然气、煤炭和电力市场处。在加入该署之前，他曾在咨询公司和私营研究公司担任多个职位，专注于欧洲天然气市场和天然气基础设施。他拥有巴黎政治学院国际能源硕士学位，并毕业于布达佩斯考文纽斯大学国际事务专业。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[埃莉诺·J·莫里森]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Eleanor J. Morrison is an energy and finance profe]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[能源与金融专业人士，拥有25年以上在公共和私营部门开展国际工作的经验。她是法国巴黎政治学院巴黎国际事务学院国际能源硕士项目讲师。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[伊莎贝拉·纳尔迪尼]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Isabella Nardini is an International Transfer Mana]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[德国弗劳恩霍夫IEG（能源基础设施与地热系统研究所）国际技术转移经理。她于1999年毕业于地质学专业（地球科学学士和硕士），并于2004年获得比萨大学地球化学与岩石学博士学位。她是国际关系专家，也是支持可再生能源领域发展和国际化的项目与计划的积极领导者。她还是地球化学与岩石学高级研究员。她撰写和合著了许多国际科学出版物。她在波鸿应用科学大学“地热能源系统”硕士项目中担任水化学与地球化学课程讲师。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[米歇尔·努桑]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Michel Noussan is senior research fellow at Fondaz]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[意大利埃尼·恩里科·马泰基金会（FEEM）高级研究员，法国巴黎政治学院巴黎国际事务学院可持续交通讲师。他目前的研究活动聚焦于脱碳和数字化趋势对能源消费的影响，重点关注交通部门。他此前曾在意大利都灵理工大学能源系担任研究员多年，在那里培养了能源系统分析与模拟方面的扎实技能，重点关注热电联产、可再生能源和区域供热。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[丽贝卡·奥尼尔]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Rebecca O’Neil leads the Renewables team within th]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[美国太平洋西北国家实验室电气基础设施部门可再生能源团队负责人。她的研究兴趣集中在水利发电、市场设计、电网整合和储能。奥尼尔在电力行业工作了20多年，管理公用事业能效项目，为环境结果重新平衡水电运营，并为俄勒冈州能源办公室监督清洁能源项目，包括全州可再生能源强制令。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[亚伦·普拉克蒂克尼奥]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Aaron Praktiknjo is Heads of the Chair for Energy]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[德国亚琛工业大学（RWTH Aachen University）能源资源与创新经济学讲席主任。他是德国能源科学与能源政策学会（GEE）主席，国际能源经济学会（IAEE）理事会欧洲附属机构代表，以及德国联邦经济事务与能源部（BMWi）能源系统分析研究网络发言人。他与彼得·茨韦费尔（Peter Zweifel）和格奥尔格·埃德曼（Georg Erdmann）合著了教科书《能源经济学——理论与应用》（Energy Economics—Theory and Application）。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[丹妮尔·普雷齐乌索]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Danielle Preziuso is an associate energy research]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[美国太平洋西北国家实验室副能源研究科学家。她拥有布林莫尔学院数学学士学位和雷克雅未克大学冰岛能源学院硕士学位。普雷齐乌索目前的研究聚焦于分布式能源资源和可再生能源技术的采用与整合。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[皮耶尔·保罗·赖蒙迪]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Pier Paolo Raimondi is a researcher at the Fondazi]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[埃尼·恩里科·马泰基金会（FEEM）和国际事务研究所（IAI）研究员。他的主要研究活动涉及不同地理区域的能源地缘政治与地缘经济，主要是欧洲、非洲、中东北非地区和前苏联地区。他拥有意大利圣心天主教大学国际关系硕士学位和政治学学士学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[玛丽-诺埃尔·里布-赛杜]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Marie-Noëlle Riboud-Seydoux has over 15 years’ exp]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[在石油和天然气及金融领域拥有15年以上经验，高度关注新兴国家，并自2011年以来为中小型能源公司以及研究团队提供咨询。在伦敦创立自己的精品咨询公司之前，里布-赛杜曾供职于全球油田服务公司Geoservices和4D Global Energy Advisors。里布-赛杜在2015年之前担任巴黎政治学院巴黎国际事务学院讲师，以优异成绩毕业于巴黎政治学院（经济学与金融学），并拥有商业法和法哲学研究生学位。里布-赛杜曾为儿童慈善机构和非政府组织的管理团队提供咨询，帮助他们扩展筹资战略。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[豪尔赫-安德烈斯·林孔-罗梅罗]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Jorge-Andres Rincon-Romero is the Manager for Coun]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[全球领先黄金生产商纽蒙特公司（Newmont Corporation）国家风险与政府关系经理。他领导该公司的国家风险项目，并就全球关键政府关系问题为纽蒙特提供咨询，包括政治风险、社会动态、经济趋势和监管事务。他拥有乔治城大学外交学院的本科和高级学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[马丁·罗比尼乌斯]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Martin Robinius is Deputy Director and Head of the]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[现任能源与气候研究所（IEK-3）“情景与转型路径”部门负责人兼副所长。其研究兴趣包括可再生能源与氢基系统的技术经济性、为纳入储能及基础设施比较所需的精细时空模型。在担任现职之前，他在同一研究所完成了博士论文，并凭借该论文获得多项奖项。在此期间，他还曾在美国国家可再生能源实验室（USA）担任访问研究员。他拥有亚琛莱茵-威斯特法伦工业大学（RWTH）工程博士学位、卡塞尔大学理学硕士学位以及汉诺威应用科学与艺术大学工程学士学位。罗比尼乌斯在《Applied Energy》《Energies》《International Journal of Hydrogen Energy》和《Renewable Energy》等期刊上发表了约60篇论文，被引用超过2300次。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[拉迪娅·塞达维]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Radia Sedaoui is the Chief of the Energy Section i]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[现任联合国西亚经济社会委员会（ESCWA）气候变化与自然资源可持续性集群能源科科长。她在能源政策咨询、可再生能源与能效、能源建模、水-能源-粮食纽带关系、经济多元化与气候变化政策及技术、石油经济学、油气财税制度以及能源市场发展等方面拥有丰富经验。塞达维此前曾在政府间组织天然气出口国论坛的天然气建模部门担任统计主管，并曾在阿尔及利亚“Sonatrach”公司担任多个高级职务，包括战略与公司事务总监、投资组合管理主管，以及Sonatrach上游、中游和贸易附属公司董事会成员。她拥有工业工程学士学位，以及石油经济学和工商管理硕士学位。塞达维是“阿拉伯能源俱乐部”主席和“阿尔及利亚可再生能源协会”成员。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[德特勒夫·施托尔滕]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Detlef Stolten is the Director of the Techno-Econo]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[现任德国于利希研究中心技术经济系统分析（IEK‐3）主任，自2000年起担任亚琛莱茵-威斯特法伦工业大学的燃料电池讲席教授。他的研究聚焦于各类燃料电池和电解槽的电化学与过程工程。能源系统分析与能源战略是其2010年开启的新研究课题，重点在于能源部门间的互联以及储能的作用，涵盖天然气与电网建模、可再生电力输入、交通能源需求，以及通过氢、甲烷、液态有机氢载体（LOHC）和其他选项（包括通过电解制取可再生氢）实现的储能。他曾在博世和戴姆勒-奔驰\/多尼尔公司从事工业界工作12年。他现任国际能源署（IEA）“先进燃料电池”技术合作项目执行委员会主席、国际氢能协会（IAHE）副主席，并担任德国工程师协会过程与化学工程学会（VDI-GVC）顾问委员会成员、伍珀塔尔气候、环境与能源研究所监事会成员，以及马克斯·普朗克复杂技术系统动力学研究所科学顾问委员会成员。他撰写了超过340篇科学论文，并主编了6部关于氢、燃料电池、碳捕集以及向可再生能源系统转型的著作。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[西蒙娜·塔利亚皮耶特拉]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Simone Tagliapietra is a senior fellow at Bruegel.]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[布鲁盖尔研究所高级研究员，同时担任圣心天主教大学以及约翰斯·霍普金斯大学高级国际研究学院（SAIS）欧洲校区能源、气候与环境政策兼职教授。她的研究聚焦于欧盟气候与能源政策以及全球脱碳的政治经济学。她拥有大量政策与科学出版物，著有《Global Energy Fundamentals》（2020）、《L’Energia del Mondo》（Il Mulino，2020）以及《Energy Relations in the Euro-Mediterranean》（Palgrave Macmillan，2017）。塔利亚皮耶特拉拥有圣心天主教大学机构与政策博士学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[菲利普·瓦西洛普洛斯]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Philippe Vassilopoulos is Director of Product Desi]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[现任法国EPEX SPOT产品设计总监，并曾在该机构担任经济学家和市场监督官。加入EPEX SPOT之前，瓦西洛普洛斯曾任IHS剑桥能源研究协会（CERA）副总监。他专长于欧洲批发电力与天然气市场，其专业知识涵盖市场设计、价格形成与价格建模、资产估值与尽职调查、监管以及市场监督。瓦西洛普洛斯还曾为法国能源监管委员会开展关于欧洲电力市场价格信号与投资激励的应用研究。他拥有巴黎第九大学（Paris-Dauphine）硕士学位和博士学位。]
]
#block(above: 0.62em, below: 0.55em, width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.35em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.2pt, weight: "bold", fill: accent)[斯蒂芬·伍德豪斯]
  #h(0.5em)#text(font: "Times New Roman", size: 8.8pt, fill: luma(105))[Stephen Woodhouse is Director at AFRY Management C]
  #v(0.18em)
  #par(first-line-indent: (amount: 2em, all: true), justify: true)[现任AFRY管理咨询公司总监。伍德豪斯在能源市场的设计与评估方面拥有超过20年的经验，是市场改革领域的专家，涵盖从高层政策设计到市场参与者适应的各个方面。他为可再生能源并网的市场设计这一全球性讨论作出贡献，是一位富有感染力的会议演讲者。加入AFRY之前，伍德豪斯曾任英国天然气和电力市场办公室（Ofgem）的经济建模师。他拥有剑桥大学经济学文学硕士（Cantab）和文学学士（荣誉）学位。]
]
#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[缩写表]
#block(above: 0.6em, below: 0.8em, width: 100%)[
#set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
#set text(size: 8.1pt)
#table(
  columns: (0.8fr, 2.2fr),
  inset: (x: 4pt, y: 2.1pt),
  align: (left + top, left + top), stroke: none,
  table.hline(stroke: 0.8pt),
  table.header([#text(weight: "bold")[缩写]], [#text(weight: "bold")[中文释义]]),
  table.hline(stroke: 0.4pt),
  [#text(font: "Times New Roman", weight: "bold")[AAU]], [分配数量单位],
  [#text(font: "Times New Roman", weight: "bold")[AC]], [交流电],
  [#text(font: "Times New Roman", weight: "bold")[ACQ]], [年度合同量],
  [#text(font: "Times New Roman", weight: "bold")[AEEP]], [非洲-欧盟能源伙伴关系（AEEP）],
  [#text(font: "Times New Roman", weight: "bold")[AEL]], [碱性电解],
  [#text(font: "Times New Roman", weight: "bold")[AfDB]], [非洲开发银行（AfDB）],
  [#text(font: "Times New Roman", weight: "bold")[AI]], [人工智能],
  [#text(font: "Times New Roman", weight: "bold")[API]], [美国石油学会（API）],
  [#text(font: "Times New Roman", weight: "bold")[API]], [自动化编程接口],
  [#text(font: "Times New Roman", weight: "bold")[APQ]], [平均计划量],
  [#text(font: "Times New Roman", weight: "bold")[ASCM]], [《补贴与反补贴措施协定》（ASCM）],
  [#text(font: "Times New Roman", weight: "bold")[b\/d]], [桶\/日],
  [#text(font: "Times New Roman", weight: "bold")[BAU]], [常规情景],
  [#text(font: "Times New Roman", weight: "bold")[BCA]], [边境碳调整],
  [#text(font: "Times New Roman", weight: "bold")[BEV]], [纯电动汽车],
  [#text(font: "Times New Roman", weight: "bold")[Boe]], [桶油当量],
  [#text(font: "Times New Roman", weight: "bold")[BOG]], [蒸发气],
  [#text(font: "Times New Roman", weight: "bold")[BOS]], [系统平衡部件],
  [#text(font: "Times New Roman", weight: "bold")[BRP]], [平衡责任方],
  [#text(font: "Times New Roman", weight: "bold")[BTU]], [英热单位],
  [#text(font: "Times New Roman", weight: "bold")[CAISO]], [加利福尼亚独立系统运营商（CAISO）],
  [#text(font: "Times New Roman", weight: "bold")[CAM]], [容量分配机制],
  [#text(font: "Times New Roman", weight: "bold")[CAPEX]], [资本支出],
  [#text(font: "Times New Roman", weight: "bold")[CAPP]], [中部非洲电力池（CAPP）],
  [#text(font: "Times New Roman", weight: "bold")[CBADM]], [碳边境调整机制],
  [#text(font: "Times New Roman", weight: "bold")[CCGT]], [燃气轮机联合循环],
  [#text(font: "Times New Roman", weight: "bold")[CCS]], [碳捕集与封存],
  [#text(font: "Times New Roman", weight: "bold")[CCUS]], [碳捕集、利用与封存],
  [#text(font: "Times New Roman", weight: "bold")[CDM]], [清洁发展机制],
  [#text(font: "Times New Roman", weight: "bold")[CER]], [核证减排量],
  [#text(font: "Times New Roman", weight: "bold")[CFD]], [差价合约],
  [#text(font: "Times New Roman", weight: "bold")[CFPP]], [冷滤点],
  [#text(font: "Times New Roman", weight: "bold")[CFR]], [成本加运费],
  [#text(font: "Times New Roman", weight: "bold")[CHP]], [热电联产],
  [#text(font: "Times New Roman", weight: "bold")[CIF]], [成本、保险费加运费],
  [#text(font: "Times New Roman", weight: "bold")[CME]], [芝加哥商业交易所（CME）],
  [#text(font: "Times New Roman", weight: "bold")[CNG]], [压缩天然气],
  [#text(font: "Times New Roman", weight: "bold")[COB]], [加利福尼亚-俄勒冈边界（COB）],
  [#text(font: "Times New Roman", weight: "bold")[CPF]], [英国碳价下限（CPF）],
  [#text(font: "Times New Roman", weight: "bold")[CRI]], [焦炭反应性指数],
  [#text(font: "Times New Roman", weight: "bold")[CSP]], [聚光太阳能发电],
  [#text(font: "Times New Roman", weight: "bold")[CSR]], [反应后焦炭强度],
  [#text(font: "Times New Roman", weight: "bold")[CTF]], [炊事燃料与技术],
  [#text(font: "Times New Roman", weight: "bold")[CV]], [热值],
  [#text(font: "Times New Roman", weight: "bold")[DC]], [直流电],
  [#text(font: "Times New Roman", weight: "bold")[DCE]], [离散选择实验],
  [#text(font: "Times New Roman", weight: "bold")[DER]], [分布式能源资源],
  [#text(font: "Times New Roman", weight: "bold")[DES]], [目的港船上交货],
  [#text(font: "Times New Roman", weight: "bold")[DFDE]], [双燃料柴油电力],
  [#text(font: "Times New Roman", weight: "bold")[DFI]], [开发性金融机构],
  [#text(font: "Times New Roman", weight: "bold")[DH]], [区域供热网络],
  [#text(font: "Times New Roman", weight: "bold")[DNO]], [配电网运营商],
  [#text(font: "Times New Roman", weight: "bold")[DoD]], [放电深度],
  [#text(font: "Times New Roman", weight: "bold")[DSM]], [需求侧管理],
  [#text(font: "Times New Roman", weight: "bold")[DSO]], [配电系统运营商],
  [#text(font: "Times New Roman", weight: "bold")[E\/P]], [能量\/功率比],
  [#text(font: "Times New Roman", weight: "bold")[EAEC]], [欧洲原子能共同体（EAEC）],
  [#text(font: "Times New Roman", weight: "bold")[EC]], [欧盟委员会],
  [#text(font: "Times New Roman", weight: "bold")[ECA]], [出口信贷机构],
  [#text(font: "Times New Roman", weight: "bold")[ECSC]], [欧洲煤钢共同体],
  [#text(font: "Times New Roman", weight: "bold")[EEG]], [德国《可再生能源法》（EEG）],
  [#text(font: "Times New Roman", weight: "bold")[EEX]], [欧洲能源交易所（EEX）],
  [#text(font: "Times New Roman", weight: "bold")[EFP]], [期转现],
  [#text(font: "Times New Roman", weight: "bold")[EFS]], [期转互换],
  [#text(font: "Times New Roman", weight: "bold")[EGS]], [增强型地热系统],
  [#text(font: "Times New Roman", weight: "bold")[EI]], [能源强度],
  [#text(font: "Times New Roman", weight: "bold")[EIB]], [欧洲投资银行（EIB）],
  [#text(font: "Times New Roman", weight: "bold")[EII]], [能源密集型产业],
  [#text(font: "Times New Roman", weight: "bold")[EMEC]], [欧洲海洋能源中心（EMEC）],
  [#text(font: "Times New Roman", weight: "bold")[EPAA]], [《紧急石油与分配法》（EPAA）],
  [#text(font: "Times New Roman", weight: "bold")[EPC]], [工程、采购与施工],
  [#text(font: "Times New Roman", weight: "bold")[ERCOT]], [得克萨斯州电力可靠性委员会（ERCOT）],
  [#text(font: "Times New Roman", weight: "bold")[ERU]], [减排单位],
  [#text(font: "Times New Roman", weight: "bold")[ESP]], [电子销售平台],
  [#text(font: "Times New Roman", weight: "bold")[ESPP]], [东非电力池（ESPP）],
  [#text(font: "Times New Roman", weight: "bold")[ETS]], [排放交易体系],
  [#text(font: "Times New Roman", weight: "bold")[EU]], [欧盟],
  [#text(font: "Times New Roman", weight: "bold")[EU-27]], [欧盟27国（2020年12月31日之后）],
  [#text(font: "Times New Roman", weight: "bold")[EU-28]], [欧盟28国（2020年12月31日之前）],
  [#text(font: "Times New Roman", weight: "bold")[EV]], [电动汽车],
  [#text(font: "Times New Roman", weight: "bold")[FCC]], [流化催化裂化],
  [#text(font: "Times New Roman", weight: "bold")[FCEV]], [燃料电池电动汽车],
  [#text(font: "Times New Roman", weight: "bold")[FCFS]], [先到先得],
  [#text(font: "Times New Roman", weight: "bold")[FEED]], [前端工程设计],
  [#text(font: "Times New Roman", weight: "bold")[FERC]], [美国联邦能源监管委员会（FERC）],
  [#text(font: "Times New Roman", weight: "bold")[FIEX]], [财务支出],
  [#text(font: "Times New Roman", weight: "bold")[FIP]], [上网电价溢价],
  [#text(font: "Times New Roman", weight: "bold")[FIT]], [固定上网电价],
  [#text(font: "Times New Roman", weight: "bold")[FLNG]], [浮式液化设施],
  [#text(font: "Times New Roman", weight: "bold")[FOAK]], [首台套],
  [#text(font: "Times New Roman", weight: "bold")[FOB]], [船上交货],
  [#text(font: "Times New Roman", weight: "bold")[FPSO]], [浮式生产储卸油装置],
  [#text(font: "Times New Roman", weight: "bold")[FSO]], [储存与装载],
  [#text(font: "Times New Roman", weight: "bold")[FSRU]], [浮式储存及再气化装置],
  [#text(font: "Times New Roman", weight: "bold")[FTR]], [金融输电权],
  [#text(font: "Times New Roman", weight: "bold")[FYP]], [五年规划],
  [#text(font: "Times New Roman", weight: "bold")[GAR]], [收到基高位发热量],
  [#text(font: "Times New Roman", weight: "bold")[GDP]], [国内生产总值],
  [#text(font: "Times New Roman", weight: "bold")[GHG]], [温室气体],
  [#text(font: "Times New Roman", weight: "bold")[GIS]], [地理信息系统],
  [#text(font: "Times New Roman", weight: "bold")[GPW]], [产品总值],
  [#text(font: "Times New Roman", weight: "bold")[GSA]], [天然气销售协议],
  [#text(font: "Times New Roman", weight: "bold")[GT]], [燃气轮机],
  [#text(font: "Times New Roman", weight: "bold")[GTA]], [天然气运输协议],
  [#text(font: "Times New Roman", weight: "bold")[GTCC]], [燃气轮机联合循环],
  [#text(font: "Times New Roman", weight: "bold")[GTL]], [天然气制油],
  [#text(font: "Times New Roman", weight: "bold")[GTS]], [天然气制固体],
  [#text(font: "Times New Roman", weight: "bold")[HAR]], [统一分配规则],
  [#text(font: "Times New Roman", weight: "bold")[HFO]], [重质燃料油],
  [#text(font: "Times New Roman", weight: "bold")[IBRD]], [国际复兴开发银行（IBRD）],
  [#text(font: "Times New Roman", weight: "bold")[ICE]], [洲际交易所（ICE）],
  [#text(font: "Times New Roman", weight: "bold")[IDC]], [建设期利息],
  [#text(font: "Times New Roman", weight: "bold")[IEA]], [国际能源署（IEA）],
  [#text(font: "Times New Roman", weight: "bold")[IFC]], [国际金融公司（IFC）],
  [#text(font: "Times New Roman", weight: "bold")[IGU]], [国际燃气联盟（IGU）],
  [#text(font: "Times New Roman", weight: "bold")[ILUC]], [间接土地利用变化],
  [#text(font: "Times New Roman", weight: "bold")[IMO]], [国际海事组织（IMO）],
  [#text(font: "Times New Roman", weight: "bold")[IOC]], [独立石油公司],
  [#text(font: "Times New Roman", weight: "bold")[IOC]], [国际石油公司],
  [#text(font: "Times New Roman", weight: "bold")[IOSCO]], [国际证监会组织（IOSCO）],
  [#text(font: "Times New Roman", weight: "bold")[IPCC]], [政府间气候变化专门委员会（IPCC）],
  [#text(font: "Times New Roman", weight: "bold")[IPP]], [独立发电商],
  [#text(font: "Times New Roman", weight: "bold")[IRENA]], [国际可再生能源署（IRENA）],
  [#text(font: "Times New Roman", weight: "bold")[IRR]], [内部收益率],
  [#text(font: "Times New Roman", weight: "bold")[ISO]], [独立系统运营商],
  [#text(font: "Times New Roman", weight: "bold")[ISO-NE]], [新英格兰独立系统运营商（ISO-NE）],
  [#text(font: "Times New Roman", weight: "bold")[ISV]], [独立软件供应商],
  [#text(font: "Times New Roman", weight: "bold")[ITO]], [独立输电运营商],
  [#text(font: "Times New Roman", weight: "bold")[JBIC]], [日本国际协力银行（JBIC）],
  [#text(font: "Times New Roman", weight: "bold")[JKM]], [日韩基准价（JKM）],
  [#text(font: "Times New Roman", weight: "bold")[JOA]], [联合运营协议],
  [#text(font: "Times New Roman", weight: "bold")[JSM]], [日本钢铁厂],
  [#text(font: "Times New Roman", weight: "bold")[JTF]], [欧盟公正转型基金（JTF）],
  [#text(font: "Times New Roman", weight: "bold")[JV]], [合资企业],
  [#text(font: "Times New Roman", weight: "bold")[KETS]], [韩国排放交易体系（KETS）],
  [#text(font: "Times New Roman", weight: "bold")[KP]], [《京都议定书》],
  [#text(font: "Times New Roman", weight: "bold")[LCA]], [生命周期分析],
  [#text(font: "Times New Roman", weight: "bold")[LCOE]], [平准化度电成本],
  [#text(font: "Times New Roman", weight: "bold")[LCOS]], [平准化储能成本],
  [#text(font: "Times New Roman", weight: "bold")[LDC]], [负荷持续时间曲线],
  [#text(font: "Times New Roman", weight: "bold")[LLS]], [路易斯安那轻质低硫原油（LLS）],
  [#text(font: "Times New Roman", weight: "bold")[LMP]], [节点边际电价],
  [#text(font: "Times New Roman", weight: "bold")[LNG]], [液化天然气],
  [#text(font: "Times New Roman", weight: "bold")[LNGC]], [液化天然气运输船],
  [#text(font: "Times New Roman", weight: "bold")[LOHC]], [液态有机氢载体],
  [#text(font: "Times New Roman", weight: "bold")[LOLE]], [失负荷期望],
  [#text(font: "Times New Roman", weight: "bold")[LPG]], [液化石油气],
  [#text(font: "Times New Roman", weight: "bold")[LRF]], [线性削减因子],
  [#text(font: "Times New Roman", weight: "bold")[LSE]], [伦敦证券交易所（LSE）],
  [#text(font: "Times New Roman", weight: "bold")[LULUCF]], [土地利用、土地利用变化和林业],
  [#text(font: "Times New Roman", weight: "bold")[MAOP]], [最大允许运行压力],
  [#text(font: "Times New Roman", weight: "bold")[MCP]], [市场出清价格],
  [#text(font: "Times New Roman", weight: "bold")[MCQ]], [最低合同量],
  [#text(font: "Times New Roman", weight: "bold")[MDG]], [联合国千年发展目标（MDG）],
  [#text(font: "Times New Roman", weight: "bold")[ME]], [中东],
  [#text(font: "Times New Roman", weight: "bold")[ME-GI]], [电控气体喷射],
  [#text(font: "Times New Roman", weight: "bold")[MHV]], [物料搬运车辆],
  [#text(font: "Times New Roman", weight: "bold")[MIGA]], [多边投资担保机构（MIGA）],
  [#text(font: "Times New Roman", weight: "bold")[MISO]], [中西部独立系统运营商（MISO）],
  [#text(font: "Times New Roman", weight: "bold")[MS]], [成员国],
  [#text(font: "Times New Roman", weight: "bold")[MSR]], [市场稳定储备],
  [#text(font: "Times New Roman", weight: "bold")[NA]], [北非],
  [#text(font: "Times New Roman", weight: "bold")[NAO]], [英国国家审计署（NAO）],
  [#text(font: "Times New Roman", weight: "bold")[NAP]], [国家分配计划],
  [#text(font: "Times New Roman", weight: "bold")[NAR]], [收到基净热值],
  [#text(font: "Times New Roman", weight: "bold")[NBP]], [国家平衡点（NBP）],
  [#text(font: "Times New Roman", weight: "bold")[NBS]], [中国国家统计局（NBS）],
  [#text(font: "Times New Roman", weight: "bold")[NDC]], [国家自主贡献],
  [#text(font: "Times New Roman", weight: "bold")[NEMO]], [指定电力市场运营商],
  [#text(font: "Times New Roman", weight: "bold")[NOC]], [国家石油公司],
  [#text(font: "Times New Roman", weight: "bold")[NP]], [无价格],
  [#text(font: "Times New Roman", weight: "bold")[NPV]], [净现值],
  [#text(font: "Times New Roman", weight: "bold")[NREL]], [美国国家可再生能源实验室（NREL）],
  [#text(font: "Times New Roman", weight: "bold")[NS]], [北海],
  [#text(font: "Times New Roman", weight: "bold")[NYISO]], [纽约独立系统运营商（NYISO）],
  [#text(font: "Times New Roman", weight: "bold")[NYMEX]], [纽约商品交易所（NYMEX）],
  [#text(font: "Times New Roman", weight: "bold")[O&M]], [运行与维护成本],
  [#text(font: "Times New Roman", weight: "bold")[OFGEM]], [英国天然气和电力市场办公室（Ofgem）],
  [#text(font: "Times New Roman", weight: "bold")[OPEX]], [运营支出],
  [#text(font: "Times New Roman", weight: "bold")[ORC]], [有机朗肯循环],
  [#text(font: "Times New Roman", weight: "bold")[OSP]], [官方售价],
  [#text(font: "Times New Roman", weight: "bold")[OTC]], [场外交易],
  [#text(font: "Times New Roman", weight: "bold")[OTEC]], [海洋温差能转换],
  [#text(font: "Times New Roman", weight: "bold")[P2G]], [电转气],
  [#text(font: "Times New Roman", weight: "bold")[P2H]], [电转热],
  [#text(font: "Times New Roman", weight: "bold")[P2L]], [电转液],
  [#text(font: "Times New Roman", weight: "bold")[P2V]], [电转车辆],
  [#text(font: "Times New Roman", weight: "bold")[PA]], [《巴黎协定》],
  [#text(font: "Times New Roman", weight: "bold")[PAYG]], [即付即用],
  [#text(font: "Times New Roman", weight: "bold")[PCI]], [煤粉喷吹],
  [#text(font: "Times New Roman", weight: "bold")[PE]], [私募股权],
  [#text(font: "Times New Roman", weight: "bold")[PEM]], [质子交换膜],
  [#text(font: "Times New Roman", weight: "bold")[PEMEL]], [聚合物电解质膜电解],
  [#text(font: "Times New Roman", weight: "bold")[PEMEX]], [墨西哥石油公司（PEMEX）],
  [#text(font: "Times New Roman", weight: "bold")[PJM]], [宾夕法尼亚-新泽西-马里兰（PJM）],
  [#text(font: "Times New Roman", weight: "bold")[PPA]], [购电协议],
  [#text(font: "Times New Roman", weight: "bold")[PPP]], [政府和社会资本合作],
  [#text(font: "Times New Roman", weight: "bold")[PPP]], [购买力平价],
  [#text(font: "Times New Roman", weight: "bold")[PRA]], [价格报告机构],
  [#text(font: "Times New Roman", weight: "bold")[PSA]], [变压吸附],
  [#text(font: "Times New Roman", weight: "bold")[PSC]], [产品分成合同],
  [#text(font: "Times New Roman", weight: "bold")[PTR]], [物理输电权],
  [#text(font: "Times New Roman", weight: "bold")[PV]], [太阳能光伏],
  [#text(font: "Times New Roman", weight: "bold")[PVT]], [压力、体积和温度],
  [#text(font: "Times New Roman", weight: "bold")[RAB]], [受监管资产基础模式],
  [#text(font: "Times New Roman", weight: "bold")[RBL]], [基于储量的贷款],
  [#text(font: "Times New Roman", weight: "bold")[RCS]], [受监管服务成本],
  [#text(font: "Times New Roman", weight: "bold")[RES]], [可再生能源],
  [#text(font: "Times New Roman", weight: "bold")[RGGI]], [区域温室气体倡议（RGGI）],
  [#text(font: "Times New Roman", weight: "bold")[RLDC]], [剩余负荷持续时间曲线],
  [#text(font: "Times New Roman", weight: "bold")[RMU]], [清除单位],
  [#text(font: "Times New Roman", weight: "bold")[RoR]], [径流式],
  [#text(font: "Times New Roman", weight: "bold")[ROW]], [通行权],
  [#text(font: "Times New Roman", weight: "bold")[RPS]], [可再生能源配额标准],
  [#text(font: "Times New Roman", weight: "bold")[RSP]], [受监管的社会与政治],
  [#text(font: "Times New Roman", weight: "bold")[RTO]], [区域输电运营商],
  [#text(font: "Times New Roman", weight: "bold")[rTPA]], [受监管第三方准入],
  [#text(font: "Times New Roman", weight: "bold")[RVP]], [雷德蒸气压],
  [#text(font: "Times New Roman", weight: "bold")[SAPP]], [南部非洲电力池（SAPP）],
  [#text(font: "Times New Roman", weight: "bold")[SCADA]], [数据采集与监控系统],
  [#text(font: "Times New Roman", weight: "bold")[SDG]], [可持续发展目标],
  [#text(font: "Times New Roman", weight: "bold")[SDG 7]], [可持续发展目标7],
  [#text(font: "Times New Roman", weight: "bold")[SEC]], [单位能耗],
  [#text(font: "Times New Roman", weight: "bold")[SECA]], [硫排放控制区],
  [#text(font: "Times New Roman", weight: "bold")[SEforALL]], [人人享有可持续能源（SEforALL）],
  [#text(font: "Times New Roman", weight: "bold")[SEM]], [单一电力市场],
  [#text(font: "Times New Roman", weight: "bold")[SMR]], [小型模块化反应堆],
  [#text(font: "Times New Roman", weight: "bold")[SMR]], [蒸汽甲烷重整],
  [#text(font: "Times New Roman", weight: "bold")[SO]], [系统运营商],
  [#text(font: "Times New Roman", weight: "bold")[SOC]], [荷电状态],
  [#text(font: "Times New Roman", weight: "bold")[SOEC]], [固体氧化物电解池],
  [#text(font: "Times New Roman", weight: "bold")[SOEL]], [固体氧化物电解],
  [#text(font: "Times New Roman", weight: "bold")[SPA]], [买卖协议],
  [#text(font: "Times New Roman", weight: "bold")[SPIMEX]], [圣彼得堡国际商品交易所（SPIMEX）],
  [#text(font: "Times New Roman", weight: "bold")[SPR]], [战略石油储备],
  [#text(font: "Times New Roman", weight: "bold")[SPV]], [特殊目的载体],
  [#text(font: "Times New Roman", weight: "bold")[SRMC]], [短期边际成本],
  [#text(font: "Times New Roman", weight: "bold")[SSA]], [撒哈拉以南非洲],
  [#text(font: "Times New Roman", weight: "bold")[T&D]], [输配电应用],
  [#text(font: "Times New Roman", weight: "bold")[TAN]], [总酸值],
  [#text(font: "Times New Roman", weight: "bold")[TBP]], [真沸点],
  [#text(font: "Times New Roman", weight: "bold")[TCO]], [总拥有成本],
  [#text(font: "Times New Roman", weight: "bold")[TFC]], [终端能源消费总量],
  [#text(font: "Times New Roman", weight: "bold")[TFDE]], [三燃料柴油电力],
  [#text(font: "Times New Roman", weight: "bold")[TO]], [输电运营商],
  [#text(font: "Times New Roman", weight: "bold")[TOP]], [照付不议],
  [#text(font: "Times New Roman", weight: "bold")[TPES]], [一次能源供应总量],
  [#text(font: "Times New Roman", weight: "bold")[TRL]], [技术成熟度],
  [#text(font: "Times New Roman", weight: "bold")[TSA]], [变温吸附],
  [#text(font: "Times New Roman", weight: "bold")[TSO]], [输电系统运营商],
  [#text(font: "Times New Roman", weight: "bold")[TTF]], [产权转让设施（TTF）],
  [#text(font: "Times New Roman", weight: "bold")[UEC]], [单位能耗],
  [#text(font: "Times New Roman", weight: "bold")[ULSD]], [超低硫柴油],
  [#text(font: "Times New Roman", weight: "bold")[UNFCCC]], [《联合国气候变化框架公约》（UNFCCC）],
  [#text(font: "Times New Roman", weight: "bold")[UPS]], [不间断电源],
  [#text(font: "Times New Roman", weight: "bold")[US]], [美国],
  [#text(font: "Times New Roman", weight: "bold")[USEC]], [美国东海岸],
  [#text(font: "Times New Roman", weight: "bold")[USG]], [美国墨西哥湾],
  [#text(font: "Times New Roman", weight: "bold")[V2G]], [车辆到电网],
  [#text(font: "Times New Roman", weight: "bold")[VALCOE]], [价值调整平准化度电成本],
  [#text(font: "Times New Roman", weight: "bold")[VC]], [风险投资],
  [#text(font: "Times New Roman", weight: "bold")[VGO]], [减压瓦斯油],
  [#text(font: "Times New Roman", weight: "bold")[VIOC]], [垂直一体化石油公司],
  [#text(font: "Times New Roman", weight: "bold")[VoLL]], [失负荷价值],
  [#text(font: "Times New Roman", weight: "bold")[VPP]], [虚拟电厂],
  [#text(font: "Times New Roman", weight: "bold")[VRB]], [钒氧化还原电池],
  [#text(font: "Times New Roman", weight: "bold")[WACC]], [加权平均资本成本],
  [#text(font: "Times New Roman", weight: "bold")[WAF]], [西非],
  [#text(font: "Times New Roman", weight: "bold")[WAPP]], [西非电力池（WAPP）],
  [#text(font: "Times New Roman", weight: "bold")[WCI]], [西部气候倡议（WCI）],
  [#text(font: "Times New Roman", weight: "bold")[WCS]], [西加拿大精选原油（WCS）],
  [#text(font: "Times New Roman", weight: "bold")[WEC]], [波浪能转换装置],
  [#text(font: "Times New Roman", weight: "bold")[WTI]], [西得克萨斯中质原油（WTI）],
  [#text(font: "Times New Roman", weight: "bold")[WTO]], [世界贸易组织（WTO）],
  [#text(font: "Times New Roman", weight: "bold")[WTP]], [支付意愿],
  [#text(font: "Times New Roman", weight: "bold")[WTS]], [西得克萨斯含硫原油（WTS）],
  [#text(font: "Times New Roman", weight: "bold")[XDF]], [低压低速双燃料],
  [#text(font: "Times New Roman", weight: "bold")[bcm]], [十亿立方米],
  [#text(font: "Times New Roman", weight: "bold")[bcma]], [十亿立方米\/年],
  [#text(font: "Times New Roman", weight: "bold")[BTU]], [英热单位],
  [#text(font: "Times New Roman", weight: "bold")[gCO2\/kWh]], [克二氧化碳当量\/千瓦时],
  [#text(font: "Times New Roman", weight: "bold")[Gt]], [十亿吨],
  [#text(font: "Times New Roman", weight: "bold")[Gtoe]], [十亿吨油当量],
  [#text(font: "Times New Roman", weight: "bold")[GWe]], [吉瓦电功率],
  [#text(font: "Times New Roman", weight: "bold")[GWh]], [吉瓦时],
  [#text(font: "Times New Roman", weight: "bold")[GWth]], [吉瓦热功率],
  [#text(font: "Times New Roman", weight: "bold")[kcal\/kg]], [千卡\/千克],
  [#text(font: "Times New Roman", weight: "bold")[kg\/min]], [千克\/分钟],
  [#text(font: "Times New Roman", weight: "bold")[kgH2\/h]], [千克氢\/小时],
  [#text(font: "Times New Roman", weight: "bold")[kW]], [千瓦],
  [#text(font: "Times New Roman", weight: "bold")[kWel]], [千瓦电功率],
  [#text(font: "Times New Roman", weight: "bold")[kWh]], [千瓦时],
  [#text(font: "Times New Roman", weight: "bold")[kWth]], [千瓦热功率],
  [#text(font: "Times New Roman", weight: "bold")[mmb\/d]], [百万桶\/日],
  [#text(font: "Times New Roman", weight: "bold")[MMBtu]], [百万英热单位],
  [#text(font: "Times New Roman", weight: "bold")[MMT]], [百万吨],
  [#text(font: "Times New Roman", weight: "bold")[Mt]], [百万吨],
  [#text(font: "Times New Roman", weight: "bold")[MT\/y]], [百万吨\/年],
  [#text(font: "Times New Roman", weight: "bold")[Mtoe]], [百万吨油当量],
  [#text(font: "Times New Roman", weight: "bold")[Mtpa]], [百万吨\/年],
  [#text(font: "Times New Roman", weight: "bold")[MW]], [兆瓦],
  [#text(font: "Times New Roman", weight: "bold")[MWe]], [兆瓦电功率],
  [#text(font: "Times New Roman", weight: "bold")[MWh]], [兆瓦时],
  [#text(font: "Times New Roman", weight: "bold")[MWhu]], [终端用户有用能兆瓦时],
  [#text(font: "Times New Roman", weight: "bold")[PJ]], [拍焦],
  [#text(font: "Times New Roman", weight: "bold")[tpa]], [吨\/年],
  [#text(font: "Times New Roman", weight: "bold")[TWh]], [太瓦时],
  [#text(font: "Times New Roman", weight: "bold")[USD\/kWh]], [美元\/千瓦时],
  [#text(font: "Times New Roman", weight: "bold")[\$\/boe]], [美元\/桶油当量],
  [#text(font: "Times New Roman", weight: "bold")[€\/kWel]], [欧元\/千瓦电功率],
  [#text(font: "Times New Roman", weight: "bold")[€\/kWP2L]], [欧元\/千瓦电转液],
  [#text(font: "Times New Roman", weight: "bold")[€\/MWh]], [欧元\/兆瓦时],
  [#text(font: "Times New Roman", weight: "bold")[€\/t]], [欧元\/吨],
  table.hline(stroke: 0.8pt),
)
]
#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[插图目录]
#block(above: 0.6em, below: 0.8em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
#set text(size: 8.7pt)
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 1.1　按主要成本类别划分的不同类型成本结构。（来源：由 Trident Energy 的 Eric Descourtieux 提供）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.1　天然气国际贸易（1970—2018年）。LNG出口总量与洲际管道贸易，包括挪威至欧洲其他地区。（来源：国际能源署）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.2　管道与压缩机站平均单位投资成本构成。（来源：根据ACER（2015））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.3　按难度系数计的管道建设成本指示性增量。（来源：根据CEER（2019）、Yamasaki（1980）及作者估计）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.4　天然气管道系统中的规模经济。绿点表示各个天然气管道项目。（来源：国际能源署（1994）和CEER（2019））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.5　天然气输送公司的运营支出
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.6　管道最优输送能力与管道内径关系的经验法则。（来源：根据 Brauer（2016））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.7　天然气价值链上的风险缓释。（来源：作者）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.8　费率结构简化示意图。（来源：作者）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.9　主要国际管道的单位投资成本与运输费率（2000–2020）。（来源：作者根据公开信息和行业估计）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.10　LNG价值链简图。（来源：作者）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.11　液化终端CAPEX构成。（来源：根据Songhurst（2018））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.12　按投产年份划分的液化生产线平均铭牌产能。（来源：根据ICIS LNG Edge）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.13　LNG液化项目的单位投资成本（2000—2024年）。（来源：作者根据Songhurst（2018）、公开信息及多家行业机构估计）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.14　液化厂运营支出构成。假设燃料气成本为5美元\/百万英热单位。（来源：根据Songhurst（2018））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.15　LNG项目结构——基本模式。（来源：作者）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.16　近期LNG合同签订动态。（来源：国际能源署（2019））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.17　全球LNG船队。（来源：根据GIIGNL（2020）和IGU（2020））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.18　在用推进系统的市场份额及相应燃料效率。（来源：根据ICIS LNG Edge和IGU（2018）整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.19　按合同签订年份划分的长期租船合同平均期限。（来源：根据Adede（2019）整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.20　DFDE船舶在主要运输路线上的LNG运输成本。（来源：根据ICIS LNG Edge整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.21　再气化装置单位投资成本（2013–2017年）。（来源：根据IGU（2013–18）整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 2.22　LNG与管道运输成本比较。（来源：作者）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 4.1　氢在能源系统中的潜在作用概述（Robinius et al. 2017b）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 4.2　氢来源的颜色编码
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 4.3　天然气制氢方法比较（Geres et al. 2019; ARENA 2019; Monolith Materials 2018; Parkinson et al. 2019; Sarsfield-Hall and Unger 2019; Eikaas 2019; Machhammer et al. 2016; Abánades et al. 2013）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 4.4　电解制氢方法比较（Wulf et al. 2018a; Brinner et al. 2018; Schmidt et al. 2017b; Saba et al. 2018; Glenk and Reichelstein 2019; Smolinka et al. 2018）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 4.5　制氢成本与强度（改编自文献：Parkinson et al. 2019; Heuser et al. 2019）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 4.6　储氢特性（Wulf et al. 2018a; FCH JU 2016; Brinner et al. 2018; Reuß et al. 2017; Hua et al. 2014; Acht 2013; Yang and Odgen 2007）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 4.7　氢气输送方式的特点（Wulf et al. 2018a; FCH JU 2016; Brinner et al. 2018; Reuß et al. 2017; Hua et al. 2014; Tractebel and Hinicio 2017; Krieg 2012）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 4.8　管道投资成本概览（Robinius et al. 2017a; Fernleitungsnetzbetreiber 2017; Krieg 2012; Cerniauskas et al. 2019a; Mischner et al. 2011）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 4.9　不同用户维度支付意愿的研究结果（Hackbarth and Madlener 2016；Tanaka et al. 2014；Hidrue et al. 2011；Hoen and Koetse 2014；Parsons et al. 2014；Jensen et al. 2013；Potoglou and Kanaroglou 2007）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 6.1　2019年按燃料划分的区域发电量（百分比）。BP《世界能源统计年鉴2020》
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 6.2　各区域煤炭产量（左）和消费量（右）（百万吨油当量）。BP《世界能源统计年鉴2020》
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 6.3　天然气发电在全球总发电量中的份额。BP《世界能源统计年鉴2020》
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 6.4　直接生物质混烧技术
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 6.5　并行生物质混烧技术
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 7.1　部分国家\/地区核电装机容量年龄结构。（来源：OECD-IEA \[2019\]）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 7.2　2018年美国各技术平准化度电成本。（来源：IEA，2018年美国各技术平准化度电成本，IEA，巴黎 https:\/\/www.iea.org\/data-and-statistics\/charts\/lcoe-by- technology-in-the-united-states-2018）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 7.3　生产与投资成本。（来源：OECD，SFEN）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 7.4　核能成本与风险降低驱动因素。（来源：作者根据OECD-NEA 2020整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 8.1　瑞士某径流式电站的发电曲线（日均发电量，兆瓦时）显示出年度和季节变化。（来源：作者根据 Axpo Holding AG 数据整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 8.2　瑞士水库周水位（百分比）展示了阿尔卑斯山水库式电站的季节性利用。（来源：作者根据瑞士联邦能源局数据（2019）整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 8.3　某抽水蓄能电站的月度抽水\/发电曲线（兆瓦时）。（来源：作者根据 Axpo Holding AG 数据整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 9.1　按地区划分的太阳能发电量（单位：TWh）。（作者自行整理，数据来自IRENA 2020）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 9.2　聚光太阳能发电技术。（来源：Qader and Stückrad 2016）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 9.3　太阳能光伏和CSP安装成本的变化。（作者自行整理，数据来自IRENA 2020）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 9.4　太阳能光伏和聚光太阳能热发电的容量系数。（作者自制，数据来自IRENA 2020）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 9.5　太阳能的地理潜力。（来源：Global Solar Energy Atlas 2019）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 10.1　各区域风电装机容量（陆上与海上合计）。（作者自行整理，数据来自IRENA 2020）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 10.2　全球风能潜力（以离地100米高度处的平均风速表示）。（来源：2019年全球风能图集）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 10.3　2010年至2018年陆上和海上风能的全球平均安装成本与容量系数。阴影区域表示各年份的5%至95%分位数。（作者自行整理，数据来自IRENA 2020）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 11.1　地热资源、应用与技术的简化方案
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 11.2　地热总装机容量（MW）。（来源：IRENA\_ Renewable\_Energy\_Statistics\_2021）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 11.3　2020年各地区占全球地热总装机容量的份额。（来源：IRENA\_Renewable\_Energy\_Statistics\_ 2021）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 11.4　2020年按国家划分的地热装机容量（MW）。（来源：IRENA\_Renewable\_Energy\_Statistics\_ 2021）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 11.5　2019年按国家划分的地热发电量（GWh）（来源：IRENA\_Renewable\_Energy\_Statistics\_2021）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 12.1　美国华盛顿州阿德默勒尔蒂湾和塞奎姆湾的潮流流速\[米\/秒\]。数据来自《美国潮流能发电潜力评估》（Haas et al. 2011）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 12.2　平准化度电成本的简化公式
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 12.3　美国公用事业综合资源规划（IRPs）中报告的潮汐发电、波浪发电和海上风电 LCOE（折算为2019年美元）。数据点部分透明，因此颜色较深的点表示不止一份 IRP 报告了所示数值的 LCOE。（Cooke et al. 2020）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 12.4　在 100 次模拟中，对于一个由柴油发电机、电池、太阳能光伏和潮汐能供电的微电网所服务的假设负荷，在不同停电时长下，通过增加额外的海洋可再生能源（MRE）而非光伏容量来满足 100% 正常运行时间，所导致的所需可再生能源容量、电池容量、发电机容量和燃料使用量的削减百分比。（Newman 2020）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 13.1　自然垄断。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 13.2　网络能源中的纵向一体化。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 13.3　示意性分时段容量预订。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 13.4　管网运营商容量分配的特征。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 14.1　按技术划分的固定式储能（公用事业规模）装机容量演变。（来源：作者根据 Tsiropoulos et al. 2018 整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 14.2　全球锂离子电池销量演变。（来源：作者根据 Tsiropoulos et al. 2018 整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 14.3　来自五个不同来源的投资成本构成。（来源：作者根据（IRENA 2017）整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 14.4　全球锂离子电池制造对原材料需求的预期增长。（来源：作者根据（Benchmark Mineral Intelligence 2018）整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 14.5　选自不同研究的锂离子电池LCOS平均值比较。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 14.6　固定式电池部署未来情景的比较。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 15.1　P2G供应链示例。（作者根据 (Götz et al. 2016) 整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 15.2　瑞典不同供热技术基于电价的边际成本。（来源：作者根据 (Rosenlund Soysal and Sandberg 2016) 整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 15.3　不同 P2X 技术在可变电力成本与运行小时数下的经济比较（2040 年估算值）。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.1　全球海上风电模拟容量系数平均值。（来源：IEA 2019a）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.2　太阳能光伏组件投资价格下降。（来源：Paula Mints 2019）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.3　给定月份陆上风电和太阳能光伏的示意性发电特性。（来源：合成数据，并非基于特定系统）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.4　按所选技术列示的峰值需求时容量可用性示意。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.5　剩余负荷持续时间曲线示例。(a) 1月份的逐时电力需求、太阳能光伏发电量（60 GW）与剩余负荷需求。(b) 负荷持续时间曲线，以及部署30、60和100 GW太阳能光伏时的剩余负荷持续时间曲线。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.6　加利福尼亚典型春季某日的逐时剩余需求。（来源：CAISO 2019）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.7　不可调度电源弃电示例。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.8　整合选项的范围。（来源：IEA 2018）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.9　2018年按技术分类的新项目模拟逐时出力变化范围。（来源：IEA 2019a）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.10　通过储能减少不可调度可再生能源和可调度电厂发电的弃电。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.11　通过需求侧管理减少不可调度可再生能源和可调度电厂发电的弃电。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.12　互联程度提高对选定地区风电逐时容量系数的影响，2014年。（来源：IEA 2016a）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.13　整合措施对剩余负荷持续时间曲线和价格的指示性影响。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 16.14　平准化度电成本（LCOE）与价值调整平准化度电成本（VALCOE）对比。（来源：IEA 2018）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 17.1　不同融资工具的风险与回报。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 17.2　合伙制“翻转”结构。（来源：作者根据Feldman and Schwabe \/ NREL 2018整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 17.3　发展中国家水电站的典型融资结构。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 17.4　上游石油和天然气——项目全生命周期中的不同资金来源。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 17.5　LNG融资结构——演变与创新。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 18.1　芝加哥商业交易所（CME）的WTI未平仓合约（OI）（合约数量，每份1000桶），表明石油交易随时间持续增长。数据来自CME。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 18.2　大石油公司对市场和价格的控制。作者、价格，BP《世界能源统计评论》。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 18.3　美国石油管理局国防区（PADDs）；本图展示了WTI基准形成的关键PADD 2和PADD 3区域。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 18.4　美国原油产量，EIA数据。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 18.5　即期布伦特与WTI及LLS对比（阿格斯现货评估数据）。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 18.6　实物BFOET或"布伦特一篮子"交易数量（船货，每船60万桶，包括所有BFOET品级；阿格斯数据）。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 18.7　北海Forties原油目的地随时间的变化。Argus数据。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 18.8　现货BFOE的MOC参与情况。来源：Platts。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 18.9　阿曼与迪拜价差。Platts的迪拜和DME阿曼数据（美元\/桶）。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 20.1　国内消费天然气定价机制的演变（IGU 2019）。GOG 气对气竞争，BIM 双边垄断，NET 净回值，RCS 受监管的服务成本，RSP 受监管的社会与政治价格，RBC 低于成本的受监管价格，NP 无价格，OPE 石油价格联动。来源：IGU 2019
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 20.2　定价机制的演变——全球消费量（IGU 2019），%。GOG 气对气竞争，BIM 双边垄断，NET 净回值，RCS 按服务成本监管，RSP 社会与政治监管，RBC 低于成本监管，NP 无价格，OPE 油价递增。来源：IGU 2019
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 20.3　管道与LNG贸易中定价机制的演变（IGU 2019）。GOG 气对气竞争，BIM 双边垄断，NET 净回值，RCS 按服务成本监管，RSP 社会与政治监管，RBC 低于成本监管，NP 无价格，OPE 油价递增。来源：IGU 2019
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.1　电力行业价值链。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.2　市场放松管制前后电力价值链结构示意图。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.3　边际价格、优序曲线与短期供需均衡概念示意图（由于需求随时间变化，图中显示了多条需求边际效益曲线）。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.4　长期投资均衡概念示意图。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.5　说明LMP概念的两节点简单示例。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.6　竞价区、节点及竞价区之间容量概念示意图。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.7　资金缺失问题示意图。（来源：作者受 The Brattle Group 启发整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.8　从长期到实时的交易时序。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.9　洲际交易所报告的批发电力和天然气选定价格枢纽。（来源：美国能源信息署）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.10　聚合曲线，奥地利，2020 年 6 月 2 日，19—20 时。（来源：作者根据 EPEX Spot 数据整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.11　火电厂的技术约束。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.12　“现货”交易流程。（来源：作者整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.13　连续日内市场的买卖价差和市场深度。（来源：作者根据 EPEX Spot 数据整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.14　2010—2018年德国连续日内交易量。（来源：作者根据 EPEX Spot 数据整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.15　日内市场交付提前时间（分钟，占年度交易量百分比）。（来源：作者根据 EPEX Spot 数据整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 22.16　加利福尼亚州独立系统运营商（California ISO）的鸭子形负荷曲线。（来源：CAL ISO）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 24.1　德国历史零售价格与批发市场价格。（来源：作者绘制，零售价格包含税收、附加费和各种费用。数据来自联邦统计局和欧洲能源交易所）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.1　世界工业能源消费（按能源载体分列），百万吨油当量。（来源：根据 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.2　世界终端能源需求中的能源密集型行业。（来源：根据 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.3　钢铁行业不同时期和工艺的单位能源消费量。（来源：根据 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.4　世界各区域工业能源消费，百万吨油当量。（来源：基于 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.5　工业能源强度与人均GDP的关系，2000年至2018年。（来源：基于 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.6　世界各运输方式交通运输能源消费，百万吨油当量。（来源：基于 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.7　世界交通运输石油消费（按产品分），百万吨油当量。（来源：基于 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.8　部分国家按车辆类型划分的公路运输，2018年。（来源：基于 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.9　世界船用燃料油，百万吨油当量。（来源：自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.10　各运输方式单位能耗，2018年。（来源：基于 www.enerdata.net、ODYSSEE 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.11　法国汽车比能耗，升\/100公里。（来源：基于 www.enerdata.net、ODYSSEE 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.12　分地区国内交通运输能源消费量，百万吨油当量。（来源：根据www.enerdata.net和GlobalStat自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.13　2000—2018年交通能源消费量与GDP对比。（来源：根据www.enerdata.net和GlobalStat自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.14　世界建筑能源消费量。（来源：根据www.enerdata.net和GlobalStat自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.15　部分国家按终端用途和人均划分的家庭能源消费量，2018年，千克油当量\/人。（来源：根据www.enerdata.net和EnerDemand自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.16　部分国家按终端用途和人均划分的服务业能源消费量，2018年，千克油当量\/人。（来源：根据www.enerdata.net和EnerDemand自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.17　每套住宅空间供暖的单位能耗，吨油当量\/套住宅。（来源：根据www.enerdata.net和ODYSSEE自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.18　住宅预算系数（%）。（来源：根据 www.enerdata.net、GlobalStat 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.19　按世界区域划分的建筑能源消费（Mtoe）。（来源：根据 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.20　世界各地的建筑人均能源消费。（来源：根据 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.21　世界各地的建筑人均电力消费。（来源：根据 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 26.22　% 电力在终端能源消费中的占比。（来源：根据 www.enerdata.net 自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 27.1　补贴类型的俄罗斯套娃示意图。（来源：作者根据 Gerasimchuk et al. 2012 自行绘制）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 27.2　生产国与进口国的能源消费补贴。（来源：作者）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 27.3　化石燃料消费补贴（FFCS）在不同燃料间的分布。（来源：IEA 2017，84）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 27.4　化石燃料消费补贴（FFCS）的地理分布。（来源：IEA 2018，112）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 27.5　按产品划分的能源补贴。（来源：IMF 2019，21）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 27.6　按产品和组成部分划分的能源补贴。（来源：IMF 2019，21）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 27.7　电力部门政策分类
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 28.1　2017年获得电力的人口比例。（来源：国际能源署等，《跟踪可持续发展目标7：2019年能源进展报告》。版权所有）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 28.2　2017年获得清洁烹饪燃料和技术的人口比例。（来源：国际能源署等，《跟踪可持续发展目标7：2019年能源进展报告》。版权所有）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 28.3　地理空间电气化模型的输出示例。（来源：Mentis et al. 2017）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 28.4　撒哈拉以南非洲国家电力公司：2014年供电成本与所收取现金比较（美元\/已计费千瓦时）。（来源：Kojima and Trimble 2016）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 28.5　撒哈拉以南非洲发电基础设施投资流。（来源：Eberhard et al. 2017a）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 28.6　若干发展预计将带来电力部门“跨越式”数字化转型。（来源：Mazzoni 2019）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 28.7　预计若干发展将推动清洁烹饪可及性实现“跨越式”数字化转型。（来源：Mazzoni 2019）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 29.1　德国按能源载体和部门划分的终端能源需求（2018年）。（来源：根据德国联邦能源部数据\[2020\]自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 29.2　德国交通部门按能源载体划分的终端能源需求（1990—2018年）。（来源：根据德国联邦能源部数据\[2020\]自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 29.3　可再生能源在电力和液体燃料中的份额（德国，2018年）。（来源：根据德国联邦能源部数据\[2020\]自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 29.4　德国按能源载体划分的家庭终端能源需求（1990—2018年）。（来源：根据德国联邦能源部数据\[2020\]自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 29.5　煤炭和天然气在美国发电结构中的份额（2008—2018年）。（来源：根据美国能源信息署（EIA）数据\[2020\]自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 29.6　按部门划分的电力终端消费及其在终端能源消费（TFC）中的占比（OECD国家，1973—2017年）。（来源：作者根据国际能源署（IEA）数据\[2019\]整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 29.7　乘用车中电力与氢能的效率比较。（来源：作者根据Frontier Economics \[2018\]整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 30.1　本章结构：数字化对能源的影响。（来源：AFRY管理咨询公司）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 30.2　能源行业中的数字技术。（来源：AFRY管理咨询公司）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 30.3　电力部门价值链各环节的数字化机遇。（来源：AFRY管理咨询公司）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 30.4　数字化将促进从线性能源系统向互联互通能源系统的转变。（来源：AFRY管理咨询公司）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 31.1　中国能源结构，1978年和2018年。（来源：根据BP数据自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 31.2　分部门能源需求，2000年和2017年。（来源：根据国家统计局数据自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 31.3　中国煤炭消费量与产量，百万吨油当量。（来源：根据《BP世界能源统计年鉴2019》自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 31.4　中国原油供应与需求，百万桶\/日。（来源：根据《BP世界能源统计年鉴2019》自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 31.5　中国天然气供应与需求，十亿立方米。（资料来源：作者根据《BP世界能源统计年鉴2019》自行整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.1　1990—2017年阿拉伯地区人口与人均GDP增长。（来源：世界银行（2019），《世界发展指标》。注：因数据不完整未列出：科威特、利比亚、卡塔尔、巴勒斯坦国、阿拉伯叙利亚共和国和也门）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.2　1990—2016年阿拉伯地区按国家划分的历史终端能源消费总量（ktoe）。（来源：国际能源署（IEA）（2019a），“世界能源平衡”，IEA《世界能源统计与平衡》（数据库））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.3　2014年世界各地区化石燃料能源消费（占一次能源供应总量的百分比）。（来源：世界银行（2018））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.4　阿拉伯国家的能源价格改革。（注：布伦特原油价格依据BP《世界能源统计年鉴2018》）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.5　阿拉伯地区国内平均电价（美分\/千瓦时\/月），2016年。（注：毛里塔尼亚数据不可得）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.6　2010年至2017年阿拉伯地区获得电力可及的人口进展（百万人及获得电力可及的人口比例）。（来源：联合国西亚经济社会委员会（2019d））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.7　2000—2017年阿拉伯地区电气化率（%）。（来源：联合国西亚经济社会委员会（2019d））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.8　2010年和2017年阿拉伯地区电力可及缺口人口数量。（来源：联合国西亚经济社会委员会（2019d））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.9　可再生能源占终端能源消费总量比重（%），2000—2016年。（资料来源：IEA（2018），《世界能源平衡》；联合国统计司《能源平衡》（2018））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.10　2016年阿拉伯地区各国可再生能源消费总量。（资料来源：IEA（2018），《世界能源平衡》；联合国统计司《能源平衡》（2018））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.11　2016年按燃料类型分列的阿拉伯地区可再生能源消费量。（资料来源：IEA（2018），《世界能源平衡》；联合国统计司《能源平衡》（2018））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.12　2016年按技术分列的可再生能源占终端能源消费总量（TFEC）的比重（不包括固体生物燃料）。（资料来源：IEA（2018），《世界能源平衡》；联合国统计司《能源平衡》（2018））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.13　世界各区域能源强度趋势，1990—2016年。（资料来源：IEA（2018），《世界能源平衡》；联合国统计司《能源平衡》（2018）；世界银行《世界发展指标》）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.14　1990年以来阿拉伯各次区域能源强度趋势。（资料来源：国际能源署2018；联合国统计司2018；世界银行2019b）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 33.15　海湾合作委员会国家的能源强度。（资料来源：IEA（2018）《世界能源平衡》；联合国统计司《能源平衡》（2018）；世界银行《世界发展指标》）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.1　2019年欧洲主要国家按来源划分的发电量份额。（来源：作者根据IEA数据整理，https:\/\/www.iea.org\/data-and-statistics?country=WORLD&fuel=Energy%20supply&indicator=ElecGenByFuel）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.2　2019年欧洲主要国家按来源划分的一次能源供应总量（TPES）份额。（来源：作者根据IEA数据整理，https:\/\/www.iea.org\/data-and-statistics?country=EU28&fuel=Energy%20supply&indicator=Total%20primary%20energy%20supply%20(TPES)%20by%20source。注：保加利亚、克罗地亚和罗马尼亚可获得的最新数据为2018年数据）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.3　1990年、2000年、2010年和2018年进口依存度（%）。（来源：作者根据EUROSTAT数据（nrg\_ind\_id）整理。注：欧盟28国（2013—2020年）；欧盟27国（2020年起））
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.4　部分欧洲国家和美国非商业用途无铅汽油和车用柴油的税收占比，2018年第四季度。（来源：作者根据IEA《能源价格与税收》（2019）整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.5　英国石油和天然气产量与消费量，1970—2019年。（来源：作者根据BP《能源统计评论》1965—2019年全部数据整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.6　挪威石油和天然气产量与消费量，1970—2019年。（来源：作者根据BP《能源统计评论》1965—2019年全部数据整理）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.7　英国按来源划分的一次能源供应总量（Mtoe）。（来源：IEA《世界能源平衡2019》，第152页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.8　英国按来源划分的发电量（TWh）。（来源：IEA《世界能源平衡2019》，第152页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.9　意大利按来源划分的一次能源供应总量（Mtoe）。（来源：IEA《世界能源平衡2019》，第98页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.10　意大利按来源划分的发电量（TWh）。（来源：IEA《世界能源平衡2019》，第98页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.11　法国按来源划分的一次能源供应总量（Mtoe）。（来源：IEA《世界能源平衡2019》，第77页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.12　法国按来源划分的发电量（TWh）。（来源：IEA《世界能源平衡2019》，第77页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.13　德国按来源划分的一次能源供应总量（Mtoe）。（来源：IEA《世界能源平衡 2019》，第 80 页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.14　德国按来源划分的发电量（TWh）。（来源：IEA《世界能源平衡 2019》，第 80 页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.15　2018 年下半年家庭每 100 kWh 平均电价（欧元）。（来源：EUROSTAT）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.16　波兰按来源划分的一次能源供应总量（Mtoe）。（来源：IEA《世界能源平衡 2019》，第 128 页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.17　波兰按来源划分的发电量（TWh）。（来源：IEA《世界能源平衡 2019》，第 128 页）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.18　2017 年欧盟 28 国按汇总部门划分的温室气体排放。（来源：EEA https:\/\/www.eea.europa.eu\/data-and-maps\/daviz\/ ghg-emissions-by-aggregated-sector-5\#tab-dashboard-02。注：交通包括国际航空和航运）
]
#block(above: 0.34em, below: 0.34em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
图 36.19　欧盟 2030 年温室气体排放目标与 2050 年碳中和目标。（来源：European Commission 2020c）
]
]
#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[表格目录]
#block(above: 0.6em, below: 0.8em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, spacing: 0.4em)
#set text(size: 8.9pt)
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 3.1　全球精炼产品消费量（百万吨）
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 6.1　世界十大火电厂
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 6.2　2019年世界天然气发电占总发电量的份额
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 6.3　2019年部分国家天然气发电占总发电量的份额
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 6.4　世界最大的燃油发电厂
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 6.5　中型发电项目的CAPEX范围
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 6.6　中型项目的OPEX范围
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 7.1　近期首台套第三代\/第三代改进型（Gen-III\/III+）项目的建设成本
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 8.1　按地区划分的水电装机容量（2016年）
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 11.1　按地区划分的地热装机容量
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 11.2　2020年按国家划分的地热装机容量
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 11.3　2019年按国家划分的地热发电量
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 13.1　拆分模式
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 14.1　不同电池技术的主要特点
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 15.1　主要电解技术及运行参数
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 15.2　P2X 技术经济比较的假设（2040 年）
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 16.1　非可调度技术
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 17.1　公司融资与项目融资的特征
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 17.2　沃尔尼海上风电场融资
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 17.3　绿地炼油厂融资的复杂性——朱拜勒的Satorp炼油厂（基于《石油经济学家》2010）
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 22.1　节点与分区市场模型主要特征汇总
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 22.2　美国和欧盟的合约示例
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 24.1　能源部门范式与竞争
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 27.1　能源补贴的分类体系
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 27.2　化石燃料消费补贴的影响
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 28.1　部分国家的接网费用与电力可及水平
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 28.2　在撒哈拉以南非洲运营的主要公司的即付即用太阳能家庭系统成本
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 33.1　2017年阿拉伯地区能源平衡
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 33.2　2017年阿拉伯地区已安装的可再生能源发电装机容量
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 34.1　2020年撒哈拉以南非洲石油产量与探明储量
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 34.2　2020年撒哈拉以南非洲天然气产量与探明储量
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 36.1　部分欧洲国家的主要社会经济和能源指标
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 36.2　2019年部分欧洲国家的总发电量和一次能源供应总量
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 36.3　一次能源进口的主要来源地，欧盟28国，2009—2019年（占欧盟28国以外进口的百分比）
]
#block(above: 0.28em, below: 0.28em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, hanging-indent: 1.6em, justify: true)
表 36.4　挪威和英国人口，1960—2018年（百万人）
]
]
#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[导论]
#par[能源的未来已占据国家与国际层面政治和经济辩论的中心舞台。在全球变暖担忧的推动下，我们已进入一个由政策而非单纯由市场驱动的能源转型阶段，能源由此从一个主要属于技术层面、偶尔涉及地缘政治的问题，转变为经济政策的重要议题和相互对立的利益集团之间的冲突领域。本书志在成为这样一本参考书：为希望积极参与这场辩论、需要对国际背景下能源经济学有基本了解的读者提供参考。本书全面概述了这一问题，旨在面向广泛的读者群，包括学者、能源行业从业者，以及研究生和对国际能源经济学复杂性感兴趣的普通读者。]
#par[能源格局变化频繁：有众多出版物监测整体能源环境或其各个细分领域的发展，并持续更新。我们的目标是以一本参考书补充这一丰富且通常非常专业的文献，帮助读者从经济分析而非仅仅技术分析的角度，理解各种替代方案所具有的优缺点、机遇与局限。经济学的视角与理解是必要的，因为技术为我们的能源挑战提供了多种替代解决方案（这当然令人安心），但并非所有方案成本相同，也未必带来相同的经济回报。此外，每种技术解决方案的成本\/回报特征往往并非其固有属性，而是取决于具体条件——地理、气象、人口和社会条件——以及能源系统其余部分的构成，即在并行的其他所有解决方案。]
#par[能源是一个复杂系统，各种能源在其中相互作用，彼此互补或相互矛盾，从而在最终消费者的可获得性和福祉方面产生结果，或至少对其中部分消费者如此。在一个国家\/地区\/经济体行之有效的做法，在另一个地方未必行得通。人们需要理解整个系统如何运作，即形成对能源与环境问题的整体性视野，才能根据具体情况确定可行且适宜的解决方案。]
#par[读者将在本卷中看到对各主要能源的特殊性、多种能源市场及其价格形成过程以及它们之间相互关系的专业而详尽的讨论。本卷还涵盖世界若干宏观区域，以突出不同地理和气象条件下情况的差异。]
#par[必须回顾一些重要事实，以说明本卷结构及其内容的依据。一次能源需求必须与终端用途相区分：前者包括原始能源，这些能源随后被转化为可用能源产品以满足终端用途。2019年，化石燃料占一次能源总量的84%：石油占33%，煤炭占27%，天然气占24%。过去三十年中，化石燃料在一次能源总量中的份额几乎没有变化。化石燃料通过精炼或其他化学转化过程被转化为可用的最终产品。或者，它们被用于发电。发电也是其余一次能源的主要利用方式：水电（占一次能源总量的6.5%）、可再生能源（5%）和核能（4.5%）。可再生能源的份额不断增长，核能的份额则在下降，因此这两种趋势大致相互抵消。]
#par[2019年，电力占终端用途的20%，其余部分由用于供热或交通的燃料占据。人们普遍预计，得益于更大的便利性和更高的效率，电力在终端用途中所占份额将会增加。预计电力将在交通、供热和工业等各个领域发挥越来越大的作用。然而，电力渗透率的提高必然是一个渐进过程，因此在未来几十年内，能源的未来不可能等同于电力的未来。]
#par[对一次能源的依赖程度在不同地区也存在很大差异。中东和北非地区几乎完全依赖石油和天然气，其他能源所占比例微乎其微。相比之下，亚太地区消费的能源中近50%由煤炭提供。水电贡献最高的地区是南美和中美洲（22%），而核能和可再生能源在欧洲最为重要（各占一次能源的10%）。因此，全球能源格局是由众多迥异板块拼成的马赛克，反映着不同的资源禀赋、机遇和政策。]
#par[我们知道，当前的能源系统必须演变——自蒸汽机发明和商业能源诞生以来，它一直在不断演变——但演变的速度必须加快，方向必须更加明确。在规划本手册时，我们力求在现状与未来预期之间取得平衡。因此，本书并未赋予“旧”能源与其实际贡献相称的关注度，但也并未忽视它们。这导致对煤炭的关注相对较少（人们普遍预计其重要性将迅速下降），而对未来数十年仍将在国际能源贸易中发挥重要作用的能源（石油和天然气）以及需求预计在未来显著增长的能源（电力和可再生能源）给予较多关注，同时也涉及目前重要性几乎不存在的能源，如氢能、地热或潮汐能和波浪能，但它们在未来也可能发挥越来越大的作用。]
#heading(level: 2, outlined: true, bookmarked: true)[能源生产与输配经济学]
#par[本书分为四个主要部分。第一部分探讨能源生产与输配经济学，并为所有主要能源分别设置章节。第1章探讨石油和天然气的勘探与生产，即碳氢化合物工业的上游部分。该章阐释勘探—生产项目的各个阶段，以突出成本结构以及各阶段相关风险的性质。该章还讨论了不同税收制度下的收益分成，并指出了这一资本密集型产业的盈利能力问题。]
#par[由于无法预先知道会发现石油还是天然气（或两者皆无），勘探必然是共同进行的。此外，在以石油为主的油气田中，天然气常与石油伴生；在以天然气为主的油气田中，液态烃也常与天然气共存；因此，石油和天然气的生产通常联合进行。然而，一旦被开采至地面，石油和天然气的路径便分道扬镳。石油的运输成本相对较低：石油易于进行长距离运输。因此，无需单独讨论石油运输。]
#par[相比之下，天然气运输成本高昂，并对该行业产生重要影响。天然气倾向于在产地附近利用，以降低运输成本。因此，天然气的渗透率，即天然气在能源供应总量中的份额，在不同国家和地区之间差异很大，这取决于当地是否有（或历史上曾有）天然气供应。这并不意味着天然气不进行长距离运输——事实上，这种情况日益频繁。然而，高昂的运输成本使得世界不同地区的天然气价格存在显著差异，这显然也影响其相对竞争力以及可能被用于哪些终端用途。天然气可以气态形式通过管道运输，也可以液化形式通过专用船舶（LNG运输船）运输。第2章重点讨论这些大型、往往耗资数十亿美元的基础设施项目的经济与商业层面，这些项目的特点是前期投资成本高，需要所有相关方之间复杂的风险分担机制。]
#par[天然气一旦运抵需求目的地，通常无需进一步处理：较重分子的分离在产地完成，运输的几乎完全是甲烷（CH4）。相比之下，石油必须经过精炼才能转化为可用产品，这取决于其多种用途各自所需的技术特性，例如内燃机中的燃料（汽油或柴油）、航空或航运燃料、供热，或润滑油的生产等等。精炼过程对进入炼油厂的原油质量、炼油厂的配置（即可用装置（工艺）的数量和质量）以及所需的产品结构都很敏感。第3章讨论炼油，阐释关键工艺及其成本和选址问题。历史上，大部分石油都在靠近最终市场的地方精炼，但这已不再必然如此，因为生产国正努力向下游延伸至炼油和石化领域，以获取比仅出口原油更多的附加值。欧洲需求减少而亚洲需求增加，已深刻改变了行业结构：欧洲的设施关闭，而中东和亚洲则发展起大型、先进的工厂。]
#par[第四章专门讨论氢能；从某种意义上说，它构成了碳氢化合物讨论与接下来一组章节所重点讨论的电力之间的桥梁。氢不是一次能源，因为它在自然界中并不以游离状态存在，需要消耗能源才能将其分离出来：因此，它是一种能源载体而非能源来源。目前，氢主要从碳氢化合物中生产，且未采用碳捕集与封存，因此是向大气排放二氧化碳的重要来源。它主要利用其化学性质应用于炼油和化学工业，而非作为能源载体使用。但未来预计将完全不同，因为氢可以储存，并能灵活地提供热能和电力，且不排放温室气体。如果利用碳捕集与封存从碳氢化合物中生产，它具有“使碳氢化合物脱碳”的潜力，从而允许在现有天然气管网存在的地方继续加以利用。氢还可以通过电解水制取，储存起来，并在另一时间重新转化为电力：因此，它是一种电力储存形式，对于促进不可调度可再生能源并入电网可能至关重要。]
#par[因此，我们接下来讨论电力行业。第五章专门讨论发电经济学：由于可用于发电的技术多种多样，这是一个复杂的主题。本章介绍了多种发电来源之间的主要经济差异，重点阐述了各自的比较优势和劣势。]
#par[第六章专门讨论化石燃料（煤炭、石油和天然气）发电，这些燃料构成了全球发电量的绝大部分（占总量的63%——其中煤炭占36%，天然气占23%，石油占3%）。本章涵盖各种发电生产技术及其关键经济特征，包括资本支出、运营支出、可调度性、灵活性、地理位置和预期使用寿命。]
#par[第七章专门讨论核能（占全球发电量的10%）。本章从核能经济学的基本原理入手，首先讨论核能运营成本，同时也讨论受监管和放松监管市场中的收入端。随后深入分析两个具体案例的经济性：现役核电站的长期运行和新建核电（涵盖成本下降潜力以及小型模块化反应堆案例）。本章最后回顾了旨在理解核能在未来脱碳电力系统中价值的新研究。]
#par[第八章专门讨论水电（占全球发电量的16%），水电是最古老的发电技术之一，也是世界上最大电站的能源来源。尽管新型可再生能源发电技术取得了迅猛崛起，水电仍承担着全球大部分可再生能源发电量。本章探讨水力发电的经济性及其优势和劣势。它描述了三种水力发电类型（径流式、水库蓄水式和抽水蓄能式）的特征，并展望了水电在现代能源系统中的未来作用。]
#par[接下来的两章讨论太阳能和风能（二者合计占全球发电量的10%）。太阳能（第九章）在全球能源需求中所占份额不断扩大。作为一种可再生能源，它将在电力供应脱碳中发挥重要作用。本章从经济视角对太阳能行业进行了概述。它描述了光伏发电和聚光太阳能发电的技术特征，并解释了这些特征如何影响太阳能的经济竞争力。风能也在电力供应脱碳中发挥重要作用（第十章）。本章概述了风能经济学，并重点介绍了风能行业的全球趋势。它描述了陆上风电和海上风电的技术特征，并解释了这些特征如何影响该技术的经济竞争力。在这两章中，作者都阐述了太阳能和风能作为间歇性能源如何并入电力系统，还讨论了可再生能源支持机制如何促进太阳能和风能的部署。]
#par[其余两章分别讨论地热能（第十一章）以及潮汐能和波浪能（第十二章）。这两种可再生能源发电目前所占份额非常有限，但被认为具有可观潜力（尤其是地热能）。地热能正成为最可靠的可再生能源之一，并因其持续可用性和可持续性，相对于常规能源和非可再生能源日益受到重视。地热能不仅是一种清洁、可再生且平准化度电成本较低的能源，地热储层还具有巨大的发电潜力，因此可能成为满足基荷需求的地方电网系统的支柱。]
#par[上述一组章节讨论的是发电经济学，但发电经济学不能与输电和配电经济学割裂开来考虑，尤其是考虑到电网的特性要求在任何时刻都必须即时匹配需求与供给。以下各章从不同角度探讨这些问题。]
#par[第十三章探讨能源网络（包括电力和天然气）的经济学，也包括从监管角度的考察，即电力和天然气行业如何以竞争方式组织起来，以及这带来了哪些挑战。本章描述了能源网络的物理属性和经济属性，重点分析其垄断性质以及对电力和天然气系统的影响。接着，本章回顾了竞争性能源市场中能源网络的处理方式、网络接入如何运作，以及为确保高效的经济结果和所有市场参与者受到公平对待而建立了哪些安排。最后，本章解释了能源网络接入如何收费，以及网络用户如何在网络内部交换能源。]
#par[第十四章讨论能源储存的挑战与机遇，特别聚焦于储电电池的经济学。储能技术包括多种解决方案，已被用于不同的电网服务，包括频率控制、负荷跟踪和不间断电源。接下来，第十五章介绍了部门耦合的主要特征，这种耦合通常被称为电转X（P2X），其中“X”可代表各种应用，如气体（G）、热（H）、车辆（V）或其他。这些技术的共同特点是通过将电力转化为其他能源载体，与其他能源网络或部门融合，从而为电网提供额外的灵活性。]
#par[鉴于前面章节的讨论，第十六章探讨不可调度可再生能源（即太阳能和风能，其可用性无法由生产者控制）并入电网的问题。在部署水平较低时，这些技术通常不会带来重大问题，但要使它们在各自电力系统中的发电份额达到较高水平，就需要采取多项措施将其纳入整体电力结构。本章回顾了各种可能的方法，并讨论了在保持电网稳定和避免反复停电的同时，实现不可调度可再生能源高渗透率所面临的挑战。]
#par[第一部分最后一章（第十七章）专门讨论能源投资融资，这与每种能源的经济学密切相关。能源项目在规模、风险和潜在回报方面可能差异巨大。因此，需要采用不同的融资模式，以优化不同类型项目的融资。此外，要成功为项目融资，还必须调动不同类别的投资者，从低风险到极高风险不等。在维持世界经济发展所需的大规模投资背景下，本章回顾了能源项目融资的关键步骤，从项目可行性分析到融资工具和结构的选择。作者通过可再生能源和常规能源的案例研究，强调能源来源和具体项目的其他特征如何影响并塑造其融资方式，最后提请注意所有能源领域正在发生的创新。]
#heading(level: 2, outlined: true, bookmarked: true)[能源交易与价格发现经济学]
#par[本手册第二部分专门讨论能源交易与价格发现经济学。能源市场、其组织方式以及价格发现过程必然反映技术特征（供需弹性、运输\/输送的便利性、储存与跨期套利的潜力、一种能源来源\/形式替代另一种能源来源\/形式的潜力）。在此基础上，建立了组织结构和合同结构，这些结构进而塑造价格发现过程并最终决定市场价格。]
#par[石油迄今是世界上国际贸易最广泛的大宗商品。尽管2010年代后半期油价下跌，仅原油一项仍在国际贸易中占据相当大份额，而随着2021年以来油价上涨，其比重进一步上升。原油价格是衡量全球经济状况的常用指标。但全球石油市场的组织方式非常特殊，因为品质差异对各类原油的价格具有重大影响，而且交易以数量有限的实物基准原油为参照进行，这些基准原油的可得性和品质也随时间演变（第十八章）。此外，贸易交付物流——无论是海运船运还是陆运管道——也深刻影响实物原油交易的运行。时间维度反映了组织航运所需的延误或运输时间，它催生了对套期保值工具的需求，进而推动了期货（或称“纸桶”）市场的建立；该市场已发展得极为庞大，并成为主要的价格发现场所，多个辅助市场将不同合约联系起来，导致高度金融化。所有这些都意味着，石油价格并不像本地市场上的土豆价格那样简单直白：必须理解其复杂的结构和相互关系，才能准确解读油价的每日波动。]
#par[石油产品价格在第十九章讨论。这些价格显然不仅反映原油的基础价格，还受到各产品生产和使用特殊性的影响，同时应牢记它们都是炼油厂的联产品；炼油厂的加工配置可能差异很大（如第三章所述），但短期内无法改变，从而导致任一时刻个别产品的供需均衡出现失衡。本章解释了一桶原油中混合了哪些碳氢化合物，以及炼油过程如何对混合物进行分离、处理和改质，以提取所需的可用产品。它考察了原油整体性质及其对原油处理和运输的意义。本章界定了不同类型的炼油工艺，从初馏到重整，直至裂化和焦化。它还描述了炼油所得的各种产品以及每种产品的用途。]
#par[国际天然气的定价（第二十章讨论）随时间发生了根本性演变：从主要按照各长期合同特有的定制公式与原油或石油产品挂钩，转向日益依赖气对气竞争，并出现了既交易实物分子也交易金融产品的天然气交易中心。本章解释了天然气供应商传统上为何维护与油价挂钩的长期合同，并分析了历史合同的主要特点。关于石油指数化的旧共识曾是国际天然气贸易十年间的支柱，但已在若干地区受到削弱。除欧洲和北美外，亚洲也在逐步提高交易中心指数化的比例，尽管在建立自身交易中心方面仍落后于人。本章的结论是，尽管灵活的液化天然气带来的全球化效应正使天然气价格进一步趋同，但天然气价格仍具有区域性。]
#par[专门讨论国际煤炭贸易的一章（第二十一章）从全球和区域层面介绍了煤炭生产、消费和贸易。鉴于中国在煤炭市场中的主导地位，本章较为详细地描述了中国煤炭供应链的地理分布。文中解释了一些地质学和采矿学概念，以帮助更好理解不同的煤炭品质和品级，而这些在煤炭贸易和定价中比其他化石燃料发挥着更重要的作用。本章从历史视角考察国际煤炭市场的演变，以描述当前这个非常活跃、流动性强且品质种类日益丰富的市场。]
#par[电力交易（第二十二章）受制于持续平衡电网的需要，这意味着批发电价几乎持续不断地变化，以反映供需平衡的变化。因此，在竞争性市场中，电力以越来越短的时段进行交易（例如每15分钟进行一次新的拍卖，但在某些市场是每5分钟一次），同时也开展日前交易。在描述批发电力市场的运行机制并重点介绍衍生品市场和现货市场之后，作者不仅分析了交易场所、交易产品、规则和流程等主要特征，还分析了可以观察到的一些关键趋势。展望未来，随着市场架构和监管框架不断演变，以在保持有效投资激励和供应安全的同时实现雄心勃勃的气候目标，世界各地的电力系统正在经历初现端倪但意义深远的变革。]
#par[随着对气候变化的日益关注，并基于这样一种信念：气候变化源于与温室气体排放负外部性相关的市场失灵（排放者通常无需为此付费），各国纷纷出台政策以纠正这一问题，并对排放者征收货币费用。这既可以通过征收碳税（即对每吨二氧化碳排放或其等价物设定固定价格）来实现，也可以通过建立排放配额市场来实现。第23章探讨碳定价的概念，特别聚焦于通过排放交易体系（ETS）进行的碳交易。分析首先概述限额与交易制度的主要设计选项，并以欧盟（EU）ETS的经验作为此类体系如何运作的现实世界范例。文中深入考察了欧盟ETS的历史，阐释该体系的主要挑战与益处，以及可以从这一全球最大ETS中吸取哪些经验教训。以欧洲经验为基准，还分析了其他主要ETS市场，突出了不同体系互联互通的潜力，以及《巴黎协定》第六条下国际合作机制的前景。]
#par[第二部分最后一章（第24章）专门讨论纵向一体化产业结构的分拆过程，目的在于增强竞争性市场关系，以取代一个或少数参与者的市场支配地位。能源市场重组与自由化产生了喜忧参半的结果。批发市场设计与竞争已经成熟，而零售竞争却停滞不前。本章借助全球案例，讨论促成能源市场分拆成功与失败的原因。并从监管视角探讨能源市场的新趋势与新政策，包括积极投资者参与、技术创新以及可再生能源的增长。]
#heading(level: 2, outlined: true, bookmarked: true)[全球能源趋势]
#par[本手册第三部分讨论若干全球能源趋势或横向议题，它们将在未来数十年塑造能源格局中发挥关键作用。]
#par[第25章试图厘清经济状况与能源转型之间多重相互对立的作用关系。不言而喻，由这些多重对立作用相互平衡所产生的净效应极难甚至不可能预测。这在很大程度上取决于面临脱碳需求的经济体的具体特征，尤其是其当前能源体系、能源需求增长率、可用能源资源以及脱碳机遇。所有这些参数因国而异，差异极大。它还在很大程度上取决于所选择的特定转型路径，尤其是转型的预期速度。本章特别强调将资源从消费转向投资的必要性，以及随之而来的资本产出比上升，这也会对收入分配产生影响。]
#par[第26章讨论能源需求的驱动因素，这是经济与能源关系的一个侧面（另一面则是能源可获得性如何支撑收入创造）。本章回顾能源的所有终端用途，并讨论在多大程度上可以预期收入可得性或经济增长与能源需求之间的关系会如何演变。我们知道能源需求增长慢于GDP，但连接两者的参数能在多大程度上降低？是否可能有一天转为负值，即收入增加而能源需求下降？]
#par[第27章讨论能源补贴，这类补贴在OECD和非OECD国家都普遍存在，且涵盖所有能源类型。政府常常为引入和维持各种能源补贴提出崇高而合理的理由，但能源补贴政策的现实几乎总是比所陈述的理由更为复杂。各国政府试图通过同时实施多种类型的能源补贴来平衡能源三难困境。这导致了贯穿能源生产与消费的普遍补贴所构成的复杂政治经济学。即使某些政策优先事项明显改变，当强大的既得利益集团对政府决策施加影响时，逐步取消现有补贴在政治上仍可能颇具挑战。本章深入探讨化石燃料消费与生产补贴以及可再生电力补贴的类型、规模、目标和政治。]
#par[一个密切相关的问题是能源获取，第28章对此进行了讨论。提供可负担的现代能源服务是消除贫困和减少不平等的关键要求。这正是联合国将实现普遍获得可负担、可靠、可持续和现代能源纳入其《2030年可持续发展议程》核心的可持续发展目标之中的原因。数亿人——尤其是在撒哈拉以南非洲——仍然无法获得用于烹饪（全球29亿人）或电力（8.4亿人）的现代能源，在这种条件下他们还能达到多高的收入水平？能源转型实现普遍能源获取这一战略目标至关重要。]
#par[第三部分剩余的两章讨论技术进步。第29章探讨可能对能源格局产生颠覆性影响的新兴技术。颠覆是指彻底改变某个行业传统运作方式的行动，例如引入新技术或新标准。转型越短，该事件就被认为越具颠覆性。历史表明，由于新技术扩散过程相对缓慢，能源行业中的突然颠覆非常罕见；尽管如此，本章认为某种颠覆是可能的，尤其是与乘用车电气化以及电力在终端用途中渗透率提高相关。]
#par[数字化（第30章）是另一个可能的颠覆来源。以往的能源转型在很大程度上由新能源的开发所驱动。相比之下，数字化除了降低常规能源和可再生能源供应的成本外，还具有变革性，因为它让需求侧发挥作用，促进向更加一体化、高度灵活且以客户为中心的能源体系转变，最终将释放我们社会的深度脱碳潜力。这种转变伴随着风险：网络安全攻击危险增加、隐私受到威胁（尤其是在非民主政治体制中）、能源使用增加以及现有商业关系遭到破坏。]
#heading(level: 2, outlined: true, bookmarked: true)[能源与经济：各大洲视角]
#par[本手册最后一部分（第四部分）包含六章，专门讨论能源格局中各大洲之间的重大差异与视角，这些差异和视角深刻影响着能源转型的形态——这证明有必要使用复数的“转型”，而不是假设一种适用于全世界的统一转型模式。]
#par[一次能源资源的可获得性存在显著差异：一些地区\/国家煤炭或碳氢化合物资源特别丰富，而另一些地区则具备水电大规模扩张的有利条件，或拥有特别适合风能或太阳能的气象特征。这些差异不容忽视，一方面决定了现有全球能源结构中的既得利益，另一方面也鼓励对创新解决方案的开发利用。]
#par[历史当然发挥着巨大作用：能源结构具有巨大的惯性，过去的决策会在很长时期内影响结果。某些能源形式，如水力发电或核能，有着漫长的历史，或深受政治和军事考量的影响。]
#par[自第二次世界大战结束以来，各大洲之间的收入水平差距一直在缩小，但仍然非常巨大。印度次大陆或撒哈拉以南非洲的人均能源消费仍比发达工业化国家低一个数量级。我们已经提到实现普遍能源获取的重要性，但仅获得能源本身并不足够。如果不缩小人均能源可获得性方面的差距，就不可能弥合仍然巨大的收入鸿沟。人口能源贫困的国家，其优先事项不可能与那些几个世纪以来一直是温室气体主要消费国和排放国的国家相同。]
#par[我们并未试图提供一部详尽无遗的能源地理学，而是选择若干关键案例。我们从中国开始（第31章），原因很简单：中国今天是最大的温室气体排放源，也是能源生产和需求绝对增长最快的国家。尽管国内煤炭、石油和天然气资源丰富，中国已成为石油和天然气的关键进口国，使其面临与进口依赖相关的脆弱性。在中国经济扩张的过程中，其能源政策一直致力于确保以可负担的价格向终端用户提供充足供应，倾向于运用行政措施而非市场机制来调节供需。然而，随着中国经济结构从重工业转向消费性服务业，其能源需求和选择正在发生变化，市场的作用也在扩大。中国能源选择的负面环境影响如今已成为社会关切，同时也是一种产业机遇。]
#par[俄罗斯（第32章）值得关注，不仅因为它是最大的天然气出口国以及三大石油生产国之一（与美国和沙特阿拉伯并列）。俄罗斯一次能源消费和二氧化碳排放均居世界第四，奉行“一切照旧”战略并依赖化石燃料。能源部门脱碳尚未提上议程：利益相关方普遍对全球气候变化问题持怀疑态度。GDP能源强度仍然很高，这得益于相对较低的能源价格和高昂的资本成本。太阳能和风能在能源平衡中的份额微不足道，预计到2040年不会超过1%。俄罗斯未来几年面临的挑战是为其能源部门发展制定新战略，该部门正进入高度动荡区——即使没有气候变化议程的影响——原因在于新冠疫情、全球竞争加剧、技术孤立加深、财政约束，以及自2022年2月以来因入侵乌克兰而遭受的排斥。]
#par[中东和北非（第33章）是碳氢化合物资源最丰富的地区，但这些资源在各国之间分布极不均衡。因此，该地区在机遇和前景方面呈现出巨大的多样性。然而，大多数国家仍然异常依赖化石燃料，清洁能源替代品的作用极为有限；同时该地区在能效方面也落后于其他地区。在阿拉伯最不发达国家（LDCs），能源获取仍不完整，严重阻碍了社会经济进步。]
#par[撒哈拉以南非洲（第34章）体现了一种悖论。尽管该地区能源资源丰富，长期以来吸引着石油和天然气行业，但其大多数人口缺乏能源获取，尤其是电力，这阻碍了他们的经济和社会发展。几十年来，来自政府以及国际发展机构和经济行为体的主流话语一直认为，开发其能源资源将通过赋予各国实施发展战略的财政手段来推动非洲大陆的经济增长。不幸的是，现实似乎黯淡得多，因为撒哈拉以南非洲大多数能源生产国在经济发展方面似乎表现不佳，饱受所谓“资源诅咒”的困扰。尼日利亚——非洲大陆主要的石油生产国——为这一状况提供了生动的例证。然而，最近出现了一种新方法，侧重于发展民众的能源获取。因此，整个非洲大陆都实施了新的举措，以促进当地居民的能源获取。这种获取终于被确认为经济发展的关键驱动力。]
#par[最后两章分别讨论北美（第35章）和欧洲（第36章）。北美的特点是人均能源消费水平是欧洲或日本的两倍；因此，能效问题极为重要。美国和加拿大的高能源消费率对实现气候政策目标构成挑战，同时公众压力加大，并寻求化石燃料替代品。墨西哥将更侧重于经济发展和能源获取。美国将继续强调能源创新，由公共研发投资和商业应用中的私人资本共同驱动。]
#par[最后，欧洲倾向于占据脱碳和能源转型的道德高地，但并非没有矛盾，且结果与预期并不完全一致。公众舆论发挥着主要作用，且方向相互矛盾，绿色政治支持和民粹主义政治支持同时上升，导致各国犹豫不决、优先事项分歧。至少在欧洲联盟内部，逐渐就许多重要方面形成共识，尽管在议程中的关键项目上分歧依然非常强烈，例如核能、碳捕集与封存以及天然气的未来作用。欧盟确立了基于三大支柱（供应安全、竞争力和可持续性）的能源政策框架，目标是应对三个不同的优先事项：竞争力（可负担的价格）、安全（能源供应）和可持续性（清洁能源）。这三大支柱似乎追求相互矛盾的目标，尤其是在短期内，但被认为在长期内趋于一致。本章旨在分析这些不同目标如何成为欧洲能源政策与经济学的关键驱动力。为说明这一点，作者还提出了五个案例研究：英国、意大利、法国、德国和波兰。最后，本章介绍了“欧洲绿色协议”，其最终目标是到2050年实现碳中和。本章分析气候中和目标如何要求欧盟经济进行实质性转型，而这伴随着一些内部和外部的摩擦。]
#heading(level: 2, outlined: true, bookmarked: true)[结语]
#par[本书是来自不同机构、具有不同背景和视角的众多作者合作的成果。我们并未试图消除意见和结论上的分歧，因为能源的未来对多种解决方案持开放态度，读者应当接触所有观点。]
#par[正如本导言开头所述，我们拥有多种可替代的技术方案，能够为未来提供充足且价格可负担的能源。由于结构性差异以及优先事项和政策的不同，最终占主导地位的具体能源组合很可能因国家和区域而异。无论如何，理性决策的基础在于充分认识和理解技术与经济方面的机遇和制约因素。能源是若干领域之一，在这些领域中，“专家”、政治人物与广大公众之间的关系有时颇为棘手。]
#par[本手册凝聚了各位编者毕生亲身实践的成果，他们曾任职于能源行业、国际组织、政府部门以及学术界。我们希望本手册能为改善能源专业人士、政治人物、学者和学生以及广大公众获取相关信息的途径略尽绵薄之力，从而促进制定更健全的能源政策。]
#par[曼弗雷德·哈夫纳]
#par[贾科莫·卢恰尼]
