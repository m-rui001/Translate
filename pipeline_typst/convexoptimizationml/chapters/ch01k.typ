#import "../template.typ": *
#import "../figures/cetzfigs.typ": *

#sec("1.11", "二次规划")

#lead("回顾")[过去几节中，我们研究了凸优化的两个实例：LP 和 LS。对于 LP，我们探讨了许多可以表述为 LP 或通过 LP 松弛求解的重要例子；对于 LS，我们探讨了两个应用，展示了 LS 问题的威力。]

#lead("内容提要")[本节将研究把 LP 和 LS 作为特例包含在内的后续实例：二次规划（QP）。具体来说，我们将讨论五方面内容。首先研究什么是 QP 并证明其凸性；然后验证 QP 确实包含 LP 和 LS；接着研究一个具有闭式解的 QP 特例——约束最小二乘；第四部分简要讨论如何处理一般 QP；最后研究 CVXPY 实现。]

#lead2([二次规划])[QP 的标准形式为：]

#eqn("1.160", $ min w^T x + x^T Q x : quad A x - b <= 0, quad C x - e = 0 $)

其中 $Q = Q^T in RR^(d times d) ⪰ 0$ 是半正定（PSD）矩阵。我们称对称矩阵（比如 $Q = Q^T in RR^(d times d)$）是半正定的，如果 $v^T Q v >= 0$ 对所有 $v in RR^d$ 成立。等价地，人们也常用如下条件：$Q$ 的所有特征值非负。借助关于 $Q$ 的特征值分解以及一些处理，可以证明这两个条件等价。如果你还不信服，请自行验证。半正定条件简记为 $Q ⪰ 0$。这里 $(w, A, b, C, e)$ 具有相容的维数。利用凸性的二阶条件（见题 3.4），很容易证明 QP 确实是凸优化问题：

#eq([$ nabla^2 (w^T x + x^T Q x) = nabla (w + (Q + Q^T) x) = nabla (w + 2 Q x) = 2 Q ⪰ 0 $])

其中第一个和第三个等号来自关于向量 $x in RR^d$ 的梯度的定义（请查看题 1.2）；第二个和最后一个来自假设 $Q^T = Q ⪰ 0$。

显然，QP 包含 LP 作为 $Q = 0$ 的特例。为了检验它是否包含 LS，考虑：

#eqn("1.161", $ min_(x in RR^d) norm(A x - b)^2 = min_(x in RR^d) x^T (A^T A) x - 2 b^T A x + b^T b. $)

首先观察到 $b^T b$ 不会改变最优解；其次要注意 $A^T A$ 是半正定的。为什么？注意

#eqn("1.162", $ x^T A^T A x = (A x)^T (A x) = norm(A x)^2 >= 0 quad forall x in RR^d. $)

#lead2([等式约束 LS])[如开头所述，存在一个具有闭式解的特殊（但重要）情形。该特殊情形与普通 LS 非常相似——唯一的区别是我们额外加入了一个等式约束。我们称这样的问题为等式约束 LS：]

#eqn("1.163", $ min_(x in RR^d) norm(A x - b)^2 : quad C x - e = 0 $)

其中 $A in RR^(m times d)$，$b in RR^d$，$C in RR^(p times d)$，$e in RR^p$。

显然我们关心 $m >= d$ 的情形。为什么？回想 1.8 节讨论的内容。根据 $p$ 和 $d$ 的取值，现在可以考虑两种情形：（i）$p >= d$；（ii）$p < d$。第一种情形并不有趣，因为此时 $x^*$ 完全由等式约束决定（因而与最小化平方误差无关），或者无解。因此有趣的是第二种情形 $p < d$。对于宽（或方）矩阵 $C$，假设

#eqn("1.164", $ "rank"(C) = p. $)

我们还假设

#eqn("1.165", $ "rank" mat(delim: "[", A; C) = d, $)

意味着 $mat(delim: "[", A; C)$ 的所有列线性无关。实际上这些条件在现实中通常成立。稍后你将明白假设 (1.164) 和 (1.165) 对推导闭式解至关重要。

#lead2([闭式解])[考虑 $m >= d$、$p < d$，且 (1.164) 和 (1.165) 成立的情形。此时 (1.163) 的闭式解为：]

#eqn("1.166", $ x^* = "d-Components"( mat(delim: "[", 2 A^T A, C^T; C, 0)^(-1) mat(delim: "[", 2 A^T b; e) ) $)

其中 $"d-Components"(dot)$ 是取 $(dot)$ 前 $d$ 个分量的算子。注意该算子内部是一个 $(d+p)$ 维向量。

事实上，一旦给出 $x^*$ 的公式 (1.166)，证明就很直接，尽管直接推导该公式非常不平凡。这里我们采用一种简便的方式，形式化地陈述如下：

#li([1.], [证明：若存在 $(x^*, z) in RR^(d+p)$ 使得])
#eqn("1.167", $ mat(delim: "[", 2 A^T A, C^T; C, 0) mat(delim: "[", x^*; z) = mat(delim: "[", 2 A^T b; e), $)
#li([], [则 $x^*$ 必为最优解，即对满足 $C x - e = 0$ 的所有 $x$ 有 $norm(A x - b)^2 >= norm(A x^* - b)^2$。])
#li([2.], [证明由 (1.164) 和 (1.165) 可知])
#eqs("1.168", $ mat(delim: "[", 2 A^T A, C^T; C, 0) $)
#li([], [可逆。])

顺带说明：直接推导公式 (1.166) 需要确定 $x^*$ 的最优性条件（这并不容易推导），以及一些我们尚未学习的概念（例如拉格朗日函数）。拉格朗日函数将在第 II 部分介绍。因此这里省略该推导，但第 2.2 节将给出详细推导。在题 4.2 中你也有机会体会直接推导。

#lead2([备注])[在证明 (1.166) 之前，先谈谈 (1.166) 中出现的感兴趣的矩阵：]

#eqn("1.169", $ mat(delim: "[", 2 A^T A, C^T; C, 0). $)

这是一个非常著名的矩阵，称为 KKT 矩阵。为什么人们称它为 KKT？因为它是三位著名学者 Karush、Kuhn 和 Tucker 所认识到的关键矩阵。Kuhn 因是约翰·纳什的朋友而闻名——纳什因博弈论获得诺贝尔经济学奖，并且是电影《美丽心灵》主角的原型。Tucker 因是约翰·纳什的博士导师而闻名。事实上，他们是在推导一般优化问题最优性的必要条件（你或许听说过的 KKT 条件）的过程中认识到这个矩阵的。KKT 条件是非常重要的条件，构成了我们将在第 II 部分学习的强对偶的基础。因此稍后我们会进一步讨论。

顺便说一句：KKT 条件由 Kuhn 和 Tucker 在 1951 年的一篇会议论文中公布（Kuhn and Tucker, 2014）。但后来发现，同样的条件早在 1939 年就已由 Karush 在其硕士论文中推导出来（Karush, 1939）。

#lead2([证明：(1.167) $==>$ 对一切满足 $C x - e = 0$ 的 $x$，有 $norm(A x - b)^2 >= norm(A x^* - b)^2$])[如前所述，证明是直接的。考虑]

#eq([
  $ norm(A x - b)^2 = norm((A x - A x^*) + (A x^* - b))^2 $
  $ = norm(A x - A x^*)^2 + norm(A x^* - b)^2 + 2 (A x - A x^*)^T (A x^* - b) $
  $ =^((a)) norm(A x - A x^*)^2 + norm(A x^* - b)^2 >= norm(A x^* - b)^2. $
])

完成证明唯一剩下的是说明上述步骤 (a)。证明如下：

#eq([
  $ 2 (A x - A x^*)^T (A x^* - b) = 2 (x - x^*)^T A^T (A x^* - b) =^((b)) - (x - x^*)^T C^T z = - (C x - C x^*)^T z =^((c)) - (e - e)^T z = 0 $
])

其中 (b) 来自 $2 A^T A x^* - 2 A^T b = - C^T z$，这是 (1.167) 的第一个分量；(c) 来自 $C x^* = e$，这是 (1.167) 的第二个分量。

#lead2([(1.168) 的证明])[证明思路是反证法。假设]

#eqs("1.170", $ mat(delim: "[", 2 A^T A, C^T; C, 0) quad "不可逆。" $)

这里不可逆意味着 (1.170) 中矩阵的任意一列都可以表示为该矩阵其他列的线性组合。这意味着

#eqn("1.171", $ exists mat(delim: "[", overline(x); overline(z)) != 0 : quad mat(delim: "[", 2 A^T A, C^T; C, 0) mat(delim: "[", overline(x); overline(z)) = 0. $)

由此得到：

#eqn("1.172", $ 2 A^T A overline(x) + C^T overline(z) = 0. $)

从左侧将 $overline(x)^T$ 乘到两边，得到：

#eqn("1.173", $ 2 overline(x)^T A^T A overline(x) + overline(x)^T C^T overline(z) = 0. $)

由于 (1.171) 给出 $C overline(x) = 0$，因此 $overline(x)^T C^T = 0$。将其代入 (1.173)，得到 $norm(A overline(x))^2 = 0$，进而 $A overline(x) = 0$。结合 $C overline(x) = 0$，得到：

#eqn("1.174", $ mat(delim: "[", A; C) overline(x) = 0. $)

回想此前作出的假设 (1.165)，它意味着 $mat(delim: "[", A; C)$ 的所有列线性无关。因此 (1.174) 必然推出

#eqn("1.175", $ overline(x) = 0. $)

将其代入 (1.172)，得到：

#eqn("1.176", $ C^T overline(z) = 0. $)

再次回想此前的另一个假设 (1.164)，它意味着 $C$ 的所有行（即 $C^T$ 的所有列）线性无关。因此

#eqn("1.177", $ overline(z) = 0. $)

结合 (1.175)，这与 (1.171) 矛盾，从而完成了 (1.168) 的证明。

#lead2([一般 QP])[回想取如下标准形式的一般 QP：]

#eqn("1.178", $ min w^T x + x^T Q x : quad A x - b <= 0, quad C x - e = 0 $)

其中 $Q = Q^T ⪰ 0$ 是半正定矩阵。那么如何求解一般 QP？遗憾的是，一般来说没有闭式解。如 1.3 节所述，强对偶提供了算法洞见。因此稍后在第 II 部分处理强对偶时，我们将研究如何求解该问题。

#lead2([CVXPY 实现])[虽然算法将在第 II 部分讨论，但这里先研究如何使用 CVXPY 求解 QP。CVXPY 实现高度依赖标准形式 (1.178)，因此关键步骤包括：（i）构造感兴趣的矩阵和向量（即 $Q, w, A, b, C, e$）；（ii）使用针对 QP 的内置函数正确地建立问题对象。为便于说明，考虑一个简单例子：]

#eq([$ Q = mat(delim: "[", 26, 3, 10; 3, 10, 1; 10, 1, 6), quad w = mat(delim: "[", 1; 3; 2), quad A = mat(delim: "[", 1, -4, 3), quad b = 10, quad C = mat(delim: "[", 2, -1, 2), quad e = 3. $])

实现代码如下：

#code("import cvxpy as cp
import numpy as np

# optimization variable
x = cp.Variable(3)

# construct (Q,w,A,b,C,e)
Q = np.array([[26, 3, 10],
              [3, 10, 1],
              [10, 1, 6]])
w = np.array([1, 3, 2])
A = np.array([[1, -4, 3]])
b = np.array([10])
C = np.array([[2, -1, 2]])
e = np.array([3])

# objective function
cost = cp.quad_form(x, Q) + w.T @ x
obj_min = cp.Minimize(cost)

# constraints
constraints = [A @ x <= b, C @ x == e]

# set up a problem
prob = cp.Problem(obj_min, constraints)

# solve the problem
prob.solve()

# print the solution
print('status: ', prob.status)
print('optimal value: ', prob.value)
print('optimal x*: ', x.value)")

#code("status: optimal
optimal value: 10.573694029850747
optimal x*: [-0.27425373 -0.55223881  1.49813433]", lang: "text")

这里使用内置函数 `cp.quad_form(x,Q)` 计算 $x^T Q x$。`w.T @ x` 表示 $w^T x$。约束的语法也很简单。

#fig("1.30", [凸优化问题的层级结构。], fig-hierarchy(highlight: "qp"))

#lead("展望")[到目前为止，我们已经研究了凸优化的三个实例：LP、LS 和 QP。下一节将进入后续实例：二阶锥规划（SOCP）。回想图 1.30 中凸优化问题的层级结构。]
