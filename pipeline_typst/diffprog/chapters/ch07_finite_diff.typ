#import "../template.typ": *

= 有限差分
<chap:finite_diff>

数值计算导数最简单的方法之一是使用有限差分， 它近似导数的无穷小定义。 有限差分只需要#strong[函数求值]， 因此可以处理黑箱函数：它们 忽略了函数的组合结构。 不失一般性，我们的阐述聚焦于计算方向导数 $partial f \( bold(w) \) \[ bold(v) \]$，其中函数 $f : cal(E) arrow.r cal(F)$，在 $bold(w) in cal(E)$ 处求值，方向为 $bold(v) in cal(E)$。

== 前向差分
<前向差分>
由 #link(<diff:def:dir_deriv>)[定义 2.4] 与 #link(<diff:def:jvp>)[定义 2.13]， 方向导数以及更一般的 JVP 被定义为一个极限， $ partial f \( bold(w) \) \[ bold(v) \] colon.eq lim_(delta arrow.r 0) frac(f \( bold(w) + delta bold(v) \) - f \( bold(w) \), delta) . $ 这提示我们可以用 $ partial f \( bold(w) \) \[ bold(v) \] approx frac(f \( bold(w) + delta bold(v) \) - f \( bold(w) \), delta) \, $ 来近似方向导数与 JVP，其中 $0 < delta lt.double 1$。 该公式称为#strong[前向差分]。

为了度量这种近似带来的误差， 我们使用 Landau 的 $O$ 记号。

#thmbox("注", "7.1")[
#strong[大 $O$ 记号]#h(0.5em) 对于两个函数 $g$ 与 $f$，我们记 $ g \( delta \) = O \( f \( delta \) \) med upright("当") med delta arrow.r gamma \, $ 如果比值 $\| g \( delta \) \| \/ \| f \( delta \) \|$ 在 $delta arrow.r gamma$ 时有界。 例如，当 $delta arrow.r 0$ 时，我们记 $delta cos \( delta \) = O \( delta \)$。 在下文中，除非另有说明， 我们比较的都是 $delta arrow.r 0$ 时的极限。 我们观察到 $g \( delta \) = O \( delta^k \)$ 蕴含 $g \( delta \) = o \( delta^(k - 1) \)$。 然而，Landau 的 $O$ 记号比 Landau 的 $o$ 记号提供了更精细的实用解释。例如，若 $g \( delta \) = O \( delta^2 \)$，则 我们知道其上界按二次方式缩放，也就是说，将 $delta$ 缩小为原来的 $1 \/ 2$ 会使该界缩小为原来的 $1 \/ 4$。仅知道 $g \( delta \) = o \( delta \)$ 无法让我们做出如此具体的论断， 因为它只表明 $g \( delta \)$ 的衰减严格快于 $delta$， 而没有给出该衰减的具体界速率或缩放因子。 因此，对于数值分析而言，Landau 的 $O$ 记号更可取。
]
由 #link(<diff:sec:taylor_exp>)[第 2.5.4 小节] 中的泰勒展开， 我们确实有 $ f \( bold(w) + delta bold(v) \) - f \( bold(w) \) = delta partial f \( bold(w) \) \[ bold(v) \] + delta^2 / 2 partial^2 f \( bold(w) \) \[ bold(v) \, bold(v) \] + frac(delta^3, 3 !) partial^3 f \( bold(w) \) \[ bold(v) \, bold(v) \, bold(v) \] + dots.h $ 于是 $ frac(f \( bold(w) + delta bold(v) \) - f \( bold(w) \), delta) & = partial f \( bold(w) \) \[ bold(v) \] + delta / 2 partial^2 f \( bold(w) \) \[ bold(v) \, bold(v) \] + frac(delta^2, 3 !) partial^3 f \( bold(w) \) \[ bold(v) \, bold(v) \, bold(v) \] + dots.h\
 & = partial f \( bold(w) \) \[ bold(v) \] + O \( delta \) . $ 在前向差分公式中选取有限的而非无穷小的 $delta$ 所带来的误差称为#strong[截断误差]。上面的 泰勒近似表明该误差的量级为 $O \( delta \)$。

然而，我们不能选取过小的 $delta$ 值，因为在计算机上求函数 $f$ 的值时，$f$ 的值会被舍入到机器精度。从数学上讲，标量值函数 $f$ 在计算机上求值后变为函数 $tilde(f)$，满足 $tilde(f) \( bold(w) \) approx \[ f \( bold(w) \) \/ epsilon \] epsilon$， 其中 $\[ f \( bold(w) \) \/ epsilon \]$ 表示 $f \( bold(w) \) \/ epsilon in bb(R)$ 最接近的整数，$epsilon$ 为 机器精度，即机器所能编码的最小非零实数。这意味着在计算机上求得的差值 $f \( bold(w) + delta bold(v) \) - f \( bold(w) \)$ 容易产生量级为 $O \( epsilon \)$ 的#strong[舍入误差]。 我们在 #link(<num_diff:fig:approx_error>)[图 7.1] 中展示截断误差与舍入误差之间的权衡。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/num_diff/fig/approx_error.pdf", width: 60%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 7.1* #h(0.4em) 对 $f \( x \) colon.eq upright(s o f t p l u s) \( x \) = log \( 1 + exp \( x \) \)$ 进行数值微分， 以在 $x = 1$ 处近似 $f' \( x \) = upright(l o g i s t i c) \( x \)$。 前向差分与中心差分方法 同时带来截断误差（$delta$ 较大时）与舍入误差 （$delta$ 较小时）。 复步长方法的舍入误差更小。]]
] <num_diff:fig:approx_error>

== 后向差分
<后向差分>
作为一种替代方案，我们可以用 $ partial f \( bold(w) \) \[ bold(v) \] approx frac(f \( bold(w) \) - f \( bold(w) - delta bold(v) \), delta) \, $ 来近似方向导数与 JVP，其中 $0 < delta lt.double 1$。该公式称为#strong[后向 差分]。由 #link(<diff:sec:taylor_exp>)[第 2.5.4 小节] 中的泰勒展开，我们 容易验证 $\( f \( bold(w) \) - f \( bold(w) - delta bold(v) \) \) \/ delta = partial f \( bold(w) \) \[ bold(v) \] + O \( delta \)$，因此其截断误差与前向差分相同。

== 中心差分
<中心差分>
与其像前向差分和后向差分那样使用非对称公式来近似导数， 我们可以使用对称公式 $ partial f \( bold(w) \) \[ bold(v) \] approx frac(f \( bold(w) + delta bold(v) \) - f \( bold(w) - delta bold(v) \), 2 delta) \, $ 其中 $0 < delta lt.double 1$。 该公式称为#strong[中心差分]。 由 #link(<diff:sec:taylor_exp>)[第 2.5.4 小节] 中的泰勒展开， 我们有 $ f \( bold(w) + delta bold(v) \) - f \( bold(w) - delta bold(v) \) = & 2 delta partial f \( bold(w) \) \[ bold(v) \] + frac(2 delta^3, 3 !) partial^3 f \( bold(w) \) \[ bold(v) \, bold(v) \, bold(v) \]\
 & + frac(2 delta^5, 5 !) partial^5 f \( bold(w) \) \[ bold(v) \, dots.h \, bold(v) \] + dots.h $ 于是 $ frac(f \( bold(w) + delta bold(v) \) - f \( bold(w) - delta bold(v) \), 2 delta) = & partial f \( bold(w) \) \[ bold(v) \] + frac(delta^2, 3 !) partial^3 f \( bold(w) \) \[ bold(v) \, bold(v) \, bold(v) \] + dots.h\
== & partial f \( bold(w) \) \[ bold(v) \] + O \( delta^2 \) . $ 我们看到对应于#strong[偶数阶]导数的项相互抵消了，使得该公式能够达到 $O \( delta^2 \)$ 的截断误差。 对任意 $delta < 1$，中心差分的截断误差远小于前向差分或后向差分的截断误差，#link(<num_diff:fig:approx_error>)[图 7.1] 中的实证结果也证实了这一点。

== 更高精度的有限差分
<更高精度的有限差分>
通过利用额外的函数求值，可以进一步降低截断误差。我们可以将前向差分格式推广为如下形式的公式 $ partial f \( bold(w) \) \[ bold(v) \] approx sum_(t = 0)^p a_t / delta f \( bold(w) + t delta bold(v) \) $ 其需要 $p + 1$ 次求值。为了选取 $a_t$ 并达到 $O \( delta^p \)$ 量级的截断误差，我们可以对和式中的每一项使用泰勒展开，得到 $ sum_(t = 0)^p a_t / delta f \( bold(w) + t delta bold(v) \) & = sum_(t = 0)^p a_t sum_(j = 0)^p frac(t^j delta^(j - 1), j !) partial^j f \( bold(w) \) \[ bold(v) \, dots.h \, bold(v) \] + O \( delta^p \) . $ 按导数的阶数对和式中的项进行分组，我们得到由 $p + 1$ 个系数 $a_0 \, dots.h \, a_p$ 须满足的 $p + 1$ 个方程组成的方程组，即 $ a_0 + a_1 + dots.h + a_p & = 0\
a_1 + 2 a_2 + dots.h + p a_p & = 1\
a_1 + 2^j a_2 + dots.h + p^j a_p & = 0 quad forall j in { 2 \, dots.h \, p } . $ 该方程组可以解析求解，从而导出各系数。 后向差分也可以类似地推广，只需使用 $partial f \( bold(w) \) \[ bold(v) \] approx sum_(t = 0)^p a_t / delta f \( bold(w) - t delta bold(v) \)$。 类似地，中心差分格式可以通过使用 $ partial f \( bold(w) \) \[ bold(v) \] approx sum_(t = - p)^p a_t / delta f \( bold(w) + t delta bold(v) \) \, $ 推广，以达到 $O \( delta^(2 p) \)$ 量级的截断误差。如上求解系数 $a_(- p) \, dots.h \, a_p$ 可知 $a_0 = 0$。因此，只需 $2 p$ 次求值即可。

== 高阶有限差分
<高阶有限差分>
为了近似高阶导数，我们可以采用类似的推理。 也就是说，我们可以将前向差分格式加以推广，用 $ partial^k f \( bold(w) \) \[ bold(v) \, dots.h \, bold(v) \] approx sum_(t = 0)^p a_t / delta^k f \( bold(w) + t delta bold(v) \) . $ 来近似 $k$ 阶导数。 与之前一样，我们可以对求和中的各项进行展开。为了使该近似只捕捉 $k$#super[阶]导数，我们现在要求系数 $a_t$ 满足 $ 0^j a_0 + 1^j a_1 + 2^j a_2 + dots.h + p^j a_p & = 0 quad forall j in { 0 \, dots.h \, k - 1 } .\
0^k a_0 + 1^k a_1 + 2^k a_2 + dots.h + p^k a_p & = k !\
0^j a_0 + 1^j a_1 + 2^j a_2 + dots.h + p^j a_p & = 0 quad forall j in { k + 1 \, dots.h \, p } . $ 利用由此得到的系数，我们得到阶为 $O \( delta^(p - k + 1) \)$ 的截断误差，同时需要进行 $p + 1$ 次求值。例如，当 $p = k = 2$ 时，我们可以将二阶导数近似为 $ partial^2 f \( bold(w) \) \[ bold(v) \, bold(v) \] approx frac(- \( 3 \/ 2 \) f \( bold(w) \) + 2 f \( bold(w) + delta bold(v) \) - \( 1 \/ 2 \) f \( bold(w) + 2 delta bold(v) \), delta^2) \, $ 其截断误差的阶为 $O \( delta \)$。

中心差分格式也可以类似地推广为 $ partial^k f \( bold(w) \) \[ bold(v) \, dots.h \, bold(v) \] approx sum_(t = - p)^p a_t / delta^k f \( bold(w) + t delta bold(v) \) \, $ 从而得到阶为 $O \( delta^(2 p + 2 - 2 ceil.l \( k + 1 \) \/ 2 ceil.r) \)$ 的截断误差。 例如，当 $k = 2$、$p = 1$ 时，我们得到二阶中心差分 $ partial^2 f \( bold(w) \) \[ bold(v) \, bold(v) \] approx frac(f \( bold(w) + delta bold(v) \) + f \( bold(w) - delta bold(v) \) - 2 f \( bold(w) \), delta^2) . $ 通过泰勒展开可以看到，这一次，对应于#strong[奇数阶]导数的项相互抵消，截断误差为 $O \( delta^2 \)$，同时需要 $3$ 次求值。

== 复步长导数
<复步长导数>
假设 $f$ 在 $bb(C)^P$（即 $P$ 维复数空间）上有良好的定义。 记虚数单位为 $i = sqrt(- 1)$。 那么，$f$ 的泰勒展开为 $ f \( bold(w) + \( i delta \) bold(v) \) = & f \( bold(w) \) + \( i delta \) partial f \( bold(w) \) \[ bold(v) \] + frac(\( i delta \)^2, 2) partial^2 f \( bold(w) \) \[ bold(v) \, bold(v) \]\
 & + frac(\( i delta \)^3, 3 !) partial^3 f \( bold(w) \) \[ bold(v) \, bold(v) \, bold(v) \] + dots.h\
== & f \( bold(w) \) + \( i delta \) partial f \( bold(w) \) \[ bold(v) \] - delta^2 / 2 partial^2 f \( bold(w) \) \[ bold(v) \, bold(v) \]\
 & - frac(i delta^3, 3 !) partial^3 f \( bold(w) \) \[ bold(v) \, bold(v) \, bold(v) \] + dots.h quad . $ 我们看到，实部对应于偶数次项，而虚部对应于奇数次项。 因此我们得到 $ "Re" \( f \( bold(w) + \( i delta \) bold(v) \) \) = f \( bold(w) \) + O \( delta^2 \) $ 以及 $ "Im" (frac(f \( bold(w) + \( i delta \) bold(v) \), delta)) = partial f \( bold(w) \) \[ bold(v) \] + O \( delta^2 \) . $ 这表明我们可以利用如下近似来计算方向导数： $ partial f \( bold(w) \) \[ bold(v) \] approx "Im" (frac(f \( bold(w) + \( i delta \) bold(v) \), delta)) \, $ 其中 $0 < delta lt.double 1$。 这被称为#strong[复步长导数]近似 @squire_1998@martins_2003。

与前向差分、后向差分和中心差分不同，我们看到这里只需要 #strong[一次函数调用]。对复数的函数调用的开销大约是对实数的函数调用的两倍。然而，由于不再需要对函数作差，复步长导数近似通常具有更小的舍入误差，如 #link(<num_diff:fig:approx_error>)[图 7.1] 所示。话虽如此，该方法的一个缺点是，实现函数 $f$ 的程序中所有初等运算都必须在复数上有良好的定义，例如通过重载实现。

== 复杂度
<复杂度>
我们现在从函数求值次数的角度讨论有限差分和复步长导数的计算复杂度。 为了具体起见，由于这是机器学习中最常见的情形， 我们讨论单一输出 $M = 1$ 的情形，即 我们想对函数 $f : bb(R)^P arrow.r bb(R)$ 求微分。 无论使用前向差分、后向差分还是中心差分， 计算任意方向 $bold(v)$ 上的方向导数 $partial f \( bold(w) \) \[ bold(v) \]$ 的计算复杂度都相当于两次对 $f$ 的调用。 为了计算梯度 $nabla f \( bold(w) \)$，我们可以利用（见 #link(<diff:def:gradient>)[定义 2.7]） $ \[ nabla f \( bold(w) \) \]_j = chevron.l nabla f \( bold(w) \) \, bold(e)_j chevron.r = partial f \( bold(w) \) \[ bold(e)_j \] \, $ 其中 $j in \[ P \]$。 因此，对于前向差分和后向差分， 我们需要 $P + 1$ 次函数调用来 计算梯度， 而对于中心差分则需要 $2 P$ 次函数调用。 对于复步长近似，我们需要 $P$ 次复数函数调用。 我们在 #link(<finite_diff:tab:computational_cost>)[表 7.1] 中总结了这些复杂度。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 7.1* #h(0.4em) 用有限差分和复步长导数计算函数 $f : bb(R)^P arrow.r bb(R)$ 的方向导数与梯度时，以函数求值次数衡量的计算复杂度。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 3,
    align: (left,center,center,),
    table.header([], [方向导数], [梯度],),
    table.hline(),
    [前向差分], [$2$], [$P + 1$],
    [后向差分], [$2$], [$P + 1$],
    [中心差分], [$2$], [$2 P$],
    [复步长], [$1$], [$P$],
  )]]
] <finite_diff:tab:computational_cost>

== 小结
<小结>
- 有限差分是一种仅利用函数求值来数值计算导数的简单方法。

- 中心差分比前向差分和后向差分具有更小的截断误差。 通过付出更多的函数求值次数，可以获得更小的截断误差。

- 复步长导数比中心差分具有更小的舍入误差，但要求函数及其实现程序在复数上有良好的定义。

- 然而，无论采用哪种方法， 有限差分所需的函数调用次数都与维数成正比。因此在机器学习中很少使用，因为机器学习中可能存在数百万甚至数十亿个维数。 有限差分的主要使用场景因此是： i) 低维的黑盒函数， 以及 ii) 测试目的（例如，检查梯度函数是否被正确实现）。

- 对于现代机器学习而言，主要的工具是自动微分，因为它利用了函数的组合结构。 这正是我们下一章要研究的内容。
