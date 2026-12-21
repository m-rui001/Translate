#import "../template.typ": *
#import "../figures.typ": *

#h1[第 3 章　语言年代与分组的计算方法]
#set par(first-line-indent: 0pt)
#text(size: 11pt, fill: luma(70))[达留什·皮沃瓦奇克（Dariusz Piwowarczyk）]
#set par(first-line-indent: (amount: 2em, all: true))

#h2[3.1　历史语言学的计算方法]

历史语言学的计算方法大致可以分为：语言分类（如 Ringe et al. 2002）、年代推断（如 Gray & Atkinson 2003）、同源词识别（如 Kondrak 2002）、比较构拟（如 Hewson 1974），以及音系变化模拟（Baker 2008）和类推变化模拟（Skousen 1989）。#footnote[关于以往方法的近期简要综述，参见 Sims-Williams 2018。自 2000 年代初以来，历史语言学的计算方法不断扩展。如今，涉及历史语言学各个方面（语言分类、同源词比对、音变模拟、类推变化模拟）的计算机研究大量涌现。关于最新方法的综述，见 Dunn 2015 与 Jäger 2018；关于历史语言学定量方法的简要综述与评价，见 Lyle Campbell 手册第三版中的讨论（Campbell 2013: 447–92）。] 这些方法通常采用定量方法计算语言之间的关系，或推断它们从原始语分裂的年代，并使用算法来比对同源词、构拟原始形式或模拟音变（包括用于类推变化的人工神经网络）。

尽管定量方法在当代语言学中并非新事物——早在 1930 年代就已被使用——但将计算方法应用于历史语言学（如同在进化生物学中那样）仍代表一种新路径：它正赢得越来越多拥护者，却大多被传统历史语言学家视为有问题。这在一定程度上是因为定量方法的历史包袱，其中包括如今被认为大体不可靠的语年代学（glottochronology）与词汇统计学（lexicostatistics）方法（参见 Bergsland & Vogt 1962），或至少是颇有争议的（参见 Hoijer 1954）。此外，许多语言学家对这类方法极为谨慎，因为它们涉及把数据处理并转换为机器可读格式，使用似乎产生“黑箱”效应而非解释结果的统计算法，以及把语言发展与进化生物学中的遗传物质替换相类比。使问题更加复杂的是，这些早期计算方法中有许多实际上是由计算生物学家而非语言学家实施的。

即使所用方法与数据往往并未得到十分系统或审慎的应用（尤其是在处理语言分类与年代的早期著作中），计算方法在语言学中仍无疑有用，理由很简单：计算机能在短时间内无差错地分析海量数据。这在历史语言学的所有方面未必都有帮助，但它肯定能更容易地检验例如所提出假说的一致性、检验相互竞争的假说，或某种音变应用的结果等等。然而必须牢记两点：第一，计算机只是工具，所得结果最终总是取决于算法质量、输入数据以及它们如何被转换为机器可读格式（连同研究者在此过程中所作的一切判断）。第二，使用计算方法得出的研究结果必须加以解释，方法本身通常意在补充传统方法，而非取代之。在本章中，我将概述历史语言学计算方法的历史，侧重语言分类与年代推断，然后描述用于印欧诸语言分类与年代的三种主要且相互对立的方法。接着，我将介绍用于计算机复制音变的方法——这是检验音变相对年代的有用工具，也可能对印欧诸语言的分组有所启发。最后，我将就未来工作提出一些展望。

#h2[3.2　来源与起源]

尽管当代语言分类与年代推断的计算方法大多直接源自进化生物学所用方法（参见 Dunn 2015），它们的间接根源似乎在于更早的定量方法——那些用统计与数学方法计算语言变化与比较不同方面的早期尝试。#footnote[此处仅概述主要方法。关于各种统计方法及其历史的细节，请读者参阅 Sheila Embleton（1986）以及 Brett Kessler（2001）关于词表与词汇统计比较方法的专著。关于语年代学与早期词汇统计学的综述和评价，见 Tischler（1973）。]

这显然源于人们不断寻找更客观的依据来支持历史语言学的传统论据——这些论据常被视为主观，因为它们很大程度上依赖研究者个人的假设。

最早的定量方法之一是由波兰人类学家扬·切卡诺夫斯基（Jan Czekanowski 1927）设计的方法。他试图计算印欧诸语言之间的相似性，并以数值方式呈现结果。切卡诺夫斯基请波兰语言学家耶日·库雷沃维奇（Jerzy Kuryłowicz）提供一份可用于区分印欧语系不同子群的特征二值表（起初二十项，后为二十二项），进而制作双特征列联表，对每个被比较的语言统计这些特征；随后他使用统计学中著名的皮尔逊四项相关系数公式。这使他能够呈现一份印欧诸语言的距离矩阵。他的方法通过其人类学学生斯坦尼斯瓦夫·克利梅克（Stanisław Klimek）传入美国——克利梅克于 1930 年代赴美随阿尔弗雷德·克罗伯（Alfred Kroeber）学习。切卡诺夫斯基的方法被阿尔弗雷德·克罗伯与查尔斯·道格拉斯·克雷蒂安（Charles Douglas Chrétien 1937）采用，后者试图用取自梅耶关于印欧方言的专著（1922）的更广泛特征（共七十四项）来计算印欧诸语言之间的相似性。然而，他们的结果受到批评（参见 Safarewicz 1948），因为从一开始就存在偏好偏差：所用数据来自一部本身旨在证明诸如意大利—凯尔特语等分组的著作（Meillet 1922）。或许最著名的方法是莫里斯·斯瓦德什（Morris Swadesh 1952）在 1950 年代倡导的语年代学。它起初前景诱人，却因建立在“语言变化速率恒定”这一初始假设之上而遭到猛烈批评。Embleton（1986）尝试进一步改进词汇统计学与语年代学的计算机化方法，并得出结论：

#quoteblock[对于传统方法与统计方法而言，树之拓扑结构的构拟都比年代的确定更为准确。可靠的断代信息更可能来自历史或考古资料，尽管统计方法能提供某些暂定估计。（Embleton 1986: 169–70）]

#h2[3.3　语言分类与年代的计算方法]

如上所述，当代语言分类与年代推断的计算方法大多源自生物科学所用方法。#footnote[关于方法的深入概述，请读者参阅 Nichols & Warnow（2008）；关于该领域较新研究的讨论，见 Dunn 2015。] 进化生物学中使用的计算方法于 1990 年代末被应用于语言学，并在 2000 年代初开始推广。它们通常使用统计贝叶斯推断来推导系统发育关系。这类工作已变得非常流行，并被应用于不同的语系。

一种有趣的基于距离的方法由 Søren Wichmann 及其团队（2018）在“自动相似性判断程序”及相应的 ASJP 数据库中开创（Wichmann et al. 2018）。该数据库包含 5000 多种语言的四十个基本词表，可用于例如推断某一语系内诸语言彼此分裂的年代。由于它使用 Levenshtein 距离和词汇数据，语言学家常对其持怀疑态度（参见 Greenhill 2011）。#footnote[“Levenshtein 距离是一种简单的距离度量，由把一个字符串转换为另一个字符串所需的编辑操作数导出”（Greenhill 2011: 689）。] 此外，数据库本身也存在一些错误。例如拉丁语词表中没有标出元音长度，转写也不一致：wenire“去”以 /w/ 转写，而 viya“道路”却以 /v/ 转写。

计算方法（更准确地说是统计方法）用于语言分类与年代推断时，最具争议性的方面之一是它们严重依赖（往往甚至完全依赖）词汇数据。相比之下，传统历史语言学的标准做法是分析音系与形态特征，这很可能就是许多传统历史语言学家对用计算方法进行语言分类与年代推断普遍持非常怀疑态度的主要原因。正如 Gerhard Jäger 与 Johann-Mattis List 在近期对传统方法与计算方法的比较中所指出的，古典比较方法与计算历史语言学所采用方法之间的关键差异在于：“比较方法力求完整地重构语言的真实历史，而统计方法则在某个界定明确的部分数据范围内，寻找所观察模式的或然模型或至少是有用的模型”。#footnote[Gerhard Jäger & Johann-Mattis List, 2019, _Statistical and Computational Elaborations of the Classical Comparative Method_（未刊手稿）, https://bit.ly/3yVktOs（2020 年 2 月 20 日访问）：30。]

#h2[3.4　在印欧研究中的应用]

除了 Dyen et al.（1992）采用词汇统计学方法、使用九十五种语言的 200 词斯瓦德什词表并假定所有语言变化速率相似之外，最著名的印欧语言计算分类大概要数 2002 年由语言学家（Don Ringe、Ann Taylor）与计算机科学家（Tandy Warnow）组成的专家团队在“历史语言学中的计算系统发育学”项目中开发的分类（统计学家 Steven Evans 亦有贡献）。#footnote[此处仅概述 Ringe et al. 2002、Gray & Atkinson 2003 与 Chang et al. 2015 所代表的三种用于印欧诸语言分类、分组与年代推断的主要应用。更深入的分析请读者参阅 Pereltsvaig & Lewis 2017 与 McMahon & McMahon 2006。Ringe（2017b: 67–71）也对其中大多数方法作了总结与评价。] 他们使用 22 项音系特征、13 项形态特征和 259 项词汇特征作为编码字符，借助“完美系统发育”算法生成一棵树，追踪二十四种古代与中世纪印欧语言的分支。然而，这一系统发育并不完全“完美”，因为日耳曼语的位置无法确定。后续纳入语言接触的工作（Nakhleh, Ringe & Warnow 2005）表明，这是因为日耳曼语显然与其他语支存在接触，因而无法符合“完美系统发育”。

关于印欧诸语言分组与年代，最具争议的计算方法大概是拉塞尔·格雷与昆廷·阿特金森（Russell Gray & Quentin Atkinson 2003）所采用的方法。他们在研究中使用了 Dyen et al.（1992）编纂的八十七种印欧语的基本词汇表及 Dyen 等人的同源判断，并应用贝叶斯推断确定所分析语言发生语言分化的年代。他们借用进化生物学中用于估计 DNA 分化时间的算法，并依各语言已知的分裂时间加以校准。借助这一技术，他们生成了一棵树，其中印欧语系各特定语群的估计分化年代大体上与科林·伦福儒（Colin Renfrew）关于印欧语安纳托利亚起源的理论（Renfrew 1987）一致。Bouckaert et al.（2012）进一步用谱系地理学方法扩展了这一方法，结果同样指向安纳托利亚起源。

Gray & Atkinson（2003）与 Bouckaert et al.（2012）的工作受到加州大学伯克利分校一个团队的挑战（Chang et al. 2015）。他们尝试使用同样的方法，但加入了祖裔约束（ancestry constraints），即关于拉丁语是罗曼诸语言的母语等信息。他们的研究表明，印欧语分裂的年代显著短于此前所认为的，并且大体上与考古学中所谓草原假说对原始印欧语使用者家园的断代相符。尽管作者声称“我们的发现与其他研究路线的独立结果之间的吻合，证实了构拟年代表之统计推断的可靠性”（Chang et al. 2015: 194），但贝叶斯推断本身仍存在固有问题（参见第 4 章 Ringe 的讨论，以及 Nichols & Warnow 2008: 785 对贝叶斯方法的评论）。

目前还很难说计算方法能否为我们提供各语支分裂的可靠年代。#footnote[另见第 4 章 Ringe 关于计算支序学局限的讨论。] 不过，正如 Ringe et al.（2002）的工作所示，它们显然能够可靠地指示树（拓扑结构）是如何分支的。同样引人注目的是，大多数方法都识别出了传统上假定的子群（印度—伊朗语、波罗的—斯拉夫语、意大利—凯尔特语、希腊—亚美尼亚语）。即使经过仔细校准，我们所能期望的最好结果也许仍只是非常粗略的估计。然而，即使这一估计也应当得到语言学、考古学、遗传学与历史学数据的佐证。

#h2[3.5　音变的计算机复制（计算机化正向构拟）]

另一种可能在印欧语系谱系树构拟中——尤其是在音变相对年代方面——产生有前景成果的方法，是音变的复制，或称计算机化正向构拟（cf. Sims-Williams 2018）。#footnote[这也常被称为“历史派生”（historical derivation）；参见 Kondrak 2002: 12–15。] 正向构拟的程序在传统历史语言学中并非陌生。例如，卡尔弗特·沃特金斯（Calvert Watkins 1962: 5）在其关于凯尔特语动词印欧起源的专著中便提到这一方法，并用它来观察某个原始印欧语形式在凯尔特语中会如何规则地延续。艾夫斯·戈达德（Ives Goddard 1998: 183）在分析阿拉帕霍语历史音系时也采用了这一方法——阿拉帕霍语的音系与岛屿凯尔特诸语言的音系一样，经历了某些剧烈的变化。

这种借助计算机加以增强的方法，目标是采用一个算法：读取给定输入数据（原始形式），根据通常被认为在特定语言发展过程中发生的变化（规则音变）作出相应改变，并生成可与实际有文献记载的形式进行人工或自动比较的输出。该方法的目的在于检验音变的规则性及其相对年代。如果生成的形式与有文献记载的形式完全相同，则假定相对年代正确。

然而，据作者所知，只有两个程序尝试通过考虑大多数变化来全面复制音变（Maniet 1985; Hartman 2003）。其他大多数程序只使用了残缺数据，并仅应用主要音变。下面我将列举并讨论其中最重要的若干程序。#footnote[另请读者参阅 Sims-Williams 在其综述（2018）中对各程序的列举与简述。]

历史派生的最早应用是 Raoul Smith（1969）的一个程序。它对取自一部词源词典的 650 个原始印欧语构拟词位应用二十一条规则，通过这些规则从原始印欧语形式导出俄语现代形式。但由于所应用的音变规则太少，只有九个词位被规则地导出。

此后的尝试包括 Burton-Hunter（1976）从拉丁语来源生成古法语形式，以及 Eastlack（1977）从拉丁语来源生成伊比利亚罗曼语形式。这两个程序都产生了很高比例的预期形式，因为它们在较短的时间跨度内（拉丁语到古法语或古西班牙语）考虑了更多规则。

大概最全面的计算音变复制程序之一，是阿尔贝·马尼耶（Albert Maniet 1985）设计的程序。他在取自普劳图斯的约 15000 词的语料库上模拟了从原始印欧语到拉丁语的变化（252 条规则）。然而，他的研究在很大程度上未引起语言学家和计算机科学家的注意；遗憾的是，该程序今天已无法获取。

较晚近时，孔德拉克（Kondrak 2002: 141–3）在其关于同源比对与构拟的博士论文中，附有一个简短的 Perl 程序附录，从原始斯拉夫语来源生成波兰语形式。在所考虑的 626 个词位中，72.5% 属规则演变。

哈特曼（Hartman 2003）自 1980 年代以来一直在开发一个程序，用区别特征集（取自 Chomsky & Halle 1968）、以二值字符串编码，而不是像此前大多数程序那样采用通常的字符串替换，来模拟从拉丁语到西班牙语的音变（约 122 条规则、1806 个编码词汇项）。输入时，词源通过键盘或文件“喂”入计算机；随后各个字母被转换为特征集，变化按程序规则及其相对年代施加于特征；最后再把特征转换回字符，并用国际音标显示。

哈特曼还使程序本身可用于模拟其他语言的音变。最近，带有西班牙语模型的硬编码版本已可在网上获取，程序的新工作版本也已公布（Hartman 2018），但并无重大修改。哈特曼程序的早期版本曾被 Towhid bin Muzzafar 用来模拟从原始阿尔冈昆语到肖尼语的变化（bin Muzzafar 1997）。除了他为肖尼语找到的一些额外例子以及对变化相对年代的小幅改进之外，他还指出了音变计算复制的一个重要方面——这或许正是此类工作的主要障碍：

#quoteblock[人们知道，如果历时音变是规则的，那么就必须能够在计算机模型中证明音变的规则性。但真正敢于从研究充分的语言教材中取出历史音变规则并开发出可用计算机模型的人寥寥无几。而任何敢于涉足这一领域的人都会很快意识到，规则以标准语言学记号书写的方式与需要在计算机模型中书写的方式之间有着天壤之别。（bin Muzzafar 1997: 73–4）]

除了人们为创造虚构语言（即所谓“人造语言者”，Conlangers）而开发的程序之外，较新的程序还包括 Marcel Schmuki 从拉丁语模拟西班牙语（“ETYMO”，2001）、Brett Kessler 从原始印欧语模拟原始日耳曼语（“Derive”，2004）、Roland Mittmann 从原始印欧语模拟哥特语（2009），以及 Amir Zeldes 的“音变转换器”（2008）。

Sims-Williams 仅用文字处理软件的“查找与替换”功能，就尝试了对凯尔特语历史音系的某些计算音变复制（Sims-Williams 2018: 562）。通过对 159 个选定的共同凯尔特语形式材料应用四十三条音变，他得以修正变化的相对年代，并识别出一个原始印欧语词根中通常被忽视的凯尔特语同源词。他进一步主张，借助现代程序，这类研究可以显著推进和扩展，从而可能把完整的原始印欧语构拟作为输入，以发现新的词源、修正现有词源并检验音变的相对年代（Sims-Williams 2018: 564）。我原则上同意作者的观点，但我认为实施这样一种扩展方法相当复杂，原因有以下几个关键因素：（1）方法的循环性——关于原始印欧语构拟形式应当是什么样子存在相互竞争的假说，而所应用的音变可以被用来迁就原始形式；（2）把音变“翻译”为计算记号的问题；（3）把形式与字符编码为程序输入的问题；（4）缺乏高质量的印欧诸语言与原始印欧语计算数据库，这类数据库还应包含动词与名词变位范式；（5）缺乏全面呈现从原始印欧语到有文献记载语言之完整音变相对年代的专著与著作；（6）未应用通常被认为在范式中数量极多的形态变化，这不可避免地会使模拟的规则结果模糊不清，尤其是在模拟的时间跨度很大时（如从原始印欧语到拉丁语等）。仅举一例：如果我们取“脚”的原始印欧语构拟形式（参见 Wodtko et al. 2008: 530 注 2），并应用发生在阿提卡希腊语中的音变（参见 Liesner 2015: 110–15），就会得到如下结果：

#exblock[
  nom.sg. \*pód-s > \*pots > \*pos（保存于复合词 τρίπος“三脚架”）\
  gen.sg. \*péd-s > \*pets > \*pes
]

除了由于未纳入形态变化而使某些形式与有文献记载的形式不符之外，我们还会遇到原始形式构拟的问题，因为不同学者提出相互竞争的形式：nom.sg. \*pṓds、gen.sg. \*pedés（Ringe 2017a: 59）或 nom.sg. \*pṓds、gen.sg. \*pedós（Clackson 2007: 72）。所假定的音变也有问题（参见 Szemerényi 1996: 116 关于 \*póds 发展为 \*póss 及希腊语 \*pṓs 的观点）。

#h2[3.6　增强音变计算复制的可能途径]

本节尝试讨论音变计算复制所涉及的若干问题。

#h3[3.6.1　循环性与不同构拟输入形式的假定]

避免循环性的最容易办法大概是检验各种相互竞争的假说；如果程序是交互式的、允许修改规则和输入形式，这相当容易。然而，正确形式仍可能不同于迄今提出的任何形式。因此，剩下的办法是尝试使用能够重构原始形式、或能够（根据例如从拉丁语到罗曼语等已知变化）推断变化的算法，而不是以复制方式机械地投射变化（参见 Anderson, List & Tresoldi 2018）。这种方法的具体机制尚未完全阐明，但如果证明成功，它可能有助于增进我们对语言变化的理解。

#h3[3.6.2　把音变“翻译”为计算记号的问题]

这是最重要的障碍之一，因为语言变化不能直接用于计算算法，而必须被“翻译”为计算术语——即以大多数程序所用的简单字符串替换，或通过二值矩阵或解析来使用区别特征。#footnote[字符串被理解为字母或数字，此处仅指字母。一个编程音变的例子是拉丁语 rhotacism（r 化），其字符串替换可编程如下：把数据库中所有形式里的每个 /VsV/ 序列改为 /VrV/。元音（V）定义为长或短的 /a(:)/、/e(:)/、/i(:)/、/u(:)/、/o(:)/。算法随后自动、无例外地把每个 VsV 序列变为 VrV，从而复制通常被视为规则音变之例的过程。] 无论哪种方式，只有像拉丁语 r 化这样的简单音变才能容易地用字符串替换编码。问题出现在只在词中某些位置运作的变化（因为计算机不知道音节是什么，需要额外编码），或者更糟，出现在取决于语音与音系之外因素的变化（例如拉丁语词尾 \*-i 的脱落，它发生在动词与副词中而不发生在名词中，如果 Hock 2012 正确的话，可能是由动词在句末的位置触发的）。

#h3[3.6.3　把形式与字符编码为程序输入的问题]

除了把音变翻译为计算术语之外，输入还必须以能够涵盖所需变化所依赖的一切必要特征（重音、韵律、协同发音等）的方式编码。List（2017）近期处理了这一问题以及数据的相互兼容性，他提出了一种用于编码词源数据的通用格式。

#h3[3.6.4　缺乏印欧诸语言与原始印欧语的高质量数据库]

这也是一个重要问题，因为计算机模拟的结果本质上取决于输入与编程规则的质量。印欧研究几乎没有可靠的数据库，但近期出现了一些项目（见 Noyer 2016; Barnett & Macdonald 2018），一旦完成并投入使用，应能在一定程度上弥补这一状况。

#h3[3.6.5　缺乏呈现完整音变相对年代的专著]

这更多是印欧研究总体的问题，而非音变计算复制特有的问题。似乎缺乏全面呈现完整（哪怕是假定的）音变相对年代的著作。在大多数出版物中，只给出主要变化的年代（即使在 McCone 1996 中也是如此），或只给出与讨论相关的那些。近年来情况有所改善（参见 Matasović 2005; Olander 2015: 46–67），但这一领域仍有大量工作要做。

#h3[3.6.6　未应用类推变化]

虽然模拟规则音变的方法很清楚，但类推变化本质上是非规则的，发生得相当难以预测（见 Olander 2015: 46）。如果确实如此，就难以恰当地编码它们，除非把它们编码为在变化年代序列中对整个词的替换：例如 gen.sg. \*pód-s → \*pód-os，且这一变化仅发生于该特定形式。如果范式中存在两个相似形式而类推变化只发生在其中一个，就可能造成问题。此时，为避免这种情况，就需要对形式作形态标注。

#h2[3.7　音变相对年代在分组中的潜在用途]

在专论西日耳曼语地位的一篇文章中，唐·林奇指出：

#quoteblock[变化的年代序列有两个作用。一方面，诸语言不大可能纯属偶然地以相同顺序经历各项创新。另一方面，一系列变化完成所需的时间应当长于一组类似但互不相关的变化，从而确保由共享变化所证明的语言统一时期持续了相当长的一段时间。（Ringe 2012: 33）#footnote[参见 Matasović 2005 对波罗的—斯拉夫语所作的类似论证。]]

如果确实如此，那么在该领域使用音变的计算复制也是可能的，这取决于下文所讨论的数据质量与可获得性。#footnote[关于各具体子群的深入讨论，请读者参阅本书相应章节。]

#h3[3.7.1　印度—伊朗语]

主要印度—伊朗语音变的相对年代，连同对原始印度—伊朗语的大致构拟，似乎已或多或少得到确立：Lubotsky（2018: 1885–6）列出了印度语与伊朗语共有的十项连续音变。计算模拟中的困难包括：学者们对巴托洛梅定律在变化相对年代中的位置意见不一（它是否也是原始印欧语过程，或仅为印度—伊朗语过程，抑或是两项独立变化？），以及布吕格曼定律的确切条件及其相应原始形式的构拟（例如原始印欧语构拟为 \*h3éu̯is 还是 \*h2óu̯is“绵羊”，取决于对布吕格曼定律条件以及该词中定律未运作的解释——究竟是因为元音交替的全级，还是类推变化）。

#h3[3.7.2　波罗的—斯拉夫语]

关于斯拉夫语与波罗的语音变的相对年代有相当多讨论；尽管学者们在细节与确切相对年代上存在分歧（参见 Matasović 2005; Kortlandt 2008; Olander 2015），主要音变似乎已经确立，表明一个子群的存在：Olander（2015: 47–53）列出了波罗的—斯拉夫语共有的十一项连续音变。计算模拟中的技术问题出现在把波罗的—斯拉夫语重音体系的变化“翻译”为计算机术语以及重音的编码方面。此外，原始印欧语成音节响音在波罗的—斯拉夫语中双重反映为 \*iR 或 \*uR 也存在问题，因为计算模拟必须明确说明其确切条件。

#h3[3.7.3　意大利—凯尔特语]

对意大利—凯尔特语而言，音变似乎相对不如形态变化重要（参见 de Vaan 2008: 7; Weiss 2020: 493–5）。Weiss（2020: 207）列出了四项可能为意大利语与凯尔特语共有的连续音变。对于这一阶段是否曾经存在也有争议——比较 Meiser（2003: 30–1）的论据以及 Schrijver（2006: 48–53）和近期 Zair（2018）的讨论。几乎没有关于原始意大利—凯尔特语构拟的完整假说（参见 Kortlandt 2007: 149–78），甚至没有对原始意大利语的均衡论述（参见 van der Staaij 1995）。

#h3[3.7.4　希腊—亚美尼亚语]

通常为古希腊语与亚美尼亚语假定的变化相对年代似乎并不支持希腊—亚美尼亚语子群（参见 Kim 2018）。主要是有词汇项有利于这一分组。它也是 Ringe et al. 2002 计算支序分析中最弱的一组。

从音变年代的角度看，只有印度—伊朗语与波罗的—斯拉夫语子群似乎是真实存在的实体。原始印度—伊朗语与原始波罗的—斯拉夫语也已有或多或少得到确立的构拟。然而，为了能够充分考察音变的相对年代，有必要编纂一份全面的清单，尽可能贴近地把变化从语言记号翻译为计算记号，并使用包含或多或少完整数据的高质量数据库。

既然形态创新应比音系或词汇创新受到更认真的考虑，长期以来一直是历史语言学的黄金标准，下一节我将讨论把形态变化纳入音变计算复制的可能性与前景。

#h2[3.8　纳入形态变化的前景]

或许可以扩展音变计算复制的范围，把计算生成的音变连同形态变化一起应用于当今所构拟的原始印欧语完整词库，以生成主要的印欧诸语言。程序将按相对年代把音变与类推变化施加于原始印欧语词库，并生成输出，再将其与实际相关语言的数据比较。借助这种方法，可以从一个或多或少完整的词库中发现规则音变的规模，同时找出造成不规则的确切干扰因素——编程音变在表述、年代或计算术语翻译上的错误、借用，尤其是类推。

这种方法有可能回答每一位实践中的历史语言学家都关心的一个非常直接而实际的问题：一种类推解决方案是否比另一种更可能？通常，该问题的答案取决于研究者对发生变化的语言系统的看法。然而，不同学者可能对某一语言系统（在其较早阶段甚至构拟阶段）持有不同看法，从而用各自的模型与动因提出不同的类推解释。他们会在所研究的材料中、更重要的是在此前的经验中寻找平行发展与类型学上相似的变化。我们可以通过提供其他完全同类型的类推解决方案、配以相似模型与动因，并对共时状况作深入分析，来判定一种类推重塑方案比另一种更可信。沃伦·考吉尔（Warren Cowgill）在其关于印欧语历时形态普遍现象的工作中指出，就小规模创新而言，“充分收集此类个别变化并加以适当分类，应当能使语言学家衡量历史语法问题不同解决方案的相对可信度”（1966: 115）。他接着说：

#quoteblock[目前，每位语言学家判定一个新提出方案的可信度，很大程度上取决于他碰巧还记得多少在自己职业生涯中因某种原因而接受为可信的形态创新。一个合理客观的可信度标准，应当使历史语言学家更容易就目前仍有争议的历史形态学问题之解决方案达成一致。（Cowgill 1966: 115–116）]

借助计算算法与包含词形及其发展中发生的音系和形态变化的电子数据库，有可能创建该语言在其每一发展阶段的音系与形态系统的近乎完整图景，并考察任何可能的语音与类推变化。由于原始语及其每一发展阶段的构拟仍是假说性的，其有效性与准确性只能对照共时语言系统与历时变化类型的一般类型学，以及系统自身的内部一致性来检验。最值得注意的是，每一项音变相对于假说的相容性，都可以通过将其应用于该语言词库来检验。

这种方法将使我们能够基于相当完整的经验数据，提出关于音变与类推拉平的相对年代及倾向的假说。其结果将证实或挑战现有关于音变与类推重塑的理论，并可为未来全面的历史语法奠定基础——随着整合语料库语言学的发展，这些语法或可涵盖有文献记载语言之所有时期的所有文本语料。这样一个大型数据库将使学者能够在该领域开展进一步研究，允许明确讨论相互竞争的假说，并充当教学工具。此外，该方法本身可应用于其他语系，从而为语言变化普遍倾向的研究奠定基础。而且，它将打破 Eichner（1992: 61）所称的“手册传统”——即一项音变仅用少数例子说明（通常在不同历史语法中是同样的例子），而要找到更多例子，就得查阅词源词典。

事实上，Jouna Pyysalo（2017）近期实施的一个项目已实现了上文描述的大部分内容。借助计算模拟，该项目旨在从构拟的原始形式生成印欧诸语言的所有形式。然而，作者使用了一种颇为独特的原始印欧语构拟，与当前的通行意见（communis opinio）显著偏离，例如只有一个喉音；同时他反对古典喉音理论的论据仅依据安纳托利亚语数据，完全忽略了与古希腊语相关的数据（参见 Janhunen & Pyysalo 2018）。如果输入原始形式被硬编码而无法修改，该项目便只能呈现作者本人对该问题的看法。

#h2[3.9　计算方法的前景]

切卡诺夫斯基、克罗伯与克雷蒂安在统计方法远未流行、甚至不被接受的年代，开辟了一条处理语言分类的有趣道路。他们常遭到语言学家极为严厉的批评，以至于几乎无人追随他们去改进方法。正如切卡诺夫斯基、克罗伯与克雷蒂安是将统计学用于印欧语言分类的先驱，Ringe 等人以及格雷与阿特金森也是将计算方法用于同一领域的先驱。尽管他们的工作相对较新，该领域已开展了大量新研究，并变得如此流行，以至于一些学者认为历史语言学似乎出现了某种“定量转向”。事实上，新方法正在实施，力图达到传统历史语言学的标准，细致关注数据标注与总体细节，同时利用计算方法的可重复性、稳健性与形式化。在用语律模拟语言特征与变化方面正取得进展，人们也越来越关注使程序和数据的格式或多或少标准化、可公开获取、方便非计算科学家使用，并且重要的是由各领域专家共同标注。看来，只有把定性与定量方法结合起来，印欧语言学才能进一步取得进展；当前的看法是，这种进展只有依靠不同学科学者的集体贡献才有可能。

计算方法的优势在于速度快、数据处理无差错，以及能够处理大量数据。我还想指出，得益于计算方法与材料的明确呈现，比较不同语言学家的竞争假说会容易得多，即使对于严格专业领域之外的人也是如此，从而使印欧语言学这一整个事业易于为跨学科研究所利用。

#refhead()
#set text(size: 9.4pt)
#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#ref-entry[Anderson, Cormac, Johann-Mattis List & Tiago Tresoldi. 2018. Modelling sound change with the help of multi-tiered sequence representations. Paper presented at the 48th Poznań Linguistic Meeting, Poznań, 15 September 2018. https://bit.ly/3NtRK7F (accessed 10 January 2020).]
#ref-entry[Baker, Adam. 2008. Computational approaches to the study of language change. _Language and Linguistics Compass_ 2. 289–307.]
#ref-entry[Barnett, Phillip & Ryan Macdonald. 2018. DERBiPIE: A computational database for Proto-Indo-European language. Paper presented at the Thirtieth Annual UCLA Indo-European Conference, November 9–10, 2018, University of California, Los Angeles.]
#ref-entry[Bergsland, Knut & Hans Vogt. 1962. On the validity of glottochronology. _Current Anthropology_ 3. 115–53.]
#ref-entry[Bouckaert, Remco, et al. 2012. Mapping the origins and expansion of the Indo-European language family. _Science_ 337. 957–60.]
#ref-entry[Burton-Hunter, Sarah K. 1976. Romance etymology: A computerized model. _Computers and the Humanities_ 10. 217–20.]
#ref-entry[Campbell, Lyle. 2013. _Historical Linguistics: An Introduction_. 3rd ed. Edinburgh: Edinburgh University Press.]
#ref-entry[Chang, Will, Chundra Cathcart, David Hall & Andrew Garrett. 2015. Ancestry-constrained phylogenetic analysis supports the Indo-European steppe hypothesis. _Language_ 91. 194–244.]
#ref-entry[Chomsky, Noam & Morris Halle. 1968. _The Sound Pattern of English_. New York: Harper & Row.]
#ref-entry[Chrétien, Charles Douglas & Alfred Kroeber. 1937. Quantitative classification of Indo-European languages. _Language_ 13. 83–103.]
#ref-entry[Clackson, James. 2007. _Indo-European Linguistics: An Introduction_. Cambridge: Cambridge University Press.]
#ref-entry[Cowgill, Warren. 1966. A search for universals in Indo-European diachronic morphology. In Joseph Greenberg (ed.), _Universals of Language_. 2nd ed., 114–41. Cambridge, MA: MIT Press.]
#ref-entry[Czekanowski, Jan. 1927. _Wstęp do historji Słowian_ [Introduction to the history of the Slavs]. Lwów: Jakubowski.]
#ref-entry[Dunn, Michael. 2015. Language phylogenies. In Claire Bowern & Bethwyn Evans (eds.), _Routledge Handbook of Historical Linguistics_, 190–211. Abingdon: Routledge.]
#ref-entry[Dyen, Isidore, Joseph Kruskal & Paul Black. 1992. An Indoeuropean classification: A lexicostatistical experiment. _Transactions of the American Philosophical Society_ 82. 1–132.]
#ref-entry[Eastlack, Charles L. 1977. Iberochange: A program to simulate systematic sound change in Ibero-Romance. _Computers and the Humanities_ 11. 81–8.]
#ref-entry[Eichner, Heiner. 1992. Indogermanisches Phonemsystem und lateinische Lautgeschichte. In Oswald Panagl & Thomas Krisch (eds.), _Latein und Indogermanisch_, 55–79. Innsbruck: Institut für Sprachwissenschaft der Universität Innsbruck.]
#ref-entry[Embleton, Sheila. 1986. _Statistics in Historical Linguistics_. Bochum: Brockmeyer.]
#ref-entry[Goddard, Ives. 1998. Recovering Arapaho etymologies by reconstructing forwards. In H. Craig Melchert & Jay H. Jasanoff (eds.), _Mír curad: Studies in Honor of Calvert Watkins_, 183–200. Innsbruck: Institut für Sprachwissenschaft der Universität Innsbruck.]
#ref-entry[Gray, Russell & Quentin Atkinson. 2003. Language-tree divergence times support the Anatolian theory of Indo-European origin. _Nature_ 426. 435–9.]
#ref-entry[Greenhill, Simon. 2011. Levenshtein distances fail to identify language relationships accurately. _Computational Linguistics_ 37. 689–98.]
#ref-entry[Hartman, Steven Lee. 2003. Phono (Version 4.0): Software for modeling regular historical sound change. In Leonel Ruiz Miyares, Celia E. Álvarez Moreno & María Rosa Álvarez Silva (eds.), _Actas: VIII Simposio Internacional de Comunicación Social_. Vol. 1, 606–9. Málaga: Universidad de Málaga & Santiago de Cuba: Centro de Lingüística Aplicada.]
#ref-entry[Hartman, Steven Lee. 2018. Phono, software for historical phonology. https://langnhist.weebly.com/phonoTOC.html (accessed 10 January 2020).]
#ref-entry[Hewson, John. 1974. Comparative reconstruction on the computer. In John M. Anderson & Charles Jones (eds.), _Historical Linguistics_. Vol. 1. _Syntax, Morphology, Internal and Comparative Reconstruction_, 191–7. Amsterdam: North-Holland.]
#ref-entry[Hock, Hans. 2012. Phrasal prosody and the Indo-European verb. In H. Craig Melchert (ed.), _The Indo-European Verb_, 115–26. Wiesbaden: Reichert.]
#ref-entry[Hoijer, Harry. 1954. Lexicostatistics: A critique. _Language_ 32. 49–60.]
#ref-entry[Jäger, Gerhard. 2018. Computational historical linguistics. _ArXiv_:1805.08099. https://arxiv.org/abs/1805.08099 (accessed 10 January 2020).]
#ref-entry[Janhunen, Juha & Jouna Pyysalo. 2018. Indo-European linguistics in the 21st century (1): From trilaryngealism to monolaryngealism – returning to Oswald Szemerényi. _Urindogermanische Sprachforschungen_ 2018(1). 1–14.]
#ref-entry[Kessler, Brett. 2001. _The Significance of Word Lists_. Stanford: CSLI.]
#ref-entry[Kessler, Brett. 2004. Derive. http://spell.psychology.wustl.edu/derive/ (accessed 10 January 2020).]
#ref-entry[Kim, Ronald I. 2018. Greco-Armenian: The persistence of a myth. _Indogermanische Forschungen_ 123. 247–72.]
#ref-entry[Kondrak, Greg. 2002. _Algorithms for Language Reconstruction_. Unpublished PhD thesis, University of Toronto.]
#ref-entry[Kortlandt, Frederik. 2007. _Italo-Celtic Origins and Prehistoric Development of the Irish Language_. Amsterdam: Rodopi.]
#ref-entry[Kortlandt, Frederik. 2008. Balto-Slavic phonological developments. _Baltistica_ 43. 5–15.]
#ref-entry[Liesner, Malte. 2015. _Greek Historical Phonology Workbook_. Wiesbaden: Reichert.]
#ref-entry[List, Johann-Mattis. 2017. A web-based interactive tool for creating, inspecting, editing, and publishing etymological datasets. In _Proceedings of the EACL 2017 Software Demonstrations_, 9–12. Stroudsburg, PA: Association for Computational Linguistics.]
#ref-entry[Lubotsky, Alexander M. 2018. The phonology of Proto-Indo-Iranian. In Jared S. Klein, Brian D. Joseph & Matthias Fritz (eds.), _Handbook of Comparative and Historical Indo-European Linguistics_. Vol. 3, 1875–88. Berlin: De Gruyter Mouton.]
#ref-entry[McCone, Kim. 1996. _Towards a Relative Chronology of Ancient and Medieval Celtic Sound Change_. Maynooth: Department of Old Irish, St. Patrick’s College.]
#ref-entry[McMahon, April & Robert McMahon. 2006. _Language Classification by Numbers_. Oxford: Oxford University Press.]
#ref-entry[Maniet, Albert. 1985. Un programme de phonologie diachronique: De l’“indoeuropéen” au latin par ordinateur – version définitive. _Cahiers de l’Institut de Linguistique de Louvain_ 11. 203–43.]
#ref-entry[Matasović, Ranko. 2005. Toward a relative chronology of the earliest Baltic and Slavic sound changes. _Baltistica_ 40. 147–57.]
#ref-entry[Meillet, Antoine. 1922. _Les dialectes indo-européens_. 2nd ed. Paris: Champion.]
#ref-entry[Meiser, Gerhard. 2003. _Veni, vidi, vici: Die Vorgeschichte der lateinischen Perfektsystems_. Munich: Beck.]
#ref-entry[Mittmann, Roland. 2009. Ein Verfahren zur Ermittlung der relativen Chronologie der vorgotischen Lautgesetze. In Christian Chiarcos, Richard Eckart de Castillo & Manfred Stede (eds.), _Von der Form zur Bedeutung: Texte automatisch verarbeiten / From Form to Meaning: Processing Texts Automatically_, 199–209. Tübingen: Narr.]
#ref-entry[bin Muzzafar, Towhid. 1997. _Computer Simulation of Shawnee Historical Phonology_. Unpublished MA thesis, Memorial University of Newfoundland.]
#ref-entry[Nakhleh, Luay, Don Ringe & Tandy Warnow. 2005. Perfect phylogenetic networks: A new methodology for reconstructing the evolutionary history of natural languages. _Language_ 81. 382–420.]
#ref-entry[Nichols, Johanna & Tandy Warnow. 2008. Tutorial on computational linguistic phylogeny. _Language and Linguistics Compass_ 2. 760–820.]
#ref-entry[Noyer, Rolf. 2016. Etymological database for Indo-European languages. https://bit.ly/3wJU5EK (accessed 10 January 2020).]
#ref-entry[Olander, Thomas. 2015. _Proto-Slavic Inflectional Morphology: A Comparative Handbook_. Leiden: Brill.]
#ref-entry[Pereltsvaig, Asya & Martin W. Lewis. 2017. _The Indo-European Controversy: Facts and Fallacies_. Cambridge: Cambridge University Press.]
#ref-entry[Pyysalo, Jouna. 2017. Proto-Indo-European lexicon: The generative etymological dictionary of Indo-European languages. In Jörg Tiedemann & Nina Tahmasebi (eds.), _Proceedings of the 21st Nordic Conference of Computational Linguistics_, 259–62. Linköping: Linköping University Electronic Press.]
#ref-entry[Renfrew, Colin. 1987. _Archaeology and Language: The Puzzle of Indo-European Origins_. London: Penguin.]
#ref-entry[Ringe, Don, Tandy Warnow & Ann Taylor. 2002. Indo-European and computational cladistics. _Transactions of the Philological Society_ 100. 59–129.]
#ref-entry[Ringe, Don. 2012. Cladistic principles and linguistic reality: The case of West Germanic. In Philomen Probert & Andreas Willi (eds.), _Laws and Rules in Indo-European_, 33–42. Oxford: Oxford University Press.]
#ref-entry[Ringe, Don. 2017a. _From Proto-Indo-European to Proto-Germanic_. 2nd ed. Oxford: Oxford University Press.]
#ref-entry[Ringe, Don. 2017b. Indo-European dialectology. In Jared S. Klein, Brian D. Joseph & Matthias Fritz (eds.), _Handbook of Comparative and Historical Indo-European Linguistics_. Vol. 1, 62–75. Berlin: De Gruyter Mouton.]
#ref-entry[Safarewicz, Jan. 1948. Krytyka metody ilościowej stosowanej w ocenie pokrewieństwa językowego [A critique of the quantitative method used in evaluating linguistic relationship]. _Biuletyn Polskiego Towarzystwa Językoznawczego_ 8. 30–9.]
#ref-entry[Schmuki, Marcel. 2001. ETYMO. http://www.etymo.net/ (accessed 10 January 2020).]
#ref-entry[Schrijver, Peter. 2006. Review of Meiser 2003. _Kratylos_ 51. 46–64.]
#ref-entry[Skousen, Royal. 1989. _Analogical Modeling of Language_. Dordrecht: Kluwer.]
#ref-entry[Sims-Williams, P. 2018. Mechanising historical phonology. _Transactions of the Philological Society_ 116. 555–73.]
#ref-entry[Smith, Raoul N. 1969. A computer simulation of phonological change. _ITL: Tijdschrift voor Toegepaste Linguistiek_ 5. 82–91.]
#ref-entry[van der Staaij, Robert. 1995. _A Reconstruction of Proto-Italic_. Unpublished PhD thesis, Leiden University.]
#ref-entry[Swadesh, Morris. 1952. Lexicostatistic dating of prehistoric ethnic contacts. _Proceedings of the American Philosophical Society_ 96. 452–63.]
#ref-entry[Szemerényi, Oswald. 1996. _Introduction to Indo-European Linguistics_. Oxford: Oxford University Press.]
#ref-entry[Tischler, Johann. 1973. _Glottochronologie und Lexikostatistik_. Innsbruck: Institut für Sprachwissenschaft der Universität Innsbruck.]
#ref-entry[de Vaan, Michiel. 2008. _Etymological Dictionary of Latin and the Other Italic Languages_. Leiden: Brill.]
#ref-entry[Watkins, Calvert. 1962. _Indo-European Origins of the Celtic Verb_. Dublin: Dublin Institute for Advanced Studies.]
#ref-entry[Weiss, Michael. 2020. _Outline of the Historical and Comparative Grammar of Latin_. 2nd ed. Ann Arbor, MI: Beech Stave.]
#ref-entry[Wichmann, Søren, Eric Holman & Cecil Brown (eds.). 2018. _The ASJP Database_ (version 18). http://asjp.clld.org/.]
#ref-entry[Wodtko, Dagmar, Britta Irslinger & Carolin Schneider (eds.). 2008. _Nomina im indogermanischen Lexikon_. Heidelberg: Winter.]
#ref-entry[Zair, Nicholas. 2018. The shared features of Italic and Celtic. In Jared S. Klein, Brian D. Joseph & Matthias Fritz (eds.), _Handbook of Comparative and Historical Indo-European Linguistics_. Vol. 3, 2030–7. Berlin: De Gruyter Mouton.]
#ref-entry[Zeldes, Amir. 2008–9. Sound change transducers. https://corpling.uis.georgetown.edu/amir/sct.php (accessed 10 January 2020 but no longer available).]
