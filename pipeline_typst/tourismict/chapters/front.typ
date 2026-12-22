// ============================================================
//  前置部分：前言、组织机构
// ============================================================

#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[前言]

第 30 届国际电子旅游年会 ENTER23\@约翰内斯堡聚焦信息与通信技术（ICT）在旅行与旅游中的应用，展示最新研究成果、创新系统与业界案例。会议由国际信息技术与旅游联合会（IFITT）与 Seeza Network 联合组织，于 2023 年 1 月 18—20 日以线下形式举行，主题为“电子旅游的包容力量：连接文化、技术与可持续性”。

ENTER23\@约翰内斯堡研究分会共收到 66 篇全文与短文投稿，涵盖 ICT 与旅游领域的多个方向。每篇投稿均经过严格的双盲评审。最终，17 篇全文论文与 24 篇短文获录用并在会议上宣读，收录于本论文集。为促进旅游技术研究的全球传播，在 IFITT 及其会员的支持下，本论文集以开放获取方式出版。

本卷论文在保持广泛选题的同时，从以下方面推进了 ICT 与旅游的现有知识体系：社交媒体与用户生成内容；技术（包括人工智能驱动的技术）；目的地管理与创新研究等。此外，社区成员还提出了三个专题研究分会场：旅游市场的大数据分析与预测；酒店业中的元宇宙；第四次工业革命（4IR）在旅游与酒店业中的可持续解决方案。我们希望本论文集能够成为了解 ICT 与旅游研究前沿的有价值资料。

我们衷心感谢 ENTER23\@约翰内斯堡科学委员会全体成员投入的大量时间与精力，他们帮助确保了研究论文的高质量。我们也感谢参与额外评审、协助遴选最佳论文奖候选人的专家小组。此外，我们感谢 ENTER23\@约翰内斯堡会议主席 Dandison Ukpabi 与 Katarzyna Minor，会议组织团队的其他成员——Seeza Network 的 Septi M. Bukula 与 Asanda Bukula，IFITT 主席 Juho Pesonen，以及 IFITT 理事会在研究分会管理过程中给予的支持。最后，我们感谢所有作者愿意在 ENTER23\@约翰内斯堡展示其最新研究——没有他们的努力，本次会议无从举办。

#v(0.4em)
#align(right)[
  #set par(first-line-indent: 0pt)
  贝尔塔·费雷尔-罗塞尔（Berta Ferrer-Rosell）\
  大卫·马西莫（David Massimo）\
  卡特琳娜·贝雷齐娜（Katerina Berezina）
]

#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[组织机构]

#heading(level: 3, numbering: none, outlined: true, bookmarked: true)[科学委员会]

#let sc = (
  ("Marina Abad", "西班牙德乌斯托大学"),
  ("Alisha Ali", "英国谢菲尔德哈勒姆大学"),
  ("Aurkene Alzua-Sorzabal", "西班牙德乌斯托大学"),
  ("Marina Andric", "意大利博尔扎诺自由大学"),
  ("Mark Ashton", "英国萨里大学"),
  ("Norman Au", "香港理工大学"),
  ("Rodolfo Baggio", "意大利博科尼大学"),
  ("Matthias Braunhofer", "德国微软公司"),
  ("Claudia Brözel", "德国可持续发展应用科学大学"),
  ("Dimitrios Buhalis", "英国伯恩茅斯大学"),
  ("Jacques Bulchand-Gidumal", "西班牙大加那利岛拉斯帕尔马斯大学"),
  ("Lorenzo Cantoni", "瑞士意大利语区大学（USI）"),
  ("Federica Cena", "意大利都灵大学"),
  ("Namho Chung", "韩国庆熙大学"),
  ("Cynthia Corrêa", "巴西圣保罗大学"),
  ("Giacomo Del Chiappa", "意大利萨萨里大学"),
  ("Amra Delić", "波黑萨拉热窝大学"),
  ("Anneli Douglas", "南非比勒陀利亚大学"),
  ("Matthias Fuchs", "瑞典中瑞典大学"),
  ("Damianos Gavalas", "希腊爱琴海大学"),
  ("Robert Goecke", "德国慕尼黑应用科学大学"),
  ("Maria Rosario González", "西班牙塞维利亚大学"),
  ("Leanne Grobbelaar", "南非茨瓦内理工大学"),
  ("Vincent Grèzes", "瑞士西部应用科学大学"),
  ("Xinxin Guo", "芬兰东芬兰大学"),
  ("Juyeon Ham", "中国北京理工大学"),
  ("Noor Hazarina Hashim", "马来西亚理工大学"),
  ("Jesus Herrero", "西班牙特克纳利亚技术研究中心"),
  ("Sunyoung Hlee", "中国北京理工大学"),
  ("Joseph William Hood", "南非茨瓦内理工大学"),
  ("Wolfram Höpken", "德国（独立专家）"),
  ("Dietmar Jannach", "奥地利克拉根福大学"),
  ("Yoo Ri Kim", "英国萨里大学"),
  ("Taekyung Kim", "韩国光云大学"),
  ("Stefan Klein", "德国明斯特大学"),
  ("Chulmo Koo", "韩国庆熙大学"),
  ("Jan Krasnodebski", "瑞士亿客行（Expedia）"),
  ("Rob Law", "中国澳门大学"),
  ("Seul Ki Lee", "韩国世宗大学"),
  ("Hyunae Lee", "韩国庆熙大学"),
  ("Daniel Leung", "香港理工大学"),
  ("Rosanna Leung", "台湾蒂米卡尔咨询公司"),
  ("Maria Lexhagen", "瑞典中瑞典大学"),
  ("Gang Li", "澳大利亚迪肯大学"),
  ("Andreas Liebrich", "瑞士卢塞恩应用科学与艺术大学经济学院"),
  ("Anyu Liu", "香港理工大学"),
  ("Bernd Ludwig", "德国雷根斯堡大学"),
  ("Rekha Maniram", "南非茨瓦内理工大学"),
  ("Estela Marine-Roig", "西班牙莱里达大学"),
  ("Eva Martin-Fuentes", "西班牙莱里达大学"),
  ("Hisashi Masuda", "日本京都大学"),
  ("Christian Maurer", "奥地利克雷姆斯 IMC 应用科学大学"),
  ("Luiz Mendes-Filho", "巴西南里奥格兰德联邦大学"),
  ("Elina Michopoulou", "英国德比大学"),
  ("Valeria Minghetti", "意大利威尼斯卡福斯卡里大学 CISET 研究中心"),
  ("Jean-Claude Morand", "法国 CYBERSTRAT 咨询公司"),
  ("Antonio Moreno", "西班牙罗维拉-维尔吉利大学"),
  ("Jamie Murphy", "芬兰东芬兰大学"),
  ("Rosa Naude-Potgieter", "南非茨瓦内理工大学"),
  ("Julia Neidhardt", "奥地利维也纳工业大学"),
  ("Stefan Neubig", "德国慕尼黑工业大学"),
  ("Barbara Neuhofer", "奥地利萨尔茨堡应用科学大学"),
  ("Lyndon Nixon", "奥地利维也纳 MODUL 大学"),
  ("Elena Not", "意大利布鲁诺·凯斯勒基金会"),
  ("Siyabulela Nyikana", "南非约翰内斯堡大学"),
  ("Peter O’Connor", "澳大利亚南澳大学"),
  ("Linda Osti", "意大利博尔扎诺自由大学"),
  ("Sangwon Park", "韩国庆熙大学"),
  ("Juho Pesonen", "芬兰东芬兰大学"),
  ("Ilona Pezenka", "奥地利维也纳经济管理应用科学大学（FHWien der WKW）"),
  ("Francesco Ricci", "意大利博尔扎诺自由大学"),
  ("Laurens Rook", "荷兰代尔夫特理工大学"),
  ("Roland Schegg", "瑞士瓦莱州应用科学大学（HES-SO Valais）"),
  ("Seunghun Shin", "香港理工大学"),
  ("Portia Pearl Siyanda Sifolo", "南非茨瓦内理工大学"),
  ("Marianna Sigala", "希腊比雷埃夫斯大学"),
  ("Brigitte Stangl", "英国萨里大学"),
  ("Jason Stienmetz", "奥地利维也纳 MODUL 大学"),
  ("Reshma Sucheran", "南非德班理工大学"),
  ("Pascal Tauoatsoala", "南非茨瓦内理工大学"),
  ("Aarni Tuomi", "芬兰哈格哈里亚大学"),
  ("Iis Tussyadiah", "英国萨里大学"),
  ("Dandison Ukpabi", "芬兰于韦斯屈莱大学"),
  ("Dewald Venter", "南非茨瓦内理工大学"),
  ("Vania Vigolo", "意大利维罗纳大学"),
  ("Katerina Volchek", "德国代根多夫技术大学"),
  ("Bruce Wan", "香港理工大学"),
  ("Junyi Wang", "中国中山大学"),
  ("Christian Weismayer", "奥地利维也纳 MODUL 大学"),
  ("Lisa Welthagen", "南非茨瓦内理工大学"),
  ("Wolfgang Wörndl", "德国慕尼黑工业大学"),
  ("Zheng Xiang", "美国弗吉尼亚理工大学"),
  ("Sung-Byung Yang", "韩国庆熙大学"),
  ("Yerin Yhee", "韩国庆熙大学"),
  ("Kyung-Hyan Yoo", "美国威廉帕特森大学"),
  ("Joanne Yu", "奥地利维也纳 MODUL 大学"),
  ("Markus Zanker", "意大利博尔扎诺自由大学"),
  ("Xueting Zhai", "中国中山大学"),
)

#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #set text(size: 9.4pt)
  #grid(
    columns: (1.05fr, 1.35fr),
    column-gutter: 1.0em,
    row-gutter: 0.46em,
    ..sc.map(((n, a)) => (
      text(font: ("Times New Roman", "Noto Serif SC"), n),
      text(fill: luma(60), a),
    )).flatten()
  )
]
