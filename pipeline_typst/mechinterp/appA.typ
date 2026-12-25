#import "lib.typ": *

#[
#set par(leading: 0.68em, spacing: 0.0em)
#set list(spacing: 0.1em)

= 附录 A 记号参考与符号表

[P] 本附录提供全文所用数学记号的统一参考。它并非穷尽性的：仅在单一小节出现的符号在引入处定义，可能未在此列出。当某符号在多个子领域中被重载时，会注明其小节特定含义。全文所有向量均为列向量。

== A.1 维度与索引

- $d$：残差流维度；等价于模型隐藏维度。
- $d_("head")$：注意力头维度。
- $d_("mlp")$：MLP 隐藏维度，通常 $d_("mlp") gt.double d$。
- $N_H$：每层注意力头数。
- $d_("sparse")$：SAE 或转换器的字典大小，$d_("sparse") = e dot.op d$，其中 $e$ 为整数扩展因子。
- $L$：层数（模型深度）；$ell in {1, dots.h, L}$ 索引层。
- $T$：序列长度（上下文长度）；$t in {1, dots.h, T}$ 索引词元位置。
- $cal(O)(⋅)$：大 O 渐近复杂度记号。

== A.2 输入与激活

- $x$：一个输入提示或一组输入提示。
- $h_ell^(1:T) in bb(R)^(d times T)$：第 $ell$ 层对词元位置 $1$ 到 $T$ 的残差流激活，其第 $t$ 列为 $h_ell^t$。
- $h_ell^t in bb(R)^d$：第 $ell$ 层、词元位置 $t$ 的残差流激活。
- $h_ell in bb(R)^d$：第 $ell$ 层的残差流激活，省略词元位置。
- $h in bb(R)^d$：同时省略层与位置的残差流激活。
- $h'_ell in bb(R)^d$：第 $ell$ 层的块中残差流（注意力后、MLP 前）。
- $h_ell^("in") in bb(R)^d$、$h_ell^("out") in bb(R)^d$：模型组件（如第 $ell$ 层的 MLP 块）的输入与输出。
- $hat(h) in bb(R)^d$：字典模型对激活 $h$ 的重建。
- $tilde(h) in bb(R)^d$：干预（引导、消融、修补等）后的激活。

== A.3 字典学习

- $E: bb(R)^d arrow.r bb(R)^(d_("sparse"))$：SAE 编码器。
- $D: bb(R)^(d_("sparse")) arrow.r bb(R)^d$：SAE 解码器。
- $z in bb(R)^(d_("sparse"))$：稀疏特征激活；$z^i in bb(R)$ 是特征 $i$ 的激活；当同时出现层索引时，记 $z_ell^i$ 为第 $ell$ 层特征 $i$。
- $f_j in bb(R)^d$：激活空间中的特征方向（$W_("out")$ 的第 $j$ 列）。
- $W_("in") in bb(R)^(d_("sparse") times d)$、$b_("in") in bb(R)^(d_("sparse"))$：编码器权重与偏置。
- $W_("out") in bb(R)^(d times d_("sparse"))$、$b_("out") in bb(R)^d$：解码器权重与偏置。
- $k$：Top-$k$ SAE 中的活跃特征数。

== A.4 模型参数

- $W_Q^r, W_K^r, W_V^r in bb(R)^(d_("head") times d)$、$W_O^r in bb(R)^(d times d_("head"))$：第 $r$ 个注意力头的查询、键、值与输出投影矩阵。
- $W_1 in bb(R)^(d_("mlp") times d)$、$W_2 in bb(R)^(d times d_("mlp"))$：MLP 权重矩阵。
- $b_1 in bb(R)^(d_("mlp"))$、$b_2 in bb(R)^d$：MLP 偏置向量。
- $theta$：全部可训练模型参数的集合。

== A.5 干预与目标

- $v_("steer") in bb(R)^d$：引导向量，以 $h + alpha v_("steer")$ 施加。
- $alpha$：干预的缩放因子。
- $cal(L)$：损失函数。
- $lambda$：稀疏或正则化系数。在附录 C.2 中，$lambda (dot.op)$ 改指局部学习系数。

== A.6 数学运算

- $p(y divides x)$、$log p(y divides x)$：条件概率与对数概率。
- $bb(E)[⋅]$：对数据分布的期望；$bb(E)[⋅ divides "condition"]$ 表示条件期望。
- $parallel(v) parallel$：欧几里得范数；$parallel(z) parallel_1$ 与 $parallel(z) parallel_0$ 表示 $L_1$ 与 $L_0$ 范数。
- $chevron.l v, w chevron.r$：内积。
- $⊙$：逐元素乘积。
- $⊗$：Kronecker 积。
- $sigma(⋅)$：激活函数。
]
