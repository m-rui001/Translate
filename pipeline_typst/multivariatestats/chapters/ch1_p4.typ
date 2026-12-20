#import "../template.typ": *
#import "../figures.typ": *
#heading(level: 2, outlined: true, bookmarked: true)[1.7　微分算子]

令
#ceq($ X = mat(x_1; dots.v; x_p), quad partial/(partial X) = mat(partial/(partial x_1); dots.v; partial/(partial x_p)), quad partial/(partial X') = partial/(partial x_1), dots, partial/(partial x_p), $)
其中 $x_1, dots, x_p$ 是彼此不同的实标量变量，$(partial)/(partial X)$ 是偏微分算子，$(partial)/(partial X')$ 是其转置算子。则 $(partial)/(partial X) (partial)/(partial X')$ 是所有二阶偏微分算子的配置，具体为
#ceq($ (partial)/(partial X) (partial)/(partial X') = mat(
  (partial^2)/(partial x_1^2), (partial^2)/(partial x_1 partial x_2), dots.c, (partial^2)/(partial x_1 partial x_p);
  (partial^2)/(partial x_2 partial x_1), (partial^2)/(partial x_2^2), dots.c, (partial^2)/(partial x_2 partial x_p);
  dots.v, dots.v, dots.down, dots.v;
  (partial^2)/(partial x_p partial x_1), (partial^2)/(partial x_p partial x_2), dots.c, (partial^2)/(partial x_p^2)
). $)
设 $f(X)$ 是 $X$ 的实值标量函数，则此算子作用于 $f$ 定义为
#ceq($ (partial)/(partial X) f = mat((partial f)/(partial x_1); dots.v; (partial f)/(partial x_p)). $)
例如若 $f = x_1^2 + x_1 x_2 + x_2^3$，则 $(partial f)/(partial x_1) = 2 x_1 + x_2$，$(partial f)/(partial x_2) = x_1 + 3 x_2^2$，且
#ceq($ (partial f)/(partial X) = mat(2 x_1 + x_2; x_1 + 3 x_2^2). $)
设 $f = a_1 x_1 + a_2 x_2 + dots.c + a_p x_p = A X = X' A$，其中 $A = (a_1, dots, a_p)$，$X' = (x_1, dots, x_p)$，$a_1, dots, a_p$ 为实常数，$x_1, dots, x_p$ 为不同实标量变量。则 $(partial f)/(partial x_j) = a_j$，于是有如下结果：

#thm("1.7.1")[设 $A, X$ 与 $f$ 如上定义，其中 $f = a_1 x_1 + dots.c + a_p x_p$ 是 $X$ 的线性函数，则
#ceq($ (partial)/(partial X) f = A. $)]

令 $f = X' X = x_1^2 + dots.c + x_p^2$，则 $(partial f)/(partial x_j) = 2 x_j$，于是有如下结果。

#thm("1.7.2")[设 $X$ 是由实标量变量组成的 $p times 1$ 向量，使 $X' X = x_1^2 + dots.c + x_p^2$。则
#ceq($ (partial f)/(partial X) = 2 X. $)]

现在考虑一般二次型 $f = X' A X$，$A = A'$，其中 $X$ 是分量为实标量变量的 $p times 1$ 向量，$A$ 为常矩阵。则对 $j = 1, dots, p$，
#ceq($ (partial f)/(partial x_j) = (a_(j 1) x_1 + dots.c + a_(j p) x_p) + (a_(1 j) x_1 + a_(2 j) x_2 + dots.c + a_(p j) x_p). $)
因此有：

#thm("1.7.3")[设 $f = X' A X$ 为实二次型，其中 $X$ 是以不同实标量变量为分量的 $p times 1$ 实向量，$A$ 为常矩阵。则
#ceq($ (partial f)/(partial X) = cases((A + A') X & "一般" A, 2 A X & A = A'.) $)]

#heading(level: 3, outlined: true, bookmarked: true)[1.7.1　向量微分算子的若干基本应用]

设 $X$ 是以实标量元素 $x_1, dots, x_p$ 为分量的 $p times 1$ 向量，$A = (a_(i j)) = A'$ 为常矩阵。考虑优化实二次型 $u = X' A X$ 的问题。无约束时不存在最大值或最小值：若 $A = A' > O$（正定），$u$ 可趋于 $+infinity$；类似地，若 $A = A' < O$，$u$ 可趋于 $-infinity$。然而若限制在单位超球面上，或等价地要求 $X' X = 1$，则可以得到有限最大值与有限最小值。令 $u_1 = X' A X - lambda (X' X - 1)$，即给 $u$ 加上零，故 $u_1$ 与 $u$ 相同，其中 $lambda$ 是任意常数或 Lagrange 乘子。于是对 $x_1, dots, x_p$ 求 $u_1$ 的偏导并令所得表达式为零，再解出临界点，等价于解方程 $(partial u)/(partial X) = O$（零向量）。即
#ceq($ (partial u_1)/(partial X) = O => 2 A X - 2 lambda X = O => (A - lambda I) X = O. quad "(i)" $)
为使 "(i)" 对 $X$ 有非零解，系数矩阵 $A - lambda I$ 必须奇异，或其行列式为零，即 $|A - lambda I| = 0$ 且 $A X = lambda X$，或者说 $lambda$ 是 $A$ 的特征值、$X$ 是对应特征向量。但
#ceq($ A X = lambda X => X' A X = lambda X' X = lambda quad ("因" X' X = 1). quad "(ii)" $)
因此 $X' A X$ 的最大值对应于 $A$ 的最大特征值，最小值对应于 $A$ 的最小特征值。注意当 $A = A'$ 时特征值为实数。因此有如下结果：

#thm("1.7.4")[设 $u = X' A X$，$A = A'$，$X$ 是以实标量变量为元素的 $p times 1$ 向量。令 $X' X = 1$，则
#ceq($ max_(X' X = 1) [X' A X] = lambda_1 = A "的最大特征值", quad min_(X' X = 1) [X' A X] = lambda_p = A "的最小特征值". $)]

假定 $A > O$ 的主成分分析正是以这一结果为依据，这将在后面各章详细阐述。现在考虑在条件 $X' B X = 1$（$B = B'$）下优化 $u = X' A X$（$A = A'$）。取 $lambda$ 为 Lagrange 乘子，考虑 $u_1 = X' A X - lambda (X' B X - 1)$，则
#ceq($ (partial u_1)/(partial X) = O => A X = lambda B X => |A - lambda B| = 0. quad "(iii)" $)
注意由 "(iii)" 有 $X' A X = lambda X' B X = lambda$。因此 $X' A X$ 的最大值是满足 "(iii)" 的最大 $lambda$ 值，最小值是满足 "(iii)" 的最小 $lambda$ 值。注意当 $B$ 非奇异时，$|A - lambda B| = 0 => |A B^(-1) - lambda I| = 0$，即 $lambda$ 是 $A B^(-1)$ 的特征值。于是此情形也可当作特征值问题处理。因此有如下结果：

#thm("1.7.5")[设 $u = X' A X$，$A = A'$，$X$ 的元素为不同实标量变量。考虑在条件 $X' B X = 1$、$B = B'$ 下优化 $X' A X$ 的问题，其中 $A, B$ 为常矩阵。则
#ceq($ max_(X' B X = 1) [X' A X] = lambda_1 = A B^(-1) "的最大特征值" quad (|B| != 0) = |A - lambda B| = 0 "的最大根"; $)
#ceq($ min_(X' B X = 1) [X' A X] = lambda_p = A B^(-1) "的最小特征值" quad (|B| != 0) = |A - lambda B| = 0 "的最小根". $)]

现在考虑带线性约束的实二次型优化。设 $u = X' A X$，$A = A'$，$X$ 为 $p times 1$ 向量；约束为 $B' X = X' B = 1$，其中 $B' = (b_1, dots, b_p)$，$X' = (x_1, dots, x_p)$，$b_1, dots, b_p$ 为实常数，$x_1, dots, x_p$ 为不同实标量变量。取 $2 lambda$ 为 Lagrange 乘子，考虑 $u_1 = X' A X - 2 lambda (X' B - 1)$。临界点由下式给出：
#ceq($ (partial)/(partial X) u_1 = O => 2 A X - 2 lambda B = O => X = lambda A^(-1) B, quad |A| != 0 $)
#ceq($ => B' X = lambda B' A^(-1) B => lambda = 1/(B' A^(-1) B). $)
在此问题中注意，即使在限制 $B' X = 1$ 下二次型也无界，因此没有最大值；唯一临界点对应最小值。由 $A X = lambda B$ 得 $X' A X = lambda X' B = lambda$。因此最小值为 $lambda = [B' A^(-1) B]^(-1)$（假定 $A$ 非奇异）。于是有如下结果：

#thm("1.7.6")[设 $u = X' A X$，$A = A'$，$|A| != 0$，$B' X = 1$，其中 $B' = (b_1, dots, b_p)$ 为常向量，$X$ 为以不同实标量变量为分量的 $p times 1$ 向量。则在限制 $B' X = 1$ 下二次型 $u$ 的最小值为
#ceq($ min_(B' X = 1) [X' A X] = 1/(B' A^(-1) B). $)]

这类问题出现在回归分析与模型构建中。本可用线性约束消去其中一个变量，但优化仍会涉及其他所有变量，因此消去一个变量并不会带来多大简化；在此情形下使用向量微分算子是最方便的程序。

现在考虑预测分析中一般问题的数学部分，其中某些变量由另一组变量预测。此主题与典型相关分析有关。本节考虑问题的优化部分：在二次约束下优化双线性型。设 $X$ 是以实标量变量 $x_1, dots, x_p$ 为分量的 $p times 1$ 向量，$Y$ 是以实标量变量 $y_1, dots, y_q$ 为分量的 $q times 1$ 向量，$q$ 不必等于 $p$。考虑双线性型 $u = X' A Y$，其中 $A$ 为 $p times q$ 常矩形矩阵。希望在二次约束 $X' B X = 1$、$Y' C Y = 1$（$B = B'$，$C = C'$，$B, C$ 为常矩阵）下优化此双线性型。在典型相关分析中，$B$ 与 $C$ 是常值实正定矩阵。取 $lambda_1, lambda_2$ 为 Lagrange 乘子，令 $u_1 = X' A Y - lambda_1/2 (X' B X - 1) - lambda_2/2 (Y' C Y - 1)$，则
#ceq($ (partial)/(partial X) u_1 = O => A Y - lambda_1 B X = O => A Y = lambda_1 B X => X' A Y = lambda_1 X' B X = lambda_1; quad "(i)" $)
#ceq($ (partial)/(partial Y) u_1 = O => A' X - lambda_2 C Y = O => A' X = lambda_2 C Y => Y' A' X = lambda_2 Y' C Y = lambda_2. quad "(ii)" $)
由 "(i)" 与 "(ii)" 得 $lambda_1 = lambda_2 = lambda$。注意 $X' A Y$ 为 $1 times 1$，故 $X' A Y = Y' A' X$。把 $lambda$ 代入 $lambda_1, lambda_2$ 后，可把 "(i)" 与 "(ii)" 合并为单个矩阵方程：
#ceq($ mat(-lambda B, A; A', -lambda C) mat(X; Y) = O => abs(mat(-lambda B, A; A', -lambda C)) = 0. quad "(iii)" $)
利用 1.3 节关于分块矩阵的结果展开此行列式，得
#ceq($ |-lambda B| |-lambda C - A' (-lambda B)^(-1) A| = 0, quad |B| != 0 => |A' B^(-1) A - lambda^2 C| = 0. quad "(iv)" $)
于是 $nu = lambda^2$ 是方程 "(iv)" 得到的根。类似地，把 "(iii)" 中的行列式展开为
#ceq($ |-lambda C| |-lambda B - A (-lambda C)^(-1) A'| = 0 => |A C^(-1) A' - lambda^2 B| = 0, quad |C| != 0. quad "(v)" $)
因此有如下结果。

#thm("1.7.7")[设 $X$ 与 $Y$ 分别是分量为不同标量变量的 $p times 1$ 与 $q times 1$ 实向量。考虑双线性型 $X' A Y$ 与二次型 $X' B X$、$Y' C Y$，其中 $B = B'$，$C = C'$，且 $B, C$ 为非奇异常矩阵。则
#ceq($ max_(X' B X = 1, Y' C Y = 1) [X' A Y] = |lambda_1|, quad min_(X' B X = 1, Y' C Y = 1) [X' A Y] = |lambda_p| $)
其中 $lambda_1^2$ 是方程 "(iv)" 或 "(v)" 所得最大根，$lambda_p^2$ 是所得最小根。]

注意若 $p < q$，可用方程 "(v)" 解 $lambda^2$；若 $q < p$，则用方程 "(iv)" 解 $lambda^2$；两者会给出相同解。上述推导中假定 $B$ 与 $C$ 非奇异。在典型相关分析中，$B$ 与 $C$ 都是实正定矩阵，分别对应线性型 $X' B X$ 与 $Y' C Y$ 的方差，而 $X' A Y$ 对应这些线性型之间的协方差。

#note("1.7.1")[
  本小节只限于实域结果，因为后面各章所考虑的应用（如主成分分析与典型相关分析）只讨论实情形。复情形似乎没有实际应用，因此不讨论 Hermitian 型的优化。然而，定理 1.7.1—1.7.7 的平行结果可在复域中类似地得出。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[A. M. Mathai (1997): *Jacobians of Matrix Transformations and Functions of Matrix Argument*, World Scientific Publishing, New York.]
  #refitem(2)[A. M. Mathai and Hans J. Haubold (2017a): *Linear Algebra: A Course for Physicists and Engineers*, De Gruyter, Germany.]
  #refitem(3)[A. M. Mathai and Hans J. Haubold (2017b): *Probability and Statistics: A Course for Physicists and Engineers*, De Gruyter, Germany.]
]
