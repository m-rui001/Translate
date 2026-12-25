#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 附录 B　部分定理的证明

== B.1 定理 2.3 的证明

定义两个矩阵算子为

#eqn("B.1", $ cases(Pi [H (t)] eq.delta A (t) H (t) - frac(upright(d), upright(d) t) H (t), Xi [H (t)] eq.delta H (t) A (t) + frac(upright(d), upright(d) t) H (t)) $)

其中 $H (t)$ 为任意解析矩阵，并记

#eq0($ Pi^n [H (t)] & eq.delta & underbrace(Pi Pi dots.h.c Pi, upright("n times")) [H (t)] \,\
Xi^n [H (t)] & eq.delta & underbrace(Xi Xi dots.h.c Xi, upright("n times")) [H (t)] \, n gt.eq 1 \, $)

且默认地，

#eq0($ Xi^0 [H (t)] = Pi^0 [H (t)] = H (t) . $)

采用上述记号，我们有如下命题 (Mutoh & Nakada, 2009)。

*命题 B.1* 对于由 (B.1) 定义的两个矩阵算子，以下关系成立：

#eqn("B.2", $ Xi^k [macron(q)_(i \, mu_i - 1)^(upright(T))] b_j = &  & macron(q)_(i \, mu_i - 1)^(upright(T)) Pi^k [b_j] \,\
i \, j = &  & 1 \, 2 \, dots.h \, r \, k = 0 \, 1 \, dots.h \, mu_i - 1 . $)

借助上述命题，我们可以进一步给出以下结果。© 编辑（如适用）与作者 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6 421

*命题 B.2* 设假设 2.5 满足，且

#eq0($ mu_1 gt.eq mu_2 gt.eq dots.h.c gt.eq mu_r gt.eq 1 . $)

则

#eqn("B.3", $ macron(q)_(i \, mu_i - 1)^(upright(T)) Pi^k [b_i] = Xi^k [macron(q)_(i \, mu_i - 1)^(upright(T))] b_i = 0 \, k = 0 \, 1 \, dots.h \, mu_i - 2 \, $)

且

#eqn("B.4", $ macron(q)_(i \, mu_i - 1)^(upright(T)) Pi^(mu_i - 1) [b_j] = Xi^(mu_i - 1) [macron(q)_(i \, mu_i - 1)^(upright(T))] b_j = cases(delim: "{", 1 \, & i = j, 0 \, & i > j, X_(i j) \, & i < j \,) $)

其中 $X_(i j)$ 是唯一确定的时间函数。

*证明* 注意到 $macron(Q) (t)$ 和 $macron(Q)^(- 1) (t) $ 的表达式，我们有

#eq0($ &  & macron(Q)^(- 1) \( t \) macron(Q) \( t \)\
= &  & mat(delim: "[", macron(q)_10^(upright(T)); dots.v; macron(q)_(1 \, mu_1 - 1)^(upright(T)); dots.v; macron(q)_(r 0)^(upright(T)); dots.v; macron(q)_(r \, mu_r - 1)^(upright(T))) mat(delim: "[", macron(q)_1^1, dots.h.c, macron(q)_(mu_1)^1, dots.h.c, macron(q)_1^r, dots.h.c, macron(q)_(mu_r)^r)\
= &  & mat(delim: "[", macron(q)_10^(upright(T)) macron(q)_1^1, dots.h.c, macron(q)_10^(upright(T)) macron(q)_(mu_1)^1, dots.h.c, macron(q)_10^(upright(T)) macron(q)_1^r, dots.h.c, macron(q)_10^(upright(T)) macron(q)_(mu_r)^r; dots.v, dots.down, dots.v, dots.down, dots.v, dots.down, dots.v; macron(q)_(1 \, mu_1 - 1)^(upright(T)) macron(q)_1^1, dots.h.c, macron(q)_(1 \, mu_1 - 1)^(upright(T)) macron(q)_(mu_1)^1, dots.h.c, macron(q)_(1 \, mu_1 - 1)^(upright(T)) macron(q)_1^r, dots.h.c, macron(q)_(1 \, mu_1 - 1)^(upright(T)) macron(q)_(mu_r)^r; dots.v, dots.down, dots.v, dots.down, dots.v, dots.down, dots.v; macron(q)_(r 0)^(upright(T)) macron(q)_1^1, dots.h.c, macron(q)_(r 0)^(upright(T)) macron(q)_(mu_1)^1, dots.h.c, macron(q)_(r 0)^(upright(T)) macron(q)_1^r, dots.h.c, macron(q)_(r 0)^(upright(T)) macron(q)_(mu_r)^r; dots.v, dots.down, dots.v, dots.down, dots.v, dots.down, dots.v; macron(q)_(r \, mu_r - 1)^(upright(T)) macron(q)_1^1, dots.h.c, macron(q)_(r \, mu_r - 1)^(upright(T)) macron(q)_(mu_1)^1, dots.h.c, macron(q)_(r \, mu_r - 1)^(upright(T)) macron(q)_1^r, dots.h.c, macron(q)_(r \, mu_r - 1)^(upright(T)) macron(q)_(mu_r)^r) . $)

#eqn("B.5", $ cases(macron(q)_(i \, j - 1)^(upright(T)) macron(q)_j^i = 1 & quad j = 1 \, 2 \, dots.h.c \, mu_i \, i = 1 \, 2 \, dots.h.c \, r, macron(q)_(i \, k)^(upright(T)) macron(q)_j^l = 0 & quad i eq.not l \, upright("或") thin k eq.not j - 1 .) $)

进一步，回忆

#eq0( $ cases(macron(q)_1^i = b_i, macron(q)_2^i = A \( t \) macron(q)_1^i - dot(macron(q))_1^i = Pi \[ macron(q)_1^i \] = Pi \[ b_i \], macron(q)_3^i = A \( t \) macron(q)_2^i - dot(macron(q))_2^i = Pi \[ macron(q)_2^i \] = Pi^2 \[ b_i \], med med med med med dots.v, macron(q)_(k + 1)^i = Pi^k \[ b_i \] .) $)

将这些代入 (B.5)，并利用命题 B.1，最终得到 (B.3) 和 (B.4)。$square.filled.medium$

基于以上内容，我们现在给出定理 2.3 的详细证明。

对每个 $i = 1 \, 2 \, dots.h \, r $，我们定义

#eq0($ z_i = macron(q)_(i \, mu_i - 1)^(upright(T)) x . $)

对上述方程求导并利用 (B.1) 给出的算子，得到

#eqn("B.6", $ dot(z)_i = &  & (dot(macron(q))_(i \, mu_i - 1)^(upright(T)) + macron(q)_(i \, mu_i - 1)^(upright(T)) A (t)) x + macron(q)_(i \, mu_i - 1)^(upright(T)) B (t) u\
= &  & Xi [macron(q)_(i \, mu_i - 1)^(upright(T))] x + macron(q)_(i \, mu_i - 1)^(upright(T)) Pi^0 [B (t)] u . $)

进一步，将 (B.3) 代入 (B.6) 得到

#eqn("B.7", $ dot(z)_i = Xi [macron(q)_(i \, mu_i - 1)^(upright(T))] x . $)

然后，计算高阶导数直至第 $mu_i$ 阶，得到

#eqn("B.8", $ cases(z_i^((2)) = Xi^2 [macron(q)_(i \, mu_i - 1)^(upright(T))] x, z_i^((3)) = Xi^3 [macron(q)_(i \, mu_i - 1)^(upright(T))] x, #h(2em) dots.v, z_i^((mu_i)) = Xi^(mu_i) [macron(q)_(i \, mu_i - 1)^(upright(T))] x + u_i + sum_(j = i + 1)^r X_(i j) u_j .) $)

此外，利用能控性指标的定义，不难看出行向量 $Xi^(mu_i) [macron(q)_(i \, mu_i - 1)^(upright(T))]$ 是 (2.117) 给出的 $P (t)$ 的各行的线性组合。即，存在线性系数 $l_(j k)^i (t) \,$$i \, j = 1 \, 2 \, dots.h \, r \,$$k = 0 \, 1 \, dots.h \, mu_i - 1 $，使得

#eq0($ Xi^(mu_i) [macron(q)_(i \, mu_i - 1)^(upright(T))] = sum_(j = 1)^r sum_(k = 0)^(mu_j - 1) l_(j k)^i (t) Xi^k [macron(q)_(i \, mu_i - 1)^(upright(T))] . $)

以 (B.7)–(B.8) 的矩阵形式，可以得到

#eqn("B.9", $ z_k^((mu_k))|_(k = 1 tilde.op r) = L (t) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op r) + B_z (t) u \, $)

其中 $z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op r) = P (t) x $，且

#eqn("B.10", $ L (t) = &  & mat(delim: "[", l_10^1, dots.h.c, l_(1 \, mu_1 - 1)^1, dots.h.c, l_(r 0)^1, dots.h.c, l_(r \, mu_r - 1)^1; l_10^2, dots.h.c, l_(1 \, mu_1 - 1)^2, dots.h.c, l_(r 0)^2, dots.h.c, l_(r \, mu_r - 1)^2; dots.v, , dots.v, , dots.v, dots.h.c, dots.v; l_10^r, dots.h.c, l_(1 \, mu_1 - 1)^r, dots.h.c, l_(r 0)^r, dots.h.c, l_(r \, mu_r - 1)^r) \,\
B_z (t) = &  & mat(delim: "[", 1, X_12, dots.h.c, X_(1 r); #none, 1, dots.h.c, X_(2 r); #none, , dots.down, dots.v; #none, , , 1) . $)

#eqn("B.11", $ L (t) = &  & mat(delim: "[", l_10^1, dots.h.c, l_(1 \, mu_1 - 1)^1, dots.h.c, l_(r 0)^1, dots.h.c, l_(r \, mu_r - 1)^1; l_10^2, dots.h.c, l_(1 \, mu_1 - 1)^2, dots.h.c, l_(r 0)^2, dots.h.c, l_(r \, mu_r - 1)^2; dots.v, , dots.v, , dots.v, dots.h.c, dots.v; l_10^r, dots.h.c, l_(1 \, mu_1 - 1)^r, dots.h.c, l_(r 0)^r, dots.h.c, l_(r \, mu_r - 1)^r) \,\
B_z (t) = &  & mat(delim: "[", 1, X_12, dots.h.c, X_(1 r); #none, 1, dots.h.c, X_(2 r); #none, , dots.down, dots.v; #none, , , 1) . $)

注意，$B_z (t)$ 通常是一个上三角矩阵，其对角线上所有元素均为 1，并且显然对 $forall t gt.eq t_0$ 非奇异。显然，存在一个数 $eta lt.eq r$，使得系统 (B.9) 具有 (2.120) 的形式，其中 $L (t) in bb(R)^(r times n)$ 和 $B_z (t) in bb(R)^(r times r)$ 分别由 (B.10) 和 (B.11) 给出。证明至此完成。

== B.2 第5章中的定理

=== B.2.1 定理 5.1 的证明

将控制律 (5.10) 代入系统 (5.2) 得到以下闭环系统：

#eqn("B.12", $ x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = phi.alt \( x^((0 tilde.op n - 1)) \) \, $)

其中

#eqn("B.13", $ phi.alt \( x^((0 tilde.op n - 1)) \) = - frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) + Delta f \( x^((0 tilde.op n - 1)) \) . $)

闭环系统 (B.12) 可以写成以下状态空间形式：

#eqn("B.14", $ dot(x)^((0 tilde.op n - 1)) = Phi \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); phi.alt \( x^((0 tilde.op n - 1)) \)) . $)

由于 $A_i in bb(R) ""^(r times r) \, #h(0em) i = 0 \, 1 \, dots.h \, n - 1 $ 满足条件 (5.5)，存在一个正定矩阵 $P \( A_(0 tilde.op n - 1) \)$ 满足 (5.6)。然后，可以为系统 (B.14) 选择以下李雅普诺夫函数：

#eq0($ V = 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) . $)

鉴于 (5.6)、(5.8) 和 (B.14)，我们有

#eq0($ dot(V) & = 1 / 2 (dot(x)^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P dot(x)^((0 tilde.op n - 1))\
 & = 1 / 2 (Phi x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); phi.alt \( x^(\( 0 tilde.op n - 1 \)) \)))^(upright(T)) P x^((0 tilde.op n - 1))\
 & med med med thin thin + 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P (Phi x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); phi.alt \( x^(\( 0 tilde.op n - 1 \)) \)))\
 & = 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) (Phi_()^(upright(T)) P + P Phi) x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P mat(delim: "[", 0_(\( n - 1 \) r); phi.alt \( x^(\( 0 tilde.op n - 1 \)) \))\
 & lt.eq - mu / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P_L phi.alt \( x^((0 tilde.op n - 1)) \)\
 & = - mu V + (x^((0 tilde.op n - 1)))^(upright(T)) P_L phi.alt \( x^((0 tilde.op n - 1)) \) . $)

接下来，让我们考虑上述方程的最后一项。由假设 5.2、引理 5.3 和方程 (B.13) 可得

#eq0($ &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L phi.alt \( x^(\( 0 tilde.op n - 1 \)) \)\
= &  & - frac(rho^2 \( x^((0 tilde.op n - 1)) \), 4 epsilon) [(x^((0 tilde.op n - 1)))^(upright(T)) P_L P_L^(upright(T)) x^((0 tilde.op n - 1))]\
 &  & + (x^((0 tilde.op n - 1)))^(upright(T)) P_L Delta f \( x^((0 tilde.op n - 1)) \)\
= &  & - frac(rho^2 \( x^((0 tilde.op n - 1)) \), 4 epsilon) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 + (x^((0 tilde.op n - 1)))^(upright(T)) P_L Delta f \( x^((0 tilde.op n - 1)) \)\
lt.eq &  & - frac(rho^2 \( x^((0 tilde.op n - 1)) \), 4 epsilon) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 + ∥Delta f \( x^((0 tilde.op n - 1)) \)∥ ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥\
lt.eq &  & - frac(rho^2 \( x^((0 tilde.op n - 1)) \), 4 epsilon) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 + rho \( x^((0 tilde.op n - 1)) \) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥\
lt.eq &  & epsilon . $)

结合以上两个方程得到

#eqn("B.15", $ dot(V) lt.eq - mu V + epsilon . $)

因此，由比较定理可得

#eq0($ V lt.eq V (0) upright(e)^(- mu t) + epsilon / mu (1 - upright(e)^(- mu t)) \, $)

由此得到

#eq0($ V lt.eq (V (0) - epsilon / mu) upright(e)^(- mu t) + epsilon / mu arrow.r epsilon / mu \, quad t arrow.r oo . $)

于是状态 $x^((0 tilde.op n - 1))$ 最终收敛到椭球 $Theta_(mu \, epsilon) \( 0 \)$ 中。证明至此完成。

=== B.2.2 定理 5.3 的证明

将控制律 (5.31) 代入 (5.27)，得到由以下部分组成的闭环系统：

#eq0($ dot(hat(theta)) = H \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) \, $)

以及

#eqn("B.16", $ x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = H^(upright(T)) \( x^((0 tilde.op n - 1)) \) tilde(theta) \, $)

其中

#eqn("B.17", $ tilde(theta) = theta - hat(theta) . $)

闭环系统 (B.16) 的该部分可表示为如下状态空间形式：

#eqn("B.18", $ dot(x)^((0 tilde.op n - 1)) = Phi \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); H^(upright(T)) \( x^(\( 0 tilde.op n - 1 \)) \) tilde(theta)) . $)

由于 $A_i in bb(R)^(r times r) \, #h(0em) i = 0 \, 1 \, dots.h \, n - 1 $ 是一组矩阵，使得 $Phi \( A^(0 tilde.op n - 1) \)$ 稳定，因此存在满足 (5.28) 的正定矩阵 $P \( A_(0 tilde.op n - 1) \)$。因此，可为系统 (B.18) 选取如下李雅普诺夫函数：

#eq0($ V = (x^((0 tilde.op n - 1)))^(upright(T)) P \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) + tilde(theta)^(upright(T)) tilde(theta) . $)

考虑到 (5.28) 以及 (5.31) 中的第一个方程，并且还有

#eq0($ dot(tilde(theta)) = dot(theta) - dot(hat(theta)) = - dot(hat(theta)) \, $)

我们有

#eq0($ dot(V) = &  & (dot(x)^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P dot(x)^((0 tilde.op n - 1)) + dot(tilde(theta))^(upright(T)) tilde(theta) + tilde(theta)^(upright(T)) dot(tilde(theta))\
= &  & (Phi x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); H^(upright(T)) \( x^(\( 0 tilde.op n - 1 \)) \) tilde(theta)))^(upright(T)) P x^((0 tilde.op n - 1))\
 &  & + (x^((0 tilde.op n - 1)))^(upright(T)) P (Phi x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); H^(upright(T)) \( x^(\( 0 tilde.op n - 1 \)) \) tilde(theta))) - 2 dot(hat(theta))^(upright(T)) tilde(theta)\
= &  & (x^((0 tilde.op n - 1)))^(upright(T)) (Phi_()^(upright(T)) P + P Phi) x^((0 tilde.op n - 1)) - 2 dot(hat(theta))^(upright(T)) tilde(theta)\
 &  & + 2 (x^((0 tilde.op n - 1)))^(upright(T)) P \( A^(0 tilde.op n - 1) \) mat(delim: "[", 0_(\( n - 1 \) r); H^(upright(T)) \( x^(\( 0 tilde.op n - 1 \)) \) tilde(theta))\
lt.eq &  & - (x^((0 tilde.op n - 1)))^(upright(T)) x^((0 tilde.op n - 1)) + 2 [(x^((0 tilde.op n - 1)))^(upright(T)) P_L \( A^(0 tilde.op n - 1) \) H^(upright(T)) \( x^((0 tilde.op n - 1)) \) - dot(hat(theta))^(upright(T))] tilde(theta)\
= &  & - ∥x^((0 tilde.op n - 1))∥^2 . $)

因此，由李雅普诺夫定理可得定理结论成立。

=== B.2.3 定理 5.5 的证明

证明由四个步骤组成。

==== 步骤 1. 李雅普诺夫函数

将控制律 (5.53)–(5.56) 代入系统 (5.49)，得到闭环系统的部分为：

#eqn("B.19", $ x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = phi.alt_r \( x^((0 tilde.op n - 1)) \) + phi.alt_a \( x^((0 tilde.op n - 1)) \) \, $)

其中

#eqn("B.20", $ phi.alt_r \( x^((0 tilde.op n - 1)) \) = &  & Delta f \( x^((0 tilde.op n - 1)) \) - frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) \,\
phi.alt_a \( x^((0 tilde.op n - 1)) \) = &  & H^(upright(T)) \( x^((0 tilde.op n - 1)) \) tilde(theta) . $)

#eqn("B.21", $ phi.alt_r \( x^((0 tilde.op n - 1)) \) = &  & Delta f \( x^((0 tilde.op n - 1)) \) - frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) \,\
phi.alt_a \( x^((0 tilde.op n - 1)) \) = &  & H^(upright(T)) \( x^((0 tilde.op n - 1)) \) tilde(theta) . $)

闭环系统 (B.19) 可表示为如下状态空间形式：

#eqn("B.22", $ dot(x)^((0 tilde.op n - 1)) = Phi \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); phi.alt_r + phi.alt_a) . $)

当 $A_i in bb(R)^(r times r) \, #h(0em) i = 0 \, 1 \, dots.h \, n - 1 $ 满足条件 (5.51) 时，我们知道存在一个正定矩阵 $P = P \( A_(0 tilde.op n - 1) \)$ 满足方程 (5.52)。因此，可以为系统 (B.22 ) 选取如下李雅普诺夫函数：

#eqn("B.23", $ V = 1 / 2 \( x^((0 tilde.op n - 1)) \)^(upright(T)) P x^((0 tilde.op n - 1)) + 1 / 2 tilde(theta)^(upright("T")) tilde(theta) . $)

由 (5.51) 可知方程 (5.52) 成立。然后，鉴于 (5.52) 及上述方程 (B.22)–(B.23)，我们有

#eqn("B.24", $ dot(V) = &  & 1 / 2 (dot(x)^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P dot(x)^((0 tilde.op n - 1)) + 1 / 2 dot(tilde(theta))^(upright(T)) tilde(theta) + 1 / 2 tilde(theta)^(upright(T)) dot(tilde(theta))\
= &  & 1 / 2 (Phi x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); phi.alt_r + phi.alt_a))^(upright(T)) P x^((0 tilde.op n - 1))\
 &  & + 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P (Phi x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); phi.alt_r + phi.alt_a)) + dot(tilde(theta))^(upright(T)) tilde(theta)\
= &  & 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) (Phi_()^(upright(T)) P + P Phi) x^((0 tilde.op n - 1))\
 &  & + (x^((0 tilde.op n - 1)))^(upright(T)) P mat(delim: "[", 0_(\( n - 1 \) r); phi.alt_r + phi.alt_a) + dot(tilde(theta))^(upright(T)) tilde(theta)\
lt.eq &  & - mu / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P_L (phi.alt_r + phi.alt_a) + dot(tilde(theta))^(upright(T)) tilde(theta)\
= &  & - V_0 + V_r + V_a \, $)

其中

#eqn("B.25", $ V_0 = mu / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) \, $)

#eqn("B.26", $ V_r = (x^((0 tilde.op n - 1)))^(upright(T)) P_L^() phi.alt_r \, $)

以及

#eqn("B.27", $ V_a = (x^((0 tilde.op n - 1)))^(upright(T)) P_L^() phi.alt_a + dot(tilde(theta))^(upright(T)) tilde(theta) . $)

==== 第 2 步。处理$V_0$和$V_r$

在上述方程 (B.24) 的最后一步中加减 $mu / 2 tilde(theta)^(upright(T)) tilde(theta)$ 得到

#eqn("B.28", $ dot(V) lt.eq &  & - V_0 - mu / 2 tilde(theta)^(upright(T)) tilde(theta) + V_r + V_a + mu / 2 tilde(theta)^(upright(T)) tilde(theta)\
= &  & - mu V + V_r + V_a + mu / 2 tilde(theta)^(upright(T)) tilde(theta) . $)

利用假设 5.2 和引理 5.3，我们有

#eqn("B.29", $ V_r = &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L phi.alt_r\
= &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L [Delta f \( x^((0 tilde.op n - 1)) \) - frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1))]\
= &  & - frac(rho^2 \( x^((0 tilde.op n - 1)) \), 4 epsilon) [(x^((0 tilde.op n - 1)))^(upright(T)) P_L P_L^(upright(T)) x^((0 tilde.op n - 1))] + (x^((0 tilde.op n - 1)))^(upright(T)) P_L Delta f\
= &  & - frac(rho^2 \( x^((0 tilde.op n - 1)) \), 4 epsilon) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 + (x^((0 tilde.op n - 1)))^(upright(T)) P_L Delta f\
lt.eq &  & - frac(rho^2 \( x^((0 tilde.op n - 1)) \), 4 epsilon) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 + ∥Delta f∥ ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥\
lt.eq &  & - frac(rho^2 \( x^((0 tilde.op n - 1)) \), 4 epsilon) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 + rho \( x^((0 tilde.op n - 1)) \) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥\
lt.eq &  & epsilon . $)

==== 第 3 步。处理$V_a$

由 (B.27) 可得

#eqn("B.30", $ V_a + mu / 2 tilde(theta)^(upright(T)) tilde(theta) = &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L^() phi.alt_a + dot(tilde(theta))^(upright(T)) tilde(theta) + mu / 2 tilde(theta)^(upright(T)) tilde(theta)\
= &  & [(x^((0 tilde.op n - 1)))^(upright(T)) P_L H^(upright(T)) + dot(tilde(theta))^(upright(T))] tilde(theta) + mu / 2 tilde(theta)^(upright(T)) tilde(theta) . $)

进一步利用引理 5.4 中的第一个结论可得

#eq0($ xi =^Delta tilde(theta)_(r 0)^() - tilde(theta)_(e 0)^() - tilde(theta) = 0 \, $)

并且

#eqn("B.31", $ &  & V_a + mu / 2 tilde(theta)^(upright(T)) tilde(theta)\
= &  & [(x^((0 tilde.op n - 1)))^(upright(T)) P_L H^(upright(T)) + dot(tilde(theta))^(upright(T))] tilde(theta) + mu / 2 tilde(theta)^(upright(T)) tilde(theta) + (mu + 1) xi^(upright(T)) tilde(theta)\
= &  & [(x^((0 tilde.op n - 1)))^(upright(T)) P_L H^(upright(T)) - dot(tilde(theta))_(e 0)^(upright(T)) + dot(tilde(theta))_(r 0)^(upright(T))] tilde(theta)\
 &  & + (mu + 1) (- tilde(theta)_(e 0)^(upright(T)) + tilde(theta)_(r 0)^(upright(T)) - tilde(theta)^(upright(T))) tilde(theta) + mu / 2 tilde(theta)^(upright(T)) tilde(theta)\
= &  & [(x^((0 tilde.op n - 1)))^(upright(T)) P_L H^(upright(T)) - dot(tilde(theta))_(e 0)^(upright(T))] tilde(theta) + dot(tilde(theta))_(r 0)^(upright(T)) tilde(theta)\
 &  & - (mu + 1) tilde(theta)_(e 0)^(upright(T)) tilde(theta) + (mu + 1) (tilde(theta)_(r 0)^(upright(T)) tilde(theta) - tilde(theta)^(upright(T)) tilde(theta)) + mu / 2 tilde(theta)^(upright(T)) tilde(theta)\
= &  & [(x^((0 tilde.op n - 1)))^(upright(T)) P_L H^(upright(T)) - dot(tilde(theta))_(e 0)^(upright(T)) - (mu + 1) tilde(theta)_(e 0)^(upright(T))] tilde(theta)\
 &  & + dot(tilde(theta))_(r 0)^(upright(T)) tilde(theta) + (mu + 1) tilde(theta)_(r 0)^(upright(T)) tilde(theta) - frac(mu + 2, 2) tilde(theta)^(upright(T)) tilde(theta) . $)

然后，利用自适应控制律 (5.56)，并考虑到 (5.57) 以及引理 5.4 中的最后两个结论，我们得到

#eqn("B.32", $ &  & V_a + mu / 2 tilde(theta)^(upright(T)) tilde(theta)\
= &  & dot(tilde(theta))_(r 0)^(upright(T)) tilde(theta) + (mu + 1) tilde(theta)_(r 0)^(upright(T)) tilde(theta) - frac(mu + 2, 2) ∥tilde(theta)∥^2\
lt.eq &  & 1 / 2 (delta_1^2 + ∥tilde(theta)∥^2) + (mu + 1) / 2 (delta_0^2 + ∥tilde(theta)∥^2) - frac(mu + 2, 2) ∥tilde(theta)∥^2\
= &  & 1 / 2 (delta_1^2 + (mu + 1) delta_0^2)\
= &  & delta . $)

==== 步骤 4. 应用比较定理

结合 (B.28)、(B.29) 和 (B.32) 可得

#eqn("B.33", $ dot(V) lt.eq - mu V + epsilon + delta . $)

因此，由比较定理可得

#eq0($ V lt.eq V (0) upright(e) ""^(- mu t) + frac(epsilon + delta, mu) (1 - upright(e) ""^(- mu t)) \, $)

这意味着

#eq0($ V lt.eq &  & (V (0) - frac(epsilon + delta, mu)) upright(e) ""^(- mu t) + frac(epsilon + delta, mu)\
 &  & thin thin thin arrow.r frac(epsilon + delta, mu) \, quad t arrow.r oo . $)

因此，$mat(delim: "[", x^((0 tilde.op n - 1)); tilde(theta))$ 最终收敛到椭球 $Theta_((mu \, epsilon \, delta)) \( 0 \)$ 中。证明完成。

=== B.2.4 定理 5.7 的证明

为了清晰起见，我们将证明分为三个步骤。

==== 步骤 1. 李雅普诺夫函数

容易观察到，该步骤与定理 5.5 证明中的步骤 1 完全相同。因此，我们只需从 ( B.24)–(B.27) 开始。

==== 步骤 2. 处理 $V_r$

与定理 5.5 证明中的步骤 2 类似，利用假设 5.4，我们有

#eqn("B.34", $ V_r = &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L phi.alt_r\
= &  & - frac(rho \( x^((0 tilde.op n - 1)) \), epsilon) [(x^((0 tilde.op n - 1)))^(upright(T)) P_L P_L^(upright(T)) x^((0 tilde.op n - 1))] + (x^((0 tilde.op n - 1)))^(upright(T)) P_L Delta f\
= &  & - frac(rho \( x^((0 tilde.op n - 1)) \), epsilon) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 + (x^((0 tilde.op n - 1)))^(upright(T)) P_L Delta f\
lt.eq &  & - frac(rho \( x^((0 tilde.op n - 1)) \), epsilon) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 + ∥Delta f∥ ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥\
lt.eq &  & - frac(rho \( x^((0 tilde.op n - 1)) \), epsilon) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 + rho \( x^((0 tilde.op n - 1)) \) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2\
= &  & (- 1 / epsilon + 1) rho \( x^((0 tilde.op n - 1)) \) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2\
= &  & - frac(1 - epsilon, epsilon) rho \( x^((0 tilde.op n - 1)) \) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 . $)

==== 步骤 3. 处理 $V_a$ 和 $V$

回顾参数向量 $theta$ 是常数，我们有

#eq0($ dot(tilde(theta)) = dot(theta) - dot(hat(theta)) = - dot(hat(theta)) . $)

因此，由 (B.21) 和 (5.75) 可得

#eqn("B.35", $ V_a = &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L phi.alt_a + dot(tilde(theta))^(upright(T)) tilde(theta)\
= &  & [(x^((0 tilde.op n - 1)))^(upright(T)) P_L H^(upright(T)) + dot(tilde(theta))^(upright(T))] tilde(theta)\
= &  & [(x^((0 tilde.op n - 1)))^(upright(T)) P_L H ""^(upright(T)) - dot(hat(theta))^(upright(T))] tilde(theta)\
= &  & 0 . $)

利用 (B.24)、(B.25) 以及上面的 (B.34) 和 (B.35 )，我们得到

#eq0($ dot(V) lt.eq &  & - mu / 2 ∥x^((0 tilde.op n - 1))∥_P - frac(1 - epsilon, epsilon) rho \( x^((0 tilde.op n - 1)) \) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2\
lt.eq &  & 0 \, $)

当 $epsilon lt.eq 1$ 时。因此，由李雅普诺夫定理可知结论成立。

== B.3 第6章中的定理

=== B.3.1 定理 6.1 的证明

我们使用数学归纳法证明这一结果。

首先，让我们考虑 $n = 2$ 的情形。在这种情况下，系统为

#eqn("B.36", $ cases(dot(x)_1 = f_1 \( x_1 \, zeta \, t \) + G_1 \( x_1 \, zeta \, t \) x_2, dot(x)_2 = f_2 \( x_1 \, x_2 \, zeta \, t \) + G_2 \( x_1 \, x_2 \, zeta \, t \) u .) $)

由 (B.36) 中的第一个方程可得

#eqn("B.37", $ x_2 = G_1^(- 1) \( x_1 \, zeta \, t \) \[ dot(x)_1 - f_1 \( x_1 \, zeta \, t \) \] \, $)

这给出如下变换

#eqn("B.38", $ cases(x_1 = z, x_2 = G_1^(- 1) \( z \, zeta \, t \) \[ dot(z) - f_1 \( z \, zeta \, t \) \] .) $)

接下来，对 (B.36) 中第一个方程的两边求导，并将第二个方程代入所得结果，得到

#eqn("B.39", $ dot.double(x)_1 = &  & dot(f)_1 \( x_1 \, zeta \, t \) + dot(G)_1 \( x_1 \, zeta \, t \) x_2 + G_1 \( x_1 \, zeta \, t \) f_2 \( x_1 \, x_2 \, zeta \, t \)\
 &  & + G_1 \( x_1 \, zeta \, t \) G_2 \( x_1 \, x_2 \, zeta \, t \) u . $)

进一步，将 (B.38) 代入上述方程，得到如下二阶全驱系统：

#eqn("B.40", $ dot.double(z) = h_2 (z^(\( 0 tilde.op 1 \)) \, zeta \, t) + L_2 (z^(\( 0 tilde.op 1 \)) \, zeta \, t) u \, $)

其中

#eqn("B.41", $ L_2 (z^(\( 0 tilde.op 1 \)) \, zeta \, t) = &  & G_1 \( z \, zeta \, t \) G_2 \( z \, x_2 \, zeta \, t \) \,\
h ""_2 (z^(\( 0 tilde.op 1 \)) \, zeta \, t) = &  & dot(f)_1 \( z \, zeta \, t \) + dot(G)_1 \( z \, zeta \, t \) x_2\
 &  & + G_1 \( z \, zeta \, t \) f_2 \( z \, x_2 \, zeta \, t \) \, $)

#eqn("B.42", $ L_2 (z^(\( 0 tilde.op 1 \)) \, zeta \, t) = &  & G_1 \( z \, zeta \, t \) G_2 \( z \, x_2 \, zeta \, t \) \,\
h ""_2 (z^(\( 0 tilde.op 1 \)) \, zeta \, t) = &  & dot(f)_1 \( z \, zeta \, t \) + dot(G)_1 \( z \, zeta \, t \) x_2\
 &  & + G_1 \( z \, zeta \, t \) f_2 \( z \, x_2 \, zeta \, t \) \, $)

且上述两个方程中的变量 $x_2$ 应由 (B.38) 中的第二个方程替换。鉴于 $h_1 \( z \, zeta \, t \) = f_1 \( z \, zeta \, t \)$ 和 $L_1 \( z \, zeta \, t \) = G_1 \( z \, zeta \, t \)$，上述 (B.42) 给出了 $n = 2$ 情形下的公式 (6.6)。

最后，回想 $G_1 \( z \, zeta \, t \)$ 和 $G_2 \( z \, x_2 \, zeta \, t \)$ 的非奇异性，以及 $L_2 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \)$ 的定义，我们知道系统 (B.40) 是全驱的，因此定理在 $n = 2$ 情形下成立。

现在让我们假设当 $n = k$ 时定理成立。为方便起见，我们仍将 $u$ 记为 $x_(k + 1)$。在这种情况下，系统取如下形式：

#eqn("B.43", $ cases(dot(x)_1 = f_1 \( x_1 \, zeta \, t \) + G_1 \( x_1 \, zeta \, t \) x_2, dot(x)_2 = f_2 \( x_1 \, x_2 \, zeta \, t \) + G_2 \( x_1 \, x_2 \, zeta \, t \) x_3, quad #h(0em) quad #h(0em) dots.v, dot(x)_k = f_k \( x_(1 tilde.op k - 1) \, x_k \, zeta \, t \) + G_k \( x_(1 tilde.op k - 1) \, x_k \, zeta \, t \) x_(k + 1)) $)

其在如下变换下

#eqn("B.44", $ cases(x_1 = z, x_2 = G_1^(- 1) \( z \, zeta \, t \) \[ dot(z) - f_1 \( z \, zeta \, t \) \], x_(i + 1) = L_i^(- 1) \( z^(\( 0 tilde.op i - 1 \)) \, zeta \, t \) \[ z^(\( i \)) - h_i \( z^(\( 0 tilde.op i - 1 \)) \, zeta \, t \) \], #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) i = 2 \, 3 \, dots.h \, k - 1) $)

可表示为如下高阶系统形式：

#eqn("B.45", $ z^(\( k \)) = h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) + L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) x_(k + 1) \, $)

其中

#eqn("B.46", $ L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) = G_1 \( z \, zeta \, t \) G_2 \( z \, x_2 \, zeta \, t \) dots.h.c G_k \( x_(1 tilde.op k - 1) \, x_k \, zeta \, t \) . $)

现在让我们证明 $n = k + 1$ 情形下的结论。

当 $n = k + 1$ 时，注意到系统的前 $k$ 个公式恰好是系统 (B.43)，由假设可知该系统可等价改写为

#eqn("B.47", $ cases(z^(\( k \)) = h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) + L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) x_(k + 1), dot(x)_(k + 1) = f_(k + 1) \( x_(1 tilde.op k) \, x_(k + 1) \, zeta \, t \) + G_(k + 1) \( x_(1 tilde.op k) \, x_(k + 1) \, zeta \, t \) u .) $)

由 (B.47) 中的第一个方程可得

#eqn("B.48", $ x_(k + 1) = L_k^(- 1) \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) \[ z^(\( k \)) - h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) \] . $)

结合 (B.48) 与 (B.44) 得到如下变换

#eqn("B.49", $ cases(x_1 = z, x_2 = G_1^(- 1) \( z \, zeta \, t \) \[ dot(z) - f_1 \( z \, zeta \, t \) \], x_(i + 1) = L_i^(- 1) \( z^(\( 0 tilde.op i - 1 \)) \, zeta \, t \) \[ z^(\( i \)) - h_i \( z^(\( 0 tilde.op i - 1 \)) \, zeta \, t \) \], #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) i = 2 \, 3 \, dots.h \, k .) $)

进一步，对 (B.47) 中第一个方程两边求导，然后将第二个方程代入所得结果，得到

#eqn("B.50", $ z^(\( k + 1 \)) = &  & dot(h)_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) + dot(L)_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) x_(k + 1)\
 &  & + L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) f_(k + 1) \( x_(1 tilde.op k) \, x_(k + 1) \, zeta \, t \)\
 &  & + L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) G_(k + 1) \( x_(1 tilde.op k) \, x_(k + 1) \, zeta \, t \) u . $)

然后，将 (B.49) 及其导数代入 (B.50)，得到如下高阶系统：

#eqn("B.51", $ z^(\( k + 1 \)) = h_(k + 1) \( z^(\( 0 tilde.op k \)) \, zeta \, t \) + L_(k + 1) \( z^(\( 0 tilde.op k \)) \, zeta \, t \) u \, $)

其中

#eqn("B.52", $ &  & L_(k + 1) \( z^(\( 0 tilde.op k \)) \, zeta \, t \)\
= &  & L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) G_(k + 1) \( x_(1 tilde.op k) \, x_(k + 1) \, zeta \, t \)\
= &  & G_1 \( x_1 \, zeta \, t \) G_2 \( x_1 \, x_2 \, zeta \, t \) dots.h.c G_(k + 1) \( x_(1 tilde.op k) \, x_(k + 1) \, zeta \, t \) \, $)

其中 $h_(k upright(+) 1) \( z^(\( 0 tilde.op k \)) \, zeta \, t \)$ 由 (6.6) 给出。

最后，由 $G_k \( x_(1 tilde.op k - 1) \, x_k \, zeta \, t \) \, #h(0em) k = 1 \, 2 \, dots.h \, n $ 的非奇异性以及上述 $L_(k upright(+) 1) \( z^(\( 0 tilde.op k \)) \, zeta \, t \)$ 的定义可知，系统 (B.51) 是全驱的。因此，该定理在 $n = k + 1$ 的情形下也成立。因此，整个证明完成。

=== B.3.2 定理 6.3 的证明

我们再次使用数学归纳法证明这一结果。

首先考虑 $n = 2$ 的情形。为方便起见，我们仍使用记号 $x_3$ 置于 $u$ 的位置，此时系统为

#eqn("B.53", $ cases(dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_2, dot.double(x)_2 = f_2 \( x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_2 \( x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_3 .) $)

由 (B.53) 中的第一个方程可得

#eqn("B.54", $ x_2 = G_1^(- 1) \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) \[ dot.double(x)_1 - f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) \] . $)

因此可得到如下变换

#eqn("B.55", $ cases(x_1 = z, x_2 = G_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \[ dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \]) $)

由此得到

#eqn("B.56", $ cases(dot(x)_1 = dot(z), dot(x)_2 =^Delta d_1^(x 2) \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \)) $)

其中

#eq0($ d_1^(x 2) \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) = &  & frac(upright(d), upright(d) t) G_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \[ dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \]\
 &  & + G_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \[ accent(z, ⃛) - dot(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \] . $)

接下来，对 (B.53) 中第一个方程两边求导，得到

#eq0($ accent(z, ⃛) = accent(x, ⃛)_1 = dot(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + dot(G)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_2 + G_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) dot(x)_2 . $)

因此，

#eq0($ z^(\( 4 \)) = &  & dot.double(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + dot.double(G)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_2 + dot(G)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) dot(x)_2\
 &  & + dot(G)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) dot(x)_2 + G_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) dot.double(x)_2 . $)

利用 (B.53) 中的第二个方程，上述方程可写为

#eqn("B.57", $ z^(\( 4 \)) = &  & dot.double(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + dot.double(G)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_2 + 2 dot(G)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) dot(x)_2\
 &  & + G_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) f_2 \( z^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \)) \, zeta \, t \)\
 &  & + G_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) G_2 \( z^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_3 . $)

进一步，将 (B.55) 和 (B.56) 代入 (B.57)，得到如下四阶系统：

#eqn("B.58", $ z^(\( 4 \)) = h_2 \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) + L_2 \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) x_3 \, $)

其中

#eqn("B.59", $ L_2 \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) = G_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) G_2 \( x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \)) \, zeta \, t \) \, $)

以及

#eqn("B.60", $ h_2 \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) = &  & dot.double(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + dot.double(G)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_2 + 2 dot(G)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) dot(x)_2\
 &  & + G_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) f_2 \( x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \)) \, zeta \, t \) \, $)

且上式中变量 $x_2$ 及其导数用 (B.55) 和 (B.56) 替换。回想 $h_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) = f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \)$ 以及 $L_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) = G_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \)$，可知上述 (B.60) 给出了 $n = 2$ 情形下的公式 (6.22)。

最后，鉴于 $G_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \)$ 和 $G_2 \( z^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \)) \, zeta \, t \)$ 的非奇异性，以及上文中 $L_2 \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \)$ 的定义，容易看出系统 (B.58) 是全驱的。因此，当 $n = 2$ 时定理成立。

现在假设当 $n = k$ 时定理成立。为方便起见，我们仍将 $u$ 记为 $x_(k + 1)$，此时系统为

#eqn("B.61", $ cases(dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_2, dot.double(x)_2 = f_2 \( x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_2 \( x_1^(\( 0 tilde.op 1 \)) \, x_2^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_3, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, dot.double(x)_k = f_k \( x_(1 tilde.op k - 1)^(\( 0 tilde.op 1 \)) \, x_k^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_k \( x_(1 tilde.op k - 1)^(\( 0 tilde.op 1 \)) \, x_k^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_(k + 1)) $)

该系统在如下变换下，

#eqn("B.62", $ cases(x_1 = z, x_2 = G_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \[ dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \], x_(i + 1) = L_i^(- 1) \( z^(\( 0 tilde.op 2 i - 1 \)) \, zeta \, t \) \[ z^(\( 2 i \)) - h_i \( z^(\( 0 tilde.op 2 i - 1 \)) \, zeta \, t \) \], quad quad quad quad quad quad quad quad i = 2 \, 3 \, dots.h \, k - 1) $)

可改写为

#eqn("B.63", $ z^(\( 2 k \)) = h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) + L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) x_(k + 1) \, $)

其中

#eqn("B.64", $ L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) = L_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) G_k \( x_(1 tilde.op k - 1)^(\( 0 tilde.op 1 \)) \, x_k^(\( 0 tilde.op 1 \)) \, zeta \, t \) . $)

现在我们来证明 $n = k + 1$ 情形下的结论。

当 $n = k + 1$ 时，容易知道系统的前 $k$ 个方程恰好是系统 (B.61)。因此，由假设可知，此时系统可表示为

#eqn("B.65", $ cases(z^(\( 2 k \)) = h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) + L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) x_(k + 1), dot.double(x)_(k + 1) = f_(k + 1) \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_(k + 1) \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) u .) $)

由 (B.65) 中的第一个方程可得

#eqn("B.66", $ x_(k + 1) = L_k^(- 1) \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) \[ z^(\( 2 k \)) - h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) \] . $)

将上述方程与 (B.62) 结合得到

#eqn("B.67", $ cases(x_1 = z, x_2 = G_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \[ dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \], x_(i + 1) = L_i^(- 1) \( z^(\( 0 tilde.op 2 i - 1 \)) \, zeta \, t \) \[ z^(\( 2 i \)) - h_i \( z^(\( 0 tilde.op 2 i - 1 \)) \, zeta \, t \) \], quad quad quad quad quad quad i = 2 \, 3 \, dots.h \, k .) $)

对 (B.65) 中第一个方程的两边求导，得到

#eq0($ z^(\( 2 k + 1 \)) = dot(h)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) + dot(L)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) x_(k + 1) + L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) dot(x)_(k + 1) . $)

因此，

#eq0($ z^(\( 2 k + 2 \)) = &  & dot.double(h)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) + dot.double(L)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) x_(k + 1) + dot(L)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) dot(x)_(k + 1)\
 &  & + dot(L)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) dot(x)_(k + 1) + L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) dot.double(x)_(k + 1) . $)

将 (B.65) 中的第二个方程代入上述方程得到

#eqn("B.68", $ z^(\( 2 k + 2 \)) = &  & dot.double(h)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) + dot.double(L)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) x_(k + 1) + 2 dot(L)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) dot(x)_(k + 1)\
 &  & + L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) f_(k + 1) \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \)\
 &  & + L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) G_(k + 1) \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) u \, $)

其中 $x_i \, #h(0em) i = 2 \, 3 \, dots.h \, k $ 及其导数由 (B.67) 给出。取

#eqn("B.69", $ L_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, zeta \, t \) = L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) G_(k + 1) \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \, $)

以及 $h_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, zeta \, t \)$ 如 (6.22) 中那样，可得高阶系统为

#eqn("B.70", $ z^(\( 2 k + 2 \)) = h_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, zeta \, t \) + L ""_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, zeta \, t \) u . $)

最后，由于 $G_k \( x_(1 tilde.op k - 1)^(\( 0 tilde.op 1 \)) \, x_k^(\( 0 tilde.op 1 \)) \, zeta \, t \) \, #h(0em) k = 1 \, 2 \, dots.h \, n $ 的非奇异性以及上述 $L_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, zeta \, t \)$ 的定义，系统(B.70)显然是全驱的。因此，定理在 $n = k + 1$ 的情形下也成立。因此，整个证明完成。

=== B.3.3 定理 6.5 的证明

我们再次使用数学归纳法证明该结果。

首先，让我们考虑 $n = 2$ 的情形。类似地，使用记号 $x_3$ 置于 $u$ 的位置，在这种情况下系统为

#eqn("B.71", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) x_2, x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) x_3 .) $)

由(B.71)中的第一个方程可得

#eqn("B.72", $ x_2 = G_1^(- 1) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \[ x_1^(\( m_1 \)) - f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \] . $)

因此可以得到如下变换：

#eqn("B.73", $ cases(x_1 = z, x_2 = G_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \[ z^(\( m_1 \)) - f_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \]) $)

这进一步给出

#eqn("B.74", $ cases(x_1^(\( i \)) = z^(\( i \)) \, #h(0em) i = 1 tilde.op m_1 - 1, x_2^(\( i \)) eq.delta d_i^(x 2) \( z^((0 tilde.op m_1 + i)) \, zeta \, t \) \, #h(0em) i = 1 tilde.op m_2 - 1) $)

其中

#eq0($ d_i^(x 2) \( z^(\( 0 tilde.op m_1 + i \)) \, zeta \, t \) = frac(upright(d)^i, upright(d) t^i) [G_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \[ z^(\( m_1 \)) - f_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \]] . $)

对(B.71)中第一个方程的两边取 $m_2$ 阶导数，然后将第二个方程代入结果，得到

#eqn("B.75", $ x_1^(\( p_2 \)) = &  & f_1^(\( m_2 \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + frac(upright(d)^(m_2), upright(d) t^(m_2)) \[ G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) x_2 \]\
= &  & f_1^(\( m_2 \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + sum_(k = 0)^(m_2) C \( k \, m_2 \) G_1^(\( m_2 - k \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) x_2^(\( k \))\
= &  & f_1^(\( m_2 \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + sum_(k = 0)^(m_2 - 1) C \( k \, m_2 \) G_1^(\( m_2 - k \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) x_2^(\( k \))\
 &  & + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \)\
 &  & + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) u . $)

进一步，将(B.73)和(B.74)代入上述方程，得到如下高阶系统：

#eqn("B.76", $ z^((p_2)) = h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) + L_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) u \, $)

其中

#eqn("B.77", $ L_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) = &  & G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) \,\
h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) = &  & f_1^(\( m_2 \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \)\
 &  & + sum_(k = 0)^(m_2 - 1) C \( k \, m_2 \) G_1^(\( m_2 - k \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) x_2^(\( k \))\
 &  & + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) . $)

#eqn("B.78", $ L_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) = &  & G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) \,\
h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) = &  & f_1^(\( m_2 \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \)\
 &  & + sum_(k = 0)^(m_2 - 1) C \( k \, m_2 \) G_1^(\( m_2 - k \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) x_2^(\( k \))\
 &  & + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) . $)

进一步，鉴于

#eq0($ h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) = &  & f_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \,\
L_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) = &  & G_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \, $)

上述 (B.78) 在 $n = 2$ 的情形下即为 (6.38)。

最后，由 $G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \)$ 和 $G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \)$ 的非奇异性，以及上述 $L_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \)$ 的定义可知，系统 (B.76) 是全驱的。因此定理在 $n = 2$ 时成立。

现在假设定理在 $n = k$ 时成立。同样，为方便起见，我们仍将 $u$ 记为 $x_(k + 1)$，此时系统为

#eqn("B.79", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) x_2, x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) x_3, #h(2em) #h(2em) #h(2em) #h(2em) dots.v, x_k^(\( m_k \)) = f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) + G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) x_(k + 1)) $)

其在如下变换下

#eqn("B.80", $ cases(x_1 = z, x_2 = G_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \[ z^(\( m_1 \)) - f_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \], x_(i + 1) = L_i^(- 1) \( z^(\( 0 tilde.op p_i - 1 \)) \, zeta \, t \) \[ z^(\( p_i \)) - h_i \( z^(\( 0 tilde.op p_i - 1 \)) \, zeta \, t \) \], quad quad quad quad quad quad quad quad i = 2 \, 3 \, dots.h \, k - 1) $)

可表示为如下全驱系统：

#eqn("B.81", $ z^(\( p_k \)) = h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + L_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) x_(k + 1) \, $)

其中

#eqn("B.82", $ L_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) = L_(k - 1) \( z^(\( 0 tilde.op p_k - 2 \)) \, zeta \, t \) G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) . $)

现在我们来证明当 $n = k + 1$ 时结论也成立。

当 $n = k + 1$ 时，系统的前 $k$ 个方程恰为系统 (B.79)。因此由假设可知，该系统等价于

#eqn("B.83", $ cases(z^(\( p_k \)) = h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + L_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) x_(k + 1), x_(k + 1)^(\( m_(k + 1) \)) = f_(k + 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k + 1) \, zeta \, t \) + G_(k + 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k + 1) \, zeta \, t \) u .) $)

由 (B.83) 中的第一个方程，我们可以得到

#eqn("B.84", $ x_(k + 1) = L_k^(- 1) \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) \[ z^(\( p_k \)) - h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) \] . $)

将上述方程与 (B.80) 结合，得到如下变换

#eqn("B.85", $ cases(x_1 = z, x_2 = G_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \[ z^(\( m_1 \)) - f_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \], x_(i + 1) = L_i^(- 1) \( z^(\( 0 tilde.op p_i - 1 \)) \, zeta \, t \) \[ z^(\( p_i \)) - h_i \( z^(\( 0 tilde.op p_i - 1 \)) \, zeta \, t \) \], quad quad quad quad quad quad quad quad i = 2 \, 3 \, dots.h \, k) $)

由此进一步得到

#eqn("B.86", $ cases(x_1^(\( i \)) = z^(\( i \)) \, #h(0em) i = 1 tilde.op m_1 - 1, x_j^(\( i \)) =^Delta d_i^(x j) \( z^((0 tilde.op p_(j - 1) + i)) \, zeta \, t \) \, #h(0em) i = 1 tilde.op m_j - 1 \, #h(0em) j = 2 tilde.op k + 1 .) $)

对 (B.83) 中第一个方程两边取 $m_(k + 1)$ 阶导数，然后将第二个方程代入所得结果，得到

#eqn("B.87", $ z^(\( p_(k + 1) \)) = &  & h_k^(\( m_(k + 1) \)) \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + [L_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) x_(k + 1)]^(\( m_(k + 1) \))\
= &  & h_k^(\( m_(k + 1) \)) \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + sum_(j = 0)^(m_(k + 1)) C \( j \, m_(k + 1) \) L_k^(\( m_(k + 1) - j \)) \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) x_(k + 1)^(\( j \))\
= &  & h_k^(\( m_(k + 1) \)) \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + sum_(j = 0)^(m_(k + 1) - 1) C \( j \, m_(k + 1) \) L_k^(\( m_(k + 1) - j \)) \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) x_(k + 1)^(\( j \))\
 &  & + L_k \( x_1^(\( 0 tilde.op m_(k + 1) - 1 \)) \, zeta \, t \) f_(k + 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k + 1) \, zeta \, t \)\
 &  & + L_k \( x_1^(\( 0 tilde.op m_(k + 1) - 1 \)) \, zeta \, t \) G_(k + 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k + 1) \, zeta \, t \) u . $)

进一步，将 (B.85) 和 (B.86) 代入上述方程，我们可以得到如下高阶全驱系统：

#eqn("B.88", $ z^(\( p_(k + 1) \)) = h_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, zeta \, t \) + L_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, zeta \, t \) u \, $)

其中

#eqn("B.89", $ &  & L_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, zeta \, t \)\
= &  & L_k \( x_1^(\( 0 tilde.op m_(k + 1) - 1 \)) \, zeta \, t \) G_(k + 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k + 1) \, zeta \, t \)\
= &  & G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \)\
 &  & times G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) dots.h.c G_(k + 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k + 1) \, zeta \, t \) \, $)

且 $h_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, zeta \, t \)$ 由 (6.38) 给出。

最后，由 $G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \)$（$k = 1 \, 2 \, dots.h \, n $）的非奇异性，以及上述 $L_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, zeta \, t \)$ 的定义可知，系统 (B.88) 是全驱的。因此定理在 $n = k + 1$ 的情形下成立。从而整个证明完成。

== B.4 第7章定理的证明

=== B.4.1 定理7.2的证明

同样，我们可以通过 $n$ 步归纳法证明该定理。

第1步：对于第一个子系统，我们已经有了

#eqn("B.90", $ dot(macron(x))_12 & = macron(f)_1 \( macron(x)_12 \) + macron(G)_1 \( macron(x)_12 \) macron(x)_21\
 & = L_1 \( macron(x)_12 \) + macron(G)_(1 tilde.op 1) \( macron(x)_12 \) macron(x)_21 . $)

第i步（$2 lt.eq i lt.eq n - 1 \)$）：假设

#eqn("B.91", $ macron(x)_(p 2)^(\( i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) = &  & L_(i - 1) (macron(x)_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))\
 &  & + macron(G)_(1 tilde.op i - 1) (macron(x)_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1)) macron(x)_(i 1) \, $)

然后我们证明

#eqn("B.92", $ macron(x)_(p 2)^(\( i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i) = L_i (macron(x)_(p 2)^(\( 0 tilde.op i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i)) + macron(G)_(1 tilde.op i) (macron(x)_(p 2)^(\( 0 tilde.op i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i)) macron(x)_(i + 1 \, 1) . $)

由(B.91)可得

#eqn("B.93", $ macron(x)_(i 1) = macron(G)_(1 tilde.op i - 1)^(- 1) \( dot.op \) (macron(x)_(p 2)^(\( i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (macron(x)_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))) . $)

同时，回顾系统(7.33)，我们有以下方程：

#eqn("B.94", $ cases(dot(macron(x))_(i 1) = macron(f)_(i 1) \( macron(x)_(2 tilde.op i \, 1) \, macron(x)_(1 tilde.op i \, 2) \) + mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) macron(G)_i \( macron(x)_(2 tilde.op i \, 1) \, macron(x)_(1 tilde.op i \, 2) \) macron(x)_(i + 1 \, 1), dot(macron(x))_(i 2) = macron(f)_(i 2) \( macron(x)_(2 tilde.op i \, 1) \, macron(x)_(1 tilde.op i \, 2) \) + mat(delim: "[", 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) macron(G)_i \( macron(x)_(2 tilde.op i \, 1) \, macron(x)_(1 tilde.op i \, 2) \) macron(x)_(i + 1 \, 1) .) $)

接下来，对式(B.91)两边求导并将(B.94)的第一个方程代入结果，我们得到

#eqn("B.95", $ &  & macron(x)_(p 2)^(\( i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1)\
= &  & dot(L)_(i - 1) (dot.op) + dot(macron(G))_(1 tilde.op i - 1) (dot.op) macron(x)_(i 1) + macron(G)_(1 tilde.op i - 1) (dot.op) dot(macron(x))_(i 1)\
= &  & dot(L)_(i - 1) (dot.op) + dot(macron(G))_(1 tilde.op i - 1) (dot.op) macron(x)_(i 1)\
 &  & + macron(G)_(1 tilde.op i - 1) (dot.op) (macron(f)_(i 1) (dot.op) + mat(delim: "[", I_(r_(i - 1)), 0) macron(Q)_(i - 1)^(- 1) (dot.op) macron(G)_i (dot.op) macron(x)_(i + 1 \, 1))\
= &  & dot(L)_(i - 1) (dot.op) + dot(macron(G))_(1 tilde.op i - 1) (dot.op) macron(x)_(i 1) + macron(G)_(1 tilde.op i - 1) (dot.op) macron(f)_(i 1) (dot.op)\
 &  & + mat(delim: "[", macron(G)_(1 tilde.op i - 1) (dot.op), 0) macron(Q)_(i - 1)^(- 1) (dot.op) macron(G)_i (dot.op) macron(x)_(i + 1 \, 1) . $)

将(B.95)与(B.94)的最后一个方程结合，可以得到

#eqn("B.96", $ macron(x)_(p 2)^(\( i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i) = L_i (macron(x)_(p 2)^(\( 0 tilde.op i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i)) + macron(G)_(1 tilde.op i) (macron(x)_(p 2)^(\( 0 tilde.op i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i)) macron(x)_(i + 1 \, 1) \, $)

其中

#eqn("B.97", $ L_i (dot.op) & = mat(delim: "[", dot(L)_(i - 1) (dot.op) + dot(macron(G))_(1 tilde.op i - 1) (dot.op) macron(x)_(i 1) + macron(G)_(1 tilde.op i - 1) (dot.op) macron(f)_(i 1) (dot.op); macron(f)_(i 2) (dot.op)) \,\
macron(G)_(1 tilde.op i) (dot.op) & = mat(delim: "[", macron(G)_(1 tilde.op i - 1) (dot.op), 0; 0, I_(r_i - r_(i - 1))) macron(Q)_(i - 1)^(- 1) (dot.op) macron(G)_i (dot.op) . $)

第n步：基于前面的 $n - 1$ 步，我们可以得到

#eqn("B.98", $ macron(x)_(i 1) = &  & macron(G)_(1 tilde.op i - 1)^(- 1) (macron(x)_(p 2)^(\( i - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (macron(x)_(p 2)^(\( 0 tilde.op i - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1))) \,\
 &  & med med med med med med med med med med med med med med med med med med med med i = 2 \, 3 \, dots.h.c \, n - 1 \, $)

以及

#eqn("B.99", $ macron(x)_(p 2)^(\( n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n - 1) = &  & L_(n - 1) (macron(x)_(p 2)^(\( 0 tilde.op n - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n - 1))\
 &  & + macron(G)_(1 tilde.op n - 1) (macron(x)_(p 2)^(\( 0 tilde.op n - 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n - 1)) macron(x)_(n 1) \, $)

其中 $L_i \( dot.op \)$ 和 $macron(G)_(1 tilde.op i)$ 由以下迭代给出

#eqn("B.100", $ &  & L_(i + 1) (macron(x)_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1))\
= &  & mat(delim: "[", dot(L)_i (dot.op) + dot(macron(G))_(1 tilde.op i) (dot.op) macron(x)_(i + 1 \, 1) + macron(G)_(1 tilde.op i) (dot.op) macron(f)_(i + 1 \, 1) (dot.op); macron(f)_(i + 1 \, 2) (dot.op)) \,\
 &  & macron(G)_(1 tilde.op i + 1) (macron(x)_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1))\
= &  & mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) macron(Q)_i^(- 1) (dot.op) macron(G)_(i + 1) (dot.op) \,\
 &  & med med med med med med med med med med med med med med med i = 1 \, 2 \, dots.h.c \, n - 2 . $)

#eqn("B.101", $ &  & L_(i + 1) (macron(x)_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1))\
= &  & mat(delim: "[", dot(L)_i (dot.op) + dot(macron(G))_(1 tilde.op i) (dot.op) macron(x)_(i + 1 \, 1) + macron(G)_(1 tilde.op i) (dot.op) macron(f)_(i + 1 \, 1) (dot.op); macron(f)_(i + 1 \, 2) (dot.op)) \,\
 &  & macron(G)_(1 tilde.op i + 1) (macron(x)_(p 2)^(\( 0 tilde.op i + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i + 1))\
= &  & mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) macron(Q)_i^(- 1) (dot.op) macron(G)_(i + 1) (dot.op) \,\
 &  & med med med med med med med med med med med med med med med i = 1 \, 2 \, dots.h.c \, n - 2 . $)

同时，回顾(7.33)，我们有以下方程：

#eqn("B.102", $ cases(dot(macron(x))_(n 1) = macron(f)_(n 1) \( macron(x)_(2 tilde.op n \, 1) \, macron(x)_(1 tilde.op n \, 2) \) + mat(delim: "[", I_(r_(n - 1)), 0) macron(Q)_(n - 1)^(- 1) macron(G)_n \( macron(x)_(2 tilde.op n \, 1) \, macron(x)_(1 tilde.op n \, 2) \) macron(u)_1, dot(macron(x))_(n 2) = macron(f)_(n 2) \( macron(x)_(2 tilde.op n \, 1) \, macron(x)_(1 tilde.op n \, 2) \) + mat(delim: "[", 0, I_(r_n - r_(n - 1))) macron(Q)_(n - 1)^(- 1) macron(G)_n \( macron(x)_(2 tilde.op n \, 1) \, macron(x)_(1 tilde.op n \, 2) \) macron(u)_1 .) $)

与前面步骤中的讨论类似，对(B.99)两边求导并将(B.102)的第一个方程代入结果，我们得到

#eqn("B.103", $ macron(x)_(p 2)^(\( n + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n - 1) = &  & dot(L)_(n - 1) + dot(macron(G))_(1 tilde.op n - 1) macron(x)_(n 1) + macron(G)_(1 tilde.op n - 1) dot(macron(x))_(n 1)\
= &  & dot(L)_(n - 1) + dot(macron(G))_(1 tilde.op n - 1) macron(x)_(n 1) + macron(G)_(1 tilde.op n - 1) macron(f)_(n 1)\
 &  & + mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0) macron(Q)_(n - 1)^(- 1) macron(G)_n macron(u)_1 . $)

将(B.103)与(B.102)的最后一个方程结合得到

#eqn("B.104", $ macron(x)_(p 2)^(\( 0 tilde.op n + 1 - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n) = L_n (macron(x)_(p 2)^(\( 0 tilde.op n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) + macron(G)_(1 tilde.op n) (macron(x)_(p 2)^(\( 0 tilde.op n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) macron(u)_1 \, $)

其中

#eqn("B.105", $ L_n (dot.op) & = mat(delim: "[", dot(L)_(n - 1) (dot.op) + dot(macron(G))_(1 tilde.op n - 1) (dot.op) macron(x)_(n 1) + macron(G)_(1 tilde.op n - 1) (dot.op) macron(f)_(n 1) (dot.op); f_(n 2) (dot.op)) \,\
macron(G)_(1 tilde.op n) & = mat(delim: "[", macron(G)_(1 tilde.op n - 1) (dot.op), 0; 0, I_(r_n - r_(n - 1))) macron(Q)_(n - 1)^(- 1) (dot.op) macron(G)_n (dot.op) . $)

#eqn("B.106", $ L_n (dot.op) & = mat(delim: "[", dot(L)_(n - 1) (dot.op) + dot(macron(G))_(1 tilde.op n - 1) (dot.op) macron(x)_(n 1) + macron(G)_(1 tilde.op n - 1) (dot.op) macron(f)_(n 1) (dot.op); f_(n 2) (dot.op)) \,\
macron(G)_(1 tilde.op n) & = mat(delim: "[", macron(G)_(1 tilde.op n - 1) (dot.op), 0; 0, I_(r_n - r_(n - 1))) macron(Q)_(n - 1)^(- 1) (dot.op) macron(G)_n (dot.op) . $)

由 $macron(G)_(1 tilde.op n) (dot.op)$ 的定义可知，$macron(G)_(1 tilde.op n) (dot.op)$ 对任意 $(macron(x)_(p 2)^(\( 0 tilde.op n - p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n)) in bb(R)^(pi.alt_0)$ 都是非奇异的，其中 $pi.alt_0 = sum_(i = 1)^n \( n - i \) (r_i - r_(i - 1)) .$ 因此，系统 (B.104)（与系统 (7.35) 相同）是一个 FAS。

上述过程证明了该定理。

=== B.4.2 定理 7.3 的证明

我们通过 $n$ 步归纳法证明该定理。

步骤 1：当 $i = 1 $ 时，我们有

#eqn("B.107", $ dot.double(x)_1 & = f_1 (x_1^(\( 0 tilde.op 1 \))) + macron(G)_1 x_21\
 & = L_1 (x_1^(\( 0 tilde.op 1 \))) + macron(G)_(1 tilde.op 1) x_21 . $)

步骤 $upright(bold(i))$($2 lt.eq i lt.eq n - 1 \)$)：假设

#eqn("B.108", $ mat(delim: "[", x_1^(\( 2 i - 2 \)); x_22^(\( 2 i - 4 \)); dots.v; x_(i - 1 \, 2)^(\( 2 \))) = L_(i - 1) (x_1^(\( 0 tilde.op 2 i - 3 \)) \, x_(p 2)^(\( 0 tilde.op 2 i - 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i - 1)) + macron(G)_(1 tilde.op i - 1) x_(i 1) \, $)

则我们证明

#eq0($ mat(delim: "[", x_1^(\( 2 i \)); x_22^(\( 2 i - 2 \)); dots.v; x_(i 2)^(\( 2 \))) = L_i (x_1^(\( 0 tilde.op 2 i - 1 \)) \, x_(p 2)^(\( 0 tilde.op 2 i + 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i)) + macron(G)_(1 tilde.op i) x_(i + 1 \, 1) . $)

由 (B.108) 可得

#eq0($ x_(i 1) = macron(G)_(1 tilde.op i - 1)^(- 1) (x_(p 2)^(\( 2 i - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_1^(\( 0 tilde.op 2 i - 3 \)) \, x_(p 2)^(\( 0 tilde.op 2 i - 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i - 1))) . $)

我们还从系统 (7.38) 回忆以下方程：

#eqn("B.109", $ cases(dot.double(x)_(i 1) = f_(i 1) + mat(delim: "[", I_(r_(i - 1)), 0) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1), dot.double(x)_(i 2) = f_(i 2) + mat(delim: "[", 0, I_(r_i - r_(i - 1))) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1) .) $)

接下来，对式 (B.108) 两边取二阶导数，并将 (B.109) 的第一个方程代入所得结果，我们得到

#eqn("B.110", $ mat(delim: "[", x_1^(\( 2 i \)); x_22^(\( 2 i - 2 \)); dots.v; x_(i - 1 \, 2)^(\( 4 \))) & = dot.double(L)_(i - 1) + macron(G)_(1 tilde.op i - 1) dot.double(x)_(i 1)\
 & = dot.double(L)_(i - 1) + macron(G)_(1 tilde.op i - 1) (f_(i 1) + mat(delim: "[", I_(r_(i - 1)), 0) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1))\
 & = dot.double(L)_(i - 1) + macron(G)_(1 tilde.op i - 1) f_(i 1) + mat(delim: "[", macron(G)_(1 tilde.op i - 1), 0) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1) . $)

通过将 (B.110) 与 (B.109) 的最后一个方程结合，可以得到

#eq0($ mat(delim: "[", x_1^(\( 2 i \)); x_22^(\( 2 i - 2 \)); dots.v; x_(i 2)^(\( 2 \))) = L_i (x_1^(\( 0 tilde.op 2 i - 1 \)) \, x_(p 2)^(\( 0 tilde.op 2 i - 2 p + 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i)) + macron(G)_(1 tilde.op i) x_(i + 1 \, 1) \, $)

其中

#eqn("B.111", $ L_i (dot.op) & = mat(delim: "[", dot.double(L)_(i - 1) (dot.op) + macron(G)_(1 tilde.op i - 1) (dot.op) f_(i 1) (dot.op); f_(i 2) (dot.op)) \,\
macron(G)_(1 tilde.op i) (dot.op) & = mat(delim: "[", macron(G)_(1 tilde.op i - 1) (dot.op), 0; 0, I_(r_i - r_(i - 1))) Q_(i - 1)^(- 1) macron(G)_i (dot.op) . $)

#eqn("B.112", $ L_i (dot.op) & = mat(delim: "[", dot.double(L)_(i - 1) (dot.op) + macron(G)_(1 tilde.op i - 1) (dot.op) f_(i 1) (dot.op); f_(i 2) (dot.op)) \,\
macron(G)_(1 tilde.op i) (dot.op) & = mat(delim: "[", macron(G)_(1 tilde.op i - 1) (dot.op), 0; 0, I_(r_i - r_(i - 1))) Q_(i - 1)^(- 1) macron(G)_i (dot.op) . $)

步骤 n：基于前面的 $n - 1$ 步，我们可以得到

#eq0($ x_(i 1) = &  & macron(G)_(1 tilde.op i - 1)^(- 1) (x_(p 2)^(\( 2 i - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_1^(\( 0 tilde.op 2 i - 3 \)) \, x_(p 2)^(\( 0 tilde.op 2 i - 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i - 1))) \,\
 &  & med med med med med med med med med med med med med med med med med med med med med med med med med med med med med med med med med med med i = 2 \, 3 \, dots.h.c \, n - 1 \, $)

以及

#eqn("B.113", $ mat(delim: "[", x_1^(\( 2 n - 2 \)); x_22^(\( 2 n - 4 \)); dots.v; x_(n - 1 \, 2)^(\( 2 \))) = L_(n - 1) (x_1^(\( 0 tilde.op 2 n - 3 \)) \, x_(p 2)^(\( 0 tilde.op 2 n - 1 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op n - 1)) + macron(G)_(1 tilde.op n - 1) x_(n 1) \, $)

其中，对于 $i = 1 \, 2 \, dots.h.c \, n - 2 \,$

#eqn("B.114", $ L_(i + 1) (dot.op) & = mat(delim: "[", dot.double(L)_i (dot.op) + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) . $)

#eqn("B.115", $ L_(i + 1) (dot.op) & = mat(delim: "[", dot.double(L)_i (dot.op) + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) . $)

我们从 (7.38) 回忆以下方程：

#eqn("B.116", $ cases(dot.double(x)_(n 1) = f_(n 1) + mat(delim: "[", I_(r_(n - 1)), 0) Q_(n - 1)^(- 1) macron(G)_n u_1, dot.double(x)_(n 2) = f_(n 2) + mat(delim: "[", 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n u_1 .) $)

与前几步的讨论类似，对 (B.113) 两边取二阶导数，并将 (B.116) 的第一个方程代入所得结果，我们得到

#eqn("B.117", $ &  & x_(p 2)^(\( 2 n + 2 - 2 p \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n - 1)\
= &  & dot.double(L)_(n - 1) + macron(G)_(1 tilde.op n - 1) dot.double(x)_(n 1)\
= &  & dot.double(L)_(n - 1) + macron(G)_(1 tilde.op n - 1) (f_(n 1) + mat(delim: "[", I_(r_(n - 1)), 0) Q_(n - 1)^(- 1) macron(G)_n u_1)\
= &  & dot.double(L)_(n - 1) + macron(G)_(1 tilde.op n - 1) f_(n 1) + mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0) Q_(n - 1)^(- 1) macron(G)_n u_1 . $)

将 (B.117) 与 (B.116) 的最后一个方程结合给出

#eqn("B.118", $ mat(delim: "[", x_1^(\( 2 n \)); x_22^(\( 2 n - 2 \)); dots.v; x_(n 2)^(\( 2 \))) = L_n (x_1^(\( 0 tilde.op 2 n - 1 \)) \, x_(p 2)^(\( 0 tilde.op 2 n - 2 p + 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op n)) + macron(G)_(1 tilde.op n) u_1 \, $)

其中

#eqn("B.119", $ L_n & = mat(delim: "[", dot.double(L)_(n - 1) + macron(G)_(1 tilde.op n - 1) f_(n 1); f_(n 2)) \,\
macron(G)_(1 tilde.op n) & = mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0; 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n . $)

#eqn("B.120", $ L_n & = mat(delim: "[", dot.double(L)_(n - 1) + macron(G)_(1 tilde.op n - 1) f_(n 1); f_(n 2)) \,\
macron(G)_(1 tilde.op n) & = mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0; 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n . $)

由 $macron(G)_(1 tilde.op n)$ 的定义可知，$macron(G)_(1 tilde.op n)$ 是可逆的。因此，系统 (B.118)（其与系统 (7.40) 相同）是全驱的。

由于上述过程，定理的结论成立。

=== B.4.3 定理 7.5 的证明

我们通过 $n$ 步归纳法证明该定理。

步骤 1：对于 $i = 1 $ 的情形，我们有

#eqn("B.121", $ x_1^(\( m_1 \)) & = f_1 (x_1^(\( 0 tilde.op m_1 - 1 \))) + macron(G)_1 x_21\
 & = L_1 \( x_1^(\( 0 tilde.op q_(1 tilde.op 1) - 1 \)) \) + macron(G)_(1 tilde.op 1) x_21 . $)

步骤 $upright(bold(i))$（$2 lt.eq i lt.eq n - 1 \)$：假设

#eqn("B.122", $ mat(delim: "[", x_1^(\( q_(1 tilde.op i - 1) \)); x_22^(\( q_(2 tilde.op i - 1) \)); dots.v; x_(i - 1 \, 2)^(\( q_(i - 1 tilde.op i - 1) \))) = &  & L_(i - 1) (x_1^(\( 0 tilde.op q_(1 tilde.op i - 1) - 1 \)) \, x_(p 2)^(\( 0 tilde.op q_(p tilde.op i - 1) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i - 1))\
 &  & + macron(G)_(1 tilde.op i - 1) x_(i 1) \, $)

则我们证明

#eq0($ mat(delim: "[", x_1^(\( q_(1 tilde.op i) \)); x_22^(\( q_(2 tilde.op i) \)); dots.v; x_(i 2)^(\( q_(i tilde.op i) \))) = L_i (x_1^(\( 0 tilde.op q_(1 tilde.op i) - 1 \)) \, x_(p 2)^(\( 0 tilde.op q_(p tilde.op i) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i)) + macron(G)_(1 tilde.op i) x_(i + 1 \, 1) . $)

由 (B.122) 可得

#eq0($ x_(i 1) = macron(G)_(1 tilde.op i - 1)^(- 1) (x_(p 2)^(\( q_(p tilde.op i - 1) \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_1^(\( 0 tilde.op q_(1 tilde.op i - 1) - 1 \)) \, x_(p 2)^(\( 0 tilde.op q_(p tilde.op i - 1) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i - 1))) . $)

我们还回顾系统 (7.56) 中的以下方程：

#eqn("B.123", $ cases(x_(i 1)^(\( m_i \)) = f_(i 1) + mat(delim: "[", I_(r_(i - 1)), 0) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1), x_(i 2)^(\( m_i \)) = f_(i 2) + mat(delim: "[", 0, I_(r_i - r_(i - 1))) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1) .) $)

接下来，对等式 (B.122) 两边取 $m_i$ 阶导数，并将 (B.123) 的第一个方程代入所得结果，我们得到

#eqn("B.124", $ mat(delim: "[", x_1^(\( q_(1 tilde.op i) \)); x_22^(\( q_(2 tilde.op i) \)); dots.v; x_(i - 1 \, 2)^(\( q_(i - 1 tilde.op i) \))) & = L_(i - 1)^(\( m_i \)) + macron(G)_(1 tilde.op i - 1) x_(i 1)^(\( m_i \))\
 & = L_(i - 1)^(\( m_i \)) + macron(G)_(1 tilde.op i - 1) (f_(i 1) + mat(delim: "[", I_(r_(i - 1)), 0) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1))\
 & = L_(i - 1)^(\( m_i \)) + macron(G)_(1 tilde.op i - 1) f_(i 1) + mat(delim: "[", macron(G)_(1 tilde.op i - 1), 0) Q_(i - 1)^(- 1) macron(G)_i x_(i + 1 \, 1) . $)

通过将 (B.124) 与 (B.123) 的最后一个方程结合，可得

#eq0($ mat(delim: "[", x_1^(\( q_(1 tilde.op i) \)); x_22^(\( q_(2 tilde.op i) \)); dots.v; x_(i 2)^(\( q_(i tilde.op i) \))) = L_i (x_1^(\( 0 tilde.op q_(1 tilde.op i) - 1 \)) \, x_(p 2)^(\( 0 tilde.op q_(p tilde.op i) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i)) + macron(G)_(1 tilde.op i) x_(i + 1 \, 1) \, $)

其中

#eqn("B.125", $ L_i (dot.op) & = mat(delim: "[", L_(i - 1)^(\( m_i \)) (dot.op) + macron(G)_(1 tilde.op i - 1) f_(i 1) (dot.op); f_(i 2) (dot.op)) \,\
macron(G)_(1 tilde.op i) & = mat(delim: "[", macron(G)_(1 tilde.op i - 1), 0; 0, I_(r_i - r_(i - 1))) Q_(i - 1)^(- 1) macron(G)_i . $)

#eqn("B.126", $ L_i (dot.op) & = mat(delim: "[", L_(i - 1)^(\( m_i \)) (dot.op) + macron(G)_(1 tilde.op i - 1) f_(i 1) (dot.op); f_(i 2) (dot.op)) \,\
macron(G)_(1 tilde.op i) & = mat(delim: "[", macron(G)_(1 tilde.op i - 1), 0; 0, I_(r_i - r_(i - 1))) Q_(i - 1)^(- 1) macron(G)_i . $)

步骤 n：基于前面的 $n - 1$ 步，我们可以得到

#eq0($ &  & x_(i 1)\
= &  & macron(G)_(1 tilde.op i - 1)^(- 1) (x_(p 2)^(\( q_(p tilde.op i - 1) \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op i - 1) - L_(i - 1) (x_1^(\( 0 tilde.op q_(1 tilde.op i - 1) - 1 \)) \, x_(p 2)^(\( 0 tilde.op q_(p tilde.op i - 1) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op i - 1))) \,\
 &  & med med med med med med med med med med med med med med med med med med med med med med med med med med med med med med i = 2 \, 3 \, dots.h.c \, n - 1 \, $)

并且

#eqn("B.127", $ mat(delim: "[", x_1^(\( q_(1 tilde.op n - 1) \)); x_22^(\( q_(2 tilde.op n - 1) \)); dots.v; x_(i 2)^(\( q_(n - 1 tilde.op n - 1) \))) = L_(n - 1) (x_1^(\( 0 tilde.op q_(1 tilde.op n - 1) - 1 \)) \, x_(p 2)^(\( 0 tilde.op q_(p tilde.op n - 1) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op n - 1)) + macron(G)_(1 tilde.op n - 1) x_(n 1) \, $)

其中，对于 $i = 1 \, 2 \, dots.h.c \, n - 2 \,$

#eqn("B.128", $ L_(i + 1) (dot.op) & = mat(delim: "[", L_i^(\( m_(i + 1) \)) (dot.op) + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) . $)

#eqn("B.129", $ L_(i + 1) (dot.op) & = mat(delim: "[", L_i^(\( m_(i + 1) \)) (dot.op) + macron(G)_(1 tilde.op i) f_(i + 1 \, 1) (dot.op); f_(i + 1 \, 2) (dot.op)) \,\
macron(G)_(1 tilde.op i + 1) & = mat(delim: "[", macron(G)_(1 tilde.op i), 0; 0, I_(r_(i + 1) - r_i)) Q_i^(- 1) macron(G)_(i + 1) . $)

我们从 (7.56) 回顾以下方程：

#eqn("B.130", $ cases(x_(n 1)^(\( m_n \)) = f_(n 1) + mat(delim: "[", I_(r_(n - 1)), 0) Q_(n - 1)^(- 1) macron(G)_n u_1, x_(n 2)^(\( m_n \)) = f_(n 2) + mat(delim: "[", 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n u_1 .) $)

与前面步骤的讨论类似，对 (B.127) 两边取 $m_i$ 阶导数，并将 (B.130) 的第一个方程代入所得结果，我们得到

#eqn("B.131", $ &  & x_(p 2)^(\( q_(p tilde.op n) \)) #scale(x: 180%, y: 180%)[|]_(p = 1 tilde.op n - 1)\
= &  & L_(n - 1)^((m_n)) + macron(G)_(1 tilde.op n - 1) x_(n 1)^(\( m_n \))\
= &  & L_(n - 1)^((m_n)) + macron(G)_(1 tilde.op n - 1) f_(n 1) + mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0) Q_(n - 1)^(- 1) macron(G)_n u_1 . $)

将 (B.131) 与 (B.130) 的最后一个方程结合，可得

#eqn("B.132", $ mat(delim: "[", x_1^(\( q_(1 tilde.op n) \)); x_22^(\( q_(2 tilde.op n) \)); dots.v; x_(n 2)^(\( q_(n tilde.op n) \))) = L_n (x_1^(\( 0 tilde.op q_(1 tilde.op n) - 1 \)) \, x_(p 2)^(\( 0 tilde.op q_(p tilde.op n) - 1 \)) #scale(x: 180%, y: 180%)[|]_(p = 2 tilde.op n)) + macron(G)_(1 tilde.op n) u_1 \, $)

其中

#eqn("B.133", $ L_n (dot.op) & = mat(delim: "[", L_(n - 1)^(\( m_n \)) (dot.op) + macron(G)_(1 tilde.op n - 1) f_(n 1) (dot.op); f_(n 2) (dot.op)) \,\
macron(G)_(1 tilde.op n) & = mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0; 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n . $)

#eqn("B.134", $ L_n (dot.op) & = mat(delim: "[", L_(n - 1)^(\( m_n \)) (dot.op) + macron(G)_(1 tilde.op n - 1) f_(n 1) (dot.op); f_(n 2) (dot.op)) \,\
macron(G)_(1 tilde.op n) & = mat(delim: "[", macron(G)_(1 tilde.op n - 1), 0; 0, I_(r_n - r_(n - 1))) Q_(n - 1)^(- 1) macron(G)_n . $)

由 $macron(G)_(1 tilde.op n)$ 的定义可知，$macron(G)_(1 tilde.op n)$ 可逆。因此，与系统 (7.58) 相同的系统 (B.132) 是全驱的。

由于上述过程，定理的结论显然成立。

== B.5 第8章定理的证明

=== B.5.1 定理 8.1 的证明

我们使用数学归纳法证明这一结果。

步骤 1 $n = 2$ 和 $3$ 的情形

首先，考虑 $n = 2$ 的情形。在这种情况下，系统为

#eqn("B.135", $ cases(dot(x)_1 = f_1 \( x_1 \, zeta \, t \) + g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), dot(x)_2 = f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_(1 tilde.op 2) \, u \, zeta \, t \) .) $)

由 (B.135) 中的第一个方程，我们可以解出 $x_2$ 如下：

#eqn("B.136", $ x_2 = g_1^(- 1) \( x_1 \, y_1 \, zeta \, t \) \, y_1 = dot(x)_1 - f_1 \( x_1 \, zeta \, t \) \, $)

由此得到以下变换：

#eqn("B.137", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z \, y_1 \, zeta \, t \) \, y_1 = dot(z) - f_1 \( z \, zeta \, t \) .) $)

接下来，对 (B.135) 中第一个方程的两边求导，并将第二个方程代入所得结果，得到

#eqn("B.138", $ dot.double(x)_1 = &  & dot(f)_1 \( x_1 \, zeta \, t \) + dot(g) ""_1 \( x_(1 tilde.op 2) \, zeta \, t \)\
= &  & dot(f)_1 \( x_1 \, zeta \, t \) + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_1) dot(x)_1 + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_2) dot(x)_2\
 &  & + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial zeta) dot(zeta) + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial t)\
= &  & dot(f)_1 \( x_1 \, zeta \, t \) + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_1) (f_1 \( x_1 \, zeta \, t \) + g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \))\
 &  & + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_2) (f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_(1 tilde.op 2) \, u \, zeta \, t \))\
 &  & + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial zeta) dot(zeta) + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial t) . $)

进一步，将 (B.137) 代入上述方程，得到以下二阶全驱系统：

#eqn("B.139", $ dot.double(z) = h_2 (z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t) + l ""_2 (z^(\( 0 tilde.op 1 \)) \, u \, zeta \, t) \, $)

其中

#eqn("B.140", $ h_2 (z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t) = &  & dot(f)_1 \( z \, zeta \, t \) + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_1) (f_1 \( x_1 \, zeta \, t \) + g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \))\
 &  & + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_2) f_2 \( x_(1 tilde.op 2) \, zeta \, t \)\
 &  & + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial zeta) dot(zeta) + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial t) \,\
l ""_2 (z^(\( 0 tilde.op 1 \)) \, u \, zeta \, t) = &  & frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_2) g ""_2 \( x_(1 tilde.op 2) \, u \, zeta \, t \) \, $)

#eqn("B.141", $ h_2 (z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t) = &  & dot(f)_1 \( z \, zeta \, t \) + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_1) (f_1 \( x_1 \, zeta \, t \) + g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \))\
 &  & + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_2) f_2 \( x_(1 tilde.op 2) \, zeta \, t \)\
 &  & + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial zeta) dot(zeta) + frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial t) \,\
l ""_2 (z^(\( 0 tilde.op 1 \)) \, u \, zeta \, t) = &  & frac(partial g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), partial x_2) g ""_2 \( x_(1 tilde.op 2) \, u \, zeta \, t \) \, $)

并且上述两个方程中的变量 $x_2$ 应替换为 (B.137) 中的第二个方程。鉴于 $h_1 \( z \, zeta \, t \) = f_1 \( x_1 \, zeta \, t \)$ 和 $l ""_1 \( z \, x_2 \, zeta \, t \) = g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \)$，上述 (B.140) 给出了 $n = 2$ 情形下的公式 (8.9)。

为清楚起见，我们还要考虑 $n = 3$ 的情形。在这种情况下，系统为

#eqn("B.142", $ cases(dot.double(z) = h_2 (z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t) + l ""_2 (z^(\( 0 tilde.op 1 \)) \, u \, zeta \, t), dot(x)_3 = f_3 \( x_(1 tilde.op 3) \, zeta \, t \) + g ""_3 \( x_(1 tilde.op 3) \, u \, zeta \, t \) .) $)

通过将 (B.142) 第一个方程中的 $u$ 替换为变量 $x_3$，可得

#eqn("B.143", $ x_3 = l_2^(- 1) \( z^(\( 0 tilde.op 1 \)) \, y_2 \, zeta \, t \) \, y_2 = dot.double(z) - h_2 (z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t) \, $)

由此得到以下变换：

#eqn("B.144", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z \, y_1 \, zeta \, t \) \, y_1 = dot(z) - f_1 \( z \, zeta \, t \), x_3 = l_2^(- 1) \( z^(\( 0 tilde.op 1 \)) \, y_2 \, zeta \, t \) \, #h(0em) y_2 = dot.double(z) - h_2 (z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t) .) $)

接下来，对(B.139)求导，将 $u$ 替换为 $x_3$，并将(B.142)中的第二个方程代入结果，得到

#eqn("B.145", $ accent(z, ⃛) & = dot(h)_2 (z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t) + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial z^(\( 0 tilde.op 1 \))) dot(z)^(\( 0 tilde.op 1 \))\
 & quad + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial zeta) dot(zeta) + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial t)\
 & quad + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial x_3) (f_3 \( x_(1 tilde.op 3) \, zeta \, t \) + g ""_3 \( x_(1 tilde.op 3) \, u \, zeta \, t \))\
 & = h_3 (z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t) + l ""_3 (z^(\( 0 tilde.op 2 \)) \, u \, zeta^(\( 0 tilde.op 1 \)) \, t) \, $)

其中

#eqn("B.146", $ h_3 (z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t) & = dot(h)_2 (z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t) + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial z^(\( 0 tilde.op 1 \))) dot(z)^(\( 0 tilde.op 1 \))\
 & quad + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial zeta) dot(zeta) + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial t)\
 & quad + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial x_3) f_3 \( x_(1 tilde.op 3) \, zeta \, t \) \,\
l ""_3 (z^(\( 0 tilde.op 2 \)) \, u \, zeta^(\( 0 tilde.op 1 \)) \, t) & = frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial x_3) g ""_3 \( x_(1 tilde.op 3) \, u \, zeta \, t \) \, $)

#eqn("B.147", $ h_3 (z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t) & = dot(h)_2 (z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t) + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial z^(\( 0 tilde.op 1 \))) dot(z)^(\( 0 tilde.op 1 \))\
 & quad + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial zeta) dot(zeta) + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial t)\
 & quad + frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial x_3) f_3 \( x_(1 tilde.op 3) \, zeta \, t \) \,\
l ""_3 (z^(\( 0 tilde.op 2 \)) \, u \, zeta^(\( 0 tilde.op 1 \)) \, t) & = frac(partial l ""_2 (z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t), partial x_3) g ""_3 \( x_(1 tilde.op 3) \, u \, zeta \, t \) \, $)

并且上述三个方程中的变量 $x_3$ 应由(B.144)中的第三个方程替换，然后上述(B.146)给出 $n = 3$ 情形下的公式(8.9)。

最后，根据假设 8.1，我们可以得到 $frac(partial, partial x_2) g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \)$ 和 $frac(partial, partial x_3) g ""_2 \( x_(1 tilde.op 3) \, zeta \, t \)$ 的非奇异性，并进一步利用 $l ""_3 \( z^(\( 0 tilde.op 2 \)) \, u \, zeta^(\( 0 tilde.op 1 \)) \, t \)$ 的定义，我们知道系统(B.145)是全驱的，因此定理在 $n = 3$ 的情形下成立。

步骤 2 $n = k$ 的情形

现在让我们假设定理在 $n = k$ 时成立。为方便起见，我们仍将 $u$ 记为 $x_(k + 1)$。在这种情况下，系统具有如下形式：

#eqn("B.148", $ cases(dot(x)_1 = f_1 \( x_1 \, zeta \, t \) + g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), dot(x)_2 = f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_(1 tilde.op 3) \, zeta \, t \), quad #h(0em) quad #h(0em) dots.v, dot(x)_k = f_k \( x_(1 tilde.op k) \, zeta \, t \) + g ""_k \( x_(1 tilde.op k) \, x_(k + 1) \, zeta \, t \)) $)

其在如下变换下

#eqn("B.149", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z \, y_1 \, zeta \, t \) \, y_1 = dot(z) - f_1 \( z \, zeta \, t \), x_(i + 1) = l_i^(- 1) \( z^(\( 0 tilde.op i - 1 \)) \, y_i \, zeta^(\( 0 tilde.op i - 2 \)) \, t \) \, y_i = z^((i)) - h_i \( z^(\( 0 tilde.op i - 1 \)) \, zeta^(\( 0 tilde.op i - 1 \)) \, t \), #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) i = 2 \, 3 \, dots.h \, k - 1) $)

可以表示为如下高阶系统形式：

#eqn("B.150", $ z^(\( k \)) = h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) + l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \) \, $)

其中

#eqn("B.151", $ l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2) \, t \) = frac(partial l ""_(k - 1) (z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta^(\( 0 tilde.op k - 3 \)) \, t), partial x_k) g ""_k \( x_(1 tilde.op k) \, x_(k + 1) \, zeta \, t \) \, $)

其中 $h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta^(\( 0 tilde.op k - 1 \)) \, t \)$ 由 (8.9) 给出。现在让我们证明 $n = k + 1$ 情形的结论。

步骤 3 $n = k + 1$ 的情形

当 $n = k + 1$ 时，注意到系统的前 $k$ 个公式恰好是系统 (B.148)，系统 (8.1) 可以等价地改写为

#eqn("B.152", $ cases(z^(\( k \)) = h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) + l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), dot(x)_(k + 1) = f_(k + 1) \( x_(1 tilde.op k + 1) \, zeta \, t \) + g ""_(k + 1) \( x_(1 tilde.op k + 1) \, u \, zeta \, t \) .) $)

由 (B.152) 中的第一个方程可得

#eqn("B.153", $ x_(k + 1) = l_k^(- 1) \( z^(\( 0 tilde.op k - 1 \)) \, y_k \, zeta^(\( 0 tilde.op k - 2 \)) \, t \) \, y_k = z^((k)) - h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) . $)

将 (B.153) 与 (B.149) 结合，得到如下变换：

#eqn("B.154", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z \, y_1 \, zeta \, t \) \, y_1 = dot(z) - f_1 \( z \, zeta \, t \), x_(i + 1) = l_i^(- 1) \( z^(\( 0 tilde.op i - 1 \)) \, y_i \, zeta^(\( 0 tilde.op i - 2 \)) \, t \) \, y_i = z^((i)) - h_i \( z^(\( 0 tilde.op i - 1 \)) \, zeta^(\( 0 tilde.op i - 1 \)) \, t \), #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) i = 2 \, 3 \, dots.h \, k .) $)

进一步，对 (B.152) 中第一个方程的两边求导，然后将第二个方程代入所得结果，得到

#eqn("B.155", $ z^(\( k + 1 \)) & = dot(h)_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial z^(\( 0 tilde.op k - 1 \))) dot(z)^(\( 0 tilde.op k - 1 \))\
 & quad + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial zeta^(\( 0 tilde.op k - 2 \))) dot(zeta)^(\( 0 tilde.op k - 2 \)) + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial t)\
 & quad + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial x_(k + 1)) f_(k + 1) \( x_(1 tilde.op k + 1) \, zeta \, t \)\
 & quad + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial x_(k + 1)) g ""_(k + 1) \( x_(1 tilde.op k + 1) \, u \, zeta \, t \) . $)

然后，将 (B.154) 及其导数代入 (B.155)，得到如下高阶系统：

#eqn("B.156", $ z^(\( k + 1 \)) = h_(k + 1) \( z^(\( 0 tilde.op k \)) \, zeta^(\( 0 tilde.op k \)) \, t \) + l ""_(k + 1) \( z^(\( 0 tilde.op k \)) \, u \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) \, $)

其中

#eqn("B.157", $ h_(k + 1) \( z^(\( 0 tilde.op k \)) \, zeta ""^(\( 0 tilde.op k \)) \, t \) = & med dot(h)_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta ""^(\( 0 tilde.op k - 1 \)) \, t \)\
 & med + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial z^(\( 0 tilde.op k - 1 \))) dot(z)^(\( 0 tilde.op k - 1 \))\
 & med + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial zeta^(\( 0 tilde.op k - 2 \))) dot(zeta)^(\( 0 tilde.op k - 2 \))\
 & med + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial t)\
 & med + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial x_(k + 1)) f_(k + 1) \( x_(1 tilde.op k + 1) \, zeta \, t \) \,\
l ""_(k + 1) \( z^(\( 0 tilde.op k \)) \, u \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) = & frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial x_(k + 1)) g ""_(k + 1) \( x_(1 tilde.op k + 1) \, u \, zeta \, t \) . $)

#eqn("B.158", $ h_(k + 1) \( z^(\( 0 tilde.op k \)) \, zeta ""^(\( 0 tilde.op k \)) \, t \) = & med dot(h)_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta ""^(\( 0 tilde.op k - 1 \)) \, t \)\
 & med + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial z^(\( 0 tilde.op k - 1 \))) dot(z)^(\( 0 tilde.op k - 1 \))\
 & med + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial zeta^(\( 0 tilde.op k - 2 \))) dot(zeta)^(\( 0 tilde.op k - 2 \))\
 & med + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial t)\
 & med + frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial x_(k + 1)) f_(k + 1) \( x_(1 tilde.op k + 1) \, zeta \, t \) \,\
l ""_(k + 1) \( z^(\( 0 tilde.op k \)) \, u \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) = & frac(partial l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), partial x_(k + 1)) g ""_(k + 1) \( x_(1 tilde.op k + 1) \, u \, zeta \, t \) . $)

最后，由 $frac(partial, partial x_(k + 1)) g ""_k \( x_(1 tilde.op k + 1) \, u \, zeta \, t \)$ 的非奇异性以及上述 $l ""_(k + 1) \( z^(\( 0 tilde.op k \)) \, u \, zeta^(\( 0 tilde.op k - 1 \)) \, t \)$ 的定义可知，系统 (B.156) 是全驱的。因此，该定理在 $n = k + 1$ 的情形下也成立。因此，整个证明完成。

=== B.5.2 定理 8.2 的证明

我们使用数学归纳法证明这一结果。

第 1 步 $n = 2$ 和 $3$ 的情形

首先，让我们考虑 $n = 2$ 的情形。为方便起见，我们仍在 $x_3$ 的位置使用记号 $u .$。在这种情况下，系统具有以下形式：

#eqn("B.159", $ cases(dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_1 \( x_1^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \) .) $)

由 (B.159) 中的第一个方程，我们可以如下解出 $x_2$：

#eqn("B.160", $ x_2 = g_1^(- 1) \( x_1^(\( 0 tilde.op 1 \)) \, y_1 \, zeta \, t \) \, y_1 = dot.double(x)_1 - f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) . $)

因此可以得到如下变换：

#eqn("B.161", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, y_1 \, zeta \, t \) \, y_1 = dot.double(z) - med f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \)) $)

这给出

#eqn("B.162", $ cases(dot(x)_1 = dot(z), dot(x)_2 =^Delta d_1^(x_2) \( z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \)) $)

其中

#eq0($ d_1^(x_2) \( z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) = frac(d g_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, y_1 \, zeta \, t \), d t) . $)

接下来，对 (B.159) 中第一个方程的两边求导，得到

#eq0($ accent(z, ⃛) & = accent(x, ⃛)_1 = dot(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + dot(g) ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \)\
 & = dot(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + frac(partial g ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial z^(\( 0 tilde.op 1 \))) dot(z)^(\( 0 tilde.op 1 \)) + frac(partial g ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial zeta) dot(zeta)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial g ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial t) + frac(partial g ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial x_2) dot(x)_2\
 & =^Delta tilde(f)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) + tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) dot(x)_2 \, $)

其中

#eq0($ tilde(f)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) & = dot(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + frac(partial g ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial z^(\( 0 tilde.op 1 \))) dot(z)^(\( 0 tilde.op 1 \))\
 & #h(0em) med med #h(0em) #h(0em) + frac(partial g ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial zeta) dot(zeta) + frac(partial g ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial t) \,\
tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) & = frac(partial g ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial x_2) . $)

因此，

#eq0($ z^(\( 4 \)) = dot(tilde(f))_1 \( z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) + dot(tilde(g))_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) dot(x)_2 + tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) dot.double(x)_2 . $)

利用 (B.159) 中的第二个方程，上述方程可以写成

#eqn("B.163", $ z^(\( 4 \)) & = dot(tilde(f))_1 \( z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) + dot(tilde(g))_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) dot(x)_2\
 & #h(0em) #h(0em) #h(0em) #h(0em) + tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) g ""_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \) . $)

进一步，将 (B.160) 和 (B.161) 代入方程 (B.163)，得到如下四阶全驱系统：

#eqn("B.164", $ z^(\( 4 \)) = h_2 \( z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) + l ""_2 \( z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t \) \, $)

其中

#eqn("B.165", $ h_2 \( z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) & = dot(tilde(f))_1 \( z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) + dot(tilde(g))_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) dot(x)_2\
 & #h(0em) #h(0em) #h(0em) #h(0em) + tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \, $)

以及

#eqn("B.166", $ l ""_2 \( z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t \) & = tilde(g) ""_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) g ""_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \)\
 & = frac(partial g ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial x_2) g ""_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \) \, $)

并且上述方程中的变量 $x_2$ 及其导数用 (B.161) 和 (B.162) 替换。回顾 $h_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \)$ 和 $l ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \) = g ""_1 \( x_1^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \)$，我们知道上述 (B.165) 给出了 $n = 2$ 情形下的公式 (8.38)。

为清楚起见，让我们也考虑 $n = 3$ 的情形。为方便起见，我们仍在 $x_4$ 的位置使用记号 $u$。在这种情况下，系统为

#eqn("B.167", $ cases(dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_1 \( x_1^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \), dot.double(x)_3 = f_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \, x_4 \, zeta \, t \) .) $)

然后，按照上述 $n = 2$ 的过程，容易知道系统 (B.167) 的前两个方程恰好是系统 (B.164)。因此，由假设可知，在这种情况下系统 ( B.167) 可以表示为

#eqn("B.168", $ cases(z^(\( 4 \)) = h_2 \( z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) + l ""_2 \( z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t \), dot.double(x)_3 = f_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \, x_4 \, zeta \, t \) .) $)

由 (B.168) 中的第一个方程可得

#eqn("B.169", $ x_3 = l_2^(- 1) \( z^(\( 0 tilde.op 3 \)) \, y_2 \, zeta \, t \) \, #h(0em) y_2 = z^(\( 4 \)) - h_2 \( z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) . $)

因此可以得到如下变换：

#eqn("B.170", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, y_1 \, zeta \, t \) \, y_1 = dot.double(z) - med f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \), x_3 = l_2^(- 1) \( z^(\( 0 tilde.op 3 \)) \, y_2 \, zeta \, t \) \, y_2 = z^(\( 4 \)) - med h_2 \( z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \)) $)

由此进一步导出

#eqn("B.171", $ dot(x)_3 =^Delta d_1^(x_3) \( z^(\( 0 tilde.op 5 \)) \, zeta^(\( 0 tilde.op 3 \)) \, t \) \, $)

其中

#eq0($ d_1^(x_3) \( z^(\( 0 tilde.op 5 \)) \, zeta^(\( 0 tilde.op 3 \)) \, t \) = frac(d l_2^(- 1) \( z^(\( 0 tilde.op 3 \)) \, y_2 \, zeta \, t \), d t) . $)

接下来，对 (B.168) 中第一个方程两边求导，得到

#eqn("B.172", $ z^(\( 5 \)) & = dot(h)_2 (z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial z^(\( 0 tilde.op 3 \))) dot(z)^(\( 0 tilde.op 3 \)) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial t)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial zeta) dot(zeta) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial x_3) dot(x)_3\
 & =^Delta tilde(f)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 3 \)) \, t \) + tilde(g)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) dot(x)_3 \, $)

其中

#eqn("B.173", $ tilde(f)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 3 \)) \, t \) & = dot(h)_2 (z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial z^(\( 0 tilde.op 3 \))) dot(z)^(\( 0 tilde.op 3 \))\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial t) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial zeta) dot(zeta) \,\
tilde(g)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) & = frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial x_3) . $)

#eqn("B.174", $ tilde(f)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 3 \)) \, t \) & = dot(h)_2 (z^(\( 0 tilde.op 3 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial z^(\( 0 tilde.op 3 \))) dot(z)^(\( 0 tilde.op 3 \))\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial t) + frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial zeta) dot(zeta) \,\
tilde(g)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) & = frac(partial l ""_2 (z^(\( 0 tilde.op 3 \)) \, x_3 \, zeta \, t), partial x_3) . $)

因此，

#eq0($ z^(\( 6 \)) = dot(tilde(f))_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 3 \)) \, t \) + dot(tilde(g))_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) dot(x)_3 + tilde(g)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) dot.double(x)_3 . $)

将 (B.168) 中的第二个方程代入上述方程，得到

#eqn("B.175", $ z^(\( 6 \)) & = dot(tilde(f))_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 3 \)) \, t \) + dot(tilde(g))_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) dot(x)_3\
 & #h(0em) #h(0em) #h(0em) #h(0em) + tilde(g)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) f_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \, zeta \, t \)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + tilde(g)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) g ""_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \, x_4 \, zeta \, t \) \, $)

其中 $x_i \, #h(0em) i = 1 \, 2 \, 3 $ 及其导数由 (B.170 ) 和 (B.171) 给出。利用方程 (B.174) 并取

#eq0($ l ""_3 \( z^(\( 0 tilde.op 5 \)) \, x_4 \, zeta^(\( 0 tilde.op 2 \)) \, t \) = tilde(g)_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \) g ""_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \, x_4 \, zeta \, t \) \, $)

以及如 (8.38) 中 $h_3 \( z^(\( 0 tilde.op 5 \)) \, zeta^(\( 0 tilde.op 4 \)) \, t \)$ 时的 $k = 3$，可得高阶系统为

#eqn("B.176", $ z^(\( 6 \)) = h_3 \( z^(\( 0 tilde.op 5 \)) \, zeta^(\( 0 tilde.op 4 \)) \, t \) + l ""_3 \( z^(\( 0 tilde.op 5 \)) \, x_4 \, zeta^(\( 0 tilde.op 2 \)) \, t \) . $)

最后，回顾 $g ""_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \, x_4 \, zeta \, t \)$ 与 $tilde(g) ""_2 \( z^(\( 0 tilde.op 4 \)) \, zeta^(\( 0 tilde.op 2 \)) \, t \)$ 的非奇异性，以及 $l ""_3 \( z^(\( 0 tilde.op 5 \)) \, x_4 \, zeta^(\( 0 tilde.op 2 \)) \, t \)$ 的定义，我们知道系统 (B.176) 是全驱的，因此定理在 $n = 3$ 的情形下成立。

第 2 步 $n = k$ 的情形

现在假设定理在 $n = k$ 时成立。为方便起见，我们仍将 $u$ 记为 $x_(k + 1)$，此时系统具有如下形式

#eqn("B.177", $ cases(dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_1 \( x_1^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \), quad #h(0em) quad #h(0em) quad #h(0em) dots.v, dot.double(x)_k = f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1) \, zeta \, t \)) $)

其在如下变换下：

#eqn("B.178", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, y_1 \, zeta \, t \) \, #h(0em) y_1 = dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \), x_(i + 1) = l_i^(- 1) \( z^(\( 0 tilde.op 2 i - 1 \)) \, y_i \, zeta^(\( 0 tilde.op 2 i - 4 \)) \, t \) \, #h(0em) y_i = z^(\( 2 i \)) - h_i \( z^(\( 0 tilde.op 2 i - 1 \)) \, zeta^(\( 0 tilde.op 2 i - 2 \)) \, t \), quad quad quad quad quad quad quad quad i = 2 \, 3 \, dots.h \, k - 1) $)

可以改写为

#eqn("B.179", $ z^(\( 2 k \)) = h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) + l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) \, $)

其中

#eqn("B.180", $ &  & h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)\
= &  & dot(tilde(f))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
 &  & + dot(tilde(g))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) dot(x)_k\
 &  & + tilde(g) ""_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 &  & l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
= &  & tilde(g) ""_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) g ""_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1) \, zeta \, t \) \, $)

#eqn("B.181", $ &  & h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)\
= &  & dot(tilde(f))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
 &  & + dot(tilde(g))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) dot(x)_k\
 &  & + tilde(g) ""_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 &  & l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
= &  & tilde(g) ""_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) g ""_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1) \, zeta \, t \) \, $)

其中

#eqn("B.182", $ &  & tilde(f)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
= &  & dot(h)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial t)\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial z^(\( 0 tilde.op 2 k - 3 \))) dot(z)^(\( 0 tilde.op 2 k - 3 \))\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial zeta^(\( 0 tilde.op 2 k - 6 \))) dot(zeta)^(\( 0 tilde.op 2 k - 6 \)) \,\
 &  & tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
= &  & frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial x_k) . $)

#eqn("B.183", $ &  & tilde(f)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
= &  & dot(h)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial t)\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial z^(\( 0 tilde.op 2 k - 3 \))) dot(z)^(\( 0 tilde.op 2 k - 3 \))\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial zeta^(\( 0 tilde.op 2 k - 6 \))) dot(zeta)^(\( 0 tilde.op 2 k - 6 \)) \,\
 &  & tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
= &  & frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial x_k) . $)

#eqn("B.184", $ &  & tilde(f)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
= &  & dot(h)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial t)\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial z^(\( 0 tilde.op 2 k - 3 \))) dot(z)^(\( 0 tilde.op 2 k - 3 \))\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial zeta^(\( 0 tilde.op 2 k - 6 \))) dot(zeta)^(\( 0 tilde.op 2 k - 6 \)) \,\
 &  & tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
= &  & frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial x_k) . $)

现在我们来证明 $n = k + 1$ 情形下的结论。

步骤 3 $n = k + 1$ 的情形

当 $n = k + 1$ 时，容易知道系统的前 $k$ 个方程恰好是系统 (B.179)。因此，由假设可知，在这种情况下系统可以表示为

#eqn("B.185", $ cases(z^(\( 2 k \)) = h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) + l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), dot.double(x)_(k + 1) = f_(k + 1) \( x_(1 tilde.op k + 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_(k + 1) \( x_(1 tilde.op k + 1)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \) .) $)

由 (B.185) 中的第一个方程可得

#eqn("B.186", $ x_(k + 1) = l_k^(- 1) \( z^(\( 0 tilde.op 2 k - 1 \)) \, y_k \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) \, med y_k = z^(\( 2 k \)) - h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) . $)

将上述方程与 (B.178) 结合得到

#eqn("B.187", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, y_1 \, zeta \, t \) \, #h(0em) y_1 = dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \), x_(i + 1) = l_i^(- 1) \( z^(\( 0 tilde.op 2 i - 1 \)) \, y_i \, zeta^(\( 0 tilde.op 2 i - 4 \)) \, t \) \, #h(0em) y_i = z^(\( 2 i \)) - h_i \( z^(\( 0 tilde.op 2 i - 1 \)) \, zeta^(\( 0 tilde.op 2 i - 2 \)) \, t \), quad quad quad quad quad quad i = 2 \, 3 \, dots.h \, k .) $)

进一步，对 (B.185) 中第一个方程两边求导，得到

#eq0($ z^(\( 2 k + 1 \)) & = dot(h)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) + dot(l)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 & = dot(h)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) + frac(partial l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), partial z^(\( 0 tilde.op 2 k - 1 \))) dot(z)^(\( 0 tilde.op 2 k - 1 \))\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), partial zeta^(\( 0 tilde.op 2 k - 4 \))) dot(zeta)^(\( 0 tilde.op 2 k - 4 \))\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial l_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), partial t)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), partial x_(k + 1)) dot(x)_(k + 1)\
 & =^Delta tilde(f)_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 1 \)) \, t \) + tilde(g)_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) dot(x)_(k + 1) \, $)

其中

#eq0($ tilde(f)_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 1 \)) \, t \) & = dot(h)_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) + frac(partial l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), partial t)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), partial z^(\( 0 tilde.op 2 k - 1 \))) dot(z)^(\( 0 tilde.op 2 k - 1 \))\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), partial zeta^(\( 0 tilde.op 2 k - 4 \))) dot(zeta)^(\( 0 tilde.op 2 k - 4 \)) \,\
tilde(g)_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) & = frac(partial l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), partial x_(k + 1)) . $)

因此，

#eq0($ z^(\( 2 k + 2 \)) = &  & dot(tilde(f))_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 1 \)) \, t \) + dot(tilde(g))_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) dot(x)_(k + 1)\
 &  & + tilde(g)_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) dot.double(x)_(k + 1) . $)

将 (B.185) 中的第二个方程代入上述方程得到

#eqn("B.188", $ z^(\( 2 k + 2 \)) & = dot(tilde(f))_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 1 \)) \, t \) + dot(tilde(g))_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) dot(x)_(k + 1)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + tilde(g)_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) f_(k + 1) \( x_(1 tilde.op k + 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + tilde(g)_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) g ""_(k + 1) \( x_(1 tilde.op k + 1)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \) \, $)

其中 $x_i \, #h(0em) i = 2 \, 3 \, dots.h \, k $ 及其导数由 (B.187) 给出或确定。取

#eqn("B.189", $ &  & h_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, zeta^(\( 0 tilde.op 2 k \)) \, t \)\
= &  & dot(tilde(f))_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 1 \)) \, t \) + dot(tilde(g))_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) dot(x)_(k + 1)\
 &  & + tilde(g) ""_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) f_(k + 1) \( x_(1 tilde.op k + 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 &  & l ""_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, u \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)\
= &  & tilde(g)_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) g ""_(k + 1) \( x_(1 tilde.op k + 1)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \) \, $)

#eqn("B.190", $ &  & h_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, zeta^(\( 0 tilde.op 2 k \)) \, t \)\
= &  & dot(tilde(f))_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 1 \)) \, t \) + dot(tilde(g))_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) dot(x)_(k + 1)\
 &  & + tilde(g) ""_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) f_(k + 1) \( x_(1 tilde.op k + 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 &  & l ""_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, u \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)\
= &  & tilde(g)_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) g ""_(k + 1) \( x_(1 tilde.op k + 1)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \) \, $)

可得高阶系统为

#eqn("B.191", $ z^(\( 2 k + 2 \)) = h_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, zeta^(\( 0 tilde.op 2 k \)) \, t \) + l ""_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, u \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) . $)

最后，由于 $tilde(g) ""_k \( z^(\( 0 tilde.op 2 k \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)$ 的非奇异性，以及 $g ""_(k + 1) \( x_(1 tilde.op k + 1)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \) \, #h(0em) k = 1 \, 2 \, dots.h \, n$，以及上述 $l ""_(k + 1) \( z^(\( 0 tilde.op 2 k + 1 \)) \, u \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)$ 的定义，系统 (B.191) 显然是全驱的。因此，该定理在 $n = k + 1$ 的情形下也成立。因此，整个证明完成。

=== B.5.3 定理 8.3 的证明

我们再次使用数学归纳法证明该结果。

步骤 1 $n = 2$ 和 $3$ 的情形

首先，让我们考虑 $n = 2$ 的情形。在这种情况下，系统 (8.69) 为

#eqn("B.192", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + g_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, u \, zeta \, t \) .) $)

基于假设 8.5，我们可以从 (B.192) 中的第一个方程解出 $x_2$，得到

#eqn("B.193", $ x_2 = g_1^(- 1) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, y_1 = z^(\( m_1 \)) - f_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \, $)

因此，可以得到以下状态变换：

#eqn("B.194", $ cases(x_1 = z, x_2 = l_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, y_1 = z^(\( m_1 \)) - h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \)) $)

进一步得到

#eqn("B.195", $ cases(x_1^(\( i \)) = z^(\( i \)) \, quad i = 1 \, 2 \, dots.h \, m_1 - 1, x_2^(\( i \)) = frac(upright(d)^i, upright(d) t^i) l_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, quad i = 1 \, 2 \, dots.h \, m_2 - 1) $)

对 (B.192) 中第一个方程求一阶导数，得到

#eqn("B.196", $ x_1^(\( m_1 + 1 \)) & = dot(f)_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + dot(g) ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \)\
 & = dot(f)_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + sum_(i = 0)^(m_1 - 1) frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_1^(\( i \))) x_1^(\( i + 1 \))\
 & quad + frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_2) dot(x)_2 + frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial t)\
 & = F_1 \( x_1^(\( 0 tilde.op m_1 \)) \, x_2 \, zeta \, t \) + frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_2) dot(x)_2 \, $)

其中

#eq0($ F_1 \( x_1^(\( 0 tilde.op m_1 \)) \, x_2 \, zeta \, t \) = & #h(0em) dot(f)_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial t)\
 & + sum_(i = 0)^(m_1 - 1) frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_1^(\( i \))) x_1^(\( i + 1 \)) . $)

对 (B.196) 两边求 $(m_2 - 1)$ 阶导数，然后将 (B.192) 中的第二个方程代入所得结果，得到

#eqn("B.197", $ x_1^(\( p_2 \)) = & #h(0em) F_1^((m_2 - 1)) \( x_1^(\( 0 tilde.op m_1 \)) \, x_2 \, zeta \, t \) + sum_(j = 0)^(m_2 - 1) C \( j \, m_2 - 1 \)\
 & times (frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_2))^(\( m_2 - 1 - j \)) x_2^(\( j + 1 \))\
= & #h(0em) F_1^((m_2 - 1)) \( x_1^(\( 0 tilde.op m_1 \)) \, x_2 \, zeta \, t \) + sum_(j = 0)^(m_2 - 2) C \( j \, m_2 - 1 \)\
 & times (frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_2))^(\( m_2 - 1 - j \)) x_2^(\( j + 1 \))\
 & + frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_2) \(f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \)\
 & + g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, u \, zeta \, t \)\) \, $)

由此产生如下高阶全驱系统：

#eqn("B.198", $ z^((p_2)) = h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) + l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, u \, zeta \, t \) \, $)

其中

#eqn("B.199", $ h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) = & #h(0em) F_1^((m_2 - 1)) \( x_1^(\( 0 tilde.op m_1 \)) \, x_2 \, zeta \, t \) + sum_(j = 0)^(m_2 - 2) C \( j \, m_2 - 1 \)\
 & times (frac(partial, partial x_2) g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \))^(\( m_2 - 1 - j \)) x_2^(\( j + 1 \))\
 & + frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_2)\
 & times f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) \,\
l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, u \, t \) = & #h(0em) frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_2)\
 & times g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, u \, zeta \, t \) . $)

#eqn("B.200", $ h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) = & #h(0em) F_1^((m_2 - 1)) \( x_1^(\( 0 tilde.op m_1 \)) \, x_2 \, zeta \, t \) + sum_(j = 0)^(m_2 - 2) C \( j \, m_2 - 1 \)\
 & times (frac(partial, partial x_2) g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \))^(\( m_2 - 1 - j \)) x_2^(\( j + 1 \))\
 & + frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_2)\
 & times f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) \,\
l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, u \, t \) = & #h(0em) frac(partial g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), partial x_2)\
 & times g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, u \, zeta \, t \) . $)

进一步，鉴于

#eq0( $ cases(h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \), l ""_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \) = g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \)) $)

上述 (B.198) 在 $n = 2$ 的情形下即为 (8.78)。

为清晰起见，让我们也考虑 $n = 3$ 的情形。类似地，在这种情况下，系统 (8.69) 是

#eqn("B.201", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + g_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, x_3 \, zeta \, t \), x_3^(\( m_3 \)) = f_3 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 3) \, zeta \, t \) + g ""_3 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 3) \, u \, zeta \, t \) .) $)

在方程 (B.198) 中将 $u$ 替换为变量 $x_3$，由此可得

#eqn("B.202", $ cases(z^((p_2)) = h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) + l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), x_3^(\( m_3 \)) = f_3 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 3) \, zeta \, t \) + g ""_3 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 3) \, u \, zeta \, t \) .) $)

由 (B.202) 中的第一个方程，我们可以解出 $x_3$ 为

#eqn("B.203", $ x_3 = l_2^(- 1) \( z^(\( 0 tilde.op p_2 - 1 \)) \, y_2 \, zeta \, t \) \, y_2 = z^(\( p_2 \)) - h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) . $)

因此，可以得到如下变换：

#eqn("B.204", $ cases(x_1 = z, x_2 = l_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, y_1 = z^(\( m_1 \)) - h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \), x_3 = l_2^(- 1) \( z^(\( 0 tilde.op p_2 - 1 \)) \, y_2 \, zeta \, t \) \, y_2 = z^(\( p_2 \)) - h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \)) $)

这进一步给出

#eqn("B.205", $ cases(x_1^(\( i \)) = z^(\( i \)) \, quad i = 1 \, 2 \, dots.h \, m_1 - 1, x_2^(\( i \)) = frac(upright(d)^i, upright(d) t^i) l_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, quad i = 1 \, 2 \, dots.h \, m_2 - 1, x_3^(\( i \)) = frac(upright(d)^i, upright(d) t^i) l_2^(- 1) \( z^(\( 0 tilde.op p_2 - 1 \)) \, y_2 \, zeta \, t \) \, quad i = 1 \, 2 \, dots.h \, m_3 - 1) $)

对 (B.202) 中的第一个方程取一阶导数，得到

#eqn("B.206", $ z^((p_2 + 1)) & = dot(h)_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) + dot(l) ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \)\
 & = dot(h)_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) + frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial z^(\( 0 tilde.op p_2 - 1 \))) z^(\( 1 tilde.op p_2 \))\
 & quad + frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial x_3) dot(x)_3 + frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial t)\
 & = F_2 \( z^(\( 0 tilde.op p_2 \)) \, x_3 \, zeta \, t \) + frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial x_3) dot(x)_3 \, $)

其中

#eqn("B.207", $ F_2 \( z^(\( 0 tilde.op p_2 \)) \, x_3 \, zeta \, t \) = & #h(0em) dot(h)_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) + frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial t)\
 & + frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial z^(\( 0 tilde.op p_2 - 1 \))) z^(\( 1 tilde.op p_2 \)) . $)

对 (B.206) 两边取 $(m_3 - 1)$ 阶导数，得到

#eqn("B.208", $ z^((p_3)) = & #h(0em) F_2^((m_3 - 1)) \( z^(\( 0 tilde.op p_2 \)) \, x_3 \, zeta \, t \) + sum_(j = 0)^(m_3 - 1) C \( j \, m_3 - 1 \)\
 & times (frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial x_3))^((m_3 - 1 - j)) x_3^((j + 1))\
= & #h(0em) F_2^((m_3 - 1)) \( z^(\( 0 tilde.op p_2 \)) \, x_3 \, zeta \, t \) + sum_(j = 0)^(m_3 - 2) C \( j \, m_3 - 1 \)\
 & times (frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial x_3))^((m_3 - 1 - j)) x_3^((j + 1))\
 & + frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial x_3) x_3^((m_3)) . $)

将 (B.202) 中的第二个方程代入上述结果，得到

#eqn("B.209", $ z^((p_3)) = h_3 \( z^(\( 0 tilde.op p_3 - 1 \)) \, zeta \, t \) + l ""_3 \( z^(\( 0 tilde.op p_3 - 1 \)) \, u \, zeta \, t \) \, $)

其中

#eq0($ h_3 \( z^(\( 0 tilde.op p_3 - 1 \)) \, zeta \, t \) = & #h(0em) F_2^((m_3 - 1)) \( z^(\( 0 tilde.op p_2 \)) \, x_3 \, zeta \, t \) + sum_(j = 0)^(m_3 - 2) C \( j \, m_3 - 1 \)\
 & times (frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial x_3))^((m_3 - 1 - j)) x_3^((j + 1))\
 & + frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial x_3) f_3 \( x_i^(\( 0 tilde.op m_i \)) upright(|)_(i = 1 tilde.op 3) \, zeta \, t \) \, $)

#eq0($ l ""_3 \( z^(\( 0 tilde.op p_3 - 1 \)) \, u \, zeta \, t \) = frac(partial l ""_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, x_3 \, zeta \, t \), partial x_3) g ""_3 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 3) \, u \, zeta \, t \) . $)

最后，回顾 $frac(partial, partial x_3) g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, x_3 \, zeta \, t \)$ 的非奇异性以及 $l ""_3 \( z^(\( 0 tilde.op p_3 - 1 \)) \, u \, zeta \, t \)$ 的定义，系统(B.209)是全驱的。因此，当 $n = 3$ 时定理成立。

第2步 $n = k$ 的情形

现在假设当 $n = k$ 时定理成立。为方便起见，我们仍将 $u$ 记为 $x_(k + 1)$，此时系统为

#eqn("B.210", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + g_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, x_3 \, zeta \, t \), #h(2em) #h(0em) #h(0em) dots.v, x_k^(\( m_k \)) = f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) + g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \)) $)

该式在如下变换下：

#eqn("B.211", $ cases(x_1 = z, x_2 = l_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, y_1 = z^(\( m_1 \)) - h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \), x_(i + 1) = l_i^(- 1) \( z^(\( 0 tilde.op p_i - 1 \)) \, y_i \, zeta \, t \) \, y_i = z^(\( p_i \)) - h_i \( z^(\( 0 tilde.op p_i - 1 \)) \, zeta \, t \), quad quad quad i = 2 \, 3 \, dots.h \, k - 1) $)

可表示为如下全驱系统：

#eqn("B.212", $ z^(\( p_k \)) = h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \) \, $)

其中

#eq0($ h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) = & #h(0em) F_(k - 1)^((m_k - 1)) \( z^(\( 0 tilde.op p_(k - 1) \)) \, x_k \, zeta \, t \) + sum_(j = 0)^(m_k - 2) C \( j \, m_k - 1 \)\
 & times (frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial x_k))^((m_k - 1 - j)) x_k^((j + 1))\
 & + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial x_k) f_k \( x_i^(\( 0 tilde.op m_i \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) \, $)

且

#eq0($ &  & l ""_k \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_(k + 1) \, zeta \, t \)\
= &  & frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial x_k) g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \) \, $)

带有

#eq0($ &  & F_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) \)) \, x_k \, zeta \, t \)\
= &  & dot(h)_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial t)\
 &  & + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial z^(\( 0 tilde.op p_(k - 1) - 1 \))) z^(\( 1 tilde.op p_(k - 1) \)) . $)

现在让我们证明当 $n = k + 1$ 时结论也成立。

第3步 $n = k + 1$ 的情形

当 $n = k + 1$ 时，系统的前 $k$ 个公式正是系统 (B.212)。因此，由假设可知，该系统等价于

#eqn("B.213", $ cases(z^(\( p_k \)) = h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), x_(k + 1)^(\( m_(k + 1) \)) = f_(k + 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k + 1) \, zeta \, t \), quad quad quad quad + g ""_(k + 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k + 1) \, u \, zeta \, t \) .) $)

由 (B.213) 中的第一个方程，我们可以得到

#eqn("B.214", $ x_(k + 1) = l_k^(- 1) \( z^(\( 0 tilde.op p_k - 1 \)) \, y_k \, zeta \, t \) \, y_k = z^(\( p_k \)) - h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) . $)

将上述方程与 (B.211) 结合，得到如下变换：

#eqn("B.215", $ cases(x_1 = z, x_2 = l_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, y_1 = z^(\( m_1 \)) - h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \), x_(j + 1) = l_j^(- 1) \( z^(\( 0 tilde.op p_j - 1 \)) \, y_j \, zeta \, t \) \, y_j = z^(\( p_j \)) - h_j \( z^(\( 0 tilde.op p_j - 1 \)) \, zeta \, t \), quad quad quad j = 2 \, 3 \, dots.h \, k) $)

这进一步给出

#eqn("B.216", $ cases(x_1^(\( i \)) = z^(\( i \)) \, quad i = 1 \, 2 \, dots.h \, m_1 - 1, x_(j + 1)^(\( i \)) = frac(upright(d)^i, upright(d) t^i) l_j^(- 1) \( z^(\( 0 tilde.op p_j - 1 \)) \, zeta \, t \) \, quad i = 1 \, 2 \, dots.h \, m_(j + 1) - 1 \, #h(0em) j = 1 \, 2 \, dots.h \, k .) $)

对 ( B.213) 中第一个方程的两边取一阶导数，得到

#eqn("B.217", $ z^(\( p_k + 1 \)) & = dot(h)_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + dot(l) ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \)\
 & = dot(h)_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial z^(\( 0 tilde.op p_k - 1 \))) z^(\( 1 tilde.op p_k \))\
 & med med med med + frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial x_(k + 1)) dot(x)_(k + 1) + frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial t)\
 & = F_k \( z^(\( 0 tilde.op p_k \)) \, x_(k + 1) \, zeta \, t \) + frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial x_(k + 1)) dot(x)_(k + 1) \, $)

其中

#eqn("B.218", $ F_k \( z^(\( 0 tilde.op p_k \)) \, x_(k + 1) \, zeta \, t \) = &  & dot(h)_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) + frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial t)\
 &  & + frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial z^(\( 0 tilde.op p_k - 1 \))) z^(\( 1 tilde.op p_k \)) . $)

对 (B.217) 两边取 $(m_(k + 1) - 1)$ 阶导数，然后将 (B.213) 的第二个方程代入所得结果，得到

#eqn("B.219", $ z^(\( p_(k + 1) \)) = & #h(0em) F_k^((m_(k + 1) - 1)) \( z^(\( 0 tilde.op p_k \)) \, x_(k + 1) \, zeta \, t \) + sum_(j = 0)^(m_(k + 1) - 2) C \( j \, m_(k + 1) - 1 \)\
 & times (frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial x_(k + 1)))^((m_(k + 1) - 1 - j)) x_(k + 1)^((j + 1))\
 & + frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial x_(k + 1)) x_(k + 1)^((m_(k + 1)))\
= & #h(0em) h_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, zeta \, t \) + l ""_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, u \, zeta \, t \) \, $)

其中

#eq0($ &  & h_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, zeta \, t \)\
= &  & F_k^((m_(k + 1) - 1)) \( z^(\( 0 tilde.op p_k \)) \, x_(k + 1) \, zeta \, t \)\
 &  & + sum_(j = 0)^(m_(k + 1) - 2) C \( j \, m_(k + 1) - 1 \) (frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial x_(k + 1)))^((m_(k + 1) - 1 - j)) x_(k + 1)^((j + 1))\
 &  & + frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial x_(k + 1)) f_(k + 1) \( x_i^(\( 0 tilde.op m_i \)) upright(|)_(i = 1 tilde.op k + 1) \, zeta \, t \) \, $)

且

#eq0($ &  & l ""_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, u \, zeta \, t \)\
= &  & frac(partial l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \), partial x_(k + 1)) g ""_(k + 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k + 1) \, u \, zeta \, t \) . $)

最后，由假设 8.5 以及上述 $l ""_(k + 1) \( z^(\( 0 tilde.op p_(k + 1) - 1 \)) \, u \, zeta \, t \)$ 的定义可知，系统 (B.219) 是全驱的。因此，定理对 $n = k + 1$ 的情形成立。至此，整个证明完成。

== B.6 第11章中定理的证明

=== B.6.1 定理 11.1 的证明

由于 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 和 $L in bb(R)^(n r times m)$ 分别满足 (11.11) 和 (11.13)，因此存在两个正定矩阵 $P^(upright(c))$ 和 $P^(upright(o))$ 分别满足 (11.12) 和 (11.14)。于是，可以为系统 (11.23) 选择如下李雅普诺夫函数：

#eqn("B.220", $ V = V_1 + V_2 \, $)

其中

#eqn("B.221", $ V_1 = 1 / 2 (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) hat(x)^((0 tilde.op n - 1)) \, $)

以及

#eqn("B.222", $ V_2 = 1 / 2 (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1)) . $)

鉴于 (11.12) 和 (11.17)，我们有

#eqn("B.223", $ dot(V)_1 = &  & 1 / 2 (hat(x)^((0 tilde.op n - 1)))^(upright(T)) (Phi^(upright(T)) (A_(0 tilde.op n - 1)) P^(upright(c)) + P^(upright(c)) Phi (A_(0 tilde.op n - 1))) hat(x)^((0 tilde.op n - 1))\
 &  & - (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) L C_(0 tilde.op n - 1) tilde(x) ""^((0 tilde.op n - 1))\
lt.eq &  & - mu_(upright(c)) / 2 (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) hat(x)^((0 tilde.op n - 1)) + W \, $)

其中

#eq0($ W = - (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) L C_(0 tilde.op n - 1) tilde(x) ""^((0 tilde.op n - 1)) . $)

利用杨氏不等式以及以下关系

#eqn("B.224", $ (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) (P^(upright(c)))^(upright(T)) hat(x)^((0 tilde.op n - 1)) lt.eq lambda_max (P^(upright(c))) (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) hat(x)^((0 tilde.op n - 1)) \, $)

#eqn("B.225", $ lambda_min (P^(upright(o))) (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) tilde(x) ""^((0 tilde.op n - 1)) lt.eq (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1)) \, $)

我们可以得到

#eqn("B.226", $ W lt.eq &  & 1 / 2 (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) (P^(upright(c)))^(upright(T)) hat(x)^((0 tilde.op n - 1)) + 1 / 2 ∥L C_(0 tilde.op n - 1) tilde(x) ""^((0 tilde.op n - 1))∥^2\
lt.eq &  & 1 / 2 lambda_max (P^(upright(c))) (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) hat(x)^((0 tilde.op n - 1))\
 &  & + frac(∥L C_(0 tilde.op n - 1)∥^2, 2 lambda_min (P^(upright(o)))) (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1)) . $)

然后由 (B.223) 可得

#eqn("B.227", $ dot(V)_1 lt.eq &  & - 1 / 2 (mu_(upright(c)) - lambda_max (P^(upright(c)))) (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) hat(x)^((0 tilde.op n - 1))\
 &  & + 1 / 2 frac(∥L C_(0 tilde.op n - 1)∥^2, lambda_min (P^(upright(o)))) (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1)) . $)

鉴于 (11.14)、(11.16)、(11.20) 和 (B.225)，我们有

#eqn("B.228", $ dot(V)_2 = &  & 1 / 2 (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) \((Phi (0_(0 tilde.op n - 1)) + L C_(0 tilde.op n - 1))^(upright(T)) P^(upright(o)) +\
 &  & + P^(upright(o)) (Phi (0_(0 tilde.op n - 1)) + L C_(0 tilde.op n - 1))\) tilde(x)^((0 tilde.op n - 1)) + (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) B_c Delta f (dot.op)\
lt.eq &  & - mu_(upright(o)) / 2 (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1)) + rho ∥P^(upright(o)) B_c∥ ∥tilde(x)^((0 tilde.op n - 1))∥^2\
lt.eq &  & - mu_(upright(o)) / 2 (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1))\
 &  & + frac(rho ∥P^(upright(o)) B_c∥, lambda_min (P^(upright(o)))) (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1)) . $)

结合 (B.227) 和 (B.228) 给出

#eqn("B.229", $ dot(V) lt.eq &  & - 1 / 2 (mu_(upright(c)) - lambda_max (P^(upright(c)))) (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) hat(x)^((0 tilde.op n - 1))\
 &  & + 1 / 2 frac(∥L C_(0 tilde.op n - 1)∥^2, lambda_min (P^(upright(o)))) (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1))\
 &  & - mu_(upright(o)) / 2 (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1)) + frac(rho ∥P^(upright(o)) B_c∥, lambda_min (P^(upright(o)))) (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1))\
= &  & - 1 / 2 (mu_(upright(c)) - lambda_max (P^(upright(c)))) (hat(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(c)) hat(x)^((0 tilde.op n - 1))\
 &  & - 1 / 2 pi.alt (tilde(x)^((0 tilde.op n - 1)))^(upright(T)) P^(upright(o)) tilde(x)^((0 tilde.op n - 1)) \, $)

其中

#eq0($ pi.alt = mu_(upright(o)) - frac(2 rho ∥P^(upright(o)) B_c∥, lambda_min (P^(upright(o)))) - frac(∥L C_(0 tilde.op n - 1)∥^2, lambda_min (P^(upright(o)))) . $)

若 (11.24) 成立，则我们有

#eqn("B.230", $ dot(V) lt.eq - k V \, $)

其中

#eqn("B.231", $ k = min {mu_(upright(c)) - lambda_max (P^(upright(c))) \, pi.alt} > 0 . $)

基于比较定理，由 (B.230) 我们得到

#eq0($ V lt.eq V (0) upright(e)^(- k t) \, $)

因此很容易得到该结论。然后证明完成。

=== B.6.2 定理 11.7 的证明

首先，我们证明在给定条件下，子系统 (11.65) 是全局指数稳定的。为此，定义候选李雅普诺夫函数为

#eq0($ V \( e \) = e^(upright(T)) P e \, $)

其沿系统 (11.54) 轨迹的时间导数为

#eq0($ dot(V) \( e \) = e^(upright(T)) (Phi_33^(upright(T)) P + P Phi_33) e + 2 e^(upright(T)) P B_L Delta f_0 . $)

#eq0($ ∥Delta f_0∥ lt.eq alpha ∥x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \))∥ = alpha ∥e∥ \, $)

这等价于

#eqn("B.232", $ \( Delta f_0 \)^(upright(T)) Delta f_0 - alpha^2 e^(upright(T)) e lt.eq 0 . $)

因此，利用 (11.55) 和 (11.56)，我们有如下结果：

#eq0($ dot(V) \( e \) & lt.eq e^(upright(T)) (Phi_33^(upright(T)) P + P Phi_33) e + 2 e^(upright(T)) P B_L Delta f_0 - k (\( Delta f_0 \)^(upright(T)) Delta f_0 - alpha^2 e^(upright(T)) e)\
 & = mat(delim: "[", e; Delta f_0)^(upright(T)) mat(delim: "[", Phi_33^(upright(T)) P + P Phi_33 + k alpha^2 I_n, P B_L; B_L^(upright(T)) P, - k I_r) mat(delim: "[", e; Delta f_0)\
 & lt.eq - epsilon mat(delim: "[", e; Delta f_0)^(upright(T)) mat(delim: "[", e; Delta f_0)\
 & = - epsilon (∥e∥^2 + ∥Delta f_0∥^2)\
 & lt.eq - epsilon ∥e∥^2 . $)

这立即表明子系统 (11.65) 是全局指数稳定的。

其次，记

#eq0($ X = mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))) . $)

于是，回顾 (11.36)，我们有

#eq0($ Delta f_0 (dot.op) = &  & Delta f_0 (x_1^(\( 0 tilde.op n_1 - 1 \)) \, x_2^(\( 0 tilde.op n_2 - 1 \)) \, hat(x)_2^(\( 0 tilde.op n_2 - 1 \)))\
= &  & Delta f_0 (x_1^(\( 0 tilde.op n_1 - 1 \)) \, x_2^(\( 0 tilde.op n_2 - 1 \)) \, x_2^(\( 0 tilde.op n_2 - 1 \)) - e)\
eq.delta &  & Delta tilde(f)_0 (X \, e) \, $)

且以下关系仍然成立：

#eqn("B.233", $ ∥Delta tilde(f)_0 (X \, e)∥ lt.eq alpha ∥e∥ . $)

因此，系统 (11.64) 可写为

#eqn("B.234", $ dot(X) = Phi_F X + B_E Delta tilde(f)_0 (X \, e) . $)

最后，只需证明上述系统 (B.234) 在以 $e$ 为输入时是输入到状态稳定的。

由于 $Phi_F$ 是 Hurwitz 的，存在正定矩阵 $Q$ 使得

#eqn("B.235", $ Phi_F^(upright(T)) Q + Q Phi_F = - 2 I . $)

为系统 (B.234) 定义候选李雅普诺夫函数为

#eq0($ V \( X \) = X^(upright(T)) Q X . $)

然后，利用 (B.233) 和 (B.235)，可推导出

#eq0($ dot(V) \( X \) = &  & dot(X)^(upright(T)) Q X + X^(upright(T)) Q dot(X)\
= &  & X^(upright(T)) (Phi_F^(upright(T)) Q + Q Phi_F) X + 2 X^(upright(T)) Q B_E Delta tilde(f)_0 (X \, e)\
lt.eq &  & - 2 ∥X∥^2 + ∥2 X^(upright(T)) Q B_E Delta tilde(f)_0 (X \, e)∥\
lt.eq &  & - 2 ∥X∥^2 + 2 ∥X^(upright(T))∥ ∥Q B_E Delta tilde(f)_0 (X \, e)∥\
lt.eq &  & - 2 ∥X∥^2 + ∥X^(upright(T))∥^2 + ∥Q B_E Delta tilde(f)_0 (X \, e)∥^2\
lt.eq &  & - ∥X∥^2 + ∥Q B_E∥^2 ∥Delta tilde(f)_0 (X \, e)∥^2\
lt.eq &  & - ∥X∥^2 + alpha^2 ∥Q B_E∥^2 ∥e∥^2 . $)

因此，系统 (B.234) 在以 $e$ 为输入时是输入到状态稳定的。将其与子系统 (11.65) 的全局指数稳定性相结合，即得定理结论。

== B.7 第12章中引理的证明

=== B.7.1 引理 12.3 的证明

将闭环系统 (12.39) 或 (12.40) 改写为

#eqn("B.236", $ x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = phi.alt (dot.op) + h (z^((0 tilde.op m - 1))) \, $)

或者等价地，

#eqn("B.237", $ dot(x)^((0 tilde.op n - 1)) = Phi \( A_(0 tilde.op n - 1) \) med x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); phi.alt (dot.op) + h (z^((0 tilde.op m - 1)))) \, $)

具有

#eqn("B.238", $ phi.alt (dot.op) = - Theta x^((0 tilde.op n - 1)) + Delta f (dot.op) . $)

由于 $A_(0 tilde.op n - 1)$ 满足条件 (12.33)，存在一个正定矩阵 $P \( A_(0 tilde.op n - 1) \)$ 满足李雅普诺夫不等式 (12.34)。然后可为系统 (B.237) 选择以下李雅普诺夫函数：

#eqn("B.239", $ V = 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) \, $)

并且，鉴于 (12.34)、(12.36) 和 (B.237)，我们有

#eqn("B.240", $ dot(V) = &  & 1 / 2 (dot(x)^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P dot(x)^((0 tilde.op n - 1))\
= &  & 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) (Phi^(upright(T)) P + P Phi) x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P mat(delim: "[", 0_(\( n - 1 \) r); phi.alt + h (z^((0 tilde.op m - 1))))\
lt.eq &  & - mu / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P_L (phi.alt + h (z^((0 tilde.op m - 1))))\
= &  & W_0 + W_1 + W_2 \, $)

其中

#eqn("B.241", $ W_0 = &  & - mu / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P_L h (z^((0 tilde.op m - 1))) \,\
W_1 = &  & - (x^((0 tilde.op n - 1)))^(upright(T)) P_L Theta x^((0 tilde.op n - 1)) \,\
W_2 = &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L Delta f (dot.op) . $)

#eqn("B.242", $ W_0 = &  & - mu / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P_L h (z^((0 tilde.op m - 1))) \,\
W_1 = &  & - (x^((0 tilde.op n - 1)))^(upright(T)) P_L Theta x^((0 tilde.op n - 1)) \,\
W_2 = &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L Delta f (dot.op) . $)

#eqn("B.243", $ W_0 = &  & - mu / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P_L h (z^((0 tilde.op m - 1))) \,\
W_1 = &  & - (x^((0 tilde.op n - 1)))^(upright(T)) P_L Theta x^((0 tilde.op n - 1)) \,\
W_2 = &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L Delta f (dot.op) . $)

首先，让我们处理 $W_0 .$ 利用假设 12.10，我们可以表明

#eqn("B.244", $ W_0 lt.eq 1 / 2 frac(∥P_L∥^2, mu sigma_min (P)) kappa_h^2 (∥z^((0 tilde.op m - 1))∥) . $)

接下来，利用 $Theta$ 的表达式，我们可以得到

#eqn("B.245", $ W_1 = &  & - frac(1, epsilon sigma_min^2 (P_L)) theta.alt (x^((0 tilde.op n - 1)))^(upright(T)) P_L P_L^(upright(T)) x^((0 tilde.op n - 1))\
lt.eq &  & - frac(1, epsilon sigma_min^2 \( P_L \)) theta.alt sigma_min^2 \( P_L \) ∥x^(\( 0 tilde.op n - 1 \))∥^2\
lt.eq &  & - 1 / epsilon theta.alt ∥x^((0 tilde.op n - 1))∥^2 . $)

进一步，利用假设 12.9，我们可以证明

#eqn("B.246", $ W_2 = theta.alt ∥x^((0 tilde.op n - 1))∥^2 + 1 / 2 ∥P_L^(upright(T))∥^2 kappa^2 (∥z^((0 tilde.op m - 1))∥) . $)

最后，利用上面得到的两个关系式 (B.245) 和 (B.246)，连同 (B.244)，得到

#eq0($ dot(V) lt.eq &  & - frac(1 - epsilon, epsilon) theta.alt ∥x^((0 tilde.op n - 1))∥^2 + 1 / 2 ∥P_L^(upright(T))∥^2 kappa^2 (∥z^((0 tilde.op m - 1))∥)\
 &  & + 1 / 2 frac(∥P_L∥^2, mu sigma_min (P)) kappa_h^2 (∥z^((0 tilde.op m - 1))∥) . $)

因此，由引理 12.1 可得结论。

=== B.7.2 引理 12.4 的证明

显然，系统 (12.54) 可以写成如下状态空间形式：

#eqn("B.247", $ dot(x)^((0 tilde.op n - 1)) = Phi \( A_(0 tilde.op n - 1) \) med x^((0 tilde.op n - 1)) + [med 0_(\( n - 1 \) r)\
phi.alt' (dot.op) + h (z^((0 tilde.op m - 1)))] \, $)

其中

#eqn("B.248", $ phi.alt' (dot.op) = - Theta x^((0 tilde.op n - 1)) + Delta f (dot.op) + Delta f_b (dot.op) . $)

再次，由于 $A_(0 tilde.op n - 1)$ 满足条件 (12.33)，存在一个正定矩阵 $P \( A_(0 tilde.op n - 1) \)$ 满足李雅普诺夫不等式 (12.34)。然后可以为系统 (B.247) 选择如下李雅普诺夫函数：

#eqn("B.249", $ V = 1 / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) \, $)

并且，鉴于 (12.34)、(12.36) 和 (B.247)，与 (B.240) 平行地，我们可以推导出如下关系式：

#eqn("B.250", $ dot(V) = &  & 1 / 2 (dot(x)^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + 1 / 2 med (x^((0 tilde.op n - 1)))^(upright(T)) P dot(x)^((0 tilde.op n - 1))\
lt.eq &  & - mu / 2 (x^((0 tilde.op n - 1)))^(upright(T)) P x^((0 tilde.op n - 1)) + (x^((0 tilde.op n - 1)))^(upright(T)) P_L (phi.alt' + h (z^((0 tilde.op m - 1))))\
= &  & W_0 + W_1 + W'_2 \, $)

其中 $W_0$ 仍由 (B.241) 给出，并且也满足 (B.244 )，$W_1$ 由 (B.242) 给出，并且

#eq0($ W'_2 = (x^((0 tilde.op n - 1)))^(upright(T)) P_L (Delta f (dot.op) + Delta f_b med (dot.op)) . $)

利用假设 B2 以及 (12.56)–(12.58)，我们可以证明

#eq0($ &  & ∥Delta f (dot.op) + Delta f_b (dot.op)∥\
lt.eq &  & hat(rho) (dot.op) ∥x^((0 tilde.op n - 1))∥ + hat(sigma) (dot.op) hat(kappa) (∥z^((0 tilde.op m - 1))∥) + c / epsilon frac(1, sigma_min^2 (P_L)) theta.alt ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥ . $)

#eq0($ W'_2 = &  & (x^((0 tilde.op n - 1)))^(upright(T)) P_L (Delta f + Delta f_b)\
lt.eq &  & ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥ ∥Delta f (dot.op) + Delta f_b (dot.op)∥\
= &  & W_21 + W_22 \, $)

其中

#eqn("B.251", $ W_21 = c / epsilon frac(1, sigma_min^2 (P_L)) theta.alt ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2 \, $)

并且

#eq0($ W_22 = hat(rho) (dot.op) ∥P_L^(upright(T))∥ ∥x^((0 tilde.op n - 1))∥^2 + hat(sigma) (dot.op) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥ hat(kappa) (∥z^((0 tilde.op m - 1))∥) \, $)

可以证明其满足

#eqn("B.252", $ W_22 = &  & hat(rho) (dot.op) ∥P_L^(upright(T))∥ ∥x^((0 tilde.op n - 1))∥^2 + hat(sigma) (dot.op) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥ hat(kappa) (∥z^((0 tilde.op m - 1))∥)\
lt.eq &  & (hat(rho) (dot.op) ∥P_L^(upright(T))∥ + 1 / 2 hat(sigma)^2 (dot.op)) ∥x^((0 tilde.op n - 1))∥^2 + 1 / 2 ∥P_L^(upright(T))∥^2 hat(kappa)^2 (∥z^((0 tilde.op m - 1))∥)\
= &  & theta.alt ∥x^((0 tilde.op n - 1))∥^2 + 1 / 2 ∥P_L^(upright(T))∥^2 hat(kappa)^2 (∥z^((0 tilde.op m - 1))∥) . $)

结合上面得到的两个关系式 (B.245) 和 (B.251)，得到

#eqn("B.253", $ W_1 + W_21 = &  & - frac(1 - c, epsilon) frac(1, sigma_min^2 (P_L)) theta.alt ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥^2\
lt.eq &  & - frac(1 - c, epsilon) theta.alt ∥x^((0 tilde.op n - 1))∥^2 . $)

这与 (B.244) 和 (B.252) 一起，最终得到

#eq0($ dot(V) lt.eq &  & - frac((1 - c) - epsilon, epsilon) theta.alt ∥x^((0 tilde.op n - 1))∥^2 + 1 / 2 ∥P_L^(upright(T))∥^2 hat(kappa)^2 (∥z^((0 tilde.op m - 1))∥)\
 &  & + 1 / 2 frac(∥P_L∥^2, mu sigma_min (P)) kappa_h^2 (∥z^((0 tilde.op m - 1))∥) . $)

因此，由引理 12.1 可得结论。
