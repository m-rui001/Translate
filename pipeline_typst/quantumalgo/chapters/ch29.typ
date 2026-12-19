#import "../template.typ": *

== 第 29 章　量子信号处理

量子信号处理是一个强大的框架 [80]。给定一个用所谓块编码表示的算子，我们可以通过量子比特化 [81] 的概念，将关于它的谱信息编码到一个量子比特中，然后利用量子信号处理对其进行变换，从而实现该块编码算子的某个函数。将这种方法应用于哈密顿量模拟问题，并使用上一讲讨论的无感知振幅放大方法来提高块编码演化的振幅，就可以用最优的复杂度折中模拟稀疏哈密顿量。这些技术还可以应用于各种其他算法 [54]。

=== 29.1　块编码

如果一个酉变换 $U$ 满足

#eqn("29.1")[$ U = mat(A, dots.c; dots.c, dots.c) = |0⟩⟨0| ⊗ A + dots.c $]

其中 $|0⟩$ 表示辅助比特寄存器的第一个计算基态，那么我们称 $U$ 是矩阵 $A$ 的块编码。等价地，我们可以写成

$ A = (⟨0| ⊗ I) U (|0⟩ ⊗ I). $

注意，要使 $A$ 具有块编码，必须满足 $||A|| <= 1$。不过，我们经常考虑经过重新缩放的块编码。注意到，对于任意 $alpha >= ||A||$，我们都可以块编码 $A/alpha$。可以将 $alpha$ 看作衡量块编码质量的参数，其值越小越好。

显然，一个高效的量子电路可以块编码它自身，但我们也可以为许多其他类型的矩阵给出高效的块编码。特别地，我们可以高效地块编码稀疏矩阵。设 $A in CC^(N times N)$ 是 $d$-稀疏的，并且其行和列都可以高效计算（按照第 27.4 节的含义）。此外，设 $max_(i,j) |A_(i,j)| <= 1$（这一假设不失一般性，因为我们总是可以对 $A$ 重新缩放，并相应改变块编码常数 $alpha$）。那么，我们可以高效实现作用在 $CC^(3 times N times N)$ 上的酉算子 $R$ 和 $C$，使得

#eqn("29.2")[$ R : |0⟩|0⟩|i⟩ |-> |0⟩ 1/sqrt(d) sum_(k=1)^N sqrt(A_(i,k)^*) |i⟩|k⟩ + |1⟩|i⟩|mu_i⟩ $]

#eqn("29.3")[$ C : |0⟩|0⟩|j⟩ |-> |0⟩ 1/sqrt(d) sum_(ell=1)^N sqrt(A_(ell,j)) |ell⟩|j⟩ + |2⟩|j⟩|nu_j⟩ $]

其中，对所有 $i,j in [N]$，$|mu_i⟩,|nu_j⟩ in CC^N$ 为某些态。（这可以用与第 28.2 节所讨论的实现对应于某个哈密顿量的量子游走类似的技术来完成。）于是有

#eqn("29.4")[
$ ⟨0|⟨0|⟨i|R^dagger C|0⟩|0⟩|j⟩ = 1/d sum_(k,ell=1)^N sqrt(A_(i,k) A_(ell,j)) ⟨i,k|ell,j⟩ $
]

#eqn("29.5")[
$ = A_(i,j)/d $
]

因此，$R^dagger C$ 是 $A/d$ 的一个块编码。

注意，第 28.3 节中构造的算子 $W$ 是缩小后的（近似）酉矩阵 $tilde(U)/s$ 的一个块编码，如式 (28.21) 所示。该节讨论的无关振幅放大技术给出了一种以 $O(1/s)$ 的代价将其转化为 $tilde(U)$ 的块编码的方法。（严格来说，我们需要一个鲁棒的振幅放大版本来处理 $tilde(U)$ 并非严格酉算子的情形 [25，引理 6]。）

块编码还具有良好的封闭性质。特别地，给定 $A$ 和 $B$ 的高效块编码，我们可以构造 $A B$ [54，第 4.3 节] 和 $alpha A+beta B$ [54，第 4.4 节] 的高效块编码。

=== 29.2　量子信号处理

一个关键问题是将某个矩阵的块编码变换为另一个相关矩阵的块编码。特别地，给定 $A$ 的一个块编码，我们何时能够生成 $f(A)$ 的块编码，又需要付出怎样的代价？量子信号处理正是研究这一问题。

本节介绍 Low、Yoder 和 Chuang [82] 的一个结果，该结果说明了如何对 $2 times 2$ 矩阵执行这种变换。这一结果是量子信号处理概念的核心，并且可以推广到更高维算子，从而有效地对其执行量子信号处理。

假设给定一个单量子比特旋转

#eqn("29.6")[
$ W(x) := mat(sqrt(x), i sqrt(1-x^2); i sqrt(1-x^2), x) = e^(i arccos(x) sigma_x). $
]

我们的目标是生成一个其元素均为 $x$ 的多项式的矩阵。为此，可以在各个 $W(x)$ 门之间穿插 $z$ 旋转，从而得到如下电路

#eqn("29.7")[$ W_Phi(x) := e^(i phi_0 sigma_z) W(x)e^(i phi_1 sigma_z)W(x) dots.c W(x)e^(i phi_k sigma_z) $]

其中 $Phi := (phi_0,phi_1,dots.c,phi_k)$。以这种方式能够实现的 $W(x)$ 的函数由下面的引理刻画。

#thm("引理", "29.1")[（[54，定理 3]）存在 $Phi in RR^(k+1)$，使得

#eqn("29.8")[$ W_Phi(x) = mat(P(x), i Q(x)sqrt(1-x^2); i Q^*(x)sqrt(1-x^2), P^*(x)) $]

当且仅当 $P,Q in CC[x]$ 满足：

(i) $deg(P) <= k$ 且 $deg(Q) <= k-1$，

(ii) $P$ 的奇偶性与 $k$ 模 $2$ 同余，$Q$ 的奇偶性与 $k-1$ 模 $2$ 同余，以及

(iii) 对所有 $x in [-1,1]$，都有 $|P(x)|^2+(1-x^2)|Q(x)|^2=1$。

（这里称偶函数的奇偶性为 $0$，奇函数的奇偶性为 $1$。）
]

#proof[首先，我们对 $k$ 作归纳，证明式 (29.8) 蕴含这三个条件。

对于基例，当 $k=0$ 时，$W(phi_0)=e^(i phi_0 sigma_z)$ 给出 $P(x)=e^(i phi_0)$ 和 $Q(x)=0$，它们满足条件 (i)–(iii)。

对于归纳步骤，假设式 (29.8) 满足这三个条件。于是

#eqn("29.9")[$ W(phi_0,dots.c,phi_(k+1)) = mat(P(x), i Q(x)sqrt(1-x^2); i Q^*(x)sqrt(1-x^2), P^*(x)) W(x)e^(i phi_k sigma_z) $]

#eqn("29.10")[$ = mat(P(x), i Q(x)sqrt(1-x^2); i Q^*(x)sqrt(1-x^2), P^*(x)) mat(x e^(i phi_k), i e^(-i phi_k)sqrt(1-x^2); i e^(i phi_k)sqrt(1-x^2), x e^(-i phi_k)) $]

#eqn("29.11")[$ = mat(e^(i phi_k)(x P(x)-(1-x^2)Q(x)), i e^(-i phi_k)(P(x)+x Q(x))sqrt(1-x^2); i e^(i phi_k)(P^*(x)+x Q^*(x))sqrt(1-x^2), e^(-i phi_k)(x P^*(x)-(1-x^2)Q^*(x))) $]

#eqn("29.12")[
$ = mat(
  tilde(P)(x), i tilde(Q)(x) sqrt(1-x^2);
  i tilde(Q)^*(x) sqrt(1-x^2), tilde(P)^*(x)
) $
]

其中

#eqn("29.13")[
$ tilde(P)(x) := e^(i phi_k)(x P(x) - (1-x^2) Q(x)) $
]

#eqn("29.14")[
$ tilde(Q)(x) := e^(-i phi_k)(P(x) + x Q(x)) $
]

显然满足这三个条件（第三条由酉矩阵的乘积仍为酉矩阵这一事实推出）。

反过来，我们对 $k$ 作归纳，证明这三个条件足以构造分解 (29.8)。

当 $k=0$ 时，$deg(P)=0$，因此由 (iii) 可知存在某个 $phi_0 in RR$ 使得 $P(x)=e^(i phi_0)$，且 $Q(x)=0$。

对于归纳步骤，观察到条件 (iii) 中的量为

#eqn("29.15")[
$ |P(x)|^2 + (1-x^2)|Q(x)|^2 = P(x)P^*(x) + (1-x^2)Q(x)Q^*(x) $
]

它是关于 $x$ 的多项式。由于该多项式恒等于 $1$，必须有 $ell := deg(P) = deg(Q-1)$，并且它们的首项系数满足 $|p_ell| = |q_(ell-1)|$，从而在 (29.15) 中相互抵消。选取 $phi_k in RR$ 使得 $e^(2i phi_k) = p_ell / q_(ell-1)$，并考虑

#eqn("29.16")[
$ mat(
  P(x), i Q(x) sqrt(1-x^2);
  i Q^*(x) sqrt(1-x^2), P^*(x)
) e^(-i phi_k sigma_z) W^dagger(x) \
= mat(
  P(x), i Q(x) sqrt(1-x^2);
  i Q^*(x) sqrt(1-x^2), P^*(x)
) mat(
  x e^(i phi_k), -i e^(-i phi_k) sqrt(1-x^2);
  -i e^(i phi_k) sqrt(1-x^2), x e^(-i phi_k)
) $
]

#eqn("29.17")[
  $ = mat(
    x e^(i phi_k) P(x) + e^(-i phi_k) Q(x)(1-x^2),
    -i e^(i phi_k) P(x) sqrt(1-x^2) + i e^(-i phi_k) x Q(x) sqrt(1-x^2);
    i e^(i phi_k) x Q^*(x) sqrt(1-x^2) - i e^(-i phi_k) P^*(x) sqrt(1-x^2),
    e^(i phi_k) Q^*(x)(1-x^2) + e^(-i phi_k) x P^*(x)
  ) $
]

#eqn("29.18")[
  $ = mat(
    overline(P)(x),
    i overline(Q)(x) sqrt(1-x^2);
    i overline(Q)^*(x) sqrt(1-x^2),
    overline(P)^*(x)
  ) $
]

其中

#eqn("29.19")[
  $ overline(P)(x) := x e^(i phi_k) P(x) + e^(-i phi_k)(1-x^2)Q(x) $
]

#eqn("29.20")[
  $ overline(Q)(x) := -e^(i phi_k)P(x) + e^(-i phi_k)x Q(x). $
]

虽然 $overline(P)$ 看起来可能是一个 $ell+1$ 次多项式，但事实上它的次数为 $ell-1$，因为式 (29.19) 中 $x^(ell+1)$ 项的系数为 $e^(i phi_k)p_ell-e^(-i phi_k)q_(ell-1)=0$，这是由 $phi_k$ 的选取所保证的；而 $x^ell$ 项的系数则由条件 (ii) 可知为 0。类似地，$overline(Q)$ 的首项系数为 $-e^(i phi_k)p_ell+e^(-i phi_k)q_(ell-1)=0$，因此其次数为 $ell-2$。奇偶性条件 (ii) 从 $overline(P)$ 和 $overline(Q)$ 的形式很容易看出，而条件 (iii) 则由酉性推出。

因此，根据归纳假设，式 (29.18) 可以写成式 (29.8) 的形式，从而式 (29.16) 左端的矩阵也可以写成这种形式。
]

通过量子比特化将这一分解提升到更高维的情形时，采用一种基于反射的量子信号处理变体会很有用。注意到

#eqn("29.21")[
  $ W(x) = i e^(-i sigma_z pi/4) R(x) e^(i sigma_z pi/4) $
]

其中

#eqn("29.22")[
  $ R(x) := mat(
    x, sqrt(1-x^2);
    sqrt(1-x^2), -x
  ) $
]

是一个单量子比特反射算子。因此有

#eqn("29.23")[
  $ W_Phi(x) = e^(i phi_0 sigma_z) product_(j=1)^k W(x)e^(i phi_j sigma_z) $
]

#eqn("29.24")[$ = i^k e^(i phi_0 sigma_z) product_(j=1)^k e^(-i sigma_z pi/4) R(x) e^(i sigma_z (phi_j + pi/4)) $]

因此，我们也可以利用 $R(x)$ 门与 $sigma_z$ 旋转的乘积来实现引理 29.1 中描述的函数。

=== 29.3　量子比特化

量子比特化是一种工具，它能有效地将高维块编码映射到单个量子比特上，而在这个量子比特上，我们可以应用上一节的量子信号处理框架。该映射依赖于将块编码分解为二维子空间。

考虑式 (29.1) 中厄米矩阵 $A$ 的一个块编码。设 $|psi_lambda⟩$ 是 $A$ 的一个特征向量，满足

$ A|psi_lambda⟩ = lambda|psi_lambda⟩. $

令 $Pi := |0⟩⟨0| ⊗ I$，使得 $Pi U Pi = |0⟩⟨0| ⊗ A = A ⊕ 0 I$。再令 $|lambda⟩ := |0⟩ ⊗ |psi_lambda⟩$，于是

$ Pi U Pi|lambda⟩ = lambda|lambda⟩. $

我们断言，$U$ 将由 $|lambda⟩$ 和 $(I-Pi)U^dagger|lambda⟩$ 张成的空间映射到由 $|lambda⟩$ 和 $(I-Pi)U|lambda⟩$ 张成的空间；若交换 $U^dagger$ 与 $U$ 的角色，反向映射也成立。

为说明这一点，我们计算

#eqn("29.25")[$ U|lambda⟩ = (Pi + (I-Pi))U|lambda⟩ $]

#eqn("29.26")[$ = lambda|lambda⟩ + (I-Pi)U|lambda⟩ $]

以及

#eqn("29.27")[$ U(I-Pi)U^dagger|lambda⟩ = (I-U Pi U^dagger)|lambda⟩ $]

#eqn("29.28")[$ = |lambda⟩ - lambda U|lambda⟩ $]

#eqn("29.29")[$ = (1-lambda^2)|lambda⟩ - lambda(I-Pi)U|lambda⟩. $]

定义归一化态

#eqn("29.30")[$ |lambda^perp⟩ := frac((I-Pi)U, sqrt(1-lambda^2))|lambda⟩, quad |lambda_perp^dagger⟩ := frac((I-Pi)U^dagger, sqrt(1-lambda^2))|lambda⟩, $]

于是可以将上述关系重新写为

#eqn("29.31")[$ U|lambda⟩ = lambda|lambda⟩ + sqrt(1-lambda^2)|lambda^perp⟩ $]

#eqn("29.32")[$ U|lambda_perp^dagger⟩ = sqrt(1-lambda^2)|lambda⟩ - lambda|lambda^perp⟩. $]

换言之，$U$ 具有如下块对角形式：

#eqn("29.33")[$ U = ⊕_(lambda) mat(delim: #none, "", |lambda⟩, |lambda_perp^dagger⟩; #[$⟨lambda|$], lambda, sqrt(1-lambda^2); #[$⟨lambda^perp|$], sqrt(1-lambda^2), -lambda) $]

$ U = lambda |lambda⟩⟨lambda| + sqrt(1-lambda^2) |lambda^perp⟩⟨lambda| - sqrt(1-lambda^2) |lambda⟩⟨lambda^(perp dagger)| + lambda |lambda^perp⟩⟨lambda^(perp dagger)| $

而 $U^dagger$ 具有相同的形式，只是两个基的次序相反。（这里我们忽略一些无关的子空间。）换言之，这些算子都是反射 $R(lambda)$ 在这两个基之间作用的直和。

为了保持这些不变子空间，我们必须交替使用 $U$ 门和 $U^dagger$ 门。因此考虑如下操作序列：

#eqn("29.34")[$ U_Theta := e^(i theta_1 (2 Pi - 1)) U^dagger e^(i theta_2 (2 Pi - 1)) U e^(i theta_3 (2 Pi - 1)) U^dagger e^(i theta_4 (2 Pi - 1)) U dots.c e^(i theta_(k-1) (2 Pi - 1)) U^dagger e^(i theta_k (2 Pi - 1)) U $]

其中 $Theta = (theta_1, dots, theta_k)$（这里 $k$ 为偶数）。适当选择相位 $theta_j$，该序列便可在每个二维子空间内实现基于反射的量子信号处理序列 (29.34)，从而对于任何满足引理 29.1 条件的函数 $P$，$U_Theta$ 都可以是 $P(A)$ 的块编码。

为了用量子电路实现这一序列，我们可以使用一个受 $Pi$ 控制的非门：当主寄存器的态位于 $Pi$ 所投影到的空间中时，该门翻转一个辅助比特的值。用受 $Pi$ 控制的非门对作用于辅助比特上的门 $e^(i phi sigma_z)$ 进行共轭，并令辅助比特初始处于态 $|0⟩$，即可有效地实现操作 $e^(i phi(2Pi-1))$。这也解释了“量子比特化”这一名称：我们将块编码中态所在部分的信息转移到一个量子比特上，从而通过在该量子比特上执行量子信号处理，等效地在高维目标空间上以叠加方式执行量子信号处理。

要应用这种方法，还有几个尚未考虑的细节。在实践中，我们只关心如何选择 $P$（作用在块编码矩阵上的函数），而 $Q$ 可以任意选择，只要它允许量子信号处理分解即可。此外，我们可能希望实现一般的函数，而不一定要求其具有某种特定的奇偶性；这可以通过将偶部和奇部的块编码相加来实现。这里我们不详细讨论这些问题，而只陈述如下最终结果。

#thm("定理", "29.2")[（[54，定理 56]）设 $f in RR[x]$ 是次数为 $d$ 的多项式，并且对所有 $x in [-1,1]$ 都有 $|f(x)| <= 1/2$。设 $U$ 是厄米矩阵 $A$ 的块编码。则存在一个电路，能够使用 $d$ 次 $U$ 和 $U^dagger$ 以及一个受控 $U$ 门，给出 $f(A)$ 的块编码。]

还可以进一步推广，以处理 $A$ 不一定是厄米矩阵的情形；此时可以对其奇异值施加变换 [54]。

=== 29.4　哈密顿量模拟的应用

最后，我们说明如何利用量子信号处理，给出一个模拟稀疏哈密顿量的最优算法。

如第 29.1 节所述，我们可以为稀疏哈密顿量 $H$ 构造一个高效的块编码，其缩放因子为哈密顿量的稀疏度乘以矩阵元绝对值的最大大小。我们的目标是将其转化为演化算子 $e^(-i H t)$ 的块编码。

为此，我们使用 Jacobi-Anger 展开式

#eqn("29.35")[$ e^(i t cos theta) = sum_(k=-infinity)^infinity i^k J_k(t)e^(i k theta) $]

#eqn("29.36")[$ = J_0(t) + 2 sum_(k=1)^infinity i^k J_k(t) cos(k theta) $]

#eqn("29.37")[$ = J_0(t) + 2 sum_(k=1)^infinity i^k J_k(t) T_k(cos theta) $]

其中，$J_k$ 是贝塞尔函数，$T_k(theta)=cos(k theta)$ 是切比雪夫多项式。将该表达式截断到前 $K$ 项，便得到关于 $x$ 的一个 $K$ 次多项式，

#eqn("29.38")[$ J_0(-t) + 2 sum_(k=1)^K i^k J_k(-t)T_k(x) approx e^(-i t x). $]

将这个多项式作为定理 29.2 中的 $f$，并将其缩小 2 倍以满足条件 $f(x) <= 1/2$，同时令 $U$ 为稀疏哈密顿量 $H$ 的块编码，我们便得到 $e^(-i H t)/2$ 的块编码（的良好近似）。

为了理解这一近似的质量，我们必须界定截断无穷级数所产生的误差。这里略去该分析的细节，因为它较为技术性，也没有太多启发性；不过可以证明，误差为 $O((t/2)^K/K!)$ [25]。注意，这与式 (28.6) 中酉算子线性组合方法的误差分析非常相似，但没有那个随 $t$ 指数增长的前因子；正是该前因子使该方法无法达到最优。

这使得我们无法用该方法直接取较大的 $t$ 值。）为了使其达到 $O(epsilon)$，可以证明只需取 [54，引理 59]

#eqn("29.39")[$ K = t + ceil(ln(1/epsilon) / ln(e + ln(1/epsilon)/t)) $]

（而且，这一表达式确实是紧的。）

由于它被缩小了 2 倍，我们需要将其放大回去，才能实现所需的确定性模拟。为此，我们可以使用（鲁棒的）无感知振幅放大，且只会带来常数因子的额外开销。总体而言，这就给出了一个稀疏哈密顿量模拟量子算法，其查询复杂度在 $t$ 和 $epsilon$ 两个参数上都是最优的。
