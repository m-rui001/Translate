#import "../template.typ": *

#ch-title[第12章　其他技术]

#sec[12.1　引言]

本章涵盖了一些技术，这些技术产生的结果不具备回归模型中那种明确的方程形式。

#sec[12.2　机器学习]

机器学习是为一系列自动构建黑盒预测模型的技术所起的名称，这些模型是从训练示例中学习得到的。

机器学习的用户不需要理解数据（尽管理解数据会有所帮助），因此，这种模型构建方法对于盲目的按钮操作者来说是理想的选择。我们偶尔都会成为盲目的按钮操作者；机器学习是一种易于使用的工具，可以帮助在迷雾中找到路径。

本书的重点在于理解软件工程中涉及的过程，而不是构建黑盒预测模型。

使用机器学习构建的模型，其预测质量取决于所用训练数据的质量。值得注意的是：预测黑盒越黑，就越需要对预测准确性进行快速反馈。在没有对其准确性进行定期反馈的情况下盲目遵循黑盒预测，无异于自寻灾难。

包含许多变量信息的数据样本总是很有用的；领域知识可用于选择合适的子集。然而，当所有变量同时被纳入分析时，就会出现维度灾难。

机器学习算法使用的一种常见度量是点之间的距离。每次测量都可以看作是 n 维空间中的一个点，其中 n 是与每个被测项相关联的属性数量。为了便于在接下来的分析中进行比较，假设这个 n 维空间中的每一条边长度均为 1，因此其体积也为 1。在 3 维空间中，直径为 1 的球体的体积为 $4/3 pi dot 0.5^3 approx 0.52$，

#fig("figures/12.1.svg", [图 12.1　1 到 50 维中单位球体的体积，例如直径为 1 的球体的体积为 $4/3 pi dot 0.5^3 approx 0.52$。#super([4]);], 80.0%)

也就是说球体占据了单位立方体的 52%，即如果单位立方体包含多个点，那么单位立方体中心的一个点与另一个点距离在 1 个单位以内的概率为 52%。随着维度的增加，球体与单位立方体的体积比在 5 维时达到峰值，然后迅速下降。图 12.1 展示了随着维度增加，球体体积相对于单位立方体体积的变化情况。

随着维度的增加，从一个点到其最近点的距离趋近于到其最远点的距离；#super([191]); 这种效应在仅 10-15 个维度时就可能发生。这种行为意味着任何依赖于点间距离的算法在更高维度下实际上都会失效。

文本分析 软件工程通常会产生大量用自然语言（例如英语）编写的文本。与源代码一样，这些自然语言文本是可能从中提取有用信息的原材料。

对于一般情况，从自然语言中自动提取语义是一个尚未解决的问题。有时可以针对特定类型的语义问题获得近似答案。一些算法基于使用预先学习的示例，例如，情感分析是一种用于估计文本是否表达正面或负面观点的流行技术，但结果取决于所使用的训练数据和工具 #super([943]);（研究人员正开始整理软件工程特定的训练数据 #super([1146]);）。对训练数据的依赖是任何基于预训练模型的方法的一个重要问题。

可用于文本分析的 R 软件包包括 #raw("tm", lang: "r");（以及扩展包，例如用于处理电子邮件的 #raw("tm.plugin.mail", lang: "r"); 和用于挖掘网页的 #raw("tm.plugin.webmining", lang: "r");），此外 #raw("spacyr", lang: "r"); 为 spacy.io 自然语言处理系统提供了接口。有关示例，请参阅 Github–faults/reopened\_text.R。

#subsec[12.2.1　决策树]

顾名思义，决策树模型采用树状结构。树的每个节点要么包含一个表达式（其结果用于选择要遵循的两个分支之一），要么包含一个表示结果的值。#raw("rpart", lang: "r"); #super([i]); 软件包支持创建二元决策树。

树模型在需要模型能够被决策者根据其观察结果进行解读的使用场景中很受欢迎，例如医生。决策树是非黑盒机器学习模型的典型示例。

每个树节点包含一个二元关系，该关系选择通往下一个节点的路径，此过程一直持续到到达叶节点为止。模型构建过程使用一种称为代价复杂度剪枝的方法来决定是否应将叶节点拆分为一个条件节点和两个叶节点；任何不能将整体拟合度提高 #raw("CP", lang: "r"); 倍的节点拆分都不会被尝试。

Shihab、Ihara、Kamei、Ibrahim、Ohira、Adams、Hassan 和 Matsumoto #super([1695]); 的一项研究调查了 Eclipse 项目中重新打开的故障。在 18,312 份错误报告中，有 3,903 份被解决（即至少关闭过一次），其中 1,530 份可以关联到代码变更。在可关联到代码变更的 1,530 份报告中，有 246 份在研究时已被重新打开。Shihab 等人撒网很广，提取了 22 个可能与重新打开的故障相关的因素。

图 12.2 显示了拟合决策树的前几层，看起来非常杂乱。报告和修复问题的人员姓名是拟合模型的一部分，导致了一些过长的行（姓名已被截断为两个字符，以便可见）。#raw("rpart", lang: "r"); 软件包提供了基本的绘图功能，而 #raw("rpart.plot", lang: "r"); 软件包提供了更多的功能；以下是核心代码：

#codeblock[#raw("library(\"rpart\")\nlibrary(\"rpart.plot\")\ndt=rpart(remod ~ time+week_day+month_day+month+time_days+description_size+\n              severity+priority+pri_chng+ num_fix_files+num_cc+prev_state+\n              fixer_exp+fixer_name+reporter_exp+reporter_name,\n        data=raw_data, weight=data_weight,\n        method=\"class\", x=TRUE, model=TRUE, parms=list(split=\"information\"))\nrpart.plot(weighted_model, cex=1.2, split.font=1, under.col=point_col,\n                 box.palette=c(\"green\", \"red\"), branch.col=\"grey\",\n                 under=TRUE, type=4, extra=100, branch=0.3, faclen=2)", block: true)]

#fig("figures/12.2.svg", [图 12.2　拟合至重新打开的故障数据的决策树的顶层（过长的行是报告和修复该故障的人员的名字）。数据来自 Shihab 等人。#super([1695]);], 100.0%)

哪些变量对模型的贡献最大？#raw("summary", lang: "r");（#raw("cp=0.4", lang: "r"); 参数从输出中删除了许多细节；#raw("printcp", lang: "r"); 函数不提供任何关于变量重要性的信息）：

#codeblock[#raw("> summary(weighted_model, cp=0.4)\nCall:\nrpart(formula = remod ~ time + week_day + month_day + month +\n    time_days + severity + priority + pri_chng + num_fix_files +\n    num_cc + prev_state + description_size + fixer_exp + fixer_name +\n    reporter_exp + reporter_name, data = raw_data, weights = data_weight,\n    method = \"class\", model = TRUE, x = TRUE, parms = list(split = \"information\"))\n  n= 1530\n          CP nsplit rel error\n                                 xerror\n                                              xstd\n1 0.17010632\n                  0 1.0000000 1.0792683 0.01972982\n2 0.02814259\n                  1 0.8298937 0.8900876 0.01966538\n3 0.02751720\n                  2 0.8017511 0.8905566 0.01966642\n4 0.02095059\n                  5 0.6957473 0.8858662 0.01965584\n5 0.01485303\n                  6 0.6747967 0.8952470 0.01967656\n6 0.01414947\n                  7 0.6599437 0.8586617 0.01958573\n7 0.01407129\n                  9 0.6316448 0.8685116 0.01961284\n8 0.01219512\n                 10 0.6175735 0.8708568 0.01961901\n9 0.01000000\n                 13 0.5795810 0.8771107 0.01963491\nVariable importance\n      fixer_name\n                    reporter_name\n                                         time_days\n                                                           week_day\n              32\n                               32\n                                                13\n                                                                  6\ndescription_size\n                        fixer_exp\n                                      reporter_exp\n                                                          month_day\n               4\n                                3\n                                                 2\n                                                                  2\n        priority\n                         severity\n                                        prev_state\n                                                      num_fix_files\n               1\n                                1\n                                                 1\n                                                                  1\n           month\n               1\nNode number 1: 1530 observations\n  predicted class=0\n                     expected loss=0.4990637\n                                              P(node) =1\n    class counts:\n                   1284 1279.2\n   probabilities: 0.501 0.499", block: true)]

对模型贡献最大的变量及其相对重要性的度量出现在末尾（至少在传递了较大的 #raw("cp", lang: "r"); 参数时是这样）。

为了让修复和报告问题的人员身份在模型中发挥如此大的作用，要么这部分人群所做的工作在未来更有可能需要重新审查，要么他们关闭的故障具有某种特征，导致他们关闭的故障被重新打开。利用现有数据无法对这一问题进行更深入的分析。

输出结果中间的一列数字包含了针对#raw("CP", lang: "r");的不同取值的两种误差测量。决策树容易发生过拟合，#raw("xerror", lang: "r"); 列使用十折交叉验证来估计误差（#raw("rel error", lang: "r"); 列中列出的误差未使用交叉验证，给出的估计值偏乐观）。上述输出表明，使用第二行中列出的#raw("CP", lang: "r"); 值构建模型，比使用其他值更有可能产生更准确的结果（#raw("CP", lang: "r"); 的默认值为 0.01）。

包含许多变量的数据的决策树分析示例，请参见 Github–odds-and-ends/wcre2012-delaystudy.R。

#sec[12.3　聚类]

聚类是将项目分组（到一个或多个簇中）的过程，使得给定簇中的项目彼此之间的相似度高于与其他簇中项目的相似度。一些常用的相似度测量方法包括项目间的距离、项目密度，以及与一组旨在代表某些感兴趣特征集合的项目之间的距离。

数据分析的聚类方法需要一种测量项目相似度的方法，以及一种利用该信息将适当项目归入同一簇的算法。通过聚类来理解数据的尝试包括：基于位置的距离（图 2.19）、基于包含软件包的 Linux 发行版之间的相似性（图 4.17）、公司之间的贸易关系（图 4.40）、为同一个 Apache 项目作贡献的开发者（图 4.32）、经历给定读/写次数的变量密度（图 7.46）以及 Github 拉取请求属性之间的相关性（图 8.9）。

Kanda、Ishio 和 Inoue#super([971]); 的一项研究通过比较用于构建连续版本的源代码文件的相似性，逆向工程了九个大型软件系统的演化历史。图 12.3 展示了一个无根树表示，该系统发育树是通过估计 OpenBSD、FreeBSD 和 NetBSD 各个版本中包含的对应文件的成对相似性得出的。

#fig("figures/12.3.svg", [图 12.3　无根树，表示从 BSD unix 主要变体的某些版本中所含对应源代码文件的成对相似性估计出的系统发育树。数据由 Kanda 惠赠。#super([971]);], 80.0%)

#subsec[12.3.1　序列挖掘]

循环子序列可能会出现在相关项目（或事件）序列的集合中。序列挖掘的一个常见应用是推荐系统，例如寻找购物者经常一起购买的项目，或者按顺序购买的项目（例如，随着孩子长大），或者不同购物者群体之间共享的购买模式。

常见序列经常出现在对给定 API 的调用中，例如 #raw("open", lang: "r");/#raw("read", lang: "r");/#raw("close", lang: "r");。

#raw("arules", lang: "r"); 软件包支持关联规则和频繁项集的挖掘。

给定 N 个项目序列，包含特定项目（比如 X）的这些序列的比例称为 X 的支持度（Support）。鉴于 X 出现在序列中，Y 也将出现在该序列中的可能性是多少（写作 {X ⇒ Y}）？以下是两个常见的答案：

Confidence{X ⇒ Y} = Support{X,Y}Support{X}Support{X}×Support{Y} = Confidence{X ⇒ Y} Support{X,Y} Lift{X ⇒ Y} =Support{Y}Fowkes 和 Sutton#super([627]); 的一项研究调查了 17 个 Java 系统方法体内进行的 API 调用序列。对 #raw("apriori", lang: "r"); 的以下调用搜索了具有给定支持度和置信度的方法调用序列（在 drools 业务管理系统中）；参见 Github–odds-and-ends/drools.R：

#codeblock[#raw("library(\"arules\")\ndrools=read.transactions(paste0(ESEUR_dir, \"odds-and-ends/drools.csv\"),\n                        format=\"single\", cols=c(1, 2))\nrules=apriori(drools, parameter=list(support=0.0001, confidence=0.1))\nsummary(rules)\ninspect(head(rules, n=3, by = \"confidence\"))", block: true)]

找到的给定长度的规则数量为（#raw("lhs", lang: "r"); 和 #raw("rhs", lang: "r"); 指代 ⇒ 符号的两侧）：

#fig("figures/12.4.svg", [图 12.4　关联挖掘结果的双键图；顺序表示规则中的项数。数据来自 Fowkes 等人。#super([627]);], 80.0%)

如果返回了许多结果，某种形式的可视化可以帮助减少理解结果分布所需的努力。#raw("arulesVis", lang: "r"); 软件包支持多种可视化关联挖掘结果的方法。图 12.4 展示了上述结果的所谓双键图（twokey plot）；着色的阶数表示每个规则中包含的项目数量。

#raw("apriori", lang: "r"); 算法将序列中的每个项目视为相互独立的。方法调用的顺序可能很重要，而 #raw("arulesSequences", lang: "r"); 软件包为 #raw("arules", lang: "r"); 软件包添加了序列挖掘功能。

方法调用序列中可能会缺少必需的调用；#raw("recommenderlab", lang: "r"); 软件包为开发和测试推荐算法提供支持。

#sec[12.4　项的排序]

按顺序排列项目可以揭示有关用于选择有序项目相对位置的计算形式的信息。给定同一项目的多个排列，多个序列共有的项目子序列的排序模式可能表明这些项目具有共享的语义。

当项目按彼此的相对顺序放置时，便创建了排名。当例如要求人们根据顺序标度提供相对评分时，会对项目进行评级，例如一个人喜欢/不喜欢一本书的程度。评级数据的分析在 13.4 节讨论。

#subsec[12.4.1　序列化]

序列排布（Seriation）是根据自某些项目特征派生的度量，将项目置于线性顺序中的过程。可能的项目排序数量随 n! 增长，这使得对于非平凡的样本量评估每种可能性变得不切实际；必须使用启发式算法。#raw("seriation", lang: "r"); 软件包支持多种试图寻找项目最佳线性排序的函数；参见图 4.32 和图 7.12。

Jones#super([934]); 的一项研究调查了开发人员创建类似数据结构以保存规范中列出的信息的程度，例如在同一数据结构中将包含相关信息的标识符分组。该假设是，共享的文化和专业经验将导致受试者定义包含相似内容的数据结构。

向受试者提供来自“农业部”的项目列表，并要求他们设计一个包含此信息的 C/C++ API。每个受试者的结果是定义的 #raw("struct", lang: "r"); 或 #raw("class", lang: "r"); 及其字段/成员（每个字段包含一条 API 信息，例如“作物收获日期”和“有机生产”）。

#fig("figures/12.5.svg", [图 12.5　在通过 seriate 重新排序后，针对每个编号的主体，包含在与条目“使用的抗生素”相同数据结构中的条目的贝坦图。来自 Jones。#super([934]);], 80.0%)

对数据进行排序突出了往往位于同一数据结构中的 API 信息，以及受试者做出的相似选择。

图 12.5 显示了每个受试者放置在与信息项“使用的抗生素”相同数据结构中的项目（彩色方块表示存在）。传递给#raw("seriate", lang: "r"); 的矩阵包含布尔值（表示在相同数据结构中的存在性），对受试者/字段的排序使得共享的使用情况相邻显示。#raw("bertinplot", lang: "r"); 函数对有序数据提供了一种特定的可视化。

#codeblock[#raw("fser=seriate(fmat, method=\"BEA\",\n                                  control = list(rep = 10))\nbertinplot(fmat, fser, options=list(panel=panel.squares, spacing=0,\n                        gp_labels=gpar(cex=0.6)))", block: true)]

通过计算同一数据结构中每对项目的出现次数，可以把单个项目的关联模式与所有其他项目进行泛化。罗宾逊矩阵（Robinson matrix）的一个特性是，当远离主对角线时，其矩阵元素的值会减小或保持不变；该矩阵已被用于研究受试者分类行为中的共性。#super([1605]); 图 12.6 显示了针对 Jones 数据的罗宾逊矩阵可视化。

#fig("figures/12.6.svg", [图 12.6　基于成对条目在同一数据结构中共同出现的次数的鲁滨逊矩阵可视化（越靠近对角线，它们共同出现的频率越高）。数据来自 Jones。#super([934]);], 80.0%)

#subsec[12.4.2　首选项排序]

项目列表可能有一个偏好的顺序。这种顺序可能是对项目进行排序、评级或成对比较的结果。

布雷德利-特里统计量（Bradley-Terry statistics）是一种传统技术，用于根据成对比较的结果（例如足球比赛结果）计算项目列表的顺序（有一种扩展用于分析两个以上项目同时比较的结果）。本节主要围绕使用#raw("BradleyTerry2", lang: "r"); 软件包进行简单的成对比较，以及使用#raw("PlackettLuce", lang: "r"); 软件包处理更复杂的情况。

第 9.6.1 节讨论了分析项目排序的另一种方法。

给定 i 和 j 之间的竞赛，i 击败 j 的概率假定具有以下形式：

P(i \> j) = αi +α j ，其中 αi 和 α j 可以被看作是 i 和 j 能力某种度量。

布雷德利-特里统计量使用逻辑回归对该方程进行建模，并在以下方程中拟合 β：eβi P(i \> j) =eβi +eβj ，其中：αi = eβi 且 αj = eβj。

Jones#super([931]); 的一项研究调查了开发人员对二元运算符优先级的看法。受试者看到一个表达式（例如#raw("a + b % c", lang: "r");），并被要求插入括号，以便其行为（由编译器解释）保持不变。根据受试者的回答，研究所使用的二元运算符的相对优先级是什么（这可能与实际优先级不同）？

括号指定了可以被视为在优先级竞赛中获胜的运算符。#raw("BTm", lang: "r"); 软件包中的#raw("BradleyTerry2", lang: "r"); 函数#super([1855]); 接受成对比较的结果，并返回拟合模型的系数（在内部，使用#raw("glm.fit", lang: "r"); 函数来拟合 Logit 回归模型）。

#codeblock[#raw("library(\"BradleyTerry2\")\nprec_BT=BTm(cbind(first_wl, second_wl), first_op, second_op, data=nodraws)\nsummary(prec_BT)\n# 比专门创建的那个图表趣味性稍差的图\nplot(qvcalc(BTabilities(prec_BT)), col=point_col, main=\"\",\n        xlab=\"Operator\", ylab=\"Relative order\")", block: true)]

#raw("summary", lang: "r"); 生成的输出与其他回归模型的输出具有相同的形式。注意：#raw("summary", lang: "r"); 函数不列出值为零的因子（对于此数据，是指减法运算符）。#raw("BTabilities", lang: "r"); 函数列出了所有因子及其值，对 #raw("plot", lang: "r"); 的调用则使用此信息来可视化估计的系数及其相应的标准误差。

图 12.7 显示了估计的 β 系数（以及相应的标准误差），可用于估计受试者对相对二元运算符优先级的看法。例如，在优先级选择中，等于运算符 #raw("==", lang: "r"); 战胜二进制加号 #raw("+", lang: "r"); 的概率为（基于拟合模型返回的值）：e−#super([2]);.#super([08]); / (e−#super([2]);.#super([08]); +e#super([0]);.#super([26]);) → 0.088，

#fig("figures/12.7.svg", [图 12.7　基于主体对二元运算符优先级问题的回答，二元运算符优先级（即 $beta$ 值）的相对顺序以及相应的标准误。数据来自 Jones。#super([931]);], 100.0%)

而二进制加号 #raw("+", lang: "r"); 战胜 #raw("==", lang: "r"); 的概率为：0.912。

在体育比赛中，主场球队通常被认为比客场球队更有优势。也许当开发人员不确定时，他们更有可能选择一对中的第一个二元运算符。模型可以包含关于每个运算符对的第一个位置获胜的信息（对于此数据，该效应非常小）；详情请参见 Github–developers/jones\_prec.R。

双项模型可以扩展到根据某些偏好标准对三个或更多项目进行排序的情况。例如，对于三个项目的排名：

P(i \> j \> k) = #raw("PlackettLuce", lang: "r"); 软件包支持对两个以上项目的排名、平局（即具有相同排名的项目）以及某些项目并未出现在每个排名中的情况进行分析。

Biegel、Beck、Hornig 和 Diehl#super([196]); 的一项研究调查了来自 16 个 Java 程序的 5,372 个 #raw("class", lang: "r"); 中出现的定义顺序。Java 编码规范（JCC）#super([1795]); 推荐了四种定义特定顺序，在这些项目中平均超过 80% 的类遵循 JCC 的顺序推荐：类变量（或字段）、实例变量（或静态初始化块）、构造函数和方法。

Java 定义包括访问控制信息，通过使用以下关键字：#raw("private", lang: "r");、#raw("protected", lang: "r");、#raw("public", lang: "r"); 以及无关键字（使用语言规范中给出的默认行为）。根据标识符可见性（即访问控制）对源代码中的定义进行排序，可以被视为一种排名。源文件中的声明可能不包含每种访问控制的实例，即某些排名将包含项目的子集。

图 12.8 显示了在所有调查的项目中，按访问控制关键字划分的方法定义的相对顺序（排名）；另请参见 Github–sourcecode/member-order/vis-key\_orderpref.R，其中还包括其他类型声明的详细信息。如果类中定义的方法具有三种可见性（研究中仅占 3% 的情况），例如，可见性顺序为 #raw("public", lang: "r");、#raw("protected", lang: "r"); 然后是 #raw("private", lang: "r"); 的概率为（使用拟合模型中的 β 值）：\[e−#super([0]);.#super([36]); / (e#super([0]);.#super([36]); + e−#super([0]);.#super([36]); + e−#super([0]);.#super([67]);)\] × \[e#super([0]);.#super([36]); / (e−#super([0]);.#super([36]); + e−#super([0]);.#super([67]);)\] → 0.54 × 0.58 → 0.31

#fig("figures/12.8.svg", [图 12.8　Java 类中方法定义的访问控制（可见性）的 $beta$ 拟合值。数据来自 Biegel 等人。#super([196]);], 80.0%)

当对团队进行排名且团队成员不断变化时，#raw("hyper2", lang: "r"); 软件包可能有助于获得个人的排名。

#subsec[12.4.3　评估者间的一致性]

测量可能基于人类判断，例如分配产品评级。不同的人可能会对相同的特征/实体做出不同的判断，因此需要一种评估不同判断之间一致性的方法。

科恩 Kappa 系数（Cohen’s Kappa）是衡量两个评价者之间评分一致性的指标，其范围从零（无一致性）到一（完全一致性）。弗利斯 Kappa 系数（Fleiss’s Kappa）是衡量三个或更多评价者之间评分一致性的指标。

#raw("irr", lang: "r"); 软件包中的 #raw("kappa2", lang: "r"); 函数支持科恩 Kappa 系数（通过传递参数 #raw("weight=\"squared\"", lang: "r"); 支持加权）；#raw("kappam.fleiss", lang: "r"); 函数计算弗利斯 Kappa 系数。

Schach、Jin、Yu、Heller 和 Offutt#super([1640]); 的一项研究对各种系统上执行的维护活动类型进行了分类。表 12.1 列出了两位评定者对涉及 Linux 前 20 个版本的 215 个维护类别所分配的类别。这两位评定者的科恩 Kappa 系数（Cohen’s Kappa）为 0.805；参见 Github–group-compare/agreement.R。

#sec[12.5　模拟]

通过可执行模型来模拟过程或系统，是获取该过程或系统运行特征信息的一种手段（前提是模型的特征足够准确）。改变模拟

#tabcap[表 12.1　由两名评分员（行和列）针对 Linux 内核前 20 个版本在变更日志级别分配的维护类别。数据来自 Schach 等人#super([1640]);。]
#block(width: 100%)[
  #set text(size: 8.7pt)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.35em)
  #show table.cell.where(y: 0): set text(weight: "bold")
  #table(
    columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right, right, right),
    stroke: 0.4pt + luma(175),
    inset: 2.8pt,
    [], [适应性], [纠错性], [完善性], [其他], [总计],
    [适应性], [2], [0], [0], [0], [2],
    [纠错性], [0], [82], [16], [0], [98],
    [完善性], [0], [5], [99], [2], [106],
    [其他], [0], [0], [0], [9], [9],
    [总计], [2], [87], [115], [11], [215],
  )
]

模型可以为“假设性”（what-if）问题提供可能的答案。可用的模拟方法类型包括：

- 离散事件模拟：系统建模基于可能发生的离散事件；由#raw("simmer", lang: "r"); 软件包支持，例如人员排班，参见 Github–projects/implsim.R，
- 基于智能体的建模：一组具有特定属性的智能体在计算机模拟中相互交互。经过给定数量的时间步长后，测量系统的状态，并将多次模拟运行的结果组合起来，计算各种最终状态的概率。NetLogo 是一个广泛使用的基于智能体建模的系统，#raw("RNetLogo", lang: "r"); 软件包提供了 R 语言接口，
- 系统动力学：使用所有交互组件之间的因果循环来表示系统，本质上是对微分方程的类比表示。这种方法已被用于模拟软件项目的人员配置，#super([3]);、#super([275]);、#super([1188]);

#fig("figures/12.9.svg", [图 12.9　区域人口及其连接：Duggan#super([513]); 求解巴斯方程数值解时使用的初始条件。], 80.0%)

- 微分方程：如果一个系统可以用一组微分方程来描述，则可以使用 #raw("deSolve", lang: "r"); 软件包来对这些方程进行数值求解。

将销售数据拟合到巴斯扩散模型（Bass diffusion model）已在 3.6.3 节中讨论过。Duggan#super([513]); 研究了生活在 10 个区域的潜在客户的空间分隔对销售量的影响。图 12.9 显示了区域之间的连接以及它们包含的总人口的百分比，这些作为数值解中的初始条件给出；有关实现细节，请参见 Github–odds-and-ends/RJ-2017.R。

#footnotes[
#par[注 i：递归划分。]
]
