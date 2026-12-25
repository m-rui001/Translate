#import "../template.typ": *
#chapter(10, "阐明应力纤维结构与形成的统计与生物物理工具箱")[
#chap-author[Benjamin Eltzner、Lara Hauke、Stephan Huckemann、Florian Rehfeldt、Carina Wollnik]
#chap-affil[德国格廷根大学 Felix-Bernstein 生物科学数学统计研究所，德国格廷根；德国格廷根大学第三物理研究所--生物物理]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 我们关注经统计验证的人间充质干细胞(hMSC)早期机械引导分化。本章综述并扩展了 hMSC 的固定成像与活细胞成像方法、通过 FilamentSensor 对海量数据进行自动化可靠且无偏的近实时纤维提取与数字化、对简单数据描述符(面积、平均取向、纵横比和序参量)与高级数据描述符(取向模式持续性和取向场)的适当聚合，及其非欧几里得推断统计方法。作为示例，我们研究了在杨氏模量为 1 kPa(软，类脑弹性)、11 kPa(中等，类肌肉刚度)和 30 kPa(硬，预钙化骨刚度)的弹性基质上接种后 24 小时内，固定和活 hMSC 中应力纤维的形态。这些方法的组合构成了一个新颖的集成工具箱，例如统计见解可用于指导实验设计。
]
#text(size: 9pt)[2010 数学主题分类：62H 35 · 62H 11 · 62H 30 · 65D18 \
PACS 主题分类：87.16.-b, 87.80.Rb, 87.18.Hf, 87.68.+z]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[10.1 引言]]
在过去二十年中，细胞微环境的力学性质对细胞行为和稳态与传统研究的生化线索同样重要，这一点已变得明显[1,2]。特别引人注目的是，人间充质干细胞(hMSC)的分化可以通过在不同杨氏模量 $E$ 的弹性基底上培养而被力学诱导[3]。虽然特定分化标志物的上调通常在五天或更久后观察到，但细胞与基底之间的基本力学相互作用在黏附到基底后立即发生。有趣的是，在 hMSC 这种机械引导分化过程的早期阶段(前 24 小时内)，由序参量 $S$ 量化的肌动蛋白-肌球蛋白应力纤维的结构和极化关键地取决于杨氏模量 $E$[4]。

应力纤维是收缩性结构，主要由肌动蛋白丝、肌球蛋白马达微丝(特别是非肌肉肌球蛋白 II 亚型)和不同类型的肌动蛋白交联蛋白(例如 α-actinin、fascin 等)组成。它们扮演"细胞肌肉"的角色，产生收缩力并通过黏着斑连接到细胞外基质(ECM)，从而也把力传递给 ECM[5]。肌动-肌球蛋白丝也被认为是细胞的主要力传感器，把周围环境的机械线索转化为生化信号，最终导致细胞分化[2,6]。此前固定细胞实验揭示了肌动-肌球蛋白细胞骨架结构形成对 hMSC 机械诱导分化的重要作用[4,7]。

为了建立把基质弹性与 hMSC 早期分化联系起来的经统计验证的模型和理论，必须在时间上可视化纤维结构，以无偏方式二值化，聚合成描述符并进行分析，可能处于反馈回路中。由于生物多样性高，需要大量数据以获得统计功效。反过来，如此海量数据需要近实时处理。

为了选择性地可视化这些纤维，荧光显微术证明是有用的，图10.1显示了固定细胞中不同质量的肌动-肌球蛋白应力纤维典型图像。然而，在特定时间点对固定细胞中肌动-肌球蛋白细胞骨架的实验可视化与活细胞成像的主要区别之一，是显微镜图像的信噪比。固定细胞可以用许多不同方法染色，并允许用荧光染料饱和，通常产生漂亮而清晰的图像(见图10.1上排)。相反，如第10.2节详述，活细胞成像依赖用荧光融合蛋白转染，这些蛋白需要在细胞中表达，通常导致较差的信噪比(见图10.1下排)，对后续图像处理构成挑战。

#figfile("10.1", [人 hMSC 荧光显微图中不同质量(上：固定，下：活)纤维表达，比例尺为 50 µm。子图：a 大尺寸的荧光染色固定细胞在杨氏模量 $E = 10$ kPa 基底上的高质量图像，应力纤维清晰可见；b 玻璃上中等尺寸、亮度不均匀且略有模糊的荧光染色固定细胞中等质量图像；c 玻璃上中等尺寸、噪声明显且过曝光导致亮度过高的活细胞差质量图像；d 中等尺寸、平场漂白导致对比度极低、明显模糊且应力纤维几乎不可辨别的活细胞极差质量图像], width: 92%)

一旦获得这些图像，挑战在于以自动且无偏的方式近实时提取潜在的纤维结构。为此，我们在第10.3节综述了来自[8]的 FilamentSensor(FS)。它整合一般和专门定制的预处理与精细二值化程序，以识别不同宽度、长度和角度的纤维。我们描述一种能够检测轻微弯曲纤维的新算法。由于 FS 模块化且开源，它可以容易地扩展以适合相关图像分析任务。为保证无偏性，可调参数可以从[8]中由专家手工标注的基准数据集(BDS)等学习。

从二值化纤维结构中可以提取各种形态描述符。简单汇总统计是(加权)平均取向、面积、主成分(PC)的纵横比。更微妙的是由外禀平均取向与第一 PC 间夹角导出的序参量，它量化肌动-肌球蛋白细胞骨架的各向异性，[4]把统计显著的基底弹性与干细胞分化联系起来。更复杂的分析[9]把加权纤维取向分布的众数(即主导方向)的数量和持续性(欠平滑)与基底弹性联系起来，特别是这需要在[9]中发展因果循环尺度空间理论。

上述描述符粗略描述了常见的纤维取向。在更精细的方法中，第10.4节描述的不同单取向场(OF)概念，考虑到纤维取向趋于以空间平滑方式变化。为了同时统计地分析其分布的不同矩(例如联合分析第一测地 PC 上的内在均值与第一测地 PC)，第10.4.2节应用后向嵌套描述符(BND)分析及其来自[10]的渐近理论。这有助于阐明固定细胞与活细胞分析之间的根本差异，并对实验设计产生影响。

在第10.5节中，我们以展望结束，说明我们的生物统计工具箱如何以各种组合用于解决本研究提出的问题以及目前高度关注的问题，例如跟踪单个纤维动力学并定义和分析相应描述符，如纤维寿命。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[10.2 活细胞成像--机遇与挑战]]
如上所述，对细胞与细胞外基质之间复杂力学相互作用机制的新认识，需要分析应力纤维形成和排列的动力学。这种实验方法与固定细胞的荧光显微术根本不同。在使用化学固定细胞的实验中，这些细胞可以用各种荧光染料染色，使用抗体或其它选择性结合目标蛋白的小分子。然而活细胞需要遗传修饰，以表达与目标蛋白或相应结合伙伴融合的荧光蛋白。虽然两种方法都允许对细胞结构进行荧光标记，一个显著区别是荧光强度的均匀性：固定细胞总体上显示相似的强度，取决于染色方法和所选蛋白的细胞浓度；瞬时表达荧光标记的活细胞由于转染过程的随机性质，会显示广泛的强度分布(甚至有不表达任何荧光标记的暗细胞)。此外，必须并行监测许多($N > 30$)细胞，导致数量巨大的显微图像。这些问题对图像分割

和分析算法构成明显挑战，用我们传统的基于像素的 eLoG 取向分析方法[4]无法解决，主要原因是图像质量变化(如图10.1所示)以及计算时间。

在固定细胞情形下，我们使用严格方案以确保对单细胞的无偏显微分析。由于细胞形态的内在变异，排除任何人为偏差至关重要。首先，在细胞核染料的荧光通道中搜索细胞，找到孤立的、核看起来正常且没有直接邻居的细胞。这里关键是要排除变形核、DNA 加倍(高强度)的核或处于分裂过程中的任何核。接下来，记录感兴趣的荧光通道(例如肌动蛋白、非肌肉肌球蛋白 IIa)，不考虑形态，除非观察到可能干扰的相邻细胞。

与上述固定细胞方案相反，并行活细胞成像的情况更微妙。首先，细胞需要用标记目标蛋白(在我们的情形中是肌动蛋白)的荧光标记转染。这可以用荧光融合蛋白(例如 GFP-actin)完成，但直接缺点是该蛋白过表达、组装动力学差异以及掺入不同肌动蛋白结构的潜在问题[11]。多数这些问题可以通过使用 LifeAct[12]避免，它是一种与肌动蛋白结合并与荧光蛋白融合的短氨基酸序列。然而，直接比较也导致这种可视化与后来用鬼笔环肽染料染色固定细胞之间有微小差异[11]。

为避免未转染邻近细胞的影响，建议同时始终在相差或明场模式下记录图像。这样可排除任何不需要的额外相互作用。然而，在延时显微记录期间，可能发生若干事件影响细胞群体的统计分析。细胞可能迁移出视场，我们将通过对显微图像实时分析智能重新定位样品来解决这一方面。因此，完整记录将缺少一部分运动性很强的细胞。细胞可能发生凋亡并将自己排除在进一步分析之外，从而减少样本数。细胞可能分裂，从而使细胞骨架动力学分析非常复杂，若未彻底分离细胞甚至无法分析。细胞可能在时间段内与邻近细胞相互作用，这也会影响其细胞-基质力学相互作用和肌动-肌球蛋白结构。总之，固定细胞和活细胞显微分析的群体子集可能显著不同，需要发展适当措施和对照以充分理解其对统计分析的影响，这一点变得清楚。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[10.3 纤维结构的自动无偏二值化]]
本节大量基于作者此前的出版物[8]，该出版物在开放许可(CC BY 4.0)下发表。此处复制该出版物的文本和内容，以给出 FilamentSensor 的自包含描述。

#text(size: 10.8pt, weight: "bold")[10.3.1 相关工作]
已有大量图像处理特别是线检测技术(概述见例如[13]第4章)。然而在我们发展 FS 之前，细胞图像中纤维检测方法往往是临时的，需要相当程度的人工处理，并且计算上相当耗时，例如[4,14,15]。考虑到活细胞成像中要处理的大量图像，后两个问题特别不利。

此外，有大量算法专注于分析强弯曲微管的网络(这一性质不是单纤维共有的)，例如[16]的线细化、[17]的活动轮廓和[14]的约束逆扩散(CID)方法。然而这些方法只检测骨架纤维网络结构，忽略纤维取向、长度和宽度。它们旨在识别细的微丝，而不是我们感兴趣的宽应力纤维。

还有一些方法旨在不仅提取纤维像素位置，还提取局部取向，如[18]的 FiberScore 算法、[4]的长椭球高斯(elongated Laplacians of Gaussians,eLoG)和基于梯度的方法，例如[15,19]。eLoG 方法像梯度方法一样，不仅检测纤维像素，还检测其取向。虽然这些方法不提取纤维宽度和长度，但按取向计数像素数，得到累积纤维长度随取向角的直方图，然后进一步分析这些直方图[4,15]。

FiberScore 程序[18]产生局部取向和中心线图像，提供关于累积线长和平均宽度的全局信息。然而不产生线对象。对于我们的细胞图像，我们尝试了 FiberScore 中使用的方法，但未产生最优结果[8]。然而应用 FiberScore 的根本缺点是程序和其框架的源代码都不可免费获得。尽管原开发者非常乐于帮助支持使程序运行，FiberScore 仍无法针对我们的需求定制。

用 FS，我们发展了一个图像处理工具，可从活细胞图像以及固定细胞图像返回应力纤维结构，适用于图像在亮度、对比度、锐度和荧光均匀性方面广泛变化的情形，参见图10.1。通常在我们的活细胞成像设置中，我们在 24 小时内观察 30 个细胞，每 10 分钟拍摄一幅图像。由于我们旨在实时处理，这给每幅图像留下约 20 秒处理时间。

如此发展的 FS 可用于对任何包含纤维特征的图像(集合)进行纤维结构二值化。想到广泛应用场景，特别是肌动蛋白纤维结构背景，例如[20,21]，也适用于医学成像、生物学和材料科学中更一般的背景。由于 FS 模块化且易于扩展，包括[22,23]在内的若干作者在其首次发表后基于它进行了构建。

值得注意的是，对在空间和时间上追踪和跟踪应力纤维的任务需求也在上升。我们提到关于迁移细胞的研究，这些细胞显示各种应力纤维类型(背侧、腹侧、弧)，它们出现在迁移细胞内不同位置[21,24–28]。它们的精确细胞功能仍不清楚，但可以通过活细胞纤维数字化来阐明。确实，当随时间跟踪应力纤维动力学时，这可以进一步认识纤维结构的形成和功能。最近[29]描述了一种分析牵引力显微数据的新方法，即基于模型的牵引力显微术。在此背景下，有必要检测和标记细胞中的应力纤维，以便把力与纤维位置联系起来，并更深入地认识细胞力产生及其向基底的传递。如前所述，理想情况下，相应活细胞实验同时对许多细胞进行，以获得足够显著的统计。这要求纤维分析算法理想情况下(近)实时执行追踪和跟踪。

#text(size: 10.8pt, weight: "bold")[10.3.2 FilamentSensor 与基准数据集]
为了从广泛变化条件下对活细胞的重复观察中近实时获得细胞中应力纤维的完整信息，即位置、长度、宽度和取向，FS 必须
(I) 快速且无监督地，
(II) 鲁棒地，
(III) 提取所有纤维特征：位置、长度、宽度和取向；
其中(II)意味着处理图10.2所示的几个具体问题：
(IIa) 检测穿过亮线的较暗线，
(IIb) 处理图像不均匀性，
(IIc) 处理图像模糊和噪声。

FS 专门设计来应对这些挑战。处理图像不均匀性要求应用局部图像处理工具。模糊效应将通过方向敏感方法的线增强来减轻。不同强度线的交叉可以通过我们称为线高斯的方法成功检测，它利用定向细掩模。在局部二值化之后，应用半局部线传感器方法于指纹分析[30]的改编来提取所有纤维特征。由于 FS 模块化、采用局部和方向相关的图像分析并输出整个纤维数据，专家知识(例如在特定低方差区域检测较少纤维)可以容易地纳入。

#figfile("10.2", [纤维提取的挑战。a 模糊(图10.1d 的细节)。细胞体整体对比度很低，线几乎不可辨。b 过曝光和噪声(图10.1c)。最大亮度的广大区域隐藏了其中可能存在的任何结构。椒盐噪声在亮区中清晰可见为暗点，在暗区中为亮点。c 纤维交叉(图10.1b)。一束大致竖直、亮度变化的纤维与一束大致水平、亮度变化的纤维交叉], width: 80%)

#text(size: 10.8pt, weight: "bold")[10.3.3 检测轻微弯曲的纤维]
在如[8]所述的预处理和二值化之后，从二值化图像的白色像素提取纤维数据。荧光显微图像的目视检查表明，肌动蛋白应力纤维可以轻微弯曲。为考虑这一点，我们调整 FS 以沿分段线性路径跟随略微弯曲的线。线检测由以下算法执行。

1. 每个白色像素 $(x, y)$ 被分配一个宽度 $W(x, y)$。这是通过取该像素的圆形像素邻域(参见图10.3)并增加直径完成的。如果二值图像的白色像素比例高于可调容差(默认 95%)，则接受一个直径。如果接受了一个直径，就提出下一个更大的直径，直到某个直径不被接受。于是该像素处的宽度 $W(x, y)$ 由该像素处接受的最大直径给出。特别地，这给出像素达到的宽度范围 $1 <= w_1 < dots < w_k = max W(x, y)$。

#figfile("10.3", [一些圆形掩模。这些是段传感器算法用于确定线宽时使用的圆形掩模样例。所示圆对应直径 2、4、6 和 8 像素。掩模是边长为奇数个像素的正方形，因为它们以唯一像素为中心], width: 72%)

临时列表 $L$、纤维数据集 $F$ 和取向场 $O$ 都初始化为空集。

2. 对每个白色像素，从最高宽度值开始并以递减宽度值继续，应用 CurveTracer(CT)。曲线用分段线性表示。用户指定四个参数，即线性段长度 $l_"lin"$、方向步长(度)$phi_"step"$、两个相邻线性段之间的最大角度步数 $n_"step"$(导致相邻线段间最大角度 $phi_"step" dot n_"step"$)，以及最小线长 $l_min$。
a. 对每个白色像素 $(x, y)$,CT 探测若干方向(默认 $phi_"step" = 3 degree$；这对应 60 个取向 $3 degree, 6 degree, dots, 360 degree$)。对每个方向，CT 从 $(x, y)$ 沿直线跟随 $2l_"lin"$ 个像素。对每个这些方向，计算平均宽度值，选择两个几乎相反(相对角度在 $[180 degree - n_"step" phi_"step", 180 degree + n_"step" phi_"step"]$ 中)且组合平均宽度最大的方向。对这两个方向的每一个，CT 现在分别按如下进行，使用包含起始点的点列表 $P$。
i. 沿当前方向 $phi_c$ 移动 $l_"lin"$ 个像素，把终点 $p$ 加入 $P$。如果沿着这条线的平均宽度低于 1，从线的末端移除所有宽度为 0 的像素，然后继续从末端移除像素(可能有宽度大于 0)，直到平均宽度至少为 1。然后把线的新终点 $p$ 加入 $P$ 并停止。
ii. 从 $p$ 向 $2n_"step" + 1$ 个方向 ${phi_c - n_"step" phi_"step", phi_c - (n_"step" - 1) phi_"step", dots, phi_c + n_"step" phi_"step"}$ 探测 $2l_"lin"$ 个像素，并计算每个方向的平 均宽度值。把新的 $phi_c$ 设为平均宽度最高的方向。
iii. 返回步骤 1。
b. 当 CT 两个方向的搜索都到达终点时，确定线段组合长度，若大于 $l_min$，则把两段的点列表存入 $L$。CT 如图10.4所示。
c. 下一步，按长度顺序调用 $L$ 中的段，长段优先。对每个段，对段上每个像素查找取向场 $O$(首次调用时为空)。如果段像素中少于 30% 在 $O$ 中有冲突取向条目——即 $O$ 中的条目与段的取向之差小于可调容差角(默认 20°)—则该段被接受为有效。对段像素的每个在直径 $w_j + 2$ 像素的圆形邻域内(以避免 CT 未完美跟随最大宽度路径时出现重复线)的像素，把段的取向存入 $O$，覆盖可能的先前条目。该段然后也加入 $F$。如果段上至少 30% 像素有冲突取向，我们有以下情况。
i. 如果 $O$ 对任何端点都不带冲突取向，则丢弃该段。

#figfile("10.4", [CT 算法示意。探测距离是 CT 步长的两倍。默认地，CT 在每步探测三个方向，方向数及其间角度可由用户调整。探测方向用三种蓝色调显示。所选方向随后标为绿色，其它标为红色], width: 78%)

ii. 否则，从段中迭代移除有冲突取向的端点，直到剩余段的端点不再有冲突取向。如果所得段长度高于最小纤维长度阈值，则把这个新段加回 $L$ 并移除原段。当调用新段长度时重新访问它。

由于线因散射而模糊，且预处理通常增强线宽，FS 倾向于发现比人类专家更大的线宽(参见[8]中的基准数据集)。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[10.4 取向场]]
我们利用 FS 提供的单独线数据来识别纤维的局部取向场。这些比简单汇总统计或取向直方图提供更详细的细胞骨架图景，因为它们考虑局部特征。取向场是细胞中充满相似取向纤维的连续区域。场的局部取向可能在细胞上缓慢变化，以涵盖弯曲细胞的情形，其中应力纤维跟随细胞形状。作为输入，我们使用表示纤维传感器在每个像素确定的线取向的取向图。我们的算法使用松弛标号，由[31]首次描述。

作为第一步，用间距为 $a$ 的矩形等距像素网格覆盖图像。网格点在下面定义块。网格最小间距为 5 像素。当覆盖图像中细胞区域的块数 $b$ 超过 500 时，间距相继以两像素步长增加。结果，非平凡块的最大数为 500。这样，算法可以处理不同放大率的图像和不同大小的细胞。

对每个块，我们使用以网格点为中心、$sigma = max(15, floor(1.2a))$ 的方形各向同性高斯掩模给附近像素赋权。掩模从中心的长度在每个方向为 $l = floor(2.5 sigma)$ 像素，之后截断。利用取向图和这些权重，我们为每个块得到取向直方图。然后这个取向直方图用 $sigma = 6 degree$ 的环绕高斯核平滑。平滑直方图的所有极大值被存为该块的局部取向。如果平滑直方图的若干相邻 bin 具有相同的局部极大值，使用最左 bin，对应最小角度。

要执行松弛标号，必须有若干具有固定取向的块可用作种子。为获得可靠结果，希望有尽可能多的种子块。因此，我们尝试至少确定 $s = 0.05b$ 个种子块。为此我们收集所有只有一个取向的块并应用以下清理过程：
1. 只保留最大的连续区域。
2. 制作用高斯核($sigma = 6 degree$)平滑的块取向直方图，并确定全局最大值 $phi_"max"$。
3. 从 $k = 0$ 开始，确定取向 $phi$ 满足 $|phi - phi_"max"| <= k$ 的最大连续块区域。然后以 1 为步长增加 $k$，直到 $k = 6$ 或直到最大连续块区域达到或超过块数 $s = 0.05b$。

如果种子块数小于 $s$，我们对所有块重复清理过程，在步骤 2 中使用每个块的所有取向。

一旦有了一组带种子取向的种子块，我们固定这些取向，并对所有非种子块的所有取向执行松弛标号。对于松弛标号，我们使用 von Mises 型兼容函数
#eqn("10.1")[$ f(phi) = C + B exp(A cos(2 phi)), quad f(0) = 1, quad f(90 degree) = -1, quad f(sigma) = 0, $]
#noind[其中从 $sigma = 15 degree$ 开始。如果最大场包含少于 2/3 的线像素或少于 85% 的块，我们重复松弛标号，以 $5 degree$ 步长增加 $sigma$，最大到 $sigma = 25 degree$。]

为防止中程取向变化过大，松弛时我们不只使用最近邻，而是每个块与周围块以各向同性高斯权重相互作用，高斯标准差 $sigma = 5$ 块。每个块还有一个虚拟取向，如果块的取向都不匹配其邻域，其概率将缓慢增加。与种子块相邻并在其一个取向上达到概率 0.999 的块将转为种子块，因此场将逐渐"冻结"以确保收敛。

#figfile("10.5", [取向场检测。FS 提取的线段(左上图)按局部取向着色，给出五个主导取向场(其范围和局部取向显示在其它图中)。确实，场的颜色(表示其局部取向)仅略有变化], width: 92%)

当松弛收敛时，保存所得场并从块中移除其对应取向。如果剩余非平凡块不形成连续区域，则移除所有低于最小尺寸 $s$ 的区域。然后重复该过程直到没有非平凡块剩余。最后，每条纤维被归入其局部取向最匹配自身取向的取向场(图10.5)。如果纤维取向与所有局部取向场偏离超过 $15 degree$，则不关联到任何场。

#text(size: 10.8pt, weight: "bold")[10.4.1 取向场演化]
在刚度 10 和 30 kPa 基底上的大多数细胞中，24 小时内出现单一取向场，包含超过 80% 的应力纤维长度。为说明取向场随时间的演化，我们用灰色圆表示每个时间点的取向场，其灰度显示该场所代表的纤维长度相对量，因此当所有纤维都包含在场中时圆为黑色。场中纤维取向的标准差用每个圆上的误差条显示。中间或刚性凝胶上典型细胞的取向场演化如图10.6所示。

图10.7显示刚度 1 kPa 软基底上细胞的一个典型取向场演化。在此类软基底上的细胞中，细胞骨架有序度低得多，这反映为随时间发现大量小取向场。在纤维无序的细胞中，取向场通常只出现在少数图像中。虽然此类场可视为虚假的，它们仍用于说明肌动蛋白细胞骨架的无序性。

#figfile("10.6", [刚度 >= 10 kPa 基底上典型细胞的取向场时间序列，每个时间点用灰色圆表示，其灰度显示该场所代表的纤维长度相对量(当所有纤维都包含在场中时圆为黑色)。场中纤维取向的标准差用每个圆的误差条显示。正如刚性基底上细胞的典型情形，几小时后出现单一主取向场并在整个成像时间内保持稳定], width: 82%)

#figfile("10.7", [刚度 1 kPa 基底上典型细胞的取向场时间序列(记号同图10.6)，有若干局部取向场指示较无序的细胞骨架。虽然随时间出现一个主导取向场，较小取向场一直冒出直到结束], width: 82%)

#figfile("10.8", [刚度 10 kPa 基底上细胞的取向场时间序列(记号同图10.6)。初始主取向场在 10 小时后开始衰减，并被一个几乎与其垂直的新取向场取代], width: 82%)

在许多凝胶上的许多细胞中，细胞骨架并非仅由一个取向场充分描述，而是部分有序。经常观察到的演化开始时细胞骨架几乎混沌，短寿命的小取向场随时间收敛为主要取向场，如图10.6和10.7。这一过程可能需要 4 到 20 小时，甚至在 24 小时观察期结束时仍未完成。然而也有情形，一个已稳定许多小时的主取向场在细胞开始移动时突然分散(对应图10.6和10.7时间轴反转)。

在少于 5% 的细胞中观察到的行为如图10.8所示。在此情形，存在稳定的主取向场，在某个时间点新取向场开始形成，原主场开始消散。这种行为需要对潜在细胞动力学和细胞骨架有序度的适当统计表示进行更彻底研究。阐明这种行为留待未来研究。

#text(size: 10.8pt, weight: "bold")[10.4.2 后向嵌套描述符分析]
为了用取向场进行定量分析，我们在[10]中设计了简单的低维取向场表示(10.2)。记 $M$ 为细胞图像中所有纤维像素数，$m_1$ 表示最大取向场中纤维像素数，$m_2$ 为所有较小场合计像素数。$M - m_1 - m_2$ 然后计数由于取向强烈偏离而不适合任何取向场的"游离"纤维像素。为比较相对直径而非相对面积，我们观察量
#eqn("10.2")[$ bold(x) = (x_1, x_2, x_3) := (sqrt(m_1 / M), sqrt(m_2 / M), sqrt(1 - (m_1 + m_2) / M))^T in S^2 $]
#noind[位于二维球面上。在此表示中，球面数据位于第一卦限。我们观察到点倾向于聚集在 $x_2 = 0$ 平面附近，代表具有单一取向场的细胞，参见图10.9。]

#figfile("10.9", [由(10.2)得到的 $S^2$ 上取向场代表的可视化(蓝点)，后向嵌套数据描述符由最佳近似大圆(蓝线)及嵌套均值(红星)给出。所有图像对应在凝胶上 16 小时。左上：1 kPa 凝胶上 135 个固定细胞；右上：10 kPa 凝胶上 127 个固定细胞；左下：1 kPa 凝胶上 59 个活细胞；右下：30 kPa 凝胶上 53 个活细胞], width: 86%)

为了解释活细胞观察，我们把这些观察与在不同时间于凝胶上固定后的细胞时间序列比较。我们针对每种凝胶刚度以凝胶上 4 小时间隔拍摄固定细胞图像。样本量显示在表10.1中。这些细胞用鬼笔环肽染色，而活细胞用 liveAct 转染。为把活细胞实验与固定细胞实验比较，我们只考虑与固定时间对应的活细胞影片图像。由于每种凝胶有 50 到 60 部影片，相比固定细胞，可以预期活细胞数据方差更高。一些被研究样本显示在图10.9中。

#tableblock("10.1", [不同杨氏模量和培养时间下 hMSC 骨架图像的样本量，左为固定细胞，右为活细胞],
 table(
  columns: (auto, auto, auto, auto, auto, auto, auto, auto),
  inset: 3pt, align: center, stroke: 0.4pt + luma(160),
  table.header([时间], [1 kPa], [10 kPa], [30 kPa], [时间], [1 kPa], [10 kPa], [30 kPa]),
  [4h], [159], [168], [153], [活细胞], [59], [54], [53],
  [8h], [163], [164], [153], [], [], [], [],
  [12h], [176], [171], [173], [], [], [], [],
  [16h], [135], [127], [147], [], [], [], [],
  [20h], [138], [126], [127], [], [], [], [],
  [24h], [166], [152], [152], [], [], [], [],
 ))

我们通过应用来自[32]的主嵌套大球降维来分析 $S^2$ 上的样本。这意味着我们首先识别最佳拟合数据的大圆(按累积球面距离平方)，然后沿大圆正交投影数据到这个大圆，并确定其上的 Fréchet 均值，称为嵌套均值。两者共同给出我们的后向嵌套数据描述符。为估计其方差，即大圆和嵌套均值的方差，我们使用来自数据的 $B = 1000$ 个自助复制。图10.10显示后向嵌套描述符和自助均值，说明嵌套均值估计量的散布。

#figfile("10.10", [最佳拟合大圆及嵌套均值。对每个时间和样本，显示 $B = 1000$ 个自助样本的嵌套均值以说明均值方差。行从上到下：1 kPa 凝胶、10 kPa 凝胶、30 kPa 凝胶], width: 92%)

较低样本量导致活细胞方差明显更高，正如预期。然而，同一基底上的固定细胞和活细胞彼此显著不同。

软($E = 1$ kPa)凝胶上的活细胞显示很少时间演化，而固定细胞展现出向主导主场的发展，具有很少较小场并最终有较少游离纤维。对于较硬凝胶上的细胞，固定细胞加强其主场，主要以牺牲游离纤维为代价，而活细胞这种效应更强，随时间导致游离纤维也更少。值得注意的是，对固定细胞，我们观察到 16 和 20 小时后游离纤维数增加，这在活细胞中不发生。[10]中为后向嵌套描述符发展的 $T^2$ 假设检验证实该效应显著。

进一步检查如[10]所指出，用取向场分解描述细胞时，固定细胞的时间演化停止并大约在 12 小时，之后甚至常常逆转，暗示细胞分裂速率增加，尽管先前已挑出接近分裂过程的细胞，参见第10.2节。虽然这些细胞未被有意同步，但接种后特定时间后细胞分裂速率增加并不奇怪，因为胰酶消化和重新接种略微降低了细胞周期的各向同性时间分布。对活细胞未观察到此类效应，因为细胞分裂期间的所有影片都被排除。统计分析证实我们最初的假设：由于群体子集不同，直接比较活细胞和固定细胞结果很复杂，并指出未来研究仔细实验设计包括适当对照的重要性。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[10.5 展望]]
在本章中，我们简要说明了在 SFB 755 项目 B8 中历经 8 年发展的统计生物物理工具箱(我们衷心感谢其支持)，并应用一组典型描述符(平均大圆及其嵌套均值)作为示例，突出固定细胞和活细胞肌动-肌球蛋白细胞骨架结构的差异。未来应用包括在空间和时间上追踪应力纤维，以及在许多其它高要求研究领域中的使用。

例如，对迁移细胞的研究表明各种经典描述的应力纤维类型(背侧、腹侧和弧)出现在迁移细胞内不同位置[21,24–28]。随时间跟踪纤维动力学将进一步认识应力纤维的形成和功能。把我们的工具箱应用于活细胞成像，似乎有希望得到细胞骨架的无偏统计分类，把时间和空间持续性与功能联系起来。最近[29]描述了一种分析牵引力显微数据的新方法，即基于模型的牵引力显微术。这里必须检测和标记细胞应力纤维，以便把力与纤维位置联系起来，并进一步认识细胞力产生及其向基底的传递。

#text(weight: "bold")[致谢] 所有作者衷心感谢德国研究基金会(DFG)在合作研究中心 SFB 755 "纳米尺度光子成像"项目 B08 以及格廷根大学开放获取出版基金的资助。SH 也感谢 Felix-Bernstein 生物科学数学统计研究所和大众基金会 Niedersachsen Vorab 的支持。FR 感谢大众基金会在 Niedersachsen Israel 框架(MWK-VWZN2722)内的资助。作者感谢 Julian Rüger 对早期版本 FS 的贡献。

#refhead()
#refs-list(
 [1. Discher, D.E., Janmey, P., Wang, Y.L.: Tissue cells feel and respond to the stiffness of their substrate. Science *310*(5751), 1139–1143 (2005)],
 [2. Rehfeldt, F., Engler, A.J., Eckhardt, A., Ahmed, F., Discher, D.E.: Cell responses to the mechanochemical microenvironment—implications for regenerative medicine and drug delivery. Adv. Drug Deliv. Rev. *59*(13), 1329–1339 (2007)],
 [3. Engler, A.J., Sen, S., Sweeney, H.L., Discher, D.E.: Matrix elasticity directs stem cell lineage specification. Cell *126*(4), 677–689 (2006)],
 [4. Zemel, A., Rehfeldt, F., Brown, A.E.X., Discher, D.E., Safran, S.A.: Optimal matrix rigidity for stress-fibre polarization in stem cells. Nat Phys *6*(6), 468–473 (2010)],
 [5. Wen, J.H., Vincent, L.G., Fuhrmann, A., Choi, Y.S., Hribar, K.C., Taylor-Weiner, H., Chen, S., Engler, A.J.: Interplay of matrix stiffness and protein tethering in stem cell differentiation. Nat. Mater. *13*(10), 979–987 (2014)],
 [6. Swift, J., Ivanovska, I.L., Buxboim, A., Harada, T., Dingal, P.C.D.P., Pinter, J., Pajerowski, J.D., Spinler, K.R., Shin, J.W., Tewari, M., Rehfeldt, F., Speicher, D.W., Discher, D.E.: Nuclear lamin-a scales with tissue stiffness and enhances matrix-directed differentiation. Science *341*(6149) (2013)],
 [7. Zemel, A., Rehfeldt, F., Brown, A.E.X., Discher, D.E., Safran, S.A.: Cell shape, spreading symmetry, and the polarization of stress-fibers in cells. J. Phys. Condens. Matter *22*(19), 194110 (2010)],
 [8. Eltzner, B., Wollnik, C., Gottschlich, C., Huckemann, S., Rehfeldt, F.: The filament sensor for near real-time detection of cytoskeletal fiber structures. PLoS One *10*(5), e0126346 (2015)],
 [9. Huckemann, S., Kim, K.R., Munk, A., Rehfeldt, F., Sommerfeld, M., Weickert, J., Wollnik, C.: The circular sizer, inferred persistence of shape parameters and application to early stem cell differentiation. Bernoulli *22*(4), 2113–2142 (2016)],
 [10. Huckemann, S.F., Eltzner, B.: Backward nested descriptors asymptotics with inference on stem cell differentiation. Ann. Stat. *46*(5), 1994–2019 (2018). ArXiv:1609.00814],
 [11. Belin, B.J., Goins, L.M., Mullins, R.D.: Comparative analysis of tools for live cell imaging of actin network architecture. BioArchitecture *4*(6), 189–202 (2014)],
 [12. Riedl, J., Crevenna, A.H., Kessenbrock, K., Yu, J.H., Neukirchen, D., Bista, M., Bradke, F., Jenne, D., Holak, T.A., Werb, Z., Sixt, M., Wedlich-Soldner, R.: Lifeact: a versatile marker to visualize f-actin. Nat. Methods *5*, 605 (2008)],
 [13. Szeliski, R.: Computer Vision: Algorithms and Applications. Springer (2010)],
 [14. Basu, S., Dahl, K., Rohde, G.: Localizing and extracting filament distributions from microscopy images. J. Microsc. *250*, 57–67 (2013). Retracted due to image copyright issues],
 [15. Faust, U., Hampe, N., Rubner, W., Kirchgeßner, N., Safran, S., Hoffmann, B., Merkel, R.: Cyclic stress at mHz frequencies aligns fibroblasts in direction of zero strain. PLoS ONE *6*(12), e28963 (2011)],
 [16. Chang, S., Kulikowski, C., Dunn, S., Levy, S.: Biomedical image skeletonization: a novel method applied to fibrin network structures. Medinfo *84*(2), 901–906 (2001)],
 [17. Dormann, D., Libotte, T., Weijer, C.J., Bretschneider, T.: Simultaneous quantification of cell motility and protein-membrane-association using active contours. Cell Motil Cytoskelet. *52*(4), 221–230 (2002)],
 [18. Lichtenstein, N., Geiger, B., Kam, Z.: Quantitative analysis of cytoskeletal organization by digital fluorescent microscopy. Cytometry A *54*(1), 8–18 (2003)],
 [19. Herberich, G., Würflinger, T., Sechi, A., Windoffer, R., Leube, R., Aach, T.: Fluorescence microscopic imaging and image analysis of the cytoskeleton. In: Conference record of the forty fourth Asilomar conference on signals, systems and computers (ASILOMAR), pp. 1359–1363 (2010)],
 [20. Sanchez, T., Chen, D.T.N., DeCamp, S.J., Heymann, M., Dogic, Z.: Spontaneous motion in hierarchically assembled active matter. Nature *491*(7424), 431–434 (2012)],
 [21. Tojkander, S., Gateva, G., Lappalainen, P.: Actin stress fibers—assembly, dynamics and biological roles. J. Cell Sci. *125*(8), 1855–1864 (2012)],
 [22. Alioscha-Perez, M., Benadiba, C., Goossens, K., Kasas, S., Dietler, G., Willaert, R., Sahli, H.: A robust actin filaments image analysis framework. PLOS Computational Biol. *12*(8), 1–23 (2016)],
 [23. Rogge, H., Artelt, N., Endlich, N., Endlich, K.: Automated segmentation and quantification of actin stress fibres undergoing experimentally induced changes. J. Microsc. *268*(2), 129–140 (2017)],
 [24. Ciobanasu, C., Faivre, B., Le Clainche, C.: Actin dynamics associated with focal adhesions. Int. J. Cell Biol. *2012*, 941292 (2012)],
 [25. Hotulainen, P., Lappalainen, P.: Stress fibers are generated by two distinct actin assembly mechanisms in motile cells. J. Cell Biol. *173*(3), 383–394 (2006)],
 [26. Naumanen, P., Lappalainen, P., Hotulainen, P.: Mechanisms of actin stress fibre assembly. J. Microsc. *231*, 446–454 (2008)],
 [27. Pellegrin, S., Mellor, H.: Actin stress fibres. J. Cell Sci. *120*, 3491–3499 (2007)],
 [28. Vallenius, T.: Actin stress fibre subtypes in mesenchymal-migrating cells. Open Biol. *3*, 130001 (2013)],
 [29. Soiné, J.R.D., Brand, C.A., Stricker, J., Oakes, P.W., Gardel, M.L., Schwarz, U.S., Vikram, D.: Model-based traction force microscopy reveals differential tension in cellular actin bundles. PLoS Comput Biol *11*(3), e1004076 (2015)],
 [30. Gottschlich, C., Mihailescu, P., Munk, A.: Robust orientation field estimation and extrapolation using semilocal line sensors. IEEE Trans. Inf. Forensics Secur. *4*(4), 802–811 (2009). https://doi.org/10.1109/TIFS.2009.2033219],
 [31. Rosenfeld, A., Hummel, R.A., Zucker, S.W.: Scene labeling by relaxation operations. IEEE Trans. Syst. Man Cybern. *6*(6), 420–433 (1976)],
 [32. Jung, S., Dryden, I.L., Marron, J.S.: Analysis of principal nested spheres. Biometrika *99*(3), 551–568 (2012)],
)
]
