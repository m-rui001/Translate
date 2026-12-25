#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第7章 维数递增的严格反馈系统

本章进一步研究维数递增的严格反馈系统（SFS）的控制问题。与第 6 章所处理的通常考虑的 SFS（其中各子系统具有相同维数）相比，维数递增的 SFS 的控制更具挑战性。与第 6 章一样，一阶、二阶和混合阶情形均已考虑。我们首先考虑增益矩阵 $G_i \, med i = 1 \, 2 \, dots.h \, n $ 均为常矩阵的 SFS，然后将结果推广到更一般的情形，其中增益 $G_i \, med i = 1 \, 2 \, dots.h \, n $ 为状态依赖的矩阵函数。引入坐标变换以获得高阶全驱系统（HOFAS）模型。基于高阶全驱系统模型，直接给出了指数镇定控制器。除一阶 SFS 外，还并行考虑了维数递增的二阶和高阶 SFS。

== 7.1 维数递增的一阶 SFS

在本节中，让我们考虑维数递增的一阶 SFS。

=== 7.1.1 常增益情形

考虑如下 SFS：

#eqn("7.1", $ cases(dot(x)_1 = f_1 \( x_1 \) + G_1 x_2, dot(x)_2 = f_2 \( x_(1 tilde.op 2) \) + G_2 x_3, med med med med med med med dots.v, dot(x)_n = f_n \( x_(1 tilde.op n) \) + G_n u) $)

© 作者 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6_7

其中 $x_i in bb(R)^(r_i) \,$$f_i \( x_(1 tilde.op i) \) in bb(R)^(r_i) \, med i = 1 \, 2 \, dots.h \, n$, $u in bb(R)^m$, $G_i in bb(R)^(r_i times r_(i + 1)) \, med i = 1 \, 2 \, dots.h \, n - 1 $ 且 $G_n in bb(R)^(r_n times m)$。在本章中，假设 $r_1 lt.eq r_2 lt.eq dots.h.c lt.eq r_n lt.eq m .$ 因此，子系统的维数是递增的。此外，对于常矩阵 $G_i \, med i = 1 \, 2 \, dots.h \, n .$，需要如下假设。

*假设 7.1* 增益矩阵 $G_i \, med i = 1 \, 2 \, dots.h \, n $ 均为行满秩，即 $upright("rank") \( G_i \) = r_i \, med i = 1 \, 2 \, dots.h \, n$。

*假设 7.1* 保证存在非奇异矩阵 $Q_i$ 和 $macron(G)_i \, med i = 1 \, 2 \, dots.h \, n $，使得

#eq0($ G_i Q_i = mat(delim: "[", macron(G)_i, 0) . $)

基于这一事实，我们定义 $x_(i + 1 \, 1) in bb(R)^(r_i)$、$x_(i + 1 \, 2) in bb(R)^(r_(i + 1) - r_i)$、$f_(i 1) in bb(R)^(r_i)$ 和 $f_(i 2) in bb(R)^(r_(i + 1) - r_i)$ 为

#eqn("7.2", $ Q_i^(- 1) x_(i + 1) & = mat(delim: "[", x_(i + 1 \, 1); x_(i + 1 \, 2)) \,\
Q_i^(- 1) f_(i + 1) \( x_1 \, x_2 \, dots.h.c \, x_(i + 1) \) & = mat(delim: "[", f_(i + 1 \, 1) \( x_1 \, x_(2 tilde.op i + 1 \, 1) \, x_(2 tilde.op i + 1 \, 2) \); f_(i + 1 \, 2) \( x_1 \, x_(2 tilde.op i + 1 \, 1) \, x_(2 tilde.op i + 1 \, 2) \)) \,\
 & med med med med med med med med med i = 1 \, 2 \, dots.h \, n - 1 . $)

#eqn("7.3", $ Q_i^(- 1) x_(i + 1) & = mat(delim: "[", x_(i + 1 \, 1); x_(i + 1 \, 2)) \,\
Q_i^(- 1) f_(i + 1) \( x_1 \, x_2 \, dots.h.c \, x_(i + 1) \) & = mat(delim: "[", f_(i + 1 \, 1) \( x_1 \, x_(2 tilde.op i + 1 \, 1) \, x_(2 tilde.op i + 1 \, 2) \); f_(i + 1 \, 2) \( x_1 \, x_(2 tilde.op i + 1 \, 1) \, x_(2 tilde.op i + 1 \, 2) \)) \,\
 & med med med med med med med med med i = 1 \, 2 \, dots.h \, n - 1 . $)

为记号方便，我们还定义 $x_12 = x_1 .$ 同时，定义 $u_1 in bb(R)^(r_n)$ 和 $u_2 in bb(R)^(m - r_n)$，使得

#eqn("7.4", $ Q_n^(- 1) u = mat(delim: "[", u_1; u_2) . $)

对于第一个子系统，由 $x_12$ 和 $x_21$ 的定义可得

#eqn("7.5", $ dot(x)_12 & = f_1 \( x_1 \) + G_1 Q_1 Q_1^(- 1) x_2\
 & = f_1 \( x_1 \) + mat(delim: "[", macron(G)_1, 0) Q_1^(- 1) x_2\
 & = f_1 \( x_1 \) + mat(delim: "[", macron(G)_1, 0) mat(delim: "[", x_21; x_22)\
 & = f_1 \( x_12 \) + macron(G)_1 x_21 . $)

然后，对于第二个子系统，可以得到

#eqn("7.6", $ mat(delim: "[", dot(x)_21; dot(x)_22) & = Q_1^(- 1) (f_2 \( x_1 \, x_2 \) + G_2 Q_2 Q_2^(- 1) x_3)\
 & = Q_1^(- 1) (f_2 \( x_1 \, x_2 \) + mat(delim: "[", macron(G)_2, 0) Q_2^(- 1) x_3)\
 & = Q_1^(- 1) (f_2 \( x_1 \, x_2 \) + mat(delim: "[", macron(G)_2, 0) mat(delim: "[", x_31; x_32))\
 & = Q_1^(- 1) f_2 \( x_1 \, x_2 \) + Q_1^(- 1) macron(G)_2 x_31\
 & = mat(delim: "[", f_21 \( x_12 \, x_21 \, x_22 \); f_22 \( x_12 \, x_21 \, x_22 \)) + Q_1^(- 1) macron(G)_2 x_31 . $)

经过 $n$ 步归纳后，系统 (7.1) 便可转化为

#eqn("7.7", $ cases(dot(x)_12 = f_1 \( x_12 \) + macron(G)_1 x_21, dot(x)_21 = f_21 \( x_21 \, x_(1 tilde.op 2 \, 2) \) + mat(delim: "[", I_(r_1), 0) Q_1^(- 1) macron(G)_2 x_31, dot(x)_22 = f_22 \( x_21 \, x_(1 tilde.op 2 \, 2) \) + mat(delim: "[", 0, I_(r_2 - r_1)) Q_1^(- 1) macron(G)_2 x_31, med med med med med med med med med dots.v, dot(x)_(n 1) = f_(n 1) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \) + mat(delim: "[", I_(r_(n - 1)), 0) Q_(n - 1)^(- 1) macron(G)_n u_1, dot(x)_(n 2) = f_(n 2) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \) + mat(delim: "[", 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n u_1 .) $)

我们利用新得到的系统 (7.7) 为一阶 SFS (7.1) 推导 HOFAS 模型。具体地，可得如下定理。

*定理 7.1* 设假设 7.1 满足，则在变换下

#eqn("7.8", $ x_(i 1) & = macron(G)_(1 tilde.op i - 1)^(- 1) (x_(p 2)^(\( i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))) \,\
 &  & #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n $)

#eq0($ x_(i 1) & = macron(G)_(1 tilde.op i - 1)^(- 1) (x_(p 2)^(\( i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))) \,\
 &  & #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n $)

SFS (7.7) 可等价变换为如下 HOFAS 模型：

#eqn("7.9", $ x_(p 2)^(\( n + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n) = L_n (x_(p 2)^(\( 0 tilde.op n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) + macron(G)_(1 tilde.op n) u_1 \, $)

其中 $L_i \( dot.op \)$ 和 $macron(G)_(1 tilde.op i)$ 由下式迭代给出：

#eqn("7.10", $ L_(i + 1) (x_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1)) & = mat(delim: "[", dot(L)_i + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) \( x_(2 tilde.op i + 1 \, 1) \, x_(1 tilde.op i + 1 \, 2) \); f_(i + 1 \, 2) \( x_(2 tilde.op i + 1 \, 1) \, x_(1 tilde.op i + 1 \, 2) \)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) \,\
 & #h(2em) #h(2em) i = 1 \, 2 \, dots.h \, n - 1 . $)

#eqn("7.11", $ L_(i + 1) (x_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1)) & = mat(delim: "[", dot(L)_i + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) \( x_(2 tilde.op i + 1 \, 1) \, x_(1 tilde.op i + 1 \, 2) \); f_(i + 1 \, 2) \( x_(2 tilde.op i + 1 \, 1) \, x_(1 tilde.op i + 1 \, 2) \)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) \,\
 & #h(2em) #h(2em) i = 1 \, 2 \, dots.h \, n - 1 . $)

其中 $L_1 \( dot.op \) = f_1 \( x_12 \)$，且 $macron(G)_(1 tilde.op 1) = macron(G)_1$。

*证明* 我们通过 $n$ 步归纳法证明该定理。

第 1 步：对于第一个子系统，我们已有

#eqn("7.12", $ dot(x)_12 & = f_1 \( x_12 \) + macron(G)_1 x_21\
 & = L_1 \( x_12 \) + macron(G)_(1 tilde.op 1) x_21 . $)

第 i 步（$2 lt.eq i lt.eq n - 1 \)$）：假设

#eqn("7.13", $ x_(p 2)^(\( i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) = L_(i - 1) (x_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1)) + macron(G)_(1 tilde.op i - 1) x_(i 1) \, $)

然后我们证明

#eq0($ x_(p 2)^(\( i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i) = L_i (x_(p 2)^(\( 0 tilde.op i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i)) + macron(G)_(1 tilde.op i) x_(i + 1 \, 1) . $)

由 (7.13) 可得

#eqn("7.14", $ x_(i 1) = macron(G)_(1 tilde.op i - 1)^(- 1) (x_(p 2)^(\( i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))) . $)

回顾系统 (7.7)，我们还可得如下方程：

#eqn("7.15", $ cases(dot(x)_(i 1) = f_(i 1) \( x_(2 tilde.op i \, 1) \, x_(1 tilde.op i \, 2) \) + mat(delim: "[", I_(r_(i - 1)), 0) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1), dot(x)_(i 2) = f_(i 2) \( x_(2 tilde.op i \, 1) \, x_(1 tilde.op i \, 2) \) + mat(delim: "[", 0, I_(r_i - r_(i - 1))) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1) .) $)

接下来，对式 (7.13) 两边求导并将 (7.15) 的第一个方程代入所得结果，可得

#eqn("7.16", $ &  & x_(p 2)^(\( i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1)\
 & = dot(L)_(i - 1) + macron(G)_(1 tilde.op i - 1) dot(x)_(i 1)\
 & = dot(L)_(i - 1) + macron(G)_(1 tilde.op i - 1) #scale(x: 120%, y: 120%)[\(] f_(i 1) \( x_(2 tilde.op i \, 1) \, x_(1 tilde.op i \, 2) \) + mat(delim: "[", I_(r_(i - 1)), 0) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1) #scale(x: 120%, y: 120%)[\)]\
 & = dot(L)_(i - 1) + macron(G)_(1 tilde.op i - 1) f_(i 1) \( x_(2 tilde.op i \, 1) \, x_(1 tilde.op i \, 2) \)\
 &  & + mat(delim: "[", macron(G)_(1 tilde.op i - 1), 0) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1) . $)

结合 (7.16) 与 (7.15) 的最后一个方程，可得

#eq0($ x_(p 2)^(\( i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i) = L_i (x_(p 2)^(\( 0 tilde.op i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i)) + macron(G)_(1 tilde.op i) x_(i + 1 \, 1) \, $)

其中

#eqn("7.17", $ L_i & = mat(delim: "[", dot(L)_(i - 1) + macron(G)_(1 tilde.op i - 1) f_(i 1) \( x_(2 tilde.op i \, 1) \, x_(1 tilde.op i \, 2) \); f_(i 2) \( x_(2 tilde.op i \, 1) \, x_(1 tilde.op i \, 2) \)) \,\
macron(G)_(1 tilde.op i) & = mat(delim: "[", macron(G)_(1 tilde.op i - 1), 0; 0, I_(r_i - r_(i - 1))) Q_(i - 1)^(- 1) macron(G)_i . $)

#eqn("7.18", $ L_i & = mat(delim: "[", dot(L)_(i - 1) + macron(G)_(1 tilde.op i - 1) f_(i 1) \( x_(2 tilde.op i \, 1) \, x_(1 tilde.op i \, 2) \); f_(i 2) \( x_(2 tilde.op i \, 1) \, x_(1 tilde.op i \, 2) \)) \,\
macron(G)_(1 tilde.op i) & = mat(delim: "[", macron(G)_(1 tilde.op i - 1), 0; 0, I_(r_i - r_(i - 1))) Q_(i - 1)^(- 1) macron(G)_i . $)

第 n 步：基于前面的 $n - 1$ 步，可得

#eqn("7.19", $ x_(i 1) & = macron(G)_(1 tilde.op i - 1)^(- 1) #scale(x: 240%, y: 240%)[\(] x_(p 2)^(\( i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1)) #scale(x: 240%, y: 240%)[\)] \,\
 & #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n - 1 \, $)

且

#eqn("7.20", $ x_(p 2)^(\( n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n - 1) = L_(n - 1) (x_(p 2)^(\( 0 tilde.op n - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n - 1)) + macron(G)_(1 tilde.op n - 1) x_(n 1) \, $)

其中 $L_i \( dot.op \)$ 和 $macron(G)_(1 tilde.op i)$ 由下式迭代给出：

#eqn("7.21", $ L_(i + 1) (x_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1)) & = vec(dot(L)_i + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) \( x_(2 tilde.op i + 1 \, 1) \, x_(1 tilde.op i + 1 \, 2) \), f_(i + 1 \, 2) \( x_(2 tilde.op i + 1 \, 1) \, x_(1 tilde.op i + 1 \, 2) \)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) \,\
 & #h(2em) #h(2em) i = 1 \, 2 \, dots.h \, n - 1 . $)

#eqn("7.22", $ L_(i + 1) (x_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1)) & = vec(dot(L)_i + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) \( x_(2 tilde.op i + 1 \, 1) \, x_(1 tilde.op i + 1 \, 2) \), f_(i + 1 \, 2) \( x_(2 tilde.op i + 1 \, 1) \, x_(1 tilde.op i + 1 \, 2) \)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) \,\
 & #h(2em) #h(2em) i = 1 \, 2 \, dots.h \, n - 1 . $)

我们回顾 (7.7) 中的如下方程：

#eqn("7.23", $ cases(dot(x)_(n 1) = f_(n 1) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \) + mat(delim: "[", I_(r_(n - 1)), 0) Q_(n - 1)^(- 1) macron(G)_n u_1, dot(x)_(n 2) = f_(n 2) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \) + mat(delim: "[", 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n u_1 .) $)

与前面步骤中的讨论类似，对 (7.20) 两边求导并将 (7.23) 的第一个方程代入所得结果，我们得到

#eqn("7.24", $ &  & x_(p 2)^(\( n + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n - 1)\
 & = dot(L)_(n - 1) + macron(G)_(1 tilde.op n - 1) (f_(n 1) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \) + mat(delim: "[", I_(r_(n - 1)), 0) Q_(n - 1)^(- 1) macron(G)_n u_1)\
 & = dot(L)_(n - 1) + macron(G)_(1 tilde.op n - 1) f_(n 1) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \) + mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0) Q_(n - 1)^(- 1) macron(G)_n u_1 . $)

将 (7.24) 与 (7.23) 的最后一个方程结合，得到

#eqn("7.25", $ x_(p 2)^(\( n + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n) = L_n (x_(p 2)^(\( 0 tilde.op n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) + macron(G)_(1 tilde.op n) u_1 \, $)

其中

#eqn("7.26", $ L_n & = mat(delim: "[", dot(L)_(n - 1) + macron(G)_(1 tilde.op n - 1) f_(n 1) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \); f_(n 2) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \)) \,\
macron(G)_(1 tilde.op n) & = mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0; 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n . $)

#eqn("7.27", $ L_n & = mat(delim: "[", dot(L)_(n - 1) + macron(G)_(1 tilde.op n - 1) f_(n 1) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \); f_(n 2) \( x_(2 tilde.op n \, 1) \, x_(1 tilde.op n \, 2) \)) \,\
macron(G)_(1 tilde.op n) & = mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0; 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n . $)

由 $macron(G)_(1 tilde.op n)$ 的定义可知 $macron(G)_(1 tilde.op n)$ 是非奇异的。因此，系统 (7.25) 是全驱的。

*注 7.1* 注意到，在 HOFAS 模型中，只使用了控制器 $u$ 的一部分，即 $u_1$，而其余部分 $u_2$ 可以去掉。这主要是因为

当控制器的维数大于状态维数时，系统 (7.1) 是“过驱动”的。由于这一事实，我们只需要部分控制器即可将系统 (7.1) 转化为 FAS。事实上，大多数实际系统并非过驱动的，即在这些系统中 $u_2$ 不存在。然而，确实存在“过驱动”的实际系统。例如，一些实际工业系统配备了冗余执行器，如航天器 (Hu et al., 2021)、船舶 (Witkowska & Smierzchalski, 2018) 和聚变系统 (Khimani & Patil, 2014)，以提高可靠性和灵活性。这些实际系统是过驱动的。

如 Duan (2021b) 所示，基于 FAS 模型 (7.9)，可以直接给出如下指数镇定控制器：

#eq0($ u_1 = macron(G)_(1 tilde.op n)^(- 1) (- L_n + A x_(p 2)^(\( 0 tilde.op n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) \, $)

其中 $A in bb(R)^(pi.alt times pi.alt)$，且

#eq0($ pi.alt = sum_(i = 1)^n \( n + 1 - i \) r_i . $)

该控制器显然产生如下线性时不变（LTI）闭环系统：

#eq0($ x_(p 2)^(\( n + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n) = A x_(p 2)^(\( 0 tilde.op n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n) . $)

特别地，若将 $A$ 选为如下形式的块对角三角矩阵

#eq0($ mat(delim: "[", A_(0 tilde.op n - 1 \, 1), 0, dots.h.c, 0; 0, A_(0 tilde.op n - 2 \, 2), dots.h.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.h.c, A_(0 n)) \, $)

其中

#eq0($ A_(0 tilde.op n - k \, k) = mat(delim: "[", A_(0 k), A_(1 k), dots.h.c, A_(n - k \, k)) \, med k = 1 \, 2 \, dots.h \, n \, $)

其中 $A_(p i) \, med i = 1 \, 2 \, dots.h \, n \, med 0 lt.eq p lt.eq n - i $ 为具有适当维数的矩阵，则闭环系统可写为

#eq0( $ cases(x_12^(\( n \)) = sum_(p = 0)^(n - 1) A_(p 1) x_12^(\( p \)), x_22^(\( n - 1 \)) = sum_(p = 0)^(n - 2) A_(p 2) x_22^(\( p \)), #h(2em) dots.v, x_(n 2)^(\( 1 \)) = A_(0 n) x_(n 2)) $)

*注 7.2* 正如 Duan (2021b) 所指出的，与反步法相比，FAS 方法具有两个显著优点。第一，FAS 方法总能产生一个 LTI 闭环系统。第二，FAS 方法可以避免“微分爆炸”问题，而该问题使得反步法通常不适用于具有超过 3 或 4 个子系统的 SFS。

=== 7.1.2 状态相关增益的情形

在上一小节中，我们仅假设 $G_i \, med i = 1 \, 2 \, dots.h \, n$ 为常数矩阵。在本小节中，我们考虑更一般的情形，即 $G_i \, med i = 1 \, 2 \, dots.h \, n$ 为矩阵函数，其由如下动力学描述：

#eqn("7.28", $ cases(dot(x)_1 = f_1 \( x_1 \) + G_1 \( x_1 \) x_2, dot(x)_2 = f_2 \( x_1 \, x_2 \) + G_2 \( x_1 \, x_2 \) x_3, med med med med med med med med med dots.v, dot(x)_n = f_n \( x_1 \, x_2 \, dots.h.c \, x_n \) + G_n \( x_1 \, x_2 \, dots.h.c \, x_n \) u) $)

其中 $x_i in bb(R)^(r_i) \, med i = 1 \, 2 \, dots.h \, n$，且 $u in bb(R)^m$。此外，$f_i (dot.op)$ 和 $G_i (dot.op)$ 是充分光滑函数。本文假设 $r_1 lt.eq r_2 lt.eq dots.h.c lt.eq r_n lt.eq m$，并为方便起见引入以下记号：

#eq0($ pi_i = r_1 + r_2 + dots.h.c + r_i \, med i = 1 \, 2 \, dots.h \, n . $)

以下假设是矩阵函数 $G_i \( dot.op \) \, med i = 1 \, 2 \, dots.h \, n .$ 所需要的。

*假设 7.2* 对任意 $x_(1 tilde.op i) in bb(R)^(pi_i)$，矩阵函数 $G_i \( x_(1 tilde.op i) \)$ 是行满秩的，即 $upright("rank") G_i \( x_(1 tilde.op i) \) = r_i \, med i = 1 \, 2 \, dots.h \, n$。

由假设 7.2 可知，存在充分光滑函数 $Q_i (dot.op) : bb(R)^(pi_i) arrow.r bb(R)^(r_(i + 1) times r_(i + 1))$ 和 $macron(G)_i (dot.op) : bb(R)^(pi_i) arrow.r bb(R)^(r_i times r_i)$，使得

#eq0($ G_i \( dot.op \) Q_i \( dot.op \) = mat(delim: "[", macron(G)_i (dot.op), 0) \, $)

其中 $Q_i \( dot.op \)$ 和 $macron(G)_i \( dot.op \)$ 对任意 $x_(1 tilde.op i) in bb(R)^(pi_i)$ 均非奇异。定义同胚

#eq0($ x = mat(delim: "[", x_1; x_2; dots.v; x_n) : thin mapsto macron(x) = mat(delim: "[", macron(x)_1; macron(x)_2; dots.v; macron(x)_n) $)

如下：

#eqn("7.29", $ cases(macron(x)_1 = x_1, macron(x)_2 = Q_1^(- 1) \( x_1 \) x_2, macron(x)_3 = Q_2^(- 1) \( x_1 \, x_2 \) x_3, #h(2em) dots.v, macron(x)_n = Q_(n - 1)^(- 1) \( x_1 \, x_2 \, dots.h.c \, x_(n - 1) \) x_n .) $)

则从 $macron(x)$ 到 $x$ 的逆映射可写为

#eqn("7.30", $ cases(x_1 = macron(x)_1, x_2 = Q_1 \( macron(x)_1 \) macron(x)_2 eq.delta macron(Q)_1 \( macron(x)_1 \) macron(x)_2, x_3 = Q_2 (macron(x)_1 \, macron(Q)_1 \( macron(x)_1 \) macron(x)_2) macron(x)_3 eq.delta macron(Q)_2 \( macron(x)_1 \, macron(x)_2 \) macron(x)_3, #h(2em) dots.v, x_n = Q_(n - 1) (macron(x)_1 \, macron(Q)_1 \( macron(x_1) \) macron(x)_2 \, dots.h.c \, macron(Q)_(n - 2) \( macron(x)_1 \, dots.h.c \, macron(x)_(n - 2) \) macron(x)_(n - 1)) macron(x)_n, quad thin thin thin eq.delta macron(Q)_(n - 1) \( macron(x)_1 \, dots.h.c \, macron(x)_(n - 1) \) macron(x)_n .) $)

此外，定义 $macron(x)_(i 1)$,$macron(x)_(i 2)$ 和 $macron(u)_1$ 如下：

#eq0( $ cases(macron(x)_(i 1) = mat(delim: "[", I_(r_(i - 1)), 0) macron(x)_i \, med i = 2 \, 3 \, dots.h \, n, macron(x)_(i 2) = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(x)_i \, med i = 2 \, 3 \, dots.h \, n, macron(u)_1 = mat(delim: "[", I_(r_n), 0) macron(Q)_n^(- 1) u .) $)

记

#eq0($ macron(f)_1 \( macron(x)_12 \) = f_1 \( macron(x)_12 \) \, $)

以及

#eqn("7.31", $ macron(f)_(i 1) \( macron(x)_(2 tilde.op i \, 1) \, macron(x)_(1 tilde.op i \, 2) \) & = mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) (- dot(macron(Q))_(i - 1) macron(x)_i + f_i (macron(x)_1 \, macron(Q)_1 macron(x)_2 \, dots.h.c \, macron(Q)_(i - 1) macron(x)_i)) \,\
macron(f)_(i 2) \( macron(x)_(2 tilde.op i \, 1) \, macron(x)_(1 tilde.op i \, 2) \) & = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) (- dot(macron(Q))_(i - 1) macron(x)_i + f_i (macron(x)_1 \, macron(Q)_1 macron(x)_2 \, dots.h.c \, macron(Q)_(i - 1) macron(x)_i)) \,\
 & #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n . $)

#eqn("7.32", $ macron(f)_(i 1) \( macron(x)_(2 tilde.op i \, 1) \, macron(x)_(1 tilde.op i \, 2) \) & = mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) (- dot(macron(Q))_(i - 1) macron(x)_i + f_i (macron(x)_1 \, macron(Q)_1 macron(x)_2 \, dots.h.c \, macron(Q)_(i - 1) macron(x)_i)) \,\
macron(f)_(i 2) \( macron(x)_(2 tilde.op i \, 1) \, macron(x)_(1 tilde.op i \, 2) \) & = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) (- dot(macron(Q))_(i - 1) macron(x)_i + f_i (macron(x)_1 \, macron(Q)_1 macron(x)_2 \, dots.h.c \, macron(Q)_(i - 1) macron(x)_i)) \,\
 & #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n . $)

同时，为记号方便，我们还定义 $macron(x)_12 = macron(x)_1 .$

对于系统 (7.28) 的第一个子系统，由 $macron(x)_12$ 和 $macron(x)_21$ 的定义可得

#eq0($ dot(macron(x))_12 & = f_1 \( x_1 \) + G_1 \( x_1 \) macron(Q)_1 macron(Q)_1^(- 1) x_2\
 & = f_1 \( x_1 \) + mat(delim: "[", macron(G)_1 \( macron(x)_12 \), 0) macron(x)_2\
 & = macron(f)_1 \( macron(x)_12 \) + macron(G)_1 \( macron(x)_12 \) macron(x)_21 . $)

然后，对于系统 (7.28) 的第二个子系统，可以得到

#eq0($ mat(delim: "[", dot(macron(x))_21; dot(macron(x))_22) & = macron(Q)_1^(- 1) (- dot(macron(Q))_1 macron(x)_2 + f_2 \( x_1 \, x_2 \) + G_2 \( x_1 \, x_2 \) x_3)\
 & = macron(Q)_1^(- 1) (- dot(macron(Q))_1 macron(x)_2 + f_2 \( x_1 \, x_2 \) + G_2 \( x_1 \, x_2 \) macron(Q)_2 macron(Q)_2^(- 1) x_3)\
 & = macron(Q)_1^(- 1) (- dot(macron(Q))_1 macron(x)_2 + f_2 \( x_1 \, x_2 \) + mat(delim: "[", macron(G)_2 \( macron(x)_21 \, macron(x)_(1 tilde.op 2 \, 2) \), 0) macron(x)_3)\
 & = macron(Q)_1^(- 1) (- dot(macron(Q))_1 macron(x)_2 + f_2 \( x_1 \, x_2 \)) + macron(Q)_1^(- 1) macron(G)_2 \( macron(x)_21 \, macron(x)_(1 tilde.op 2 \, 2) \) macron(x)_31\
 & = mat(delim: "[", macron(f)_21 \( macron(x)_21 \, macron(x)_(1 tilde.op 2 \, 2) \); macron(f)_22 \( macron(x)_21 \, macron(x)_(1 tilde.op 2 \, 2) \)) + macron(Q)_1^(- 1) macron(G)_2 \( macron(x)_21 \, macron(x)_(1 tilde.op 2 \, 2) \) macron(x)_31 . $)

经过 $n$ 步归纳后，系统 (7.28) 可被变换为

#eqn("7.33", $ cases(dot(macron(x))_12 = macron(f)_1 \( macron(x)_12 \) + macron(G)_1 \( macron(x)_12 \) macron(x)_21, dot(macron(x))_21 = macron(f)_21 \( macron(x)_21 \, macron(x)_(1 tilde.op 2 \, 2) \) + mat(delim: "[", I_(r_1), 0) macron(Q)_1^(- 1) macron(G)_2 \( macron(x)_21 \, macron(x)_(1 tilde.op 2 \, 2) \) macron(x)_31, dot(macron(x))_22 = macron(f)_22 \( macron(x)_21 \, macron(x)_(1 tilde.op 2 \, 2) \) + mat(delim: "[", 0, I_(r_2 - r_1)) macron(Q)_1^(- 1) macron(G)_2 \( macron(x)_21 \, macron(x)_(1 tilde.op 2 \, 2) \) macron(x)_31, med med med med med med med med med dots.v, dot(macron(x))_(n 1) = macron(f)_(n 1) \( macron(x)_(2 tilde.op n \, 1) \, macron(x)_(1 tilde.op n \, 2) \) + mat(delim: "[", I_(r_(n - 1)), 0) macron(Q)_(n - 1)^(- 1) macron(G)_n \( macron(x)_(2 tilde.op n \, 1) \, macron(x)_(1 tilde.op n \, 2) \) macron(u)_1, dot(macron(x))_(n 2) = macron(f)_(n 2) \( macron(x)_(2 tilde.op n \, 1) \, macron(x)_(1 tilde.op n \, 2) \) + mat(delim: "[", 0, I_(r_n - r_(n - 1))) macron(Q)_(n - 1)^(- 1) macron(G)_n \( macron(x)_(2 tilde.op n \, 1) \, macron(x)_(1 tilde.op n \, 2) \) macron(u)_1 .) $)

基于等价系统 (7.33)，可推导出以下结果。

*定理 7.2* 若假设 7.2 满足，则在以下变换下

#eqn("7.34", $ macron(x)_(i 1) & = macron(G)_(1 tilde.op i - 1)^(- 1) #scale(x: 240%, y: 240%)[\(] macron(x)_(p 2)^(\( i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (macron(x)_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1)) #scale(x: 240%, y: 240%)[\)] \,\
 &  & #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n $)

SFS (7.33) 可以等价变换为以下 HOFAS 模型：

#eqn("7.35", $ macron(x)_(p 2)^(\( 0 tilde.op n + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n) = L_n (macron(x)_(p 2)^(\( 0 tilde.op n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) + macron(G)_(1 tilde.op n) (macron(x)_(p 2)^(\( 0 tilde.op n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) macron(u)_1 \, $)

其中 $L_i \( dot.op \)$ 和 $macron(G)_(1 tilde.op i) \( dot.op \)$ 由下式迭代给出

#eqn("7.36", $ & L_(i + 1) (macron(x)_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1))\
= & mat(delim: "[", dot(L)_i (dot.op) + dot(macron(G))_(1 tilde.op i) (dot.op) macron(x)_(i + 1 \, 1) + macron(G)_(1 tilde.op i) (dot.op) macron(f)_(i + 1 \, 1) (dot.op); macron(f)_(i + 1 \, 2) (dot.op)) \,\
 & macron(G)_(1 tilde.op i + 1) (macron(x)_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1))\
= & mat(delim: "[", macron(G)_(1 tilde.op i) (dot.op), 0; 0, I_(r_(i + 1) - r_i)) macron(Q)_i^(- 1) (dot.op) macron(G)_(i + 1) (dot.op) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

其中 $L_1 = macron(f)_1 \( macron(x)_12 \)$ 且 $macron(G)_(1 tilde.op 1) = macron(G)_1 \( macron(x)_12 \)$。

上述定理的证明请参见附录 B。

== 7.2 维数递增的二阶严格反馈系统

在 Duan (2021b) 中，作者提出了更一般的二阶和高阶严格反馈系统（另见前一章）。同时，文中表明二阶和高阶严格反馈系统均可转换为全驱系统模型。在本小节中，我们进一步将 Duan (2021b) 的结果推广到维数递增的二阶和高阶严格反馈系统。本部分所有定理的证明均省略，因为应用第7.1节中引入的归纳法并结合 Duan (2021b) 的结果即可容易地建立这些证明。

=== 7.2.1 常增益情形

在本小节中，首先讨论以下维数递增的二阶严格反馈系统：

#eqn("7.37", $ cases(dot.double(x)_1 = f_1 (x_1^(\( 0 tilde.op 1 \))) + G_1 x_2, dot.double(x)_2 = f_2 (x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \))) + G_2 x_3, med med med med med med med med med dots.v, dot.double(x)_(n - 1) = f_(n - 1) (x_i^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 2) \, x_(n - 1)^(\( 0 tilde.op 1 \))) + G_(n - 1) x_n, dot.double(x)_n = f_n (x_i^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1) \, x_n^(\( 0 tilde.op 1 \))) + G_n u) $)

其中 $x_i in bb(R)^(r_i) \, med i = 1 \, 2 \, dots.h \, n$，$u in bb(R)^m$，$G_i in bb(R)^(r_i times r_(i + 1)) \, med i = 1 \, 2 \, dots.h \, n - 1 $ 且 $G_n in bb(R)^(r_n times m)$。我们对 $x_(i + 1 \, 1) in bb(R)^(r_i)$、$x_(i + 1 \, 2) in bb(R)^(r_(i + 1) - r_i)$、$f_(i 1) in bb(R)^(r_i)$、$u_1 in bb(R)^(r_n)$ 和 $u_2 in bb(R)^(m - r_n)$ 采用与 (7.2)–(7.4) 类似的定义。

对于系统 (7.37) 的第一个子系统，首先由 $x_12$ 和 $x_21$ 的定义可得

#eq0($ dot.double(x)_12 & = f_1 (x_1^(\( 0 tilde.op 1 \))) + G_1 Q_1 Q_1^(- 1) x_2\
 & = f_1 (x_1^(\( 0 tilde.op 1 \))) + mat(delim: "[", macron(G)_1, 0) mat(delim: "[", x_21; x_22)\
 & = f_1 (x_1^(\( 0 tilde.op 1 \))) + macron(G)_1 x_21 . $)

然后，对于系统 (7.37) 的第二个子系统，可得

#eq0($ mat(delim: "[", dot.double(x)_21; dot.double(x)_22) & = Q_1^(- 1) (f_2 (x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \))) + G_2 Q_2 Q_2^(- 1) x_3)\
 & = Q_1^(- 1) (f_2 (x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \))) + mat(delim: "[", macron(G)_2, 0) mat(delim: "[", x_31; x_32))\
 & = mat(delim: "[", f_21 (x_21^(\( 0 tilde.op 1 \)) \, x_(1 tilde.op 2 \, 2)^(\( 0 tilde.op 1 \))); f_22 (x_21^(\( 0 tilde.op 1 \)) \, x_(1 tilde.op 2 \, 2)^(\( 0 tilde.op 1 \)))) + Q_1^(- 1) macron(G)_2 x_31 . $)

经过 $n$ 步归纳，系统 (7.37) 随后可变换为

#eqn("7.38", $ cases(dot.double(x)_12 = f_1 (x_1^(\( 0 tilde.op 1 \))) + macron(G)_1 x_21, dot.double(x)_21 = f_21 (x_21^(\( 0 tilde.op 1 \)) \, x_(1 tilde.op 2 \, 2)^(\( 0 tilde.op 1 \))) + mat(delim: "[", I_(r_1), 0) Q_1^(- 1) macron(G)_2 x_31, dot.double(x)_22 = f_22 (x_21^(\( 0 tilde.op 1 \)) \, x_(1 tilde.op 2 \, 2)^(\( 0 tilde.op 1 \))) + mat(delim: "[", 0, I_(r_2 - r_1)) Q_1^(- 1) macron(G)_2 x_31, med med med med med med med med med dots.v, dot.double(x)_(n 1) = f_(n 1) (x_(i j)^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2)) + mat(delim: "[", I_(r_(n - 1)), 0) Q_(n - 1)^(- 1) macron(G)_n u_1, dot.double(x)_(n 2) = f_(n 2) (x_(i j)^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2)) + mat(delim: "[", 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n u_1 .) $)

基于系统 (7.38)，我们可以推导出维数递增的二阶严格反馈系统的高阶全驱模型。特别地，我们给出以下定理。

*定理 7.3* 设假设 7.1 满足，则在以下变换下

#eqn("7.39", $ x_(i 1) & = macron(G)_(1 tilde.op i - 1)^(- 1) (x_(p 2)^(\( 2 i - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_(p 2)^(\( 0 tilde.op 2 i - 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))) \,\
 &  & #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n \, $)

严格反馈系统 (7.38) 可等价变换为以下高阶全驱模型：

#eqn("7.40", $ x_(p 2)^(\( 2 n + 2 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n) = L_n (x_(p 2)^(\( 0 tilde.op 2 n + 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) + macron(G)_(1 tilde.op n) u_1 \, $)

其中 $L_i \( dot.op \)$ 和 $G_(1 tilde.op i)$ 由下式迭代给出

#eqn("7.41", $ L_(i + 1) \( dot.op \) & = mat(delim: "[", dot.double(L)_i (dot.op) + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

#eqn("7.42", $ L_(i + 1) \( dot.op \) & = mat(delim: "[", dot.double(L)_i (dot.op) + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

其中 $L_1 = f_1 (x_12^(\( 0 tilde.op 1 \)))$ 且 $macron(G)_(1 tilde.op 1) = macron(G)_1$。

上述定理的证明请参见附录 B。

=== 7.2.2 状态相关增益情形

接下来，与一阶严格反馈系统类似，还可以考虑更一般的情形，即假设 $G_i \, med i = 1 \, 2 \, dots.h \, n $ 为矩阵函数。特别地，讨论以下二阶严格反馈系统：

#eqn("7.43", $ cases(dot.double(x)_1 = f_1 (x_1^(\( 0 tilde.op 1 \))) + G_1 (x_1^(\( 0 tilde.op 1 \))) x_2, dot.double(x)_2 = f_2 (x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \))) + G_2 (x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \))) x_3, med med med med med med med med med dots.v, dot.double(x)_(n - 1) = f_n (x_i^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 2) \, x_(n - 1)^(\( 0 tilde.op 1 \))) + G_(n - 1) (x_i^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 2) \, x_(n - 1)^(\( 0 tilde.op 1 \))) x_n, dot.double(x)_n = f_n (x_i^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1) \, x_n^(\( 0 tilde.op 1 \))) + G_n (x_i^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1) \, x_n^(\( 0 tilde.op 1 \))) u) $)

其中 $x_i in bb(R)^(r_i) \, med i = 1 \, 2 \, dots.h \, n$，$u in bb(R)^m$。此外，$f_i$ 和 $G_i$ 是充分光滑函数。在本工作中，假设 $r_1 lt.eq r_2 lt.eq dots.h.c lt.eq r_n lt.eq m .$ 以下假设对矩阵函数 $G_i \, med i = 1 \, 2 \, dots.h \, n .$ 是必要的。

*假设 7.3* 对任意 $X_i in bb(R)^(3 r_1 + dots.h.c + 3 r_(i - 1))$ 和 $Y_i in bb(R)^(2 r_i)$，矩阵函数 $G_i \( X_i \, Y_i \)$ 是行满秩的，即 $upright("rank") G_i \( X_i \, Y_i \) = r_i \, med i = 1 \, 2 \, dots.h \, n$。

由假设 7.3 可知，存在可微函数 $Q_i (dot.op) : bb(R)^(3 r_1 + dots.h.c + 3 r_(i - 1) + 2 r_i) arrow.r bb(R)^(r_(i + 1) times r_(i + 1))$ 和 $macron(G)_i (dot.op) : bb(R)^(3 r_1 + dots.h.c + 3 r_(i - 1) + 2 r_i) arrow.r bb(R)^(r_i times r_i)$，使得

#eq0($ G_i \( dot.op \) Q_i \( dot.op \) = mat(delim: "[", macron(G)_i \( dot.op \), 0) \, $)

其中 $Q_i (dot.op)$ 和 $macron(G)_i (dot.op)$ 均为满秩。定义从

#eq0($ x = mat(delim: "[", x_1; x_2; dots.v; x_n) : thin mapsto thin macron(x) = mat(delim: "[", macron(x)_1; macron(x)_2; dots.v; macron(x)_n) $)

如下：

#eqn("7.44", $ cases(macron(x)_1 = x_1, macron(x)_2 = Q_1^(- 1) (x_1^(\( 0 tilde.op 1 \))) x_2, macron(x)_3 = Q_2^(- 1) (x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \))) x_3, #h(2em) dots.v, macron(x)_n = Q_(n - 1)^(- 1) (x_i^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n)) x_n .) $)

那么从 $macron(x)$ 到 $x$ 的逆映射可以写为

#eqn("7.45", $ cases(x_1 = macron(x)_1, x_2 = Q_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)_2 eq.delta macron(Q)_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)_2, x_3 = Q_2 (macron(x)_1^(\( 0 tilde.op 1 \)) \, (macron(Q)_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)_2)^(\( 0 tilde.op 1 \))) macron(x)_3, #h(2em) dots.v, x_n = Q_(n - 1) ((macron(Q)_(i - 1) macron(x)_i)^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1)) macron(x)_n .) $)

考虑

#eq0($ frac(upright(d), upright(d) t) [(macron(Q)_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)_2)] & = frac(upright(d), upright(d) t) [macron(Q)_1 (x_1^(\( 0 tilde.op 1 \))) macron(x)_2]\
 & = frac(upright(d), upright(d) t) [macron(Q)_1 (x_1^(\( 0 tilde.op 1 \)))] macron(x)_2 + macron(Q)_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)^dot.op_2\
 & = q_1 (x_1^(\( 0 tilde.op 2 \))) macron(x)_2 + macron(Q)_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)^dot.op_2\
 & = macron(q)_1 (x_1^(\( 0 tilde.op 1 \))) macron(x)_2 + macron(Q)_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)^dot.op_2\
 & = tilde(q)_1 (macron(x)_1^(\( 0 tilde.op 1 \)) \, macron(x)_2^(\( 0 tilde.op 1 \))) \, $)

其中第 4 个等式关系是利用 (7.43) 中的第一个方程得到的。沿着同样的思路，我们可以得到其他项的类似关系

#eq0($ frac(upright(d), upright(d) t) [(macron(Q)_(i - 1) macron(x)_i)^(\( 0 tilde.op 1 \))] \, i = 3 \, 4 \, . . . \, n - 1 . $)

利用上述关系，我们可以进一步将 (7.45) 中的逆关系写为

#eqn("7.46", $ cases(x_1 = macron(x)_1, x_2 = Q_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)_2 eq.delta macron(Q)_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)_2, x_3 = Q_2 (macron(x)_1^(\( 0 tilde.op 1 \)) \, (macron(Q)_1 (macron(x)_1^(\( 0 tilde.op 1 \))) macron(x)_2)^(\( 0 tilde.op 1 \))) macron(x)_3, quad thin thin thin eq.delta macron(Q)_2 (macron(x)_1^(\( 0 tilde.op 1 \)) \, macron(x)_2^(\( 0 tilde.op 1 \))) macron(x)_3, #h(2em) dots.v, x_n = Q_(n - 1) ((macron(Q)_(i - 1) macron(x)_i)^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1)) macron(x)_n, quad thin thin thin eq.delta macron(Q)_(n - 1) (macron(x)_i^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1)) macron(x)_n .) $)

定义 $macron(x)_(i 1)$、$macron(x)_(i 2)$ 和 $macron(u)_1$ 如下：

#eq0( $ cases(macron(x)_(i 1) = mat(delim: "[", I_(r_(i - 1)), 0) macron(x)_i \, med i = 2 \, 3 \, dots.h \, n, macron(x)_(i 2) = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(x)_i \, med i = 2 \, 3 \, dots.h \, n, macron(u)_1 = mat(delim: "[", 0, I_(r_n)) macron(Q)_n^(- 1) u .) $)

此外，记

#eq0($ macron(f)_1 (macron(x)_12^(\( 0 tilde.op 1 \))) = f_1 (macron(x)_12^(\( 0 tilde.op 1 \))) \, $)

以及

#eqn("7.47", $ macron(f)_(i 1) \( dot.op \) & = mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) (- dot.double(macron(Q))_(i - 1) macron(x)_i - 2 dot(macron(Q))_(i - 1) dot(macron(x))_i + f_i) \,\
macron(f)_(i 2) \( dot.op \) & = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) (- dot.double(macron(Q))_(i - 1) macron(x)_i - 2 dot(macron(Q))_(i - 1) dot(macron(x))_i + f_i) \,\
 & #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n $)

#eq0($ macron(f)_(i 1) \( dot.op \) & = mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) (- dot.double(macron(Q))_(i - 1) macron(x)_i - 2 dot(macron(Q))_(i - 1) dot(macron(x))_i + f_i) \,\
macron(f)_(i 2) \( dot.op \) & = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) (- dot.double(macron(Q))_(i - 1) macron(x)_i - 2 dot(macron(Q))_(i - 1) dot(macron(x))_i + f_i) \,\
 & #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n $)

同时，为了记号方便，我们还定义 $macron(x)_12 = macron(x)_1 .$

对于系统 (7.43) 的第一个子系统，首先由 $macron(x)_12$ 和 $macron(x)_21$ 的定义可得

#eq0($ dot.double(x)_12 & = f_1 (x_1^(\( 0 tilde.op 1 \))) + G_1 (x_1^(\( 0 tilde.op 1 \))) macron(Q)_1 macron(Q)_1^(- 1) x_2\
 & = f_1 (x_1^(\( 0 tilde.op 1 \))) + mat(delim: "[", macron(G)_1 (macron(x)_12^(\( 0 tilde.op 1 \))), 0) macron(x)_2\
 & = macron(f)_1 (macron(x)_12^(\( 0 tilde.op 1 \))) + macron(G)_1 (macron(x)_12^(\( 0 tilde.op 1 \))) macron(x)_21 . $)

然后，对于系统 (7.43) 的第二个子系统，可以得到

#eq0($ mat(delim: "[", dot.double(macron(x))_21; dot.double(macron(x))_22) & = macron(Q)_1^(- 1) (- dot.double(macron(Q))_1 macron(x)_2 - dot(macron(Q))_1 dot(macron(x))_2 - dot(macron(Q))_1 dot(macron(x))_2 + f_2)\
 &  & + macron(Q)_1^(- 1) G_2 (x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \))) macron(Q)_2 macron(Q)_2^(- 1) x_3\
 & = macron(Q)_1^(- 1) (- dot.double(macron(Q))_1 macron(x)_2 - 2 dot(macron(Q))_1 dot(macron(x))_2 + f_2)\
 &  & + macron(Q)_1^(- 1) mat(delim: "[", macron(G)_2 (macron(x)_12^(\( 0 tilde.op 1 \)) \, macron(x)_21^(\( 0 tilde.op 1 \)) \, macron(x)_22^(\( 0 tilde.op 1 \))), 0) macron(x)_3\
 & = mat(delim: "[", macron(f)_21 (macron(x)_12^(\( 0 tilde.op 1 \)) \, macron(x)_21^(\( 0 tilde.op 1 \)) \, macron(x)_22^(\( 0 tilde.op 1 \))); macron(f)_22 (macron(x)_12^(\( 0 tilde.op 1 \)) \, macron(x)_21^(\( 0 tilde.op 1 \)) \, macron(x)_22^(\( 0 tilde.op 1 \))))\
 &  & + macron(Q)_1^(- 1) macron(G)_2 (macron(x)_12^(\( 0 tilde.op 1 \)) \, macron(x)_21^(\( 0 tilde.op 1 \)) \, macron(x)_22^(\( 0 tilde.op 1 \))) macron(x)_31 . $)

经过 $n$ 步归纳后，系统 (7.28) 便可转化为

#eqn("7.48", $ cases(dot.double(macron(x))_1 = macron(f)_1 (macron(x)_12^(\( 0 tilde.op 1 \))) + macron(G)_1 (macron(x)_12^(\( 0 tilde.op 1 \))) macron(x)_21, dot.double(macron(x))_21 = macron(f)_21 (macron(x)_12^(\( 0 tilde.op 1 \)) \, macron(x)_21^(\( 0 tilde.op 1 \)) \, macron(x)_22^(\( 0 tilde.op 1 \))), med med med med med med med med med + mat(delim: "[", I_(r_1), 0) macron(Q)_1^(- 1) macron(G)_2 (macron(x)_12^(\( 0 tilde.op 1 \)) \, macron(x)_21^(\( 0 tilde.op 1 \)) \, macron(x)_22^(\( 0 tilde.op 1 \))) macron(x)_31, dot.double(macron(x))_22 = macron(f)_22 (macron(x)_12^(\( 0 tilde.op 1 \)) \, macron(x)_21^(\( 0 tilde.op 1 \)) \, macron(x)_22^(\( 0 tilde.op 1 \))), med med med med med med med med med + mat(delim: "[", 0, I_(r_2 - r_1)) macron(Q)_1^(- 1) macron(G)_2 (macron(x)_12^(\( 0 tilde.op 1 \)) \, macron(x)_21^(\( 0 tilde.op 1 \)) \, macron(x)_22^(\( 0 tilde.op 1 \))) macron(x)_31, med med med med med med med dots.v, dot.double(macron(x))_(n 1) = macron(f)_(n 1) #scale(x: 240%, y: 240%)[\(] macron(x)_(i j)^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2) #scale(x: 240%, y: 240%)[\)], med med med med med med med med med med + mat(delim: "[", I_(r_(n - 1)), 0) macron(Q)_(n - 1)^(- 1) macron(G)_n #scale(x: 240%, y: 240%)[\(] macron(x)_(i j)^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2) #scale(x: 240%, y: 240%)[\)] macron(u)_1, dot.double(macron(x))_(n 2) = macron(f)_(n 2) #scale(x: 240%, y: 240%)[\(] macron(x)_(i j)^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2) #scale(x: 240%, y: 240%)[\)], med med med med med med med med med med + mat(delim: "[", 0, I_(r_n - r_(n - 1))) macron(Q)_(n - 1)^(- 1) macron(G)_n #scale(x: 240%, y: 240%)[\(] macron(x)_(i j)^(\( 0 tilde.op 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2) #scale(x: 240%, y: 240%)[\)] macron(u)_1) $)

其中

#eq0($ macron(f)_1 (macron(x)_12^(\( 0 tilde.op 1 \))) = f_1 (macron(x)_12^(\( 0 tilde.op 1 \))) \, $)

并且，对于 $i = 2 \, 3 \, dots.h \, n \,$

#eqn("7.49", $ macron(f)_(i 1) \( dot.op \) & = mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) (- dot.double(macron(Q))_(i - 1) macron(x)_i - 2 dot(macron(Q))_(i - 1) dot(macron(x))_i + f_i) \,\
macron(f)_(i 2) \( dot.op \) & = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) (- dot.double(macron(Q))_(i - 1) macron(x)_i - 2 dot(macron(Q))_(i - 1) dot(macron(x))_i + f_i) . $)

#eqn("7.50", $ macron(f)_(i 1) \( dot.op \) & = mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) (- dot.double(macron(Q))_(i - 1) macron(x)_i - 2 dot(macron(Q))_(i - 1) dot(macron(x))_i + f_i) \,\
macron(f)_(i 2) \( dot.op \) & = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) (- dot.double(macron(Q))_(i - 1) macron(x)_i - 2 dot(macron(Q))_(i - 1) dot(macron(x))_i + f_i) . $)

针对(7.48)的FAS模型可以通过以下定理来说明。

*定理 7.4* 设假设 7.3 成立，则在以下变换下

#eqn("7.51", $ macron(x)_(i 1) & = macron(G)_(1 tilde.op i - 1)^(- 1) (macron(x)_(p 2)^(\( 2 i - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (macron(x)_(p 2)^(\( 0 tilde.op 2 i - 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))) \,\
 &  & #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n \, $)

SFS (7.48)可以等价地变换为以下HOFAS模型：

#eqn("7.52", $ macron(x)_(p 2)^(\( 2 i + 2 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i) & = L_n (macron(x)_(p 2)^(\( 0 tilde.op 2 n + 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n))\
 &  & + macron(G)_(1 tilde.op n) (macron(x)_(p 2)^(\( 0 tilde.op 2 n + 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) macron(u)_1 \, $)

其中 $L_i \( dot.op \)$ 和 $macron(G)_(1 tilde.op i) \( dot.op \)$ 由下式迭代给出

#eqn("7.53", $ & L_(i + 1) (dot.op)\
= & mat(delim: "[", dot.double(L)_i (dot.op) + dot.double(macron(G))_(1 tilde.op i) (dot.op) macron(x)_(i + 1 \, 1) + 2 dot(macron(G))_(1 tilde.op i) (dot.op) dot(macron(x))_(i + 1 \, 1) + macron(G)_(1 tilde.op i) (dot.op) macron(f)_(i + 1 \, 1) (dot.op); macron(f)_(i + 1 \, 2) (dot.op)) \,\
 & macron(G)_(1 tilde.op i + 1) (dot.op)\
= & mat(delim: "[", macron(G)_(1 tilde.op i) (dot.op), 0; 0, I_(r_(i + 1) - r_i)) macron(Q)_i^(- 1) (dot.op) macron(G)_(i + 1) (dot.op) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

#eqn("7.54", $ & L_(i + 1) (dot.op)\
= & mat(delim: "[", dot.double(L)_i (dot.op) + dot.double(macron(G))_(1 tilde.op i) (dot.op) macron(x)_(i + 1 \, 1) + 2 dot(macron(G))_(1 tilde.op i) (dot.op) dot(macron(x))_(i + 1 \, 1) + macron(G)_(1 tilde.op i) (dot.op) macron(f)_(i + 1 \, 1) (dot.op); macron(f)_(i + 1 \, 2) (dot.op)) \,\
 & macron(G)_(1 tilde.op i + 1) (dot.op)\
= & mat(delim: "[", macron(G)_(1 tilde.op i) (dot.op), 0; 0, I_(r_(i + 1) - r_i)) macron(Q)_i^(- 1) (dot.op) macron(G)_(i + 1) (dot.op) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

其中 $L_1 = macron(f)_1 (macron(x)_12^(\( 0 tilde.op 1 \)))$ 且 $macron(G)_(1 tilde.op 1) (dot.op) = macron(G)_1 (macron(x)_12^(\( 0 tilde.op 1 \)))$。

上述定理可类似证明。

== 7.3 维数递增的高阶情形

在本小节中，讨论SFS的一种广义形式，其中每个子系统均为高阶的。高阶SFS首先由Duan (2021b)考虑（另见第6章）。然而，Duan (2021b)仅考虑了具有统一维数的SFS。在本节中，假设所有子系统的维数均为递增的。

=== 7.3.1 常增益情形

特别地，我们考虑以下系统：

#eqn("7.55", $ cases(x_1^(\( m_1 \)) = f_1 (x_1^(\( 0 tilde.op m_1 - 1 \))) + G_1 x_2, x_2^(\( m_2 \)) = f_2 (x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \))) + G_2 x_3, med med med med med med med med med dots.v, x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) (x_i^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1)) + G_(n - 1) x_n, x_n^(\( m_n \)) = f_n (x_i^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n)) + G_n u) $)

其中 $x_i in bb(R)^(r_i) \, med i = 1 \, 2 \, dots.h \, n$，$u in bb(R)^m$，$G_i in bb(R)^(r_i times r_(i + 1)) \, med i = 1 \, 2 \, dots.h \, n - 1 $ 且 $G_n in bb(R)^(r_n times m)$。我们对 $x_(i + 1 \, 1) in bb(R)^(r_i)$、$x_(i + 1 \, 2) in bb(R)^(r_(i + 1) - r_i)$、$f_(i + 1 \, 1) in bb(R)^(r_i)$、$u_1 in bb(R)^(r_n)$ 和 $u_2 in bb(R)^(m - r_n)$ 采用与(7.2)–(7.4)中类似的定义。

对于系统(7.55)的第一个子系统，由 $x_12$ 和 $x_21$ 的定义可得

#eq0($ x_12^(\( m_1 \)) & = f_1 (x_12^(\( 0 tilde.op m_1 - 1 \))) + G_1 Q_1 Q_1^(- 1) x_2\
 & = f_1 (x_12^(\( 0 tilde.op m_1 - 1 \))) + mat(delim: "[", macron(G)_1, 0) mat(delim: "[", x_21; x_22)\
 & = f_1 (x_12^(\( 0 tilde.op m_1 - 1 \))) + macron(G)_1 x_21 . $)

然后，对于系统(7.55)的第二个子系统，可以得到

#eq0($ mat(delim: "[", x_21^(\( m_2 \)); x_22^(\( m_2 \))) & = Q_1^(- 1) (f_2 (x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \))) + G_2 x_3)\
 & = Q_1^(- 1) f_2 (x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \))) + Q_1^(- 1) G_2 Q_2 Q_2^(- 1) x_3\
 & = mat(delim: "[", f_21 (x_12^(\( 0 tilde.op m_1 - 1 \)) \, x_21^(\( 0 tilde.op m_2 - 1 \)) \, x_22^(\( 0 tilde.op m_2 - 1 \))); f_22 (x_12^(\( 0 tilde.op m_1 - 1 \)) \, x_21^(\( 0 tilde.op m_2 - 1 \)) \, x_22^(\( 0 tilde.op m_2 - 1 \))))\
 &  & + Q_1^(- 1) mat(delim: "[", macron(G)_2, 0) mat(delim: "[", x_31; x_32)\
 & = mat(delim: "[", f_21 (x_12^(\( 0 tilde.op m_1 - 1 \)) \, x_21^(\( 0 tilde.op m_2 - 1 \)) \, x_22^(\( 0 tilde.op m_2 - 1 \))); f_22 (x_12^(\( 0 tilde.op m_1 - 1 \)) \, x_21^(\( 0 tilde.op m_2 - 1 \)) \, x_22^(\( 0 tilde.op m_2 - 1 \)))) + Q_1^(- 1) macron(G)_2 x_31 . $)

经过 $n$ 步归纳后，系统(7.55)便可变换为

#eqn("7.56", $ cases(x_12^(\( m_1 \)) = f_1 (x_12^(\( 0 tilde.op m_1 - 1 \))) + macron(G)_1 x_21, x_21^(\( m_2 \)) = f_21 (x_12^(\( 0 tilde.op m_1 - 1 \)) \, x_21^(\( 0 tilde.op m_2 - 1 \)) \, x_22^(\( 0 tilde.op m_2 - 1 \))) + mat(delim: "[", I_(r_1), 0) Q_1^(- 1) macron(G)_2 x_31, x_22^(\( m_2 \)) = f_22 (x_12^(\( 0 tilde.op m_1 - 1 \)) \, x_21^(\( 0 tilde.op m_2 - 1 \)) \, x_22^(\( 0 tilde.op m_2 - 1 \))) + mat(delim: "[", 0, I_(r_2 - r_1)) Q_1^(- 1) macron(G)_2 x_31, med med med med med med med med med dots.v, x_(n 1)^(\( m_n \)) = f_(n 1) #scale(x: 240%, y: 240%)[\(] x_(i j)^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2) #scale(x: 240%, y: 240%)[\)] + mat(delim: "[", I_(r_(n - 1)), 0) Q_(n - 1)^(- 1) macron(G)_n u_1, x_(n 2)^(\( m_n \)) = f_(n 2) #scale(x: 240%, y: 240%)[\(] x_(i j)^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2) #scale(x: 240%, y: 240%)[\)] + mat(delim: "[", 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n u_1 .) $)

为记号方便，我们对 $j gt.eq i gt.eq 1$ 记

#eq0($ q_(i tilde.op j) = m_i + m_(i + 1) + dots.h.c + m_j . $)

此外，下文还额外使用以下记号，

#eq0($ x_(p k)^(\( 0 tilde.op q_(p tilde.op n) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = i tilde.op j) = vec(x_(i k)^(\( 0 tilde.op q_(i tilde.op n) - 1 \)), x_(i + 1 \, k)^(\( 0 tilde.op q_(i + 1 tilde.op n) - 1 \)), dots.v, x_(j k)^(\( 0 tilde.op q_(j tilde.op n) - 1 \))) \, $)

其中 $i \, j \, n$ 为满足 $n gt.eq j gt.eq i gt.eq 1 .$ 的任意整数。

基于等价形式(7.56)，可以得到高阶SFS (7.55)的HOFAS模型，其由以下定理给出。

*定理 7.5* 设假设 7.1 成立，则在下述变换下

#eqn("7.57", $ x_(i 1) & = macron(G)_(1 tilde.op i - 1)^(- 1) (x_(p 2)^(\( q_(p tilde.op i - 1) \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_(p 2)^(\( 0 tilde.op q_(p tilde.op i - 1) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))) \,\
 &  & #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n \, $)

SFS (7.56) 可等价地转化为如下 HOFAS 模型：

#eqn("7.58", $ x_(p 2)^(\( q_(p tilde.op n) \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n) = L_n (x_(p 2)^(\( 0 tilde.op q_(p tilde.op n) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) + macron(G)_(1 tilde.op n) u_1 \, $)

其中 $L_i \( dot.op \)$ 和 $macron(G)_(1 tilde.op i)$ 由下式迭代给出

#eqn("7.59", $ L_(i + 1) (dot.op) & = mat(delim: "[", L_i^(\( m_(i + 1) \)) (dot.op) + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

#eqn("7.60", $ L_(i + 1) (dot.op) & = mat(delim: "[", L_i^(\( m_(i + 1) \)) (dot.op) + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

其中 $L_1 = f_1 (x_12^(\( 0 tilde.op m_1 - 1 \)))$ 且 $macron(G)_(1 tilde.op 1) = macron(G)_1$。

上述定理的证明请参见附录 B。

=== 7.3.2 状态依赖增益的情形

与一阶和二阶 SFS 类似，我们也可以考虑如下更一般的高阶 SFS，其中 $G_i \, med i = 1 \, 2 \, dots.h \, n$ 为矩阵函数：

#eqn("7.61", $ cases(x_1^(\( m_1 \)) = f_1 (x_1^(\( 0 tilde.op m_1 - 1 \))) + G_1 (x_1^(\( 0 tilde.op m_1 - 1 \))) x_2, x_2^(\( m_2 \)) = f_2 (x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \))) + G_2 (x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \))) x_3, med med med med med med med med med dots.v, x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) (x_i^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1)), med med med med med med med med med med med med med med med + G_(n - 1) (x_i^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1)) x_n, x_n^(\( m_n \)) = f_n (x_i^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n)) + G_n (x_i^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n)) u) $)

其中 $x_i in bb(R)^(r_i) \, med i = 1 \, 2 \, dots.h \, n $ 且 $u in bb(R)^m$。此外，$f_i \( dot.op \)$ 和 $G_i \( dot.op \)$ 为充分光滑函数。在本工作中，我们假设 $r_1 lt.eq r_2 lt.eq dots.h.c lt.eq r_n lt.eq m .$ 系统 (7.61) 需要如下假设。

*假设 7.4* 对任意 $X_i in bb(R)^(pi.alt_i)$（其中 $pi.alt_i = sum_(p = 1)^(i - 1) \( m_p + 1 \) r_p$）和 $Y_i in bb(R)^(m_i r_i)$，增益矩阵函数 $G_i (X_i \, Y_i)$ 是行满秩的，即 $upright("rank") G_i (X_i \, Y_i) = r_i \, med i = 1 \, 2 \, dots.h \, n .$

由假设 7.4 可知，存在充分光滑函数 $Q_i \( dot.op \)$ 和 $macron(G)_i \( dot.op \)$（$i = 1 \, 2 \, dots.h \, n $），使得

#eq0($ G_i \( dot.op \) Q_i \( dot.op \) = mat(delim: "[", macron(G)_i \( dot.op \), 0) \, $)

其中 $Q_i \( dot.op \)$ 和 $macron(G)_i \( dot.op \)$ 非奇异。然后我们定义

#eq0($ macron(x) = [macron(x)_1^(upright(T)) quad macron(x)_2^(upright(T)) quad dots.h.c quad macron(x)_n^(upright(T))]^(upright(T)) $)

如下：

#eqn("7.62", $ cases(macron(x)_1 = x_1, macron(x)_2 = Q_1^(- 1) (x_1^(\( 0 tilde.op m_1 - 1 \))) x_2, macron(x)_3 = Q_2^(- 1) (x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \))) x_3, #h(2em) dots.v, macron(x)_n = Q_(n - 1)^(- 1) (x_i^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1)) x_n .) $)

与本章第 7.2 节中给出的推理类似，从 $macron(x)$ 到 $x$ 的逆映射可以写为

#eqn("7.63", $ cases(x_1 = macron(x)_1, x_2 = Q_1 (macron(x)_1^(\( 0 tilde.op m_1 - 1 \))) macron(x)_2 eq.delta macron(Q)_1 (macron(x)_1^(\( 0 tilde.op m_1 - 1 \))) macron(x)_2, x_3 = Q_2 (macron(x)_1^(\( 0 tilde.op m_1 \)) \, (macron(Q)_1 (macron(x)_1^(\( 0 tilde.op m_1 - 1 \))) macron(x)_2)^(\( 0 tilde.op m_2 - 1 \))) macron(x)_3, #h(2em) eq.delta macron(Q)_2 (macron(x)_1^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_2^(\( 0 tilde.op m_2 - 1 \))) macron(x)_3, #h(2em) dots.v, x_n = Q_(n - 1) ((macron(Q)_(i - 1) macron(x)_i)^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1)) macron(x)_n, #h(2em) eq.delta macron(Q)_(n - 1) (macron(x)_i^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n - 1)) macron(x)_n .) $)

进一步，定义 $macron(x)_(i 1)$、$macron(x)_(i 2)$ 和 $macron(u)_1$ 如下：

#eq0( $ cases(macron(x)_(i 1) = mat(delim: "[", I_(r_(i - 1)), 0) macron(x)_i \, med i = 2 \, 3 \, dots.h \, n, macron(x)_(i 2) = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(x)_i \, med i = 2 \, 3 \, dots.h \, n, macron(u)_1 = mat(delim: "[", I_(r_n), 0) macron(Q)_n^(- 1) u .) $)

记

#eq0($ macron(f)_1 = f_1 \, $)

以及

#eqn("7.64", $ macron(f)_(i 1) & = mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) (- sum_(k = 1)^(m_i) C_(m_i)^k macron(Q)_(i - 1)^(\( k \)) macron(x)_i^(\( m_i - k \)) + f_i) \,\
macron(f)_(i 2) & = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) (- sum_(k = 1)^(m_i) C_(m_i)^k macron(Q)_(i - 1)^(\( k \)) macron(x)_i^(\( m_i - k \)) + f_i) \,\
 & #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n \, $)

#eqn("7.65", $ macron(f)_(i 1) & = mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) (- sum_(k = 1)^(m_i) C_(m_i)^k macron(Q)_(i - 1)^(\( k \)) macron(x)_i^(\( m_i - k \)) + f_i) \,\
macron(f)_(i 2) & = mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) (- sum_(k = 1)^(m_i) C_(m_i)^k macron(Q)_(i - 1)^(\( k \)) macron(x)_i^(\( m_i - k \)) + f_i) \,\
 & #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n \, $)

其中 $C_(m_i)^k \,$$i = 2 \, 3 \, dots.h \, n $ 为二项式系数。同时，为记号方便，我们还定义 $macron(x)_12 = macron(x)_1 .$

对于系统 (7.61) 的第一个子系统，首先由 $macron(x)_12$ 和 $macron(x)_21$ 的定义可得

#eq0($ macron(x)_12^(\( m_1 \)) & = macron(f)_1 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \))) + G_1 (x_1^(\( 0 tilde.op m_1 - 1 \))) macron(Q)_1 macron(Q)_1^(- 1) x_2\
 & = macron(f)_1 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \))) + mat(delim: "[", macron(G)_1 (macron(x)_1^(\( 0 tilde.op m_1 - 1 \))), 0) macron(x)_2\
 & = macron(f)_1 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \))) + macron(G)_1 (macron(x)_1^(\( 0 tilde.op m_1 - 1 \))) macron(x)_21 . $)

然后，对于系统 (7.61) 的第二个子系统，可以得到

#eq0($ mat(delim: "[", macron(x)_21^(\( m_2 \)); macron(x)_22^(\( m_2 \))) & = macron(Q)_1^(- 1) (- sum_(k = 1)^(m_2) C_(m_2)^k macron(Q)_1^(\( k \)) macron(x)_2^(\( m_2 - k \)) \
 & quad + f_2 (x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \))))\
 & quad + macron(Q)_1^(- 1) G_2 (x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \))) macron(Q)_2 macron(Q)_2^(- 1) x_3\
 & = mat(delim: "[", macron(f)_21 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))); macron(f)_22 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))))\
 & quad + macron(Q)_1^(- 1) mat(delim: "[", macron(G)_2 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))), 0) macron(x)_3\
 & = mat(delim: "[", macron(f)_21 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))); macron(f)_22 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))))\
 & quad + macron(Q)_1^(- 1) macron(G)_2 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))) macron(x)_31 . $)

经过 $n$ 步归纳后，系统 (7.61) 便可转化为

#eqn("7.66", $ cases(macron(x)_12^(\( m_1 \)) = macron(f)_1 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \))) + macron(G)_1 (macron(x)_1^(\( 0 tilde.op m_1 - 1 \))) macron(x)_21, macron(x)_21^(\( m_2 \)) = macron(f)_21 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))), quad quad + mat(delim: "[", I_(r_1), 0) macron(Q)_1^(- 1) macron(G)_2 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))) macron(x)_31, macron(x)_22^(\( m_2 \)) = macron(f)_22 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))), quad quad + mat(delim: "[", 0, I_(r_2 - r_1)) macron(Q)_1^(- 1) macron(G)_2 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)) \, macron(x)_21^(\( 0 tilde.op m_2 - 1 \)) \, macron(x)_22^(\( 0 tilde.op m_2 - 1 \))) macron(x)_31, quad quad quad quad dots.v, macron(x)_(n 1)^(\( m_n \)) = macron(f)_(n 1) (macron(x)_(i j)^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2)), quad quad + mat(delim: "[", I_(r_(n - 1)), 0) macron(Q)_(n - 1)^(- 1) macron(G)_n (macron(x)_(i j)^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2)) macron(u)_1, macron(x)_(n 2)^(\( m_n \)) = macron(f)_(n 2) (macron(x)_(i j)^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2)), quad quad + mat(delim: "[", 0, I_(r_n - r_(n - 1))) macron(Q)_(n - 1)^(- 1) macron(G)_n (macron(x)_(i j)^(\( 0 tilde.op m_i - 1 \)) #scale(x: 180%, y: 180%)[|]_(i = 1 tilde.op n \, j = 1 tilde.op 2)) macron(u)_1) $)

其中 $macron(f)_1 = f_1 $，并且对于 $i = 2 \, 3 \, dots.h \, n \,$

#eqn("7.67", $ macron(f)_(i 1) &= mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) \
 &quad times (- sum_(k = 1)^(m_i) C_(m_i)^k macron(Q)_(i - 1)^(\( k \)) macron(x)_i^(\( m_i - k \)) + f_i) \,\
macron(f)_(i 2) &= mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) \
 &quad times (- sum_(k = 1)^(m_i) C_(m_i)^k macron(Q)_(i - 1)^(\( k \)) macron(x)_i^(\( m_i - k \)) + f_i) \, $)

#eqn("7.68", $ macron(f)_(i 1) &= mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) \
 &quad times (- sum_(k = 1)^(m_i) C_(m_i)^k macron(Q)_(i - 1)^(\( k \)) macron(x)_i^(\( m_i - k \)) + f_i) \,\
macron(f)_(i 2) &= mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) \
 &quad times (- sum_(k = 1)^(m_i) C_(m_i)^k macron(Q)_(i - 1)^(\( k \)) macron(x)_i^(\( m_i - k \)) + f_i) \, $)

其中 $C$ 为由下式定义的二项式系数

#eq0($ C_(m_i)^k = frac(m_i !, \( m_i - k \) ! k !) . $)

基于等价系统 (7.66)，对于系统 (7.61) 可以得到以下结果。

*定理 7.6* 设假设 7.4 成立，则在变换

#eqn("7.69", $ macron(x)_(i 1) & = macron(G)_(1 tilde.op i - 1)^(- 1) (macron(x)_(p 2)^(\( q_(p tilde.op i - 1) \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (macron(x)_(p 2)^(\( 0 tilde.op q_(p tilde.op i - 1) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))) \,\
 &  & #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n \, $)

SFS (7.66) 可以等价地转化为以下 HOFAS 模型：

#eqn("7.70", $ macron(x)_(p 2)^(\( q_(p tilde.op n) \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n) = L_n (dot.op) + macron(G)_(1 tilde.op n) (dot.op) u_1 \, $)

其中 $L_i \( dot.op \)$ 和 $macron(G)_(1 tilde.op i) \( dot.op \)$ 由下式迭代给出

#eqn("7.71", $ & L_(i + 1) (dot.op)\
= & mat(delim: "[", L_i^(\( m_(i + 1) \)) (dot.op) + sum_(k = 1)^(m_(i + 1)) C_(m_(i + 1))^k (dot.op) macron(G)_(1 tilde.op i)^(\( k \)) (dot.op) macron(x)_(i 1)^(\( m_(i + 1) - k \)) + macron(G)_(1 tilde.op i) (dot.op) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
 & macron(G)_(1 tilde.op i + 1) (dot.op)\
= & mat(delim: "[", macron(G)_(1 tilde.op i) (dot.op), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) (dot.op) macron(G)_(i + 1) (dot.op) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

#eqn("7.72", $ & L_(i + 1) (dot.op)\
= & mat(delim: "[", L_i^(\( m_(i + 1) \)) (dot.op) + sum_(k = 1)^(m_(i + 1)) C_(m_(i + 1))^k (dot.op) macron(G)_(1 tilde.op i)^(\( k \)) (dot.op) macron(x)_(i 1)^(\( m_(i + 1) - k \)) + macron(G)_(1 tilde.op i) (dot.op) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
 & macron(G)_(1 tilde.op i + 1) (dot.op)\
= & mat(delim: "[", macron(G)_(1 tilde.op i) (dot.op), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) (dot.op) macron(G)_(i + 1) (dot.op) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

其中 $L_1 = macron(f)_1 (macron(x)_12^(\( 0 tilde.op m_1 - 1 \)))$ 且 $macron(G)_(1 tilde.op 1) = macron(G)_1 (macron(x)_1^(\( 0 tilde.op m_1 - 1 \)))$。

同样，该定理可以类似地证明。

*注 7.3* 与 (7.29) 不同，映射 (7.62) 不是从 $x$ 到 $macron(x)$ 的微分同胚，因为它不是一一对应的。然而，可以验证，如果在控制器 $u_1$ 下系统 (7.70) 被镇定，则系统 (7.61) 也被镇定。因此，HOFAS 模型 (7.70) 适用于系统 (7.61) 的控制。

== 7.4 例

在本节中，我们提供两个数值例子来说明结果的有效性。

=== 7.4.1 例 1

考虑以下一阶系统：

#eqn("7.73", $ cases(dot(x)_1 = 0.1 x_1 + mat(delim: "[", 1, 1) x_2, dot(x)_2 = x_1 x_2 + mat(delim: "[", 0, 1, 1; 1, 2, 2) u) $)

其中

#eq0($ x = mat(delim: "[", x_1; x_2) in bb(R)^3 \, thin x_2 = mat(delim: "[", x_(2 a); x_(2 b)) in bb(R)^2 \, thin u = mat(delim: "[", u_a; u_b; u_c) in bb(R)^3 $)

是状态和控制输入。

显然，系统 (7.73) 是一个维数递增的一阶 SFS。具体地，我们有 $r_1 = 1 \,$$r_2 = 2 $ 且 $m = 3$。注意到

#eq0($ G_1 = mat(delim: "[", 1, 1) \, thin G_2 = mat(delim: "[", 0, 1, 1; 1, 2, 2) \, $)

我们可以得到

#eq0($ Q_1 = mat(delim: "[", 1, - 1; 0, 1) \, thin Q_2 = mat(delim: "[", 1, 0, 0; 0, 1, - 1; 0, 0, 1) \, $)

这给出

#eq0($ macron(G)_1 = 1 \, thin macron(G)_2 = mat(delim: "[", 0, 1; 1, 2) . $)

进一步注意到

#eq0($ f_1 (x_1) = 0.1 x_1 \, thin f_2 (x_1 \, x_2) = x_1 x_2 \, $)

根据(7.2)–(7.4)，我们可以得到

#eqn("7.74", $ mat(delim: "[", x_(2 \, 1); x_(2 \, 2)) & = Q_1^(- 1) x_2 = mat(delim: "[", 1, 1; 0, 1) mat(delim: "[", x_(2 a); x_(2 b)) \,\
mat(delim: "[", u_1; u_2) & = Q_2^(- 1) u = mat(delim: "[", 1, 0, 0; 0, 1, 1; 0, 0, 1) mat(delim: "[", u_a; u_b; u_c) \, $)

#eqn("7.75", $ mat(delim: "[", x_(2 \, 1); x_(2 \, 2)) & = Q_1^(- 1) x_2 = mat(delim: "[", 1, 1; 0, 1) mat(delim: "[", x_(2 a); x_(2 b)) \,\
mat(delim: "[", u_1; u_2) & = Q_2^(- 1) u = mat(delim: "[", 1, 0, 0; 0, 1, 1; 0, 0, 1) mat(delim: "[", u_a; u_b; u_c) \, $)

以及

#eqn("7.76", $ mat(delim: "[", f_(2 \, 1) \( x_1 \, x_(2 \, 1) \); f_(2 \, 2) \( x_1 \, x_(2 \, 2) \)) & = Q_1^(- 1) f_2 \( x_1 \, x_2 \)\
 & = mat(delim: "[", 1, 1; 0, 1) x_1 mat(delim: "[", x_(2 a); x_(2 b))\
 & = mat(delim: "[", x_1 x_(2 \, 1); x_1 x_(2 \, 2)) . $)

进一步，由(7.10)和(7.11)，我们得到

#eqn("7.77", $ L_2 (x_12^((0 tilde.op 1)) \, x_21 \, x_(2 \, 2)) & = mat(delim: "[", dot(L)_1 \( x_12 \) + macron(G)_(1 tilde.op 1) f_(2 \, 1) \( x_1 \, x_(2 \, 1) \); f_(2 \, 2) \( x_1 \, x_(2 \, 2) \))\
 & = mat(delim: "[", dot(f)_1 \( x_12 \) + x_1 x_(2 \, 1); x_1 x_(2 \, 2))\
 & = mat(delim: "[", 0.1 dot(x)_12 + x_12 x_(2 \, 1); x_12 x_(2 \, 2)) \, $)

以及

#eq0($ macron(G)_(1 tilde.op 2) & = mat(delim: "[", macron(G)_(1 tilde.op 1), 0; 0, I_(r_2 - r_1)) Q_1^(- 1) macron(G)_2\
 & = mat(delim: "[", 1, 0; 0, 1) mat(delim: "[", 1, 1; 0, 1) mat(delim: "[", 0, 1; 1, 2)\
 & = mat(delim: "[", 1, 3; 1, 2) . $)

因此，由定理 7.1 可知，所需的变换为

#eqn("7.78", $ cases(x_1 = x_12, x_2 = mat(delim: "[", dot(x)_12 - 0.1 x_12 - x_22; x_22)) $)

在该变换下，系统(7.73)等价地变换为如下多阶全驱系统：

#eqn("7.79", $ mat(delim: "[", dot.double(x)_12; dot(x)_22) = mat(delim: "[", 0.1 dot(x)_12 + x_12 x_21; x_12 x_22) + mat(delim: "[", 1, 3; 1, 2) u_1 . $)

然后，我们可以为全驱系统(7.79)设计如下控制器：

#eqn("7.80", $ u_1 & = mat(delim: "[", 1, 3; 1, 2)^(- 1) mat(delim: "[", - 2.1 dot(x)_12 - x_12 - x_12 x_21; - x_12 x_22 - x_22)\
 & = mat(delim: "[", 4.2 dot(x)_12 + 2 x_12 + 2 x_12 x_21 - 3 x_12 x_22 - 3 x_22; - 2.1 dot(x)_12 - x_12 - x_12 x_21 + x_12 x_22 + x_22) . $)

相应地，由(7.80)可知，原系统(7.73)的控制器由下式给出：

#eqn("7.81", $ mat(delim: "[", u_a; u_b; u_c) & = mat(delim: "[", 1, 0, 0; 0, 1, - 1; 0, 0, 1) mat(delim: "[", u_1; u_2)\
 & = mat(delim: "[", 1, 0, 0; 0, 1, - 1; 0, 0, 1) mat(delim: "[", 4.2 dot(x)_12 + 2 x_12 + 2 x_12 x_21 - 3 x_12 x_22 - 3 x_22; - 2.1 dot(x)_12 - x_12 - x_12 x_21 + x_12 x_22 + x_22; u_2)\
 & = mat(delim: "[", 4.2 dot(x)_12 + 2 x_12 + 2 x_12 x_21 - 3 x_12 x_22 - 3 x_22; - 2.1 dot(x)_12 - x_12 - x_12 x_21 + x_12 x_22 + x_22 - u_2; u_2)\
 & = mat(delim: "[", 2.42 x_1 + 4.2 x_(2 a) + 1.2 x_(2 b) + 2 x_1 x_(2 a) - x_1 x_(2 b); - 1.21 x_1 - 2.1 x_(2 a) - 1.1 x_(2 b) - x_1 x_(2 a) - u_2; u_2) \, $)

其中 $u_2$ 是任意选取的参数，通常可以选取为零。

全驱系统(7.79)在控制器(7.80)作用下的闭环系统显然由下式给出：

#eq0( $ cases(dot.double(x)_12 + 2 dot(x)_12 + x_12 = 0, dot(x)_22 + x_22 = 0) $)

其具有闭环极点集合 $- 1 \, - 1 \, - 1$。

进一步，利用变换(7.74)，原系统在控制器(7.81)作用下的闭环系统由下式给出：

#eq0($ mat(delim: "[", dot(x)_1; dot(x)_(2 a); dot(x)_(2 b)) = mat(delim: "[", 0.1, 1, 1; - 1.21, - 2.1, - 1.1; 0, 0, - 1) mat(delim: "[", x_1; x_(2 a); x_(2 b)) . $)

选取 $u_2 = 0 $，并选取原系统(7.73)的初始值为

#eq0($ x_1 (0) = - 2 \, thin x_2 (0) = mat(delim: "[", - 2, 4)^(upright(T)) \, $)

其对应于全驱系统(7.79)的

#eq0($ x_12 (0) = - 2 \, thin dot(x)_12 (0) = 1.8 \, thin x_22 (0) = 4 . $)

然后，仿真结果如图 7.1 所示，其表明 $x_1$ 和 $x_2$ 平滑地收敛到原点，调节时间约为 6 s，且控制输入的绝对值均低于 8。因此，全驱系统方法的有效性得到了很好的说明。

=== 7.4.2 例 2

考虑如下二阶系统：

#eqn("7.82", $ cases(dot.double(x)_1 = dot(x)_1 sin x_1 + mat(delim: "[", 2, 3) x_2, dot.double(x)_2 = dot(x)_2 sin x_1^2 + mat(delim: "[", 0, 1, 2; 3, 2, 1) u) $)

其中

#eq0($ x = mat(delim: "[", x_1; dot(x)_1; x_2; dot(x)_2) in bb(R)^6 \, thin x_2 = mat(delim: "[", x_(2 a); x_(2 b)) in bb(R)^2 \, thin u = mat(delim: "[", u_a; u_b; u_c) in bb(R)^3 $)

是状态和控制输入。

显然，系统 (7.82) 是一个维数递增的二阶 SFS。具体而言，我们有 $r_1 = 1 \,$$r_2 = 2 $ 且 $m = 3$。注意到

#eq0($ G_1 = mat(delim: "[", 2, 3) \, thin G_2 = mat(delim: "[", 0, 1, 2; 3, 2, 1) \, $)

我们可得

#eq0($ Q_1 = mat(delim: "[", 1, - 3 / 2; 0, 1) \, thin Q_2 = mat(delim: "[", 1, 0, 1; 0, 1, - 2; 0, 0, 1) \, $)

#fig("figures/fig_7_1.svg", [图 7.1　例 1 的仿真结果])

由此得到

#eq0($ macron(G)_1 = 2 \, thin macron(G)_2 = mat(delim: "[", 0, 1; 3, 2) . $)

进一步注意到

#eq0($ f_1 (x_1 \, dot(x)_1) = dot(x)_1 sin x_1 \, thin f_2 (x_1 \, dot(x)_2) = dot(x)_2 sin x_1^2 \, $)

根据 (7.2)–(7.4)，我们可得

#eqn("7.83", $ mat(delim: "[", x_(2 \, 1); x_(2 \, 2)) & = Q_1^(- 1) x_2 = 1 / 2 mat(delim: "[", 2, 3; 0, 2) mat(delim: "[", x_(2 a); x_(2 b)) \,\
mat(delim: "[", u_1; u_2) & = Q_2^(- 1) u = mat(delim: "[", 1, 0, - 1; 0, 1, 2; 0, 0, 1) mat(delim: "[", u_a; u_b; u_c) \, $)

#eqn("7.84", $ mat(delim: "[", x_(2 \, 1); x_(2 \, 2)) & = Q_1^(- 1) x_2 = 1 / 2 mat(delim: "[", 2, 3; 0, 2) mat(delim: "[", x_(2 a); x_(2 b)) \,\
mat(delim: "[", u_1; u_2) & = Q_2^(- 1) u = mat(delim: "[", 1, 0, - 1; 0, 1, 2; 0, 0, 1) mat(delim: "[", u_a; u_b; u_c) \, $)

以及

#eqn("7.85", $ mat(delim: "[", f_(2 \, 1) \( x_1 \, x_(2 \, 1) \); f_(2 \, 2) \( x_1 \, x_(2 \, 2) \)) & = Q_1^(- 1) f_2 (dot(x)_2)\
 & = 1 / 2 sin x_1^2 mat(delim: "[", 2, 3; 0, 2) mat(delim: "[", dot(x)_(2 a); dot(x)_(2 b))\
 & = sin x_1^2 mat(delim: "[", dot(x)_(2 \, 1); dot(x)_(2 \, 2))\
 & = mat(delim: "[", dot(x)_21 sin x_12^2; dot(x)_22 sin x_12^2) . $)

进一步，由 (7.41) 和 (7.42)，我们得到

#eqn("7.86", $ &  & L_2 (x_12^((0 tilde.op 3)) \, dot(x)_21 \, dot(x)_(2 \, 2))\
 & = mat(delim: "[", dot.double(L)_1 + macron(G)_(1 tilde.op 1) f_(2 \, 1); f_(2 \, 2))\
 & = mat(delim: "[", dot.double(f)_1 (x_1 \, dot(x)_1) + 2 dot(x)_21 sin x_12^2; dot(x)_22 sin x_12^2)\
 & = mat(delim: "[", x_12^((3)) sin x_12 + 3 dot(x)_12 dot.double(x)_12 cos x_12 - dot(x)_12^3 sin x_12 + 2 dot(x)_21 sin x_12^2; dot(x)_22 sin x_12^2) \, $)

以及

#eqn("7.87", $ macron(G)_(1 tilde.op 2) & = mat(delim: "[", macron(G)_(1 tilde.op 1), 0; 0, I_(r_2 - r_1)) Q_1^(- 1) macron(G)_2\
 & = mat(delim: "[", 2, 0; 0, 1) mat(delim: "[", 1, 3 / 2; 0, 1) mat(delim: "[", 0, 1; 3, 2)\
 & = mat(delim: "[", 9, 8; 3, 2) . $)

因此，由定理 7.3 可知，所需变换为

#eqn("7.88", $ cases(x_1 = x_12, x_2 = mat(delim: "[", 0.5 dot.double(x)_12 - 0.5 dot(x)_12 sin x_12 - 1.5 x_22; x_22)) $)

在该变换下，系统 (7.82) 等价变换为如下多阶 FAS：

#eqn("7.89", $ mat(delim: "[", x_12^(\( 4 \)); dot.double(x)_22) = mat(delim: "[", L_21 (x_12^((0 tilde.op 3)) \, dot(x)_21); dot(x)_22 sin x_12^2) + mat(delim: "[", 9, 8; 3, 2) u_1 \, $)

其中

#eq0($ L_21 (x_12^((0 tilde.op 3)) \, dot(x)_21) = x_12^((3)) sin x_12 + 3 dot(x)_12 dot.double(x)_12 cos x_12 - dot(x)_12^3 sin x_12 + 2 dot(x)_21 sin x_12^2 . $)

然后，我们可以为 FAS (7.89) 设计如下控制器：

#eqn("7.90", $ u_1 = & - mat(delim: "[", 9, 8; 3, 2)^(- 1) mat(delim: "[", L_21 (x_12^((0 tilde.op 3)) \, dot(x)_21) + 6 x_12^(\( 3 \)) + 18 dot.double(x)_12 + 24 dot(x)_12 + 16 x_12; dot(x)_22 sin x_12^2 + 2 dot(x)_22 + x_22)\
 & #h(-1em) #h(-1em) #h(-1em) #h(-1em) #h(-1em) eq.delta mat(delim: "[", u_11; u_12) \, $)

其中

#eqn("7.91", $ u_11 & = 1 / 3 L_21 (x_12^((0 tilde.op 3)) \, dot(x)_21) + 2 x_12^(\( 3 \)) + 6 dot.double(x)_12 + 8 dot(x)_12 + 16 / 3 x_12\
 &  & - 4 / 3 dot(x)_22 sin x_12^2 - 8 / 3 dot(x)_22 - 4 / 3 x_22 \,\
u_12 & = - 0.5 L_21 (x_12^((0 tilde.op 3)) \, dot(x)_21) - 3 x_12^(\( 3 \)) - 9 dot.double(x)_12 - 12 dot(x)_12 - 8 x_12\
 &  & + 1.5 dot(x)_22 sin x_12^2 + 3 dot(x)_22 + 1.5 x_22 . $)

#eqn("7.92", $ u_11 & = 1 / 3 L_21 (x_12^((0 tilde.op 3)) \, dot(x)_21) + 2 x_12^(\( 3 \)) + 6 dot.double(x)_12 + 8 dot(x)_12 + 16 / 3 x_12\
 &  & - 4 / 3 dot(x)_22 sin x_12^2 - 8 / 3 dot(x)_22 - 4 / 3 x_22 \,\
u_12 & = - 0.5 L_21 (x_12^((0 tilde.op 3)) \, dot(x)_21) - 3 x_12^(\( 3 \)) - 9 dot.double(x)_12 - 12 dot(x)_12 - 8 x_12\
 &  & + 1.5 dot(x)_22 sin x_12^2 + 3 dot(x)_22 + 1.5 x_22 . $)

相应地，由 (7.80) 可知，原系统 (7.73) 的控制器由下式给出

#eqn("7.93", $ mat(delim: "[", u_a; u_b; u_c) & = mat(delim: "[", 1, 0, 1; 0, 1, - 2; 0, 0, 1) mat(delim: "[", u_1; u_2)\
 & = mat(delim: "[", 1, 0, 1; 0, 1, - 2; 0, 0, 1) mat(delim: "[", u_11; u_12; u_2)\
 & = mat(delim: "[", u_11 + u_2; u_12 - 2 u_2; u_2) \, $)

其中 $u_11$ 和 $u_12$ 由 (7.91) 和 (7.92) 给出，而 $u_2$ 是一个可任意选择的参数，通常可以选为零。

在控制器 (7.90)–(7.92) 作用下，FAS (7.89) 的闭环系统显然由下式给出

#eq0( $ cases(x_12^(\( 4 \)) + 6 x_12^(\( 3 \)) + 18 dot.double(x)_12 + 24 dot(x)_12 + 16 x_12 = 0, dot.double(x)_22 + 2 dot(x)_22 + x_22 = 0) $)

其闭环极点集合为 $- 1 \, - 1 \, - 1 plus.minus upright(i) \, - 2 plus.minus upright(2 i)$。

进一步，利用变换 (7.83)，原系统 (7.82) 在控制器 (7.93) 作用下的闭环系统由下式给出

#eq0($ mat(delim: "[", dot.double(x)_1; dot.double(x)_(2 a); dot.double(x)_(2 b)) = mat(delim: "[", dot(x)_1 sin x_1 + 2 x_(2 a) + 3 x_(2 b); zeta (x_1^((0 tilde.op 1)) \, x_(2 a)^((0 tilde.op 1)) \, x_(2 b)^((0 tilde.op 1))); - 2 dot(x)_(2 b) - x_(2 b)) \, $)

其中

#eq0($ zeta (x_1^((0 tilde.op 1)) \, x_(2 a)^((0 tilde.op 1)) \, x_(2 b)^((0 tilde.op 1))) = alpha (x_1^((0 tilde.op 1))) \
 + beta (x_1^((0 tilde.op 1)) \, x_(2 a)^((0 tilde.op 1))) + gamma (x_1^((0 tilde.op 1)) \, x_(2 b)^((0 tilde.op 1))) \, $)

且

#eq0($ alpha (x_1^((0 tilde.op 1))) & = - 0.5 dot(x)_1 sin^3 x_1 - 2 dot(x)_1^2 sin x_1 cos x_1 + 0.5 dot(x)_1^3 sin x_1\
 & quad - 3 dot(x)_1 sin^2 x_1 - 3 dot(x)_1^2 cos x_1 - 9 dot(x)_1 sin x_1 \
 & quad - 12 dot(x)_1 - 8 x_1 \,\
beta (x_1^((0 tilde.op 1)) \, x_(2 a)^((0 tilde.op 1))) & = - x_(2 a) sin^2 x_1 - dot(x)_(2 a) sin x_1 \
 & quad - 3 dot(x)_1 x_(2 a) cos x_1 - 6 x_(2 a) sin x_1 - 6 dot(x)_(2 a) - 18 x_(2 a) \,\
gamma (x_1^((0 tilde.op 1)) \, x_(2 b)^((0 tilde.op 1))) & = - 1.5 x_(2 b) sin^2 x_1 - 1.5 dot(x)_(2 b) sin x_1\
 & quad - 4.5 dot(x)_1 x_(2 b) cos x_1 - 9 x_(2 b) sin x_1 - 6 dot(x)_(2 b) - 25.5 x_(2 b) . $)

选择 $u_2 = 0 $，并取 FAS (7.89) 的初值为

#eq0($ x_12^((0 tilde.op 3)) (0) = mat(delim: "[", 0.5, - 0.5, 0, 0)^(upright(T)) \, thin x_22 (0) = 1 \, thin dot(x)_22 (0) = 0 \, $)

其对应于原系统 (7.82) 的

#eq0($ x_1^((0 tilde.op 1)) (0) = mat(delim: "[", 0.5, - 0.5)^(upright(T)) \, thin x_2 (0) = mat(delim: "[", - 1.38, 1)^(upright(T)) \, thin dot(x)_2 (0) = mat(delim: "[", - 0.11, 0)^(upright(T)) . $)

仿真结果如图 7.2 和图 7.3 所示，结果表明所有状态均平滑收敛到原点，调节时间约为 6 s，且控制输入的绝对值均低于 6。

== 7.5 注记与参考文献

SFSs 是指由多个子系统以三角结构组成的动态系统。多年来，SFS 的控制已被广泛研究，并取得了大量有意义的成果，仅举几例，Krstic and Bement (2006)、Pan and Basar (1998)、Bekiaris-Liberis and Krstic (2010) 以及 Li et al. (2020, 2021)。处理此类系统控制问题最常用的方法之一就是著名的反步法。

反步技术于 20 世纪 90 年代由 Petar V. Kokotovick、Miroslav Krstic 等人开创，最初旨在为 SFS 构造镇定控制 (Kokotovic, 1992; Krstic et al., 1995)。其基本思想是从已经稳定的第一个子系统开始设计过程，然后迭代地推导新的控制器，以逐步镇定后续子系统，直到实现对最终外部层面的控制。尽管该方法假设子系统具有一致的维数（即 $x_i \, med i = 1 \, 2 \, dots.h \, n$），但实际系统往往具有非一致或不同的维数。例子包括过驱动系统级联 (Meunier et al., 2009) 或欠驱动系统 (Olfati-Saber, 2000)。考虑具有非一致维数的 SFS 能够发展更一般的理论，将一致情形作为特例涵盖在内。然而，通过传统反步方法为具有非一致维数的 SFS 设计控制器被证明是困难的，甚至可能是不可行的。因此，处理子系统具有非一致维数的更一般情形需要创新方法。

#fig("figures/fig_7_2.svg", [图 7.2　状态响应，例 2])

#fig("figures/fig_7_3.svg", [图 7.3　控制输入，例 2])

幸运的是，在全驱系统方法的背景下，已有有效方法可用于处理控制问题，该方法最初在一系列论文中提出（Duan, 2021a, 2021b, 2023b）。HOFAS 方法通过将系统转化为 HOFAS 模型，为处理控制问题提供了独特视角，从而可以直接推导出指数镇定控制器。Duan 已证明，几乎所有能控系统，无论其是线性还是非线性、时不变还是时变，都可以转化为 HOFAS。高阶全驱系统理论开辟了控制理论的新途径，并引起了学者的广泛研究关注，他们已在该领域取得了大量成果（Zhang et al., 2022a; Yu et al., 2024a; Meng et al., 2022; Dong et al., 2023; Cai et al., 2023b, 2023d; Gu & Wang, 2022; Zhang et al., 2023c, 2022b; Wu et al., 2022）。

本章研究维数扩张的严格反馈系统的控制问题，引入为此类系统量身定制的 HOFAS 模型，以便直接推导指数镇定控制器。据我们所知，本工作是关于维数递增的严格反馈系统控制的少数早期研究之一。本研究的贡献可分为两个主要方面。

首先，我们基于先前将各种严格反馈系统转化为 FAS 模型的工作（Duan, 2021b），提出专门针对维数递增的严格反馈系统的 HOFAS 模型。虽然先前的研究（Duan, 2021b）主要处理子系统维数保持不变的场景，但我们将这些发现扩展到更复杂的情形，即维数扩张的严格反馈系统。所采用的一项关键技术是基于这些递增维数对变量进行分解。此外，现有文献通常关注一阶严格反馈系统，而我们拓宽了范围，将二阶及高阶严格反馈系统纳入其中，从而增强了方法的通用性。

其次，我们处理与呈现维数递增的严格反馈系统相关的控制问题。利用为此类系统量身定制的 FAS 模型，我们直接推导出镇定控制器。与使用反步法设计的控制器相比，我们的控制器的一个显著优势在于所得到的闭环系统具有线性时不变性。这一特性凸显了 HOFAS 方法在应对更复杂严格反馈系统所带来的控制挑战方面的有效性。

开放获取 本章依据知识共享署名 4.0 国际许可协议 (http://creativecommons.org/licenses/by/4.0/) 的条款授权，该协议允许以任何媒介或格式使用、共享、改编、分发和复制，只要您适当注明原作者和来源、提供知识共享许可协议的链接，并说明是否作了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议之内，除非在材料的署名行中另有说明。如果某材料未包含在本章的知识共享许可协议之内，且您的预期使用不被法定法规允许或超出许可的使用范围，则您需要直接向版权持有人获得许可。
