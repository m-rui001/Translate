#import "../template.typ": *

#pset(7)

#prob("7.1", "LP 松弛的对偶问题")[考虑由布尔问题松弛得到的 LP：]
#eqn("2.175", $ min_(x in RR^d) w^T x : quad A x - b <= 0, quad 0 <= x <= 1 $)
#pit([], [其中 $A in RR^(m times d)$，$b in RR^m$。证明对偶问题可以表示为：])
#eqn("2.176", $ max_(lambda, nu, t) [t - lambda^T b] : quad w + A^T lambda + nu >= 0, quad -t - nu^T bold(1) >= 0, quad lambda >= 0, quad nu >= 0 $)
#pit([], [其中 $lambda in RR^m$，$nu in RR^d$，$t in RR$。])

#prob("7.2", "拉格朗日松弛 vs. LP 松弛")[考虑我们在 2.6 节表述的布尔问题的拉格朗日松弛问题：]
#eqn("2.177", $ d^* := max_(lambda, nu, t) [t - lambda^T b] : quad mat(delim: "[", 4 D_nu, w + A^T lambda - nu; (w + A^T lambda - nu)^T, -t) ⪰ 0, quad lambda >= 0, quad nu >= 0 $)
#pit([], [其中 $D_nu := "diag"(nu_1, ..., nu_d)$，$lambda in RR^m$，$A in RR^(m times d)$，$b in RR^m$，$t in RR$。再考虑你在题 7.1 中证明的、我们在 2.6 节声称的 LP 松弛问题的对偶问题：])
#eqn("2.178", $ d_"LP"^* := max_(lambda, nu, t) [t - lambda^T b] : quad w + A^T lambda + nu >= 0, quad -t - nu^T bold(1) >= 0, quad lambda >= 0, quad nu >= 0. $)
#pit([], [证明 $d_"LP"^* <= d^*$。])

#prob("7.3", "拉格朗日松弛")[考虑布尔问题：]
#eqn("2.179", $ p^* := min w^T x : quad A x - b <= 0, quad x_i (x_i - 1) = 0, quad i in \{1, ..., d\} $)
#pit([], [其中 $x, w in RR^d$；$A in RR^(m times d)$；$b in RR^m$。再考虑问题 (2.179) 的 LP 松弛：])
#eqn("2.180", $ p_"LP"^* := min w^T x : quad A x - b <= 0, quad 0 <= x <= 1. $)
#li([(a)], [把 (2.179) 的拉格朗日松弛优化问题推导为 SDP，并解释为什么它是 SDP。])
#li([(b)], [把 (2.180) 的对偶问题推导为 SDP，并解释为什么它是 SDP。])
#li([(c)], [令 $d^*$ 为 (a) 中推导的拉格朗日松弛优化问题的最优值，$d_"LP"^*$ 为 (b) 中推导的对偶问题的最优值。某学生声称存在 $d_"LP"^* < d^*$ 的情形。证明或反驳该说法。])

#prob("7.4", "拉格朗日松弛 vs. SDP 松弛")[考虑我们在 2.7 节研究的 MAXCUT 优化问题：]
#eqn("2.181", $ p^* := min_(x = (x_1, ..., x_d)) sum_(i=1)^d sum_(j=1)^d w_(i j) (1 - x_i x_j) : quad x_i^2 = 1 $)
#pit([], [其中 $w_(i j) in RR$ 表示无向图 $G$ 中边 $(i, j)$ 的权重。])
#li([(a)], [利用拉格朗日松弛，将 (2.181) 的对偶问题推导为 SDP，并解释为什么它是 SDP。])
#li([(b)], [利用 SDP 松弛与提升技巧，证明优化 (2.181) 可以近似为：])
#eqs("2.182", $ p_"SDP"^* := min_X sum_(i=1)^d sum_(j=1)^d w_(i j) (X_(i j) - 1) : quad X_(i i) = 1, quad X ⪰ 0. $)
#li([(c)], [令 $d^*$ 为 (a) 中推导的对偶问题的最优值，$d_"SDP"^*$ 为 SDP 松弛优化 (2.182) 的对偶问题的最优值。某学生声称 $d_"SDP"^* = d^*$。证明或反驳该说法。])

#prob("7.5", "SDP 的弱对偶")[考虑优化问题：]
#eqn("2.183", $ p^* := max_(x in RR^d) f(x) : quad G + x_1 F_1 + dots.c + x_d F_d ⪰ 0 $)
#pit([], [其中 $G in RR^(m times m)$，$F_i in RR^(m times m)$ 是对称矩阵。假设 $f(x)$ 有限。])
#li([(a)], [提出一种恰当的方式定义拉格朗日函数、对偶函数和对偶问题，使其导出弱对偶定理。])
#li([(b)], [利用 (a) 中提出的方式，推导 (2.183) 的对偶问题。])
#li([(c)], [令 $d^*$ 为 (b) 中推导的对偶问题的最优值。陈述表明 $p^*$ 与 $d^*$ 之间关系的弱对偶定理，并证明该定理。])

#prob("7.6", "SDP 的弱对偶")[考虑优化问题：]
#eqn("2.184", $ p^* := min f(x) : quad G + x_1 F_1 + dots.c + x_d F_d ⪰ 0 $)
#pit([], [其中 $x := [x_1, ..., x_d]^T in RR^d$，$G in RR^(m times m)$ 和 $F_i in RR^(m times m)$ 是对称矩阵。假设 $f(x)$ 有限。令 $Z in RR^(m times m)$ 对称。定义拉格朗日函数为：])
#eqn("2.185", $ L(x, Z) := f(x) - "trace"(Z(G + x_1 F_1 + dots.c + x_d F_d)). $)
#li([(a)], [推导 (2.184) 的对偶问题。])
#li([(b)], [证明 $p^* >= d^*$。])

#prob("7.7", "判断题")[
#li([(a)], [考虑优化问题：])
#eqs("2.186", $ min f(x) : quad G + x_1 F_1 + dots.c + x_d F_d ⪰ 0 $)
#pit([], [其中 $x in RR^d$，$G in RR^(m times m)$ 和 $F_i in RR^(m times m)$ 是对称矩阵。则只有当 $f(x)$ 对所有 $x$ 有限时，才能推导对偶问题。])
]
