#import "../template.typ": *
#chapter(6, "图像处理的邻近方法")[
#chap-author[D. Russell Luke]
#chap-affil[德国格廷根大学数值与应用数学研究所，Lotzestrasse 16–18，37083 Göttingen，德国]
#block(width: 100%, above: -0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10pt, fill: luma(80))[——在格廷根数据集上测试算法的 ProxToolbox 入门]
]

#epigraph([那么，究竟什么是 Hilbert 空间？], attr: [David Hilbert 对 John von Neumann [1]])

= 现在，大家一起来

跨学科建立和维持合作的一大挑战是建立共同语言。听起来简单，但即使有共同语言，若对基本要素没有共同理解也无济于事。就日常数据与软件交换而言，这意味着建立共同的数据管理与处理环境。然而试着这样做，你很快就会发现：即便像构建人人可用的软件这样具体的事，人们对软件功能也有不同解读与理解。例如在 X 射线衍射语境中，物理学家所理解的模拟 X 射线穿过光学器件传播的软件例程，在数学家看来是具有某些数学性质的算子。

最早成功的相位恢复算法由物理学家作为迭代过程提出并理解：模拟波穿过光学器件的前向与后向传播，每次迭代调整计算波以拟合测量数据或某实验约束，如孔径或照明光束形状。后来数学家把这些操作重新解释为对不动点映射迭代应用投影算子。最近一代应用数学家的努力则避开物理学家算法中更有趣的方面——即它们偶尔不工作——把问题提升到实际用途而言维度过高的空间，再把底层问题松弛为理论上性质更好的东西，但其解与手头问题几乎无有意义关系。此时令人想起 Richard Courant 的哀叹：“科学发展的宽阔河流可能分裂成越来越小的溪流并干涸。”[2] 让我们逆流而泳。

== 问题究竟是什么？

X 射线成像中计算相位恢复的故事，是不同群体如何以非常不同方式理解同一事物的完美例子，也可视为本章主题 ProxToolbox [3]（http://num.math.uni-goettingen.de/proxtoolbox/）的起源故事。相位恢复的设定已在第 2 章给出，它将成为 ProxToolbox 这一数学坩埚中烹制的材料。

测量值是强度读数，简记为非负值向量 $I$，其 $n$ 个元素对应 CCD 阵列像素（见 (2.12)）。这些测量的模型在第 2.1 节展开。各种模式（近场/远场）具有一般形式

#eqn("6.1")[$ (cal(D) cal(F)(psi))(x_k, y_j) = sqrt(I(x_k, y_j)), quad (k = 1, 2, dots, n_x) (j = 1, 2, dots, n_y). $]

#noind[在 (2.12) 中模型以连续形式给出，强度 $I(x, y)$ 位于测量平面位置 $(x, y)$。实际测量由像素组成，以 $k = 1, dots, n_x$、$j = 1, dots, n_y$ 索引，对应测量平面位置 $(x_k, y_j)$。模型于是表示 $n equiv n_x n_y$ 个方程、$2n$ 个未知数的系统，未知数为 $cal(D) cal(F)(psi)$ 在每个像素处的实部与虚部。该离散化下，映射 $cal(D) cal(F)$ 理解为菲涅耳数为 $F$ 的离散菲涅耳传播子（见 (2.84)）。为简化，把指标 $k$、$j$ 唯一合并为单指标 $i = 1, 2, dots, n$，数据模型即为]

#eqn("6.2")[$ (cal(D) cal(F)(psi))_i = sqrt(I_i), quad forall i = 1, 2, dots, n. $]

#noind[这里所述相位恢复问题的解是满足 (6.2) 或更一般 (6.3) 的复值向量 $psi in CC^n$。仅单次测量时问题欠定，即未知数太多、方程不足。为进一步约束问题有若干可能：首先可（且应）纳入实验隐含的先验信息（支撑、非负性、稀疏性等）；其次可尝试以某种已知方式调整仪器并对同一物体多次测量。映射 $cal(D) cal(F)$ 是物体平面电磁场到测量强度平面（近场或远场）场的模型。本教程中，这些是 $CC^n$ 向量到 $CC^n$ 向量的映射。可作多种修改：把 $n$ 维复值向量表示为一个 $n$ 维乘积空间上的二维向量，则相位恢复问题是求 $psi = (psi_1, dots, psi_n) in RR^(2n)$（$psi_i in RR^2$），除满足对所有 $i$ 的 (6.2) 外，还满足定性约束和/或附加测量。]

第 2 章简要提到叠层成像（ptychography）。说“叠层成像”比描述它更拗口；一床拼布被某种意义上是叠层图。更技术地说，叠层成像是盲反卷积与用于相位恢复的计算机层析的结合。Hegerl 与 Hoppe [4] 最初提出的想法只是计算机层析部分：把不同仪器设置（用 $D_j$ 建模，$j$ 索引设置）下的多次测量拼接恢复原始物体 $psi$。传统叠层成像与原始想法不同的一个隐含复杂因素是照明光束也未知——这是盲反卷积部分。

上述不同菲涅耳数对应在垂直传播方向的不同平面采集强度 $I_i$，进一步约束问题。模型仅比简单相位恢复 (6.2) 稍复杂。对 $m$ 次不同强度测量，每次含 $n$ 个像素，广义叠层/相位多样性模型为

#eqn("6.3")[$ norm((cal(D)_j(psi))_i) = sqrt(I_(i,j)), quad forall i = 1, 2, dots, n, quad forall j = 1, 2, dots, m. $]

#noind[这对应第一个叠层重建流程 [4]，它假设由 $D_j$ 表征的照明光束已知。在盲叠层成像问题中——类似于盲反卷积——光束并不完全已知，对应现代应用中通常理解的叠层成像 [5–8]。为计入未知光束特性，映射 $D_j$ 进一步分解为]

#eqn("6.4")[$ cal(D)_j(bold(z), psi) equiv cal(F)(S_j(bold(z)) dot.c psi). $]

#noind[这里 $cal(F)$ 是无参数传播子，$S_j: CC^n -> CC^n$ 表示对光束的某种已知调整——横向平移或沿传播方向平移——的第 $j$ 个线性算子，$bold(z) in CC^n$ 是表征探针的未知向量，$dot.c$ 是逐元素 Hadamard 积。]

盲叠层成像的问题是由给定叠层数据集同时重建物体 $psi$ 与照明光束 $u$。近场或同轴叠层成像 [9] 涉及沿光束传播轴移动成像平面（即远离物体所在平面），这非常类似于天文学中的相位多样性 [10]；但天文是在远场改变离焦而非近场移动成像平面，且天文应用无须恢复光束。数学上两者结构相同。传统远场叠层实验中光束远小于样品；不同测量由对 $psi$ 的横向扫描组成，相邻图像间有足够重叠。横向平移与沿传播轴平移在 [11] 中结合。最后一种情形对探针性质限制最少，详见 [12]。

满足所有方程的 $psi$ 的存在性在第 23 章讨论。本章把存在性重述为测量与物理模型的一致性。数据是精确的；不完全准确的是数据模型与计算带宽（如有限精度算术）。

虽然可能不直观，但出于算法原因，最好把成像模型中与物平面场有关的方面和与像平面场有关的方面分开。记 $bold(u) equiv (u_1, u_2, dots, u_m)$，$u_j in CC^n$（$j = 1, dots, m$），定义测量集

#eqn("6.5")[$ cal(M)_j equiv {bold(u) in CC^n | (cal(F) bold(u))_i = sqrt(I_(j,i)), (i = 1, dots, n)} quad (j = 1, dots, m) $]

#noind[其中 $cal(F)$ 为 (6.4) 中无参数传播子。集合 $cal(M)_j$ 不过是相位集，即所有能解释数据的向量集合。由 (6.3) 表示的最一般物理模型的解，由集合]

#eqn("6.6")[$ cal(M) equiv {(bold(z), psi, bold(u)) in CC^n times CC^n times CC^(n times m) | S_j(bold(z)) dot.c psi = u_j, j = 1, dots, m} $]

#noind[中任意三元组 $(bold(z), psi, bold(u))$ 组成，使 $bold(u)_j in cal(M)_j$，且光束 $bold(z)$ 与物体 $psi$ 满足任何其他合理定性约束。未知量 $bold(z)$、$psi$、$bold(u)$ 的约束是可分离的：]

#eqn("6.7a")[$ cal(X) equiv {"探针的定性约束"}, $]

#eqn("6.7b")[$ cal(O) equiv {"样品的定性约束"}, $]

#eqn("6.7c")[$ cal(M) equiv cal(M)_1 times cal(M)_2 times dots times cal(M)_m, quad ("测量约束"). $]

#noind[如前，$cal(X)$、$cal(O)$ 表征的定性约束是支撑、支撑非负性或模值约束，分别对应照明与样品是否支撑在有界集上、它们（最可能仅样品）是否为以某种方式吸收或衰减探针能量的“实物体”，或它们是否为具有给定强度但相位变化的“相位物体”。例如 $cal(X)$ 的支撑约束可表示为]

#eqn("6.8")[$ cal(X) equiv {bold(z) = (z_1, dots, z_n) in CC^n | |z_i| <= R "且对" i in.not cal(I)_X, z_i = 0}, $]

#noind[其中 $cal(I)_X$ 为视场中探针光束照明的像素索引集，$R$ 为某给定振幅。]

== 什么是算法？

最著名的相位恢复算法之一是 Fienup 的混合输入输出（HIO）算法 [13]，已在 (2.88) 讨论。该算法几乎展示了跨学科合作中遇到的所有困难，并为下文教程奠定基础。当前设定下，带支撑约束的 HIO 为

#eqn("6.9")[$ (forall k in NN)(forall i = 1, 2, dots, n) quad psi_i^(k+1) = cases((cal(P)_cal(M)(psi^k))_i & "若" i in D, psi_i^k - beta_k (cal(P)_cal(M)(psi^k))_i & "否则"). $]

#noind[这里 $NN$ 为计数自然数集，$D$ 表示想象中满足某些约束的索引集；映射 $cal(P)_cal(M)$ 通过模型光学系统传播猜测、固定测量面振幅匹配观测强度、再把所得场传回物平面，使当前迭代 $psi^k$ 拟合数据。把 (2.84) 代入当前语境，集合 $cal(M)$ 仅含单幅强度图，$cal(M) equiv cal(M)_1$，得]

#eqn("6.10")[$ psi^+ approx cal(P)_cal(M)(psi) approx cal(D)^(-1) cal(F)(hat(psi)), quad hat(psi)_i approx sqrt(I_i)/(cal(D) cal(F)(psi))_i (cal(D) cal(F)(psi))_i. $]

#noind[符号 $approx$ 表明这并非真正等价关系；暂视为“带例外的等价”。一个明显例外是 $(cal(D) cal(F)(psi))_i = 0$。物理学家可能争辩该式仅在零测集上成立——在无限精度算术中是从不发生的花哨说法。但电子处理器用有限精度算术，零在计算机上大得惊人。双精度下零不小于 $1e-16$。要看待这会导致何种误差，假设无限精度下 $(cal(D) cal(F)(psi))_i = -1e-15$，但因舍入计算机返回 $1e-15$。局部差异极小，但假设该像素测量强度 $I_i = 10$，计算投影时计算机返回 $y_i = 10$ 而非 $y_i = -10$，差异巨大。典型用户不常看到此类错误，但在 [14] 的数值研究中约 12% 时间发生，不容忽视。任何有编程经验的人都知道要小心除法，通常写些例外处理避免除法棘手时出问题。]

但注意这个例外点还有另一原因：凸性。光学社区起源的相位恢复及其他算法的数学理解，始于把满足数据和定性约束的全部点集看作集合，再把上述迭代过程中的操作看作到这些集合的度量投影。点 $psi$ 到集合 $C$ 的度量投影子是把它映射到 $C$ 中距离最近的所有点的算子。(6.10) 中操作 $cal(P)_cal(M)$ 在光学文献中长期称为投影，但直到 [14, 推论 4.3] 才证明它是度量投影子，该处指出投影子一般是集值的。更仔细应写为

#eqn("6.11")[$ psi^+ in cal(P)_cal(M)(psi) = cal(D)^(-1) cal(F)(hat(psi)) quad hat(psi)_i in cases(sqrt(I_i)/(norm((cal(D) cal(F)(psi))_i)) (cal(D) cal(F)(psi))_i & "若" (cal(D) cal(F)(psi))_i != 0, sqrt(I_i) S & "若" (cal(D) cal(F)(psi))_i = 0). $]

#noind[符号 $S$ 表示复平面（$RR^2$）中的单位球面，$sqrt(I_i) S$ 是半径 $sqrt(I_i)$ 的球面。符号 $in$ 提醒右端是元素集合，左端只是从该集合中的选择——任意选择。把“=”改为“$in$”并非迂腐挑剔，而强调问题本质非凸：可在集合中找两点，连接它们的线段离开集合。(6.11) 中取球面 $sqrt(I_i) S$ 两端相对两点，连接线段不在 $sqrt(I_i) S$ 中。若集合 $cal(M)$ 凸（连接集合中任意两点的线段包含在集合中），则投影子单值，可忘记这些技术性，也不必担心数值不稳定。]

回到仅相位恢复语境的迭代算法（探针 $bold(z)$ 已知，仅单次测量 $cal(M) = cal(M)_1$，故不需要变量 $bold(u)$），(6.9) 是在物理地处理问题时很自然的数值过程：对物体猜测 $psi^0$，按 (6.10) 模型通过光学系统传播，并依元素是否满足数据和先验约束更新为 $psi^1$，如此重复。用户会在需要喝咖啡或迭代在某种宽松定义下停止进展时停止迭代。微妙之处在于 (6.9) 不是不动点迭代，而是物理过程的模拟。

Bauschke、Combettes 与 Luke [15] 证明 HIO 算法 (6.9) 等价于

#eqn("6.12")[$ psi^(k+1) in 1/2 [cal(R)_S(cal(R)_cal(M) + (beta_k - 1) cal(P)_cal(M)) + "Id" + (1 - beta_k) cal(P)_cal(M)](psi^k). $]

#noind[其中 $"Id"$ 为恒等映射，$S$ 为满足有界支撑约束的向量集合，]

#eqn("6.13")[$ cal(R)_cal(M) equiv 2 cal(P)_cal(M) - "Id" quad "和" quad cal(R)_S equiv 2 cal(P)_S - "Id" $]

#noind[且]

#eqn("6.14")[$ (cal(P)_S psi)_j = cases(psi_j & "若" j in D, 0 & "其他"). $]

#noind[映射 $cal(R)_S$ 与 $cal(R)_cal(M)$ 称为反射子，因为它们把点送到投影集合另一侧的反射点。迭代 (6.12) 是 [15] 提出的混合投影反射（HPR）算法。当所有 $n$ 有 $beta_n = 1$，迭代取形式 [16]]

#eqn("6.15")[$ psi^(k+1) in 1/2 [cal(R)_S(cal(R)_cal(M) + "Id")](psi^k). $]

#noind[这是流行的 Douglas–Rachford 算法 [17]，遵循 Lions 与 Mercier 在单调算子方程语境下的表述 [18]。两种情形下，所求点是映射 $T$ 的不动点，即满足 $psi = T psi$ 的点。上述迭代是否收敛到不动点，以及该点与手头问题有何关系，是第 23 章主题。本教程中，算法仅以给定映射运行，由用户解释结果；ProxToolbox 提供若干工具按数学而非物理准据监控迭代。初读者只需记住：第一，算法并不总收敛；第二，当它们收敛时，极限点并非你所求解问题的解，但通常可容易地从极限不动点到达解。另一需记住的问题是，科学家评判计算解质量的物理标准通常不对应刻画和量化算法收敛的数学标准。常见到展示各算法第 $k$ 次迭代的“解”图片，或比较各算法迭代的均方根误差估计；从数学角度看这并不真正有意义，原因有几个：第一，除非底层优化问题就是最小化某量的均方根误差，否则没理由期待算法这样做；第二，如前所述，某些算法（如 Douglas–Rachford）的迭代并非逼近所求优化问题解的点，而是其“影子”，即这些点到相关集合的投影才是。比较算法返回解的质量很常见，但应认识到这种比较不是数学的，而是现象学的，甚至未必有科学意义。]

至少对一个参数值，HIO 与 Douglas–Rachford 的等同最初发现时很有意义。HIO 以不稳定著称。今天多数人的用法是先运行 10–40 次 HIO 进入好解邻域，再切换到更稳定算法清理图像。HIO 或 Douglas–Rachford 的价值在于很少陷入局部极小。Douglas–Rachford 的等同使这一现象清楚，因为可证明若集合 $S$ 与 $cal(M)$ 不相交，则 Douglas–Rachford 没有不动点；若 $cal(M)$ 凸，甚至可证明迭代必沿集合间最佳逼近对的间隙向量方向发散到无穷 [19]。对非晶体相位恢复等非凸问题，迭代不必发散，但也不能收敛。第 23 章较详细讨论收敛理论。

至此应已清楚：这里不是解某个方程，而是寻找某个点——任意点——满足方程及可能添加的任何其他要求。是时候让故事主角登场。最一般形式（叠层成像）为：

*一般问题*　求 $(bold(z), psi, bold(u)) in cal(M) inter (cal(X) times cal(O) times cal(M))$。

这是可行性问题，也是 (6.12)、(6.15) 等算法在可能时试图求解的。暂时先考察更基本的相位恢复问题（单次测量叠层成像）：

#eqn("6.16")[$ "求" psi in S inter cal(M). $]

#noind[集合 $S$ 与 $cal(M)$ 的显式刻画为]

#eqn("6.17")[$ cal(M) equiv {psi in CC^n | (cal(D) cal(F) psi)_i = sqrt(I_i), i = 1, 2, dots, n} $]

#eqn("6.18")[$ S equiv {psi in CC^n | psi_i = 0 "若" i in.not D}. $]

#noind[到这些集合的投影子由 (6.11)、(6.14) 给出。当要求太窄而没有点能满足全部要求时，问题称为不相容的。HIO 与 Douglas–Rachford 不稳定的原因在于集合 $S$ 与 $cal(M)$ 没有公共点，表明物理模型根本不相容。]

这些算法在模型不相容时的行为常被误认为逆问题的另一怪物——非唯一性。例如世纪之交，有人提出在图像域过采样以克服非晶体观测相位重建的非唯一性 [20]。但只要稍加反思初等傅里叶分析并细读第 2 章，就会确信过采样与唯一性关系不大，而与不相容性关系更大。增加但仍有限的图像域采样，只是把集合 $S$ 与 $cal(M)$ 之间的不相容性或间隙推到低于数值或实验精度的水平。看起来迭代收敛了，实际只是迭代移动小到固定算术精度下不可探测。这只是傅里叶分析事实的物理表现：紧支撑物体的傅里叶变换不紧支撑，反之亦然。由于测量有限，恢复的物体也不可能有限。这意味着相位恢复只有在成像周期晶体时才可能相容。

诚然，唯一性有则好，但首先须弄清“什么”的唯一性。没有紧支撑波 $psi$ 能产生给定强度 $I$。问题不相容时，只需找某个点——任意点——尽可能接近两个集合。这是最佳逼近问题，取常见优化问题形式：

#eqn("6.19")[$ min_(psi in CC^n) {lambda/(2(1 - lambda)) "dist"^2(psi, S) + iota_cal(M)(psi)}. $]

#noind[用距离平方而非距离是为得到光滑目标函数，并不真正改变问题；前面因子 $lambda/(2(1-lambda))$ 也如此，但它对求解 (6.19) 的下一个算法影响巨大。因此唯一性问题归结为 (6.19) 是否有唯一解。优化专家常不担心唯一性，而关心 (6.19) 局部极小值的存在性，这是相位恢复中少数尚未解决的数学问题之一。]

多数应用中，到 (6.7) 中集合 $cal(X)$、$cal(O)$、$cal(M)$ 的投影有闭式，可极精确高效计算；但似乎没有解析或其他方法计算到 (6.6) 定义的集合 $cal(M)$ 的投影。这也许是避免可行性模型的另一好理由：若投影太难或无法解析计算，投影方法的大部分优势便消失。不过这一本质上的双集合可行性模型提示投影方法家族中广泛技术，交替投影、平均投影与 Douglas–Rachford 是代表成员。与之相对，基于优化模型的方法可通过最小化仅在 $cal(M)$ 上取 0 的非负耦合函数，避免计算到 $cal(M)$ 的投影。其模型是约束最小二乘极小化：

#eqn("6.20")[$ "求" (bold(z), psi, bold(u)) in "argmin" {cal(F)(bold(z), psi, bold(u)) | (bold(z), psi, bold(u)) in cal(X) times cal(Y) times cal(M)} $]

#noind[其中]

#eqn("6.21")[$ cal(F)(bold(z), psi, bold(u)) equiv sum_(j=1)^m norm(S_j(bold(z)) dot.c psi - u_j)^2. $]

#noind[这里用最小二乘目标替换了 (6.6) 定义的集合 $cal(M)$，以避免计算到 $cal(M)$ 的投影。]

松弛平均交替反射算法（RAAR）[21] 通过把通常 Douglas–Rachford 迭代锚定到其中一个集合，解决 Douglas–Rachford 的不稳定性：

#eqn("6.22")[$ psi^(k+1) in [lambda/2 (cal(R)_S(cal(R)_cal(M) + "Id")) + (1 - lambda) cal(P)_cal(M)](psi^k). $]

#noind[当 $lambda in [0, 1)$，[22] 证明该算法等价于应用于 (6.19) 的 Douglas–Rachford 算法。暂时只需认识它是 (6.15) 与到集合 $cal(M)$ 投影的凸组合。若想进一步玩，可改变约束 $S$、$cal(M)$ 而不改变不动点迭代形式。例如若试图恢复的 $psi$ 实际是电子密度，它应是实值正向量；于是不用集合 $S$，而把可能点限制为]

#eqn("6.23")[$ S^+ equiv {psi in CC^n | psi_i = cases(max{0, Re(psi_i)} & "若" i in D, 0 & "其他")}. $]

#noind[RAAR 算法于是取形式 $psi^(k+1) in [lambda/2 (cal(R)_(S^+)(cal(R)_cal(M) + "Id")) + (1 - lambda) cal(P)_cal(M)](psi^k)$，与 (6.22) 几乎无变化，数学上无定性差异。翻译回原始 HIO 算法格式，取形式 [21, 命题 2.1]：]

#eqn("6.24")[$ (forall k in NN)(forall i = 1, dots, n) quad psi_i^(k+1) = cases((cal(P)_cal(M)(psi^k))_i & "若" i in D "且" (cal(R)_cal(M)(psi^k))_i >= 0, lambda psi_i^k + (1 - 2 lambda)(cal(P)_cal(M)(psi^k))_i & "其他"). $]

#noind[比较 (6.24) 与 (6.9)，显然二者非常不同。若物域约束改变（例如对复值物体的模值约束），类似 (6.24) 的物理描述又会剧变，但不动点映射描述始终为]

#eqn("6.25")[$ psi^(k+1) in T_"RAAR" psi^k equiv [lambda/2 (cal(R)_O(cal(R)_cal(M) + "Id")) + (1 - lambda) cal(P)_cal(M)](psi^k) $]

#noind[其中 $O$ 是物理域约束的占位符（另见 (2.89)）。要点是：不动点映射 $T_"RAAR"$ 的数学性质依赖集合 $cal(M)$ 与 $cal(O)$ 的性质，但算法总相同。]

自此，“算法”一词将与“不动点迭代”大致同义。这便于把若干（数百）行代码打包成单个符号 $T$（不动点映射）：它把猜测 $x^0$ 替换为更新 $x^1$。数学上，$T: X -> X$，其中 $X$ 是 $T$ 的定义域兼像空间；二者不必相同，但对不动点迭代它们是相同的。这种思考方式的重要特点是猜测与更新是同类对象，具有相同物理解释；不同于可把点映射到任何东西（数、颜色、集合）的函数或关系。不动点迭代是反复应用 $T$ 的过程：给定 $x^0$，通过

#eqn("6.26")[$ (forall k in NN) quad x^(k+1) = T x^k $]

#noind[生成点序列 $x^k$。可给 (6.26) 加附件：给定 $x^0$ 与更新规则 $A_k$（$k = 1, 2, dots$），通过]

#eqn("6.27")[$ (forall k in NN) quad y^(k+1) = T x^k; quad x^(k+1) = A_k(x^k, y^(k+1)) $]

#noind[生成序列。主要区别是后者迭代间操作可演化调整，这些总称为加速，因为这就是游戏名称。]

== 什么是邻近方法？

邻近方法是这样的不动点迭代 (6.26) 或其加速 (6.27)：其中不动点映射 $T$ 由邻近映射组成。邻近映射有特定数学定义，但先给直觉描述可能更有帮助：它把点送到一个或多个平衡“求解极小化问题”与“贴近原点”的点。上一节投影子是邻近映射。为看清这点，考虑函数

#eqn("6.28")[$ iota_Omega (u) equiv cases(0 & "若" u in Omega, +oo & "其他"), $]

#noind[其中 $Omega$ 为某集合。允许函数取 $+oo$ 很方便。与最小化 $iota_Omega$、同时尽可能贴近 $u$ 对应的优化问题是]

#eqn("6.28b")[$ min_u {iota_Omega(u) + 1/(2 lambda) norm(u - dot(u))^2}, $]

#noind[其解写为 $"argmin"_u {iota_Omega(u) + 1/(2 lambda) norm(u - dot(u))^2}$。参数 $lambda > 0$ 马上会变重要，但在此语境下无意义，因为上述优化问题对所有正 $lambda$ 解相同。该问题的解是 $Omega$ 中距 $u$ 最近的点集，即集合 $cal(P)_Omega u$；不要与问题最优值混淆，后者在此语境下只是点 $u$ 到集合 $Omega$ 的距离。实际中只需从集合中取一个选择，记 $u^+ in cal(P)_Omega u$，$u^+$ 称为投影。]

函数 $iota_Omega$ 并非唯一可用函数，因此对一般函数 $f$ [23] 更一般地使用邻近映射术语：

#eqn("6.29")[$ "prox"_(f, lambda)(u) equiv "argmin"_u {f(u) + 1/(2 lambda) norm(u - dot(u))^2}. $]

#noind[这里 $lambda$ 的作用是调高或调低贴近 $u$ 的要求，在算法语境中常理解为步长参数：$lambda$ 越小，离开 $u$ 的惩罚越大。用邻近映射形式重写 (6.15)，算法取形式]

#eqn("6.30")[$ psi^(k+1) = 1/2 [cal(R)_(f_0, lambda_0) cal(R)_(f_1, lambda_1) + "Id"](psi^k), $]

#noind[其中 $cal(R)_(f_0, lambda_0)$、$cal(R)_(f_1, lambda_1)$ 称为邻近反射子，定义为]

#eqn("6.31")[$ cal(R)_(f_0, lambda_0) equiv 2 "prox"_(f_0, lambda_0) - "Id" quad "和" quad cal(R)_(f_1, lambda_1) equiv 2 "prox"_(f_1, lambda_1) - "Id". $]

#noind[这很解放：同一基本不动点映射可原封不动应用于更广问题类型，数学理论不变。值得花些时间赞叹 prox：它是空间 $X$ 中的点到同一空间中的点的映射，$ "prox"_(f, lambda): X -> X$；但再看 (6.29)，它是另一个优化问题的解。有两个重要观察：第一，由优化问题创造了一个映射，数学家可能称为漂亮；第二，优化问题的值——“生命、宇宙与一切的终极问题之答案”[24]——无关紧要。]

== 各就各位，预备……

本教程面向三类读者：第一类是物理或数学学生，希望获得经典算法在物理科学实际问题上的动手数值经验；第二类是光学科学家，已知想做什么，但想要算法仓库看哪些对问题有效、哪些无效；第三类是应用数学家，有新算法想法，但需看它们在真实数据上与其他已知方法相比表现如何。格廷根大学使用精简版 ProxToolbox 教授研究生与本科生数值优化与数学成像课程；学生版省略算法仓库及部分 prox 映射，期望学生在指导下自己编写。有经验研究者可提取所需部分并入自己的软件。为便于识别部件，工具箱组织成高度模块化结构；模块化代价是公认迷宫般的结构，这是最难掌握之处，也是本教程余下部分的主要目标。

= 算法

上述两个不同模型——可行性 (6.19) 与约束优化——导致算法类别的自然分类。本节发展遵循 [25]。为强调算法可应用于 X 射线成像以外问题，相关集合记为 $Omega_j$（$j = 0, 1, 2, dots, m$），感兴趣点记为 $u$ 而非波场 $psi$ 的上下文特定记号。集合 $Omega_j$ 是模型空间 $CC^n$（或 $RR^(2n)$）的子集；由于可有两个以上集合（如相位多样性或叠层成像），整数 $m$ 只代表实验中图像数与其他定性约束数。

== 模型类别 I：多集合可行性

多集合可行性问题为：

*可行性*　求 $u in inter_(j=0)^m Omega_j$。　(6.32)

数值经验表明，这种模型格式对求解相位型问题最有效。但须记住，就所有实际目的而言，上述交集为空，因此算法并非真正求解问题，因为问题无解。

可行性问题可方便地改写为优化格式：

#eqn("6.33")[$ min_(u in CC^n) sum_(j=0)^m iota_(Omega_j)(u), $]

#noind[其中 $iota_(Omega_j)$ 是集合 $Omega_j$ 的指示函数 (6.28)。交集为空反映在 (6.33) 最优值为 $+oo$。本教程中，任何大于比如 42 的数值都近似为无穷。]

最简单的迭代过程是循环投影算法：

*算法 6.2.1*　初始化：选 $u^0 in CC^n$。一般步（$k = 0, 1, dots$）：$u^(k+1) in T_"CP" u^k$，其中 $T_"CP" equiv cal(P)_(Omega_0) cal(P)_(Omega_1) dots cal(P)_(Omega_m)$。

在单次观测加物域约束的相位恢复语境中，这称为 Gerchberg–Saxton 算法 [26]。凸可行性的投影方法早期倡导者是 Censor [27]，他与 Cegielski 写了关于这些方法大量文献的优秀综述 [28]；较新的不相容可行性综述见 [29]。对相容与不相容非凸问题该算法最完整分析在 [30] 建立，第 23 章评述。不相容情形下，不动点生成局部最短长度的循环，优于按同序投影到集合生成的所有其他循环。此类结构问题的收敛速度一般已建立（见 [30, 例 3.6]）。

速度为估计某迭代距解多远很重要。最基本收敛速率是线性收敛，在不同领域也称几何或指数收敛。点序列 $(u^k)_(k=0,1,2,dots)$ 称为以全局速率 $c < 1$ 线性（技术上 Q-线性）收敛到极限 $u^*$，若 $norm(u^(k+1) - u^*) < c norm(u^k - u^*)$ 对所有 $k = 0, 1, 2, dots$ 成立。

(6.15) 的 Douglas–Rachford 迭代只能直接用于双集合可行性问题：求 $x in Omega_0 inter Omega_1$。不动点迭代为 $u^(k+1) in T_"DR" u^k$，其中

#eqn("6.34")[$ T_"DR" equiv 1/2 (cal(R)_(Omega_0) cal(R)_(Omega_1) + "Id"), $]

#noind[$cal(R)_(Omega_0)$、$cal(R)_(Omega_2)$ 为一般集合反射子（见 (6.13)）。别忘记即使可行性问题相容，Douglas–Rachford 的不动点一般也不是交集中的点；而是迭代的影子 $cal(P)_(Omega_1)(u^k)$（$k = 0, 1, 2, dots$）在交集存在时收敛到交点 [19]。]

为推广到两个以上集合，Borwein 与 Tam [31, 32] 提出以下变体：

*算法 6.2.2（循环 Douglas–Rachford，CDR）*　初始化：选 $u^0 in CC^n$。一般步（$k = 0, 1, dots$）：$u^(k+1) in T_"CDR" u^k$，其中 $T_"CDR" equiv 1/2 (cal(R)_(Omega_0) cal(R)_(Omega_1) + "Id") 1/2 (cal(R)_(Omega_1) cal(R)_(Omega_2) + "Id") dots 1/2 (cal(R)_(Omega_m) cal(R)_(Omega_0) + "Id")$。

可采用不同于上述顺序的策略。[33] 中一对集合之一保持固定，在凸设定有理论优势，但相位恢复未见优势。

松弛 Douglas–Rachford 算法 (6.25) 取一般形式：对 $lambda in (0, 1]$，

#eqn("6.35")[$ ("DR"_lambda \/ "RAAR") quad u^(k+1) in [lambda/2 (cal(R)_(Omega_0) cal(R)_(Omega_1) + "Id") + (1 - lambda) cal(P)_(Omega_1)](u^k). $]

#noind[推广到两个以上集合得到以下算法，[25] 首次提出，称为 $"CDR"_lambda$：]

*算法 6.2.3（循环松弛 Douglas–Rachford，$"CDR"_lambda$）*　初始化：选 $u^0 in CC^n$ 与 $lambda in [0, 1]$。一般步（$k = 0, 1, dots$）：$u^(k+1) in T_("CDR"_lambda) u^k$，其中 $T_("CDR"_lambda) equiv [lambda/2 (cal(R)_(Omega_0) cal(R)_(Omega_1) + "Id") + (1 - lambda) cal(P)_(Omega_1)] dot [lambda/2 (cal(R)_(Omega_1) cal(R)_(Omega_2) + "Id") + (1 - lambda) cal(P)_(Omega_2)] dots [lambda/2 (cal(R)_(Omega_m) cal(R)_(Omega_0) + "Id") + (1 - lambda) cal(P)_(Omega_0)]$。

RAAR 及其前身 Douglas–Rachford 的分析见 [30, 第 3.2.2 节] 与 [34]。另一在凸设定可由 Douglas–Rachford 导出的流行算法是交替方向乘子法（ADMM，[36]）。对相位恢复等非凸问题，两者直接联系丢失，但近期有发展与研究 [37–39]。ADMM 属于增广拉格朗日方法；这里把问题 (6.33) 改写为

#eqn("6.36")[$ min_(x, u_j in CC^n) {iota_(Omega_0)(x) + sum_(j=1)^m iota_(Omega_j)(u_j) | u_j = x, j = 1, dots, m}, $]

#noind[从而可对增广拉格朗日]

#eqn("6.37")[$ cal(L)_eta(x, u_j, v_j) equiv iota_(Omega_0)(x) + sum_(j=1)^m {iota_(Omega_j)(u_j) + chevron.l v_j, x - u_j chevron.r + eta/2 norm(x - u_j)^2}, $]

#noind[应用 ADMM，其中 $eta > 0$ 为惩罚参数，$v_j$ 为与线性约束相关的乘子。应用于求相应增广拉格朗日临界点的 ADMM 为：]

*算法 6.2.4（非光滑 ADMM1）*　初始化：选 $x^0, u_j^0, v_j^0 in CC^n$，固定 $eta > 0$。一般步（$k = 0, 1, dots$）：

1. 更新 $x^(k+1) in "argmin"_(x in CC^n) {iota_(Omega_0)(x) + sum_(j=1)^m (chevron.l v_j^k, x - u_j^k chevron.r + eta/2 norm(x - u_j^k)^2)} = cal(P)_(Omega_0)(1/m sum_(j=1)^m (u_j^k - 1/eta v_j^k))$。　(6.38)

2. 对所有 $j = 1, dots, m$ 并行更新 $u_j^(k+1) in "argmin"_(u_j in CC^n) {iota_(Omega_j)(u_j) + chevron.l v_j^k, x^(k+1) - u_j chevron.r + eta/2 norm(x^(k+1) - u_j)^2} = cal(P)_(Omega_j)(x^(k+1) - eta v_j^k)$。　(6.39)

3. 对所有 $j = 1, dots, m$ 并行更新 $v_j^(k+1) = v_j^k + eta (x^(k+1) - u_j^(k+1))$。　(6.40)

这可写成三元组 $(x^k, u^k, v^k) in CC^n times CC^(m n) times CC^n$ 上的不动点迭代，但这样看不便。注意第 2 步投影可并行计算，而循环投影与循环 Douglas–Rachford 须顺序执行；$u^(k+1)$ 块更新纳入 $x^(k+1)$ 块最新信息与旧数据 $v^k$，$v^(k+1)$ 块更新纳入两最新块，精神类似线性方程组的 Gauss–Seidel 法。显然变量数增加（$3 + m$ 倍），但相比近期涉及变量数平方的相位恢复提案，复杂度增加温和。事实上 ADMM 是几乎所有大规模线性约束优化最成功方法的起点（见 [40]）。

ADMM 相位恢复方案见 [41]，但它对相位恢复是很糟的算法；这里仅作为 Douglas–Rachford 的参照。

== 模型类别 II：乘积空间表述

第二类算法是通向光滑优化模型的跳板，虽然联系不立即明显。思想是把问题提升到乘积空间 $(CC^n)^(m+1)$，化为双集合可行性问题：求 $u^* in Omega inter I$，其中 $u^* = (u_0^*, u_1^*, dots, u_m^*)$，$Omega := Omega_0 times dots times Omega_m$，$I$ 是 $CC^(n(m+1))$ 的对角集 ${u = (u, u, dots, u): u in CC^n}$。这也增加未知数，但仅 $m$ 倍；$m$ 大时并非不重要，却可通过巧妙实现管理。此表述有两个重要特点：第一，到集合 $Omega$ 的投影易算，$cal(P)_Omega u = (cal(P)_(Omega_0) u_0, cal(P)_(Omega_1) u_1, dots, cal(P)_(Omega_m) u_m)$；第二，$I$ 是子空间，投影简单，$cal(P)_I(u) = overline(u)$，$overline(u)_j = 1\/(m + 1) sum_(j=0)^m u_j$。

此表述立即提示循环投影算法 6.2.1；仅两集合时称交替投影。

*算法 6.2.5（交替投影，AP）*　初始化：选 $u^0 in CC^(n(m+1))$。一般步：$u^(k+1) in cal(P)_I cal(P)_Omega u^k$。

但算法 6.2.5 等价于诱导出平均投影算法 6.2.10 与交替极小化算法 6.2.11；$u_j^(k+1) in 1\/(m + 1) sum_(j=0)^m cal(P)_(Omega_j) u_j^k$。

投影梯度法也化为平均投影。考虑极小化问题

#eqn("6.41")[$ min_(u in Omega) 1/2 "dist"^2(u, I). $]

#noind[目标凸，且因 $I$ 闭凸，目标连续可微，梯度 Lipschitz：$nabla "dist"^2(u, I) = 2(u - cal(P)_I u)$（见 (6.46)）。投影梯度算法随即得到：]

*算法 6.2.6（投影梯度，PG）*　初始化：选 $u^0 in CC^(n(m+1))$。一般步：$u^(k+1) in cal(P)_Omega(u^k - 1/2 nabla "dist"_I^2(u^k)) <=> u^(k+1) in cal(P)_Omega cal(P)_I u^k <=> y^(k+1) in 1\/(m+1) sum_(j=0)^m cal(P)_(Omega_j) y^k$，其中 $u_j^(k+1) = cal(P)_(Omega_j) y^(k+1)$。

这不奇怪，因为 (6.41) 等价于 (6.48)。由距离函数定义，

#eqn("6.41b")[$ min_(u in Omega) 1/2 "dist"^2(u, I) = min_(u in Omega) min_(y in I) 1/2 norm(u - y)^2 = min_(u in Omega) min_(y in CC^n) 1/2 sum_(j=0)^m norm(y - u_j)^2 = min_(y, u) {sum_(j=0)^m 1/2 norm(y - u_j)^2 | u_j in Omega_j, j = 0, dots, m}. $]

#noind[凸设定下投影梯度可加速 [42, 43]。问题 (6.41) 的快速投影梯度算法为：]

*算法 6.2.7（快速投影梯度，FPG）*　初始化：选 $u^0, y^1 in CC^(n(m+1))$，对所有 $k = 0, 1, 2, dots$ 令 $alpha_k = (k - 1)\/(k + 2)$。一般步（$k = 1, 2, dots$）：$u^k in cal(P)_Omega(y^k - 1/2 nabla "dist"^2(y^k, I))$，$y^(k+1) = u^k + alpha_k(u^k - u^(k-1)) <=> u^k in cal(P)_Omega cal(P)_I y^k$，$y^(k+1) = u^k + alpha_k(u^k - u^(k-1))$。

非凸问题中加速参数 $alpha_k$ 的选择没有理论，但数值经验 [25, 44] 表明相当有效，只缺解释。

乘积空间设定下最佳逼近问题为

#eqn("6.42")[$ min_(u in CC^(n(m+1))) {lambda/(2(1 - lambda)) "dist"^2(u, I) + iota_Omega(u)}; $]

#noind[只有两个函数，故邻近 Douglas–Rachford 或松弛邻近 Douglas–Rachford 可直接应用：]

*算法 6.2.8（松弛 Douglas–Rachford，$"DR"_lambda$\/RAAR）*　初始化：选 $u^0 in CC^(n(m+1))$ 与 $lambda in [0, 1]$。一般步：$u^(k+1) in [lambda/2 (cal(R)_I cal(R)_Omega u^k + u^k) + (1 - lambda) cal(P)_Omega u^k]$。　(6.43)

松弛 Douglas–Rachford 正是应用于问题 (6.42) 的邻近 Douglas–Rachford [22]，即 $1/2 (cal(R)_1 cal(R)_Omega + "Id") = lambda/2 (cal(R)_I cal(R)_Omega + "Id") + (1 - lambda) cal(P)_Omega$，其中 $cal(R)_1 equiv 2 "prox"_(1, f_lambda)(u) - u$ 是函数 $f_lambda(u) equiv lambda/(2(1-lambda)) "dist"^2(u, I)$ 的邻近反射子。

近期 [45] 提出并研究了 Douglas–Rachford 的另一种松弛，似乎优于算法 6.2.8。当涉及集合仿射时，算法是 Douglas–Rachford 与交替投影的凸组合，但一般取形式：

*算法 6.2.9（Douglas–Rachford–交替投影）*　初始化：选 $u^0 in CC^(n(m+1))$ 与 $lambda in [0, 1]$。一般步：$u^(k+1) in cal(P)_I((1 + lambda) cal(P)_Omega u^k - lambda u^k) - lambda(cal(P)_Omega u^k - u^k)$。　(6.44)

下文演示中该算法记为 DRAP。

== 模型类别 III：光滑非凸优化

下一个算法平均投影可纯粹从可行性框架引出，但该模型有更重要的光滑解释，引出光滑模型类。

*算法 6.2.10（平均投影，AvP）*　初始化：选 $u^0 in CC^n$。一般步：$u^(k+1) in T_"AvP" u^k$，其中 $T_"AvP" equiv 1\/(m + 1) sum_(j=0)^m cal(P)_(Omega_j)$。

该结构问题平均投影分析由非线性/非凸梯度下降分析涵盖，属经典，但仅保证收敛到临界点 [46, 47]。对相位恢复，尚不知如何保证所有临界点都是全局极小，这是当前热门主题。尽管一般情况下平均投影收敛慢于顺序对应 [48]，有两个优点：第一可并行；第二似乎对问题不相容更稳健。事实上平均投影算法应用于适当光滑非凸目标函数时等价于梯度型方案，这一众所周知事实可追溯到 [49]（集合闭凸时）。特别是两种流行方案其实等价于 AvP。为此考虑最小化到集合 $Omega_j$ 距离平方之和：

#eqn("6.45")[$ min_(u in CC^n) f(u) equiv 1/(2(m + 1)) sum_(j=0)^m "dist"^2(u, Omega_j). $]

#noind[由于集合非凸，$"dist"^2(u, Omega_j)$ 显然不可微，目标 $f(u)$ 亦不可微。但在相位恢复语境中集合是 prox-正则的（投影子在集合附近单值 [50]）。由 prox-正则集初等性质 [51] 可证平方距离梯度存在，且在 $Omega_j$ 边界及向量坐标元素为零的点之外具 Lipschitz 连续导数（相应 Hessian）。事实上对 (6.45) 的 $f$，]

#eqn("6.46")[$ nabla f(u) equiv 1/(m + 1) sum_(j=0)^m ("Id" - cal(P)_(Omega_j))(u). $]

#noind[因此对问题 (6.45) 应用单位步长梯度下降，立即恢复平均投影算法。目标 (6.45) 再理想不过：全定义域、光滑、非负，在交集点取零。出于明显原因此类模型受应用青睐；可惜考虑今日处理非光滑目标 (6.33) 的数学技术，这些理由略过时。]

另一种处理 (6.45) 的方式强调与另一基本算法策略的联系。考虑

#eqn("6.47")[$ min_(u in CC^n) f(u) equiv 1/2 sum_(j=0)^m "dist"^2(u, Omega_j). $]

#noind[用距离平方函数定义，(6.47) 等价于]

#eqn("6.48")[$ min_(x, u) {sum_(j=0)^m 1/2 norm(x - u_j)^2 | u_j in Omega_j, j = 0, dots, m}, $]

#noind[其中 $u = (u_0, u_1, dots, u_m) in (CC^n)^(m+1)$。变量数增加 $(m + 1)$ 倍，对叠层成像等 $m$ 大的应用开始令人担忧，但这更多是概念问题而非实践问题。问题 (6.48) 总有最优解（目标连续、约束闭有界，由 Weierstrass 定理最小值达到）。约束对变量 $u_j$ 可分离，可用于把优化问题分解为较易子问题序列。交替极小化（AM）正是如此，顺序更新每个变量：]

*算法 6.2.11（交替极小化，AM）*　初始化：选 $(y^0, u_0^0, dots, u_m^0) in (CC^n)^(m+2)$。一般步：1. 更新 $y^(k+1) = "argmin"_(y in CC^n) sum_(j=0)^m 1/2 norm(y - u_j^k)^2 = 1\/(m + 1) sum_(j=0)^m u_j^k$；2. 对所有 $j = 0, dots, m$ 并行更新 $u_j^(k+1) in "argmin"_(u_j in Omega_j) 1/2 norm(u_j - y^(k+1))^2 = cal(P)_(Omega_j) y^(k+1)$。

结合两式即 $y^(k+1) in 1\/(m+1) sum_(j=0)^m cal(P)_(Omega_j) y^k$，即平均投影算法 6.2.10。当 $m = 1$（仅一幅图像），交替极小化与光学社区所谓误差缩减算法 [52] 一致。

[53] 中 Marchesini 研究了求解

#eqn("6.52")[$ min_(psi in CC^n) 1/(2 n) sum_(j=0)^m sum_(i=1)^n |(cal(D)_j(psi))_i - sqrt(I_(i,j))|^2 $]

#noind[的增广拉格朗日方法。这是问题 (6.2) 的非光滑最小二乘松弛。一般线性最小二乘问题取形式]

#eqn("6.53")[$ min_(y in CC^n) 1/(2 n) sum_(j=0)^m sum_(i=1)^n |(cal(F)_j(y))_i - b_(i,j)|^2 $]

#noind[其中 $cal(F)_j$ 是 $CC^n$ 到 $CC^n$ 的线性映射，$b_(i,j)$ 为正标量。当集合定义为]

#eqn("6.54")[$ Omega_j equiv {u in CC^n | |(cal(F)_j(u))_i| = b_(i,j)} $]

#noind[且变量 $y in CC^n$、$u = (u_1, dots, u_m) in CC^(m n)$（$u_j in CC^n$）对每个 $j$ 满足 $y = u_j$，所得原始—对偶/ADMM 算法为：]

*算法 6.2.12（AvP2）*　初始化：选任意 $x^0 in CC^n$ 与 $rho_j > 0$（$j = 0, dots, m$）。计算 $u_j^1 in cal(P)_(Omega_j)(y^0)$（$j = 0, dots, m$），$y^1 equiv 1\/(m + 1) sum_(j=0)^m u_j^1$。一般步：对 $k = 1, 2, dots$ 生成序列 $(y^k, u^k)$：计算 $y^(k+1) = 1/m sum_(j=1)^m (u_j^k + 1/rho_j (y^k - y^(k-1)))$；对每个 $j = 1, dots, m$ 计算 $u_j^(k+1) = cal(P)_(Omega_j)(u_j^k + 1/rho_j (2 y^k - y^(k-1)))$。

该算法可视为算法 6.2.4 的光滑/松弛版本，但初看最明显的是带两步递归的平均投影，故 [25] 称其为 AvP2。

更一般的 PHeBIE 算法 6.2.13 应用于盲叠层成像 [54]，当照明场已知时化为相位恢复的平均投影算法。为导出该方法，注意对固定 $y$、$u$，函数 $u -> cal(F)(z, y, u)$（由 (6.21)）连续可微，其偏梯度 $nabla_z cal(F)(z, y, u)$ 具 Lipschitz 模 $L_z(y, u)$；对固定 $z$、$u$，$y -> cal(F)(z, y, u)$ 同样，Lipschitz 模记为 $L_y(z, u)$。定义 $L'_z(y, u) equiv max{L_z(y, u), eta_z}$（$eta_z$ 任意正数），类似 $L'_y(z, u) equiv max{L_y(z, u), eta_y}$。常数 $eta_z$、$eta_y$ 用于处理 Lipschitz 常数为零时替换为正数（为保证算法良定义）；实际中宜取小数，但分析中可任意。

*算法 6.2.13（邻近异质块隐式—显式，PHeBIE）*　初始化：选 $alpha, beta > 1$，$gamma > 0$，$(z^0, y^0, u^0) in cal(X) times cal(O) times cal(M)$。一般步：1. 令 $alpha_k = alpha L'_z(y^k, u^k)$，选 $z^(k+1) in "argmin"_(z in cal(X)) {chevron.l z - z^k, nabla_z cal(F)(z^k, y^k, u^k) chevron.r + alpha_k/2 norm(z - z^k)^2}$；2. 令 $beta_k = beta L'_y(z^(k+1), u^k)$，选 $y^(k+1) in "argmin"_(y in cal(O)) {chevron.l y - y^k, nabla_y cal(F)(z^(k+1), y^k, u^k) chevron.r + beta_k/2 norm(y - y^k)^2}$；3. 选 $u^(k+1) in "argmin"_(u in cal(M)) {cal(F)(z^(k+1), y^(k+1), u) + gamma/2 norm(u - u^k)^2}$。

算法 6.2.13 在第 6.3.3 节称 PHeBIE，可解释为 [55] 算法与 PALM 算法 [47] 轻微推广的组合。在盲叠层成像 (6.4) 语境中，变量块 $y$ 换成物体 $psi$，函数 $cal(F)$ 为最小二乘目标 (6.21)。[56] 研究了相位恢复的部分预条件 PALM，性能优于 PALM。正则化参数 $alpha_k$、$beta_k$ 在 [54] 讨论，反比于算法第 1、2 步步长；由于正比于相应偏 Lipschitz 模，模越大步长越小、算法进展越慢。这揭示分块策略的优点（第 12 章讨论）：利用目标函数固有块结构的算法通过为不同块优化异质步长获得更好数值性能。但代价是块操作顺序通过，因而不能立即并行；叠层成像应用很慷慨，允许高度分段块上的并行计算。

非光滑分析可应用于目标 (6.53)，但尚不足以进入主流研究生训练，仍较奇异。流行绕过方法就是把 (6.53) 表述为二次方程组：

#eqn("6.60")[$ |(cal(F)_j(u))_i|^2 = b_(i,j)^2, quad forall j = 1, dots, m, forall i = 1, dots, n. $]

#noind[相应二次模型的平方最小二乘残差非常光滑：]

#eqn("6.61")[$ min_(u in CC^n) G(u) equiv 1/2 sum_(j=0)^m sum_(i=1)^n (|(cal(F)_j(u))_i|^2 - b_(i,j)^2)^2. $]

#noind[锥规划技巧可将 $RR^n$ 上二次方程改写为矩阵空间 $RR^(n times n)$ 上线性方程，相位恢复语境称相位提升。问题是虽把二次方程换成线性方程（尽管空间大得多），所需解是秩 1 的；固定秩矩阵集是流形但非凸，困难守恒。绕过办法是用范数替换秩约束——即凸松弛。理由是对凸问题所有局部解也是全局解；于是解凸问题，在某些（难验证的）保证两问题对应条件下就得到非凸问题全局解。作为分析策略有吸引力，作为算法策略不实用。Blumensath 与 Davies [57, 58] 首先问保证非凸问题及其凸松弛对应的条件是否也足以保证非凸问题除全局极小外无临界点；对投影梯度算法 6.2.6 肯定回答，Hesse、Luke 与 Neumann 证明交替投影算法 6.2.5 也如此 [59]。因此无须借助凸松弛，这确是好消息，因为相位提升法在本章格廷根数据集上无法在标准消费级架构实现。]

基于四次目标的其他方法在应用数学界新一代相位恢复研究中流行，著名者称 Wirtinger flow。光滑性使分析容易，但四次目标在临界点附近几乎无曲率，使一阶方法收敛远慢于应用于非光滑目标的一阶方法。讨论见 [14, 第 5.2 节]，数值比较见 [25]。

*加速。* 问题 (6.45) 表述在各距离间有固定权重；扩展是到集合 $Omega_j$ 投影间的动态加权平均，[14] 提出并称扩展最小二乘；传感器定位语境也有类似 [60] 称顺序加权最小二乘（SWLS）。[14] 底层模型是平方集距离和的负对数似然：

#eqn("6.62")[$ min_(u in CC^n) sum_(j=0)^m ln("dist"^2(u, Omega_j) + c), quad (c > 0). $]

#noind[对该目标作梯度下降即 [25] 所称动态重加权平均投影算法（DyRePr）。]

*算法 6.2.14（动态重加权平均投影）*　初始化：选 $u^0 in CC^n$ 与 $c > 0$。一般步：$u^(k+1) in u^k - sum_(j=0)^m 2/("dist"^2(u^k, Omega_j) + c) (u^k - cal(P)_(Omega_j) u^k)$。　(6.63)

平方距离和（几乎处处）光滑，开启非线性优化中加速基本梯度下降的高阶技术。例如拟 Newton 法可行，且如 [61] 观察，它们即使在非光滑问题也出乎意料地好。

*算法 6.2.15（带信赖域的有限内存 BFGS）*　1. 初始化：选 $tilde(eta) > 0$、$zeta > 0$、$ell in {1, 2, dots, n}$、$u^0 in CC^n$，令 $nu = ell = 0$；对 $f(u) equiv 1/(2(m + 1)) sum_(j=0)^m "dist"^2(u, Omega_j)$、$nabla f(u) equiv 1\/(m + 1) sum_(j=0)^m ("Id" - cal(P)_(Omega_j))(u)$ 计算 $nabla f(u^0)$ 与 $norm(nabla f(u^0))$。2. L-BFGS 步：对 $k = 0, 1, 2, dots$，若 $ell = 0$ 用某线搜索算 $u^(k+1)$；否则算 $s^k = -M_k^(-1) nabla f(u^k)$（$M_k$ 为 L-BFGS 更新 [62]），$u^(k+1) = u^k + s^k$，计算 $f(u^(k+1))$ 与预测变化（见 [63]）。3. 信赖域：若 $rho(s^k) < tilde(eta)$，其中 $rho(s^k) = ("第" k "步实际变化")/("第" k "步预测变化")$，缩小信赖域，对新增量解信赖域子问题 [64]，回到第 2 步开头；若 $rho(s^k) >= tilde(eta)$，计算 $u^(k+1) = u^k + s^k$ 与 $f(u^(k+1))$。4. 更新：计算 $nabla f(u^(k+1))$、$norm(nabla f(u^(k+1)))$、$y^k equiv nabla f(u^(k+1)) - nabla f(u^k)$、$s^k equiv u^(k+1) - u^k$、$s^(k T) y^k$。若 $s^(k T) y^k <= zeta$，从存储丢弃向量对 ${s^(k - ell), y^(k - ell)}$，令 $ell = max{ell - 1, 0}$、$k+1 = oo$、$mu_(k+1) = mu_k$、$M_(k+1) = M_k$（收缩内存且不更新）；否则令 $mu_(k+1) = (y^(k T) y^k)/(s^(k T) y^k)$、$k+1 = oo$，把 ${s^k, y^k}$ 加入存储，若 $ell = ell$ 丢弃最旧对。更新 Hessian 近似 $M_(k+1)$ [62]。令 $ell = min{ell + 1, ell}$、$nu = nu + 1$，回到第 1 步。

看似复杂，但属非线性优化标准；有限内存实现的收敛仍未解释。

#figfile("6.1", [a：光学衍射实验观测（对数标度）；b：若干算法的步长；c：约束集之间间隙随迭代变化 [25]；d：算法典型恢复结果。], width: 88%)

= ProxToolbox——创造式 hacking 的平台

数据收集与处理平台应满足多个目标：数据传输、共享数据处理算法、比较不同算法方法性能、教学、创新。ProxToolbox 在格廷根大学“纳米尺度光子成像”合作研究中心（SFB 755）中已用于上述每一点。它被写成能纳入新问题、数据与算法而不抛弃旧知识；这种内置知识保留需要一种对单一用途用户而言负担较重的结构。多数同事与学生更愿拆解 ProxToolbox——积极鼓励 hacking。本教程与工具箱演示旨在让用户快速成功拆解和重新利用基本元素。

这里介绍工具箱不具体引用命令与代码，以免教程几个月内过时。代码某些方面会随新应用和新功能加入而变化，但不会变的是数学与计算上不同工具的隔间化。

下载工具箱与数据请访问 http://num.math.uni-goettingen.de/proxtoolbox/ ，那里有 Matlab 与 Python 版链接、文档与文献。工具箱组织如下：• 纳米尺度光子成像演示；• 算法；• ProxOperators；• Drivers/Problems（… Phase：演示、数据处理器、ProxOperators；Ptychography：演示、数据处理器、ProxOperators；…）；• Utilities；• InputData；• 文档。

“纳米尺度光子成像演示”文件夹包含生成本教程插图的脚本，这是你跟随进入兔子洞的兔子。“算法”文件夹包含通用算法包装器，循环调用所需算法；这正是 (6.26) 中的 $T$，$T^*$ 指示运行哪个具体算法（算法 6.2.1 至 6.2.9）。应用具体不动点算子后调用专用迭代监视器；依问题与算法而定。默认是仅检查相邻迭代距离的通用监视器，默认停止准则是步长低于用户给定容差；但某些算法与问题下这未必是最好或信息最多的进展数据。例如可行性问题 (6.32) 中，可行性迭代监视器不仅计算相邻迭代差，还计算给定迭代处集合间距离（间隙）；此语境中算法间合理比较不是步长而是不同算法达到的间隙。若对可行性问题运行 Douglas–Rachford 型算法，如前解释迭代本身不必收敛，但其影子（到其中一集合的投影）将很好指示某种收敛。其他算法如 ADMM 6.2.12 生成多个迭代序列（ADMM 为三个），一切顺利时仅两个良好收敛 [65]。迭代监控尽可能自动化，使用户不必操心；但算法开发用户会密切关注。

“ProxOperators”文件夹存放一些通用 prox 算子，如到乘积空间对角线 $I$ 的投影子（即平均）、$ell_1$ 范数 prox（软阈值）、$ell_0$ 函数 prox（硬阈值）。这些总把输入映射到同一空间中另一点，但方式取决于输入 $u$ 结构（数组、维数等）。某些问题有专用 prox 映射（如数独），存放在 Problem/Drivers 下。

“Drivers/Problems”文件夹存放具体问题实例。本章关心 phase 与 ptychography，也有计算机层析、传感器定位、数独等其他问题。Phase 子文件夹包含通用问题族处理器“phase”；所有相位问题特征相似，它确保输入输出按同一方式处理。工具箱通过 demos 子文件夹输入文件工作；输入文件含数据集名、数据处理器、算法名与参数，以及停止容差、输出选择等用户参数。未来输入文件可能配图形界面。实验者与数学家的纽带是数据处理器；格廷根数据集的数据处理器易于识别，含格廷根物理研究所具体实验所需全部参数值。处理器操作的数据不在 ProxToolbox 发行版中，而单独存储，须从主页链接下载。相位恢复专用 prox 算子（如到强度数据的投影 (6.11)）也存放在此层。

“InputData”文件夹用于存放或链接数据，但为便携性未包含在软件工具箱中。本教程仅覆盖 Phase 与 Ptychography 数据集演示；集合增长发展时链接可能变化。

“Utilities”文件夹存放通用图像与数据操作工具。

== 咖啡时间

第一次工具箱导览使用格廷根大学 X 射线物理研究所 Tim Salditt 实验室本科生生成的图像集。数据是 ProxToolbox 主页 Phase 数据集中的 CDI 强度数据文件。“纳米尺度光子成像演示”文件夹中有循环投影算法 6.2.1 演示；运行只需在 Matlab 提示符输入 `Coffee demo`（假设演示与数据文件夹在路径中），或在 shell 输入 `python Coffee demo.py`。这里给出的数据集（问题 (6.2) 中 $I_i$，$n = 128^2$）是可见光衍射图，见图 6.1a（对数强度标度）。图像物理参数（放大率、菲涅耳数等）未给出，最简单是假设完美成像系统与专家实验者；成像模型于是只是未修改傅里叶变换，即远场成像。物体是实非负障碍物，支撑在物平面某块区域，定性约束 $cal(O)$ 形如 (6.23)。知道算法至少收敛到局部最佳逼近点的唯一途径是监控连续迭代与可行性间隙（图 6.1b–c）。小可行性间隙未必理想，因为也意味着噪声被忠实恢复。这里演示对数据应用低通滤波器，因为关于物体几乎全部可恢复信息都在低频元素中。可能反直觉，但可行性间隙越大（问题越不相容），算法收敛越快；第 23 章解释。原物体是咖啡杯，读者可向左歪头并使劲眯眼看到（图 6.1d 右）。运行演示时若重建结果是此处所示图像的倒置版本，不必惊讶——这是相位问题解非唯一性的症状。

#figfile("6.2", [带 Siemens 星测试物体的近场 X 射线全息实验 [25]。a：空光束；b：观测图样；c：物体振幅初猜；d：物体相位初猜。], width: 86%)

== 星之力

下一个演示是利用格廷根大学 X 射线物理研究所 Tim Salditt 实验室提供的近场 X 射线数据重建测试物体（Siemens 星）。这里图 6.2a 左所示结构照明由问题 (6.3) 中 $D_j$（$j = 1, 2, dots, m$，$m = 1$）建模；图 6.2a 右图像在近场，故问题 (6.2) 中映射 $cal(D) cal(F)$ 是近场菲涅耳变换 [66]；模型 (6.3) 中该图像由 $I_(i,j)$（$m = 1$）表示。定性约束是物体为纯相位物体，即物域场每像素振幅为 1。不考虑噪声时用该数据的重建如图 6.3。值得注意的是，若只看算法收敛并据终止前达到的间隙判断，准 Newton 加速平均投影算法（QNAvP）显然最好（图 6.3b–c）；但看重建图 6.3a，QNAvP 重建最差，问题是噪声也被忠实恢复。

[67] 提出一种正则化策略：在数据周围吹一个球（按需用欧氏或 KL 距离），取球内任意合理点；理由是数据本来有噪声就不必精确匹配。更精确直觉见第 4 章。虽不明显，投影到这种“加胖”数据集比投影到原含噪数据更昂贵；后者视为到加胖集的近似和外推投影。迭代到距数据可容忍距离时终止。演示见图 6.4。理论依据相当技术性，实际就是运行旧算法并早停。

#figfile("6.3", [对图 6.2 同一数据作空光束校正的正则化近场全息实验重建。a：重建结果；b：步长；c：约束集间间隙随迭代变化 [25]。], width: 88%)

== 合众为一

图 6.5 的 Ptychography 演示由 Siemens 星 676 个重叠斑块的远场光栅扫描（窄 X 射线束照明）计算探针与物体。数学问题是极小化 (6.3) 给出的目标函数，演示展示 PHeBIE 算法 6.2.13 如何做到。由于盲反卷积有许多局部解，过程分两阶段：第一阶段用探针试探对数据作常规相位恢复；第二阶段同时相位恢复与探针确定，本质是非线性盲反卷积。演示中第一阶段在乘积空间用 $"DR"_lambda$ 算法执行：676 幅尺寸 $192^2$ 的图像，对应光束左右 26 个等距平移与上下 26 个等距平移；第二阶段从第一阶段最后迭代开始用 PHeBIE 算法。

#figfile("6.4", [对图 6.2a 同一数据作空光束校正的正则化（即早停）近场全息实验重建。a：重建结果；b：步长；c：约束集间间隙随迭代变化。], width: 88%)

#figfile("6.5", [a：远场叠层成像扫描数据的初始探针与热启动物体初始化（探针猜测、物体初始振幅、初始相位）；b：PHeBIE 算法 6.2.13 重建的探针与物体（探针振幅、探针虚部、物体振幅、物体相位）；c：步长与目标函数值随迭代变化。], width: 88%)

= 最后的话

参与格廷根大学“纳米尺度光子成像”合作研究中心最有收获的事之一，是与具有不同敏感性与直觉的不同学科科学家合作。合作始于相互尊重与对新思考方式的开放，这带来了更好的数学与更好的科学，二者都扎根于真实世界经验，又关注抽象结构。这迫使我们审视抽象模型的某些方面，它们乍看不那么重要，实践中却具决定性。

#block(width: 100%, above: 1em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.1pt, fill: luma(55))
  *致谢*　本工作由 DFG 资助 SFB755。
]

#refhead()
#refs-list(
  [1. Krantz, S.G.: Mathematical Apocrypha Redux. Mathematical Association of America, UK edition (2006)],
  [2. Courant, R., Hilbert, D.: Methods of Mathematical Physics. Interscience Publishers, New York (1953)],
  [3. Luke, D.R.: Proxtoolbox. http://num.math.uni-goettingen.de/proxtoolbox/ (2017)],
  [4. Hegerl, R., Hoppe, W.: Dynamische Theorie der Kristallstrukturanalyse durch Elektronenbeugung im inhomogenen Primärstrahlwellenfeld. Ber. Bunsenges. Phys. Chem. *74*(11), 1148–1154 (1970)],
  [5. Maiden, A.M., Rodenburg, J.M.: An improved ptychographical phase retrieval algorithm for diffractive imaging. Ultramicroscopy *109*, 1256–1262 (2009)],
  [6. Rodenburg, J.M., Bates, R.H.T.: The theory of super-resolution electron microscopy via Wigner-distribution deconvolution. Philos. Trans. R. Soc. Lond. Ser. A *339*, 521–553 (1992)],
  [7. Rodenburg, J.M., Hurst, A.C., Cullis, A.G., Dobson, B.R., Pfeiffer, F., Bunk, O., David, C., Jefimovs, K., Johnson, I.: Hard-X-ray lensless imaging of extended objects. Phys. Rev. Lett. *98*, 034801 (2007)],
  [8. Thibault, P., Dierolf, M., Bunk, O., Menzel, A., Pfeiffer, F.: Probe retrieval in ptychographic coherent diffractive imaging. Ultramicroscopy *109*, 338–343 (2009)],
  [9. Robisch, A.L., Salditt, T.: Phase retrieval for object and probe using a series of defocus near-field images. Opt. Express *21*(20), 23345–23357 (2013)],
  [10. Gonsalves, R.A.: Phase retrieval and diversity in adaptive optics. Opt. Eng. *21*(5), 829–832 (1982)],
  [11. Robisch, A.L., Kröger, K., Rack, A., Salditt, T.: Near-field ptychography using lateral and longitudinal shifts. New J. Phys. *17*(7), 073033 (2015)],
  [12. Robisch, A.L.: Phase retrieval for object and probe in the optical near-field. Ph.D. thesis, Universität Göttingen (2016)],
  [13. Fienup, J.R.: Phase retrieval algorithms: a comparison. Appl. Opt. *21*(15), 2758–2769 (1982)],
  [14. Luke, D.R., Burke, J.V., Lyon, R.G.: Optical wavefront reconstruction: Theory and numerical methods. SIAM Rev. *44*, 169–224 (2002)],
  [15. Bauschke, H.H., Combettes, P.L., Luke, D.R.: A hybrid projection reflection method for phase retrieval. J. Opt. Soc. Amer. A *20*(6), 1025–1034 (2003)],
  [16. Bauschke, H.H., Combettes, P.L., Luke, D.R.: Phase retrieval, error reduction algorithm and Fienup variants: a view from convex feasibility. J. Opt. Soc. Amer. A *19*(7), 1334–1345 (2002)],
  [17. Douglas Jr., J., Rachford Jr., H.H.: On the numerical solution of heat conduction problems in two or three space variables. Trans. Amer. Math. Soc. *82*, 421–439 (1956)],
  [18. Lions, P.L., Mercier, B.: Splitting algorithms for the sum of two nonlinear operators. SIAM J. Numer. Anal. *16*, 964–979 (1979)],
  [19. Bauschke, H.H., Combettes, P.L., Luke, D.R.: Finding best approximation pairs relative to two closed convex sets in Hilbert spaces. J. Approx. Theory *127*, 178–192 (2004)],
  [20. Miao, J., Charalambous, P., Kirz, J., Sayre, D.: Extending the methodology of X-ray crystallography to allow imaging of micrometre-sized non-crystalline specimens. Nature *400*, 342–344 (1999)],
  [21. Luke, D.R.: Relaxed averaged alternating reflections for diffraction imaging. Inverse Probl. *21*, 37–50 (2005)],
  [22. Luke, D.R.: Finding best approximation pairs relative to a convex and a prox-regular set in Hilbert space. SIAM J. Optim. *19*(2), 714–739 (2008)],
  [23. Moreau, J.J.: Fonctions convexes duales et points proximaux dans un espace Hilbertien. Comptes Rendus de l’Académie des Sciences de Paris *255*, 2897–2899 (1962)],
  [24. Adams, D.: The Hitchhikers Guide to the Galaxy. Pan Books, New York (1980)],
  [25. Luke, D.R., Sabach, S., Teboulle, M.: Optimization on spheres: models and proximal algorithms with computational performance comparisons. SIAM J. Math. Data Sci. *1*(3), 408–445 (2019)],
  [26. Gerchberg, R.W., Saxton, W.O.: A practical algorithm for the determination of phase from image and diffraction plane pictures. Optik *35*, 237–246 (1972)],
  [27. Censor, Y.: Row-action methods for huge and sparse systems and their applications. SIAM Rev. *23*, 444–466 (1981)],
  [28. Censor, Y., Cegielski, A.: Projection methods: an annotated bibliography of books and reviews. Optimization *64*, 2343–2358 (2015)],
  [29. Censor, Y., Zaknoon, M.: Algorithms and convergence results of projection methods for inconsistent feasibility problems: a review. Pure Appl. Funct. Anal. (2019), arXiv:1802.07529],
  [30. Luke, D.R., Thao, N.H., Tam, M.K.: Quantitative convergence analysis of iterated expansive, set-valued mappings. Math. Oper. Res. *43*(4), 1143–1176 (2018)],
  [31. Borwein, J.M., Tam, M.K.: A cyclic Douglas-Rachford iteration scheme. J. Optim. Theory Appl. *160*(1), 1–29 (2014)],
  [32. Borwein, J.M., Tam, M.K.: The cyclic Douglas-Rachford method for inconsistent feasibility problems. J. Nonlinear Convex Anal. *16*(4), 537–584 (2015)],
  [33. Bauschke, H.H., Noll, D., Phan, H.M.: Linear and strong convergence of algorithms involving averaged nonexpansive operators. J. Math. Anal. Appl. *421*(1), 1–20 (2015)],
  [34. Luke, D.R., Martins, A.L., Tam, M.K.: Relaxed cyclic Douglas-Rachford algorithms for nonconvex optimization. In: ICML Workshop: Modern Trends in Nonconvex Optimization for Machine Learning (2018)],
  [35. Gabay, D.: Augmented Lagrangian Methods: Applications to the Solution of Boundary-Value Problems. In: Applications of the Method of Multipliers to Variational Inequalities, pp. 299–331. North-Holland, Amsterdam (1983)],
  [36. Glowinski, R., Marroco, A.: Sur l’approximation, par elements finis d’ordre un, et la resolution, par penalisation-dualite, d’une classe de problemes de Dirichlet non lineaires. Revue Francaise d’Automatique, Informatique et Recherche Operationelle *9*(R-2), 41–76 (1975)],
  [37. Bolte, J., Sabach, S., Teboulle, M.: Nonconvex Lagrangian-based optimization: monitoring schemes and global convergence. Math. Oper. Res. (2018)],
  [38. Li, G., Pong, T.K.: Global convergence of splitting methods for nonconvex composite optimization. SIAM J. Optim. *25*(4), 2434–2460 (2015)],
  [39. Themelis, A., Stella, L., Patrinos, P.: Forward-backward envelope for the sum of two nonconvex functions: Further properties and nonmonotone line-search algorithms. SIAM J. Optim. *28*, 2274–2303 (2018)],
  [40. Shefi, R., Teboulle, M.: Rate of convergence analysis of decomposition methods based on the proximal method of multipliers for convex minimization. SIAM J. Optim. *24*(1), 269–297 (2014)],
  [41. Liang, J., Stoica, P., Jing, Y., Li, J.: Phase retrieval via the alternating direction method of multipliers. IEEE Signal Process. Lett. *25*(1), 5–9 (2018)],
  [42. Beck, A., Teboulle, M.: A fast iterative shrinkage-thresholding algorithm for linear inverse problems. SIAM J. Imaging Sci. *2*(1), 183–202 (2009)],
  [43. Nesterov, Y.E.: A method for solving the convex programming problem with convergence rate O(1/k²). Dokl. Akad. Nauk SSSR *269*, 543–547 (1983)],
  [44. Pauwels, E.J.R., Beck, A., Eldar, Y.C., Sabach, S.: On Fienup methods for sparse phase retrieval. IEEE Trans. Signal Process. *66*(4) (2018)],
  [45. Thao, N.H.: A convergent relaxation of the Douglas-Rachford algorithm. Comput. Optim. Appl. (2018)],
  [46. Attouch, H., Bolte, J., Svaiter, B.F.: Convergence of descent methods for semi-algebraic and tame problems: proximal algorithms, forward-backward splitting, and regularized Gauss-Seidel methods. Math. Program. *137*, 91–129 (2013)],
  [47. Bolte, J., Sabach, S., Teboulle, M.: Proximal alternating linearized minimization for nonconvex and nonsmooth problems. Math. Program. *146*(1), 459–494 (2014)],
  [48. Lewis, A.S., Luke, D.R., Malick, J.: Local linear convergence of alternating and averaged projections. Found. Comput. Math. *9*(4), 485–513 (2009)],
  [49. Zarantonello, E.H.: Projections on convex sets in Hilbert space and spectral theory. In: Zarantonello, E.H. (ed.) Contributions to Nonlinear Functional Analysis, pp. 237–424. Academic Press, New York (1971)],
  [50. Luke, D.R., Martins, A.L.: Convergence Analysis of the Relaxed Douglas-Rachford Algorithm. SIAM J. Optim. (to appear), arXiv:1811.11590],
  [51. Poliquin, R.A., Rockafellar, R.T., Thibault, L.: Local differentiability of distance functions. Trans. Amer. Math. Soc. *352*(11), 5231–5249 (2000)],
  [52. Fienup, J.R.: Reconstruction of an object from the modulus of its Fourier transform. Opt. Lett. *3*(1), 27–29 (1978)],
  [53. Marchesini, S.: Phase retrieval and saddle-point optimization. J. Opt. Soc. Am. A *24*(10) (2007)],
  [54. Hesse, R., Luke, D.R., Sabach, S., Tam, M.: The proximal heterogeneous block implicit-explicit method and application to blind ptychographic imaging. SIAM J. Imaging Sci. *8*(1), 426–457 (2015)],
  [55. Attouch, H., Bolte, J., Redont, P., Soubeyran, A.: Proximal alternating minimization and projection methods for nonconvex problems: an approach based on the Kurdyka-Lojasiewicz inequality. Math. Oper. Res. *35*(2), 438–457 (2010)],
  [56. Chang, H., Marchesini, S., Lou, Y., Zeng, T.: Variational phase retrieval with globally convergent preconditioned proximal algorithm. SIAM J. Imaging Sci. *11*(1), 56–93 (2018)],
  [57. Blumensath, T., Davies, M.: Iterative hard thresholding for compressed sensing. Appl. Comput. Harmon. Anal. *27*(3), 265–274 (2009)],
  [58. Blumensath, T., Davies, M.: Normalised iterative hard thresholding; guaranteed stability and performance. IEEE J. Sel. Top. Signal Process. *4*(2), 298–309 (2010)],
  [59. Hesse, R., Luke, D.R., Neumann, P.: Alternating projections and Douglas-Rachford for sparse affine feasibility. IEEE Trans. Signal Process. *62*(18), 4868–4881 (2014)],
  [60. Beck, A., Teboulle, M., Chikishev, Z.: Iterative minimization schemes for solving the single source localization problem. SIAM J. Optim. *19*(3), 1397–1416 (2008)],
  [61. Lewis, A.S., Overton, M.L.: Nonsmooth optimization via quasi-Newton methods. Math. Program. *141*, 135–163 (2013)],
  [62. Byrd, R.H., Nocedal, J., Schnabel, R.B.: Representations of quasi-Newton matrices and their use in limited memory methods. Math. Program. *63*, 129–156 (1994)],
  [63. Nocedal, J., Wright, S.: Numerical Optimization. Springer, New York (1999)],
  [64. Burke, J.V., Wiegmann, A.: Low-dimensional quasi-Newton updating strategies for large-scale unconstrained optimization. Department of Mathematics, University of Washington (1996)],
  [65. Aspelmeier, T., Charitha, C., Luke, D.R.: Local linear convergence of the ADMM/Douglas-Rachford algorithms without strong convexity and application to statistical imaging. SIAM J. Imaging Sci. *9*(2), 842–868 (2016)],
  [66. Hagemann, J., Robisch, A.L., Luke, D.R., Homann, C., Hohage, T., Cloetens, P., Suhonen, H., Salditt, T.: Reconstruction of wave front and object for inline holography from a set of detection planes. Opt. Express *22*, 11552–11569 (2014)],
  [67. Luke, D.R.: Local linear convergence of approximate projections onto regularized sets. Nonlinear Anal. *75*, 1531–1546 (2012)],
)
]
