// ====================== 献词 ======================
#page(numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(7.0cm)
  #align(center)[
    #text(size: 11.5pt, style: "italic", fill: luma(40))[献给我的母亲乔伊斯·麦克唐纳（Joyce Macdonald，1937—2024）]
    #v(0.5em)
    #text(size: 11pt, fill: luma(55))[是她鼓励我从小对天文学产生兴趣。]
  ]
]

#set page(numbering: "i")
#counter(page).update(1)

// ====================== 目录 ======================
#heading(level: 1, numbering: none, outlined: false, bookmarked: false)[目　录]
#v(0.2em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()

// ====================== 插图目录 ======================
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[插图目录]
#v(0.2em)

#let figlist-entry(id, title) = grid(
  columns: (auto, 1fr, auto),
  column-gutter: 0.55em,
  align: (left + top, left + top, right + top),
  text(size: 9.2pt, weight: "bold")[图 #id],
  text(size: 9.2pt)[#title],
  text(size: 9.0pt, fill: luma(70))[#context counter(page).at(label("fig-" + id)).first()]
)

#set par(first-line-indent: 0pt, leading: 0.78em, justify: false)

#figlist-entry("1.1", [弗拉姆斯蒂德楼，格林尼治皇家天文台，可见著名八角室的高窗。])
#figlist-entry("1.2", [乔治·比德尔·艾里爵士，1891 年。])
#figlist-entry("1.3", [今日皇家天文台鸟瞰，向东北方向眺望。])
#figlist-entry("1.4", [威廉·亨利·马奥尼·克里斯蒂爵士，1881—1910 年任皇家天文学家。])
#figlist-entry("1.5", [赫伯特·霍尔·特纳，1884—1894 年任格林尼治首席助理。])
#figlist-entry("1.6", [爱德华·沃尔特·蒙德，1873—1913 年任太阳部主管。])
#figlist-entry("1.7", [安妮·斯科特·迪尔·蒙德，“女计算员”与太阳天文学家。])
#figlist-entry("1.8", [一位观测者（可能是托马斯·刘易斯）在 28 英寸折射望远镜旁。])
#figlist-entry("1.9", [安放 28 英寸折射望远镜的“洋葱圆顶”。])
#figlist-entry("1.10", [克里斯蒂 19 世纪 90 年代的“物理天文台”。])
#figlist-entry("1.11", [国际天文学合作：1887 年巴黎天体摄影大会代表合影。])
#figlist-entry("1.12", [第二号太阳照相仪，约翰·亨利·达尔迈耶制造。])
#figlist-entry("1.13", [特劳顿与西姆斯公司制测微计，1884 年制，用于测量太阳黑子位置。])
#figlist-entry("1.14", [艾里中星仪。])
#figlist-entry("1.15", [克里斯蒂的新地平经纬仪楼。])
#figlist-entry("1.16", [克里斯塔贝尔·艾里 1872 年所绘格林尼治天文台水彩画。])
#figlist-entry("2.1", [弗兰克·沃森·戴森爵士，1910—1933 年任皇家天文学家。])
#figlist-entry("2.2", [阿瑟·斯坦利·爱丁顿，1906—1913 年任格林尼治首席助理。])
#figlist-entry("2.3", [13 英寸天体摄影折射望远镜。])
#figlist-entry("2.4", [太阳照片，可见太阳黑子，1883 年 9 月 14 日摄于格林尼治。])
#figlist-entry("2.5", [戴森与一群人在 1901 年苏门答腊日食观测现场。])
#figlist-entry("2.6", [盒式航海钟示例：2095 号航海钟。])
#figlist-entry("2.7", [汤普森 26 英寸折射望远镜与 30 英寸反射望远镜。])
#figlist-entry("2.8", [1911 年的格林尼治发电站。])
#figlist-entry("3.1", [约翰·杰克逊，1914—1933 年任格林尼治首席助理。])
#figlist-entry("3.2", [埃尔西·克拉克。])
#figlist-entry("3.3", [菲利贝尔·梅洛特。])
#figlist-entry("3.4", [克罗姆林与戴维森用于拍摄 1919 年日食的望远镜与定天镜。])
#figlist-entry("3.5", [爱丁顿与科廷厄姆拍摄的 1919 年日食照片。])
#figlist-entry("4.1", [哈罗德·斯宾塞·琼斯，1933—1955 年任皇家天文学家。])
#figlist-entry("4.2", [威廉·迈克尔·赫伯特·格里夫斯，1924—1938 年任格林尼治首席助理。])
#figlist-entry("4.3", [时间部与子午部部分临时计算员合影。])
#figlist-entry("4.4", [女计算员玛丽·弗伦奇与测微计。])
#figlist-entry("4.5", [唐纳德·哈里·萨德勒，1936—1971 年任《航海天文历》办公室主管。])
#figlist-entry("4.6", [亚普 36 英寸反射望远镜。])
#figlist-entry("4.7", [为亚普 36 英寸反射望远镜制造的无缝摄谱仪。])
#figlist-entry("4.8", [哈罗德·威廉·牛顿，1919 年起任太阳部主管。])
#figlist-entry("4.9", [1929 年 5 月 9 日日食。])
#figlist-entry("4.10", [1927 年日食“官方观测员”卡。])
#figlist-entry("4.11", [查尔斯·戴维森与一台定天镜。])
#figlist-entry("4.12", [库克可翻转中星仪。])
#figlist-entry("4.13a", [登特恒星时标准钟，1906 号，1871 年安装。])
#figlist-entry("4.13b", [肖特自由摆系统第 16 号，1927 年安装，带两台“从钟”。])
#figlist-entry("4.14", [约翰·哈里森的 H4 怀表。])
#figlist-entry("4.15", [萨里郡阿宾格新地磁台的一部分，正在建设。])
#figlist-entry("4.16", [阿宾格的地磁仪器。])
#figlist-entry("C.1", [萨塞克斯郡赫斯特蒙苏城堡，1948—1990 年皇家格林尼治天文台所在地。])
#figlist-entry("C.2", [赫斯特蒙苏的“赤道组”望远镜圆顶。])

#pagebreak()

// ====================== 致谢 ======================
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[致谢]

#set par(first-line-indent: (amount: 2em, all: true), justify: true, leading: 0.85em, spacing: 0.8em)

本书的研究与大部分写作得以完成，要感谢格林尼治皇家博物馆（Royal Museums Greenwich，RMG）授予我为期两年的萨克勒研究员职位。该职位是 RMG 为迎接 2025 年格林尼治皇家天文台建台 350 周年而设立的两个研究员职位之一。因此，我首先要感谢 RMG 的理事与管理者以及萨克勒基金会给予我撰写本书的机会。

与另一位 350 周年萨克勒研究员丹尼尔·贝尔泰基（Daniel Belteki），以及皇家天文台高级策展人路易丝·德沃伊（Louise Devoy）和荣休策展人格雷厄姆·多兰（Graham Dolan）一起，我加入了一个每月线上、有时线下聚会的研究小组。我在这些聚会中的交流中获益良多。除阅读本书各章草稿外，路易丝·德沃伊还协助我以数字方式查阅 RMG 凯尔德图书馆（Caird Library）中的手稿资料。格雷厄姆·多兰提供了无数有用的线索与信息。他的“格林尼治皇家天文台”网站堪称宝库，不仅本身包含大量信息，还提供了许多一手资料和图像的链接。本书采用了其中一些图像，谨此致谢。

本书大量利用了藏于剑桥大学图书馆的皇家格林尼治天文台档案（Royal Greenwich Observatory Archives）。从 2020 年秋季开始，在两年研究员任期的大部分时间里，尽管受到 COVID-19 疫情的严格限制，我仍能通过预约查阅这些档案。我非常感谢图书馆手稿部的工作人员在疫情大部分时间里保证了这些一手资料的可用——这对他们自身并非没有风险。我尤其要感谢卡特里娜·迪恩（Katrina Dean）、艾玛·桑德斯（Emma Saunders）、弗兰克·鲍尔斯（Frank Bowles）以及手稿团队的其他成员。

2020—2022 年间，我特别幸运地住在剑桥 RGO 档案馆附近，寄居于圣埃德蒙学院（St Edmund's College）。这要归功于该学院慷慨提供的访问学者奖学金，我谨向圣埃德蒙学院院长与院士们致以诚挚谢意。通过学院，在疫情限制解除后，我也得以与众多不同学科的学者保持经常性的社交往来——尤其是杰奎琳·米顿（Jacqueline Mitton）与西蒙·米顿（Simon Mitton）夫妇，他们本身就是卓有成就的天文学史家与作家。

其他一些图书馆、档案馆和个人对本书的写作也至关重要。在皇家天文学会，图书馆员西安·普罗瑟（Sian Prosser）协助我查阅了 RAS 档案，并为本书提供了一些重要图片。我感谢皇家天文学会准许使用这些图像。剑桥大学三一学院的档案员让我得以查阅著名雷恩图书馆中阿瑟·斯坦利·爱丁顿的日记。同样在剑桥，天文学研究所图书馆员马克·赫恩（Mark Hurn）允许我查阅各种一手与二手资料。我还要感谢牛津博德利图书馆、邱园国家档案馆以及伦敦市中心皇家学会的工作人员为我查阅资料提供便利。乔纳森·斯宾塞·琼斯（Jonathan Spencer Jones）提供了关于其祖父皇家天文学家哈罗德·斯宾塞·琼斯爵士的非常宝贵的信息。鲍勃·马里奥特（Bob Marriott）慷慨地寄来了与 1927 年日食有关的信件抄本。感谢《天文学史杂志》（*Journal for the History of Astronomy*）主编詹姆斯·埃文斯（James Evans）与出版者 SAGE 允许我在本书中重印我 2020 年那篇关于搬迁皇家天文台提案的论文中的部分内容。

在我任职期间，格林尼治皇家博物馆与苏格兰国家博物馆、剑桥大学图书馆、爱丁堡皇家天文台以及阿马天文台与天文馆共同获得艺术与人文研究理事会资助，组织了名为“1780 年以来的天文台站点与网络”（Observatory Sites and Networks since 1780）的四场系列研讨会。我参加了其中三场，非常珍惜与世界各地天文台史学者讨论格林尼治及其他天文台历史的机会。我也感谢格林尼治皇家博物馆的莉泽尔·德·亚格（Lizelle de Jager）与萨莉·阿彻（Sally Archer）提供的出色行政支持——不仅在研讨会期间，而且贯穿我两年的研究员任期。

本书由格林尼治皇家博物馆与伦敦大学学院出版社联合出版。在格林尼治，凯瑟琳·布卢姆菲尔德（Kathleen Bloomfield）、路易丝·贾罗尔德（Louise Jarrold）与琳达·斯科菲尔德（Linda Schofield）在书稿付梓过程中给予我愉快的合作。同样感谢 UCL Press 的帕特·戈登-史密斯（Pat Gordon-Smith）与埃利奥特·贝克（Elliot Beck）。本书的出版得到马克·菲奇基金（Marc Fitch Fund）的资助，谨致谢忱。

最后但同样重要的是，感谢我的父亲雷·麦克唐纳（Ray Macdonald）多年来的支持。谨以此书纪念我的母亲乔伊斯·麦克唐纳（Joyce Macdonald），遗憾的是她未能看到本书出版。
