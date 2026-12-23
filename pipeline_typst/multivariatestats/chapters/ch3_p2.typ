#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[3.3　边缘密度与条件密度：实情形]

设 $p times 1$ 向量服从实 $p$ 元 Gaussian 分布 $X ~ N_p (mu, Sigma)$，$Sigma > O$。把 $X, mu, Sigma^(-1)$ 分块：
#ceq($ X = mat(x_1; dots.v; x_p) = mat(X_1; X_2), quad mu = mat(mu^((1)); mu^((2))), quad Sigma^(-1) = mat(Sigma^(11), Sigma^(12); Sigma^(21), Sigma^(22)), $)
其中 $X_1, mu^((1))$ 为 $r times 1$，$X_2, mu^((2))$ 为 $(p - r) times 1$，$Sigma^(11)$ 为 $r times r$，等等。则
#ceq($ (X - mu)' Sigma^(-1) (X - mu) &= (X_1 - mu^((1)))' Sigma^(11) (X_1 - mu^((1))) + (X_2 - mu^((2)))' Sigma^(22) (X_2 - mu^((2))) \
    &quad + (X_1 - mu^((1)))' Sigma^(12) (X_2 - mu^((2))) + (X_2 - mu^((2)))' Sigma^(21) (X_1 - mu^((1))). quad "(i)" $)
但 $[(X_1 - mu^((1)))' Sigma^(12) (X_2 - mu^((2)))]' = (X_2 - mu^((2)))' Sigma^(21) (X_1 - mu^((1)))$，且两者均为实 $1 times 1$，故相等，其和可写成任一者的两倍。收集含 $X_2 - mu^((2))$ 的项得
#ceq($ (X_2 - mu^((2)))' Sigma^(22) (X_2 - mu^((2))) + 2 (X_2 - mu^((2)))' Sigma^(21) (X_1 - mu^((1))). quad "(ii)" $)
展开形如 $(X_2 - mu^((2)) + C)' Sigma^(22) (X_2 - mu^((2)) + C)$ 的二次型：
#ceq($ (X_2 - mu^((2)) + C)' Sigma^(22) (X_2 - mu^((2)) + C) &= (X_2 - mu^((2)))' Sigma^(22) (X_2 - mu^((2))) + (X_2 - mu^((2)))' Sigma^(22) C \
    &quad + C' Sigma^(22) (X_2 - mu^((2))) + C' Sigma^(22) C. quad "(iii)" $)
比较 "(ii)" 与 "(iii)"，令 $Sigma^(22) C = Sigma^(21)(X_1 - mu^((1))) => C = (Sigma^(22))^(-1) Sigma^(21) (X_1 - mu^((1)))$。则 $C' Sigma^(22) C = (X_1 - mu^((1)))' Sigma^(12) (Sigma^(22))^(-1) Sigma^(21) (X_1 - mu^((1)))$。于是
#ceq($ (X - mu)' Sigma^(-1) (X - mu) &= (X_1 - mu^((1)))'[Sigma^(11) - Sigma^(12) (Sigma^(22))^(-1) Sigma^(21)](X_1 - mu^((1))) \
    &quad + (X_2 - mu^((2)) + C)' Sigma^(22) (X_2 - mu^((2)) + C), $)
对 $X_2$ 积分后，指数的剩余部分为 $(X_1 - mu^((1)))' Sigma_11^(-1) (X_1 - mu^((1)))$，其中 $Sigma_11$ 是 $Sigma$ 的 $r times r$ 顺序主子矩阵；分块矩阵求逆结果见 1.3 节。注意 $Sigma_11^(-1) = Sigma^(11) - Sigma^(12)(Sigma^(22))^(-1) Sigma^(21)$。关于 $X_2$ 的积分只给出常数，故 $X_1$ 的边缘密度为
#ceq($ f_1 (X_1) = c_1 e^(-1/2 (X_1 - mu^((1)))' Sigma_11^(-1) (X_1 - mu^((1)))), $)
其结构与实多元 Gaussian 密度相同，易定规范化常数：
#eqn("3.3.1", $ f_1 (X_1) = 1/(|Sigma_11|^(1/2) (2 pi)^(r/2)) e^(-1/2 (X_1 - mu^((1)))' Sigma_11^(-1) (X_1 - mu^((1)))), quad Sigma_11 > O, $)
其中 $-infinity < x_j < infinity$，$-infinity < mu_j < infinity$，$j = 1, dots, r$，$Sigma_11$ 是 $X_1$ 的协方差矩阵，$mu^((1)) = EE[X_1]$，$Sigma_11 = "Cov"(X_1)$。由对称性得 $X_2$ 的边缘密度
#eqn("3.3.2", $ f_2 (X_2) = 1/(|Sigma_22|^(1/2) (2 pi)^((p-r)/2)) e^(-1/2 (X_2 - mu^((2)))' Sigma_22^(-1) (X_2 - mu^((2)))), quad Sigma_22 > O. $)
由于可任意置换 $X$ 的元素并对 $mu, Sigma$ 作相应置换，实 $p$ 元 Gaussian 密度是多元密度而非向量/矩阵变量密度。因此 $X$ 的任一元素子集都服从实多元 Gaussian 分布，个别变量服从单变量实正态。上述 $X_1$ 的边缘密度对任意 $r$ 个元素组成的子集都适用，因为可通过置换把这 $r$ 个元素移到前 $r$ 个位置。

*二元情形*　$p = 2$ 时，$Sigma = mat(sigma_11, sigma_12; sigma_12, sigma_22)$，$|Sigma| = sigma_11 sigma_22 - sigma_12^2$。记 $sigma_11 = sigma_1^2$，$sigma_22 = sigma_2^2$，$sigma_12 = sigma_1 sigma_2 rho$，则 $|Sigma| = sigma_1^2 sigma_2^2 (1 - rho^2)$，
#ceq($ Sigma^(-1) = 1/(sigma_1^2 sigma_2^2 (1 - rho^2)) mat(sigma_2^2, -rho sigma_1 sigma_2; -rho sigma_1 sigma_2, sigma_1^2) = 1/(1 - rho^2) mat(1/sigma_1^2, -rho/(sigma_1 sigma_2); -rho/(sigma_1 sigma_2), 1/sigma_2^2), quad -1 < rho < 1. $)
代入一般实 Gaussian 密度表达式，得二元实密度
#eqn("3.3.3", $ f(x_1, x_2) = 1/((2 pi) sigma_1 sigma_2 sqrt(1 - rho^2)) exp(-1/(2(1 - rho^2)) Q), $)
其中 $Q = ((x_1 - mu_1)/sigma_1)^2 - 2 rho ((x_1 - mu_1)/sigma_1)((x_2 - mu_2)/sigma_2) + ((x_2 - mu_2)/sigma_2)^2$，$sigma_1, sigma_2 > 0$，$-1 < rho < 1$，$-infinity < x_j, mu_j < infinity$。

给定 $X_2$ 时 $X_1$ 的条件密度 $g_1 (X_1 | X_2) = f(X)/f_2 (X_2)$ 为
#ceq($ g_1 (X_1 | X_2) = |Sigma_22|^(1/2)/((2 pi)^(r/2) |Sigma|^(1/2)) exp(-1/2 [(X - mu)' Sigma^(-1)(X - mu) - (X_2 - mu^((2)))' Sigma_22^(-1)(X_2 - mu^((2)))]). $)
指数部分（除去 $-1/2$）涉及
#ceq($ &(X - mu)' Sigma^(-1)(X - mu) - (X_2 - mu^((2)))' Sigma_22^(-1)(X_2 - mu^((2))) \
    &= (X_1 - mu^((1)))' Sigma^(11)(X_1 - mu^((1))) \
    &quad + 2(X_1 - mu^((1)))' Sigma^(12)(X_2 - mu^((2))) + (X_2 - mu^((2)))' Sigma^(22)(X_2 - mu^((2))) \
    &quad - (X_2 - mu^((2)))' Sigma_22^(-1)(X_2 - mu^((2))). $)
由于 $Sigma_22^(-1) = Sigma^(22) - Sigma^(21)(Sigma^(11))^(-1) Sigma^(12)$，含 $Sigma^(22)$ 的项抵消；剩余含 $X_2$ 的项与 $(X_1 - mu^((1)))' Sigma^(11)(X_1 - mu^((1)))$ 合并为 $(X_1 - mu^((1)) + C)' Sigma^(11)(X_1 - mu^((1)) + C)$，其中 $C = (Sigma^(11))^(-1) Sigma^(12)(X_2 - mu^((2)))$。又 $|Sigma|^(-1/2)|Sigma_22|^(1/2) = [|Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21|]^(-1/2)$，故
#eqn("3.3.4", $ &g_1 (X_1 | X_2) \
    &= 1/((2 pi)^(r/2) |Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21|^(1/2)) exp(-1/2 (X_1 - mu^((1)) + C)'(Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21)^(-1)(X_1 - mu^((1)) + C)), $)
其中 $C = (Sigma^(11))^(-1) Sigma^(12)(X_2 - mu^((2)))$。因此条件期望与条件协方差为
#eqn("3.3.5", $ EE[X_1 | X_2] = mu^((1)) - C = mu^((1)) - (Sigma^(11))^(-1) Sigma^(12)(X_2 - mu^((2))) = mu^((1)) + Sigma_12 Sigma_22^(-1)(X_2 - mu^((2))), $)
#ceq($ "Cov"(X_1 | X_2) = Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21, quad ("与" X_2 "无关"). $)
由分块逆矩阵结果，$-(Sigma^(11))^(-1) Sigma^(12) = Sigma_12 Sigma_22^(-1)$。矩阵 $Sigma_12 Sigma_22^(-1)$ 常称为回归系数矩阵。由对称性，给定 $X_1$ 时 $X_2$ 的条件密度为
#eqn("3.3.6", $ &g_2 (X_2 | X_1) \
    &= 1/((2 pi)^((p-r)/2) |Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12|^(1/2)) \
    &quad exp(-1/2 (X_2 - mu^((2)) + C_1)'(Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12)^(-1)(X_2 - mu^((2)) + C_1)), $)
其中 $C_1 = (Sigma^(22))^(-1) Sigma^(21)(X_1 - mu^((1)))$，条件期望与方差为
#eqn("3.3.7", $ EE[X_2 | X_1] = mu^((2)) + Sigma_21 Sigma_11^(-1)(X_1 - mu^((1))) quad ("关于" X_1 "线性"), quad "Cov"(X_2 | X_1) = Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12, $)
矩阵 $Sigma_21 Sigma_11^(-1)$ 常称为回归系数矩阵。

二元正态情形中给定 $x_2$ 时 $x_1$ 的条件期望为（由 (3.3.5) 取 $p = 2$）
#eqn("3.3.8", $ EE[x_1 | x_2] = mu_1 + sigma_12/sigma_22 (x_2 - mu_2) = mu_1 + (sigma_1/sigma_2) rho (x_2 - mu_2), $)
它关于 $x_2$ 线性，系数 $(sigma_1/sigma_2) rho$ 称为回归系数。类似地
#eqn("3.3.9", $ EE[x_2 | x_1] = mu_2 + (sigma_2/sigma_1) rho (x_1 - mu_1), $)
系数 $(sigma_2/sigma_1) rho$ 是回归系数。因此 (3.3.8) 给出基于 $x_2$ 的 $x_1$ 的最佳预测，(3.3.9) 给出基于 $x_1$ 的 $x_2$ 的最佳预测；在实多元正态分布（此例为二元正态）情形中两者都是线性的。

#exmp("3.3.1")[设 $X ~ N_3 (mu, Sigma)$，$Sigma > O$，其中
#ceq($ X = mat(x_1; x_2; x_3), quad mu = mat(mu_1; mu_2; mu_3) = mat(-1; 0; -2), quad Sigma = mat(3, -2, 0; -2, 2, 1; 0, 1, 3). $)
计算 (1) $x_1$ 与 $X_2 = (x_2, x_3)'$ 的边缘密度；(2) 给定 $X_2$ 时 $x_1$ 的条件密度以及给定 $x_1$ 时 $X_2$ 的条件密度；(3) $x_1$ 对 $X_2$ 与 $X_2$ 对 $x_1$ 的条件期望（回归）。]

#sol[
  分块 $Sigma = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22)$，其中 $Sigma_11 = (3)$，$Sigma_12 = [-2, 0]$，$Sigma_21 = mat(-2; 0)$，$Sigma_22 = mat(2, 1; 1, 3)$。计算得 $Sigma_22^(-1) = 1/5 mat(3, -1; -1, 2)$，$Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21 = 3 - [-2, 0] (1/5 mat(3, -1; -1, 2)) mat(-2; 0) = 3 - 12/5 = 3/5$，$Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12 = mat(2, 1; 1, 3) - 1/3 mat(-2; 0)[-2, 0] = mat(2/3, 1; 1, 3)$，且 $Sigma_12 Sigma_22^(-1) = [-2/5, 2/5]$？按原书计算为 $[-2/5, 2/5]$（$[-2,0] (1/5 mat(3,-1;-1,2)) = 1/5[-6, 2] = [-6/5, 2/5]$）；$Sigma_21 Sigma_11^(-1) = mat(-2/3; 0)$。由此
  #ceq($ EE[x_1 | X_2] = -1 + [-6/5, 2/5] mat(x_2; x_3 + 2) = -1 - 6/5 x_2 + 2/5 (x_3 + 2), quad "(i)" $)
  #ceq($ "Var"(x_1 | X_2) = 3/5; quad EE[X_2 | x_1] = mat(0; -2) + mat(-2/3; 0)(x_1 + 1) = mat(-2/3 (x_1 + 1); -2), quad "(ii)" $)
  #ceq($ "Cov"(X_2 | x_1) = mat(2/3, 1; 1, 3). quad "(iii)" $)
  $x_1$ 与 $X_2$ 的分布分别为 $x_1 ~ N_1 (-1, 3)$ 与 $X_2 ~ N_2 (mu^((2)), Sigma_22)$，密度为
  #ceq($ f_1 (x_1) = 1/sqrt((2 pi) 3) e^(-1/6 (x_1 + 1)^2), quad -infinity < x_1 < infinity, $)
  #ceq($ f_2 (X_2) = 1/((2 pi) sqrt(5)) e^(-1/2 Q_1), quad Q_1 = 1/5 [3 x_2^2 - 2 x_2 (x_3 + 2) + 2(x_3 + 2)^2]. $)
  条件分布为 $x_1 | X_2 ~ N_1 (EE(x_1 | X_2), "Var"(x_1 | X_2))$ 与 $X_2 | x_1 ~ N_2 (EE(X_2 | x_1), "Cov"(X_2 | x_1))$，相应密度为
  #ceq($ g_1 (x_1 | X_2) = 1/sqrt((2 pi)(3/5)) e^(-5/6 [x_1 + 1 + 6/5 x_2 - 2/5 (x_3 + 2)]^2), $)
  #ceq($ g_2 (X_2 | x_1) &= 1/(2 pi sqrt(det(mat(2/3, 1; 1, 3)))) e^(-1/2 Q_2), quad Q_2 \
    &= 3 [x_2 + 2/3 (x_1 + 1)]^2 - 2 [x_2 + 2/3 (x_1 + 1)](x_3 + 2) + (x_3 + 2)^2. $)
  计算完毕。
]

#heading(level: 2, outlined: true, bookmarked: true)[3.3a　复情形中的条件密度与边缘密度]

设复 $p times 1$ 向量 $tilde(X) ~ tilde(N)_p (tilde(mu), tilde(Sigma))$，$tilde(Sigma) > O$。由 3.2a 节 mgf 可知，$tilde(x)_1, dots, tilde(x)_p$ 的所有子集仍为复 Gaussian 分布。令 $tilde(U) = tilde(X) - tilde(mu)$，分块：
#ceq($ Sigma^(-1) = mat(Sigma^(11), Sigma^(12); Sigma^(21), Sigma^(22)), quad tilde(mu) = mat(tilde(mu)^((1)); tilde(mu)^((2))), quad tilde(X) = mat(tilde(X)_1; tilde(X)_2), quad tilde(U) = mat(tilde(U)_1; tilde(U)_2), $)
其中 $tilde(X)_1, tilde(mu)^((1)), tilde(U)_1$ 为 $r times 1$，$Sigma^(11)$ 为 $r times r$。则
#ceq($ tilde(U)^* Sigma^(-1) tilde(U) = tilde(U)_1^* Sigma^(11) tilde(U)_1 + tilde(U)_2^* Sigma^(22) tilde(U)_2 + tilde(U)_1^* Sigma^(12) tilde(U)_2 + tilde(U)_2^* Sigma^(21) tilde(U)_1. quad "(i)" $)
对 $tilde(U)_2$ 积分得 $tilde(U)_1$ 的边缘密度。含 $tilde(U)_2$ 的项为 $tilde(U)_2^* Sigma^(22) tilde(U)_2 + tilde(U)_1^* Sigma^(12) tilde(U)_2 + tilde(U)_2^* Sigma^(21) tilde(U)_1$。展开 $(tilde(U)_2 + C)^* Sigma^(22)(tilde(U)_2 + C) = tilde(U)_2^* Sigma^(22) tilde(U)_2 + tilde(U)_2^* Sigma^(22) C + C^* Sigma^(22) tilde(U)_2 + C^* Sigma^(22) C$，比较得 $Sigma^(21) tilde(U)_1 = Sigma^(22) C => C = (Sigma^(22))^(-1) Sigma^(21) tilde(U)_1$；于是 $C^* Sigma^(22) C = tilde(U)_1^* Sigma^(12)(Sigma^(22))^(-1) Sigma^(21) tilde(U)_1$，"(i)" 写成 $tilde(U)_1^* [Sigma^(11) - Sigma^(12)(Sigma^(22))^(-1) Sigma^(21)] tilde(U)_1 + (tilde(U)_2 + C)^* Sigma^(22)(tilde(U)_2 + C)$。由分块矩阵结果，$Sigma^(11) - Sigma^(12)(Sigma^(22))^(-1) Sigma^(21) = Sigma_11^(-1)$，且 $det(Sigma) = det(Sigma_11) det(Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12) = det(Sigma_11) det((Sigma^(22))^(-1))$。关于 $tilde(U)_2$ 的积分给出 $pi^(p-r) |det(Sigma^(22))^(-1)| = pi^(p-r) |det(Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12)|$。故 $tilde(X)_1$ 的边缘密度为
#eqn("3.3a.1", $ tilde(f)_1 (tilde(X)_1) = 1/(pi^r |det(Sigma_11)|) e^(-(tilde(X)_1 - tilde(mu)^((1)))^* Sigma_11^(-1) (tilde(X)_1 - tilde(mu)^((1)))), quad Sigma_11 > O, $)
是 $r$ 元复 Gaussian 密度。类似地 $tilde(X)_2$ 的 $(p - r)$ 元复 Gaussian 密度为
#eqn("3.3a.2", $ tilde(f)_2 (tilde(X)_2) = 1/(pi^(p-r) |det(Sigma_22)|) e^(-(tilde(X)_2 - tilde(mu)^((2)))^* Sigma_22^(-1) (tilde(X)_2 - tilde(mu)^((2)))), quad Sigma_22 > O. $)
给定 $tilde(X)_2$ 时 $tilde(X)_1$ 的条件密度为
#ceq($ tilde(g)_1 (tilde(X)_1 | tilde(X)_2) = (tilde(f)(tilde(X)_1, tilde(X)_2))/(tilde(f)_2 (tilde(X)_2)) = (pi^(p-r) |det(Sigma_22)|)/(pi^p |det(Sigma)|) e^(-(tilde(X) - tilde(mu))^* Sigma^(-1)(tilde(X) - tilde(mu)) + (tilde(X)_2 - tilde(mu)^((2)))^* Sigma_22^(-1)(tilde(X)_2 - tilde(mu)^((2)))). $)
由 $|det(Sigma)| = |det(Sigma_22)| |det(Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21)|$，规范化常数为 $[pi^r |det(Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21)|]^(-1)$。取 $tilde(U) = tilde(X) - tilde(mu)$，指数部分化为
#eqn("3.3a.3", $ tilde(U)^* Sigma^(-1) tilde(U) - tilde(U)_2^* Sigma_22^(-1) tilde(U)_2 = [tilde(U)_1 + (Sigma^(11))^(-1) Sigma^(12) tilde(U)_2]^* Sigma^(11) [tilde(U)_1 + (Sigma^(11))^(-1) Sigma^(12) tilde(U)_2]. $)
这与均值为 $EE[tilde(U)_1 | tilde(U)_2] = -(Sigma^(11))^(-1) Sigma^(12) tilde(U)_2$、条件协方差为 $"Cov"(tilde(X)_1 | tilde(X)_2) = (Sigma^(11))^(-1) = Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21$ 的复 Gaussian 密度结构相同。故
#eqn("3.3a.4", $ tilde(g)_1 (tilde(X)_1 | tilde(X)_2) &= 1/(pi^r |det(Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21)|) e^(-(tilde(X)_1 - tilde(mu)^((1)) + C)^* Sigma^(11)(tilde(X)_1 - tilde(mu)^((1)) + C)), quad C \
    &= -(Sigma^(11))^(-1) Sigma^(12)(tilde(X)_2 - tilde(mu)^((2))). $)
条件期望为
#eqn("3.3a.5", $ EE[tilde(X)_1 | tilde(X)_2] = tilde(mu)^((1)) + Sigma_12 Sigma_22^(-1)(tilde(X)_2 - tilde(mu)^((2))) quad ("关于" tilde(X)_2 "线性"), $)
矩阵 $Sigma_12 Sigma_22^(-1)$ 称为回归系数矩阵，条件协方差矩阵为 $"Cov"(tilde(X)_1 | tilde(X)_2) = Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21$（与 $tilde(X)_2$ 无关）。由对称性，给定 $tilde(X)_1$ 时 $tilde(X)_2$ 的条件密度为
#eqn("3.3a.6", $ tilde(g)_2 (tilde(X)_2 | tilde(X)_1) = 1/(pi^(p-r) |det(Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12)|) e^(-(tilde(X)_2 - tilde(mu)^((2)) + C_1)^* Sigma^(22)(tilde(X)_2 - tilde(mu)^((2)) + C_1)), $)
其中 $C_1 = -(Sigma^(22))^(-1) Sigma^(21)(tilde(X)_1 - tilde(mu)^((1)))$，$Sigma^(22) > O$，且
#eqn("3.3a.7", $ EE[tilde(X)_2 | tilde(X)_1] = tilde(mu)^((2)) + Sigma_21 Sigma_11^(-1)(tilde(X)_1 - tilde(mu)^((1))) quad ("关于" tilde(X)_1 "线性"), quad "Cov"(tilde(X)_2 | tilde(X)_1) = Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12, $)
矩阵 $Sigma_21 Sigma_11^(-1)$ 称为回归系数矩阵。

#exmp("3.3a.1")[设 $tilde(X) ~ tilde(N)_3 (tilde(mu), Sigma)$，其中
#ceq($ tilde(X) = mat(tilde(x)_1; tilde(x)_2; tilde(x)_3), quad tilde(mu) = mat(1 + i; 2 - i; 3i), quad Sigma = mat(3, 1+i, 0; 1-i, 2, i; 0, -i, 3). $)
分块 $Sigma_11 = mat(3, 1+i; 1-i, 2)$，$Sigma_12 = mat(0; i)$，$Sigma_21 = [0, -i]$，$Sigma_22 = (3)$，$tilde(X)_1 = (tilde(x)_1, tilde(x)_2)'$，$tilde(X)_2 = (tilde(x)_3)$。确定 (1) $tilde(X)_1$ 与 $tilde(X)_2$ 的边缘密度；(2) 条件期望 $EE[tilde(X)_1 | tilde(X)_2]$ 与 $EE[tilde(X)_2 | tilde(X)_1]$；(3) 条件密度。]

#sol[
  注意 $Sigma = Sigma^*$ 为 Hermitian。顺序主子式 $det((3)) = 3 > 0$，$det(mat(3, 1+i; 1-i, 2)) = 6 - 2 = 4 > 0$，$det(Sigma) = 9 > 0$，故 $Sigma$ 为 Hermitian 正定。计算得 $Sigma_22^(-1) = 1/3$，$Sigma_11^(-1) = 1/4 mat(2, -(1+i); -(1-i), 3)$。进一步 $Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21 = mat(3, 1+i; 1-i, 2) - 1/3 mat(0; i)[0, -i] = mat(3, 1+i; 1-i, 5)$，其逆为 $1/3 mat(5, -(1+i); -(1-i), 3)$。$Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12 = 3 - [0, -i] (1/4 mat(2, -(1+i); -(1-i), 3)) mat(0; i) = 3 - 3/4 = 9/4$，其逆为 $4/9$。又 $Sigma_12 Sigma_22^(-1) = (1/3) mat(0; i) = mat(0; i/3)$，$Sigma_21 Sigma_11^(-1) = 1/4 [0, -i] mat(2, -(1+i); -(1-i), 3) = 1/4 [1+i, -3i]$？按原书 $= 1/4 [1+i, -3i]$。于是
  #ceq($ tilde(X)_1 ~ tilde(N)_2 (tilde(mu)^((1)), Sigma_11), quad tilde(mu)^((1)) = mat(1+i; 2-i), quad tilde(X)_2 = tilde(x)_3 ~ tilde(N)_1 (3i, 3). $)
  边缘密度为
  #ceq($ tilde(f)_2 (tilde(x)_3) = 1/(pi (3)) e^(-1/3 (tilde(x)_3 - 3i)^* (tilde(x)_3 - 3i)), quad tilde(f)_1 (tilde(X)_1) = 1/(pi^2 (4)) e^(-Q_1), $)
  #ceq($ &Q_1 \
    &= [2(tilde(x)_1 - (1+i))^*(tilde(x)_1 - (1+i)) \
    &quad - (1+i)(tilde(x)_1 - (1+i))^*(tilde(x)_2 - (2-i)) \
    &quad - (1-i)(tilde(x)_2 - (2-i))^*(tilde(x)_1 - (1+i)) \
    &quad + 3(tilde(x)_2 - (2-i))^*(tilde(x)_2 - (2-i))]/4. $)
  条件密度为 $tilde(g)_1 (tilde(X)_1 | tilde(X)_2) = (pi^2 (3))^(-1) e^(-Q_2)$，其中
  #ceq($ &Q_2 \
    &= 1/3 [ (tilde(x)_1 - (1+i))^*(tilde(x)_1 - (1+i)) \
    &quad - (1+i)(tilde(x)_1 - (1+i))^*(tilde(x)_2 - (2-i) - i/3 (tilde(x)_3 - 3i)) \
    &quad - (1-i)(tilde(x)_2 - (2-i) - i/3 (tilde(x)_3 - 3i))^*(tilde(x)_1 - (1+i)) \
    &quad + 3(tilde(x)_2 - (2-i) - i/3 (tilde(x)_3 - 3i))^*(tilde(x)_2 - (2-i) - i/3 (tilde(x)_3 - 3i)) ], $)
  且 $tilde(g)_2 (tilde(X)_2 | tilde(X)_1) = (pi (9/4))^(-1) e^(-Q_3)$，$Q_3 = |tilde(x)_3 - M_3|^2$，$M_3 = 3i + 1/3 [(1+i)(tilde(x)_1 - (1+i)) - 3i(tilde(x)_2 - (2-i))]$。
]

*二元复 Gaussian 情形*　由 (3.3a.5)，当 $p = 2$ 时
#ceq($ EE[tilde(x)_1 | tilde(x)_2] = tilde(mu)_1 + (Sigma_12/Sigma_22)(tilde(x)_2 - tilde(mu)_2) = tilde(mu)_1 + (sigma_1 sigma_2 rho/sigma_2^2)(tilde(x)_2 - tilde(mu)_2) = tilde(mu)_1 + (sigma_1/sigma_2) rho (tilde(x)_2 - tilde(mu)_2), quad (3.3a.8) $)
类似地
#eqn("3.3a.9", $ EE[tilde(x)_2 | tilde(x)_1] = tilde(mu)_2 + (sigma_2/sigma_1) rho (tilde(x)_1 - tilde(mu)_1). $)
系数 $sigma_12/sigma_22$ 与 $sigma_12/sigma_11$ 称为回归系数。

#heading(level: 3, outlined: true, bookmarked: true)[习题 3.3]

#numlist((
  [设实 $p times 1$ 向量 $X$ 服从 $p$ 元非奇异正态密度 $X ~ N_p (mu, Sigma)$，$Sigma > O$。令 $u = X' Sigma^(-1) X$，利用 mgf 推导 $u$ 的密度：(1) $mu = O$；(2) $mu != O$。],
  [对复非奇异 Gaussian 情形，当 $mu = O$ 时重做习题 3.3.1。],
  [注意习题 3.3.1 所得密度是实 $p$ 元 Gaussian 的非中心卡方密度，推导自由度为 $m, n$ 的非中心 $F$（分子卡方非中心、分母卡方中心，两卡方独立）密度。],
  [对复 Gaussian 情形重做习题 3.3.3。],
  [把习题 3.3.1 中 $u$ 的密度视为实非中心卡方密度，推导实双非中心 $F$ 的密度。],
  [对相应复情形重做习题 3.3.5。],
  [构造一个 $3 times 3$ Hermitian 正定矩阵 $V$，作为 $3 times 1$ 向量变量 $tilde(X)$ 的协方差矩阵；计算 $V^(-1)$，构造 $tilde(X)$ 的 Gaussian 密度。取 $EE[tilde(X)] = O$，推导 (1) $tilde(x)_1, tilde(x)_2$；(2) $tilde(x)_1, tilde(x)_3$；(3) $tilde(x)_2, tilde(x)_3$ 的边缘联合密度。],
  [在习题 3.3.7 中，取 $EE[tilde(X)] = mu tilde = O$，计算 (1) $EE[tilde(x)_1 | tilde(x)_2]$；(2) 给定 $tilde(x)_3$ 时 $tilde(x)_1, tilde(x)_2$ 的条件联合密度。],
  [在习题 3.3.8 中，计算给定 $tilde(x)_2, tilde(x)_3$ 时 $tilde(x)_1$ 条件空间中的 mgf，即 $EE[e^((t_1 tilde(x)_1)) | tilde(x)_2, tilde(x)_3]$。],
  [在习题 3.3.9 中，计算 $tilde(x)_2, tilde(x)_3$ 边缘空间中的 mgf。习题 3.3.9 与 3.3.10 的结果与 $tilde(X)$ 的 mgf 有何联系？],
))

#heading(level: 2, outlined: true, bookmarked: true)[3.4　实情形二次型的卡方性与独立性]

设 $p times 1$ 向量 $X$ 服从实 $p$ 元 Gaussian 密度，均值向量为零、协方差矩阵为单位矩阵，即 $X ~ N_p (O, I)$，其分量相互独立且为实标量标准正态变量。设 $u = X' A X$，$A = A'$ 是实二次型。二次型的卡方性已在第 2 章讨论。本节从这样的 $u$ 出发再考虑其推广。当 $A = A'$ 时，存在标准正交矩阵 $P$（$P P' = I$，$P' P = I$）使 $P' A P = "diag"(lambda_1, dots, lambda_p)$，其中 $lambda_j$ 为 $A$ 的特征值。令 $Y = P' X$，$EE[Y] = O$，$"Cov"(Y) = P' I P = I$；$Y$ 是 $X$ 的线性函数，故亦为实 Gaussian 分布，于是 $Y ~ N_p (O, I)$。因此 $y_j^2 ~ chi_1^2$，$j = 1, dots, p$，且各 $y_j^2$ 相互独立。注意
#eqn("3.4.1", $ u = X' A X = Y' P' A P Y = lambda_1 y_1^2 + dots.c + lambda_p y_p^2. $)
有如下结果（对应定理 2.2.1）。

#thm("3.4.1")[设 $p times 1$ 向量为实 Gaussian，参数 $mu = O$、$Sigma = I$（即 $X ~ N_p (O, I)$）。设 $u = X' A X$，$A = A'$。则 $u = X' A X ~ chi_r^2$（自由度为 $r$ 的实卡方），当且仅当 $A = A^2$ 且 $A$ 的秩为 $r$。]

#proof[
  当 $A = A'$ 时，有表示 (3.4.1)。若 $A = A^2$，则 $A$ 的特征值全为 1 与 0，其中 $r$ 个为 1、其余为零，于是 (3.4.1) 成为 $r$ 个独立自由度 1 实卡方之和，即自由度 $r$ 的实卡方。第二部分：假定 $u = X' A X ~ chi_r^2$，则 $M_u (t) = (1 - 2 t)^(-r/2)$，$1 - 2 t > 0$。由 (3.4.1)，$M_(y_j^2)(t) = (1 - 2 t)^(-1/2)$，$M_(lambda_j y_j^2)(t) = (1 - 2 lambda_j t)^(-1/2)$，$M_u (t) = product_(j=1)^p (1 - 2 lambda_j t)^(-1/2)$，故
  #eqn("3.4.2", $ (1 - 2 t)^(-r/2) = product_(j=1)^p (1 - 2 lambda_j t)^(-1/2), quad 1 - 2 t > 0, quad 1 - 2 lambda_j t > 0, j = 1, dots, p. $)
  两边取自然对数、展开并比较 $2 t, (2 t)^2, dots$ 的系数，得
  #eqn("3.4.3", $ r = sum_(j=1)^p lambda_j = sum_(j=1)^p lambda_j^2 = sum_(j=1)^p lambda_j^3 = dots.c $)
  (3.4.3) 的唯一解是 $r$ 个 $lambda_j$ 为 1，其余为零。仅有此性质不能保证 $A$ 幂等，但特征值为 0 或 1 加上 $A = A'$ 即保证 $A = A^2$。证毕。
]

考虑推广。设 $p times 1$ 向量 $X ~ N_p (O, Sigma)$，$Sigma > O$。当 $Sigma$ 正定时可定义 $Sigma^(1/2)$。令 $Z = Sigma^(-1/2) X$，因 $Z$ 是 $X$ 的线性函数且 $EE[Z] = O$、$"Cov"(Z) = I$，故 $Z ~ N_p (O, I)$。定理 3.4.1 适用于 $Z$。于是 $u = X' A X = Z' Sigma^(1/2) A Sigma^(1/2) Z$，且 $Sigma^(1/2) A Sigma^(1/2) = (Sigma^(1/2) A Sigma^(1/2))'$，由定理 3.4.1 得：

#thm("3.4.2")[设 $p times 1$ 向量 $X ~ N_p (O, Sigma)$，$Sigma > O$。则 $q = X' A X$，$A = A'$，是自由度为 $r$ 的实卡方，当且仅当 $Sigma^(1/2) A Sigma^(1/2)$ 幂等且秩为 $r$；等价地，当且仅当 $A = A Sigma A$ 且 $A$ 的秩为 $r$。]

一般情形：设 $X ~ N_p (mu, Sigma)$，$Sigma > O$，$q = X' A X$，$A = A'$。由表示 (2.2.1)，
#eqn("3.4.4", $ q = lambda_1 (u_1 + b_1)^2 + dots.c + lambda_p (u_p + b_p)^2 equiv lambda_1 w_1^2 + dots.c + lambda_p w_p^2, $)
其中 $U = (u_1, dots, u_p)' ~ N_p (O, I)$，$lambda_j$ 是 $Sigma^(1/2) A Sigma^(1/2)$ 的特征值，$b_i$ 是 $P' Sigma^(-1/2) mu$ 的第 $i$ 个分量，$P$ 为 $p times p$ 标准正交矩阵，其第 $j$ 列为对应于 $lambda_j$ 的规范化特征向量。当 $mu = O$ 时 $w_j^2$ 为自由度 1 的实中心卡方；否则为自由度 1、非中心参数 $1/2 b_j^2$ 的实非中心卡方。故一般地 (3.4.4) 是独立实非中心卡方变量（各自由度 1）的线性函数。

#exmp("3.4.1")[设 $X ~ N_3 (O, Sigma)$，$q = X' A X$，其中
#ceq($ X = mat(x_1; x_2; x_3), quad Sigma = mat(2, 0, -1; 0, 2, -1; -1, -1, 3), quad A = mat(1, 1, 1; 1, 1, 1; 1, 1, 1). $)
(1) 应用定理 3.4.2 以及独立验证 $q ~ chi_1^2$；(2) 若均值向量 $mu = [-1, 1, -2]'$，则 $q$ 的分布是什么？]

#sol[
  (1) $mu = O$，且 $X' A X = x_1^2 + x_2^2 + x_3^2 + 2(x_1 x_2 + x_1 x_3 + x_2 x_3) = (x_1 + x_2 + x_3)^2$。令 $y_1 = x_1 + x_2 + x_3$，则 $EE[y_1] = 0$，且
  #ceq($ "Var"(y_1) = 1/3 [2 + 2 + 3 + 0 - 2 - 2] = 1/3 (3) = 1. $)
  故 $y_1$ 为标准正态，$q = y_1^2 ~ chi_1^2$。应用定理 3.4.2：$A Sigma A = A$（直接计算得 $A Sigma A = A$），由定理 3.4.2，$q = X' A X ~ chi_r^2$，其中 $r$ 为 $A$ 的秩；本例 $A$ 的秩为 1，故 $q ~ chi_1^2$。当 $mu != O$ 时 $q ~ chi_1^2 (lambda)$，$lambda = 1/2 mu' Sigma^(-1) mu$。计算得 $Sigma^(-1) = 1/8 mat(5, 1, 2; 1, 5, 2; 2, 2, 4)$，故
  #ceq($ lambda = 1/2 mu' Sigma^(-1) mu = 1/16 [-1, 1, -2] mat(5, 1, 2; 1, 5, 2; 2, 2, 4) mat(-1; 1; -2) = 9/2. $)
  计算完毕。
]

#heading(level: 3, outlined: true, bookmarked: true)[3.4.1　二次型的独立性]

另一个相关结果是实情形二次型的独立性，它在方差分析、回归与模型构建（假定误差正态）等统计技巧的理论基础中很重要。先陈述分量独立分布的 Gaussian 向量中二次型独立性的结果。

#thm("3.4.3")[设 $u_1 = X' A X$，$A = A'$ 与 $u_2 = X' B X$，$B = B'$ 是 $X ~ N_p (mu, I)$ 的两个二次型。则 $u_1$ 与 $u_2$ 独立分布，当且仅当 $A B = O$。]

注意无论 $mu = O$ 还是 $mu != O$，独立性都成立；协方差矩阵为 $sigma^2 I$（$sigma^2 > 0$ 为实标量）时仍成立。若协方差矩阵为 $Sigma > O$，定理 3.4.3 的陈述需修改。

#proof[
  由 $A B = O$ 得 $A B = O = O' = (A B)' = B' A' = B A$，即 $A$ 与 $B$ 可交换。于是存在标准正交矩阵 $P$ 同时对角化 $A$ 与 $B$：
  #ceq($ A B &= O \
    &=> P' A B P \
    &= O \
    &=> P' A P P' B P \
    &= D_1 D_2 \
    &= O, quad D_1 \
    &= "diag"(lambda_1, dots, lambda_p), quad D_2 \
    &= "diag"(nu_1, dots, nu_p), quad (3.4.5) $)
  其中 $lambda_j$ 是 $A$ 的特征值，$nu_j$ 是 $B$ 的特征值。令 $Y = P' X$，则
  #ceq($ u_1 = lambda_1 y_1^2 + dots.c + lambda_p y_p^2, quad (3.4.6); quad u_2 = nu_1 y_1^2 + dots.c + nu_p y_p^2, quad (3.4.7) $)
  $y_j$ 实且独立分布。$D_1 D_2 = O$ 意味着凡 $lambda_j != 0$ 时相应 $nu_j = 0$，反之亦然；即凡 $y_j$ 出现在 (3.4.6) 中就在 (3.4.7) 中不出现，反之亦然。独立的 $y_j$ 在 (3.4.6) 与 (3.4.7) 中被分开，故 $u_1$ 与 $u_2$ 独立分布。必要性部分（由独立性推出 $A B = O$）需更多矩阵运算，不能简单逆推；注意统计文献中有若干不正确或不完整的证明，中心情形的正确证明见 Mathai 与 Provost (1992)。
]

若 $X ~ N_p (mu, Sigma)$，$Sigma > O$，考虑变换 $Y = Sigma^(-1/2) X ~ N_p (Sigma^(-1/2) mu, I)$，则 $u_1 = X' A X = Y' Sigma^(1/2) A Sigma^(1/2) Y$，$u_2 = X' B X = Y' Sigma^(1/2) B Sigma^(1/2) Y$，可应用定理 3.4.3。此时矩阵正交意味着 $Sigma^(1/2) A Sigma^(1/2) Sigma^(1/2) B Sigma^(1/2) = O => A Sigma B = O$。于是有如下结果。

#thm("3.4.4")[设 $u_1 = X' A X$，$A = A'$ 与 $u_2 = X' B X$，$B = B'$，其中 $X ~ N_p (mu, Sigma)$，$Sigma > O$。则 $u_1$ 与 $u_2$ 独立分布，当且仅当 $A Sigma B = O$。]

$p$ 元实 Gaussian 密度指数中出现的二次型 $y = (X - mu)' Sigma^(-1)(X - mu)$ 的分布是什么？先求 $y$ 的 mgf：
#ceq($ M_y (t) = EE[e^(t y)] = 1/((2 pi)^(p/2) |Sigma|^(1/2)) integral_X e^(t (X - mu)' Sigma^(-1)(X - mu) - 1/2 (X - mu)' Sigma^(-1)(X - mu)) d X = (1 - 2 t)^(-p/2), quad 1 - 2 t > 0. quad (3.4.8) $)
这是自由度 $p$ 的实卡方随机变量的 mgf。因此：

#thm("3.4.5")[当 $X ~ N_p (mu, Sigma)$，$Sigma > O$ 时，
#eqn("3.4.9", $ y = (X - mu)' Sigma^(-1)(X - mu) ~ chi_p^2, $) 且若 $y_1 = X' Sigma^(-1) X$，则 $y_1 ~ chi_p^2 (lambda)$，即自由度 $p$、非中心参数 $lambda = 1/2 mu' Sigma^(-1) mu$ 的实非中心卡方。]

#exmp("3.4.2")[设 $X ~ N_3 (mu, Sigma)$，考虑二次型 $u_1 = X' A X$ 与 $u_2 = X' B X$，其中
#ceq($ X = mat(x_1; x_2; x_3), quad Sigma = mat(2, 0, -1; 0, 2, -1; -1, -1, 3), quad A = mat(1, 1, 1; 1, 1, 1; 1, 1, 1), $)
#ceq($ B = 1/3 mat(2, -1, -1; -1, 2, -1; -1, -1, 2), quad mu = mat(1; 2; 3). $)
证明 $u_1$ 与 $u_2$ 独立分布。]

#sol[
  令 $J$ 为元素全为 1 的 $3 times 1$ 列向量，则 $A = J J'$，$B = I - 1/3 J J'$。又 $J' J = 3$，$J' Sigma = J'$，故 $A Sigma = J J' Sigma = J J'$，从而 $A Sigma B = J J'[I - 1/3 J J'] = J J' - J J' = O$。由定理 3.4.4，$u_1$ 与 $u_2$ 独立分布。也可独立证明：$u_3 = x_1 + x_2 + x_3 = J' X$ 服从标准正态（见例 3.4.1）。$B X$ 的第一分量为 $1/3 [2, -1, -1] X = 1/3 (2 x_1 - x_2 - x_3) equiv u_4$。$u_3$ 与 $u_4$ 为同一实正态向量 $X$ 的线性函数，故均为实正态；其协方差为
  #ceq($ "Cov"(u_3, u_4) = 1/3 [1, 1, 1] "Cov"(X) mat(2; -1; -1) = 1/3 [1, 1, 1] mat(2; -1; -1) = 0, $)
  故 $u_3$ 与 $u_4$ 独立。对 $B X$ 的第二、三分量同样可证，故 $u_3$ 与 $B X$ 独立。于是 $u_3^2 = (J' X)^2 = X' J J' X = X' A X = u_1$ 与 $(B X)'(B X) = X' B' B X = X' B X = u_2$ 独立（因 $B$ 对称幂等，$B' B = B$）。这证明了结论。
]

#heading(level: 2, outlined: true, bookmarked: true)[3.4a　复 Gaussian 情形中的卡方性与独立性]

设复域中 $p times 1$ 向量 $tilde(X) ~ tilde(N)_p (O, I)$。设 $tilde(u) = tilde(X)^* A tilde(X)$ 为 Hermitian 型，$A = A^*$。则存在酉矩阵 $Q$（$Q Q^* = I$，$Q^* Q = I$）使 $Q^* A Q = "diag"(lambda_1, dots, lambda_p)$，其中 $lambda_j$ 为 $A$ 的特征值。当 $A$ 为 Hermitian 时（实情形即 $A = A'$ 对称），$A$ 的特征值全为实数。令 $tilde(Y) = Q^* tilde(X)$，则
#eqn("3.4a.1", $ tilde(u) = tilde(X)^* A tilde(X) = tilde(Y)^* Q^* A Q tilde(Y) = lambda_1 |tilde(y)_1|^2 + dots.c + lambda_p |tilde(y)_p|^2, $)
其中 $|tilde(y)_j|$ 为 $tilde(y)_j$ 的模。若 $tilde(y)_j = y_(j 1) + i y_(j 2)$，则 $|tilde(y)_j|^2 = y_(j 1)^2 + y_(j 2)^2$。可得与定理 3.4.1 对应的结果：

#thm("3.4a.1")[设 $tilde(X) ~ tilde(N)_p (O, I)$，$tilde(u) = tilde(X)^* A tilde(X)$，$A = A^*$。则 $tilde(u) ~ tilde(chi)_r^2$（复域中自由度 $r$ 的卡方随机变量），当且仅当 $A = A^2$（幂等）且 $A$ 的秩为 $r$。]

#proof[
  幂等矩阵定义 $A = A^2$ 对实或复元素均适用。设 $A$ 幂等且秩为 $r$，则 $A$ 有 $r$ 个特征值为 1，其余为零，(3.4a.1) 成为 $tilde(u) = |tilde(y)_1|^2 + dots.c + |tilde(y)_r|^2 ~ tilde(chi)_r^2$，即参数 $(alpha = r, beta = 1)$ 的实 gamma，其 mgf 为 $(1 - t)^(-r)$，$1 - t > 0$。必要性：设 $tilde(u) ~ tilde(chi)_r^2$，mgf 为 $(1 - t)^(-r)$。由 (3.4a.1)，$|tilde(y)_j|^2 ~ tilde(chi)_1^2$，mgf 为 $(1 - t)^(-1)$，故 $M_(lambda_j |tilde(y)_j|^2)(t) = (1 - lambda_j t)^(-1)$，于是
  #eqn("3.4a.2", $ (1 - t)^(-r) = product_(j=1)^p (1 - lambda_j t)^(-1). $)
  两边取自然对数、展开并比较 $t, t^2, dots$ 的系数，得
  #eqn("3.4a.3", $ r = sum_(j=1)^p lambda_j = sum_(j=1)^p lambda_j^2 = dots.c $)
  $lambda_j$ 只有 $r$ 个为 1、其余为零。结合 $A = A^*$ 保证 $A = A^2$ 且秩为 $r$。证毕。
]

与定理 3.4.2 对应的推广为（证明与实情形平行）：

#thm("3.4a.2")[设 $tilde(X) ~ tilde(N)_p (O, Sigma)$，$Sigma > O$，$tilde(u) = tilde(X)^* A tilde(X)$，$A = A^*$。则 $tilde(u) ~ tilde(chi)_r^2$（复域中自由度 $r$ 的卡方），当且仅当 $A = A Sigma A$ 且 $A$ 的秩为 $r$。]

#exmp("3.4a.1")[设 $tilde(X) ~ tilde(N)_3 (tilde(mu), Sigma)$，$tilde(u) = tilde(X)^* A tilde(X)$，其中
#ceq($ tilde(X) = mat(tilde(x)_1; tilde(x)_2; tilde(x)_3), quad Sigma = mat(3, -(1+i), -(1-i); -(1-i), 3, -(1+i); -(1+i), -(1-i), 3). $)
按原书：$Sigma = mat(3, -(1+i), -(1-i); -(1-i), 3, -(1+i); -(1+i), -(1-i), 3)$（注意原书第三行前两元素可能为 $-(1+i), -(1-i)$），$A = mat(1, 1, 1; 1, 1, 1; 1, 1, 1)$，$tilde(mu) = mat(2+i; -i; 2i)$。先确定 $Sigma$ 是否可作为协方差矩阵，再确定 (1) $tilde(mu) = O$；(2) 给定 $tilde(mu)$ 时 $tilde(u)$ 的分布（用定理 3.4a.2 及独立方法）。]

#sol[
  注意 $Sigma = Sigma^*$ 为 Hermitian。顺序主子式 $det((3)) = 3 > 0$，$det(mat(3, -(1+i); -(1-i), 3)) = 9 - 2 = 7 > 0$，$det(Sigma) = 13 > 0$，故 $Sigma$ 为 Hermitian 正定。当 $tilde(mu) = O$ 时验证 $A Sigma A = A$：令 $A = J J'$，$J' = [1, 1, 1]$，$J' J = 3$，$J' Sigma = 1/3 J'$？按原书结果可得 $A Sigma A = A$，由定理 3.4a.2，$tilde(u) ~ tilde(chi)_1^2$，即参数 $(alpha = 1, beta = 1)$ 的实 gamma。也可独立验证：令 $tilde(u)_1 = tilde(x)_1 + tilde(x)_2 + tilde(x)_3 = A_1 tilde(X)$，$A_1 = (1, 1, 1)'$，则 $tilde(u)_1^* tilde(u)_1 = tilde(X)^* A_1 A_1 tilde(X) = tilde(X)^* A tilde(X)$。当 $tilde(mu) = O$ 时 $EE[tilde(u)_1] = 0$，
  #ceq($ "Var"(tilde(u)_1) &= "Var"(tilde(x)_1) + "Var"(tilde(x)_2) + "Var"(tilde(x)_3) + ["Cov"(tilde(x)_1, tilde(x)_2) + "Cov"(tilde(x)_2, tilde(x)_1)] \
    &quad + ["Cov"(tilde(x)_1, tilde(x)_3) + "Cov"(tilde(x)_3, tilde(x)_1)] + ["Cov"(tilde(x)_2, tilde(x)_3) + "Cov"(tilde(x)_3, tilde(x)_2)] \
    &= 1/3 {3 + 3 + 3 + [-(1+i) - (1-i)] + [-(1-i) - (1+i)] + [-(1+i) - (1-i)]} \
    &= 1/3 [9 - 6] \
    &= 1. $)
  故 $tilde(u)_1$ 为复域标准正态，$tilde(u)_1^* tilde(u)_1 ~ tilde(chi)_1^2$。当 $tilde(mu) = (2+i, -i, 2i)'$ 时，该卡方非中心，非中心参数 $lambda = tilde(mu)^* Sigma^(-1) tilde(mu)$。计算 $Sigma^(-1) = 1/(|Sigma|) ["Cof"(Sigma)]'$ 得
  #ceq($ Sigma^(-1) = 1/13 mat(7, 3+i, 3-i; 3-i, 7, 3+i; 3+i, 3-i, 7), quad lambda = 1/13 [2-i, i, -2i] mat(7, 3+i, 3-i; 3-i, 7, 3+i; 3+i, 3-i, 7) mat(2+i; -i; 2i) = 2052/13 approx 157.85. $)
  计算完毕。
]

#heading(level: 3, outlined: true, bookmarked: true)[3.4a.1　Hermitian 型的独立性]

本小节主要陈述 Hermitian 型的结果（与实情形平行）。

#thm("3.4a.3")[设 $tilde(u)_1 = tilde(X)^* A tilde(X)$，$A = A^*$ 与 $tilde(u)_2 = tilde(X)^* B tilde(X)$，$B = B^*$，其中 $tilde(X) ~ tilde(N)_p (tilde(mu), I)$。则 $tilde(u)_1$ 与 $tilde(u)_2$ 独立分布，当且仅当 $A B = O$。]

#proof[
  设 $A B = O$，则 $A B = O = O^* = (A B)^* = B^* A^* = B A$，故存在酉矩阵 $Q$ 同时对角化 $A, B$：$Q^* A Q = "diag"(lambda_1, dots, lambda_p) = D_1$，$Q^* B Q = "diag"(nu_1, dots, nu_p) = D_2$。由 $A B = O$ 得 $D_1 D_2 = O$。又
  #ceq($ tilde(u)_1 = tilde(Y)^* D_1 tilde(Y) = lambda_1 |tilde(y)_1|^2 + dots.c + lambda_p |tilde(y)_p|^2, quad (3.4a.5); quad tilde(u)_2 = nu_1 |tilde(y)_1|^2 + dots.c + nu_p |tilde(y)_p|^2, quad (3.4a.6) $)
  其中 $tilde(Y) = Q^* tilde(X)$。因 $D_1 D_2 = O$，凡 $lambda_j != 0$ 时相应 $nu_j = 0$，反之亦然；故独立的 $tilde(y)_j$ 在 (3.4a.5)、(3.4a.6) 中分开，从而 $tilde(u)_1, tilde(u)_2$ 独立。必要性需更多矩阵代数，此处不给出。一般结果为：
]

#thm("3.4a.4")[设 $tilde(X) ~ tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$。则 Hermitian 型 $tilde(u)_1 = tilde(X)^* A tilde(X)$，$A = A^*$ 与 $tilde(u)_2 = tilde(X)^* B tilde(X)$，$B = B^*$ 独立分布，当且仅当 $A Sigma B = O$。]

考虑 $p$ 元复 Gaussian 密度指数中 $tilde(y) = (tilde(X) - tilde(mu))^* Sigma^(-1)(tilde(X) - tilde(mu))$ 的密度。求其 mgf：因 $tilde(y)$ 为实数，取实参数 $t$，
#ceq($ M_(tilde(y))(t) = EE[e^(t tilde(y))] = 1/(pi^p |det(Sigma)|) integral_(tilde(X)) e^(t (tilde(X) - tilde(mu))^* Sigma^(-1)(tilde(X) - tilde(mu)) - (tilde(X) - tilde(mu))^* Sigma^(-1)(tilde(X) - tilde(mu))) d tilde(X) = (1 - t)^(-p), quad 1 - t > 0. quad (3.4a.7) $)
这是参数 $(alpha = p, beta = 1)$ 的实 gamma 随机变量（即复域中自由度 $p$ 的卡方）的 mgf。因此：

#thm("3.4a.5")[当 $tilde(X) ~ tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$ 时，$tilde(y) = (tilde(X) - tilde(mu))^* Sigma^(-1)(tilde(X) - tilde(mu))$ 服从参数 $(alpha = p, beta = 1)$ 的实 gamma 或复域中自由度 $p$ 的卡方分布，即
#eqn("3.4a.8", $ tilde(y) ~ "gamma"(alpha = p, beta = 1) quad "或" quad tilde(y) ~ tilde(chi)_p^2. $)]

#exmp("3.4a.2")[设 $tilde(X) ~ tilde(N)_3 (tilde(mu), Sigma)$，$tilde(u)_1 = tilde(X)^* A tilde(X)$，$tilde(u)_2 = tilde(X)^* B tilde(X)$，其中
#ceq($ tilde(X) = mat(tilde(x)_1; tilde(x)_2; tilde(x)_3), quad tilde(mu) = mat(2-i; 3+2i; 1-i), quad Sigma = mat(3, -(1+i), -(1-i); -(1-i), 3, -(1+i); -(1+i), -(1-i), 3). $)
按原书 $Sigma$ 同前例、$A = mat(1, 1, 1; 1, 1, 1; 1, 1, 1)$，$B = 1/3 mat(2, -1, -1; -1, 2, -1; -1, -1, 2)$。(1) 用定理 3.4a.4 证明 $tilde(u)_1$ 与 $tilde(u)_2$ 独立分布；(2) 不用定理 3.4a.4 证明。]

#sol[
  用定理 3.4a.4：需证 $A Sigma B = O$（与 $tilde(mu)$ 无关）。令 $A = J J'$，$J' = [1, 1, 1]$，$J' J = 3$，则 $J' Sigma = 1/3 J'$，$J' B = O$，故 $A Sigma = J J' Sigma = 1/3 J J'$，$A Sigma B = 1/3 J (J' B) = O$，得证。独立证明：令 $tilde(u)_3 = J' tilde(X) = tilde(x)_1 + tilde(x)_2 + tilde(x)_3$，$tilde(u)_4 = 1/3 [2 tilde(x)_1 - tilde(x)_2 - tilde(x)_3]$ 为 $B tilde(X)$ 的第一行。由变量平移不改变独立性，可令 $tilde(mu) = O$。则
  #ceq($ "Cov"(tilde(u)_3, tilde(u)_4) = 1/3 [1, 1, 1] Sigma mat(2; -1; -1) = 1/3 [1, 1, 1] mat(2; -1; -1) = 0, $)
  故 $tilde(u)_3$ 与 $tilde(u)_4$ 不相关，从而独立（均为正态向量 $tilde(X)$ 的线性函数）。对 $B tilde(X)$ 每行成立，故 $tilde(u)_3$ 与 $B tilde(X)$ 独立。但 $tilde(u)_1 = tilde(u)_3^* tilde(u)_3$，$tilde(u)_2 = (B tilde(X))^* (B tilde(X)) = tilde(X)^* B^* B tilde(X) = tilde(X)^* B tilde(X)$（$B$ 对称幂等），故两者独立。计算完毕。
]

#heading(level: 3, outlined: true, bookmarked: true)[习题 3.4]

#numlist((
  [在实情形 (3.4.4) 右端，对 $mu = O$ 计算以下各量的密度："(i)" $z_1^2$；"(ii)" $lambda_1 z_1^2$；"(iii)" $lambda_1 z_1^2 + lambda_2 z_2^2$；"(iv)" $lambda_1 z_1^2 + dots.c + lambda_4 z_4^2$，若 $lambda_1 = lambda_2$，$lambda_3 = lambda_4$。],
  [在实情形计算 $u = X' A X$，$A = A'$ 的密度，当 "(i)" $X ~ N_p (O, Sigma)$，$Sigma > O$；"(ii)" $X ~ N_p (mu, Sigma)$，$Sigma > O$。],
  [修改定理 3.4.1 的陈述，当 "(i)" $X ~ N_p (O, sigma^2 I)$，$sigma^2 > 0$；"(ii)" $X ~ N_p (mu, sigma^2 I)$，$mu != O$。],
  [证明定理 3.4.3 的“仅当”部分。],
  [在相应复域中证明习题 3.4.1 的 (i)、(ii)、(iii) 情形。],
  [给出定理 3.4a.3 的“仅当”部分的证明。],
  [一个至少含一个复元素的矩阵 $A$ 能否同时 Hermitian 且幂等？证明你的结论。],
  [设 $p times 1$ 向量 $X ~ N_p (O, Sigma)$，$Sigma > O$，令 $u = X' A X$，$A = A'$。对 $p = 2$ 计算 $u$ 的密度，并证明此密度可写为 ${}_1 F_1$ 型超几何级数。],
  [若 $tilde(X)$ 在复域中，$tilde(X) ~ tilde(N)_p (O, Sigma)$，$Sigma > O$，重做习题 3.4.8。],
  [给出定理 3.4.4 与 3.4a.4 的“仅当”部分的证明。],
))
