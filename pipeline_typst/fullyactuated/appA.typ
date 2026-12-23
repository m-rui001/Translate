#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 附录 A 控制器参数化的具体解

已经充分观察到，我们基于 FAS 方法对线性系统以及大多数非线性系统的控制问题，最终都转化为某一特定矩阵对的一个特定特征结构配置 (ESA) 问题。因此，在 FAS 方法中，该问题本质上是初等的。鉴于此，Duan et al. (2024) 已对该问题进行了详细研究。本附录给出了 Duan et al. (2024) 中的一些主要结果，包括以迭代形式给出的基本问题的一般参数化解，该解提供了全部自由度 (DOFs)。还给出了某些常用情形的特殊解。这些解为各类设计问题提供了可直接使用的结果，因而具有基础性重要意义。示例演示了所提出解的使用方法。

== A.1 问题与解

如第 3 章所示 [另见，例如 Duan (2021a, 2021g)]，在完全抵消系统的非线性之后，系统的镇定问题立即转化为某一矩阵对的一个特定 ESA 问题，无论开环系统是否为线性，也无论开环系统的结构多么复杂。此外，已经证明，这一被称为“基本问题”的特定 ESA 问题，在本书以及其余两卷中的许多其他控制问题中也发挥着重要作用，涉及自适应控制 (Duan, 2021d)、鲁棒控制 (Duan, 2021c)、干扰抑制与解耦 (Duan, 2021f)、跟踪控制 (Duan, 2022d)、最优控制 (Duan, 2022e) 等。因此，这一基本问题非常重要，许多现有 ESA 方法均可直接用于该问题 [例如参见 Apkarian et al. (2001)、Patton and Chen (2000)、Andry et al. (1983)、Sobel et al. (1994)]。然而，考虑到该问题特别重要，且它只涉及某一矩阵对而非一般矩阵对的 ESA，我们特意 © The Editor(s) (if applicable) and The Author(s) 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6 405

在本附录中较为详细地给出该问题的一些结果，并针对期望特征结构的不同情形建立完整的参数化解。本附录旨在提供一个数据库，人们可在其中直接找到相匹配的参数化解。

=== A.1.1 基本问题

从第 1 章和第 3 章可以清楚地看出，FAS 方法中的许多控制问题都可以归结为以下问题。

*问题 A.1* 给定整数 $n$ 和 $r$，求一个参数矩阵 $A_(0 tilde.op n - 1)$，使得下列系统渐近稳定：

#eqn("A.1", $ x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = 0 \, $)

其中 $x in bb(R)^r$。

为求解问题 A.1，我们将系统 (A.1) 改写为如下状态空间形式：

#eqn("A.2", $ dot(x)^((0 tilde.op n - 1)) = Phi (A_(0 tilde.op n - 1)) x^((0 tilde.op n - 1)) . $)

因此，我们只需找到适当的增益矩阵 $A_(0 tilde.op n - 1)$，使得 $Phi (A_(0 tilde.op n - 1))$ 为 Hurwitz。注意

#eqn("A.3", $ Phi (A_(0 tilde.op n - 1)) = Phi (0_(0 tilde.op n - 1)) - B_(upright(c)) A_(0 tilde.op n - 1) \, $)

其中

#eq0($ B_(upright(c)) = mat(delim: "[", 0 quad, 0, dots.h.c, I_r)^(upright(T)) \, $)

而一个矩阵是 Hurwitz 的当且仅当它相似于一个同阶的 Hurwitz 矩阵，该问题最终转化为如下问题。

*问题 A* 2（基本问题） 对任意选定的 Hurwitz 矩阵 $F in bb(R)^(n r times n r)$，求所有参数矩阵 $A_(0 tilde.op n - 1)$，使得下列等式成立：

#eqn("A.4", $ Phi (0_(0 tilde.op n - 1)) - B_(upright(c)) A_(0 tilde.op n - 1) = V F V^(- 1) \, $)

其中 $V in bb(R)^(n r times n r)$ 是某个非奇异矩阵。

注意到，至少对于具有一组互异特征值的这类 $F$，上述基本问题总是有解的，因为众所周知 $(Phi (0_(0 tilde.op n - 1)) \, B_(upright(c)))$ 是能控的 [例如见 Duan (2021g)]。

*注 A.1* 事实上，对于离散时间系统情形 [见 Duan (2022f)]，也可以导出类似的基本问题，其中矩阵 $F$ 需要

是 Schur 矩阵而不是 Hurwitz 矩阵。此外，除了连续时间和离散时间系统的基本镇定问题之外，当采用 FAS 方法时，还可以证明其他一些问题也与该基本问题密切相关。这些问题包括但不限于自适应控制 (Duan, 2021d)、鲁棒控制 (Duan, 2021c)、干扰抑制与解耦 (Duan, 2021f)、跟踪控制 (Duan, 2022d) 以及最优控制 (Duan, 2022e)。

*注 A.2* 本节表明，许多控制问题可以归约为这样一个特定的基本问题。在控制系统语境中，常见一个被转换为另一个。然而，上述这种特定转换在两个方面具有特殊性：

#li([1.], [#set par(first-line-indent: 0pt); 可被转换的问题范围惊人地广泛，正如我们已经看到的；以及])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 干扰抑制与解耦 (Duan, 2021f)：转换后得到的最终问题结果不是一类，而是一个单一问题，即特定矩阵对 $(Phi (0_(0 tilde.op n - 1)) \, B_(upright(c)))$ 的特征结构配置（ESA），它仅由两个参数 $n$ 和 $r .$ 确定。])
#v(0.2em)

=== A.1.2 一般参数解

事实上，问题 A.2 的一般解由命题 1.1 给出，为方便起见，下面将其重新表述。

*引理 A.1* 对于给定矩阵 $med F in bb(R)^(n r times n r)$，所有矩阵 $A_(0 tilde.op n - 1)$ 和非奇异矩阵 $V in bb(R)^(n r times n r)$ 满足

#eqn("A.5", $ Phi (A_(0 tilde.op n - 1)) = V F V^(- 1) $)

由下式给出

#eqn("A.6", $ cases(A_(0 tilde.op n - 1) = - Z F^n V^(- 1) (Z \, F), V = V (Z \, F) = mat(delim: "[", Z; Z F; dots.v; Z F^(n - 1))) $)

其中 $Z in bb(R)^(r times n r)$ 是任意参数矩阵，满足

#eqn("A.7", $ det V (Z \, F) eq.not 0 . $)

一般来说，约束 (A.7) 非常宽松。满足该约束的矩阵 $Z in bb(R)^(r times n r)$ 为设计提供了自由度。

本附录的目的是给出该结果的一些进一步的具体形式，这些形式将更直接适用。

出于鲁棒性考虑，我们限制矩阵 $F$ 为非亏损的，因此通常可以将矩阵 $F$ 表示为以下形式：

#eqn("A.8", $ F = upright("diag") (Lambda_1 \, Lambda_2) \, $)

其中

#eqn("A.9", $ Lambda_1 = &  & upright("diag") (s_k \, #h(0em) k = 1 tilde.op m_1) \,\
Lambda_2 = &  & upright("diag") (mat(delim: "[", alpha_i, beta_i; - beta_i, alpha_i) \, #h(0em) i = 1 tilde.op m_2) \, $)

#eqn("A.10", $ Lambda_1 = &  & upright("diag") (s_k \, #h(0em) k = 1 tilde.op m_1) \,\
Lambda_2 = &  & upright("diag") (mat(delim: "[", alpha_i, beta_i; - beta_i, alpha_i) \, #h(0em) i = 1 tilde.op m_2) \, $)

其中 $s_k \, #h(0em) k = 1 tilde.op m_1 $ 和 $alpha_i \, thin beta_i \, #h(0em) i = 1 tilde.op m_2 $ 是三组负标量。最终，矩阵 $F$ 具有 $m_1$ 个实特征值和 $m_2$ 对自共轭特征值。

基于引理 A.1 和上述准备，可以推导出以下结果。

*定理 A.1* 设 $F in bb(R)^(n r times n r)$ 是任意选择的、具有 (A.8) 形式的 Hurwitz 矩阵，且 $m_1 + 2 m_2 = n r$。那么，问题 A.2 的解由下式给出

#eqn("A.11", $ A_(0 tilde.op n - 1) = - mat(delim: "[", Psi^(upright(R)), Psi^(upright(I))) mat(delim: "[", V^(upright(R)), V^(upright(I)))^(- 1) \, $)

以及

#eqn("A.12", $ cases(Psi^(upright(R)) = mat(delim: "[", Psi_1^(upright(R)), dots.h.c, Psi_(m_1)^(upright(R))), Psi_k^(upright(R)) = Z_(1 \, k) s_k^n \, k = 1 tilde.op m_1) $)

#eqn("A.13", $ cases(V^(upright(R)) = mat(delim: "[", V_1^(upright(R)), dots.h.c, V_(m_1)^(upright(R))), V_k^(upright(R)) = mat(delim: "[", Z_(1 \, k); Z_(1 \, k) s_k; dots.v; Z_(1 \, k) s_k^(n - 1)) \, k = 1 tilde.op m_1) $)

#eqn("A.14", $ cases(Psi^(upright(I)) = mat(delim: "[", V_(a_1)^n, V_(b_1)^n, dots.h.c, V_(a_(m_2))^n, V_(b_(m_2))^n), V^(upright(I)) = mat(delim: "[", V_(a_1)^(upright(I)), V_(b_1)^(upright(I)), dots.h.c, V_(a_(m_2))^(upright(I)), V_(b_(m_2))^(upright(I))), mat(delim: "[", V_(a_i)^(upright(I)), V_(b_i)^(upright(I))) = mat(delim: "[", V_(a_i)^0, V_(b_i)^0; V_(a_i)^1, V_(b_i)^1; dots.v, dots.v; V_(a_i)^(n - 1), V_(b_i)^(n - 1)) \, i = 1 tilde.op m_2) $)

其中 $V_(a_i)^j \, thin V_(b_i)^j \, thin i = 1 tilde.op m_2 \, thin j = 0 tilde.op n $ 由迭代确定

#eqn("A.15", $ cases(V_(a_i)^(j + 1) = alpha_i V_(a_i)^j - beta_i V_(b_i)^j, V_(b_i)^(j + 1) = beta_i V_(a_i)^j + alpha_i V_(b_i)^j \, i = 1 tilde.op m_2 \, #h(0em) j = 0 tilde.op n - 1) $)

以及初始值

#eqn("A.16", $ V_(a_i)^0 = Z_(2 \, i)^a \, #h(0em) V_(b_i)^0 = Z_(2 \, i)^b \, #h(0em) i = 1 tilde.op m_2 \, $)

其中 $Z_(1 \, k) \,$$Z_(2 \, i)^a \,$$Z_(2 \, i)^b in bb(R)^r \, #h(0em) k = 1 tilde.op m_1 \, #h(0em) i = 1 tilde.op m_2 $ 是使矩阵 $V$ 非奇异的任意参数向量。

*证明* 由引理 A.1 可知，问题 A.2 的解由 (A.11) 给出，其中

#eqn("A.17", $ mat(delim: "[", Psi^(upright(R)), Psi^(upright(I))) = Z F^n \, $)

以及

#eqn("A.18", $ mat(delim: "[", V^(upright(R)), V^(upright(I))) = mat(delim: "[", Z; Z F; dots.v; Z F^(n - 1)) . $)

定义

#eqn("A.19", $ Lambda_(2 \, i) = mat(delim: "[", alpha_i, beta_i; - beta_i, alpha_i) \, #h(0em) i = 1 tilde.op m_2 \, $)

那么矩阵 $F$ 可由下式给出

#eqn("A.20", $ F = upright("diag") (Lambda_1 \, Lambda_(2 \, i) \, thin i = 1 tilde.op m_2) . $)

根据上述矩阵 $F$ 的结构，我们将参数矩阵 $Z$ 表示为如下形式：

#eqn("A.21", $ cases(Z = mat(delim: "[", Z_1, Z_2), Z_1 = mat(delim: "[", Z_(1 \, 1), dots.h.c, Z_(1 \, m_1)), Z_2 = mat(delim: "[", Z_(2 \, 1)^a, Z_(2 \, 1)^b, dots.h.c, Z_(2 \, m_2)^a, Z_(2 \, m_2)^b)) $)

其中 $Z_(1 \, k) \, Z_(2 \, i)^a \, Z_(2 \, i)^b in bb(R)^r \, #h(0em) k = 1 tilde.op m_1 \, #h(0em) i = 1 tilde.op m_2$。于是，由 (A.18) 可知，矩阵 $V^(upright(R))$ 和 $V^(upright(I))$ 可由下式得到

#eqn("A.22", $ V^(upright(R)) = &  & mat(delim: "[", V_1^0, dots.h.c, V_(m_1)^0; V_1^1, dots.h.c, V_(m_1)^1; dots.v, dots.v, dots.v; V_1^(n - 1), dots.h.c, V_(m_1)^(n - 1)) \,\
V^(upright(I)) = &  & mat(delim: "[", V_(a_1)^0, V_(b_1)^0, dots.h.c, V_(a_(m_2))^0, V_(b_(m_2))^0; V_(a_1)^1, V_(b_1)^1, dots.h.c, V_(a_(m_2))^1, V_(b_(m_2))^1; dots.v, dots.v, dots.v, dots.v, dots.v; V_(a_1)^(n - 1), V_(b_1)^(n - 1), dots.h.c, V_(a_(m_2))^(n - 1), V_(b_(m_2))^(n - 1)) \, $)

#eqn("A.23", $ V^(upright(R)) = &  & mat(delim: "[", V_1^0, dots.h.c, V_(m_1)^0; V_1^1, dots.h.c, V_(m_1)^1; dots.v, dots.v, dots.v; V_1^(n - 1), dots.h.c, V_(m_1)^(n - 1)) \,\
V^(upright(I)) = &  & mat(delim: "[", V_(a_1)^0, V_(b_1)^0, dots.h.c, V_(a_(m_2))^0, V_(b_(m_2))^0; V_(a_1)^1, V_(b_1)^1, dots.h.c, V_(a_(m_2))^1, V_(b_(m_2))^1; dots.v, dots.v, dots.v, dots.v, dots.v; V_(a_1)^(n - 1), V_(b_1)^(n - 1), dots.h.c, V_(a_(m_2))^(n - 1), V_(b_(m_2))^(n - 1)) \, $)

其中

#eq0($ V_k^j = Z_(1 \, k) s_k^j \, k = 1 tilde.op m_1 \, #h(0em) j = 0 tilde.op n - 1 \, $)

#eq0($ mat(delim: "[", V_(a_i)^0, V_(b_i)^0) = &  & mat(delim: "[", Z_(2 \, i)^a, Z_(2 \, i)^b) \,\
mat(delim: "[", V_(a_i)^1, V_(b_i)^1) = &  & mat(delim: "[", V_(a_i)^0, V_(b_i)^0) Lambda_(2 \, i)\
= &  & mat(delim: "[", V_(a_i)^0, V_(b_i)^0) mat(delim: "[", alpha_i, beta_i; - beta_i, alpha_i)\
= &  & mat(delim: "[", alpha_i V_(a_i)^0 - beta_i V_(b_i)^0 #h(0em), beta_i V_(a_i)^0 + alpha_i V_(b_i)^0) \,\
dots.v &  & \
mat(delim: "[", V_(a_i)^(j + 1), V_(b_i)^(j + 1)) = &  & mat(delim: "[", V_(a_i)^j, V_(b_i)^j) Lambda_(2 \, i)\
= &  & mat(delim: "[", V_(a_i)^j, V_(b_i)^j) mat(delim: "[", alpha_i, beta_i; - beta_i, alpha_i)\
= &  & mat(delim: "[", alpha_i V_(a_i)^j - beta_i V_(b_i)^j #h(0em), beta_i V_(a_i)^j + alpha_i V_(b_i)^j) \,\
 &  & i = 1 tilde.op m_2 \, #h(0em) j = 0 tilde.op n - 1 . $)

然后，利用 (A.17)，矩阵 $Psi^(upright(R))$ 和 $Psi^(upright(I))$ 分别由 (A.12) 和

#eqn("A.24", $ Psi^(upright(I)) = &  & (Z_2 Lambda_2^(n - 1)) Lambda_2\
= &  & mat(delim: "[", V_(a_1)^(n - 1), V_(b_1)^(n - 1), dots.h.c, V_(a_(m_2))^(n - 1), V_(b_(m_2))^(n - 1)) Lambda_2\
= &  & \[mat(delim: "[", V_(a_1)^(n - 1), V_(b_1)^(n - 1)) mat(delim: "[", alpha_1, beta_1; - beta_1, alpha_1) & dots.h.c\
 &  & #h(2em) #h(2em) #h(2em) #h(2em) mat(delim: "[", V_(a_(m_2))^(n - 1), V_(b_(m_2))^(n - 1)) mat(delim: "[", alpha_(m_2), beta_(m_2); - beta_(m_2), alpha_(m_2))\]\
= &  & mat(delim: "[", V_(a_1)^n, V_(b_1)^n, dots.h.c, V_(a_(m_2))^n, V_(b_(m_2))^n) . $)

证明完成 $square.filled.medium$

== A.2 特殊情况：多输入系统

本节给出一些常用多输入特殊情况的解。我们从二维输入情形开始。

=== A.2.1 二维输入情形

在二维输入情形下，$r = 2$，我们首先考虑二阶系统情形，$n = 2$。

==== 二阶系统情形

对于这一特殊情形，$n = 2$，系统 (A.1) 为

#eqn("A.25", $ dot.double(x) + A_1 dot(x) + A_0 x = 0 \, $)

其中 $x in bb(R)^2$ 且 $A_0 \, A_1 in bb(R)^(2 times 2)$。矩阵 $F$ 有三种选择：

#eqn("A.26", $ F_1 = &  & upright("diag") (s_k \, k = 1 tilde.op 4) \,\
F_2 = &  & upright("diag") (s_1 \, s_2 \, mat(delim: "[", alpha_1, beta_1; - beta_1, alpha_1)) \,\
F_3 = &  & upright("diag") (mat(delim: "[", alpha_1, beta_1; - beta_1, alpha_1) \, mat(delim: "[", alpha_2, beta_2; - beta_2, alpha_2)) \, $)

#eqn("A.27", $ F_1 = &  & upright("diag") (s_k \, k = 1 tilde.op 4) \,\
F_2 = &  & upright("diag") (s_1 \, s_2 \, mat(delim: "[", alpha_1, beta_1; - beta_1, alpha_1)) \,\
F_3 = &  & upright("diag") (mat(delim: "[", alpha_1, beta_1; - beta_1, alpha_1) \, mat(delim: "[", alpha_2, beta_2; - beta_2, alpha_2)) \, $)

#eqn("A.28", $ F_1 = &  & upright("diag") (s_k \, k = 1 tilde.op 4) \,\
F_2 = &  & upright("diag") (s_1 \, s_2 \, mat(delim: "[", alpha_1, beta_1; - beta_1, alpha_1)) \,\
F_3 = &  & upright("diag") (mat(delim: "[", alpha_1, beta_1; - beta_1, alpha_1) \, mat(delim: "[", alpha_2, beta_2; - beta_2, alpha_2)) \, $)

其中 $s_k \, alpha_i \, beta_i \, #h(0em) k = 1 \, 2 \, 3 \, 4 \, #h(0em) i = 1 \, 2 $ 是一组负标量。基于定理 A.1，相应结果可立即推导如下。

*推论 A.1* 令 $n = r = 2$。则问题 A.2 的解由 (A.11) 给出，其中矩阵 $V$ 和 $Psi$ 为：

(1) 在 $F = F_1$ 的情形下，

#eqn("A.29", $ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), Z_(1 \, 3) s_3^2 #h(0em), Z_(1 \, 4) s_4^2) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), Z_(1 \, 3) #h(0em), Z_(1 \, 4); Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), Z_(1 \, 3) s_3 #h(0em), Z_(1 \, 4) s_4) \; $)

#eqn("A.30", $ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), Z_(1 \, 3) s_3^2 #h(0em), Z_(1 \, 4) s_4^2) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), Z_(1 \, 3) #h(0em), Z_(1 \, 4); Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), Z_(1 \, 3) s_3 #h(0em), Z_(1 \, 4) s_4) \; $)

(2) 在 $F = F_2$ 的情形下，

#eqn("A.31", $ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), alpha_1 V_a^1 - beta_1 V_b^1 #h(0em), beta_1 V_a^1 + alpha_1 V_b^1) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), Z_2^a #h(0em), Z_2^b; Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), V_a^1 #h(0em), V_b^1) \, $)

#eqn("A.32", $ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), alpha_1 V_a^1 - beta_1 V_b^1 #h(0em), beta_1 V_a^1 + alpha_1 V_b^1) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), Z_2^a #h(0em), Z_2^b; Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), V_a^1 #h(0em), V_b^1) \, $)

其中

#eqn("A.33", $ V_a^1 = alpha_1 Z_2^a - beta_1 Z_2^b \, #h(0em) V_b^1 = beta_1 Z_2^a + alpha_1 Z_2^b \; $)

(3) 在 $F = F_3$ 的情形下，

#eqn("A.34", $ Psi = &  & mat(delim: "[", V_(a_1)^2, V_(b_1)^2, V_(a_2)^2, V_(b_2)^2) \,\
V = &  & mat(delim: "[", V_(a_1)^0, V_(b_1)^0, V_(a_2)^0, V_(b_2)^0; V_(a_1)^1, V_(b_1)^1, V_(a_2)^1, V_(b_2)^1) \, $)

#eqn("A.35", $ Psi = &  & mat(delim: "[", V_(a_1)^2, V_(b_1)^2, V_(a_2)^2, V_(b_2)^2) \,\
V = &  & mat(delim: "[", V_(a_1)^0, V_(b_1)^0, V_(a_2)^0, V_(b_2)^0; V_(a_1)^1, V_(b_1)^1, V_(a_2)^1, V_(b_2)^1) \, $)

其中

#eq0( $ cases(V_(a_i)^0 = Z_(2 \, i)^a \, #h(0em) V_(b_i)^0 = Z_(2 \, i)^b, V_(a_i)^(j + 1) = alpha_i V_(a_i)^j - beta_i V_(b_i)^j, V_(b_i)^(j + 1) = beta_i V_(a_i)^j + alpha_i V_(b_i)^j \, i = 1 \, 2 \, #h(0em) j = 0 \, 1) $)

其中在上述三种情形中，所涉及的 $Z_(1 \, i) \,$$i = 1 tilde.op 4 \,$$Z_2^a \, Z_2^b$，以及 $Z_(2 \, i)^a$ 和 $Z_(2 \, i)^b \,$$i = 1 \, 2 $ 是使相应矩阵 $V$ 非奇异的任意参数向量。

==== 三阶系统的情形

在 $n = 3$ 的情形下，系统 (A.1) 为

#eqn("A.36", $ accent(x, ⃛) + A_2 dot.double(x) + A_1 dot(x) + A_0 x = 0 \, $)

其中 $x in bb(R)^2$ 且 $A_i in bb(R)^(2 times 2) \, #h(0em) i = 0 \, 1 \, 2$。在这种情况下，关系式 $m_1 + 2 m_2 = 6$ 成立。因此，在 (A.8) 中给出的矩阵 $F$ 有四种可能形式，分别对应于 $(m_1 \, m_2) = (6 \, 0)$、$(m_1 \, m_2) = (4 \, 1)$、$(m_1 \, m_2) = (2 \, 2)$ 和 $(m_1 \, m_2) = (0 \, 3)$。

仅作为演示，基于定理 A.1 给出 $(m_1 \, m_2) = (6 \, 0)$ 和 $(m_1 \, m_2) = (4 \, 1)$ 两种情形的解。另外两种情形的结果也可类似推导。

*推论 A.2* 设 $n = 3 \, r = 2$。则问题 A.2 的解由 (A.11) 给出，其中矩阵 $V$ 和 $Psi$ 为：

(1) 在 $(m_1 \, m_2) = (6 \, 0)$ 的情形下，

#eqn("A.37", $ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^3 #h(0em), Z_(1 \, 2) s_2^3 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6^3) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), dots.h.c #h(0em), Z_(1 \, 6); Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6; Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6^2) \; $)

#eqn("A.38", $ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^3 #h(0em), Z_(1 \, 2) s_2^3 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6^3) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), dots.h.c #h(0em), Z_(1 \, 6); Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6; Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6^2) \; $)

(2) 在 $(m_1 \, m_2) = (4 \, 1)$ 的情况下，

#eq0($ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^3 #h(0em), Z_(1 \, 2) s_2^3 #h(0em), Z_(1 \, 3) s_3^3 #h(0em), Z_(1 \, 4) s_4^3 #h(0em), V_a^3 #h(0em), V_b^3) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), Z_(1 \, 3) #h(0em), Z_(1 \, 4) #h(0em), V_a^0 #h(0em), V_b^0; Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), Z_(1 \, 3) s_3 #h(0em), Z_(1 \, 4) s_4 #h(0em), V_a^1 #h(0em), V_b^1; Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), Z_(1 \, 3) s_3^2 #h(0em), Z_(1 \, 4) s_4^2 #h(0em), V_a^2 #h(0em), V_b^2) \, $)

其中

#eqn("A.39", $ cases(V_a^0 = Z_2^a \, #h(0em) V_b^0 = Z_2^b, V_a^(j + 1) = alpha_1 V_a^j - beta_1 V_b^j, V_b^(j + 1) = beta_1 V_a^j + alpha_1 V_b^j \, med j = 0 \, 1 \, 2) $)

其中在上述两种情况下，所涉及的 $Z_(1 \, k) \,$$k = 1 tilde.op 6 $ 和 $Z_2^a \,$$Z_2^b$ 是任意参数向量，它们使相应的矩阵 $V$ 非奇异。

=== A.2.2 三维输入的情况

在本小节中，仅考虑 $n = 2 \,$$r = 3$ 的情况，其中系统 (A.1) 仍由 (A.25) 给出，但 $x in bb(R)^3$ 且 $A_0 \,$$A_1 in bb(R)^(3 times 3)$。同样，关系式 $m_1 + 2 m_2 = 6$ 仍然成立，因此 (A.8) 中给出的矩阵 $F$ 有四种可能的形式，分别对应于 $(m_1 \, m_2) = (6 \, 0)$、$(m_1 \, m_2) = (4 \, 1)$、$(m_1 \, m_2) = (2 \, 2)$ 和 $(m_1 \, m_2) = (0 \, 3)$。

这里我们仅利用定理 A.1 给出 $(m_1 \, m_2) = (6 \, 0)$、$(m_1 \, m_2) = (4 \, 1)$ 和 $(m_1 \, m_2) = (2 \, 2)$ 情况的解。

*推论 A.3* 设 $n = 2 \,$$r = 3$。则问题 A.2 的解由 (A.11) 给出，其中矩阵 $V$ 和 $Psi$ 为：

(1) 在 $(m_1 \, m_2) = (6 \, 0)$ 的情况下，

#eqn("A.40", $ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6^2) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), dots.h.c #h(0em), Z_(1 \, 6); Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6) \; $)

#eqn("A.41", $ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6^2) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), dots.h.c #h(0em), Z_(1 \, 6); Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), dots.h.c #h(0em), Z_(1 \, 6) s_6) \; $)

(2) 在 $(m_1 \, m_2) = (4 \, 1)$ 的情况下，

#eq0($ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), Z_(1 \, 3) s_3^2 #h(0em), Z_(1 \, 4) s_4^2 #h(0em), V_a^2 #h(0em), V_b^2) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), Z_(1 \, 3) #h(0em), Z_(1 \, 4) #h(0em), V_a^0 #h(0em), V_b^0; Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), Z_(1 \, 3) s_3 #h(0em), Z_(1 \, 4) s_4 #h(0em), V_a^1 #h(0em), V_b^1) \, $)

其中

#eqn("A.42", $ cases(V_a^0 = Z_2^a \, #h(0em) V_b^0 = Z_2^b, V_a^(j + 1) = alpha_1 V_a^j - beta_1 V_b^j, V_b^(j + 1) = beta_1 V_a^j + alpha_1 V_b^j \, med j = 0 \, 1 \;) $)

(3) 在 $(m_1 \, m_2) = (2 \, 2)$ 的情况下，

#eq0($ Psi = &  & mat(delim: "[", Z_(1 \, 1) s_1^2 #h(0em), Z_(1 \, 2) s_2^2 #h(0em), V_(a_1)^2 #h(0em), V_(b_1)^2 #h(0em), V_(a_2)^2 #h(0em), V_(b_2)^2) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), V_(a_1)^0 #h(0em), V_(b_1)^0 #h(0em), V_(a_2)^0 #h(0em), V_(b_2)^0; Z_(1 \, 1) s_1 #h(0em), Z_(1 \, 2) s_2 #h(0em), V_(a_1)^1 #h(0em), V_(b_1)^1 #h(0em), V_(a_2)^1 #h(0em), V_(b_2)^1) \, $)

其中

#eqn("A.43", $ cases(V_(a_i)^0 = Z_(2 \, i)^a \, #h(0em) V_(b_i)^0 = Z_(2 \, i)^b, V_(a_i)^(j + 1) = alpha_i V_(a_i)^j - beta_i V_(b_i)^j, V_(b_i)^(j + 1) = beta_i V_(a_i)^j + alpha_i V_(b_i)^j \, med i = 1 \, 2 \, #h(0em) j = 0 \, 1) $)

其中在上述三种情况下，所涉及的 $Z_(1 \, k) \,$$k = 1 tilde.op 6 $ 和 $Z_(2 \, i)^a \,$$Z_(2 \, i)^b \,$$i = 1 \, 2 $ 是任意参数向量，它们使相应的矩阵 $V$ 非奇异。

== A.3 特殊情况：单输入系统

现在，本节我们考虑单输入系统的情况。

已知，在闭环极点互异性要求下，单输入系统的特征值配置解是唯一的，与参数矩阵 $Z$ 无关。因此，本节假设矩阵 $F$ 具有互异特征值，同时，我们可以将参数矩阵 $Z$ 设为适当的固定矩阵。此外，问题 A.2 的解转化为参数向量 $a_(0 tilde.op n - 1)$，其中 $a_i \, #h(0em) i = 0 tilde.op n - 1 $ 为标量。

根据定理 A.1，可得以下结果。

*定理 A.2* 设 $r = 1$，且 $F in bb(R)^(n times n)$ 为按 (A.8) 形式任意选取的具有互异特征值的 Hurwitz 矩阵。则问题 A.2 的解由下式给出

#eqn("A.44", $ a_(0 tilde.op n - 1) = - mat(delim: "[", Psi_(upright(R)), Psi_(upright(I))) mat(delim: "[", V_(upright(R)), V_(upright(I)))^(- 1) \, $)

其中

#eqn("A.45", $ Psi_(upright(R)) = &  & mat(delim: "[", s_1^n, dots.h.c, s_(m_1)^n) \,\
Psi_(upright(I)) = &  & mat(delim: "[", v_(a_1)^n, v_(b_1)^n, dots.h.c, v_(a_(m_2))^n, v_(b_(m_2))^n) \,\
V_(upright(R)) = &  & mat(delim: "[", 1, dots.h.c, 1; s_1, dots.h.c, s_(m_1); dots.v, dots.v, dots.v; s_1^(n - 1), dots.h.c, s_(m_1)^(n - 1)) \,\
V_(upright(I)) = &  & mat(delim: "[", v_(a_1)^0, v_(b_1)^0, dots.h.c, v_(a_(m_2))^0, v_(b_(m_2))^0; v_(a_1)^1, v_(b_1)^1, dots.h.c, v_(a_(m_2))^1, v_(b_(m_2))^1; dots.v, dots.v, dots.v, dots.v, dots.v; v_(a_1)^(n - 1), v_(b_1)^(n - 1), dots.h.c, v_(a_(m_2))^(n - 1), v_(b_(m_2))^(n - 1)) \, $)

#eqn("A.46", $ Psi_(upright(R)) = &  & mat(delim: "[", s_1^n, dots.h.c, s_(m_1)^n) \,\
Psi_(upright(I)) = &  & mat(delim: "[", v_(a_1)^n, v_(b_1)^n, dots.h.c, v_(a_(m_2))^n, v_(b_(m_2))^n) \,\
V_(upright(R)) = &  & mat(delim: "[", 1, dots.h.c, 1; s_1, dots.h.c, s_(m_1); dots.v, dots.v, dots.v; s_1^(n - 1), dots.h.c, s_(m_1)^(n - 1)) \,\
V_(upright(I)) = &  & mat(delim: "[", v_(a_1)^0, v_(b_1)^0, dots.h.c, v_(a_(m_2))^0, v_(b_(m_2))^0; v_(a_1)^1, v_(b_1)^1, dots.h.c, v_(a_(m_2))^1, v_(b_(m_2))^1; dots.v, dots.v, dots.v, dots.v, dots.v; v_(a_1)^(n - 1), v_(b_1)^(n - 1), dots.h.c, v_(a_(m_2))^(n - 1), v_(b_(m_2))^(n - 1)) \, $)

#eqn("A.47", $ Psi_(upright(R)) = &  & mat(delim: "[", s_1^n, dots.h.c, s_(m_1)^n) \,\
Psi_(upright(I)) = &  & mat(delim: "[", v_(a_1)^n, v_(b_1)^n, dots.h.c, v_(a_(m_2))^n, v_(b_(m_2))^n) \,\
V_(upright(R)) = &  & mat(delim: "[", 1, dots.h.c, 1; s_1, dots.h.c, s_(m_1); dots.v, dots.v, dots.v; s_1^(n - 1), dots.h.c, s_(m_1)^(n - 1)) \,\
V_(upright(I)) = &  & mat(delim: "[", v_(a_1)^0, v_(b_1)^0, dots.h.c, v_(a_(m_2))^0, v_(b_(m_2))^0; v_(a_1)^1, v_(b_1)^1, dots.h.c, v_(a_(m_2))^1, v_(b_(m_2))^1; dots.v, dots.v, dots.v, dots.v, dots.v; v_(a_1)^(n - 1), v_(b_1)^(n - 1), dots.h.c, v_(a_(m_2))^(n - 1), v_(b_(m_2))^(n - 1)) \, $)

#eqn("A.48", $ Psi_(upright(R)) = &  & mat(delim: "[", s_1^n, dots.h.c, s_(m_1)^n) \,\
Psi_(upright(I)) = &  & mat(delim: "[", v_(a_1)^n, v_(b_1)^n, dots.h.c, v_(a_(m_2))^n, v_(b_(m_2))^n) \,\
V_(upright(R)) = &  & mat(delim: "[", 1, dots.h.c, 1; s_1, dots.h.c, s_(m_1); dots.v, dots.v, dots.v; s_1^(n - 1), dots.h.c, s_(m_1)^(n - 1)) \,\
V_(upright(I)) = &  & mat(delim: "[", v_(a_1)^0, v_(b_1)^0, dots.h.c, v_(a_(m_2))^0, v_(b_(m_2))^0; v_(a_1)^1, v_(b_1)^1, dots.h.c, v_(a_(m_2))^1, v_(b_(m_2))^1; dots.v, dots.v, dots.v, dots.v, dots.v; v_(a_1)^(n - 1), v_(b_1)^(n - 1), dots.h.c, v_(a_(m_2))^(n - 1), v_(b_(m_2))^(n - 1)) \, $)

其中 $v_(a_i)^k$ 和 $v_(b_i)^k \, #h(0em) i = 1 tilde.op m_2 \, #h(0em) k = 0 tilde.op n $ 如下给出：

#eqn("A.49", $ mat(delim: "[", v_(a_i)^0, v_(b_i)^0) = &  & mat(delim: "[", 1 #h(0em), 1) \,\
mat(delim: "[", v_(a_i)^1, v_(b_i)^1) = &  & mat(delim: "[", alpha_i v_(a_i)^0 - beta_i v_(b_i)^0 #h(0em), beta_i v_(a_i)^0 + alpha_i v_(b_i)^0) \,\
 & dots.v & \
mat(delim: "[", v_(a_i)^n, v_(b_i)^n) = &  & mat(delim: "[", alpha_i v_(a_i)^(n - 1) - beta_i v_(b_i)^(n - 1) #h(0em), beta_i v_(a_i)^(n - 1) + alpha_i v_(b_i)^(n - 1)) \,\
 &  & i = 1 tilde.op m_2 . $)

*证明* 只需选择

#eq0($ Z_(1 \, k) = &  & 1 \, #h(0em) k = 1 tilde.op m_1 \,\
Z_(2 \, i)^a = &  & Z_(2 \, i)^b = 1 \, #h(0em) i = 1 tilde.op m_2 \, $)

在定理 A.1 中，立即得到方程 (A.45)–(A.49)。此外，还可以容易地证明，在这种情况下矩阵 $V$ 是非奇异的 $square.filled.medium$

根据自共轭极点的数量，下面考虑三种具体情况，即 (A.8) 中的 $m_2 = 0 \, 1 \, 2$。基于定理 A.2，可立即推导出以下推论。

*推论 A.4* 设 $r = 1$，且 $F in bb(R)^(n times n)$ 为按 (A.8) 形式任意选取且具有互异特征值的 Hurwitz 矩阵。则问题 A.2 的解由 ( A.44) 给出，其中矩阵 $V$ 和 $Psi$ 为：

(1) 在 $m_2 = 0$ 的情况下，

#eqn("A.50", $ Psi = &  & mat(delim: "[", s_1^(m_1), s_2^(m_1), dots.h.c, s_(m_1)^(m_1)) \,\
V = &  & mat(delim: "[", 1, 1, dots.h.c, 1; s_1, s_2, dots.h.c, s_(m_1); dots.v, dots.v, dots.v, dots.v; s_1^(m_1 - 1), s_2^(m_1 - 1), dots.h.c, s_(m_1)^(m_1 - 1)) \; $)

#eqn("A.51", $ Psi = &  & mat(delim: "[", s_1^(m_1), s_2^(m_1), dots.h.c, s_(m_1)^(m_1)) \,\
V = &  & mat(delim: "[", 1, 1, dots.h.c, 1; s_1, s_2, dots.h.c, s_(m_1); dots.v, dots.v, dots.v, dots.v; s_1^(m_1 - 1), s_2^(m_1 - 1), dots.h.c, s_(m_1)^(m_1 - 1)) \; $)

(2) 在 $m_2 = 1$ 的情况下，

#eqn("A.52", $ Psi = &  & mat(delim: "[", s_1^(m_1 + 2), dots.h.c, s_(m_1)^(m_1 + 2) #h(0em), v_a^(m_1 + 2) #h(0em), v_b^(m_1 + 2)) \,\
V = &  & mat(delim: "[", 1, dots.h.c, 1 #h(0em), v_a^0 #h(0em), v_b^0; s_1, dots.h.c, s_(m_1) #h(0em), v_a^1 #h(0em), v_b^1; dots.v, dots.v, dots.v, dots.v, dots.v; s_1^(m_1 + 1), dots.h.c, s_(m_1)^(m_1 + 1) #h(0em), v_a^(m_1 + 1) #h(0em), v_b^(m_1 + 1)) \, $)

#eqn("A.53", $ Psi = &  & mat(delim: "[", s_1^(m_1 + 2), dots.h.c, s_(m_1)^(m_1 + 2) #h(0em), v_a^(m_1 + 2) #h(0em), v_b^(m_1 + 2)) \,\
V = &  & mat(delim: "[", 1, dots.h.c, 1 #h(0em), v_a^0 #h(0em), v_b^0; s_1, dots.h.c, s_(m_1) #h(0em), v_a^1 #h(0em), v_b^1; dots.v, dots.v, dots.v, dots.v, dots.v; s_1^(m_1 + 1), dots.h.c, s_(m_1)^(m_1 + 1) #h(0em), v_a^(m_1 + 1) #h(0em), v_b^(m_1 + 1)) \, $)

其中

#eq0( $ cases(v_a^0 = v_b^0 = 1, v_a^(i + 1) = alpha_1 v_a^i - beta_1 v_b^i, v_b^(i + 1) = beta_1 v_a^i + alpha_1 v_b^i \, med i = 0 tilde.op m_1 + 1 \;) $)

(3) 在 $m_2 = 2$ 的情况下，

#eqn("A.54", $ cases(Psi = mat(delim: "[", Psi^(upright(R)), Psi^(upright(I))), Psi^(upright(R)) = mat(delim: "[", s_1^(m_1 + 4), dots.h.c, s_(m_1)^(m_1 + 4)), Psi^(upright(I)) = mat(delim: "[", v_(a_1)^(m_1 + 4) #h(0em), v_(b_1)^(m_1 + 4) #h(0em), v_(a_2)^(m_1 + 4) #h(0em), v_(b_2)^(m_1 + 4))) $)

和

#eqn("A.55", $ cases(V = mat(delim: "[", V^(upright(R)), V^(upright(I))), V^(upright(R)) = mat(delim: "[", 1, dots.h.c, 1; s_1, dots.h.c, s_(m_1); dots.v, dots.v, dots.v; s_1^(m_1 + 3), dots.h.c, s_(m_1)^(m_1 + 3)), V^(upright(I)) = mat(delim: "[", v_(a_1)^0, v_(b_1)^0, v_(a_2)^0, v_(b_2)^0; v_(a_1)^1, v_(b_1)^1, v_(a_2)^1, v_(b_2)^1; dots.v, dots.v, dots.v, dots.v; v_(a_1)^(m_1 + 3), v_(b_1)^(m_1 + 3), v_(a_2)^(m_1 + 3), v_(b_2)^(m_1 + 3))) $)

其中

#eq0( $ cases(v_(a_i)^0 = v_(b_i)^0 = 1, v_(a_i)^(j + 1) = alpha_i v_(a_i)^j - beta_i v_(b_i)^j, v_(b_i)^(j + 1) = beta_i v_(a_i)^j + alpha_i v_(b_i)^j \, i = 1 \, 2 \, #h(0em) j = 0 tilde.op m_1 + 3 .) $)

== A.4 示例

*例 A.1* 考虑 $r = n = 2 .$ 的情形。问题是求矩阵 $A_(0 tilde.op 1)$，使形如 (A.25) 的系统具有以下极点

#eqn("A.56", $ - 1 \, - 2 \, - 3 plus.minus upright(i) . $)

由于要求 (A.56)，我们显然有 $s_1 = - 1 \,$$s_2 = - 2 \,$$alpha_1 = - 3 \,$$beta_1 = - 1$，且矩阵 $F$ 由下式给出

#eqn("A.57", $ F = upright("diag") (- 1 \, - 2 \, mat(delim: "[", - 3, - 1; 1, - 3)) . $)

#eq0($ Psi = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), 4 Z_(1 \, 2) #h(0em), 8 Z_2^a - 6 Z_2^b #h(0em), 6 Z_2^a + 8 Z_2^b) \,\
V = &  & mat(delim: "[", Z_(1 \, 1) #h(0em), Z_(1 \, 2) #h(0em), Z_2^a #h(0em), Z_2^b; - Z_(1 \, 1) #h(0em), - 2 Z_(1 \, 2) #h(0em), - 3 Z_2^a + Z_2^b #h(0em), - Z_2^a - 3 Z_2^b) . $)

当选择以下参数

#eqn("A.58", $ Z_(1 \, 1) = &  & mat(delim: "[", 1; 0) \, Z_(1 \, 2) = mat(delim: "[", 0; 1) \,\
Z_2^a = &  & mat(delim: "[", 1; 0) \, Z_2^b = mat(delim: "[", 0; 1) \, $)

#eqn("A.59", $ Z_(1 \, 1) = &  & mat(delim: "[", 1; 0) \, Z_(1 \, 2) = mat(delim: "[", 0; 1) \,\
Z_2^a = &  & mat(delim: "[", 1; 0) \, Z_2^b = mat(delim: "[", 0; 1) \, $)

时，容易验证 $det V = 3 eq.not 0$，从而由 (A.11) 得到参数矩阵为

#eqn("A.60", $ A_(0 tilde.op 1) = 1 / 3 mat(delim: "[", 10 #h(0em), 10 #h(0em), 13 #h(0em), 5; - 2 #h(0em), 16 #h(0em), - 2 #h(0em), 14) \, $)

。$quad triangle.filled.small.l$

*例 A.2* 在 Duan (2021b) 中，一个带弹性关节的机器人系统被转化为以下五阶全驱准线性系统：

#eqn("A.61", $ J_2 J_1 q_1^((5)) + sum_(i = 0)^4 l_i (q_1^((1 tilde.op 4))) q_1^((i)) - k phi (tau) = k u \, $)

其中 $q_1$ 是一个关节的角度，$J_1$ 和 $J_2$ 是关节的转动惯量，$k$ 是弹簧刚度，$tau$ 是电机的输出转矩，$u$ 是电机的电压输入，$phi (tau)$ 是分段连续函数，而 $l_i (q_1^((1 tilde.op 4))) \, #h(0em) i = 0 tilde.op 4 $ 是 Duan (2021b) 中给出的连续函数。

于是该系统的控制问题转化为寻找向量 $a_(0 tilde.op 4)$ 使以下系统

#eqn("A.62", $ q_1^((5)) + a_(0 tilde.op 4) q_1^((0 tilde.op 4)) = 0 $)

稳定。特别地，期望的闭环极点选为

#eqn("A.63", $ - 1 \, - 2 plus.minus upright(i) \, - 3 plus.minus upright(i) . $)

这给出 $s_1 = - 1 \,$$alpha_1 = - 2 \,$$beta_1 = - 1 \,$$alpha_2 = - 3 \,$$beta_2 = - 1$，且相应的矩阵 $F$ 由下式给出

#eqn("A.64", $ F = upright("diag") (- 1 \, mat(delim: "[", - 2, - 1; 1, - 2) \, mat(delim: "[", - 3, - 1; 1, - 3)) . $)

根据推论 A.4，我们可以得到

#eqn("A.65", $ Psi = &  & mat(delim: "[", - 1 #h(0em), 79 #h(0em), - 3 #h(0em), 328 #h(0em), - 304) \,\
V = &  & mat(delim: "[", 1, 1, 1, 1, 1; - 1, - 1, - 3, - 2, - 4; 1, - 1, 7, 2, 14; - 1, 9, - 13, 8, - 44; 1, - 31, 17, - 68, 124) \, $)

#eqn("A.66", $ Psi = &  & mat(delim: "[", - 1 #h(0em), 79 #h(0em), - 3 #h(0em), 328 #h(0em), - 304) \,\
V = &  & mat(delim: "[", 1, 1, 1, 1, 1; - 1, - 1, - 3, - 2, - 4; 1, - 1, 7, 2, 14; - 1, 9, - 13, 8, - 44; 1, - 31, 17, - 68, 124) \, $)

并且可以验证 $det V = 200 eq.not 0 .$ 因此由 (A.44) 计算得到参数向量为

#eqn("A.67", $ a_(0 tilde.op 4) = &  & - Psi V^(- 1)\
= &  & mat(delim: "[", 50 #h(0em), 120 #h(0em), 109 #h(0em), 49 #h(0em), 11) \, $)

。$quad triangle.filled.small.l$

从这两个例子可以很容易看出，在应用 FAS 方法时，本附录给出的公式确实可以“直接”用于计算增益矩阵 $A_(0 tilde.op n - 1) $ 或参数向量 $a_(0 tilde.op n - 1) $。

最后，我们给出简要总结。由于 FAS 方法的巨大优越性，对于许多类型系统的控制，总能获得具有期望特征结构的 LTI 闭环系统，包括但不限于所有能控线性系统、严格反馈非线性系统、所有反馈线性化系统以及一类能控标准型下的非线性系统。因此，通过 FAS 方法，动力系统的控制问题通常最终可转化为一个基本问题，即特定矩阵对 $(Phi (0_(0 tilde.op n - 1)) \, B_(upright(c)))$ 的 ESA 问题。由于这一基本问题的特殊重要性，本附录以显式形式给出了一个一般且完整的参数化解 Duan et al. (2024)。还处理了一些常见于

实际应用中的特殊情况，并给出了可直接使用的结果，以方便设计者。一旦通过 FAS 方法将控制问题转化为该基本问题，设计者只需找到相应的解即可用于自己的设计。
