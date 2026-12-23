#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第10章　南部–戈尔德斯通玻色子的散射

在我们对自发对称破缺（SSB）的巡礼中，迄今主要关注基态与激发谱。不过第 8 章发展的有效场论（EFT）框架捕捉了作用量对南部–戈尔德斯通（NG）场的完整非线性依赖。因此它也包括 NG 玻色子之间的所有相互作用以及它们与其他激发（如果存在）的相互作用。量子系统中的微观相互作用可能有许多不同宏观表现。然而有一类重要可观测量既适合系统计算又适合实验：自由渐近态的散射振幅。因此我将用一篇 NG 玻色子散射的简短入门结束本书关于内部对称性自发破缺的部分。

我将在 10.1 节重访 NG 玻色子散射振幅在长波极限下趋于零的阿德勒零点原理，为其提供一般论证并强调规则例外的本质。10.2 节介绍利用破缺对称性陪集空间几何处理 NG 玻色子散射的现代方法。10.3 节证明存在特殊 EFT，其长波散射振幅比阿德勒零点原理天真预期的更软。这些理论为快速扩张的散射振幅领域许多现代发展树立了基准。一个重要发展方向是从有限数目“种子”振幅递归重建所有（树级）散射振幅，这是 10.4 节的主题。

作为可观测量的散射振幅在基础（亚原子）物理中可以说比凝聚态物理等分支更重要。因此我把讨论限制在洛伦兹不变系统。这里 NG 玻色子是无质量粒子，其散射运动学很好理解。不过本章大部分材料可以推广到具有连续空间旋转对称性的非相对论 EFT；详见 [1, 2]。让我强调，即使相对论系统中的振幅也已成长为一个庞大主题，本章只暴露其一角。对散射振幅物理更广泛导论感兴趣的读者，建议从讲义 [3] 或著作 [4] 开始。

== 10.1 重访阿德勒零点

SSB 的标志之一是存在耦合到 NG 玻色子态的局域守恒流 $J^mu$；参见 6.2.1 节戈尔德斯通定理的证明。这可用于提取涉及一个或多个 NG 玻色子散射过程的非微扰信息。我们从一般过程开始，其初末态 $|alpha chevron.r$ 与 $|beta chevron.r$ 可以包含任意质量与自旋的任意粒子集，考察矩阵元 $chevron.l beta|J^mu(x)|alpha chevron.r$。它收到两类定性不同的贡献，示意图见图 10.1。我们将关注第一类贡献，即流产生或湮灭单粒子 NG 玻色子态。

#figcetz("10.1", [矩阵元 $chevron.l beta|J^mu(x)|alpha chevron.r$ 的贡献示意。前者中流产生一个中间单粒子 NG 态 $|pi(bold(p)) chevron.r$（虚线），它通过振幅 $cal(A)_(alpha -> beta + pi(bold(p)))$ 耦合到 $|alpha chevron.r$ 与 $|beta chevron.r$。后者中流通过多粒子中间态连接 $|alpha chevron.r$、$|beta chevron.r$。], fig_10_1())

NG 玻色子可以是作用量中某个场的基本激发。带中间单粒子 NG 态的贡献于是对应于单粒子可约图，其中切断一条传播子就把流与 $alpha -> beta$ 过程断开。然而 NG 玻色子也可以是复合的。于是 NG 态通过矩阵元 $chevron.l beta|J^mu(x)|alpha chevron.r$ 在能量–动量 $p^mu equiv p_alpha^mu - p_beta^mu$ 处的单粒子极点显露自身。没有这种单粒子极点的矩阵元贡献由图 10.1 第二个图表示。

利用流算符的平移性质 $J^mu(x) = e^(i P dot x) J^mu(0) e^(-i P dot x)$，其中 $P^mu$ 是能量–动量算符。只要流不显式依赖时空坐标就成立，内部对称性就是如此。按极点学规则（[5] 19.2 节），$chevron.l beta|J^mu(x)|alpha chevron.r$ 在单粒子 NG 极点处的留数于是为 $e^(-i p dot x) chevron.l 0|J^mu(0)|pi(bold(p)) chevron.r cal(A)_(alpha -> beta + pi(bold(p)))$。这里 $cal(A)_(alpha -> beta + pi(bold(p)))$ 是把动量为 $bold(p)$ 的 NG 玻色子加入末态的过程的不变振幅#footnote[与第 6 章相反，这里使用单粒子 NG 态归一化 $chevron.l pi(bold(p))|pi(bold(q)) chevron.r = (2 pi)^d 2 abs(bold(p)) delta^d(bold(p) - bold(q))$。一般过程 $alpha -> beta$ 的振幅 $cal(A)_(alpha -> beta)$ 由其与 $S$ 矩阵的关系归一化：$S_(alpha -> beta) = -(2 pi)^D i cal(A)_(alpha -> beta) delta^D(p_alpha - p_beta)$。最后，把 NG 玻色子加入 $|beta chevron.r$ 而非 $|alpha chevron.r$ 是一个约定，相当于选择 $p^mu$ 的取向。]。对洛伦兹不变真空 $|0 chevron.r$，矩阵元 $chevron.l 0|J^mu(0)|pi(bold(p)) chevron.r$ 作为洛伦兹矢量变换（利用单粒子态性质容易验证，见 [6] 2.5 节）。因此洛伦兹不变性要求 $chevron.l 0|J^mu(0)|pi(bold(p)) chevron.r = i p_("on")^mu F$，其中 $F$ 是常数，$p_("on")^mu equiv (abs(bold(p)), bold(p))$ 是空间部分为 $bold(p)$ 的壳上能量–动量。矩阵元 $chevron.l beta|J^mu(0)|alpha chevron.r$ 现在可以分成极点部分与正则部分：

#eqn("10.1")[$ chevron.l beta|J^mu(0)|alpha chevron.r = sum chevron.l 0|J^mu(0)|pi(bold(p)) chevron.r_("off") 1/p^2 cal(A)_(alpha -> beta + pi(bold(p))) + R_(beta alpha)^mu(p) , $]

其中 $chevron.l 0|J^mu(0)|pi(bold(p)) chevron.r_("off") equiv i p^mu F$。尚未指定的函数 $R_(beta alpha)^mu(p)$ 收集所有非极点贡献，因此在壳上极限 $p^2 -> 0$ 保持正则。

#notebox[
  极点学提示（10.1）中极点的分子应正比于 $chevron.l 0|J^mu(0)|pi(bold(p)) chevron.r$。把它替换为 $chevron.l 0|J^mu(0)|pi(bold(p)) chevron.r_("off")$ 相当于把 $p_("on")^mu$ 换成 $p^mu$，进而重新定义 $R_(beta alpha)^mu(p)$ 而不改变极点留数。这样做的原因在下面算出显式例子后会变得清楚。这里只强调 $chevron.l 0|J^mu(0)|pi(bold(p)) chevron.r_("off")$ 只是 $i p^mu F$ 的符号记号。该对象不是良定义矩阵元，而是依赖能量–动量 $p_alpha^mu$ 与 $p_beta^mu$。
]

现在把（10.1）与流守恒 $p_mu chevron.l beta|J^mu(0)|alpha chevron.r = 0$ 结合。这导致主恒等式，允许从余函数 $R_(beta alpha)^mu(p)$ 重构壳上散射振幅：

#eqn("10.2")[$ cal(A)_(alpha -> beta + pi(bold(p))) = i/F p_mu R_(beta alpha)^mu(p) . $]

#example("10.1", [
  回想第 2 章引入的玩具模型（2.1）。为简化记号，只考虑严格对称极限 $epsilon -> 0$，并忽略费米子自由度。在复场的线性参数化 $phi(x) = e^(i theta) [v + chi(x) + i pi(x)]\/sqrt(2)$ 中，（2.3）的轴流变为
  #eqn("10.3")[$ J_A^mu = -2i(phi^(ast) partial^mu phi - partial^mu phi^(ast) phi) = 2v partial^mu pi + 2(chi partial^mu pi - pi partial^mu chi) , $]
  由此读出 $F = -2v$。让我们看 $chi pi -> chi pi$ 过程，其中 NG 玻色子在有质量（希格斯）粒子上散射。令 $|alpha chevron.r = |chi(bold(p)_1) pi(bold(p)_2) chevron.r$，$|beta chevron.r = |chi(bold(p)_3) chevron.r$。“缺失的”能量–动量 $p_4^mu$ 由流提供。利用费曼规则（2.15），收集 $chevron.l beta|J_A^mu(0)|alpha chevron.r$ 非极点贡献的余函数 $R_(beta alpha)^mu(p_4)$ 结果为
  #eqn("10.4", feyn_10_4())
  其中实心方块表示插入轴流算符。把它与 $p_(4 mu)$ 缩并得到
  #eqn("10.5")[$ i p_(4 mu) R_(beta alpha)^mu(p_4) = -4 lambda v [1 + m_chi^2 (1/s + 3/(t - m_chi^2) + 1/u)] . $]
  最后利用（10.2），这重现先前计算的振幅（2.20）。\
  注意计算余函数 $R_(beta alpha)^mu(p_4)$ 时，我忽略了外 $pi$ 型腿终止于流算符的费曼图贡献。这些来自流中关于 $pi$ 线性的部分，已包含在（10.1）的极点部分中。若那里使用壳上矩阵元 $chevron.l 0|J^mu(0)|pi(bold(p)) chevron.r$，就必须在（10.4）中包括上述图的贡献，其极点被分子因子 $p^mu - p_("on")^mu$ 抵消。同时，（10.2）右边将额外得到因子 2，因为 $p dot p_("on")\/p^2$ 的壳上极限为 $1\/2$。不过振幅可由 $R_(beta alpha)^mu(p_4)$ 重构的结论仍然成立。\
  同样用第 2 章考虑的另一种参数化 $phi(x) = e^(i theta) exp[i pi(x)\/v] [v + chi(x)]\/sqrt(2)$ 重现同一结果是有启发性的。此时轴流读作
  #eqn("10.6")[$ J_A^mu = 2v partial^mu pi + 4 chi partial^mu pi + (chi^2)/v partial^mu pi , $]
  而费曼规则变为（2.28）。流中三次项的存在为余函数表达式添加另一个费曼图：
  #eqn("10.7", feyn_10_7())
  这以（2.30）所示形式重现同一散射振幅。
])

（10.2）最有趣之处是右边额外的因子 $p_mu$，它来自流守恒。这表明只要余函数在此极限下非奇异，就有

#eqn("10.8")[$ lim_(bold(p) -> 0) cal(A)_(alpha -> beta + pi(bold(p))) = 0 . $]

这就是阿德勒零点。同样结论适用于初态插入 NG 玻色子的过程。在洛伦兹不变系统中这个区别微不足道；对仅具有空间旋转不变性的系统，（10.8）的教学式证明见 [1] 3.1 节。我不再复述细节，因为它们对结果没有影响。

函数 $R_(beta alpha)^mu(p)$ 按构造在壳上极限 $p^2 -> 0$ 正则。$bold(p) -> 0$（等价地 $p^mu -> 0$）时无奇点是额外假定。要理解阿德勒零点原理例外的起源，需要找到导致违反这一假定的机制。

=== 10.1.1 广义软定理

在更详细分析阿德勒零点（10.8）实现条件之前，让我引入一些术语。把无质量粒子（NG 玻色子或例如规范玻色子）的动量取零一般称为（单）软极限。阿德勒零点的陈述等价于 NG 玻色子散射振幅软极限消失。关于散射振幅软极限的普遍陈述（如（10.8））称为软定理。我们将看到，即使在 $cal(A)_(alpha -> beta + pi(bold(p)))$ 软极限非零的理论中，仍可建立广义软定理，它把 $cal(A)_(alpha -> beta + pi(bold(p)))$ 的软极限与去掉 NG 玻色子的振幅 $cal(A)_(alpha -> beta)$ 联系起来。

我们在第 2 章注意到，玩具模型中 NG 玻色子在费米子上散射违反阿德勒零点原理。操作上，这可理解为（2.21）中费米子传播子在 NG 玻色子软极限下的奇异性。该奇异性又来自 NG 玻色子与费米子之间的三次耦合。然而奇异性起源纯粹是运动学的，并非 NG 玻色子与费米子耦合特有；同样的阿德勒零点障碍也可能发生在纯玻色理论中。事实上，在第 8 章构造的所有自由度都是 NG 玻色子的 EFT 中这很常见。因此阿德勒零点作为 SSB 的后果远不如无能隙 NG 玻色子的存在本身稳健。

让我们考察如下假设：阿德勒零点原理的违反来自理论中三次相互作用顶点的存在。为保持简单，从现在起限制到 NG 玻色子的相对论 EFT，忽略任何非 NG 自由度。下面论证紧密遵循 [7]。

考虑由一般拉格朗日量定义的 NG 场 $pi^a$ 理论：

#eqn("10.9")[$ cal(L)_("eff") = 1/2 delta_(a b) partial_mu pi^a partial^mu pi^b + 1/2 lambda_(a b c) partial_mu pi^a partial^mu pi^b pi^c + cal(O)(pi^4, partial^4) . $]

耦合 $lambda_(a b c)$ 可以假定对其 $a, b$ 指标对称。破缺对称性保证没有无导数项。此外，按照 9.1.1 节幂计数，可把讨论限制到带两个导数的算符。最后假定动能项在 NG 味指标中对角且适当归一化。这总可以通过 NG 场的线性变换保证。除此之外，我不隐式假定场的任何特定参数化。

#notebox[
  首先注意（10.9）中三次顶点自身不能是违反阿德勒零点原理的唯一元凶。散射振幅的可观测性质必须在如下类型场重定义下不变：
  #eqn("10.10")[$ pi^a -> pi'^a(pi) = pi^a + 1/2 c_(b c)^a pi^b pi^c + cal(O)(pi^3) , $]
  其中 $c_(b c)^a$ 对 $b, c$ 对称。特别地，选择 $c_(b c)^a = (1\/2) delta^(a d)(lambda_(d b c) + lambda_(d c b) - lambda_(b c d))$ 可完全消去三次相互作用顶点。事实上，即使带多于两个导数的三次算符也可类似移除。NG 玻色子三次耦合的这种冗余是 SSB 相对论 EFT 固有的。
]

为使拉格朗日量（10.9）真正代表 NG 玻色子 EFT，它必须保持一个自发破缺的对称性。此阶段不需要调用非线性实现的完整机器。只需假定存在一组自发破缺对称性，每个 NG 场对应一个：

#eqn("10.11")[$ delta pi^a equiv epsilon_b [F^a_b + G^a_(b c) pi^c + cal(O)(pi^2)] . $]

这些变换的独立性以及它们都自发破缺，等价于 $F^a_b$ 是可逆方阵。假定的（10.9）不变性于是导致以下诺特流集合：

#eqn("10.12")[$ J_a^mu = delta_(b c) F_a^c partial^mu pi^b + K_(a b c) partial^mu pi^b pi^c + cal(O)(pi^3) , $]

其中 $K_(a b c) equiv delta_(b d) G^d_(a c) + F_a^d lambda_(d b c)$。

现在概略计算过程 $alpha -> beta + pi^a(bold(p))$ 的振幅 $cal(A)_(alpha -> beta + pi^a(bold(p)))$，其中 $|alpha chevron.r, |beta chevron.r$ 是含任意数目 NG 玻色子的态。软 NG 玻色子态 $|pi^a(bold(p)) chevron.r$ 加入末态 $|beta chevron.r$。于是（10.1）替换为

#eqn("10.13")[$ chevron.l beta|J_a^mu(0)|alpha chevron.r = sum_b chevron.l 0|J_a^mu(0)|pi^b(bold(p)) chevron.r_("off") 1/p^2 cal(A)_(alpha -> beta + pi^b(bold(p))) + R_(beta alpha a)^mu(p) . $]

由（10.12）得到 $chevron.l 0|J_a^mu(0)|pi^b(bold(p)) chevron.r = -i p_("on")^mu F_a^b$。施加动量守恒导致 $sum_b F_a^b cal(A)_(alpha -> beta + pi^b(bold(p))) = -i p_mu R_(beta alpha a)^mu(p)$。如果极限 $bold(p) -> 0$ 使过程中某些传播子进入壳上，我们预期 $cal(A)_(alpha -> beta + pi^b(bold(p)))$ 的阿德勒零点性质被违反。除非运动学精细调节，这发生在 NG 态 $|pi^b(bold(p)) chevron.r$ 通过三次相互作用顶点“附着”到 $alpha -> beta$ 过程的外腿时。用 $R_(beta alpha a)^mu(p)$ 表示，这类奇异贡献映射为把 $J_a^mu$ 的双线性部分插入 $alpha -> beta$ 的一条外腿。可视化与指标记号见图 10.2。

#figcetz("10.2", [在极限 $p^mu equiv p_alpha^mu - p_beta^mu -> 0$ 下奇异的 $chevron.l beta|J_a^mu(0)|alpha chevron.r$ 非极点贡献示意。这些贡献来自把诺特流（10.12）的双线性部分插入 $alpha -> beta$ 过程的一条外腿。插入由实心方块表示。], fig_10_2())

在 $p^mu$ 趋于零的极限附近，把流插入携带能量–动量 $p_b^mu$、味 $b$ 的外腿，给出奇异贡献

#eqn("10.14")[$ R_(beta alpha a)^mu(p) supset sum_c (-i cal(A)_(alpha -> beta)^(b -> c)) i/((p_b - p)^2) [-i K_(a b c) p_b^mu + i K_(a c b) (p_b - p)^mu] approx i/2 cal(A)_(alpha -> beta)^(b -> c) (p_b^mu)/(p dot p_b) (K_(a b c) - K_(a c b)) . $]

上标 $b -> c$ 表示在插入所在腿上替换味指标。对所有可能插入求和后，到达广义软定理的最终形式：

#eqn("10.15")[$ lim_(bold(p) -> 0) sum_b F_a^b cal(A)_(alpha -> beta + pi^b(bold(p))) = 1/2 sum_(b in alpha union beta) sum_c (K_(a b c) - K_(a c b)) cal(A)_(alpha -> beta)^(b -> c) . $]

让我明确陈述这一结果的若干性质。第一，软定理（10.15）把 $n$ 粒子振幅的软极限与一组 $(n - 1)$ 粒子振幅联系起来，其中软 NG 腿被移除且另一条腿标签被改变。唯一需要的其他要素是代数系数集合 $K_(a b c)$，它独立于所考虑的具体散射过程。在这个意义上软定理（10.15）是普遍的。

第二，由（10.12）显然，系数 $K_(a b c)$ 收到两类贡献：一类来自三次耦合 $lambda_(a b c)$，另一类来自对称变换（10.11）中关于 NG 场线性的部分 $G^a_(b c)$。重要的是，在 $b <-> c$ 交换下反对称的组合 $K_(a b c) - K_(a c b)$ 在场重定义（10.10）下明显不变。这确保软定理（10.15）具有独立于场参数化选择的物理意义。

=== 10.1.2 应用于陪集有效理论

上述论证相当一般，原则上也适用于 $|alpha chevron.r$ 与 $|beta chevron.r$ 中某些粒子不是 NG 玻色子的理论中的散射振幅。唯一本质约束是拉格朗日量中没有无导数三次算符。此时（10.15）中求和限制到使 $pi^c$ 与 $pi^b$ 具有相同质量的 $c$。不过一旦（10.9）确实代表只有 NG 玻色子自由度的 EFT，我们就可以利用第 7、8 章积累的大量信息。

回想这里将使用的一些基本关系。第一，陪集空间 $G\/H$ 的有效拉格朗日量双导数部分为

#eqn("10.16")[$ cal(L)_("eff")^((2)) = 1/2 kappa_(c d) omega_a^c(pi) omega_b^d(pi) partial_mu pi^a partial^mu pi^b , $]

其中常数对称矩阵 $kappa_(a b)$ 满足约束 $f_(alpha a)^c kappa_(c b) + f_(alpha b)^c kappa_(a c) = 0$。指标 $alpha$ 标记未破缺子群 $H$ 的生成元。用陪集空间指数参数化 $U(pi) = exp(i pi^a Q_a)$，毛雷尔–嘉当（MC）形式可以显式展开为 NG 场的幂级数：

#eqn("10.17")[$ omega_a^A(pi) = delta_a^A - 1/2 f_(a b)^A pi^b + cal(O)(pi^2) , $]

其中指标 $A$ 遍历 $G$ 的所有生成元。同样，$G$ 在陪集空间上诱导的无穷小变换 $delta pi = epsilon^A xi_A^a(pi)$ 由一组基灵矢量确定：

#eqn("10.18")[$ xi_A^a(pi) = delta_A^a - (f_(A b)^a - 1/2 delta_A^a f_(e b)^e) pi^b + cal(O)(pi^2) . $]

为使拉格朗日量（10.16）的双线性（动能）部分正则归一化，可以通过 NG 场的适当线性变换令 $kappa_(a b) = delta_(a b)$。为保持指数参数化形式因而（10.17）、（10.18）的形式，必须由破缺生成元 $Q_a$ 基的线性变换补偿。那又影响结构常数值。下文中假定已经作出这样的破缺生成元基选择。

有了所有这些，容易构造 $G$ 的自发破缺生成元的诺特流：

#eqn("10.19")[$ J_a^mu = (partial cal(L)_("eff")^((2)))/(partial(partial_mu pi^b)) xi_a^b(pi) = delta_(a b) partial^mu pi^b - 1/2 (delta_(b d) f_(a c)^d + delta_(a d) f_(b c)^d) partial^mu pi^b pi^c + cal(O)(pi^3) . $]

把它与（10.12）匹配，可以读出软定理（10.15）需要的代数系数，即 $F_(a b) = delta_(a b)$ 与

#eqn("10.20")[$ K_(a b c) - K_(a c b) = delta_(c d) f_(a b)^d - delta_(b d) f_(a c)^d - delta_(a d) f_(b c)^d . $]

#example("10.2", [
  设 $G$ 紧致半单。利用 $G$ 的忠实矩阵表示，可以定义李代数 $frak(g)$ 上的嘉当–基灵形式 $Delta_(A B) equiv tr(Q_A Q_B)$。迹的循环性 $tr([Q_A, Q_B] Q_C) = tr(Q_A [Q_B, Q_C])$ 意味着恒等式
  #eqn("10.21")[$ f_(C A)^D Delta_(D B) + f_(C B)^D Delta_(A D) = 0 . $]
  这编码嘉当–基灵形式在 $G$ 伴随作用下的不变性。同时（10.21）保证协变结构常数 $f_(A B C) equiv Delta_(A D) f_(B C)^D$ 对其三个指标完全反对称。\
  方便地选择破缺生成元 $Q_a$ 的基使 $frak(g)\/frak(h)$ 与 $frak(h)$“正交”，即 $Delta_(a beta) = 0$。未破缺与破缺指标于是可以分别用 $Delta_(alpha beta)$ 与 $Delta_(a b)$ 升降。约束 $f_(alpha a)^c kappa_(c b) + f_(alpha b)^c kappa_(a c) = 0$ 可以改写为 $kappa_a^c f_(alpha b)^d - f_(alpha c)^d kappa_a^b = 0$。因此矩阵 $kappa_b^a$ 与 $H$ 在空间 $frak(g)\/frak(h)$ 上的表示对易。特别假设该表示不可约，即 $G\/H$ 的所有 NG 模式张成 $H$ 的单个不可约多重态。对若干物理上重要的陪集空间如 $S O(n + 1)\/S O(n) tilde.eq S^n$、$I S O(n)\/S O(n) tilde.eq RR^n$ 或简单 $G$ 的 $G_L times G_R \/ G_V$ 就是如此。那么由舒尔引理，$kappa_b^a$ 必须正比于 $delta_b^a$，从而 $kappa_(a b)$ 正比于 $Delta_(a b)$。这里选择 $kappa_(a b) = delta_(a b)$ 对应于对称生成元的共同归一化 $tr(Q_A Q_B) prop delta_(A B)$。最后（10.20）约化为
  #eqn("10.22")[$ K_(a b c) - K_(a c b) prop f_(c a b) - f_(b a c) - f_(a b c) = f_(a b c) . $]
  在这个特殊情形，（10.15）右边在整体因子意义下成为 $(1\/2) sum_(b in alpha union beta) sum_c f_(a b c) cal(A)_(alpha -> beta)^(b -> c)$。
])

由（10.15）与（10.20）显然，阿德勒零点存在的充分条件是陪集空间 $G\/H$ 对称，从而 $f_(b c)^a = 0$。事实上，对对称陪集空间，（10.15）右边消失的原因有两重。也就是说，在指数参数化中自同构 $R(U(pi)) = U(pi)^(-1)$ 等价于反演 $pi^a -> -pi^a$。因此 MC 形式破缺部分的分量 $omega_b^a(pi)$ 是 NG 场的明显偶函数。于是对对称陪集空间，有效拉格朗日量（10.16）只能给出粒子数为偶数的散射振幅。对只有偶相互作用顶点的理论，把软定理（10.15）应用于偶数粒子振幅就产生阿德勒零点，无需对系数 $K_(a b c)$ 作任何进一步要求。

== 10.2 散射振幅的几何框架

在 10.1.1 节分析中，重定义场变量 $pi^a$ 的自由有些麻烦。确实，我们必须显式证明软定理（10.15）在场重参数化下不变，因而具有物理意义。这里我们将掌控并让重定义场的自由为我们服务。本节讨论大体遵循 [8]。

假设给定一组取值于某个流形 $M$ 的场 $pi^a$。目前甚至不必假定它们是 NG 场且 $M$ 是陪集空间 $M tilde.eq G\/H$。我们需要的只是系统的低能物理由拉格朗日量

#eqn("10.23")[$ cal(L)_("eff") = 1/2 g_(a b)(pi) partial_mu pi^a partial^mu pi^b $]

刻画。特别地，这要求没有无导数相互作用，且任何高阶导数算符可当作次领头。在点变换 $pi^a -> pi'^a(pi)$ 下，$M$ 上的对称矩阵函数 $g_(a b)(pi)$ 像二阶协变张量一样变换。此外，它必须在原点 $pi^a = 0$ 某邻域正定，以给出具有正确符号的动能项。因此它可以解释为靶流形 $M$ 上的黎曼度规。

场 $pi^a$ 之间的微扰相互作用由把度规按场幂次展开生成。因此单个相互作用顶点由度规在原点的导数决定。然而物理可观测量必须同时在场的任意重定义下不变。我们可以利用这一事实，切换到 $M$ 上的黎曼（测地）法坐标，其中（见附录 A.6.4）

#eqn("10.24")[$ g_(a b)(pi) = g_(a b)(0) - 1/3 pi^c pi^d R_(a c b d)(0) - 1/6 pi^c pi^d pi^e (hat(nabla)_e R)_(a c b d)(0) + cal(O)(pi^4) . $]

此外，总可以假定（下文中也将如此）$g_(a b)(0) = delta_(a b)$，使（10.23）中动能项正则归一化。这表明任何可观测量如壳上散射振幅只通过原点处黎曼曲率张量及其协变导数依赖 $g_(a b)(pi)$。

为看出曲率张量如何进入振幅，让我明确写出最简单的四粒子与五粒子振幅情形：

#eqn("10.25")[$ & cal(A)_(a_1 a_2 a_3 a_4)(p_1, p_2, p_3, p_4) = -s_(24) R_(a_1 a_2 a_3 a_4) - s_(34) R_(a_1 a_3 a_2 a_4) , \
  & cal(A)_(a_1 a_2 a_3 a_4 a_5)(p_1, p_2, p_3, p_4, p_5) = -s_(45) hat(nabla)_(a_3) R_(a_1 a_4 a_2 a_5) \
  & quad - s_(25) hat(nabla)_(a_4) R_(a_1 a_2 a_3 a_5) - s_(35) hat(nabla)_(a_4) R_(a_1 a_3 a_2 a_5) \
  & quad - s_(34) hat(nabla)_(a_5) R_(a_1 a_3 a_2 a_4) - (s_(24) + s_(45)) hat(nabla)_(a_5) R_(a_1 a_2 a_3 a_4) . $]

这里我为能量–动量为 $p_i^mu$、味为 $a_i$ 的粒子散射振幅引入了紧凑记号。所有能量–动量（现在及以后）都取向内。变量 $s_(i j) equiv (p_i + p_j)^2$ 把标准曼德尔施塔姆变量推广到任意粒子数过程。最后为记号简洁省略了曲率张量的自变量 $(0)$。

#notebox[
  由于曼德尔施塔姆变量与曲率张量分量之间的冗余，振幅的表示高度不唯一。为得到（10.25）中的表达式，我采用以下约定。第一，任何 $i >= 2$ 的变量 $s_(1 i)$ 通过 $s_(1 i) = -sum_(j >= 2) s_(j i)$ 消去，这来自无质量粒子的总能量–动量守恒。第二，剩余曼德尔施塔姆变量之一可通过 $0 = p_1^2 = (p_2 + p_3 + ...)^2$ 消去。我用它消去 $s_(23)$。同样，所有分量 $R_(a_i a_j a_k a_l)$ 都可以只用同时满足 $i <= min(j, k, l)$ 且 $k < l$、$j <= max(k, l)$ 的分量表示。这由曲率张量对称性与代数比安基恒等式保证（见附录 A.6.3）。最后，微分比安基恒等式（A.99）可用于移除 $m < min(k, l)$ 的 $hat(nabla)_(a_m) R_(a_i a_j a_k a_l)$。
]

有了上述评论，让我们看结果。第一，四粒子振幅在任一个能量–动量 $p_i^mu$ 取零的极限下消失。这归结为相对论性四粒子散射过程的非常特殊运动学。五粒子振幅更有趣。我们的表达式被设计得使最后一个粒子的软极限透明#footnote[振幅当然在能量–动量与味标签的任何同时置换下不变。这种置换不变性只是隐藏在紧凑表达式（10.25）中。]：

#eqn("10.26")[$ & lim_(p_5 -> 0) cal(A)_(a_1 a_2 a_3 a_4 a_5)(p_1, p_2, p_3, p_4, p_5) = -s_(24) hat(nabla)_(a_5) R_(a_1 a_2 a_3 a_4) \
  & quad - s_(34) hat(nabla)_(a_5) R_(a_1 a_3 a_2 a_4) = hat(nabla)_(a_5) cal(A)_(a_1 a_2 a_3 a_4)(p_1, p_2, p_3, p_4) . $]

这是几何软定理的特例：

#eqn("10.27")[$ lim_(p_n -> 0) cal(A)_(a_1 ... a_n)(p_1, ..., p_n) = hat(nabla)_(a_n) cal(A)_(a_1 ... a_(n-1))(p_1, ..., p_(n-1)) , $]

对任何不含无导数相互作用的标量理论成立。除（10.23）外可能还有其他高阶导数耦合。（10.27）中振幅的协变导数取在靶空间 $M$ 上，关于度规 $g_(a b)(pi)$ 定义的列维–奇维塔（LC）联络。关于（10.27）的一般非微扰证明见 [8]。这里我们主要关注定义在自发破缺对称性陪集空间上的 NG 玻色子 EFT。对这一类理论，我将在下面用 10.1 节更初等的方法推导专门的几何软定理。

=== 10.2.1 南部–戈尔德斯通玻色子的几何软定理

受上述讨论启发，我们现在从陪集空间 $G\/H$ 的几何性质重新解释 10.1.2 节结果。自发破缺生成元 $Q_a$ 的诺特流可以写成

#eqn("10.28")[$ J_a^mu = (partial cal(L)_("eff")^((2)))/(partial(partial_mu pi^b)) xi_a^b(pi) = g_(b c)(pi) xi_a^b(pi) partial^mu pi^c . $]

把它按 NG 场 $pi^a$ 幂次展开得

#eqn("10.29")[$ J_a^mu = g_(b c)(0) xi_a^b(0) partial^mu pi^c + partial_d (g_(b c) xi_a^b)(0) partial^mu pi^c pi^d + cal(O)(pi^3) . $]

我已假定动能项正则归一化，即 $g_(a b)(0) = delta_(a b)$。相应地，流 $J_a^mu(x)$ 与单粒子态 $|pi^b(bold(p)) chevron.r$ 的耦合由矩阵元 $chevron.l 0|J_a^mu(0)|pi^b(bold(p)) chevron.r = -i p_("on")^mu xi_a^b(0)$ 定义。流（10.29）的双线性部分又给出代数系数 $K_(a b c) = partial_c (g_(d b) xi_a^d)(0) = partial_c (xi_a^b)(0)$。我们只需要其中在 $b <-> c$ 交换下反对称的部分，利用基灵方程（A.92）可简化为

#eqn("10.30")[$ K_(a b c) - K_(a c b) = (hat(nabla)_c xi_(a b))(0) - (hat(nabla)_b xi_(a c))(0) = 2 (hat(nabla)_c xi_(a b))(0) . $]

把所有部分合在一起，从（10.15）推出味为 $a_i$、能量–动量为 $p_i^mu$ 的 $n$ 个 NG 玻色子散射振幅 $cal(A)_(a_1 ... a_n)(p_1, ..., p_n)$ 的几何软定理：

#eqn("10.31")[$ lim_(p_n -> 0) xi_a^b(0) cal(A)_(a_1 ... a_(n-1) b)(p_1, ..., p_n) = sum_(i=1)^(n-1) (hat(nabla)_b xi_(a i)^b)(0) cal(A)_(a_1 ... a_(i-1) b a_(i+1) ... a_(n-1))(p_1, ..., p_(n-1)) . $]

在 [8] 中，同一结果由（10.27）通过援引散射振幅的 $G$ 不变性以概略形式

#eqn("10.32")[$ cal(L)_(xi^a) cal(A)_(a_1 ... a_(n-1)) = xi_a^b hat(nabla)_b cal(A)_(a_1 ... a_(n-1)) + sum_(i=1)^(n-1) (hat(nabla)_(a_i) xi^a)^b cal(A)_(a_1 ... a_(i-1) b a_(i+1) ... a_(n-1)) = 0 $]

得到。软定理的表述（10.31）在保持动能项归一化的场重定义下明显协变。可以利用这一点，在 $G\/H$ 上适当选择的局域坐标中计算代数系数 $(hat(nabla)_b xi^a)_(a_i)(0)$。具体地，在指数参数化中我们已有（10.18）中基灵矢量的表达式。同样，MC 形式的表达式（10.17）可用于恢复度规 $g_(a b)(pi)$ 及克里斯托费尔符号，后者是计算基灵矢量协变导数所需的。把所有部分合在一起，得到

#eqn("10.33")[$ (hat(nabla)_c xi_(a b))(0) = 1/2 (delta_(c d) f_(a b)^d - delta_(b d) f_(a c)^d - delta_(a d) f_(b c)^d) , $]

与（10.20）一致。这证实分别用陪集空间代数性质与几何性质表述的软定理（10.15）与（10.31）等价。

=== 10.2.2 阿德勒零点还是不？

我们已经观察到，如果陪集空间 $G\/H$ 对称，软定理（10.15）或（10.31）右边自动消失。$G\/H$ 的对称性是否也是阿德勒零点的必要条件？不能排除给定理论中特定振幅由于有效耦合精细调节而在软极限消失的可能性。然而为使 EFT 的所有振幅在软极限消失，系数（10.33）必须对任意 $a, b, c$ 选择都消失。用简写 $f_(a b c) equiv delta_(a d) f_(b c)^d$，（10.33）消失又等价于 $f_(a b c) = f_(b c a) + f_(c a b)$。再应用一次得

#eqn("10.34")[$ f_(a b c) = f_(b c a) + f_(c a b) = (f_(c a b) + f_(a b c)) + (f_(a b c) + f_(b c a)) = 2 f_(a b c) + f_(b c a) + f_(c a b) . $]

这只有在 $f_(a b c) = 0$ 时可能。因此 EFT 的所有散射振幅满足阿德勒零点原理，当且仅当陪集空间 $G\/H$ 对称。

附带说明，对对称陪集空间保证阿德勒零点的单向蕴含有一个简洁的几何理解。也就是说，后者具有黎曼曲率张量所有协变导数恒为零的性质（[9] 定理 10.19）。于是阿德勒零点可以看作（10.27）的直接后果。在非对称陪集空间上，散射振幅的非平凡软极限由结构常数 $f_(b c)^a$ 支配。按 7.4.1 节，这些与 $G\/H$ 上正则联络挠率 2-形式（的标架分量）一一对应。因此可以说非零软极限几何上来自陪集空间的挠率。

#example("10.3", [
  导致某些散射振幅非零软极限的最简单对称群之一是海森堡群 $H_3$。这是三维幂零李群。可以选择其李代数 $frak(h)_3$ 的基 $Q_a$（$a = 1, 2$）与 $Q$，使生成元之间唯一非平凡交换关系为
  #eqn("10.35")[$ [Q_a, Q_b] = i epsilon_(a b) Q . $]
  假设系统在海森堡群下的对称性完全破缺。把与 $Q_a$ 和 $Q$ 相关联的 NG 场分别记作 $pi^a$ 与 $theta$，陪集空间 $H_3\/{e} tilde.eq H_3$ 可以用
  #eqn("10.36")[$ U(pi, theta) = exp(i/v pi^a Q_a) exp(i/v theta Q) $]
  参数化，其中 $v$ 是正量纲常数。MC 形式的相应分量为 $omega^a = (1\/v) dif pi^a$，$omega^theta = (1\/v) dif theta + 1\/(2v^2) epsilon_(a b) pi^a dif pi^b$。最一般的双导数有效拉格朗日量将是由 MC 形式构造的一般秩 2 对称张量。不过为说明，考虑一个特别简单的特例就足够了：
  #eqn("10.37")[$ cal(L)_("eff")^((2)) = 1/2 delta_(a b) partial_mu pi^a partial^mu pi^b + 1/2 (partial_mu theta + 1/(2v) epsilon_(a b) pi^a partial_mu pi^b)^2 . $]
  这使各种散射振幅的计算变得容易。也就是说，唯一三次相互作用算符在表面项意义下等于 $-1\/(2v) theta epsilon_(a b) pi^a square pi^b$。因此，任何 $theta$ 传播子附着到两条外 $pi$ 型腿的费曼图在壳上消失。\
  导数耦合的相对论无质量标量理论中任何壳上三粒子振幅自动消失。因此需要考虑至少五粒子过程才有希望得到非零软极限。略去直接细节，一个简单例子是
  #eqn("10.38")[$ cal(A)_(theta 1 2 2 2)(p_1, p_2, p_3, p_4, p_5) = (s_(12))/(2v^3) . $]
  为与软定理（10.31）的预言比较，必须记住（10.36）中的因子 $v$。它们使唯一非零结构常数实际上为 $f_(a b)^theta = epsilon_(a b)\/v$。连同 $xi_a^b(0) = delta_a^b$，（10.31）与（10.33）于是预言
  #eqn("10.39")[$ lim_(p_5 -> 0) cal(A)_(theta 1 2 2 2)(p_1, ..., p_5) = 1/(2v) [cal(A)_(1 1 2 2)(p_1, ..., p_4) - cal(A)_(theta theta 2 2)(p_1, ..., p_4)] . $]
  计算两个四粒子振幅容易验证：
  #eqn("10.40")[$ cal(A)_(1 1 2 2)(p_1, p_2, p_3, p_4) = (3 s_(12))/(4v^2) , quad cal(A)_(theta theta 2 2)(p_1, p_2, p_3, p_4) = -(s_(12))/(4v^2) . $]
  由置换不变性，同类结果适用于把 $p_3^mu$ 或 $p_4^mu$ 取零的软极限。另一方面，从（10.38）显然，$cal(A)_(theta 1 2 2 2)(p_1, ..., p_5)$ 对 $p_1^mu$ 或 $p_2^mu$ 的软极限消失。\
  （10.37）中的三次相互作用算符可以通过场重定义 $pi^a = phi^a + c theta epsilon_(a b) phi^b$（$c equiv 1\/(2v)$）移除。这导致拉格朗日量
  #eqn("10.41")[$ cal(L)_("eff")^((2)) = 1/2 (1 + c^2 theta^2) partial_mu bold(phi) dot partial^mu bold(phi) + 1/2 (1 - c^2 bold(phi)^2) (partial_mu theta)^2 + (c^2)/4 partial_mu(theta^2) partial^mu(bold(phi)^2) \
    quad + (c^3)/3 partial_mu(theta^3) bold(phi) times partial^mu bold(phi) + (c^2)/2 (1 + c^2 theta^2) [bold(phi) times partial_mu bold(phi)]^2 - c bold(phi)^2 partial_mu theta , $]
  其中我使用记号 $bold(phi) equiv (phi^1, phi^2)$ 与 $bold(phi) times partial_mu bold(phi) equiv epsilon_(a b) phi^a partial_mu phi^b$ 以避免指标泛滥。（10.41）第二行第一项通过分部积分等价于 $-(c^3\/3) theta^3 bold(phi) times square bold(phi)$，因而不贡献于理论的树级五粒子振幅。所有这类振幅因此编码在单个算符 $-c^3 partial^mu theta bold(phi)^2 (bold(phi) times partial_mu bold(phi))$ 中。这表明 $cal(A)_(theta 1 2 2 2)$ 与 $cal(A)_(theta 2 1 1 1)$ 是唯一非零五粒子振幅，使重现（10.38）变得容易。
])

=== 10.2.3 对称陪集空间

用曲率张量及其协变导数表达散射振幅是优雅的，并给我们有用洞见。然而实践中从度规 $g_(a b)(pi)$ 计算曲率张量协变导数可能是乏味任务。对曲率张量所有协变导数消失的对称陪集空间，情况好得多。这里我们在法坐标中有黎曼度规的闭式表达式（见附录 A.6.4）：

#eqn("10.42")[$ g_(a b)(pi) = g_(a c)(0) [((sin^2 hat(R)(pi))/(hat(R)(pi)))]^c_b = g_(a c)(0) sum_(k=0)^infinity ((-1)^k 2^(2k+1))/((2k+2)!) [hat(R)(pi)^k]^c_b , $]

其中 $hat(R)_a^b(pi) equiv R_(a c b d)(0) pi^c pi^d$。我们需要知道的只是常数 $R_(a c b d)(0)$。它们可以从 7.4 节关于陪集空间几何的讨论提取。不过首先需要一句警告。

贯穿附录 A，我都用不同指标类型区分张量在局域标架中的分量与局域坐标基中的分量。这在本书正文中迄今不必要。这里为避免混淆，我将用小写指标 $a, b, ...$ 表示局域坐标系，带下划线指标 $underline(a), underline(b), ...$ 表示由 MC 形式定义的标架中的分量。因此例如比较（10.16）与（10.23）表明陪集空间上的 $G$ 不变黎曼度规为 $g(pi) = kappa_(underline(a) underline(b)) omega^(underline(a))(pi) ⊙ omega^(underline(b))(pi)$。度规在 MC 形式基中的分量是常数，如 8.1.2 节显式所示。

按 7.4.1 节，对称陪集空间上 LC 联络的曲率 2-形式也是如此：

#eqn("10.43")[$ R^(underline(a))_(underline(b))(pi) = -1/2 f_(alpha underline(b))^(underline(a)) f_(c d)^(alpha) omega^c(pi) and omega^d(pi) . $]

把它与（10.42）结合，经简短运算得到更实用的度规表达式：

#eqn("10.44")[$ g(pi) = kappa_(a c) [((sin^2 hat(R)(pi))/(hat(R)(pi)))]^c_d dif pi^a ⊙ dif pi^b , quad hat(R)_underline(a)^underline(b)(pi) equiv -f_(alpha underline(c))^(underline(a)) f_(underline(b) underline(d))^alpha pi^c pi^d , $]

其中 $pi^underline(a) equiv omega^underline(a)_underline(a)(0) pi^a$。这里 $omega^underline(a)_underline(a)(0)$ 是容易从 MC 形式定义计算的常数矩阵：$omega_perp(pi) = omega^underline(a)(pi) Q_underline(a) = omega^underline(a)_underline(a)(pi) Q_underline(a) dif pi^a$。

把（10.23）与（10.44）结合，就以闭形式确定了对称陪集空间上完整双导数有效拉格朗日量。（10.44）中的结构常数 $f_(alpha underline(c))^(underline(a))$ 定义未破缺子群 $H$ 对破缺生成元因而对 NG 场的伴随作用。对紧致半单群 $G$，（10.44）中另一类结构常数 $f_(underline(b) underline(d))^alpha$ 可利用 $frak(g)$ 上的嘉当–基灵形式与前一类联系；参见例子 10.2。这导致引人入胜的结论：有效拉格朗日量（10.16）完全由一组低能常数 $kappa_(a b)$（张成 $H$ 的对称不变张量）以及某个 $H$ 线性表示固定。不需要关于整个对称群 $G$ 的具体信息，这一点最早在 [10] 中强调。

#example("10.4", [
  $G$ 紧致半单的要求是本质的。对比陪集空间 $S O(n + 1)\/S O(n) tilde.eq S^n$ 与 $"ISO"(n)\/S O(n) tilde.eq RR^n$。两者都是对称的，共享相同 $H$，且两者中破缺生成元集合都作为 $S O(n)$ 的矢量变换。然而相应 EFT 不同；$S O(n + 1)$ 紧致而 $"ISO"(n)$ 不紧致。对 $S O(n + 1)\/S O(n)$，低能 EFT 最容易表示为线性变换单位矢量场 $bold(n) in S^n$ 的非线性西格玛模型。它意味着 $n$ 个 NG 玻色子之间的非平凡相互作用。另一方面，对 $"ISO"(n)\/S O(n)$，领头阶 EFT（10.16）约化为非相互作用理论 $cal(L)_("eff") = (1\/2) delta_(a b) partial_mu pi^a partial^mu pi^b$。这来自 $"ISO"(n)$ 的破缺生成元彼此对易，从而 $f_(b c)^alpha = 0$。曲率张量平凡。毕竟 $"ISO"(n)\/S O(n)$ 只是平直欧几里得空间。
])

== 10.3 超越阿德勒零点

到目前为止，我们只关注给定振幅在所选粒子的软极限下是否消失。这相当于把振幅限制到所有允许（壳上与能量–动量守恒）运动学构型空间中一个特殊超曲面。不过还有其他有趣运动学区域也探测底层 EFT 的代数与几何结构。一个简单可能性是对两个粒子取连续软极限。这里几何软定理（10.27）证明无价，立即给出

#eqn("10.45")[$ lim_(p_(n-1) -> 0) lim_(p_n -> 0) cal(A)_(a_1 ... a_n)(p_1, ..., p_n) = hat(nabla)_(a_n) hat(nabla)_(a_(n-1)) cal(A)_(a_1 ... a_(n-2))(p_1, ..., p_(n-2)) . $]

特别感兴趣的是两个极限的对易子，探测极限相互干扰的程度：

#eqn("10.46")[$ lim_(p_(n-1) -> 0), lim_(p_n -> 0) cal(A)_(a_1 ... a_n)(p_1, ..., p_n) = sum_(i=1)^(n-2) R^b_(a_i a_(n-1) a_n) cal(A)_(a_1 ... a_(i-1) b a_(i+1) ... a_(n-2))(p_1, ..., p_(n-2)) , $]

其中使用了（A.79）。另一个可能性是对两个甚至更多粒子取同时软极限。即使没有三次相互作用顶点，这也可能导致运动学奇异性。关于这种同时双软定理的精确表述与更多细节见 [8, 11]。

这里我将停留在单软极限范围内，但更仔细看振幅在极限附近的渐近行为。把 $n$ 粒子过程中的能量–动量 $p_i^mu$ 提升为缩放参数 $z in CC$ 的函数 $hat(p)_i^mu(z)$，使得对所有 $i$ 有 $hat(p)_i^mu(1) = p_i^mu$，且 $hat(p)_n^mu(z) = z p_n^mu$。其他函数 $hat(p)_i^mu(z)$（$i = 1, ..., n - 1$）必须选得保持总能量–动量守恒 $sum_(i=1)^n hat(p)_i^mu(z) = 0$，并对任何 $z in CC$ 保持壳上 $[hat(p)_i(z)]^2 = 0$。还要求 $i = 1, ..., n - 1$ 的 $hat(p)_i^mu(z)$ 在 $z -> 0$ 有非零极限，即小 $z$ 时只有第 $n$ 个粒子变软。

对一般运动学构型，复化树级振幅 $hat(cal(A))_(a_1 ... a_n)(hat(p)_1(z), ..., hat(p)_n(z))$ 大概在原点某邻域对 $z$ 解析。因此可展开为具有非零收敛半径的级数：

#eqn("10.47")[$ hat(cal(A))_(a_1 ... a_n)(hat(p)_1(z), ..., hat(p)_(n-1)(z), z p_n) = sum_(k=0)^infinity z^k c_(a_1 ... a_n)^((k)) . $]

10.1 与 10.2 节推导的软定理由 $(n - 1)$ 粒子振幅与能量–动量 $hat(p)_1^mu(0), ..., hat(p)_(n-1)^mu(0)$ 确定首项 $c_(a_1 ... a_n)^((0))$。小 $z$ 时振幅的渐近行为由（10.47）中第一个非零 $c_(a_1 ... a_n)^((k))$ 的项主导。下文中我将把相应 $k$ 值称为软缩放参数，并用符号 $sigma$ 表示：

#eqn("10.48")[$ hat(cal(A))_(a_1 ... a_n)(hat(p)_1(z), ..., hat(p)_(n-1)(z), z p_n) = z^sigma c_(a_1 ... a_n)^((sigma)) + cal(O)(z^(sigma + 1)) . $]

#notebox[
  （10.47）中记号可能暗示系数 $c_(a_1 ... a_n)^((k))$ 独立于函数 $hat(p)_i(z)$ 在上面的基本要求之外的具体选择。我不知道有任何证明或甚至研究这一问题的文献。不过至少假定（10.48）首项独立于这种任意选择是合理的。
]

显然，如果振幅软极限非平凡（非零），则 $sigma = 0$。阿德勒零点相当于 $sigma >= 1$。除非偶然相消，我们预期满足阿德勒零点原理的一般 EFT 有 $sigma = 1$。

#example("10.5", [
  回想 $n = 4$ 时，所有曼德尔施塔姆变量 $s, t, u$ 在四个粒子中任一个的软极限下都消失。这自动保证任何导数耦合无质量标量 EFT 中四粒子振幅的阿德勒零点。此外，在单种无质量标量 EFT 中，置换不变性只允许曼德尔施塔姆变量的一个线性函数 $s + t + u$，它恒为零。因此在单 NG 玻色子 EFT 中，四粒子振幅自动满足 $sigma >= 2$。
])

如果给定 EFT 中所有（树级）散射振幅都有 $sigma >= 2$，我们说振幅软极限被增强了。本节余下部分致力于两个直接问题：是否真的存在散射振幅具有增强软极限的理论？若有，是否存在使软极限增强超越简单阿德勒零点的一般机制？

=== 10.3.1 狄拉克–玻恩–英费尔德理论

回答第一个问题最干净的办法是找到显式例子。我们将作有根据的猜测，大体遵循 [12]。考虑单个实 NG 场 $pi$ 的 EFT 类。已知四粒子振幅有 $sigma >= 2$。事实上约束 $s + t + u = 0$ 只留下一个代数独立的置换不变四粒子候选振幅具有 $sigma = 2$，即 $cal(A)(p_1, p_2, p_3, p_4) = (s^2 + t^2 + u^2)\/(4 Lambda_D)$。这里 $Lambda_D$ 是质量量纲为 $D$（时空维数）的非零常数；因子 4 只是约定。这个振幅可以由局域四次相互作用算符 $-[(partial_mu pi)^2]^2\/(8 Lambda_D)$ 重现。这个相互作用又给出任何高于四的偶数粒子非平凡振幅。

问题是下一个 $n = 6$ 振幅已经不能满足 $sigma = 2$ 的期望缩放。由量纲分析，$n = 6$ 振幅是能量–动量 6 次齐次函数。详细计算表明，其展开（10.47）中领头的 $c^((1))$ 项可以通过添加带六个导数的新相互作用算符 $[(partial_mu pi)^2]^3\/(16 Lambda_D)$ 抵消。这一模式归纳推广到所有更高阶。对任何 $n$，通过添加相互作用算符 $[(partial_mu pi)^2]^n$ 并把其系数调到唯一值，可以挽救（树级）$(2n)$ 粒子振幅的 $sigma = 2$ 缩放。这确保抵消由更低点相互作用顶点交换图产生的 $(2n)$ 粒子振幅 $c^((1))$ 贡献。总之，除 $Lambda_D$ 选择外我们得到唯一理论；所有迭代构造的相互作用算符整齐地折叠进闭式拉格朗日量：

#eqn("10.49")[$ cal(L)_("DBI") = Lambda_D sqrt(1 + (partial_mu pi)^2/Lambda_D) . $]

这就是所谓狄拉克–玻恩–英费尔德（DBI）理论。把（10.49）与体积元 $dif^D x sqrt(1 + (partial_mu pi)^2\/Lambda_D)$ 结合，具有非凡几何解释。这是嵌入平直 $(D+1)$ 维时空、由闵可夫斯基坐标 $x^mu$ 参数化的 $D$ 维超曲面（“膜”）上的诱导体积测度。NG 场 $pi(x)$ 来自膜自发破缺额外维平移对称性。适当归一化后，膜沿额外维的位移是 $pi(x)\/sqrt(abs(Lambda_D))$。$Lambda_D$ 的符号决定额外维度度规符号。对正 $Lambda_D$，时空洛伦兹群 $S O(d, 1)$ 因而延拓为 $S O(d, 2)$；对负 $Lambda_D$ 延拓为 $S O(d + 1, 1)$。除任意标度选择外，我们得到两个不同 DBI 理论，区别在于额外维度几何。

DBI 拉格朗日量（10.49）不含任何无导数字段这一事实自动保证阿德勒零点。不过 $sigma = 2$ 增强的实现高度非平凡。乍看甚至不明显为什么使软极限增强所需的逐阶抵消竟然可能。我将在第 11 章说明这是 DBI 理论扩展对称性的后果。因此让我们更仔细看这一对称性。在额外维平移下，NG 场简单平移 $pi(x) -> pi'(x) = pi(x) + epsilon$。更有趣的是连接 $D$ 个物理维与额外维的旋转。它们可以用洛伦兹矢量 $epsilon^mu$ 参数化，其无穷小形式读作

#eqn("10.50")[$ delta pi(x) = sqrt(abs(Lambda_D)) epsilon_mu x^mu , quad delta x^mu = -("sgn" Lambda_D)/sqrt(abs(Lambda_D)) epsilon^mu pi(x) . $]

注意按 4.1 节定义这不是时空对称性，因为 $delta x^mu$ 依赖场 $pi(x)$。相反，（10.50）是广义局域变换的例子。其演化形式为

#eqn("10.51")[$ pi'(x) - pi(x) = sqrt(abs(Lambda_D)) epsilon_mu x^mu + ("sgn" Lambda_D)/sqrt(abs(Lambda_D)) epsilon^mu pi(x) partial_mu pi(x) , $]

它同时依赖 $pi(x)$ 及其导数。容易验证（10.49）在（10.51）下准不变。

=== 10.3.2 伽利略子与特殊伽利略子理论

操作上，DBI 理论形式受如此强约束，是因为其拉格朗日量只依赖 NG 场一阶导数。人们可能希望通过允许更高导数找到更多散射振幅增强超越普通阿德勒零点的理论例子。确实，可以通过令

#eqn("10.52")[$ cal(L)_("eff") = 1/2 (partial_mu pi)^2 + cal(L)_("int")(partial partial pi) $]

平凡实现 $sigma = 2$，其中 $cal(L)_("int")$ 是 $pi(x)$ 二阶导数的任意函数，其在 $pi$ 中的泰勒展开从四阶或更高开始。这本身虽不太有趣，却指向正确方向。也就是说，理论类（10.52）在所谓伽利略子对称性下明显不变：

#eqn("10.53")[$ delta pi(x) = epsilon + epsilon_mu x^mu . $]

相互作用拉格朗日量严格不变，而动能项准不变。仅有带标量参数 $epsilon$ 的常数平移不变性加上没有三次相互作用顶点，就已保证阿德勒零点。然而最终是完整伽利略子对称性（10.53）使散射振幅软极限增强；我将在第 11 章再次回到这点。现在自然要问是否存在一些相互作用，像动能项一样在（10.53）下仅准不变。若存在，这类相互作用必然每个场含少于两个导数，从而以非平凡方式实现 $sigma = 2$ 软极限。此外按幂计数，它们将主导（10.52）中 $cal(L)_("int")(partial partial pi)$ 型相互作用。

找出所有准不变拉格朗日量需要检查自发破缺对称性的相对李代数上同调，正如 8.1 节在特殊情形观察到的。对伽利略子对称性，详细分析表明 [13]：在 $D$ 维时空中有 $D + 1$ 个代数独立的准不变伽利略子拉格朗日量，

#eqn("10.54")[$ cal(L)_("Gal")^((n)) equiv epsilon^(mu_1 ... mu_n lambda_(n+1) ... lambda_D) epsilon^(nu_1 ... nu_n lambda_(n+1) ... lambda_D) pi (partial_(mu_1) partial_(nu_1) pi) ... (partial_(mu_n) partial_(nu_n) pi) , $]

其中 $n = 0, ..., D$。所有 $cal(L)_("Gal")^((n))$ 在伽利略子对称性（10.53）下的准不变性明显。第一个 $cal(L)_("Gal")^((0)) = (-1)^(D-1) D! pi$ 只是快子。为使 EFT 微扰良定义应丢弃它。下一个伽利略子拉格朗日量 $cal(L)_("Gal")^((1)) = (-1)^(D-1) (D - 1)! pi square pi$ 至多重标度与分部积分后只是动能项。每个 $n >= 2$ 的相互作用拉格朗日量 $cal(L)_("Gal")^((n))$ 或其任意线性组合都实现散射振幅的 $sigma = 2$ 增强软极限。人们可能担心三次算符 $cal(L)_("Gal")^((2))$ 的存在。不过这无害。也就是说，在拉格朗日量类

#eqn("10.55")[$ cal(L)_("Gal") = sum_(n=0)^D c_n cal(L)_("Gal")^((n)) $]

中，耦合 $c_n$ 可以通过称为伽利略子对偶的单参数变换群重新标定 [14, 15]。这相当于场重定义，因而不影响理论 $S$ 矩阵。总可以用它令 $c_2 = 0$。

伽利略子理论（10.55）中的四粒子振幅是粒子能量–动量 6 次齐次函数。置换不变性连同约束 $s + t + u = 0$ 意味着振幅在整体归一化意义下等于 $s^3 + t^3 + u^3$。因此在伽利略子理论中四粒子振幅双重增强，$sigma = 3$。是否可能调整（10.55）中 $c_n$ 值以对所有多粒子振幅保持 $sigma = 3$？答案是肯定的，所得单参数理论族称为特殊伽利略子。

散射振幅软极限的进一步增强与另一个隐藏对称性相关联 [16]。考虑无穷小变换

#eqn("10.56")[$ delta_epsilon pi(x) equiv epsilon_(mu nu) (x^mu x^nu + 1/Lambda_(D+2) partial_mu pi(x) partial_nu pi(x)) , $]

其中 $Lambda_(D+2)$ 是质量量纲为 $D + 2$ 的（非零）常数，$epsilon_(mu nu)$ 是无迹对称参数张量。这是广义局域变换的另一个非平凡例子。为检查（10.56）是否使拉格朗日量（10.55）准不变，只需考察相应作用量平移的变分 $delta_epsilon S_("Gal")$ 关于 $pi$。直接计算给出

#eqn("10.57")[$ & (delta(delta_epsilon S_("Gal")))/(delta pi) = 2 sum_(n=0)^D c_n [n(n + 1) X_n \
  & quad + 1/Lambda_(D+2) (D - n)(D - n - 1) X_(n+2)] , \
  & X_n equiv epsilon^(mu_1 ... mu_n lambda_(n+1) ... lambda_D) \
  & quad times epsilon^(nu_1 ... nu_n lambda_(n+1) ... lambda_D) epsilon_(mu_n nu_n) \
  & quad times product_(i=1)^(n-1) (partial_(mu_i) partial_(nu_i) pi) ; $]

希望验证的读者可能想利用辅助恒等式

#eqn("10.58")[$ & epsilon^(mu_1 ... mu_(n+2) lambda_(n+3) ... lambda_D) \
  & quad times epsilon^(nu_1 ... nu_(n+2) lambda_(n+3) ... lambda_D) epsilon_(mu_(n+2) nu_(n+2)) \
  & quad times product_(i=1)^(n+1) (partial_(mu_i) partial_(nu_i) pi) \
  & = 1/((D - n)(D - n - 1)) epsilon^(mu_1 ... mu_n lambda_(n+1) ... lambda_D) \
  & quad times epsilon^(nu_1 ... nu_n lambda_(n+1) ... lambda_D) \
  & quad times [epsilon_(alpha beta n) (partial_alpha partial_(mu_n) pi)(partial_beta partial_(nu_n) pi) \
  & quad quad times product_(i=1)^(n-1) (partial_(mu_i) partial_(nu_i) pi) \
  & quad quad - (partial_alpha partial_beta pi) product_(i=1)^n (partial_(mu_i) partial_(nu_i) pi)] . $]

拉格朗日量（10.55）的准不变性现在等价于（10.57）消失，导致耦合 $c_n$ 的递推关系，其解为

#eqn("10.59")[$ c_(2n) = ((-1)^n)/Lambda_(D+2)^n binom(D, 2n) (c_0)/(2n + 1) , quad c_(2n+1) = ((-1)^n)/Lambda_(D+2)^n (1/D) binom(D, 2n + 1) (c_1)/(n + 1) . $]

原则上我们有两种独立类型的理论。然而偶数集合 $c_(2n)$ 不可避免地包含因物理原因丢弃的快子算符 $cal(L)_("Gal")^((0))$。因此只剩奇数项 $c_(2n+1)$，即 NG 场 $pi$ 中为偶数的伽利略子算符（10.54）。参数 $c_1$ 由要求动能项适当归一化固定。特殊伽利略子理论唯一的真正参数因此是进入对称变换（10.56）的标度 $Lambda_(D+2)$。特别在 $D = 4$ 时空维中，唯一有效耦合是 $c_3 = -c_1\/(2 Lambda_6)$。经若干分部积分，特殊伽利略子理论的拉格朗日量可写成

#eqn("10.60")[$ cal(L)_("D=4")^("sGal") approx 1/2 (partial_mu pi)^2 - 1/(12 Lambda_6) [(partial_mu pi)^2 (square pi)^2 - (partial_nu partial_lambda pi)^2] . $]

关于特殊伽利略子理论众多迷人性质的近期综述见 [17]。

迄今我们发现三种以非平凡方式实现散射振幅增强软极限的理论：DBI、伽利略子与特殊伽利略子。值得注意的是，就单 NG 玻色子相对论 EFT 而言就只有这些 [18]。刻画具有 $sigma >= 2$ 与多个 NG 玻色子的理论图景，在写作本书时仍是开放问题。下面我概述一种基于对称性的方法，原则上使识别候选多味 EFT 直截了当。在 10.4 节，我将介绍一种完全不同的方法，仅利用壳上振幅的已知红外性质与一般量子场论原理。这种方法在证明不可能存在上述三种理论之外的其他非平凡软行为方面非常高效。

=== 10.3.3 从对称性得到增强软极限的有效理论

我已暗示但尚未证明，DBI 与伽利略子理论中散射振幅的增强软极限是对称性的后果。额外对称性不可能是内部的，因为那只会导致对散射振幅的线性约束，或者更糟，若自发破缺则产生额外 NG 玻色子。确实，瞥一眼（10.50）与（10.53）可见我们处理的是对时空坐标有非平凡依赖、由洛伦兹矢量参数化的变换。受此观察引导，现在说明这类对称性的存在受群论一致性要求严重约束。本小节讨论是 [19] 发展框架的特殊情形。

考虑单种 NG 玻色子的 EFT。该 EFT 的对称性由角动量算符 $J_(mu nu)$ 与能量–动量 $P_mu$ 以及自发破缺标量生成元 $Q$ 生成。$J_(mu nu)$ 与 $P_mu$ 之间的交换关系由庞加莱代数固定。此外 $[J_(mu nu), Q] = 0$ 表示 $Q$ 是标量，而 $[P_mu, Q] = 0$ 是 $Q$ 生成内部对称性所需。现在添加洛伦兹矢量算符 $K_mu$，生成负责散射振幅软极限增强的尝试性隐藏对称性。洛伦兹不变性把 $K_mu$ 与其他生成元的交换关系限制为#footnote[在 $D = 3$ 或 $D = 4$ 时空维，部分交换关系可加入含 LC 张量的附加项。不过结果证明这些无关紧要，因为它们要么被雅可比恒等式禁止，要么可吸收进生成元重定义。]

#eqn("10.61")[$ [J_(mu nu), K_lambda] = i(g_(nu lambda) K_mu - g_(mu lambda) K_nu) , quad [P_mu, K_nu] = i(a g_(mu nu) Q + b J_(mu nu)) , \
  quad [K_mu, K_nu] = i c J_(mu nu) , quad [K_mu, Q] = i(d P_mu + e K_mu) . $]

参数 $a, b, c, d, e$ 不能任意取值，因为要对应良定义李代数，交换关系必须满足一组雅可比恒等式。直接计算导致代数独立约束 $a e = 0$、$b = 0$、$c = -a d$。若 $[P_mu, K_nu]$ 非零（这是 $K_mu$ 生成对称性影响散射振幅动量依赖所必需的），则 $a$ 也必须非零。通过 $Q -> Q\/a$ 重定义 $Q$ 吸收它后，（10.61）中未被洛伦兹不变性固定的三个交换关系约化为

#eqn("10.62")[$ [P_mu, K_nu] = i g_(mu nu) Q , quad [K_mu, K_nu] = -i v J_(mu nu) , quad [K_mu, Q] = i v P_mu , $]

用简写 $v equiv a d$。

$v = 0$ 情形描述伽利略子变换（10.53）的李代数。这里 $Q$ 生成带参数 $epsilon$ 的常数平移，$K_mu$ 生成带参数 $epsilon_mu$ 的线性平移。剩下处理 $v != 0$ 情形。这里参数可通过把 $Q$ 与 $K_mu$ 同时按 $sqrt(abs(v))$ 重标而几乎消去。$v$ 剩下的只是其符号，通过 $[K_mu, K_nu] = minus.plus i J_(mu nu)$ 与 $[K_mu, Q] = plus.minus i P_mu$ 进入。最后通过识别 $J_(mu, D+1) equiv K_mu$、$P_(D+1) equiv Q$ 以及 $g_(D+1, D+1) equiv plus.minus 1$ 把 $K_mu$ 与 $J_(mu nu)$ 合并、$Q$ 与 $P_mu$ 合并，瞧，我们得到 $(D + 1)$ 维庞加莱代数。其 $v = +1$ 版本基于 $S O(d, 2)$ 时空旋转群，而 $v = -1$ 版本基于 $S O(d + 1, 1)$。它们恰好对应 DBI 理论的两种变体。

我们通过简单李代数论证成功恢复了 DBI 与伽利略子理论的对称性。基于对称性的方法的用途当然不止于此。它可以进一步走向显式构造尊重对称性的有效作用量。不过这需要把第 7、8 章发展的技巧推广到坐标依赖对称性。

这里概述的导致散射振幅软极限增强的候选对称性分类可以向多个方向扩展。第一，我们可能想看到特殊伽利略子理论如何纳入。如（10.56）所提示，这需要添加另一组张成洛伦兹群无迹对称张量表示的生成元。虽然推导所有李代数约束现在更费力，最终可恢复（10.56）及（10.60）作为唯一物理相关解 [19]。类似推理在 [20] 中用于证明 $D = 4$ 维不存在以非平凡方式实现 $sigma >= 4$ 软极限增强的单 NG 玻色子 EFT。最后，李代数（10.61）可以扩展以允许多味 NG 玻色子。结果表明这是刻画潜在有趣 EFT 图景的高效工具 [21]。DBI 与伽利略子理论有自然的多味推广。然而，允许我们无歧义预测 $sigma$ 值的对称性与散射振幅软极限渐近行为之间的精确关系仍然未知。

== 10.4 软递归

没有任何 NG 玻色子散射入门能在不至少简要提及过去几十年发展的壳上振幅方法的情况下完整。鉴于本书背景，我把讨论限制到 NG 玻色子 EFT 的壳上递归关系。这些是 originally 为杨–米尔斯理论由 Britto、Cachazo、Feng 与 Witten 设计的框架的改编。感兴趣的读者会在 [4] 第 3 章找到后者的介绍。

我们回到多 NG 玻色子味的广泛 EFT 类。为记号简单，我将省略味与动量标签，把 $n$ 粒子散射过程的壳上树级振幅简记为 $cal(A)_n$。现在假设我们能够复化过程中的能量–动量 $p_i^mu -> hat(p)_i^mu(z)$，使得所有 $hat(p)_i^mu(z)$ 都是 $z in CC$ 的线性函数且满足 $hat(p)_i^mu(0) = p_i^mu$。当然仍要求 $hat(p)_i^mu(z)$ 之和为零，并对任何 $z in CC$ 保持壳上 $[hat(p)_i(z)]^2 = 0$。于是散射振幅 $cal(A)_n$ 复化为复平面上的亚纯函数 $hat(cal(A))_n(z)$。此外，对任何满足 $F_n(0) = 1$ 的全纯函数 $F_n(z)$，函数 $hat(cal(A))_n(z)\/[z F_n(z)]$ 也亚纯，且在 $z = 0$ 有简单极点，留数为 $hat(cal(A))_n(0) = cal(A)_n$。留数定理于是意味着沿包围原点的无穷小圆积分：

#eqn("10.63")[$ cal(A)_n = 1/(2 pi i) integral (hat(cal(A))_n(z))/(z F_n(z)) dif z . $]

由同一留数定理，积分也可以用复平面其他极点（可能包括无穷远留数）的留数表示。这是壳上递归技巧背后的中心思想。为继续，需要更具体说明能量–动量变量的复化，还需要振幅在 $z -> infinity$ 渐近行为的输入。它们一起允许我们为手头 EFT 裁剪函数 $F_n(z)$。

=== 10.4.1 复化运动学

要求 $hat(p)_i^mu(z)$ 关于 $z$ 线性且在 $z = 0$ 约化为 $p_i^mu$，其解为

#eqn("10.64")[$ hat(p)_i^mu(z) = p_i^mu + z q_i^mu $]

其中 $q_i^mu$ 任意。然而如果 $q_i^mu$ 平行于 $p_i^mu$，壳上条件 $[hat(p)_i(z)]^2 = 0$ 最容易满足。我将用实常数 $c_i$#footnote[本小节内始终显式表示散射过程中粒子的求和。因此（10.65）中重复指标“$i$”不隐含求和。] 参数化这样的 $q_i^mu$：

#eqn("10.65")[$ hat(p)_i^mu(z) equiv p_i^mu (1 - c_i z) . $]

这称为能量–动量变量的全线软平移。还必须处理的最后一个要求是总能量–动量守恒，它导致

#eqn("10.66")[$ sum_(i=1)^n c_i p_i^mu = 0 . $]

我将始终假定一般运动学构型，忽略能量–动量 $p_i^mu$ 之间的偶然线性依赖。这等价于假定 $p_i^mu$ 作为 $D times n$ 矩阵具有与能量–动量守恒一致的最大可能秩，即 $min(D, n - 1)$。由秩–零度定理，（10.66）解集张成一个维数为 $n - min(D, n - 1) >= 1$ 的矢量空间。总是保证存在的一维子空间对应于 $c_1 = ... = c_n$。然而希望有使所有 $c_i$ 不同的解。这将允许我们通过调节 $z -> 1\/c_i$ 探测单个粒子的单软极限。这类解的存在要求 $D < n - 1$，或更好 $n >= D + 2$。

全线软平移（10.65）不能访问所有散射振幅的单软极限，且随时空维数 $D$ 增大问题更严重。这促使 [18] 引入替代方案，对 $n$ 个粒子的无交子集组合（10.64）与（10.65）。为说明思想，我将简要概述（10.65）的最小修改，称为除一线外全软平移。它对前 $n - 1$ 个粒子应用（10.65），但对最后一个使用（10.64）：

#eqn("10.67")[$ hat(p)_i^mu(z) equiv p_i^mu (1 - c_i z) quad "for" i = 1, ..., n - 1 , quad hat(p)_n^mu(z) equiv p_n^mu + z q_n^mu . $]

能量–动量守恒与壳上条件现在要求

#eqn("10.68")[$ q_n^mu = sum_(i=1)^(n-1) c_i p_i^mu , quad q_n^2 = p_n dot q_n = 0 . $]

（10.68）第一关系可看作 $q_n^mu$ 的定义。第二关系则构成对 $c_1, ..., c_(n-1)$ 的两个齐次约束，一个线性一个二次。这在所有 $c_i$ 的 $RR^(n-1)$ 空间中定义 $(n - 3)$ 维超曲面。该超曲面总包含一维线性子空间 $c_1 = ... = c_(n-1)$，这由能量–动量守恒保证。其他非平凡 $c_i$ 解存在要求 $n - 3 > 1$，即 $n >= 5$，与时空维数 $D$ 无关。我们发现对任何 $D >= 4$，除一线外全平移适用于比全线平移更广泛的振幅集。代价是它只允许访问 $n$ 个粒子中 $n - 1$ 个的软极限。

=== 10.4.2 壳上振幅的递归关系

现在我们准备处理复化振幅。考虑具有软缩放参数 $sigma$ 的 EFT。按定义，该理论中任何复化 $n$ 粒子振幅 $hat(cal(A))_n(z)$ 对应用了（10.65）的任何粒子在 $z = 1\/c_i$ 处有 $sigma$ 阶零点。于是有利地令

#eqn("10.69")[$ F_(n, sigma)(z) equiv product_(i=1)^(n_s) (1 - c_i z)^sigma , $]

其中全线平移 $n_s = n$，除一线外全平移 $n_s = n - 1$。这样选择 $F_n(z)$ 分别为在不引入新极点的情况下最大压低（10.63）中被积函数在 large $z$ 行为而优化。只要

#eqn("10.70")[$ m < n_s sigma , $]

其中 $m$ 是 $cal(A)_n$ 作为能量–动量函数的次数，这种压低足以消除无穷远极点。

#example("10.6", [
  约束（10.70）对很大一类 EFT 满足。第一，定义在对称陪集空间上的（10.16）类任何 EFT 对任何 $n$ 都有 $(m, sigma) = (2, 1)$。这来自任何连通树级费曼图都成立的相互作用顶点数 $V$ 与内传播子数 $I$ 之间关系 $V = I + 1$。第二，DBI 理论（10.49）的拉格朗日量每个场含一个导数。结果传播子带来的能量–动量负幂被相邻相互作用顶点恰好抵消。剩下实际上每一条外腿一个导数，因此 DBI 理论 $(m, sigma) = (n, 2)$。最后，$D = 4$ 维特殊伽利略子理论包含单个带六个导数的四次相互作用顶点。这给出 $m = 6V - 2I$ 与 $n = 4V - 2I$，因此 $(m, sigma) = (2n - 2, 3)$。
])

由于无穷远无极点且 $F_(n, sigma)(z)$ 不引入新极点，（10.63）被积函数的所有 $z != 0$ 极点都来自 $hat(cal(A))_n(z)$ 内部传播子。考虑把散射过程中所有粒子分成两个无交子集 $I$ 与 $tilde(I)$。在贡献于树级振幅 $hat(cal(A))_n(z)$ 的所有图中，有一个子集可通过切断单条传播子把 $I$ 与 $tilde(I)$ 中粒子分开。这个图子集定义一个因子化道，我将简单用字母 $I$ 标记；图示见图 10.3。总可以把标签 $I, tilde(I)$ 分配得使第 $n$ 个粒子属于 $tilde(I)$。于是即使使用除一线外全平移，$c_i$ 对 $I$ 中所有粒子也都有良好定义。用简写

#eqn("10.71")[$ P_I^mu equiv sum_(i in I) p_i^mu , quad Q_I^mu equiv sum_(i in I) c_i p_i^mu , $]

分隔 $I$ 与 $tilde(I)$ 的传播子中的复能量–动量为 $P_I^mu - z Q_I^mu$。这导致 $z = z_I^(plus.minus)$ 处两个极点，其中

#eqn("10.72")[$ z_I^(plus.minus) = 1/(Q_I^2) [P_I dot Q_I plus.minus sqrt((P_I dot Q_I)^2 - P_I^2 Q_I^2)] . $]

在这些极点附近，复振幅 $hat(cal(A))_n(z)$ 因子化为

#eqn("10.73")[$ hat(cal(A))_n(z) arrow.r^(z -> z_I^(plus.minus)) (hat(cal(A))_I(z_I^(plus.minus)) hat(cal(A))_(tilde(I))(z_I^(plus.minus)))/((P_I - z Q_I)^2) = (z_I^+ z_I^-)/((z - z_I^+)(z - z_I^-)) (hat(cal(A))_I(z_I^(plus.minus)) hat(cal(A))_(tilde(I))(z_I^(plus.minus)))/(P_I^2) . $]

这里 $hat(cal(A))_I(z_I^(plus.minus))$ 是 $I$ 中粒子散射的复化壳上振幅，$hat(cal(A))_(tilde(I))(z_I^(plus.minus))$ 类似。我们到达关键结果：只要 $n$ 粒子振幅 $cal(A)_n$ 能用 10.4.1 节引入的某种处方复化，它就可以从粒子数更少的壳上振幅重构。重要的是，这种软递归适用于整个振幅。这一观察是符号计算散射振幅方法的核心，避免普通微扰论的组合爆炸。实践中只需显式计算少数“种子”振幅。所有更高点振幅随后可以递归重构。

#example("10.7", [
  在 $D = 4$ 时空维，全线平移（10.65）可用于任何 $n >= 6$ 的振幅。这留下 $cal(A)_4$ 与 $cal(A)_5$ 作为需要先验知道的种子。对只有偶相互作用顶点的理论，如例子 10.6 中的那些，只需显式计算四粒子振幅。这与我们先前关于对称陪集空间上 EFT 结构所学一致。也就是说，由（10.42）可知四次相互作用顶点已经唯一固定整个有效拉格朗日量。DBI 理论同样如此。
])

让我们把递归纲领执行到底。对所有因子化道求和后，（10.63）成为 [22]

#eqn("10.74")[$ cal(A)_n = sum_I 1/(P_I^2) [(hat(cal(A))_I(z_I^+) hat(cal(A))_(tilde(I))(z_I^+))/((1 - z_I^+\/z_I^-) F_(n, sigma)(z_I^+)) + (hat(cal(A))_I(z_I^-) hat(cal(A))_(tilde(I))(z_I^-))/((1 - z_I^-\/z_I^+) F_(n, sigma)(z_I^-))] . $]

求和遍历粒子的所有划分，即每对 $I, tilde(I)$ 只计一次。这是主方程，允许通过符号计算递归构造树级散射振幅。不过递归第一步常常可以手算。也就是说，若函数 $hat(cal(A))_I(z)$、$hat(cal(A))_(tilde(I))(z)$ 自身不含因子化极点，（10.74）中被加项可以用亚纯函数 $hat(cal(A))_I(z) hat(cal(A))_(tilde(I))(z)\/[z F_(n, sigma)(z) (P_I - z Q_I)^2]$ 的留数解释。该函数在 $z = 1\/c_i$ 也有极点，因为不同于 $hat(cal(A))_n(z)$ 本身，$hat(cal(A))_I(z)$ 与 $hat(cal(A))_(tilde(I))(z)$ 不在壳上，因而在这些点不一定消失。于是可以用留数定理把 $z_I^(plus.minus)$ 处极点和重写为 $z = 0$ 与 $z = 1\/c_i$ 处极点之和：

#eqn("10.75")[$ cal(A)_n = sum_I (hat(cal(A))_I(0) hat(cal(A))_(tilde(I))(0))/(P_I^2) + sum_(i=1)^(n_s) "Res"_(z = 1\/c_i) (hat(cal(A))_I(z) hat(cal(A))_(tilde(I))(z))/(z F_(n, sigma)(z) (P_I - z Q_I)^2) . $]

第一项计入 $cal(A)_n$ 带内传播子的图贡献。因此第二项必须匹配有效拉格朗日量中接触 $n$ 点算符对 $cal(A)_n$ 的贡献。

#example("10.8", [
  $D = 4$ 维特殊伽利略子理论（10.60）有单个四次相互作用顶点。应用于六粒子振幅时，因此预期（10.75）第二项消失。为检验，把拉格朗日量改写为
  #eqn("10.76")[$ cal(L)_("D=4")^("sGal") approx 1/2 (partial_mu pi)^2 - 1/(24 Lambda_6^3) epsilon^(mu_1 mu_2 mu_3 lambda nu_1 nu_2 nu_3) epsilon^(nu_1 nu_2 nu_3 lambda) pi product_(i=1)^3 (partial_(mu_i) partial_(nu_i) pi) . $]
  相互作用顶点的费曼规则为 $[-i\/(6 Lambda_6^3)] G(p_1, p_2, p_3)$，其中 $p_1^mu, p_2^mu, p_3^mu$ 是顶点处四个四动量中的任意三个，$G$ 表示相应格拉姆行列式。由于后者是其所有自变量的 2 次齐次函数，对六个粒子到两个三元组 $I, tilde(I)$ 的任何划分都有
  #eqn("10.77")[$ hat(cal(A))_I(z) hat(cal(A))_(tilde(I))(z) = 1/(6 Lambda_6^3)^2 G({p_i}_(i in I)) G({p_j}_(j in tilde(I))) product_(k=1)^6 (1 - c_k z)^2 . $]
  我隐式使用了全线平移。注意即使取 $sigma = 2$ 而非 $sigma = 3$ 的 $F_(n, sigma)(z)$，判据（10.70）也满足。这样选择的好处是分母项 $F_(n, sigma)(z)$ 随后被（10.77）最后因子完全抵消。这确实使（10.75）第二项消失，因为 $z = 1\/c_i$ 处留数平凡为零。
])

（10.74）的推导不适用于软极限非零的理论，那里 $sigma = 0$ 且（10.70）不能成立。这里有两个替代：要么用 $F_(n, 0)(z) = 1$ 并处理无穷远留数，要么用 $sigma >= 1$ 的 $F_(n, sigma)(z)$ 并处理随后 $z = 1\/c_i$ 处极点。后者可行，至少对（10.16）类型双导数 EFT，其中 $F_(n, 1)(z)$ 确保（10.63）被积函数足够压低。$z = 1\/c_i$ 处简单极点留数可以从几何软定理（10.27）或其更显式版本（10.31）提取。对导致（10.74）步骤稍作修改，现在给出 [8]

#eqn("10.78")[$ cal(A)_n = sum_I 1/(P_I^2) sum_(plus.minus) (hat(cal(A))_I(z_I^(plus.minus)) hat(cal(A))_(tilde(I))(z_I^(plus.minus)))/((1 - z_I^(plus.minus)\/z_I^(minus.plus)) F_(n, 1)(z_I^(plus.minus))) + sum_(i=1)^n (hat(nabla)_(a_i) hat(cal(A))_(n-1)(1\/c_i))/(product_(j != i) (1 - c_j\/c_i)) . $]

这里我用简写 $hat(cal(A))_(n-1)$ 表示移除了第 $i$ 个味指标为 $a_i$ 的粒子的振幅。当然仍可以把（10.78）第一项改写成（10.75）。

=== 10.4.3 软自举

现代散射振幅纲领力图在不借助拉格朗日量或其对称性的情况下构造振幅，甚至定义什么是量子场论。因此理解一般原理允许何种散射振幅软行为极其有趣。诸如（10.74）或其推广（10.78）的递归关系为约束可能 EFT 图景提供了多面工具。

在 [18] 中，软递归被用于推导对软缩放参数 $sigma$ 的一组界。最引人注目的结果是，在 $D >= 4$ 时空维，$sigma = 3$ 是以非平凡方式可实现的最大值。（任何 $sigma$ 都可以通过每场至少 $sigma$ 个导数的相互作用平凡实现。）除这一普遍界外，具有固定相互作用算符集的 EFT 中可达到的最大 $sigma$ 值也受每场导数数目约束。考虑概略类型 $(partial pi)^2 partial^(m-2) pi^(n-2)$ 的接触算符，并用参数 $rho equiv (m - 2)\/(n - 2)$ 刻画每场导数数目。因此 DBI 理论 $rho = 1$，所有伽利略子相互作用（10.54）$rho = 2$。那么软缩放参数受界 $sigma <= rho + 1$。这表明 DBI 与特殊伽利略子理论在固定 $rho$ 的理论类中最大化 $sigma$ 的意义下是“例外”的。对平移与旋转不变的非相对论 EFT 也可推出类似界 [1]。

仅 $sigma$ 与 $rho$ 的值不一定指定唯一 EFT。这里可通过所谓软自举程序获得进一步洞见，例如见 [23, 24]。在 $D <= 4$ 维，结合全线平移应用软递归所需的唯一种子振幅是 $cal(A)_4$ 与 $cal(A)_5$。它们是无交换贡献的接触振幅。因此它们是粒子能量–动量 $m$ 次（或曼德尔施塔姆变量 $m\/2$ 次）的多项式。这些多项式受能量–动量守恒与置换不变性限制，其完全分类通常直截了当。有了候选种子振幅列表，就可以通过（10.74）或（10.78）构造更高点振幅。递归结果必须独立于满足（10.66）或（10.68）的参数 $c_i$ 选择。未能通过此 $c_i$ 独立性检验表明种子振幅不对应任何良定义局域场论。

#notebox[
  严格说来，软自举不能用于证明基于固定种子振幅集的理论存在。那需要检验递归构造振幅到递归所有阶的 $c_i$ 独立性。在这方面，软自举与更传统的基于对称性的 EFT 方法很好地互补。后者在分离具有所需粒子组成与软行为的候选 EFT 方面高效，如 10.3.3 节所示。软自举能做的是证明除先验已知理论之外，具有给定软行为的其他理论不存在。
]

#figcetz("10.3", [八粒子散射过程中因子化通道示例。], fig_10_3())

== 参考文献

#refs[
#ref(1)[M.A. Mojahed, T. Brauner, J. High Energy Phys. 03, 086 (2022). https://doi.org/10.1007/JHEP03(2022)086]
#ref(2)[C. Cheung, M. Derda, A. Helset, J. Parra-Martinez, J. High Energy Phys. 08, 103 (2023). https://doi.org/10.1007/JHEP08(2023)103]
#ref(3)[C. Cheung, https://arxiv.org/abs/1708.03872]
#ref(4)[H. Elvang, Y.T. Huang, *Scattering Amplitudes in Gauge Theory and Gravity* (Cambridge University Press, Cambridge, 2015). https://doi.org/10.1017/CBO9781107706620]
#ref(5)[S. Weinberg, *The Quantum Theory of Fields*, vol. II (Cambridge University Press, Cambridge, 1996). https://doi.org/10.1017/CBO9781139644174]
#ref(6)[S. Weinberg, *The Quantum Theory of Fields*, vol. I (Cambridge University Press, Cambridge, 1995). https://doi.org/10.1017/CBO9781139644167]
#ref(7)[K. Kampf, J. Novotný, M. Shifman, J. Trnka, Phys. Rev. Lett. 124, 111601 (2020). https://doi.org/10.1103/PhysRevLett.124.111601]
#ref(8)[C. Cheung, A. Helset, J. Parra-Martinez, J. High Energy Phys. 04, 011 (2022). https://doi.org/10.1007/JHEP04(2022)011]
#ref(9)[J.M. Lee, *Introduction to Riemannian Manifolds* (Springer International Publishing, Cham, 2018). https://doi.org/10.1007/978-3-319-91755-9]
#ref(10)[I. Low, Phys. Rev. D91, 105017 (2015). https://doi.org/10.1103/PhysRevD.91.105017]
#ref(11)[I. Low, Phys. Rev. D93, 045032 (2016). https://doi.org/10.1103/PhysRevD.93.045032]
#ref(12)[C. Cheung, K. Kampf, J. Novotný, J. Trnka, Phys. Rev. Lett. 114, 221602 (2015). https://doi.org/10.1103/PhysRevLett.114.221602]
#ref(13)[G. Goon, K. Hinterbichler, A. Joyce, M. Trodden, J. High Energy Phys. 06, 004 (2012). https://doi.org/10.1007/JHEP06(2012)004]
#ref(14)[C. de Rham, M. Fasiello, A.J. Tolley, Phys. Lett. B733, 46 (2014). https://doi.org/10.1016/j.physletb.2014.03.061]
#ref(15)[K. Kampf, J. Novotný, J. High Energy Phys. 10, 006 (2014). https://doi.org/10.1007/JHEP10(2014)006]
#ref(16)[K. Hinterbichler, A. Joyce, Phys. Rev. D92, 023503 (2015). https://doi.org/10.1103/PhysRevD.92.023503]
#ref(17)[F. Přeučil, J. Novotný, J. High Energy Phys. 11, 166 (2019). https://doi.org/10.1007/JHEP11(2019)166]
#ref(18)[C. Cheung, K. Kampf, J. Novotný, C.H. Shen, J. Trnka, J. High Energy Phys. 02, 020 (2017). https://doi.org/10.1007/JHEP02(2017)020]
#ref(19)[M.P. Bogers, T. Brauner, J. High Energy Phys. 05, 076 (2018). https://doi.org/10.1007/JHEP05(2018)076]
#ref(20)[D. Roest, D. Stefanyszyn, P. Werkman, J. High Energy Phys. 08, 081 (2019). https://doi.org/10.1007/JHEP08(2019)081]
#ref(21)[M.P. Bogers, T. Brauner, Phys. Rev. Lett. 121, 171602 (2018). https://doi.org/10.1103/PhysRevLett.121.171602]
#ref(22)[C. Cheung, K. Kampf, J. Novotný, C.H. Shen, J. Trnka, Phys. Rev. Lett. 116, 041601 (2016). https://doi.org/10.1103/PhysRevLett.116.041601]
#ref(23)[H. Elvang, M. Hadjiantonis, C.R.T. Jones, S. Paranjape, J. High Energy Phys. 01, 195 (2019). https://doi.org/10.1007/JHEP01(2019)195]
#ref(24)[I. Low, Z. Yin, J. High Energy Phys. 11, 078 (2019). https://doi.org/10.1007/JHEP11(2019)078]
]