#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[11.1　引言]

沿用前几章记号：小写字母 $x, y, dots$ 表示实标量变量（数学变量或随机变量）。大写字母 $X, Y, dots$ 表示实矩阵变量（无论方阵还是矩形矩阵）的数学变量或随机变量。在 $tilde(x), tilde(y), tilde(X), tilde(Y)$ 等字母上加波浪号表示复域变量。常矩阵如 $A, B, C$ 不加波浪号，除非要强调该矩阵位于复域。实域与复域中，方阵 $A$ 的行列式记作 $|A|$ 或 $det(A)$；复域中 $A$ 的行列式的绝对值或模记作 $|det(A)|$。除另作说明外，方阵均取为 $p times p$ 阶。复域中满秩矩阵 $A$ 的 $A A^*$ 为 Hermitian 正定矩阵，星号表示矩阵的复共轭转置。此外，$d X$ 表示矩阵 $X$ 全部不同元素微分的楔积。于是，若 $p times q$ 矩阵 $X = (x_(i j))$ 中 $x_(i j)$ 为不同实标量变量，则 $d X = product _(i=1)^p product _(j=1)^q d x_(i j)$。对复矩阵 $tilde(X) = X_1 + i X_2$（$i = sqrt(-1)$，$X_1, X_2$ 为实矩阵），$d tilde(X) = d X_1 and d X_2$。

因子分析是一种统计方法，旨在找出较少数量的潜在（未观测）因子，用以解释较大一组观测变量之间的某些相互依赖关系。因子分析还被证明有助于分析因果机制。作为一种统计技术，因子分析最初是在心理测量学中发展起来的，此后已被用于运筹学、金融学和生物学等学科。例如，智力测验的得分往往同时评估若干智力官能与认知能力；人们假设这些不同思维因子贡献的某个线性函数产生了最终得分。因此，因子分析与方差分析、试验设计以及线性回归模型之间有可类比之处。

#heading(level: 2, outlined: true, bookmarked: true)[11.2　来自不同学科的线性模型]

为了引入当前主题，我们先考察一个线性回归模型和一个试验设计模型。

#heading(level: 3, outlined: true, bookmarked: true)[11.2.1　线性回归模型]

设 $x$ 为实标量随机变量，$t_1, dots, t_r$ 为 $r$ 个实固定数，或 $r$ 个实随机变量的给定值。设 $x$ 在给定 $t_1, dots, t_r$ 时的条件期望具有形式
#ceq($ EE[x | t_1, dots, t_r] = a_o + a_1 t_1 + dots.c + a_r t_r $)
或相应的模型为
#ceq($ x = a_o + a_1 t_1 + dots.c + a_r t_r + e, $)
其中 $a_o, a_1, dots, a_r$ 为未知常数，$t_1, dots, t_r$ 为给定值，$e$ 为误差分量，或来自未知、未控制因素的全部贡献加上试验误差。例如，$x$ 可以是以某个基年（例如 2010 年）为基准的通货膨胀指数。此时，$t_1$ 可以是某些主食蔬菜每千克平均价格相对于基年 2010 年的变化或偏差，$t_2$ 可以是大米每千克平均价格相对于基年的变化或偏差，$t_3$ 可以是面粉每千克平均价格相对于基年的变化或偏差，依此类推，$t_r$ 可以是牛奶每升平均价格相对于基年 2010 年的变化或偏差。记号 $t_j$（$j = 1, dots, r$）既用来表示给定值，也用来表示相应的随机变量。由于我们取的是相对于基准值的偏差，因此不妨设 $t_j$ 的期望值为零，即 $EE[t_j] = 0$，$j = 1, dots, r$。也可以设误差项 $e$ 的期望值为零，即 $EE[e] = 0$。现在设 $x_1$ 为通货膨胀指数，$x_2$ 为每人卡路里摄入指数，$x_3$ 为总体健康指数，等等。在所有这些情形中，同样的 $t_1, dots, t_r$ 都可以作为回归设定中的自变量。因此，在这种情况下，多元线性回归模型具有如下形式：
#eqn("11.2.1", $ X = mat(x_1; x_2; dots.v; x_p) = mat(mu_1; mu_2; dots.v; mu_p) + mat(a_(11), a_(12), dots.c, a_(1r); a_(21), a_(22), dots.c, a_(2r); dots.v, dots.v, dots.down, dots.v; a_(p 1), a_(p 2), dots.c, a_(p r)) mat(f_1; f_2; dots.v; f_r) + mat(e_1; e_2; dots.v; e_p), $)
可将此模型写为
#ceq($ X = M + Lambda F + cal(E) $)
其中 $Lambda = (lambda_(i j))$ 为 $p times r$（$r <= p$）满秩 $r$ 矩阵，$cal(E)$ 为 $p times 1$，$F$ 为 $r times 1$。在 (11.2.1) 中，$lambda_(i j) = a_(i j)$，$f_j = t_j$。于是 $EE[X] = M + Lambda EE[F] + EE[cal(E)] = M$，因为我们假设 $EE[F] = O$（零矩阵）且 $EE[cal(E)] = O$。当 $F$ 与 $cal(E)$ 不相关时，与 $X$ 相关的协方差矩阵（记作 $"Cov"(X) = Sigma$）为
#eqn("11.2.2", $ Sigma &= "Cov"(X) \
    &= EE{(X - M)(X - M)'} \
    &= EE{(Lambda F + cal(E))(Lambda F + cal(E))'} \
    &= Lambda "Cov"(F) Lambda' + "Cov"(cal(E)) + O \
    &= Lambda Phi Lambda' + Psi, $)
其中 $F$ 与 $cal(E)$ 的协方差矩阵分别记作 $Phi > O$（正定）和 $Psi > O$。在上述表述中，$F$ 取为实向量随机变量。在简单线性模型中，$cal(E)$ 的协方差矩阵即 $Psi$ 通常取为 $sigma^2 I$，其中 $sigma^2 > 0$ 为实标量，$I$ 为单位矩阵。在更一般的情形中，$Psi$ 可取为对角元为正的对角矩阵；在这种模型中，各个 $e_j$ 互不相关，且方差不必相等。以下假设 (11.2.2) 中的协方差矩阵 $Psi$ 是对角元为正的对角矩阵。

#heading(level: 3, outlined: true, bookmarked: true)[11.2.2　试验设计模型]

考虑完全随机化试验，其中施行一组处理。此时假设各试验小区相对于可能影响响应的所有已知变异因素完全均匀。例如，观测值可以是某一试验小区种植的特定玉米品种的产量。设处理集为 $r$ 种不同肥料 $F_1, dots, F_r$，这些肥料的效应记为 $alpha_1, dots, alpha_r$。若不施肥，试验小区的产量不必为零。设 $mu_1$ 为施用 $F_1$ 时的一般效应，从而可将 $alpha_1$ 视为由于 $F_1$ 远离该效应 $mu_1$ 的偏差。设 $e_1$ 为施用 $F_1$ 时来自所有未知或未控制因素的全部贡献加上试验误差（若有）。于是对 $F_1$ 的简单线性单向分类模型为
#ceq($ x_1 = mu_1 + alpha_1 + e_1, $)
其中 $x_1$ 表示施用 $F_1$ 的试验小区的产量。对应 $F_1, dots, F_r$，令 $r = p$，有方程组
#ceq($ x_1 = mu_1 + alpha_1 + e_1, quad dots.v, quad x_p = mu_p + alpha_p + e_p, $)
或用矩阵记号写为
#eqn("11.2.3", $ X = M + Lambda F + cal(E) $)
其中
#ceq($ X = mat(x_1; dots.v; x_p), quad cal(E) = mat(e_1; dots.v; e_p), quad F = mat(alpha_1; dots.v; alpha_p), quad "and" quad Lambda = mat(1, 0, dots.c, 0; 0, 1, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, 1). $)
在此情形中，$Lambda$ 的元素由设计本身决定。若向量 $F$ 是固定的，则称由 (11.2.3) 给出的模型为固定效应模型；若假设 $F$ 是随机的，则称为随机效应模型。如 (11.2.3) 所示，每个单元只有一个观测值时，无法估计参数或检验假设。因此试验必须重复。于是，记第 $j$ 次重复观测向量为
#ceq($ X_j = mat(x_(1 j); dots.v; x_(p j)), quad j = 1, dots, n, $)
在随机效应模型中，各次重复的 $Sigma, Phi, Psi$ 保持不变。类似地，对 (11.2.1) 中给出的回归模型，第 $j$ 次重复向量为 $X_j = (x_(1 j), dots, x_(p j))$，其中 $Sigma, Phi, Psi$ 对每个样本保持不变。

我们将考虑一个涵盖 (11.2.1) 和 (11.2.3) 中所指定模型的一般线性模型，并进行完整分析，包括验证此类模型的存在性与唯一性、估计其参数以及检验各种类型的假设。所得技术称为因子分析。

#heading(level: 2, outlined: true, bookmarked: true)[11.3　因子分析的一般线性模型]

考虑如下一般线性模型：
#eqn("11.3.1", $ X = M + Lambda F + cal(E) $)
其中
#ceq($ X = mat(x_1; dots.v; x_p), quad M = mat(mu_1; dots.v; mu_p), quad cal(E) = mat(e_1; dots.v; e_p), $)
#ceq($ Lambda = mat(lambda_(11), lambda_(12), dots.c, lambda_(1 r); lambda_(21), lambda_(22), dots.c, lambda_(2 r); dots.v, dots.v, dots.down, dots.v; lambda_(p 1), lambda_(p 2), dots.c, lambda_(p r)), quad "and" quad F = mat(f_1; dots.v; f_r), quad r <= p, $)
其中 $mu_j, lambda_(i j), f_j$ 为实标量参数，$x_j$（$j = 1, dots, p$）为实标量，$Lambda$ 为 $p times r$（$r <= p$）满秩 $r$ 矩阵。当考虑期望值、方差、协方差等时，将 $X, F, cal(E)$ 视为随机量；而当讨论估计时，$X$ 表示观测向量。为免变量与其对应观测使用过多不同符号，本章通篇采用这一约定。

从几何角度看，$Lambda$ 的 $r$ 个线性无关列张成 $p$ 维欧氏空间中的一个 $r$ 维子空间。此时，$r times 1$ 向量 $F$ 是该 $r$ 维子空间中的一点，这个子空间通常称为因子空间。于是，用矩阵右乘 $p times r$ 矩阵 $Lambda$ 对应于为因子空间采用一组新的坐标轴。

因子分析是研究识别或唯一确定 (11.3.1) 所指定类型模型、估计其参数以及检验各种相关假设的学科。该学科最初是在智力测验的背景下发展起来的。设对某个人施行测验以评估其数学能力、空间知觉、语言能力等，并记录所得分数。模型中会有一个分量表示期望分数。若对某所学校十年级学生施行该测验，则全国所有十年级学生此类测验分数的总平均可以作为期望分数。随后会出现与各种智力官能或其组合相关联的输入。所有这些因子都可能对观测到的测验分数有所贡献。若 $f_1, dots, f_r$ 是来自 $r$ 个对应于特定智力能力的因子的贡献，则在假设线性模型时，这些输入的某个线性组合构成解释观测测验分数的最终量。于是测验分数 $x_1$ 可能来自如下形式的线性模型：
#ceq($ x_1 = mu_1 + lambda_(11) f_1 + lambda_(12) f_2 + dots.c + lambda_(1 r) f_r + e_1 $)
其中 $lambda_(11), dots, lambda_(1 r)$ 为 $f_1, dots, f_r$ 的系数，$f_1, dots, f_r$ 是 $r$ 个因子对 $x_1$ 的贡献；此时这些因子可称为主要智力因子，系数 $lambda_(11), dots, lambda_(1 r)$ 可称为这些主要因子的因子载荷。在此背景下，$mu_1$ 是一般期望值，$e_1$ 是误差分量，或源自所有未知因子的全部贡献加上试验误差（若有）。注意主要智力因子的贡献 $f_1, dots, f_r$ 可因人而异，因而宜将 $f_1, dots, f_r$ 视为随机变量，而非固定未知量。这些 $f_1, dots, f_r$ 如同 (11.2.3) 的设计模型情形不可观测，而在 (11.2.1) 所指定的回归型模型中，它们可以取可观测变量的记录值，这些可观测变量称为自变量。因此，(11.3.1) 中展示的模型既可将 $f_1, dots, f_r$ 视为固定量来分析，也可将其视为随机变量来分析。若将其视为随机变量，可假设 $f_1, dots, f_r$ 服从某个联合分布。通常预设 $f_1, dots, f_r$ 联合正态。由于 $f_1, dots, f_r$ 是相对于所考察某些主要智力官能所致一般效应 $mu_1$ 的偏差，可假设其期望值为零向量，即 $EE[F] = O$。将 $F$ 的协方差矩阵记为 $Phi$：$"Cov"(F) = Phi > O$（实正定）。注意模型误差项 $e_j$ 总是随机变量。设 $x_1, dots, x_p$ 是 $p$ 个人的测验分数，则误差向量 $cal(E) = (e_1, dots, e_p)'$。不妨取 $cal(E)$ 的期望值为零向量，即 $EE[cal(E)] = O$。在非常简单的场合，可假设 $cal(E)$ 的协方差矩阵为 $"Cov"(cal(E)) = sigma^2 I$，其中 $sigma^2 > 0$ 为实正标量，$I$ 为单位矩阵。在稍一般的场合，可取 $"Cov"(cal(E)) = Psi$，其中 $Psi$ 为实正定对角矩阵，或对角元为正的对角矩阵。在最一般的场合，可取 $Psi$ 为实正定矩阵。在模型 (11.3.1) 中假设 $Psi$ 为对角元为正的对角矩阵，且 $F$ 与 $cal(E)$ 不相关。于是，令 $Sigma$ 为 $X$ 的协方差矩阵，有
#eqn("11.3.2", $ Sigma = EE[(X - M)(X - M)'] = EE[(Lambda F + cal(E))(Lambda F + cal(E))'] = Lambda EE(F F') Lambda' + EE(cal(E) cal(E)') + O = Lambda Phi Lambda' + Psi, $)
其中 $Sigma, Phi, Psi$ 以及满足 $Sigma = Lambda Phi Lambda' + Psi$ 的矩阵均假设为实正定矩阵。

#heading(level: 3, outlined: true, bookmarked: true)[11.3.1　识别问题]

(11.3.1) 所指定的模型是唯一的，还是可以表示不同的情形？换言之，按所述形式它作为模型是否有意义？给定任意 $r times r$ 非奇异矩阵 $A$，令 $A F = F^*$，$Lambda A^(-1) = Lambda^*$。则 $Lambda^* F^* = Lambda A^(-1) A F = Lambda F$。也就是说，
#eqn("11.3.3", $ X = M + Lambda F + cal(E) = M + Lambda^* F^* + cal(E). $)
因此，(11.3.1) 中的模型不是识别的，即它不是唯一确定的。

识别问题也可陈述如下：是否存在一个实正定 $p times p$ 矩阵 $Sigma > O$，它包含 $p(p + 1) / 2$ 个不同元素，且能唯一地表示为 $Lambda Phi Lambda' + Psi$，其中 $Lambda$ 有 $p r$ 个不同元素，$Phi > O$ 有 $r(r + 1) / 2$ 个不同元素，$Psi$ 为具有 $p$ 个不同元素的对角矩阵？由 (11.3.3) 显然可推断不存在这样的矩阵。注意任意 $r times r$ 矩阵 $A$ 表示 $r^2$ 个不同元素。由 (11.3.3) 可看出，可对 $Lambda, Phi, Psi$ 中的参数施加 $r^2$ 个条件。问题也可这样提：$Sigma$ 中的 $p(p + 1) / 2$ 个不同元素加上 $A$ 中的 $r^2$ 个元素（即 $r^2$ 个条件），能否唯一确定 $Lambda, Psi, Phi$ 的全部元素？我们来计算元素总数。$Lambda, Psi, Phi$ 共有 $p r + p + r(r + 1) / 2$ 个元素，而 $A$ 与 $Sigma$ 共有 $r^2 + p(p + 1) / 2$ 个元素。因此其差记为 $delta$，为
#eqn("11.3.4", $ delta = (p(p + 1))/2 + r^2 - p r + (r(r + 1))/2 + p = 1/2 [(p - r)^2 - (p + r)]. $)
注意 (11.3.2) 的右端不是 $Lambda, Phi, Psi$ 的线性函数。因此，若 $delta > 0$，可预期存在性与唯一性成立，尽管这些性质不能保证；若 $delta < 0$，则可预期存在性成立，但唯一性可能有疑问。由 (11.3.2) 注意
#ceq($ Sigma = Psi + Lambda Phi Lambda' => Sigma - Psi = Lambda Phi Lambda', $)
其中 $Lambda Phi Lambda'$ 是半正定且秩为 $r$ 的矩阵，因为 $p times r$（$r <= p$）矩阵 $Lambda$ 满秩 $r$ 且 $Phi > O$（正定）。于是存在性问题也可陈述如下：给定 $p times p$ 实正定矩阵 $Sigma > O$，能否找到对角元为正的对角矩阵 $Psi$，使得 $Sigma - Psi$ 是指定秩 $r$ 的实半正定矩阵，并能够表示为某个 $p times r$、秩为 $r$（$r <= p$）的矩阵 $B$ 的 $B B'$？关于此存在性问题，现有结果大多可见 Anderson (2003) 以及 Anderson 与 Rubin (1956)。若一组参数存在且模型唯一确定，则称模型是识别的（identified），或称可识别的（identifiable）。因子分析背景下的识别或可识别性概念已由 Ihara 与 Kano (1995)、Wegge (1996)、Allman 等 (2009) 以及 Chen 等 (2020) 等研究过。

假设 $Phi = I$ 将施加 $r(r + 1) / 2$ 个条件。然而 $r^2 = r(r+1)/2 + r(r-1)/2$。因此，在要求 $Phi = I$ 之后，还可施加 $r(r - 1) / 2$ 个附加条件。注意当 $Phi = I$ 时，$Lambda^* Phi Lambda^(*') = Lambda^* Lambda^(*') = Lambda A^(-1) A^(-1') Lambda'$，若它等于假设 $Phi = I$ 时的 $Lambda Lambda'$，则意味着 $(A' A)^(-1) = I$ 或 $A' A = I$，即 $A$ 是正交规范矩阵。因此在条件 $Phi = I$ 下，任意 $r times r$ 矩阵 $A$ 变为正交规范矩阵。此时变换 $Y = Lambda A$ 是正交规范变换或坐标轴旋转。求解估计与假设检验问题需要如下具有 $r(r + 1) / 2$ 个不同元素的 $r times r$ 对称矩阵：
#eqn("11.3.5", $ Delta = Lambda' Psi^(-1) Lambda $)
据此，可通过要求 $Delta$ 为对角元互异的对角矩阵，即 $Delta = "diag"(eta_1, dots, eta_r)$，$eta_j > 0$，$j = 1, dots, r$，来施加 $r(r - 1) / 2$ 个条件。这施加了 $r(r+1)/2 - r = r(r-1)/2$ 个条件。因此，为使模型可识别，或为使 $Lambda, Phi, Psi$ 中所有参数唯一确定，可施加条件 $Phi = I$，并要求 $Delta = Lambda' Psi^(-1) Lambda$ 为对角元为正的对角矩阵。这两个条件对模型给出 $r(r+1)/2 + r(r-1)/2 = r^2$ 个限制，模型便成为识别的。

当 $Phi = I$ 时，主要因子正交。若 $Phi$ 为对角矩阵（含单位矩阵），则各协方差为零，属于正交情形，此时称主要因子正交。若 $Phi$ 不是对角矩阵，则称主要因子斜交。

也可对 $p times r$ 矩阵 $Lambda$ 施加 $r(r - 1) / 2$ 个条件。考虑 $p times r$ 矩阵中的首个 $r times r$ 块，即前导 $r times r$ 子矩阵或上 $r times r$ 块，记作 $B$。施加该 $r times r$ 块 $B$ 为下三角矩阵的条件，将产生 $r^2 - r(r+1)/2 = r(r-1)/2$ 个条件。因此，$Phi = I$ 且该前导 $r times r$ 块 $B$ 为下三角的条件，将保证 $r^2$ 个限制，模型便成为识别的。也可取预先选定的 $r times r$ 矩阵 $B_1$，然后施加 $B_1 B$ 为下三角的条件。这也同样产生 $r(r-1)/2$ 个条件。因此，$Phi = I$ 且 $B_1 B$ 为下三角将确保模型的识别。

当我们对 $Phi$ 与 $Psi$ 施加条件时，未知协方差矩阵必须取特定形式。这类条件是可以论证的。然而，能否对因子载荷 $Lambda$ 施加条件呢？令 $p times r$ 矩阵 $Lambda$ 中首个 $r times r$ 块 $B$ 为下三角，等价于假设 $lambda_(12) = 0 = lambda_(13) = dots.c = lambda_(1 r)$，或等价地，$f_2, dots, f_r$ 对确定 $X' = (x_1, x_2, dots, x_p)$ 中 $x_1$ 的模型没有贡献。若能将试验设计成 $x_1$ 仅依赖于 $f_1$ 而不依赖于 $f_2, dots, f_r$，则此类限制是合理的。在心理测验中，可以将测验设计成只有某些主要因子影响得分。因此在这些情形下，我们有理据采用三角形式，使得一般而言 $f_(i+1), dots, f_r$ 对 $x_i$ 没有贡献，或等价地，对 $i = 1, dots, r - 1$，因子载荷 $lambda_(i, i+1), dots, lambda_(i r)$ 等于零。例如，假设前 $r$ 个测验被设计成只有 $f_1, dots, f_i$ 对 $x_i$ 有贡献而无其他因子贡献，或等价地，$x_i = mu_i + lambda_(i 1) f_1 + dots.c + lambda_(i i) f_i + e_i$，$i = 1, dots, r$。也可以以 $lambda_(i i)$ 个单位度量 $f_i$ 的贡献，或取 $lambda_(i i) = 1$。通过取 $B = I_r$，可在不要求 $Phi = I$ 的情况下施加 $r^2$ 个条件。这意味着前 $r$ 个测验被专门设计成：$x_1$ 只接受来自 $f_1$ 的一个单位贡献，$x_2$ 只接受来自 $f_2$ 的一个单位贡献，依此类推，$x_r$ 接受来自 $f_r$ 的一个单位贡献。当 $B$ 取为对角矩阵时，因子载荷分别为 $lambda_(11), lambda_(22), dots, lambda_(r r)$，从而对 $i = 1, dots, r$ 只有 $f_i$ 对 $x_i$ 有贡献。因此，以下是一些模型识别条件：
#numlist((
  [$Phi = I$，且 $Lambda' Psi^(-1) Lambda$ 为对角元互异的对角矩阵；],
  [$Phi = I$，且 $p times r$ 矩阵 $Lambda$ 中的前导 $r times r$ 子矩阵 $B$ 为三角矩阵；],
  [$Phi = I$，且 $B_1 B$ 为下三角，其中 $B_1$ 是预先选定的矩阵；],
  [$p times r$ 矩阵 $Lambda$ 中的前导 $r times r$ 子矩阵 $B$ 为单位矩阵。],
))
注意当 $r = p$ 时，条件 (4) 对应于 (11.2.3) 中考虑的设计模型。

#heading(level: 3, outlined: true, bookmarked: true)[11.3.2　尺度变换或计量单位]

任何基于协方差矩阵 $Sigma$ 的分析都有一个缺点：协方差依赖于各个变量的计量单位。因此改变单位会影响协方差。若令 $y_i, y_j$ 为两个实标量随机变量，方差为 $sigma_(i i), sigma_(j j)$，相关协方差为 $sigma_(i j)$，则通过考虑变量 $z_i = y_i / sqrt(sigma_(i i))$ 与 $z_j = y_j / sqrt(sigma_(j j))$，可消除尺度变换或计量单位变化的影响，其协方差 $"Cov"(z_i, z_j) equiv r_(i j)$ 实际上就是 $y_i$ 与 $y_j$ 之间的相关系数，与计量单位无关。令 $Y' = (y_1, dots, y_p)$，$D = "diag"(1 / sqrt(sigma_(11)), dots, 1 / sqrt(sigma_(p p)))$，考虑 $Z = D Y$。注意 $"Cov"(Y) = Sigma => "Cov"(Z) = D Sigma D = R$，其中 $R$ 是与 $Y$ 相关的相关矩阵。

在心理测验情形中，或针对模型 (11.3.1)，当测验分数 $x_j$ 乘以标量 $c_j$ 时，因子载荷 $lambda_(j 1), dots, lambda_(j r)$、误差项 $e_j$ 和一般效应 $mu_j$ 都乘以 $c_j$，即 $c_j x_j = c_j mu_j + c_j (lambda_(j 1) f_1 + dots.c + lambda_(j r) f_r) + c_j e_j$。设 $"Cov"(X) = Sigma = (sigma_(i j))$，即 $"Cov"(x_i, x_j) = sigma_(i j)$，$X' = (x_1, dots, x_p)$，$D = "diag"(1 / sqrt(sigma_(11)), dots, 1 / sqrt(sigma_(p p)))$。考虑模型
#eqn("11.3.6", $ D X = D M + D Lambda F + D cal(E) => "Cov"(D X) = D Sigma D = D Lambda Phi Lambda' D + D Psi D. $)
若令 $X^* = D X$，$M^* = D M$，$Lambda^* = D Lambda$，$cal(E)^* = D cal(E)$，则得到如下模型及所得协方差矩阵：
#eqn("11.3.7", $ X^* &= M^* + Lambda^* F + cal(E)^* \
    &=> Sigma^* \
    &= "Cov"(X^*) \
    &= Lambda^* "Cov"(F) Lambda^(*') + Psi^* \
    &=> D Sigma D \
    &= D Lambda Phi Lambda' D + D Psi D \
    &=> R \
    &= Lambda^* Phi Lambda^(*') + Psi^*, $)
其中 $R = (r_(i j))$ 是 $X$ 的相关矩阵。值得注意的一点是，识别条件 $Phi = I$ 及 $Lambda^(*') Psi^(*-1) Lambda^*$ 为对角矩阵变为如下：$Phi = I$ 且 $Lambda^(*') Psi^(*-1) Lambda^* = Lambda' D D^(-1) Psi^(-1) D^(-1) D Lambda = Lambda' Psi^(-1) Lambda$ 为对角矩阵，即 $Lambda' Psi^(-1) Lambda$ 在模型的尺度变换下，或在 $X^* = D X$ 与 $Psi^* = D Psi D$ 下不变。

#heading(level: 2, outlined: true, bookmarked: true)[11.4　参数的极大似然估计]

来自 (11.3.1) 所指定模型 $X = M + Lambda F + cal(E)$ 的容量为 $n$ 的简单随机样本，理解为由独立同分布（iid）的 $X_j$ 构成，$j = 1, dots, n$，其中
#eqn("11.4.1", $ X_j = M + Lambda F + E_j, quad j = 1, dots, n, quad X_j = mat(x_(1 j); x_(2 j); dots.v; x_(p j)), quad E_j = mat(e_(1 j); e_(2 j); dots.v; e_(p j)), $)
且 $X_j$ 独立同分布。设 $f_j$ 与 $E_j$ 相互独立且正态分布。设 $E_j ~ N_p (O, Psi)$，$X_j ~ N_p (mu, Sigma)$，$Sigma = Lambda Phi Lambda' + Psi$，其中 $Phi = "Cov"(F) > O$，$Psi = "Cov"(cal(E)) > O$，$Sigma > O$，$Psi$ 为对角元为正的对角矩阵。则似然函数如下：
#eqn("11.4.2", $ L = product_(j=1)^n 1/((2 pi)^(p/2) |Sigma|^(1/2)) e^(-1/2 (X_j - M)' Sigma^(-1) (X_j - M)) = 1/((2 pi)^(n p/2) |Sigma|^(n/2)) e^(-1/2 sum_(j=1)^n (X_j - M)' Sigma^(-1) (X_j - M)). $)
样本矩阵记为粗体 $bold(X) = (X_1, dots, X_n)$。令 $J$ 为 $n times 1$ 全 1 向量，即 $J = (1, 1, dots, 1)'$。则
#ceq($ bold(X) = (X_1, dots, X_n) = mat(x_(11), x_(12), dots.c, x_(1 n); x_(21), x_(22), dots.c, x_(2 n); dots.v, dots.v, dots.down, dots.v; x_(p 1), x_(p 2), dots.c, x_(p n)) $)
#ceq($ => 1/n bold(X) J = mat(1/n (sum_(j=1)^n x_(1 j)); dots.v; 1/n (sum_(j=1)^n x_(p j))) = mat(overline(x)_1; overline(x)_2; dots.v; overline(x)_p) = overline(X) $)
其中 $overline(X)$ 是样本平均向量或样本均值向量。令粗体 $overline(bold(X))$ 为 $p times n$ 矩阵 $overline(bold(X)) = (overline(X), overline(X), dots, overline(X))$。则
#eqn("11.4.3", $ (bold(X) - overline(bold(X)))(bold(X) - overline(bold(X)))' = S = (s_(i j)), quad s_(i j) = sum_(k=1)^n (x_(i k) - overline(x)_i)(x_(j k) - overline(x)_j), $)
其中 $S$ 是样本乘积和矩阵，或“校正”样本平方和与交叉乘积矩阵。注意
#ceq($ overline(X) = (bold(X) J)/n => overline(bold(X)) = (overline(X), dots, overline(X)) = 1/n bold(X) J J' => bold(X) - overline(bold(X)) = bold(X) (I - 1/n J J'). $)
因此
#eqn("11.4.4", $ S = bold(X) (I - 1/n J J')(I - 1/n J J')' bold(X)' = bold(X) (I - 1/n J J') bold(X)'. $)
由于 $(X_j - M)' Sigma^(-1) (X_j - M)$ 是实标量，我们有
#eqn("11.4.5", $ &sum_(j=1)^n (X_j - M)' Sigma^(-1) (X_j - M) \
    &= sum_(j=1)^n "tr"((X_j - M)' Sigma^(-1) (X_j - M)) \
    &= sum_(j=1)^n "tr"[Sigma^(-1) (X_j - M)(X_j - M)'] \
    &= "tr"[Sigma^(-1) sum_(j=1)^n (X_j - overline(X) + overline(X) - M)(X_j - overline(X) + overline(X) - M)'] \
    &= "tr"(Sigma^(-1) sum_(j=1)^n (X_j - overline(X))(X_j - overline(X))') + n "tr"[Sigma^(-1) (overline(X) - M)(overline(X) - M)'] \
    &= "tr"(Sigma^(-1) S) + n (overline(X) - M)' Sigma^(-1) (overline(X) - M). $)
因此
#eqn("11.4.6", $ L = (2 pi)^(-n p/2) |Sigma|^(-n/2) e^(-1/2 {"tr"(Sigma^(-1) S) + n (overline(X) - M)' Sigma^(-1) (overline(X) - M))}. $)
将 (11.4.6) 对 $M$ 求导，令结果等于零向量并求解，得到 $M$ 的估计量，记作 $hat(M)$，为 $hat(M) = overline(X)$。于是在 $M = overline(X)$ 处计算的 $ln L$ 为
#eqn("11.4.7", $ ln L &= -(n p)/2 ln(2 pi) - n/2 ln |Sigma| - 1/2 "tr"(Sigma^(-1) S) \
    &= -(n p)/2 ln(2 pi) - n/2 ln |Lambda Phi Lambda' + Psi| - 1/2 "tr"[(Lambda Phi Lambda' + Psi)^(-1) S]. $)
