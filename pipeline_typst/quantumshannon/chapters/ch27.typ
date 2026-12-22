#import "../template.typ": *
== 附录 A　补充结果

本节收集了我们在本书某些定理证明中使用的各种有用定义和引理。


#thmbox("引理", "A.0.1", none)[ 假设 $M$ 和 $N$ 是正半定算子。那么算子 $M + N$、$M N M$ 和 $N M N$ 也是正半定的。 ]



#thmbox("引理", "A.0.2", none)[ 假设算子 $hat(omega)$ 和 $omega$ 的迹小于或等于一。假设 $hat(omega)$ 位于算子区间 $[(1 - epsilon) omega \, (1 + epsilon) omega]$ 内。则 
#eqn("A.1",[$ lr(bar.v.double hat(omega) - omega bar.v.double)_1 lt.eq epsilon . $])


]



#proofblock[陈述“$hat(omega)$ 位于算子区间 $[(1 - epsilon) omega \, (1 + epsilon) omega]$ 中”等价于以下两个条件：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$(1 + epsilon) omega - hat(omega)$], [$= epsilon omega - (hat(omega) - omega) gt.eq 0 \,$], text(size: 9.2pt)[(A.2)],
  [$hat(omega) - (1 - epsilon) omega$], [$= (hat(omega) - omega) + epsilon omega gt.eq 0 .$], text(size: 9.2pt)[(A.3)]
)
]
 令 $alpha ≡ hat(omega) - omega$。让我们用正半定算子 $P$ 和 $Q$ 重写 $alpha$：
#eqn("A.4",[$ alpha = P - Q \, $])
 正如我们在引理 9.1.1 的证明中所做的。上述条件变为如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$epsilon omega - alpha$], [$gt.eq 0 \,$], text(size: 9.2pt)[(A.5)],
  [$alpha + epsilon omega$], [$gt.eq 0 .$], text(size: 9.2pt)[(A.6)]
)
]
 令正投影算子 $Pi_P$ 和 $Pi_Q$ 投影到 $P$ 和 $Q$ 的各自支撑上。然后我们将投影算子 $Pi_P$ 应用于第一个条件：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pi_P (epsilon omega - alpha) Pi_P$], [$gt.eq 0 \,$], text(size: 9.2pt)[(A.7)],
  [$arrow.r.double epsilon Pi_P omega Pi_P - Pi_P alpha Pi_P$], [$gt.eq 0 \,$], text(size: 9.2pt)[(A.8)],
  [$arrow.r.double epsilon Pi_P omega Pi_P - P$], [$gt.eq 0 \,$], text(size: 9.2pt)[(A.9)]
)
]
 其中第一个不等式来自引理 A.0.1。我们将投影算子 $Pi_Q$ 应用于第二个条件：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pi_Q (alpha + epsilon omega) Pi_Q$], [$gt.eq 0 \,$], text(size: 9.2pt)[(A.10)],
  [$arrow.r.double Pi_Q alpha Pi_Q + epsilon Pi_Q omega Pi_Q$], [$gt.eq 0 \,$], text(size: 9.2pt)[(A.11)],
  [$arrow.r.double - Q + epsilon Pi_Q omega Pi_Q$], [$gt.eq 0 \,$], text(size: 9.2pt)[(A.12)]
)
]
 其中第一个不等式同样来自引理 A.0.1。将两个正半定算子相加，通过引理 A.0.1 得到另一个正半定算子：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$epsilon Pi_P omega Pi_P - P - Q + epsilon Pi_Q omega Pi_Q$], [$gt.eq 0 \,$], text(size: 9.2pt)[(A.13)],
  [$arrow.r.double epsilon Pi_P omega Pi_P - lr(|hat(omega) - omega|) + epsilon Pi_Q omega Pi_Q$], [$gt.eq 0 .$], text(size: 9.2pt)[(A.14)]
)
]
 应用迹运算得到以下不等式：
#eqn("A.15",[$ epsilon "Tr"{omega} gt.eq "Tr"{lr(|hat(omega) - omega|)} = lr(bar.v.double hat(omega) - omega bar.v.double)_1 . $])
 利用假设 $"Tr"{omega} lt.eq 1$ 得到期望的结果。]



#thmbox("定理", "A.0.1", [极分解])[任何算子 #idxterm("极分解")$A$ 都存在左极分解 $A = U sqrt(A^dagger A)$，以及右极分解 $A = sqrt(A A^dagger) V$。 ]



#proofblock[我们通过调用奇异值分解给出仅针对右极分解的简单证明。任何算子 $A$ 都存在奇异值分解 $A = U_1 Sigma U_2$，其中 $U_1$ 和 $U_2$ 是酉算子，而 $Sigma$ 是具有正奇异值的算子。于是 $A A^dagger = U_1 Sigma U_2 U_2^dagger Sigma U_1^dagger = U_1 Sigma^2 U_1^dagger$，因此 $sqrt(A A^dagger) = U_1 Sigma U_1^dagger$。我们可以取 $V = U_1 U_2$ 并得到 $A$ 的右极分解为 $sqrt(A A^dagger) V = U_1 Sigma U_1^dagger U_1 U_2 = U_1 Sigma U_2 = A$。 ]



#thmbox("引理", "A.0.3", none)[ 考虑两个正交归一态的集合 ${ \| chi_j chevron.r }_(j ∈ \[ N \])$ 和 ${ \| zeta_j chevron.r }_(j ∈ \[ N \])$，使得 $chevron.l chi_j \| zeta_j chevron.r gt.eq 1 - epsilon$ 对所有 $j$ 成立。存在相位 $gamma_j$ 和 $delta_j$，使得 
#eqn("A.16",[$ chevron.l hat(chi) \| hat(zeta) chevron.r gt.eq 1 - epsilon \, $])
，其中 
#eqn("A.17",[$ \| hat(chi) chevron.r = 1 / sqrt(N) ∑_(j = 1)^N e^(i gamma_j) \| chi_j chevron.r \, \| hat(zeta) chevron.r = 1 / sqrt(N) ∑_(j = 1)^N e^(i delta_j) \| zeta_j chevron.r . $])


]



#proofblock[定义傅里叶变换态
#eqn("A.18",[$ \| hat(chi)_s chevron.r ≡ 1 / sqrt(N) ∑_(j = 1)^N e^(2 pi i j s \/ N) \| chi_j chevron.r \, $])
， 并以类似方式定义$\| hat(zeta)_s chevron.r$。根据帕塞瓦尔定理，得到
#eqn("A.19",[$ 1 / N ∑_(s = 1)^N chevron.l hat(chi)_s \| hat(zeta)_s chevron.r = 1 / N ∑_(j = 1)^N chevron.l chi_j \| zeta_j chevron.r gt.eq 1 - epsilon . $])
。 因此，至少有一个$s$的值满足以下不等式：$e^(i theta_s) chevron.l hat(chi)_s \| hat(zeta)_s chevron.r gt.eq 1 - epsilon$，对于某个相位$theta_s$。 设定$gamma_j = 2 pi j s \/ N$和$delta_j = gamma_j + theta_s$满足该引理的陈述。 ]


以下“支持引理”直接摘自 Renner（2005，附录 B）。


#thmbox("引理", "A.0.4", none)[ 设 $X_(A B) ∈ cal(L) \( cal(H)_A ⊗ cal(H)_B \)$ 为半正定，并设 $X_A ≡ "Tr"_B { X_(A B) }$ 和 $X_B ≡ "Tr"_A { X_(A B) }$。则 $"supp" \( X_(A B) \) subset.eq "supp" \( X_A \) ⊗ "supp" \( X_B \)$。 ]



#proofblock[首先假设 $X_(A B)$ 是秩一的，因此 $X_(A B) = \| Psi chevron.r chevron.l Psi \|_(A B)$ 对于某个向量 $\| Psi chevron.r_(A B) ∈ cal(H)_A ⊗ cal(H)_B$。根据 Schmidt 分解定理 (定理 3.8.1)，我们有 
#eqn("A.20",[$ \| Psi chevron.r_(A B) = ∑_(z ∈ cal(Z)) gamma_z \| theta_z chevron.r_A ⊗ \| xi_z chevron.r_B \, $])
，其中 $lr(|cal(Z)|) lt.eq min { dim \( cal(H)_A \) \, dim \( cal(H)_B \) }$、${ gamma_z }$ 是一组严格正数，并且 ${ \| theta_z chevron.r_A }$ 和 ${ \| xi_z chevron.r_B }$ 是正交归一基。然后 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"supp" \( X_(A B) \)$], [$= "span"{ \| Psi chevron.r_(A B) }$], text(size: 9.2pt)[(A.21)],
  [$$], [$subset.eq "span"{ \| theta_z chevron.r_A : z ∈ cal(Z) } ⊗ "span"{ \| xi_z chevron.r_B : z ∈ cal(Z) } .$], text(size: 9.2pt)[(A.22)]
)
]
。因此在这种情况下，该结论成立，因为 $"supp" \( X_A \) = "span"{ \| theta_z chevron.r_A : z ∈ cal(Z) }$ 和 $"supp" \( X_B \) = "span"{ \| xi_z chevron.r_B : z ∈ cal(Z) }$。

现在假设 $X_(A B)$ 不是秩一。它可以分解为如下形式的秩一向量：
#eqn("A.23",[$ X_(A B) = ∑_(x ∈ cal(X)) \| Psi^x chevron.r chevron.l Psi^x \|_(A B) \, $])
，其中对所有 $x ∈ cal(X)$，有 $\| Psi^x chevron.r_(A B) ∈ cal(H)_A ⊗ cal(H)_B$。设 $Psi_(A B)^x = \| Psi^x chevron.r chevron.l Psi^x \|_(A B)$，并令 $Psi_A^x ≡ "Tr"_B { Psi_(A B)^x }$ 和 $Psi_B^x ≡ "Tr"_A { Psi_(A B)^x }$。然后 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"supp" \( X_(A B) \)$], [$= "span"{ \| Psi^x chevron.r_(A B) : x ∈ cal(X) }$], text(size: 9.2pt)[(A.24)],
  [$$], [$subset.eq "span" [⋃_(x ∈ cal(X)) ["supp" \( Psi_A^x \) ⊗ "supp" \( Psi_B^x \)]]$], text(size: 9.2pt)[(A.25)],
  [$$], [$subset.eq "span" [⋃_(x ∈ cal(X)) "supp" \( Psi_A^x \)] ⊗ "span" [⋃_(x ∈ cal(X)) "supp" \( Psi_B^x \)]$], text(size: 9.2pt)[(A.26)],
  [$$], [$= "supp" \( X_A \) ⊗ "supp" \( X_B \) \,$], text(size: 9.2pt)[(A.27)]
)
]
，从而完成证明。 ]



#thmbox("引理", "A.0.5", none)[ 设 $X_(A B) \, Y_(A B) ∈ cal(L) \( cal(H)_A ⊗ cal(H)_B \)$ 为半正定，并假设 $"supp" \( X_(A B) \) subset.eq "supp" \( Y_(A B) \)$。那么 $"supp" \( X_A \) subset.eq "supp" \( Y_A \)$，其中 $X_A ≡ "Tr"_B { X_(A B) }$ 和 $Y_A ≡ "Tr"_B { Y_(A B) }$。 ]



#proofblock[首先假设 $X_(A B)$ 是秩为一的，如前一个引理证明的第一部分所示，并且我们使用那里给出的相同符号。应用相同的引理得到 
#eqn("A.28",[$ "supp" \( X_(A B) \) subset.eq "supp" \( Y_(A B) \) subset.eq "supp" \( Y_A \) ⊗ "supp" \( Y_B \) \, $])
，这反过来又意味着 $"supp" \( X_(A B) \) = "span"{ \| Psi chevron.r_(A B) } subset.eq "supp" \( Y_A \) ⊗ "supp" \( Y_B \)$。这意味着对所有 $z ∈ cal(Z)$，都有 $\| theta_z chevron.r_A ∈ "supp" \( Y_A \)$，从而 $"span"{ \| theta_z chevron.r_A } ∈ "supp" \( Y_A \)$。 因此，在这种情况下我们可以得出结论，因为 $"span"{ \| theta_z chevron.r_A } = "supp" \( X_A \)$。

现在假设 $X_(A B)$ 不是秩一的。那么它可以像前一个引理的证明中所给的那样分解。使用相同的符号，我们有 $"supp" \( Psi_(A B)^x \) subset.eq "supp" \( Y_(A B) \)$ 对所有 $x ∈ cal(X)$ 都成立。由于我们已经证明了对秩一算子该引理成立，我们可以得出 $"supp" \( Psi_A^x \) subset.eq "supp" \( Y_A \)$ 对所有 $x ∈ cal(X)$ 都成立。因此，我们得到 
#eqn("A.29",[$ "supp" \( X_A \) = "span" [⋃_(x ∈ cal(X)) "supp" \( Psi_A^x \)] subset.eq "supp" \( Y_A \) \, $])
，证明结束。 ]

