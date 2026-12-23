#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[12.1　引言]

沿用前几章记号。小写字母 $x, y, dots$ 表示实标量变量（数学变量或随机变量）。大写字母 $X, Y, dots$ 表示实矩阵变量（无论方阵还是矩形矩阵）的数学变量或随机变量。在 $tilde(x), tilde(y), tilde(X), tilde(Y)$ 等字母上加波浪号表示复域变量。常矩阵如 $A, B, C$ 不加波浪号，除非要强调该矩阵位于复域。方阵 $A$ 的行列式记作 $|A|$ 或 $det(A)$；复域中 $A$ 的行列式的绝对值或模记作 $|det(A)|$。除另作说明外，方阵均取为 $p times p$ 阶。复域中满秩矩阵 $A$ 的 $A A^*$ 为 Hermitian 正定矩阵，星号表示复共轭转置。此外，$d X$ 表示矩阵 $X$ 全部不同元素微分的楔积。于是，若 $p times q$ 矩阵 $X = (x_(i j))$ 中 $x_(i j)$ 为不同实标量变量，则 $d X = product_(i=1)^p product_(j=1)^q d x_(i j)$。对复矩阵 $tilde(X) = X_1 + i X_2$（$i = sqrt(-1)$，$X_1, X_2$ 为实矩阵），$d tilde(X) = d X_1 and d X_2$。

历史上，分类问题起源于人类学研究。人类学家通过对骨骼遗骸进行一组测量，希望将其归入某个种族群体，例如非洲或欧洲起源。测量可能属于以下类型：$x_1 =$ 头骨宽度，$x_2 =$ 头骨体积，$x_3 =$ 股骨长度，$x_4 =$ 骨盆宽度，等等。令测量由 $p times 1$ 向量 $X$ 表示，$X' = (x_1, dots, x_p)$，其中撇号表示转置。如今，分类程序被用于各种背景下出现的各类问题。例如，考虑专业项目（如医学、法学、工程学或管理学）入学考试中的一组测验。根据 $p times 1$ 的测验分数向量，统计学家希望将申请者分类为是否属于能够成功完成给定项目的申请者群体。这是一个 2 组情形。若增加第三类，例如预期以优异成绩完成项目的申请者，则成为 3 组情形。一般而言，当把个体分类到 $k$ 个类别之一时，就有 $k$ 组情形。

我们从 2 组情形开始。问题在于将 $p times 1$ 向量 $X$ 分类到两个组、类或类别之一。令类别记作总体 $pi_1$ 与总体 $pi_2$。这意味着 $X$ 或属于 $pi_1$，或属于 $pi_2$，不考虑其他选项。$p times 1$ 向量 $X$ 可视为 $p$ 维空间 $RR^p$ 或 $p$ 维欧氏空间 $cal(E)^p$ 中的一点。在 2 组情形下，当判定候选者或属于总体 $pi_1$ 或属于总体 $pi_2$ 时，确定了 $RR^p$ 中的两个子空间 $A_1$ 与 $A_2$：$A_1 subset RR^p$，$A_2 subset RR^p$，且 $A_1 inter A_2 = O$（空集），或决策规则可符号地写为 $A = (A_1, A_2)$。若 $X$ 落入 $A_1$，则候选者被分类到 $pi_1$；若 $X$ 落入 $A_2$，则候选者被分类到 $pi_2$。换言之，$X in A_1$ 表示个体被分类到总体 $pi_1$，$X in A_2$ 表示个体被分类到总体 $pi_2$。区域 $A_1, A_2$ 或规则 $A = (A_1, A_2)$ 并非预先知道，而要用某些决策规则来确定。随后将提出确定 $A_1, A_2$ 的准则。现考虑后果。当作出把 $X$ 分类为来自 $pi_1$ 的决策时，决策或正确或错误。若总体实际上是 $pi_1$ 且决策规则把 $X$ 分类到 $pi_1$，则决策正确。若实际情况是总体 $pi_1$ 却把 $X$ 分类到 $pi_2$，则犯了错误或发生了误分类。误分类会带来惩罚、代价或损失。把实际属于组 $j$ 的个体分类到组 $i$ 的这种惩罚、代价或损失记为 $C(i | j)$。在 2 组情形中，$i, j$ 只能取 1 或 2。即 $C(1 | 2) > 0$ 与 $C(2 | 1) > 0$ 是误分类的代价，而 $C(1 | 1) = 0$ 与 $C(2 | 2) = 0$，因为正确决策没有代价或惩罚。下表总结此讨论：

#tabnum("12.1", [误分类代价 $C(i | j)$], table(
  columns: (auto, auto, auto),
  align: (left, center, center),
  stroke: 0.5pt + luma(150),
  inset: 5pt,
  table.header([], [统计学家判定为 $pi_1$], [统计学家判定为 $pi_2$]),
  [实际总体 $pi_1$], [$0$], [$C(2 | 1)$],
  [实际总体 $pi_2$], [$C(1 | 2)$], [$0$],
))

#heading(level: 2, outlined: true, bookmarked: true)[12.2　分类概率]

与观测向量 $X$ 对应的向量随机变量可有其自身的概率/密度函数。实标量变量及其观测值均用小写字母 $x_1, dots, x_p$ 表示。处理 $X$ 的概率/密度函数时，$X$ 视为向量随机变量；而视为 $p$ 维空间 $RR^p$ 中的点时，$X$ 被视为观测向量。$p times 1$ 向量 $X$ 可有概率/密度函数 $P(X)$。在 2 组或两类情形中，$P(X)$ 或为 $P_1 (X)$（$pi_1$ 的总体密度），或为 $P_2 (X)$（$pi_2$ 的总体密度）。为方便，假设 $X$ 为连续型；离散情形的推导类似。在 2 组情形中，$P(X)$ 只能是 $P_1 (X)$ 或 $P_2 (X)$。那么在规则 $A = (A_1, A_2)$ 下获得正确分类的概率是多少？若样本点 $X$ 落入 $A_1$，将候选者分类为属于 $pi_1$；若真实总体也是 $pi_1$，则作出正确决策。此时相应概率为
#eqn("12.2.1", $ P r {1 | 1, A} = integral_(A_1) P_1 (X) d X, $)
其中 $d X = d x_1 and d x_2 and dots.c and d x_p$，$A = (A_1, A_2)$ 表示一个决策规则或 $p$ 维空间 $RR^p$ 的一组给定子空间。此情形下误分类概率为
#eqn("12.2.2", $ P r {2 | 1, A} = integral_(A_2) P_1 (X) d X. $)
类似地，正确选择与误分类 $P_2 (X)$ 的概率分别为
#eqn("12.2.3", $ P r {2 | 2, A} = integral_(A_2) P_2 (X) d X $)
与
#eqn("12.2.4", $ P r {1 | 2, A} = integral_(A_1) P_2 (X) d X. $)
在贝叶斯设定中，有选择总体 $pi_1$ 的先验概率 $q_1$ 与选择总体 $pi_2$ 的先验概率 $q_2$，$q_1 + q_2 = 1$。那么，从 $pi_1$ 抽取一个观测并将其误分类为属于 $pi_2$ 的概率是多少？它是 $q_1 times P r {2 | 1, A} = q_1 integral_(A_2) P_1 (X) d X$；类似地，从 $pi_2$ 抽取观测并将其误分类为来自 $pi_1$ 的概率为 $q_2 times P r {1 | 2, A} = q_2 integral_(A_1) P_2 (X) d X$，相应误分类代价为 $C(2 | 1) = C(2 | 1, A)$ 与 $C(1 | 2) = C(1 | 2, A)$。那么误分类的期望代价是多少？它是各代价乘相应概率之和。因此，
#ceq($ "the expected cost" = q_1 C(2 | 1) P r {2 | 1, A} + q_2 C(1 | 2) P r {1 | 2, A}. $)
#eqn("12.2.5", $ "期望代价" = q_1 C(2 | 1) P r {2 | 1, A} + q_2 C(1 | 2) P r {1 | 2, A}. $)
因此，在设定 $A_1, A_2$ 时一个有利的准则将是使 (12.2.5) 中的期望代价最小。可据此设计确定 $A_1, A_2$ 的规则。这方面实际上对应于贝叶斯规则。如何解释这一期望代价？例如，在根据测验分数向量 $X$ 录取学生进入某专业项目的情形中，它是对录取可能不合格或不能成功完成项目的学生并加以培养的代价，加上失去本可成功完成项目的优秀学生的预计代价。

若先验概率 $q_1, q_2$ 不参与，则把来自 $pi_1$ 的观测误分类为来自 $pi_2$ 的期望代价为
#eqn("12.2.6", $ C(2 | 1) P r {2 | 1, A} equiv E_1 (A), $)
把来自 $pi_2$ 的观测误分类为来自 $pi_1$ 的期望代价为
#eqn("12.2.7", $ C(1 | 2) P r {1 | 2, A} equiv E_2 (A). $)
我们希望 $E_1 (A)$ 与 $E_2 (A)$ 尽可能小。此时，程序、规则或准则 $A = (A_1, A_2)$ 对应于确定 $p$ 维空间 $RR^p$ 中的适当子空间 $A_1, A_2$。若存在另一程序 $A^((j)) = (A_1^((j)), A_2^((j)))$ 使得 $E_1 (A) <= E_1 (A^((j)))$ 且 $E_2 (A) <= E_2 (A^((j)))$，则称程序 $A$ 与 $A^((j))$ 一样好；若上述不等式中至少一个为严格不等式（即 $<$），则 $A$ 优于 $A^((j))$。若程序 $A$ 优于所有其他可用程序 $A^((j))$（$j = 1, 2, dots$），则称 $A$ 是可容许的。我们寻求可容许的程序类 ${A}$。

#heading(level: 2, outlined: true, bookmarked: true)[12.3　分布已知的两个总体]

设 $pi_1$ 与 $pi_2$ 为两个总体。设 $P_1 (X)$ 与 $P_2 (X)$ 分别是与 $pi_1$ 和 $pi_2$ 相关的已知 $p$ 元概率/密度函数。即 $P_1 (X)$ 与 $P_2 (X)$ 是两个完全已知的 $p$ 元概率/密度函数，不仅函数形式已知，全部参数也已知。考虑贝叶斯情形：假设选择 $pi_1, pi_2$ 的先验概率 $q_1, q_2$ 已知。设手头有特定的 $p$ 维向量 $X$。该给定 $X$ 是来自 $pi_1$ 的观测的概率是多少？若 $X$ 离散，此概率为 $q_1 P_1 (X)$；若连续，为 $q_1 P_1 (X) d X$。给定向量 $X$ 是来自 $pi_1$ 或 $pi_2$ 的观测向量的概率是多少？此概率为 $q_1 P_1 (X) + q_2 P_2 (X)$ 或 $[q_1 P_1 (X) + q_2 P_2 (X)] d X$。那么在给定 $X$ 是来自 $pi_1$ 或 $pi_2$ 的观测向量的条件下，手头向量 $X$ 来自 $P_1 (X)$ 的概率是多少？这是条件陈述，离散或连续情形下为
#eqn("12.3.1", $ (q_1 P_1 (X))/(q_1 P_1 (X) + q_2 P_2 (X)) quad "(或" (q_1 P_1 (X) d X)/([q_1 P_1 (X) + q_2 P_2 (X)] d X)")" = (q_1 P_1 (X))/(q_1 P_1 (X) + q_2 P_2 (X)), $)
其中 $d X$（微分楔积，在此为正）被消去。若给定 $X$ 是来自 $pi_1$ 的观测的条件概率大于或等于给定向量 $X$ 是来自 $pi_2$ 的观测的条件概率，并把 $X$ 分给 $pi_1$，则误分类的可能性降低。我们的主要目标是使误分类概率最小，并由此提出决策规则。此陈述等价于：若
#eqn("12.3.2", $ (q_1 P_1 (X))/(q_1 P_1 (X) + q_2 P_2 (X)) >= (q_2 P_2 (X))/(q_1 P_1 (X) + q_2 P_2 (X)) => q_1 P_1 (X) >= q_2 P_2 (X) $)
则把 $X$ 分给 $pi_1$，即子空间 $A_1$ 由如下规则指定：
#eqn("12.3.3", $ A_1: q_1 P_1 (X) >= q_2 P_2 (X) => (P_1 (X))/(P_2 (X)) >= (q_2)/(q_1), quad A_2: q_1 P_1 (X) < q_2 P_2 (X) => (P_1 (X))/(P_2 (X)) < (q_2)/(q_1). $)
注意若 $q_1 P_1 (X) = q_2 P_2 (X)$，则 $X$ 可分给 $pi_1$ 或 $pi_2$；为方便已将其分给 $pi_1$。注意在 (12.3.2) 中假设 $q_1 P_1 (X) + q_2 P_2 (X) != 0$，$q_1 > 0$，$q_2 > 0$，$q_1 + q_2 = 1$。(12.3.2) 中的条件陈述也可写为
#ceq($ (q_i P_i (X))/(q_1 P_1 (X) + q_2 P_2 (X)) = (eta_i P_i (X))/(eta_1 P_1 (X) + eta_2 P_2 (X)), quad eta_i > 0, quad eta_1 + eta_2 = eta > 0, quad (eta_i)/eta = q_i, quad i = 1, 2, $)
对某些权函数 $eta_i$（$i = 1, 2$）成立。

若观测来自 $pi_1$：$P_1 (X)$，则误分类的期望代价为 $q_1 P_1 (X) C(2 | 1) + q_2 P_2 (X) C(2 | 2) = q_1 P_1 (X) C(2 | 1)$，因为 $C(i | i) = 0$，$i = 1, 2$。类似地，把来自 $pi_2$：$P_2 (X)$ 的观测 $X$ 误分类的期望代价为 $q_2 P_2 (X) C(1 | 2)$。若 $P_1 (X)$ 是我们偏好的分布，则希望相关误分类期望代价较小，即
#eqn("12.3.4", $ q_1 P_1 (X) C(2 | 1) < q_2 P_2 (X) C(1 | 2) quad "in" A_2 &=> (P_1 (X))/(P_2 (X)) < (q_2 C(1 | 2))/(q_1 C(2 | 1)) quad "in" A_2 quad "or" \
    &quad (P_1 (X))/(P_2 (X)) >= (q_2 C(1 | 2))/(q_1 C(2 | 1)) quad "in" A_1, $)
这与 (12.3.3) 中的规则相同，只需把 $q_1$ 替换为 $q_1 C(2 | 1)$，$q_2$ 替换为 $q_2 C(1 | 2)$。

#heading(level: 3, outlined: true, bookmarked: true)[12.3.1　最佳程序]

可以证明，(12.3.3) 中的程序 $A = (A_1, A_2)$ 是使误分类概率最小的最佳程序。为此，考虑任意其他程序 $A^((j)) = (A_1^((j)), A_2^((j)))$，$j = 1, 2, dots$。在程序 $A^((j))$ 下的误分类概率为
#eqn("12.3.5", $ q_1 integral_(A_2^((j))) P_1 (X) d X + q_2 integral_(A_1^((j))) P_2 (X) d X = integral_(A_2^((j))) [q_1 P_1 (X) - q_2 P_2 (X)] d X + q_2 integral_(A_1^((j)) union A_2^((j))) P_2 (X) d X. $)
若 $A_1^((j)) union A_2^((j)) = RR^p$，则 $integral_(A_1^((j)) union A_2^((j))) P_2 (X) d X = 1$；否则为某个给定正常数。然而 $q_1 P_1 (X) - q_2 P_2 (X)$ 可正、可零或可负，而 (12.3.5) 左端是正概率。因此，当
#ceq($ q_1 P_1 (X) - q_2 P_2 (X) < 0 => (P_1 (X))/(P_2 (X)) < (q_2)/(q_1), quad "(i)" $)
时左端最小，而这实际上正是程序 $A = (A_1, A_2)$ 的拒绝域 $A_2$。因此，程序 $A = (A_1, A_2)$ 使误分类概率最小；换言之，它是最佳程序。若还涉及代价函数，则 (i) 变为
#ceq($ (P_1 (X))/(P_2 (X)) < (C(1 | 2) q_2)/(C(2 | 1) q_1). quad "(ii)" $)
区域 $q_1 P_1 (X) - q_2 P_2 (X) = 0$ 或 $q_1 C(2 | 1) P_1 (X) - q_2 C(1 | 2) P_2 (X) = 0$ 不必为空，该集合上的概率也不必为零。若
#eqn("12.3.6", $ P r {(P_1 (X))/(P_2 (X)) = (q_2 C(1 | 2))/(q_1 C(2 | 1)) | pi_i} = 0, quad i = 1, 2, $)
还可证明上述贝叶斯程序 $A = (A_1, A_2)$ 是唯一的。此结论表述为如下定理：

#thm("12.3.1")[设 $q_1$ 为从概率/密度函数为 $P_1 (X)$ 的总体 $pi_1$ 抽取观测 $X$ 的先验概率，$q_2$ 为从概率/密度函数为 $P_2 (X)$ 的总体 $pi_2$ 选取观测 $X$ 的先验概率。设把来自 $pi_1$ 的观测误分类为来自 $pi_2$ 的代价或损失为 $C(2 | 1)$，把来自 $pi_2$ 的观测误分类为来自 $pi_1$ 的代价为 $C(1 | 2)$。令
#ceq($ P r {(P_1 (X))/(P_2 (X)) = (C(1 | 2) q_2)/(C(2 | 1) q_1) | pi_i} = 0, quad i = 1, 2, $)
则由 (12.3.4) 的 $A = (A_1, A_2)$ 给出的分类规则是唯一的，并且是最佳的，即使误分类概率最小。]

#exmp("12.3.1")[设 $pi_1$ 与 $pi_2$ 为两个单变量指数总体，参数分别为 $theta_1$ 与 $theta_2$，$theta_1 != theta_2$。设从 $pi_1$ 抽取观测的先验概率为 $q_1 = 1/2$，从 $pi_2$ 选取观测的先验概率为 $q_2 = 1/2$。设与误分类相关的代价或损失为 $C(2 | 1) = C(1 | 2)$。计算以下情形下的区域与误分类概率：(1) 抽取单个观测 $x$；(2) 抽取 iid 观测 $x_1, dots, x_n$。]

#sol[(1) 此情形抽取一个观测，总体为
#ceq($ P_i (x) = 1/theta_i e^(-x/theta_i), quad x >= 0, quad theta_i > 0, quad i = 1, 2. $)
在密度的支撑上考虑如下不等式：
#ceq($ (P_1 (x))/(P_2 (x)) >= (C(1 | 2) q_2)/(C(2 | 1) q_1) = 1 $)
或等价地
#ceq($ (theta_2)/(theta_1) e^(-x(1/theta_1 - 1/theta_2)) >= 1 => e^(-x(1/theta_1 - 1/theta_2)) >= (theta_1)/(theta_2). $)
取对数，得
#ceq($ -x(1/theta_1 - 1/theta_2) >= ln (theta_1)/(theta_2) => x(1/theta_2 - 1/theta_1) >= ln (theta_1)/(theta_2) => x >= (theta_1 theta_2)/(theta_1 - theta_2) ln (theta_1)/(theta_2) quad "对" theta_1 > theta_2. $)
设 $theta_1 > theta_2$（$theta_1 < theta_2$ 情形平行），有
#ceq($ x >= k, quad k = (theta_1 theta_2)/(theta_1 - theta_2) ln (theta_1)/(theta_2). $)
因此
#ceq($ A_1: x >= k quad "and" quad A_2: x < k. $)
误分类概率为
#ceq($ P(2 | 1) = integral_(A_2) P_1 (x) d x = integral_(x=0)^k 1/theta_1 e^(-x/theta_1) d x = 1 - e^(-k/theta_1), $)
#ceq($ P(1 | 2) = integral_(x=k)^infinity 1/theta_2 e^(-x/theta_2) d x = e^(-k/theta_2). $)
(2) 此情形 $X' = (x_1, dots, x_n)$，
#ceq($ P_i (X) = product_(j=1)^n 1/theta_i e^(-x_j/theta_i) = 1/theta_i^n e^(-u/theta_i), quad i = 1, 2, $)
其中 $u = sum_(j=1)^n x_j$ 服从参数为 $(n, theta_i)$ 的 gamma 分布，$i = 1, 2$。于是 $u$ 的密度为
#ceq($ g_i (u) = 1/(theta_i^n Gamma(n)) u^(n - 1) e^(-u/theta_i), quad i = 1, 2. $)
如上进行，对 $theta_1 > theta_2$，$A_1: u >= k_1$，$A_2: u < k_1$，$k_1 = (theta_1 theta_2)/(theta_1 - theta_2) ln [(theta_1)/(theta_2)]^n = n k$，其中 $k$ 如 (1) 中所给。于是误分类概率为
#ceq($ P(2 | 1) = integral_(u=0)^(k_1) (u^(n - 1))/theta_1^n Gamma(n) e^(-u/theta_1) d u = integral_0^(k_1/theta_1) (u^(n - 1))/(Gamma(n)) e^(-u) d u, $)
#ceq($ P(1 | 2) = integral_(k_1)^infinity (u^(n - 1))/theta_2^n Gamma(n) e^(-u/theta_2) d u = integral_(k_1/theta_2)^infinity (u^(n - 1))/(Gamma(n)) e^(-u) d u, $)
这些积分可用不完全 gamma 函数表示，或用分部积分计算。]

#exmp("12.3.2")[假设不涉及先验概率或代价。设在某诊所，顾客被接待前的等待时间取决于值班经理。若经理 $M_1$ 值班，期望等待时间为 10 分钟；若经理 $M_2$ 值班，期望等待时间为 5 分钟。假设等待时间服从指数分布，期望等待时间等于 $theta_i$，$i = 1, 2$。某天：(1) 一位顾客在被接待前等待了 6 分钟；(2) 三位顾客分别等待了 6、6 和 8 分钟。$M_1$ 与 $M_2$ 中谁那天可能值班？]

#sol[(1) 此情形 $theta_1 = 10$，$theta_2 = 5$，总体为参数分别等于 $theta_1, theta_2$ 的指数分布。于是 $k = (theta_1 theta_2)/(theta_1 - theta_2) ln (theta_1)/(theta_2) = (10)(5)/(10 - 5) ln 2 = 10 ln 2$，$k/theta_1 = ln 2$，$k/theta_2 = 2 ln 2 = ln 4$，$e^(-k/theta_1) = e^(-ln 2) = 1/2 = 0.5$，$e^(-k/theta_2) = e^(-ln 4) = 1/4 = 0.25$。在 (1) 中，观测值 $x = 6 < 10(ln 2) = 10(0.69314718056) approx 6.9315$。因此把 $x$ 分类到 $M_2$，即经理 $M_2$ 那天可能值班。于是
#ceq($ P(2 | 2, A) &= "作出正确决策的概率" \
    &= integral_(x < k) P_2 (x) d x \
    &= integral_0^k P_2 (x) d x \
    &= integral_0^k 1/5 e^(-x/5) d x \
    &= 1 - e^(-ln 4) \
    &= 1 - 1/4 \
    &= 0.75; $)
#ceq($ P(2 | 1, A) &= "误分类或作出错误决策的概率" \
    &= integral_0^k P_1 (x) d x \
    &= integral_0^k 1/10 e^(-x/10) d x \
    &= 1 - e^(-k/10) \
    &= 1 - e^(-ln 2) \
    &= 1/2 \
    &= 0.5. $)
(2) 此时 $u = 6 + 6 + 8 = 20$，$n = 3$，$k_1 = (theta_1 theta_2)/(theta_1 - theta_2) ln [(theta_1)/(theta_2)]^n = (10)(5)/(10 - 5) 3 ln 5? $ 更正为 $= (theta_1 theta_2)/(theta_1 - theta_2) n ln (theta_1)/(theta_2) = 30 ln 2$。由于 $30 ln 2 approx 20.795$，而 $u$ 的观测值为 20，$u < k_1$，将样本分给 $pi_2$ 或 $P_2 (X)$ 或 $M_2$，且 $k_1/theta_2 = 30 ln 2/5 = 6 ln 2$，$k_1/theta_1 = 30 ln 2/10 = 3 ln 2$。因此
#ceq($ P(2 | 2, A) &= "作出正确分类决策的概率" \
    &= P r {u < k_1 | P_2 (X)} \
    &= integral_0^(k_1) (u^(n - 1))/(theta_2^n Gamma(n)) e^(-u/theta_2) d u \
    &= integral_0^(6 ln 2) (v^2 e^(-v))/(Gamma(3)) d v, quad Gamma(3) \
    &= 2! \
    &= 2. $)
分部积分得 $integral v^2 e^(-v) d v = -[v^2 + 2v + 2] e^(-v)$。于是
#ceq($ 1/2 integral_0^(6 ln 2) v^2 e^(-v) d v &= -1/2 {[v^2 + 2v + 2] e^(-v)}_0^(6 ln 2) \
    &= 1 - 1/2 [(6 ln 2)^2 + 2(6 ln 2) + 2] e^(-6 ln 2) \
    &= 1 - 1/64 [(6 ln 2)^2/2 + 6 ln 2 + 1] approx 1 - [13.797]/64? $)
更直接地，代入 $6 ln 2$ 得 $approx 0.785$，以及
#ceq($ P(2 | 1, A) &= "误分类概率" \
    &= integral_0^(k_1) P_1 (X) d X \
    &= 1/2 integral_0^(3 ln 2) v^2 e^(-v) d v \
    &= -1/2 [v^2 + 2v + 2] e^(-v)|_0^(3 ln 2) \
    &= 1 - 1/8 [(3 ln 2)^2 + 2(3 ln 2) + 2]? approx 0.485. $)
]

#exmp("12.3.3")[设两个总体 $pi_1$ 与 $pi_2$ 为单变量正态总体，均值分别为 $mu_1$ 与 $mu_2$，方差同为 $sigma^2$，即 $P_1 (x): N_1 (mu_1, sigma^2)$，$P_2 (x): N_1 (mu_2, sigma^2)$。设从这些总体抽取观测的先验概率分别为 $q_1 = 1/2$ 与 $q_2 = 1/2$，误分类的代价或损失为 $C(1 | 2) = C(2 | 1)$。确定误分类区域及相应误分类概率，若 (1) 有单个观测 $x$ 可用；(2) 有来自 $pi_1$ 或 $pi_2$ 的 iid 观测 $x_1, dots, x_n$ 可用。]

#sol[(1) 若有一个观测可用，
#ceq($ P_i (x) = 1/(sigma sqrt(2 pi)) e^(-(x - mu_i)^2/(2 sigma^2)), quad -infinity < x < infinity, quad -infinity < mu_i < infinity, quad sigma > 0. $)
考虑区域
#ceq($ A_1: (P_1 (x))/(P_2 (x)) >= (C(1 | 2) q_2)/(C(2 | 1) q_1) = 1 => e^(-1/(2 sigma^2)[(x - mu_1)^2 - (x - mu_2)^2]) >= 1 => -1/(2 sigma^2)[(x - mu_1)^2 - (x - mu_2)^2] >= 0. $)
现注意
#ceq($ -[(x - mu_1)^2 - (x - mu_2)^2] = 2 x (mu_1 - mu_2) - (mu_1^2 - mu_2^2) >= 0 => x >= 1/2 (mu_1^2 - mu_2^2)/(mu_1 - mu_2) = 1/2 (mu_1 + mu_2) quad "对" mu_1 > mu_2 => $)
#ceq($ A_1: x >= 1/2 (mu_1 + mu_2) quad "and" quad A_2: x < 1/2 (mu_1 + mu_2). $)
对 $k = 1/2 (mu_1 + mu_2)$，误分类概率为
#ceq($ P(2 | 1) = integral_(-infinity)^k 1/(sigma sqrt(2 pi)) e^(-(x - mu_1)^2/(2 sigma^2)) d x = Phi((k - mu_1)/sigma), $)
#ceq($ P(1 | 2) = integral_k^infinity 1/(sigma sqrt(2 pi)) e^(-(x - mu_2)^2/(2 sigma^2)) d x = 1 - Phi((k - mu_2)/sigma), $)
其中 $Phi(dot)$ 是单变量标准正态分布的分布函数，$k = 1/2 (mu_1 + mu_2)$。
(2) 此情形 $x_1, dots, x_n$ 独立同分布，$X' = (x_1, dots, x_n)$。多元密度为
#ceq($ P_i (X) = 1/(sigma^n (sqrt(2 pi))^n) e^(-1/(2 sigma^2) sum_(j=1)^n (x_j - mu_i)^2) = (e^(-1/(2 sigma^2) [sum_(j=1)^n (x_j - overline(x))^2 + n(overline(x) - mu_i)^2]))/(sigma^n (sqrt(2 pi))^n), quad i = 1, 2, $)
其中 $overline(x) = 1/n sum_(j=1)^n x_j$。于是对 $mu_1 > mu_2$，
#ceq($ A_1: (P_1 (X))/(P_2 (X)) >= 1 => e^(-n/(2 sigma^2)[(overline(x) - mu_1)^2 - (overline(x) - mu_2)^2]) >= 1. $)
取对数并化简，得
#ceq($ -n/(2 sigma^2)[(overline(x) - mu_1)^2 - (overline(x) - mu_2)^2] >= 0 => overline(x) >= (mu_1^2 - mu_2^2)/(2(mu_1 - mu_2)) = 1/2 (mu_1 + mu_2) quad "对" mu_1 > mu_2, $)
其中
#ceq($ overline(x) ~ N_1 (mu_i, sigma^2/n), quad i = 1, 2. $)
因此误分类概率为
#ceq($ P(2 | 1) = integral_(-infinity)^k (sqrt(n))/(sigma sqrt(2 pi)) e^(-n/(2 sigma^2)(overline(x) - mu_1)^2) d overline(x) = Phi((sqrt(n)(mu_2 - mu_1))/(2 sigma)), $)
#ceq($ P(1 | 2) = integral_k^infinity (sqrt(n))/(sigma sqrt(2 pi)) e^(-n/(2 sigma^2)(overline(x) - mu_2)^2) d overline(x) = 1 - Phi((sqrt(n)(mu_1 - mu_2))/(2 sigma)), $)
其中 $k = 1/2 (mu_1 + mu_2)$，$Phi(dot)$ 是单变量标准正态随机变量的分布函数。]

#exmp("12.3.4")[假设不涉及先验概率或代价。农民种植一种称为木薯的块根作物。农民 $F_1$ 施用标准肥料以增强木薯植株生长，而农民 $F_2$ 不施任何肥料，让植株自然生长。收获时，将木薯植株连同附着在茎基部的全部块根拔出；茎的上部被切掉，下部连同块根出售。每株块根产量 $x$ 通过称量带块根的茎下部来测量。根据以往经验，对 $F_1$ 型农场，$x$ 服从均值 $mu_1 = 5$、方差 $sigma^2 = 1$ 的正态分布，即 $x ~ N_1 (mu_1 = 5, sigma^2 = 1) | F_1$；对 $F_2$ 型农场，$x ~ N_1 (mu_2 = 3, sigma^2 = 1) | F_2$，重量以千克计。一位路边小贩出售木薯，其货源或来自 $F_1$ 型农场，或来自 $F_2$ 型农场，而非两者兼有。一位顾客挑选了 (1) 一根带块根的茎，重 4.2 kg；(2) 四根茎的随机样本，分别重 6、4、3 和 5 kg。你将把 (1) 和 (2) 中的观测分类到哪类农场？]

#sol[(1) 决策基于 $k = 1/2 (mu_1 + mu_2) = 1/2 (5 + 3) = 4$。此情形决策规则 $A = (A_1, A_2)$ 满足（对 $mu_1 > mu_2$）$A_1: x >= k$，$A_2: x < k$。注意 $(k - mu_1)/sigma = k - mu_1 = 4 - 5 = -1$，$(k - mu_2)/sigma = (4 - 3) = 1$。由于观测 $x = 4.2 > 4 = k$，将 $x$ 分类到 $P_1 (X): N_1 (mu_1, 1)$。此外
#ceq($ P(1 | 1, A) &= "作出正确分类决策的概率" \
    &= P r {x >= k | P_1 (x)} \
    &= integral_k^infinity (e^(-1/2 (x - mu_1)^2))/sqrt(2 pi) d x \
    &= integral_(-1)^infinity (e^(-u^2/2))/sqrt(2 pi) d u \
    &= 0.5 + integral_0^1 (e^(-u^2/2))/sqrt(2 pi) d u approx 0.84, $)
且
#ceq($ P(1 | 2, A) = "误分类概率" = P r {x >= k | P_2 (x)} = integral_k^infinity (e^(-1/2 (x - mu_2)^2))/sqrt(2 pi) d x = integral_1^infinity (e^(-u^2/2))/sqrt(2 pi) d u approx 0.16. $)
(2) 此情形 $overline(x) = 1/4 (6 + 4 + 3 + 5) = 4.5$，$n = 4$，$overline(x) ~ N(mu_i, 1/n)$，$i = 1, 2$，$(k - mu_1)/(sigma/sqrt(n)) = 2(4 - 5) = -2$，$(k - mu_2)/(sigma/sqrt(n)) = 2(4 - 3) = 2$。由于观测 $overline(x) = 4.5 > 4 = k$，将样本分给 $P_1 (X): N(mu_1, 1)$，准则为 $A_1: overline(x) >= k$，$A_2: overline(x) < k$。此外
#ceq($ P(1 | 1, A) &= "正确分类的概率" \
    &= P r {overline(x) >= k | P_1 (X)} \
    &= integral_k^infinity (sqrt(n))/(sqrt(2 pi)) e^(-n/2 (overline(x) - mu_1)^2) d overline(x) \
    &= integral_(-2)^infinity (e^(-u^2/2))/sqrt(2 pi) d u \
    &= 0.5 + integral_0^2 (e^(-u^2/2))/sqrt(2 pi) d u approx 0.98, $)
且
#ceq($ P(1 | 2, A) = "误分类概率" = P r {overline(x) >= k | P_2 (X)} = integral_k^infinity (sqrt(n))/(sqrt(2 pi)) e^(-n/2 (overline(x) - mu_2)^2) d overline(x) = integral_2^infinity (e^(-u^2/2))/sqrt(2 pi) d u approx 0.023. $)
]

#exmp("12.3.5")[设 $pi_1$ 与 $pi_2$ 为两个有共同协方差矩阵的 $p$ 元实非奇异正态总体，$pi_1: N_p (mu^((1)), Sigma)$，$Sigma > O$，$pi_2: N_p (mu^((2)), Sigma)$，$Sigma > O$，其均值满足 $mu^((1)) != mu^((2))$。设先验概率 $q_1 = q_2$，代价函数 $C(1 | 2) = C(2 | 1)$。考虑单个 $p$ 维向量 $X$ 被分类到 $pi_1$ 或 $pi_2$，确定误分类区域及相应概率。]

#sol[$p$ 元实正态密度如下：
#ceq($ P_i (X) = 1/((2 pi)^(p/2) |Sigma|^(1/2)) e^(-1/2 (X - mu^((i)))' Sigma^(-1) (X - mu^((i)))), quad i = 1, 2, quad Sigma > O, quad mu^((1)) != mu^((2)). $)
考虑不等式
#ceq($ (P_1 (X))/(P_2 (X)) >= (C(1 | 2) q_2)/(C(2 | 1) q_1) = 1 => e^(-1/2 [(X - mu^((1)))' Sigma^(-1) (X - mu^((1))) - (X - mu^((2)))' Sigma^(-1) (X - mu^((2)))]) >= 1. $)
取对数，有
#ceq($ -1/2 [(X - mu^((1)))' Sigma^(-1) (X - mu^((1))) - (X - mu^((2)))' Sigma^(-1) (X - mu^((2)))] >= 0 &=> (mu^((1)) - mu^((2)))' Sigma^(-1) X \
    &quad - 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))) >= 0. $)
令
#eqn("12.3.7", $ u = (mu^((1)) - mu^((2)))' Sigma^(-1) X - 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))). $)
则 $u$ 服从单变量正态分布，因为它是 $X$（$p$ 元正态）各分量的线性函数。因此
#eqn("12.3.8", $ "Var"(u) &= "Var"[(mu^((1)) - mu^((2)))' Sigma^(-1) X] \
    &= (mu^((1)) - mu^((2)))' Sigma^(-1) "Cov"(X) Sigma^(-1) (mu^((1)) - mu^((2))) \
    &= (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((2))) \
    &= Delta^2, $)
其中 $Delta^2$ 是 Mahalanobis 距离。$u$ 在 $pi_1$ 与 $pi_2$ 下的均值分别为
#eqn("12.3.9", $ EE(u) | pi_1 &= (mu^((1)) - mu^((2)))' Sigma^(-1) EE(X) | pi_1 - 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))) \
    &= 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((2))) \
    &= 1/2 Delta^2, $)
#eqn("12.3.10", $ EE(u) | pi_2 &= (mu^((1)) - mu^((2)))' Sigma^(-1) mu^((2)) - 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))) \
    &= 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((2)) - mu^((1))) \
    &= -1/2 Delta^2, $)
于是
#eqn("12.3.11", $ u ~ N_1 (1/2 Delta^2, Delta^2) quad "under" pi_1, quad u ~ N_1 (-1/2 Delta^2, Delta^2) quad "under" pi_2. $)
因此误分类区域为
#eqn("12.3.12", $ A_2: u < 0 | pi_1: u ~ N_1 (1/2 Delta^2, Delta^2), quad A_1: u >= 0 | pi_2: u ~ N_1 (-1/2 Delta^2, Delta^2), $)
误分类概率如下：
#ceq($ P(2 | 1) = integral_(-infinity)^0 1/(Delta sqrt(2 pi)) e^(-1/(2 Delta^2)(u - 1/2 Delta^2)^2) d u = integral_(-infinity)^(-1/2 Delta) 1/sqrt(2 pi) e^(-t^2/2) d t = Phi(-1/2 Delta), quad "(ii)" $)
#ceq($ P(1 | 2) = integral_0^infinity 1/(Delta sqrt(2 pi)) e^(-1/(2 Delta^2)(u + 1/2 Delta^2)^2) d u = integral_(1/2 Delta)^infinity 1/sqrt(2 pi) e^(-t^2/2) d t = 1 - Phi(1/2 Delta), quad "(iii)" $)
其中 $Phi(dot)$ 表示单变量标准正态变量的分布函数。]

#note("12.3.1")[若对先验概率 $q_1, q_2$ 或误分类代价 $C(2 | 1), C(1 | 2)$ 不加条件，则区域确定为 $A_1: u >= k$，$k = ln (C(1 | 2) q_2)/(C(2 | 1) q_1)$，$A_2: u < k$。此时误分类概率分别为 $Phi((k - 1/2 Delta^2)/Delta)$ 与 $1 - Phi((k + 1/2 Delta^2)/Delta)$。]
