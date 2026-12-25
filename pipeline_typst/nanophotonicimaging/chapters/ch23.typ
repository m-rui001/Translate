#import "../template.typ": *
#chapter(23, "相位恢复迭代算法的收敛性分析")[
#chap-author[D. Russell Luke、Anna-Lena Martins]
#chap-affil[德国格廷根大学数值与应用数学研究所，Lotzestr. 16-18,37083 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 本章把相位恢复问题作为不相容非凸可行性问题综述其分析。我们把 Luke、Tam 和 Thao 于 2018 年发展的迭代映射收敛框架应用于不相容非凸相位恢复问题，并建立该问题常用投影方法的收敛性质(含速率)。虽然主要目的是说明收敛结果及其基本概念，也展示理论分析如何与实验室数据实际数值计算一致。
]
#text(size: 9pt)[数学主题分类：65K10 · 49K40 · 49M05 · 65K05 · 90C26 · 49M20 · 49J53]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[23.1 引言]]
我们强调近期理论进展，它们为众所周知的相位恢复算法定量收敛分析打开了大门。如第6章所示，相位恢复问题自然且容易表征为可行性问题，噪声和模型失配等问题不影响问题表述的抽象正则性。Bauschke 等[1]和 Marchesini[2]在不动点迭代背景下综述相位恢复算法时也观察到这一点，尽管那些工作中理论只提供理解最成功算法的凸启发。非凸可行性理论的缓慢进展最终在 Luke 等[3]工作中为理解大多数标准相位恢复算法提供坚实基础。

该方法是不动点理论的，基于 Luke 等[3]引入的框架。给定某(集值)映射 $T: E arrow.r E$，其中 $E$ 是有限维欧氏空间，算法被研究为仅通过不动点迭代 $x_(k+1) in T x_k$($forall k in NN$)生成序列 $(x_k)_(k in NN)$，且 $x_k -> x^*$，其中 $x^* = T x^*$。我们在第6章介绍的几种更流行迭代相位恢复算法上展示[3]收敛框架。分析基于两个主要性质。第一是定义不动点迭代的映射正则性；第二涉及映射不动点稳定性。第一性质由逐点几乎平均性概念覆盖，它推广(强)非扩张等正则性概念。早在 1960 年代 Opial[4]就证明由具有非空不动点集的平均自映射定义的迭代序列收敛到不动点。因此平均性推广在更一般不动点映射收敛中起中心作用不足为奇。在可行性问题即寻找集合交集中一点的情形，不动点映射的逐点几乎平均性继承自集合正则性。

另一个分析中心概念涉及不动点稳定性。这由 Dontchev 和 Rockafellar[5]以及 Ioffe[6,7]提出的度量次正则性概念刻画。映射在不动点处的度量次正则性保证迭代收敛速率定量估计。这与误差界存在性、弱锐极小等提供定量收敛分析路径的等价概念密切相关。

第23.2节回顾相位恢复问题。第23.3节及其小节介绍基本符号和概念。随后第23.4节给出收敛工具包，描述我们所用收敛框架。该理论工具包在两种最流行相位恢复算法上的使用得到演示。第23.8节以数值评述结束本章。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[23.2 相位恢复作为可行性问题]]
第2章和第6章综述的相位恢复问题涉及从物体平面某处下游平面(像平面)在某酉映射下振幅测量重建物体平面复值场。我们使用前章已引入的相位恢复符号。详细描述见第6.1.1节。测量由集合表示
#eqn("23.1")[$ M_j := {u in CC^n | norm((F u)_i) = sqrt(I_(j,i)), (i = 1, 2, dots, n)} quad (j = 1, 2, dots, m). $]
#noind[仅从酉变换测量模恢复相位不可能唯一求解。通常非唯一性与不适定性相关，但对可行性问题，存在性才是困难来源。实际问题中测量误差和模型失配深刻影响可行性模型，但原因并非人们所想。单个测量集合的几何在噪声或模型失配下不变。问题是测量彼此不相容。换言之，没有解满足测量和其它模型要求(如实对象的非负性)。从所给信息得到的解只是实际信号的近似。数学上这些特征转化为不相容可行性问题，即可行性模型中集合交集为空。许多工作研究不相容性(例如[8–11])，但多数只考虑凸集。不幸相位恢复问题涉及集合大多非凸且交集为空。[3]作者提供即使该情形也能处理的方案。下面各节专门介绍其工作并呈现最重要概念。]

为避免恢复相位歧义，常用模型先验信息。常见例子包括信号支撑、实值性、非负性、稀疏性或振幅信息：
#eqn("23.2")[$ S := {y in CC^n | y_i = 0 forall i in.not I}, quad S_r := {y in RR^n | y_i = 0 forall i in.not I}, $]
$ S_+ := {y in RR_+^n | y_i = 0 forall i in.not I}, quad A := {y in CC^n | |y_k| = a_k, 1 <= k <= n}, quad A_s := {y in RR^n | norm(x)_0 <= s} $
#noind[对指标集 $I subset {1, 2, dots, n}$、$a in RR_+^n$ 和 $s in {1, 2, dots, n}$，其中 $RR_+^n = {x in RR^n | x_i >= 0, 1 <= i <= n}$。下面聚焦(非负)支撑约束。]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[23.3 符号与基本概念]]
全章设定为有限维实欧氏空间 $E$，带内积 $chevron.l dot, dot chevron.r$ 和诱导范数 $norm(dot)$。开单位球记作 $B$，而 $S$ 表示 $E$ 中单位球面。半径 $delta$、中心 $x$ 的开球记作 $B_delta (x)$。分析的迭代算法可由映射 $T: E arrow.r E$ 表示，其中 $arrow.r$ 表示 $T$ 是点-集映射。$NN$ 表示自然数。$T$ 值域中点 $y$ 处逆映射 $T^(-1)$ 定义为所有满足 $y in T(x)$ 的点 $x$ 集合。

#text(size: 10.8pt, weight: "bold")[23.3.1 投影]
本节遵循第6章引入的定义。提醒：点 $x$ 到集合 $Omega subset E$ 距离定义为 $"dist"(x, Omega) := inf_(y in Omega) {norm(y - x)}$。相应到集合 $Omega$ 的投影为 $P_Omega: E arrow.r E$, $x arrow.r {y in Omega | "dist"(x, Omega) = norm(y - x)}$。$P_Omega x$ 的单个元素称投影。类似投影，到集合 $Omega$ 的反射定义为 $R_Omega: E arrow.r E$, $x arrow.r 2 P_C x - x$，这也是集合。$R_Omega$ 中单个元素称反射。

集合正则性影响相应集合投影性质。最好性质由凸集产生。凸集 $Omega$ 定义为包含任意两点 $x, y in Omega$ 间线段的集合。凸集投影不仅单值，还可用变分不等式刻画(例如[12, Theorem 3.14])。如第23.3.2节所见，这里考虑算法都由投影和反射组成。这导致分析第23.2节引入集合的投影。到测量集 $M_j$(定义于(23.1))的投影已在第6.1.2节讨论。到支撑约束集的投影甚至更简单。以下陈述取自[1, Example 3.14]。

#text(weight: "bold")[引理 23.1(到支撑约束的投影)] 设 $y in CC^n$,$I subset {1, 2, dots, n}$。则
#eqn("23.3")[$ P_S y = z, quad z_j = cases(y_j & "若" j in I, 0 & "否则") quad (1 <= i <= n), $]
#eqn("23.4")[$ P_(S_+) y = z, quad z_j = cases(max("Re"(y_j), 0) & "若" j in I, 0 & "否则") quad (1 <= i <= n). $]
#noind[到其它约束集的投影可见例如[13]或[14]稀疏约束，或[1, Example 3.14]振幅约束或实值稀疏约束。除振幅和稀疏约束外，其它提及约束集都闭且凸。约束集正则性类型稍后在注23.5.1讨论。]

与投影密切相关的另一概念是法锥。
#text(weight: "bold")[定义 23.2(法锥)] 设 $Omega subset.eq E$。定义包含 $Omega$ 的锥为 $"cone"(Omega) := RR_+ dot Omega := {kappa s | kappa in RR_+, s in Omega}$。设 $Omega subset.eq E$ 且 $x in Omega$。
(i) $Omega$ 在 $x$ 处近端法锥定义为 $N_Omega^"prox"(x) = "cone"(P_Omega^(-1) x - x)$。等价地，若存在 $sigma >= 0$ 使
$ chevron.l x^*, y - x chevron.r <= sigma norm(y - x)^2 quad (forall y in Omega), $
#noind[则 $x^* in N_Omega^"prox"(x)$。
(ii) $Omega$ 在 $x$ 处极限(近端)法锥定义为 $N_Omega (x) = "Lim sup"_(z -> x) N_Omega^"prox"(z)$，其中上限按 Painlevé-Kuratowski 外极限意义取(更多细节见例如[15, Chap.4])。]

当 $x in.not Omega$ 时，由定义 $x$ 处所有法锥为空。若集合 $Omega$ 凸，所给法锥定义一致(例如[16])。

#text(size: 10.8pt, weight: "bold")[23.3.2 算法]
在可行性问题背景下，突出的一类迭代算法是投影算法。其中最突出且可能最易计算的为第6.2.1节引入的循环投影方法。给定有限闭集 $Omega_1, Omega_2, dots, Omega_m subset.eq E$ 和一点，它通过连续投影到各集合生成下一迭代。仅两个集合时算法退化为交替投影方法。第6.2.3节把误差下降算法视为应用于测量和支撑约束的交替投影方法。该联系首先由 Levi 和 Stark[17]建立。再次仅考虑两个集合，第6.1.2节介绍著名 Douglas-Rachford 算法及其松弛版本，即 Luke[10]引入的松弛平均交替反射算法。对一个幅度约束和支撑约束，Douglas-Rachford 给出 Fienup 混合输入输出方法(HIO)[18]。HIO 与 Douglas-Rachford 的联系已由 Bauschke 等[1]观察到。这三种算法是我们这里关注的。不过强调下面分析也可应用于其它投影方法。

我们的综述远非完整。其它值得提及方法包括第5章和第6章讨论的若干算法。熟悉物理文献的读者也会想到混合投影反射算法[19]、差分映射[20]、溶剂翻转算法[21]和 Fienup 基本输入输出算法(BIO)。事实上 BIO 无非 Dykstra 算法，见[1]。像 BIO 算法一样，多数已知相位恢复方法适合[22]给出的简洁方案。

#text(size: 10.8pt, weight: "bold")[23.3.3 映射的不动点与正则性]
我们用 $"Fix" T$ 表示映射 $T$ 不动点集，即 $x in "Fix" T$ 当且仅当 $x in T x$。集值映射连续性概念发展完善，遵循单值函数连续性的熟悉模式。一个关键性质是非扩张性，无非是 Lipschitz 常数 1。即给定两点，映射 $T$ 下像间距离不大于初始点间距离。比非扩张稍强概念是平均性。对集值映射，需更细区分连续性类型，例如逐点或一致。以下定义捕捉位于相位恢复算法数值分析核心的集值映射关键连续性和正则性类型。

#text(weight: "bold")[定义 23.3(几乎非扩张/平均映射)] 设 $D subset.eq E$,$T: D arrow.r E$。
(i) 称 $T$ 在 $D$ 上 $y in D$ 处逐点几乎非扩张，若存在常数 $epsilon in [0, 1)$ 使
#eqn("23.5")[$ norm(x^+ - y^+) <= sqrt(1 + epsilon) norm(x - y) quad (forall y^+ in T y)(forall x^+ in T x)(forall x in D). $]
#noind[若(23.5)以 $epsilon = 0$ 成立，则称 $T$ 在 $D$ 上 $y$ 处逐点非扩张。若 $T$ 在 $y$ 的某邻域上每点(相同违反常数 $epsilon$)逐点(几乎)非扩张，则称 $T$ 在 $D$ 上 $y$ 处(几乎)非扩张(违反 $epsilon$)。若 $T$ 对每个 $y in D$(相同违反常数 $epsilon$)逐点(几乎)非扩张，则称 $T$ 在 $D$ 上逐点(几乎)非扩张(违反 $epsilon$)。若 $D$ 开且 $T$ 在 $D$ 上逐点(几乎)非扩张，则它在 $D$ 上(几乎)非扩张。
(ii) 若存在平均常数 $alpha in (0, 1)$ 和违反常数 $epsilon in [0, 1)$，使由 $T = (1 - alpha) "Id" + alpha tilde(T)$ 定义的映射 $tilde(T)$ 在 $D$ 上 $y$ 处逐点几乎非扩张且违反 $epsilon slash alpha$，则称 $T$ 在 $D$ 上 $y$ 处逐点几乎平均。类似，若 $tilde(T)$ 在 $D$ 上($y$ 处)(几乎)非扩张(违反 $epsilon$)，则称 $T$ 在 $D$ 上($y$ 处)(几乎)平均(平均常数 $alpha$ 和违反 $alpha epsilon$)。若 $alpha = 1/2$，则称 $T$ 在 $D$ 上($y$ 处)(几乎)强非扩张(违反 $epsilon$)。]

由上述定义容易看出，若集值映射在某点非扩张，则那里单值。这是我们分析框架关键性质，但不应与不动点唯一性混淆：多值算子可在其不动点处单值而不具有唯一不动点。
#text(weight: "bold")[命题 23.4(单值性，[3]中命题 2.2)] 设 $T: E arrow.r E$ 在 $D subset E$ 上 $x in D$ 处逐点几乎平均且违反 $epsilon >= 0$。则 $T$ 在 $x$ 处单值。特别，若 $x in "Fix" T$，则 $T x = {x}$。
平均映射不像非扩张映射有那样好演算，但下一命题表明某种平均性在加法和复合下保持。

#text(weight: "bold")[命题 23.5(复合，[3]中命题 2.4)] 设 $T_j: E arrow.r E$($j = 1, 2, dots, m$)在 $U_j$ 上所有 $y_j in S_j subset.eq E$ 处逐点几乎平均，违反 $epsilon_j$、平均常数 $alpha_j in (0, 1)$，其中 $U_j supset S_j$($j=1,2,dots,m$)。
(i) 若 $U := U_1 = U_2 = dots = U_m$ 且 $S := S_1 = S_2 = dots = S_m$，则加权映射 $T := sum_(j=1)^m w_j T_j$，权重 $w_j in [0,1]$, $sum_(j=1)^m w_j = 1$，在 $U$ 上所有 $y in S$ 处逐点几乎平均，违反 $epsilon = sum_(j=1)^m w_j epsilon_j$，平均常数 $alpha = max_(j=1,2,dots,m) alpha_j$。
(ii) 若对 $j = 2, 3, dots, m$,$T_j U_j subset.eq U_(j-1)$ 且 $T_j S_j subset.eq S_(j-1)$，则复合映射 $T := T_1 compose T_2 compose dots compose T_m$ 在 $U_m$ 上所有 $y in S_m$ 处逐点几乎平均，违反至多 $epsilon = product_(j=1)^m (1 + epsilon_j) - 1$，平均常数至少 $alpha = m/(m - 1 + 1/(max_(j=1,2,dots,m){alpha_j}))$。
#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[23.4 收敛工具包]]
把算法表征为具有某正则性性质的自映射后，本节展示这些性质如何共同保证算法迭代收敛到不动点。不动点不必是可行性问题解(事实上对相位恢复不存在解)，但一般是能计算另一个具有物理意义点(如局部最佳近似点)的点。

事实证明收敛本身由第23.3.3节引入正则性性质提供。基本收敛思想追溯到 Opial[4]。它说单值映射 $T$ 的平均性和不动点集非空蕴含迭代序列 $(T^k x_0)_(k in NN)$ 对任意 $x_0 in E$ 收敛到 $"Fix" T$ 中一点。此后我们将看到 $T$ 平均性和非空不动点集足以获得收敛。如预期，映射可能难以全局满足这些性质。然而非凸问题情形常常如此。因此寻找包含局部性质的陈述。我们这里是定义23.3引入的逐点几乎平均性。

但迭代过程仅收敛还不够：最终必须停止迭代，而不知道收敛速率就无法估计给定迭代距解多远。定量收敛分析由第二个本质性质实现：度量(次)正则性。该概念已被许多作者研究(例如[5–7,15,23,24])。为定义度量正则性需要规范函数。函数 $mu: [0, infinity) arrow.r [0, infinity)$ 是规范函数，若它连续严格递增且 $mu(0)=0$、$lim_(t -> infinity) mu(t) = infinity$。以下定义取自[3, Definition 2.5]。

#text(weight: "bold")[定义 23.6(集合上的度量正则性)] 设 $Phi: E arrow.r Y$,$U subset.eq E$,$V subset.eq Y$。称映射 $Phi$ 在 $U times V$ 上相对于 $Lambda subset.eq E$ 以规范 $mu$ 度量正则，若
#eqn("23.6")[$ "dist"(x, Phi^(-1)(y) ∩ Lambda) <= mu("dist"(y, Phi(x))) $]
#noind[对所有 $x in U ∩ Lambda$ 和 $y in V$ 且 $0 < mu("dist"(y, Phi(x)))$ 成立。当集合 $V$ 为单点 $V = {overline(y)}$，则称 $Phi$ 在 $U$ 上对 $overline(y)$ 相对于 $Lambda subset.eq E$ 以规范 $mu$ 度量次正则。
当 $mu$ 是线性函数(即 $mu(t) = kappa t$, $forall t in [0, infinity)$)，说"常数 $kappa$"而非"规范 $mu(t) = kappa t$"。当 $Lambda = E$，去掉"相对于"。当 $mu$ 线性，(23.6)成立的最小常数 $kappa$ 称度量正则性模。]

该定义可能抽象，但存在直接蕴含度量正则性的性质或允许证明度量正则性的重述。其中之一是多面体性(见[3, Proposition 2.6])。映射 $T: E arrow.r E$ 称多面体，若其图是有限多个可表示为有限闭半空间和/或超平面交的集合的并[5]。

汇集迄今建立概念，我们给出以下收敛结果，它追溯到 Luke 等[3, Theorem 2.2]，后来由 Luke 等在[25]细化到收敛到特定点。

#text(weight: "bold")[定理 23.4.1(带度量正则性的基本收敛模板)] 设 $T: Lambda arrow.r Lambda$ 对 $Lambda subset E$,$Phi := T - "Id"$，并设 $S subset "ri" Lambda$ 闭且非空，且 $T S subset.eq "Fix" T ∩ S$。对非负实数 $delta$，记 $(S + delta B) ∩ Lambda$ 为 $S_delta$。假设对所有足够小 $overline(delta) > 0$，存在 $gamma in (0, 1)$、非负标量 $epsilon_i$ 和以 1 为上界的正常数 $alpha$，使
(i) $T$ 在 $S_(gamma_i overline(delta))$ 上所有 $y in S$ 处逐点几乎平均，平均常数 $alpha$，违反 $epsilon$；且
(ii) 对 $R_i := S_(gamma_i overline(delta)) \\ ("Fix" T ∩ S + gamma_(i+1) overline(delta) B)$,
#eqn("23.7")[$ "dist"(x, S) <= "dist"(x, Phi^(-1)(overline(y)) ∩ Lambda) quad (forall x in R_i, overline(y) in Phi(P_S x) \\ Phi(x)), $]
#noind[且 $Phi$ 在 $R_i times Phi(P_S(R_i))$ 上相对于 $Lambda$ 以规范 $mu_i$ 度量正则，其中 $mu_i$ 满足]
$ sup_(x in R_i, overline(y) in Phi(P_S(R_i)), overline(y) in.not Phi(x)) (mu_i("dist"(overline(y), Phi(x))))/( "dist"(overline(y), Phi(x))) <= kappa_i < (1 - alpha_i)/(epsilon_i alpha_i). $
#noind[则对任意足够接近 $S$ 的 $x_0 in Lambda$，迭代 $x_(j+1) in T x_j$ 满足 $"dist"(x_j, "Fix" T ∩ S) -> 0$ 且]
#eqn("23.8")[$ "dist"(x_(j+1), "Fix" T ∩ S) <= c "dist"(x_j, S) quad (forall x_j in R_i), $]
#noind[其中 $c_i := sqrt(1 + epsilon - ((1 - alpha)/(kappa_i^2 alpha))) < 1$。
特别，若对所有足够大 $i$,$kappa_i <= overline(kappa) < sqrt((1 - alpha)/(alpha epsilon))$，则收敛最终至少 R-线性，速率至多 $overline(c) := sqrt(1 + overline(epsilon) - ((1 - alpha)/(overline(kappa)^2 alpha)))$ 到 $"Fix" T ∩ S$ 中某点。若 $S ∩ Lambda$ 单点，则(iii)冗余且收敛 Q-线性。
在 Opial 原始陈述和定理23.4.1中，平均性都是迭代算法收敛的本质性质。定理23.4.1假设(ii)用于量化收敛。]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[23.5 集合及其族正则性]]
本节把集合正则性与这些集合投影正则性联系，后者影响映射 $T$ 正则性。处理非凸集时有大量集合正则性定义。Kruger 等[26]近期综述对非凸集不同类别分类以强调依赖和差异。统一多个正则性概念，我们建议使用[26]引入、[27]细化的 $epsilon$ 集正则性概念。

#text(weight: "bold")[定义 23.7($epsilon$ 集正则性)] 设 $Omega subset E$ 非空且 $x in Omega$。若 $Omega$ 在 $x$ 局部闭且存在 $epsilon > 0$ 及 $x$ 邻域 $U$，使对 $(y, v) in "gph"(N_Omega)$,
#eqn("23.9")[$ chevron.l v - (x - x^+), x^+ - y chevron.r <= epsilon norm(v - (x - x^+)) norm(x^+ - y) quad (forall x in Lambda ∩ U)(x^+ in P_Omega x), $]
#noind[则称 $Omega$ 在 $x$ 处相对于 $Lambda$ 对 $(y, v) in "gph"(N_Omega)$ 是 $epsilon$-次正则。若对每个 $epsilon > 0$ 存在(依赖 $epsilon$ 的)邻域使(23.9)成立，则称 $Omega$ 在 $x$ 处相对于 $Lambda$ 对 $(y, v) in "gph"(N_Omega)$ 次正则。若 $Lambda = {x}$，去掉"相对于"。
在相位恢复问题中，一种也被 $epsilon$-次正则覆盖的非凸性是近端正则性。]
#text(weight: "bold")[定义 23.8(近端正则集)] 闭集 $Omega$ 在 $x in Omega$ 近端正则，若对 $v in N_Omega (x)$ 存在 $epsilon, delta > 0$ 使
$ epsilon/2 norm(x - c)^2 >= chevron.l v, x - c chevron.r quad (forall x, c in Omega ∩ B_delta (x))(forall v in N_Omega (c) ∩ B_delta (v)). $
#noind[该定义追溯到 Federer[28]，他称该性质为正 reach 集合。这里定义取自[29, Proposition 1.2]。作者在[29]证明他们在 $x in C$ 近端正则性的定义等价于几个陈述。最突出的可能是投影在 $x$ 附近局部单值[29, Theorem 1.3]。Kruger 等[26, Proposition 4(vi)]证明近端正则蕴含 $epsilon$-次正则。如下注所示，相位恢复问题涉及的所有约束集实际上都近端正则。]

#text(weight: "bold")[注 23.5.1(相位恢复约束集是近端正则的)] 对引入算法收敛分析非常重要的一点是(23.1)定义测量集的 $epsilon$-次正则性。由[3, Example 3.1.b]，圆在其任意点 $x$ 对集合法锥图中所有 $(x, v)$ 次正则。如前述，$epsilon$-次正则覆盖广泛集合正则性概念。这里研究测量集实际上被证明半代数[30, Proposition 3.5]且近端正则[29, Theorem 1.3]和(6.11)。

相位恢复问题涉及的其它集合是(23.2)引入或前述定性约束。除振幅约束和稀疏约束外，所有这些集合凸，因而由[3, Proposition 3.1 (vii)]次正则。幸运的是，振幅约束在其它坐标固定时描述逐坐标圆，像测量约束一样。因此振幅约束也 $epsilon$-次正则(且半代数和近端正则)。稀疏约束 $A_s$ 在所有满足 $norm(x)_0 = s$ 的点 $x$ 近端正则(类似[14, Proposition 4.4]证明)。

由[12, Proposition 4.8]，闭凸集投影平均常数 $alpha = 1/2$。允许集合具有更一般正则性，此处近端正则性，也产生投影正则性。

#text(weight: "bold")[命题 23.9(近端正则集上的投影和反射)] 设 $Omega subset E$ 非空闭，$U$ 是 $x in C$ 邻域，$Lambda subset Omega ∩ U$。若 $Omega$ 在 $x$ 在邻域 $U$ 上近端正则常数 $epsilon$，则：
(i) 设 $epsilon in [0,1)$。投影 $P_Omega$ 在 $U$ 上每个 $y in Lambda$ 处逐点几乎强非扩张，违反 $epsilon_2 := 2 epsilon + 2 epsilon^2$。即每个 $y in Lambda$,
$ norm(x - y)^2 + norm(x' - x)^2 <= (1 + epsilon_2) norm(x' - y')^2 quad (forall x' in U)(forall x in P_Omega x'). $
#noind[(ii) 反射 $R_Omega$ 在 $U$ 上每个 $y in Lambda$ 处逐点几乎非扩张，违反 $epsilon_3 := 4 epsilon + 4 epsilon^2$；即所有 $y in Lambda$,]
$ norm(x - y) <= sqrt(1 + epsilon_3) norm(x' - y) quad (forall x' in U)(forall x in P_Omega x'). $
#noind[证明 由[26, Proposition 4(vi)],$Omega$ 在 $x$ 近端正则蕴含集合 $Omega$ 在 $x$ 对所有 $(c, v) in "gph" N_Omega$ 是 $epsilon$-次正则，其中 $c in U$。结果随后由[3, Theorem 3.1]得出。
注意命题23.9是[3, Theorem 3.1]特例，作者允许集合对某些法向量 $epsilon$-次正则。由命题23.5，平均映射复合和凸组合再次平均。结合命题23.9可知投影复合平均。因此第23.3.2节算法逐点几乎平均，如第23.7节所见。]

单个集合正则性蕴含映射 $T$ 几乎平均性，而度量正则性依赖整个集合族 ${Omega_1, Omega_2, dots, Omega_m}$ 正则性。集合族正则性思想追溯到 Kruger、Luke 和 Thao[26, Theorem 3]，但分析只覆盖相容可行性问题即集合交集非空。由[3, Definition 3.2]提出的推广次横截性概念也包括不相容情形。

#text(weight: "bold")[定义 23.10(集合的次横截族)] 设 ${Omega_1, dots, Omega_m}$ 是 $E$ 的非空闭子集族，定义 $Upsilon: E^m arrow.r E^m$ 为 $Upsilon(x) := P_Omega (Pi x) - Pi x$，其中 $Omega := Omega_1 times Omega_2 times dots times Omega_m$，投影 $P_Omega$ 关于 $E^m$ 上欧氏范数，$Pi: x = (x_1, x_2, dots, x_m) arrow.r (x_2, x_3, dots, x_m, x_1)$ 是乘积空间 $E^m$ 上置换映射($x_j in E$,$j=1,2,dots,m$)。设 $x = (x_1, x_2, dots, x_m) in E^m$,$y in Upsilon(x)$。称集合族在 $x$ 相对于 $Lambda subset.eq E^m$ 对 $y$ 以规范 $mu$ 次横截，若 $Upsilon$ 在 $x$ 对 $y$ 在 $x$ 某邻域 $U$ 上度量次正则(在 $U times {y}$ 上度量正则)且相对于 $Lambda$ 以规范 $mu$。如定义23.6，当 $mu(t)=kappa t$, $forall t in [0,infinity)$，说"常数 $kappa$"而非"规范 $mu(t)=kappa t$"。当 $Lambda = E$，去掉"相对于"。
[3, Proposition 3.3]中 Luke 等证明，对相容可行性问题，集合族次横截性等价于别处所称集合族线性正则性[31]。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[23.6 循环投影分析]]
引入收敛主要工具后，本节专门明确演示如何应用该框架。特别展示 Luke 等[3]对循环投影映射收敛分析的主要步骤。

如算法6.2.1引入，对 $E$ 的有限闭子集族 ${Omega_1, Omega_2, dots, Omega_m}$($m >= 2$)的循环投影方法由映射定义
#eqn("23.10")[$ P_0 := P_(Omega_1) P_(Omega_2) dots P_(Omega_m) P_(Omega_1), $]
#noind[为符号简便记作 $P_0$。对初始点 $u_0$，算法生成序列 $(u_k)_(k in NN)$ 使 $u_(k+1) in P_0 u_k$。为分析 $P_0$，方便引入辅助集。记 $Omega$ 为集合 $Omega_j$ 在 $E^m$ 上乘积，$Omega := Omega_1 times Omega_2 times dots times Omega_m$。设 $u in "Fix" P_0$，固定 $overline(zeta) in Z(u)$，其中]
#eqn("23.11")[$ Z(u) := {zeta := z - Pi z | z in W_0 subset E^m, z_1 = u}, $]
#eqn("23.12")[$ W_0 := {x in E^m | x_m in P_(Omega_m) x_1, x_j in P_(Omega_j) x_(j+1), j = 1, 2, dots, m - 1}. $]
#noind[注意 $sum_(j=1)^m overline(zeta)_j = 0$。$W_0$ 的元素都是循环投影方法循环，其中 $x$ 每个坐标对应 $P_0$ 内部迭代。因此 $x in W_0$ 第一坐标 $x_1$ 是 $P_0$ 不动点。向量 $zeta in Z(u)$ 称差向量。其坐标项提供循环映射 $P_0$ 内部迭代间间隙信息。]

为监测内部迭代，考虑提升到乘积空间 $E^m$ 的循环投影算法。即生成序列 $(x_k)_(k in NN)$ 使 $x_(k+1) in T_(overline(zeta)) x_k$，其中
#eqn("23.13")[$ T_(overline(zeta)): E^m arrow.r E^m, quad x arrow.r {(x_1^+, x_1^+ - overline(zeta)_1, dots, x_1^+ - sum_(j=1)^(m-1) overline(zeta)_j) | x_1^+ in P_0 x_1} $]
#noind[对 $overline(zeta) in Z(u)$，其中 $u in "Fix" P_0$。这样 $T_(overline(zeta))$ 第一项属于循环投影映射 $P_0$。而 $T_(overline(zeta)) x$ 其它项指示 $x_1^+$ 距由 $overline(zeta)$ 指定循环多近或多远。为隔离循环，限制注意于 $E^m$ 相关子集：]
#eqn("23.14")[$ W(overline(zeta)) := {x in E^m | x - Pi x = overline(zeta)}, $]
#eqn("23.15")[$ L := "满足" T_(overline(zeta)): L arrow.r L "的仿射子空间", $]
#eqn("23.16")[$ Lambda := L ∩ W(overline(zeta)). $]
#noind[集合 $W(overline(zeta))$ 包含所有项间具有特定距离 $overline(zeta)_i$ 的点。特别 $W(overline(zeta))$ 包含 $T_(overline(zeta))$ 所有不动点。仿射子空间 $L$ 用于把分析限制到包含 $T_(overline(zeta))$ 迭代 $x_k$ 的仿射子空间。]

为应用收敛框架定理23.4.1，需采取两大步骤。首先证明映射平均。由于循环投影映射顾名思义是投影复合，由第23.5节概念不难证明平均性。其次需证明度量次正则性。为此陈述联系度量次正则性与集合族次横截性的辅助结果(见[3, Proposition 3.4])。

#text(weight: "bold")[命题 23.11(循环投影的度量次正则性)] 设 $u in "Fix" P_0$,$overline(zeta) in Z(u)$, $x = (x_1, x_2, dots, x_m) in W_0$ 满足 $overline(zeta) = x - Pi x$ 且 $x_1 = u$。对包含 $x$ 的仿射子空间 $L$，设 $T_(overline(zeta)): L arrow.r L$，定义 $Phi_(overline(zeta)) := T_(overline(zeta)) - "Id"$ 和 $Upsilon := (P_Omega - "Id") compose Pi$。假设：
(i) 集合族 ${Omega_1, Omega_2, dots, Omega_m}$ 在 $x$ 相对于 $Lambda := L ∩ W(overline(zeta))$ 对 $overline(zeta)$ 以常数 $kappa$ 和 $x$ 邻域 $U$ 次横截；
(ii) 存在正常数 $sigma$ 使
$ "dist"(overline(zeta), Upsilon(x)) <= sigma "dist"(0, Phi_(overline(zeta))(x)), quad (forall x in Lambda ∩ U "且" x_1 in Omega_1). $
#noind[则 $Phi$ 在 $U$ 上对 0 相对于 $Lambda$ 以常数 $overline(kappa) = kappa sigma$ 度量次正则(在 $U times {0}$ 上度量正则)。
命题23.11表明次横截性加额外假设(ii)足以推出定理23.4.1所需 $Phi_(overline(zeta)) := T_(overline(zeta)) - "Id"$ 度量次正则性。利用该联系和第23.5节几乎平均性发展，可陈述以下由定理23.4.1蕴含的收敛结果。]

#text(weight: "bold")[定理 23.6.1(循环投影收敛)] 设 $S_0 subset "Fix" P_0 != emptyset$,$Z := ∪_(u in S_0) Z(u)$。定义
#eqn("23.17")[$ S_j := ∪_(zeta in Z) (S_0 - sum_(i=1)^(j-1) zeta_i) quad (j = 1, 2, dots, m). $]
#noind[设 $U := U_1 times U_2 times dots times U_m$ 是 $S := S_1 times S_2 times dots times S_m$ 邻域，并假设对每个 $j = 1, 2, dots, m$,]
#eqn("23.18")[$ P_(Omega_j)(u - sum_(i=1)^j zeta_i) subset.eq S_0 - sum_(i=1)^(j-1) quad (forall u in S_0, forall zeta in Z), $]
#eqn("23.19")[$ P_(Omega_j) U_(j+1) subset.eq U_j quad (U_(m+1) := U_1). $]
#noind[对固定 $overline(zeta) in Z$ 和 $x in S$ 且 $overline(zeta) = x - Pi x$，由(23.13)定义的 $T_(overline(zeta))$ 生成序列 $(x_k)_(k in NN)$ 使 $x_(k+1) in T_(overline(zeta)) x_k$，初始点 $x_0 in W(overline(zeta)) ∩ U$($W(overline(zeta))$ 由(23.14)定义)，且 $x_0^1 in Omega_1 ∩ U_1$。假设对 $Lambda := L ∩ "aff"(∪_(zeta in Z) W(zeta)) supset S$，使 $T_zeta: Lambda arrow.r Lambda$ 对所有 $zeta in Z$ 且仿射子空间 $L supset "aff"(x_k)_(k in NN)$，以下成立：
(i) $Omega_j$ 对所有 $tilde(x)_j in S_j$ 在邻域 $U_j$ 上以常数 $epsilon_j in (0,1)$ 近端正则，$j=1,2,dots,m$;
(ii) 对每个 $tilde(x) = (tilde(x)_1,dots,tilde(x)_m) in S$，集合族 ${Omega_1,Omega_2,dots,Omega_m}$ 在 $tilde(x)$ 对 $tilde(zeta) := tilde(x) - Pi tilde(x)$ 相对于 $Lambda$ 以常数 $kappa$ 在邻域 $U$ 次横截；
(iii) 对 $Upsilon_(overline(zeta)) := T_(overline(zeta)) - "Id"$ 和 $Upsilon := (P_Omega - "Id") compose Pi$，存在正常数 $sigma$ 使对所有 $overline(zeta) in Z$,$"dist"(tilde(zeta), Upsilon(x)) <= sigma "dist"(0, Phi_(overline(zeta))(x))$ 只要 $x in Lambda ∩ U$ 且 $x_1 in Omega_1$;
(iv) 对所有 $x in U ∩ Lambda$，所有 $tilde(zeta) in Z$, $"dist"(x, S) <= "dist"(x, Phi^(-1)_(overline(zeta))(0) ∩ Lambda)$。
则由 $x_0 in W(overline(zeta)) ∩ U$ 且 $x_0^1 in Omega_1 ∩ U_1$ 初始化的序列 $(x_k)_(k in NN)$ 满足]
$ "dist"(x_(k+1), "Fix" T_(overline(zeta)) ∩ S) <= c "dist"(x_k, S) $
#noind[只要 $x_k in U$，其中 $c := sqrt(1 + epsilon - ((1 - alpha)/(alpha overline(kappa)^2)))$, $epsilon := product_(j=1)^m (1 + tilde(epsilon)_j) - 1$, $tilde(epsilon)_j := (4 epsilon_j)/(1 + epsilon_j)(1 - epsilon_j)^2$, $alpha := m/(m+1)$, $overline(kappa) := kappa sigma$。若再加 $overline(kappa) < sqrt((1 - alpha)/(epsilon alpha))$，则 $"dist"(x_k, "Fix" T_(overline(zeta)) ∩ S) -> 0$，从而 $"dist"(x_k^1, "Fix" P_0 ∩ S_1) -> 0$ 至少线性，速率 $c < 1$。
证明 这是[3, Theorem 3.2]集合近端正则时的特例。]
#text(weight: "bold")[注 23.6.2] 定理23.6.1乍看相当长且技术性，但各部分容易解析。方程(23.17)–(23.19)强制迭代停留在特定邻域。这可借助(i)应用命题23.9推出 $P_0$ 及 $T_(overline(zeta))$ 逐点几乎平均性。假设(ii)(iii)随后由命题23.11给出 $Phi_(overline(zeta)) = T_(overline(zeta)) - "Id"$ 度量次正则性。这里乘积空间构造发挥作用。在 $E^m$ 上工作，我们能用次横截性证明 $Phi_(overline(zeta))$ 度量次正则性。值得一提，迄今尚不能证明直接关联 $P_0$ 的映射度量次正则性。加入定理23.6.1假设(iv)后，最终可应用定理23.4.1推出 $T_(overline(zeta))$ 以给定常数收敛。此时 $T_(overline(zeta)}$ 定义至关重要。由于 $T_(overline(zeta))$ 下生成序列 $x_k$ 第一迭代无非应用循环投影方法 $P_0$, $x_k$ 收敛蕴含 $x_k^1$ 即循环投影生成序列收敛。在[25]中 Luke 等讨论交替投影 R-线性收敛对次横截性的必要性。)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[23.7 应用于相位恢复算法]]
第23.6节已看到如何把定理23.4.1应用于循环投影方法。本节专门分析第23.3.2节引入的其它著名算法。第23.6节分析侧重展示在集合可行性背景下如何满足定理23.4.1假设。本节旨在提供用于解相位恢复问题的基于投影算法收敛的广泛直觉。这也解释为何下面陈述以卡通方式呈现。陈述只包括产生局部收敛的最重要部分，而不包括如何构造或何种速率。尽管如此，可遵循第23.6节方法验证。

#text(weight: "bold")[推论 23.12(误差下降算法收敛)] 设 $"Fix" P_S P_(M_1) != emptyset$。如第6.2.3节讨论的集合 $S$ 和 $M_1$ 上交替投影即误差下降算法局部线性收敛到点 $tilde(x) in "Fix" P_S P_(M_1)$，只要映射 $Phi = P_S P_(M_1) - "Id"$ 在其零点局部度量次正则。
证明 遵循 Luke 等[32, Sect.3.2.2]，把 $CC$ 表示为 $RR^2$，把相位恢复问题重述为逐项值在 $RR^2$ 的可行性问题。然后应用定理23.4.1，用注23.5.1。
#text(weight: "bold")[注 23.7.1] 与定理23.6.1相反，引理23.12直接要求度量次正则性。等价地，可要求集合族 ${S, M_1}$ 次横截性加定理23.6.1额外假设(iii)。这里问题是迄今不清楚这两个假设何时何地满足。示例和数值模拟表明许多情形成立。然而某些情形至少一个假设违反(例如[33])。此外，允许某些规范下度量次正则性有时比限制在线性设定更好描绘现实。一个例子是交替投影应用于球面 $S$ 和 $x = (0, -1)$ 处切 $S$ 直线。该情形算法不线性收敛到 $x$，尽管依初始点收敛(例如[3])。该问题不仅对收敛类型有趣，也涉及算法实际数值实现。虽然实际应用中集合在零测集相切，但超过某数值精度后，相切交与速率常数在 1 的 15 位以内线性收敛区别相当学术。不相容可行性集合间相对较大间隙事实上对算法数值性能有利。)

#text(weight: "bold")[定理 23.7.2(Fienup HIO 方法收敛)] 设 $beta_n = 1$ 对所有 $n$，且 $"Fix"(1/2 (R_S R_(M_1) + "Id")) != emptyset$。由(6.9)定义即(6.15)定义在集合 $S$ 和 $M_1$ 上的 Douglas-Rachford 的 HIO 算法局部线性收敛到点 $tilde(x) in "Fix"(1/2 (R_S R_(M_1) + "Id"))$，只要映射 $Phi = 1/2 (R_S R_(M_1) + "Id") - "Id"$ 在其零点局部度量次正则。
证明 因对所有 $n$,$beta_n=1$ 的 Fienup HIO 可等同于 Douglas-Rachford 方法，结果由[3, Theorem 3.4]得出。
即使有无限探测器，噪声测量也使相位恢复问题几乎总不相容。容易证明[8, Theorem 3.13]，此情形 $"Fix"(1/2(R_S R_(M_1) + "Id")) = emptyset$，因此 $Phi$ 无零点。 consequently,Fienup HIO 算法不能收敛。为避免，可用 Douglas-Rachford 松弛版本，即第6.1.2节引入适应不相容可行性的松弛平均交替反射方法(RAAR)。

#text(weight: "bold")[定理 23.7.3(RAAR 收敛)] 设 $x in "Fix" T_"RAAR"$, $T_"RAAR"$ 定义于(6.22)。应用于相位恢复问题的松弛平均交替反射局部线性收敛到点 $tilde(x) in "Fix" T_"RAAR"$，只要映射 $Phi = lambda/2 (R_S R_(M_1) + "Id") + (1 - lambda) P_(M_1) - "Id"$ 在其零点局部度量次正则。
松弛平均交替反射算法收敛分析详细证明见本章作者[33]。那里使用一般可行性问题集合族次横截性联系所论算法度量次正则性。分析不使用近端正则性作为产生几乎平均性质的期望集合正则性类型，而使用远距离超正则性。这把集合正则性概念扩展到对不在集合中点的效应。其定义与 $epsilon$-次正则一致，从而联系[3]分析。

#text(weight: "bold")[注 23.7.4] 在[33]我们不仅给出松弛平均交替反射方法收敛陈述，还给出基础映射不动点集描述。对远距离超正则集，不动点若存在，要么是两集合交集中点，要么若集合交集空则关联其间局部间隙。该结果与[11]一致，Luke 研究一个集合凸另一个近端正则情形。与原始 Douglas-Rachford 算法相反，松弛版本主要优势是固定点存在不依赖可行性问题是否相容。把该观察与这里收敛分析联系，实践中 Douglas-Rachford/HIO 比松弛版本不稳定得多。

遵循上述思想，不难证明多数投影方法应用于相位恢复问题时是逐点几乎平均映射。然而度量次正则性在某些重要情形仍是开放问题。因此局部收敛容易验证，但难量化。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[23.8 结语]]
计算时(见注23.7.1)，方法是否收敛乃至确定速率依赖数值精度。但不相容性也影响数值性能。与此密切相关，我们强调所综述分析另一个特征：有时较少信息可导致算法更好性能。为演示，我们分析格廷根大学 X 射线物理研究所本科生记录的数据集。它是有模型约束的 $sqrt(I_(j,i))$,$j=1,2,dots,m$ 如(23.1)中 $m=1$ 且 $n$ 图像维数，加额外支撑约束的光学衍射图像。完整数据集维数 $n = 1392 times 1040$，裁剪数据集 $n = 1282$。图23.1和23.2所示图通过分别对数据集应用交替投影算法即误差下降产生。

结果表明，完整数据集交替投影(图23.2)显示比有限数据集图像(图23.1)更差收敛行为。不仅算法达到某精度需更多迭代($9.8485 times 10^4$ 而非 666)，而且迭代到达合适邻域时线性收敛速率更差。值得注意的是两种问题情形都观察到间隙。完整数据集版本中间隙比有限数据集版本小。我们猜测该行为与度量次正则性性质或集合可行性背景下次横截性密切相关。人拥有信息越多越好，约束集越接近相交。但这也可包括集合横截相交情形。此类情形交替投影方法不必局部线性收敛，而可显示次线性收敛行为(例如[3, Remark 3.2])。此处要点是应用数值算法时更多信息不必产生更好图像。这对算法是好消息也是坏消息。好消息是可用较小问题尺寸从隐式正则化获益。坏消息是这表明这些方法一种维数依赖：维数越高，线性收敛速率常数越差。这不令人惊讶，并指向需要导致算法性能(即正则性)维数无关的模型。这里讨论侧重理论分析而非比较所述算法，但把读者指向 Luke 等[22]研究，作者对相位恢复算法一阶近端方法作全面综述。

#figfile("23.1", [交替投影应用于数据集"tasse"的完整数据(蓝)和裁剪数据(橙)。a 迭代到第 900 次变化。b 到第 50 次间隙距离], width: 88%)
#figfile("23.2", [完整数据集"tasse"迭代变化], width: 78%)

#refhead()
#refs-list(
 [1. Bauschke, H.H., Combettes, P.L., Luke, D.R.: Phase retrieval, error reduction algorithm, and Fienup variants: a view from convex optimization. J. Opt. Soc. Am. A *19*(7), 1334–1345 (2002)],
 [2. Marchesini, S.: A unified evaluation of iterative projection algorithms for phase retrieval. Rev. Sci. Instrum. *78*(1), 011301 (2007)],
 [3. Luke, D.R., Thao, N.H., Tam, M.K.: Quantitative convergence analysis of iterated expansive, set-valued mappings. Math. Oper. Res. *43*(4), 1143–1176 (2018). https://doi.org/10.1287/moor.2017.0898],
 [4. Opial, Z.: Weak convergence of the sequence of successive approximations for nonexpansive mappings. Bull. Am. Math. Soc. *73*(4), 591–597 (1967)],
 [5. Dontchev, A.L., Rockafellar, R.T.: Implicit Functions and Solution Mappings, 2nd edn. Springer, Dordrecht (2014)],
 [6. Ioffe, A.D.: Regularity on a fixed set. SIAM J. Optim. *21*(4), 1345–1370 (2011)],
 [7. Ioffe, A.D.: Nonlinear regularity models. Math. Program. *139*(1–2), 223–242 (2013)],
 [8. Bauschke, H.H., Combettes, P.L., Luke, D.R.: Finding best approximation pairs relative to two closed convex sets in Hilbert spaces. J. Approx. Theory *127*(2), 178–192 (2004)],
 [9. Borwein, J.M., Tam, M.K.: The cyclic Douglas-Rachford method for inconsistent feasibility problems. J. Nonlinear Convex Anal. *16*, 537–584 (2015)],
 [10. Luke, D.R.: Relaxed averaged alternating reflections for diffraction imaging. Inverse Probl. *21*(1), 37 (2005)],
 [11. Luke, D.R.: Finding best approximation pairs relative to a convex and prox-regular set in a Hilbert space. SIAM J. Optim. *19*(2), 714–739 (2008)],
 [12. Bauschke, H.H., Combettes, P.L.: Convex Analysis and Monotone Operator Theory in Hilbert Spaces. CMS Books in Mathematics/Ouvrages de Mathématiques de la SMC. Springer, New York (2011)],
 [13. Hesse, R., Luke, D.R., Neumann, P.: Alternating projections and Douglas-Rachford for sparse affine feasibility. IEEE Trans. Signal Process. *62*(18), 4868–4881 (2014)],
 [14. Tam, M.K.: Regularity properties of non-negative sparsity sets. J. Math. Anal. Appl. *447*(2), 758–777 (2017)],
 [15. Rockafellar, R., Wets, R.: Variational Analysis. Springer, Berlin (1998)],
 [16. Mordukhovich, B.S.: Variational Analysis and Applications. Springer Monographs in Mathematics. Springer International Publishing (2018). https://books.google.de/books?id=6DxnDwAAQBAJ],
 [17. Levi, A., Stark, H.: Image restoration by the method of generalized projections with application to restoration from magnitude. JOSA A *1*(9), 932–943 (1984)],
 [18. Fienup, J.R.: Phase retrieval algorithms: a comparison. Appl. Opt. *21*(15), 2758–2769 (1982)],
 [19. Bauschke, H.H., Combettes, P.L., Luke, D.R.: Hybrid projection-reflection method for phase retrieval. J. Opt. Soc. Am. A *20*(6), 1025–1034 (2003)],
 [20. Elser, V.: Phase retrieval by iterated projections. JOSA A *20*(1), 40–55 (2003)],
 [21. Abrahams, J.P., Leslie, A.G.W.: Methods used in the structure determination of bovine mitochondrial F1 ATPase. Acta Crystallogr. Sect. D: Biol. Crystallogr. *52*(1), 30–42 (1996)],
 [22. Luke, D.R., Sabach, S., Teboulle, M.: Optimization on spheres: models and proximal algorithms with computational performance comparisons. SIAM J. Math. Data Sci. *1*(3), 408–445 (2019)],
 [23. Aze, D.: A unified theory for metric regularity of multifunctions. J. Convex Anal. *13*(2), 225 (2006)],
 [24. Penot, J.P.: Metric regularity, openness and Lipschitzian behavior of multifunctions. Nonlinear Anal.: Theory Methods Appl. *13*(6), 629–643 (1989)],
 [25. Luke, D.R., Teboulle, M., Thao, N.H.: Necessary conditions for linear convergence of iterated expansive, set-valued mappings. Math. Program. *180*, 1–31 (2020). https://doi.org/10.1007/s10107-018-1343-8],
 [26. Kruger, A.Y., Luke, D.R., Thao, N.H.: Set regularities and feasibility problems. Math. Program. *168*(1–2), 279–311 (2018)],
 [27. Daniilidis, A., Luke, D.R., Tam, M.K.: Characterizations of super-regularity and its variants. In: Splitting Algorithms. Modern Operator Theory and Applications. Springer (2019). https://arxiv.org/abs/1808.04978],
 [28. Federer, H.: Curvature measures. Trans. Am. Math. Soc. *93*(3), 418–491 (1959)],
 [29. Poliquin, R.A., Rockafellar, R., Thibault, L.: Local differentiability of distance functions. Trans. Am. Math. Soc. *352*(11), 5231–5249 (2000)],
 [30. Hesse, R., Luke, D.R., Sabach, S., Tam, M.K.: Proximal heterogeneous block implicit-explicit method and application to blind ptychographic diffraction imaging. SIAM J. Imaging Sci. *8*(1), 426–457 (2015)],
 [31. Bauschke, H.H., Borwein, J.M.: On projection algorithms for solving convex feasibility problems. SIAM Rev. *38*(3), 367–426 (1996)],
 [32. Luke, D.R., Burke, J.V., Lyon, R.G.: Optical wavefront reconstruction: theory and numerical methods. SIAM Rev. *44*(2), 169 (2002)],
 [33. Luke, D.R., Martins, A.L.: Convergence analysis of the relaxed Douglas-Rachford algorithm. SIAM J. Optim. (to appear). https://arxiv.org/abs/1811.11590],
)
]
