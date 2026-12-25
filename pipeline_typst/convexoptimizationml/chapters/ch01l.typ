#import "../template.typ": *
#import "../figures/cetzfigs.typ": *

#sec("1.12", "二阶锥规划")

#lead("回顾")[到目前为止，我们已经研究了凸优化的三个实例：LP、LS 和 QP。上一节中，我们研究了 QP，并考察了 QP 的一个具有闭式解的特例：等式约束 LS。特别地，我们强调闭式解中出现的 KKT 矩阵，正是我们将在第 II 部分深入学习的 KKT 条件中出现的组成之一。]

#lead("内容提要")[本节将研究把 LP、LS 和 QP 作为特例包含在内的后续实例：二阶锥规划，简称 SOCP。我们将讨论四方面内容。首先研究什么是 SOCP 并验证问题的凸性；然后证明它包含 LP 和 QP；接着讨论 SOCP 发挥作用的若干应用，从而看出该问题的有效性；最后研究 CVXPY 实现。]

#lead2([二阶锥规划（SOCP）])[SOCP 的标准形式如下：]

#eqn("1.179", $ min_(x in RR^d) w^T x : quad norm(A_i x - b_i) <= c_i^T x + e_i, i in \{1, ..., m\}, quad F x = g $)

其中 $A_i in RR^(k_i times d)$，$b_i in RR^(k_i)$，$c_i in RR^d$，$e_i in RR$，$F in RR^(p times d)$，$g in RR^p$。算子 $norm(dot)$ 表示欧几里得范数。按照惯例，人们使用 $c_i^T x + e_i$ 而不是 $c_i^T x - e_i$（这与 $A_i x - b_i$ 的形式一致）。这里看起来复杂的不等式约束是你以前没见过的。首先验证该问题属于凸优化。为此，需要证明标准形式（右端为 0、使用“$<=$”型不等式）中左端的函数是凸的：

#eq([$ norm(A_i x - b_i) - c_i^T x - e_i. $])

注意上式中后一项 $-c_i^T x - e_i$ 是仿射的，欧几里得范数内部的项也是仿射的。由于凸性在加法和仿射变换下保持，只需证明 $norm(x)$ 是凸的。在一维情形下，函数 $norm(x)$ 呈“V”形，因此是凸的。事实证明，对任意维数也是如此。请自行验证。

#fig("1.31", [二阶锥的示意图：$\{(x, t) in RR^(d+1) : norm(x) <= t\}$，其中 $d = 2$。], fig-soc())

#lead2([为什么称为 SOCP？])[正如你可能猜到的，这一命名来自那个从未见过的不等式约束：]

#eqn("1.180", $ norm(A_i x - b_i) <= c_i^T x + e_i. $)

为了理解命名背后的道理，考虑一个能给出提示的极简设定：$A_i = I$，$b_i = 0$，$c_i = 0$，$e_i = t$。此时约束简化为 $norm(x) <= t$。现在考虑满足约束 (1.180) 的 $(x, t) in RR^(d+1)$ 的集合：

#eqn("1.181", $ cal(C) := \{(x, t) in RR^(d+1) : norm(x) <= t\}. $)

看看这个集合的形状，如图 1.31 所示，它看起来像一个冰淇淋蛋筒。而且集合中出现的范数是欧几里得范数，即 $ell_2$ 范数。因此它被称为二阶锥（SOC）。其他名称还有二次锥、冰淇淋锥或 Lorentz 锥。

既然约束 (1.181) 是原约束 (1.180) 的特例，你可能仍会 wondering 为什么问题 (1.179) 称为 SOCP。这里的一个关键观察是：$x$ 的仿射变换所构成的集合是 SOC：

#eq([$ (A_i x - b_i, c_i^T x + e_i) in cal(C). $])

由于凸性在仿射变换下保持，因此也可将原约束 (1.180) 视为经过仿射变换后的 SOC。所以可以把问题 (1.179) 解释为基于 SOC 约束的规划，简称为 SOCP。

#lead2([包含 QP：QP $arrow.r$ SOCP])[下面证明问题 (1.179) 包含 LP 和 QP 作为特例。在原问题中令]

#eq([$ A_i = 0 quad forall i in \{1, ..., m\} $])

即可立即看出包含 LP。

包含 QP 的证明稍微复杂一些。为此，我们将证明任何 QP 都可以转化为 SOCP 的形式。先从 QP 的标准形式开始：

#eqn("1.182", $ min w^T x + x^T Q x : quad A x - b <= 0, quad C x - e = 0 $)

其中 $Q in RR^(d times d) ⪰ 0$，$A in RR^(m times d)$，$C in RR^(p times d)$。这里令人困扰的是目标函数中出现的二次项 $x^T Q x$。为了把这个恼人的项转化为仿射项，首先通过特征值分解（EVD）处理矩阵 $Q$。由于 $Q$ 是对称的，可以应用 EVD 得到：

#eq([$ Q = U Lambda U^T $])

其中 $U in RR^(d times d)$ 是酉矩阵（即 $U^T U = I$），$Lambda$ 是对角矩阵：$Lambda = "diag"(lambda_1, ..., lambda_d)$，$lambda_i$ 表示 $Q$ 的第 $i$ 个特征值。现在定义 $y := Q^(1\/2) x$，其中

#eq([$ Q^(1\/2) := U Lambda^(1\/2) U^T $])

其中 $Lambda^(1\/2) := "diag"(sqrt(lambda_1), ..., sqrt(lambda_d))$。由于 $Q ⪰ 0$，$lambda_i$ 非负，因此该定义是有效的。由此得到 $y^T y = x^T Q x$。将新变量引入 (1.182)，得到：

#eqn("1.183", $ min_(x, y) w^T x + y^T y : quad A x - b <= 0, quad C x - e = 0, quad y = Q^(1\/2) x. $)

新引入的约束 $y = Q^(1\/2) x$ 是仿射的，这没问题；但目标中的二次项 $y^T y$ 仍有问题。为了将其转化为仿射项，引入一个新变量，比如 $t$，使得

#eqn("1.184", $ t >= y^T y. $)

这里的关键观察是：最小化 $t$ 等价于最小化 $y^T y$。为什么？通过最小化 $t$，可以使 $y^T y$ 的上界变小，从而尽可能减小 $y^T y$；类似地，通过最小化 $y^T y$，我们可以选择 $t$（我们的优化变量），使其恰好触及最小化后的 $y^T y$。因此，可以用 $t$ 替换目标中的 $y^T y$，同时加入约束 (1.184)，从而得到：

#eqn("1.185", $ min_(x, y, t) w^T x + t : quad A x - b <= 0, quad C x - e = 0, quad y = Q^(1\/2) x, quad y^T y <= t. $)

$y^T y <= t$ 是 SOC 约束吗？新引入的约束 $y^T y <= t$ 是 SOC 约束吗？乍一看似乎不是，因为它可以表示为 $norm(y) <= sqrt(t)$，而 $sqrt(t)$ 关于 $t$ 不是仿射的。但事实证明，经过一些修改就可以做到。为看清这一点，先将其改写为 $4 norm(y)^2 <= 4 t$。一个有趣的技巧是把 $4t$ 表示为 $(t + 1)^2 - (t - 1)^2$。于是得到：

#eq([$ 4 norm(y)^2 + (t - 1)^2 <= (t + 1)^2. $])

观察上式，每一项都带有平方指数。这让你想起了什么？它让人想起我们已经见过多次的高斯技巧：把平方和表示为堆叠矩阵的欧几里得范数。换句话说，利用该技巧得到：

#eq([$ norm(mat(delim: "[", 2y; t - 1))^2 <= (t + 1)^2. $])

去掉两边的平方指数，然后利用 SOC 的定义 (1.181)（连同 $t$ 的非负性），可以看出集合

#eq([$ (mat(delim: "[", 2y; t - 1), t + 1) $])

（优化变量的仿射变换）是一个 SOC：

#eq([$ (mat(delim: "[", 2y; t - 1), t + 1) in cal(C). $])

因此，由 QP 得到如下 SOCP：

#eqn("1.186", $ min_(x, y, t) w^T x + t : quad A x - b <= 0, quad C x - e = 0, quad y = Q^(1\/2) x quad ("仿射"), quad norm(mat(delim: "[", 2y; t - 1)) <= t + 1 quad ("SOC"). $)

#lead2([应用])[你可能会问为什么关心 SOCP。一个明显的原因是它像 LP 和 LS 一样有许多应用。特别地，这里强调该问题发挥关键作用的两个特定场景。]

第一个场景代表现实相关的情形，其中数据和/或参数存在不确定性。例如，在正常邮件与垃圾邮件分类中，数据点可以看作某种随机量。事实证明，把这种概率因素考虑进来，可以把我们（在 1.5 节建立的）原 LP 修改为 SOCP。事实上，这种修改后的 LP 属于更广泛的一类 LP，称为鲁棒 LP，它涵盖了 LP 的所有概率变体（Ben-Tal and Nemirovski, 1998; El Ghaoui and Lebret, 1997）。

另一个例子是矩阵 $A$ 不确定的 LS 问题。例如，在我们在 1.10 节研究的 CT 应用中，矩阵 $A$ 包含射线轨迹穿过小网格的长度信息。由于长度是测量得到的量，它可能包含测量噪声，从而带来不确定性。考虑到这一点，可以把原 LS 修改为 SOCP。

第二个场景涉及用欧几里得范数表述优化问题的情况。例子包括：（i）最小化距离的选址规划，其中希望定位一个仓库以服务许多服务点，同时最小化运输成本，而运输成本通常与欧几里得距离成正比（Drezner and Hamacher, 2004）；（ii）图像去噪，其任务是去除图像边缘上的噪声影响，同时引入一种涉及欧几里得范数的正则化项；（iii）惩罚 LS，其中希望在目标函数中加入与欧几里得范数相关的项以惩罚噪声影响，从而最小化噪声影响。

出于聚焦的考虑，这里不涵盖上述所有应用，而是讨论一个应用：鲁棒 LP。

#lead2([鲁棒 LP 的一个例子：机会规划（Geletu et al., 2013）])[我们想强调的应用是鲁棒 LP 的一个著名例子，称为机会规划（CP）。为便于说明，考虑只含一个不等式约束的简单 LP：]

#eqn("1.187", $ min_(x in RR^d) w^T x : quad a^T x <= b $)

其中 $w, a in RR^d$，$b in RR$。在正常邮件与垃圾邮件分类中，这里用红色标出的 $a$ 表示一个数据点。如前所述，这样的数据点可以看作随机量，因此在这种情况下，$a$ 可以建模为随机向量。

为了处理不确定性，人们可能希望改为考虑如下概率约束：

#eqn("1.188", $ PP\{a^T x <= b\} >= 1 - epsilon $)

其中 $epsilon > 0$ 很小。事实上，也可以把基于间隔的线性分类器理解为另一种概率方法，因为它用间隔来处理离群点。这里考虑的方法是一种更直接的方法，直接在约束中使用概率。不等式 (1.188) 意味着约束以很高的概率成立，例如以概率 $1 - epsilon$ 成立。现在的问题是：如何计算 $PP(a^T x <= b)$？

#lead2([$PP(a^T x <= b)$ 的高斯近似])[事实上，由于我们不知道向量 $a$ 所服从的概率分布，精确计算在现实中几乎不可能。一种处理方法是假设向量 $a$ 服从某个概率计算可处理的著名分布，从而近似计算。这样的著名分布之一就是高斯分布。高斯分布不仅在计算上可处理，而且能很好地代表许多实际情形。]

因此，我们使用高斯分布来近似概率计算。具体来说，假设随机向量 $a$ 服从如下高斯分布：

#eqn("1.189", $ a ~ cal(N)(overline(a), K) $)

其中 $overline(a)$ 表示均值 $bb(E)[a]$，$K$ 表示其协方差矩阵，定义为 $K := bb(E)[(a - overline(a))(a - overline(a))^T]$。这里符号“$~$”表示“服从……分布”，$cal(N)$ 表示高斯（或正态）分布。

考虑 $a$ 的线性组合 $a^T x$，这是我们关心的量。在高斯假设 (1.189) 下，$a^T x$ 也是高斯的：

#eq([$ a^T x ~ cal(N)(overline(a)^T x, x^T K x). $])

为什么？见题 4.3。利用这一点，可以计算：

#eqn("1.190", $ PP\{a^T x <= b\} = PP\{(a^T x - overline(a)^T x)/(sqrt(x^T K x)) <= (b - overline(a)^T x)/(sqrt(x^T K x))\} = Phi((b - overline(a)^T x)/(sqrt(x^T K x))) $)

其中 $Phi(dot)$ 表示标准高斯分布（即均值为零、方差为 1）的累积分布函数（CDF）：$Phi(x) := PP(t <= x)$，其中 $t ~ cal(N)(0, 1)$；CDF 的示意图见图 1.32。

#fig("1.32", [标准高斯分布 $cal(N)(0, 1)$ 的累积分布函数（CDF）$Phi(x)$。], image("../figures/fig-1.32.svg", width: 58%))

将 (1.190) 代入 (1.188)，得到：

#eq([$ Phi((b - overline(a)^T x)/(sqrt(x^T K x))) >= 1 - epsilon. $])

由于 $Phi(dot)$ 是单调非减的一一映射函数（再次见图 1.32），可以求反函数得到：

#eq([$ (b - overline(a)^T x)/(sqrt(x^T K x)) >= Phi^(-1)(1 - epsilon), $])

进而得到：

#eqn("1.191", $ Phi^(-1)(1 - epsilon) sqrt(x^T K x) <= b - overline(a)^T x. $)

#lead2([CP $arrow.r$ SOCP])[将 (1.191) 应用于 (1.187)，得到：]

#eqn("1.192", $ min_(x in RR^d) w^T x : quad Phi^(-1)(1 - epsilon) sqrt(x^T K x) <= b - overline(a)^T x. $)

现在的问题是：上述约束是 SOC 约束吗？为了弄清这一点，令 $y := K^(1\/2) x$ 来简化约束。由于 $K$ 是半正定的，可以定义 $K^(1\/2)$。于是得到：

#eq([$ norm(y) <= (b - overline(a)^T x)/(Phi^(-1)(1 - epsilon)). $])

这里不等号方向保持不变，因为 $Phi^(-1)(1 - epsilon) > 0$（由于 $1 - epsilon > 1/2$）。注意，优化变量的仿射变换所构成的集合是 SOC：

#eq([$ (y, (b - overline(a)^T x)/(Phi^(-1)(1 - epsilon))) in cal(C). $])

因此，由 CP 得到如下 SOCP：

#eqn("1.193", $ min_(x, y) w^T x : quad y = K^(1\/2) x quad ("仿射"), quad norm(y) <= (b - overline(a)^T x)/(Phi^(-1)(1 - epsilon)) quad ("SOC"). $)

顺便说一句：可以用同样的思想处理存在多个数据点的更一般情形。在那种一般情形下，最终会得到带多个 SOC 约束的 SOCP。请自行验证。

#lead2([如何求解 SOCP？])[与 QP 一样，SOCP 一般来说没有闭式解。因此如前所述，应依靠强对偶来获得算法洞见。我们将在第 II 部分深入学习。]

#lead2([CVXPY 实现])[最后介绍如何编写 CVXPY 脚本求解具有如下标准形式的 SOCP：]

#eqn("1.194", $ min_(x in RR^d) w^T x : quad norm(A_i x - b_i) <= c_i^T x + e_i, i in \{1, ..., m\}, quad F x = g $)

其中 $A_i in RR^(k_i times d)$，$b_i in RR^(k_i)$，$c_i in RR^d$，$e_i in RR$，$F in RR^(p times d)$，$g in RR^p$。例如，考虑 $m = 1$ 的简单情形，相应的矩阵和向量为：

#eq([$ w = mat(delim: "[", 1; 3; 2), quad A_1 = mat(delim: "[", 10, 2, -3; 3, 5, 1; -1, 1, 7), quad b_1 = mat(delim: "[", 2; 4; 7), quad c_1 = mat(delim: "[", 3; 3; 1), quad e_1 = 4, quad F = mat(delim: "[", 2, -1, 2), quad g = 3. $])

实现代码如下：

#code("import cvxpy as cp
import numpy as np

# optimization variable
x = cp.Variable(3)

# construct (w,A_1,b_1,c_1,e_1,F,g)
w = np.array([1, 3, 2])
A1 = np.array([[10, 2, -3],
               [3, 5, 1],
               [-1, 1, 7]])
b1 = np.array([2, 4, 7])
c1 = np.array([3, 3, 1])
e1 = np.array([4])
F = np.array([[2, -1, 2]])
g = np.array([3])

# objective function
obj_min = cp.Minimize(w.T @ x)

# constraints
soc_constraints = [cp.SOC(c1.T @ x + e1, A1 @ x - b1)]
constraints = soc_constraints + [F @ x == g]

# set up a problem
prob = cp.Problem(obj_min, constraints)

# solve the problem
prob.solve()

# print the solution
print('status: ', prob.status)
print('optimal value: ', prob.value)
print('optimal x*: ', x.value)")

#code("status: optimal
optimal value: 0.5920529977190627
optimal x*: [ 0.55721217 -0.46268371  0.71144597]", lang: "text")

这里可以很容易地用内置函数构造 SOC 约束：

#code("cp.SOC(c1.T @ x + e1, A1 @ x - b1)", lang: "python")

#lead("展望")[到目前为止，我们已经研究了凸优化的四个实例：LP、LS、QP 和 SOCP。接下来将进入（从本书的角度看）最后一个把所有此前问题都作为特例包含在内的实例：半定规划（SDP）。]
