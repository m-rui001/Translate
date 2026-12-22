#import "../template.typ": *
#chapter(9, "用于 RESOLFT 纳米显微术的可逆光开关荧光蛋白")[
#chap-author[Nickels A. Jensen、Isabelle Jansen、Maria Kamper、Stefan Jakobs]
#chap-affil[德国格廷根马克斯·普朗克生物物理化学研究所纳米生物光子学系,Am Faßberg 11,37077 Göttingen,德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 衍射受限的透镜光学显微镜无法分辨彼此间距小于约 200 nm 的荧光特征。所有从根本上突破衍射极限的超分辨显微(纳米显微)方法,都依赖于能够采取不同状态的荧光团,通常是发光的"开"态和暗的、不发光的"关"态。在可逆饱和光学线性荧光跃迁(RESOLFT)纳米显微术中,利用光诱导两个状态之间的跃迁,并在确定的空间坐标处打开或关闭荧光团。RESOLFT 纳米显微术依赖亚稳态可逆光开关荧光团。因此,它特别适合于活细胞成像,因为只需要相对较低的光强就能突破衍射极限。RESOLFT 纳米显微术的大多数实现使用可逆光开关荧光蛋白(RSFP),它们是绿荧光蛋白(GFP)家族蛋白的衍生物。近年来,对开关过程分子机制的分析为理性设计具有更优超分辨显微特性的新型 RSFP 铺平了道路。本章重点介绍新发展的 RSFP、光驱动开关机制,以及 RSFP 在 RESOLFT 纳米显微术中的应用。
]

#let sec(n, t) = [#block(above: 1.15em, below: 0.55em)[#text(size: 12pt, weight: "bold")[#n #h(0.35em) #t]]]
#let subsec(n, t) = [#block(above: 0.95em, below: 0.45em)[#text(size: 10.8pt, weight: "bold")[#n #h(0.35em) #t]]]

#sec(9.1, [克服衍射屏障])
光学荧光显微术使人们能够分辨细胞中的蛋白质分布。在过去的一个世纪里,细胞生物学从(亚)细胞结构及其动力学的显微可视化中获得了无数发现。真核细胞的直径一般为 10--300 µm,是相对较小的物体,内部充满蛋白质。因此,分辨率从根本上受衍射限制在约 200 nm 的常规光学显微镜不可避免地面临最精细细节无法分辨的事实。

显微镜中的分辨率意味着区分不同特征,例如荧光标记的蛋白质。在常规衍射受限显微镜,如宽场(落射荧光)或共聚焦激光扫描显微镜中,间距小于衍射极限的所有荧光团被一起激发、一起发射,其发射一起衍射,因而一起被探测[1]。因此,用这些方法无法分离间距小于衍射极限的结构。从根本上克服衍射屏障的关键,是让相邻分子在短时间内可被区分,从而防止同一衍射区域内不同分子被同时探测[2]。这种分离可以用坐标靶向或坐标随机的方 式实现(综述见 [1,3])。

在坐标靶向超分辨显微技术(如 RESOLFT 纳米显微术)中,使用光强图案诱导两个状态之间的跃迁,并在确定的空间坐标处打开或关闭荧光团。最简单的情形是使用产生一个环形强度极小值的单束光,但也可以采用具有多个极小值的方法。在这些极小值(零点)处没有关闭开关作用,处于开态的荧光团可以发出荧光。这些光图案在样品上扫描以记录完整图像。此类扫描方法需要荧光团经历多个开-关循环。

#sec(9.2, [活细胞 RESOLFT 纳米显微术的 RSFP])
在其最初的 定义中,"RESOLFT 纳米显微术"一词涵盖所有依赖两个不同(荧光团)状态的坐标靶向纳米显微方法,包括 STED 纳米显微术[4]。后来,该术语主要用于依赖亚稳态荧光团的坐标靶向纳米显微方法,最突出的是可逆(光)开关荧光蛋白(RSFP)。与其它突破衍射屏障的超分辨显微技术相比,RESOLFT 纳米显微术达到纳米尺度分辨率所需的光剂量显著更低。所用光强与活细胞共聚焦荧光显微术相似,比 STED 显微术低多达六个数量级。沉积在样品上的总光剂量比坐标随机纳米显微术低 3--4 个数量级[5,6]。由于光强是决定光毒性的重要因素[7],RESOLFT 纳米显微术特别适合活细胞成像。

RESOLFT 显微术依赖可在两个亚稳 态之间可逆光开关的荧光团。绝大多数应用中,这些荧光团是可逆光开关荧光蛋白。RSFP 在结构上与绿荧光蛋白(GFP)高度相似。所有基于 GFP 的荧光蛋白都具有相同的整体结构:11 条 β 折叠形成 β 桶,一条 α 螺旋穿过中心。发色团由 α 螺旋内的三个氨基酸自催化形成,成熟过程中只需氧作为外部辅因子(图9.1)[8]。在 GFP 中,发色团由羟基苯环和咪唑啉酮环通过次甲基桥连接。发色团可以冷采样 cis 或 trans 构象。羟基苯环可以质子化或去质子化,使吸收光谱移动约 80--120 nm。β 桶保护其中心的发色团,而周围氨基酸残基和内部水分子的众多非共价键决定发色团在蛋白内的位置及其质子化状态。特定 RSFP 的光谱性质是发色团结构及其与周围残基相互作用的结果;因此,这些位置是通过诱变修饰 RSFP 特性的关键靶点。

#figfile("9.1", [EGFP 及其内在发色团的结构。a GFP 桶的侧视图。b GFP 桶的顶视图,内部发色团位于中心(PDB: 2Y0G)。c GFP 发色团的结构。发色团由咪唑啉酮环和羟基苯环通过次甲基桥连接], width: 88%)

#sec(9.3, [RSFP 的光开关机制])
常规 RSFP 可以按开关模式分类,即"正"开关或"负"开关模式(图9.2)[9]。在负开关 RSFP 中,诱导荧光的同一波长也把 RSFP 从开态切换到关态。相反,在正开关 RSFP 中,诱导荧光的光也把蛋白从关态转移到开态。因此,在常规 RSFP 中,开关和荧光激发直接相互关联。

开关的机制原理最初是通过对 RSFP asFP595 和 Dronpa 在其各自开态和关态下的光谱学与晶体学研究揭示的[10,11]。近年来,包括详细分子动力学研究、超快光谱和晶体学在内的大量进一步研究,对光驱动开关机制的细节给出了深刻认识[12–20]。迄今分析的所有常规 RSFP 开关的机制关键事件,是光诱导的发色团 cis-trans 异构化,通常伴随质子化变化[13]。这种异构化可伴随发色团平面性的变化和/或发色团口袋的构象变化,以及发色团周围氢键网络的改变,从而影响发色团的荧光能力。几乎所有已报道的常规 RSFP 晶体结构都显示关态发色团为 trans 构象,开态为 cis 构象[21]。然而应当注意,虽然大多数荧光蛋白含有 cis 构象发色团,但也存在含有 trans 态发色团的明亮荧光蛋白[22]。迄今报道的唯一具有不同分子开关机制的 RSFP 是黄色荧光 RSFP Dreiklang[23]及其衍生物 Spoon[24](图9.2c)。在 Dreiklang 中,荧光激发与开关解耦,即一个波长用于荧光激发(515 nm),另一个用于开开关(405 nm),第三个用于关开关(355 nm)。在 Dreiklang 中,光驱动的发色团咪唑啉酮环可逆水合/脱水,通过可逆地破坏 π 共轭电子体系来引起开关。

#figfile("9.2", [不同开关机制的示意图。a 负开关 RSFP 可以用荧光激发波长相同的光关闭。b 正开关 RSFP 由荧光激发光打开。c 开关解耦的蛋白用不同于开/关开关波长的光激发。对每种开关机制,都显示了开态和关态的发色团结构示意、开关波长示例以及相应的吸收和发射光谱], width: 100%)

#subsec("9.3.1", [负开关模式])
负开关 RSFP 最常用于 RESOLFT 纳米显微术。在暗态中,发色团处于质子化的 trans 构象,而在开态中,发色团以去质子化的 cis 构象存在(图9.2a)。激发开态发色团导致荧光(量子产率通常为 0.1--0.9)、开关(量子效率通常在 0.01 范围)[25],或其它非辐射过程。相比之下,把蛋白从关态切换到开态的量子效率通常高得多(量子效率通常在 0.1 范围)。用于把 RSFP 从关态切换到开态的波长通常比关开关和荧光激发波长短 80--120 nm。开关过程中分子内事件的精确顺序,特别是异构化和质子化变化的顺序,一直存在争议[21]。最近关于 Dronpa 和 IrisFP 的结果明确表明,在关到开跃迁中发色团异构化先于质子化变化[20,26]。

在单光束扫描 RESOLFT 纳米显微术中,负开关 RSFP 通常按以下成像方案使用:首先用高斯光束把蛋白切换到开态,然后用环形光束把外围的蛋白关闭,随后读出中心剩余的荧光(其尺寸小于衍射极限)。开开关过程的量子效率通常高于关开关过程。因此,关开关步骤最耗时,尽管已发展出可显著缩短停留时间的快开关蛋白[5]。然而,关开关量子效率过高也不理想,因为在负开关 RSFP 情形下开关与荧光激发相互竞争。

#subsec("9.3.2", [正开关模式])
所有已报道的具有正开关特性的 RSFP,包括 Padron[9]、rsCherry[27]或 asFP595[28],都源自珊瑚虫纲。在关态中,正开关 RSFP 的发色团通常处于 trans 态且去质子化(图9.2b)。激发到去质子化发色团的吸收带诱导发色团异构化为 cis 态。在 cis 态中,蛋白处于质子化和去质子化状态之间的平衡。激发质子化的 cis 发色团把蛋白切换到 trans 关态,而激发去质子化的 cis 发色团引起荧光。cis 和 trans 态发色团的质子化平衡直接受构成发色团口袋的氨基酸影响。据报道,交换少数氨基酸就能改变相应荧光蛋白的开关模式[9,12,27]。

使用正开关 RSFP 时,用于光束扫描 RESOLFT 纳米显微术的光学系统可以简化为:用于开开关和荧光激发的高斯光束,以及用于关开关的环形光束[29]。用正开关荧光蛋白进行 RESOLFT 成像的一个潜在优势是,读出期间发射的光子数不受竞争的关开关过程限制。

#subsec("9.3.3", [解耦开关模式])
Dreiklang 及其衍生物的开关不同于常规 RSFP,因为荧光激发不会诱导显著开关[23]。开态蛋白的发色团处于质子化和去质子化状态之间的平衡(图9.2c)。在 515 nm 激发去质子化开态发色团产生荧光,而在 405 nm 激发质子化发色团导致咪唑啉酮环 C65 原子水合,从而把蛋白切换到关态。更具体地说,激发到质子化发色团吸收带后,发生超快激发态质子转移,推测导致向咪唑啉酮环的电荷转移,随后被 Glu222 质子化,催化一个水分子的加成[30]。通过这种水加成,π 共轭电子体系被缩短,导致出现 395 nm 吸收带。激发该带引起脱水反应,从而把蛋白转换回开态。与发色团反应的水分子的定位以及发色团的质子化状态对该开关机制的效率至关重要。该过程依赖至少三个关键氨基酸(Gly65、Tyr203、Glu222)[23]。

开关与荧光激发的解耦使得可以完全控制蛋白状态,这在 RESOLFT 纳米显微术中是可取的。Dreiklang 已被用于 RESOLFT 纳米显微术[23,31],尽管它被其它 RSFP 超越,因为其某些其它性质(见下文)对这种成像模式不太有利。

#sec(9.4, [对 RESOLFT 纳米显微术重要的 RSFP 性质])
特定 RSFP 用于活细胞 RESOLFT 纳米显微术的适用性取决于若干因素。一方面,任何可用的 RSFP 都必须是合适的融合标签,具有可忽略的二聚化倾向和快速的成熟速率。另一方面,它需要表现出一系列有利的光物理特性。RESOLFT 成像最重要的四个参数是:蛋白在开态的亮度、开关速度、集合关态的残余荧光背景,以及开关疲劳(图9.3)。这些参数都可以通过诱变影响,下面详细讨论。

#subsec("9.4.1", [亮度])
对于常规荧光团,分子亮度定义为消光系数与量子产率的乘积。RSFP 可以采取两个具有不同量子产率的不同状态,且多数情况下两个状态具有不同的吸收光谱。通常关态的分子亮度很小但不一定为零。除了蛋白在开态的分子亮度,还使用另外两个参数来描述和比较 RSFP,即有效亮度(溶液中完全成熟 RSFP 集合的亮度)和有效细胞亮度(活细胞中 RSFP 的亮度)。在开关曲线(图9.3a)中,有效亮度测量的是蛋白集合完全切换到开态时的荧光强度。绝对而言,它是开态蛋白溶液的平均分子亮度。由于 RSFP 溶液可能处于开态和关态之间的平衡[9,27],有效亮度可能与平衡亮度差异很大。

#figfile("9.3", [重要的开关参数。负开关 RSFP 用不同波长的光连续开、关时的示例开关曲线。图中绘出的是发射的荧光强度。从这些开关曲线可以确定四个关键参数。a 开态 RSFP 的有效亮度。b 开关速度。c 关态残余荧光。d 开关疲劳], width: 86%)

特定 RSFP 的有效细胞亮度受多种因素影响,例如成熟时间、周转率、表达率、作为标签的可用性、温度、局部 pH 以及其它难以确定 的因素。由于 RSFP 主要用于体内成像,比较 RSFP 时有效细胞亮度是非常关键的参数。细胞亮度在不同实验设置之间可能差异很大[32,33],因此不同研究的数据难以比较。

#subsec("9.4.2", [集合开关速度])
RSFP 集合的开关速度通常在微秒到秒范围,取决于所施加的光强[5,25,34,35]。由于 RESOLFT 是一种集合方法,集合开关速度是描述和比较 RSFP 的关键参数。在开关曲线(图9.3)中,该参数描述集合从最大荧光强度切换到最小荧光强度(从开态到关态)或反之所需的时间(图9.3b)。速度取决于所施加的光强和波长;施加更高的光强导致更快的开关。由于两个方向的开关都是单光子过程[36,37],开关速度和所施加的光强在很大程度上线性相关,直到过程饱和。集合开关速度主要由开关的量子效率、(通常定义不明确的)中间状态,以及开开关和关开关过程之间的串扰决定。虽然高开关量子效率有利于 RESOLFT 成像(缩短耗时的开关步骤),但开关与荧光读出之间的联系限制了单个开关循环中可收集的光子数。对于活细胞中的点扫描 RESOLFT,开关时间通常低于 1 ms[5,6],而在并行化 RESOLFT 方案中,数十毫秒的开关时间已足够[34,38]。

#subsec("9.4.3", [关态残余荧光])
关态残余荧光描述关态荧光信号相对于开态荧光信号的百分比(图9.3c)。开关对比度定义为在蛋白集合上测得的开态荧光信号与关态荧光信号之比。

开关对比度由开、关开关之间的串扰以及开态和关态的分子亮度决定。此外,被切换蛋白快速热弛 豫到相应平衡态,以及中间态的布居,都会影响可达到的开关对比度。适用于 RESOLFT 纳米显微术的 RSFP 表现出高于 10 的对比度(残余荧光低于 10%),尽管也报道过更小的残余荧光值,且更有利[25,39]。

#subsec("9.4.4", [开关疲劳])
RSFP 集合每经历一个完整开关循环,就有一部分蛋白被破坏。这部分通常描述为开关疲劳(以有效亮度的百分比给出)(图9.3d)。推测开关疲劳在机制上与荧光蛋白的光稳定性相关,后者描述蛋白在荧光开态下维持和激发时的稳定性。

低开关疲劳对于 RSFP 在 RESOLFT 显微术中的可用性至关重要[40]。光漂白高度依赖光强,因为已报道存在不同光强的光漂白机制以及光强增加时的非线性效应[32,41]。因此,较低的光强通常导致较低的开关疲劳[39]。非常光稳定的 RSFP 可以被开关数千次,才漂白到初始亮度的 50%[5,42]。

亮度、开关速度、对比度和开关疲劳紧密相关。把开关引入常规荧光蛋白,以及通过诱变提高已有 RSFP 的开关速度,通常会导致荧光量子产率下降[5,39,43,44]。此外,对于负开关 RSFP,已有报道开关疲劳与关开关速度相关[25]。

#sec(9.5, [用于 RESOLFT 纳米显微术的 RSFP 概览])
在过去十年中,利用由晶体结构和开关机制认识指导的半理性设计策略,已工程化出许多新的 RSFP。由此,或者使常规荧光蛋白可开关,或者修饰已有 RSFP 的特性。这个不断增长的 RSFP 家族成员已被用于许多应用[45],包括细胞内蛋白示踪[46]、光致变色 FRET[47]、光遗传学[48]、光声学[49],以及若干超分辨显微技术,包括坐标随机方法[9]、SOFI[50,51]、(受保护)STED[52,53]和 RESOLFT/NL-SIM[39,42]。

对于每种应用,不同的 RSFP 特性至关重要,RSFP 已针对特定需求进行优化和调整。下面,我们概述已发表的、在可见光谱绿、黄、红波段发射的 RSFP,这些 RSFP 已被用于 RESOLFT 显微术或具有有利于 RESOLFT 成像的性质(图9.4,表9.1)。

#figfile("9.4", [RSFP 的荧光发射波长与分子亮度。图中显示所选 RSFP 的开态分子亮度(归一化到 EGFP)和荧光发射波长最大值。该选择并不全面。注意只给出了具有(潜在)纳米显微可用性的 RSFP], width: 78%)

#subsec("9.5.1", [绿 色发射的 RSFP])
绿色发射的 RSFP 是在若干从水螅纲和珊瑚虫纲物种分离出的充分表征的荧光蛋白基础上工程化的。这些绿色荧光 RSFP 的开关波长位于约 488 nm 和约 405 nm,分别对应去质子化和质子化发色团的吸收带。活细胞 RESOLFT 纳米显微术的首次实验实现利用了负开关 rsEGFP[42],它是基于水螅纲 EGFP 为 RESOLFT 纳米显微术定制的[60]。由 rsEGFP 衍生,已工程化出若干其它 RSFP,如 rsEGFP 家族[5,56]、rsGreen[25]和 rsFolder[14],它们具有进一步优化的表达或为特定应用修饰的开关特性。EGFPP 衍生的 RSFP 表现出非常好的标签能力,是真正 的单体,并具有快至极快的开关动力学。特别是 rsEGFP2 在高、低光强下对开关疲劳的高耐受性,使其成为迄今 RESOLFT 成像中使用最广泛的 RSFP。

#tableblock("9.1", [用于 RESOLFT 纳米显微术的 RSFP 性质],
table(
 columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
 inset: 3pt,
 align: (center, center, center, center, center, center, center, center, center, center),
 stroke: 0.4pt + luma(160),
 table.header(
  [蛋白], [发色团], [$lambda_"ex"$ (nm)], [$lambda_"em"$ (nm)], [开关模式], [开关波长 On (nm)], [Off (nm)], [$phi_"fluo"$], [$epsilon$ ($10^3$/(M·cm))], [文献]
 ),
 [GmarsQ], [QYG], [470], [494], [负], [405], [488], [0.64], [3], [54],
 [GmarsT], [TYG], [476], [498], [负], [405], [488], [0.53], [55], [35],
 [rsEGFP2], [AYG], [478], [503], [负], [405], [488], [0.3], [61], [5],
 [rsFolder], [AYG], [477], [503], [负], [405], [488], [0.25], [52], [14],
 [rsFolder2], [AYG], [478], [503], [负], [405], [488], [0.23], [44], [14],
 [NijiFP (green)], [HYG], [469], [507], [负], [405], [488], [0.64], [41], [55],
 [rsGreen1], [TYG], [486], [509], [负], [405], [488], [0.42], [58], [25],
 [rsEGFP N205S], [TYG], [491], [510], [负], [405], [488], [0.45], [57], [56],
 [rsEGFP], [TYG], [493], [510], [负], [405], [488], [0.36], [47], [42],
 [Skylan-S], [SYG], [499], [511], [负], [405], [488], [0.64], [152], [51],
 [Skylan-NS], [LYG], [499], [511], [负], [405], [488], [0.59], [134], [39],
 [Kohinoor], [CYG], [495], [514], [正], [488], [405], [0.71], [63], [29],
 [mGeos-M], [MYG], [503], [514], [负], [405], [488], [0.85], [52], [57],
 [Dronpa M159T], [CYG], [489], [515], [负], [405], [488], [0.23], [62], [44],
 [mIrisFP (green)], [HYG], [486], [516], [负], [405], [488], [0.54], [47], [58],
 [rsFastLime], [CYG], [496], [518], [负], [405], [488], [0.77], [39], [44],
 [Dronpa], [CYG], [503], [522], [负], [405], [488], [0.85], [95], [37],
 [Padron], [CYG], [503], [522], [正], [488], [405], [0.64], [43], [9],
 [Spoon], [GYG], [510], [527], [解耦], [355], [405], [0.5], [54], [24],
 [Dreiklang], [GYG], [511], [529], [解耦], [355], [405], [0.41], [83], [23],
 [NijiFP (red)], [HYG], [526], [569], [负], [450], [561], [0.65], [42], [55],
 [mIrisFP (red)], [HYG], [546], [578], [负], [450], [561], [0.59], [33], [58],
 [rsTagRFP], [MYG], [567], [585], [负], [450], [561], [0.11], [37], [47],
 [asFP595], [MYG], [572], [595], [正], [561], [450], [n.d.], [n.d.], [28],
 [rsFusionRed2], [MYG], [580], [607], [负], [400--510], [592], [0.12], [36], [34],
 [rsFusionRed3], [MYG], [580], [607], [负], [400--510], [592], [0.08], [38], [34],
 [rsCherryRev], [MYG], [572], [608], [负], [450], [561], [0.005], [84], [27],
 [rsCherryRev1.4], [MYG], [572], [609], [负], [450], [592], [n.d.], [n.d.], [59],
 [rsCherry], [MYG], [572], [610], [正], [561], [450], [0.02], [80], [27],
))


非常明亮的珊瑚虫纲蛋白 Dronpa 基于来自 Pectiniidae spec. 的寡聚蛋白 22G,是首个用于活细胞成像的 RSFP[46]。Dronpa 表现出相对较慢的开关和非常高的开关疲劳;Dronpa 的开态和关态晶体结构很早就被解析,指导了开关机制模型和半理性蛋白设计策略的发展[10,44]。基于 Dronpa,发展出若干具有改进开关性质的 RSFP,包括 rsFastLime、Dronpa-M159T[44]和 Dronpa-3[43]。这些突变体开关速度的提高总是伴随各自分子亮度的降低;尽管如此,Dronpa-M159T 仍很适用于点扫描 RESOLFT[61]。

在位置 159 的单个残基交换(Met159Tyr)足以逆转 rsFastLime 的开关模式,即该突变把负开关 RSFP rsFastLime 变为正开关 rsFastLime-M159Y。进一步的突变导致工程化出明亮的正开关 RSFP Padron,表现出高开关对比度[9]。进一步诱变改变了 Padron 的开关特性和光稳定性,并导致 Kohinoor 的发展[29],为正开关 RSFP 的活细胞 RESOLFT 打开了大门。

近年来,若干 RSFP 利用光转换荧光蛋白作为支架进行工程化。常规光转换荧光蛋白不可逆地从一个发射最大值(通常绿色)切换到另一个(通常红色)。Phe173Ser 突变被证明把负开关引入光转换珊瑚虫纲蛋白 Dendra2[62]和 mEos[63],产生多光致变色 RSFP NijiFP[55]和(经额外突变)mIrisFP[64]。NijiFP 和 mIrisFP 在红色和绿色形式中都可光转换和负开关。

所有已报道的绿到红光转换荧光蛋白在发色团第一个氨基酸位置都有组氨酸,这对它们的光转换性必不可少[65]。把这个组氨酸换成另一个氨基酸残基可以把光转换蛋白转化为负开关 RSFP。这在珊瑚虫纲蛋白 mEos2 上已有报道[66]。通过把 His 换成不同氨基酸(Cys、Glu、Phe、Leu、Met、Ser,部分结合 Phe173Ser 突变),产生了一系列负开关 RSFP(mGeos-X),其开关性质类似于各种 Dronpa 突变体[57]。同样,蛋白 mEos3.1[67](真正的单体和明亮的 mEos2 后代)的 His62Leu 突变产生 RSFP Skylan-NS[39],表现出高亮度和优异开关对比度的负开关特性。

遵循相同策略,在光转换珊瑚虫纲荧光蛋白 mMaple3[68]中交换发色团 His,并结合 Met168Ala(对应 Dronpa 中的 Met159),产生了一系列负开关 RSFP(GMars-X),表现出各种对不同 RESOLFT 应用有利的开关动力学,特别是并行化 RESOLFT[35,54,69]。

#subsec("9.5.2", [黄色发射的 RSFP])
基于黄色荧光蛋白 Citrine(GFP 的一种突变体)[70]发展了 Dreiklang[23]及其衍生物 Spoon[24]。如上详述,在 Dreiklang 中开关与荧光读出解耦,该 RSFP 已被用于单光束和并行化 RESOLFT 成像[23,31,38]。Dreiklang 的一个限制是开关速度相对较低、需要两个紫外波长用于开关,以及明显的开关疲劳。然而原则上,解耦开关机制应对大多数 RESOLFT 应用非常有利。值得注意的是,迄今尚未报道基于黄色荧光蛋白的常规 RSFP。

#subsec("9.5.3", [红色发射的 RSFP])
尽管正开关红色 RSFP asFP595 是首个用于纯化蛋白溶液 RESOLFT 成像概念验证的 RSFP[71],其强制四聚化和作为融合标签的较差性能阻碍了其在活细胞成像中的应用。

由珊瑚虫纲蛋白 mCherry 衍生,建立了 RSFP rsCherry、rsCherryRev[27]和 rsCherryRev1.4[59]。rsCherryRev1.4 的高光稳定性和快开关促进了用该红色发射 RSFP 进行点扫描和并行化活细胞 RESOLFT 纳米显微术[38,59],但其在哺乳动物细胞中表达差以及二聚化倾向限制了其适用性。

基于 TagRFP[72],发展了红色发射 RSFP rsTagRFP[47]。它表现出良好对比度以及开态和关态吸收光谱的强烈变化。然而,低消光系数和高开关疲劳阻碍了在活细胞中进行 RESOLFT 成像。直到最近,基于 FusionRed 工程化出一类新的红色荧光 RSFP[34]。母体蛋白表现出优异的标签性能,rsFusionRed2 和 rsFusionRed3 已成功用于并行化 RESOLFT 方法[34]。

总之,已有不断增长的用于 RESOLFT 纳米显微术的 RSFP 家族,每个成员具有不同性质。由于 RSFP 的许多性质取决于所用光强和(细胞)环境,不同实验室记录的数据可能难以比较。目前,在绿色荧光光谱范围之外,仅有少数 RSFP 可用,这凸显了进一步工程化红色和红外 RSFP 的必要性。

#sec(9.6, [RESOLFT 纳米显微术的应用])
自从使用纯化 asFP595 首次概念验证演示 RESOLFT 纳米显微术以来[71],已报道了大量 RESOLFT 活细胞应用[45]。它已被用于点扫描(图9.5a)[5,6,14,23,25,42,73]以及各种并行化实现(图9.5b)[34,35,38,54,56,69,74,75]。

可以说,rsEGFP2 是点扫描模式中最适合的蛋白,因为它表现出有利性质的组合,最突出的是对开关疲劳的强耐受性。除其它应用外,rsEGFP2 已用于固定细胞成像,这些细胞用针对目标蛋白的一抗标记,再由由蛋白 A 的 IgG 结合 Z 结构域和 rsEGFP2 组成的融合蛋白检测[73]。活细胞 RESOLFT 成像已在表达内源水平 rsEGFP2 融合蛋白的 CRISPR/Cas9 编辑细胞系上建立[76]。同样,rsEGFP2 被用于活体黑腹果蝇组织和甚至完整转基因二龄果蝇幼虫中的 RESOLFT 纳米显微术[6](图9.5e)。使用 rsEGFP2,对小的视场可以每秒几帧的帧率拍摄数十幅分辨率低于 50 nm 的图像。为改进特定特性,还产生了若干变体,如 rsGreen 和 rsFolder,并用于 RESOLFT 纳米显微术[14,25]。快开关 Dronpa 变体 Dronpa-M159T 具有与 rsEGFP2 相似的开关动力学,也已被用于少数 RESOLFT 应用[61,77]。除了这些负开关 RSFP,正开关 RSFP Kohinoor[29]和解耦 RSFP Dreiklang 也被用于细胞 RESOLFT 成像[23,31,38]。

已应用若干策略进行双色活细胞 RESOLFT 纳米显微术,包括一种利用两种 RSFP 不同开关速度和荧光寿命的方法[78]。尽管红色荧光蛋白被绿色蛋白超越,一些研究仍将红色荧光 RSFP 与绿色[59]或黄色荧光 RSFP[38]结合用于双标记 RESOLFT 成像(图9.5c)。

由于停留时间相当长,大视场的单光束扫描 RESOLFT 纳米显微术相当慢,记录单幅图像可能需要数十秒。为解决这一限制,已成功实现若干并行化策略。并行化 RESOLFT 的首次实现依赖非相干叠加的正交驻波光,可在几秒内对全细胞成像[56],随后报道了其它策略(图9.5b、d)[38,74,79]。RESOLFT 纳米显微术也在光片方法中实现[80],并与 STED 纳米显微术结合[52]。

#figfile("9.5", [活细胞 RESOLFT 成像示例。a 中间丝的扫描 RESOLFT 显微术。在活 Ptk2 细胞中表达的 Keratin19-rsEGFP2 以共聚焦(左)和点扫描 RESOLFT(中)模式成像[5]。曲线图显示在放大图(右)所示位置取的荧光强度线剖面。b 中间丝的并行化 RESOLFT 显微术。在活 Ptk2 细胞中表达的 Keratin19-rsEGFP-N205S[56]。c 双色 RESOLFT 成像。在 HeLa 细胞中对 Vimentin-rsCherryRev1.4 和 Keratin-rsEGFP2 成像[59]。d 使用红色 RSFP 的并行化 RESOLFT 显微术。表达 rsFusionRed3-Vimentin 的活 U2OS 细胞[34]。e 体内 RESOLFT 显微术。rsEGFP2-Tubulin 的时间推移点扫描 RESOLFT 成像有助于观察完整活果蝇幼虫中的微管蛋白动力学[6]。图像经所列文献许可改编。比例尺:a 1 µm;b 10 µm;c 0.25 µm;d 5 µm;e 1 µm], width: 100%)

#subsec("9.6.1", [用于 RESOLFT 纳米显微术的其它荧光团])
目前 RESOLFT 成像的大多数实现使用 GFP 家族的 RSFP。直到最近,若干其它光致变色荧光团才被用于 RESOLFT 型纳米显微术。这包括 rsLov1,一种基于枯草芽孢杆菌细菌光受体 YtvA 的工程化可逆光开关蛋白,它结合黄素单核苷酸作为发色团[81]。有机荧光团也被成功使用,包括羧基化光开关二芳基乙烯[82]和 Cy3-Alexa647 异二聚体[83]。然而目前,这些新探针在几乎对所有活细胞 RESOLFT 纳米显微术重要的光物理参数方面都被基于 GFP 骨架的 RSFP 超越。

#sec(9.7, [展望])
RESOLFT 纳米显微术提供了非常灵活的成像方案。例如,可以调整所达到的分辨率,使分辨率降低以换取更低的光毒性,或提高记录速度,或增加漂白前可拍摄的图像数。这种灵活性,连同所需相对较低的光强,使 RESOLFT 纳米显微术成为活细胞应用的令人兴奋的选择。

使该方法并行化的近期进展克服了单光束方案成像速度较低的问题。尽管如此,RESOLFT 纳米显微术的潜力尚未被充分利用。这主要由于缺乏在红色和红外光谱范围发射的合适 RESOLFT 探针,阻碍了稳健多色 RESOLFT 应用的发展。我们预测这一空白将在不久的将来被填补,因为若干有希望用于开发此类探针的模板正在出现[84]。

#refhead()
#refs-list(
 [1. Sahl, S.J., Hell, S.W., Jakobs, S.: Fluorescence nanoscopy in cell biology. Nat. Rev. Mol. Cell Biol. *18*(11), 685–701 (2017)],
 [2. Hell, S.W.: Toward fluorescence nanoscopy. Nat. Biotechnol. *21*(11), 1347–1355 (2003)],
 [3. Sigal, Y.M., Zhou, R., Zhuang, X.: Visualizing and discovering cellular structures with super-resolution microscopy. Science *361*(6405), 880–887 (2018)],
 [4. Hell, S.W., Dyba, M., Jakobs, S.: Concepts for nanoscale resolution in fluorescence microscopy. Curr. Opin. Neurobiol. *14*(5), 599–609 (2004)],
 [5. Grotjohann, T., Testa, I., Reuss, M., Brakemann, T., Eggeling, C., Hell, S.W., Jakobs, S.: rsEGFP2 enables fast RESOLFT nanoscopy of living cells. Elife *1*, e00248 (2012)],
 [6. Schnorrenberg, S., Grotjohann, T., Vorbruggen, G., Herzig, A., Hell, S.W., Jakobs, S.: In vivo super-resolution RESOLFT microscopy of drosophila melanogaster. Elife *5* (2016)],
 [7. Waldchen, S., Lehmann, J., Klein, T., van de Linde, S., Sauer, M.: Light-induced cell damage in live-cell super-resolution microscopy. Sci. Rep. *5*, 15348 (2015)],
 [8. Tsien, R.Y.: The green fluorescent protein. Ann. Rev. Biochem. *67*, 509–544 (1998)],
 [9. Andresen, M., Stiel, A.C., Folling, J., Wenzel, D., Schonle, A., Egner, A., Eggeling, C., Hell, S.W., Jakobs, S.: Photoswitchable fluorescent proteins enable monochromatic multilabel imaging and dual color fluorescence nanoscopy. Nat. Biotechnol. *26*(9), 1035–1040 (2008)],
 [10. Andresen, M., Stiel, A.C., Trowitzsch, S., Weber, G., Eggeling, C., Wahl, M.C., Hell, S.W., Jakobs, S.: Structural basis for reversible photoswitching in dronpa. Proc. Natl. Acad. Sci. USA *104*(32), 13005–13009 (2007)],
 [11. Andresen, M., Wahl, M.C., Stiel, A.C., Grater, F., Schafer, L.V., Trowitzsch, S., Weber, G., Eggeling, C., Grubmuller, H., Hell, S.W., Jakobs, S.: Structure and mechanism of the reversible photoswitch of a fluorescent protein. Proc. Natl. Acad. Sci. USA *102*(37), 13070–13074 (2005)],
 [12. Brakemann, T., Weber, G., Andresen, M., Groenhof, G., Stiel, A.C., Trowitzsch, S., Eggeling, C., Grubmuller, H., Hell, S.W., Wahl, M.C., Jakobs, S.: Molecular basis of the light-driven switching of the photochromic fluorescent protein padron. J. Biol. Chem. *285*(19), 14603–14609 (2010)],
 [13. Duan, C., Adam, V., Byrdin, M., Bourgeois, D.: Structural basis of photoswitching in fluorescent proteins. Methods Mol. Biol. *1148*, 177–202 (2014)],
 [14. El Khatib, M., Martins, A., Bourgeois, D., Colletier, J.P., Adam, V.: Rational design of ultra-stable and reversibly photoswitchable fluorescent proteins for super-resolution imaging of the bacterial periplasm. Sci. Rep. *6*, 18459 (2016)],
 [15. Hutchison, C.D.M., Cordon-Preciado, V., Morgan, R.M.L., Nakane, T., Ferreira, J., Dorlhiac, G., Sanchez-Gonzalez, A., Johnson, A.S., Fitzpatrick, A., Fare, C., Marangos, J.P., Yoon, C.H., Hunter, M.S., DePonte, D.P., Boutet, S., Owada, S., Tanaka, R., Tono, K., Iwata, S., van Thor, J.J.: X-ray free electron laser determination of crystal structures of dark and light states of a reversibly photoswitching fluorescent protein at room temperature. Int. J. Mol. Sci. *18*(9) (2017)],
 [16. Pletnev, S., Subach, F.V., Dauter, Z., Wlodawer, A., Verkhusha, V.V.: A structural basis for reversible photoswitching of absorbance spectra in red fluorescent protein rsTagRFP. J. Mol. Biol. *417*(3), 144–151 (2012)],
 [17. Bourgeois, D.: Deciphering structural photophysics of fluorescent proteins by kinetic crystallography. Int. J. Mol. Sci. *18*(6), 1187 (2017)],
 [18. Coquelle, N., Sliwa, M., Woodhouse, J., Schiro, G., Adam, V., Aquila, A., Barends, T.R.M., Boutet, S., Byrdin, M., Carbajo, S., De la Mora, E., Doak, R.B., Feliks, M., Fieschi, F., Foucar, L., Guillon, V., Hilpert, M., Hunter, M.S., Jakobs, S., Koglin, J.E., Kovacsova, G., Lane, T.J., Levy, B., Liang, M., Nass, K., Ridard, J., Robinson, J.S., Roome, C.M., Ruckebusch, C., Seaberg, M., Thepaut, M., Cammarata, M., Demachy, I., Field, M., Shoeman, R.L., Bourgeois, D., Colletier, J.P., Schlichting, I., Weik, M.: Chromophore twisting in the excited state of a photoswitchable fluorescent protein captured by time-resolved serial femtosecond crystallography. Nat. Chem. *10*(1), 31–37 (2018)],
 [19. Warren, M.M., Kaucikas, M., Fitzpatrick, A., Champion, P., Sage, J.T., van Thor, J.J.: Ground-state proton transfer in the photoswitching reactions of the fluorescent protein dronpa. Nat. Commun. *4*, 1461 (2013)],
 [20. Yadav, D., Lacombat, F., Dozova, N., Rappaport, F., Plaza, P., Espagne, A.: Real-time monitoring of chromophore isomerization and deprotonation during the photoactivation of the fluorescent protein dronpa. J. Phys. Chem. B *119*(6), 2404–2414 (2015)],
 [21. Bourgeois, D., Adam, V.: Reversible photoswitching in fluorescent proteins: a mechanistic view. IUBMB Life *64*(6), 482–491 (2012)],
 [22. Petersen, J., Wilmann, P.G., Beddoe, T., Oakley, A.J., Devenish, R.J., Prescott, M., Rossjohn, J.: The 2.0-Å crystal structure of eqFP611, a far red fluorescent protein from the sea anemone entacmaea quadricolor. J. Biol. Chem. *278*(45), 44626–44631 (2003)],
 [23. Brakemann, T., Stiel, A.C., Weber, G., Andresen, M., Testa, I., Grotjohann, T., Leutenegger, M., Plessmann, U., Urlaub, H., Eggeling, C., Wahl, M.C., Hell, S.W., Jakobs, S.: A reversibly photoswitchable GFP-like protein with fluorescence excitation decoupled from switching. Nat. Biotechnol. *29*(10), 942–947 (2011)],
 [24. Arai, Y., Takauchi, H., Ogami, Y., Fujiwara, S., Nakano, M., Matsuda, T., Nagai, T.: Spontaneously blinking fluorescent protein for simple single laser super-resolution live cell imaging. ACS Chem. Biol. *13*(8), 1938–1943 (2018)],
 [25. Duwe, S., De Zitter, E., Gielen, V., Moeyaert, B., Vandenberg, W., Grotjohann, T., Clays, K., Jakobs, S., Van Meervelt, L., Dedecker, P.: Expression-enhanced fluorescent proteins based on enhanced green fluorescent protein for super-resolution microscopy. ACS Nano *9*(10), 9528–9541 (2015)],
 [26. Colletier, J.P., Sliwa, M., Gallat, F.X., Sugahara, M., Guillon, V., Schiro, G., Coquelle, N., Woodhouse, J., Roux, L., Gotthard, G., Royant, A., Uriarte, L.M., Ruckebusch, C., Joti, Y., Byrdin, M., Mizohata, E., Nango, E., Tanaka, T., Tono, K., Yabashi, M., Adam, V., Cammarata, M., Schlichting, I., Bourgeois, D., Weik, M.: Serial femtosecond crystallography and ultrafast absorption spectroscopy of the photoswitchable fluorescent protein IrisFP. J. Phys. Chem. Lett. *7*(5), 882–887 (2016)],
 [27. Stiel, A.C., Andresen, M., Bock, H., Hilbert, M., Schilde, J., Schonle, A., Eggeling, C., Egner, A., Hell, S.W., Jakobs, S.: Generation of monomeric reversibly switchable red fluorescent proteins for far-field fluorescence nanoscopy. Biophys. J. *95*(6), 2989–2997 (2008)],
 [28. Lukyanov, K.A., Fradkov, A.F., Gurskaya, N.G., Matz, M.V., Labas, Y.A., Savitsky, A.P., Markelov, M.L., Zaraisky, A.G., Zhao, X., Fang, Y., Tan, W., Lukyanov, S.A.: Natural animal coloration can be determined by a nonfluorescent green fluorescent protein homolog. J. Biol. Chem. *275*(34), 25879–25882 (2000)],
 [29. Tiwari, D.K., Arai, Y., Yamanaka, M., Matsuda, T., Agetsuma, M., Nakano, M., Fujita, K., Nagai, T.: A fast- and positively photoswitchable fluorescent protein for ultralow-laser-power resolft nanoscopy. Nat. Methods *12*(6), 515–518 (2015)],
 [30. Lacombat, F., Plaza, P., Plamont, M.A., Espagne, A.: Photoinduced chromophore hydration in the fluorescent protein dreiklang is triggered by ultrafast excited-state proton transfer coupled to a low-frequency vibration. J. Phys. Chem. Lett. *8*(7), 1489–1495 (2017)],
 [31. Jensen, N.A., Danzl, J.G., Willig, K.I., Lavoie-Cardinal, F., Brakemann, T., Hell, S.W., Jakobs, S.: Coordinate-targeted and coordinate-stochastic super-resolution microscopy with the reversibly switchable fluorescent protein dreiklang. Chemphyschem *15*(4), 756–762 (2014)],
 [32. Cranfill, P.J., Sell, B.R., Baird, M.A., Allen, J.R., Lavagnino, Z., de Gruiter, H.M., Kremers, G.J., Davidson, M.W., Ustione, A., Piston, D.W.: Quantitative assessment of fluorescent proteins. Nat. Methods *13*(7), 557–562 (2016)],
 [33. Heppert, J.K., Dickinson, D.J., Pani, A.M., Higgins, C.D., Steward, A., Ahringer, J., Kuhn, J.R., Goldstein, B.: Comparative assessment of fluorescent proteins for in vivo imaging in an animal model system. Mol. Biol. Cell *27*(22), 3385–3394 (2016)],
 [34. Pennacchietti, F., Serebrovskaya, E.O., Faro, A.R., Shemyakina, I.I., Bozhanova, N.G., Kotlobay, A.A., Gurskaya, N.G., Boden, A., Dreier, J., Chudakov, D.M., Lukyanov, K.A., Verkhusha, V.V., Mishin, A.S., Testa, I.: Fast reversibly photoswitching red fluorescent proteins for live-cell resolft nanoscopy. Nat. Methods *15*(8), 601–604 (2018)],
 [35. Wang, S., Chen, X., Chang, L., Ding, M., Xue, R., Duan, H., Sun, Y.: Gmars-t enabling multimodal subdiffraction structural and functional fluorescence imaging in live cells. Anal. Chem. *90*(11), 6626–6634 (2018)],
 [36. Faro, A.R., Carpentier, P., Jonasson, G., Pompidor, G., Arcizet, D., Demachy, I., Bourgeois, D.: Low-temperature chromophore isomerization reveals the photoswitching mechanism of the fluorescent protein padron. J. Am. Chem. Soc. *133*(41), 16362–16365 (2011)],
 [37. Habuchi, S., Ando, R., Dedecker, P., Verheijen, W., Mizuno, H., Miyawaki, A., Hofkens, J.: Reversible single-molecule photoswitching in the gfp-like fluorescent protein dronpa. Proc. Natl. Acad. Sci. USA *102*(27), 9511–9516 (2005)],
 [38. Chmyrov, A., Leutenegger, M., Grotjohann, T., Schonle, A., Keller-Findeisen, J., Kastrup, L., Jakobs, S., Donnert, G., Sahl, S.J., Hell, S.W.: Achromatic light patterning and improved image reconstruction for parallelized resolft nanoscopy. Sci. Rep. *7*, 44619 (2017)],
 [39. Zhang, X., Zhang, M., Li, D., He, W., Peng, J., Betzig, E., Xu, P.: Highly photostable, reversibly photoswitchable fluorescent protein with high contrast ratio for live-cell superresolution microscopy. Proc. Natl. Acad. Sci. USA *113*(37), 10364–10369 (2016)],
 [40. Hell, S.W.: Microscopy and its focal switch. Nat. Methods *6*(1), 24–32 (2009)],
 [41. Duan, C., Adam, V., Byrdin, M., Ridard, J., Kieffer-Jaquinod, S., Morlot, C., Arcizet, D., Demachy, I., Bourgeois, D.: Structural evidence for a two-regime photobleaching mechanism in a reversibly switchable fluorescent protein. J. Am. Chem. Soc. *135*(42), 15841–15850 (2013)],
 [42. Grotjohann, T., Testa, I., Leutenegger, M., Bock, H., Urban, N.T., Lavoie-Cardinal, F., Willig, K.I., Eggeling, C., Jakobs, S., Hell, S.W.: Diffraction-unlimited all-optical imaging and writing with a photochromic GFP. Nature *478*(7368), 204–208 (2011)],
 [43. Ando, R., Flors, C., Mizuno, H., Hofkens, J., Miyawaki, A.: Highlighted generation of fluorescence signals using simultaneous two-color irradiation on dronpa mutants. Biophys. J. *92*(12), L97–L99 (2007)],
 [44. Stiel, A.C., Trowitzsch, S., Weber, G., Andresen, M., Eggeling, C., Hell, S.W., Jakobs, S., Wahl, M.C.: 1.8 Å bright-state structure of the reversibly switchable fluorescent protein dronpa guides the generation of fast switching variants. Biochem. J. *402*(1), 35–42 (2007)],
 [45. Zhou, X.X., Lin, M.Z.: Photoswitchable fluorescent proteins: ten years of colorful chemistry and exciting applications. Curr. Opin. Chem. Biol. *17*(4), 682–690 (2013)],
 [46. Ando, R., Mizuno, H., Miyawaki, A.: Regulated fast nucleocytoplasmic shuttling observed by reversible protein highlighting. Science *306*(5700), 1370–1373 (2004)],
 [47. Subach, F.V., Zhang, L., Gadella, T.W., Gurskaya, N.G., Lukyanov, K.A., Verkhusha, V.V.: Red fluorescent protein with reversibly photoswitchable absorbance for photochromic fret. Chem. Biol. *17*(7), 745–755 (2010)],
 [48. Zhou, X.X., Chung, H.K., Lam, A.J., Lin, M.Z.: Optical control of protein activity by fluorescent protein domains. Science *338*(6108), 810–814 (2012)],
 [49. Vetschera, P., Mishra, K., Fuenzalida-Werner, J.P., Chmyrov, A., Ntziachristos, V., Stiel, A.C.: Characterization of reversibly switchable fluorescent proteins in optoacoustic imaging. Anal. Chem. *90*(17), 10527–10535 (2018)],
 [50. Geissbuehler, S., Sharipov, A., Godinat, A., Bocchio, N.L., Sandoz, P.A., Huss, A., Jensen, N.A., Jakobs, S., Enderlein, J., Gisou van der Goot, F., Dubikovskaya, E.A., Lasser, T., Leutenegger, M.: Live-cell multiplane three-dimensional super-resolution optical fluctuation imaging. Nat. Commun. *5*, 5830 (2014)],
 [51. Zhang, X., Chen, X., Zeng, Z., Zhang, M., Sun, Y., Xi, P., Peng, J., Xu, P.: Development of a reversibly switchable fluorescent protein for super-resolution optical fluctuation imaging (SOFI). ACS Nano *9*(3), 2659–2667 (2015)],
 [52. Danzl, J.G., Sidenstein, S.C., Gregor, C., Urban, N.T., Ilgen, P., Jakobs, S., Hell, S.W.: Coordinate-targeted fluorescence nanoscopy with multiple off states. Nat. Photonics *10*, 122 (2016)],
 [53. Willig, K.I., Stiel, A.C., Brakemann, T., Jakobs, S., Hell, S.W.: Dual-label sted nanoscopy of living cells using photochromism. Nano Lett. *11*(9), 3970–3973 (2011)],
 [54. Wang, S., Chen, X., Chang, L., Xue, R., Duan, H., Sun, Y.: Gmars-Q enables long-term live-cell parallelized reversible saturable optical fluorescence transitions nanoscopy. ACS Nano *10*(10), 9136–9144 (2016)],
 [55. Adam, V., Moeyaert, B., David, C.C., Mizuno, H., Lelimousin, M., Dedecker, P., Ando, R., Miyawaki, A., Michiels, J., Engelborghs, Y., Hofkens, J.: Rational design of photoconvertible and biphotochromic fluorescent proteins for advanced microscopy applications. Chem. Biol. *18*(10), 1241–1251 (2011)],
 [56. Chmyrov, A., Keller, J., Grotjohann, T., Ratz, M., d'Este, E., Jakobs, S., Eggeling, C., Hell, S.W.: Nanoscopy with more than 100,000 'doughnuts'. Nat. Methods *10*(8), 737–740 (2013)],
 [57. Chang, H., Zhang, M., Ji, W., Chen, J., Zhang, Y., Liu, B., Lu, J., Zhang, J., Xu, P., Xu, T.: A unique series of reversibly switchable fluorescent proteins with beneficial properties for various applications. Proc. Natl. Acad. Sci. USA *109*(12), 4455–4460 (2012)],
 [58. Fuchs, J., Bohme, S., Oswald, F., Hedde, P.N., Krause, M., Wiedenmann, J., Nienhaus, G.U.: A photoactivatable marker protein for pulse-chase imaging with superresolution. Nat. Methods *7*(8), 627–630 (2010)],
 [59. Lavoie-Cardinal, F., Jensen, N.A., Westphal, V., Stiel, A.C., Chmyrov, A., Bierwagen, J., Testa, I., Jakobs, S., Hell, S.W.: Two-color resolft nanoscopy with green and red fluorescent photochromic proteins. Chemphyschem *15*(4), 655–663 (2014)],
 [60. Patterson, G.H., Knobel, S.M., Sharif, W.D., Kain, S.R., Piston, D.W.: Use of the green fluorescent protein and its mutants in quantitative fluorescence microscopy. Biophys. J. *73*(5), 2782–2790 (1997)],
 [61. Testa, I., Urban, N.T., Jakobs, S., Eggeling, C., Willig, K.I., Hell, S.W.: Nanoscopy of living brain slices with low light levels. Neuron *75*(6), 992–1000 (2012)],
 [62. Gurskaya, N.G., Verkhusha, V.V., Shcheglov, A.S., Staroverov, D.B., Chepurnykh, T.V., Fradkov, A.F., Lukyanov, S., Lukyanov, K.A.: Engineering of a monomeric green-to-red photoactivatable fluorescent protein induced by blue light. Nat. Biotechnol. *24*(4), 461–465 (2006)],
 [63. Wiedenmann, J., Ivanchenko, S., Oswald, F., Schmitt, F., Rocker, C., Salih, A., Spindler, K.D., Nienhaus, G.U.: EosFP, a fluorescent marker protein with uv-inducible green-to-red fluorescence conversion. Proc. Natl. Acad. Sci. USA *101*(45), 15905–15910 (2004)],
 [64. Wiedenmann, J., Gayda, S., Adam, V., Oswald, F., Nienhaus, K., Bourgeois, D., Nienhaus, G.U.: From EosFP to mIrisFP: structure-based development of advanced photoactivatable marker proteins of the GFP-family. J. Biophotonics *4*(6), 377–390 (2011)],
 [65. Moeyaert, B., Bich, N.N., De Zitter, E., Rocha, S., Clays, K., Mizuno, H., van Meervelt, L., Hofkens, J., Dedecker, P.: Green-to-red photoconvertible dronpa mutant for multimodal super-resolution fluorescence microscopy. ACS Nano *8*(2), 1664–1673 (2014)],
 [66. McKinney, S.A., Murphy, C.S., Hazelwood, K.L., Davidson, M.W., Looger, L.L.: A bright and photostable photoconvertible fluorescent protein. Nat. Methods *6*(2), 131–133 (2009)],
 [67. Zhang, M., Chang, H., Zhang, Y., Yu, J., Wu, L., Ji, W., Chen, J., Liu, B., Lu, J., Liu, Y., Zhang, J., Xu, P., Xu, T.: Rational design of true monomeric and bright photoactivatable fluorescent proteins. Nat. Methods *9*(7), 727–729 (2012)],
 [68. Wang, S., Moffitt, J.R., Dempsey, G.T., Xie, X.S., Zhuang, X.: Characterization and development of photoactivatable fluorescent proteins for single-molecule-based superresolution imaging. Proc. Natl. Acad. Sci. USA *111*(23), 8452–8457 (2014)],
 [69. Wang, S., Shuai, Y., Sun, C., Xue, B., Hou, Y., Su, X., Sun, Y.: Lighting up live cells with smart genetically encoded fluorescence probes from gmars family. ACS Sens. *3*(11), 2269–2277 (2018)],
 [70. Griesbeck, O., Baird, G.S., Campbell, R.E., Zacharias, D.A., Tsien, R.Y.: Reducing the environmental sensitivity of yellow fluorescent protein. Mechanism and applications. J. Biol. Chem. *276*(31), 29188–29194 (2001)],
 [71. Hofmann, M., Eggeling, C., Jakobs, S., Hell, S.W.: Breaking the diffraction barrier in fluorescence microscopy at low light intensities by using reversibly photoswitchable proteins. Proc. Natl. Acad. Sci. USA *102*(49), 17565–17569 (2005)],
 [72. Merzlyak, E.M., Goedhart, J., Shcherbo, D., Bulina, M.E., Shcheglov, A.S., Fradkov, A.F., Gaintzeva, A., Lukyanov, K.A., Lukyanov, S., Gadella, T.W., Chudakov, D.M.: Bright monomeric red fluorescent protein with an extended fluorescence lifetime. Nat. Methods *4*(7), 555–557 (2007)],
 [73. Ilgen, P., Grotjohann, T., Jans, D.C., Kilisch, M., Hell, S.W., Jakobs, S.: Resolft nanoscopy of fixed cells using a z-domain based fusion protein for labelling. PLoS One *10*(9), e0136233 (2015)],
 [74. Masullo, L.A., Boden, A., Pennacchietti, F., Coceano, G., Ratz, M., Testa, I.: Enhanced photon collection enables four dimensional fluorescence nanoscopy of living systems. Nat. Commun. *9*(1), 3281 (2018)],
 [75. Wang, S., Ding, M., Chen, X., Chang, L., Sun, Y.: Development of bimolecular fluorescence complementation using rsEGFP2 for detection and super-resolution imaging of protein-protein interactions in live cells. Biomed. Opt. Express *8*(6), 3119–3131 (2017)],
 [76. Ratz, M., Testa, I., Hell, S.W., Jakobs, S.: Crispr/cas9-mediated endogenous protein tagging for resolft super-resolution microscopy of living human cells. Sci. Rep. *5*, 9592 (2015)],
 [77. Bohm, U., Hell, S.W., Schmidt, R.: 4Pi-resolft nanoscopy. Nat. Commun. *7*, 10504 (2016)],
 [78. Testa, I., D'Este, E., Urban, N.T., Balzarotti, F., Hell, S.W.: Dual channel resolft nanoscopy by using fluorescent state kinetics. Nano Lett. *15*(1), 103–106 (2015)],
 [79. Li, D., Shao, L., Chen, B.C., Zhang, X., Zhang, M., Moses, B., Milkie, D.E., Beach, J.R., Hammer, J.A. 3rd, Pasham, M., Kirchhausen, T., Baird, M.A., Davidson, M.W., Xu, P., Betzig, E.: Advanced imaging. Extended-resolution structured illumination imaging of endocytic and cytoskeletal dynamics. Science *349*(6251), aab3500 (2015)],
 [80. Hoyer, P., de Medeiros, G., Balazs, B., Norlin, N., Besir, C., Hanne, J., Krausslich, H.G., Engelhardt, J., Sahl, S.J., Hell, S.W., Hufnagel, L.: Breaking the diffraction limit of light-sheet fluorescence microscopy by resolft. Proc. Natl. Acad. Sci. USA *113*(13), 3442–3446 (2016)],
 [81. Gregor, C., Sidenstein, S.C., Andresen, M., Sahl, S.J., Danzl, J.G., Hell, S.W.: Novel reversibly switchable fluorescent proteins for RESOLFT and STED nanoscopy engineered from the bacterial photoreceptor YtvA. Sci. Rep. *8*(1), 2724 (2018)],
 [82. Roubinet, B., Bossi, M.L., Alt, P., Leutenegger, M., Shojaei, H., Schnorrenberg, S., Nizamov, S., Irie, M., Belov, V.N., Hell, S.W.: Carboxylated photoswitchable diarylethenes for biolabeling and super-resolution resolft microscopy. Angew. Chem. Int. Ed. Engl. *55*(49), 15429–15433 (2016)],
 [83. Kwon, J., Hwang, J., Park, J., Han, G.R., Han, K.Y., Kim, S.K.: Resolft nanoscopy with photoswitchable organic fluorophores. Sci. Rep. *5*, 17804 (2015)],
 [84. Lychagov, V.V., Shemetov, A.A., Jimenez, R., Verkhusha, V.V.: Microfluidic system for in-flow reversible photoswitching of near-infrared fluorescent proteins. Anal. Chem. *88*(23), 11821–11829 (2016)],
)
]
