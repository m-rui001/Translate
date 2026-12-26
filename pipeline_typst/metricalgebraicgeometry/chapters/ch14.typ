// 第 14 章 半代数集的体积
#import "../style.typ": *
#import "../figures.typ": *

= 半代数集的体积

本章研究计算 $RR^n$ 的半代数子集 $S$ 的体积的问题。半代数意味着 $S$ 由多项式不等式的有限布尔组合描述。我们的大部分讨论限于形如

#eqn("14.1")[$ S = { x in RR^n divides f(x) >= 0 } quad "对某个" f in RR[x_1, ..., x_n] $]

的半代数集。这是只有一个多项式不等式的特殊情形。$S$ 的体积是由多项式描述的积分的数值。学生在多元微积分中遇到此类积分，我们将在 14.1 节回顾这一初等视角。

本章余下部分远非初等。代数几何学家用*周期积分*一词指像 $op("vol")(S)$ 这样的实数。我们的目标是高精度数值计算周期积分。这与许多领域相关，包括物理（Feynman 积分）与统计（Bayesian 积分）。我们介绍 Lairez [116]、Lasserre [86] 及其合作者最近发展的两种代数方法。14.2 节使用线性偏微分方程（D-模）表示和计算积分。14.3 节解释借助半定规划（SDP）计算积分。

== 微积分及其超越

假设给定 $RR^n$ 中的基本半代数集。这意味着集合由多项式不等式的合取描述，即具有形式

#eqn("14.2")[$ S = { x in RR^n divides f_1 (x) >= 0 "且" f_2 (x) >= 0 "且" ··· "且" f_k (x) >= 0 }. $]

这里 $f_1, f_2, ..., f_k$ 是 $n$ 个未知量的实系数多项式。我们的任务是从输入 $f_1, f_2, ..., f_k$ 尽可能可靠准确地计算 $S$ 的体积。

最简单情形是 $k = 1$，即半代数集 $S$ 是单个实系数多项式 $f(x) = f(x_1, ..., x_n)$ 的非负域，如 (14.1)。用 $d x$ 表示 $RR^n$ 上的 Lebesgue 测度，我们希望计算积分

#eqn("14.3")[$ op("vol")(S) = integral_S d x. $]

更一般地，可以考虑积分 $integral_S g(x) d x$，其中 $g(x)$ 是有理函数甚至代数函数。此类积分的值（若收敛）是实数，称为*周期* [115]。我们的积分是周期积分的特殊情形。

从可以用微积分显式求出 $S$ 体积的例子开始。

#fig("14.1", [黄色凸体是椭圆体（elliptope），由 Cayley 三次曲面界定。], image("../figures/fig-14-1.png", width: 76%))

#ex("14.1", title: [椭圆体])[
  考虑*椭圆体*。这是半代数集

  #dmath[$ S = { (x, y, z) in RR^3 divides M(x, y, z) "是半正定的" }, $]

  其中 $M(x, y, z)$ 是下述 $3 times 3$ 矩阵：

  #dmath[$ M(x, y, z) = mat(1, x, y; x, 1, z; y, z, 1). $]

  等价表述是：$S$ 由立方体 $[-1, 1]^3$ 中所有使行列式 $det(M) = 2x y z - x^2 - y^2 - z^2 + 1$ 非负的点 $(x, y, z)$ 组成。它是由图 14.1 中黄色曲面界定的区域。该图片是莱比锡马克斯·普朗克数学科学研究所非线性代数研究组的标志。半代数集 $S$ 恰好是凸的。它说明了代数几何的若干应用。在统计中，凸集 $S$ 包含所有相关矩阵。在优化中，它是半定规划问题的可行区域；见 [133, 第 12 章]。半定规划是我们在 14.3 节逼近体积的主力工具。

  现在计算椭圆体的体积。从参数化其边界曲面（图 14.1 中黄色曲面）开始。用二次公式把方程 $det(M) = 0$ 解出 $z$，得到

  #dmath[$ z = x y plus.minus sqrt(x^2 y^2 - x^2 - y^2 + 1) = x y plus.minus sqrt((1 - x^2)(1 - y^2)) quad "对" (x, y) in [-1, 1]^2. $]

  正号给出上黄色曲面，负号给出下黄色曲面。椭圆体 $S$ 的体积由在正方形上积分上函数与下函数之差得到。因此所需体积等于

  #dmath[$ op("vol")(S) = integral_(-1)^1 integral_(-1)^1 2 sqrt((1 - x^2)(1 - y^2)) d x d y = 2 integral_(-1)^1 sqrt(1 - t^2)^2 d t. $]

  右端的一元积分给出半径为 1 的半圆下方的面积。由三角学知道该面积等于 $pi/2$，其中 $pi = 3.14159265...$。我们得出

  #dmath[$ op("vol")(S) = pi^2/2 = 4.934802202... $]

  因此，我们的椭圆体约占立方体 $[-1, 1]^3$ 体积的 $(pi^2\/2)\/8 = 61.7 %$。 ⋄
]

我们求得的数 $pi^2/2$ 是周期的一个例子。准确计算此类积分通常困难得多。这一挑战在数学史上起了重要作用。考虑计算椭圆弧长的问题。这需要积分三次多项式 $f(t)$ 的倒平方根。此类积分称为*椭圆积分*，它们表示椭圆曲线的周期。此外，在 1841 年的论文中，Abel 引入了*阿贝尔积分*，其中 $g(t)$ 是一个变量 $t$ 的代数函数。如何计算这样的积分？这个问题把我们引向 Riemann 曲面，然后引向其 Jacobian。于是，我们到达了阿贝尔簇理论。

本章介绍当前准确计算像 (14.3) 这样的积分的两种范式。第一种方法建立在 *$D$-模*理论之上，即对具有多项式系数的线性微分方程的代数研究。我们的体积作为参数体积函数的一个特殊值得到，该函数通过其 *Picard–Fuchs 微分方程*编码。这种方法往往吸引代数几何学家，由 Lairez、Mezzarobba 与 Safey El Din 在 [116] 中引入。

第二种方法归功于 Lasserre、Henrion、Savorgnan、Tacchi 与 Weisser [86, 169, 170]。乍看之下，14.3 节的方法可能更吸引分析与优化领域的读者。但我们希望代数几何学家也会觉得它有趣，因为它包含大量深层代数结构。其思想是考虑半代数集 $S$ 的所有矩 $m_alpha = integral_S x^alpha d x$（同样 $d x$ 是 Lebesgue 测度），并利用 $m_alpha$ 之间的关系推断 $m_0 = op("vol")(S)$ 的准确近似。该数值推断建立在半定规划之上 [133, 第 12 章]。

== D-模

在微积分中，我们学习定积分以确定图形下方的面积。类似地，在多元微积分中，我们考察曲面围成的体积。这里，我们关心半代数集的面积与体积。当这些集合依赖一个或多个参数时，其体积是参数的*全纯函数*（holonomic function）。我们解释其含义以及如何用于体积函数的准确计算。我们按 [159] 中的表述介绍 [116] 的方法。

#defn("14.2")[
  *Weyl 代数*（参见 [155, 159]）是由 $2n$ 个变量 $x_1, ..., x_n, partial_1, ..., partial_n$ 生成的自由 $CC$-代数关于由 $partial_i x_i - x_i partial_i - 1$（$i = 1, ..., n$）生成的理想的商。记 Weyl 代数为

  #dmath[$ D = CC⟨x_1, ..., x_n, partial_1, ..., partial_n⟩. $]
]

在 Weyl 代数的定义中，$x_i$ 扮演微积分中通常变量的角色；而 $partial_i$ 扮演偏导数的角色。事实上，若 $g : RR^n -> RR$ 是可微函数，则乘积法则给出 $partial_i (x_i · g) = g + x_i (partial_i g)$。这正是我们取商的代数关系。

假设 $M$ 是一个 $D$-模。记 $D$ 在 $M$ 上的作用为

#dmath[$ P bullet f quad "对" P in D, f in M. $]

#defn("14.3")[
  设 $M$ 是 $D$-模。元素 $f in M$ 的*零化子*或*零化 $D$-理想*是 $D$-理想

  #dmath[$ op("Ann")_D (f) := { P in D divides P bullet f = 0 }. $]
]

在应用中，$D$-模 $M$ 通常是 $RR^n$ 或 $CC^n$ 子集上的无穷次可微函数空间。此类 $D$-模无挠。下面主要关注*全纯 $D$-理想*的零化子。

#defn("14.4")[
  设 $M$ 是 $D$-模，$f in M$。例如 $f$ 可以是上述函数之一。若对每个 $k in {1, ..., n}$，存在微分算子

  #eqn("14.4")[$ P_k = sum_(i=0)^(m_k) p_(i,k) (x) partial_k^i in (D inter CC[x_1, ..., x_n, partial_k]) \\ {0} $]

  零化 $f$，即 $P_k bullet f = 0$，则称 $f$ 是*全纯的*。这里 $p_(i,k) (x)$ 是 $x = (x_1, ..., x_n)$ 的多项式。若成立，则称 $op("Ann")_D (f)$ 是全纯 $D$-理想。
]

“全纯函数”一词归功于 Zeilberger [179]。许多有趣的函数是全纯的。例如，一个变量中的全纯函数是具有有理函数系数的线性常微分方程的解。这包括代数函数、某些初等三角函数、超几何函数、Bessel 函数、周期积分等。

#prop("14.5")[
  每个有理函数都是全纯的。
]

#proof[
  设 $r$ 是 $x = (x_1, ..., x_n)$ 的有理函数。它被算子 $r(x) partial_i - partial r \/ partial x_i$ 零化（$i = 1, 2, ..., n$）。通过清除该算子中的分母，得到阶为 $m_i = 1$ 的非零微分算子 $P_i in CC[x]⟨partial_i⟩$ 零化 $r$。 
]

求全纯零化 $D$-理想时，使用计算机代数很有帮助。

#ex("14.6")[
  设 $r in QQ(x_1, ..., x_n)$ 是有理函数。可以在 Macaulay2 [73] 中用内置命令 `RatAnn` 计算其零化子。例如，若 $n = 2$ 且 $r = x_1/x_2$，可使用下述代码：

  #raw(block: true, lang: "macaulay2", "needsPackage \"Dmodules\"
D = QQ[x1,x2,d1,d2, WeylAlgebra => {x1=>d1,x2=>d2}];
rnum = x1; rden = x2;
I = RatAnn(rnum,rden)")

  该代码片段表明 $r = x_1/x_2$ 有 $op("Ann")_D (r) = D{partial_1^2, x_1 partial_1 - 1, x_2 partial_1 partial_2 + partial_1}$。 ⋄
]

现在设 $M$ 是 $D$-模，$f in M$，$op("Ann")_D (f)$ 是全纯 $D$-理想。如 (14.4)，令 $m_1, ..., m_n$ 表示微分算子 $P_1, ..., P_n$ 的阶。于是 $P_k$ 是关于 $partial_k$ 的 $m_k$ 阶算子，其系数是 $x$ 的多项式。通过对一般点 $x_0 in CC^n$ 指定下述 $m_1 m_2 ··· m_n$ 个数值，为 $f$ 固定初值：

#eqn("14.5")[$ (partial_1^(i_1) ··· partial_n^(i_n) bullet f)|_(x=x_0) quad "其中" 0 <= i_k < m_k quad "对" k = 1, ..., n. $]

算子 $P_i$ 连同 (14.5) 中的初值唯一指定函数 $f$。

假设 $f(x)$ 是代数函数。这意味着存在多项式 $F in CC[y, x_1, ..., x_n]$ 使 $f$ 满足方程 $F(f, x) = 0$。每个 $n$ 变量代数函数 $f(x)$ 都是全纯的。Koutschan [112] 发展了操作全纯函数的实用算法，并在其 Mathematica [102] 包 HolonomicFunctions [112] 中实现。以多项式 $F$ 为输入，该包可以计算 $f$ 的全纯表示，输出是零化 $f$ 的最低次线性微分算子。下面用显式例子说明。

#ex("14.7")[
  设 $n = 1$，考虑由

  #eqn("14.6")[$ q(x, y) = x^4 + y^4 + 1/100 x y - 1 $]

  定义的代数函数 $y = f(x)$。它在 $D$ 中的零化子可如下计算：

  #raw(block: true, lang: "mathematica", "<< RISC`HolonomicFunctions`
q = y^4 + x^4 + x*y/100 - 1;
ann = Annihilator[Root[q, y, 1], Der[x]]")

  这段 Mathematica 代码确定 $op("Ann")_D (f)$ 中最低阶算子 $P$。我们得到

  #dmath[$ P = g_0 (x) + g_1 (x) partial + g_2 (x) partial^2 + g_3 (x) partial^3, $]

  其系数为

  #dmath[$ g_3 (x) = (2 x^4 + 1)^2 (25600000000 x^(12) - 76800000000 x^8 + 76799999973 x^4 - 25600000000), $]
  #dmath[$ g_2 (x) = 6 x^3 (2 x^4 + 1) (51200000000 x^(12) + 76800000000 x^8 - 307199999946 x^4 + 179199999973), $]
  #dmath[$ g_1 (x) = 3 x^2 (102400000000 x^(16) + 204800000000 x^(12) + 2892799999572 x^8 - 3507199999444 x^4 + 307199999953), $]
  #dmath[$ g_0 (x) = -3 x (102400000000 x^(16) + 204800000000 x^(12) + 1459199999796 x^8 - 1049599999828 x^4 + 51199999993). $]

  该算子是代数函数 $y = f(x)$ 作为全纯函数的编码。 ⋄
]

如上所论，我们通过线性偏微分方程的全纯系统与初值列表指定 $n$ 变量全纯函数 $f$。形如 (14.5) 的初值旨在在线性空间 $op("Sol")(I)$（$I subset.eq op("Ann")_D (f)$）中唯一确定函数。例如，在例 14.7 中，需要三个初值才能在算子 $P$ 的 3 维解空间中唯一指定函数 $f(x)$。我们可以在三个不同点固定函数值，或在一个特殊点固定函数值与前两阶导数。如下推广标准表示 (14.5)。

#defn("14.8")[
  函数 $f$ 的*全纯表示*是包含在零化子 $op("Ann")_D (f)$ 中的全纯 $D$-理想 $I$，连同在有限维全纯解空间中唯一指定 $f$ 的一组线性条件。可把它们想成微分方程解的初值条件。
]

下例展示全纯函数对度量代数几何的作用。

#ex("14.9", title: [电视屏幕的面积])[
  考虑 (14.6) 中的四次多项式 $q(x, y)$。我们关心半代数集 $S = {(x, y) in RR^2 divides q(x, y) <= 0}$。这个凸集是优化文献中称为“电视屏幕”的集合的轻微修改。目标是尽可能准确地计算半代数凸集 $S$ 的面积。可以通过采样粗略了解 $S$ 的面积，如图 14.2 所示。从多项式 $q(x, y)$ 读出 $S$ 包含在正方形 $-1.2 <= x, y <= 1.2$ 中。我们从该正方形均匀采样 10000 个点，对每个样本检查 $q$ 的符号。这是第 15 章讨论的 Metropolis–Hastings 采样算法的简单实例。$S$ 内的点用蓝色画出，$S$ 外的点用粉色画出。把正方形面积 $(2.4)^2 = 5.76$ 乘以样本中蓝点所占比例，可知电视屏幕面积约为 3.7077。

  现在用 $D$-模更准确地计算面积。令 $op("pr") : S -> RR$ 为到 $x$ 坐标的投影，考虑该投影纤维的长度：

  #dmath[$ v(x) = ell (op("pr")^(-1)(x) inter S). $]

  该长度是参数 $x$ 的全纯函数。即它满足例 14.7 中展示的三阶微分算子 $P$。结式

  #eqn("14.7")[$ op("Res")_y (q, partial q \/ partial y) = 25600000000 x^(12) - 76800000000 x^8 + 76799999973 x^4 - 25600000000 $]

  的实根是映射 $op("pr")$ 的两个分支点 $x_0 < x_1$。这些值 $x_0$ 与 $x_1$ 可以用 $QQ$ 上的根式写出。然而这里取准确的浮点表示：

  #dmath[$ x_1 = -x_0 = 1.00025446585025884547854576664356675008019627615897635... $]

  所需面积等于

  #dmath[$ op("vol")(S) = w(x_1), $]

  其中 $w(x) = integral_(x_0)^x v(t) d t$ 是全纯的（见下文命题 14.15）。零化 $w$ 的一个算子是 $P partial$，其中 $P in op("Ann")_D (v)$ 是上述三阶算子。为得到 $w$ 的全纯表示，还需要一些初值。显然 $w(x_0) = 0$。关于 $w'$ 的更多初值通过在其他点计算 $v$ 得到。把值代入 (14.6) 并解出 $y$，我们找到 $w'(0) = 2$ 与 $w'(plus.minus 1) = 1/sqrt(100)$。于是，我们现在有关于函数 $w$ 的四个线性约束，尽管在不同点处。

  目标是通过纳入这四个初值确定唯一函数 $w in op("Sol")(P partial)$，然后在该分支点 $x_1$ 处计算全纯函数 $w$。为此，如下进行。考虑任意点 $x_"ord" in RR$，使微分算子 $P partial$ 在该点非奇异，即最高阶导数的系数在 $x_"ord"$ 处不为零。使用 SAGE [171] 包 ore_algebra 内置命令 `local_basis_expansion`，计算 $P partial$ 在点 $x_"ord"$ 处的局部级数解基。由于该点非奇异，该基具有如下形式：

  #dmath[$ s_(x_"ord", 0)(x) = 1 + O((x - x_"ord")^4), quad s_(x_"ord", 1)(x) = (x - x_"ord") + O((x - x_"ord")^4), $]
  #dmath[$ s_(x_"ord", 2)(x) = (x - x_"ord")^2 + O((x - x_"ord")^4), quad s_(x_"ord", 3)(x) = (x - x_"ord")^3 + O((x - x_"ord")^4). $]

  在 $x_"ord"$ 局部，我们的解由四个系数 $c_(x_"ord", i)$ 的唯一选择给出，即

  #dmath[$ w(x) = c_(x_"ord", 0) · s_(x_"ord", 0)(x) + c_(x_"ord", 1) · s_(x_"ord", 1)(x) + c_(x_"ord", 2) · s_(x_"ord", 2)(x) + c_(x_"ord", 3) · s_(x_"ord", 3)(x). $]

  在正则奇点 $x_"rs"$ 处，局部基中可能出现 $x$ 的复幂与 $log(x)$。任意点处的初值确定其系数的一个线性约束。例如 $w'(0) = 2$ 蕴涵 $c_(0,1) = 2$，对 $-1$、$1$ 与 $x_0$ 处的初值类似。一个挑战是初值涉及不同点。为此，计算把一个点处的上述级数解基联系到另一个点处的基的转移矩阵。这些是可逆 $4 times 4$ 矩阵。

  用上述方法，我们求得 $x_1$ 处的级数解基，以及关于四个系数 $c_(x_1, i)$ 的四个线性约束方程组。这些约束由 $0, plus.minus 1, x_0$ 处的初值利用 $4 times 4$ 转移矩阵导出。通过求解这些线性方程，我们计算所需函数值到任意精度：

  #dmath[$ w(x_1) = 3.70815994474216228834822556114586537124306581991393470943... $]

  总之，这个实数是图 14.2 中由 (14.6) 的多项式 $q(x, y)$ 定义的电视屏幕 $S$ 的面积。 ⋄
]

#fig("14.2", [电视屏幕是由蓝点组成的凸区域。], image("../figures/fig-14-2.png", width: 60%))

在一般设置中讨论例 14.9 的方法之前，先研究全纯函数空间的结构。它们具有显著的闭包性质。下面设 $f$ 与 $g$ 是 $x = (x_1, ..., x_n)$ 的函数。下一定理的证明见 [159, 命题 2.3]。

#prop("14.10")[
  设 $f(x)$ 全纯，$g(x)$ 代数。则 $f(g(x))$ 全纯。
]

虽然全纯函数的代数变换仍全纯（命题 14.10），但全纯函数的有理函数并不一定全纯。为看出这一点，考虑一个变量中的全纯函数 $f(x)$。亚纯函数 $f(x)$ 全纯的必要条件是它在 $CC$ 中只有有限多个极点。

举一个具体例子，从全纯函数 $sin(x)$ 开始。它被算子 $partial^2 + 1$ 零化。其倒数 $f(x) = 1/sin(x)$ 有无穷多个极点，所以不是全纯的。因此，全纯函数类对除法不封闭。它对函数复合也不封闭，因为 $1/x$ 与 $sin(x)$ 都是全纯的。

#prop("14.11")[
  若 $f, g$ 是全纯函数，则 $f + g$ 与 $f · g$ 都是全纯的。
]

#proof[
  对每个指标 $i in {1, 2, ..., n}$，存在非零算子 $P_i, Q_i in CC[x]⟨partial_i⟩$ 满足 $P_i bullet f = Q_i bullet g = 0$。令 $n_i = op("order")(P_i)$、$m_i = op("order")(Q_i)$。则集合 ${partial_i^k bullet f}_(k=0,...,n_i)$ 的 $CC(x)$-线性张成维数至多为 $n_i$；类似地 ${partial_i^k bullet g}_(k=0,...,m_i)$ 的 $CC(x)$-线性张成维数至多为 $m_i$。

  现在考虑 $partial_i^k bullet (f + g) = partial_i^k bullet f + partial_i^k bullet g$。因此 ${partial_i^k bullet (f + g)}_(k=0,...,n_i+m_i)$ 的 $CC(x)$-线性张成维数至多为 $n_i + m_i$。于是存在非零算子 $S_i in CC[x]⟨partial_i⟩$ 使 $S_i bullet (f + g) = 0$。这对所有指标 $i$ 成立，所以和 $f + g$ 全纯。

  类似证明对乘积 $f · g$ 成立。对 $i in {1, 2, ..., n}$，考虑集合 ${partial_i^k bullet (f · g)}_(k=0,1,...,n_i m_i)$。应用乘积法则，发现这 $n_i m_i + 1$ 个生成元在有理函数域 $CC(x)$ 上线性相关。因此存在非零算子 $T_i in CC[x]⟨partial_i⟩$ 使 $T_i bullet (f · g) = 0$。故 $f · g$ 全纯。 
]

上述证明给出一种线性代数方法：从 $f$ 与 $g$ 的此类 $D$-理想出发，计算和 $f + g$（或积 $f · g$）的零化 $D$-理想。下例说明命题 14.11。

#ex("14.12")[
  该例类似于 [179, 第 4.1 节] 中的一个例子。考虑一元函数 $f(x) = exp(x)$ 与 $g(x) = exp(-x^2)$。它们的标准全纯表示是 $I_f = ⟨partial - 1⟩$（$f(0) = 1$）与 $I_g = ⟨partial + 2x⟩$（$g(0) = 1$）。我们关心函数 $h = f + g$。其前两阶导数如下得到：

  #dmath[$ mat(h; partial bullet h; partial^2 bullet h) = mat(1, 1; 1, -2x; 1, 4x^2 - 2) · mat(f; g). $]

  通过计算这个 $3 times 2$ 矩阵的左核，我们发现 $h = f + g$ 被

  #dmath[$ I_h = ⟨(2x + 1) partial^2 + (4x^2 - 3) partial - 4x^2 - 2x + 2⟩, quad "且" quad h(0) = 2, h'(0) = 1 $]

  零化。对乘积 $j = f · g$，有 $j' = f' g + f g' = f · g + f · (-2x g) = (1 - 2x) j$，所以 $j$ 的标准全纯表示是 $D$-理想 $I_j = ⟨partial + 2x - 1⟩$（$j(0) = 1$）。 ⋄
]

#prop("14.13")[
  设 $f$ 是 $n$ 变量全纯函数，$m < n$。$f$ 到坐标子空间 ${x_(m+1) = ··· = x_n = 0}$ 的限制是 $x_1, ..., x_m$ 的全纯函数。
]

#proof[
  对 $i in {m+1, ..., n}$，考虑 Weyl 代数 $D$ 中的右理想 $x_i D$。该理想是

  #dmath[$ D_m = CC⟨x_1, ..., x_m, partial_1, ..., partial_m⟩ $]

  上的左模。这些理想与 $op("Ann")_D (f)$ 的和因此是左 $D_m$-模。它与 $D_m$ 的交称为*限制理想*：

  #eqn("14.8")[$ (op("Ann")_D (f) + x_(m+1) D + ··· + x_n D) inter D_m. $]

  由 [155, 命题 5.2.4]，这个 $D_m$-理想是全纯的，并零化 $f(x_1, ..., x_m, 0, ..., 0)$。 
]

#prop("14.14")[
  全纯函数的偏导数是全纯的。
]

#proof[
  设 $f$ 全纯，$P_i in CC[x]⟨partial_i⟩ \\ {0}$ 使对所有 $i$ 有 $P_i bullet f = 0$。把 $P_i$ 写成 $P_i = tilde(P)_i partial_i + a_i (x)$，其中 $a_i in CC[x]$。若 $a_i = 0$，则 $tilde(P)_i bullet (partial f)/(partial x_i) = 0$，得证。假设 $a_i != 0$。由于 $a_i$ 与 $f$ 都全纯，由命题 14.11，存在非零线性算子 $Q_i in CC[x]⟨partial_i⟩$ 使 $Q_i bullet (a_i · f) = 0$。则 $Q_i tilde(P)_i$ 零化 $(partial f)/(partial x_i)$。 
]

$D$-模的一个关键事实（见 [155, 第 5.5 节]）是：在 Fourier 变换意义下，积分与限制对偶。这里是命题 14.13 的对偶：

#prop("14.15")[
  设 $f : RR^n -> CC$ 是全纯函数。则定积分

  #dmath[$ F(x_1, ..., x_(n-1)) = integral_a^b f(x_1, ..., x_(n-1), x_n) d x_n $]

  是 $n-1$ 个变量的全纯函数，假定积分收敛。
]

对 (14.8) 取对偶，得到下述 $D_m$-理想，称为*积分理想*：

#dmath[$ (op("Ann")_D (f) + partial_(m+1) D + ··· + partial_n D) inter D_m quad "对" m < n. $]

该表达式是限制理想 (14.8) 的 Fourier 对偶，它交换 $x_i$ 与 $partial_i$。若 $m = n-1$，则积分理想零化上述全纯函数 $F$。

有了全纯函数工具，现在回到半代数集的体积，使用 Lairez、Mezzarobba 与 Safey El Din [116] 的方法。他们通过推导编码积分周期的微分算子来计算体积 [115]：

#defn("14.16")[
  设 $R(t, x_1, ..., x_n)$ 是有理函数，考虑形式积分

  #eqn("14.9")[$ integral R(t, x_1, ..., x_n) d x_1 ··· d x_n. $]

  固定 $RR$ 或 $CC$ 的开子集 $Omega$。若对任意 $s in Omega$，存在 $s$ 的邻域 $Omega' subset.eq Omega$ 与 $n$-闭链 $gamma subset CC^n$，使得对所有 $t in Omega'$，闭链 $gamma$ 与 $R_t := R(t, bullet)$ 的极点不相交，且

  #eqn("14.10")[$ phi (t) = integral_gamma R(t, x_1, ..., x_n) d x_1 ··· d x_n, $]

  则称解析函数 $phi : Omega -> CC$ 是积分 (14.9) 的*周期*。
]

下面作一些假设。设 $S = { f <= 0 } subset RR^n$ 是紧半代数集，由 $f in QQ[x_1, ..., x_n]$ 给出。此外，令 $op("pr") : RR^n -> RR$ 为到第一个坐标的投影。$op("pr")$ 限制到 $f$ 的零点轨迹的分支点集合是下述实直线子集，假设有限：

#dmath[$ Sigma_f = { p in RR divides exists y = (y_2, ..., y_n) in RR^(n-1) : f(p, y) = 0 "且" (partial f)/(partial x_i)(p, y) = 0, i = 2, ..., n }. $]

定义 $Sigma_f$ 的未知量 $p$ 的多项式通过消去 $x_2, ..., x_n$ 得到。它可以表示为一个多元结式，推广 (14.7) 中的 Sylvester 结式。

固定开区间 $I subset RR$ 使 $I inter Sigma_f = emptyset$。对任意 $x_1 in I$，集合 $S_(x_1) := op("pr")^(-1)(x_1) inter S$ 是 $(n-1)$-空间中的紧半代数集。我们关心其体积。由 [116, 定理 9]，函数 $v : I -> RR$、$x_1 |-> op("vol")_(n-1) S_(x_1)$ 是有理积分

#eqn("14.11")[$ 1/(2 pi i) integral (x_2)/(f(x_1, x_2, ..., x_n)) (partial f(x_1, x_2, ..., x_n))/(partial x_2) d x_2 ··· d x_n $]

的周期。

令 $e_1 < e_2 < ··· < e_K$ 是 $Sigma_f$ 中的分支点，并令 $e_0 = -infinity$、$e_(K+1) = infinity$。这指定两两不相交的开区间 $I_k = (e_k, e_(k+1))$。它们满足 $RR \\ Sigma_f = union_(k=0)^K I_k$。固定全纯函数 $w_k (t) = integral_(e_k)^t v(x_1) d x_1$。则 $S$ 的体积由

#dmath[$ op("vol")(S) = integral_(e_1)^(e_K) v(x_1) d x_1 = sum_(k=1)^(K-1) w_k (e_(k+1)) $]

得到。

如何计算这样的和？作为有理积分 (14.11) 的周期，体积 $v$ 在每个区间 $I_k$ 上是全纯函数。关键一步是找到 $D_1 = CC⟨x_1, partial_1⟩$ 中的算子 $P$ 零化所有 $k$ 的 $v|_(I_k)$。乘积 $P partial$ 零化所有函数 $w_k (x_1)$。通过施加足够多初值，可以从算子 $P partial$ 重构函数 $w_k$。免费得到的初值是 $w_k (e_k) = 0$（对所有 $k$）。最后，为计算函数 $w_k$，使用数值积分方法。

微分算子 $P$ 称为相应周期的 *Picard–Fuchs 方程*。可使用下述软件包计算 Picard–Fuchs 方程：

#bullist((
  [C. Koutschan 在 Mathematica [102] 中的 HolonomicFunctions，],
  [M. Kauers 在 SAGE [171] 中的 ore_algebra，],
  [P. Lairez 在 MAGMA [24] 中的 periods，],
  [F. Chyzak 在 Maple [127] 中的 Ore_Algebra。],
))

现在应用此方法计算体积。从多项式 $f$ 出发，计算 Picard–Fuchs 算子 $P in D_1$ 与合适的初值。对每个区间 $I_k$ 执行以下步骤（以 SAGE 中的 ore_algebra 包描述）：

#numlist((
  [使用命令 `local_basis_expansion`，计算线性微分算子 $P partial$ 在 $[e_k, e_(k+1))$ 中各点处的局部级数解基。],
  [使用命令 `op.numerical_transition_matrix`，数值计算级数解基从一点到另一点的转移矩阵。],
  [由初值构造局部基展开中系数之间的线性关系。利用步骤 (ii)，把它们转移到分支点 $e_(k+1)$。],
  [代入 $e_(k+1)$ 处的局部基展开，从而计算 $S inter op("pr")^(-1)(I_k)$ 的体积。],
))

利用此方法，我们计算三维空间中一个凸体的体积，如图 14.3 所示。

#fig("14.3", [四次曲面界定由灰点组成的凸区域。], image("../figures/fig-14-3.png", width: 64%))

#ex("14.17", title: [四次曲面])[
  固定四次多项式

  #eqn("14.12")[$ f(x, y, z) = x^4 + y^4 + z^4 + (x^3 y)/20 - (x y z)/20 - (y z)/100 + z^2/50 - 1, $]

  并考虑集合 $S = { (x, y, z) in RR^3 divides f(x, y, z) <= 0 }$。目标是计算 $op("vol")(S)$。

  如例 14.9，通过采样得到粗略了解，如图 14.3 所示。集合 $S$ 紧、凸，包含在立方体 $-1.05 <= x, y, z <= 1.05$ 中。我们从该立方体均匀采样 10000 个点，对每个样本检查 $f(x, y, z)$ 的符号。把立方体体积 $(2.1)^3 = 9.261$ 乘以样本中灰点所占比例，发现 $op("vol")(S) approx 6.4771$。为获得更高精度，下面用 $D$-模计算半代数集 $S$ 的体积。

  令 $op("pr") : RR^3 -> RR$ 为到 $x$ 坐标的投影。令 $v(x) = op("vol")_2 (op("pr")^(-1)(x) inter S)$ 表示纤维面积。记 $e_1 < e_2$ 为映射 $op("pr")$ 限制到四次曲面 ${f = 0}$ 的两个分支点。它们可用结式计算。该投影有 36 个复分支点，其中前两个是实的，因而是 $op("pr")$ 的分支点。我们得到 $e_1 approx -1.0023512$ 与 $e_2 approx 1.0024985$。由 [116, 定理 9]，面积函数 $v(x)$ 是有理积分

  #dmath[$ 1/(2 pi i) integral (y)/(f(x, y, z)) (partial f(x, y, z))/(partial y) d y d z $]

  的周期。令 $w(t) = integral_(e_1)^t v(x) d x$。所需三维体积等于 $op("vol")(S) = w(e_2)$。使用 MAGMA [24] 中的函数 periods，计算零化 $v(x)$ 的八阶微分算子 $P$。同样 $P partial$ 零化 $w(x)$。一个初值是 $w(e_1) = 0$。通过运行相同的二维半代数切片 $S_x = op("pr")^(-1)(x) inter S$ 算法，我们得到另外八个初值 $w'(x) = op("vol")_2 (S_x)$（对 $x in (e_1, e_2)$）。换言之，我们进行了八次如例 14.9 的面积计算子程序调用。由这九个初值，导出 $e_2$ 处局部基展开系数之间的线性关系。这些计算按上述步骤 (i)–(iv) 在 SAGE [171] 中运行。我们求得近似体积

  #dmath[$ op("vol")(S) approx 6.438832480572893544740733895969956188958420889235116976266328923128826... $]

  该数的所有数字都保证准确。详情见 [116, 第 4 节]。 ⋄
]

== SDP 层级

现在介绍计算体积的第二种方法。它基于半定规划（SDP）层级。这归功于 Lasserre 及其合作者。见文章 [86, 169, 170] 及其参考文献。

和之前一样，目标是尽可能准确地计算紧半代数集 $S subset RR^n$ 的体积。考虑半代数集的包含 $S subset B subset RR^n$，其中 $B$ 是紧的，充当包围盒，如 $B = [-1, 1]^n$。

假设 $B$ 上 Lebesgue 测度的矩已知或易于计算，即可以访问积分

#dmath[$ b_alpha = integral_B x^alpha d x = integral_B x_1^(alpha_1) x_2^(alpha_2) ··· x_n^(alpha_n) d x_1 d x_2 ··· d x_n quad "对" alpha in NN^n $]

的值。然而，$S$ 上 Lebesgue 测度的矩 $m_alpha$ 未知：

#eqn("14.13")[$ m_alpha = integral_S x^alpha d x = integral_S x_1^(alpha_1) x_2^(alpha_2) ··· x_n^(alpha_n) d x_1 d x_2 ··· d x_n quad "对" alpha in NN^n. $]

这些矩将是我们的决策变量。目标是计算 $m_0 = op("vol")(S)$。思想是使用下述无穷维线性规划：

#block(width: 100%, par(first-line-indent: 0pt)[
  *最大化*积分 $integral_S d mu$，其中 $mu$ 与 $hat(mu)$ 遍历 $RR^n$ 上的测度，$mu$ 支撑在 $S$ 上，$hat(mu)$ 支撑在 $B$ 上，且和 $mu + hat(mu)$ 是 $B$ 上的 Lebesgue 测度。
])

该线性规划的唯一最优解 $(mu^*, hat(mu)^*)$ 可如下刻画：$mu^*$ 是 $S$ 上的 Lebesgue 测度，$hat(mu)^*$ 是 $B \\ S$ 上的 Lebesgue 测度，最优值为 $op("vol")(S) = integral_S d mu^*$。这在 [170, 式 (1)] 中描述。线性规划（LP）对偶在 [170, 式 (2)] 中给出。

用两个未知测度 $mu$ 与 $hat(mu)$ 的矩序列 $bold(m) = (m_alpha)$ 与 $hat(bold(m)) = (hat(m)_alpha)$ 表述线性规划，如下：

#eqn("14.14")[$ "Maximize" quad m_0 quad "subject to" quad m_alpha + hat(m)_alpha = b_alpha quad "对所有" alpha in NN^n, $]

其中 $bold(m)$ 与 $hat(bold(m))$ 分别是支撑在 $S$ 与 $B$ 上的测度 $mu$ 与 $hat(mu)$ 的矩序列。

我们到达*矩问题*，即如何刻画测度的矩的问题。该问题在数学中历史悠久，精确刻画非常困难。然而近年来人们意识到存在有效的必要条件，涉及有限维半定规划表述，通过下面定义的局部化矩阵建立。

为方便，下面假设 $S$ 由单个不等式定义：

#eqn("14.15")[$ S = { x in RR^n divides f(x) >= 0 }, quad "其中" f(x) = sum_alpha c_alpha x^alpha. $]

该理论对所有半代数集 (14.2) 都适用。固定整数 $d$，它超过 $f$ 的次数。构造三个格式为 $binom(n+d, d) times binom(n+d, d)$ 的对称矩阵，其元素关于决策变量线性。矩阵的行列由元素 $alpha in NN^n$（$abs(alpha) = alpha_1 + ··· + alpha_n$ 至多为 $d$）索引，对应次数不超过 $d$ 的单项式 $x^alpha$。第一个矩阵 $M_d (bold(m))$ 在行 $alpha$、列 $beta$ 处元素为 $m_(alpha+beta)$。第二个矩阵 $M_d (hat(bold(m)))$ 在行 $alpha$、列 $beta$ 处元素为 $hat(m)_(alpha+beta)$。最后，假设定义 $S$ 的多项式 $f$ 的系数为 $c_alpha$，则第三个矩阵 $M_d (f bold(m))$ 在行 $alpha$、列 $beta$ 处元素为 $sum_gamma c_gamma m_(alpha+beta+gamma)$。考虑下述半定规划：

#eqn("14.16")[$
  "Maximize" quad m_0 quad "subject to" quad m_alpha + hat(m)_alpha = b_alpha quad "对所有" alpha in NN^n, abs(alpha) <= d, \
  "其中对称矩阵" M_d (bold(m)), M_d (hat(bold(m))), M_d (f bold(m)) "半正定".
$]

第三个矩阵可替换为 $M_(d')(f bold(m))$，其中 $d' = d - ceil(deg(f)\/2)$。目标函数值依赖 $d$，随 $d$ 增大而减小。当 $d -> infinity$ 时的极限等于 $S$ 的体积。事实上，该 SDP 问题序列是 (14.14) 的逼近。收敛性在 [86] 中证明。

本节余下部分展示如何在实践中求解 (14.16)，基于 [86, 169, 170]。我们讨论 Mathematica [102] 中的实现。这部分材料由 Chiara Meroni 发展，非常感谢她允许我们在此纳入。

出发点是下述问题：给定实数序列 $bold(m) = (m_alpha)_alpha$，是否存在支撑在集合 $S$ 上且满足 (14.13) 的测度 $mu_S$？给定 $d in NN$，令 $NN_d^n$ 为满足 $abs(alpha) = alpha_1 + ··· + alpha_n <= d$ 的 $alpha in NN^n$ 集合。再令

#dmath[$ r = ceil((deg f)/2). $]

我们的矩序列 $bold(m)$ 的*矩矩阵*与*局部化矩阵*为

#eqn("14.17")[$ M_d (bold(m)) = (m_(alpha+beta))_(alpha, beta in NN_d^n) quad "且" quad M_(d-r)(f bold(m)) = (sum_gamma c_gamma m_(alpha+beta+gamma))_(alpha, beta in NN_(d-r)^n). $]

矩矩阵的大小为 $binom(n+d, d) times binom(n+d, d)$；局部化矩阵的大小为 $binom(n+d-r, d-r) times binom(n+d-r, d-r)$。

#prop("14.18")[
  矩序列 $bold(m) = (m_alpha)_alpha$ 具有支撑在 $S$ 上的表示测度的必要条件是：对每个 $d in NN$，下述矩阵不等式成立：

  #dmath[$ M_d (bold(m)) succ.eq 0 quad "且" quad M_(d-r)(f bold(m)) succ.eq 0. $]
]

该结果是 Putinar Positivstellensatz 的一种表述 [86, 定理 2.2]。矩矩阵的半正定是 $bold(m)$ 具有表示测度的必要条件；局部化矩阵的不等式迫使表示测度的支撑包含在 $S = {f(x) >= 0}$ 中。

#ex("14.19")[
  考虑圆盘 $S = {(x, y) in RR^2 divides f = 1 - x^2 - y^2 >= 0}$。其矩为

  #dmath[$ m_((alpha_1, alpha_2)) = ((-1)^(alpha_1) + 1)((-1)^(alpha_2) + 1) (Gamma((alpha_1 + 1)/2) Gamma((alpha_2 + 1)/2))/(4 Gamma(1/2 (alpha_1 + alpha_2 + 4))), $]

  其中 $Gamma$ 是 Gamma 函数。对 $d = 3$，矩矩阵与局部化矩阵 (14.17) 为

  #dmath[$ M_3 (bold(m)) = mat(
    pi, 0, pi/4, 0, 0, 0, 0, pi/4, 0, 0;
    0, pi/4, 0, pi/8, 0, 0, 0, 0, pi/24, 0;
    pi/4, 0, pi/8, 0, 0, 0, 0, pi/24, 0, 0;
    0, pi/8, 0, 5pi/64, 0, 0, 0, 0, pi/64, 0;
    0, 0, 0, 0, pi/4, 0, pi/24, 0, 0, pi/8;
    0, 0, 0, 0, 0, pi/24, 0, 0, 0, 0;
    0, 0, 0, 0, pi/24, 0, pi/64, 0, 0, pi/64;
    pi/4, 0, pi/24, 0, 0, 0, 0, pi/8, 0, 0;
    0, pi/24, 0, pi/64, 0, 0, 0, 0, pi/64, 0;
    0, 0, 0, 0, pi/8, 0, pi/64, 0, 0, 5pi/64
  ), $]

  #dmath[$ M_2 (f bold(m)) = mat(
    pi/2, 0, pi/12, 0, 0, pi/12;
    0, pi/12, 0, 0, 0, 0;
    pi/12, 0, pi/32, 0, 0, pi/96;
    0, 0, 0, pi/12, 0, 0;
    0, 0, 0, 0, pi/96, 0;
    pi/12, 0, pi/96, 0, 0, pi/32
  ). $]

  这两个矩阵对称且正定。 ⋄
]

考虑在测度上的无穷维线性规划（LP），其最优值是 $S subset B$ 的体积。该规划已在上面陈述。使用 [86, 式 3.1] 与 [170, 式 1] 中的表述：

#eqn("14.18")[$ P : max_(mu_S, mu_(B \\ S)) integral d mu_S, quad "s.t." quad mu_S + mu_(B \\ S) = mu_B^*. $]

这里 $mu_S$ 是支撑在 $S$ 上的正有限 Borel 测度，$mu_B^*$ 是 $B$ 上的 Lebesgue 测度。“无穷维”一词指我们在一族不可数的测度上优化。基于对偶 Banach 空间理论，可以谈论对偶凸体并为无穷维 LP 构造对偶理论。在我们的情形中，正有限 Borel 测度空间的对偶是正连续函数集合。这一观察引出与 $P$ 对偶的 LP 定义：

#eqn("14.19")[$ P^* : inf_gamma integral gamma d mu_B^*, quad "s.t." quad gamma >= bold(1)_S. $]

决策变量 $gamma$ 是 $B$ 上的正连续函数，$bold(1)_S$ 是 $S$ 的示性函数。不存在对偶间隙：(14.18) 与 (14.19) 的最优值一致。注意 $P^*$ 的最优值是下确界而非最小值，因为我们用连续函数逼近不连续示性函数 $bold(1)_S$。

无穷维 LP (14.18) 可以由有限维半定规划（SDP）层级逼近 [117]。该层级的最优值单调收敛到 LP 的最优值 [86, 定理 3.2]。SDP 同样有原始与对偶版本。在我们的设置中，原始问题是

#eqn("14.20")[$ P_d : max_(bold(m), hat(bold(m))) m_0, quad "s.t." quad bold(m) + hat(bold(m)) = bold(b), quad M_d (bold(m)) succ.eq 0, quad M_d (hat(bold(m))) succ.eq 0, quad M_(d-r)(f bold(m)) succ.eq 0. $]

这里 $bold(m) = (m_alpha)$，$hat(bold(m)) = (hat(m)_alpha)$，$bold(b) = (b_alpha)$ 包含按 $alpha in NN_(2d)^n$ 索引的 $B$ 的矩。该表述是 [170, 式 3]。$P_d$ 的最优值是 $op("vol")(S)$ 的上界，因为我们在更大集合上优化。对偶 SDP 是 [86, 式 3.6]，用多项式的平方和表述。[86, 169, 170] 的作者使用 GloptiPoly [85] 实现这些 SDP。下面例子用 Mathematica [102] 计算。我们把线性条件 $bold(m) + hat(bold(m)) = bold(b)$ 纳入 $hat(bold(m))$ 的矩矩阵条件中，直接施加 $M_d (bold(b) - bold(m)) succ.eq 0$。

#ex("14.20", title: [电视屏幕])[
  考虑 $S = {(x, y) in [-1.2, 1.2]^2 divides f(x, y) >= 0} subset RR^2$，其中 $f = -q$ 是 (14.6) 中的四次多项式。该凸集如图 14.2 与 14.4 所示。回忆例 14.9 中 $op("vol")(S) = 3.7081599447...$。

  现在尝试上面的 SDP 表述，取 $d = 10$。矩矩阵 $M_(10)(bold(m))$ 与 $M_(10)(bold(b) - bold(m))$ 格式为 $66 times 66$。例如，第二个矩阵形如

  #dmath[$ M_(10)(bold(b) - bold(m)) = mat(4 - m_((0,0)), -m_((0,1)), 4/3 - m_((0,2)), -m_((0,3)), ···; -m_((0,1)), 4/3 - m_((0,2)), -m_((0,3)), 4/5 - m_((0,4)), ···; 4/3 - m_((0,2)), -m_((0,3)), 4/5 - m_((0,4)), -m_((0,5)), ···; -m_((0,3)), 4/5 - m_((0,4)), -m_((0,5)), 4/7 - m_((0,6)), ···; dots.v, dots.v, dots.v, dots.v, dots.down). $]

  局部化矩阵 $M_8 (f_1 bold(m))$ 格式为 $45 times 45$。其 $(alpha, beta)$ 元素等于

  #dmath[$ m_(alpha+beta) - m_((4,0)+alpha+beta) - m_((0,4)+alpha+beta) - 1/100 m_((1,1)+alpha+beta). $]

  半定规划 $P_(10)$ 的最优值为 $4.4644647361...$，$P_(14)$ 的最优值为 $4.3679560947...$，$P_(18)$ 给出 $4.3241824171...$。这些数是实际体积的上界，如所预测。然而这些界远离真值。 ⋄
]

#ex("14.21", title: [椭圆体])[
  考虑 $f(x, y, z) = 1 - x^2 - y^2 - z^2 + 2 x y z$。它定义椭圆体 $S = {(x, y, z) in [-1, 1]^3 divides f(x, y, z) >= 0} subset RR^3$，如图 14.1 与 14.4 所示。由例 14.1 已知 $op("vol")(S) = pi^2/2 = 4.934802202...$。由 SDP (14.20) 对 $d = 4, 8, 12$ 计算的上界分别为 $7.3254012963...$、$6.6182632506...$ 与 $6.303035372...$。这些数仍相当差。 ⋄
]

#fig("14.4", [左：例 14.20 中的电视屏幕。右：例 14.21 中的椭圆体。], image("../figures/fig-14-4.png", width: 78%))

例 14.20 与 14.21 表明 SDP 逼近的收敛相当慢。为改进它，使用 *Stokes 约束*方法。这在 [169, 170] 中引入。下面解释。在线性规划 $P^*$ (14.19) 与 SDP 层级 (14.20) 中，我们旨在用连续函数（分别多项式）逼近分段可微函数 $bold(1)_S$。这产生著名的 *Gibbs 效应*，在 SDP 的多项式解中于 $S$ 的边界附近产生许多振荡。

为弥补这一点，加入不改变无穷维 LP 问题但向有限维 SDP 添加更多信息的线性约束。一种具体方法使用 Stokes 定理以及 $f$ 在 $S = {f >= 0}$ 的边界 $partial S$ 上为零的事实。

令 $U$ 是 $RR^n$ 中的开区域，其欧几里得闭包是我们的半代数集 $S$。由于 $partial S$ 是多项式的零点集，它几乎处处光滑。经典 Stokes 定理适用。该定理断言，对 $RR^n$ 上任意 $(n-1)$-微分形式 $omega$，有 $integral_(partial S) omega = integral_S d omega$。Stokes 定理的一个推论是 Gauss 公式

#dmath[$ integral_(partial S) V(x) · N(x) d x = integral_S div V(x) d x. $]

这里 $V(x)$ 是向量场，$div$ 表示散度算子，$N(x)$ 是代数簇 $partial S$ 的外向单位法向量场，积分关于各自域上的标准测度。若向量场是标量场乘以常向量 $c in RR^n$，即 $V(x) = v(x) c$，且 $nabla v(x)$ 表示 $v$ 在 $x$ 处的梯度，则

#dmath[$ c · integral_(partial S) v(x) N(x) d x = integral_S div(v(x) c) d x = c · integral_S nabla v(x) d x. $]

该公式成立是因为 $div(v(x) c) = nabla v(x) · c + v(x) · div(c)$，而常向量的散度为零。由于该恒等式对每个 $c in RR^n$ 成立，有

#eqn("14.21")[$ integral_(partial S) v(x) · N(x) d x = integral_S nabla v(x) d x. $]

若在 $partial S$ 上 $v = 0$，则 (14.21) 左端为零。这可以用测度与分布表示，并按 [170, 式 17 与注记 3] 加入 (14.18) 与 (14.19)。在我们的 SDP 层级中，Stokes 约束写为如下。令

#dmath[$ v(x) = f(x) x^alpha $]

对任意多重指标 $alpha in NN^n$，满足 $abs(alpha) <= d + 1 - deg f$。为弥补 Gibbs 效应，要求

#dmath[$ ⟨nabla f(x) x^alpha, x^beta⟩ = m_beta = 0. $]

这为上述每个 $alpha$ 产生 $n$ 个新线性条件。

#ex("14.22")[
  对例 14.20 中的 SDP，给定 $alpha$ 的 Stokes 约束为：

  #dmath[$ alpha_1 m_(alpha + (-1, 0)) - (alpha_1 + 4) m_(alpha + (3, 0)) - alpha_1 m_(alpha + (-1, 4)) - (alpha_1 + 1)/100 m_(alpha + (0, 1)) = 0, $]
  #dmath[$ alpha_2 m_(alpha + (0, -1)) - alpha_2 m_(alpha + (4, -1)) - (alpha_2 + 4) m_(alpha + (0, 3)) - (alpha_2 + 1)/100 m_(alpha + (1, 0)) = 0. $]

  对例 14.21 中的 SDP，Stokes 约束为：

  #dmath[$ alpha_1 m_(alpha + (-1, 0, 0)) - (alpha_1 + 2) m_(alpha + (1, 0, 0)) - alpha_1 m_(alpha + (-1, 2, 0)) - alpha_1 m_(alpha + (-1, 0, 2)) + 2(alpha_1 + 1) m_(alpha + (0, 1, 1)) = 0, $]
  #dmath[$ alpha_2 m_(alpha + (0, -1, 0)) - alpha_2 m_(alpha + (2, -1, 0)) - (alpha_2 + 2) m_(alpha + (0, 1, 0)) - alpha_2 m_(alpha + (0, -1, 2)) + 2(alpha_2 + 1) m_(alpha + (1, 0, 1)) = 0, $]
  #dmath[$ alpha_3 m_(alpha + (0, 0, -1)) - alpha_3 m_(alpha + (2, 0, -1)) - alpha_3 m_(alpha + (0, 2, -1)) - (alpha_3 + 2) m_(alpha + (0, 0, 1)) + 2(alpha_3 + 1) m_(alpha + (1, 1, 0)) = 0. $]

  表 14.1 比较 (14.20) 中有无 Stokes 约束的最优值。 ⋄
]

#tab("14.1", [(14.20) 在例 14.20 与 14.21 中有无 Stokes 约束的最优值。“max $P_d$”列显示最优值，“time”列给出在 Mathematica [102] 中运行命令 `SemidefiniteOptimization` 的时间（秒）。], table(
  columns: 7,
  align: center,
  stroke: (x, y) => if y <= 2 { (top: 0.7pt, bottom: 0.4pt) } else { none },
  inset: 3.6pt,
  table.cell(colspan: 3, text(size: 8.2pt)[$S$]), table.cell(colspan: 2, text(size: 8.2pt)[无 Stokes]), table.cell(colspan: 2, text(size: 8.2pt)[有 Stokes]),
  text(size: 8.2pt)[体积], text(size: 8.2pt)[$d$], text(size: 8.2pt)[$max P_d$], text(size: 8.2pt)[时间], text(size: 8.2pt)[$max P_d$], text(size: 8.2pt)[时间], text(size: 8.2pt)[$S$],
  table.cell(rowspan: 3, text(size: 8.2pt)[$3.708159...$]), text(size: 8.2pt)[$10$], text(size: 8.2pt)[$4.464464...$], text(size: 8.2pt)[$0.621093$], text(size: 8.2pt)[$3.709994...$], text(size: 8.2pt)[$0.482376$], table.cell(rowspan: 3, text(size: 8.2pt)[电视屏幕]),
  text(size: 8.2pt)[$15$], text(size: 8.2pt)[$4.367956...$], text(size: 8.6pt)[$3.545369$], text(size: 8.2pt)[$3.708191...$], text(size: 8.2pt)[$3.738137$],
  text(size: 8.2pt)[$20$], text(size: 8.2pt)[$4.324182...$], text(size: 8.2pt)[$14.906281$], text(size: 8.2pt)[$3.708163...$], text(size: 8.2pt)[$20.592531$],
  table.cell(rowspan: 3, text(size: 8.2pt)[$4.934802...$]), text(size: 8.2pt)[$4$], text(size: 8.2pt)[$7.325401...$], text(size: 8.2pt)[$0.124392$], text(size: 8.2pt)[$5.612716...$], text(size: 8.2pt)[$0.077315$], table.cell(rowspan: 3, text(size: 8.2pt)[椭圆体]),
  text(size: 8.2pt)[$8$], text(size: 8.2pt)[$6.618263...$], text(size: 8.2pt)[$7.222441$], text(size: 8.2pt)[$4.976796...$], text(size: 8.2pt)[$7.178571$],
  text(size: 8.2pt)[$12$], text(size: 8.2pt)[$6.303035...$], text(size: 8.2pt)[$696.886298$], text(size: 8.2pt)[$4.937648...$], text(size: 8.2pt)[$1105.619231$],
))

如表 14.1 所示，带 Stokes 约束的收敛比不带它们快得多。直观上，现在把（对偶）Stokes 约束加入 $P^*$ (14.19) 后，我们逼近的函数不只是 $S$ 的示性函数。对 Stokes 约束变体的详细解释在 [169] 中给出。作者证明，加入这些约束后，新 $P^*$ 的最优解成为最小值。这消除了各种 Gibbs 效应，并保证更快收敛。在 [169] 中，作者提到，从数值实验看，有理由期望原 Stokes 约束与新 Stokes 约束等价，但尚未有形式证明。

本章考虑仅由一个多项式不等式定义的半代数集 (14.1)。这一限制是为了简化阐述。14.2 与 14.3 节介绍了计算其体积的两种方法。我们没有对它们作比较：这是未来研究的主题。两种方法都适用于任意半代数集，后者可以写成基本半代数集 (14.2) 的有限并。总之，计算体积对度量代数几何很重要。
