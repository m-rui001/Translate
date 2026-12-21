#import "../template.typ": *
#import "../figures.typ": *

// ============================================================
//  前置页：插图目录、表格目录、作者名录、致谢、缩略语
// ============================================================

#pagebreak()
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, size: 17pt, weight: "bold", fill: accent)[插图目录]
]
#v(0.5em)
#let figlist = (
  ("1.1", "“新传统”模型"),
  ("1.2", "二叉树模型（林奇团队）"),
  ("1.3", "二叉树模型（格雷团队；Chang et al. 2015）"),
  ("2.1", "ABC 语系谱系树"),
  ("2.2", "施莱歇尔的树状图（Schleicher 1861: 7）"),
  ("4.1", "原始日耳曼语 *tūna- 与原始凯尔特语 *dūn… 的外群分析"),
  ("5.1", "安纳托利亚语族的卢维语支"),
  ("5.2", "安纳托利亚诸语言的树模型"),
  ("6.1", "吐火罗语的位置"),
  ("7.1", "显示意大利—凯尔特语位置的暂定树"),
  ("8.1", "意大利语族诸语言"),
  ("9.1", "凯尔特语族诸语言"),
  ("10.1", "示意原始日耳曼语二分为西北日耳曼语与东日耳曼语的树模型"),
  ("10.2", "日耳曼语方言连续统的统一树—波模型"),
  ("11.1", "希腊语诸方言"),
  ("12.1", "亚美尼亚语的位置"),
  ("13.1", "阿尔巴尼亚语的位置"),
  ("14.1", "印度—伊朗语族诸语言"),
)
#let _list(items) = grid(
  columns: (2.2em, 1fr),
  column-gutter: 0.6em,
  row-gutter: 0.34em,
  align: (right + top, left + top),
  ..items.map(((n, t)) => (text(weight: "bold", n), t)).flatten(),
)
#block(width: 92%)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.6pt)
  #_list(figlist)
]

#v(1.6em)
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, size: 17pt, weight: "bold", fill: accent)[表格目录]
]
#v(0.5em)
#let tablist = (
  ("4.1", "有根与无根二叉树的数量（n = 分类单元数）"),
  ("4.2", "西日耳曼语可能的最佳简约得分"),
  ("10.1", "形容词定指性"),
  ("14.1", "伊朗语、印度语之间的主要音系差异"),
  ("14.2", "伊朗语、印度语之间的形态差异"),
  ("14.3", "古阿维斯塔语中的形态古存"),
  ("14.4", "古阿维斯塔语中的形态创新"),
  ("14.5", "伊朗语、努里斯坦语与印度语的音系演变"),
  ("14.6", "伊朗语、努里斯坦语与印度语之间的词汇差异例证"),
)
#block(width: 92%)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.6pt)
  #_list(tablist)
]

#pagebreak()
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, size: 17pt, weight: "bold", fill: accent)[作者名录]
]
#v(0.7em)
#let contribs = (
  ("吕西安·范贝克（Lucien van Beek）", "莱顿大学"),
  ("詹姆斯·克拉克森（James Clackson）", "剑桥大学"),
  ("比亚内·西梅尔克耶尔·桑高·汉森（Bjarne Simmelkjær Sandgaard Hansen）", "哥本哈根大学"),
  ("亚当·希勒斯特德（Adam Hyllested）", "哥本哈根大学"),
  ("布莱恩·D. 约瑟夫（Brian D. Joseph）", "俄亥俄州立大学"),
  ("安德斯·里夏特·约根森（Anders Richardt Jørgensen）", "哥本哈根大学、乌普萨拉大学"),
  ("阿尔温·克卢克霍斯特（Alwin Kloekhorst）", "莱顿大学"),
  ("胡斯·扬·克罗宁（Guus Jan Kroonen）", "莱顿大学、哥本哈根大学"),
  ("马丁·约阿希姆·屈梅尔（Martin Joachim Kümmel）", "耶拿弗里德里希·席勒大学"),
  ("托马斯·奥兰德（Thomas Olander）", "哥本哈根大学"),
  ("比尔吉特·阿内特·奥尔森（Birgit Anette Olsen）", "哥本哈根大学"),
  ("米夏埃尔·佩罗（Michaël Peyrot）", "莱顿大学"),
  ("达留什·皮沃瓦奇克（Dariusz Piwowarczyk）", "克拉科夫雅盖隆大学"),
  ("泰门·普龙克（Tijmen Pronk）", "莱顿大学"),
  ("唐·林奇（Don Ringe）", "宾夕法尼亚大学"),
  ("拉斯穆斯·托尔瑟（Rasmus Thorsø）", "莱顿大学"),
  ("迈克尔·韦斯（Michael Weiss）", "康奈尔大学"),
)
#grid(
  columns: (1fr, auto),
  column-gutter: 1.2em,
  row-gutter: 0.42em,
  align: (left + top, right + top),
  ..contribs.map(((n, a)) => (n, text(fill: luma(90), size: 9.4pt, a))).flatten(),
)

#pagebreak()
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, size: 17pt, weight: "bold", fill: accent)[致　谢]
]
#v(0.7em)
本书首先归功于十五章各位作者的辛勤工作。作为编者，我的主要贡献不过是提醒各位作者交稿期限并督促他们遵守，以及保证各章之间具有一定程度的一致性。希望我的努力使全书整体上更为连贯。

我衷心感谢各位作者愿意为本书撰稿，并感谢他们在此过程中的耐心。我还要感谢剑桥大学出版社及其相关编辑——Andrew Winnard、Helen Barton、Isabel Collins、Subathra Manogaran 和 Kilmeny MacBride——他们的耐心超出任何合理预期，并愿意讨论各种大小编辑问题。此外，感谢 Pete Westbrook 对大部分章节进行了细致的语言审校。

本书的写作得到以下项目资助：嘉士伯基金会（Carlsberg Foundation）“家园：早期印欧人的足迹”项目（2015—2018）；丹麦独立研究基金“连接节点：重构印欧语系谱系树”项目（2019—2023）；以及瑞典人文与社会科学基金会（Riksbankens Jubileumsfond）“史前语言与神话：解读无文字过去的言语与信仰”（LAMP）项目。哥本哈根大学北欧研究与语言学系也为本书工作提供了舒适愉悦的环境，我深表感谢。日常工作中最宝贵的部分是与“欧洲之根”中心同事们的相处，他们让每一天的工作都充满乐趣，这份贡献无论怎样评价都不为过。最后，我感谢 LAMP 项目负责人 Jenny Helena Larsson 慷慨提供资金，使本书得以开放获取出版。

#pagebreak()
#align(center)[
  #set par(first-line-indent: 0pt)
  #text(font: sans, size: 17pt, weight: "bold", fill: accent)[缩略语与符号]
]
#v(0.5em)
#let abbr = (
  ("abl.", "夺格"), ("acc.", "宾格"), ("act.", "主动态"), ("Aeol.", "伊奥利亚方言"), ("Alb.", "阿尔巴尼亚语"),
  ("Anat.", "安纳托利亚语"), ("Arc.", "阿卡迪亚方言"), ("Arm.", "亚美尼亚语"), ("Att.", "阿提卡方言"), ("Av.", "阿维斯塔语"),
  ("BL", "巴托洛梅定律"), ("Boeot.", "维奥蒂亚方言"), ("Br.", "梵书"), ("Brit.", "不列颠语"), ("Bulg.", "保加利亚语"),
  ("c.", "通性"), ("Car.", "卡里亚语"), ("Celtib.", "凯尔提贝里亚语"), ("CS", "教会斯拉夫语"), ("CIIr.", "共同印度—伊朗语"),
  ("CIrn.", "共同伊朗语"), ("Cisalp.", "山南高卢"), ("class.", "古典时期"), ("CLuw.", "楔形文字卢维语"), ("coll.", "集合名词"),
  ("cpd.", "复合词"), ("CPIE", "核心原始印欧语"), ("Cr.", "克罗地亚语"), ("CSl.", "共同斯拉夫语"), ("CToch.", "共同吐火罗语"),
  ("Cypr.", "塞浦路斯方言"), ("Cz.", "捷克语"), ("dat.", "与格"), ("decl.", "变格"), ("dial.", "方言（的）"),
  ("Dor.", "多利亚方言"), ("du.", "双数"), ("EIA", "东部印度—雅利安语"), ("encl.", "附缀词"), ("Eng.", "英语"),
  ("Ep.", "史诗体"), ("ER", "早期如尼语"), ("Eub.", "埃维亚方言"), ("f(em).", "阴性"), ("Fal.", "法利斯克语"),
  ("Far.", "法罗语"), ("Finn.", "芬兰语"), ("Fr.", "法语"), ("gen.", "属格"), ("Gaul.", "高卢语"),
  ("Geo.", "格鲁吉亚语"), ("Gmc.", "日耳曼语"), ("Goth.", "哥特语"), ("Gr.", "希腊语"), ("HG", "高地德语"),
  ("Hitt.", "赫梯语"), ("HLuw.", "象形文字卢维语"), ("Hom.", "荷马史诗"), ("Hsch.", "赫西基乌斯"), ("Hung.", "匈牙利语"),
  ("IA", "（东部）印度—雅利安语"), ("IE", "印欧语"), ("IIrn.", "印度—伊朗语"), ("Illyr.", "伊利里亚语"), ("impv.", "祈使式"),
  ("Ind.", "印度语"), ("indic.", "直陈式"), ("inf.", "不定式"), ("instr.", "工具格"), ("Ion.", "爱奥尼亚方言"),
  ("Ir.", "爱尔兰语"), ("Irn.", "伊朗语"), ("Khot.", "于阗语"), ("Lat.", "拉丁语"), ("Latv.", "拉脱维亚语"),
  ("len.", "弱化"), ("Lesb.", "莱斯博斯方言"), ("Lith.", "立陶宛语"), ("LLat.", "晚期拉丁语"), ("loc.", "方位格"),
  ("Luw.", "卢维语"), ("Lyc.", "吕基亚语"), ("MA", "送气浊音"), ("m(asc).", "阳性"), ("MBret.", "中古布列塔尼语"),
  ("MCorn.", "中古康沃尔语"), ("MDu.", "中古荷兰语"), ("Mess.", "梅萨比语"), ("MIA", "中古印度—雅利安语"), ("mid.", "中动态"),
  ("Mil.", "米利都语"), ("MIr.", "中古爱尔兰语"), ("MIrn.", "中古伊朗语"), ("MLG", "中古低地德语"), ("ModBret.", "现代布列塔尼语"),
  ("ModG", "现代德语"), ("ModGr.", "现代希腊语"), ("Mordv.", "莫尔多瓦语"), ("MPers.", "中古波斯语"), ("MPhr.", "中古弗里吉亚语"),
  ("MW", "中古威尔士语"), ("Myc.", "迈锡尼语"), ("neg.", "否定"), ("Neth.", "荷兰语"), ("n(eut).", "中性"),
  ("NFris.", "北弗里斯兰语"), ("NGeg", "北盖格方言"), ("NHG", "新高地德语"), ("NIA", "新印度—雅利安语"), ("NIE", "核心印欧语"),
  ("NIrn.", "新伊朗语"), ("nom.", "主格"), ("NPers.", "新波斯语"), ("NPhr.", "新弗里吉亚语"), ("Nur.", "努里斯坦语"),
  ("Nw.", "挪威语"), ("NWGr.", "西北希腊方言"), ("OAlb.", "古阿尔巴尼亚语"), ("OAv.", "古阿维斯塔语"), ("obj.", "宾语"),
  ("obl.", "旁格"), ("OCorn.", "古康沃尔语"), ("OCS", "古教会斯拉夫语"), ("OCz.", "古捷克语"), ("ODu.", "古荷兰语"),
  ("OE", "古英语"), ("OF", "古弗里斯兰语"), ("OFr.", "古法语"), ("OHG", "古高地德语"), ("OIA", "古印度—雅利安语"),
  ("OIr.", "古爱尔兰语"), ("OIrn.", "古伊朗语"), ("OLat.", "古拉丁语"), ("OLith.", "古立陶宛语"), ("ON", "古北欧语"),
  ("OPers.", "古波斯语"), ("OPhr.", "古弗里吉亚语"), ("OPr.", "古普鲁士语"), ("ORu.", "古俄语"), ("OS", "古撒克逊语"),
  ("Osc.", "奥斯坎语"), ("OSw.", "古瑞典语"), ("OUmb.", "古翁布里亚语"), ("Pael.", "佩利格尼语"), ("PAlb.", "原始阿尔巴尼亚语"),
  ("PAnat.", "原始安纳托利亚语"), ("PBalt.", "原始波罗的语"), ("PBret.", "原始布列塔尼语"), ("PBrit.", "原始不列颠语"), ("PCelt.", "原始凯尔特语"),
  ("perl.", "方位格"), ("pf.", "完成时"), ("PGmc.", "原始日耳曼语"), ("Phryg.", "弗里吉亚语"), ("PIA", "原始印度—雅利安语"),
  ("PIE", "原始印欧语"), ("PIIrn.", "原始印度—伊朗语"), ("PIrn.", "原始伊朗语"), ("Pis.", "皮西迪亚语"), ("PIt.", "原始意大利语"),
  ("PNIE", "原始核心印欧语"), ("Port.", "葡萄牙语"), ("pl.", "复数"), ("pres.", "现在时"), ("pret.", "过去时"),
  ("ps.", "人称"), ("PSl.", "原始斯拉夫语"), ("ptc.", "分词"), ("PToch.", "原始吐火罗语"), ("PWGmc.", "原始西日耳曼语"),
  ("Ru.", "俄语"), ("RuCS", "俄罗斯教会斯拉夫语"), ("Samn.", "萨姆尼特语"), ("SCr.", "塞尔维亚—克罗地亚语"), ("SE", "次要词尾"),
  ("Serb.", "塞尔维亚语"), ("sg.", "单数"), ("sglt.", "单数化"), ("SGr.", "南希腊方言"), ("Sid.", "西代提克语"),
  ("Skt.", "梵语"), ("Slk.", "斯洛伐克语"), ("Sln.", "斯洛文尼亚语"), ("Sogd.", "粟特语"), ("Sp.", "西班牙语"),
  ("SPic.", "南皮切诺语"), ("SWBrit.", "西南不列颠语"), ("SWNw.", "西南挪威语"), ("Thess.", "色萨利方言"), ("Thrac.", "色雷斯语"),
  ("Toch.", "吐火罗语"), ("Toch.A", "吐火罗语 A"), ("Toch.B", "吐火罗语 B"), ("Umb.", "翁布里亚语"), ("Ved.", "吠陀梵语"),
  ("Ven.", "威尼托语"), ("VOL", "极古拉丁语"), ("W", "威尔士语"), ("WFris.", "西弗里斯兰语"), ("WGr.", "西希腊方言"),
  ("WIA", "西部印度—雅利安语＝米坦尼（印度—）雅利安语"), ("YAv.", "新阿维斯塔语"),
)
#grid(
  columns: (3.2em, 1fr, 3.2em, 1fr),
  column-gutter: 0.6em,
  row-gutter: 0.24em,
  align: (left + top, left + top, left + top, left + top),
  ..abbr.map(((a, b)) => (text(size: 8.8pt, weight: "bold", a), text(size: 8.8pt, b))).flatten(),
)
#v(0.8em)
#block(width: 92%)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.2pt)
  #grid(
    columns: (2.6em, 1fr, 2.6em, 1fr),
    column-gutter: 0.6em,
    row-gutter: 0.3em,
    align: (left + top, left + top, left + top, left + top),
    text(weight: "bold")[C], [辅音], text(weight: "bold")[H], [喉音],
    text(weight: "bold")[R], [响音辅音], text(weight: "bold")[V], [元音],
    text(weight: "bold", "*"), [构拟形式], text(weight: "bold")[< >], [音变（语音上规则的变化）],
    text(weight: "bold")[←→], [形态重塑或替换], text(weight: "bold")[⇐⇒], [借词],
  )
]
