#import "../style.typ": *
#chapter(9)[置信上界算法：极小极大最优性]

#heading(level: 2)[置信上界算法：极小极大最优性]

我们证明了在最后两章中分析的 UCB 的 $p$ 型变体具有最坏情况遗憾 $R_n = O(sqrt(k n log(n)))$。此外，在习⁠题 6.8 中，你们证明了一种消除算法可以达到 $R_n = O(sqrt(k n log(k)))$。通过修改算法的置信水平，可以完全消除对数因子。在 UCB 的基础上，直接命名为“随机情形下的极小极大最优策略”（MOSS）的算法是首个进行这一修改的算法，下文予以呈现。MOSS 再次依赖于先验的时间视界知识，这一要求可以被放松，详见 注记。

术语“极小极大”之所以被使用，是因为除去常数因子外，本章所证明的最坏情况界无法被任何算法改进。下界讨论推迟到 第 IV 部分。

#heading(level: 3)[MOSS 算法]

算法 7 给出了 MOSS 的伪代码，它再次是 UCB 族的一个实例。其主要新颖之处在于，置信水平是根据单个臂的选择次数 $T_i(t-1)$ 以及 $n$ 和 $k$ 来确定的。

#algo("7", [MOSS], [
  #algoline("1:")[输入 $n$ 和 $k$]
  #algoline("2:")[每个臂先各选择一次]
  #algoline("3:")[此后选择 $A_t = op("argmax")_i hat(mu)_i(t-1) + sqrt(4/T_i(t-1) * log_+ (n/(k T_i(t-1))))$，其中 $log_+(x) = log max\{1, x\}$]
])

#thm("9.1")[对任意 1-亚高斯赌博机，算法 7 的遗憾满足
$R_n <= 39 sqrt(k n) + sum_(i=1)^k Delta_i$.]

在证明之前，我们先陈述并证明一个 推论 5.5 的加强版。

#thm("9.2")[设 $X_1, X_2, . . . , X_n$ 为相互独立的 $sigma$-亚高斯随机变量，且 $S_t = sum_(s=1)^t X_s$。则对任意 $epsilon > 0$，
#eqn("(9.1)", $P(exists t <= n : S_t >= epsilon) <= exp(- epsilon^2/(2 n sigma^2))$)]

式 (9.1) 中的界与 推论 5.5 的一个简单重述中关于 $P(S_n >= epsilon)$ 的界相同，因此这个新结果更强。

#proof[
由亚高斯随机变量的定义及 引理 5.4，
$E[exp(lambda S_n)] <= exp(n sigma^2 lambda^2 / 2)$.
然后，取 $lambda = epsilon/(n sigma^2)$，得到
#ceq($ P(exists t <= n : S_t >= epsilon) &= P(max_(t <= n) exp(lambda S_t) >= exp(lambda epsilon)) \
  &<= E[exp(lambda S_n)] / exp(lambda epsilon) \
  &<= exp(n sigma^2 lambda^2 / 2 - lambda epsilon) \
  &= exp(- epsilon^2 / (2 n sigma^2)). $)
第一个不等式是新颖之处，它由 Doob 的次鞅不等式（定理 3.10）以及 $exp(lambda S_t)$ 关于由 $X_1, X_2, . . . , X_n$ 生成的滤子构成次鞅（习⁠题 9.1）这一事实所推出。
]

在证明 定理 9.1 之前，我们还需要再证明一个引理，用以界定最优臂的下标曾降至其实际均值以下过多的概率。该引理的证明依赖于一个被称为“剥离装置”（peeling device）的工具，它是概率论中的重要技术，并且在赌博机之外还有许多应用。例如，它可用于证明著名的迭代对数律。

#lem("9.3")[设 $delta in (0, 1)$，$X_1, X_2, . . .$ 相互独立且 1-亚高斯，且 $hat(mu)_t = 1/t sum_(s=1)^t X_s$。则对任意 $Delta > 0$，
$P(exists s >= 1 : hat(mu)_s + sqrt((4 + 1/s)/s * log(1/(s delta))) + Delta <= 0) <= 2 * 15 delta / Delta$.]

#proof[令 $S_t = t hat(mu)(u)_t$。则

#ceq($P(exists s ≥ 1 : hat(mu)(u)_s + sqrt(4/s log(1 + 1/(s δ))) + Δ ≤ 0)$)

#ceq($= P(exists s ≥ 1 : S_s + 2 sqrt(s log(1 + 1/(s δ))) + s Δ ≤ 0)$)

#ceq($≤ sum_(j=0)^(∞) P(exists s ∈ [2^j, 2^(j+1)]) : S_s + 2 sqrt(s log(1 + 1/(s δ))) + s Δ ≤ 0)$)

#ceq($≤ sum_(j=0)^(∞) P(exists s ≤ 2^(j+1) : S_s + 2 sqrt(2^(j+1) log(1 + 1/(2^(j+1)δ))) + s Δ ≤ 0)$)

#ceq($≤ sum_(j=0)^(∞) exp(− (2^(j+2) log(1 + 1/(2^(j+1)δ)) + 2^j Δ)^2 / 2^(j+2))$)

#ceq($≤ δ sum_(j=0)^(∞) 2^(j+1) exp(−Δ^2 2^(j-2))$)]

第一条不等式来自对几何网格用联合界。第二步是直接的，但很重要，因为它为应用定理 9.2 做好了准备。其余部分纯粹是代数的：

#ceq($sum_(j=0)^(∞) exp(− (2^(j+2) log(1 + 1/(2^(j+1)δ)) + 2^j Δ)^2 / 2^(j+2)) ≤ δ sum_(j=0)^(∞) 2^(j+1) exp(−Δ^2 2^(j-2))$)

#ceq($≤ 8δ/(e Δ^2) + δ integral_(0)^(∞) 2^(s+1) exp(−Δ^2 2^(s-2)) d s ≤ 2δ/Δ$)

上面第一条不等式成立是因为对任意 $a, b ≥ 0$ 有 $(a + b)^2 ≥ a^2 + b^2$；倒数第二步则是注意到被积函数是单峰的，且其最大值为 $8δ/(e Δ^2)$。对这样的函数 $f$，有界 $sum_(j=a)^b f(j) ≤ max_(s ∈ [a, b]) f(s) + integral_a^b f(s) d s$。

#proof[证明定理 9.1 如下。像往常一样，我们不失一般性地假设第一个臂是最优的，即 $mu_1 = mu^*$。在这个精细分析中，论证最优臂以很高的概率充分乐观已经不再令人满意，因为一个臂被线性频繁播放的概率需要依赖于它的次优间隙。规避这个困难的方法是基于期望乐观量的论证。定义一个随机变量 $Δ$，它衡量最优臂的索引下降到其真实均值以下的程度：

#ceq($Δ = mu_1 − min_(s ≤ n) ( hat(mu)(u)_(1s) + sqrt( 4/s log_(+)( floor(n)/(k s) ) ) )$)

次优间隙远大于 $Δ$ 的臂不会被播放得太频繁；次优间隙小于 $Δ$ 的臂可能被线性频繁播放，但 $Δ$ 的期望足够小，以至于这种代价很小。利用基本]

遗憾分解（引理 引理 4.5）以及根据次优差是否小于或大于 $2∆$ 来划分动作，得到

#ceq($ R_n = sum_(i: ∆_i > 0) ∆_i E[T_i(n)] &≤ E[2n∆ + sum_(i: ∆_i > 2∆) ∆_i T_i(n)] \
  &≤ E[2n∆ + 8 sqrt(k n) + sum_(i: ∆_i > max\{2∆, 8 sqrt(k/n)\}) ∆_i T_i(n)] $)

第一个项用 命题 2.8 和 引理 9.3 即可轻松界定：

#ceq($ E[2n∆] = 2n E[∆] = 2n ∫_0^∞ P(∆ ≥ x) d x &≤ 2n ∫_0^∞ min\{1, 15k/(n x^2)\} d x \
  &≤ 16 sqrt(k n) $)

对次优臂 $i$，定义

#ceq($ κ_i = sum_(s=1)^n I( hat(µ)_i^s + (4/s) log_(+)( n/(k s) ) ≥ µ_i + ∆_i/2 ) $)

选择 $κ_i$ 的原因在于：对于次优差 $∆_i > 2∆$ 的臂 $i$，最优臂的指数始终大于 $µ_i + ∆_i/2$，因此 $κ_i$ 是臂 $i$ 被播放次数的上界，即 $T_i(n)$。若 $∆_i ≥ 8 (k/n)^(1/2)$，则由 引理 8.2 可对 $∆_i κ_i$ 的期望加以界定：

#ceq($ ∆_i E[κ_i] &≤ 1/∆_i + ∆_i E[ sum_(s=1)^n I( hat(µ)_i^s + (4/s) log( (2 s)/k + (n ∆_i)/2 ) ≥ µ_i + ∆_i/2 ) ] \
  &≤ 1/∆_i + ∆_i + (8/∆_i) dot 2 log( n∆_i/k ) + 2π log( n∆_i/k + 1 ) \
  &≤ n/(8 k) + ∆_i + (n/k) (4 log(8 + 2π) + log(8 + 1)) ≤ ∆_i + 15 n/k $)

其中第一个不等式是通过将对数中的 $s$ 替换为 $1/∆_i^2$，并加上 $∆_i × 1/∆_i^2$ 的修正项而得到的，以补偿前 $∆_i^(-2)$ 轮中该界不成立的部分。然后我们使用 引理 8.2 以及对 $p ∈ [0,1]$、正的 $a$ 和 $x ≥ e/√a$，函数 $x ↦ x^(-1-p) log_(+)(a x^2)$ 的单调性。最后一个不等式

由朴素地把 $1/8 + 4 log 8 + 2 pi log 8 + 1 <= 15$ 界定，即得右端：

#ceq($ E[ sum_(i: Δ_i > max(sqrt(2Δ), 8 k/n)) Δ_i T_i(n)] \
  &<= E[ sum_(i: Δ_i > sqrt(8 k/n)) Δ_i κ_i] \
  &<= sum_(i: Δ_i > sqrt(8 k/n)) Δ_i (sqrt(n/k) + 15) \
  &<= 15 sqrt(n k) + sum_(i=1)^k Δ_i $)

合并所有结果，我们得到

$R_n <= 39 sqrt(k n) + sum_(i=1)^k Δ_i$。

#heading(level: 2)[两个问题]

MOSS 并不是终极算法。这里我们指出其两个缺陷。

#heading(level: 3)[相对 UCB 的次优性]

尽管 MOSS 近似渐近最优（注记 1），但 MOSS 的所有变体都可能在某些情形下远差于 UCB。这种不愉快之处被极小极大与渐近最优性准则掩盖，这突显了完整的有限时间上界与下界的重要性。见证此失败的是一个相当简单的反例。令所有臂的奖励为方差为 1 的高斯分布，并取 $n = k^3$，$mu_1 = 0$，$mu_2 = - sqrt(k/n)$，且对所有 $i > 2$ 有 $mu_i = -1$。由定理 8.1，我们有

$R_n^("UCB") = O(k log k)$，

而 MOSS 的遗憾为

$R_n^("MOSS") = Omega(sqrt(k n)) = Omega(k^2)$。

对此声明的严格证明相当微妙，但我们鼓励读者尝试理解它为何在直觉上成立。

#heading(level: 3)[不稳定性]

过分努力降低期望遗憾有隐藏成本，即遗憾的分布变得较少良好。考虑一个次优间隙为 $Δ$ 的双臂高斯赌博机。随机（伪）遗憾为 $hat(R)_n = sum_(t=1)^n Δ_(A_t)$，对于一个仔细调参的算法，其大致呈双峰分布：

#ceq($
hat(R)_n ≈ cases(n Δ & "以概率" δ, Δ log(1/δ) & "否则")
$)

其中 $delta$ 是策略的一个参数，决定最优臂被误识别的可能性。积分后，有
#ceq($R_n = E[hat(R)_n] = O(n Delta delta + (1/Delta) log(1/delta))$)
选择 $delta$ 以使期望遗憾最小，该选择依赖于 $Delta$，并且近似为 $1/(n Delta^2)$。采用该选择时，遗憾为
#ceq($R_n = O((1/Delta)(1 + log(n Delta^2)))$)
当然，$Delta$ 事先并不知道，但它可以在线估计，使得上述界实际上可由一个不知道 $Delta$ 的自适应策略实现（习⁠题 9.3）。令 $F$ 为（非正式）事件 $hat(R)_n = Omega(n Delta)$。问题在于，当选择 $delta = 1/(n Delta^2)$ 以使期望遗憾最小时，失败导致的二阶矩为
#ceq($E[I_F hat(R)_n^2] = Omega(n)$)
另一方面，通过选择 $delta = (n Delta)^(-2)$，遗憾仅略微增至
#ceq($R_n = O((1/Delta)(1/n + log(n^2 Delta^2)))$)
然而，失败导致的遗憾的二阶矩为 $E[I_F hat(R)_n^2] = O(1)$。

#heading(level: 2)[注记]

#noteitem("1", [MOSS 非常接近渐近最优。你可以证明
$lim sup_(n -> infinity) R_n/log(n) <= sum_(i: Delta_i > 0) 4/Delta_i$。
通过稍微修改算法，甚至可以把四（4）换成二（2），从而恢复最优的渐近遗憾。技巧是略微增大 $g$，并把探索奖励中的四换成二。然后主要任务是重新证明引理 9.3，其做法是把区间 $[2^j, 2^(j+1)]$ 换成更小的区间 $[xi^j, xi^(j+1)]$，其中 $xi$ 随后被调节使其略大于 1。这一过程在 Garivier [2013] 中被详细说明。当奖励分布实际为高斯分布时，有一种更优雅的技巧，完全避免了分层（peeling）（习⁠题 9.4）。])

#noteitem("2", [减轻第 9.2 节中提出问题的一种方法，是用一个较不激进的置信水平替换 MOSS 使用的下标：
$hat(mu)_i(t-1) + sqrt((4 + log(n/T_i(t-1)))/T_i(t-1))$
（式 (9.2)）
所得算法不会比 UCB 更差，你将在])

习⁠题 9.3表明，它具有 $O(sqrt(n k log k))$ 的无分布遗憾（distribution-free 遗憾）。另一种在伪装下几乎做相同事情的算法称为“改进UCB”（improved UCB），它按阶段运行，并消除置信上界低于某个臂的下置信界的臂 [Auer and Ortner, 2010]。该算法是习⁠题 6.8 的主题。

#noteitem("3", [
克服 MOSS 未达到实例最优性而又不牺牲极小极大最优性的方法，是采用自适应置信水平，使乐观程度与实例相匹配。一位作者提出了两种这样做的方式，分别使用以下指标：

#eqn("(9.3)", $ hat(mu)_i (t - 1) + sqrt( 2 (1 + epsilon) / T_i (t - 1) ) log( ceil(n) / t ), \
  quad "或" quad hat(mu)_i (t - 1) + t sqrt( 2 / T_i (t - 1) log( sum_(j = 1)^n ( n / min\{ T_i (t - 1), T_i (t - 1) T_j (t - 1) \} ) ) ) $)

其中第一个算法称为“最优置信UCB”（optimally confident UCB）[Lattimore, 2015b]，第二个算法称为 AdaUCB [Lattimore, 2018]。这两个算法均极小极大最优（至常数因子），且永不劣于 UCB。后者也渐近最优。如果时域未知，则 AdaUCB 可通过将 n 替换为 t 来修改。对这些算法给出直接的分析仍然是一项挑战。])

#heading(level: 2)[文献注记]

MOSS 由 Audibert 与 Bubeck [2009] 提出，其任意时间（anytime）修改由 Degenne 与 Perchet [2016] 提出。对 MOSS 的一种修改版渐近最优性的证明，可见 Ménard 与 Garivier [2017] 的文章。也有一种面向有界于 [0, 1] 奖励的方差自适应的 MOSS 变体 [Mukherjee et al., 2018]。AdaUCB 及其相关算法由一位作者提出 [Lattimore, 2015b, 2016b, 2018]。修改置信水平的思想已在多处出现，最早见于 Lai [1987]，最近见于 Honda 与 Takemura [2010]。Kaufmann [2018] 也使用了类似式 (9.2) 的置信水平，从而推导出一种基于贝叶斯置信上界的算法。

#heading(level: 2)[习⁠题]

#exer("9.1", [(上鞅性质) 设 $X_1, X_2, ..., X_n$ 适应滤子 $F = (F_t)_t$，且几乎必然有 $EE(X_t | F_(t - 1)) = 0$。证明 $M_t = exp( lambda sum_(s = 1)^t X_s )$ 对任意 $lambda in RR$ 是一个 $F$-上鞅（submartingale）。])

#exer("9.2", [(问题相关界) 令 $Delta_min = min_(i : Delta_i > 0) Delta_i$。证明存在])

#ceq($ R_n <= C frac(k, ∆_"min") log_+ ( n ∆_"min"^2 / k ) + sum_(i=1)^k ∆_i $)

#exer("9.3", [(UCB\*) 设我们将 MOSS 所用指标修改为 $hat(mu)_i (t - 1) + sqrt( 4/T_i (t - 1) log( n / T_i (t - 1) ) )$])
(a) 证明对所有 1-次高斯赌博机，此新策略所受的遗憾至多为
#ceq($ R_n <= C ( sum_(i: ∆_i > 0) ∆_i + sum_(i: ∆_i > 0) 1/∆_i log_+ ( n ∆_i^2 ) ) $)
其中 $C > 0$ 是绝对常数。

(b) 在与前一部分相同的条件下，证明存在绝对常数 $C > 0$，使得
#ceq($ R_n <= C sqrt( k n log(k) + sum_(i=1)^k ∆_i ) $)

(c) 用指标
#ceq($ hat(mu)_i (t - 1) + sqrt( 4/T_i (t - 1) log_+ ( t / T_i (t - 1) ) ) $)
重做 (a) 与 (b)。

#exer("9.4", [(高斯噪声与切线近似) 设 $g(t) = a t + b$，$b > 0$，且 $u(x, t)$ 为 ...])
(a) 证明 $u(x, t) > 0$ 对 $x ∈ (-infinity, g(t))$ 成立，且 $u(x, t) = 0$ 当 $x = g(t)$。

(b) 证明 $u(x, t)$ 满足热方程：
#ceq($ partial_t u(x, t) = 1/2 partial_x^2 u(x, t) $)

(c) 设 $B_t$ 为标准布朗运动，对任意固定的 $t$ 其关于勒贝格测度的密度为
#ceq($ p(x, t) = 1/sqrt(2 pi t) exp( - x^2/(2 t) ) $)
定义 $tau = min \{ t : B_t = g(t) \}$ 为布朗运动首次击中边界的时刻。请戴上你的物理学家帽子（或用功）论证
#ceq($ PP(tau >= t) = integral_(-infinity)^(g(t)) u(x, t) d x $)

(d) 设 $v(t)$ 为时间 $tau$ 关于勒贝格测度的密度，使得
#ceq($ PP(tau <= t) = integral_0^t v(s) d s $)
则
#ceq($ v(t) = sqrt(b/(2 pi t^3)) exp(- g(t)^2/(2 t)) $)

(e) 在最后一部分中，你已建立布朗运动接近线性边界时首达时间的精确密度。这里我们把它推广到非线性边界，但代价是现在我们只得到一个界。设 $f : [0, infinity) -> [0, infinity)$ 是凹的且可微，并令 $lambda : RR -> RR$ 为在 $t$ 处于 $f$ 的切线与 $y$ 轴交点给出的量：$lambda(t) = f(t) - t f'(t)$。令 $tau = min \{ t : B_t = f(t) \}$，并设 $v(t)$ 为 $tau$ 的密度。证明对 $t > 0$，
#ceq($ v(t) <= sqrt(lambda(t)/(2 pi t^3)) exp(- f(t)^2/(2 t)) $)

(f) 设 $X_1, X_2, ...$ 是独立标准高斯随机变量序列。证明
#ceq($ PP[ exists t <= n : sum_(s=1)^t X_s >= f(t) ] <= integral_0^n sqrt(lambda(t)/(2 pi t^3)) exp(- f(t)^2/(2 t)) d t $)

(g) 设 $h : (0, infinity) -> (1, infinity)$ 是凹增函数，使得对某个常数 $c > 0$ 有
#ceq($ log(h(a))/h(a) <= c/a $)
并且 $f(t) = 2t log h(1/(t delta)) + t Delta.$ 证明
#ceq($ PP[ exists t : sum_(s=1)^t X_s >= f(t) ] <= sqrt(2 c delta/(pi Delta)) $)

(h) 证明 $h(a) = 1 + (1 + a) log(1 + a)$ 满足前一部分的要求，且 $c = 11/10$。

(i) 利用你的结果，把 MOSS 修改到奖励为高斯噪声的情形。对算法进行经验比较。

(j) 证明对你修改后的算法，
#ceq($ lim sup_(n -> infinity) R_n/log(n) <= sum_(i : Delta_i > 0) 2/Delta_i $)

提示：上述习⁠题包含若干具有挑战性的部分，并假设读者已具备布朗运动及其按热方程解释的先验知识。对于布朗运动在凹障碍面上的首达时间，我们推荐 Lerche [1986] 的著作为一本不错的参考书。你在第 (d) 部分推导出的方程称为 Bachelier–Lévy 公式，其方法是镜像法。这一理论首次被其中一位作者应用于赌博机中（Lattimore, 2018），读者在处理这些问题时或许会觉得有用。

#noteitem("9.5", [（渐近最优性与次高斯噪声）在最后一道习⁠题中，你修改 MOSS 以证明当噪声为高斯时其渐近最优性。这对次高斯噪声同样可以实现。请遵循本章注释中的建议，改造 MOSS，使得对所有 1-次高斯赌博机，都有
#ceq($ lim sup_(n -> infinity) R_n/log(n) <= sum_(i : Delta_i > 0) 2/Delta_i $)
同时保持性质 $R_n <= C sqrt(k n)$，其中 $C > 0$ 是普适常数。])
