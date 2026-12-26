#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#heading(level: 1, outlined: true, bookmarked: true)[第 7 章　Lu–Hf 同位素体系在矿床地质、成矿作用与矿产勘查中的应用]
#block(width: 100%, above: 0.1em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.2pt, fill: luma(55))[Kathryn Waltenberg]
]
#heading(level: 2, outlined: true, bookmarked: true)[摘要]
Lu-Hf 同位素系统与 Sm-Nd 同位素系统非常相似，可用于了解地壳演化和生长。地壳分异过程产生具有不同初始 Lu/Hf 值的储层，并且 #super[176];Lu 的放射性衰变导致储层之间的 #super[176];Hf/#super[177];Hf 随着时间的推移而发散。本章概述了 Lu-Hf 同位素系统的基本原理，并提供了几个案例研究，概述了该系统在矿物勘查和了解矿床形成过程中的实用性。当前同位素科学领域的快速发展意味着 Lu-Hf 系统的应用范围正在不断扩大，特别是在需要高精度、详细分析的情况下。

#heading(level: 2, outlined: true, bookmarked: true)[1 引言]

Lu-Hf 同位素系统的主要应用是追踪地壳随时间的演化和生长。其对区域成矿系统的直接应用包括但不限于通过添加富含相容元素的幼年地幔物质（例如大多数镍和铂族元素矿床和金伯利岩）而与地壳生长直接相关的矿化样式，以及在同位素不同地壳块之间的大范围构造界面上发育的矿化样式（例如斑岩铜-金和造山金矿床）。 Lu-Hf系统可用于同位素测绘和识别预期的地壳区块和边界，提供岩石圈的地球化学-地球物理综合视图，并充当“古地球物理”工具（Hartnady等，2018）来重建地壳和岩石圈随时间的变化。当与地质、地球化学、结构和地球物理数据集集成时，Lu-Hf 同位素系统可以成为完善成矿系统建模的强大工具（McCuaig 等，2010）并缩小一系列矿化类型的搜索空间。

Lu-Hf 同位素系统可用于跟踪地壳随时间的生长和演化，其方式与 Sm-Nd 同位素系统类似（Champion 和 Huston 2023）。 Lu-Hf 系统最重要的优点之一是能够测量单个锆石中的 Lu-Hf。这是可能的，因为锆石中高 Hf (1–2 wt%) 和低 Lu (ppm-ppb) 的组合确保了保存的（当今）Hf 同位素组成接近初始（结晶）值；它几乎不需要对放射性（结晶后）Hf 的向内生长进行校正。这也意味着 Lu-Hf 测量可以与 U-Pb 测量安全地联系起来，直接限制锆石的年龄。测量锆石上的 Lu-Hf 还可以与 U-Pb 之外的其他锆石测量直接集成（例如氧同位素和微量元素），从而可以在多个系统中对锆石进行“指纹识别”。

本章概述了 Lu-Hf 系统的基本原理，为勘查和成矿研究的应用提供基础。这包括更好地融入勘查计划，无论是通过设计新的数据收集活动及其解释，还是评估现有数据集的质量和影响。镥铪同位素数据在早期规划阶段非常有用，可以确定省份选择的搜索空间，并且根据感兴趣的商品和地质环境，在地区范围内也可能很有价值。

#heading(level: 2, outlined: true, bookmarked: true)[2 Lu–Hf 同位素与地球化学体系]

Lu-Hf 同位素系统基于 #super[176];Lu 到 #super[176];Hf 的 β 衰变，半衰期约为 370 亿年（Söderlund 等人，2004 年）。镥和铪在地壳形成过程中的分馏方式不同（Vervoort 2014）。在地幔熔融过程中，Hf比Lu更不相容，因此相对于Lu，分馏过程使地壳中的Hf富集，并且不同的地壳储层（例如大陆与海洋）呈现出不同的Lu-Hf同位素特征。随着 #super[176];Lu 衰变，相对于非放射性和稳定的 #super[177];Hf 同位素，具有较高 Lu/Hf 的储层将具有相应较高的放射性 #super[176];Hf 丰度（方程 1；图 1）。

Hf 同位素界普遍同意 #super[176];Lu 衰变常数值为 1.867 × 10#super[−11]; yr#super[−1];（Scherer 等人，2001 年；Söderlund 等人，2004 年；Thrane 等人，2010 年）。然而，较早发表的文献可能使用替代的衰变常数（例如，Sguigna 等人，1982 年；Bizzarro 等人，2003 年）。当编译来自不同来源的数据时，应确认每个作者对衰减常数的选择。这对于较老的地体或高 Lu 样本尤其重要，因为 #super[176];Lu 衰变会积累更多的 #super[176];Hf。

Hf同位素组成演化的具体方程为：

#eqn("1", $ (frac(""^176 H f, ""^177 H f))_(n o w) = (frac(""^176 H f, ""^177 H f))_0 + frac(""^176 L u, ""^177 H f) (e^(lambda t) + 1) $)

其中 #super[176];Hf/#super[177];Hf 和 #super[176];Lu/#super[177];Hf 是当前（测量）值，(#super[176];Hf/#super[177];Hf)#sub[0]; 是过去时间 t 的初始 Hf 同位素组成，λ 是 #super[176];Lu 的衰变常数。

地壳分异过程产生具有不同初始 Lu/Hf 值的储层，并且 #super[176];Lu 的衰变将导致储层之间的 #super[176];Hf/#super[177];Hf 随着时间的推移而发散。然而，#super[176];Lu的半衰期长意味着储层之间的同位素变化通常很小，区分它们需要很高的分析精度和准确度。

#heading(level: 3, outlined: true, bookmarked: true)[2.1 εHf（εHf）]

随着时间的推移，同位素 #super[176];Hf 在所有储层中不断积累，因此相同的 #super[176];Hf/#super[177];Hf 值在不同的地质时期和不同的地质背景下可能有非常不同的解释。 εHf 参数根据球粒状均匀储层 (CHUR) 的值对 #super[176];Hf/#super[177];Hf 值进行归一化，后者用作大块地球 #super[176];Hf/#super[177];Hf 的估计。该系统比同位素比更容易使用，因为 #super[176];Hf/#super[177];Hf 的差异在小数点后第四位具有地质意义。计算某个时间 (t) 的 εHf 的公式为：

#eqn("2", $ upright(epsilon) "Hf"_("t") = 1 0^4 times thin [(""^176 "Hf" /""^177 "Hf")_("sample" thin " t") / (""^176 "Hf" /""^177 "Hf")_("CHUR" thin " t") - 1] $)

#heading(level: 3, outlined: true, bookmarked: true)[2.2 模型年龄]

与 Sm-Nd 系统一样，可以根据 Lu-Hf 数据计算地壳储层的模型年龄，以估计自地幔提取以来的时间（即地壳形成事件）。为了推断这些模型年龄，必须做出几个假设，因此重要的是不要将它们与准确、精确地确定具有地质意义的岩石形成事件年龄（例如火成结晶 U-Pb 或 Ar/Ar 年龄）相混淆。模型年龄是对平均地幔提取年龄的估计，并不直接确定地质事件的年代，因此它们应主要用作比较岩石套件的岩石成因工具（Spencer 等人，2020）。

最简单的模型年龄类型是单阶段模型年龄，它假设样本是直接从地幔中提取的，并且从那时起就演变为一个封闭系统，并且所分析材料的 Lu/Hf 值反映了大块岩石的值。这是通过利用测量的#super[176];Lu/#super[177];Hf和#super[176];Hf/#super[177];Hf在时间上向后追踪直至截取耗尽地幔模型曲线来计算的（图1）。在这种情况下，没有必要知道岩石的结晶年龄。这种方法存在重大问题，特别是在测量锆石中的 Lu-Hf 时，因为锆石对 Lu 和 Hf 的分馏非常强烈，导致锆石中的 Lu/Hf 可能比形成锆石的原岩低几个数量级。结果是，根据锆石计算的 Hf 单阶段模型年龄始终是从地幔中提取伴生地壳的模型年龄的最小估计值。

#fig("1", [(a) #super[176];Hf/#super[177];Hf 和 (b) epsilon-Hf (εHf) 图显示了 Lu-Hf 同位素系统应用于锆石测量的主要原理。为了计算结晶 (εHf#sub[t];) 时的 #super[176];Hf/#super[177];Hf (a) 或 εHf (b)，对锆石 (Hf/Hf)#sub[zrn,0]; 测量的 #super[176];Hf/#super[177];Hf 进行校正，以校正自结晶以来基于 #super[176];Lu/#super[177];Hf 的放射性 #super[176];Hf 的向内生长锆石。为了计算单阶段模型年龄 (TDM)，需要外推这一趋势，直到它与耗尽地幔 (DM) 曲线相交。两阶段模型年龄 (T2DM) 使用对源的 #super[176];Lu/#super[177];Hf 成分的估计来从结晶事件推断到耗​​尽的地幔截距。 CHUR，对大块地球成分的估计继续累积 #super[176];Hf 作为 #super[176];Lu 丰度的函数。在 εHf 图 (b) 上，CHUR 在整个地球历史中被定义为零。 \[Hf/Hf\]#sub[CHUR,0]; 是目前 CHUR 的 #super[176];Hf/#super[177];Hf。 \[Hf/Hf\]#sub[DM,0]; 是现今（t=0）贫乏地幔的 #super[176];Hf/#super[177];Hf。], "ch07_fig01.jpg", width: 14.45cm)

两阶段模型年龄可以更好地近似地幔提取时间（地壳停留年龄），其中测量的同位素比率以与单阶段模型年龄相同的方式及时追溯到锆石结晶时间，此时原岩或源区的估计 Lu/Hf 用于计算与贫化地幔曲线的交点（图 1）。这给出了更合理的模型年龄估计，特别是在使用锆石的测量值时，但它也需要更多的假设。

首先，岩石（或分析的矿物颗粒）的年龄必须得到很好的限制。对于含锆石岩石来说，这通常很简单，因为 U-Pb 年龄通常是在相同的锆石上确定的，可以预先确定，也可以与 Lu-Hf 同位素测量同时确定。

其次，有必要为前体源材料分配初始 Lu/Hf 值。鉴于这些来源通常在形成现有岩石或矿物的地壳分异过程中被破坏或显着改变，因此可能很难适当地表征它们的 Lu/Hf，特别是当这些来源混合或在深处时。块体 #super[176];Lu/#super[177];Hf 通常被指定为 0.015（Griffin 等人，2002 年），该值是根据平均大陆地壳估计的，尽管其他研究人员使用基于不同来源的其他证据或模型的其他值，例如镁铁质或长英质地壳（Amelin 等人，1999 年；Kemp 等人，2006 年；Vervoort 和 Kemp，2016 年）。

第三，随着时间的推移，有多种关于耗尽地幔成分的模型，以及其他建议的源区，例如类似于岛弧地壳的源区（Dhuime等人，2011年；Vervoort和Kemp，2016年）。

由于用于估计模型地幔演化曲线的不同方法之间存在很大差异，读者应仔细了解作者报告的方法及其原因，特别是在编译来自多个来源的数据时。图 1 显示了两种模型年龄之间的潜在差异。在最近的文献中，两阶段模型年龄非常受欢迎，以至于该模型年龄的归属符号通常是 TDM，这很容易与单阶段模型年龄符号混淆。

#heading(level: 3, outlined: true, bookmarked: true)[2.3 Hf同位素演化模型]

随着更多的 #super[176];Hf 通过 #super[176];Lu 的衰变积累，地球储层的同位素组成也发生变化（图 1）。这意味着不同时间从地幔储层提取的物质具有不同的同位素组成。正是这些差异构成了表征地壳和地幔岩石圈性质的 Lu-Hf 系统的基础。

当从贫乏地幔源中提取熔体并在较浅的位置就位时，该材料的同位素组成位于贫乏地幔曲线上，并且由于其放射性 #super[176];Hf 相对于非放射性 #super[177];Hf 的比例较高，因此被认为是“放射性”。一些作者还将这些作品描述为“少年”。相比之下，如果熔体是从地壳衍生的材料中提取的，相应的术语是“非放射性的”和“进化的”。

图 2 显示了地质过程影响 #super[176];Hf/#super[177];Hf 和 eHf 的各种方式的综合。地壳-地幔分异开始于早期地球，图中以 CHUR 和耗尽地幔曲线的初始分歧为标志。在 t#sub[1]; 位置，贫化地幔中的部分熔融产生了新的地壳。如果在此之后不再有来自地幔的物质添加到地壳中（即地壳稳定或内部改造），则提取的地壳材料只会积累与其 #super[176];Lu 丰度成比例的 #super[176];Hf。如果 t#sub[2]; 时耗尽的地幔中存在第二次部分熔融事件，则 t#sub[1]; 和 t#sub[2]; 事件的地壳之间的任何混合都将在两种同位素组成之间产生 εHf 中间值。

#fig("2", [Epsilon-Hf (εHf) 图显示了影响 Hf 同位素特征的广义地质过程。直接源自枯竭地幔源的物质将在提取时沿着枯竭地幔曲线掉落。由于这种材料存在于地壳中，其 Hf 成分相对于耗尽的地幔将变得非放射成因，并且这些地壳来源的重熔将具有 εHf 特征，该特征沿着灰色阴影条所示的相同轨迹。在不同时间从地幔中提取的多个源之间的混合导致了各个源之间的中间εHf，其精确特征是不同源的比例和Hf含量的复杂函数。], "ch07_fig02.jpg", width: 15.40cm)

解释这些类型事件的信心源于 Lu-Hf 系统非常强大的事实，特别是在锆石中（Cherniak 和 Watson 2003）。这是因为锆石本身通常很坚固：坚硬、难熔且抗蚀变，因此能够在沉积、变质甚至某些火成岩过程中保持完整。相比之下，大块岩石的 Lu-Hf 同位素系统更容易受到风化或蚀变相关的同位素扰动。

并非所有对 εHf 的影响都来自地质来源。分析和数据简化工件可能会引入不反映地质过程的明显趋势。 Vervoort 和 Kemp (2016) 以及 Spencer 等人。 (2020) 详细概述了收集 Lu-Hf 同位素数据中的许多潜在陷阱和问题，以及避免这些问题的分析和解释方法的建议。

#heading(level: 2, outlined: true, bookmarked: true)[3 分析方法]

Lu-Hf 同位素系统反映了与 Sm-Nd 系统类似的地质过程，但历史上更难以测量（Vervoort 2014）。块体岩石 Lu-Hf 系统学的解释方式与 Sm-Nd 系统学的解释方式基本相同（Kinny 和 Maas 2003；Vervoort 2014）。

地球材料中 Lu 和 Hf 的丰度较低，同位素比率的微小差异标志着地质上的显着变化，以及对感兴趣的同位素的大同量异位素干扰，给精确同位素测量带来了困难（Halliday 等人，1995）。热电离质谱 (TIMS) 是第一个用于收集高精度大块岩石 Lu-Hf 数据的技术（Patchett 和 Tatsumoto 1980；Patchett 等人 1982；Corfu 和 Noble 1992），但 Hf 的高电离势使这些测量变得困难（Vervoort 2014）。锆石的高 Hf 含量使得矿物分离分析比全岩石分析更容易（Kinny 和 Maas 2003）。随着电感耦合等离子体质谱 (ICP-MS)，特别是多接收器 (MC) 功能（Walder 和 Freedman 1992；Halliday 等人 1995；Blichert-Toft 和 Albarède 1997）和激光烧蚀 (LA) 功能（Thirlwall 和 Walder 1995；Woodhead 等人 2004）变得更加容易使用， Lu-Hf体系急剧增加。

Lu-Hf 数据现在最常规地通过激光烧蚀微分析来收集（Kinny 和 Maas 2003），它可以与适当确定时间校正参数所需的年龄信息密切相关（Amelin 等人，1999 年、2001 年；Gerdes 和 Zeh 2006 年）。微量分析还可以更好地了解单个样品中的多种成分如何影响同位素特征，从而了解样品的历史（Woodhead 等人，2004 年；Mole 等人，2014 年；Kirkland 等人，2015 年）。数据收集非常快，但是除了全岩石分析的破碎步骤之外，样品制备还涉及矿物分离和制备颗粒支架，并且需要进一步的矿物表征技术，例如阴极发光成像（Kinny 和 Maas 2003）。

LA-MC-ICP-MS 分析能够快速（每次分析大约 1–2 分钟；Thirlwall 和 Walder 1995；Woodhead 等人 2004）从单个矿物中收集数据，同时对非常少量的材料进行采样（通常直径低于 100 µm 的烧蚀坑，每秒挖掘 0.5–1.0 µm；Kinny 和 Maas 2003）。通过针对单个矿物颗粒，可以从“分解”岩石的不同成分中获得额外的见解。本章介绍的几个案例研究都利用了这种能力。

激光烧蚀分析越来越受益于分流技术，从目标矿物烧蚀的材料可以被“分离”，并引导至多个质谱仪系统进行同时测量。这允许使用多接收器质谱仪真正同步采集 Lu-Hf，同时使用第二个质谱仪测量 U-Pb 和微量元素（Woodhead 等人，2004 年；Yuan 等人，2008 年）。这不仅是因为数据更加丰富，而且还可以实时评估 Lu-Hf 分析质量。氧同位素分析通常还与 Hf 和 U-Pb 分析配合使用，并提供有关蚀变和地壳再循环过程的信息（Valley 2003；Kemp 等人 2007；Harrison 等人 2008）。这些氧分析通常在激光分析之前通过离子探针完成。

Lu-Hf 数据收集的技术方面（例如灵敏度改进、井下分馏和质量数 176 处的三重干扰的分辨率）已由其他作者进行了彻底审查（例如，Kinny 和 Maas 2003；Fisher 等人 2014；Vervoort 和 Kemp 2016；Spencer 等人 2020）。这些评论对 Lu-Hf 分析的功效和缺陷进行了有用的讨论，还提供了确定数据质量和帮助解释各种数据趋势的进一步标准——并非所有这些都具有地质意义。其他论文介绍了通过 LA-ICP-MS 对锆石进行 Hf 分析的细节（Amelin 等人，2000 年；Woodhead 等人，2004 年；Xie 等人，2008 年；Yuan 等人，2008 年；Gerdes 和 Zeh，2009 年）。

#heading(level: 2, outlined: true, bookmarked: true)[4 Lu-Hf同位素系统的地质应用]

对岩浆岩或矿物的分析可用于描述地壳块体随时间变化的特征（Mole 等人，2014 年；Cross 等人，2018 年；Waltenberg 等人，2018 年），并可识别地下源区（Flowerdew 等人，2009 年；Dolgopolova 等人，2013 年）。还可以研究地球物理和古热异常的含义和起源（Hartnady 等人，2018 年；Siegel 等人，2018 年；Waltenberg 等人，2018 年）。 Lu-Hf 同位素系统可用于了解热液系统中含矿流体的起源（Westhues 等，2017）。此外，Lu-Hf同位素分析可以确定金属传输途径以及岩浆过程引起的矿化机制（Murgulov等人，2008年；Mole等人，2014年；Kirkland等人，2015年）并完善成矿系统模型（Hou等人，2015年；Kirkland等人，2015年）。

变质锆石的分析可以揭示有关变质过程中流体来源的信息。如果变质域具有不同的 Hf 特征，这可能表明变质流体的外来来源，包括地幔衍生流体的可能性。如果特征与早期岩浆域相同，则变质物质的来源更有可能是近端的（例如 Wu 等人，2009 年；Kirkland 等人，2015 年）。

应用于矿物分离的 Lu-Hf 系统的优势之一是即使原始岩石的特征因风化和侵蚀而丧失，也能够检索化石同位素信息。对碎屑矿物（例如锆石）的镥-铪研究可以调查碎屑的来源，并且特征矿物可以用作检测附近可能的侵入物的指标，例如从附近溪流流域的金伯利岩中提取的锆石（Griffin 等人，2000 年；Belousova 等人，2001 年；Batumike 等人，2009 年）。对流域内碎屑物质的分析可用于调查整个来源光谱，并缩小目标区域的范围。同位素“指纹”可用于将沉积物与岩浆数据库进行匹配，以确定来源，并关联沉积盆地（Doe 等，2013）。这还可以通过在同一锆石上收集 O 同位素和分流 U-Pb 和痕量元素来扩展，以更详细地表征来源（例如，Belousova 等人，2002 年；Griffin 等人，2006 年；Lu 等人，2016 年；Purdy 等人，2016 年）。

#heading(level: 2, outlined: true, bookmarked: true)[5 目标材料与矿物]

Hf 同位素测定的主要方法是通过 MC-ICPMS 方法分析锆石。由于两种元素具有相同的电荷和相似的离子半径，锆石取代了其结构中 Zr 位点中的 Hf——大多数陆地锆石含有 0.5-2.0 wt% HfO#sub[2];（Speer 和 Cooper 1982），使得锆石成为大多数岩石中 Hf 的主要宿主（Kinny 和 Maas 2003）。锆石还排除 Lu，使其成为 Lu-Hf 同位素研究的理想选择（Amelin 等人，1999）。因为它如此有效地结合了 Hf，所以锆石形成时的原始 #super[176];Hf/#super[177];Hf 在锆石晶体中得到了很好的保存，并且对于内生的 #super[176];Hf 只需要进行少量修正（Kinny 和 Maas 2003）。这意味着锆石保留了“化石”同位素标记，可用于确定锆石生长时的 Hf 同位素组成。锆石对于表征一系列岩石形成过程（包括岩浆、变质和碎屑过程）提供了丰富的信息（Kinny 和 Maas 2003；Vervoort 等人 1996）。单个锆石颗粒通常具有复杂的分区结构，可以牢固地保留继承的核心以及岩浆和变质的过度生长，这可以限制锆石和母岩的生长——这是锆石在地质年代学和同位素研究中如此受欢迎的矿物的主要原因之一。

金红石 LA-ICPMS 分析方法已开发用于火成岩、变质岩和碎屑应用（例如，Choukroun 等人，2005 年；Zack 等人，2011 年；Ewing 等人，2014 年）（Luvizotto 等人，2009 年；Ewing 等人，2011 年）。尤因等人。 (2011) 记录了来自同一岩石的锆石和金红石 Hf 数据的示例，记录了变质 P-T-t 历史不同部分的信息，并表明这两种矿物提供了有关变质作用的补充信息。尤因等人。 (2014) 证明，即使在变质过程中发生溶解-再沉淀事件，金红石也能保留 #super[176];Hf/#super[177];Hf，前提是金红石不被另一种矿物（如钛铁矿）取代。这些作者提出，金红石可能在变质锆石有限的超高温变质岩以及其他贫锆岩岩性中特别有用。

同样，通过 LA-MC-ICPMS 方法进行斜锆石分析也已得到发展（Xie 等人，2008 年；D'Abzac 等人，2016 年），这些技术已应用于沉积物中的斜锆石颗粒（例如，Schärer 等人，1997 年；Bodet 和 Schärer，2000 年）和火成岩应用（Söderlund 等人，2005 年， 2006）。与锆石一样，斜锆石的结构中含有很少的 Lu（Söderlund 等人，2005 年），因此由于结晶而对 #super[176];Hf 向内生长的修正同样很小。斜锆石很少保留遗传性，并且岩浆岩中的种群主要是同生的，因此分析具有复杂历史的二氧化硅不饱和样品中的斜锆石而不是锆石可能有利于从岩石中检索明确的岩浆 Lu-Hf 特征。

本章重点介绍 Lu-Hf 作为同位素示踪剂的使用，但包含母体 (#super[176];Lu) 同位素的矿物也可用作地质年代计（例如磷灰石、石榴石、硬铝石；Vervoort 2014）。 Vervoort (2014) 概述了 Lu-Hf 系统的地质年代学应用。

#heading(level: 2, outlined: true, bookmarked: true)[6 Lu-Hf同位素系统在矿床研究与勘查中的应用]

地壳块的性质和构造对于了解矿床形成的地点和时间至关重要。目前，Lu-Hf同位素数据在矿产勘查中的主要价值在于集中搜索空间，并指导勘查范围从已知矿化区域延伸。深部地壳和岩石圈的结构是对Lu-Hf同位素特征的主要控制，也是对许多矿床的出现的强有力的控制。地球物理技术可用于对这些地下区域当前的构造进行成像，但同位素方法意味着可以随时间绘制地壳块和岩石圈结构图（Champion 和 Huston 2016，2023）。

一些研究表明，年轻地体的同位素特征与岩石圈厚度之间存在密切联系（例如，Nash 等人，2006 年；Zhu 等人，2011 年；Yang 等人，2014 年；Hou 等人，2015 年），但同位素信息在较古老的地区（例如澳大利亚、加拿大）尤其有价值，因为这些地区矿床形成期间的环境和地壳构造与现代地球显着不同。 Sm-Nd 和 Lu-Hf 等同位素系统可用作古地球物理工具（Hartnady 等，2018），以重建地球的动态历史并将矿化置于同期背景下。即使预先存在的材料可能已经丢失或无法访问，预先存在的材料的同位素特征也会被保留。

Lu-Hf 系统直接应用于矿床规模问题是一个新兴领域，公开的案例研究并不多。然而，更大规模的研究对探索者来说很有价值，就像区域地球物理数据集提供背景一样。区域研究很有用，因为它们提供了“基线”数据，可以与营地规模的结果进行比较。例如，在非放射成因的旧地壳区域中识别出异常放射成因的εHf可能表明该区域有地幔来源的输入，从而增加了特定类型矿化的潜力。研究同位素特征的时间变化可能表明地幔输入的周期，并使勘查者能够缩小感兴趣的时间窗口并限制矿化的时间。关键是要牢记成矿系统方法（McCuaig 等，2010）、感兴趣的矿床类型需要哪些成分，以及如何用同位素表达这些成分。

以下案例研究的前三个展示了 Lu-Hf 同位素系统在理解成矿作用方面的一些应用，并强调了 Lu-Hf 同位素与岩石圈厚度和边界之间的密切联系，这两者都强烈影响矿物的赋存和赋存。第四个案例研究展示了应用于碎屑矿物的 Lu-Hf 同位素系统作为金伯利岩矿床探路者的力量。

#heading(level: 3, outlined: true, bookmarked: true)[6.1 岩石圈对拉萨地体成矿样式的控制]

Lu-Hf 同位素系统有助于了解岩石圈特征的区域趋势以及由此产生的岩浆相关系统的矿物潜力。侯等人。 (2015) 整理了新发表的 LA-ICP-MS 锆石 Hf 和其他地球化学数据，以研究为什么岩浆热液矿床出现在特定的构造环境中。这些作者制作了喜马拉雅-西藏造山带拉萨地体的 Hf 模型年龄图，该图证明了侏罗纪-中新世期间形成的几种矿化类型的出现与矿化相关火成岩的 Hf 特征之间的相关性。

Hf 模型年龄图在三个不同的东西向地壳块之间有所不同——中央元古代微大陆，北部和南部有显生宙边界（图 3）。 Hf 数据还表明存在两个横切所有三个区块的隐蔽的南北走向岩石圈尺度断层。作者认为，这些块体和断层的构造对拉萨地体各种岩浆热液矿床的形成具有一级控制作用。

#fig("3", [拉萨地体的两阶段模式年龄图。经侯等人许可转载。 （2015）；版权所有 2015 经济地质学家协会。这些地图显示了矿床与地下区域之间的密切空间关系以及 Lu-Hf 同位素绘制的边界。中央元古代微大陆（蓝色）的南北边界是两个显生宙地块（红黄色），Hf 数据（n=4762 分析）也表明存在两个横切地块的隐藏的南北向岩石圈尺度断层（白色虚线）。矿床的位置与特定同位素特征的块体或可能表明岩石圈薄弱区域的同位素边界密切相关。 A、B 和 C 表示作者根据 Hf 模型年龄的空间差异对三个领域的划分。 NLS = 拉萨北部地下，CLS = 拉萨中部地下，SLS = 拉萨南部地下，BNSZ = 班公-怒江缝合带，IYZSZ = 印度河-雅鲁藏布江缝合带，SNMZ = 狮泉河-纳木措混杂岩带，LMF = 洛巴堆-米拉山断裂带。红线表示中新世正断层系统；白色虚线表示推断的基底断层。], "ch07_fig03.jpg", width: 15.40cm)

侯等人。 (2015) 解释说，该地区的许多矿床类型形成于地体边缘和岩石圈尺度断层附近（以铪同位素梯度最高的区域表示），因为这些结构薄弱的区域促进了地幔衍生物质的传输，以提供形成矿床所需的金属和热/能量输入。幔源岩浆通过岩石圈断层上升，为夕卡岩铁铜矿床提供金属来源，而远离地体边界，缺乏构造管道限制了幔源物质的输送，因此夕卡岩铁铜矿床的潜力较低。

作者还证明，当矿床远离边界和主要断层时，主要矿化类型会根据地壳的年龄和特征而变化。斑岩铜系与相对年轻的地壳（T2DM \< 1200 Ma）相关，但以钼为主的斑岩系出现在较古老的地壳（T2DM \> 1200 Ma）中。 Fe-Cu 矽卡岩与年轻的地壳相关，但纯铁矽卡岩与较老的地壳相关性更强。与花岗岩有关的铅锌矿床与较古老的地壳块有关。除了空间相关性之外，作者还证明了高锆石εHf区域的许多岩石都富含Cu（图4）。

#fig("4", [拉萨地体火成岩的全岩铜含量与锆石 εHf 的关系。经侯等人许可转载。 （2015）；版权所有 2015 经济地质学家协会。新生岩石往往含有最高的铜含量，这表明正 εHf 值与铜矿化潜力增加之间存在联系。], "ch07_fig04.jpg", width: 15.40cm)

来自锆石的成对 Lu-Hf 和 U-Pb 年龄数据使进一步的时间约束能够应用于构造重建和地壳演化模型，包括地壳改造时期和地幔输入地壳的时期。将同位素信息整合到重建中可以更好地了解拉萨地体的形成过程（Zhu et al. 2011；Hou et al. 2015），并开发其矿化的地球动力学模型（Hou et al. 2015）。

#heading(level: 3, outlined: true, bookmarked: true)[6.2 注意事项与考量]

侯等人。 (2015) 表明 Lu-Hf 同位素系统可用作绘图工具来识别不同特征和起源的地壳块，并且这些块之间的边界往往是重要的矿化主体。这项研究展示了高数据密度（总共 4762 项分析）对于了解地体之间细微差异的能力。这个例子还表明，没有单一的“黄金”铪特征可供寻找——矿化可以发生在古老或年轻的地壳中，但不同的类型往往发生在特定地壳特征的区域。 Hf 同位素特征的相对差异与绝对同位素值一样重要——同位素梯度可以指示最有前景的区域，因为它们与充当地幔衍生物质管道的岩石圈尺度断层相关。在进行更局部或营地规模的研究时，地体的背景同位素特征将是需要考虑的重要信息。

侯等人。 (2015) 使用 εHf 和模型年龄 (TDM) 图说明了 Hf 签名；然而，使用 εHf 参数进行绘图并不被认为是比较不同年龄样本之间同位素特征的最佳实践，因为 εHf 值与时间无关（图 1）。 #super[176];Hf/#super[177];Hf 中地幔源的贫化持续增加，这意味着相同的 εHf 绝对值在不同时间可能具有不同的含义。如果所分析的岩石存在显着的年龄变化，则更可靠的方法是使用 T2DM（Champion 和 Huston 2016）。

#heading(level: 2, outlined: true, bookmarked: true)[7 绘制随时间变化的岩石圈演化图及其对镍矿化的影响]

前面的中生代-新生代例子说明了Lu-Hf同位素、岩石圈结构和金属进入地壳的迁移之间的密切关系。同位素表征还提供了对岩石圈过程的独特见解。如果火成岩侵位时的岩石圈结构得以保留，同位素测绘和地球物理成像技术之间就有很强的联系。在较古老或动态的地体中，当前的配置可能与过去的配置非常不同，同位素可以随着时间的推移保留配置的特征，包括矿化前、同位素或矿化后。这种重建过去配置的能力可以帮助指导矿物勘查和目标定位（Champion 和 Huston，2016 年；Collins 等人，2011 年；Mole 等人，2014 年）。

摩尔等人。 (2014) 在西澳大利亚东部金矿省进行了锆石 LA-ICP-MS Lu-Hf 同位素研究，以了解岩石圈的同位素结构和演化，从而了解对科马提岩火山活动和相关镍矿产的控制。铪同位素数据用于生成该地区的一系列同位素时间切片。空间和时间上的同位素变化被解释为反映了总体岩石圈结构。研究人员发现，在3050-2820 Ma的时间间隔内存在两个较古老的地壳块体和一个较年轻的地壳块体，这些块体的构造控制了2.9 Ga的福里斯塔尼亚和约翰斯顿湖绿岩带中科马提岩的侵位位置（图5）。 2820-2720 Ma 时间切片为东部金矿地壳块以及其他两个新块和三个先前存在的块的形成提供了证据。这一时期被解释为与显着的地壳改造和最小的科马提岩侵位有关。 Mole等人确定的第三个时间片（2720-2600 Ma）。 (2014) 与最大体积的科马提岩侵位时间一致 (c. 2.7 Ga)，其特征是仅存在两个主要地壳块——东部金矿区和西部 Yilgarn。在科马提岩生成的两个时期（2.9 Ga 和 2.7 Ga），火山活动仅限于放射成因（新生）地壳块和边缘。

#fig("5", [Yilgarn Craton 的 εHf 绘图。经 Mole 等人许可转载。 （2014）；版权所有 2014 美国国家科学院。年龄为3050-2820 Ma的锆石子集在整个克拉通范围内表现出变化，反映了此时不同地壳块体的配置。 (A) 科马提岩位置与放射性（幼体）εHf 之间的关系。 (B) 此时地壳块的解释构造；一个年轻的东西向地块将两个改造地壳块分开。每个区域的概率密度图显示为插图。], "ch07_fig05.jpg", width: 15.40cm)

摩尔等人。 （2014）绘制了随时间变化的岩石圈构造，并为 Forrestania、Johnston 湖和 Kambalda 的 Ni 营地的生成生成了地球动力学模型（图 6）。这些模型以及来自岩浆岩地质年代学和地球化学的补充证据，根据放射性同位素特征推断出薄岩石圈的存在，并提出这些薄岩石圈区域促进了源自地幔的科马提岩岩浆金属上升到上地壳。

#fig("6", [右安密地体南部 2.9 Ga 剖面解释。经 Mole 等人许可转载。 （2014）；版权所有 2014 美国国家科学院。 (A) 根据图 5 和横截面 A-A' 的位置，绘制 3050–2820 Ma 年龄范围内分析的测量 εHf 值。 (B) 海顿区块和约翰斯顿湖区块之间的同位素横截面。两个区块的平均铪同位素特征明显不同，界面被解释为两个区块之间的克拉通边缘。 (C) 解释了 c 处的岩石圈结构。 2.9 Ga 根据同位素结果解释。两个地壳块体交界处与羽流相关的延伸促进了科马提岩的喷发，并且金属优先沉积在岩石圈较薄的约翰逊湖地块的地壳中。], "ch07_fig06.jpg", width: 15.40cm)

#heading(level: 3, outlined: true, bookmarked: true)[7.1 注意事项与考量]

摩尔等人。 (2014) 结合 U-Pb 和 Lu-Hf 同位素来绘制随时间变化的古代克拉通边界，并跟踪太古代地壳的逐渐发展。最早的克拉通结构已不复存在，但与这些结构相关的同位素特征和矿化作用仍然完好无损。本研究中使用的锆石 LA-ICP-MS 方法放大了同位素回顾时间的能力。可以针对一系列不同的锆石生长周期，并使用它从单个样本中获取事件的时间序列。摩尔等人。 (2014) 指出分析样品中存在丰富的继承锆石，这不仅可以提取岩浆群的同位素（单独考虑的岩浆数据类似于该地区的全岩 Sm-Nd 数据），还可以提取保留在继承锆石群中的早期岩浆事件的同位素特征。这种方法在这里特别有价值，因为直接暴露年龄超过c的花岗岩。 2800 Ma 在该地区很少见（Mole et al. 2014）。有一个隐含的假设，即继承的物质是从相对本地的来源到就位的火成岩体，并且在并入岩浆之前没有横向输运。

必须做出妥协以降低多点分析数据的复杂性，以实现有意义的空间描绘。这种简化的选择（例如，均值与中位数、εHf 与 T2DM）可能会对数据的后续解释产生重大影响。摩尔等人。 （2014）使用了每个人群的中值，但在其补充材料中提供了一系列其他描述。这些图表明，一系列数据缩减技术的总体趋势保持不变，但重要的是提醒我们，数据描绘的决策有可能影响同位素解释。

#heading(level: 2, outlined: true, bookmarked: true)[8 Tropicana 区域的变质作用和金矿化]

柯克兰等人。 (2015) 研究了澳大利亚 Yilgarn 克拉通东缘奥尔巴尼-弗雷泽造山带风化层覆盖的太古宙 Tropicana 地带金矿形成的潜在模型。他们应用锆石 LA-ICP-MS Lu-Hf 分析、锆石 SIMS U-Pb 和黄铁矿 TIMS Re-Os 地质年代学以及全岩地球化学来了解 Tropicana 区域内发生的金矿化情况，并与邻近的资源丰富的东部金矿省进行比较。

作为奥尔巴尼-弗雷泽造山带的组成部分，高品位的纯康纳带保留了复杂的元古代热历史。柯克兰等人研究的岩石。 (2015) 主要是麻粒岩相片麻岩，以 sanukitoids 为原岩。柯克兰等人。 (2015) 使用微分析 U-Pb 和 Lu-Hf 分析技术从这些岩石中锆石的变质、岩浆和继承区域中提取信息，以表征分馏事件，并与其他岩石圈块体进行比较。

柯克兰等人。 (2015) 发现 Tropicana 区域和东部金矿地体之间的 Hf 同位素特征有很强的相似性。作者解释说，Tropicana 区域最初是深太古宙地壳，在 1780-1760 Ma 热叠印事件或之前，其结构就位在其当前配置中。

Tropicana 地带的金矿化时代（约 2520 Ma 和约 2100 Ma；Doyle 等，2015）比东部金矿区的金矿化时代（约 2660–2630 Ma；Vielreicher 等，2015）要早得多。柯克兰等人。 (2015) 指出，太古宙 sanukitoids 与金矿化之间存在已知的关联，并认为 Tropicana 区域的先前构造使得源自 sanukitoids 的金属（含金）流体在深部重新流动，并随后将这些流体浓缩到裂缝系统中。

#heading(level: 3, outlined: true, bookmarked: true)[8.1 注意事项与考量]

这项研究证明了微束同位素分析对复杂岩石的威力；与更传统的全岩 Sm-Nd 分析相比，锆石 Lu-Hf 具有优势。通过瞄准锆石颗粒内的区域，可以理清岩石多种成分的影响，并更好地了解生成岩石和相关矿化的过程。除了岩浆锆石外，还分析了变质边缘和继承岩心，从而能够通过不同的地质事件，甚至是高级变质作用来跟踪源流体和岩浆。这些丰富的信息在样本稀疏或难以收集的地区尤其有价值，例如远离露头基底岩石的风化层覆盖的地区。

这项研究强调了 CL 成像对于描绘复杂锆石颗粒中不同生长区域的重要性。如果不对锆石颗粒的内部结构进行适当的表征，就不可能区分不同的生长阶段，因此同位素数据将是多个生长阶段的在地质学上毫无意义的混合物。

这项研究中的变质边缘具有 Lu-Hf 特征，与新生地壳相比，它更类似于再生地壳，这被解释为意味着在生成变质锆石边缘的变质作用过程中，没有新的源自地幔的物质被引入到系统中。然而，作者指出，锆石边缘的 Lu-Hf 同位素值似乎更多地源自吸收的继承锆石核心，而不是原生岩浆锆石。这使得地幔贡献的可能性没有保留在变质锆石边缘中。

#heading(level: 2, outlined: true, bookmarked: true)[9 金伯利岩金刚石勘查标志]

谢勒等人。 (1997) 和巴统迈克等人。 (2009) 对现代排水系统中的矿物分离物应用 ID-TIMS U-Pb、Hf 和痕量元素分析，以表征中非刚果-开赛克拉通中部的地壳和岩浆演化特征，并调查该地区的冲积钻石来源。此前人们认为冲积钻石仅产自侵入白垩纪砂岩的安哥拉金伯利岩矿场，其最大年龄为 c。 120 Ma 关于这些事件的信息（Batumike 等人，2009 年）。然而，该地区的一些冲积钻石具有古代钻石特有的自然辐射特征（Shmakov 2008），并且至少有一些金伯利岩与较古老的地壳发生了相互作用，钻石中的锆石包裹体得出的 U-Pb 年龄为 628 ± 12 Ma（Kinny 和 Meyer 1994）就证明了这一点。

为了更好地了解金伯利岩钻石的年龄、起源和地幔来源特征，Schärer 等人。 (1997) 对刚果民主共和国姆布吉-马伊金伯利岩具有高压形成特征（表明在大深度结晶）的锆石和斜锆石巨晶进行了同位素稀释 U-Pb 定年和 Lu-Hf 分析。研究人员得出了锆石和斜锆石的年龄。 70马。两种矿物的 εHf 值均呈强正值：c．锆石为 + 8，斜锆石为 + 5 至 + 10，与中度至强耗尽的地幔源一致。

巴统迈克等人。 (2009) 根据 Belousova 等人的微量元素分类系统对 Luebo 地区沉积物中的锆石进行了表征。 （2002）。这种沉积物采样方法使他们能够从侵蚀流域重矿物的任何岩石单元中收集同位素和微量元素信息。通过 εHf 和微量元素成分过滤锆石，以限制原岩成分，有可能识别尚未发现的金伯利岩矿点（图 7）。来自金伯利岩的样品中的 Hf 同位素具有相对正的 εHf，这与岩浆上升过程中地幔来源的物质与晚太古代岩石圈相互作用一致。锆石U-Pb年龄包括三组：晚太古代、新元古代和白垩纪。作者提出了该地区三个不同的含钻石金伯利岩岩浆作用，尽管之前假设该地区的钻石都来自于单一时期。这扩大了可能是金伯利岩从 120 Ma 后侵入太古宙的地质范围。

#fig("7", [#super[176];Hf/#super[177];Hf 数据并根据微量元素数据解释岩石类型。经 Batumike 等人许可转载。 （2009）；版权所有2009 爱思唯尔。根据锆石微量元素数据确定，三个与金伯利岩相关的年龄组（实心钻石）是从非洲中部沉积物中的锆石中解释出来的。相关的 εHf 数据显示了这些锆石相对于大量沉积锆石负载（所有其他符号）的放射成因（幼年）性质，为金伯利岩侵位的三个不同时期而不是先前认为的单个事件提供了证据。], "ch07_fig07.jpg", width: 15.40cm)

#heading(level: 3, outlined: true, bookmarked: true)[9.1 注意事项与考量]

铪同位素数据与地质年代学和微量元素地球化学（所有这些都可以在相同的锆石上进行）相结合，可用于了解金伯利岩成因并改善钻石勘查的寻路。排水系统从整个流域对重矿物进行采样，因此提供了一种从单一沉积物中捕获附近一系列岩性信息的有效方法。这种方法可以提供未勘查区域的一阶信息，包括由于植被或冲积层覆盖而可能无法进行表面采样的岩性信息。在此应用中，由于源原岩的背景信息有限，Hf 同位素数据在配有补充的地质年代学和地球化学数据集时最有用。

#heading(level: 2, outlined: true, bookmarked: true)[10 讨论、结论与未来展望]

Lu-Hf 同位素系统现已用于一种成熟且可靠的方法学中，用于表征岩浆和流体来源，特别是壳幔相互作用。许多使用 Lu-Hf 同位素系统的研究调查大规模岩石圈过程，但在此框架内有很多机会进行更有针对性的研究，以帮助矿物勘查。

这四个案例研究强调了 Lu-Hf 同位素研究的效用，以增进对控制矿床形成方式和地点的岩石圈过程的了解。这使得我们能够更好地了解哪些地壳区块和边界可能对特定矿床具有最高的潜力（Hou 等人，2015 年）。即使地壳构型随后重新排列，Lu-Hf 同位素系统也保留了同矿化信息，因为锆石，即使是继承的锆石，也保留了其形成时的 Hf 特征（Batumike 等人，2009 年；Kirkland 等人，2015 年；Mole 等人，2014 年；Schärer 等人，1997 年）。案例研究证明了该同位素系统在一系列商品中的广泛适用性，包括 Cu-Mo-Fe-Pb-Zn（Hou 等人，2015 年）、Ni（Mole 等人，2014 年）、Au（Kirkland 等人，2015 年）和钻石（Batumike 等人，2009 年；Schärer 等人，1997 年）。

Lu-Hf 同位素系统最好用作工具包的一部分，该工具包包括其他地球化学和同位素系统，例如 U-Pb、Sm-Nd、O-同位素和微量元素。来自 Lu-Hf 同位素系统的信息补充了来自地球物理、结构和岩石学研究的信息，可以增进对地质系统和环境随时间变化的了解。

在这个充满活力的研究领域，仪器、数据质量标准、解释和想法不断快速发展。仪器的改进使数据日益丰富，提高了数据的精度和空间分辨率，并实现了附加元素和同位素数据的链接采集。随着数据采集的便捷性和速度的提高，需要改进数据缩减和统计处理，以及数据存储系统以轻松处理大型数据集。

Lu-Hf 和 Sm-Nd 系统之间的相似之处可能会在未来出现集成数据集，该数据集利用现有的大型 Sm-Nd 数据集并将其与快速增长的 Lu-Hf 数据集相结合。这将实现更全面的覆盖，并更容易识别感兴趣的区域——无论是同位素不同的区域还是同位素边界。

尽管 Sm-Nd 和 Lu-Hf 系统之间存在很大的重叠，但 Lu-Hf 系统在某些应用中提供了新信息。例如，可以使用 Lu-Hf 同位素系统来测定某些矿物的年代，这些矿物在 Sm-Nd 中只能得出很差的年龄或根本无法得出年龄（例如石榴石、磷酸盐和碳酸盐矿物 - 见上文）。 Lu-Hf 同位素系统的一大优点是，Hf 由锆石承载，锆石既可以通过 U-Pb 测年，又足够耐用，可以在成岩过程中保存。

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]
#block(width: 100%, above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt)
  #bibitem(1, [Amelin Y, Stern R, Wiechert U, Davis D, Lee D, Halliday A, Pidgeon RT (2001) Combined U-Pb, trace element, oxygen, Zr, and Lu-Hf isotopic systematics of 3.90–4.25 Ga detrital zircons from Jack Hills, Western Australia; progress report. Geosci Austr Rec 2001/037:33–34 https:\/\/doi.org/10.26186/5ca57944057bf])
  #bibitem(2, [Amelin Y, Lee DC, Halliday AN (2000) Early-middle Archaean crustal evolution deduced from Lu-Hf and U-Pb isotopic studies of single zircon grains. Geochim Cosmochim Acta 64:4205–4225. https:\/\/doi.org/10.1016/S0016-7037(00)00493-2])
  #bibitem(3, [Amelin Y, Lee DC, Halliday AN, Pidgeon RT (1999) Nature of the Earth’s earliest crust from hafnium isotopes in single detrital zircons. Nature 399:252–255. https:\/\/doi.org/10.1038/20426])
  #bibitem(4, [Batumike JM, Griffin WL, O’Reilly SY, Belousova EA, Pawlitschek M (2009) Crustal evolution in the central Congo-Kasai Craton, Luebo, D.R. Congo: insights from zircon U-Pb ages. Hf-Isotope and Trace-Element Data. Precambrian Res 170:107–115. https:\/\/doi.org/10.1016/j.precamres.2008.12.001])
  #bibitem(5, [Belousova E, Griffin WL, O’Reilly SY, Fisher N (2002) Igneous zircon: trace element composition as an indicator of source rock type. Contrib Mineral Petrol 143:602–622. https:\/\/doi.org/10.1007/s00410-002-0364-7])
  #bibitem(6, [Belousova EA, Griffin WL, Shee SR, Jackson SE, O’Reilly SY (2001) Two age populations of zircons from the Timber Creek kimberlites, Northern Territory, as determined by laser ablation ICP MS analysis. Austr J Earth Sci 48:757–765. https:\/\/doi.org/10.1046/j.1440-0952.2001.485894.x])
  #bibitem(7, [Bizzarro M, Baker JA, Haack H, Ulfbeck D, Rosing M (2003) Early history of Earth’s crust-mantle system inferred from hafnium isotopes in chondrites. Nature 421:931–933. https:\/\/doi.org/10.1038/nature01421])
  #bibitem(8, [Blichert-Toft J, Albarède F (1997) The Lu-Hf isotope geochemistry of chondrites and the evolution of the mantle-crust system. Earth Planet Sci Lett 148:243–258. https:\/\/doi.org/10.1016/S0012-821X(97)00040-X])
  #bibitem(9, [Bodet F, Schärer U (2000) Evolution of the SE-Asian continent from U-Pb and Hf isotopes in single grains of zircon and baddeleyite from large rivers. Geochim Cosmochim Acta 64:2067–2091. https:\/\/doi.org/10.1016/S0016-7037(00)00352-5])
  #bibitem(10, [Champion DC, Huston DL (2016) Radiogenic isotopes, ore deposits and metallogenic terranes: novel approaches based on regional isotopic maps and the mineral systems concept. Ore Geol Rev 76:229–256. https:\/\/doi.org/10.1016/j.oregeorev.2015.09.025])
  #bibitem(11, [Champion DC, Huston DL (2023) Applications of Nd isotopes to ore deposits and metallogenic terranes; using regional isotopic maps and the mineral systems concept. In: Huston DL, Gutzmer J (eds) Isotopes in economic geology, metallogenesis and exploration. Springer, Berlin, this volume.])
  #bibitem(12, [Cherniak DJ, Watson EB (2003) Diffusion in Zircon. Rev Mineral Geochem 53:113–143. https:\/\/doi.org/10.2113/0530113])
  #bibitem(13, [Choukroun M, O’Reilly SY, Griffin WL, Pearson NJ, Dawson JB (2005) Hf isotopes of MARID (mica-amphibole-rutile-ilmenite-diopside) rutile trace metasomatic processes in the lithospheric mantle. Geology 33:45–48. https:\/\/doi.org/10.1130/G21084.1])
  #bibitem(14, [Collins WJ, Belousova EA, Kemp AI, Murphy JB (2011) Two contrasting Phanerozoic orogenic systems revealed by hafnium isotope data. Nat Geosci 4:333–337. https:\/\/doi.org/10.1038/ngeo1127])
  #bibitem(15, [Corfu F, Noble SR (1992) Genesis of the southern Abitibi greenstone belt, Superior Province, Canada: evidence from zircon Hf isotope analyses using a single filament technique. Geochim Cosmochim Acta 56:2081–2097. https:\/\/doi.org/10.1016/0016-7037(92)90331-C])
  #bibitem(16, [Cross AJ, Purdy DJ, Champion DC, Brown DD, Siégel C, Armstrong RA (2018) Insights into the evolution of the Thomson Orogen from geochronology, geochemistry, and zircon isotopic studies of magmatic rocks. Austr J Earth Sci 65:987–1008. https:\/\/doi.org/10.1080/08120099.2018.1515791])
  #bibitem(17, [D’Abzac F-X, Davies JHFL, Wotzlaw J-F, Schaltegger U (2016) Hf isotope analysis of small zircon and baddeleyite grains by conventional multi collector-inductively coupled plasma-mass spectrometry. Chem Geol 433:12–23. https:\/\/doi.org/10.1016/j.chemgeo.2016.03.025])
  #bibitem(18, [Dhuime B, Hawkesworth C, Cawood P (2011) When continents formed. Science 331:154–155. https:\/\/doi.org/10.1126/science.1201245])
  #bibitem(19, [Doe MF, Jones JV III, Karlstrom KE, Dixon B, Gehrels G, Pecha M (2013) Using detrital zircon ages and Hf isotopes to identify 1.48–1.45 Ga sedimentary basins and fingerprint sources of exotic 1.6–1.5 Ga grains in southwestern Laurentia. Precambrian Res 231:409–421. https:\/\/doi.org/10.1016/j.precamres.2013.03.002])
  #bibitem(20, [Dolgopolova A, Seltmann R, Armstrong R, Belousova E, Pankhurst RJ, Kavalieris I (2013) Sr–Nd–Pb–Hf isotope systematics of the Hugo Dummett Cu–Au porphyry deposit (Oyu Tolgoi, Mongolia). Lithos 164–167:47–64. https:\/\/doi.org/10.1016/j.lithos.2012.11.017])
  #bibitem(21, [Doyle MG, Rasmussen B, Fletcher IR, Muhling JR, Foster J, Large RR, Meffre S, Mathur R, McNaughton NJ, Phillips D (2015) Geochronological constraints on the Tropicana gold deposit and Albany-Fraser Orogen, Western Australia. Econ Geol 110:355–386. https:\/\/doi.org/10.2113/econgeo.110.2.355])
  #bibitem(22, [Ewing TA, Rubatto D, Eggins SM, Hermann J (2011) In situ measurement of hafnium isotopes in rutile by LA–MC-ICPMS: protocol and applications. Chem Geol 281:72–82. https:\/\/doi.org/10.1016/j.chemgeo.2010.11.029])
  #bibitem(23, [Ewing TA, Rubatto D, Hermann J (2014) Hafnium isotopes and Zr/Hf of rutile and zircon from lower crustal metapelites (Ivrea–Verbano Zone, Italy): implications for chemical differentiation of the crust. Earth Planet Sci Lett 389:106–118. https:\/\/doi.org/10.1016/j.epsl.2013.12.029])
  #bibitem(24, [Fisher CM, Vervoort JD, Hanchar JM (2014) Guidelines for reporting zircon Hf isotopic data by LA-MC-ICPMS and potential pitfalls in the interpretation of these data. Chem Geol 363:125–133. https:\/\/doi.org/10.1016/j.chemgeo.2013.10.019])
  #bibitem(25, [Flowerdew MJ, Chew DM, Daly JS, Millar IL (2009) Hidden Archaean and Palaeoproterozoic crust in NW Ireland? evidence from zircon Hf isotopic data from granitoid intrusions. Geol Mag 146:903–916. https:\/\/doi.org/10.1017/S0016756809990227])
  #bibitem(26, [Gerdes A, Zeh A (2006) Combined U-Pb and Hf isotope LA-(MC-)ICP-MS analyses of detrital zircons: comparison with SHRIMP and new constraints for the provenance and age of an Armorican metasediment in Central Germany. Earth Planet Sci Lett 249:47–61. https:\/\/doi.org/10.1016/j.epsl.2006.06.039])
  #bibitem(27, [Gerdes A, Zeh A (2009) Zircon formation versus zircon alteration—new insights from combined U-Pb and Lu–Hf in-situ LA-ICP-MS analyses, and consequences for the interpretation of Archean zircon from the Central Zone of the Limpopo Belt. Chem Geol 261:230–243. https:\/\/doi.org/10.1016/j.chemgeo.2008.03.005])
  #bibitem(28, [Griffin WL, Pearson NJ, Belousova E, Jackson SE, van Achterbergh E, O’Reilly SY, Shee SR (2000) The Hf isotope composition of cratonic mantle: LAM-MC-ICPMS analysis of zircon megacrysts in kimberlites. Geochim Cosmochim Acta 64:133–147. https:\/\/doi.org/10.1016/S0016-7037(99)00343-9])
  #bibitem(29, [Griffin WL, Wang X, Jackson SE, Pearson NJ, O’Reilly SY, Xu X, Zhou X (2002) Zircon chemistry and magma mixing, SE China: in-situ analysis of Hf isotopes, Tonglu and Pingtan igneous complexes. Lithos 61:237–269. https:\/\/doi.org/10.1016/S0024-4937(02)00082-8])
  #bibitem(30, [Griffin WL, Belousova EA, Walters SG, O’Reilly SY (2006) Archaean and proterozoic crustal evolution in the Eastern succession of the Mt Isa district, Australia: U-Pb and Hf-isotope studies of detrital zircons. Austr J Earth Sci 53:125–149. https:\/\/doi.org/10.1080/08120090500434591])
  #bibitem(31, [Halliday AN, Lee D-C, Christensen JN, Walder AJ, Freedman PA, Jones CE, Hall CM, Yi W, Teagle D (1995) Recent developments in inductively coupled plasma magnetic sector multiple collector mass spectrometry. Int J Mass Spectrom Ion Process 146–147:21–33. https:\/\/doi.org/10.1016/0168-1176(95)04200-5])
  #bibitem(32, [Harrison TM, Schmitt AK, McCulloch MT, Lovera OM (2008) Early (≥ 4.5 Ga) formation of terrestrial crust: Lu–Hf, δ 18 O, and Ti thermometry results for Hadean zircons. Earth Planet Sci Lett 268:476–486. https:\/\/doi.org/10.1016/j.epsl.2008.02.011])
  #bibitem(33, [Hartnady MIH, Kirkland CL, Dutch R, Bodorkos S (2018) Jagodzinski E (2018) Zircon Hf isotopic signatures of the Coompana Province in South Australia. Geol Surv S Austr Rep Book 00028:132–144])
  #bibitem(34, [Hou Z, Duan L, Lu Y, Zheng Y, Zhu D, Yang Z, Yang Z, Wang B, Pei Y, Zhao Z, McCuaig TC (2015) Lithospheric architecture of the Lhasa Terrane and its control on ore deposits in the Himalayan-Tibetan Orogen. Econ Geol 110:1541–1575. https:\/\/doi.org/10.2113/econgeo.110.6.1541])
  #bibitem(35, [Kemp AIS, Hawkesworth CJ, Paterson BA, Kinny PD (2006) Episodic growth of the Gondwana supercontinent from hafnium and oxygen isotopes in zircon. Nature 439:580–583. https:\/\/doi.org/10.1038/nature04505])
  #bibitem(36, [Kemp AIS, Hawkesworth CJ, Foster GL, Paterson BA, Woodhead JD, Hergt JM, Gray CM, Whitehouse MJ (2007) Magmatic and crustal differentiation history of granitic rocks from Hf-O isotopes in zircon. Science 315:980–983. https:\/\/doi.org/10.1126/science.1136154])
  #bibitem(37, [Kinny PD, Maas R (2003) Lu–Hf and Sm–Nd isotope systems in zircon. Rev Mineral Geochem 53:327–341. https:\/\/doi.org/10.2113/0530327])
  #bibitem(38, [Kinny PD, Meyer HOA (1994) Zircon from the mantle: a new way to date old diamonds. J Geol 102:475–481. https:\/\/doi.org/10.1086/629687])
  #bibitem(39, [Kirkland CL, Spaggiari CV, Smithies RH, Wingate MTD, Belousova EA, Gréau Y, Sweetapple MT, Watkins R, Tessalina S, Creaser R (2015) The affinity of Archean crust on the Yilgarn—Albany–Fraser Orogen boundary: implications for gold mineralisation in the Tropicana Zone. Precambrian Res 266:260–281. https:\/\/doi.org/10.1016/j.precamres.2015.05.023])
  #bibitem(40, [Lu Y-J, Loucks RR, Fiorentini M, McCuaig TC, Evans NJ, Yang Z-M, Hou Z-Q, Kirkland CL, Parra-Avila LA, Kobussen A (2016) Zircon compositions as a pathfinder for porphyry Cu ± Mo ± Au deposits. Soc Econ Geol Spec Publ 19:329–347. https:\/\/doi.org/10.5382/SP.19.13])
  #bibitem(41, [Luvizotto GL, Zack T, Meyer HP, Ludwig T, Triebold S, Kronz A, Münker C, Stockli DF, Prowatke S, Klemme S, Jacob DE, von Eynatten H (2009) Rutile crystals as potential trace element and isotope mineral standards for microanalysis. Chem Geol 261:346–369. https:\/\/doi.org/10.1016/j.chemgeo.2008.04.012])
  #bibitem(42, [McCuaig TC, Beresford S, Hronsky J (2010) Translating the mineral systems approach into an effective exploration targeting system. Ore Geol Rev 38:128–138. https:\/\/doi.org/10.1016/j.oregeorev.2010.05.008])
  #bibitem(43, [Mole DR, Fiorentini ML, Thebaud N, Cassidy KF, McCuaig TC, Kirkland CL, Romano SS, Doublier MP, Belousova EA, Barnes SJ (2014) Archean komatiite volcanism controlled by the evolution of early continents. Proc Natl Acad Sci 111:10083–10088. https:\/\/doi.org/10.1073/pnas.1400273111])
  #bibitem(44, [Murgulov V, O’Reilly SY, Griffin WL, Blevin PL (2008) Magma sources and gold mineralisation in the Mount Leyshon and Tuckers Igneous Complexes, Queensland, Australia: U-Pb and Hf isotope evidence. Lithos 101:281–307. https:\/\/doi.org/10.1016/j.lithos.2007.07.014])
  #bibitem(45, [Nash BP, Perkins ME, Christensen JN, Lee D-C, Halliday AN (2006) The Yellowstone hotspot in space and time: Nd and Hf isotopes in silicic magmas. Earth Planet Sci Lett 247:143–156. https:\/\/doi.org/10.1016/j.epsl.2006.04.030])
  #bibitem(46, [Patchett PJ, Kouvo O, Hedge CE, Tatsumoto M (1982) Evolution of continental crust and mantle heterogeneity: evidence from Hf isotopes. Contrib Mineral Petrol 78:279–297. https:\/\/doi.org/10.1007/BF00398923])
  #bibitem(47, [Patchett PJ, Tatsumoto M (1980) Lu–Hf total-rock isochron for the eucrite meteorites. Nature 288:571–574. https:\/\/doi.org/10.1038/288571a0])
  #bibitem(48, [Purdy DJ, Cross AJ, Brown DD, Carr PA, Armstrong RA (2016) New constraints on the origin and evolution of the Thomson Orogen and links with central Australia from isotopic studies of detrital zircons. Gondwana Res 39:41–56. https:\/\/doi.org/10.1016/j.gr.2016.06.010])
  #bibitem(49, [Schärer U, Corfu F, Demaiffe D (1997) U-Pb and Lu–Hf isotopes in baddeleyite and zircon megacrysts from the Mbuji-Mayi kimberlite: constraints on the subcontinental mantle. Chem Geol 143:1–16. https:\/\/doi.org/10.1016/S0009-2541(97)00094-6])
  #bibitem(50, [Scherer E, Münker C, Mezger K (2001) Calibration of the lutetium-hafnium clock. Science 293:683–687. https:\/\/doi.org/10.1126/science.1061372])
  #bibitem(51, [Sguigna AP, Larabee AJ, Waddington JC (1982) The half-life of 176 Lu by a γ–γ coincidence measurement. Can J Phys 60:361–364. https:\/\/doi.org/10.1139/p82-049])
  #bibitem(52, [Shmakov I (2008) Mesozoic palaeochannels as diamond source of alluvial placers. In: 33rd International Geological Congress, abstract volume. Norwegian Academy of Science and Letters, Oslo, pp 5177])
  #bibitem(53, [Siegel C, Bryan SE, Allen CM, Purdy DJ, Cross AJ, Uysal IT, Gust DA (2018) Crustal and thermal structure of the Thomson Orogen: constraints from the geochemistry, zircon U-Pb age, and Hf and O isotopes of subsurface granitic rocks. Austr J Earth Sci 65:967–986. https:\/\/doi.org/10.1080/08120099.2018.1447998])
  #bibitem(54, [Söderlund U, Elming S-Å, Ernst RE, Schissel D (2006) The Central Scandinavian Dolerite Group—protracted hotspot activity or back-arc magmatism?: constraints from U-Pb baddeleyite geochronology and Hf isotopic data. Precambrian Res 150:136–152. https:\/\/doi.org/10.1016/j.precamres.2006.07.004])
  #bibitem(55, [Söderlund U, Isachsen CE, Bylund G, Heaman LM, Patchett PJ, Vervoort JD, Andersson UB (2005) U-Pb baddeleyite ages and Hf, Nd isotope chemistry constraining repeated mafic magmatism in the Fennoscandian Shield from 1.6 to 0.9 Ga. Contrib Mineral Petrol 150:174–194. https:\/\/doi.org/10.1007/s00410-005-0011-1])
  #bibitem(56, [Söderlund U, Patchett PJ, Vervoort JD, Isachsen CE (2004) The 176 Lu decay constant determined by Lu–Hf and U-Pb isotope systematics of Precambrian mafic intrusions. Earth Planet Sci Lett 219:311–324. https:\/\/doi.org/10.1016/S0012-821X(04)00012-3])
  #bibitem(57, [Speer JA, Cooper BJ (1982) Crystal structure of synthetic hafnon, HfSiO4, comparison with zircon and the actinide orthosilicates. Ame Mineral 67:804–808])
  #bibitem(58, [Spencer CJ, Kirkland CL, Roberts NMW, Evans NJ, Liebmann J (2020) Strategies towards robust interpretations of in situ zircon Lu–Hf isotope analyses. Geosci Front 11:843–853. https:\/\/doi.org/10.1016/j.gsf.2019.09.004])
  #bibitem(59, [Thirlwall MF, Walder AJ (1995) In situ hafnium isotope ratio analysis of zircon by inductively coupled plasma multiple collector mass spectrometry. Chem Geol 122:241–247. https:\/\/doi.org/10.1016/0009-2541(95)00003-5])
  #bibitem(60, [Thrane K, Connelly JN, Bizzarro M, Meyer BS, The L-S (2010) Origin of excess 176 Hf in meteorites. Astrophys J 717:861–867. https:\/\/doi.org/10.1088/0004-637X/717/2/861])
  #bibitem(61, [Valley JW (2003) Oxygen isotopes in zircon. Rev Mineral Geochem 53:343–385. https:\/\/doi.org/10.2113/0530343])
  #bibitem(62, [Vervoort J (2014) Lu-Hf dating: the Lu-Hf isotope system. In: Rink WJ, Thompson J (eds) Encyclopedia of scientific dating methods. Springer Netherlands, Dordrecht, pp 1–20. https:\/\/doi.org/10.1007/978-94-007-6326-5\_46-1])
  #bibitem(63, [Vervoort JD, Kemp AIS (2016) Clarifying the zircon Hf isotope record of crust–mantle evolution. Chem Geol 425:65–75. https:\/\/doi.org/10.1016/j.chemgeo.2016.01.023])
  #bibitem(64, [Vervoort JD, Patchett PJ, Gehrels GE, Nutman AP (1996) Constraints on early Earth differentiation from hafnium and neodymium isotopes. Nature 379:624–627. https:\/\/doi.org/10.1038/379624a0])
  #bibitem(65, [Vielreicher N, Groves D, McNaughton N, Fletcher I (2015) The timing of gold mineralization across the eastern Yilgarn craton using U-Pb geochronology of hydrothermal phosphate minerals. Miner Depos 50:391–428. https:\/\/doi.org/10.1007/s00126-015-0589-9])
  #bibitem(66, [Walder AJ, Freedman PA (1992) Isotopic ratio measurement using a double focusing magnetic sector mass analyser with an inductively coupled plasma as an ion source. J Anal at Spectrom 7:571–575. https:\/\/doi.org/10.1039/JA9920700571])
  #bibitem(67, [Waltenberg K, Bodorkos S, Armstrong R, Fu B (2018) Mid- to lower-crustal architecture of the northern Lachlan and southern Thomson orogens: evidence from O-Hf isotopes. Austr J Earth Sci 65:1009–1034. https:\/\/doi.org/10.1080/08120099.2018.1463928])
  #bibitem(68, [Westhues A, Hanchar JM, LeMessurier MJ, Whitehouse MJ (2017) Evidence for hydrothermal alteration and source regions for the Kiruna iron oxide–apatite ore (northern Sweden) from zircon Hf and O isotopes. Geology 45:571–574. https:\/\/doi.org/10.1130/G38894.1])
  #bibitem(69, [Woodhead JD, Hergt J, Shelley M, Eggins S, Kemp R (2004) Zircon Hf-isotope analysis with an excimer laser, depth profiling, ablation of complex geometries, and concomitant age estimation. Chem Geol 209:121–135. https:\/\/doi.org/10.1016/j.chemgeo.2004.04.026])
  #bibitem(70, [Wu Y-B, Gao S, Zhang H-F, Yang S-H, Liu X-C, Jiao W-F, Liu Y-S, Yuan H-L, Gong H-J, He M-C (2009) U-Pb age, trace-element, and Hf-isotope compositions of zircon in a quartz vein from eclogite in the western Dabie Mountains: constraints on fluid flow during early exhumation of ultrahigh-pressure rocks. Am Mineral 94:303–312. https:\/\/doi.org/10.2138/am.2009.3042])
  #bibitem(71, [Xie L, Zhang Y, Zhang H, Sun J, Wu F (2008) In situ simultaneous determination of trace elements, U-Pb and Lu-Hf isotopes in zircon and baddeleyite. Chin Sci Bull 53:1565–1573. https:\/\/doi.org/10.1007/s11434-008-0086-y])
  #bibitem(72, [Yang Q, Santosh M, Shen J, Li S (2014) Juvenile vs. recycled crust in NE China: Zircon U-Pb geochronology, Hf isotope and an integrated model for Mesozoic gold mineralization in the Jiaodong Peninsula. Gondwana Res 25:1445–1468. https:\/\/doi.org/10.1016/j.gr.2013.06.003])
  #bibitem(73, [Yuan H-L, Gao S, Dai M-N, Zong C-L, Günther D, Fontaine GH, Liu X-M, Diwu C (2008) Simultaneous determinations of U-Pb age, Hf isotopes and trace element compositions of zircon by excimer laser-ablation quadrupole and multiple-collector ICP-MS. Chem Geol 247:100–118. https:\/\/doi.org/10.1016/j.chemgeo.2007.10.003])
  #bibitem(74, [Zack T, Stockli DF, Luvizotto GL, Barth MG, Belousova E, Wolfe MR, Hinton RW (2011) In situ U-Pb rutile dating by LA-ICP-MS: 208 Pb correction and prospects for geological applications. Contrib Mineral Petrol 162:515–530. https:\/\/doi.org/10.1007/s00410-011-0609-4])
  #bibitem(75, [Zhu D-C, Zhao Z-D, Niu Y, Mo X-X, Chung S-L, Hou Z-Q, Wang L-Q, Wu F-Y (2011) The Lhasa Terrane: record of a microcontinent and its histories of drift and growth. Earth Planet Sci Lett 301:241–255. https:\/\/doi.org/10.1016/j.epsl.2010.11.005])
]
