#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第11章　局域等价对称性

我们对南部–戈尔德斯通（NG）玻色子有效场论（EFT）的讨论迄今限于内部对称性。把 EFT 纲领应用于依赖或影响时空坐标的对称性，伴随许多微妙之处。第一个微妙之处在于识别低能 EFT 的自由度。我们已在第 6 章看到，由独立破缺对称性生成元诱导的序参量涨落可能彼此相关。这常常是不同对称变换的局域化作用之间冗余的后果。本章探讨坐标依赖对称性的这种局域等价，为后续各章更详细讨论破缺时空对称性做准备。

前两节遵循 [1] 的教学式阐述。11.1 节说明对称性的局域等价导致相应诺特流之间的线性关系。这把第 6 章概述的 NG 模式冗余的直观经典图景提升到量子场论语言。11.2 节然后用同时规范化重新解释对称性的局域等价。整个 11.3 节保留给几个物理相关例子，说明局域等价对称性的一般理论。最后 11.4 节回到内部对称性 NG 玻色子的散射，说明本章导出的诺特流关系如何帮助解释狄拉克–玻恩–英费尔德（DBI）与伽利略子理论中散射振幅软极限的增强。

== 11.1 诺特流之间的关系

考虑一组（不必是标量）场 $psi^i$ 的理论，假设其作用量在两个不同连续对称性类下不变。如第 4 章所知，相关诺特流可以通过计算作用量在相应局域化变换下的变分提取。这些变换的演化形式一般可以写成

#eqn("11.1")[$ delta_1 psi^i(x) = epsilon_(1 A)(x) F_A^i[psi, x](x) + partial_mu epsilon_(1 A)(x) K_A^(i mu)[psi, x](x) + ... , \
  quad delta_2 psi^i(x) = epsilon_(2 A)(x) F_A^i[psi, x](x) + partial_mu epsilon_(2 A)(x) K_A^(i mu)[psi, x](x) + ... . $]

如前，方括号记号表示场及其导数的局域函数，也可能显式依赖时空坐标。此外 $epsilon_(1 A)(x)$ 与 $epsilon_(2 A)(x)$ 是变换的局域化参数。（11.1）中参数导数的出现暗示允许变换的一般局域化；省略号代表含 $epsilon_(1 A)(x)$ 与 $epsilon_(2 A)(x)$ 更高导数的项。原对称性通过把坐标依赖参数约化为常数 $epsilon_(1 A)(x) -> epsilon_(1 A)$、$epsilon_(2 A)(x) -> epsilon_(2 A)$ 恢复。若存在一组光滑函数 $f^A_B(x)$ 使得令

#eqn("11.2")[$ epsilon_(1 A)(x) = f^B_A(x) epsilon_(2 B)(x) $]

使（11.1）中两个变换相同，$delta_1 psi^i(x) = delta_2 psi^i(x)$，则称两个对称性局域等价。

局域等价对称变换应给出相同的作用量变分，用相应诺特流表示为

#eqn("11.3")[$ delta S = integral d^D x J_(2 A)^mu[psi, x](x) partial_mu epsilon_(2 A)(x) = integral d^D x J_(1 A)^mu[psi, x](x) partial_mu epsilon_(1 A)(x) \
  quad = integral d^D x J_(1 A)^mu[psi, x](x) (f^B_A(x) partial_mu epsilon_(2 B)(x) + epsilon_(2 B)(x) partial_mu f^B_A(x)) . $]

然而后一表达式对常数 $epsilon_(2 A)$ 不会自动消失，正如它应当的那样。为确保这一点，必须施加可积条件

#eqn("11.4")[$ J_(1 A)^mu[psi, x] partial_mu f^B_A = partial_mu N_A^(mu B)[psi, x] , $]

其中 $N_A^(mu B)[psi, x]$ 是场及其导数的某个局域矢量函数。结合（11.4）与（11.3）并对后者分部积分，导致诺特流等价关系

#eqn("11.5")[$ J_(2 A)^mu[psi, x] = f^B_A J_(1 A)^mu[psi, x] - N_A^(mu B)[psi, x] . $]

这是本章主要结果，值得几点评论。第一，局域等价的另一种进路是从常数 $epsilon_(2 A)$ 即带生成元 $Q_(2 A)$ 的实际对称性出发，要求存在光滑函数 $f^B_A(x)$ 使该对称性可由类型 $delta_1 psi^i$、参数 $epsilon_(1 A)(x) = f^B_A(x) epsilon_(2 B)$ 的局域化变换重现。这就是可积条件（11.4）的起源。如有需要，局域化变换 $delta_2 psi^i$ 随后可以定义为参数由（11.2）给出的 $delta_1 psi^i$。因此有理由把 $delta_1 psi^i$ 看作母对称性，把 $delta_2 psi^i$ 看作其子对称性。

第二，我未施加运动方程。因此等价关系（11.5）与可积条件（11.4）都必须在离壳成立。对（11.5）取散度并利用（11.4），得到另一个离壳关系：

#eqn("11.6")[$ partial_mu J_(2 A)^mu[psi, x] = f^B_A partial_mu J_(1 A)^mu[psi, x] . $]

这使 $J_(2 A)^mu$ 关联函数的沃德恒等式成为 $J_(1 A)^mu$ 相应恒等式的后果。同理，两组流耦合到相同的单粒子 NG 态。这用量子场论语言解释了局域等价对称性生成的 NG 模式冗余。

第三，若 $f^B_A$ 为常数，可积条件（11.4）由 $N_A^(mu B) = 0$ 满足。等价关系（11.5）于是对流严格线性。相应生成元 $Q_(1 A)$ 与 $Q_(2 A)$ 也线性相关：$Q_(2 A) = f^B_A Q_(1 A)$。这一特殊情形因此只相当于对称性生成元基的改变或子集选择，意义不大。非平凡流等价关系只来自非常数函数集 $f^B_A(x)$。不失一般性，可以丢弃 $f^B_A(x)$ 的常数部分并假定 $f^B_A(0) = 0$。下面处理的所有例子都满足这一假定。它还事后保证关系（11.2）不可逆。换言之，母对称性与子对称性的区分是良定义的，不能颠倒。

最后回想，诺特流仅由对称变换确定到加上一个离壳散度为零的矢量场。假设通过 $J_(1 A)^mu -> J_(1 A)^mu + delta J_(1 A)^mu$ 修改母诺特流，其中 $partial_mu delta J_(1 A)^mu = 0$。那么只要适当平移 $N_A^(mu B) -> N_A^(mu B) + f^B_A delta J_(1 A)^mu$，可积条件（11.4）仍可满足。由此可知母流的不确定性不影响（11.5）给出的子流 $J_(2 A)^mu$。子流当然有自己的不确定性 $J_(2 A)^mu -> J_(2 A)^mu + delta J_(2 A)^mu$，其中离壳 $partial_mu delta J_(2 A)^mu = 0$。因此两个流的不确定性彼此独立，不约束等价关系（11.5）的有效性。

== 11.2 从背景规范化得到诺特流

基于（4.7）推导给定对称性的诺特流，把局域化对称变换当作纯技术技巧。不过诺特定理还有另一种进路，认真对待局域变换并把它提升为作用量的实际对称性。这为诺特流结构提供额外洞见，代价是必须逐案验证的技术假定。

这个关键假定是：通过添加一组背景规范场 $A_mu^A$，可以使理论作用量在局域化对称变换下严格不变。更具体地，想把原作用量 $S\{psi\}$ 提升为泛函 $tilde(S)\{psi, A\}$，使得 $tilde(S)\{psi, A\}_("vac") = S\{psi\}$，下标“vac”表示移除背景。允许 $psi^i$ 按（11.1）作参数为 $epsilon^A(x)$ 的一般局域变换：

#eqn("11.7")[$ delta psi^i(x) = epsilon^A(x) F_A^i[psi, x](x) + partial_mu epsilon^A(x) K_A^(i mu)[psi, x](x) + ... . $]

至于规范场的局域变换，可以假定类似关于参数 $epsilon^A(x)$ 导数的展开：

#eqn("11.8")[$ delta A_mu^A(x) = epsilon^B(x) tilde(F)_(B mu)^A[A, x](x) + partial_nu epsilon^B(x) tilde(K)_(B mu)^(A nu)[A, x](x) + ... ; $]

省略号再次代表含 $epsilon^A(x)$ 更高导数的项。重要的是 $delta A_mu^A$ 不依赖动力学场 $psi^i$，使 $A_mu^A$ 可以作为固定外部背景处理。

作用量在 $psi^i$ 与 $A_mu^A$ 同时变换下的变分由变分前者与后者贡献组成：$delta tilde(S) equiv delta_psi tilde(S) + delta_A tilde(S)$，其中

#eqn("11.9")[$ delta_A tilde(S) = integral d^D x (delta tilde(S))/(delta A_mu^A) (epsilon^B tilde(F)_(B mu)^A + partial_nu epsilon^B tilde(K)_(B mu)^(A nu) + ...) . $]

下一步移除背景。在此极限下，$delta_psi tilde(S)$ 按构造变为 $integral d^D x J_A^mu partial_mu epsilon^A$。为使至少当 $epsilon^A$ 为常数时 $delta tilde(S)$ 消失，必须存在局域函数 $R_A^mu[psi, x]$ 使得

#eqn("11.10")[$ ((delta tilde(S)\{psi, A\})/(delta A_mu^B(x)) tilde(F)_(A mu)^B[A, x](x))|_("vac") = partial_mu R_A^mu[psi, x](x) . $]

满足这一致性条件后，对任意 $epsilon^A(x)$ 有 $delta tilde(S) = 0$ 导致识别

#eqn("11.11")[$ J_A^mu[psi, x](x) = R_A^mu[psi, x](x) - ((delta tilde(S)\{psi, A\})/(delta A_nu^B(x)) tilde(K)_(A nu)^(B mu)[A, x](x))|_("vac") + ... . $]

方程（11.10）与（11.11）已构成推导诺特流的相当一般工具。不过基于背景规范不变性的方法可以进一步推广到更高阶张量背景场。为避免用额外指标弄乱形式体系，我满足于几个说明性例子，在 11.3.2 与 11.3.3 节给出。

#notebox[
  （11.10）与（11.11）所用记号针对我称为母对称性的对象。如果系统还拥有额外的子对称性集呢？按（11.2），子类型的局域化变换构成母类型所有局域化变换的子集。因此只需通过添加母对称性的背景规范场 $A_mu^A$ 来规范化母对称性。能够这样做是唯一需要作出的技术假定。于是子对称性也自动被规范化，无需任何额外规范场。这再次强调子对称性的冗余。特别地，背景规范化使恢复诺特流等价关系（11.5）成为可能；详细证明见 [1]。
]

== 11.3 例子

现在用几个例子说明上面发展的一般理论。选择它们主要因为它们与本书别处讨论的 EFT 相关。因此我不避讳展示一定细节。

=== 11.3.1 伽利略子对称性

考虑单个实相对论标量场 $phi$ 的一类理论，在伽利略子对称性

#eqn("11.12")[$ delta phi(x) = epsilon_1 + epsilon_2^mu x_mu $]

下不变。通过把常数参数换成任意函数 $epsilon_1 -> epsilon_1(x)$、$epsilon_2^mu -> epsilon_2^mu(x)$ 可以局域化。$epsilon_1$ 平移是母对称性。带参数 $epsilon_2^mu$ 的子对称性可以通过令 $epsilon_1(x) = epsilon_2^mu(x) x_mu$ 在局域上恢复。这是局域等价条件（11.2），其中 $f_mu(x) = x_mu$。可积条件（11.4）与流等价关系（11.5）于是转化为

#eqn("11.13")[$ J_(1 nu)^mu[phi, x] = partial_mu N_(nu)^(mu nu?)[phi, x] , quad J_(2 nu)^mu[phi, x](x) = x_nu J_1^mu[phi, x](x) - N_(nu)^mu[phi, x](x) . $]

有趣的是，这里函数集 $N_nu^mu[phi, x]$ 是首要对象，通过（11.13）确定两个流。

让我们显式看这如何运作。取（11.14）类型拉格朗日量类：

#eqn("11.14")[$ cal(L) = sum_(n=0)^D c_n cal(L)_("Gal")^((n)) + cal(L)_("int")(partial partial phi) . $]

这里 $cal(L)_("int")$ 是 $phi$ 二阶导数的任意函数，在（11.12）下明显不变。此外 $cal(L)_("Gal")^((n))$（$n = 0, ..., D$）是一组准不变伽利略子拉格朗日量，参见 10.3.2 节：

#eqn("11.15")[$ cal(L)_("Gal")^((n)) = epsilon^(mu_1 ... mu_n lambda_(n+1) ... lambda_D) epsilon^(nu_1 ... nu_n lambda_(n+1) ... lambda_D) phi (partial_(mu_1) partial_(nu_1) phi) ... (partial_(mu_n) partial_(nu_n) phi) . $]

容易通过计算作用量在平移 $phi(x) -> phi(x) + epsilon_1(x)$ 下的变分提取流 $J_1^mu$。用对称张量简写

#eqn("11.16")[$ X^(mu nu) equiv -sum_(n=0)^D (n + 1) c_n epsilon^(mu mu_2 ... mu_n lambda_(n+1) ... lambda_D) epsilon^(nu nu_2 ... nu_n lambda_(n+1) ... lambda_D) product_(i=2)^n (partial_(mu_i) partial_(nu_i) phi) , $]

流取紧凑形式

#eqn("11.17")[$ J_1^mu = X^(mu nu) partial_nu phi - partial_nu (partial cal(L)_("int"))/(partial(partial_mu partial_nu phi)) . $]

这与（11.13）中可积条件匹配，因为 $X^(mu nu)$ 明显散度为零，因此 $X^(mu nu) partial_nu phi = partial_nu(X^(mu nu) phi)$。由此得到

#eqn("11.18")[$ N_nu^mu = X^(mu nu) phi - (partial cal(L)_("int"))/(partial(partial_mu partial_nu phi)) , $]

而流 $J_(2 nu)^mu$ 由（11.13）第二关系给出。通过计算作用量在 $phi(x) -> phi(x) + epsilon_2^mu(x) x_mu$ 下的变分容易验证这一结果。

#example("11.1", [
  （11.14）类理论最简单的例子是自由无质量标量理论 $cal(L) = (1\/2)(partial_mu phi)^2$。这相当于 $c_1 = (-1)^D\/[2(D - 1)!]$ 并丢弃所有其他贡献于（11.14）的算符。由（11.16），这导致 $X^(mu nu) = 2 c_1 g^(mu nu) (-1)^D (D - 1)! = g^(mu nu)$。于是依次得到
  #eqn("11.19")[$ J_1^mu = partial^mu phi , quad N_nu^mu = delta_nu^mu phi , quad J_(2 nu)^mu = x_nu partial^mu phi - delta_nu^mu phi . $]
])

为说明背景规范化形式体系，需要规范化母对称性。最容易先对易准不变伽利略子项分部积分，使每个 $phi$ 因子至少带一个导数。然后只需把每个 $partial_mu phi$ 替换为 $D_mu phi equiv partial_mu phi - A_mu$。这给出规范化作用量

#eqn("11.20")[$ tilde(S)\{phi, A\} = -sum_(n=0)^D c_n epsilon^(mu_1 ... mu_n lambda_(n+1) ... lambda_D) epsilon^(nu_1 ... nu_n lambda_(n+1) ... lambda_D) integral d^D x D_(mu_1) phi(x) D_(nu_1) phi(x) product_(i=2)^n [partial_(mu_i) D_(nu_i) phi(x)] \
  quad + integral d^D x cal(L)_("int")(partial D phi)(x) . $]

它在同时规范变换 $delta phi(x) = epsilon_1(x)$ 与 $delta A_mu(x) = partial_mu epsilon_1(x)$ 下明显不变。后者对应于（11.8）中 $tilde(F)_(1 mu) = 0$、$tilde(K)_(1 nu)^(1 mu) = delta_nu^mu$；不存在含 $epsilon_1(x)$ 更高导数的项。一致性条件（11.10）由 $R^mu = 0$ 平凡满足，于是（11.11）给出

#eqn("11.21")[$ J_1^mu[phi, x](x) = -((delta tilde(S)\{phi, A\})/(delta A_mu(x)))|_("vac") . $]

稍加努力即可确信这恰好重现（11.17）。

为从同一规范化作用量提取子流 $J_(2 nu)^mu$，令 $epsilon_1(x) = epsilon_2^mu(x) x_mu$，这把 $A_mu$ 的变换规则变为

#eqn("11.22")[$ delta A_mu(x) = epsilon_(2 mu)(x) + x_nu partial_mu epsilon_2^nu(x) . $]

这与（11.8）中 $tilde(F)_(2 mu)^nu = g_mu^nu$、$tilde(K)_(2 alpha mu)^nu = delta_mu^nu x_alpha$ 匹配，于是（11.10）成为

#eqn("11.23")[$ partial_mu R_nu^mu[phi, x](x) = g_mu^nu ((delta tilde(S)\{phi, A\})/(delta A_mu(x)))|_("vac") = -J_(1 nu)^mu[phi, x](x) . $]

借助（11.13）第一关系，可见 $R_nu^mu = -N_nu^mu$ 是其解。主方程（11.11）于是给出与流等价关系一致即（11.13）第二恒等式的 $J_(2 nu)^mu$。

=== 11.3.2 时空平移与旋转

在只含标量场的相对论理论中，时空平移与旋转可以通过其在闵可夫斯基坐标上的作用实现：

#eqn("11.24")[$ x^mu -> x^mu + epsilon_1^mu + epsilon_2^(mu nu) x_nu . $]

矢量 $epsilon_1^mu$ 参数化无穷小平移，反对称张量 $epsilon_2^(mu nu)$ 参数化无穷小时空旋转。变换在场上诱导的演化形式（11.1）通过分别令#footnote[$delta_2 psi^i$ 中因子 $1\/2$ 是惯例，补偿固定 $alpha != beta$ 时分量 $epsilon_2^(alpha beta)$ 与 $epsilon_2^(beta alpha)$ 参数化同一变换。下面角动量张量 $M_(alpha beta)^mu$ 的推导假定其定义中通过（4.7）使用同一因子 $1\/2$。]

#eqn("11.25")[$ delta_1 psi^i = epsilon_1^mu F_mu^i = -epsilon_1^mu partial_mu psi^i , quad delta_2 psi^i = 1/2 epsilon_2^(mu nu) F_(mu nu)^i = epsilon_2^(mu nu) x_mu partial_nu psi^i $]

得到。平移与旋转通过（11.2）局域等价；后者可通过令

#eqn("11.26")[$ epsilon_1^mu(x) = 1/2 f_(alpha beta)^mu(x) epsilon_2^(alpha beta)(x) , quad f_(alpha beta)^mu(x) equiv delta_alpha^mu x_beta - delta_beta^mu x_alpha $]

从前者恢复。平移是母对称性，旋转是其子对称性。母对称性的诺特流是经典能量–动量（EM）张量 $T_nu^mu$，定义为

#eqn("11.27")[$ delta_1 S = integral d^D x T^(mu nu)[psi, x](x) partial_mu epsilon_(1 nu)(x) . $]

可积条件（11.4）左边于是成为

#eqn("11.28")[$ T^(mu nu) partial_mu f_(alpha beta nu) = T_(beta alpha) - T_(alpha beta) . $]

已知在纯标量理论中经典 EM 张量对称；下面我将用背景规范化方法证明。可积条件于是由 $N_(alpha beta)^mu = 0$ 满足。等价关系（11.5）又给出时空旋转的诺特流即角动量张量：

#eqn("11.29")[$ M_(alpha beta)^mu = f_(alpha beta nu)^mu T^(mu nu) = x_beta T_alpha^mu - x_alpha T_beta^mu . $]

这正是动量与角动量之间熟悉的关系。

#notebox[
  等价关系（11.29）不加额外限定不适用于含非零自旋场的理论。也就是说，在这类理论中，时空平移与旋转不自动局域等价。原因是带自旋场的分量在时空旋转下经历变换，而这不能对任何 $epsilon_1^mu(x)$ 选择由天真局域平移 $delta_1 psi^i(x) = -epsilon_1^mu(x) partial_mu psi^i(x)$ 重现。通过明智选择平移下的局域化变换可绕开问题。这里不发展一般理论，而用简单例子说明思想。
]

#example("11.2", [
  回想例子 4.3，那里引入了实标量场 $phi$ 与矢量场 $A_mu$ 的以下理论：
  #eqn("11.30")[$ cal(L) = A^mu partial_mu phi - 1/2 A_mu A^mu . $]
  我们发现该理论的经典 EM 张量不对称。不过可以通过考虑修改后的局域平移解决：
  #eqn("11.31")[$ delta_1 phi(x) = -epsilon_1^nu(x) partial_nu phi(x) , quad delta_1 A_mu(x) = -epsilon_1^nu(x) partial_nu A_mu(x) - A_nu(x) partial_mu epsilon_1^nu(x) . $]
  这由如下事实启发：在一般局域坐标变换下，$A_mu$ 应像协变矢量一样变换。诺特定理于是给出改进的离壳对称 EM 张量
  #eqn("11.32")[$ tilde(T)^(mu nu) = g^(mu nu) cal(L) + A^mu A^nu - (A^mu partial^nu phi + A^nu partial^mu phi) . $]
  处方（11.31）尽管存在矢量场，仍恢复时空平移与旋转的局域等价。也就是说，在（11.31）中代入 $epsilon_1^mu(x) = (1\/2) f_(alpha beta)^mu(x) epsilon_2^(alpha beta)$（常数 $epsilon_2^(alpha beta)$）得到
  #eqn("11.33")[$ delta_1 A_mu(x) arrow.r^(epsilon_1^mu(x) = epsilon_2^(mu nu) x_nu) epsilon_2^(alpha nu) x_alpha partial_nu A_mu(x) + epsilon_2^(mu nu) A_nu(x) . $]
  这正是 $A_mu$ 在时空旋转下应有的变换。于是可以通过使用（11.31）并补充（11.26）来同时局域化平移与旋转。由于 $tilde(T)^(mu nu)$ 对称，可积条件现在满足，我们通过把（11.29）替换为
  #eqn("11.34")[$ M_(alpha beta)^mu = x_beta tilde(T)_alpha^mu - x_alpha tilde(T)_beta^mu $]
  重现角动量张量。
])

现在在背景规范化形式体系中处理时空平移与旋转的关系。从规范化母对称性即时空平移开始。这相当于把平直闵可夫斯基时空提升为可能弯曲的时空流形。这里调用了附录 A 发展的微分几何语言有用，基本术语请参阅该附录。因此时空流形几何可由局域余标架（微分 1-形式基）$e_mu^(* alpha) equiv e_mu^(* alpha) dif x^mu$ 刻画#footnote[遵循 10.2.3 节引入的记号，用带下划线指标表示局域（余）标架中的分量。普通洛伦兹指标指一组局域时空坐标 $x^mu$。]。在无穷小坐标变换 $x^mu -> x^mu + epsilon_1^mu(x)$ 下，余标架的坐标分量变为

#eqn("11.35")[$ delta e_mu^(* alpha)(x) = -epsilon_1^nu(x) partial_nu e_mu^(* alpha)(x) - e_nu^(* alpha)(x) partial_mu epsilon_1^nu(x) . $]

若识别 $tilde(F)_(1 nu mu)^alpha = -partial_nu e_mu^(* alpha)$ 与 $tilde(K)_(1 lambda mu)^(alpha nu) = -delta_mu^nu e_lambda^(* alpha)$，这与（11.8）匹配。规范不变作用量 $tilde(S)\{psi, e^(ast)\}$ 通过把 $S\{psi\}$ 中的 $psi^i$ 导数替换为协变导数、把平直闵可夫斯基度规替换为时空度规 $g_(mu nu)(x) = g_(alpha beta) e_mu^(* alpha)(x) e_nu^(* beta)(x)$ 得到。适当体积元由余标架 $e_mu^(* alpha)(x)$ 作为矩阵的行列式构造。

最终想移除背景回到平直闵可夫斯基时空。假定后者由全局坐标 $x^mu$ 描述，其中分量 $e_mu^(* alpha)$ 为常数。那么一致性条件（11.10）由 $R_nu^mu = 0$ 满足，（11.11）约化为

#eqn("11.36")[$ T_nu^mu[psi, x](x) = e_nu^(* alpha)(x) ((delta tilde(S)\{psi, e^(ast)\})/(delta e_mu^(* alpha)(x)))|_("vac") . $]

现在假设手头理论只能通过时空度规 $g_(mu nu)$ 耦合到背景几何，即作用量 $tilde(S)\{psi, e^(ast)\}$ 仅通过 $g_(mu nu)$ 依赖 $e_mu^(* alpha)$。这是上面暗示的更高阶张量背景例子。于是作用量变分（11.9）替换为

#eqn("11.37")[$ delta_g tilde(S) = integral d^D x (delta tilde(S))/(delta g_(mu nu)) (-epsilon_1^lambda partial_lambda g_(mu nu) - g_(lambda nu) partial_mu epsilon_1^lambda - g_(mu lambda) partial_nu epsilon_1^lambda) . $]

在平直闵可夫斯基背景上，由于 $partial_lambda g_(mu nu)|_("vac") = 0$，这对常数 $epsilon_1^lambda$ 自动消失。EM 张量于是识别为

#eqn("11.38")[$ T^(mu nu)[psi, x](x) = 2 ((delta tilde(S)\{psi, g\})/(delta g_(mu nu)(x)))|_("vac") . $]

这是希尔伯特 EM 张量。若理论洛伦兹不变且只含标量场，总可以用度规 $g_(mu nu)$ 耦合到时空背景。同时标量场保持变换规则 $delta_1 psi^i(x) = -epsilon_1^mu(x) partial_mu psi^i(x)$。这保证经典与希尔伯特 EM 张量一致，并表明经典 EM 张量必然对称。

#notebox[
  带自旋场的理论可以以不同方式耦合到背景几何，取决于如何处理场的自旋指标。让我用矢量场 $A_mu$ 说明。已经提到的一种可能是把它当作协变矢量，在一般坐标变换下通过（11.31）第二关系变换。于是可以构造一般协变作用量 $tilde(S)\{A, g\}$，只通过度规依赖背景。所得 EM 张量（11.38）对称。\
  另一方面，可以把场投影到局域标架 $e_alpha^mu$ 并视 $A_alpha equiv e_alpha^mu A_mu$ 为一组时空标量。这对应于保持局域平移下的天真变换 $delta A_alpha(x) = -epsilon_1^mu(x) partial_mu A_alpha(x)$。此时规范化作用量 $tilde(S)\{A, e^(ast)\}$ 可能显式依赖局域标架。于是必须用（11.36）而非（11.38）。这给出不一定对称的经典 EM 张量。\
  一般寓意是：不同规范化对称性选择可能导致诺特流不同表达式。这相当于局域化对称变换（11.7）的不同选择。所得替代诺特流之间只相差在壳消失的项，至多相差不可避免的离壳散度为零贡献的不确定性。
]

有了 EM 张量，可以提取任何可由时空平移局域重现的子对称性的诺特流（例如见 [2] 14.3 节）。考虑由矢量场 $xi^mu(x)$ 生成的单参数对称群。带参数 $epsilon_2(x)$ 的相应局域变换可以写成 $x^mu -> x^mu + epsilon_1^mu(x)$，其中 $epsilon_1^mu(x) = epsilon_2(x) xi^mu(x)$。这把（11.35）变为

#eqn("11.39")[$ delta e_mu^(* alpha) = -epsilon_2 (xi^nu partial_nu e_mu^(* alpha) + e_nu^(* alpha) partial_mu xi^nu) - xi^nu e_nu^(* alpha) partial_mu epsilon_2 , $]

由此提取 $tilde(F)_(2 mu)^alpha = -(xi^nu partial_nu e_mu^(* alpha) + e_nu^(* alpha) partial_mu xi^nu)$ 与 $tilde(K)_(2 mu)^(alpha nu) = -delta_mu^nu xi^lambda e_lambda^(* alpha)$。一致性条件（11.10）于是归结为

#eqn("11.40")[$ partial_mu R^mu = -T^(mu nu) partial_mu xi_nu = -1/2 T^(mu nu) (partial_mu xi_nu + partial_nu xi_mu) . $]

最后一步假定 $T^(mu nu)$ 对称，现在我们知道当 $tilde(S)\{psi, e^(ast)\}$ 仅通过度规依赖余标架时这是保证的。但若 $xi^mu(x)$ 实际生成平直闵可夫斯基时空的对称性，$partial_mu xi_nu + partial_nu xi_mu$ 必须由基灵方程（A.92）消失。于是（11.10）由 $R^mu = 0$ 满足，（11.11）立即给出

#eqn("11.41")[$ J^mu[psi, x](x) = T^(mu nu)[psi, x](x) xi_nu(x) . $]

这尤其证实了（11.34）中预期的希尔伯特 EM 张量与角动量张量之间的一般关系。

=== 11.3.3 伽利略不变性

前两个例子在精神上是相对论性的。因此让我们再看一个内禀非相对论例子。考虑复薛定谔场 $psi(bold(x), t)$ 的理论，其激发是质量为 $m$ 的非相对论粒子。假设理论在空间平移以及场相位变换的内部 $U(1)$ 群下不变。这些对称性分别作用于空间坐标 $bold(x)' = bold(x) + bold(epsilon)$ 与场 $psi' = e^(i alpha) psi$，因而对应于

#eqn("11.42")[$ delta_1 psi(bold(x), t) = i alpha psi(bold(x), t) - bold(epsilon) dot nabla psi(bold(x), t) . $]

最后，初等量子力学众所周知自由粒子薛定谔方程在伽利略推动下不变：

#eqn("11.43")[$ psi'(bold(x)', t) = psi'(bold(x) + bold(v) t, t) = exp[i m (bold(v) dot bold(x) + 1/2 bold(v)^2 t)] psi(bold(x), t) . $]

这里 $bold(v)$ 是推动速度，扮演变换参数角色。假设（11.43）下的不变性被我们可能相互作用的非相对论场论继承。无穷小伽利略推动的演化形式为

#eqn("11.44")[$ delta_2 psi(bold(x), t) = i m bold(v) dot bold(x) psi(bold(x), t) - t bold(v) dot nabla psi(bold(x), t) . $]

如果令

#eqn("11.45")[$ alpha(bold(x), t) = m bold(x) dot bold(v)(bold(x), t) , quad bold(epsilon)(bold(x), t) = t bold(v)(bold(x), t) , $]

这可以局域地作为空间平移与相位变换的组合恢复。因此在这种情况下，空间平移与内部 $U(1)$ 的组合是母对称性，而伽利略推动是其子对称性。其余遵循熟悉模式。可积条件（11.4）要求存在场及其导数的局域函数 $N^(mu r)[psi, bold(x), t]$ 使得

#eqn("11.46")[$ m J^r + T^(0 r) = partial_mu N^(mu r) , $]

其中 $J^mu$ 是内部 $U(1)$ 对称性的流。一般等价关系（11.5）于是给出对应于伽利略推动的流 $B^(mu r)$：

#eqn("11.47")[$ B^(mu r) = m x^r J^mu + t T^(mu r) - N^(mu r) . $]

若 $N^(mu r)$ 碰巧为零，可积条件（11.46）就归结为 $T^(0 r) = -m J^r$。除两个流定义中的符号约定外，这是动量与速度之间通常的非相对论关系。此外（11.47）将意味着 $B^(0 r) = m x^r J^0 + t T^(0 r) = m (x^r J^0 - t J^r)$。这把众所周知的事实——质量为 $m$ 的粒子伽利略推动的守恒电荷是 $m bold(x) - bold(p) t$——推广到场论，其中 $bold(p)$ 是粒子动量。$N^(mu r)$ 是否实际为零或在什么条件下为零，需要逐案考察。

一旦考虑背景规范化，伽利略不变性的故事就变得非常有趣且非平凡。我们需要同时规范化空间平移、伽利略推动与内部 $U(1)$ 相位变换。由于伽利略推动是子对称性，我们主要想规范化空间平移与内部 $U(1)$。它们的作用不能像洛伦兹不变场论那样平凡分离。也就是说，规范化平移必须以重现（11.43）的方式影响薛定谔场的相位。

结果表明，完成任务的最小设置包括背景空间度规 $g_(r s)(bold(x))$ 与 $U(1)$ 对称性的规范场 $A_mu(bold(x))$ [3]。在无穷小局域平移 $bold(x)' = bold(x) + bold(epsilon)(bold(x), t)$ 与参数为 $alpha(bold(x), t)$ 的 $U(1)$ 变换组合下，背景场变化为

#eqn("11.48")[$ & delta g_(r s)(bold(x)) = -epsilon^u(bold(x)) partial_u g_(r s)(bold(x)) \
  & quad - g_(u s)(bold(x)) partial_r epsilon^u(bold(x)) - g_(r u)(bold(x)) partial_s epsilon^u(bold(x)) , \
  & delta A_0(bold(x)) = partial_0 alpha(bold(x)) - epsilon^u(bold(x)) partial_u A_0(bold(x)) \
  & quad - A_u(bold(x)) partial_0 epsilon^u(bold(x)) , \
  & delta A_r(bold(x)) = partial_r alpha(bold(x)) - epsilon^u(bold(x)) partial_u A_r(bold(x)) \
  & quad - A_u(bold(x)) partial_r epsilon^u(bold(x)) - m g_(r s)(bold(x)) partial_0 epsilon^s(bold(x)) . $]

前两行取预期形式。真正唯一非平凡成分是（11.48）第三行最后一项，它依赖质量参数 $m$。这反映空间平移与伽利略推动在薛定谔场上的实现是中心扩张的，$m$ 扮演中心电荷角色。相关非相对论时空几何称为牛顿–嘉当几何。关于牛顿–嘉当时空中非相对论场论的更多细节见 [4, 5]，关于非相对论几何更广泛背景见 [6]。

薛定谔场本身的局域化变换由（11.42）给出。把它与（11.48）结合，就立即用规范化作用量 $tilde(S)\{psi, g, A\}$ 生成所有对称性的诺特流。第一，$U(1)$ 对称性的流由（11.21）的平凡修改给出：

#eqn("11.49")[$ J^mu[psi, bold(x)](bold(x)) = -((delta tilde(S)\{psi, g, A\})/(delta A_mu(bold(x))))|_("vac") , $]

其中“vac”现在表示把 $g_(r s)$ 设为平直欧几里得度规 $delta_(r s)$、$A_mu$ 设为零。接下来是 EM 张量。按（11.27），在（含时）空间坐标变换不变性下可访问的唯一分量是

#eqn("11.50")[$ T^(0 r)[psi, bold(x)](bold(x)) = m ((delta tilde(S)\{psi, g, A\})/(delta A_r(bold(x))))|_("vac") , quad T^(r s)[psi, bold(x)](bold(x)) = 2 ((delta tilde(S)\{psi, g, A\})/(delta g_(r s)(bold(x))))|_("vac") . $]

注意（11.49）与（11.50）一起意味着动量密度与粒子数流之间的关系 $T^(0 r) = -m J^r$。这对应于 $N^(mu r)$ 消失的（11.46）。背景规范不变性给出比原物理对称性更强的诺特流约束，可能令人惊讶。毕竟背景规范不变性本身只是编码对称性后果的便利工具。不过回想伽利略变换在薛定谔场上的实现是中心扩张的。这一障碍使对称性规范化非平凡。最终是规范化可能的假定负责 $N^(mu r)$ 消失。这不增加新物理，而是约束背景规范化程序可应用的理论类。

接下来，伽利略推动的流 $B^(mu r)$ 可以通过使用（11.9）以及 $delta_psi tilde(S) = integral d^D x B_r^mu partial_mu v^r$ 识别。把（11.45）代入（11.48），发现一致性条件（11.10）由 $R_r^mu = 0$ 满足。这通过（11.11）导致

#eqn("11.51")[$ & B^(0 r)[psi, bold(x)](bold(x)) = -m x^r ((delta tilde(S)\{psi, g, A\})/(delta A_0(bold(x))))|_("vac") \
  & quad + m t ((delta tilde(S)\{psi, g, A\})/(delta A_r(bold(x))))|_("vac") , \
  & B^(r s)[psi, bold(x)](bold(x)) = -m x^s ((delta tilde(S)\{psi, g, A\})/(delta A_r(bold(x))))|_("vac") \
  & quad + 2 t ((delta tilde(S)\{psi, g, A\})/(delta g_(r s)(bold(x))))|_("vac") . $]

利用（11.49）与（11.50）可把它们合并为 $B^(mu r) = m x^r J^mu + t T^(mu r)$，这正是（11.47）去掉 $N^(mu r)$ 项。这与上面结论一致：规范化作用量 $tilde(S)\{psi, g, A\}$ 在（11.48）下不变的假定导致 $N^(mu r) = 0$。

=== 11.3.4 改变背景：磁平移

本章讨论从宣布某些对称性存在及其局域化开始。不过也可以采取相反进路。假设先验知道背景规范场类型以及使作用量 $tilde(S)\{psi, A\}$ 不变的局域变换。那么可以把原对称性识别为保持平凡背景的规范变换子集。

#example("11.3", [
  回想 11.3.1 节伽利略子对称性。在所有规范变换 $A_mu(bold(x)) -> A_mu(bold(x)) + partial_mu epsilon(bold(x))$ 中，只有那些常数 $epsilon$ 的变换保持背景，在此情形与 $A_mu(bold(x))$ 的具体选择无关。常数 $epsilon$ 恰好对应于平移对称性，作用于伽利略子标量场 $phi$。
])

#example("11.4", [
  对整数自旋场的相对论理论，可以把一般时空度规 $g_(mu nu)(x)$ 当作背景。保持这种背景的局域一般坐标变换集合对应于其等距群的（连续部分）（必要数学背景见附录 A.6.2）。对平直闵可夫斯基时空，这只是庞加莱群，这来自例子 A.15 的平凡修改。注意选择背景几何不等价于像（11.36）可能天真提示的那样固定余标架 $e_mu^(* alpha)$。原因是给定时空流形的余标架不唯一确定。这强调有必要仔细识别适合给定时空对称性并唯一表示时空背景的几何数据。
])

一旦有了规范化作用量 $tilde(S)\{psi, A\}$，就可以用它研究非平凡背景上的物理。确实，$tilde(S)\{psi, A\}$ 在局域化对称变换下变分为零是对任何 $A_mu^A$ 选择都成立的精确陈述。对动力学场 $psi^i$ 施加运动方程相当于令 $delta_psi tilde(S) = 0$，这把（11.9）变为广义“守恒律”：

#eqn("11.52")[$ integral d^D x (delta tilde(S))/(delta A_mu^A) (epsilon^B tilde(F)_(B mu)^A + partial_nu epsilon^B tilde(K)_(B mu)^(A nu) + ...)|_("on-shell") = 0 . $]

要使其成为真正散度型守恒律，所选背景必须具有某些对称性。不过这可能不同于最初通过引入 $A_mu^A$ 规范化的对称性。

我将从 $d = 3$ 空间维伽利略不变性出发，用有趣例子说明。平直非相对论时空对应于 $g_(r s) = delta_(r s)$、$A_mu = 0$。保持此背景的唯一（11.48）类型无穷小变换是欧几里得平移与旋转、伽利略推动以及内部 $U(1)$ 变换的线性组合。这不显然但容易验证。

现在通过引入均匀磁场 $bold(B)$ 改变背景。这样的均匀背景场应保持某种平移不变性概念。然而由于磁场矢势 $bold(A)(bold(x))$ 依赖坐标，这不能是天真的欧几里得平移。细节取决于规范选择；我采用对称规范 $bold(A)(bold(x)) = (bold(B) times bold(x))\/2$。如果平移伴随局域 $U(1)$ 变换，平移不变性可以挽救。用薛定谔场 $psi(bold(x), t)$ 表示，这个所谓磁平移对称性取形式

#eqn("11.53")[$ psi'(bold(x)', t) = psi'(bold(x) + bold(epsilon), t) = exp[i/2 bold(epsilon) dot (bold(x) times bold(B))] psi(bold(x), t) . $]

这种扭曲平移对称性的一个显著后果是其生成元 $P_r$ 的分量不再彼此对易。容易检查它们满足交换关系 $[P_r, P_s] = -i epsilon_(r s u) B^u Q$，其中 $Q$ 是 $U(1)$ 对称性的生成元。

磁平移对称性（11.53）可以通过把 $bold(epsilon)$ 提升为时空坐标函数并令

#eqn("11.54")[$ psi'(bold(x) + bold(epsilon)(bold(x)), t) = exp[-i bold(epsilon)(bold(x)) dot bold(A)(bold(x))] psi(bold(x), t) $]

局域化，其中 $bold(A)(bold(x))$ 现在是变量 $A_mu(bold(x))$ 的空间部分。在无穷小层次，这等价于（11.42）取 $alpha(bold(x)) = -bold(epsilon)(bold(x)) dot bold(A)(bold(x))$。遵循与 11.3.3 节相同推理，我们得到 EM 张量的修改关系：

#eqn("11.55")[$ T^(0 r)[psi, bold(x)](bold(x)) = -m J^r[psi, bold(x)](bold(x)) - 2 A_r(bold(x)) J^0[psi, bold(x)](bold(x))|_("vac") , \
  quad T^(r s)[psi, bold(x)](bold(x)) = 2 ((delta tilde(S)\{psi, g, A\})/(delta g_(r s)(bold(x))))|_("vac") - 2 A_s(bold(x)) J^r[psi, bold(x)](bold(x))|_("vac") , $]

这推广（11.50）到均匀磁背景。这里“vac”指背景矢势 $A_mu(bold(x))|_("vac") = (1\/2) delta_mu^r epsilon_(r s u) B^s x^u$。$J^mu[psi, bold(x)]$ 的分量仍由（11.49）给出。

磁平移以非常非平凡的方式说明了第 4 章与本章引入的许多概念。在磁背景上，薛定谔场拉格朗日量显式依赖时空坐标，却拥有非平凡平移对称性概念。无穷小平移李代数中心扩张。通过引入空间度规并允许背景场按（11.48）变换，平移对称性可以与内部 $U(1)$ 对称性同时规范化。这允许识别（11.55）所示 EM 张量与 $U(1)$ 对称性诺特流之间的非平凡关系。

== 11.4 应用于南部–戈尔德斯通玻色子的散射

现在回到 10.3.3 节的承诺。那里我暗示 DBI 与伽利略子理论中 NG 玻色子散射振幅的增强软极限来自扩展对称性的存在。现在我们有理解原因所需的一切。本节材料大体遵循 [7]。

=== 11.4.1 伽利略子理论

从较简单的伽利略子理论开始，回想 11.3.1 节关于伽利略子对称性的讨论。在任何具有伽利略子对称性的平移不变理论中，母流 $J_1^mu[phi]$ 不显式依赖坐标。由（11.13）可积条件，局域函数 $N_nu^mu[phi]$ 也如此。遵循 10.1 节哲学，现在考虑任意散射过程 $alpha -> beta$。利用平移性质 $J_1^mu[phi](x) = e^(i P dot x) J_1^mu[phi](0) e^(-i P dot x)$ 以及类似 $N_nu^mu[phi](x) = e^(i P dot x) N_nu^mu[phi](0) e^(-i P dot x)$，推出

#eqn("11.56")[$ chevron.l beta|J_(1 nu)^mu[phi](0)|alpha chevron.r = -i p_mu chevron.l beta|N_nu^mu[phi](0)|alpha chevron.r , $]

其中 $p_mu equiv p_(alpha mu) - p_(beta mu)$。

极点学一般规则要求当 $p^mu$ 接近无质量粒子质量壳时，矩阵元 $chevron.l beta|J_(1 nu)^mu[phi](0)|alpha chevron.r$ 发展出极点。这对应于发射动量为 $p$ 的 NG 玻色子，并允许提取壳上散射振幅 $cal(A)_(alpha -> beta + pi(bold(p)))$；参见（10.1）。不过同样推理也可应用于算符 $N_nu^mu[phi]$，导致

#eqn("11.57")[$ chevron.l beta|N_nu^mu[phi](0)|alpha chevron.r = chevron.l 0|N_nu^mu[phi](0)|pi(bold(p)) chevron.r_("off") 1/p^2 cal(A)_(alpha -> beta + pi(bold(p))) + R_(beta alpha nu)^mu(bold(p)) , $]

其中 $R_(beta alpha nu)^mu(bold(p))$ 按定义无极点。把它与（11.56）结合，发现 $R_(beta alpha nu)^mu(bold(p))$ 与（10.1）中函数 $R_(beta alpha)^mu$ 之间的关系：

#eqn("11.58")[$ R_(beta alpha nu)^mu(bold(p)) = -i p_mu R_(beta alpha nu)^mu(bold(p)) . $]

由（10.2）最终得到壳上振幅的显式表达式：

#eqn("11.59")[$ cal(A)_(alpha -> beta + pi(bold(p))) = 1/F p_mu p_nu R_(beta alpha nu)^(mu nu)(bold(p)) , $]

其中 $F$ 由 $chevron.l 0|J_1^mu[phi](0)|pi(bold(p)) chevron.r = i p_("on")^mu F$ 确定，$p_("on")^mu equiv (abs(bold(p)), bold(p))$。

一般关系（10.2）允许在函数 $R_(beta alpha)^mu$ 于软极限 $p^mu -> 0$ 保持正则时断言阿德勒零点存在。正如从第 10 章所知，确保这一点的充分条件是流 $J_1^mu[phi]$ 中没有双线性算符。这自动转化为 $N_nu^mu[phi]$ 中没有双线性算符。于是由（11.59）无须进一步假定即可得出结论：在软极限下，伽利略子理论中的散射振幅至少以动量二次方消失。换言之，伽利略子理论中散射振幅的软极限以软缩放参数 $sigma = 2$ 增强。

=== 11.4.2 具有广义平移对称性的理论

在伽利略子理论上热身之后，现在可以把上述论证推广到更广泛的理论类。为记号简单，把讨论限制在单个 NG 场 $phi$ 的洛伦兹不变理论，它们在常数平移 $phi -> phi + epsilon$ 下不变 [7]。关于在时空平移但仅空间旋转下不变理论的进一步推广见 [8]。多味 NG 玻色子理论的推广大概存在，但据我所知文献中尚未算出。

假设除常数平移对称性外，理论还在如下类型广义平移下不变：

#eqn("11.60")[$ delta phi(x) = epsilon [f(x) + Phi[phi, x](x)] . $]

这里 $f(x)$ 假定是时空坐标的 $ "deg" f equiv n >= 1$ 次多项式函数。局域算符 $Phi[phi, x]$ 也可能显式依赖坐标，但要求是 $x^mu$ 的低于 $n$ 次多项式。这类对称性的例子包括 DBI 理论对称性（10.51）与特殊伽利略子对称性（10.56）。

现在局域化（11.60）并把它当作场的广义坐标依赖平移，即 $delta phi(x) = tilde(epsilon)[phi, x](x)$，其中 $tilde(epsilon)[phi, x](x) equiv epsilon(x) {f(x) + Phi[phi, x](x)}$。相应作用量变分为

#eqn("11.61")[$ delta S = integral d^D x J_1^mu[phi](x) {epsilon(x) partial_mu [f(x) + Phi[phi, x](x)] + [f(x) + Phi[phi, x](x)] partial_mu epsilon(x)} , $]

其中 $J_1^mu[phi]$ 是常数平移对称性的母流。使（11.60）真正是作用量对称性所需可积条件为

#eqn("11.62")[$ J_1^mu[phi](x) partial_mu [f(x) + Phi[phi, x](x)] = partial_mu N^mu[phi, x](x) . $]

不同于母流 $J_1^mu[phi]$，局域函数 $N^mu[phi, x]$ 可能显式依赖坐标。然而为使（11.62）成立，$N^mu[phi, x]$ 关于 $x^mu$ 的多项式次数至多为 $partial_mu f(x)$ 的次数，即 $n - 1$。

下一步把（11.62）改写成

#eqn("11.63")[$ J_1^mu[phi] partial_mu f = Phi[phi, x] partial_mu J_1^mu[phi] - [partial_mu Phi[phi, x]] J_1^mu[phi] - partial_mu N^mu[phi, x] equiv Phi[phi, x] partial_mu J_1^mu[phi] + partial_mu M^mu[phi, x] . $]

场及其导数的新局域函数 $M^mu[phi, x]$ 在时空坐标中多项式次数仍至多 $n - 1$。它满足平移性质 $M^mu[phi, x](x) = e^(i P dot x) M^mu[phi, x](0) e^(-i P dot x)$，右边场在原点取值但显式坐标依赖保留。对这个算符应用极点学规则，类比（11.57）得到

#eqn("11.64")[$ chevron.l beta|M^mu[phi, x](0)|alpha chevron.r = chevron.l 0|M^mu[phi, x](0)|pi(bold(p)) chevron.r_("off") 1/p^2 cal(A)_(alpha -> beta + pi(bold(p))) + R_(beta alpha M)^mu(x, bold(p)) . $]

余函数 $R_(beta alpha M)^mu(x, bold(p))$ 的坐标依赖完全来自 $M^mu[phi, x](0)$ 的坐标依赖。因此 $R_(beta alpha M)^mu(x, bold(p))$ 是坐标的多项式函数，次数至多 $n - 1$。

关键观察是：由于流守恒，算符 $Phi[phi, x] partial_mu J_1^mu[phi]$ 在任何初末态 $|alpha chevron.r$ 与 $|beta chevron.r$ 之间的在壳矩阵元消失。结合（11.63）与（11.64），于是得到余函数约束，推广（11.58）：

#eqn("11.65")[$ R_(beta alpha)^mu(bold(p)) partial_mu f(x) = -i p_nu R_(beta alpha M)^(nu mu)(x, bold(p)) + partial_nu R_(beta alpha M)^(nu mu)(x, bold(p)) . $]

为理解此恒等式含义，把 $R_(beta alpha)^mu(bold(p))$ 与 $R_(beta alpha M)^mu(x, bold(p))$ 展开为 $p^mu$ 的形式幂级数。分别把它们在 $p^mu$ 中 $k$ 阶系数记作 $a_k$ 与 $b_k(x)$，把（11.65）符号化写成

#eqn("11.66")[$ a_k dot partial f(x) tilde.eq b_(k-1)(x) + partial dot b_k(x) . $]

这必须作为坐标多项式函数之间的等式成立。现在反复使用对所有 $k$ 有 $"deg" b_k(x) <= n - 1$ 这一事实。令 $k = 0$，推出 $a_0 = 0$，同时 $partial dot b_0(x) = 0$，这意味着 $b_0(x)$ 为常数，$"deg" b_0(x) = 0$。对 $n >= 2$，接下来取（11.66）的 $k = 1$。这只有在 $a_1 = 0$ 且同时 $partial dot b_1(x) tilde.eq -b_0(x)$ 时成立，即 $"deg" b_1(x) <= 1$。归纳可得对任何 $k <= n - 1$，有 $a_k = 0$ 且同时 $"deg" b_k(x) <= k$。

主要结论是：对（11.60）类型且 $"deg" f(x) = n$ 的广义平移对称性，$R_(beta alpha)^mu(bold(p))$ 的级数展开在能量–动量 $n$ 阶开始。由（10.2），理论散射振幅的软极限于是以软次数 $sigma = n + 1$ 增强。这尤其证实 DBI 理论 $sigma = 2$、特殊伽利略子理论 $sigma = 3$。

== 参考文献

#refs[
#ref(1)[T. Brauner, Phys. Scr. 95, 035004 (2020). https://doi.org/10.1088/1402-4896/ab50a5]
#ref(2)[C.P. Burgess, *Introduction to Effective Field Theory* (Cambridge University Press, Cambridge, 2021). https://doi.org/10.1017/9781139048040]
#ref(3)[D.T. Son, M. Wingate, Ann. Phys. 321, 197 (2006). https://doi.org/10.1016/j.aop.2005.11.001]
#ref(4)[M. Geracie, D.T. Son, C. Wu, S.F. Wu, Phys. Rev. D91, 045030 (2015). https://doi.org/10.1103/PhysRevD.91.045030]
#ref(5)[K. Jensen, SciPost Phys. 5, 011 (2018). https://doi.org/10.21468/SciPostPhys.5.1.011]
#ref(6)[E. Bergshoeff, J. Figueroa-O’Farrill, J. Gomis, SciPost Phys. Lect. Notes 69, (2023). https://doi.org/10.21468/SciPostPhysLectNotes.69]
#ref(7)[C. Cheung, K. Kampf, J. Novotný, C.H. Shen, J. Trnka, J. High Energy Phys. 02, 020 (2017). https://doi.org/10.1007/JHEP02(2017)020]
#ref(8)[M.A. Mojahed, T. Brauner, J. High Energy Phys. 03, 086 (2022). https://doi.org/10.1007/JHEP03(2022)086]
]