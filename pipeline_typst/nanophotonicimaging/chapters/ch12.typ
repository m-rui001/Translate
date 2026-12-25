#import "../template.typ": *
#chapter(12, "统计图像反卷积与去噪的高效定量数值方法")[
#chap-author[D. Russell Luke、C. Charitha、Ron Shefi、Yura Malitsky]
#chap-affil[德国格廷根大学数值与应用数学研究所，37083 Göttingen，德国；印度印多尔理工学院，印度；德国格廷根大学数值与应用数学研究所]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 我们综述光学成像实验统计多分辨率估计的高效数值方法的发展。原则上这涉及约束线性反卷积和去噪，因此此类问题可表述为凸约束甚至无约束优化。我们处理两个主要挑战：第一是量化迭代算法到解的收敛性(而非到最优值)；第二是在不牺牲收敛量化的前提下为这些大规模问题发展高效方法。我们综述这些挑战的最新技术。
]
#text(size: 9pt)[2010 数学主题分类：主类 49J52 · 49M20 · 90C26 · 次类 15A29 · 47H09 · 65K05 · 65K10 · 94A08.]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[12.1 引言]]
在本章中我们综述解决科学图像处理两个主要挑战的进展。第一是量化图像处理迭代算法到潜在变分问题的解(而非最优值)的收敛性。第二是在不牺牲收敛量化的前提下为这些大规模问题发展高效方法。

这里综述的技术在[1–3]中研究过。我们只介绍这些研究的主要结果，以后见之明为背景。

科学图像通常用完成配准、去噪和去模糊等若干任务的软件处理。处理中隐含的是正在纠正某些系统误差以使图像更接近真值。这一假设对去噪和去模糊更复杂。它们通常通过滤波或求解某些变分问题(如最小化图像方差)完成。对于需要快速处理的应用，如音频和视频通信，这足够。但如第1、7和9章所述 STED 和 RESOLFT 等纳米尺度光子成像模式的近期发展，已把图像去噪和反卷积的关注点从定性模型转向定量模型。

定量图像处理方法是第11章的主题，其中讨论统计多尺度估计(见第11.3节)。这里恢复的图像带有统计陈述，说明处理后图像在某种统计意义上离真值多远。估计量几乎完全是变分的，即可刻画为优化问题的解。重要的是强调优化问题的值没有意义。这与经济学和运筹学中许多常规应用形成鲜明对比，在那里最优解的值与利润或成本相关，因而是主要关注。

关注最优解而非最优值对模型表述结构和求解算法提出很高要求。除非数值方法能说明计算迭代离潜在变分问题的解多远，否则迭代的科学意义就丧失了。

求解具有多分辨率统计估计准则的成像问题的主导计算方法基于迭代近端算子。一阶迭代近端方法的大多数分析仅限于函数值收敛率陈述(如果讨论速率的话)(例如见[4–7])。一阶方法在最坏情形下收敛缓慢。保证迭代线性收敛的常见假设是强凸性，但这远非必要，特别是 Huber 函数(12.35)不满足。 [8]证明度量次正则性是局部线性收敛的必要条件。Aspelmeier、Charitha 和 Luke[1]证明，应用于具有分段线性二次目标函数(例如 Huber 函数)和线性不等式约束的优化问题的流行交替方向乘子算法(ADMM)，在孤立临界点处一般满足度量次正则性；因此无需更多工作即可期望该算法迭代线性收敛。更近期，[3]证明 PAPC 算法(算法 2)的一种修正的原始迭代对任何二次可支撑目标函数(例如 Huber 函数)都 R-线性收敛。没有度量次正则性的常规结果就函数值获得 $O(1/k)$ 收敛率。在定性图像处理或机器学习设置中此类结果可接受，但在统计图像处理设置中这些陈述不含任何科学内容。本章我们介绍高效迭代一阶方法，给出迭代到最优解距离的定量保证的一些希望。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[12.2 问题表述]]
我们把范围限制在实向量空间 $RR^n$，范数由内积生成。以点 $y in RR^n$ 为中心的闭单位球记为 $B(y)$。$RR^n$ 中正卦限(负卦限)记为 $RR_+^n$($RR_-^n$)。扩展实值函数 $phi: RR^n -> overline(RR) equiv (-infinity, +infinity]$ 的定义域为 $"dom"(phi) equiv {z in RR^n : phi(z) < +infinity}$。$phi$ 的 Fenchel 共轭记为 $phi^*$，定义为 $phi^*(u) equiv sup_(z in RR^n){⟨ z, u ⟩ - phi(z)}$。对称 $n times n$ 正(半)定矩阵集合记为 $bold(S)_(+++)^n$($bold(S)_+^n$)。记号 $A succ 0$($A succ.eq 0$)表示正(半)定矩阵 $A$。对任何 $z in RR^n$ 和 $A in bold(S)_+^n$，记半范数 $norm(z)_A^2 := ⟨ z, A z ⟩$。算子范数定义为 $norm(A) = max_(u in RR^n){norm(A u): norm(u) = 1}$，当 $A$ 对称时等于 $A$ 的谱半径。若 $A != 0$,$sigma_min(A)$ 表示其最小非零奇异值。对收敛到 $z^*$ 的序列 ${z^k}_(k in NN)$，若存在 $c in (0, 1)$ 使对所有 $k$ 有 $norm(z^(k+1) - z^*)/norm(z^k - z^*) <= c$，则称收敛 Q-线性；若存在序列 $eta_k$ 使 $norm(z^k - z^*) <= eta_k$ 且 $eta_k -> 0$ Q-线性，则收敛 R-线性[9，第9章]。

我们把讨论限制在适当(处处不等于 $-infinity$ 且在某点有限)、下半连续(lsc)、扩展值(可取 $+infinity$)函数。事实上我们把讨论限制在凸函数，但凸性不是支配定量收敛估计的核心性质。函数 $phi$ 的次微分记为 $partial phi$，指所有可写为邻近点 Fréchet 次梯度序列极限的次梯度的集合；向量 $v$ 是 $phi$ 在 $y$ 的(Fréchet)次梯度，记 $v in partial phi(y)$，若
#eqn("12.1")[$ lim inf_(x -> y, x != y) (phi(x) - phi(y) - ⟨ v, x - y ⟩) / norm(x - y) >= 0. $]
#noind[我们感兴趣的函数在其定义域上次微分正则，即函数的 epigraph 在有限点处 Clarke 正则[10，定义 7.25]。就我们的目的，只需注意对在点 $y$ 次微分正则的函数 $phi$，次微分非空且所有次梯度都是 Fréchet 次梯度，即 $partial phi(y) = hat(partial) phi(y) != emptyset$。凸函数特别是其定义域上次微分正则，且次微分有特别简单的表示：所有满足]
#eqn("12.2")[$ phi(x) - phi(y) - ⟨ v, x - y ⟩ >= 0 quad forall x $]
#noind[的向量 $v$ 的集合。]

映射 $Phi: RR^n => RR^n$ 称为 $beta$-逆强单调[10，推论 12.55]，若对所有 $x, x' in RR^n$
$ ⟨ v - v', x - x' ⟩ >= beta norm(v - v')^2, quad "只要" v in Phi(x), v' in Phi(x'). $
#noind[如果映射 $Phi$ 的图像是 $RR^n times RR^n$ 中有限多个多面凸集的并，则称 $Phi$ 是多面(或分段多面[10])的[11]。多面映射由分段线性二次函数的次微分生成(见命题 12.9)。]

*定义 12.1(分段线性二次(plq)函数)* 函数 $f: RR^n -> [-infinity, +infinity]$ 称为分段线性二次的，若 $"dom" f$ 可表示为有限多个多面集的并，相对于每个多面集，$f(x)$ 由形如 $1/2 ⟨ x, A x ⟩ + ⟨ a, x ⟩ + alpha$ 的表达式给出，其中标量 $alpha in RR$、向量 $a in RR^n$、对称矩阵 $A in RR^(n times n)$。

与 plq 函数密切相关的是二次可支撑函数。

*定义 12.2(逐点二次可支撑(pqs))* 适当扩展值函数 $phi: RR^n -> RR union {+infinity}$ 称为在 $y$ 逐点二次可支撑，若它在 $y$ 次微分正则且存在 $y$ 的邻域 $V$ 和常数 $mu > 0$ 使
#eqn("12.4")[$ (forall v in partial phi(y)) quad phi(x) >= phi(y) + ⟨ v, x - y ⟩ + mu/2 norm(x - y)^2, quad forall x in V. $]
#noind[若对 $y$ 的每个有界邻域 $V$，存在常数 $mu > 0$ 使(12.4)成立，则称 $phi$ 在 $y$ 在有界集上逐点二次可支撑。若(12.4)在所有邻域 $V$ 上以同一常数 $mu > 0$ 成立，则称 $phi$ 在 $y$ 一致逐点二次可支撑。]

关于逐点二次可支撑性、强制性、强单调性和强凸性间关系的更多内容见[3]。

$Phi$ 的预解式记为 $J_Phi equiv ("Id" + Phi)^(-1)$，其中 $"Id"$ 表示恒等映射，逆定义为
#eqn("12.5")[$ Phi^(-1)(y) equiv {x in RR^n | y in Phi(x)}. $]
#noind[相应反射算子定义为 $R_(eta Phi) equiv 2 J_(eta Phi) - "Id"$。预解式更普遍的例子之一是近端映射。对适当、lsc 且凸函数 $phi: RR^n -> (-infinity, infinity]$ 和任何 $u in RR^n$、$Q in bold(S)_(+++)^n$，与 $phi$ 相关的关于加权欧几里得范数的近端映射唯一地定义为：]
$ "prox"_(Q, phi)(u) = arg min_z {phi(z) + 1/2 norm(z - u)_Q^2 : z in RR^n}. $
#noind[当 $Q = c^(-1) "Id", c > 0$ 时，我们简单使用记号 $"prox"_(c, phi)(u)$。我们还回忆基本 Moreau 近端恒等式[12]，即对任何 $z in RR^n$]
#eqn("12.6")[$ z = "prox"_(Q, phi)(z) + Q "prox"_(Q^(-1), phi^*)(Q^(-1)(z)), $]
#noind[其中 $Q^(-1)$ 是 $Q in bold(S)_(+++)^n$ 的逆。]

集合值映射的连续性概念在过去 40 年已充分发展。读者参见专著[10,11,13]的基础结果。我们将依赖的集合值映射关键性质是度量次正则性，可理解为相对于特定点的逆映射类 Lipschitz 连续性的性质。它比度量正则性弱，例如对 $n times m$ 矩阵，度量正则性等价于满射。我们的定义遵循[11，练习 3H.4]给出的该性质刻画。

*定义 12.3(度量次正则性)* 映射 $Phi: RR^n => RR^m$ 称为在 $x$ 对 $y$ 相对于 $W subset RR^n$ 度量次正则，若 $(x, y) in "gph" Phi$ 且存在常数 $c > 0$ 和 $x$ 的邻域 $cal(O)$ 使
#eqn("12.7")[$ "dist"(x, Phi^(-1)(y) inter W) <= c "dist"(y, Phi(x)) quad forall x in cal(O) inter W. $]
#noind[常数 $c$ 衡量包含 $y in Phi(x)$ 在扰动下的稳定性。]

度量次正则性自动成立的一个重要情形是多面映射。

*命题 12.4(多面性蕴含度量次正则性)* 令 $W subset V$ 是仿射子空间，$T: W => W$。若 $T$ 多面且 $"Fix" T inter W$ 是孤立点 ${x}$，则 $T - "Id": W => (W - x)$ 在 $x$ 对 0 相对于 $W$ 度量次正则。

*证明* 多面性和孤立不动点实际上蕴含强度量次正则性。见[11，命题 3I.1和3I.2]。

与度量正则性相关的概念是弱锐解。这将用于误差界的发展(定理 12.6)。

*定义 12.5(弱锐极小[14])* 对非空闭凸集 $Omega$，解集 $"argmin"{f(x) | x in Omega}$ 是弱锐的，若对 $p = inf_Omega f$，存在正数 $alpha$(锐度常数)使
$ f(x) >= p + alpha "dist"(x, S_f) quad forall x in Omega. $
#noind[类似地，解集 $S_f$ 是 $nu > 0$ 阶弱锐的，若存在正数 $alpha$(锐度常数)使对每个 $x in Omega$,]
$ f(x) >= p + alpha "dist"(x, S_f)^nu quad forall x in Omega. $

#text(size: 10.8pt, weight: "bold")[12.2.1 抽象问题]
我们感兴趣的通用问题是
#eqn("P0")[$ min_(x in RR^n) f(x) quad "受约束于" quad g_i(A_i x) <= 0 quad (i = 1, dots, M) quad (P_0) $]
#noind[以下关于问题数据的全局假设贯穿全文：]

*假设 1*
(i) 问题 $(P_0)$ 的最优解集，记 $cal(S)^*$，非空。
(ii) 函数 $f: RR^n -> RR$ 适当、lsc、凸且强制，且对 $i = 1, dots, M$，函数 $g_i: RR^(m_i) -> (-infinity, +infinity]$ 适当、lsc 且凸；
(iii) 映射 $A_i: RR^n -> RR^(m_i), i = 1, dots, M$($m_i <= n$)线性且满秩，即 $sigma_min^2(A_i) = lambda_min(A_i A_i^T) > 0$。

假设(i)意味着 $(P_0)$ 最优值有限。假设(ii)意味着约束结构凸。假设(iii)意味着映射 $A: RR^n -> RR^m$ 线性且满秩，其中
$ A equiv [A_0^T, A_1^T, dots, A_M^T]^T in RR^(m times n) $
#noind[因此 $A x = y$，其中 $y = (y_1, dots, y_M) in RR^m$,$m = sum_(i=1)^M m_i$。统计多分辨率估计的挑战在于约束结构维数 $m$ 远大于未知量维数 $n$，并相对于未知量数超线性增长。]

上述约束优化问题常通过引入强制约束的(非光滑)惩罚项表述为看起来无约束的问题：
#eqn("P")[$ min_(x in RR^n) f(x) + g(A x) quad (P) $]
#noind[其中]
#eqn("12.8")[$ g: RR^m -> RR equiv rho theta $]
#noind[$rho$ 为正标量，且]
#eqn("12.9")[$ theta: RR^m -> [0, +infinity] "适当、lsc 且凸，满足" theta(y) = 0 <==> y in C $]
#noind[其中]
#eqn("12.10")[$ C equiv {y = (y_1, y_2, dots, y_M) | y in "range" A "且" g_i(y_i) <= 0, i = 1, 2, dots, M}. $]
#noind[对函数 $theta$ 的要求使该惩罚项与精确惩罚[15]一致，即对足够大的参数 $rho$，约束被精确满足。]

以下假设用于保证 $(P_0)$ 的解与 $(P)$ 的解间精确对应。

*假设 2*
(i) 集合 $S_infinity equiv "argmin"{theta(A x) | x in RR^n}$ 非空且为 $nu >= 1$ 阶弱锐(定义 12.5)。
(ii) 对每个 $alpha in RR$，下水平集 $"lev"_(<= alpha) f$ 有界且 $inf_(x in RR^n) f > -infinity$。

*命题 12.6* 假设假设 2 成立。则由(12.8)定义 $g$ 的 $(P)$ 的解集有界，且对所有足够大的 $rho$,$(P_0)$ 和 $(P)$ 的解重合。

*证明* 这是[1，定理 3.4]的提炼。

在 $(P_0)$ 和 $(P)$ 中，函数 $f$ 通常光滑，但并非近端友好。应用中它最常见是光滑正则项或保真项。对于第12.3节综述的 ADMM/DR 方法，不需光滑性。

假设函数 $g_i(i = 1, 2, dots, M)$ 近端友好，且它们具有使 $g$ 也近端友好的某种结构。例如若约束可分，则函数
#eqn("12.11")[$ g(A x) equiv rho sum_(i=1)^M g_i(A_i x) $]
#noind[以及函数]
#eqn("12.12")[$ g(A x) equiv rho max{g_1(A_1 x), g_2(A_2 x), dots, g_M(A_M x), 0} $]
#noind[也是近端友好的。函数 $g_i compose A_i$ 可以是正则化函数(如全变差)或硬不等式约束。例如硬不等式约束通过在 $(P_0)$ 中用 $g_i$ 的指示函数建模：$g_i(A_i x) = iota_(gamma_i B)(A_i x - b_i)$，其中对子集 $Omega subset RR^n$,]
$ iota_Omega(x) equiv cases(0 & x in Omega, +infinity & "其它"). $

#text(size: 10.8pt, weight: "bold")[12.2.2 鞍点与对偶表述]
鞍点表述通过把 $(P)$ 中函数 $g$ 视为函数 $g^*$ 在 Fenchel 共轭下的像导出，即 $g(x) = (g^*)^*$。将其显式写入 $(P)$ 得到
#eqn("S")[$ min_(x in RR^n) [max_(y in RR^m) f(x) + ⟨ A x, y ⟩ - g^*(y)]. quad (S) $]
#noind[鞍点表述中的双函数为]
#eqn("12.13")[$ L(x, y) := f(x) + ⟨ A x, y ⟩ - g^*(y). $]
#noind[与扩展问题]
$ min_((x, y) in RR^n times RR^m) f(x) + g(y) quad "受约束于" quad A x = y. quad (P_L) $
#noind[的拉格朗日量对比。拉格朗日量为]
#eqn("12.14")[$ L(x, y, z) = f(x) + g(y) + ⟨ z, A x - y ⟩, $]
#noind[而 $(P_L)$ 的增广拉格朗日量 $overline(L)$ 为]
#eqn("12.15")[$ overline(L)(x, y, z) = f(x) + g(y) + ⟨ z, A x - y ⟩ + eta/2 norm(A x - y)^2, $]
#noind[其中 $z in RR^m$,$eta > 0$ 为固定惩罚参数。]

假设 1(i)保证映射 $L(dot, dot)$ 有鞍点，即存在 $(hat(x), hat(y)) in RR^n times RR^m$ 使
$ L(hat(x), y) <= L(hat(x), hat(y)) <= L(x, hat(y)) quad forall x in RR^n, y in RR^m. $
#noind[鞍点存在对应诱导优化问题的零对偶间隙]
$ p(x) = sup_y {L(x, y): y in RR^m}, quad q(y) = inf_x {L(x, y): x in RR^n}. $
#noind[由弱对偶有 $inf_(x in RR^n) p(x) >= sup_(y in RR^m) q(y)$。]

这可视为 $(P)$ 的部分对偶问题。完整对偶问题涉及整个目标函数的 Fenchel 共轭。对 $(P)$，对偶问题是
#eqn("D'")[$ sup_(y in RR^m) -f^*(A^T y) - g^*(-y). quad (D') $]
#noind[与处理这个对偶相比，通过变量替换 $y -> -y$ 处理以下等价表述更方便：]
#eqn("D")[$ inf_(y in RR^m) f^*(-A^T y) + g^*(y). quad (D) $]
#noind[在标准约束规范(例如[16，定理 2.3.4])下，$(hat(x), hat(y))$ 是 $L$ 的鞍点当且仅当 $hat(x)$ 是原问题 $(P_0)$ 的最优解，且 $hat(y)$ 是对偶问题 $(D)$ 的最优解。以下两个包含关系分别刻画像 $(P_0)$ 和 $(D)$ 的解：]
$ 0 in partial f(x) + partial(g compose A)(x); quad 0 in partial(f^* compose (-A^T))(y) + partial g^*(y). $
#noind[两种情形都需解形如]
#eqn("12.16")[$ 0 in (B + D)(x) $]
#noind[的包含，其中 $B, D$ 为一般集合值映射。]

#text(size: 10.8pt, weight: "bold")[12.2.3 统计多分辨率估计]
第11章第11.2.7节讨论的统计多分辨率估计(SMRE)这里专门针对高斯噪声成像系统情形。令 $G = {1, dots, N} times {1, dots, N}$ 表示 $N^2 = n$ 个点的网格。记 $cal(V)$ 为 $G$ 的子集集合。假设有 $M$ 个这样的子集，即 $M = |cal(V)|$，每个子集 $V_i$ 由 $m_i <= n$ 个网格点组成，且 $sum_(i=1)^M m_i = m >= n$。

高斯噪声统计多分辨率估计的变分模型为
#eqn("PSMRE")[$ min_(x in RR^n) f(x) quad "受约束于" quad |sum_(j in V_i) w_i(j) ((A x)_j - b_j)| <= gamma_i quad forall i = 1, 2, dots, M. quad (P_"SMRE") $]
#noind[这里 $f: RR^n -> RR$ 是正则化泛函，包含未知信号 $x$ 的先验知识如光滑性，$w_i$ 是子集 $V_i$ 中网格点的权函数，$A: RR^n -> RR^n$ 是建模实验的线性成像算子。常数 $gamma_i$ 具有估计量分位数的解释。]

在一般模型 $(P_0)$ 背景下，
#eqn("12.17")[$ g_i(A_i x) = |sum_(j in V_i) w_i(j)((A x)_j - b_j)| - gamma_i, quad i = 1, 2, dots, M. $]
#noind[这里仿射映射 $A_i x equiv sum_(j in V_i) w_i(j)((A x)_j - b_j)$ 是考虑图像不同分辨率采样的平均算子。注意观测 $b$ 不必在成像算子 $A$ 的值域中——只假设该映射单射而非满射。这意味着应用中从业者需小心不要让约束 $gamma_i$ 太小，否则优化问题可能不可行。若下面算法对 $(P_"SMRE")$ 的特定实例发散，是因为问题不可行；增大常数 $gamma_i$ 应能解决。]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[12.3 交替方向乘子法与 Douglas-Rachford]]
本节综述[1]的主要结果(无证明)。证明请读者参考该文。求解 $(P_0)$ 的大多数主要方法的起点是交替方向乘子法(ADMM)(原始文献包括[17–21])。该方法是许多分裂方法之一，而分裂方法是处理大规模可分离问题计算负担的主要方法[22]。ADMM 属于增广拉格朗日方法类，其最初动机是正则化约束优化问题的拉格朗日表述。求解 $(P_L)$ 的 ADMM 算法如下。惩罚参数 $eta$ 不必是常数，确实有证据表明 $eta$ 的选择可极大影响算法复杂度。为简单我们保持该参数固定。

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[算法 1：求解 $(P_L)$ 的 ADMM，如[1，算法 2.1]] \
*参数：* 取 $eta > 0$；初始化：取 $(x^0, y^0, z^0) in RR^n times RR^m times RR^m$ \
1. 对 $k = 1, 2, dots$ 做 \
2. $x^(k+1) in arg min_x {f(x) + ⟨ z^k, A x ⟩ + eta/2 norm(A x - y^k)^2};$ \
3. $y^(k+1) in arg min_y {g(y) - ⟨ z^k, y ⟩ + eta/2 norm(A x^(k+1) - y)^2};$ \
4. $z^(k+1) = z^k + eta(A x^(k+1) - y^(k+1)).$
]

我们不指定算法 1 中 argmin 应如何计算，实际上后续分析假设它们可精确计算。一个应立即明显的问题是，该算法在维数 $n + 2m$ 的空间上运行。由于我们处理的两个挑战之一是高维，问题表述维数的这种膨胀应令人不安。尽管如此，我们用该算法展示第一个挑战即收敛量化如何实现。

ADMM 算法与第6章(6.30)引入的 Douglas–Rachford 算法间的联系由 Gabay[19]首次发现(另见 Eckstein 的论文[17])。对任何 $eta > 0$，求解(12.16)的 Douglas–Rachford 算法[23,24]由
#eqn("12.18")[$ z^(k+1) in T' z^k quad (k in NN) $]
#noind[给出，其中]
#eqn("12.19")[$ T' equiv J_(eta D)(J_(eta B)("Id" - eta D) + eta D), $]
#noind[$J_(eta D) equiv ("Id" + eta D)^(-1)$ 和 $J_(eta B) = ("Id" + eta B)^(-1)$ 分别是 $eta D$ 和 $eta B$ 的预解式。]

给定 $z^0$ 和 $y^0 in D z^0$，遵循[25]，定义新变量 $xi^0 equiv z^0 + eta y^0$ 使 $z^0 = J_(eta D) xi^0$。于是得到 Douglas–Rachford 算法(12.18)的替代表述：
#eqn("12.20")[$ xi^(k+1) in T xi^k quad (k in NN) $]
#noind[其中]
#eqn("12.21")[$ T equiv 1/2(R_(eta B) R_(eta D) + "Id") = J_(eta B)(2 J_(eta D) - "Id") + ("Id" - J_(eta D)), $]
#noind[$R_(eta D)$ 和 $R_(eta B)$ 是相应预解式的反射算子。这是[26]考虑的 Douglas–Rachford 形式。]

将其专门化到我们的应用得到
#eqn("12.22")[$ B equiv partial(f^* compose (-A^T)) quad "和" quad D equiv partial g^*, $]
#noind[因此预解映射是凸函数 $f^* compose (-A^T)$ 和 $g^*$ 的近端映射，从而预解映射和相应不动点算子 $T$ 单值[12]。]

*命题 12.7([1]命题 2.2)* 令 $f: RR^n -> RR$ 和 $g: RR^m -> RR$ 适当、lsc 且凸。令 $A: RR^n -> RR^m$ 线性，并假设对由(12.22)定义的 $B, D$，存在 $0 in (B + D)(x)$ 的解。对固定 $eta > 0$，给定任意初始点 $xi^0$ 和 $(y^0, z^0) in "gph" D$ 使 $xi^0 = y^0 + eta z^0$，分别由(12.18)、(12.20)和 $y^k equiv 1/eta (xi^k - z^k)$ 定义的序列 ${z^k}_(k in NN)$、${xi^k}_(k in NN)$ 和 ${y^k}_(k in NN)$ 收敛到点 $z in "Fix" T'$、$xi in "Fix" T$ 和 $y in D("Fix" T')$。点 $z = J_(eta D) xi$ 是 $(D)$ 的解，且 $y = 1/eta(xi - z) in D z$。此外，若 $A$ 满列秩，则序列 $(y^k, z^k)_(k in NN)$ 恰对应算法 1 步骤 2–3 生成的点序列，且序列 ${xi^(k+1)}_(k in NN)$ 收敛到 $(P_0)$ 的解 $xi$。

上述命题中 Douglas-Rachford 与 ADMM 的对应意味着，若能为其中一个算法建立定量收敛，则自动为另一个建立。在 $f$ 强凸和 Lipschitz 连续假设下 Douglas–Rachford 的线性收敛已由 Lions 和 Mercier[26]建立。该方向近期发表工作包括[27,28]。[29]利用谱分析为线性和二次规划建立了迭代到解的局部线性收敛。命题 12.8 给出保证 ADMM 迭代线性收敛到解的两个条件。第一个条件是经典的，遵循 Lions 和 Mercier[26]。第二个条件基于[30]，在应用中更普遍，推广了[29]的结果。

*命题 12.8([1]定理 2.3)* 令 $f: RR^n -> RR$ 和 $g: RR^m -> RR$ 适当、lsc 且凸。假设对由(12.22)定义的 $B, D$，存在 $0 in (B + D)(x)$ 的解，其中 $A: RR^n -> RR^m$ 是单射线性映射。令 $xi in "Fix" T$，其中 $T$ 由(12.21)定义。对固定 $eta > 0$ 和任意给定三点组 $(xi^0, y^0, z^0)$ 满足 $xi^0 equiv z^0 + eta y^0$,$y^0 in D z^0$，由算法 1 步骤 2–3 生成序列 $(y^k, z^k)_(k in NN)$，由(12.20)生成序列 $(xi^k)_(k in NN)$。
(i) 令 $cal(O) subset RR^n$ 是 $xi$ 的邻域，其上 $g$ 强凸常数为 $mu$，且 $partial g$ 是某个 $beta > 0$ 的 $beta$-逆强单调。则对任何 $(xi^0, y^0, z^0) in cal(O)$ 满足 $xi^0 equiv z^0 + eta y^0 in cal(O)$，序列 $(xi^k)_(k in NN)$ 和 $(y^k, z^k)_(k in NN)$ 分别以至少 $K = sqrt(1 - 2 eta beta mu^2/(mu + eta)^2) < 1$ 的速率线性收敛到相应点 $xi in "Fix" T$ 和 $(y, z)$。
(ii) 假设 $T: W -> W$ 对某仿射子空间 $W subset RR^n$ 成立，且 $xi in W$。在 $xi$ 相对于 $W$ 的邻域 $cal(O)$ 即 $cal(O) inter W$ 上，假设存在常数 $kappa > 0$ 使
#eqn("12.23")[$ norm(xi - xi^+) >= sqrt(kappa) "dist"(xi, "Fix" T) quad forall xi in cal(O) inter W, forall xi^+ in T xi. $]
#noind[则序列 $(xi^k)_(k in NN)$ 和 $(y^k, z^k)_(k in NN)$ 分别线性收敛到相应点 $xi in "Fix" T inter W$ 和 $(y, z)$，速率上界为 $sqrt(1 - kappa)$。]

两种情形中，极限点 $z = J_(eta D) xi$ 是 $(D)$ 的解，$y in D z$，且算法 1 步骤 1 的序列 ${x^k}_(k in NN)$ 收敛到 $(P_0)$ 的解 $x$。

定理 12.8 的强凸假设(i)在许多感兴趣应用特别是可行性问题(最小化指示函数之和)中失效。与之相反，由[31，定理 2.2]，情形(ii)对 $T - "Id"$ 度量次正则且不动点集相对于迭代被限制的仿射子空间是孤立点的映射 $T$ 一般成立。限制到仿射子空间 $W$ 是 Douglas–Rachford 算法的自然推广，已知迭代保持在不动点集正交的仿射子空间中[32,33]。我们证明相对于该仿射子空间的度量次正则性在许多应用中成立。

*命题 12.9(Douglas–Rachford 算子的多面性)* 令 $f: RR^n -> RR$ 和 $g: RR^m -> RR$ 适当、lsc 且凸。进一步假设 $f$ 和 $g$ 分段线性二次。由(12.21)定义且固定 $eta > 0$ 的算子 $T: RR^m -> RR^m$，对由(12.22)给出的 $B, D$(其中 $A: RR^n -> RR^m$ 线性)是多面的。

*证明* 这是[1]的命题 2.6。

*命题 12.10(局部线性收敛，[1]定理 2.7)* 令 $f: RR^n -> RR$ 和 $g: RR^m -> RR$ 适当、lsc、凸的分段线性二次函数(见定义 12.1)。由(12.21)定义算子 $T: RR^m -> RR^m$，固定 $eta > 0$, $B, D$ 由(12.22)给出，其中 $A: RR^n -> RR^m$ 线性。假设存在 $0 in (B + D)(x)$ 的解，$T: W -> W$ 对 $RR^m$ 的某仿射子空间 $W$ 成立，且 $"Fix" T inter W$ 是孤立点 ${xi}$。则存在 $xi$ 的邻域 $cal(O)$ 使，对所有起始点 $(xi^0, y^0, z^0)$ 满足 $xi^0 equiv z^0 + eta y^0 in cal(O) inter W$，其中 $y^0 in D(z^0)$ 使 $J_(eta D) xi^0 = z^0$，由(12.20)生成的序列 $(xi^k)_(k in NN)$ Q-线性收敛到 $xi$，其中 $z equiv J_(eta D) xi$ 是 $(D)$ 的解。线性收敛速率上界为 $sqrt(1 - kappa)$，其中 $kappa = c^(-2) > 0$,$c$ 为 $T - "Id"$ 在 $xi$ 对邻域 $cal(O)$ 的度量次正则常数。此外，由算法 1 步骤 2–3 生成的序列 $(y^k, z^k)_(k in NN)$ 线性收敛到 $(y, z)$, $y = 1/eta(x - z)$，且由算法 1 步骤 1 定义的序列 ${x^k}_(k in NN)$ 收敛到 $(P_0)$ 的解。

#text(size: 10.8pt, weight: "bold")[12.3.1 STED 图像统计多分辨率估计的 ADMM]
上述理论结果用由受激辐射损耗(STED)显微实验[34,35]生成的图像 $b in RR^n$(图12.1)演示，该实验在 Laser-Laboratorium Göttingen 进行，检查微管蛋白，表示为"对象" $x in RR^n$。成像模型是简单线性卷积。图12.1所示测量 $b$ 有噪声或其它不精确，因此精确解不理想。虽然此类图像中的噪声通常建模为泊松噪声，但高斯噪声模型(常方差)足够，因为光子计数约为每像素 100，且在整个图像中变化不大。

我们用算法 1 对问题 $(P)$ 计算图12.2a 所示数值重建微管蛋白密度 $x$，采用定性正则化
#eqn("12.24")[$ f(x) equiv alpha norm(x)^2 $]
#noind[和由(12.12)给出的精确惩罚 $g(A x)$，其中 $g_i$ 由(12.17)给出。]

对图像尺寸 $n = 64 times 64$ 和三个分辨率级别，所得约束数为 $m = 12161$(即最细分辨率 642 个约束、下一分辨率 $4 * 322$ 个约束、最低分辨率 $9 * 212$ 个约束)。(12.24)中常数 $alpha = 0.01$ 用于平衡各项贡献，以充分利用有限数值精度(双精度)。常数 $gamma_i$ 选择使模型解在每个尺度的每个区间上距噪声数据不超过 3 个标准差。

由于这是实验数据，没有可比较的"真值"——约束连同模型解数值解的误差界为数值重建提供统计保证[36]。图12.2b 显示迭代，其中 $rho = 4096$ 使约束(在机器精度内)精确满足，表明问题 $(P)$ 的计算解对应精确模型问题 $(P_0)$ 的解。

命题 12.10 中唯一对本实现无法验证的假设是算法不动点是单点的假设；所有其它假设由问题结构自动满足。然而我们观察到，从图12.2b 约第 1500 次迭代开始，行为与线性收敛一致(即不矛盾)。由此，观测收敛率 $c = 0.9997$，给出逐像素误差的后验上估计约 $8.9062 e-4$，即每像素 3 位精度。

#figfile("12.1", [[1]中使用的记录 STED 图像。插图：待处理区域($640 times 640 "nm"^2$)。比例尺(白色)为 1 µm], width: 82%)
#figfile("12.2", [[1]中所示成像数据经算法 1 的数值重建，$rho = 4096$。b 算法 1 的迭代：原始和对偶步长，以及由(12.12)给出且 $rho = 4096$ 的约束违反 $g(A x)$。转载自[1]], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[12.4 原始-对偶方法]]
上述 ADMM 方法在步骤 1 计算近端算子时存在极高计算成本。上节结果在 2016 年左右笔记本电脑上需要数天 CPU 时间。本节介绍[3]中研究的一种方法，可在相同计算机架构上约 30 秒达到结果。本节综述[1]的主要结果(无证明)。本综述与[3]有一个微妙差异，对主要算法 2 的应用和实现有重大影响。

本节只考虑问题 $(P)$ 中形如(12.11)的函数 $g$。我们重访的算法是[37]提出的近端交替预测-校正(PAPC)算法，用于求解 $(S)$。它由处理(12.13)中 $L$ 光滑部分的预测-校正梯度步和处理非光滑部分的近端步组成。

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[算法 2：用于 $(S)$ 的扩展近端交替预测-校正(EPAPC)] \
*参数：* 取 $eta > 0$，选择参数 $tau$ 和 $sigma$ 满足
$ tau in (0, 1/K_f), quad 0 < tau sigma < 1/norm(A A), quad (forall w in ("ker" A^T)^perp)(forall w_0 in "ker" A^T) 1/sigma norm(w_0)^2 >= g^*(w) - g^*(w + w_0). $ \
*初始化：* 选择 $(x^0, y^0) in RR^n times ("ker" A^T)^perp$ \
1. 对 $k = 1, 2, dots$ 做 \
2. $p^k = x^(k-1) - tau(nabla f(x^(k-1)) + A^T y^(k-1));$ \
3. 对 $i = 1, dots, M$ 做 \
4. $w_i^k = arg max_(w_i in RR^(m_i)) {⟨ A_i p^k, w_i ⟩ - g_i^*(w_i) - (1/(2 sigma)) norm(w_i - y_i^(k-1))^2}$ \
5. $equiv "prox"_(sigma, g_i^*)(y_i^(k-1) + sigma A_i p^k);$ \
6. $y^k = P_(("ker" A^T)^perp) w^k;$ \
7. $x^k = x^(k-1) - tau(nabla f(x^(k-1)) + A^T y^k).$
]

每次迭代算法计算一个梯度及对应非光滑函数的一个近端映射，两者都假设可高效实现。我们假设它们可精确计算，尽管这未考虑有限精度算术。EPAPC 算法的迭代维数与 ADMM/Douglas-Rachford 方法同数量级，但单步可并行运行，且除步骤 6 的投影外，计算强度小得多。

对原始-对偶方法的定量收敛保证需要额外假设。

*假设 3*
(i) 函数 $f: RR^n -> RR$ 凸且连续可微，梯度 $nabla f$ Lipschitz 连续(常数 $K_f$)，即对所有 $x, x' in RR^n$,
#eqn("12.25")[$ norm(nabla f(x) - nabla f(x')) <= K_f norm(x - x'); $]
#noind[(ii) 函数 $f: RR^n -> RR$ 在解集 $cal(S)^*$ 中每个 $hat(x)$ 处逐点二次可支撑(定义 12.2)。
(iii) 存在 $sigma > 0$ 使]
$ (forall w in ("ker" A^T)^perp)(forall w_0 in "ker" A^T) 1/sigma norm(w_0)^2 >= g^*(w) - g^*(w + w_0). $

#noind[Lipschitz 连续梯度假设 3(i)是标准的，但一般比人们希望的更强。该假设主要为保证迭代有界。然而梯度 Lipschitz 连续性对我们的目的足够。由全局假设 1，映射 $A$ 单射，当 $m <= n$ 时 $A$ 满行秩，$A A^T$ 可逆。当 $m > n$ 时，$A$ 仍单射但 $A A^T$ 有非平凡核，必须注意共轭函数 $g^*$ 在 $"ker" A^T$ 方向不要下降太快。这由假设 3(iii)保证。该假设在引理 12.1 中起作用。]

算法 2 的步骤(3)在 $g(w) := g(w_1, dots, w_M) = sum_(i=1)^M g_i(w_i)$ 时可更紧凑地写出。此情形可分函数和的凸共轭是各共轭之和：$g^*(w) := sum_(i=1)^M g_i^*(w_i)$。定义矩阵 $S = sigma^(-1) I_m$ 立即得到对任何点 $zeta_i in RR^(m_i)$,$i = 1, dots, M$,
$ "prox"_(S, g^*)(zeta) = ("prox"_(sigma, g_1^*)(zeta_1), "prox"_(sigma, g_2^*)(zeta_2), dots, "prox"_(sigma, g_M^*)(zeta_M)). $
#noind[因此算法 2 步骤(3)可用向量记号写为 $w^k = "prox"_(S, g^*)(y^(k-1) + sigma A p^k)$。也可使用不同近端步常数 $sigma_i, i = 1 dots M$，详见[37]。$sigma_i = sigma$ 的选择纯粹为阐述简单。(6)中到 $("ker" A^T)^perp$ 的投影通过伪逆完成：]
$ P_(("ker" A^T)^perp) = A(A^T A)^(-1) A^T. $
#noind[当 $m <= n$ 且 $A_i$ 对所有 $i = 1, 2, dots, M$ 满秩时，$"ker" A^T = {0}$，不需上述操作。但多分辨率分析(我们的激励应用)不可避免的特征是 $m > n$，因此必须考虑 $(A^T A)^(-1)$ 的高效计算。]

以下新的技术结果建立拉格朗日量关于原始变量增长的关键上界。

*引理 12.1* 令假设 3 成立，令 $(p^k, y^k, x^k)_(k in NN)$ 为 EPAPC 算法生成的序列。则对每个 $k in NN$ 和每个 $(x, y) in RR^n times RR^m$,
#eqn("12.26")[$ L(x^k, y^k) - L(x, y^k) <= 1/(2 tau) norm(x - x^(k-1))^2 - 1/(2 tau) norm(x - x^k)^2 - 1/2 (1/tau - K_f) norm(y^k - y^(k-1))^2 $]
#noind[且]
#eqn("12.27")[$ L(x^k, y) - L(x^k, y^k) <= 1/2 norm(y - y^(k-1))_G^2 - 1/2 norm(y - y^k)_G^2 - 1/2 norm(y^k - y^(k-1))_G^2 $]
#noind[其中]
#eqn("12.28")[$ G := sigma^(-1) I_m - tau A A^T. $]
#noind[注意对算法 2 参数初始化中给出的 $tau$ 选择，$G succ 0$。]

*证明* (12.26)的证明完全遵循[37，引理 3.1(i)]的证明。第二个不等式(12.27)在 $"ker" A^T = {0}$ 情形完全遵循[37，引理 3.1(ii)]的证明。$"ker" A^T$ 非平凡情形需要更多小心。为简洁省略此证明。

下一个中间结果建立假设 1 和 3 下所有鞍点处有界集上的逐点二次可支撑性(定义 12.2)。

*命题 12.11([3])* 令 $(p^k, y^k, x^k)_(k in NN)$ 为 EPAPC 算法生成的序列。若假设 1 和 3 满足，则对鞍点问题 $(S)$ 的任何原始解 $hat(x)$，存在 $mu > 0$ 使
#eqn("12.29")[$ f(x^k) >= f(hat(x)) + ⟨ nabla f(hat(x)), x^k - hat(x) ⟩ + 1/(2 mu) norm(x^k - hat(x))^2 quad forall k. $]
#noind[命题 12.11 中常数 $mu$ 取决于 $(x^0, y^0)$ 的选择，因而隐含取决于初始猜测到鞍点解集中点的距离。]

原始-对偶序列的收敛性相对于由(12.28)中 $G$ 构造的原始-对偶乘积空间上的加权范数。
#eqn("12.30")[$ u = vec(x, y), quad H = mat(tau^(-1) I_n, 0; 0, G) $]
#noind[其中由算法 2 中 $tau$ 选择的假设，$G succ 0$。然后可用正定矩阵 $H$ 定义关联范数 $norm(u)_H^2 := 1/tau norm(x)^2 + norm(y)_G^2$。]

现在我们准备陈述主要结果和推论，证明见[3]。

*定理 12.4.1* 令 $(p^k, x^k, y^k)_(k in NN)$ 为 EPAPC 算法生成的序列。令 $lambda_min^+(A A^T)$ 表示 $A A^T$ 的最小非零特征值。若假设 1 和 3 满足，则 $L(dot, dot)$ 存在鞍点解对 $hat(u) = (hat(x), hat(y))$，其中 $hat(y) in ("ker" A^T)^perp$，且对任何 $alpha > 1$ 和所有 $k >= 1$，序列 ${u^k = (x^k, y^k)}_(k in NN)$ 满足
#eqn("12.31")[$ norm(u^k - hat(u))_H^2 <= 1/(1 + delta) norm(u^(k-1) - hat(u))_H^2, $]
#noind[其中]
#eqn("12.32")[$ delta = min((alpha - 1) tau sigma(1 - tau L_f) lambda_min^+(A A^T)/alpha, (mu tau sigma lambda_min^+(A A^T))/(alpha tau L_f^2 + sigma lambda_min^+(A A^T))) $]
#noind[为正，$mu > 0$ 是 $f$ 在 $hat(x)$ 处逐点二次可支撑性的常数，取决于初始猜测到解集 $cal(S)^*$ 中点 $(hat(x), hat(y))$ 的距离。特别地，${(x^k, y^k)}_(k in NN)$ 关于 $H$-范数 Q-线性收敛到鞍点解。]

上述结果的一个意外推论是鞍点集是单点。

*推论 12.12(唯一鞍点)* 在假设 1 和 3 下解集 $cal(S)^*$ 是单点。

上述定理给出达到到鞍点指定距离所需迭代数的以下估计。

*推论 12.13* 在假设 1 和 3 下，令 $overline(u) = (overline(x), overline(y))$ 是 EPAPC 算法生成序列的极限点。为获得
#eqn("12.33")[$ norm(x^k - overline(x)) <= epsilon quad ("分别" norm(y^k - overline(y))_G <= epsilon), $]
#noind[足以计算 $k$ 次迭代，其中]
#eqn("12.34")[$ k >= (2 log(C/(L_f epsilon)))/delta quad ("分别" k >= (2 log(C/epsilon))/delta), $]
#noind[$C = norm(u^0 - overline(u))_H = (1/tau norm(x^0 - overline(x))^2 + norm(y^0 - overline(y))_G^2)^(1/2)$,$delta$ 由(12.32)给出。]

#text(size: 10.8pt, weight: "bold")[12.4.1 STED 图像统计多分辨率估计的 EPAPC]
评估或至少近似算法 2 步骤 6 中投影 $P_(("ker" A^T)^perp)$ 的高效计算策略尚未建立。这里报告不计算步骤 6 的算法 2 初步计算结果。结果表明该方法有希望，尽管不计算 $P_(("ker" A^T)^perp)$ 则到 $(S)$ 解的误差界未得到证明。

数值实验中， $(S)$ 中约束惩罚取形式 $g(y) = sum_i iota_(C_i)(y)$，其中每个 $C_i = {y: |sum_(j in V_i) omega_i(y_j - b_j)| <= gamma_i}$。这是精确惩罚函数，因此 $(S)$ 的解对应 $(P_0)$ 的解。利用 Moreau 恒等式(12.6)，近端映射在(6)中对每个约束显式计算为
$ y_i^k = "prox"_(sigma, iota_(C_i)^*)(y_i^(k-1) + sigma A_i p^k) = y_i^(k-1) + sigma A_i p^k - sigma P_(C_i)((y_i^(k-1) + sigma A_i p^k)/sigma), quad i = 1, dots, M. $
#noind[近端参数是 $tau$ 的函数，给定为 $sigma = 1/(tau norm(A A^T)^2)$。更多细节见[37，第4.1节]。]

这里我们也考虑 $L_1$ 范数的光滑近似作为定性目标。$L_1$ 范数在原点非光滑，因此为使基于导数的方法可行，我们考虑其光滑近似，称为 Huber 近似。

Huber 损失函数定义如下：
#eqn("12.35")[$ norm(x)_(1, alpha) = sum_(i, j) phi_alpha(x_(i, j)), quad phi_alpha(t) = cases(t^2/(2 alpha) & "若" |t| <= alpha, |t| - alpha/2 & "若" |t| > alpha), $]
#noind[其中 $alpha > 0$ 是定义二次正则(小值)与 $L_1$ 正则(较大值)间权衡的小参数。函数 $phi$ 光滑，导数 $1/alpha$-Lipschitz 连续，其导数为]
#eqn("12.36")[$ phi'_alpha(t) = cases(t/alpha & "若" |t| <= alpha, "sgn"(t) & "若" |t| > alpha). $]
#noind[该函数在解处的逐点二次可支撑性并非不合理，但仍必须假设。]

我们演示对图12.1所示尺寸 $n = 642$ 图像插图的恢复，使用与第12.3.1节演示相同的 SMRE 模型。置信水平 $gamma_i$ 设为每个分辨率级别 $0.25 * i$($i = 1, 2, 3$)。图12.3(左上)显示用 $L_2$ 函数 $f(x) = 0.01 norm(x)^2$ 的重建(与图12.2比较)。图12.3(右上)显示用 Huber 函数 $norm(x)_(1, alpha)$ 的重建，其中 $alpha = 0.25$。图12.3(下)显示每种正则化问题的原始-对偶对步长随迭代的变化。二次正则模型获得更好的平均收敛率，但对两种目标函数算法似乎表现出 R-线性收敛(非 Q-线性)。这些实验不易看出的是每次迭代所需计算量。不计算步骤 6 中伪逆时，EPAPC 算法在 2018 年左右笔记本电脑上约 30 秒计算这些结果，而图12.2所示结果需要数天。

#figfile("12.3", [经算法 2 对三层统计多分辨率估计在迭代 4000 的 图像去噪和反卷积结果，a $f(x) = 0.01 * norm(x)_2^2$,b $f(x) = norm(x)_(1, 0.25)$ Huber 损失函数。框 c 显示相关序列 $u^k = (x^k, y^k)$ 的步长 $norm(u^(k+1) - u^k)_H$ 随迭代数的函数], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[12.5 随机块坐标原始-对偶方法]]
前几节综述产生迭代到潜在变分问题解距离定量估计的数值策略和结构。本节考察处理高维问题的实现策略。这些是实现策略，因为不涉及改变优化模型。相反，在全面维迭代程序更新计算中随机选择变量或约束的较小子集。这是处理由于规模必须分布到许多处理和存储单元的问题的主要策略(见例如[26,38–40]及其中文献)。这里综述[2]提出并分析的随机原始-对偶技术。此类方法需要解决的主要理论问题是迭代是否收敛及以何种意义收敛到原问题的解。我们可以确定迭代是否收敛，但获得到解距离的估计仍是开放问题。

下面算法是像上面综述的算法一样的原始-对偶方法，不同之处在于它求解对偶问题 $(D)$ 的扩展：
#eqn("Dbar")[$ min_((x, y) in RR^n times RR^m) f^*(x) + g^*(y) quad "受约束于" quad x = -A^T y. quad (overline(D)) $]
#noind[主要近端运算在对偶目标 $(overline(D))$ 上计算，即关于变量 $(x, y) in RR^n times RR^m$ 的 $f^*(x) + g^*(y)$。基本运算维数与前方法不变，但函数和结构允许高效计算近端映射。隐含的是函数 $f$ 近端友好。下面算法描述中使用约定 $f equiv g_0, A_0 equiv "Id"$ 方便。算法部分基于[39]。]

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[算法 3：用于 $(overline(D))$ 的随机块坐标原始-对偶算法(RBPD)] \
*参数：* 选择 $tau > 0$, $sigma = (sigma_0, sigma_1 dots, sigma_M) in RR_(+++)^(M+1)$。 \
*初始化：* 选择 $y^1 = 0 in RR^m$，并设 $x^1 = u^1 = -A^T y^1 = 0 in RR^n$。 \
1. 对 $k = 1, 2, dots$ 做 \
2. 均匀随机选择 $i in {0, 1, 2, dots, M}$; \
3. $y_i^(k+1) = "prox"_(sigma_i, g_i^*)(y_i^k - sigma_i A_i x^k);$ \
4. $delta^(k+1) = A_i^T(y_i^(k+1) - y_i^k);$ \
5. $u^(k+1) = u^k + tau/m delta^(k+1);$ \
6. $x^(k+1) = u^(k+1) + x^k + tau delta^(k+1);$
]

注意算法 3 每次迭代只要求两个小矩阵-向量乘法：$A_i(dot)$ 和 $A_i^T(dot)$。前几节方法则使用完整矩阵 $A = [A_1^T, dots, A_m^T]^T$。这意味着所有迭代涉及全向量运算。对于某些应用，至少标准台式计算机上由于问题规模可能不可行。算法 3 只使用 $A$ 的块 $A_i$，因此每次迭代浮点运算更少，代价是选择下一步的信息更少。步有效性的这种降低通过更大的块步长补偿。步长计算特别简单。这遵循[41]为盲叠层成像非线性问题发展的相同混合步长方法。特别地，我们使用针对每个块 $A_i$ 调整的步长：
$ tau sigma_i lambda_max(A_i^T A_i) < 1 quad forall i = 0, 1, dots, m. $

#noind[*命题 12.14([2]定理 1)* 假设假设 1 成立，令 $tau sigma_i norm(A_i)^2 < 1$。则算法 3 生成的 $(x^k, y^k)$ 收敛到 $(overline(D))$ 的解。特别地，序列 $(x^k)$ 几乎必然收敛到 $(P)$ 的解。]

上述陈述涉及[2]定理 1 的第(i)部分。对定性正则化 $f$ 不要求光滑性。相反，假设该函数近端友好。这开辟了使用 1-范数作为正则化子的可能，在某种意义上促进图像稀疏性。未对收敛率作声明，尽管下面数值实验表明对足够正则的函数 $f$，收敛可能局部线性。这仍有待证明。

#text(size: 10.8pt, weight: "bold")[12.5.1 STED 图像统计多分辨率估计的 RBPD]
尽管关于收敛有许多开放问题，随机方法提供处理极大问题的方式。为与上述确定性方法比较，RBPD 算法 3 的周期按 epoch 计数。一个 epoch 包含在每个块至少被选择一次之前所需通过算法 3 步骤 1–6 的次数。因此经过 $k$ 个 epoch 后，对随机算法，$x$ 的第 $i$ 个坐标平均被更新与确定性方法相同次数。换句话说，随机块方法的 epoch 可与确定性方法的一次迭代比较。由于 RBPD 每次迭代只更新一个块，每次迭代计算强度低于确定性对应。然而我们的情形中这种高效迭代仍需评估两个(可能)昂贵的卷积乘积(嵌入 $A_i x$ 和 $A_i^T y$)。因此若这些运算相对昂贵，效率增益将很小。尽管如此，由于能操作较小块，随机方法每 epoch 大约需要确定性方法每迭代一半时间。尽管定量收敛分析仍开放，我们的数值实验表明该方法在相同 epoch/迭代数后达到与 EPAPC 算法 2 可比的步残差。

与前几节实验一样，我们使用三个分辨率，产生最高分辨率一个块、下一分辨率四个块($2 times 2$ 像素的四个可能移位)、第三分辨率九个块($3 times 3$ 像素的九种不同移位)。我们对 $(P_0)$ 中不同正则化 $f$ 应用算法 3:1-范数 $f(x) = norm(x)_1$、由(12.35)给出的 Huber 损失函数 $f(x) = norm(x)_(1, alpha)$($alpha = 0.25$)以及平方欧几里得范数。与 EPAPC 实验一样，函数 $g$ 由(12.11)给出，其中 $g_i$ 由(12.17)给出，参数 $gamma_i = 0.25 * i$, $i = 1, 2, 3$。所有这些函数都近端友好且有闭式 Fenchel 共轭。相比上述确定性 EPAPC 方法(不计算伪逆)的效率增益为 2 倍。

图12.4a–c 显示与前面相同 $64 times 64$ 图像数据上的重建。算法数值性能如图12.4(d)所示。更高效的随机化策略使完整 $976 times 976$ 像素图像得以处理。用 1-范数正则化的结果如图12.5所示。

#figfile("12.4", [使用 RBPD(算法 3)对 $64 times 64$ 像素图像三层统计多分辨率估计在 epoch 4000 的去噪和反卷积结果，a $f(x) = 0.01 * norm(x)^2$,b $f(x) = norm(x)_(1, 0.25)$ Huber 损失函数， c $f(x) = norm(x)_1$。d 相关序列 $u^k = (x^k, y^k)$ 的步长 $norm(u^(k+1) - u^k)_H$ 随迭代数的函数], width: 92%)
#figfile("12.5", [左：原始图像。右：使用 RBPD(算法 3)对三层统计多分辨率估计在 epoch 4000、$f(x) = norm(x)_1$ 的图像去噪和反卷积], width: 92%)

#refhead()
#refs-list(
 [1. Aspelmeier, T., Charitha, C., Luke, D.R.: Local linear convergence of the ADMM/Douglas-Rachford algorithms without strong convexity and application to statistical imaging. SIAM J. Imaging Sci. *9*(2), 842–868 (2016)],
 [2. Luke, D.R., Malitsky, Y.: Block-coordinate primal-dual method for the nonsmooth minimization over linear constraints. In: Giselsson, P., Rantzer, A. (eds.) Distributed and Large-Scale Optimization. Springer (2018)],
 [3. Luke, D.R., Shefi, R.: A globally linearly convergent method for pointwise quadratically supportable convex-concave saddle point problems. J. Math. Anal. Appl. *457*(2), 1568–1590 (2018). https://doi.org/10.1016/j.jmaa.2017.02.068],
 [4. Burger, M., Sawatzky, A., Steidl, G.: First order algorithms in variational image processing. In: Splitting Methods in Communication, Imaging, Science, and Engineering, pp. 345–407. Springer (2016)],
 [5. Chambolle, A., Pock, T.: An introduction to continuous optimization for imaging. Acta Numerica *25*, 161–319 (2016)],
 [6. Combettes, P.L., Pesquet, J.C.: Proximal splitting methods in signal processing. In: Fixed Point Algorithms for Inverse Problems in Science and Engineering, pp. 185–212 (2011)],
 [7. Komodakis, N., Pesquet, J.C.: Playing with duality: an overview of recent primal-dual approaches for solving large-scale optimization problems. IEEE Signal Proc. Mag. *32*(6), 31–54 (2015)],
 [8. Luke, D.R., Teboulle, M., Thao, N.H.: Necessary conditions for linear convergence of iterated expansive, set-valued mappings. Math. Program. A *180*, 1–31 (2020)],
 [9. Ortega, J.M., Rheinboldt, W.C.: Iterative Solution of Nonlinear Equations in Several Variables. Academic Press, New York (1970)],
 [10. Rockafellar, R.T., Wets, R.J.: Variational Analysis. Grundlehren Math. Wiss. Springer, Berlin (1998)],
 [11. Dontchev, A.L., Rockafellar, R.T.: Implicit Functions and Solution Mappings, 2nd edn. Springer, New York (2014)],
 [12. Moreau, J.J.: Proximité et dualité dans un espace Hilbertien. Bull. de la Soc. Math. de France *93*(3), 273–299 (1965)],
 [13. Aubin, J.P., Frankowska, H.: Set-Valued Analysis. Birkhäuser, Boston (1990)],
 [14. Burke, J.V., Ferris, M.C.: Weak sharp minima in mathematical programming. SIAM J. Control. Optim. *31*, 1340–1359 (1993)],
 [15. Friedlander, M.P., Tseng, P.: Exact regularization of convex programs. SIAM J. Optim. *18*(4), 1326–1350 (2007)],
 [16. Borwein, J., Vanderwerff, J.: Convex Functions: Constructions, Characterizations and Counterexamples, Encyclopedias in Mathematics, vol. 109. Cambridge University Press, New York (2010)],
 [17. Eckstein, J.: Splitting methods for monotone operators with applications to parallel optimization. Ph.D. thesis, MIT, Cambridge, MA (1989)],
 [18. Eckstein, J., Bertsekas, D.P.: On the Douglas-Rachford splitting method and the proximal point algorithm for maximal monotone operators. Math. Program. *55*, 293–318 (1992)],
 [19. Gabay, D.: Applications of the method of multipliers to variational inequalities. In: Augmented Lagrangian Methods: Applications to the Solution of Boundary-Value Problems, pp. 299–331. North-Holland, Amsterdam (1983)],
 [20. Glowinski, R., Marroco, A.: Sur l'approximation, par éléments finis d'ordre un, et la résolution, par penalisation-dualité, d'une classe de problèmes de Dirichlet non linéaires. Revue Française d'Automatique, Informatique et Recherche Opérationelle *9*(R-2), 41–76 (1975)],
 [21. Rockafellar, R.T.: Monotone operators and the proximal point algorithm. SIAM J. Control. Optim. *14*, 877–898 (1976)],
 [22. Boyd, S., Parikh, N., Chu, E., Peleato, B., Eckstein, J.: Distributed optimization and statistical learning via the alternating direction method of multipliers. Found. Trends Mach. Learn. *3*(1), 1–122 (2011)],
 [23. Douglas Jr., J., Rachford Jr., H.H.: On the numerical solution of heat conduction problems in two or three space variables. Trans. Am. Math. Soc. *82*, 421–439 (1956)],
 [24. Lions, P.L., Mercier, B.: Splitting algorithms for the sum of two nonlinear operators. SIAM J. Numer. Anal. *16*, 964–979 (1979)],
 [25. Svaiter, B.F.: On weak convergence of the Douglas-Rachford method. SIAM J. Control. Optim. *49*(1), 280–287 (2011)],
 [26. Strohmer, T., Vershynin, R.: A randomized Kaczmarz algorithm with exponential convergence. J. Fourier Anal. Appl. *15*(2), 262–278 (2009)],
 [27. He, B., Yuan, X.: On non-ergodic convergence rate of Douglas-Rachford alternating direction method of multipliers. Numerische Mathematik *130*(3), 567–577 (2015)],
 [28. He, B., Yuan, X.: On the o(1/n) convergence rate of the Douglas-Rachford alternating direction method. SIAM J. Numer. Anal. *50*(2), 700–709 (2012)],
 [29. Boley, D.: Local linear convergence of the alternating direction method of multipliers on quadratic or linear programs. SIAM J. Optim. *23*(4), 2183–2207 (2013)],
 [30. Hesse, R., Luke, D.R.: Nonconvex notions of regularity and convergence of fundamental algorithms for feasibility problems. SIAM J. Optim. *23*(4), 2397–2419 (2013)],
 [31. Luke, D.R., Thao, N.H., Tam, M.K.: Quantitative convergence analysis of iterated expansive, set-valued mappings. Math. Oper. Res. *43*(4), 1143–1176 (2018)],
 [32. Hesse, R., Luke, D.R., Neumann, P.: Alternating projections and Douglas-Rachford for sparse affine feasibility. IEEE Trans. Signal. Process. *62*(18), 4868–4881 (2014)],
 [33. Phan, H.: Linear convergence of the Douglas-Rachford method for two closed sets. Optimization *65*, 369–385 (2016)],
 [34. Hell, S.W., Wichmann, J.: Breaking the diffraction resolution limit by stimulated emission: stimulated-emission-depletion fluorescence microscopy. Opt. Lett. *19*(11), 780–782 (1994)],
 [35. Klar, T.A., Jakobs, S., Dyba, M., Egner, A., Hell, S.W.: Fluorescence microscopy with diffraction resolution barrier broken by stimulated emission. Proc. Natl. Acad. Sci. *97*(15), 8206–8210 (2000)],
 [36. Frick, K., Marnitz, P., Munk, A.: Statistical multiresolution Dantzig estimation in imaging: fundamental concepts and algorithmic framework. Electron. J. Stat. *6*, 231–268 (2012)],
 [37. Drori, Y., Sabach, S., Teboulle, M.: A simple algorithm for a class of nonsmooth convex-concave saddle-point problems. Oper. Res. Lett. *43*(2), 209–214 (2015)],
 [38. Defazio, A., Bach, F., Lacoste-Julien, S.: SAGA: A fast incremental gradient method with support for non-strongly convex composite objectives. In: Advances in Neural Information Processing Systems, pp. 1646–1654 (2014)],
 [39. Fercoq, O., Richtárik, P.: Accelerated, parallel, and proximal coordinate descent. SIAM J. Optim. *25*(4), 1997–2023 (2015)],
 [40. Johnson, R., Zhang, T.: Accelerating stochastic gradient descent using predictive variance reduction. In: Advances in Neural Information Processing Systems, pp. 315–323 (2013)],
 [41. Hesse, R., Luke, D.R., Sabach, S., Tam, M.: The proximal heterogeneous block implicit-explicit method and application to blind ptychographic imaging. SIAM J. Imaging Sci. *8*(1), 426–457 (2015)],
)
]
