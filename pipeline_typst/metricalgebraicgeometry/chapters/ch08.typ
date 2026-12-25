// 第 8 章 Voronoi 胞腔
#import "../style.typ": *
#import "../figures.typ": *

= Voronoi 胞腔

每个实代数簇 $X$ 都确定其环境欧几里得空间 $RR^n$ 的一个 Voronoi 分解。这是把 $RR^n$ 分成 Voronoi 胞腔的划分，每个点 $y in X$ 对应一个胞腔。$y in X$ 的 Voronoi 胞腔是 $RR^n$ 中在 $X$ 上最近点为 $y$ 的点的集合。因此，$u$ 位于 $y$ 的 Voronoi 胞腔中，如果 $d(u, X) = d(u, y)$。Voronoi 胞腔是 $X$ 在 $y$ 处法空间中的凸半代数集。大多数读者熟悉 $X$ 为有限集的情形。本章研究簇的 Voronoi 胞腔，主要关注其代数边界。我们只针对欧几里得度量考虑它们，但研究第 5 章 Wasserstein 距离 [16] 或第 11 章 Kullback–Leibler 散度 [5] 下的 Voronoi 胞腔也很有意义。和之前一样，$⟨dot, dot⟩$ 表示欧几里得内积。

== Voronoi 基础

设 $X$ 是 $RR^n$ 的有限子集。$y in X$ 的 Voronoi 胞腔收集所有在 $X$ 中最近点为 $y$ 的点。记欧几里得范数为 $d(u, x) = norm(u - x)$，Voronoi 胞腔等于

#eqn("8.1")[$ op("Vor")_X (y) := { u in RR^n divides y in argmin_(x in X) d(u, x) }. $]

对这些胞腔及其对构型 $X$ 的依赖性的研究，在计算几何及其众多应用中无处不在。我们从如下事实开始：Voronoi 胞腔是（可能无界的）凸多面体，至多有 $abs(X) - 1$ 个面。

#prop("8.1")[
  有限集 $X subset RR^n$ 中点 $y$ 的 Voronoi 胞腔是多面体

  #eqn("8.2")[$ op("Vor")_X (y) = { u in RR^n divides ⟨u, x - y⟩ <= 1/2 (norm(x)^2 - norm(y)^2) quad "对所有" x in X \\ {y} }. $]
]

#proof[
  按定义，Voronoi 胞腔 $op("Vor")_X (y)$ 由所有满足对所有 $x in X \\ {y}$ 有 $d(u, x) >= d(u, y)$ 的点 $u$ 组成。这等价于 $norm(u - x)^2 - norm(u - y)^2$ 非负。但该表达式等于 $norm(x)^2 - norm(y)^2 - 2⟨u, x - y⟩$。要点是二次项消失，因此该表达式关于 $u$ 是线性的。 
]

随着 $y$ 遍历集合 $X$，Voronoi 胞腔的汇集也称为 $X$ 的 *Voronoi 图*。这是把 $RR^n$ 多面体剖分成有限多个凸胞腔。

现在改变视角，把有限集 $X$ 替换为正维数的实代数簇。因此，设 $X$ 是 $RR^n$ 中余维为 $c$ 的实代数簇，考虑点 $y in X$。Voronoi 胞腔 $op("Vor")_X (y)$ 按之前方式定义。它由 $RR^n$ 中所有满足如下条件的点 $u$ 组成：$y$ 到 $u$ 的距离小于或等于任何其他点 $x in X$ 到 $u$ 的距离。式 (8.2) 仍成立，我们得出 $op("Vor")_X (y)$ 是凸集。我们寻求 $RR^n$ 中的 Voronoi 图 ${op("Vor")_X (y)}_(y in X)$，其中 $y$ 遍历簇 $X$ 中所有（无穷多个）点。

#prop("8.2")[
  若 $y$ 是簇 $X$ 的光滑点，则其 Voronoi 胞腔 $op("Vor")_X (y)$ 是 $c$ 维仿射法空间

  #dmath[$ N_X (y) := y + N_y X = { u in RR^n divides u - y "垂直于" X "在" y "处的切空间" } $]

  中的凸半代数满维子集。
]

#proof[
  固定 $u in op("Vor")_X (y)$。考虑 $X$ 中靠近 $y$ 的任意点 $x$，令 $v = x - y$。(8.2) 中的不等式蕴涵 $⟨u, v⟩ <= 1/2 (norm(y + v)^2 - norm(y)^2) = ⟨y, v⟩ + 1/2 norm(v)^2$。对 $X$ 在 $y$ 处切空间中的任意 $w$，存在 $v = epsilon w + O(epsilon^2)$ 使得 $x = y + v$ 位于 $X$ 中。

  上述不等式给出 $⟨u, w⟩ <= ⟨y, w⟩$，把 $w$ 换成 $-w$ 也一样。于是 $⟨u - y, w⟩ = 0$，因此 $u$ 位于法空间 $N_X (y)$ 中。我们已经论证 $op("Vor")_X (y)$ 是凸的。由 Tarski 量词消去定理，它是半代数的。这使我们能从公式 (8.2) 中消去 $x$。最后，Voronoi 胞腔 $op("Vor")_X (y)$ 在 $c$ 维空间 $N_X (y)$ 中是满维的，因为 $y$ 的 $epsilon$-邻域中每个点在 $X$ 中都有唯一最近点。此外，若 $u in N_X (y)$ 且 $abs(u - y) < epsilon$，则 $y$ 必是 $X$ 中离 $u$ 最近的点。 
]

理解簇 $X$ 的 Voronoi 胞腔的一种方法是从 $X$ 中取一个很大但有限的样本，并考虑该样本的 Voronoi 图。这是对所需极限对象的有限逼近。通过取越来越细的样本，Voronoi 图应很好地收敛到具有无穷多个低维区域的剖分，即 Voronoi 胞腔 $op("Vor")_X (y)$。Brandt 与 Weinstein 在 [25] 中针对 $n = 2$ 且 $X$ 为曲线的情形研究了这一过程。图 8.1 给出了类似于 [25, 图 1] 的图示。注意，对 $n >= 3$，Voronoi 胞腔一般不是多面体。

[25] 中的定理 1 指出，在一些温和假设下，此过程中 Voronoi 胞腔的极限确实收敛到 Voronoi 胞腔 $op("Vor")_X (y)$。作者发布了一个有趣的 YouTube 视频，名为 *Mathemaddies’ Ice Cream Map*。请务必观看那部短片！他们的曲线 $X$ 是分隔 Berkeley 市与旧金山湾的海岸线。人们希望在岸边找到许多冰淇淋店。

Voronoi 胞腔 $op("Vor")_X (y)$ 在法空间 $N_X (y)$ 中的拓扑边界记作 $partial op("Vor")_X (y)$。它由 $N_X (y)$ 中在 $X$ 中至少有两个最近点（包括 $y$）的所有点组成。注意 $partial op("Vor")_X (y)$ 包含在 $N_X (y)$ 与第 7 章引入的中轴 $op("Med")(X)$ 的交中。我们关心*代数边界* $partial_"alg" op("Vor")_X (y)$。它是复仿射空间 $N_X (y)_CC tilde.eq CC^c$ 中的超曲面，定义为 $partial op("Vor")_X (y)$ 的 Zariski 闭包。为代数上的一致性，这里的 Zariski 闭包应在 $X$ 的定义域上计算（参见例 8.5）。

#defn("8.3")[
  $y in X$ 处 Voronoi 胞腔的代数边界的次数记为

  #dmath[$ nu_X (y) := deg(partial_"alg" op("Vor")_X (y)). $]
]

正整数 $nu_X (y)$ 称为 $X$ 在 $y$ 处的 *Voronoi 度*。若 $X$ 不可约且 $y$ 是 $X$ 上一般点，则 Voronoi 度 $nu_X (y)$ 与 $y$ 的选择无关。称该整数为簇 $X$ 的 *Voronoi 度*。

#ex("8.4", title: [三维空间中的曲线])[
  设 $X$ 是 $RR^3$ 中一般代数曲线。对 $y in X$，Voronoi 胞腔 $op("Vor")_X (y)$ 是法平面 $N_X (y)$ 中的凸集。其代数边界 $partial_"alg" op("Vor")_X (y)$ 是次数为 $nu_X (y)$ 的平面曲线。该 Voronoi 度可用 $X$ 的次数与亏格表达。具体地，当 $X$ 是 $RR^3$ 中两个一般二次曲面的交时，该次数为 12。图 8.2 显示这样一条曲线 $X$ 及点 $y in X$ 处的法平面。Voronoi 胞腔 $op("Vor")_X (y)$ 是右侧高亮的平面凸区域。其代数边界 $partial_"alg" op("Vor")_X (y)$ 是次数为 $nu_X (y) = 12$ 的曲线。拓扑边界 $partial op("Vor")_X (y)$ 只是该代数边界的一小部分。 ⋄
]

#fig("8.1", [$X = {x^4 - x^2 y^2 + y^4 - 4x^2 - 2y^2 - x - 4y + 1 = 0}$ 所示四次曲线，称为蝴蝶曲线或齿曲线。每幅图中，灰线是曲线上或曲线附近一个有限样本的 Voronoi 图的边界。从左到右，样本点数增加。Voronoi 图变得更细并趋近于曲线的 Voronoi 图。注意这里中轴 $op("Med")(X)$ 如何显现。关于可达性 $tau (X)$ 见 [25, 例 6.1]。], image("../figures/fig-8-1.svg", width: 94%))

#fig("8.2", [一条四次空间曲线，显示其在一个法平面中的 Voronoi 胞腔。], image("../figures/fig-8-2.svg", width: 72%))

#ex("8.5", title: [三维空间中的曲面])[
  固定 $QQ[x_1, x_2, x_3]$ 中次数 $d >= 2$ 的一般多项式 $f$，令 $X = V(f)$ 为其在 $RR^3$ 中的曲面。一般点 $y in X$ 处的法空间是仿射直线 $N_X (y) = {y + lambda · nabla f(y) divides lambda in RR}$。Voronoi 胞腔 $op("Vor")_X (y)$ 是 $N_X (y)$ 中包含 $y$ 的（可能无界的）线段。拓扑边界 $partial op("Vor")_X (y)$ 由 $QQ[lambda]$ 中一个不可约多项式的零点中的至多两个点组成。我们将看到这个一元多项式的次数为 $d^3 + d - 7$。其复零点构成代数边界 $partial_"alg" op("Vor")_X (y)$。因此曲面 $X$ 的 Voronoi 度为 $d^3 + d - 7$。注意，在这个例子中，“在定义域上”的假设变得很重要。这里定义域是 $QQ$。一个边界点的 $QQ$-Zariski 闭包是 $partial_"alg" op("Vor")_X (y)$ 中所有 $d^3 + d - 7$ 个点的集合。 ⋄
]

#ex("8.6", title: [三维空间中的二次曲面])[
  我们在 $y = (0, 0, 0)$、$d = 2$ 的情形说明例 8.5。考虑 $f = x_1^2 + x_2^2 + x_3^2 - 3 x_1 x_2 - 5 x_1 x_3 - 7 x_2 x_3 + x_1 + x_2 + x_3$。令 $r_0 approx -0.209$、$r_1 approx -0.107$、$r_2 approx 0.122$ 为三次多项式 $368 lambda^3 + 71 lambda^2 - 6 lambda - 1$ 的根。Voronoi 胞腔 $op("Vor")_X (y)$ 是连接点 $(r_1, r_1, r_1)$ 与 $(r_2, r_2, r_2)$ 的线段。拓扑边界 $partial op("Vor")_X (y)$ 由这两个点组成，而代数边界 $partial_"alg" op("Vor")_X (y)$ 还包含 $(r_0, r_0, r_0)$。未知量 $lambda$ 的三次多项式由下一节描述的方法找到。也就是说，(8.4) 中的 Voronoi 理想等于 $op("Vor")_I (0) = ⟨u_1 - u_3, u_2 - u_3, 368 u_3^3 + 71 u_3^2 - 6 u_3 - 1⟩$。这是 $QQ[u_1, u_2, u_3]$ 中的极大理想，定义 $QQ$ 上次数为 3 的域扩张。 ⋄
]

== 代数边界

对环境空间中任意点，ED 问题问的是“我在簇 $X$ 上最近的是哪一点？”人们可能问的另一个问题是“我们必须离 $X$ 多远，才会出现不止一个最近点？”Voronoi 胞腔边界的并集是在 $X$ 上具有多于一个最近点的 $RR^n$ 中点的轨迹。这就是中轴 $op("Med")(X)$。

从簇到其中轴的距离——即“多远”问题的答案——就是 $X$ 的可达性。我们已在命题 7.2 中证明这一点。从 $X$ 上点 $y$ 到簇的中轴的距离称为 $X$ 的*局部可达性*。我们将在 (15.1) 中正式定义局部可达性，并在一个关于如何由有限样本计算 $X$ 的同调的定理中使用它。这与拓扑数据分析有关。

后面的材料基于 Cifuentes、Ranestad、Sturmfels 与 Weinstein 的文章 [50]。我们从用定义 $X$ 的方程精确符号计算 $y$ 处的 Voronoi 边界开始。这使用一个基于 Gröbner 基的算法，其输入是 $y$ 与 $X$ 的理想，输出是定义 $partial_"alg" op("Vor")_X (y)$ 的理想。下一节给出当 $X$ 与 $y$ 足够一般且 $dim(X) <= 2$ 时 Voronoi 度 $nu_X (y)$ 的公式。这些公式的证明需要一些相交理论。随后，在 8.4 节中，我们研究 $y$ 是低秩矩阵且 $X$ 是所有有界秩矩阵构成的簇的情形。这依赖 Eckart–Young 定理（定理 2.9）。

现在描述用于求给定簇的 Voronoi 边界的 Gröbner 基方法。从 $QQ[x_1, ..., x_n]$ 中的理想 $I = ⟨f_1, f_2, ..., f_m⟩$ 开始，假设其实簇 $X = V(I) subset RR^n$ 非空。假设 $I$ 是实根且素的，因此 $I$ 在 $CC^n$ 中的零点集是不可约簇，其实点 Zariski 稠密。我们的目标是计算给定点 $y in X$ 的 Voronoi 边界。在例子中，$y$ 的坐标与多项式 $f_i$ 的系数都是有理数。在这些假设下，下述计算可以在 $QQ$ 上的多项式环中进行。

固定多项式环 $R = QQ[x_1, ..., x_n, u_1, ..., u_n]$，其中 $u = (u_1, ..., u_n)$ 是坐标未知的辅助点。如第 2 章，$X$ 在 $x$ 处的增广 Jacobian 矩阵 $A J(x, u)$ 是元素在 $R$ 中的 $(m+1) times n$ 矩阵，它由把行向量 $u - x$ 加到 Jacobian 矩阵 $(partial f_i \/ partial x_j)$ 上得到。

令 $N_I$ 表示 $R$ 中由 $I$ 与增广 Jacobian 矩阵 $A J(x, u)$ 的 $(c+1) times (c+1)$ 子式生成的理想，其中 $c$ 是簇 $X subset RR^n$ 的余维。若 $X$ 光滑，则 $R$ 中的理想 $N_I$ 定义 $RR^(2n)$ 中维数为 $n$ 的子簇，即 $X$ 的*欧几里得法丛*。其点是点对 $(x, u)$，其中 $x$ 是给定簇 $X$ 中的点，$u$ 位于 $X$ 在 $x$ 处的法空间中。

第 2 章中我们使用了临界理想。理想 $N_I$ 与临界理想类似，但关键区别是现在 $u$ 是变量向量。两种情形下，当 $X$ 奇异时，我们可能希望关于 $X$ 的奇异轨迹理想作饱和化。下文对任意 $y in X$，令 $N_I (y)$ 表示法空间的线性理想。它由 $N_I$ 把未知点 $x$ 替换为特定点 $y$ 得到。

#ex("8.7", title: [尖点三次曲线])[
  设 $n = 2$，$I = ⟨x_1^3 - x_2^2⟩$，因此 $X = V(I) subset RR^2$ 是在原点有尖点的三次曲线。$X$ 的欧几里得法丛理想由两个多项式生成：

  #eqn("8.3")[$ N_I = ⟨x_1^3 - x_2^2, det(mat(u_1 - x_1, u_2 - x_2; 3 x_1^2, -2 x_2))⟩ subset R = QQ[x_1, x_2, u_1, u_2]. $]

  考虑 $X$ 在 $y = (4, 8)$ 处的法线。其理想为 $N_I (y) = ⟨u_1 + 3 u_2 - 28⟩$。 ⋄
]

回到一般设置，对固定点 $y$ 定义下述理想：

#dmath[$ C_I (y) = N_I + N_I (y) + ⟨norm(x - u)^2 - norm(y - u)^2⟩ subset R. $]

$C_I (y)$ 的实簇位于 $RR^(2n)$ 中。它由所有点对 $(u, x)$ 组成，使得 $x$ 与 $y$ 到 $u$ 等距，且二者都是从 $u$ 到 $X$ 的距离函数的临界点。

#defn("8.8")[
  $QQ[u_1, ..., u_n]$ 中的 *Voronoi 理想*由上面定义的理想 $C_I (y)$ 通过饱和化与消元得到，如下：

  #eqn("8.4")[$ op("Vor")_I (y) = overline(C_I (y) : ⟨x - y⟩^infinity) inter QQ[u_1, ..., u_n]. $]
]

构造中每一步的几何解释蕴涵下述结果：

#prop("8.9")[
  由 Voronoi 理想 $op("Vor")_I (y)$ 在 $CC^n$ 中定义的仿射簇包含给定实簇 $X$ 在其点 $y$ 处的代数 Voronoi 边界 $partial_"alg" op("Vor")_X (y)$。
]

#rem("8.10")[
  “包含”一词听起来弱，但它比看起来强得多。事实上，在一般情形下，理想 $op("Vor")_I (y)$ 是素的，定义 $X$ 在 $y$ 处法空间中的一个不可约超曲面。该超曲面等于代数 Voronoi 边界，因此包含关系是等式。我们在例 8.5 与 8.6 中看到了这一点。理想 $op("Vor")_I (y)$ 通常在法空间中定义一个超曲面。对特殊数据，它可能有额外分支，但在低维时这些分支容易识别和去除。
]

#ex("8.11")[
  考虑例 8.7 中的尖点三次曲线 $X = V(I) subset RR^2$，其中 $I = ⟨x_1^3 - x_2^2⟩$，并固定点 $y = (4, 8) in X$。经过上述步骤，我们得到 Voronoi 理想等于

  #eqn("8.5")[$ op("Vor")_I (y) = ⟨u_1 - 28, u_2⟩ inter ⟨u_1 + 26, u_2 - 18⟩ inter ⟨u_1 + 3u_2 - 28, 27 u_2^2 - 486 u_2 + 2197⟩. $]

  第三个分支没有实根，因此是多余的。Voronoi 边界由两个点组成，即 $partial op("Vor")_X (y) = {(28, 0), (-26, 18)}$。Voronoi 胞腔 $op("Vor")_X (y)$ 是连接这些点的线段。该线段在图 8.3 中用绿色显示。其右端点 $(28, 0)$ 到 $y$ 与点 $(4, -8)$ 等距。其左端点 $(-26, 18)$ 到 $y$ 与原点 $(0, 0)$ 等距，而原点是曲线 $X$ 的奇点。它的 Voronoi 胞腔将在注记 8.12 中讨论。

  这个例子中饱和化问题微妙而有趣。在 (8.3) 中，我们没有对理想 $N_I$ 作饱和化，这导致 (8.5) 中的三个分支。相反，假设用曲线的奇点作饱和化，即把 $N_I$ 替换为 $N_I : ⟨x_1, x_2⟩^infinity$。则 (8.4) 产生比 (8.5) 严格更大的理想。第二个素理想消失，$op("Vor")_I (y)$ 仅是第一个与第三个素理想的交。几何上，我们失去了点 $(-26, 18)$。这是合理的，因为该点到 $(4, 8)$ 与 $(0, 0)$ 的距离相同。饱和化步骤已从代数表示中去除了奇点 $(0, 0)$。所得的 Voronoi 理想只看到等距的光滑点对。 ⋄
]

#fig("8.3", [尖点三次曲线用红色显示。光滑点的 Voronoi 胞腔是绿色线段。尖点的 Voronoi 胞腔是由蓝色曲线界定的蓝色凸区域。], image("../figures/fig-8-3.svg", width: 62%))

尖点三次曲线 $X$ 非常特殊。若把 $X$ 替换为 $RR^2$ 中（在 $QQ$ 上定义的）一般三次曲线，则模 $N_I (y)$，$op("Vor")_I (y)$ 由 $QQ[u_1, u_2]$ 中一个次数为八的不可约多项式生成。因此，一般平面三次曲线的期望 Voronoi 度为 $nu_X (y) = 8$。 ⋄

#rem("8.12")[
  *奇点。* 奇异点处的 Voronoi 胞腔可以用与上面相同的工具计算。然而，这些 Voronoi 胞腔可以有更高维数。作为例证，考虑尖点三次曲线，令 $y = (0, 0)$ 为尖点。Gröbner 基计算给出 Voronoi 边界 $27 u_2^4 + 128 u_1^3 + 72 u_1 u_2^2 + 32 u_1^2 + u_2^2 + 2u_1$。Voronoi 胞腔是由该四次曲线界定的二维凸区域，在图 8.3 中用蓝色显示。Voronoi 胞腔在奇点处也可能为空。例如，对 $V(x_1^3 + x_1^2 - x_2^2)$ 就会发生，它在 $y = (0, 0)$ 有通常二重点。一般地，胞腔维数同时依赖于嵌入维数与奇异点的分支。
]

命题 8.9 给出了当 $y$ 是 $X = V(I)$ 中光滑点时计算 Voronoi 理想 $op("Vor")_I (y)$ 的算法。[50] 中报告了 Macaulay2 [73] 实验。对小规模实例，计算终止，我们得到 Voronoi 边界 $partial_"alg" op("Vor")_X (y)$ 的定义多项式。该多项式在模去法空间 $N_I (y)$ 的线性理想后唯一。对更大规模实例，我们只能计算 $partial_"alg" op("Vor")_X (y)$ 的次数，而不能得到其方程。这通过在有限域上工作，并在 $u_1, ..., u_n$ 中添加 $c-1$ 个随机线性方程以获得零维多项式系统来完成。

对超曲面情形（$c = 1$），计算最容易设置。可以探索 $QQ[x_1, ..., x_n]$ 中次数为 $d$ 的随机多项式 $f$，包括非齐次与齐次情形。它们从在预先选定的点 $y in QQ^n$ 处为零的多项式中选取。在每次迭代中，(8.4) 中的 Voronoi 理想 $op("Vor")_I (y)$ 被发现是零维的。事实上，$op("Vor")_I (y)$ 是 $QQ[u_1, ..., u_n]$ 中的极大理想，Voronoi 度 $nu_X (y)$ 是该极大理想定义的 $QQ$ 的域扩张次数。

我们把结果总结在表 8.1 与 8.2 中，并提取猜想公式。

#tab("8.1", [$RR^n$ 中 $d$ 次非齐次多项式 $f$ 的 Voronoi 度。], table(
  columns: 10,
  align: center,
  stroke: (x, y) => if y == 0 { (top: 0.8pt, bottom: 0.5pt) } else if y == 8 { (bottom: 0.8pt) } else { none },
  inset: 3.5pt,
  text(size: 8.2pt)[$n \\ d$], text(size: 8.2pt)[$2$], text(size: 8.2pt)[$3$], text(size: 8.2pt)[$4$], text(size: 8.2pt)[$5$], text(size: 8.2pt)[$6$], text(size: 8.2pt)[$7$], text(size: 8.2pt)[$8$], text(size: 8.2pt)[$nu_X (y) = op("degree")(partial_"alg" op("Vor")_f (y))$],
  text(size: 8.2pt)[$1$], text(size: 8.2pt)[$1$], text(size: 8.2pt)[$2$], text(size: 8.2pt)[$3$], text(size: 8.2pt)[$4$], text(size: 8.2pt)[$5$], text(size: 8.2pt)[$6$], text(size: 8.2pt)[$7$], text(size: 8.2pt)[$d - 1$],
  text(size: 8.2pt)[$2$], text(size: 8.2pt)[$2$], text(size: 8.2pt)[$8$], text(size: 8.2pt)[$16$], text(size: 8.2pt)[$26$], text(size: 8.2pt)[$38$], text(size: 8.2pt)[$52$], text(size: 8.2pt)[$68$], text(size: 8.2pt)[$d^2 + d - 4$],
  text(size: 8.2pt)[$3$], text(size: 8.2pt)[$3$], text(size: 8.2pt)[$23$], text(size: 8.2pt)[$61$], text(size: 8.2pt)[$123$], text(size: 8.2pt)[$215$], text(size: 8.2pt)[$343$], [], text(size: 8.2pt)[$d^3 + d - 7$],
  text(size: 8.2pt)[$4$], text(size: 8.2pt)[$4$], text(size: 8.2pt)[$56$], text(size: 8.2pt)[$202$], text(size: 8.2pt)[$520$], text(size: 8.2pt)[$1112$], [], [], text(size: 8.2pt)[$d^4 - d^3 + d^2 + d - 10$],
  text(size: 8.2pt)[$5$], text(size: 8.2pt)[$5$], text(size: 8.2pt)[$125$], text(size: 8.2pt)[$631$], [], [], [], [], text(size: 8.2pt)[$d^5 - 2d^4 + 2d^3 + d - 13$],
  text(size: 8.2pt)[$6$], text(size: 8.2pt)[$6$], text(size: 8.2pt)[$266$], text(size: 8.2pt)[$1924$], [], [], [], [], text(size: 8.2pt)[$d^6 - 3d^5 + 4d^4 - 2d^3 + d^2 + d - 16$],
  text(size: 8.2pt)[$7$], text(size: 8.2pt)[$7$], text(size: 8.2pt)[$551$], [], [], [], [], [], text(size: 8.2pt)[$d^7 - 4d^6 + 7d^5 - 6d^4 + 3d^3 + d - 19$],
))

#conj("8.13")[
  $RR^n$ 中一般 $d$ 次超曲面的 Voronoi 度等于

  #dmath[$ (d-1)^n + 3(d-1)^(n-1) + 4/(d-2) ((d-1)^(n-1) - 1) - 3n. $]
]

#conj("8.14")[
  一般 $d$ 次齐次多项式的 Voronoi 度为

  #dmath[$ 2(d-1)^(n-1) + 4/(d-2) ((d-1)^(n-1) - 1) - 3n + 2. $]
]

#tab("8.2", [$RR^n$ 中 $d$ 次齐次多项式 $f$ 的 Voronoi 度。], table(
  columns: 10,
  align: center,
  stroke: (x, y) => if y == 0 { (top: 0.8pt, bottom: 0.5pt) } else if y == 6 { (bottom: 0.8pt) } else { none },
  inset: 3.5pt,
  text(size: 8.2pt)[$n \\ d$], text(size: 8.2pt)[$2$], text(size: 8.2pt)[$3$], text(size: 8.2pt)[$4$], text(size: 8.2pt)[$5$], text(size: 8.2pt)[$6$], text(size: 8.2pt)[$7$], text(size: 8.2pt)[$8$], text(size: 8.2pt)[$nu_X (y) = op("degree")(partial_"alg" op("Vor")_f (y))$],
  text(size: 8.2pt)[$2$], text(size: 8.2pt)[$2$], text(size: 8.2pt)[$4$], text(size: 8.2pt)[$6$], text(size: 8.2pt)[$8$], text(size: 8.2pt)[$10$], text(size: 8.2pt)[$12$], text(size: 8.2pt)[$14$], text(size: 8.2pt)[$2d - 2$],
  text(size: 8.2pt)[$3$], text(size: 8.2pt)[$3$], text(size: 8.2pt)[$13$], text(size: 8.2pt)[$27$], text(size: 8.2pt)[$45$], text(size: 8.2pt)[$67$], text(size: 8.2pt)[$93$], text(size: 8.2pt)[$123$], text(size: 8.2pt)[$2d^2 - 5$],
  text(size: 8.2pt)[$4$], text(size: 8.2pt)[$4$], text(size: 8.2pt)[$34$], text(size: 8.2pt)[$96$], text(size: 8.2pt)[$202$], [], [], [], text(size: 8.2pt)[$2d^3 - 2d^2 + 2d - 8$],
  text(size: 8.2pt)[$5$], text(size: 8.2pt)[$5$], text(size: 8.2pt)[$79$], text(size: 8.2pt)[$309$], [], [], [], [], text(size: 8.2pt)[$2d^4 - 4d^3 + 4d^2 - 11$],
  text(size: 8.2pt)[$6$], text(size: 8.2pt)[$6$], text(size: 8.2pt)[$172$], [], [], [], [], [], text(size: 8.2pt)[$2d^5 - 6d^4 + 8d^3 - 4d^2 + 2d - 14$],
  text(size: 8.2pt)[$7$], text(size: 8.2pt)[$7$], text(size: 8.2pt)[$361$], [], [], [], [], [], text(size: 8.2pt)[$2d^6 - 8d^5 + 14d^4 - 12d^3 + 6d^2 - 17$],
))

两个猜想都在 $n <= 3$ 时于 [50, 第 4 节] 中证明，那里发展了低维簇 Voronoi 度的几何理论。$d = 2$ 的情形在 [49, 命题 5.8] 中分析。对 $n >= 4$ 且 $d >= 3$，这些猜想仍悬而未决。

== 次数公式

总结一下，Voronoi 胞腔 $op("Vor")_X (y)$ 的代数边界是簇 $X subset RR^n$ 在点 $y in X$ 处法空间中的超曲面。若 $y$ 具有有理坐标，则该超曲面定义在 $QQ$ 上。我们将给出当 $X$ 是曲线或曲面时该超曲面次数 $nu_X (y)$ 的公式。所有证明见 [50, 第 6 节]。我们把 $X$ 与 $partial_"alg" op("Vor")_X (y)$ 与其在复射影空间 $PP^n$ 中的 Zariski 闭包等同，因此有一个自然指定的无穷远超平面。若无穷远超平面与 $X$ 横截相交，则称簇 $X$ 在 $PP^n$ 中处于*一般位置*。下述结果即 [50, 定理 5.1]。

#thm("8.15")[
  设 $X subset PP^n$ 是次数为 $d$、几何亏格为 $g$ 的曲线，其奇点至多为通常多重点。若 $X$ 处于一般位置，则在一般点 $y in X$ 处的 Voronoi 度等于

  #dmath[$ nu_X (y) = 4d + 2g - 6. $]
]

#ex("8.16")[
  若 $X$ 是平面中光滑 $d$ 次曲线，则 $2g - 2 = d(d-3)$，所以

  #dmath[$ nu_X (y) = d^2 + d - 4. $]

  这验证了表 8.1 中 $n = 2$ 行的实验结果。 ⋄
]

#ex("8.17")[
  若 $X$ 是 $d$ 次有理曲线，则 $g = 0$，我们的公式给出 $nu_X (y) = 4d - 6$。若 $X$ 是椭圆曲线（$g = 1$），则 $nu_X (y) = 4d - 4$。例 8.4 研究了 $d = 4$、$g = 1$ 的空间曲线，其 Voronoi 度等于 $nu_X (y) = 12$。 ⋄
]

定理 8.15 中的一般位置假设是本质的。例如，设 $X$ 是 $PP^3$ 中的扭转三次曲线，具有仿射参数化 $t |-> (t, t^2, t^3)$。这里 $g = 0$、$d = 3$，所以期望 Voronoi 度为 6。然而计算表明 $nu_X (y) = 4$。这一下降出现是因为 $PP^3$ 中的无穷远平面与曲线 $X$ 交于一个三重点。在 $PP^3$ 中作一般线性坐标变换（这相当于 $RR^3$ 中的线性分式变换）后，我们正确得到 $nu_X (y) = 6$。

下面给出 $PP^n$ 中光滑不可约曲面 $X$ 的 Voronoi 度公式。公式用其次数 $d$ 与另外两个不变量表示。第一个是拓扑 Euler 示性数 $chi (X)$，它等于切丛第二 Chern 类的次数；见例 4.22 (b)。第二个不变量记为 $g(X)$，它是 $X$ 与 $PP^n$ 中一般二次超曲面相交所得曲线的亏格。因此，$g(X)$ 是曲面 $X$ 的截面亏格的二次类似物。

#thm("8.18", title: [[50, 定理 5.4]])[
  设 $X subset PP^n$ 是次数为 $d$ 的光滑曲面。则

  #dmath[$ nu_X (y) = 3d + chi (X) + 4 g(X) - 11, $]

  只要曲面 $X$ 在 $PP^n$ 中处于一般位置且 $y$ 是 $X$ 上一般点。
]

#ex("8.19")[
  若 $X$ 是 $PP^3$ 中光滑 $d$ 次曲面，则由 (4.10) 与例 2.21 得到 $chi (X) = deg(c_2 (X)) = d(d^2 - 4d + 6)$。$X$ 的光滑二次超曲面截面是 $PP^1 times PP^1$ 中次数为 $(d, d)$ 的不可约曲线，亏格为 $g(X) = (d-1)^2$。因此，

  #dmath[$ nu_X (y) = 3d + d(d^2 - 4d + 6) + 4(d-1)^2 - 11 = d^3 + d - 7. $]

  这验证了表 8.1 中 $n = 3$ 行的实验结果。 ⋄
]

#ex("8.20")[
  设 $X$ 是 $PP^(binom(e+2, 2) - 1)$ 中 $e$ 阶 Veronese 曲面（见定义 12.5），并在该环境空间中经过一般线性坐标变换后取得。$X$ 的次数等于 $d = e^2$（这在推论 12.21 中证明）。我们有 $chi (X) = chi (PP^2) = 3$，且 $X$ 的一般二次超曲面截面的亏格为 $g(X) = (2e-1)(2e-2)\/2$。我们得出 $X$ 在一般点 $y$ 处的 Voronoi 度等于

  #dmath[$ nu_X (y) = 3e^2 + 3 + 2(2e-1)(2e-2) - 11 = 11 e^2 - 12 e - 4. $]

  例如，对 $PP^5$ 中的 Veronese 曲面，$e = 2$，因此 $nu_X (y) = 16$。这小于后文例 8.25 中得到的数 18。该例涉及 $RR^6$ 中 Veronese 曲面上的锥，而不是 $RR^5 subset PP^5$ 中的 Veronese 曲面。 ⋄
]

最后考虑由齐次多项式定义的仿射曲面。也就是说，设 $X subset RR^n$ 是 $PP^(n-1)$ 中一般光滑 $d$ 次、亏格 $g$ 曲线上的仿射锥。

#thm("8.21", title: [[50, 定理 5.7]])[
  若 $X$ 是 $PP^(n-1)$ 中光滑曲线上的锥，则

  #dmath[$ nu_X (y) = 6d + 4g - 9, $]

  只要曲线处于一般位置且 $y$ 是一般点。
]

#ex("8.22")[
  若 $X subset RR^3$ 是 $PP^2$ 中光滑 $d$ 次曲线上的锥，则由平面曲线的次数–亏格公式有 $2g - 2 = d(d-3)$。我们得出

  #dmath[$ nu_X (y) = 2d^2 - 5. $]

  这验证了表 8.2 中 $n = 3$ 行的 Voronoi 度实验结果。 ⋄
]

我们评论一下定理中的假设，即 $X$ 在 $PP^n$ 中处于一般位置。若不满足，则在保持零维的前提下 Voronoi 度可能下降。事实上，Voronoi 理想 $op("Vor")_I (y)$ 多项式地依赖于 $X$ 的描述，当该描述特化时，该理想的次数只能下降而不能上升。这由参数延拓定理 3.18 推出。

== Voronoi 与 Eckart–Young 的交汇

现在转向应用中一个非常有趣的情形。设 $X$ 是秩至多为 $r$ 的实 $m times n$ 矩阵簇。考虑实 $m times n$ 矩阵空间 $RR^(m times n)$ 上的两种范数。第一种矩阵范数是谱范数或算子范数 $norm(U)_op := max_i sigma_i (U)$，它提取矩阵 $U$ 的最大奇异值。第二种范数是 Frobenius 范数 $norm(U)_F := sqrt(sum_(i j) U_(i j)^2) = sqrt(op("Trace")(U^top U))$。Frobenius 范数与 $RR^(m times n)$ 上的欧几里得范数一致，因此符合我们的设置。对称矩阵情形将在后面讨论。

固定 $X$ 中一个秩为 $r$ 的矩阵 $V$。这是 $X$ 中的非奇异点。考虑 Voronoi 胞腔 $op("Vor")_X (V)$ 中任意矩阵 $U$。这意味着在秩 $r$ 簇 $X$ 中，相对于 Frobenius 范数离 $U$ 最近的点是矩阵 $V$。由 Eckart–Young 定理（定理 2.9），矩阵 $V$ 由计算奇异值分解 $U = Sigma_1 D Sigma_2$ 得到。这里 $Sigma_1$ 与 $Sigma_2$ 分别是大小为 $m times m$ 与 $n times n$ 的正交矩阵，$D$ 是非负对角矩阵，其元素是奇异值。令 $D^([r])$ 表示把 $D$ 中除最大的 $r$ 个奇异值外的所有奇异值替换为零得到的矩阵。则按 Eckart–Young，有 $V = Sigma_1 · D^([r]) · Sigma_2$。

#rem("8.23")[
  Eckart–Young 定理对 Frobenius 范数与谱范数都成立。这意味着 $op("Vor")_X (V)$ 也是谱范数下的 Voronoi 胞腔。
]

下一定理描述低秩矩阵逼近的 Voronoi 胞腔。

#thm("8.24")[
  设 $V$ 是秩为 $r$ 的 $m times n$ 矩阵。$u$ 是 $V$ 的第 $r$ 个奇异值。Voronoi 胞腔 $op("Vor")_X (V)$ 是 $(m-r) times (n-r)$ 矩阵空间上谱范数中半径为 $u$ 的球。
]

#proof[
  由于 Frobenius 范数正交不变，可以假设矩阵 $V = (v_(i j)) in X$ 是对角矩阵，其元素满足 $v_(11) >= v_(22) >= ··· >= v_(r r) = u > 0$。这些元素是 $V$ 的奇异值。行列式簇 $X$ 的法空间由引理 9.12 描述。特别地，$X$ 在 $V$ 处的法空间由矩阵

  #dmath[$ A = mat(0, 0; 0, U) $]

  组成，其中 $U$ 是任意 $(m-r) times (n-r)$ 矩阵。矩阵 $V$ 是离 $V + A$ 最近的秩 $r$ 矩阵，当且仅当 $U$ 的谱范数小于 $u$。这表明 Voronoi 胞腔 $op("Vor")_X (V)$ 是法空间中的满维凸体，我们已把法空间与矩阵 $U$ 等同。也就是说，$op("Vor")_X (V)$ 等于谱范数下 $RR^((m-r) times (n-r))$ 中单位球的 $u$ 倍。 
]

#fig("8.4", [秩 1 的对称 $3 times 3$ 矩阵的 Voronoi 胞腔是三维凸体。分别显示 Frobenius 范数（左）与欧几里得范数（右）下的情形。讨论见例 8.25。], image("../figures/fig-8-4.svg", width: 90%))

定理 8.24 的证明给出关于行列式簇 $X$ 的 Voronoi 胞腔 $op("Vor")_X (V)$ 的下述视角。假设 $m = n$。考虑 $RR^n$ 中至多有 $r$ 个非零坐标的向量集合 $Z$。这是具有 $binom(n, r)$ 个分支的可约簇，每个分支是一个坐标子空间。对这种子空间中一般点 $y$，Voronoi 胞腔 $op("Vor")_Z (y)$ 是凸多胞形。它与 $n-r$ 维正立方体全等，而该立方体是 $RR^(n-r)$ 上 $L_infinity$-范数的单位球。由定理 8.24，Voronoi 胞腔 $op("Vor")_X (V)$ 是该立方体在正交变换群下的轨道。为使这一作用有意义，这里把 $RR^(n-r)$ 与 $RR^((n-r) times (n-r))$ 中对角矩阵空间等同。

例如，考虑 $n = 3$、$r = 1$ 的特殊情形。此时 $Z$ 由 $RR^3$ 中三条坐标轴组成。这一可约曲线的 Voronoi 分解把 $RR^3$ 分成正方形，每个正方形垂直于三条直线上不同的点。该图景在正交变换下的像就是与秩 1 矩阵仿射簇关联的 $RR^(3 times 3)$ 的 Voronoi 分解。该簇的维数为 5，每个 Voronoi 胞腔是法空间中的 4 维凸体。

若 $u$ 是 $V$ 的最小奇异值，则对每个 $lambda != 0$，$lambda · u$ 是 $lambda · V$ 的最小奇异值。若想比较 Voronoi 胞腔的大小，应作某种归一化并考虑 Voronoi 胞腔的相对大小。我们把秩 $r$ 矩阵归一化使其最大奇异值等于一，即把簇 $X$ 与谱范数下的单位球面相交。设 $V$ 是此交中的矩阵。则由定理 8.24，其 Voronoi 胞腔的大小为 $lambda = sigma_r (V)\/sigma_1 (V)$。第 9 章将研究这一奇异值之比。特别地，我们将在 (9.4) 中证明 $sigma_r (V)\/sigma_1 (V)$ 是 $V$ 的 Turing 条件数的倒数，这与矩阵求逆有关。因此，$V$ 的 Voronoi 胞腔的相对大小是 $V$ 的相对条件数的倒数。条件数与数值计算中的误差之间有紧密联系，我们在第 9 章解释。

当限制到线性子空间中的矩阵时，我们的问题甚至更有趣。为此，现在令 $X$ 表示秩至多为 $r$ 的对称 $n times n$ 矩阵簇。我们可以把 $X$ 视为矩阵空间 $RR^(n times n)$ 中的簇，或视为坐标为上半三角元素的 $RR^(binom(n+1, 2))$ 中的簇。在后一个空间上，我们有欧几里得范数与 Frobenius 范数（即 Bombieri–Weyl 范数）。此时二者不同！

$RR^(binom(n+1, 2))$ 上的 Frobenius 范数是 $RR^(n times n)$ 上 Frobenius 范数到对称矩阵子空间的限制。例如，若 $n = 2$，把向量 $(a, b, c)$ 与对称矩阵 $mat(a, b; b, c)$ 等同。该矩阵的 Frobenius 范数是 $sqrt(a^2 + 2b^2 + c^2)$（参见例 9.15）。另一方面，欧几里得范数是 $sqrt(a^2 + b^2 + c^2)$。这两种范数在低秩逼近方面具有截然不同的性质。Eckart–Young 定理对 $RR^(binom(n+1, 2))$ 上的 Frobenius 范数仍成立，但对欧几里得范数不成立。一些推论在 [60, 例 3.2] 中解释。下文通过比较关于两种范数的 Voronoi 胞腔来阐明这一点。

#ex("8.25")[
  设 $X$ 是秩不超过 1 的对称 $3 times 3$ 矩阵簇。对欧几里得度量，$X$ 位于 $RR^6$ 中。对 Frobenius 度量，$X$ 位于 $RR^(3 times 3)$ 的一个 6 维子空间中。设 $V$ 是 $X$ 中光滑点，即秩 1 的对称 $3 times 3$ 矩阵。$X$ 在 $V$ 处的法空间维数为 3。因此，在任一范数下，Voronoi 胞腔 $op("Vor")_X (V)$ 都是三维凸体。图 8.4 显示这两个凸体。

  对 Frobenius 度量，Veronese 簇 $X$ 的每个 Voronoi 胞腔都与特征值介于 $-1$ 与 $1$ 之间的矩阵 $mat(a, b; b, c)$ 集合全等。该半代数集由奇异二次曲面界定，其定义多项式为 $det(mat(a+1, b; b, c+1))$ 与 $det(mat(a-1, b; b, c-1))$。Voronoi 理想的次数为 4，它由这两个行列式之积（模去法空间）生成。Voronoi 胞腔显示在图 8.4 左侧。它是两个二次锥的交。该胞腔是两个二次曲面相交所得的圆与两个顶点的凸包。

  对欧几里得度量，$X$ 中一般点 $V$ 处的 Voronoi 边界由 $a, b, c$ 的次数为 18 的不可约多项式定义。该多项式由 (8.4) 中的理想计算找到。在某些情形下，Voronoi 度可能下降。例如，考虑特殊秩 1 矩阵 $V = mat(1, 0, 0; 0, 0, 0; 0, 0, 0)$。对这个点，Voronoi 边界的次数只有 12。这个特殊的 Voronoi 胞腔显示在图 8.4 右侧。该胞腔是两个椭圆的凸包，图中用红色标出这些椭圆。 ⋄
]
