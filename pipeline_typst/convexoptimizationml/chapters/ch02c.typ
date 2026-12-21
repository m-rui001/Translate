#import "../template.typ": *

#pset(5)

#prob("5.1", "拉格朗日函数与对偶函数")[考虑一般优化问题（不一定凸）：]
#eqn("2.56", $ min_(x in RR^d) f(x) : quad f_i(x) <= 0, i in \{1, ..., m\}, quad A x - b = 0 $)
#pit([], [其中 $A in RR^(p times d)$，$b in RR^p$，$p < d$。假设 $f : RR^d -> RR$ 和 $f_i : RR^d -> RR$ 可微。])
#li([(a)], [写出拉格朗日函数 $L(x, lambda, nu)$、对偶函数 $g(lambda, nu)$ 和对偶问题。])
#li([(b)], [证明 $g(lambda, nu)$ 关于 $(lambda, nu)$ 是凹函数。注意：请不要使用各节和/或习题中（未经推导）学到的任何性质，只使用凹函数的定义。])
#li([(c)], [令 $p^*$（或 $d^*$）为原问题（或对偶问题）的最优值。证明：])
#eqs("2.57", $ p^* >= d^*. $)

#prob("5.2", "二次规划的 KKT 条件")[考虑等式约束最小二乘问题：]
#eqn("2.58", $ min norm(A x - b)^2 : quad C x - e = 0 $)
#pit([], [其中 $A in RR^(m times d)$，$C in RR^(p times d)$。假设 $m >= d$ 且 $p < d$。])
#li([(a)], [写出 KKT 矩阵。并证明以下条件是该 KKT 矩阵可逆的充分必要条件：])
#eqn("2.59", $ "rank"(C) = p, quad quad "rank" mat(delim: "[", A; C) = d. $)
#li([(b)], [写出 KKT 条件。假设 KKT 矩阵可逆，且存在 $x^* in RR^d$ 和 $z in RR^p$ 使 KKT 条件成立。证明：])
#eqn("2.60", $ norm(A x - b)^2 >= norm(A x^* - b)^2 quad forall x : C x - e = 0. $)

#prob("5.3", "内点法的性能")[考虑凸优化问题：]
#eqn("2.61", $ p^* := max_(lambda, nu) g(lambda, nu) : quad lambda >= 0 $)
#pit([], [其中 $lambda in RR^m$ 和 $nu in RR^p$ 是优化变量，$g(lambda, nu)$ 是凹函数。利用对数障碍函数])
#eq([$ L_B(z) := -mu log(-z) quad "for" quad mu > 0, $])
#pit([], [我们构造近似优化问题：])
#eqn("2.62", $ max_(lambda, nu) g(lambda, nu) + mu sum_(i=1)^m log lambda_i. $)
#li([(a)], [假设 $(tilde(lambda), tilde(nu))$ 是满足近似问题 (2.62) 的 KKT 条件的可行点。写出 KKT 条件。])
#li([(b)], [写出原问题 (2.61) 的拉格朗日函数 $L_"dual"(lambda, nu, lambda_"dual")$，并写出 $L_"dual"(lambda, nu, lambda_"dual")$ 的对偶函数 $g_"dual"(lambda_"dual")$。这里 $lambda_"dual"$ 表示关于 (2.61) 的拉格朗日乘子。])
#li([(c)], [假设 $(lambda^*, nu^*)$ 是满足原问题 (2.61) 的 KKT 条件的可行点。写出 KKT 条件。])
#li([(d)], [证明：])
#eqs("2.63", $ p^* - g(tilde(lambda), tilde(nu)) <= m mu. $)

#prob("5.4", "判断题")[
#li([(a)], [考虑最优值分别为 $p^*$ 和 $d^*$ 的原问题与对偶问题。则 KKT 条件是 $p^* = d^*$ 成立的充分必要条件。])
#li([(b)], [考虑凸优化问题：])
#eqs("2.64", $ p^* := max_(lambda, nu) g(lambda, nu) : quad lambda >= 0 $)
#pit([], [其中 $lambda in RR^m$ 和 $nu in RR^p$ 是优化变量，$g(lambda, nu)$ 是凹函数。考虑另一个优化问题：])
#eqs("2.65", $ max_(lambda, nu) g(lambda, nu) + mu sum_(i=1)^m log lambda_i $)
#pit([], [其中 $mu > 0$。令 $tilde(lambda)$ 为可行点，即 $tilde(lambda) >= 0$。那么只要 $tilde(nu)$ 是满足近似优化 (2.65) 的 KKT 条件的可行点，就有])
#eqs("2.66", $ p^* - g(tilde(lambda), tilde(nu)) <= m mu. $)
#li([(c)], [考虑凸优化问题：])
#eqs("2.67", $ max_(x in RR^d) f(x) : quad A x - b = 0 $)
#pit([], [其中 $A in RR^(p times d)$，$b in RR^p$。令 $L(x, nu)$ 为拉格朗日函数，其中 $nu in RR^p$ 表示拉格朗日乘子。假设 $tilde(x)$ 是驻点，即 $nabla_x L(tilde(x), nu) = 0$。那么 $L(tilde(x), nu)$ 关于 $nu$ 总是凹的。])
#li([(d)], [考虑凸优化问题：])
#eqs("2.68", $ p := min_(x in RR^d) f(x) : quad f_i(x) <= 0, i in \{1, ..., m\}, quad h_i(x) = 0, i in \{1, ..., p\}. $)
#pit([], [令 $x^*$ 为达到最优值 $p^*$ 的可行点。假设存在对偶问题的可行点 $(tilde(lambda), tilde(nu))$，使 KKT 条件成立：])
#eqs("2.69", $ nabla_x L(x^*, tilde(lambda), tilde(nu)) = 0; quad tilde(lambda)_i f_i(x^*) = 0 quad forall i; quad f_i(x^*) <= 0 quad forall i; quad h_i(x^*) = 0 quad forall i; quad tilde(lambda)_i >= 0 quad forall i $)
#pit([], [其中 $L(x, lambda, nu)$ 表示拉格朗日函数。那么可行点 $(tilde(lambda), tilde(nu))$ 也达到对偶问题的最优值 $d^*$。])
]
