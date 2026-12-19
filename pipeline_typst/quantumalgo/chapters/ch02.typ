#import "../template.typ": *
#import "../figures.typ": *

== 第 2 章　量子电路的高效普适性

有些通用门集是否比其他门集更好？在经典情形下这不是问题：可能的操作集合是离散的，因此任何作用于常数个比特上的门，都能用任意给定通用门集中的常数个门精确模拟。但我们可能会想象，某些量子门比其他量子门强大得多。例如，给定绕奇特轴旋转奇特角度的两个旋转，如何实现 Hadamard 门可能并不显然；我们也许会担心，以高精度实现这样一个门可能需要非常多次初等操作，其代价随所需精度的变化而急剧恶化。

幸运的是，事实并非如此：用一组单比特和双比特门能够高效实现的酉算子，用另一组这样的门也能高效实现。特别地，我们有下面的结论（参见 [88, 附录 3]、[43] 和 [70, 第 8 章]）。

#thm("定理", "2.1")[（Solovay–Kitaev）固定两个对取逆封闭的通用门集。那么，使用其中一个门集的任意 $t$ 门电路，都可以用另一个门集中的 $t dot poly(log(t/epsilon))$ 个门以精度 $epsilon$ 实现（事实上，存在一个经典算法，可在 $t dot poly(log(t/epsilon))$ 时间内找到这个电路）。]

因此，两个门集不仅在多项式时间归约下等价，而且使用一个门集的算法与使用另一个门集的算法，其运行时间仅相差对数因子。这意味着，即使是多项式的量子加速，对于门集的选择也是稳健的。

=== 2.1　误差的次可加性

我们从下面这个基本事实开始：用一个量子电路近似另一个量子电路时，误差至多线性累积。

#thm("引理", "2.2")[设 $U_i, V_i$ 是酉矩阵，且对所有 $i in {1, 2, dots, t}$ 满足 $||U_i - V_i|| <= epsilon$。则
#eqn("2.1")[$ ||U_t dots U_2 U_1 - V_t dots V_2 V_1|| <= t epsilon. $]
]

#proof[
对 $t$ 归纳。当 $t = 1$ 时引理显然成立。现在假设引理对某个 $t$ 成立。由三角不等式以及范数的酉不变性（对任意酉矩阵 $U, V$ 有 $||U A V|| = ||A||$），
#eqn("2.2-2.6")[
$ ||U_(t+1) U_t dots U_1 - V_(t+1) V_t dots V_1|| \
&= ||U_(t+1) U_t dots U_1 - U_(t+1) V_t dots V_1 + U_(t+1) V_t dots V_1 - V_(t+1) V_t dots V_1|| \
&<= ||U_(t+1) U_t dots U_1 - U_(t+1) V_t dots V_1|| + ||U_(t+1) V_t dots V_1 - V_(t+1) V_t dots V_1|| \
&= ||U_(t+1)(U_t dots U_1 - V_t dots V_1)|| + ||(U_(t+1) - V_(t+1)) V_t dots V_1|| \
&= ||U_t dots U_1 - V_t dots V_1|| + ||U_(t+1) - V_(t+1)|| \
&<= (t+1) epsilon, $
]
于是引理由归纳法得证。
]

因此，为了以总误差至多 $epsilon$ 模拟一个 $t$ 门量子电路，只需以误差至多 $epsilon \/ t$ 模拟每一个单独的门。

=== 2.2　群对易子与恒等元附近的网

为了模拟任意单个门，策略是先用群对易子构造一个覆盖恒等元附近极小球的非常精细的网：
#eqn("2.7")[$ ⟦U, V⟧ := U V U^(-1) V^(-1). $]
为了逼近一般的酉算子，我们会有效地把它们平移到恒等元附近。

注意，只需考虑行列式为 $1$ 的酉门（即 $SU(2)$ 中的元素），因为全局相位无关紧要。令
#eqn("2.8")[$ S_epsilon := {U in SU(2) : ||I - U|| <= epsilon} $]
表示恒等元周围的 $epsilon$ 球。给定集合 $Gamma, S subset.eq SU(2)$，如果对任意 $A in S$，都存在 $U in Gamma$ 使得 $||A - U|| <= epsilon$，我们就称 $Gamma$ 是 $S$ 的一个 $epsilon$ 网。下面的结果（稍后证明）说明了群对易子如何帮助我们在恒等元周围构造精细的网。

#thm("引理", "2.3")[若 $Gamma$ 是 $S_epsilon$ 的一个 $epsilon^2$ 网，则 $⟦Gamma, Gamma⟧ := {⟦U, V⟧ : U, V in Gamma}$ 是 $S_(epsilon^2)$ 的一个 $O(epsilon^3)$ 网。]

为了构造任意精细的网，我们递归地应用这一思想。不过，先导出该引理的一个更适合递归的推论会很有帮助。我们希望保持球的大小与网的质量之间的二次关系。如果我们想要一个 $k^2 epsilon^3$ 网（对某个常数 $k$），就希望它能作用于 $S_(k epsilon^(3\/2))$ 中的任意点，而引理只能让我们逼近 $S_(epsilon^2)$ 中的点。为了处理任意 $A in S_(k epsilon^(3\/2))$，我们先令 $W$ 为 $Gamma$ 中离 $A$ 最近的门。对足够小的 $epsilon$，有 $k epsilon^(3\/2) < epsilon$，故 $S_(k epsilon^(3\/2)) subset S_epsilon$，从而 $A in S_epsilon$。由于 $Gamma$ 是 $S_epsilon$ 的 $epsilon^2$ 网，我们有 $||A - W|| <= epsilon^2$，即 $||A W^dagger - I|| <= epsilon^2$，所以 $A W^dagger in S_(epsilon^2)$。于是可以应用引理，找到 $U, V in Gamma$，使得 $||A W^dagger - ⟦U, V⟧|| = ||A - ⟦U, V⟧ W|| <= k^2 epsilon^3$。换言之，若 $Gamma$ 是 $S_epsilon$ 的 $epsilon^2$ 网，则 $⟦Gamma, Gamma⟧ Gamma := {⟦U, V⟧ W : U, V, W in Gamma}$ 是 $S_(k epsilon^(3\/2))$ 的一个 $k^2 epsilon^3$ 网。

现在设 $Gamma_0$ 是 $S_(epsilon_0)$ 的一个 $epsilon_0^2$ 网，并对所有正整数 $i$ 令 $Gamma_i := ⟦Gamma_(i-1), Gamma_(i-1)⟧ Gamma_(i-1)$。那么 $Gamma_i$ 是 $S_(epsilon_i)$ 的一个 $epsilon_i^2$ 网，其中 $epsilon_i = k epsilon_(i-1)^(3\/2)$。解此递推可得 $epsilon_i = (k^2 epsilon_0)^((3\/2)^i) \/ k^2$。

=== 2.3　Solovay–Kitaev 定理的证明

有了这些工具，我们就可以证明主要结果了。

#proof[
只需考虑如何用给定通用门集 $Gamma$ 中的门序列，以精度 $epsilon$ 逼近任意 $U in SU(2)$。

首先，我们取 $Gamma$ 中元素的乘积，构成一个新的通用门集 $Gamma_0$，它是 $SU(2)$ 的一个 $epsilon_0^2$ 网，其中 $epsilon_0$ 是某个充分小的常数。因为 $Gamma$ 是通用的，我们知道可以做到这一点。由于 $epsilon_0$ 是常数，构造 $Gamma_0$ 的额外开销是常数。

现在可以找到 $V_0 in Gamma_0$，使得 $||U - V_0|| <= epsilon_0^2$。由 $||U - V_0|| = ||U V_0^dagger - I||$，可知 $U V_0^dagger in S_(epsilon_0^2)$。若 $epsilon_0$ 充分小，则 $epsilon_0^2 < k epsilon_0^(3\/2) = epsilon_1$，故 $U V_0^dagger in S_(epsilon_1)$。

由于 $Gamma_0$ 是 $SU(2)$ 的 $epsilon_0^2$ 网，它特别也是 $S_(epsilon_0)$ 的 $epsilon_0^2$ 网。从而由上面的论证，$Gamma_1$ 是 $S_(epsilon_1)$ 的 $epsilon_1^2$ 网，于是可以找到 $V_1 in Gamma_1$，使得 $||U V_0^dagger - V_1|| <= epsilon_1^2 < k epsilon_1^(3\/2) = epsilon_2$，即 $U V_0^dagger V_1^dagger in S_(epsilon_2)$。

一般地，假设已给定 $V_0, V_1, dots, V_(i-1)$，使得 $U V_0^dagger V_1^dagger dots V_(i-1)^dagger in S_(epsilon_i)$。由于 $Gamma_i$ 是 $S_(epsilon_i)$ 的 $epsilon_i^2$ 网，可以找到 $V_i in Gamma_i$，使得 $||U V_0^dagger V_1^dagger dots V_(i-1)^dagger - V_i|| <= epsilon_i^2$。进而推出 $U V_0^dagger V_1^dagger dots V_i^dagger in S_(epsilon_(i+1))$。

将此过程重复 $t$ 次，便得到 $U$ 由 $V_t dots V_1 V_0$ 给出的非常好的近似：特别地，有 $||U - V_t dots V_1 V_0|| <= epsilon_t^2$。假设把 $Gamma_0$ 中的门视为初等门。（这些门只需用 $Gamma$ 中常数个门即可实现，因此如果只把 $Gamma$ 中的门算作初等门，只会多出常数因子开销。）实现 $Gamma_i$ 中一个门所需的初等门数为 $5^i$，所以近似中门的总数为 $sum_(i=0)^t 5^i = (5^(t+1) - 1)\/4 = O(5^t)$。为使总误差至多 $epsilon$，需要 $epsilon_t^2 = ((k^2 epsilon_0)^((3\/2)^t) \/ k^2)^2 <= epsilon$，即
#eqn("2.9")[$ (3/2)^t > 1/2 (log(k^4 \/ epsilon)) / (log(1 \/ (k^2 epsilon_0))). $]
因此所用的门数为 $O(log^nu (1\/epsilon))$，其中 $nu = log 5 \/ log(3\/2)$。

至此，可能还不清楚能否快速找到这个近似，因为 $Gamma_i$ 包含大量点，所以我们需要谨慎考虑如何找到 $U V_0^dagger V_1^dagger dots V_(i-1)^dagger$ 的一个良好近似 $V_i in Gamma_i$。不过，通过递归地构造该近似，可以证明这一过程的运行时间为 $poly(log(1\/epsilon))$。在证明引理之后，如何做到这一点会变得更加清楚；这里我们将细节留作练习。
]

=== 2.4　引理 2.3 的证明

现在还需要证明该引理。一个关键思想是在李群 $SU(2)$ 与其李代数之间转换，也就是说，转换到生成这些酉算子的哈密顿量。特别地，任意 $A in SU(2)$ 都可以表示为 $A = e^(i arrow(a) dot arrow(sigma))$，其中 $arrow(a) in RR^3$，而 $arrow(sigma) = (sigma_x, sigma_y, sigma_z)$ 是由泡利矩阵组成的向量。注意，不失一般性，我们可以取 $||arrow(a)|| <= pi$。

在证明中，$SU(2)$ 的下列基本事实将很有用。

(i) $||I - e^(i arrow(a) dot arrow(sigma))|| = 2 sin(||arrow(a)||\/2) = ||arrow(a)|| + O(||arrow(a)||^3)$

(ii) 若 $||arrow(b)||, ||arrow(c)|| <= epsilon$，则 $||e^(i arrow(b) dot arrow(sigma)) - e^(i arrow(c) dot arrow(sigma))|| = ||arrow(b) - arrow(c)|| + O(epsilon^3)$

(iii) $[arrow(b) dot arrow(sigma), arrow(c) dot arrow(sigma)] = 2i (arrow(b) times arrow(c)) dot arrow(sigma)$

(iv) $||⟦e^(i arrow(b) dot arrow(sigma)), e^(i arrow(c) dot arrow(sigma))⟧ - e^(-[arrow(b) dot arrow(sigma), arrow(c) dot arrow(sigma)])|| = O(||arrow(b)|| ||arrow(c)|| (||arrow(b)|| + ||arrow(c)||))$

这里，大 $O$ 记号在 (i) 中是关于 $||arrow(a)|| -> 0$ 而言的，在 (iv) 中则是关于 $||arrow(b)||, ||arrow(c)|| -> 0$ 而言的。

#proof[引理 2.3 的证明。设 $A in S_(epsilon^2)$。我们的目标是找到 $U, V in Gamma$，使得 $||A - ⟦U, V⟧|| = O(epsilon^3)$。

取 $arrow(a) in RR^3$ 使得 $A = e^(i arrow(a) dot arrow(sigma))$。由于 $A in S_(epsilon^2)$，由 (i) 可知，我们可以取 $arrow(a)$ 使得 $||arrow(a)|| = O(epsilon^2)$。

然后取 $arrow(b), arrow(c) in RR^3$，使得 $-2 arrow(b) times arrow(c) = arrow(a)$。我们可以选择这两个向量正交且长度相等，使得 $||arrow(b)|| = ||arrow(c)|| = ||arrow(a)||\/2 = O(epsilon)$。令 $B = e^(i arrow(b) dot arrow(sigma))$，$C = e^(i arrow(c) dot arrow(sigma))$。那么 $A$ 与 $⟦B, C⟧$ 的唯一差别，就是对易子与群对易子之间的差别，由 (iv) 它是 $O(epsilon^3)$。

然而，我们需要从网 $Gamma$ 中选择点。因此令 $U = e^(i arrow(u) dot arrow(sigma))$ 为 $Gamma$ 中最接近 $B$ 的元素，令 $V = e^(i arrow(v) dot arrow(sigma))$ 为 $Gamma$ 中最接近 $C$ 的元素。由于 $Gamma$ 是 $S_epsilon$ 的 $epsilon^2$ 网，我们有 $||U - B|| <= epsilon^2$ 和 $||V - C|| <= epsilon^2$，特别地（由 (ii)）有 $||arrow(u) - arrow(b)|| = O(epsilon^2)$ 以及 $||arrow(v) - arrow(c)|| = O(epsilon^2)$。

现在由三角不等式，
#eqn("2.10")[$ ||A - ⟦U, V⟧|| <= ||A - e^(2i(arrow(u) times arrow(v)) dot arrow(sigma))|| + ||e^(2i(arrow(u) times arrow(v)) dot arrow(sigma)) - ⟦U, V⟧||. $]
对第一项，利用 (ii) 可得
#eqn("2.11-2.15")[
$ ||A - e^(2i(arrow(u) times arrow(v)) dot arrow(sigma))|| &= ||e^(2i(arrow(b) times arrow(c)) dot arrow(sigma)) - e^(2i(arrow(u) times arrow(v)) dot arrow(sigma))|| \
&<= 2 ||arrow(b) times arrow(c) - arrow(u) times arrow(v)|| + O(epsilon^3) \
&= 2 ||(arrow(b) - arrow(u) + arrow(u)) times (arrow(c) - arrow(v) + arrow(v)) - arrow(u) times arrow(v)|| + O(epsilon^3) \
&= 2 ||(arrow(b) - arrow(u)) times (arrow(c) - arrow(v)) + (arrow(b) - arrow(u)) times arrow(v) + arrow(u) times (arrow(c) - arrow(v))|| + O(epsilon^3) \
&= O(epsilon^3). $
]
对第二项，利用 (iii) 和 (iv) 得
#eqn("2.16")[$ ||e^(2i(arrow(u) times arrow(v)) dot arrow(sigma)) - ⟦U, V⟧|| = ||e^(-[arrow(u) dot arrow(sigma), arrow(v) dot arrow(sigma)]) - ⟦U, V⟧|| = O(epsilon^3). $]
引理得证。
]

注意，相比上述版本，这一构造还可以作一定改进。此外，它还可以推广到任意 $N$ 的 $SU(N)$。一般而言，其代价随 $N^2$ 指数增长，但对于任何固定的 $N$，这只是一个常数。

Solovay–Kitaev 定理要求门集对取逆运算封闭，这是一个技术条件。由于群对易子中包含可用门的逆，上述证明策略离不开这一条件。不过，也可以证明一个不带此条件的定理版本 [26]。
