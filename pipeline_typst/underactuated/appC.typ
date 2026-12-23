// 附录 C 优化与数学规划
#import "template.typ": *

#pagebreak(weak: true)

= 附录 C 优化与数学规划

这些讲义中对动力学与控制的看法在很大程度上依赖于优化领域的工具------而我们在实践中的成功也很大程度上取决于数值优化的有效应用。关于优化有许多优秀的书籍，例如 \[136\] 是关于光滑优化的一本优秀参考书，\[107\] 则是关于凸优化（我们大量使用）的优秀参考书。针对下文的具体优化形式，我还会提供更多参考文献。

因此，本章的目的主要是提供一个起点，并讨论一些在机器人学中特别相关、但在现有的一般性论述中可能较为隐蔽的主题。作为这些工具的使用者，只需高层次的理解就能很快走得很远。但与许多事情一样，有时细节至关重要，理解底层究竟发生了什么就变得很重要。我们常常可以用多种方式来表述同一个优化问题，它们在数学上可能等价，但在实际中的表现却大相径庭。

== C.1 优化软件

优化中的一些算法自己实现起来相当简单；随机梯度下降也许就是经典的例子。更多的算法在概念上也相当简单，但对于其中一些算法，实现细节关系重大------就速度和/或鲁棒性而言，专家实现与新手实现同一个数值方法，差别可能非常显著。这些软件包通常使用大量技巧来对问题进行数值调节、丢弃平凡成立的约束，以及在多次求解之间进行优化的热启动。并非所有求解器都支持所有类型的目标函数和约束，即使两个商业求解器都声称能求解（例如）二次规划，它们在你问题的特定结构/数值条件下的表现也可能不同。在某些情况下，我们还有设计良好的开源替代品（往往由优化领域的学术专家编写）------它们有时能与商业求解器一较高下，甚至在特定问题类型上表现更优。

因此，也出现了一些软件包，试图在数学规划的表述与该问题在各个具体求解器中的实例化之间提供一层抽象。著名的例子包括 MATLAB 中的 #link("http://cvxr.com/cvx/")[CVX] 和 #link("https://yalmip.github.io/")[YALMIP]，以及 Julia 中的 #link("https://www.juliaopt.org/JuMP.jl/stable/")[JuMP]。Drake 的 MathematicalProgram 类为 C++ 和 Python 提供了类似的中间层；它的创建最初且明确地就是为了支持本书中所使用的优化表述。

我们在 Drake 中提供了许多关于数学规划的教程，首先是一份#link("https://colab.research.google.com/github/RobotLocomotion/drake/blob/master/tutorials/mathematical_program.ipynb")[通用介绍]。Drake #link("https://drake.mit.edu/doxygen_cxx/group__solvers.html")[支持多种自定义、开源和商业求解器]（甚至一些商业求解器对学术用户也是免费的）。

== C.2 一般概念

一般形式是……

需要认识到，尽管这种表述极其通用，但它确实有其局限。仅举一例：在编写优化来规划机器人轨迹时，在这种表述下，我们通常必须预先选定一个特定数量的决策变量来编码解。当然，我们也可以编写改变变量数量并再次调用优化器的算法，但我总觉得这种“通用”表述未能刻画某些类型的数学规划，例如基于采样的优化规划中所出现的那种情形------在那里，所得的解可以由任意有限个参数来描述，而计算可以在它们之间灵活地切换。

=== C.2.1 凸优化与非凸优化

局部最优。凸函数、凸约束。

如果一个优化问题是非凸的，并不一定意味着这个优化问题很难求解。在深度学习中有很多例子表明，我们能够可靠地求解一些看似维度极高且非凸的优化问题。我们对这些现象的理解正在迅速演进，我怀疑我在这里写下的任何内容很快就会过时。但目前关于监督学习的主流观点主要围绕这样一个想法：过参数化是关键------也就是说，这些成功案例大多发生在决策变量数量实际上超过数据量的情形中，搜索空间中充满了能够完美拟合数据的解（即所谓的“插值解”），并非所有全局极小值都同样鲁棒，而优化算法实际上在执行某种形式的隐式正则化，以便挑选出一个“好的”插值解。

=== C.2.2 带拉格朗日乘子的约束优化

给定等式约束优化问题

#ueq($ "minimize"_(upright(bold(z))) ell \( upright(bold(z)) \) quad upright("subject to") quad bold(phi.alt) \( upright(bold(z)) \) = 0 \, $)

其中 $bold(phi.alt)$ 是一个向量。定义一个与 $phi.alt$ 同维度的拉格朗日乘子向量 $lambda$，以及标量拉格朗日函数

#ueq($ L \( upright(bold(z)) \, upright(bold(lambda)) \) = ell \( upright(bold(z)) \) + lambda^T phi.alt \( upright(bold(z)) \) . $)

$upright(bold(z))^(*)$ 成为该约束优化最优值的必要条件是 $L$ 关于 $upright(bold(z))$ 和 $lambda$ 的梯度均为零：

#ueq($ frac(partial L, partial upright(bold(z))) = 0 \, quad frac(partial L, partial lambda) = 0 . $)

注意 $frac(partial L, partial lambda) = phi.alt \( upright(bold(z)) \)$，因此要求其为零等价于要求约束条件得到满足。

#ubox("例", [单位圆上的优化])[
考虑如下优化问题：

#ueq($ min_(x \, y) x + y \, quad upright("subject to") quad x^2 + y^2 = 1 . $)

$x + y$ 的水平集是斜率为 $- 1$ 的直线，而约束要求解位于单位圆上。

#ufig-box([#image("figures/lagrange_multipliers_unit_circle.svg", width: 80%)], caption: [单位圆约束与目标函数 $x + y$ 的等值线。])

仅凭观察，我们就能确定最优解应为 $x = y = - sqrt(2) / 2 .$。下面我们用拉格朗日乘子法来验证能否得到同样的结果。

列出式子

#ueq($ L = x + y + lambda \( x^2 + y^2 - 1 \) \, $)

我们可以求导并求解

#ueq($ frac(partial L, partial x) = 1 + 2 lambda x = 0 quad & arrow.r.double & lambda = - frac(1, 2 x) \,\
frac(partial L, partial y) = 1 + 2 lambda y = 1 - y / x = 0 quad & arrow.r.double & y = x \,\
frac(partial L, partial lambda) = x^2 + y^2 - 1 = 2 x^2 - 1 = 0 quad & arrow.r.double & x = plus.minus 1 / sqrt(2) . $)

在满足必要条件的两个解中，显然负的那个解是目标函数的极小值点。
]

== C.3 凸优化

=== C.3.1 线性规划/二次规划/二阶锥

例：Atlas 机器人上的平衡力控制

=== C.3.2 半定规划与线性矩阵不等式

==== C.3.2.1 一般二次优化的半定规划松弛

半正定规划最强大的用途之一，是对更一般的非凸优化问题写出凸松弛。一个特别有用的例子是一般的二次优化问题，可以写成

#ueq($ min_(upright(bold(y))) quad & upright(bold(x))^T upright(bold(Q)) upright(bold(x))\
upright("subject to") quad & upright(bold(x))^T upright(bold(A))_i upright(bold(x)) gt.eq 0 \,\
 & upright(bold(B)) upright(bold(x)) gt.eq upright(bold(0)) \,\
 & upright(bold(x)) = mat(delim: "[", 1; upright(bold(y))) . $)

在下文中，我们对 $upright(bold(Q))$ 或 $upright(bold(A))_i$ 是否为半正定不作任何假设。例如，形如 $upright(bold(x))^T upright(bold(A)) upright(bold(x)) = 0$ 的二次等式约束（这类约束通常是非凸的）可以用两个约束来编码：$upright(bold(x))^T upright(bold(A)) upright(bold(x)) gt.eq 0$ 和 $- upright(bold(x))^T upright(bold(A)) upright(bold(x)) gt.eq 0 .$。SDP 松弛 \[332, 333\] 由下式给出：

#ueq($ min_(upright(bold(X))) quad & "tr" \( upright(bold(Q)) X \)\
upright("subject to") quad & upright(bold(e))_1^T upright(bold(X)) upright(bold(e))_1 = 1\
 & "tr" \( upright(bold(A))_i upright(bold(X)) \) gt.eq 0 \,\
 & upright(bold(B)) upright(bold(X)) upright(bold(e))_1 gt.eq upright(bold(0)) \,\
 & upright(bold(B)) X B^T gt.eq upright(bold(0)) \,\
 & upright(bold(X)) succ.curly.eq 0 \, $)

其中 $upright(bold(e))_1$ 是第一个元素为 1、其余元素全为零的向量。让我们通过几个简单的例子来体会这种松弛的威力。

#ubox("例", [非凸二次约束的半正定规划松弛])[
考虑如下问题：

#ueq($ min_x quad & parallel x - a parallel^2\
upright("subject to") quad & parallel x - b parallel^2 gt.eq 1 $)

这个问题是非凸的，但我们可以利用半正定规划松弛写出它的一个凸松弛：

#ueq($ min_(x \, y) quad & y - 2 a x + a^2\
upright("subject to") quad & y - 2 b x + b^2 gt.eq 1\
 & y gt.eq x^2 $)

其中我们把 $y gt.eq x^2$ 写成半正定约束 $mat(delim: "[", y, x; x, 1) succ.curly.eq 0 .$（注：#super[†] 请注意，这个特定的 SDP 约束非常简单，其实也可以写成二阶锥约束。）

#ufig-box([#image("data/sdp_relaxation_quadratic.svg", width: 80%)], caption: [目标函数在 $a = 0.8$、$b = 0.5$ 时的优化景观。])

我在图中画出了可行域，并用箭头标出了目标函数。可以看到，可行域是 $y = x^2$ 的上图与线性约束的交集。现在来看关键之处：对于线性目标函数，最优解（几乎）不会在非顶点处触及线性约束（这与线性规划中的经典图像有关）。具体到本例，只有当 $a = b \;$ 时约束 $y = x^2$ 才会不起作用；而对于其他任何目标函数，这个松弛都会给出 $y = x^2$，从而给出原问题的最优解。注意，我们同样也可以写成二次等式约束的形式。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/optimization/sdp.ipynb")[在 Colab 中打开笔记本]
]

#ubox("例", [单位圆的半正定规划松弛])[
另一个有用的例子是

#ueq($ min_(upright(bold(x))) quad & upright(bold(x))^T upright(bold(A)) upright(bold(x)) + upright(bold(b))^T upright(bold(x)) \,\
upright("subject to") quad & upright(bold(x))^T upright(bold(x)) = 1 . $)

同样，这个优化问题是非凸的，但我们可以把半正定规划松弛写成

#ueq($ min_(upright(bold(Y)) \, upright(bold(x))) quad & "tr" \( upright(bold(A)) Y \) + upright(bold(b))^T upright(bold(x)) \,\
upright("subject to") quad & "tr" \( upright(bold(Y)) \) = 1 \,\
 & upright(bold(Y)) succ.curly.eq upright(bold(x)) upright(bold(x))^T \, $)

其中半正定约束同样是利用舒尔补写出的。当 $upright(bold(x)) in bb(R)^2 \,$ 时，半正定约束告诉我们 $Y_11 gt.eq x_1^2$ 且 $Y_22 gt.eq x_2^2$；再结合迹约束，我们便得到

#ueq($ Y_22 = 1 - Y_11 gt.eq x_2^2 arrow.r.double 1 - x_2^2 gt.eq Y_11 gt.eq x_1^2 arrow.r.double 1 gt.eq x_1^2 + x_2^2 . $)

图像再次呈现出锥体的仿射截面（现在维数更高）。在给定线性目标函数的情况下，我们预期最优解要么无界，要么落在一条或多条约束上。只要最优解是唯一的，优化就会得到满足 PSD 约束的秩一解（矩阵 $Y$ 是秩一的，舒尔补矩阵也是秩一的），这意味着 $upright(bold(Y)) = upright(bold(x)) upright(bold(x))^T$，于是我们有 $upright(bold(x))^T upright(bold(x)) = 1 .$ 当凸松弛给出原问题的最优解时，我们称这个凸松弛是“紧的”。

让我们把它与更简单的松弛进行比较：

#ueq($ min_(upright(bold(x))) quad & upright(bold(x))^T upright(bold(A)) upright(bold(x)) + upright(bold(b))^T upright(bold(x)) \,\
upright("subject to") quad & upright(bold(x))^T upright(bold(x)) lt.eq 1 \, $)

它可以写成一个二阶锥规划（SOCP）。当目标函数是线性的 $\( upright(bold(A)) = 0 \, upright(bold(b)) eq.not 0 \)$ 时，即使是这个更简单的松弛也是紧的。但当目标函数是二次的时候，如果该二次函数的最小值落在单位圆盘内部，那么松弛就不是紧的（而是“松的”）------最优解会满足约束 $upright(bold(x))^T upright(bold(x)) lt.eq 1$，但不满足 $upright(bold(x))^T upright(bold(x)) = 1 .$ 在 PSD 松弛中，凸松弛会是紧的，因为此时目标函数（在提升后的坐标下）是线性的，只要 $upright(bold(b)) eq.not 0$，它就会把解推向边界。

我在笔记本中给出了一个可以动手玩的数值例子：#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/optimization/sdp.ipynb")[在 Colab 中打开笔记本] 令人惊叹的是，即使目标函数是非凸的，这个 SDP 松弛也能给出最优解。我在笔记本中给出了一个目标函数为凹函数的例子（例如 $upright(bold(A)) prec.curly.eq 0$）。
]

=== C.3.3 平方和优化

事实证明，正如我们可以用 SDP 在正的二次方程上进行搜索一样，我们可以将其推广为在正的多项式方程上进行搜索。明确地说，对于二次方程，我们有

#ueq($ upright(bold(P)) succ.curly.eq 0 quad arrow.r.double quad upright(bold(x))^T upright(bold(P)) upright(bold(x)) gt.eq 0 \, quad forall upright(bold(x)) . $)

事实证明，我们可以将其推广为

#ueq($ upright(bold(P)) succ.curly.eq 0 quad arrow.r.double quad upright(bold(m))^T \( upright(bold(x)) \) upright(bold(P)) upright(bold(m)) \( upright(bold(x)) \) gt.eq 0 \, quad forall upright(bold(x)) \, $)

其中 $upright(bold(m)) \( upright(bold(x)) \)$ 是一个由多项式方程构成的向量，通常选取为#emph[单项式]（只含一项的多项式）组成的向量。以这种方式参数化的正多项式集合，恰好就是可以写成#emph[平方和]的多项式集合\[101\]。虽然已知并非所有正多项式都能写成这种形式，但关于这个差距已有许多研究。对我们的目的而言，这个差距非常小（甚至有论文专门试图寻找一致为正但不是平方和的多项式）；我们应当记住这个差距的存在，但它不会妨碍我们的大多数应用场景。

更妙的是，关于如何选取 $upright(bold(m)) \( upright(bold(x)) \)$ 中的各项，人们已经积累了相当多的知识。例如，如果我给你一个多项式

#ueq($ p \( x \) = 2 - 4 x + 5 x^2 $)

并问它是否对所有实数 $x$ 都取正值，我可以通过给出如下的平方和分解来让你信服：

#ueq($ p \( x \) = 1 + \( 1 - 2 x \)^2 + x^2 \, $)

或者这个分解

#ueq($ p \( x \) = mat(delim: "[", 1; x)^T mat(delim: "[", 2, - 2; - 2, 5) mat(delim: "[", 1; x) \, $)

因为该二次型中的矩阵是半正定的。一般地，我可以构造一个单项式向量，包含所有次数不超过 $p$ 次数一半的单项式（实际上我们可以做得更好，但这里不展开那些细节）。在实践中，这对我们的意义是：已经有人编写了优化前端，它们接受带有“多项式为正”这类约束的高层描述，并自动为你生成 SDP 问题，而无需你去思考 $upright(bold(m)) \( upright(bold(x)) \)$ 中应出现哪些项（参见 \[334\]）。这类优化问题被称为平方和（SOS）优化。

碰巧的是，$upright(bold(m)) \( upright(bold(x)) \)$ 的具体选取方式会对所得半定规划的数值特性产生巨大影响（也会影响你能否用商业求解器将其解出）。Drake 实现了一些相当新颖/先进的算法来使这一过程良好运作 \[335\]。

我们将带平方和约束的优化问题写作

#ueq($ p \( upright(bold(x)) \) upright(" is SOS") $)

作为如下约束的简写：对所有的 $upright(bold(x))$ 都有 $p \( upright(bold(x)) \) gt.eq 0$，其依据是能够找到相应的平方和分解。

这一方法出人意料地强大。它使我们能够用凸优化来求解那些看起来非常非凸的优化问题。

#ubox("例", [通过 SOS 进行全局最小化])[
考虑下面这个著名的二元非线性函数（称为“六驼峰函数”：

#ueq($ p \( x \) = 4 x^2 + x y - 4 y^2 - 2.1 x^4 + 4 y^4 + 1 / 3 x^6 . $)

该函数有六个局部极小值，其中两个是全局极小值 \[336\]。

#ufig-box([#image("figures/six_hump_camel.svg", width: 90%)], caption: [六峰骆驼函数（six-hump camel）的三维曲面与等高线。])

通过构造一个简单的平方和优化问题，我们实际上可以求出这个函数的最小值（严格来说，这只是一个下界，但在本例以及许多情况下，这个下界出奇地紧）：

#ueq($ max_lambda med med & lambda\
upright("s.t. ") & p \( x \) - lambda upright(" is sos.") $)

动手试试这段代码吧（其中大部分行只用于绘图；实际的优化问题本身相当简洁、易于构造）。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/optimization/sos_six_hump_camel.ipynb")[在 Colab 中打开笔记本]

注意，这样求出的是最小值，但并不能直接给出使函数取最小值的 $upright(bold(x))$。要提取极小化子，需要考察对偶问题（例如参见 \[336\]）。在许多应用中，例如#link("lyapunov.html#optimization")[李雅普诺夫分析]，甚至根本不需要求出极小化子。
]

==== C.3.3.1 半代数集上的平方和

S-过程。

==== C.3.3.2 代数簇上的平方和优化

S-过程

使用商环

基于采样的商环

==== C.3.3.3 DSOS 与 SDSOS

=== C.3.4 求解技术

内点法（Gurobi、Mosek、Sedumi 等）、一阶方法

== C.4 非线性规划

非线性优化问题的一般形式为

#ueq($ min_z c \( z \) quad upright("subject to") quad bold(phi.alt) \( z \) lt.eq 0 \, $)

其中 $z$ 是#emph[决策变量]向量，$c$ 是标量#emph[目标函数]，$phi.alt$ 是#emph[约束]向量。注意，虽然我们写作 $phi.alt lt.eq 0$，但这种表述同样可以刻画决策变量的正性约束（只需将约束乘以 $- 1$）以及等式约束（只需同时列出 $phi.alt lt.eq 0$ 和 $- phi.alt lt.eq 0$）。

你脑海中应当呈现的画面是：一个定义在（多维）$z$ 上的非线性、可能非凸的目标函数，其中满足约束的 $z$ 取值构成其一个子集。

#ufig-box([#image("figures/nonlinear_optimization_w_minima.svg", width: 80%)], caption: [非线性优化问题的一维示意。红点表示局部极小值，蓝点表示最优解。])

注意，极小值既可能源于目标函数导数为零，#emph[也可能]源于倾斜的目标函数受到约束的阻挡。

求解这类优化问题的数值方法需要一个初始猜测 $hat(z)$，然后尝试沿目标函数向下移动以到达极小值。常见的方法包括#emph[梯度下降]，即计算或估计目标函数的梯度；以及二阶方法，例如#emph[序列二次规划（SQP）]，它对目标函数做局部二次近似、对约束做局部线性近似，并在每次迭代中求解一个二次规划，从而直接跳到局部近似的最小值处。

虽然并非严格必需，但如果能显式地计算目标函数和约束的梯度，这些算法往往能获益良多；否则就只能通过数值微分来获得梯度。除了纯粹的速度考量之外，我强烈倾向于显式计算梯度，因为这有助于避免有限差分方法中容易悄然出现的数值精度问题。计算这些梯度的需求将是下文讨论的一个重要主题，我们在 Drake 中也不遗余力地为所提供的函数提供了显式梯度，并为用户自定义的函数提供了自动微分功能。

刚开始的时候，我认为实现梯度下降甚至二阶方法并没有什么难度，于是所有的求解器都是我自己写的。现在我意识到我错了。现有的商用非线性规划求解器在性能上远超我自己写的任何东西，其中包含许多技巧、细节和参数选择，这些在实践中能带来巨大的差别。其中一些求解器还能利用问题中的稀疏性（例如，当约束以稀疏的方式作用于决策变量时）。如今，我们最常使用的是 SNOPT \[337\]，它现在已随 Drake 的二进制发行版一同提供，此外我们还#link("http://drake.mit.edu/doxygen_cxx/group__solvers.html")[支持一整套数值求解器]。请注意，虽然我确实提倡使用这些工具，但你不必把它们当作黑箱来用。在很多情况下，通过理解并选择非默认的配置参数，你可以提升优化的性能。

=== C.4.1 二阶方法（SQP / 内点法）

=== C.4.2 一阶方法（SGD / ADMM）

==== C.4.2.1 罚函数法

增广拉格朗日法

==== C.4.2.2 投影梯度下降

=== C.4.3 零阶方法（CMA）

#utodo[我最初的清单：拉格朗日乘子 / KKT、梯度下降、SQP（SNOPT、NLOPT、IPOPT）、全局优化]

=== C.4.4 例：逆运动学

== C.5 混合离散（组合）与连续优化

=== C.5.1 搜索、SAT、一阶逻辑、SMT 求解器、LP 解释

=== C.5.2 混合整数凸优化

一本关于 MIP 的高级但非常易读的书 \[338\]。关于 MILP 的一篇很好的综述论文 \[339\]。

=== C.5.3 凸集图

凸集图（Graphs of Convex Sets，GCS）是一个通用的优化框架，用于将自然地在图上描述的组合优化问题（例如最短路径问题 \[340\]、旅行商问题、最小生成树、设施选址等）与连续优化相结合。它最初在 \[63\] 中提出，我们在 Drake 中有一个成熟的#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1geometry_1_1optimization_1_1_graph_of_convex_sets.html")[实现]。GCS 对“最短路径问题”的扩展在最优控制中非常自然，因此我将以最短路径问题作为这里的贯穿示例。关于 GCS 作为优化框架的出色且完整得多的论述，请参见 \[341\]。

==== C.5.3.1 最短路径问题

考虑一个非常经典的问题：在左图所示的图上，寻找从起点 $s$ 到目标点 $t \,$ 的（带权）最短路径。该问题由一组顶点、一组（可能是有向的）边以及遍历每条边的代价来描述。#image("figures/shortest_path.svg", width: 49%)#image("figures/shortest_path_between_convex_sets.svg", width: 49%) 左：标准有向图上的最短路径问题（从起点 $s$ 到目标点 $t$）。右：向凸集图的推广。

众所周知，离散图搜索可以表述为一个线性规划。定义一个图，其顶点为 $V$，边为 $\( i \, j \) in E$，代价 $c_(i j) gt.eq 0$ 对应于边 $\( i \, j \)$。定义决策变量 $phi_(i j)$，我们寻求这样的解：若边 $\( i \, j \)$ 在最短路径上，则 $phi_(i j) = 1$，否则为 $phi_(i j) = 0$。我们可以将该线性规划写作

#ueqno($ min_phi quad sum_(\( i \, j \) in E) c_(i j) phi_(i j) #h(2em) upright("(path length)") $, "(C.1)")

#ueqno($ upright(s . t .) quad sum_(j in E_i^(o u t)) phi_(i j) + delta_(t i) = sum_(j in E_i^(i n)) phi_(j i) + delta_(s i) \, forall i in V \, #h(2em) upright("(flow constraints)") $, "(C.2)")

#ueqno($ phi_(i j) in { 0 \, 1 } \, forall \( i \, j \) in E . #h(2em) upright("(binary constraints)") $, "(C.3)")

（路径长度）就是解路径中所有边的代价之和。（流约束）是一种巧妙的编码方式，表示流入之和等于流出之和（起点和目标点除外，它们分别由 $delta_(s i)$ 和 $delta_(t i)$ 修改）。

GCS 为这个问题提供了一个简单但强大的推广：每当我们访问图中的一个顶点时，我们还允许从与该顶点相关联的凸集中选取一个元素。边的长度允许是对应集合中连续变量的凸函数，我们还可以在边上写出凸约束（任何解路径都必须满足这些约束）。对于上述最短路径问题的推广，我们现在有：

#ueq($ min_(phi \, x) quad & sum_(\( i \, j \) in E) ell_(i j) \( x_i \, x_j \) phi_(i j)\
upright(s . t .) quad & x_i in X_i \, &  & forall i in V \,\
 & sum_(j in E_i^(o u t)) phi_(i j) + delta_(t i) = sum_(j in E_i^(i n)) phi_(j i) + delta_(s i) lt.eq 1 \, &  & forall i in V \,\
 & phi_(i j) in { 0 \, 1 } \, &  & forall \( i \, j \) in E . $)

其中 $ell_(i j) gt.eq 0$ 是边的长度，它可以是由相关顶点变量构成的凸函数，而 $X_i$ 是与顶点 $i$ 相关联的有界凸集。Drake 中的 `GraphOfConvexSets` 实现还允许你对顶点和边添加额外的凸约束。

GCS 相对较新，但对于原始最短路径问题的整数规划形式，人们已经了解很多。特别地，众所周知，如果所有代价都是正的，那么当我们对最后一行取自然的凸松弛，把 $phi_(i j) in { 0 \, 1 }$ 替换为 $phi_(i j) in \[ 0 \, 1 \]$ 时，这个凸松弛#emph[总是紧的]。这个线性规划的解将给出最短路径问题的最优解！严格来说，在这个特定情形下，我们甚至可以把最后一行松弛为 $phi_(i j) gt.eq 0$。

虽然如上所写的凸集图上的最短路径问题具有双线性目标函数，但它可以自然地表述为一个混合整数凸优化问题（MICP）。事实上，GCS 能够编码 NP-难的问题，但我们同样可以研究对二值变量取自然凸松弛的紧致性。使这一框架如此强大的原因在于，我们为 GCS 开发了一种既高效又非常强的凸松弛。这意味着你可以比以往的转录方法快几个数量级地把 GCS 问题求解到全局最优。但在实践中，我们发现#emph[只求解凸松弛]（再加上一点取整）几乎总是足以恢复最优解。如今，在 GCS 的机器人学应用中，我们几乎从不求解完整的 MICP。

在这套讲义的背景下，能够不依赖 MIP 求解器来求解组合问题对我来说意义重大：最好的 MIP 求解器都是商业授权的（而且非常昂贵）。能够只用凸优化求解困难的问题实例，也意味着我们可以用开源求解器来求解它们。

#udetails([如果你想了解关于 GCS 为何有效以及如何工作的#emph[更多]细节，请展开此处。])[
收紧任何凸松弛的一种非常标准的做法是把约束相乘。通常，这会急剧增加约束的数量，并提高问题的复杂度（例如，线性约束相乘会得到二次约束，处理起来更具挑战性）。使 GCS 如此有效的关键观察是：

#list(
  [我们只需将少量约束相乘，就能看到巨大的改进，这得益于图所引入的天然稀疏模式，并且],
  [利用透视函数（perspective function）的机制 \[107\]，2.3.3 节，将二值变量乘以凸代价和约束，可以做到（基本上）不提高该优化的复杂度类别。]
)

凸集图（GCS）表述有许多优良性质。例如，当所有集合都是点时，我们的凸松弛保证是紧的，这使问题退化为离散图上的经典最短路径问题。\[63\] 和 \[341\] 给出了全部细节！
]

#ubox("例", [二维凸集图的一个例子])[
我用各种不同的集合构建了一个二维的玩具 GCS 问题。通过求解凸松弛，我们可以得到总代价（路径长度）的下界。然后通过取整，我们可以找到一个可行解，它给出总代价的上界。由于二者在数值容差范围内相等，在这个问题中我们可以确认------甚至无需求解混合整数版本的问题------凸松弛是紧的。

#ufig-box([#image("figures/gcs_2d.svg", width: 80%)], caption: [二维图凸集（GCS）玩具问题：由多个凸集组成的可行域与求得的最优路径。])

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/optimization/gcs.ipynb")[在 Colab 中打开笔记本]
]

==== C.5.3.2 应用

以下是这些笔记中 GCS 应用的反向引用：

#list(
  [#link("trajopt.html#combinatorial")[轨迹优化]，例如],
  [#link("contact.html#gcs")[穿越接触的规划]，以及],
  [面向人形机器人和四足机器人的#link("humanoids.html#footstep")[落脚点规划]。]
)

你还可以在我关于操作（manipulation）的笔记中找到 GCS 的更多应用，尤其是#emph[运动学]轨迹优化方面的应用\](http:\/\/manipulation.mit.edu/trajectories.html\#gcs)。

== C.6 “黑箱”优化

无导数方法。其中一些允许带噪声的求值。

#utodo[多项式求根/同伦法、L1 优化、QCQP、LCP/变分不等式、BMI……、热启动……]

