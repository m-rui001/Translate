#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第8章　低能有效场论

现在我们终于可以构造具有自发破缺内部对称性的系统的低能有效场论（EFT）了。我们不需要任何具体模型来描述自发对称破缺（SSB）的动力学。我们需要的全部信息是内部对称群 $G$ 及其未破缺子群 $H$。它们决定 EFT 的基本自由度：南部–戈尔德斯通（NG）场。有了已知的对称性与场内容，就必须在有效拉格朗日量中包括对称性允许的所有算符（[1] 第 12 章）。这保证 EFT 的预言在所需精度内匹配任何具有相同 SSB 模式的微观理论。

NG 场可以看作陪集空间 $G\/H$ 上的（局域）坐标。上一章表明，对称性在这些场上的作用可以假定取“标准形式”，参见 7.3 节。构造在这种对称性非线性实现下不变的最一般作用量并非平凡任务。在 8.1 与 8.2 节，我将提供两种不同方法。第一种更一般，但需要大量微分几何背景。第二种基于某些简化假定，但优点是只需初等场论。在结尾的 8.3 节，我利用 EFT 推导 NG 场的运动方程（EoM），并借助它重新分析 NG 玻色子谱。

== 8.1 有效拉格朗日量的结构

为保持讨论简单，假定连续时空平移与连续空间旋转对称性未破缺。这只是实践方便；同样的方法可以应用于例如空间旋转对称性张成 $S O(d)$ 的（可能有限）子群的系统。我还假定空间维数 $d >= 2$。实践上，这是存在任何连续旋转所必需的。更根本地，一维空间中 SSB 的可能性受到严重限制；见 15.2 节。

低能 EFT 的作用量必须继承底层微观理论的对称性。通常，对称性允许有效拉格朗日量中有无穷多个算符，需要无穷多个先验未知的耦合常数。为使 EFT 具有预言能力，需要组织原则告诉我们哪些允许的算符是“相关”的。回想 EFT 预期在低能下有效，使得唯一活跃的自由度是 NG 玻色子。于是拉格朗日量中各个算符可以按所含导数数目排序。导数越多，算符预期产生的效应越小。这种有效拉格朗日量中算符的排序称为导数展开。

由于空间与时间导数不由任何假定对称性联系，必须分别计数。低能有效拉格朗日量于是可以组织为二重级数：

#eqn("8.1")[$ cal(L)_("eff")[pi] = sum_(s, t >= 0) cal(L)_("eff")^((s, t))[pi] , $]

其中 $s, t$ 分别表示空间与时间导数数目。大体遵循 [2]，本节关注至多两个导数的贡献，$s + t <= 2$。这些贡献是固定所有 NG 场的动能项所需的，因而携带 NG 玻色子谱的信息。同时，它们编码 NG 玻色子在低能下的主导相互作用。导数更多的算符用 8.2 节发展的方法更容易分类。

在量子场论的图表展开中，给定可观测量可能收到不同圈数图的贡献。各种贡献的相对重要性取决于进入相互作用顶点的算符与圈数。我将在第 9 章详细讨论 EFT 的具体例子时制定精确的幂计数方案。目前，满足于如下经验法则：圈导致与相互作用顶点中的导数一样的参数压低。这证明贯穿整本书把 NG 玻色子按经典（树级）近似处理是合理的。

利用微分几何语言，有效拉格朗日量（8.1）结构的分析大大简化。因此遵循下面表述需要熟悉附录 A 的内容。对细节不感兴趣的读者可在 8.1.4 节找到有效拉格朗日量领头部分（即 $s + t <= 2$ 的算符）的总结。

=== 8.1.1 标准非线性实现的回顾

我将简要回顾对称性的标准非线性实现，以便把形式体系的基本要素集中在一处供参考。必要时可在第 7 章找到更多细节。

陪集空间 $G\/H$ 上每一点都用相应陪集的代表元 $U(pi) in G$ 标记，其中 $pi^a$ 是 $G\/H$ 上的局域坐标（NG 场）。群 $G$ 在陪集空间上的作用于是可以通过左乘定义：

#eqn("8.2")[$ U(pi) ->^g U(pi'(pi, g)) = g U(pi) h(pi, g)^(-1) , $]

其中 $h(pi, g) in H$。代表元 $U(pi)$ 的选择不唯一，但可以选得使 $U(0) = e$，且任何 $g in H$ 通过共轭作用于 $U(pi)$：$U(pi) ->^g g U(pi) g^(-1)$。换言之，对任意 $g in H$，$h(pi, g) = g$ 与 $pi^a$ 无关。

$G$ 的生成元记作 $Q_(A,B,...)$。其中子集 $Q_(alpha,beta,...)$ 张成未破缺子群 $H$ 的李代数 $frak(h)$。$G$ 的其余破缺生成元记作 $Q_(a,b,...)$#footnote[基 $Q_(a,b,...)$ 应选得使其张成 $G$ 的李代数 $frak(g)$ 中携带 $H$ 表示的 $frak(g)\/frak(h)$ 子空间，因此 $frak(g) tilde.eq frak(h) plus frak(g)\/frak(h)$。]。李代数 $frak(g)$ 的结构由结构常数 $f_(A B)^C$ 通过 $[Q_A, Q_B] = i f_(A B)^C Q_C$ 固定。在无限接近单位元的群元素 $g approx e + i epsilon^A Q_A$ 作用下，（8.2）约化为

#eqn("8.3")[$ delta pi^a(pi, g) approx epsilon^A xi_A^a(pi) , quad h(pi, g) approx e + i epsilon^A k_A^alpha(pi) Q_alpha . $]

函数 $xi_A^a(pi)$ 定义 $G\/H$ 上的一组矢量场 $xi_A(pi) equiv xi_A^a(pi) partial\/partial pi^a$，其李括号重现 $frak(g)$ 的结构：

#eqn("8.4")[$ [xi_A, xi_B] = f_(A B)^C xi_C . $]

一个基本重要的对象是取值于 $frak(g)$ 的毛雷尔–嘉当（MC）形式

#eqn("8.5")[$ omega(pi) equiv -i U(pi)^(-1) dif U(pi) equiv omega^A(pi) Q_A . $]

它可以拆成属于子空间 $frak(h)$ 与 $frak(g)\/frak(h)$ 的部分：

#eqn("8.6")[$ omega equiv omega_parallel + omega_perp , quad omega_parallel equiv omega^alpha Q_alpha , quad omega_perp equiv omega^a Q_a . $]

MC 形式的分量 $omega^A$ 与矢量场 $xi^A$ 在良定义意义下相互对偶。它们的精确关系由恒等式

#eqn("8.7")[$ iota_(xi^A) omega^alpha = nu_A^alpha - k_A^alpha , quad iota_(xi^A) omega^a = nu_A^a $]

表达，其中矩阵函数 $nu_A^B(pi)$ 由共轭

#eqn("8.8")[$ U(pi)^(-1) Q_A U(pi) equiv nu_A^B(pi) Q_B $]

定义。

在 $G$ 下，MC 形式的未破缺部分与破缺部分变换为

#eqn("8.9")[$ omega_parallel(pi) ->^g omega_parallel(pi'(pi, g)) = h(pi, g) omega_parallel(pi) h(pi, g)^(-1) - i h(pi, g) dif h(pi, g)^(-1) , \
  quad omega_perp(pi) ->^g omega_perp(pi'(pi, g)) = h(pi, g) omega_perp(pi) h(pi, g)^(-1) . $]

用微分几何语言，$G\/H$ 上张量场的无穷小对称变换由沿矢量场 $xi^A$ 的李导数给出。结合（8.3）与（8.9）因而对应于

#eqn("8.10")[$ cal(L)_(xi^A) omega^alpha = -f_(beta gamma)^alpha k_A^beta omega^gamma - dif k_A^alpha , quad cal(L)_(xi^A) omega^a = -f_(beta c)^a k_A^beta omega^c . $]

最后，MC 1-形式的外微分由 MC 方程 $dif omega^A = (1\/2) f_(B C)^A omega^B and omega^C$ 表达。用 MC 形式的 $omega_parallel$ 与 $omega_perp$ 分量表示，它分解为

#eqn("8.11")[$ dif omega^alpha = 1/2 f_(beta gamma)^alpha omega^beta and omega^gamma + 1/2 f_(b c)^alpha omega^b and omega^c , quad dif omega^a = f_(beta c)^a omega^beta and omega^c + 1/2 f_(b c)^a omega^b and omega^c . $]

=== 8.1.2 带两个空间或两个时间导数的拉格朗日量

有效作用量在对称群 $G$ 下不变要求拉格朗日量（密度）是准不变的，即不变至多相差一个表面项。本部分涵盖的内部对称变换不涉及 NG 场的任何导数。这意味着有效拉格朗日量（8.1）的所有不同部分 $cal(L)_("eff")^((s, t))$ 必须分别准不变。无导数部分 $cal(L)_("eff")^((0, 0))$ 必须严格 $G$ 不变；它在 $G$ 下的变分不能是任何局域算符的导数#footnote[原则上 $cal(L)_("eff")^((0, 0))$ 在 $G$ 下的变分可以是与场无关的常数。然而这只有在 $cal(L)_("eff")^((0, 0))$ 是线性于 $pi^a$ 的快子算符时才能发生。为使 EFT 微扰良定义，这类算符必须丢弃。]。然而要求 $cal(L)_(xi^A) cal(L)_("eff")^((0, 0)) = xi_A^a partial cal(L)_("eff")^((0, 0))\/partial pi^a = 0$，只留下常数的、与 $pi^a$ 无关的 $cal(L)_("eff")^((0, 0))$ 作为唯一选项。因此有效拉格朗日量的导数展开从至少一个导数的算符开始。只有单个空间导数被旋转不变性禁止，因此对任何 $t >= 0$ 有 $cal(L)_("eff")^((1, t)) = 0$。于是 $s + t <= 2$ 所剩的唯一选项是 $(0, 1)$、$(0, 2)$ 与 $(2, 0)$。带一个时间导数的拉格朗日量 $cal(L)_("eff")^((0, 1))$ 将在 8.1.3 节分析。这里关注 $cal(L)_("eff")^((2, 0))$ 与 $cal(L)_("eff")^((0, 2))$，它们结果更容易理解，因而构成好的起点。

时空平移与空间旋转下的不变性把双导数拉格朗日量限制为一般形式

#eqn("8.12")[$ cal(L)_("eff")^((2, 0)) = -1/2 g_(a b)(pi) nabla pi^a dot nabla pi^b - 1/2 b_(a b)(pi) epsilon_(r s) partial_r pi^a partial_s pi^b , quad cal(L)_("eff")^((0, 2)) = 1/2 overline(g)_(a b)(pi) dot(pi)^a dot(pi)^b , $]

其中 $b_(a b)(pi)$、$g_(a b)(pi)$ 与 $overline(g)_(a b)(pi)$ 是 $G\/H$ 上某些函数。注意 $b_(a b)$ 项只能存在于 $d = 2$ 空间维。此外，从一开始就丢弃了含 $pi^a$ 二阶导数的算符，因为通过分部积分可把它们化为（8.12）的形式。

$g_(a b)$ 与 $overline(g)_(a b)$ 项必须严格 $G$ 不变。确实，假如譬如 $g_(a b)$ 项在无穷小变换下产生表面项，它必须具有形式 $nabla dot [f_a(pi) nabla pi^a]$。但那必然包含原拉格朗日量中不存在的 $pi^a$ 二阶导数。这一论证不适用于 $b_(a b)$ 项，它在空间导数中反对称。不过在那种情况下，可能的准不变性可以因物理原因被忽略。也就是说，$b_(a b)$ 项对正则哈密顿量密度有贡献，其仅仅是准不变将意味着 EFT 的能量密度不良定义。总之，$cal(L)_("eff")^((2, 0))$ 与 $cal(L)_("eff")^((0, 2))$ 都必须在对称群 $G$ 下严格不变。

让我们看看严格 $G$ 不变性告诉我们关于函数 $g_(a b)(pi)$ 的什么。后者在 $G\/H$ 上给出一个对称二阶张量场：

#eqn("8.13")[$ g(pi) equiv g_(a b)(pi) dif pi^a ⊙ dif pi^b . $]

我们知道 MC 形式的破缺分量 $omega^a(pi)$ 提供 $G\/H$ 余切空间（余标架）的基；详细论证见 7.4 节。在这个基中，张量 $g(pi)$ 可以展开为

#eqn("8.14")[$ g(pi) = kappa_(a b)(pi) omega^a(pi) ⊙ omega^b(pi) , $]

其中分量 $kappa_(a b)(pi)$ 是 $G\/H$ 上某些尚未知的函数。利用（8.10），容易计算沿 $xi^A$ 的李导数：

#eqn("8.15")[$ cal(L)_(xi^A) g = (cal(L)_(xi^A) kappa_(a b) - kappa_(c b) f_(beta a)^c k_A^beta - kappa_(a c) f_(beta b)^c k_A^beta) omega^a ⊙ omega^b . $]

严格 $G$ 不变性要求于是导致对 $kappa_(a b)$ 的以下条件：

#eqn("8.16")[$ k_A^beta (f_(beta a)^c kappa_(c b) + f_(beta b)^c kappa_(a c)) = xi_A^c (partial kappa_(a b))/(partial pi^c) . $]

现在方便地采用指数参数化

#eqn("8.17")[$ U(pi) = exp(i pi^a Q_a) , $]

其中 $xi_A^a(pi) = delta_A^a + cal(O)(pi)$，$k_A^alpha(pi) = delta_A^alpha + cal(O)(pi)$，参见（7.41）。通过在（8.16）中把指标 $A$ 依次取为未破缺指标与破缺指标，得到 $G\/H$ 原点的以下初始条件：

#eqn("8.18")[$ (f_(alpha a)^c kappa_(c b) + f_(alpha b)^c kappa_(a c))|_(pi = 0) = 0 , quad ((partial kappa_(a b))/(partial pi^c))|_(pi = 0) = 0 . $]

对固定破缺指标 $A$，（8.16）可以看作常微分方程，沿通过 $G\/H$ 原点的 $xi_A$ 积分曲线唯一确定 $kappa_(a b)(pi)$。我们得出结论：$kappa_(a b)$ 必须是常数，且受约束

#eqn("8.19")[$ f_(alpha a)^c kappa_(c b) + f_(alpha b)^c kappa_(a c) = 0 . $]

这等价于要求 $kappa_(a b)$ 是在未破缺子群 $H$ 伴随作用下不变的常数张量。

同样的推理原样适用于任何仅由 MC 形式破缺部分 $omega_perp$ 构造的 $G$ 不变算符。因此，与 $G$ 不变性一致，函数 $b_(a b)(pi)$、$g_(a b)(pi)$ 与 $overline(g)_(a b)(pi)$ 能取的最一般形式是

#eqn("8.20")[$ b_(a b)(pi) = lambda_(c d) omega_a^c(pi) omega_b^d(pi) , quad g_(a b)(pi) = kappa_(c d) omega_a^c(pi) omega_b^d(pi) , quad overline(g)_(a b)(pi) = overline(kappa)_(c d) omega_a^c(pi) omega_b^d(pi) . $]

常数矩阵 $lambda_(a b)$、$kappa_(a b)$ 与 $overline(kappa)_(a b)$ 都是在 $H$ 伴随作用下不变张量。在指数参数化（8.17）中，$omega_b^a(pi) = delta_b^a + cal(O)(pi)$，因此 $lambda_(a b) = b_(a b)(0)$，$kappa_(a b) = g_(a b)(0)$，$overline(kappa)_(a b) = overline(g)_(a b)(0)$。

为使 NG 场动能项具有正确符号，对称矩阵 $kappa_(a b)$ 与 $overline(kappa)_(a b)$ 应为正定。因此 $g(pi)$ 及其表亲 $overline(g)(pi)$ 都构成 $G\/H$ 上的 $G$ 不变黎曼度规。这两个度规原则上相互独立。然而当 $G$ 紧致半单且所有破缺生成元 $Q_a$ 张成 $H$ 的单个不可约多重态时，舒尔引理要求 $kappa_(a b), overline(kappa)_(a b)$ 彼此成正比。度规 $g(pi)$ 与 $overline(g)(pi)$ 于是相差整体因子相等。

#example("8.1", [
  假设对称群 $G$ 完全破缺。那么矩阵 $kappa_(a b)$、$overline(kappa)_(a b)$、$lambda_(a b)$ 不受对称性约束，唯一物理要求是 $kappa_(a b)$ 与 $overline(kappa)_(a b)$ 正定。然而这并不意味着在 $G\/{e} tilde.eq G$ 上构造 NG 玻色子 EFT 时，必须使用任意秩为 $"dim" G$ 的耦合矩阵。通过在 $G$ 上明智地选择坐标 $pi^a$，可以减少独立参数数目。在机械系统小振动理论 [3] 中，已知两个二次型（至少其中一个正定）可以同时对角化。因此总可以假定譬如 $kappa_(a b) = delta_(a b)$，并且 $overline(kappa)_(a b)$ 对角且正定。只需记住这种简单性是特定坐标选择而非对称性的结果。这可能限制对陪集空间原本任意的参数化选择。
])

=== 8.1.3 带一个时间导数的拉格朗日量

带一个时间导数的有效拉格朗日量部分一般读作

#eqn("8.21")[$ cal(L)_("eff")^((0, 1)) = c_a(pi) dot(pi)^a . $]

函数 $c_a(pi)$ 在 $G\/H$ 上局域定义 1-形式 $c(pi) equiv c_a(pi) dif pi^a$。$cal(L)_("eff")^((0, 1))$ 在 $G$ 作用下准不变性的要求于是等价于

#eqn("8.22")[$ cal(L)_(xi^A) c = dif overline(c)_A , $]

其中 $overline(c)_A(pi)$ 是 $G\/H$ 上一组局域函数（0-形式）。利用李导数与外微分对易这一事实，可推出 $cal(L)_(xi^A)(dif c) = dif(cal(L)_(xi^A) c) = dif(dif overline(c)_A) = 0$。因此 $dif c(pi)$ 是 $G\/H$ 上严格 $G$ 不变的闭 2-形式。严格 $G$ 不变性要求

#eqn("8.23")[$ dif c(pi) = 1/2 sigma_(a b) omega^a(pi) and omega^b(pi) , $]

其中 $sigma_(a b)$ 是在 $H$ 伴随作用下不变的常数反对称矩阵。这由与我上面推导（8.20）相同的论证得到。

然而并非每个 $H$ 不变矩阵 $sigma_(a b)$ 都可行，因为 2-形式 $dif c(pi)$ 还必须闭。利用（8.11），$dif c(pi)$ 的闭性等价于

#eqn("8.24")[$ f_(alpha a)^c sigma_(c b) + f_(alpha b)^c sigma_(a c) = 0 , quad f_(a b)^d sigma_(c d) + f_(b c)^d sigma_(a d) + f_(c a)^d sigma_(b d) = 0 . $]

前一个条件只是重申 $sigma_(a b)$ 的 $H$ 不变性。后者构成必须处理的新约束。我将无法给出对 $sigma_(a b)$ 代数条件因而对 $cal(L)_("eff")^((0, 1))$ 一般解的完全显式解。不过即使没有显式解，也能走得很远。首先注意（8.24）是关于 $sigma_(a b)$ 的线性方程组。在结构常数已知的具体情形中，可以用初等线性代数找出（8.24）解空间。其次，我们可以做得更好，把 $sigma_(a b)$ 的可能解与李群 $G, H$ 及其李代数 $frak(g), frak(h)$ 的结构联系起来。

在参数化（8.17）中，$dif c(pi) = (1\/2)[sigma_(a b) + cal(O)(pi)] dif pi^a and dif pi^b$。因此相应拉格朗日量可以按 NG 场幂次展开为

#eqn("8.25")[$ cal(L)_("eff")^((0, 1)) = 1/2 sigma_(a b) pi^a partial_0 pi^b + cal(O)(pi^3) . $]

遵循 6.3.2 节论证，矩阵 $sigma_(a b)$ 可以与破缺生成元对易子的一组真空期望值（VEV）相联系：

#eqn("8.26")[$ sigma_(a b) = i lim_(V -> infinity) (chevron.l [Q_a, Q_b] chevron.r)/V . $]

有可能系统希尔伯特空间上对称群 $G$ 的表示具有中心扩张。让我们把对称生成元的扩张交换关系写成 $[Q_A, Q_B] = i f_(A B)^C Q_C + i V z_(A B)$，其中 $z_(A B)$ 是中心电荷密度。于是得到

#eqn("8.27")[$ sigma_(a b) = -f_(a b)^C lim_(V -> infinity) (chevron.l Q_C chevron.r)/V - chevron.l z_(a b) chevron.r . $]

我们得出结论：$sigma_(a b)$ 的可能解直接反映对称生成元的李代数，包括可能的中心扩张。总是存在的一类（8.24）解是

#eqn("8.28")[$ sigma_(a b) = -f_(a b)^C sigma_C quad "such that" quad f_(alpha B)^A sigma_A = 0 . $]

后者约束再次表达常数张量 $sigma_A$ 在 $H$ 伴随作用下的不变性。此解对应于（中心电荷的 VEV 为零），此时 $sigma_A$ 可以解释为基态中 $Q_A$ 的密度。$sigma_A$ 的 $H$ 不变性直接来自基态的 $H$ 不变性。对这一类解，利用 MC 方程（8.11）容易积分（8.23），得到

#eqn("8.29")[$ c(pi) = -sigma_A omega^A(pi) quad "or" quad cal(L)_("eff")^((0, 1)) = -sigma_A omega_a^A(pi) dot(pi)^a , $]

至多相差加上闭 1-形式（表面项）。$cal(L)_("eff")^((0, 1))$ 在 $G$ 无穷小变换下的变分现在可以借助（8.10）计算：

#eqn("8.30")[$ cal(L)_(xi^A) c = -sigma_B cal(L)_(xi^A) omega^B = sigma_B (f_(alpha C)^B k_A^alpha omega^C + delta_alpha^B dif k_A^alpha) = dif(sigma_alpha k_A^alpha) , $]

最后一步使用了由（8.28）得 $sigma_B f_(alpha C)^B = 0$。正比于 $sigma_a$ 的算符严格 $G$ 不变。因此拉格朗日量仅仅准不变要求非零 $sigma_alpha$，即基态中未破缺电荷的非零 VEV。

#example("8.2", [
  在铁磁体中，$G\/H tilde.eq S U(2)\/U(1) tilde.eq S^2$。在整体因子意义下，$S^2$ 上存在唯一闭且 $G$ 不变的 2-形式，由体积（面积）形式提供。用球面的单位矢量参数化，它正比于 $epsilon_(i j k) n^i dif n^j and dif n^k$，参见例子 A.7。解（8.28）来自铁磁基态中的非零磁化，对应于未破缺 $U(1)$ 子群生成元的非零 VEV。我将在 9.2 节给出铁磁体 $cal(L)_("eff")^((0, 1))$ 的显式形式。
])

当对称群 $G$ 半单时，其李代数 $frak(g)$ 不能有任何非平凡中心电荷（[1] 2.7 节）。于是（8.29）是 1-形式 $c(pi)$ 及相应拉格朗日量 $cal(L)_("eff")^((0, 1))$ 的唯一可能解。对非半单的 $G$，可能存在 $z_(a b)$ 非零的解。

#example("8.3", [
  考虑陪集空间 $G\/H tilde.eq U(1) times U(1)\/{e} tilde.eq T^2$。此时对称群阿贝尔，条件（8.24）平凡满足。在整体因子意义下，存在唯一秩 2 反对称张量 $sigma_(a b) = epsilon_(a b)$。按（8.27），它必然来自 $G$ 的李代数 $frak(g)$ 的中心扩张。在指数参数化（8.17）中，$omega^a(pi) = dif pi^a$，导致 $c(pi) = (1\/2) epsilon_(a b) pi^a dif pi^b$。正如预期，它仅在 $G$ 作用下准不变。注意 NG 场 $pi^a$ 是环面 $T^2$ 上只局域定义的角度变量，1-形式 $c(pi)$ 也如此。在整个陪集空间上全局良定义的只有 $G$ 不变 2-形式 $dif c(pi)$。
])

为结束 $cal(L)_("eff")^((0, 1))$ 的分析，让我们看看在什么条件下可以预期它在 $G$ 变换下实际平移一个表面项。如果 $cal(L)_("eff")^((0, 1))$ 严格 $G$ 不变，它必然取形式

#eqn("8.31")[$ cal(L)_("eff")^((0, 1)) = -sigma_b omega_a^b(pi) dot(pi)^a , $]

其中常数 $sigma_a$ 是 $H$ 不变的，即 $f_(alpha a)^b sigma_b = 0$。这是通过直接施加约束 $cal(L)_(xi^A)(sigma_a omega^a) = 0$ 得到的。相应闭 2-形式于是为

#eqn("8.32")[$ dif c = -sigma_a dif omega^a = -1/2 sigma_a f_(b c)^a omega^b and omega^c , $]

即 $sigma_(a b) = -f_(a b)^c sigma_c$。因此准不变拉格朗日量 $cal(L)_("eff")^((0, 1))$ 与满足（8.24）但不能写成 $sigma_(a b) = -f_(a b)^c sigma_c$（对某个 $H$ 不变张量 $sigma_a$）的反对称矩阵 $sigma_(a b)$ 一一对应。这样的反对称矩阵张成 $G$ 相对子代数 $frak(h)$ 的所谓第二李代数上同调。浅显介绍与进一步文献见 [4] 第 3 节。

#example("8.4", [
  当 $G$ 对称性完全自发破缺时，（8.24）中只有第二个条件保留。在这种情况下，$sigma_(a b)$ 的非平凡解（即不能写成 $sigma_(a b) = -f_(a b)^c sigma_c$ 的解）与中心电荷 $z_(a b)$ 一一对应。两者都由 $frak(g)$ 的第二李代数上同调分类。
])

=== 8.1.4 最低阶有效拉格朗日量概览

让我总结迄今所得。所作基本假定是：内部对称群 $G$ 自发破缺到子群 $H$，但连续时空平移与空间旋转对称性保持完整。于是在 $d >= 2$ 空间维中，有效拉格朗日量中至多含 NG 场两个导数的部分取一般形式

#eqn("8.33")[$ cal(L)_("eff")^((0, 1)) = c_a(pi) dot(pi)^a , quad cal(L)_("eff")^((2, 0)) = -1/2 kappa_(c d) omega_a^c(pi) omega_b^d(pi) nabla pi^a dot nabla pi^b \
  quad - 1/2 lambda_(c d) omega_a^c(pi) omega_b^d(pi) epsilon_(r s) partial_r pi^a partial_s pi^b , \
  quad cal(L)_("eff")^((0, 2)) = 1/2 overline(kappa)_(c d) omega_a^c(pi) omega_b^d(pi) dot(pi)^a dot(pi)^b . $]

这里 $kappa_(a b)$ 与 $overline(kappa)_(a b)$ 是常数对称 $H$ 不变矩阵：

#eqn("8.34")[$ f_(alpha a)^c kappa_(c b) + f_(alpha b)^c kappa_(a c) = 0 , quad f_(alpha a)^c overline(kappa)_(c b) + f_(alpha b)^c overline(kappa)_(a c) = 0 . $]

同样，$lambda_(a b)$ 是在 $H$ 下不变的常数反对称矩阵：

#eqn("8.35")[$ f_(alpha a)^c lambda_(c b) + f_(alpha b)^c lambda_(a c) = 0 . $]

$lambda_(a b)$ 项只能存在于 $d = 2$ 空间维。在洛伦兹不变系统的特殊情形中，$cal(L)_("eff")^((0, 1))$ 与 $cal(L)_("eff")^((2, 0))$ 中的 $lambda_(a b)$ 项都被禁止。此外，在光速取为 1 的约定下 $kappa_(a b) = overline(kappa)_(a b)$。至多含两个导数的整个有效拉格朗日量于是收缩为单项：

#eqn("8.36")[$ cal(L)_("eff")^((2)) = 1/2 kappa_(c d) omega_a^c(pi) omega_b^d(pi) partial_mu pi^a partial^mu pi^b . $]

$cal(L)_("eff")^((2, 0))$ 与 $cal(L)_("eff")^((0, 2))$ 都严格 $G$ 不变。另一方面，$cal(L)_("eff")^((0, 1))$ 可能仅准不变。$G\/H$ 上的函数 $c_a(pi)$ 受 2-形式 $dif c equiv dif(c_a dif pi^a) = (partial c_b\/partial pi^a) dif pi^a and dif pi^b$ 闭且 $G$ 不变的要求约束。这意味着

#eqn("8.37")[$ dif c(pi) = 1/2 sigma_(c d) omega_a^c(pi) omega_b^d(pi) dif pi^a and dif pi^b , $]

其中 $sigma_(a b)$ 是受条件

#eqn("8.38")[$ f_(alpha a)^c sigma_(c b) + f_(alpha b)^c sigma_(a c) = 0 , quad f_(a b)^d sigma_(c d) + f_(b c)^d sigma_(a d) + f_(c a)^d sigma_(b d) = 0 $]

约束的常数反对称矩阵。严格 $G$ 不变的拉格朗日量 $cal(L)_("eff")^((0, 1))$ 取形式

#eqn("8.39")[$ cal(L)_("eff")^((0, 1)) = -sigma_b omega_a^b(pi) dot(pi)^a , quad "where" quad f_(alpha a)^b sigma_b = 0 . $]

此时 $c_a(pi) = -sigma_b omega_a^b(pi)$，$sigma_(a b) = -f_(a b)^c sigma_c$。一般地，1-形式 $c(pi)$ 由（8.37）因而由 $sigma_(a b)$ 确定，至多相差加上闭 1-形式 $c(pi) -> c(pi) + dif tilde(c)(pi)$。这样的平移只把拉格朗日量改变一个全时间导数：

#eqn("8.40")[$ cal(L)_("eff")^((0, 1)) -> cal(L)_("eff")^((0, 1)) + (partial tilde(c)(pi))/(partial pi^a) dot(pi)^a = cal(L)_("eff")^((0, 1)) + (dif tilde(c)(pi))/(dif t) , $]

因而不影响低能 EFT 的动力学。

让我用一些关于有效拉格朗日量拓扑方面的评论结束概览。首先，MC 形式的破缺部分 $omega_perp$ 在陪集空间 $G\/H$ 上全局良定义。这是因为它提供余标架，与实现 $G$ 在 $G\/H$ 上作用的矢量场构成的标架对偶。有效拉格朗日量（8.33）中所有严格 $G$ 不变的部分都由 $omega^a(pi)$ 的乘积与常数张量系数构造。因此所有这些部分自身在 $G\/H$ 上全局良定义，即使其显式形式可能依赖局域坐标 $pi^a$。特别地，$kappa_(a b)$、$overline(kappa)_(a b)$ 项对应于 $G\/H$ 上 $G$ 不变黎曼度规。

另一方面，$cal(L)_("eff")^((0, 1))$ 的全局存在性不由我们的构造保证。问题只可能在 $cal(L)_("eff")^((0, 1))$ 仅准不变时出现；否则适用于 $cal(L)_("eff")^((2, 0))$ 与 $cal(L)_("eff")^((0, 2))$ 的同样论证成立。准不变拉格朗日量 $cal(L)_("eff")^((0, 1))$ 由 $frak(g)$ 相对子代数 $frak(h)$ 的第二李代数上同调分类。若群 $G$ 紧致连通且子群 $H$ 闭连通，则该相对李代数上同调同构于 $G\/H$ 的第二德·拉姆上同调（[5] 定理 7.4）。上同调非平凡的 $sigma_(a b)$ 于是保证 2-形式 $dif c$ 闭但不恰当。结果，1-形式 $c(pi)$ 不能从局域坐标片延拓到整个陪集空间。

#example("8.5", [
  让我们对比陪集空间 $G\/H tilde.eq G\/{e}$，分别取 $G tilde.eq U(1) times U(1)$ 与 $G tilde.eq RR times RR$。它们具有相同李代数 $frak(g), frak(h)$，拥有第二（相对）李代数上同调的单生成元 $sigma_(a b) = epsilon_(a b)$。单导数拉格朗日量 $cal(L)_("eff")^((0, 1)) = (1\/2) epsilon_(a b) pi^a partial_0 pi^b$ 在两种情形下都在 $G$ 下准不变。\
  第一种情形 $G\/H tilde.eq U(1) times U(1) tilde.eq T^2$。2-形式 $dif c(pi)$ 正比于环面上的体积形式，构成 $T^2$ 第二德·拉姆上同调的单生成元。这与 $G$ 紧致连通因而两个上同调群必然同构的事实一致。拉格朗日量 $cal(L)_("eff")^((0, 1))$ 显然在 $T^2$ 上不是全局良定义的，因为场 $pi^a$ 不是。\
  另一方面，第二种情形 $G\/H tilde.eq RR^2$。在欧几里得平面中，庞加莱引理成立，第二德·拉姆上同调平凡。相应地，$cal(L)_("eff")^((0, 1))$ 全局良定义，因为现在 $pi^a$ 不过是平面中两个笛卡尔坐标。
])

#notebox[
  吹毛求疵者可能反对说，一个在陪集空间上并非处处良定义的拉格朗日量使整个 EFT 不良定义。然而在经典场论中，人们主要只关心 EoM。后者只通过组合 $partial c_b\/partial pi^a - partial c_a\/partial pi^b$ 涉及函数 $c_a(pi)$，即只依赖 $dif c(pi)$。因此与拉格朗日量不同，经典 EoM 在 $G\/H$ 上全局良定义。\
  量子理论中的情形大不相同，因为我们需要能对陪集空间上所有场构型作泛函积分。幸运的是，我们其实不需要拉格朗日量 $cal(L)_("eff")[pi]$ 甚至作用量 $S_("eff")$ 良定义。应当无歧义的只是相位因子 $exp(i S_("eff"))$。为确保这一点，需要用一组坐标片覆盖陪集空间，并分段积分定义作用量。详细分析远超出本书范围。好奇的读者会在 [6] 中找到更多细节与进一步文献，该文提出用基于同调的方法对作用量中拓扑项作现代分类。这里我只不加证明地陈述：一致性与 $G$ 不变性要求满足所谓曼顿条件：对实现 $G$ 在 $G\/H$ 上作用的所有矢量场 $xi^A$，1-形式 $iota_(xi^A)(dif c)$ 必须是恰当的。这比上面使用的 $dif c$ 的 $G$ 不变性更强，后者只意味着 $iota_(xi^A)(dif c)$ 闭。当 $G\/H$ 的第一德·拉姆上同调平凡时，我们的 $cal(L)_("eff")^((0, 1))$ 自动满足曼顿条件。例如当 $G$ 紧致单连通且 $H$ 连通时就是如此；参见例子 A.28。
]

== 8.2 从背景规范不变性构造有效拉格朗日量

本节我将换挡，概述构造 SSB 有效拉格朗日量的另一种方法。它基于一个技术假定，该假定排除了 8.1 节方法涵盖的一些较奇特理论，特别是具有对称代数中心扩张的系统。作出这一牺牲的回报是可能有效作用量贡献的分类大大简化。我们需要的只是初等场论，无需借助微分几何。这里介绍的方法由 Leutwyler [7, 8] 开创，我将大体遵循 [9] 的教学式叙述。

生成泛函形式体系构成经典与量子场论中重要工具的武库。在此框架中，把给定理论耦合到一组经典外部（或背景）场，随后（哪怕只是形式上）对动力学自由度积分。理论的物理性质编码在所得背景场生成泛函中。形式体系介绍见 [10] 第 16 章。

原则上，可以任意选择背景。不过在存在连续内部对称群 $G$ 时，方便地引入一组背景规范场 $A_mu^A$，每个 $G$ 的生成元 $Q_A$ 对应一个。它们可以聚集成矩阵值规范场 $A_mu equiv A_mu^A Q_A$。这里所作重要技术假定是对称性在 $G$ 下是可规范化的。也就是说，可以添加规范场使得系统的生成泛函 $W\{A\}$#footnote[遵循 [7, 8]，用大括号表示泛函的自变量；方括号保留给场及其导数的局域函数。]在规范变换

#eqn("8.41")[$ A_mu ->^g T_g A_mu equiv g A_mu g^(-1) + i g partial_mu g^(-1) $]

下不变。

#example("8.6", [
  考虑一组（不必是标量）场 $phi^i$ 的理论，其拉格朗日量密度 $cal(L)[phi]$ 在线性表示 $phi^i ->^g R(g)^i_j phi^j$ 下严格不变。这样的拉格朗日量总可以通过把 $phi^i$ 的导数替换为规范协变导数
  #eqn("8.42")[$ partial_mu phi^i -> (delta^i_j partial_mu - i R(A_mu)^i_j) phi^j $]
  而变为在 $phi^i$ 与（8.41）同时局域变换下不变。为断言生成泛函 $W\{A\}$ 的规范不变性，仍需检查泛函积分测度在 $phi^i$ 的局域变换下不变。那将表明存在反常。一般而言，假定 $W\{A\}$ 的规范不变性本质上相当于不存在反常或其他规范化的障碍。
])

对称性的线性实现是微观场论模型的典型特征。那里通常可以显式检查生成泛函规范不变性的假定是否满足。NG 玻色子的低能 EFT 在耦合到相同外部场时，应当重现相同的生成泛函。换言之，我们预期有效作用量 $S_("eff")\{pi\} = integral d^D x cal(L)_("eff")[pi]$ 可以替换为“规范化”作用量 $S_("eff")\{pi, A\} = integral d^D x cal(L)_("eff")[pi, A]$，使得

#eqn("8.43")[$ e^(i W{A\}) = integral cal(D) pi exp[i S_("eff")\{pi, A\}] . $]

Leutwyler [7] 证明，$W\{A\}$ 的规范不变性足以确保有效作用量 $S_("eff")\{pi, A\}$ 在 NG 场与规范场的联合局域变换（8.2）与（8.41）下不变。（8.2）的局域性通过允许其中 $g$ 像（8.41）那样任意依赖时空坐标实现。

#notebox[
  人们常忽略这一细节而直接假定有效作用量 $G$ 不变。我在 8.1 节也这样做了。因此值得强调，这是微观层次确立的生成泛函性质的后果。证明是技术性的，读者可参阅 [7]。
]

我们已经把分类可能 $G$ 不变作用量 $S_("eff")\{pi\}$ 的问题替换为构造局域 $G$ 不变作用量 $S_("eff")\{pi, A\}$ 的问题。这如何使任务更容易？简言之，容易得多。现在我将通过一系列简单步骤说明，寻找所有可能规范化作用量 $S_("eff")\{pi, A\}$ 的问题如何可以化为群论练习。如有需要，随后总可以丢弃背景规范场，从而恢复 8.1 节的大部分结果。但规范化作用量实际上携带更多信息，因为它告诉我们 EFT 如何响应某些外部微扰。

=== 8.2.1 构造有效作用量的方法

第一步，利用规范不变性消除作用量对 NG 场的显式依赖。也就是说，令 $g = U(pi)^(-1)$ 得到

#eqn("8.44")[$ S_("eff")\{pi, A\} = S_("eff")\{0, T_(U(pi)^(-1)) A\} . $]

结合（8.2）与（8.41），我们发现复合场 $T_(U(pi)^(-1)) A_mu$ 在 $G$ 的局域作用下变换为

#eqn("8.45")[$ T_(U(pi)^(-1)) A_mu ->^g T_(U(pi'(pi, g))^(-1)) T_g A_mu = T_(h(pi, g)) T_(U(pi)^(-1)) A_mu . $]

这是 $T_(U(pi)^(-1)) A_mu$ 在 $H$ 下局域变换的特殊情形。因此，局域 $G$ 不变的规范化作用量 $S_("eff")\{pi, A\}$ 与 $T_(U(pi)^(-1)) A_mu$ 的局域 $H$ 不变泛函一一对应。

让我们更仔细地看这个复合场。由（8.41），

#eqn("8.46")[$ T_(U(pi)^(-1)) A_mu = U(pi)^(-1) A_mu U(pi) + i U(pi)^(-1) partial_mu U(pi) = i U(pi)^(-1) (partial_mu - i A_mu) U(pi) . $]

除整体符号外，这恰是 MC 形式（8.5）的规范化版本。把规范场变为 1-形式 $A equiv A_mu dif x^mu$，并通过#footnote[这里稍微滥用记号。规范场 $A$ 是时空上的 1-形式。为使 $Omega(pi, A)$ 也是时空上良定义 1-形式，MC 形式 $omega(pi)$ 必须被映射 $pi^a : x -> pi^a(x)$ 拉回。]

#eqn("8.47")[$ Omega(pi, A) equiv Omega_mu^A(pi, A) Q_A dif x^mu equiv -T_(U(pi)^(-1)) A = -i U(pi)^(-1) (dif - i A) U(pi) $]

定义规范化 MC 形式，可以使类比显式。这个取值于 $frak(g)$ 的 1-形式可以再次拆成未破缺与破缺部分 $Omega = Omega_parallel + Omega_perp$。它们在 $G$ 局域作用下继承变换规则（8.9）：

#eqn("8.48")[$ Omega_parallel(pi, A) ->^g Omega_parallel(pi', A') = h(pi, g) Omega_parallel(pi, A) h(pi, g)^(-1) - i h(pi, g) dif h(pi, g)^(-1) , \
  quad Omega_perp(pi, A) ->^g Omega_perp(pi', A') = h(pi, g) Omega_perp(pi, A) h(pi, g)^(-1) . $]

第二步是认识到可以暂时忘掉 $Omega_parallel, Omega_perp$ 用 NG 场 $pi^a$ 与规范场 $A_mu^A$ 表示的起源。为构造有效作用量，我们需要的只是 $-Omega_parallel$ 像 $H$ 的规范场一样变换，而 $Omega_perp$ 在 $H$ 伴随作用下线性变换。一旦找到局域 $H$ 不变作用量 $S_("eff")\{Omega_parallel, Omega_perp\}$，就可以用（8.47）重构对 $pi^a, A_mu^A$ 的依赖。现在通过对 $Omega_parallel$ 与 $Omega_perp$ 变分作用量定义两个新矢量场：

#eqn("8.49")[$ J_alpha^mu[Omega_parallel, Omega_perp] equiv (delta S_("eff")\{Omega_parallel, Omega_perp\})/(delta Omega_mu^alpha) , quad Sigma_a^mu[Omega_parallel, Omega_perp] equiv (delta S_("eff")\{Omega_parallel, Omega_perp\})/(delta Omega_mu^a) . $]

尽管 $Omega_parallel$ 与 $Omega_perp$ 变换性质不同，$J_alpha^mu$ 与 $Sigma_a^mu$ 都在 $H$ 伴随作用下线性变换。这是辅助陈述，详细证明请读者参阅 [9] 附录 C。主要信息是构造这样的协变变换对象直截了当，一旦做到，就能重构作用量。

为此引入实缩放参数 $u, v$。由（8.49）可得

#eqn("8.50")[$ (partial S_("eff")\{u Omega_parallel, v Omega_perp\})/(partial u) = integral d^D x Omega_mu^alpha(x) J_alpha^mu[u Omega_parallel, v Omega_perp](x) , quad (partial S_("eff")\{u Omega_parallel, v Omega_perp\})/(partial v) = integral d^D x Omega_mu^a(x) Sigma_a^mu[u Omega_parallel, v Omega_perp](x) . $]

不失一般性令 $S_("eff")\{0, 0\} = 0$，则完整作用量通过沿图 8.1 所示 $u v$ 空间路径积分得到：

#eqn("8.51")[$ S_("eff")\{Omega_parallel, Omega_perp\} = integral d^D x integral_0^1 dif u Omega_mu^alpha(x) J_alpha^mu[u Omega_parallel, 0](x) + integral d^D x integral_0^1 dif v Omega_mu^a(x) Sigma_a^mu[Omega_parallel, v Omega_perp](x) . $]

等价地，有效拉格朗日量 $cal(L)_("eff")[Omega_parallel, Omega_perp]$ 可以分成两部分 $cal(L)_("eff")[Omega_parallel, Omega_perp] = cal(L)_("CS")[Omega_parallel] + cal(L)_("inv")[Omega_parallel, Omega_perp]$，使得

#eqn("8.52")[$ cal(L)_("CS")[Omega_parallel] = integral_0^1 dif u Omega_mu^alpha J_alpha^mu[u Omega_parallel, 0] , quad cal(L)_("inv")[Omega_parallel, Omega_perp] = integral_0^1 dif v Omega_mu^a Sigma_a^mu[Omega_parallel, v Omega_perp] . $]

作为 $Omega_mu^a$ 与 $Sigma_a^mu$ 线性变换性质的后果，$cal(L)_("inv")[Omega_parallel, Omega_perp]$ 在 $G$ 的局域作用下严格不变。有效拉格朗日量中可能的准不变贡献位于 $cal(L)_("CS")[Omega_parallel]$ 部分，它只依赖取值于 $frak(h)$ 的规范场 $-Omega_parallel$。我将称这部分为陈–西蒙斯（CS），因为它类似规范群为 $H$ 的 CS 理论。

重构有效拉格朗日量的策略现在如下。拉格朗日量的规范不变部分 $cal(L)_("inv")[Omega_parallel, Omega_perp]$ 可以直接由 $Omega_mu^a$、$-Omega_mu^alpha$ 的场强 $G_(mu nu)^alpha equiv -partial_mu Omega_nu^alpha + partial_nu Omega_mu^alpha + f_(beta gamma)^alpha Omega_mu^beta Omega_nu^gamma$ 及其协变导数构造。这是常识；详细证明见 [9] 附录 D。同样可以构造可能的规范协变“流” $J_alpha^mu$，只是现在可用的构造块只有 $G_(mu nu)^alpha$ 及其协变导数。两种情形中，协变构造块的乘积都必须与张量系数缩并，以确保在剩余线性实现对称性（空间旋转与未破缺子群 $H$）下不变。最后，拉格朗日量的 CS 部分由流 $J_alpha^mu$ 按（8.52）所示对 $u$ 积分得到。这里必须显式检查 $H$ 下的准不变性，它可能对张量耦合施加进一步约束。

到导数展开中任意所需阶，只有有限数目的协变算符能贡献于 $cal(L)_("inv")[Omega_parallel, Omega_perp]$ 或 $J_alpha^mu[Omega_parallel]$，可以通过检查枚举。至四阶导数的完整列表见 [9]。构造所有规范不变作用量的问题于是归结为求解对各个算符张量耦合的群论线性约束。对场 $pi^a, A_mu^A$ 的完整依赖已由算符结构完全固定。这一算法程序的实际用途最好通过对至多两个导数的有效拉格朗日量样本分析来说明，下面给出。

=== 8.2.2 至导数展开二阶的拉格朗日量

为使导数展开一致，$A_mu^A$ 上的洛伦兹指标必须与导数 $partial\/partial x^mu$ 同等计数。于是 $Omega_mu^alpha, Omega_mu^a$ 各自在（空间或时间）导数中为一阶。到二阶，不变拉格朗日量 $cal(L)_("inv")[Omega_parallel, Omega_perp]$ 可以包含以下贡献：

#eqn("8.53")[$ Omega_mu^a quad ("order 1") , quad Omega_mu^a Omega_nu^b , D_mu Omega_nu^a , G_(mu nu)^alpha quad ("order 2") , $]

其中 $D_mu Omega_nu^a equiv partial_mu Omega_nu^a + i [Omega_(parallel mu), Omega_(perp nu)]^a$。然而仅由 $D_mu Omega_nu^a$ 构造的 $G$ 不变拉格朗日量密度将是纯表面项。同样，$c_alpha G_(mu nu)^alpha$ 类型的项将归结为 $c_alpha f_(beta gamma)^alpha Omega_mu^beta Omega_nu^gamma$，$G_(mu nu)^alpha$ 的其余部分是表面项。但组合 $c_alpha f_(beta gamma)^alpha$ 必然由于施加于系数 $c_alpha$ 的 $H$ 不变性条件而消失。总之，加入适当张量耦合后，至二阶导数最一般的规范不变且旋转不变拉格朗日量为

#eqn("8.54")[$ cal(L)_("inv")[Omega_parallel, Omega_perp] = -sigma_a Omega_0^a + 1/2 overline(kappa)_(a b) Omega_0^a Omega_0^b - 1/2 kappa_(a b) delta^(r s) Omega_r^a Omega_s^b - 1/2 lambda_(a b) epsilon_(r s) Omega_r^a Omega_s^b . $]

由（8.48），系数 $sigma_a, kappa_(a b), overline(kappa)_(a b), lambda_(a b)$ 必须在 $H$ 伴随作用下不变，即满足约束

#eqn("8.55")[$ f_(alpha a)^b sigma_b = 0 , quad f_(alpha a)^c lambda_(c b) + f_(alpha b)^c lambda_(a c) = 0 , quad f_(alpha a)^c kappa_(c b) + f_(alpha b)^c kappa_(a c) = 0 , quad f_(alpha a)^c overline(kappa)_(c b) + f_(alpha b)^c overline(kappa)_(a c) = 0 . $]

为把 $cal(L)_("CS")[Omega_parallel]$ 确定到二阶导数，需要一阶的 $J_alpha^mu[Omega_parallel]$。但可用的基本构造块 $G_(mu nu)^alpha$ 已经是二阶。因此唯一剩下的可能性是常数流，受旋转不变性限制为 $J_alpha^mu[Omega_parallel] = -delta_0^mu sigma_alpha$。由（8.52），这又导致

#eqn("8.56")[$ cal(L)_("CS")[Omega_parallel] = -sigma_alpha Omega_0^alpha $]

作为唯一可能。$H$ 下的准不变性对 $sigma_alpha$ 施加约束：

#eqn("8.57")[$ f_(alpha beta)^gamma sigma_gamma = 0 . $]

注意我们多么轻易地恢复了 8.1 节得到的、总结于（8.33）的有效拉格朗日量。唯一区别在于，在 $c_a(pi)$ 函数的所有可能解中，这里找到的解对应于（8.27）中心电荷 $z_(a b)$ 的 VEV 为零。这一类解由 $G$ 对称性可规范化的要求选出。

然而我们新推导的由（8.54）与（8.56）组成的有效拉格朗日量不只是重现先前结果。它还告诉我们 NG 场如何耦合到背景规范场 $A_mu^A$。要看出拉格朗日量如何依赖后者，结合定义（8.47）与（8.7）、（8.8）写出

#eqn("8.58")[$ Omega_perp(pi, A) = omega_perp(pi) - A_mu^A nu_A^a(pi) Q_a = omega_b^a(pi) [dif pi^b - A_mu^A xi_A^b(pi)] Q_a . $]

这完全合理：矢量场 $xi^A$ 定义陪集空间上的无穷小群运动。因此

#eqn("8.59")[$ D_mu pi^a equiv partial_mu pi^a - A_mu^A xi_A^a(pi) $]

是在局域 $G$ 变换下协变的 NG 场导数的正确定义。总之，至二阶导数的有效拉格朗日量于是可以写成

#eqn("8.60")[$ cal(L)_("eff")^((0, 1)) = -sigma_A omega_a^A(pi) dot(pi)^a + sigma_A nu_B^A(pi) A_0^B , \
  quad cal(L)_("eff")^((2, 0)) = -1/2 kappa_(c d) omega_a^c(pi) omega_b^d(pi) D pi^a dot D pi^b - 1/2 lambda_(c d) omega_a^c(pi) omega_b^d(pi) epsilon_(r s) D_r pi^a D_s pi^b , \
  quad cal(L)_("eff")^((0, 2)) = 1/2 overline(kappa)_(c d) omega_a^c(pi) omega_b^d(pi) D_0 pi^a D_0 pi^b . $]

#example("8.7", [
  描述系统统计多体态的化学势可以作为恒定时间规范场引入其拉格朗日量（见 [11] 第 2 章）。因此在（8.60）中替换 $A_mu^A -> delta_mu^0 mu^A$ 允许我们分析一组化学势 $mu^A$ 对 EFT 的影响。特别地，可以由此确定化学势触发的基态及其上 NG 模式谱。详细讨论见 [12]，那里用此设置确定 6.4.3 节引入的有质量 NG 玻色子谱。\
  在自旋系统中，$G tilde.eq S U(2)$ 生成元的化学势 $mu^A$ 可以解释为外磁场 $bold(B)$ 的分量。这是因为磁场耦合到 $S U(2)$ 的守恒电荷：自旋。借助例子 7.14，容易检查（8.60）中 $cal(L)_("eff")^((0, 1))$ 的第二项正比于 $bold(B) dot bold(n)$。这是自旋与磁场的塞曼相互作用。其归一化由 $sigma_A$ 固定，因而由基态磁化固定。
])

=== 8.2.3 显式对称破缺的效应

本章迄今假定了 EFT 对称性完美。不过有充分理由考虑（假定小的）显式破坏对称性的微扰效应。第一，我在 5.2 节已用此思想在存在 SSB 时隔离唯一基态。第二，真实物理系统的对称性几乎总是只是近似的，即使精度很高。

我不试图在 EFT 中作显式对称破缺的一般分析，而是关注一个常见且可非常简单地处理的特殊情形。假设系统微观拉格朗日量包含贡献 $m_rho O^rho$，其中 $m_rho$ 是实常数参数，$O^rho$ 是一组局域算符。假设这些算符在 $G$ 的某个（实）线性表示 $R$ 下变换：

#eqn("8.61")[$ O^rho ->^g O'^rho = R(g)^rho_sigma O^sigma , quad g in G . $]

除非对所有属于 $G$ 非平凡不可约表示的 $O^rho$ 分量有 $m_rho = 0$，这样的微扰破坏作用量的 $G$ 不变性。

为理解微扰效应如何传播到低能 EFT，方便地把参数 $m_rho$ 提升为背景场。生成泛函 $W\{A, m\}$ 于是在同时局域变换

#eqn("8.62")[$ A_mu ->^g T_g A_mu = g A_mu g^(-1) + i g partial_mu g^(-1) , quad m_rho ->^g m'_rho = R(g^(-1))^(sigma)_rho m_sigma $]

下保持严格不变。这转化为规范化有效作用量 $S_("eff")\{pi, A, m\}$ 在 $pi^a, A_mu^A, m_rho$ 同时变换下的不变性，把（8.44）推广为

#eqn("8.63")[$ S_("eff")\{pi, A, m\} = S_("eff")\{0, T_(U(pi)^(-1)) A, m R(U(pi))\} . $]

因此作用量只通过两个复合场 $T_(U(pi)^(-1)) A_mu$ 与 $bold(Xi)^rho(pi, m) equiv R(U(pi))^rho_sigma m^sigma$ 依赖 $pi^a, A_mu^A, m_rho$。场 $bold(Xi)^rho(pi, m)$ 通过 $H$ 的线性表示在 $G$ 下变换：

#eqn("8.64")[$ bold(Xi)^rho(pi, m) ->^g bold(Xi)^rho(pi', m') = R(U(pi'))^rho_sigma m'^sigma = R(U(pi))^rho_tau R(h(pi, g)^(-1))^tau_sigma m^sigma = R(h(pi, g)^(-1))^rho_sigma bold(Xi)^sigma(pi, m) . $]

延拓 8.2.1 节论证，我们可以把 $bold(Xi)^rho$ 局域化到拉格朗日量的严格不变部分。完整拉格朗日量于是取形式

#eqn("8.65")[$ cal(L)_("eff")[pi, A, m] = cal(L)_("CS")[Omega_parallel] + cal(L)_("inv")[Omega_parallel, Omega_perp, bold(Xi)] . $]

在给定导数展开阶应包含哪些含 $bold(Xi)^rho$ 的算符，取决于我们如何决定计数 $bold(Xi)^rho$。它不含 NG 场的任何导数，但正比于微扰 $m_rho$，因此把它当作小量是合理的。取决于具体系统，在任何固定导数展开阶只需有限数目的含 $bold(Xi)^rho$ 算符。有效拉格朗日量的领头微扰关于 $bold(Xi)^rho$ 线性：

#eqn("8.66")[$ cal(L)_("pert")[pi, m] = eta_rho bold(Xi)^rho(pi, m) . $]

有效耦合 $eta_rho$ 必须是 $H$ 不变的，即对 $H$ 的任何生成元 $Q_alpha$ 有 $R(Q_alpha)^rho_sigma eta_sigma = 0$。含 $bold(Xi)^rho$ 并对有效拉格朗日量有贡献的更完整算符列表见 [9]。

#example("8.8", [
  背景场的选择及其变换性质由我们决定。为说明这种自由，注意可以把规范场 $A_mu^A$ 本身当作线性微扰。在这种情况下，算符 $O^rho$ 是 $G$ 对称群的诺特流 $J_A^mu$。它们按照 $G$ 伴随表示的对偶变换：
  #eqn("8.67")[$ J_A^mu ->^g J_A'^mu = R(g^(-1))^B_A J_B^mu , $]
  其中 $R$ 是伴随表示本身。规范场 $A_mu^A$ 现在通过线性耦合 $A_mu^A J_A^mu$ 引入微观拉格朗日量。方程（8.62）赋予它们变换规则 $A_mu^A ->^g R(g)^A_B A_mu^B$，这相当于丢弃背景规范变换（8.41）的导数部分。遵循（8.63）便得到复合场
  #eqn("8.68")[$ bold(Xi)_A^mu(pi, A) equiv R(U(pi)^(-1))^B_A A_mu^B = nu_B^A(pi) A_mu^B . $]
  这种微扰对有效拉格朗日量的领头贡献于是为 $eta_A nu_B^A(pi) A_0^B$。耦合 $eta_A$ 必须是 $H$ 不变的，即 $f_(alpha B)^A eta_A = 0$。\
  我们成功恢复了（8.60）中 $cal(L)_("eff")^((0, 1))$ 第二项的结构。注意把 $A_mu^A$ 当作线性微扰使有效耦合 $eta_A$ 未固定。原则上可以逐案对有效拉格朗日量中含 $A_mu^A$ 的其他算符应用同样推理。不过施加完整背景规范不变性显然更高效，因为它把 EFT 对规范场的依赖完全固定而没有任何自由参数。
])

=== 8.2.4 与物质场耦合

贯穿整本书，我大多假定 NG 玻色子是给定系统中唯一存在的低能自由度。若谱中任何其他非 NG 模式有能隙，这是合理的。于是 NG 玻色子低能 EFT 的有效性限于远低于该能隙的能量。然而有些物理系统中自然存在严格无能隙的非 NG 自由度。一个一般可能性是谱包含粒子费米海，如电子、质子、中子或夸克。任何局域低能 EFT 于是必然包括这样的额外无能隙自由度。因此值得离题看看这类模式如何纳入本章发展的 EFT 框架。

非 NG 场（也称物质场）如何在非线性实现对称性下变换的问题已在第 7 章解决。也就是说，任何（不必是标量的）物质场集 $chi^rho$ 可以不失一般性假定在未破缺子群 $H$ 的某个线性表示 $D$ 下变换。整个群 $G$ 的作用于是由

#eqn("8.69")[$ chi^rho ->^g chi'^rho(chi, pi, g) = D(h(pi, g))^rho_sigma chi^sigma $]

以及定义矩阵 $h(pi, g) in H$ 的（8.2）给出。

我们现在寻找与 $G$ 下背景规范不变性一致的最一般有效作用量 $S_("eff")\{pi, A, m, chi\}$。基本技巧是通过作 $g = U(pi)^(-1)$ 的规范变换消除对 NG 场的显式依赖。对此变换，$h(pi, U(pi)^(-1)) = e$，因此物质场 $chi^rho$ 保持不变。有效作用量因而可以由复合场 $T_(U(pi)^(-1)) A_mu$、$bold(Xi)^rho(pi, m)$ 与 $chi^rho$ 构造。其余只是群论。由于物质场也可能带导数进入拉格朗日量，手头有它们的协变导数会是有用的：

#eqn("8.70")[$ D_mu chi^rho equiv partial_mu chi^rho + i Omega_mu^alpha D(Q_alpha)^rho_sigma chi^sigma . $]

#notebox[
  变换规则（8.69）未必是 $G$ 作用于物质场的唯一可能选择。假设 $H$ 的（假定可约的）表示 $D$ 可以延拓为同一场集 $chi^rho$ 上整个群 $G$ 的线性表示。重定义 $chi^rho -> Psi^rho equiv D(U(pi))^rho_sigma chi^sigma$ 于是给出在整个 $G$ 下线性变换的变量 $Psi^rho ->^g D(g)^rho_sigma Psi^sigma$。这样的场表面上自然，却掩盖了谱的物理结构。简并能级仍然组织成未破缺子群 $H$ 的多重态。来自 $H$ 不同多重态的态，即使形式上属于 $G$ 的同一多重态，也将具有不同色散关系和不同相互作用。极端情形下甚至可能无法形成 $G$ 的完整多重态。那时表面更复杂的非线性变换规则（8.69）就是唯一选项。一个显式例子最能说明这点。
]

#example("8.9", [
  大多数天然铁磁体是金属，这暴露了无能隙导电电子的存在。虽然它们以自旋双重态出现看起来自然，但一旦 $G tilde.eq S U(2)$ 自旋对称性自发破缺到 $H tilde.eq U(1)$，这就不再是必须的。让我们把电子的两种可能极化记作上（$arrow.t$）与下（$arrow.b$）。每种都携带 $H$ 的一维复表示。整个自旋群 $G$ 的作用于是按（8.69）定义：
  #eqn("8.71")[$ chi_arrow.t ->^g D_arrow.t(h(pi, g)) chi_arrow.t , quad chi_arrow.b ->^g D_arrow.b(h(pi, g)) chi_arrow.b . $]
  在有效拉格朗日量中，上、下电子的薛定谔型项可以彼此独立添加：
  #eqn("8.72")[$ cal(L)_("eff") = sum_(sigma = arrow.t, arrow.b) c_sigma chi_sigma^dagger (i D_0 + (bold(D)^2)/(2 m_sigma) + mu_sigma) chi_sigma + ... . $]
  这里 $m_sigma$ 与 $mu_sigma$ 是 $chi_sigma$ 的有效质量与化学势，省略号表示与所有假定对称性相容的其他可能算符。协变导数诱导电子与磁振子（自旋波）自由度之间的耦合。没有任何东西阻止我们把 $c_arrow.t$、$c_arrow.b$ 之一设为零：我们不需要两种自旋极化都来保持 $S U(2)$ 不变性。物理上，这相当于磁振子与完全极化的电子费米海或其他自旋 $1\/2$ 费米子（如中子）相互作用的可能性。
])

物质场与 NG 玻色子耦合形式体系的另一个重要应用，是描述重子与赝标量介子之间的相互作用。后者是量子色动力学自发破缺对称性的赝 NG 玻色子。重子扮演比 NG 模式重得多的物质场角色，但如有需要仍可加入低能 EFT。感兴趣的读者会在 [13] 第 4 章找到更多细节。

== 8.3 运动方程

对许多应用，手头有 NG 玻色子的 EoM 是有用的。这在经典物理中显然有价值，但在量子场论中也很有用。第一，线性化 EoM 可用于识别基态之上的激发谱及其微扰传播子。第二，在 EFT 导数展开中，知道领头阶 EoM 有助于消除更高阶有效拉格朗日量中的冗余。

让我们回到无背景规范场的一般有效拉格朗日量（8.33），这次加上微扰（8.66）。从有效作用量推导 EoM 原则上只是对 NG 场 $pi^a$ 变分。然而拉格朗日量对 $pi^a$ 的复杂依赖使这成为相当讨厌的任务。因此我将罕见地破例，略去所有细节，只给出最终结果。希望验证的读者应准备好反复使用 MC 方程（8.11）以及关于所有有效耦合的代数约束。

我将使用简写记号 $omega_mu^A(pi) equiv omega_a^A(pi) partial_mu pi^a$。此外需要 MC 形式破缺部分的协变导数：

#eqn("8.73")[$ D_mu omega_nu^a(pi) equiv partial_mu omega_nu^a(pi) - f_(alpha b)^a omega_mu^alpha(pi) omega_nu^b(pi) . $]

有了这些准备，由最低阶有效拉格朗日量（8.33）得到的 EoM 可以写成

#eqn("8.74")[$ & sigma_(a b) omega_0^b - (overline(kappa)_(a b) D_0 omega_0^b \
  & quad - f_(a b)^d overline(kappa)_(c d) omega_0^b omega_0^c) \
  & quad + (kappa_(a b) delta^(r s) D_r omega_s^b \
  & quad quad - f_(a b)^d kappa_(c d) delta^(r s) omega_r^b omega_s^c) \
  & quad + 1/2 (f_(a b)^d lambda_(c d) + f_(b c)^d lambda_(a d) + f_(c a)^d lambda_(b d)) epsilon_(r s) omega_r^b omega_s^c \
  & quad + m_rho R(U(pi))^rho_sigma R(i Q_a)^sigma_tau eta_tau = 0 . $]

这看起来并不特别优雅，但还不算太糟。具体应用中常常缺少（8.74）中的一项或多项。最后一项在严格对称极限下显然消失。正比于 $epsilon_(r s)$ 的项在 $d != 2$ 空间维不存在。此外，所有含三个破缺指标结构常数 $f_(a b)^c$ 之类的项对对称陪集空间消失（见 7.3.2 节）。最后一个使（8.74）形式大幅简化的特殊情形值得明确写出。

#example("8.10", [
  考虑洛伦兹不变系统的 EFT 类。这相当于令 $overline(kappa)_(a b) = kappa_(a b)$，并丢弃单时间导数项与正比于 $epsilon_(r s)$ 的纯空间二维项：
  #eqn("8.75")[$ kappa_(a b) g^(mu nu) D_mu omega_nu^b - f_(a b)^d kappa_(c d) g^(mu nu) omega_mu^b omega_nu^c - m_rho R(U(pi))^rho_sigma R(i Q_a)^sigma_tau eta_tau = 0 . $]
  在额外假定陪集空间 $G\/H$ 对称（许多相关物理系统如此）下，EoM 取极其紧凑的形式 $kappa_(a b) g^(mu nu) D_mu omega_nu^b - m_rho R(U(pi))^rho_sigma R(i Q_a)^sigma_tau eta_tau = 0$。这本质上是克莱因–戈登方程到对称陪集空间的非线性推广。
])

对主结果（8.74）应有几点评论。第一，正比于 $m_rho$ 的最后一项看起来可能在 $pi^a -> 0$ 极限下贡献非零常数。那将表明陪集空间原点在对称破缺微扰下不稳定。这并不奇怪；存在微扰时，不能再预期陪集空间所有点对应物理等价真空。为确保 $pi^a = 0$ 至少是微扰诱导势的驻点，必须要求（8.74）中这样的常数项不存在。这相当于条件

#eqn("8.76")[$ m_rho R(Q_a)^rho_sigma eta_sigma = 0 . $]

第二，若 $f_(a b)^d lambda_(c d) + f_(b c)^d lambda_(a d) + f_(c a)^d lambda_(b d) = 0$，则正比于 $epsilon_(r s)$ 的二维项贡献消失。由（8.24），这意味着 2-形式 $(1\/2) lambda_(a b) omega^a(pi) and omega^b(pi)$ 闭，从而只对 $cal(L)_("eff")^((2, 0))$ 贡献表面项。这是合理的，因为表面项不影响 EoM。

#notebox[
  若想知道 EoM 如何依赖外部规范场 $A_mu^A$ 呢？看起来可以通过把（8.74）中处处把 $omega_mu^a$ 与 $omega_mu^alpha$ 替换为规范化对应物 $Omega_mu^a, Omega_mu^alpha$ 来得到规范不变 EoM。然而这一天真猜测隐藏着微妙之处。第一，我们从 8.1 与 8.2 节知道存在允许的 $sigma_(a b)$ 值，使 $G$ 对称性不能规范化。问题在于并非（8.74）的每个修改都使它成为良定义变分方程。也就是说，可能无法自下而上从规范化 EoM 构造拉格朗日量。不难证明，规范化 EoM 的一致性与相应作用量的背景规范不变性要求 $sigma_(a b)$ 满足约束（8.28）。\
  第二，即使 $G$ 对称性可规范化，也不明显的是把 $omega_mu^a$ 与 $omega_mu^alpha$ 最小替换为 $Omega_mu^a$ 与 $Omega_mu^alpha$ 是否给出正确规范化 EoM。重复 EoM 推导但这次从规范化拉格朗日量（8.60）出发，得到的是（8.74）的如下代替：
  #eqn("8.77")[$ & -f_(a b)^C sigma_C Omega_0^b - (overline(kappa)_(a b) D_0 Omega_0^b \
  & quad - f_(a b)^d overline(kappa)_(c d) Omega_0^b Omega_0^c) \
  & quad + (kappa_(a b) delta^(r s) D_r Omega_s^b \
  & quad quad - f_(a b)^d kappa_(c d) delta^(r s) Omega_r^b Omega_s^c) \
  & quad + 1/2 (f_(a b)^d lambda_(c d) + f_(b c)^d lambda_(a d) + f_(c a)^d lambda_(b d)) epsilon_(r s) Omega_r^b Omega_s^c \
  & quad - 1/2 lambda_(a b) epsilon_(r s) U(pi)^(-1) F_(r s) U(pi) \
  & quad + m_rho R(U(pi))^rho_sigma R(i Q_a)^sigma_tau eta_tau = 0 . $]
  这里 $F_(mu nu) equiv partial_mu A_nu - partial_nu A_mu - i[A_mu, A_nu]$ 是 $A_mu$ 的场强张量。第一项的轻微修改与 $G$ 对称性只有在 $sigma_(a b) = -f_(a b)^C sigma_C$ 时才能规范化的事实一致。然而最重要的是存在一个无法通过对（8.74）天真规范化猜到的额外项。这有有趣后果。即使 2-形式 $(1\/2) lambda_(a b) omega^a(pi) and omega^b(pi)$ 闭，从而只贡献表面项，规范化它也会导致拉格朗日量以及 EoM 的非平凡修改。
]

=== 8.3.1 重访南部–戈尔德斯通玻色子谱

通常通过把拉格朗日量按基态附近涨落展开到二阶来分析激发谱。这里我将走另一条路来说明 EoM 的用途。也就是说，我将线性化（8.74），即把它按 NG 场 $pi^a$ 展开到一阶。为简单起见，丢弃所有外场包括微扰 $m_rho$。调用满足 $omega_b^a(0) = delta_b^a$ 的指数参数化（8.17），立即得到

#eqn("8.78")[$ sigma_(a b) dot(pi)^b - overline(kappa)_(a b) dot.double(pi)^b + kappa_(a b) nabla^2 pi^b approx 0 . $]

符号 $approx$ 提醒我们做了线性化。它有平面波解

#eqn("8.79")[$ pi^a(bold(x), t) = hat(pi)^a e^(-i E t) e^(i bold(p) dot bold(x)) , $]

其中振幅 $hat(pi)^a$、能量 $E$ 与动量 $bold(p)$ 满足

#eqn("8.80")[$ -i E sigma_(a b) hat(pi)^b + E^2 overline(kappa)_(a b) hat(pi)^b - bold(p)^2 kappa_(a b) hat(pi)^b = 0 . $]

我们现在想理解各种 NG 模式的色散关系如何与矩阵 $kappa_(a b), overline(kappa)_(a b), sigma_(a b)$ 相关。从 6.3.2 节，预期找到 A 型与 B 型 NG 玻色子。我甚至在那里宣称 A 型 NG 模式色散在动量上线性，而 B 型 NG 模式色散二次。现在我们能够证明这一主张。首先，总可以改变变量 $hat(pi)^a$ 的基使 $kappa_(a b) = delta_(a b)$。此外，通过额外正交变换可以把 $sigma_(a b)$ 化为块对角形式：

#eqn("8.81")[$ sigma_(a b) = mat(0, sigma_(12), , , ; sigma_(21), 0, , , ; , , 0, sigma_(34), ; , , sigma_(43), 0, ; , , , , dots.down) equiv mat(Sigma, 0 ; 0, 0) . $]

左上块 $Sigma$ 对应于 B 型扇区；这些是进入 $cal(L)_("eff")^((0, 1))$ 双线性部分的场。右下块类似地对应于 A 型扇区。不同类型模式数目与我们先前计数规则（6.24）一致。

最后一个可作的简化是用另一次正交变换对角化 $kappa_(a b)$ 的右下部分，同时不破坏 $kappa_(a b)$ 与 $sigma_(a b)$ 已约化的形式。于是 $overline(kappa)_(a b)$ 可以假定取一般形式

#eqn("8.82")[$ overline(kappa)_(a b) = mat(A, B ; B^T, Delta) , $]

其中 $A$ 对称，$Delta$ 正定对角。总之，NG 玻色子谱通过令（8.80）中系数矩阵的行列式为零得到：

#eqn("8.83")[$ det(mat(-i E Sigma + E^2 A - bold(p)^2, E^2 B ; E^2 B^T, E^2 Delta - bold(p)^2)) = 0 . $]

各种模式色散关系 $E(bold(p))$ 的精确解将非常复杂。然而低动量极限下色散的渐近行为容易从（8.83）提取。也就是说，在此极限下非对角块的贡献可以忽略，左上块的 $E^2 A$ 项也可以忽略。因此 A 型与 B 型扇区的渐近色散来自已经对角化的矩阵方程：

#eqn("8.84")[$ E^2 Delta - bold(p)^2 approx 0 quad ("type-A") , quad i E Sigma + bold(p)^2 approx 0 quad ("type-B") . $]

#notebox[
  B 型扇区中同时存在一阶与二阶时间导数表明（8.83）有当 $bold(p) -> 0$ 时极限非零的解 $E(bold(p))$。按字面理解，线性化 EoM（8.78）因此预言存在有能隙模式伴随 B 型 NG 态。然而一阶与二阶时间导数算符的必需平衡可能违反 EFT 的导数展开。一般而言，这类 B 型 NG 玻色子有能隙伙伴的存在不能仅从对称破缺模式断言。
]

=== 8.3.2 更多关于陪集空间几何

我们在 7.4 节首次从微分几何视角考察齐性空间。我表明任何陪集空间 $G\/H$ 都拥有 $G$ 不变（伪）黎曼度规的集合。本章我们找到了它们的用途：两个这样的度规 $g(pi)$ 与 $overline(g)(pi)$ 进入 NG 玻色子有效拉格朗日量带两个导数的部分。在 7.4 节，我还引入了陪集空间上一类仿射联络。迄今尚未使用由此产生的曲率与挠率。不过我们将在第 10 章看到它们自然出现在 NG 玻色子散射振幅中。

现在想简要讨论的是齐性空间上又一种与 NG 玻色子谱密切相关的几何结构。读者如有需要，可在继续前回想 4.3.1 节内容。下面表述遵循 [2]，关于 B 型 NG 玻色子几何与拓扑方面更透彻的讨论请读者参阅该文。

假设 NG 玻色子谱纯粹是 B 型，如铁磁体。那么矩阵 $sigma_(a b)$ 必须非奇异。定义带一个时间导数有效拉格朗日量部分 $cal(L)_("eff")^((0, 1))$ 的 2-形式 $dif c(pi)$ 也如此。由于同时闭，这个 2-形式在陪集空间上建立辛结构。1-形式 $c(pi)$ 是相应辛势。如（6.23）那样把 $cal(L)_("eff")^((0, 1))$ 双线性部分块对角化的 NG 场构成一组（局域）达布坐标。$G\/H$ 上辛结构的存在强调它应被当作 EFT 的相空间。EoM 对时间导数是一阶的。谱中独立模式数目等于 $(1\/2) "dim" G\/H$。

如果谱同时包含 A 型与 B 型 NG 玻色子呢？那么 2-形式 $dif c(pi)$ 变为奇异，但仍定义 $G\/H$ 上一个新结构，称为预辛结构。直观上，陪集空间部分成为相空间，部分成为位形空间。产生 B 型 NG 玻色子的配对 NG 场是“相空间坐标”。它们被额外的“位形空间坐标”增广，对应于 A 型 NG 场。前者的动力学对时间是一阶，后者是二阶。

让我们在保持物理直观的同时更精确一些。假设交换矩阵（8.26）是系统拥有的唯一序参量。这将把对称群 $G$ 破缺到某个子群 $K$。还假设 $G$ 紧致且其李代数 $frak(g)$ 没有任何非平凡中心电荷（例如因为 $G$ 半单）。按 6.3.2 节讨论，我们的序参量于是对应于属于 $frak(g)$ 嘉当子代数的一组守恒电荷的 VEV。这些电荷一起生成阿贝尔子群 $T subset G$，通常称为环面。用群论术语，子群 $K = \{g in G | g h = h g quad forall h in T\}$ 是环面 $T$ 在 $G$ 中的中心化子。

归功于序参量 $sigma_(a b)$ 而存在的 NG 模式应由生活在陪集空间 $G\/K$ 上的 EFT 描述。$K$ 是 $G$ 中环面中心化子的陪集空间 $G\/K$ 称为旗流形；导论见 [14] 第 7 章。已知旗流形携带自然辛结构，对应于带有序参量 $sigma_(a b)$ 的（8.23）。用物理语言，$G\/K$ 上 EFT 的谱按构造只包含 B 型 NG 模式。它们的数目为 $(1/2) "dim" G\/K$。

#example("8.11", [
  考虑 $G tilde.eq U(n)$ 以及对角矩阵生成的环面 $T$：
  #eqn("8.85")[$ mat(lambda_1 1_(m times m), 0 ; 0, lambda_2 1_((n - m) times (n - m))) , $]
  其中 $lambda_(1,2) in RR$。这个环面在 $G$ 中的中心化子由所有块对角幺正矩阵组成，$K tilde.eq U(m) times U(n - m)$。旗流形 $U(n)/[U(m) times U(n - m)]$ 称为（复）格拉斯曼流形。$m = 1$ 的特殊情形是复射影空间 $CC P^n tilde.eq U(n + 1)/[U(n) times U(1)]$。
])

那么我们如何添加 A 型 NG 玻色子？存在额外序参量时，对称性将从 $K$ 进一步破缺到 $H$。这将导致额外 $"dim" K\/H$ 个模式，我们可以把它们识别为 A 型 NG 玻色子。所有这些当然不意味着将有两个不同 EFT，一个生活在 $K\/H$ 上描述 A 型 NG 玻色子，另一个生活在 $G\/K$ 上描述 B 型 NG 玻色子。两个陪集空间通过纤维丛结构#footnote[由于这是本书唯一出现纤维丛概念的地方，我决定不在附录 A 中详细解释。希望即使没有必要数学背景的读者也能从讨论中提取有用信息。]几何地整合进 $G\/H$：$K\/H -> G\/H ->^pi G\/K$。忽略 A 型 NG 自由度相当于投影 $pi : G\/H -> G\/K$ 从总空间 $G\/H$ 到底空间 $G\/K$。A 型 NG 场张成底空间每点之上的纤维 $K\/H$。$G\/H$ 上的预辛结构通过投影映射 $pi$ 拉回底空间 $G\/K$ 上的辛 2-形式得到。

#example("8.12", [
  考虑具有 $G tilde.eq U(n)$ 对称性的理论。假设对称性被在 $G$ 基本表示中变换的复标量场 $Phi$ 的期望值破缺到 $H tilde.eq U(n - 1)$。由于 $G$ 的作用保持 $Phi$ 的范数，陪集空间 $U(n)\/U(n - 1)$ 显然等价于 $S^(2n-1)$。为方便，可选序参量 $chevron.l Phi chevron.r = (1, 0, ..., 0)^T$。$G$ 的李代数 $frak(g)$ 包含两个线性无关的 $H$ 单态：$Q_1 equiv 1$ 与 $Q_2 equiv "diag"(-n + 1, 1, ..., 1)$。它们的线性组合 $Q_parallel equiv [Q_2 + (n - 1) Q_1]\/n = "diag"(0, 1, ..., 1)$ 生成 $H$ 唯一的 $U(1)$ 因子。生成元 $Q_1$ 是整个群 $G$ 的单态，因此其 VEV 不破缺对称性。另一方面，$Q_2$ 的 VEV 构成负责谱中 B 型 NG 玻色子的候选序参量。参见密切相关的例子 6.6。\
  若 $chevron.l Q_2 chevron.r = 0$，即 $chevron.l Q_parallel chevron.r = (n - 1)\/n chevron.l Q_1 chevron.r$，没有序参量，因此 $K tilde.eq G$。此时陪集空间 $G\/H$ 是纯 A 型；有 $2n - 1$ 个 A 型 NG 模式。然而若 $chevron.l Q_2 chevron.r != 0$，则有 $n - 1$ 个 B 型 NG 模式参数化陪集空间 $G\/K tilde.eq U(n)/[U(1) times U(n - 1)] tilde.eq CC P^(n-1)$。在此底空间每点之上有纤维 $K\/H tilde.eq U(1)$，携带一个 A 型 NG 自由度。
])

#figcetz("8.1", [参数空间 $u, v$ 中的积分路径(有向实线),用于从偏导数 (8.50) 重构有效作用量。], fig_8_1())

== 参考文献

#refs[
#ref(1)[S. Weinberg, *The Quantum Theory of Fields*, vol. I (Cambridge University Press, Cambridge, 1995). https://doi.org/10.1017/CBO9781139644167]
#ref(2)[H. Watanabe, H. Murayama, Phys. Rev. X4, 031057 (2014). https://doi.org/10.1103/PhysRevX.4.031057]
#ref(3)[H. Goldstein, C.P. Poole, J.L. Safko, *Classical Mechanics* (Pearson Education Limited, Harlow, 2013)]
#ref(4)[G. Goon, K. Hinterbichler, A. Joyce, M. Trodden, J. High Energy Phys. 06, 004 (2012). https://doi.org/10.1007/JHEP06(2012)004]
#ref(5)[J.A. de Azcárraga, J.M. Izquierdo, J.C. Pérez Bueno, Rev. R. Acad. Cien. Exactas Fis. Nat. Ser. A Mat. 95, 225 (2001)]
#ref(6)[J. Davighi, B. Gripaios, J. High Energy Phys. 09, 155 (2018). https://doi.org/10.1007/JHEP09(2018)155]
#ref(7)[H. Leutwyler, Ann. Phys. 235, 165 (1994). https://doi.org/10.1006/aphy.1994.1094]
#ref(8)[H. Leutwyler, Phys. Rev. D49, 3033 (1994). https://doi.org/10.1103/PhysRevD.49.3033]
#ref(9)[J.O. Andersen, T. Brauner, C.P. Hofmann, A. Vuorinen, J. High Energy Phys. 08, 088 (2014). https://doi.org/10.1007/JHEP08(2014)088]
#ref(10)[S. Weinberg, *The Quantum Theory of Fields*, vol. II (Cambridge University Press, Cambridge, 1996). https://doi.org/10.1017/CBO9781139644174]
#ref(11)[J.I. Kapusta, C. Gale, *Finite-Temperature Field Theory: Principles and Applications* (Cambridge University Press, Cambridge, 2006). https://doi.org/10.1017/CBO9780511535130]
#ref(12)[H. Watanabe, T. Brauner, H. Murayama, Phys. Rev. Lett. 111, 021601 (2013). https://doi.org/10.1103/PhysRevLett.111.021601]
#ref(13)[S. Scherer, M.R. Schindler, *A Primer for Chiral Perturbation Theory*. Lecture Notes in Physics, vol. 830 (Springer, Berlin, 2012). https://doi.org/10.1007/978-3-642-19254-8]
#ref(14)[A. Arvanitoyeorgos, *An Introduction to Lie Groups and the Geometry of Homogeneous Spaces*. Student Mathematical Library, vol. 22 (American Mathematical Society, Providence, 2003)]
]