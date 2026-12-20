#import "../template.typ": *
// 前置部分：插图与表格目录、撰稿人、缩略语、丛书前言、致谢

#heading(level: 2, outlined: true, bookmarked: true)[插图与表格目录]

#let figpages = (
  "2.1": 11,
  "2.2": 12,
  "2.3": 13,
  "2.4": 17,
  "2.5": 18,
  "3.1": 23,
  "3.2": 27,
  "8.1": 79,
  "8.2": 80,
  "8.3": 82,
  "8.4": 85,
  "8.5": 87,
  "9.1": 94,
  "9.2": 100,
  "9.3": 101,
  "9.4": 101,
  "9.5a": 102,
  "9.5b_c": 103,
  "9.5d": 104,
  "10.1": 108,
  "10.2": 112,
  "10.1t": 113,
)
#let pmark(key) = [#figpages.at(key)]

#let figlist = (
  ("2.1", "“微医”（WeDoctor）首页。"),
  ("2.2", "“E 护通”提供的上门护理服务截图。"),
  ("2.3", "“E 护通”护理服务下单页面截图。"),
  ("2.4", "老年邻居们一起聊手机上的短视频。王新元摄。"),
  ("2.5", "护理员与家属的微信群聊（左）；一名护理员在工作中拍摄短视频（右）。王新元摄。"),
  ("3.1", "“Gifted Mom”网页宣传截图。"),
  ("3.2", "kinkeliba 的 YouTube 视频。"),
  ("8.1", "土佐町健康检查中呈现的对话与活动示意图（据原图重绘）。原图：劳拉·哈皮奥-柯克。"),
  ("8.2", "关于土佐町社区健康检查的视频（https://youtu.be/N2UUht2jG7Q）。"),
  ("8.3", "高知健康护照的实体与数字版本，可通过它收集积分。图：高知县厅。"),
  ("8.4", "LINE 食物俱乐部的一张截图，显示一段典型对话。图：劳拉·哈皮奥-柯克。"),
  ("8.5", "LINE 食物群中的一张截图，显示一段关于野猪的对话。图：劳拉·哈皮奥-柯克。"),
  ("9.1", "在爱尔兰田野点流传的一幅漫画表情包，把更年期比作二手车上的缺陷。"),
  ("9.2", "穆罕默德与米勒为竞赛设计的“Chef-it-up”标志。"),
  ("9.3", "给参与“Chef-it-up”竞赛者的健康小贴士。"),
  ("9.4", "发布在“Chef-it-up TT”Facebook 页面上的一份食谱。"),
  ("9.5a", "trinifoodquiz 中的一幅画面。"),
  ("9.5b–c", "trinifoodquiz 的另外两幅画面。"),
  ("9.5d", "trinifoodquiz 的另一幅画面。"),
  ("10.1", "研究参与者在 WhatsApp 群中分享的营养小贴士的典型例子。"),
  ("10.2", "视觉饮食日记中所用 WhatsApp 功能的组合。从左到右：内置相机、媒体目录、日期与时间信息。"),
)

#let tablist = (
  ("10.1", "24HDR 问卷中通过电话询问的五个问题。"),
)

#block(above: 0.6em, below: 0.8em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 11.4pt, weight: "bold", fill: c-main)[插图]
]
#table(
  columns: (4.6em, 1fr, 2.4em), column-gutter: 0.5em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top, right + top),
  ..figlist.map(((n, t)) => (
    [#text(size: 9.3pt)[图 #n]],
    [#text(size: 9.3pt)[#t]],
    [#text(size: 9.3pt)[#pmark(n.replace("–", "_"))]],
  )).flatten()
)
#block(above: 1.1em, below: 0.8em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 11.4pt, weight: "bold", fill: c-main)[表格]
]
#table(
  columns: (4.6em, 1fr, 2.4em), column-gutter: 0.5em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top, right + top),
  ..tablist.map(((n, t)) => (
    [#text(size: 9.3pt)[表 #n]],
    [#text(size: 9.3pt)[#t]],
    [#text(size: 9.3pt)[#pmark(n + "t")]],
  )).flatten()
)

#pagebreak(weak: true)
== 撰稿人简介

#let contrib(name, aff, bio) = block(above: 0.7em, below: 0.7em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #text(weight: "bold", fill: c-main-d)[#name]
  #text(size: 9.3pt, fill: luma(105), font: "Times New Roman")[#aff]
  #h(0.4em)
  #bio
]

#contrib("帕特里克·阿旺多", "Patrick Awondo", [喀麦隆雅温得大学人类学助理教授。转向数字研究之前，他在性别与性研究方面著述颇丰。近期合著著作是《非洲的反性别》（Anti-Gender in Africa，巴黎 Karthala，2022）。在“智能手机与智慧老龄化人类学”（ASSA）项目中，帕特里克关注喀麦隆“中产阶层”的智能手机使用。])
#contrib("约翰·马克·布瓦尼卡", "John Mark Bwanika", [医学博士，Rocket Health Africa／The Medical Concierge Group 联合创始人，后者是非洲领先的数字健康与远程医疗公司。他是福格蒂国际全球健康研究员，获爱丁堡大学全球电子健康硕士学位。作为执业数字健康专家，他还广泛研究数字健康技术在非洲公共卫生与私营医疗保健服务提供中的作用。])
#contrib("玛丽莉娅·杜克", "Marília Duque", [传播学博士（圣保罗 ESPM）。里约热内卢联邦大学 LADIGE 食物教育与人文数字实验室研究助理。])
#contrib("波琳·加维", "Pauline Garvey", [梅努斯大学人类学副教授。近期与丹尼尔·米勒合著《爱尔兰的智能手机与老龄化》（2021）。其他著作包括专著《拆解宜家：面向大众购买者的瑞典设计》（2018）。波琳的研究兴趣包括物质文化、家庭生活、设计、数字人类学以及爱尔兰老龄化。])
#contrib("劳拉·哈皮奥-柯克", "Laura Haapio-Kirk", [牛津大学基督堂学院社会人类学初级研究员。2022 年获伦敦大学学院社会人类学博士学位。研究聚焦晚年福祉，考察家庭、邻里与数字平台作为照护场所的交汇。劳拉在日本和芬兰开展田野调查。])
#contrib("夏洛特·霍金斯", "Charlotte Hawkins", [伦敦政治经济学院健康人类学家。她即将作为写作研究员加入马克斯·普朗克研究小组“流动时代的老龄化”。研究聚焦围绕健康的社会因素，包括老龄化与照护、新冠疫情与不平等、心理健康与经济。她关注以协作式民族志进路改善卫生政策与实践。])
#contrib("木村由美", "Kimura Yumi", [大阪大学人类科学研究生院副教授。她学习营养学，2012 年获京都大学公共卫生学院博士学位。研究聚焦日本及亚洲国家老年人的饮食与健康。])
#contrib("丹尼尔·米勒", "Daniel Miller", [伦敦大学学院人类学教授。主持两项由欧洲研究理事会资助的团队项目：“我们为何发帖”（2012—2017）与“智能手机与智慧老龄化人类学”（ASSA，2017—2022）。本书是这些项目产生的第二十卷。个人著作包括关于临终关怀患者的研究《人的慰藉》（2017）与《足够好的生活》（2024）。])
#contrib("希巴·穆罕默德", "Sheba Mohammid", [数字人类学家，博士研究探讨特立尼达人如何在正式与非正式学习中使用互联网。她发表过媒体素养与能力以及新兴技术对创意产业影响的研究。目前负责为特立尼达和多巴哥制定国家数字转型战略。])
#contrib("阿方索·奥塔吉", "Alfonso Otaegui", [智利天主教大学助理教授。他在智利圣地亚哥工作的秘鲁移民中开展研究，关注新数字环境中与老龄化和医疗保健相关的传播实践。他还在采用新技术的老年人中开展田野调查，并推动数字素养倡议及其他应用人类学项目。])
#contrib("佐佐木理世", "Sasaki Rise", [自由研究助理，曾在伦敦大学学院人类学系和大阪大学的项目中工作。她与劳拉·哈皮奥-柯克博士合作参与 ASSA 项目，并与木村由美博士合作参与涵盖食物、健康与身份的项目。])
#contrib("希琳·沃尔顿", "Shireen Walton", [牛津大学视觉、物质与博物馆人类学讲师。她的工作处于视觉与数字文化领域，近期研究聚焦移民、健康与老龄化。近期出版物包括 2021 年专著《意大利城市的智能手机与老龄化：米兰及更远地区的照护与社区》（UCL Press 英文版；Ledizioni 2022 意大利文版《Smart Ageing a Milano (e altrove)》）。])
#contrib("王新元", "Xinyuan Wang", [伦敦大学学院数字人类学中心研究助理。著有《中国工业中的社交媒体》（2016）与《中国城市的智能手机与老龄化》（2023），合著《世界如何改变社交媒体》（2016）与《全球智能手机》（2022）。])

#pagebreak(weak: true)
== 缩略语表

#let abbrlist(rows) = table(
  columns: (5.4em, 1fr), column-gutter: 0.7em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top),
  ..rows.map(((a, b)) => (
    [#text(size: 9.2pt, weight: "bold", fill: c-main-d)[#a]],
    [#text(size: 9.2pt)[#b]],
  )).flatten()
)

#abbrlist((
  ("24HDR", "24 小时膳食回顾（24-hour Dietary Recall）"),
  ("ASSA", "智能手机与智慧老龄化人类学（Anthropology of Smartphones and Smart Ageing）"),
  ("CCE", "电子临床记录（Electronic Clinical Record）"),
  ("CHWs", "社区卫生工作者（Community Health Workers）"),
  ("CTA", "计算机断层血管造影（Computed Tomography Angiography）"),
  ("CTP", "社区远程心理治疗（Community Telepsychotherapy）"),
  ("DEXA 扫描", "双能 X 射线吸收测量（Dual X-ray Absorptiometry）"),
  ("FONASA", "国家健康基金（Fondo Nacional de Salud）"),
  ("FPRRH", "波特尔堡区域转诊医院（Fort Portal Regional Referral Hospital）"),
  ("GDP", "国内生产总值（Gross Domestic Product）"),
  ("GDPR", "通用数据保护条例（General Data Protection Regulation）"),
  ("GES", "健康明确保障（Garantías Explícitas en Salud）"),
  ("GP", "全科医生（General Practitioner）"),
  ("HIC", "高收入国家（High Income Country）"),
  ("HIV", "人类免疫缺陷病毒（Human Immunodeficiency Viruses）"),
  ("HRT", "激素替代疗法（Hormone Replacement Therapy）"),
  ("IPHC", "互联网+医疗健康（Internet Plus Healthcare）"),
  ("ICTs", "信息通信技术（Information Communication Technologies）"),
  ("LHW", "基层卫生工作者（Lay Health Worker）"),
  ("LGBTQIA+", "女同性恋、男同性恋、双性恋、跨性别、酷儿、双性人、无性恋及其他（Lesbian Gay Bisexual Trans Queer Intersex Asexual +）"),
  ("LMIC", "中低收入国家（Lower-Middle Income Country）"),
  ("LTHI", "长期健康保险（Long Term Health Insurance）"),
  ("mHealth", "移动健康（Mobile Health）"),
  ("MOOC", "大规模开放在线课程（Massive Open Online Course）"),
  ("NCDs", "非传染性疾病（Non-Communicable Disease）"),
  ("NGOs", "非政府组织（Non-Governmental Organisations）"),
  ("OECD", "经济合作与发展组织（Organisation for Economic Co-operation and Development）"),
  ("PTSD", "创伤后应激障碍（Post-Traumatic Stress Disorder）"),
  ("RCT", "随机对照试验（Randomised Controlled Trial）"),
  ("T&T", "特立尼达和多巴哥（Trinidad and Tobago）"),
  ("TCM", "中医（Traditional Chinese Medicine）"),
  ("TMCG", "医疗礼宾集团（The Medical Concierge Group）"),
  ("WHO", "世界卫生组织（World Health Organization）"),
  ("QOL", "生活质量评分（Quality of Life score）"),
  ("SMART", "自我监测、分析与报告技术（Self-Monitoring Analysis and Reporting Technology）"),
  ("SMDHC", "人权与公民事务秘书处（Secretariat of Human Rights and Citizenship）"),
  ("SMS", "短信服务（Short Messaging Service）"),
  ("SNS", "社交网络站点（Social Networking Sites）"),
  ("SSN", "意大利国家卫生系统（Servizio Sanitario Nazionale）"),
  ("USAID", "美国国际开发署（United States Agency for International Development）"),
))

#pagebreak(weak: true)
== 丛书前言

本丛书基于一个名为“智能手机与智慧老龄化人类学”（ASSA）的项目。该项目主要由欧洲研究理事会（ERC）资助，设于伦敦大学学院人类学系。项目有三个主要目标。第一个是研究老龄化。我们的前提是，大多数老龄化研究聚焦于按年龄界定的人群，即青年和老年人；本项目则聚焦那些既不认为自己是年轻人也不认为自己是老年人的人。我们预期，他们的老龄化感也会受到近来智能手机使用普及的影响。智能手机由此从一种青年技术转变为任何人都在使用的设备。这也意味着，我们第一次能够对智能手机作为一种全球技术的使用与后果作出总体评估，超越那些与青年相关的含义。

第三个目标更为实际。我们想思考智能手机如何影响了这一年龄群体人们的健康，以及我们能否为这一领域作出贡献。更具体地说，这将是移动医疗（mHealth）的舞台，即为健康目的设计的智能手机应用。

项目由 11 位研究者组成，在 9 个国家的 10 个田野点工作，分布如下：Al-Quds（东耶路撒冷），由莱拉·阿贝德·拉布霍和玛雅·德弗里斯研究；巴西圣保罗的 Bento，由玛丽莉娅·杜克研究；爱尔兰的 Cuan，由丹尼尔·米勒研究；乌干达坎帕拉，由夏洛特·霍金斯研究；日本高知和京都，由劳拉·哈皮奥-柯克研究；意大利米兰的 NoLo，由希琳·沃尔顿研究；智利圣地亚哥，由阿方索·奥塔吉研究；中国上海，由王新元研究；爱尔兰的 Thornhill，由波琳·加维研究；喀麦隆雅温得，由帕特里克·阿旺多研究。若干田野点名称为化名。

大多数研究者由欧洲研究理事会资助。例外的是阿方索·奥塔吉（由智利天主教大学资助）以及玛丽莉娅·杜克、莱拉·阿贝德·拉布霍和玛雅·德弗里斯（主要自费）。波琳·加维任职于梅努斯大学。研究是同时进行的，只有 Al-Quds 的研究除外，因为研究者一边工作一边开展研究，该项目已延长。

项目出版了一部关于智能手机使用与后果的比较著作《全球智能手机》。另有七部专著呈现我们的民族志研究，爱尔兰的两个田野点合并为一卷。这些民族志专著大多将采用相同的章标题，使读者能够比较我们的工作。项目从一开始就高度协作和比较。我们从项目伊始就在 https://blogs.ucl.ac.uk/assa/ 上写博客。关于项目的更多信息可见项目主网站 https://www.ucl.ac.uk/anthropology/assa/。该网站核心内容已翻译成我们田野点的语言，我们希望比较著作和专著也能以译本出现。我们尽可能使所有工作都在知识共享许可下免费提供。

#pagebreak(weak: true)
== 致谢

我们感谢世界各地研究参与者慷慨分享他们的时间与故事。也感谢匿名审稿人对本卷提出的深刻反馈。我们尤其感谢凯特·汉普郡教授为本卷撰写的富有助益的结语。作为“智能手机与智慧老龄化人类学”（ASSA）项目的一部分，本卷所有论文均获得欧洲研究理事会（ERC）在欧盟“地平线 2020”研究与创新计划下的资助（资助协议号 740472 SmartPhoneSmartAgeing）。
