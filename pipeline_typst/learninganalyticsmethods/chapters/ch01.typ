#import "../template.typ": *

#chead("1", [用学习分析方法捕捉学习过程的丰富性与多样性])

#authorline[Sonsoles López-Pernas、Kamila Misiejuk、Rogers Kaliisa、Miguel Ángel Conde-González、Mohammed Saqr]

#affil[
  S. López-Pernas（通讯作者）· M. Saqr：东芬兰大学计算学院，芬兰约恩苏；电子邮箱：sonsoles.lopez\@uef.fi。\
  K. Misiejuk：学习科学与技术中心（SLATE），挪威卑尔根大学，挪威卑尔根。\
  R. Kaliisa：奥斯陆大学教育系，挪威奥斯陆。\
  M. Á. Conde-González：机器人研究组，莱昂大学工程学院，西班牙莱昂。
]

= 1　引言

学习分析领域的正式诞生通常被追溯到 2011 年第一届学习分析与知识会议（Learning Analytics & Knowledge Conference），会上提出了被广泛使用的定义：“为了理解和优化学习及其发生环境而对学习者及其情境数据进行测量、收集、分析与报告” \[1\]。多年来，学习分析在范围、规模和多样性上不断扩展，吸引了来自不同背景的研究者，把若干学科汇聚到同一把伞下。与日俱增的兴趣带来了大量出版物、研究团队、专门机构以及大型项目的资助。尽管其他数据密集型领域在学习分析之前就已起步（例如 2007 年的学术分析和 2008 年的教育数据挖掘），但人们对这类方法——以及整个密切相关的领域——的兴趣，是在学习分析迅速普及之后才高涨起来的。学习分析处于教育与计算机科学的交叉点，同时延伸到统计学、心理测量学、计量经济学、数学和语言学等多个其他学科，这种独特的位置加速了该领域的成长与扩展。因此，学习分析研究者必须紧跟最新的方法论与计算进展，才能推动研究不断向前，这是一项至关重要的努力。现有方法的多样性与复杂性，可能让学习分析领域的新手和有经验的研究者都感到应接不暇。在开展学习分析研究时，研究者需要决定可以从学习者那里收集哪些数据、又必须收集哪些数据，才能回答其研究问题；需要理解并决定哪些分析方法适用于这些数据以及它们潜在的局限；还需要解释研究发现，并结合现有文献与学习理论将其置于具体情境之中。怀着陪伴研究者走完这一富有挑战性旅程的动机，本书旨在为研究者提供一份可供学习、查阅并迈出创新第一步的方法论指南。

本书所述的每一种方法都在学习分析诞生之前就已发展起来。例如，预测学生成绩可以追溯到近一个世纪以前 \[2\]，而用社会网络分析理解学生网络则可追溯到五十多年前 \[3\]。同样，过程挖掘、序列分析和马尔可夫模型也都可以追溯到学习分析领域诞生之前（例如 \[4–6\]）。这些方法不仅诞生于学习分析之外，而且至今仍在各自的相关领域中被不断发展、完善和推进。尽管如此，学习分析成功地利用了这些方法论进展以及日益丰富的数字数据、计算资源和数据科学，推动了教育领域的数据密集型研究，并把这一领域凝聚在一起 \[7\]。

催生学习分析领域的方法与学科的多样性，在本书各章的作者名单中体现得淋漓尽致：其中既有 R 软件包的作者，也有方法与应用的专家，共同构成了最前沿的融合。在第一类中，有世界知名的序列分析专家 Gilbert Ritschard 和 Matthias Studer（日内瓦大学），他们是序列分析最核心的 R 软件包 TraMineR 的创造者。与之密切相关的是 Satu Helske 和 Jouni Helske（图尔库大学），他们开发了 seqHMM——一个面向序列数据混合隐马尔可夫模型的创新 R 软件包，拥有大量可视化与统计分析潜力。我们的作者名单还包括 Luca Scrucca（佩鲁贾大学），他是 mclust 的作者，这是使用高斯有限混合模型进行分类和密度估计的最广泛使用的聚类软件包之一；以及 Keefe Murphy（梅努斯大学），他创建了多个 R 软件包，例如用于带协变量的高斯简约聚类模型的 MoEClust。作者名单还包括 David Shaffer（威斯康星大学麦迪逊分校），他是 rENA（用于认知网络分析的 R 软件包）的创造者，以及其他 rENA 和有序网络分析团队的成员：Yuanru Tan 和 Andrew Ruis（威斯康星大学麦迪逊分校）以及 Zachari Swiecki（莫纳什大学）。我们还有 Leonie V.D.E. Vogelsmeier（蒂尔堡大学），她是 lmfa 的作者，这是一个用于潜在马尔可夫因子分析的创新 R 软件包，提供转移因子分析和混合因子分析。我们有 Santtu Tikka（于韦斯屈莱大学），他是用于动态多变量面板模型的 dynamite R 软件包的作者。此外，作者中还有多个领域的知名方法论专家：Joran Jongerling（蒂尔堡大学）、Emorie Beck（加州大学戴维斯分校）、Merja Heinäniemi 和 Juho Kopra（东芬兰大学）以及 Marieke Schreuder（鲁汶大学）。最后，我们还倚重多位资深和新锐的学习分析研究者：Jelena Jovanović（贝尔格莱德大学）、Ángel Hernández-García、Javier Conde、Laura Del-Río-Carazo 和 Carlos Cuenca-Enrique（马德里理工大学）、Adrienne Traxler（哥本哈根大学）、Kamila Misiejuk（卑尔根大学）、Miguel Ángel Conde（莱昂大学）以及 Marion Durand（东芬兰大学）。此外，来自东芬兰大学的编者（Mohammed Saqr 和 Sonsoles López-Pernas）在学习分析研究方面有着悠久历史，长期运用多样化的方法开展跨学科研究，几乎涵盖学习分析的所有方法。

得益于作者背景与专业知识的广度与多样性，本书提供了一系列全面而深入的方法。每种方法都配有使用 R 编程语言的逐步教程，并基于真实数据集与案例研究展开。本书从入门部分开始，帮助读者尽快熟悉 R 编程语言，内容涵盖语言基础、数据预处理、基础统计学和数据可视化。接着转向经典的机器学习方法，例如应用于教育数据的预测与聚类。这些方法使读者能够预测学业成绩、辍学与风险学生，也能依据动机或投入度等特征将学生分组或划分为不同画像。随后是专门讨论时序方法的丰富篇章，包括序列分析、马尔可夫建模和过程挖掘，使读者能够充分利用轨迹日志数据所蕴含的无穷可能。之后本书讨论多种形式的网络分析，包括社会网络分析、认知网络分析、有序网络分析和时序网络。这些方法对于理解个体与概念之间的协作和关系至关重要，而协作与关系正是学习的关键方面。本书最后以心理测量学部分收尾，包括心理网络、因子分析和结构方程模型，它们是对自我报告数据等进行分析的基础工具。我们希望通过本书为读者提供一份学习分析方法的指南，展示数据驱动的洞见如何惠及教育者、学习者和研究者。

本书面向处于各个阶段的学习分析研究者（以及广义上的教育研究者）。它适合向领域新人——即使没有任何 R 经验——讲授，因为入门章节旨在让读者熟悉 R 编程与数据分析的基础。本书也涵盖了领域专家或广义数据科学专家可能感兴趣的高级方法。此外，书中所教授的的技能可以迁移到其他领域，即可以应用于教育之外的其他情境。

我们希望读者能发现本书作为学习分析方法指南的价值，并看到数据驱动的洞见如何使教育者、学习者和研究者共同受益。

= 2　本书的结构

== 2.1　入门章节

本书的第一部分为熟悉 R 编程语言以及全书将要分析的数据奠定基础。这一部分涵盖数据分析过程的基本步骤，例如数据预处理和探索性分析。在数据预处理阶段，教育数据被清洗并整理，以便进一步分析。从原始数据构建和概念化学习指标的许多关键决策，都是在这一学习分析过程的重要步骤中做出的。探索性分析使人能够及早发现有意义的現象，借助可视化或简单统计从数据中揭示这些現象。运用这些技术有助于明确深入分析的方向，并为选择更高级的分析方法提供指导。

#notebox[第 2 章　面向教育研究训练与应用的教育数据集精选 \[8\]][
  #text(size: 9.4pt)[作者：Sonsoles López-Pernas、Mohammed Saqr、Javier Conde、Laura Del-Río-Carazo]\
  由于本书的目标是提供一份关于如何实施学习分析方法的指南与教程，相关数据的使用是把这些方法置于学习分析研究情境中的关键方面。第 2 章以介绍学习分析中最相关的数据类型开篇，并提供了一系列精心整理的数据集，全书将用它们来说明各种方法。理解所考察的数据是解释本书所学的分析的关键步骤，因此读者应当熟悉本章描述的数据集，以便顺利跟随后续章节的教程。
]

#notebox[第 3 章　教育研究中的 R 入门 \[9\]][
  #text(size: 9.4pt)[作者：Santtu Tikka、Juho Kopra、Merja Heinäniemi、Sonsoles López-Pernas、Mohammed Saqr]\
  本书第一个教程式的章节介绍 R 编程的基础，重点放在 RStudio 集成开发环境和 tidyverse 编程范式上。R 语言已成为在学习分析领域开展数据分析的热门工具。本章涵盖数据类型与数据结构、控制结构、管道、函数、循环以及输入/输出操作等主题。学完本章，读者应对 R 编程基础有扎实的理解，并具备进一步学习数据整理与基础统计学等深入主题所需的工具。
]

#notebox[第 4 章　教育研究中数据清洗与整理的 R 方法 \[10\]][
  #text(size: 9.4pt)[作者：Juho Kopra、Santtu Tikka、Merja Heinäniemi、Sonsoles López-Pernas、Mohammed Saqr]\
  在学习了 R 编程语言的基础之后，第 4 章更进一步，向读者介绍数据整理，也就是数据清洗与预处理。数据整理是数据分析过程中的关键一步，在学习分析情境中尤其如此。本章介绍如何使用 R 进行数据整理，涵盖数据导入、清洗、操作与重塑等主题，重点关注整洁数据（tidy data）。具体而言，读者将学习如何从不同文件格式（如 CSV、Excel）读取数据、如何使用 dplyr 软件包操作数据以及如何使用 tidyr 软件包重塑数据。此外，本章还介绍组合多个数据源的技术。
]

#notebox[第 5 章　面向教育研究者的 R 入门统计学 \[11\]][
  #text(size: 9.4pt)[作者：Santtu Tikka、Juho Kopra、Merja Heinäniemi、Sonsoles López-Pernas、Mohammed Saqr]\
  统计学在学习分析中扮演基础性角色，为分析并理解学习环境产生的大量数据、可视化关系、检验假设以及进行比较提供了手段。第 5 章借助 R 介绍基本统计概念，涵盖集中趋势、变异性、相关与回归分析等主题。具体而言，读者将学习如何计算描述统计量、检验假设以及进行简单线性回归分析。本章还包含使用学习分析领域真实数据集的实例。学完本章，读者应扎实掌握学习分析中常用的基本统计概念与方法，并能在实践中使用 R 对学习数据进行统计分析。
]

#notebox[第 6 章　用 R 对教育数据进行可视化与报告 \[12\]][
  #text(size: 9.4pt)[作者：Sonsoles López-Pernas、Kamila Misiejuk、Santtu Tikka、Mohammed Saqr、Juho Kopra、Merja Heinäniemi]\
  数据可视化在学习分析研究中居于核心地位，是学习仪表板的基础，也是向利益相关者报告结果与洞见的主要方式。第 6 章引导读者使用知名的 R 软件包，为不同类型的数据集生成有意义且美观的可视化。书中将演示主要的可视化类型，并解释其用法与适用场景；同时详细讨论与学习相关的实例。例如，读者将学习如何可视化从学习管理系统提取的学习者日志，展示轨迹数据如何用于追踪学生的学习活动；读者还将学会生成包含汇总统计量的专业外观表格。
]

== 2.2　机器学习方法

下一部分介绍学习分析中一些经典的机器学习方法，它们可追溯到该领域的早期：预测建模与聚类分析。预测建模是一种监督学习方法，在学习分析研究中应用广泛，它通过分析过去的数据模式来预测学生未来的结果。聚类是一种无监督学习方法，用于发现数据中的相似模式，通常根据学生的个人特征、观测行为或学习结果对他们进行分组。这两种方法都被用于应对教育中的各种挑战，例如防止学生辍学、比较提高学业成绩的策略，或识别投入度不足的学生。此外，分析结果常被用来触发具体的干预措施，帮助学生取得成功，或基于特定指标提高对学生表现的关注。

#notebox[第 7 章　学习分析中的预测建模：R 中的机器学习方法 \[13\]][
  #text(size: 9.4pt)[作者：Jelena Jovanovic、Sonsoles López-Pernas、Mohammed Saqr]\
  预测学习者的课程表现自学习分析领域诞生以来一直是其核心主题。其背后的主要动机是识别有低学业成就风险的学习者，从而依据由学习者数据分析得出的干预策略为他们提供及时支持。为预测学生成功，文献中考察并报告了来自不同数据源的众多指标以及各种预测算法。第 7 章通过回顾以往工作中已操作化的主要目标、指标和算法，向读者介绍预测建模，并给出如何用 R 在学习分析中开展预测建模的逐步教程。教程演示了如何利用来自学习管理系统的学习轨迹预测学生成功，引导读者完成从数据准备到评估所构建模型的所有必要步骤。
]

#notebox[第 8 章　教育数据的基于相异度的聚类分析：R 比较教程 \[14\]][
  #text(size: 9.4pt)[作者：Keefe Murphy、Sonsoles López-Pernas、Mohammed Saqr]\
  第 8 章介绍学习分析研究中另一核心方法：聚类。聚类是一个集合术语，指旨在揭示数据中模式和子群的技术。发现学生之间的模式或差异，使教师和研究者能更好地理解学生的多样性及其学习过程，并针对不同需求提供支持。本章介绍基于相异度的聚类方法背后的理论，然后重点讨论一些最广泛使用的启发式相异度聚类算法，即 K 均值、K 中心点和凝聚层次聚类。本章还提供了选择最优簇数的方法，特别是能够指导在多种竞争方法之间选择聚类方案的准则，而不仅仅是针对给定方法选择簇数 K。所有内容都通过使用真实教育数据集的 R 教程进行详细演示。
]

#notebox[第 9 章　基于模型的聚类：以潜在剖面分析为例的 R 教程 \[15\]][
  #text(size: 9.4pt)[作者：Luca Scrucca、Mohammed Saqr、Sonsoles López-Pernas、Keefe Murphy]\
  第 9 章提出一种捕捉学生行为或表现中不同模式或子群的替代方法。假设存在一种代表全体学生总体的平均模式，就要求所测量的构念具有相同的因果机制、相同的发展模式，并以完全相同的方式影响学生。本章使用以人为中心的方法（有限高斯混合模型或潜在剖面分析）介绍基于模型的聚类，包括方法原理、簇数选择的指南、聚类结果的评价，以及附带代码和真实数据集的详细指南。教程部分展示如何通过识别潜在的或未观测到的簇来揭示投入度数据中的异质性。讨论部分阐述了结果的解释、基于模型聚类的优势，以及该方法与其他方法的比较。
]

== 2.3　时序方法

我们继续旅程，介绍学习分析中的时序方法。与仅基于事件或活动计数的方法不同，时序方法承认事件的顺序与时间性以及事件之间的转移，而这些正是学习的关键方面。时序方法日益受到关注，因为它们使研究者能够利用学生在使用教育技术时留下的轨迹日志数据，并研究纵向过程（例如整个学习项目）。这类方法源于社会科学，并被引入和改造到学习分析领域。我们提供了三章专注于序列分析，以及两章通过马尔可夫建模和过程挖掘进行转移分析。

#notebox[第 10 章　教育中的序列分析：原理、技术与 R 教程 \[16\]][
  #text(size: 9.4pt)[作者：Mohammed Saqr、Sonsoles López-Pernas、Satu Helske、Marion Durand、Keefe Murphy、Matthias Studer、Gilbert Ritschard]\
  序列分析是一种数据挖掘技术，在学习分析中日益受到重视。序列分析使研究者能够从序列数据中提取有意义的洞见，即总结学习数据的序列模式并将这些模式分类为同质群体。第 10 章通过学生在线活动序列轨迹日志数据的真实逐步示例，向读者介绍序列分析的技术与工具。读者将学习如何可视化常见的序列图并解释此类可视化。序列分析的一个关键部分是通过聚类技术发现序列中的模式。因此，本章演示了各种序列聚类方法、簇指标的计算以及聚类结果的评价。
]

#notebox[第 11 章　教育中纵向过程的动力学建模：VaSSTra 方法的 R 教程 \[17\]][
  #text(size: 9.4pt)[作者：Sonsoles López-Pernas、Mohammed Saqr]\
  在第 10 章所学知识的基础上，第 11 章介绍 VaSSTra，一种跨多个时间点分析多个变量的方法。该方法的核心思想是使用以人为中心的方法，将每个时间点的多个变量总结为一个状态；随后可用序列分析来分析每个人此类状态构成的序列，并可用聚类技术检测这些状态演化的相似轨迹。本章以一个关于投入度的案例研究来说明该方法：从学生的在线活动中导出若干与投入度相关的变量（每种活动的频率、规律性等），用这些变量在每个课程中将学生聚类为三种状态（积极、中等和脱离）；再用序列分析映射整个项目中投入状态的序列；最后用聚类机制检测不同的投入轨迹。
]

#notebox[第 12 章　转移分析与过程挖掘的现代方法：教育中的马尔可夫模型 \[18\]][
  #text(size: 9.4pt)[作者：Jouni Helske、Satu Helske、Mohammed Saqr、Sonsoles López-Pernas、Keefe Murphy]\
  第 12 章介绍马尔可夫模型，一种广泛用于对时序过程建模的技术。与前面序列分析章节中的确定性方法相反，马尔可夫模型是概率模型，关注状态之间的转移，而非把序列作为整体研究。本章介绍马尔可夫模型，并区分其最常见的变体：一阶马尔可夫模型、隐马尔可夫模型、混合马尔可夫模型和隐混合马尔可夫模型。所有实现都通过使用 R 软件包 seqHMM 和学生的纵向数据逐步演示。本章还提供了使用马尔可夫模型进行随机过程挖掘的完整指南，以及绘制、比较和聚类不同过程模型的方法。
]

#notebox[第 13 章　教育研究中的多通道序列分析：导论与 R 教程 \[19\]][
  #text(size: 9.4pt)[作者：Sonsoles López-Pernas、Satu Helske、Mohammed Saqr、Keefe Murphy]\
  处理学习者数据时，单一信息来源有时不足以捕捉学习过程的所有维度。所幸序列分析作为一种方法，支持同时考察多个序列（称为通道），只要它们遵循相同的时间方案。第 13 章涵盖多通道序列分析，使读者能够同时研究和可视化同步的序列，并依据各通道的取值将它们聚类为不同的轨迹。我们介绍两种聚类方法：一种基于距离（见第 10 章），另一种基于马尔可夫模型（见第 12 章）。我们通过研究整个学习项目中学习投入与学业成就之间的纵向关联来说明该方法。
]

#notebox[第 14 章　教育过程挖掘为何、如何与何时：R 实现 \[20\]][
  #text(size: 9.4pt)[作者：Sonsoles López-Pernas、Mohammed Saqr]\
  过程挖掘是一种新兴的分析方法，能从按时间排序的事件日志中提取有意义的洞见。过程挖掘的目标是从数据中发现过程、评价过程效率，并帮助或改进过程。自引入教育领域以来，过程挖掘已被用于描绘学生的学习过程、可视化学习者的策略，以及展示不同学习群体在学习方式上的差异。第 14 章说明如何为过程挖掘准备学习者数据，以及如何使用 bupaverse 框架可视化过程数据。此外，读者将学习如何考察学习过程中各阶段或活动之间的转移。
]

== 2.4　网络分析

本书下一部分讨论分析教育数据的关系层面，例如学生、教师与主题之间的关系。网络分析是研究此类关系层面的基础方法。社会网络分析使研究者能够研究同伴之间的协作与讨论，并理解每个学生在网络中所占据的角色。此外，社区发现能够检测网络中彼此互动多于与其他人互动的不同同伴群体。我们甚至可以通过时序网络把网络分析与上一部分介绍的时序方法结合起来，或使用认知网络分析或有序网络分析来探索主题或构念的共现。

#notebox[第 15 章　社会网络分析：入门、指南与 R 教程 \[21\]][
  #text(size: 9.4pt)[作者：Mohammed Saqr、Sonsoles López-Pernas、Miguel Ángel Conde、Ángel Hernández-García]\
  五十年来，学习网络一直被用于绘制学生之间的协作网络、研究同伴的影响，并捕捉协作学习的关系维度。此外，网络也被用于研究话语的语义、行为之间的关系以及教师之间的关系模式。网络提供了一个功能强大、在数据分析方面潜力巨大的框架。第 15 章介绍社会网络分析的概念与方法，并详细指导研究者如何使用真实世界数据进行网络分析。本章演示网络分析与可视化，重点关注学习者的角色及其与教育情境的关联。本章还提供了不同社会网络指标（如中心性和中介性测度）的数学分析与解释，并给出若干在实践中使用它们的例子。
]

#notebox[第 16 章　用 R 进行学习网络中的社区检测 \[22\]][
  #text(size: 9.4pt)[作者：Ángel Hernández-García、Carlos Cuenca-Enrique、Adrienne Traxler、Sonsoles López-Pernas、Miguel Ángel Conde、Mohammed Saqr]\
  在学习情境中，社区可以是整个群体中的一群学生，他们彼此之间的协作程度高于与其他学生的协作。发现这些社区是理解互动过程、所形成的群体的结构与行为以及它们如何对整个学习过程作出贡献的不可或缺的一环。第 16 章在第 15 章社会网络原理的基础上，引入社区检测这一主题。社区检测的主要目标是识别网络中共享某些相似特征的不同节点群或簇。理解社会网络中社区的一种方式是将社区视为内部连接数大于外部连接数的子网络，因此社区成员彼此连接的概率高于与其他社区成员连接的概率。本章重点讨论在更广泛的网络中检测社区（高度连接的节点群），并展示如何用 R 对社区进行可视化。
]

#notebox[第 17 章　时序网络分析：导论、方法与 R 分析 \[23\]][
  #text(size: 9.4pt)[作者：Mohammed Saqr]\
  学习可以被视为关系性的、相互依存的和时间性的，因此需要能够刻画这种随时间展开的多面动态过程的方法。第 17 章在一个分析框架中结合了时间与关系两个维度：时序网络。时序网络允许对时序学习过程建模，即通过细粒度的动态分析揭示活动、社区和社会过程的涌现与流动。这能为诸如知识共建、信息流动和关系建立等现象提供洞见。本章介绍时序网络的基本概念、类型（接触网络与区间网络）和技术。本章还提供了时序网络分析的详细指南，涉及网络构建、可视化以及在图级别和节点级别上的统计分析。
]

#notebox[第 18 章　学习分析中的认知网络分析与有序网络分析 \[24\]][
  #text(size: 9.4pt)[作者：Yuanru Tan、Zachari Swiecki、Andrew Ruis、David Shaffer]\
  技术在社会生活诸多领域的日益普及，产生了越来越多关于人类行为与互动的大数据。然而，这样的数据量往往过于庞大，给人类解释能力和传统社会科学研究方法带来了压力。第 18 章介绍两种定量民族志方法，它们把统计学的能力与深入的民族志方法结合起来，以通过大规模定性数据理解学习行为。认知网络分析（ENA）和有序网络分析（ONA）是两种量化、可视化和解释网络数据的方法。以编码数据作为输入，ENA 和 ONA 分别用无向或有向加权网络模型表示编码（如主题或类别）之间的关联。两种技术都测量编码之间关联的强度，在网络图中展示连接的结构，量化这些连接的组成与强度随时间的变化，并支持网络之间的比较。本章详尽描述这些方法，并给出如何用 R 实施它们的逐步指南。
]

== 2.5　心理测量

我们以心理测量学部分为本书收尾。在教育心理学领域，心理测量学旨在研究心理构念（如智力或能力倾向）如何与可观测变量（如测验分数）相关联。传统上，教育心理学中的心理测量方法依赖经过验证的类问卷工具所收集的自我报告数据，不过如今研究者已开始利用数字数据。我们介绍若干研究测量变量之间关系并检验假设与理论的技术：心理网络、因子分析和结构方程模型（SEM）。

#notebox[第 19 章　心理网络：学习与复杂学习过程分析的现代方法 \[25\]][
  #text(size: 9.4pt)[作者：Mohammed Saqr、Emorie Beck、Sonsoles López-Pernas]\
  在分析教育情境中发生的心理现象时，众多变量共同作用，它们可能相互影响、相互触发、相互制约。要理解变量之间的这种依赖关系，仅分析每对变量之间的线性关系是不够的；这种复杂性要求使用更精细的方法来捕捉变量之间相互作用的全部广度：心理网络。与社会网络中节点通常代表人、边代表人与人之间的互动或关系不同，心理网络中的节点代表观测到的心理变量，边代表它们之间的统计关系。第 19 章以介绍心理网络的概念开启心理测量方法部分，并给出用 R 估计、可视化和解释心理网络的教程。
]

#notebox[第 20 章　用 R 进行教育研究中的因子分析 \[26\]][
  #text(size: 9.4pt)[作者：Leonie V. D. E. Vogelsmeier、Mohammed Saqr、Sonsoles López-Pernas、Joran Jongerling]\
  第 20 章介绍因子分析，一种将大量变量约简为较少因子的方法。该方法通常用于识别哪些可观测指标能够代表潜在的、无法直接观测的构念。这是开发有效工具以评估教育研究中学生投入度等潜在构念的关键一步。本章详细描述开展因子分析的两种主要途径，并提供如何实施这两种技术的教程。第一种是验证性因子分析（CFA），一种更偏理论驱动的方法，研究者主动指定潜在构念的数量以及这些维度与观测变量之间的关系模式。第二种是探索性因子分析（EFA），一种更偏数据驱动的方法，潜在构念的数量由数据推断，并假定所有潜在构念都在某种程度上影响所有观测变量。
]

#notebox[第 21 章　面向教育科学家的 R 结构方程建模 \[27\]][
  #text(size: 9.4pt)[作者：Joran Jongerling、Sonsoles López-Pernas、Mohammed Saqr、Leonie V. D. E. Vogelsmeier]\
  第 21 章介绍本书最后一种方法：结构方程模型（SEM）。SEM 是用于对潜在变量与可观测指标之间的大量关系、以及潜在变量本身之间的关系进行建模以检验理论的合适而有用的方法。在其最常见的形式中，SEM 把 CFA（见第 20 章）与另一种称为路径分析的方法结合起来。与 CFA 一样，SEM 把观测变量与由这些观测变量测量的潜在变量联系起来；与路径分析一样，SEM 允许变量集合（包括潜在变量和观测变量）之间存在广泛的回归型关系。本章介绍 SEM 的入门知识、一种非常适合教育科学的 SEM 分析整合策略，以及如何在 R 中开展 SEM 分析的教程。
]

= 3　配套代码与数据

为增强读者的学习体验以及对本书所讨论概念的实际理解，我们开发了一个与各章配套的代码仓库。该仓库包含逐步教程中用来演示如何实施本书各章所述不同学习分析方法的全部代码。代码还包含可自动化复杂操作的自定义函数，使任何人都能更容易地把这些技术应用于自己的数据集。此外，代码将指导读者如何生成可视化、图形和图表，以帮助有效解释和传达研究发现。配套代码仓库可通过以下地址访问：

#align(center)[#link("https://github.com/lamethods/code")[https://github.com/lamethods/code]]

除了代码之外，我们还提供了一组精心整理的数据集，用以代表各种教育情境，让读者能够试验本书所讨论的技术以及更多内容。每个数据集都在第 2 章中详细描述。

#align(center)[#link("https://github.com/lamethods/data")[https://github.com/lamethods/data]]

理论知识、实际应用与配套代码及数据集的结合，将使读者为踏上学习分析这一多学科领域的旅程做好准备。

#refs-head()

#ref-item(1)[Conole G, Gašević D, Long P, Siemens G (2011) Message from the LAK 2011 general & program chairs. In: Conole G, Gašević D (eds) Proceedings of the 1st international conference on learning analytics and knowledge. Association for Computing Machinery (ACM), Banff]
#ref-item(2)[Cornog J, Stoddard GD (1925) Predicting performance in chemistry. J Chem Educ 2:701. #link("https://doi.org/10.1021/ed002p701")[https://doi.org/10.1021/ed002p701]]
#ref-item(3)[Platts CV, Wyant G (1969) Network analysis and the possibility of its use in education. Educ Rev 21:109–119. #link("https://doi.org/10.1080/0013191690210203")[https://doi.org/10.1080/0013191690210203]]
#ref-item(4)[Pechenizkiy M, Trcka N, Vasilyeva E, Van der Aalst W, De Bra P (2009) Process mining online assessment data. ERIC Clearinghouse]
#ref-item(5)[Soller AL, Lesgold A (2003) A computational approach to analyzing online knowledge sharing interaction. In: Proceedings of artificial intelligence in education]
#ref-item(6)[Wang F-H (2002) On analysis and modeling of student browsing behavior in web-based asynchronous learning environments. In: Advances in web-based learning. Springer, Berlin, pp 69–80]
#ref-item(7)[Adam K, Bakar NAA, Fakhreldin MAI, Majid MA (2018) Big data and learning analytics: a big potential to improve e-learning. Adv Sci Lett 24:7838–7843. #link("https://doi.org/10.1166/asl.2018.13028")[https://doi.org/10.1166/asl.2018.13028]]
#ref-item(8)[López-Pernas S, Saqr M, Conde J, Del-Río-Carazo L (2024) A broad collection of datasets for educational research training and application. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(9)[Tikka S, Kopra J, Heinäniemi M, López-Pernas S, Saqr M (2024) Getting started with R for education research. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(10)[Kopra J, Tikka S, Heinäniemi M, López-Pernas S, Saqr M (2024) An R approach to data cleaning and wrangling for education research. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(11)[Tikka S, Kopra J, Heinäniemi M, López-Pernas S, Saqr M (2024) Introductory statistics with R for educational researchers. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(12)[López-Pernas S, Misiejuk K, Tikka S, Saqr M, Kopra J, Heinäniemi M (2024) Visualizing and reporting educational data with R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(13)[Jovanovic J, López-Pernas S, Saqr M (2024) Predictive modelling in learning analytics using R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(14)[Murphy K, López-Pernas S, Saqr M (2024) Dissimilarity-based cluster analysis of educational data: a comparative tutorial using R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(15)[Scrucca L, Saqr M, López-Pernas S, Murphy K (2024) An introduction and R tutorial to model-based clustering in education via latent profile analysis. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(16)[Saqr M, López-Pernas S, Helske S, Durand M, Murphy K, Studer M, Ritschard G (2024) Sequence analysis in education: principles, technique, and tutorial with R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(17)[López-Pernas S, Saqr M (2024) Modeling the dynamics of longitudinal processes in education. A tutorial with R for the VaSSTra method. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(18)[Helske J, Helske S, Saqr M, López-Pernas S, Murphy K (2024) A modern approach to transition analysis and process mining with Markov models in education. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(19)[López-Pernas S, Saqr M, Helske S, Murphy K (2024) Multichannel sequence analysis in educational research using R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(20)[López-Pernas S, Saqr M (2024) The why, the how, and the when of educational process mining in R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(21)[Saqr M, López-Pernas S, Conde MÁ, Hernández-García Á (2024) Social network analysis: a primer, a guide and a tutorial in R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(22)[Hernández-García Á, Cuenca-Enrique C, Traxler A, López-Pernas S, Conde MÁ, Saqr M (2024) Community detection in learning networks using R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(23)[Saqr M (2024) Temporal network analysis: introduction, methods, and analysis with R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(24)[Tan Y, Swiecki Z, Ruis A, Shaffer D (2024) Epistemic network analysis and ordered network analysis in learning analytics. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(25)[Saqr M, Beck E, López-Pernas S (2024) Psychological networks: a modern approach to analysis of learning and complex learning processes. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(26)[Vogelsmeier LVDE, Saqr M, López-Pernas S, Jongerling J (2024) Factor analysis in education research using R. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
#ref-item(27)[Jongerling J, López-Pernas S, Saqr M, Vogelsmeier LV (2024) Structural equation modeling with R for education scientists. In: Saqr M, López-Pernas S (eds) Learning analytics methods and tutorials: a practical guide using R. Springer, this volume, 2024]
