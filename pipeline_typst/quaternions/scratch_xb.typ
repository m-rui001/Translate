#import "style.typ": *

#eqn("39.4.13")[$m_q = frac(1, 2) sum_(S subset K_q, \#S^times_"tors" = 2q) m(S, O; O^1).$]由引理 30.3.14，

#eqn("39.4.14")[$m(S, O; O^1) = m(S, O; O^times) [op("nrd")(O^times) : op("nrd")(S^times)].$]由于 $B$ 是不定的，由推论 31.1.11 可知 $op("nrd")(O^times) = R^times_(> Omega_0)$。由引理 39.4.7，

$b r a c k e t.l R^times_(> Omega_0) : R^(times 2) b r a c k e t.r = 2 b r a c k e t.l Cl_Omega R : Cl R b r a c k e t.r$。

因此

#eqn("39.4.15")[$[op("nrd")(O^times) : op("nrd")(S^times)]
= [R^times_(> Omega_0) : R^(times 2)] [R^(times 2) : op("nrd")(S^times)]
= frac(2[Cl_Omega R : Cl R], Q(S)).$]将式 (39.4.6) 和式 (39.4.15) 代入式 (39.4.14)，得到

#eqn("39.4.16")[$m(S, O; O^1)
= m(S, O; O^times) [op("nrd")(O^times) : op("nrd")(S^times)]
= frac(h(S)[R^times_(> Omega_0) : R^(times 2)], 2 \#Cl_Omega R) m(S, O; O^times)
= frac(h(S), h(R) Q(S)) m(S, O; O^times).$]最后，将式 (39.4.16) 代入式 (39.4.13)，并约去因子 $2$，即得所求。□
