#import "../template.typ": *
#import "../figures/cetzfigs.typ": *

#sec("1.7", "LP：CVXPY 实现")

#lead("回顾")[到目前为止，我们已经学习了几项内容：（1）凸优化的概念；（2）凸优化问题的典型分类；（3）为什么凸优化问题是可处理的（能在计算机上高效求解）；（4）一批可以转化为 LP 或可通过 LP 松弛求解的历史与经典例子；（5）求解 LP 的单纯形算法。不过，关于 LP 还有一项内容没有涉及，即如何通过运行在广泛使用的开源平台 Python 上的 CVXPY 之类编程工具来实现算法。]

#lead("内容提要")[本节将补上这一缺失的内容：学习如何通过 CVXPY 实现若干感兴趣的问题。具体来说，我们将讨论四方面内容。首先学习如何在 Python 中安装 CVXPY；然后通过一个简单例子研究 CVXPY 的基本语法；接着做一些代码实现练习以熟悉 CVXPY。我们将结合前面两个例子来进行：（i）康托罗维奇的胶合板切割问题（见 1.4 节中的 (1.47)）；（ii）在解释单纯形算法时引入的玩具例子（见 1.6 节中的 (1.74)）。]

#lead2([Python 中的 CVXPY])[根据所用平台的不同，有两种流行的软件工具：（1）CVX（运行在 MATLAB 中）；（2）CVXPY（运行在 Python 中）。MATLAB 更加用户友好，因而更容易使用，但它需要许可证。因此我们使用免费软件 CVXPY。]

CVXPY 是一个运行在较新版本 Python（版本 3）中的库。因此你应当先从 \ #link("https://www.python.org/downloads/")[https://www.python.org/downloads/] 下载并安装 Python 3。也可以使用 Anaconda 之类的虚拟环境工具：

#align(center)[#link("https://www.anaconda.com/products/individual")[https://www.anaconda.com/products/individual]]

更多细节请参考附录 A 中的 Python 教程。

为了安装 CVXPY，需要使用名为 pip 的库管理器。安装命令如下：

#code("pip install cvxpy", lang: "text")

要查看已安装库的列表，可以输入：

#code("pip list", lang: "text")

如果安装过程中遇到困难，请参考 \ #link("https://www.cvxpy.org/install/index.html")[https://www.cvxpy.org/install/index.html]。

#lead2([如何使用 CVXPY？])[为了让你大致了解如何使用 CVXPY，我们给出一个简单例子的 CVXPY 脚本：]

#eqn("1.98", $ min_x (x_1 - 3x_2)^2 : quad x_1 - x_2 <= 3, quad x_1 + x_2 = 10. $)

经过一些直接但繁琐的计算，你可以很容易地求出最优解为：$(x_1^*, x_2^*) = (6.5, 3.5)$。下面用如下 CVXPY 脚本进行验证：

#code("import cvxpy as cp

# optimization variable
x1 = cp.Variable()
x2 = cp.Variable()

# constraints
constraints = [x1-x2<=3, x1+x2==10]

# objective function
obj_min = cp.Minimize((x1-3*x2)**2)

# set up a problem
prob = cp.Problem(obj_min, constraints)

# solve the problem
prob.solve()

# print the solution
print('status: ', prob.status)
print('optimal value: ', prob.value)
print('optimal variables: ', x1.value, x2.value)")

这里 `cp.Variable()` 中的空括号用于生成标量优化变量。要创建更高维的向量，比如 $d$ 维，可以将维数放在括号内，例如 `cp.Variable(d)`。有时优化变量是矩阵形式，特别是在我们将在 1.13 节学习的半定规划（SDP）情形中。此时使用 `cp.Variable(d1,d2)`，其中 $(d_1, d_2)$ 是所关心矩阵的行数和列数。对于等式约束，使用符号 `==` 而不是 `=`。命令 `cp.Minimize` 用于最小化，`cp.Maximize` 用于最大化。命令 `cp.Problem` 是一个优化问题对象，它以目标函数和约束作为输入参数。命令 `prob.solve()` 求解优化问题并相应地输出最优值。最后三行用于检查解是否最优，并返回最优值和最优解。在本例中，我们应当读到：

#code("status: optimal
optimal value: 16.0
optimal variables: 6.5 3.5", lang: "text")

注意最优解与手工计算的结果相同。现在你或许对如何用 CVXPY 编程有了非常粗略的了解。当然，对于你可能感兴趣的一些问题，这还不够。因此我们结合前面研究过的两个例子再做些练习。

#lead2([练习 1：康托罗维奇的胶合板切割问题 (1.47)])[回顾该问题：]

#eqn("1.99", $ min x_3 : quad 0 <= x_1 <= 1, quad 0 <= x_2 <= 1, quad -10x_1 - 20x_2 - x_3 <= 0, quad 10x_1 + 40x_2 - x_3 - 50 <= 0. $)

利用上面学到的语法，可以很容易地编写如下代码：

#code("import cvxpy as cp
x1 = cp.Variable()
x2 = cp.Variable()
x3 = cp.Variable()
constraints = [x1>=0, x1<=1,
               x2>=0, x2<=1,
               -10*x1-20*x2-x3<=0,
               10*x1+40*x2-x3-50<=0
obj_min = cp.Minimize(x3)
prob = cp.Problem(obj_min, constraints)
prob.solve()
print('status: ', prob.status)
print('optimal value: ', prob.value)
print('optimal variables: ', x1.value, x2.value, x3.value)")

#code("status: optimal
optimal value: -20.00000000023447
optimal variables: 1.0000000001581 0.4999999998885342
-20.00000000023447", lang: "text")

事实上，最优值是 $-20$，最优变量应为 $(x_1^*, x_2^*, x_3^*) = (1, 0.5, -20)$。因此与上面的数值解相比存在一些微小差异。这是因为 CVXPY 通过算法在计算机上运行，会引入一些数值上的差异。

#lead2([练习 2：用于单纯形算法的玩具例子])[回顾该玩具例子：]

#eqn("1.100", $ max 5x_1 + 4x_2 : quad 3x_1 + 5x_2 <= 78, quad 4x_1 + x_2 <= 36, quad x_1, x_2 >= 0. $)

代码实现同样非常简单，如下所示。

#code("import cvxpy as cp
x1 = cp.Variable()
x2 = cp.Variable()
constraints = [3*x1+5*x2<=78,
               4*x1+x2<=36,
               x1>=0, x2>=0
obj_max = cp.Maximize(5*x1 + 4*x2)
prob = cp.Problem(obj_max, constraints)
prob.solve()
print('status: ', prob.status)
print('optimal value: ', prob.value)
print('optimal variables: ', x1.value, x2.value)")

#code("status: optimal
optimal value: 77.99999988422522
optimal variables: 5.999999990155606 11.999999983361798", lang: "text")

同样可以看到，与最优值 78 和最优变量 $(x_1^*, x_2^*) = (6, 12)$ 相比，存在非常微小的数值差异。

你可能还想做更多练习。别担心，我们在接下来的习题集中准备了一些练习题，你将有机会进行更多练习。

#lead("展望")[至此，LP 的全部内容就讲完了。下一节中，我们将转向凸优化的第二个实例：最小二乘（LS）。具体来说，我们将讨论三方面内容。首先回顾什么是 LS 问题；然后给出一种几何直观，帮助我们理解 LS 解的含义，以及为什么从直觉上看该解是合理的；最后研究机器学习中的一个非常重要的应用：分类问题。]

#pset(2)

#prob("2.1", "全概率公式")[考虑离散随机变量 $X in cal(X)$ 和 $Y in cal(Y)$，其概率分布分别为 $P_X$ 和 $P_Y$。]
#pit([(a)], [陈述全概率公式并证明。])
#pit([(b)], [设 $P_(X,Y)$ 是 $(X, Y)$ 的联合分布。证明])
#eqn("1.101", $ sum_(y in cal(Y)) P_(X,Y)(x, y) = P_X(x) quad forall x in cal(X). $)
#pit([(c)], [设 (1.101) 成立。证明 $P_(X,Y)$ 满足概率公理之一：])
#eq([$ sum_(x in cal(X)) sum_(y in cal(Y)) P_(X,Y)(x, y) = 1. $])

#prob("2.2", "一阶 Wasserstein 距离")[设 $X in cal(X) := \{-2, 0, 2\}$ 是离散随机变量，其概率分布为：$P_X(x) = 1/4, 1/2, 1/4$，分别对应 $x = -2, 0, 2$。设 $Y in cal(Y) := \{-4, -1, 1, 4\}$ 是另一个离散随机变量，其分布为：$P_Y(y) = 3/8, 1/8, 1/8, 3/8$，分别对应 $y = -4, -1, 1, 4$。考虑可表述为如下形式的蒙日问题：给定 $P_X$ 和 $P_Y$，]
#eqn("1.102", $ W(P_X, P_Y) := min_(P_(X,Y)) bb(E)[norm(X - Y)] $)
#pit([], [其中最小化在所有满足边缘分布 $P_X$ 和 $P_Y$ 的联合分布 $P_(X,Y)$ 上进行：])
#eqs("1.103", $ sum_(y in cal(Y)) P_(X,Y)(x, y) = P_X(x) quad forall x in cal(X); $)
#eqs("1.104", $ sum_(x in cal(X)) P_(X,Y)(x, y) = P_Y(y) quad forall y in cal(Y). $)
#pit([(a)], [将上述优化问题转化为标准形式的 LP。])
#pit([(b)], [使用 CVXPY 求解该优化问题，并写出 CVXPY 实现的脚本。])

#prob("2.3", "线性分类")[考虑线性分类问题，其目标是找到一条直线形式的边界，能够区分正常邮件和垃圾邮件。给定训练数据集 $\{(x^((i)), y^((i)))\}_{i=1}^m$，存放在文件 “train.csv” 中。该文件位于 \ #link("http://csuh.kaist.ac.kr/convex_book/PS2/train.csv")[http://csuh.kaist.ac.kr/convex_book/PS2/train.csv]。这里 $x^((i)) := (x_1^((i)), x_2^((i)))$ 表示第 $i$ 个样本，$y^((i))$ 表示其对应标签（正常邮件 $= +1$；垃圾邮件 $= -1$）。]
#pit([(a)], [$m$ 和 $x^((i))$ 的维数分别是多少？])
#pit([(b)], [使用 Python 在二维空间中可视化数据点。提示：可以使用 Python 包 `matplotlib.pyplot`，其用法见附录 A.2。])
#pit([(c)], [为线性分类器建立优化问题，并使用 CVXPY 求解，同时写出 CVXPY 实现的脚本。])

#prob("2.4", "二分图匹配问题")[考虑将三个人一一分配给三项任务的二分图匹配问题。匹配代价给定为：]
#eq([$ (w_(11), w_(12), w_(13)) = (1, 2, 4), quad (w_(21), w_(22), w_(23)) = (1, 4, 2), quad (w_(31), w_(32), w_(33)) = (1, 3, 3) $])
#pit([], [其中 $w_(i j)$ 表示把任务 $j$ 分配给人员 $i$ 的代价。目标函数为：])
#eqn("1.105", $ min_(x_(i j)) sum_(i=1)^N sum_(j=1)^N w_(i j) x_(i j) $)
#pit([], [其中 $x_(i j) in \{0, 1\}$ 表示人员 $i$ 是否被分配到任务 $j$，$N = 4$ 是人员（或任务）数。这里约束是每个人必须被分配，每项任务也必须被分配：])
#eqs("1.106", $ sum_(j=1)^N x_(i j) = 1 quad forall i in \{1, ..., N\} quad ("每个人必须被分配到一项任务"); $)
#eqs("1.107", $ sum_(i=1)^N x_(i j) = 1 quad forall j in \{1, ..., N\} quad ("每项任务必须被分配给一个人"). $)
#pit([(a)], [建立布尔优化问题，推导最优值 $p^*$ 和最优解 $x^*$。可以手工或借助计算机完成。])
#pit([(b)], [建立 LP 松弛问题，使用 CVXPY 求解（得到 $p_"LP"^*$ 和 $x_"LP"^*$），并写出 CVXPY 实现的脚本。$p_"LP"^* = p^*$ 吗？])

#prob("2.5", "单纯形算法的标准形式与松弛形式")[考虑如下 LP：]
#eq([$ min x_1 + x_2 : quad 2x_1 + x_2 >= 1, quad x_1 + 3x_2 >= 1, quad x_1 >= 0, quad x_2 >= 0. $])
#pit([(a)], [将其转化为单纯形算法的标准形式。])
#pit([(b)], [将 (a) 中得到的标准形式转化为松弛形式。])

#prob("2.6", [单纯形算法：使 $z$ 最大化的方向])[考虑我们在 1.6 节研究过的例子：]
#eqs("1.108", $ max z : $)
#eqs("1.109", $ z - 5x_1 - 4x_2 = 0 $)
#eqs("1.110", $ 3x_1 + 5x_2 + s_1 = 78 $)
#eqs("1.111", $ 4x_1 + x_2 + s_2 = 36 $)
#eqs("1.112", $ x_1, x_2, s_1, s_2 >= 0. $)
#pit([], [假设取初始可行点：])
#eqs("1.113", $ (x_1, x_2, s_1, s_2) = (0, 0, 78, 36). $)
#pit([], [考虑扰动初始点的三个可能方向：（i）$(x_1, x_2) = (delta, 0)$；（ii）$(x_1, x_2) = (0, delta)$；（iii）$(x_1, x_2) = (delta_1, delta_2)$，其中 $delta, delta_1, delta_2 >= 0$。])
#pit([(a)], [设 $delta = delta_1 + delta_2 = 1$。哪个方向使 $z$ 最大化？])
#pit([(b)], [设在满足约束的前提下可任意选择 $(delta, delta_1, delta_2)$。$(delta_1, delta_2) = (102/17, 204/17)$ 是有效选择吗（即满足约束）？若是，此时 $z$ 是多少？这种情况下使 $z$ 最大化的方向是什么？])
#pit([(c)], [采用第三种选择时，与在第一种（或第二种）选择中寻找最佳 $delta$ 相比，讨论寻找最佳 $(delta_1, delta_2)$（以使 $z$ 最大）是否容易。如果约束更多、松弛变量也更多，情况又如何？])

#prob("2.7", "单纯形算法：练习 1")[考虑如下 LP：]
#eq([$ max 4x_1 + 3x_2 : quad 2x_1 + 3x_2 <= 6, quad -3x_1 + 2x_2 <= 3, quad 2x_2 <= 5, quad 2x_1 + x_2 <= 4, quad x_1 >= 0, quad x_2 >= 0. $])
#pit([(a)], [使用 1.6 节学习的单纯形算法手工求解。])
#pit([(b)], [使用 CVXPY 求解，以对 (a) 中的解进行验证。])

#prob("2.8", "单纯形算法：练习 2")[考虑如下 LP：]
#eqn("1.114", $ min 3x_1 + 9x_2 : quad 2x_1 + x_2 >= 8; quad x_1 - 2x_2 >= -1; quad x_1 >= 0, quad x_2 >= 0. $)
#pit([(a)], [将问题转化为松弛形式。])
#pit([(b)], [使用单纯形算法求解，按 1.6 节学到的规则展示所有详细步骤。])
#pit([(c)], [编写 CVXPY 脚本求解上述优化问题 (1.114)。])

#prob("2.9", "判断正误")[]
#pit([(a)], [考虑我们在 1.4 节研究过的蒙日问题。设 $s_i >= 0$ 是料场 $i in \{1, 2, ..., m\}$ 开采的土壤量，$d_j >= 0$ 是建筑工地 $j in \{1, 2, ..., n\}$ 需求的土壤量。1.4 节在假设 $sum_(i=1)^m s_i = sum_(j=1)^n d_j = 1$ 下表明该问题可以表述为 LP。事实上，即使不对 $s_i$ 和 $d_j$ 作此假设，该问题同样可以表述为 LP。])
#pit([(b)], [LP 松弛技术能够给出最短路径问题的精确解。])
