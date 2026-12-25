#import "../template.typ": *

#h1[致谢与序言]

#block(above: 1.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #text(size: 9.4pt, fill: luma(55))[本部分收录原书的献词、两篇序言、前言、利益冲突声明、致谢、作者与审稿人名单以及缩写表。各篇标题沿用原文。]
]

= 前　言（一）

多年来，学习分析及其姊妹社群教育数据挖掘已经成熟为一个领域：越来越多的学者与实践者携手合作，探索有哪些最佳方法来分析关于学习者及其学习的大量数据。这催生了越来越多的手册与在线课程。然而，此前没有哪份资源专注于为如何开展学习分析中各类分析提供逐步教程。Saqr 与 López-Pernas 及其同仁所著的本书填补了这一重要空白：它提供了清晰简洁的逐步教程，并结合对每一步为何必要的高层次解释。因此，本书是对该领域的重要贡献，我相信许多学习者——无论是初入领域的新手，还是希望学习一种新方法的、经验相对丰富的实践者——都会发现它极具价值。

#v(0.5em)
#grid(
  columns: (1fr, auto),
  align: (left + bottom, right + bottom),
  [教育科学与计算机科学教授#v(0.2em)宾夕法尼亚大学],
  [Ryan Baker],
)

#v(1.2em)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
  #set text(size: 9.2pt, fill: luma(55))
  编者注：Ryan Baker 是学习分析领域的奠基学者之一，宾夕法尼亚大学教育研究生院教授，长期从事教育数据挖掘与学习分析研究。
]

= 前　言（二）

我与学习分析的初次相遇是出乎意料的。2010 年 6 月初与 George Siemens 的一次简短交谈，开启了一段改变我人生的旅程，并对许多人产生了持久影响。George 提议共同组织一场关于“学习分析”的会议，那是我第一次听到这个说法。这个词深深引起了我的共鸣，与我在 2000 年代中期与 Jelena Jovanovic、Chris Brooks、Marek Hatala、Griff Richards、Gord McCalla、Colin Knight 等加拿大 LORNET 研究网络同事的合作经历遥相呼应。

怀着合作的兴奋，我起初对 George 要在 2010 年 9 月前组织好会议的目标还是有些怀疑。不过，我逐渐欣赏他迅速落实想法的热情。我们最终重新联系并商定了 2011 年 2 月下旬的会期，多出了六个月时间。尽管仍然紧张，我低估了它的潜在影响。这段经历以最积极的方式证明我错了，我永远感激亲密的朋友 George 那坚定不移的远见与信念。

我们组织的会议——第一届学习分析与知识国际会议（LAK）——于 2011 年 2 月底至 3 月初在加拿大班夫举行。严寒的气温（–35 °C）与会议的热烈活力相互映衬。会议吸引了大量听众，促成了一个开放、充满活力、富有成效且具有变革意义的研究者与实践者社群。这次会议常被视为学习分析的诞生，而我们在会议论文集主席致辞中使用的定义至今仍被该领域广泛采用。

学习分析如今已成为一个成熟的领域。从我们早期的交谈开始，我们就一直强调方法的重要性。我的挚友兼尊敬的同事 Shane Dawson 是学习分析研究协会的联合创始人、领域先驱，他首先把学习分析称为一个“拼装领域”（bricolage field）——一个从数据科学、人工智能、网络科学、心理学、心理测量学、社会学和自然语言处理中借用方法与理论的领域。

作为《学习分析杂志》（Journal of Learning Analytics）的创刊主编，Shane 和我认识到需要介绍和推广多样化的学习分析方法。这促使我们与当时的教育数据挖掘国际学会主席 Mykola Pechenizkiy 合作，编辑了一期关于学习分析教程的专题，收录了五篇关于不同方法的论文。这些基于最初两届学习分析暑期学院教程与工作坊的论文，成为该刊影响最大的出版物之一。它证明了学习分析方法教程的需求。然而，八年过去了，考虑到人工智能及其所驱动方法的飞速进步，这是一段相当长的时间。

因此，我非常高兴看到由 Mohammed Saqr 和 Sonsoles López-Pernas 编辑的《学习分析方法与教程》问世。这本恰逢其时的书回应了学习分析中的一个关键需求。

本书为各种经验水平的研究者与实践者提供了数据分析方法的综合指南。它从基础讲起，通过数据清洗与探索等章节，让初学者掌握 R 编程与数据分析技能。这些技能是理解学生数据并为进一步分析做准备的基础。即便对专家而言，本书也提供了高级方法，同时强调这些技术在高等教育之外的广泛适用性。

本书的核心探索了各种分析途径。机器学习方法得到了应有的关注，包括对常用方法的介绍——具体来说就是预测建模和聚类。预测建模在学习分析中常用于识别风险学生，或通过分析过去的数据模式来对在线讨论进行分类，从而能够及早干预，为不同学习进度的学生提供支持。聚类分析是另一种机器学习技术，它根据相似特征、行为或学习成果对学生进行分组，常用于分析不同学习环境中的学习策略，并能为教育者提供宝贵的洞见，以便针对多样化学生需求定制教学支持。

我们早已认识到学习的动态本质——许多学习过程是随时间展开的。这凸显了在学习分析中引入时序分析方法的必要性。我很高兴看到本书提供了关于各种时序方法的丰富指南，用于分析学习与学习者数据中事件的顺序和时机。序列分析和过程挖掘等技术利用学生活动的轨迹数据来理解学习如何随时间展开。这对于研究诸如学生在整个项目中的投入度等纵向过程，或解释个别学习和小组学习活动中认知与元认知过程之间的联系至关重要。

自学习分析早期以来，网络分析一直是一种突出的方法论途径。本书出色地涵盖了网络分析方法，探索关于学习者与学习环境数据的关系层面。通过考察学习者、教师与主题之间的互动，研究者与实践者可以理解协作模式并识别学生社区。将这些方法与时序分析结合，还能进一步探索这些关系如何随时间演变。本书还涵盖了定量民族志的最新进展，介绍了认知网络分析与有序网络分析——近年来我与合作者广泛使用的两种技术。

我最近一直在倡导在学习分析与心理测量学之间建立更紧密的合作纽带。心理测量学是一门成熟的学科，能为学习分析提供许多相关方法。具体而言，心理测量学可以帮助我们解决学习分析中关注不足的问题——信度与效度。如果不解决这些问题，学习分析可能会受到损害。因此，我很高兴本书的最后一部分深入探讨了心理测量学——一个研究心理构念（如元认知）与可观测数据（如测验分数）之间关系的领域。本书探讨了因子分析和结构方程模型等技术，帮助研究者检验关于这些关系的假设与理论。掌握这些方法后，学习分析研究者与实践者能够从学生数据中获得宝贵的洞见，以改进学习体验与结果。

必须赞扬本书的编者和各章作者对学习分析所作的宝贵贡献。本书的突出之处在于，它为所介绍的每一种方法都提供了示例源代码。读者可以直接使用这些代码，针对书中精心介绍的众多重要学习方法，亲手构建实践技能。本书可直接用于任何关于学习分析的硕士或研究生课程。我真希望三年前我们在莫纳什大学开发学习分析研究生证书课程时就有这本书；其中许多章节本可以直接用作该证书课程的一部分。而且，我很容易预见，世界各地许多类似项目都将从这本出色的书中大受裨益。本书同样适合教育机构、学校或产业界中想要培养基础数据分析技能，或用自己尚未使用过的方法提升技能的实践者与研究者。

整个学习分析社群因本书而变得更加丰富。为此，我们要向本书编者 Mohammed Saqr 和 Sonsoles López-Pernas 的非凡领导力与远见致以深切感谢！

#v(0.5em)
#grid(
  columns: (1fr, auto),
  align: (left + bottom, right + bottom),
  [学习分析杰出教授#v(0.2em)人类中心计算系研究主任#v(0.2em)学习分析中心主任#v(0.2em)莫纳什大学，澳大利亚克莱顿],
  [Dragan Gašević],
)

#h1[前　言]

学习分析是一门快节奏的学科，处于前沿方法进展与理论创新的交叉点。大多数方法早在学习分析领域诞生之前就已出现，并继续在不同学科中被发展和推进。因此，研究者和学生不得不在来自若干领域的零散文献中穿行，并学会如何应用这些方法。且不说确定可以使用哪些文献或指南的困难，这类书籍中仍有许多方法论问题未得到解答——当然，这是因为此类文献是为其他学科准备的，所提供的案例研究往往并不相关。

作为学习分析研究者，我们自己也曾经历这些困难。学习一种新方法需要多次尝试，寻找答案也相当不易。与来自学习分析和其他领域（如统计学和方法论）的研究者合作，帮助我们走过了这些困难。在许多情况下，我们会联系统计学家或软件包开发者来帮助解决问题，或合作撰写论文。随着论文的发表，我们收到了许多研究者询问技术细节的邮件。我们清楚地意识到，学习分析方法需要一个文档完善的资源。事实上，这正是本书编者——我们两人——相识的缘由。Sonsoles 当时正在瑞典访学，Mohammed 在那里工作，她想对从一门编程课程收集的数据集开展学习分析研究。由于缺乏任何能帮助她起步探索这一新兴领域的资源，她寻求了合作。从那以后，我们共同参与了诸多项目，走过了一段有趣的旅程。

资源的缺乏和方法论指导的缺失在当时是一个问题，今天仍然是。我们认为，学习分析的艰辛旅程不应由每个人独自承受，于是决定借助社群以及合作者的力量来打造这一资源。经过一年多的密集工作，成果如今呈现在您手中。我们希望，通过提供一份学生、研究者和实践者都能使用的信息丰富的资源，我们为学习分析领域作出了贡献。

在本书中，我们力图涵盖 R 作为编程语言的全部基础，以及数据清洗、数据统计和数据操作的基础。这样，我们想为新人提供一个进入该领域的轻松入口。我们也力图尽可能全面，收录几乎所有主要方法。对于每种方法，我们都从基础讲起，解释主要概念、基本技术和基础函数。在后续章节中，我们则深入介绍处于方法论创新前沿的高级方法。我们还使用了真实的学习分析数据，并使其可供研究者随时获取。为此，我们与享誉世界的研究者、软件包开发者以及其他领域的方法论专家合作，为那些难以找到资源的崭新主题提供了一份前所未有的资料。

我们希望读者能将本书作为学习分析方法的指南而从中获益，看到数据驱动的洞见如何惠及教育者、学习者和研究者。

#v(0.8em)
#grid(
  columns: (1fr, auto),
  align: (left + bottom, right + bottom),
  [芬兰约恩苏],
  [Mohammed Saqr#v(0.2em)Sonsoles López-Pernas],
)

#h1[利益冲突声明]

作者声明就本书内容不存在任何相关的利益冲突。

#h1[致　谢]

我们感谢所有为本书问世付出辛勤工作的人：各位作者花费宝贵时间编写这些章节，把他们的专业知识带给学习分析的广大读者；来自其他领域的作者们做得非常出色，努力理清自己接触不多的概念，向与他们习惯的受众完全不同的读者介绍其方法。

我们同样感谢各位审稿人提供的宝贵反馈，使各章得以完善和改进。

特别感谢各位副主编，他们在过去一年里与我们通力合作，处理了如此大量的章节并完成了同行评审工作。

我们谨对芬兰科学院（芬兰研究理事会）对 TOPEILA 项目（决定编号 350560，由 Mohammed Saqr 获得）的慷慨资助表示感谢。

最后，感谢东芬兰大学的慷慨资助，特别感谢 Markku Tukianen 和 Kari Lehtinen，他们使本书得以向所有人开放获取。

#h1[作者与审稿人名单]

#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #set text(size: 9.4pt)
  #text(font: sans, weight: "bold", fill: accent)[编者]\
  Mohammed Saqr（东芬兰大学，芬兰约恩苏）；Sonsoles López-Pernas（东芬兰大学，芬兰约恩苏）

  #text(font: sans, weight: "bold", fill: accent)[副主编]\
  Miguel Ángel Conde-González（莱昂大学，西班牙莱昂）；Rogers Kaliisa（奥斯陆大学，挪威奥斯陆）；Kamila Misiejuk（卑尔根大学，挪威卑尔根）

  #text(font: sans, weight: "bold", fill: accent)[作者]\
  Emorie Beck（加州大学戴维斯分校，美国加州戴维斯）；Javier Conde（马德里理工大学，西班牙马德里）；Miguel Ángel Conde-González（莱昂大学，西班牙莱昂）；Carlos Cuenca-Enrique（马德里理工大学，西班牙马德里）；Laura Del-Río-Carazo（马德里理工大学，西班牙马德里）；Marion Durand（东芬兰大学，芬兰约恩苏）；Merja Heinäniemi（东芬兰大学，芬兰库奥皮奥）；Jouni Helske（于韦斯屈莱大学，芬兰于韦斯屈莱）；Satu Helske（图尔库大学，芬兰图尔库）；Ángel Hernández-García（马德里理工大学，西班牙马德里）；Rogers Kaliisa（奥斯陆大学，挪威奥斯陆）；Jelena Jovanovic（贝尔格莱德大学，塞尔维亚贝尔格莱德）；Joran Jongerling（蒂尔堡大学，荷兰蒂尔堡）；Juho Kopra（东芬兰大学，芬兰约恩苏）；Sonsoles López-Pernas（东芬兰大学，芬兰约恩苏）；Kamila Misiejuk（卑尔根大学，挪威卑尔根）；Keefe Murphy（梅努斯大学，爱尔兰梅努斯）；Gilbert Ritschard（日内瓦大学，瑞士日内瓦）；A. R. Ruis（威斯康星大学麦迪逊分校，美国威斯康星州麦迪逊）；Mohammed Saqr（东芬兰大学，芬兰约恩苏）；Marieke J. Schreuder（鲁汶大学，比利时鲁汶）；Luca Scrucca（佩鲁贾大学，意大利佩鲁贾）；Matthias Studer（日内瓦大学，瑞士日内瓦）；David Shaffer（威斯康星大学麦迪逊分校，美国威斯康星州麦迪逊）；Zachari Swiecki（莫纳什大学，澳大利亚克莱顿）；Yuanru Tan（威斯康星大学麦迪逊分校，美国威斯康星州麦迪逊）；Santtu Tikka（于韦斯屈莱大学，芬兰于韦斯屈莱）；Adrienne Traxler（哥本哈根大学，丹麦哥本哈根）；Leonie V. D. E. Vogelsmeier（蒂尔堡大学，荷兰蒂尔堡）

  #text(font: sans, weight: "bold", fill: accent)[审稿人]\
  Gökhan Akçapınar（哈斯特帕大学，土耳其安卡拉）；Daniel Amo-Filva（拉蒙·尤依大学，西班牙巴塞罗那）；Enrique Barra（马德里理工大学，西班牙马德里）；Umar Bin Qushem（图尔库大学，芬兰图尔库）；Manuel Castejón-Limas（莱昂大学，西班牙莱昂）；Javier Conde（马德里理工大学，西班牙马德里）；Tudor Cristea（埃因霍温理工大学，荷兰埃因霍温）；Laura Del-Río-Carazo（马德里理工大学，西班牙马德里）；Ramy Elmoazen（东芬兰大学，芬兰约恩苏）；Dilrukshi Gamage（东京工业大学，日本东京）；Brian P. Godor（鹿特丹伊拉斯姆斯大学，荷兰鹿特丹）；Francisco José García Peñalvo（萨拉曼卡大学，西班牙萨拉曼卡）；Sami Heikkinen（拉赫蒂应用科学大学，芬兰拉赫蒂）；Rogers Kaliisa（奥斯陆大学，挪威奥斯陆）；Qinyi Liu（对外经济贸易大学，中国北京）；Sonsoles López-Pernas（东芬兰大学，芬兰约恩苏）；Kamila Misiejuk（卑尔根大学，挪威卑尔根）；Andrés Munoz-Arcentales（马德里理工大学，西班牙马德里）；Nicolae Nistor（慕尼黑大学，德国慕尼黑）；Merlijn Olthof（拉德堡德大学，荷兰奈梅亨）；Dijana Oreški（萨格勒布大学，克罗地亚萨格勒布）；Sambit Praharaj（波鸿鲁尔大学，德国波鸿）；Miroslava Raspopović Milić（贝尔格莱德城市大学，塞尔维亚贝尔格莱德）；Mohammed Saqr（东芬兰大学，芬兰约恩苏）；Yuanru Tan（威斯康星大学麦迪逊分校，美国威斯康星州麦迪逊）；Santtu Tikka（于韦斯屈莱大学，芬兰于韦斯屈莱）；Tiina Törmänen（奥卢大学，芬兰奥卢）；Adrienne Traxler（哥本哈根大学，丹麦哥本哈根）；Daphne van de Bongardt（鹿特丹伊拉斯姆斯大学，荷兰鹿特丹）；Thijs Vroegh（荷兰 eScience 中心，荷兰阿姆斯特丹）；Jin Zhou（华中师范大学，中国湖北武汉）
]

#h1[缩略语表]

#datatable(
  ([缩略语], [英文全称], [中文释义]),
  (
    ([AGNES], [Agglomerative Nesting], [凝聚嵌套算法]),
    ([AHC], [Agglomerative Hierarchical Clustering], [凝聚层次聚类]),
    ([AIC], [Akaike Information Criterion], [赤池信息准则]),
    ([ANOVA], [Analysis of Variance], [方差分析]),
    ([ASW], [Average Silhouette Width], [平均轮廓宽度]),
    ([AUC], [Area Under the Curve], [曲线下面积]),
    ([BIC], [Bayesian Information Criterion], [贝叶斯信息准则]),
    ([DFG], [Directly Follows Graph], [直接跟随图]),
    ([DIANA], [Divisive Analysis], [分裂分析]),
    ([DNA], [Deoxyribonucleic Acid], [脱氧核糖核酸]),
    ([ECTS], [European Credit Transfer System], [欧洲学分转换系统]),
    ([EEG], [Electroencephalogram], [脑电图]),
    ([EFA], [Exploratory Factor Analysis], [探索性因子分析]),
    ([EM], [Expectation-Maximization], [期望最大化]),
    ([ENA], [Epistemic Network Analysis], [认知网络分析]),
    ([FMM], [Finite Mixture Model], [有限混合模型]),
    ([FN], [False Negative], [假阴性]),
    ([FP], [False Positive], [假阳性]),
    ([GBTM], [Growth-Based Trajectory Model], [基于增长的轨迹模型]),
    ([GMM], [Gaussian Mixture Modeling], [高斯混合建模]),
    ([GPA], [Grade Point Average], [平均绩点]),
    ([HMM], [Hidden Markov Model], [隐马尔可夫模型]),
    ([ICL], [Integrated Complete Likelihood], [综合完全似然]),
    ([IDE], [Integrated Development Environment], [集成开发环境]),
    ([IP], [Internet Protocol], [互联网协议]),
    ([IQR], [Interquartile Range], [四分位距]),
    ([JPEG], [Joint Photographic Experts Group], [联合图像专家组]),
    ([KMO], [Kaiser-Meyer-Olkin], [KMO 检验]),
    ([KMS], [Knowledge Management System], [知识管理系统]),
    ([LA], [Learning Analytics], [学习分析]),
    ([LATUX], [Learning Awareness Tools–User eXperience], [学习感知工具—用户体验]),
    ([LCA], [Latent Class Analysis], [潜在类别分析]),
    ([LCP], [Longest Common Prefix], [最长公共前缀]),
    ([LCS], [Longest Common Subsequence], [最长公共子序列]),
    ([LMS], [Learning Management System], [学习管理系统]),
    ([LPA], [Latent Profile Analysis], [潜在剖面分析]),
    ([MAE], [Mean Absolute Error], [平均绝对误差]),
    ([MAP], [Maximum A Posteriori], [最大后验]),
    ([MAR], [Missing at Random], [随机缺失]),
    ([MBC], [Model-Based Clustering], [基于模型的聚类]),
    ([MDS], [Multidimensional Scaling], [多维缩放]),
    ([MHMM], [Mixture Hidden Markov Model], [混合隐马尔可夫模型]),
    ([MI], [Multiple Imputation], [多重插补]),
    ([ML], [Maximum Likelihood], [最大似然]),
    ([MLE], [Maximum Likelihood Estimation], [最大似然估计]),
    ([MLR], [Robust Maximum Likelihood], [稳健最大似然]),
    ([MM], [Markov Model], [马尔可夫模型]),
    ([MMM], [Mixture Markov Model], [混合马尔可夫模型]),
    ([MOOC], [Massive Open Online Course], [大规模开放在线课程]),
    ([MPQ], [Multicultural Personality Questionnaire], [多元文化人格问卷]),
    ([MULAS], [Model of User-Centered Learning Analytics Systems], [以用户为中心的学习分析系统模型]),
    ([OM], [Optimal Matching], [最优匹配]),
    ([ONA], [Ordered Network Analysis], [有序网络分析]),
    ([PAM], [Partitioning Around Medoids], [围绕中心点的划分]),
    ([RF], [Random Forest], [随机森林]),
    ([RMSE], [Root Mean Square Error], [均方根误差]),
    ([RMSEA], [Root Mean Square Error of Approximation], [近似误差均方根]),
    ([ROC], [Receiver Operating Characteristic], [受试者工作特征]),
    ([RSS], [Really Simple Syndication], [简易信息聚合]),
    ([SD], [Standard Deviation], [标准差]),
    ([SEM], [Structural Equation Modeling], [结构方程模型]),
    ([SNA], [Social Network Analysis], [社会网络分析]),
    ([SRL], [Self-Regulated Learning], [自我调节学习]),
    ([SRMR], [Standardized Root Mean Square Residual], [标准化残差均方根]),
    ([TAM], [Technology Acceptance Model], [技术接受模型]),
    ([TWCSS], [Total Within-Cluster Sum-of-Squares], [簇内总平方和]),
    ([TN], [True Negative], [真阴性]),
    ([TP], [True Positive], [真阳性]),
    ([TSS], [Total Sum of Squares], [总平方和]),
    ([VIF], [Variance Inflation Factor], [方差膨胀因子]),
    ([WCTD], [Within-Cluster Total Distance], [簇内总距离]),
  ),
  widths: (auto, 1fr, auto),
  size: 8.6pt,
)
