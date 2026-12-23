#import "../template.typ": *
#import "../figures.typ": *

在复域中，记 $tilde(g) (tilde(S))$ 为形状参数为 $alpha$、尺度参数矩阵为 $I$ 的矩阵变量 gamma 随机变量的密度，$tilde(g) (D)$ 为 $tilde(g) (tilde(S))$ 用 $D$ 表示的形式，则
#eqn("9.6a.1", $ tilde(g) (D) d tilde(S) = pi^(p(p - 1))/(tilde(Gamma)_p (alpha) tilde(Gamma)_p (p)) { product_(j=1)^p lambda_j^(alpha - p) } e^(-(lambda_1 + dots.c + lambda_p)) { product_(i < j) (lambda_i - lambda_j)^2 } d D equiv tilde(g)_1 (D) d D $)
如 Mathai (1997) 所解释，当 $S$ 与 $tilde(S)$ 分别为实域与复域中的 $p times p$ gamma 矩阵时，对 Stiefel 流形的积分分别给出
#eqn("9.6.7", $ d S = pi^(p^2/2)/(Gamma_p (p/2)) { product_(i < j) (lambda_i - lambda_j) } d D $)
与
#eqn("9.6a.2", $ d tilde(S) = pi^(p(p - 1))/(tilde(Gamma)_p (p)) { product_(i < j) (lambda_i - lambda_j)^2 } d D. $)
当试图对任意固定的 $j$ 推导 $lambda_j$ 的边缘密度时，困难来自因子 $product_(i < j) (lambda_i - lambda_j)$。因此先尝试简化此因子。

#heading(level: 3, outlined: true, bookmarked: true)[9.6.2　因子 $product_(i < j) (lambda_i - lambda_j)$ 的简化]

众所周知，$product_(i < j) (lambda_i - lambda_j)$ 可写成 Vandermonde 行列式，这 incidentally 已在 Mathai (1997) 中用于非线性变换。即
#eqn("9.6.8", $ product_(i < j) (lambda_i - lambda_j) = abs(mat(lambda_1^(p - 1), lambda_1^(p - 2), dots.c, lambda_1, 1; lambda_2^(p - 1), lambda_2^(p - 2), dots.c, lambda_2, 1; dots.v, dots.v, dots.c, dots.v, dots.v; lambda_p^(p - 1), lambda_p^(p - 2), dots.c, lambda_p, 1)) equiv |A| = |(a_(i j))|, $)
其中 $(i, j)$ 元素 $a_(i j) = lambda_i^(p - j)$ 对所有 $i, j$ 成立。可考虑行列式 $|A|$ 的余子式展开，即沿任一行按元素与其余子式展开。此情形沿第 $i$ 行展开较有利，因为余子式将不含 $lambda_i$，而余子式的系数只是 $lambda_i$ 的幂。不过这样会失去余子式元素之间的对称性。由于所讨论的程序需要对称性，我们考虑行列式的一般展开，即
#eqn("9.6.9", $ |A| = sum_K (-1)^(rho_K) a_(1 k_1) a_(2 k_2) dots.c a_(p k_p) = sum_K (-1)^(rho_K) lambda_1^(p - k_1) lambda_2^(p - k_2) dots.c lambda_p^(p - k_p) $)
其中 $K = (k_1, dots, k_p)$ 是 $(1, 2, dots, p)$ 的给定排列。定义 $rho_K$ 为把 $(k_1, dots, k_p)$ 变为自然顺序 $(1, 2, dots, p)$ 所需的换位数，则当 $rho_K$ 为奇数时 $(-1)^(rho_K)$ 对应负号，否则为正号。例如对 $p = 3$，可能排列为 $(1, 2, 3)$、$(1, 3, 2)$、$(2, 3, 1)$、$(2, 1, 3)$、$(3, 1, 2)$、$(3, 2, 1)$，共有 $3! = 6$ 项。对序列 $(1, 2, 3)$，$k_1 = 1, k_2 = 2, k_3 = 3$；对序列 $(1, 3, 2)$，$k_1 = 1, k_2 = 3, k_3 = 2$，依此类推；$sum_K$ 表示所有这些项乘以 $(-1)^(rho_K)$ 之和。对 $(1, 2, 3)$，$rho_K = 0$ 对应正号；对 $(1, 3, 2)$，$rho_K = 1$ 对应负号，依此类推。也可利用 $|A|$ 的其他展开类型。结果表明，(9.6.9) 给出的一般展开对推导边缘密度最方便。

在复情形，
#ceq($ product_(i < j) (lambda_i - lambda_j)^2 = |A|^2 = |A A'| = |A' A| $)
其中
#ceq($ A' = mat(lambda_1^(p - 1), lambda_2^(p - 1), dots.c, lambda_p^(p - 1); lambda_1^(p - 2), lambda_2^(p - 2), dots.c, lambda_p^(p - 2); dots.v, dots.v, dots.c, dots.v; 1, 1, dots.c, 1) = [alpha_1, alpha_2, dots, alpha_p], quad alpha_j = mat(lambda_j^(p - 1); lambda_j^(p - 2); dots.v; 1). quad "(i)" $)
注意到 $alpha_j$ 只含 $lambda_j$，且 $A' A = alpha_1 alpha'_1 + dots.c + alpha_p alpha'_p$，故例如 $alpha_1 alpha'_1$ 中的 $(i, j)$ 元素为 $lambda_1^(2 p - (i + j))$。相应地，$alpha_1 alpha'_1 + dots.c + alpha_p alpha'_p$ 的 $(i, j)$ 元素为 $sum_(r=1)^p lambda_r^(2 p - (i + j))$。于是令 $B = A' A = (b_(i j))$，$b_(i j) = sum_(r=1)^p lambda_r^(2 p - (i + j))$。现在考虑 $|B|$ 的展开 (9.6.9)，即
#ceq($ product_(i < j) (lambda_i - lambda_j)^2 = |B| = |A' A| = sum_K (-1)^(rho_K) b_(1 k_1) b_(2 k_2) dots.c b_(p k_p) quad "(ii)" $)
其中 $K = (k_1, dots, k_p)$，$(k_1, dots, k_p)$ 是序列 $(1, 2, dots, p)$ 的排列。注意到
#ceq($ b_(1 k_1) &= lambda_1^(2 p - (1 + k_1)) + lambda_2^(2 p - (1 + k_1)) + dots.c + lambda_p^(2 p - (1 + k_1)); quad b_(2 k_2) \
    &= lambda_1^(2 p - (2 + k_2)) + dots.c + lambda_p^(2 p - (2 + k_2)); quad dots; quad b_(p k_p) \
    &= lambda_1^(2 p - (p + k_p)) + dots.c + lambda_p^(2 p - (p + k_p)). quad "(iii)" $)
写成
#ceq($ b_(1 k_1) b_(2 k_2) dots.c b_(p k_p) = sum_(r_1, dots, r_p) lambda_1^(r_1) dots.c lambda_p^(r_p). quad "(iv)" $)
则
#eqn("9.6a.3", $ product_(i < j) (lambda_i - lambda_j)^2 = |B| = sum_K (-1)^(rho_K) { sum_(r_1, dots, r_p) lambda_1^(r_1) dots.c lambda_p^(r_p) } $)
其中 $r_j$（$j = 1, dots, p$）为非负整数。现在可系统地表示特征值的联合密度。

#heading(level: 3, outlined: true, bookmarked: true)[9.6.3　特征值的分布]

(9.6.6) 与 (9.6a.1) 所指定的 $lambda_1, dots, lambda_p$ 联合密度可表示如下。实情形中，
#eqn("9.6.10", $ f (D) d D &= pi^(p^2/2)/(Gamma_p (p/2) Gamma_p (alpha)) { product_(j=1)^p lambda_j^(alpha - (p + 1)/2) } e^(-(lambda_1 + dots.c + lambda_p)) sum_K (-1)^(rho_K) lambda_1^(p - k_1) dots.c lambda_p^(p - k_p) d D \
    &= pi^(p^2/2)/(Gamma_p (p/2) Gamma_p (alpha)) sum_K (-1)^(rho_K) (lambda_1^(m_1) dots.c lambda_p^(m_p)) e^(-(lambda_1 + dots.c + lambda_p)) d D $)
其中
#ceq($ m_j = alpha - (p + 1)/2 + p - k_j. quad "(i)" $)
复情形中联合密度为
#eqn("9.6a.4", $ tilde(f) (D) d D &= pi^(p(p - 1))/(tilde(Gamma)_p (p) tilde(Gamma)_p (alpha)) sum_K (-1)^(rho_K) sum_(r_1, dots, r_p) (lambda_1^(alpha - p + r_1) dots.c lambda_p^(alpha - p + r_p)) e^(-(lambda_1 + dots.c + lambda_p)) d D \
    &= pi^(p(p - 1))/(tilde(Gamma)_p (p) tilde(Gamma)_p (alpha)) sum_K (-1)^(rho_K) sum_(r_1, dots, r_p) (lambda_1^(m_1) dots.c lambda_p^(m_p)) e^(-(lambda_1 + dots.c + lambda_p)) d D $)
其中 $m_j = alpha - p + r_j$，$r_j$ 如 (9.6a.3) 所定义。为方便，实情形与复情形使用同一符号 $m_j$；不过实情形中 $m_j = alpha - (p + 1)/2 + p - k_j$，复情形中 $m_j = alpha - p + r_j$。

许多作者考虑过最大、最小及第 $j$ 大特征值的分布。早期工作大多涉及与检验一个或多个实 Gaussian 总体参数假设相关的特征值问题。此类情形可用实 1 型 beta 分布矩阵变量随机变量的特征值来研究似然比统计量的一一函数。Pillai 在一系列论文中构造了 1 型 beta 分布中七个最大特征值的分布并给出了百分位点；读者可参阅例如 Pillai (1964) 及其参考文献。Khatri 在一系列论文（包括 Khatri (1964)）中讨论了实域与复域的特征值分布。Krishnaiah 及其合作者在一系列论文中处理了特征值的各种分布方面，例如见 Krishnaiah 等 (1973)。Clemm 等 (1973) 计算了 Wishart 矩阵特征值分布的上百分位点。James (1964) 考虑了不同类型矩阵变量随机变量的特征值问题，并用矩阵变量函数与区域多项式确定其分布。Davis 在一系列论文中通过建立并求解微分方程组来处理特征值分布，例如见 Davis (1972)。Edelman (1991) 讨论了 Wishart 型矩阵最小特征值的分布与矩。Johnstone (2001) 考察了主成分分析中最大特征值的分布。最近，Chiani (2014) 与 James 和 Lee (2021) 讨论了 Wishart 矩阵特征值的分布。这些论文所用的方法把特征值分布表示为斜对称矩阵的 Pfaffian、不完全 gamma 函数、多重积分、矩阵变量函数与区域多项式、行列式之比、微分方程的解等等。这些方法都没有给出特征值分布或密度函数的易处理形式。

下面各小节以显式形式给出一般实或复矩阵变量 gamma 型矩阵的任意第 $j$ 大特征值的精确分布：当某个量为正整数时表示为有限和，一般非整数情形表示为无穷级数之积。这些包括例如最大与最小特征值的分布，以及若干最大或最小特征值的联合分布，并可直接应用于实与复 Wishart 分布。

#heading(level: 3, outlined: true, bookmarked: true)[9.6.4　实矩阵变量 gamma 情形中最小特征值 $lambda_p$ 的密度]

先考察 $m_j = alpha - (p + 1)/2 + p - k_j$ 为整数的情形，因此实矩阵变量 gamma 情形中 $m_j$ 为正整数。我们将对 $lambda_1, dots, lambda_(p - 1)$ 积分，得到 $lambda_p$ 的边缘密度。由于 $m_j$ 为正整数，可用分部积分。例如，
#ceq($ integral_(lambda_1 = lambda_2)^infinity lambda_1^(m_1) e^(-lambda_1) d lambda_1 &= [-lambda_1^(m_1) e^(-lambda_1)]_(lambda_2)^infinity + [-m_1 lambda_1^(m_1 - 1) e^(-lambda_1)]_(lambda_2)^infinity + dots.c + [-e^(-lambda_1)]_(lambda_2)^infinity \
    &= sum_(mu_1 = 0)^(m_1) (m_1!)/((m_1 - mu_1)!) lambda_2^(m_1 - mu_1) e^(-lambda_2), quad "(i)" $)
对 $lambda_1, dots, lambda_(j - 1)$ 积分给出
#ceq($ &integral_(lambda_1)^(lambda_2) integral_(lambda_2)^(lambda_3) dots.c integral_(lambda_(j - 1)) lambda_1^(m_1) dots.c lambda_(j - 1)^(m_(j - 1)) e^(-(lambda_1 + dots.c + lambda_(j - 1))) d lambda_1 ∧ dots.c ∧ d lambda_(j - 1) \
    &= sum_(mu_1 = 0)^(m_1) (m_1!)/((m_1 - mu_1)!) sum_(mu_2 = 0)^(m_1 - mu_1 + m_2) ((m_1 - mu_1 + m_2)!)/(2^(mu_2 + 1) (m_1 - mu_1 + m_2 - mu_2)!) dots.c \
    &quad times sum_(mu_(j - 1) = 0)^(m_1 - mu_1 + dots.c + m_(j - 1)) ((m_1 - mu_1 + dots.c + m_(j - 1))!)/((j - 1)^(mu_(j - 1) + 1) (m_1 - mu_1 + dots.c + m_(j - 1) - mu_(j - 1))!) \
    &quad lambda_j^(m_1 - mu_1 + dots.c + m_(j - 1) - mu_(j - 1)) e^(-j lambda_j) equiv phi_(j - 1) (lambda_j). quad "(ii)" $)
因此有如下结果：

#thm("9.6.1")[当 $m_j = alpha - (p + 1)/2 + p - k_j$ 为正整数（$m_j$ 定义于 (9.6.10)）时，参数为 $(alpha, I)$ 的 $p times p$ 实 gamma 分布矩阵最小特征值 $lambda_p$ 的边缘密度（记作 $f_(1 p) (lambda_p)$）为
#eqn("9.6.11", $ f_(1 p) (lambda_p) d lambda_p &= c_K phi_(p - 1) (lambda_p) lambda_p^(m_p) e^(-lambda_p) \
    &= c_K sum_(mu_1 = 0)^(m_1) (m_1!)/((m_1 - mu_1)!) \
    &quad sum_(mu_2 = 0)^(m_1 - mu_1 + m_2) ((m_1 - mu_1 + m_2)!)/(2^(mu_2 + 1) (m_1 - mu_1 + m_2 - mu_2)!) dots.c \
    &quad sum_(mu_(p - 1) = 0)^(m_1 - mu_1 + dots.c + m_(p - 1)) ((m_1 - mu_1 + dots.c + m_(p - 1))!)/((p - 1)^(mu_(p - 1) + 1) (m_1 - mu_1 + dots.c + m_(p - 1) - mu_(p - 1))!) \
    &quad lambda_p^(m_1 - mu_1 + dots.c + m_(p - 1) - mu_(p - 1) + m_p) e^(-p lambda_p) d lambda_p $)
对 $0 < lambda_p < infinity$，其中
#ceq($ c_K = pi^(p^2/2)/(Gamma_p (p/2) Gamma_p (alpha)) sum_K (-1)^(rho_K), $)
$phi_(j - 1) (lambda_j)$ 由 (ii) 给出，$K = (k_1, dots, k_p)$ 定义于 (9.6.9)。]

在复 $p times p$ 矩阵变量 gamma 情形，$r_j$ 如 (9.6a.3) 所定义，$phi_(j - 1) (lambda_j)$ 的表达式 (ii) 保持相同，只是复情形 $m_j = alpha - p + r_j$。于是复域中 $lambda_p$ 的密度（记作 $tilde(f)_(1 p) (lambda_p)$）如下：

#thm("9.6a.1")[当 $m_j = alpha - p + r_j$ 为正整数（$r_j$ 定义于 (9.6a.3)）时，复矩阵变量 gamma 分布最小特征值的密度为
#eqn("9.6a.5", $ tilde(f)_(1 p) (lambda_p) d lambda_p &= tilde(c)_K phi_(p - 1) (lambda_p) lambda_p^(m_p) e^(-p lambda_p) \
    &= tilde(c)_K sum_(mu_1 = 0)^(m_1) (m_1!)/((m_1 - mu_1)!) \
    &quad sum_(mu_2 = 0)^(m_1 - mu_1 + m_2) ((m_1 - mu_1 + m_2)!)/(2^(mu_2 + 1) (m_1 - mu_1 + m_2 - mu_2)!) dots.c \
    &quad sum_(mu_(p - 1) = 0)^(m_1 - mu_1 + dots.c + m_(p - 1)) ((m_1 - mu_1 + dots.c + m_(p - 1))!)/((p - 1)^(mu_(p - 1) + 1) (m_1 - mu_1 + dots.c + m_(p - 1) - mu_(p - 1))!) \
    &quad lambda_p^(m_1 - mu_1 + dots.c + m_(p - 1) - mu_(p - 1) + m_p) e^(-p lambda_p) d lambda_p $)
对 $0 < lambda_p < infinity$，其中
#ceq($ tilde(c)_K = pi^(p(p - 1))/(tilde(Gamma)_p (p) tilde(Gamma)_p (alpha)) sum_K (-1)^(rho_K) sum_(r_1, dots, r_p). $)]

#note("9.6.1")[复 Wishart 情形中 $alpha = m$，$m$ 为自由度，是正整数。因此定理 9.6a.1 对该分布给出一般情形的最终结果。可由 (ii) 定义的 $phi_(j - 1) (lambda_j)$ 在实情形与复情形中求得 $p - j + 1$ 个最小特征值的联合密度。若 gamma 分布的尺度参数矩阵为 $a I$（$a > 0$ 为实标量，$I$ 为单位矩阵），则特征值的分布也可由所提程序得到，因为对任意方阵 $B$，$a B$ 的特征值为 $a nu_j$，其中 $nu_j$ 为 $B$ 的特征值。对于来自协方差矩阵为单位矩阵的 $p$ 元 Gaussian 总体容量为 $n$ 的样本的实 Wishart 分布，各 $lambda_j$ 乘以常数 $a = n/2$。若该 Wishart 矩阵不是由样本值得到的估计量，则实情形只需乘以 $a = 1/2$，复 Wishart 情形无需乘法常数。]

#heading(level: 3, outlined: true, bookmarked: true)[9.6.5　实矩阵变量 gamma 情形中最大特征值 $lambda_1$ 的密度]

先考虑 $m_j = alpha - (p + 1)/2 + p - k_j$ 为整数的情形。则实情形中 $m_j$ 如 (9.6.10) 所定义。为得到 $lambda_1$ 的边缘密度，须对 $lambda_p, dots, lambda_2$ 积分。作为第一步，考虑对 $lambda_p$ 的积分：
#ceq($ "Step 1 integral:" quad integral_(lambda_p = 0)^(lambda_(p - 1)) lambda_p^(m_p) e^(-lambda_p) d lambda_p &= [-lambda_p^(m_p) e^(-lambda_p)]_0^(lambda_(p - 1)) + dots.c + [-m_p! e^(-lambda_p)]_0^(lambda_(p - 1)) \
    &= m_p! - sum_(nu_p = 0)^(m_p) (m_p!)/((m_p - nu_p)!) lambda_(p - 1)^(m_p - nu_p) e^(-lambda_(p - 1)). quad "(i)" $)
现在把每一项乘以 $lambda_(p - 1)^(m_(p - 1)) e^(-lambda_(p - 1))$ 并分部积分，得第二步积分：
#ceq($ "Step 2 integral" quad = m_p! integral_(lambda_(p - 1) = 0)^(lambda_(p - 2)) lambda_(p - 1)^(m_(p - 1)) e^(-lambda_(p - 1)) d lambda_(p - 1) - sum_(nu_p = 0)^(m_p) (m_p!)/((m_p - nu_p)!) integral_(lambda_(p - 1) = 0)^(lambda_(p - 2)) lambda_(p - 1)^(m_p - nu_p + m_(p - 1)) e^(-2 lambda_(p - 1)) d lambda_(p - 1) $)
#ceq($ = m_p! m_(p - 1)! - m_p! sum_(nu_(p - 1) = 0)^(m_(p - 1)) (m_(p - 1)!)/((m_(p - 1) - nu_(p - 1))!) lambda_(p - 2)^(m_(p - 1) - nu_(p - 1)) e^(-lambda_(p - 2)) - sum_(nu_p = 0)^(m_p) (m_p!)/((m_p - nu_p)!) ((m_p - nu_p + m_(p - 1))!)/(2^(m_p - nu_p + m_(p - 1))) \
    quad + sum_(nu_p = 0)^(m_p) (m_p!)/((m_p - nu_p)!) sum_(nu_(p - 1) = 0)^(m_p - nu_p + m_(p - 1)) ((m_p - nu_p + m_(p - 1))!)/(2^(nu_(p - 1) + 1) (m_p - nu_p + m_(p - 1) - nu_(p - 1))!) lambda_(p - 2)^(m_p - nu_p + m_(p - 1) - nu_(p - 1)) e^(-2 lambda_(p - 2)). quad "(ii)" $)
在第 $j$ 步积分时，将有 $2^j$ 项，其中 $2^(j - 1)$ 项为正、$2^(j - 1)$ 项为负。第 $j$ 步的全部项可由 $2^j$ 个 0 与 1 的序列生成。每个序列（每一行）含 $j$ 个位置，每个位置取 0 或 1。视序列中 1 的个数为奇数或偶数，相应项分别以负号或正号开头。序列如下，最后一列表示该项的符号：

#ceq($ "Step 1:" quad mat(0, +; 1, -), quad "Step 2:" quad mat(0, 0, +; 0, 1, -; 1, 0, -; 1, 1, +), quad "Step 3:" quad mat(0, 0, 0, +; 0, 0, 1, -; 0, 1, 0, -; 0, 1, 1, +; 1, 0, 0, -; 1, 0, 1, +; 1, 1, 0, +; 1, 1, 1, -), $)
#ceq($ "Step 4:" quad mat(0, 0, 0, 0, +; 0, 0, 0, 1, -; 0, 0, 1, 0, -; 0, 0, 1, 1, +; 0, 1, 0, 0, -; 0, 1, 0, 1, +; 0, 1, 1, 0, +; 0, 1, 1, 1, -; 1, 0, 0, 0, -; 1, 0, 0, 1, +; 1, 0, 1, 0, +; 1, 0, 1, 1, -; 1, 1, 0, 0, +; 1, 1, 0, 1, -; 1, 1, 1, 0, -; 1, 1, 1, 1, +). $)

第 $j$ 步的全部项可按如下规则写出：(1) 若序列（行）的第一个元素为 0，则该项中相应因子为 $m_p!$；(2) 若第一个元素为 1，则相应因子为 $sum_(nu_p = 0)^(m_p) (m_p!)/((m_p - nu_p)!)$ 或（若此 1 为序列末元素）该和乘以 $lambda_(p - 1)^(m_p - nu_p) e^(-lambda_(p - 1))$；(3) 若序列中第 $r$ 个与第 $r - 1$ 个元素均为 0，则相应因子为 $m_(p - r + 1)!$；(4) 若第 $r$ 个元素为 0 而第 $r - 1$ 个元素为 1，则相应因子为 $(n_(r - 1) + m_(p - r + 1))! / (eta_(r - 1) + 1)^(n_(r - 1) + m_(p - r + 1) + 1)$，其中 $n_(r - 1)$ 为分母阶乘的宗量，$eta_(r - 1)$ 为对应于第 $r - 1$ 个元素的分母因子减 1；(5) 若第 $r$ 个元素为 1 而第 $r - 1$ 个元素为 0，则相应因子为 $sum_(nu_(p - r + 1) = 0)^(m_(p - r + 1)) (m_(p - r + 1)!)/((m_(p - r + 1) - nu_(p - r + 1))!)$ 或（若此 1 为序列末元素）该和乘以 $lambda_(p - r)^(m_(p - r + 1) - nu_(p - r + 1)) e^(-lambda_(p - r))$；(6) 若第 $r$ 个与第 $r - 1$ 个元素均为 1，则相应因子为 $sum_(nu_(p - r + 1) = 0)^(n_(r - 1) + m_(p - r + 1)) ((n_(r - 1) + m_(p - r + 1))!)/((eta_(r - 1) + 1)^(nu_(p - r + 1)) (n_(r - 1) + m_(p - r + 1) - nu_(p - r + 1))!)$ 或（若此 1 为序列末元素）该和乘以 $lambda_(p - r)^(n_(r - 1) + m_(p - r + 1) - nu_(p - r + 1)) e^(-(eta_(r - 1) + 1) lambda_(p - r))$，其中 $n_(r - 1)$ 与 $eta_(r - 1)$ 如规则 (4) 所定义。应用上述规则，写出第 3 步（即 $j = 3$）的项。序列为上述 8 个序列，相应项按序列顺序为
#ceq($ "Step 3 integral" = m_p! m_(p - 1)! m_(p - 2)! - m_p! m_(p - 1)! sum_(nu_(p - 2) = 0)^(m_(p - 2)) (m_(p - 2)!)/((m_(p - 2) - nu_(p - 2))!) lambda_(p - 3)^(m_(p - 2) - nu_(p - 2)) e^(-lambda_(p - 3)) $)
#ceq($ - m_p! sum_(nu_(p - 1) = 0)^(m_(p - 1)) (m_(p - 1)!)/((m_(p - 1) - nu_(p - 1))!) ((m_(p - 1) - nu_(p - 1) + m_(p - 2))!)/(2^(m_(p - 1) - nu_(p - 1) + m_(p - 2) + 1)) \
    quad + m_p! sum_(nu_(p - 1) = 0)^(m_(p - 1)) ((m_(p - 1)!))/((m_(p - 1) - nu_(p - 1))!) \
    quad sum_(nu_(p - 2) = 0)^(m_(p - 1) - nu_(p - 1) + m_(p - 2)) ((m_(p - 1) - nu_(p - 1) + m_(p - 2))!)/(2^(nu_(p - 2) + 1) (m_(p - 1) - nu_(p - 1) + m_(p - 2) - nu_(p - 2))!) \
    quad lambda_(p - 3)^(m_(p - 1) - nu_(p - 1) + m_(p - 2) - nu_(p - 2)) e^(-2 lambda_(p - 3)) $)
#ceq($ - sum_(nu_p = 0)^(m_p) (m_p!)/((m_p - nu_p)!) ((m_p - nu_p + m_(p - 1))!)/(2^(m_p - nu_p + m_(p - 1))) m_(p - 2)! \
    quad + sum_(nu_p = 0)^(m_p) (m_p!)/((m_p - nu_p)!) ((m_p - nu_p + m_(p - 1))!)/(2^(m_p - nu_p + m_(p - 1) + 1)) sum_(nu_(p - 2) = 0)^(m_(p - 2)) (m_(p - 2)!)/((m_(p - 2) - nu_(p - 2))!) lambda_(p - 3)^(m_(p - 2) - nu_(p - 2)) e^(-lambda_(p - 3)) $)
#ceq($ + sum_(nu_p = 0)^(m_p) (m_p!)/((m_p - nu_p)!) sum_(nu_(p - 1) = 0)^(m_p - nu_p + m_(p - 1)) ((m_p - nu_p + m_(p - 1))!)/((m_p - nu_p + m_(p - 1) - nu_(p - 1))!) ((m_p - nu_p + m_(p - 1) - nu_(p - 1) + m_(p - 2))!)/(3^(m_p - nu_p + m_(p - 1) - nu_(p - 1) + m_(p - 2))) $)
#ceq($ - sum_(nu_p = 0)^(m_p) (m_p!)/((m_p - nu_p)!) \
  quad sum_(nu_(p - 1) = 0)^(m_p - nu_p + m_(p - 1)) ((m_p - nu_p + m_(p - 1))!)/(2^(nu_(p - 1) + 1) (m_p - nu_p + m_(p - 1) - nu_(p - 1))!) \
  quad sum_(nu_(p - 2) = 0)^(m_p - nu_p + m_(p - 1) - nu_(p - 1) + m_(p - 2)) ((m_p - nu_p + m_(p - 1) - nu_(p - 1) + m_(p - 2))!)/(3^(nu_(p - 2) + 1) (m_p - nu_p + m_(p - 1) - nu_(p - 1) + m_(p - 2) - nu_(p - 2))!) \
  quad times lambda_(p - 3)^(m_p - nu_p + m_(p - 1) - nu_(p - 1) + m_(p - 2) - nu_(p - 2)) e^(-3 lambda_(p - 3)). $)
若在此停止（即 $p = 4$），把上述各项乘以 $lambda_(p - 3)^(m_(p - 3)) e^(-lambda_(p - 3))$ 即得最终结果。上述各项可通过把第二步积分乘以 $lambda_(p - 2)^(m_(p - 2)) e^(-lambda_(p - 2))$ 并逐项积分来验证。把第 $j$ 步各项之和记作 $psi_j (lambda_(p - j))$，则最大特征值 $lambda_1$ 的密度（记作 $f_(11) (lambda_1)$）如下：

#thm("9.6.2")[当 $m_j = alpha - (p + 1)/2 + p - k_j$ 为正整数且 $psi_j (lambda_(p - j))$ 如前段所定义（$k_j$ 由 (9.6.10) 给出）时，实矩阵变量 gamma 情形中 $lambda_1$ 的密度（记作 $f_(11) (lambda_1)$）为
#eqn("9.6.12", $ f_(11) (lambda_1) d lambda_1 = pi^(p^2/2)/(Gamma_p (alpha) Gamma_p (p/2)) sum_K (-1)^(rho_k) psi_(p - 1) (lambda_1) lambda_1^(m_1) e^(-lambda_1) d lambda_1, quad 0 < lambda_1 < infinity, $)
其中假定 $m_j$ 为正整数。]

相应复情形中程序平行，$psi_j (lambda_(p - j))$ 的表达式相同，只是 $m_j = alpha - p + r_j$，其中 $r_j$ 定义于 (9.6a.3)。假定 $m_j$ 为正整数，记复情形中密度为 $tilde(f)_(11) (lambda_1)$，有如下结果：

#thm("9.6a.2")[令 $m_j = alpha - p + r_j$ 为正整数，$psi_j (lambda_(p - j))$ 与实情形表示相同（只是 $m_j = alpha - p + r_j$），则复情形中 $lambda_1$ 的密度（记作 $tilde(f)_(11) (lambda_1)$）为
#eqn("9.6a.6", $ tilde(f)_(11) (lambda_1) d lambda_1 = pi^(p(p - 1))/(tilde(Gamma)_p (p) tilde(Gamma)_p (alpha)) sum_K (-1)^(rho_K) sum_(r_1, dots, r_p) psi_(p - 1) (lambda_1) lambda_1^(m_1) e^(-lambda_1) d lambda_1, quad 0 < lambda_1 < infinity. $)]

#note("9.6.2")[也可由定理 9.6.1 与 9.6.2 计算第 $j$ 个特征值 $lambda_j$ 的密度。为得到 $lambda_j$ 的密度，须对 $lambda_1, dots, lambda_(j - 1)$ 与 $lambda_p, lambda_(p - 1), dots, lambda_(j + 1)$ 积分；从对 $lambda_1, dots, lambda_(j - 1)$ 积分的第 $j - 1$ 步及对 $lambda_p, dots, lambda_(j + 1)$ 积分的第 $p - j$ 步可得相应表达式。]

#heading(level: 3, outlined: true, bookmarked: true)[9.6.6　一般实情形中最大特征值 $lambda_1$ 的密度]

所谓“一般情形”，是指 $m_j = alpha - (p + 1)/2 + p - k_j$ 不是正整数。实 Wishart 情形中 $m_j$ 此时为半整数；不过在一般 gamma 情形中 $alpha$ 可为大于 $(p - 1)/2$ 的任意实数。在此一般情形，展开指数部分然后逐项积分。即
#ceq($ "Step 1 integral:" quad integral_(lambda_p = 0)^(lambda_(p - 1)) lambda_p^(m_p) e^(-lambda_p) d lambda_p &= sum_(nu_p = 0)^infinity ((-1)^(nu_p))/(nu_p!) integral_(lambda_p = 0)^(lambda_(p - 1)) lambda_p^(m_p + nu_p) d lambda_p \
    &= sum_(nu_p = 0)^infinity ((-1)^(nu_p))/(nu_p!) 1/((m_p + nu_p + 1)) lambda_(p - 1)^(m_p + nu_p + 1). quad "(i)" $)
继续此过程，有
#ceq($ &"Step j integral" \
    &= sum_(nu_p = 0)^infinity ((-1)^(nu_p))/(nu_p!) 1/(m_p + nu_p + 1) \
    &quad sum_(nu_(p - 1) = 0)^infinity ((-1)^(nu_(p - 1)))/(nu_(p - 1)!) 1/(m_p + nu_p + m_(p - 1) + nu_(p - 1) + 2) dots.c \
    &quad sum_(nu_(p - j + 1) = 0)^infinity ((-1)^(nu_(p - j + 1)))/(nu_(p - j + 1)!) 1/(m_p + nu_p + dots.c + m_(p - j + 1) + nu_(p - j + 1) + j) \
    &quad equiv Delta_j (lambda_(p - j)). quad "(ii)" $)
于是一般实情形中 $lambda_1$ 的密度（记作 $f_(21) (lambda_1)$）如下：

#thm("9.6.3")[当 $m_j = alpha - (p + 1)/2 + p - k_j$ 不是正整数（$k_j$ 如 (9.6.10) 所指定）时，一般实矩阵变量 gamma 情形中最大特征值 $lambda_1$ 的密度（记作 $f_(21) (lambda_1)$）为
#eqn("9.6.13", $ f_(21) (lambda_1) d lambda_1 = pi^(p^2/2)/(Gamma_p (p/2) Gamma_p (alpha)) sum_K (-1)^(rho_K) Delta_(p - 1) (lambda_1) lambda_1^(m_1) e^(-lambda_1) d lambda_1, quad 0 < lambda_1 < infinity, $)
其中 $Delta_j (lambda_(p - j))$ 由 (ii) 定义。]

复矩阵变量 gamma 分布一般情形下 $lambda_1$ 的相应密度由下一定理给出。注意复 Wishart 情形中 $m_j$ 为整数，因此无需考虑一般情形。

#thm("9.6a.3")[当 $m_j = alpha - p + r_j$ 不是正整数（$r_j$ 定义于 (9.6a.3)）时，复情形中 $lambda_1$ 的密度（记作 $tilde(f)_(21) (lambda_1)$）为
#eqn("9.6a.7", $ tilde(f)_(21) (lambda_1) d lambda_1 = pi^(p(p - 1))/(tilde(Gamma)_p (p) tilde(Gamma)_p (alpha)) sum_K (-1)^(rho_K) sum_(r_1, dots, r_p) Delta_(p - 1) (lambda_1) lambda_1^(m_1) e^(-lambda_1) d lambda_1, quad 0 < lambda_1 < infinity, $)
其中 $Delta_j (lambda_(p - j))$ 具有 (ii) 所指定的表示，只是 $m_j = alpha - p + r_j$。]

#heading(level: 3, outlined: true, bookmarked: true)[9.6.7　一般实情形中最小特征值 $lambda_p$ 的密度]

再次，“一般情形”指 $m_j = alpha - (p + 1)/2 + p - k_j$ 不是正整数，其中 $k_j$ 定义于 (9.6.10)。对实 Wishart 分布，“一般情形”对应 $m_j$ 为半整数。为确定最小特征值的密度，对 $lambda_1, dots, lambda_(p - 1)$ 积分。先计算如下积分：
#ceq($ "Step 1 integral:" quad integral_(lambda_1 = lambda_2)^infinity lambda_1^(m_1) e^(-lambda_1) d lambda_1 &= Gamma (m_1 + 1) - integral_(lambda_1 = 0)^(lambda_2) lambda_1^(m_1) e^(-lambda_1) d lambda_1 \
    &= Gamma (m_1 + 1) - sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1!) 1/(m_1 + mu_1 + 1) lambda_2^(m_1 + mu_1 + 1). quad "(i)" $)
第二步是把 (i) 所得表达式乘以 $lambda_2^(m_2) e^(-lambda_2)$ 并对 $lambda_2$ 积分：
#ceq($ "Step 2 integral:" quad Gamma (m_1 + 1) integral_(lambda_2 = lambda_3)^infinity lambda_2^(m_2) e^(-lambda_2) d lambda_2 - sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1!) 1/(m_1 + mu_1 + 1) integral_(lambda_2 = lambda_3)^infinity lambda_2^(m_1 + mu_1 + m_2 + 1) e^(-lambda_2) d lambda_2 $)
#ceq($ = Gamma (m_1 + 1) Gamma (m_2 + 1) - Gamma (m_1 + 1) sum_(mu_2 = 0)^infinity ((-1)^(mu_2))/(mu_2!) 1/(m_2 + mu_2 + 1) lambda_3^(m_2 + mu_2 + 1) \
    quad - sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1! (m_1 + mu_1 + 1)) Gamma (m_1 + mu_1 + m_2 + 2) \
    quad + sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1!) 1/(m_1 + mu_1 + 1) sum_(mu_2 = 0)^infinity ((-1)^(mu_2))/(mu_2!) lambda_3^(m_1 + mu_1 + m_2 + mu_2 + 2)/(m_1 + mu_1 + m_2 + mu_2 + 2). quad "(ii)" $)
现在可以看出规律。第 $j$ 步有 $2^j$ 项，其中 $2^(j - 1)$ 项以正号开头，$2^(j - 1)$ 项以负号开头。第 $j$ 步的全部项可由 9.6.5 节给出的 $2^j$ 个 0 与 1 的序列得到。各项可按如下规则写出：(1) 若序列以 0 开头，则相应因子为 $Gamma (m_1 + 1)$；(2) 若序列以 1 开头，则相应因子为 $sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1!) 1/(m_1 + mu_1 + 1)$，或（若此 1 为序列末元素）该级数乘以 $lambda_2^(m_1 + mu_1 + 1)$；(3) 若序列中第 $r$ 个元素为 0 且第 $r - 1$ 个元素也为 0，则相应因子为 $Gamma (m_r + 1)$；(4) 若第 $r$ 个元素为 0 而第 $r - 1$ 个元素为 1，则相应因子为 $Gamma (n_(r - 1) + m_r + 1)$，其中 $n_(r - 1)$ 为第 $r - 1$ 个因子中除阶乘外的分母因子；(5) 若第 $r$ 个元素为 1 而第 $r - 1$ 个元素为 0，则相应因子为 $sum_(mu_r = 0)^infinity ((-1)^(mu_r))/(mu_r!) 1/(m_r + mu_r + 1)$，或（若此 1 为序列末元素）该级数乘以 $lambda_(r + 1)^(m_r + mu_r + 1)$；(6) 若第 $r$ 个与第 $r - 1$ 个元素均为 1，则相应因子为 $sum_(mu_r = 0)^infinity ((-1)^(mu_r))/(mu_r!) 1/(n_(r - 1) + m_r + mu_r + 1)$，或（若此 1 为序列末元素）该级数乘以 $lambda_(r + 1)^(n_(r - 1) + m_r + mu_r + 1)$，其中 $n_(r - 1)$ 为第 $r - 1$ 个因子分母中除阶乘外的因子。这些规则可写出任意步的全部项。例如对 $j = 3$，即第三步，各项由上述 8 个序列得到；相应项按序列顺序为
#ceq($ "Step 3 integral" &= Gamma (m_1 + 1) Gamma (m_2 + 1) Gamma (m_3 + 1) \
    &quad - Gamma (m_1 + 1) Gamma (m_2 + 1) sum_(mu_3 = 0)^infinity ((-1)^(mu_3))/(mu_3!) 1/(m_3 + mu_3 + 1) lambda_4^(m_3 + mu_3 + 1) $)
#ceq($ - Gamma (m_1 + 1) sum_(mu_2 = 0)^infinity ((-1)^(mu_2))/(mu_2! (m_2 + mu_2 + 1)) Gamma (m_2 + mu_2 + m_3 + 2) \
    quad + Gamma (m_1 + 1) sum_(mu_2 = 0)^infinity ((-1)^(mu_2))/(mu_2!) 1/(m_2 + mu_2 + 1) sum_(mu_3 = 0)^infinity ((-1)^(mu_3))/(mu_3!) lambda_4^(m_2 + mu_2 + m_3 + mu_3 + 2)/(m_2 + mu_2 + m_3 + mu_3 + 2) $)
#ceq($ - sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1! (m_1 + mu_1 + 1)) Gamma (m_1 + mu_1 + m_2 + 2) Gamma (m_3 + 1) \
    quad + sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1! (m_1 + mu_1 + 1)) Gamma (m_1 + mu_1 + m_2 + 2) sum_(mu_3 = 0)^infinity ((-1)^(mu_3))/(mu_3!) lambda_4^(m_3 + mu_3 + 1)/(m_3 + mu_3 + 1) $)
#ceq($ + sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1! (m_1 + mu_1 + 1)) sum_(mu_2 = 0)^infinity ((-1)^(mu_2))/(mu_2! (m_1 + mu_1 + m_2 + mu_2 + 2)) Gamma (m_1 + mu_1 + m_2 + mu_2 + m_3 + 3) $)
#ceq($ - sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1! (m_1 + mu_1 + 1)) sum_(mu_2 = 0)^infinity ((-1)^(mu_2))/(mu_2! (m_1 + mu_1 + m_2 + mu_2 + 2)) \
  quad sum_(mu_3 = 0)^infinity ((-1)^(mu_3))/(mu_3!) lambda_4^(m_1 + mu_1 + m_2 + mu_2 + m_3 + mu_3 + 3)/(m_1 + mu_1 + m_2 + mu_2 + m_3 + mu_3 + 3). $)
于是第 $j$ 步（记作 $w_j (lambda_(j + 1))$）为
#ceq($ w_j (lambda_(j + 1)) &= Gamma (m_1 + 1) dots.c Gamma (m_j + 1) - dots.c \
    &quad + (-1)^j sum_(mu_1 = 0)^infinity ((-1)^(mu_1))/(mu_1! (m_1 + mu_1 + 1)) dots.c sum_(mu_j = 0)^infinity ((-1)^(mu_j))/(mu_j!) lambda_(j + 1)^(m_1 + mu_1 + dots.c + m_j + mu_j + j)/(m_1 + mu_1 + dots.c + m_j + mu_j + j). quad "(iv)" $)

#thm("9.6.4")[一般实矩阵变量 gamma 分布中 $lambda_p$ 的密度（记作 $f_(2 p) (lambda_p)$）为
#eqn("9.6.14", $ f_(2 p) (lambda_p) d lambda_p = pi^(p^2/2)/(Gamma_p (p/2) Gamma_p (alpha)) sum_K (-1)^(rho_K) w_(p - 1) (lambda_p) lambda_p^(m_p) e^(-lambda_p) d lambda_p, quad 0 < lambda_p < infinity, $)
其中 $w_j (lambda_(j + 1))$ 由 (iv) 定义。]

一般复矩阵变量 gamma 分布中 $lambda_p$ 的相应分布（记作 $tilde(f)_(2 p) (lambda_p)$）如下：

#thm("9.6a.4")[在一般复情形，即 $m_j = alpha - p + r_j$ 不是正整数（$r_j$ 定义于 (9.6a.3)）时，最小特征值 $lambda_p$ 的密度（记作 $tilde(f)_(2 p) (lambda_p)$）为
#eqn("9.6a.8", $ tilde(f)_(2 p) (lambda_p) d lambda_p = pi^(p(p - 1))/(tilde(Gamma)_p (p) tilde(Gamma)_p (alpha)) sum_K (-1)^(rho_K) sum_(r_1, dots, r_p) w_(p - 1) (lambda_p) lambda_p^(m_p) e^(-lambda_p) d lambda_p, quad 0 < lambda_p < infinity, $)
其中 $w_j (lambda_(j + 1))$ 具有上述实情形的表示 (iv)，只是 $m_j = alpha - p + r_j$。]

#note("9.6.3")[复 Wishart 情形中 $alpha = m$，$m > p - 1$ 为自由度，是正整数。因此此情形只需应用定理 9.6a.1。还应注意，可用定理 9.6.4 所述程序对 $lambda_1, dots, lambda_(j - 1)$ 积分，并用定理 9.6.3 所提供的程序对 $lambda_p, dots, lambda_(j + 1)$ 积分，从而导出 $lambda_j$ 的密度或任意一组连续 $lambda_j$ 的联合密度。类似地，在复域中利用定理 9.6a.3 与 9.6a.4 概述的程序，可求得 $lambda_j$ 的密度或任意一组连续 $lambda_j$ 的联合密度。]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[M. Chiani (2014): Distribution of the largest eigenvalue for real Wishart and Gaussian random matrices and a simple approximation for the Tracy-Widom distribution, *Journal of Multivariate Analysis*, 129, 69–81.]
  #refitem(2)[D. S. Clemm, A. K. Chattopadhyay and P. R. Krishnaiah (1973): Upper percentage points of the individual roots of the Wishart matrix, *Sankhya*, Series B, 35(3), 325–338.]
  #refitem(3)[A. W. Davis (1972): On the marginal distributions of the latent roots of the multivariate beta matrix, *The Annals of Mathematical Statistics*, 43(5), 1664–1670.]
  #refitem(4)[A. Edelman (1991): The distribution and moments of the smallest eigenvalue of a random matrix of Wishart type, *Linear Algebra and its Applications*, 159, 55–80.]
  #refitem(5)[A. T. James (1964): Distributions of matrix variates and latent roots derived from normal samples, *The Annals of Mathematical Statistics*, 35, 475–501.]
  #refitem(6)[O. James and H.-N. Lee (2021): Concise probability distributions of eigenvalues of real-valued Wishart matrices, `https://arxiv.org/ftp/arxiv/paper/1402.6757.pdf`.]
  #refitem(7)[I. M. Johnstone (2001): On the distribution of the largest eigenvalue in Principal Components Analysis, *The Annals of Statistics*, 29(2), 295–327.]
  #refitem(8)[C. G. Khatri (1964): Distribution of the largest or smallest characteristic root under null hypothesis concerning complex multivariate normal populations, *The Annals of Mathematical Statistics*, 35, 1807–1810.]
  #refitem(9)[P. R. Krishnaiah, F. J. Schuurmannan and V. B. Waikar (1973): Upper percentage points of the intermediate roots of the manova matrix, *Sankhya*, Ser. B, 35(3), 339–358.]
  #refitem(10)[N. Kwak (2008): Principal component analysis based on L1-norm maximization, *IEEE Transaction on Pattern Analysis and Machine Intelligence*, 30(9), 1672–1680.]
  #refitem(11)[A. M. Mathai (1997): *Jacobians of Matrix Transformations and Functions of Matrix Argument*, World Scientific Publishing, New York.]
  #refitem(12)[A. M. Mathai and H. J. Haubold (2017a): *Linear Algebra for Physicists and Engineers*, De Gruyter, Germany.]
  #refitem(13)[A. M. Mathai and H. J. Haubold (2017b): *Probability and Statistics for Physicists and Engineers*, De Gruyter, Germany.]
  #refitem(14)[A. M. Mathai, S. B. Provost and T. Hayakawa (1995): *Bilinear Forms and Zonal Polynomials*, Springer Lecture Notes, New York.]
  #refitem(15)[F. Nie and H. Huang (2016): Non-greedy L21-norm maximization for principal component analysis, arXiv:1603.08293v1 [cs.LG], 28 March 2016.]
  #refitem(16)[K. C. S. Pillai (1964): On the distribution of the largest seven roots of a matrix in multivariate analysis, *Biometrika*, 51(1/2), 270–275.]
  #refitem(17)[J. Shi, X. Zheng and W. Yang (2017): Survey on probabilistic models of low-rank matrix factorization, *Entropy*, 19, 424, doi:10.3390/e19080424.]
]
