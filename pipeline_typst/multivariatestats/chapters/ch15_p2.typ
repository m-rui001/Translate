#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[15.4　对应分析]

若手头数据按两个属性分类，这些特征可同型（都定量或都定性）或异型；无论何种类型，都可构造双向列联表。列联表格中的条目是频数或属性各种组合出现的次数。对应分析是识别、量化、分离并绘制特征间关联以及各水平间关系的程序。在双向列联表中，我们识别、分离并绘制两个特征之间的关联，并试图识别行标签与列标签之间的关系。

#heading(level: 3, outlined: true, bookmarked: true)[15.4.1　双向列联表]

考虑如下例子。从某乡镇随机抽取 100 人，按受教育水平与自由倾向分类。频数表 15.4.1 中 $A_j$ 表示其倾向，$B_j$ 表示受教育水平，其中 $A_1 equiv$ 宽容，$A_2 equiv$ 无动于衷，$A_3 equiv$ 不宽容；$B_1 equiv$ 小学教育，$B_2 equiv$ 高中教育，$B_3 equiv$ 学士学位，$B_4 equiv$ 硕士及以上学位。

#block(width: 100%, inset: (x: 0.4em, y: 0.35em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 15.4.1　双向列联表])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.6pt)
#grid(columns: (0.7fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr), align: center, row-gutter: 0.35em,
  [↓→], [$B_1$], [$B_2$], [$B_3$], [$B_4$], [总计],
  [$A_1$], [6], [14], [16], [4], [40],
  [$A_2$], [17], [5], [8], [10], [40],
  [$A_3$], [7], [6], [6], [1], [20],
  [总计], [30], [25], [30], [15], [100],
)
]
有 6 人倾向宽容且教育水平为小学；有 1 人倾向不宽容且教育水平为硕士或更高，等等。边际和也在表中给出。例如小学教育总人数为 30，不宽容总人数为 20，等等。相应相对频数（给定频数除以总频数 100）如下：

#block(width: 100%, inset: (x: 0.4em, y: 0.35em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 15.4.2　双向列联表中的相对频数 $f_(i j)$])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.4pt)
#grid(columns: (0.7fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: center, row-gutter: 0.35em,
  [↓→], [$B_1$], [$B_2$], [$B_3$], [$B_4$], [总计],
  [$A_1$], [$0.06 (f_(11))$], [$0.14 (f_(12))$], [$0.16 (f_(13))$], [$0.04 (f_(14))$], [$0.40 (f_(1 dot.c))$],
  [$A_2$], [$0.17 (f_(21))$], [$0.05 (f_(22))$], [$0.08 (f_(23))$], [$0.10 (f_(24))$], [$0.40 (f_(2 dot.c))$],
  [$A_3$], [$0.07 (f_(31))$], [$0.06 (f_(32))$], [$0.06 (f_(33))$], [$0.01 (f_(34))$], [$0.20 (f_(3 dot.c))$],
  [总计], [$0.30 (f_(dot.c 1))$], [$0.25 (f_(dot.c 2))$], [$0.30 (f_(dot.c 3))$], [$0.15 (f_(dot.c 4))$], [$1.00 (f_(dot.c dot.c))$],
)
]
相对频数在括号中用 $f_(i j)$ 表示，对下标求和用点表示，即 $f_(i dot.c) = sum_j f_(i j)$，$f_(dot.c j) = sum_i f_(i j)$，$f_(dot.c dot.c) = sum_i sum_j f_(i j)$。注意 $f_(dot.c dot.c) = 1$。一般记号下，双向列联表及相应相对频数如下：列联表为 $n_(i j)$，行和 $n_(i dot.c)$，列和 $n_(dot.c j)$，总计 $n$；相对频数表为 $f_(i j) = n_(i j)/n$，行和 $f_(i dot.c)$，列和 $f_(dot.c j)$，总计 $f_(dot.c dot.c) = 1$。令观测落入第 $(i, j)$ 格的真实概率为 $p_(i j)$，真实概率表元素为 $p_(i j)$，行和 $p_(i dot.c)$，列和 $p_(dot.c j)$，总计 $p_(dot.c dot.c) = 1$。这些是多项概率；此情形 $n_(i j)$ 成为多项变量。$p_(i j)$ 的估计（记作 $hat(p)_(i j)$）为 $hat(p)_(i j) = f_(i j)$，即相应相对频数。真实概率表的边际和可解释为：$p_(1 dot.c)$ 为在第一行找到项目的概率或事件具有属性 $A_1$ 的概率；$p_(dot.c j)$ 为事件具有特征 $B_j$ 的概率，等等。因此
#ceq($ hat(p)_(i j) = f_(i j) = n_(i j)/n, quad hat(p)_(i dot.c) = n_(i dot.c)/n, quad hat(p)_(dot.c j) = n_(dot.c j)/n, quad i = 1, dots, r, j = 1, dots, s. $)
若把 $A_i$ 与 $B_j$ 分别解释为观测属于第 $i$ 行或出现特征 $A_i$ 的事件，以及观测属于第 $j$ 列或出现属性 $B_j$ 的事件，并令 $p_(i dot.c) = P(A_i)$、$p_(dot.c j) = P(B_j)$，则 $p_(i j) = P(A_i inter B_j)$，其中 $P(A_i)$ 为事件 $A_i$ 的概率，$P(B_j)$ 为事件 $B_j$ 的概率，$(A_i inter B_j)$ 为事件 $A_i$ 与 $B_j$ 的交或联合出现。若 $A_i$ 与 $B_j$ 独立，$P(A_i inter B_j) = P(A_i) P(B_j)$ 或 $p_(i j) = p_(i dot.c) p_(dot.c j)$，即边际概率或概率表中边际总计之积。即对所有 $i, j$，
#eqn("15.4.1", $ P(A_i inter B_j) = P(A_i) P(B_j) => p_(i j) = p_(i dot.c) p_(dot.c j), quad hat(p)_(i j) = (n_(i dot.c)/n)(n_(dot.c j)/n) = (n_(i dot.c) n_(dot.c j))/n^2. $)
在多项分布中，第 $(i, j)$ 格的期望频数为 $n p_(i j)$，其中 $n$ 为总频数。则期望频数（记作 $EE[dot]$）、期望频数的极大似然估计（MLE，记作 $hat(E)[dot]$）以及在事件 $A_i$ 与 $B_j$ 独立假设 $H_o$ 下期望频数的 MLE 如下：
#eqn("15.4.2", $ EE[n_(i j)] = n p_(i j), quad hat(E)[n_(i j)] = n hat(p)_(i j) = n (n_(i j)/n) = n_(i j), quad n hat(p)_(i j) | H_o = n hat(p)_(i dot.c) hat(p)_(dot.c j) = n (n_(i dot.c)/n)(n_(dot.c j)/n) = (n_(i dot.c) n_(dot.c j))/n. $)
参照数值例子与表 15.4.1 第一行，$H_o$ 下估计的期望频数为 $E[n_(11) | H_o] = n_(1 dot.c) n_(dot.c 1)/n = 40 times 30/100 = 12$，$E[n_(12) | H_o] = 40 times 25/100 = 10$，$E[n_(13) | H_o] = 40 times 30/100 = 12$，$E[n_(14) | H_o] = 40 times 15/100 = 6$。全部估计期望频数在表 15.4.5 中括注在观测频数旁：

#block(width: 100%, inset: (x: 0.4em, y: 0.35em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 15.4.5　双向列联表（括号内为期望频数）])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.4pt)
#grid(columns: (0.7fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: center, row-gutter: 0.35em,
  [↓→], [$B_1$], [$B_2$], [$B_3$], [$B_4$], [总计],
  [$A_1$], [$6 (12)$], [$14 (10)$], [$16 (12)$], [$4 (6)$], [$40 (40)$],
  [$A_2$], [$17 (12)$], [$5 (10)$], [$8 (12)$], [$10 (6)$], [$40 (40)$],
  [$A_3$], [$7 (6)$], [$6 (5)$], [$6 (6)$], [$1 (3)$], [$20 (20)$],
  [总计], [$30 (30)$], [$25 (25)$], [$30 (30)$], [$15 (15)$], [$100 (100)$],
)
]

#heading(level: 3, outlined: true, bookmarked: true)[15.4.2　若干一般计算]

令 $J_r$ 与 $J_s$ 分别为 $r times 1$ 与 $s times 1$ 全 1 向量，$P$ 为真实概率矩阵，即
#eqn("15.4.3", $ J_r = mat(1; 1; dots.v; 1), quad J_s = mat(1; 1; dots.v; 1), quad P = mat(p_(11), p_(12), dots.c, p_(1 s); p_(21), p_(22), dots.c, p_(2 s); dots.v, dots.v, dots.v, dots.v; p_(r 1), p_(r 2), dots.c, p_(r s)). $)
令边际总计记作 $R$ 与 $C'$，有
#eqn("15.4.4", $ R = P J_s = mat(p_(1 dot.c); p_(2 dot.c); dots.v; p_(r dot.c)), quad J'_r P = [p_(dot.c 1), p_(dot.c 2), dots.c, p_(dot.c s)] = C', quad J'_r R = 1 = C' J_s. $)
参照最初数值例子，有
#ceq($ hat(R) = mat(hat(p)_(1 dot.c); hat(p)_(2 dot.c); dots.v; hat(p)_(r dot.c)) = mat(n_(1 dot.c)/n; n_(2 dot.c)/n; dots.v; n_(r dot.c)/n) = mat(40/100; 40/100; 20/100) = mat(0.4; 0.4; 0.2), $)
#ceq($ hat(C)' = [hat(p)_(dot.c 1), hat(p)_(dot.c 2), dots.c, hat(p)_(dot.c s)] = [30/100, 25/100, 30/100, 15/100] = [0.30, 0.25, 0.30, 0.15]. $)
把带边界的矩阵 $P$ 写作
#eqn("15.4.5", $ mat(p_(11), p_(12), dots.c, p_(1 s), p_(1 dot.c); p_(21), p_(22), dots.c, p_(2 s), p_(2 dot.c); dots.v, dots.v, dots.v, dots.v, dots.v; p_(r 1), p_(r 2), dots.c, p_(r s), p_(r dot.c); p_(dot.c 1), p_(dot.c 2), dots.c, p_(dot.c s), 1) = mat(P, R; C', 1), $)
在数值例子中这些量为
#ceq($ mat(hat(P), hat(R); hat(C)', 1) = mat(0.06, 0.14, 0.16, 0.04, 0.40; 0.17, 0.05, 0.08, 0.10, 0.40; 0.07, 0.06, 0.06, 0.01, 0.20; 0.30, 0.25, 0.30, 0.15, 1.00). $)
令 $D_r$ 与 $D_c$ 分别为对应于行、列边际概率的对角矩阵：
#eqn("15.4.6", $ D_r = "diag"(p_(1 dot.c), p_(2 dot.c), dots.c, p_(r dot.c)), quad D_c = "diag"(p_(dot.c 1), p_(dot.c 2), dots.c, p_(dot.c s)). $)
在数值例子中 $hat(D)_r = "diag"(0.4, 0.4, 0.2)$，$hat(D)_c = "diag"(0.30, 0.25, 0.30, 0.15)$。现在考虑 $D_r^(-1) P$ 与 $P D_c^(-1)$：
#eqn("15.4.7", $ D_r^(-1) P = mat(p_(11)/p_(1 dot.c), p_(12)/p_(1 dot.c), dots.c, p_(1 s)/p_(1 dot.c); p_(21)/p_(2 dot.c), p_(22)/p_(2 dot.c), dots.c, p_(2 s)/p_(2 dot.c); dots.v, dots.v, dots.v, dots.v; p_(r 1)/p_(r dot.c), p_(r 2)/p_(r dot.c), dots.c, p_(r s)/p_(r dot.c)) equiv mat(R'_1; R'_2; dots.v; R'_r), quad R_j = mat(p_(j 1)/p_(j dot.c); p_(j 2)/p_(j dot.c); dots.v; p_(j s)/p_(j dot.c)), $)
#eqn("15.4.8", $ P D_c^(-1) = mat(p_(11)/p_(dot.c 1), p_(12)/p_(dot.c 2), dots.c, p_(1 s)/p_(dot.c s); p_(21)/p_(dot.c 1), p_(22)/p_(dot.c 2), dots.c, p_(2 s)/p_(dot.c s); dots.v, dots.v, dots.v, dots.v; p_(r 1)/p_(dot.c 1), p_(r 2)/p_(dot.c 2), dots.c, p_(r s)/p_(dot.c s)) equiv [C_1, dots, C_s], quad C_j = mat(p_(1 j)/p_(dot.c j); p_(2 j)/p_(dot.c j); dots.v; p_(r j)/p_(dot.c j)). $)
在数值例子中，
#ceq($ hat(D)_r^(-1) hat(P) = mat(6/40, 14/40, 16/40, 4/40; 17/40, 5/40, 8/40, 10/40; 7/20, 6/20, 6/20, 1/20), quad hat(D)_r^(-1) hat(P) J_s = mat(1; 1; 1), $)
#ceq($ hat(P) hat(D)_c^(-1) = mat(6/30, 14/25, 16/30, 4/15; 17/30, 5/25, 8/30, 10/15; 7/30, 6/25, 6/30, 1/15), quad J'_r hat(P) hat(D)_c^(-1) = [1, 1, 1, 1]. $)
用向量/矩阵记号计算检验统计量需要 (15.4.7) 与 (15.4.8)。

#heading(level: 2, outlined: true, bookmarked: true)[15.5　Pearson $chi^2$ 统计量的各种表示]

Pearson $chi^2$ 统计量用于检验两个分类特征间无关联的假设或假设 $H_o: p_(i j) = p_(i dot.c) p_(dot.c j)$。$chi^2$ 统计量如下：
#eqn("15.5.1", $ chi^2 = sum_(i j) (("观测频数" - "期望频数")^2)/"期望频数" = sum_(i j) ((n_(i j) - (n_(i dot.c) n_(dot.c j))/n)^2)/((n_(i dot.c) n_(dot.c j))/n) $)
#eqn("15.5.2", $ = sum_(i j) n ((n_(i j)/n - (n_(i dot.c)/n)(n_(dot.c j)/n))^2)/((n_(i dot.c)/n)(n_(dot.c j)/n)) = n sum_(i j) ((hat(p)_(i j) - hat(p)_(i dot.c) hat(p)_(dot.c j))^2)/(hat(p)_(i dot.c) hat(p)_(dot.c j)) $)
#eqn("15.5.3", $ = sum_(i=1)^r n hat(p)_(i dot.c) sum_(j=1)^s ((hat(p)_(i j)/hat(p)_(i dot.c) - hat(p)_(dot.c j))^2)/(hat(p)_(dot.c j)) $)
#eqn("15.5.4", $ = sum_(j=1)^s n hat(p)_(dot.c j) sum_(i=1)^r ((hat(p)_(i j)/hat(p)_(dot.c j) - hat(p)_(i dot.c))^2)/(hat(p)_(i dot.c)). $)
为简化记号，省略 $R_i, C_j, R, C, D_c, D_r$ 估计上的帽子。则 $chi^2$ 可表为如下二次型：
#eqn("15.5.5", $ chi^2 = sum_(i=1)^r n p_(i dot.c) (R_i - C)' D_c^(-1) (R_i - C) $)
#eqn("15.5.6", $ = sum_(j=1)^s n p_(dot.c j) (C_j - R)' D_r^(-1) (C_j - R). $)
(15.5.5) 与 (15.5.6) 的形式便于把理论推广到多向分类。众所周知，在 $H_o$ 下 Pearson $chi^2$ 统计量当 $n -> infinity$ 时渐近分布为自由度 $(r - 1)(s - 1)$ 的卡方随机变量。也可把 (15.5.4) 表为观测频数与期望频数之间的广义距离，即涉及 $n_(i j)$ 的多项分布真实协方差矩阵之逆的二次型。应用多元中心极限定理，可建立当 $n -> infinity$ 时 Pearson $chi^2$ 统计量具有自由度 $(r - 1)(s - 1)$ 的 $chi^2$ 分布。关于 Pearson $chi^2$ 拟合优度统计量作为广义距离与二次型的表示及其渐近分布的证明，读者可参阅 Mathai 与 Haubold (2017)；文献中还有其他推导。

(15.5.5) 与 (15.5.6) 所指定二次型也可解释为分别比较 (15.5.5) 中向量 $R_i$ 与 $C$ 之间以及 (15.5.6) 中向量 $C_j$ 与 $R$ 之间的广义距离。它们也等价于检验假设 $H_o: p_(i j) = p_(i dot.c) p_(dot.c j)$。还可用轮廓分析解释：检验对应于加权行轮廓相似的假设；类似，用 (15.5.6) 对应检验双向列联表中列轮廓相似的假设。现在考察项
#ceq($ P - R C' = mat(p_(11), p_(12), dots.c, p_(1 s); p_(21), p_(22), dots.c, p_(2 s); dots.v, dots.v, dots.v, dots.v; p_(r 1), p_(r 2), dots.c, p_(r s)) - mat(p_(1 dot.c); p_(2 dot.c); dots.v; p_(r dot.c)) [p_(dot.c 1), p_(dot.c 2), dots.c, p_(dot.c s)] = (p_(i j) - p_(i dot.c) p_(dot.c j)). $)
在数值例子中，$hat(P) - hat(R) hat(C)' = (hat(p)_(i j) - hat(p)_(i dot.c) hat(p)_(dot.c j))$，也可写成 $1/n (n_(i j) - n_(i dot.c) n_(dot.c j)/n)$。

#heading(level: 3, outlined: true, bookmarked: true)[15.5.1　检验双向列联表中无关联的假设]

Pearson $chi^2$ 统计量的观测值由表 15.4.5 计算为
#ceq($ chi^2 &= [((-6)^2)/12 + ((4)^2)/10 + ((4)^2)/12 + ((-2)^2)/6] + [((5)^2)/12 + ((-5)^2)/10 + ((-4)^2)/12 + ((4)^2)/6] \
    &quad + [((1)^2)/6 + ((1)^2)/5 + ((0)^2)/6 + ((-2)^2)/3] \
    &= 16.88. $)
给定数据，(r - 1)(s - 1) = 2 times 3 = 6，表列临界值在 5% 显著性水平为 $chi_(6, 0.05)^2 = 12.59$。由于 $12.59 < 16.88$，按数据提供的证据拒绝分类属性间无关联的假设。此 $chi^2$ 近似可能可疑，因为有一个期望格频数小于 5；为恰当应用近似，格频数应至少为 5。

#heading(level: 2, outlined: true, bookmarked: true)[15.6　行轮廓与列轮廓的图]

$(P - R C') D_c^(-1)$ 表示把 $(P - R C')$ 的各列分别乘以 $1/p_(dot.c 1), dots, 1/p_(dot.c s)$。则 $(P - R C') D_c^(-1) (P - R C')'$ 是由 $p_(i j) - p_(i dot.c) p_(dot.c j)$ 的所有平方与交叉乘积项构成的矩阵，$s$ 列分别以 $1/p_(dot.c j)$ 加权；若左乘 $D_r^(-1)$，则各行分别以 $1/p_(1 dot.c), dots, 1/p_(r dot.c)$ 加权。看对角元可知，Pearson $chi^2$ 统计量正是
#eqn("15.6.1", $ chi^2 = n "tr"[D_r^(-1) (P - R C') D_c^(-1) (P - R C')'] $)
#eqn("15.6.2", $ = n sum_(i j) ((p_(i j) - p_(i dot.c) p_(dot.c j))^2)/(p_(i dot.c) p_(dot.c j)) = n (lambda_1^2 + dots.c + lambda_k^2), $)
其中 $lambda_1^2, dots, lambda_k^2$ 为矩阵 $D_r^(-1) (P - R C') D_c^(-1) (P - R C')'$ 或对称形式 $D_r^(-1/2) (P - R C') D_c^(-1) (P - R C')' D_r^(-1/2)$ 的非零特征值，$k$ 为 $P - R C'$ 的秩。数值例子中，令 $Y = (y_(i j))$，$y_(i j) = (p_(i j) - p_(i dot.c) p_(dot.c j))/sqrt(p_(i dot.c) p_(dot.c j))$，观测值可由
#ceq($ ((n_(i j) - (n_(i dot.c) n_(dot.c j))/n))/(n_(i dot.c) n_(dot.c j)/n) = (n_(i j) - n_(i dot.c) n_(dot.c j)/n)/sqrt(n_(i dot.c) n_(dot.c j)/n) $)
得到。由 $hat(P) - hat(R) hat(C)'$ 表示，已得矩阵 $(n_(i j) - n_(i dot.c) n_(dot.c j)/n)/sqrt(n_(i dot.c) n_(dot.c j)/n)$，从而
#eqn("15.6.4", $ n Y Y' = mat(5, -43/6, sqrt(2); -43/6, -17 sqrt(2); sqrt(2), -17 sqrt(2), dots.c) $)
（原书给出具体数值；其对角元之和给出 $chi^2$）。(15.6.1) 表示的优点是
#eqn("15.6.5", $ "tr"[D_r^(-1/2) (P - R C') D_c^(-1) (P - R C')' D_r^(-1/2)] &= "tr"[Y Y'], quad Y \
    &= D_r^(-1/2) (P - R C') D_c^(-1/2) \
    &= (y_(i j)), quad sum_(i j) n hat(y)_(i j)^2 \
    &= chi^2 \
    &= n "tr"(hat(Y) hat(Y)'). $)
注意 $Y$ 为 $r times s$，$Y$ 的秩等于 $P - R C'$ 的秩 $k$（见 (15.6.3)）。因此 $r times r$ 矩阵 $Y Y'$ 与 $s times s$ 矩阵 $Y' Y$ 都有 $k$ 个非零特征值 $lambda_1^2, dots, lambda_k^2$。由于 $"tr"(Y Y') = lambda_1^2 + dots.c + lambda_k^2$，把 $p_(i j), p_(i dot.c), p_(dot.c j)$ 等的估计代入，可把 Pearson $chi^2$ 表为
#eqn("15.6.6", $ chi^2/n = "tr"(Y Y') = lambda_1^2 + dots.c + lambda_k^2 = sum_(i=1)^k hat(p)_(i dot.c) (hat(R)_i - hat(C))' hat(D)_c^(-1) (hat(R)_i - hat(C)) $)
#eqn("15.6.7", $ = sum_(j=1)^s hat(p)_(dot.c j) (hat(C)_j - hat(R))' hat(D)_r^(-1) (hat(C)_j - hat(R)). $)
(15.6.6)、(15.6.7) 及 $lambda_j^2$ 之和称为双向列联表的总惯量。还可定义两行间平方距离
#eqn("15.6.8", $ d_(i j)^2 ("r") = (R_i - R_j)' D_c^(-1) (R_i - R_j) $)
与两列间平方距离
#eqn("15.6.9", $ d_(i j)^2 ("c") = (C_i - C_j)' D_r^(-1) (C_i - C_j). $)
当 (15.6.8) 所指定距离很小时，必要时可合并第 $i$ 与第 $j$ 行。有时格频数较小，为使 Pearson $chi^2$ 的 $chi^2$ 近似更准确，可能希望把小频数与其他格频数合并；此时可依靠 (15.6.8) 与 (15.6.9) 判断是否宜合并行与列。

为方便令 $r <= s$。令 $U_1, dots, U_r$ 为 $Y Y'$ 的 $r times 1$ 归一化特征向量，$r times k$ 矩阵 $U = [U_1, U_2, dots, U_k]$，$k <= r$。令 $V_1, dots, V_s$ 为 $Y' Y$ 的归一化特征向量，$r times k$ 矩阵 $V = [V_1, dots, V_k]$，$k <= s$。考虑奇异值分解
#eqn("15.6.10", $ Y = D_r^(-1/2) (P - R C') D_c^(-1/2) = U Lambda V', $)
其中 $U U' = I_k = V' V$，$Lambda = "diag"(lambda_1, dots, lambda_k)$。则可写
#eqn("15.6.11", $ P - R C' = D_r^(1/2) U Lambda V' D_c^(1/2) = W Lambda Z', $)
其中 $W = D_r^(1/2) U$，$Z = D_c^(1/2) V$。令 $W = [W_1, W_2, dots, W_k]$ 的列为 $W_j$（$j = 1, dots, k$），$Z = [Z_1, Z_2, dots, Z_k]$ 的列为 $Z_j$，则可写
#eqn("15.6.12", $ P - R C' = sum_(j=1)^k lambda_j W_j Z'_j, $)
其中 $W' D_r^(-1) W = U' U = I_k = V' V = Z' D_c^(-1) Z$。注意 $P - R C'$ 是假设 $H_o: p_(i j) = p_(i dot.c) p_(dot.c j)$ 下的偏差矩阵，即 $P - R C' = (p_(i j) - p_(i dot.c) p_(dot.c j))$，而 $Y = (y_(i j)) = D_r^(-1/2) (P - R C') D_c^(-1/2)$ 元素为 $(p_(i j) - p_(i dot.c) p_(dot.c j))/sqrt(p_(i dot.c) p_(dot.c j))$。因此程序如下：若 $r <= s$，计算 $r times r$ 矩阵 $Y Y'$ 的 $r$ 个特征值；若 $Y$ 满秩 $r$，则 $Y Y' > O$，否则 $Y Y'$ 半正定。令 $Y Y'$ 的非零特征值为 $lambda_1^2, dots, lambda_k^2$（$k$ 为 $Y Y'$ 非零特征值数），它们也是 $Y' Y$ 的非零特征值。由 $Y Y'$ 计算归一化特征向量，对应于非零特征值的记作 $U = [U_1, dots, U_k]$；由 $Y' Y$ 得到对应相同非零特征值的归一化特征向量，记作 $V = [V_1, dots, V_k]$。则
#eqn("15.6.13", $ Y = U Lambda V', quad Lambda = "diag"(lambda_1, dots, lambda_k), quad Y Y' = U Lambda^2 U', quad Y' Y = V Lambda^2 V'. $)

#exmp("15.6.1")[构造如下矩阵 $Q$ 的奇异值分解：
#ceq($ Q = mat(-1, 1, -1, 0; 1, 1, 0, 2). $)]

#sol[计算 $Q Q'$ 与 $Q' Q$ 及 $Q Q'$ 的特征值。由于
#ceq($ Q Q' = mat(-1, 1, -1, 0; 1, 1, 0, 2) mat(-1, 1; 1, 1; -1, 0; 0, 2) = mat(3, 0; 0, 6), $)
$Q Q'$ 的特征值为 $lambda_1 = 3$，$lambda_2 = 6$。确定 $Q Q'$ 的归一化特征向量：对 $lambda = 3, 6$ 考虑方程 $[Q Q' - lambda I] X = O$，令 $X' = [x_1, x_2]$，$O' = [0, 0]$。对 $lambda = 3$ 得 $x_2 = 0$；对 $lambda = 6$ 得 $x_1 = 0$。故归一化解为 $U_1 = mat(1; 0)$，$U_2 = mat(0; 1)$，$U = I_2$。注意 $-U_1$、$-U_2$ 或同时取负也满足条件，可任取。再考虑 $(Q' Q - lambda I) X = O$，$lambda = 3, 6$。对 $lambda = 3$，系数矩阵经初等变换化简为
#ceq($ Q' Q - 3 I = mat(-1, 0, 1, 2; 0, -1, -1, 2; 1, -1, -2, 0; 2, 2, 0, 1) -> mat(-1, 0, 1, 2; 0, -1, -1, 2; 0, 0, 0, 0; 0, 0, 0, 9). $)
注意 $x_4 = 0$，故 $-x_1 + x_3 = 0$，$-x_2 - x_3 = 0$。对应于 $lambda = 3$ 的一个特征向量及其归一化形式为
#ceq($ mat(1; -1; 1; 0) => V_1 = 1/sqrt(3) mat(1; -1; 1; 0). $)
对 $lambda = 6$，$(Q' Q - 6 I) X = O$ 的系数矩阵及其初等变换化简为
#ceq($ mat(-4, 0, 1, 2; 0, -4, -1, 2; 1, -1, -5, 0; 2, 2, 0, -2) -> mat(1, -1, -5, 0; 0, -4, -1, 2; 0, 0, -21, 0; 0, 0, 9, 0), $)
这表明 $x_3 = 0$，故 $x_1 - x_2 = 0$，$-4 x_2 + 2 x_4 = 0$。因此一个特征向量及其归一化形式为
#ceq($ mat(1; 1; 0; 2) => V_2 = 1/sqrt(6) mat(1; 1; 0; 2). $)
故 $V = [V_1, V_2]$，$Lambda = "diag"(sqrt(3), sqrt(6))$，$Q = U Lambda V'$（验证时需取 $-V_1$ 以使符号一致，因为 $U Lambda V'$ 与 $Q$ 相差第一列符号；这只需适当选取特征向量的符号即可）。计算完成。]

现在继续行、列轮廓图。在数值例子中，$n Y Y'$ 的特征值为 $lambda_1 = 15.1369$，$lambda_2 = 1.7471$，$lambda_3 = 0$，对应归一化特征向量 $U_1, U_2, U_3$ 构成 $U$：
#ceq($ U = mat(4.28, -4.99, 1; -0.49, -0.22, 1; 1.41, 1.41, 1), quad Lambda = "diag"(sqrt(15.1369), sqrt(1.7471), 0). $)
对 $n Y' Y$，相应非零特征值的归一化特征向量为 $V_1, V_2$，$V = [V_1, V_2]$ 给出 $4 times 2$ 矩阵。因 $lambda_3 = 0$，$k = 2$，可取 $r times k = 3 times 2$ 矩阵 $G = (g_(i j)) = D_r^(-1/2) U Lambda$ 表示行偏差轮廓，$s times k = 4 times 2$ 矩阵 $H = (h_(i j)) = D_c^(-1/2) V Lambda$ 表示列偏差轮廓。对数值例子，
#ceq($ D_r = "diag"(0.4, 0.4, 0.2) => D_r^(-1/2) = "diag"(1/0.63, 1/0.63, 1/0.45), $)
#ceq($ D_c = "diag"(0.30, 0.25, 0.30, 0.15) => D_c^(-1/2) = "diag"(1/0.55, 1/0.50, 1/0.55, 1/0.39), quad Lambda = "diag"(3.89, 1.32, 0). $)
只取 $U, V$ 前两列。令 $U_((1))$ 与 $V_((1))$ 分别表示 $U, V$ 前两列，则 $D_r^(-1/2) U_((1)) Lambda$ 相当于前两列分别乘 3.89 与 1.32，第一、二行乘 $1/0.63$，第三行乘 $1/0.45$。于是
#ceq($ U_((1)) = mat(4.28, -4.99; -0.49, -0.22; 1, 1), quad D_r^(-1/2) U_((1)) Lambda = mat(26.42, -1.03; -30.81, -0.46; 6.17, 2.09) equiv G_2. $)
故行轮廓作图点为 $(26.42, -1.03)$、$(-30.81, -0.46)$、$(6.17, 2.09)$；这些点相距很远，不应合并任意两行。列轮廓点由 $D_c^(-1/2) V_((1)) Lambda$ 给出（前两列乘 3.89,1.32，各行乘 $1/0.55, 1/0.50, 1/0.55, 1/0.39$），得
#ceq($ D_c^(-1/2) V_((1)) Lambda = mat(7.78, -2.02; -8.25, -0.42; -5.87, -0.67; 9.97, 3.38) equiv H_2. $)
行轮廓点与列轮廓点见图 15.6.1，其中点旁 $r$ 表示行点，$c$ 表示列点：$i r$ 为第 $i$ 行点，$j c$ 为第 $j$ 列点。由图可见行点相距较远，而第二、三列点较接近；必要时可合并第二、三列。

#fig15_6_1()

#heading(level: 2, outlined: true, bookmarked: true)[15.7　多向列联表中的对应分析]

当数据按多个变量分类、每个变量有若干类别时，所得频数表称为多向分类。多向分类的对应分析包括把多向分类数据转换为双向分类框架，然后采用 15.5 与 15.6 节发展的技术。第一步是构造指示矩阵 $C$（不同于 (15.4.4) 的 $C$）。为说明步骤，先给例子。假设从社区随机选 10 人，按三个变量分类：变量 1 为性别（类别男、女）；变量 2 为体重（三类别：体重不足、正常、超重）；变量 3 为教育（四个水平：1、2、3、4）。因此有三个变量、9 个类别。实际数据见表 15.7.1。

#block(width: 100%, inset: (x: 0.4em, y: 0.35em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 15.7.1　按三个变量分类的十个人])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.4pt)
#grid(columns: (0.6fr, 0.8fr, 0.9fr, 0.9fr), align: center, row-gutter: 0.35em,
  [序号], [Gender], [Weight], [Educational level],
  [1], [Female], [Overweight], [Level 2],
  [2], [Female], [Normal], [Level 4],
  [3], [Male], [Underweight], [Level 1],
  [4], [Female], [Normal], [Level 3],
  [5], [Male], [Overweight], [Level 1],
  [6], [Male], [Normal], [Level 2],
  [7], [Female], [Overweight], [Level 3],
  [8], [Female], [Underweight], [Level 4],
  [9], [Male], [Normal], [Level 3],
  [10], [Female], [Overweight], [Level 1],
)
]
若项目存在，在表 15.7.2 对应位置写 1，不存在写 0，其中 $M equiv$ 男，$F equiv$ 女，$U equiv$ 体重不足，$N equiv$ 正常，$O equiv$ 超重，$L_1 equiv$ 水平 1，$L_2 equiv$ 水平 2，$L_3 equiv$ 水平 3，$L_4 equiv$ 水平 4。每行对应一个人，其行和恒等于变量数 3。指示矩阵 $C$ 为 $10 times 9$ 的 0-1 矩阵，其第 $i$ 行由表 15.7.2 第 $i$ 行给出。现把数据转换为双向分类，即把 $C$ 转换为 Burt 矩阵 $B = C' C$。此例
#ceq($ B = C' C = mat(4, 0, 1, 2, 1, 2, 1, 1, 0; 0, 6, 1, 2, 3, 1, 1, 2, 2; 1, 1, 2, 0, 0, 1, 0, 0, 1; 2, 2, 0, 4, 0, 0, 1, 2, 1; 1, 3, 0, 0, 4, 2, 1, 1, 0; 2, 1, 1, 0, 2, 3, 0, 0, 0; 1, 1, 0, 1, 1, 0, 2, 0, 0; 1, 2, 0, 2, 1, 0, 0, 3, 0; 0, 2, 1, 1, 0, 0, 0, 0, 2). $)
注意 $C' C$ 的对角块对应性别、体重、教育水平，即性别对性别、体重对体重、教育水平对教育水平。这些块为按相应类别计数的对角矩阵。各种双向列联表，即性别对体重、性别对教育水平、体重对教育水平，被合并成一个类别对类别的双向表。由 $C' C$ 得到的观测 Pearson $chi^2$ 统计量（按原书计算）为 79.85；自由度 $8 times 8 = 64$，5% 水平下表值 $chi_(64, 0.05)^2 approx 84 > 79.85$，故不拒绝 $C' C$ 中无关联的假设。注意因期望频数小，此 $chi^2$ 近似不可靠。Burt 矩阵 $C' C$ 中最相关的部分是非对角频数块：前两行的两个非对角块表示性别对体重与性别对教育水平的双向列联表；第三至五行中的非对角块表示体重对教育水平的列联表。这些表分别记作 $A_1, A_2, A_3$。相应无关联假设下的期望频数矩阵为 $E(A_i)$。原书给出 $A_1$ 的 $chi^2 = 0.63 < chi_(2, 0.05)^2 = 5.99$，$A_2$ 的 $chi^2 = 2.36 < chi_(3, 0.05)^2 = 7.81$，$A_3$ 的 $chi^2 = 5.42 < chi_(6, 0.05)^2 = 12.59$；若 Pearson 统计量适用，则各列联表均不拒绝假设。但由于期望频数相当小，$chi^2$ 近似在所有这些情形中都不合适，不能基于 Pearson 统计量作决策。

$C$ 的列分别对应“男”的计数、“女”、“体重不足”、“正常”、“超重”、“水平 1”、“水平 2”、“水平 3”、“水平 4”。因此列表示各特征或各变量及其类别。若把一列作为一个点画在二维空间中，观察点即可判断哪些点接近。若“超重”列点接近“男”列点，则“超重”与“男”之间可能存在关联。故目标是把 $C$ 或 $C' C$ 的每一列画为二维点。为此可用 15.5、15.6 节的作图技术。考虑 $C = U Lambda V'$（$U' U = I_k$，$V' V = I_k$）。若 $C$ 为 $r times s$，$s < r$，则 $U$ 为 $r times k$，$V$ 为 $s times k$，$k$ 为 $C C'$ 与 $C' C$ 的非零特征值数，$Lambda = "diag"(lambda_1, dots, lambda_k)$，$lambda_j^2$ 为 $C C'$ 与 $C' C$ 的非零特征值。数值例子中 $r = 10$，$s = 9$；考虑 $C' C$ 的特征值，因其阶较小。令 $C' C$ 的非零特征值为 $lambda_1^2 >= dots.c >= lambda_k^2$，对应归一化特征向量构成 $V$。用相同非零特征值由 $C C'$ 计算归一化特征向量构成 $U$。由于 $C$ 与 $C' C$ 的列表示各变量及其子类，只有列对我们的几何表示有用，即只有 $V$ 与作点图相关。考虑 $H = V Lambda$。由 $C = U Lambda V' => C' = V Lambda U' = H U'$，$C'$ 的行表示各变量及其类别。令 $h_1, dots, h_s$ 为 $H$ 的行，则 $h_1 U' = "男"$ 行，$h_2 U' = "女"$ 行，…，$h_s U' = "水平 4"$ 行。这表明行 $h_1, dots, h_s$ 表示各变量及其类别。由于前两个特征值最大，$V_1, V_2$ 为相应特征向量，可认为关于各变量及其类别的大部分信息包含在 $h_1, dots, h_s$ 的前两个元素中，或包含在由 $lambda_1, lambda_2$ 加权的前两列中。故取 $H$ 前两列，记作 $H_((2))$，并画点 $(h_(11), h_(12)), dots, (h_(s 1), h_(s 2))$；这 $s$ 个点对应 $C$ 的 $s$ 列或 $C'$ 的 $s$ 行。

在数值例子中，特征值为 $lambda_1^2 = 11.66$，$lambda_2^2 = 5.57$，$lambda_3^2 = 5.28$，$lambda_4^2 = 3.47$，$lambda_5^2 = 2.34$，$lambda_6^2 = 1.14$，$lambda_7^2 = 0.54$，$lambda_8^2 = lambda_9^2 = 0$，故 $k = 7$，非零特征值 $lambda_1 = 3.41$，$lambda_2 = 2.36$，$lambda_3 = 2.30$，$lambda_4 = 1.86$，$lambda_5 = 1.53$，$lambda_6 = 1.07$，$lambda_7 = 0.73$。$Lambda = "diag"(3.41, 2.36, 2.30, 1.86, 1.53, 1.07, 0.73)$，总惯量 $= 11.66 + 5.57 + 5.28 + 3.47 + 2.34 + 1.14 + 0.54 = 30 = "tr"(C' C)$。注意 $11.66/30 = 0.39$，$(11.66 + 5.57 + 5.28)/30 = 0.75$，故前三个特征值解释了 75% 的惯量。前两个特征向量加权 $lambda_1$ 与 $lambda_2$ 后所得 9 个点（对应男、女、体重不足、正常、超重、水平 1、水平 2、水平 3、水平 4）见原书图 15.7.1。由图可见，“体重不足”与“教育水平 2”较接近，表明可能有关联；而“体重不足”与“女”相距最远。

#fig15_7_1()

#heading(level: 2, outlined: true, bookmarked: true)[习题 15（续）]

#numlist((
  [在如下双向列联表中，格中条目为频数：(1) 计算 Pearson $chi^2$ 统计量并给出 (15.5.1)—(15.5.6) 中的表示；(2) 画行轮廓；(3) 画列轮廓：
#ceq($ mat( , B_1, B_2, B_3, B_4; A_1, 10, 15, 20, 15; A_2, 15, 10, 10, 5). $)],
  [对如下双向列联表重做习题 15.6：
#ceq($ mat( , B_1, B_2, B_3, B_4; A_1, 10, 5, 15, 5; A_2, 5, 10, 10, 20; A_3, 10, 5, 10, 5; A_4, 15, 10, 5, 10). $)],
  [对 (1) 习题 15.6、(2) 习题 15.7 的数据，用 15.5 与 15.6 节记号计算：(i) $A = D_r^(-1/2) (P - R C') D_c^(-1) (P - R C')' D_r^(-1/2)$ 的估计；(ii) $A$ 的特征值与 $"tr"(A)$；(iii) 总惯量及各特征值所解释的惯量比例；(iv) 行轮廓矩阵；(v) 列轮廓矩阵；并作评论。],
  [参照习题 15.6 与 15.7，画行轮廓与列轮廓并作评论。],
  [某二手车市场有高价、平均价、低价汽车，颜色有红、白、蓝、银，漆面为哑光或光亮。14 位顾客在此车场购车。其偏好如下：(1) 进行多重对应分析，画列轮廓并作评论；(2) 分别建立双向列联表，分析这些表并作评论。数据第一列为顾客序号：
#ceq($ 1: "低价", "白色", "哑光"; quad 2: "低价", "红色", "光亮"; quad 3: "平均价", "银色", "光亮"; quad 4: "高价", "红色", "光亮"; $)
#ceq($ 5: "高价", "蓝色", "光亮"; quad 6: "平均价", "白色", "哑光"; quad 7: "平均价", "蓝色", "哑光"; quad 8: "高价", "蓝色", "光亮"; $)
#ceq($ 9: "高价", "红色", "哑光"; quad 10: "平均价", "银色", "哑光"; quad 11: "低价", "白色", "光亮"; quad 12: "平均价", "白色", "哑光"; $)
#ceq($ 13: "平均价", "银色", "光亮"; quad 14: "低价", "白色", "光亮". $)],
))
