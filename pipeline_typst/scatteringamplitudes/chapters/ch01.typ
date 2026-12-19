#import "../template.typ": *

= 引言与基础

#counter(math.equation).update(0)

在本导论章中，我们回顾微扰的、相对论性量子场论的基础。
我们着重讨论时空对称性与内部对称性，它们是构建和分类相对论性量子场论时极为成功的指导
原理。
我们首先从庞加莱群------自然界基本的时空对称性------出发，它通过粒子的质量和自旋实现了对基本粒子的分类。
我们回顾标量、费米子、规范场和引力，并展示它们的
微扰量子化，从而得到它们的费曼规则。我们引入螺旋度
旋量，它刻画了散射粒子的极化 与动量自由度。
我们回顾内部的非阿贝尔规范对称性，并讨论两种高效处理色自由度的方法。它们导向
色序振幅这一核心概念。在最后一节中，我们运用 这一色序形式
计算树级三点与四点胶子振幅，并给出胶子和引力子树级振幅消失的一般类别。

== 庞加莱群及其表示
量子场论统一了 量子力学与狭义相对论，
因而成为理论物理的一块根本基石。#footnote[关于特别回顾对称性方面的
入门教科书，参见 \[1\]、\[2\]、\[3\]。] 狭义相对论所依据的对称群是
庞加莱群，它由洛伦兹群与时空平移的阿贝尔群的半直积给出。 四维洛伦兹群
$upright("SO") \( 1 \, 3 \)$ 是使相对论长度 $x^2$
保持不变的线性齐次坐标变换，
$ x^(' mu) = Lambda^mu zws_nu thin x^nu thin \, #h(2em) upright("with") quad x^(' 2) = x^2 = eta_(mu nu) thin x^mu thin x^nu thin \, $
其中 $eta_(mu nu) = upright("diag") \( + \, - \, - \, - \)$
表示平坦时空的闵可夫斯基度规。洛伦兹变换矩阵 $Lambda^mu zws_nu$
依赖于六个参数：三个对应空间转动，三个对应洛伦兹推促。
这可以如下看出。要求相对论长度的不变性意味着如下定义条件
$ eta_(mu nu) thin Lambda^mu zws_rho thin Lambda^nu zws_kappa = eta_(rho kappa) thin . $
在无穷小意义下，我们写
$Lambda^mu zws_nu = delta^mu zws_nu + omega^mu zws_nu + cal(O) \( omega^2 \)$，
并从 式 (1.2) 得到 $omega_(mu nu) = eta_(mu rho) omega^rho zws_nu$
必须是 反对称的，即 $omega_(mu nu) = - omega_(nu mu)$。因此
$omega_(mu nu)$ 具有 六个自由度，与上面关于转动和推促的计数相符。
在量子理论中，对称性生成元由幺正算符表示，我们用 $cal(U) \( Lambda \)$
来记它们。这些算符给出洛伦兹群的一个表示，因而必须满足复合性质
$ cal(U) \( Lambda \) thin cal(U) \( Lambda' \) = cal(U) \( Lambda thin Lambda' \) thin . $
在恒等元附近无穷小地有
$ cal(U) \( upright(bold(1)) + omega \) = upright(bold(1)) + upright(i) / 2 thin omega_(mu nu) thin M^(mu nu) thin \, $
其中厄米算符 $M^(mu nu) = - M^(nu mu)$
作用在相应量子理论的希尔伯特空间上。$M^(mu nu)$
称为洛伦兹群的生成元。我们现在希望导出洛伦兹代数，即生成元 $M^(mu nu)$
的对易关系。为此，考虑
$ cal(U) \( Lambda \)^(- 1) thin cal(U) \( Lambda' \) thin cal(U) \( Lambda \) = cal(U) \( Lambda^(- 1) thin Lambda' thin Lambda \) thin \, $
并取 $Lambda' = upright(bold(1)) + omega'$ 为无穷小量。对任意反对称的
$omega'_(mu nu)$，将上式两边展开到 $omega'$
的线性阶，即给出洛伦兹生成元的变换性质：
$ cal(U) \( Lambda \)^(- 1) thin M^(mu nu) thin cal(U) \( Lambda \) = Lambda^mu zws_rho thin Lambda^nu zws_kappa thin M^(rho kappa) thin . $

我们看到，$M^(mu nu)$ 的每一个时空指标都按 $Lambda^mu zws_nu$
矩阵变换。因此，像 $P^mu$ 这样的时空矢量应当按如下方式变换
$ cal(U) \( Lambda \)^(- 1) thin P^mu thin cal(U) \( Lambda \) = Lambda^mu zws_nu thin P^nu thin \, $

这对时空平移的生成元、此处所考虑的动量算符 $P^mu$ 尤其成立。现在我们把
(1.6) 和 (1.7) 中剩下的洛伦兹变换 $Lambda$ 也取为无穷小量，即
$Lambda = upright(bold(1)) + omega$。在所得线性化方程的两边去掉任意的反对称参数
$omega_(rho kappa)$，便得到庞加莱代数。

#gray-box[
#strong[庞加莱代数。] 自然界核心的时空对称群是庞加莱代数。 由 (1.6) 和
(1.7) 我们推导出对易关系

$ \[ M^(mu nu) \, M^(rho kappa) \] = upright(i) thin \( thin eta^(nu rho) thin M^(mu kappa) + eta^(mu kappa) thin M^(nu rho) - eta^(nu kappa) thin M^(mu rho) - eta^(mu rho) thin M^(nu kappa) thin \) thin \, $
$ = - upright(i) thin eta^(mu rho) thin P^nu + upright(i) thin eta^(nu rho) thin P^mu thin \, $
其中 $\[ A \, B \] = A B - B A$ 是 $A$ 与 $B$ 的对易子。它对相对论性
量子场论具有根本性的意义。
]
在量子场论中，洛伦兹生成子不仅作用在时空 坐标上，也作用在场上。于是
(1.8) 中洛伦兹生成子的一般表示取如下形式
$ \( M^(mu nu) \)^i zws_j = upright(i) thin (x^mu thin frac(partial, partial x_nu) - x^nu thin frac(partial, partial x_mu)) thin delta^i zws_j + \( S^(mu nu) \)^i zws_j thin \, $
其中 $\( S^(mu nu) \)^i zws_j$ 是与 $x^mu$ 无关的 $d_R times d_R$ 表示
矩阵，满足 (1.8) 的对易关系。

现在我们希望对洛伦兹群的可能表示进行分类。为此，我们暂时 放弃协变记号，
定义转动生成子和 boosts 生成子
$ J_i := 1 / 2 thin epsilon.alt_(i j k) thin M_(j k) thin \, #h(2em) K_i := M_(0 i) thin \, $
其中 $i \, j \, k = 1 \, 2 \, 3$ 只取遍空间指标。$J_i$ 满足
$s u \( 2 \)$
李代数关系，即量子力学中角动量或对易关系所熟知的关系。引入如下厄米
生成子的复组合，
$ N_i := 1 / 2 \( J_i + upright(i) thin K_i \) thin \, #h(2em) N_i^dagger := 1 / 2 \( J_i - upright(i) thin K_i \) thin \, $
我们看到 (1.8) 的 $s o \( 1 \, 3 \)$ 代数可以映射到两个相互对易的
$s u \( 2 \)$ 拷贝，
$ \[ N_i \, N_j \] = upright(i) thin epsilon.alt_(i j k) thin N_k thin \, #h(2em) \[ N_i^dagger \, N_j^dagger \] = upright(i) thin epsilon.alt_(i j k) thin N_k^dagger thin \, #h(2em) \[ N_i \, N_j^dagger \] = 0 thin . $
基于我们从量子力学角动量研究中获得的 $upright("SU") \( 2 \)$
表示论知识，我们断定 $upright("SO") \( 1 \, 3 \)$
洛伦兹群的表示可以用一个半整数对 $\( m \, n \)$
来标记，它们分别与卡西米尔算符 $N_i thin N_i$ 和
$N_i^dagger thin N_i^dagger$ 的本征值 $m \( m + 1 \)$ 和 $n \( n + 1 \)$
相联系。此外，由于 $J_3 = N_3 + N_3^dagger$，我们把 $m + n$ 认定为表示
$\( m \, n \)$ 的自旋。我们在表~1.1 中给出四维洛伦兹群低自旋表示的分类。

#block[
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,center,left,left,),
    table.header([表示], [自旋], [场], [洛伦兹变换性质],),
    table.hline(),
    [$\( 0 \, 0 \)$], [0], [标量
    $phi.alt \( x \)$], [$cal(U) \( Lambda^(- 1) \) thin phi.alt \( x \) thin cal(U) \( Lambda \) = phi.alt \( Lambda^(- 1) x \)$],
    [$\( 1 / 2 \, 0 \)$], [$1 / 2$], [左手外尔旋量
    $chi_alpha \( x \)$], [$cal(U) \( Lambda^(- 1) \) thin chi_alpha \( x \) thin cal(U) \( Lambda \) = L \( Lambda \)_alpha zws^beta chi_beta \( Lambda^(- 1) x \)$],
    [$\( 0 \, 1 / 2 \)$], [$1 / 2$], [右手外尔旋量
    $macron(xi)_(dot(alpha)) \( x \)$], [$cal(U) \( Lambda^(- 1) \) thin macron(xi)_(dot(alpha)) \( x \) thin cal(U) \( Lambda \) = R \( Lambda \)_(dot(alpha)) zws^(dot(beta)) macron(xi)_(dot(beta)) \( Lambda^(- 1) x \)$],
    [$\( 1 / 2 \, 1 / 2 \)$], [$1$], [矢量
    $A_mu \( x \)$], [$cal(U) \( Lambda^(- 1) \) thin A_mu \( x \) thin cal(U) \( Lambda \) = Lambda_mu zws^nu A_nu \( Lambda^(- 1) x \)$],
    [$\( 1 \, 0 \)$], [$1$], [自对偶二阶张量 $B_(mu nu) \( x \)$], [],
    [$\( 0 \, 1 \)$], [$1$], [反自对偶二阶张量
    $tilde(B)_(mu nu) \( x \)$], [],
    [$\( 1 \, 1 / 2 \)$], [$3 / 2$], [引力微子
    $psi_alpha^mu \( x \)$], [],
    [$\( 1 \, 1 \)$], [$2$], [引力子 $h_(mu nu) \( x \)$], [],
  )]
  , caption: [四维洛伦兹群的低自旋表示。就本文的讨论而言，只有前四个是重要的。我们有
  $alpha = 1 \, 2$，$dot(alpha) = 1 \, 2$，以及
  $mu = 0 \, 1 \, 2 \, 3$。]
  , kind: table
  )

]
== 外尔旋量与狄拉克旋量
我们现在希望为 $\( 1 / 2 \, 0 \)$ 表示构造一个拉格朗日量：即表~1.1
中的左手外尔旋量。 在 (1.10) 中 $M^(mu nu)$ 的相应表示里出现的相关
$2 times 2$ 表示矩阵 $S_(upright(L))^(mu nu)$ 具有如下形式
$ \( S_(upright(L))^(mu nu) \)_alpha zws^beta = upright(i) / 4 thin \( sigma^mu thin macron(sigma)^nu - sigma^nu thin macron(sigma)^mu \)_alpha zws^beta thin \, #h(2em) alpha \, beta = 1 \, 2 thin \, $
其中
$\( macron(sigma)^mu \)^(dot(alpha) alpha) = \( upright(bold(1)) \, - arrow(sigma) \)$，且
$\( sigma^mu \)_(alpha dot(alpha)) = epsilon.alt_(alpha beta) thin epsilon.alt_(dot(alpha) dot(beta)) thin \( macron(sigma)^mu \)^(dot(beta) beta) = \( upright(bold(1)) \, arrow(sigma) \)$；这里
$arrow(sigma)$ 是泡利矩阵的集合，$epsilon.alt_(alpha beta)$
是列维--奇维塔张量。#footnote[我们的约定汇总在附录~附录 A 中。]
一个有质量外尔旋量场的自由拉格朗日量为

$ cal(L)_(upright(W)) = upright(i) tilde(chi)_(dot(alpha)) thin \( macron(sigma)^mu \)^(dot(alpha) alpha) thin partial_mu chi_alpha - 1 / 2 thin m thin chi^alpha thin chi_alpha - 1 / 2 thin m^(*) thin tilde(chi)_(dot(alpha)) thin tilde(chi)^(dot(alpha)) thin \, $
其中我们记 $\( chi_alpha \)^dagger = tilde(chi)_(dot(alpha))$，并且
$partial_mu = frac(partial, partial x^mu)$。

它在庞加莱变换下保持不变。
回顾一下，半整数自旋场是反对易（格拉斯曼奇）量。运动方程由作用量
$S = integral upright(d)^4 x thin cal(L)_(upright(W))$ 通过对 $chi$ 和
$tilde(chi)$ 变分得到。我们得到

$ - frac(delta S, delta tilde(chi)_(dot(alpha))) = - upright(i) \( macron(sigma)^mu \)^(dot(alpha) alpha) thin partial_mu chi_alpha + m^(*) thin tilde(chi)^(dot(alpha)) = 0 thin \, $
$ - frac(delta S, delta chi^alpha) = - upright(i) \( sigma^mu \)_(alpha dot(alpha)) thin partial_mu tilde(chi)^(dot(alpha)) + m thin chi_alpha = 0 thin . $
注意，第二个方程由第一个方程的复共轭得到，因此是多余的。一般而言，质量可以取为复数
$m = \| m \| thin upright(e)^(upright(i) alpha)$。然而，复数质量的相位可以通过重新定义旋量场来吸收，因此最终我们可以令
$m = m^(*)$。这些运动方程可以统一为四分量记号，写成
$ 0 = mat(delim: "(", m thin delta_alpha zws^beta, - upright(i) \( sigma^mu \)_(alpha dot(beta)) thin partial_mu; - upright(i) \( macron(sigma)^mu \)^(dot(alpha) beta) thin partial_mu, m thin delta^(dot(alpha)) zws_(dot(beta)); #none) thin vec(chi_beta, tilde(chi)^(dot(beta))) thin . $
在手征表示中引入 $4 times 4$
狄拉克矩阵#footnote[关于狄拉克矩阵的手征表示和狄拉克表示的分析，见习题~1.2。]
$ gamma^mu := mat(delim: "(", 0, \( sigma^mu \)_(alpha dot(beta)); \( macron(sigma)^mu \)^(dot(alpha) beta), 0; #none) thin \, $
它们满足克拉福德代数 ${ gamma^mu \, gamma^nu } = 2 thin eta^(mu nu)$，
这要求引入一个四分量旋量场
$ psi_M = vec(chi_beta, tilde(chi)^(dot(beta))) thin \, $
即所谓的马约拉纳场 $psi_M \( x \)$。 利用它，运动方程
可以写成狄拉克方程的形式：

$ \( - upright(i) thin gamma^mu thin partial_mu + m \) thin psi_M = 0 thin . $

#gray-box[
#strong[狄拉克旋量与方程。] 将其推广，我们可以把一个左手外尔旋量
$chi_alpha$ 与一个独立的 右手外尔旋量 $macron(xi)^(dot(alpha))$
组合成一个四分量狄拉克旋量，
$ psi = vec(chi_alpha, macron(xi)^(dot(alpha))) thin . $
于是我们可以写出狄拉克方程
$\( - upright(i) thin gamma^mu partial_mu + m \) thin psi = 0$，
而相应的拉格朗日量------采用不带指标的记号------为
$ cal(L)_(upright(D)) = upright(i) thin macron(psi) thin gamma^mu thin partial_mu psi - m thin macron(psi) psi thin \, quad upright("其中") quad macron(psi) := psi^dagger thin gamma^0 thin . $
这是一个可约的场论，它由一个 $\( 1 / 2 \, 0 \)$ 左手外尔旋量与一个
$\( 0 \, 1 / 2 \)$ 右手 外尔旋量相加而成。
]
#exer-box("1.1")[
#strong[旋量指标的运算]

列维--奇维塔符号用于升降外尔指标：
$macron(xi)_(dot(alpha)) = epsilon.alt_(dot(alpha) dot(beta)) thin macron(xi)^(dot(beta))$
和 $chi^alpha = epsilon.alt^(alpha beta) thin chi_beta$. 我们有
#equnnum[$ epsilon.alt_12 = epsilon.alt_(dot(1) dot(2)) = epsilon.alt^21 = epsilon.alt^(dot(2) dot(1)) = 1 thin \, #h(2em) epsilon.alt_21 = epsilon.alt_(dot(2) dot(1)) = epsilon.alt^12 = epsilon.alt^(dot(1) dot(2)) = - 1 thin . $]
泡利矩阵四矢量定义为
$\( macron(sigma)^mu \)^(dot(alpha) alpha) = \( upright(bold(1)) \, - arrow(sigma) \)$.
此外，$\( sigma^mu \)_(alpha dot(alpha)) := epsilon.alt_(alpha beta) thin epsilon.alt_(dot(alpha) dot(beta)) thin \( macron(sigma)^mu \)^(dot(beta) beta)$.
请证明下列关系
#equnnum[$ \( 1 \) med \( sigma^mu \)_(alpha dot(alpha)) = \( upright(bold(1)) \, arrow(sigma) \) thin \, & \( 2 \) med \( sigma_mu \)_(alpha dot(alpha)) = \( upright(bold(1)) \, - arrow(sigma) \) thin \,\ \( 3 \) med upright(T r) (sigma^mu macron(sigma)^nu) = 2 thin eta^(mu nu) thin \, quad quad quad & \( 4 \) med \( sigma^mu \)_(alpha dot(alpha)) thin \( sigma_mu \)_(beta dot(beta)) = 2 thin epsilon.alt_(alpha beta) thin epsilon.alt_(dot(alpha) dot(beta)) med thin . $]
解答见第~5 章。
]
#exer-box("1.2")[
#strong[无质量狄拉克方程与外尔旋量]

考虑狄拉克矩阵的狄拉克表示：
$ gamma^0 = mat(delim: "(", upright(bold(1))_(2 times 2), 0; 0, - upright(bold(1))_(2 times 2)) thin \, quad gamma^i = mat(delim: "(", 0, sigma^i; - sigma^i, 0) thin \, quad gamma^5 = upright(i) gamma^0 gamma^1 gamma^2 gamma^3 = mat(delim: "(", 0, upright(bold(1))_(2 times 2); upright(bold(1))_(2 times 2), 0) thin . $
#block[
#set enum(numbering: "a)", start: 1)
+ 证明无质量狄拉克方程 $gamma^mu k_mu psi = 0$ 的解可以取为
  $ u_(+) \( k \) = v_(-) \( k \) = 1 / sqrt(2) thin vec(sqrt(k^(+)), sqrt(k^(-)) thin upright(e)^(upright(i) phi.alt \( k \)), sqrt(k^(+)), sqrt(k^(-)) thin upright(e)^(upright(i) phi.alt \( k \)), ) thin \, quad u_(-) \( k \) = v_(+) \( k \) = 1 / sqrt(2) thin vec(sqrt(k^(-)) thin upright(e)^(- upright(i) phi.alt \( k \)), - sqrt(k^(+)), - sqrt(k^(-)) thin upright(e)^(- upright(i) phi.alt \( k \)), sqrt(k^(+)), ) thin \, $
  其中
  $ upright(e)^(plus.minus upright(i) phi.alt \( k \)) := frac(k^1 plus.minus upright(i) k^2, sqrt(k^(+) thin k^(-))) thin \, #h(2em) k^plus.minus := k^0 plus.minus k^3 thin \, $
  并且旋量 $u_plus.minus \( k \)$ 与 $v_plus.minus \( k \)$
  满足螺旋度关系
  $ P_plus.minus u_plus.minus = u_plus.minus thin \, #h(2em) P_plus.minus u_minus.plus = 0 thin \, #h(2em) P_plus.minus v_plus.minus = 0 thin \, #h(2em) P_plus.minus v_minus.plus = v_minus.plus thin \, $
  其中
  $ P_plus.minus := 1 / 2 thin \( upright(bold(1)) plus.minus gamma^5 \) thin . $

+ 对于共轭表达式 $macron(u)_plus.minus \( k \)$ 和
  $macron(v)_plus.minus \( k \)$（其中我们定义
  $macron(psi) := psi^dagger gamma^0$），成立哪些螺旋度关系？

+ 现在考虑到狄拉克矩阵手征表示的幺正变换，
  #equnnum[$ psi arrow.r U thin psi thin thin \, #h(2em) gamma^mu arrow.r U thin gamma^mu thin U^dagger thin \, $]
  其中
  $U = \( upright(bold(1))_4 - upright(i) gamma^1 thin gamma^2 thin gamma^3 \) \/ sqrt(2)$。求出手征表象下的
  $gamma^mu$、$gamma^5$ 以及旋量 $u_plus.minus \( k \)$ 和
  $v_plus.minus \( k \)$。

+ 利用狄拉克矩阵的手征表示，证明
  $ upright(T r) (sigma^mu macron(sigma)^nu sigma^rho macron(sigma)^tau) = 1 / 2 upright(T r) (gamma^mu gamma^nu gamma^rho gamma^tau \( upright(bold(1)) - gamma_5 \)) thin . $
]

解答见第~5 章。
]
== 非阿贝尔规范理论
我们现在讨论由杨和米尔斯~\[4\]
提出的局域规范不变性原理，它是自然界中基本非引力相互作用理论的核心。这将引导我们进入非阿贝尔规范理论，它们是标准模型以及超越标准模型的物理理论的基本构成要素。
(1.15) 中外尔旋量的自旋 $1 / 2$ 拉格朗日量 $cal(L)_(upright(W))$ 以及
(1.23) 中狄拉克旋量的 $cal(L)_(upright(D))$ 在全局相位变换下是不变的：
$ chi arrow.r upright(e)^(upright(i) alpha) thin chi thin \, #h(2em) #h(2em) psi arrow.r upright(e)^(upright(i) alpha) thin psi thin \, $
其中分别有 $alpha in bb(R)$。
现在我们希望将这一全局对称性提升为对称性，即允许相位变换依赖于时空
$alpha \( x \)$。此时作用量 $cal(L)_(upright(W))$ 和
$cal(L)_(upright(D))$ 中的动能项就不再具有不变性了，因为时空导数
$partial_mu$ 可能会作用到 $alpha \( x \)$ 上。这可以通过引入规范场
$A_mu \( x \)$ 来抵消不需要的项加以解决。为此，
狄拉克场（从现在开始我们专门讨论这一情形）以及新的规范场 $A_mu \( x \)$
的局域规范变换为
$ psi arrow.r upright(e)^(upright(i) thin e thin alpha \( x \)) thin psi thin \, #h(2em) #h(2em) A_mu arrow.r A_mu + partial_mu alpha \( x \) thin \, $#label("u(1)transformation")
其中 $e$ 表示耦合常数。 此外，(1.23) 中狄拉克作用量里的导数 $partial_mu$
被协变导数 $D_mu = partial_mu - upright(i) e A_mu$ 所替代。

#gray-box[
#strong[量子电动力学。] 在狄拉克拉格朗日量中引入协变导数，我们便 leading
到考虑如下理论
$ cal(L)_(upright(Q E D)) = upright(i) thin macron(psi) thin gamma^mu thin D_mu psi - m thin macron(psi) psi - 1 / 4 thin F_(mu nu) thin F^(mu nu) thin \, $
其中我们还加上了场强张量项 $1 / 4 F_(mu nu) F^(mu nu)$，
它来自麦克斯韦的电磁理论。该项生成规范场 $A_mu$ 的动能项。回忆
$F_(mu nu)$ 定义为
$ F_(mu nu) = upright(i) / e thin \[ D_mu \, D_nu \] = partial_mu A_nu - partial_nu A_mu thin . $
]
这是一个在 $upright("U") \( 1 \)$ 变换~(1.31) 下不变的阿贝尔规范理论。
当 $e$ 和 $m$ 取为电子的电荷和质量时，这就是量子电动力学（QED）理论。

现在我们把这个构造稍加形式化：把 (1.31) 中的定域阿贝尔规范变换
与一个依赖于 $x$ 的 $upright("U") \( 1 \)$ 群元
$U \( x \) = upright(e)^(upright(i) e alpha \( x \))$ 相联系，它满足
$U \( x \)^dagger thin U \( x \) = 1$。它 生成如下变换
$ psi arrow.r U \( x \) thin psi thin \, #h(2em) D_mu arrow.r U \( x \) thin D_mu thin U^dagger \( x \) thin \, $
这些变换使 $macron(psi) gamma^mu D_mu psi$ 和 $macron(psi) psi$
明显不变，因为
$macron(psi) arrow.r macron(psi) thin U^dagger \( x \)$。上面
$D_mu = partial_mu - upright(i) e A_mu$ 的变换 规则意味着规范场的变换为
$ A_mu \( x \) arrow.r U \( x \) thin A_mu \( x \) thin U^dagger \( x \) + upright(i) / e thin U \( x \) thin partial_mu U^dagger \( x \) thin . $
人们确实容易验证它与 (1.31) 等价。
现在我们希望将这一构造推广到，即我们要寻找 $U \( x \)$
的矩阵值推广。为此，考虑一组 $N_c$ 个狄拉克旋量场
$psi_(i \, A)$，其旋量指标为
$A = \( alpha \, dot(alpha) \)$，并附加一个指标
$i = 1 \, dots.h \, N_c$。分量数目 $N_c$
被称为”色”数，尽管这并没有充分的理由。 相应的狄拉克拉格朗日量
$ cal(L)_(D_N) = sum_(i = 1)^(N_c) upright(i) thin macron(psi)^i thin cancel(partial) psi_i - m thin macron(psi)^i psi_i $
在全局幺正变换
$ psi_i \( x \) arrow.r U_i zws^j thin psi_j \( x \) thin \, $
下再次保持不变，其中 $N_c times N_c$ 矩阵 $U_i zws^j$ 满足
$U^dagger thin U = U thin U^dagger = upright(bold(1))$。 这些矩阵
$U_i zws^j$ 张成幺正变换的李群 $upright("U") \( N_c \)$。 我们进一步
specialize 到特殊幺正变换 $upright("SU") \( N_c \)$ 的情形，为此附加条件
$upright("det") \( U \) = 1$。

我们将聚焦于由 $upright("SU") \( N_c \)$
构建的规范理论，尽管原则上也可以考虑所有其他紧致半单李群
$upright("SO") \( N_c \)$、$upright("Sp") \( 2 N_c \)$，以及五个例外群
$upright("G")_2$、 $upright("F")_4$、$upright("E")_6$、$upright("E")_7$
和 $upright("E")_8$。

$cal(L)_(D_N)$ 在 (1.37) 下的全局对称性现在可以推广为非阿贝尔对称性
$U_i zws^j arrow.r U_i zws^j \( x \)$，具有任意的时空依赖关系。
我们引入协变的矩阵值导数
$ \( D_mu \)_i zws^j := delta_i zws^j thin partial_mu - upright(i) thin g thin \( A_mu \)_i zws^j \( x \) thin \, $
其中 $\( A_mu \)_i zws^j \( x \)$ 为 $upright("SU") \( N_c \)$ 规范场。
耦合常数现在用 $g$ 表示，推广了阿贝尔情形下的电荷
$e$。于是我们将阿贝尔的 (1.34) 推广为协变的非阿贝尔变换
$ \( D_mu \)_i zws^j arrow.r U_i zws^k \( x \) thin \( D_mu \)_k zws^l thin \( U^dagger \)_l zws^j \( x \) $
由此导出变换规则（现为矩阵记号）
$ A_mu \( x \) arrow.r U \( x \) thin A_mu \( x \) thin U^dagger \( x \) + upright(i) / g thin U \( x \) thin partial_mu U^dagger \( x \) thin . $

#gray-box[
#strong[$ upright("SU")(N_c) $ 规范理论。]
借助这一构造，”规范化”后的拉格朗日量
（此处及下文中我们省略对色指标的求和）
$ cal(L)'_(D_n) = upright(i) thin macron(psi)^i thin cancel(D)_i zws^j psi_j - m thin macron(psi)^i psi_i $
在 $upright("SU") \( N_c \)$
规范变换下是不变的。接下来，我们需要为非阿贝尔规范场
$\( A_mu \)_i zws^j$
构造动能项。作为上文中阿贝尔构造的推广，参见式~(1.33)，所取的自然量是（同样采用矩阵记号）
$ F_(mu nu) = upright(i) / g thin \[ D_mu \, D_nu \] = partial_mu A_nu - partial_nu A_mu - upright(i) thin g thin \[ A_mu \, A_nu \] thin . $
这就是非阿贝尔场强张量。注意它在规范变换下并不不变，而是按如下方式变换
$ F_(mu nu) arrow.r U \( x \) thin F_(mu nu) thin U^dagger \( x \) thin . $
人们说它在规范变换下按协变方式变换。 于是规范场的动能项为
$ cal(L)_(upright(Y M)) = - 1 / 4 thin upright(T r) \( F_(mu nu) thin F^(mu nu) \) thin \, $
由于有色迹的存在，它既是规范不变的，又是洛伦兹不变的，因为所有指标都恰当地缩并了。我们注意到，与阿贝尔
$upright("U") \( 1 \)$ 情形不同，非阿贝尔规范场由于式 (1.42)
中的对易子项而具有自相互作用。相互作用的强度由耦合常数 $g$
控制。于是，与狄拉克”物质”场相互作用的 $upright("SU") \( N_c \)$
规范理论的完整拉格朗日量由 $cal(L)'_(D_n)$ 与 $cal(L)_(upright(Y M))$
之和给出。
]
为了更好地理解该规范理论的结构，考察与恒等变换无限接近的规范变换是有益的
$ U_i zws^j \( x \) = delta_i zws^j - upright(i) thin g thin theta^a \( x \) thin \( T^a \)_i zws^j thin \, $
其中我们引入了 $upright("SU") \( N_c \)$ 的李代数生成元
$\( T^a \)_i zws^j$，$a = 1 \, dots.h \, N_c^2 - 1$，
$i \, j = 1 \, dots.h \, N_c$。在上式中，$theta^a \( x \)$
充当局域变换参数，推广了阿贝尔 情形（$N_c = 1$）下的相位
$alpha \( x \)$。作为 $upright("SU") \( N_c \)$ 群性质（即
$U^dagger U = upright(bold(1))$）的结果， $\( T^a \)_i zws^j$
是厄米的无迹 $N_c times N_c$ 矩阵。它们满足对易关系
$ \[ thin T^a \, T^b thin \] = upright(i) sqrt(2) thin f^(a b c) thin T^c thin \, $
其中 $f^(a b c)$ 为。因子 $sqrt(2)$ 是我们的归一化
约定。我们可以为生成元 $T^a$ 选取一个对角基，使得
$ upright(T r) \( T^a thin T^b \) = delta^(a b) thin . $
在此基础上我们可以写出
$ f^(a b c) = - upright(i) / sqrt(2) thin upright(T r) \( thin T^a thin \[ T^b \, T^c \] thin \) thin \, $

这使得结构常数在全部指标下是完全反对称的。#footnote[$upright("SU") \( N_c \)$
生成元的 具体表达式可在附录~附录 A中找到。] 生成元的雅可比恒等式

$ #scale(x: 120%, y: 120%)[\[] T^a \, \[ T^b \, T^c \] #scale(x: 120%, y: 120%)[\]] + #scale(x: 120%, y: 120%)[\[] T^b \, \[ T^c \, T^a \] #scale(x: 120%, y: 120%)[\]] + #scale(x: 120%, y: 120%)[\[] T^c \, \[ T^a \, T^b \] #scale(x: 120%, y: 120%)[\]] = 0 $
随后直接转化为如下关系
$ f^(a b e) f^(c e g) + f^(b c e) f^(a e g) + f^(c a e) f^(b e g) = 0 thin \, $
称为结构常数的雅可比关系。

此外我们注意到重要的 $upright("SU") \( N_c \)$ 恒等式
$ \( T^a \)_(i_1) zws^(j_1) thin \( T^a \)_(i_2) zws^(j_2) = delta_(i_1) zws^(j_2) thin delta_(i_2) zws^(j_1) - 1 / N_c thin delta_(i_1) zws^(j_1) thin delta_(i_2) zws^(j_2) thin \, $
它不过是 $N_c times N_c$ 厄米矩阵的完备性关系，其中最后一项保证了
$\( T^a \)_i zws^j$ 的无迹性。

#exer-box("1.3")[
#strong[$upright("SU") \( N_c \)$ 恒等式]

#block[
#set enum(numbering: "a)", start: 1)
+ 证明生成元的雅可比恒等式~(1.49)。提示：展开所有对易子。

+ 证明结构常数的雅可比恒等式~(1.50)。提示：利用 (1.46)
  在生成元的雅可比恒等式中把对易子换成结构常数。

+ 证明 (1.51) 中给出的 $upright("SU") \( N_c \)$
  完备性关系。提示：考虑任意的 $N_c times N_c$ 复矩阵，并按由单位矩阵
  $upright(bold(1))_(N_c)$ 和 $s u \( N_c \)$ 生成元 $T^a$
  给出的基展开它。
]

解答见第~5 章。
]
由于我们取规范场为无迹厄米矩阵，可以在 $upright("SU") \( N_c \)$ 生成元
$T^a$ 的基下展开它们，即
$ \( A_mu \)_i zws^j \( x \) = A_mu^a \( x \) thin \( T^a \)_i zws^j quad arrow.l.r.double quad A_mu^a \( x \) = upright(T r) #scale(x: 180%, y: 180%)[\(] T^a thin A_mu \( x \) #scale(x: 180%, y: 180%)[\)] thin . $
类似地，场强可以分解为
$F_(mu nu) \( x \) = F_(mu nu)^a \( x \) thin T^a$，且
$ F_(mu nu)^c = partial_mu A_nu^c - partial_nu A_mu^c + sqrt(2) thin g thin f^(a b c) thin A_mu^a thin A_nu^b thin \, $
从而得到
$cal(L)_(upright(Y M)) = - 1 / 4 thin F_(mu nu)^c thin F^(c thin mu nu)$。

#block[
#figure(
  align(center)[#table(
    columns: 8,
    align: (left,center,center,center,center,center,center,center,),
    table.header([夸克：], [上], [下], [粲], [奇], [顶], [底], [胶子],),
    table.hline(),
    [$overline(upright("MS"))$ 质量：], [2.16 MeV], [4.67 MeV], [1.27
    GeV], [93.4 MeV], [172.7 GeV], [4.18 GeV], [0],
    [符号：], [$Psi_(1 \, i)$], [$Psi_(2 \, i)$], [$Psi_(3 \, i)$], [$Psi_(4 \, i)$], [$Psi_(5 \, i)$], [$Psi_(6 \, i)$], [$A_mu^a$],
    [自旋：], [$1 / 2$], [$1 / 2$], [$1 / 2$], [$1 / 2$], [$1 / 2$], [$1 / 2$], [1],
    [SU(3)
    表示：], [#strong[3]], [#strong[3]], [#strong[3]], [#strong[3]], [#strong[3]], [#strong[3]], [#strong[8]],
  )]
  , caption: [QCD
  的场。注意夸克质量之间的巨大差异：$m_t \/ m_u = 7.9 times 10^5$]
  , kind: table
  )

]
#gray-box[
#strong[量子色动力学。]
非阿贝尔规范场论最重要的实现是量子色动力学（QCD），即描述自然界中夸克与胶子相互作用的强相互作用理论。它建立在规范群
$upright("SU") \( 3 \)$ 之上。场的内容包括 8 个称为胶子的规范场
$A_mu^a \( x \)$ $\( a = 1 \, dots.h \, 8 \)$， 以及 6 种味道的夸克场
$psi_(I \, i)$（$i = 1 \, 2 \, 3$，$I = 1 \, dots.h \, 6$），
见~fig.1.2。 QCD 的拉格朗日量为
$ cal(L)_(upright(Q C D)) = upright(i) thin macron(psi)_I^i thin thin cancel(D)_i zws^j psi_(I thin j) - m_I thin macron(psi)_I^i psi_(I thin i) - 1 / 4 thin F_(mu nu)^c thin F^(c thin mu nu) thin \, $
其中质量 $m_I$ 的范围从夸克的 2 MeV 一直延伸到顶夸克的 172 GeV。
]
给定如 (1.46) 所示的非阿贝尔规范群的结构常数 $f^(a b c)$，
我们可以寻找该群的表示，即用 $d_R times d_R$ 维矩阵
$\( T_R^a \)_I zws^J$（$I \, J = 1 \, dots.h \, d_R$）来表示，它们满足
$ \[ T_R^a \, T_R^b \] = upright(i) sqrt(2) thin f^(a b c) thin T_R^c thin \, $
其中 $d_R$ 表示该表示的维数。 到目前为止我们讨论的是
$upright("SU") \( N_c \)$ 的基本表示或定义表示，其形式为 $N_c times N_c$
的厄米 矩阵。 由于 $f^(a b c)$ 是实数，对 (1.55)
取复共轭即可看出，对于给定的表示 $T_R^a$， 总存在一个复共轭表示
$T_(macron(R))^a := - T_R^(a thin *)$。 另一个重要的表示是
$\( N_c^2 - 1 \)$ 维的伴随表示， 它由结构常数 $f^(a b c)$
自身诱导。其生成元 $\( T_A^a \)^(b c)$ 定义为
$ \( T_A^a \)^(b c) := - upright(i) sqrt(2) thin f^(a b c) thin . $
由于结构常数满足雅可比恒等式~(1.50)，它们确实给出了该代数的一种表示。
在此表示中，借助 (1.47) 中的对角 度规，矩阵指标可以自由地升降。
（我们还注意到 $T_(macron(A))^a = T_A^a$，因为 $f^(a b c)$ 是实数。） 由
(1.40) 和 (1.45) 得到的规范场的无穷小变换为
$ delta A_mu^a & = partial_mu Theta^a + sqrt(2) thin g thin f^(a b c) thin Theta^b thin A_mu^c\ & = partial_mu Theta^a + upright(i) thin g thin Theta^b \( T_A^b \)^(a c) thin A_mu^c thin . $
另一方面，夸克在 $N_c$ 维基本表示下变换
$ delta psi_i = Theta^a thin \( T_F^a \)_i zws^j thin psi_j thin . $

比较两式可以看到，规范场的变换在其齐次部分中属于伴随表示。
最后再补充一点：表示常常用其维数以粗体字母来标记，例如在 QCD
中，夸克属于 #strong[3]，反夸克属于 $bold(overline(3))$， 而胶子则属于
$upright("SU") \( 3 \)$ 的 #strong[8]。
关于规范理论中群论方面的进一步阅读，参见 \[5\]。

#exer-box("1.4")[
#strong[卡西米尔算符]

是李代数中与所有生成子都对易的元素。
#block[
#set enum(numbering: "a)", start: 1)
+ 证明二次算符 $T^a T^a$ 是 $s u \( N_c \)$ 的卡西米尔算符。

+ 由舒尔引理，不可约表示 $R$ 的卡西米尔算符必正比于单位算符，
  $ T_R^a T_R^a = C_R thin upright(bold(1))_(d_R) thin \, $ 其中 $d_R$
  是表示 $R$ 的维数，$C_R$
  称为（二次）卡西米尔不变量。证明基本表示与伴随表示的卡西米尔不变量分别为
  $ C_F = frac(N_c^2 - 1, N_c) thin \, #h(2em) quad C_A = 2 thin N_c thin . $
]

解答见第~5 章。
]
== 非阿贝尔规范理论的费曼规则
现在我们来讨论非阿贝尔规范理论的费曼规则。在纯杨--米尔斯理论中，
拉格朗日量~(1.44)具有以下显式形式：

$ cal(L)_(upright(Y M)) = med & - 1 / 2 partial_mu A_nu^a partial^mu A^(a thin nu) + 1 / 2 partial_mu A_nu^a partial^nu A^(mu thin a)\ & - g f^(a b c) A^(a thin mu) A^(b thin nu) partial_mu A_nu^c - 1 / 4 thin g^2 f^(a b e) f^(c d e) A^(a thin mu) A^(b thin nu) A_mu^c A_nu^d thin . $

原则上，式 (1.61) 的第一行给出该理论的动能项。
然而，由于定域规范对称性，在做路径积分量子化时我们需要
先固定规范，以免对物理上等价的场组态”重复计数”。
一种常用的协变规范固定函数是
$G^a = partial^mu A_mu^a$。在法捷耶夫--波波夫程序中，这是通过
添加规范固定项和鬼场项来实现的，

$  & cal(L)_(upright(G F)) = - frac(1, 2 xi) G^a G^a = - frac(1, 2 xi) \( partial^mu A_mu^a \)^2 thin \,\ & cal(L)_(upright(G h o s t)) = - macron(c)^a frac(delta G^a, delta theta^b) c^b = - macron(c)^a \( partial^mu D_mu c \)^a thin . $

其中反对易场 $c^a \( x \)$ 称为鬼场，而 $macron(c)^a \( x \)$ 称为
反鬼场。
鬼场项来源于规范固定函数的规范变换：$delta A_mu^a = \( D_mu theta \)^a$
以及
$frac(delta G^a, delta theta^b) = frac(partial^mu delta A_mu^a, delta theta^b) = delta_b^a partial^mu D_mu$。把规范固定项
$cal(L)_(upright(G F))$ 加到 (1.61)
的动能项上，就得到一个可逆的动能算符。于是完整的拉格朗日量具有如下形式
#equnnum[$ cal(L)_(upright(f u l l Q C D)) = thin upright(i) thin macron(psi)_I^i thin thin cancel(D)_i zws^j psi_(I thin j) - m_I thin macron(psi)_I^i psi_(I thin i) - macron(c)^a \( partial^mu D_mu c \)^a $]
$ - 1 / 2 partial_mu A_nu^a partial^mu A^(a thin nu) + frac(xi - 1, 2 xi) \( partial^mu A_mu^a \)^2 $
#equnnum[$ - g f^(a b c) A^(a thin mu) A^(b thin nu) partial_mu A_nu^c - 1 / 4 thin g^2 f^(a b e) f^(c d e) A^(a thin mu) A^(b thin nu) A_mu^c A_nu^d thin . $]

#gray-box[
#strong[QCD 费曼规则。] 在动量空间中，我们由此得到胶子场的传播子

$ #inlineimg("/figures/inline/ch1_intro_01.pdf") = frac(- upright(i) delta^(a b), p^2 + upright(i) 0) (eta_(mu nu) + \( xi - 1 \) frac(p_mu p_nu, p^2)) thin \, $

在方便选取规范固定参数 $xi = 1$（费曼规范）时它得以简化。$upright(i) 0$
因子给出了传播子的费曼约定。

拉格朗日量中的相互作用部分给出三胶子顶点

$ #inlineimg("/figures/inline/ch1_intro_02.pdf") = med & - g f^(a_1 a_2 a_3) #scale(x: 120%, y: 120%)[\[] \( p_2 - p_3 \)_(mu_1) eta_(mu_2 mu_3) + \( p_1 - p_2 \)_(mu_3) eta_(mu_1 mu_2)\ & #hide[$- g f^(a_1 a_2 a_3) #scale(x: 120%, y: 120%)[\[]$] + \( p_3 - p_1 \)_(mu_2) eta_(mu_3 mu_1) #scale(x: 120%, y: 120%)[\]] thin . $

这里所有动量都取为出射的，如箭头所示。
]
#gray-box[
对于四胶子顶点，我们有

$ #inlineimg("/figures/inline/ch1_intro_03.pdf") = med & - upright(i) g^2 #scale(x: 120%, y: 120%)[\[] f^(a_1 a_2 e) f^(a_3 a_4 e) \( eta_(mu_1 mu_3) eta_(mu_2 mu_4) - eta_(mu_1 mu_4) eta_(mu_2 mu_3) \)\ & #hide[$- upright(i) g^2 #scale(x: 120%, y: 120%)[\[]$] + f^(a_1 a_3 e) f^(a_4 a_2 e) \( eta_(mu_1 mu_4) eta_(mu_3 mu_2) - eta_(mu_1 mu_2) eta_(mu_3 mu_4) \)\ & #hide[$- upright(i) g^2 #scale(x: 120%, y: 120%)[\[]$] + f^(a_1 a_4 e) f^(a_2 a_3 e) \( eta_(mu_1 mu_2) eta_(mu_3 mu_4) - eta_(mu_1 mu_3) eta_(mu_2 mu_4) \) #scale(x: 120%, y: 120%)[\]] thin . $
鬼顶点具有如下形式

$ #inlineimg("/figures/inline/ch1_intro_04.pdf") = - g f^(a b c) p^mu thin . $

在 (1.54) 中如以狄拉克费米子的形式引入物质场，我们用费米子传播子

$ #inlineimg("/figures/inline/ch1_intro_05.pdf") = delta_j zws^i frac(upright(i) \( cancel(p) + m \), p^2 - m^2 + upright(i) 0) thin \, $

以及相互作用顶点来补充这些规则
$ #inlineimg("/figures/inline/ch1_intro_06.pdf") = upright(i) g gamma^mu \( T_R^a \)_j zws^i thin . $
]
== 标量 QCD
也可以将大质量标量场耦合到规范理论，这一模型称为标量 QCD。若取表示 $R$
中的复标量场 $phi.alt_i \( x \)$，则物质作用量为

$ cal(L)_(upright(s Q C D)) = \[ D_mu phi.alt \( x \) \]_i^dagger thin \[ D_mu phi.alt \( x \) \]_i - m^2 phi.alt_i^dagger phi.alt_i thin \, $

其中
$\[ D_mu phi.alt \( x \) \]_i = partial_mu phi.alt_i \( x \) - upright(i) g A_mu^a \( x \) thin \( T_R^a \)_i zws^j phi.alt_j \( x \)$。与之相应的费曼规则中，标量传播子为

$ #inlineimg("/figures/inline/ch1_intro_07.pdf") = delta_j zws^i frac(upright(i), p^2 - m^2 + upright(i) 0) thin \, $

而相互作用顶点有两个：一个是三点相互作用，
$ #inlineimg("/figures/inline/ch1_intro_08.pdf") = upright(i) g \( T_R^a \)_j zws^i \( p_2 - p_1 \)^mu thin . $
其中所有动量均为出射，且四点相互作用源于 (1.70) 中场变量的四次项，

$ #inlineimg("/figures/inline/ch1_intro_09.pdf") = upright(i) g^2 \( T_R^b \)_i zws^k thin \( T_R^a \)_k zws^j eta^(mu nu) thin . $

注意，对于伴随标量场（$R = A$）的情形，需在上述表达式中将
$\( T_A^a \)_b zws^c = - upright(i) sqrt(2) thin f^(a b c)$ 代入。

== 微扰量子引力
自然界的第二个基本理论是爱因斯坦的引力理论。这里我们想讨论它的微扰量子化。众所周知，它是一个不可重整化的理论，这就排除了它以其现有形式作为自然界基本的场论的可能性。然而，对爱因斯坦引力不可重整化性的现代观点是将其理解为一个有效量子场论，它适用于低于普朗克质量的能标，例如参见~\[6\]。在这种框架下可以计算引力子散射振幅，需要在圈展开中逐阶计入反项。如此便可提取出物理量。以这种方式，人们对牛顿势的系统的量子修正、微扰弱引力（后牛顿或后闵可夫斯基）方法下束缚与散射情形以及宇宙学情形的引力二体问题进行了研究。此外，引力子散射振幅的研究已经揭示出它与非阿贝尔规范理论中散射振幅之间许多令人惊异的联系，我们将在本章稍后讨论这些内容。

现在让我们讨论爱因斯坦理论的微扰量子化。我们假定读者熟悉经典广义相对论。引力场由度规
$g_(mu nu) \( x \)$ 给出。引力与物质的最小耦合是通过在拉格朗日量中用
$g_(mu nu) \( x \)$ 替换平坦空间的闵可夫斯基度规 $eta_(mu nu)$
而得到的。这对玻色子场完全适用，而费米子则需要特殊的处理。

#important-box([爱因斯坦--希尔伯特拉格朗日量。])[
引力的动力学由爱因斯坦--希尔伯特拉格朗日量决定

$ cal(L)_(upright("EH")) = 2 / kappa^2 sqrt(- g) thin R thin \, $
其中 $g = upright("det") \( g_(mu nu) \)$，而 $R = g^(mu nu) R_(mu nu)$
是里奇标量，它由描述时空曲率的里奇张量 $R_(mu nu)$
构造而成。引力耦合常数 $kappa$ 在四维中具有质量量纲的负一次方（在一般的
$D$ 维中有 $\[ kappa \] = \( D - 2 \) \/ 2$）。它通过
$kappa^2 = 32 pi G$ 与牛顿引力常数 $G$ 相联系。
]
里奇张量定义为

$ R_(mu nu) & = partial_mu Gamma^rho zws_(rho nu) - partial_rho Gamma^rho zws_(mu nu) + Gamma^rho zws_(mu lambda) Gamma^lambda zws_(rho nu) - Gamma^rho zws_(rho lambda) Gamma^lambda zws_(mu nu) thin \,\ Gamma^rho zws_(mu nu) & = 1 / 2 g^(rho kappa) (partial_mu g_(nu kappa) + partial_nu g_(mu kappa) - partial_kappa g_(mu nu)) thin \, $

其中 $Gamma^rho zws_(mu nu)$
是仿射联络。在微扰量子引力中我们假定存在微弱的引力场：度规是平的，小扰动在其上传播。这些扰动由
$h_(mu nu) \( x \)$ 给出。因此，我们把度规写成

$ g_(mu nu) \( x \) = eta_(mu nu) + kappa thin h_(mu nu) \( x \) thin . $

在经典理论中，引力子场 $h_(mu nu)$
描述引力波。#footnote[事实上，将要讨论的量子场论方法在其经典极限下同样可以应用于这一情形。这已被证明是一种非常高效的方法，例如参见~\[7,
8, 9\]。] 现在我们把这个度规表达式代入爱因斯坦--希尔伯特作用量，并按
$kappa$
和引力子场的幂次作幂级数展开。这是一个弱场展开。让我们把这一展开中的各个组成部分汇集起来。对于逆度规，我们有

$ g^(mu nu) \( x \) = eta^(mu nu) - kappa thin h^(mu nu) + kappa^2 h^(mu alpha) h_alpha zws^nu + cal(O) #scale(x: 120%, y: 120%)[\(] kappa^3 #scale(x: 120%, y: 120%)[\)] thin . $

从现在起，我们用平坦的闵可夫斯基度规 $eta_(mu nu)$ 来升降指标。出现在
$cal(L)_(upright("EH"))$ 中的其余各量在 $kappa$
的三次阶以内具有如下形式：

$ sqrt(- g) = med & 1 + kappa / 2 h + kappa^2 / 8 \( h^2 - 2 thin h^(alpha beta) h_(alpha beta) \) + cal(O) #scale(x: 120%, y: 120%)[\(] kappa^3 #scale(x: 120%, y: 120%)[\)] thin \,\ Gamma^rho zws_(mu nu) = med & kappa / 2 \( partial_mu h^rho zws_nu + partial_nu h^rho zws_mu - partial^rho h_(mu nu) \) - kappa^2 / 2 h^(rho sigma) \( partial_mu h_(nu sigma) + partial_nu h_(mu sigma) - partial_sigma h_(mu nu) \) + cal(O) #scale(x: 120%, y: 120%)[\(] kappa^3 #scale(x: 120%, y: 120%)[\)] thin \,\ R = med & kappa \( partial^2 h - partial^alpha partial^beta h_(alpha beta) \) - kappa^2 / 2 #scale(x: 180%, y: 180%)[\[] h^(alpha beta) \( partial^2 h_(alpha beta) + partial_alpha partial_beta h - 2 thin partial_rho partial_alpha h^rho zws_beta \) + partial_alpha h thin partial_beta h^(alpha beta)\ & - \( partial_alpha h \)^2 + 1 / 2 partial_gamma h_(alpha beta) thin partial^gamma h^(alpha beta) - partial_alpha h_(gamma beta) thin partial^beta h^(gamma alpha) + upright("全导数项") #scale(x: 180%, y: 180%)[\]] + cal(O) #scale(x: 120%, y: 120%)[\(] kappa^3 #scale(x: 120%, y: 120%)[\)] thin \, $

其中
$h := h^alpha zws_alpha$。将这些展开式代入爱因斯坦--希尔伯特拉格朗日量~(1.74)，在
$kappa$ 的领头阶上给出如下表达式

$ cal(L)_(upright("EH")) = med & partial_alpha h thin partial_beta h^(alpha beta) - partial_alpha h_(beta gamma) thin partial^beta h^(alpha gamma) - 1 / 2 \( partial_alpha h \)^2 + 1 / 2 \( partial_gamma h_(alpha beta) \)^2\ & + upright("全导数项") + cal(O) #scale(x: 120%, y: 120%)[\(] kappa \, h^3 #scale(x: 120%, y: 120%)[\)] thin . $

$h_(mu nu)$ 中的这些二次项给出了引力子的动能项。被略去的关于 $kappa$
的无穷高次幂级数则给出引力子的自相互作用。它们具有示意性的形式

$ cal(L)_(upright("EH,int")) = sum_(n = 1)^oo kappa^n [partial^2 h^(n + 2)] thin \, $

其中方括号中的项只是表示此展开中所出现的导数和场的阶数。一般来说，所有可能的张量结构都会出现。因此，微扰量子引力的费曼规则具有重数的顶点。
然而，在按 $kappa$ 的给定阶进行的计算中，只有有限多个顶点参与进来，
因为顶点的 $kappa$ 幂次随其重数增长。

引力在广义坐标变换下不变，这类变换的无穷小形式为

$ x^mu arrow.r x^mu + xi^mu \( x \) thin \, $

其中 $xi^mu \( x \)$
是任意的依赖于时空的矢量。在这些坐标变换下，引力子场的变换为#footnote[回忆我们采用单位权重的对称化
$a^(\( mu) b^(nu \)) := \( a^mu b^nu + a^nu b^mu \) \/ 2$。]

$ delta h_(mu nu) = 2 thin h_(sigma \( mu) partial_(nu \)) xi^sigma + xi^sigma partial_sigma h_(mu nu) + 2 / kappa thin partial_(\( mu) xi_(nu \)) thin . $

正如在 Yang-Mills 理论中一样，这种局域不变性要求通过 Faddeev-Popov
程序进行规范固定，以避免在对 $h_(mu nu)$ 的路径积分中”重复计数”。
由于我们的变换自由度在于任意的时空矢量 $xi^mu \( x \)$，我们需要对
$h_(mu nu)$ 的四个分量进行规范固定。一个常用且方便的选择是 de~Donder
规范（调和规范）：

$ G_mu = partial^nu h_(mu nu) - 1 / 2 partial_mu h = 0 thin \, $
that we shall also employ. 注意，这是调和坐标条件
$g^(mu nu) Gamma^rho zws_(mu nu) = 0$（在广义相对论中经常被采用）的线性化（关于
$kappa$）版本。要加到拉格朗日量中的规范固定项具有如下形式#footnote[与
(1.62) 附近的规范理论讨论相类比，这里选取合适的规范固定参数
$xi = - 1 \/ 2$。]

$ cal(L)_(upright("GF")) = G_mu G^mu = partial^nu h_(mu nu) thin partial^rho h^mu zws_rho + 1 / 4 \( partial_mu h \)^2 - partial^nu h_(mu nu) thin partial^mu h thin . $

把它加到 $cal(L)_(upright("EH"))$ 上就会消去 (1.79)
中的前两项，并给出一个形式良好、可求逆的二次项：

$ cal(L)_(upright("EH")) \|_(h^2) + cal(L)_(upright("GF")) & = - 1 / 2 h_(alpha beta) thin partial^2 h_(alpha beta) + 1 / 4 thin h thin partial^2 h\ & = - 1 / 2 h_(alpha beta) underbrace([eta^(alpha \( gamma) eta^(delta \) beta) - 1 / 2 eta^(alpha beta) eta^(gamma delta)], = thin I^(alpha beta \, gamma delta)) partial^2 h_(gamma delta) thin . $#label("EH+GF")

== 微扰量子引力的费曼规则
转到动量空间并对 (1.85) 中的微分算符
$I^(alpha beta gamma delta) partial^2$ 求逆，就得到了引力子传播子

$ #inlineimg("/figures/inline/ch1_intro_10.pdf") = frac(upright(i) thin P_(alpha beta \, gamma delta), k^2 + upright(i) 0) thin #h(2em) upright("其中") quad P_(alpha beta \, gamma delta) = eta_(alpha \( gamma) eta_(delta \) beta) - frac(1, D - 2) eta_(alpha beta) eta_(gamma delta) thin . $
人们确实可以验证
$I^(alpha beta \, gamma delta) thin P_(gamma delta \, rho kappa) = delta_(\( rho)^alpha delta_(kappa \))^beta$。由于指标数目繁多，引力子的自相互作用顶点具有相当复杂的结构。例如，我们给出三引力子顶点~\[10\]

#equnnum[$ #inlineimg("/figures/inline/ch1_intro_11.pdf") = upright(i) kappa thin upright("sym") \[ 1 / 2 P_3 \( k_1 dot.op k_2 eta_(mu nu) eta_(alpha beta) eta_(rho gamma) \) $]
#equnnum[$ - 1 / 2 P_3 \( k_1 dot.op k_2 eta_(mu alpha) eta_(nu beta) eta_(rho gamma) \) - 1 / 2 P_6 \( k_(1 nu) k_(1 beta) eta_(mu alpha) eta_(rho gamma) \) $]
#equnnum[$ + P_6 \( k_1 dot.op k_2 eta_(mu alpha) eta_(nu rho) eta_(beta gamma) \) + 2 P_3 \( k_(1 nu) k_(1 gamma) eta_(mu alpha) eta_(beta rho) \) - P_3 \( k_(1 beta) k_(2 mu) eta_(alpha nu) eta_(rho gamma) \) $]
#equnnum[$ + P_3 \( k_(1 rho) k_(2 gamma) eta_(mu nu) eta_(alpha beta) \) + P_6 \( k_(1 rho) k_(1 gamma) eta_(mu nu) eta_(alpha beta) \) + 2 P_6 \( k_(1 nu) k_(2 gamma) eta_(beta mu) eta_(alpha rho) \) $]
$ + 2 P_3 \( k_(1 nu) k_(2 mu) eta_(beta rho) eta_(gamma alpha) \) - 2 P_3 \( k_1 dot.op k_2 eta_(nu alpha) eta_(rho beta) eta_(mu gamma) \) \] thin \, $
其中 ”$upright("sym")$” 表示在指标对 $\( mu alpha \)$、$\( nu beta \)$
和 $\( rho gamma \)$ 上的对称化。符号 $P_n$
表示在与三条腿相联系的动量--指标组合
$\( k_1 mu alpha \, k_2 nu beta \, k_3 rho gamma \)$
上的对称化，其结果为 $n$ 个不同的项。例如，上式中的第一项计算为
#equnnum[$ upright("sym") 1 / 2 P_3 \( k_1 dot.op k_2 eta_(mu nu) eta_(alpha beta) eta_(rho gamma) \) = 1 / 2 \( k_1 dot.op k_2 eta_(mu \( nu) eta_(beta \) alpha) eta_(rho gamma) + k_2 dot.op k_3 eta_(nu \( rho) eta_(gamma \) beta) eta_(mu alpha) $]
$ + k_3 dot.op k_1 eta_(rho \( mu) eta_(alpha \) gamma) eta_(nu beta) \) thin . $
更高点的顶点具有示意性的结构

$ #inlineimg("/figures/inline/ch1_intro_12.pdf") tilde.op kappa^2 k^2 thin \, #h(2em) #inlineimg("/figures/inline/ch1_intro_13.pdf") tilde.op kappa^3 k^2 thin \, #h(2em) #inlineimg("/figures/inline/ch1_intro_14.pdf") tilde.op kappa^4 k^2 thin \, #h(2em) dots.h $
并且其规模相当庞大。例如，四引力子顶点由 60
个不同的项组成，其显式形式见~\[10\]。
通过法捷耶夫--波波夫（Fadeev-Popov）程序，还会引入一个鬼场部门。此时局域对称变换即为
(1.81) 中给出的广义坐标变换。 因此，引力鬼场带有矢量指标：$b^nu \( x \)$
和 $macron(b)^mu \( x \)$。鬼场对拉格朗日量的贡献具有如下形式

$ cal(L)_(upright("GH")) = - macron(b)^mu (kappa frac(delta G_mu, delta xi^nu)) b^nu thin . $

由 (1.83)
中的德唐德尔（de~Donder）规范固定函数，可以推导出鬼场部门中的微分算符

$ kappa frac(delta G_mu, delta xi^nu) = eta_(mu nu) partial^2 + kappa #scale(x: 120%, y: 120%)[\[] partial^rho h_(mu nu) partial_rho + partial^rho h_(nu rho) partial_mu + partial^rho \( partial_nu h_(mu rho) \) - partial_mu h_(nu rho) partial^rho - 1 / 2 partial_mu \( partial_nu h \) #scale(x: 120%, y: 120%)[\]] thin \, $

其中第一项给出鬼场的动能项，从而产生传播子

$ #inlineimg("/figures/inline/ch1_intro_15.pdf") = frac(upright(i) thin eta_(alpha beta), p^2 + upright(i) 0) thin . $

其余各项给出一个引力子--鬼场--反鬼场相互作用顶点，

$ #inlineimg("/figures/inline/ch1_intro_16.pdf") $
然而，鬼场在本讲义所发展的现代散射振幅方法中将不会发挥作用。因此我们无需在此详述这一复杂的顶点。

== 无粒子质量的旋量--螺旋度形式
在本节中我们将引入一种形式体系，它能够高效地刻画 $S$
矩阵中散射态的运动学数据，即散射粒子的动量与极化。旋量--螺旋度变量使得无质量粒子的这些运动学数据（动量与螺旋度）可以用一个统一的整体来表达，从而自动保证在壳条件。事实上，用这些变量表示的、涉及无质量标量、费米子、胶子、光子和引力子的散射振幅具有非常紧凑的形式。

出发点是把四动量 $p^mu$ 改写为一个双旋量
$p^(dot(alpha) alpha)$，我们可以把它表示为一个 $2 times 2$ 矩阵

$ p^mu arrow.r p^(dot(alpha) alpha) = macron(sigma)_mu^(dot(alpha) alpha) thin p^mu = mat(delim: "(", p^0 + p^3, p^1 - upright(i) p^2; p^1 + upright(i) p^2, p^0 - p^3) thin \, $

其中
$macron(sigma)_mu^(dot(alpha) alpha) = \( upright(bold(1)) \, + arrow(sigma) \)$，参见习题~1.1。该矩阵的行列式由下式给出

$ upright("det") #scale(x: 120%, y: 120%)[\(] p^(dot(alpha) alpha) #scale(x: 120%, y: 120%)[\)] = #scale(x: 120%, y: 120%)[\(] p^0 #scale(x: 120%, y: 120%)[\)]^2 - arrow(p)^2 = p^2 thin \, $

其中 $arrow(p) = \( p^1 \, p^2 \, p^3 \)$ 是空间动量矢量。如果我们把动量
$p^mu$ 放在质量壳上，即 $p^2 = m^2$，就看到行列式等于
$m^2$。因此，有质量情形与无质量情形是有区别的。在有质量情形下，厄米
$2 times 2$ 矩阵 $p^(dot(alpha) alpha)$ 的秩为
2，并且可以分解为两个相互对易的外尔旋量的外积之和，
$ p^(dot(alpha) alpha) = tilde(lambda)^(dot(alpha)) lambda^alpha + tilde(mu)^(dot(alpha)) mu^alpha thin \, $

其复共轭为 $tilde(lambda) = plus.minus lambda^(*)$ 与
$tilde(mu) = plus.minus mu^(*)$。
在无质量情形------这也是我们主要感兴趣的情形------$p^(dot(alpha) alpha)$
的行列式为零，因而矩阵 $p^(dot(alpha) alpha)$ 的秩为一。

#gray-box[
#strong[螺旋度旋量。]
在无质量情形下，于是我们可以把类光动量写成两个共轭旋量的直积：

$ p^(dot(alpha) alpha) = tilde(lambda)^(dot(alpha)) lambda^alpha thin . $

这就是与类光动量 $p^mu$ 相联系的。它们分别是属于 $\( 1 / 2 \, 0 \)$ 与
$\( 0 \, 1 / 2 \)$ 表示的、对易的（格拉斯曼偶）外尔旋量。 $p^mu$
的实性意味着 $p^(dot(alpha) alpha)$ 的厄米性，而这又意味着共轭性质
$\( lambda^alpha \)^(*) = plus.minus tilde(lambda)^(dot(alpha))$。事实上，该符号可以与能量
$p^0$ 的符号相联系。与实动量 $p^mu$ 相联系的螺旋度旋量的一个显式实现为

$ lambda^alpha = 1 / sqrt(p^0 + p^3) thin vec(p^0 + p^3, p^1 - upright(i) p^2) thin \, #h(2em) tilde(lambda)^(dot(alpha)) = 1 / sqrt(p^0 + p^3) thin vec(p^0 + p^3, p^1 + upright(i) p^2) thin . $

注意，正如上面所指出的，由于在壳条件导出的约束
$\| p^0 \| gt.eq \| p^3 \|$，$sqrt(p^0 + p^3)$ 在 $p^0$
为正（负）时确实是实数（虚数）。
]
旋量指标通过反对称的列维--奇维塔张量 $epsilon.alt_(alpha beta)$ 和
$epsilon.alt_(dot(alpha) dot(beta))$ 升降：

$ lambda_alpha := epsilon.alt_(alpha beta) lambda^beta thin \, #h(2em) tilde(lambda)_(dot(alpha)) := epsilon.alt_(dot(alpha) dot(beta)) tilde(lambda)^(dot(beta)) thin . $

在包含 $n$ 个无质量粒子的散射振幅中，我们有 $n$ 个动量
$p_i^mu$（$i = 1 \, dots.h \, n$），因而有 $n$ 对螺旋度旋量
${ lambda_i^alpha \, tilde(lambda)_i^(dot(alpha)) }$。由这些旋量我们可以构造洛伦兹不变量：

$  & chevron.l lambda_i \, lambda_j chevron.r := lambda_i^alpha thin lambda_(j thin alpha) = #hide[$+$] epsilon.alt_(alpha beta) lambda_i^alpha lambda_j^beta = - chevron.l lambda_j \, lambda_i chevron.r = chevron.l i j chevron.r thin \,\ & \[ tilde(lambda)_i \, tilde(lambda)_j \] := tilde(lambda)_(i thin dot(alpha)) thin tilde(lambda)_j^(dot(alpha)) = - epsilon.alt_(dot(alpha) dot(beta)) tilde(lambda)_i^(dot(alpha)) tilde(lambda)_j^(dot(beta)) = - \[ tilde(lambda)_j \, tilde(lambda)_i \] = \[ i j \] thin . $
注意无点旋量（西北--东南）与有点旋量（西南--东北）采用了相反的指标缩并约定。于是曼德尔施塔姆不变量
$s_(i j) = 2 thin p_i dot.op p_j$ 可以写成

$ chevron.l i j chevron.r \[ j i \] = p_i^(dot(alpha) alpha) p_(j thin alpha dot(alpha)) = epsilon.alt_(dot(alpha) dot(beta)) epsilon.alt_(alpha beta) p_i^(dot(alpha) alpha) p_j^(dot(beta) beta) = underbrace(epsilon.alt_(dot(alpha) dot(beta)) epsilon.alt_(alpha beta) macron(sigma)_mu^(dot(alpha) alpha) macron(sigma)_nu^(dot(beta) beta), 2 eta_(mu nu)) p_i^mu p_j^nu = 2 thin p_i dot.op p_j = s_(i j) thin \, $
其中我们用了
$upright(T r) (sigma^mu macron(sigma)^nu) = 2 thin eta^(mu nu)$（见练习~1.1）。

庞加莱群的表示论告诉我们，具有自旋的无质量粒子携带一个洛伦兹不变量，即螺旋度
$h$，它是粒子自旋在其运动方向上的投影。对于自旋为 $s$ 的粒子，它取值为
$h = plus.minus s$。正能解 $u \( p \)$ 与负能解 $v \( p \)$
所满足的狄拉克方程

$ \( cancel(p) - m \) u \( p \) = 0 thin \, #h(2em) \( cancel(p) + m \) v \( p \) thin \, $

在无质量极限下退化为
$cancel(p) u \( p \) = 0 = cancel(p) v \( p \)$，此时 $u \( p \)$ 与
$v \( p \)$ 可以等同起来。投影到确定的螺旋度本征态

$ u_plus.minus = 1 / 2 \( 1 plus.minus gamma_5 \) u \( p \) thin \, #h(2em) v_minus.plus = 1 / 2 \( 1 plus.minus gamma_5 \) v \( p \) thin \, $

便允许我们作出等同
$u_plus.minus \( p \) = v_minus.plus \( p \)$。于是，在壳的无质量自旋-$1 / 2$
态可以标记为
$\| lambda_i \, tilde(lambda)_i \, plus.minus 1 / 2 chevron.r$，它同时反映了动量与螺旋度。利用螺旋度旋量以及狄拉克矩阵的手征表示#footnote[注意
$\( sigma^mu \)_(alpha dot(beta)) = epsilon.alt_(alpha beta) epsilon.alt_(dot(beta) dot(alpha)) \( macron(sigma)^mu \)^(dot(alpha) beta)$。]，动量空间中的无质量狄拉克算符为

$ cancel(p) = p_mu gamma^mu = p_mu mat(delim: "(", 0, \( sigma^mu \)_(alpha dot(beta)); \( macron(sigma)^mu \)^(dot(alpha) beta), 0) = mat(delim: "(", 0, p_(alpha dot(beta)); p^(dot(alpha) beta), 0) = mat(delim: "(", 0, lambda_alpha tilde(lambda)_(dot(beta)); tilde(lambda)^(dot(alpha)) lambda^beta, 0) thin . $

于是，螺旋度旋量可以等同于无质量狄拉克方程的解，即
$ u_(+) \( p \) = v_(-) \( p \) = vec(lambda_alpha, 0) := \| lambda chevron.r thin #h(2em) u_(-) \( p \) = v_(+) \( p \) = vec(0, tilde(lambda)^(dot(alpha))) := \| tilde(lambda) \] thin \, $

由
$lambda^beta lambda_beta = 0 = tilde(lambda)_(dot(beta)) tilde(lambda)^(dot(beta))$
可知它们满足 $cancel(p) u_plus.minus \( p \) = 0$。 共轭旋量
$macron(u) = u^dagger gamma^0$ 于是取如下形式

$ macron(u)_(+) \( p \) = macron(v)_(-) \( p \) & = mat(delim: "(", lambda_alpha^(*), 0) thin mat(delim: "(", 0, upright(bold(1)); upright(bold(1)), 0) = mat(delim: "(", 0, tilde(lambda)_(dot(alpha))) := \[ tilde(lambda) \| thin \,\ macron(u)_(-) \( p \) = macron(v)_(+) \( p \) & = mat(delim: "(", 0, tilde(lambda)^(dot(alpha) thin *)) thin mat(delim: "(", 0, upright(bold(1)); upright(bold(1)), 0) = mat(delim: "(", lambda^alpha, 0) := chevron.l lambda \| thin . $

在上面我们引入了一种巧妙的 bra-ket 记号，此后我们将频繁使用它。
借助这种方式，我们可以把 (1.104) 改写为无指标的形式

$ cancel(p) = \| lambda chevron.r \[ tilde(lambda) \| + \| tilde(lambda) \] chevron.l lambda \| thin \, $

其中 $p^mu$ 是在壳的类光动量。 这使得关系
$cancel(p) \| lambda chevron.r = 0$ 和
$cancel(p) \| tilde(lambda) \] = 0$ 变得一目了然，即螺旋度旋量
$lambda_alpha$ 和 $tilde(lambda)^(dot(alpha))$ 满足无质量狄拉克方程。
如果我们考虑有质量的或离壳的动量------如 (1.96)
中那样用两个螺旋度旋量来表示------我们可以写出
$ cancel(p) = \| lambda chevron.r \[ tilde(lambda) \| + \| tilde(lambda) \] chevron.l lambda \| + \| mu chevron.r \[ tilde(mu) \| + \| tilde(mu) \] chevron.l mu \| thin . $

在记号方面，在散射振幅的语境中我们通常只在括号里写下粒子编号标签而省去
$lambda$，例如对第 $i$ 个粒子

$ \| lambda_i chevron.r = \| i chevron.r thin \, #h(2em) \| lambda_i \] = \| i \] thin \, $

或者直接在壳动量本身作为标签，例如

$ cancel(p) = \| p chevron.r \[ p \| + \| p \] chevron.l p \| thin . $

注意量 $chevron.l i \| j \]$ 和 $\[ i \| j chevron.r$
是零。于是我们推得关系

$ chevron.l i \| cancel(p) \| j chevron.r = 0 = \[ i \| cancel(p) \| j \] thin quad upright("但") quad \[ i \| cancel(p) \| j chevron.r = chevron.l j \| cancel(p) \| i \] thin \, $

利用 (1.108)，这些关系对离壳的 $p^mu$ 同样成立。在第二个关系式中剥去
$p_mu$ 便允许我们定义一个四矢量对象
$chevron.l i \| gamma^mu \| j \] = \[ j \| gamma^mu \| i chevron.r$。使用
(1.110) 的记号，我们有

$ chevron.l p \| gamma^mu \| p \] = 2 p^mu = \[ p \| gamma^mu \| p chevron.r thin . $
对于重新定义动量的情形，我们定义
$ \| - p chevron.r = upright(i) \| p chevron.r thin \, #h(2em) \| - p \] = upright(i) \| p \] thin \, $

这也与 (1.98) 一致。

我们注意到 (1.97) 中的四矢量 $p^mu$ 并未完全确定旋量--螺旋度变量
$lambda^alpha$ 和 $tilde(lambda)^(dot(alpha))$，因为重标度

$ lambda^alpha arrow.r upright(e)^(- upright(i) phi) lambda^alpha thin \, #h(2em) tilde(lambda)^(dot(alpha)) arrow.r upright(e)^(+ upright(i) phi) tilde(lambda)^(dot(alpha)) thin \, $

使 $p^(dot(alpha) alpha) = tilde(lambda)^(dot(alpha)) lambda^alpha$
保持不变，从而 $p^mu$ 也不变。
这种重标度自由度被称为：即使动量保持不变的旋转。

对于参数化 $n$ 点散射振幅的一组螺旋度旋量
${ lambda_i \, tilde(lambda)_i }$（$i = 1 \, dots.h \, n$），存在若干重要的恒等式，我们希望在此加以汇集：
#block[
#set enum(numbering: "i)", start: 1)
+ 曼德尔施塔姆不变量：$ 2 thin p_i dot.op p_j = \[ i j \] chevron.l j i chevron.r thin . $

+ 舒滕恒等式：
  $ chevron.l lambda_1 lambda_2 chevron.r lambda_3^alpha + chevron.l lambda_2 lambda_3 chevron.r lambda_1^alpha + chevron.l lambda_3 lambda_1 chevron.r lambda_2^alpha = 0 thin \, $
  对 $tilde(lambda)_i$ 也有类似的恒等式。
  该恒等式仅仅反映了一个事实：在二维空间中不存在完全反对称的三阶张量。

+ 总动量守恒
  $ sum_(i = 1)^n chevron.l a i chevron.r \[ i b \] = 0 thin \, $
  对任意的 $a$、$b$ 成立。当这 $n$ 个螺旋度旋量参数化一个满足总动量守恒
  $sum_(i = 1)^n p_i^mu = 0$ 的散射振幅的外部态时，该式成立。
  注意在我们的约定中，散射振幅中所有腿的动量都取为。

+ 法伊茨重排：
  $ \[ i \| gamma^mu \| j chevron.r thin \[ k \| gamma_mu \| l chevron.r = 2 thin \[ i k \] thin chevron.l l j chevron.r thin . $

+ 复共轭：由 (1.100) 中的定义我们有
  $ chevron.l i j chevron.r^(*) = \[ j i \] thin \, #h(2em) \[ i j \]^(*) = chevron.l j i chevron.r thin . $
]

#exer-box("1.5")[
#strong[旋量恒等式]

证明以下恒等式：

#block[
2
#block[
#set enum(numbering: "a)", start: 1)
+ $\[ i \| gamma^mu \| j chevron.r = \( tilde(lambda)_i \)_(dot(alpha)) \( macron(sigma)^mu \)^(dot(alpha) alpha) \( lambda_j \)_alpha$,

+ $chevron.l i \| gamma^mu \| j \] = lambda_i^alpha \( sigma^mu \)_(alpha dot(alpha)) tilde(lambda)_j^(dot(alpha))$,

+ $\[ i \| gamma^mu \| i chevron.r = chevron.l i \| gamma^mu \| i \]$,

+ $chevron.l i \| gamma^mu \| i \] = 2 p_i^mu$,

+ 舒滕恒等式~(1.116)，

+ 法伊茨重排~(1.118)。
]

]
解答见第~5 章。
]
#exer-box("1.6")[
#strong[旋量--螺旋度形式中的洛伦兹生成子]

#block[
#set enum(numbering: "a)", start: 1)
+ 证明标量表示中的洛伦兹生成子在动量空间具有如下形式
  $ tilde(M)^(mu nu) = upright(i) (p^mu frac(partial, partial p_nu) - p^nu frac(partial, partial p_mu)) thin . $

+ 螺旋度--旋量形式中的洛伦兹生成子构成两对对称张量 $m_(alpha beta)$ 和
  $overline(m)_(dot(alpha) dot(beta))$，它们分别来自投影
  $m_(alpha beta) = (S_(upright(L))^(mu nu))_(alpha beta) tilde(M)_(mu nu)$
  和
  $overline(m)_(dot(alpha) dot(beta)) = (S_(upright(R))^(mu nu))_(dot(alpha) dot(beta)) tilde(M)_(mu nu)$，其中
  $S_(upright(L))^(mu nu)$ 和 $S_(upright(R))^(mu nu)$ 分别是
  $\( 1 / 2 \, 0 \)$ 和 $\( 0 \, 1 / 2 \)$ 表示的 $2 times 2$
  表示矩阵。$S_L^(mu nu)$ 由式~(1.14) 给出，而
  $S_(upright(R))^(mu nu) = upright(i) (macron(sigma)^mu sigma^nu - macron(sigma)^nu sigma^mu) \/ 4$。
  请证明
  $ m_(alpha beta) = lambda_alpha frac(partial, partial lambda^beta) + lambda_beta frac(partial, partial lambda^alpha) thin \, #h(2em) overline(m)_(dot(alpha) dot(beta)) = tilde(lambda)_(dot(alpha)) frac(partial, partial tilde(lambda)^(dot(beta))) + tilde(lambda)_(dot(beta)) frac(partial, partial tilde(lambda)^(dot(alpha))) thin \, $
  其中
  $p^(dot(alpha) alpha) = tilde(lambda)^(dot(alpha)) lambda^alpha$。

+ 洛伦兹生成子作用在 $n$ 个动量
  $p_i$（$p_i^(dot(alpha) alpha) = tilde(lambda)_i^(dot(alpha)) lambda_i^alpha$）的函数上的表示，是通过对所有单动量生成子求和得到的。利用相应的洛伦兹生成子证明以下各量是洛伦兹不变量：$chevron.l i j chevron.r$、$\[ i j \]$、$s_(i j)$。
]

解答见 第~5 章。
]
== 自旋 $1 / 2$、1 和 2 的无质量粒子的极化
散射振幅中的外态由其动量和极化来参数化。 我们现在分析自旋 $1 / 2$、$1$
和 $2$
的无质量粒子的极化，以及它们如何通过螺旋度旋量来表达。我们回忆一下，标量态没有极化。

#important-box([自旋 $1 / 2$。])[
大费米子和反费米子的极化由正能的 $u \( p \)$ 和负能的 $v \( p \)$
狄拉克旋量来描述，我们看到它们在无质量情形下是相同的。具有确定螺旋度
$plus.minus 1 / 2$ 的自旋-$1 / 2$ 态由 (1.103) 的投影 $u_plus.minus$
给出，正如我们在 (1.105) 中所见，它们与 $\| lambda chevron.r$ 和
$\| tilde(lambda) \]$ 相同。 在我们的约定中所有动量都是出射的，因此
$\| lambda chevron.r$ 和 $chevron.l lambda \|$ 表示 $- 1 / 2$
螺旋度态（或出射反费米子）， 而 $\| tilde(lambda) \]$ 和
$\[ tilde(lambda) \|$ 表示 $+_() 1 / 2$ 螺旋度态（或出射费米子）。
这一观察使我们能够引入：

$ h = 1 / 2 sum_(i = 1)^n [- lambda_i^alpha frac(partial, partial lambda_i^alpha) + tilde(lambda)_i^(dot(alpha)) frac(partial, partial tilde(lambda)_i^(dot(alpha)))] thin . $

事实上 $h thin lambda_i^alpha = - 1 / 2 lambda_i^alpha$ 且
$h thin tilde(lambda)_i^(dot(alpha)) = 1 / 2 tilde(lambda)_i^(dot(alpha))$，所以
$h$ 度量螺旋度。这就是为什么我们把 $lambda$ 和 $tilde(lambda)$ 称为
。它们刻画了外散射态的，从而保证了在壳条件。
]
#important-box([自旋 $upright(bold(s = 1))$。])[
规范场可以具有螺旋度 $h = plus.minus 1$。它们的极化矢量记为
$epsilon.alt_plus.minus^mu \( p \)$，并满足如下关系

$  & epsilon.alt_plus.minus^mu \( p \)^(*) = epsilon.alt_minus.plus^mu \( p \) thin \, &  & p dot.op epsilon.alt_plus.minus \( p \) = 0 thin \,\ & epsilon.alt_(+) \( p \) dot.op epsilon.alt_(-) \( p \) = - 1 thin \, #h(2em) &  & epsilon.alt_(+) \( p \)^2 = epsilon.alt_(-) \( p \)^2 = 0 thin . $

极化矢量可以用与动量 $p$
相关联的旋量--螺旋度变量（$p^(alpha dot(alpha)) = lambda^alpha tilde(lambda)^(dot(alpha))$）表示为双旋量：

$ epsilon.alt_(+ \, i)^(alpha dot(alpha)) = - sqrt(2) thin frac(tilde(lambda)_i^(dot(alpha)) thin mu_i^alpha, chevron.l lambda_i mu_i chevron.r) thin \, #h(2em) epsilon.alt_(- \, i)^(alpha dot(alpha)) = sqrt(2) thin frac(tilde(mu)_i^(dot(alpha)) thin lambda_i^alpha, \[ tilde(lambda)_i tilde(mu)_i \]) thin . $

在此表示下可以直接验证 (1.124) 的性质。 我们还得到
$h thin epsilon.alt_(plus.minus \, i)^(alpha dot(alpha)) = plus.minus epsilon.alt_(plus.minus \, i)^(alpha dot(alpha))$，因此螺旋度的赋值是正确的。
上述表达式中出现的旋量对 $mu_i$、$tilde(mu)_i$
是任意的参考旋量，用于定义极化。它们参数化了一个类光参考动量
$r_i = mu_i tilde(mu)_i$，散射振幅中的每一条腿 $i = 1 \, dots.h \, n$
都对应这样一个参考动量。 对参考旋量的唯一要求是它们不平行于 $lambda_i$
和 $tilde(lambda)_i$：
$ mu_i eq.not c lambda_i thin \, #h(2em) tilde(mu)_i eq.not c^(*) tilde(lambda)_i thin . $

此外，由 (1.124) 可见 $epsilon.alt_(plus.minus \, i) dot.op r_i = 0$。
]
#exer-box("1.7")[
#strong[胶子极化]

#block[
#set enum(numbering: "a)", start: 1)
+ 证明 (1.123) 中的性质，连同规范选择
  $epsilon.alt_(plus.minus \, i) dot.op r_i = 0$（其中
  $r_i^2 = 0$），可导出 (1.124) 的表示。提示：将与
  $p_i^(dot(alpha) alpha)$ 和 $r_i$
  相联系的旋量所构成的基作为展开基，把极化矢量展开于其上。

+ 验证表示~(1.124) 满足极化求和规则
  $ sum_(h = plus.minus) epsilon.alt_(h \, i)^mu epsilon.alt_(h \, i)^(* nu) = - eta^(mu nu) + frac(p_i^mu r_i^nu + p_i^nu r_i^mu, p_i dot.op r_i) thin . $
]

解答见第~5 章。
]
极化矢量中参考旋量 $mu_i$ 和 $tilde(mu)_i$（以及与之相联系的参考动量
$r_i^(alpha dot(alpha)) := mu_i^alpha thin tilde(mu)_i^(dot(alpha))$）的出现，对应于对规范场实施局部规范变换的自由度。为看清这一点，我们来计算参考旋量作无穷小移动
$mu arrow.r mu + delta mu$ 所诱导的极化
$epsilon.alt_(+)^(alpha dot(alpha))$ 的无穷小变化：
#equnnum[$ delta epsilon.alt_(+)^(alpha dot(alpha)) = - sqrt(2) thin (frac(tilde(lambda)^(dot(alpha)) thin delta mu^alpha, chevron.l lambda mu chevron.r) - tilde(lambda)^(dot(alpha)) thin mu^alpha thin frac(chevron.l lambda thin delta mu chevron.r, chevron.l lambda thin mu chevron.r^2)) = - sqrt(2) thin frac(tilde(lambda)^(dot(alpha)), chevron.l lambda thin mu chevron.r^2) thin underbrace(\( delta mu^alpha thin chevron.l lambda thin mu chevron.r - mu^(dot(alpha)) thin chevron.l lambda thin delta mu chevron.r \), = lambda^alpha thin chevron.l mu thin delta mu chevron.r) $]
$ = p^(alpha dot(alpha)) thin (sqrt(2) thin frac(chevron.l delta mu mu chevron.r, chevron.l lambda thin mu chevron.r^2)) = p^(alpha dot(alpha)) thin xi \( p \, mu \, delta mu \) thin \, $
其中第二步我们用了舒滕恒等式 (1.116)。我们看到，所诱导的极化矢量
$epsilon.alt_(+)^mu$ 的变化是一个规范变换
$delta epsilon.alt^mu = p^mu xi$。由振幅的横性可知，这在移动
$mu arrow.r mu + delta mu$ 下是不变的。因此振幅只依赖于
${ lambda_i \, tilde(lambda)_i \, h_i = plus.minus 1 }$，而对外部腿，我们都可以随意地选取参考旋量
$mu_i$ 和 $tilde(mu)_i$------这正反映了该理论的局部规范不变性。

#important-box([自旋 $upright(bold(s = 2))$。])[
引力子的极化具有螺旋度 $h = plus.minus 2$，由一个对称的二阶张量
$epsilon.alt_(+ + \/ - -)^(mu nu) \( p \)$ 来描述。它是横截的

$ p_mu epsilon.alt_(+ + \/ - -)^(mu nu) \( p \) = 0 thin \, $

并且可以选取为无迹的
$eta_(mu nu) epsilon.alt_(+ + \/ - -)^(mu nu) \( p \) = 0$。一个非常方便的参数化方式是将规范场极化加倍：

$ epsilon.alt_(+ +)^(mu nu) \( p \) = epsilon.alt_(+)^mu \( p \) thin epsilon.alt_(+)^nu \( p \) thin \, #h(2em) epsilon.alt_(- -)^(mu nu) \( p \) = epsilon.alt_(-)^mu \( p \) thin epsilon.alt_(-)^nu \( p \) thin . $

这样，上述横截性和无迹性就是矢量极化 $epsilon.alt_plus.minus^mu \( p \)$
在 (1.123) 中的性质的推论。

接下来，将其转化为螺旋度旋量变量是直接的。我们现在有自旋张量

$ epsilon.alt_(+ +)^(alpha beta dot(alpha) dot(beta)) = epsilon.alt_(+)^(alpha dot(alpha)) thin epsilon.alt_(+)^(beta dot(beta)) thin \, #h(2em) quad epsilon.alt_(- -)^(alpha beta dot(alpha) dot(beta)) = epsilon.alt_(-)^(alpha dot(alpha)) thin epsilon.alt_(-)^(beta dot(beta)) thin \, $

这里使用了规范场的极化双旋量 (1.124)。
]
同样地，我们对每条腿都有参考旋量 $mu_i$ 和
$tilde(mu)_i$。振幅不依赖于这一选择，并且可以证明在移动
$mu arrow.r mu + delta mu$ 下，引力子极化按如下方式变换

$ epsilon.alt_(mu nu) arrow.r epsilon.alt'_(mu nu) = epsilon.alt_(mu nu) + 2 p_(\( mu) xi_(nu \)) thin \, $
由与 (附录 A) 中相同的论证可知。这一改变当然不会改变振幅。

== 胶子振幅的色分解
现在让我们专注于非阿贝尔规范场论以及颜色的处理。将要发展的工具将使我们能够将颜色自由度与运动学自由度分离开来。有两种这样的形式体系可以用于高效的颜色管理，我们将对它们进行讨论：基于迹的形式体系和基于结构常数的形式体系。集中于耦合了物质的
$upright("SU") \( N_c \)$ 规范理论，人们主要遇到规范群的两种表示：

- 伴随表示：胶子 $A_mu^a$ 携带伴随指标 $a - 1 \, dots.h \, N_c^2 - 1$；

- 基本表示与反基本表示：费米子和标量携带基本指标
  $i = 1 \, dots.h \, N_c$ 和 $macron(i) = 1 \, dots.h \, N_c$。

如上所述，$upright("SU") \( N_c \)$ 代数在基本表示中的生成子是
$N_c #h(-1em) times #h(-1em) N_c$ 的厄米、无迹矩阵
$\( T^a \)_i zws^j$。我们回顾 (1.48)
$ f^(a b c) = - upright(i) / sqrt(2) thin upright(T r) #scale(x: 120%, y: 120%)[\(] T^a \[ T^b \, T^c \] #scale(x: 120%, y: 120%)[\)] thin \, $
或者 $\[ T^a \, T^b \] = upright(i) sqrt(2) f^(a b c) T^c$，其中
$upright(T r) \( T^a T^b \) = delta^(a b)$。 此外，我们有 (1.51) 中的
$upright("SU") \( N_c \)$ 恒等式，
$ \( T^a \)_(i_1) zws^(j_1) thin \( T^a \)_(i_2) zws^(j_2) = delta_(i_1) zws^(j_2) thin delta_(i_2) zws^(j_1) - 1 / N_c delta_(i_1) zws^(j_1) thin delta_(i_2) zws^(j_2) thin \, $
这对于基于迹的分解非常重要。它可以被理解为由
${ upright(bold(1)) \, T^a }$
张成的厄米矩阵基的完备性关系。通过引入结构常数和生成子的图形表示
$ f^(a b c) = #inlineimg("/figures/inline/ch1_intro_17.pdf") thin \, #h(2em) \( T^a \)_(i_1) zws^(j_1) thin = thin #inlineimg("/figures/inline/ch1_intro_18.pdf") thin \, $
人们可以在图~1.1 中展示这两个关系。 此外，我们回顾 (1.50)
中结构常数的雅可比恒等式
$ f^(a b e) f^(c e g) + f^(b c e) f^(a e g) + f^(c a e) f^(b e g) = 0 thin \, $
我们将在基于结构常数的形式体系中加以利用。

#fig-box("1.1", "/figures/fig_ch1_intro_01.pdf", [#emph[方程 (1.132) 和 (1.133) 的图形表示，使用 (1.134) 表示生成元。]])

=== 迹基
考察第~1.4 节的 QCD
费曼定则可知，某一费曼图的颜色依赖关系来自其顶点。(1.65)
中的三胶子顶点带有一个结构常数 $f^(a b c)$，而 (1.66)
中的四胶子顶点则包含 两个 $f^(a b c)$。
在与物质耦合时，夸克--反夸克--胶子 顶点 (1.69) 带有一个生成子
$\( T^a \)_i zws^j$。
为了在迹基中算出某一费曼图的颜色依赖关系，我们把其中出现的所有结构常数
都代换为迹公式~(1.132)。 这就把表达式变成了生成子 $\( T^a \)_i zws^j$
的乘积，其指标有的被缩并，有的保持开放。 开放的基本指标 $\( i \, j \)$
对应于图中的外部夸克线，开放的伴随指标 $\( a \)$ 则对应于外部胶子态。
被缩并的伴随指标可以用来合并迹以及生成子的乘积，其做法是反复应用
$upright("SU") \( N_c \)$ 恒等式~(1.133)：
$ \( A thin T^a B \)_i zws^j thin \( C thin T^a D \)_k zws^l = \( A thin D \)_i zws^l thin \( C thin B \)_k zws^j - 1 / N_c \( A thin B \)_i zws^j thin \( C thin D \)_k zws^l thin \, $
其中 $A \, B \, C$ 和 $D$ 是由生成子的乘积构成的任意 $N_c times N_c$
矩阵。 通过反复迭代这一过程，我们最终得到由迹以及生成子 $T^a$
的串组成的表达式，其中只剩下对应于外部态的开放伴随指标和基本指标。
它们具有如下的一般形式
$ upright(T r) \( T^(a_1) dots.h.c T^(a_n) \) dots.h upright(T r) \( T^(b_1) dots.h.c T^(b_m) \) thin \( T^(c_1) dots.h.c T^(c_p) \)_(i_1) zws^(j_1) dots.h \( T^(d_1) dots.h.c T^(d_p) \)_(i_s) zws^(j_s) thin . $
对于纯胶子振幅还有进一步的简化：在纯杨--米尔斯理论中，$upright("SU") \( N_c \)$
与 $upright("U") \( N_c \)$ 规范群的相互作用 顶点是相同的，因为由
(1.132) 可知 $f^(0 b c) #h(-1em) = #h(-1em) 0$，其中
$T^0 = upright(bold(1)) \/ sqrt(N_c)$ 是 $upright("U") \( 1 \)$
生成子。因此，关系式~(1.136) 中负责把迹拆开的 $1 \/ N_c$
项在这里不起作用。
总之，树级胶子振幅约化为迹结构，并且可以被写成分解的形式
$ cal(A)_n^(upright("tree")) \( { a_i \, h_i \, p_i } \) = sum_(sigma in S_n \/ bb(Z)_n) thin upright(T r) \( T^(a_(sigma_1)) thin T^(a_(sigma_2)) dots.h.c T^(a_(sigma_n)) \) thin A_n^(upright("tree")) \( sigma_1 \, sigma_2 \, dots.h \, sigma_n \) thin . $

这里 $h_i$ 表示外态的螺旋度，$a_i$ 表示外态的伴随色指标， 并且我们在
$A_n^(upright("tree"))$ 的宗量中使用紧凑记号
$sigma = { p_sigma \, h_sigma }$。 后者被称为振幅或振幅，
它们携带了全部运动学信息。 此外，$S_n \/ bb(Z)_n$ 是 $n$
个元素的所有非循环置换构成的集合，它等价于 $S_(n - 1)$。因此对于一个 $n$
粒子振幅， 在迹基下我们有 $\( n - 1 \) !$ 个彼此不同的色序振幅。
例如在四点情形下我们得到

$ cal(A)_4^(upright("tree")) = med & upright(T r) \( T^(a_1) T^(a_2) T^(a_3) T^(a_4) \) thin A_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \) + upright(T r) \( T^(a_1) T^(a_3) T^(a_4) T^(a_2) \) thin A_4^(upright("tree")) \( 1 \, 3 \, 4 \, 2 \)\ & + upright(T r) \( T^(a_1) T^(a_4) T^(a_2) T^(a_3) \) thin A_4^(upright("tree")) \( 1 \, 4 \, 2 \, 3 \) + upright(T r) \( T^(a_1) T^(a_2) T^(a_4) T^(a_3) \) thin A_4^(upright("tree")) \( 1 \, 2 \, 4 \, 3 \)\ & + upright(T r) \( T^(a_1) T^(a_4) T^(a_3) T^(a_2) \) thin A_4^(upright("tree")) \( 1 \, 4 \, 3 \, 2 \) + upright(T r) \( T^(a_1) T^(a_3) T^(a_2) T^(a_4) \) thin A_4^(upright("tree")) \( 1 \, 3 \, 2 \, 4 \) thin . $

这就是前面承诺的色自由度与运动学自由度的分离。 色序振幅 $A_n$ 比完整振幅
$cal(A)_n$ 更简单， 因为它们各自都是规范不变的。这源于如下事实：在
(1.138) 中把任一极化作移动 $epsilon.alt_i arrow.r p_i$ 都会使 $cal(A)_n$
的左边变为零。而在右边，色因子构成一个线性无关的基，因此 $A_n$
的各个因子必须各自消失。此外，它们
只在循环相邻的动量趋于在壳时才出现极点，
$\( p_i + p_(i + 1) + dots.h.c + p_(i + s) \)^2 arrow.r 0$，参见
图~1.2。这一性质将在第~2 章中被加以利用。

#fig-box("1.2", "/figures/fig_ch1_intro_02.pdf", [色序费曼图中一些可能的极点。])

对于只含单一夸克线的树级胶子--夸克--反夸克振幅，有
$ cal(A)_(n \, q macron(q))^(upright("tree")) #scale(x: 180%, y: 180%)[\(] { a_i \, h_i \, p_i } \| #scale(x: 180%, y: 180%)[{] i \, q_1^(h_(q_1)) \, j \, macron(q)_2^(h_(q_2)) #scale(x: 180%, y: 180%)[}] #scale(x: 180%, y: 180%)[\)] & = sum_(sigma in S_(n - 2)) \( T^(a_(sigma_1)) thin dots.h.c T^(a_(sigma_(n - 2))) \)_i zws^j thin\ & times A_(n \, q macron(q))^(upright("tree")) #scale(x: 180%, y: 180%)[\(] sigma_1 \, dots.h \, sigma_(n - 2) \| q_1^(h_(q_1)) \, macron(q)_2^(h_(q_2)) #scale(x: 180%, y: 180%)[\)] thin . $

当夸克线数目增加到 $m > 1$
时，结构变得更加复杂，因为会出现更多的字符串以及更多的 $1 \/ N_c$
因子。这里 $m$ 条夸克线将给出 $m$ 个 $T$-矩阵字符串的乘积
$\( T^(a_1) thin T^(a_2) dots.h.c T^(a_r) \)_(i_s) zws^(j_s)$，其中伴随指标或者与外部的胶子腿缩并，或者与另一条夸克线相连接。对这些内部缩并利用
$upright("SU") \( N_c \)$ 恒等式~(1.136)，最终会得到一个由 $m$ 个开
$T$-矩阵字符串乘积构成的基，这些字符串只带有外部伴随指标。这种色分解的一般构造过程相当繁琐，此处不作讨论。详细分析可参考文献~\[11,
12, 13, 14\]。 在这种情况下，某些色因子还包含来自 (1.136)
中最后一项的显式 $1 \/ N_c$
因子。尽管如此，所有运动学依赖关系仍然可以由色序费曼图所生成的、关于外部夸克、反夸克和外部胶子的分振幅的适当线性组合构造出来。因此，分振幅是规范理论散射振幅的"原子"。

在圈级，纯胶子振幅还包含由 (1.133)
所执行的合并操作产生的多迹贡献。例如，在单圈有
$ cal(A)_n^(upright("1-loop")) \( { a_i \, h_i \, p_i } \) & = N_c thin sum_(sigma in S_n \/ bb(Z)_n) thin upright(T r) \( T^(a_(sigma_1)) thin T^(a_(sigma_2)) dots.h.c T^(a_(sigma_n)) \) thin A_(n \; 1)^(\( 1 \)) \( sigma_1 \, dots.h \, sigma_n \)\ + sum_(i = 2)^(\[ n \/ 2 \] + 1) thin sum_(sigma in S_n \/ bb(Z)_n) & upright(T r) \( T^(a_(sigma_1)) dots.h.c T^(a_(sigma_(i - 1))) \) thin upright(T r) \( T^(a_(sigma_i)) dots.h.c T^(a_(sigma_n)) \) thin A_(n \; i)^(\( 1 \)) \( sigma_1 \, dots.h \, sigma_n \) thin \, $
其中 $A_(n \; 1)^(\( 1 \))$ 称为本原（色序）振幅，而
$A_(n \; c > 1)^(\( 1 \))$ 称为高次本原振幅，$\[ n \]$ 表示 $n$
的下取整。后者可以表示为本原振幅的线性组合~\[15\]。 在大 $N_c$
极限下，单迹贡献被增强：这被称为贡献。在对计算对撞机物理观测量有意义的色求和截面中，高次本原振幅的贡献被
$1 \/ N_c^2$ 因子压低。

=== 结构常数基
<结构常数基>
纯胶子散射振幅色分解的另一种基使用结构常数 $f^(a b c)$，由 Del
Duca、Dixon 和 Maltoni（DDM）提出~\[16\]。首先，我们考虑 $n$
胶子树级振幅的色依赖关系。它可以表示为仅含三配位图（其顶点正比于
$f^(a b c)$）的求和。为了得到这种三配位表示，我们人为地把一个四配位胶子顶点\"吹\"成三配位顶点的乘积之和。具体做法是乘以
$1 = q^2 \/ q^2$，其中 $upright(i) \/ q^2$
就是\"吹出来的\"传播子。具体地，如果我们回到 (1.66)
中四胶子顶点的费曼规则，就可以把

$ f^(a b e) f^(c d e) = f^(a b e) thin frac(delta_(e f) \( p_a + p_b \)^2, \( p_a + p_b \)^2) f^(c d f) thin \, $

改写为如下形式，其中 $p_a$（$p_b$）是流入腿 $a$（$b$）的动量，另外两个
$f f$ 项的处理类似。这样得到的结构将是如图~1.3 所示的三配位树。

#fig-box("1.3", "/figures/fig_ch1_intro_03.pdf", [结构常数展开中的典型色树。])

现在我们利用结构常数的雅可比恒等式~(1.50)，

$ f^(d a e) f^(b c e) #h(2em) - #h(2em) f^(d b e) f^(a c e) #h(2em) & = #h(2em) f^(a b e) f^(c d e) thin \,\ #inlineimg("/figures/inline/ch1_intro_19.pdf") - #inlineimg("/figures/inline/ch1_intro_20.pdf") & = #inlineimg("/figures/inline/ch1_intro_21.pdf") thin \, $

以便把有分支的树逐步收缩为无分支的树，最终得到一个\"半梯子\"形式的表达式。有分支树的收缩是通过如下操作完成的
$ #inlineimg("/figures/inline/ch1_intro_22.pdf") quad = quad #inlineimg("/figures/inline/ch1_intro_23.pdf") quad - quad #inlineimg("/figures/inline/ch1_intro_24.pdf") med . $
总之，任何费曼图都可以作色约化，例如~图~1.3 中所示的图， 约化为图~1.4
所示的”半梯”结构。
这样，我们就能够把一个振幅完全约化为色空间中半梯基底下的色序振幅之和：

$ cal(A)_n^(upright("tree")) \( { a_i \, h_i \, p_i } \) #h(-1em) = #h(-1em)\ sum_(sigma in S_(n - 2)) thin f^(a_1 a_(sigma_2) e_1) & thin f^(e_1 a_(sigma_3) e_2) thin f^(e_2 a_(sigma_4) e_3) dots.h.c f^(e_(n - 3) a_(sigma_(n - 1)) a_n) A_n^(upright("tree")) \( 1 \, sigma_2 \, dots.h \, sigma_(n - 1) \, n \) thin \, $
其中现在对 ${ 2 \, 3 \, dots.h \, n - 1 }$ 这 $n - 2$ 个元素的置换
$sigma$ 求和。 半梯色基底固定了两条（任意的）腿，此处为 1 和
$n$，见图~1.4。

因此，DDM 基底由 $\( n - 2 \) !$ 个独立的分振幅组成。
这与我们在迹基底中得到的 $\( n - 1 \) !$ 个分振幅形成对照。
于是，色序振幅之间必然存在非平凡的恒等式，
使我们能够相应地约化基底。这些恒等式称为 Kleiss-Kuijf 关系
\[17\]，其形式为
$ A_n^(upright("tree")) \( 1 \, { alpha } \, n \, { beta } \) = \( - 1 \)^(n_beta) sum_(sigma in alpha union.sq #h(-1em) union.sq beta^top) A_n^(upright("tree")) \( 1 \, sigma \, n \) thin \, $
其中 $n_beta$ 表示集合 $beta$ 中元素的数目，而 $beta^top$ 是
次序反转后的集合 $beta$。两个集合的混洗（有序置换）
$alpha union.sq #h(-1em) union.sq beta^top$ 把 $alpha$ 与 $beta^top$
合并， 同时保持 $alpha$ 和 $beta^top$ 各自的内部次序不变。
下例对此加以说明：
#equnnum[$ { 12 } union.sq #h(-1em) union.sq { 34 }^top = { 1243 } + { 1423 } + { 1432 } + { 4123 } + { 4312 } + { 4132 } thin . $]
事实上，可以通过将 DDM 基改写为上文讨论过的迹基来证明 Kleiss--Kuijf
关系~(1.146)。

#fig-box("1.4", "/figures/fig_ch1_intro_04.pdf", [半梯形形式。])

结果表明，色序振幅之间还存在一个更为非平凡的恒等式，它使得色序（或部分）振幅的基可以进一步约化为
$\( n - 3 \) !$ 个独立元素。这源于 Bern--Carrasco--Johansson 关系~\[18,
19\]，将在第~2.7 章中讨论。其示意形式为
$ A_n^(upright("tree")) \( sigma_1 \, dots.h \, sigma_n \) = sum_(rho in S_(n - 3)) K_rho^(\( sigma \)) A_n^(upright("tree")) \( 1 \, 2 \, rho_3 \, dots.h \, rho_(n - 1) \, n \) thin \, $
其中系数 $K_rho^(\( sigma \))$ 依赖于外部动量。最后我们指出，DDM
基还有一个有用的推广，可以包含基本物质，我们在此不作讨论，参见 \[20,
21\]。

#gray-box[
#strong[色序费曼规则。]
人们可以写出色序费曼规则，只需从通常的费曼规则中剥离出色因子，即可生成色序（部分）振幅。这对胶子和夸克传播子（在费曼规范下工作）是平凡的：
$ #inlineimg("/figures/inline/ch1_intro_25.pdf") = - frac(upright(i), k^2 + upright(i) 0) eta_(mu nu) thin \, #h(2em) #h(2em) #inlineimg("/figures/inline/ch1_intro_26.pdf") = frac(upright(i) cancel(k), k^2 + upright(i) 0) thin . $
]
#gray-box[
为了得到色序顶点规则，只需在第 1.4 节和第 1.5 节的标准费曼规则中，将
$f^(a b c)$ 代入迹表达式 (1.132)，并连同恒等式 (1.133)
一起，就能把所有内容约化为一串生成子。随后只提取 $T^a$
的一种排列，就得到了色序顶点：
#equnnum[$ L A T E X > > > #inlineimg("/figures/inline/ch1_intro_27.pdf") = upright(i) g / sqrt(2) #scale(x: 180%, y: 180%)[\[] \( p_1 - p_2 \)^(mu_3) eta^(mu_1 mu_2) + \( p_2 - p_3 \)^(mu_1) eta^(mu_2 mu_3) + \( p_3 - p_1 \)^(mu_2) eta^(mu_3 mu_1) #scale(x: 180%, y: 180%)[\]] $]
$ #inlineimg("/figures/inline/ch1_intro_28.pdf") = upright(i) / 2 g^2 #scale(x: 180%, y: 180%)[\[] 2 eta_(mu_1 mu_3) eta_(mu_2 mu_4) - eta_(mu_1 mu_2) eta_(mu_3 mu_4) - eta_(mu_2 mu_3) eta_(mu_4 mu_1) #scale(x: 180%, y: 180%)[\]] $
#equnnum[$ #inlineimg("/figures/inline/ch1_intro_29.pdf") = upright(i) g / sqrt(2) thin gamma^mu $]
]
类似地，在标量 QCD 部分中，我们有传播子

$ #inlineimg("/figures/inline/ch1_intro_30.pdf") = frac(upright(i), p^2 - m^2 + upright(i) 0) thin \, $

以及顶点
$ #inlineimg("/figures/inline/ch1_intro_31.pdf") = upright(i) g / sqrt(2) thin \( p_2 - p_1 \)^mu thin \, #h(2em) #inlineimg("/figures/inline/ch1_intro_32.pdf") = upright(i) g^2 eta^(mu nu) thin . $

#exer-box("1.8")[
#strong[色序的费曼规则]

试由 (1.66) 的费曼规则推导式~附录 A 中色序四胶子顶点的形式。 解答参见 第~5
章。
]
#important-box([色序振幅的一般性质。])[
由于颜色自由度的因子化，分振幅即色序振幅各自都是规范不变的。除了
Kleiss-Kruif~(1.146) 关系和 Bern-Carrasco-Johansson~(1.147)
关系之外，它们还满足一些进一步的一般性质，这些性质能显著减少独立结构的数目。下面我们将其列出，用
$A \( 1 \, 2 \, dots.h \, n \)$ 表示色序振幅，其中宗量 $i$
指一个色序的胶子，而夸克（反夸克）外腿则记为 $i_q$（$i_(macron(q))$）。

- ~循环性：
  $ A \( 1 \, 2 \, dots.h \, n \) = A \( 2 \, dots.h \, n \, 1 \) thin \, $
  这由迹的循环性以及 (1.138) 的定义得出。

- ~宇称：
  $ A \( macron(1) \, macron(2) \, dots.h \, macron(n) \) = A \( 1 \, 2 \, dots.h \, n \) #scale(x: 180%, y: 180%)[\|]_(chevron.l i j chevron.r arrow.r \[ j i \] \, \[ i j \] arrow.r chevron.l j i chevron.r) thin . $
  此处粒子编号上方的横杠表示该粒子螺旋度的反转。
  注意在宇称变换下螺旋度旋量括号的翻转。

- ~电荷共轭：
  $ A \( 1_q \, 2_(macron(q)) \, 3 \, dots.h \, n \) = - A \( 1_(macron(q)) \, 2_q \, 3 \, dots.h \, n \) med \, $
  也就是说，翻转一条夸克线的螺旋度会改变振幅的符号。这源于
  上文中的色序胶子--夸克--反夸克顶点。

- ~反射：$ A \( 1 \, 2 \, dots.h \, n \) = \( - 1 \)^n thin A \( n \, n - 1 \, dots.h \, 1 \) thin . $
  该关系源于色序胶子顶点在所有腿反射下的反对称性。在存在夸克线时它同样成立，但仅在树级成立。

- ~光子或 $upright("U") \( 1 \)$ 解耦恒等式：
  $ sum_(sigma in bb(Z)_(n - 1)) A \( sigma_1 \, dots.h \, sigma_(n - 1) \, n \) = 0 thin \, $
  其中 $sigma = { sigma_1 \, dots.h \, sigma_(n - 1) }$ 是
  ${ 1 \, 2 \, dots.h \, n - 1 }$ 的循环置换。 这一强有力的恒等式由
  (1.138)
  以及如下事实得出：由于~$f^(0 b c) = 0$，含单个光子的胶子振幅为零。此处
  $0$ 是 $upright("U") \( 1 \)$ 生成子
  $T^0 = upright(bold(1)) \/ sqrt(N_c)$ 的色指标。

- ~我们重述 (1.146) 中的 Kleiss--Kuijf 关系~\[17\]，
  $ A_n^(upright("tree")) \( 1 \, { alpha } \, n \, { beta } \) = \( - 1 \)^(n_beta) sum_(sigma in alpha union.sq #h(-1em) union.sq beta^top) A_n^(upright("tree")) \( 1 \, sigma \, n \) thin \, $
  它可以通过从 DDM 基到迹基的转换导出。

- ~最后，还存在最后一组关系，它们源于引力子振幅与胶子振幅之间的双拷贝或
  Bern--Carrasco--Johansson~\[18\] 对偶：
  $ sum_(i = 2)^(n - 1) p_1 dot.op \( p_2 + dots.h + p_i \) thin A_n^(upright("tree")) \( 2 \, dots.h \, i \, 1 \, i + 1 \, dots.h \, n \) = 0 thin . $
  这一点我们将在后面的第~2.7 节中讨论，但为完整起见先在此引用。

总而言之，多重数为 $n$ 的色序胶子振幅共有 $\( n - 1 \) !$ 个独立的。
]
#exer-box("1.9")[
#strong[独立的胶子分振幅]

利用上述色序振幅之间的关系，确定四胶子与五胶子散射的独立色序振幅集合。
解答见 第~5 章。
]
== 色序振幅
现在让我们开始利用色序费曼规则和旋量--螺旋度形式，实际计算最初的几个纯胶子树级振幅。
事实上，我们将会看到，一大类胶子螺旋度振幅都为零！

=== 为零的树级振幅
这里我们只限于讨论多重数 $n > 3$
的树级振幅，因为三点胶子振幅存在一些微妙之处，将在后面讨论。 在 (1.124)
中胶子极化矢量 $epsilon.alt_(plus.minus \, i)$
的定义里，我们可以为每一条外线任意选取类光参考动量
$r_i^(dot(alpha) alpha) = mu_i^alpha thin tilde(mu)_i^(dot(alpha))$；利用这一自由度可以证明，整类螺旋度胶子振幅都为零。
利用 (1.124)，我们求得腿 $i$ 与 $j$ 的极化矢量乘积为
#equnnum[$ epsilon.alt_(+ \, i) dot.op epsilon.alt_(+ \, j) = #hide[$-$] frac(chevron.l mu_i thin mu_j chevron.r thin \[ lambda_j thin lambda_i \], chevron.l lambda_i thin mu_i chevron.r thin chevron.l lambda_j thin mu_j chevron.r) thin \, #h(2em) epsilon.alt_(+ \, i) dot.op epsilon.alt_(- \, j) = - frac(chevron.l mu_i thin lambda_j chevron.r thin \[ mu_j thin lambda_i \], chevron.l lambda_i thin mu_i chevron.r thin \[ lambda_j thin mu_j \]) thin \, $]
$ epsilon.alt_(- \, i) dot.op epsilon.alt_(- \, j) = #hide[$-$] frac(chevron.l lambda_i thin lambda_j chevron.r thin \[ mu_j thin mu_i \], \[ lambda_i thin mu_i \] thin \[ lambda_j thin mu_j \]) thin \, $
其中对腿 $i$ 的参考旋量的唯一限制是它们必须不同于该腿的出射动量，即
$mu_i eq.not lambda_i$ 且
$tilde(mu)_i eq.not tilde(lambda)_i$。显然，若我们选取腿 $i$ 与 $j$
的参考旋量完全相同，则有

$ epsilon.alt_(+ \, i) dot.op epsilon.alt_(+ \, j) = 0 = epsilon.alt_(- \, i) dot.op epsilon.alt_(- \, j) #h(2em) forall thin i \, j thin \, $
这是因为在这样的选取下
$chevron.l mu_i mu_j chevron.r = 0 = \[ mu_i mu_j \]$。
让我们看看如何利用这一点来识别出为零的树图。

$n$ 胶子树振幅必定依赖于所涉及的 $n$
个极化矢量，这些极化矢量要么彼此收缩（如
$epsilon.alt_i dot.op epsilon.alt_j$），要么与外动量收缩（如
$p_i dot.op epsilon.alt_j$）。 那么，在构成 $n$
胶子树振幅的各项中，出现的极化矢量收缩
$epsilon.alt_i dot.op epsilon.alt_j$
的最小数目是多少？为求出这个数目，我们需要考察使动量--极化收缩（即
$p_i dot.op epsilon.alt_j$）的数目取最大值的图形。这意味着要考察完全由三点顶点构成的图形。纯三点顶点的
$n$ 胶子树图由 $\( n - 2 \)$ 个顶点构成。 这一点可以从 DDM
基下的半梯形形式立即看出，参见图~1.4。 由于一个 $n$ 条腿的图包含 $n$
个不同的极化矢量，我们得出结论：任何 $n$ 胶子振幅都将由包含
$upright("至少")$ 一个极化缩并 $epsilon.alt_i dot.op epsilon.alt_j$
的项构成（因为这一最大构型正是由纯三价树图实现的）。有了这一洞见，我们现在来证明三类树级振幅为零。
#block[
#set enum(numbering: "i)", start: 1)
+ 将 $n$ 胶子树级振幅的参考动量 $r_i$ 按 (1.160) 那样统一选取，便意味着
  $ A_n^(upright("tree")) \( 1^(+) \, 2^(+) \, dots.h \, n^(+) \) = 0 thin \, $
  因为此时必然至少出现一个
  $epsilon.alt_(+ \, i) dot.op epsilon.alt_(+ \, j)$ 缩并。

+ 类似地，带有一个翻转螺旋度态的胶子树级振幅为零：
  $ A_n^(upright("tree")) \( 1^(-) \, 2^(+) \, dots.h \, n^(+) \) = 0 thin . $
  这由如下参考动量的选取得出：
  $ r_1 = r eq.not p_1 thin #h(2em) upright("与") #h(2em) r_2 = dots.h = r_n = p_1 thin \, $
  因为此时所有包含 $i \, j in { 2 \, dots.h \, n }$ 的
  $epsilon.alt_(+ \, i) dot.op epsilon.alt_(+ \, j) = 0$
  缩并的项都为零，而由上述特定选取并根据 (1.159)，有
  $epsilon.alt_(+ \, i) dot.op epsilon.alt_(- \, 1) = 0$。

+ 最后，若所有胶子具有相同的螺旋度，则 $q macron(q) g^(n - 2)$
  振幅为零：
  $ A_n^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(+) dots.h \, n^(+) \) = 0 thin . $
  由于存在夸克线，构成振幅的每一项中至少含有一个如下形式的缩并：
  $ \[ 2 \| cancel(epsilon.alt)_(+ \, i) thin \| 1 chevron.r = tilde(lambda)_(2 thin dot(alpha)) thin epsilon.alt_(+ \, i)^(dot(alpha) alpha) thin lambda_(1 thin alpha) = - sqrt(2) thin frac(\[ lambda_2 thin lambda_i \] thin chevron.l mu_i thin lambda_1 chevron.r, chevron.l lambda_i mu_i chevron.r) $
  将胶子极化的参考动量统一选取为
  $r_i = mu_i thin tilde(mu)_i = lambda_1 thin tilde(lambda)_1$（对所有
  $i in { 3 \, dots.h \, n }$），便得到
  $\[ 2 \| cancel(epsilon.alt)_(+ \, i) thin \| 1 chevron.r = 0$，从而
  (1.164) 为零。
]

由宇称性，(1.161) 与 (1.162) 为零意味着
$ A_n^(upright("tree")) \( 1^plus.minus \, 2^(-) \, dots.h \, n^(-) \) = 0 thin . $
因此，纯胶子树级振幅的第一类非平庸情形是具有两个翻转螺旋度的振幅，
$A_n^(upright("tree")) \( 1^(-) \, 2^(+) \, dots.h \, \( i - 1 \)^(+) \, i^(-) \, \( i + 1 \)^(+) \, dots.h \, n^(+) \)$，称为
（MHV）振幅。

为理解这一名称，回顾一下在我们的约定中所有动量都是出射的。例如，MHV
振幅描述这样一个过程：所有入射胶子具有某一螺旋度，而除两个出射胶子外------这是允许的最大数目------其余出射胶子具有相反的螺旋度：翻转动量必然导致螺旋度翻转。因此，螺旋度不守恒，该过程是最大螺旋度破坏的。

类似地，对于单夸克线--胶子振幅，我们有
$ A_n^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) dots.h \, n^(-) \) = 0 thin \, $
这只需对所有 $i in { 3 \, dots.h \, n }$ 取
$q_i = mu_i thin tilde(mu)_i = lambda_2 thin tilde(lambda)_2$。另外，这也可以通过对
(1.164) 作宇称变换和电荷共轭变换得到。

事实上，这些以正螺旋度为主（或以负螺旋度为主）的振幅之所以为零，可以从树级夸克--胶子振幅中隐藏的超对称性来理解，相关讨论见
\[22, 23\]。

由 3 个正螺旋度胶子和 $\( n - 3 \)$
个负螺旋度胶子组成的振幅称为（NMHV）振幅，依此类推，见图 1.5

#fig-box("1.5", "/figures/fig_ch1_intro_05.pdf", [胶子振幅的 MHV 分类：$A_(n \, m)$ 表示具有 $m$ 个正手性态的 $n$

胶子振幅。宇称作用为关于竖直轴的镜像，即

$A_(n \, m) arrow.l.r A_(n \, n - m)$。例如，NMHV $A_(5 \, 3)$ 振幅可由

MHV $A_(5 \, 2)$ 振幅的宇称镜像得到。因此，最低多重度的非平庸 NMHV

振幅是 $A_(6 \, 3)$。])

=== 三胶子树级振幅
<三胶子树级振幅>
我们现在想要确定胶子散射中的最小振幅。事实上，无质量粒子的三点振幅是非常特殊的对象。由于运动学的原因，所有曼德尔施塔姆不变量都为零，即对所有
$i \, j$ 有 $p_i dot.op p_j = 0$。这一点由动量守恒
$ p_1^mu + p_2^mu + p_3^mu = 0 thin \, $ 得出；结合对所有 $i$ 有
$p_i^2 = 0$，上式意味着
$ p_i dot.op p_j = 0 quad forall thin i \, j in { 1 \, 2 \, 3 } thin . $

因此，对于实动量，这意味着旋量括号 $chevron.l i j chevron.r$ 和
$\[ i j \]$
为零，而它们正是无质量粒子振幅的基本构件。于是不存在任何可以写下的洛伦兹不变对象，因此三粒子振幅必须为零。如果允许#emph[复动量]
$p_i in bb(C)^4$，情况则有所不同。在此情形下，螺旋度旋量 $lambda_i$ 和
$tilde(lambda)_i$ 是相互独立的，条件 $p_i dot.op p_j = 0$ 既可以通过
$\[ i j \] = 0$ 通过 $chevron.l i j chevron.r = 0$
来求解。因此，$tilde(lambda)_1^alpha prop tilde(lambda)_2^alpha prop tilde(lambda)_3^alpha$（共线的右手旋量）或
$lambda_1^alpha prop lambda_2^alpha prop lambda_3^alpha$（共线的左手旋量）均可求解约束
$p_i dot.op p_j = 0$。 这两种选择分别对应于三胶子 MHV$zws_3$ 振幅
$ A_3^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \) = upright(i) g frac(chevron.l 12 chevron.r^3, chevron.l 23 chevron.r chevron.l 31 chevron.r) thin \, #h(2em) \[ 12 \] = \[ 2 3 \] = \[ 3 1 \] = 0 thin \, $
以及对偶的 $overline(upright("MHV"))_3$ 振幅
$ A_3^(upright("tree")) \( 1^(+) \, 2^(+) \, 3^(-) \) = - upright(i) g frac(\[ 12 \]^3, \[ 23 \] \[ 31 \]) thin \, #h(2em) chevron.l 1 2 chevron.r = chevron.l 2 3 chevron.r = chevron.l 3 1 chevron.r = 0 thin \, $
二者通过宇称变换相联系，宇称变换翻转螺旋度权重并交换
$chevron.l i j chevron.r arrow.l.r \[ j i \]$。
作为旋量演算的一个有益练习，我们现在从色序的费曼规则出发来推导这些振幅。
利用 (附录 A) 中的三胶子顶点，我们得到
#equnnum[$ #h(-1em) A_3^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \) #h(-1em) = #h(-1em) upright(i) g / sqrt(2) #scale(x: 180%, y: 180%)[\[] \( p_1 - p_2 \) #h(-1em) dot.op #h(-1em) epsilon.alt_(+ \, 3) thin epsilon.alt_(- \, 1) #h(-1em) dot.op #h(-1em) epsilon.alt_(- \, 2) $]
$ + \( p_2 - p_3 \) #h(-1em) dot.op #h(-1em) epsilon.alt_(- \, 1) thin epsilon.alt_(- \, 2) #h(-1em) dot.op #h(-1em) epsilon.alt_(+ \, 3) + \( p_3 - p_1 \) #h(-1em) dot.op #h(-1em) epsilon.alt_(- \, 2) thin epsilon.alt_(+ \, 3) #h(-1em) dot.op #h(-1em) epsilon.alt_(- \, 1) #scale(x: 180%, y: 180%)[\]] \, $
其中极化矢量的缩并由 (1.159) 给出。为三个胶子选取相同的参考动量旋量
$mu_1 = mu_2 = mu_3 = mu$，我们有
$epsilon.alt_(- \, 1) dot.op epsilon.alt_(- \, 2) = 0$。然后，利用动量守恒和横向性条件
$p_i dot.op epsilon.alt_i = 0$， 我们得到
$ #h(-1em) A_3^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \) = upright(i) g sqrt(2) #scale(x: 180%, y: 180%)[\[] p_2 #h(-1em) dot.op #h(-1em) epsilon.alt_(- \, 1) thin epsilon.alt_(- \, 2) #h(-1em) dot.op #h(-1em) epsilon.alt_(+ \, 3) - p_1 #h(-1em) dot.op #h(-1em) epsilon.alt_(- \, 2) thin epsilon.alt_(+ \, 3) #h(-1em) dot.op #h(-1em) epsilon.alt_(- \, 1) #scale(x: 180%, y: 180%)[\]] thin . $
由 (1.159) 我们导出如下表达式，
$ epsilon.alt_(- \, 2) #h(-1em) dot.op #h(-1em) epsilon.alt_(+ \, 3) & = - frac(chevron.l 2 mu chevron.r \[ 3 mu \], \[ 2 mu \] chevron.l 3 mu chevron.r) thin \, #h(2em) #h(2em) thin epsilon.alt_(- \, 1) #h(-1em) dot.op #h(-1em) epsilon.alt_(+ \, 3) = - frac(chevron.l 1 mu chevron.r \[ 3 mu \], \[ 1 mu \] chevron.l 3 mu chevron.r) thin \,\ p_2 dot.op epsilon.alt_(- \, 1) & = 1 / sqrt(2) frac(chevron.l 12 chevron.r \[ 2 mu \], \[ 1 mu \]) thin \, #h(2em) quad med med thin p_1 dot.op epsilon.alt_(- \, 2) = - 1 / sqrt(2) frac(chevron.l 12 chevron.r \[ 1 mu \], \[ 2 mu \]) thin \, $
于是
$ A_3^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \) & = - upright(i) g chevron.l 12 chevron.r frac(\[ 3 mu \], chevron.l 3 mu chevron.r) (frac(chevron.l 2 mu chevron.r, \[ 1 mu \]) + frac(chevron.l 1 mu chevron.r, \[ 2 mu \]))\ & = upright(i) g chevron.l 12 chevron.r frac(\[ 3 mu \], chevron.l 3 mu chevron.r) frac(chevron.l mu \| cancel(p)_1 + cancel(p)_2 \| mu \], \[ 1 mu \] \[ 2 mu \]) = upright(i) g frac(chevron.l 12 chevron.r \[ 3 mu \]^2, \[ 1 mu \] \[ 2 mu \]) thin . $
最后，我们利用三点动量守恒来化简
$ frac(\[ 3 mu \], \[ 1 mu \]) = frac(chevron.l 23 chevron.r \[ 3 mu \], chevron.l 23 chevron.r \[ 1 mu \]) = frac(chevron.l 12 chevron.r, chevron.l 23 chevron.r) thin \, #h(2em) quad frac(\[ 3 mu \], \[ 2 mu \]) = frac(chevron.l 13 chevron.r \[ 3 mu \], chevron.l 13 chevron.r \[ 2 mu \]) = frac(chevron.l 12 chevron.r, chevron.l 31 chevron.r) thin \, $
从而得到 (1.170)
中的结果。可以重复这一计算，用于三个引力子的散射，这次使用 (1.87)
中的三引力子顶点，得到一个与
$#scale(x: 120%, y: 120%)[\[] A_3^(upright("树级")) \( 1^(-) \, 2^(-) \, 3^(+) \) #scale(x: 120%, y: 120%)[\]]^2$
成正比的结果。顶点 (1.87) 的涉及表达式没有暗示这样一个显著的平方关系！
我们将在第 2 章再次讨论这一问题。

=== 螺旋度权重
对于散射振幅，基于检查其正确的螺旋度权重，存在一个重要的一致性要求。
这由以下关系编码~\[24\]：
$ hat(h)_i thin A = - 1 / 2 (lambda_i^alpha med frac(partial, partial lambda_i^alpha) - tilde(lambda)_i^(dot(alpha)) frac(partial, partial tilde(lambda)_i^(dot(alpha)))) thin A thin = thin h_i thin A thin \, $
其中 $h_i$ 是粒子 $i$ 的螺旋度。
与洛伦兹不变性结合时，该关系可用于确定任意自旋粒子的三点振幅的函数形式。正如我们所论证的，在复化动量空间中，一个无质量三粒子振幅要么只依赖于
$chevron.l i thin j chevron.r$（且所有粒子满足
$\[ i thin j \] = 0$），要么反之。 如果我们为螺旋度赋值
$1^(- s) \, 2^(- s) \, 3^(+ s)$ 选择 MHV 情形
$\[ i thin j \] = 0$，那么利用 (1.177)，可以立即看出答案必须具有形式
$ A \( 1^(- s) \, 2^(- s) \, 3^(+ s) \) tilde.op #scale(x: 120%, y: 120%)[\[] A \( 1^(-) \, 2^(-) \, 3^(+) \) #scale(x: 120%, y: 120%)[\]]^s thin . $
事实上，对于 $s = 1$ 的胶子振幅，条件
$ hat(h)_1 A_3^(upright("MHV")) = - A_3^(upright("MHV")) thin \, quad hat(h)_2 A_3^(upright("MHV")) = - A_3^(upright("MHV")) thin \, quad hat(h)_3 A_3^(upright("MHV")) = + A_3^(upright("MHV")) thin quad $
唯一地固定振幅取形式
$A \( 1^(-) \, 2^(-) \, 3^(+) \) #h(-1em) tilde.op #h(-1em) chevron.l 1 thin 2 chevron.r^3 \/ \( chevron.l 2 thin 3 chevron.r chevron.l 3 thin 1 chevron.r \)$。
这可被视为对三点胶子和引力子振幅的独立推导------而无需引用任何拉格朗日量！

#exer-box("1.10")[
#strong[$overline(upright("MHV"))_3$ 振幅]

用色序费曼规则推导反MHV三胶子振幅~(1.171)。 求解见 第5章。
]
#example-box([示例：四胶子树级振幅])[
我们现在计算最简单的非平凡树级色序胶子振幅，即具有分裂螺旋度分布的四胶子MHV振幅
$A_4^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)$。
利用(附录 A)中的色序费曼规则，我们看到图~1.6中的三个图贡献于振幅。

#fig-box("1.6", "/figures/fig_ch1_intro_06.pdf", [贡献于四胶子分裂手征 MHV 振幅的三个颜色有序图。])

它的计算再次因胶子极化的参考动量 $r_i = mu_i thin tilde(mu)_i$
的巧妙选择而大大简化，
$ r_1 = r_2 = p_4 thin \, #h(2em) r_3 = r_4 = p_1 thin \, $
其中 $p_i$ 表示物理外动量。然后，利用~(1.159)，可以看到极化矢量乘积
$ epsilon.alt_(- \, 1) dot.op epsilon.alt_(- \, 2) = epsilon.alt_(+ \, 3) dot.op epsilon.alt_(+ \, 4) = epsilon.alt_(- \, 1) dot.op epsilon.alt_(+ \, 4) = epsilon.alt_(- \, 2) dot.op epsilon.alt_(+ \, 4) = epsilon.alt_(- \, 1) dot.op epsilon.alt_(+ \, 3) = 0 $
全部为零，而唯一非零的收缩是
$ epsilon.alt_(- \, 2) dot.op epsilon.alt_(+ \, 3) = - frac(chevron.l mu_3 thin lambda_2 chevron.r thin \[ mu_2 thin lambda_3 \], chevron.l lambda_3 thin mu_3 chevron.r thin \[ lambda_2 thin mu_2 \]) = - frac(chevron.l 12 chevron.r thin \[ 34 \], chevron.l 13 chevron.r thin \[ 24 \]) thin . $
当然，必须对所有图使用相同的参考动量选择。
该片段已经是完整的简体中文翻译，所有数学公式、LaTeX 命令、label/ref/cite
均保持不变，正文（标题、说明文字）也已全部为中文。无需进一步翻译。原文即为目标输出：

#block[
图 I：

$ \( upright("I") \) = (frac(upright(i) g, sqrt(2)))^2 thin frac(- upright(i) thin eta_(mu nu), s_12) thin & #scale(x: 180%, y: 180%)[\[] epsilon.alt_(- \, 2)^mu thin \( p_(2 q) dot.op epsilon.alt_(- \, 1) \) + epsilon.alt_(- \, 1)^mu thin \( p_(q 1) dot.op epsilon.alt_(- \, 2) \) thin #scale(x: 180%, y: 180%)[\]]\ times #scale(x: 180%, y: 180%)[\[] epsilon.alt_(+ \, 4)^nu thin & \( p_(4 \( - q \)) dot.op epsilon.alt_(+ \, 3) \) + epsilon.alt_(+ \, 3)^nu thin \( p_(\( - q \) 3) dot.op epsilon.alt_(+ \, 4) \) thin #scale(x: 180%, y: 180%)[\]] thin \, $
其中
$q = - p_1 - p_2 = p_3 + p_4$，$s_12 = \( p_1 + p_2 \)^2 = chevron.l 12 chevron.r \[ 21 \]$，且
$p_(i j) = p_i - p_j$。 由于在收缩中只有
$epsilon.alt_(- \, 2) dot.op epsilon.alt_(+ \, 3)$ 幸存，我们有
$ \( upright("I") \) & = frac(upright(i) g^2, 2 s_12) thin \( epsilon.alt_(- \, 2) dot.op epsilon.alt_(+ \, 3) \) thin \( p_2 + p_1 + p_2 \) dot.op epsilon.alt_(- \, 1) thin \( - p_3 - p_4 - p_3 \) dot.op epsilon.alt_(+ \, 4)\ & = - frac(2 upright(i) g^2, s_12) thin \( epsilon.alt_(- \, 2) dot.op epsilon.alt_(+ \, 3) \) thin \( p_2 dot.op epsilon.alt_(- \, 1) \) thin \( p_3 dot.op epsilon.alt_(+ \, 4) \)\ & = - frac(2 upright(i) g^2, s_12) thin (- frac(chevron.l 12 chevron.r thin \[ 34 \], chevron.l 13 chevron.r thin \[ 24 \]) thin) thin (1 / sqrt(2) thin frac(chevron.l 12 chevron.r thin \[ 24 \], \[ 14 \]) thin) thin (1 / sqrt(2) thin frac(chevron.l 13 chevron.r thin \[ 34 \], chevron.l 14 chevron.r) thin)\ & = upright(i) g^2 thin frac(chevron.l 12 chevron.r thin \[ 34 \]^2, \[ 12 \] thin chevron.l 14 chevron.r thin \[ 41 \]) thin \, $
其中在第二行我们使用了
$p_2 dot.op epsilon.alt_(- \, 1) = 1 / sqrt(2) thin frac(chevron.l 12 chevron.r thin \[ 2 thin mu_1 \], \[ 1 mu_1 \]) =^(mu_1 = 4) 1 / sqrt(2) thin frac(chevron.l 12 chevron.r thin \[ 24 \], \[ 14 \])$，类似地对于
$p_3 dot.op epsilon.alt_(+ \, 4)$。最后的表达式可以仅用 $lambda_i$
旋量重写为
$ - upright(i) / g^2 thin \( upright("I") \) & = frac(chevron.l 12 chevron.r thin \[ 34 \]^2, \[ 12 \] thin chevron.l 14 chevron.r thin \[ 41 \]) frac(chevron.l 43 chevron.r, chevron.l 43 chevron.r) = frac(chevron.l 12 chevron.r thin \[ 34 \], \[ 12 \] thin chevron.l 14 chevron.r) thin overbrace(\[ 34 \] thin chevron.l 43 chevron.r, chevron.l 12 chevron.r thin \[ 21 \]) / underbrace(chevron.l 43 chevron.r thin \[ 41 \], #h(-2em) - chevron.l 34 chevron.r thin \[ 41 \] = chevron.l 32 chevron.r thin \[ 21 \] #h(-2em)) = frac(- chevron.l 12 chevron.r^2, chevron.l 23 chevron.r thin chevron.l 41 chevron.r) thin underbrace(frac(\[ 34 \], \[ 21 \]), frac(chevron.l 12 chevron.r, chevron.l 43 chevron.r))\ & = frac(chevron.l 12 chevron.r^3, chevron.l 23 chevron.r thin chevron.l 34 chevron.r thin chevron.l 41 chevron.r) thin . $
这里，在第一步中使用了四点运动学关系
$s_12 = chevron.l 12 chevron.r thin \[ 21 \] = s_34 = chevron.l 34 chevron.r thin \[ 43 \]$。

]
#block[
图 II： 再次利用唯一非零的收缩是 (1.182)
中的收缩这一事实，我们得到结果为零：
$ \( upright("II") \) prop frac(- upright(i), 2 s_14) thin \( epsilon.alt_2 dot.op epsilon.alt_3 \) thin #scale(x: 180%, y: 180%)[\[] thin \( p_23 dot.op epsilon.alt_1 \) thin \( p_(1 \( - q \)) dot.op epsilon.alt_4 \) + \( p_23 dot.op epsilon.alt_4 \) thin \( p_(\( - q \) 4) dot.op epsilon.alt_1 \) thin #scale(x: 180%, y: 180%)[\]] = 0 thin . $
这里，取 $q = p_1 + p_4$，有
$p_(1 \( - q \)) dot.op epsilon.alt_4 = 2 thin p_1 dot.op epsilon.alt_4 = 0$，由我们在
(1.180) 中选择 $q_4 = p_1$，它为零。类似地，
$p_(\( - q \) 4) dot.op epsilon.alt = - 2 thin p_4 dot.op epsilon.alt_1 = 0$，因为
$q_1 = p_4$。 因此图 II 没有贡献。

]
#block[
图 III： 第三幅图也同样如此，因为
$ \( upright("III") \) prop 2 thin \( epsilon.alt_2 dot.op epsilon.alt_4 \) thin \( epsilon.alt_1 dot.op epsilon.alt_3 \) - \( epsilon.alt_2 dot.op epsilon.alt_3 \) thin \( epsilon.alt_1 dot.op epsilon.alt_4 \) - \( epsilon.alt_2 dot.op epsilon.alt_1 \) thin \( epsilon.alt_3 dot.op epsilon.alt_4 \) = 0 thin \, $
其中每一项都至少含有~(1.181) 中一个为零的收缩。

]
总之，我们为螺旋度分裂的 MHV 四点振幅得到了如下简洁的结果：
$ A_4^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = upright(i) g^2 frac(chevron.l 12 chevron.r^4, chevron.l 12 chevron.r thin chevron.l 23 chevron.r thin chevron.l 34 chevron.r thin chevron.l 41 chevron.r) thin . $
此时，利用 (1.177)
中的螺旋度生成子，检查最终结果中每条外线的螺旋度权重，也很有启发。具体而言，
#equnnum[$ hat(h)_1 thin A_4 = 1 / 2 thin \( - 4 + 2 \) thin A_4 = - A_4 thin \, quad med hat(h)_2 thin A_4 = - A_4 thin \, quad med h_3 thin A_4 = + A_4 thin \, quad med hat(h)_4 thin A_4 = + A_4 thin \, $]
由此可见一切均无误。

根据循环对称性，还需计算的独立四胶子振幅只剩一个：即具有交替螺旋度分布的
$A_4^(upright("tree")) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \)$。所有其他可能的螺旋度分布都可以通过循环对称性与该振幅或
(1.188) 中的
$A_4^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)$
联系起来。 结果表明，我们无需再进行一次费曼图计算，因为所缺的振幅可由
(1.156) 中的 $upright("U") \( 1 \)$ 解耦定理得到：
$ A_4^(upright("tree")) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \) & = - A_4^(upright("tree")) \( 1^(-) \, 2^(+) \, 4^(+) \, 3^(-) \) - A_4^(upright("tree")) \( 1^(-) \, 4^(+) \, 2^(+) \, 3^(-) \)\ & = - upright(i) g^2 (frac(chevron.l 31 chevron.r^4, chevron.l 12 chevron.r thin chevron.l 24 chevron.r thin chevron.l 43 chevron.r thin chevron.l 31 chevron.r) + frac(chevron.l 31 chevron.r^4, chevron.l 14 chevron.r thin chevron.l 42 chevron.r thin chevron.l 23 chevron.r thin chevron.l 31 chevron.r))\ & = upright(i) g^2 frac(chevron.l 31 chevron.r^4, chevron.l 12 chevron.r thin chevron.l 23 chevron.r thin chevron.l 34 chevron.r thin chevron.l 41 chevron.r) thin . $
将此结果与 (1.188) 比较，我们可以用一个简洁而精巧的公式表示所有四胶子
MHV 振幅，
$ A_4^(upright("tree")) \( dots.h i^(-) dots.h j^(-) dots.h \) = upright(i) g^2 thin frac(chevron.l i j chevron.r^4, chevron.l 12 chevron.r thin chevron.l 23 chevron.r thin chevron.l 34 chevron.r thin chevron.l 41 chevron.r) thin \, $
其中省略号代表正螺旋度胶子态。

事实上，我们将在第~2 章证明，该公式可以直接推广到 $n$ 胶子 MHV
情形，其中只需修改分母，得到
$ A_n^(upright("tree")) \( dots.h i^(-) dots.h j^(-) dots.h \) = upright(i) g^(n - 2) thin frac(chevron.l i j chevron.r^4, chevron.l 12 chevron.r thin chevron.l 23 chevron.r dots.h thin chevron.l \( n - 1 \) n chevron.r thin chevron.l n 1 chevron.r) thin \, $
即所谓的 Parke--Taylor 振幅~\[25\]。对于任意 $n$
个胶子的树级振幅，这是一个极为简洁且封闭的表达式。
我们将在下一章推导它。 由宇称性，这一结果意味着 $n$ 胶子的
$overline(upright("MHV"))$ 振幅
$ A_n^(upright("tree")) \( dots.h i^(+) dots.h j^(+) dots.h \) = \( - 1 \)^n upright(i) g^(n - 2) thin frac(\[ i j \]^4, \[ 12 \] thin \[ 23 \] dots.h thin \[ \( n - 1 \) n \] thin \[ n 1 \]) thin \, $
这与习题~1.10 在 $n = 3$ 情形下的结果一致。
]
#exer-box("1.11")[
#strong[四点夸克--胶子散射]

利用色序费曼规则，并适当选择胶子极化的参考矢量
$r_3^(alpha dot(alpha)) = mu_3^alpha thin tilde(mu)_3^(dot(alpha))$，
证明第一个非平凡的 $macron(q) q g g$ 散射振幅为
$ A_(macron(q) q g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \) = - upright(i) g^2 frac(chevron.l 13 chevron.r^3 thin chevron.l 23 chevron.r, chevron.l 12 chevron.r thin chevron.l 23 chevron.r thin chevron.l 34 chevron.r thin chevron.l 41 chevron.r) thin . $
并请确信该振幅的结果具有正确的螺旋度配置，如我们在纯胶子情形 (附录 A)
中所做的那样。 解答见 第~5~章。
]
=== 引力子树级振幅的消失
<引力子树级振幅的消失>
第~1.11.1~节中的观察，即以正号为主的度规下胶子振幅
消失，$A_n \( 1^(+) \, dots.h \, n^(+) \) = 0 = A_n \( 1^(-) \, 2^(+) \, dots.h \, n^(+) \)$，也适用于引力子情形：
$ M_n \( 1^(+ +) \, dots.h \, n^(+ +) \) = 0 = M_n \( 1^(- -) \, 2^(+ +) \, dots.h \, n^(+ +) \) thin . $
证明完全类似。回顾 (1.129) 中将引力子极化张量表示为两个自旋为 1
的极化的乘积：
$ epsilon.alt_(mu nu \, thin i)^(plus.minus plus.minus) = epsilon.alt_(mu \, thin i)^plus.minus thin epsilon.alt_(nu \, thin i)^plus.minus #h(2em) i = 1 \, dots.h \, n thin . $

同样，通过适当选择参考动量 $r_i$，我们可使 (1.194)
中两种以正号为主的螺旋度构型的所有可能
$epsilon.alt_i^(mu nu) epsilon.alt_(j \, thin mu nu)$ 缩并均为零。
#block[
#set enum(numbering: "i)", start: 1)
+ $M_n \( 1^(+ +) \, dots.h \, n^(+ +) \)$:
  这里我们一致地取所有参考动量为 $r_i = r$ $forall i$，并满足
  $r eq.not p_i$ $forall i in { 1 \, dots.h \, n }$。这意味着，所有缩并
  $ epsilon.alt_i^(mu nu thin + +) epsilon.alt_(j \, thin mu nu)^(+ +) = \( epsilon.alt_i^(+) dot.op epsilon.alt_j^(+) \)^2 = 0 $
  均由 (1.124) 而为零。

+ $M_n \( 1^(- -) \, 2^(+ +) \, dots.h \, n^(+ +) \)$: 这里我们任意选取
  $r_1 eq.not p_1$，并对其余参考动量一致地取 $r_i = p_1$
  $forall i in { 2 \, dots.h \, n }$。这蕴含
  $epsilon.alt_1^(-) dot.op epsilon.alt_i^(+) = 0$ 以及
  $epsilon.alt_i^(+) dot.op epsilon.alt_j^(+) = 0$，并且对引力子极化缩并也有类似结果，
  $ epsilon.alt_1^(- -) dot.op epsilon.alt_i^(+ +) = 0 = epsilon.alt_i^(+ +) dot.op epsilon.alt_j^(+ +) = 0 thin \, #h(2em) forall i \, j in { 2 \, dots.h \, n } thin . $
]

为了证明这些振幅为零，我们需要确保，在构成一个以正号为主的引力子树级振幅的每一项中，至少存在一个极化张量缩并
$epsilon.alt_i^(mu nu) epsilon.alt_(j \, thin mu nu)$。这一点很容易证明：正如在第~1.7
节的讨论中所见，由于
$sqrt(g) thin R tilde.op sum_n partial^2 h^n$，多引力子顶点在动量上都是二次齐次的。因此，$n$
引力子树级散射振幅分子中动量数的最大值来自纯三引力子顶点图。这些图包含
$n - 2$ 个三顶点，因此对它们进行计数，总共得到 $2 \( n - 1 \)$ 个动量和
$n$ 个引力子极化张量，每个张量都分解为两个极化矢量的乘积。考察这组
$2 \( n - 1 \)$ 个动量矢量和 $2 n$
个极化矢量的可能缩并，我们发现至少必须发生一次
$epsilon.alt_i dot.op epsilon.alt_j$
类型的缩并。由于通过适当选择参考动量可以使这些缩并为零，这证明了 (1.194)
中的引力子树级振幅为零。


#heading(level: 2, numbering: none)[参考文献]

#ref-item(1)[
P.~Ramond, "Field theory. A modern primer," Front. Phys. #strong[51]

(1981), 1--397.
]

#ref-item(2)[
S.~Weinberg, "The Quantum theory of fields. Vol. 1: Foundations,"

Cambridge University Press, 2005, ISBN 978-0-521-67053-1,

978-0-511-25204-4 doi:10.1017/CBO9781139644167.
]

#ref-item(3)[
M.~D.~Schwartz, "Quantum Field Theory and the Standard Model," Cambridge

University Press, 2014, ISBN 978-1-107-03473-0, 978-1-107-03473-0.
]

#ref-item(4)[
C.~N.~Yang and R.~L.~Mills, "Conservation of Isotopic Spin and Isotopic

Gauge Invariance," Phys. Rev. #strong[96] (1954), 191-195

doi:10.1103/PhysRev.96.191.
]

#ref-item(5)[
P.~Cvitanovic, "Group theory for Feynman diagrams in non-Abelian gauge

theories," Phys. Rev. D #strong[14] (1976), 1536-1553

doi:10.1103/PhysRevD.14.1536.
]

#ref-item(6)[
J.~F.~Donoghue, "General relativity as an effective field theory: The

leading quantum corrections," Phys. Rev. D #strong[50] (1994), 3874-3888

doi:10.1103/PhysRevD.50.3874 \[arXiv:gr-qc/9405057 \[gr-qc\]\].
]

#ref-item(7)[
W.~D.~Goldberger and I.~Z.~Rothstein, "An Effective field theory of

gravity for extended objects," Phys. Rev. D #strong[73] (2006), 104029

doi:10.1103/PhysRevD.73.104029 \[arXiv:hep-th/0409156 \[hep-th\]\].
]

#ref-item(8)[
Z.~Bern, C.~Cheung, R.~Roiban, C.~H.~Shen, M.~P.~Solon and M.~Zeng,

"Black Hole Binary Dynamics from the Double Copy and Effective Theory,"

JHEP #strong[10] (2019), 206 doi:10.1007/JHEP10(2019)206

\[arXiv:1908.01493 \[hep-th\]\].
]

#ref-item(9)[
G.~Mogull, J.~Plefka and J.~Steinhoff, "Classical black hole scattering

from a worldline quantum field theory," JHEP #strong[02] (2021), 048

doi:10.1007/JHEP02(2021)048 \[arXiv:2010.02865 \[hep-th\]\].
]

#ref-item(10)[
S.~Sannan, "Gravity as the Limit of the Type II Superstring Theory,"

Phys. Rev. D #strong[34] (1986), 1749 doi:10.1103/PhysRevD.34.1749.
]

#ref-item(11)[
M.~L.~Mangano and S.~J.~Parke, "Multiparton amplitudes in gauge

theories," Phys. Rept. #strong[200] (1991), 301-367

doi:10.1016/0370-1573(91)90091-Y \[arXiv:hep-th/0509223 \[hep-th\]\].
]

#ref-item(12)[
H.~Ita and K.~Ozeren, "Colour Decompositions of Multi-quark One-loop QCD

Amplitudes," JHEP #strong[02] (2012), 118 doi:10.1007/JHEP02(2012)118

\[arXiv:1111.4193 \[hep-ph\]\].
]

#ref-item(13)[
S.~Badger, B.~Biedermann, P.~Uwer and V.~Yundin, "Numerical evaluation

of virtual corrections to multi-jet production in massless QCD," Comput.

Phys. Commun. #strong[184] (2013), 1981-1998

doi:10.1016/j.cpc.2013.03.018 \[arXiv:1209.0100 \[hep-ph\]\].
]

#ref-item(14)[
C.~Reuschle and S.~Weinzierl, "Decomposition of one-loop QCD amplitudes

into primitive amplitudes based on shuffle relations," Phys. Rev. D

#strong[88] (2013) no.10, 105020 doi:10.1103/PhysRevD.88.105020

\[arXiv:1310.0413 \[hep-ph\]\].
]

#ref-item(15)[
Z.~Bern and D.~A.~Kosower, "Color decomposition of one loop amplitudes

in gauge theories," Nucl. Phys. B #strong[362] (1991), 389-448

doi:10.1016/0550-3213(91)90567-H.
]

#ref-item(16)[
V.~Del Duca, L.~J.~Dixon and F.~Maltoni, "New color decompositions for

gauge amplitudes at tree and loop level," Nucl. Phys. B #strong[571]

(2000), 51-70 doi:10.1016/S0550-3213(99)00809-3 \[arXiv:hep-ph/9910563

\[hep-ph\]\].
]

#ref-item(17)[
R.~Kleiss and H.~Kuijf, "Multi - Gluon Cross-sections and Five Jet

Production at Hadron Colliders," Nucl. Phys. B #strong[312] (1989),

616-644 doi:10.1016/0550-3213(89)90574-9.
]

#ref-item(18)[
Z.~Bern, J.~J.~M.~Carrasco and H.~Johansson, "New Relations for

Gauge-Theory Amplitudes," Phys. Rev. D #strong[78] (2008), 085011

doi:10.1103/PhysRevD.78.085011 \[arXiv:0805.3993 \[hep-ph\]\].
]

#ref-item(19)[
Z.~Bern, J.~J.~M.~Carrasco and H.~Johansson, "Perturbative Quantum

Gravity as a Double Copy of Gauge Theory," Phys. Rev. Lett. #strong[105]

(2010), 061602 doi:10.1103/PhysRevLett.105.061602 \[arXiv:1004.0476

\[hep-th\]\].
]

#ref-item(20)[
H.~Johansson and A.~Ochirov, "Color-Kinematics Duality for QCD

Amplitudes," JHEP #strong[01] (2016), 170 doi:10.1007/JHEP01(2016)170

\[arXiv:1507.00332 \[hep-ph\]\].
]

#ref-item(21)[
T.~Melia, "Proof of a new colour decomposition for QCD amplitudes," JHEP

#strong[12] (2015), 107 doi:10.1007/JHEP12(2015)107 \[arXiv:1509.03297

\[hep-ph\]\].
]

#ref-item(22)[
L.~J.~Dixon, "Calculating scattering amplitudes efficiently,"

\[arXiv:hep-ph/9601359 \[hep-ph\]\].
]

#ref-item(23)[
J.~M.~Henn and J.~C.~Plefka, "Scattering Amplitudes in Gauge Theories,"

Lect. Notes Phys. #strong[883] (2014), pp.1-195 Springer, 2014, ISBN

978-3-642-54021-9 doi:10.1007/978-3-642-54022-6.
]

#ref-item(24)[
E.~Witten, "Perturbative gauge theory as a string theory in twistor

space," Commun. Math. Phys. #strong[252] (2004), 189-258

doi:10.1007/s00220-004-1187-3 \[arXiv:hep-th/0312171 \[hep-th\]\].
]

#ref-item(25)[
S.~J.~Parke and T.~R.~Taylor, "An Amplitude for $n$ Gluon Scattering,"

Phys. Rev. Lett. #strong[56] (1986), 2459

doi:10.1103/PhysRevLett.56.2459.
]
