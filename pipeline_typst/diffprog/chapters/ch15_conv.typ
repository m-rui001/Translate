#import "../template.typ": *

= 基于积分的平滑
<chap:conv>

在本章中，我们回顾基于#strong[卷积]的平滑技术。

== 卷积
<卷积>
=== 卷积算子
<卷积算子>
两个函数 $f$ 与 $g$ 之间的卷积产生另一个函数，记作 $f * g$。其定义为

#eqblock("(15.1)", $ \( f * g \) \( mu \) colon.eq integral_(- oo)^oo f \( u \) g \( mu - u \) thin d u \, $) <conv:eq:conv_def>

假设该积分是良定义的。 因此，它是 $g$ 关于 $y$ 轴反射并平移之后，$f$ 与 $g$ 的乘积的积分。它可以看作#strong[移动平均]的推广。利用变量替换 $u colon.eq mu + z$，我们也可以写成

#eqblock("(15.2)", $ \( f * g \) \( mu \) & = integral_(- oo)^oo f \( mu + z \) g \( - z \) thin d z\
 & = integral_oo^(- oo) f \( mu - v \) g \( v \) thin \( - d v \)\
 & = integral_(- oo)^oo g \( v \) f \( mu - v \) thin d v\
 & = \( g * f \) \( mu \) . $) <conv:eq:conv_def2>

因此，卷积算子是#strong[可交换的]。

#thmbox("注", "15.1")[
#strong[变量替换]#h(0.5em) 具有信号处理背景的读者可能会觉得，用变量替换 $u colon.eq mu + z$ 来证明卷积的可交换性略显非常规，因为 $u colon.eq mu - z$ 能更直接地证明可交换性。然而，我们在这里有意使用 $u colon.eq mu + z$，因为它使我们的记号与 #link(<grad_est:sec:location_scale_transform>)[第 12.4.1 小节] 中的#strong[位置-尺度变换] $U colon.eq bold(mu) + sigma Z$ 完全一致。这使我们能够将卷积平滑无缝地解释为加性噪声的注入。
]
=== 与核的卷积
<与核的卷积>
卷积经常与#strong[核] $kappa$ 一起使用，以构造 $f$ 的平滑近似 $f * kappa$。最常用的核是宽度为 $sigma$ 的#strong[高斯核]，其定义为 $ kappa_sigma \( z \) colon.eq frac(1, sqrt(2 pi) sigma) e^(- 1 / 2 \( z / sigma \)^2) . $ 这是均值为零、方差为 $sigma^2$ 的正态分布的概率密度函数（PDF）。 项 $frac(1, sqrt(2 pi) sigma)$ 是归一化常数，保证该核对所有 $sigma$ 的和为 $1$。因此我们称 $kappa_sigma$ 为#strong[归一化核]。

#heading(level: 4, numbering: none)[平均的视角]
<平均的视角>
应用 #link(<conv:eq:conv_def>)[式 (15.1)] 中卷积的定义，我们得到 $ \( f * kappa_sigma \) \( mu \) & colon.eq frac(1, sqrt(2 pi) sigma) integral_(- oo)^oo f \( u \) e^(- 1 / 2 \( frac(mu - u, sigma) \)^2) d u\
 & = bb(E)_(U tilde.op p_(mu \, sigma)) \[ f \( U \) \] \, $ 其中 $ p_(mu \, sigma) \( u \) colon.eq kappa_sigma \( mu - u \) = frac(1, sqrt(2 pi) sigma) e^(- 1 / 2 \( frac(mu - u, sigma) \)^2) $ 是均值为 $mu$、方差为 $sigma^2$ 的高斯分布的 PDF。 因此，我们可以把 $f * kappa_sigma$ 看作 $f \( u \)$ 在一个#strong[以] $mu$ #strong[为中心]的高斯分布上的#strong[期望]。 这一性质对所有平移不变的核都成立，这类核对应于位置-尺度族分布（例如拉普拉斯分布）。 因此，卷积对所有点进行平均，并由分布给靠近 $mu$ 的点赋予更大的权重。 参数 $sigma$ 控制我们想赋予较远点的重要性。我们称这一视角为平均，因为我们用 $bb(E) \[ f \( U \) \]$ 替换了 $f \( u \)$。

#heading(level: 4, numbering: none)[扰动的视角]
<扰动的视角>
反过来，利用 #link(<conv:eq:conv_def2>)[式 (15.2)] 中由卷积可交换性得到的卷积算子的另一种定义，我们有 $ \( f * kappa_sigma \) \( mu \) & colon.eq integral_(- oo)^oo f \( mu + z \) e^(- 1 / 2 \( frac(- z, sigma) \)^2) d z\
 & = integral_(- oo)^oo f \( mu + z \) e^(- 1 / 2 \( z / sigma \)^2) d z\
 & = bb(E)_(Z tilde.op p_(0 \, sigma)) \[ f \( mu + Z \) \] \, $ 其中，在第二行中，我们用到了高斯核 $p_(0 \, sigma)$ 的符号不变性，即 $p_(0 \, sigma) \( - z \) = p_(0 \, sigma) \( z \)$。 这一视角表明，与高斯核卷积的平滑也可以看作向函数的输入注入高斯#strong[噪声]或#strong[扰动]。

#heading(level: 4, numbering: none)[极限情形]
<极限情形>
当 $sigma arrow.r 0$ 时，核 $kappa_sigma$ 收敛到狄拉克 $delta$ 函数， $ lim_(sigma arrow.r 0) kappa_sigma \( z \) = delta \( z \) . $ 由于狄拉克 $delta$ 是卷积代数中的乘法单位元（这也被称为筛选性质），当 $sigma arrow.r 0$ 时，$f * kappa_sigma$ 收敛到 $f$，即 $ lim_(sigma arrow.r 0) \( f * kappa_sigma \) \( u \) = f \( u \) . $

=== 离散卷积
<conv:sec:discrete_conv>
很多时候，我们处理的函数其卷积没有解析形式。在这些情况下，我们可以在一个值网格上使用离散卷积。对于定义在 $bb(Z)$ 上的两个函数 $f$ 与 $g$，离散卷积定义为 $ \( f * g \) \[ i \] colon.eq sum_(j = - oo)^oo f \[ j \] g \[ i - j \] . $ 与其连续情形一样，离散卷积是可交换的，即 $ \( f * g \) \[ i \] = sum_(j = - oo)^oo f \[ i - j \] g \[ j \] = \( g * f \) \[ i \] . $ 当 $g$ 在集合 $S colon.eq { - M \, - M + 1 \, dots.h \, 0 \, dots.h \, M - 1 \, M }$ 上具有有限支撑时，即对所有 $i in.not S$ 有 $g \[ i \] = 0$，则可以用有限求和代替，即 $ \( f * g \) \[ i \] = sum_(j = - M)^M f \[ i - j \] g \[ j \] = \( g * f \) \[ i \] . $

在实践中，离散信号 $f : bb(Z) arrow.r bb(R)$ 与连续核 $kappa : bb(R) arrow.r bb(R)$ 之间的卷积是通过对核进行离散化来实现的。 最简单的方法之一是在一个区间上采样一些点，在这些点处求核的值，并对所得的值重新归一化，使采样后的核之和为 $1$。 #link(<conv:fig:denoising>)[图 15.1] 以高斯核为例对此进行了说明。 由于高斯核衰减得非常快，我们可以选取 $0$ 附近的一个小区间。 关于高斯核其他可能离散化方法的综述，参见 #cite(<getreuer_2013>, form: "prose")。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/convolution/fig/denoising.pdf", width: 215.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 15.1* #h(0.4em) 用采样并重新归一化的高斯核对信号 $f \[ t \] colon.eq t^2 + 0.3 sin \( 6 pi t \)$ 进行平滑。]]
] <conv:fig:denoising>

=== 微分
<微分>
值得注意的是，只要这两个函数可积且其导数也可积，卷积的导数就满足 $ \( f * g \)' = \( f' * g \) = \( f * g' \) \, $ 这 simply 来源于在卷积定义中交换导数与积分的次序。此外，我们有如下命题。

#thmbox("命题", "15.1")[
#strong[卷积的可微性]#h(0.5em) 若 $g$ 在 $bb(R)$ 上 $n$ 阶可微且具有紧支撑，且 $f$ 在 $bb(R)$ 上局部可积，则 $f * g$ 在 $bb(R)$ 上 $n$ 阶可微。
]
=== 多维卷积
<多维卷积>
到目前为止，我们研究的是一维函数的卷积。 该定义可以自然地推广到多维函数 $f : bb(R)^M arrow.r bb(R)$ 与 $g : bb(R)^M arrow.r bb(R)$： $ \( f * g \) \( bold(mu) \) colon.eq integral_(bb(R)^M) f \( bold(u) \) g \( bold(mu) - bold(u) \) thin d bold(u) \, $ 同样假设该积分存在。 通常使用具有对角协方差矩阵的高斯核

#eqblock("(15.3)", $ kappa_sigma \( bold(z) \) & colon.eq product_(j = 1)^M frac(1, sqrt(2 pi) sigma_j) e^(- 1 / 2 \( z_j / sigma_j \)^2) = frac(1, sqrt(2 pi)^M sigma^M) e^(- 1 / 2 frac(parallel bold(z) parallel_2^2, sigma^2)) \, $) <conv:eq:gaussian_kernel_diag_cov>

其中，在第二个等式中我们假设了 $sigma_1 = dots.h = sigma_M$。在 $M = 2$ 的图像处理场景中，它用离散卷积来近似，并被称为#strong[高斯模糊]。

=== 卷积与下确卷积之间的联系
<conv:sec:link_conv_inf_conv>
我们在 #link(<smoothing:sec:primal>)[第 14.1 节] 中研究的下确卷积具有如下形式 $ \( f square.stroked.tiny g \) \( bold(mu) \) colon.eq inf_(bold(u) in bb(R)^M) f \( bold(u) \) + g \( bold(mu) - bold(u) \) . $ 相比之下，经典卷积具有如下形式 $ \( F * G \) \( bold(mu) \) colon.eq integral_(bb(R)^M) F \( bold(u) \) G \( bold(mu) - bold(u) \) thin d bold(u) . $ 这两种卷积形式显然是相关的。 下确卷积执行下确界运算，并使用 $f$ 与 $g$ 的和： 它使用的是#strong[min-plus 代数]。 经典卷积执行积分运算，并使用 $F$ 与 $G$ 的乘积： 它使用的是#strong[sum-product 代数]。

=== 软下确卷积
<软下确卷积>
如果在下确卷积的定义中把下确界替换为软最小值， 那么下确卷积与经典卷积之间的联系 可以得到进一步的阐明。

#thmbox("定义", "15.1")[
#strong[软下确卷积]#h(0.5em) $f : bb(R)^M arrow.r bb(R)$ 与 $g : bb(R)^M arrow.r bb(R)$ 之间的软下确卷积为 $ \( f square.stroked.tiny_epsilon g \) \( bold(mu) \) colon.eq upright(s o f t m i n)_epsilon_(bold(u) in bb(R)^M) med f \( bold(u) \) + g \( bold(mu) - bold(u) \) \, $ 其中我们把任意函数 $h : cal(S) arrow.r bb(R)$ 在 $cal(S)$ 上的软最小值（假设其存在）定义为 $ upright(s o f t m i n)_epsilon_(bold(u) in cal(S)) med h \( bold(u) \) colon.eq - epsilon log integral_(cal(S)) exp (- h \( bold(u) \) \/ epsilon) d bold(u) . $
]
当 $epsilon arrow.r 0$ 时，我们便恢复出下确卷积。

#heading(level: 4, numbering: none)[利用卷积进行计算]
<利用卷积进行计算>
我们现在证明，可以利用经典卷积来重写软下确卷积。 事实上，通过指数变量替换 （在偏微分方程背景下有时被称为#strong[Cole-Hopf 变换]） $ cal(C)_epsilon { f } \( bold(u) \) & colon.eq exp \( - f \( bold(u) \) \/ epsilon \)\
cal(C)_epsilon^(- 1) { F } \( bold(v) \) & = - epsilon log F \( bold(v) \) \, $ 我们可以在指数域中定义每个函数， $ F_epsilon & colon.eq cal(C)_epsilon { f }\
G_epsilon & colon.eq cal(C)_epsilon { g }\
H_epsilon & colon.eq cal(C)_epsilon { h_epsilon } . $ 容易验证，此时我们有 $ H_epsilon \( bold(mu) \) = \( F_epsilon * G_epsilon \) \( bold(mu) \) . $ 回到对数域，我们得到 $ h_epsilon \( bold(mu) \) = cal(C)_epsilon^(- 1) { H_epsilon } \( bold(mu) \) . $ 将该变换与其逆变换结合起来，我们可以写成 $ h_epsilon \( bold(mu) \) = cal(C)_epsilon^(- 1) { cal(C)_epsilon { f } * cal(C)_epsilon { g } } \( bold(mu) \) . $ 我们所证明的是， 经过指数变量替换之后， 软下确卷积可以化归为一次卷积的计算。 这很有用，因为大小为 $n$ 的网格上的离散卷积可以在 $O \( n log n \)$ 内计算完成。

=== 软 Moreau 包络
<软-moreau-包络>
我们在 #link(<smoothing:sec:moreau_env>)[第 14.1.2 小节] 中看到， $f$ 与 $R \( z \) = 1 / 2 z^2$ 之间的下确卷积就是 Moreau 包络， $ M_f \( bold(mu) \) colon.eq \( f square.stroked.tiny R \) \( bold(mu) \) = inf_(bold(u) in bb(R)^M) f \( bold(u) \) + 1 / 2 parallel bold(mu) - bold(u) parallel_2^2 . $ 把下确卷积替换为软下确卷积，我们可以定义"软"Moreau 包络， $ M_f^epsilon \( bold(mu) \) colon.eq \( f square.stroked.tiny_epsilon R \) \( bold(mu) \) = upright(s o f t m i n)_epsilon_(bold(u) in bb(R)^M) med f \( bold(u) \) + 1 / 2 parallel bold(mu) - bold(u) parallel_2^2 . $ 我们要强调，这一运算与 $f$ 和高斯核的卷积#strong[并不]相同。 事实上，我们有 $ M_f^epsilon \( bold(mu) \) = - epsilon log integral_(bb(R)^M) exp (\( - f \( bold(u) \) - 1 / 2 parallel bold(mu) - bold(u) parallel_2^2 \) \/ epsilon) d bold(u) . $ 而 $ \( f * kappa_sigma \) \( bold(mu) \) colon.eq integral_(bb(R)^M) f \( bold(u) \) kappa_sigma \( bold(mu) - bold(u) \) thin d bold(u) \, $ 其中 $kappa_sigma$ 例如在 #link(<conv:eq:gaussian_kernel_diag_cov>)[式 (15.3)] 中定义。

我们看到 Moreau 包络是一个光滑函数。 因此人们可能会问，使用软 Moreau 包络能带来什么好处。 其好处可能是计算上的，因为后者可以用离散卷积来近似。

== 傅里叶变换与拉普拉斯变换
<傅里叶变换与拉普拉斯变换>
让我们把 $f$ 的#strong[傅里叶变换]定义为 $ F \( s \) colon.eq cal(F) { f } \( s \) colon.eq integral_(- oo)^oo f \( t \) e^(- i 2 pi s t) thin d t \, quad s in bb(R) . $ 注意 $cal(F) { f }$ 是一种函数变换：它把 $f$ 变换为 另一个函数 $F$。

=== 卷积定理
<卷积定理>
现在，考虑卷积 $ h \( t \) colon.eq \( f * g \) \( t \) . $ 如果我们定义如下三个变换 $ F & colon.eq cal(F) { f } \, med G colon.eq cal(F) { g } \, med H colon.eq cal(F) { h } \, $ 那么#strong[卷积定理]指出 $ H \( s \) = F \( s \) dot.op G \( s \) \, quad s in bb(R) . $ 换言之，我们有 $ cal(F) { f * g } = cal(F) { f } dot.op cal(F) { g } . $ 也就是说，在傅里叶域中，卷积运算变成了乘法。 反过来， $ h \( t \) = \( f * g \) \( t \) = cal(F)^(- 1) { F dot.op G } \( t \) \, quad t in bb(R) . $ 如果我们把傅里叶变换替换为拉普拉斯变换或双侧（双边）拉普拉斯变换，卷积定理同样成立。

=== 傅里叶变换与勒让德变换之间的联系
<傅里叶变换与勒让德变换之间的联系>
在 #link(<duality:sec:conjugates>)[第 14.2 节] 中，我们研究了另一种函数变换：凸共轭，也称为勒让德-芬切尔变换。我们在 #link(<conv:tab:analogy_fourier_legendre>)[表 15.1] 中总结了这两种变换之间的相似之处。特别地，与 $ cal(F) { f * g } = cal(F) { f } dot.op cal(F) { g } $ 相对应的下确卷积版本是 $ \( f square.stroked.tiny g \)^(*) = f^(*) + g^(*) . $ 换言之，勒让德-芬切尔变换之于下确卷积，正如傅里叶变换之于卷积。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 15.1* #h(0.4em) 傅里叶变换与勒让德变换之间的相似之处。 更多共轭运算规则参见 #link(<duality:prop:conjugate_calculus>)[命题 14.3]。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 3,
    align: (left,center,center,),
    table.header([], [傅里叶 $cal(F) { f }$], [勒让德 $f^(*)$],),
    table.hline(),
    [半环], [$\( + \, dot.op \)$], [$\( min \, + \)$],
    [缩放 $\( a > 0 \)$], [$f \( t \) = g \( t \/ a \)$], [$f \( t \) = a g \( t \/ a \)$],
    [], [$cal(F) { f } \( s \) = a cal(F) { g } \( a s \)$], [$f^(*) \( s \) = a g^(*) \( s \)$],
    [平移], [$f \( t \) = g \( t - t_0 \)$], [$f \( t \) = g \( t - t_0 \)$],
    [], [$cal(F) { f } \( s \) = e^(- i 2 pi t_0 s) cal(F) { g } \( s \)$], [$f^(*) \( s \) = g^(*) \( s \) + t_0$],
    [卷积], [$h = f * g$], [$h = f square.stroked.tiny g$],
    [], [$cal(F) { h } = cal(F) { f } dot.op cal(F) { g }$], [$h^(*) = f^(*) + g^(*)$],
    [高斯 / 二次函数], [$f \( t \) = e^(- a t^2)$], [$f \( t \) = a / 2 t^2$],
    [], [$cal(F) { f } \( s \) = sqrt(pi / a) e^(- pi^2 s^2 \/ a)$], [$f^(*) \( s \) = frac(1, 2 a) s^2$],
    [平滑], [$f * kappa_sigma$], [$f square.stroked.tiny frac(1, 2 epsilon) parallel dot.op parallel_2^2$],
  )]]
] <conv:tab:analogy_fourier_legendre>

=== 软勒让德-芬切尔变换
<软勒让德-芬切尔变换>
我们在 #link(<duality:sec:conjugates>)[第 14.2 节] 中看到，函数 $f : bb(R)^M arrow.r bb(R)$ 的勒让德-芬切尔变换（凸共轭）为 $ f^(*) \( bold(v) \) colon.eq max_(bold(u) in bb(R)^M) med chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \) . $ 如有必要，我们可以通过在 $f$ 的定义中加入指示函数来支持约束。该共轭可以利用 log-sum-exp 进行平滑，log-sum-exp 起到软最大值的作用 （#link(<smoothing:sec:max_argmax>)[第 14.5 节]）。

#thmbox("定义", "15.2")[
#strong[软凸共轭]#h(0.5em) $ f_epsilon^(*) \( bold(v) \) colon.eq upright(s o f t m a x)_epsilon_(bold(u) in bb(R)^M) med chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \) \, $ 其中我们将任意函数 $g : cal(S) arrow.r bb(R)$ 在 $cal(S)$ 上的软最大值（假设其存在）定义为 $ upright(s o f t m a x)_epsilon_(bold(u) in cal(S)) med g \( bold(u) \) colon.eq epsilon log integral_(cal(S)) exp (g \( bold(u) \) \/ epsilon) d bold(u) . $
] <conv:def:smoothed_conj>
在 $epsilon arrow.r 0$ 的极限下，我们便恢复出凸共轭。

#heading(level: 4, numbering: none)[利用卷积进行计算]
<利用卷积进行计算-1>
我们现在证明，如果对 $f$ 施加一个双射变换，这个平滑后的共轭就可以用卷积重写。

#thmbox("命题", "15.2")[
#strong[作为卷积的平滑凸共轭]#h(0.5em) 平滑后的共轭可以重写为 $ f_epsilon^(*) \( bold(v) \) = cal(Q)_epsilon^(- 1) {frac(1, cal(Q)_epsilon { f } * G_epsilon)} (bold(v)) $ 其中 $ G_epsilon & colon.eq cal(C)_epsilon {1 / 2 parallel dot.op parallel_2^2} = exp (- 1 / 2 frac(parallel dot.op parallel_2^2, epsilon))\
cal(Q)_epsilon { f } & colon.eq cal(C)_epsilon {f \( dot.op \) - 1 / 2 parallel dot.op parallel_2^2} = exp (frac(1, 2 epsilon) parallel dot.op parallel_2^2 - 1 / epsilon f \( dot.op \))\
cal(Q)_epsilon^(- 1) { F } & colon.eq 1 / 2 parallel dot.op parallel_2^2 - epsilon log \( F \( dot.op \) \) . $
]
这一洞见由 Gabriel Peyré 于 2020 年 4 月在 #link("https://twitter.com/gabrielpeyre/status/1253186839776768000")[推特]上发布。

#block[
#strong[证明.] $ f_epsilon^(*) \( bold(v) \) & colon.eq epsilon log integral exp (1 / epsilon chevron.l bold(u) \, bold(v) chevron.r - 1 / epsilon f \( bold(u) \)) d bold(u)\
 & = epsilon log integral exp (- frac(1, 2 epsilon) parallel bold(u) - bold(v) parallel_2^2 + frac(1, 2 epsilon) parallel bold(u) parallel_2^2 + frac(1, 2 epsilon) parallel bold(v) parallel_2^2 - 1 / epsilon f \( bold(u) \)) d bold(u)\
 & = epsilon log integral exp (- frac(1, 2 epsilon) parallel bold(u) - bold(v) parallel_2^2 + frac(1, 2 epsilon) parallel bold(u) parallel_2^2 - 1 / epsilon f \( bold(u) \)) d bold(u) + 1 / 2 parallel bold(v) parallel_2^2\
 & = epsilon log integral G_epsilon \( bold(v) - bold(u) \) cal(Q)_epsilon { f } \( bold(u) \) d bold(u) + 1 / 2 parallel bold(v) parallel_2^2\
 & = epsilon log \( cal(Q)_epsilon { f } * G_epsilon \) \( bold(v) \) + 1 / 2 parallel bold(v) parallel_2^2\
 & = 1 / 2 parallel bold(v) parallel_2^2 - epsilon log (frac(1, cal(Q)_epsilon { f } * G_epsilon)) \( bold(v) \)\
 & = cal(Q)_epsilon^(- 1) {frac(1, cal(Q)_epsilon { f } * G_epsilon)} (bold(v)) $~◻

]
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/convolution/fig/smoothed_conjugate.pdf", width: 215.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 15.2* #h(0.4em) 将平滑共轭应用两次，可得到函数的平滑二重共轭（凸包络）。]]
] <conv:fig:smoothed_biconj>

这一视角带来了什么好处呢？凸共轭往往难以得到闭式解。如果我们将 $bb(R)^M$ 替换为离散集合 $cal(S)$（即网格），那么就可以利用离散卷积以 $O \( n log n \)$ 的复杂度近似计算平滑凸共轭，其中 $n = \| cal(S) \|$： $ \( cal(Q)_epsilon { f } * G_epsilon \) \( bold(v) \) & approx sum_(bold(u) in cal(S)) G_epsilon \( bold(v) - bold(u) \) cal(Q)_epsilon { f } \( bold(u) \)\
 & = bold(K) bold(q) \, $ 其中 $bold(K)$ 是 $n times n$ 的高斯核矩阵，其元素对应于 $bold(u) \, bold(u)' in cal(S)$ 的 $exp \( - frac(1, 2 epsilon) parallel bold(u) - bold(u)' parallel_2^2 \)$，而 $bold(q)$ 是 $n$ 维向量，其元素对应于 $bold(u) in cal(S)$ 的 $exp \( 1 / epsilon \( 1 / 2 parallel bold(v) parallel_2^2 - f \( bold(u) \) \)$。这为快速勒让德变换算法（见 #link(<duality:sec:conjugates>)[第 14.2 节] 的讨论）提供了一种对 GPU 友好的替代方案。当然，由于维数灾难，该技术仅限于定义在低维集合上的函数。我们在 #link(<conv:fig:smoothed_biconj>)[图 15.2] 中演示了将该技术应用于计算函数的近似二重共轭（凸包络）。

#thmbox("注", "15.2")[
#strong[与双侧拉普拉斯变换的联系]#h(0.5em) 对于 \
一维函数，除了使用卷积之外，我们还可以将软凸共轭写为 $ f_epsilon^(*) \( v \) & = epsilon log integral_(- oo)^oo exp (1 / epsilon [u v - f \( u \)] \)) d u\
 & = epsilon log cal(B) {e^(- f / epsilon)} (- v / epsilon)\
 & = - cal(C)_epsilon^(- 1) {cal(B) {cal(C)_epsilon { f }}} (- v / epsilon) $ 其中我们定义了双侧（双边）拉普拉斯变换 $ cal(B) { g } \( v \) colon.eq integral_(- oo)^oo e^(- u v) g \( u \) d u $ 并假设该积分存在。
]
== 示例
<示例>
在本节中，我们回顾一些实际例子，在这些例子中，与高斯核的卷积具有解析解。

=== 平滑后的阶跃函数
<平滑后的阶跃函数>
#thmbox("例", "15.1")[
#strong[平滑后的 Heaviside 函数]#h(0.5em) Heaviside 阶跃函数定义为 $ upright(s t e p) \( u \) colon.eq h \( u \) colon.eq cases(delim: "{", 1 & upright("若 ") u gt.eq 0, 0 & upright("其他情况")) . $ 于是，采用高斯核，我们得到 $ \( h * kappa_sigma \) \( mu \) & = integral_(- oo)^mu kappa_sigma \( z \) h \( mu - z \) d z + integral_mu^oo kappa_sigma \( z \) h \( mu - z \) d z\
 & = integral_(- oo)^mu kappa_sigma \( z \) d z\
 & = Phi_sigma \( mu \)\
 & = 1 / 2 [1 + upright(e r f) (frac(mu, sqrt(2) sigma))] \, $ 其中 $Phi_sigma \( mu \)$ 是均值为零、方差为 $sigma^2$ 的高斯分布的累积分布函数（CDF），并且我们用到了误差函数 $ "erf" \( z \) colon.eq 2 / sqrt(pi) integral_0^z e^(- t^2) thin upright(d) t \, $ 我们在 #link(<chap:proba_learn>)[第 3 章] 中已经遇到过它。 虽然误差函数没有闭式解，但它在 SciPy 等数值分析软件中通常可以直接使用。
] <conv:ex:smoothed_heaviside>
=== 平滑后的 ReLU 函数
<平滑后的-relu-函数>
#thmbox("例", "15.2")[
#strong[平滑后的 ReLU]#h(0.5em) ReLU 定义为 $ r \( u \) colon.eq cases(delim: "{", u & upright("若 ") u gt.eq 0, 0 & upright("其他情况")) = u dot.op h \( u \) . $ 与上一个例子类似，我们得到 $ \( r * kappa_sigma \) \( mu \) & = integral_(- oo)^mu kappa_sigma \( z \) r \( mu - z \) d z\
 & = integral_(- oo)^mu kappa_sigma \( z \) \( mu - z \) d z\
 & = mu integral_(- oo)^mu kappa_sigma \( z \) d z - integral_(- oo)^mu kappa_sigma \( z \) z d z\
 & = mu Phi_sigma \( mu \) + sigma^2 kappa_sigma \( mu \) . $ 在第二个积分中，令 $a colon.eq frac(1, 2 sigma^2)$，我们用到了 $ integral z e^(- a z^2) d z = - frac(1, 2 a) integral e^t d t = - frac(1, 2 a) e^t + C = - frac(1, 2 a) e^(- a z^2) + C $ 以及 $t colon.eq - a z^2 arrow.r.double z d z = - frac(1, 2 a) d t$。
] <conv:ex:smoothed_relu>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/convolution/fig/gaussian_cdf.pdf", width: 215.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 15.3* #h(0.4em) ReLU 函数与 Heaviside 函数通过与高斯核卷积进行平滑，图中给出了宽度 $sigma$ 的三个取值。]]
] <conv:fig:gaussian_cdf>

为了说明对卷积求微分，我们展示如何对平滑后的 ReLU 求微分。

#thmbox("例", "15.3")[
#strong[对平滑后的 ReLU 求微分]#h(0.5em) 对 #link(<conv:ex:smoothed_relu>)[例 15.2] 中的平滑 ReLU 求微分，我们得到 $ \( r * kappa_sigma \)' = \( r' * kappa_sigma \) = h * kappa_sigma = Phi_sigma . $ 因此，毫不意外地，平滑后的 ReLU 的导数就是平滑后的 Heaviside 阶跃函数。再次求微分，我们得到 $ \( r * kappa_sigma \)'' = \( h * kappa_sigma \)' = \( h' * kappa_sigma \) = delta * kappa_sigma = kappa_sigma \, $ 其中导数 $h'$ 在几乎处处意义下是良定义的。 利用 $h * kappa_sigma = Phi_sigma$ 以及 $Phi'_sigma = kappa_sigma$，我们也可以得到同样的结果，因为 $Phi_sigma$ 和 $kappa_sigma$ 分别是均值为零、方差为 $sigma^2$ 的高斯分布的 CDF 和概率密度函数（PDF）。
]
== 黑盒函数的扰动
<perturb:sec:blackbox>
在本节中，我们回顾如何利用蒙特卡洛估计来近似计算与某个核的卷积及其梯度。

=== 位置-尺度族中的期望
<位置-尺度族中的期望>
平滑函数 $f : bb(R)^M arrow.r bb(R)$ 的一种相当直观的方法是，对函数在输入 $bold(mu)$ 处、受某种加性噪声 $Z tilde.op p$（其中 $p$ 为某个噪声分布）扰动后的取值求平均。 这定义了如下的代理函数 $ f_sigma \( bold(mu) \) colon.eq bb(E)_(Z tilde.op p) \[ f \( bold(mu) + sigma Z \) \] . $ 参数 $sigma$ 控制扰动的强度：当 $sigma arrow.r 0$ 时，我们自然地恢复出 $f$。 通过定义变换（变量替换） $ U colon.eq bold(mu) + sigma Z . $ 可以得到一个等价的视角。 于是我们有 $ U tilde.op p_(bold(mu) \, sigma) \, $ 其中 $p_(bold(mu) \, sigma)$ 是由噪声分布 $p$ 生成的#strong[位置族分布]。 它是 $Z$ 经过该变换后的推前分布（参见 #link(<grad_est:sec:push_forward>)[第 12.4.4 小节]）。 在这种记号下，最初的噪声分布 $p$ 就是 $p = p_(upright(bold(0)) \, 1)$。 于是，扰动后的函数可以从这两个视角表示为

#eqblock("(15.4)", $ f_sigma \( bold(mu) \) & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ f \( bold(mu) + sigma dot.op Z \) \]\
 & = bb(E)_(U tilde.op p_(bold(mu) \, sigma)) \[ f \( U \) \] . $) <perturb:eq:smooth_perturb2>

把期望写成概率密度函数的积分，我们自然地恢复出前面介绍的卷积平滑， $ f_sigma \( bold(mu) \) & = integral f \( bold(mu) + sigma bold(z) \) p_(upright(bold(0)) \, 1) \( bold(z) \) d bold(z)\
 & = f * kappa_sigma \( bold(mu) \) \, $ 其中我们定义了核 $ kappa_sigma \( bold(z) \) colon.eq p_(upright(bold(0)) \, sigma) \( - bold(z) \) . $ 在后续内容中，我们假设噪声分布可以分解为 $ p_(upright(bold(0)) \, 1) \( bold(z) \) colon.eq exp \( - nu \( bold(z) \) \) \/ C \, $ 其中 $nu \( bold(z) \)$ 是噪声分布的#strong[对数密度]，$C$ 是归一化常数。 例如，具有对角协方差矩阵的高斯分布及相应的#strong[高斯核]可通过 $nu \( bold(z) \) = 1 / 2 parallel bold(z) parallel_2^2$ 和 $C = sqrt(2 pi)^M$ 得到。

#heading(level: 4, numbering: none)[通过蒙特卡洛估计进行近似]
<通过蒙特卡洛估计进行近似>
不同于像 #link(<conv:sec:discrete_conv>)[第 15.1.3 小节] 中那样用网格上的离散卷积来近似上述积分（连续卷积），期望这一视角提示我们可以用蒙特卡洛估计来估计 $f_sigma \( bold(mu) \)$：我们只需从分布中抽取样本，在这些样本处求函数值并取平均。 除单纯的蒙特卡洛估计之外，更精细的近似方案在 @chaudhuri2010smooth 中有研究。

=== 通过重参数化进行梯度估计
<通过重参数化进行梯度估计>
只要交换求微分与求积分的条件成立（参见 #link(<grad_est:rem:swap_derivative_integration>)[第 12.1 节]），我们就有

#eqblock("(15.5)", $ nabla f_sigma \( bold(mu) \) = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ nabla f \( bold(mu) + sigma dot.op Z \) \] . $) <perturb:eq:expected_grad>

注意，如果 $f$ 仅在几乎处处意义下可微，该公式可能仍然成立。 例如，如果 $f$ 是 ReLU，那么 $nabla f$ 就是 Heaviside 阶跃函数，此时用上式可以得到 $f_sigma$ 的正确梯度；参见 #link(<conv:ex:smoothed_heaviside>)[例 15.1]。然而，如果 $f$ 不是绝对连续的，该公式可能不成立。例如，如果 $f$ 是 Heaviside 函数，那么~#link(<perturb:eq:expected_grad>)[(15.5)] 的右端为 0，这与 $f_sigma$ 的梯度不符；再次参见 #link(<conv:ex:smoothed_heaviside>)[例 15.1]。

从 $f_sigma$ 在~#link(<perturb:eq:smooth_perturb2>)[(15.4)] 中的第二个表达式，我们可以把~#link(<perturb:eq:expected_grad>)[(15.5)] 中的梯度公式看作重参数化技巧 $U = bold(mu) + sigma Z$；参见 #link(<grad_est:sec:pge>)[第 12.4 节]。也就是说，我们有

#eqblock("(15.6)", $ nabla f_sigma \( bold(mu) \) & = nabla_(bold(mu)) bb(E)_(U tilde.op p_(bold(mu) \, sigma)) \[ f \( U \) \]\
 & = nabla_(bold(mu)) bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ f \( bold(mu) + sigma dot.op Z \) \]\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ nabla_(bold(mu)) f \( bold(mu) + sigma dot.op Z \) \]\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ nabla f \( bold(mu) + sigma dot.op Z \) \] . $) <perturb:eq:grad_pge>

=== 基于 SFE 的梯度估计与 Stein 引理
<基于-sfe-的梯度估计与-stein-引理>
在某些情况下，我们可能无法访问 $nabla f$，或者 $f$ 可能不是绝对连续的，因此~#link(<perturb:eq:expected_grad>)[(15.5)] 中的公式无法应用。对于这些情况，我们可以使用 #link(<grad_est:sec:sfe>)[第 12.3 节] 中的得分函数估计器（SFE）。这里，对于 $f_sigma \( bold(mu) \) = bb(E)_(U tilde.op p_(bold(mu) \, sigma)) \[ f \( U \) \]$，我们得到 $ nabla f_sigma \( bold(mu) \) = bb(E)_(U tilde.op p_(bold(mu) \, sigma)) \[ f \( U \) nabla_(bold(mu)) log p_(bold(mu) \, sigma) \( U \) \] . $ 由于概率密度函数（PDF）可以写成 $ p_(bold(mu) \, sigma) \( bold(u) \) = 1 / sigma p_(upright(bold(0)) \, 1) \( \( bold(u) - bold(mu) \) \/ sigma \) \, $ 其中 $ p_(upright(bold(0)) \, 1) \( bold(z) \) colon.eq exp \( - nu \( bold(z) \) \) \/ C \, $ 我们得到 $ nabla_(bold(mu)) log p_(bold(mu) \, sigma) \( bold(u) \) = nabla nu \( \( bold(u) - bold(mu) \) \/ sigma \) \/ sigma . $ 总结起来，我们已经证明了

#eqblock("(15.7)", $ nabla f_sigma \( bold(mu) \) & = bb(E)_(U tilde.op p_(bold(mu) \, sigma)) \[ f \( U \) nabla nu \( \( U - bold(mu) \) \/ sigma \) \/ sigma \]\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ f \( bold(mu) + sigma dot.op Z \) nabla nu \( Z \) \/ sigma \] \, $) <perturb:eq:gradient_sfe>

其中我们使用了变量替换 $Z = \( U - bold(mu) \) \/ sigma$。同样的技术也可以用于估计关于 $bold(theta) = \( bold(mu) \, sigma \)$ 的梯度，或者估计向量值函数期望的雅可比矩阵。

在高斯噪声这一特殊情形下，由于 $nabla nu \( bold(z) \) = bold(z)$，我们得到 $ nabla f_sigma \( bold(mu) \) & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ f \( bold(mu) + sigma dot.op Z \) Z \/ sigma \] . $ 这就是著名的 #strong[Stein 引理]。需要注意的是，上式是平滑后函数 $f_sigma$ 的梯度的无偏估计器，但却是原函数 $f$ 的梯度的有偏估计器（假设该梯度存在）。不过，平滑通常是一件好事，因为它可以加速基于梯度的算法的收敛。对受扰动的通用程序计算梯度在 @kreikemeyer2023smoothing 中有详细研究。

=== 重参数化与 SFE 之间的联系
<重参数化与-sfe-之间的联系>
利用对数导数恒等式，对于任何具有可微密度 $p$ 的分布，我们有 $ bb(E)_(Z tilde.op p) \[ h \( Z \) nabla log p \( Z \) \] & = integral_(bb(R)^M) h \( bold(z) \) (frac(nabla p \( bold(z) \), p \( bold(z) \))) p \( bold(z) \) d bold(z)\
 & = integral_(bb(R)^M) h \( bold(z) \) nabla p \( bold(z) \) d bold(z) . $ 利用#strong[分部积分]，并假设当 $parallel bold(z) parallel arrow.r oo$ 时 $h \( bold(z) \) p \( bold(z) \)$ 趋于零，我们有 $ integral_(bb(R)^M) h \( bold(z) \) nabla p \( bold(z) \) d bold(z) = - integral_(bb(R)^M) p \( bold(z) \) nabla h \( bold(z) \) d bold(z) . $ 因此我们有恒等式 $ bb(E)_(Z tilde.op p) \[ h \( Z \) nabla log p \( Z \) \] = - bb(E)_(Z tilde.op p) \[ nabla h \( Z \) \] . $ 重要的是，与 #link(<grad_est:sec:sfe>)[第 12.3 节] 中的 SFE 估计器不同，该恒等式使用的是关于 $bold(z)$ 的梯度，而不是关于分布参数的梯度。尽管如此，利用重参数化 $h \( bold(z) \) colon.eq f \( bold(mu) + sigma dot.op bold(z) \)$，我们有 $nabla h \( bold(z) \) = nabla f \( bold(mu) + sigma dot.op bold(z) \) dot.op sigma$， 于是 $ nabla f_sigma \( bold(mu) \) & = nabla_(bold(mu)) bb(E)_(U tilde.op p_(bold(mu) \, sigma)) \[ f \( U \) \]\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ nabla f \( bold(mu) + sigma dot.op Z \) \] quad upright("（重参数化技巧）")\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ nabla h \( Z \) \/ sigma \]\
 & = - bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ h \( Z \) nabla log p \( Z \) \/ sigma \]\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ h \( Z \) nabla nu \( Z \) \/ sigma \]\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ f \( bold(mu) + sigma dot.op Z \) nabla nu \( Z \) \/ sigma \] quad upright("（得分函数估计器）") $ 本质上，分部积分使我们能够把重参数化技巧估计器转化为 SFE 估计器。关于分部积分在机器学习中更多应用的例子，参见 Francis Bach 的优秀 #link("https://francisbach.com/integration-by-parts-randomized-smoothing-score-functions/")[博客文章]。

=== 方差缩减与进化策略
<方差缩减与进化策略>
正如 #link(<chap:grad_est>)[第 12 章] 中所讨论的，SFE 存在高方差问题。我们现在对其应用方差缩减技术。为此，我们假设对于 $Z tilde.op p_(upright(bold(0)) \, 1)$，$nabla nu \( Z \)$ 的均值为零。例如，该假设对高斯噪声成立。这一假设意味着 $ bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ f \( bold(mu) \) nabla nu \( Z \) \/ sigma \] = f \( bold(mu) \) bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) \[ nabla nu \( Z \) \/ sigma \] = upright(bold(0)) $ 因此

#eqblock("(15.8)", $ nabla f_sigma \( bold(mu) \) = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) [\( f \( bold(mu) + sigma dot.op Z \) - f \( bold(mu) \) \) nabla nu \( Z \) \/ sigma] . $) <perturb:eq:finite_diff>

这是 #link(<grad_est:sec:sfe>)[第 12.3 节] 中讨论的#strong[控制变量]的一个例子。这可以解释为在#strong[随机方向] $Z$ 上使用#strong[有限差分]来计算方向导数（参见下文的"极限情形"）。受#strong[中心有限差分]的启发，我们也可以使用

#eqblock("(15.9)", $ nabla f_sigma \( bold(mu) \) = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) [\( f \( bold(mu) + sigma dot.op Z \) - f \( bold(mu) - sigma dot.op Z \) \) nabla nu \( Z \) \/ \( 2 sigma \)] . $) <perturb:eq:central_diff>

这些估计器已被用作黑盒（零阶）优化算法的一部分，例如#strong[进化策略] @salimans_2017 或#strong[随机无梯度优化] @nesterov2017random。对于二次函数，容易证明第二个估计器具有更低的方差 @recht_evolution。同时采样 $Z$ 和 $- Z$ 的想法被称为对偶采样 @geweke_1988 或镜像采样 @brockhoff_2010。进化策略还被用于获得部分展开的计算图的无偏梯度估计器 @vicol_2021。我们在 #link(<perturb:fig:sfe_error>)[图 15.4] 中对带或不带方差缩减的 SFE 在黑盒梯度估计中的表现进行了实证比较。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/convolution/fig/sfe_error.pdf", width: 172.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 15.4* #h(0.4em) 比较带方差缩减与不带方差缩减的得分函数估计器（SFE）在黑箱梯度估计中的表现。 我们展示了 $f \( u \) colon.eq u^3$ 与 $f_sigma \( mu \) colon.eq bb(E) \[ f \( mu + sigma Z \) \]$ 的误差 $\| nabla f \( mu \) - nabla f_sigma \( mu \) \|$，其中 $Z tilde.op upright(N o r m a l) \( 0 \, 1 \)$，$sigma colon.eq 0.1$。 为了估计 $nabla f_sigma \( mu \)$，我们比较三种估计器： 原始 SFE #link(<perturb:eq:gradient_sfe>)[式 (15.7)]、 带前向差分的 SFE 估计器（方差缩减）#link(<perturb:eq:finite_diff>)[式 (15.8)]、 以及带中心差分的 SFE 估计器（方差缩减）#link(<perturb:eq:central_diff>)[式 (15.9)]。 在所有三种情形中，我们都用一定数量的样本通过蒙特卡洛估计来近似期望。 方差缩减的估计器不仅误差更小，而且当 $sigma$ 变小时在数值上也更加稳定。]]
] <perturb:fig:sfe_error>

=== 零温度极限
<pert:sec:zero_temp_limit>
我们现在讨论极限情形 $sigma arrow.r 0$。 也就是说，我们假设#strong[不]想进行平滑，并且 $nabla f$ 存在。 我们回顾 $f$ 在 $bold(mu)$ 处沿方向 $bold(z)$ 的方向导数为 $ partial f \( bold(mu) \) \[ bold(z) \] & = chevron.l nabla f \( bold(mu) \) \, bold(z) chevron.r\
 & = lim_(sigma arrow.r 0) [f \( bold(mu) + sigma dot.op bold(z) \) - f \( bold(mu) \)] \/ sigma . $ 当 $sigma arrow.r 0$ 且 $Z$ 服从标准高斯分布时，即 $nabla nu \( bold(z) \) = bold(z)$， #link(<perturb:eq:finite_diff>)[式 (15.8)] 因此变为 $ nabla f_sigma \( bold(mu) \) & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) [partial f \( bold(mu) \) \[ Z \] nabla nu \( Z \)]\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) [partial f \( bold(mu) \) \[ Z \] Z]\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) [chevron.l nabla f \( bold(mu) \) \, Z chevron.r Z]\
 & = bb(E)_(Z tilde.op p_(upright(bold(0)) \, 1)) [Z Z^top nabla f \( bold(mu) \)]\
 & = nabla f \( bold(mu) \) . $ 这并不太令人惊讶，因为我们已经从卷积的视角知道，当 $sigma arrow.r 0$ 时 $f_sigma \( bold(mu) \) = \( f * kappa_sigma \) \( bold(mu) \) arrow.r f \( bold(mu) \)$。 这恢复了 #link(<auto_diff:sec:randomized_forward>)[第 8.7 节] 中已经介绍过的随机化前向模式估计器。

== Gumbel 技巧
<pert:sec:gumbel_trick>
=== Gumbel 分布
<gumbel-分布>
Gumbel 分布是极值理论中经常使用的一种分布。 如 #link(<conv:fig:gumbel_pdf>)[图 15.5] 所示，我们考虑平移后的标准 Gumbel 分布， 其概率密度函数定义为 $ p \( z \) colon.eq exp \( - nu \( z \) \) \, $ 其中 $ nu \( z \) colon.eq z + gamma + exp \( - \( z + gamma \) \) \, $ 而 $gamma approx 0.577$ 是欧拉常数。 注意在某些表述中，该分布不做平移，即不加 $gamma$。 如果 $Z$ 服从平移后的标准 Gumbel 分布， 我们记作 $Z tilde.op upright(G u m b e l) \( 0 \, 1 \)$。

为了得到带位置-尺度参数 $bold(mu)$ 和 $sigma$ 的多元扩展，我们取 $M$ 个独立的随机变量 $Z colon.eq \( Z_1 \, dots.h \, Z_M \)$ 并施加位置-尺度变换 （#link(<grad_est:sec:location_scale_transform>)[第 12.4.1 小节]）。即 $ U tilde.op upright(G u m b e l) \( bold(mu) \, sigma \) arrow.l.r.double U = bold(mu) + sigma Z \, med Z_i tilde.op upright(G u m b e l) \( 0 \, 1 \) . $ 由于我们使用的是平移后的标准 Gumbel 分布，我们自然得到 $bb(E) \[ U \] = bold(mu)$ 与 $"Var" \( U \) = sigma^2$。 我们可以用 Gumbel 噪声替代 #link(<perturb:sec:blackbox>)[第 15.4 节] 中使用的高斯噪声。值得庆幸的是，在特定情形下，我们可以计算出扰动函数期望的闭式表达式。

#thmbox("注", "15.3")[
#strong[Gumbel 分布与指数分布之间的联系]#h(0.5em) 随机变量 $Z$ 服从 $"Gumbel" \( mu \, 1 \)$ 当且仅当 $exp \( - Z \)$ 服从指数分布 $"Exp" \( exp \( mu - gamma \) \)$。 要看到这一点，只需计算 $exp \( - Z \)$ 的累积分布函数（CDF）， 并识别出它正是 $"Exp" \( exp \( mu - gamma \) \)$ 的 CDF。 因此，在比较 Gumbel 分布时，我们可以利用指数分布的标准性质。
] <perturb:rem:gumbel_exp_link>
#thmbox("注", "15.4")[
#strong[采样 Gumbel 噪声]#h(0.5em) 如果 $U tilde.op upright(U n i f o r m) \( 0 \, 1 \)$， 那么 $Z colon.eq - log \( - log \( U \) \) - gamma$ 满足 $Z tilde.op upright(G u m b e l) \( 0 \, 1 \)$，其中我们提醒 $upright(G u m b e l) \( 0 \, 1 \)$ 表示平移后的标准 Gumbel 分布。要看到这一点，注意 $bb(P) \( Z lt.eq t \) = bb(P) \( U lt.eq exp \( exp \( - \( gamma + t \) \) \) \) = exp \( exp \( - \( gamma + t \) \) \)$，最后一个表达式正是 $upright(G u m b e l) \( 0 \, 1 \)$ 的 CDF。
] <pert:rem:gumbel_noise>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/convolution/fig/gumbel_pdf.pdf", width: 172.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 15.5* #h(0.4em) 我们对标准 Gumbel 分布采用平移后的定义，使得均值在 $z = 0$ 处取得，而众数在 $z = - gamma$ 处取得。 若采用不平移的定义，则均值与众数将分别在 $gamma$ 和 $0$ 处取得。]]
] <conv:fig:gumbel_pdf>

=== 扰动的比较
<扰动的比较>
首先，Gumbel 分布可以用来平滑诸如大于等于算子之类的二元比较。回顾后者对任意 $mu_1 \, mu_2 in bb(R)$ 定义为 $ upright(g t) \( mu_1 \, mu_2 \) colon.eq cases(delim: "{", 1 & upright("如果") med mu_1 gt.eq mu_2, 0 & upright("如果") med mu_1 < mu_2) = upright(s t e p) \( mu_1 - mu_2 \) \, $ 其中 $upright(s t e p)$ 是 Heaviside 函数。 如下所示，通过用 Gumbel 噪声扰动每个变量， 我们得到 $upright(l o g i s t i c) \( a - b \) = 1 \/ \( 1 + e^(- \( a - b \)) \)$ 作为 $upright(s t e p) \( a - b \)$ 的近似。

#thmbox("命题", "15.3")[
#strong[二元变量的 Gumbel 技巧]#h(0.5em) 设 \
$Z_1 \, Z_2 tilde.op upright(G u m b e l) \( 0 \, 1 \)$ 为 两个独立的随机变量。 它们的位置-尺度变换 （#link(<grad_est:sec:location_scale_transform>)[第 12.4.1 小节]）之差服从 logistic 分布（#link(<proba_learn:rem:logistic>)[注 3.1]），即 $ mu_1 + sigma Z_1 - \( mu_2 + sigma Z_2 \) tilde.op upright(L o g i s t i c) \( mu_1 - mu_2 \, sigma \) \, $ 其中 $mu_1 \, mu_2 in bb(R)$，$sigma > 0$。特别地，我们有 $ bb(E)_(Z_1 \, Z_2) \[ upright(g t) \( mu_1 + sigma Z_1 \, mu_2 + sigma Z_2 \) \] = frac(1, 1 + e^(- \( mu_1 - mu_2 \) \/ sigma)) . $
] <perturb:prop:gumbel_binary>
#block[
#strong[证明.] 我们首先推导 $mu_1 + sigma Z_1 - \( mu_2 + sigma Z_2 \)$ 的 CDF： $ bb(P) \( mu_1 + sigma Z_1 - \( mu_2 + sigma Z_2 \) lt.eq t \) & = bb(P) (mu_1 \/ sigma + Z_1 lt.eq \( mu_2 + t \) \/ sigma + Z_2)\
 & = bb(P) (e^(- \( mu_1 \/ sigma + Z_1 \)) gt.eq e^(- \( \( mu_2 + t \) \/ sigma + Z_2 \))) . $ 根据~#link(<perturb:rem:gumbel_exp_link>)[注 15.3]，$e^(- \( mu_1 \/ sigma + Z_1 \)) tilde.op "Exp" \( exp \( mu_1 \/ sigma - gamma \) \)$，$e^(- \( mu_2 + t \) \/ sigma + Z_2)$ 同理。现在容易证明：若 $U tilde.op "Exp" \( u \) \, V tilde.op "Exp" \( v \)$ 相互独立，则 $bb(P) \( U lt.eq V \) = u \/ \( u + v \)$。因此，我们得到 $ bb(P) \( mu_1 + sigma Z_1 - \( mu_2 + sigma Z_2 \) lt.eq t \) & = frac(e^(\( mu_2 + t \) \/ sigma - gamma), e^(\( mu_2 + t \) \/ sigma - gamma) + e^(mu_1 \/ sigma - gamma))\
 & = frac(1, 1 + e^(- \( t - \( mu_1 - mu_2 \) \) \/ sigma)) . $ 我们识别出这是均值为 $mu_1 - mu_2$、尺度为 $sigma$ 的 logistic 分布的 CDF，记作 $upright(L o g i s t i c) \( mu_1 - mu_2 \, sigma \)$。 对于最后一个论断，我们直接有 $ bb(E) \[ upright(g t) \( mu_1 + sigma Z_1 \, mu_2 + sigma Z_2 \) \] & = bb(E) [upright(s t e p) \( mu_1 + sigma Z_1 - \( mu_2 + sigma Z_2 \) \)]\
 & = bb(P) \( mu_1 + sigma Z_1 - \( mu_2 + sigma Z_2 \) gt.eq 0 \)\
 & = frac(1, 1 + e^(- \( mu_1 - mu_2 \) \/ sigma)) . $~◻

]
=== 扰动 argmax
<perturb:sec:argmax>
假设我们想平滑 $ bold(y) \( bold(u) \) colon.eq "arg max"_(bold(y) in { bold(e)_1 \, dots.h \, bold(e)_M }) chevron.l bold(y) \, bold(u) chevron.r = phi.alt \( i \( bold(u) \) \) \, $ 其中 $ i \( bold(u) \) & colon.eq "arg max"_(i in \[ M \]) u_i\
phi.alt \( i \) & colon.eq bold(e)_i $ 其中 $phi.alt \( i \)$ 是 $i in \[ M \]$ 的独热编码。事实证明，用 Gumbel 噪声扰动的函数 $bold(y) \( bold(u) \)$ 具有闭式期望，而这个期望正是 softargmax。

#thmbox("命题", "15.4")[
#strong[分类变量的 Gumbel 技巧]#h(0.5em) 我们定义 $M$ 个独立的随机变量 $Z tilde.op upright(G u m b e l) \( upright(bold(0)) \, 1 \) in bb(R)^M$。 那么， 对于 $bold(mu) in bb(R)^M$ 和 $sigma > 0$， $ Y colon.eq i \( bold(mu) + sigma dot.op Z \) arrow.r.double.long Y tilde.op upright(C a t e g o r i c a l) \( upright(s o f t a r g m a x) \( bold(mu) \/ sigma \) \) . $ 此外，我们有 $ bold(y)_sigma \( bold(mu) \) & = bb(E)_Z \[ bold(y) \( bold(mu) + sigma dot.op Z \) \]\
 & = bb(E)_Y \[ phi.alt \( Y \) \]\
 & = upright(s o f t a r g m a x) \( bold(mu) \/ sigma \) . $
] <perturb:prop:gumbel_trick>
#block[
#strong[证明.] 对于 $k in \[ M \]$，我们有 $ bb(P) \( Y = k \) & = bb(P) ("arg max"_(i in \[ M \]) { mu_i + sigma Z_i } = k)\
 & = bb(P) ("arg min"_(i in \[ M \]) { e^(- mu_i \/ sigma - Z_i) } = k) $ 根据~#link(<perturb:rem:gumbel_exp_link>)[注 15.3]，我们有 $e^(- mu_i \/ sigma - Z_i) tilde.op "Exp" \( exp \( mu_i \/ sigma - gamma \) \)$。作为练习很容易验证，对于参数为 $u_1 \, dots.h \, u_M$ 的独立指数随机变量 $U_1 \, dots.h \, U_M$，我们有 $bb(P) \( "arg min"_(i in \[ M \]) { U_i } = k \) = u_k \/ sum_(i = 1)^M u_i$。因此，我们得到 $ bb(P) \( Y = k \) = frac(exp \( mu_k \/ sigma \), sum_(i = 1)^M exp \( mu_i \/ sigma \)) \, $ 即 $ Y tilde.op upright(C a t e g o r i c a l) \( upright(s o f t a r g m a x) \( bold(mu) \/ sigma \) \) . $ 最后一个论断由 $Y$ 的分布和 $phi.alt$ 的定义得出。~◻

]
=== 扰动 max
<扰动-max>
如果我们现在希望扰动的是 max 而不是 argmax，也有类似的结果。

#thmbox("命题", "15.5")[
#strong[与 log-sum-exp 的联系]#h(0.5em) 我们定义 $M$ 个独立的随机变量 $Z tilde.op upright(G u m b e l) \( upright(bold(0)) \, 1 \) in bb(R)^M$ 以及 $ f \( bold(u) \) colon.eq max_(i in \[ M \]) u_i . $ 那么， 对于 $bold(mu) in bb(R)^M$ 和 $sigma > 0$， $ V colon.eq f \( bold(mu) + sigma dot.op Z \) arrow.r.double.long V tilde.op upright(G u m b e l) \( sigma upright(L S E) \( bold(mu) \/ sigma \) \, sigma \) . $ 此外，我们有 $ f_sigma \( bold(mu) \) colon.eq bb(E)_Z \[ f \( bold(mu) + sigma dot.op Z \) \] = bb(E)_V \[ V \] = sigma dot.op upright(L S E) \( bold(mu) \/ sigma \) . $
]
#block[
#strong[证明.] 我们推导 $f \( bold(mu) + sigma dot.op Z \)$ 的累积分布函数（CDF）如下： $ bb(P) \( max_(i in \[ M \]) { mu_i + sigma Z_i } lt.eq t \) & = bb(P) (min_(i in \[ M \]) { e^(- \( mu_i \/ sigma - Z_i \)) } gt.eq e^(- t \/ sigma)) $ 我们有 $e^(- \( mu_i \/ sigma - Z_i \)) tilde.op "Exp" \( exp \( mu_i \/ sigma \) - gamma \)$，并且对于参数为 $u_i$ 的独立指数随机变量 $U_1 \, dots.h \, U_M$，我们有 $min_(i in \[ M \]) U_i tilde.op "Exp" \( sum_(i = 1)^M u_i \)$。因此， $ bb(P) (max_(i in \[ M \]) { mu_i + sigma Z_i } lt.eq t) & = exp (- sum_(i = 1)^M \( exp \( mu_i \/ sigma - gamma \) \) exp \( - t \/ sigma \))\
 & = exp \( - exp \( - \( t - sigma upright(L S E) \( bold(mu) \/ sigma \) \) \/ sigma - gamma \) \) .\
 $ 我们识别出这是位置-尺度参数为 $sigma upright(L S E) \( bold(mu) \/ sigma \)$ 和 $sigma$ 的平移 Gumbel 分布的累积分布函数。~◻

]
关于 Gumbel 技巧的进一步阅读，参见 Tim Vieira 的优秀#link("https://timvieira.github.io/blog/")[博客]。

=== 用于采样的 Gumbel 技巧
<用于采样的-gumbel-技巧>
Gumbel 技巧本身在#strong[采样]方面也很有用，可以避免计算 softargmax 的归一化常数。 事实上，#link(<perturb:prop:gumbel_trick>)[命题 15.4] 保证如果 $Z$ 是 Gumbel 噪声，那么 $Y$ 服从 $upright(C a t e g o r i c a l) \( upright(s o f t a r g m a x) \( bold(mu) \/ sigma \) \)$ 分布。 计算 $Y$ 所需的 arg-最大值可以在一次遍历中完成。 因此，我们得到了一个单次遍历的算法，可以直接从 logits $bold(mu)$ 采样，而无需显式计算概率 $upright(s o f t a r g m a x) \( bold(mu) \/ sigma \)$。

有人可能会问，这样的技巧是否也可以用于正态分布。遗憾的是，在这种情况下没有闭式解，因为这将需要对 $M - 1$ 个高斯分布的最大值的累积分布函数进行积分。不过，可以定义其他技巧，例如使用 Weibull 分布，参见~#cite(<balog2017lost>, form: "prose")。

=== 扰动–MAP（Perturb-and-MAP）
<perturb-and-map>
前面我们在 $cal(Y) = \[ M \]$ 的分类设定中讨论了 Gumbel 技巧。 在结构化预测设定中，输出通常嵌入在 $bb(R)^M$ 中， 但输出空间非常大。也就是说， $cal(Y) subset.eq bb(R)^M$ 但 $\| cal(Y) \| gt.double M$。 此时，结构化输出通过 最大后验（MAP）预言机来解码： $ f \( bold(u) \) & colon.eq max_(bold(y) in cal(Y)) chevron.l bold(y) \, bold(u) chevron.r\
bold(y) \( bold(u) \) & colon.eq "arg max"_(bold(y) in cal(Y)) chevron.l bold(y) \, bold(u) chevron.r . $ 对于这一设定，$f$ 和 $bold(y)$ 的扰动版本， $ f_sigma \( bold(mu) \) & colon.eq bb(E)_Z \[ f \( bold(mu) + sigma dot.op Z \) \]\
bold(y)_sigma \( bold(mu) \) & colon.eq bb(E)_Z \[ bold(y) \( bold(mu) + sigma dot.op Z \) \] \, $ 一般不再具有闭式解。 不过，我们可以用蒙特卡洛估计来近似它们。 对于 $nabla f_sigma \( bold(mu) \)$ 的梯度，存在两个估计器 @abernethy_2016@berthet_2020。

#thmbox("命题", "15.6")[
#strong[扰动 max 的梯度]#h(0.5em) 设 $cal(Y) subset.eq bb(R)^M$，$Z$ 是密度为 $ p_(upright(bold(0)) \, 1) \( bold(z) \) colon.eq exp \( - nu \( bold(z) \) \) \/ C . $ 的噪声。 那么，$f_sigma \( bold(mu) \)$ 是光滑的，其梯度为 $ nabla f_sigma \( bold(mu) \) & = bb(E)_Z \[ bold(y) \( bold(mu) + sigma dot.op Z \) \]\
 & = bb(E)_Z \[ f \( bold(mu) + sigma dot.op Z \) nabla nu \( Z \) \/ sigma \]\
 & in "conv" \( cal(Y) \) . $ 因此我们有 $nabla f_sigma \( bold(mu) \) = bold(y)_sigma \( bold(mu) \)$。
] <perturb:prop:gradient_perturbed_max>
第一个估计器只是#link(<perturb:eq:grad_pge>)[式 (15.6)]中所述重参数化技巧的推论， 再加上 $bold(y) = nabla f$，后者由 Danskin 定理得出 （见#link(<implicit:sec:danskin>)[第 11.2 节]）。 第二个估计器就是#link(<perturb:eq:gradient_sfe>)[式 (15.7)]中所述的得分函数估计器（SFE）。第一个估计器通常方差更低， 因为它利用了更多信息，即 $bold(y) = nabla f$。

$bold(y)_sigma \( bold(mu) \)$ 的雅可比矩阵同样有两个估计器 @abernethy_2016@berthet_2020。

#thmbox("命题", "15.7")[
#strong[扰动 argmax 的雅可比矩阵]#h(0.5em) 在与#link(<perturb:prop:gradient_perturbed_max>)[命题 15.6]相同的记号下， 我们有 $ partial bold(y)_sigma \( bold(mu) \) & = bb(E)_Z [bold(y) \( bold(mu) + sigma Z \) nabla nu \( Z \)^top \/ sigma]\
 & = bb(E)_Z [f \( bold(mu) + sigma Z \) (nabla nu \( Z \) nabla nu \( Z \)^top - nabla^2 nu \( Z \)) \/ sigma^2] . $
]
第一个估计器使用得分函数估计器（SFE）。 第二个估计器通过对 $ bold(y)_sigma \( bold(mu) \) = nabla f_sigma \( bold(mu) \) = bb(E)_Z \[ f \( bold(mu) + sigma dot.op Z \) nabla nu \( Z \) \/ sigma \] . $ 求微分得到。 第一个估计器通常方差更低。 注意，这一次我们不能使用重参数化技巧， 因为与 $f$ 不同，$bold(y)$ 是不连续的。

#heading(level: 4, numbering: none)[扰动与正则化之间的联系]
<扰动与正则化之间的联系>
如 @berthet_2020[命题 2.2] 所示， 假设 $cal(Y)$ 是内部非空的凸多面体， 且 $p$ 具有严格正的密度， 则函数 $ f_sigma \( bold(mu) \) colon.eq bb(E)_Z \[ f \( bold(mu) + sigma dot.op Z \) \] = bb(E)_Z \[ max_(bold(y) in cal(Y)) chevron.l bold(mu) + sigma dot.op Z \, bold(y) chevron.r \] $ 是严格凸的，且其凸共轭 $f_sigma^(*) \( bold(y) \)$ 是 Legendre 型的。 因此，我们可以从正则化的视角将 $f_sigma \( bold(mu) \)$ 重写为 $ f_sigma \( bold(mu) \) = max_(bold(y) in cal(Y)) chevron.l bold(mu) \, bold(y) chevron.r - f_sigma^(*) \( bold(y) \) . $ 且 $nabla f_sigma \( bold(mu) \) = bold(y)_sigma \( bold(mu) \)$ 是一个#strong[镜像映射]， 即从 $bb(R)^M$ 到 $cal(Y)$ 内部的一一映射。 遗憾的是， $f_sigma^(*) \( bold(y) \)$ 一般不具有闭式表达。 反过来，是否任何正则化都有对应的噪声分布呢？ 这个逆命题并不成立。

=== Gumbel-softargmax 方法
<gumbel-softargmax>
假设我们想平滑#strong[复合]函数 $h \( bold(u) \) colon.eq g \( bold(y) \( bold(u) \) \)$，其中 $g : { bold(e)_1 \, dots.h \, bold(e)_M } arrow.r bb(R)$ 是某个函数，而 argmax 为 $ bold(y) \( bold(u) \) colon.eq "arg max"_(bold(y) in { bold(e)_1 \, dots.h \, bold(e)_M }) chevron.l bold(y) \, bold(u) chevron.r . $ 我们可以通过 $ h_sigma \( bold(mu) \) colon.eq bb(E)_Z [g \( bold(y) \( bold(mu) + sigma Z \) \)] . $ 来实现。例如，这在计算损失的期望（而非期望的损失）时很有用。 为了计算 $h_sigma \( bold(mu) \)$ 的梯度，我们可以直接使用得分函数估计器（SFE）。 然而，我们已知它具有较高的方差。 遗憾的是，这里我们不能交换求微分与积分（期望）的顺序，因为 $bold(y) \( bold(u) \)$ 是一个不连续函数。 关于在积分号下求微分的更多细节， 参见 #link(<grad_est:rem:swap_derivative_integration>)[第 12.1 节]。

Gumbel-softargmax @jang_2016@maddison_2016 的关键思想是用 softargmax（带温度参数 $tau$）替换 $bold(y) \( bold(u) \)$，从而定义 $ h_(sigma \, tau) \( bold(mu) \) colon.eq bb(E)_Z [g \( upright(s o f t a r g m a x)_tau \( bold(mu) + sigma Z \) \)] . $ 由于 softargmax 是正则化的 argmax， 我们可以将 Gumbel-softargmax 方法视为#strong[同时]使用了正则化 和扰动。 注意，该方法也被称为 Gumbel-softmax。 为与本书的术语保持一致，我们使用 Gumbel-softargmax 这一名称。

关键的好处是，我们现在可以交换求微分与积分（期望）的顺序， 从而得到 $nabla h_(sigma \, tau) \( bold(mu) \)$ 的无偏估计器。 然而，这将是 $nabla h_sigma \( bold(mu) \)$ 的一个#strong[有偏]估计器， 偏差的大小由温度 $tau$ 控制。 特别地，在极限情形 $tau arrow.r 0$ 下， 我们有 $h_(sigma \, tau) \( bold(mu) \) arrow.r h_sigma \( bold(mu) \)$。 不过有一个需要注意的地方：函数 $g$ 需要在 $triangle.stroked.t^M$ 上（而非 ${ bold(e)_1 \, dots.h \, bold(e)_M }$ 上）有良好定义。

softargmax 变换的使用定义了一个连续分布 @jang_2016@maddison_2016， 下面我们以 $sigma = 1$ 来解释它。

#thmbox("命题", "15.8")[
#strong[Gumbel-softargmax / Concrete 分布]#h(0.5em) 让我们定义#strong[连续]随机变量 $ T colon.eq upright(s o f t a r g m a x)_tau \( bold(mu) + Z \) in triangle.stroked.t^M \, $ 其中 $Z$ 是 Gumbel 随机变量。那么 $T$ 服从 一个具有如下密度的分布： $ p_(bold(mu) \, tau) \( bold(t) \) colon.eq Gamma \( M \) tau^(M - 1) (sum_(i = 1)^M pi_i / t_i^tau)^(- M) product_(i = 1)^M pi_i / t_i^(tau + 1) \, $ 其中 $bold(pi) colon.eq upright(s o f t a r g m a x) \( bold(mu) \)$。
]
我们可以将 Gumbel softargmax 扩展到结构化情形，方法是将 $ bold(y) \( bold(u) \) colon.eq "arg max"_(bold(y) in cal(Y)) chevron.l bold(y) \, bold(u) chevron.r \, $ 替换为其正则化的变体 @paulus_2020。 与之前类似，需要注意的一点是 $g$ 需要在 $"conv" \( cal(Y) \)$ 上（而非 $cal(Y)$ 上）有良好定义。此外，对 $bold(y)$ 进行正则化在计算上 并不总是容易的。

== 总结
<总结>
- 我们研究了基于函数与核做卷积的平滑技术。由于卷积的交换性， 我们也可以将其视为函数在噪声扰动下的期望，前提是该核对应于某种噪声 分布的概率密度函数（PDF）。

- 它们的梯度可以使用路径梯度估计器（PGE）或 得分函数估计器（SFE）来估计，取决于原函数的梯度是否可得。

- 我们看到， Stein 引理是使用高斯噪声的 SFE 的特例。 所谓的"进化策略"只是其带方差缩减的一个变体，并且可以被解释为随机化的有限差分。

- 当使用 Gumbel 噪声时，我们能够在特定情形下推导出期望的 闭式表达式：扰动比较、扰动 argmax 以及 扰动 max。

- 我们还研究了基于优化的平滑与基于积分的平滑之间的联系。下确卷积是卷积的对应物， 而 Legendre-Fenchel 变换是傅里叶变换和拉普拉斯变换的对应物。 下确卷积在对数域中使用 min-plus 代数， 而卷积在指数域中使用 sum-product 代数。
