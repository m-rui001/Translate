#import "../template.typ": *

= 引言


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch00/WringingFlood_web.png", height: 8cm))
]


本书书名中两处出现的“现代”，反映了近年来生物数据分析领域的两次重大革命：


- 生物学过去是一门数据稀疏、往往只有定性资料的科学，如今已转变为一个定量数据产出能力可与高能物理或天文学比肩的领域，而且其数据的异质性和复杂程度要高得多。
- 统计学在 20 世纪曾是概率论和微积分的应用园地，教学上常常充满符号，并给人留下过分强调假设检验的印象；而计算机和机器可读数据的普及使统计学发生了转变。探索性数据分析、数据可视化、重抽样、模拟，以及贝叶斯思想和方法与频率学派数据分析的务实结合，都已成为工具箱的一部分。


本书的目的，是帮助从事生物学研究的科学家快速掌握许多重要的思想和方法，从而最大限度地利用自己的实验和其他可获得的数据。本书采取动手实践的方式，叙述由各类问题或特定数据类型驱动，方法和理论按需引入。我们不试图从第一性原理出发进行系统推导。本书常常会把读者直接“扔进泳池”，希望他们尽管缺少许多细节，也能自己游起来。


本书绝不能替代对基础理论的系统训练：概率论、线性代数、微积分、计算机科学、数据库、多元统计。这样的训练需要多个学期的课程学习。或许本书能激发你的兴趣，让你更深入地投入其中某个领域。


== 挑战：异质性


任何生物系统或生物体都由数以万计的组分构成，这些组分可以处于不同状态，并以多种方式相互作用。现代生物学的目标是通过获取全面——也就是高维的——数据来理解这样的系统，这些数据涵盖时间和空间背景，并带有多种协变量和相互作用。应对这种复杂性将是我们面临的首要挑战。这既包括真实的生物学复杂性，也包括我们用始终不完美的仪器所能获得的数据在实践中的复杂性和异质性。


生物数据的形式五花八门：核酸和蛋白质序列、矩形计数表、多张表格、连续变量、批次因子、表型图像、空间坐标。除了实验室实验中测得的数据，还有临床数据、环境观测、时空测量、网络和谱系树，以及生物数据库中以自由文本或受控词汇表形式积累的海量既有知识，$. . .$


#block(width: 92%, inset: (left: 14pt), stroke: (left: 1.6pt + luma(170)), above: 0.7em, below: 0.7em)[
#set par(first-line-indent: 0pt)
“同质的数据都是相似的；异质的数据各有各的异质之处。”——安娜·卡列尼娜原理。
]


正是这种异质性促使我们选择 R 和 Bioconductor 作为本书的计算平台——下文会对此作更多说明。


== 本书包含哪些内容？


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch00/FisherParadigm.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1　R.A. Fisher 所推荐的假设检验范式，要求在收集任何数据之前，先提出原假设并设计好实验。我们可以用类似的图式化方式来思考模型拟合：只需将#emph[假设 H0];替换为#emph[参数化模型];，再替换为#emph[拟合参数];。]]
]


图 1 勾勒了统计数据分析的一种顺序式图景。它源自 #raw("Fisher ( 1935 )"); 与 #raw("Neyman and Pearson ( 1936 )"); 在 20 世纪 30 年代关于显著性与假设检验的开创性工作，因而非常适合用数学形式化来处理，尤其是那些我们需要计算检验统计量在某个假设（原假设或备择假设）下的分布，或者需要设定分布假设并能寻找解析近似的部分。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch00/iterativeparadigm.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2　J.W. Tukey 建议任何分析都应从数据本身出发，他曾写道：“没有任何一部技术目录能够传达这样一种意愿：去寻找那些能够被看到的东西，无论它是否在预料之中。”#raw("( Holmes - Junca 1985 )");。]]
]


真实的科学发现很少按照图 1 那种漫画式的方式进行。#raw("Tukey ( 1977 )"); 强调了两种彼此独立的途径。第一种被他称为#strong[探索性数据分析];（#strong[EDA];）。EDA 利用数据本身来决定如何开展统计分析。EDA 建立在数据可视化之上，然后再辅之以#strong[验证性数据分析];（CDA）：即由假设驱动的推断方法，理想情况下它们应当是稳健的，且不依赖复杂的假设。Tukey 推荐了一种如图 2 所示的迭代方法，它使我们能够以不同的分辨率、从不同的视角来观察数据。这使我们能够逐步深化对数据以及数据背后自然现象的理解。


20 世纪 90 年代末的生物学提出了大$p$、小$n$问题：设想一个基因表达数据集，包含 $n = 200$ 个患者来源的组织样本和 $p = 20000$ 个基因。如果我们想构建一个回归或分类模型，用这 $20000$ 个基因（即特征）去“预测”某个临床变量，例如疾病类型或结局，那么马上就会遇到问题，因为模型参数的潜在数量可能会比测量的数量大上若干个数量级。这些问题源于参数的#emph[不可辨识性];或#emph[过拟合];。至少对于常见的模型来说确实如此，比如普通的多变量线性模型。统计学家意识到，可以通过正则化技术 #raw("( Hastie et al. 2008 )"); 施加稀疏性要求来改善这一局面，也就是说，要求许多潜在参数为零，或至少接近于零。


稀疏性原理的一种推广，可以通过援引高维统计中近年来最有力的思想之一来实现，这一思想名为#strong[经验贝叶斯];：我们不再试图从零开始学习所有参数，而是利用这样一个事实，即其中的一些参数组会是相似的，甚至完全相同。关于大规模推断这一在现代估计与假设检验中至关重要的主题，已有几部重要的专著进行了长篇论述 #raw("( Efron 2010 )");。到了 2010 年代，计算机科学家还找到了构建“深度神经网络”的方法，这类网络有时能够给出令人惊叹的预测性能，而无需太过担心参数的可辨识性或唯一性。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch00/roulette.png", width: 45%))
]


#aside-note[我们将使用轮盘图标来标示使用蒙特卡洛近似方法的地方。这一方法之所以得名，是因为它利用了随机性，类似于赌场游戏中的随机性。有趣的是，对于许多赌场游戏而言，获胜概率并无法通过解析方法求得，赌场正是依靠自己的经验数据来评估获胜赔率的。]


#emph[模拟];（simulations）在本书中扮演着至关重要的角色，因为我们需要的许多结果都超出了标准解析方法的适用范围。换句话说，模拟使我们摆脱了只能考虑“纸笔数学”所能处理的方法的束缚，也不必再为简化假设或近似是否恰当而担忧。


本书力图广泛涵盖这些方法的发展及其在当前生物学研究中的应用。我们介绍了现代生物学家需要应对的多种不同类型的数据，包括 RNA-Seq、流式细胞术、类群丰度、成像数据和单细胞测量。我们不假设读者接受过统计学方面的正规训练，但你需要对 R 有一定的熟悉，并愿意进行数学和分析性思考。


如下文所述，本书各章内容层层递进，但每章又相对自成体系，因此也可以单独研读。每章开头都有一个动机与目标部分。正文中的问题将帮助你检验自己是否跟上了思路。全书贯穿完整的 R 代码示例。你无需从 HTML 中抓取 R 代码，也不必从书中手动抄录，请直接使用本网站上的 R 文件（扩展名为 #raw(".R");）。每章末尾都有要点总结和一组习题。


#emph[生成模型];（generative models）是我们的基本构件。要想对复杂数据得出结论，为这种或那种情形下生成的数据建立简单模型往往很有用。我们通过概率论和生成模型来实现这一点，并将在第 1 章“离散数据的生成模型”中予以介绍。我们将借助免疫学和 DNA 分析的例子来描述对生物数据有用的生成模型：二项分布、多项分布和泊松随机变量。


一旦我们知道了在某个模型下数据会是什么样子，就可以开始反向思考：给定一些数据，哪个模型最有可能解释它们？这种#emph[自下而上的方法];是统计思维的核心，我们将在第 2 章“统计建模”中加以阐述。


我们在 Tukey 的框架（图 2）中看到了#emph[图形];的首要作用，因此将在第 3 章“数据可视化”中学习如何对数据进行可视化。我们将使用图形语法和 #link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];。


真实的生物数据往往具有比第 1 章“离散数据的生成模型”所能涵盖的更复杂的分布性质。我们将使用#emph[混合模型];（mixtures），并在第 4 章“混合模型”中深入探讨；混合模型使我们能够为异质性生物数据构建切合实际的模型，并为选择合适的方差稳定变换奠定坚实基础。


生物学中那些大型的矩阵式数据天然适合做#emph[聚类];（clustering）：一旦我们定义了矩阵行（即特征）之间的距离度量，就可以根据基因表达模式的相似性对基因进行聚类和分组；对列（即患者样本）也可以同样处理。我们将在第 5 章“聚类”中介绍聚类。由于聚类只依赖于距离，因此只要存在对象以及对象之间定义好的距离，我们甚至可以将其应用于非矩阵形状的数据。


沿着探索性数据分析（EDA）的思路继续前进，我们将在第 7 章“多元分析”中介绍针对简单矩阵的最基础的无监督分析方法——#emph[主成分分析];。在第 9 章“面向异构数据的多元方法”中，我们将转向组合多种数据类型的更异构的数据。在那里，我们会看到针对单细胞数据计数的非线性无监督方法。我们还将讨论如何把第 7 章“多元分析”中介绍的多元方法加以推广，用于处理类别型变量与在同一观测单元上记录的多种检测数据的组合。


图 1 所示的基本假设检验流程将在第 6 章“假设检验”中讲解。我们借此机会将其应用于 $n times p$ 数据集最常见的一类问题：哪些基因（特征）与样本的某种属性#emph[相关联];，例如疾病类型或结局？然而，常规的显著性阈值会导致大量虚假的关联：在假阳性率为 $alpha = 0.05$ 的情况下，即使 $p = 20000$ 个特征中没有一个存在真实关联，我们也会预期得到 $p alpha = 1000$ 个假阳性。因此，我们还需要处理多重检验问题。


统计学中最富有成效的思想之一是方差分解，即方差分析（ANOVA）。我们将在第 8 章“高通量计数数据与广义线性模型”中，在线性模型和广义线性模型的框架下探讨这一思想。由于我们的示例数据来自一项 RNA-Seq 实验，这也让我们有机会讨论此类计数数据的模型以及#emph[稳健性];的概念。


离开进化，生物学中的一切都将失去意义#footnote[Theodosius Dobzhansky，《#link("https://en.wikipedia.org/wiki/Nothing_in_Biology_Makes_Sense_Except_in_the_Light_of_Evolution")[离开进化论，生物学的一切都没有意义];》];，而进化关系可以方便地用系统发生树来编码。我们将在第 10 章“网络与树”中探讨网络与树。


生物学中一个丰富的数据来源是图像。在第 11 章“图像数据”中，我们将通过探索图像的特征提取与空间统计，进一步践行我们对各种异构数据类型进行探索性数据分析（EDA）的意愿。


在第 12 章“监督学习”中，我们将考察监督学习：给定每个对象的一组多元特征，训练算法来区分不同类别的对象。我们将从简单的低维特征向量和线性方法入手，然后逐步转向高维情形下分类的一些问题。这里我们聚焦于“经典”监督学习：在这种框架下，（至少在概念上）算法能够一次性、同时地获得包含真实分类结果的训练集并从中学习。我们（暂时……）不会涉及强化学习——这是一种更灵活的框架，其中一个或多个智能体通过依次执行动作并获得相应反馈，与所谓的环境进行交互来学习；因此在该框架中存在#emph[时间];和#emph[状态];的概念。


我们将在第 13 章“高通量实验及其分析的设计”中收尾，探讨实验设计与数据分析的良好实践。为此，我们将运用并反思前面各章所学到的内容。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch00/structuralescal.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3　数据分析并不是一步到位的过程。每一步都需要对数据中的部分复杂性进行可视化和分解。Tukey 的迭代式数据结构化可以概念化为 $T o t a l = V_1 + V_2 + V_3$]]
]


== 现代生物学家的计算工具


正如我们将一再看到的，可供选择的分析方法、工具和决策多种多样。只有以可复现的脚本格式认真做好记录，我们的工作才能得到验证。R 和 Bioconductor 正是提供了这样一个平台。


尽管我们动手处理多种不同类型的数据、问题和统计方法，但我们始终保持着一致的计算方式，把所有计算都纳入同一个框架之下：R 编程语言与统计环境，并由 Bioconductor 项目的生物数据基础设施和专业方法包加以增强。读者在使用本书之前，需要先对 R 有一定的熟悉。市面上有许多优秀的书籍和在线资源，其中之一是 #raw("Grolemund and Wickham ( 2017 )"); 的著作，在线地址为 #link("http://r4ds.had.co.nz")[http:\/\/r4ds.had.co.nz];。


R 代码是本书的重要组成部分。正是借助代码，我们才能把文字解释表达得明确具体。书中几乎每一幅数据可视化图形都是由所展示的代码生成的，读者应当能够复现所有这些图形，以及书中展示的其他任何结果。


#aside-note[并非所有代码都会在 HTML 页面中展示，尤其是当代码较长且对教学目标没有直接帮助时。但所有代码都可以在本网页提供的 .R 文件中获取。]


即使你已经对 R 有一定了解，也不必担心无法立刻理解书中的每一行代码。虽然我们尽量让代码清晰明了，并在可能有难度的地方给出提示和指点，但仍会遇到这样的情况：


- 调用了某个你从未见过的函数，而它做的事情颇为神秘，
- 遇到一个你看不懂的复杂 R 表达式（也许涉及 #raw("apply"); 函数，或者来自 #strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 包的数据操作）。


不要慌张。对于那个神秘的函数，可以去查看它的手册页。打开 RStudio，利用对象浏览器查看进入表达式的变量以及输出的变量。把表达式拆分开来，检查中间结果。


在第 1 章“离散数据的生成模型”和第 2 章“统计建模”中，我们使用 #strong[#link("https://cran.r-project.org/web/packages/base/")[base];]; R 的功能进行少量的绘图和数据操作。随着我们逐步需要更复杂的操作，将在第 3 章“数据可视化”中介绍 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 的绘图方式。除了强大的图形语法（grammar of graphics）概念使我们能够仅用有限的指令生成复杂的图形之外，这也意味着要采用 #strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 的方式进行数据操作。


==== 为什么选择 R 和 Bioconductor？


我们之所以选择在 R #raw("( Ihaka and Gentleman 1996 )"); 和 Bioconductor #raw("( Huber et al. 2015 )"); 平台上展示所有分析，原因有很多：


#aside-note[请下载 #link("https://cran.r-project.org/")[R]; 和 #link("https://posit.co/downloads/")[Rstudio];，以便跟读书中的代码。]


#strong[前沿的解决方案。];超过 20,000 个软件包的可用性确保了几乎所有统计方法都能使用，包括最新的进展。此外，还有来自计算机科学、数学、机器学习、数据管理、可视化和互联网技术的众多方法的实现或接口。这让专家们数以千计人年的工作成果触手可及。


#strong[开源且由社区共有。];R 和 Bioconductor 由庞大的开发者社区协作构建，并不断接受成千上万用户的试用与检验。


#strong[数据输入与整理。];Bioconductor 软件包支持读取现代生物学所用测量仪器产生的多种数据类型和格式，以及所需的各种技术专属的“预处理”例程。社区积极跟进仪器市场的快速发展，使这些内容始终保持最新。


#strong[模拟。];每种已知的统计分布都有相应的随机数生成器，还有用于线性代数、优化等的强大数值计算例程。


#strong[可视化与展示。];R 可以制作美观的、达到出版质量的图形。我们专门用第 3 章“数据可视化”来讨论这一主题，并在整本书中大量练习数据可视化。


#strong[易于使用的交互式开发环境。];#strong[RStudio]; 使用简单且充满乐趣，能在 R 编程的各个方面提供帮助。对于践行图 2 所概括的迭代式数据分析方法而言，它是必不可少的一环。


#strong[可重复性。];正如实验记录本是实验室工作的标准良好实践一样，我们提倡使用以 R markdown 或 quarto 格式编写的计算日记。我们使用 #strong[#link("https://quarto.org/")[quarto];]; 系统将这些文件转换为易于阅读、便于分享的 HTML 或 PDF 文档。这些文档甚至可以成为完整的科学论文或补充材料。再配合版本控制系统，这种方法还有助于追踪变更。


#strong[协作环境。];Quarto 只需极少的工作量，就能创建包含代码、文本、图形和表格的网站。


#strong[丰富的数据结构。];Bioconductor 项目定义了专门的数据容器来表示复杂的生物学数据集。这些容器有助于保持数据的一致性、安全性并便于使用。


#strong[互操作性与分布式开发。];尤其是 Bioconductor，其中包含来自不同作者的众多软件包，覆盖了广泛的功能，但由于采用了共同的数据容器，它们之间仍能互操作。


#strong[文档。];许多 R 软件包都配有出色的文档，包括函数手册页和 vignette。vignette 通常是了解一个软件包的最佳起点，因为它从较高的层面叙述了该软件包的功能，而手册页则详细介绍了每个函数的输入、输出和内部工作原理。此外，针对使用 R 和 Bioconductor 的诸多方面，还有在线教程、论坛和邮件列表可供参考。


#strong[高级语言。];R 是一种解释型高级语言。它源自 LISP，并具有函数式编程特性，这意味着代码即数据、可以对代码进行计算，这不仅使编程高效，而且充满乐趣。这些特性便于构建强大的领域专用语言#footnote[例如 R 的公式接口、#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 中的图形语法、#strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 的数据操作功能，以及 R markdown。];。R 并非一成不变的语言——纵观其历史，它一直在积极演进，不断改进。


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.45em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Efron, Bradley. 2010. Large-Scale Inference: Empirical Bayes Methods for Estimation, Testing, and Prediction. Cambridge University Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Fisher, Ronald Aylmer. 1935. The Design of Experiments. Oliver & Boyd. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Grolemund, Garrett, and Hadley Wickham. 2017. R for Data Science. O’ Reilly. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hastie, Trevor, Robert Tibshirani, and Jerome Friedman. 2008. The Elements of Statistical Learning. $2^(upright("nd"))$. Springer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes - Junca, Susan. 1985. “Outils Informatiques Pour l’évaluation de La Pertinence d’un résultat En Analyse Des Données.” PhD thesis, Université Montpellier II, France. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Huber, Wolfgang, Vincent J Carey, Robert Gentleman, et al. 2015. “Orchestrating High-Throughput Genomic Analysis with Bioconductor.” Nature Methods 12 (2): 115–21. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ihaka, Ross, and Robert Gentleman. 1996. “R: A Language for Data Analysis and Graphics.” Journal of Computational and Graphical Statistics 5 (3): 299–314. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Neyman, Jerzy, and Egon S Pearson. 1936. Sufficient Statistics and Uniformly Most Powerful Tests of Statistical Hypotheses. University California Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Tukey, John W. 1977. “Exploratory Data Analysis.” Massachusetts: Addison-Wesley. ]]
]

