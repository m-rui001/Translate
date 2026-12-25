#import "../template.typ": *
#chapter(7, "STED/RESOLFT 荧光纳米显微术中的分子数定量")[
#chap-author[Jan Keller-Findeisen、Steffen J. Sahl、Stefan W. Hell]
#chap-affil[德国格廷根马克斯·普朗克生物物理化学研究所纳米生物光子学系，Am Faßberg 11，37077 Göttingen，德国；德国海德堡马克斯·普朗克医学研究所光学纳米显微学系，Jahnstr. 29，69120 Heidelberg，德国]

#block(width: 100%, above: 0.2em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.8pt)
  *摘要*　定量测定样品中感兴趣分子的数目，已成为若干荧光纳米显微方法的强大能力。只要把 STED 或 RESOLFT 扫描纳米显微数据中的测量信号仔细关联到单个分子的贡献，就能可靠估计荧光分子数。为此需分析所得光子统计中的高阶特征，例如单荧光团发射的反聚束性质，或多次开/关切换循环之间信号方差的特征。本章讨论迄今在 STED/RESOLFT 纳米显微术中计数分子所展示的概念与方法。
]

= 引言

理想情况下，显微镜能分辨并绘出样品中的所有特征。直到 21 世纪初，人们普遍认为使用透镜的光学显微镜无法分辨纳米尺度特征 [1]。但到 1990 年代中期，克服长期存在衍射壁垒的物理概念已被提出，超分辨远场荧光显微术（“纳米显微术”）此后发展迅猛。现代荧光纳米显微镜分辨率能力大幅提高——甚至能分辨仅几纳米间距的分子——深层原因在于范式转变：分子的区分不再通过所用光的聚焦实现，而是把分子暂态转移到不同状态（通常是荧光“开”与“关”态），从而在使用（衍射受限）照明图样探测其信号时能够区分 [2]。

绘图的一个重要方面是：暂态状态变化可以空间受控（即坐标靶向）或空间随机方式发生。第一类在受激发射损耗（STED）[3, 4]、饱和结构照明显微术（SSIM）[5] 与可逆饱和/可切换光学荧光跃迁（RESOLFT）[6, 7] 中实现。这些方法中，具有一个或多个强度极小的光图样在光学上把分子在“开”与“关”态之间切换，从而把除强度极小处或其附近以外的所有分子转移到其中一个态。让光图样扫过样品，确保每个分子至少一次落入亚衍射尺寸区域，从而在该时刻与其已分辨邻居处于不同状态。

沿三个空间维度的最高综合分辨率已在具有两个相对透镜的 STED 或 RESOLFT 显微镜中实现，其中两透镜的照明与探测荧光可相干组合 [8–10]。

空间随机方法包括光激活定位显微术（PALM）[11] 与随机光学重建显微术（STORM）[12]，它们让彼此靠近的分子独立进入开态，单个分子可发射多个、理想情况下大量荧光光子；收集的信号用于以亚衍射精度估计孤立分子位置。同样，利用两个相对透镜相干组合荧光，已实现很高且接近各向同性的三维分辨率 [13]。

近年突破性发展 MINFLUX 以最小发射荧光通量达到最终分子尺度——1 纳米分辨率 [14]。MINFLUX 采用空间随机单分子切换，但利用一个或多个提供坐标的激发光强度极小，使受控已知的极小位置与分子位置重合，从而以极少的已记录荧光光子高效确定分子位置。

尽管空间随机方法能提供分子图 [15]，用随机方法计数分子并不像看起来那么简单。在开态停留期间未发射足够光子而被探测不到的分子，或根本未进入开态的分子，会完全漏掉；其他分子可能反复进入开态而被多次计数，因此需要仔细且非平凡的校准。因此，原则上只进入一次开态的荧光团更有利，但此类荧光团只能允许一次超分辨记录，意味着分子计数不可重复。另一需考虑方面是逐个计数分子需要较长记录时间，期间分子须保持静止。

相反，STED 与 RESOLFT 显微术不基于单分子探测，通过同时记录给定坐标处所有分子的信号，具有潜在速度优势；但也正因如此，使基于系综的纳米显微成像模式中分子计数颇具挑战。多数情况下，实验中单个分子的实际亮度难以得知，因为样品中没有空间稀疏、独立存在的分子；此外局部环境异质性可引起分子亮度局部变化。不过若能可靠估计单个分子对记录图像的平均贡献，参与分子数便可简单由荧光信号幅度推出。

提取 STED 或 RESOLFT 显微镜中分子数的可靠方法非常可取，且已取得实质进展。事实上，仔细分析 STED 与 RESOLFT 成像中的光子到达统计，尤其研究 (1) STED 中荧光光子同时到达的出现，以及 (2) RESOLFT 中同一扫描位置重复记录信号的涨落，可揭示记录光子统计对分子数及其亮度的高阶依赖。如此分析可分离数目与亮度，从而绘出图像中分子数。所利用的效应与统计特征完全兼容 STED 与 RESOLFT 的亚衍射分辨率，也可直接应用于活细胞成像。

下面介绍这两种相对较新的定量纳米显微方法，重点在超越纯粹“经典”散粒噪声描述的统计建模。

== 分子贡献函数（MCF）

类似于对应理论点源像的点扩散函数（PSF），可把分子贡献函数（MCF）定义为单个荧光团被计数光子的平均数的定量空间分布。知道 MCF 后，对所有记录图像为各单分子贡献之和的线性成像系统，计数分子就成为用 MCF 归一化图像的直观任务。例如空间不变线性成像系统把每个扫描位置 $x$ 的测量图像 $Y(x)$ 表示为数密度 $n(x)$ 与 $"MCF"(x)$ 的卷积：

#eqn("7.1")[$ Y(x) = (n ** "MCF")(x) + epsilon(x), $]

#noind[其中 $**$ 为卷积算子，$epsilon(x)$ 描述测量噪声，即某幅记录图像相对平均（无噪声）图像的偏差。由数据估计未知数密度 $n(x)$ 便简化为用仔细校准的 MCF 对数据反卷积。]

在定义的孤立区域内计数分子数——原则上可小到分辨率尺度——意味着把区域内图像数据和除以单分子平均总信号，即 MCF 的积分。

尽管本章大部分理论为记号简单采用连续函数表述，应理解所有记录的显微数据都是像素化的，像素尺寸小于空间分辨率。连续与离散数据网格之间的过渡很直接，可在方便处隐式实现。

注意任何具有线性成像条件及独立同行为荧光团的荧光显微技术都有 MCF，可用于绘出荧光团数。但 MCF 与单分子总信号取决于所用光学、测量性质和所选荧光团。因此定量 STED/RESOLFT 纳米显微术的主要任务，是从数据集本身内在地确定每荧光团平均信号。

= 带符合光子探测的 STED 纳米显微术

荧光显微术中同时光子到达统计的测量已被证明可识别单个荧光团 [16, 17]、提高荧光显微分辨率 [18, 19]，并用于分析空间中分布的单个分子簇 [20, 21]。下节导出共聚焦与 STED 显微术中同时光子到达的完整成像模型，随后描述活细胞成像实验。

在具有脉冲照明光源的扫描荧光显微镜中（光子符合测量的首选方法），样品在每个记录像素位置经历一定数量光脉冲。若激发脉冲持续时间远短于荧光寿命，则每个分子每脉冲最多被激发一次。当扫描焦点中心与分子坐标重合时，分子被激发并产生一个探测光子的概率称为分子亮度 $lambda$。它可能随局域环境变化，但这里假设给定位置（已分辨区域内）所有分子共享相同亮度，且 $lambda(x)$ 随时间恒定。若分子每脉冲都贡献一个探测光子，则达到最优 $lambda = 1$。实践中强激发会导致光漂白增加并展宽饱和区（激发斑展宽），须避免。荧光团量子产额有限，探测光学也不能收集探测每个发射光子，故分子亮度远低于 1（通常约 0.01）。不在扫描焦点中心的分子，其有效分子亮度还须乘以 PSF $h$。这些方面包含在 MCF 中。目标是测量每个光脉冲后样品探测光子数的统计。

适宜实验安排 [22] 中，来自扫描坐标处所有分子的探测光子经分束器阵列随机分配到四个同等灵敏探测器，以测量每个脉冲的探测光子数（见图 7.3a）。至少分配到一个光子的探测器视为激活，计为一次探测事件；激活探测器数成为实验可测量。若能以至少相邻光脉冲间隔的时间分辨率直接定量探测荧光光子数，将简化统计模型与实验装置，非常可取；但当时进行这些实验时，具有大于荧光寿命死时间的单光子计数 APD 阵列被认为是同时到达光子探测能力与实验工作量之间的可接受折中。

== 统计模型

单分子在激发脉冲持续时间内发射一个以上光子的概率可忽略。因此光子发射过程可用多项随机过程很好描述，其中 $lambda_i$ 是位于 $u_i$ 的分子 $i = 1, dots, N$ 的分子亮度。分子在当前扫描位置 $x$ 对探测贡献一个光子的概率为 $p_i(x) = lambda_i h(x - u_i)$，$h$ 为系统 PSF。

由叠加与分子标记独立性，每个扫描位置贡献光子数服从独立伯努利试验之和的离散概率分布，参数 $p_i$。单脉冲中恰有 $k$ 个光子贡献的概率记为 $Q_k(x)$。对 $k = 1, 2$：

#eqn("7.2")[$ Q_1(x) = sum_(i=1)^N p_i(x) product_(j != i)(1 - p_j(x)), quad Q_2(x) = sum_(i=1)^N p_i(x) sum_(j > i) p_j product_(k != i,j)(1 - p_k(x)), $]

#noind[表达恰有一个或两个分子贡献光子的所有可能。$p_i(x)$ 远小于 1，忽略 $p_i(x)$ 高阶项可简化：]

#eqn("7.3")[$ Q_1(x) approx sum_(i=1)^N p_i(x), quad Q_2(x) approx 1/2 [(sum_(i=1)^N p_i(x))^2 - sum_(i=1)^N p_i(x)^2]. $]

#noind[$Q_2$ 近似为从任意分子获得两个光子的概率减去所谓“反聚束项” $sum_i p_i(x)^2$，后者计入两个光子来自同一分子的非物理情形。]

=== 激活探测器上的分布

由于所用探测器不能定量探测入射光子数，贡献光子数信息部分丢失。该损失可用几何因子计入。例如 $beta = (d - 1)\/d$ 是 $d$ 个可用探测器中两个光子落在两个不同探测器上的概率。设 $D_i(x)$ 为每个扫描位置激活探测器平均数。忽略 $Q_i$ 高阶项得

#eqn("7.4")[$ D_1(x) approx Q_1(x), quad D_2(x) approx beta Q_2(x). $]

#noind[使用 $d = 4$ 个探测器，相比探测所有贡献光子的理想情形，约损失 25% 双光子入射事件。记 $n(x)$ 为局部荧光团密度，$lambda(x)$ 为分子亮度（仅在 $n(x) > 0$ 处定义）。向连续网格过渡可简单通过 $sum_(i=1)^N p_i(x)^j -> (p^j n) ** h^j$，$**$ 为卷积算子。连续网格上每光脉冲激活探测器平均数为]

#eqn("7.5")[$ D_1^m(x) = ((lambda n) ** h^m)(x), quad D_2^m(x) = beta/2 [((lambda n) ** h^m)^2 - (lambda^2 n) ** h_m^2](x), $]

#noind[其中 $m$ 表示成像模式（$m = {"c", "s"}$ 分别对应共聚焦或 STED 记录），影响 PSF 宽度。若 $(lambda n) ** h$ 不比 1 小很多，例如同时记录分子数很大，则须包括额外高阶项。包含可能泊松背景贡献与高阶项的表达式见 [22]（补充说明）。$D_2^m$ 包含有趣的反聚束项 $(lambda^2 n) ** h_m^2$，它二次依赖于 $lambda(x)$，因此是关键参数。]

=== 分子密度与亮度分布估计

平均激活探测器数 $D_(1,2)^m$ 可由实验中激活探测事件出现次数 $Y_(1,2)^m(x)$ 除以重复次数 $t$（每像素施加的激光脉冲数）经验估计。所需分子密度与亮度分布最终通过用模型 (7.5) 拟合数据提取。这由快速邻近梯度算法 FISTA [23] 完成，它最小化模型与实验之间的平方距离，同时惩罚 $lambda(x)$ 的强烈变化。估计的分子密度 $hat(n)(x)$ 与分子亮度 $hat(lambda)(x)$ 是约束优化问题的解：

#eqn("7.6")[$ "argmin"_(n, lambda) sum_(m in {"c","s"}) sum_(i=1)^2 alpha_(i m) (D_i^m (n, lambda) - Y_i^m / t)^2 + gamma phi(lambda) quad "s.t." n(x) >= 0, lambda(x) >= 0, $]

#noind[其中 $alpha_(i j)$、$gamma$ 为正权重参数，$phi$ 为典型惩罚项，取亮度拉普拉斯 $phi(lambda) = nabla^2 lambda$ 以强制亮度分布光滑。]

(7.6) 中同一标样在共聚焦与 STED 两种成像模式下的数据联合优化，实践中有优势；只限制于一种成像模式的拟合也很直接。适当选择 $gamma$ 后，惩罚足以稳定 (7.6) 的解，防止亮度在低于分辨率的尺度上强烈空间振荡。权重参数 $alpha_(i m)$ 选为所有最小二乘残差大致同尺度（$alpha_(i m) approx 1 \/ sum_x Y_i^m(x)$）。为纳入非负约束，用平方变量 $m^2(x)$、$q^2(x)$ 替换 $n(x)$、$lambda(x)$，对 $m(x)$、$q(x)$ 求解 (7.6)。数值优化初值选为反卷积的单个激活探测器图像，对给定合理平均分子亮度给出初始分子密度。

模型与测量偏差的主要原因是散粒噪声。有趣的是，在给定位置有分子信号处（如来自单簇），估计分子数 $hat(n)$ 与亮度 $hat(lambda)$ 的相对标准差（RSTD）可解析导出（见 [22]）：

#eqn("7.7")[$ "RSTD"(hat(n)) = "RSTD"(hat(lambda)) prop sqrt((n - 1)/(n lambda^2 t)) $]

#noind[并得到模拟证实（见图 7.1）。计算与模拟均表明 RSTD 与实际分子数相当无关，在合成荧光团条件下（$lambda tilde 0.01$，$t > 10^3$ 即超过 1000 个脉冲）可低于约 20% [24]。]

注意 (7.5) 及可能推广的成像模型中，高阶项表示分子密度与 PSF 更高阶 $h_m^n$ 的卷积。原则上这些项代表图像中分辨率提高的部分，但其贡献相当低，因随分子亮度高阶缩放。这些高阶 PSF 的测量见图 7.2。

#figfile("7.1", [共聚焦模式单分子簇数目与亮度估计误差的模拟。a、c：相对估计分子数 $hat(n)\/n$；b、d：相对估计亮度 $hat(lambda)\/lambda$。a、b 中分子数 $n$ 在 1–50 变化，亮度 $lambda = 0.013$；c、d 中亮度在 0.005–0.035 变化，分子数固定 $n = 10$。照明脉冲数为 $2.5 times 10^4$（a、b）与 $4 times 10^4$（c、d）。PSF 的 FWHM 为 240 nm。图中给出均值、分位数（15%、85%）及解析导出的相对标准差。], width: 86%)

== 内在分子亮度校准

双链 DNA（dsDNA）易于合成并受控标记。用最多四个 ATTO 647N 荧光团标记 dsDNA，并稀疏固定在玻璃表面，可作受控测量，同时通过观察单个漂白步骤独立估计荧光团数。具有四条等效探测通道的显微镜示意如图 7.3a。在共聚焦模式、每像素 $t = 3000$ 个激发脉冲下，扫描图像中每荧光团收集 6000–7500 个光子，荧光团数可以约 20% 不确定度估计，并与观察到漂白步骤数吻合（见图 7.3）。相比观察逐级漂白引起的亮度突变，其优势在于分子保持完整（除多次扫描中逐渐漂白），且观察漂白步骤常受同时漂白分子数不确定性的困扰。

#figfile("7.2", [共聚焦与 STED 模式下 1–4 个激活探测事件的 PSF。含最多 24 个 ATTO 647N、排成两条 41 nm 间距线的 DNA 折纸被稀疏固定，在共聚焦（a，64 幅单 DNA 图像叠加）与 STED（b，114 幅单 DNA 图像叠加）模式测量。右侧为穿过 PSF 中心的归一化线剖面；所有可用二维高斯峰函数拟合的叠加均给出所得 FWHM 值。$H$ 为最大值（事件数）。标尺 100 nm。], width: 88%)

== 计数 HEK293 细胞中的转铁蛋白受体

上节实验（图 7.2、7.3）中 ATTO 647N 漂白率低至每次完整扫描约 3% [22]，因此可紧接着作 STED 记录，把两次记录的光子统计结合，优化算法可用两个数据集求解 (7.6)。联合数据给出分子数，主要来自共聚焦记录的统计信息，而空间二维分辨率约 50 nm 主要来自 STED 记录。利用荧光显微镜观察细胞内部的能力，计数了人胚肾 293（HEK293）细胞中的转铁蛋白受体（TfR）分子。TfR 分子由偶联 ATTO 647N 的 DNA 适体标记，因为把单个荧光团连接到每个适体分子上可高精度进行 [25]；适体设计为与靶标一一化学计量结合，定量便很直接。TfR 簇分布图像见图 7.4。利用两个激活探测事件的信息，可估计每个细胞内化 TfR 总数约 100000。此外，该计数方法可确定细胞内化 TfR 的分子密度变化，这是定量 Western blot 等常规测量做不到的。借助 STED 记录的空间分辨率，多数胞内 TfR 可视为分离簇。有趣的是，每个孤立簇中估计 TfR 数近似服从指数分布，期望约 $6.0 plus.minus 1.9$；也表明单个簇容量可容纳 20 个以上 TfR 分子，因为测量在多达 20 个荧光团范围内都与指数分布吻合良好。

#figfile("7.3", [含最多四个 ATTO 647N 标记的双链 DNA 的实验装置与测量。a：带四个独立探测通道的共聚焦/STED 显微镜。BS：1:1 分束器；$D_i$：第 $i$ 个探测器（$i = 1$–4）。b：单条 dsDNA 的荧光漂白步骤（相应斑点在 d 中以同色三角标出）。c：由光子入射分析得到的染料分子数（均值与标准差）与同一条 dsDNA 探测漂白步骤数比较（红线 $y = x$）。d、e：共聚焦模式测得单光子与双光子探测事件的示例图像；(e) 中空心三角标出仅含单个染料分子的 dsDNA 位置。f：由 (d)、(e) 数据建立的 ATTO 647N 分子数图。$H$ 为色标最大值，d、e 表示事件数，f 表示分子数。标尺 1 µm。], width: 88%)

#figfile("7.4", [计数 HEK293 细胞中转铁蛋白受体（TfR）数。活细胞与偶联 ATTO 647N 的抗 TfR 适体孵育，洗去过量适体后化学固定；染色受体以共聚焦与 STED 模式按 $z$ 方向 100 nm 步进成像。a：沿 0.9 µm 深度共聚焦与 STED 图像（原始数据）的轴向投影和。b：由共聚焦与 STED 记录光子统计估计的三维分子图，颜色表示轴向位置。c：a、b 中框区的分子图等值面，包含该区域所有分子的 70%，各段分子数列于下方。d：每个识别出的分离段估计 TfR 数直方图；红线为每个斑点最多 24 个分子的出现次数指数拟合（插图为拟合残差）。标尺 1 µm。], width: 88%)

= RESOLFT 纳米显微术中的均值与方差

RESOLFT 实验需要具有开、关态的可切换荧光团 [2]。为简单起见，这里只讨论正成像模式，即 MCF 具有锐利亚衍射正信号峰；这是常用成像模式。另一常见假设是分子独立在态间切换并独立发射荧光。

可分两个主要步骤。首先，荧光团只在以当前扫描位置 $s$ 为中心的锐利亚衍射区域内从初始所在的关态转移到开态。实践中先用衍射受限焦点激活荧光团，再用中心强度极小的甜甜圈形焦点去激活外围荧光团 [6]。第一步之后单个荧光团被有效激活概率的空间分布称为激活概率 $p(x)$。RESOLFT 的第二步主步骤是记录激活荧光团的荧光信号来读出；单个已激活荧光团在读出时间内平均记录荧光光子信号的空间分布为 $lambda(x)$，通常正比于共聚焦 PSF，也可在 STED 模式执行 [26]。

因此 RESOLFT 纳米显微术的 MCF 为激活概率乘以平均读出信号：

#eqn("7.8")[$ "MCF"(x) = p(x) lambda(x). $]

#noind[下面研究切换步骤对所得光子统计的影响。为展示 RESOLFT 两步成像过程的主要统计性质，分析简化模型。]

== 可切换荧光团荧光的累积量

先假设 $n$ 个分子都有相同激活概率 $p$ 和相同亮度 $lambda$（单个已激活荧光团获得的平均信号），并假设测量过程无空间依赖（例如孤立分子簇情形，扫描位置与簇位置重合）。有三个未知性质（分子数、激活概率、亮度），却只测量一个变量（荧光信号）。如何仅凭一个测量变量取回未知性质？基本思想是利用超出均值的测量信号高阶特征（累积量）分离未知性质。图 7.5 说明：产生相同均值信号的不同参数选择，其方差（或其他高阶特征）仍可不同。对纯泊松分布信号，所有累积量都回到同一值即信号均值。结果表明 RESOLFT 纳米显微术中的切换步骤是分离数目与亮度的关键因素。

目标是计算给定 $p$、$lambda$ 时单分子荧光信号的累积量。信号可建模为两步随机过程：第一步激活，第二步已激活荧光团发射光子。激活建模为成功概率 $p$ 的伯努利过程，荧光团激活状态由伯努利随机变量 $A$ 表示；若荧光团处于开态，平均产生 $lambda$ 个探测光子，用泊松分布建模。因此给定激活状态 $A$ 时描述荧光团信号 $B$ 的随机变量为

#eqn("7.9")[$ B | A = 1 tilde "Poisson"(lambda), quad B | A = 0 tilde 0. $]

#noind[伯努利随机变量的特征函数为 $1 - p + p exp(i t)$，泊松随机变量为 $exp(lambda(e^(i t) - 1))$。$B$ 的特征函数可由对 $A$ 的条件期望计算：]

#eqn("7.10")[$ phi(t) = EE_A EE_(B|A) exp(i t B) = 1 - p + p exp(lambda(e^(i t) - 1)), $]

#noind[其中 $EE$ 表示期望。累积量生成函数 $H(t)$ 是 $phi$ 的对数，其级数展开给出累积量：]

#eqn("7.11")[$ H(t) = log phi(t) = sum_(n=1)^oo kappa_n (i t)^n/(n!). $]

#noind[累积量是 $p$、$lambda$ 的逐阶多项式：]

#eqn("7.12")[$
  kappa_1 &= p lambda \
  kappa_2 &= p lambda + p(1 - p) lambda^2 \
  kappa_3 &= p lambda - 3 p(1 - p) lambda^2 + p(1 - p)(1 - 2 p) lambda^3.
$]

#noind[假设各分子独立作用，则全部 $n$ 个分子总信号的累积量可方便地表示为单分子累积量之和，即 (7.12) 中表达式简单乘以 $n$。]

#figfile("7.5", [左：$n = 20$ 个分子、不同激活概率 $p$ 与不同亮度 $lambda$ 的分子簇示意。右：光子计数直方图；所有情形均值不变，而方差不同。计算测量光子数的统计参数可估计分子数。], width: 86%)

若前三个累积量也经验估计为 $hat(kappa)_(1,2,3)$，则可解非线性方程组 (7.12)，得到激活概率、亮度以及最重要的分子数估计 $hat(n), hat(p), hat(lambda)$：

#eqn("7.13")[$
  hat(n) &= (hat(kappa)_1^2 (hat(kappa)_1 - hat(kappa)_2))/(hat(kappa)_1^2 - hat(kappa)_1 hat(kappa)_2 - hat(kappa)_2^2 + hat(kappa)_1 hat(kappa)_3) \
  hat(p) &= (hat(kappa)_1^2 - hat(kappa)_1 hat(kappa)_2 - hat(kappa)_2^2 + hat(kappa)_1 hat(kappa)_3)/(hat(kappa)_1 hat(kappa)_2 - 2 hat(kappa)_2^2 + hat(kappa)_1 hat(kappa)_3) \
  hat(lambda) &= (hat(kappa)_1 hat(kappa)_2 - 2 hat(kappa)_2^2 + hat(kappa)_1 hat(kappa)_3)/(hat(kappa)_1 (hat(kappa)_1 - hat(kappa)_2)).
$]

#noind[下节将把这一原理用于实际 RESOLFT 成像模型。]

== 统计模型

一般情形下激活概率与激活态信号都依赖位置：

#eqn("7.13b")[$ p -> p(x_i - s), quad lambda -> lambda(x_i - s), $]

#noind[其中 $x_i$ 为分子位置，$s$ 为扫描位置。信号仍是两阶段随机过程的结果，但激活强度与平均读出信号都强烈依赖分子相对焦中心的位置。用上节结果 (7.12) 及位置依赖参数重写总信号均值 $m(s)$ 与方差 $v(s)$，并加上泊松背景 $d(s)$：]

#eqn("7.14")[$
  m(s) &= sum_(i=1)^N p(x_i - s) lambda(x_i - s) + d(s) \
  v(s) &= m(s) + sum_(i=1)^N p(x_i - s)(1 - p(x_i - s)) lambda^2(x_i - s).
$]

#noind[向连续网格过渡类似于第 7.2.1 节。由变换 $sum_i p(x_i - s) lambda(x_i - s) -> (n ** p lambda)(s)$，总信号均值与方差可方便地用荧光团密度 $n(x)$ 的卷积表示。此外把读出信号 $lambda$ 写成焦亮度 $b$（即 $lambda(0)$）与读出 PSF $h_"read"$ 之积，并假设焦亮度对所有分子恒定：]

#eqn("7.15")[$
  m(s) &= b (n ** h_"read" p)(s) + d(s), \
  v(s) &= m(s) + b^2 (n ** h_"read"^2 p(1 - p))(s).
$]

#noind[均值是数密度与 MCF 和背景贡献的卷积，而方差超均值一个附加项，其卷积核 $b^2 h_"read"^2 p(1 - p)$ 与 MCF 类似但不完全相同。注意 $p(x) = 1$ 时回到不可切换荧光团情形，超额方差项消失，重新得到纯泊松信号。对光可切换荧光团，由于准备步骤激活的随机性，收集信号方差增大。超额方差或“过离散”项正比于焦亮度 $b$ 的平方，而均值信号随 $b$ 线性缩放。这一关系可用于直接由图像数据积分均值与方差，用矩估计（MME）估计 $b$。]

对样品中包含分子团但与其他此类区域隔离的区域 $X$，可对位置依赖信号均值与方差求和（$M = integral_X m(s) dif s$，$V = integral_X v(s) dif s$），(7.15) 中卷积化为简单乘积：

#eqn("7.16")[$ M = b N_X H_1 + D, quad V = M + b^2 N_X H_2, $]

#noind[其中 $H_1 = integral_(RR^2) (h_"read" p) dif s$，$H_2 = integral_(RR^2) h_"read"^2 p(1 - p) dif s$ 是 $p$ 与 $h_"read"$ 乘积的积分，$D = integral_X d dif s$ 为积分背景。若积分均值与方差可经验估计为 $hat(M)$、$hat(V)$，则 (7.16) 可解出焦亮度，得 MME：]

#eqn("7.17")[$ hat(b) = H_1/H_2 (hat(V) - hat(M))/(hat(M) - D). $]

#noind[RESOLFT 成像过程模拟及焦亮度估计结果见图 7.6。本质上 $hat(b)$、$hat(n)$ 的相对误差主要取决于测量次数，基本与图像中分子数无关 [27]。]

#figfile("7.6", [单分子簇数目与亮度估计误差的模拟。a：单簇 20 个分子、激活概率 20%、重复次数可变时估计分子数的相对标准差；b：相同条件下估计亮度的相对标准差。高于分子亮度阈值后，计数误差主要取决于重复次数。], width: 86%)

== 计数黑腹果蝇中 rsEGFP2 融合的 α-微管蛋白单元

下面说明对黑腹果蝇（Drosophila melanogaster）幼虫体壁肌的 RESOLFT 纳米显微成像，肌肉普遍表达与 α-微管蛋白融合的可逆光切换荧光蛋白（RSFP）rsEGFP2 [6]。记录使用商用 RESOLFT 纳米显微镜，样品制备见 [28]。已知微管蛋白形成直径约 25 nm 的螺旋，每圈含 13 个 α-、β-微管蛋白二聚体，间距 8 nm [29]；因此单根纤维上 α-微管蛋白总密度估计约 1625 个/µm。为分析果蝇体壁肌中标记与未标记 α-微管蛋白亚基比例，解剖 L3 幼虫分离体壁肌，随后作 Western blot 分析；肌肉组织中 rsEGFP2-α-微管蛋白与 α-微管蛋白比例估计约 1:6，因此沿微管纤维 rsEGFP2 分子数密度预期约 230 个/µm。RESOLFT 成像实验能否用第 7.3.2 节框架独立确认这一实测分子密度？

=== rsEGFP2 的切换动力学

rsEGFP2 切换动力学在共聚焦点扫描显微镜上测量，附加宽场照明光路用于 491 nm 激发与 375 nm 激活（均为连续波）；信号用点探测器在 $525 plus.minus 25$ nm 探测。宽场照明与点状探测的优点是可排除探测体积内非均匀强度分布对观测动力学的平均效应。rsEGFP2 由紫外光激活，并在读出时关闭，即在 RESOLFT 有效激活步骤中，分子被关闭的同时也可记录荧光。

本测量中紫外光施加较长时间（数毫秒）以强烈饱和激活；假设这使所有分子准备到开态，则关闭过程中任意时刻的荧光信号指示当时剩余 rsEGFP2 开态布居。关闭曲线示例见图 7.7。偏离单指数衰变明显，尤其中间时刻，因此用参数 $alpha$、$beta$ 的 Gamma 分布衰变模型拟合关闭曲线：

#eqn("7.18")[$ s(t) = A (beta^alpha)/((beta + t)^alpha) + b, $]

#noind[总切换速率 $k$ 由信号降至幅度 $1\/e$ 处的时刻 $beta(exp(1\/alpha) - 1)$ 的倒数给出。完全切换后的平衡信号对初始信号归一化，估计平衡布居 $rho_oo$，约 2.5%，与激发强度无关。在强度高达几 kW/$"cm"^2$ 时，切换速率似乎与激发光强相当线性地依赖；这些强度典型接近 RESOLFT 显微镜焦强度极小中心，决定分辨率增强。]

#figfile("7.7", [琼脂糖凝胶盖上过表达 rsEGFP2 的活大肠杆菌细胞的 rsEGFP2 切换动力学。a：关闭光强 500 W/$"cm"^2$ 下的单条切换曲线，用单指数衰变（红）与 Gamma 分布指数衰变（黄）拟合，下方为残差。b：估计切换速率 $k$ 随关闭光强变化。c：平衡开态水平随关闭光强变化。], width: 86%)

=== MCF 的形状

rsEGFP2 分子的 MCF 建模为简单两态切换过程（开/关），切换速率线性依赖所施光强，并采用常见近似：关闭光甜甜圈在焦中心附近为抛物线强度分布 [30]。于是 MCF 形状是两个仅振幅和宽度不同的高斯峰叠加：

#eqn("7.19")[$ "MCF"(r) = b [rho_oo e^(-4 ln(2) r^2 w_"read"^(-2)) + (p(0) - rho_oo) e^(-4 ln(2) r^2 w_"RESOLFT"^(-2))], $]

#noind[其中 $rho_oo$ 为平衡激活水平，$p(0)$ 为焦激活水平。较宽的衍射受限峰（宽 $w_"read"$、低振幅）代表非零平衡激活的信号（见图 7.7c），尖锐的分辨率提高峰（宽 $w_"RESOLFT"$）代表来自有效激活水平高于平衡值的亚衍射斑的可用 RESOLFT 信号。绝对缩放因子即焦亮度 $b$ 通常很难预测，但构成 MCF 的两个高斯斑的相对振幅与尺寸通常可合理建模或从数据本身取回。这里结构由宽度远低于分辨率的微管纤维组成；对足够稀疏的纤维分布和足够高信噪比，即使没有 MCF 定量知识，也只需检测图像中的线，即可从数据近似估计物体为弯曲谱线集合 [31]。给定图像数据与估计物体，可通过反卷积并对反卷积结果拟合形状模型来取回 MCF 形状。图像数据与取回物体见图 7.8。估计衍射受限峰 FWHM 为 235 nm，尖锐 RESOLFT 峰为 73 nm；知道平衡激活水平约 2.5%，可估计焦激活水平约 17%。]

#figfile("7.8", [计数黑腹果蝇中的 α-微管蛋白单元。a：表达 rsEGFP2-α-微管蛋白的解剖体壁肌细胞 RESOLFT 图像，标出计数 rsEGFP2 分子数的区域 A–E。b：微管蛋白结构的线检测。c、d：基于图像 a、物体检测 b 与平衡开态布居（见图 7.7）的 PSF 形状检测。标尺：a、b 为 1 µm，c 为 200 nm。], width: 88%)

=== 沿纤维计数分子数

把 (7.17) 的焦亮度矩估计用于图 7.8a 整幅图像，得 $hat(b) approx 0.9$ 个光子计数/激活 rsEGFP2 分子。注意本实验读出时间设得很短，因为 rsEGFP2 在读出时关闭；不过有 RSFP 可解耦关闭与读出 [32, 33]。用估计形状与焦亮度对 (7.19) 的 MCF 积分，可估计每个荧光团对 RESOLFT 图像的总平均贡献；平均每个 rsEGFP2 分子 3.58 个光子，可用于量化图像中某区域荧光团数。把估计量用于图 7.8a 标出区域的结果见表 7.1。沿微管纤维每 µm 平均 rsEGFP2 分子数约 180，与预期密度相近但略低，暗示与 α-微管蛋白融合的 rsEGFP2 掺入微管效率较低。实验详细描述及计数误差理论见 [27]。

#tableblock("7.1", [图 7.8a 所示数密度中区域 A–E 的分析], table(
  columns: 4,
  align: center,
  stroke: (x, y) => (left: 0.4pt + luma(170), right: 0.4pt + luma(170), top: if y == 0 or y == 1 { 0.8pt + luma(90) } else { none }, bottom: if y == 0 or y == 6 { 0.8pt + luma(90) } else { 0.3pt + luma(200) }),
  table.header([*区域*], [*数量*], [*长度（nm）*], [*密度（每 µm）*]),
  [A], [268], [1324], [203],
  [B], [405], [2065], [196],
  [C], [379], [2147], [176],
  [D], [293], [1713], [171],
  [E], [237], [1378], [172],
  [A–E], [1582], [8627], [183],
))

= 总结

基于系综、坐标靶向的荧光显微方法（如 STED、RESOLFT）提供纳米尺度空间分辨率 [34]。同时记录某位置所有分子原则上具有记录速度优势；可重复性与活细胞兼容性使 STED、RESOLFT 的定量应用非常可取。但实现该目标迄今颇具挑战，很大程度因为观测到的荧光 Poission 统计不易分离分子数与其亮度。

幸运的是，光子“反聚束”或荧光团额外开切换步骤等效应，在观测光子统计中表现为高阶项。对成像过程作仔细统计分析与建模，可揭示这些高阶分量主要在包含更高次分子亮度幂上不同；经验估计这些分量便可求解逆问题，从观测到的非泊松光子统计取回分子密度与亮度。

STED 与 RESOLFT 纳米显微术所研究两种效应的统计模型惊人相似。但作为高阶效应，它们对信号的贡献通常很弱，所述方法要得到精确结果需要足够高信噪比；特别地，分子在实验期间不应光漂白。

核心假设是单分子行为的独立性与均匀性，至少在感兴趣区域内局部如此；违反该假设或 MCF 形状估计受损（错误）将导致计数过程有偏。

本章表明，对所得光子统计的建模与分析，是在 STED 与 RESOLFT 纳米显微术中实现定量亚衍射信息的关键要素。

#block(width: 100%, above: 1em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.1pt, fill: luma(55))
  *致谢*　所展示测量与分析得以实现，归功于多位同事的贡献，包括 Haisen Ta 与 Markus Haltmeier（带符合光子探测的 STED 纳米显微术），以及 Lars Frahm、Sebastian Schnorrenberg 与 Miguel del Álamo Ruiz（带可切换荧光蛋白的 RESOLFT 纳米显微术）。
]

#refhead()
#refs-list(
  [1. Abbe, E.: Beiträge zur Theorie des Mikroskops und der mikroskopischen Wahrnehmung. Archiv für mikroskopische Anatomie *9*, 413–468 (1873)],
  [2. Hell, S.W.: Far-field optical nanoscopy. Science *316*, 1153–1158 (2007)],
  [3. Hell, S.W., Wichmann, J.: Breaking the diffraction limit by stimulated-emission; stimulated-emission-depletion fluorescence microscopy. Opt. Lett. *19*, 780–782 (1994)],
  [4. Klar, T.A., Jakobs, S., Dyba, M., Egner, A., Hell, S.W.: Fluorescence microscopy with diffraction resolution barrier broken by stimulated emission. Proc. Natl. Acad. Sci. USA *97*, 8206–8210 (2000)],
  [5. Gustafsson, M.G.L.: Nonlinear structured-illumination microscopy: wide-field fluorescence imaging with theoretically unlimited resolution. Proc. Natl. Acad. Sci. USA *102*, 13081–13086 (2005)],
  [6. Grotjohann, T., Testa, I., Reuss, M., Brakemann, T., Eggeling, C., Hell, S.W., Jakobs, S.: rsEGFP2 enables fast RESOLFT nanoscopy of living cells. eLife *1*, e00248 (2012)],
  [7. Hofmann, M., Eggeling, C., Jakobs, S., Hell, S.W.: Breaking the diffraction barrier in fluorescence microscopy at low light intensities by using reversibly photoswitchable proteins. Proc. Natl Acad. Sci. USA *102*, 17565–17569 (2005)],
  [8. Böhm, U., Hell, S.W., Schmidt, R.: 4Pi-RESOLFT nanoscopy. Nat. Commun. *7*, 10504 (2016)],
  [9. Dyba, M., Hell, S.W.: Focal spots of size λ/23 open up far-field fluorescence microscopy at 33 nm axial resolution. Phys. Rev. Lett. *88*, 163901 (2002)],
  [10. Schmidt, R., Wurm, C.A., Jakobs, S., Engelhardt, J., Egner, A., Hell, S.W.: Spherical nanosized focal spot unravels the interior of cells. Nat. Methods *5*, 539–544 (2008)],
  [11. Betzig, E., Patterson, G.H., Sougrat, R., Lindwasser, O.W., Olenych, S., Bonifacino, J.S., Davidson, M.W., Lippincott-Schwartz, J., Hess, H.F.: Imaging intracellular fluorescent proteins at nanometer resolution. Science *313*, 1642–1645 (2006)],
  [12. Rust, M.J., Bates, M., Zhuang, X.W.: Sub-diffraction-limit imaging by stochastic optical reconstruction microscopy (STORM). Nat. Methods *3*, 793–795 (2006)],
  [13. Aquino, D., Schönle, A., Geisler, C., von Middendorff, C., Wurm, C.A., Okamura, Y., Lang, T., Hell, S.W., Egner, A.: Two-color nanoscopy of three-dimensional volumes by 4Pi detection of stochastically switched fluorophores. Nat. Methods *8*, 353–359 (2011)],
  [14. Balzarotti, F., Eilers, Y., Gwosch, K.C., Gynna, A.H., Westphal, V., Stefani, F.D., Elf, J., Hell, S.W.: Nanometer resolution imaging and tracking of fluorescent molecules with minimal photon fluxes. Science *355*, 606–612 (2017)],
  [15. Annibale, P., Vanni, S., Scarselli, M., Rothlisberger, U., Radenovic, A.: Quantitative photo activated light localization microscopy: unraveling effects of photoblinking. PLoS One *6*, e22678 (2011)],
  [16. Basche, T., Moerner, W.E., Orrit, M., Talon, H.: Photon antibunching in the fluorescence of a single molecule trapped in a solid. Phys. Rev. Lett. *69*, 1516–1519 (1992)],
  [17. Kimble, H.J., Dagenais, M., Mandel, L.: Photon antibunching in resonance fluorescence. Phys. Rev. Lett. *39*, 691–695 (1977)],
  [18. Hell, S.W., Soukka, J., Haenninen, P.E.: Two- and multiphoton detection as an imaging mode and means of increasing the resolution in far-field light microscopy. Bioimaging *3*, 65–69 (1995)],
  [19. Schwartz, O., Levitt, J.M., Oron, D.: Fluorescence antibunching microscopy. Proc. SPIE *8228*, 822802–822804 (2012)],
  [20. Ta, H., Kiel, A., Wahl, M., Herten, D.-P.: Experimental approach to extend the range for counting fluorescent molecules based on photon-antibunching. Phys. Chem. Chem. Phys. *12*, 10295–10300 (2010)],
  [21. Tinnefeld, P., Müller, C., Sauer, M.: Time-varying photon probability distribution of individual molecules at room temperature. Chem. Phys. Lett. *345*, 252–258 (2001)],
  [22. Ta, H., Keller, J., Haltmeier, M., Saka, S.K., Schmied, J., Opazo, F., Tinnefeld, P., Munk, A., Hell, S.W.: Mapping molecules in scanning far-field fluorescence nanoscopy. Nat. Commun. *6*, 7977 (2015)],
  [23. Beck, A., Teboulle, M.: A fast iterative shrinkage-thresholding algorithm for linear inverse problems. SIAM J. Imaging Sci. *2*, 183–202 (2009)],
  [24. Grussmayer, K.S., Herten, D.P.: Time-resolved molecule counting by photon statistics across the visible spectrum. Phys. Chem. Chem. Phys. *19*, 8962–8969 (2017)],
  [25. Opazo, F., Levy, M., Byrom, M., Schäfer, C., Geisler, C., Groemer, T.W., Ellington, A.D., Rizzoli, S.O.: Aptamers as potential tools for super-resolution microscopy. Nat. Methods *9*, 938–939 (2012)],
  [26. Danzl, J.G., Sidenstein, S.C., Gregor, C., Urban, N.T., Ilgen, P., Jakobs, S., Hell, S.W.: Coordinate-targeted fluorescence nanoscopy with multiple off states. Nat. Photonics *10*, 122–128 (2016)],
  [27. Frahm, L., Keller-Findeisen, J., Alt, P., Schnorrenberg, S., Del Álamo Ruiz, M., Aspelmeier, T., Munk, A., Jakobs, S., Hell, S.W.: Molecular contribution function in RESOLFT nanoscopy. Opt. Express *27*, 21956–21987 (2019)],
  [28. Schnorrenberg, S., Grotjohann, T., Vorbrüggen, G., Herzig, A., Hell, S.W., Jakobs, S.: In vivo super-resolution RESOLFT microscopy of Drosophila melanogaster. eLife *5*, e15567 (2016)],
  [29. Amos, L.A., Klug, A.: Arrangement of subunits in flagellar microtubules. J. Cell Sci. *14*, 523–549 (1974)],
  [30. Harke, B., Keller, J., Ullal, C.K., Westphal, V., Schönle, A., Hell, S.W.: Resolution scaling in STED microscopy. Opt. Express *16*, 4154–4162 (2008)],
  [31. Steger, C.: An unbiased detector of curvilinear structures. IEEE Trans. Pattern Anal. Mach. Intell. *20*, 113–125 (1998)],
  [32. Jensen, N.A., Danzl, J.G., Willig, K.I., Lavoie-Cardinal, F., Brakemann, T., Hell, S.W., Jakobs, S.: Coordinate-targeted and coordinate-stochastic super-resolution microscopy with the reversibly switchable fluorescent protein Dreiklang. ChemPhysChem *15*, 756–762 (2014)],
  [33. Brakemann, T., Stiel, A.C., Weber, G., Andresen, M., Testa, I., Grotjohann, T., Leutenegger, M., Plessmann, U., Urlaub, H., Eggeling, C., Wahl, M.C., Hell, S.W., Jakobs, S.: A reversibly photoswitchable GFP-like protein with fluorescence excitation decoupled from switching. Nat. Biotechnol. *29*, 942–947 (2011)],
  [34. Sahl, S.J., Hell, S.W., Jakobs, S.: Fluorescence nanoscopy in cell biology. Nat. Rev. Mol. Cell Biol. *18*, 685–701 (2017)],
)
]
