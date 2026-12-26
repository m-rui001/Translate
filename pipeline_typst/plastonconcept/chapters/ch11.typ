#import "../template.typ": *
#import "../cetz_figs.typ": *

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[第 11 章　高锰钢设计]

#align(center)[#text(size: 9.8pt, fill: luma(70))[Takahiro Sawaguchi]]

#v(0.45cm)

== 11.1 引言

高锰奥氏体钢具有引人注目的力学与功能特性，这些特性与具有面心立方（FCC）结构的 γ-奥氏体中特有的塑性机制相关。这些机制包括扩展位错滑移、机械孪生，以及向具有密排六方（HCP）结构的 ε-马氏体的机械马氏体相变，并进一步向具有体心立方或体心四方（BCC/BCT）结构的 α’-马氏体的相变。围绕高锰钢的变形机制已开展了大量研究，尤其是关于相变诱发塑性与孪生诱发塑性（TRIP/TWIP）效应的研究，这些效应使高锰钢兼具高强度、延性与韧性的优异组合。

下文将高锰奥氏体钢广义定义为以高浓度 Mn、初始全奥氏体相状态以及低至中等层错能（SFE）为特征的钢。该类别包括传统的 Hadfield 钢（Hadfield，1888）、低温高锰钢（Charles 等，1981；Kim 等，2015；Sohn 等，2015）、无磁高锰钢、TRIP/TWIP 钢（Grassel 等，2000；Bouaziz 等，2011；Cooman 等，2018）、高阻尼 Fe–Mn 合金（Wang 等，2019；Shin 等，2017；Jee 等，1997）以及 Fe–Mn–Si 基形状记忆合金（SMA）（Sato 等，1982；Otsuka 等，1990）。在大多数情况下，钢中还含有其他合金元素，如 Cr、Ni、Al、Si、C 和 N，而 Mn 的浓度取决于合金体系（例如，在二元 Fe–Mn 体系的情况下为 12–29 wt%）。

本文从微观结构、热力学和晶体学角度，聚焦于改善高锰钢拉伸与疲劳性能的设计策略。参照“塑变子”（plaston）的概念——即发生塑性变形的无穷小体积元——高锰钢中的各种塑性机制通过 deltahedron（四面体或八面体）模型的变形得以可视化。这些模型是代表各相中原子配位的最小体积单元。γ 晶格的扩展位错滑移、机械 γ 孪生以及 γ → ε 马氏体相变通常都以 deltahedron 的孪生剪切作为基本过程，而 α’ 马氏体则与 deltahedron 的贝恩畸变相关。

11.2 节简要回顾了扩展位错滑移、机械 γ 孪生和机械 γ →ε 马氏体相变的原子重排及相关位错模型。在 11.3 节中，针对四种塑性机制（包括 γ →α’ 马氏体相变以及前述三种机制），系统地绘制了多面体模型及其相互转变。在 11.4 节中，描述了高锰钢拉伸性能的设计，其中考虑了塑性机制的选择规则、微观组织演变和应变硬化机制。重点介绍了在平面变形产物的交叉惯习面变体相交处形成的结构。由双剪切引起的原子重排通过 deltahedron 模型的畸变或扭折进行了可视化。在 11.5 节中，描述了高锰钢疲劳性能的设计。借助 deltahedron 剪切变形的单向性，不全位错的可逆往复运动在这些性能中起着重要作用。

本文仅讨论塑性机制的微观结构、热力学与晶体学方面，不涉及通过晶粒细化、析出和间隙原子改善力学性能的内容，这些方面已有大量研究，尤其是用于提高屈服应力，而屈服应力正是 TRIP/TWIP 钢的一个关键薄弱点。关于这些问题，可参阅综述文章（Bouaziz 等，2011；Cooman 等，2018，2012；Chowdhury 等，2017；Zambrano，2018；Lee 等，2017；Chen 等，2017）或本书的其他章节。

== 11.2 γ-奥氏体中的塑性机制

扩展位错滑移、机械 γ 孪生以及机械 γ → ε 马氏体相变均通过 {1 1 1}γ 面上的剪切位移进行，其产物通常具有平面形貌，晶体惯习面位于 {1 1 1}γ 面上。层片状变形产物与残余 γ 奥氏体构成层片状结构。作为层片状结构的一个实例，图 11.1 给出了 Fe–30Mn–5Si–1Al 合金表面浮凸的微分干涉显微照片，该浮凸是由塑性变形至 3% 的试样上预抛光表面的剪切位移形成的。带状表面浮凸由与机械 γ → ε 马氏体相变相关的均匀剪切引起，而该相变是该合金中的主要塑性机制。在某些晶粒中，ε 马氏体带在单一的 {1 1 1}γ 面上形成（例如图 11.1 中的 A），而在其他晶粒中，不同 {1 1 1}γ 面上的 ε 马氏体板条相互交叉（例如图 11.1 中的 B）。退火孪晶界的频繁出现——其中一些在图 11.1 中用箭头标出——也是低至中等层错能高锰钢的显微组织特征。

#figimg("11.1", [拉伸变形 Fe–30Mn–5Si–1Al 合金预抛光表面表面浮凸的光学显微照片], "/figures/fig_11_1.png", width: 63%)

{1 1 1}γ 面上与平面塑性机制相关的剪切型原子位移如图 11.2 所示。相对于第一个密排层 A，存在两种可能的第二层 B 和 C，其相对原子位置不同，分别如图 11.2a、b 所示。图 11.2c、d 中所示的第三个 {1 1 1}γ 层上的原子位置代表了密排层的两种周期性堆垛序列，即 ABCABC 或 ABABAB，它们分别对应于 FCC 和结构。

#figimg("11.2", [最密排原子面的堆垛顺序及其随原子面剪切位移的变化。a AB 堆垛单元，b AC 堆垛单元，c ABC 堆垛，d ABA 堆垛，e $gamma$ 奥氏体，f 晶格滑移，g $gamma$ 孪晶，h $epsilon$ 马氏体，i 扩展位错滑移，j 机械 $gamma$ 孪生，k 机械 $gamma$ → $epsilon$ 马氏体相变], "/figures/fig_11_2.png", width: 95%)

图 11.2e–h 展示了 γ-奥氏体以及三种塑性变形产物中的原子排布，观察方向为 $[1 0 1]_gamma$ 方向。完美位错滑移（e → f）不改变 ABCABC 的堆垛顺序，因为原子移动到同一类型的下一个位置，例如 C 到 C。机械孪生（e → g）是原子的均匀剪切位移，它使原子位置发生规律性变化（A → B、B → A 和 A → C），堆垛顺序由 ABCABC 变为 ACBACB，如图 11.2g 所示。所得结构保持不变，而晶体学取向则改变为相对于 ${1 1 1}_gamma$ 面的镜面对称原子排布。γ → ε 马氏体相变（e → h）是交替 ${1 1 1}_gamma$ 面上原子的规则化剪切位移。堆垛顺序由 ABCABC 变为 ABABAB，如图 11.2h 所示，同时伴随结构由 FCC 向 HCP 的转变。

图 11.2i–k 展示了三种塑性机制，它们均表现为 $1/6{1 1 1} chevron.l 1 1 2 chevron.r_gamma$ 型不全位错（Shockley 不全位错）的运动。图 11.2e 中的扩展位错由若干（领先与拖尾）不全位错及其间的层错（SF）组成。扩展位错的通过引起原子从 C 到 B、再到下一个 C 的两步位移，如图 11.2b、i 所示。在此过程中，层错的堆垛顺序局部变为 ABA。机械 $gamma$ 孪生（j）与机械 $gamma -> epsilon$ 马氏体相变（k）分别通过不全位错在每一层或交替的 ${1 1 1}_gamma$ 面上的规则化群体运动进行。换言之，它们可视为完全扩展层错的有序化。

由于由不全位错–层错单元构成的共同基元过程，滑移带、γ 孪晶和 ε 马氏体具有相似的形貌与晶体学特征（板条状形态以及在 {1 1 1}γ 面上的晶体惯习面），从而通常具有较高的应变硬化能力。塑性机制的选择本质上取决于热力学条件，这些条件决定了层错的扩展宽度以及层错的有序化程度。然而，当各塑性机制在热力学上相互竞争时，晶体学取向和位错相互作用也会影响变形微观结构。

因此，汤姆森四面体（图 11.3）十分有用。四面体的面对应于 $\{1 1 1\}_gamma$ 面，四面体的棱对应于 FCC 结构的六个 $chevron.l 1 1 0 chevron.r_gamma$ 方向。四面体的顶点记为 A、B、C 和 D，相对面的中点记为 α、β、γ 和 δ。与 A、B、C 和 D 相对的面在外表面上分别记为 a、b、c 和 d，在内表面上记为 −a、−b、−c 和 −d。$chevron.l 1 1 2 chevron.r_gamma$ 肖克利不全位错由罗马字母–希腊字母对（从顶点到中点的箭头）表示。这使我们能够讨论开动剪切、它们的相互作用以及变形产物相对于 γ-奥氏体晶体学取向的晶体学取向，后者将在 11.4 节中描述。

#figimg("11.3", [汤姆逊四面体的符号表示], "/figures/fig_11_3.png", width: 63%)

== 11.3 FCC 塑性机制的多面体模型

面心立方（FCC）、密排六方（HCP）和体心立方（BCC）结构中的间隙晶格位置通常用四面体或八面体来可视化，其顶点位于相邻原子的中心。这些多面体模型被广泛用于讨论间隙原子的分布及其在相变过程中的转变。它们可以作为单位体积元，完全填满晶格空间，以替代立方或六方单位晶格。在本节中，我们将塑性机制可视化为多面体模型的畸变。在这里，扩展位错、γ 孪晶和 ε-马氏体可以由正四面体、正八面体及其孪晶剪切产物组成。α’-马氏体也可以通过 γ-奥氏体的所谓贝恩畸变产生的畸变四面体来可视化。

图 11.4 给出了四种单元多面体。图 11.4a 展示了 γ-奥氏体中的原子排列，其中以正四面体和正八面体作为单位体积元绘制。一个 FCC 单位晶胞中包含八个这样的四面体和四个这样的八面体。四面体与八面体在体积、数密度和空间占有率方面的比值分别为 1:4、2:1 和 1:2。当图 11.2a 中上层原子面上通过一个 a/6 (1 1 1) [−1 2 −1]γ 不全位错时，正四面体和正八面体受到孪生剪切。下文将图 11.2b 中畸变的四面体和八面体称为“孪生剪切”四面体和八面体。通过这种孪生剪切，正四面体的一边从

#figimg("11.4", [四单元多面体。a γ-奥氏体中的正四面体与正八面体，b 部分通过后的孪晶切变四面体与孪晶切变八面体，c 原始正八面体内部的孪晶切变四面体，d 由 c 状态出发正四面体与孪晶切变四面体之间的相互转变], "/figures/fig_11_4.png", width: 96%)

$sqrt(2)/2$

aγ 伸长至 aγ，而其他边的长度保持不变，如图 11.2c、d 所示。注意，正八面体由四个孪生剪切四面体组成，如图 11.2c 所示，而孪生剪切的八

从 $"a"_gamma$ 到 $"a"_gamma$，其余各边的长度保持不变，如图 11.2c、d 所示。注意，正八面体由四个孪生剪切四面体组成，如图 11.2c 所示；而孪生剪切八面体则由两个正四面体和两个孪生剪切四面体组成，如图 11.2d 所示。

利用这些四单元多面体，我们可以填充 FCC 晶格，包括层错（SF）、$gamma$ 孪晶、$epsilon$ 马氏体（= HCP 晶格）以及不全位错。层错是由孪生剪切四面体和孪生剪切八面体组成的单层，其中大部分可根据图 11.2c、d 之间的相互关系，用不同取向的正四面体和正八面体替换。$gamma$ 孪晶可通过堆垛层错单层来构建，而 $epsilon$ 马氏体则可通过层错单层与 $gamma$ 单层的交替堆垛来构建。不全位错是孪生剪切单层与 $gamma$ 单层之间的边界。沿不全位错，多面体发生弹性畸变，以调节 $"a"/6(1 overline(1) 1)[overline(1) 2 overline(1)]_gamma$ 的原子位移。

图 11.5 展示了与 γ → α’ 马氏体相变相关的多面体变形。两个正四面体（a）在贝恩畸变作用下沿 001 轴被压缩，并沿 100 和 010 轴被拉伸（d）。正八面体（b）也以相同方式发生畸变（e）。此后，我们将 α’ 马氏体中发生畸变的四面体和八面体分别称为 α-四面体和 α-八面体。位于正八面体（c）中的孪生剪切四面体被转变为 α-四面体（f）。比较图 11.5e、f 可知，α-八面体由四个 α-四面体构成。

#figimg("11.5", [γ → α′ 马氏体相变过程中贝恩畸变的多面体模型。(a) γ 晶胞中的正四面体；(b) γ 晶胞中的正八面体；(c) 正八面体内经孪晶切变的四面体；(d) α′ 晶胞中的畸变四面体；(e) α′ 晶胞中的畸变八面体；(f) 畸变八面体内的畸变四面体。], "/figures/fig_11_5.png", width: 95%)

== 11.4 拉伸载荷下的塑性机制

=== 11.4.1 选择规则与生成过程

关于层错（SF）作为 ε-马氏体与 γ 孪晶胚胎，已有若干透射电子显微镜（TEM）与高分辨透射电子显微镜（HRTEM）研究（Bray 和 Howe，1996；Brooks 等，1979a，b）。在设计高锰奥氏体 TRIP/TWIP 钢时，γ-奥氏体的层错能（SFEγ）被用作预测机械 γ 孪生与机械 ε-马氏体相变是否出现的重要指标（Choi 等，2020；Lee 等，2019，2018，2010；Lu 等，2017；Zambrano，2016；Das，2015；Xiong 等，2014；Curtze 等，2011；Nakano 和 Jacques，2010；Curtze 和 Kuokkala，2010；Tian 和 Zhang，2009a，b；Saeed-Akbari 等，2009；Tian 等，2008；Dumay 等，2008；Cotes 等，2004，1999；Allain 等，2004；Lee 和 Choi，2000；Grassel 等，1997）。SFEγ 影响 γ-奥氏体中位错的扩展宽度，该宽度由领先不全位错与拖尾不全位错之间的排斥力与降低表面能的吸引力相等时确定。扩展宽度随 SFEγ 的减小而增大。机械 γ 孪晶与 ε-马氏体的生成需要足够宽的扩展宽度，相对于晶粒尺寸而言，该宽度被称为“无限分离”（infinite separation）（Byun，2003；Copley 和 Kear，1968）；因此，这些塑性机制出现在低 SFEγ 范围内。Remy 以示意图形式给出了各塑性机制对应的 SFEγ 范围，如图 11.6 所示（Remy 和 Pineau，1976）。尽管阈值因研究而异（Nakano 和 Jacques，2010；Saeed-Akbari 等，2009；Allain 等，2004；Pierce 等，2014），但多数研究报道，随着 SFEγ 降低，各机制的出现顺序为位错滑移、机械 γ 孪晶和机械 γ → ε 马氏体相变。

#figimg("11.6", [室温下观察到的塑性机制随奥氏体层错能的变化。(转载自 Mater. Sci. Eng. 26 (1976) 123，版权 1976，Elsevier Sequoia S.A.，Lausanne，经许可使用)], "/figures/fig_11_6.png", width: 83%)

机械 γ 孪晶与机械 γ →ε 马氏体相变在特定 SFEγ 区间内的出现，与其生成机制相关。为描述层错（SF）如何以及为何分别在每个或交替的 {1 1 1} 面上规则化以形成 γ 孪晶或 ε 马氏体，人们提出了多种形核机制。对于机械 γ 孪晶的形核，这些机制列举如下：（1）极轴机制（Venables，1974）；（2）Shockley 不全位错在 Lomer–Cottrel 锁处留下 Frank 位错对的连续偏转（Cohen 和 Weertman，1963）；（3）阶梯杆交滑移机制（Fujita 和 Mori，1975；Mori 和 Fujita，1980）；（4）共面全位错相互作用形成三原子层 Shockley 不全位错胚（Mahajan 和 Chin，1973）等。其中，（1）极轴机制（Hoshino 等，1992）、（3）阶梯杆交滑移机制（Fujita 和 Ueda，1972）以及（4）共面位错相互作用模型（Mahajan 等，1977）也被应用于 ε 马氏体的形核。许多微观结构研究支持了这些模型（Idrissi 等，2010，2013；Mahato 等，2017；Steinmetz 等，2013）。

微观结构观察表明，层错（SFs）重叠形成 ε-马氏体的过程近似但不规则（Brooks 等，1979b）。对于 ε-马氏体的逐渐长大，ε 相的热力学稳定性是一个额外要求。与 γ → ε 马氏体相变相关的吉布斯自由能差与 SFEγ 通过以下方程相互关联（Olson 和 Cohen，1976）：

#eqn("11.1")[$ gamma = 2 rho (Delta "G"_(gamma -> epsilon)^"chem" + Delta "G"_(gamma -> epsilon)^"mag") + 2 sigma_(gamma/epsilon) $]

其中 $gamma$ 是奥氏体的层错能，$rho$ 是 (111) 面内原子的摩尔表面密度，$Delta "G"_(gamma -> epsilon)^"chem"$ 是 γ 相与 ε 相之间的化学吉布斯自由能差，$Delta "G"_(gamma -> epsilon)^"mag"$ 是吉布斯自由能差的磁性贡献，$sigma_(gamma/epsilon)$ 是 γ 相与 ε 相之间 (111) 界面的单位面积能量。式（11.1）是基于以下概念建立的：

其中，$gamma$ 为奥氏体的层错能，$rho$ 为 (111) 面上原子的摩尔面密度，$Delta "G"_(gamma -> epsilon.alt)^"chem"$ 为 $gamma$ 相与 $epsilon.alt$ 相之间的化学吉布斯自由能差，$Delta "G"_(gamma -> epsilon.alt)^"mag"$ 为吉布斯自由能差的磁性贡献，$sigma_(gamma/epsilon.alt)$ 为 $gamma$ 相与 $epsilon.alt$ 相之间 (111) 界面的单位面积能量。式（11.1）是基于“层错是由双层原子构成的 $epsilon.alt$ 马氏体胚芽”这一概念建立的，如图 11.5 所示。根据各相的吉布斯自由能 $"G"_gamma$、$"G"_epsilon.alt$ 和 $"G"_alpha$，马氏体相变路径共有三种类型，即 $gamma -> epsilon.alt$、$gamma -> alpha'$ 和 $gamma -> epsilon.alt -> alpha'$。

研究者们曾尝试获得可靠的 SFEγ 值。SFEγ 可通过以下方式确定：利用 TEM 测量不全位错节点的半径（Kim 和 Cooman，2011；Pierce 等，2012），利用 TEM 弱束法测量扩展宽度，测量 XRD 中的峰展宽（Tian 等，2008；Balogh 等，2006；Barman 等，2014；Schramm 和 Reed，1975；Tian 和 Zhang，2009c），以及通过热力学和第一性原理计算（Zambrano，2016；Xiong 等，2014；Curtze 等，2011；Nakano 和 Jacques，2010；Saeed-Akbari 等，2009；Dumay 等，2008；Allain 等，2004；Pierce 等，2014；Tian 等，2017；Medvedeva 等，2014）。临界 SFEγ 值因研究者所采用的方法、合金体系以及计算/测量 SFEγ 的方法不同而有所差异。一些研究者提出了塑性机制出现所对应的 SFEγ 范围（mJ/m²），例如，机械 γ 孪生对应 12 < SFEγ < 35，机械 γ →ε 马氏体相变对应 SFEγ < 18（Allain 等，2004）。

在 $gamma -> epsilon$ 马氏体相变的情形中，相应的温度是预测其是否发生的直接指标。在热力学平衡温度 $"T"_0$ 下，$gamma$ 相与 $epsilon$ 相具有相等的吉布斯自由能。冷却时，正向 $gamma -> epsilon$ 马氏体相变始于 $"M"_"s" < "T"_0$，止于 $"M"_"f"$；加热时，逆向 $epsilon -> gamma$ 马氏体相变始于 $"A"_"s" > "T"_0$，止于 $"A"_"f"$。为获得足以驱动相变的驱动力 $Delta "G"_(gamma -> epsilon)("M"_"S")$ 或 $Delta "G"_(gamma -> epsilon)("A"_"S")$，分别需要过冷与过热。相变温度与驱动力之间的关系如图 11.7a 所示。机械马氏体相变按形核机制分为两类，其示意图如图 11.7b 所示。在紧邻 $"M"_"s"$ 上方的温度下，当外加应力达到补偿相变化学驱动力不足所需的临界值时，自发马氏体相变通过"应力辅助"形核机制发生。塑性屈服发生在马氏体相变的临界应力 $sigma_"M"$ 处，该应力随变形温度线性增大。在 $"M"_"s"^sigma$ 以上，$sigma_"M"$ 变得大于滑移屈服应力 $sigma_"y"$。此时不再发生自发相变；然而，马氏体相变在 $"M"_"d"$ 以下仍可通过"应变诱导"形核机制发生，其中位错充当马氏体的形核位置。

#figimg("11.7", [马氏体相变温度：(a) 冷却和加热过程中的自发相变；(b) 借助应力辅助和应变诱导形核机制的机械相变。（转载自 Journal of the Less Common Metals 28 (1972) 107，版权 1972，Elsevier Sequoia S.A.，Lausanne，经许可使用）], "/figures/fig_11_7.png", width: 96%)

应变诱发形核这一概念最早由 Olson 和 Cohen 针对 $gamma -> alpha'$ 马氏体相变提出（Olson 和 Cohen，1972）。$epsilon$ 马氏体被视为 $gamma -> alpha'$ 马氏体相变过程中的前驱相或中间相。$alpha'$ 马氏体的形成由双剪切机制解释，该机制将在 11.4.2 节中描述。随后，Andersson 将该概念应用于 $gamma -> epsilon$ 马氏体相变（Andersson 和 Stalmans，1998）。

== 11.4.2 相变诱发塑性与孪生诱发塑性

近几十年来，高锰钢中的 TWIP 与 TRIP 效应得到了广泛研究。TWIP 效应被解释为所谓动态霍尔–佩奇效应的结果，即在加载过程中由平面机械孪晶引起的连续晶粒细分。该效应引起显著的应变硬化并抑制局部颈缩，因而能够获得高抗拉强度与高延伸率的良好组合。对于具有类似平面形貌的机械 γ → ε 马氏体相变，也预期存在类似效应。进一步向 α’ 马氏体的马氏体相变也可对应变硬化作出贡献。然而在这种情况下，应变硬化并非源于动态霍尔–佩奇效应，而是源于伴随马氏体相变的晶格膨胀所引入的高密度位错。最初，TRIP 一词被赋予发生直接 γ → α’ 马氏体相变的 Fe–Ni 合金的优异塑性。

三类 TRIP 效应连同 TRIP 效应一起总结于图 11.8。

#figimg("11.8", [相变诱导塑性与孪晶诱导塑性及三种马氏体相变路径：a α-TRIP，b ε-TRIP 与 TWIP，c 双 TRIP], "/figures/fig_11_8.png", width: 95%)

作为塑性机制决定拉伸行为的一个例子，图 11.9 给出了 Fe–30Mn–(6-x)Si–xAl 合金（x = 0 至 6，质量分数）的应力–应变曲线（Nikulin 等，2013）。在这些合金中，α’ 马氏体的形成受到强烈抑制，因此其拉伸行为可由 ε-TRIP、TWIP 和位错滑移来解释。x = 0 的合金是典型的形状记忆合金（SMA），其塑性变形通过力学 γ → ε 马氏体相变实现。随着替代 Si 的 Al 浓度增加，SFEγ 的值增大。力学 γ → ε 马氏体相变在 x = 2 及以下的合金中出现。随着形核机制由应力辅助转变为应变诱发，延伸率增大。x = 2 的合金是典型的 TRIP 钢，x = 3 的合金是典型的 TWIP 钢并具有最高的延伸率；Al 浓度进一步增加则导致强度和延伸率均下降。

#figimg("11.9", [Fe–30Mn–(6-x)Si–xAl 合金（$"x"$ = 0 至 6）的应力–应变曲线。（转载自 Mater. Sci. Eng. A 587 (2013) 192，版权 2013，Elsevier B.V.，经 Elsevier 许可。）], "/figures/fig_11_9.png", width: 95%)

扩展位错的滑移同样会因抑制回复而对加工硬化有所贡献，这里的回复指的是与位错重新排列成胞状结构相关的应力松弛。位错结构存在差异：Yoo 与 Park 报道了 Fe–28Mn–9Al–0.8C 合金（$approx 85$ mJ/m²）中由带状位错结构引起的类 TWIP 硬化机制，称为微带诱发塑性（MBIP）（Yoo 和 Park，2008）；Gutierrez-Urrutia 与 Raabe 报道了由位错亚结构（如 Taylor 点阵、胞块和位错胞）引起的多重应变硬化（Gutierrez-Urrutia 和 Raabe，2012）。

=== 11.4.3 马氏体/孪晶变体

马氏体/孪晶变体是高锰钢中重要的微观结构组成部分；这些变体与 γ-奥氏体之间均存在晶体学取向关系（ORs）。

机械 ε-马氏体相对于 γ-奥氏体的取向关系称为 Shoji–Nishiyama（S–N）取向关系，如下所示：

${\{1 1 1\}}_gamma$ // ${\{0 0 0 1\}}_epsilon$，$chevron.l 1 1 overline(2) chevron.r_gamma$ // $chevron.l 1 overline(1) 0 0 chevron.r_epsilon$。（S–N 取向关系）根据惯习面，ε 马氏体有四种变体，分别用图 11.3 中 Thompson 四面体的记号 a、b、c 或 d 表示。

一个显著的微观结构事件是：在 ε 马氏体不同惯习面变体的相交处，通过交叉剪切形成新的晶相或新的晶体学变体。在 Fe–Cr–Ni 不锈钢（Olson 和 Cohen，1972；Venables，1962；Bogers 和 Burgers，1964；Lee 等，2013）和 Fe–高锰钢中，据报道 α′ 马氏体在 ε 马氏体惯习面变体的相交处形成。在 Fe–Mn–Si 形状记忆合金（SMA）中，已报道了多种其他相交产物，例如 ε 孪晶（Matsumoto 等，1994；Zhang 和 Sawaguchi，2018）、γ 孪晶（Matsumoto 等，1994），以及相对于原始 ε 相旋转 90° 的 ε 相（ε90）（Yang 和 Wayman，1992a；b）。在 Fe–30Mn–4Si–2Al TRIP 钢中，也报道了相对于母相 γ 奥氏体旋转 90° 的 γ 相（γ90）（Zhang 等，2011a；b）。

这些交割反应不仅是一种自协调机制，还通过提供与周围相的新界面以及体积变化，充当位错的源、障碍或汇。为了控制力学性能和功能性能，阐明交割反应的选择规则及其对宏观性能的贡献十分重要。γ 相、ε 相和 α' 相的热力学稳定性显然是影响三种热力学上不同的交割反应选择的重要因素，即向 α' 的二次马氏体相变、向 γ 的逆马氏体相变以及 ε 的塑性变形（例如孪生）。

Zhang 等（2011a）指出，交叉剪切相对于相交轴的方向，即 90°（I 型）或 30°（II 型），同样决定了相交产物。图 11.10 给出了 Fe–30Mn–4Si–2Al 钢拉伸变形至 10% 时，交叉 $epsilon.alt$ 马氏体变体相交处结构的 EBSD 图像。图 11.10a–c 显示了接近 $chevron.l 4 1 4 chevron.r_gamma$ 的晶粒中的单一变体结构。图 11.10d–f 和图 11.10g–i 分别显示了位于 $chevron.l 0 0 1 chevron.r$–$chevron.l 1 0 1 chevron.r_gamma$ 边界和 $chevron.l 0 0 1 chevron.r$–$chevron.l 1 1 1 chevron.r_gamma$ 边界上某一取向处的两类双变体结构。利用 Schmid 定律可以确定，前者为 I 型交叉剪切，后者为 II 型交叉剪切。在 I 型相交处观察到了 $gamma$ 90° 相，而在 II 型相交处观察到了非基面滑移。在图 11.10j–l 中接近 $chevron.l 0 0 1 chevron.r_gamma$ 的取向上，由于 Shockley 不全位错的 Schmid 因子低于全位错，马氏体分数显著低于其他晶粒。

#figimg("11.10", [Fe–30Mn–4Si–2Al 合金中 ε-马氏体变体相交处组织的 EBSD 图像。（转载自 Philos. Mag. Letters 91 (2011) 563，版权 2011，Taylor & Francis）], "/figures/fig_11_10.png", width: 95%)

各种相交产物的取向依赖性与双剪切机制总结于图 11.11。从以正四面体表示的 γ-奥氏体（a）出发，考虑沿 Cδ/d 的剪切作为中间状态：（b）三分之一孪晶 T/3、（c）二分之一孪晶 T/2 以及（d）完全孪晶 T。Bogers 与 Burgers 提出，在非共轭面上施加大小为 T/2 的第二次剪切可产生 α′-马氏体（Bogers 和 Burgers，1964）。图 11.10e 即为沿 Bα/a 进行第二次剪切所产生的一个实例。这种双剪切机制预期出现在 II 型（30°）相交处。由半孪晶状态（c）出发，在 d 面上进行“shuffling”（原子重排）产生 ε-马氏体（f），在 c 面上施加 T/2 剪切产生 γ90，而在 c 面上进行“shuffling”则产生 {1 0 −1 2}ε 孪晶。后两者均为 I 型相交产物。γ90 相的双剪切机制最早由 Sleeswyk 以示意图形式给出（Sleeswyk，1962），而 I 型相交处 γ90 与 {1 0 −1 2}ε 孪晶的实验观察则由 Zhang 等（2011b）通过 EBSD 与 TEM 予以证实。

#figimg("11.11", [各种交割产物的双剪切机制], "/figures/fig_11_11.png", width: 95%)

== 11.5 循环载荷下的塑性机制

Remy 与 Chalant 报道了平面塑性机制对疲劳寿命的正面作用（Chalant 与 Remy，1980）。由于平面性而抑制位错的交滑移，被认为可以减缓疲劳损伤的累积。图 11.12 示意性地展示了与马氏体相变、孪生和位错滑移相关的 partials 的可逆往复运动（Sawaguchi 等，2015）。这些机制通常都涉及与 SF 相连的不全位错作为基本步骤的运动。所有这些机制都有望改善疲劳寿命；然而，改善的程度各不相同，这可能是由于可逆程度不同所致。

#figimg("11.12", [与力学 $gamma$ → $epsilon.alt$ 马氏体相变相关的肖克利分位错的可逆运动 (a、b)，力学 $gamma$ 孪晶 (c、d)，以及扩展位错滑移 (e、f)。转载自 Scripta Mater. 99 (2015) 49，版权 2014，Acta Materialia Inc.，由 Elsevier Ltd. 出版，经 Elsevier 许可。], "/figures/fig_11_12.png", width: 96%)

近年来，研究已广泛考察了机械孪晶的可逆性及其对疲劳性能的积极作用。利用原位中子衍射技术（Xie 等，2018）以及对中断反向加载的 EBSD 分析（McCormack 等，2018），已对 TWIP 钢在循环载荷下孪生与退孪生的过程进行了直接观测。

Sawaguchi 等报道了 Fe–28Mn–6Si–5Cr–0.5NbC 形状记忆合金（SMA）预抛光表面在拉伸及随后压缩加载过程中所形成的表面浮凸发生了可逆变化（Sawaguchi 等，2006）。他们提出，该 SMA 的可逆变形特性可能改善其抗疲劳性能。然而，后续研究表明，其最佳化学成分与该 SMA 的化学成分并不相同。

图 11.13 给出了不同成分（x = 0–6）的 Fe–30Mn–(6-x)Si–xAl 合金在室温下、以 0.01 的总应变幅进行应变控制拉伸–压缩加载后的疲劳寿命（Nikulin 等，2013）。需注意，这些合金即为 11.4.2 节中讨论其拉伸行为的合金。Fe–30Mn–4Si–2Al TRIP 钢表现出最长的疲劳寿命（Nf），而 Fe–30Mn–6Si SMA 与 Fe–30Mn–3Si–3Al TWIP 钢的 Nf 值则低于前者。当变形温度升高时，SMA 也可表现出改善的 Nf。图 11.14 表示 Fe–28Mn–6Si–5Cr SMA 在 223 至 474 K 温度范围内、以 0.01 的总应变幅进行应变控制拉伸–压缩加载后的疲劳寿命。

#figimg("11.13", [Fe–30Mn–(6-x)Si–xAl 合金（$"x"$ = 0 至 6）在应变幅为 0.01 的循环拉伸–压缩载荷下的疲劳寿命。（转载自 Mater. Sci. Eng. A 587 (2013) 192，版权 2013，Elsevier B.V.，经许可。）], "/figures/fig_11_13.png", width: 83%)

#figimg("11.14", [疲劳寿命 a 与 0.2% 屈服强度 b 随变形温度的变化，并标注马氏体相变温度（Tasaki et al. 2016）。（转载自 Mater. Trans. 57 (2016) 639，版权 2016，日本金属学会，经许可转载）], "/figures/fig_11_14.png", width: 63%)

高锰钢疲劳寿命的成分与温度依赖性在接近 Md 温度附近变形时达到最大值。该温度区间的特征在于应变诱发马氏体形核，如 11.4.1 节所述。循环载荷下 ε-马氏体的累积体积分数缓慢增加，疲劳后断裂组织的显微结构呈现 γ/ε 双相。图 11.15b 给出了通过 SEM-EBSD 在 Fe–30Mn–4Si–2Al TRIP 钢上观察到的这种双相显微结构示例，而 Fe–30Mn–6Si SMA 上的单一 ε 相显微结构和 Fe–30Mn–3Si–3Al TWIP 钢上的单一 γ 相显微结构分别示于图 11.15a、c。

#figimg("11.15", [疲劳断裂试样的 EBSD-IPF 图 a、c、e 及相/晶界图 b、d、f：(a、b) Fe–30Mn–6Si；(c、d) Fe–30Mn–4Si–2Al；(e、f) Fe–30Mn–3Si–3Al。（转载自 Mater. Sci. Eng. A 587 (2013) 192，经 Elsevier B.V. 许可，版权所有 2013。）], "/figures/fig_11_15.png", width: 95%)

在这一温度下出现最高 $"N"_"f"$ 值的可能原因是 $gamma$ 相与 $epsilon.alt$ 相之间的吉布斯自由能差异很小。肖克利不全位错的剪切仅以原子穿过下层两个原子之间鞍点的方式进行，如图 11.4 所示，而相反方向的运动则被强烈禁止。然而，在不全剪切之后，反向剪切在反向加载下可以容易地发生。由于这种单向性，肖克利不全位错剪切在循环加载下产生了可逆性。但是，如果 $epsilon.alt$-马氏体的吉布斯能足够低，一旦 $epsilon.alt$-马氏体形成，它就不能逆向转变为奥氏体。也就是说，可逆马氏体相变要求热力学条件 $Delta "G" "lesssim" 0$。这种可逆孪生剪切在孪晶–退孪晶过程中也可以预期。然而，到目前为止，高于 $"M"_"d"$ 温度时的 $"N"_"f"$ 值低于低于 $"M"_"d"$ 温度时的 $"N"_"f"$ 值。这可能是由于在相对较高的 $"SFE"_gamma$ 值下，位错扩展宽度较窄，导致复杂的位错交互作用。

一种具有改善疲劳寿命的高锰钢新应用已被提出，用于建筑结构的抗震响应控制。钢制抗震阻尼器近来被用于通过弹塑性变形滞回将地震能量转化为热量来保护建筑物。基于本文所述的设计理念，开发了一种新型抗震阻尼合金 Fe–15Mn–10Cr–8Ni–4Si，目前已在一些大型建筑中使用（Sawaguchi 等，2016）。

== 11.6 结语

尝试以较为全面的方式描述高锰奥氏体钢中的塑性机制，并考虑多面体模型的畸变。从微观结构、热力学和晶体学角度讨论了塑性机制的选择规则、微观结构演化及其对拉伸和疲劳性能的影响。以具有不同 SFEγ 值的粗晶和无间隙 Fe–Mn–Si–Al 合金的拉伸和疲劳性能作为代表性示例。此处不涉及晶粒细化、析出和间隙元素的影响。尽管如此，本文重点强调的一些微观结构事件，例如不同 ε-马氏体变体交叉处的交叉剪切反应以及肖克利位错的可逆往复运动，对于设计高锰钢的力学性能和疲劳性能具有重要意义。

== 参考文献

#refitem([1], [Allain S, Chateau JP, Bouaziz O, Migot S, Guelton N (2004) Mater Sci Eng A-Struct Mater Prop Microstruct Process 387:158–162])

#refitem([2], [Andersson M, Stalmans R, ÅgrenJ (1998) Acta Materialia 46(11):3883–3891])

#refitem([3], [Balogh L, Ribárik G, Ungár T (2006) J Apple Phys 100(2):023512])

#refitem([4], [Barman H, Hamada AS, Sahu T, Mahato B, Talonen J, Shee SK, Sahu P, Porter DA, Karjalainen LP (2014) Metall Mater Trans A 45(4):1937–1952])

#refitem([5], [Bogers AJ, Burgers WG (1964) Acta Metall 12(2):255–261])

#refitem([6], [Bouaziz O, Allain S, Scott CP, Cugy P, Barbier D (2011) Curr Opin Sol Stat Mater Sci 15(4):141–168])

#refitem([7], [Bray DW, Howe JM (1996) Metall Mater Trans A 27A(11):3371–3380])

#refitem([8], [Brooks J, Loretto M, Smallman R (1979a) Acta Metall 27(12):1839–1847])

#refitem([9], [Brooks J, Loretto M, Smallman R (1979b) Acta Metall 27(12):1829–1838])

#refitem([10], [Byun TS (2003) Acta Mater 51(11):3063–3071])

#refitem([11], [Chalant G, Remy L (1980) Acta Metall 28(1):75–88])

#refitem([12], [Charles J, Berghezan A, Lutts A, Dancoisne PL (1981) Metal Progress 119(6):71–74])

#refitem([13], [Chen S, Rana R, Haldar A, Ray RK (2017) Prog Mater Sci 89:345–391])

#refitem([14], [Choi YW, Dong ZH, Li W, Schonecker S, Kim H, Kwon SK, Vitos L (2020) Mater Des 187:8])

#refitem([15], [Chowdhury P, Canadinc D, Sehitoglu H (2017) Mater Sci Eng: r: Rep 122:1–28])

#refitem([16], [Cohen JB, Weertman J (1963) Acta Metall 11(8):996–998])

#refitem([17], [Copley SM, Kear BH (1968) Acta Metall 16(2):227–231])

#refitem([18], [Cotes S, Guillermet AF, Sade M (1999) Mater Sci Eng A-Struct Mater Prop Microstruct Process 273:503–506])

#refitem([19], [Cotes SM, Guillermet AF, Sade M (2004) Metall Mater Trans A-Phys Metall Mater Sci 35A(1):83– 91])

#refitem([20], [Curtze S, Kuokkala VT (2010) Acta Mater 58(15):5129–5141])

#refitem([21], [Curtze S, Kuokkala VT, Oikari A, Talonen J, Hanninen H (2011) Acta Mater 59(3):1068–1076])

#refitem([22], [Das A (2015) Metall Mater Trans A 47(2):748–768])

#refitem([23], [De Cooman BC, Kwon O, Chin KG (2012) Mater Sci Technol 28(5):513–527])

#refitem([24], [De Cooman BC, Estrin Y, Kim SK (2018) Acta Mater 142:283–362])

#refitem([25], [Dumay A, Chateau JP, Allain S, Migot S, Bouaziz O (2008) Mater Sci Eng A-Struct Mater Prop Microstruct Process 483–84:184–187])

#refitem([26], [Fujita H, Mori T (1975) Scripta Metall 9(6):631–636])

#refitem([27], [Fujita H, Ueda S (1972) Acta Metall 20(5):759–767])

#refitem([28], [Grassel O, Frommeyer G, Derder C, Hofmann H (1997) J Phys IV 7(C5):383–388])

#refitem([29], [Grassel O, Kruger L, Frommeyer G, Meyer LW (2000) Int J Plast 16(10–11):1391–1409])

#refitem([30], [Gutierrez-Urrutia I, Raabe D (2012) Acta Mater 60(16):5791–5802])

#refitem([31], [Hadﬁeld RA (1888) Science 284–286 Hoshino Y, Nakamura S, Ishikawa N, Yamaji Y, Matsumoto S, Tanaka Y, Sato A (1992) Mater Trans JIM 33(3):253–262])

#refitem([32], [Idrissi H, Renard K, Ryelandt L, Schryvers D, Jacques PJ (2010) Acta Mater 58(7):2464–2476])

#refitem([33], [Idrissi H, Renard K, Schryvers D, Jacques PJ (2013) Philos Mag 93(35):4378–4391])

#refitem([34], [Jee KK, Jang WY, Baik SH, Shin MC, Choi CS (1997) Scripta Mater 37(7):943–948])

#refitem([35], [Kim J, De Cooman BC (2011) Metall Mater Trans A 42(4):932–936])

#refitem([36], [Kim H, Ha Y, Kwon KH, Kang M, Kim NJ, Lee S (2015) Acta Mater 87:332–343])

#refitem([37], [Lee YK, Choi CS (2000) Metall Mater Trans A-Phys Metall Mater Sci 31(2):355–360])

#refitem([38], [Lee TH, Shin E, Oh CS, Ha HY, Kim SJ (2010) Acta Mater 58(8):3173–3186])

#refitem([39], [Lee T-H, Ha H-Y, Kang J-Y, Moon J, Lee C-H, Park S-J (2013) Acta Mater 61(19):7399–7410])

#refitem([40], [Lee SJ, Han J, Lee S, Kang SH, Lee SM, Lee YK (2017) Sci Rep 7(1):3573])

#refitem([41], [Lee S-J, Fujii H, Ushioda K (2018) J Alloy Compd 749:776–782])

#refitem([42], [Lee S-J, Ushioda K, Fujii H (2019) Mater Charact 147:379–383])

#refitem([43], [Lu S, Li RH, Kadas K, Zhang HL, Tian YZ, Kwon SK, Kokko K, Hu QM, Hertzman S, Vitos L (2017) Acta Mater 122:72–81])

#refitem([44], [Mahajan S, Green M, Brasen D (1977) Metall Mater Trans A 8(2):283–293])

#refitem([45], [Mahajan S, Chin GY (1973) 5th Spring Meeting of the Metallurgical Society of AIME (abstracts only received)|5th Spring Meeting of the Metallurgical Society of AIME (abstracts only received) 47|ii+155])

#refitem([46], [Mahato B, Sahu T, Shee SK, Sahu P, Sawaguchi T, Komi J, Karjalainen LP (2017) Acta Mater 132:264–275])

#refitem([47], [Matsumoto S, Sato A, Mori T (1994) Acta Metall Mater 42(4):1207–1213])

#refitem([48], [McCormack SJ, Wen W, Pereloma EV, Tome CN, Gazder AA, Saleh AA (2018) Acta Mater 156:172–182])

#refitem([49], [Medvedeva N, Park M, Van Aken DC, Medvedeva JE (2014) J Alloy Compd 582:475–482])

#refitem([50], [Mori T, Fujita H (1980) Acta Metall 28(6):771–776])

#refitem([51], [Nakano J, Jacques PJ (2010) Calphad 34(2):167–175])

#refitem([52], [Nikulin I, Sawaguchi T, Tsuzaki K (2013) Mater Sci Eng A-Struct Mater Prop Microstruct Process 587:192–200])

#refitem([53], [Olson GB, Cohen M (1972) J Less Common Metals 28(1):107–118])

#refitem([54], [Olson GB, Cohen M (1976) Metall Trans A 7(12):1897–1904])

#refitem([55], [Otsuka H, Yamada H, Maruyama T, Tanahashi H, Matsuda S, Murakami M (1990) ISIJ Int 30(8):674–679])

#refitem([56], [Pierce DT, Bentley J, Jimenez JA, Wittig JE (2012) Scripta Mater 66(10):753–756])

#refitem([57], [Pierce DT, Jimenez JA, Bentley J, Raabe D, Oskay C, Wittig JE (2014) Acta Mater 68(15):238–253])

#refitem([58], [Remy L, Pineau A (1976) Mater Sci Eng 26(1):123–132])

#refitem([59], [Saeed-Akbari A, Imlau J, Prahl U, Bleck W (2009) Metall Mater Trans A-Phys Metall Mater Sci 40A(13):3076–3090])

#refitem([60], [Sato A, Chishima E, Soma K, Mori T (1982) Acta Metall 30(6):1177–1183])

#refitem([61], [Sawaguchi T, Kikuchi T, Ogawa K, Kajiwara S, Ikeo Y, Kojima M, Ogawa T (2006) Mater Trans 47(3):580–583])

#refitem([62], [Sawaguchi T, Nikulin I, Ogawa K, Sekido K, Takamori S, Maruyama T, Chiba Y, Kushibe A, Inoue Y, Tsuzaki K (2015) Scripta Mater 99:49–52])

#refitem([63], [Sawaguchi T, Maruyama T, Otsuka H, Kushibe A, Inoue Y, Tsuzaki K (2016) Mater Trans 57(3):283–293])

#refitem([64], [Schramm R, Reed R (1975) MTA 6(7):1345])

#refitem([65], [Shin S, Kwon M, Cho W, Suh IS, De Cooman BC (2017) Mater Sci Eng A-Struct Mater Prop Microstruct Process 683:187–194])

#refitem([66], [Sleeswyk AW (1962) Philos Mag 7(81):1597])

#refitem([67], [Sohn SS, Hong S, Lee J, Suh BC, Kim SK, Lee BJ, Kim NJ, Lee S (2015) Acta Mater 100:39–52])

#refitem([68], [Steinmetz DR, Japel T, Wietbrock B, Eisenlohr P, Gutierrez-Urrutia I, Saeed-Akbari A, Hickel T, Roters F, Raabe D (2013) Acta Mater 61(2):494–510])

#refitem([69], [Tasaki W, Sawaguchi T, Nikulin I, Sekido K, Tsuchiya K (2016) Mater Trans 57(5):639–646])

#refitem([70], [Tian X, Zhang YS (2009a) Mater Sci Eng A-Struct Mater Prop Microstruct Process 516(1–2):78–83])

#refitem([71], [Tian X, Zhang YS (2009c) Mater Sci Eng A-Struct Mater Prop Microstruct Process 516(1–2):73–77])

#refitem([72], [Tian X, Li H, Zhang Y (2008) J Mater Sci 43(18):6214–6222])

#refitem([73], [Tian L-Y, Lizarraga R, Larsson H, Holmstrom E, Vitos L (2017) Acta Mater 136:215–223])

#refitem([74], [Tian X, Zhang Y (2009) Mater Sci Eng A 516(1–2):73–77])

#refitem([75], [Venables JA (1962) Philos Mag 7(73):35–000])

#refitem([76], [Venables JA (1974) Philos Mag A 30:1165–1169])

#refitem([77], [Wang HJ, Wang H, Zhang RQ, Liu R, Xu Y, Tang R (2019) J Alloy Compd 770:252–256])

#refitem([78], [Xie Q, Chen Y, Yang P, Zhao Z, Wang YD, An K (2018) Scripta Mater 150:168–172])

#refitem([79], [Xiong RL, Peng HB, Si HT, Zhang WH, Wen YH (2014) Mater Sci Eng A-Struct Mater Prop Microstruct Process 598:376–386])

#refitem([80], [Yang JH, Wayman CM (1992a) Acta Metall Mater 40(8):2011–2023])

#refitem([81], [Yang JH, Wayman CM (1992b) Acta Metall Mater 40(8):2025–2031])

#refitem([82], [Yoo JD, Park KT (2008) Mater Sci Eng A-Struct Mater Prop Microstruct Process 496(1–2):417–424])

#refitem([83], [Zambrano OA (2016) J Eng Mater Technol-Trans ASME 138(4):9])

#refitem([84], [Zambrano OA (2018) J Mater Sci 53(20):14003–14062])

#refitem([85], [Zhang X, Sawaguchi T, Ogawa K, Yin F, Zhao X (2011a) Philos Mag Lett 91(9):563–571])

#refitem([86], [Zhang X, Sawaguchi T, Ogawa K, Yin F, Zhao X (2011b) Philos Mag 91(35):4410–4426])

#refitem([87], [Zhang X, Sawaguchi T (2018) Acta Materialia 143(Supplement C):237–247])
