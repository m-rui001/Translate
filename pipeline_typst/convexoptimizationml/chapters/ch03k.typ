#import "../template.typ": *

#sec("3.9", "Wasserstein GAN I")

#lead("回顾")[过去几节中，我们构造了 GAN 的优化问题。给定数据 $\{y^((i))\}\_(i=1)^m$，]

#eqn("3.180", $ min_(G(dot) in cal(N)) max_(D(dot) in cal(N)) 1/m sum_(i=1)^m [log D(y^((i))) + log(1 - D(hat(y)^((i))))] $)

#pit([], [其中 $G(dot)$ 和 $D(dot)$ 分别表示生成器和判别器的函数；$cal(N)$ 表示基于 DNN 的函数集合。随后我们证明，在假设 DNN 可以表示任意函数的前提下，GAN 优化属于一种通用的基于散度的优化问题（统计学中一个古老的问题）。])

然而在上一节末尾，我们声称 GAN 优化中存在一个关键问题，这正是 Léon Bottou 弄清的。我们还声称，在解决该问题的过程中，Bottou 提出了一种 GAN 变体，称为：Wasserstein GAN（简称 WGAN）。

#lead("内容提要")[支持这些论断构成此节内容。我们将涵盖以下三方面：首先弄清关键问题是什么；然后研究 Bottou 如何解决该问题；最后讨论 Bottou 的方法如何导出 WGAN 的优化问题。]

#lead2([GAN 优化中出现的关键问题是什么？])[回顾 GAN 优化中最优生成器 $G^*(dot)$ 为：]

#eqn("3.181", $ G^* = arg min_(G(dot)) "JSD"(Q_Y, Q_(hat(Y))) $)

#pit([], [其中 $Q_Y$ 和 $Q_(hat(Y))$ 分别表示真实样本 $Y in \{y^((1)), ..., y^((m))\} =: cal(Y)$ 和伪造样本 $hat(Y) in \{hat(y)^((1)), ..., hat(y)^((m))\} =: hat(cal(Y))$ 的经验分布，并且])

#eqn("3.182", $ "JSD"(Q_Y, Q_(hat(Y))) = 1/2 sum_(z in cal(Y) union hat(cal(Y))) (Q_Y(z) log(Q_Y(z)/((Q_Y(z) + Q_(hat(Y))(z))/2)) + Q_(hat(Y))(z) log(Q_(hat(Y))(z)/((Q_Y(z) + Q_(hat(Y))(z))/2))). $)

#pit([], [这里 $z$ 表示从 $cal(Y)$ 或 $hat(cal(Y))$ 中取元素的哑变量。一个关键观察是，在几乎所有实际相关的设定中，伪造样本与真实样本彼此不同：])

#eqn("3.183", $ cal(Y) inter hat(cal(Y)) = emptyset. $)

为什么？考虑图像数据设定，其中数据维数通常非常大，例如 ImageNet 中一张图像的维数为 $227 times 227 times 3 = 154,587$。在这个设定中，任何伪造图像恰好与某张真实图像相同的概率几乎为 0，因此是测度为零的事件。结合 (3.183) 与我们在 3.7 节建立的 $Q_Y$ 和 $Q_(hat(Y))$ 的定义，得到：

#eqn("3.184", $ Q_Y(z)/((Q_Y(z) + Q_(hat(Y))(z))/2) = cases((1/m)/((1/m + 0)/2) = 2 & "若" z in cal(Y), 0/((1/m + 0)/2) = 0 & "若" z in hat(cal(Y))), quad Q_(hat(Y))(z)/((Q_Y(z) + Q_(hat(Y))(z))/2) = cases(0/((1/m + 0)/2) = 0 & "若" z in cal(Y), (1/m)/((0 + 1/m)/2) = 2 & "若" z in hat(cal(Y)).) $)

#pit([], [将其代入 (3.182)，得到：])

#eqn("3.185", $ mat(delim: "(", "JSD"(Q_Y, Q_(hat(Y))) &= 1/2 sum_(z in cal(Y)) Q_Y(z) log(Q_Y(z)/((Q_Y(z) + Q_(hat(Y))(z))/2)) + 1/2 sum_(z in hat(cal(Y))) Q_(hat(Y))(z) log(Q_(hat(Y))(z)/((Q_Y(z) + Q_(hat(Y))(z))/2)); &= 1/2 sum_(z in cal(Y)) Q_Y(z) log 2 + 1/2 sum_(z in hat(cal(Y))) Q_(hat(Y))(z) log 2; &= log 2 ) $)

#pit([], [其中最后一个等号来自 $sum_(z in cal(Y)) Q_Y(z) = 1$ 和 $sum_(z in hat(cal(Y))) Q_(hat(Y))(z) = 1$。])

由 (3.185) 现在可以看到关键问题：

#eqs("3.186", $ "JSD"(Q_Y, Q_(hat(Y))) " 与我们如何选择 " G(dot) " 无关，" $)
#pit([], [这意味着 $G^* = arg min_(G(dot)) "JSD"(Q_Y, Q_(hat(Y))) = arg min_(G(dot)) log 2$ 可以是任何东西。])

这意味着基于 JSD 的优化 (3.181) 可能得到愚蠢的解，因为任何 $G(dot)$ 都可能最优。

这里你可能看出奇怪的事情正在发生。为什么？我们已经知道 GAN 在实践中效果很好。这表明许多研究者观察到的现象与上述简单推导 (3.186) 的理论看起来不一致。上面的推导有错误吗？还是许多实践者的仿真出了问题？还是别的什么？答案是“别的什么”。记住在 GAN 优化 (3.180) 中，$G(dot)$ 和 $D(dot)$ 应是基于 DNN 的函数，而不是任意函数。因此准确地说，最优生成器应为：

#eq([$ G_"GAN"^* := arg min_(G(dot) in cal(N)) max_(D(dot) in cal(N)) 1/m sum_(i=1)^m [log D(y^((i))) + log(1 - D(hat(y)^((i))))]. $])

在实践中，DNN 并非完美表达，因此：

#eq([$ G_"GAN"^* != G^*. $])

这就是理论与实践不一致的原因。有一些人（包括普林斯顿理论计算机科学家 Sanjeev Arora 教授）一直在研究为什么带 DNN 函数约束的 GAN 能产生良好性能（Arora et al., 2017）。然而，我们对此还没有清晰理解。

#lead2([使用 Wasserstein 距离的动机])[反映在 (3.186) 中的关键问题促使 Bottou 重新考虑通用的基于散度的优化问题：]

#eqn("3.187", $ min_(G(dot)) D(Q_Y, Q_(hat(Y))) $)

#pit([], [其中 $D(dot, dot)$ 由我们设计选择。他知道有一些好的散度度量不会产生关键问题 (3.186)。他选择的其中一种度量是我们在第一部分学习过的一阶 Wasserstein 距离。这使他得到：])

#eqn("3.188", $ min_(G(dot)) W(Q_Y, Q_(hat(Y))) $)

#pit([], [其中])

#eqn("3.189", $ mat(delim: "(", W(Q_Y, Q_(hat(Y))) &= min_(Q_(Y, hat(Y))) EE[norm(Y - hat(Y))]; &= min_(Q_(Y, hat(Y))) sum_(i=1)^m sum_(j=1)^m Q_(Y, hat(Y))(y^((i)), hat(y)^((j))) norm(y^((i)) - hat(y)^((j))). ) $)

#pit([], [注意双求和内放置的 $norm(y^((i)) - hat(y)^((j)))$（蓝色标出）依赖 $\{hat(y)^((i))\}\_(i=1)^m$ 本身的值。因此容易看出目标确实是 $G(dot)$ 的函数，而 $G(dot)$ 直接控制 $\{hat(y)^((i))\}\_(i=1)^m$。])

#lead2([如何求解基于 Wasserstein 距离的优化？])[在 (3.187) 中用 Wasserstein 距离替换 $D(dot, dot)$，可以把优化问题 (3.188) 改写为：]

#eqn("3.190")[$
  min_(G(dot)) min_(Q_(Y, hat(Y))) &sum_(i=1)^m sum_(j=1)^m Q_(Y, hat(Y))(y^((i)), hat(y)^((j))) norm(y^((i)) - hat(y)^((j))) : \
  &sum_(j=1)^m Q_(Y, hat(Y))(y^((i)), hat(y)^((j))) = Q_Y(y^((i))), quad i in \{1, ..., m\}; \
  &sum_(i=1)^m Q_(Y, hat(Y))(y^((i)), hat(y)^((j))) = Q_(hat(Y))(hat(y)^((j))), quad j in \{1, ..., m\}.
$]

考虑 (3.190) 中的内层优化问题。这是我们熟悉的问题：LP。我们知道如何用单纯形算法求解 LP。那么没问题？不幸的是并非如此。求解上述问题存在一些问题，我们遇到两个主要问题。

第一，LP 没有闭式解，这给最终寻找 $G^*(dot)$ 带来挑战。第二个问题更关键：注意实践中内层问题的优化变量数（即 $Q_(Y, hat(Y))(y^((i)), hat(y)^((j)))$ 的 $m^2$ 个）巨大。在大数据时代，$m$ 通常是几千、百万甚至十亿的量级，因此 $m^2$ 通常巨大。即使使用快速算法（如单纯形算法），也会耗费很长时间。因此计算代价高昂。

Bottou 认识到这些问题。更重要的是，他知道如何解决它们。其思想是依赖 LP 之父 Kantorovich。事实上，Kantorovich 已经为基于 Wasserstein 距离的 LP 建立了强对偶定理，称为 Kantorovich 对偶或 Kantorovich-Rubinstein 对偶（Villani, 2009）。Kantorovich 证明的是：基于 Wasserstein 距离的 LP 的对偶问题给出与原问题完全相同的解#footnote[这是我们已经知道的。但在当时，凸优化的强对偶定理尚未建立。事实上，Kantorovich 对偶构成了通用凸问题强对偶定理的基础。]，更重要的是，对偶问题在计算上高效得多。因此他简单地应用 Kantorovich 对偶，得到了如今称为 WGAN 优化的优化问题。下面详细描述 Kantorovich 对偶。

#lead2([记号简化])[考虑 (3.190) 中的内层优化问题。为记号简洁，采用我们此前引入的哑变量 $z$：$z in cal(Y) union hat(cal(Y))$。用 $z$ 和 $hat(z)$ 分别表示 $y^((i))$ 和 $hat(y)^((j))$。利用该记号，可以把内层优化问题改写为：]

#eqn("3.191")[$
  min_(Q_(Y, hat(Y))) &sum_(z in cal(Y) union hat(cal(Y))) sum_(hat(z) in cal(Y) union hat(cal(Y))) Q_(Y, hat(Y))(z, hat(z)) norm(z - hat(z)) : \
  &sum_(hat(z) in cal(Y) union hat(cal(Y))) Q_(Y, hat(Y))(z, hat(z)) = Q_Y(z) quad forall z in cal(Y) union hat(cal(Y)); \
  &sum_(z in cal(Y) union hat(cal(Y))) Q_(Y, hat(Y))(z, hat(z)) = Q_(hat(Y))(hat(z)) quad forall hat(z) in cal(Y) union hat(cal(Y)).
$]

为进一步简化记号，令

#eqn("3.192", $ x(z, hat(z)) := Q_(Y, hat(Y))(z, hat(z)) >= 0. $)

#pit([], [那么问题可以改写为：])

#eqn("3.193")[$
  min_(x(z, hat(z))) &sum_(z in cal(Y) union hat(cal(Y))) sum_(hat(z) in cal(Y) union hat(cal(Y))) norm(z - hat(z)) x(z, hat(z)) : \
  &-x(z, hat(z)) <= 0, quad forall z, hat(z) in cal(Y) union hat(cal(Y)); \
  &sum_(hat(z) in cal(Y) union hat(cal(Y))) x(z, hat(z)) = Q_Y(z) quad forall z in cal(Y) union hat(cal(Y)); \
  &sum_(z in cal(Y) union hat(cal(Y))) x(z, hat(z)) = Q_(hat(Y))(hat(z)) quad forall hat(z) in cal(Y) union hat(cal(Y)).
$]

#lead2([拉格朗日函数、对偶函数与对偶问题])[为推导对偶问题，首先考虑拉格朗日函数：]

#eqn("3.194", $ mat(delim: "(", L(x, lambda, nu, mu) &= sum_(z in cal(Y) union hat(cal(Y))) sum_(hat(z) in cal(Y) union hat(cal(Y))) norm(z - hat(z)) x(z, hat(z)); &quad - sum_(z in cal(Y) union hat(cal(Y))) sum_(hat(z) in cal(Y) union hat(cal(Y))) lambda(z, hat(z)) x(z, hat(z)); &quad + sum_(z in cal(Y) union hat(cal(Y))) nu(z)(Q_Y(z) - sum_(hat(z) in cal(Y) union hat(cal(Y))) x(z, hat(z))); &quad + sum_(hat(z) in cal(Y) union hat(cal(Y))) mu(hat(z))(Q_(hat(Y))(hat(z)) - sum_(z in cal(Y) union hat(cal(Y))) x(z, hat(z))); &= sum_(z in cal(Y) union hat(cal(Y))) sum_(hat(z) in cal(Y) union hat(cal(Y))) [norm(z - hat(z)) - lambda(z, hat(z)) - nu(z) - mu(hat(z))] x(z, hat(z)); &quad + sum_(z in cal(Y) union hat(cal(Y))) nu(z) Q_Y(z) + sum_(hat(z) in cal(Y) union hat(cal(Y))) mu(hat(z)) Q_(hat(Y))(hat(z)). ) $)

#pit([], [其中 $(lambda, nu, mu)$ 是拉格朗日乘子。注意上述最后一个等式中双求和项内与 $x(z, hat(z))$ 相乘的因子（红色标出）应当为零：])

#eqn("3.195", $ norm(z - hat(z)) - lambda(z, hat(z)) - nu(z) - mu(hat(z)) = 0 quad forall z, hat(z) in cal(Y) union hat(cal(Y)). $)

#pit([], [否则，可以根据非零项的符号令 $x(z, hat(z)) = infinity$（或 $-infinity$），同时令其他项的 $x(z, hat(z)) = 0$。这会导致 $L(x, lambda, nu, mu) = -infinity$，从而 $g(lambda, nu, mu) = -infinity$。显然这不是感兴趣的情形。因此应用 (3.195)，得到对偶函数为：])

#eqn("3.196", $ g(lambda, nu, mu) = sum_(z in cal(Y) union hat(cal(Y))) nu(z) Q_Y(z) + sum_(hat(z) in cal(Y) union hat(cal(Y))) mu(hat(z)) Q_(hat(Y))(hat(z)). $)

#pit([], [现在注意 $lambda(z, hat(z)) >= 0$ 是出现在对偶问题中的约束。结合 (3.195)，得到：])

#eqn("3.197", $ norm(z - hat(z)) - nu(z) - mu(hat(z)) = lambda(z, hat(z)) >= 0 quad forall z, hat(z) in cal(Y) union hat(cal(Y)). $)

#pit([], [利用这一点，可以对偶问题表述为：])

#eqn("3.198", $ d^* := max_(nu, mu) sum_(z in cal(Y) union hat(cal(Y))) nu(z) Q_Y(z) + sum_(hat(z) in cal(Y) union hat(cal(Y))) mu(hat(z)) Q_(hat(Y))(hat(z)) : quad nu(z) + mu(hat(z)) <= norm(z - hat(z)) quad forall z, hat(z) in cal(Y) union hat(cal(Y)). $)

#lead2([如何处理优化中的两个函数？])[如何求解对偶问题 (3.198)？实际上并不那么简单。人们可能想到如下朴素方法：在寻找最大值时搜索 $nu(dot)$ 和 $mu(dot)$ 的所有可能函数。]

Kantorovich 没有采取这种方法，而是提出了一个非常有趣而聪明的想法：把可控制两个函数（$nu(dot)$ 和 $mu(dot)$）的问题 (3.198) 转化为只含一个函数（比如 $psi(dot)$）的等价问题。事实证明，这一想法使 Kantorovich 得出如下等价问题：

#eqn("3.199", $ d^(**) := max_psi sum_(z in cal(Y) union hat(cal(Y))) Q_Y(z) psi(z) - sum_(hat(z) in cal(Y) union hat(cal(Y))) Q_(hat(Y))(hat(z)) psi(hat(z)) : quad |psi(z) - psi(hat(z))| <= norm(z - hat(z)) quad forall z, hat(z) in cal(Y) union hat(cal(Y)). $)

#pit([], [注意在转化后的问题中，我们只有一个函数需要优化，因此复杂度显著降低。])

借助 $d^* = d^(**)$ 的证明以及外层优化问题（关于 $G(dot)$），Bottou 得以推导出一个更简单的优化问题形式，如今称为 WGAN 优化。

#lead("展望")[下一节将证明 $d^*$ 确实等于 $d^(**)$，然后证明该证明如何导出 WGAN 优化。]
