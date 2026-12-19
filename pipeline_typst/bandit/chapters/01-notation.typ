#import "../style.typ": *
// ============================================================
//  记号
// ============================================================
#{ counter(heading).update(0) }
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[记号]

#set par(first-line-indent: 0pt)
有些小节用特殊符号标记，如下所示。

#remark[#text(weight: "bold")[注记。]通常是与当前主题略有偏离的评注。]
#remark[#text(weight: "bold")[警告。]提醒读者注意的警示。]
#remark[#text(weight: "bold")[重要。]重要的事情。]
#remark[#text(weight: "bold")[实验。]一项实验。]

#heading(level: 2, numbering: none)[命名与约定]

序列 $(a_n)_(n=1)^infinity$ 称为递增的，若对所有 $n >= 1$ 都有 $a_(n+1) >= a_n$；若 $a_(n+1) <= a_n$，则称为递减的。当不等式严格成立时，我们称其为严格递增／递减。函数也沿用同样的术语。我们不会在 $argmin$／$argmax$ 的取值上过于拘泥：有时它们返回集合，有时返回这些集合中的任意元素，在必要时则指明其中的特定元素。当某处不明显或很重要时，我们会明确说明。空集的下确界约定为 $inf emptyset = infinity$，上确界约定为 $sup emptyset = -infinity$。空和约定为 $sum_(i in emptyset) a_i = 0$，空积约定为 $product_(i in emptyset) a_i = 1$。

#subhead[朗道记号]

我们频繁使用 Bachmann–Landau 记号。这两位都是十九世纪的数学家，想必不曾料到自己的记号会被计算机科学家如此热情地采纳。给定函数 $f, g: NN -> [0, infinity)$，定义
#ceq($ f(n) = O(g(n)) <=> lim sup_(n -> infinity) (f(n))/(g(n)) < infinity, $)
#ceq($ f(n) = o(g(n)) <=> lim_(n -> infinity) (f(n))/(g(n)) = 0, $)
#ceq($ f(n) = Omega(g(n)) <=> lim inf_(n -> infinity) (f(n))/(g(n)) > 0, $)
#ceq($ f(n) = omega(g(n)) <=> lim inf_(n -> infinity) (f(n))/(g(n)) = infinity, $)
#ceq($ f(n) = Theta(g(n)) <=> f(n) = O(g(n)) "且" f(n) = Omega(g(n)). $)

我们在两种语境下使用（Bachmann–）Landau 记号。首先，在涉及极限论证的证明中，我们有时用 Landau 记号写出低阶项。例如，我们可能写 $f(n) = n + o(sqrt(n))$，意思是 $lim_(n -> infinity) f(n) \/ n = 1$。这时我们采用 Bachmann 与 Landau 最初设想的数学定义。第二种用法是在非正式地描述一个结果时，避免那些无关紧要的常数带来的杂乱——利弊暂且不论，这种用法往往稍欠精确。例如，我们常写形如 $R_n = O(m sqrt(d n))$ 的表达式。这几乎总是指存在一个通用常数 $c > 0$（不依赖于所涉及的任何量），使得对所有（合理的）$m$、$d$ 和 $n$ 的取值都有 $R_n <= c m sqrt(d n)$。在这种语境下，我们小心不让 Landau 记号掩盖掉很大的低阶项。例如，若 $f(x) = x^2 + 10^100 x$，尽管 $f(x) = O(x^2)$ 在技术上是成立的，我们也不会这样写。

#subhead[赌博机]

#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 4pt, y: 3.2pt),
  align: (left + horizon, left + horizon),
  [$A_t$], [第 $t$ 回合的动作],
  [$k$], [臂／动作的个数],
  [$n$], [时域],
  [$X_t$], [第 $t$ 回合的奖励],
  [$Y_t$], [第 $t$ 回合的损失],
  [$pi$], [策略],
  [$nu$], [一个赌博机],
  [$mu_i$], [第 $i$ 臂的平均奖励],
)

#subhead[集合]

#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 4pt, y: 3.2pt),
  align: (left + horizon, left + horizon),
  [$emptyset$], [空集],
  [$NN, NN_+$], [自然数集，$NN = {0, 1, 2, dots}$，$NN_+ = NN without {0}$],
  [$RR$], [实数集],
  [$overline(RR)$], [$RR union {-infinity, infinity}$],
  [$[n]$], [${1, 2, 3, dots, n-1, n}$],
  [$2^A$], [集合 $A$ 的幂集（$A$ 的所有子集构成的集合）],
  [$A^*$], [$A$ 上全部有限序列的集合，$A^* = union_(i=0)^infinity A^i$],
  [$cal(B)_2^d$], [$d$ 维单位球，${x in RR^d : norm(x)_2 <= 1}$],
  [$cal(P)_d$], [概率单纯形，${x in [0, 1]^(d+1) : norm(x)_1 = 1}$],
  [$cal(P)(A)$], [集合 $A$ 上的全体分布构成的集合],
  [$cal(B)(A)$], [$A$ 上的 Borel σ-代数],
  [$[x, y]$], [向量或实数 $x$ 与 $y$ 的凸包],
)

#subhead[函数、算符与运算]

#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 4pt, y: 3.2pt),
  align: (left + horizon, left + horizon),
  [$|A|$], [有限集 $A$ 的基数（元素个数）],
  [$(x)_+$], [$max(x, 0)$],
  [$a mod b$], [自然数 $a$ 除以 $b$ 的余数],
  [$floor(x), ceil(x)$], [$x$ 的下取整与上取整函数],
  [$op("dom")(f)$], [函数 $f$ 的定义域],
  [$EE$], [期望],
  [$VV$], [方差],
  [$op("Supp")$], [分布或随机变量的支集],
  [$nabla f(x)$], [$f$ 在 $x$ 处的梯度],
  [$nabla_v f(x)$], [$f$ 在 $x$ 处沿方向 $v$ 的方向导数],
  [$nabla^2 f(x)$], [$f$ 在 $x$ 处的 Hessian 矩阵],
  [$max, min$], [最大值与最小值，$max(a, b)$ 与 $min(a, b)$],
  [$op("erf")(x)$], [$2/sqrt(pi) integral_0^x exp(-y^2) d y$],
  [$op("erfc")(x)$], [$1 - op("erf")(x)$],
  [$Gamma(z)$], [Gamma 函数，$Gamma(z) = integral_0^infinity x^(z-1) exp(-x) d x$],
  [$phi_A (x)$], [支撑函数 $phi_A (x) = sup_(y in A) ⟨x, y⟩$],
  [$f^*(y)$], [凸共轭，$f^*(y) = sup_(x in A) ⟨x, y⟩ - f(x)$],
  [$binom(n, k)$], [二项式系数],
  [$argmax_x f(x)$], [$f$ 的最大值点（或最大值点集）],
  [$argmin_x f(x)$], [$f$ 的最小值点（或最小值点集）],
  [$II_phi$], [示性函数：把布尔命题 $phi$ 转换为 0／1],
  [$II_B$], [集合 $B$ 的示性函数],
  [$D(P, Q)$], [概率分布 $P$ 与 $Q$ 之间的相对熵],
  [$d(p, q)$], [$cal(B)(p)$ 与 $cal(B)(q)$ 之间的相对熵],
)

#subhead[线性代数]

#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 4pt, y: 3.2pt),
  align: (left + horizon, left + horizon),
  [$e_1, dots, e_d$], [$d$ 维欧氏空间的标准基向量],
  [$bold(0), bold(1)$], [元素全为零与全为一的向量],
  [$det(A)$], [矩阵 $A$ 的行列式],
  [$op("trace")(A)$], [矩阵 $A$ 的迹],
  [$op("im")(A)$], [矩阵 $A$ 的像],
  [$op("ker")(A)$], [矩阵 $A$ 的核],
  [$op("span")(v_1, dots, v_d)$], [向量 $v_1, dots, v_d$ 的张成],
  [$lambda_min (G)$], [矩阵 $G$ 的最小特征值],
  [$⟨x, y⟩$], [内积，$⟨x, y⟩ = sum_i x_i y_i$],
  [$norm(x)_p$], [向量 $x$ 的 $p$-范数],
  [$norm(x)_G^2$], [$x^top G x$，其中 $G in RR^(d times d)$ 正定，$x in RR^d$],
  [$prec, succ$], [半正定矩阵的 Loewner 偏序：$A succ B$（$A prec B$）当且仅当 $B - A$ 半正定（分别为正定）],
)

#subhead[分布]

#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 4pt, y: 3.2pt),
  align: (left + horizon, left + horizon),
  [$cal(N)(mu, sigma^2)$], [均值为 $mu$、方差为 $sigma^2$ 的正态分布],
  [$cal(B)(p)$], [均值为 $p$ 的伯努利分布],
  [$cal(U)(a, b)$], [支撑在 $[a, b]$ 上的均匀分布],
  [$"Beta"(alpha, beta)$], [参数为 $alpha, beta > 0$ 的 Beta 分布],
  [$delta_x$], [在 $x$ 处有单位点质量的 Dirac 分布],
)

#subhead[拓扑]

#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 4pt, y: 3.2pt),
  align: (left + horizon, left + horizon),
  [$op("cl")(A)$], [集合 $A$ 的闭包],
  [$op("int")(A)$], [集合 $A$ 的内部],
  [$partial A$], [集合 $A$ 的边界，$partial A = op("cl")(A) without op("int")(A)$],
  [$op("co")(A)$], [$A$ 的凸包],
  [$op("aff")(A)$], [$A$ 的仿射包],
  [$op("ri")(A)$], [$A$ 的相对内部],
)
