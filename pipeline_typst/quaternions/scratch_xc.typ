#import "style.typ": *

"我们还需要一个联系单位与类数的引理"。

#lem("39.4.7")[$ [R^times_(>Omega 0) : R^times^2] = 2 [Cl_Omega(R) : Cl(R)]. $]

*"证明".* "指数" $[R^times_(>Omega 0) : R^times^2]$ "与" $S$ "无关"，"它与类数的关系如下"。"对每个实位" $v$，"定义"
$sgn_v: F^times arrow.r { -1, 1 }$
"为实符号" $sgn_v(a) = sgn(v(a))$。"令"

$sgn_Omega: F^times arrow.r { -1, 1 }^Omega,quad a mapsto (sgn_v(a))_v$

"收集各位" $v in Omega$ "处的符号"。"于是有正合列"

#eqn("39.4.8")[$1 arrow.r { -1, 1 }^Omega / sgn_Omega(R^times) arrow.r Cl_Omega(R) arrow.r Cl(R) arrow.r 1,$]

"其中左侧的映射由如下方式诱导"："将" ${ -1, 1 }^Omega$ "中的符号组映到任意一个具有相应符号的" $a in F^times$ "所生成的主理想"。

"还有第二个"（"平凡的"）"正合列"

#eqn("39.4.9")[$1 arrow.r R^times_(>Omega 0) / R^times^2 arrow.r R^times / R^times^2 overset(sgn_Omega, arrow.r) { } { -1, 1 }^Omega arrow.r { -1, 1 }^Omega / sgn_Omega(R^times) arrow.r 1$]

"它是由初等阿贝尔" $2$-"群"（"或" $bb(F)_2$-"向量空间"）"组成的"。"将" (39.4.9) "与" (39.4.8) "合并"，"并注意到由狄利克雷单位定理有" $[R^times : R^times^2] = 2^r$，"而由假设有" $ \# Omega = r - 1$，"我们得到"

$[R^times_(>Omega 0) : R^times^2] = 2^(r - \# Omega) [Cl_Omega(R) : Cl(R)] = 2 [Cl_Omega(R) : Cl(R)]. square$$

#defn("39.4.10")[对于二次 $R$-序 $S subset.eq K$，哈塞单位指数定义为
$ Q(S) := [op("Nm")_(K|F)(S^times) : R^(times 2)]. $
由于 $S^times$ 和 $R^times$ 的 $bb(Z)$-秩相同，我们有 $Q(S) < infinity$。]

#rem("39.4.11")[哈塞 [Hass52, Sätze 14–29] 证明了许多关于 $Q(bb(Z)_K)$ 的定理，其中包括 $Q(bb(Z)_K) le 2$；另见 Washington [Was97, Theorem 4.12]。]

现在我们可以用一种简化的方式写出椭圆周期数 $m_q$。

#prop("39.4.12")[$
m_q = sum_(S subset K_q, \#S^times_"tors" = 2q) frac(h(S), h(R) Q(S)) m(S, O; O^times),
$
其中 $h(R) = \# Pic R$，且 $h(S) = \# Pic S$。]

*证明.* 从式 (39.4.4) 开始，我们有
