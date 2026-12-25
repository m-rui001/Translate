#import "../template.typ": *

// ============================================================
//  第 10 章  德国企业活动描述自动 NACE 编码的方法
// ============================================================

#chapter-head(10, [德国企业活动描述自动 NACE 编码的方法], [Approaches to Automated NACE Coding of German Business Activity Descriptions])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *费利克斯·博伊特*（Felix Beuter）· *埃利亚斯·明特尔*（Elias Minther）· *苏珊娜·韦格纳*（Susanne Wegner）\
    德国联邦统计局，德国威斯巴登；电子邮箱：Felix.Beuter\@destatis.de；Elias.Minther\@destatis.de；Susanne.Wegner\@destatis.de \
    *约翰内斯·古森鲍尔*（Johannes Gussenbauer）\
    奥地利统计局，奥地利维也纳；电子邮箱：Johannes.Gussenbauer\@statistik.gv.at \
    *维多利亚·绍博*（Viktoria Szabo）\
    Reply 公司，德国慕尼黑；电子邮箱：v.szabo\@reply.de
  ]
]

== 10.1　引言

数字化与自动化对于确保官方统计的未来至关重要。统计过程中的一项劳动密集型任务，是把标准化分类方案中的代码分配给非结构化数据，这些数据常常以人类语言文本的形式出现。这一步发生在通用统计业务流程模型（GSBPM）#footnote[参见 #link("https://unece.org/statistics/modernstats/gsbpm")[https://unece.org/statistics/modernstats/gsbpm]] 的子流程 5.2（分类与编码）中，对于标准化概念和汇编统计数据必不可少。标准分类方案的显著例子包括按目的划分的个人消费欧洲分类（ECOICOP）和国际标准职业分类（ISCO）。#footnote[参见 #link("https://unstats.un.org/unsd/classifications/")[https://unstats.un.org/unsd/classifications/] 或 #link("https://joinup.ec.europa.eu/collection/eurostat/solution/stat-classifications")[https://joinup.ec.europa.eu/collection/eurostat/solution/stat-classifications]]。

在这些众多标准分类方案中，经济活动的分类在数据分析与解释中具有显著重要性。NACE（Nomenclature générale des activités économiques dans les communautés européennes）编码系统（Eurostat 2008）广泛用于这一任务；然而，由领域专家人工编码耗时且容易产生不一致。因此，人们对自动化 NACE 编码过程以缓解这些问题的需求日益增长。

近年来，许多统计机构已在这一任务中采用机器学习与自然语言处理（NLP）技术，例如法国国家统计与经济研究所（INSEE）（Faria and Seimandi 2023）、#footnote[另见本书 Avouac et al. (2025) 第 8.4 节。]芬兰统计局（Kärkimaa and Larja 2018）、卢森堡大公国国家统计与经济研究所（STATEC）（Huang et al. 2024）、德国联邦统计局（Kühnemann et al. 2020）、英国国家统计局（ONS）（Brown et al. 2021）以及瑞士联邦统计局（Bundesamt für Statistik 2021）等。#footnote[另一个例子见本书 Barragán et al. (2025) 第 13.2.3 节。]

尽管 NLP 共同体在文本分类方面已经积累了丰富经验，该任务仍然带来挑战，详见第 10.3 节。官方统计中的一个显著挑战涉及严格的质量要求。为应对这一障碍，自动编码通常不会直接应用于所有数据；相反，它构成统计过程的一部分，在其中能够实现准确的自动分配。对其余数据，可能需要额外的质量评估与人工编码。奥地利统计局和德国联邦统计局所介绍的技术仅聚焦于自动分类部分。

== 10.2　NACE 分类

NACE 是欧盟内经济活动的标准化分类系统。NACE 编码数据用于普查或企业统计等各种统计。它出于统计目的把经济数据组织为层次化的四级结构，便于比较和分析各成员国的经济活动。该层次结构如下：

#num-list(
  [*门类（Section）*：最宽泛的类别，由字母（A–U）表示，描述经济活动的总体部门。],
  [*大类（Division）*：由两位数字代码定义，在每个门类内提供更详细的分类。],
  [*中类（Group）*：进一步细化大类，由三位数字代码表示，指示大类内的特定领域。],
  [*小类（Class）*：最详细的层级，用四位数字代码描述中类内的精确活动。]
)

该分类系统对于欧盟范围内经济数据的协调必不可少，通过确保一致的数据收集与分析方法，在经济研究、政策制定和行政过程中发挥关键作用。

在德国，在 NACE 之上还使用更详细的第五级，称为“Wirtschaftszweigklassifikation”。在撰写本文时，当前使用的是 2008 版，但随着即将到来的 NACE 修订，它将在不久的将来更新。分类时，目标是预测尽可能最深层的代码，但所选层级的实用性取决于具体用例。

== 10.3　具体挑战

官方统计中处理 NACE 编码存在若干挑战。虽然情感或主题分类等 NLP 任务通常只涉及少量类别，但 NACE 在其最细粒度层级上包含数百个类别。标准文本分类算法和一些标注工具并非为处理如此大量的类别而设计。

类别数量庞大源于复杂的信息需求，导致类别高度细微，并且有些类别本身就难以区分。文本未必总能一致地提供这种详细程度的信息。一个实际例子是类别 46（“批发贸易，机动车辆和摩托车除外”），当文本信息没有提供关于企业客户类型的线索时，它出了名地难以与类别 47（“零售贸易，机动车辆和摩托车除外”）区分。一个例子是文本描述“Herstellung und Verkauf von Modellbauteilen”（模型部件的制造与销售）。其他文本包含必要细节，但本身可能有歧义，例如一家企业描述了分属不同 NACE 类别的多种经济活动。一个常见例子是“Einzel- und Großhandel mit Lebensmitteln aller Art”（各类食品的零售与批发）这样的笼统描述。

使用层次化类别结构引发了如何最好地处理这一问题。此外，我们注意到一个普遍问题：在所有已知用例中，训练数据都高度不平衡。

总之，官方统计中文本到代码任务的具体挑战是：

#bullet-list(
  [类别数量多],
  [类别的具体性与描述模糊或含混],
  [类别不平衡],
  [类别层次化结构]
)

这些挑战不仅使自动编码复杂化，也使人工编码复杂化。人工编码员面临的任务是理解所有类别，在歧义或含糊情况下作出适当选择，并为文本标注确定正确的层级。自动编码取决于顶级的训练数据质量，任何标注不一致都会被机器学习算法所反映。

此外，缺乏高质量的德语 NLP 工具构成了一个主要影响自动编码的挑战。一个例证是缺乏与英语可用工具质量相当的先进德语词干提取器或词形还原器。此外，大语言模型（LLM）在英语中的表现优于德语。

== 10.4　奥地利统计局的用例

奥地利统计局在 ESSnet 可信智能统计——网络智能网络（资助协议编号 101035829）中调查了统计企业登记册（SBR）中企业的 NACE 分类。分析任务之一是通过分析从企业网站收集的文本推导企业的 NACE 代码。分析聚焦于对两位 NACE 代码进行分类。本节阐述所采用的方法学方法并呈现该任务的结果。

=== 10.4.1　数据获取

网站文本主要是为属于 2019 至 2021 年奥地利企业信息与通信技术（ICT）使用情况年度调查抽样总体的企业收集的。此外，在 2021 年 ICT 调查期间，还纳入了员工人数为 5 至 9 人的企业网站，以获取网站文本数据。在每个调查年度，奥地利统计局使用其内部 URL 查找程序为 ICT 样本和抽样总体中的企业获取网站。

URL 查找程序使用 Google Search API，以及 R 编程语言（R Core Team 2023）和 Selenium。#footnote[Selenium 是一个 Web 浏览器自动化框架，另见 #link("https://www.selenium.dev/")[https://www.selenium.dev/]。] 首先，使用 Google Search API 为每家企业检索一组候选 URL。搜索字符串包含从 SBR 获取的企业名称和地址。对一人企业，搜索字符串不包含企业名称，而是使用关于企业地址的更多细节。API 配置包含一份从搜索结果中屏蔽的 URL 的长清单。从 Google Search 收到的 URL 经过进一步处理，以去除重复项，并为区域化网站保留按国家编码的文件夹。预处理每家企业 $e_i$（$i = 1, dots, N$）之后，得到一组可能需要匹配的候选网站 $u_(1(i)), dots, u_(n(i))$。

ICT 2021 总体包含约 41,000 个法律单位，经预处理后得到约 90,000 个待抓取 URL。这些 URL 使用 R 包 RSelenium 抓取；见 Harrison (2020)。

在抓取过程中，爬虫抓取同一域名下的主页和最多 25 个子页面，同时遵守 robots.txt 排除协议。爬虫被指示寻找某些子页面，例如“imprint”“contact”“impressum”，这些页面可能包含网站所有者的名称、联系信息以及增值税或商业登记号（CRN）。在奥地利，企业在法律上有义务表明自身身份，并且许多情况下还须在网页上列出增值税号或 CRN。这些登记号在 SBR 中可用，构成把企业与网站关联的可靠来源。

从某个 URL 的已抓取网页中提取的文本经过过滤过程，去除所有 HTML 标签和嵌入代码，只保留文本内容。随后，这些文本片段经过进一步处理，使用正则表达式抽取任何增值税号或 CRN 细节。

网站中出现增值税号或 CRN，使得能够确定性地链接到相应企业。通过识别增值税号或 CRN，约 64% 的企业可以确定性地链接到网站。

总体而言，收集的数据包含超过 128,000 个网站—企业对 $(e_i, u_i)$，其中约 88,600 个网站链接到约 62,500 家企业。由于 ICT 总体多年来没有剧烈变化，企业—网站对每年都被抓取。

=== 10.4.2　数据预处理

在应用分类模型之前，对从网站收集的文本进行预处理：

#bullet-list(
  [使用 #link("https://www.openthesaurus.de/about/download")[https://www.openthesaurus.de/about/download] 上可用的德语形态词典转换每个词。#footnote[2024 年 5 月 17 日访问。]],
  [删除所有数字和标点。],
  [删除不属于德语词典的字符。],
  [删除德语停用词。]
)

为此，“词”被定义为两个空格之间或位于段落或句子开头／结尾的、不含任何空格的连续字符序列。

=== 10.4.3　特征选择

应用预处理步骤之后，抓取的文本包含超过两百万个不同词；因此，在应用分类模型之前需要一种特征选择策略。最初，由分类单位使用并维护的 NACE 代码描述（包括示例）被考虑为一组特征。此外，还考虑了奥地利商会的经济分类描述。该集合包含约 21,000 个词，但其中只有约 55% 出现在处理后的文本数据中。因此，测试了 Uysal (2016) 提出的特征选择策略。在 Uysal (2016) 中，把全局和局部特征选择分数相结合，以选择一组平衡的特征用于分类模型。全局特征选择分数决定特征的总体重要性，局部特征选择分数解决选择平衡特征集的问题。对全局特征选择分数，我们测试了基尼指数（GI）、区分特征选择器（DFS）和信息增益（IG）。对局部特征选择分数，我们使用优势比（OR）。特征选择策略应用于按各企业两位 NACE 代码分组的处理后文本。

最初，选择策略应用于所有可用数据，以抽取有助于预测两位 NACE 代码的词。需要注意的是，在把数据划分为训练集和测试集之后选择特征代表更现实的场景，因为在这种情况下测试数据部分不能影响特征子集的选择。然而，由于该特征选择方法计算密集，执行一次是测试该方法的一种便捷选择。

我们应用选择策略为每个两位 NACE 代码选择最多 200 个和 500 个词。在下文讨论中，我们将这些词集记为 $W_200$ 和 $W_500$。

=== 10.4.4　分类器

为预测 NACE 代码，测试了两种不同模型：第一，使用 R 包 Keras 和 TensorFlow 软件的神经网络模型，见 Allaire and Chollet (2019) 与 Abadi et al. (2015)；第二，XGBoost 算法，见 Chen and Guestrin (2016)，可通过 R 包 xgboost 使用，见 Chen et al. (2023)。测试神经网络模型的动机基于现代神经网络软件的高效实现，它专为处理数千个特征而设计。此外，使用预训练词嵌入可能在不要求大量数据的情况下提高预测质量。

神经网络模型以两种不同架构应用。第一种架构仅由前馈层组成，使用网页中词的独热编码作为输入，并经词频—逆文档频率（TF-IDF）变换加权。用作特征的词集为 $W_200$。图 10.1 展示了该神经网络的架构。

第二种模型设定建立在第一种之上，纳入用 $W_500$ 找到的额外输入特征。这些特征使用预训练词嵌入进行变换，并对词嵌入应用多个卷积滤波器。前馈层与卷积层的输出在倒数第二层拼接，然后送入最终 softmax 层。词嵌入使用 fastText 的 300 维预训练嵌入；见 Joulin et al. (2016)。这些嵌入在维基百科和 Common Crawl#footnote[#link("https://commoncrawl.org/")[https://commoncrawl.org/]]（一个开放的网络抓取数据仓库）上训练。在应用这些词嵌入之前，应用 Raunak (2017) 提出的降维算法，把维度从 300 降至 50。该算法结合使用主成分分析算法和所谓的后处理算法，见 Mu et al. (2018)，以生成更低维的嵌入。后处理算法旨在消除嵌入中常见的主导方向。降维算法主要用于减少训练时间，初步测试表明降维对预测质量的性能损失极小。

图 10.2 展示了第二种模型设定的架构。两个神经网络模型的超参数显示于图 10.1 和图 10.2，它们通过一个额外的超参数调优步骤、采用 80–20 的训练—测试划分确定。

与设定神经网络模型相比，XGBoost 算法应用起来更直接。除了更易使用之外，XGBoost 还能处理稀疏矩阵，这显著减少了模型训练期间的内存消耗。表 10.1 展示了为 XGBoost 算法选择的超参数。这些参数并非通过超参数调优得出，而是取自另一个证明其有用的分类任务。

#fig("10.1", image("../figures/fig10.1.svg", width: 88%), [神经网络架构：宽模型])

#fig("10.2", image("../figures/fig10.2.svg", width: 84%), [神经网络架构：宽与深模型])

#tab("10.1", [为 XGBoost 算法选择的超参数], {
  set text(size: 8.8pt)
  set par(leading: 0.68em)
  table(
    columns: (1.5fr, 1.1fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*参数*], [*取值*]),
    [nrounds], [1,000],
    [max_depth], [7],
    [eta], [0.01],
    [subsample], [0.5],
    [colsample_bytree], [1],
    [eval_metric], [mlogloss],
    [objective], [multi:softprob],
  )
})

=== 10.4.5　结果

本小节呈现分类器在不同设置下应用的性能度量。模型使用五折交叉验证评估四次，采用 80–20 划分，共 20 次预测运行。除直接使用分类器之外，还应用了两种额外设置：一种使用第一级 NACE 上的预测作为预测变量；另一种旨在通过只选择网站上可能包含所涉企业信息的子页面文本，来限制噪声数量。

==== 10.4.5.1　使用更高层级层次的预测

NACE 代码的层次结构可能改善模型的预测质量，因为直观上看，对更高层级 NACE 代码建模似乎是稍微更直接的任务。为实现这一想法，训练一个模型为每个企业—URL 对 $(e_i, u_i)$ 预测 NACE 第 1 级代码。这使用五折交叉验证完成四次，随后把所得四个概率向量的平均值用作额外输入。对 NACE 第 1 级预测，针对不同 NACE 第 1 级代码应用第 10.5.2.2 节讨论的特征选择方法。独热编码方案对每个 NACE 第 1 级代码共使用 500 个词，词嵌入对每个 NACE 第 1 级代码使用 1,500 个词。用于预测的模型是图 10.2 所示的神经网络模型。在后续结果中，这一场景记为“层次”。

==== 10.4.5.2　选择网站的特定子页面

由于可用数据可能包含大量噪声，在特征选择之前选择可用数据的某些部分可能对预测任务有益。因此，只选择来自着陆页和某些子页面的文本作为训练输入。这些子页面定义为在其 URL 中或着陆页超引用标签之间的文本中含有以下词之一：

#qblock[
  enterprise, company, unternehmen, home, welcome, ueber, über uns, über, geschichte, about us, uber uns, about, unsere, willkommen, produkt, product, artikel, article, organisation, dienstleistung, angebot, leistung, offer
]

在后续结果中，这一场景记为“选定链接”。图 10.3 展示了每种方法在所有交叉验证运行中准确率、F1 分数和 top-5 准确率#footnote[各种评估指标的定义见 Powers (2020)。]的分布。所测试方法包括使用独热编码和词嵌入输入的神经网络（NNet）、XGBoost 模型（XGBoost）、使用预测 NACE 第 1 级概率分数（层次）以及只选择可用文本数据子集（选定链接）。由于结果表明选择分数（DFS、基尼或信息增益）之间几乎没有任何差异，XGBoost 模型和使用预测 NACE 第 1 级概率分数的神经网络（层次）只与 DFS 组合使用。此外，尽管模型的输入在词方面包含比独热编码方案多得多的信息，使用词嵌入和卷积滤波器几乎没有显示任何改进。把预测的 NACE 第 1 级代码作为模型输入（层次）改善了 F1、准确率和 top-5 准确率。使用 XGBoost 得到与神经网络相似的结果，而只选择有限数量的文本数据并未增强预测性能；对 top-5 准确率，甚至似乎产生了负面影响。

#fig("10.3", image("../figures/fig10.3.svg", width: 86%), [使用神经网络模型（NNet）、XGBoost 模型（XGBoost）、预测 NACE 第 1 级代码（层次）以及仅使用可用文本数据子集（选定链接）的总体结果。纵向面板表示不同性能度量，横向面板显示不同特征选择分数])

图 10.4 展示按员工人数分组的平均分数，分组为 $[0, 10]$、$(10, 25]$、$(25, 50]$、$(50, 100]$ 和 $100+$。该图清楚表明，随着企业规模（按员工人数）增大，预测两位 NACE 代码变得越来越困难。使用预测 NACE 第 1 级代码概率分数（层次）在几乎所有规模类别中都优于其他策略与模型。值得注意的是，XGBoost 模型在最小规模类别中表现显著差于其他模型，这可能归因于其超参数未针对这一具体问题进行微调。

图 10.5 展示当自动分类预测概率大于等于 $x$（横轴）的最高概率案例时所达到的平均准确率（纵轴）。对使用预测 NACE 第 1 级代码概率分数（青色线），分类预测概率最高的 25% 案例得到的预测准确率略低于 95%。该图表明，在自动预测相当一部分数据时，没有模型能够达到高准确率。因此，在此阶段，使用预测来支持人工编辑 NACE 代码似乎更有效。

#fig("10.4", image("../figures/fig10.4.svg", width: 86%), [每个模型的平均分数（点形状）和所用特征选择分数（灰度）。横向面板按每家企业员工人数区分结果])

#fig("10.5", image("../figures/fig10.5.svg", width: 96%), [不同模型设定（线型和点形状）与特征选择分数（灰度）下给定平均分类案例数的平均准确率。横向面板显示所用输入])

=== 10.4.6　层次化性能度量

由于 NACE 的层次结构似乎起重要作用，还使用了尊重分类层次性质的特定评估指标。为衡量预测质量，应用了遵循 Sun and Lim (2001) 的类别距离（CD）度量。给定企业 $e_i$，设 $c_i = (c_(1;i), c_(2;i), c_(3;i), c_(4;i))$ 为第 1 至 4 级的真实 NACE 代码，$c_i^* = (c_(1;i)^*, c_(2;i)^*, c_(3;i)^*, c_(4;i)^*)$ 为分类模型预测的 NACE 代码。为便于记号，令 $c_([j];i)$ 与 $c_([j];i)^*$ 包含截至第 $j$ 级的完整 NACE 代码。真实与预测 NACE 代码之间在第 $L = 1, dots, 4$ 级的类别距离可定义为

#dmath[$ "Dis"(c_i, c_i^*, L) = 2 dot (sum_(l=1)^L bb(1)_(c_([l];i)^* != c_([l];i))). $]

把层次分类视为深度为 $L$ 的图，$"Dis"(c_i, c_i^*, L)$ 是 $c_([L];i)^*$ 与 $c_([L];i)$ 之间的最短路径。对给定类别 $tilde(c)$，企业 $e_i$ 及预测 NACE $c_i^*$ 被预测为假阳性（FP）或假阴性（FN）时的贡献定义如下：

#dmath[$ "Conb"(e_i, tilde(c)) = cases(
  min(1, max(-1, 1 - ("Dis"(c_i, tilde(c), L))/L)) & "若" e_i "为 FP",
  min(1, max(-1, 1 - ("Dis"(c_i^*, tilde(c), L))/L)) & "若" e_i "为 FN".
) $]

纳入类别距离的给定类别 $tilde(c)$ 的精确率（$P R^("CD")(tilde(c))$）与召回率（$R E^("CD")(tilde(c))$）为

#dmath[$ P R^("CD")(tilde(c)) = (max(0, T P(tilde(c)) + "FpConb"(tilde(c)) + "FnConb"(tilde(c))))/(T P(tilde(c)) + "FP"(tilde(c)) + "FnConb"(tilde(c))), $]

#dmath[$ R E^("CD")(tilde(c)) = (max(0, T P(tilde(c)) + "FpConb"(tilde(c)) + "FnConb"(tilde(c))))/(T P(tilde(c)) + "FN"(tilde(c)) + "FpConb"(tilde(c))), $]

#dmath[$ A C^("CD")(tilde(c)) = (T P(tilde(c)) + T N(tilde(c)) + "FpConb"(tilde(c)) + "FnConb"(tilde(c)))/(T P(tilde(c)) + "FP"(tilde(c)) + T N(tilde(c)) + "FN"(tilde(c))), $]

其中 $"FpConb"(tilde(c))$ 与 $"FnConb"(tilde(c))$ 定义为

#dmath[$ "FpConb"(tilde(c)) := sum_(e_i in "FP") "Conb"(e_i, tilde(c)), quad "FnConb"(tilde(c)) := sum_(e_i in "FN") "Conb"(e_i, tilde(c)). $]

随后可计算基于类别距离的 F1 分数：

#dmath[$ F 1^("CD")(tilde(c)) = 2 dot (P R^("CD")(tilde(c)) dot R E^("CD")(tilde(c)))/(P R^("CD")(tilde(c)) + R E^("CD")(tilde(c))). $]

纳入类别距离概念后，分类器的总体准确率 $A C^("CD")$ 提出为

#dmath[$ A C^("CD") = (sum_(tilde(c)) T P(tilde(c)) + "FpConb"(tilde(c)))/(sum_(tilde(c)) T P(tilde(c)) + "FN"(tilde(c))). $]

上述层次化性能度量应用于先前使用 2019 至 2021 年 ICT 调查所收集数据的交叉验证运行，结果展示于图 10.6。图 10.6 以与图 10.3 相同的方式展示基于类别距离的准确率和微观 F1 分数。由于层次化性能度量直接惩罚方法——预测值 $c_([L];i)^*$ 与 $c_([L];i)$ 的距离越大惩罚越大——图 10.6 对这些性能度量显示总体较低的值。尽管如此，方法之间的排序呈现与图 10.3 相似的图景。相似结果可能是由于只预测到 NACE 第 2 级代码而未预测更细层级。

为更深入了解这一性能度量的行为，开展了额外分析以预测到第 4 级的 NACE 代码。在这一场景中，只测试单个神经网络和 XGBoost 模型。两个模型的特征选择均使用第 10.5.2.2 节描述的方法。神经网络模型为每个 NACE 级别分别训练，把来自上一更高层级的预测 NACE 代码用作额外特征。XGBoost 模型为每个 NACE 级别多次训练。对每个 NACE 第 1 级代码，训练一个额外模型预测 NACE 第 2 级代码，同样的方法应用于预测 NACE 第 3 级和第 4 级代码。预测值使用第 1 至 4 级 NACE 的模型顺序应用生成，前一层级的预测 NACE 代码定义当前层级模型的输入。表 10.2 展示这一比较的结果。与图 10.6 类似，使用层次化评估指标时方法之间的排序没有改变，这意味着两种方法在分类层次方面犯下严重程度相似的错误。

#fig("10.6", image("../figures/fig10.6.svg", width: 96%), [使用基于类别距离的评估指标时的总体结果。阴影表示使用神经网络模型（NNet）、XGBoost 模型（XGBoost）、预测 NACE 第 1 级代码（层次）以及仅使用可用文本数据子集（选定链接）。纵向面板表示不同层次化性能度量，横向面板显示不同特征选择分数])

#tab("10.2", [从 NACE 第 2 级预测到第 4 级时经典评估度量与基于类别距离的评估度量的比较], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (1.15fr, 1.85fr, 0.72fr, 0.72fr, 0.72fr),
    align: (left, left, right, right, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*度量*], [*方法*], [*NACE2*], [*NACE3*], [*NACE4*]),
    table.cell(rowspan: 2)[准确率], [NNet + 层次], [0.738], [0.663], [0.615],
    [XGBoost], [0.664], [0.547], [0.497],
    table.cell(rowspan: 2)[准确率 CD], [NNet + 层次], [0.567], [0.511], [0.467],
    [XGBoost], [0.464], [0.375], [0.340],
    table.cell(rowspan: 2)[F1], [NNet + 层次], [0.735], [0.644], [0.588],
    [XGBoost], [0.664], [0.548], [0.501],
    table.cell(rowspan: 2)[F1 CD], [NNet + 层次], [0.482], [0.424], [0.386],
    [XGBoost], [0.503], [0.365], [0.325],
  )
})

=== 10.4.7　用例结果

奥地利统计局的用例涉及利用企业网站文本预测 NACE 第 2 级代码。所采用的分类方法包括神经网络和 XGBoost 算法，并结合各种特征选择策略。结果表明，直接应用分类方法预测 NACE 代码的潜力有限。然而，把这些方法与推荐系统结合，在人工编辑企业 NACE 代码时更有前景。就所用不同方法而言，在各种性能度量上没有观察到剧烈差异。使用考虑 NACE 层次性质的特定性能度量并未揭示有关不同方法性能的额外洞见。这仅仅意味着这些方法在分类层次方面犯了相似错误。尽管如此，使用基于层次的评估指标而非经典评估指标仍应是首选，因为它尊重分类的层次性质，因而对手头任务更有用。

== 10.5　德国联邦统计局的用例

NACE 分类与德国联邦统计局（Destatis）内的若干统计相关，包括企业登记公告、企业登记册和微型普查中的应用。这里的重点是营业登记公告的分类。

营业登记公告由登记企业在其登记提交材料中自由文本字段内提供的自我描述组成。这些自我描述传统上由当地贸易办公室和联邦州统计机构分类为 NACE 代码。用例数据包含 2018 年 1 月至 2019 年 4 月的 1,596,352 个观测，覆盖除柏林外的所有联邦州。观测在各 NACE 类别之间分布非常不均匀，如图 10.7 所示。并非所有类别都在观测中出现，也并非所有观测都分类到最细的 NACE 层级，如表 10.3 所示，其中 NACE 第 5 级的平均观测数甚至不到第 2 级的 1/16。表 10.4 展示数据集中一些带有 NACE 分类代码的样本观测。

例如，类别 47（零售）以总计 266,704 个观测最为突出，而类别 05（煤炭开采）只有 1 个观测。文本长度也差异显著，从单词条目（如“Friseur”[理发师]）到长达 468 个词的一个实例，平均每条描述 8 个词。

#fig("10.7", image("../figures/fig10.7.svg", width: 84%), [数据集中 NACE 第 4 级类别的频率])

#tab("10.3", [数据集中每个 NACE 级别的观测数与类别数], {
  set text(size: 8.8pt)
  set par(leading: 0.68em)
  table(
    columns: (0.7fr, 1.3fr, 1fr, 1.5fr),
    align: (center, right, right, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*级别*], [*观测数*], [*类别数*], [*每类平均观测数*]),
    [2], [1,593,810], [85], [18,750.7],
    [3], [1,337,231], [245], [5,411.9],
    [4], [906,002], [547], [1,648.3],
    [5], [857,267], [763], [1,118.6],
  )
})

#tab("10.4", [训练数据简要摘录], {
  set text(size: 8.8pt)
  set par(leading: 0.68em)
  table(
    columns: (3.2fr, 1.2fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*描述*], [*NACE 代码*]),
    [Fahrzeugvermietung], [77.1],
    [Friseursalon], [96.02.1],
    [Verhaltensberatung für Hunde], [96.09.0],
    [Solarium, Verkauf von Umzugsartikeln], [96],
    [IT-Beratung], [62.02.0],
    [Promotion], [73.11.0],
  )
})

为用高质量数据丰富数据集，使用了德国联邦统计局提供的一份关键词清单#footnote[#link("https://www.klassifikationsserver.de/klassService/thyme/variant/wz2008")[https://www.klassifikationsserver.de/klassService/thyme/variant/wz2008]，2024 年 6 月 12 日访问。]，其中包含所有类别的标准关键词。该关键词清单目前共包含 34,528 个条目，并正在不断扩展。然而，它只用于我们实验的一个子集。

=== 10.5.1　模型设定

本节介绍用于选择和评估 NACE 分类任务所考虑的不同模型的方法。第 10.5.1.1 节解释为改进数据集质量而应用于数据集的具体步骤。第 10.5.1.2 节描述所测试的分类器以及调优和评估它们的方法。最后，第 10.5.1.3 节呈现结果。

==== 10.5.1.1　预处理

数据预处理是任何分类问题不可或缺的方面。它涉及通过各种技术改进数据质量，并把数据转换为机器可解释的格式。通过分析第 10.5.2.2 节描述的不同技术，确定了最佳方法。结果表明，清洗或字符 n-gram 等方法只带来极小乃至没有改进。因此，以性能为重点，选择词分词结合 TF-IDF 向量化。此外，词被转为小写。总之，与奥地利用例不同，只应用了非常少的预处理步骤。

==== 10.5.1.2　分类器

实验期间测试了不同分类器：#footnote[关于不同机器学习分类器的更多信息，见 Hastie et al. (2009)。]

#bullet-list(
  [*多项式朴素贝叶斯*：使用 Python 库 naive_bayes 中的 `MultinomialNB`#footnote[见 #link("https://scikit-learn.org/1.5/modules/generated/sklearn.naive_bayes.MultinomialNB.html")[https://scikit-learn.org/1.5/modules/generated/sklearn.naive_bayes.MultinomialNB.html]]],
  [*支持向量分类器*：使用 Python 库 svm 中的 `linearSVC`#footnote[见 #link("https://scikit-learn.org/dev/modules/generated/sklearn.svm.LinearSVC.html")[https://scikit-learn.org/dev/modules/generated/sklearn.svm.LinearSVC.html]]],
  [*逻辑回归*：使用 Python 库 linear_model 中的 `LogisticRegression`#footnote[见 #link("https://scikit-learn.org/1.5/modules/generated/sklearn.linear_model.LogisticRegression.html")[https://scikit-learn.org/1.5/modules/generated/sklearn.linear_model.LogisticRegression.html]]],
  [*随机森林*：使用 Python sklearn 的 ensemble 库中的 `RandomForestClassifier`#footnote[见 #link("https://scikit-learn.org/dev/modules/generated/sklearn.ensemble.RandomForestClassifier.html")[https://scikit-learn.org/dev/modules/generated/sklearn.ensemble.RandomForestClassifier.html]]],
  [*神经网络*：用 PyTorch 库实现了一个简单前馈神经网络（FNN），以特征数量作为输入层，以类别数量作为输出层，并使用 ReLU 激活函数。应用了批量归一化。通过添加隐藏层扩大网络很快导致过拟合，并未改进结果。该实验未包含关键词清单。]
)

*评估策略*

使用了来自不同设置的各种评估策略：

#num-list(
  [*设置 1*：首先对数据集应用 80–20 训练—测试划分。因此，只有一个观测的类别必须从数据中移除以避免问题。由于常规五折交叉验证要求每个类别出现五次，结果取五个不同随机种子的训练—测试划分的平均。该设置未使用关键词清单。它主要用于 Herold et al. (2022) 此前开展的实验（第 10.5.2.1–10.5.2.3 节）。],
  [*设置 2*：使用分层 85–15 训练—测试划分，移除少于三个观测的类别。#footnote[各种设置反映了不同研究者不同时点的个人选择。设置 1 由 Herold et al. (2022) 选择，设置 2 则为 Destatis 内部实验选择。] 首先，使用五折交叉验证评估模型类别、超参数与预处理步骤，其中出现少于五次的类别被移除。随后在完整训练数据集上训练最佳设置模型，并在测试数据集上验证。该设置用于主要研究，第 10.5.1.3 节报告的结果即用此方法取得。]
)

此外，使用不同度量以确保最优分类质量。除准确率外，还高度重视 F1 分数（以宏平均评估）。F1 度量特别适合高度不平衡的数据。

表 10.5 展示基于基线模型的不同分类度量。与准确率相比 F1 分数低得多，表明存在差距。这主要是因为拥有更多训练数据的类别被更准确分类，并且在准确率情形中，它们由于频率而获得更高权重；而 F1 宏分数对所有类别等权。无信息率（NIR）表示最大类别百分比。尽管基线模型结果不完美，它仍远好于猜测多数类。由于有 85 个类别，NIR 很低；但若考虑更深层级，它会更低得多。

#tab("10.5", [使用多项式朴素贝叶斯的 NACE 第 2 级分类度量], {
  set text(size: 8.8pt)
  set par(leading: 0.68em)
  table(
    columns: (0.62fr, 0.52fr, 0.62fr, 0.45fr, 0.72fr, 0.45fr, 0.42fr),
    align: center,
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 4pt, y: 2.8pt),
    table.header([*精确率*], [*召回率*], [*准确率*], [*F1*], [*ROC_AUC*], [*MCC*], [*NIR*]),
    [0.53], [0.25], [0.71], [0.28], [0.62], [0.68], [0.17],
  )
})

*超参数*

超参数是分类器设计的关键方面，因为它们定义分类器的训练方式。因此，它们对分类器的分类质量有显著影响。根据上述评估策略（第 10.5.1.2 节），超参数调优被分为两个不同设置。

*设置 1*

最初，从数据集中移除只含一个观测的类别，然后使用 `CountVectorizer` 进行特征提取。考虑以下分类器：支持向量分类器和逻辑回归。在此过程中，通过使用 Python 库 TPOT（基于树的管线优化工具）#footnote[见 #link("https://github.com/EpistasisLab/tpot")[https://github.com/EpistasisLab/tpot]]——一个使用遗传规划优化机器学习管线的自动机器学习工具——在一系列超参数配置（表 10.6 和表 10.7）中搜索最高 F1 宏分数值，确定最优超参数设置。

表 10.8 展示每个模型的最佳超参数配置。可以看出线性支持向量分类器取得最佳 F1 值。不过，它与逻辑回归最佳结果的差异很小。此外，无法识别出单个超参数选择的一般趋势。

#tab("10.6", [为逻辑回归测试的超参数配置], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (0.9fr, 3.8fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*参数*], [*配置*]),
    ['penalty'], [[‘l2’]],
    ['tol'], [[1e-5]],
    ['C'], [[$2^(-8), 2^(-6), 2^(-4), 2^(-2), 2^0, 2^2, 2^4, 2^6, 2^8$]],
    ['max_iter'], [[500]],
    ['dual'], [[False]],
  )
})

#tab("10.7", [为支持向量分类器测试的超参数配置], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (0.9fr, 3.8fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*参数*], [*配置*]),
    ['penalty'], [[‘l1’, ‘l2’]],
    ['tol'], [[1e-5]],
    ['C'], [[$2^(-8), 2^(-6), 2^(-4), 2^(-2), 2^0, 2^2, 2^4, 2^6, 2^8$]],
    ['max_iter'], [[1000]],
  )
})

#tab("10.8", [最佳模型配置], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (1.5fr, 2.6fr, 0.8fr),
    align: (left, left, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*模型*], [*参数*], [*F1*]),
    [linearsvc], [C=1, dual=False, tol=1e-05], [0.519475],
    [logisticregression], [C=16, max_iter=500, tol=1e-05], [0.513003],
  )
})

*设置 2*

使用五折交叉验证对 NACE 第 2 级测试并比较了各种预处理与模型配置，以朴素贝叶斯为基线模型。每个模型类别的最佳配置见表 10.9。逻辑回归与支持向量机分类器表现最好，F1 分数约为 0.55。尽管 SVC 的准确率略优（0.8）且 F1 分数相似，但由于 SVC 无法提供概率输出——这对细致的决策过程至关重要——选择下文所述超参数与预处理配置的逻辑回归用于进一步建模。此外，逻辑回归提供简单性与可解释性，这对实际实施有利。尽管随机森林得分较低，但通过测试额外超参数配置显示出改进潜力。在几乎所有配置中，TF-IDF 都优于词袋（BoW）。然而，最佳分词方法取决于具体模型类别。

#tab("10.9", [每个模型最佳预处理与超参数配置的准确率与 F1 分数], {
  set text(size: 7.5pt)
  set par(leading: 0.64em)
  table(
    columns: (1.3fr, 0.8fr, 0.6fr, 0.72fr, 0.48fr, 0.48fr, 1.85fr),
    align: (left, left, left, left, right, right, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 4pt, y: 2.6pt),
    table.header([*分类器*], [*向量化*], [*预处理*], [*分词*], [*准确率*], [*F1*], [*超参数配置*]),
    [朴素贝叶斯], [TF-IDF], [小写], [char(7,7)], [0.71], [0.295], [alpha=1.0, fit_prior=True],
    [支持向量分类器], [TF-IDF], [小写], [char(7,7)], [0.80], [0.545], [loss='hinge', penalty='l2', dual=True, C=1.0, tol=1e-5, max_iter=1000],
    [随机森林], [TF-IDF], [小写], [word], [0.58], [0.364], [n_estimators=100, max_depth=100, class_weight='balanced'],
    [逻辑回归], [TF-IDF], [小写], [word], [0.78], [0.549], [solver='lbfgs', penalty='l2', max_iter=5000, tol=1e-5, C=16, dual=False],
    [前馈神经网络], [TF-IDF], [小写], [word], [0.78], [0.542], [Over-/Undersampling=False, num_epochs=5, batch_size=2048],
  )
})

==== 10.5.1.3　结果

表 10.10 展示先前所选逻辑回归模型在 NACE 代码不同深度层级（从第 2 级到第 5 级）的性能度量。可以观察到从第 2 级到第 3 级性能显著下降，F1 分数降至 0.44，准确率降至 0.70。这种性能下降趋势延续到第 4 级和第 5 级，但没有那么强烈。这些结果表明模型在 NACE 分类的更细粒度上表现吃力，可能是由于更详细类别层级上复杂性增加和数据稀疏。

最显著的挑战之一——在更低 NACE 层级上加剧——是区分单个类别。因此，考虑预测概率最高的前两个类别而不只是最佳类别，可以显著改善结果。图 10.8 说明当不仅考虑最佳预测而且考虑前十个预测时，准确率与 F1 分数如何提高。总体而言，考虑十个最佳预测时，准确率可达 0.98，F1 分数可达 0.87。当考虑多个预测时，准确率与 F1 分数之间的差距大幅缩小，表明较小的类别尤其从这种方法中受益。即便只考虑前两个预测，两个指标也提高逾十个百分点：准确率从 0.78 提高到 0.89，F1 分数从 0.56 提高到 0.71。

这一问题通过考察单个类别得到很好的说明。例如，类别 56（餐饮），包括诸如“Verkauf von Wurstwaren, Gastronomie (Verkauf von Speisen und Getränken, auch alkohol. Getränke) Imbiss”（香肠制品销售、餐饮[食品与饮料销售，包括酒精饮料]、小吃店）的观测，取得相当高的 F1 分数 0.94。这一特定观测被模型以 0.97 的概率准确识别为类别 56（餐饮）。然而，观测“Backwarenverkauf und Kaffeeausschank”（烘焙食品销售与咖啡供应）被模型归类为类别 47（零售）而非数据中实际的真实类别 56（餐饮）。短语“销售烘焙食品与供应咖啡”实际上跨越两个类别：（1）“烘焙食品零售”和（2）“附带咖啡供应的餐饮”。没有额外信息，模型无法确定哪个类别占主导；因此，把它归为类别 47（零售）在逻辑上并非完全错误，但在模型的所有汇总度量中却被视为错误。有大量类似的边界情形不能清楚归入单一类别。因此，要达到接近 1 的准确率乃至更高要求的 F1 分数是不可能的。

#tab("10.10", [逻辑回归在所有 NACE 层级上的性能], {
  set text(size: 8.8pt)
  set par(leading: 0.68em)
  table(
    columns: (0.5fr, 0.55fr, 0.75fr, 0.95fr, 0.75fr, 0.6fr),
    align: center,
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 4pt, y: 2.8pt),
    table.header([*级别*], [*F1*], [*准确率*], [*平衡准确率*], [*精确率*], [*召回率*]),
    [2], [0.56], [0.78], [0.53], [0.63], [0.53],
    [3], [0.44], [0.70], [0.40], [0.52], [0.40],
    [4], [0.41], [0.68], [0.37], [0.50], [0.37],
    [5], [0.41], [0.64], [0.37], [0.50], [0.37],
  )
})

#fig("10.8", image("../figures/fig10.8.svg", width: 84%), [前十个类别预测的准确率与 F1 分数])

=== 10.5.2　进一步实验

为应对层次与数据不平衡的挑战，本节探索旨在增强自动 NACE 编码分类性能的各种方法。所讨论的技术包括数据增强和不同特征抽取方法。此外，提出了利用 NACE 代码层次结构优化分类质量并增强可解释性的想法，但方式与奥地利用例略有不同。本节还深入研究使用大语言模型（LLM）优化 NACE 编码的方法。

第 10.5.2.1 节介绍各种不同的增强与抽样方法，以处理数据不平衡并厘清决策边界。第 10.5.2.2 节描述使用字符 n-gram 和向量化方法（如词袋（BoW）或 TF-IDF）的分词过程。第 10.5.2.3 节呈现使用 NACE 层次结构的若干不同方法。最后，第 10.5.2.4 节呈现把生成式 LLM 与 top-k 选择相结合的混合方法。

每种方法都应对 NACE 编码中遇到的特定挑战，为增强整体分类过程提供洞见。

==== 10.5.2.1　数据增强

使用三种不同分类器测试数据增强的效果：朴素贝叶斯、支持向量分类器和逻辑回归。采用不同增强与抽样方法，使每个类别的数量与代表性最强类别的数量成比例。针对不同增强比例（相对于代表性最强类别的百分比）计算 F1 分数。

测试了以下方法（Chawla et al. 2002; Wei and Zou 2019）：

#bullet-list(
  [*随机过采样*：对代表性不足的类别更频繁地抽样。],
  [*SMOTE*：新样本是计数向量化数据的线性组合。为确保有足够的近邻可用，数据被过采样至最频繁类别的 10%。],
  [*随机插入*：随机复制词。],
  [*随机删除*：随机删除词。],
  [*同义词替换*：用从 Openthesaurus 网站查找的德语同义词替换单个词。]
)

增强比例分两个不同区间分析：$[0, 0.2]$，步长 0.025；以及 $[0.2, 1]$，步长 0.1。

得到以下结果：

#bullet-list(
  [*朴素贝叶斯*：各种数据增强方法产生相似结果。特别是在增强比例 0.075 到 0.1 的区间内可以观察到显著改进。这在朴素贝叶斯所需计算能力较低的背景下尤其值得注意，因为它通过使用额外增强使分类器达到普通逻辑回归和 SVC 的性能（图 10.9）。],
  [*线性支持向量分类器*：最高 F1 分数在增强比例为 0.025 时取得。特别是当增强比例高于此值时，分数显著下降，尤其是同义词替换和随机删除等方法（图 10.10）。],
  [*逻辑回归*：最高 F1 分数在增强比例 0.025 到 0.05 之间达到，其中随机插入表现最好（图 10.11）。]
)

总体而言，随机插入与随机过采样优于同义词替换和随机删除。这很可能是因为随机插入与随机过采样不会丢弃任何可能相关的数据。此外，数据增强对训练时间有可观影响，其中同义词替换过程尤其实现起来更复杂且计算密集。

#fig("10.9", image("../figures/fig10.9.svg", width: 82%), [使用数据增强的朴素贝叶斯 F1 分数])

#fig("10.10", image("../figures/fig10.10.svg", width: 82%), [使用数据增强的线性支持向量分类器 F1 分数])

#fig("10.11", image("../figures/fig10.11.svg", width: 82%), [使用数据增强的逻辑回归 F1 分数])

==== 10.5.2.2　特征抽取

特征抽取涉及选择文本数据并将其转换为算法可以处理的结构化格式。其思想是尽可能多地把文本信息转移到表示中，以获得最优分类结果（Jurafsky and Martin 2008）。特征抽取过程通常分两步进行：

#num-list(
  [*分词*：分词描述通过切分文本语料库创建词表。以下评估测试了词或字符 n-gram：
    #bullet-list(
      [单词分词],
      [双词分词],
      [跨词的字符 n-gram，$n in {2, 3, 4, 5, 6, 7, 8, 9, 10}$],
      [不跨词的字符 n-gram，$n in {2, 3, 4, 5, 6, 7, 8, 9, 10}$]
    )],
  [*向量化*：向量化步骤包括使文本可被计算读取的两种可能程序。第一是传统的 BoW 方法，统计每个词出现的频率。第二是前述的词频—逆文档频率（TF-IDF）向量化器，它相对于词在整个文档中的频率调整这些 BoW 计数。]
)

由于数据集规模，训练中断频繁发生，导致评估期间只纳入部分数据点。尽管如此，总体趋势仍可识别。为独立考察单个特征抽取方法的影响，超参数选择主要使用 Python 库 scikit-learn（sklearn）#footnote[见 #link("https://github.com/scikit-learn")[https://github.com/scikit-learn]] 的默认值。

*结果*

词分词的 F1 分数见表 10.11，它作为评估增强特征抽取方法结果的基线。

表 10.12 列出使用字符 n-gram 分词的前五个模型。使用 n-gram 时结果略好于词 token。数据集的文本不是围绕关键词组织的，而是以更自然的语言书写，这提升了 TF-IDF 的性能，因为它能够降低常见词的权重。TF-IDF 似乎是表 10.12 中最有效的方法，但为更全面的比较，还需来自更多实验的额外数据点。

#tab("10.11", [词分词比较], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (1.45fr, 1.45fr, 0.9fr, 0.85fr),
    align: (left, left, left, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*模型*], [*方法*], [*分词器*], [*F1*]),
    [SVC], [CountVectorizer], [word], [0.527982],
    [SVC], [TF-IDF], [word], [0.543232],
    [LogisticRegression], [CountVectorizer], [word], [0.524389],
    [MultinomialNB], [CountVectorizer], [word], [0.278255],
    [MultinomialNB], [TF-IDF], [word], [0.230299],
  )
})

#tab("10.12", [字符 n-gram 分词比较], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (1.45fr, 1.45fr, 0.9fr, 0.55fr, 0.85fr),
    align: (left, left, left, center, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 4pt, y: 2.8pt),
    table.header([*模型*], [*方法*], [*分词器*], [*n-gram*], [*F1*]),
    [SVC], [TF-IDF], [char], [7], [0.581615],
    [LogisticRegression], [CountVectorizer], [char], [5], [0.574495],
    [SVC], [TF-IDF], [char], [6], [0.572351],
    [SVC], [TF-IDF], [char], [8], [0.570064],
    [SVC], [TF-IDF], [char], [9], [0.568654],
  )
})

==== 10.5.2.3　层次分类

由于 NACE 代码的分类体系，测试了层次分类方法。根据 Silla and Freitas (2011)，可以使用各种方法：

#bullet-list(
  [*平坦方法*：忽略层次结构，只预测叶节点。],
  [*局部方法*：自顶向下探索层次结构的方法],
  [*全局（或大爆炸）方法*：以考虑层次结构的方式训练单个分类器]
)

所执行测试聚焦于局部方法，区分：

#bullet-list(
  [*数字层次*：层次由数字序列定义。第一级由一位数字组成，第二级由两位数字组成。首先对第一位数字作出预测，随后对第二位数字作出预测。],
  [*计数层次*：基于类别频率构建层次。出现频率低于最频繁类别 10% 的类别归为“低”，其余类别归为“高”。]
)

使用以下基估计器：

#bullet-list(
  [*多项式朴素贝叶斯*：`[MultinomialNB(alpha=1, fit_prior=True, class_prior=None)]`],
  [*支持向量分类器*：`[SVC(C=0.1, kernel="linear", probability=True, tol=0.0001)]`],
  [*逻辑回归*：`[LogisticRegression(penalty="l2", dual=False, tol=0.0001, C=1, fit_intercept=True, intercept_scaling=1, solver="lbfgs", max_iter=500)]`]
)

*结果*

总体而言，层次分类比平坦分类略有改进（图 10.12）。然而，资源需求显著更高，因为需要训练多个分类器。此外，实现也更复杂。

#fig("10.12", image("../figures/fig10.12.svg", width: 98%), [各分类器不同层次模型的比较。计数层次的 SVC 运行未成功，因此未纳入结果])

==== 10.5.2.4　大语言模型

近年来，自然语言处理领域取得了显著进展，这在很大程度上归功于大语言模型（LLM）的出现。这些模型由深度学习技术驱动并在大量文本数据上训练，在理解、生成和处理自然语言方面展现出前所未有的能力。

本节深入研究在官方统计自动 NACE 编码中使用生成式大语言模型。生成式 LLM（如 GPT 模型）在理解与生成跨领域类人文本方面展现出卓越能力。我们探索如何利用这些模型优化 NACE 编码过程、提高效率并增强所得分类的质量。

此类预训练模型的优势在于不需要定制训练或微调程序。由于经过广泛预训练，LLM 已拥有全面的世界知识，可以应用于特定任务而无需事先进行大量模型适应。生成式 LLM 理解并生成类人文本的固有能力源于其在庞大文本语料库上的预训练，这些语料库涵盖多样的语言模式与语义关系。这种既有知识使生成式 LLM 能够把握 NACE 分类中编码的经济活动描述的细微差别，并在无需任务特定训练的情况下生成准确的编码输出。

*混合模型*

为使用 LLM，把它们集成到混合模型的情境中，其中逻辑回归模型用作预选器。本节描述由该基线模型与 LLM 组合而成的混合系统。图 10.13 说明混合系统所执行分类的总体结构与工作流。系统由原始基线模型和生成式语言模型组成：前者从活动描述中选择类别子集（概率最高的前 $k$ 个类别），后者从这个预选中确定最终类别。在构建提示词时，首先提供活动描述，随后逐一列出供选择的 $k$ 个类别名称。最后，在提示词末尾，LLM 收到从所列类别中选择一个的指令。

逻辑回归模型作为预选器，根据概率缩小候选类别范围，从而减少 LLM 的搜索空间并提高其确定最终类别的效率。另一方面，LLM 通过生成捕捉活动描述及其相应类别语义细微差别的文本序列来增强分类过程，从而改进分类决策。

*选择提示词*

为深入了解提示词对混合系统性能的重要性，开展了若干实验，其中 LLM 被隔离并测试。这些实验结构如下：与图 10.13 所示不同，从 1 到 $K$ 的预选类别不由基线模型确定，而是向 LLM 呈现 $K - 1$ 个随机错误类别和一个已知正确类别供其选择。这一调整显著降低了分类难度，因为 LLM 较少收到非常相似的类别。相反，正确类别通常明显突出于其他类别，更容易识别。通过以这种方式简化问题，可以更容易考察和解释 LLM 各参数的影响。使用这一设置，我们通过测量 50 个示例上的表现揭示了一些重要参数：

#bullet-list(
  [*思维链提示*（Wei et al. 2023）：只需在提示答案之前添加一句诸如“首先按 1 到 9 的量表为每个选项与职位描述的契合程度打分”的话，我们就能检测到准确率提升。],
  [*翻译*：使用英语提示而非德语提示可提高性能，即便类别标签和活动描述仍为德语。],
  [*模型规模*：我们使用多种不同规模的 Llama 衍生模型（如 Vicuna）进行实验，观察到性能随模型参数增加而提升。]
)

把这些调整结合 LLM 模型 Solar-70B#footnote[#link("https://huggingface.co/upstage/SOLAR-0-70b-8bit")[https://huggingface.co/upstage/SOLAR-0-70b-8bit]]，系统在从九个随机类别中识别正确类别时达到约 80% 的分类准确率。

#fig("10.13", image("../figures/fig10.13.svg", width: 92%), [由逻辑回归与大语言模型组成的混合系统架构概览])

*结果*

为评估整个系统，我们开展了一项包含 150 个额外观测分类的实验。在该实验中，我们使用第 10.5.2.3 节讨论的全局分类器方法。混合系统只正确分类了 22% 的示例，性能低于单独使用逻辑回归。对误分类的人工调查显示，当类别非常相似时 LLM 面临困难，而这种情形频繁出现。然而，LLM 分类背后的推理大多合理，因为错误主要源于类别之间的高度相似，而非模型逻辑的缺陷。

=== 10.5.3　用例结果

在我们的用例中，明显的是即便像逻辑回归这样的基本机器学习算法也能取得令人满意的 top-k 结果。后续实验至多只带来边际分数提升。鉴于更复杂的方法引入额外复杂性与计算开销，一种直接的方法似乎已经足够。这种方法可以通过为潜在 NACE 类别提供推荐，有效辅助标注过程。

尽管 top-k 结果令人期待，但准确定位 top-1 结果仍然具有挑战性，特别是在类别数量众多的较低层级上，top-1 分数仍不够令人信服。建立高置信度预测对于提高统计过程中的自动化率至关重要。

低分数反映了把模糊或含混文本归入高度具体类别的挑战，这项任务即便对人类标注者也很艰巨。提高训练数据质量并进而改善自动编码结果，需要统一的标注过程、清晰的指南以及不同标注专家之间的有效沟通。然而，鉴于数据由各种分散机构独立标注，实现这一点颇为复杂。一种潜在解决方案是收集额外数据并战略性地加以利用，例如重新评估其总体质量。

== 10.6　结论

显然，尽管使用了来自奥地利统计局和 Destatis 的两个完全不同的数据集，对 NACE 代码进行分类的尝试仍可得出相似结论。对奥地利统计局的用例，关注的是 NACE 第 2 级代码预测，而 Destatis 的用例旨在预测到 NACE 第 5 级代码。在两种场景中，具有可接受误差范围的完全自动分类目前似乎都不可行。此外，两个用例的结果表明，分类算法的选择对此分类任务的预测质量影响不大。

这使训练数据收集、预处理以及最终对更清洁数据集以改进分类准确率的迫切需求变得更加重要。然而，NACE 分类所固有的特点是，特别是在更深层级上，类别之间差异变得更细、更细微，准确分类变得越来越困难。这种困难也扩展到人工分类，因为企业很复杂，并不总是容易归类。

训练数据中的这些不一致显著降低了分类质量。因此，未来研究最好聚焦于改进训练数据的预处理，以提高总体数据质量，从而提升分类质量。

#refs((
  [M. Abadi, A. Agarwal, P. Barham, E. Brevdo, Z. Chen, C. Citro, G.S. Corrado, A. Davis, J. Dean, M. Devin, S. Ghemawat, I. Goodfellow, A. Harp, G. Irving, M. Isard, Y. Jia, R. Jozefowicz, L. Kaiser, M. Kudlur, J. Levenberg, D. Mané, R. Monga, S. Moore, D. Murray, C. Olah, M. Schuster, J. Shlens, B. Steiner, I. Sutskever, K. Talwar, P. Tucker, V. Vanhoucke, V. Vasudevan, F. Viégas, O. Vinyals, P. Warden, M. Wattenberg, M. Wicke, Y. Yu, X. Zheng, TensorFlow: Large-scale machine learning on heterogeneous systems (2015). https://www.tensorflow.org/],
  [J. Allaire, F. Chollet, keras: R Interface to 'Keras' (2019). https://CRAN.R-project.org/package=keras. R package version 2.2.4.1],
  [R. Avouac, T. Faria, F. Comte, A cloud-native data science platform for official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 8 (Springer, Berlin, 2025)],
  [S. Barragán, A. Pérez-Bote, C. Sáez, D. Salgado, L. Sanguiao-Sande, Streamlining business functions in official statistical production with machine learning, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 13 (Springer, Berlin, 2025)],
  [E. Brown, H. Sands, L. Ferguson, Automated coding of Standard Industrial and Occupational Classifications (SIC/SOC). Technical report, ONS Data Science Campus, 2021. https://datasciencecampus.ons.gov.uk/projects/automated-coding-of-standard-industrial-and-occupational-classifications-sic-soc/],
  [Bundesamt für Statistik, Das Dateninnovationsprojekt 'NOGAuto'. Technical report, Bundesamt für Statistik, 2021. https://dam-api.bfs.admin.ch/hub/api/dam/assets/18465454/master],
  [N.V. Chawla, K.W. Bowyer, L.O. Hall, W.P. Kegelmeyer, SMOTE: synthetic minority over-sampling technique. J. Artif. Intell. Res. 16, 321–357 (2002)],
  [T. Chen, C. Guestrin, XGBoost: A Scalable Tree Boosting System, in _Proceedings of the 22nd ACM SIGKDD International Conference on Knowledge Discovery and Data Mining_ (Association for Computing Machinery, New York, 2016), pp. 785–794],
  [T. Chen, T. He, M. Benesty, V. Khotilovich, Y. Tang, H. Cho, K. Chen, R. Mitchell, I. Cano, T. Zhou, M. Li, J. Xie, M. Lin, Y. Geng, Y. Li, J. Yuan, xgboost: Extreme Gradient Boosting (2023). https://CRAN.R-project.org/package=xgboost. R package version 1.7.3.1],
  [Eurostat, _NACE Rev. 2 – Statistische Systematik der Wirtschaftszweige in der Europäischen Gemeinschaft_ (Amt für amtliche Veröffentlichungen der Europäischen Gemeinschaften, 2008)],
  [T. Faria, T. Seimandi, Classifying companies in France using machine learning, in _UNECE Machine Learning for Official Statistics Workshop_, 5–7 June 2023, Geneva (2023). https://unece.org/sites/default/files/2023-04/ML2023_S1_France_Faria_A.pdf],
  [J. Harrison, _R Bindings for 'Selenium WebDriver'_ (2020). https://CRAN.R-project.org/package=RSelenium. R package version 1.7.7],
  [T. Hastie, R. Tibshirani, J. Friedman, _The Elements of Statistical Learning_, 2nd edn. (Springer, Berlin, 2009)],
  [F. Herold, D. Wintergerst, J. Kaltenbacher, P. Meißner, KI-unterstützte Klassifikation deutschsprachiger Texte – Abschlussbericht. Technical report, virtual7 GmbH (2022)],
  [Y.-L. Huang, A. Cannet-Delbosq, M. Walzer, L. Maretti, C. Lamboray, M. Cordy, Y.L. Traons, An overview of STATEC's projects on automatic coding, in _Conference on Foundations and Advances of Machine Learning in Official Statistics_, 3–5 April 2024, Wiesbaden (2024)],
  [A. Joulin, E. Grave, P. Bojanowski, T. Mikolov, Bag of tricks for efficient text classification (2016). https://arxiv.org/abs/1607.01759],
  [D. Jurafsky, J. Martin, _Speech and Language Processing: An Introduction to Natural Language Processing, Computational Linguistics, and Speech Recognition_ (Pearson Prentice Hall, London, 2008)],
  [J. Kärkimaa, L. Larja, How to Make AI do Your Job for Statistical Classification of Industry and Occupation, in _BigSurv18_, 26 October 2018, Barcelona (2018). https://www.bigsurv.org/bigsurv18/uploads/216/385/AI_classification_Karkimaa_Larja.pdf],
  [H. Kühnemann, A. van Delden, D. Windmeijer, Exploring a knowledge-based approach to predicting NACE codes of enterprises based on web page texts. Stat. J. IAOS 36(3), 807–821 (2020)],
  [J. Mu, S. Bhat, P. Viswanath, All-but-the-top: simple and effective postprocessing for word representations (2018). https://arxiv.org/abs/1702.01417],
  [D.M.W. Powers, Evaluation: from precision, recall and F-measure to ROC, informedness, markedness and correlation (2020). https://arxiv.org/abs/2010.16061],
  [R Core Team, _R: A Language and Environment for Statistical Computing_ (R Foundation for Statistical Computing, 2023). https://www.R-project.org/],
  [V. Raunak, Simple and effective dimensionality reduction for word embeddings (2017). https://arxiv.org/abs/1708.03629],
  [C.N. Silla, A.A. Freitas, A survey of hierarchical classification across different application domains. Data Min. Knowl. Disc. 22, 31–72 (2011)],
  [A. Sun, E.-P. Lim, Hierarchical text classification and evaluation, in _Proceedings of the 2001 IEEE International Conference on Data Mining_ (IEEE Computer Society, Washington, 2001), pp. 521–528],
  [A.K. Uysal, An improved global feature selection scheme for text classification. Expert Syst. Appl. 43, 82–92 (2016)],
  [J. Wei, K. Zou, EDA: easy data augmentation techniques for boosting performance on text classification tasks, in _Proceedings of the 2019 Conference on Empirical Methods in Natural Language Processing and the 9th International Joint Conference on Natural Language Processing (EMNLP-IJCNLP)_, ed. by K. Inui, J. Jiang, V. Ng, X. Wan (Association for Computational Linguistics, Stroudsburg, 2019), pp. 6382–6388],
  [J. Wei, X. Wang, D. Schuurmans, M. Bosma, B. Ichter, F. Xia, E. Chi, Q. Le, D. Zhou, Chain-of-thought prompting elicits reasoning in large language models (2023). https://arxiv.org/abs/2201.11903],
))
