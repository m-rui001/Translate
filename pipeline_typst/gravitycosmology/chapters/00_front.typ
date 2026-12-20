#import "../template.typ": *

// 前置部分：序言、前言、致谢、贡献者、缩写表

#heading(level: 1, outlined: false, bookmarked: true)[序言]

#align(center)[
  #text(size: 9.6pt, fill: luma(95))[Jocelyn Bell Burnell　牛津大学，英国牛津]
]

也许每一代人都会这样说或这样感觉，但眼下似乎正是天体物理学与宇宙学取得多重突破的时代。当然，更新、更好的设备会带来更新、更好的数据。有些结果在意料之中，有些却令人吃惊，甚至与我们（也许是不自觉地）作出的假设相矛盾。新窗口的开启——例如引力辐射的探测——可能证实了我们中的一些人（少数人！）早已相信其存在且可被观测到的东西，但反过来又会揭示出意料之外的现象。这些意外之物可能是物理实体，也可能是看待旧理论的新角度，甚至是对某种怀疑的确认：我们钟爱的理论需要扩展或重大修正。

学习新事物可能很艰难，但对从事科研的科学家而言，这已被视为生命中不可或缺的一部分。请注意，我并没有说这是“正常生活”的一部分，因为事后回看，这往往是一个转折点：一个在原地空转心思的地方，却由此开辟出新的道路、新的探究方向和新的理解。我们中的许多人大概都能指出这样的时刻——某扇窗、某道鸿沟就此打开。

这本论文集将激发思考、揭示问题、引发思索，甚至可能带来惊讶与赞叹。所有这些都是新想法、新理论和新理解的起点。愿它也能激发跳出框架的思维，并催生出结出新果实的新枝。

#v(0.5em)
#align(right)[
  #text(size: 9.8pt)[2023 年 4 月　　Jocelyn Bell Burnell]\
  #text(size: 9.2pt, fill: luma(90))[牛津大学，英国牛津]
]

#heading(level: 1, outlined: false, bookmarked: true)[前言]

新冠疫情期间，线上研讨会与会议日益流行。我们借此机会建立了一个线上“伦敦—奥尔登堡相对论研讨会”系列，至今仍每周举行。

从一开始，我们的目标就有两层：(a) 为高年级本科生和研究生提供关于引力领域近期激动人心进展的入门报告；(b) 让这一研究领域中女性的工作更加可见。自研讨会系列启动以来，我们一直成功邀请到优秀的女性报告人。由此萌生了一个想法：把这些往往极具教学性和洞见的报告整理成文，提供给更广泛的读者。

本书全部由女性撰写，突出展现了女性科学家在宇宙学、天体物理学与引力研究中所作出的一些极具现实意义的贡献。

#v(0.5em)
#align(right)[
  #text(size: 9.8pt)[英国伦敦　　Betti Hartmann]\
  #text(size: 9.8pt)[德国奥尔登堡　　Jutta Kunz]\
  #text(size: 9.2pt, fill: luma(90))[2023 年 7 月]
]

#heading(level: 1, outlined: false, bookmarked: true)[致谢]

BH 谨感谢她所有亲密家人过去数十年间持续不断的支持与帮助，尤其是她的父母 Elisabeth 与 Gerhard——他们从未有机会接受高等教育，却甘冒风险让她去追求。也感谢她所有的挚友，他们常常给予她鼓励、支持与智慧——她离不开他们。感谢她过去数十年中有幸合作过的所有研究者。同时，衷心感谢为本书撰稿的所有科学家，是你们让本书得以问世。

JK 衷心感谢她的家人——丈夫 Gerhard 以及女儿 Esther 和 Sandra——多年来的爱、支持与理解。她也诚挚感谢所有老师和同事的支持，尤其是在做物理在年轻女性中还不那么常见的年代，在周围榜样寥寥无几的时候。此外，她非常想感谢多年来所有的合作者和学生：与他们共事，并在科学上共同取得进步，对她而言是一段美妙的经历；她十分享受在这条激动人心的道路上有他们相伴。

BH 与 JK 还要感谢 Jens-Christian Drawer 协助本书的 LaTeX 排版工作。

#heading(level: 1, outlined: false, bookmarked: true)[贡献者]

#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.78em, spacing: 0.72em)
  #set text(size: 9.8pt)
  #grid(columns: (1fr, 1.6fr), column-gutter: 1.2em, row-gutter: 0.52em,
    text(weight: "bold")[Bahareh Azad], [奥尔登堡大学物理研究所，德国奥尔登堡],
    text(weight: "bold")[Roopkatha Banerjee], [印度科学研究所计算与数据科学系，印度班加罗尔],
    text(weight: "bold")[Nele Callebaut], [科隆大学理论物理研究所，德国科隆],
    text(weight: "bold")[Carla Cederbaum], [图宾根大学数学系，德国图宾根],
    text(weight: "bold")[Celia Escamilla-Rivera], [墨西哥国立自治大学核科学研究所，墨西哥城],
    text(weight: "bold")[Melanie Graf], [图宾根大学数学系，德国图宾根；汉堡大学数学系，德国汉堡],
    text(weight: "bold")[Ruth Gregory], [伦敦国王学院物理系，英国伦敦],
    text(weight: "bold")[Merce Guerrero], [巴塞罗那自治大学物理系，西班牙巴塞罗那],
    text(weight: "bold")[Fech Scen Khoo], [奥尔登堡大学物理研究所，德国奥尔登堡],
    text(weight: "bold")[Sayantani Lahiri], [不来梅大学应用空间技术与微重力中心（ZARM），德国不来梅],
    text(weight: "bold")[Petya Nedkova], [索非亚大学物理学院，保加利亚索非亚],
    text(weight: "bold")[Laura L. Parrilla], [墨西哥国立自治大学核科学研究所，墨西哥城],
    text(weight: "bold")[Suparna Roychowdhury], [圣泽维尔学院物理系，印度加尔各答],
    text(weight: "bold")[Lara Sousa], [波尔图大学天体物理中心；天体物理与空间科学研究所；波尔图大学理学院物理与天文学系，葡萄牙波尔图],
    text(weight: "bold")[Aneta Wojnar], [马德里康普顿斯大学理论物理系，西班牙马德里],
  )
]

#heading(level: 1, outlined: false, bookmarked: true)[缩写表]

#{ 
  let items = (
    ("ADM", "Arnowitt–Deser–Misner"),
    ("AdS", "反 de Sitter 时空"),
    ("BBN", "大爆炸核合成"),
    ("BH", "黑洞"),
    ("BTZ", "Bañados–Teitelboim–Zanelli"),
    ("CDL", "Coleman–de Luccia"),
    ("CFT", "共形场论"),
    ("CMB", "宇宙微波背景"),
    ("CMC", "常平均曲率"),
    ("CRTBP", "圆型限制性三体问题"),
    ("dS", "de Sitter 时空"),
    ("EHT", "事件视界望远镜"),
    ("EIH", "Einstein–Infeld–Hoffmann"),
    ("EOM", "运动方程"),
    ("EOS", "状态方程"),
    ("FHP", "Fodor–Hoenselaers–Perjés"),
    ("FLI", "快 Lyapunov 指标"),
    ("FLRW", "Friedmann–Lemaître–Robertson–Walker"),
    ("FV", "假真空"),
    ("GALI", "广义对齐指标"),
    ("GR", "广义相对论"),
    ("GRMHD", "广义相对论磁流体力学"),
    ("GW", "引力波"),
    ("HR", "Hertzsprung–Russell"),
    ("IR", "红外"),
    ("ISCO", "最内稳定圆轨道"),
    ("JLMS", "Jafferis–Lewkowycz–Maldacena–Suh"),
    ("JNW", "Janis–Newman–Winicour"),
    ("KAM", "Kolmogorov–Arnold–Moser"),
    ("LCE", "Lyapunov 特征指数"),
    ("LE", "Lane–Emden"),
    ("LIGO", "激光干涉引力波天文台"),
    ("LISA", "激光干涉空间天线"),
    ("LM", "Lewkowycz–Maldacena"),
    ("M87", "梅西耶 87"),
    ("MG", "修正引力"),
    ("MIS", "Müller–Israel–Stewart"),
    ("MLEE", "修正 Lane–Emden 方程"),
    ("MLE", "最大 Lyapunov 指数"),
    ("ODE", "常微分方程"),
    ("PDE", "偏微分方程"),
    ("PMS", "主序前"),
    ("PN", "后牛顿"),
    ("RMS", "均方根"),
    ("RT", "Ryu–Takayanagi"),
    ("QFT", "量子场论"),
    ("QNM", "准正态模"),
    ("RTBP", "限制性三体问题"),
    ("SALI", "小对齐指标"),
    ("SM", "标准模型"),
    ("SMBH", "超大质量黑洞"),
    ("STCMC", "时空常平均曲率"),
    ("STT", "标量—张量理论"),
    ("TFD", "热场双态"),
    ("TV", "真真空"),
    ("UCO", "超致密天体"),
    ("UV", "紫外"),
    ("VOS", "速度相关单尺度"),
    ("WD", "白矮星"),
  )
  set text(size: 9.4pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  grid(columns: (4.2em, 1fr, 4.2em, 1fr), column-gutter: 0.7em, row-gutter: 0.36em,
    ..items.map(((a, b)) => (text(font: ("Times New Roman",), weight: "bold")[#a], b)).flatten()
  )
}
