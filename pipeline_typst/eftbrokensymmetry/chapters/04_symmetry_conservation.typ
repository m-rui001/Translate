#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第4章　对称性与守恒定律

任何学过第一门场论课程的人都接触过通过诺特定理建立的对称性与守恒定律的对应。事实上，我在第一部分已经假定了对这一对应的基本熟悉。其中玩具模型的半经典分析，若没有拉格朗日量对称性与诺特流的概念，几乎无法进行。

不过在本章中，我将大致从头重新开始讨论对称性。鉴于过去几十年出现的大量现代应用，仔细定义基本概念看来是恰当的。我并不试图给出对称性最一般的定义。特别是，本章大部分内容以经典场论语言表述，以适应本书第三、四部分的需要。关于这里发展的对称性概念进一步推广的一些说明，推迟到结尾的 15.4 节。尽管如此，在本书所提供的保守阐述中，我将花更多篇幅强调例外，而不是令人厌烦地重复熟悉的概念。

== 4.1 什么是对称性？

用非常一般的话说，任何对称性的定义都必须包含两个要素。第一个是我们希望宣布为对称的对象。第二个是应当构成所需对称性的操作或变换。在经典物理中，通常通过对称性在一组局域场上的作用来定义它。我将用记号 $psi^i$ 表示一组场，把它们视为函数 $psi^i : x^mu -> psi^i(x)$。这里 $x^mu$ 统称一组坐标，暂时可以包括空间、时间或两者。$x^mu$ 只包括时间 $t$ 的情形对应于以 $psi^i(t)$ 为动力学变量的力学。在数学中，通常分别称 $x^mu$ 与 $psi^i$ 为自变量与因变量。这些（非）自变量可以取值于某个线性空间，或取值于更一般的数学结构，例如流形。在后一种情形中，$x^mu$ 与 $psi^i$ 按附录 A.1 的意义等同于相应的局域坐标。

=== 4.1.1 对称变换

让我们首先关注对称性的第二个要素，即操作。本书主要围绕连续对称性的后果展开，对此考虑无穷小变换就足够了。我们将处理以下一般类型的场与坐标同时变换：

#eqn("4.1")[$ delta psi^i(x) equiv psi'^i(x') - psi^i(x) = epsilon F^i[psi, x](x) , quad delta x^mu equiv x'^mu - x^mu = epsilon X^mu[psi, x](x) . $]

这里 $epsilon$ 是变换的无穷小参数。方括号记号表示 $F^i$ 与 $X^mu$ 是场及其（有限数目）导数的局域函数，可能显式依赖于坐标。类型（4.1）的变换在数学文献中称为广义局域变换。这一术语是历史性的。也就是说，类（4.1）推广了所谓的点变换，后者最早由索菲斯·李在 1860 年代研究。对点变换，$F^i$ 与 $X^mu$ 只允许依赖场与坐标，而不依赖场导数。

#notebox[
  指出场与坐标应当同时变换，虽是惯例，却是一个误导。坐标是可以任意选择的自变量。任何非奇异坐标变换都可以通过变量代换消去。因此（4.1）的内容可以等价地仅编码在单独的场变换中：
  #eqn("4.2")[$ psi'^i(x) - psi^i(x) = epsilon F^i[psi, x](x) - epsilon X^mu[psi, x](x) partial_mu psi^i(x) . $]
  这是变换（4.1）的演化形式。更一般地，变换的表示（4.1）在重新定义 $X^mu -> X^mu + tilde(X)^mu$ 与 $F^i -> F^i + tilde(X)^mu partial_mu psi^i$ 下是不确定的，其中 $tilde(X)^mu[psi, x]$ 是坐标、场及其导数的任意局域函数。因此演化形式可以看作通过令 $X^mu = 0$ 来固定这种不确定性。
]

变换类（4.1）如此广泛，以至于常常方便地考虑特殊情形。在本书中，我将用术语内部对称性表示 $X^mu = 0$ 且 $F^i$ 与坐标无关的点变换，即

#eqn("4.3")[$ delta psi^i(x) = epsilon F^i(psi(x)) , quad delta x^mu = 0 quad ("internal symmetry") . $]

若点变换的 $X^mu$ 非零但只依赖时空坐标，则称为时空对称性：

#eqn("4.4")[$ delta psi^i(x) = epsilon F^i(psi(x), x) , quad delta x^mu = epsilon X^mu(x) != 0 quad ("spacetime symmetry") . $]

内部对称性与时空对称性的这些定义规定了本书第三、第四部分的议程。不过读者应当注意，这些并非与已发表文献一致的标准定义。原因之一是，内部对称性与时空对称性的精确定义很少见到。

#example("4.1", [
  沿坐标 $x^nu$ 方向的时空平移最自然地通过令 $delta_nu psi^i(x) = 0$ 与 $delta_nu x^mu = epsilon delta_nu^mu$ 来实现。按（4.2），这可以等价地编码为 $delta_nu psi^i(x) = -epsilon partial_nu psi^i(x)$，而无需改变坐标。平移是“纯时空”变换的一个例子，见图 4.1 右面板。如图所示，人们可以直觉地把内部对称性与时空对称性看作点变换，它们在由场与坐标构成的空间的不同子空间上生成流。
])

#figcetz("4.1", [内部对称性（左面板）与时空对称性（右面板）的示意图。有向曲线表示场与坐标空间中的流（见附录 A.3），分别由无穷小变换（4.3）与（4.4）生成。为强调两种情形的区别，右面板展示了一个满足 $F^i = 0$ 的“纯时空”变换。], fig_4_1())

=== 4.1.2 对称性的对象

在本书中我将假定，由无穷小运动（4.1）生成的所有对称变换的集合构成一个群。历史上，李群这一数学领域正是从微分方程对称性的研究发展起来的。如今这是一个成熟的学科，有大量文献专门讨论。感兴趣的读者可参阅 [1–3] 了解更多细节。简言之，对称性方法在微分方程中的主要应用包括：

- 从已知解找出给定微分方程的新解。
- 寻找尊重微分方程对称性的解。
- 对具有给定对称性的微分方程进行分类。

在物理中，更常见的是通过系统作用量在某些变换下的不变性来定义对称性。值得强调，这两种对称性概念并不等价。一方面，有些微分方程并不来自任何变分原理，却可能具有非平凡对称性。另一方面，来自作用量泛函的微分方程，其对称群可能比作用量本身更大。

通过作用量泛函定义对称性的主要优点，是它给我们提供了与守恒律的直接联系。这一联系由著名的诺特定理提供，它是 4.2 节大部分的主题。原则上也可以直接在微分方程层次上定义守恒律。这允许人们推出对称性与守恒律之间一种限制性的对应，它推广了诺特定理 [3]。不过据我所知，这种广义对称性概念在物理中用途有限，因此我不再进一步追索。

== 4.2 对称性的拉格朗日方法

连续对称性与守恒律之间的对应有着引人入胜的历史。关于诺特开创性发现之后发展的精彩综述，包括各位作者对该主题贡献的叙述，可见 [4]。几乎任何经典力学或（经典或量子）场论教材都在某种程度上涵盖了诺特定理。遗憾的是，这常常是在对拉格朗日量或对称变换类型的不必要限制下进行的。这里我将遵循一个据我所知可追溯到盖尔曼与列维 [5] 的技巧，给出一个相当一般的诺特定理版本。

=== 4.2.1 诺特定理

我考虑由拉格朗日量密度 $cal(L)$ 定义的一类场论，它是场 $psi^i$ 及其导数的局域函数：

#eqn("4.5")[$ S = integral d^D x cal(L)[psi, x](x) . $]

这里 $D$ 是自变量空间的维数，仍可包括空间、时间或两者。拉格朗日量密度可以显式依赖坐标，并且对其所含场导数的阶数没有限制。假设作用量 $S$ 在无穷小变换（4.1）下不变#footnote[在计算作用量在（4.1）下的变分时，允许丢弃出现的任何边界项。因此，“作用量的不变性”应更准确地解释为拉格朗日量密度的不变性至多相差某个矢量场的散度。]。那么存在一个局域矢量场 $J^mu[psi, x]$，称为诺特流，它是无散度的：

#eqn("4.6")[$ partial_mu J^mu[psi, x] = 0 quad ("on-shell") . $]

限定词“在壳”提醒我们，守恒律（4.6）只对满足欧拉–拉格朗日运动方程（EoM）的场成立。

为证明这一论断，我们计算在修改后的（4.1）下作用量的变分 $delta S$，其中参数 $epsilon(x)$ 允许依赖坐标。假设在原始变换（4.1）下不变，$delta S$ 只能依赖于 $epsilon(x)$ 的导数。利用分部积分，它总可以被化为形式

#eqn("4.7")[$ delta S = integral d^D x J^mu[psi, x](x) partial_mu epsilon(x) quad ("off-shell") . $]

这里限定词“离壳”表明我尚未对场施加 EoM。我们可以看到，诺特流可以作为作用量变分中 $partial_mu epsilon$ 的系数提取出来。一旦应用 EoM，按变分原理的定义 $delta S$ 必须为零。这保证了在壳守恒律（4.6）。

#example("4.2", [
  作为简单例子，考虑自由无质量相对论性标量场 $phi$，其拉格朗日量密度为 $cal(L)[phi] = (1\/2)(partial_mu phi)^2$。它显然在平移 $phi -> phi + epsilon$ 下不变。使平移依赖坐标，我们得到作用量变分 $delta S = integral d^D x partial^mu phi(x) partial_mu epsilon(x)$。与（4.7）比较可知诺特流为 $J^mu[phi] = partial^mu phi$。该流的守恒等价于 $phi$ 的 EoM，即无质量克莱因–戈登方程。附带说明，这种等价性对任何在平移 $phi -> phi + epsilon$ 下不变的实标量 $phi$ 理论都成立。这直接来自作用量在局域化变换 $phi(x) -> phi(x) + epsilon(x)$ 下的变分：
  #eqn("4.8")[$ delta S = integral d^D x (delta S)/(delta phi(x)) epsilon(x) = -integral d^D x partial_mu J^mu[phi, x](x) epsilon(x) , $]
  它意味着离壳时 $partial_mu J^mu[phi, x](x) = -delta S\/delta phi(x)$。
])

诺特定理的陈述是众所周知的。因此，我不再收集大量例子，而是关注一些略微偏离常规的评论与说明。首先，应当记住诺特流并非由假定的对称性唯一确定。变分（4.7）只允许我们把 $J^mu[psi, x]$ 提取到加上一个离壳散度为零的矢量场为止。这种修改不影响守恒律（4.6）。

诺特流中还有另一种更微妙的歧义，与用于产生（4.7）的变换的定义有关。也就是说，人们很容易想直接取（4.1）并通过替换 $epsilon -> epsilon(x)$ 使其局域化。但还有更一般的可能性：局域化变换也依赖 $epsilon(x)$ 的导数。所要求的只是，对常数 $epsilon$，变换约化为（4.1）。为了看清这种歧义如何影响诺特流，考虑如下形式的局域变换：

#eqn("4.9")[$ delta psi^i(x) = epsilon(x) F^i[psi, x](x) + partial_mu epsilon(x) K^(i mu)[psi, x](x) , $]

其中 $K^(i mu)[psi, x]$ 是场及其导数的任意局域函数。为保持简单，我使用了坐标 $x^mu$ 不变的演化形式。应用（4.7），可得 $psi^i$ 变换规则中的新项把诺特流平移一个关于 $K^(i mu)[psi, x]$ 线性的项：

#eqn("4.10")[$ J^mu[psi, x](x)|_(K != 0) = J^mu[psi, x](x)|_(K = 0) + K^(i mu)[psi, x](x) (delta S)/(delta psi^i(x)) . $]

该论证容易推广到依赖 $epsilon(x)$ 任意高阶导数的变换。由此产生的对流的修正都正比于 $delta S \/ delta psi^i$，它定义了场的 EoM。寓意是：局域对称变换定义中的歧义导致诺特流的新贡献，这些贡献在壳时消失 [6]。因此这种歧义也不影响守恒律（4.6）。

#example("4.3", [
  通过天真的替换 $epsilon -> epsilon(x)$，我们可以把沿 $x^nu$ 方向的时空平移作用局域化为 $delta_nu psi^i(x) = -epsilon(x) partial_nu psi^i(x)$。假定拉格朗日量密度不显式依赖坐标，也不依赖高于 $psi^i$ 一阶导数的导数，（4.7）给出一组流
  #eqn("4.11")[$ T^mu_nu = delta^mu_nu cal(L) - (partial cal(L))/(partial(partial_mu psi^i)) partial_nu psi^i . $]
  这是熟悉的经典能量–动量（EM）张量。（整体符号不寻常，是这里所用约定的结果。）众所周知，这个 EM 张量具有一些不令人满意的特征，激发了许多“改进”，其历史与诺特定理本身一样悠久。作为说明，考虑由标量场 $phi$ 与矢量场 $A_mu$ 定义的相对论性理论：
  #eqn("4.12")[$ cal(L)[phi, A] = A^mu partial_mu phi - 1/2 A_mu A^mu . $]
  该理论的经典 EM 张量为 $T^(mu nu) = g^(mu nu) cal(L) - A^mu partial^nu phi$；我用平直闵可夫斯基度规 $g^(mu nu)$ 升起了第二个指标。这个 EM 张量明显不对称，这是含非标量场的理论共有的普遍特征。这相当令人困扰，哪怕仅仅因为（4.12）实际上是伪装下的自由无质量标量理论。确实，利用矢量场的 EoM $A_mu = partial_mu phi$，就把拉格朗日量变为 $cal(L)[phi] = (1\/2)(partial_mu phi)^2$。
  
  解决这个问题的一种办法是注意到，天真的局域平移 $delta_nu A_mu(x) = -epsilon(x) partial_nu A_mu(x)$ 与 $A_mu$ 的 EoM 不相容。在局域平移下，$A_mu$ 应当像协变矢量场那样变换。因此让我们尝试
  #eqn("4.13")[$ delta_nu phi(x) = -epsilon(x) partial_nu phi(x) , quad delta_nu A_mu(x) = -epsilon(x) partial_nu A_mu(x) - A_nu(x) partial_mu epsilon(x) . $]
  这是（4.9）类型的广义局域变换，它导致相应修改后的 EM 张量 $tilde(T)^(mu nu) = g^(mu nu) cal(L) + A^mu A^nu - (A^mu partial^nu phi + A^nu partial^mu phi)$。它在离壳时对称，这最终是因为变换（4.13）具有良好定义的几何意义 [6]。用附录 A.3 的语言，（4.13）表示 $phi$ 与 $A_mu$ 沿矢量场 $-epsilon(x) partial_nu$ 的李导数。
])

上述例子表明，用于产生诺特流的局域变换定义中的歧义不只是麻烦。它可以作为构造具有所需性质的“改进”诺特流的工具。最近，这一思想被用于系统构造适合洛伦兹、标度与共形对称性的 EM 张量 [7]。关于诺特定理与诺特流改进的进一步背景和文献，例如见 [8]。

=== 4.2.2 张量守恒律

在结束诺特定理的讨论之前，让我强调，（4.6）虽然很一般，却不是 ensuing 守恒律唯一可能的形式。作用量变分（4.7）或其各部分可能只依赖高于 $epsilon(x)$ 一阶导数的导数。这导致带有广义张量流相应高于一阶导数的守恒律。

#example("4.4", [
  考虑自由实 Lifshitz 标量场 $phi$ 的理论 [9]：
  #eqn("4.14")[$ cal(L)[phi] = 1/2 (partial_0 phi)^2 - 1/2 (partial_r partial_s phi)^2 . $]
  这个拉格朗日量就像无质量相对论性标量理论一样，在平移 $phi -> phi + epsilon$ 下不变。替换 $epsilon -> epsilon(x)$ 导致变分
  #eqn("4.15")[$ delta S = integral d^D x (J^0[phi](x) partial_0 epsilon(x) - J^(r s)[phi](x) partial_r partial_s epsilon(x)) , $]
  其中 $J^0[phi] equiv partial_0 phi$，$J^(r s)[phi] equiv partial_r partial_s phi$。相应的在壳守恒律取形式
  #eqn("4.16")[$ partial_0 J^0[phi] + partial_r partial_s J^(r s)[phi] = 0 . $]
  毫不奇怪，这等价于 $phi$ 的 EoM。
])

从现在起，我将始终假定坐标 $x^mu$ 同时包括空间与时间。于是可以把局域守恒律（4.6）对空间积分。假定场在无穷远处的渐近行为使得积分 $partial_r J^r[psi, x]$ 产生的边界项消失，我们得出结论：积分电荷

#eqn("4.17")[$ Q equiv integral d^d x J^0[psi, x](x) $]

与时间无关。有趣的是，（4.16）类型的局域守恒律更强。也就是说，除 $Q$ 的守恒外，它还意味着

#eqn("4.18")[$ Q^r equiv integral d^d x x^r J^0[psi, x](x) $]

与时间无关。这看起来像是密度 $J^0[psi, x]$ 所定义电荷分布的偶极矩。偶极型守恒律（4.16）最近因与所谓分形子（fracton）物相相关而受到相当关注。关于这一迷人主题的更多细节，读者可参阅 [10, 11]。

== 4.3 哈密顿形式中的对称性与守恒定律

拉格朗日形式为讨论对称性与守恒律提供了自然框架，但它也提供许多其他好处。对于有效场论（EFT）应用，特别重要的是该形式对依赖更高阶场导数的拉格朗日量原样适用。此外，在路径积分量子化方法中，它使从经典理论到量子理论的过渡直接明了。然而，我们将在第 5 章看到，自发对称破缺（SSB）最引人注目的表现包括量子基态及其上激发谱的奇特性质。这些特征不容易用路径积分处理；这里使用算符量子化方法更自然。

有鉴于此，我现在将花一些篇幅讨论哈密顿形式，它是量子场论算符语言的经典对应。代价是必须把讨论限制在作用量泛函只依赖场的一阶时间导数的理论。作为回报，我们得到诺特定理的逆定理，允许我们从给定守恒律提取相应对称性。下面简要综述适应局域场论的哈密顿形式辛表述。这里发展的背景将在第 8 章证明有用。关于下面概述方法的进一步推广，例如见 [12]。对这种方法现代发展感兴趣的读者，建议参阅 [13]。

=== 4.3.1 哈密顿动力学的辛表述

出发点是称为给定理论靶空间的流形。该流形携带由（局域定义的）1-形式 $omega$ 固定的几何结构，$omega$ 称为辛势。我将使用记号 $omega equiv omega_i(xi) dif xi^i$，其中 $xi^i$ 是靶空间上的一组（局域）坐标。理论的相空间由所有取值于靶空间的与时间无关的场组成。滥用一下记号，我将把这样的场记作 $xi^i(bold(x))$。理论的哈密顿量是相空间上的局域泛函 $H = integral d^d x cal(H)[xi, bold(x)](bold(x))$。如方括号记号所示，哈密顿量密度 $cal(H)$ 是场及其空间导数的局域函数，也可能显式依赖空间坐标。

作用量现在是相空间上轨迹的泛函，我再滥用一下记号，把它记作 $xi^i(bold(x), t) equiv xi^i(bold(x))$。它由辛势与哈密顿量的选择固定：

#eqn("4.19")[$ S = integral d^D x (omega_i(xi(x)) dot(xi)^i(x) - cal(H)[xi, bold(x)](x)) . $]

基于（4.19）的变分原理的 EoM 取形式

#eqn("4.20")[$ Omega_(i j)(xi(x)) dot(xi)^j(x) = (delta H)/(delta xi^i(bold(x))) , quad Omega_(i j)(xi) equiv (partial omega_j(xi))/(partial xi^i) - (partial omega_i(xi))/(partial xi^j) . $]

这里 $delta\/delta xi^i(bold(x))$ 表示对相空间泛函关于 $xi^i(bold(x))$ 取变分导数，并在结果中代入轨迹 $xi^i(bold(x))$。反对称矩阵 $Omega_(i j)(xi)$ 收集辛 2-形式的各分量，$Omega equiv (1\/2) Omega_(i j)(xi) dif xi^i and dif xi^j$。这是哈密顿力学与场论进路的核心对象。用附录 A.8 的语言，它是一个闭 2-形式，因为它通过 $Omega = dif omega$ 与辛势相联系。此外，假定矩阵 $Omega_(i j)(xi)$ 非奇异，使得（4.20）构成场 $xi^i$ 的完整演化方程组。于是可以把（4.20）改写为

#eqn("4.21")[$ dot(xi)^i(x) = Omega^(i j)(xi(x)) (delta H)/(delta xi^j(bold(x))) , $]

其中 $Omega^(i j)(xi)$ 是 $Omega_(i j)(xi)$ 的逆矩阵。

#example("4.5", [
  考虑 $n$ 个标量场 $phi^i$ 的拉格朗日场论，取值于 $RR^n$。该理论哈密顿描述的靶空间是 $RR^n times RR^n$，由场 $phi^i$ 及其共轭动量 $pi_i$ 张成。拉格朗日量与哈密顿量密度通过勒让德变换联系：$cal(L) = pi_i dot(phi)^i - cal(H)$。把它与（4.19）匹配，可以识别辛势 $omega(phi, pi) = pi_i dif phi^i$。辛 2-形式随之成为 $Omega(phi, pi) = dif pi_i and dif phi^i$，而 EoM（4.20）约化为熟悉的形式
  #eqn("4.22")[$ dot(phi)^i(bold(x)) = (delta H)/(delta pi_i(bold(x))) , quad dot(pi)_i(bold(x)) = -(delta H)/(delta phi^i(bold(x))) . $]
  一般地，靶空间上使辛 2-形式取得简单形式 $Omega(phi, pi) = dif pi_i and dif phi^i$ 的坐标 $phi^i, pi_i$ 称为达布坐标。由达布定理，在任何赋予辛 2-形式的流形上，这样的坐标至少局域存在（例如见 [14] 第 43 节）。然而，靶空间上达布坐标的全局存在性并无保证。事实上，只要辛 2-形式闭而不恰当就被排除。下面例子 4.7 提供了这种可能性的非平凡说明。因此，携带辛结构的流形几何在局域上与 $RR^n times RR^n$ 相同，但可能在全局上非平凡。
])

有了辛 2-形式，就可以定义相空间上任意两个局域泛函 $F, G$ 的泊松括号：

#eqn("4.23")[$ \{F, G\} equiv integral d^d x Omega^(i j)(xi(bold(x))) (delta F)/(delta xi^i(bold(x))) (delta G)/(delta xi^j(bold(x))) . $]

一个特殊情形是相空间坐标的基本泊松括号：

#eqn("4.24")[$ \{xi^i(bold(x)), xi^j(bold(y))\} = Omega^(i j)(xi(bold(x))) delta^d(bold(x) - bold(y)) . $]

在局域达布坐标中，（4.23）约化为教科书中用关于正则坐标 $psi^i(bold(x))$ 与动量 $pi_i(bold(x))$ 的导数定义泊松括号的形式。同样，（4.24）以与靶空间坐标选择无关的方式推广了基本括号 $\{psi^i(bold(x)), psi^j(bold(y))\} = \{pi_i(bold(x)), pi_j(bold(y))\} = 0$ 与 $\{psi^i(bold(x)), pi_j(bold(y))\} = delta_j^i delta^d(bold(x) - bold(y))$。容易验证（4.23）具有以下性质。首先，$\{F, G\}$ 对两个自变量显然线性且反对称。此外，它满足莱布尼茨（乘积）法则。最后，它满足雅可比恒等式；证明这个需要更多努力，并需要使用辛 2-形式的闭性。

泊松括号为时间演化提供了非常紧凑的表达式。对相空间上任何不显式依赖时间的局域泛函 $F$，

#eqn("4.25")[$ dot(F) = integral d^d x (delta F)/(delta xi^i(bold(x))) dot(xi)^i(bold(x)) = \{F, H\} , $]

其中我使用了（4.21）。后者本身等价于 $dot(xi)^i = \{xi^i, H\}$。以这种形式，自然可以把时间演化看作相空间上由 $H$ 生成的流。

这就完成了处理本哈密顿形式综述的主要目标——对称性与守恒律的联系——所需的准备。首先，4.2 节中关于诺特定理的一切在当前哈密顿设置中仍然有效。为了识别诺特流，作用量泛函（4.5）与（4.19）之间没有区别。因此我们可以立即得出结论：作用量（4.19）的连续对称性意味着存在在壳守恒的流 $J^mu[xi, bold(x)]$。这个流可以通过局域化对称变换并使用（4.7）来识别。

#example("4.6", [
  自由无质量相对论性标量场 $phi$ 的哈密顿量密度为 $cal(H)[phi, pi] = (1\/2) pi^2 + (1\/2)(nabla phi)^2$。辛势取达布形式 $omega(phi, pi) = pi dif phi$。作用量泛函
  #eqn("4.26")[$ S = integral d^D x (pi(x) dot(phi)(x) - 1/2 pi(x)^2 - 1/2 [nabla phi(x)]^2) $]
  在常数平移 $phi -> phi + epsilon$（保持 $pi$ 不变）下不变。使平移依赖坐标，作用量变分为 $delta S = integral d^D x [pi(x) partial_0 epsilon(x) - nabla phi(x) dot nabla epsilon(x)]$。这导致诺特流的时间与空间分量识别为 $J^0[phi, pi] = pi$，$J^r[phi, pi] = -partial_r phi = +partial^r phi$。利用 $phi$ 的 EoM $dot(phi) = pi$，可见该流与例子 4.2 中导出的流 $J^mu[phi] = partial^mu phi$ 一致。
])

哈密顿框架中的新之处在于，我们现在可以逆转诺特定理，从给定守恒律重构对称性。由（4.25），不显式依赖时间的局域泛函 $F$ 定义运动积分（守恒电荷），当且仅当 $\{F, H\} = 0$。此外，如果 $F$ 与 $G$ 都守恒，那么由于雅可比恒等式，$\{F, G\}$ 也守恒。因此，理论的所有守恒电荷关于泊松括号构成一个李代数。最后，每个守恒电荷生成相空间上的一个流，由无穷小变换定义：

#eqn("4.27")[$ delta xi^i(bold(x)) = epsilon \{xi^i(bold(x)), F\} = epsilon Omega^(i j)(xi(bold(x))) (delta F)/(delta xi^j(bold(x))) . $]

这样我们就有了与给定守恒电荷相关联的几何变换的显式实现。剩下要证明它实际上是作用量（4.19）的对称性。为此，利用辛 2-形式的定义作简短计算可知，在变换（4.27）下作用量变分为

#eqn("4.28")[$ delta S = -epsilon integral d^D x (delta F)/(delta xi^i(bold(x))) dot(xi)^i(bold(x)) - epsilon integral dif t \{H, F\}(t) . $]

第一项在积分后消失，它是全时间导数。第二项因假定 $F$ 守恒而消失。这就完成了每个（不显式依赖时间的）守恒电荷生成作用量对称性的证明。

#example("4.7", [
  铁磁体的低能物理可以用连续场论编码，其基本自由度是局域自旋（磁化）密度。在一阶近似下，铁磁平衡的涨落对应于自旋取向的局域变化，而自旋密度的大小 $M$ 保持不变。因此靶空间等价于球面 $S^2$。局域自旋变量 $bold(n)(bold(x))$ 是单位三维矢量场，满足基本泊松括号
  #eqn("4.29")[$ \{n^i(bold(x)), n^j(bold(y))\} = 1/M epsilon^(i j k) n^k(bold(x)) delta^d(bold(x) - bold(y)) , $]
  反映角动量的李代数。这是相空间辛结构在很大程度上仅由对称性固定的系统的一个突出例子。其他例子可见 [15]。
  
  对任何是 $n^i$ 局域泛函的哈密顿量， ensuing EoM 为 $dot(n)^i = \{n^i, H\}$。利用链式法则，它可以写成简洁的矢量形式#footnote[这里稍微滥用记号。我同时用粗斜体表示生活在任意 $d$ 的 $RR^d$ 中的空间矢量，以及生活在 $S^2 subset RR^3$ 上的自旋矢量。]：
  #eqn("4.30")[$ dot(bold(n))(bold(x)) = 1/M (delta H)/(delta bold(n)(bold(x))) times bold(n)(bold(x)) , $]
  称为朗道–栗弗席兹方程。哈密顿量的具体形式取决于物理系统。对各向同性铁磁体，最简单的选择是在 $bold(n)(bold(x))$ 的梯度上二次，正如朗道相变理论所建议的：
  #eqn("4.31")[$ H = integral d^d x (rho_s)/2 delta_(i j) nabla n^i(bold(x)) dot nabla n^j(bold(x)) . $]
  这里 $rho_s$ 是所谓自旋刚度。EoM 于是约化为
  #eqn("4.32")[$ dot(bold(n))(bold(x)) = (rho_s)/M bold(n)(bold(x)) times nabla^2 bold(n)(bold(x)) . $]
  把（4.30）与一般 EoM（4.20）匹配，可以提取 $S^2$ 上对应于泊松括号（4.29）的辛 2-形式：
  #eqn("4.33")[$ Omega = -M/2 epsilon_(i j k) n^i dif n^j and dif n^k . $]
  在归一化意义下，这是 $S^2$ 上的面积 2-形式，见附录 A.3 的例子 A.7。面积 2-形式闭而不恰当。因此球面 $S^2$ 是辛流形的一个例子，其上不存在全局良好定义的达布坐标。这一事实对铁磁体的拓扑性质有深远影响。至于对称性，辛 2-形式（4.33）与哈密顿量（4.31）都在自旋变量 $bold(n)^i$ 的 $S O(3)$ 旋转下明显不变。这一对称性对应于总自旋 $bold(S) = M integral d^d x bold(n)(bold(x))$ 的守恒。
  
  铁磁体是迷人的材料，展现出 SSB 的许多非平凡特征。这个例子只是一个引子；在 9.2 节中，我将为读者提供对自旋系统低能物理更透彻的讨论。
])

=== 4.3.2 量子物理中的对称性

到目前为止，我们对场论中对称性的讨论严格是经典的。对称性在量子场论中的实现带有许多微妙之处。其中一些与 SSB 有关，我将在下一章回到它们。因此这里只简要概述从经典物理到量子物理的过渡。众所周知，这一过渡在哈密顿形式中最为顺畅。相空间上的局域泛函 $F, G, ...$ 被替换为物理态希尔伯特空间上的算符 $hat(F), hat(G), ...$。这些算符的对易子则由其经典对应物的泊松括号得到，粗略地说，通过替换 $\{F, G\} -> -i[hat(F), hat(G)]$。下文中我将去掉算符上的帽子，但在其他方面紧密遵循上述对称性的哈密顿表示。为简单起见，只考虑不显式依赖时间的守恒电荷。

在此限定下，厄米算符 $Q$ 代表量子系统的守恒电荷，当且仅当它与哈密顿量对易：$[Q, H] = 0$。类比（4.27），守恒电荷在可观测量代数上生成一个流。对给定厄米算符 $A$，由 $Q$ 诱导的平移为

#eqn("4.34")[$ delta A = -i epsilon [A, Q] . $]

这可以推广到具有有限参数 $epsilon$ 的变换。人们可以把这样的变换看作映射 $A -> A(epsilon)$，其中 $A(epsilon)$ 满足“流方程”

#eqn("4.35")[$ (dif A(epsilon))/(dif epsilon) = -i[A(epsilon), Q] = i[Q, A(epsilon)] . $]

它有形式解

#eqn("4.36")[$ A(epsilon) = e^(i epsilon Q) A(0) e^(-i epsilon Q) . $]

量子力学中薛定谔图景与海森堡图景之间的对偶，提示把（4.36）解释为作用在态希尔伯特空间上的形式幺正算符 $U(epsilon) equiv e^(-i epsilon Q)$。于是，我们可以不按（4.36）变换算符，而是等价地用 $U(epsilon)$ 变换物理态。无论哪种方式，$Q$ 是守恒电荷这一事实都反映为哈密顿量在 $Q$ 生成的变换下的不变性：$H(epsilon) = H$ 或 $[U(epsilon), H] = 0$。

#notebox[
  正如我将在 5.3 节证明的，当所讨论的对称性自发破缺时，算符 $U(epsilon)$ 实际上可能不存在。这是 SSB 的怪癖之一。对称性可能不由希尔伯特空间上的幺正算符实现。我们将看到，这一特征与存在自发破缺对称性时希尔伯特空间的非平凡结构有关。即使如此，追问对称性如何影响测量结果仍有意义。物理可观测量在对称性下的变换仍有良好定义，并且仍由流方程（4.35）表达。
]

本章讨论的出发点是：对称性的定义需要一个变换与一个对象。迄今我们处理的所有对象——作用量、哈密顿量与 EoM——都刻画整个物理系统的动力学。然而，研究系统某一特定状态（无论经典还是量子）的对称性，同样有趣且有用。这就把我们带到 SSB 的领域，下一章将详细讨论。

== 参考文献

#refs[
#ref(1)[P.J. Olver, *Applications of Lie Groups to Differential Equations* (Springer, New York, 1993). https://doi.org/10.1007/978-1-4612-4350-2]
#ref(2)[G.W. Bluman, S.C. Anco, *Symmetry and Integration Methods for Differential Equations* (Springer, New York, 2002). https://doi.org/10.1007/b97380]
#ref(3)[G.W. Bluman, A.F. Cheviakov, S.C. Anco, *Applications of Symmetry Methods to Partial Differential Equations* (Springer, New York, 2010). https://doi.org/10.1007/978-0-387-68028-6]
#ref(4)[Y. Kosmann-Schwarzbach, *The Noether Theorems: Invariance and Conservation Laws in the Twentieth Century* (Springer, New York, 2011). https://doi.org/10.1007/978-0-387-87868-3]
#ref(5)[M. Gell-Mann, M. Lévy, Nuovo Cim. 16, 705 (1960). https://doi.org/10.1007/BF02859738]
#ref(6)[T. Brauner, Phys. Scr. 95, 035004 (2020). https://doi.org/10.1088/1402-4896/ab50a5]
#ref(7)[I. Kourkoulou, A. Nicolis, G. Sun, Phys. Rev. D106, 125005 (2022). https://doi.org/10.1103/PhysRevD.106.125005]
#ref(8)[F. Gieres, Fortschr. Phys. 70, 2200078 (2022). https://doi.org/10.1002/prop.202200078]
#ref(9)[T. Griffin, K.T. Grosvenor, P. Hořava, Z. Yan, Phys. Rev. D88, 101701 (2013). https://doi.org/10.1103/PhysRevD.88.101701]
#ref(10)[N. Seiberg, SciPost Phys. 8, 050 (2020). https://doi.org/10.21468/SciPostPhys.8.4.050]
#ref(11)[K.T. Grosvenor, C. Hoyos, F. Peña-Benítez, P. Surówka, Front. Phys. 9, 792621 (2022). https://doi.org/10.3389/fphy.2021.792621]
#ref(12)[J.V. José, E.J. Saletan, *Classical Dynamics: A Contemporary Approach* (Cambridge University Press, Cambridge, 1998). https://doi.org/10.1017/CBO9780511803772]
#ref(13)[F. Gieres, SciPost Phys. Lect. Notes 77, (2023). https://doi.org/10.21468/SciPostPhysLectNotes.77]
#ref(14)[V.I. Arnold, *Mathematical Methods of Classical Mechanics* (Springer, New York, 1989). https://doi.org/10.1007/978-1-4757-2063-1]
#ref(15)[I.E. Dzyaloshinskii, G.E. Volovick, Ann. Phys. 125, 67 (1980). https://doi.org/10.1016/0003-4916(80)90119-0]
]