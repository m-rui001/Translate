#import "../template.typ": *
#import "../tables.typ": *
#import "../cetz_figs.typ": *

= 第 7 章 中微子天体物理学 2025 年更新：中微子质量与混合

== 7.1 引言

粒子物理学标准模型（SM）是我们对中微子物理学认识的巅峰（Deppisch 2019；Oberauer et al. 2020）。它包含大量参数，包括质量和味混合，而这些参数似乎并未由任何已知的基本原理所确定。在 SM 中，中微子谱很简单：所有中微子都没有质量。由于中微子具有质量，SM 无法容纳中微子振荡，即中微子在飞行过程中似乎会改变味。因此，中微子振荡意味着中微子本征态具有质量，SM 必须加以扩展。此外，中微子振荡实验数据表明，中微子谱并非层级排列，而是包含三个质量较轻的中微子，并且混合矩阵呈现近乎最大的混合（Deppisch 2019；Oberauer et al. 2020）。

为了理解中微子扇区，有人提出，轻中微子质量矩阵可能由更基本的狄拉克中微子质量矩阵和更基本的马约拉纳中微子质量矩阵随机生成；这些矩阵的元素按照高斯系综分布。这一原则被称为无序原理（Haba and Murayama 2001）。这些更基本的中微子质量矩阵来自扩展的 SM，其中存在跷跷板机制（Yanagida 1979）。有人提出，混合角和相位的概率密度函数（PDF）由对称群的适当哈尔测度给出，这意味着近乎最大的混合（Fortin et al. 2016；Haba et al. 2023；Fortin et al. 2020）。我们已经表明，PDF 既可以通过对数据进行扩散熵分析来获得（针对太阳中微子的情形，分析了来自超级神冈观测的数据）（Scafetta 2010；Mathai and Haubold 2018；Haubold and Mathai 2024），也可以按照本章所述的方法获得。随后，无序原理主要通过数值方法进行了分析，并得出了一些结论，例如中微子质量更倾向于正常层级排列。

尽管已经获得了若干数值结果，但关于由无序原理导出的跷跷板系综，解析结果却很少。考虑到随机矩阵理论在数学中已是一个研究充分的领域，这种情况令人惊讶。因此，显然有可能对跷跷板系综进行全面的解析研究。

借助随机矩阵理论的常用工具，对由无序原理导出的跷跷板系综进行解析研究，仍是一个有待解决的问题。跷跷板系综的 PDF 可以由 $N times N$ 基本狄拉克和马约拉纳中微子质量矩阵得到，其元素可以是实数或复数。可以推导复数情形下奇异值、实数情形下特征值的联合 PDF，并且可以证明，群变量会像通常的高斯系综那样直接解耦。

本章将使用以下记号：实标量变量（$1 times 1$ 矩阵），无论是随机变量还是数学变量，均以小写字母表示，例如 $x, y, z$。实向量（$1 times p$ 或 $p times 1$、$p > 1$ 的矩阵）和矩阵（$p times q$）变量以大写字母表示，例如 $X, Y$。复数域中的变量以波浪号表示，例如 $tilde(x), tilde(y), tilde(X), tilde(Y)$。标量常数以 $a, b$ 等表示，向量或矩阵常数以 $A, B$ 等表示。常数不加波浪号。对于 $p times p$ 矩阵 $B$，$|B|$ 或 $det(B)$ 表示矩阵的行列式。当 $B$ 属于复数域时，可以写成 $|B| = a + i b$，其中 $i = sqrt(-1)$，而 $a, b$ 是实标量。此时，行列式的绝对值记为 $|det(B)| = |det(B B^ast)|^(1/2) = sqrt(a^2 + b^2)$，其中 $B^ast$ 表示 $B$ 的共轭转置，即 $B^ast = (B')^c = (B^c)'$；撇号表示转置，上标中的 $c$ 表示共轭。若 $X = (x_(j k))$ 是实数域中的 $p times q$ 矩阵，且 $x_(j k)$ 是互不相同的实标量变量，则其微分的外积记为 $d X = and_(j=1)^p and_(k=1)^q d x_(j k)$。若 $X = X'$（实对称），则 $d X = and_(j >= k) d x_(j k)$。对于两个实标量变量 $x_1$ 和 $x_2$，外积定义为 $d x_1 and d x_2 = - d x_2 and d x_1$，因此 $d x_j and d x_j = 0$，$j = 1, 2$。此外，$integral_X f(X) d X$ 表示实值标量函数 $f(X)$ 在 $X$ 上的积分。若复数域中的 $p times q$ 矩阵 $tilde(X) = X_1 + i X_2$，其中 $i = sqrt(-1)$，且 $X_1, X_2$ 是实 $p times q$ 矩阵，则 $d tilde(X) = d X_1 and d X_2$。其他记号将在首次出现时解释。

本章安排如下：7.2 节对模型作数学介绍。7.3 节以明确且可计算的形式推导轻中微子质量矩阵的分布。7.4 节给出以特征值表示的密度，包括最大特征值和最小特征值的情形。

== 7.2 修正的狄拉克和马约拉纳中微子矩阵及其分布

设 $X$ 和 $tilde(X)$ 分别是实数域和复数域中秩为 $p$ 的 $p times n$ 矩阵，其中 $p <= n$。若 $X$ 和 $tilde(X)$ 分别是实数域和复数域中的 $p times n$ 矩阵值随机变量，则矩阵 $X$ 对应于 Fortin et al. (2016)、Haba et al. (2023) 和 Fortin et al. (2020) 所考虑的 $N times N$ 狄拉克矩阵 $M_D$。

设 $Y > 0$ 和 $tilde(Y) > 0$ 分别是实数域中的 $n times n$ 实正定矩阵和复数域中的 $n times n$ 厄米正定矩阵，其中 $(dot.c) > 0$ 表示矩阵 $(dot.c)$ 为实正定矩阵或厄米正定矩阵。若 $Y$ 和 $tilde(Y)$ 分别是实数域和复数域中的 $n times n$ 矩阵值随机变量，则 $Y$ 对应于 Fortin et al. (2016)、Haba et al. (2023) 和 Fortin et al. (2020) 中的 $N times N$ 马约拉纳矩阵 $M_R$。令 $U = -X Y^(-1) X$，其中 $U$ 对应于 Fortin et al. (2016)、Haba et al. (2023) 和 Fortin et al. (2020) 中的轻中微子质量矩阵 $M_nu$。由于我们假设 $X$ 是满秩矩阵，$X$ 的各行线性无关，因此可以避免 $X$ 任意列的奇异分布。$X$ 的列是 $p times 1$ 向量，在多元统计分析中对应于 $p$ 维向量。此外，如果 $X$ 的列是独立同分布（iid）的，那么 $X$ 可以表示从一个 $p$ 维总体中抽取容量为 $n$ 的样本矩阵。当 $p = n$ 时，$X$ 是一个 $n times n$ 方阵，如 Fortin et al. (2016)、Haba et al. (2023) 和 Fortin et al. (2020) 所考虑的那样。设 $X$ 具有标准形式的 $p times n$ 矩阵值高斯密度，记作 $f_1(X)$，其中

#eqn("7.1")[$ f_1(X) upright(d)X = c_1 e^(-tr(X X')) upright(d)X, quad f_1(tilde(X)) upright(d)tilde(X) = tilde(c)_1 e^(-tr(tilde(X) tilde(X)^ast)) upright(d)tilde(X) $]

其中 $c_1$ 是归一化常数，$c_1 = pi^(p n/2)$。若在式（7.1）的指数中引入实标量缩放常数 $b_1 > 0$，并将指数写成 $-b_1 tr(X X')$，则归一化常数变为 $(b_1 pi)^(p n/2)$。在相应的复数情形下，$tilde(c)_1 = pi^(p q)$；若存在实缩放因子 $b_1 > 0$，则相应地 $tilde(c)_1 = (b_1 pi)^(p q)$。若要包含位置参数矩阵，则在式（2.1）中将 $X$ 替换为 $X - M$，将 $tilde(X)$ 替换为 $tilde(X) - tilde(M)$；矩阵 $M$ 和 $tilde(M)$ 可以分别作为 $X$ 和 $tilde(X)$ 的均值或期望值，其中 $M = E[X]$，$tilde(M) = E[tilde(X)]$，$E[(dot.c)]$ 表示 $(dot.c)$ 的期望值。归一化常数 $c_1$ 和 $tilde(c)_1$ 不会改变。若还要引入缩放矩阵，则分别将 $X X'$ 和 $tilde(X) tilde(X)^ast$ 替换为 $A(X - M)B(X - M)'A$ 和 $A(tilde(X) - tilde(M))B(tilde(X) - tilde(M))^ast A$；在实数情形中，$A > 0$ 是 $p times p$ 矩阵，$B > 0$ 是 $n times n$ 实正定常矩阵；在复数域中，$A = A^ast > 0$ 和 $B = B^ast > 0$ 是厄米正定矩阵。归一化常数将变为 $c_1 = pi^(p q/2) |A|^(n/2) |B|^(p/2)$；相应地，$tilde(c)_1$ 变为 $pi^(p q) |det(A)|^n |det(B)|^p$。这些变化源于下文给出的引理 2.1。当 $X X'$ 改为 $A X B X' A$ 时，可以从 $X$ 的列和行的协方差矩阵角度作出解释。例如，$A$ 的逆矩阵可以作为 $X$ 每个 $p times 1$ 列向量的协方差矩阵；类似地，如果 $X$ 是从某个 $p$ 维总体中抽取的样本矩阵，那么 $B$ 的逆矩阵可以作为 $X$ 每一行的协方差矩阵。以上是考虑 $p times n$ 矩阵 $X$，并在 $X$ 中引入位置参数矩阵和缩放矩阵的一些优点。复数情形也可以作出相应解释。

*引理 7.1* 设 $X = (x_(j k))$ 是实数域中的 $p times q$ 矩阵，其元素 $x_(j k)$ 是 $p q$ 个互不相同的实标量变量。设 $A$ 是 $p times p$ 矩阵，$B$ 是 $q times q$ 实非奇异常矩阵。考虑线性变换 $Y = A X B$。则

$ Y = A X B, quad |A| != 0, quad |B| != 0, quad arrow.r upright(d)Y = |A|^q |B|^p upright(d)X $
在相应的复数域中，$tilde(Y)=A tilde(X) B$，其中 $A$ 和 $B$ 是非奇异矩阵，并且它们可以属于实数域或复数域。于是
$ tilde(Y)=A tilde(X) B,\ |A| != 0,\ |B| != 0 arrow.r.double upright(d)tilde(Y)=|det(A)|^(2q)|det(B)|^(2p)upright(d)tilde(X) $
在下面的讨论中，我们需要对称变换的雅可比行列式。例如，在引理 7.1 的实数情形中，取 $p=q$、$B=A'$。在对称情形下，雅可比行列式不能由引理 7.1 得到。

*引理 7.2* 设 $X=X'$ 是实数域中的 $p times p$ 矩阵，$tilde(X)=tilde(X)^ast$ 是复数域中的 $p times p$ 矩阵，其中 $A$ 是非奇异常数矩阵；在复数情形中，$A$ 可以是实矩阵或复矩阵。注意，我们假设 $X$ 在实数域中是对称的，而 $tilde(X)$ 在复数域中是厄米的。则有
$Y=A X A',\ |A| != 0 arrow.r.double upright(d)Y=|A|^(p+1)upright(d)X$，以及
$tilde(Y)=A tilde(X) A^ast arrow.r.double upright(d)tilde(Y)=|det(A)|^(2p)upright(d)tilde(X)$
如果 $X$ 是斜对称的，则引理 7.2 中雅可比行列式部分的指数 $p+1$ 变为 $p-1$。如果 $tilde(X)$ 是斜厄米的，则没有变化，指数中的 $2p$ 仍保持为 $2p$。

于是，考虑与 Fortin 等（2016）、Haba 等（2023）以及 Fortin 等（2020）中的马约拉纳中微子质量矩阵 $M_R$ 相对应的 $n times n$ 矩阵 $Y$，其具有如下密度：

#eqn("7.2")[$ f_2(Y)upright(d)Y=c_2|Y|^(alpha-(n+1)/2) exp(-tr(Y))upright(d)Y, quad f_2(tilde(Y))upright(d)tilde(Y)=tilde(c)_2|det(tilde(Y))|^(alpha-n) exp(-tr(tilde(Y)))upright(d)tilde(Y) $]

其中，$Y=Y'>O$ 是实正定矩阵，$tilde(Y)=tilde(Y)^ast>O$ 是厄米正定矩阵。这里的 $alpha$ 是一个自由参数，可能具有某些物理解释。

$n times n$ 正定矩阵 $Y$ 总可以写成 $Y=Y_1Y_1'$，其中 $Y_1$ 是秩为 $n$ 的 $n times n_1$ 矩阵，$n <= n_1$；$n_1$ 可以等于 $n$，或者 $Y_1$ 也可以是方阵。此外，当 $Y$ 为正定矩阵或 $tilde(Y)$ 为厄米正定矩阵时，$Y_1$ 可以是 $Y$ 的平方根，因为此时平方根可以唯一确定。因此，$Y$ 和 $tilde(Y)$ 的密度中的指数可以与 Fortin 等（2016）、Haba 等（2023）以及 Fortin 等（2020）中相应密度的指数具有完全相同的结构。

但是，在 Fortin 等（2016）、Haba 等（2023）以及 Fortin 等（2020）中，这些密度是高斯形式，而在上式（7.2）中，$Y$ 和 $tilde(Y)$ 的密度是实矩阵变量伽马密度和复矩阵变量伽马密度。归一化常数 $c_2$ 和 $tilde(c)_2$ 如下：
$c_2=1/Gamma_n(alpha)$，$Re(alpha)>(n-1)/2$；
$tilde(c)_2=1/tilde(Gamma)_n(alpha)$，$Re(alpha)>n-1$。
其中，$Re(dot)$ 表示 $dot$ 的实部，而 $Gamma_n(alpha)$ 和 $tilde(Gamma)_n(alpha)$ 分别是如下定义的实矩阵变量伽马函数和复矩阵变量伽马函数：

#eqn("7.3")[$ Gamma_n(alpha) &= cases( pi^(n(n-1)/4) Gamma(alpha) Gamma(alpha-1/2) dots.c Gamma(alpha-(n-1)/2) & quad Re(alpha)>(n-1)/2, integral_(Z>O) |Z|^(alpha-(n+1)/2) exp(-tr(Z)) upright(d)Z & quad "otherwise" ) \ tilde(Gamma)_n(alpha) &= cases( pi^(n(n-1)/2) Gamma(alpha) Gamma(alpha-1) dots.c Gamma(alpha-n+1) & quad Re(alpha)>n-1, integral_(tilde(Z)>O) |det(tilde(Z))|^(alpha-n) exp(-tr(tilde(Z))) upright(d)tilde(Z) & quad Re(alpha)>n-1 ) $]

== 7.3 $U$ 的密度推导

令 $Y^(1/2)$ 为正定矩阵 $Y>O$ 的正定平方根。现在，如果将式（7.1）中的 $X$ 按 $X Y^(-1/2)$ 进行缩放，那么当 $Y$ 是 $X$ 的每一行的相关矩阵时，这种缩放将使 $X$ 的各行不再相关。因此，在物理情形中，如果各行很可能存在相关性，那么可以使用适当的缩放矩阵，即相关矩阵的逆矩阵的平方根，将它们变为无相关。对于上述缩放后的 $X X'$，即 $(X Y^(-1/2))(X Y^(-1/2))'$，其中的 $B^(-1)$ 在当前讨论中对应于 $Y$。采用适当的缩放矩阵后，$X X'$ 变为
$(X Y^(-1/2))(X Y^(-1/2))'=X Y^(-1)X'$在复数情形中也有类似变化。因此，我们的轻中微子质量矩阵 $U=X Y^(-1)X'$ 在缩放模型中具有恰当的解释，例如使各行变为无相关等。

我们的目的是推导 $U$ 的密度。为此，我们需要作出以下假设之一：假设 $X$ 和 $Y$ 相互独立，此时 $X$ 和 $Y$ 的联合密度为乘积 $f_1(X)f_2(Y)$；或者假设 $f_1(X)$ 是条件密度，即对于每一个给定的 $Y$，$X$ 都具有式（7.1）中的矩阵变量高斯密度，而 $f_2(Y)$ 是 $Y$ 的边缘密度，此时联合密度同样为乘积 $f_1(X)f_2(Y)$。我们将假设，对于每一个给定的 $Y$，$f_1(X)$ 是 $X$ 的条件密度，并推导
$U=X Y^(-1)X'$ 以及 $tilde(U)=tilde(X)tilde(Y)^(-1)tilde(X)^ast$ 的密度。

在我们的记号中，实数情形下轻中微子质量矩阵为 $U=-X Y^(-1)X'$，复数情形下为 $tilde(U)=-tilde(X)tilde(Y)^(-1)tilde(X)^ast$。先考虑实数情形。忽略符号后，由于 $Y$ 是实对称正定矩阵，$U$ 可以写成
$U=(X Y^(-1/2))(X Y^(-1/2))'$令 $Z=X Y^(-1/2)$，从而 $X=Z Y^(1/2)$。对于固定的 $Y$，根据引理 7.1，有
$upright(d)X=|Y|^(p/2)upright(d)Z$，并且 $U=Z Z'$。

$X$ 和 $Y$ 的联合密度等于给定 $Y$ 时 $X$ 的条件密度乘以 $Y$ 的边缘密度。也就是说，记联合密度为 $f(X,Y)$，则有

$f(X,Y)upright(d)X and upright(d)Y
=c_1c_2|Y|^(alpha-(n+1)/2) exp(-tr(Z Y Z')) exp(-tr(Y)) |Y|^(p/2)upright(d)Z and upright(d)Y$

以及

$f(X,Y)upright(d)X and upright(d)Y
=c_1c_2|Y|^(alpha+p/2-(n+1)/2)
 exp(-tr[Y(I_n+Z'Z)])upright(d)Z and upright(d)Y$。

但是，
$tr(Y+Z Y Z')=tr(Y(I_n+Z'Z))=tr[(I_n+Z'Z)^(1/2)Y(I_n+Z'Z)^(1/2)]$
尽管 $Z'Z$ 是奇异的半正定矩阵，但由于存在单位矩阵 $I=I_n$，我们可以令 $I_n+Z'Z$ 为正定矩阵，因此可以取 $I_n+Z'Z$ 的正定平方根。现在，我们可以利用式（7.3）中的实矩阵变量伽马函数对 $Y$ 积分，即

$integral_(Y>O)|Y|^(p/2+alpha-(n+1)/2) exp(-tr[(I_n+Z'Z)^(1/2)Y(I_n+Z'Z)^(1/2)]) upright(d)Y
=Gamma_n(alpha+p/2)|I_n+Z'Z|^(-(alpha+p/2))$，
其中 $Re(alpha)>(n-1)/2$。

不过，我们可以将 $|I_n+Z'Z|$ 用 $p times p$ 实正定矩阵 $Z Z'$ 表示。考虑以下行列式，并以其子矩阵的两种不同方式展开；记该行列式为 $eta$：

#eqn("7.4")[$ eta &= |mat(I_p,-Z;Z',I_n)| = |I_p| |I_n-Z'I_p^(-1)(-Z)| = |I_p| |I_n+Z'Z| = |I_n+Z'Z| \ &= |I_n| |I_p-(-Z)I_n^(-1)Z'| = |I_n| |I_p+Z Z'| = |I_p+Z Z'| arrow.r |I_n+Z'Z|=|I_p+Z Z'|. $]

因此，记 $Z$ 的密度为 $g(Z)$，其形式如下：

#eqn("7.5")[$ g(Z) upright(d)Z = c_1 c_2 Gamma_n(alpha+p/2) |I_p+Z Z'|^(-(alpha+p/2)) upright(d)Z $]

沿着与实数情形平行的步骤，在复数情形中得到相应的结果，记为 $tilde(g)(tilde(Z))$：

#eqn("7.6")[$ tilde(g)(tilde(Z))upright(d)tilde(Z) =tilde(c)_1 tilde(c)_2 tilde(Gamma)_n(alpha+p) |det(I+tilde(Z) tilde(Z)^ast)|^(-(alpha+p)) upright(d)tilde(Z) $]

我们的矩阵为 $U=Z Z'$。我们可以利用 Mathai（1997）中的以下结果，从 $Z Z'$ 的密度得到 $U=Z Z'$ 的密度。该结果将作为一个引理陈述。引理 5.1 中也给出了这一结果。为便于查阅，下面再次给出该引理。

*引理 7.2* 设 $X=(x_(j k))$ 是实数域中的 $p times q$ 矩阵，$p <= q$，秩为 $p$，其中 $x_(j k)$ 是互不相同的实标量变量。令 $S=X X'$。经过包含正对角元下三角矩阵和唯一半正交矩阵的变换，并对与半正交矩阵相对应的微分元素积分后，有如下 $upright(d)X$ 与 $upright(d)S$ 之间的关系：
$upright(d)X=(pi^(p q/2))/(Gamma_p(q/2)) |S|^(q/2-(p+1)/2) upright(d)S$
在相应的复数情形中，设 $tilde(X)$ 是复数域中的 $p times q$ 矩阵，$p <= q$，其元素为互不相同的复标量。令 $tilde(S)=tilde(X)tilde(X)^ast$。经过包含实正对角元下三角矩阵和唯一半酉矩阵的变换，并对与半酉矩阵相对应的微分元素积分后，有如下关系：
$upright(d) tilde(X) = (pi^(p q))/(tilde(Gamma)_p(q)) abs(det(tilde(S)))^(q-p) upright(d) tilde(S).$

借助引理 7.2，我们可以将式（7.5）中 $Z Z'$ 的密度转化为 $U = Z Z'$ 的密度，记为 $g_1(U)$。由于变量从一个 $p times n$ 矩阵变为一个 $p times p$ 矩阵，归一化常数也会改变。因此可以写成

#eqn("7.7")[$ g_1(U) upright(d) U = c abs(U)^(n/2-(p+1)/2) abs(I+U)^(-(alpha+p/2)) upright(d) U $]

其中 $Re(alpha) > (n-1)/2$，$n > p-1$，$c$ 为相应的归一化常数。$g_1(U)$ 是一个实矩阵变量二型贝塔密度，其参数为 $(n/2, alpha+(p-n)/2)$。

因此，实数情形的归一化常数记为 $c$，复数情形的归一化常数记为 $tilde(c)$，它们分别为

#eqn("7.8")[$ c = (Gamma_p(n/2) Gamma_p(alpha+p/2-n/2))/(Gamma_p(alpha+p/2)), quad Re(alpha)>(n-1)/2, quad tilde(c) = (tilde(Gamma)_p(n) tilde(Gamma)_p(alpha+p-n))/(tilde(Gamma)_p(alpha+p)), quad Re(alpha)>n-1. $]

它们分别由实矩阵变量和复矩阵变量 $p times p$ 二型贝塔密度得到。采用与实数情形类似的步骤，可得复数情形中相应的密度 $tilde(g)_1(tilde(U))$，当 $Re(alpha)>n-1$ 时为

#eqn("7.9")[$ tilde(g)_1(tilde(U)) upright(d) tilde(U) = tilde(c) abs(det(tilde(U)))^(alpha-p) abs(det(I+tilde(U)))^(-(alpha+n)) upright(d) tilde(U) $]

其中 $tilde(c)$ 由式（7.8）给出。

== 7.4 按特征值表示的密度

由式（7.7），$p times p$ 实正定矩阵 $U$ 具有实矩阵变量二型贝塔密度，其参数为 $(n/2, alpha+p/2-n/2)$，且 $Re(alpha)>n/2-p/2+(p-1)/2=(n-1)/2$。因此，其密度为

#eqn("7.10")[$ g_1(U) upright(d) U = (Gamma_p(alpha+p/2))/(Gamma_p(n/2) Gamma_p(alpha+p/2-n/2)) abs(U)^(n/2-(p+1)/2) abs(I+U)^(-(alpha+p/2)) upright(d) U $]

其中 $Re(alpha)>(n-1)/2$。相应的复数域密度如下，其中 $tilde(U)$ 是厄米正定矩阵，$abs(det(tilde(U)))$ 表示 $tilde(U)$ 的行列式的绝对值：

#eqn("7.11")[$ tilde(g)_1(tilde(U)) upright(d) tilde(U) = (tilde(Gamma)_p(alpha+p))/(tilde(Gamma)_p(n) tilde(Gamma)_p(alpha+p-n)) abs(det(tilde(U)))^(n-p) abs(det(I+tilde(U)))^(-(alpha+p)) upright(d) tilde(U) $]

当 $Re(alpha)>n-1$ 时成立。我们可以对 $U$ 和 $tilde(U)$ 作变换，并将密度写成它们的特征值形式。若 $mu_j$ 是 $U$ 的一个特征值，则 $0<mu_j<infinity$，$j=1, ..., p$。$tilde(U)$ 的特征值也有类似性质。为方便起见，我们将 $U$ 和 $tilde(U)$ 转换为相应的一型贝塔形式。考虑变换

$V = (I+U)^(-1/2) U (I+U)^(-1/2), quad tilde(V) = (I+tilde(U))^(-1/2) tilde(U) (I+tilde(U))^(-1/2).$

于是，$V$ 和 $tilde(V)$ 都是具有相同参数的 $p times p$ 矩阵变量一型贝塔分布，参见 Mathai（1997）；Mathai 等（2022）。分别将 $V$ 和 $tilde(V)$ 的密度记为 $g_2(V)$ 和 $tilde(g)_2(tilde(V))$。那么，

#eqn("7.12")[$ g_2(V) upright(d) V = (Gamma_p(alpha+p/2))/(Gamma_p(n/2) Gamma_p(alpha+p/2-n/2)) abs(V)^(n/2-(p+1)/2) abs(I-V)^(alpha+p/2-n/2-(p+1)/2) upright(d) V $]

以及

#eqn("7.13")[$ tilde(g)_2(tilde(V)) upright(d) tilde(V) = (tilde(Gamma)_p(alpha+p))/(tilde(Gamma)_p(n) tilde(Gamma)_p(alpha+p-n)) abs(det(tilde(V)))^(n-p) abs(det(I-tilde(V)))^(alpha-n) upright(d) tilde(V) $]

分别适用于实数情形的 $Re(alpha)>(n-1)/2$ 和相应复数情形的 $Re(alpha)>n-1$。

若 $lambda_j$ 是 $V$ 的一个特征值，则 $lambda_j=mu_j/(1+mu_j) arrow.r mu_j=lambda_j/(1-lambda_j)$，其中 $0<lambda_j<1$，$0<mu_j<infinity$，$j=1, ..., p$。设 $Q$ 是一个唯一的 $p times p$ 正交矩阵，满足 $Q Q'=I$、$Q'Q=I$，且 $Q'V Q="diag"(lambda_1, ..., lambda_p)$，其中 $1>lambda_1>lambda_2>...>lambda_p>0$。相应地，设 $tilde(Q)$ 是一个唯一的酉矩阵，满足 $tilde(Q) tilde(Q)^ast=I$、$tilde(Q)^ast tilde(Q)=I$，且 $tilde(Q)^ast tilde(V) tilde(Q)="diag"(lambda_1, ..., lambda_p)$。其中 $tilde(Q)^ast$ 表示 $tilde(Q)$ 的共轭转置。

当 $lambda_j$ 是实标量变量时，我们可以假设 $P r(lambda_i=lambda_j, i != j)=0$，即几乎必然成立。因此，不失一般性，我们假设 $lambda_j$ 互不相同，且 $1>lambda_1>...>lambda_p>0$。注意，厄米矩阵的特征值也是实数，因此 $V$ 和 $tilde(V)$ 的特征值均为实数，并用相同的符号 $lambda_j$ 表示。此外，$Q'V Q=D="diag"(lambda_1, ..., lambda_p)$，因此 $V=Q D Q'$、$abs(V)=lambda_1 ... lambda_p$，且 $abs(I-V)=product_(j=1)^p (1-lambda_j)$。将 $V$ 变换为其特征值时，实数和复数情形中都会出现因子 $product_(i<j)(lambda_i-lambda_j)$，参见 Mathai（1997）；Mathai 等（2022）。

若分别用 $upright(d)G$ 和 $upright(d)tilde(G)$ 表示与 $Q$ 和 $tilde(Q)$ 对应的微分元素，则根据 Mathai（1997）；Mathai 等（2022），$G=Q'(upright(d)Q)$、$tilde(G)=tilde(Q)(upright(d)tilde(Q))$。例如，$(upright(d)Q)$ 是 $Q$ 中微分组成的矩阵。对 $upright(d)G$ 和 $upright(d)tilde(G)$ 的积分结果如下，列为引理，参见 Mathai（1997）；Mathai 等（2022）：

引理 7.3 对于上述定义的 $G$、$upright(d)G$、$tilde(G)$ 和 $upright(d)tilde(G)$，有

$integral upright(d)G = pi^(p^2/2)/(Gamma_p((p+1)/2)), quad integral upright(d)tilde(G) = pi^(p(p-1))/(tilde(Gamma)_p(p)).$

我们来验证 $p=2,3$ 时该引理是否成立。对于一个 $p times p$ 实正定矩阵 $X$，由实矩阵变量伽马积分可得

$integral_(X>O) abs(X)^(alpha-(p+1)/2) exp(-upright(tr)(X)) upright(d)X = Gamma_p(alpha), quad Re(alpha)>(p-1)/2.$

在复数情形中，设 $p times p$ 矩阵 $tilde(X)$ 为厄米正定矩阵。由复矩阵变量伽马积分可得

$integral_(tilde(X)>O) abs(det(tilde(X)))^(alpha-p) exp(-upright(tr)(tilde(X))) upright(d)tilde(X) = tilde(Gamma)_p(alpha), quad Re(alpha)>p-1.$

考虑实数和复数情形中的积分，分别取实数情形的 $alpha=(p+1)/2$，以及复数情形的 $alpha=p$。于是，

$integral_(X>O) exp(-upright(tr)(X)) upright(d)X = Gamma_p((p+1)/2), quad integral_(tilde(X)>O) exp(-upright(tr)(tilde(X))) upright(d)tilde(X) = tilde(Gamma)_p(p).$

若进行涉及正交矩阵 $Q$ 的唯一正交变换，则在实数情形中，

$Gamma_p((p+1)/2) = integral_D product_(i<j)(lambda_i-lambda_j) exp(-upright(tr)(D)) upright(d)D integral_Q upright(d)G, quad integral_Q upright(d)G = pi^(p^2/2)/(Gamma_p(p/2)),$

在相应的复数情形中，

$tilde(Gamma)_p(p) = integral_D product_(i<j)(lambda_i-lambda_j)^2 exp(-upright(tr)(D)) upright(d)D integral_(tilde(Q)) upright(d)tilde(G) = pi^(p(p-1))/(tilde(Gamma)_p(p)).$

于是，在实数情形且 $p=2$ 时，$Gamma_p((p+1)/2)=Gamma_2(3/2)=pi/2$。并且，

$pi^(p^2/2)/(Gamma_p(p/2)) = pi^(p^2/2)/(Gamma_2(1)) = pi.$

现在用右侧的量除以 $Gamma_p((p+1)/2)$，结果为 $1/2$。接下来，考虑实数情形下 $p=2$ 时对 $D$ 的积分。令 $u_1=lambda_1-lambda_2$。则

$integral_D (lambda_1-lambda_2) exp(-(lambda_1+lambda_2)) upright(d)D = integral_(u_1=0)^infinity u_1 exp(-u_1) upright(d)u_1 integral_(lambda_2=0)^infinity exp(-2 lambda_2) upright(d)lambda_2 = 1/2.$

因此，实数情形下 $p=2$ 时，引理 4.1 得到验证。现在考虑实数情形下 $p=3$ 的情况。左侧的量为 $Gamma_p((p+1)/2)=Gamma_3(2)=pi^2/2$。并且，

$pi^(p^2/2)/(Gamma_p(p/2)) = pi^(9/2)/(Gamma_3(3/2)) = 2 pi^2.$

于是，$Gamma_p((p+1)/2)/[pi^(p^2/2)/Gamma_p(p/2)] = (pi^2/2)/(2 pi^2)=1/4$。现在考虑对 $D$ 的积分。令 $u_1=lambda_1-lambda_2$、$u_2=lambda_2-lambda_3$、$u_3=lambda_3$。于是，
$integral_D (lambda_1-lambda_2)(lambda_1-lambda_3)(lambda_2-lambda_3)e^(-(lambda_1+lambda_2+lambda_3)) upright(d)D \
= integral_0^infinity integral_0^infinity integral_0^infinity u_1(u_1+u_2)u_2 e^(-(u_1+2u_2+3u_3)) upright(d)u_1 and upright(d)u_2 and upright(d)u_3 $

因此，实数情形下 $p=3$ 的结果得到了验证。现在考虑复数情形。左侧的量为 $tilde(Gamma)_p(p)=tilde(Gamma)_2(2)=pi^((p(p-1))/(2))Gamma(2)Gamma(1)=pi$，当 $p=2$ 时为 $pi$，当 $p=3$ 时为 $2pi^3$。右侧的量 $[pi^(p(p-1))/tilde(Gamma)_p(p)]$ 在 $p=2$ 时为 $pi$，在 $p=3$ 时为 $pi^3/2$。现在用左侧的量除以右侧的量，得到：当 $p=2$ 时 $pi/pi=1$，当 $p=3$ 时 $(2pi^3)/(pi^3/2)=4$。现在考虑复数情形下对 $D$ 的积分。和之前一样，令 $u_1=lambda_1-lambda_2$，$u_2=lambda_2-lambda_3$。于是，当 $p=2$ 时，

$integral_D (lambda_1-lambda_2)^2 e^(-(u_1+2lambda_2)) upright(d)u_1 and upright(d)lambda_2 \
= integral_0^infinity integral_0^infinity u_1^2 e^(-(u_1+2lambda_2)) upright(d)u_1 and upright(d)lambda_2=1 $

因此，$p=2$ 时的结果得到了验证。现在考虑 $p=3$：

$integral_0^infinity integral_0^infinity integral_0^infinity u_1^2(u_1+u_2)^2u_2^2 e^(-(u_1+2u_2+3lambda_3)) upright(d)u_1 and upright(d)u_2 and upright(d)lambda_3 \
= integral_0^infinity e^(-3lambda_3) upright(d)lambda_3 [integral_0^infinity integral_0^infinity (u_1^4u_2^2+2u_1^3u_2^3+u_1^2u_2^4)e^(-u_1-2u_2) upright(d)u_1 and upright(d)u_2] $

因此，复数情形下 $p=3$ 的结果得到了验证。$lambda_1, dots, lambda_p$ 的联合密度如下：实数情形下记为 $g_3(D)$，复数情形下记为 $tilde(g)_3(D)$：

#eqn("7.14")[$ g_3(D) upright(d)D &= (Gamma_p(alpha+p/2))/(Gamma_p(n/2)Gamma_p(alpha+p/2-n/2)) pi^(p^2/2)/Gamma_p(p/2) product_(i<j)(lambda_i-lambda_j) \ & times product_(j=1)^p lambda_j^(n/2-(p+1)/2) product_(j=1)^p (1-lambda_j)^(alpha-(n-1)/2) upright(d)D \ tilde(g)_3(D) upright(d)D &= (tilde(Gamma)_p(alpha+p))/(tilde(Gamma)_p(n)tilde(Gamma)_p(alpha+p-n)) pi^(p(p-1))/tilde(Gamma)_p(p) product_(i<j)(lambda_i-lambda_j)^2 \ & times product_(j=1)^p lambda_j^(n-p) product_(j=1)^p (1-lambda_j)^(alpha-n) upright(d)D $]

#eqn("7.15")[$ g_3(D) upright(d)D &= (Gamma_p(alpha+p/2))/(Gamma_p(n/2)Gamma_p(alpha+p/2-n/2)) pi^(p^2/2)/Gamma_p(p/2) product_(i<j)(lambda_i-lambda_j) \ & times product_(j=1)^p lambda_j^(n/2-(p+1)/2) product_(j=1)^p (1-lambda_j)^(alpha-(n-1)/2) upright(d)D \ tilde(g)_3(D) upright(d)D &= (tilde(Gamma)_p(alpha+p))/(tilde(Gamma)_p(n)tilde(Gamma)_p(alpha+p-n)) pi^(p(p-1))/tilde(Gamma)_p(p) product_(i<j)(lambda_i-lambda_j)^2 \ & times product_(j=1)^p lambda_j^(n-p) product_(j=1)^p (1-lambda_j)^(alpha-n) upright(d)D $]


在 $p times p$ 矩阵情形下，实数情形中的 $product_(i<j)(lambda_i-lambda_j)$ 和复数情形中的 $product_(i<j)(lambda_i-lambda_j)^2$ 可以用范德蒙德行列式表示：

$ product_(i<j)(lambda_i-lambda_j)
= |mat(lambda_1^(p-1), lambda_1^(p-2), dots, lambda_1, 1;
lambda_2^(p-1), lambda_2^(p-2), dots, lambda_2, 1;
dots, dots, dots, dots, dots;
lambda_p^(p-1), lambda_p^(p-2), dots, lambda_p, 1)|
= A=(a_(i j)), a_(i j)=lambda_i^(p-j) $

对所有 $i$ 和 $j$ 均成立。现在使用行列式的一般展开式。令 $K=(k_1, dots, k_p)$，其中 $k_1, dots, k_p$ 是 $1,2, dots,p$ 的一个给定排列，则有：

$|A|=sum_K (-1)^(rho_K)a_(1k_1) dots a_(p k_p)
=sum_K (-1)^(rho_K)lambda_1^(p-k_1)lambda_2^(p-k_2) dots lambda_p^(p-k_p)$

这里，$rho_K$ 是将 $(k_1, dots, k_p)$ 变为自然顺序 $(1,2, dots,p)$ 所需的换位次数。因此，若 $rho_K$ 为奇数，系数为 $-1$；若 $rho_K$ 为偶数，系数为 $+1$。例如，$p=3$ 时，可能的排列为 $(1,2,3),(1,3,2),(2,3,1),(2,1,3),(3,1,2),(3,2,1)$。共有 $3!=6$ 项。一般情况下共有 $p!$ 项。例如，对于序列 $(1,2,3)$，有 $k_1=1,k_2=2,k_3=3 arrow.r rho_K=0$，对应的符号为 $+1$。对于 $(1,3,2)$，有 $k_1=1,k_2=3,k_3=2$。将其变为自然顺序 $(1,2,3)$ 需要一次换位，因此 $rho_K=1$，对应的符号为 $-1$，其余情况依此类推。在复数情形下，

$ product_(i<j)(lambda_i-lambda_j)^2=|A|^2=|A A'|=|A'A| $

令 $A'=[beta_1,beta_2,dots,beta_p]$，其中 $beta_j$ 是 $A'$ 的第 $j$ 列，$beta_j'=[lambda_j^(p-1),lambda_j^(p-2),dots,lambda_j,1]$，$j=1,dots,p$。令 $A'A=B=(b_(i j))$，其中 $b_(i j)=sum_(r=1)^p lambda_r^(2p-(i+j))$。于是，

$ product_(i<j)(lambda_i-lambda_j)^2=|B|=|A'A|=sum_K (-1)^(rho_K)b_(1k_1)b_(2k_2) dots b_(p k_p) $

其中

$b_(1k_1)=lambda_1^(2p-(1+k_1))+lambda_2^(2p-(1+k_1))+dots+lambda_p^(2p-(1+k_1)) \
b_(2k_2)=lambda_1^(2p-(2+k_2))+lambda_2^(2p-(2+k_2))+dots+lambda_p^(2p-(2+k_2)) \
dots = dots \
b_(p k_p)=lambda_1^(2p-(p+k_p))+lambda_2^(2p-(p+k_p))+dots+lambda_p^(2p-(p+k_p))$

令

#eqn("7.16")[$ b_(1k_1)b_(2k_2) dots b_(p k_p)=sum_(r_1,dots,r_p) lambda_1^(r_1) dots lambda_p^(r_p) $]

实数情形下，$lambda_1,dots,lambda_p$ 的联合密度如下：

#eqn("7.17")[$ g_3(D) upright(d)D &= (Gamma_p(alpha+p/2))/(Gamma_p(n/2)Gamma_p(alpha+p/2-n/2)) pi^(p^2/2)/Gamma_p(p/2) product_(j=1)^p lambda_j^(n/2-(p+1)/2) product_(j=1)^p (1-lambda_j)^(alpha-(n-1)/2) \ & times (sum_K (-1)^(rho_K)lambda_1^(p-k_1)lambda_2^(p-k_2) dots lambda_p^(p-k_p)) upright(d)D \ &= (Gamma_p(alpha+p/2))/(Gamma_p(n/2)Gamma_p(alpha+p/2-n/2)) pi^(p^2/2)/Gamma_p(p/2) sum_K (-1)^(rho_K)lambda_1^(m_1) dots lambda_p^(m_p) product_(j=1)^p (1-lambda_j)^(alpha-(n-1)/2) upright(d)D $]

其中，$Re(alpha)>(n-1)/2$，且 $m_j=n/2-(p+1)/2+p-k_j$。

复数情形下，

#eqn("7.18")[$ tilde(g)_3(D) upright(d)D=(tilde(Gamma)_p(alpha+p))/(tilde(Gamma)_p(n)tilde(Gamma)_p(alpha+p-n)) pi^(p(p-1))/tilde(Gamma)_p(p) sum_K (-1)^(rho_K)lambda_1^(m_1) dots lambda_p^(m_p) product_(j=1)^p (1-lambda_j)^(alpha-n) upright(d)D $]

其中，$Re(alpha)>n-1$，且 $m_j=n-p+r_j$，$r_j$ 在式（7.16）中定义。因此，在式（7.17）和（7.18）中，我们对 $j=1,dots,p$ 使用相同的记号 $m_j$ 表示 $lambda_j$ 的指数，但需注意，实数情形下 $m_j=n/2-(p+1)/2+p-k_j$，而复数情形下 $m_j=n-p+r_j$。此外，为简便起见，实数和复数情形下的特征值联合密度都可以写成：

#eqn("7.19")[$ g_3(D) upright(d)D &= c sum_K (-1)^(rho_K)lambda_1^(m_1) dots lambda_p^(m_p)(1-lambda_1)^gamma dots (1-lambda_p)^gamma upright(d)D \ tilde(g)_3(D) upright(d)D &= tilde(c) sum_K (-1)^(rho_K)lambda_1^(m_1) dots lambda_p^(m_p)(1-lambda_1)^gamma dots (1-lambda_p)^gamma upright(d)D $]

#eqn("7.20")[$ g_3(D) upright(d)D &= c sum_K (-1)^(rho_K)lambda_1^(m_1) dots lambda_p^(m_p)(1-lambda_1)^gamma dots (1-lambda_p)^gamma upright(d)D \ tilde(g)_3(D) upright(d)D &= tilde(c) sum_K (-1)^(rho_K)lambda_1^(m_1) dots lambda_p^(m_p)(1-lambda_1)^gamma dots (1-lambda_p)^gamma upright(d)D $]

其中，实数情形下

$m_j=n/2-(p+1)/2+p-k_j,quad gamma=alpha-(n-1)/2,quad c=(Gamma_p(alpha+p/2))/(Gamma_p(n/2)Gamma_p(alpha+p/2-n/2)) pi^(p^2/2)/Gamma_p(p/2),quad j=1,dots,p$

复数情形下

$m_j=n-p+r_j,quad gamma=alpha-n,quad tilde(c)=(tilde(Gamma)_p(alpha+p))/(tilde(Gamma)_p(n)tilde(Gamma)_p(alpha+p-n)) pi^(p(p-1))/tilde(Gamma)_p(p),quad j=1,dots,p$

其中 $r_j$ 在式（7.16）中定义。由于我们对实数和复数情形的特征值联合密度采用了相同的记号表示， both?
在这种形式下，我们可以采用相同的步骤，求得最大特征值、最小特征值等的密度。要得到最小特征值的密度，需要对 $lambda_1, ..., lambda_(p-1)$ 积分。类似地，要得到最大特征值 $lambda_1$ 的密度，需要对 $lambda_p, ..., lambda_2$ 积分。在复数情形中，$m_j$（$j = 1, ..., p$）始终为正整数。因此，可以通过分部积分消去因子 $lambda_j^(m_j)$。但是，如果 $m_j$ 较大或中等偏大，那么最终表达式虽然是有限和，却会很繁杂。同样，在实数或复数情形中，当 $m_j$ 或 $gamma$ 为正整数时，分部积分将消去相应因子 $lambda_j^(m_j)$ 或 $(1 - lambda_j)^gamma$。不过，当参数 $m_j$ 或 $gamma$ 较大或中等偏大时，表达式可能会变得繁杂。因此，我们将考虑适用于实数和复数情形的级数展开。当参数为正整数时，这些级数会终止为有限和。由于 $0 < lambda_j < 1$，即使级数是无穷级数，也会很快收敛。

== 7.5 式（7.19）中最大特征值 $lambda_1$ 的精确边缘函数

对于实数和复数情形，无论 $gamma$ 是否为正整数，我们都展开 $(1 - lambda_j)^gamma$，以得到一种方便的表示。注意，

$ (1 - lambda_p)^gamma = sum_(t_p=0)^infinity ((-gamma)_(t_p))/(t_p!) lambda_p^(t_p) $

例如，记号 $(a)_m = a(a + 1) ... (a + m - 1)$、$(a)_0 = 1$，其中 $a != 0$，称为波赫哈默尔符号。当 $gamma$ 为正整数时，这将是有限和。现在，我们从 $lambda_p$ 开始积分。

$ integral_(lambda_p=0)^(lambda_(p-1)) lambda_p^(m_p) (1 - lambda_p)^gamma upright(d) lambda_p = sum_(t_p=0)^infinity ((-gamma)_(t_p))/(t_p!) 1/(m_p + t_p + 1) lambda_(p-1)^(m_p + t_p + 1). $

现在，将其乘以 $lambda_(p-1)^(m_(p-1)) (1 - lambda_(p-1))^gamma$，并对 $lambda_(p-1)$ 从 $0$ 积分到 $lambda_(p-2)$，依此类推。最终形式记为 $f_1(lambda_1)$，它是对应于最大特征值 $lambda_1$ 的边缘函数。即，

$ f_1(lambda_1) = sum_(t_p=0)^infinity ((-gamma)_(t_p))/(t_p!) 1/(m_p + t_p + 1) sum_(t_(p-1)=0)^infinity ((-gamma)_(t_(p-1)))/(t_(p-1)!) 1/(m_p + m_(p-1) + t_p + t_(p-1) + 2) ... \
times sum_(t_2=0)^infinity ((-gamma)_(t_2))/(t_2!) 1/(m_p + ... + m_2 + t_p + ... + t_2 + (p - 1)) lambda_1^(m_p + ... + m_1 + t_p + ... + t_2 + (p - 1)) (1 - lambda_1)^gamma, $

其中 $0 <= lambda_1 <= 1$；在其他范围内为零。现在，将式（7.17）和式（7.18）中的其余因子并入，即可得到 $lambda_1$ 的边缘密度。

== 7.6 最小特征值 $lambda_p$ 的精确边缘函数

在复数情形中，对所有 $j$，$m_j$ 都是正整数；在实数情形中，$m_j$ 则为正整数或半整数。由于我们从满足 $lambda_2 < lambda_1 < 1$ 的 $lambda_1$ 开始积分消去，为方便起见，可写为

$ lambda_1^(m_1) = [1 - (1 - lambda_1)]^(m_1) = sum_(t_1=0)^infinity ((-m_1)_(t_1))/(t_1!) (1 - lambda_1)^(t_1). $

于是，

$ integral_(lambda_1=lambda_2)^1 lambda_1^(m_1) (1 - lambda_1)^gamma upright(d) lambda_1 = sum_(t_1=0)^infinity ((-m_1)_(t_1))/(t_1!) integral_(lambda_1=lambda_2)^1 (1 - lambda_1)^(gamma + t_1) upright(d) lambda_1 \
= sum_(t_1=0)^infinity ((-m_1)_(t_1))/(t_1!) 1/(gamma + t_1 + 1) (1 - lambda_2)^(gamma + t_1 + 1). $

现在，将其乘以 $lambda_2^(m_2) (1 - lambda_2)^gamma$，并对 $lambda_2$ 积分消去，依此类推。最终结果记为 $f_p(lambda_p)$，如下所示：

$ f_p(lambda_p) = sum_(t_1=0)^infinity ((-m_1)_(t_1))/(t_1!) 1/(gamma + t_1 + 1) sum_(t_2=0)^infinity ((-m_2)_(t_2))/(t_2!) 1/(2 gamma + t_1 + t_2 + 2) ... \
times sum_(t_(p-1)=0)^infinity ((-m_(p-1))_(t_(p-1)))/(t_(p-1)!) 1/((p - 1) gamma + t_1 + ... + t_(p-1) + (p - 1)) \
times lambda_p^(m_p) (1 - lambda_p)^(p gamma + t_1 + ... + t_(p-1) + (p - 1)), 0 <= lambda_p <= 1 $

将其乘以式（7.17）和式（7.18）中的其余因子，即得到最小特征值 $lambda_p$ 的边缘密度。注意，若要计算任意 $lambda_s$ 的边缘密度，则需对 $lambda_1, ..., lambda_(s-1), lambda_p, ..., lambda_(s+1)$ 积分消去。然后乘以式（7.17）和式（7.18）中的其余因子。对 $lambda_1, ..., lambda_(s-1)$ 积分消去，可得到 $lambda_s, ..., lambda_p$ 的联合边缘函数，依此类推。

== 参考文献

#reflist[
  #refitem(1)[Deppisch, F.F.: A Modern Introduction to Neutrino Physics, Morgan & Claypool Publishers. San Rafael, CA, USA (2019)]
  #refitem(2)[Fortin, J.-F., Giasson, N., Marleau, L., Pelletier-Dumont, J.: Mellin transform approach to rephasing invariants. Phys. Rev. D 102, 036001 (2020)]
  #refitem(3)[Fortin, J.-F., Glasson, N., Marleau, L.: Probability density function for neutrino masses and mixings. Phys. Rev. D 94, 115004-1–11500-13 (2016)]
  #refitem(4)[Haba, N., Shimizu, Y., Yamada, T.: Neutrino mass square ratio and neutrinoless double-beta decay in random neutrino mass matrices. Prog. Theor. Phys. 023B07 (2023)]
  #refitem(5)[Haba, N., Murayama, H.: Anarchy and hierarchy. Phys. Rev. D 63, 053010 (2001). arXiv:hep-ph/0009174]
  #refitem(6)[Haubold, H.J., Mathai, A.M.: Does Super Kamiokande Observe Lévy Flights of Solar Neutrinos? (2024). https://doi.org/10.48550/arXiv.2405.11057]
  #refitem(7)[Mathai, A.M.: Jacobians of Matrix Transformations and Functions of Matrix Arguments. World Scientific, New York (1997)]
  #refitem(8)[Mathai, A.M., Haubold, H.J.: Erdélyi-Kober Fractional Calculus from a Statistical Perspective, Inspired by Solar Neutrino Physics, Springer Briefs in Mathematical Physics 31. Springer Nature, Singapore (2018)]
  #refitem(9)[Mathai, A.M., Provost, S.B., Haubold, H.J.: Multivariate Statistical Analysis in the Real and Complex Domains. Springer Nature, Switzerland (2022)]
  #refitem(10)[Oberauer, L., Ianni, A., Serenelli, A.: Solar Neutrino Physics: The Interplay between Particle Physics and Astronomy. Wiley-VCH, Weinheim, Germany (2020)]
  #refitem(11)[Scafetta, N.: Fractal and Diffusion Entropy Analysis of Time Series. Theory, concepts, applications and computer codes for studying fractal noises and Lévy walk signals. VDM Verlag Dr, Mueller, Saarbruecken (2010)]
  #refitem(12)[Yanagida, T.: Horizontal symmetry and mass of the top quark. Phys. Rev. D 20, 2986 (1979)]
]
