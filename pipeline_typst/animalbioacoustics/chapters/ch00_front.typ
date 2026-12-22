#import "../template.typ": *

// ================= 前置部分 =================
#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
  #v(1.8em)
  #align(center)[
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, fill: accent)[献　词]
    #v(1.0em)
    #text(size: 11pt)[
      深切缅怀 Jeanette A. Thomas，\
      动物生物声学先驱、\
      榜样、导师、同事，\
      以及我们许多人的挚友。\
      Jeanette，我们想念你。
    ]
  ]
]

#pagebreak()
#h1[前言]

关于动物生物声学的这本教科书，其构想源于 Jeanette。她联系了从事不同动物类群研究的生物声学家，并收到了对本书的极大兴趣。来自全球的专家加入了她的行列，共同编写了关于不同动物类群生物声学研究的章节，涵盖了从无脊椎动物和昆虫，到两栖动物、爬行动物、鱼类、鸟类和哺乳动物。很快人们发现，这些正在编写的章节依赖于共同的背景知识、技术和术语。因此，大家认识到需要先出版一卷关于方法论的分册，然后再出版按类群划分的生物声学研究分册——我就是在那个时候加入的。

在本卷中，第 1 章简要介绍了生物声学记录与分析设备的历史；第 2 章就设备的选择与校准提供指导；第 3 章说明如何在野外和实验室采集生物声学数据，以及需要记录哪些重要的元数据；第 4 章介绍基本的声学概念、标准术语、量与单位，以及基本的信号处理方法；第 5 章深入探讨“源—路径—接收器”模型在陆地生物声学研究中的应用，并全面论述陆地环境中的声音传播；第 6 章专门讨论水下声音传播的复杂问题；第 7 章探索陆地与水下声景，并介绍基本的分析工具；第 8 章概述用于动物声音自动检测与分类的软件算法；第 9 章阐述生物声学数据的统计与数据分析方法；第 10 章介绍动物的行为学与生理学听力测量方法；第 11 章讨论动物的振动与声通信；第 12 章讲述蝙蝠、齿鲸、鸟类和食虫动物的回声定位；第 13 章则举例说明噪声对动物的影响。

本书的目标读者包括动物生态学、特别是动物行为学的学生和研究人员，他们希望把声学加入自己的研究工具箱中。工业界和政府的环境管理者、关注动物保护的非政府组织成员以及噪声监管人员也会发现本书非常有用。本书将使读者能够理解并应用生物声学研究文献，设计自己的野外和实验室研究，避免常见的陷阱与错误，选择合适的设备，应用不同的数据分析方法，正确解读数据，妥善存档数据以供未来应用，并把研究结果用于管理和保护工作。

我要感谢 Keith Attenborough、Jay Barlow、Ross Chapman、Russ Charif、Kurt Fristrup、Karl-Heinz Frommolt、Bob Gisiner、Alan Grinnell、Shane Guan、Shizuko Hiryu、Dorian Houser、Vincent Janik、Colleen LePrell、Peter Narins、Eric Rexstad、James Simmons、Hans Slabbekoorn 和 Meta Virant-Doberlet，感谢他们审阅了本书中的一个或多个章节。

特别感谢海德堡施普林格出版社（Springer Verlag）的 Lars Koerner，感谢他多年来，特别是在最后一年里，在情感、技术和编辑方面给予的支持。

本书的开放获取主要由 Richard Lounsbery 基金会资助，作为对“国际安静海洋实验”（International Quiet Ocean Experiment）的一项贡献。其余费用由科廷大学海洋科学与技术中心、康奈尔大学鸟类学实验室和土伦大学（l’Université de Toulon）承担。谢谢你们！

Jeanette A. Thomas 是动物生物声学领域的先驱。她成功地跨越了陆地和水生两个世界，研究范围从热带地区延伸至极地。本书是她留下的宝贵遗产的见证。

#v(0.6em)
#align(right)[
  西澳大利亚州珀斯\
  2021 年 9 月\
  Christine Erbe
]

#v(0.5em)
#fnblock[注：本前言与后记的原始在线版本已修订。]

#h1[ASA Press 与编辑委员会]

ASA Press 代表美国声学学会（Acoustical Society of America）与 Springer Nature 之间的合作，致力于鼓励出版重要的声学新书以及再版声学领域的经典著作。这些以 ASA Press/Springer 双品牌出版的著作旨在反映声学研究的全貌。ASA Press 书目可以涵盖 Springer 出版的所有类型书籍，并可能出现在任何合适的 Springer 系列丛书中。

#v(0.4em)
#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 11pt)[编辑委员会]

#v(0.3em)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #set text(size: 9.4pt)
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.28em, align: (left + top, left + top),
    [Mark F. Hamilton（主席）], [德克萨斯大学奥斯汀分校],
    [James Cottingham], [科伊学院],
    [Timothy F. Duda], [伍兹霍尔海洋研究所],
    [Robin Glosemeyer Petrone], [Threshold Acoustics],
    [William M. Hartmann（当然成员）], [密歇根州立大学],
    [Darlene R. Ketten], [波士顿大学],
    [James F. Lynch（当然成员）], [伍兹霍尔海洋研究所],
    [Philip L. Marston], [华盛顿州立大学],
    [Arthur N. Popper（当然成员）], [马里兰大学],
    [Christine H. Shadle], [Haskins 实验室],
    [G. Christopher Stecker], [Boys Town 国家研究医院],
    [Stephen C. Thompson], [宾夕法尼亚州立大学],
    [Ning Xiang], [伦斯勒理工学院],
  )
]

#h1[关于主编]

*Christine Erbe* 拥有德国多特蒙德大学物理学硕士学位和加拿大不列颠哥伦比亚大学地球物理学博士学位。她曾担任加拿大渔业与海洋部研究科学家、JASCO 应用科学澳大利亚公司主任；在短暂从事高中教育工作后，重返学术界，担任科廷大学（澳大利亚西澳州珀斯）海洋科学与技术中心主任。Christine 的研究兴趣包括水下声音（生物源、非生物源和人为源）、声传播、信号处理以及噪声对海洋动物的影响。她是美国声学学会会士，曾任美国声学学会动物生物声学技术委员会主席，以及“噪声对水生生物的影响”国际系列会议主席。

*Jeanette A. Thomas*（已故）于 1979 年获得明尼苏达大学生态学与进化生物学博士学位，研究课题为南极威德尔海豹的水下发声。她曾担任哈布斯—海洋世界研究所（美国加利福尼亚州圣迭戈）生物声学实验室主任、海军海洋系统中心（美国夏威夷州凯卢阿）高级科学家，以及西伊利诺伊大学（WIU；美国伊利诺伊州马科姆）生物学教授；在那里，她与谢德水族馆（美国伊利诺伊州芝加哥）合作建立了生物学硕士学位项目。2000 年，她开发了 WIU 动物园与水族馆研究研究生证书课程。Jeanette 通过 WIU 获得了多项奖项：杰出教师讲师、杰出研究员和杰出校友。Jeanette 曾任海洋哺乳动物学会主席（1994—1996）以及《Aquatic Mammals》编辑（2000—2009）。
