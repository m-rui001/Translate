#import "../style.typ": *
#import "cetz_figs.typ": fig83

#chapter(8, [子集几何])

到目前为止，我们研究了渗流系统的几何学。现在，我们将逐步讨论渗流系统中发生的物理过程。我们已经讨论了该系统的一个物理性质——贯穿簇的密度，并发现可以为密度 $P$ 作为系统孔隙率（占据概率）$p$ 的函数建立理论。为了讨论其他物理性质，我们需要清晰描述渗流阈值附近渗流系统的几何结构。在本章中，我们将发展一种简化的几何描述；在讨论无序介质中的物理过程时，它将是十分有用甚至必不可少的。我们将引入贯穿簇的各种子集——它们在特定物理过程中扮演角色。我们将从单连通键、骨架与悬空端开始，并用渗流系统的团块模型给出贯穿簇的简化图像 [2, 9, 16, 34]。

#section("8.1", [单连通键])

我们首先从贯穿簇的一个子集——单连通格点（或键）集合——开始。这将说明何谓子集，以及子集如何与物理问题相联系。

#defbox([单连通格点])[
单连通格点是这样一种格点：如果把它移除，贯穿簇将不再贯穿。
]

我们可以把它与一个物理性质联系起来：如果研究贯穿簇中的流体流动，所有流体都必须经过单连通格点。这些格点也常被称为*红格点*，因为如果研究一组随机电阻，最大的电流必须经过单连通键，它们因此会发热而变“红”。图 8.1 给出了贯穿簇若干子集的例子，包括单连通键。

#fig("8.1", image("../figures/fig8_1.svg", width: 88%), [$p = p_c$ 时 $256 times 256$ 键渗流系统中贯穿簇、单连通键（红色）、骨架（蓝色）与悬空端（绿色）的示意图。（图由 Martin Søreng 提供。）])

#topic[标度假设]
我们已经知道，贯穿簇可以用质量标度关系 $M prop L^D$ 描述，其中 $D$ 称为贯穿簇的分形维数。这里我们将提出一个大胆的假设，并加以证实：我们假设贯穿簇的子集也服从类似的标度关系。例如，我们假设单连通格点的质量 $M_(S C)$ 具有标度形式

#eqn("8.1", $ M_(S C) prop L^(D_(S C)) , $)

其中称 $D_(S C)$ 为单连通格点的分形维数。由于单连通格点集合是贯穿簇的子集，我们知道 $M_(S C) <= M$。因此有

#eqn("8.2", $ D_(S C) <= D . $)

基于这个简单的例子，我们将把方法推广到贯穿簇的其他子集。不过，首先我们引入一个新概念——贯穿簇上的自避路径。

#section("8.2", [团簇上的自避路径])

渗流研究的是连通性，我们关心的许多物理性质取决于贯穿簇上两个相对边缘之间各种形式的连接路径。我们可以通过研究自避路径（SAP）来讨论边缘之间连通路径的结构。*自避路径*（Self-Avoiding Path，SAP）是一组相连的格点，对应于在贯穿簇上从一侧走到相对另一侧的一条不自交的行走路径。

#topic[最短路径]
两边缘之间的最短路径称为两边缘间的最短 SAP。（注意可能不止一条路径满足这一条件，我们随机选择其中一条。）我们称之为*最短路径*，记其长度为 $L_(min)$。这里的长度指路径中的格点数，我们也称之为路径的质量 $M_(min) = L_(min)$。下面我们用质量而非长度来描述路径。

我们假设最短路径的质量也按如下标度形式随系统尺寸标度：

#eqn("8.3", $ M_(min) prop L^(D_(min)) . $)

这里我们引入了最短路径的标度指数 $D_(min)$。

#topic[最长路径与平均路径]
类似地，我们把两边缘之间最长的 SAP 称为最长路径，其质量为 $M_(max)$。同样假定其质量具有标度形式 $M_(max) prop L^(D_(max))$。我们注意到 $M_(min) <= M_(max)$，因此指数也满足类似关系：

#ceq($ D_(min) <= D_(max) . $)

我们还引入*平均路径*这一术语，它指连接系统相对两侧的所有可能 SAP 的平均质量（长度），$chevron.l M_(S A P) chevron.r prop L^(D_(S A P))$。维数 $D_(S A P)$ 将介于最短路径与最长路径的维数之间。

#topic[骨架]
#defbox([所有自避路径的交集])[
SAP 的概念也可以用来讨论团簇的物理性质，就像我们讨论单连通键时所看到的那样。单连通键集合就是连接两侧的所有 SAP 的交集，即任何路径要连通两侧都必须经过的点集。由这个定义注意到 $D_(S C) < D_(min)$；后面我们将看到 $D_(S C) = 1/nu$，它对二维系统小于 1。
]

#topic[所有自避路径的并集]
另一个有用的集合是连接团簇两个边缘的所有 SAP 的并集。这个集合称为*骨架*，其维数为 $D_B$。

#defbox([骨架])[
骨架是贯穿簇上连接两个相对边缘的所有自避路径的并集。
]

这个集合对随机多孔材料有一个简单的物理解释：它对应于在材料两端施加压力时可供流体流动的格点。其余的格点称为*悬空端*。骨架是至少存在两条不同路径通向它的所有格点——每个方向各有一条路径。其余格点只有一条（自避）路径通向它，我们把这类格点的集合称为悬空端。贯穿簇由骨架加悬空端组成，如图 8.2 所示。因此悬空端是团簇中可以通过移除单个键而被切掉的部分。

#fig("8.2", image("../figures/fig8_2.png", width: 88%), [$512 times 512$ 格点渗流系统中贯穿簇由骨架（红色）与悬空端（蓝色）组成的示意图：(a) $p = 0.58$，(b) $p = 0.59$，(c) $p = 0.61$。])

我们得到了如下描述穿过团簇的各种路径子集的指数层级：

#eqn("8.4", $ D_(S C) <= D_(min) <= D_(S A P) <= D_(max) <= D_B <= D <= d . $)

#topic[悬空端的标度]
一般地，我们会发现骨架的维数 $D_B$ 小于贯穿簇的维数。例如在二维中，我们发现 $D_B ≃ 1.6$，而 $D ≃ 1.89$。这对骨架与悬空端的相对大小有影响。

贯穿簇由骨架和悬空端组成，因此贯穿簇的质量 $M$ 必须等于骨架质量与悬空端质量之和：$M = M_B + M_(D E)$。由于已知 $M prop L^D$ 且 $M_B prop L^(D_B)$，我们得到

#eqn("8.5", $ M_(D E) = M - M_B = M_0 L^D - M_(0, B) L^(D_B) , $)

其中 $M_0$ 与 $M_(0, B)$ 是常数前因子。为了看出 $L -> infinity$ 时会发生什么，我们除以 $M$：

#eqn("8.6", $ (M_(D E)) / M = 1 - (M_(0, B) L^(D_B)) / (M_0 L^D) = 1 - c L^(D_B - D) , $)

由于 $D_B <= D$，我们看到当 $L$ 趋于无穷时比值 $M_(D E) / M$ 趋于常数（1）。因此我们发现 $M_(D E) prop M prop L^D$。这还意味着当系统尺寸趋于无穷时大部分质量都在悬空端中，即骨架在系统总质量中所占比例随系统尺寸增大而越来越小。

#topic[子集标度的论证]
我们可以为各种子集为什么应按不同指数随系统尺寸 $L$ 标度提供一个更好的论证。注意到质量之间必须满足如下关系：

#eqn("8.7", $ L^1 <= M_(min) <= M_(S A P) <= M_(max) <= M_(B B) <= M <= L^d , $)

其中第一个不等式 $L^1 <= M_(min)$ 成立，因为即使最短路径也必须至少有长度 $L$ 才能从一侧到达相对一侧。

现在，如果这对所有 $L$ 值都成立，那么可以论证：由于所有质量都夹在两个标度关系 $L^1$ 与 $L^d$ 之间，中间的各个质量 $M_x$ 也必须是以某个幂指数标度的幂律 $M_x prop L^(D_x)$，且指数层级由 (8.4) 给出。

#topic[贯穿簇的团块模型]
现在让我们尝试把对贯穿簇的几何描述表述为一个贯穿簇的模型 [36]。我们已经发现，贯穿簇可以先分成两部分：骨架与悬空端。骨架又可以分成两部分：存在若干平行路径的团块（blob）集合，以及把团块彼此连接、把团块与悬空端连接起来的单连通格点集合。于是我们得到一个包含三个组分的模型：

#blist(
  [悬空端；],
  [存在若干平行路径的团块集合；],
  [把团块彼此以及把团块与悬空端连接起来的单连通点。]
)

每个团块与悬空端本身又具有由悬空端、含平行路径的团块以及单连通键组成的类似子结构，如图 8.3 所示。这一团簇的卡通图像为渗流团簇的几何结构提供了非常有用的直觉，在下一章讨论无序系统物理时我们将用到它。

#fig("8.3", fig83(), [渗流团簇的层级团块模型示意图，其中画出骨架（粗线）、单连通键（红色）与团块（蓝色）。])

#topic[贯穿簇各子集的质量标度指数]
这些指数既可以通过数值模拟求得（在 $p = p_c$ 处测量各种子集的质量作为系统尺寸的函数），也可以通过重整化群方法求得。使用本书代码由计算机模拟得到的数值结果列于表 8.1。你可以在维基百科关于渗流临界指数的页面上找到渗流系统中各指数的最新结果：https://en.wikipedia.org/wiki/Percolation_critical_exponents。

#tab("8.1", [二维中各种子集类型的已知指数列表], table(
  columns: (auto, auto, auto, auto, auto, auto, auto),
  align: center + horizon,
  stroke: 0.5pt + luma(150),
  inset: (x: 6pt, y: 4pt),
  table.header([$d$], [$D_(S C)$], [$D_min$], [$D_max$], [$D_B$], [$D$], [$D_(D E)$]),
  [2], [0.75], [1.1], [1.5], [1.6], [1.89], [1.89],
))

#section("8.3", [重整化计算])

现在我们用重整化群方法讨论 $p = p_c$ 处贯穿簇各子集的标度指数。为此，我们将采用 Hong 与 Stanley [17] 针对二维正方形晶格键渗流的重整化过程；我们已经发现该重整化过程给出渗流阈值的精确结果 $p_c = p^* = 1/2$，它是一个映射不动点。

我们的策略是假定原晶格中所有键的质量为 $M = 1$，然后求长度按 $b$ 重标度后重整化晶格中的质量 $M'$。对于表现自相似标度的性质，我们预期

#eqn("8.8", $ M' prop b^(D_x) M , $)

其中 $D_x$ 表示所考察特定子集的维数。我们可以用它由

#eqn("8.9", $ D_x = (ln(M' / M)) / (ln b) $)

确定分形指数 $D_x$。

我们将通过计算 H 胞的平均质量来完成这一点：对每种构型取所关心子集的质量 $M_x(c)$，乘以该构型的概率，再对所有构型求和：

#eqn("8.10", $ chevron.l M chevron.r = sum_c M_x(c) P(c) . $)

现在我们已经算出原 $2 times 2$ 晶格中的平均质量，它应当对应于平均重整化质量 $chevron.l M' chevron.r = p' M'$，即重整化键的质量 $M'$ 乘以该键存在的概率 $p'$。也就是说，我们将由

#eqn("8.11", $ p' M' = sum_c M(c) P(c) $)

求 $M'$。

我们将在非平凡不动点 $p = p^* = 1/2 = p_c$ 处研究系统。二维键重整化的贯穿构型 $c$ 及其概率和各个子集的质量列于表 8.2。

#tab("8.2", [由从团簇一侧走到相对另一侧的自避路径集合定义的各种贯穿簇子集的指数数值。最后一行给出二维系统数值模拟得到的指数。原表第二列的 H 胞构型示意图见图 7.10(d)。], table(
  columns: (auto, auto, auto, auto, auto, auto, auto, auto),
  align: center + horizon,
  stroke: 0.5pt + luma(150),
  inset: (x: 4.5pt, y: 3pt),
  text(size: 8.4pt)[$c$], text(size: 8.4pt)[$P(c)$], text(size: 8.4pt)[$M_(S C)$], text(size: 8.4pt)[$L_min$], text(size: 8.4pt)[$L_(A V G)$], text(size: 8.4pt)[$L_max$], text(size: 8.4pt)[$M_(B B)$], text(size: 8.4pt)[$M$],
  [1], [$p^5 (1-p)^0$], [0], [2], [2.5], [3], [5], [5],
  [2], [$p^4 (1-p)^1$], [0], [2], [2], [2], [4], [4],
  [3], [$4 p^4 (1-p)^1$], [1], [2], [2.5], [3], [4], [4],
  [4], [$2 p^3 (1-p)^2$], [2], [2], [2], [2], [2], [3],
  [5], [$2 p^3 (1-p)^2$], [3], [3], [3], [3], [3], [3],
  [6], [$4 p^3 (1-p)^2$], [2], [2], [2], [2], [2], [3],
  [7], [$2 p^2 (1-p)^3$], [2], [2], [2], [2], [2], [2],
  [$chevron.l M_x chevron.r$], [], [$26/2^5$], [$34/2^5$], [$36.5/2^5$], [$39/2^5$], [$47/2^5$], [$53/2^5$],
  [$D_x$], [], [$(ln(13/8))/(ln 2)$], [$(ln(17/8))/(ln 2)$], [$(ln(73/32))/(ln 2)$], [$(ln(39/16))/(ln 2)$], [$(ln(47/16))/(ln 2)$], [$(ln(53/16))/(ln 2)$],
  [$D_x$], [], [0.7004], [1.0875], [1.1898], [1.2854], [1.5546], [1.7279],
  [$D_(x, n)$], [], [$3/4$], [1.13], [], [1.4], [1.6], [$91/48$],
))

用重整化群方法估计指数，展示了重整化论证的威力。类似的论证将用于处理渗流系统的其他性质。

#section("8.4", [确定性分形模型])

我们已经发现可以精确计算无限维与一维系统的行为。然而对于 $d = 2$ 或 $d = 3$ 这类有限维系统，我们必须依靠数值模拟与重整化群论证来确定指数与系统行为。不过，为了学习具有标度行为的系统物理性质，我们也许能够构造包含渗流团簇许多重要特征的更简单模型。例如，我们可以引入确定性的迭代分形结构，它们重现 $p = p_c$ 处渗流团簇的许多重要性质，但本身是确定性系统。其思想是可以用这样的系统来研究分形结构上的其他物理性质。

#topic[Mandelbrot-Given 曲线]
具有 $p = p_c$ 处渗流团簇许多重要特征的迭代分形结构的一个例子是 Mandelbrot-Given 曲线。该曲线由图 8.4 描述的迭代过程生成。每经过一代，长度按因子 $b = 3$ 重标度，质量按因子 8 倍重标度。也就是说，对第 $l$ 代，质量为 $m(l) = 8^l$，团簇的线度为 $L(l) = 3^l$。若假定标度形式 $m = L^D$，则得到

#eqn("8.12", $ D = (ln 8) / (ln 3) ≃ 1.89 . $)

这与渗流团簇的分形维数相似得令人惊讶。我们还可以考察其他维数，例如单连通键、最短路径、最长路径与骨架的维数。

#fig("8.4", image("../figures/fig8_4.svg", width: 58%), [Mandelbrot-Given 曲线前三代的示意图。每次迭代长度按因子 $b = 3$ 重标度，整个结构的质量增大 8 倍。因此分形维数为 $D = ln 8 / ln 3 ≃ 1.89$。])

#topic[单连通键]
让我们先讨论单连通键。在第 0 代，系统只是一条单键，单连通键的长度 $L_(S C)$ 为 1。在第一代，有两条单连通键；在第二代，有四条单连通键。一般关系为

#eqn("8.13", $ L_(S C) = 2^l , $)

其中 $l$ 是结构的代数。因此单连通键的维数 $D_(S C) = ln 2 / ln 3 ≃ 0.63$，应与二维渗流的精确值 $D_(S C) = 3/4$ 相比较。

#topic[最短路径]
对所有代而言，最短路径都将是径直穿过结构的路径，因此最短路径长度等于结构的长度。于是标度维数为

#ceq($ D_(min) = 1 . $)

#topic[最长路径]
最长路径每次迭代增大 5 倍，因此最长路径的维数为 $D_(max) = ln 5 / ln 3 ≃ 1.465$。

#topic[骨架]
类似地可以求得骨架质量每次迭代增大 6 倍，因此骨架的维数为 $D_B = ln 6 / ln 3 ≃ 1.631$。

#topic[模型系统]
这种确定性迭代分形可以用来快速计算分形系统上的各种性质，也可以作为有用的层级晶格，用于模拟研究分形结构上发生的过程。

#section("8.5", [空隙度（Lacunarity）])

分形维数描述了 $p = p_c$ 处渗流团簇这类结构的标度性质。然而，具有相同分形维数的结构可能外观非常不同。作为例子，让我们研究 5.3 节引入的 Sierpiński 垫片的几种变体。如图 8.5 所示，我们可以为分形的迭代生成构造若干规则，它们都产生相同的分形维数，但视觉外观不同。图 8.5 中两个例子的分形维数都是 $D = ln 3 / ln 2$，但随着每一代所用三角形数目的增加，结构变得更加均匀。如何量化这种差别呢？

#fig("8.5", image("../figures/fig8_5.svg", width: 80%), [Sierpiński 垫片的两个版本。在版本 1 中，下一代由上一代的 3 个结构构成，空间重标度因子为 $b = 3$；在版本 2 中，下一代由上一代的 9 个结构构成，空间重标度因子为 $b = 6$。所得分形维数为 $D_2 = ln 9 / ln 4 = ln 3^2 / ln 2^2 = ln 3 / ln 2 = D_1$。因此两个结构具有相同的分形维数，但版本 1 的涨落很大，而版本 2 的更均匀。])

#topic[质量分布]
为了量化这种差别，Mandelbrot 提出了*空隙度*（lacunarity）的概念。我们通过质量分布来测量空隙度。如 5.3 节所解释的，可以用计盒法刻画并测量分形结构的分形维数。把结构（例如渗流团簇）划分为尺寸为 $ell$ 的盒子。在每个盒子 $i$ 中，质量为 $m_i(ell)$。分形维数通过计算尺寸为 $ell$ 的每个盒子的平均质量得到：

#eqn("8.14", $ chevron.l m_i(ell) chevron.r_i = A ell^D . $)

然而各盒子中的质量 $m(ell)$ 会有涨落，由分布 $P(m, ell)$ 刻画，它给出尺寸为 $ell$ 的盒子中质量为 $m$ 的概率。我们可以用其各阶矩来刻画这一分布：

#eqn("8.15", $ chevron.l m^k(ell) chevron.r = A_k ell^(k D) , $)

其中这种特定的标度形式意味着结构是*单分形*（unifractal）的：所有阶矩的标度指数之间呈线性关系。

#topic[单分形标度]
对于单分形结构，我们预期质量分布具有标度形式

#eqn("8.16", $ P(m, ell) = ell^x f(m / ell^D) , $)

其中标度指数 $x$ 尚未确定。在这种情况下，各阶矩可以通过对概率密度积分求得：

#eqn("8.17", $ chevron.l m^k chevron.r = integral P(m, ell) m^k dd m $)
#eqn("8.18", $ quad = integral m^k ell^x f(m / ell^D) dd m $)
#eqn("8.19", $ quad = ell^(k D + x + D) integral (m / ell^D)^k f(m / ell^D) dd (m / ell^D) $)
#eqn("8.20", $ quad = ell^(D(k + 1) + x) integral x^k f(x) dd x . $)

我们可以由零阶矩的标度（即概率密度的归一化）确定未知标度指数 $x$：$chevron.l m^0 chevron.r = 1$ 意味着 $D(0 + 1) + x = 0$，因此 $x = -D$。所以质量分布的标度假设为

#eqn("8.21", $ P(m, ell) = ell^(-D) f(m / ell^D) . $)

并且我们发现各阶矩可以写成

#eqn("8.22", $ chevron.l m^k chevron.r = ell^(D(k + 1) - D) integral x^k f(x) dd x = A_k ell^(k D) , $)

正如我们上面所假定的。因此，质量分布由分布 $P(m, ell)$ 刻画，而后者又由分形维数 $D$ 与给出分布形状的标度函数 $f(u)$ 描述。

#topic[质量分布的性质]
质量分布可能很宽，这对应于“大孔洞”；也可能很窄，对应于更均匀的质量分布。分布的宽度可以用质量相对平均质量的均方偏差来刻画：

#eqn("8.23", $ Delta = (chevron.l m^2 chevron.r - chevron.l m chevron.r^2) / (chevron.l m chevron.r^2) = (A_2 - A_1^2) / (A_1^2) . $)

这个数描述了质量分布关系中标度关系之外的另一方面，可用于刻画分形集合。对于渗流问题，假定这个数是普适的，与晶格类型无关，但依赖于系统的嵌入维数。

#heading(level: 2, outlined: false, bookmarked: false)[习题]

#exercise("8.1", [单连通键], [
  使用正文中的示例程序找出单连通键。
  #parts(
    ([（a）], [运行程序以可视化单连通键。你能理解这个算法是如何找出单连通键的吗？为什么有些键颜色不同？]),
    ([（b）], [对 $p = p_c$ 求单连通键的质量 $M_(S C)$ 作为系统尺寸 $L$ 的函数，并用它估计指数 $D_(S C)$：$M_(S C) prop L^(D_(S C))$。]),
    ([（c）], [你能求出 $P_(S C) = M_(S C) / L^d$ 作为 $p - p_c$ 的函数的行为吗？]),
  )
])

#exercise("8.2", [左/右转行走者], [
  我们提供了一个实现左/右转行走者算法的子程序与示例程序。该算法作用于给定的团簇：从团簇的一端出发启动两个行走者。两个行走者只能按照晶格上的连通规则行走，即对最近邻晶格，它们只能走到最近邻格点。左转行走者总是试图从之前的方向向左转；若该格点为空，则尝试次优的格点，即继续直行；若仍为空，则尝试向右转；若还为空，则沿来路退回。右转行走者遵循类似规则，但每一步更倾向于右转。先到达团簇另一端的行走者停下，另一个行走者到达该格点时也停下。两个行走者的路径如图 8.6 所示。两个行走者都访问过的格点构成单连通键。两条行走路径的并集构成团簇的*外周长*（Hull）。
  #parts(
    ([（a）], [使用下面的程序生成并显示 $100 times 100$ 系统的单连通键，并检验所示键确实对应于单连通键。]),
  )

  ```python
  import numpy as np
  import numba

  @numba.njit(cache=True)
  def walk(z):
      # Left turning walker
      # Returns left: nr of times walker passes a site
      # First, ensure that array only has one contact point at
      # left and right : topmost points chosen
      nx = z.shape[0]
      ny = z.shape[1]
      i = np.where(z[0,:] > 0)
      ix0=0 # starting row for walker is always 0
      iy0 = i[0][0] # starting column (first element where
                    # there is a matching column which is zero)
      # First do left-turning walker
      directions = np.zeros((4,2))
      directions[0,0] = -1 # west
      directions[0,1] = 0
      directions[1,0] = 0 # south
      directions[1,1] = -1
      directions[2,0] = 1 # east
      directions[2,1] = 0
      directions[3,0] = 0 # north
      directions[3,1] = 1
      nwalk = 1
      ix = ix0
      iy = iy0
      direction = 0 # 0 = west, 1 = south, 2 = east, 3 = north
      left = np.zeros((nx,ny))
      right = np.zeros((nx,ny))
      while (nwalk > 0):
          left[ix,iy] = left[ix,iy] + 1
          # Turn left until you find an occupied site
          nfound = 0
          while (nfound==0):
              direction = direction - 1
              if (direction < 0):
                  direction = direction + 4
              # Check this direction
              iix = ix + int(directions[direction,0])
              iiy = iy + int(directions[direction,1])
              if (iix >= nx):
                  nwalk = 0 # Walker escaped
                  nfound = 1
                  iix = nx
                  ix1 = ix
                  iy1 = iy
              # Is there a site here?
              elif (iix >= 0):
                  if (iiy >= 0):
                      if (iiy < ny):
                          if (z[iix,iiy] > 0): # site present
                              ix = iix
                              iy = iiy
                              nfound = 1
                              direction = direction + 2
                              if (direction > 3):
                                  direction = direction - 4
      # Right-turning walker
      nwalk = 1
      ix = ix0
      iy = iy0
      direction = 1 # 1 = left, 2 = down, 3 = right, 4 = up
      while (nwalk > 0):
          right[ix,iy] = right[ix,iy] + 1
          # Turn right until you find an occupied site
          nfound = 0
          while (nfound==0):
              direction = direction + 1
              if (direction > 3):
                  direction = direction - 4
              # Check this direction
              iix = ix + int(directions[direction,0])
              iiy = iy + int(directions[direction,1])
              if (iix >= nx):
                  if (iy >= iy1):
                      nwalk = 0 # Walker escaped
                      nfound = 1
                      iix = nx
              # Is there a site here?
              elif (iix >= 0):
                  if (iiy >= 0):
                      if (iiy < ny):
                          if (iix < nx):
                              if (z[iix,iiy] > 0): # site present
                                  ix = iix
                                  iy = iiy
                                  nfound = 1
                                  direction = direction - 2
                                  if (direction < 0):
                                      direction = direction + 4
      return left, right
  ```

  ```python
  from scipy.ndimage import measurements
  # Generate spanning cluster (l-r spanning)
  lx = 200
  ly = 200
  p = 0.595
  ncount = 0
  perc = []
  while (len(perc)==0):
      ncount = ncount + 1
      if (ncount > 1000):
          print("Couldn't make percolation cluster...")
          break
      z=np.random.rand(lx,ly)<p
      lw,num = measurements.label(z)
      perc_x = np.intersect1d(lw[0,:],lw[-1,:]) # Percolating?
      perc = perc_x[np.where(perc_x > 0)]
      print("ncount = ",ncount)
  ```

  ```python
  import matplotlib.pyplot as plt
  if len(perc) > 0:
      zz = (lw == perc[0])
      # zz now contains the spanning cluster
      plt.figure(figsize=(15,8)) # Display spanning cluster
      plt.subplot(2,3,1)
      plt.imshow(zz, interpolation='nearest', origin='lower')
      l,r = walk(zz)
      plt.subplot(2,3,2)
      plt.imshow(l, interpolation='nearest', origin='lower')
      plt.subplot(2,3,3)
      plt.imshow(r, interpolation='nearest', origin='lower')
      plt.subplot(2,3,4)
      zzz = l*r # Find points where both l and r are non-zero
      plt.imshow(zzz, interpolation='nearest', origin='lower')
      plt.subplot(2,3,5)
      zadd = zz + zzz
      plt.imshow(zadd, interpolation='nearest', origin='lower')
  ```

  #parts(
    ([（b）], [测量维数 $D_(S C)$。]),
    ([（c）], [修改程序，求 $100 times 100$ 系统中贯穿簇的外周长（Hull）。]),
    ([（d）], [测量周长的维数 $D_P$。]),
    ([（e）], [（进阶）为 $P_H(p, L)$（$p > p_c$ 时格点属于外周的的概率，作为 $p$ 与 $L$ 的函数）的行为建立理论。]),
    ([（f）], [（进阶）对 $L = 512 times 512$ 测量 $P_H(p, L)$ 作为 $p$ 的函数的行为。]),
  )
])

#fig("8.6", image("../figures/fig8_6.svg", width: 62%), [左转/右转行走者的示意图。])
