#import "../style.typ": *

#chapter(3)[水文—力学耦合]

#block(width: 100%, above: 0.4em, below: 0.9em, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  set text(size: 9.7pt, fill: luma(45))
  [#text(weight: "bold")[摘要]　我们总结把岩石变形与流体流动耦合起来的基本原理。涵盖的主题包括线性孔隙弹性、固结、液化、岩石摩擦以及摩擦失稳。这些过程共同构成了理解水与地震如何相互影响的起点。
  ]
})

#heading(level: 2)[引言]

地壳中水文地质过程与力学过程之间的联系，即水文—力学耦合，是任何定量分析水与地震相互作用的基础。它包含从孔隙弹性变形到初始固体骨架流化的一系列过程。这里我们讨论这一广阔领域中与本书主题密切相关的三个主要组成部分：孔隙弹性线性理论、非线性变形（包括固结与液化），以及摩擦与速率—状态模型。

在小变形条件下，岩石和沉积物对外加力的响应是线性弹性的，应力与应变通过胡克定律相联系。分析多孔介质的弹性变形及其对多孔流动的影响、以及流动对变形的反作用，是孔隙弹性学的研究范畴。本章首先介绍孔隙弹性学，并给出解释许多重要水文地质过程所必需的方程，例如地下水对潮汐力和气压荷载的响应（第 5 章）。在较大变形下，应力与应变关系变为非线性，变形变得不可逆。常见的水文地质例子包括固结与液化（第 8 章）。本章的第三个主题是岩石摩擦，它与地震尤其是诱发地震的机制密切相关（第 4 章）。

#heading(level: 2)[线性孔隙弹性与地下水流动]

岩石变形会改变孔隙空间的体积，除非流体有足够时间逸出，否则这又会导致孔隙流体压力变化。因此，地下流体压力与应变一般是“耦合”的。正因如此，承压含水层中的水位有时可以用作应变仪。这种耦合的一个例子是井中水位对固体潮所引起应变的周期性波动。

与此同时，改变地下流体压力会使岩石变形。所以，同震体应变与同震水位变化之间的因果关系可能变得复杂。线性孔隙弹性理论常被用来解释岩石变形与孔隙压力变化之间的相互作用。

线性孔隙弹性研究岩石骨架小变形与岩石内流体流动之间的耦合，因而处于本书讨论的核心。若干优秀教材（例如 Wang 2000; Cheng 2016）对该主题有更详细的阐述。本节建立的方程总结了 Wang（2000）第 1–4 章的概念。Roeloffs（1996）给出了更简要、更应用化的介绍。

我们首先给出一些例子和评述，以说明孔隙弹性模型的应用，并展示一些可以理解的有趣现象。图 3.1 显示了孟加拉国南部近海一口井的水位对海洋潮汐荷载的响应（Burgess et al. 2017）。水位的振荡（图 3.1b 中的彩色曲线）与海洋潮汐（图 3.1b 中的灰色曲线）并不同步，而是滞后于后者，且不同深度的振幅不同。这些振幅差异反映了孟加拉含水层系统随深度变化的孔隙弹性性质（Burgess et al. 2017）。

图 3.2 显示了南加利福尼亚一个板块边界观测台钻孔中测得的水位与体应变对固体潮的响应，同时还显示了水位对 2010 年墨西哥 Mw7.2 级埃尔马约尔—库卡帕（El Mayor-Cucapah）地震的响应（Wang and Barbour 2017）。地震前，水位与体应变以预期的符号相反的振荡响应固体潮（膨胀为正）。地震期间，体应变突然减小，而孔隙压力立即升高。也就是说，同震孔隙压力升高是由同震体收缩引起的。这类变化是含水层对荷载的不排水响应特征，即加载期间没有孔隙水流动的响应。这些响应由孔隙弹性斯肯普顿系数 $B equiv -((partial P)/(partial sigma))_f$ 决定，其中 $P$ 是孔隙压力，$sigma$ 是施加的体应力，下标 $f$ 表示过程在含水率 $f$ 恒定时发生。该关系可改写为 $p = -B sigma = -B K_u epsilon$，其中 $K_u$ 是不排水体积模量，$epsilon$ 是体应变变化。根据由水位与体应变潮汐响应的震前振幅估算的 $B K_u$，Wang 和 Barbour（2017）把同震水位变化换算为同震体应变变化 $-61 times 10^(-9)$，与测得的同震体应变 $-85 times 10^(-9)$ 相近（图 3.2）。

#fig("3.1", [孟加拉国南部加布拉（Gabura）一口井的水位（图 a），显示滨海含水层对局地海洋潮汐荷载的水头响应；图 b 中灰色曲线为 2013 年 6 月 20 日至 30 日在吉大港（Chittagong）记录的潮汐。图 b 中的彩色曲线对应地表以下不同深度（m）的滤水管段。注意相位与振幅的差异，反映了不同的水文地质性质。修改自 Burgess 等（2017）。], [#figph("3.1")], width: 100%)
#fig("3.2", [南加利福尼亚板块边界观测台 B084 钻孔中的孔隙压力与体应变，记录于 2010 年墨西哥 Mw7.2 级埃尔马约尔—库卡帕地震前后。负应变表示收缩。引自 Wang 和 Barbour（2017）。], [#figph("3.2")])
#fig("3.3", [中国东北阜新井的水位（蓝色，下方曲线）与体应变（黑色，上方曲线），记录于 2011 年日本 Mw9.1 级东北地震前后。修改自 Zhang 等（2019）。], [#figph("3.3")])

另一方面，如果压力响应伴随孔隙水的流动发生，则该过程不再是不排水的。图 3.3 显示了 2011 年日本 Mw9.1 级东北地震期间中国西北阜新井同震水位升高（下方曲线）与同震体应变升高的情形（Zhang et al. 2019）。同震水位升高与同震体应变升高同时出现，表明后者是由同震孔隙压力升高引起的，而同震孔隙压力升高只能由同震流动引起。这两个水位对地震响应的例子说明，同震体应变变化与同震水位变化之间的因果关系可能因井附近边界条件不同而变得复杂。因此，解释同震水位变化需要仔细分析与检验。

#heading(level: 3)[各向同性应力的本构关系：Biot（1941）]

考虑一块饱和且等温的岩石。取应力 $sigma$（拉伸为正）与孔隙压力 $p$ 为自变量；岩石的应变 $epsilon$ 与流体含量增量 $f$ 可表示为

#eqn[(3.1)][$ epsilon = epsilon(sigma, p) $]
#eqn[(3.2)][$ f = f(sigma, p) $]

首先考虑各向同性应变的情形，此时 $epsilon = d V \/ V$，$V$ 为体积。由 $sigma$ 与 $p$ 变化引起的 $epsilon$ 与 $f$ 变化于是为

#eqn[(3.3)][$ d epsilon = ((partial epsilon)/(partial sigma))_p d sigma + ((partial epsilon)/(partial p))_sigma d p $]
#eqn[(3.4)][$ d f = ((partial f)/(partial sigma))_p d sigma + ((partial f)/(partial p))_sigma d p $]

Biot（1941）定义了四个参数 $K$、$R$、$H$ 和 $H_1$，使得

#eqn[(3.5)][$ d epsilon = frac(1, K) d sigma + frac(1, H) d p $]
#eqn[(3.6)][$ d f = frac(1, H_1) d sigma + frac(1, R) d p $]

因而

#eqn[(3.7)][$ frac(1, K) = ((partial epsilon)/(partial sigma))_p, quad frac(1, H) = ((partial epsilon)/(partial p))_sigma, quad frac(1, H_1) = ((partial f)/(partial sigma))_p, quad frac(1, R) = ((partial f)/(partial p))_sigma $]

$1\/K$ 是压缩系数，$K$ 是体积模量。Biot（1941）进一步假设存在一个势密度函数

#eqn[(3.8)][$ U = frac(1, 2)(sigma epsilon + p f) $]

因为 $sigma$ 与 $p$ 是自变量，$partial U \/ partial sigma = epsilon \/ 2$，$partial U \/ partial p = f \/ 2$；因此 $partial^2 U \/ (partial p partial sigma) = partial^2 U \/ (partial sigma partial p)$，且

#eqn[(3.9)][$ ((partial epsilon)/(partial p))_sigma = ((partial f)/(partial sigma))_p $]

从而

#eqn[(3.10)][$ H = H_1 $]

#heading(level: 3)[有效应力]

由式（3.5）我们有

#eqn[(3.11)][$ d epsilon = frac(1, K)(d sigma + frac(K, H) d p) = frac(1, K)(d sigma + alpha d p) = frac(1, K) d(sigma + alpha p) = frac(1, K) d sigma' $]

其中 $alpha$ 是 Biot–Willis 系数（3.2.3 节），$sigma' = sigma + alpha p$ 是有效应力，由 Terzaghi（1925）首次提出。有效应力概念已被应用于许多孔隙压力与变形相互作用的地质问题。例如，图 3.4 显示了在受控围压与孔隙压力条件下对韦伯砂岩体应变的实验室测量（Nur and Byerlee 1971），说明了如何用有效应力关系解释岩石在围压与孔隙压力作用下的体积变形。

#fig("3.4", [围压作用下韦伯砂岩的体应变。a 应变与围压 $P_c$ 的关系。实心圆表示孔隙压力升高时的数据，空心圆表示 $P = 0$ 的干燥样品数据。b 应变与 $P_c - P$ 的关系，其中 $P$ 为孔隙压力。c 应变与有效压力 $P_c - alpha P$ 的关系。这里所有数据都与干燥样品数据重合，表明有效压力产生的应变变化与 $P = 0$ 时的围压相同。引自 Nur 和 Byerlee（1971）。], [#figph("3.4")])

#heading(level: 3)[相关孔隙弹性常数]

更常用的孔隙弹性常数，例如斯肯普顿系数 $B$ 和 Biot–Willis 系数 $alpha$，可以用 $K$、$H$ 和 $R$ 表示。斯肯普顿系数定义为

#eqn[(3.12)][$ B = -((partial p)/(partial sigma))_f = R/H $]

这里使用了式（3.7）。Biot–Willis 系数定义为

#eqn[(3.13)][$ alpha = K/H $]

上一章定义了单位储水系数 $S_s$。恒定应力下的单位储水系数为

#eqn[(3.14)][$ S_sigma = ((partial f)/(partial p))_sigma = 1/R $]

恒定应变下的单位储水系数 $S_epsilon = ((partial f)/(partial p))_epsilon$ 可通过从式（3.5）和（3.6）中消去 $d sigma$ 导出：

#eqn[(3.15)][$ d f = frac(K, H) d epsilon + (frac(1, R) - frac(K, H^2)) d p $]

因而

#eqn[(3.16)][$ S_epsilon = ((partial f)/(partial p))_epsilon = S_sigma - frac(K, H^2) $]

并由式（3.13）、（3.15）和（3.16）得到

#eqn[(3.17)][$ d f = alpha d epsilon + S_epsilon d p $]

利用 $B$ 和 $alpha$ 的定义，式（3.5）与（3.6）可改写为

#eqn[(3.18)][$ d epsilon = frac(1, K) d sigma + frac(alpha, K) d p $]
#eqn[(3.19)][$ d f = frac(alpha, K) d sigma + frac(alpha, K B) d p $]

式（3.18）有时称为 Biot 关系。式（3.18）和（3.19）可以重新整理为应力和压力：

#eqn[(3.20)][$ d sigma = K(1 - alpha B) d epsilon - frac(K(1 - alpha B), B) d f $]
#eqn[(3.21)][$ d p = -frac(K B, 1 - alpha B) d epsilon + frac(K B, alpha(1 - alpha B)) d f $]

我们可以定义 $f = 0$ 时的 $K_u = d sigma \/ d epsilon$，从而把 $K_u$ 认定为不排水体积模量（没有流体流入或流出时的体积模量）：

#eqn[(3.22)][$ K_u = frac(K, 1 - alpha B) $]

此外，由式（3.12）、（3.13）和（3.14）得

#eqn[(3.23)][$ S_sigma = frac(alpha, K B) $]

我们可以用 $K_u$ 改写式（3.20）和（3.21）：

#eqn[(3.24)][$ d sigma = K_u d epsilon - K_u B d f $]
#eqn[(3.25)][$ d p = -K_u B d epsilon + frac(K_u B, alpha) d f $]

最后一个关系式（3.25）是把水井用作应变仪的基础。若孔隙压力引起井中水柱高度变化 $d h = d p \/ (rho_w g)$，且这是对体应变 $d epsilon$ 的不排水响应，则体应变变化与水深变化之间的关系为

#eqn[(3.26)][$ d h = frac(1, rho_w g) d p|_(f=0) = -frac(1, rho_w g) K_u B d sigma|_(f=0) = -frac(K_u B, rho_w g) d epsilon $]

如前所述，这一不排水假设的有效性取决于加载速率与地层渗透率的相对大小。

由式（3.25）我们得到

#eqn[(3.27)][$ d f = alpha d epsilon + frac(alpha, K_u B) d p $]

这给出了 $alpha$ 的物理解释：

#eqn[(3.28)][$ alpha = ((d f)/(d epsilon))_(d p = 0) $]

即 $alpha$ 是在恒定压力下流体含量增量与体应变之比。由式（3.27）还可以得到约束比储水系数的表达式

#eqn[(3.29)][$ S_epsilon = ((d f)/(d p))_(epsilon = 0) = frac(alpha, K_u B) $]

以及

#eqn[(3.30)][$ frac(S_sigma, S_epsilon) = frac(K_u, K) = frac(1, 1 - alpha B) $]

由式（3.24）我们得到

#eqn[(3.31)][$ d epsilon = frac(d sigma, K_u) + B d f $]

可见体应变 $epsilon$ 由两部分组成：不排水条件下的弹性分量，以及流体转移产生的第二个分量。式（3.31）给出了斯肯普顿系数的另一种物理解释：

#eqn[(3.32)][$ B = ((d epsilon)/(d f))_(d sigma = 0) $]

即在恒定应力下体应变增量与流体含量之比。

式（3.28）和（3.32）表明，Biot–Willis 系数 $alpha$ 与斯肯普顿系数 $B$ 密切相关。这些系数常用于研究不同的水文地质响应，如下面的例子所示。由于大多数井并不具备同时测量孔隙压力与应变所需的条件，体应变与由水位变化估算的体应变之间很少有直接比较。在一些设备特别完善的井中，例如某些板块边界观测台（PBO）钻孔（例如 Barbour 2015），孔隙压力测量与应变测量布置在同一位置，从而可以全面表征对潮汐、气压和远震波的响应（Barbour et al. 2019）。

#heading(level: 3)[各向异性应力的本构关系：Biot（1955）]

现在的变量是孔隙压力 $p$、应力 $sigma_(i j)$、应变 $epsilon_(i j)$ 以及流体含量增量 $d f$。平均应力为 $sigma = 1/3 (sigma_(x x) + sigma_(y y) + sigma_(z z)) = 1/3 (sigma_1 + sigma_2 + sigma_3)$，体应变为 $epsilon = epsilon_(11) + epsilon_(22) + epsilon_(33)$。在主坐标中，本构关系为

#eqn[(3.33)][$ d epsilon_1 = frac(1, E) d sigma_1 - frac(nu, E) d sigma_2 - frac(nu, E) d sigma_3 + frac(1, 3H) d p $]
#eqn[(3.34)][$ d epsilon_2 = -frac(nu, E) d sigma_1 + frac(1, E) d sigma_2 - frac(nu, E) d sigma_3 + frac(1, 3H) d p $]
#eqn[(3.35)][$ d epsilon_3 = -frac(nu, E) d sigma_1 - frac(nu, E) d sigma_2 + frac(1, E) d sigma_3 + frac(1, 3H) d p $]
#eqn[(3.36)][$ d f = frac(1, H) d sigma + frac(1, R) d p quad ("其中" sigma = 1/3 (sigma_1 + sigma_2 + sigma_3)) $]

弹性常数 $E$（杨氏模量）和 $nu$（泊松比）定义于排水条件（$d p = 0$）。

在一般坐标中，存在剪应变与剪应力；由于应力张量与应变张量是对称的，共有七个方程：

#eqn[(3.37)][$ d epsilon_(x x) = frac(1, E) d sigma_(x x) - frac(nu, E) d sigma_(y y) - frac(nu, E) d sigma_(z z) + frac(d p, 3H) $]
#eqn[(3.38)][$ d epsilon_(y y) = -frac(nu, E) d sigma_(x x) + frac(1, E) d sigma_(y y) - frac(nu, E) d sigma_(z z) + frac(d p, 3H) $]
#eqn[(3.39)][$ d epsilon_(z z) = -frac(nu, E) d sigma_(x x) - frac(nu, E) d sigma_(y y) + frac(1, E) d sigma_(z z) + frac(d p, 3H) $]
#eqn[(3.40)][$ d epsilon_(x y) = frac(1, 2G) d sigma_(x y) $]
#eqn[(3.41)][$ d epsilon_(y z) = frac(1, 2G) d sigma_(y z) $]
#eqn[(3.42)][$ d epsilon_(x z) = frac(1, 2G) d sigma_(x z) $]
#eqn[(3.43)][$ d f = frac(1, H) d sigma + frac(1, R) d p $]

其中 $G$ 是剪切模量，与 $E$ 和 $nu$ 的关系为 $G = E \/ (2(1 + nu))$。

这些方程中的前六个可以写成标准指标记号：

#eqn[(3.44)][$ epsilon_(i j) = frac(1, 2G) (sigma_(i j) - frac(nu, 1 + nu) sigma_(k k) delta_(i j)) + frac(p, 3H) delta_(i j) $]

其中 $sigma_(k k) = 1/3 (sigma_(x x) + sigma_(y y) + sigma_(z z))$，并且省略了记号 $d$，使变量现在表示该变量的变化。利用 $alpha = K\/H$ 和 $K = (2(1 + nu))/(3(1 - 2nu)) G$ 把最后一项并入括号内，式（3.44）变为

#eqn[(3.45)][$ epsilon_(i j) = frac(1, 2G) (sigma_(i j) - frac(nu, 1 + nu) sigma_(k k) delta_(i j) + frac(1 - 2nu, 1 + nu) alpha p delta_(i j)) $]

如式（3.11）所定义，有效应力为 $sigma'_(i j) = sigma_(i j) + alpha p delta_(i j)$，于是

#eqn[(3.46)][$ epsilon_(i j) = frac(1, 2G) (sigma'_(i j) - frac(nu, 1 + nu) sigma'_(k k) delta_(i j)) $]

式（3.44）可以整理为等价而有用的形式：

#eqn[(3.47)][$ sigma_(i j) = 2G (epsilon_(i j) + frac(nu, 1 - 2nu) epsilon_(k k) delta_(i j)) - alpha p delta_(i j) $]
#eqn[(3.48)][$ epsilon_(i j) = frac(1, 2G) (sigma_(i j) - frac(nu_u, 1 + nu_u) sigma_(k k) delta_(i j)) + frac(B, 3) f delta_(i j) $]

其中 $nu_u$ 是不排水泊松比，与 $nu$ 的关系为

#eqn[(3.49)][$ nu_u = frac(3nu + alpha B(1 - 2nu), 3 - alpha B(1 - 2nu)) $]

#heading(level: 3)[孔隙弹性常数]

有许多孔隙弹性常数取决于对代表性单元体（REV）施加的不同约束。

*压缩系数*　多孔岩石的压缩系数有几种量度，取决于对 REV 的约束。沿用 Wang（2000）的做法，我们用一个思想实验来帮助定义不同的压缩系数量度。在思想实验中，岩石受到围压 $p_c$ 和独立控制的孔隙压力 $p$。我们定义差压 $p_d = p_c - p$，并以 $p_d$ 和 $p$ 作为自变量。

若样品不包套，则 $p_c = p$，因而 $p_d = 0$；可以定义两个体积模量：

#eqn[(3.50)][$ frac(1, K'_s) = -frac(1, V) ((partial V)/(partial p))_(p_d = 0), quad frac(1, K_phi) = -frac(1, V_p) ((partial V_p)/(partial p))_(p_d = 0) $]

其中 $V$ 是样品体积，$V_p$ 是孔隙体积，$K'_s$ 是不包套体积模量，$K_phi$ 是不包套孔隙模量。

若样品包套且排水，则 $p = 0$，$p_c = p_d$；可再定义两个体积模量：

#eqn[(3.51)][$ frac(1, K) = -frac(1, V) ((partial V)/(partial p_c))_(p=0) = -frac(1, V) ((partial V)/(partial p_d))_(p=0), quad frac(1, K_p) = -frac(1, V_p) ((partial V_p)/(partial p_c))_(p=0) = -frac(1, V_p) ((partial V_p)/(partial p_d))_(p=0) $]

其中 $K$ 是排水体积模量，$K_p$ 是排水孔隙模量。于是

#eqn[(3.52)][$ frac(d V, V) = frac(1, V) [((partial V)/(partial p))_(p_d=0) d p + ((partial V)/(partial p_d))_(p=0) d p_d] = -frac(1, K'_s) d p - frac(1, K) d p_d $]
#eqn[(3.53)][$ frac(d V_p, V_p) = frac(1, V_p) [((partial V_p)/(partial p))_(p_d=0) d p + ((partial V_p)/(partial p_d))_(p=0) d p_d] = -frac(1, K_phi) d p - frac(1, K_p) d p_d $]

把围压作为施加的应力，可用 $-d p_c$ 代替 $d sigma$，并把式（3.5）改写为

#eqn[(3.54)][$ epsilon = frac(d V, V) = -frac(1, K) d p_c + frac(1, H) d p = -frac(1, K) d p_d - (frac(1, K) - frac(1, H)) d p $]

把式（3.54）与（3.52）比较，得到

#eqn[(3.55)][$ frac(1, K'_s) = frac(1, K) - frac(1, H) = frac(1, K)(1 - alpha), quad "或" quad alpha = 1 - frac(K, K'_s) $]

因此，孔隙弹性常数 $K'_s$ 可以由可测常数 $K$ 和 $alpha$ 得到。类似地，其他孔隙弹性常数 $K_p$ 和 $K_phi$ 也都可以用可测常数 $K$、$K_f$、$alpha$、$B$ 和 $phi$ 表示。

对于排水孔隙模量 $K_p$，我们从其定义（3.51）出发。对于完全饱和介质，$phi = V_p \/ V = V_f \/ V$。水的增量为

#eqn[(3.56)][$ d f = frac(d V_p - d V_f, V) = phi (frac(d V_p, V_p) - frac(d V_f, V_f)) = phi (frac(d V_p, V_p) + frac(d p, K_f)) $]

其中 $K_f$ 是流体的压缩系数：

#eqn[(3.57)][$ frac(1, K_f) = -frac(1, V_f) frac(d V_f, d p) $]

由式（3.6）我们有

#eqn[(3.58)][$ d f = frac(1, H) d sigma + frac(1, R) d p = -frac(1, H) d p_c + frac(1, R) d p $]

从式（3.56）解出 $d V_p \/ V_p$ 并利用式（3.58），我们得到

#eqn[(3.59)][$ frac(d V_p, V_p) = -frac(1, phi H) d p_c + (frac(1, phi R) - frac(1, K_f)) d p $]

因而

#eqn[(3.60)][$ frac(1, K_p) = -frac(1, V_p) frac(d V_p, d p_c)|_(p=0) = frac(alpha, phi K) $]

不包套孔隙模量 $K_phi$ 也可以与其他孔隙弹性常数联系起来。把式（3.59）中的 $p_c$ 替换为 $p_d + p$，我们有

#eqn[(3.61)][$ frac(d V_p, V_p) = -frac(alpha, phi K) d p_d + (frac(alpha, phi K B) - frac(alpha, phi K) - frac(1, K_f)) d p $]

因而

#eqn[(3.62)][$ frac(1, K_phi) = -frac(1, V_p) frac(d V_p, d p)|_(p_d=0) = frac(alpha, phi K)(frac(1, B) - 1) - frac(1, K_f) $]

*储水能力*　岩石储水能力的量度有几种，取决于对 REV 的约束。

如前所定义（3.14），无约束单位储水系数 $S_sigma$ 为

#eqn[(3.63)][$ S_sigma = ((partial f)/(partial p))_sigma = frac(1, R) = frac(alpha, K B) $]

把式（3.55）与（3.62）代入（3.63），可得到微观力学解释：

#eqn[(3.64)][$ S_sigma = (frac(1, K) - frac(1, K'_s)) + phi (frac(1, K_f) - frac(1, K_phi)) $]

前面（3.16）也定义了约束单位储水系数 $S_epsilon$：

#eqn[(3.65)][$ S_epsilon = ((partial f)/(partial p))_epsilon = S_sigma - frac(alpha^2, K) = S_sigma - frac(K, H^2) $]

$S_epsilon$ 也可以用 $G$、$nu$ 和 $nu_u$ 表示（见 Detournay and Cheng 1993）：

#eqn[(3.66)][$ S_epsilon = frac(alpha^2 (1 - 2nu_u)(1 - 2nu), 2G(nu_u - nu)) $]

不包套比储水系数 $S_gamma$ 为

#eqn[(3.67)][$ S_gamma = ((partial f)/(partial p))_(p_d=0) = phi (frac(1, K_f) - frac(1, K_phi)) $]

单轴单位储水系数 $S_s$ 的水文地质学定义为

#eqn[(3.68)][$ S_s = rho_f g ((partial f)/(partial p))_(sigma_(z z), epsilon_(x x)=epsilon_(y y)=0) $]

其中 $z$ 是垂向，$x$ 和 $y$ 是两个水平方向。因此，它是在保持侧向应变为零且垂向应力不变时，每单位水头下降、单位体积所释放的水量。

约束条件 $epsilon_(x x) = epsilon_(y y) = 0$ 和 $sigma_(z z) = 0$ 可用于式（3.45）求得 $sigma_(x x)$ 和 $sigma_(y y)$，相加后得到

#eqn[(3.69)][$ sigma_(k k) = -4 eta p $]

其中

#eqn[(3.70)][$ eta = frac(alpha (1 - 2nu), 2(1 - nu)) $]

因此，平均应力的变化是孔隙压力变化的标量倍数。

把式（3.69）与（3.63）代入（3.19），并利用 $S = S_s rho_f g$，得到储水系数

#eqn[(3.71)][$ S = S_sigma (1 - frac(4 eta B, 3)) $]

还可以证明

#eqn[(3.72)][$ S_sigma >= S >= S_epsilon $]

这些不同的储水系数说明了边界条件对 REV 孔隙弹性行为的重要性。

面对如此多的储水系数，在实际应用中估算它们的差异可能是有用的。这里我们考察 $S = S_s \/ (rho_f g)$ 与 $S_sigma$ 的差异。由式（3.71）和 $eta$ 的定义（3.70），有 $S \/ S_sigma = 1 - (2(1 - 2nu))/(3(1 - nu)) alpha B$。对于大多数有实验数据的岩石，假设 $alpha B ~ 0.5$、$nu ~ 0.25$，则 $S \/ S_sigma ~ 0.8$。因此在实际中，不同单位储水系数之间的差异，与该参数通常较大的不确定性相比可能很小。

*孔隙弹性膨胀系数*　Biot（1941）参数之一，即孔隙弹性膨胀系数，由式（3.11）和（3.55）给出：

#eqn[(3.73)][$ frac(1, H) = ((partial epsilon)/(partial p))_sigma = frac(1, K) - frac(1, K'_s) = frac(alpha, K) $]

因此，孔隙弹性膨胀系数是体积压缩系数与不包套压缩系数之差。

若没有水平应变，即 $epsilon_(x x) = epsilon_(y y) = 0$，我们可以由式（3.47）导出垂向应力：

#eqn[(3.74)][$ sigma_(z z)|_(epsilon_(x x)=epsilon_(y y)=0) = frac(2G(1 - nu), 1 - 2nu) epsilon_(z z) - alpha p = K_v epsilon_(z z) - alpha p $]

其中

#eqn[(3.75)][$ K_v = frac(2G(1 - nu), 1 - 2nu) $]

是垂向不可压缩性。整理为应变：

#eqn[(3.76)][$ epsilon_(z z) = frac(1, K_v) sigma_(z z)|_(epsilon_(x x)=epsilon_(y y)=0) + frac(alpha, K_v) p $]

因此，在垂向应力恒定时，体应变与孔隙压力变化成正比，比例常数为

#eqn[(3.77)][$ c_m = alpha \/ K_v $]

称为 Geertsma 单轴膨胀系数（可以证明它等于 $eta \/ G$）。

*不排水孔隙压力累积系数*　斯肯普顿系数 $B = -((partial P)/(partial sigma))_(f=0)$ 也可以用压缩系数表示。利用 $K_u = K \/ (1 - alpha B)$ 和 $alpha = 1 - K \/ K'_s$，我们有

#eqn[(3.78)][$ B = frac(1 - K \/ K_u, 1 - K \/ K'_s) $]

利用式（3.62）和 $alpha = 1 - K \/ K'_s$，我们还有

#eqn[(3.79)][$ B = frac(1\/K - 1\/K'_s, 1\/K - 1\/K'_s + phi(1\/K_f - 1\/K_phi)) $]

最后，$B$ 也可以用泊松比表示：

#eqn[(3.80)][$ B = frac(3(nu_u - nu), alpha(1 + nu_u)(1 - 2nu)) $]

回到没有水平应变的情形，我们可以定义一个单轴不排水加载效率：

#eqn[(3.81)][$ gamma = -((partial p)/(partial sigma_(z z)))_(epsilon_(x x)=epsilon_(y y)=0, f=0) $]

由本构定律（3.43），在 $epsilon_(x x) = epsilon_(y y) = 0$ 且 $f = 0$ 时，我们有

#eqn[(3.82)][$ sigma_(x x)|_(epsilon_(x x)=epsilon_(y y)=f=0) = sigma_(y y)|_(epsilon_(x x)=epsilon_(y y)=f=0) = frac(nu_u, 1 - nu_u) sigma_(z z) $]

由于 $sigma = 1/3 (sigma_(x x) + sigma_(y y) + sigma_(z z)) = 1/3 (1 + nu_u)/(1 - nu_u) sigma_(z z)$，且 $B = -((partial P)/(partial sigma))_f = -((partial P)/(partial sigma))_(epsilon_(x x)=epsilon_(y y)=f=0)$，

#eqn[(3.83)][$ gamma = -((partial P)/(partial sigma_(z z)))_(epsilon_(x x)=epsilon_(y y)=f=0) = -((partial P)/(partial sigma))_f ((partial sigma)/(partial sigma_(z z))) = B frac(1 + nu_u, 3(1 - nu_u)) $]

潮汐效率 $T_E$ 可定义为井中水位变化与海洋水位变化之比。近岸含水层通常假设单轴应变条件，因此 $T_E = gamma$。

$gamma$ 也可以用其他孔隙弹性常数表示，例如

#eqn[(3.84)][$ gamma = frac(alpha, K_v S) $]

若进一步假设 $1\/K'_s = 1\/K_phi = 0$，则

#eqn[(3.85)][$ S = frac(1, K_v) + phi frac(1, K_f) $]

联立式（3.84）和（3.85），我们有

#eqn[(3.86)][$ T_E = gamma = frac(1\/K_v, 1\/K_v + phi\/K_f) = frac(K_f, K_f + phi K_v) $]

由于 $phi$ 和 $K_f$ 可以测量，该式可用于根据 $gamma$ 或 $T_E$ 的测量来估算海洋之下及近岸含水层的垂向不可压缩性 $K_v$。

另一个地表荷载来源是大气压力的变化。气压效率定义为井中水位变化 $d h$ 与换算为等效水头 $d p_"atm" \/ (rho_f g)$ 的大气压力变化 $d p_"atm"$ 之比，即

#eqn[(3.87)][$ "BE" = -rho_f g (d h)/(d P_a) $]

其中 $P_a$ 是大气压力，负号是为了使 BE 为正。大气压力既作用于地球表面，也作用于井中水面。前者使水位上升 $gamma d P_a \/ (rho_f g)$，后者使水位下降 $d P_a \/ (rho_f g)$。因此 $d h = (gamma - 1) d P_a \/ (rho_f g)$，且

#eqn[(3.88)][$ "BE" = 1 - gamma $]

这一关系仅适用于完全不排水条件下的纯承压含水层，此时 BE 为常数。假设 $1\/K'_s = 1\/K_phi = 0$，我们可以得到

#eqn[(3.89)][$ "BE" = frac(phi K_v, K_f + phi K_v) $]

由于 $K_f$ 已知，独立测量 $T_E$ 和 BE 就可以估算含水层孔隙度 $phi$ 与垂向不可压缩性 $K_v$。对于半承压含水层（即越流含水层），气压效率不再是常数，而是依赖于频率，即 $op("BE")(omega)$，有时称为“气压响应函数”（例如 Rojstaczer et al. 1988），以区别于纯承压含水层的常数气压效率。$op("BE")(omega)$ 的确定及其水文地质应用将在第 5 章讨论。

#heading(level: 3)[孔隙弹性介质中流动的控制方程]

弹性变形与流体流动之间的耦合发生在流体流动方程（假定为达西定律）与质量守恒之间。我们从流体的连续性方程出发：

#eqn[(3.90)][$ (partial f)/(partial t) = -nabla dot bold(q) + Q $]

其中 $bold(q)$ 是比流量矢量，$Q$ 是单位体积单位时间内的流体源。

把达西定律代入质量守恒方程，得到

#eqn[(3.91)][$ (partial f)/(partial t) = frac(k, mu) nabla^2 p + Q $]

其中 $k$ 是渗透率（假设在空间上为常数），$mu$ 是流体黏度。假设单轴应变与恒定垂向应力，则 $f = S_s p$（式 3.68），代入式（3.90）得到水文地质学中的标准流动方程：

#eqn[(3.92)][$ S (partial p)/(partial t) = frac(k, mu) nabla^2 p + Q $]

单轴应变与恒定垂向应力的假设在二维和三维流动中一般并不满足，因为流动会扭曲应变场。把式（3.27）代入（3.91），可得到更一般的流动方程：

#eqn[(3.93)][$ frac(alpha, K B) [frac(B, 3) (partial sigma_(k k))/(partial t) + (partial p)/(partial t)] = frac(k, mu) nabla^2 p + Q $]

其中左端第一项，即平均应力的时间导数，在数学上等价于一个流体源。

由于 $S_sigma = alpha \/ (K B)$（式 3.63），于是

#eqn[(3.94)][$ S_sigma [frac(B, 3) (partial sigma_(k k))/(partial t) + (partial p)/(partial t)] = frac(k, mu) nabla^2 p + Q $]

利用关系 $sigma_(k k) \/ 3 = K epsilon - alpha p$ 和 $S_epsilon = (1 - alpha B) S_sigma$，式（3.94）可变换为

#eqn[(3.95)][$ alpha (partial epsilon_(k k))/(partial t) + S_epsilon (partial p)/(partial t) = frac(k, mu) nabla^2 p + Q $]

其中流体流动与体应变的时间变化相耦合，后者在数学上起到流体源的作用。

即使没有显式的流体源 $Q$，这些偏微分方程也是非齐次的。简化为齐次扩散方程需要在整个感兴趣区域内证明其合理性。

#heading(level: 3)[从流体流动中解耦应力或应变]

孔隙弹性中的解耦是指省略流体流动方程中的力学项。这种解耦是单向的：孔隙压力场确实影响应力和应变，但应力和应变的变化不影响流体流动。此时可以独立求解瞬态流动方程，然后把得到的流体压力场代入弹性静力学方程单独求解。

流体流动方程中力学项的解耦发生在几类孔隙弹性问题中。一个重要类别是无体力作用的无限或半无限区域中的无旋位移，包括气压荷载下的变形，以及受井与含水层之间地下水流影响的变形。为了说明无旋位移场中解耦如何发生，我们把本构关系（3.47）代入力平衡方程 $partial sigma_(i j) \/ (partial x_j) = 0$，得到力学平衡方程（Wang 2000, Eq. 4.18）：

#eqn[(3.96)][$ G nabla^2 u_i + frac(G, 1 - 2nu) (partial epsilon)/(partial x_i) = alpha (partial p)/(partial x_i) $]

对于无旋位移场，$partial u_i \/ partial x_j = partial u_j \/ partial x_i$，其中 $u_i$ 是 $x_i$ 方向的位移分量；因此

#eqn[(3.97)][$ G nabla^2 epsilon_(i i) + frac(G, 1 - 2nu) (partial^2 epsilon)/(partial x_i^2) = alpha (partial^2 p)/(partial x_i^2) $]

把式（3.97）对 $i = 1, 2, 3$ 的三个方程相加，并利用式（3.75），我们得到

#eqn[(3.98)][$ nabla^2 (epsilon - frac(alpha, K_v) P) = 0 $]

在无体力作用时，式（3.98）化为

#eqn[(3.99)][$ (partial^2 w)/(partial z^2) = frac(alpha, K_v) (partial P)/(partial z) $]

对于无旋位移场，$partial u_i \/ partial x_j = partial u_j \/ partial x_i$，其中 $u_i$ 是 $x_i$ 方向的位移分量；因此

#eqn[(3.100)][$ nabla^2 u_i = (partial^2 u_i)/(partial x_1^2) + (partial^2 u_i)/(partial x_2^2) + (partial^2 u_i)/(partial x_3^2) = partial/(partial x_i)((partial u_1)/(partial x_1) + (partial u_2)/(partial x_2) + (partial u_3)/(partial x_3)) = (partial epsilon)/(partial x_i) $]

式（3.100）使我们能把式（3.99）改写为

#eqn[(3.101)][$ (partial epsilon_z)/(partial z) = frac(alpha, K_v) (partial P)/(partial z) $]

积分式（3.101）得到

#eqn[(3.102)][$ epsilon_z = frac(alpha, K_v) P + g(t) $]

其中 $g(t)$ 是积分“常数”，可以是 $t$ 的函数。给定无穷远处 $epsilon_z$ 与 $P$ 必须消失的边界条件，函数 $g(t)$ 也必须消失。将式（3.102）与式（3.18）中的本构关系结合，得到

#eqn[(3.103)][$ sigma_(k k) = -4 eta P $]

把式（3.103）代入式（3.94），并利用 $S = S_sigma (1 - 4 eta B \/ 3)$，得到解耦的流动方程：

#eqn[(3.104)][$ S (partial P)/(partial t) = frac(k, mu) nabla^2 P + Q $]

因此，对于无体力作用的无界或半无限空间中的无旋位移场，流动方程与应力或应变解耦。这些结果将应用于下一节关于土体固结的研究。

#heading(level: 2)[固结]

在足够大的变形下，应力与应变的关系变为非线性，相应的分析（除简化情形外）可能变得复杂。因此本节主要定性描述一种水文—力学地质过程，即沉积物的固结；它在地球表面无处不在，尤其是在沉积盆地中，那里对地震的水文响应已有大量记录。如图 3.5 的示意图所示，地震晃动可能强到足以破坏未固结沉积物中的颗粒间接触，并引起荷载从固体骨架向孔隙流体的转移；若有足够时间，承压的孔隙流体可能被排出，沉积物在重力作用下发生固结。

#fig("3.5", [地震期间土中孔隙压力变化的理想化示意图。a 地震前，单个土颗粒通过摩擦或黏附接触力保持原位，形成固体土骨架，水充填在颗粒之间的空隙中。注意颗粒间的接触。b 地震晃动后，颗粒重新排列而体积不变（例如图中每隔一排颗粒横向错动半个直径），导致颗粒失去接触并进入悬浮状态；随着重力荷载从土骨架转移到孔隙水，孔隙压力增大。c 随着水从土中流出，孔隙压力下降，土颗粒沉降至更密实的构型。引自美国国家科学院、工程院和医学院（2016）。], [#figph("3.5")])

#heading(level: 3)[沉积盆地中沉积物的固结]

固结是排水条件下沉积物在重力作用下被压密的过程，其前提是有足够时间让孔隙流体运移到地表。观测表明，沉积盆地中沉积物的孔隙度随深度减小。Athy 定律（Athy 1930）是广泛用于描述沉积物孔隙度随深度（或有效压力增大）减小的若干经验关系之一，其形式为

#eqn[(3.105)][$ phi = phi_o e^(-b P') $]

其中 $phi_o$ 是有效压力为零时的孔隙度，$b$ 是经验参数，$P'$ 是有效压力。Athy 定律基于野外测量，在那里除固结外，还可能发生了化学沉淀或压溶等过程，从而改变孔隙度随深度的分布。

对于沉积盆地中常见的孔隙度（0.2–0.5），页岩的 $b$ 范围为 $10^(-7)$ 至 $10^(-8)$ Pa⁻¹，砂岩为 $10^(-8)$ 至 $10^(-9)$ Pa⁻¹。应当注意，在沉积盆地中，固结可能并不是改变沉积物孔隙度的唯一过程。例如，孔隙度分布还可能受到化学沉淀与溶解、矿物转化等非力学过程的显著影响。

#heading(level: 3)[Terzaghi 固结理论]

Terzaghi（1925）首先利用有效应力关系分析了土体固结过程。下面的讨论沿用 Wang（2000, Sect. 6.5）的表述。在 Terzaghi 模型中，在时刻 $t = 0$ 对高度为 $L$ 的饱和土柱表面（$z = 0$）施加恒定应力 $-sigma_o$。施加荷载的活塞是透水的，因此顶边界是排水的。若容器壁是刚性的，则变形为单轴变形。如 3.2.7 节所述，单轴孔隙弹性变形下的流动方程与应力或应变解耦。这里我们假设这种解耦可以推广到有限变形。于是齐次扩散方程（式 3.104，其中 $D equiv k \/ (mu S)$，$Q = 0$）适用：

#eqn[(3.106)][$ (partial P)/(partial t) - D (partial^2 P)/(partial z^2) = 0 $]

其中 $D$ 是单轴水力扩散系数。

表面荷载产生瞬时的不排水响应：

#eqn[(3.107)][$ P_o = gamma sigma_o $]

其中 $gamma$ 是加载效率（式 3.81）。在 $t = 0$ 的阶跃变形之后，样品随水从顶边界流出而逐渐固结。边界条件为

#eqn[(3.108)][$ sigma_(z z) = -sigma_o $]
#eqn[(3.109)][$ w(L, t) = 0 $]
#eqn[(3.110)][$ P(0, t) = 0 $]
#eqn[(3.111)][$ ((partial P)/(partial z))_(z=L) = 0 $]

该边值问题中孔隙压力的解与经典热传导问题中温度的解相同（Carslaw and Jaeger 1959, p. 96），为

#eqn[(3.112)][$ P(z, t) = frac(4 gamma sigma_o, pi) sum_(m=0)^infinity frac(1, 2m + 1) sin(((2m + 1) pi z)/(2L)) exp(-((2m + 1)^2 pi^2 D t)/(4L^2)) $]

计算得到的孔隙压力以初始压力 $P_o$ 归一化后，按不同无量纲时间 $tau = D t \/ L^2$ 对 $z \/ L$ 作图，见图 3.6。起初，孔隙压力的下降仅限于靠近排水边界的顶部区域。在 $tau$ 较大时，$P(z, infinity) = 0$。

瞬时力学响应是不排水孔隙弹性响应，可由单轴本构关系（3.75）得到：

#fig("3.6", [高度为 $L$ 的沉积物柱在表面 $t = 0$ 突然施加垂向荷载时归一化孔隙压力的演化（引自 Wang 2000）。各条等值线对应无量纲时间 $tau = c t \/ L^2$。], [#figph("3.6")])

#eqn[(3.113)][$ K_v equiv ((delta sigma_(z z))/(delta epsilon_(z z)))_(epsilon_(x x)=epsilon_(y y)=f=0) = frac(2G(1 - nu), 1 - 2nu) $]

积分式（3.113），我们有

#eqn[(3.114)][$ sigma_(z z)|_(epsilon_(x x)=epsilon_(y y)=0) = frac(2G(1 - nu_u), 1 - 2nu_u) epsilon_(z z) $]

因此，

#eqn[(3.115)][$ (d w)/(d z) equiv epsilon_(z z)|_(f=epsilon_(x x)=epsilon_(y y)=0) = frac(1 - 2nu_u, 2G(1 - nu_u)) sigma_o = frac(1, K_v^((u))) sigma_o $]

把式（3.115）从 $L$ 到 $z$ 积分，并利用 $z = L$ 处 $w = 0$ 的边界条件，我们有

#eqn[(3.116)][$ w(z, 0^+) = frac(sigma_o (L - z), K_v^((u))) $]

因此，表面的初始位移（$z = 0$）为

#eqn[(3.117)][$ w_o equiv w(0, 0^+) = frac(sigma_o L, K_v^((u))) $]

排水阶段的时变位移 $w(z, t)$ 可由孔隙压力计算：

#eqn[(3.118)][$ tilde(P)(z, t) = P(z, t) - P_o $]

其中 $P(z, t)$ 由式（3.112）给出，$P_o$ 由式（3.107）给出。把式（3.102）中的 $P$ 替换为式（3.118）中的 $tilde(P)$，并对 $partial w \/ partial z = epsilon_z$ 从 $z = L$（此处 $w = 0$，故 $g = 0$）积分到 $z = 0$，利用所得的级数解，我们得到（Wang 2000, Eq. 6.41）：

#eqn[(3.119)][$ w(0, t) = frac(alpha gamma sigma_o L, K_v) [1 - frac(8, pi^2) sum_(m=0)^infinity frac(1, (2m + 1)^2) exp(-((2m + 1)^2 pi^2 D t)/(4L^2))] $]

其中如前所定义，$alpha$ 和 $K_v$ 分别是 Biot–Willis 系数和垂向压缩系数。

级数解（3.119）从 $t = 0$ 时的 0 变化到 $t = infinity$ 时的 $alpha gamma sigma_o L \/ K_v$，并按 $log(D t \/ L^2)$ 作图，见图 3.7。总表面位移为

#eqn[(3.120)][$ w(0, t) = frac(sigma_o L, K_v^((u))) + frac(alpha gamma sigma_o L, K_v) $]

#fig("3.7", [表面阶跃加载后排水阶段高度为 $L$ 的饱和土柱的表面位移变化（式 3.119），以 $w(0, infinity) = alpha gamma sigma_o L \/ K_v$ 归一化，并对 $log(D t \/ L^2)$ 作图（引自作者）。], [#figph("3.7")])

上述模型中的孔隙弹性参数被假定为常数以简化积分。实际上，在有限变形时这些参数并不是常数。另一方面，如此得到的解确实为沉积物固结的后果提供了一些洞见，并可对固结作用下沉积层的沉降量作量级估算。

#heading(level: 2)[液化]

上一节表明，沉积盆地中因固结产生的沉积物变形是时间的函数，并且在瞬时加载下，沉积物中的孔隙压力会升高。这里我们回顾一种特定的随时间变化的沉积物变形，它发生在饱和沉积物受到诸如地震引起的循环荷载时。1960 年阿拉斯加 M9.2 级大地震造成广泛的液化和财产损失之后，这一现象在地震工程界得到广泛研究。人们已对饱和沉积物进行了大量实验室和现场测量，以模拟沉积盆地和土对地震晃动的响应。这些实验表明，当地震波在饱和沉积物中传播时，孔隙压力会升高。孔隙压力升高是因为沉积物在循环变形下固结，在此过程中固体骨架上的部分荷载转移到孔隙流体（例如图 3.5）。若孔隙压力没有多少时间消散，在持续晃动下孔隙压力可能继续上升。如果上升的孔隙压力始终低于上覆压力，则有效压力保持为正，沉积物保持固体状态。孔隙压力最终会消散，沉积物会固结。另一方面，如果上升的孔隙压力在地震晃动期间达到上覆压力的大小，则上覆荷载完全由孔隙压力承担，沉积物将丧失强度并变得像流体一样——这一现象称为液化。

图 3.8 显示了排水条件下多孔沉积物在循环加载下的变形（Luong 1980）。若剪应力低于某一特征阈值，循环剪切使被剪切样品的体积减小（图 3.8a）。另一方面，当剪应力高于该阈值时，循环剪切使样品的体积增大（图 3.8b）。两种响应之间的转变——既不发生收缩也不发生剪胀——对应于土力学中的“临界状态”（Wang et al. 2001; National Academies of Science, Engineering and Medicine 2016），此时变形过程中体积保持不变。

#fig("3.8", [两种相同组成的砂样在循环荷载下的偏应力与体应变关系。a 在最大偏应力 $q$ 为 0.2 MPa 下剪切。注意体应变随应力循环次数增加而减小，样品在循环剪切下收缩。b 在最大偏应力为 0.25 MPa 下剪切。注意体应变随应力循环次数增加而增大，样品在循环剪切下剪胀。引自 Luong（1980）。], [#figph("3.8")])

注意，图 3.8a 的情形通常被报道，因为实验通常在低于引起剪切诱发剪胀所需的剪应力下进行。Dobry 等（1982）、Vucetic（1994）以及 Hsu 和 Vucetic（2004）使用多种饱和沉积物和广泛范围的围压，表明当沉积物在应变振幅超过 $10^(-4)$ 时被剪切，孔隙压力开始增大（图 3.9），从而定义了沉积物固结起始的阈值应变振幅。

#fig("3.9", [八种不同砂的孔隙压力产生实验结果：干密度为矿物密度的 20%–80%，初始围压为 0.25–1.9 kPa，施加 10 次均匀加载循环。注意，对于密度与围压差异如此之大的砂，孔隙压力累积均在阈值应变 $10^(-4)$ 时开始。引自 Vucetic（1994）。], [#figph("3.9")])

Seed 和 Lee（1966）展示了两个砂样在恒定应力振幅 $plus.minus 50$ kPa 循环剪切下变形与孔隙压力的变化（图 3.10）。注意，松砂在第 9 个应力循环时破坏，而密砂承受数百个应力循环而未完全破坏。在松砂实验中，前八个循环的轴向应变较小，但之后显著增大。第 9 个应力循环期间的大应变表明样品正在破坏。刚度的丧失、因而液化的发生，以第 10 个循环时剪应变的急剧增大为标志。

#fig("3.10", [松砂（a）与密砂（b）在恒定应力振幅为 2 kg/cm²（0.2 MPa）的循环剪应力下的实验应力—应变关系。干密度为矿物密度 38% 的松砂在前八个循环中变形较小，但在第 9 个应力循环时破坏。另一方面，干密度为 78% 的密砂在数百个应力循环中都没有破坏。引自 Seed 和 Lee（1966）。], [#figph("3.10")])

在恒定应变振幅下进行的实验与在恒定应力振幅下进行的实验互为补充（图 3.11）。注意，孔隙压力从第一个应变循环开始增大，并在应力振幅持续下降时继续增大，表明样品正在弱化。当孔隙压力等于围压时，应力振幅降至零（即样品液化）。

#fig("3.11", [饱和砂样在恒定应变振幅 $plus.minus 0.2%$ 循环剪切下孔隙压力产生与力学弱化的实验结果。沉积物样品初始孔隙比为 87%，受到 0.15 MPa 的围压和 0.1 MPa 的初始孔隙压力。注意，当孔隙压力等于围压时，轴向应力降至零。引自 Seed 和 Lee（1966）。], [#figph("3.11")])

#heading(level: 2)[岩石摩擦与失稳]

地球浅部地壳布满裂隙；这些裂隙上的摩擦滑动与失稳是控制地壳变形和浅源地震发生的重要过程。由于完整岩石的渗透率通常很低，裂隙也可能控制地壳渗透率。有些裂隙对流体流动是“开放的”，另一些则可能被沉淀物和（或）胶体颗粒堵塞。因此，岩石摩擦与失稳可以涉及多个相互作用的水文—力学过程。

#heading(level: 3)[摩擦与摩擦失稳]

含有节理或裂隙的岩体，如果这些面上的剪应力小于摩擦阻力，则可能在力学上保持稳定。如果其中一个面上的剪应力达到摩擦阻力，该面两侧的岩石就可能相互滑动。如果滑动突然发生，累积的剪应力与应变会突然释放。应力与应变状态的突然变化可能引起地震，其特征是地壳振动和地震波的发射。应力累积、失稳发展、地壳应力与应变释放以及应力状态最终恢复的时间依赖演化，被称为地震的弹性回跳理论（Reid 1911）。断层的抗剪强度通过著名的库仑有效摩擦定律与法向应力和摩擦系数线性相关，本节后面将讨论。复杂之处来自摩擦系数对滑动速度的依赖，它导致滑动失稳与断层破裂，将在 3.5.2 节讨论。

Brace 和 Byerlee（1966）提出，摩擦滑动中的失稳是地震的机制。此后，人们开展了大量工作来理解岩石中的摩擦及其失稳。图 3.12 的示意图给出了恒定法向力下摩擦滑动实验中滑动面上的剪切力与剪切位移的关系。在剪切力较小（曲线上 C 点以下）时，剪切力与位移成线性关系，变形是弹性的。C 点与 D 点之间发生稳定滑动（黏着）。在 D 点，发生失稳，剪切力突然释放（滑动）。系统在较低的剪切力下于 E 点达到新的平衡。当剪切力再次增大时，稳定滑动重新开始，直到 F 点发生第二次不稳定的剪切力释放。随着变形继续，稳定滑动继以失稳的序列可能重复出现，这通常称为黏滑过程。

#fig("3.12", [摩擦滑动实验中剪切力与剪切位移的示意图。在 C 点以下，剪切力与位移呈线性关系，变形为弹性。C 点与 D 点之间为稳定滑动（黏着）。在 D 点发生失稳，剪切力突然释放（滑动）。平衡在 E 点重新建立。黏滑过程在 E 点与 F 点之间重复（修改自 Byerlee 1978）。], [#figph("3.12")])

实验观测表明，发生不稳定滑动时的剪应力与法向应力的关系由库仑破坏准则给出：

#eqn[(3.121)][$ tau = c - mu sigma = c + mu abs(sigma) $]

其中 $tau$ 是发生不稳定滑动时施加的剪应力，$sigma$ 是法向应力（拉伸为正），$mu$ 是摩擦系数，$c$ 是跨该面的黏聚强度。这里我们在式（3.121）中使用法向应力的绝对值 $abs(sigma)$ 而不是 $-sigma$，以保留岩石力学实验中数据以压缩为正的符号约定。

图 3.13 显示了在较高法向应力下测得的岩石表面 $tau$ 与 $sigma$ 的实验数据（Byerlee 1978）。实验数据给出的曲线斜率即为摩擦系数 $mu$。在法向应力高于约 100 MPa 时，大多数岩石的 $mu$ 约为 0.6，但如果滑动面覆盖有蒙脱石、蛭石等黏土矿物，$mu$ 可能低得多。在高法向应力下，例如发震深度处断层上的应力，$c$ 相对较小，常被忽略。

#fig("3.13", [多种岩石类型在最大摩擦时的剪应力随法向应力的变化（引自 Byerlee 1978）。], [#figph("3.13")])

当滑动面受到孔隙压力作用时，其摩擦性质会发生显著变化。Byerlee 和 Brace（1972）表明，当存在流体时，重要的不是法向应力，而是式（3.11）定义的有效法向应力。换言之，破坏准则（3.121）应替换为

#eqn[(3.122)][$ tau = c + mu (abs(sigma) - alpha P) $]

表面应力状态与破坏准则之间的关系可用图 3.14 的示意图说明。岩石中任一表面上的应力状态可用莫尔圆上的一个点 $(tau, sigma)$ 表示（图 3.14），其中角度 $theta$ 是该表面与最大主应力方向之间的夹角，破坏准则用直线即式（3.121）表示。如果该点落在破坏准则之下，则表面稳定；如果它接触破坏准则，则不稳定。为方便起见，把表面上的剪应力与该表面上的摩擦阻力之差定义为 $tau_c$（图 3.14），即

#eqn[(3.123)][$ tau_c = tau - [c + mu (abs(sigma) - alpha P)] $]

#fig("3.14", [左：与 $sigma_1$ 成 $theta$ 角倾斜的滑动面上法向应力与剪应力的定义。右：法向应力与剪应力的大小随角度 $theta$ 变化的图解表示，并与抗剪阻力大小（$tau + tau_c$）比较（修改自 Wang and Manga 2010）。], [#figph("3.14")])

当作用于某一表面（断层）上的剪应力 $tau$ 等于抗剪阻力（黏聚力与有效法向应力绝对值乘以摩擦系数之和）时，$tau_c$ 变为零并发生破坏。破坏可以由不同方式引起；图 3.15 表明，可以通过增大最大主应力的绝对值（图 3.15a）、减小最小主应力的绝对值（图 3.15b），或增大断层上的孔隙压力（图 3.15c）来诱发破坏。

#fig("3.15", [通过使莫尔圆移向破坏准则而在断层上诱发破坏的三种方式：a 增大最大主应力的绝对值；b 减小最小主应力的绝对值；c 增大断层上的孔隙压力（修改自 Wang and Manga 2010）。], [#figph("3.15")])

这些概念已在实验室实验中得到成功检验。图 3.16 显示了花岗岩中实验室断层（锯切面）上摩擦滑动的实验结果。实验进行了许多组。每个空心符号表示一次实验中断层稳定时的初始平均剪应力与法向应力绝对值。随后向断层注入压力水以提高孔隙压力。结果，断层上的有效法向应力绝对值减小，如箭头所示。当孔隙压力升高到使平均有效法向应力绝对值减小到实心符号位置时，就发生了不稳定滑动。虚线表示摩擦滑动的破坏准则。实心符号的集合沿着破坏准则分布，证实了图 3.15c 所示的概念：断层上的失稳由有效法向应力而不是法向应力本身控制。

#fig("3.16", [花岗岩中实验室断层（锯切面）上的平均剪应力与法向应力绝对值。不同形状的符号代表不同实验的结果。空心符号：注水前或前一次黏滑事件刚发生之后锁固区域的应力状态。实心符号：不稳定黏滑即将发生前的应力状态。连接两个应力状态（空心与实心符号）的每个箭头表示导致失稳或滑动面破裂的应力状态变化。虚线：摩擦滑动的破坏准则。引自 Shi 和 Wang（1985）。], [#figph("3.16")])

#heading(level: 3)[速率—状态方程]

虽然 Brace 和 Byerlee（1966）提出摩擦滑动中的失稳是地震的一种机制，但他们没有讨论从稳定滑动到剪切应力突然释放的失稳之间的转变。Dieterich（1994）用速率—状态方程弥合了这一空白。该方程基于实验发现：两个表面之间的摩擦并不是常数，而是取决于其相对位移的速度（Dieterich 1979）（图 3.17）。Dieterich（1994）假设一个弹簧—滑块模型来代表单个震源的成核，并把摩擦准则重新表述为

#eqn[(3.124)][$ tau(t) - k delta(t) = sigma [mu_o + A log(v/v_o) + B log((theta(t) v_o)/d_c)] $]

其中 $tau(t)$ 是施加的剪应力，$delta(t)$ 是摩擦滑动量，$sigma$ 是有效法向应力，$v$ 是滑动速度（$d delta \/ d t$），$v_o$ 是参考速度，$mu_o$ 是与 $v_o$ 对应的参考摩擦系数，$k$ 是震源斑块的有效刚度（假设为常数），$-k delta(t)$ 是因滑动而松弛的剪应力，$A$ 和 $B$ 是分别把摩擦与滑动速度变化和状态变化联系起来的本构参数，$theta(t)$ 是断层本构表述中的状态变量，$d_c$ 是断层状态演化的特征滑动距离。

Ruina（1983）提出了状态变量 $theta$ 演化的所谓老化定律：

#eqn[(3.125)][$ dot(theta) = 1 - (theta dot(delta))/d_c - (alpha theta)/(B sigma) dot(sigma) $]

其中 $alpha$ 是考虑法向应力效应的参数。利用这一关系，Dieterich（1994）推导出他的速率—状态方程：

#eqn[(3.126)][$ R = frac(r, gamma dot(tau)_r) $]

以及

#eqn[(3.127)][$ dot(gamma) = frac(1, A sigma) [1 - gamma (dot(tau) + (tau/sigma - alpha) dot(sigma))] $]

其中 $R$ 是地震活动率，$r$ 是背景地震活动率，$dot(tau)_r$ 是背景剪应力加载速率，$gamma$ 是状态变量。

上述关系可以用野外观测的地震活动数据来检验，但状态变量 $gamma$ 难以估计。Segall 和 Lu（2015）在两个方程之间消去状态变量 $gamma$，得到关于 $R$ 的单一方程：

#eqn[(3.128)][$ (d R)/(d t) = frac(R, t_a) (frac(dot(tau), dot(tau)_r) - frac(R, r)) $]

其中 $t_a = A sigma_o \/ dot(tau)_r$ 是特征衰减时间。该方程被用于最近关于美国中部大陆诱发地震活动的研究——这些地震由向深部含水层注入大量烃类开采伴生废水引起（Segall and Lu 2015; Zhai et al. 2019），这一主题将在第 4 章讨论。上述方程与 Segall 和 Lu 的式（12）之间的细微差别在于保留 $R = d N \/ d t$ 即地震活动率的定义，而不是相对于背景活动率的活动率。

Heimisson 和 Segall（2018）重新审视并重新推导了速率—状态方程。他们假设发震震源“远高于稳态”，略去了式（3.125）中的 1，然后积分该方程得到

#eqn[(3.129)][$ theta(t) = theta_o e^(F(t)) $]

其中

#eqn[(3.130)][$ F(t) = -[frac(delta(t), d_c) + frac(alpha, B) log((sigma(t))/sigma_o)] $]

把式（3.129）和（3.130）代入（3.124），他们得到

#eqn[(3.131)][$ frac(tau(t) - k delta(t), sigma) = mu_o + A log(v/v_o) - B [frac(delta, d_c) + frac(alpha, B) log((sigma(t))/sigma_o) + log((v_o theta_o)/d_c)] $]

由此可解出 $delta$ 与 $v$（Heimisson and Segall 2018）：

#eqn[(3.132)][$ delta = -frac(A, H) log(1 - frac(H v_o, A) integral_0^t K(t') d t') $]
#eqn[(3.133)][$ v = frac(v_o K(t), 1 - frac(H v_o, A) integral_0^t K(t') d t') $]

其中

#eqn[(3.134)][$ H = frac(B, d_c) - frac(k, sigma_o) $]
#eqn[(3.135)][$ K(t) = exp(frac(tau(t), A sigma(t)) - frac(tau_o, A sigma_o)) (frac(sigma(t), sigma_o))^(alpha\/A) $]

$v_o$ 是 $t = 0$ 时的滑动速度（取为与背景速度相同），$tau_o$ 和 $sigma_o$ 是背景剪应力与法向应力。

当滑动速度 $v$ 变为奇异，即式（3.133）右端分母消失时，发生失稳：

#eqn[(3.136)][$ integral_0^(t_"inst") K(t') d t' = frac(A, H v_o) $]

其中 $t_"inst"$ 是失稳时间。在恒定有效法向应力 $sigma_o$ 和剪应力加载速率 $dot(tau)_r$ 下（即 $K(t) = exp(dot(tau)_r t \/ (A sigma_o))$）求解该方程，Heimisson 和 Segall（2018）对单弹簧—滑块系统得到

#eqn[(3.137)][$ t_"inst" = frac(A sigma_o, dot(tau)_r) log(1 + frac(dot(tau)_r, H v_o sigma_o)) $]

对于以恒定速率 $r$ 破坏的背景震源总体，第 $N$ 个震源的失稳时间为 $N\/r$；假设 $N$ 可以取非整数值，式（3.136）可改写为

#eqn[(3.138)][$ integral_0^(N\/r) exp((dot(tau)_r t')/(A sigma_o)) d t' = (frac(A, H v_o))_N $]

它给出了在背景条件下以恒定速率 $r$ 破坏的震源总体中第 $N$ 个震源的 $A \/ (H v_o)$ 值。把式（3.138）代入式（3.136），我们有

#eqn[(3.139)][$ integral_0^(t_"inst") K(t') d t' = integral_0^(N\/r) exp((dot(tau)_r t')/(A sigma_o)) d t' $]

由该方程，Heimisson 和 Segall（2018）导出累积事件数 $N$：

#eqn[(3.140)][$ frac(N, r) = t_a log(1 + frac(1, t_a) integral_0^t K(t') d t') $]

由 $R = d N \/ d t$，地震活动率 $R$ 为

#eqn[(3.141)][$ frac(R, r) = frac(K(t), 1 + frac(1, t_a) integral_0^t K(t') d t') $]

图 3.18 比较了 Heimisson 和 Segall（2018）预测的地震活动率与累积事件数同 Dieterich（1994）的预测。除在法向应力变化较大时外，两组预测相似。

#fig("3.18", [a Dieterich（1994）速率—状态方程预测的地震活动率（虚线）与库仑应力近似（点线）以及 Heimisson 和 Segall（2018）表述的预测（实线）之比较。黑线表示高斯法向应力扰动的形状，$sigma_p$ 是高斯扰动的峰值应力。b 与 a 相同，但显示累积事件数（引自 Heimisson and Segall 2018）。], [#figph("3.18")])

速率—状态方程在最近关于诱发地震活动的讨论中一直处于核心地位（例如 Segall and Lu 2015; Zhai et al. 2019），这将在第 4 章讨论。

#heading(level: 2, numbering: none)[参考文献]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.5em, justify: true)
  set text(size: 9.1pt)
  let refs = (
    [Athy LF (1930) Density, porosity, and compaction of sedimentary rocks. Am Asso Petrol Geol Bull 14:1–24],
    [Barbour AJ (2015) Pore pressure sensitivities to dynamic strains: observations in active tectonic regions. J Geophys Res 120:5863–5883],
    [Barbour AJ, Xue L, Roeloffs E, Rubinstein JL (2019) Leakage and increasing fluid pressure detected in Oklahoma’s wastewater disposal reservoir. J Geophys Res 124:2896–2919],
    [Biot MA (1941) General theory of three dimensional consolidation. J Appl Phys 12:155–164],
    [Biot MA (1955) Theory of elasticity and consolidation for a porous anisotropic solid. J Appl Phys 26:182–185. http://dx.doi.org/10.1063/1.1721956],
    [Brace WF, Byerlee JD (1966) Stick-slip as a mechanism for earthquakes. Science 153:990–992],
    [Burgess WG, Shamsudduha M, Taylor RG et al (2017) Terrestrial water load and groundwater fluctuation in the Bengal Basin. Sci Rep 7:3872. https://doi.org/10.1038/s41598-017-04159-w],
    [Byerlee JD (1978) Friction of rocks. Pure Appl Geophys 116:615–626],
    [Byerlee JD, Brace WF (1972) Fault stability and pore pressure. Bull Seismol Soc Am 62:657–660],
    [Carslaw HS, Jaeger JC (1959) Conduction of heat in solids. Clarendon Press, Oxford],
    [Cheng AHD (2016) Poroelasticity. Springer],
    [Detournay E, Cheng AHD (1993) Fundamentals of poroelasticity. In: Hudson JA (ed) Comprehensive rock engineering: principles, practice and projects, vol 2. Pergammon Press],
    [Dieterich JH (1979) Modeling of rock friction, 1, experimental results and constitutive equations. J Geophys Res 84:2161–2168],
    [Dieterich JH (1994) A constitutive law for rate of earthquake production and its application to earthquake clustering. J Geophys Res 99:2601–2618. https://doi.org/10.1029/93JB02581],
    [Dobry R, Ladd RS, Yokel FY, Chung RM, Powell D (1982) Prediction of pore water pressure buildup during earthquakes and liquefaction of snds during earthquakes by the cyclic strain method, vol 138. National Bureau of Standards],
    [Heimisson ER, Segall P (2018) Constitutive law for earthquake production based on rate-and-state friction: Dieterich 1994 revisited. J Geophys Res Solid Earth 123:4141–4156],
    [Hsu CC, Vucetic M (2004) Volumetric threshold shear strain for cyclic settlement. J Geotech Geoenviron Eng 130:58–70],
    [Linker MF, Dieterich JH (1992) Effects of variable normal stress on rock friction: observations and constitutive equations. J Geophys Res 97:4923–4940],
    [Luong MP (1980) Stress-strain aspects of cohesionless soils under cyclic and transient loading. In: Pande GN, Zienkiewicz OC (eds) Proceedings of the international symposium on soils under cyclic and transient loading. AA Balkema, Rotterdam, Netherlands, pp 315–324],
    [National Academy of Sciences, Engineering and Medicine (2016) State of the art and practice in the assessment of earthquake-induced soil liquefaction and its consequences. The National Academies Press, Washington, DC. https://doi.org/10.17226/23474],
    [Nur A, Byerlee JD (1971) An exact effective stress law for elastic deformation of rock with fluids. J Geophys Res 76:6414–6419],
    [Reid HF (1911) The mechanics of the earthquake. Volume II of The California Earthquake of April 18, 1906. Carnegie Institution of Washington, DC],
    [Roeloffs E (1996) Poroelastic techniques in the study of earthquake-related hydrologic phenomena. Adv Geophys 37:135–195],
    [Ruina A (1983) Slip instability and state variable friction laws. J Geophys Res 88:10359–10370],
    [Seed HB, Lee KL (1966) Liquefaction of saturated sands during cyclic loading. J Soil Mech Found Div 92:105–134],
    [Segall P, Lu S (2015) Injection-induced seismicity: Poroelastic and earthquake nucleation effects. J Geophys Res Solid Earth 120:5082–5103. https://doi.org/10.1002/2015JB012060],
    [Shi XJ, Wang CY (1985) Instability on a weakening fault. Pure Appl Geophys 122:478–491],
    [Terzaghi K (1925) Erdbaummechanic. Franz Deuticke, Vienna],
    [Vucetic M (1994) Cyclic threshold of shear strains in soils. J Geotech Eng 120:2208–2228],
    [Wang HF (2000) Theory of linear poroelasticity. Princeton University Press, Princeton, NJ],
    [Wang CY, Cheng LH, Chin CV et al (2001) Coseismic hydrologic response of an alluvial fan to the 1999 Chi-Chi earthquake, Taiwan. Geology 29:831–834],
    [Wang CY, Barbour AJ (2017) Influence of pore pressure change on coseismic volumetric strain. Earth Planet Sci Lett 47:152–159. https://doi.org/10.1016/j.epsl.2017.07.034],
    [Wang CY, Manga M (2010) Earthquakes and water. Springer],
    [Zhai G, Shirzaei M, Manga M et al (2019) Pore pressure diffusion, enhanced by poroelastic stresses, controls induced seismicity in Oklahoma. Proc Natl Acad Sci 116:16228–16233. https://doi.org/10.1073/pnas.1819225116],
    [Zhang Y, Wang CY, Fu LY et al (2019) Unexpected far-field hydrological response to a great earthquake. Earth Planet Sci Lett 519:202–212. https://doi.org/10.1016/j.epsl.2019.05.007],
  )
  grid(
    columns: (2.1em, 1fr), column-gutter: 0.45em, row-gutter: 0.5em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (align(left + top, [#("[" + str(i + 1) + "]")]), align(left + top, r))
    }).flatten(),
  )
})
