#import "../template.typ": *

= 第 13 章　高通量实验设计及其分析


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/RAFisherSmoking.png", width: 45%))
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/dailies_icon.png", width: 45%))
]


#aside-note[正如电影导演会查看每天的拍摄样片，以便在灯光或拍摄方面的问题影响到过多镜头素材之前将其纠正，最好不要等到实验的全部运行都结束之后才去查看数据。中途的数据分析和可视化能够追踪意想不到的变异来源，让你得以及时调整实验方案。关于实验的序贯设计，人们已经了解了很多 #raw("( Mead 1990 )");，但即便在更务实的场景中，在变异来源出现时便察觉它们并对其加以校正也十分重要。]


至此，我们已经见识了许多不同的生物学数据集和数据类型，以及分析它们的方法。在本书的结尾，我们回顾一下所学到的一些一般性经验。有三条极好的建议：


- #strong[如何分析？];实验设计之父之一 R.A. Fisher #raw("( Fisher 1935 )"); 曾有一句名言：#emph[实验结束后才去咨询统计学家，往往只是请他做一次尸检。他或许能说出实验死于何因];#footnote[1938 年第一届印度统计大会主席致辞。Sankhya 4, 14-17。];。因此，在设计实验时就要把分析考虑在内，这一点十分重要。不要等到数据拿到手之后，才开始思考如何分析。
- #strong[何时？];日常做法：一旦获得第一批数据，就立即开始分析。不要等到所有数据都收集完毕，那时再排查问题已为时过晚。
- #strong[写什么？];在分析数据的同时就开始撰写论文。只有当你动笔写作、试图呈现结果与结论时，才会意识到当初本应做些什么，才能为它们提供恰当的支持。


== 13.1　本章目标


在本章中，我们将：


- 建立一个简单的分类框架，用以区分实验有哪些类型，以及我们在各类实验中所拥有的控制程度有何不同。
- 回顾如何区分几种不同类型的变异性：误差、噪声与偏倚。
- 讨论我们需要操心的问题：混杂、依赖性与批次效应。我们将提出那个著名的问题：#emph[需要多少次重复？];
- 回顾均值-方差关系背后的基本思想，以及这些关系如何告诉我们是否要对数据进行变换、又该如何变换。
- 计算技术与工具是完成工作的必备条件。我们将讨论高效的工作流设计、数据表示与计算。
- 在分析流程中，要留意数据汇总的步骤以及充分性的问题——以免我们在“上游”的某个步骤中丢弃了重要信息，导致它在“下游”缺失，给我们带来麻烦。


== 13.2　实验的类型


==== “足够好”的艺术。


我们需要实验设计，以应对这样的事实：资源是有限的，仪器并不完美，而现实世界又十分复杂。尽管如此，我们仍希望获得尽可能好的结果。这不可避免地会带来艰难的抉择与权衡。#strong[实验设计];的目的就是让这类决策理性化。我们的实验干预和测量仪器的精密度与准确度都是有限的；通常我们在一开始并不知道这些局限，必须收集#strong[初步数据];来估计它们。我们可能只能间接而非直接地观察所关注的现象。我们的处理条件可能带有不希望出现却难以避免的副作用，我们的测量可能叠加了干扰信号或“背景噪声”。出于实际和经济方面的原因，样本量总是有限的。规定不切实际的理想标准没有什么意义——我们需要做出务实且可行的选择。#raw("( Bacher and Kendziorski 2016 )"); 中的一段引文清楚地说明了这一点：“一般而言，一个设计良好的实验应当具有足够的统计功效，并且在这类实验中，可能系统性影响测量的技术假象和生物学特征都通过平衡、随机化或其他某种控制方式加以处理，从而最大限度地减少对所研究效应产生多种解释的可能性。”


首先，让我们讨论几种主要的实验类型，因为每一种类型都需要不同的方法。


在#strong[受控实验];中，我们能够控制所有相关变量：所研究的（模式）系统、环境条件以及实验读出指标。例如，我们可以让一种表征完善的细胞系在实验室条件下、在确定的培养基、温度和气体环境中生长，施用精确剂量的药物，并在 72 小时后测量某个特定通路报告基因的活性。


在#strong[研究];中，我们的控制较少：可能影响测量结果的重要条件不受研究者控制，通常是由于伦理方面的考虑或实际操作上的限制。例如，在生态学野外研究中，这可能是天气、营养资源的可获得性或捕食者的活动。在#strong[观察性研究];中，甚至连所关注的变量也不受研究者控制。例如，在临床试验中，这可能是个体受试者被分配到各组的方式。由于存在很多混杂的可能性（见 13.4.1 节），观察性研究的结果解释可能颇为困难。“相关并非因果”这句老话在此正适用。


在#strong[随机对照试验];中，我们仍然需要应对对许多影响结果的因素缺乏控制的问题，但我们控制着所关注变量的分配（例如临床试验中的治疗类型），因此我们可以预期——只要样本量足够大——所有干扰效应都会被平均掉，观察到的效应确实可以因果地归因于该干预。这类试验通常是#strong[前瞻性];的#footnote[与之相对的词是回顾性；观察性研究既可以是前瞻性的，也可以是回顾性的。];，也就是说，在将患者分配到各组时，结果尚属未知。


#strong[荟萃分析];是对以往若干实验或研究进行的一种观察性研究。开展荟萃分析的动机之一，是通过增大有效样本量来提高统计功效。另一个动机是克服单个实验或研究自身的局限：这些实验或研究可能受到研究者偏倚或其他偏倚的影响，可能统计功效不足，也可能存在这样那样的缺陷或受随机因素影响。人们希望，通过汇总多项研究的结果，这类“研究层面”的问题能够被平均抵消。


== 13.3　误差的分解：偏倚与噪声


我们大体上把误差区分为两类。第一类我们称之为#strong[噪声];，只要重复实验的次数足够多，它就会“平均掉”。第二类我们称之为#strong[偏倚];，它不会消失；而且重复次数越多，它反而越发明显。回想一下图 12.18 中的靶心图：在下方那幅图中，噪声很大，但没有偏倚，点云的中心位置是正确的。在上方那幅图中，噪声要小得多，却存在偏倚。无论重复多少次，都无法弥补点的中心位置不对这一事实。


偏差比噪声更难处理：噪声只需查看重复样本就能轻易识别，而且随着分析的重复样本越来越多，它会逐渐被平均掉。而对于偏差，我们甚至可能难以察觉它的存在，之后还需要想办法测量它并加以校正，这通常要借助某种定量模型。


#callout("warning", [问题 13.1])[
请举出前面章节中的两个例子，说明我们曾对高通量数据中的偏差进行过建模。

]


#callout("note", [解答])[
例如，在第 8 章中，我们用 gamma-Poisson 分布对抽样噪声进行建模，用文库大小因子估计测序深度偏差，并在差异表达检验中将其纳入考虑。我们还通过在广义线性模型中引入区组因子，对两种不同测序方案（单端、双端）造成的抽样偏差进行了建模。

]


=== 13.3.1　误差模型：噪声与否，见仁见智


大多数涉及 DNA 聚合物的生化或物理过程的效率都取决于其序列组成。例如，长同聚物片段、回文序列的出现，以及总体或局部的 GC 含量，都可能改变 PCR 的效率，或者影响聚合物被拉过纳米孔时的动力学。这类效应的大小和性质很难建模：它们以微妙的方式依赖于浓度、温度、所用酶等因素。那么：在分析 RNA-Seq 数据时，我们应该把 GC 含量当作噪声还是偏差？


#callout("warning", [问题 13.2])[
#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 方法是如何处理这个问题的？

]


#callout("note", [解答])[
#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 同时提供了这两种选项。如果使用大小因子来对每个样本的抽样偏差建模，那么这类效应就不会被显式建模。


#emph[注：];这里的假设是，对每个基因而言，任何此类偏差在所有样本中都会以相同的方式影响计数，因此在差异表达分析中会相互抵消。如果这些效应是样本特异性的，则被视为噪声。不过，正如其文档（vignette）所述，#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 也允许为矩阵指定依赖于样本#emph[和];基因的归一化因子，这些因子旨在显式地估计此类偏差。


请记住，按照惯例，这里的名词 #emph[sample];（样本）指的是计数矩阵的一列，例如对应于某一生物学条件的一个重复的一条测序文库。同一个词（此处为动词形式 #emph[sampling];，即抽样）也用于更一般的统计学含义，比如“从某个分布中抽取的一个数据样本”。这种歧义没有简单的规避办法，我们只需对此有所意识即可。

]


正式的误差模型可以帮助我们把变异性分解为噪声和偏差。你可能遇到过一种标准的分解方法，称为方差分析（ANOVA，ANalysis Of VAriance）。在这类模型中，变异性用平方和来度量，并按其来源进行分配。例如，在第 12 章用线性判别分析（LDA）做监督分类时，我们计算了总平方和 $C$：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
C_("总计") = C_("组内") + C_("组间") .
$, text(size: 9pt)[(13.1)])]



然而，这样的分解通常有多种做法：某个效应在某一阶段被视为组内变异（噪声），但一旦划分出合适的（子）组，就可能被视为组间效应。


==== 确定性与偶然性。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/cointosser3_web.jpg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.1　一台精心构造的抛硬币机器可以做到确定性地抛出硬币。]]
]


人人都认为抛硬币的结果是随机的，是噪声的完美例证。但如果我们细致地记录抛硬币的初始条件并求解力学方程，就能预测硬币哪一面朝上的概率更大 #raw("( Diaconis et al. 2007 )");。


因此，与其追问某个效应或过程#emph[是];随机的还是确定性的，更有意义的说法是：我们是否#emph[想要];把它作为偏差确定性地建模，还是忽略其细节、把它当作随机的，并采用概率建模（噪声）。从这个意义上说，概率模型是一种量化我们无知、驯服不确定性的方式。


==== 潜在因子。


有时我们明确知道导致偏倚的因素，例如，在实验的不同阶段使用了不同批次的试剂。我们将其称为#strong[批次效应];#raw("( Leek et al. 2010 )");。另一些时候，我们可能预期这类因素在起作用，但并没有关于它们的明确记录。我们将其称为#strong[潜在因素];。我们可以把它们当作额外叠加的噪声来处理，在第 4 章中我们看到了如何用混合模型来做到这一点。但这可能还不够：对于高维数据，由潜在因素引起的噪声往往是相关的，这可能导致错误的推断#raw("( Leek et al. 2010 )");。好消息是，这些相关性本身也可以被利用起来，从数据中估计潜在因素，并将其建模为偏倚，从而降低噪声#raw("( Leek and Storey 2007 ; Stegle et al. 2010 )");。


=== 13.3.2　生物学重复与技术重复


#callout("warning", [问题 13.3])[
假设你想检验一种减肥药是否有效。你会选择以下哪种研究设计：


- 一个人在毫克精度的天平上称重，重复 20 次。他执行节食计划，四周后再次称重，同样重复 20 次。
- 十个人各自用家中的体重秤称一次体重并报告数值。四周后，他们再次称重并报告。


第一种方案肯定更好吧？毕竟它在非常精密的仪器上重复了 20 次，而第二种方案只在较旧的设备上称了十次。

]


#callout("note", [解答])[
这里我们看到的（略显直白的）例子，展示的是#strong[技术重复];与#strong[生物学重复];之间的区别。重复次数的多少，远不如允许哪些类型的变异影响重复结果来得重要。第一种设计中的 20 次重复，浪费在对我们已经以足够高的精度了解的事物进行重复测量上。而远为重要的问题——效应能否推广到不同的人——则要靠第二种设计才能开始回答，尽管在实际中需要更多的人。


#emph[注意：];只有当研究中的样本是该总体的有代表性的随机样本时，才能对更广泛的总体做出推断或推广。在第一种情形中，即使体重确实减轻了，也只能对那个人在那一时点的情况做出推断。

]


在生物学实验中也会出现类似的问题，例如，你是倾向于在同一细胞系上做五次重复，还是在三种不同的细胞系上各做一次重复？


#callout("warning", [问题 13.4])[
要用 1000 Genomes 项目所使用的测序技术进行可靠的变异检测，每个基因组大约需要 $30 times$ 的覆盖度。然而，该项目产生的数据对 1,092 个个体而言平均测序深度仅为 5.1#raw("( 1000 Genomes Project Consortium 2012 )");。为什么选择了这样的研究设计？

]


#callout("note", [解答])[
该项目的目标是寻找常见的遗传变异，即在人群中出现频率超过（比如说）1% 的变异，而不是对个体进行高置信度的基因型判定。因此，以低覆盖度对更多个体进行测序（例如以 5x 覆盖度测序 1092 个个体）比以高覆盖度对较少个体测序（例如以 30x 覆盖度测序 182 个个体）更具成本效益。这样，常见变异仍能在 $> = 30$ 覆盖度下被发现（$1092 times 1 % times 5 = 55$），因为它们会出现在这 1000 人中的多个个体里；而且还能发现更多的变异，并对它们的人群频率做出更精确的估计。

]


“技术重复与生物学重复”这一术语有一定价值，但往往过于粗糙。所观测到的效应能否推广，涉及许多不同的层面：不同的实验室、同一实验室内的不同操作者、不同的技术、同一技术下的不同仪器、实验方案的不同变体、不同的品系、窝别、性别、个体动物，等等。更好的做法是更明确地指明重复所处的层级。


=== 13.3.3　单位与倍数变化


物理学中的测量通常以 SI#footnote[国际单位制（法语：Système International d’Unités）]; 单位（如米、千克、秒）的倍数来报告。澳大利亚某实验室用一台仪器以米为单位测得的长度，可以直接与一年后加拿大某实验室用另一台仪器测得的结果，甚至与遥远星系中外星科学家的测量结果相比较。而在生物学中，做出如此标准化的测量往往既不可能也不现实。这里的情况更像是用人体部位（英尺、英寸等）来度量长度，而且这些身体部位的大小在不同城镇、不同国家都不相同，更不用说不同的星系了。


生物学家常常以某个局部的、多少有些临时性的参照物为基准（即相对于该参照的倍数变化）来报告测量结果。这样做的问题在于，倍数变化和比例都是比值。其分母是一个随机变量（它在不同实验室之间、甚至在不同实验之间都可能不同），这会造成很高的不稳定性，以及各实验之间极不均衡的方差；参见本章稍后关于变换与充分性的章节。即使存在看似绝对的数值（例如 RNA-Seq 实验中的 TPKM 值），由于实验特异的抽样偏差，它们也无法换算成通用的单位，而且往往缺少对其精度的说明。


=== 13.3.4　常规噪声与灾难性噪声


常规的噪声可以用简单的概率模型来建模，例如独立的正态分布、泊松分布，或者诸如伽马–泊松或拉普拉斯之类的混合模型。在数据分析中，我们可以用相对直接的方法将这类噪声考虑在内，并计算出出现异常大或异常小的数值的概率。但在现实世界中，这只是问题的一部分：测量值可能完全超出正常范围（样本调换、污染或软件缺陷），而且可能同时出现多处异常（一整块微孔板出了问题，影响从中测得的所有数据）。这类事件很难建模，甚至难以校正——应对它们的最佳办法就是数据质量评估、离群值检测以及有记录的剔除。


== 13.4　实验设计的基本原则


=== 13.4.1　混杂


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/fig-confounding-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.2　对疾病样本与健康样本之间某个（假想的）生物标志物的比较。如果我们只看到左图所示的信息，可能会认为该生物标志物在检测疾病方面表现良好。但如果再被告知数据是在两个不同的批次中获取的（例如不同的实验室、不同的仪器、不同的时间点），如右图所示，那么结论就会有所不同。]]
]


#callout("warning", [问题 13.5])[
考虑图 13.2 所示的数据。我们如何判断生物标志物水平上观察到的差异究竟是由疾病与健康状态之别造成的，还是由批次造成的？

]


#callout("note", [解答])[
仅凭这些数据无法判断：这两个变量是混杂的。

]


#strong[混杂];不一定只发生在生物学变量与技术变量之间，也可能更加微妙。例如，该生物标志物可能与疾病没有直接关系——它可能只是某种生活方式的标志，而这种生活方式会导致疾病（以及其他后果）；或者它只是某种炎症的标志，而这种炎症由疾病引起（也可能由许多其他因素引起），等等。


=== 13.4.2　效应量与重复


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/Avicenna.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.3　正是因为存在混杂，波斯医学家兼科学家#link("https://en.wikipedia.org/wiki/Avicenna")[Abu ’Ali al-Husayn ibn Sina (Avicenna)];在公元 1020 年前后列出的实验设计七条规则中，有一条便是“一次只研究疾病的一种可能病因”#raw("( Stigler 2016 )");。]]
]


效应量是两组中心之间的差异，如图 13.4 中红色箭头所示。每组样本量越大，对各组的中心位置以及效应量的估计就越精确，从而提高我们检出差异的统计功效（图 13.5）。另一方面，生物标志物作为区分健康与疾病状态单个样本的诊断指标，其表现取决于组内分布（以及两种状态的相对患病率），并不会因增加重复而得到改善。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/fig-effectsize-1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.4　红色箭头表示效应量，以两组中心之间的差异来度量。这里我们用中位数来确定中心位置；有时也会使用均值。]]
]


```
In chunk 'fig-comparesamplesize': Warning: Removed 1 row containing non-finite outside the scale range(`stat_boxplot()`).
```


```
In chunk 'fig-comparesamplesize': Warning: Removed 1 row containing missing values or values outside the scale range(`geom_point()`).
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/fig-comparesamplesize-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.5　左侧的箱线图是用样本量为 6 的样本绘制的；右侧的样本量为 60。两种情形下，测量值都具有相同的潜在误差分布。]]
]


=== 13.4.3　巧妙的组合：Hotelling 的称重示例


要从现有资源中获得最佳数据，善用抵消与对称性是一个重要方面。这里有一个著名的例子，展示了 Hotelling 如何设计出一种改进的称重方案。假设我们有一组八个重量未知的砝码 $theta = ( theta_1 \, . . . \, theta_8 )$。在下面的代码中，我们使用 R 的随机数生成器模拟这样一组真实重量。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/balancechem.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.6　本节的例子使用了由 Yates 提出并由 #raw("Hotelling ( 1944 )"); 和 #raw("Mood ( 1946 )"); 加以发展的药剂师天平称重类比。]]
]


```r
theta = round((2 * sample(8, 8) + rnorm(8)), 1)
theta
```


```
[1]  3.9  2.0  8.4 12.2  8.6 13.2  4.5 16.0
```


#strong[方法 1];：朴素方法，使用八次称重。假设我们使用一台药剂师天平（图 13.6）逐个称量每个砝码 $theta_i$，误差服从标准差为 0.1 的正态分布。我们按如下方式计算误差向量 #raw("errors1"); 及其平方和：


```r
X = theta + rnorm(length(theta), 0, 0.1)
X
```


```
[1]  3.934975  1.807989  8.488285 12.220304  8.525418 13.094460  4.521235
[8] 15.886564
```


```r
errors1 = X - theta
errors1
```


```
[1]  0.03497543 -0.19201102  0.08828528  0.02030351 -0.07458233 -0.10553950
[7]  0.02123506 -0.11343556
```


```r
sum(errors1^2)
```


```
[1] 0.0763177
```


#strong[方法 2];：Hotelling 方法，同样使用八次称重。该方法基于一个 Hadamard 矩阵，我们在此计算这个矩阵。


```r
library("survey")
h8 = hadamard(6)
coef8 = 2*h8 - 1
coef8
```


```
     [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
[1,]    1    1    1    1    1    1    1    1
[2,]    1   -1    1   -1    1   -1    1   -1
[3,]    1    1   -1   -1    1    1   -1   -1
[4,]    1   -1   -1    1    1   -1   -1    1
[5,]    1    1    1    1   -1   -1   -1   -1
[6,]    1   -1    1   -1   -1    1   -1    1
[7,]    1    1   -1   -1   -1   -1    1    1
[8,]    1   -1   -1    1   -1    1    1   -1
```


我们将 #raw("coef8"); 用作新称重方案中的系数，具体如下：矩阵的第一列告诉我们把所有砝码都放在天平的一侧进行称重，将结果记为 #raw("Y[1]");；第二列告诉我们把第 1、3、5、7 号砝码放在天平的一侧，把第 2、4、6、8 号砝码放在另一侧，然后测量两侧之差，将结果记为 #raw("Y[2]");；依此类推，对 #raw("coef8"); 的全部八列都如此操作。我们可以把所需的计算写成如下矩阵乘法的形式。


```r
Y = theta  %*% coef8 + rnorm(length(theta), 0, 0.1)
```


与第一种方法一样，八次重量测量中的每一次都带有标准差为 0.1 的正态误差。


#callout("warning", [问题 13.6])[
+ 验证 #raw("coef8"); 在相差一个整体因子的意义下是正交矩阵（即对某个 $lambda in bb(R)$ 有 $C^t C = lambda bb(1)$）。
+ 验证：如果我们将 #raw("theta"); 乘以 #raw("coef8"); 与 #raw("coef8"); 转置的乘积，再除以 8，就会重新得到 #raw("theta");。

]


#callout("note", [解答])[
```r
coef8 %*% t(coef8)
```


```
     [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
[1,]    8    0    0    0    0    0    0    0
[2,]    0    8    0    0    0    0    0    0
[3,]    0    0    8    0    0    0    0    0
[4,]    0    0    0    8    0    0    0    0
[5,]    0    0    0    0    8    0    0    0
[6,]    0    0    0    0    0    8    0    0
[7,]    0    0    0    0    0    0    8    0
[8,]    0    0    0    0    0    0    0    8
```


```r
theta %*% coef8 %*% t(coef8) / ncol(coef8)
```


```
     [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
[1,]  3.9    2  8.4 12.2  8.6 13.2  4.5   16
```

]


我们利用 #raw("coef8"); 的正交性，把这些结果结合起来估计 #raw("theta");。


```r
thetahat = Y %*% t(coef8) / ncol(coef8)
```


由于我们知道真实的 $theta$，就可以计算误差及其平方和。


```r
errors2 = as.vector(thetahat) - theta
errors2
```


```
[1]  0.026886765 -0.032613819  0.015624154  0.008770723  0.061212840
[6] -0.010882657  0.027234711 -0.005119818
```


```r
sum(errors2^2)
```


```
[1] 0.006740985
```


我们看到，这里的平方和比第一种方案小得多。这只是我们运气好吗？


#callout("warning", [问题 13.7])[
+ 将上述实验重复 B = 10000 次，每次使用不同的 #raw("theta");，并观察两种方案下平方误差和的抽样分布。
+ 你认为这两个方差之间的关系是什么？

]


#callout("note", [解答])[
```r
B  = 10000
tc = t(coef8) / ncol(coef8)
sse = replicate(B, {
  theta = round((2 * sample(8, 8)) + rnorm(8), 1)
  X = theta + rnorm(length(theta), 0, 0.1)
  err1 = sum((X - theta)^2)
  Y = coef8 %*% theta + rnorm(length(theta), 0, 0.1)
  thetahat = tc %*% Y
  err2 = sum((thetahat - theta)^2)
  c(err1, err2)
})
rowMeans(sse)
```


```
[1] 0.079516781 0.009950811
```


```r
ggplot(tibble(lr = log2(sse[1, ] / sse[2, ])), aes(x = lr)) +
  geom_histogram(bins = 50) +
  geom_vline(xintercept = log2(8), col = "orange") +
  xlab("log2 ratio of SSE, Method 1 vs 2")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/fig-logsseratios-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.7　两种方法平方误差和之比的对数（以 2 为底）。橙色竖线对应于 8。]]
]


第二种方案比第一种方案效率高 8 倍，因为测量产生的误差其平方和低了 8 倍（图 13.7）。

]


这个例子告诉我们，当需要确定多个量时，可以通过在一次实验中组合测量并在相似的组之间进行比较，来提高精度并降低成本。


伊本·西那（Ibn Sina）关于最优设计一次只能改变一个因素的规则，在 20 世纪被 RA Fisher 所取代。他意识到，只要对照设计得当，就可以同时改变多个因素的组合并仍然得出结论——有时甚至是更好的结论，正如称重例子所示。


```
In chunk 'fig-blockbox': Warning: Removed 1 row containing non-finite outside the scale range(`stat_boxplot()`).
```


```
In chunk 'fig-blockbox': Warning: Removed 1 row containing missing values or values outside the scale range(`geom_point()`).
```


```
In chunk 'fig-blockbox': Warning: Removed 1 row containing non-finite outside the scale range(`stat_boxplot()`).
```


```
In chunk 'fig-blockbox': Warning: Removed 1 row containing missing values or values outside the scale range(`geom_point()`).
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/fig-blockbox-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.8　左图中，正在比较两个各含 6 个样本的样本组。右图展示的是同样的数据，但按数据采集的时间着色。我们注意到数据有按这些时间分块的倾向。正因如此，组间比较被稀释了。这种效应可以通过在时间内部进行比较来缓解，也就是说，通过划分成三个区组。配对分析（如问题 13.8—13.10 所示）是区组化的一种特例。]]
]


=== 13.4.4　区组化与配对


达尔文怀疑玉米的生长会受到土壤成分和花盆湿度的影响。因此，当他想比较由异花授粉种子长成的植株与由自花授粉种子长成的植株时，他在 15 个花盆的每一个中都种下了每种类型各一株幼苗。在达尔文的 #emph[Zea Mays]; 实验中，每个花盆都是一个区组，每个区组内部只有感兴趣的因素（授粉方式）不同，该因素称为#strong[处理];（图 13.9）。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/maizeDarwin.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.9　配对实验是区组化最简单的情形。]]
]


#aside-note[事实上，RA Fisher 曾批评达尔文的实验，因为他系统地把异花授粉的植株放在花盆的同一侧。如果花盆某一侧接受到的阳光更多，这就可能使“侧位”效应与异花授粉效应发生混杂。更可取的做法是将花盆中的位置随机化，例如通过抛硬币来决定。]


#emph[能配区的就配区，不能配区的就随机化。];#linebreak(); （George Box，1978）


==== 配对设计与非配对设计的比较


在比较各种可能的设计方案时，我们要做与第 1 章类似的#strong[功效模拟];。假设每组样本量为 15，#strong[效应量];为 0.2。我们还需要对测量的标准差做出假设，这里假设两组的标准差相同，均为 sd=0.25，并模拟数据：


```r
n = 15
effect = 0.2
pots   = rnorm(n, 0, 1)
noiseh = rnorm(n, 0, 0.25)
noisea = rnorm(n, 0, 0.25)
hybrid = pots + effect + noiseh
autoz  = pots + noisea
```


#callout("warning", [问题 13.8])[
分别做一个简单的 $t$ 检验和一个配对 $t$ 检验。在这种情况下哪个检验的功效更高？

]


#callout("note", [解答])[
```r
t.test(hybrid, autoz, paired = FALSE)
```


```

    Welch Two Sample t-test

data:  hybrid and autoz
t = 0.57754, df = 27.996, p-value = 0.5682
alternative hypothesis: true difference in means is not equal to 0
95 percent confidence interval:
 -0.5496256  0.9812461
sample estimates:
  mean of x   mean of y 
 0.03105514 -0.18475511 
```


```r
t.test(hybrid, autoz, paired = TRUE)
```


```

    Paired t-test

data:  hybrid and autoz
t = 3.0791, df = 14, p-value = 0.008165
alternative hypothesis: true mean difference is not equal to 0
95 percent confidence interval:
 0.06548409 0.36613640
sample estimates:
mean difference 
      0.2158102 
```

]


也许我们只是在这批模拟数据上碰巧运气好？


#callout("warning", [问题 13.9])[
检验哪种方法总体上功效更高。将上述计算重复 $1000$ 次，并在这 1000 次试验中计算平均拒绝概率，假阳性率取 $alpha = 0.05$。

]


#callout("note", [解答])[
```r
B     = 1000
alpha = 0.05
what  = c(FALSE, TRUE)
pvs = replicate(B, {
  pots   = rnorm(n, 0, 1)
  noiseh = rnorm(n, 0, 0.25)
  noisea = rnorm(n, 0, 0.25)
  hybrid = pots + effect + noiseh
  autoz  = pots + noisea
  vapply(what,
    function(paired)
      t.test(hybrid, autoz, paired = paired)$p.value,
    double(1)) |> setNames(paste(what))
})
rowMeans(pvs <= alpha)
```


```
FALSE  TRUE 
0.001 0.555 
```


我们可以比较两种方法得到的 p 值（图 13.10）。


```r
tidyr::pivot_longer(as.data.frame(t(pvs)), cols = everything(), names_to = "paired") |>
  ggplot(aes(x = value, fill = paired)) +
  geom_histogram(binwidth = 0.01, boundary = 0, alpha = 1/3)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/fig-pvaluescompare-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.10　功效计算的结果，比较了普通非配对检验与配对 $t$ 检验所得的 p 值分布。]]
]

]


#callout("warning", [问题 13.10])[
- 编写一个函数，针对不同的效应量、样本量、孔效应大小（以其标准差衡量）、噪声标准差和样本量，比较这两类检验的功效。
- 使用你编写的函数，找出对于 $n = 15$ 而言，两个标准差（花盆效应或噪声）中哪一个对配对带来的改进影响最大。
- 如果两个标准差都是 0.5，那么 $n$ 应该取多大才能达到 80% 的功效？

]


#callout("note", [解答])[
```r
powercomparison = function(effect = 0.2, n = 15, alpha = 0.05,
                sdnoise, sdpots, B = 1000) {
  what = c(FALSE, TRUE)
  pvs = replicate(B, {
    pots   = rnorm(n, 0, sdpots)
    noiseh = rnorm(n, 0, sdnoise)
    noisea = rnorm(n, 0, sdnoise)
    hybrid = pots + effect + noiseh
    autoz  = pots + noisea
    vapply(what,
      function(paired)
        t.test(hybrid, autoz, paired = paired)$p.value,
      double(1)) |> setNames(paste(what))
  })
  rowMeans(pvs <= alpha)
}
```


下面几组模拟结果表明：当花盆效应相对于噪声标准差较小时，配对几乎不起作用；而当花盆效应较大时，配对确实会带来很大的差别。


```r
powercomparison(sdpots = 0.5,  sdnoise = 0.25)
```


```
FALSE  TRUE 
0.047 0.516 
```


```r
powercomparison(sdpots = 0.25, sdnoise = 0.25)
```


```
FALSE  TRUE 
0.262 0.531 
```


```r
powercomparison(sdpots = 0.1,  sdnoise = 0.25)
```


```
FALSE  TRUE 
0.531 0.563 
```


当每种类型各 100 株植物、两个标准差均为 0.5 时，配对检验的功效约为 80%。


```r
powercomparison(sdpots = 0.5, sdnoise = 0.5, n = 100)
```


```
FALSE  TRUE 
0.508 0.794 
```

]


#callout("warning", [问题 13.11])[
#strong[配对设计];利用了观测之间天然存在的配对关系——例如双胞胎研究，或者对患者治疗前后进行比较的研究。当无法配对时，可以怎么做？

]


#callout("note", [解答])[
#strong[匹配设计];试图通过匹配年龄、性别、既往健康状况等因素，构造出尽可能相似的受试者配对：其中一人接受处理，另一人作为对照。

]


#strong[平衡设计];是指所有不同因子组合都具有相同数目观测重复的实验设计。此时每个因子的效应都是可识别的。如果存在干扰因子，最好确保它们与所关注的因子保持平衡。有时出于后勤或经济方面的原因，这样做并不方便或不切实际——但在这种情况下，分析者如履薄冰，需要谨慎行事。


==== 随机化


我们往往并不知道哪些干扰因子会很重要，也无法提前为它们做规划。在这种情况下，随机化是一种实用的策略：至少在样本量足够大的极限下，任何干扰因子的效应都应当会被平均掉。


随机化还有助于减少无意识的偏差。例如，如果某一组的样本极难获得，与其他组的样本相比，我们可能会在处理它们时格外小心。不幸的是，这可能会使测量结果产生偏差，从而使比较失效。关于在试图改进简单随机化时会出现的一些陷阱，#raw("Senn ( 2004 )"); 中有详尽的讨论。


=== 13.4.5　我需要多少个重复样本？


在 1.4.1 节中，我们展示了一个模拟实验，计算在已知备择假设的情况下，需要多少个核苷酸才能达到 80% 的真阳性率。现在，请回顾 13.2 节中关于实验与观察性研究的讨论。对于细胞系实验，也许一次重复就能得到正确结果；通常我们会做两三次重复以确保结果可靠。另一方面，对于比较两种备选药物对患者疗效的观察性研究，我们的直觉告诉我们，其中存在大量无法控制的变异，因此可能需要几十名（甚至更多）患者，才能对结果有把握。所需重复次数高度依赖于具体情境，它取决于无法控制的变异大小以及#strong[效应量];。一种务实的做法是查阅以往做过类似工作的成功（或失败）的实验或研究，并利用模拟、子抽样或自助法来估计计划研究的功效。


==== 功效取决于样本量、效应量和变异程度。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/African_Bush_Elephant.jpg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.11　功效计算中最大的难题是效应量。尤其是在“组学”研究中，当我们对数千个基因（或其他特征）进行差异筛选时，我们很少能准确预判效应量会是多少。即便如此，功效计算对于数量级的估算，或者像本节中配对检验与非配对检验那样的定性比较，仍然是有用的。图片来源：#link("https://en.wikipedia.org/wiki/Elephant")[Wikimedia CH];。]]
]


#strong[#link("https://cran.r-project.org/web/packages/pwr/")[pwr];]; 包提供了执行标准#strong[功效计算];的函数。这类计算总是涉及四个量：样本量、效应量、显著性水平（假阳性率）以及功效本身——即在应当拒绝假设时拒绝它的概率（真阳性率）。函数 #raw("pwr.2p.test");、#raw("pwr.chisq.test");、#raw("pwr.f2.test"); 分别用于两个比例的检验、卡方检验和一般线性检验的功效计算。


下面是一个两样本 $t$ 检验在 $n = 15$ 情形下的功效计算示例。该函数需要若干参数：


```r
library("pwr")
str(pwr.t.test)
```


```
function (n = NULL, d = NULL, sig.level = 0.05, power = NULL, type = c("two.sample", 
    "one.sample", "paired"), alternative = c("two.sided", "less", "greater"))  
```


如果在调用函数时给定功效和效应量的值，它会返回所需的样本量；如果指定样本量和效应量，它则返回功效。


```r
pwr.t.test(n = 15, d = 0.4, sig.level = 0.05, type = "two.sample")
```


```

     Two-sample t test power calculation 

              n = 15
              d = 0.4
      sig.level = 0.05
          power = 0.1848496
    alternative = two.sided

NOTE: n is number in *each* group
```


```r
pwr.t.test(n = 15, d = 0.4, sig.level = 0.05, type = "paired")
```


```

     Paired t test power calculation 

              n = 15
              d = 0.4
      sig.level = 0.05
          power = 0.3031649
    alternative = two.sided

NOTE: n is number of *pairs*
```


如果我们想知道要检测给定的效应量需要多大的样本量：


```r
pwr.t.test(d = 0.4, sig.level = 0.05, type = "two.sample", power=0.8)
```


```

     Two-sample t test power calculation 

              n = 99.08032
              d = 0.4
      sig.level = 0.05
          power = 0.8
    alternative = two.sided

NOTE: n is number in *each* group
```


```r
pwr.t.test(d = 0.4, sig.level = 0.05, type = "paired", power=0.8)
```


```

     Paired t test power calculation 

              n = 51.00945
              d = 0.4
      sig.level = 0.05
          power = 0.8
    alternative = two.sided

NOTE: n is number of *pairs*
```


可以看到，在达到相同功效的前提下，不使用配对检验时所需的观测数大约是原来的两倍。


==== 有效样本量


由独立观测构成的样本比同样数量的相关观测更有信息量。假设你想做一项民意调查，方法是敲开人们的家门并提问。在第一种方案中，你在全国 $n$ 个随机地点各选取 $n$ 个人。在第二种方案中，为了节省路途时间，你选取 $n \/ 3$ 个随机地点，然后在每个地点采访三位住在隔壁的邻居。两种情况下受访人数都是 $n$，但如果我们假设住在同一街区的人更可能有相同的观点，那么第二种方案得到的数据就是（正）相关的。为了探究这一点，我们来做一次模拟。


```r
doPoll = function(n = 100, numPeoplePolled = 12) {
  opinion = sort(rnorm(n))
  i1 = sample(n, numPeoplePolled)
  i2 = sample(seq(3, n, by = 3), numPeoplePolled / 3)
  i2 = c(i2, i2 - 1, i2 - 2)
  c(independent = mean(opinion[i1]), correlated = mean(opinion[i2]))
}
responses = replicate(5000, doPoll())

tidyr::pivot_longer(as.data.frame(t(responses)), 
        cols = everything(), names_to = "design") |>
ggplot(aes(x = value, col = design)) + geom_density() +
  geom_vline(xintercept = 0) + xlab("Opinion poll result")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/fig-effective-sample-size-sim-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.12　两种抽样方法所得民意调查结果的密度估计。相关抽样方法的离散程度更大。竖线标示真实值。]]
]


全国共有 100 个人，在第一种方案（#raw("i1");）中我们随机抽取 12 人。在第二种方案中，我们抽取 4 个人以及他们各自的两位邻居（#raw("i2");）。本例中的“观点”是一个实数，在总体中服从均值为 0、标准差为 1 的正态分布。我们通过在 #raw("doPoll"); 函数的第一行中把房屋按观点从最消极到最积极排序，来刻画这个国家的空间—社会结构。输出结果如图 13.12 所示。


== 13.5　均值—方差关系与方差稳定变换


在第 4 章和第 8 章中，我们见过一些数据变换的例子，它们通过压缩或拉伸定量测量的空间，使测量的方差在整个范围内更加相似。这样一来，重复测量之间的方差就不再高度依赖于均值。


数据在变换#emph[之前];的均值—方差关系原则上可以是任意函数，但在许多情况下，至少能近似地观察到以下几种典型关系：


+ 常数型：方差与均值无关，$v ( m ) = c$。
+ 泊松型：方差与均值成正比，$v ( m ) = a m$。
+ 二次型：标准差与均值成正比，因此方差按二次增长，$v ( m ) = b m^2$。


这里 $v ( m )$ 是描述方差 $v$ 随均值 $m$ 变化趋势的函数。实数 $a \, b \, c gt.eq 0$ 参数化了除均值之外影响方差的其他因素。


#callout("warning", [问题 13.12])[
请举出一些生物学实验或测量技术的例子，其数据表现出上述类型的均值—方差关系。

]


真实数据也可能同时受到上述几种关系的组合影响。例如，对于 DNA 微阵列，荧光强度同时受到两种噪声的影响：一种是基本与信号无关的背景噪声，另一种是标准差与信号成正比的乘性噪声 #raw("( Rocke and Durbin 2001 )");。因此，均值—方差关系为 $v ( m ) = b m^2 + c$。对于亮点（$m$ 较大），乘性噪声占主导（$b m^2$）；而对于暗点，则背景 $c$。


#callout("warning", [问题 13.13])[
应用方差稳定变换的意义是什么？

]


#callout("note", [解答])[
在变换后的尺度上分析数据往往能够：


- 改善可视化效果，因为绘图中的物理空间在整个数据范围内得到了更“公平”的利用。对于热图，类似的论证也适用于颜色空间。
- 改善排序方法（如主成分分析）或基于相关性的聚类的结果，因为结果不再主要被少数极高表达基因的信号所主导，而是更均匀地来自整个动态范围内的众多基因。
- 改善那些基于同分布（因而也是同方差）噪声假设的统计模型的估计与推断。

]


== 13.6　数据质量评估与质量控制


我们要区分数据质量评估（QA）——即测量和监控数据质量的步骤——与质量控制（QC）——即剔除坏数据。这些活动贯穿分析的所有阶段：从原始数据的组装，到变换、汇总、模型拟合、假设检验或筛选“命中”结果，再到结果解读。与 QA 相关的问题包括：


- 各变量的边缘分布看起来如何（直方图、经验累积分布函数图）？
- 它们的联合分布看起来如何（散点图、散点图矩阵）？
- 重复样本之间的一致性如何（与不同生物条件之间的差异相比）？若干条件之间差异的大小是否合理？
- 是否存在批次效应的证据？批次效应可能是分类型（阶梯式）的，也可能是连续型（渐进式）的，例如由实验试剂、实验方案或环境因素的变化引起。与这类效应相关的因素可能是明确已知的，也可能是未知且潜在的，而更多时候介于两者之间（例如，当一台测量仪器随时间缓慢劣化时，我们记录了时间，但并不确切知道在什么时刻劣化到了什么程度）。


对于上述后两类问题，热图、主成分图以及其他排序图（如我们在第 7 章和第 9 章中所见）非常有用。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/1896_Ford_Quadricycle.jpeg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.13　亨利·福特那句（可能是杜撰的）名言：“如果我问人们想要什么，他们会说想要更快的马。”表达了一种质量观：质量在于#strong[符合使用目的];，而非拘泥于规格标准。（#link("https://corporate.ford.com/history.html")[来源：Ford];）]]
]


要定义#strong[质量];并不容易，这个词有许多不同的含义。对我们而言，最切题的定义是#strong[适用性];#footnote[#link("http://en.wikipedia.org/wiki/Quality_%28business%29")[http:\/\/en.wikipedia.org/wiki/Quality\_%28business%29];];，这与基于规范性规格的其他质量定义形成对比。例如，在 RNA-Seq 数据的差异表达分析中，我们的目的可能是检测两种生物学条件之间差异表达的基因。我们可以检查诸如测序读段数量、读段长度、碱基判定质量、比对读段比例等规格指标，但归根结底，这些指标单独来看与我们的目的关系不大。更切题的做法是识别出表现不符合预期的样本（例如由于样本调换或降解），或者未被正确测量的基因。我们在 8.10.3 节中见过这样一个例子。有用的图形包括排序图（如图 8.6）和热图（如图 8.7）。#strong[质量度量];是指我们用来衡量质量的任何数值，明确的质量度量有助于实现 QA/QC 的自动化。


== 13.7　纵向数据


#strong[纵向数据];#footnote[一个相关但不同的概念是#emph[生存数据];，其中时间本身是结果变量。];以时间作为协变量。首先要问的是，我们面对的是少数几个时间点——比如在药物处理后 48 小时、72 小时和 96 小时测量某个细胞系的响应——还是一条长而密集采样的时间序列——比如电生理学中的膜片钳数据，或活细胞显微镜拍摄的视频。


在前一种情况下，时间通常最好被看作只是又一个离散的实验因素。之所以选取多个时间点，也许是因为实验者不确定哪个时间点能给出最有用的结果。这样就可以尝试找出最佳时间点，并集中关注它。根据数据情况，其他时间点可以用作验证，充当“或多或少”的重复。在设计实验时，我们会预期在哪些时间段最可能发生变化（例如扰动发生后的直接反应），就在那些时间段更密集地采样。


在筛选的情境下，我们可以用类似 $F$ 检验的方法，问是否存在任何效应，而不关心它出现在哪个时间点、呈何种形状。此时只需确保考虑不同时间点各测量之间的相关性，并据此确定原假设分布即可。


在第二种情形，即时间序列数据中，我们可能想为数据拟合动力学模型。我们可以用 $X ( t )$ 表示系统在时刻 $t$ 的#emph[状态];，而具体如何建模有多种选择，取决于：


- $X$ 是连续的还是离散的；
- $X$ 的#emph[动力学];#footnote[$X ( t + Delta t )$ 在给定 $X ( t )$ 时的取值，换言之，即随时间的演化];是确定性的还是随机性的；
- 动力学是平滑的还是跳变的（或两者兼有）；
- 我们是直接观测 $X$，还是只观测到它的某种带噪声和/或降维后的版本 $Y = g ( X ) + epsilon$#footnote[这里 $g$ 表示一个会损失信息的函数，例如通过丢弃向量值 $X$ 的某些变量，而 $epsilon$ 是噪声项。];。


我们手头有许多建模工具，包括


- 马尔可夫模型：离散状态空间；动态过程是随机的，通过在状态之间跳跃而发生。
- 常微分方程或偏微分方程：连续状态空间；动态过程是确定性且平滑的，由微分方程描述，该方程可能源于物理学或化学的基本原理。
- 主方程、Fokker-Planck 方程：动态过程是随机的，由描述 $X$ 在空间和时间上概率分布的（偏）微分方程刻画。
- 分段确定性随机过程：上述方法的结合，该过程的样本既包含确定性、平滑的运动，也包含偶尔的跳跃。


如果我们无法直接观测 $X$，而只能观测到带噪声和/或经过汇总的版本 $Y$，那么在马尔可夫模型的情形下，#strong[隐马尔可夫模型];的形式化方法#raw("( Durbin et al. 1998 )");使得拟合这类模型相对简单。对于其他类型的过程，也可以采用类似的方法，但技术上要求更高，我们建议读者参阅专门的文献。


从更偏数据驱动（而非模型驱动）的视角来看，分析时间序列数据的方法包括：


- 非参数平滑，然后进行聚类或按原型形状分类
- 变点检测
- 自回归模型
- 傅里叶分解与小波分解


深入探讨这些内容超出了本书的范围，而且可选的方法非常多#footnote[一个起点是 CRAN 任务视图 #link("https://cran.r-project.org/web/views/TimeSeries.html")[https:\/\/cran.r-project.org/web/views/TimeSeries.html];。];。许多方法起源于物理学、计量经济学或信号处理领域，因此浏览这些领域的文献是值得的。


== 13.8　数据整合：用上你（可能）知道的一切


那些看似“无偏”的方法有一种吸引力：它们只分析手头的数据，而不参考已有的知识。统计方法往往被设计成通用且自包含的，这种倾向因此被进一步强化——例如，方法可以作用于一般的矩阵，而不涉及矩阵的行和列在实际应用中代表什么，也不考虑周围可能存在的其他或多或少相关的数据。


通用方法是入门的好途径，对于直接了当且检验效能很高的分析，这样做也许行得通。但这样做往往很浪费。回想一下差异表达 RNA-Seq 实验的例子。正如我们在第 6 章和第 8 章看到的，我们可以对每个记录在案的基因做假设检验，不管其信号强度#footnote[即平均读段计数];或其他任何因素，然后运行一个把所有检验一视同仁（即视为可交换）的多重检验方法。但这是低效的：通过过滤掉或降低那些检验效能较低或先验概率 $pi_0$ 较高的假设的权重，我们可以提高检验的检出效能。


类似地，在解读单个 p 值时，我们不必无视其他已知信息，例如不必不管三七二十一都死守一个任意的 5% 阈值，而是可以让关于检验效能以及 $pi_0$ 的先验知识来指导我们的解读 #raw("( Altman and Krzywinski 2017 )");。


其他可能属于“错置的客观性”的例子还包括：


- 高维回归或分类中的惩罚化或特征选择。人们很容易采用对所有特征一视同仁的方案，例如把它们全部标准化为零均值、单位方差。但有时我们知道，某些类别的特征可能比其他特征更有信息量或更缺乏信息量 #raw("( Wiel et al. 2016 )");。我们还可以用图或网络来表示“其他”数据，并使用组 lasso 或图 lasso 之类的方法 #raw("( Jacob et al. 2009 )");，在高维建模中为惩罚项赋予结构。
- 对我们感兴趣的对象（样本、基因或序列）做无监督聚类，然后搜索过度代表的注释。更好的做法是把测量这些对象时的不同不确定性以及它们的不同频率纳入聚类算法。我们可以利用概率和相似度来检验：同一聚类中的成员是否比随机抽取的两个对象更相似 #raw("( Callahan et al. 2016 )");。


在开始一项分析时，要有心理准备：很少能通过应用单一方法就得到一个直接的结果并就此收工。我们需要挖掘其他相关的数据集，寻找对我们结果的验证（或反证），获得进一步的解释。基因集富集分析就是一个例子：在分析数据并得到一份似乎与我们关注的比较相关的基因列表之后，我们会将其与其他基因列表取交集，例如来自#link("http://software.broadinstitute.org/gsea/msigdb")[分子特征数据库];#raw("( Liberzon et al. 2011 )");的基因列表，以探索其中涉及的更广泛的生物学过程；或者我们可能会加载一些数据集，考察我们上游或下游的调控水平#footnote[基因组、染色质状态、转录、mRNA 生命周期、翻译、蛋白质生命周期、定位与相互作用；代谢物，$. . .$];，以寻找相关背景信息。


== 13.9　磨利你的工具：可重复的研究


分析项目往往始于一个简单的脚本，也许只是为了尝试一些初步想法并探索试验性数据的质量。随后加入更多想法，更多数据陆续到来，其他数据集被整合进来，更多的人参与其中。最终需要撰写论文，“规范地”完成图表，并将分析保存下来，作为科学记录并证明其完整性。以下几条原则有助于完成这样的过程#footnote[#raw("Wilson et al. ( 2017 )");对研究人员应遵循的良好计算实践给出了一个出色且非常易读的概览，涵盖数据管理、编程、与同事协作、项目组织、工作追踪以及论文写作等方面。];。


#strong[使用集成开发环境。];#strong[RStudio]; 是一个很好的选择；此外还有 Emacs、Eclipse 等其他平台。


#strong[使用文学编程];工具，例如 #strong[Rmarkdown]; 或 Jupyter。与把解释和使用说明埋在源代码注释或单独的 README 文件中相比，这种方式更具可读性（无论对你自己还是对他人），而且你还可以在这些文档中直接嵌入图表。这类文档是论文补充材料的良好起点。此外，它们也非常适合向合作者汇报分析结果。#strong[预见到数据格式和软件需要重构。];你最初表示数据和组织分析工作流程的方式，很少能够支撑项目不断演进的需求。一旦发现自己正在做大量别扭的数据操作或重复性步骤，不要害怕#footnote[专业人士也这么做：“Google 的大多数软件每隔几年就会被重写一次。”#raw("( Henderson 2017 )");];果断推倒重来、重新设计。这是值得投入的时间，而且几乎总能帮助发现隐藏的错误。


#strong[复用现有工具。];不要重复造轮子；把时间花在真正新颖的事情上更值得。在使用自制的“启发式”方法或临时“捷径”之前，先花几分钟查一查是否已有前人做过类似的事情。通常答案是肯定的，而且有时已经存在干净、可扩展且经过测试的解决方案。


#strong[使用版本控制];，例如 。学习它需要花费时间，但这些时间是值得投入的。从长远来看，这比你自创的那些用版本号、开关之类来管理不断演化的代码的尝试要好得多。此外，这是多人协作开发代码时最明智的选择，而且还能为你的代码库提供一份额外的备份，尤其是当服务器与你的个人电脑相互独立时。


#strong[使用函数];，而不是复制粘贴（或反复 #raw("source");）大段代码。


#strong[使用 R 包系统。];很快你就会注意到，有一些反复出现的函数或变量定义，你希望在不同的脚本之间共享。起初用 R 函数 #raw("source"); 来管理它们是没问题的，但把它们移入你自己的包永远不嫌早，最迟当你发现自己开始写电子邮件或代码注释，向他人（或自己）解释如何使用某个功能时，就该动手了。把现有代码组装成一个 R 包并不难，而且它会给你带来许多好处，包括标准化的文档编写方式、展示代码使用示例、代码测试、版本管理以及向他人提供。而且你很可能很快就会体会到使用命名空间的好处。


#strong[集中存放原始数据文件，并自动化中间数据的生成过程。];将输入数据存储在由专业人员备份的集中式文件服务器上，并将这些文件标记为只读。为从原始文件计算派生数据（例如归一化、汇总、变换等）建立清晰且线性的工作流程，并将其存储在单独的目录中。要预计到这个工作流程需要运行多次#footnote[总是比最终数据冻结前的“最后一次”还要多运行一次……];，并对其进行版本管理。使用 #strong[#link("https://bioconductor.org/packages/BiocFileCache/")[BiocFileCache];]; 包将这些文件镜像到你的个人电脑上#footnote[一种更基础的替代方案是 工具。一些组织提供的流行解决方案基于 #link("https://owncloud.org")[ownCloud];。商业选项包括 Dropbox、Google Drive 等。];。


#strong[像烹饪菜谱一样思考，并设法将其自动化。];在开发整合多种不同数据类型的下游分析思路时，你不会希望每次都临时性地重新做一遍从特定数据类型格式到适合机器学习或通用统计方法的表示形式之间的转换。编写一个#emph[菜谱];式的脚本，把各种不同的“食材”汇集起来，烹制成一个易于使用的#footnote[在计算机科学中，这类概念有时被称为#emph[数据仓库];（data warehouse）。];矩阵、数据框或 Bioconductor 的 #emph[SummarizedExperiment]; 对象。


#strong[维护一个带有所有分析索引的超链接网页。];这对合作者很有帮助（尤其是当该网页及分析结果可以通过网页浏览器访问时），也是撰写论文方法部分的一个很好的起点。可以按时间顺序或逻辑顺序来组织，或两者结合。


== 13.10　数据表示


为分析或可视化准备数据，往往需要大量的整理工作，直到数据达到分析算法或绘图程序所需的正确形状和格式。正如第 3 章所述，#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 喜欢把数据放在数据框对象中，每行对应一条测量记录。这一选择背后的理由，Hadley Wickham 在关于#strong[整洁数据];的论文中作了很好的阐述 #raw("( Wickham 2014 )");。


=== 13.10.1　宽表与长表格式


回顾 Hiiragi 数据（出于篇幅原因，我们只选取四个基因，并且只打印 #raw("xwdf"); 的前五列）：


```r
library("magrittr")
data("x", package = "Hiiragi2013")
xwdf = tibble(
  probe  = c("1420085_at", "1418863_at", "1425463_at", "1416967_at"),
  symbol = c(      "Fgf4",      "Gata4",      "Gata6",       "Sox2"))
xwdf %<>% bind_cols(as_tibble(Biobase::exprs(x)[xwdf$probe, ]))
dim(xwdf)
```


```
[1]   4 103
```


```r
xwdf[, 1:5]
```


```
# A tibble: 4 × 5
  probe      symbol `1 E3.25` `2 E3.25` `3 E3.25`
  <chr>      <chr>      <dbl>     <dbl>     <dbl>
1 1420085_at Fgf4        3.03      9.29      2.94
2 1418863_at Gata4       4.84      5.53      4.42
3 1425463_at Gata6       5.50      6.16      4.58
4 1416967_at Sox2        1.73      9.70      4.16
```


这个数据框的每一行对应一个选定的基因。前两列是 Affymetrix 探针标识符和基因符号。其余 101 列报告测得的表达值，每个样本一列。样本标识符连同样本采集时间点的信息，以拼接字符串的形式记录在列名中。这是一个#strong[宽格式];数据表的例子。现在让我们调用 #strong[#link("https://cran.r-project.org/web/packages/tidyr/")[tidyr];]; 包中的 #raw("pivot_longer"); 函数，看看它的输出。


```r
library("tidyr")
xldf = pivot_longer(xwdf, cols = !all_of(c("probe", "symbol")),
                          names_to = "sample")
dim(xldf)
```


```
[1] 404   4
```


```r
head(xldf)
```


```
# A tibble: 6 × 4
  probe      symbol sample  value
  <chr>      <chr>  <chr>   <dbl>
1 1420085_at Fgf4   1 E3.25  3.03
2 1420085_at Fgf4   2 E3.25  9.29
3 1420085_at Fgf4   3 E3.25  2.94
4 1420085_at Fgf4   4 E3.25  9.72
5 1420085_at Fgf4   5 E3.25  8.92
6 1420085_at Fgf4   6 E3.25 11.3 
```


在 #raw("xldf"); 中，每一行恰好对应 404 个测量值中的一个，存储在 #raw("value"); 列中。此外还有 #raw("probe");、#raw("symbol"); 和 #raw("sample"); 等列，用于存储相关的协变量。这就是#strong[长格式];的一个实例。


在 #raw("xwdf"); 中，有些列涉及所有样本的数据（即 #raw("probe"); 和 #raw("symbol");），而其他列（包含表达测量值的那些列）则含有样本特定的信息。我们在解读这个数据框时，必须以某种方式“知道”这一点。这就是 Hadley Wickham 所说的#strong[不整洁数据];#footnote[#link("http://en.wikipedia.org/wiki/Anna_Karenina_principle")[回想一下安娜·卡列尼娜原则：数据不整洁的方式有很多种。];];。相比之下，在整洁的数据框 #raw("xldf"); 中，每一行恰好构成一个观测，其值位于名为 #raw("value"); 的列中，与该观测相关的所有其他信息都在同一行的其他列中。如果我们想添加额外的列，比如 Ensembl 基因标识符或染色体位置，直接添加即可。同样，如果我们想添加来自更多基因或更多样本的数据，也只需在 #raw("xldf"); 中添加相应的行即可。无论哪种情况，我们都可以确信不会破坏现有代码。这与 #raw("xwdf"); 形成对比：在后者中添加列可能会使现有代码失效，因为我们无法确定代码如何区分数据列（含测量值的列）和协变量列。


此外，按探针标识符、基因符号或样本进行子集选取，或者按任何其他协变量进行子集选取，都很直接，而且始终可以使用同样的 #raw("dplyr::filter"); 语法。相比之下，对于 #raw("xwdf");，我们需要记住：对样本取子集相当于对列取子集，而对基因取子集则相当于对行取子集。


除了 #raw("xwdf"); 之外，Hiiragi 数据还有另一种自然的宽格式表示方式：不是每个基因占一行、不同样本作为各列，而是让数据框中每个样本占一行、不同基因作为各列。这两种宽格式表示都各有用处。例如，如果我们想用 #raw("ggplot2"); 绘制散点图，比较两个样本之间所有基因的表达值，或者比较两个基因之间所有样本的取值，就需要用到这两种宽格式中的一种。


要从长格式转换为宽格式（两者中的任一个），可以使用 #strong[#link("https://cran.r-project.org/web/packages/tidyr/")[tidyr];]; 包中的 #raw("pivot_wider"); 函数，它是我们前面已经用过的 #raw("pivot_longer"); 函数的互补操作。


== 13.11　整洁数据——明智地使用它


在整洁数据#raw("( Wickham 2014 )");中，


+ 每个变量构成一列，
+ 每个观测构成一行，
+ 每种观测单元构成一个表。


#link("https://www.tidyverse.org")[tidyverse]; 的成功证明了其底层思想的强大以及实现的高质量。本书的许多代码都采纳了这些思想并使用了 tidyverse。


尽管如此，长格式的数据框并非万能。以下几点需要牢记：


#strong[效率与完整性。];尽管探针与基因符号之间的对应关系只有 4 条，我们却在 #raw("xldf"); 的行中重复存储了它们 404 次。在这个例子中，额外的存储开销可以忽略不计，但在其他情况下可能会相当可观。更重要的是信息的扩散：当我们拿到一个类似 #raw("xldf"); 的对象，想知道它用到了哪些探针–基因符号对应关系时，必须从数据框中的众多副本里重新汇集这些信息；如果不做进一步检查，我们无法确定这些冗余副本彼此之间是否一致；而如果要更新信息，就必须在多处进行修改。这提示我们，在工作流设计中，不应把类似 #raw("xldf"); 的对象用于长期数据存储，而应在分析的较后期阶段，由包含原始数据对象的更规范化的#footnote[数据规范化是指组织数据库以减少冗余并提高完整性的过程；参见例如 #link("https://en.wikipedia.org/wiki/Database_normalization")[https:\/\/en.wikipedia.org/wiki/Database\_normalization];。];数据容器组装而成。


#strong[缺乏契约与标准化。];当我们编写一个期望作用于类似 #raw("xldf"); 对象的函数时，我们无法保证列 #raw("probe"); 确实包含有效的探针标识符，甚至无法保证这样的列存在。在 tidyverse 中，甚至没有一种直接的方式以编程方式表达“类似 #raw("xldf"); 的对象”是什么意思。面向对象（OO）编程及其在 R 中的体现 S4 可以解决这类问题。例如，上述检查可以由一个针对适当定义的类的 #raw("validObject"); 方法来执行，而类定义则将“类似 #raw("xldf"); 的对象”这一概念形式化。解决这类问题正是 Bioconductor 中数据结构采用面向对象设计的初衷，例如 #emph[SummarizedExperiment]; 类。面向对象数据表示的其他潜在有用特性包括


- 接口与实现的抽象以及封装：用户只能通过定义好的通道访问数据，无需了解数据在“内部”是如何存储的——这意味着内部实现可以修改和优化，而不会破坏用户层面的代码。
- 多态：对于不同类别的对象，可以拥有同名但不同的函数，例如 #raw("plot"); 或 #raw("filter");，R 会替你判断该调用哪一个。
- 继承：可以从较简单的数据表示出发构建更复杂的数据表示。
- 反射与自文档化：可以向对象发送程序化查询，请求关于其自身的信息。


所有这些都有助于编写关注整体功能而非构建模块实现细节的高层代码——尽管代价是在基础设施和“繁文缛节”上需要更多的前期投入。


#strong[数据溯源与元数据。];在类似 #raw("xldf"); 的对象中，没有明显的位置可以添加关于数据溯源的信息，例如实验由谁完成、发表在哪里、数据从何处下载，或者我们查看的是数据的哪个版本（数据缺陷确实存在 $. . .$）。对于各列也没有任何说明，例如单位和实验测定类型。同样，Bioconductor 中的数据类正是为了满足这一需求。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch13/leakypipeline.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 13.14　顺序执行的数据分析流程可能存在“泄漏”。如果从一个阶段传递到下一个阶段的信息不充分，整个流程最终可能表现欠佳并损失统计功效。]]
]


#strong[矩阵型数据。];生物学中的许多数据集天然具有矩阵型结构，因为若干特征（例如基因，习惯上作为矩阵的行）是在多个样本（习惯上作为矩阵的列）上测定的。把矩阵展开成 #raw("xldf"); 这样的长格式，会使某些操作（比如主成分分析、奇异值分解、特征或样本的聚类）变得更加别扭。


== 13.12　有泄漏的流水线与统计充分性


高通量生物学中的数据分析流程常常像“漏斗”一样工作，逐步对数据进行汇总和压缩。在高通量测序中，我们可能从流通池的显微图像开始，进行碱基识别（base calling）以得到测序读段，然后将它们比对到参考序列上，接着只统计每个位置上比对上的读段数，再把位置汇总为基因（或其他类型的区域），然后用文库大小对这些数字进行“归一化”，使其在不同文库之间具有可比性，等等。在每一步中，我们都会丢失信息，因此重要的是确保我们仍然拥有足够的信息来完成手头的任务#footnote[例如，在第 8 章中看到的 RNA-Seq 差异表达分析中，我们需要的是实际的读段计数，而不是“归一化”后的版本；对某些分析而言，基因层面的汇总也许就足够了，而对另一些分析，我们则会想要在外显子或转录本异构体层面上进行考察。];。如果我们用来自不同开发者的一系列组件来构建数据流程，这个问题就尤为突出。


统计学家有一个概念，用来刻画某些汇总能否重建数据中的全部相关信息：#strong[充分性];。在一个试验次数 $n$ 已知的伯努利随机试验中，成功次数就是用于估计成功概率 $p$ 的充分统计量。


#callout("warning", [问题 13.14])[
在第 13 章中见过的那种 4 状态马尔可夫链（A、C、G、T）中，估计转移概率的充分统计量是什么？

]


与我们使用 EM 算法时看到的方法类似的迭代方法，有时可以帮助避免信息丢失。例如，在分析质谱数据时，第一轮运行会对每个样本单独地猜测峰。在这一初步的谱图识别之后，再进行一轮迭代，我们就能借助其他样本的力量，识别出之前可能被忽视（看起来像噪声）的谱图。


== 13.13　高效计算


数据获取技术的飞速进步带来了越来越庞大的数据集，如何应对这些数据是一大挑战。人们很容易一头扎进那些专为大数据和可扩展性设计的软件技术，但通常更有益的做法是先退一步思考。软件工程师深知#strong[过早优化];的风险，或者套用 John Tukey#footnote[#link("http://stats.stackexchange.com/a/744")[http:\/\/stats.stackexchange.com/a/744];]; 的说法：“针对正确问题的缓慢而笨拙的解决方案，要比针对错误问题的快速而可扩展的解决方案有价值得多。”有时，一个好的策略是先在数据的一个子集上弄清楚什么是正确的解决方案，然后再去追求可扩展性与性能。


此外，也应牢记自己的时间相对于 CPU 时间的价值。如果你能节省一些编写代码的时间，哪怕代价是计算耗时更长，这种折中也可能是值得的。


考虑了以上种种之后，我们来谈谈性能。R 以速度慢、浪费内存而著称，这种看法有时会被用来作为选择其他平台的理由。在某些情况下，这样做是有道理的：没有人会主张用 R 去编写短读段比对器，或者自动驾驶汽车的转向控制逻辑。不过，对于统计分析而言，运用下面这些概念中的一种或多种，完全可以写出非常高效的代码：


#strong[向量化];。请考虑以下计算同一结果的几种不同做法。


```r
a = runif(1e6)
b = runif(length(a))
system.time({
  z1 = numeric(length(a))
  for (i in seq_along(a))
    z1[i] = a[i]^2 * b[i]
})
```


```
   user  system elapsed 
  0.088   0.004   0.093 
```


```r
system.time({
  z2 = a^2 * b
})
```


```
   user  system elapsed 
  0.001   0.007   0.008 
```


```r
identical(z1, z2)
```


```
[1] TRUE
```


向量化版本（#raw("z2");）比显式按下标编写的版本（#raw("z1");）快许多倍，而且更容易读懂。有时，把用下标形式表述的算法改写过来会稍难一些——比如说，如果存在 #raw("if"); 条件，或者对下标 #raw("i"); 的计算要用到下标 #raw("i-1"); 的结果。一些语言结构可以派上用场：比如用 #raw("ifelse"); 实现的向量化条件判断、借助 #strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 包中 #raw("lead"); 与 #raw("lag"); 等函数对向量进行移位，以及 #strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 的整套基础设施——它旨在以整个数据框（而非逐行）为单位来表达计算。


#strong[并行化];。用 R 对计算进行并行化很容易，尤其因为 R 是一门函数式语言，在其中很自然地可以把计算表达为输入、输出明确且没有副作用的函数。支持并行计算的 R 包和相关功能的发展日新月异；#link("https://cran.r-project.org/web/views/HighPerformanceComputing.html")[CRAN 任务视图“高性能与并行计算”];以及 #strong[#link("https://bioconductor.org/packages/BiocParallel/")[BiocParallel];]; 包都是很好的起点。


#strong[内存外数据与分块];。有些数据集规模太大，无法一次性全部载入随机存取存储器（RAM）并进行操作。分块（chunking）是指把数据拆分成便于管理的小块（"chunk"），然后依次从大容量存储器中载入每一块，对其进行计算，保存结果，并在载入下一块之前将该块从 RAM 中移除。R 还为处理大型数据集提供了相应的基础设施：这类数据集可以存储在磁盘上的关系数据库管理系统中（#strong[#link("https://cran.r-project.org/web/packages/DBI/")[DBI];]; 包），也可以存储在 #link("https://support.hdfgroup.org/HDF5")[HDF5]; 中（#strong[#link("https://bioconductor.org/packages/rhdf5/")[rhdf5];]; 包）。Bioconductor 项目提供了 #emph[SummarizedExperiment]; 类，它既可以把大型数据矩阵存储在 RAM 中，也可以存储在 HDF5 后端中，而且这一切对使用该类对象的用户来说是透明的。


#strong[审慎使用更低级的语言];。#strong[#link("https://cran.r-project.org/web/packages/Rcpp/")[Rcpp];]; 包让你可以轻松地用 C++ 编写部分代码，并将其无缝地嵌入到你的 R 代码中。它提供了许多便捷的封装器，例如下面的 C++ 类 #raw("NumericVector");，它封装了 R 的 #emph[numeric]; 向量类。


```r
library("Rcpp")
cppFunction("
  NumericVector myfun(NumericVector x, NumericVector y) {
    int n = x.size();
    NumericVector out(n);
    for(int i = 0; i < n; ++i) {
      out[i] = pow(x[i], 2) * y[i];
    }
    return out;
  }")
z3 = myfun(a, b)
identical(z1, z3)
```


```
[1] TRUE
```


在实践中，上面的代码还应该包含对 #raw("y"); 长度的检查。这里，我们把提供给 #strong[#link("https://cran.r-project.org/web/packages/Rcpp/")[Rcpp];]; 的 C++ 代码写成了一个 R 字符向量，这对于简短的代码注入来说很方便。对于较大的函数，你可以把 C++ 代码存放在一个单独的文件中。当然，我们的本意并不是用 C++ 编写大量代码，而只是编写那些对时间要求最苛刻的部分。


== 13.14　本章小结


在这最后一章中，我们尝试收集、归纳并梳理了贯穿全书出现的一些概念和思想，它们能帮助你设计信息量丰富的实验或研究，并对其进行有效分析。其中一些思想直观而自然，另一些则可能不那么直观，例如 13.4.3 节中 Hotelling 的加权例子，它需要借助形式化的数学推理。即使你无法进行解析计算，也或许可以通过模拟，或在已有的类似数据上进行计算，来对各种不同的、并非显而易见的设计选择进行基准比较。


还有一些思想则需要自律与远见：例如，在紧张的实验攻坚过程中，由于有太多其他事务在争夺我们的时间和注意力，“每日例行工作”（dailies）很容易被遗忘，或者被找借口搪塞过去。偶尔不保持厨房整洁或不健康饮食或许无伤大雅——但作为一种普遍的做法，这并不可取。


我们强调了计算实践的重要性。本书通篇穿插了大量代码，而且几乎所有数据可视化都是“实时”生成的，我们从中看到了许多如何搭建计算分析的例子。然而，在自己的数据上运行自己的分析，与跟随书中的计算过程是很不一样的——就像阅读一本菜谱与操办一场宴席（哪怕只是做一道菜）截然不同一样。为了让你有更充分的准备，我们强烈推荐 13.15 节中提到的资源。祝你烹饪愉快！


== 13.15　延伸阅读


- 本章只是对#emph[实验设计];做了一个实用而简短的介绍。有许多整本的专著就如何设计实验以#emph[避免混杂];和#emph[优化功效];提供了详尽的建议 #raw("( Wu and Hamada 2011 ; Box et al. 1978 ; Glass 2007 )");。
- 我们尚未触及更为复杂的方法。例如，如果你有可能安排一系列实验，并且一旦能够做出决策就可以停止，那么你就需要学习#strong[序贯设计]; #raw("( Lai 2001 )");。通过选择“好的”起点来探索#emph[复杂响应面];，再利用相继得到的结果来选择后续的点，这种方法可能非常有效；#raw("Box et al. ( 1987 )"); 是一份极为宝贵的资源。
- #raw("Gentleman et al. ( 2004 )"); 阐释了 #emph[Bioconductor]; 数据结构和软件设计背后的思想，#raw("Huber et al. ( 2015 )"); 则介绍了 Bioconductor 如何支持用户与开发者协同进行软件开发的最新进展。
- #strong[Git 与 GitHub];。Jenny Bryan 的网站 #link("http://happygitwithr.com")[Happy Git and GitHub for the useR]; 是学习在 R 中使用版本控制的一份绝佳入门材料。
- #raw("Wickham ( 2014 )"); 阐述了#emph[整洁数据];的原则。
- #emph[足够好的实践];。#raw("Wilson et al. ( 2017 )"); 针对如何在科学计算中取得成功，给出了一套务实而明智的建议。
- 手册 #link("https://cran.r-project.org/doc/manuals/r-release/R-exts.html")[Writing R Extensions]; 是 #emph[R 包编写];的权威参考。它可以与 Bioconductor 的#link("https://www.bioconductor.org/developers/package-guidelines")[包编写指南];配合阅读。


== 13.16　习题


#callout("important", [练习 13.1])[
设计一个模拟实验，以确定你需要多少受试者，前提是你已知测量值会受到服从对称拉普拉斯分布（第 4 章中定义的正态分布的无限混合）的噪声影响。你需要建立一张包含不同噪声水平和效应大小的表格。

]


#callout("important", [练习 13.2])[
使用 Bioconductor 包 #strong[#link("https://bioconductor.org/packages/PROPER/")[PROPER];]; 来确定 RNA-Seq 实验所需的样本数量，并将其结果与 #strong[#link("https://bioconductor.org/packages/RNASeqPower/")[RNASeqPower];]; Bioconductor 包的结果进行比较。

]


#callout("important", [练习 13.3])[
请查看 R 的 #raw("model.matrix"); 函数。阅读其手册页，并探索其中给出的示例。

]


#callout("important", [练习 13.4])[
回顾你最近做过的一次数据分析，并将其整理成一个 R 包。

]


#callout("note", [解答])[
- 将一个或多个重复出现的操作（例如绘图）封装成函数，并用手册页加以说明（可以使用 #strong[#link("https://cran.r-project.org/web/packages/roxygen2/")[roxygen2];];）。
- 将该数据集添加到 #raw("data"); 或 #raw("inst/extdata"); 目录下。
- 如果你的分析脚本还不是这种格式，请将其转换为 Rmarkdown。
- 反复运行 #raw("R CMD build"); 和 #raw("R CMD check");，直到所有错误和警告都消失为止。


这里有一个简单的入门介绍：#link("https://hilaryparker.com/2014/04/29/writing-an-r-package-from-scratch")[https:\/\/hilaryparker.com/2014/04/29/writing-an-r-package-from-scratch];，更多细节可参阅随每次 R 安装附带的手册 #link("https://cran.r-project.org/doc/manuals/r-release/R-exts.html")[Writing R Extensions];。

]


#callout("important", [练习 13.5])[
在 GitHub 上注册一个账户，并上传你的包。提示：可按照 Jenny Bryan 的 #link("http://happygitwithr.com")[Happy Git and GitHub for the useR]; 网站上的说明操作。

]


#callout("important", [练习 13.6])[
了解一下 #emph[renjin]; 项目和 #strong[renjin]; 包。将用 #raw("renjin"); 编译的代码与原生 R 代码，以及像上面那样用 #strong[#link("https://cran.r-project.org/web/packages/Rcpp/")[Rcpp];]; 翻译成 C/C++ 的代码进行比较。

]


#callout("note", [解答])[
参见以下 Gist：#link("https://gist.github.com/wolfganghuber/909e14e45af6888eec384b82682b3766")[https:\/\/gist.github.com/wolfganghuber/909e14e45af6888eec384b82682b3766];。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ 1000 Genomes Project Consortium. 2012. “An Integrated Map of Genetic Variation from 1,092 Human Genomes.” Nature 491 (7422): 56–65. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Altman, Naomi, and Martin Krzywinski. 2017. “Points of Significance: Interpreting p Values.” Nature Methods 14 (3): 213–14. https:\/\/doi.org/10.1038/nmeth.4210. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Bacher, Rhonda, and Christina Kendziorski. 2016. “Design and Computational Analysis of Single-Cell RNA-Sequencing Experiments.” Genome Biology 17 (1): 1. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Box, George EP, Norman Richard Draper, et al. 1987. Empirical Model-Building and Response Surfaces. Vol. 424. Wiley New York. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Box, George EP, William G Hunter, and J Stuart Hunter. 1978. Statistics for Experimenters: An Introduction to Design, Data Analysis, and Model Building. John Wiley & Sons. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Callahan, Benjamin J, Paul J McMurdie, Michael J Rosen, Andrew W Han, Amy J Johnson, and Susan P Holmes. 2016. “DADA2: High Resolution Sample Inference from Amplicon Data.” Nature Methods, 1–4. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Diaconis, Persi, Susan Holmes, and Richard Montgomery. 2007. “Dynamical Bias in the Coin Toss.” SIAM Review 49 (2): 211–35. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Durbin, Richard, Sean Eddy, Anders Krogh, and Graeme Mitchison. 1998. Biological Sequence Analysis. Cambridge University Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Fisher, Ronald Aylmer. 1935. The Design of Experiments. Oliver & Boyd. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Gentleman, Robert C, Vincent J Carey, Douglas M Bates, et al. 2004. “Bioconductor: Open Software Development for Computational Biology and Bioinformatics.” Genome Biology 5 (10): R80. https:\/\/doi.org/10.1186/gb-2004-5-10-r80. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Glass, David J. 2007. Experimental Design for Biologists. Cold Spring Harbor Laboratory Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Henderson, Fergus. 2017. “Software Engineering at Google.” ArXiv e-Prints. https:\/\/arxiv.org/abs/1702.01715. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hotelling, Harold. 1944. “Some Improvements in Weighing and Other Experimental Techniques.” The Annals of Mathematical Statistics 15 (3): 297–306. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Huber, Wolfgang, Vincent J Carey, Robert Gentleman, et al. 2015. “Orchestrating High-Throughput Genomic Analysis with Bioconductor.” Nature Methods 12 (2): 115–21. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Jacob, Laurent, Guillaume Obozinski, and Jean-Philippe Vert. 2009. “Group Lasso with Overlap and Graph Lasso.” Proceedings of the 26th Annual International Conference on Machine Learning, 433–40. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Lai, Tze Leung. 2001. Sequential Analysis. Wiley Online Library. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Leek, Jeffrey T, Robert B Scharpf, Héctor Corrada Bravo, et al. 2010. “Tackling the Widespread and Critical Impact of Batch Effects in High-Throughput Data.” Nature Reviews Genetics 11 (10): 733–39. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Leek, Jeffrey T., and John D. Storey. 2007. “Capturing heterogeneity in gene expression studies by surrogate variable analysis.” PLoS Genetics 3 (9): 1724–35. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Liberzon, Arthur, Aravind Subramanian, Reid Pinchback, Helga Thorvaldsdóttir, Pablo Tamayo, and Jill P Mesirov. 2011. “Molecular Signatures Database (MSigDB) 3.0.” Bioinformatics 27 (12): 1739–40. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Mead, Roger. 1990. The Design of Experiments: Statistical Principles for Practical Applications. Cambridge University Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Mood, Alexander M. 1946. “On Hotelling’s Weighing Problem.” The Annals of Mathematical Statistics, 432–46. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rocke, David M, and Blythe Durbin. 2001. “A Model for Measurement Error for Gene Expression Arrays.” Journal of Computational Biology 8 (6): 557–69. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Senn, Stephen. 2004. “Controversies Concerning Randomization and Additivity in Clinical Trials.” Statistics in Medicine 23: 3729–53. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Stegle, O., L. Parts, R. Durbin, and J. Winn. 2010. “A Bayesian framework to account for complex non-genetic factors in gene expression levels greatly increases power in eQTL studies.” PLoS Computational Biology 6 (5): e1000770. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Stigler, Stephen M. 2016. The Seven Pillars of Statistical Wisdom. Harvard University Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wickham, Hadley. 2014. “Tidy Data.” Journal of Statistical Software 59 (10). ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wiel, Mark A, Tonje G Lien, Wina Verlaat, Wessel N Wieringen, and Saskia M Wilting. 2016. “Better Prediction by Use of Co-Data: Adaptive Group-Regularized Ridge Regression.” Statistics in Medicine 35 (3): 368–81. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wilson, Greg, Jennifer Bryan, Karen Cranston, Justin Kitzes, Lex Nederbragt, and Tracy K. Teal. 2017. “Good Enough Practices in Scientific Computing.” PLOS Computational Biology 13 (6): e1005510. https:\/\/doi.org/10.1371/journal.pcbi.1005510. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wu, CF Jeff, and Michael S Hamada. 2011. Experiments: Planning, Analysis, and Optimization. Vol. 552. John Wiley & Sons. ]]
]

