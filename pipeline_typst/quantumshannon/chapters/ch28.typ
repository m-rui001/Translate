#import "../template.typ": *
== 附录 B　量子物理演化的唯一线性延拓

回想第 4.4.1 节，我们从物理角度论证了任何量子物理演化 $cal(N)$ 在作用于密度算符空间 $cal(D) \( cal(H)_A \)$ 时应该是凸线性的：
#eqn("B.1",[$ cal(N) \( lambda rho_A + \( 1 - lambda \) sigma_A \) = lambda cal(N) \( rho_A \) + \( 1 - lambda \) cal(N) \( sigma_A \) \, $])
 其中 $rho_A \, sigma_A ∈ cal(D) \( cal(H)_A \)$ 和 $lambda ∈ [0 \, 1]$。这里我们展示如何构造 $cal(N)$ 的唯一线性扩展 $tilde(cal(N))$，其作用在所有算符空间 $X_A ∈ cal(L) \( cal(H)_A \)$ 上是良好定义的。该发展遵循 Heinosaari 和 Ziman（2012）命题 2.30 中给出的办法。

我们首先定义 $tilde(cal(N)) \( 0 \) ≡ 0$，其中输入和输出被理解为零算符。接下来，我们将 $cal(N)$ 的作用扩展到所有正半定算符 $P_A eq.not 0$，如下所示：
#eqn("B.2",[$ tilde(cal(N)) \( P_A \) ≡ "Tr"{ P_A } cal(N) \( ["Tr"{ P_A }]^(- 1) P_A \) \, $])
，这里清楚地知道这从 $cal(N)$ 是良定义的，因为 $["Tr"{ P_A }]^(- 1) P_A$ 是一个密度算符。 现在考虑一个常数 $s > 0$，我们有尺度不变性：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$tilde(cal(N)) \( s P_A \)$], [$= "Tr"{ s P_A } cal(N) \( ["Tr"{ s P_A }]^(- 1) s P_A \)$], text(size: 9.2pt)[(B.3)],
  [$$], [$= s "Tr"{ P_A } cal(N) \( ["Tr"{ P_A }]^(- 1) P_A \)$], text(size: 9.2pt)[(B.4)],
  [$$], [$= s tilde(cal(N)) \( P_A \) .$], text(size: 9.2pt)[(B.5)]
)
]
 此外，对于两个非零正半定算符 $P_A$ 和 $Q_A$，我们有以下可加性关系：
#eqn("B.6",[$ tilde(cal(N)) \( P_A + Q_A \) = tilde(cal(N)) \( P_A \) + tilde(cal(N)) \( Q_A \) \, $])
，其来源是因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$tilde(cal(N)) \( P_A + Q_A \)$], text(size: 9.2pt)[],
  [$$], [$= "Tr"{ P_A + Q_A } cal(N) \( ["Tr"{ P_A + Q_A }]^(- 1) \( P_A + Q_A \) \)$], text(size: 9.2pt)[(B.7)],
  [$$], [$= "Tr"{ P_A + Q_A } cal(N) (frac(1, "Tr"{ P_A + Q_A }) P_A + frac(1, "Tr"{ P_A + Q_A }) Q_A)$], text(size: 9.2pt)[(B.8)],
  [$$], [$= "Tr"{ P_A + Q_A } cal(N) (frac("Tr"{ P_A }, "Tr"{ P_A + Q_A }) frac(P_A, "Tr"{ P_A }) + frac("Tr"{ Q_A }, "Tr"{ P_A + Q_A }) frac(Q_A, "Tr"{ Q_A }))$], text(size: 9.2pt)[(B.9)],
  [$$], [$= "Tr"{ P_A } cal(N) (frac(P_A, "Tr"{ P_A })) + "Tr"{ Q_A } cal(N) (frac(Q_A, "Tr"{ Q_A }))$], text(size: 9.2pt)[(B.10)],
  [$$], [$= tilde(cal(N)) \( P_A \) + tilde(cal(N)) \( Q_A \) \,$], text(size: 9.2pt)[(B.11)]
)
]
，在第四个等式中，我们利用了量子物理演化 $cal(N)$ 的凸线性。

对于下一步，回想任何厄米算符 $T_A$ 都可以写成正部分和负部分的线性组合：$T_A = T_A^(+) - T_A^(-)$，其中 $T_A^(+)$ 和 $T_A^(-)$ 都是半正定算符。因此我们定义 $tilde(cal(N))$ 对任何厄米算符 $T_A$ 的作用如下：
#eqn("B.12",[$ tilde(cal(N)) \( T_A \) ≡ tilde(cal(N)) \( T_A^(+) \) - tilde(cal(N)) \( T_A^(-) \) . $])
 要看以下加法关系对所有厄米 $S_A$ 和 $T_A$ 是否成立 
#eqn("B.13",[$ tilde(cal(N)) \( S_A + T_A \) = tilde(cal(N)) \( S_A \) + tilde(cal(N)) \( T_A \) \, $])
， 考虑 
#eqn("B.14",[$ S_A + T_A = \( S_A + T_A \)^(+) - \( S_A + T_A \)^(-) \, $])
 同时也 
#eqn("B.15",[$ S_A + T_A = S_A^(+) + T_A^(+) - S_A^(-) - T_A^(-) . $])
 将两边等式相等，我们得到 
#eqn("B.16",[$ \( S_A + T_A \)^(+) + S_A^(-) + T_A^(-) = \( S_A + T_A \)^(-) + S_A^(+) + T_A^(+) . $])
 现在我们利用这个等式，（B.6），以及（B.12）中的定义来建立（B.13）。

最后一步是将$tilde(cal(N))$的作用扩展到所有算符$X_A ∈ cal(L) \( cal(H)_A \)$。在这里，我们回顾一下，任何线性算符都可以写成实部和虚部的形式如下：
#eqn("B.17",[$ X_A^R ≡ 1 / 2 (X_A + X_A^dagger) \, X_A^I ≡ frac(1, 2 i) (X_A - X_A^dagger) \, $])
。通过观察，$X_A^R$和$X_A^I$是厄米算符。因此我们定义
#eqn("B.18",[$ tilde(cal(N)) \( X_A \) ≡ tilde(cal(N)) \( X_A^R \) + i tilde(cal(N)) \( X_A^I \) . $])
。这完成了量子物理演化$cal(N)$的一个良定义线性扩展$tilde(cal(N))$的开发。

为了证明它是唯一的，回想任何算子 $X_A$ 都可以表示为由基 ${ rho_A^(x \, y) }$ 的密度算子的线性组合，基如（4.185）所定义，具体如下：
#eqn("B.19",[$ X_A = ∑_(x \, y) alpha_(x \, y) rho_A^(x \, y) \, $])
 其中 $alpha_(x \, y) ∈ bb(C)$ 对所有 $x$ 和 $y$ 成立。从上述展开可以直接得出
#eqn("B.20",[$ tilde(cal(N)) \( X_A \) = ∑_(x \, y) alpha_(x \, y) cal(N) \( rho_A^(x \, y) \) . $])
 现在假设 $cal(N)'$ 是某个其他线性映射，使得 $cal(N)' \( rho_A \) = cal(N) \( rho_A \)$ 对所有 $rho_A ∈ cal(D) \( cal(H)_A \)$ 成立。则对所有 $X_A ∈ cal(L) \( cal(H)_A \)$，下列等式成立：
#eqn("B.21",[$ cal(N)' \( X_A \) = ∑_(x \, y) alpha_(x \, y) cal(N)' \( rho_A^(x \, y) \) = ∑_(x \, y) alpha_(x \, y) cal(N) \( rho_A^(x \, y) \) = tilde(cal(N)) \( X_A \) . $])
 因此，$cal(N)' = tilde(cal(N))$，因为它们在每个算子 $X_A ∈ cal(L) \( cal(H)_A \)$ 上的作用相同。

{
