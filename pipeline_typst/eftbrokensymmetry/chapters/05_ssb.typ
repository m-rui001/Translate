#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第5章　自发对称破缺

在本章中，我终于将给出自发对称破缺（SSB）的形式定义。上一章主要用经典场论语言表述，而现在我将完全转向量子理论语言。5.3 节充分证明了这一点的合理性，它让读者领略量子系统中与 SSB 相关的诸多微妙之处。关于 SSB 物理方面的一些进一步细节，例如可参见近期讲义 [1]。数学取向的读者会在经典著作 [2] 中找到独特的补充信息来源。

为激发下文，让我简要回到李群论在微分方程对称性研究中的根源。假设我们有一组在某个变换群 $G$ 下不变的（偏）微分方程。方程的给定解可以归入两类之一：

- (i) 解在 $G$ 下不变。这是一般情形，其中可以利用对称性，通过让 $G$ 中的变换作用于已知解来获得新解。
- (ii) 解在 $G$ 下不变。这样的解是特殊的，通常比同一方程的一般解更容易找到。原因是先验地假定解具有 $G$ 不变性会减少微分方程的自变量数目。

量子物理中的情形与微分方程理论中的做法密切相关。主要区别在于，人们倾向于关注量子哈密顿量的本征态，把它作为研究物理可观测量的主要工具。因此，通常从基态（或至少亚稳平衡态）出发，研究其上的激发。这是经典力学小振动理论的量子对应 [3]。我们将看到，量子物理为微分方程中遇到的上述 (i)、(ii) 两种情形都提供了自然的类似物。在两种情形中，对称性都对激发谱的结构有深远影响。本章大部分篇幅关注平衡态的对称性质。我将在 5.3 节回到激发谱，然后在第 6 章再详细讨论。

== 5.1 物理态及其对称性

对 SSB 的恰当讨论需要若干新概念。为使叙述尽可能自然，我将用凝聚态与统计物理中的一些简单例子加以补充。这将突出 SSB 与相变的密切联系。为平行于统计力学的语言，我将用密度算符（或密度矩阵）$rho$ 表示量子系统的状态。需要复习密度算符形式体系的读者，例如可在 [4–6] 中找到本科层次的介绍。

我们已经知道，量子系统的对称性（哪怕只是形式上）由幺正算符表示。若密度算符 $rho$ 与 $U rho U^dagger$ 不能被任何测量区分，则称算符 $U$ 构成（纯或混合）态 $rho$ 的对称性。后者意味着任何测量的任何具体结果具有相同概率，进而所有可观测量的平均值相同。只要我们对系统状态的描述没有冗余，这就意味着密度算符必须相等：

#eqn("5.1")[$ U rho U^dagger = rho quad ("symmetry of a state") . $]

假设 $rho$ 是纯态，即对希尔伯特空间中某个归一化右矢 $|psi chevron.r$，$rho = |psi chevron.r chevron.l psi|$。那么幺正算符 $U$ 代表 $rho$ 的对称性，当且仅当 $|psi chevron.r$ 是 $U$ 的本征态。等价性的一侧显而易见：如果 $|psi chevron.r$ 是 $U$ 的本征态，那么 $U rho U^dagger = rho$。为证明另一方向，把 $|chevron.l psi|U|psi chevron.r|^2$ 写成 $chevron.l psi|U|psi chevron.r chevron.l psi|U^dagger|psi chevron.r = chevron.l psi|U rho U^dagger|psi chevron.r = 1$。因此，态 $|psi chevron.r$ 与 $U|psi chevron.r$ 都归一化为 1 且具有单位重叠，这只有在它们相差一个相位时可能。由此可知 $|psi chevron.r$ 是 $U$ 的本征态。

在下文中，我将频繁使用可观测量 $A$ 在态 $rho$ 中平均值的简写记号

#eqn("5.2")[$ chevron.l A chevron.r_rho equiv tr(rho A) . $]

由（5.1）可得一个简单推论：可观测量的对称变换 $A -> U^dagger A U$ 不影响它们在对称态中的平均值。要看出这一点，把 $chevron.l U^dagger A U chevron.r_rho$ 写成 $tr(rho U^dagger A U) = tr(U rho U^dagger A) = tr(rho A)$，它正是 $chevron.l A chevron.r_rho$。这一结论对离散对称性与连续对称性同样成立。

=== 5.1.1 破缺与未破缺的对称性

现在假设系统的哈密顿量在一组张成群 $G$ 的变换下不变。这些变换（哪怕只是形式上）由一组幺正算符 $U(g)$、$g in G$ 表示。随机选择的态 $rho$ 不会在所有这些变换下对称。那些是 $rho$ 对称性的变换张成 $G$ 的一个子群，称为 $rho$ 的未破缺子群，记作

#eqn("5.3")[$ H_rho equiv {g in G | U(g) rho U(g)^dagger = rho} . $]

$G$ 的所有其他元素称为在态 $rho$ 中自发破缺。这就是我们对 SSB 的形式定义。

#example("5.1", [
  自旋 $1\/2$ 粒子的纯自旋态构成一个与 $CC^2$ 同构的二维希尔伯特空间。该希尔伯特空间携带自旋群 $G tilde.eq S U(2)$ 的表示，由自旋算符 $bold(S)$ 生成。考虑自旋向由单位矢量 $bold(n) = (sin theta cos phi, sin theta sin phi, cos theta)$ 定义的方向的投影：
  #eqn("5.4")[$ bold(n) dot bold(S) = upright("ℏ")/2 bold(n) dot bold(tau) = upright("ℏ")/2 mat(cos theta, e^(-i phi) sin theta ; e^(i phi) sin theta, -cos theta) . $]
  这里 $theta, phi$ 是标准球面角，$bold(tau)$ 是泡利矩阵矢量。投影自旋算符有一个本征值 $+upright("ℏ")\/2$ 的本征矢 $|bold(n), + chevron.r$：
  #eqn("5.5")[$ bold(n) dot bold(S) |bold(n), + chevron.r = upright("ℏ")/2 |bold(n), + chevron.r , quad |bold(n), + chevron.r = mat(cos theta\/2 ; e^(i phi) sin theta\/2) . $]
  $CC^2$ 中任何非零矢量都可以在适当选择 $theta, phi$ 后（除一个整体因子外）写成这种形式。因此，该希尔伯特空间中任何非零矢量都是自旋算符沿某个方向投影的本征态。我们得出结论：对自旋 $1\/2$ 粒子的任何纯态，未破缺子群都同构于 $U(1)$，由 $bold(n) dot bold(S)$ 生成的自旋旋转组成。
])

我们如何检查给定对称性在给定态 $rho$ 中是否自发破缺？要使密度算符 $rho$ 与 $U rho U^dagger$ 不同，必须至少存在一个可观测量 $A$，其在两个态中的平均值不同。这个可观测量本身必须不在对称性下不变，因为 $U^dagger A U = A$ 将意味着

#eqn("5.6")[$ chevron.l A chevron.r_(U rho U^dagger) = tr(U rho U^dagger A) = tr(rho U^dagger A U) = tr(rho A) = chevron.l A chevron.r_rho . $]

因此，为探测 SSB，必须使用本身破坏对称性的可观测量。这个相当简单的观察构成了 5.2 节所发展的 SSB 方法的概念基础。

按定义，在对称群的所有算符 $U(g)$ 下都不变的一个可观测量是哈密顿量本身。因此，对那些自发破缺的 $g in G$，态 $U(g) rho U(g)^dagger$ 与 $rho$ 不同，却具有相同平均能量。这提出了一个严重的难题。假设 $rho$ 是量子系统的一个所谓基态。从量子力学，我们习惯于把基态看作希尔伯特空间中唯一的矢量。但现在，对任何 $g in.not H_rho$，$U(g) rho U(g)^dagger$ 都是具有相同能量的不同状态。我们如何知道该从这些相同能量的不同状态中选择哪一个作为基态？

我们在第 2 章已经注意到，SSB 意味着存在简并基态。这一性质如此普遍，以至于它赢得了我在 2.4 节中第一条“道德教训”的殊荣。但现在我们的问题更糟。在第 2 章的经典分析中，各种候选基态可以用标量场的期望值唯一标记。在当前完全量子的设置中，我们不仅有集合 $U(g) rho U(g)^dagger$（$g in G$），甚至可以取这些态的线性组合。为了识别唯一基态，我们可能想对所有由 $G$ 中变换联系起来的所谓基态取“民主平均”。这个想法当然至少值得考虑，即使它最终会被证明在物理上不正确。不过，对对称群不同元素取平均的相关数学程序实际上将证明非常有用。

=== 5.1.2 通过群平均实现对称化

在对对称群取平均时，我将反复使用一个简单陈述，并把它表述为独立引理。设 $G$ 是有限群或紧李群，$U(g)$ 是其在有限维矢量空间上的幺正表示。那么

#eqn("5.7")[$ P equiv 1/|G| sum_(g in G) U(g) $]

是到 $G$ 不变矢量子空间的投影算符。特别地，如果 $U(g)$ 给出的 $G$ 表示在其分解中不含任何单态（即 $G$ 的平凡一维表示），那么 $P$ 作用于任何矢量都给出零。引理的证明非常简单，因此我留给读者。只补充一点关于群元素求和的评论。按原样书写的方程（5.7）只对有限群有效；此时 $|G|$ 表示群元素的个数。对紧李群，求和必须替换为在 $G$ 上带有不变测度的群积分；$|G|$ 则表示 $G$ 关于该测度的体积。感兴趣的读者会在 [7] 第 3 章找到更多细节。下文中，我将务实起见像（5.7）那样使用对 $g in G$ 的求和，而不重复这一免责声明。

现在回到密度算符。群 $G$ 在其上的作用定义为 $g : rho -> U(g) rho U(g)^dagger$。这提示我们考虑以下统计平均：

#eqn("5.8")[$ overline(rho) equiv 1/|G| sum_(g in G) U(g) rho U(g)^dagger . $]

这个平均仍然满足对密度算符的要求：它厄米、半正定且迹为 1。此外，它在 $G$ 的所有变换下明显不变。因此它代表系统的一个（混合）物理态，在整个群 $G$ 下完全对称，却与 $rho$ 具有相同的平均能量。

#notebox[
  如果原态是纯态 $rho = |psi chevron.r chevron.l psi|$，我们还有另一种选择：对称化右矢 $|psi chevron.r$ 而不是密度算符，
  #eqn("5.9")[$ |psi chevron.r -> P |psi chevron.r = 1/|G| sum_(g in G) U(g) |psi chevron.r . $]
  这个平均右矢如果良定义，就代表与 $|psi chevron.r$ 具有相同能量、且在整个群 $G$ 下对称的纯态。问题在于右矢可能不良定义。按我们的对称化引理，只要 $|psi chevron.r$ 属于 $G$ 的不含任何单态的表示，就会发生这种情况。例如回想例子 5.1。那里整个希尔伯特空间 $CC^2$ 构成自旋群 $G tilde.eq S U(2)$ 的不可约表示。因此无论从哪个纯态出发，天真的平均（5.9）都给出零。另一方面，平均密度算符（5.8）必须描述自旋 $1\/2$ 粒子的某个物理态。由舒尔引理，$overline(rho)$ 必须正比于 $CC^2$ 上的恒等算符。要求 $tr overline(rho) = 1$ 就固定了归一化，使得对任何初始态 $rho$ 的选择都有 $overline(rho) = (1\/2) "id"$。这个混合态描述希尔伯特空间上的非极化分布。
]

看起来我们做到了鱼与熊掌兼得。通过简单的平均程序，我们可以使任何态 $G$ 不变而不改变其能量。我们是否因此消除了整个 SSB 概念？要看出群平均并非如此无害，我们需要算出其后果。考虑一组可观测量 $A_i$，使得在算符 $U(g)$ 作用下，它们按 $G$ 的某个（实正交）矩阵表示 $R$ 变换：

#eqn("5.10")[$ U(g)^dagger A_i U(g) = R(g)_i^j A_j , quad g in G . $]

假设所有这些可观测量及其非平凡线性组合都破坏（部分）$G$ 对称性。换言之，表示 $R$ 在其分解中不含 $G$ 的任何单态。那么作为密度算符定义（5.8）与对称化引理的简单推论，

#eqn("5.11")[$ chevron.l A_i chevron.r_(overline(rho)) = tr(overline(rho) A_i) = 1/|G| sum_(g in G) tr(U(g) rho U(g)^dagger A_i) \
  quad = 1/|G| sum_(g in G) tr(rho U(g)^dagger A_i U(g)) = 1/|G| sum_(g in G) R(g)_i^j chevron.l A_j chevron.r_rho = 0 . $]

我们本可以预料到：在 $G$ 不变态 $overline(rho)$ 中，任何破坏对称性的可观测量的平均值都为零。

为什么这不好？任何量子系统都有一个在其对称群 $G$ 下不变的显著状态：热力学平衡。它由正则密度算符

#eqn("5.12")[$ rho_beta equiv 1/Z e^(-beta H) , $]

表示，其中 $beta$ 是逆温度，$Z equiv tr exp(-beta H)$ 是正则配分函数。因此主张是：在热力学平衡中，任何破坏系统对称性的可观测量平均必须为零。热力学平衡中不可能有任何 SSB。这将非常美好，若不是它与经验证据公然矛盾的话。

#example("5.2", [
  固体铁磁体可以想象成相互对齐的自旋晶格（见图 5.1 左面板）。铁磁态显然破坏旋转对称性。此外，晶格的存在也破坏空间平移。旋转与平移都是基本对称性，预期会被任何材料的微观动力学保持。因此铁磁性确实是 SSB 的宏观表现。\
  在向列相液晶中（图 5.1 右面板），长有机分子沿同一方向排列。然而分子位置像普通液体那样随机。就对称性而言，分子可以用位置随机的（无向）刚性棒或椭球表示。因此向列相破坏旋转对称性，但不破坏空间平移。液晶的基本现象学见 [8] 的 2.7 节。
])

#figcetz("5.1", [铁磁体与向列相液晶的对称破缺态比较。前者的对称性对应于取向一致、相互对齐的自旋规则晶格的对称性。另一方面，向列相可以用位置随机、相互对齐的无向棒表示。], fig_5_1())

物理学最伟大的成就之一，是发现自然基本规律具有高度对称性。那么，我们如何能观察到如此多明显不对称的宏观物质态呢？为了避免矛盾，似乎有两种逻辑可能性：

- 观察到的非对称态不处于热力学平衡，因而至多是亚稳的。
- 观察到的态的非对称性来自破坏微观相互作用对称性的微扰。

这两种可能性都相关。为了理解它们的作用，我们必须更深入地研究具有 SSB 的物理系统的热力学。下一节我将只关注作为宏观观测最重要状态的正则密度算符 $rho_beta$。

== 5.2 外部微扰的影响

在 5.1.2 节中，我把算符集合 $A_i$ 仅作为可观测量引入。现在让我们看看若允许它们实际影响系统动力学会发生什么。为此，我把每个 $A_i$ 耦合到外场 $lambda_i$，并用一个对两者都线性的项微扰系统哈密顿量：

#eqn("5.13")[$ H(lambda) equiv H - lambda_i A_i . $]

在例子 5.1 讨论的自旋 $1\/2$ 粒子情形中，$A_i$ 例如可以选为自旋算符的分量。微扰 $lambda_i$ 于是可以解释为外部磁场。一般地，可以把 $lambda_i$ 看作与可观测量 $A_i$ 相关联的一组“化学势”。存在微扰时，正则密度算符变形为

#eqn("5.14")[$ rho_(beta, lambda) = 1/(Z(lambda)) e^(-beta H(lambda)) , $]

而修改后的配分函数为 $Z(lambda) = tr e^(-beta H(lambda)) = tr exp[-beta(H - lambda_i A_i)]$。哈密顿量 $H$ 在群 $G$ 下的对称性，反映在配分函数在其变量变换 $lambda_i -> lambda_j R(g)_i^j$ 下的不变性中。这来自简单运算：

#eqn("5.15")[$ Z(lambda) = tr(U(g)^dagger e^(-beta H(lambda)) U(g)) = tr exp[-beta U(g)^dagger H(lambda) U(g)] \
  quad = tr exp[-beta(H - lambda_i R(g)_i^j A_j)] = Z(lambda R(g)) . $]

通过 $Z(lambda) equiv e^(-beta F(lambda))$ 把配分函数换成自由能 $F(lambda)$ 是方便的。自由能继承配分函数在 $lambda_i$ 的 $G$ 变换下的对称性。此外，它使计算存在微扰时 $A_i$ 的统计平均变得容易：

#eqn("5.16")[$ chevron.l A_i chevron.r_(rho_(beta, lambda)) = 1/(Z(lambda)) tr[A_i exp(-beta(H - lambda_j A_j))] = -(partial F(lambda))/(partial lambda_i) . $]

铁磁体的一个显著特征是：一旦被外磁场磁化，即使外场关闭，宏观磁化仍持续存在。有鉴于此，我们将特别关注当系统体积 $V$ 很大且同时 $lambda_i$ 很小时 $chevron.l A_i chevron.r_(rho_(beta, lambda))$ 的行为。换言之，我们想取双重极限 $V -> infinity$ 与 $lambda_i -> 0$。有趣的事情正是从这里开始发生。

=== 5.2.1 取热力学极限

在有限体积和任何非零温度下，配分函数乃至自由能关于 $lambda_i$ 是解析的。因此当所有 $lambda_i$ 很小时，可以作泰勒展开：

#eqn("5.17")[$ F(lambda) = F(0) + ((partial F(lambda))/(partial lambda_i))|_(lambda = 0) lambda_i + cal(O)(lambda^2) . $]

但展开中的线性项被自由能的 $G$ 不变性与对称化引理禁止。因此，在有限体积与非零温度下，有良好定义的极限

#eqn("5.18")[$ lim_(lambda -> 0) chevron.l A_i chevron.r_(rho_(beta, lambda)) = 0 . $]

这不应特别令人惊讶。

当我们取无限体积或零温度极限时，自由能作为 $lambda_i$ 函数的行为如何变化？这两个极限的一些共同数学特征可以联合讨论。然而，正是大体积（热力学）极限导致宏观上不同的物质相存在。只有在特殊情形下，零温度极限即便在有限体积中也可能导致非平凡物理；我将在下面给出一个显式例子。不过，外部微扰效应的一般讨论将以极限 $V -> infinity$ 来表述。除非另有明确说明，温度假定固定且非零。

把自由能换成其密度 $cal(F)(lambda) equiv F(lambda)\/V$ 是方便的，预期它对任何体积（包括极限 $V -> infinity$）都有良好定义。可以合理假定即使在此极限下，自由能密度作为 $lambda_i$ 的函数仍连续。然而解析性可能丧失。关于 $A_i$ 平均值在 $lambda_i = 0$ 附近的行为，有三种可能情景：

- 自由能密度在 $V -> infinity$ 极限下保持解析。这自动保证（5.18）成立。一旦外场 $lambda_i$ 关闭，就没有 SSB。
- 自由能密度在 $V -> infinity$ 极限下变为非解析，但（5.18）仍然成立。这是一个有趣的临界情形，与低维系统物理有关。
- 自由能密度在 $V -> infinity$ 极限下变为非解析。即使随后取极限 $lambda_i -> 0$，平均值 $chevron.l A_i chevron.r_(rho_(beta, lambda))$ 仍保持非零。这就是 SSB 的范式，见图 5.2 右面板。

#figcetz("5.2", [自由能密度 $cal(F)$ 在 $lambda_i = 0$ 处解析（左面板）与非解析（右面板）的情景示意图。在后一种情形中，即使取极限 $lambda -> 0$，可观测量的平均值 $chevron.l A_i chevron.r$ 也可能保持非零。不过其值可能依赖取极限的方式。], fig_5_2())

#notebox[
  细心的读者可能疑惑，为什么我关注 $cal(F)$ 在 $lambda_i = 0$ 处可能的非解析行为，却默认地对非零 $lambda_i$ 解析性在热力学极限下保持。这与基态（平衡态）的简并密切相关。我真正假定的是，添加外场 $lambda_i$ 充分破坏系统对称性，从而使基态唯一。我将在 5.2.2 节进一步阐述这一假定。要点在于，自由能密度通常由于具有不同 $chevron.l A_i chevron.r_(rho_(beta, lambda))$ 值的简并基态之间的竞争而变为非解析。人们预期这只在 $G$ 不变点 $lambda_i = 0$ 发生。
]

至少算出一个具体例子来验证我们对取平衡态某极限时 SSB 如何出现的预言，是有启发性的。理想情况下，这个例子应能精确求解，以便对结论有效性不存疑问。因此是时候认识伊辛模型了——统计物理中最著名、理解最好的铁磁性模型。所有这些好处的代价是：自由能密度变为非解析的极限是通过取温度趋于零实现的；$V -> infinity$ 极限本身几乎是平凡的。我将大体遵循 [9] 第 2.2 节的处理。

#example("5.3", [
  考虑由 $N$ 个自旋变量 $sigma_i$ 组成的一维链，允许取值 $plus.minus 1$。哈密顿量为
  #eqn("5.19")[$ H = -J sum_(i=1)^N (sigma_i sigma_(i+1) - 1) - B sum_(i=1)^N sigma_i , $]
  其中 $sigma_(N+1)$ 等同于 $sigma_1$ 以保证周期边界条件。（正的）耦合 $J$ 代表最近邻自旋相互作用，$B$ 是外磁场。在外场为零时，哈密顿量（5.19）在自旋翻转 $sigma_i -> -sigma_i$ 下具有 $G tilde.eq ZZ_2$ 对称性。\
  模型的配分函数容易计算，因为和的指数等于指数之积。因此，自旋构型 ${sigma_i}_(i=1)^N$ 对配分函数的贡献等于 $product_(i=1)^N V(sigma_i, sigma_(i+1))$，其中
  #eqn("5.20")[$ V(sigma, sigma') equiv exp[beta J (sigma sigma' - 1) + (beta B)/2 (sigma + sigma')] . $]
  后者可以看作所谓转移矩阵的矩阵元，
  #eqn("5.21")[$ V = mat(e^(beta B), e^(-2 beta J) ; e^(-2 beta J), e^(-beta B)) . $]
  对自旋施加周期边界条件，伊辛模型的配分函数现在是 $Z = tr V^N = lambda_+^N + lambda_-^N$，其中 $lambda_plus.minus = cosh beta B plus.minus sqrt(sinh^2 beta B + e^(-4 beta J))$ 是转移矩阵的本征值。链上每个格点的平均自旋通过把（5.16）应用于 $cal(F)(B) equiv F(B)\/N$ 得到：
  #eqn("5.22")[$ chevron.l sigma_i chevron.r_(rho_(beta, B)) = (sinh beta B)/(sqrt(sinh^2 beta B + e^(-4 beta J))) (lambda_+^N - lambda_-^N)/(lambda_+^N + lambda_-^N) arrow.r^(N -> infinity) (sinh beta B)/(sqrt(sinh^2 beta B + e^(-4 beta J))) . $]
  自旋总数 $N$ 扮演体积角色，把它趋于无穷就相当于热力学极限。\
  从（5.22）显然可见，伊辛模型在任何非零温度都没有 SSB。确实，无论 $N$ 有限与否，只要温度非零，平均自旋在极限 $B -> 0$ 下必然消失。另一方面，取温度趋于零得到
  #eqn("5.23")[$ lim_(beta -> infinity) chevron.l sigma_i chevron.r_(rho_(beta, B)) = "sgn" B , $]
  同样无论 $N$ 有限与否。随后取（单侧）磁场趋于零的极限，将使平均自旋非零，其符号与外场一致。这可以追溯到正则密度算符的性质：在零温极限下它成为到最低能量态子空间的投影算符。对伊辛哈密顿量（5.19）有
  #eqn("5.24")[$ lim_(beta -> infinity) rho_(beta, B) = cases(|+ + dots chevron.r chevron.l + + dots| & B > 0 , 1/2 (|+ + dots chevron.r chevron.l + + dots| + |- - dots chevron.r chevron.l - - dots|) & B = 0 , |- - dots chevron.r chevron.l - - dots| & B < 0) , $]
  其中 $|+ + dots chevron.r$ 与 $|- - dots chevron.r$ 分别表示所有自旋为正和负的归一化态。注意（5.24) 第二行中 $ZZ_2$ 对称态是不稳定的：无穷弱的外场会把它投影到两个完全极化态之一。
])

这个例子表明，在存在微扰时取适当的（无限体积或零温）极限，可能导致违反系统对称性的平衡态。于是即使随后移除微扰，系统仍停留在非对称态。非常重要的是，无限体积极限与消失外场极限按此顺序进行。确实，先取 $lambda_i -> 0$ 会按（5.18）删除任何对称破缺可观测量的平均值。通俗地说，人们常把“极限的不可交换性”

#eqn("5.25")[$ lim_(lambda -> 0) lim_(V -> infinity) chevron.l A_i chevron.r_(rho_(beta, lambda)) != lim_(V -> infinity) lim_(lambda -> 0) chevron.l A_i chevron.r_(rho_(beta, lambda)) $]

说成 SSB 的确凿证据。

这就结束了我们对热力学的巡游。我们已经看到为什么非对称宏观物质态能够稳定，以及为什么对称宏观态可能不稳定。若要理解量子系统的谱，识别（亚）稳定平衡是必要的第一步。因此下一个目标是建立寻找稳定基态的一般操作程序。

=== 5.2.2 序参量与真空流形

在伊辛模型中，用外场符号区分两种可能的非对称基态就足够了。这最终是因为模型具有离散 $ZZ_2$ 对称性。在具有连续对称性的系统中，我们预期存在简并平衡态的连续族。已经很熟悉的例子是各向同性铁磁体，其自发磁化可以取空间中任意方向。因此，在取外场趋于零的极限时必须小心。

假设给定一组特定场 $hat(lambda)_i$。我将通过改变大小但保持这些场的“方向”来定义微扰趋于零的极限。这可以精确地通过使用正缩放参数 $epsilon$ 实现。于是我们可以先取热力学极限，再通过

#eqn("5.26")[$ rho_(beta, hat(lambda))^infinity equiv lim_(epsilon -> 0^+) lim_(V -> infinity) rho_(beta, epsilon hat(lambda)) $]

移除外场，构造宏观热态 $rho_(beta, hat(lambda))^infinity$。存在 SSB 时，平均值

#eqn("5.27")[$ chevron.l A_i chevron.r_(rho_(beta, hat(lambda))^infinity) = lim_(epsilon -> 0^+) lim_(V -> infinity) chevron.l A_i chevron.r_(rho_(beta, epsilon hat(lambda))) $]

预期非零。这是 SSB 的重要标志，称为序参量。它正如其名：参数化由密度算符 $rho_(beta, hat(lambda))^infinity$ 描述的热力学物质态中有序的出现。

态（5.26）稳定吗？这个问题与可观测量 $A_i$ 的选择密切相关。也就是说，集合 $A_i$ 应当是“完备的”，其意义是序参量 $chevron.l A_i chevron.r_(rho_(beta, hat(lambda))^infinity)$ 的值唯一确定热态 $rho_(beta, hat(lambda))^infinity$。在零温极限下，这意味着 $rho_(beta, hat(lambda))^infinity$ 应当是纯态，类似于伊辛模型（5.24）中的 $B != 0$ 态。

#example("5.4", [
  在伊辛模型中，序参量的角色由平均自旋 $chevron.l sigma_i chevron.r$ 扮演。按（5.23），在存在非零磁场的零温极限下，$chevron.l sigma_i chevron.r$ 取两个可能值之一。这些值通过（5.24）唯一指定相应的对称破缺纯基态。\
  在各向同性铁磁体中，序参量可取为总自旋（磁化）算符 $bold(S)$ 的平均。指定矢量 $chevron.l bold(S) chevron.r$ 就足以唯一确定稳定宏观平衡。然而这未必是唯一可能的序参量选择。例如，不是取矢量 $S^i$ 的三个分量，我们可以考虑无迹对称张量 $T^(i j) equiv S^i S^j + S^j S^i - (2\/3) delta^(i j) bold(S)^2$。这组算符在自旋群 $G tilde.eq S U(2)$ 的非平凡不可约表示下变换，因此满足我们对算符 $A_i$ 的要求。然而平均值 $chevron.l T^(i j) chevron.r$ 并不指定唯一平衡态。也就是说，这个序参量不能区分仅相差 $chevron.l bold(S) chevron.r$ 整体符号的两个态。
])

序参量通常比实际平衡态 $rho_(beta, hat(lambda))^infinity$ 更容易确定，或至少估计。它的真正价值在于：它携带关于平衡态对称性的信息，与密度算符 $rho_(beta, hat(lambda))^infinity$ 本身相同。要看出这一点，只需注意

#eqn("5.28")[$ chevron.l A_i chevron.r_(U(g) rho_(beta, hat(lambda))^infinity U(g)^dagger) = tr(U(g) rho_(beta, hat(lambda))^infinity U(g)^dagger A_i) = R(g)_i^j chevron.l A_j chevron.r_(rho_(beta, hat(lambda))^infinity) . $]

这表明，对任何是 $rho_(beta, hat(lambda))^infinity$ 对称性的 $g in G$，矩阵 $R(g)$ 保持序参量不变。反过来也成立。对任何满足 $R(g)_i^j chevron.l A_j chevron.r_(rho_(beta, hat(lambda))^infinity) = chevron.l A_i chevron.r_(rho_(beta, hat(lambda))^infinity)$ 的 $g in G$，所假定的算符集合 ${A_i}$ 的完备性保证态 $rho_(beta, hat(lambda))^infinity$ 与 $U(g) rho_(beta, hat(lambda))^infinity U(g)^dagger$ 相同。因此，宏观平衡态中的 SSB 模式完全由相应的序参量确定。

最后，让我简要回到序参量与通过取（5.26）零温极限得到的纯基态（真空）之间的对应。原则上，物理系统可能具有两个完全无关的等能量基态。（例如在一级相变处会发生。）除了这种偶然简并外，人们预期可能的候选真空通过（破缺的）对称变换相互联系。因此只需知道其中一个真空态；应当可以通过 $U(g)$、$g in G$ 的作用重构所有其他真空。我们将在 5.3 节看到，在无限体积极限下这一程序很微妙。不过可以安全地做的是：用相应的序参量 $chevron.l A_i chevron.r_rho$ 取代所选真空态 $rho$。序参量的所有其他可能值于是可以通过矩阵 $R(g)$ 作用于 $chevron.l A_i chevron.r_rho$ 生成。

当 $G$ 是李群时，序参量的可能真空值张成一个维数为 $"dim" G - "dim" H_rho$ 的流形；数学背景见附录 A.1。这称为真空流形。本书的核心信条是：具有自发破缺连续对称性的系统的物理，可以由低能有效场论（EFT）刻画。该 EFT 的形式在很大程度上由真空流形的几何固定。后者又可以借助 $G$ 及其未破缺子群 $H_rho$ 理解。基于 SSB 模式发展 EFT 框架是本书第三、第四部分的目标。

#example("5.5", [
  量子色动力学（QCD）是强核相互作用的规范理论。强相互作用物质由夸克场 $Psi_(i alpha)$ 表示。这是狄拉克旋量，其中 $alpha$ 是 QCD 规范群 $S U(3)$ 基本表示的指标。指标 $i$ 代表夸克味，属于 $S U(n_f)$ 的基本表示。在应用中，相关（轻）夸克味数 $n_f$ 通常是 2 或 3。\
  在夸克质量为零的极限下，QCD 具有 $G tilde.eq S U(n_f)_L times S U(n_f)_R$ 对称性，由 $Psi_(i alpha)$ 左手与右手分量的独立味变换组成。在 QCD 基态中，这一对称性被复序参量 $chevron.l Sigma_(i j) chevron.r equiv chevron.l delta^(alpha beta) overline(Psi)_(i L alpha) Psi_(j R beta) chevron.r$ 自发破缺。注意 $tr(Sigma + Sigma^dagger)$ 是狄拉克旋量的通常质量项，这里所有夸克味质量相等。因此可以把“开启”小的相等夸克质量看作选择特定真空态的外场 $lambda_i$ 的类比。在此真空态中，$chevron.l Sigma_(i j) chevron.r = sigma delta_(i j)$，其中常数 $sigma$ 是 QCD 的内禀能标。$G$ 的未破缺“矢量”子群 $H tilde.eq S U(n_f)_V$ 由左手与右手夸克的相同幺正变换组成。破缺对称变换把这个真空变换到其他真空态，其中 $chevron.l Sigma_(i j) chevron.r \/ sigma$ 是幺正的。因此真空流形微分同胚于李群 $S U(n_f)$。
])

=== 5.2.3 中间小结

我们经历了一段相当长的概念之旅，才到达对理解 SSB 物理至关重要的序参量与真空流形概念。因此让我们稍作休息，回顾本章迄今所做的工作。

我在 5.1 节从用量子系统状态的密度算符给出基本定义及其对称性开始。5.1.1 节区分破缺与未破缺对称性，并强调不同态的能量简并是 SSB 的普遍特征。对这个难题的一种天真解决办法，可能是只考虑尊重系统完整对称群 $G$ 的态。在 5.1.2 节，我通过回想热（正则）密度算符，激发了对此类 $G$ 对称态的考虑。然而后者使任何破坏对称性的可观测量的平均为零。这与自然界中存在非对称、宏观稳定物质态形成鲜明矛盾。仔细考察 5.2.1 节中小外部微扰的效应表明，这些微扰可以把系统驱动到对称破缺态。事实上，在大体积极限下，即使无穷小的微扰也可能足以使 $G$ 不变热态失稳。

对大多数应用，必须把给定系统的物理描述建立在稳定基态之上。这样的真空态在 5.2.2 节中通过在存在微扰时取热力学极限、再关闭微扰来构造。不同的简并真空态现在可以用序参量的不同值唯一标记，序参量对应于适当选定的一组可观测量的平均。序参量本身的选择并不唯一。取决于选择，同一真空态可以由不同序参量空间中的点表示。然而所有简并真空态的集合张成一个真空流形，其几何结构仅由对称群 $G$ 及其未破缺子群决定。

这就完成了理解后续各章所需的背景。在谈到真空或基态时，我将始终隐式地指一个通过（5.26）极限程序得到的纯态。此外，从现在起我将始终假定热力学温度为零。非零温度在本章中只用作避免配分函数奇异的工具。

不过 SSB 的故事并未到此结束。更仔细的观察揭示了许多有趣方面，到目前为止为提供最小自足 SSB 导论，我跳过了它们。虽然它们与本书其余部分没有直接关系，但完全略去会很可惜。因此我将在下一节以案例研究的形式至少简要提及其中一些。

== 5.3 自发对称破缺的一些微妙特征

上一节中，热力学极限在选出唯一对称破缺基态方面起了关键作用。这引出了一个问题：在大而有限的体积中能预期什么？毕竟，自然界中真实的宏观系统当然是有限的，尽管从微观物理角度看可能很大。那么对称破缺态在多大程度上被外部微扰稳定？此外，在没有微扰时有限体积量子基态是什么样子？

这些是我将在此处理的一些问题。据我所知，还没有任何形式框架允许完全一般地解决这些问题。事实上，其中一些答案可能依赖具体物理系统。因此我不试图追求一般性，而是详细研究一个具体例子，只为说明利害所在。关于有限体积中具有 SSB 的量子系统谱的一些严格结果，可见 [10] 或 [11] 第一部分。

=== 5.3.1 有限体积中的自由薛定谔场

遵循 [12] 第 3 节，考虑由拉格朗日量密度

#eqn("5.29")[$ cal(L) = i psi^dagger partial_0 psi - 1/(2m) nabla psi^dagger dot nabla psi $]

定义的自由薛定谔场 $psi$ 的理论，其中 $m$ 是质量参数。我将在边长为 $L$、体积 $V = L^d$ 的 $d$ 维盒子中量子化该理论，并施加周期边界条件。边界条件只允许离散动量值 $p$，其分量由

#eqn("5.30")[$ p_r = (2 pi n_r)/L , quad n_r in ZZ $]

给出。场算符可以按薛定谔方程的平面波解作傅里叶展开。在薛定谔图景中，

#eqn("5.31")[$ psi(bold(x)) = 1/sqrt(V) sum_bold(p) a_bold(p) e^(i bold(p) dot bold(x)) , $]

其中 $a_bold(p)$ 是动量为 $bold(p)$ 的单粒子态的湮灭算符。其归一化使得它与产生算符 $a_bold(p)^dagger$ 一起满足 $[a_bold(p), a_bold(q)^dagger] = delta_(bold(p) bold(q))$。平面波展开的 $1\/sqrt(V)$ 因子归一化于是保证正则坐标 $psi(bold(x))$ 及其共轭动量 $i psi^dagger(bold(x))$ 满足正则对易关系 $[psi(bold(x)), i psi^dagger(bold(y))] = i delta^d(bold(x) - bold(y))$。

在二次量子化中，所有这些算符作用于用福克构造建立的希尔伯特空间。出发点是福克真空 $|0 chevron.r$，由对所有允许的 $bold(p)$ 值满足 $a_bold(p)|0 chevron.r = 0$ 定义。于是通过以所有可能方式用有限数目产生算符作用于 $|0 chevron.r$，得到空间的一组正交基。薛定谔哈密顿量用湮灭与产生算符有简单表达式：

#eqn("5.32")[$ H = 1/(2m) integral d^d x nabla psi^dagger(bold(x)) dot nabla psi(bold(x)) = sum_bold(p) bold(p)^2/(2m) a_bold(p)^dagger a_bold(p) . $]

这是半正定算符。最低（零）能量由希尔伯特空间中任何满足

#eqn("5.33")[$ a_bold(p)|Omega chevron.r = 0 quad "for all" bold(p) != 0 quad ("ground state") $]

的态 $|Omega chevron.r$ 达到。希尔伯特空间中有无穷多个这样的态，特别是任何通过零动量产生算符 $a_0^dagger$ 作用于 $|0 chevron.r$ 得到的态。因此，零能量态子空间与一个线性谐振子的福克空间相同。

基态的无限简并暗示 SSB。要看看这里可能自发破缺了什么对称性，让我们首先思考都有哪些守恒电荷。结果有无穷多个。例如可以取任意形式为

#eqn("5.34")[$ Q_f equiv sum_bold(p) f(bold(p)) a_bold(p)^dagger a_bold(p) = integral d^d x psi^dagger(bold(x)) f(-i nabla) psi(bold(x)) , $]

的算符，其中 $f$ 假定为实解析函数。这类算符包括哈密顿量本身（$f(bold(p)) = bold(p)^2\/(2m)$）、动量算符 $bold(P) = sum_bold(p) bold(p) a_bold(p)^dagger a_bold(p)$ 以及粒子数算符 $Q_1 = sum_bold(p) a_bold(p)^dagger a_bold(p)$。由（5.34）显然所有算符 $Q_f$ 彼此对易，因此都守恒。由（4.34），它们以参数 $epsilon$ 诱导 $psi(bold(x))$ 的局域变换 $delta psi(bold(x)) = -i epsilon f(-i nabla) psi(bold(x))$。除了类（5.34），任何由 $a_0$ 与 $a_0^dagger$ 构造的厄米算符都与哈密顿量对易，因而也代表守恒电荷。然而并非所有这些都来自局域诺特流。两个值得注意的例外是关于 $a_0$ 与 $a_0^dagger$ 线性的两个可能厄米算符。我把它们与它们生成的对称变换一起列出：

#eqn("5.35")[$ Q_R equiv i integral d^d x [psi(bold(x)) - psi^dagger(bold(x))] = i sqrt(V) (a_0 - a_0^dagger) , quad psi -> psi - epsilon ; \
  quad Q_I equiv integral d^d x [psi(bold(x)) + psi^dagger(bold(x))] = sqrt(V) (a_0 + a_0^dagger) , quad psi -> psi - i epsilon . $]

有了手头所有对称变换，相应的诺特流可以用 4.2.1 节概述的技巧从拉格朗日量（5.29）提取。

我们守恒电荷的李代数由对易子

#eqn("5.36")[$ [Q_f, Q_R] = -i f(0) Q_I , quad [Q_f, Q_I] = +i f(0) Q_R , quad [Q_R, Q_I] = 2i V $]

定义。这自然地把电荷 $Q_f$ 的空间分成与 $Q_1$ 成正比的电荷的一维子空间，以及满足 $f(0) = 0$ 的电荷子空间。后者与 $Q_R, Q_I$ 对易，而且湮灭由（5.33）定义的任何基态 $|Omega chevron.r$。因此可以丢弃它们，聚焦于集合 ${Q_1, Q_R, Q_I}$。由（5.36），这个集合构成李代数 $frak("iso")(2)$ 的中心扩张，对应于 $psi$ 复平面中的欧几里得变换。生成元 $Q_1$ 诱导（相位）旋转，而 $Q_R, Q_I$ 分别生成 $psi$ 实部与虚部的平移。

福克真空 $|0 chevron.r$ 被 $Q_1$ 湮灭，但不被 $Q_R, Q_I$ 湮灭。这提示可从 $|0 chevron.r$ 通过 $Q_R, Q_I$ 生成的变换获得替代真空态。我们可以选任意 $z equiv z_1 + i z_2 in CC$，并定义新真空态

#eqn("5.37")[$ |z chevron.r equiv exp[i(z_1 Q_R + z_2 Q_I)] |0 chevron.r = exp[sqrt(V) (z a_0^dagger - z^(ast) a_0)] |0 chevron.r . $]

这是零能量态福克空间中的相干态。确实，容易看出它是湮灭算符的本征态，$a_0 |z chevron.r = sqrt(V) z |z chevron.r$。事实上，$|z chevron.r$ 同时是空间中任意点处场算符的本征态，$psi(bold(x))|z chevron.r = z |z chevron.r$。于是我们得到由复参数 $z$ 标记的真空态连续族。区分这些态彼此的序参量由 $psi(bold(x))$ 的期望值提供。真空流形是复平面 $CC$。对任何 $z$ 选择，态 $|z chevron.r$ 具有未破缺的 $S O(2)$ 对称性，对应于复平面绕点 $z$ 的旋转。其生成元为 $Q_1^z equiv Q_1 + z_1 Q_R - z_2 Q_I$。态 $|z chevron.r$ 是该算符的本征态，$Q_1^z |z chevron.r = -V |z|^2 |z chevron.r$。

有趣的是，不可能像 5.2 节那样通过向哈密顿量添加关于 $psi$ 线性的微扰来选择态 $|z chevron.r$。那会使哈密顿量下方无界。这是真空流形非紧的代价。替代办法是向哈密顿量添加守恒电荷 $Q_1^z$ 的化学势 $mu$，使其成为 $H_mu equiv H - mu Q_1^z$。这种微扰哈密顿量在态 $|z' chevron.r$（对任意 $z' in CC$）中的期望值为

#eqn("5.38")[$ chevron.l z'|H_mu|z' chevron.r = -V [mu(z^2 - z'^2) - |z|^2] . $]

于是无穷小的负 $mu$ 将选择 $|z chevron.r$ 作为能量为 $V mu |z|^2$ 的唯一基态。

=== 5.3.2 无限体积极限的病态

自由薛定谔理论的分析迄今完全干净。量子化理论的大多数性质与其经典对应一致，特别是存在无穷多个守恒律和无穷多个简并基态。当我们尝试取无限体积极限时会发生什么？让我们计算两个不同类型（5.37）相干态的重叠：

#eqn("5.39")[$ |chevron.l z'|z chevron.r|^2 = |chevron.l z'|U(z)|0 chevron.r|^2 = exp[-V |z - z'|^2] , quad U(z) equiv exp[i(z_1 Q_R + z_2 Q_I)] . $]

因此我们发现

#eqn("5.40")[$ lim_(V -> infinity) |chevron.l z'|z chevron.r|^2 = lim_(V -> infinity) |chevron.l z'|U(z)|0 chevron.r|^2 = delta_(z z') . $]

在极限 $V -> infinity$ 下，任意两个 $z != z'$ 的态 $|z chevron.r$ 与 $|z' chevron.r$ 变为正交。容易推广上述计算以证明：事实上，在 $|z chevron.r$ 之上建立的福克空间中任何矢量在此极限下都必须与 $|z' chevron.r$ 正交#footnote[回想福克空间的基由通过有限数目产生算符作用于真空得到的态组成。]。换言之，右矢 $|z' chevron.r$ 根本不在 $|z chevron.r$ 之上建立的福克空间中。此外，任何用有限数目湮灭与产生算符构造的可观测量在 $|z chevron.r$ 与 $|z' chevron.r$ 态之间的矩阵元都消失。总之，$z in CC$ 的态 $|z chevron.r$ 各自产生一个完全断开的福克空间。不同真空态的福克空间之间的跃迁被禁止。这当然不是我们预期的！

$V -> infinity$ 极限的这种奇异行为很容易理解。只需记住 $|z chevron.r$ 是 $a_0$ 的本征态，本征值为 $sqrt(V) z$。因此如果坚持保持 $z$ 固定，那么把 $V$ 缩放到无穷也会使本征值发散。这最终就是 $|z' chevron.r$ 不在 $|z chevron.r$ 之上福克空间中的原因。另一方面，我们可能试图保持 $a_0$ 的本征值固定，这将要求在体积增大时按 $1\/sqrt(V)$ 缩放 $z$。粗略地说，这意味着在大而有限的体积 $V$ 中，允许具有不同 $z$ 的福克空间之间的跃迁，但只在范围 $|z - z'| lt.tilde 1/sqrt(V)$ 内。

还有另一种看法，强调（5.39）定义的算符 $U(z)$ 的性质。由于态 $|0 chevron.r$ 与 $|z' chevron.r$ 不在同一福克空间中，算符 $U(z)$ 在极限 $V -> infinity$ 下变得不良定义。自发破缺的对称性可能不由物理系统希尔伯特空间上的幺正算符实现！然而这并不意味着在存在 SSB 时谈论自发破缺的对称变换没有意义。场算符由 $U(z)$ 的变换

#eqn("5.41")[$ U(z)^dagger psi(bold(x)) U(z) = psi(bold(x)) + z , $]

即使在 $V -> infinity$ 极限下也完全良好定义。同样适用于任何由有限数目 $psi$ 与 $psi^dagger$ 构造的局域算符。在每个由任何 $|z chevron.r$ 之上建立的福克空间中，我们因而有破缺对称变换的良定义概念，以可观测量平均来表达。我们只需小心不要把破缺对称性看作同一空间中连接不同态的算符。

#notebox[
  破缺对称性由态上的算符实现与由可观测量变换实现之间的区别，并非可以安全忽略的纯数学好奇心。它具有可观测后果。群论在物理中最早的应用之一，是用系统对称群的表示对量子系统能级分类。在量子力学中，所谓维格纳定理保证任何对称性都由希尔伯特空间上的幺正或反幺正算符表示（见 [13] 第 2 章）。因此能级按对称群 $G$ 的不可约表示分类。另一方面，在量子场论中，通常只有未破缺子群 $H$ 由希尔伯特空间上的幺正算符实现。因此能级形成 $H$ 的不可约多重态。SSB 意味着基态简并，同时激发谱的简并度降低。\
  例如，强子谱组织成同位旋群 $S U(2)$ 的（近似简并）多重态。我们从例子 5.5 知道，这是 QCD 在两种轻夸克味下的未破缺子群。还有对应于 $S U(3)$ 多重态的更高简并。不过由于上、下、奇夸克质量之间的巨大分裂，这不太精确。没有 QCD 的 $S U(n_f)_L times S U(n_f)_R$ 对称性的多重态。这样的多重态很容易被注意到。例如，赝标量介子如 $pi$ 介子或 $K$ 介子必须与相反宇称的粒子一起出现在谱中。缺少这样的粒子，是代表自发破缺对称性的幺正算符不存在的直接可观测表现。
]

=== 5.3.3 有限体积基态的唯一性

上述对 SSB 微妙之处的巡游有意限于单个可精确求解的例子。然而，在无限体积中自发破缺对称性不由希尔伯特空间上的幺正算符实现这一结论是普遍的 [14]。同样，不同对称破缺真空态属于断开的希尔伯特空间也是普遍成立的。

自由薛定谔理论（5.29）的一个并不普遍的性质是：在有限体积中就已经存在严格简并的基态。这对于序参量用与哈密顿量对易的算符构造的系统是典型的。在我们的情形中，这个算符可以取为薛定谔场的空间平均：

#eqn("5.42")[$ overline(psi) equiv 1/V integral d^d x psi(bold(x)) = 1/sqrt(V) a_0 . $]

另一类这样的系统是铁磁体，其序参量由总自旋的选定分量提供。历史上，这类系统的非常特殊性质导致了一场争议（涉及一些著名人物 [15]），即它们是否应算作 SSB。

另一种可能是：在任何有限体积中，系统具有唯一基态，因而必然是 $G$ 不变的。在这个基态之上，有一系列密集的能级，它们在极限 $V -> infinity$ 下都变为严格简并。这类系统的一个著名且被大量研究的例子是反铁磁体。于是 SSB 的实现相当非平凡。虽然详细讨论会超出本书范围，但至少让我作几点评论。鼓励读者参阅 [16] 的 19.1 节或 [1] 的 2 节了解更多信息。

如果试图取天真的极限 $V -> infinity$，唯一的有限体积 $G$ 不变基态就变为无限体积中同样 $G$ 不变的状态。然而后者在无穷小外部微扰下不稳定。这种不稳定性在有限体积中已有先兆。也就是说，把系统驱离 $G$ 不变真空所需的微扰大小按系统体积的倒数缩放。这样的微扰尤其可以由对任何对称破缺可观测量的测量提供。这使系统弛豫到 5.2.2 节构造的纯对称破缺态之一。

理解各种所谓基态之间区别的另一种方式，是通过空间分离可观测量的关联。对任何两个局域可观测量 $A(bold(x))$ 与 $B(bold(y))$，可以构造空间关联函数 $chevron.l A(bold(x)) B(bold(y)) chevron.r$；角括号表示在所选基态中的期望值。所谓簇分解原理要求

#eqn("5.43")[$ lim_(|bold(x) - bold(y)| -> infinity) (chevron.l A(bold(x)) B(bold(y)) chevron.r - chevron.l A(bold(x)) chevron.r chevron.l B(bold(y)) chevron.r) = 0 . $]

它编码了基本要求：遥远测量的结果不应彼此关联。通过取 $V -> infinity$ 极限得到的天真 $G$ 不变基态违反这一原理，因而表现出长程纠缠。任何局域对称破缺可观测量的测量都会破坏这种纠缠，把系统带到满足（5.43）的稳定对称破缺基态。

为说明上述一些一般观察，我将通过再研究一个简单玩具模型来结束 SSB 讨论。我们回到自由薛定谔理论，但把边界条件扭曲为

#eqn("5.44")[$ psi(bold(x) + bold(e)_r L) = e^(i theta_r) psi(bold(x)) . $]

这里 $bold(e)_r$ 是沿第 $r$ 个笛卡尔坐标轴的单位矢量，$theta_r in (-pi, +pi]$ 是任意选择的相位。我假定至少有一个 $theta_r$ 非零，否则（5.44）就只是我们之前使用的周期边界条件。

理论的量子化如之前进行，除了允许的动量值，其中（5.30）替换为

#eqn("5.45")[$ p_r = (theta_r)/L + (2 pi n_r)/L , quad n_r in ZZ . $]

#figcetz("5.3", [具有扭曲边界条件（5.44）的自由薛定谔理论能谱示意图，针对小的（正）$theta_r$。图中每组能级由具有多个动量 $theta\/L$ 量子的态组成；这样的量子数记作 $n$。最低多重态不含其他粒子。较高多重态包含一个或多个粒子，其中（5.45）中某些 $n_r$ 非零。为简单起见，假定所有 $theta_r$ 相等；否则能谱会呈现额外结构。], fig_5_3())

哈密顿量（5.32）现在具有唯一基态，即福克真空 $|0 chevron.r$。这个基态的最低激发对应于所有 $r$ 都是 $n_r = 0$，即 $bold(p) = bold(theta)\/L$。这是单粒子态 $|bold(theta)\/L chevron.r equiv a_(bold(theta)\/L)^dagger |0 chevron.r$，激发能量为

#eqn("5.46")[$ E_(bold(theta)\/L) = (bold(theta)^2)/(2m L^2) . $]

只要所有 $theta_r$ 足够小，激发谱的低端将完全由具有 $n in NN$ 个动量 $bold(theta)\/L$ 量子、激发能量 $n E_(bold(theta)\/L)$ 的态组成。只有在其上才会发现某些 $n_r$ 非零的态。能级谱的可视化见图 5.3。

福克真空 $|0 chevron.r$ 如何受微扰影响？由于 $bold(p) = 0$ 态被边界条件排除，我们现在可以添加关于场线性的微扰而不会导致不稳定。因此让我们向（5.29）添加项

#eqn("5.47")[$ cal(L)_epsilon[psi, bold(x)](bold(x)) equiv epsilon^(ast)/sqrt(V) psi(bold(x)) e^(-i bold(theta) dot bold(x)\/L) + epsilon/sqrt(V) psi^dagger(bold(x)) e^(+i bold(theta) dot bold(x)\/L) , $]

其中 $epsilon$ 是量纲为能量的小常数参数。添加依赖坐标的指数因子，是为了使 $cal(L)_epsilon$ 本身满足周期边界条件。对哈密顿量（5.32）的相应修正为

#eqn("5.48")[$ H_epsilon = -epsilon^(ast) a_(bold(theta)\/L) - epsilon a_(bold(theta)\/L)^dagger . $]

这个微扰将改变图 5.3 所示多重态内的能量本征态。然而它不会导致不同多重态（即具有不同 $n_r$ 的态）之间的混合。让我们关注最低多重态，基态就在其中。这里哈密顿量投影为

#eqn("5.49")[$ H_(bold(theta)\/L) equiv E_(bold(theta)\/L) a_(bold(theta)\/L)^dagger a_(bold(theta)\/L) - (epsilon^(ast) a_(bold(theta)\/L) + epsilon a_(bold(theta)\/L)^dagger) = E_(bold(theta)\/L) (a_(bold(theta)\/L)^dagger - z_epsilon^(ast)) (a_(bold(theta)\/L) - z_epsilon) - |z_epsilon|^2 , $]

其中 $z_epsilon equiv epsilon\/E_(bold(theta)\/L)$。仍然有唯一基态，但它现在是相干态 $|z_epsilon chevron.r$。与福克真空 $|0 chevron.r$ 相比，微扰把能量降低了 $-E_(bold(theta)\/L) |z_epsilon|^2 = -|epsilon|^2\/E_(bold(theta)\/L)$。

让我们看看发现了什么。原来的真空 $|0 chevron.r$ 非简并。然而它与最近激发态的间隔只有 $E_(bold(theta)\/L) tilde 1\/L^2$ 量级。在无限体积极限下，图 5.3 所示的所有不同多重态都变为简并。相应地，福克真空在小微扰下变得不稳定。对小而固定的 $theta_r$，总能找到满足界限

#eqn("5.50")[$ 1 << |epsilon|/E_(bold(theta)\/L) << (2 pi)/|bold(theta)| $]

的 $epsilon$。下界使微扰引起的能量变化远大于给定多重态内的能级间距。因此即使小微扰也能把基态从 $|0 chevron.r$ 驱动到具有大 $z_epsilon$ 的相干态 $|z_epsilon chevron.r$。而（5.50）中的上界保证微扰诱导的能量本征值移动远小于谱中不同多重态之间的间隔。

#notebox[
  具有扭曲边界条件（5.44）的自由薛定谔理论，是有限体积基态对小微扰不稳定性的一个好例子。同样，它也为有限体积中具有 SSB 的系统的谱结构提供了不错的说明。它没有说明的一个重要特征是有限体积基态的 $G$ 不变性。这是因为自由薛定谔理论的对称性（5.35）被边界条件（5.44）破坏，对任何非零 $theta_r$ 都是如此。事实上，只要期望值 $chevron.l psi(bold(x)) chevron.r$ 有良好定义，（5.35）类型的平移对称性就必然总是自发破缺的。
]

== 参考文献

#refs[
#ref(1)[A.J. Beekman, L. Rademaker, J. van Wezel, SciPost Phys. Lect. Notes 11 (2019). https://doi.org/10.21468/SciPostPhysLectNotes.11]
#ref(2)[F. Strocchi, *Symmetry Breaking*. Theoretical and Mathematical Physics (Springer, Cham, 2021). https://doi.org/10.1007/978-3-662-62166-0]
#ref(3)[H. Goldstein, C.P. Poole, J.L. Safko, *Classical Mechanics* (Pearson Education Limited, Harlow, 2013)]
#ref(4)[L.E. Ballentine, *Quantum Mechanics: A Modern Development* (World Scientific, Singapore, 2014). https://doi.org/10.1142/9038]
#ref(5)[J.L. Basdevant, J. Dalibard, *Quantum Mechanics* (Springer, Berlin, 2002). https://doi.org/10.1007/3-540-28805-8]
#ref(6)[R. Balian, *From Microphysics to Macrophysics*, vol. I (Springer, Berlin, 2007)]
#ref(7)[A.O. Barut, R. Raczka, *Theory of Group Representations and Applications* (World Scientific, Singapore, 1986). https://doi.org/10.1142/0352]
#ref(8)[P.M. Chaikin, T.C. Lubensky, *Principles of Condensed Matter Physics* (Cambridge University Press, Cambridge, 1995). https://doi.org/10.1017/CBO9780511813467]
#ref(9)[G. Mussardo, *Statistical Field Theory* (Oxford University Press, Oxford, 2010)]
#ref(10)[T. Koma, H. Tasaki, J. Stat. Phys. 76, 745 (1994). https://doi.org/10.1007/BF02188685]
#ref(11)[H. Tasaki, *Physics and Mathematics of Quantum Many-Body Systems* (Springer, Cham, 2020). https://doi.org/10.1007/978-3-030-41265-4]
#ref(12)[T. Brauner, Symmetry 2, 609 (2010). https://doi.org/10.3390/sym2020609]
#ref(13)[S. Weinberg, *The Quantum Theory of Fields*, vol. I (Cambridge University Press, Cambridge, 1995). https://doi.org/10.1017/CBO9781139644167]
#ref(14)[G.S. Guralnik, C.R. Hagen, T.W.B. Kibble, in *Advances in Particle Physics*, ed. by R.L. Cool, R.E. Marshak, vol. II (Wiley, New York, 1968), pp. 567–708]
#ref(15)[R. Peierls, T.A. Kaplan, P.W. Anderson, Phys. Today 44, 13 (1991). https://doi.org/10.1063/1.2809982]
#ref(16)[S. Weinberg, *The Quantum Theory of Fields*, vol. II (Cambridge University Press, Cambridge, 1996). https://doi.org/10.1017/CBO9781139644174]
]