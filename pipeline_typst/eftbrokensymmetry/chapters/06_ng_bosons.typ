#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第6章　南部–戈尔德斯通玻色子

在第 2、3 章中，我们看到了一些例子，说明自发对称破缺（SSB）如何在谱中产生无质量粒子。我们对这些南部–戈尔德斯通（NG）玻色子的操作性理解，基于对某些标量场势的经典（树级）分析。本章的目的是建立对 NG 玻色子的一般理解，而不受特定模型或近似的限制。6.1 节建立基本直觉，解释 NG 玻色子从何而来，以及它们的谱如何与破缺对称性的性质相关。后续各节把这种直觉置于坚实基础之上。6.2 节证明所谓戈尔德斯通定理，它断言 NG 玻色子的存在是 SSB 的后果。6.3 节进而深入探讨给定系统中有多少 NG 玻色子，以及它们的数目如何与色散关系相关。这推广了第 3 章中的观察；快速总结见 3.3 节。总之，本章补全了第三、第四部分所需背景，那里将详细发展 SSB 的 EFT 形式体系。

== 6.1 直观图景

对 NG 玻色子的直观理解严重依赖序参量概念。为简单起见，考虑基态空间均匀的系统，并设想用弱局域微扰扰动它。在局部，系统停留在某个简并基态中在能量上是有利的。因此序参量将通过形成空间变化来响应微扰，同时处处保持在真空流形上。产生这种空间变化激发态的能量代价必须正比于序参量的梯度。这是因为均匀改变序参量只不过相当于选择不同的基态。于是可以想象序参量构型在越来越长的长度尺度上变化。在空间变化尺度趋于无穷的极限下，序参量梯度消失，能量代价必须趋于零。

这是一个完全一般的观察，与场变量选择和 SSB 背后的动力学无关。真正唯一必需的假定是自发破缺的对称性是连续的。这使得序参量可以在处处保持于真空流形的同时作光滑空间变化。我们得出结论：NG 玻色子是序参量的局域传播涨落，其能量在无限波长极限下趋于零。

把 NG 玻色子识别为序参量涨落未必是一一对应的。最终，我们想知道 NG 玻色子的精确谱；这尤其决定具有 SSB 的系统的低温热力学。为了建立破缺对称性与 NG 玻色子之间的字典，我们真正需要回答以下问题：

- 给定系统中有多少种不同的序参量涨落（NG 场）？
- 各种序参量涨落（NG 场）与谱中 NG 模式之间的对应是什么？

我将在接下来的两个小节中按此顺序处理这两个问题。

=== 6.1.1 序参量涨落的冗余性

我将基于 NG 玻色子作为序参量涨落的直观图像，该涨落在局部保持在真空流形上。可以把这种涨落想象为由具有坐标依赖参数的破缺对称变换从基态生成。这立即导致重要观察：由不同破缺对称性生成元诱导的涨落可能重合。

#example("6.1", [
  自由无质量相对论性标量场 $phi$ 的拉格朗日量为 $cal(L)[phi] = (1\/2)(partial_mu phi)^2$。该理论的作用量在多项式平移变换 $phi(x) -> phi(x) + epsilon_1 + epsilon_2^mu x_mu$ 下不变，其中 $epsilon_1, epsilon_2^mu$ 是常数参数。这一对称性必然自发破缺，序参量可选为 $chevron.l phi(x) chevron.r$。人们可能预期通过施加具有坐标依赖参数 $epsilon_1(x), epsilon_2^mu(x)$ 的多项式平移，得到 $D + 1$ 种不同的序参量涨落。然而，如果我们令 $epsilon_1(x) equiv epsilon_2^mu(x) x_mu$，把 $phi(x)$ 平移 $epsilon_2^mu(x) x_mu$ 就等同于把它平移 $epsilon_1(x)$。因此，与我们的多项式平移相关联的 $D + 1$ 个破缺生成元集合只对应于单个独立涨落，由 $phi(x) -> phi(x) + epsilon_1(x)$ 诱导。理论中唯一的独立 NG 场就是 $phi$ 本身。
])

一旦使参数依赖坐标就变得等价的对称性称为冗余的。这种冗余对时空对称性是典型的。然而正如例子 6.1 所示，对不影响时空坐标的点对称性也可能发生。下面是一个不那么平凡的例子，与任何结晶物相都相关。

#example("6.2", [
  在标量场的相对论性理论中，时空旋转生成元 $J^(mu nu)$ 与平移生成元 $P^mu$ 已知满足关系 $J^(mu nu) = x^mu P^nu - x^nu P^mu$。因此，具有反对称矩阵参数 $epsilon_2^(mu nu)$ 的局域旋转 $exp[(i\/2) epsilon_2^(mu nu)(x) J_(mu nu)]$ 等价于具有 $epsilon_1^mu(x) equiv -epsilon_2^(mu nu)(x) x_nu$ 的局域平移 $exp[i epsilon_1^mu(x) P_mu]$。现在设想一个时空旋转与平移（或其中一部分）都自发破缺的系统。例如在结晶固体中，所有连续空间旋转与平移都自发破缺。旋转显然是冗余的；唯一独立的 NG 场是那些与破缺平移相关联的场。它们参数化晶格的振动。
])

要记住的基本寓意是：独立序参量涨落的数目可能低于破缺对称性生成元的数目。我将在 6.3.1 节进一步精炼这一观察。关于局域对称变换冗余性的讨论，对第四部分发展破缺时空对称性的 EFT 非常重要。

=== 6.1.2 南部–戈尔德斯通场的正则共轭

谱中 NG 模式的数目可能低于独立 NG 场的数目，如果其中一些 NG 场彼此正则共轭。我们在 3.2 节看到了这一点。为作出与具体模型无关的陈述，我们需要把 NG 场正则共轭的可能性直接与破缺对称性联系起来。

假设我们有两个 NG 场 $pi^1$ 与 $pi^2$，与两个破缺对称性生成元 $Q_1, Q_2$ 相关联。不失一般性，可以假定在 $Q_(1,2)$ 生成的相应变换下，这些场变换为

#eqn("6.1")[$ pi^a -> pi^a + epsilon_b [delta_b^a + cal(O)(pi)] , quad a = 1, 2 . $]

确实，总可以选择场使得基态对应于 $pi^a = 0$。变换规则对 $pi^a$ 在该基态附近的泰勒展开的首个常数项非零，来自破缺对称性假定。于是 NG 场与破缺生成元的基可以对齐，使这个常数项简单地为 $pi^a -> pi^a + epsilon^a$。

此外假设我们能为 NG 场构造低能 EFT，其拉格朗日量包含带单个时间导数的项：

#eqn("6.2")[$ cal(L)_("eff") = rho_(12) pi^1 partial_0 pi^2 + ... . $]

省略号代表带多于一个导数或多于两个 NG 场的项。回想 4.2.1 节，对应于（6.1）的诺特流可以通过使参数 $epsilon^a$ 依赖坐标来识别。单从（6.2）就能提取诺特电荷密度的领头贡献：

#eqn("6.3")[$ J_1^0[pi] = -rho_(12) pi^2 + ... , quad J_2^0[pi] = +rho_(12) pi^1 + ... . $]

省略号现在代表带导数或多于一个 NG 场的项。

关键步骤来了：我将用两种不同方式计算 $J_2^0[pi]$ 在 $Q_1$ 生成的对称性下的变换。一方面，显然在（6.1）下 $J_2^0[pi] -> J_2^0[pi] + rho_(12) epsilon^1 + ...$。另一方面，可以把流看作量子算符，把同一变换表示为

#eqn("6.4")[$ exp(i epsilon^1 Q_1) J_2^0 exp(-i epsilon^1 Q_1) = J_2^0 + i epsilon^1 [Q_1, J_2^0] + cal(O)((epsilon^1)^2) . $]

NG 场在基态中消失。因此取真空期望值（VEV）后，比较我们的两个小计算可得

#eqn("6.5")[$ rho_(12) = i chevron.l [Q_1, J_2^0] chevron.r = -i chevron.l [Q_2, J_1^0] chevron.r , $]

第二个等式来自对 $J_1^0[pi]$ 与 $Q_2$ 作同样论证。

这是一个显著结果，而且尽可能与模型无关。在任何实现相同对称破缺模式的理论中，都可以通过诺特定理构造诺特流。于是计算对易子（6.5）的 VEV，就给出何时预期两个 NG 场正则共轭的简单判据：只要（6.5）非零。

#example("6.3", [
  我们已经在 5.3.1 节看到正则共轭与电荷对易子（6.5）之间的关系在起作用。确实，可以把其中的自由薛定谔场 $psi$ 看作对应于两个实 NG 场。它们又关联于自由薛定谔理论在 $psi$ 实部与虚部独立平移下的不变性。这些平移的生成元 $Q_R$ 与 $Q_I$ 的对易子，在量子化后结果非零。容易验证（5.36）所示对易子的归一化与（6.5）一致。（5.36）中的空间体积因子 $V$ 源于后者显示的是两个电荷的对易子，而不是一个电荷与一个电荷密度的对易子。
])

自由薛定谔理论虽然非相互作用，却不平凡，因为它使 VEV（6.5）来自对称代数中的中心电荷。让我们再看一个数学上更简单、物理上更熟悉的例子。

#example("6.4", [
  在理想（即空间均匀且各向同性）近似下，铁磁体与反铁磁体都具有由总自旋算符 $bold(S)$ 生成的对称性 $G tilde.eq S U(2)$。在两者的基态中，它都自发破缺到 $H tilde.eq U(1)$，由绕自旋排列轴的旋转组成。假设选择沿自旋空间第三方向取向的基态。那么 $H$ 由 $S_3$ 生成，而两个独立破缺生成元可选为 $S_(1,2)$。\
  铁磁体与反铁磁体的区别在于前者具有非零净磁化。这相当于非零 VEV $chevron.l S_3 chevron.r = -i chevron.l [S_1, S_2] chevron.r$。因此铁磁体中的两个 NG 场正则共轭。谱中只包含单个 NG 模式：铁磁磁振子。其长波色散关系已知在动量上是二次的。另一方面，在反铁磁体中 $chevron.l bold(S) chevron.r = 0$。因此反铁磁体的谱具有两个不同磁振子分支。其色散关系在长波极限下已知在动量上是线性的。
])

=== 6.1.3 总体图景

让我总结迄今所学。连续对称性的自发破缺意味着谱中存在无能隙模式：NG 玻色子。这可以看作序参量的传播涨落。这类 NG 模式的数目可能低于破缺对称性生成元的数目。发生这种减少有两种基本机制。

第一，不同破缺对称性生成元可能诱导彼此不可区分的序参量涨落。我将称此机制为“几何的”，以记住它代表对离壳 NG 场构型空间的限制。第二，独立 NG 场与谱中独立 NG 模式之间可能没有一一对应。只要一对 NG 场正则共轭就会发生，而这又要求电荷对易子（6.5）的非零 VEV。我将称此机制为“动力学的”，因为它限制在壳场或哈密顿量本征态的空间。为方便读者，破缺对称性、NG 场与 NG 模式之间对应的概要图示于图 6.1。这个方案直观简单但有些不精确。我将在 6.3 节回到给定系统中有多少 NG 模式的问题。

#figcetz("6.1", [可能导致谱中独立 NG 模式数目低于破缺对称性生成元数目的基本机制。当不同生成元诱导的序参量涨落彼此不可区分时，发生几何减少。动力学减少由电荷对易子（6.5）的非零 VEV 或 NG 场有效拉格朗日量中含单个时间导数的项所标志。], fig_6_1())

== 6.2 戈尔德斯通定理

戈尔德斯通定理是量子场论中最深刻的精确结果之一，值得比 6.1 节直观但手挥式的论证更仔细的证明。在接下来两个小节中，我将给出两个不同证明，精神上遵循戈尔德斯通、萨拉姆与温伯格的原始工作 [1, 2]。在此过程中，我将澄清定理所依赖的技术假定。寻求比我能提供的更高数学严格性的读者，建议参阅早期综述 [3] 或著作 [4]。

=== 6.2.1 算符证明

我将从在海森堡图景中使用量子场论算符形式主义的证明开始。不过在进入证明细节之前，需要花些时间列出技术假定。

第一，假定在无限空间体积极限下，系统具有未破缺的连续（时空）平移不变性。这保证存在由能量–动量算符 $P^mu$ 本征态构成的希尔伯特空间基。总可以（我也将隐式地）定义该算符使得基态能量与动量均为零。连续空间平移不变性假定事实上强得不必要。最低要求是未破缺离散平移不变性，这是有良好定义准粒子概念所必需的。证明随后沿相同步骤进行，代价是记号稍显杂乱 [5]。

第二，假定存在局域算符 $J^0(x)$，解释为守恒电荷的密度。电荷密度不应显式依赖时空坐标；这是保证平移性质

#eqn("6.6")[$ J^0(x) = e^(i P dot x) J^0(0) e^(-i P dot x) $]

所必需的。

现在定义有限空间区域 $Omega$ 中包含的总电荷：

#eqn("6.7")[$ Q_Omega(t) equiv integral_Omega d^d x J^0(bold(x), t) . $]

我们需要的最后一个假定是存在局域、与时间无关的算符 $Phi$，使得在所选基态 $|0 chevron.r$ 中的 VEV

#eqn("6.8")[$ chevron.l 0| [Q_Omega(t), Phi] |0 chevron.r $]

在 $Omega -> infinity$ 极限下非零且与时间无关。

正是最后一个假定抓住了 SSB 的精髓。把 $Q_Omega$ 看作与连续对称性相关联的诺特电荷。人们会忍不住说，在 $Omega -> infinity$ 极限下 $Q_Omega$ 本身变得与时间无关。但我们在 5.3 节看到，在无限体积极限下，代表自发破缺对称性的算符可能不良定义。只有对（6.8）中的对易子取 $Omega -> infinity$ 极限才安全，而不是对 $Q_Omega$ 本身。

#notebox[
  通常，积分电荷与时间无关是局域守恒律 $partial_mu J^mu = 0$ 的后果。不过严格说来这并非必需。采取这一额外步骤要求当 $Omega -> infinity$ 时表面积分 $integral_Omega d^d x partial_r J^r(bold(x), t)$ 消失。这个条件，甚至只施加于 VEV $chevron.l 0| [partial_r J^r(bold(x), t), Phi] |0 chevron.r$ 的更弱形式，在具有长程相互作用的系统中可能受损 [3]。这里我直接假定（6.8）与时间无关，以避免处理此问题。
]

把 $chevron.l 0|Phi|0 chevron.r$ 看作序参量。那么（6.8）除一个因子外，就是它在变换 $Phi -> exp(i epsilon Q_Omega) Phi exp(-i epsilon Q_Omega)$ 下的无穷小变分。假定（6.8）非零保证 $|0 chevron.r$ 不可能是 $Q_Omega$ 的本征态。因此 $Q_Omega$ 生成的对称性必然自发破缺。

现在我们准备证明系统中存在 NG 模式。我首先假定系统封闭在具有周期边界条件的有限体积 $V$ 中。于是希尔伯特空间容许动量本征态基 $|n, bold(p) chevron.r$，其中 $bold(p)$ 代表与边界条件一致的离散动量集合。在有限体积中，基态可以归一化为 $chevron.l m, bold(p)|n, bold(q) chevron.r = delta_(m n) delta_(bold(p) bold(q))$。标签 $n$ 表示态可能具有的所有其他量子数，例如多粒子态中的相对动量或内部自由度。

插入用 $|n, bold(p) chevron.r$ 表示的完备性关系并利用平移性质（6.6），VEV（6.8）可改写为

#eqn("6.9")[$ chevron.l 0| [Q_Omega(t), Phi] |0 chevron.r = sum_(n, bold(p)) integral_Omega d^d x (exp(-i p_n dot x) chevron.l 0|J^0(0)|n, bold(p) chevron.r chevron.l n, bold(p)|Phi|0 chevron.r \
  quad - exp(+i p_n dot x) chevron.l 0|Phi|n, bold(p) chevron.r chevron.l n, bold(p)|J^0(0)|0 chevron.r) . $]

这里 $p_n$ 是 $|n, bold(p) chevron.r$ 能量–动量的简写。现在回想 SSB 意味着简并基态存在。即使选取唯一真空 $|0 chevron.r$，其他替代基态也不会消失。它们在 $bold(p) = 0$ 的态 $|n, bold(0) chevron.r$ 中贡献于（6.9）。这是值得担心的吗？

在 5.3.1 节研究的自由薛定谔理论中，$chevron.l 0|J^0(0)|n, bold(0) chevron.r$ 按 $1\/sqrt(V)$ 缩放，参见（5.35）。这一观察结果是普遍的。在周期边界条件下，积分电荷 $Q_V(t)$ 平移不变。经典论证 [6] 表明 $Q_V(t)|0 chevron.r$ 的范数按 $sqrt(V)$ 缩放：

#eqn("6.10")[$ norm(Q_V(t)|0 chevron.r)^2 = integral_V d^d x chevron.l 0|J^0(bold(x), t) Q_V(t)|0 chevron.r = V chevron.l 0|J^0(0) Q_V(0)|0 chevron.r . $]

粗略地说，这意味着 $J^0(0)|0 chevron.r$ 的范数按 $1\/sqrt(V)$ 缩放，因而 $chevron.l 0|J^0(0)|n, bold(0) chevron.r$ 也如此。总之，在固定 $Omega$ 且增大 $V$ 时，替代基态对（6.9）的贡献按 $1\/sqrt(V)$ 被压低。如果（6.8）在无限体积极限下非零，它必须由非零动量激发主导。

现在可以切换到无限体积。这要求把基态归一化改为 $chevron.l m, bold(p)|n, bold(q) chevron.r = (2 pi)^d delta_(m n) delta^d(bold(p) - bold(q))$，并把（6.9）中对 $bold(p)$ 的求和替换为积分。保持 $Omega$ 仍有限，对 $bold(x)$ 的积分就相当于一的傅里叶变换：$integral_Omega d^d x e^(i bold(p) dot bold(x)) equiv (2 pi)^d delta_Omega^d(bold(p))$。记号强调 $delta_Omega^d(bold(p))$ 是狄拉克 $delta$ 函数的有限体积近似。于是有

#eqn("6.11")[$ chevron.l 0| [Q_Omega(t), Phi] |0 chevron.r = sum_n integral d^d p (exp[-i E_n(bold(p)) t] delta_Omega^d(bold(p)) chevron.l 0|J^0(0)|n, bold(p) chevron.r chevron.l n, bold(p)|Phi|0 chevron.r \
  quad - exp[+i E_n(bold(p)) t] delta_Omega^d(-bold(p)) chevron.l 0|Phi|n, bold(p) chevron.r chevron.l n, bold(p)|J^0(0)|0 chevron.r) , $]

其中 $E_n(bold(p)) = p_n^0$ 是态 $|n, bold(p) chevron.r$ 的色散关系。

按我们的假定，（6.8）应在 $Omega -> infinity$ 极限下非零且与时间无关。对大 $Omega$，函数 $delta_Omega^d(bold(p))$ 光滑但尖锐地峰在 $bold(p) = 0$ 附近。因此与时间无关要求只有满足

#eqn("6.12")[$ lim_(bold(p) -> 0) E_n(bold(p)) = 0 $]

的态才对（6.11）有贡献。假定（6.8）非零保证这样的态存在。它们必须是单粒子态，因为如果单粒子谱有能隙，多粒子谱也会有。我们于是证明了满足性质（6.12）的单粒子态 $|n, bold(p) chevron.r$ 存在，并且 $chevron.l 0|J^0(0)|n, bold(p) chevron.r$ 与 $chevron.l 0|Phi|n, bold(p) chevron.r$ 都非零。这就完成了戈尔德斯通定理的证明。

有一个简单直观的方式理解为什么 NG 模式必须满足（6.12）。假设我们事先知道存在由 $J^0$ 产生的单粒子态 $|n, bold(p) chevron.r$，且 $J^0$ 来自局域守恒律 $partial_mu J^mu = 0$。把平移性质（6.6）推广到 $J^mu$，立即得到 $chevron.l 0|J^mu(bold(x))|n, bold(p) chevron.r = exp(-i p_n dot x) chevron.l 0|J^mu(0)|n, bold(p) chevron.r$。利用流守恒以及 $chevron.l 0|J^0(0)|n, bold(p) chevron.r$ 非零这一事实，可知 $E_n(bold(p)) = bold(p) dot chevron.l 0|bold(J)(0)|n, bold(p) chevron.r \/ chevron.l 0|J^0(0)|n, bold(p) chevron.r$。这表明 NG 模式能量在长波极限下趋于零是 symmetry 的直接后果。戈尔德斯通定理的非平凡部分在于这样的 NG 态确实存在。

=== 6.2.2 有效作用量证明

现在我将给出戈尔德斯通定理的一个完全不同的证明，它将为下一节讨论 NG 场之间的冗余性铺平道路。在精神上，这个证明不基于流守恒，而是直接基于作用量的对称性。我将紧密遵循 [7] 的附录。

出发假定是存在作为场 $psi^i$ 泛函的作用量 $bold(Gamma)$。记号表明 $bold(Gamma)$ 是量子有效作用量，因为我们想对量子场论作出精确陈述。下面论证原则上同样适用于经典作用量 $S$。然而，场 $psi^i$ 不必是出现在 $S$ 中的“基本”场。它们可以是复合算符，并且选择使得 VEV $chevron.l psi^i chevron.r$ 是适合 SSB 的序参量。假定作用量在无穷小变换

#eqn("6.13")[$ delta psi^i(x) = epsilon F^i[psi, x](x) $]

下不变。与前面的算符证明不同，对称变换以及因而诺特流允许显式依赖坐标。

#notebox[
  先验地并不保证量子有效作用量 $bold(Gamma)$ 逐字继承经典作用量 $S$ 的所有对称性。结果表明，至少当 $F^i[psi, x]$ 关于场线性时，经典作用量与量子作用量上的对称变换相同；见 [8] 的 16.4 节。我在 5.2 节引入序参量概念时已经假定了这一点。因此，过渡到量子有效作用量所涉及的唯一限制是：对称性应保持泛函积分测度。这是排除量子反常所需要的，反常的存在会使戈尔德斯通定理失效。
]

作用量的不变性编码在条件

#eqn("6.14")[$ integral d^D y (delta bold(Gamma))/(delta psi^j(y)) F^j[psi, y](y) = 0 $]

中。再取一次变分导数并令场等于其 VEV $chevron.l psi^i(x) chevron.r equiv phi^i(x)$，得到

#eqn("6.15")[$ integral d^D y ((delta^2 bold(Gamma))/(delta psi^i(x) delta psi^j(y)))|_(psi = phi) F^j[phi, y](y) = 0 . $]

现在需要作用量与基态的连续平移不变性假定。于是 $bold(Gamma)$ 的二阶变分导数可以换成其傅里叶变换，即理论的逆传播子 $G^(-1 i j)[phi](p)$。把（6.15）乘以 $e^(i p dot x)$ 并对 $x$ 积分，便得到条件

#eqn("6.16")[$ G^(-1 i j)[phi](p) integral d^D y e^(i p dot y) F^j[phi, y](y) = 0 . $]

因此，只要（6.16）中的积分非零，传播子 $G_(i j)[phi](p)$ 就在能量–动量 $p_mu$ 处有奇点。谱表示保证这样的奇点只来自哈密顿量谱中的态。

由破缺对称性假定，代表序参量对称变换的 $F^j[phi, y]$ 非零。仅此就意味着对某些 $p_mu$，（6.16）中的积分必须非零。对与坐标无关的对称性，积分正比于 $delta^D(p)$。此外，对已知的坐标依赖对称性例子，$F^j[phi, y]$ 是坐标的多项式。在这类情形中，对 $y$ 积分导致 $delta^D(p)$ 的导数的线性组合。无论如何，我们得出结论：SSB 意味着存在能量在零动量极限下消失的模式，正如预期。

== 6.3 分类与计数

上述戈尔德斯通定理的两个证明都没有回答有多少 NG 玻色子的问题。为此需要额外努力。我将紧密遵循 6.1.3 节概述的方案。这意味着第一步需要知道：给定对称破缺模式，有多少独立 NG 场或序参量涨落。

=== 6.3.1 独立序参量涨落

我们给（6.13）添加指标 $A$，区分不同对称性生成元 $Q_A$ 的作用：$delta psi^i(x) = epsilon^A F_A^i[psi, x](x)$。回想把 NG 场看作序参量的局域涨落。生成这类涨落最容易（但非唯一；参见 4.2.1 节）的办法是把 $epsilon^A -> epsilon^A(x)$。于是序参量涨落之间的冗余性通过存在非零函数 $epsilon^A(x)$ 使得

#eqn("6.17")[$ epsilon^A(x) F_A^i[phi, x](x) = 0 $]

来检测。

对称变换之间的这一关系意味着量子理论逆传播子的零模之间有类似依赖。也就是说，把 $epsilon^A(x)$ 内的坐标换成对动量变量 $p_mu$ 的导数（记作 $nabla_mu$），结合（6.16）与（6.17）给出

#eqn("6.18")[$ epsilon^A(-i nabla) integral d^D y e^(i p dot y) F_A^j[phi, y](y) = 0 . $]

结论是：独立 NG 场的数目等于对称群 $G$ 的维数减去（6.17）线性无关解的数目。注意线性无关是在泛函意义下：把所有 $epsilon^A(x)$ 同乘函数 $f(x)$ 不算新解。

#notebox[
  统计独立 NG 场数目的规则在文献中没有既定形式。我的表述在精神上接近 [9]，不过那里函数 $epsilon^A(x)$ 只允许依赖对应于未破缺连续平移的坐标。这似乎限制过强，例如对结晶固体，其基态只保留离散平移不变性。\
  文献 [10] 提出了另一个类似（6.17）的冗余条件；另见综述 [11]。不过他们的判据用真空右矢与电荷密度算符表述。因此它也包含 NG 态在正则共轭下的冗余，我将在 6.3.2 节单独处理。最后，[12] 直接用逆传播子的零模表述了独立 NG 场的计数规则。\
  对破缺时空对称性，用（6.17）识别出的独立所谓 NG 场数目结果依赖序参量的具体选择。值得注意的是，其中一些场可能耦合到谱中的有能隙态。基于（6.17）的 NG 场经典计数规则遗漏了这一微妙之处。最好在掌握完整 EFT 机器后再处理。我将在第 13 章这样做。
]

作为基本合理性检查，考虑具有未破缺平移不变性的系统中自发破缺的内部对称性。此时 $F_A^i[phi, x]$ 不显式或通过序参量隐式依赖坐标。而且它是 $phi^i$ 的普通局域函数，因此条件（6.17）约化为 $epsilon^A(x) F_A^i(phi) = 0$。于是 $epsilon^A(x)$ 的唯一非平凡解对应于未破缺子群 $H$ 的生成元。因此独立 NG 场的数目等于 $"dim" G - "dim" H$。对自发破缺的内部对称性，NG 场与破缺对称性生成元一一对应。这是我们在第 3 章通过分析一组具体模型得出的道德教训之一。

通常，（6.17）的解来自作用于任意场构型的局域对称变换之间的冗余。例子 6.1 与例子 6.2 当然如此。不过条件（6.17）弱得多，因为它只要求基态局域对称变换的冗余。下面是后一种类型的非平凡例子。

#example("6.5", [
  螺旋磁体是自旋排列轴随位置逐渐变化的磁性材料；基本现象学见 [13]。最简单类型的螺旋磁态可以用单位矢量序参量
  #eqn("6.19")[$ chevron.l bold(n)(bold(x), t) chevron.r = (cos k z, sin k z, 0) , $]
  建模，其中 $k$ 是正常数。局域排列轴位于 $x y$ 平面内但绕 $z$ 轴旋转，形成螺距为 $2 pi \/ k$ 的螺旋。\
  为简单起见，假设发展螺旋序的材料具有立方晶格。例如无机化合物 MnSi 与 FeGe 就是如此；已知螺旋磁性材料的更全面列表见 [14] 第 2 节。于是该材料的低能物理表现出以下近似连续对称性（除时间平移外）：
  - 空间平移（T）：$bold(n)'(bold(x)', t) = bold(n)(bold(x), t)$，其中 $bold(x)' = bold(x) + bold(epsilon)$，$bold(epsilon) in RR^3$。
  - 空间–自旋旋转（R）：$bold(n)'(bold(x)', t) = R bold(n)(bold(x), t)$，其中 $bold(x)' = R bold(x)$，$R in S O(3)$。
  
  与普通（反）铁磁体不同，由于自旋–轨道耦合，自旋旋转不能与空间旋转分开考虑。这诱导了所谓贾洛申斯基–守谷相互作用，最终导致螺旋序（6.19）的发展。\
  以其演化形式，上述变换分别对应于函数 $T F_r^i = -partial_r n^i$ 与 $R F_r^i = -epsilon_(r s u) x^s partial_u n^i + epsilon^(i r j) n^j$。把相应的无穷小参数记作 $epsilon^r(bold(x), t)$（沿第 $r$ 方向平移）与 $omega^r(bold(x), t)$（绕第 $r$ 轴旋转），（6.17）变为
  #eqn("6.20")[$ epsilon^r(bold(x), t) partial_r chevron.l n^i(bold(x), t) chevron.r + omega^r(bold(x), t) [epsilon_(r s u) x^s partial_u chevron.l n^i(bold(x), t) chevron.r - epsilon^(i r j) chevron.l n^j(bold(x), t) chevron.r] = 0 . $]
  这归结为对参数函数的以下约束：
  #eqn("6.21")[$ omega^1(bold(x), t) sin k z = omega^2(bold(x), t) cos k z , quad omega^3(bold(x), t) = k [epsilon^3(bold(x), t) + y omega^1(bold(x), t) - x omega^2(bold(x), t)] . $]
  （6.21）的某些解是平凡的。首先，$epsilon^1$ 与 $epsilon^2$ 可以任意选择，因为它们根本不出现在（6.21）中。这些代表在 $x, y$ 方向上的未破缺平移。此外，还有一个未破缺对称性，对应于沿 $z$ 方向同时平移与绕 $z$ 轴旋转。它推广为（6.21）的解 $omega^3(bold(x), t) = k epsilon^3(bold(x), t)$ 与 $omega^(1,2)(bold(x), t) = 0$。\
  除识别未破缺对称性的三个平凡解外，（6.21）还有一个解代表序参量涨落的真正冗余。例如可以任意选择 $omega^1$，并调整 $omega^2, omega^3$ 使（6.21）满足。总之，对序参量（6.19），（6.17）有四个独立解。六个不同对称性生成元（三个平移与三个旋转）中，这留下仅两个独立 NG 场。这是一个我们本可以猜到的结果：单位矢量场 $bold(n)(bold(x), t)$ 恰好包含两个自由度。
])

这个例子表明，尽管可能乏味，把（6.17）作为关于 $epsilon^A(x)$ 的线性方程组求解是完全直接的。因此即使（6.17）没有给出独立 NG 场数目的显式表达式，它仍提供了找出这些场的 streamlined 算法程序。

=== 6.3.2 A 型与 B 型南部–戈尔德斯通玻色子

现在我们终于来到谱中有多少 NG 玻色子的问题。我将从具有未破缺平移不变性的系统自发破缺内部对称性的较简单情形开始。在这种情况下，保证有 $"dim" G - "dim" H$ 个 NG 场，与破缺对称性生成元一一对应。找出 NG 模式数目只需要对 6.1.2 节论证作轻微推广。

第一步，引入对易子矩阵

#eqn("6.22")[$ rho_(A B) equiv i chevron.l [Q_A, J_B^0] chevron.r . $]

平移不变性允许把它改写为 $rho_(A B) = i lim_(V -> infinity) chevron.l [Q_A, Q_B] chevron.r \/ V$。这清楚表明只要 $Q_A$ 或 $Q_B$ 未破缺，$rho_(A B) = 0$。因此对易子矩阵的非平凡部分位于其对破缺生成元 $Q_(a,b,...)$ 的限制，即 $rho_(a b)$。此外，$rho_(A B)$ 是实反对称的，因而可以通过对称性生成元的正交基变换分块对角化。用简写 $r_rho equiv "rank" rho$，这意味着 NG 场 $pi^a$ 有效拉格朗日量中关于时间导数线性的部分取形式

#eqn("6.23")[$ cal(L)_("eff") = rho_(12) pi^1 partial_0 pi^2 + ... + rho_(r_rho - 1, r_rho) pi^(r_rho - 1) partial_0 pi^(r_rho) + ... . $]

省略号表示带多于一个导数或两个 NG 场的算符。

这允许对 NG 场作唯一分类。$r_rho$ 个 NG 场 $pi^a$（$a = 1, ..., r_rho$）正则共轭成 $r_rho \/ 2$ 对。每个这样的对对应一个 B 型 NG 玻色子。除非有效拉格朗日量空间梯度部分发生偶然相消，B 型 NG 玻色子的色散关系通常在动量上是二次的。余下 NG 场 $pi^a$（$a = r_rho + 1, ..., "dim" G - "dim" H$）不出现在任何带单个时间导数的双线性算符中。它们各自对应一个 A 型 NG 玻色子。经验法则是：自由 A 型玻色子由拉格朗日量中带两个时间或两个空间导数的双线性算符描述。因此它们的色散关系在动量上是线性的。

我们得到 A 型与 B 型 NG 玻色子数目的简单计数规则 [15, 16]：

#eqn("6.24")[$ n_A = "dim" G - "dim" H - "rank" rho , quad n_B = 1/2 "rank" rho . $]

这完全基于对称破缺模式以及由矩阵 $rho_(A B)$ 编码的关于基态的一点额外信息，刻画了 NG 玻色子谱。$rho_(A B)$ 的可能值受未破缺对称性强力限制。首先，在具有未破缺洛伦兹不变性的系统中，拉格朗日量中带单个时间导数的项被禁止，因此 $rho_(A B) = 0$。这意味着 $n_A = "dim" G - "dim" H$，$n_B = 0$。所有相对论性 NG 玻色子都是严格线性色散关系的无质量粒子。

现在放宽洛伦兹不变性要求，但保留只有内部对称性自发破缺且系统具有连续平移不变性的假定。如果内部对称群 $G$ 还是紧致半单的，可以写出

#eqn("6.25")[$ rho_(A B) = i lim_(V -> infinity) (chevron.l [Q_A, Q_B] chevron.r)/V = -f_(A B)^C lim_(V -> infinity) (chevron.l Q_C chevron.r)/V , $]

其中 $f_(A B C)$ 是 $G$ 的结构常数。这表明守恒电荷本身的 VEV 可以作为 SSB 的序参量。VEV 集合 $chevron.l Q_C chevron.r$ 给出 $G$ 的伴随表示中的一个矢量。同时，它必须在 $H$ 作用下保持不变。因此矢量 $chevron.l Q_C chevron.r$ 必须对应于 $H$ 的平凡一维表示（单态）。在 $G$ 的李代数 $frak(g)$ 分解为 $H$ 的不可约多重态时寻找这样的单态，是分离候选序参量的快速方法。

如果 $H$ 很小甚至平凡，只关注 $G$ 伴随表示分解中的 $H$ 单态可能限制不够。不过我们可以做得更好。也就是说，总可以选择基态与生成元 $Q_A$ 的基，使得所有具有非零 VEV 的电荷彼此对易。该陈述的详细证明见 [7] 附录。因此，为识别守恒电荷序参量，只需限制到 $frak(g)$ 的嘉当子代数并在其中寻找 $H$ 单态。由李代数的通常根分解，$G$ 的所有生成元组织成对，其对易子位于 $frak(g)$ 的嘉当子代数中。这把 B 型 NG 玻色子唯一地映射到 $frak(g)$ 的相互共轭根对。

#example("6.6", [
  考虑对称破缺模式 $S U(n) -> U(n - 1)$，$n >= 2$ 为整数。未破缺子群 $H tilde.eq U(n - 1)$ 例如可以显式实现为块对角幺正矩阵集合，块大小分别为 1 与 $n - 1$。李代数 $frak(g) tilde.eq frak(s u)(n)$ 包含 $H$ 的唯一单态，即 $H$ 的 $U(1)$ 因子的生成元 $Q equiv "diag"(-n + 1, 1, ..., 1)$。\
  $2n - 2$ 个破缺生成元可以选为非零元素位于第一行与第一列的矩阵。它们张成 $S U(n - 1) subset H$ 的复 $(n - 1)$ 重态。由于所有破缺生成元都位于 $H$ 的单个多重态中，我们预期所有相应的 NG 玻色子要么是 A 型，要么是 B 型。实现哪一种取决于 VEV $chevron.l Q chevron.r$。如果 $chevron.l Q chevron.r = 0$，得到 $n_A = 2n - 2$ 与 $n_B = 0$。这发生在洛伦兹不变理论中，也例如发生在 $n = 2$ 的反铁磁体中。另一方面，如果 $chevron.l Q chevron.r != 0$，则破缺生成元成对贡献于 $rho_(A B)$。结果 $"rank" rho = 2n - 2$。按（6.24），于是得到 $n_A = 0$ 与 $n_B = n - 1$。$n = 2$ 的特殊情形对应于铁磁体。
])

#figcetz("6.2", [倾斜（反）铁磁体中自旋序的示意图。在铁磁体中，单个自旋略微偏离完美排列方向。另一方面，反铁磁体表现出自旋整体反向排列，并倾斜产生非零净磁化。两种情形中整个 $S U(2)$ 自旋旋转群都自发破缺。], fig_6_2())

#example("6.7", [
  作为 B 型 NG 玻色子来自破缺对称性生成元 VEV 的系统例子，考虑对称破缺模式 $S U(2) -> {e}$。这里未破缺子群平凡，任何生成元都可能获得非零 VEV。然而反对称矩阵的秩总是偶数。因此唯一可能是 $"rank" rho = 0$ 与 $"rank" rho = 2$。在后一种情形中，得到 $n_A = n_B = 1$。这在所谓倾斜（反）铁磁体中实现，示意图见图 6.2。
])

到目前为止，我假定了内部对称群 $G$ 是紧致半单的，以便（6.25）成立。当此假定不满足时，对易子矩阵（6.22）可能收到李代数 $frak(g)$ 中心电荷的贡献。例如自由薛定谔场就是如此。不深入细节，只提及这类中心扩张由所谓 $frak(g)$ 的第二李代数上同调分类。更多信息见 [17] 第 6 章。

对于不是内部的对称性（如时空对称性），NG 玻色子计数如何改变？在这种情况下，文献中没有已建立的一般结果。不过 6.1.2 节论证的简单性提示，基于电荷对易子（6.22）减少独立 NG 模式是稳健的。假设我们已经识别了一组独立 NG 场 $pi^a$。进一步假设可以把它们映射到一组破缺生成元 $Q_a$，后者通过诸如（6.1）的平移作用于场。我们可以把对易子矩阵的定义限制到生成元 $Q_a$。（6.22）中的 VEV 现在原则上可能依赖坐标，并且可能不再适合把 $J_B^0$ 替换为 $Q_B$ 的空间平均。然而论证的其余部分仍适用。我们仍将得到相同的识别：B 型 NG 玻色子对应于对易子具有非零 VEV 的破缺生成元对。在其中仍发现 B 型 NG 玻色子计数规则（6.24）有效的非平凡系统例子，包括外磁场中空间平移的中心扩张代数 [15]，以及存在拓扑缺陷（如畴壁 [18] 或线缺陷 [19]）时空间与内部对称性对易子的中心扩张。

== 6.4 类南部–戈尔德斯通模式

NG 玻色子的定义性质是它与对称性及其自发破缺的关系。在戈尔德斯通定理的算符证明（6.2.1 节）中，这通过 NG 态与破缺对称流耦合 $chevron.l 0|J^0(0)|n, bold(p) chevron.r$ 表现出来。在有效作用量证明（6.2.2 节）中，NG 玻色子通过有效势或作用量的平坦方向出现。许多物理系统具有上述性质的激发，却缺少 NG 玻色子的主要属性，即严格无能隙。由于它们与真正 NG 模式相似，我将称这样的激发为类 NG 玻色子。

与 SSB 相关模式不严格无能隙当然只有在戈尔德斯通定理某些假定被违反时才可能。通常的嫌疑是对称性。自然界中很少有严格对称性；这类对称性通常只存在于我们的模型中，在某种（可能很高的）精度内有效。在本章最后一节，我将简要综述 NG 样玻色子如何从仅近似成立的对称性产生的不同机制。

=== 6.4.1 赝南部–戈尔德斯通玻色子

考虑拉格朗日量可以分成在群 $G$ 下不变的部分与只在 $G$ 的某个真子群下不变的小微扰的理论：

#eqn("6.26")[$ cal(L) = cal(L)_("inv") + epsilon cal(L)_("pert") . $]

这是我之前用来隔离唯一基态的设置。区别在于现在想保持参数 $epsilon$ 小而非零。这称为显式对称破缺。

假设在极限 $epsilon -> 0$ 下，$G$ 对称性自发破缺。合理预期恢复小而非零的 $epsilon$ 会使谱绝热演化。戈尔德斯通定理预言的 NG 模式将继续存在，但其质量（能隙）不再严格为零。这样的“近似”NG 玻色子通常称为赝 NG 玻色子。

让我们试图对赝 NG 玻色子的能隙如何参数依赖 $epsilon$ 作出有根据的猜测。设想我们已经为系统中（赝）NG 玻色子导出了低能 EFT。微扰 $cal(L)_("pert")$ 对有效拉格朗日量的贡献可以按 $epsilon$ 的幂次组织。有效拉格朗日量双线性部分的领头贡献通常来自关于 $epsilon$ 线性的无导数算符。我将在第 8 章更仔细地证明这一主张，那里实际构造有效拉格朗日量。

余下论证取决于微扰趋于零极限下 NG 玻色子的类型。该类型仍由包含给定 NG 场的单个时间导数项的有无定义。对 A 型 NG 玻色子，双线性拉格朗日量包含两个时间导数，在傅里叶空间中转化为能量平方。另一方面，对 B 型 NG 玻色子，存在单个时间导数项并在低能极限下主导。这导致零动量处能量对 $epsilon$ 的以下参数依赖：

#eqn("6.27")[$ lim_(bold(p) -> 0) E(bold(p)) prop sqrt(epsilon) quad ("type-A" "pseudo-NG boson") , quad lim_(bold(p) -> 0) E(bold(p)) prop epsilon quad ("type-B" "pseudo-NG boson") . $]

#notebox[
  我使用引号是有原因的。赝 NG 玻色子没有既定、无歧义的分类。我所做的只是依赖谱在极限 $epsilon -> 0$ 下的连续性。此外，（6.27）中的参数缩放基于有效拉格朗日量中微扰具有相当特殊形式的假定。可以想象，即使对原本是 A 型的 NG 玻色子，$cal(L)_("pert")$ 也会在有效拉格朗日量中诱导一个带单个时间导数且系数正比于 $epsilon$ 某次幂的算符。那可能改变赝 NG 模式能隙随 $epsilon$ 缩放的方式。这正是 6.4.3 节引入的“有质量”NG 玻色子的情形。
]

应用 6.3.2 节讨论就能找出给定系统中应有多少赝 NG 玻色子。我将把存在微扰时作用量与基态的对称性分别记作 $G_epsilon$ 与 $H_epsilon$。类比（6.22），定义对易子矩阵 $rho_epsilon$：

#eqn("6.28")[$ rho_(epsilon, A B) equiv i chevron.l [Q_A, J_B^0] chevron.r_epsilon . $]

下标中的 $epsilon$ 提醒我们指标 $A, B$ 遍历 $G_epsilon$ 的生成元，且 VEV 在微扰真空取。按（6.24），在极限 $epsilon -> 0$ 下总共有 $"dim" G - "dim" H - (1\/2) "rank" rho$ 个 NG 模式。按同一公式，开启微扰后 $"dim" G_epsilon - "dim" H_epsilon - (1/2) "rank" rho_epsilon$ 个真正 NG 玻色子存活。在谱连续性假定下，赝 NG 玻色子数目为

#eqn("6.29")[$ n_("pseudoNG") = ("dim" G - "dim" G_epsilon) - ("dim" H - "dim" H_epsilon) - 1/2 ("rank" rho - "rank" rho_epsilon) . $]

我们在第 2 章已经看到赝 NG 玻色子的例子。那时 $G tilde.eq U(1)_V times U(1)_A$，$H tilde.eq U(1)_V$，而 $G_epsilon tilde.eq H_epsilon tilde.eq U(1)_V$。计数规则（6.29）平凡满足，而能隙缩放的预言（6.27）与我们显式质量计算（参见（2.12））一致。下面看几个不那么平凡的例子。

#example("6.8", [
  我们已在第 5 章见过量子色动力学（QCD），见例子 5.5。在这种情况下，夸克质量扮演微扰 $epsilon$ 的角色。有 $n_f$ 味无质量夸克时，QCD 具有 $G tilde.eq S U(n_f)_L times S U(n_f)_R$ 对称性，自发破缺到“矢量”子群 $H tilde.eq S U(n_f)_V$。存在微扰时（所有夸克质量相等），它约化为 $G_epsilon tilde.eq H_epsilon tilde.eq S U(n_f)_V$。QCD 真空是洛伦兹不变的，因此矩阵 $rho$ 与 $rho_epsilon$ 都恒为零。按计数规则（6.29），这留下 $n_f^2 - 1$ 个赝 NG 玻色子，可识别为一组赝标量介子。它们的质量按夸克质量平方根缩放这一事实（如（6.27）所预言）已在 QCD 数值格点模拟中得到验证。
])

#example("6.9", [
  如前所述，理想（各向同性）反铁磁体具有 $G tilde.eq S U(2)$ 自旋对称性，自发破缺到 $H tilde.eq U(1)$。反铁磁自旋波（磁振子）的低能 EFT 是例子 3.3 引入的非线性西格玛模型的非相对论版本：
  #eqn("6.30")[$ cal(L)_("eff") = (rho_s)/(2 v^2) [delta_(i j) partial_0 n^i partial_0 n^j - v^2 delta_(i j) nabla n^i dot nabla n^j] + epsilon (n^3)^2 . $]
  这里 $rho_s$ 是所谓自旋刚度，$bold(n)$ 是编码两个 NG 场的单位矢量变量，$v$ 是对称极限 $epsilon = 0$ 下磁振子相速度。\
  对 $epsilon > 0$，正比于 $(n^3)^2$ 的微扰描述晶体各向异性，对应于“易轴”反铁磁体；反铁磁磁振子的浅显介绍见 [20]。微扰把连续自旋对称性显式破缺到 $G_epsilon tilde.eq U(1)$，由绕第三自旋轴的旋转组成。同时它只留下两个可能基态 $chevron.l bold(n) chevron.r_epsilon = (0, 0, plus.minus 1)$，两者都保持 $H_epsilon tilde.eq U(1)$。按计数公式（6.29），两个磁振子都成为赝 NG 玻色子。它们的能隙正比于 $sqrt(epsilon)$，与（6.27）一致。
])

=== 6.4.2 准南部–戈尔德斯通玻色子

上述对赝 NG 玻色子的一般讨论原则上适用于与近似对称性相关联的任何 NG 样模式。然而，微扰强度因而谱中能隙大小可能依赖显式对称破缺的具体机制。特别地，可能存在具有良好定义经典极限、其对称性只被量子修正显式破缺的系统。随之而来的赝 NG 模式被称为准 NG 玻色子 [21]。关于准 NG 模式谱的详细讨论，读者可参阅 [22, 23]。

更具体地说，假设给定洛伦兹不变拉格朗日量，其势比动能项具有更高对称性。在经典层次，NG 玻色子谱由基态处势的黑塞矩阵零模决定。但其中一些零模可能对应于不保持动能项的势对称性。相应的序参量涨落将获得由量子修正产生的质量。

所谓 NG 模式质量的抬升不必由动能项诱导。重要的是经典基态完全由拉格朗日量中比整体具有更高对称性的某部分决定。对称性降低也可能由例如经典势的其他贡献或与规范场的耦合引起。

=== 6.4.3 有质量南部–戈尔德斯通玻色子

赝 NG 玻色子及其子类准 NG 玻色子的共同点是，它们的能隙很少能从第一性原理确定。一般而言，它依赖给定理论可能具有的所有参数。人们说能隙不受对称性保护，这与真正 NG 玻色子形成对比，后者的能隙由 SSB 保证为零。不过有一类显著特殊的赝 NG 玻色子，其能隙可以仅用对称性精确计算。它们的存在约十年前首次被指出 [24]，我将按 [25] 称它们为有质量 NG 玻色子。

考虑具有“微观”哈密顿量 $H$、拥有内部对称群 $G$ 的系统。选取 $G$ 的一个生成元 $Q$。在统计物理中，具有固定平均 $Q$ 值的系统多体基态由最小化巨正则哈密顿量 $H_mu equiv H - mu Q$ 决定。这里 $mu$ 是相应化学势，由施加于系统的外部条件固定。如果需要，总可以把 $H_mu$ 平移一个常数，使多体基态 $|0 chevron.r_mu$ 满足 $H_mu |0 chevron.r_mu = 0$。在此基态中，$G$ 对称性可能自发破缺。我们特别关注那些自发破缺但不与 $Q$ 对易的 $G$ 生成元的命运。

只要 $G$ 紧致，总可以选择 $Q$ 属于 $G$ 的李代数 $frak(g)$ 的嘉当子代数的一部分。那些不与 $Q$ 对易的 $G$ 生成元于是组织成对 $Q_plus.minus$，使得 $Q_- = Q_+^dagger$ 且

#eqn("6.31")[$ [Q, Q_plus.minus] = plus.minus q Q_plus.minus . $]

因子 $q$ 由相应根矢量确定，因而由对称性固定。总可以选择生成元使得 $mu$ 与 $q$ 都为正。现在对 VEV $chevron.l 0|_mu [Q_(+ Omega)(t), J_-^0(0)] |0 chevron.r_mu$ 重跑 6.2.1 节详述的戈尔德斯通定理算符证明。

当然，（6.31）只是形式上的，因为我们知道自发破缺对称性的生成元作为希尔伯特空间上的算符不良定义。因此我假定（6.31）对有限体积电荷 $Q_(plus.minus Omega)$ 也成立，至多相差在 $Omega -> infinity$ 极限下消失的修正。例如，如果电荷密度满足局域对易关系 $[Q, J_(plus.minus)^0(bold(x))] = plus.minus q J_(plus.minus)^0(bold(x))$，这就可以保证。于是可以通过关于 $H_mu$ 的“时间演化”定义一对相关电荷：

#eqn("6.32")[$ Q_(plus.minus Omega)^mu(t) equiv integral_Omega d^d x exp(i H_mu t - i bold(P) dot bold(x)) J_(plus.minus)^0(0) exp(-i H_mu t + i bold(P) dot bold(x)) \
  quad = e^(-i mu Q t) Q_(plus.minus Omega)(t) e^(+i mu Q t) = e^(plus.minus i mu q t) Q_(plus.minus Omega)(t) . $]

重新定义的意义在于，多体系统的谱由 $H_mu$ 而非 $H$ 的本征态组成。我将保留记号 $E_n(bold(p))$ 表示本征态 $|n, bold(p) chevron.r$ 中 $H_mu$ 的本征值（激发能量）。遵循与 6.2.1 节相同步骤便得到（6.11）的类似式：

#eqn("6.33")[$ & chevron.l 0|_mu [Q_(+ Omega)(t), J_-^0(0)] |0 chevron.r_mu = e^(i mu q t) chevron.l 0|_mu [Q_(+ Omega)^mu(t), J_-^0(0)] |0 chevron.r_mu \
  & = e^(i mu q t) sum_n integral d^d p (exp[-i E_n(bold(p)) t] (delta^d(bold(p)))/Omega |chevron.l 0|_mu J_+^0(0)|n, bold(p) chevron.r|^2 \
  & quad - exp[+i E_n(bold(p)) t] (delta^d(-bold(p)))/Omega |chevron.l 0|_mu J_-^0(0)|n, bold(p) chevron.r|^2) . $]

在 $mu$ 与 $q$ 为正时，$Q_(+ Omega)^mu(t)$ 的对易子 VEV 在 $Omega -> infinity$ 极限下与时间无关的假定保证对任何本征态 $|n, bold(p) chevron.r$，$lim_(bold(p) -> 0) chevron.l 0|_mu J_-^0(0)|n, bold(p) chevron.r = 0$。另一方面，假定初始 VEV 非零保证存在态使得 $chevron.l 0|_mu J_+^0(0)|n, bold(p) chevron.r != 0$，并且

#eqn("6.34")[$ lim_(bold(p) -> 0) E_n(bold(p)) = mu q . $]

这就是我们的有质量 NG 玻色子。再多花些功夫，还可以导出系统中有质量 NG 模式数目的计数规则。为表述这样的规则，我们通过引入 $rho_(mu, A B) equiv i chevron.l [Q_A, J_B^0] chevron.r_mu$ 与 $tilde(rho)_(mu, A B) equiv i chevron.l [tilde(Q)_A, tilde(J)_B^0] chevron.r_mu$ 把（6.22）适应于当前问题。矩阵 $tilde(rho)$ 使用与 $Q$ 对易的 $G$ 的子群的生成元构造。有质量 NG 模式的数目于是为

#eqn("6.35")[$ n_("massiveNG") = 1/2 ("rank" rho_mu - "rank" tilde(rho)_mu) . $]

详细证明见 [25]。

计数规则（6.35）可能类似（6.29）中统计赝 NG 玻色子的最后一项。因此值得强调区别。也就是说，（6.29）中的矩阵 $rho$ 与 $rho_epsilon$ 在不同基态中计算，分别对应无微扰与有微扰。相反，（6.35）中的矩阵 $rho_mu$ 与 $tilde(rho)_mu$ 都在同一基态中计算，该基态被化学势的存在“微扰”。用一个例子最能说明区别。

#example("6.10", [
  让我们再看一次反铁磁体，这次假定完美各向同性与自旋对称性，即 $G tilde.eq S U(2)$ 且 $H tilde.eq U(1)$。在外磁场 $bold(B)$ 中，反铁磁体的哈密顿量收到贡献 $-mu_m bold(B) dot bold(S)$，其中 $mu_m$ 是磁矩，$bold(S)$ 是总自旋算符。组合 $mu_m |bold(B)|$ 扮演 $bold(S)$ 投影到 $bold(B)$ 方向的化学势角色。后者不失一般性可以选为例如 $S_3$。\
  让我们首先按 6.4.1 节意义把磁场效应当作微扰。磁场显式破缺自旋对称性到 $G_epsilon tilde.eq U(1)$。这必然意味着 $"rank" rho_epsilon = 0$。与直觉有些相反，反铁磁体对磁场的响应是使其自旋大体沿垂直于 $bold(B)$ 的方向排列。这个基态破坏残余的严格对称性，使得 $H_epsilon tilde.eq {e}$。同时，在未微扰反铁磁基态中没有净磁化，因此 $"rank" rho = 0$。方程（6.22）与（6.29）于是告诉我们有一个真正 A 型 NG 玻色子和一个赝 NG 玻色子。与易轴各向异性情形不同，两个磁振子中因此有一个保持无能隙。\
  磁场充当化学势这一事实允许我们对谱作更强陈述。磁场确实在微扰基态中诱导净磁化，由非零 $chevron.l S_3 chevron.r_mu = -i chevron.l [S_1, S_2] chevron.r_mu$ 给出。这意味着 $"rank" rho_mu = 2$。同时，$"rank" tilde(rho)_mu = 0$ 仅仅因为磁场保持完整的对称性生成元不够多。与（6.35）一致，我们于是预期谱中有一个有质量 NG 模式。换言之，先前预言的赝 NG 磁振子具有由（6.34）精确固定的能隙。代数因子 $q$ 等于 1，因为 $S_3$ 与阶梯算符 $S_plus.minus equiv S_1 plus.minus i S_2$ 的对易子 $[S_3, S_plus.minus] = plus.minus S_plus.minus$。因此磁振子能隙等于 $mu_m |bold(B)|$。
])

感兴趣的读者会在 [25] 中找到有质量 NG 玻色子的更多例子。让我只强调，能隙的精确表达式（6.34）并非有质量 NG 玻色子的唯一特殊性质。与守恒电荷耦合的化学势这一特殊微扰留给我们一组精确但修改过的守恒律。这些又对有质量 NG 玻色子的相互作用施加精确约束。结果，阿德勒零点原理（参见 2.2 节）对有质量 NG 模式仍然有效，尽管对赝 NG 玻色子一般会被违反 [26]。

附带说明，并非每个因化学势获得能隙的 NG 玻色子都是有质量 NG 玻色子 [27]。这种例外的最简单例子是选择 $G tilde.eq S U(2)$ 并在基态中完全破缺它。只要三个生成元都没有发展出 VEV，谱中包含三个 A 型 NG 玻色子。给其中一个生成元添加化学势 $mu$ 后，两个 NG 模式获得正比于 $mu$ 的能隙。然而用（6.35）容易检查，其中只有一个是有质量 NG 玻色子。

== 参考文献

#refs[
#ref(1)[J. Goldstone, Nuovo Cim. 19, 154 (1961). https://doi.org/10.1007/BF02812722]
#ref(2)[J. Goldstone, A. Salam, S. Weinberg, Phys. Rev. 127, 965 (1962). https://doi.org/10.1103/PhysRev.127.965]
#ref(3)[G.S. Guralnik, C.R. Hagen, T.W.B. Kibble, in *Advances in Particle Physics*, ed. by R.L. Cool, R.E. Marshak, vol. II (Wiley, New York, 1968), pp. 567–708]
#ref(4)[F. Strocchi, *Symmetry Breaking*. Theoretical and Mathematical Physics (Springer, Cham, 2021). https://doi.org/10.1007/978-3-662-62166-0]
#ref(5)[H. Watanabe, T. Brauner, Phys. Rev. D85, 085010 (2012). https://doi.org/10.1103/PhysRevD.85.085010]
#ref(6)[E. Fabri, L.E. Picasso, Phys. Rev. Lett. 16, 408 (1966). https://doi.org/10.1103/PhysRevLett.16.408.2]
#ref(7)[H. Watanabe, T. Brauner, Phys. Rev. D84, 125013 (2011). https://doi.org/10.1103/PhysRevD.84.125013]
#ref(8)[S. Weinberg, *The Quantum Theory of Fields*, vol. II (Cambridge University Press, Cambridge, 1996). https://doi.org/10.1017/CBO9781139644174]
#ref(9)[I. Low, A.V. Manohar, Phys. Rev. Lett. 88, 101602 (2002). https://doi.org/10.1103/PhysRevLett.88.101602]
#ref(10)[H. Watanabe, H. Murayama, Phys. Rev. Lett. 110, 181601 (2013). https://doi.org/10.1103/PhysRevLett.110.181601]
#ref(11)[H. Watanabe, Ann. Rev. Cond. Mat. Phys. 11, 169 (2020). https://doi.org/10.1146/annurev-conmatphys-031119-050644]
#ref(12)[T. Hayata, Y. Hidaka, Phys. Lett. B735, 195 (2014). https://doi.org/10.1016/j.physletb.2014.06.039]
#ref(13)[J.I. Kishine, A.S. Ovchinnikov, Solid State Phys. 66, 1 (2015). https://doi.org/10.1016/bs.ssp.2015.05.001]
#ref(14)[Y. Togawa, Y. Kousaka, K. Inoue, J.I. Kishine, J. Phys. Soc. Jpn. 85, 112001 (2016). https://doi.org/10.7566/JPSJ.85.112001]
#ref(15)[H. Watanabe, H. Murayama, Phys. Rev. Lett. 108, 251602 (2012). https://doi.org/10.1103/PhysRevLett.108.251602]
#ref(16)[Y. Hidaka, Phys. Rev. Lett. 110, 091601 (2013). https://doi.org/10.1103/PhysRevLett.110.091601]
#ref(17)[J.A. de Azcárraga, J.M. Izquierdo, *Lie Groups, Lie Algebras, Cohomology and Some Applications in Physics* (Cambridge University Press, Cambridge, 1995). https://doi.org/10.1017/CBO9780511599897]
#ref(18)[M. Kobayashi, M. Nitta, Phys. Rev. Lett. 113, 120403 (2014). https://doi.org/10.1103/PhysRevLett.113.120403]
#ref(19)[M. Kobayashi, M. Nitta, Phys. Rev. D90, 025010 (2014). https://doi.org/10.1103/PhysRevD.90.025010]
#ref(20)[S.M. Rezende, A. Azevedo, R.L. Rodríguez-Suárez, J. Appl. Phys. 126, 151101 (2019). https://doi.org/10.1063/1.5109132]
#ref(21)[S. Uchino, M. Kobayashi, M. Nitta, M. Ueda, Phys. Rev. Lett. 105, 230406 (2010). https://doi.org/10.1103/PhysRevLett.105.230406]
#ref(22)[D.A. Takahashi, M. Nitta, Ann. Phys. 354, 101 (2015). https://doi.org/10.1016/j.aop.2014.12.009]
#ref(23)[M. Nitta, D.A. Takahashi, Phys. Rev. D91, 025018 (2015). https://doi.org/10.1103/PhysRevD.91.025018]
#ref(24)[A. Nicolis, F. Piazza, Phys. Rev. Lett. 110, 011602 (2013). https://doi.org/10.1103/PhysRevLett.110.011602]
#ref(25)[H. Watanabe, T. Brauner, H. Murayama, Phys. Rev. Lett. 111, 021601 (2013). https://doi.org/10.1103/PhysRevLett.111.021601]
#ref(26)[T. Brauner, M.F. Jakobsen, Phys. Rev. D97, 025021 (2018). https://doi.org/10.1103/PhysRevD.97.025021]
#ref(27)[A. Nicolis, R. Penco, F. Piazza, R.A. Rosen, J. High Energy Phys. 11, 055 (2013). https://doi.org/10.1007/JHEP11(2013)055]
]