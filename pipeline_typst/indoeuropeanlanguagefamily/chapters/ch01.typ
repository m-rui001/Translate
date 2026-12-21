#import "../template.typ": *
#import "../figures.typ": *

#h1[第 1 章　导论]
#set par(first-line-indent: 0pt)
#text(size: 11pt, fill: luma(70))[托马斯·奥兰德（Thomas Olander）]
#set par(first-line-indent: (amount: 2em, all: true))

#h2[1.1　背景]

对印欧诸语言之间谱系关系的研究，自奥古斯特·施莱歇尔（August Schleicher）以著名的谱系树（Stammbaum）形式呈现当时已知的各个子群或语支（1861: 7；另见 1853: 787）以来，一直是学术研究的对象。在二十世纪的大部分时间里，这一课题在印欧学中并不占据显著地位；但最近数十年来，人们对印欧语系以及其他语系内部结构的兴趣出现了激增。

从方法论角度看，语言系统发育学（linguistic phylogenetics，或称“系统发育语言学”，phylolinguistics）重新受到关注主要来自两个方面。二者在方法与数据的选择上颇有不同，但都立足于计算方法。以唐·林奇（Don Ringe）为首的一组研究者将基于加权最大相容性（weighted maximum compatibility）的算法应用于一个数据集，该数据集由音系与形态特征以及一份基本词汇表组成，涵盖代表各个子群的二十四种印欧语（Ringe, Warnow & Taylor 2002; Nakhleh, Ringe & Warnow 2005）。以拉塞尔·D. 格雷（Russell D. Gray）为首的另一组研究者则将贝叶斯方法应用于完全由基本词汇表构成的数据集（就印欧语系而言，参见 Gray & Atkinson 2003; Bouckaert et al. 2012）；Chang et al. 2015 使用了同样的方法与数据。

在印欧学内部，人们对语言系统发育学日益增长的兴趣，主要仍以传统方法论为出发点，即根据相关语言之间显著共享的创新来识别子群。专家们之所以更加关注谱系树的分支结构，至少部分原因可能在于安纳托利亚语群作为其余所有印欧语言之姐妹群的看法日益得到接受（参见 Kloekhorst 2008: 7–11; Kloekhorst & Pronk 2019; Oettinger 2014；但请比较 Melchert 待刊中更为怀疑的立场），这凸显了谱系树结构对于构拟工作的重要性。

本书源于 2017 年 2 月在哥本哈根举行的一次工作坊——“印欧语系谱系树”（The Indo-European Family Tree）。会上受邀学者讨论了方法论问题以及印欧语系各主要子群的系统发育关系。本书部分章节由该工作坊的与会者撰写，另一些章节则出自应邀为本书项目撰稿的学者之手。

哥本哈根工作坊是在哥本哈根大学“家园：早期印欧人的足迹”研究项目（2015—2018，由嘉士伯基金会资助）的框架内组织的。“家园”项目关注原始印欧语使用者在时间与空间中的位置，以及印欧语系在欧洲和西亚的早期扩散。由于语言谱系树的节点在相当程度上历史地代表着说话者群体的地理分离，因此在试图将史前语言与物质文化联系起来时，必须清楚地了解各女儿语言从其共同祖先分离出来的先后顺序。于是，所谓的印欧家园问题与印欧语系谱系树的结构问题便紧密交织在一起。事实上，语言系统发育学研究往往也关注树中节点的地理与年代深度，尽管所采用的方法可能大相径庭（就印欧语而言，参见 Nakhleh, Ringe & Warnow 2005 与 Bouckaert et al. 2012）。

在设计与结构上，本书植根于语言分群的传统方法论。这不仅是因为本书缘起的背景。在我看来，过去二十年间，计算机辅助方法所受到的关注超过了其成果实际所能证明的程度。在某些圈子中，尤其是在非语言学学科以及更广泛的读者群中（Bouckaert et al. 2012 所引起的媒体报道便是例证），计算机辅助方法似乎比传统研究更受推崇。

在印欧学领域内部，基于计算机辅助方法的出版物影响其实非常有限，尽管林奇团队所取得的成果算得上比较成功（见 Clackson 2015: 5）。有趣的是，我们看到的并不是传统印欧语言学家对计算机辅助方法结论的大规模排斥。这些结论在大多数情况下只是被忽视了，原因可能有多方面，其中之一是：对于非计算语言学家而言，计算系统发育学研究难以评价。这是因为其所用方法在许多方面与传统方法迥异。第一，计算研究的主要焦点往往在方法及结果，而非实际数据——这些数据常常错误百出。第二，计算研究往往使用非常技术化的语言写成。第三，这些结果被认为本身并无实际价值，因为它们所依据的材料往往被认为并不特别重要，而最相关的材料反被忽略。

因此，在某种意义上，本书可以被视为传统主义者对现代计算机辅助印欧语历史系统发育研究的一种回应。然而，这并不意味着本书作者们忽视了此类方法可能对一般语言系统发育学、特别是对印欧学大有裨益；参见 Clackson（第 2 章）、Piwowarczyk（第 3 章）和 Ringe（第 4 章）的章节。本书应当清楚表明的是，传统方法仍然大有可为，尽管它需要高度的专业化——包括对比较方法和语言构拟的深刻理解，以及对相关数据的渊博知识，这些数据由大量语言的音系、形态、句法和词汇及其从原始印欧语到有文献记载的演变构成。正如人们常强调的，计算方法不能也不应取代传统历史语言学，但可以成为有用的补充（Ringe, Warnow & Taylor 2002: 65–6；另请比较 Greenhill, Heggarty & Gray 2021: 246 对贝叶斯语言系统发育学的极度热情，与本书第 4 章中 Ringe 的批评立场）。因此，本书在某种程度上是在尝试为传统方法论注入新的活力——在印欧学之外，这种方法论似乎正逐渐让位于基于计算的分析。

在传统印欧语言学中，关于该语系系统发育的综合性研究出奇地少。历史上颇具影响力的两部著作是安托万·梅耶（Antoine Meillet）的《印欧语方言》（_Les dialectes indo-européens_，1908/1922）和瓦尔特·波尔齐希（Walter Porzig）的《印欧语区的划分》（_Die Gliederung des indogermanischen Sprachgebiets_，1954）。这两部著作如今已显陈旧，在许多方面已经过时；也许更重要的是，它们的主要目标是分析古代印欧诸语言之间与其地理位置相关的关系，而不是揭示印欧语系谱系树的系统发育结构。

稍新一些但仍有半个多世纪之久的，是由亨里克·比尔恩鲍姆（Henrik Birnbaum）和扬·普维尔（Jaan Puhvel）主编的《古代印欧方言》（_Ancient Indo-European Dialects_，1966）。该书的某些部分，尤其是涉及方法论问题者，至今仍有用处，有些章节的标题甚至与本书中的标题相似；但它并未系统地覆盖各个子群，而只是突出若干方面。与梅耶和波尔齐希的书一样，它在不少方面也已过时。

从印欧语言学的角度来看，林奇团队的成果（例如 Ringe, Warnow & Taylor 2002; Nakhleh, Ringe & Warnow 2005）是最新的。它在识别显著共享创新这一点上部分地立足于传统方法论，此外还纳入了共享的基本词汇项。与传统印欧语言学不同的是，林奇团队使用计算方法，基于加权算法生成最优谱系树。由于林奇团队的工作以论文和章节而非专著形式发表，它并未对各个子群所提供的证据展开大量定性讨论。本书的目标之一便是促进这类讨论。

也许值得追问：为什么印欧语系谱系树的结构会引起如此大的兴趣？对专家而言，必须对谱系树的分支结构有所了解，才能恰当地构拟印欧原始语及其向有文献记载的印欧诸语言的发展。重构的原始印欧语的一切语言内部方面——音系、屈折与派生形态、句法、词汇——都取决于各个子群之间的关系。任何语言特征——比如说音位 \*b、增音（augment）或表示“车轮”的词——都必须放在谱系树的光照下来看待（Olander 2018）。如果该特征不能构拟到原始印欧语本身，那么它可能在原始语中存在，也可能不存在；但在评价每个特征时，应当把系统发育信息与系统性和类型学的考量以及内部构拟的证据一并纳入。

印欧研究的其他方面也与纯语言学证据密切相关。例如，如前所述，分支结构很可能与早期印欧语变体的地理扩散有关；而某一语言子群的原始语中是否存在诸如“车轮”之类概念的术语，对于确定该原始语的地理与年代位置至关重要。因此，在将印欧原始语以及印欧诸语言的史前扩散与考古记录（包括印欧家园的认定）相互关联时，谱系树的分支结构起着决定性作用。由于这一问题具有远远超出专家圈子之外的吸引力，谱系树的分支结构不仅在印欧学领域意义重大，在更广泛的读者中也影响深远。

#fig("1.1", [“新传统”模型], fig-1-1())

以下图示展示了近期出版物中关于印欧语系的若干模型（节点名称依据 Olander 2019a 的建议）。首先，尽管很少被明确表述，印欧学中大量工作背后所依据的树是“新传统模型”（neo-traditional model）：安纳托利亚语群最先分离，而其余各子群之间的关系则未加确定，实际上使非安纳托利亚部分成为一个非层级的下位树；见图 1.1。

#fig("1.2", [二叉树模型（林奇团队）], fig-1-2())

林奇团队假设了一种截然不同的结构。该树是二歧分支的，各子群陆续分出；见图 1.2（依据 Nakhleh, Ringe & Warnow 2005: 397，树 5A）。阿尔巴尼亚语在这棵树中的位置不确定。

#fig("1.3", [二叉树模型（格雷团队；Chang et al. 2015）], fig-1-3())

格雷团队同样采用一棵二叉树，但除最初的分支之外，其余部分与前树不同（Bouckaert et al. 2012；修订树见 Bouckaert et al. 2013）；见图 1.3。Chang et al. 2015 中也是同一棵树。

#h2[1.2　术语]

如果作者们用相同的术语指称不同的现象，误解便容易产生，尤其是在跨学科的时候。因此，我想较为详细地探讨一个在历史语言学中反复成为讨论话题、却仍引起许多混乱的术语，即“原始语”（proto-language）——这是系统发育语言学和语言家园讨论中的一个核心概念。大多数学者会同意，该术语指的是一组相关语言的最后共同祖先（参见 Olander 2019b: 10–12 的讨论），但由于“最后共同祖先”对不同作者意味着不同的东西，对其实际内涵往往少有真正的共识。

在基于同源词数据库的著作（包括贝叶斯研究）中，我还没有见过对原始语概念的明确定义。然而，只要两个或更多语言变体的基本词汇表中的所有项目都是同源的，这些变体就仍被视为同一种语言。据此我推测，只要词汇表中没有任何词在某个变体中被另一个词取代，原始语就不会瓦解。这种机制可能导致不理想的结果。为说明问题，不妨举一个夸张的假想例子：假设有两个相关的语言变体，所有基本词都同源，但除此之外二者的词汇重合极少。而且，这两个变体在音系和形态上已显著分化；例如，一个变体用 [o] 和 [ʃəvø] 表示“水”和“毛发”，而另一个变体中的同源词却是 [ˈakkwa] 和 [kaˈpelli]。前者的名词与动词屈折系统非常简单，后者则拥有格众多的名词系统和包含多种时态、体与式的精细动词系统。在只考虑基本词汇的框架中，这两个变体仍会被视为一个统一的实体。

相比之下，在传统历史语言学中，原始语通常指某一语言在任何不只影响部分女儿语言的首次语言变化（不仅限于基本词汇中的变化）之前的状态（参见 Eichner 1988: 11–20; Olander 2015: 18–21 及其参考文献）。按此定义，原始语是一个没有方言或其他变体的统一实体。显然，这一略微理想化的定义只指称一种语言变体，并不对应通常包含若干变体的“真实”语言。然而，该定义是明确无歧义的；而且关键在于，原始语是将比较方法应用于一组相关语言的结果，从历史语言学的角度看非常合理。

同样从传统历史语言学的角度出发，我们可能还需要指称一组已经彼此分化、但彼此仍足够接近以产生相同或几乎相同创新的相关语言变体。有些作者可能把这也视为一种原始语，但我更愿意把该术语保留给上述概念，而用“共同语”（common language）来指称后一概念（一般术语参见 Olander 2015: 18–21，其应用于斯拉夫语见 29–31）。按这些定义，原始印欧语（Proto-Indo-European）是任何语言变体发生首次语言变化之前的阶段，而共同印欧语（Common Indo-European）则指一组已经分化、但在语言上仍足够接近以进行共同创新的印欧语变体。

就绝对年代而言，语言共同体中任何（可由比较方法检测到的）语言变化发生之前的那个阶段，在逻辑上先于——通常早出相当长一段时间——既能够进行共同创新的最后阶段，也先于基本词汇表中某个词项被替换之前的阶段。因此，定义原始语（“最后共同祖先”）的表面相似方式，若作不同理解，可能导致大相径庭的结果。考虑到这一术语歧义可能多么重大，它在文献中却极少被讨论，这相当令人惊讶。

由于对大多数作者而言，原始语的家园就是某一原始语被使用的时空位置（参见 Eichner 1988: 20–1; Olander 2019b: 10–12），精确理解“原始语”所指为何，在语言家园讨论中处于核心地位。如果对原始语的不同定义最终识别出的语言阶段相隔数百年甚至数千年，那么对这些阶段何时何地被使用存在分歧就毫不奇怪了。在我看来，关于印欧家园时间与地点的一些分歧，很可能直接由这一术语混乱造成。我还想补充的是，就实际用途而言，语言家园应当指共同语（而非原始语）被使用的时空位置（按上文刚讨论的词义）。

在原始语讨论中，另一个可能有用的术语是“副原始语”（para-proto-language），指与某一原始语同时使用的相关语言变体。例如，我们用比较方法构拟的原始印欧语，只是当时同时使用的若干变体之一；这些变体可以称为“副原始印欧语”（Para-Proto-Indo-European）。虽然我们对这些后来被其他语言变体取代的副语言知之不多，但它们早先的存在可能通过一些迹象显示出来，例如某些看似从原始印欧语继承、但实际上可能借自副原始印欧语变体的词中的音系不规则现象。

如果我们接受安纳托利亚语、或许还有吐火罗语是最先分离的两个子群（见下一节），那么在原始印欧语层面之下、各个子群的原始语层面之上，必然存在过若干中间原始语——例如非安纳托利亚诸子群的原始语、非安纳托利亚且非吐火罗诸子群的原始语，以及意大利语与凯尔特语的原始语、希腊语与亚美尼亚语的原始语。Olander 2019a 已强调过指称这些中间原始语的必要性（另参见 Ringe, Warnow & Taylor 2002: 109 对谱系树包括内部节点之解释的审慎考量；但请比较 Garrett 1999: 147 的挑衅性论断：“中间节点……之所以无名，恰恰是因为我们不需要指称它们”）。本章各图采用了 Olander 2019a 阐述的术语原则。

必须承认，这些中间原始语并不是通过相对于它们所不包含的子群具有“残余”性质来定义的。恰恰相反，它们之所以被设立，正是因为从它们繁衍出的子群表现出共享创新，而其余子群则没有（参见 Ross 1997: 222）。如果某个假定的中间原始语无法证明存在共享创新，那么该原始语在模型中便缺乏依据。

#h2[1.3　本书的内容与结构]

本书共十五章。前四章概述本书的背景并讨论方法论问题。它们还从不同视角探讨本书“不是什么”这一问题，讨论近期语言系统发育学的计算方法及其为何存在问题。

在本导论章中，作者勾勒了本书的背景与动机，并讨论了若干与语言构拟和语言系统发育学相关的术语问题。本章还概述其余各章的内容，并讨论它们所提出的一些展望。

第 2 章“语言分组的方法论”（詹姆斯·克拉克森）回顾了学者们过去两百年间如何讨论印欧语系的系统发育，并阐述了当前与未来研究者所面临的方法论抉择。自十九世纪晚期以来，人们普遍同意：支持 A 与 B 构成一个子群的最佳证据，是 A 和 B 中都发生了非平凡的共享语言创新，而 C 中没有。然而，何谓“非平凡”、如何识别因语言接触而产生的共享创新、构建一个子群需要多少项创新，以及分裂是否必然是二歧的，这些问题至今仍有争论。本章对这些争论作了进一步阐释与探讨。

第 3 章“语言年代与分组的计算方法”（达留什·皮沃瓦奇克）概述计算机辅助的语言分组方法，指出各种方法的优点与缺陷，并评价应用这些方法所取得的成果。由于两种语言中完全相同的一组变化按相同顺序发生，可能是共同发展的标志，从而也是子群的标志，本章特别关注用计算模拟音变的潜力。这一方法通过取自被认为密切相关的不同子群的材料加以说明，从最显而易见的（印度—伊朗语）到不那么明显的（波罗的—斯拉夫语），乃至有争议的（意大利—凯尔特语、希腊—亚美尼亚语）。

第 4 章“从计算支序学中能学到（与学不到）什么”（唐·林奇）考察了计算语言系统发育学方法的优势与局限。本章讨论了支序数据集的庞大规模（只能借助计算方法处理）、词汇数据相对不可靠，以及音系与屈折数据必须结合使用以构建并定根支序树的方式。本章还思考了如何处理仅部分呈树状分化的语群。最后，本章从多个角度批评了近期若干引人注目的支序分析，揭示了轻率使用支序工具的更多陷阱。其结论仅是适度乐观的，但作者认为这是现实的。

其余十一章分别讨论印欧语系的主要子群之一：安纳托利亚语族、吐火罗语族、意大利语族、凯尔特语族、日耳曼语族、希腊语族、亚美尼亚语族、阿尔巴尼亚语族、印度—伊朗语族和波罗的—斯拉夫语族，外加假定的意大利—凯尔特语子群。文献残缺的子群如弗里吉亚语和梅萨比语不单独设章，但它们的谱系树位置会结合主要子群加以讨论。各章结构相似：每一子群连同其文献记载、地理分布等一起介绍，继而讨论该子群的证据、其内部划分、与其他子群的关系，以及该子群在印欧语系整体谱系树中的位置。由于各子群在上述各项参数上差异很大，各章在系统发育描述的侧重点上也各不相同。例如，意大利语族在其最早文献记载时比亚美尼亚语更为多样，因此讨论意大利语族内部结构的章节（第 8.3 节）比亚美尼亚语的相应章节（第 12.3 节）更为详尽。

第 5 章（阿尔温·克卢克霍斯特）介绍安纳托利亚诸语言及其若干突出的语言特征，讨论这些特征是古存还是创新，只有后者才能指示安纳托利亚语群的存在。随后本章分析安纳托利亚诸语言的内部划分，主张设立一个赫梯语子群，以及一个由吕底亚语、帕拉语和卢维语诸语言组成的子群。在回顾所谓安纳托利亚语的“西部”亲缘关系之后，本章讨论了过去数十年间印欧系统发育学中最突出的问题之一：安纳托利亚语群是否为最先从其余印欧语言中分离出来的子群。结论是，安纳托利亚语确实是该语系中的离群支，而且安纳托利亚语与其余语言的分裂间隔相当可观。

第 6 章（米夏埃尔·佩罗）介绍两种关系密切的语言——吐火罗语 A 和吐火罗语 B。本章讨论界定吐火罗语子群的最重要共享创新，继而分析其与其他子群（尤其是安纳托利亚语）的谱系关系。本章还评估吐火罗语在印欧语系谱系树中的位置——人们常认为吐火罗语是第二个分出的子群——并回顾支持与反对这一假说的论据。结论是，该问题仍未定论，部分原因在于原始印欧语动词系统的整体结构尚不确定，从而难以在后代语言（包括吐火罗语）中区分创新与古存。

第 7 章（迈克尔·韦斯）包含两个主要小节。第一小节讨论意大利—凯尔特语子群在印欧语系中是否真实存在，结论是有足够证据假定一个真实但短暂的子群。第二小节分析意大利—凯尔特语在谱系树中的整体位置。

第 8 章（亦为迈克尔·韦斯撰）介绍意大利语族。该子群的真实性有时受到质疑，但似乎得到相当数量共享创新的支持。本章讨论意大利语族的内部划分：拉丁语与法利斯克语构成一个子群，奥斯坎语与翁布里亚语构成另一个子群，威尼托语的位置不明。本章还讨论意大利语族与其他子群（凯尔特语除外，见前章）的关系。

第 9 章（安德斯·里夏特·约根森）首先介绍凯尔特诸语言，并讨论支持凯尔特语子群的论据（多为音系性质）。凯尔特语族的内部划分仍有争议：盖尔语支与不列颠语支的存在毫无争议，但不列颠语支究竟是与高卢语、与盖尔语支，还是与二者都不构成子群，尚不确定。本章讨论凯尔特语与日耳曼语及其他子群（意大利语除外，见前章）的关系。

第 10 章（比亚内·西梅尔克耶尔·桑高·汉森与胡斯·扬·克罗宁）介绍日耳曼诸语言，列举界定该子群的最显著特征。本章讨论东、西、北日耳曼语之间的关系，结论是后两者彼此之间的关系比它们与前者更为密切。似乎与日耳曼语关系最密切的子群是意大利语族、凯尔特语族和波罗的—斯拉夫语族，尽管在谱系树中它们中没有一个与日耳曼语构成真正的子群。日耳曼语尽管在许多方面具有创新性，却也保留某些古老特征，暗示它可能是最早从核心语群中分离出来的子群之一。

第 11 章（吕西安·范贝克）介绍希腊语子群，依据见于所有希腊语变体的若干创新论证其真实性。本章讨论希腊语内部划分这一复杂问题，以及希腊语与马其顿语、弗里吉亚语和亚美尼亚语的关系，结论是：马其顿语可能可以归为一种希腊语方言，而弗里吉亚语与希腊语构成一个子群。亚美尼亚语与希腊语的关系并不像人们常主张的那样密切（参见第 12 章）。本章还讨论希腊—弗里吉亚语在谱系树中的位置，尤其是与印度—伊朗语的关系。

第 12 章（比尔吉特·阿内特·奥尔森与拉斯穆斯·托尔瑟）考察亚美尼亚语，列举构成亚美尼亚语子群真实性证据的创新。随后分析亚美尼亚语与印欧语系其他子群（首先是希腊语，也包括弗里吉亚语和阿尔巴尼亚语）的关系，主张亚美尼亚语与这三个子群共同构成一个更高一级的子群“巴尔干语群”（Balkanic）。在巴尔干语群内部，希腊语与弗里吉亚语关系最为密切，二者与亚美尼亚语共同构成一个更大的子群；亚美尼亚语与阿尔巴尼亚语在巴尔干语群内部则没有共享任何排他性创新。

第 13 章（亚当·希勒斯特德与布莱恩·D. 约瑟夫）概述阿尔巴尼亚语。本章简要讨论使阿尔巴尼亚语成为独立子群的特征，介绍阿尔巴尼亚语的方言划分，继而分析阿尔巴尼亚语与其他子群的关系。特别关注阿尔巴尼亚语与希腊语的关系，二者被视为在一个同亚美尼亚语和弗里吉亚语一起构成的巴尔干语群内部组成一个子群。

第 14 章（马丁·约阿希姆·屈梅尔）介绍印度—伊朗语子群，讨论印度语与伊朗语之间的关系，并评估努里斯坦语位置这一难题。本章分析印度—伊朗语在印欧语系谱系树中的位置，主张它可能分离得相对较早，并曾与若干其他子群保持接触。

第 15 章（泰门·普龙克）涵盖波罗的语与斯拉夫语。本章分析这两个语群之间备受争议的关系，结论是它们确实共同构成一个子群。本章讨论波罗的—斯拉夫语的内部结构问题，尤其是古普鲁士语在东亚波罗的语与斯拉夫语之间的位置，并分析波罗的—斯拉夫语与日耳曼语及印度—伊朗语的关系，主张波罗的—斯拉夫语并不与这些或其他子群构成更高一级的子群。

#h2[1.4　结论与展望]

从前一节的概述应当再清楚不过：本书并未解决与印欧语系高阶系统发育有关的全部问题。恰恰相反，它在许多方面提出的问题比回答的还多。同时，本书也凸显了不仅要更细致地考察各子群之间个别可能共享的创新、还要拉远视角审视整个语系，以及方法论考量是何等重要。后一问题正是 Clackson（第 2 章）、Piwowarczyk（第 3 章）和 Ringe（第 4 章）各章的主题，他们从不同方法论侧面考察了语言系统发育学。

除波罗的—斯拉夫语（以及程度较轻的意大利语族）之外，主要子群的现实性几乎从未受到质疑；少数例外在学术界也未获得多少支持（例如 Garrett 2006 对希腊语作为子群所表达的怀疑；另参见 Tremblay 2005: 687 把伊朗语描述为语言联盟）。在本书中，波罗的语与斯拉夫语之间的相似之处被认为极其显著，因此合在一章中处理（第 15 章，普龙克）。同样，意大利语族诸语言表现出足够多的共同创新，因此也被视为印欧语系的一个真实子群（第 8 章，韦斯）。肯定程度低得多的是由意大利语族与凯尔特语族组成的语群；在本书中，这两个子群之间的关系被认为足以重要到值得专设一章讨论意大利—凯尔特语（第 7 章，韦斯），尽管意大利语族和凯尔特语族也各有专章（分别见第 8 章韦斯、第 9 章约根森）。

认为印度语与伊朗语虽然明显是彼此独立的子群、却共同构成一个子群的观点未受挑战，尽管努里斯坦语在印度—伊朗语内部的位置仍有争议，且关于印度—伊朗语在整体谱系树中的位置也没有一致意见（第 14 章，屈梅尔）。

然而，论及更高一级的分组，情况就远不那么直截了当。贯穿全书的一个反复出现的主题是：除了安纳托利亚语之外，大多数个别子群都很难在整体谱系树中定位。安纳托利亚语早期分离的观点近几十年来已获得广泛认同，并在本书中得到克卢克霍斯特（第 5 章）的进一步支持。吐火罗语常被视为第二个分出的子群，但其位置无法确定，因为其余子群的共享创新难以判定，正如佩罗（第 6 章）所论。

韦斯（第 7 章）讨论了意大利—凯尔特语可能相对较早从树上分出（也许在吐火罗语之后）的想法。日耳曼语显示出与波罗的—斯拉夫语及意大利语族最明显的亲缘关系，但在整体树中难以定位，正如汉森与克罗宁（第 10 章）所论。“巴尔干”诸语言——希腊语（第 11 章）、亚美尼亚语（第 12 章）、阿尔巴尼亚语（第 13 章）以及文献残缺的语言如弗里吉亚语和梅萨比语——之间的相互关系，本书各章作者的评估各不相同。虽然三章都认为希腊语与弗里吉亚语构成一个系统发育单位，但希腊—亚美尼亚语子群的假说在范贝克（第 11 章）那里得到负面评价，而奥尔森与托尔瑟（第 12 章）则持肯定态度。希勒斯特德与约瑟夫（第 13 章）采取第三种立场，主张希腊语与以难处理著称的阿尔巴尼亚语构成一个子群。有趣的是，文献中偶有讨论的由印度—伊朗语与波罗的—斯拉夫语构成的子群（Søborg 2020: 52；参见 Ringe, Warnow & Taylor 2002: 103–4）所依据的证据，被屈梅尔（第 14 章）和普龙克（第 15 章）都认为不足。

即使对十五年前印欧语言系统发育学也曾提出的许多问题没有决定性答案，这些不同的结论——与其说表明印欧语系谱系树建模努力的失败——反倒有助于更丰富地描绘印欧原始语的瓦解过程。当证据并非确凿时，对不同证据给予不同权重自然会导致不同结论。有趣的是，各章得出的不同结论似乎很少取决于原始印欧语构拟及其向各女儿语言发展的分歧，尽管人们本可能预期这类分歧会起重要作用。

本书从印欧语系十个主要子群各自的角度考察印欧语系。虽然对子群逐一进行系统评估是更好理解印欧语系谱系树内部结构不可或缺的第一步，但同样清楚的是，需要对印欧语系谱系树整体进行系统重估。这一工作应当完全通过传统方法论（力图识别与评价显著共享创新）来完成，还是计算方法（能够处理更大数据集）也能贡献真正有价值的东西，仍是一个悬而未决的问题。

如果我们能够对印欧语系的高阶分组获得相对可靠的图景，谱系树就可能成为解决印欧语构拟问题的重要工具。任何构拟都应当在谱系树的光照下评价；由若干子群共同提示的构拟，只有在与该语系中的离群支相容时，才真正适用于原始印欧语本身（见 Ringe 1998; Olander 2018）。若不理解印欧语系谱系树的结构，也很难追踪印欧诸语言在欧洲和西亚的史前扩散。

#h2[1.5　体例说明]

我努力统一各章对有文献记载形式与构拟形式的记音，同时不把自己的观点强加给作者。例如，在原始印欧语构拟中，以纯约定俗成的 \*k̑ g̑ g̑ʰ 和 \*i̯ u̯ 取代了 \*ḱ ǵ ǵʰ 和 \*y w。然而，当记音差异源于对构拟形式的不同理解时，我保留了作者的偏好。因此，我没有统一例如喉音着色（如 pf.1sg. \*u̯ói̯d-h2a vs. \*u̯ói̯d-h2e “我知道”）、响音元音化（\*u̯ĺ̥kʷo- vs. \*u̯ĺkʷo- 阳性“狼”）、原始印欧语喉音的记法（\*h1 h2 h3 vs. 第 14 章中的 \*h、\*χ、\*ʁ）、舌根音（\*k g vs. 第 14 章中的 \*q ɢ），或个别语素的构拟（如 \*h2óu̯i- vs. \*h3éu̯i- “绵羊”）在各章之间的差异。我也保留了用 \*ḱ ǵ ǵʰ 表示 \*k̑ g̑ g̑ʰ、用 \*j w 表示 \*i̯ u̯ 的写法。尽管这意味着各章记音可能略有不同，但我相信注意到差异的读者也会理解其存在理由而不致困惑。

还需说明的是，印欧语系各重构阶段的术语并不统一。例如，该语系的构拟祖先，有些作者称为“原始印欧语”（Proto-Indo-European），另一些作者则偏好“原始印欧—安纳托利亚语”（Proto-Indo-Anatolian）。各位作者自己的术语均予保留。关于描述印欧语系谱系树各节点术语的讨论，参见 Olander 2019b。

#refhead()
#set text(size: 9.4pt)
#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#ref-entry[Birnbaum, Henrik & Jaan Puhvel (eds.). 1966. _Ancient Indo-European Dialects_. Berkeley: University of California Press.]
#ref-entry[Bouckaert, Remco, et al. 2012. Mapping the origins and expansion of the Indo-European language family. _Science_ 337. 957–60.]
#ref-entry[Bouckaert, Remco, et al. 2013. Corrections and clarifications. _Science_ 342. 1446.]
#ref-entry[Chang, Will, Chundra Cathcart, David Hall & Andrew Garrett. 2015. Ancestry-constrained phylogenetic analysis supports the Indo-European steppe hypothesis. _Language_ 91. 194–244.]
#ref-entry[Clackson, James. 2015. Subgrouping in the Sabellian branch of Indo-European. _Transactions of the Philological Society_ 113. 4–37.]
#ref-entry[Eichner, Heiner. 1988. Sprachwandel und Rekonstruktion: Prinzipielles zur indogermanistischen Rekonstruktion. In Christian Zinko (ed.), _Akten der 13. Österreichischen Linguistentagung, Graz 25.–27. Oktober 1985_, 10–40. Graz: Leykam.]
#ref-entry[Garrett, Andrew. 1999. A new model of Indo-European subgrouping and dispersal. In Steve S. Chang, Lily Liaw & Josef Ruppenhofer (eds.), _Proceedings of the Twenty-Fifth Annual Meeting of the Berkeley Linguistics Society, February 12–15_, 146–56. Berkeley, CA: Berkeley Linguistics Society.]
#ref-entry[Garrett, Andrew. 2006. Convergence in the formation of Indo-European subgroups: Phylogeny and chronology. In Peter Forster & Colin Renfrew (eds.), _Phylogenetic Methods and the Prehistory of Languages_, 139–51. Cambridge: McDonald Institute for Archaeological Research.]
#ref-entry[Gray, Russell D. & Quentin D. Atkinson. 2003. Language-tree divergence times support the Anatolian theory of Indo-European origin. _Nature_ 426. 435–9.]
#ref-entry[Greenhill, Simon J., Paul Heggarty & Russell D. Gray. 2021. Bayesian phylolinguistics. In Richard D. Janda, Brian D. Joseph & Barbara S. Vance (eds.), _The Handbook of Historical Linguistics_. Vol. 2, 226–53. Hoboken, NJ: John Wiley & Sons.]
#ref-entry[Kloekhorst, Alwin. 2008. _Etymological Dictionary of the Hittite Inherited Lexicon_. Leiden: Brill.]
#ref-entry[Kloekhorst, Alwin & Tijmen Pronk (eds.). 2019. _The Precursors of Proto-Indo-European: The Indo-Anatolian and Indo-Uralic Hypotheses_. Leiden: Brill.]
#ref-entry[Meillet, Antoine. 1908. _Les dialectes indo-européens_. Nouveau tirage, 1922. Paris: Honoré Champion.]
#ref-entry[Melchert, H. Craig. In press. The position of Anatolian. In _Handbook of Indo-European Studies_. Oxford: Oxford University Press.]
#ref-entry[Nakhleh, Luay, Don Ringe & Tandy Warnow. 2005. Perfect phylogenetic networks: A new methodology for reconstructing the evolutionary history of natural languages. _Language_ 81. 382–420.]
#ref-entry[Oettinger, Norbert. 2014. Die Indo-Hittite-Hypothese aus heutiger Sicht. _Münchener Studien zur Sprachwissenschaft_ 67. 149–76.]
#ref-entry[Olander, Thomas. 2015. _Proto-Slavic Inflectional Morphology: A Comparative Handbook_. Leiden: Brill.]
#ref-entry[Olander, Thomas. 2018. Connecting the dots: The Indo-European family tree as a heuristic device. In David Goldstein, Stephanie Jamison & Brent Vine (eds.), _Proceedings of the 29th UCLA Indo-European Conference_, 181–202. Bremen: Hempen.]
#ref-entry[Olander, Thomas. 2019a. Indo-European cladistic nomenclature. _Indogermanische Forschungen_ 124. 231–44.]
#ref-entry[Olander, Thomas. 2019b. The Indo-European homeland: Introducing the problem. In Birgit Anette Olsen, Thomas Olander & Kristian Kristiansen (eds.), _Tracing the Indo-Europeans: New Evidence from Archaeology and Historical Linguistics_, 7–34. Oxford: Oxbow.]
#ref-entry[Porzig, Walter. 1954. _Die Gliederung des indogermanischen Sprachgebiets_. Heidelberg: Winter.]
#ref-entry[Ringe, Don. 1998. Some consequences of a new proposal for subgrouping the IE family. In Benjamin K. Bergen, Madelaine C. Plauché & Ashlee C. Bailey (eds.), _Proceedings of the Twenty-Fourth Annual Meeting of the Berkeley Linguistics Society, February 14–16, 1998. Special Session on Indo-European Subgrouping and Internal Relations_, 32–46. Berkeley, CA: Berkeley Linguistics Society.]
#ref-entry[Ringe, Don, Tandy Warnow & Ann Taylor. 2002. Indo-European and computational cladistics. _Transactions of the Philological Society_ 100. 59–129.]
#ref-entry[Ross, Malcolm. 1997. Social networks and kinds of speech-community event. In Roger Blench & Matthew Spriggs (eds.), _Archaeology and Language_. Vol. 1. _Theoretical and Methodological Orientations_, 209–61. London: Routledge.]
#ref-entry[Schleicher, August. 1853. Die ersten Spaltungen des indogermanischen Urvolkes. _Allgemeine Monatsschrift für Wissenschaft und Literatur_ 3. 786–7.]
#ref-entry[Schleicher, August. 1861. _Compendium der vergleichenden Grammatik der indogermanischen Sprachen_. Vol. 1. _Kurzer Abriss einer Laut- und Formenlehre der indogermanischen Ursprache_ [...]. Weimar: Böhlau.]
#ref-entry[Søborg, Tobias Mosbæk. 2020. _Sigmatic Verbal Formations in Anatolian and Indo-European: A Cladistic Study_. PhD thesis, University of Copenhagen.]
#ref-entry[Tremblay, Xavier. 2005. Grammaire comparée et grammaire historique: Quelle réalité est reconstruite par la grammaire comparée? In Gérard Fussman et al. (eds.), _Āryas, Aryens et Iraniens en Asie Centrale_, 21–195. Paris: Collège de France.]
