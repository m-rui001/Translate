#import "../style.typ": *
#chapter(12)[Exp3-IX 算法]

#heading(level: 2)[Exp3-IX 算法]

在上一章中，我们证明了 Exp3 的期望遗憾具有次线性上界，但方差却令人沮丧地很大。本章的目标是修改 Exp3，使其遗憾在期望意义下保持较小，并且同时围绕其均值良好集中。这样的结果称为高概率界。通过对算法做微小修改，我们表明：对于每个 $delta in (0, 1)$，存在一个算法，使得以至少 $1 - delta$ 的概率，
#ceq($hat(R)_n = max_(a in cal(A)) sum_(t=1)^n (y_(t,A_t) - y_(t,a)) = O(sqrt(n k log(k/delta)))$)
Exp3 的不良行为之所以发生，是因为重要性加权估计量的方差可能变得非常大。在本章中，我们修改奖励估计量，用引入一些偏差的代价来控制方差。

我们首先总结关于 Exp3 的随机遗憾行为已知的内容。由于我们希望使用基于损失的估计量，因此更便于切换到损失，这就是本章剩余部分所做的事。把式 (11.15) 改写为损失的形式，
#eqn("(12.1)", $hat(L)_n - hat(L)_(n,i) <= frac(log(k), eta) + frac(eta, 2) sum_(j=1)^k hat(L)_(n,j)$)
其中 $hat(L)_n$ 和 $hat(L)_(n,i)$ 由损失估计量 $hat(Y)_(t,j)$ 定义如下
#ceq($hat(L)_n = sum_(t=1)^n sum_(j=1)^k P_(t,j) hat(Y)_(t,j) quad text("and") quad hat(L)_(n,i) = sum_(t=1)^n hat(Y)_(t,i)$)
式 (12.1) 无论损失估计量如何选择都成立，只要它们满足对所有 $t$ 和 $i$ 有 $0 <= hat(Y)_(t,i) <= 1/P_(t,i)$。当然，除非 $hat(Y)_(t,i)$ 是损失 $y_(t,i)$ 的合理估计量，否则式 (12.1) 的左端不会接近遗憾。

我们还需要定义学习者及每个固定动作观测到的损失之和，即
#eqn("(12.1)", $ tilde(L)_n = sum_(t=1)^n x_t and L_(n i) = sum_(t=1)^n x_(t i) $)

像上一章一样，还要按给定臂 $i$ 定义（随机）遗憾如下：
#eqn("(12.2)", $ hat(R)_(n i) = sum_(t=1)^n x_t - sum_(t=1)^n x_(t i) = tilde(L)_n - L_(n i) $)

将上述定义代入式 (12.1) 并整理，相对于臂 $i$ 的遗憾有界为
#eqn("(12.3)", $ hat(R)_(n i) = tilde(L)_n - L_(n i) &= (tilde(L)_n - hat(L)_n) + (hat(L)_n - hat(L)_(n i)) + (hat(L)_(n i) - L_(n i)) \
  &<= log(k)/eta + (tilde(L)_n - hat(L)_n) + (hat(L)_(n i) - L_(n i)) + (eta/2) sum_(j=1)^k hat(L)_(n j) $)

这意味着可以通过控制 $tilde(L)_n - hat(L)_n$、$hat(L)_(n j) - L_(n j)$ 以及每个 $j$ 的 $hat(L)_(n j)$ 来界定随机遗憾。如承诺的那样，我们现在修改损失估计量。取 $gamma > 0$ 为一个待稍后选择的小常数，并定义有偏估计量
#eqn("(12.4)", $ hat(Y)_(t i) = (I_(A_t = i) Y_t) / (P_(t i) + gamma) $)

首先注意，$hat(Y)_(t i)$ 仍满足 $0 <= hat(Y)_(t i) <= 1/P_(t i)$，因此式 (12.3) 仍然有效。随着 $gamma$ 增大，可预知方差减小，但偏差增大。$gamma$ 的最优选择取决于找到最佳平衡点，这将在分析平静之后完成。当式 (12.4) 用于 Exp3 的指数更新中时，所得算法称为 Exp3-IX（算法 10）。后缀“IX”代表隐式探索，其名称由以下论证支持。一个简单计算表明
#ceq($ E_t [hat(Y)_(t i)]) = (P_(t i) y_(t i))/(P_(t i) + gamma) = y_(t i) - (gamma y_(t i))/(P_(t i) + gamma) <= y_(t i) $)
由于小损失对应大奖励，该估计量是乐观偏置的。效果是对 $P_t$ 进行平滑，使得对在 Exp3 中会被赋予可忽略概率的大损失动作仍有机会被选中。事实上，$P_(t i)$ 越小，偏差越大。因此，Exp3-IX 将比标准 Exp3 算法探索更多（见习⁠题 12.5）。

#remark[之所以称这种探索为“隐式”，是因为该算法探索得更多，是由于修改了奖励估计量所致，而不是直接交替改变 $P_t$。]

#algo("10", [Exp3-IX], [
  #algoline("1:")[输入：$n$, $k$, $η$, $γ$]
  #algoline("2:")[令 $hat(L)_(0,i) = 0$ 对所有 $i$]
  #algoline("3:")[ for $t = 1, ..., n$ do ]
  #algoline("4:")[ 计算采样分布 $P_t$：$P_(t,i) = frac(exp(-η hat(L)_(t-1,i)), sum_(j=1)^k exp(-η hat(L)_(t-1,j)))$ ]
  #algoline("5:")[ 按 $A_t ~ P_t$ 采样，并观察奖励 $X_t$ ]
  #algoline("6:")[ 计算 $hat(L)_(t,i) = hat(L)_(t-1,i) + frac(I(A_t = i) (1 - X_t), P_(t,i) + γ)$ ]
  #algoline("7:")[ end for ]
])

#heading(level: 2)[遗憾分析]

我们现在证明如下定理，它以高概率界定了 Exp3-IX 的随机遗憾。

#thm("12.1")[设 $δ ∈ (0, 1)$，定义
  $ η_1 = sqrt(frac(2 log(k+1), n k)) $ 与 $ η_2 = sqrt(frac(log(k) + log((k+1)/δ), n k)) $。
  以下陈述成立：
  1. 若以参数 $η = η_1$ 与 $γ = η/2$ 运行 Exp3-IX，则
    #eqn("(12.5)", $ P (hat(R)_n ≥ 8 n k log(k+1) + sqrt(frac(n k, 2 log(k+1)))  ( log(1/δ) + log((k+1)/δ) ) ) ≤ δ $)
  2. 若以参数 $η = η_2$ 与 $γ = η/2$ 运行 Exp3-IX，则
    #eqn("(12.6)", $ P (hat(R)_n ≥ 2 (2 log(k+1) + log(1/δ)) sqrt(n k) + log((k+1)/δ) ) ≤ δ $)
]

$η_1$ 的值与 $δ$ 无关，这意味着采用该学习率选择可得到一个对所有 $δ$ 都具有高概率界的单一算法。另一方面，$η_2$ 依赖于 $δ$，因此用户必须从一开始就指定一个置信水平。优势在于界被改进，但仅针对指定的置信水平。我们将在第 17 章证明，这种权衡是不可避免的。

证明通过界定式 (12.3) 中的各项来完成，我们通过一系列引理来实现这一点。这些引理中的第一个是一个新的集中不等式。

为陈述该引理，我们回顾两个有用的概念：给定一个滤子 $F = (F_t)_(t=0)^n$，序列 $(Z_t)_(t=1)^n$ 是 $F$-适应的（$F$-adapted），当且仅当对每个 $t in [n]$，$Z_t$ 是 $F_t$-可测的；而 $(Z_t)_(t=1)^n$ 是 $F$-预测的（$F$-predictable），当且仅当对每个 $t in [n]$，$Z_t$ 是 $F_(t-1)$-可测的。

#lem("12.2")[设 $F = (F_t)_(t=0)^n$ 为一个滤子，且对每个 $i in [k]$，$(tilde(Y)_(t i))_t$ 为 $F$-适应序列，使得：
1) 对任意满足 $|S| > 1$ 的 $S subset [k]$，$E[product_(i in S) tilde(Y)_(t i) | F_(t-1)] <= 0$；并且
2) $E[tilde(Y)_(t i) | F_(t-1)] = y_(t i)$，对所有 $t in [n]$ 和 $i in [k]$ 成立。
此外，设 $(alpha_(t i))_(t i)$ 与 $(lambda_(t i))_(t i)$ 为实值 $F$-预测随机序列，满足对所有 $t, i$ 有 $0 <= alpha_(t i) tilde(Y)_(t i) <= 2 lambda_(t i)$。则对所有 $delta in (0, 1)$，
#ceq($ PP( sum_(t=1)^n sum_(i=1)^k (alpha_(t i) tilde(Y)_(t i)/(1 + lambda_(t i)) - y_(t i)) >= log(1/delta) ) <= delta $)
]

该证明依赖于克拉默–切尔诺夫（Cramér–Chernoff）方法，将推迟到本章末尾。条件 1 表明变量 $\{tilde(Y)_(t i)\}_i$ 是负相关的，并帮助我们节省一个因子 $k$。有了这个结果，我们可以容易地界定项 $hat(L)_(n i) - L_(n i)$。

#lem("12.3", title: [集中性–方差])[设 $delta in (0, 1)$。以概率至少 $1 - delta$ 的方式，以下不等式同时成立：
#eqn("(12.7)", $ max_(i in [k]) (hat(L)_(n i) - L_(n i)) <= log((k+1)/delta)/(2 gamma) and sum_(i=1)^k (hat(L)_(n i) - L_(n i)) <= log((k+1)/delta)/(2 gamma) $)

#proof[固定 $delta_0 in (0, 1)$ 待稍后选择，并令 $A_(t i) = 1\{A_t = i\}$，如前所述。则
#ceq($ sum_(i=1)^k (hat(L)_(n i) - L_(n i)) = sum_(t=1)^n sum_(i=1)^k ( (A_(t i) y_(t i))/(P_(t i) + gamma) - y_(t i) ) = 1/(2 gamma) sum_(t=1)^n sum_(i=1)^k ( (2 gamma A_(t i) y_(t i))/(P_(t i) (1 + gamma/P_(t i))) - 2 gamma y_(t i) ) $)

引入 $lambda_(t i) = gamma/P_(t i)$、$tilde(Y)_(t i) = A_(t i) y_(t i)/P_(t i)$ 和 $alpha_(t i) = 2 gamma$。注意引理 12.2 的条件此时已满足。特别地，对任意满足 $|S| > 1$ 的 $S subset [k]$，有 $product_(i in S) A_(t i) = 0$，从而 $product_(i in S) tilde(Y)_(t i) = 0$。因此，
#eqn("(12.8)", $ PP( sum_(i=1)^k (hat(L)_(n i) - L_(n i)) >= log(1/delta_0)/(2 gamma) ) <= delta_0 $)

类似地，对任意固定的 $i$，
#eqn("(12.9)", $ PP( hat(L)_(n i) - L_(n i) >= log(1/delta_0)/(2 gamma) ) <= delta_0 $)

为看出这一点，使用上述论证，并取 $alpha_(t j) = 1\{j = i\} 2 gamma$。结果通过选择 $delta_0 = delta/(k + 1)$ 并应用并集界（union bound）得到。]]

#lem("12.4", title: [偏差])[$tilde(L)_n - hat(L)_n = gamma sum_(j=1)^k hat(L)_(n j)$。]

#proof[
另记 $A_(t i) = 1_\{\{A_t = i\}\}$（沿用之前的记号）。将 $Y_t$ 写成 $Y_t = sum_(j) A_(t j) y_(t j)$，我们计算

#ceq($ Y_t - sum_(j=1)^k (P_(t j)/(P_(t j) + gamma)) hat(Y)_(t j) = sum_(j=1)^k (1 - P_(t j)/(P_(t j) + gamma)) A_(t j) y_(t j) = gamma sum_(j=1)^k (A_(t j) y_(t j)/(P_(t j) + gamma)) = gamma sum_(j=1)^k hat(Y)_(t j) $)

因此 $tilde(L)_n - hat(L)_n = gamma sum_(j=1)^k hat(L)_(n j)$，得证。
]

#proof[
由式 (12.3) 和引理 12.4，我们有

#ceq($ hat(R)_n <= (log(k))/eta + (tilde(L)_n - hat(L)_n) + max_(i in [k])(hat(L)_(n i) - L_(n i)) + (eta k)/2 sum_(j=1)^k hat(L)_(n j) $)

#ceq($ = (log(k))/eta + max_(i in [k])(hat(L)_(n i) - L_(n i)) + (eta/2 + gamma) sum_(j=1)^k hat(L)_(n j). $)

因此，由引理 12.3，以至少 $1 - delta$ 的概率

#ceq($ hat(R)_n <= (log(k))/eta + (log(k+1) delta)/(2 gamma) + (eta/2) sum_(j=1)^k L_(n j) $)

#ceq($ <= (log(k))/eta + (gamma + eta/2) n k + (gamma + eta/2 + 1) (log(k+1) delta)/(2 gamma), $)

其中第二个不等式成立是因为 $L_(n j) <= n$（对所有 $j$ 成立）。将 $eta in \{eta_1, eta_2\}$ 与 $gamma = eta/2$ 的定义代入，即得所需结论。
]

谙熟本章内容的读者或许会想知道：证明引理 12.2 中的新集中不等式——该不等式看上去有些临时拼凑——是否真的对得到下一引理中陈述的 $hat(L)_(n i)$ 的界是必要的。毕竟，我们手头还有多个可用的集中不等式可以应用。事实证明，也可以用 Bernstein 不等式得到一个与专门引理相比只损失一个因子 2 的结果；细节见习⁠题 12.1。两道证明都基于两个重要的教训。第一个教训是：既然 $E[hat(L)_(n i)] < L_(n i)$，而这两个量之间的差在我们在习⁠题 12.1 中精确界定的意义上足够大，那么偏差 $hat(L)_(n i) - L_(n i)$ 可以与 $P_(t i)$、$A_(t i)$ 和 $y_(t i)$ 无关地加以控制。代价是，原本 $sqrt(log(1/delta))$ 的界如今线性地依赖于一般更大的量 $log(1/delta)$。这里的因子 $1/gamma$ 是 $hat(L)_(n i)$ 中单个求和项的最大尺度。第二个教训是专门针对界定 $sum_i (hat(L)_(n i) - L_(n i))$ 时如何避免对 $i$ 取联合界而来：这之所以可行，是因为对固定的时间指标 $t$，$(A_(t i))_i$ 之间是负相关的。负依赖/相关/关联已知是独立性的良好替代品，而通过利用这类性质，人们往往能证明更好的集中性。

#heading(level: 3)[引理 12.2 的证明]

我们先从一个技术性不等式开始：

#lem("12.5")[对任意 $0 <= x <= 2λ$，都有 $exp(x/(1 + λ)) <= 1 + x$。]

注意 $1 + x <= exp(x)$。该引理表明，通过轻微折减指数函数的指数位，在零的有界邻域内，$1 + x$ 可以作为所得函数的上界。等价地，轻微放大 $1 + x$ 中的线性项，线性下界便成为上界。

#proof[我们有
$ exp(x/(1 + λ)) <= exp(x/(1 + x/2)) <= 1 + x， $
其中第一个不等式成立，因为 $λ ↦ exp(x/(1 + λ))$ 关于 $λ$ 是递减的，而第二个不等式成立，因为对所有 $u >= 0$，$2u/(1 + u) <= log(1 + 2u)$ 成立。该后一不等式可通过观察得到：当 $u = 0$ 时两边相等，而在任意 $u >= 0$ 处，左端的导数小于右端的导数。]

固定 $t ∈ [n]$，并令 $E_t [ dot ] = E[ dot  | F_t]$ 表示关于 $F_t$ 的条件期望。由引理 12.5 以及假设 $0 <= alpha_(t i) tilde(Y)_(t i) <= 2 lambda_(t i)$，有
$ exp(alpha_(t i) tilde(Y)_(t i)/(1 + lambda_(t i))) <= 1 + alpha_(t i) tilde(Y)_(t i)， $
对 $i$ 取这些不等式的乘积，
#eqn("(12.10)", $ E_(t - 1) exp(sum_(i=1)^k (alpha_(t i) tilde(Y)_(t i))/(1 + lambda_(t i))) &= E_(t - 1)(product_(i=1)^k (1 + alpha_(t i) tilde(Y)_(t i))) \
  &<= 1 + E_(t - 1)(sum_(i=1)^k alpha_(t i) tilde(Y)_(t i)) = 1 + sum_(i=1)^k alpha_(t i) y_(t i) <= exp(sum_(i=1)^k alpha_(t i) y_(t i)) $)
其中第二个不等式来自于 $product_(i=1)^k (1 + a_i) = sum_(b ∈ \{0,1\}^k) product_(i=1)^k a_i^(b_i)$，以及假设对 $S ⊆ [k]$ 满足 $|S| > 1$ 时 $E_(t - 1) [product_(i ∈ S) tilde(Y)_(t i)] <= 0$；第三个不等式来自于假设 $E_(t - 1) [tilde(Y)_(t i)] = y_(t i)$，而最后一个不等式来自于 $1 + x <= exp(x)$。定义
#ceq($ Z_t = exp(sum_(i=1)^k alpha_(t i) (tilde(Y)_(t i)/(1 + lambda_(t i)) - y_(t i))) $)
并令 $M_t = Z_1 ... Z_t$，$t ∈ [n]$，其中 $M_0 = 1$。由式 (12.10)，$E_(t - 1) [Z_t] <= 1$。因此
#ceq($ E[M_t] = E[E_(t - 1) [M_t]] = E[M_(t - 1) E_(t - 1) [Z_t]] <= E[M_(t - 1)] <= ... <= E[M_0] = 1 $)
取 $t = n$ 并将上式与马尔可夫不等式结合，得到
#ceq($ P (log(M_n) >= log(1/delta)) = P (M_n delta >= 1) <= E [M_n]) delta <= delta $)

#heading(level: 2)[注记]

#noteitem("1", [对于略显“定制”的引理 12.2 的一种替代方式是使用一种 Bernstein 型界，它通过鞅的二次变差仅对鞅与其均值之间的偏差进行界定。这样做的小小不便是我们会损失一个因子 2。如果这并不构成问题，人们甚至可能因为其更高的透明度而更倾向于这一方法。细节见习⁠题 12.1。])

#noteitem("2", [关于 Exp3-IX 的期望遗憾的上界可以通过积分尾部得到：$R_n <= E((hat(R)_n)^+) = integral_0^infinity PP((hat(R)_n)^+ >= x) quad d x <= integral_0^infinity PP(hat(R)_n >= x) quad d x$，其中第一条等式由命题 2.8 得出。该结果通过定理 12.1 中的高概率界以及直接积分而完成。我们将细节留给读者在习⁠题 12.7 中完成。])

#noteitem("3", [这里给出的分析使用了一个依赖于时域的固定学习率。将 $eta$ 与 $gamma$ 替换为 $eta_t = log(k)/(k t)$ 和 $gamma_t = eta_t/2$，会得到一个任意时算法，其遗憾几乎相同 [Kocák et al., 2014, Neu, 2015a]。])

#noteitem("4", [Exp3-IX 所使用的修改过的重要性加权估计量还有另一个优势，它在其中一个臂损失较小这一特殊情形下带来更优的遗憾。具体而言，可以证明：$R_n = O(sqrt(k min_(i in [k]) L_(n,i) log(k)))$。在最坏情况下，$L_(n,i)$ 关于 $n$ 是线性的，从而恢复通常的界。但如果最优臂累计损失较低，那么上式相对于定理 12.1 给出的界可以有很大的改进。这类界称为一阶界。有兴趣的读者可参见 Allenberg et al. [2006]、Abernethy et al. [2012] 与 Neu [2015b] 的论文，以及习⁠题 28.14。])

#noteitem("5", [另一种可能希望获得更小遗憾的情形是：每个臂的奖励/损失并不偏离其均值太远。通过下式定义二次变差：$Q_n = 1/n sum_(t=1)^n (k x_t - mu_k^2)$，其中 $mu = 1/n sum_(t=1)^n x_t$。Hazan 与 Kale [2011] 给出了一个遗憾为 $R_n = O(sqrt(k 2 Q_n))$ 的算法，当二次变差非常小时，这可能优于 Exp3 或 Exp3-IX 的最坏情况界。因子 $sqrt(2)$ 是次优的，可通过对镜像下降算法 [Bubeck et al., 2018] 的仔细实例化加以去除。本书并未涵盖这一具体算法，但基于镜像下降的技术在第 28 章中予以呈现。])

#noteitem("6", [这里所呈现算法的另一种替代方案是将使用指数权重计算的概率分布与均匀分布混合，])

而通过对估计量进行有偏处理。这就是 Auer 等人 [2002b] 提出的 Exp3.P 算法，该论文考虑的是 δ 为已知的情形，并推导出一个与定理 12.1 的式 (12.6) 相似的界。对其证明作适当修改，也可以推导出一个与式 (12.5) 类似的较弱界，且不需要算法知道 δ。Beygelzimer 等人 [2010] 在相关算法的语境中探索了这一做法，该算法将在第 18 章讨论。这一方法的一个优点是，它可推广到损失估计量偶有为负的情形，而这种情形可能出现在更复杂的模型中。有关技术细节，我们建议读者自行研究习⁠题 12.3。

#heading(level: 2)[参考文献注记]

Exp3-IX 算法归于 Koçak 等人 [2014]，他们也首次提出了有偏损失估计量。该论文的重点是改进更复杂模型的算法，这类模型具有潜在的大动作集和侧信息，尽管如此，该文的分析仍可应用于本章研究的模型。该算法也可给出高概率界这一观察出现在 Neu [2015a] 的后续论文中。关于对抗赌博机的高概率界最早由 Auer 等人 [2002b] 给出，并由 Abernethy 与 Rakhlin [2009] 以更一般的方式加以探讨。降低重要性加权估计量方差的想法并不新鲜，看来曾被以各种形式应用 [Uchibe 与 Doya, 2004; Wawrzynski 与 Pacut, 2007; Ionides, 2008; Bottou 等人, 2013]。所有这些论文都基于对估计量进行截断，这使得所得估计量不那么光滑。令人惊讶的是，本章使用的方差缩减技术似乎是近期的 [Koçak 等人, 2014]。

#heading(level: 2)[习⁠题]

#exer("12.1", [（伯恩斯坦型不等式与引理 12.3）利用习⁠题 5.15 中所述的伯恩斯坦型不等式，证明以下结论：

(a) 对任意 $delta in (0, 1)$，以至少 $1 - delta$ 的概率，$hat(L)_(n i) - L_(n i) < gamma log(1/delta)$。

(b) 对任意 $delta in (0, 1)$，以至少 $1 - delta$ 的概率，$sum_i hat(L)_(n i) - sum_i L_(n i) < frac(1, gamma) log(1/delta)$。])

#exer("12.2", [证明注记 3 中所作的声明。

提示 本题的出处是 Neu [2015a] 论文的定理 1。你也可以提前阅读，并使用习⁠题 28.13 中的技术。])

#exer("12.3", [（Exp3.P）在本题中，我们要求你分析 Exp3.P 算法，如注记中所述，它是另一种获得高概率])

思路是修改 Exp3：使估计量产生偏差，并引入少量强制探索。设 $Ŷ_(t i) = A_(t i) y_(t i)/P_(t i) - β/P_(t i)$，即上一章所用按损失的重要性加权估计量（基于损失的重要性加权估计量）的有偏版本。定义 $hat(L)_(t i) = sum_(s=1)^(t) Ŷ_(s i)$，并考虑以下策略：在时刻 $t$ 以 $A_t ∼ P_t$ 采样，其中

#ceq($ P_(t i) = (1 - γ) tilde(P)_(t i) + γ/k, quad tilde(P)_(t i) = frac(exp(-η hat(L)_(t-1, i)), sum_(j=1)^(k) exp(-η hat(L)_(t-1, j))) $)

(a) 设 $δ ∈ (0, 1)$ 且 $i ∈ [k]$。证明：以概率 $1 - δ$，针对 $i$ 的随机遗憾 $hat(R)_(n i)$（参见式 (12.2)）满足

#ceq($ hat(R)_(n i) < n γ + (1 - γ) sum_(t=1)^(n) sum_(j=1)^(k) tilde(P)_(t j) (Ŷ_(t j) - y_(t i)) + sum_(t=1)^(n) β/P_(t A_t) + sqrt(n log(1/δ) / 2) $)

(b) 证明

#ceq($ sum_(t=1)^(n) sum_(j=1)^(k) tilde(P)_(t j) (Ŷ_(t j) - y_(t i)) = sum_(t=1)^(n) sum_(j=1)^(k) tilde(P)_(t j) (Ŷ_(t j) - Ŷ_(t i)) + sum_(t=1)^(n) (Ŷ_(t i) - y_(t i)). $)

(c) 证明

#ceq($ sum_(t=1)^(n) sum_(j=1)^(k) tilde(P)_(t j) (Ŷ_(t j) - Ŷ_(t i)) <= log(k)/η + η sum_(t=1)^(n) sum_(j=1)^(k) tilde(P)_(t j) Ŷ_(t j)^2. $)

(d) 证明

#ceq($ sum_(t=1)^(n) sum_(j=1)^(k) tilde(P)_(t j) Ŷ_(t j)^2 <= n k^2 β^2 / γ + sum_(t=1)^(n) 1/P_(t A_t). $)

(e) 设 $γ = k η$ 且 $η = β$。应用习⁠题 5.15 的结果，证明：对任意 $δ ∈ (0, 1)$，下式成立：

#ceq($ P ( sum_(t=1)^(n) 1/P_(t A_t) >= 2 n k + log(1/(γ δ)) ) <= δ, $)

#ceq($ P ( sum_(t=1)^(n) (Ŷ_(t i) - y_(t i)) >= log(1/(β δ)) ) <= δ. $)

(f) 把前面的步骤合并起来，证明：存在一个大于 $0$ 的普适常数 $C$，使得对任意 $δ ∈ (0, 1)$，针对适当选取的 $η$、$γ$ 与 $β$，以至少 $1 - δ$ 的概率，Exp3.P 的随机遗憾 $hat(R)_n$ 满足

#ceq($ hat(R)_n <= C sqrt(n k log(k/δ)). $)

(g) 你在哪个步骤中使用了修改后的估计量？

(h) 给出一个界，其中算法的参数 $η$、$γ$、$β$ 只能依赖 $n$、$k$，而不能依赖 $δ$。

(i) 将这些界与定理 12.1 中关于 Exp3-IX 的类似界进行比较。

#exer("12.4", [本题关于上一题中 Exp3.P 的核心思想的推广：与其给出有偏损失估计的显式表达式，我们关注 Exp3.P 分析所需要的关键性质。为了减少杂乱，以下假设 $t$ 取值于 $[n]$ 且 $a in [k]$。设 $(Omega, F, F, P)$ 为一个滤子概率空间，其中 $F = (F_t)_(t=0)^n$。设 $(Z_t), (hat(Z)_t), (tilde(Z)_t), (beta_t)$ 为 $R^k$ 中随机元的序列，其中 $tilde(Z)_t = hat(Z)_t - beta_t$，且 $(Z_t), (beta_t)$ 是 $F$-可预测的，而 $(hat(Z)_t)$，因而也 $(tilde(Z)_t)$，是 $F$-适应的。你应当把 $hat(Z)_t$ 看作利用随机化得到的 $Z_t$ 的估计，而 $beta_t$ 是与上一题中相同的偏差。给定正常数 $eta$，将概率向量 $P_t in P_(k-1)$ 定义为 $P_(t a) = frac( product_(s=1)^(t-1) exp(-eta tilde(Z)_(s a)), sum_(b=1)^(k) product_(s=1)^(t-1) exp(-eta tilde(Z)_(s b)) )$。

记 $E_(t-1)[.] = E[. | F_(t-1)]$。假设以下性质对所有 $a in [k]$ 成立：

(a) $eta |hat(Z)_(t a)|/2 <= 1$，(b) $eta beta_(t a) <= 1$，(c) $eta E_(t-1)[hat(Z)_(t a)] <= beta_(t a)$ 几乎必然成立，(d) $E_(t-1)[hat(Z)_(t a)] = Z_(t a)$ 几乎必然成立。

令 $A^* = a r g min_(a in [k]) sum_(t=1)^n Z_(t a)$ 与 $R_n = sum_(t=1)^n sum_(a=1)^k P_(t a) (Z_(t a) - Z_(t A^*))$。

(a) 证明 $R_n = sum_(t=1)^n sum_(a=1)^k P_(t a) (tilde(Z)_(t a) - tilde(Z)_(t A^*)) + sum_(t=1)^n sum_(a=1)^k P_(t a) (Z_(t a) - tilde(Z)_(t a)) + sum_(t=1)^n (tilde(Z)_(t A^*) - Z_(t A^*))$，其中三项分别记为 (A)、(B)、(C)。

(b) 证明 $(A) <= (log k)/eta + eta sum_(t=1)^n sum_(a=1)^k P_(t a) hat(Z)_(t a)^2 + 3 sum_(t=1)^n sum_(a=1)^k P_(t a) beta_(t a)$。

(c) 证明以至少 $1 - delta$ 的概率，$(B) <= 2 sum_(t=1)^n sum_(a=1)^k P_(t a) beta_(t a) + (log(1/delta))/eta$。

(d) 证明以至少 $1 - k delta$ 的概率，$(C) <= (log(1/delta))/eta$。])

(e) 推出：对于任意 $delta <= 1/(k+1)$，以至少 $1-(k+1)delta$ 的概率，
#ceq($ R_n <= 3 log(1/delta)/eta + eta sum_(t=1)^n sum_(a=1)^k P_(t a) hat(Z)_(t a)^2 + 5 sum_(t=1)^n sum_(a=1)^k P_(t a) beta_(t a) $)
提示：这是一道很长且具有挑战性的习⁠题。你或许会发现使用习⁠题 5.15 的结论有所帮助。解答也可用。

#exer("12.5", [（实现）考虑 $k = 5$ 个臂且 $n = 10^4$ 的伯努利赌博机，均值为 $mu_1 = 1/2$ 且对 $i > 1$ 有 $mu_i = 1/2 - Delta$。绘制 Exp3 与 Exp3-IX 的遗憾随 $Delta in [0, 1/2]$ 的变化图。你应该得到与图 12.1 类似的图。结果令你惊讶吗？])

#fig("12.1", [Exp3 与 Exp3-IX 在伯努利赌博机上的比较], [#figph("12.1")])

#exer("12.6", [（实现：Exp3-IX 的方差）重复产生图 11.4 的实验，但将 Exp3 换成 Exp3-IX。使用定理 12.1 中关于 $eta$ 和 $gamma$ 的独立值。你应该得到与图 12.2 类似的图。比较新旧图，并总结你的发现，包括习⁠题 12.5 的结果。])

#exer("12.7", [（Exp3-IX 的期望遗憾）在本题中，你将完成注记 2 中说明的步骤，以证明 Exp3-IX 的期望遗憾上界。
(a) 找到 $eta$ 的选择和普适常数 $C > 0$，使得
$ R_n <= C sqrt(k n log(k)) $。
(b) 当 $eta$ 增大时会发生什么？用 $eta$、$k$ 和 $n$ 表述 Exp3-IX 的期望遗憾上界。])

#fig("12.2", [Exp3-IX 在与产生图 11.4 相同设置下的遗憾箱须图。实验设置详见习⁠题 11.6 的正文。], [#figph("12.2")])
