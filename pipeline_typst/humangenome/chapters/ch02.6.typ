#import "../template.typ": *
#import "../figures.typ": *

#chapter("2.6", [自然选择 II：正选择与适应], en: "Natural selection: II. Positive selection and adaptation")
#lead[上一章介绍了适合度与选择的基本模型，以及纯化选择的作用。这里更详细地探讨正选择，并以人类中的关键例子说明。]

#sec([正选择与适应])

现在我们来到可以说最有趣、并且——正如我们下一章将讨论的——最具争议的选择形式：有利于有利表型和等位基因的正选择。

#fig("2.94", image("../figures/fig2.94.png", width: 52%), [1929 年阿拉斯加诺阿塔克因纽特海豹猎人。过去 7 万年中，人类成功殖民了各种不同生态系统，包括北极地区、沙漠和热带雨林。], source: "Edward Curtis，1929，公有领域")

正选择是进化变化的核心组织力。它驱动群体适应其环境，并在更长进化时间尺度上驱动所有层级新形式和新功能的进化：例如多细胞真核生物和动物的出现；鱼类到两栖类的过渡使脊椎动物得以登上陆地；灵长类、猿类和人类的进化。

人类谱系的关键进化变化包括向双足行走的过渡；更大的脑；体型和体形、肌肉、体毛等的变化；增强的语言能力和高度复杂的社会结构。所有这些变化都由遗传编码，并且大概至少部分由正选择驱动。此外，我们现在有许多例子已经阐明这些遗传转变的某些方面，尽管仍有更多要学习。

在更近期的人类进化中，过去约 7 万年里人类散布全球，居住几乎世界上所有陆地和生态系统。史前人类成功殖民了广泛的环境：极寒冷和冰雪环境，或极热和潮湿环境；西藏、安第斯、东非及其他地方的高海拔；热带雨林；沙漠。人类以广泛食物为生，并遭遇多样传染性病原体。所有这些因素必定对人类群体施加了强选择压力，驱动遗传适应——以及文化适应如衣物、狩猎和农业的创新#footnote[Lewis and Clark 探险队的 William Clark 惊叹于当地曼丹人（今北达科他州）在极寒中生存的能力：“今天早上一个 13 岁男孩来到堡垒，脚冻僵了，整夜待在外面没有火，除了一件小山羊皮袍、鹿皮绑腿和一双野牛皮莫卡辛鞋外没有其他遮盖——水银柱在冰点以下 72 度——其他几个人整夜待在外面毫发无损，这男孩只丢了脚趾……那些人被证明能忍受比我想象中人类能忍受的更多寒冷。”——1805 年 1 月 10 日。见《Lewis and Clark 探险队日志》。]。

遗传适应主要通过两类一般过程进行：*选择性清除*（selective sweep）和*多基因适应*（polygenic adaptation）。在选择性清除中，选择驱动一个强有利等位基因在群体中从低频到高频。相反，多基因适应由分布在许多基因座的小等位基因频率偏移驱动，与复杂性状最相关。实践中这两个模型是连续谱上的两端，适应常常通过两种过程的混合进行。

这里我们描述两类适应的特征，以及第三个模型——平衡选择（balancing selection），它能驱动短期方向选择和长期稳定多态性。

#sec([基因组数据中清除的印记])

上一章已涵盖正选择基本模型。但实践中如何在数据中发现正选择信号？

这里关键洞见是：强正选择驱动非常快速的等位基因频率变化，这对在中性遗传漂变随机效应下漫游的中性等位基因极不可能。下一张图用模拟数据说明：

#fig("2.95", image("../figures/fig2.95.png", width: 70%), [受青睐等位基因相比中性的快速等位基因频率增加。模拟比较：$s = 1%$ 的受青睐等位基因从新突变开始，对比常见中性等位基因。1000 个受青睐等位基因各从时间 0 频率 $1\/(2N)$ 开始，对比 20 个从中性频率 0.3 开始的等位基因。只有约 1% 的受青睐等位基因扩散到固定；其余在 $y = 0$ 线上。群体大小 $N = 10\,000$。])

如你所见，中性等位基因漫无目的地漂变，而受青睐等位基因冲向固定#footnote[强选择等位基因的平均固定时间为 $4 ln(2N)\/s$，而中性等位基因是 $4N$；参见 Coop G. *Population and Quantitative Genetics*（2020）式 10.30；模拟见 Teshima KM, Coop G, Przeworski M. *Genome Research*. 2006;16(6):702-12。]。

关键的是，这种非常快速的等位基因频率变化以可预测方式扭曲大区域内遗传变异模式。随着受选择变异迅速在群体中扩散，它把一条单倍型一起拖到高频率。这意味着同一单倍型上附近的中性变异也被拖到高频率，这一过程称为*遗传搭便车*（genetic hitchhiking）#footnote[这个术语出自经典论文 Maynard Smith J, Haigh J. The hitch-hiking effect of a favourable gene. *Genetics Research*. 1974;23(1):23-35。]：

#fig("2.96", image("../figures/fig2.96.png", width: 90%), [清除减少连锁区域内的变异。当新受青睐突变在群体中扩散时，频率增加非常快，并拖拽一条长单倍型一起到高频率。红色表示受青睐突变发生的单倍型及其后代；在某种程度上它被重组（黑色片段）削减。我们不能直接观察红黑着色，但可以从单倍型结构推断。])

清除进行期间，受青睐等位基因位于一条长且几乎相同的单倍型上。这与携带祖先等位基因的相对正常单倍型形成鲜明对比#footnote[Sabeti PC, et al. Detecting recent positive selection in the human genome from haplotype structure. *Nature*. 2002;419(6909):832-7；Voight BF, et al. A map of recent positive selection in the human genome. *PLoS Biology*. 2006;4(3):e72。]。接着，当清除完成时，它基本上抹去其周围窗口内的变异，除了清除期间产生的稀有变异。

受影响区域的大小取决于清除速度与局部重组率。非常快的清除（大 $s$）携带大单倍型，原因很简单：重组没有时间把它削减太多；类似地，在低重组率区域清除区域也会更大。作为距受选择位点距离 $x$ 的函数的杂合度降低可近似为 $1 - e^(-tau r x)$，其中 $tau = 2 log(2N)\/s$，$r$ 是局部重组率#footnote[该近似假设最近完成的强清除；推导见 Coop（2020）第 13 章；Stephan W, Wiehe THE, Lenz MW. The effect of strongly selected substitutions on neutral polymorphism: analytical results based on diffusion theory. *Theoretical Population Biology*. 1992;41(2):237-54。]。注意被清除区域大小取决于比率 $r\/s$：

#fig("2.97", image("../figures/fig2.97.png", width: 88%), [由于搭便车，清除位点周围遗传多样性降低。图中显示假设位置 0 处最近完成清除时，相对于中性位点平均杂合度的期望降低。受影响区域大小取决于 $s$ 和局部重组率。参数：左图 $r = 0.5 times 10^(-8)$/bp，右图 $2 times 10^(-8)$/bp；$N = 10\,000$。图受 Coop（2020）图 13.5 启发。])

从这一关于清除如何影响变异模式的直觉出发，已有大量工作研究用遗传数据检测选择性清除的方法#footnote[综述见 Nielsen R, et al. Recent and ongoing selection in the human genome. *Nature Reviews Genetics*. 2007;8(11):857-68。]。简言之，这些方法利用数据中的各种特征检测正选择：

#blist([
  候选受选择等位基因周围具有低遗传变异的长单倍型；这与受选择位点携带祖先等位基因的单倍型上的典型变异模式形成对比（进行中的清除）；
], [
  最近固定位点周围基因组区域遗传多样性低（最近完成的清除）；
], [
  区域内大多数变异年轻且处于低频率（最近完成的清除）；
], [
  在发生清除的群体与对照群体之间，或古 DNA 时间序列数据中，受选择位点及可能附近位点处大的等位基因频率差异（进行中或完成的清除）。
])

我们用几个近期人类选择的例子说明这些原理，突出一些关键选择压力以及遗传数据中的信号。

#sec([饮食导致的选择压力])

饮食是近期人类进化中选择的主要驱动力。随着人类散布全球居住几乎所有可能生态系统，他们被迫学会靠广泛不同食物生存。农业转型自过去 5000–10 000 年在世界许多地方开始，进一步驱动食物巨大转变。已有几个可能与饮食相关的候选选择信号，包括参与脂肪酸代谢的 *FADS* 基因座#footnote[关于 FADS 基因座与饮食适应，见 Mathias RA, et al. *Nature Communications*. 2012；以及 Ye K, et al. *Molecular Biology and Evolution*. 2017。]，以及参与淀粉消化的 *Amylase1*#footnote[Perry GH, et al. *Nature Genetics*. 2007;39(10):1256-60；第 1.3 章。]。

#fig("2.98", image("../figures/fig2.98.png", width: 48%), [马赛牧人与牛群。乳糖酶基因座一直是马赛人和其他东非农牧群体的选择靶标。], source: "Nicor，CC BY 3.0")

最清晰的饮食相关信号在乳糖酶基因座。乳糖酶是负责消化牛奶中糖分乳糖的酶。大多数哺乳动物断奶后停止摄入奶（和乳糖），乳糖酶基因表达通常在成年期关闭。

已知最早的乳制品农业证据在安纳托利亚（今土耳其）新石器时代早期，约 9000 年前。乳制品农业随后在欧洲、印度和中东、东非等地变得重要。这反过来对早期人类终生消化牛奶提供了强选择压力。因此，几个导致乳糖酶基因终生表达的调控突变已在不同农牧群体中扩散到中等或高频率。这些调控突变常称为*乳糖酶持久性等位基因*（lactase persistence alleles），因为它们使乳糖酶终生持续存在。

乳糖酶最强的选择信号在欧洲发现。恰好现在有来自早期欧洲群体的广泛基因型数据，从骨骼收集#footnote[我们将在第 3.3 章涵盖古 DNA。]；这提供了难得机会，直接利用古 DNA 中等位基因频率追踪等位基因的选择性扩散。Iain Mathieson 的分析显示过去 5000 年乳糖酶等位基因的显著扩散，在欧洲部分地区现代频率超过 80%：

#fig("2.99", image("../figures/fig2.99.png", width: 86%), [欧洲乳糖酶变异等位基因频率增加（来自古 DNA）。地图指示每个时间段（BP = 距今年前）祖先等位基因（浅蓝）和衍生等位基因（深蓝）样本位置；以及每个时期衍生等位基因频率的空间平滑图（每面板旁红色色标）。], source: "Iain Mathieson 博客（2019），经作者许可使用")

回忆受青睐等位基因的扩散速率取决于其选择优势 $s$。用上图数据，Mathieson 估计中西欧乳糖酶持久性等位基因的 $s$ 为 2%–3%，与其他用现代数据单倍型模式的估计一致#footnote[Mathieson I, Mathieson S. FADS1 and the timing of human adaptation to agriculture. *Molecular Biology and Evolution*. 2018；以及 Mathieson I, et al. *Nature*. 2015;528(7583):499-501。]。这使乳糖酶持久性成为近期人类进化中最强受选择性状之一#footnote[另有乳糖酶持久性等位基因的综述：Gerbault P, et al. *Philosophical Transactions of the Royal Society B*. 2011;366(1566):863-77。]。

乳糖酶选择信号也在其他乳制品农业群体中发现。例如，东非约 6000 年前已实行乳制品农业，是若干东非群体的主要食物来源#footnote[关于东非乳制品农业与乳糖酶持久性，见 Tishkoff SA, et al. *Nature Genetics*. 2007;39(1):31-40。]。如下所示，乳糖酶基因座在坦桑尼亚显示强清除单倍型信号：衍生等位基因位于长共享单倍型上，与祖先单倍型上高得多的多样性形成鲜明对比#footnote[注意不同东非群体的乳糖酶持久性等位基因独立起源（如 G-14010、G-13915、G-13907），是趋同适应的教科书例子。]：

#fig("2.100", image("../figures/fig2.100.png", width: 82%), [坦桑尼亚群体中部分乳糖酶清除的信号。正在进行清除周围单倍型共享的可视化。可能受选择位点的衍生等位基因在图中中央以红色表示，祖先等位基因蓝色。x 轴表示区域内位置（Mb）；行是单倍型。共享颜色块表示从受选择位点向外延伸的共享单倍型。], source: "Sarah Tishkoff 等（2007）图 5，经许可使用")

非洲群体中的受选择变异与欧洲变异不同，表明它们由独立突变产生，而非通过迁徙携带进来。

#sec([色素沉着上的选择：SLC24A5])

人类进化中自然选择的另一个重要靶标是皮肤色素沉着以及头发和眼睛颜色。全球范围内，生活在赤道附近的群体（包括我们在非洲的祖先范围）倾向有更深色素沉着。高（和低）纬度群体倾向更浅色素沉着#footnote[关于人类色素沉着遗传学，见 Sulem P, et al. *Nature Genetics*. 2007;39(12):1443-52；以及 Jablonski NG, Chaplin G. *PNAS*. 2010;107(21):8962-7。]。

色素沉着变异似乎由强选择压力驱动#footnote[关于最近选择在色素沉着基因中的证据，见 Sabeti 等（2007）；Beleza S, et al. *PNAS*. 2013;110(5):1846-51。]。在阳光强烈地区，较深皮肤有利，因为它抵抗太阳紫外线（UV）损伤。除皮肤损伤外，过量 UV 辐射还降解叶酸，叶酸缺乏导致孕期神经管缺陷。然而 UV 太少也不好，因为 UV 催化维生素 D 生成；维生素 D 在骨骼发育、生殖健康和其他性状中起重要作用。

值得注意的是，约十个参与皮肤、头发或眼睛色素沉着的基因在世界某些地区显示清晰或提示性的选择信号#footnote[综述见 Sulem P, et al.；以及 Wilde S, et al. *PNAS*. 2014;111(42):14978-83。]。对欧洲显示选择信号的相关性状如蓝眼和金发，尚不清楚 UV 或性选择等其他因素是主要选择驱动力。

最引人注目的色素沉着信号之一是 *SLC24A5* 基因的错义变异。导致更浅色素沉着的衍生等位基因（红色）已在整个西欧亚大陆清除到高频率。

#fig("2.101", image("../figures/fig2.101.png", width: 80%), [西欧亚大陆 SLC24A5 处的选择性清除。衍生错义等位基因以红色显示。例如美洲的群体是原住民群体代表。], source: "Graham Coop 等（2009）图 2B，CC BY 4.0")

SLC24A5 处群体间等位基因频率差异是基因组中任何地方最显著的频率差异之一，反映对衍生等位基因非常强的选择#footnote[Lamason RL, et al. SLC24A5, a putative cation exchanger, affects pigmentation in zebrafish and humans. *Science*. 2005;310(5755):1782-6。]。

正如最近完成清除的预期，该事件扫除了欧洲人 SLC24A5 周围大区域内的遗传变异（面板 A 红线）；这与其他群体更典型的变异水平形成鲜明对比。SLC24A5 在色素沉着中的作用得到人类关联数据和斑马鱼敲除的支持：

#fig("2.102", image("../figures/fig2.102.png", width: 84%), [色素沉着基因 SLC24A5 处的选择性清除。A. 欧洲群体（红，CEU）SLC24A5 附近遗传多样性接近零。非洲（YRI）和两个东亚（CHB、JPT）群体在该区域有更正常的遗传多样性模式。B. SLC24A5 突变导致黑素细胞颜色改变，如底部斑马鱼突变体（“golden”）对比顶部野生型。面板 A 杂合度在预选 SNP 上测量。], source: "修改自 Rebecca Lamason 等（2005）图 5A、1A、B，经许可使用")

乳糖酶和 SLC24A5 例子共同说明选择性清除的经典特征：受选择位点等位基因频率快速变化；进行中清除的大清扫单倍型（乳糖酶）；完成清除周围区域变异移除（SLC24A5）。

但正如接下来所见，并非所有清除都显示这些特征。

#sec([软清除])

如果一个突变并非立即受青睐，而是先漂变一段时间，直到环境改变后才受青睐，会怎样？这种情况下在漂变阶段受青睐等位基因可能有机会重组到多个单倍型背景上。然后当它确实清除时，携带多个单倍型一起，选择总体足迹大大减小。这个场景可能显得人为，但有许多表型只在特定环境中受青睐，例如有病原体、特定食物来源或高海拔时——否则中性#footnote[关于高海拔适应，见第 2.4 和 3.3 章的 EPAS1。]。

减少清除信号的第二种场景是多个功能等价突变几乎同时出现并一起清除。它们很可能发生在不同单倍型上，清除信号大大减小。

在 Pleuni Pennings 和 Joachim Hermisson 2005 年发展的术语中，这两种场景都称为*软清除*（soft sweep）#footnote[Pennings PS, Hermisson J. Soft sweeps: molecular population genetics of adaptation from standing genetic variation. *Genetics*. 2005;169(4):2335-52；Hermisson J, Pennings PS. Soft sweeps: molecular population genetics of adaptation from standing genetic variation. *Genetics*. 2005;169(4):2335-52。]。这个词让人想到一个或多个突变清除到固定而不大大扰动附近位点变异的形象。这 contrast 于上面描述的经典清除模型，我们现在称为*硬清除*（hard sweep）。

#fig("2.103", image("../figures/fig2.103.png", width: 80%), [软清除对连锁区域内变异影响最小。在一类软清除中，突变最初中性，漂变到群体中低或中等频率。在此期间重组把它洗牌到多个单倍型上。随后选择开启，驱动等位基因到固定，但没有强搭便车效应。])

#sec([疟疾抗性选择：Duffy])

一个可能的软清除发生在 *DARC* 基因，它编码称为 Duffy 的细胞表面蛋白，存在于红细胞表面。Duffy 是一类趋化因子（一种信号分子）的细胞表面受体#footnote[Duffy 血型系统由 DARC 基因编码；见 Hadley TJ, Peiper SC. From malaria to chemokine receptor: the emerging physiologic role of the Duffy blood group antigen. *Blood*. 1997;89(9):3077-91。]。

Duffy 也在疟疾感染与抗性中起关键作用。一种疟原虫 *Plasmodium vivax* 结合红细胞表面 Duffy 蛋白并利用它进入细胞。这一性质引出 Duffy 基因座选择的真正非凡故事。

大多数撒哈拉以南非洲人携带 Duffy 基因座附近的衍生变异，破坏转录因子 GATA1 的一个 DNA 结合位点。GATA1 在红系（红细胞）发育中起重要作用，缺失这个特定结合位点专一消除红细胞中 Duffy 表达而维持其他细胞类型中 Duffy 表达#footnote[Tournamille C, et al. Disruption of a GATA motif in the Duffy gene promoter abolishes erythroid gene expression in Duffy-negative individuals. *Nature Genetics*. 1995;10(2):224-8。]。这个变异称为 *Duffy 无效等位基因*（Duffy null allele，缩写 FY*0）。无效等位基因缺乏 Duffy 表达具有阻断 vivax 疟疾进入红细胞的关键效应。因此 Duffy 无效个体对 vivax 疟疾有抗性#footnote[Miller LH, et al. Erythrocyte receptors for (Plasmodium knowlesi) malaria: Duffy blood group determinants. *Science*. 1975;189(4202):561-3；以及 Zimmerman PA, et al. Emergence of FY*A(null) in a Plasmodium vivax-endemic region of Papua New Guinea. *PNAS*. 1999;96(24):13973-7。]，#footnote[关于 Duffy 无效等位基因的群体遗传学与疟疾抗性，见 Hamblin MT, Di Rienzo A. Detection of the signature of natural selection in humans: evidence from the Duffy blood group locus. *AJHG*. 2000;66(5):1669-79。]。

Duffy 无效的下一个引人注目事实是它显示群体间极端频率分化：在大多数撒哈拉以南非洲群体中基本固定，在非洲以外基本缺失。无效变异在基因组任何地方所有高频非洲等位基因中群体分化最大#footnote[McManus KF, et al. Population genetic analysis of the DARC locus (Duffy) reveals adaptation from standing variation associated with malaria resistance in humans. *PLoS Genetics*. 2017;13(3):e1006560。]（下面面板 A 绿色等位基因）。

这可能让你认为 Duffy 在非洲大部分地区是已完成清除的靶标：清除大概在约 7 万年前走出非洲大迁徙之后开始。然而遗传变异研究显示令人惊讶的事：Duffy 无效等位基因携带在两条不同主要单倍型上，另有低频变异（面板 B 栗色圆圈）：

#fig("2.104", image("../figures/fig2.104.png", width: 88%), [撒哈拉以南非洲 Duffy 无效等位基因的软清除。A. Duffy 无效等位基因（绿色）在走出非洲迁徙之后在许多非洲群体中清除到近固定。非非洲群体有 A 和 B 等位基因混合（棕和红），对应替代错义变异。B 等位基因是祖先。B. 在 FY*0 位点周围 5 kb 区域每个三种等位背景上看到的 SNP 变异可视化。每个圆圈代表不同单倍型，面积与频率成正比。单倍型圆圈间线段表示相似性。注意 FY*0 单倍型上的单倍型变异几乎与 A、B 背景一样高，反对该位点近期硬清除。], source: "修改自 Kimberly McManus 等（2017）图 1、2a，CC BY 4.0")

相反，Duffy 无效背景上高水平变异提示这是软清除。一项研究估计两个主要 Duffy 无效单倍型在约 4.5 万年前强选择开始前以低频率（0.1%）漂变，那时 Duffy 无效等位基因清除到固定#footnote[McManus 等（2017）。]。

这个故事还有一个令人惊讶的转折：*Plasmodium vivax* 疟疾主要见于亚洲和拉丁美洲——而不是非洲！（非洲主要疟原虫是不同物种 *P. falciparum*。）那么为什么 Duffy 基因座有如此强选择，尤其是在非洲？

最近工作显示 *P. vivax* 目前存在于非洲黑猩猩和大猩猩中#footnote[Liu W, et al. African origin of the malaria parasite Plasmodium vivax. *Nature Communications*. 2014;5:3346；以及 Loy DE, et al. *Nature Communications*. 2017。]。所以一个可能的模型是 vivax 疟疾约 4.5 万年前跳入人类，并驱动对 Duffy 基因座既有变异的强选择。随后 Duffy 无效等位基因固定提供强大疾病抗性，人类适应最终从非洲人类群体中消除了 vivax 疟疾！

#sec([传染病作为主要选择驱动力])

疟疾长期以来是全球疾病和死亡的主要原因#footnote[WHO 世界疟疾报告；疟疾至今仍是重大全球健康负担。]。因此，除 Duffy 外疟疾还对其他几个基因施加强选择效应，包括 α-珠蛋白、β-珠蛋白和 G6PD，接下来讨论。

#fig("2.105", image("../figures/fig2.105.png", width: 54%), [红皇后假说认为病原体及其宿主不断进化分子系统以在感染和防御中互相反制。名字暗指 Lewis Carroll《镜中奇遇》中的红皇后，她告诉 Alice：“在这里，你必须不停地奔跑，才能留在原地。”], source: "Sir John Tenniel 插图，1871，公有领域")

除疟疾之外，传染病总体上是自然选择的强效动因。像所有物种一样，我们不断遭受一系列病原体——病毒、细菌、真菌、原生生物——轰击，它们快速进化以智胜我们内置的防御。在活动感染期间，我们的身体用所谓先天性和适应性免疫系统的混合对抗病原体。虽超出本书范围，有趣的是，在感染期间我们的适应性免疫系统利用进化原理，包括基因组修饰和增殖，快速进化识别感染原的 B 和 T 细胞。这使我们自己的免疫系统能在与快速进化病原体相同的时间尺度上适应。

此外，对抗感染的生物系统本身也被进化精细调校。结果，人类中几个选择例子与病原体和免疫相关：除疟疾例子外，还包括我们下一章讨论的 MHC 系统、参与先天免疫的 Toll 样受体复合体等。

#sec([平衡选择])

到目前为止我们关注总是青睐一个等位基因胜于另一个的正选择。但如果杂合子适合度高于两个纯合子，或低于两个纯合子，会怎样？

更精确地说，回忆上一章适合度模型，三个基因型适合度分别为 1、$1 + h s$、$1 + s$。我们一直看 $h$ 在 $[0, 1]$ 范围的模型。但如果 $h$ 在此范围之外，杂合子要么比两个纯合子都好，要么都差，导致一些非常有趣的模型。

#fig("2.106", image("../figures/fig2.106.png", width: 80%), [模型概览。左：AA、Aa、aa 基因型相对适合度（y 轴）。右：a 等位基因随时间简化的频率轨迹（y 轴）。])

为理解这一点，回忆上一章我们计算了等位基因频率逐代期望变化 $Delta p$（式 2.65）：

$ Delta p = (p q s [p(1-h) + q h]) / overline(w) . quad (2.85) $

$Delta p$ 告诉我们等位基因频率 $p$ 随时间如何变化。若 $h$ 在 $[0, 1]$ 范围，则我们得到简单方向选择：$Delta p$ 总是增加（若 $s$ 为正）或总是减少（若 $s$ 为负）。但若 $h$ 在此范围外，变化方向取决于等位基因频率。主要有两种情形，如下所示：

#fig("2.107", image("../figures/fig2.107.png", width: 88%), [从不同起点开始的等位基因频率轨迹。左：杂合子优势时，等位基因轨迹收敛到稳定平衡。右：杂合子劣势时，轨迹根据起始频率发散到固定或丢失。无漂变时，绿色轨迹恰好停留在不稳定平衡。参数：左 $s = 0.01$，$h = 2$，$hat(p) = 2\/3$；右 $s = 0.01$，$h = -2$，$hat(p) = 0.4$。])

左图中杂合子比两个纯合子都更适，等位基因频率收敛到固定稳定点。这称为*杂合子优势*（heterozygote advantage），导致平衡选择。

当杂合子比两个纯合子都不适时，根据起点群体进化到一个或另一个等位基因固定。这称为*杂合子劣势*（heterozygote disadvantage）或*分裂选择*（disruptive selection）。

两种情况下我们都可以求解平衡频率——即在该模型下等位基因频率不变的 $p$ 值#footnote[令 $Delta p = 0$；对 $p, q > 0$，解 $p(1-h)+q h=0$ 得 $hat(p) = h\/(2h-1)$。]：

$ hat(p) = h / (2h - 1). quad (2.86) $

（你可以看到当 $h$ 在 $[0, 1]$ 范围——即方向选择——这个方程不产生 0 到 1 之间有意义的等位基因频率。）

我们也可以带漂变看。平衡选择（左）时，群体收敛到平衡并停留那里。但当杂合子较不适（右）时，我们看到 $hat(p)$ 是不稳定平衡。一旦绿色轨迹从 $hat(p)$ 稍微漂开，选择迅速把它推向固定或丢失。

#fig("2.108", image("../figures/fig2.108.png", width: 88%), [带漂变的模拟频率轨迹。左：即使有漂变，杂合子优势允许稳定平衡多态性持续很长时间尺度。右：漂变使轨迹偏离不稳定平衡；此例绿色轨迹固定或丢失都可能。参数同上，$2N = 20\,000$。])

总结：若杂合子适合度高于两个纯合子，这导致稳定的多态平衡。实践中这可持续数百万年。

但若杂合子比两个纯合子都差，则有不稳定多态平衡，根据起始等位基因频率可导致任一固定。这类选择实践中通常难以检测#footnote[分裂选择在自然群体中较难检测，因为等位基因频率轨迹不稳定且短暂。]。然而类似模型在本书后面研究稳定选择时会变得重要#footnote[稳定选择可能是作用于基因表达变异和许多复杂性状的主要选择形式（第 4.8 章）。]。那时不稳定平衡在 0.5，选择针对次要等位基因#footnote[稳定选择下，$h > 1$ 或等价的适合度随偏离最适值而下降；当 $p < 0.5$ 时选择针对 a 等位基因，当 $p > 0.5$ 时针对 A 等位基因。]。

#subsec([平衡选择的例子])

也许最著名的平衡选择例子是镰状细胞病。镰状细胞病由 β-珠蛋白基因（也称 *HBB*）错义突变引起，该基因编码血红蛋白的一个主要亚基，红细胞用血红蛋白运输氧#footnote[Ingram VM. A specific chemical difference between the globins of normal human and sickle-cell anaemia haemoglobin. *Nature*. 1956;178(4537):792-4；以及 HbS 突变 Glu6Val。]，#footnote[关于镰状细胞病遗传学与疟疾假说，见 Allison AC. Protection afforded by sickle-cell trait against subtertian malareal infection. *BMJ*. 1954;1(4857):290-4。]。杂合子中镰状突变提供对 vivax 和 falciparum 疟疾的强防御而无重大副作用。然而错义突变纯合个体遭受毁灭性症状，包括溶血危象、严重疼痛、肾病和中风。

镰状等位基因保护性质最早在 1950 年代记录#footnote[Allison AC. *BMJ*. 1954;1(4857):290-4；以及 Allison AC. *Cold Spring Harbor Symposia on Quantitative Biology*. 1955。]。最近一项全球研究确认镰状杂合子受益于极强疟疾保护（比值比 0.14，p 值 $= 10^(-225)$），见下面左面板#footnote[Malaria Genomic Epidemiology Network. Reappraisal of known malaria resistance loci in a large multicenter study. *Nature Genetics*. 2014;46(11):1197-204。]：

#fig("2.109", image("../figures/fig2.109.png", width: 80%), [HBB 镰状与 ABO O 型对疟疾的保护效应。x 轴显示不同国家样本脑型疟疾（红）和严重疟疾贫血（蓝）风险的估计比值比。竖直虚线左侧估计表明保护效应。比值比（大致）衡量具有该基因型个体相对于对照的风险；值 < 1 表示相对对照受保护。灰条显示置信区间。], source: "Malaria Genomic Epidemiology Network（2014）图 1，经许可使用")

镰状细胞等位基因在中非/西非大部分地区常见，在安哥拉约达到 15% 频率峰值#footnote[镰状等位基因地理分布与疟疾流行区高度重合，频率可达 15–20%。]。据此我们可以用哈迪–温伯格规则估计镰状细胞病（即镰状纯合子）频率约为 2.25%（即 $0.15^2 times 100$）。

我们可以用式 2.86 估计 $h$。整理该式得 $h = p\/(2p - 1)$：因此 $h = -0.21$。假设 $s approx -1$，这暗示杂合子适合度为 1.21，这对人类是极其大的适合度效应#footnote[适合度优势约 0.2 意味着选择非常强；人类其他已知强选择等位基因包括乳糖酶持久性和 G6PD 缺乏。]。

其他几个等位基因在杂合子中保护抗疟疾但在纯合子中导致疾病。除“经典”镰状错义突变外，多种其他稀有突变影响 α-珠蛋白或 β-珠蛋白基因，产生不同程度镰状细胞样疾病。这些疾病称为 α-或 β-地中海贫血。像镰状突变一样，它们主要见于疟疾流行区祖源个体，也可能由杂合子优势传播。最后，参与葡萄糖代谢的酶 G6PD 突变也在杂合子中保护抗疟疾但纯合子导致病理。平衡选择可能维持所有这些基因的变异#footnote[关于 G6PD 缺乏的多态性与疟疾抗性，见 Ruwende C, et al. *Nature*. 1995;376(6542):246-9。]。

#sec([古老的跨物种平衡选择])

平衡选择还有一个独特特征：如果选择压力稳定，它们可以极长时间维持多态性。

最好的例子之一是 *ABO* 基因，负责 ABO 血型。ABO 是一种酶，修饰细胞表面蛋白（糖蛋白）上的糖附着。两个功能等位基因 A 和 B 相差一对错义变异，导致不同糖蛋白修饰。第三个等位基因 O 携带移码突变破坏酶活性。你可能在献血情境中熟悉 ABO 系统，因为某些血型组合是不相容的供受者：这是因为不熟悉的糖蛋白可触发针对供体血细胞的免疫反应。

如上图所示，ABO 的 O 等位基因抗疟疾；更广泛地 ABO 等位基因与许多不同性状相关。

奇怪的是，事实证明 ABO 等位基因实际上在不同猿类和旧世界猴物种间共享。分析显示来自不同物种的等位基因实际上共享在一棵古老合并树中，可追溯到至少 2000 万年前，可能更久#footnote[关于 ABO 的跨物种多态性，见 Ségurel L, et al. The ABO blood group is a trans-species polymorphism in primates. *PNAS*. 2012;109(45):18493-8。]！

这种深层祖先等位基因共享称为*跨物种多态性*（trans-species polymorphism），在人类基因组总体中极其罕见：

#fig("2.110", image("../figures/fig2.110.png", width: 78%), [ABO 血型系统中的跨物种多态性。显示不同猿类物种 ABO 基因外显子 7（决定 A/B/O 血型）序列的系统发育树。注意来自不同物种的大多数 B 等位基因聚集在树的下部，表明它们来自共享祖先突变。A 和 O 突变混在一起，提示 O 等位基因可能反复产生（尽管此支系树结构不能有信心确定）。物种名：Callithrix（狨猴）；Homo（人）；Hylobates（长臂猿）；Pongo（猩猩）；Pan（黑猩猩）；Gorilla（大猩猩）；Symphalangus（合趾猿）。], source: "Laure Ségurel 等（2012）图 3A")

这个多态系统极端年龄表明它不可能是中性的，必须由某种平衡选择维持。然而精确解释仍神秘，因为没有明显杂合子优势。我们确实知道 ABO 修饰的糖蛋白等细胞表面分子常被病原体用作细胞进入点（如 Duffy），这可能解释为什么 O 血型提供一定程度疟疾保护。可能不同等位基因提供针对不同病原体的保护，从而创造维持多样等位基因的选择压力。细节仍有待发现#footnote[关于 ABO 跨物种多态性与选择，见 Ségurel 等（2012）；以及 Calafell F, et al. *Molecular Biology and Evolution*. 2008。]，#footnote[最近研究将 ABO 与多种疾病关联，包括心血管疾病和 COVID-19 易感性。]。

到目前为止我们描述的是一般等位基因受强选择的例子。本章最后我们考虑一种不同适应模式，它依赖全基因组许多变异的联合作用。

#sec([多基因适应])

这些强正选择例子有生物学重要性并说明基本概念。但它们代表一类相当特殊的选择事件：所有这些都是单独就能对特定性状产生大效应的变异。

正选择最引人注目的例子通常与在受选择过程中起关键独特作用的基因相关。例如，乳糖酶是分解牛奶主要糖分消化的关键酶。Duffy 是 vivax 进入红细胞的关键受体。SLC24A5 是对色素沉着有强影响且多效性极小的少数基因之一。

但单个基因在特定性状中起核心作用且无重大意外后果的情形是例外而非规则。除罕见遗传病外，大多数表型高度多基因#footnote[我们从第 4.4 章开始更详细涵盖多基因性状遗传学。]。大多数性状的遗传源于全基因组数千变异，每个对性状只有微小效应。这包括群体中变异的大多数性状，例如：形态测量如身高、体重和体形；分子和细胞性状如激素水平、脂质水平或血细胞计数；大多数疾病风险，包括心血管疾病、糖尿病、精神疾病；甚至行为性状。

对这些性状，一个人的期望表型可建模为数千个加减项之和，取决于他们在每个贡献变异上的等位基因：这称为*多基因评分*（polygenic score）。

#fig("2.111", image("../figures/fig2.111.png", width: 66%), [许多性状的遗传可用多基因评分建模。这里蓝色等位基因降低、红色等位基因按每个等位基因某个量 $beta$ 增加期望表型。个体多基因评分是相关等位基因效应之和，预测其表型的遗传组分。])

当选择作用于多基因性状时，选择效应是增加群体中多基因评分。这主要通过分布在数千变异上的等位基因频率小偏移发生#footnote[关于多基因适应模型，见 Lande R. *Genetics*. 1976；以及 Barton N, Etheridge A, Véber A. *Journal of Theoretical Biology*. 2017。]：

#fig("2.112", image("../figures/fig2.112.png", width: 80%), [多基因适应。A. 对多基因性状的选择根据选择方向驱动平均多基因评分上升或下降。B. 多基因评分偏移主要通过数千个贡献性状位点的等位基因频率小变化发生（此处每个位点红等位基因数增加）。])

多基因适应一个重要特征是它相比传统清除进行得非常快。原因是对传统清除，合适受青睐突变达到中等频率可能需要数百代；相反，对多基因性状，选择开始时往往已有大量遗传变异（第 4.4 章）。

因此，多基因适应是植物和动物育种中常见的人工选择巨大响应的主要机制。家畜包括肉牛、奶牛、猪和鸡；以及作物如玉米和大豆，都因多基因性状人工选择而产量大幅提高。一个例子显示于右，基于伊利诺伊大学自 1896 年持续进行的了不起的玉米研究。如你所见，该研究在仅 100 代人工选择内观察到巨大表型变化#footnote[伊利诺伊长期玉米选择实验：见 Dudley JW, Lambert RJ. 100 generations of selection for oil and protein in corn. *Plant Breeding Reviews*. 2004;24:79-110。]：

#fig("2.113", image("../figures/fig2.113.png", width: 72%), [多基因适应：伊利诺伊玉米实验。从 1896 年开始，品系被选择高或低蛋白质含量。在交叉品系中，实验中途选择方向逆转。], source: "修改自 Andrew Hendry 等（2011）图 4")

看起来确实复杂表型必定处于一个或另一个方向选择压力持续袭击下，尽管在时间和空间上不一定方向一致。但尽管多基因适应作为机制可能重要，在人类数据中检测清晰信号一直困难：大多数单个变异的频率偏移非常小，传统清除检测方法检测不到。替代方法已有进展，但仍在进行中#footnote[多基因适应检测方法包括比较群体间多基因评分或使用全基因组关联效应估计等；见 Berg JJ, Coop G. *Genetics*. 2014；以及 Robinson MR, et al. *Science*. 2015。]。

做得好！本章涵盖正选择与适应的一些主要机制及例子。接下来我们考察不同形式选择的总体程度。

#heading(level: 2)[注释与参考文献]

#refs(
  [268], [Fan S, Hansen ME, Lo Y, Tishkoff SA. Going global by adapting local: A review of recent human adaptation. *Science*. 2016;354(6308):54-9。],
  [269], [强选择等位基因平均固定时间为 $4 ln(2N)\/s$，中性等位基因为 $4N$：Coop G. *Population and Quantitative Genetics*（2020）式 10.30；Teshima KM, Coop G, Przeworski M. *Genome Research*. 2006;16(6):702-12。],
  [270], [Maynard Smith J, Haigh J. The hitch-hiking effect of a favourable gene. *Genetics Research*. 1974;23(1):23-35。],
  [271], [Sabeti PC, et al. *Nature*. 2002;419(6909):832-7；Voight BF, et al. *PLoS Biology*. 2006;4(3):e72。],
  [272], [近似假设最近完成的强清除；Stephan W, Wiehe THE, Lenz MW. *Theoretical Population Biology*. 1992;41(2):237-54；Coop（2020）第 13 章。],
  [273], [检测方法综述：Nielsen R, et al. *Nature Reviews Genetics*. 2007;8(11):857-68。],
  [274], [FADS 基因座与饮食适应：Mathias RA, et al. *Nature Communications*. 2012；Ye K, et al. *Molecular Biology and Evolution*. 2017。],
  [275], [Perry GH, et al. *Nature Genetics*. 2007;39(10):1256-60。],
  [276], [Mathieson I, Mathieson S. FADS1 and the timing of human adaptation to agriculture. *Molecular Biology and Evolution*. 2018；Mathieson I, et al. *Nature*. 2015;528(7583):499-501。],
  [277], [乳糖酶持久性等位基因综述：Gerbault P, et al. *Philosophical Transactions of the Royal Society B*. 2011;366(1566):863-77。],
  [278], [东非乳制品农业与乳糖酶持久性：Tishkoff SA, et al. *Nature Genetics*. 2007;39(1):31-40。],
  [279], [不同东非群体的乳糖酶持久性等位基因独立起源，是趋同适应例子。],
  [280], [Sulem P, et al. *Nature Genetics*. 2007;39(12):1443-52；Jablonski NG, Chaplin G. *PNAS*. 2010;107(21):8962-7。],
  [281], [Sabeti 等（2007）；Beleza S, et al. *PNAS*. 2013;110(5):1846-51。],
  [282], [Wilde S, et al. *PNAS*. 2014;111(42):14978-83。],
  [283], [Lamason RL, et al. SLC24A5, a putative cation exchanger, affects pigmentation in zebrafish and humans. *Science*. 2005;310(5755):1782-6。],
  [284], [关于高海拔适应，见第 2.4 和 3.3 章的 EPAS1。],
  [285], [Pennings PS, Hermisson J. *Genetics*. 2005;169(4):2335-52；Hermisson J, Pennings PS. *Genetics*. 2005。],
  [286], [Duffy 血型系统由 DARC 基因编码：Hadley TJ, Peiper SC. *Blood*. 1997;89(9):3077-91。],
  [287], [Tournamille C, et al. *Nature Genetics*. 1995;10(2):224-8。],
  [288], [Miller LH, et al. *Science*. 1975;189(4202):561-3；Zimmerman PA, et al. *PNAS*. 1999;96(24):13973-7。],
  [289], [Hamblin MT, Di Rienzo A. *AJHG*. 2000;66(5):1669-79。],
  [290], [McManus KF, et al. *PLoS Genetics*. 2017;13(3):e1006560。],
  [291], [McManus 等（2017）。],
  [292], [Liu W, et al. African origin of the malaria parasite Plasmodium vivax. *Nature Communications*. 2014;5:3346；Loy DE, et al. *Nature Communications*. 2017。],
  [293], [WHO 世界疟疾报告。],
  [295], [分裂选择在自然群体中较难检测，因为等位基因频率轨迹不稳定且短暂。],
  [296], [稳定选择下适合度随偏离最适值而下降；当 $p < 0.5$ 选择针对 a 等位基因。],
  [297], [Ingram VM. *Nature*. 1956;178(4537):792-4。],
  [298], [HbS 突变 Glu6Val。],
  [299], [Allison AC. *BMJ*. 1954;1(4857):290-4；Allison AC. *Cold Spring Harbor Symposia on Quantitative Biology*. 1955。],
  [300], [Malaria Genomic Epidemiology Network. *Nature Genetics*. 2014;46(11):1197-204。],
  [301], [镰状等位基因地理分布与疟疾流行区重合。],
  [303], [Ruwende C, et al. *Nature*. 1995;376(6542):246-9。],
  [304], [Ségurel L, et al. The ABO blood group is a trans-species polymorphism in primates. *PNAS*. 2012;109(45):18493-8。],
  [305], [Ségurel 等（2012）；Calafell F, et al. *Molecular Biology and Evolution*. 2008。],
  [306], [最近研究将 ABO 与心血管疾病和 COVID-19 易感性关联。],
  [307], [多基因适应模型：Lande R. *Genetics*. 1976；Barton N, Etheridge A, Véber A. *Journal of Theoretical Biology*. 2017。],
  [308], [伊利诺伊长期玉米选择实验：Dudley JW, Lambert RJ. *Plant Breeding Reviews*. 2004;24:79-110。],
  [309], [多基因适应检测方法：Berg JJ, Coop G. *Genetics*. 2014；Robinson MR, et al. *Science*. 2015。],
)
