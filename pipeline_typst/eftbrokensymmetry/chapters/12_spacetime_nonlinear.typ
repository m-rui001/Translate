#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第12章　时空对称性的非线性实现

在本书第三部分，我假定无论系统完整对称性如何，只有内部对称性自发破缺。此外，我只考虑了底层时空对称性的两种可能。对非相对论系统，假定时空平移与空间旋转不变性；这种对称性有时称为亚里士多德对称性。对相对论系统，亚里士多德对称性通过添加洛伦兹推动不变性变为庞加莱对称性。只要不自发破缺，这两种时空对称性都容易实现。时空平移不变性通过要求理论拉格朗日量密度不显式依赖时空坐标来保证。空间或时空旋转不变性可以通过普通张量演算适当缩并指标保证。

当时空对称性自发破缺，或存在不同于庞加莱或亚里士多德的时空对称性时，情况变得微妙。已知事实上存在多个数学上一致的运动学群，包括时空平移、空间旋转与推动 [1]。这里我将特别考虑与许多非相对论系统 EFT 相关的伽利略对称性。由于伽利略群的数学结构，其表示论因而伽利略不变作用量的构造高度非平凡。关于其他可能非洛伦兹运动学及相关时空几何的概述见 [2]。

破缺时空对称性的 EFT 在宇宙学中有自然应用。为使下面发展的方法论在那里也有用，我将破例并最初允许定义在一般时空流形上的理论。需要对时空流形作一些简化假定，但只在需要时引入。否则，破缺时空对称性 EFT 构造的一般哲学与第三部分相同。本章从分类时空对称性的可能非线性实现开始。在第 13、14 章，我将利用结果构建有效作用量。遗憾的是，没有像第 8 章内部对称性那样的一般显式有效拉格朗日量表达式。因此我不得不概述基本算法并研究一些说明性例子。

== 12.1 内部对称性非线性实现的回顾

本章材料与第 7 章密切平行，建议读者在继续前回顾第 7 章。为强调基本逻辑，让我至少简要总结第 7 章所走步骤。

我们利用了如下事实：4.1.1 节意义的内部对称性是只作用于场而保持时空坐标不变的点变换。这允许把分类内部对称性所有非线性实现的问题作几何重新表述。也就是说，如果场取值于流形 $M$，那么在场上实现内部对称群 $G$ 相当于定义 $G$ 在 $M$ 上的作用。虽然假定对称群的作用全局存在于整个流形 $M$ 上，其显式表达式需要一组局域坐标。因此所有依赖特定坐标选择的陈述若无额外限定，只在局域坐标片有效。

我们从选取点 $psi_0 in M$ 开始#footnote[第 7 章使用符号 $x_0$ 而非 $psi_0$，现在把 $x_0$ 保留给时空流形上的参考点。]。$G$ 中把 $psi_0$ 映到自身的元素构成的子群 $H_(psi_0)$ 称为其各向同性群。只要 $H_(psi_0)$ 紧致，$M$ 上就存在局域坐标 $(pi^a, chi^rho)$，使得 $psi_0$ 对应于 $pi^a = chi^rho = 0$，且 $H_(psi_0)$ 分别线性地作用于 $pi^a$ 与 $chi^rho$。此外，点集 $(pi^a, 0)$ 张成 $M$ 的一个子流形，等价于陪集空间 $G\/H_(psi_0)$。这使 $pi^a$ 可以编码为 $H_(psi_0)$ 在 $G$ 中相应左陪集的唯一代表元 $U(pi)$。代表元可选得使点 $psi_0$ 映射到 $U(0) = e$。此外，各向同性群 $H_(psi_0)$ 在 $pi^a$ 上的线性表示由伴随作用 $U(pi) -> h U(pi) h^(-1)$（$h in H_(psi_0)$）实现。总之，$G$ 在 $M$ 上以标准坐标 $(pi^a, chi^rho)$ 的作用由代表元 $U(pi)$ 的选择与 $H_(psi_0)$ 在 $chi^rho$ 上的线性表示选择固定。

用物理术语，每个点 $psi_0 in M$ 定义自发对称破缺（SSB）序参量的特定值。各向同性群 $H_(psi_0)$ 对应于 $G$ 的未破缺子群。一旦看作从时空到 $M$ 的映射，$pi^a$ 就成为 SSB 蕴含的南部–戈尔德斯通（NG）场，而 $chi^rho$ 通常称为物质场。相同对称破缺模式 $G -> H$ 可能由不同序参量因而在不同靶流形 $M$ 上实现。不过这只影响所存在物质场的数目与类型。NG 场明确地识别为陪集空间 $G\/H$ 上的坐标，并与破缺对称性的生成元一一对应。

现在转向时空对称性，我们可以非常紧密地遵循内部对称性非线性实现的数学构造。只需引入一个重要修改，考虑场与坐标的区别。然而映射到 SSB 与 NG 玻色子的物理概念将更加错综复杂。

== 12.2 作为点变换的时空对称性

考虑一组生活于 $D$ 维时空流形 $Ｍ$ 上的玻色子场 $psi^i$ 的理论。暂时方便地把 $psi^i$ 与时空坐标 $x^mu$ 同等对待，作为张成乘积流形 $cal(M) times M$ 的独立变量。这允许把时空对称性（4.1.1 节意义）的作用看作 $cal(M) times M$ 上点变换的特例。可视化见图 12.1。形式上，时空对称群 $G$ 在 $cal(M) times M$ 上的作用构成一组映射 $T_g$，或等价地函数 $F^i$ 与 $X^mu$，使得

#eqn("12.1")[$ T_g : (psi^i, x^mu) -> (psi'^i, x'^mu) equiv (F^i(psi, x, g), X^mu(x, g)) , quad g in G . $]

函数 $F^i$ 与 $X^mu$ 不能任意选择，而必须尊重 $G$ 的结构。第一，单位元 $e in G$ 必须由恒等变换实现：

#eqn("12.2")[$ T_e = "id" quad <==> quad F^i(psi, x, e) = psi^i , quad X^mu(x, e) = x^mu . $]

第二，群乘法律要求对任意 $g_1, g_2 in G$：

#eqn("12.3")[$ T_(g_1 g_2) = T_(g_1) compose T_(g_2) quad <==> quad F^i(psi, x, g_1 g_2) = F^i(F(psi, x, g_2), X(x, g_2), g_1) , quad X^mu(x, g_1 g_2) = X^mu(X(x, g_2), g_1) . $]

最后，对任意 $g in G$，映射 $T_(g^(-1))$ 必须是 $T_g$ 的逆：

#eqn("12.4")[$ T_(g^(-1)) = (T_g)^(-1) quad <==> quad F^i(F(psi, x, g), X(x, g), g^(-1)) = psi^i , quad X^mu(X(x, g), g^(-1)) = x^mu . $]

（12.1）中 $psi'^i = F^i(psi, g)$、$X^mu(x, g) = x^mu$ 的特殊情形对应于内部对称性#footnote[严格说来，我先前对时空对称性的定义包括 $X^mu(x, g) != x^mu$ 至少对某些 $x in cal(M)$ 成立的假定。不过该假定在当前语境无关紧要。把这里发展的形式体系看作对本书第三部分的推广而非修改会更方便。]。另一个特殊情形是纯时空变换，其中对所有 $psi in cal(M)$、$x in M$ 有 $F^i(psi, x, g) = psi^i$。由（12.2）–（12.4）中函数 $X^mu$ 的条件可知，纯时空变换构成对称群 $G$ 的子群。这里我将作一个对在乘积流形 $cal(M) times M$ 上建立标准坐标至关重要的技术假定：$G$ 的纯时空变换子群可迁地作用于每个固定 $psi in cal(M)$ 的切片 ${psi} times M$。粗略地说，这要求时空流形 $M$ 具有足够对称性使其成为齐性空间。现在任选一个 $x_0 in M$ 并保持固定。由假定，对任意 $x in M$ 存在把 $x_0$ 映到 $x$ 的纯时空变换 $T_(x_0 -> x) in G$。通常会有多个这样的变换；那时必须按约定选择一个 $T_(x_0 -> x)$。对平坦时空，自然使用连接两点的平移。不过此阶段不必如此具体，记住 $M$ 可能弯曲。

最终想把 $psi^i$ 当作时空上的函数。数学上，这相当于把对称群 $G$ 在 $cal(M) times M$ 上的作用替换为在映射 $M -> cal(M)$ 上的作用。由于坐标变换独立于场，容易写出这种诱导作用。于是场 $psi^i(x)$ 映射为 $psi'^i(x, g)$，使得

#eqn("12.5")[$ psi'^i(X(x, g), g) = F^i(psi(x), x, g) , quad "或等价地" quad psi'^i(x, g) = F^i(psi(X(x, g^(-1))), X(x, g^(-1)), g) , $]

对任意 $g in G$。一旦想为场构造 $G$ 不变有效作用量就会需要（12.5）。不过目前我将追随第 7 章类比，关注 $G$ 在乘积流形 $cal(M) times M$ 上的作用。

== 12.3 标准非线性实现

对每一点 $(psi, x) in cal(M) times M$，存在由把该点映到自身的 $G$ 元素组成的各向同性群：

#eqn("12.6")[$ H_((psi, x)) equiv {h in G | T_h(psi, x) = (psi, x)} . $]

12.1 节回顾的内部对称性非线性实现设置天真地提示现在选择点 $(psi_0, x_0) in cal(M) times M$。在其邻域，就可以按通常方式建立 $G$ 的标准非线性实现。然而这种天真进路有两个问题。第一，最终想把场当作在时空 $M$ 上全局定义的函数，只要 $M$ 上存在全局坐标。第二，场应是原始物理坐标 $x^mu$ 的函数，而不是某些对 $psi^i$ 与 $x^mu$ 依赖不受控制的新变量的函数。

为达到这些目标，采取中间步骤，引入所选时空点的各向同性群

#eqn("12.7")[$ H_x equiv {g in G | X^mu(x, g) = x^mu} . $]

显然对任意 $psi in cal(M)$，$H_((psi, x))$ 是 $H_x$ 的子群。此外，固定参考点 $x_0 in M$ 后，可以用映射 $T_(x_0 -> x)$ 表明，类比（7.7），不同时空点的各向同性群通过共轭联系：

#eqn("12.8")[$ H_x = T_(x_0 -> x) H_(x_0) T_(x_0 -> x)^(-1) , quad H_((psi, x)) = T_(x_0 -> x) H_((psi, x_0)) T_(x_0 -> x)^(-1) . $]

#example("12.1", [
  设 $psi$ 是复薛定谔场，$cal(M) tilde.eq CC$，$M$ 是平坦伽利略时空。速度为 $bold(v)$ 的伽利略推动作用（11.43）对应于
  #eqn("12.9")[$ (psi, bold(x), t) ->^bold(v) (exp[i m (bold(v) dot bold(x) + bold(v)^2 t\/2)] psi, bold(x) + bold(v) t, t) . $]
  假定除推动外，对称群 $G$ 还包括时空平移、空间旋转与内部 $U(1)$ 相位变换对称性。对 $x_0 = (bold(x)_0, t_0) = (0, 0)$，发现 $H_(x_0) tilde.eq [S O(d) ⋉ R^d] times U(1)$，由空间旋转、伽利略推动与相位变换组成。特别地当 $psi_0 = 0$，$H_((psi_0, x_0)) tilde.eq H_(x_0)$。否则对任何 $psi_0 != 0$，$H_((psi_0, x_0)) tilde.eq S O(d) ⋉ R^d subset H_(x_0)$。其他时空点的各向同性群通过共轭（12.8）用时空平移 $T_(x_0 -> x)(psi, bold(x)', t') equiv (psi, bold(x)' + bold(x) - bold(x)_0, t' + t - t_0)$ 得到#footnote[为避免记号杂乱，这里及下文中用同一符号 $T_(x_0 -> x)$ 表示 $G$ 的元素与 $cal(M) times M$ 上相应映射。]。
])

对任何固定 $x in M$，$(psi^i, x^mu)$ 在 $g in H_x$ 下的变换由函数 $F^i(psi, x, g)$ 决定。换言之，这些函数定义 $H_x$ 在切片 $cal(M) times {x} tilde.eq cal(M)$ 上的作用。这使逐字遵循第 7 章在 $cal(M)$ 上引入标准场坐标成为可能。连同时空坐标 $x^mu$，这定义整个流形 $cal(M) times M$ 的参数化，其中 $G$ 的作用取标准形式。为把本章主要结果集中一处，我先给出所得时空对称性标准实现的简明概览，再强调其微妙之处。12.4 节详细研究若干例子；读者可把它们与下面发展的形式构造对照阅读。

=== 12.3.1 构造总结

考虑连续群 $G$ 通过一组（12.1）类型点变换在乘积流形 $cal(M) times M$ 上的作用。假定 $G$ 包含一组纯时空变换，可迁地作用于每个固定 $psi in cal(M)$ 的切片 ${psi} times M$。为简单，选参考点 $x_0 in M$ 使 $x_0^mu = 0$，并把把 $x_0$ 映到 $x in M$ 的纯时空变换记作 $T_x equiv T_(0 -> x)$。

切片 $cal(M) times {0} tilde.eq cal(M)$ 携带各向同性群 $H_0$ 的作用。选固定点 $psi_0 in cal(M)$。假定各向同性子群 $H_((psi_0, 0))$ 紧致，总能在 $cal(M) times {0}$ 上找到坐标 $(pi^a, chi^rho)$ 具有以下性质：

- 点 $psi_0$ 对应于 $(pi^a, chi^rho) = (0, 0)$。点集 ${(pi^a, 0)}$ 张成 $cal(M) times {0}$ 的子流形，等价于陪集空间 $H_0\/H_((psi_0, 0))$。
- 坐标 $pi^a$ 唯一参数化相应左陪集 $H_((psi_0, 0))$ 在 $H_0$ 中的代表元 $U(pi) in H_0$，使得 $U(0) = e$。
- 子群 $H_((psi_0, 0))$ 通过伴随作用 $U(pi) -> h U(pi) h^(-1)$（$h in H_((psi_0, 0))$）作用于 $H_0\/H_((psi_0, 0))$，这诱导坐标 $pi^a$ 的线性变换。
- 整个群 $H_0$ 通过左乘作用于 $cal(M) times {0}$：
  #eqn("12.10")[$ U(pi) ->^(g_0) U(pi'(pi, g_0)) = g_0 U(pi) h(pi, g_0)^(-1) , quad chi^rho ->^(g_0) chi'^rho(chi, pi, g_0) = D(h(pi, g_0))^rho_sigma chi^sigma , $]
  其中 $g_0 in H_0$，$h(pi, g_0) in H_((psi_0, 0))$。此外 $D(h)$ 是 $H_((psi_0, 0))$ 的矩阵表示。

总之，$H_0$ 在 $cal(M) times {0}$ 上的作用由 $H_((psi_0, 0))$ 的表示 $D$ 选择与陪集空间 $H_0\/H_((psi_0, 0))$ 的参数化 $U(pi)$ 选择固定。这完成了坐标设置与 $H_0$ 在区域 $Omega_(psi_0) times {0}$ 上的作用；$Omega_(psi_0)$ 是 $psi_0$ 在 $cal(M)$ 中的邻域，坐标 $(pi^a, chi^rho)$ 在其中良定义。

下一步，用映射 $T_x$ 把坐标 $(pi^a, chi^rho)$ 输运到整个时空。这导致区域 $Omega_(psi_0) times M$ 上的坐标 $(pi^a, chi^rho, x^mu)$（见图 12.2）。直观上，要求固定 $psi in Omega_(psi_0)$ 的切片 ${psi} times M$ 所有点具有相同坐标 $pi^a, chi^rho$。技术上令

#eqn("12.11")[$ (pi^a, chi^rho, x^mu) equiv T_x(pi^a, chi^rho, 0) . $]

由（12.8），这固定各向同性群 $H_x$ 在 $cal(M) times {x}$ 上的作用。确实，对任意 $g_x in H_x$ 存在唯一 $g_0 in H_0$ 使 $g_x = T_x g_0 T_x^(-1)$。这导致

#eqn("12.12")[$ T_(g_x)(pi^a, chi^rho, x^mu) = T_x compose T_(g_0)(pi^a, chi^rho, 0) = T_x(pi'^a(pi, g_0), chi'^rho(chi, pi, g_0), 0) = (pi'^a(pi, g_0), chi'^rho(chi, pi, g_0), x^mu) . $]

此外（12.8）保证对任意 $g_x in H_((psi_0, x))$ 有 $g_0 in H_((psi_0, 0))$。因此各向同性子群 $H_((psi_0, x))$ 对任意 $x in M$ 通过 $pi^a$ 与 $chi^rho$ 的线性变换在切片 $cal(M) times {x}$ 上实现。

我们已经拥有的结构唯一地延拓为整个群 $G$ 在整个流形 $cal(M) times M$（或至少 $Omega_(psi_0) times M$）上的作用。也就是说，注意任意 $g in G$ 对所选点 $(psi, x)$ 的作用可以合成为 $H_x$ 元素作用与纯时空变换的复合（见图 12.3）。确实，分解

#eqn("12.13")[$ g = T_(x -> X(x, g)) T_(x -> X(x, g))^(-1) g equiv T_(x -> X(x, g)) g_x(x, g) , $]

用简写 $T_(x -> x') equiv T_(x_0 -> x') T_(x_0 -> x)^(-1)$。群元素 $g_x(x, g)$ 把任意 $psi in cal(M)$ 的 $(psi^i, x^mu)$ 映射到 $(F^i(psi, x, g), x^mu)$，因而属于 $H_x$。它通过 $g_0(x, g) = T_x^(-1) g_x(x, g) T_x = T_(X(x, g))^(-1) g T_x$ 对应于元素 $g_0(x, g) in H_0$。结合（12.12），导致 $G$ 在 $Omega_(psi_0) times M$ 内作用的最终表达式：

#eqn("12.14")[$ T_g(pi^a, chi^rho, x^mu) = (pi'^a(pi, g_0(x, g)), chi'^rho(chi, pi, g_0(x, g)), X^mu(x, g)) . $]

这完成了 $G$ 非线性实现的设置。我假定了关于时空坐标变换性质即函数 $X^mu(x, g)$ 的先验知识。有了这一预备，$G$ 的作用由各向同性群 $H_0$、$H_((psi_0, 0))$ 的结构以及 $H_((psi_0, 0))$ 的表示 $D(h)$ 唯一固定。在此过程中作了一些选择，包括由 $pi^a$ 参数化的代表元 $U(pi)$ 选择，以及代表时空点 $x in M$ 的元素 $T_x in G$ 选择。它们只是同一枚硬币的两面，分别属于流形 $cal(M)$ 与 $M$。

尽管看起来复杂，（12.14）实际上以相当简单的方式编码了 $G$ 通过左矩阵乘法的作用。确实，让我们形式上把点 $(pi^a, chi^rho, x^mu)$ 表示为 $T_x(U(pi), chi^rho)$。那么任意 $g in G$ 的左乘给出

#eqn("12.15")[$ T_g compose T_x(U(pi), chi^rho) = T_(X(x, g)) compose T_(g_0(x, g))(U(pi), chi^rho) \
  quad = T_(X(x, g))(U(pi'(pi, g_0(x, g))) h(pi, g_0(x, g)), D(h(pi, g_0(x, g)))^rho_sigma chi^sigma) , $]

这恰好在（12.10）的矩阵记号中复制（12.14）。这表明实际上不必像（12.13）那样把每个 $g in G$ 分解为 $H_x$ 元素与纯时空变换的乘积。只需观察到对任意 $x in M$ 与 $g in G$，$T_(X(x, g))^(-1) g T_x$ 固定 $cal(M)$ 的原点因而属于 $H_0$。

=== 12.3.2 与破缺时空对称性物理的关系

数学上，把标准非线性实现从内部对称性推广到时空对称性相对直接，甚至可能具有欺骗性。因此在进入例子前，值得指出其若干特征。

*构造的普适性。* 第 7 章发现只要各向同性群 $H$ 紧致，标准非线性实现就捕捉对称群 $G$ 的所有可能作用。此外我指出即使 $H$ 非紧，只要陪集空间 $G\/H$ 约化，构造仍成立，但不再保证穷尽。这里同理须作必要修改：若 $H_((psi_0, 0))$ 紧致，标准非线性实现的普适性有保证；即使不紧致，若陪集空间 $H_0\/H_((psi_0, 0))$ 约化，构造仍一致但不一定穷尽。[3] 给出不能由标准非线性实现得到的群作用显式例子：$G tilde.eq S O(2, 1)$ 作用于 $cal(M) tilde.eq RR$，各向同性子群为非紧仿射群 $"Aff"(1) tilde.eq RR_+ ⋉ RR$。

一个可能的担心是我假定了 $G$ 在时空坐标上作用的先验知识。不过这并非隐藏歧义的来源。一方面，对称性在时空坐标上的作用通常已知；我们追求的是 NG 场分类及其变换性质。另一方面，即使先验未知，函数 $X^mu(x, g)$ 也可按同样哲学约束：把（12.1）限制到坐标 $x^mu$ 就给出 $M$ 上良定义变换群。如有需要，这些变换的可能形式可用第 7 章设置分类。

*子对称性的命运。* 回想 11.1 节局域等价对称性讨论。那里解释可以不失一般性假定函数 $f^B_A(x)$ 在原点 $x^mu = 0$ 消失。只要（11.1）中局域化母变换不含 $epsilon_(1 A)(x)$ 的任何导数，子对称性在原点作用就消失。在标准非线性实现中，这样的子对称性因而自动属于 $H_((psi_0, 0))$，不产生任何 NG 变量 $pi^a$。

*物理未破缺对称性。* 与内部对称性情形成对比，单个点 $(psi, x) in cal(M) times M$ 不能无歧义地代表 SSB 序参量。序参量更对应于函数 $phi^i : M -> cal(M)$。序参量的特定值于是定义子流形 $cal(G)_phi equiv {(phi^i(x), x^mu) | x in M} subset cal(M) times M$。相应地，$H_x$ 与 $H_((phi(x), x))$ 都不能识别为未破缺对称性子群 $H_phi$。后者更由所有保持流形 $cal(G)_phi$ 的 $G$ 元素组成，即把 $cal(G)_phi$ 上的点映到 $cal(G)_phi$ 上其他点的元素。借助（12.5），这转化为条件：对所有 $x in M$，$phi^i(X(x, g)) = F^i(phi(x), x, g)$。这一约束高度隐式；实践中检查其无穷小形式通常容易得多：

#eqn("12.16")[$ F_A^i(phi(x), x) - X_A^mu(x) partial_mu phi^i(x) = 0 quad "for all" x in M . $]

函数 $F_A^i$ 与 $X_A^mu$ 定义 $G$ 的生成元 $Q_A$ 的作用。从（12.16）的解重构群 $H_phi$ 基于李群与其李代数的对应。关于这一进路在黎曼流形等距情形可能落入的一个陷阱例子，见附录 A.6.2。

#example("12.2", [
  假设序参量为常数 $phi^i(x) equiv phi_0^i$。由此得“真空子流形” $cal(G)_phi = {phi_0} times M$。按（12.1），未破缺子群为
  #eqn("12.17")[$ H_(phi_0) = {g in G | F^i(phi_0, x, g) = phi_0^i quad "for all" x in cal(M)} . $]
  任何纯时空对称性自动属于 $H_(phi_0)$。换言之，纯时空对称性只能被坐标依赖序参量破缺。另一方面，对内部对称性，（12.17）中条件约化为 $F^i(phi_0, g) = phi_0^i$。由于内部对称性按构造不影响坐标 $x^mu$，此特殊情形中 $H_((phi_0, x))$ 与 $H_(phi_0)$ 的定义一致。同时，对内部对称性平凡地有对任意 $x in M$ 有 $H_x tilde.eq G$，因此 $H_x\/H_((phi_0, x)) tilde.eq G\/H_(phi_0)$。这验证了对内部对称性，这里发展的更一般形式体系归结为第 7 章。
])

*序参量涨落的分类。* 对内部对称性，序参量的独立涨落与 NG 场 $pi^a$ 一一对应。因此容易得出结论：在更一般的时空对称性情形，它们由陪集空间 $H_0\/H_((psi_0, 0))$ 分类。然而后者只计数 NG 变量 $pi^a$，它们非线性实现 $H_0$ 的作用。我们对流形 $cal(M) times M$ 的参数化（12.11）还涉及“平移” $T_x$ 的作用。作为纯时空变换，若对某些 $x in cal(M)$ 有 $partial_mu phi^i(x) != 0$，它们可能自发破缺。只有在第 13 章把 $psi^i$ 当作映射 $M -> cal(M)$ 后，才能引入相应 NG 模式。所得 EFT 预期具有时空平移的非平凡实现。

在常数序参量 $phi^i(x) = phi_0^i$ 的特殊情形可以更明确，那里纯时空对称性保持未破缺。这里预期低能 EFT 用 NG 场 $pi^a$ 表示，纯时空对称性在其上平凡作用 $pi'^a(X(x, g), g) = pi^a(x)$。这些 NG 场的数目由 $"dim" H_0\/H_((phi_0, 0))$ 识别。这推广了先前破缺内部对称性 NG 场的计数规则。

#example("12.3", [
  考虑单个实相对论标量场 $phi$ 的理论，它在伽利略子变换下不变：
  #eqn("12.18")[$ (phi, x^mu) ->^(epsilon, epsilon_mu) (phi'(phi, x, epsilon), x'^mu(x, epsilon)) = (phi + epsilon + epsilon_mu x^mu, x^mu) . $]
  对称群是 $G tilde.eq "ISO"(d, 1) ⋉ RR^(D+1)$，其中 $"ISO"(d, 1)$ 是 $D$ 维庞加莱群，$RR^(D+1)$ 因子收集（12.18）中 $phi$ 的常数与线性平移。假设理论动力学使基态具有常数真空期望值（VEV）$chevron.l phi(x) chevron.r equiv phi$。这个序参量按（12.16）破缺整个伽利略子对称性，即 $H_phi tilde.eq "ISO"(d, 1)$。陪集空间 $G\/H_phi tilde.eq RR^(D+1)$ 显然不正确识别 NG 模式。毕竟理论有洛伦兹不变真空与单标量场。确实发现 $H_0 tilde.eq S O(d, 1) ⋉ RR^(D+1)$，其中 $S O(d, 1)$ 是洛伦兹群。同样 $H_((phi, 0)) tilde.eq S O(d, 1) ⋉ RR^D$，只包括（12.18）中 $phi$ 的线性平移，它们在 $x^mu = 0$ 平凡作用。最终得到 $H_0\/H_((phi, 0)) tilde.eq RR$，对应于 $phi$ 常数平移对称性。这给出正确 NG 模式数：一个。$phi$ 线性平移对称性是子对称性。虽然它约束有效拉格朗日量（参见 11.3.1 节），但不能影响物理谱。
])

*标准非线性实现的定义域。* 正如相当顽固地强调的，标准场坐标 $(pi^a, chi^rho)$ 原则上只在某区域 $Omega_(psi_0) subset cal(M)$ 良定义。为使形式体系能捕捉序参量的所有涨落，流形 $cal(G)_phi$ 最好完全位于 $Omega_(psi_0) times M$。当序参量如例子 12.2 为常数时显然如此。不过一般并无保证，必须逐案检查。事实上容易想象这一条件非常非平凡的情形。考虑序参量 $phi^i(x)$，其各向同性群 $H_((phi(x), x))$ 随位置变化。这与我们的设置中所有 $x in M$ 的 $H_((psi_0, x))$ 彼此同构形成对比。例如在内部对称性 SSB 序参量在某些时空点消失的系统中就可能发生。我们可能幸运地仍能用标准非线性实现处理。代价是存在局部激发谱中有能隙模式的 $pi^a$ 型变量，或局部激发 NG 模式的 $chi^rho$ 型变量。据我所知文献中还没有系统处理这类情形的工作。

#example("12.4", [
  二维超流涡旋是映射 $psi : RR^2 -> CC$，在 $RR^2$ 上极坐标 $rho, theta$ 中表示为 $psi(bold(x)) = f(rho) e^(i n theta)$。这里 $f(rho)$ 是严格递增剖面函数，满足 $f(0) = 0$ 且 $rho -> infinity$ 时 $f(rho)$ 极限有限。非零参数 $n in ZZ$ 是所谓涡旋绕数。靶流形 $cal(M) tilde.eq CC$ 携带 $G tilde.eq U(1)$ 作用，在其下 $psi ->^epsilon e^(i epsilon) psi$。这是内部对称性，因而 $H_0 tilde.eq G tilde.eq U(1)$。对 $psi_0 = 0$（对应于涡旋核心），发现 $H_((psi_0, 0)) tilde.eq G tilde.eq U(1)$。没有 NG 变量，只有两个物质变量 $chi^rho$，等价于 $psi$ 的实部与虚部。它们在整个复平面良定义，因此 $Omega_(psi_0) = CC$。另一方面，选择 $psi_0 != 0$（适合远离核心的涡旋）导致 $H_((psi_0, 0)) tilde.eq {e}$。陪集空间 $H_0\/H_((psi_0, 0)) tilde.eq U(1)$ 现在由单个 NG 变量 $pi$ 参数化。$cal(M) tilde.eq CC$ 的局域参数化由一个物质变量 $chi$ 补全。可以把 $chi, pi$ 看作靶空间上的极坐标。因此它们定义域 $Omega_(psi_0)$ 最多只能延拓到 $CC$ 去掉从原点出发的一条半直线。
])

*关于该主题的一些文献。* 内部对称性的非线性实现由开创性工作 [4] 分类。把它们结果推广到时空对称性的最初尝试随后不久出现 [5, 6]。这些早期工作处理狭窄的一类相对论系统，其中扩展对称性如共形对称性自发破缺到庞加莱群。它们遵循基于抽象陪集空间的方法，其中所有自发破缺对称性诱导相关、独立的自由度。形式上，这可看作使用足够大的序参量集以阻止任何对称性局域等价。或者可解释为对序参量选择“不可知”。那时必须把给定对称破缺模式所能强制的最大可能序参量涨落集包括进 EFT。

这种不可知非线性实现的代价是引入额外自由度，它们最好对应于谱中有能隙模式，最坏则完全不物理。仅用物理 NG 模式写出 EFT 需要通过各种称为逆希格斯约束（IHC）的操作程序消除多余自由度 [7]。尽管有明显缺点，该框架数十年来影响了围绕时空对称性自发破缺的叙述。后续工作大多关注 IHC 机器及其物理解释。也就是说，人们一段时间以来已知对应于局域等价对称性的序参量涨落是冗余的 [8, 9]。通过施加一组 IHC 消除对应于子对称性的所谓 NG 自由度于是可解释为规范固定 [10]。被 IHC 消除的模式可能物理但必然有能隙这一替代可能性在 [11, 12] 中被认识到。等手头有显式例子时，我将稍后详述两种情景。最后，大量工作研究施加 IHC 可能在多大程度上干扰标准非线性实现的普适性 [13–15]。寓意是联系 EFT 不同参数化的点变换在施加 IHC 后可能变为非局域。

据我所知，子对称性的所谓 NG 场完全不必包含在非线性实现中这一事实最早在 [16] 中指出。这里发展的方法通过把相关 NG 变量 $pi^a$ 识别为陪集空间 $H_0\/H_((psi_0, 0))$ 上的坐标而使这明确。这有简单经典解释：$pi^a$ 表示序参量偏离其局域值的量。它们可以进一步用由序参量时空变化产生的额外 NG 场增广。纳入这类额外 NG 场将是第 13 章必须面对的最具挑战性问题。

== 12.4 例子

为说明 12.3 节一般构造，现在详细研究若干例子，覆盖一系列不同对称性。所有例子中假定平坦（相对论或非相对论）时空，其中映射 $T_(x -> x')$ 由把点 $x in M$ 移到 $x' in M$ 的唯一平移实现。各向同性群 $H_0$ 由时空坐标变换性质固定，先验已知。另一方面，子群 $H_((psi_0, 0))$ 可能敏感依赖参考点 $psi_0$ 选择。12.4.2–12.4.4 节例子将说明这一点。

=== 12.4.1 带内部对称性的洛伦兹标量

好的起点是检查新算法能重现我们先前关于内部对称性所知。为简单，考虑一组相对论标量 $psi^i$ 的理论，对称群 $G tilde.eq "ISO"(d, 1) times G_("int")$。这里 $"ISO"(d, 1)$ 是庞加莱群，作为纯时空对称性作用；$G_("int")$ 是内部对称性。$G$ 的纯时空部分与内部部分作用完全彼此独立。数学上，$I S O(d, 1)$ 与 $G_("int")$ 分别在 $M tilde.eq RR^D$ 与 $cal(M)$ 上有良定义作用。两者作用都通过嵌入平凡延拓到 $cal(M) times M$。

由此立即得 $H_0 tilde.eq S O(d, 1) times G_("int")$，$H_((psi_0, 0)) tilde.eq S O(d, 1) times H_("int")$，其中 $H_("int") subset G_("int")$ 是点 $psi_0 in cal(M)$ 的各向同性群。毫不奇怪，最终得到一组 NG 变量 $pi^a$，参数化陪集空间 $H_0\/H_((psi_0, 0)) tilde.eq G_("int")\/H_("int")$。按（12.10）与（12.14），群元素 $(g_("s.t."), g_("int")) in I S O(d, 1) times G_("int")$ 通过

#eqn("12.19")[$ U(pi) ->^((g_("s.t."), g_("int"))) U(pi'(pi, g_("int"))) = g_("int") U(pi) h_("int")(pi, g_("int"))^(-1) , \
  quad chi^rho ->^((g_("s.t."), g_("int"))) chi'^rho(chi, pi, g_("int")) = D(h_("int")(pi, g_("int")))^rho_sigma chi^sigma , \
  quad x^mu ->^((g_("s.t."), g_("int"))) x'^mu(x, g_("s.t.")) = (T_(g_("s.t.")) x)^mu $]

作用于标准坐标 $(pi^a, chi^rho, x^mu)$。这里 $h_("int") in H_("int")$，$D(h_("int"))$ 是 $H_("int")$ 的矩阵表示。最后 $T_(g_("s.t."))$ 定义庞加莱群在闵可夫斯基时空上的作用。这当然众所周知，抽象记号只是显式考虑使用闵可夫斯基以外其他坐标 $x^mu$ 的可能性。

#notebox[
  这看起来可能只是把第 7 章标准内部对称性非线性实现作独特重新表述。确实，若序参量为常数 $phi^i(x) equiv phi_0^i$，未破缺子群为 $H_(phi_0) tilde.eq I S O(d, 1) times H_("int")$，从而 $G\/H_(phi_0) tilde.eq G_("int")\/H_("int")$，与例子 12.2 一致。然而用 $(pi^a, chi^rho, x^mu)$ 对 $cal(M) times M$ 的参数化以及相应群作用（12.19）对具有任意坐标依赖的序参量 $phi^i(x)$ 也有效。真正的未破缺子群 $H_phi$ 可能小于 $I S O(d, 1) times H_("int")$，极端情况下甚至平凡。这并非纯学究。例如致密相对论物质常可由标量场的含时凝聚描述。虽然这种背景自发破缺推动，我们的构造保证可以用与洛伦兹不变真空相同的自由度参数化其涨落。类似评论适用于下面讨论的所有其他例子。
]

同一设置甚至可以把 $"ISO"(d, 1)$ 换成任何其他含时空平移的纯时空对称群。信息相当简单：时空对称性是什么并不重要，只要它不直接作用于场。

=== 12.4.2 带标度不变性的洛伦兹标量

接下来看一个在坐标与场上作用不能平凡分离的简单对称性例子。考虑一组相对论标量场 $psi^i$，携带 $G tilde.eq RR_+ ⋉ "ISO"(d, 1)$ 的作用。这里 $"ISO"(d, 1)$ 仍是庞加莱群。新的是代表时空坐标标度变换的因子 $RR_+$。可以像 12.4.1 节那样添加内部对称性因子 $G_("int")$，但为保持记号简单不这样做。

现在方便地固定时空坐标 $x^mu$ 为标准闵可夫斯基坐标。映射 $T_x$ 于是显式实现为 $T_x = e^(i x dot P)$，其中 $P_mu$ 是时空平移生成元。平移在闵可夫斯基坐标上的作用为 $x'^mu(x, epsilon) equiv e^(i epsilon dot P) x^mu = x^mu + epsilon^mu$。同样，带实参数 $alpha$ 的元素 $e^(i alpha D) in RR_+$ 在坐标上实现为 $x'^mu(x, alpha) equiv e^(i alpha D) x^mu = e^alpha x^mu$，其中 $D$ 是伸缩算符。相应地，标度群 $RR_+$ 在庞加莱群上的作用由交换关系 $[D, P_mu] = -i P_mu$ 与 $[D, J_(mu nu)] = 0$ 固定。

现在清楚 $H_0 tilde.eq RR_+ times S O(d, 1)$。由于洛伦兹变换对标量场平凡作用，$H_((psi_0, 0))$ 只有两种选项，取决于 $psi_0$ 是否也保持标度不变性。从 $H_((psi_0, 0)) tilde.eq RR_+ times S O(d, 1)$ 开始，它对应于标度不变序参量 $psi_0 in cal(M)$。这意味着 $H_0\/H_((psi_0, 0)) tilde.eq {e}$，因而没有 NG 变量 $pi^a$，只有物质场。它们应携带伸缩对称性的线性表示。由于 $RR_+$ 只有一维不可约表示，总可以选择 $cal(M) times {0}$ 上坐标基 $chi^rho$ 使得 $chi'^rho(chi, alpha) equiv e^(i alpha D) chi^rho = exp(-alpha Delta_rho) chi^rho$#footnote[从今直到第 12 章末尾，重复指标 $rho$ 不隐含求和。]。参数 $Delta_rho$ 是 $chi^rho$ 的标度维数。伸缩在整个流形 $cal(M) times M tilde.eq cal(M) times RR^D$ 上的作用于是由

#eqn("12.20")[$ (chi^rho, x^mu) ->^alpha (chi'^rho(chi, alpha), x'^mu(x, alpha)) = (exp(-alpha Delta_rho) chi^rho, e^alpha x^mu) $]

给出。看这一变换规则如何由（12.15）重现是有启发性的。也就是说，对易子 $[D, P_mu] = -i P_mu$ 连同阿达马引理（7.30）给出

#eqn("12.21")[$ e^(i alpha D) P_mu e^(-i alpha D) = e^alpha P_mu quad "or" quad e^(i alpha D) e^(i epsilon dot P) e^(-i alpha D) = exp(i e^alpha epsilon dot P) . $]

这保证对 $g = e^(i alpha D)$ 与任意 $x in M$ 有 $g_0(x, g) = e^(i alpha D)$。$chi^rho$ 的标度变换独立于时空坐标，正如应当。数学上，共轭关系（12.21）归结为平移生成元 $P_mu$ 携带伸缩群 $RR_+$ 的表示这一事实。

各向同性群另一选项是 $H_((psi_0, 0)) tilde.eq S O(d, 1)$，此时 $H_0\/H_((psi_0, 0)) tilde.eq RR$。这可看作来自洛伦兹不变但有量纲的序参量。现在有一个 NG 变量即伸缩子 $pi$，加上可能一组 $dim cal(M) - 1$ 个物质场 $chi^rho$。用指数参数化 $U(pi) = e^(i pi D)$，（12.10）告诉我们 $pi'(pi, alpha) = pi + alpha$，$chi'^rho(chi, pi, alpha) = chi^rho$。作用向其他时空点的延拓与前一种情形完全相同。伸缩作用的最终结果为

#eqn("12.22")[$ (pi, chi^rho, x^mu) ->^alpha (pi'(pi, alpha), chi'^rho(chi, pi, alpha), x'^mu(x, alpha)) = (pi + alpha, chi^rho, e^alpha x^mu) . $]

注意现在所有物质场的标度维数为零。这只是变量选择问题。也就是说，存在伸缩子时，任何标度维数为 $Delta_rho$ 的场 $Psi^rho$ 都可以重定义为 $chi^rho = exp(Delta_rho pi) Psi^rho$。

我没有显式写出时空平移与旋转作用。不过它们是纯时空变换，只影响时空坐标，类似于（12.19）最后一行。

=== 12.4.3 有（或无）洛伦兹标量的洛伦兹矢量

使对称性在坐标与场上作用纠缠的另一种可能是保持庞加莱群 $G tilde.eq I S O(d, 1)$ 但取非标量场。为简单考虑单个洛伦兹矢量场 $A_mu$，定义 $D$ 维靶流形 $cal(M) tilde.eq RR^D$。于是 $H_0 tilde.eq S O(d, 1)$，但各向同性群 $H_((A_0, 0))$ 取决于 $A_0^mu$ 选择。有四种定性不同选项：$A_0^mu = 0$，或非零 $A_0^mu$ 分别为类时、类光或类空。

最简单情形 $A_0^mu = 0$，发现 $H_((A_0, 0)) tilde.eq H_0 tilde.eq S O(d, 1)$，因而 $H_0\/H_((A_0, 0)) tilde.eq {e}$。没有 NG 变量，唯一自由度 $A_mu$ 本身是物质类型。它携带洛伦兹群的矢量表示：对任意 $g in S O(d, 1)$，$A_mu -> A'_mu(A, g) = Lambda(g)_mu^nu A_nu$。由于平移生成元 $P_mu$ 也携带洛伦兹群矢量表示，我们有类似伸缩（12.21）的共轭关系。这保证对任意 $g in S O(d, 1)$ 与 $x in M$ 有 $g_0(x, g) = g$。由（12.15）提取洛伦兹变换作用的预期结果：

#eqn("12.23")[$ T_g(A_mu, x^mu) = (Lambda(g)_mu^nu A_nu, Lambda(g)_mu^nu x^nu) , quad g in S O(d, 1) . $]

时空平移只影响坐标：$x'^mu(x, epsilon) = e^(i epsilon dot P) x^mu = x^mu + epsilon^mu$。

为说明，再详细研究一个特殊情形。假设 $A_0^mu$ 非零且类时。不失一般性可假定 $A_0^mu = a delta^(mu 0)$，$a != 0$。那么 $H_((A_0, 0)) tilde.eq S O(d)$ 是空间旋转群。陪集空间 $H_0\/H_((A_0, 0)) tilde.eq S O(d, 1)\/S O(d)$ 现在是 $d$ 维非紧流形，最好看作大质量相对论粒子的质量壳。方便的隐式参数化方法是把它看作 $cal(M) tilde.eq RR^D$ 中满足约束 $A^mu A_mu = a^2$ 的 $d$ 维双曲面。优点是保持所有洛伦兹变换下的线性变换性质（12.23）。这正是 $S O(d + 1)\/S O(d) tilde.eq S^d$ 陪集空间的非紧版本，后者习惯用单位矢量 $bold(n) in RR^(d+1)$ 参数化。

如有需要，可以在 $H_0\/H_((A_0, 0))$ 上引入显式坐标 $pi^r$，在 $H_((A_0, 0)) tilde.eq S O(d)$ 下作为矢量线性变换。一种合适坐标来自把 $A^mu$ 看作质量为 $abs(a)$ 粒子的能量–动量。$d$ 个独立坐标 $pi^r$ 于是其空间动量分量。纯洛伦兹推动可表示为 $e^(i bold(eta) dot bold(K))$，其中 $bold(K)$ 是推动生成元，$bold(eta)$ 是快度。后者平行于推动速度 $bold(v)$；其大小由 $abs(bold(v)) = tanh abs(bold(eta))$ 隐式确定。用速度 $bold(v)$ 表示，推动对 $pi^r$ 的作用读作

#eqn("12.24")[$ pi'(pi, bold(v)) = pi + (gamma_bold(v) - 1)/bold(v)^2 (bold(v) dot pi) bold(v) + gamma_bold(v) bold(v) sqrt(a^2 + pi^2) "sgn" a , quad gamma_bold(v) equiv 1/sqrt(1 - bold(v)^2) . $]

靶流形 $cal(M) tilde.eq RR^D$ 的参数化通过向 $pi^r$ 添加在 $S O(d)$ 单态表示中变换的物质场 $chi$ 完成。由（12.15），它于是在整个庞加莱群下自动平凡变换。坐标 $x^mu$ 的变换当然仍与（12.23）相同。

#notebox[
  从内部对称性，我们已经习惯物质场 $chi^rho$ 的数目与类型取决于序参量选择。由对称破缺模式固定的只有 NG 场 $pi^a$。这里惊喜来了：对时空对称性，连 NG 变量 $pi^a$ 的数目都可能依赖序参量。例如考虑相对论复标量场 $phi$ 的理论，内部 $U(1)$ 对称性被 VEV $chevron.l phi(x) chevron.r equiv phi(x) = phi_0 e^(-i mu t)$ 破缺，$phi_0$ 与 $mu$ 为非零常数。这个态描述具有非零 $U(1)$ 电荷密度的物质；$mu$ 是相应化学势。该态把 $G tilde.eq "ISO"(d, 1) times U(1)$ 对称性自发破缺到 $H_phi tilde.eq "ISO"(d) times RR$，其中 $"ISO"(d)$ 现在包括空间平移与旋转，$RR$ 表示时间平移与内部 $U(1)$ 变换的组合。按照 12.4.1 节讨论，有一个 NG 变量，参数化陪集空间 $H_0\/H_((phi_0, 0)) tilde.eq [S O(d, 1) times U(1)]\/S O(d, 1)$。现在添加矢量 $A_mu$ 作为次级序参量。常数背景 $chevron.l A^mu(x) chevron.r equiv A_0^mu = a delta^(mu 0)$ 例如可解释为 $U(1)$ 对称性流的 VEV。这不影响未破缺子群 $H_phi$，却添加一个矢量 $pi^r$ 的 NG 变量。我们将在第 13 章处理这个谜题。结果表明谱中物理无能隙 NG 模式的数目仍由对称破缺模式 $G -> H_phi$ 唯一固定。新变量 $pi^r$ 代表要么虚假的非动力学自由度，要么动力学但有能隙的序参量激发。
]

=== 12.4.4 带伽利略对称性的薛定谔标量

为研究至少一个非相对论例子，现在回到伽利略不变性。伽利略群在时空坐标上的作用众所周知。空间平移 $epsilon$ 把笛卡尔坐标平移 $bold(x) -> bold(x) + bold(epsilon)$，同样 $t -> t + epsilon$ 表示时间平移 $epsilon$。相应地，平移算符 $T_x$ 可以参数化为 $T_(bold(x), t) = e^(i t H) e^(i bold(x) dot bold(P))$，其中 $H$ 与 $bold(P)$ 是相应生成元。速度为 $bold(v)$ 的伽利略推动在坐标上作用为 $(bold(x), t) -> (bold(x) + bold(v) t, t)$，将由 $e^(i bold(v) dot bold(K))$ 表示，$bold(K)$ 是生成元。还应加入空间旋转生成元 $J_(r s)$。不过由于主要关心推动，我不显式写出旋转作用。

由坐标变换提取共轭性质

#eqn("12.25")[$ e^(i epsilon H) K e^(-i epsilon H) = K - epsilon P quad "or" quad [H, K] = i P . $]

空间平移与推动对坐标的作用彼此对易。然而已知伽利略对称性的表示允许对易子 $[P_r, K_s]$ 的中心扩张。因此引入尝试性中心电荷 $Q$#footnote[在 $d = 2$ 空间维，伽利略群允许另一种奇异中心扩张 $[K_r, K_s] = i kappa epsilon_(r s)$。不过参数 $kappa$ 与二维自旋有关 [17]，因此丢弃它。]，使得

#eqn("12.26")[$ [P_r, K_s] = i delta_(r s) Q quad "or" quad e^(i bold(epsilon) dot bold(P)) K e^(-i bold(epsilon) dot bold(P)) = K - bold(epsilon) Q . $]

所得伽利略群中心扩张称为巴格曼群。其结构为 $G tilde.eq S O(d) ⋉ {RR_K^d ⋉ [RR^D times U(1)_Q]}$。第一个因子代表空间旋转，$RR^D$ 代表时空平移，$RR_K^d$ 代表推动。最后用记号 $U(1)_Q$ 表示由 $Q$ 生成的变换，尽管此阶段尚不清楚甚至不重要该对称性紧致。重要的是 $Q$ 对坐标作用平凡。这保证 $H_0 tilde.eq [S O(d) ⋉ RR_K^d] times U(1)_Q$。

各向同性群 $H_((psi_0, 0))$ 敏感依赖所包括场类型。我先限制到旋转标量 $psi^i$，这使旋转 $S O(d)$ 成为纯时空对称性。此外，$RR_K^d$ 伽利略推动群现在是子对称性，正如 11.3.3 节所见。这由伽利略群低自旋不可分解表示的显式分类证实 [18]。最终，对称性中在原点 $(bold(x), t) = (0, 0)$ 对 $psi^i$ 作用可能非平凡的唯一部分是 $U(1)_Q$。我们通过适当选择参考点 $psi_0^i$ 自由决定 $U(1)_Q$ 是否属于 $H_((psi_0, 0))$。

先假设 $H_((psi_0, 0)) tilde.eq H_0$，从而 $H_0\/H_((psi_0, 0)) tilde.eq {e}$。于是可以找到一组复场坐标 $chi^rho$，构成 $U(1)_Q$ 的一维线性表示：$chi'^rho(chi, alpha) equiv e^(i alpha Q) chi^rho = exp(i alpha m_rho) chi^rho$，其中 $m_rho$ 是相应 $Q$ 电荷。这一简单变换性质在所有 $(bold(x), t)$ 保持，因为 $Q$ 是中心电荷因而与时空平移对易。同样，所有时空平移与空间旋转只作用于坐标。唯一非平凡部分是伽利略推动作用。它由（12.15）与关系

#eqn("12.27")[$ e^(i bold(v) dot bold(K)) e^(i t H) e^(i bold(x) dot bold(P)) = e^(i t H) e^(i (bold(x) + bold(v) t) dot bold(P)) exp[i (bold(v) dot bold(x) + bold(v)^2 t/2) Q] e^(i bold(v) dot bold(K)) $]

确定，后者来自（12.25）与（12.26）。最终结果：

#eqn("12.28")[$ e^(i bold(v) dot bold(K))(chi^rho, bold(x), t) = (exp[i m_rho (bold(v) dot bold(x) + bold(v)^2 t/2)] chi^rho, bold(x) + bold(v) t, t) , $]

它仅用巴格曼群李代数重现了先前我直接假定的变换规则（12.9）。可见上面临时引入的中心电荷 $Q$ 测量非相对论（静止）质量。在固定质量的全同粒子系统中，它正比于粒子数。

各向同性群另一选项是 $H_((psi_0, 0)) tilde.eq S O(d) ⋉ RR_K^d$。这意味着 $H_0\/H_((psi_0, 0)) tilde.eq U(1)_Q$。粒子数对称性 $U(1)_Q$ 将如超流体中那样非线性实现。需要一个 NG 变量 $pi$。用陪集空间指数参数化 $U(pi) = e^(i pi Q)$，它在 $U(1)_Q$ 下变换为 $pi'(pi, alpha) = pi + alpha$。此外有一组在 $U(1)_Q$ 下不变的实物质场 $chi^rho$。再次使用（12.27），发现与上面很不同的结果：

#eqn("12.29")[$ e^(i bold(v) dot bold(K))(pi, chi^rho, bold(x), t) = (pi + bold(v) dot bold(x) + bold(v)^2 t/2, chi^rho, bold(x) + bold(v) t, t) . $]

这完成了标量场可访问的选项范围。让我们至少简要看看存在更高自旋场时可能发生什么。为简单考虑单个多重态 $A^mu equiv (A^0, bold(A))$，在推动下作为伽利略矢量变换 [18]：$A'^mu(A, bold(v)) equiv e^(i bold(v) dot bold(K))(A^0, bold(A)) = (A^0, bold(A) + bold(v) A^0)$。与 12.4.3 节类似，可以把 $chevron.l A^mu(bold(x)) chevron.r equiv A_0^mu(bold(x))$ 看作 $U(1)_Q$ 对称性密度与流的 VEV。在此解释下，$A_0^mu(bold(x)) = (a, bold(0))$ 且常数 $a != 0$ 的态对应于其静止系中均匀致密物质。有了这次级序参量，各向同性群 $H_(((psi_0, A_0), 0))$ 约化为 $S O(d) times U(1)_Q$ 或 $S O(d)$，取决于主序参量 $psi_0^i$ 是否保持 $U(1)_Q$。陪集空间 $H_0\/H_(((psi_0, A_0), 0))$ 于是必然包括 $d$ 维非紧子流形 $RR_K^d$，携带矢量 NG 变量 $xi^r$。自然参数化为 $U(xi) = e^(i bold(xi) dot bold(K))$。遵循标准非线性实现算法，发现（12.28）与（12.29）在各自对 $U(1)_Q$ 的假定下仍成立。唯一变化是 $xi^r$ 的新变换规则：

#eqn("12.30")[$ U(xi'(xi, bold(v))) = e^(i bold(v) dot bold(K)) U(xi) = U(xi + bold(v)) . $]

通过添加 $xi^r$ 对巴格曼群实现的修改几乎平凡，那我们究竟为何这样做？原因将在下一章处理不变作用量构造问题时变得清楚。也就是说，在线性实现的各向同性子群 $H_((psi_0, 0))$ 下的不变性必须用表示论蛮力保证。巴格曼群的数学结构使这成为困难任务。一旦伽利略推动由 NG 场 $xi^r$ 非线性实现，剩下只需施加空间旋转与可能的 $U(1)_Q$ 不变性，这直截了当。

#figcetz("12.1", [时空流形与靶流形的乘积及群 $G$ 在其上的作用示意。], fig_12_1())
#figcetz("12.2", [标准坐标 $(pi^a, chi^rho, x^mu)$ 良定义区域 $Omega_(psi_0) times cal(M)$ 的示意图。], fig_12_2())
#figcetz("12.3", [群 $G$ 的作用分解为各向同性部分与纯时空输运的示意图。], fig_12_3())

== 参考文献

#refs[
#ref(1)[H. Bacry, J.M. Lévy-Leblond, J. Math. Phys. 9, 1605 (1968). https://doi.org/10.1063/1.1664490]
#ref(2)[E. Bergshoeff, J. Figueroa-O’Farrill, J. Gomis, SciPost Phys. Lect. Notes 69, (2023). https://doi.org/10.21468/SciPostPhysLectNotes.69]
#ref(3)[A. Joseph, A.I. Solomon, J. Math. Phys. 11, 748 (1970). https://doi.org/10.1063/1.1665205]
#ref(4)[S.R. Coleman, J. Wess, B. Zumino, Phys. Rev. 177, 2239 (1969). https://doi.org/10.1103/PhysRev.177.2239]
#ref(5)[D.V. Volkov, Sov. J. Part. Nucl. 4, 1 (1973)]
#ref(6)[V.I. Ogievetsky, Acta Univ. Wratislav. 207, 117 (1974)]
#ref(7)[E. Ivanov, V.I. Ogievetsky, Theor. Math. Phys. 25, 1050 (1975). https://doi.org/10.1007/BF01028947]
#ref(8)[I. Low, A.V. Manohar, Phys. Rev. Lett. 88, 101602 (2002). https://doi.org/10.1103/PhysRevLett.88.101602]
#ref(9)[H. Watanabe, H. Murayama, Phys. Rev. Lett. 110, 181601 (2013). https://doi.org/10.1103/PhysRevLett.110.181601]
#ref(10)[A. Nicolis, R. Penco, F. Piazza, R.A. Rosen, J. High Energy Phys. 11, 055 (2013). https://doi.org/10.1007/JHEP11(2013)055]
#ref(11)[S. Endlich, A. Nicolis, R. Penco, Phys. Rev. D89, 065006 (2014). https://doi.org/10.1103/PhysRevD.89.065006]
#ref(12)[T. Brauner, H. Watanabe, Phys. Rev. D89, 085004 (2014). https://doi.org/10.1103/PhysRevD.89.085004]
#ref(13)[P. Creminelli, M. Serone, G. Trevisan, E. Trincherini, J. High Energy Phys. 02, 037 (2015). https://doi.org/10.1007/JHEP02(2015)037]
#ref(14)[R. Klein, D. Roest, D. Stefanyszyn, J. High Energy Phys. 10, 051 (2017). https://doi.org/10.1007/JHEP10(2017)051]
#ref(15)[B. Finelli, J. High Energy Phys. 03, 075 (2020). https://doi.org/10.1007/JHEP03(2020)075]
#ref(16)[I. Kharuk, A. Shkerin, Phys. Rev. D98, 125016 (2018). https://doi.org/10.1103/PhysRevD.98.125016]
#ref(17)[R. Jackiw, V.P. Nair, Phys. Lett. B480, 237 (2000). https://doi.org/10.1016/S0370-2693(00)00379-8]
#ref(18)[M. de Montigny, J. Niederle, A.G. Nikitin, J. Phys. A39, 9365 (2006). https://doi.org/10.1088/0305-4470/39/29/026]
]