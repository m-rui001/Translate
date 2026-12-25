#import "../template.typ": *
#chapter(5, "逆问题")[
#chap-author[Thorsten Hohage、Benjamin Sprung、Frederic Weidling]
#chap-affil[德国格廷根大学数值与应用数学研究所，Lotzestr. 16–18，37083 Göttingen，德国]

#epigraph([实域中两条真理之间的最短路径要经过复域。], attr: [Jacques Hadamard])

= 引言

== 什么是逆问题？

一般而言，逆问题通常是重构观测效应的原因。在成像应用中，原因通常是探针，效应是观测数据；相应正问题则是在完全知道探针的情况下预测实验数据。某种意义上，求解逆问题意味着“反向计算”，通常比求解正问题更困难。

为数学建模此类问题，用 Banach 空间 $X$、$Y$ 之间的正算子 $cal(F): X -> Y$ 描述成像系统或实验装置，它把探针 $f in X$ 映射到相应效应 $g in Y$。于是逆问题是：给定数据 $g in Y$，求方程

#eqn("5.1")[$ cal(F)(f) = g $]

#noind[的解 $f in X$。]

== 不适定性与正则化

首先一个明显问题是探针 $f$ 是否由数据 $g$ 唯一确定，即算子 $cal(F)$ 是否单射。此类问题例如在第 13.6.6 节讨论。给定唯一性后，可试着直接应用逆算子 $cal(F)^(-1)$ 求 (5.1) 的解，这也是称其为逆问题的另一原因。但实践中这会导致若干问题，因为正算子往往是不适定的。

按 J. Hadamard，若满足以下条件，问题称为适定的：1. 存在解；2. 解唯一；3. 解连续依赖数据（稳定性）。否则问题称为不适定。

算子方程 (5.1) 形式的逆问题适定当且仅当 $cal(F)$ 满射（使所有 $g$ 都有解）、单射（使解唯一）且 $cal(F)^(-1)$ 连续（保证稳定性）。许多实际逆问题只违反第三条件，狭义的不适定性常指这种情形：由观测效应重构原因不稳定，因为非常不同的原因可能有相似效应。

针对不适定性的良方是正则化：为获得稳定解，构造由参数 $alpha > 0$ 参数化、逐点收敛到不连续逆算子 $cal(F)^(-1)$ 的连续算子族 $cal(R)_alpha: Y -> X$：

#eqn("5.2")[$ cal(R)_alpha approx cal(F)^(-1), quad lim_(alpha -> 0) cal(R)_alpha (cal(F)(f)) = f quad forall f in X. $]

#noind[第 5.2 节将讨论此类稳定近似逆算子族 $cal(R)_alpha$ 的若干通用构造。]

== 示例

=== 数值微分

第一个例子中正算子为积分。通过在有零均值函数空间 $L_diamond^2([0, 1]) := {f in L^2([0, 1]): integral_0^1 f(x) dif x = 0}$ 中工作来固定积分常数。设 $cal(F): L_diamond^2([0, 1]) -> L_diamond^2([0, 1])$ 由

#eqn("5.3")[$ cal(F)(f)(y) = integral_0^y f(x) dif x + c(f), quad y in [0, 1] $]

#noind[给出，其中 $c(f)$ 使 $cal(F)(f) in L_diamond^2$。相应逆问题即计算导数 $g'$。若 $g = cal(F)(f)$，则逆问题解存在且唯一。现在假设给定的是含噪数据 $g_"obs"$ 而非精确数据 $g$，满足 $norm(g_"obs" - g)_(L^2) <= delta$（某小噪声水平 $delta > 0$）。例如可取函数]

#eqn("5.3b")[$ g_n^"obs" (x) = g(x) + delta/sqrt(2) sin(pi n x). $]

#noind[由于导数为 $(g_n^"obs")'(x) = g'(x) + (pi n delta)/sqrt(2) cos(pi n x)$，有 $norm((g_n^"obs")' - g')_(L^2) = pi n delta$。这表明逆问题的典型不适定性：朴素应用逆算子 $cal(F)^(-1)$ 时，噪声放大可任意大，这是须应对的主要困难。该玩具例子还展示逆问题另一典型特征：上述算子 $cal(F)$ 像中的每个函数至少一次可微。对许多其他逆问题，正算子也是平滑的——输出函数比输入函数更光滑，这正是逆问题不稳定的根源。]

=== 荧光显微术

荧光显微术中希望恢复 $RR^3$ 中某样品荧光标记密度 $f$。探针由激光束采样，探测荧光光子。共聚焦显微术中，用透镜聚焦激光束并由同一透镜收集荧光电子，使离焦荧光光子被针孔阻挡，从而实现空间分辨率。设 $y in RR^3$ 为焦点，假设焦点 $y in RR^3$ 处标记点 $x in RR^3$ 发射的荧光光子被探测的概率（密度）为 $k(x - y)$。$k$ 称为点扩散函数，这里假设空间平移不变。则问题由算子方程描述：

#eqn("5.3c")[$ g(y) = cal(F)(f)(y) = integral k(y - x) f(x) dif x, $]

#noind[即观测 $g$ 是标记密度 $f$ 与点扩散函数 $k$ 的卷积。由于卷积通常模糊图像，正算子平滑；核越光滑，平滑越强。]

== 正则化参数选择与收敛概念

由于上述不适定性，必须计入观测数据中的噪声效应。设 $f^dagger in X$ 为未知精确解，先假设数据 $g^delta$ 具确定性误差：

#eqn("5.4")[$ norm(g^delta - cal(F)(f^dagger))_Y <= delta. $]

#noind[如上所述，对单射算子 $cal(F)$ 的不适定算子方程 (5.1) 正则化，就是用逐点收敛的连续算子族 $cal(R)_alpha: Y -> X$（$alpha > 0$）近似不连续逆算子 $cal(F)^(-1)$。这立即引出：重构时应选族中哪个算子，即如何选择参数 $alpha$。正则化理论中确定性误差分析的起点通常是以下误差分解：]

#eqn("5.5")[$ norm(cal(R)_alpha (g^delta) - f^dagger) <= norm(cal(R)_alpha (g^delta) - cal(R)_alpha (cal(F)(f^dagger))) + norm(cal(R)_alpha (cal(F)(f^dagger)) - f^dagger). $]

#noind[右端第一项称为传播数据噪声误差，第二项称为近似误差或偏差。由逐点收敛 (5.2)，$alpha -> 0$ 时偏差趋于 0，因此为控制该项应尽量选小 $alpha$；然而 $cal(R)_alpha$ 逐点收敛到不连续算子 $cal(F)^(-1)$，其 Lipschitz 常数（线性情形的算子范数）在 $alpha -> 0$ 时爆炸，传播噪声误差也随之爆炸，故 $alpha$ 又不能太小。这表明正则化参数选择是可靠正则化方法的关键。确定性情形最著名的参数选择规则是 Morozov 偏差原理：]

#eqn("5.6")[$ alpha_"DP" (delta, g^delta) := sup {alpha > 0 : norm(cal(F)(cal(R)_alpha (g^delta)) - g^delta) <= tau delta} $]

#noind[其中参数 $tau >= 1$。换言之，在所有能在噪声水平（乘 $tau$）内解释数据的估计 $cal(R)_alpha (g^delta)$ 中，选择最稳定的一个。]

*定义 5.1*　由参数 $alpha > 0$ 参数化的算子族 $cal(R)_alpha: Y -> X$，连同依噪声水平 $delta$ 与数据 $g^delta$ 选择参数的规则 $alpha: [0, oo) times Y -> (0, oo)$，称为正则化方法，若最坏情形误差随噪声水平趋于 0：

#eqn("5.7")[$ lim_(delta -> 0) sup {norm(cal(R)_(alpha(delta, g^delta)) (g^delta) - f^dagger)_X : g^delta in Y, norm(g^delta - cal(F)(f^dagger))_Y <= delta} = 0 $]

#noind[对所有 $f^dagger in X$ 成立。]

收敛 (5.7) 是对正则化方法的最低要求。但可证明对不适定问题，这种收敛可依 $f^dagger$ 任意缓慢。当然不令人满意。幸运的是，关于解 $f^dagger$ 的先验信息（常可获得）可能有用。若先验知道 $f^dagger$ 属于某集合 $K subset X$，则常可导出显式误差界

#eqn("5.7b")[$ sup {norm(cal(R)_(alpha(delta, g^delta)) (g^delta) - f^dagger)_X : g^delta in Y, norm(g^delta - cal(F)(f^dagger))_Y <= delta} <= psi(delta) $]

#noind[对所有 $f^dagger in K$ 成立，其中函数 $psi in C([0, oo))$ 满足 $psi(0) = 0$。]

现在考虑统计噪声模型而非确定性噪声模型 (5.4)。统计数据集 $G_t$ 常属于另一空间 $Y'$，例如分布空间；其分布依赖参数 $t$，假设 $t -> oo$ 时 $G_t -> cal(F)(f^dagger)$（在某种意义下）。例如 $t$ 可表示观测次数或光子成像中的期望光子数。由于估计量 $cal(R)_alpha (g^"obs")$（此时 $cal(R)_alpha$ 是从 $Y'$ 到 $X$ 的映射）是随机变量，须使用随机收敛概念，例如依期望收敛；其他收敛概念尤其依概率收敛也常用。

*定义 5.2*　在上述设定中，由 $alpha > 0$ 参数化的算子族 $cal(R)_alpha: Y' -> X$ 连同参数选择规则 $alpha: [0, oo) times Y' -> (0, oo)$ 称为一致估计量，若

#eqn("5.7c")[$ lim_(t -> oo) EE norm(cal(R)_(alpha(t, G_t)) (G_t) - f^dagger)_X^2 = 0 $]

#noind[对所有 $f^dagger in X$ 成立。]

同样可进一步问 $t -> oo$ 时在某些子集 $K subset X$ 上的收敛速度。

= 正则化方法

本节讨论广义 Tikhonov 正则化，即求

#eqn("5.8")[$ hat(f)_alpha in "argmin"_(f in X) {cal(S)_(g^"obs") (cal(F)(f)) + alpha cal(R)(f)}, $]

#noind[其中 $cal(S)_(g^"obs")$ 为数据保真泛函，衡量 $cal(F)(f)$ 与数据 $g^"obs"$ 的某种距离，使极小点仍能很好解释数据；$cal(R)$ 为惩罚泛函，惩罚极小点的某些性质。这种方法称为变分正则化，因为正则化解通过极小化一个泛函（通常为积分泛函）得到。]

== 变分正则化

从广义 Tikhonov 正则化的概率动机开始。本小节余下部分考虑有限维情形 $X = RR^n$、$Y = RR^m$，用粗体符号表示有限维向量/映射。从 (5.1) 出发，$bold(f) in RR^n$、$bold(g) in RR^m$，$bold(F): RR^n -> RR^m$ 为某单射函数。给定数据 $bold(g)$ 想求 $bold(F)(bold(f)) = bold(g)$ 的解 $bold(f)$，但如前所述不能直接应用 $bold(F)^(-1)$。可改为通过极大化似然函数 $L(bold(f)) = PP(bold(g)|bold(f))$ 估计 $bold(f)$，即给定原像 $bold(f)$ 时数据 $bold(g)$ 出现的概率。若假设数据服从协方差矩阵 $sigma^2 I$ 的正态分布，利用对数单调性以及加减、乘除常数不改变极值点，可整理为

#eqn("5.8b")[$
  hat(bold(f))_"ML" in "argmax"_(bold(f) in RR^n) PP(bold(g)|bold(f)) = "argmax"_(bold(f) in RR^n) log(PP(bold(g)|bold(f))) \
  = "argmax"_(bold(f) in RR^n) log(1/sqrt(2 pi sigma) product_(i=1)^m exp(-(g_i - F(bold(f))_i)^2/(2 sigma^2))) \
  = "argmin"_(bold(f) in RR^n) 1/(2 sigma^2) sum_(i=1)^m (g_i - F(bold(f))_i)^2 = "argmin"_(bold(f) in RR^n) 1/(2 sigma^2) norm(bold(g) - bold(F)(bold(f)))_2^2.
$]

#noind[这证明众所周知的事实：高斯噪声的极大似然法给出最小二乘法，正如 Young Gauss 于 1801 年用以预测谷神星轨道。但由于对 $bold(g)$ 在 $bold(F)$ 值域内 $hat(bold(f))_"ML" = bold(F)^(-1)(bold(g))$，该方法没有正则化效果。事实上更合理的是极大化 $PP(bold(f)|bold(g))$ 而非 $PP(bold(g)|bold(f))$，因为目标应是找最可能造成观测 $bold(g)$ 的解 $bold(f)$，而不是任意以最大概率造成 $bold(g)$ 的 $bold(f)$。这导致逆问题的贝叶斯视角：在测量前给解空间 $X$ 赋概率分布（先验分布），建模对 $bold(f)$ 的先验知识。由贝叶斯定理]

#eqn("5.8c")[$ PP(bold(f)|bold(g)) = (PP(bold(g)|bold(f)) PP(bold(f)))/(PP(bold(g))) quad <==> quad "后验" = ("似然" dot "先验")/"证据". $]

#noind[通过极大化后验 $PP(bold(f)|bold(g))$ 估计 $bold(f)$ 称为最大后验概率（MAP）估计。使用该方法须建模先验 $PP(bold(f))$。若假设 $bold(f)$ 服从均值 $bold(f)_0 in RR^n$、协方差矩阵 $tau^2 I$ 的正态分布，则]

#eqn("5.8d")[$
  hat(bold(f))_"MAP" in "argmax"_(bold(f) in RR^n) PP(bold(f)|bold(g)) = "argmax"_(bold(f) in RR^n) {log(PP(bold(g)|bold(f))) + log(PP(bold(f)))} \
  = "argmin"_(bold(f) in RR^n) 1/(2 sigma^2) [sum_(i=1)^m (g_i - F(bold(f))_i)^2 \
    + (sigma^2)/(tau^2) sum_(j=1)^n (f_j - (bold(f)_0)_j)^2] \
  = "argmin"_(bold(f) in RR^n) [1/2 norm(bold(g) - bold(F)(bold(f)))_2^2 + alpha/2 norm(bold(f) - bold(f)_0)_2^2].
$]

#noind[其中 $alpha = sigma^2 \/ tau^2$。泛函 $J_alpha (bold(f))$ 是标准（二次）Tikhonov 泛函，因此在此设定下 MAP 与 Tikhonov 正则化一致。]

光子成像中数据常为光子计数，无读出误差时通常服从泊松分布（比较第 4 章）。回忆随机变量 $Z in NN_0$ 称为均值 $lambda > 0$ 的泊松分布（记 $Z tilde "Pois"(lambda)$），若对所有 $g in NN_0$ 有 $PP(Z = g) = e^(-lambda) lambda^g \/ (g!)$。因此负对数似然为

#eqn("5.8e")[$ -log PP(Z = g | lambda) = lambda - g log(lambda) + log g! = lambda - g + g log(g/lambda) + C_g $]

#noind[其中 $C_g$ 与 $lambda$ 无关。若 $bold(g)$ 是独立泊松随机变量向量，$g_i tilde "Pois"(F(bold(f))_i)$，则负对数似然 $-log(PP(bold(g)|bold(f))) = -sum_i log PP(g_i | F(bold(f))_i)$（差一个与 $bold(f)$ 无关的加性常数）由 Kullback–Leibler 散度给出：]

#eqn("5.8f")[$ "KL"(bold(g), bold(F)(bold(f))) := sum_(i=1)^m [F(bold(f))_i - g_i + g_i log(g_i/(F(bold(f))_i))]. $]

#noind[若 $bold(f)$ 有概率分布 $PP(bold(f)) = c exp(-R(bold(f)) \/ tau^2)$，则得到广义 Tikhonov 正则化：]

#eqn("5.9")[$ hat(bold(f))_alpha in "argmin"_(bold(f) in RR^n) {cal(S)_(bold(g)) (bold(F)(bold(f))) + alpha R(bold(f))}, $]

#noind[其中正态数据保真项 $cal(S)_(bold(g)) = norm(bold(g) - dot)_2^2$，泊松数据 $cal(S)_(bold(g)) = "KL"(bold(g), dot)$；惩罚项 $alpha R$ 对泊松数据取 $alpha = tau^(-2)$，对高斯白噪声取 $alpha = sigma^2 \/ tau^2$。]

注意在上述贝叶斯设定中，正则化参数 $alpha$ 由先验分布与似然泛函唯一确定。但通常只有关于解的定性先验知识，参数 $tau$ 未知；此时 $alpha$ 须由类似确定性误差偏差原理 (5.6) 的后验参数选择规则确定。

讨论惩罚泛函 $R$ 的几种流行选择，它们允许纳入解的先验信息，或只是上述贝叶斯设定中先验密度的负对数。若先验知道解稀疏，应选稀疏促进惩罚 $R(bold(f)) = norm(bold(f))_1$；若 $bold(f)$ 是具锐利边缘的图像，总变差半范数是好选择。但指出总变差半范数在贝叶斯设定中没有直接有用的无穷维极限（见 [16]）；无穷维贝叶斯先验建模通常复杂得多。若 $bold(f)$ 是概率密度，常用惩罚为 $R(bold(f)) = "KL"(bold(f), bold(f)_0)$，由于对数自然保证解非负。也可把一般不等式约束 $N(bold(f)) <= 0$ 纳入惩罚函数，用 $R(bold(f)) = cases(R(bold(f)) & "若" N(bold(f)) <= 0, oo & "其他")$ 替换 $R$。

=== 实现

本段讨论对线性正算子 $bold(F) = bold(T)$ 计算 (5.9) 极小点的几种可能。二次 Tikhonov 正则化中，由一阶最优条件知 Tikhonov 泛函 $J_alpha$ 有唯一极小点

#eqn("5.10")[$ hat(bold(f))_alpha = (bold(T)^* bold(T) + alpha I)^(-1) (bold(T)^* bold(g) + alpha bold(f)_0) $]

#noind[对所有 $alpha > 0$ 成立。因此计算正则化解须解线性方程组 $bold(A) bold(f) = bold(b)$，其中 $bold(A) := bold(T)^* bold(T) + alpha I$，$bold(b) = bold(T)^* bold(g) + alpha bold(f)_0$。直接如 Gauss–Jordan 消元求解需 $O(n^3)$ 次运算并存储完整矩阵 $bold(A)$。成像应用中 $n$ 常为像素或体素数，可能大到无法存储 $bold(A)$，故须用仅通过矩阵向量乘积访问 $bold(A)$ 的迭代法。此类矩阵向量乘积常可高效实现而无须构造 $bold(A)$，例如用快速傅里叶变换（FFT）或解偏微分方程。由于 $bold(A)$ 正定，解 $bold(A) bold(f) = bold(b)$ 最常用方法是共轭梯度（CG）法：]

*算法 5.1（求解 $bold(A) bold(f) = bold(b)$，$bold(A) > 0$ 的 CG 迭代）*\
初始化：选初值 $bold(f)_0 in RR^n$，令 $bold(s)_0 = bold(b) - bold(A) bold(f)_0$，$bold(d)_0 = bold(s)_0$。\
一般步（$l = 0, 1, dots$）：$gamma_l = (norm(bold(s)_l)_2^2)/(chevron.l bold(d)_l, bold(A) bold(d)_l chevron.r)$，$bold(f)_(l+1) = bold(f)_l + gamma_l bold(d)_l$，$bold(s)_(l+1) = bold(s)_l + gamma_l bold(A) bold(d)_l$，$beta_l = (norm(bold(s)_(l+1))_2^2)/(norm(bold(s)_l)_2^2)$，$bold(d)_(l+1) = bold(s)_(l+1) + beta_l bold(d)_l$。

若 $bold(A) = bold(T)^* bold(T) + alpha I$ 如 Tikhonov 正则化，停止准则 $bold(s) != 0$ 可改为 $norm(bold(s)_l) > "TOL" \/ alpha$（容差参数 $"TOL" > 0$）。可证明对所有 $l$ 有 $bold(s)_l = bold(b) - bold(A) bold(f)_l$；又 $norm(bold(A)^(-1)) <= 1\/alpha$，这保证对 Tikhonov 泛函精确极小点 $overline(bold(f)) = bold(A)^(-1) bold(b)$ 的误差界 $norm(overline(bold(f)) - bold(f)_L) <= "TOL"$。

对更一般的数据保真项 $cal(S)_(bold(g))$ 与惩罚项 $R$，可用 Chambolle 与 Pock [3] 提出的原始—对偶算法。表述该算法先回忆：泛函 $F: RR^n -> RR union {oo}$ 的共轭泛函为

#eqn("5.11")[$ F^*(bold(s)) := sup_(bold(x) in RR^n) [chevron.l bold(s), bold(x) chevron.r - F(bold(x))]. $]

#noind[若 $F$ 凸且连续，则 $F^(**)= F$。关于此及下文所用凸分析基本概念见 [17]。算法基于鞍点形式]

#eqn("5.11b")[$ min_(bold(f) in RR^n) max_(bold(z) in RR^m) {chevron.l bold(T) bold(f), bold(z) chevron.r + alpha R(bold(f)) - cal(S)_(bold(g))^*(bold(z))} = max_(bold(z) in RR^m) min_(bold(f) in RR^n) {chevron.l bold(T) bold(f), bold(z) chevron.r + alpha R(bold(f)) - cal(S)_(bold(g))^*(bold(z))}. $]

#noind[对最大值作解析计算得到原问题 (5.9)，对最小值计算得到对偶问题]

#eqn("5.12")[$ max_(bold(z) in RR^m) -{cal(S)_(bold(g))^*(bold(z)) + alpha R^*(-1/alpha bold(T)^* bold(z))}. $]

#noind[该算法需要计算所谓邻近算子（见第 6 章）。对泛函 $G: RR^n -> RR$ 与标量 $lambda > 0$，邻近算子 $"prox"_(G, lambda): RR^n -> RR^n$ 定义为]

#eqn("5.12b")[$ "prox"_(G, lambda) (bold(z)) = "argmin"_(bold(x) in RR^n) {1/2 norm(bold(z) - bold(x))_2^2 + lambda G(bold(x))}. $]

#noind[对许多流行 $cal(S)_(bold(g))$、$R$ 选择，邻近算子可直接用闭式公式计算，或有高效算法。简单例子：对 $G(bold(x)) = 1\/2 norm(bold(x))_2^2$，由 (5.10) 直接算得 $"prox"_(G, lambda)(bold(z)) = (1 + lambda)^(-1) bold(z)$。还需计算 Fenchel 凸共轭 $G^*$ 的邻近算子，可用 Moreau 恒等式：]

#eqn("5.12c")[$ "prox"_(G^*, lambda) (bold(z)) = bold(z) - lambda "prox"_(G, 1\/lambda) (1/lambda bold(z)). $]

#noind[*算法 5.2（Chambolle–Pock 原始对偶算法）*\
初始化：选 $(bold(f)_0, bold(p)_0) in RR^n times RR^m$，令 $tilde(bold(f))_0 = bold(f)_0$。\
一般步（$k = 0, 1, dots$）：选参数 $tau_X^k, tau_Y^k > 0$、$theta^k in [0, 1]$，令 $bold(p)^(k+1) = "prox"_(cal(S)_(bold(g)), tau_Y^k) (bold(p)^k + tau_Y^k bold(T) bold(f)^k)$，$bold(f)^(k+1) = "prox"_(alpha R, tau_X^k) (bold(f)^k - tau_X^k bold(T)^* bold(p)^k)$，$tilde(bold(f))^(k+1) = theta^k (bold(f)^(k+1) - bold(f)^k)$。]

对常数参数 $tau_X^k, tau_Y^k > 0$ 与 $theta^k = 1$，已证明 [3] $bold(f)^k$ 收敛到 (5.9) 的解，$bold(p)^k$ 收敛到相应对偶问题的解。在关于 $cal(S)_(bold(g))$、$R$ 的某些假设下，特殊选择 $tau_X^k, tau_Y^k > 0$ 与 $theta^k$ 可加速收敛。要计算带附加不等式约束的 (5.9) 极小点，可用半光滑牛顿法，见 [19]。

== 迭代正则化

上小节讨论计算广义 Tikhonov 泛函极小点的迭代方法；下面讨论不先作正则化、直接求解 $cal(F)(f) = g$ 的迭代方法。通常停止指标的选择扮演正则化参数 $alpha$ 选择的角色。使用迭代正则化方法的动机是：对非线性算子，Tikhonov 泛函一般不是凸的，因此不能保证计算出全局极小点的近似。关于迭代正则化方法更多信息见专著 [15]。

=== Landweber 迭代

Landweber 迭代可导出为代价泛函 $J(f) = 1\/2 norm(cal(F)(f) - g)_2^2$ 的最速下降法。最速下降方向为负梯度 $-J'(f) = -cal(F)'(f)^* (cal(F)(f) - g)$，于是迭代公式为

#eqn("5.13")[$ f^(k+1) = f^k - mu cal(F)'(f^k)^* (cal(F)(f^k) - g) $]

#noind[步长参数 $mu$。该参数应选使 $mu norm(cal(F)'(f)^* cal(F)'(f)) < 1$ 对所有 $f$ 成立。由于 $mu$ 太小会显著减慢收敛，宜用幂法作几次迭代计算 $cal(F)'(f)^* cal(F)'(f)$ 的算子范数。在 Hilbert 空间设定下，已证明 [7] 对算子 $cal(F)$ 的某些条件，以偏差原理为停止规则的 Landweber 迭代是类似定义 5.1 意义下的正则化方法，即对充分好的初值，最坏情形误差随噪声水平趋于 0。]

=== 正则化 Newton 方法

尽管 Landweber 迭代前几次常进展良好，渐近收敛很慢。Newton 型方法利用当前迭代 $f^k$ 附近的一阶 Taylor 近似

#eqn("5.14")[$ cal(F)(f) approx cal(F)(f^k) + cal(F)'(f^k)(f - f^k) $]

#noind[求解线性方程组或某极小化问题，可期待更快收敛。把该近似代入二次 Tikhonov 泛函并用上一步迭代作为初值，得到 Levenberg–Marquardt 算法：]

#eqn("5.14b")[$ f^(k+1) = "argmin"_(f in RR^n) {1/2 norm(cal(F)'(f^k)(f - f^k) + cal(F)(f^k) - g)_2^2 + alpha_k/2 norm(f - f^k)_2^2}. $]

#noind[收敛分析见 [6]。极小化问题可用算法 5.1 高效求解，无需每步构造完整 Jacobi 矩阵 $cal(F)'(f^k)$。Newton 型方法收敛明显快于 Landweber 迭代；事实上达到与 $k$ 步 Newton 相当精度所需的 Landweber 步数随 $k$ 指数增长（见 [4]）。另一方面每步迭代更昂贵。两种方法哪种更高效可能取决于噪声水平大小；对较小噪声水平，Newton 型方法通常更有利。把一阶 Taylor 近似 (5.14) 代入广义 Tikhonov 泛函 (5.8)，得到迭代公式]

#eqn("5.15")[$ f^(k+1) in "argmin"_f {cal(S)_(g^"obs") (cal(F)(f^k) + cal(F)'(f^k)(f - f^k)) + alpha R(f)}. $]

#noind[若 $cal(S)_(g^"obs")(g) = 1/2 norm(g - g^"obs")^2$ 且 $R(f) = 1/2 norm(f - f_0)$，得到常用的迭代正则化 Gauss–Newton 方法；与 Levenberg–Marquardt 相比，惩罚项换成 $alpha_k/2 norm(f - f_0)_2^2$。注意若 $cal(S)_(g^"obs")$ 与 $R$ 凸，每个 Newton 步须解一个凸优化问题，可用如算法 5.2 求解。关于 (5.15) 包括泊松数据情形的收敛分析见 [12]。]

= 误差估计

== 变分正则化的一般误差界

在确定性噪声模型 (5.4) 下，现寻找 Tikhonov 估计 $hat(f)_alpha$ 形如

#eqn("5.16")[$ norm(hat(f)_alpha - f^dagger)^2 <= phi(delta, alpha) $]

#noind[的误差界。第二步可对 $alpha$ 极小化右端。如第 5.1.4 节所述，此类估计只能在关于 $f^dagger$ 的附加条件下得到，这些条件称为源条件。源条件有多种形式。自 [8] 起，此类条件常以变分不等式形式表述。为简单起见，这里限于 Hilbert 空间及二次泛函 $R$、$cal(S)_(g^"obs")$，尽管概念稍作努力可推广到一般凸 $R$、$cal(S)_(g^"obs")$。对凹、单调递增连续函数 $psi: [0, oo) -> [0, oo)$（$psi(0) = 0$），要求]

#eqn("5.17")[$ forall f in X: quad 1/4 norm(f - f^dagger)^2 <= 1/2 norm(f)^2 - 1/2 norm(f^dagger)^2 + psi(norm(cal(F)(f) - cal(F)(f^dagger))^2). $]

#noind[此类条件初看不易解释，第 5.3.2 节再讨论。但已证明它们对 Tikhonov 正则化及其他正则化方法的某些收敛速度是必要的（见 [11]），而充分性很容易证明：]

*定理 5.3*　若 $f^dagger$ 满足 (5.17)，则 (5.8) 中 Tikhonov 估计 $hat(f)_alpha$ 满足误差估计

#eqn("5.18")[$ 1/4 norm(hat(f)_alpha - f^dagger)^2 <= (delta^2)/alpha + (-psi)^*(-1/(4 alpha)) $]

#noind[其中 $psi^*(t) := sup_(s >= 0) {s t - psi(t)}$ 表示共轭函数（见 (5.11)）。]

*证明*　由 $hat(f)_alpha$ 的定义与噪声模型，

#eqn("5.18b")[$ 1/2 norm(cal(F)(hat(f)_alpha) - g^"obs")^2 + alpha/2 norm(hat(f)_alpha)^2 <= 1/2 norm(cal(F)(f^dagger) - g^"obs")^2 + alpha/2 norm(f^dagger)^2 <= (delta^2)/2 + alpha/2 norm(f^dagger)^2, $]

#noind[结合假设 (5.17) 得]

#eqn("5.18c")[$ 1/4 norm(hat(f)_alpha - f^dagger)^2 <= 1/2 norm(hat(f)_alpha)^2 - 1/2 norm(f^dagger)^2 + psi(norm(cal(F)(hat(f)_alpha) - cal(F)(f^dagger))^2) <= (delta^2)/(2 alpha) - 1/(2 alpha) norm(cal(F)(hat(f)_alpha) - g^"obs")^2 + psi(norm(cal(F)(hat(f)_alpha) - cal(F)(f^dagger))^2). $]

#noind[由平行四边形律，对所有 $x, y, z in X$ 有]

#eqn("5.18d")[$ norm(x - y)^2 <= 2 norm(x - z)^2 + 2 norm(z - y)^2 - norm(x + y - 2 z)^2 <= 2 norm(x - z)^2 + 2 norm(z - y)^2. $]

#noind[取 $x = cal(F)(hat(f)_alpha)$、$y = cal(F)(f^dagger)$、$z = g^"obs"$，得]

#eqn("5.18e")[$ 1/(4 alpha) norm(cal(F)(hat(f)_alpha) - cal(F)(f^dagger))^2 <= (delta^2)/(2 alpha) + 1/(2 alpha) norm(cal(F)(hat(f)_alpha) - g^"obs")^2, $]

#noind[于是]

#eqn("5.18f")[$ 1/4 norm(hat(f)_alpha - f^dagger)^2 <= (delta^2)/alpha - 1/(4 alpha) norm(cal(F)(hat(f)_alpha) - cal(F)(f^dagger))^2 + psi(norm(cal(F)(hat(f)_alpha) - cal(F)(f^dagger))^2) <= (delta^2)/alpha + sup_(s >= 0) {-s/(4 alpha) + psi(s)} = (delta^2)/alpha + (-psi)^*(-1/(4 alpha)). $]

#noind[文献中最常用的两类函数 $psi$ 是]

#eqn("5.18g")[$ psi_nu (t) = t^(nu/2) quad "和" quad psi_p^"log" (t) = (-log t)^p (1 + o(1)), quad "当" t -> 0, $]

#noind[分别称为 Hölder 与对数源函数。对它们有]

#eqn("5.18h")[$ (-psi_nu)^*(-1/t) = c t^(nu/(2 - nu)), quad (-psi_p^"log")^*(-1/t) = (-log t)^p (1 + o(1)), quad "当" t -> 0. $]

#noind[注意 (5.18) 右端两项对应误差分解 (5.5)。以下定理给出平衡两项的最优 $alpha$：]

*定理 5.4*　若在定理 5.3 假设下 $psi$ 可微，则 (5.18) 右端的下确界在 $overline(alpha)(delta)$ 处达到，当且仅当

#eqn("5.18i")[$ 1/(4 overline(alpha)(delta)) = psi'(4 delta^2), $]

#noind[并且]

#eqn("5.18j")[$ 1/4 norm(hat(f)_(overline(alpha)) - f^dagger)^2 <= psi(4 delta^2). $]

#noind[*证明*　由 $(-psi)^*$ 的定义，对所有 $t >= 0$、$t^* in RR$ 有 $(-psi)^*(t^*) >= t t^* + psi(t)$；等号成立当且仅当 $t^* = -psi'(t)$，因为对该 $t$，凹函数 $tilde(t) -> tilde(t) t^* + psi(tilde(t))$ 在 $t$ 处达到唯一最大值，特别地 $t t^* + psi(t) >= (-psi)^*(t^*)$。因此取 $t = 4 delta^2$、$t^* = -1\/(4 alpha)$，对所有 $alpha > 0$ 有 $(delta^2)\/alpha + (-psi)^*(-1\/(4 alpha)) >= psi(4 delta^2)$，且等号成立当且仅当 $-1\/(4 alpha) = -psi'(4 delta^2)$。]

可以证明，通过不需要知道描述未知解 $f^dagger$ 抽象光滑性的函数 $psi$ 的偏差原理 (5.6) 版本，也可得到同类误差界 [2]。这在实际中有优势，因为此类知识常不现实。

== 变分源条件的解释

=== 与稳定性估计的联系

变分源条件 (5.17) 与所谓稳定性估计密切相关。事实上若 (5.17) 对所有 $f^dagger in K subset X$ 成立，则所有 $f_1, f_2 in K$ 满足稳定性估计

#eqn("5.18k")[$ 1/4 norm(f_1 - f_2)^2 <= psi(norm(cal(F)(f_1) - cal(F)(f_2))^2), $]

#noind[函数 $psi$ 相同，因为 $plus.minus (norm(f_1)^2 - norm(f_2)^2)$ 之一非正。此类稳定性估计有大量文献（见 [1, 14]）。但稳定性估计是否也蕴含变分源条件尚不清楚，因为须克服两个困难：第一，项 $norm(f)^2 - norm(f^dagger)^2$ 可能为负；第二，须把估计从集合 $K$ 延拓到整个空间 $X$。]

=== 验证变分源条件的一般策略

一般而言，逆问题中重构方法误差随噪声水平趋于 0 的速率取决于两个因素：解 $f^dagger$ 的光滑性与 $cal(F)$ 的不适定程度。下面用有限维子空间族 $V_n subset X$ 或相应正交投影 $P_n: X -> V_n$ 描述二者。$f^dagger$ 的光滑性由最佳逼近 $P_n f^dagger$ 在 $V_n$ 中收敛到 $f^dagger$ 的速度衡量：

#eqn("5.19a")[$ norm((I - P_n) f^dagger)_X <= kappa_n, $]

#eqn("5.19b")[$ lim_(n -> oo) kappa_n = 0. $]

#noind[此类不等式称为 Bernstein 不等式，对许多类型子空间 $V_n$（多项式、三角多项式、样条或有限元空间）已有深入研究。下文以三角多项式情形说明。]

关于不适定程度，回忆有限维空间上任何线性映射都连续，因此限制到有限维空间 $V_n$ 的线性单射算子 $T$ 在 $T(V_n)$ 上有连续逆 $(T|V_n)^(-1)$；但这些算子的范数随 $n$ 增长，增长率可衡量不适定程度。非线性情形可看 Lipschitz 常数 $sigma_n$，使 $norm(P_n f^dagger - P_n f) <= sigma_n norm(cal(F)(P_n f^dagger) - cal(F)(P_n f))$。但要得到最优结果，需估计 $P_n f^dagger - P_n f$ 与 $f^dagger$ 的内积；此外右端须处理 $cal(F)(f^dagger) - cal(F)(f)$ 而非 $cal(F)(P_n f^dagger) - cal(F)(P_n f)$：

#eqn("5.19c")[$ chevron.l P_n f^dagger, f^dagger - f chevron.r <= sigma_n norm(cal(F)(f^dagger) - cal(F)(f))_Y. $]

#noind[增长率 $sigma_n$ 描述我们称为 $cal(F)$ 在 $f^dagger$ 处的局部不适定程度。]

*定理 5.5*　设 $X$、$Y$ 为 Hilbert 空间，假设存在投影算子列 $P_n: X -> X$ 与正数列 $(kappa_n)_(n in NN)$、$(sigma_n)_(n in NN)$，使 (5.19) 对所有 $n in NN$ 成立。则 $f^dagger$ 满足变分源条件 (5.17)，其凹、连续、递增函数为

#eqn("5.20")[$ psi(tau) := inf_(n in NN) {sigma_n sqrt(tau) + kappa_n^2}, $]

#noind[满足 $psi(0) = 0$。]

*证明*　直接计算可知变分源条件 (5.17) 等价于

#eqn("5.20b")[$ forall f in X: quad chevron.l f^dagger, f - f^dagger chevron.r <= 1/4 norm(f - f^dagger)^2 + psi(norm(cal(F)(f) - cal(F)(f^dagger))^2). $]

#noind[利用 (5.19a)、(5.19c) 与 Cauchy–Schwarz 不等式，对每个 $n in NN$ 得]

#eqn("5.20c")[$
  chevron.l f^dagger, f^dagger - f chevron.r = chevron.l P_n f^dagger, f^dagger - f chevron.r + chevron.l (I - P_n) f^dagger, f^dagger - f chevron.r \
  <= sigma_n norm(cal(F)(f^dagger) - cal(F)(f))_Y + kappa_n norm(f^dagger - f)_X \
  <= sigma_n norm(cal(F)(f^dagger) - cal(F)(f))_Y + kappa_n^2 + 1/4 norm(f^dagger - f)_X^2 <= sigma_n norm(cal(F)(f^dagger) - cal(F)(f))_Y + kappa_n^2 + 1/4 norm(f - f^dagger)^2.
$]

#noind[对右端关于 $n in NN$ 取下确界，得 (5.20)，$tau = norm(cal(F)(f^dagger) - cal(F)(f))_Y^2$。由于 $psi$ 定义为凹递增函数的下确界，它也递增且凹；又 (5.19b) 推出 $psi(0) = 0$。]

=== 例：数值微分

回忆三角单项式 $e_n(x) := e^(2 pi i n x)$ 构成 $L_diamond^2([0, 1])$ 的正交规范基 ${e_n : n in ZZ \\ {0}}$，即每个 $f in L_diamond^2([0, 1])$ 可表示为 $f(x) = sum_(n in ZZ \\ {0}) hat(f)(n) e_n(x)$，其中 $hat(f)(n) = integral_0^1 f(x) overline(e_n(x)) dif x$。又由正算子定义 (5.3) 得

#eqn("5.20d")[$ cal(F)(e_n) = 1/(2 pi i n) e_n, quad n in ZZ \\ {0}, $]

#noind[且 $f$ 的 $k$ 阶导数 Fourier 系数为 $hat(f^((k)))(n) = (2 pi i n)^k hat(f)(n)$。因此范数]

#eqn("5.20e")[$ norm(f)_(H^s) := (sum_(n in ZZ \\ {0}) (2 pi n)^(2 s) |hat(f)(n)|^2)^(1\/2) $]

#noind[（称为 $s >= 0$ 阶 Sobolev 范数）满足 $norm(f)_(H^k) = norm(f^((k)))_(L^2)$（$k in NN_0$），也能衡量 $f$ 的非整数光滑度。]

取 $P_n$ 为正交投影

#eqn("5.20f")[$ P_n f := sum_(0 < |m| <= n) hat(f)(m) e_m. $]

#noind[假设第 $k$ 阶分布导数属于 $L_diamond^2([0, 1])$，则]

#eqn("5.20g")[$ norm((I - P_n) f^dagger)_(L^2)^2 = sum_(|m| > n) |hat(f^dagger)(m)|^2 = sum_(|m| > n) (2 pi m)^(-2 s) |hat(f^dagger^((s)))(m)|^2 <= (2 pi n)^(-2 s) norm(f^dagger)_(H^s)^2, $]

#noind[表明 (5.19a) 与 (5.19b) 以 $kappa_n = (2 pi n)^(-k)$ 满足。此外，对 $s in (0, 1]$，]

#eqn("5.20h")[$
  chevron.l P_n f^dagger, f^dagger - f chevron.r = sum_(0 < |n| <= m) (-2 pi i n) hat(f^dagger)(n) dot (1/(2 pi i n)) (hat(f^dagger)(n) - hat(f)(n)) \
  <= (sum_(0 < |n| <= m) (2 pi n)^(2 s) |hat(f^dagger)(n)|^2)^(1\/2) norm(cal(F)(f^dagger) - cal(F)(f)) \
  <= (2 pi m)^(1 - s) norm(f^dagger)_(H^s) norm(cal(F)(f^dagger) - cal(F)(f)),
$]

#noind[故 (5.19c) 以 $sigma_n := (2 pi m)^(1 - s)$ 满足。选取使 (5.20) 下确界近似达到的参数 $m approx norm(f^dagger)_(H^s)^(1\/(1+s)) tau^(-1\/(2(1+s)))$，可见存在常数 $C > 0$，使变分源条件 (5.17) 以 $psi(t) = C norm(f^dagger)_(H^s)^(2\/(1+s)) t^(s\/(1+s))$ 成立；由定理 5.4 得误差界]

#eqn("5.21")[$ norm(hat(f)_alpha - f^dagger)_(L^2) = O(delta^(s/(s+1))). $]

#noind[可证明此速度在以下意义下最优：不存在重构方法 $cal(R)$ 使 $inf_(cal(R)) sup {norm(cal(R)(g^"obs") - f^dagger) : f^dagger in H^s, norm(cal(F)(f^dagger) - g^"obs") <= delta} = o(delta^(s\/(s+1)))$。]

=== 例：荧光显微术

对荧光显微术例子可类似处理。由于须用 $L^2$ 空间而非 $L_diamond^2$ 空间，Sobolev 范数定义为 $norm(f)_(H^s)^2 = sum_(n in ZZ) (1 + n^2)^s |hat(f)(n)|^2$。假设卷积核是 $a$ 阶平滑（$a > 0$），即 $norm(cal(F)(f))_(H^a) tilde norm(f)_(H^0)$，等价于存在常数 $0 < c < C$，使卷积核 $k$ 的傅里叶变换满足

#eqn("5.21b")[$ c (1 + |xi|^2)^(-a/2) <= |hat(k)(xi)| <= C (1 + |xi|^2)^(-a/2), $]

#noind[则可证明 $norm(f^dagger)_(H^s) < oo$（$s in (0, a]$）蕴含变分源条件 $psi(t) tilde t^(s\/(s+a))$，以及误差界]

#eqn("5.22")[$ norm(hat(f)_alpha - f^dagger)_(L^2) = O(delta^(s/(s+a))). $]

#noind[同样，该估计在上述意义下最优。]

=== 推广

给定 Hölder 源函数的变分源条件实际上在稍大集合上成立。典型情形中，若所研究样品标记密度在跳跃之外为常数（或光滑），则它满足相同变分源条件，$s = 1/2$，尽管 $f^dagger in H^s$ 当且仅当 $s < 1/2$。满足变分源条件的集合可用 Besov 空间 $B_(2, oo)^s$ 刻画，这些空间的有界子集也是 Hölder 型误差界 (5.21)、(5.22) 以一致常数成立的最大集合（见 [11]）。

若卷积核无限平滑（例如高斯核），则在 Sobolev 光滑假设下不能期待 Hölder 源函数的变分源条件；而得到前面引入的对数源函数 $psi_p^"log"$，它再次最优，导致 $delta ↘ 0$ 时非常缓慢衰减的误差估计 [11]。

注意速度 (5.21)、(5.22) 分别限于光滑指标 $s in (0, 1]$ 与 $s in (0, a]$。这种限于低阶速度是变分源条件的著名缺点。通过对对偶问题 (5.12) 施加变分源条件可获得高阶速度，这又可用定理 5.5 验证（见 [5, 18]）。稍作修改，定理 5.5 的策略可推广到 Banach 空间设定 [9, 21] 与非线性正算子 $cal(F)$，特别是逆散射问题中出现的算子 [10, 20]。

== 泊松数据的误差界

已在第 5.2.1 节简要讨论泊松逆问题的离散版本。此类问题出现在许多光子成像模式中，如荧光显微术、相干 X 射线成像、正电子发射层析，也包括电子显微术。下面简述此类问题的连续设定。

考虑正算子 $cal(F): X -> Y$，它把未知样品 $f^dagger in X$ 映射到由 $f^dagger$ 在测量流形 $M subset RR^d$ 上产生的光子密度 $g^dagger in Y = L^1(M)$。给定数据由泊松过程建模：

#eqn("5.22b")[$ G_t = sum_(k=1)^N delta_(x_k), $]

#noind[密度为 $t g^dagger$。这里 ${x_1, dots, x_N} subset M$ 表示探测光子位置，$t > 0$ 可解释为曝光时间。注意 $t tilde EE(N)$，即曝光时间正比于探测光子数。]

讨论误差界先需噪声水平概念。但该设定中的“噪声”是什么？数据 $G_t$ 不属于 $Y = L^1(M)$，且“噪声”不是加性的。不过由泊松过程性质，

#eqn("5.22c")[$ EE chevron.l 1/t G_t, h chevron.r = integral_M h g^dagger dif x, $]

#noind[且 $chevron.l 1/t G_t, h chevron.r$ 的方差正比于 $1\/t$。这提示 $1\/sqrt(t)$ 扮演噪声水平角色。更准确地说，可导出集中不等式]

#eqn("5.22d")[$ PP(d(1/t G_t, g^dagger) > r + C/sqrt(t)) <= exp(-c r), $]

#noind[其中距离函数 $d$ 由负 Besov 范数定义（类似结果见 [13, 22]）。]

作为重构方法，考虑 (5.8) 中广义 Tikhonov 正则化，$cal(S)_(G_t)$ 取对应泊松数据的负（准）对数似然。如第 5.2 节所述，有限维情形及该方法实现中这相当于取 Kullback–Leibler 距离作为数据保真项（有时在 KL 散度中引入小位移以“正则化”该项）。若假设 VSC (5.17) 中 $psi(norm(cal(F)(f^dagger) - cal(F)(f))^2)$ 用 $psi("KL"(cal(F)(f^dagger), cal(F)(f)))$ 替换，并取最优参数 $overline(alpha)$，则可证明以下期望误差估计：

#eqn("5.22e")[$ EE norm(hat(f)_(overline(alpha)) - f^dagger)_X = O(psi(1/sqrt(t))), quad t -> oo. $]

#refhead()
#refs-list(
  [1. Alessandrini, G.: Stable determination of conductivities by boundary measurements. Appl. Anal. *27*, 153–172 (1988)],
  [2. Anzengruber, S.W., Hofmann, B., Mathé, P.: Regularization properties of the sequential discrepancy principle for Tikhonov regularization in Banach spaces. Appl. Anal. *93*(7), 1382–1400 (2014)],
  [3. Chambolle, A., Pock, T.: A first-order primal-dual algorithm for convex problems with applications to imaging. J. Math. Imaging Vis. *40*(1), 120–145 (2011)],
  [4. Deuflhard, P., Engl, H.W., Scherzer, O.: A convergence analysis of iterative methods for the solution of nonlinear ill-posed problems under affinely invariant conditions. Inverse Probl. *14*(5), 1081–1106 (1998)],
  [5. Grasmair, M.: Variational inequalities and higher order convergence rates for Tikhonov regularisation on Banach spaces. J. Inverse Ill-Posed Probl. *21*(3), 379–394 (2013)],
  [6. Hanke, M.: A regularizing Levenberg-Marquardt scheme, with applications to inverse groundwater filtration problems. Inverse Probl. *13*, 79–95 (1997)],
  [7. Hanke, M., Neubauer, A., Scherzer, O.: A convergence analysis of the Landweber iteration for nonlinear ill-posed problems. Numer. Math. *72*, 21–37 (1995)],
  [8. Hofmann, B., Kaltenbacher, B., Pöschl, C., Scherzer, O.: A convergence rates result for Tikhonov regularization in Banach spaces with non-smooth operators. Inverse Probl. *23*(3), 987–1010 (2007)],
  [9. Hohage, T., Miller, P.: Optimal convergence rates for sparsity promoting wavelet-regularization in Besov spaces. Technical report (2018). arXiv:1810.06316],
  [10. Hohage, T., Weidling, F.: Verification of a variational source condition for acoustic inverse medium scattering problems. Inverse Probl. *31*(7), 075006 (2015)],
  [11. Hohage, T., Weidling, F.: Characterizations of variational source conditions, converse results, and maxisets of spectral regularization methods. SIAM J. Numer. Anal. *55*(2), 598–620 (2017)],
  [12. Hohage, T., Werner, F.: Iteratively regularized Newton-type methods for general data misfit functionals and applications to Poisson data. Numer. Math. *123*, 745–779 (2013)],
  [13. Hohage, T., Werner, F.: Inverse problems with poisson data: statistical regularization theory, applications and algorithms. Inverse Probl. *32*(9), 093001 (2016)],
  [14. Isaev, M.I., Novikov, R.G.: Effectivized Hölder-logarithmic stability estimates for the Gel’fand inverse problem. Inverse Probl. *30*(9), 095006 (2014)],
  [15. Kaltenbacher, B., Neubauer, A., Scherzer, O.: Iterative Regularization Methods for Nonlinear ill-posed Problems. Radon Series on Computational and Applied Mathematics. de Gruyter, Berlin (2008)],
  [16. Lassas, M., Siltanen, S.: Can one use total variation prior for edge-preserving bayesian inversion? Inverse Probl. *20*(5), 1537–1563 (2004)],
  [17. Rockafellar, R.T.: Convex Analysis. Princeton University Press (2015)],
  [18. Sprung, B., Hohage, T.: Higher order convergence rates for Bregman iterated variational regularization of inverse problems. Numer. Math. *141*, 215–252 (2019)],
  [19. Ulbrich, M.: Semismooth Newton Methods For Variational Inequalities And Constrained Optimization Problems In Function Spaces. MOS-SIAM Series on Optimization, vol. 11. SIAM, Philadelphia, PA (2011)],
  [20. Weidling, F., Hohage, T.: Variational source conditions and stability estimates for inverse electromagnetic medium scattering problems. Inverse Probl. Imaging *11*(1), 203–220 (2017)],
  [21. Weidling, F., Sprung, B., Hohage, T.: Optimal convergence rates for Tikhonov regularization in Besov spaces. Technical report (2018). arXiv:1803.11019],
  [22. Werner, F., Hohage, T.: Convergence rates in expectation for Tikhonov-type regularization of inverse problems with Poisson data. Inverse Probl. *28*(10), 104004 (2012)],
)
]
