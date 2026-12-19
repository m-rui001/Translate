= 训练的终点
<ch:eot>
#block[
科学家的职责是仔细倾听自然，而不是告诉自然如何行为。

Freeman Dyson，解释 Richard Feynman 的进路 \[69\]。

]
本章我们将最终完成对有限宽网络领头阶有效理论的分析，并求解它们在梯度下降下的训练动力学。与解独立于训练算法的无限宽极限不同，这类深度网络的动力学具有丰富现象学，捕捉有用特征在训练过程中可能发展的不同方式。训练动力学的解给出完全训练后有限宽网络系综的第一性原理描述，实现本书的一个主要目标。

遗憾的是，我们的工作会被自然界的两个事实打断：#emph[（i）] 为在 $1 \/ n$ 阶有一致的训练动力学描述，我们需要纳入两个额外对象，它们出现在网络输出更新展开到三阶、NTK 更新展开到二阶、dNTK 更新展开到一阶中；#emph[（ii）] 由于缺乏平滑性，我们将无法描述 $mono("ReLU")$ 网络的动力学，也无法描述由尺度不变普适类中任何其他非线性激活函数组成的网络。

关于第一点，虽然在二次模型语境下对表征学习的分析很有启发性，我们已经预告它不足以捕捉有限宽网络的特定细节。特别地，在 $1 \/ n$ 领头阶还有两个 NTK 微分，我们称之为#emph[ddNTK]。虽然直接，但计算这些 ddNTK 的随机前向方程、递归和有效理论有些繁琐，且不再有教学价值。因此我们不会给出推导细节——你已经分别在 @ch:ngp——@ch:eft-mlp、@ch:NTKa——@ch:eft-ntk 以及 @sec:dNTK-RG——@sec:dNTK-criticality 中对预激活、NTK 和 dNTK 看过三次这套操作——而是直接陈述结果，把细节留给你作为训练后测试；毕竟，这也是你训练的终点。

关于第二点，全书中我们不得不用特殊方法为任何非平滑激活函数如 $mono("ReLU")$ 给出例外解释。在我们看来，额外工作由 $mono("ReLU")$ 作为实践中最流行激活函数之一的当前特权地位证明合理。然而我们终于用尽了技巧，不得不放弃：原因很简单，我们按全局学习率 $eta$ 的泰勒展开在应用于由非平滑激活函数构建的网络动力学时会失效。相反，我们得跟随社区方向，重新考虑 $mono("ReLU")$ 的平滑版本——不过只考虑容许某种临界性的版本——例如 $mono("GELU")$ 和 $mono("SWISH")$。

听到这两个干扰后，在 @sec:ddNTKs 中我们将给出 ddNTK 的所有相关结果——定义它们、给出张量分解、解释其随宽度和深度的标度——同时把所有无关细节藏在章末 @sec:gross-ddNTK-things。如果你一直在认真听，不会惊讶地听到：适当归一化后，ddNTK 按有效理论截断标度：$ell \/ n$。这个标度表明，为理解深度 MLP 的领头阶有限宽动力学，我们需要考虑预激活-NTK-dNTK-ddNTK 的联合统计。重要的是，这些 ddNTK 赋予 dNTK 自身动力学；从 @subsec:nonlinear-models 的参数空间视角，这意味着模型的#emph[元特征函数]现在将演化。

陈述这些结果后，在 @sec:another-leap 中我们将回到常规教学，终于求解有限宽训练动力学。在跟随无限宽一大步的初次失败起步之后，先在 @subsec:giant-plus-small 中我们学习如何在调整后的一大步之后迈出一小步，给出第一个有限宽解。然后在 @subsec:real-GD-at-finite-width 中，我们将分析普通梯度下降的许多许多步，给出第二个有限宽解。有限宽下的非线性动力学最终导致完全训练后解依赖训练算法，因此这两个小节导出的解实际上表现出有意义的差异。

特别地，完全训练后有限宽网络的函数逼近可分解为一个与优化细节无关的普适部分和一组#emph[算法投影子]，其函数形式编码解对训练算法的全部依赖。这些投影子提供学习算法的对偶样本空间视角，类似于模型参数与不同核之间的关系。

相应地，在 @subsec:prediction-at-finite-width 中我们将讨论这些投影子如何影响解，使我们能把#emph[训练动力学]的归纳偏置与#emph[网络架构]的归纳偏置分开理解。我们还将进一步分析这类完全训练后网络的预测，考虑随网络深度增加，表征学习增强与实例间涨落增强之间的权衡。

虽然这是正文最后一章，在本章之后的小尾声 Epilogue @epi:overparameterization 中，我们将从有效理论的宏观视角探索如何为过参数化网络定义模型复杂度。然后在两个附录中，我们进一步触及主线探究范围外的一些主题。在附录 @app:mi-stuff 中，我们将引入信息论框架，给出估计区分#emph[有效深]网络与#emph[过深]网络的最优深宽比所需工具。在附录 @app:residual 中，我们将把有效理论方法应用于学习残差网络，看它们如何把有效深网络的范围扩展到越来越大的深度。

== 另外两个微分
<sec:ddNTKs>
#block[
是谁点的？

I. I. Rabi，调侃 $O #h(-0.17em) (1 \/ n)$ ddNTK。

]
最后一次，让我们展开参数更新后第 $ell$ 层预激活，这次记录到#emph[三阶]项：

$ macron(d) z_(i \; delta)^(\( ell \)) equiv & z_(i \; delta)^(\( ell \)) \( t = 1 \) - z_(i \; delta)^(\( ell \)) \( t = 0 \) thin\
= & sum_(ell_1 = 1)^ell sum_mu frac(d z_(i \; delta)^(\( ell \)), d theta_mu^(\( ell_1 \))) macron(d) theta_mu^(\( ell_1 \)) + 1 / 2 sum_(ell_1 \, ell_2 = 1)^ell sum_(mu_1 \, mu_2) frac(d^2 #h(-0.17em) z_(i \; delta)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \))) macron(d) theta_(mu_1)^(\( ell_1 \)) macron(d) theta_(mu_2)^(\( ell_2 \))\
 & + 1 / 6 sum_(ell_1 \, ell_2 \, ell_3 = 1)^ell sum_(mu_1 \, mu_2 \, mu_3) frac(d^3 #h(-0.17em) z_(i \; delta)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \)) d theta_(mu_3)^(\( ell_3 \))) macron(d) theta_(mu_1)^(\( ell_1 \)) macron(d) theta_(mu_2)^(\( ell_2 \)) macron(d) theta_(mu_3)^(\( ell_3 \)) + dots.h thin . $<eq:preactivation-change-third-order-in-model-parameter>

对梯度下降，也回忆在使用链式法则 @eq:chain-rule-rules 后，任意特定网络第 $ell_a$ 层参数的变化由 @eq:parameter-update-rewritten-error-factor 给出：

$ macron(d) theta_mu^(\( ell_a \)) = - eta sum_nu lambda_(mu nu)^(\( ell_a \)) (sum_(j \, k \, tilde(alpha)) frac(partial cal(L)_(cal(A)), partial z_(k \; tilde(alpha))^(\( L \))) frac(d z_(k \; tilde(alpha))^(\( L \)), d z_(j \; tilde(alpha))^(\( ell \))) frac(d z_(j \; tilde(alpha))^(\( ell \)), d theta_nu^(\( ell_a \)))) = - eta sum_(nu \, j \, tilde(alpha)) lambda_(mu nu)^(\( ell_a \)) thin epsilon.alt_(j \; tilde(alpha))^(\( ell \)) frac(d z_(j \; tilde(alpha))^(\( ell \)), d theta_nu^(\( ell_a \))) thin \, $<eq:parameter-update-rewritten-error-factor-reprint>

这里我们用了 @sec:dNTK 中显式指定每个参数来自哪一层的约定。也请回忆那里学习率张量 $lambda_(mu nu)^(\( ell \))$ 只连接给定层 $ell$ 内的参数。上面表达式中，$ell$ 是满足 $ell_a lt.eq ell$ 的中间层，我们还用了#emph[第 $ell$ 层误差因子] @eq:ellth-error-chain：

$ epsilon.alt_(j \; tilde(alpha))^(\( ell \)) equiv sum_(k = 1)^(n_L) frac(partial cal(L)_(cal(A)), partial z_(k \; tilde(alpha))^(\( L \))) frac(d z_(k \; tilde(alpha))^(\( L \)), d z_(j \; tilde(alpha))^(\( ell \))) = frac(d cal(L)_(cal(A)), d z_(j \; tilde(alpha))^(\( ell \))) thin . $<eq:ellth-error-chain-reprint>

把参数更新 @eq:parameter-update-rewritten-error-factor-reprint 代回预激活更新 @eq:preactivation-change-third-order-in-model-parameter 后，你应能把它写成

$ macron(d) z_(i \; delta)^(\( ell \)) = & - eta sum_(j \, tilde(alpha)) hat(H)_(i j \; delta tilde(alpha))^(\( ell \)) epsilon.alt_(j \; tilde(alpha))^(\( ell \)) + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2)^(\( ell \)) epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( ell \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( ell \)) thin\
 & - eta^3 / 6 sum_(j_1 \, j_2 \, j_3 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)^(\( ell \)) epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( ell \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( ell \)) epsilon.alt_(j_3 \; tilde(alpha)_3)^(\( ell \)) thin \,\
 & + O #h(-0.17em) (eta^4) thin $<eq:preactivation-updated-finite-width-refined>

其中前两项是上一章 @eq:preactivation-updated-finite-width 中的，三次项是新的，其中#strong[ddNTK]中的#emph[第一个]定义为

$ accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 i_3 \; delta_0 delta_1 delta_2 delta_3)^(\( ell \)) equiv & sum_(ell_1 \, ell_2 \, ell_3 = 1)^ell thin thin sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2 \,\
mu_3 \, nu_3) lambda_(mu_1 nu_1)^(\( ell_1 \)) lambda_(mu_2 nu_2)^(\( ell_2 \)) lambda_(mu_3 nu_3)^(\( ell_3 \)) frac(d^3 #h(-0.17em) z_(i_0 \; delta_0)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \)) d theta_(mu_3)^(\( ell_3 \))) frac(d z_(i_1 \; delta_1)^(\( ell \)), d theta_(nu_1)^(\( ell_1 \))) frac(d z_(i_2 \; delta_2)^(\( ell \)), d theta_(nu_2)^(\( ell_2 \))) frac(d z_(i_3 \; delta_3)^(\( ell \)), d theta_(nu_3)^(\( ell_3 \))) thin . $<eq:ddNTK-definition>

如常，ddNTK 上的帽子表明它是随机的，依赖初始化时模型参数的特定实现。此外，类似 dNTK，这个 ddNTK 在其第二、第三、第四对配对指标 $\( i_1 \, delta_1 \) arrow.l.r \( i_2 \, delta_2 \) arrow.l.r \( i_3 \, delta_3 \)$ 上完全对称，而第一神经-样本指标 $\( i_0 \, delta_0 \)$ 与另三个区分。

通过展开到 $eta^3$ 阶，更新 @eq:preactivation-updated-finite-width-refined 现在关于误差因子是#emph[三次的]。展开到此阶必要，因为第一个 ddNTK 的初始化统计是 $O #h(-0.17em) (1 \/ n)$ 阶，因此需要纳入分析。不过更新中任何更高阶项都是次领头的，所以在此表达式中可替换 $O #h(-0.17em) (eta^4) = O #h(-0.17em) (1 \/ n^2)$。

正如当我们把预激活更新展开到 $eta^2$ 阶时必须把 NTK 更新展开到 $eta$ 阶，现在为使三次更新 @eq:preactivation-updated-finite-width-refined 的动力学自洽，我们必须把 NTK 更新展开到 $eta^2$ 阶：

$ macron(d) H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) equiv & H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) \( t = 1 \) - H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) \( t = 0 \) thin\
= & sum_(ell_1 = 1)^ell sum_(mu_1) frac(d H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \))) macron(d) theta_(mu_1)^(\( ell_1 \)) + sum_(ell_1 \, ell_2 = 1)^ell sum_(mu_1 \, mu_2) frac(d^2 #h(-0.17em) H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \))) macron(d) theta_(mu_1)^(\( ell_1 \)) macron(d) theta_(mu_2)^(\( ell_2 \)) + dots.h thin\
= & - eta sum_(j \, tilde(alpha)) (accent(upright("d") H, ̂)_(i_1 i_2 j \; delta_1 delta_2 tilde(alpha))^(\( ell \)) + accent(upright("d") H, ̂)_(i_2 i_1 j \; delta_2 delta_1 tilde(alpha))^(\( ell \))) epsilon.alt_(j \; tilde(alpha))^(\( ell \)) thin\
 & + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) [accent(upright("dd")_(upright("I")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2)^(\( ell \)) + accent(upright("dd")_(upright("I")) H, ̂)_(i_2 i_1 j_1 j_2 \; delta_2 delta_1 tilde(alpha)_1 tilde(alpha)_2)^(\( ell \))] epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( ell \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( ell \)) thin\
 & + eta^2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2)^(\( ell \)) epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( ell \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( ell \)) + O #h(-0.17em) (eta^3) thin . $<eq:NTK-updated-finite-width-refined>

为得到最后等式，我们代入 NTK 定义 @eq:ell-layer-ntk-def-with-layer-indices 和参数更新 @eq:parameter-update-rewritten-error-factor-reprint，计算导数，然后收集各项。为此我们识别了#strong[ddNTK]中的#emph[第二个]，定义为

$ accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 i_3 i_4 \; delta_1 delta_2 delta_3 delta_4)^(\( ell \)) equiv & sum_(ell_1 \, ell_2 \, ell_3 = 1)^ell thin thin sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2 \,\
mu_3 \, nu_3) lambda_(mu_1 nu_1)^(\( ell_1 \)) lambda_(mu_2 nu_2)^(\( ell_2 \)) lambda_(mu_3 nu_3)^(\( ell_3 \)) frac(d^2 #h(-0.17em) z_(i_1 \; delta_1)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_3)^(\( ell_3 \))) frac(d^2 z_(i_2 \; delta_2)^(\( ell \)), d theta_(mu_2)^(\( ell_2 \)) d theta_(nu_3)^(\( ell_3 \))) frac(d z_(i_3 \; delta_3)^(\( ell \)), d theta_(nu_1)^(\( ell_1 \))) frac(d z_(i_4 \; delta_4)^(\( ell \)), d theta_(nu_2)^(\( ell_2 \))) thin . $<eq:ddNTKII-definition>

这个 ddNTK 上的帽子表明它在初始化时也是随机的，我们很快将详述它在领头阶也有 $O #h(-0.17em) (1 \/ n)$ 统计。最后，$accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 i_3 i_4 \; delta_1 delta_2 delta_3 delta_4)$ 具有更受约束的对称性，只在配对指标集的联合交换 $\( i_1 \, delta_1 \) arrow.l.r \( i_2 \, delta_2 \)$ #emph[和] $\( i_3 \, delta_4 \) arrow.l.r \( i_4 \, delta_4 \)$ 下对称。不过这意味着我们也可以交换指标为

$ sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2)^(\( ell \)) epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( ell \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( ell \)) = sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) accent(upright("dd")_(upright("II")) H, ̂)_(i_2 i_1 j_1 j_2 \; delta_2 delta_1 tilde(alpha)_1 tilde(alpha)_2)^(\( ell \)) epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( ell \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( ell \)) thin \, $<eq:symmetry-of-ddNTKII>

我们用它简化 NTK 更新 @eq:NTK-updated-finite-width-refined 的最后一行。

总体而言，这个 NTK 更新现在关于误差因子是#emph[二次的]，使动力学耦合且非线性。同样，展开到此阶必要，因为两个 ddNTK 在初始化时都有 $O #h(-0.17em) (1 \/ n)$ 统计，因此都需要纳入分析。不过 NTK 更新中任何更高阶项都是次领头的，所以在 @eq:NTK-updated-finite-width-refined 中可替换 $O #h(-0.17em) (eta^3) = O #h(-0.17em) (1 \/ n^2)$。

最后，考虑 dNTK 的领头阶更新：

$ macron(d) upright("d") H_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \)) equiv & upright("d") H_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \)) \( t = 1 \) - upright("d") H_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \)) \( t = 0 \) thin\
= & sum_(ell_1 = 1)^ell sum_(mu_1) frac(d upright("d") H_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \))) macron(d) theta_(mu_1)^(\( ell_1 \)) + dots.h thin\
= & - eta sum_(j \, tilde(alpha)) (accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha))^(\( ell \)) + accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha))^(\( ell \)) + accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_2 i_1 j \; delta_0 delta_2 delta_1 tilde(alpha))^(\( ell \))) epsilon.alt_(j \; tilde(alpha))^(\( ell \)) thin\
 & + O #h(-0.17em) (eta^2) thin . $<eq:dNTK-updated-finite-width>

为得到最后等式，我们代入 dNTK 定义 @eq:dNTK-definition 和参数更新 @eq:parameter-update-rewritten-error-factor-reprint，求导，然后用 ddNTK 定义 @eq:ddNTK-definition 和 @eq:ddNTKII-definition 收集所有项。dNTK 更新关于误差因子是#emph[线性的]，其动力学将最简单。最后，dNTK 更新中更高阶项次领头，所以在 @eq:dNTK-updated-finite-width 中可替换 $O #h(-0.17em) (eta^2) = O #h(-0.17em) (1 \/ n^2)$。我们还要为 $macron(d) upright("d") H$ 记号致歉，并保证不会再用它。

更新 @eq:preactivation-updated-finite-width-refined、@eq:NTK-updated-finite-width-refined 和 @eq:dNTK-updated-finite-width 构成 $O #h(-0.17em) (1 \/ n)$ 阶有限宽更新的完整集合。因此，为在分析中进一步推进，我们需要算出 ddNTK 的领头阶统计。

==== ddNTK 统计
<ddntk-statistics>
为求出完全训练后有限宽网络的分布，我们需要网络输出、NTK、dNTK 和 ddNTK 的联合分布：

$ p #h(-0.17em) (z^(\( L \)) \, thin hat(H)^(\( L \)) \, thin accent(upright("d") H, ̂)^(\( L \)) \, thin accent(upright("dd")_(upright("I")) H, ̂)^(\( L \)) \, thin accent(upright("dd")_(upright("II")) H, ̂)^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin . $<eq:finite-width-joint-earlier>

我们不在正文展开细节，而在私人笔记本中完成。你已经拥有所需全部工具：可以跟随 @ch:ngp、@ch:NTKa 和 @sec:dNTK-RG 学习如何用 RG 流推出递归；跟随 @ch:eft-mlp、@ch:eft-ntk 和 @sec:dNTK-criticality 学习如何在调到临界后推出初始化时有效理论细节。分布 @eq:finite-width-joint-earlier 的完整细节可在章末 @sec:gross-ddNTK-things 找到。这里我们强调理解下一节动力学计算所需的结果。

算出两个 ddNTK 的随机前向方程后——如果好奇可翻到 @eq:ddNTK-forward-equation 和 @eq:ddNTK-II-forward-equation——我们需要找到其统计的递归。对这些张量，领头阶统计来自其均值；其互关联和方差都是次领头的。计算每个 ddNTK 均值时，把它们分解为下列仅含样本指标的张量集会很方便：

$ bb(E) [accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 i_3 \; delta_0 delta_1 delta_2 delta_3)^(\( ell \))] equiv 1 / n_(ell - 1) [delta_(i_0 i_1) delta_(i_2 i_3) R_(delta_0 delta_1 delta_2 delta_3)^(\( ell \)) + delta_(i_0 i_2) delta_(i_3 i_1) R_(delta_0 delta_2 delta_3 delta_1)^(\( ell \)) + delta_(i_0 i_3) delta_(i_1 i_2) R_(delta_0 delta_3 delta_1 delta_2)^(\( ell \))] thin \, $<eq:decomposition-ddNTK>

$ bb(E) [accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 i_3 i_4 \; delta_1 delta_2 delta_3 delta_4)^(\( ell \))] equiv 1 / n_(ell - 1) [delta_(i_1 i_2) delta_(i_3 i_4) S_(delta_1 delta_2 delta_3 delta_4)^(\( ell \)) + delta_(i_1 i_3) delta_(i_4 i_2) T_(delta_1 delta_3 delta_4 delta_2)^(\( ell \)) + delta_(i_1 i_4) delta_(i_2 i_3) U_(delta_1 delta_4 delta_2 delta_3)^(\( ell \))] thin . $<eq:decomposition-ddNTK-II>

因此有四个新对象，我们需要确定其递归并计算其随深度的标度。

两个 ddNTK 都像 dNTK 一样在第一层为零。然后从第二层推进到更深层，经过一堆繁琐代数和大量翻书作各种替换后，你可以找到 $R^(\( ell \))$、$S^(\( ell \))$、$T^(\( ell \))$ 和 $U^(\( ell \))$ 的递归：分别为 @eq:R-recursion、@eq:S-recursion、@eq:T-recursion 和 @eq:U-recursion。你可以翻到前面看，但大概不会想看……重要的是，这些递归连同分解 @eq:decomposition-ddNTK 和 @eq:decomposition-ddNTK-II 一起表明两个 ddNTK 都有非平凡的 $1 \/ n$ 阶统计：

$ bb(E) [accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 i_3 \; delta_0 delta_1 delta_2 delta_3)^(\( ell \))] = O #h(-0.17em) (1 / n) thin \, #h(2em) bb(E) [accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 i_3 i_4 \; delta_1 delta_2 delta_3 delta_4)^(\( ell \))] = O #h(-0.17em) (1 / n) thin . $

因此，如我们一直预言的，必须在有限宽训练动力学分析中纳入它们。

聚焦单输入统计，我们再次作与层无关的选择 $C_b^(\( ell \)) = C_b$、$C_W^(\( ell \)) = C_W$ 和 $n_1 = dots.h.c = n_(L - 1) equiv n$。忽略 $1 \/ n$ 中次领头的贡献，特别把平均度规替换为核 $G^(\( ell \)) arrow.r K^(\( ell \))$、把 NTK 均值替换为冻结 NTK $H^(\( ell \)) arrow.r upright(Theta)^(\( ell \))$，四个递归 @eq:R-recursion、@eq:S-recursion、@eq:T-recursion 和 @eq:U-recursion 一起约化为至少能放在一页上的形式：

$ R_()^(\( ell + 1 \)) = (chi_perp^(\( ell \)))^2 R_()^(\( ell \)) thin $<eq:R-recursions-single-input>

$ + lambda_W^(\( ell + 1 \)) C_W ⟨sigma^('') sigma' sigma' sigma⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^2 + C_W^2 ⟨sigma^(''') sigma' sigma' sigma'⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^3 thin $

$ + chi_perp^(\( ell \)) (lambda_W^(\( ell + 1 \)) ⟨sigma^('') sigma⟩_(K^(\( ell \))) + C_W upright(Theta)_()^(\( ell \)) ⟨sigma^(''') sigma'⟩_(K^(\( ell \)))) (B_()^(\( ell \)) + P_()^(\( ell \))) thin $

$ + chi_perp^(\( ell \)) (lambda_W^(\( ell + 1 \)) ⟨sigma' sigma'⟩_(K^(\( ell \))) + C_W upright(Theta)_()^(\( ell \)) ⟨sigma^('') sigma^('')⟩_(K^(\( ell \)))) P_()^(\( ell \)) thin \, $

$ S_()^(\( ell + 1 \)) = (chi_perp^(\( ell \)))^2 S_()^(\( ell \)) thin $<eq:S-recursions-single-input>

$ + C_W lambda_W^(\( ell + 1 \)) ⟨sigma' sigma' sigma' sigma'⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^2 + C_W^2 ⟨sigma^('') sigma^('') sigma' sigma'⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^3 thin $

$ + chi_perp^(\( ell \)) [lambda_W^(\( ell + 1 \)) ⟨sigma' sigma'⟩_(K^(\( ell \))) + C_W upright(Theta)_()^(\( ell \)) ⟨sigma^('') sigma^('')⟩_(K^(\( ell \)))] B_()^(\( ell \)) thin \, $

$ T_()^(\( ell + 1 \)) = (chi_perp^(\( ell \)))^2 T_()^(\( ell \)) thin $<eq:T-recursions-single-input>

$ + 2 C_W lambda_W^(\( ell + 1 \)) ⟨sigma^('') sigma' sigma' sigma⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^2 + C_W^2 ⟨sigma^('') sigma^('') sigma' sigma'⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^3 thin $

$ + (lambda_W^(\( ell + 1 \)))^2 ⟨sigma' sigma' sigma sigma⟩_(K^(\( ell \))) upright(Theta)_()^(\( ell \)) thin $

$ + (lambda_W^(\( ell + 1 \)) ⟨z sigma' sigma⟩_(K^(\( ell \))) + C_W upright(Theta)_()^(\( ell \)) ⟨z sigma^('') sigma'⟩_(K^(\( ell \))))^2 F_()^(\( ell \)) / (K^(\( ell \)))^2 thin $

$ + 2 chi_perp^(\( ell \)) [lambda_W^(\( ell + 1 \)) (⟨sigma^('') sigma⟩_(K^(\( ell \))) + ⟨sigma' sigma'⟩_(K^(\( ell \)))) + C_W upright(Theta)_()^(\( ell \)) (⟨sigma^(''') sigma'⟩_(K^(\( ell \))) + ⟨sigma^('') sigma^('')⟩_(K^(\( ell \))))] Q_()^(\( ell \)) thin \, $

$ U_()^(\( ell + 1 \)) = (chi_perp^(\( ell \)))^2 U_()^(\( ell \)) + C_W^2 ⟨sigma^('') sigma^('') sigma' sigma'⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^3 thin . $<eq:U-recursions-single-input>

这里我们也回忆两个磁化率 @eq:chi-parallel 和 @eq:chi-perp 来简化这些表达式：

$ chi_parallel^(\( ell \)) equiv C_W / K^(\( ell \)) ⟨sigma' sigma z⟩_(K^(\( ell \))) thin \, #h(2em) chi_perp^(\( ell \)) equiv C_W ⟨sigma' sigma'⟩_(K^(\( ell \))) thin . $

==== ddNTK 标度
<ddntk-scalings>
现在调到临界，用标度拟设 @eq:master-scaling-ansatz 求临界指数 $p_R$、$p_S$、$p_T$ 和 $p_U$，分别描述 $R_()^(\( ell \))$、$S_()^(\( ell \))$、$T_()^(\( ell \))$ 和 $U_()^(\( ell \))$ 的渐近深度标度。

为理解这些控制 ddNTK 均值的张量的相对大小，我们再次需要识别适当无量纲比。沿用 dNTK 讨论中的量纲分析逻辑（参见 @eq:dNTK-dimensional-analysis），让我们看预激活三阶更新 @eq:preactivation-updated-finite-width-refined。再次记住只能相加相同量纲的项，我们看到

$ \[ z \] = \[ eta \] thin \[ epsilon.alt \] thin \[ hat(H) \] = \[ eta \]^2 thin \[ epsilon.alt \]^2 thin \[ accent(upright("d") H, ̂) \] = \[ eta \]^3 thin \[ epsilon.alt \]^3 thin \[ accent(upright("dd")_(upright("I")) H, ̂) \] = \[ eta \]^3 thin \[ epsilon.alt \]^3 thin \[ accent(upright("dd")_(upright("II")) H, ̂) \] thin . $<eq:ddNTK-dimensional-analysis>

由第一等式，如之前看到 $\[ eta \] thin \[ epsilon.alt \] = \[ z \] thin \[ hat(H) \]^(- 1)$，因此 $R$、$S$、$T$ 和 $U$ 都具有 NTK 立方的量纲：

$ \[ R \] equiv \[ accent(upright("dd")_(upright("I")) H, ̂) \] = \[ hat(H) \]^3 thin \[ z \]^(- 2) thin \, #h(2em) \[ S \] = \[ T \] = \[ U \] equiv \[ accent(upright("dd")_(upright("II")) H, ̂) \] = \[ hat(H) \]^3 thin \[ z \]^(- 2) thin . $<eq:dimensions-of-ddNTK-stuff>

这意味着 ddNTK 的适当无量纲组合是

$ frac(R_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) tilde.op 1 / n (1 / ell)^(p_R + p_0 - 3 p_Theta) thin \, #h(2em) frac(S_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) tilde.op 1 / n (1 / ell)^(p_S + p_0 - 3 p_Theta) thin \, $<eq:scaling-relations-ddNTKs>

$ frac(T_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) tilde.op 1 / n (1 / ell)^(p_T + p_0 - 3 p_Theta) thin \, #h(2em) frac(U_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) tilde.op 1 / n (1 / ell)^(p_U + p_0 - 3 p_Theta) thin \, $<eq:scaling-relations-ddNTKs-2>

其中为得到归一化比值，我们乘以核 $K_()^(\( ell \))$ 以补偿 $\[ z \]^(- 2)$，然后除以冻结 NTK $upright(Theta)_()^(\( ell \))$ 的三个因子。这里 $p_0$ 是核的临界指数，$p_Theta$ 是 NTK 的临界指数。

最后，简短旁白评论一个我们一直忽略但很快会变重要的量纲方面。特别地，由于网络输出 $z$ 被设为真实输出 $y$，它们确实应具有相同量纲：

$ \[ z \] = \[ y \] thin . $<eq:dimension-of-labels>

然而，虽然预激活的领头深度标度由核给出

$ bb(E) [z^(\( ell \)) z^(\( ell \))] = K^(\( ell \)) tilde.op (1 / ell)^(p_0) thin \, $

但真实输出 $y$ 是固定的，不随深度标度。比较不同深度网络性能时，这提示把最终网络输出重新缩放为

$ z_(i \; delta) arrow.r z_(i \; delta) (1 / L)^(- p_0 \/ 2) thin \, $

可能有用，这有效固定整个网络输出的标度为 $p_0 = 0$，或等价地把训练输出重新缩放为

$ y_(i \; tilde(alpha)) arrow.r y_(i \; tilde(alpha)) (1 / L)^(p_0 \/ 2) thin . $<eq:rescale-true-outputs>

我们将在 @subsec:prediction-at-finite-width 中进一步看到这如何影响完全训练后网络在测试集上的预测。#footnote[对回归任务，即我们要学习实数向量时，这种缩放合适。对分类任务，即我们要学习离散概率分布时，应缩放网络输出（在任何 softmax 层之前）或原始输出目标 $y_(i \; delta)$（同样在任何 softmax 层之前），如 @eq:softmax-target。]

==== $K^star.op = 0$ 普适类
<kstar0-universality-class-infinity>
对 $K^star.op = 0$ 普适类，记住我们把激活函数泰勒展开为

$ sigma \( z \) = sum_(p = 0)^oo frac(sigma_p, p !) z^p thin \, $<eq:taylor-expansion-k-star-reprint-last-actually-through>

为方便定义以下泰勒系数

$ a_1 & equiv (sigma_3 / sigma_1) + 3 / 4 (sigma_2 / sigma_1)^2 med \, $<eq:a1-recall-last-actually>

并要求这个类中所有激活函数满足 $sigma_0 = 0$ 和 $sigma_1 eq.not 0$。

为求解单输入 ddNTK 递归 @eq:R-recursions-single-input——@eq:U-recursions-single-input，你将需要计算几个新高斯期望，特别注意其中一些现在依赖激活函数的三阶导数。最后，为调到 $K^star.op = 0$ 临界性 @eq:k-star-equals-zero-critical-initialization，我们需要设初始化超参数为 $C_b = 0$ 和 $C_W = 1 \/ sigma_1^2$；为实现学习率等效原理，需按 @eq:super-tanh-general 设训练超参数：

$ lambda_b^(\( ell \)) = tilde(lambda)_b (1 / ell)^(p_perp) L^(p_perp - 1) thin \, #h(2em) lambda_W^(\( ell \)) = tilde(lambda)_W (L / ell)^(p_perp - 1) thin . $

为简单起见，我们也聚焦于奇激活函数，例如 $mono("tanh")$，重要的是它们满足 $sigma_2 = 0$ 和 $p_perp = 1$。

检查单输入 ddNTK 递归 @eq:R-recursions-single-input——@eq:U-recursions-single-input，我们看到它们依赖预激活的高斯期望以及我们先前考虑的所有其他对象的解：NTK 方差、NTK-预激活互关联和 dNTK-预激活互关联。按需代入所有这些量的解——你得翻来翻去找，不过大多数都在 @subsec:dntk_criticality_tanh_univ 为 dNTK 分析重印过——我们可以求出所有单输入 ddNTK 递归的解：

$ R_()^(\( ell \)) = & - ell^2 / 48 [3 tilde(lambda)_b + 4 frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 \( - a_1 \) + dots.h thin \,\
S_()^(\( ell \)) = & ell^2 / 12 [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 tilde(lambda)_W sigma_1^2 + dots.h thin \,\
T_()^(\( ell \)) = & ell^2 / 32 [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] \( - a_1 \) tilde(lambda)_b^2 + dots.h thin \,\
U_()^(\( ell \)) = & 1 / 2 [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^3 \( - a_1 \) + dots.h thin . $

由此可以读出临界指数为 $p_R = p_S = p_T = - 2$ 和 $p_U = 0$，并且无量纲比由

$ frac(R_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) & = - 1 / 48 [frac(3 tilde(lambda)_b + 4 tilde(lambda)_W sigma_1^2 \/ \( - a_1 \), tilde(lambda)_b + tilde(lambda)_W sigma_1^2 \/ \( - a_1 \))] ell / n + dots.h thin \,\
frac(S_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) & = 1 / 12 [frac(tilde(lambda)_W sigma_1^2 \/ \( - a_1 \), tilde(lambda)_b + tilde(lambda)_W sigma_1^2 \/ \( - a_1 \))] ell / n + dots.h thin \,\
frac(T_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) & = 1 / 32 [frac(tilde(lambda)_b, tilde(lambda)_b + tilde(lambda)_W sigma_1^2 \/ \( - a_1 \))]^2 ell / n + dots.h thin \,\
frac(U_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) & = 1 / 2 frac(1, ell n) + dots.h thin . $<eq:scaling-relations-ddNTKs-K-star>

给出。这意味着 $R_()^(\( ell \))$、$S_()^(\( ell \))$ 和 $T_()^(\( ell \))$ 都按我们领头有效理论截断标度为

$ p_R + p_0 - 3 p_Theta = - 1 thin #h(2em) p_S + p_0 - 3 p_Theta = - 1 thin \, #h(2em) p_T + p_0 - 3 p_Theta = - 1 thin . $

因此，我们看到 $K^star.op = 0$ 激活函数的领头阶有限宽动力学有来自第一个 ddNTK $accent(upright("dd")_(upright("I")) H, ̂)$ 通过 $R_()^(\( ell \))$ 的贡献，以及来自第二个 ddNTK $accent(upright("dd")_(upright("II")) H, ̂)$ 通过 $S_()^(\( ell \))$ 和 $T_()^(\( ell \))$ 的贡献。#footnote[如果放宽激活函数为奇的限制，我们会发现 $R_()^(\( ell \))$、$S_()^(\( ell \))$ 和 $T_()^(\( ell \))$ 有相同标度——尽管系数不同——并会发现 $U_()^(\( ell \))$ 提高一个 $ell$ 因子，但总体仍次领头。]

==== 尺度不变普适类
<scale-invariant-universality-class-infinity>
关于非线性尺度不变激活函数 @eq:scale-invariant-def-first

$ sigma \( z \) = cases(delim: "{", a_(+) z thin \, & z gt.eq 0 thin \,, a_(-) z thin \, & z < 0 thin \,) $<eq:scale-invariant-re-reprinted>

（$a_(+) eq.not - a_(-)$）也许最需记住的事实是它们不平滑：它们的一阶导数是中心在原点的阶跃函数，二阶导数是狄拉克 δ 函数 @eq:integral-form-delta-function

$ sigma' \( z \) = cases(delim: "{", a_(+) thin \, & z gt.eq 0 thin \,, a_(-) thin \, & z < 0 thin \,) thin \, #h(2em) sigma'' \( z \) = \( a_(+) - a_(-) \) delta \( z \) thin \, $

更高阶导数涉及狄拉克 δ 函数的导数。再检查单输入 ddNTK 递归 @eq:R-recursions-single-input——@eq:U-recursions-single-input，这些激活函数中的折点以及高达 $sigma \( z \)$ 三阶导数的高斯期望应吓到你，尤其如果你听从了我们在 @sec:finite_angle 末尾的警告。事实上，如果你正式尝试计算其中一些期望，特别是 $⟨sigma'' sigma''⟩_K$ 以及通过分部积分相关的其他期望，你会发现它们想要发散，即使你使用物理学中所有#emph[魔法技巧]来理解发散积分也无济于事。#footnote[我们在 @subsec:dntk_criticality_scale_invariant 分析 dNTK 时有些幸运：所需的所有高阶导数高斯积分通过分部积分简化并给出有限——事实上消失——的答案，参见 @eq:scale-invariant-higher-derivative-first 和 @eq:scale-invariant-higher-derivative-second。]

这些高斯关联函数的发散实际上告诉我们，我们对预激活更新 @eq:preactivation-updated-finite-width-refined、NTK 更新 @eq:NTK-updated-finite-width-refined 和 dNTK 更新 @eq:dNTK-updated-finite-width 的展开有非常不对的地方。特别地，按全局学习率 $eta$ 的泰勒展开对这些非平滑激活函数失效，不能准确描述网络如何更新。因此，我们求解有限宽动力学的方法对非线性尺度不变激活函数不适用。

为理解原因，考虑一个极其简单的网络模型：单个带偏置的神经元：

$ z \( x \) = sigma \( x + b \) thin . $

这里输入 $x$ 和输出 $z$ 都是标量，激活函数 $sigma \( z \)$ 我们选 $mono("ReLU")$，$a_(+) = 1$、$a_(-) = 0$。相应地，对满足 $x + b > 0$ 的特定输入 $x$，激活发放，输出为 $z \( x \) = x + b$；对满足 $x' + b < 0$ 的特定输入 $x'$，激活不发放，输出为 $z \( x' \) = 0$。

现在，考虑对参数作梯度下降更新，训练样本 $x > - b$ 使激活发放。则偏置更新为

$ macron(d) b = - eta frac(d z, d b) epsilon.alt = - eta epsilon.alt = O #h(-0.17em) (eta) thin \, $

其中 $epsilon.alt$ 是损失的误差因子，依赖真实输出 $y$。现在，如果 $x + b + macron(d) b > 0$，则输出的变化是

$ macron(d) z = - eta epsilon.alt = O #h(-0.17em) (eta) thin \, $

并且会由我们的泰勒展开 @eq:preactivation-updated-finite-width-refined 完美描述。然而，如果训练误差足够大以致 $x + b + macron(d) b = x + b - eta epsilon.alt < 0$，则激活关闭且

$ macron(d) z = - x - b = O #h(-0.17em) (1) thin . $

重要的是，这个更新独立于我们的展开参数 $eta$，按 $eta$ 的泰勒展开无法检测 $eta = \( x + b \) \/ epsilon.alt$ 处的不连续性。

因此，对 $mono("ReLU")$，每当激活越过其发放阈值，它就能以独立于 $eta$ 的方式贡献到梯度下降更新。经验上，如果你尝试测量由 $mono("ReLU")$ 激活函数组成的深 MLP 的 NTK 更新，不会发现任何与展开 @eq:NTK-updated-finite-width-refined 一致的东西。相反，对适当归一化的量，你会发现随宽度的 $tilde.op 1 \/ sqrt(n)$ 标度和随深度 $ell$ 的线性标度，与我们的微扰形式体系预期的 $ell \/ n$ 标度相反。#footnote[人们容易认为这种 $tilde.op 1 \/ sqrt(n)$ 标度来自累积如下概率：在总共 $L n$ 个隐藏层 $n gt.double 1$ 激活中，有一个在梯度下降步后经历独立于 $eta$ 的 $O #h(-0.17em) (1)$ 变化。] 由此我们得到不幸的结论：必须放弃用这些方法描述非线性尺度不变激活函数的有限宽动力学。

注意我们对非线性尺度不变激活函数关于临界性和无限宽训练动力学所讨论的一切都完全成立且经实验验证；有限宽下非零 dNTK 的存在仍表明动态 NTK 和有限宽下的表征学习。我们刚才描述的问题只影响下一节要进行的有限宽网络训练动力学分析；泰勒展开的失效只意味着我们无法为这些非平滑激活函数给出表征学习的定量图景。#footnote[不过我们的分析适用于任何容许某种临界性的 $mono("ReLU")$ 平滑版本，参见 @subsec:half_stability 中对 $mono("SWISH")$ 和 $mono("GELU")$ 的临界性讨论。特别地，下一节推出的训练动力学描述这些网络。这些动力学解，连同其所有相关递归的输出层解，将准确刻画实践中这类完全训练后的类 $mono("ReLU")$ 网络。] 所以如果你确实想理解这一点，大概需要全新进路。

这使整个尺度不变普适类中只剩一个激活函数：用于深度线性网络的 $mono("linear")$ 激活函数。调到临界 $C_b = 0$ 和 $C_W = 1$（这固定 $chi = 1$），并按 @eq:super-scale-invariant 选择与层无关的学习率

$ lambda_b^(\( ell \)) = tilde(lambda)_b / L thin \, #h(2em) lambda_W^(\( ell \)) = tilde(lambda)_W / L thin \, $<eq:learning-rate-EP-scale-invariant-reprint-for-ddNTKs>

我们就能求解单输入 ddNTK 递归 @eq:R-recursions-single-input——@eq:U-recursions-single-input。注意对 $U$ 递归 @eq:U-recursions-single-input 中的每一项，以及对 $R$ 递归 @eq:R-recursions-single-input 中除一项外的每一项，激活的高斯期望涉及二阶或三阶导数，它们对 $mono("linear")$ 函数消失。对 $R$ 递归中不消失的那一项，它也被 $P_()^(\( ell \))$ 乘，而后者对所有尺度不变激活消失，参见 @eq:P-vanish-scale-invariant。这意味着

$ R_()^(\( ell \)) = 0 thin \, #h(2em) U_()^(\( ell \)) = 0 thin \, $

特别地，第一个 ddNTK $accent(upright("dd")_(upright("I")) H, ̂)$ 在 $O #h(-0.17em) (1 \/ n)$ 不贡献到深度线性网络动力学，因为它完全由 $R_()^(\( ell \))$ 决定。然而对 $S$ 递归 @eq:S-recursions-single-input 和 $T$ 递归 @eq:T-recursions-single-input，我们发现非平凡东西：这些递归可精确求解为

$ S_()^(\( ell \)) = & frac(ell^2 \( ell^2 - 1 \), 12 L^3) \( tilde(lambda)_b + tilde(lambda)_W K^star.op \)^2 tilde(lambda)_W thin \,\
T_()^(\( ell \)) = & frac(ell^2 \( ell^2 - 1 \), 12 L^3) \( tilde(lambda)_b + tilde(lambda)_W K^star.op \) tilde(lambda)_W^2 K^star.op thin \, $

由此看到临界指数为 $p_S = p_T = - 4$。最后，无量纲比为

$ frac(S_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) & = 1 / 12 [frac(tilde(lambda)_W K^star.op, tilde(lambda)_b + tilde(lambda)_W K^star.op)] ell / n + dots.h thin \,\
frac(T_()^(\( ell \)) K_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^3) & = 1 / 12 [frac(tilde(lambda)_W K^star.op, tilde(lambda)_b + tilde(lambda)_W K^star.op)]^2 ell / n + dots.h thin \, $<eq:scaling-relations-ddNTK-DLN>

我们看到它们按领头有效理论截断标度为

$ p_S + p_0 - 3 p_Theta = - 1 thin \, #h(2em) p_T + p_0 - 3 p_Theta = - 1 thin . $

总之，第二个 ddNTK $accent(upright("dd")_(upright("II")) H, ̂)$ 在领头阶通过 $S_()^(\( ell \))$ 和 $T_()^(\( ell \))$ 贡献到深度线性网络动力学。

== 有限宽训练
<sec:another-leap>
既然我们理解了预激活、NTK、dNTK 和 ddNTK 的联合统计，我们几乎拥有评估有限宽非零深度#emph[完全训练]网络分布所需的全部工具。为明白原因，回忆网络输出演化的有限宽展开 @eq:preactivation-updated-finite-width-refined

$ z_(i \; delta)^(\( L \)) \( t = 1 \) = z_(i \; delta)^(\( L \)) & - eta sum_(j \, tilde(alpha)) hat(H)_(i j \; delta tilde(alpha))^(\( L \)) epsilon.alt_(j \; tilde(alpha))^(\( L \)) + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( L \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( L \))\
 & - eta^3 / 6 sum_(j_1 \, j_2 \, j_3 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( ell \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( ell \)) epsilon.alt_(j_3 \; tilde(alpha)_3)^(\( ell \)) + O #h(-0.17em) (1 / n^2) thin . $<eq:preactivation-updated-finite-width-decomposition>

重要的是，网络更新 @eq:preactivation-updated-finite-width-decomposition 右边所有量——$z_(i \; delta)^(\( L \))$、$hat(H)_(i j \; delta tilde(alpha))^(\( L \))$、$epsilon.alt_(j \; tilde(alpha))^(\( L \))$、$accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2)^(\( L \))$ 和 $accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)^(\( ell \))$——都在初始化时求值，因此完全由我们花费本书大部分时间详细计算的预激活-NTK-dNTK-ddNTK 联合分布统计决定：

$ p #h(-0.17em) (z^(\( L \)) \, thin hat(H)^(\( L \)) \, thin accent(upright("d") H, ̂)^(\( L \)) \, thin accent(upright("dd")_(upright("I")) H, ̂)^(\( L \)) \, thin accent(upright("dd")_(upright("II")) H, ̂)^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin \, $<eq:finite-width-joint>

相应地——正如之前在无限宽（@ch:NTHb）所做——我们可以用联合分布 @eq:finite-width-joint 计算更新 @eq:preactivation-updated-finite-width-decomposition 后完全训练后网络输出的统计，#emph[如果]我们为网络每个实现调校单步梯度下降，使其落到训练损失最小值 $z_(i \; tilde(alpha))^(\( L \)) \( t = 1 \) = y_(i \; tilde(alpha))$。

更一般地，#emph[如果]我们用 $T$ 步梯度下降训练网络使

$ z_(i \; tilde(alpha))^(\( L \)) \( t = T \) = y_(i \; tilde(alpha)) thin \, #h(2em) "对所有" med tilde(alpha) in cal(A) thin \, $<eq:multi-step-satisfaction>

#emph[并且如果]我们确定了如何把一般输入 $delta in cal(D)$ 上这种完全训练后网络的输出表达为初始化时统计变量的泛函

$ z_(i \; delta)^(\( L \)) \( T \) equiv [z_(i \; delta)^(\( L \)) \( t = T \)] #h(-0.17em) (z^(\( L \)) \, thin hat(H)^(\( L \)) \, thin accent(upright("d") H, ̂)^(\( L \)) \, thin accent(upright("dd")_(upright("I")) H, ̂)^(\( L \)) \, thin accent(upright("dd")_(upright("II")) H, ̂)^(\( L \))) thin \, $<eq:multi-step-satisfied-outputs>

那么我们就能给出#emph[完全训练后网络输出]分布的解析表达式：

$ p #h(-0.17em) (z^(\( L \)) \( T \)) thin . $<eq:finite-width-trained>

方程 @eq:multi-step-satisfaction 是我们的#emph[完全训练条件]，分布 @eq:finite-width-trained 完全描述训练结束时有限宽网络系综。对这一分布的理论理解正是我们在 @ch:introduction 开头为自己设定的目标。唯一待完成的是泛函 @eq:multi-step-satisfied-outputs；为此，我们首先需要弄清楚要采取什么样的步才能完全训练这些有限宽网络。

现在回忆 @subsec:algorithmic-independence-at-infinity：在无限宽极限下，完全训练后网络解 @eq:multi-step-satisfied-outputs 具有#emph[算法无关性]：训练结束时的分布不依赖优化算法细节，因此我们可以用任何想要的算法作理论分析。相反，在有限宽下，完全训练后解 @eq:multi-step-satisfied-outputs 将具有#strong[算法依赖]：不同完全训练后解将根据用于训练网络的特定优化算法细节作出不同测试集预测，即使固定初始化时统计变量及其相关初始化和训练超参数。令人鼓舞的是，解的形式仍将取普适形式，特定训练算法的非普适细节由六个投影张量捕捉：参见 @eq:very-general-finite-width-solution-DONT-CHANGE。因此，通过算出这类解，我们将能非常一般地研究有限宽下完全训练后网络的分布。

考虑到这一点，本节我们将给出两种不同优化算法的完全训练后解。首先，在 @subsec:giant-plus-small 中我们将采取#emph[两]个类 Newton 步以满足完全训练条件 @eq:multi-step-satisfaction。虽然对大数据集实践上不可行，这个训练算法很有教学价值，强调有限宽网络需要如何调整其表征以适应训练数据，从而最小化训练误差。然后在 @subsec:real-GD-at-finite-width 中，我们将解析求解 $1 \/ n$ 阶普通梯度下降动力学，得到稍有不同的一族完全训练后有限宽网络。这个算法不仅实践可实现，而且相当常用于优化真实神经网络，我们对应的解是对这类完全训练后网络的实际理论描述。合在一起，这些解将帮助我们理解优化算法细节影响相应完全训练后解的方式。最后，在 @subsec:prediction-at-finite-width 中，我们将能一般地分析这些不同完全训练后网络在测试集新样本上的预测。

本节中，我们将省略层指标以整理记号，因为理解训练只需聚焦第 $ell = L$ 层的网络输出。

==== 有限宽下的无限宽一大步
<an-infinite-width-giant-leap-at-finite-width>
开始之前，先回顾我们在 @sec:giant-leap 无限宽下采取的一大步。从有限宽更细粒度的视角，我们将看到这一步实际上错过了最小值，表现出 $1 \/ n$ 阶训练误差。不过，用新眼光看这一大步会很有教益，帮助我们看到如何纠正这些误差并进一步降低有限宽训练误差。

回忆 @sec:giant-leap：为在单步中完全训练无限宽网络，我们需要作形如

$ macron(d) theta_mu & = - sum_(nu \, tilde(alpha)_1 \, tilde(alpha)_2 \, i) eta lambda_(mu nu) kappa^(tilde(alpha)_1 tilde(alpha)_2) frac(d z_(i \; tilde(alpha)_1), d theta_nu) \( z_(i \; tilde(alpha)_2) - y_(i \; tilde(alpha)_2) \) thin \, $<eq:second-order-update-reprint>

的#emph[二阶更新]，我们把它解释为 #emph[（i）] 优化标准 MSE 损失 @eq:MSE-loss-reprint 的#emph[广义训练算法] @eq:second-order-update，或 #emph[（ii）] 优化#emph[广义 MSE 损失] @eq:loss-MSE-gen 的标准（张量）梯度下降步 @eq:gd-update-lambda。这里，$kappa^(tilde(alpha)_1 tilde(alpha)_2)$ 称为#emph[Newton 张量]——在 @eq:second-order-update-reprint 的第一种理解中——可解释为允许在训练样本空间迈出各向异性步。

用这类参数更新，有限宽网络输出将演化为

$  & z_(i \; delta) \( t = 1 \) thin\
= & z_(i \; delta) - eta sum_(tilde(alpha)_1 \, tilde(alpha)_2) H_(delta tilde(alpha)_1) kappa^(tilde(alpha)_1 tilde(alpha)_2) (z_(i \; tilde(alpha)_2) - y_(i \; tilde(alpha)_2)) - eta sum_(j \, tilde(alpha)_1 \, tilde(alpha)_2) accent(Delta H, ̂)_(i j \; delta tilde(alpha)_1) kappa^(tilde(alpha)_1 tilde(alpha)_2) (z_(j \; tilde(alpha)_2) - y_(j \; tilde(alpha)_2)) thin\
 & + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) kappa^(tilde(alpha)_1 tilde(alpha)_3) kappa^(tilde(alpha)_2 tilde(alpha)_4) #h(-0.17em) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) #h(-0.17em) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & - eta^3 / 6 sum_(j_1 \, j_2 \, j_3 \, tilde(alpha)_1 \, dots.h \, tilde(alpha)_6) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) kappa^(tilde(alpha)_1 tilde(alpha)_4) kappa^(tilde(alpha)_2 tilde(alpha)_5) kappa^(tilde(alpha)_3 tilde(alpha)_6) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) quad times (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) + O #h(-0.17em) (1 / n^2) thin \, $<eq:preactivation-updated-finite-width-decomposition-kappa>

其中我们像通常那样把 NTK 分解为均值与涨落

$ hat(H)_(i j \; delta tilde(alpha)) equiv delta_(i j) H_(delta tilde(alpha)) + accent(Delta H, ̂)_(i j \; delta tilde(alpha)) thin . $

用这样的更新，单步 $T = 1$ 后的完全训练条件 @eq:multi-step-satisfaction

$ z_(i \; tilde(alpha)) \( t = 1 \) = y_(i \; tilde(alpha)) thin \, #h(2em) "对所有" med tilde(alpha) in cal(A) thin \, $

可以写成

$  & z_(i \; tilde(alpha)) - y_(i \; tilde(alpha)) thin\
= & eta sum_(tilde(alpha)_1 \, tilde(alpha)_2) H_(tilde(alpha) tilde(alpha)_1) kappa^(tilde(alpha)_1 tilde(alpha)_2) (z_(i \; tilde(alpha)_2) - y_(i \; tilde(alpha)_2)) + eta sum_(j \, tilde(alpha)_1 \, tilde(alpha)_2) accent(Delta H, ̂)_(i j \; tilde(alpha) tilde(alpha)_1) kappa^(tilde(alpha)_1 tilde(alpha)_2) (z_(j \; tilde(alpha)_2) - y_(j \; tilde(alpha)_2)) thin\
 & - eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4) accent(upright("d") H, ̂)_(i j_1 j_2 \; tilde(alpha) tilde(alpha)_1 tilde(alpha)_2) kappa^(tilde(alpha)_1 tilde(alpha)_3) kappa^(tilde(alpha)_2 tilde(alpha)_4) #h(-0.17em) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & + eta^3 / 6 sum_(j_1 \, j_2 \, j_3 \, tilde(alpha)_1 \, dots.h \, tilde(alpha)_6) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; tilde(alpha) tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) kappa^(tilde(alpha)_1 tilde(alpha)_4) kappa^(tilde(alpha)_2 tilde(alpha)_5) kappa^(tilde(alpha)_3 tilde(alpha)_6) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) quad times (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) + O #h(-0.17em) (1 / n^2) thin . $<eq:what-we-want-rearranged-finite-width>

这个新的一大步条件 @eq:what-we-want-rearranged-finite-width 也许看起来有点吓人，而且并不明显存在某个特定 Newton 张量 $kappa^(tilde(alpha)_1 tilde(alpha)_2)$ 能让我们落到最小值上。不过我们确实预期无限宽解应该靠近真实有限宽解，误差为 $O #h(-0.17em) (1 \/ n)$ 阶。#footnote[对深网络，我们知道技术上修正将是 $O #h(-0.17em) (L \/ n)$ 阶，对应该有效理论描述的截断尺度。]

考虑到这一点，作为第一步，让我们试试无限宽一大步 @eq:parameters-update-reprint-generalized 并看落在哪里。这个无限宽一大步可解释为#emph[Newton 法]，由二阶更新 @eq:second-order-update-reprint 给出，对全局学习率与 Newton 张量乘积有特定选择：

$ eta kappa^(tilde(alpha)_1 tilde(alpha)_2) = tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) thin \, $<eq:newtons-method-update-reprint-finite>

其中#emph[逆] NTK 均值子矩阵 $tilde(H)^(tilde(alpha)_1 tilde(alpha)_2)$ 由

$ sum_(tilde(alpha)_2 in cal(A)) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) thin tilde(H)_(tilde(alpha)_2 tilde(alpha)_3) = delta_(med tilde(alpha)_3)^(tilde(alpha)_1) thin . $<eq:training-set-full-mean-ntk-inverse>

隐式定义。如常，$tilde(H)_(tilde(alpha)_1 tilde(alpha)_2)$ 上的波浪号强调它是 NTK 均值仅在训练输入对上求值的 $N_(cal(A)) times N_(cal(A))$ 维子矩阵。到现在这一区分应足够熟悉，我们不再赘述。

更重要的是，这里我们用了完整 NTK 均值 $tilde(H)_(tilde(alpha)_1 tilde(alpha)_2)$ 的逆，而不是无限宽冻结 NTK $tilde(upright(Theta))_(tilde(alpha)_1 tilde(alpha)_2)$。为解释原因，回忆 @eq:NTK-mean-expansion：NTK 均值在 $1 \/ n$ 展开的每一阶都收到一系列修正，其领头部分是冻结 NTK @eq:frozen-NTK。既然现在工作在 $1 \/ n$ 阶，我们特别应考虑 NTK 均值 $H_(tilde(alpha)_1 tilde(alpha)_2)^({1})$ 的下一领头阶（NLO）$1 \/ n$ 修正，即使用 $tilde(H)_(tilde(alpha)_1 tilde(alpha)_2)$ 而不是 $tilde(upright(Theta))_(tilde(alpha)_1 tilde(alpha)_2)$。#footnote[虽然不显式展示，我们预期这个#emph[NLO NTK 均值] $H_(tilde(alpha)_1 tilde(alpha)_2)^({1} \( ell \))$ 相比冻结 NTK 会有按 $O #h(-0.17em) (1 \/ n)$ 标度的解；这类似于我们对 NLO 度规 $G_(tilde(alpha)_1 tilde(alpha)_2)^({1} (ell))$ 所发现的，参见 @sec:signal_prop_finite_width 中 @eq:nlo-metric-subleading 之后的讨论。特别地，如果我们像对初始化超参数在 @eq:Cb-expansion 和 @eq:CW-expansion 中那样，对训练超参数 $lambda_b^(\( ell \))$ 和 $lambda_W^(\( ell \))$ 作 $1 \/ n$ 展开，那么在次领头超参数 $lambda_b^(\( ell \) { 1 })$ 和 $lambda_W^(\( ell \) { 1 })$ 中我们将有额外自由来消除 $H_(tilde(alpha)_1 tilde(alpha)_2)^({1} \( ell \))$ 中随 $ell$ 增长的贡献。总体而言，这将使 NTK 均值的 NLO 修正按 $O #h(-0.17em) (1 \/ n)$ 标度，次于按 $O #h(-0.17em) (L \/ n)$ 标度的领头有限宽效应：用 RG 流语言，NLO NTK 均值是#emph[边缘的]。实践中这类贡献可忽略，因此对任何真实深度网络可以忽略。]

把无限宽一大步 Newton 张量 @eq:newtons-method-update-reprint-finite 代入有限宽一大步条件 @eq:what-we-want-rearranged-finite-width 并整理，我们得到

$ 0 = & sum_(j \, tilde(alpha)_1 \, tilde(alpha)_2) accent(Delta H, ̂)_(i j \; tilde(alpha) tilde(alpha)_1) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) #h(-0.17em) (z_(j \; tilde(alpha)_1) - y_(j \; tilde(alpha)_1)) thin\
 & - 1 / 2 sum_(j_1 \, j_2 \,\
tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) accent(upright("d") H, ̂)_(i j_1 j_2 \; tilde(alpha) tilde(alpha)_1 tilde(alpha)_2) tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) tilde(H)^(tilde(alpha)_2 tilde(alpha)_4) #h(-0.17em) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) #h(-0.17em) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & + 1 / 6 sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, dots.h \, tilde(alpha)_6) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; tilde(alpha) tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) tilde(H)^(tilde(alpha)_1 tilde(alpha)_4) tilde(H)^(tilde(alpha)_2 tilde(alpha)_5) tilde(H)^(tilde(alpha)_3 tilde(alpha)_6)\
 & #h(2em) #h(2em) #h(2em) times (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) + O #h(-0.17em) (1 / n^2) thin . $<eq:preactivation-updated-finite-width-decomposition-Newton-1-naive>

因此我们实际上错过了最小值：为使网络完全训练，@eq:preactivation-updated-finite-width-decomposition-Newton-1-naive 右边应消失，而这里一般明显非零。退一步说，现在清楚我们在 @sec:giant-leap 无限宽下实际找到的是

$ z_(i \; tilde(alpha)) \( t = 1 \) - y_(i \; tilde(alpha)) = O #h(-0.17em) (1 / n) thin . $

换句话说，我们的网络只在领头阶完全训练，而 @eq:preactivation-updated-finite-width-decomposition-Newton-1-naive 给出了 $1 \/ n$ 修正的显式表达式。

进一步厘清，在 $1 \/ n$ 阶有两类这样的修正：第一类修正——@eq:preactivation-updated-finite-width-decomposition-Newton-1-naive 右边第一项——来自 NTK 在初始化时偏置与权重不同实现之间的实例间涨落；第二类修正——右边第二和第三项——来自我们迈步时输出的非线性变化。特别地，第二类修正是有限宽下#emph[真正]的表征学习表现，解释了网络的#emph[有效特征]在演化这一事实。如果我们恰当处理这两类 $1 \/ n$ 修正，应该能达到 $1 \/ n^2$ 阶训练误差：

$ z_(i \; tilde(alpha)) \( T \) - y_(i \; tilde(alpha)) = O #h(-0.17em) (1 / n^2) thin . $<eq:fully-trained-condition-really>

也就是说，我们应该能把完全训练后网络的有效理论定量改进另一个乘性 $1 \/ n$ 因子，并定性上把表征学习正确纳入这种有效描述。

达到这种有效零训练误差 @eq:fully-trained-condition-really 的第一种方法（@subsec:giant-plus-small）是继续设计理论上一大步，以同时纳入 NTK 的实例间涨落以及 dNTK 和第一个 ddNTK 的效应。

另一种方法（@subsec:real-GD-at-finite-width）是像实践中那样直接使用普通张量梯度下降算法；那种情况下，我们不仅需要考虑网络输出动力学，还需考虑 NTK 和 dNTK 动力学。这样做后，我们将看到经过许多许多这样的步，可以迭代地把训练损失降到零。

=== 一大步之后的一小步
<subsec:giant-plus-small>
这里我们将用#emph[两个]二阶更新训练网络。第一个更新是一大步，我们需要进一步推广理论优化算法，以恰当纳入 NTK 的实例间涨落。第二个更新是一小步，我们将能纳入由非零 dNTK 和 ddNTK 引起的 $1 \/ n$ 表征变化，最终落到 @eq:fully-trained-condition-really 的损失最小值。特别地，我们可以把这些更新大致看作实践中实现神经网络基于梯度训练时出现的不同训练阶段。

==== 第一个更新：梯度下降的最后一次推广
<first-update-one-final-generalization-of-gradient-decent>
请翻回去更仔细地看我们未满足的完全训练网络条件 @eq:preactivation-updated-finite-width-decomposition-Newton-1-naive。你应立即注意到满足这个约束的一个严重问题：NTK 涨落 $accent(Delta H, ̂)_(i j \; tilde(alpha) tilde(alpha)_1)$、dNTK $accent(upright("d") H, ̂)_(i j_1 j_2 \; tilde(alpha) tilde(alpha)_1 tilde(alpha)_2)$ 和 ddNTK $accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; tilde(alpha) tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)$ 都在一次更新中把不同输出分量混合在一起；也就是说，即使 $i eq.not j$，初始化时预测误差第 $j$ 个分量 $z_(j \; tilde(alpha)) - y_(j \; tilde(alpha))$ 也影响更新后输出第 $i$ 个分量 $z_(i \; delta)$。这与 @subsec:GD_no_wiring_at_infinity 中对无限宽更新发现的没有这种混合或输出分量#emph[连线]形成对比。同时在 @subsec:presence-FF-Bayes 中深入讨论的有限宽贝叶斯推断，我们确实看到了类似连线效应。

虽然从实践者角度看这种有限宽连线很棒，它让我们的理论工作稍微复杂。特别地，为满足训练约束 @eq:preactivation-updated-finite-width-decomposition-Newton-1-naive，我们需要进一步推广二阶更新 @eq:second-order-update-reprint。跟随先前两次推广 @eq:gd-update-lambda 和 @eq:generalization-of-generalization 的脚步，让我们作最后一次推广

$ eta arrow.r eta lambda_(mu nu) arrow.r eta lambda_(mu nu) kappa^(tilde(alpha)_1 tilde(alpha)_2) arrow.r eta lambda_(mu nu) kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2) thin \, $

最终理论更新形式为

$ macron(d) theta_mu & = - sum_(nu \, tilde(alpha)_1 \, tilde(alpha)_2 \, i \, j) eta lambda_(mu nu) kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2) frac(d z_(i \; tilde(alpha)_1), d theta_nu) epsilon.alt_(j \; tilde(alpha)_2) thin . $<eq:second-order-update-per-component>

这里我们还引入了带输出分量指标的进一步#emph[广义] Newton 张量 $kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2)$。这种灵活性将让我们解决无限宽一大步 @eq:preactivation-updated-finite-width-decomposition-Newton-1-naive 残余训练误差中的输出分量混合。#footnote[类似在 @subsec:memorization-at-infinity 中讨论的广义 MSE 损失 @eq:loss-MSE-gen，我们也可以把这进一步推广的二阶更新 @eq:second-order-update-per-component 优化标准 MSE 损失看作来自标准一阶（张量）梯度下降更新 @eq:gd-update-lambda 优化进一步广义 MSE 损失

$ cal(L)_(cal(A) \, thin kappa) \( theta \) equiv 1 / 2 sum_(i_1 \, i_2 = 1)^(n_L) sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) kappa_(i_1 i_2)^(tilde(alpha)_1 tilde(alpha)_2) (z_(i_1 \; tilde(alpha)_1) - y_(i_1 \; tilde(alpha)_1)) (z_(i_2 \; tilde(alpha)_2) - y_(i_2 \; tilde(alpha)_2)) thin \, $<eq:loss-MSE-gen-further>

只要 Newton 张量 $kappa_(i_1 i_2)^(tilde(alpha)_1 tilde(alpha)_2)$ #emph[也]被假设在配对指标 $\( i_1 \, tilde(alpha)_1 \) arrow.l.r \( i_2 \, tilde(alpha)_2 \)$ 的交换下对称。事实上，我们的第一个更新（一大步）和第二个更新（一小步）都具有这种对称性。用这个解释 @eq:loss-MSE-gen-further，我们的广义 Newton 张量 $kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2)$ 通过其样本指标 $tilde(alpha)_1 \, tilde(alpha)_2$ 充当样本空间度规，并通过其第 $L$ 层神经元指标 $i \, j$ 充当输出分量空间度规。]

重要注意 $lambda_(mu nu)$ 的 $mu \, nu$ 指标与 $kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2)$ 的 $i \, j$ 指标非常不同：前者各遍历所有 $P$ 个参数，后者各只遍历网络输出的 $n_L$ 个分量。特别地，学习率张量 $lambda_(mu nu)$ 让我们控制第 $nu$ 个参数的梯度如何影响第 $mu$ 个参数的更新，而广义 Newton 张量 $kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2)$ 的 $i \, j$ 指标则控制网络#emph[特征] @eq:feature-function-stochastic $d z_(i \; tilde(alpha)_1) \/ d theta_nu$ 如何与误差因子 $epsilon.alt_(j \; tilde(alpha)_2)$ 组合以作出更新。#footnote[注意当我们在 @sec:lazy-kernel 发展无限宽网络作为线性模型的解释时，在定义随机特征函数 $hat(phi.alt)_(i \, mu) \( x \)$ 的 @eq:feature-function-stochastic 中，我们也作了参数指标 $mu$ 与输出分量指标 $i$ 之间的类似区分。我们还在 @subsec:nonlinear-at-finite 讨论了如何把#emph[连线]纳入表征学习的非最小模型。] 允许 $kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2)$ 在 $i \, j$ 指标上有非零非对角分量，我们就能精确调校特定更新中出现的输出分量#emph[连线]或混合。

最后，把最终形式的二阶更新 @eq:second-order-update-per-component 代回网络更新的 $1 \/ n$ 展开 @eq:preactivation-updated-finite-width-refined，并使用 NTK、dNTK 和第一个 ddNTK 定义，我们能看到用这个新优化算法作更新后网络输出如何变化：

$  & z_(i \; delta) \( t = 1 \) thin\
= & z_(i \; delta) - eta sum_(j \, tilde(alpha)_1 \, tilde(alpha)_2) H_(delta tilde(alpha)_1) kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2) (z_(j \; tilde(alpha)_2) - y_(j \; tilde(alpha)_2)) - eta sum_(j \, k \, tilde(alpha)_1 \, tilde(alpha)_2) accent(Delta H, ̂)_(i j \; delta tilde(alpha)_1) kappa_(j k)^(tilde(alpha)_1 tilde(alpha)_2) (z_(k \; tilde(alpha)_2) - y_(k \; tilde(alpha)_2)) thin\
 & + eta^2 / 2 sum_(j_1 \, j_2 \, k_1 \, k_2 \,\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4) accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) kappa_(j_1 k_1)^(tilde(alpha)_1 tilde(alpha)_3) kappa_(j_2 k_2)^(tilde(alpha)_2 tilde(alpha)_4) (z_(k_1 \; tilde(alpha)_3) - y_(k_1 \; tilde(alpha)_3)) (z_(k_2 \; tilde(alpha)_4) - y_(k_2 \; tilde(alpha)_4)) thin\
 & - eta^3 / 6 sum_(j_1 \, j_2 \, j_3 \, k_1 \, k_2 \, k_3\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) kappa_(j_1 k_1)^(tilde(alpha)_1 tilde(alpha)_4) kappa_(j_2 k_2)^(tilde(alpha)_2 tilde(alpha)_5) kappa_(j_3 k_3)^(tilde(alpha)_3 tilde(alpha)_6) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) times (z_(k_1 \; tilde(alpha)_4) - y_(k_1 \; tilde(alpha)_4)) (z_(k_2 \; tilde(alpha)_5) - y_(k_2 \; tilde(alpha)_5)) (z_(k_3 \; tilde(alpha)_6) - y_(k_3 \; tilde(alpha)_6)) + O #h(-0.17em) (1 / n^2) thin . $<eq:preactivation-updated-finite-width-decomposition-kappa-genearlized>

这里我们再次用了标准 MSE 损失，其误差因子由残余训练误差 $epsilon.alt_(j \; tilde(alpha)) = z_(j \; tilde(alpha)) - y_(j \; tilde(alpha))$ 给出。现在，我们需要明智地选择广义 Newton 张量 $kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2)$，以作出第一个更新，完全纳入我们系综中特定网络的实例间涨落。

从我们在无限宽 Newton 步 @eq:newtons-method-update-reprint-finite 的 $1 \/ n$ 失败中汲取灵感，让我们按

$ eta kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2) = & (hat(H)^(- 1))_(i j)^(tilde(alpha)_1 tilde(alpha)_2) thin\
= & delta_(i j) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) - sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) accent(Delta H, ̂)_(i j \; tilde(alpha)_3 tilde(alpha)_4) tilde(H)^(tilde(alpha)_4 tilde(alpha)_2) thin\
 & + sum_(k = 1)^(n_L) sum_(tilde(alpha)_3 \, dots.h \, tilde(alpha)_6 in cal(A)) tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) accent(Delta H, ̂)_(i k \; tilde(alpha)_3 tilde(alpha)_4) tilde(H)^(tilde(alpha)_4 tilde(alpha)_5) accent(Delta H, ̂)_(k j \; tilde(alpha)_5 tilde(alpha)_6) tilde(H)^(tilde(alpha)_6 tilde(alpha)_2) + O #h(-0.17em) (Delta^3) thin . thin $<eq:newton-step-generalized-first>

迈出看似相似的第一步。这里我们引入了在训练集上求值的随机 NTK 子张量的完整逆，满足

$ sum_(j \, tilde(alpha)_2) (hat(H)^(- 1))_(i j)^(tilde(alpha)_1 tilde(alpha)_2) hat(H)_(j k \; tilde(alpha)_2 tilde(alpha)_3) = delta_(i k) delta_(med tilde(alpha)_3)^(tilde(alpha)_1) thin \, $<eq:stochastic-ntk-mean>

而在 @eq:newton-step-generalized-first 最后等式我们用了 Schwinger-Dyson 方程 @eq:stochastic-metric-inversion；这是物理学家说我们在 NTK 均值附近展开随机 NTK 的逆的方式。#footnote[尽管说过不再赘述，这是那种不幸情形之一：我们得决定给逆 $(hat(H)^(- 1))_(i j)^(tilde(alpha)_1 tilde(alpha)_2)$ 戴帽子还是加波浪号，我们选了帽子。希望样本指标上的波浪号（例如 $tilde(alpha)_1 \, tilde(alpha)_2$）会提醒你这个随机对象的逆只相对训练集取。注意我们任何时候都不需要随机 NTK 在一般数据集 $cal(D)$ 上求值的逆。] 这个新一大步 @eq:newton-step-generalized-first 与先前无限宽一大步 @eq:newtons-method-update-reprint-finite 的主要区别在于，我们现在考虑了 NTK 在模型参数不同实现间的实例间涨落；换句话说，我们为每个具有相关 NTK $hat(H)_(i_1 i_2 \; tilde(alpha)_1 tilde(alpha)_2)$ 的#emph[特定]网络实施#emph[不同]的 Newton 步。相应地，这一步可大致看作对应这类特定网络训练的第一阶段。

迈出这一步，即把广义 Newton 张量 @eq:newton-step-generalized-first 代入网络输出更新 @eq:preactivation-updated-finite-width-decomposition-kappa-genearlized，我们发现训练误差降到

$  & z_(i \; tilde(alpha)) \( t = 1 \) - y_(i \; tilde(alpha)) thin\
= & 1 / 2 #h(-0.17em) #h(-0.17em) sum_(j_1 \, j_2 \,\
tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) #h(-0.17em) #h(-0.17em) accent(upright("d") H, ̂)_(i j_1 j_2 \; tilde(alpha) tilde(alpha)_1 tilde(alpha)_2) tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) tilde(H)^(tilde(alpha)_2 tilde(alpha)_4) #h(-0.17em) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) #h(-0.17em) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & - 1 / 6 sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, dots.h tilde(alpha)_6) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) tilde(H)^(tilde(alpha)_1 tilde(alpha)_4) tilde(H)^(tilde(alpha)_2 tilde(alpha)_5) tilde(H)^(tilde(alpha)_3 tilde(alpha)_6) thin\
 & #h(2em) #h(2em) #h(2em) times (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) + O #h(-0.17em) (1 / n^2) thin . $<eq:preactivation-updated-finite-width-decomposition-Newton-1>

这样，我们正确处理了第一类 $1 \/ n$ 修正，并且通过这一步，我们把训练集上残余预测误差从初始预测的一阶误差

$ z_(i \; tilde(alpha)) \( t = 0 \) - y_(i \; tilde(alpha)) = O #h(-0.17em) (1) thin \, $

降到小得多的误差

$ z_(i \; tilde(alpha)) \( t = 1 \) - y_(i \; tilde(alpha)) = O #h(-0.17em) (1 / n) thin \, $<eq:one-step-error-factor-suppression>

大致对应实践中训练网络时经验上很大的初始误差下降。此外，@eq:preactivation-updated-finite-width-decomposition-Newton-1 中剩余误差现在完全来自 dNTK 和第一个 ddNTK 编码的额外有限宽修正，这是表征学习的结果。#footnote[特别地，只有当 NTK 在梯度下降下为常数时，这个第一个更新 @eq:newton-step-generalized-first 才会满足训练条件 @eq:fully-trained-condition-really。这种现象其实有名字，#emph[惰性训练]，指网络函数行为仿佛等于其参数初值附近线性化的情况 \[70\]。正如我们从 @sec:lazy-kernel 的讨论所知，如果 NTK 为常数，则网络是线性模型。]

==== 第二个更新：表征学习反击
<second-update-representation-learning-strikes-back>
为进一步降低训练误差，我们需要再次更新网络，以进一步纳入其表征在第一个更新中演化这一事实。换句话说，我们需要作第二次梯度下降更新。如果你愿意，可以想象这个更新对应训练的第二个阶段——继网络用初始化时求值的 NTK 显著降低训练误差的第一阶段之后——现在模型必须细化其特征以进一步提高性能。

相应地，既然训练误差已降到 $tilde.op 1 \/ n$，我们的第二个更新将比第一个小得多。特别地，更新本身必然只有 $1 \/ n$ 阶，才能精确抵消剩余的 $1 \/ n$ 训练误差；也就是说，它其实更像#emph[一小步]而不是另一个#emph[一大步]。#footnote[正如我们将看到的，两次更新的整体学习率基本相同；第二个更新较小只是因为第一次更新后损失梯度本身在最小值附近小得多。]

为确定需要采取哪一步，让我们把第二次更新后的网络输出写成

$  & z_(i \; delta) \( t = 2 \)\
= & z_(i \; delta) \( t = 1 \) - sum_(j \, k \, tilde(alpha)_1 \, tilde(alpha)_2) H_(i j \; delta tilde(alpha)_1) #h(-0.17em) \( t = 1 \) thin eta kappa_(j k)^(tilde(alpha)_1 tilde(alpha)_2) \( t = 1 \) [z_(k \; tilde(alpha)_2) \( t = 1 \) - y_(k \; tilde(alpha)_2)] + O #h(-0.17em) (1 / n^2) thin\
= & z_(i \; delta) \( t = 1 \) - sum_(j \, tilde(alpha)_1 \, tilde(alpha)_2) H_(delta tilde(alpha)_1) thin eta kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2) \( t = 1 \) [z_(j \; tilde(alpha)_2) \( t = 1 \) - y_(j \; tilde(alpha)_2)] + O #h(-0.17em) (1 / n^2) thin \, $<eq:small-step-to-the-bottom>

其中我们暂时不指定第二次更新的全局学习率与广义 Newton 张量乘积 $eta kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2) \( t = 1 \)$。注意这里第一等式我们从更新中去掉了 d(d)NTK 项：因为第一次更新 @eq:preactivation-updated-finite-width-decomposition-Newton-1 后训练误差已降到 $O #h(-0.17em) (1 \/ n)$，候选 dNTK 项非常次领头 $tilde.op accent(upright("d") H, ̂) times \[ epsilon.alt \( t = 1 \) \]^2 = O #h(-0.17em) (1 \/ n^3)$，候选 ddNTK 项则荒谬地次领头 $tilde.op accent(upright("dd")_(upright("I")) H, ̂) times \[ epsilon.alt \( t = 1 \) \]^3 = O #h(-0.17em) (1 \/ n^4)$。类似地，第三行我们把第一步后的 NTK $H_(i j \; delta tilde(alpha)_1) #h(-0.17em) \( t = 1 \)$ 替换为初始化时 NTK 均值 $delta_(i j) H_(delta tilde(alpha)_1)$。鉴于第一步后被 $1 \/ n$ 压低的训练误差，这个替换可由两个原因共同证明：#emph[（i）] 对 NTK 的更新 $hat(H)_(i j \; delta tilde(alpha)) \( t = 1 \) - hat(H)_(i j \; delta tilde(alpha)) \( t = 0 \)$ 本身被 $1 \/ n$ 压低（参见 @eq:NTK-updated-finite-width-refined），因此可使用更新前的版本；#emph[（ii）] NTK 涨落相比其均值也被压低，因此随后可把初始化时随机 NTK 换成其均值。这意味着如果我们为#emph[小步]第二次更新作如下选择

$ eta kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2) \( t = 1 \) = & delta_(i j) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) + O #h(-0.17em) (1 / n) thin \, $<eq:newton-step-generalized-second>

那么从 @eq:small-step-to-the-bottom 容易看出网络现在按 @eq:fully-trained-condition-really 完全训练：

$ z_(i \; tilde(alpha)) \( t = 2 \) - y_(i \; tilde(alpha)) = O #h(-0.17em) (1 / n^2) thin . $<eq:two-step-twice-reduced-error>

因此，通过第二次更新，我们能把残余训练误差相比第一次更新 @eq:preactivation-updated-finite-width-decomposition-Newton-1 后的误差再降低 $1 \/ n$ 因子。#footnote[这提示额外更新可以继续按额外 $1 \/ n$ 因子降低训练误差。然而这些由有效理论高阶修正决定的进一步细化，在定性上与我们在 $O #h(-0.17em) (L \/ n)$ 的领头有限宽描述相同。换句话说，把无限宽描述改进为有限宽描述纳入了表征学习，而更精细有限宽描述只是让模型进一步细化其特征。实践上，我们预期领头有限宽描述对深宽比 $L \/ n$ 合理的网络非常准确。]

对一般输入 $delta in cal(D)$，把我们选择的学习率与 Newton 张量 @eq:newton-step-generalized-second 代回第二次更新 @eq:small-step-to-the-bottom，并用 @eq:newton-step-generalized-first 的 @eq:preactivation-updated-finite-width-decomposition-kappa-genearlized 重新表达第一步后的网络输出 $z_(i \; delta) \( t = 1 \)$，我们得到

$  & z_(i \; delta) \( t = 2 \) thin\
= & z_(i \; delta) - sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) H_(delta tilde(alpha)_1) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) #h(-0.17em) (z_(i \; tilde(alpha)_2) - y_(i \; tilde(alpha)_2)) thin\
 & + sum_(j = 1)^(n_L) sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) [accent(Delta H, ̂)_(i j \; delta tilde(alpha)_1) - sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) H_(delta tilde(alpha)_3) tilde(H)^(tilde(alpha)_3 tilde(alpha)_4) accent(Delta H, ̂)_(i j \; tilde(alpha)_4 tilde(alpha)_1)] tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) #h(-0.17em) (z_(j \; tilde(alpha)_2) - y_(j \; tilde(alpha)_2)) thin\
 & - sum_(j \, k = 1)^(n_L) sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) [accent(Delta H, ̂)_(i j \; delta tilde(alpha)_1) - sum_(tilde(alpha)_5 \, tilde(alpha)_6 in cal(A)) H_(delta tilde(alpha)_5) tilde(H)^(tilde(alpha)_5 tilde(alpha)_6) accent(Delta H, ̂)_(i j \; tilde(alpha)_6 tilde(alpha)_1)] thin\
 & quad quad quad quad quad quad quad quad times tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) accent(Delta H, ̂)_(j k \; tilde(alpha)_2 tilde(alpha)_3) tilde(H)^(tilde(alpha)_3 tilde(alpha)_4) #h(-0.17em) (z_(k \; tilde(alpha)_4) - y_(k \; tilde(alpha)_4)) thin\
 & + 1 / 2 sum_(j_1 \, j_2 = 1)^(n_L) sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) [accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) - sum_(tilde(alpha)_5 \, tilde(alpha)_6 in cal(A)) H_(delta tilde(alpha)_5) tilde(H)^(tilde(alpha)_5 tilde(alpha)_6) accent(upright("d") H, ̂)_(i j_1 j_2 \; tilde(alpha)_6 tilde(alpha)_1 tilde(alpha)_2)] thin\
 & quad quad quad quad quad quad quad quad times tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) tilde(H)^(tilde(alpha)_2 tilde(alpha)_4) #h(-0.17em) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) #h(-0.17em) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & - 1 / 6 sum_(j_1 \, j_2 \, j_3 = 1) sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_6 in cal(A)) [accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) - sum_(tilde(alpha)_7 \, tilde(alpha)_8 in cal(A)) H_(delta tilde(alpha)_7) tilde(H)^(tilde(alpha)_7 tilde(alpha)_8) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; tilde(alpha)_8 tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)] thin\
 & quad quad quad quad quad quad quad quad times tilde(H)^(tilde(alpha)_1 tilde(alpha)_4) tilde(H)^(tilde(alpha)_2 tilde(alpha)_5) tilde(H)^(tilde(alpha)_3 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin\
 & + O #h(-0.17em) (1 / n^2) thin . $<eq:finite-width-network-output-general-data>

这里我们看到方括号中的表达式对所有训练输入 $delta = tilde(alpha) in cal(A)$ 恒为零：因此我们的网络完全训练。特别地，由于 @eq:finite-width-network-output-general-data 右边所有变量都在初始化时，这个解实现了我们的目标 @eq:multi-step-satisfied-outputs：把完全训练后网络输出表达为这些初始化时变量的泛函。相应地，完全训练后分布 @eq:finite-width-trained 的统计现在可由初始化时预激活-NTK-dNTK-ddNTK 联合分布 @eq:finite-width-joint 算出。#footnote[或者，如果我们改为作#emph[精细调校]的一大步，选择广义 Newton 张量为

$ eta kappa_(i j)^(tilde(alpha)_1 tilde(alpha)_2) = & delta_(i j) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) - sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) accent(Delta H, ̂)_(i j \; tilde(alpha)_3 tilde(alpha)_4) tilde(H)^(tilde(alpha)_4 tilde(alpha)_2) thin\
 & + sum_(k = 1)^(n_L) sum_(tilde(alpha)_3 \, dots.h \, tilde(alpha)_6 in cal(A)) tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) accent(Delta H, ̂)_(i k \; tilde(alpha)_3 tilde(alpha)_4) tilde(H)^(tilde(alpha)_4 tilde(alpha)_5) accent(Delta H, ̂)_(k j \; tilde(alpha)_5 tilde(alpha)_6) tilde(H)^(tilde(alpha)_6 tilde(alpha)_2) thin\
 & + 1 / 2 sum_(k = 1)^(n_L) sum_(tilde(alpha)_3 \, dots.h \, tilde(alpha)_6 in cal(A)) tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) tilde(H)^(tilde(alpha)_2 tilde(alpha)_4) tilde(H)^(tilde(alpha)_5 tilde(alpha)_6) accent(upright("d") H, ̂)_(i j k \; tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5) (z_(k \; tilde(alpha)_6) - y_(k \; tilde(alpha)_6)) thin\
 & - 1 / 6 sum_(k_1 \, k_2 = 1)^(n_L) sum_(tilde(alpha)_3 \, dots.h \, tilde(alpha)_8 in cal(A)) tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) tilde(H)^(tilde(alpha)_2 tilde(alpha)_4) tilde(H)^(tilde(alpha)_5 tilde(alpha)_7) tilde(H)^(tilde(alpha)_6 tilde(alpha)_8) accent(upright("dd")_(upright("I")) H, ̂)_(i j k_1 k_2 \; tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) times (z_(k_1 \; tilde(alpha)_7) - y_(k_1 \; tilde(alpha)_7)) (z_(k_2 \; tilde(alpha)_8) - y_(k_2 \; tilde(alpha)_8)) thin . $<eq:newton-step-generalized>

也能在#emph[单次更新]中达到同一解。本质上，@eq:newton-step-generalized 前三项来自反演随机 NTK，对应我们的第一次一大步更新 @eq:newton-step-generalized-first，纳入 NTK 的实例间涨落。相反，后两项对应第二次一小步更新 @eq:two-step-twice-reduced-error，纳入 dNTK-ddNTK 诱导的表征学习。注意由于最后一项，这个广义 Newton 张量 @eq:newton-step-generalized 在配对指标 $\( i \, tilde(alpha)_1 \) arrow.l.r \( j \, tilde(alpha)_2 \)$ 交换下是#emph[不对称的]，因此这个精细调校更新不承认用进一步广义损失 @eq:loss-MSE-gen-further 优化的另一种解释。

这个单次更新类似于 @sec:nonlinear-model 中二次回归的#emph[直接优化]解 @eq:nearly-linear-regression-optimal-cleanest。这个单次更新算法 @eq:newton-step-generalized 非常精细调校的性质提示，达到解所需的精细调整通过许多更简单步骤而不是较少复杂步骤来作更容易。我们将在 @subsec:real-GD-at-finite-width 研究许多许多步普通梯度下降训练时看到另一面。]

虽然这都非常令人兴奋，也要提醒你这些广义二阶更新大概最好被看作训练算法的简单理论模型——设计来让我们解析理解训练过程——绝不是我们建议它们为实践优化提供好或有用选项。相反，最实用的优化算法是普通一阶梯度下降。由于我们已经指出完全训练后网络的输出#emph[确实]依赖用于优化的算法细节，现在我们真的别无选择，只能显式分析许多许多步梯度下降。

=== 许多许多步梯度下降
<subsec:real-GD-at-finite-width>
在这个扩展小节中，我们将研究张量梯度下降 @eq:gd-update-lambda，并按带常数全局学习率 $eta$ 的 MSE 损失优化有限宽神经网络。#footnote[别被#emph[张量]一词吓到；这只意味着我们允许把训练超参数 $lambda_b^(\( ell \))$ 和 $lambda_W^(\( ell \))$ 作为 NTK 定义的一部分。希望你已经清楚为什么纳入这些超参数是个好主意——如果不清楚，请翻回 @sec:EVGP-WEP 重读关于学习率等效原理的段落——而且它们在实践上其实很容易作为任何优化算法一部分纳入。

此外，由于它们只是 NTK 定义的一部分，对这里呈现的动力学绝对没有后果；即我们的解也覆盖#emph[非张量]梯度下降，尽管那种情况下 NTK、dNTK 和 ddNTK 的统计会有不同渐近解。这也是为什么我们把训练超参数 $lambda_b^(\( ell \))$ 和 $lambda_W^(\( ell \))$ 看作独立于优化算法本身的细节。] 用这个所有其他基于梯度学习算法的祖先算法，网络输出将按 @eq:preactivation-updated-finite-width-refined 演化

$ z_(i \; delta) \( t + 1 \) = & z_(i \; delta) \( t \) - eta sum_(j \, tilde(alpha)) H_(i j \; delta tilde(alpha)) \( t \) [z_(j \; tilde(alpha)) \( t \) - y_(j \; tilde(alpha))] thin\
 & + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) upright("d") H_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) \( t \) [z_(j_1 \; tilde(alpha)_1) \( t \) - y_(j_1 \; tilde(alpha)_1)] [z_(j_2 \; tilde(alpha)_2) \( t \) - y_(j_2 \; tilde(alpha)_2)] thin\
 & - eta^3 / 6 sum_(j_1 \, j_2 \, j_3 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times [z_(j_1 \; tilde(alpha)_1) \( t \) - y_(j_1 \; tilde(alpha)_1)] [z_(j_2 \; tilde(alpha)_2) \( t \) - y_(j_2 \; tilde(alpha)_2)] [z_(j_3 \; tilde(alpha)_3) \( t \) - y_(j_3 \; tilde(alpha)_3)] thin \, $<eq:preactivation-update-redux>

同时 NTK 将按 @eq:NTK-updated-finite-width-refined 演化

$  & H_(i_1 i_2 \; delta_1 delta_2) \( t + 1 \) thin\
= & H_(i_1 i_2 \; delta_1 delta_2) \( t \) - eta sum_(j \, tilde(alpha)) #scale(x: 180%, y: 180%)[\(] upright("d") H_(i_1 i_2 j \; delta_1 delta_2 tilde(alpha)) \( t \) + upright("d") H_(i_2 i_1 j \; delta_2 delta_1 tilde(alpha)) \( t \) #scale(x: 180%, y: 180%)[\)] [z_(j \; tilde(alpha)) \( t \) - y_(j \; tilde(alpha))] thin\
 & + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) (accent(upright("dd")_(upright("I")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2) + accent(upright("dd")_(upright("I")) H, ̂)_(i_2 i_1 j_1 j_2 \; delta_2 delta_1 tilde(alpha)_1 tilde(alpha)_2) + 2 accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2)) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times [z_(j_1 \; tilde(alpha)_1) \( t \) - y_(j_1 \; tilde(alpha)_1)] [z_(j_2 \; tilde(alpha)_2) \( t \) - y_(j_2 \; tilde(alpha)_2)] thin \, $<eq:NTK-update-redux>

并进一步 dNTK 将按 @eq:dNTK-updated-finite-width 演化

$  & upright("d") H_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) \( t + 1 \) thin\
= & upright("d") H_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) \( t \) thin\
 & - eta sum_(j \, tilde(alpha)) (accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha)) + accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha)) + accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_2 i_1 j \; delta_0 delta_2 delta_1 tilde(alpha))) [z_(j \; tilde(alpha)) \( t \) - y_(j \; tilde(alpha))] thin . $<eq:dNTK-update-redux>

在写这些动力学方程时，我们不再显式标明方程有 $O #h(-0.17em) (1 \/ n^2)$ 误差，也表达了 ddNTK 在 $1 \/ n$ 阶与 $t$ 无关这一事实，使用它们在初始化时的值 $accent(upright("dd")_(upright("I")) H, ̂)_(i_1 i_2 i_3 i_4 \; delta_1 delta_2 delta_3 delta_4)$ 和 $accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 i_3 i_4 \; delta_1 delta_2 delta_3 delta_4)$，并用帽子提醒其随机性。这些联合更新 @eq:preactivation-update-redux、@eq:NTK-update-redux 和 @eq:dNTK-update-redux 是耦合的#emph[差分方程]，网络输出与动态 NTK 的方程关于输出 $z_(i \; delta)$ 都是#emph[非线性的]。

虽然看似吓人，我们现在将以闭式求解这些方程。首先，我们分析忽略 dNTK 和 ddNTK 有限宽效应的动力学，此时问题约化为单个#emph[线性]差分方程。然后用微扰论纳入所有 NTK 微分的效应，允许动态演化的 NTK 和 dNTK。

==== 自由理论：与步无关的 NTK
<free-theory-step-independent-ntk>
让我们先把 dNTK 和 ddNTK 设为零。由于它们的领头统计被 $1 \/ n$ 压低，我们稍后能用微扰论重新纳入其所有效应。在这个极限下，NTK 更新方程 @eq:NTK-update-redux 是平凡的，由#emph[自由的]或#emph[与步无关的] NTK 解出：

$ H_(i_1 i_1 \; delta_1 delta_2) \( t \) = H_(i_1 i_2 \; delta_1 delta_2) \( t = 0 \) equiv hat(H)_(i_1 i_2 \; delta_1 delta_2) thin . $<eq:step-independent-ntk-solution>

毫不奇怪，这只意味着当 dNTK 和 ddNTK 消失时，NTK 不从其初始化更新。

把这个解代入预激活更新方程 @eq:preactivation-update-redux 并关掉 dNTK 和 ddNTK，剩余动力学方程简化为

$ z_(i \; delta) \( t + 1 \) = z_(i \; delta) \( t \) - eta sum_(j \, tilde(alpha)) hat(H)_(i j \; delta tilde(alpha)) \[ z_(j \; tilde(alpha)) \( t \) - y_(j \; tilde(alpha)) \] thin . $<eq:preactivation-update-redux-free>

因此，残余训练误差 $z_(tilde(alpha)) \( t \) - y_(tilde(alpha))$ 为一般输入 $delta in cal(D)$ 的网络输出 $z_delta \( t \)$ 更新提供源。此外，当限制到训练集输入 $tilde(alpha) in cal(A)$ 时，我们可以把这个差分方程 @eq:preactivation-update-redux-free 改写为

$ z_(i \; tilde(alpha)) \( t + 1 \) - y_(i \; tilde(alpha)) = sum_(j \, tilde(alpha)_1) (I_(i j \; tilde(alpha) tilde(alpha)_1) - eta hat(H)_(i j \; tilde(alpha) tilde(alpha)_1)) \[ z_(j \; tilde(alpha)_1) #h(-0.17em) \( t \) - y_(j \; tilde(alpha)_1) \] thin \, $<eq:gd-as-matrix-multiplication>

其中我们定义了#emph[恒等算子]

$ I_(i_1 i_2 \; tilde(alpha)_1 tilde(alpha)_2) equiv delta_(i_1 i_2) delta_(tilde(alpha)_1 tilde(alpha)_2) thin . $

在这个形式中，@eq:gd-as-matrix-multiplication 是关于残余训练误差 $z_(tilde(alpha)) \( t \) - y_(tilde(alpha))$ 的一阶齐次线性差分方程，这只是说这将是一块小菜一碟的另一种花哨说法。

特别地，预测误差的更新只是乘以常数矩阵，解由指数给出：

$ z_(i \; tilde(alpha))^(upright("F")) \( t \) - y_(i \; tilde(alpha)) = sum_(j \, tilde(alpha)_1) U_(i j \; tilde(alpha) tilde(alpha)_1) #h(-0.17em) \( t \) (z_(j \; tilde(alpha)_1) - y_(j \; tilde(alpha)_1)) thin . $<eq:free-solution-training>

这里左边我们用“F”标记解，表示它是#emph[自由解]（关掉 dNTK 和 ddNTK 的非线性效应）；右边是初始化时残余训练误差；而#strong[步演化算子]定义为 $t$ 步的迭代乘积：

$ U_(i_t i_0 \; tilde(alpha)_t tilde(alpha)_0) \( t \) equiv & [(I - eta hat(H))^t]_(i_t i_0 \; tilde(alpha)_t tilde(alpha)_0) thin\
= & sum_(i_1 \, dots.h i_(t - 1)\
tilde(alpha)_1 \, dots.h \, tilde(alpha)_(t - 1)) (I_(i_t i_(t - 1) \; tilde(alpha)_t tilde(alpha)_(t - 1)) - eta hat(H)_(i_t i_(t - 1) \; tilde(alpha)_t tilde(alpha)_(t - 1))) dots.h.c (I_(i_1 i_0 \; tilde(alpha)_1 \, tilde(alpha)_0) - eta hat(H)_(i_1 i_0 \; tilde(alpha)_1 tilde(alpha)_0)) thin . $<eq:unitary-operator-at-least-in-continuum-limit-with-imaginary-time>

对任意正定 NTK 和足够小的全局学习率 $eta$，当步数变很大 $t arrow.r oo$ 时，这个算子将指数衰减到零 $U \( t \) arrow.r 0$。#footnote[特别地，为使这个极限收敛，我们只需 $\| \| I - eta hat(H) \| \|_oo < 1$，即算子 $I - eta hat(H)$ 的最大本征值必须小于 1。鉴于我们关注临界性和等效原理，我们对初始化和训练超参数的选择使 NTK 总是一阶的，因此网络很容易满足这个约束。] <footnote:convergence-dynamics> 因此，残余训练误差 @eq:free-solution-training 将指数快速消失，

$ lim_(t arrow.r oo) z_(i \; tilde(alpha))^(upright("F")) \( t \) = y_(i \; tilde(alpha)) thin \, $<eq:free-training-converges>

其中各分量衰减的步长尺度由与步无关的 NTK 设定。#footnote[如果我们要研究动力学的 ODE 或#emph[连续极限]，可以取全局学习率趋于零 $eta arrow.r 0$，同时保持乘积 $tau equiv eta t$ 固定。在这样的极限下，步演化算子简单变为 $U \( t \) arrow.r exp \( - hat(H) tau \)$。虽然这样的极限对任何理论目的大多不必要——研究实际描述实践优化算法的离散动力学同样容易——它确实为 @sec:gd 脚注 @footnote:ntk-name 中对随机算子 $hat(H)$ 使用#emph[神经正切核]名称的异议提供了更多实质。

特别地，这个连续极限清楚表明 NTK 真的最适合被看作#emph[哈密顿量]，因为它生成可观测量的演化，而步演化算子 $U \( t \)$ 像酉时间演化算子，只不过在$i$虚时间中。

更准确地说，在 dNTK 和 ddNTK 设为零的极限下，NTK 类似于#emph[自由]哈密顿量，动力学可精确求解；有非零 dNTK 或 ddNTK 时，哈密顿量包含非平凡#emph[相互作用]，可通过含时微扰论分析。] <eq:footnote-continuum-limit>

现在已解出训练集上的自由动力学，我们可以把这个解 @eq:free-solution-training 代回一般输入 $delta in cal(D)$ 的差分方程 @eq:preactivation-update-redux-free。源显式已知，我们可以容易写出满足初始条件 $z_(i \; delta)^(upright("F")) \( t = 0 \) = z_(i \; delta)$ 的解：

$ z_(i \; delta)^(upright("F")) \( t \) = & z_(i \; delta) - sum_(j \, tilde(alpha)) hat(H)_(i j \; delta tilde(alpha)) {eta sum_(s = 0)^(t - 1) [z_(j \; tilde(alpha))^(upright("F")) \( s \) - y_(j \; tilde(alpha))]} thin\
= & z_(i \; delta) - sum_(j \, tilde(alpha)_1 \, tilde(alpha)_2) hat(H)_(i j \; delta tilde(alpha)_1) a_(j \; tilde(alpha)) \( t \) thin . $<eq:free-solution-general>

这里我们定义了一个动力学辅助函数，其显式表示为

$ a_(j \; tilde(alpha)) \( t \) equiv & eta sum_(s = 0)^(t - 1) [z_(j \; tilde(alpha))^(upright("F")) \( s \) - y_(j \; tilde(alpha))] = eta sum_(s = 0)^(t - 1) [sum_(k \, tilde(alpha)_1) U_(j k \; tilde(alpha) tilde(alpha)_1) #h(-0.17em) \( t \) (z_(k \; tilde(alpha)_1) - y_(k \; tilde(alpha)_1))] thin\
= & eta sum_(k \, tilde(alpha)_1) {sum_(s = 0)^(t - 1) #h(-0.17em) [(I - eta hat(H))^s]_(j k \; tilde(alpha) tilde(alpha)_1)} (z_(k \; tilde(alpha)_1) - y_(k \; tilde(alpha)_1)) thin\
= & eta sum_(k \, m \, tilde(alpha)_1 \, tilde(alpha)_2) {[I - (I - eta hat(H))]^(- 1)}_(j m)^(tilde(alpha) tilde(alpha)_2) [I - (I - eta hat(H))^t]_(m k \; tilde(alpha)_2 tilde(alpha)_1) (z_(k \; tilde(alpha)_1) - y_(k \; tilde(alpha)_1)) thin\
= & sum_(m \, tilde(alpha)_2) (hat(H)^(- 1))_(j m)^(tilde(alpha) tilde(alpha)_2) {z_(m \; tilde(alpha)_2) - y_(m \; tilde(alpha)_2) - [z_(m \; tilde(alpha)_2)^(upright("F")) \( t \) - y_(m \; tilde(alpha)_2)]} thin thin . $<eq:dynamical-helper-a>

这个表达式中，第三行我们用了计算几何级数的标准公式 $1 + x + x^2 + dots.h + x^(t - 1) = \( 1 - x^t \) \/ \( 1 - x \)$，最后一行我们计算逆并代入步演化算子 @eq:unitary-operator-at-least-in-continuum-limit-with-imaginary-time。还回忆 $hat(H)^(- 1)$（由 @eq:stochastic-ntk-mean 定义）是对特定参数实现的训练集上随机 NTK 子矩阵的逆。#footnote[不幸的是，在没有 Newton 张量时，@eq:dynamical-helper-a 中升/降样本指标对齐得不好。（事实上，问题真正开始于 @eq:preactivation-update-redux-free 更新中双降的 $tilde(alpha)$ 指标。）如果愿意，你可以通过明智地使用恒等矩阵如 $delta_(tilde(alpha)_1 tilde(alpha)_2)$ 和 $delta^(tilde(alpha)_3 tilde(alpha)_4)$ 来修复。不过这种用法会让呈现过度杂乱，可能不值得，尽管这种指标对齐提供了额外清晰性和#emph[类型安全]。]

特别地，对足够小的 $eta$，当步数变大 $t arrow.r oo$ 时，残余误差 $z_(m \; tilde(alpha)_2)^(upright("F")) \( t \) - y_(m \; tilde(alpha)_2)$ 指数消失 @eq:free-training-converges。因此，一般输入 $delta in cal(D)$ 的预测 @eq:free-solution-general 将指数收敛到

$ z_(i \; delta)^(upright("F")) \( t = oo \) = z_(i \; delta) - sum_(j \, k \, tilde(alpha)_1 \, tilde(alpha)_2) hat(H)_(i j \; delta tilde(alpha)_1) (hat(H)^(- 1))_(j k)^(tilde(alpha)_1 tilde(alpha)_2) (z_(k \; tilde(alpha)_2) - y_(k \; tilde(alpha)_2)) thin . $<eq:free-solution-general-end-of-time>

虽然这里我们取了大步数极限，指数收敛意味着对任何满足 $T gt.tilde \( eta hat(H) \)^(- 1)$ 的步数 $T$，预测误差都将指数接近其最终 $T arrow.r oo$ 值。

事实上，只要关掉 dNTK 和 ddNTK，这个解 @eq:free-solution-general-end-of-time 精确匹配我们在 @subsec:giant-plus-small 中用 Newton 张量 @eq:newton-step-generalized-first 经第一个更新 @eq:second-order-update-per-component 后本会得到的解。这意味着在有限宽出现的#emph[算法依赖]完全由于 NTK 微分的存在及由此产生的非线性动力学。

==== 相互作用理论：动态 NTK 与 dNTK
<interacting-theory-dynamical-ntk-and-dntk>
现在让我们把非零 dNTK 和 ddNTK 纳入分析。为此，我们需要把动态网络输出和动态 NTK 都分解为

$ z_(i \; delta) \( t \) equiv z_(i \; delta)^(upright("F")) \( t \) + z_(i \; delta)^(upright("I")) \( t \) thin \, $<eq:free-interaction-decomposition-it-is-physics>

$ H_(i j \; delta tilde(alpha)) \( t \) equiv hat(H)_(i j \; delta tilde(alpha)) + H_(i j \; delta tilde(alpha))^(upright("I")) \( t \) thin . $<eq:free-interaction-decomposition-for-NTK>

这里对网络输出，$z_(i \; delta)^(upright("F")) \( t \)$ 是#emph[自由]部分，满足线性差分方程 @eq:preactivation-update-redux-free，解由 @eq:free-solution-general 给出；$z_(i \; delta)^(upright("I")) \( t \)$ 是#emph[相互作用]部分，封装所有非零 NTK 微分导致的修正。类似地，对 NTK，$hat(H)_(i j \; delta tilde(alpha))$ 是与步无关的或#emph[自由]部分，固定在初始化；$H_(i j \; delta tilde(alpha))^(upright("I")) \( t \)$ 是动态依赖步的或#emph[相互作用] NTK。由于自由极限中 $z_(i \; delta)^(upright("I")) \( t \)$ 和 $H_(i j \; delta tilde(alpha))^(upright("I")) \( t \)$ 都不存在，$accent(upright("d") H, ̂) \, thin accent(upright("dd")_(upright("I")) H, ̂) \, thin accent(upright("dd")_(upright("II")) H, ̂) arrow.r 0$，在领头阶我们预期它们是这些对象的线性组合，示意性地

$ z^(upright("I")) \( t \) & = \[ "项" med 0 \] \( t \) med accent(upright("d") H, ̂) + \[ "项" med 1 \] \( t \) med accent(upright("dd")_(upright("I")) H, ̂) + \[ "项" med 2 \] \( t \) med accent(upright("dd")_(upright("II")) H, ̂) thin \,\
H^(upright("I")) \( t \) & = \[ tilde("项") med 0 \] \( t \) med accent(upright("d") H, ̂) + \[ tilde("项") med 1 \] \( t \) med accent(upright("dd")_(upright("I")) H, ̂) + \[ tilde("项") med 2 \] \( t \) med accent(upright("dd")_(upright("II")) H, ̂) thin \, $<eq:linear-combo>

其中各种张量将有各种时间依赖。这反过来意味着 $z_(i \; delta)^(upright("I")) \( t \)$ 或 $H_(i j \; delta tilde(alpha))^(upright("I")) \( t \)$ 与 $accent(upright("d") H, ̂) \, accent(upright("dd")_(upright("I")) H, ̂) \, accent(upright("dd")_(upright("II")) H, ̂)$ 之一的任何乘积在领头阶都可忽略，这是我们能系统用微扰论求解这些非线性动力学的主要原因。最后，网络输出和 NTK 的相互作用部分初始条件必须满足

$ z_(i \; delta)^(upright("I")) \( t = 0 \) = 0 thin \, $<eq:interacting-piece-time-initial-condition>

$ H_(i j \; delta tilde(alpha))^(upright("I")) \( t = 0 \) = 0 thin \, $<eq:interacting-piece-NTK-time-initial-condition>

因为网络输出的自由部分在初始化时已满足 $z_(i \; delta)^(upright("F")) \( t = 0 \) = z_(i \; delta)$，而 NTK 的自由部分与步无关，因而#emph[就是]初始化时的 NTK。记住这些，现在我们的目标是求 $z_(i \; delta)^(upright("I")) \( t \)$ 的解，使完整网络输出 $z_(i \; delta) \( t \)$、相互作用 NTK $H_(i j \; delta tilde(alpha))^(upright("I")) \( t \)$ 和动态 dNTK $upright("d") H_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) \( t \)$ 共同在 $1 \/ n$ 领头阶满足耦合非线性动力学 @eq:preactivation-update-redux、@eq:NTK-update-redux 和 @eq:dNTK-update-redux。

首先算 dNTK 的动力学。由 @eq:dNTK-update-redux 我们看到 dNTK 的更新由残余训练误差 $z_(i \; tilde(alpha)) \( t \) - y_(i \; tilde(alpha))$ 提供源。用网络输出分解 @eq:free-interaction-decomposition-it-is-physics 和初始条件，

$ upright("d") H_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) \( t = 0 \) = accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) thin \, $

迭代动力学后我们有

$  & upright("d") H_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) \( t \) thin\
= & accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) - sum_(j \, tilde(alpha)) (accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha)) + accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha)) + accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_2 i_1 j \; delta_0 delta_2 delta_1 tilde(alpha))) thin\
 & #h(2em) #h(2em) times {eta sum_(s = 0)^(t - 1) [z_(j \; tilde(alpha))^(upright("F")) \( s \) + z_(j \; tilde(alpha))^(upright("I")) \( s \) - y_(j \; tilde(alpha))]} thin\
= & accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) - #h(-0.17em) #h(-0.17em) sum_(j \, tilde(alpha)) #h(-0.17em) (accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha)) #h(-0.17em) + #h(-0.17em) accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha)) #h(-0.17em) + #h(-0.17em) accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_2 i_1 j \; delta_0 delta_2 delta_1 tilde(alpha)) #h(-0.17em)) #h(-0.17em) a_(j \; tilde(alpha)) \( t \) thin . $<eq:dNTK-time-dependent-solution-semiformal>

这里最后一步，我们先如前所述丢掉 $z_(i \; delta)^(upright("I")) \( t \)$ 与 $accent(upright("dd")_(upright("I")) H, ̂)$ 的乘积，然后代入动力学辅助函数 @eq:dynamical-helper-a。现在代入 @eq:dynamical-helper-a 的最终表达式并把 NTK 逆的涨落部分作为次领头忽略，我们得到动态 dNTK 的表达式：

$  & accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) \( t \) thin\
= & accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) - sum_(k \, tilde(alpha)_1 \, tilde(alpha)_2) (accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha)_1) + accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_1 i_2 j \; delta_0 delta_1 delta_2 tilde(alpha)_1) + accent(upright("dd")_(upright("II")) H, ̂)_(i_0 i_2 i_1 j \; delta_0 delta_2 delta_1 tilde(alpha)_1)) thin\
 & #h(2em) #h(2em) times tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) {z_(j \; tilde(alpha)_2) - y_(j \; tilde(alpha)_2) - [z_(j \; tilde(alpha)_2)^(upright("F")) \( t \) - y_(j \; tilde(alpha)_2)]} thin . $<eq:dNTK-time-dependent-solution>

特别地，花括号中的量表示初始化与第 $t$ 步训练误差之差：这个差越大——即残余训练误差下降越多——dNTK 演化越大，元特征函数也演化越多，在训练过程中经历它们自己形式的#emph[元表征学习]。

接下来，用我们对网络输出和 NTK 的分解 @eq:free-interaction-decomposition-it-is-physics 和 @eq:free-interaction-decomposition-for-NTK，我们可以把 NTK 动力学 @eq:NTK-update-redux 改写为相互作用 NTK 的差分方程：

$  & H_(i_1 i_2 \; delta_1 delta_2)^(upright("I")) \( t + 1 \) thin\
= & H_(i_1 i_2 \; delta_1 delta_2)^(upright("I")) \( t \) - eta sum_(j \, tilde(alpha)) #scale(x: 180%, y: 180%)[\(] upright("d") H_(i_1 i_2 j \; delta_1 delta_2 tilde(alpha)) \( t \) + upright("d") H_(i_2 i_1 j \; delta_2 delta_1 tilde(alpha)) \( t \) #scale(x: 180%, y: 180%)[\)] [z_(j \; tilde(alpha))^(upright("F")) \( t \) - y_(j \; tilde(alpha))] thin\
 & + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) (accent(upright("dd")_(upright("I")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2) + accent(upright("dd")_(upright("I")) H, ̂)_(i_2 i_1 j_1 j_2 \; delta_2 delta_1 tilde(alpha)_1 tilde(alpha)_2) + 2 accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2)) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times [z_(j_1 \; tilde(alpha)_1)^(upright("F")) \( t \) - y_(j_1 \; tilde(alpha)_1)] [z_(j_2 \; tilde(alpha)_2)^(upright("F")) \( t \) - y_(j_2 \; tilde(alpha)_2)] thin . $<eq:interacting-NTK-dynamics-unsimplified>

这里再次，我们丢掉了右边网络输出的相互作用部分，因为它总乘以 dNTK 或 ddNTK，因此在 $1 \/ n$ 中次领头。为记号方便，把残余训练误差自由部分 @eq:free-solution-training 记为

$ epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \) equiv z_(j \; tilde(alpha))^(upright("F")) \( t \) - y_(j \; tilde(alpha)) thin \, $<eq:free-residual-training-error>

并代入动态 dNTK 的解 @eq:dNTK-time-dependent-solution，我们得到

$  & H_(i_1 i_2 \; delta_1 delta_2)^(upright("I")) \( t + 1 \) - H_(i_1 i_2 \; delta_1 delta_2)^(upright("I")) \( t \) thin\
= & - eta sum_(j \, tilde(alpha)) #scale(x: 180%, y: 180%)[\(] accent(upright("d") H, ̂)_(i_1 i_2 j \; delta_1 delta_2 tilde(alpha)) + accent(upright("d") H, ̂)_(i_2 i_1 j \; delta_2 delta_1 tilde(alpha)) #scale(x: 180%, y: 180%)[\)] epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \) thin\
 & + eta sum_(j \, k \, tilde(alpha) \, tilde(alpha)_1 \, tilde(alpha)_2) #scale(x: 180%, y: 180%)[\(] accent(upright("dd")_(upright("I")) H, ̂)_(i_1 i_2 j k \; delta_1 delta_2 tilde(alpha) tilde(alpha)_1) + accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 j k \; delta_1 delta_2 tilde(alpha) tilde(alpha)_1) + accent(upright("dd")_(upright("II")) H, ̂)_(i_1 j i_2 k \; delta_1 tilde(alpha) delta_2 tilde(alpha)_1) thin\
 & #h(2em) #h(2em) quad med + accent(upright("dd")_(upright("I")) H, ̂)_(i_2 i_1 j k \; delta_2 delta_1 tilde(alpha) tilde(alpha)_1) + accent(upright("dd")_(upright("II")) H, ̂)_(i_2 i_1 j k \; delta_2 delta_1 tilde(alpha) tilde(alpha)_1) + accent(upright("dd")_(upright("II")) H, ̂)_(i_2 j i_1 k \; delta_2 tilde(alpha) delta_1 tilde(alpha)_1) #scale(x: 180%, y: 180%)[\)] thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \) [z_(k \; tilde(alpha)_2) - y_(k \; tilde(alpha)_2) - epsilon.alt_(k \; tilde(alpha)_2)^(upright("F")) \( t \)] thin\
 & + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) (accent(upright("dd")_(upright("I")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2) + accent(upright("dd")_(upright("I")) H, ̂)_(i_2 i_1 j_1 j_2 \; delta_2 delta_1 tilde(alpha)_1 tilde(alpha)_2) + 2 accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2)) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( t \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( t \) thin . $<eq:interacting-NTK-dynamics-unsimplified-substituted>

特别地，右边步依赖完全用自由残余训练误差 $epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \)$ 表达，每一项关于 $epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \)$ 是线性或二次的。因此，为求解这个差分方程并得到 $H_(i_1 i_2 \; delta_1 delta_2)^(upright("I")) \( t \)$，我们只需计算这些项之和。

其中一个和——关于自由残余训练误差线性的那个——是我们已在 @eq:dynamical-helper-a 计算的动力学辅助函数 $a_(j \; tilde(alpha)) \( t \) equiv eta sum_(s = 0)^(t - 1) epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \)$。另一种和关于自由残余训练误差二次，将定义第二个动力学辅助函数：

$  & b_(j_1 j_2 \; tilde(alpha)_1 tilde(alpha)_2) \( t \) thin\
equiv & eta sum_(s = 0)^(t - 1) epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( t \) epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( t \) thin\
= & eta #h(-0.17em) #h(-0.17em) sum_(k_1 \, k_2 \, tilde(alpha)_3 \, tilde(alpha)_4) sum_(s = 0)^(t - 1) #h(-0.17em) [(I - eta hat(H))^s]_(j_1 k_1 \; tilde(alpha)_1 tilde(alpha)_3) #h(-0.17em) #h(-0.17em) [(I - eta hat(H))^s]_(j_2 k_2 \; tilde(alpha)_2 tilde(alpha)_4) #h(-0.17em) #h(-0.17em) (z_(k_1 \; tilde(alpha)_3) - y_(k_1 \; tilde(alpha)_3)) (z_(k_2 \; tilde(alpha)_4) - y_(k_2 \; tilde(alpha)_4)) thin\
= & sum_(tilde(alpha)_3 \, tilde(alpha)_4) #h(-0.17em) #h(-0.17em) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) [(z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) - epsilon.alt_(j_1 \; tilde(alpha)_3)^(upright("F")) \( t \) epsilon.alt_(j_2 \; tilde(alpha)_4)^(upright("F")) \( t \)] + O #h(-0.17em) (1 / n) thin . $<eq:dynamical-helper-b>

为计算这个和，我们再次用了自由残余训练误差表达式 @eq:free-solution-training 连同步演化算子定义 @eq:unitary-operator-at-least-in-continuum-limit-with-imaginary-time。然后我们把训练集的随机 NTK $hat(H)_(i j \; tilde(alpha)_1 tilde(alpha)_2)$ 替换为其均值 $delta_(i j) H_(tilde(alpha)_1 tilde(alpha)_2)$，代价是次领头修正，并像 @eq:dynamical-helper-a 中那样正式完成几何求和。最后一步操作产生一个#emph[反演张量] $X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4)$，由

$ delta_(med tilde(alpha)_5)^(tilde(alpha)_1) delta_(med tilde(alpha)_6)^(tilde(alpha)_2) = & sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) 1 / eta [delta_(tilde(alpha)_3 tilde(alpha)_5) delta_(tilde(alpha)_4 tilde(alpha)_6) - \( delta_(tilde(alpha)_3 tilde(alpha)_5) - eta tilde(H)_(tilde(alpha)_3 tilde(alpha)_5) \) \( delta_(tilde(alpha)_4 tilde(alpha)_6) - eta tilde(H)_(tilde(alpha)_4 tilde(alpha)_6) \)] thin\
= & sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (tilde(H)_(tilde(alpha)_3 tilde(alpha)_5) delta_(tilde(alpha)_4 tilde(alpha)_6) + delta_(tilde(alpha)_3 tilde(alpha)_5) tilde(H)_(tilde(alpha)_4 tilde(alpha)_6) - eta tilde(H)_(tilde(alpha)_3 tilde(alpha)_5) tilde(H)_(tilde(alpha)_4 tilde(alpha)_6)) thin . $<eq:implicit-X-tensor>

隐式定义。这个张量是熟悉的用于矩阵几何求和的反演矩阵 $X_(upright("I"))^(tilde(alpha)_1 tilde(alpha)_2) equiv tilde(H)^(tilde(alpha)_1 tilde(alpha)_2)$ 的推广，它满足

$ delta_(med tilde(alpha)_3)^(tilde(alpha)_1) = sum_(tilde(alpha)_2 in cal(A)) X_(upright("I"))^(tilde(alpha)_1 tilde(alpha)_2) 1 / eta [delta_(tilde(alpha)_2 tilde(alpha)_3) - \( delta_(tilde(alpha)_2 tilde(alpha)_3) - eta tilde(H)_(tilde(alpha)_2 tilde(alpha)_3) \)] = sum_(tilde(alpha)_2 in cal(A)) X_(upright("I"))^(tilde(alpha)_1 tilde(alpha)_2) tilde(H)_(tilde(alpha)_2 tilde(alpha)_3) thin \, $

并出现在动力学辅助函数 $a_(j \; tilde(alpha)) \( t \)$（@eq:dynamical-helper-a）的最后表达式里。趁我们像激活神经元一样火热，也定义用于自由残余训练误差三次求和的最后一个动力学辅助函数：

$  & c_(j_1 j_2 j_3 \; tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) \( t \) thin\
equiv & eta sum_(s = 0)^t epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( t \) epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( t \) epsilon.alt_(j_3 \; tilde(alpha)_3)^(upright("F")) \( t \) thin\
= & sum_(tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) #scale(x: 180%, y: 180%)[\[] (z_(k_1 \; tilde(alpha)_4) - y_(k_1 \; tilde(alpha)_4)) (z_(k_2 \; tilde(alpha)_5) - y_(k_2 \; tilde(alpha)_5)) (z_(k_3 \; tilde(alpha)_6) - y_(k_3 \; tilde(alpha)_6)) thin\
 & quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad - epsilon.alt_(j_1 \; tilde(alpha)_4)^(upright("F")) \( t \) thin epsilon.alt_(j_2 \; tilde(alpha)_5)^(upright("F")) \( t \) thin epsilon.alt_(j_3 \; tilde(alpha)_6)^(upright("F")) \( t \) #scale(x: 180%, y: 180%)[\]] + #h(-0.17em) O #h(-0.17em) (1 / n) thin . $<eq:dynamical-helper-c>

这种情况下反演张量 $X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6)$ 由

$  & delta_(med tilde(alpha)_7)^(tilde(alpha)_1) delta_(med tilde(alpha)_8)^(tilde(alpha)_2) delta_(med tilde(alpha)_9)^(tilde(alpha)_3) thin\
= & sum_(tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) #scale(x: 240%, y: 240%)[\[] #scale(x: 180%, y: 180%)[\(] tilde(H)_(tilde(alpha)_4 tilde(alpha)_7) delta_(tilde(alpha)_5 tilde(alpha)_8) delta_(tilde(alpha)_6 tilde(alpha)_9) + delta_(tilde(alpha)_4 tilde(alpha)_7) tilde(H)_(tilde(alpha)_5 tilde(alpha)_8) delta_(tilde(alpha)_6 tilde(alpha)_9) + delta_(tilde(alpha)_4 tilde(alpha)_7) delta_(tilde(alpha)_5 tilde(alpha)_8) tilde(H)_(tilde(alpha)_6 tilde(alpha)_9) #scale(x: 180%, y: 180%)[\)] thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) quad - eta #scale(x: 180%, y: 180%)[\(] tilde(H)_(tilde(alpha)_4 tilde(alpha)_7) tilde(H)_(tilde(alpha)_5 tilde(alpha)_8) delta_(tilde(alpha)_6 tilde(alpha)_9) + tilde(H)_(tilde(alpha)_4 tilde(alpha)_7) delta_(tilde(alpha)_5 tilde(alpha)_8) tilde(H)_(tilde(alpha)_6 tilde(alpha)_9) + delta_(tilde(alpha)_4 tilde(alpha)_7) tilde(H)_(tilde(alpha)_5 tilde(alpha)_8) tilde(H)_(tilde(alpha)_6 tilde(alpha)_9) #scale(x: 180%, y: 180%)[\)]\
 & #h(2em) #h(2em) #h(2em) #h(2em) quad + eta^2 #scale(x: 180%, y: 180%)[\(] tilde(H)_(tilde(alpha)_4 tilde(alpha)_7) tilde(H)_(tilde(alpha)_5 tilde(alpha)_8) tilde(H)_(tilde(alpha)_6 tilde(alpha)_9) #scale(x: 180%, y: 180%)[\)] #scale(x: 240%, y: 240%)[\]] thin . $<eq:implicit-X3-tensor>

隐式定义。本质上，这三个动力学辅助函数编码自由残余训练误差 $epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \)$ 各种几何求和的步依赖。注意我们有

$ a_(j_1 \; tilde(alpha)_1) \( t = 0 \) = 0 thin \, $<eq:a-init-vanish>

$ b_(j_1 j_2 \; tilde(alpha)_1 tilde(alpha)_2) \( t = 0 \) = 0 thin \, $<eq:b-init-vanish>

$ c_(j_1 j_2 j_3 \; tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) \( t = 0 \) = 0 thin \, $<eq:c-init-vanish>

因此它们在初始化时都消失，而训练结束时我们有

$ a_(j_1 \; tilde(alpha)_1) \( oo \) = #h(-0.17em) sum_(tilde(alpha)_2) X_(upright("I"))^(tilde(alpha)_1 tilde(alpha)_2) (z_(j_1 \; tilde(alpha)_2) - y_(j_1 \; tilde(alpha)_2)) + O #h(-0.17em) (1 / n) thin \, $<eq:a-end>

$ b_(j_1 j_2 \; tilde(alpha)_1 tilde(alpha)_2) \( oo \) = #h(-0.17em) #h(-0.17em) sum_(tilde(alpha)_3 \, tilde(alpha)_4) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) + O #h(-0.17em) (1 / n) thin \, $<eq:b-end>

$ c_(j_1 j_2 j_3 \; tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) \( oo \) = #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin $

$ + O #h(-0.17em) (1 / n) thin \, $<eq:c-end>

因为自由残余训练误差 $epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \)$ 指数快速消失，参见 @eq:free-training-converges。

借助前两个动力学辅助函数，我们可以半紧凑地把相互作用 NTK 差分方程 @eq:interacting-NTK-dynamics-unsimplified-substituted 的解写成

$  & H_(i_1 i_2 \; delta_1 delta_2)^(upright("I")) \( t \) thin\
= & - sum_(j \, tilde(alpha)) #scale(x: 180%, y: 180%)[\(] accent(upright("d") H, ̂)_(i_1 i_2 j \; delta_1 delta_2 tilde(alpha)) + accent(upright("d") H, ̂)_(i_2 i_1 j \; delta_2 delta_1 tilde(alpha)) #scale(x: 180%, y: 180%)[\)] a_(j \; tilde(alpha)) \( t \) thin\
 & + sum_(j \, k \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3) #h(-0.17em) #h(-0.17em) #scale(x: 180%, y: 180%)[\(] accent(upright("dd")_(upright("I")) H, ̂)_(i_1 i_2 j k \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2) + accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 j k \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2) + accent(upright("dd")_(upright("II")) H, ̂)_(i_1 j i_2 k \; delta_1 tilde(alpha)_1 delta_2 tilde(alpha)_2) thin\
 & #h(2em) #h(2em) med med + accent(upright("dd")_(upright("I")) H, ̂)_(i_2 i_1 j k \; delta_2 delta_1 tilde(alpha)_1 tilde(alpha)_2) + accent(upright("dd")_(upright("II")) H, ̂)_(i_2 i_1 j k \; delta_2 delta_1 tilde(alpha)_1 tilde(alpha)_2) + accent(upright("dd")_(upright("II")) H, ̂)_(i_2 j i_1 k \; delta_2 tilde(alpha)_1 delta_1 tilde(alpha)_2) #scale(x: 180%, y: 180%)[\)] thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times tilde(H)^(tilde(alpha)_2 tilde(alpha)_3) #scale(x: 180%, y: 180%)[\[] (z_(k \; tilde(alpha)_3) - y_(k \; tilde(alpha)_3)) a_(j \; tilde(alpha)_1) \( t \) - b_(j k \; tilde(alpha)_1 tilde(alpha)_3) \( t \) #scale(x: 180%, y: 180%)[\]] thin\
 & + eta / 2 #h(-0.17em) #h(-0.17em) sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) #h(-0.17em) #h(-0.17em) #h(-0.17em) (accent(upright("dd")_(upright("I")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2) + accent(upright("dd")_(upright("I")) H, ̂)_(i_2 i_1 j_1 j_2 \; delta_2 delta_1 tilde(alpha)_1 tilde(alpha)_2) + 2 accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 j_1 j_2 \; delta_1 delta_2 tilde(alpha)_1 tilde(alpha)_2)) #h(-0.17em) b_(j_1 j_2 \; tilde(alpha)_1 tilde(alpha)_2) \( t \) thin . $<eq:interacting-NTK-solution>

快速健全性检查：由于辅助函数在初始化时消失（@eq:a-init-vanish 和 @eq:b-init-vanish），相互作用 NTK 的零初始条件 @eq:interacting-piece-NTK-time-initial-condition 满足。我们也可以代入 @eq:a-end 和 @eq:b-end 计算训练结束时 NTK 的变化。特别地，我们看到 NTK 变化越大，特征函数演化越多。因此初始误差越大，训练过程中表征学习越多。

最后，我们需要确定网络输出相互作用部分 $z_(i \; delta)^(upright("I")) \( t \)$ 的步依赖。把自由-相互作用分解 @eq:free-interaction-decomposition-it-is-physics 代入网络输出动力学 @eq:preactivation-update-redux，并利用自由部分满足与步无关演化方程 @eq:gd-as-matrix-multiplication 这一事实，我们可重新整理各项，得到仅关于相互作用部分的动力学方程：

$ z_(i \; delta)^(upright("I")) \( t + 1 \) = z_(i \; delta)^(upright("I")) \( t \) - sum_(j \, tilde(alpha)) eta thin hat(H)_(i j \; delta tilde(alpha)) thin z_(j \; tilde(alpha))^(upright("I")) \( t \) + eta thin bb(F)_(i \; delta) \( t \) thin . $<eq:gd-interacting-piece>

这里我们定义了#emph[阻尼力]：

$ bb(F)_(i \; delta) \( t \) equiv & - sum_(j \, tilde(alpha)) H_(i j \; delta tilde(alpha))^(upright("I")) \( t \) thin epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \) + eta / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) upright("d") H_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) \( t \) thin epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( t \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( t \) thin\
 & - eta^2 / 6 sum_(j_1 \, j_2 \, j_3 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) thin epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( t \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( t \) thin epsilon.alt_(j_3 \; tilde(alpha)_3)^(upright("F")) \( t \) thin . $<eq:damping-force-definition>

由于我们有相互作用 NTK 和 dNTK 动力学用自由残余训练误差解 $epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \)$ 表示的表达式 @eq:interacting-NTK-solution 和 @eq:dNTK-time-dependent-solution，这个阻尼力是步 $t$ 的显式已知函数。

现在让我们尝试把这个差分方程 @eq:gd-interacting-piece 的解隐式表达为步的求和。首先对训练集 $tilde(alpha) in cal(A)$ 中的输入，输出相互作用部分的动力学 @eq:gd-interacting-piece 约化为一阶非齐次线性差分方程，阻尼力破坏了齐次性：

$ z_(i \; tilde(alpha))^(upright("I")) \( t + 1 \) = sum_(j \, tilde(alpha)_1) (I_(i j \; tilde(alpha) tilde(alpha)_1) - eta hat(H)_(i j \; tilde(alpha) tilde(alpha)_1)) z_(j \; tilde(alpha)_1)^(upright("I")) #h(-0.17em) \( t \) + eta thin bb(F)_(i \; tilde(alpha)) \( t \) thin . $

我们可以正式把这个方程解为阻尼力与自由步演化算子 @eq:unitary-operator-at-least-in-continuum-limit-with-imaginary-time 的卷积：

$ z_(i \; tilde(alpha))^(upright("I")) \( t \) = eta sum_(s = 0)^(t - 1) sum_(j \, tilde(alpha)_1) U_(i j \; tilde(alpha) tilde(alpha)_1) #h(-0.17em) \( t - 1 - s \) thin bb(F)_(j \; tilde(alpha)_1) #h(-0.17em) \( s \) thin \, $<eq:interacting-solution-training-formal>

它满足初始条件 $z_(i \; tilde(alpha))^(upright("I")) \( t = 0 \) = 0$。把这个结果代回一般输入 $delta in cal(D)$ 的动力学方程 @eq:gd-interacting-piece，我们随后可以求出这些一般输入的网络输出相互作用部分的解：

$ z_(i \; delta)^(upright("I")) \( t \) = eta sum_(s = 0)^(t - 1) [bb(F)_(i \; delta) \( s \) - sum_(j \, tilde(alpha)) hat(H)_(i j \; delta tilde(alpha)) thin z_(j \; tilde(alpha))^(upright("I")) \( s \)] thin . $<eq:interacting-solution-general-formal>

为进一步简化这些表达式，我们需要算出一个卷积和：

$ eta sum_(s = 0)^(t - 1) z_(j \; tilde(alpha))^(upright("I")) \( s \) = & eta^2 sum_(s = 0)^(t - 1) sum_(tilde(s) = 0)^(s - 1) sum_(k \, tilde(alpha)_1) U_(j k \; tilde(alpha) tilde(alpha)_1) #h(-0.17em) \( s - 1 - tilde(s) \) thin bb(F)_(k \; tilde(alpha)_1) #h(-0.17em) \( tilde(s) \) thin\
= & eta sum_(u = 0)^(t - 2) sum_(k \, tilde(alpha)_1) [eta sum_(tilde(u) = 0)^(t - u - 2) U_(j k \; tilde(alpha) tilde(alpha)_1) #h(-0.17em) \( tilde(u) \)] bb(F)_(k \; tilde(alpha)_1) #h(-0.17em) \( u \) thin\
= & eta sum_(u = 0)^(t - 2) sum_(k \, m \, tilde(alpha)_1 \, tilde(alpha)_2) (hat(H)^(- 1))_(j m)^(tilde(alpha) tilde(alpha)_2) [I - U \( t - u - 1 \)]_(m k \; tilde(alpha)_2 tilde(alpha)_1) bb(F)_(k \; tilde(alpha)_1) \( u \) thin\
= & sum_(m \, tilde(alpha)_2) (hat(H)^(- 1))_(j m)^(tilde(alpha) tilde(alpha)_2) {[eta sum_(u = 0)^(t - 2) bb(F)_(m \; tilde(alpha)_2) \( u \)] + [eta bb(F)_(m \; tilde(alpha)_2) \( t - 1 \) - z_(m \; tilde(alpha)_2)^(upright("I")) \( t \)]} thin\
= & sum_(m \, tilde(alpha)_2) (hat(H)^(- 1))_(j m)^(tilde(alpha) tilde(alpha)_2) {[eta sum_(u = 0)^(t - 1) bb(F)_(m \; tilde(alpha)_2) \( u \)] - z_(m \; tilde(alpha)_2)^(upright("I")) \( t \)} thin \, $

逐步地，第一行我们用了形式解表达式 @eq:interacting-solution-training-formal；第二行我们先像 $sum_(s = 0)^(t - 1) sum_(tilde(s) = 0)^(s - 1) = sum_(tilde(s) = 0)^(t - 2) sum_(s = tilde(s) + 1)^(t - 1)$ 那样颠倒求和顺序，然后用新变量 $u equiv tilde(s)$ 和 $tilde(u) equiv s - 1 - tilde(s)$ 重写这些和；第三行像 @eq:dynamical-helper-a 那样精确完成几何求和；第四行我们使用形式解 @eq:interacting-solution-training-formal 在第 $t$ 步的值；最后一行我们合并项以扩展对阻尼力求和的极限。把这个求值代回 $z_(i \; delta)^(upright("I")) \( t \)$ 的形式解 @eq:interacting-solution-general-formal，我们得到稍不那么形式的解：

$ z_(i \; delta)^(upright("I")) \( t \) = & eta sum_(s = 0)^(t - 1) [bb(F)_(i \; delta) \( s \) - sum_(tilde(alpha)_1 \, tilde(alpha)_2) H_(delta tilde(alpha)_1) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) bb(F)_(i \; tilde(alpha)_2) \( s \)] + sum_(tilde(alpha)_1 \, tilde(alpha)_2) H_(delta tilde(alpha)_1) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) z_(i \; tilde(alpha)_2)^(upright("I")) \( t \) + O #h(-0.17em) (1 / n^2) thin . $<eq:interacting-solution-general>

这个结果中我们把随机 NTK 替换为其均值 $hat(H)_(i j \; delta_1 delta_2) arrow.r delta_(i j) H_(delta_1 \, delta_2)$，因为每一项否则已正比于 dNTK 或 ddNTK。快速健全性检查：注意对训练集输入 $delta arrow.r tilde(alpha) in cal(A)$，这个一般表达式在 $z_(i \; tilde(alpha))^(upright("I")) \( t \)$ 上约化为恒等式。

最终我们关心的是训练结束时的相互作用解 $t arrow.r oo$。和之前一样，假设 $eta$ 与随机 NTK 的乘积足够小，使自由步演化算子

$ lim_(t arrow.r oo) U \( t \) prop exp #h(-0.17em) (- eta hat(H) t) thin \, $<eq:step-evolution-operator-coverge>

指数衰减到零。#footnote[注意由于步演化算子 $U \( t \)$ 在 @eq:unitary-operator-at-least-in-continuum-limit-with-imaginary-time 中由#emph[与步无关] NTK $hat(H)_(i j \; delta tilde(alpha))$ 构造，这个收敛条件与脚注 @footnote:convergence-dynamics 中讨论的自由分析相同。] 那么对训练输入，网络输出的相互作用部分 $z_(i \; tilde(alpha))^(upright("I")) \( t \)$ 将指数收敛到零：

$ lim_(t arrow.r oo) z_(i \; tilde(alpha))^(upright("I")) \( t \) = 0 thin . $<eq:interacting-training-converge>

为看出这为何成立，注意阻尼力 @eq:damping-force-definition 指数衰减

$ lim_(s arrow.r oo) bb(F) \( s \) prop exp #h(-0.17em) (- eta hat(H) s) thin \, $

因为其领头行为线性正比于自由残余训练误差 $epsilon.alt_(j \; tilde(alpha))^(upright("F")) \( t \)$。结合 @eq:step-evolution-operator-coverge，这意味着相互作用解 @eq:interacting-solution-training-formal 按

$ lim_(t arrow.r oo) z_(i \; tilde(alpha))^(upright("I")) \( t \) & = eta lim_(t arrow.r oo) sum_(s = 0)^(t - 1) sum_(j \, tilde(alpha)_1) U_(i j \; tilde(alpha) tilde(alpha)_1) #h(-0.17em) \( t - 1 - s \) thin bb(F)_(j \; tilde(alpha)_1) #h(-0.17em) \( s \)\
 & prop lim_(t arrow.r oo) {eta t thin exp #h(-0.17em) [- \( t - 1 \) eta hat(H)]} = 0 thin \, $<eq>

收敛，比自由解 $z_(i \; tilde(alpha))^(upright("F")) \( t \) prop exp \( - hat(H) t \)$ 的收敛稍慢。因此总体上训练算法收敛：

$ lim_(t arrow.r oo) z_(i \; tilde(alpha)) \( t \) - y_(i \; tilde(alpha)) = lim_(t arrow.r oo) [z_(i \; tilde(alpha))^(upright("F")) \( t \) + z_(i \; tilde(alpha))^(upright("I")) \( t \)] - y_(i \; tilde(alpha)) = 0 thin \, $<eq:gd-training-converge>

其中我们也用了自由解 @eq:free-training-converges。#footnote[记住本节我们已不再显式标明有 $O #h(-0.17em) (1 \/ n^2)$ 修正。回忆完全训练条件 @eq:fully-trained-condition-really，这个结果 @eq:gd-training-converge 应理解为在这样的修正下成立，参见两步解 @eq:two-step-twice-reduced-error 中情况类似。] 顺带一提，也可能有更广泛兴趣的是，这整体表明对有限宽非零深度的现实深度神经网络，梯度下降指数快速收敛到零误差最小值，误差至多在有效理论截断 $L \/ n$ 中二次。

对一般输入，输出的相互作用部分 $z_(i \; delta)^(upright("I")) \( t \)$ 由表达式 @eq:interacting-solution-general 给出。考虑到训练集上的收敛 @eq:interacting-training-converge，训练结束极限中的表达式约化为

$ lim_(t arrow.r oo) z_(i \; delta)^(upright("I")) \( t \) = [eta sum_(s = 0)^oo bb(F)_(i \; delta) \( s \)] - sum_(tilde(alpha)_1 \, tilde(alpha)_2) H_(delta tilde(alpha)_1) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) [eta sum_(s = 0)^oo bb(F)_(i \; tilde(alpha)_2) \( s \)] thin . $<eq:interacting-solution-in-limit>

因此剩下只需对阻尼力执行无穷求和：

$ eta sum_(s = 0)^oo bb(F)_(i \; delta) \( s \) equiv & - sum_(j \, tilde(alpha)_1) #scale(x: 300%, y: 300%)[\[] eta sum_(s = 0)^oo H_(i j \; delta tilde(alpha)_1)^(upright("I")) \( s \) thin epsilon.alt_(j \; tilde(alpha)_1)^(upright("F")) \( s \) #scale(x: 300%, y: 300%)[\]] thin\
 & + eta / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) #scale(x: 300%, y: 300%)[\[] eta sum_(s = 0)^oo upright("d") H_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) \( s \) thin epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( s \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( s \) #scale(x: 300%, y: 300%)[\]] thin\
 & - eta^2 / 6 sum_(j_1 \, j_2 \, j_3 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3) #scale(x: 300%, y: 300%)[\[] eta sum_(s = 0)^oo accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) thin epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( s \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( s \) thin epsilon.alt_(j_3 \; tilde(alpha)_3)^(upright("F")) \( s \) #scale(x: 300%, y: 300%)[\]] thin . $<eq:sums-to-evaluate-to-win>

第三个和正是第三个动力学辅助函数 $c_(j_1 j_2 j_3 \; tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) \( t \)$ 的训练结束极限，我们已在 @eq:c-end 算出，给出

$  & eta sum_(s = 0)^oo accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) thin epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( s \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( s \) thin epsilon.alt_(j_3 \; tilde(alpha)_3)^(upright("F")) \( s \) thin\
= & #h(-0.17em) #h(-0.17em) sum_(tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin . $<eq:ddNTK-time-dependent-solution-sum>

于是还剩两个和要计算。让我们慢慢来：一切简单，但有很多项必须弄对。

首先，我们可以把 @eq:sums-to-evaluate-to-win 中第二个和计算为

$  & eta sum_(s = 0)^oo thin accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) \( s \) thin epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( s \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( s \) thin\
= & accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) sum_(s = 0)^oo #scale(x: 240%, y: 240%)[\[] eta thin epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( s \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( s \) #scale(x: 240%, y: 240%)[\]] thin\
 & - #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(k \, tilde(alpha)_3 \, tilde(alpha)_4) #h(-0.17em) #h(-0.17em) #h(-0.17em) (accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 k \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) + 2 accent(upright("dd")_(upright("II")) H, ̂)_(i j_1 j_2 k \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)) thin\
 & #h(2em) #h(2em) times tilde(H)^(tilde(alpha)_3 tilde(alpha)_4) sum_(s = 0)^oo #scale(x: 240%, y: 240%)[{] eta thin epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( s \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( s \) [z_(k \; tilde(alpha)_4) - y_(k \; tilde(alpha)_4) - epsilon.alt_(k \; tilde(alpha)_4)^(upright("F")) \( s \)] #scale(x: 240%, y: 240%)[}] thin \, $<eq:dNTK-time-dependent-solution-sum-pre>

其中代入动态 dNTK 解 @eq:dNTK-time-dependent-solution，并利用整体表达式在 $\( tilde(alpha)_1 \, j_1 \) arrow.l.r \( tilde(alpha)_2 \, j_2 \)$ 下对称来合并两个 $upright("dd")_(upright("II")) H$ 项。然后用已算出的和 @eq:b-end 和 @eq:c-end，我们得到

$  & eta sum_(s = 0)^oo thin accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) \( s \) thin epsilon.alt_(j_1 \; tilde(alpha)_1)^(upright("F")) \( s \) thin epsilon.alt_(j_2 \; tilde(alpha)_2)^(upright("F")) \( s \) thin\
= & sum_(tilde(alpha)_3 \, tilde(alpha)_4) accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & - #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(k \, tilde(alpha)_3 \, dots.h \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) #h(-0.17em) (accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 k \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) + 2 accent(upright("dd")_(upright("II")) H, ̂)_(i j_1 j_2 k \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)) thin\
 & #h(2em) #h(2em) times Y_1^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(k \; tilde(alpha)_6) - y_(k \; tilde(alpha)_6)) thin . $<eq:dNTK-time-dependent-solution-sum>

其中引入简写

$ Y_1^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_4 tilde(alpha)_5) tilde(H)^(tilde(alpha)_3 tilde(alpha)_6) - sum_(tilde(alpha)_7) tilde(H)^(tilde(alpha)_3 tilde(alpha)_7) X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_7 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin \, $<eq:damping-force-sum-dNTK>

以便稍后收集项。

最后，把 @eq:sums-to-evaluate-to-win 中第一个和写成

$  & eta sum_(s = 0)^oo thin H_(i j \; delta tilde(alpha)_1)^(upright("I")) \( s \) thin epsilon.alt_(j \; tilde(alpha)_1)^(upright("F")) \( s \) thin\
= & - sum_(k \, tilde(alpha)_2) #scale(x: 180%, y: 180%)[\(] accent(upright("d") H, ̂)_(i j k \; delta tilde(alpha)_1 tilde(alpha)_2) + accent(upright("d") H, ̂)_(j i k \; tilde(alpha)_1 delta tilde(alpha)_2) #scale(x: 180%, y: 180%)[\)] sum_(s = 0)^oo #scale(x: 240%, y: 240%)[\[] eta thin epsilon.alt_(j \; tilde(alpha)_1)^(upright("F")) \( s \) thin a_(k \; tilde(alpha)_2) \( s \) #scale(x: 240%, y: 240%)[\]] thin\
 & + sum_(k_1 \, k_2 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4) #scale(x: 180%, y: 180%)[\(] accent(upright("dd")_(upright("I")) H, ̂)_(i j k_1 k_2 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("II")) H, ̂)_(i j k_1 k_2 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("II")) H, ̂)_(i k_1 j k_2 \; delta tilde(alpha)_2 tilde(alpha)_1 tilde(alpha)_3) thin\
 & #h(2em) #h(2em) quad med med med + accent(upright("dd")_(upright("I")) H, ̂)_(j i k_1 k_2 \; tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("II")) H, ̂)_(j i k_1 k_2 \; tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("II")) H, ̂)_(j k_1 i k_2 \; tilde(alpha)_1 tilde(alpha)_2 delta tilde(alpha)_3) #scale(x: 180%, y: 180%)[\)] thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times tilde(H)^(tilde(alpha)_3 tilde(alpha)_4) sum_(s = 0)^oo #scale(x: 240%, y: 240%)[{] eta thin epsilon.alt_(j \; tilde(alpha)_1)^(upright("F")) \( s \) #scale(x: 180%, y: 180%)[\[] (z_(k_2 \; tilde(alpha)_4) - y_(k_2 \; tilde(alpha)_4)) a_(k_1 \; tilde(alpha)_2) \( s \) - b_(k_1 k_2 \; tilde(alpha)_2 tilde(alpha)_4) \( s \) #scale(x: 180%, y: 180%)[\]] #scale(x: 240%, y: 240%)[}] thin\
 & + eta / 2 sum_(k_1 \, k_2 \, tilde(alpha)_2 \, tilde(alpha)_3) #h(-0.17em) #h(-0.17em) #h(-0.17em) (accent(upright("dd")_(upright("I")) H, ̂)_(i j k_1 k_2 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("I")) H, ̂)_(j i k_1 k_2 \; tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3) + 2 accent(upright("dd")_(upright("II")) H, ̂)_(i j k_1 k_2 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times sum_(s = 0)^oo #scale(x: 240%, y: 240%)[\[] eta thin epsilon.alt_(j \; tilde(alpha)_1)^(upright("F")) \( s \) thin b_(k_1 k_2 \; tilde(alpha)_2 tilde(alpha)_3) \( s \) #scale(x: 240%, y: 240%)[\]] thin \, $<eq:interacting-NTK-solution-sum-pre>

其中代入相互作用 NTK 的解 @eq:interacting-NTK-solution。然后代入辅助函数 @eq:dynamical-helper-a 和 @eq:dynamical-helper-b，对这些项执行#emph[额外]求和，再用训练结束极限 @eq:a-end——@eq:c-end，我们得到

$  & eta sum_(s = 0)^oo thin H_(i j \; delta tilde(alpha)_1)^(upright("I")) \( s \) epsilon.alt_(j \; tilde(alpha)_1)^(upright("F")) \( s \) thin\
= & - sum_(k \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4) #scale(x: 180%, y: 180%)[\(] accent(upright("d") H, ̂)_(i j k \; delta tilde(alpha)_1 tilde(alpha)_2) + accent(upright("d") H, ̂)_(j i k \; tilde(alpha)_1 delta tilde(alpha)_2) #scale(x: 180%, y: 180%)[\)] Y_2^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (z_(j \; tilde(alpha)_3) - y_(j \; tilde(alpha)_3)) (z_(k \; tilde(alpha)_4) - y_(k \; tilde(alpha)_4)) thin\
 & + sum_(k_1 \, k_2 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #scale(x: 180%, y: 180%)[\(] accent(upright("dd")_(upright("I")) H, ̂)_(i j k_1 k_2 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("II")) H, ̂)_(i j k_1 k_2 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("II")) H, ̂)_(i k_1 j k_2 \; delta tilde(alpha)_2 tilde(alpha)_1 tilde(alpha)_3) thin\
 & #h(2em) #h(2em) #h(2em) quad med med med + accent(upright("dd")_(upright("I")) H, ̂)_(j i k_1 k_2 \; tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("II")) H, ̂)_(j i k_1 k_2 \; tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("II")) H, ̂)_(j k_1 i k_2 \; tilde(alpha)_1 tilde(alpha)_2 delta tilde(alpha)_3) #scale(x: 180%, y: 180%)[\)] thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times Y_3^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j \; tilde(alpha)_4) - y_(j \; tilde(alpha)_4)) (z_(k_1 \; tilde(alpha)_5) - y_(k_1 \; tilde(alpha)_5)) (z_(k_2 \; tilde(alpha)_6) - y_(k_2 \; tilde(alpha)_6)) thin\
 & + eta / 2 sum_(k_1 \, k_2 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) #h(-0.17em) (accent(upright("dd")_(upright("I")) H, ̂)_(i j k_1 k_2 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) + accent(upright("dd")_(upright("I")) H, ̂)_(j i k_1 k_2 \; tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3) + 2 accent(upright("dd")_(upright("II")) H, ̂)_(i j k_1 k_2 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) times Y_4^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j \; tilde(alpha)_4) - y_(j \; tilde(alpha)_4)) (z_(k_1 \; tilde(alpha)_5) - y_(k_1 \; tilde(alpha)_5)) (z_(k_2 \; tilde(alpha)_6) - y_(k_2 \; tilde(alpha)_6)) thin \, $<eq:interacting-NTK-solution-sum>

其中引入额外简写

$ Y_2^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) equiv tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) tilde(H)^(tilde(alpha)_2 tilde(alpha)_4) - sum_(tilde(alpha)_5) tilde(H)^(tilde(alpha)_2 tilde(alpha)_5) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_5 tilde(alpha)_3 tilde(alpha)_4) thin \, thin $<eq:damping-force-sum-NTK-minus>

$ Y_3^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv tilde(H)^(tilde(alpha)_1 tilde(alpha)_4) tilde(H)^(tilde(alpha)_2 tilde(alpha)_5) tilde(H)^(tilde(alpha)_3 tilde(alpha)_6) - sum_(tilde(alpha)_7) tilde(H)^(tilde(alpha)_2 tilde(alpha)_7) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_7 tilde(alpha)_4 tilde(alpha)_5) tilde(H)^(tilde(alpha)_3 tilde(alpha)_6) thin $<eq:damping-force-sum-NTK-one>

$ - sum_(tilde(alpha)_7) tilde(H)^(tilde(alpha)_1 tilde(alpha)_4) tilde(H)^(tilde(alpha)_3 tilde(alpha)_7) X_(upright("II"))^(tilde(alpha)_2 tilde(alpha)_7 tilde(alpha)_5 tilde(alpha)_6) + sum_(tilde(alpha)_7 \, tilde(alpha)_8 \, tilde(alpha)_9) tilde(H)^(tilde(alpha)_3 tilde(alpha)_9) X_(upright("II"))^(tilde(alpha)_2 tilde(alpha)_9 tilde(alpha)_7 tilde(alpha)_8) X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_7 tilde(alpha)_8 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin \, $

$ Y_4^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv tilde(H)^(tilde(alpha)_1 tilde(alpha)_4) X_(upright("II"))^(tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_5 tilde(alpha)_6) - sum_(tilde(alpha)_7 \, tilde(alpha)_8) X_(upright("II"))^(tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_7 tilde(alpha)_8) X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_7 tilde(alpha)_8 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin . $<eq:damping-force-sum-NTK-two>

现在，是时候疯狂翻页并收集我们算出的一切。把和 @eq:interacting-NTK-solution-sum、@eq:dNTK-time-dependent-solution-sum 和 @eq:ddNTK-time-dependent-solution-sum 代回阻尼力求和表达式 @eq:sums-to-evaluate-to-win，再代回网络输出相互作用部分表达式 @eq:interacting-solution-in-limit，然后与网络输出自由部分 @eq:free-solution-general-end-of-time 合并，我们得到用梯度下降训练的有限宽网络的完全训练后解：

$  & z_(i \; delta) \( t = oo \) thin\
equiv & z_(i \; delta)^(upright("F")) \( t = oo \) + z_(i \; delta)^(upright("I")) \( t = oo \) thin\
= & z_(i \; delta) - sum_(j \, k \, tilde(alpha)_1 \, tilde(alpha)_2) hat(H)_(i j \; delta tilde(alpha)_1) (hat(H)^(- 1))_(j k)^(tilde(alpha)_1 tilde(alpha)_2) (z_(k \; tilde(alpha)_2) - y_(k \; tilde(alpha)_2)) thin\
 & + sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4) [accent(upright("d") H, ̂)_(j_1 i j_2 \; tilde(alpha)_1 delta tilde(alpha)_2) - sum_(tilde(alpha)_5 \, tilde(alpha)_6) H_(delta tilde(alpha)_5) tilde(H)^(tilde(alpha)_5 tilde(alpha)_6) accent(upright("d") H, ̂)_(j_1 i j_2 \; tilde(alpha)_1 tilde(alpha)_6 tilde(alpha)_2)] thin\
 & quad quad quad quad quad quad quad quad quad times Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & + sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4) [accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2) - sum_(tilde(alpha)_5 \, tilde(alpha)_6) H_(delta tilde(alpha)_5) tilde(H)^(tilde(alpha)_5 tilde(alpha)_6) accent(upright("d") H, ̂)_(i j_1 j_2 \; tilde(alpha)_6 tilde(alpha)_1 tilde(alpha)_2)] thin\
 & quad quad quad quad quad quad quad quad quad times Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & + sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) [accent(upright("dd")_(upright("I")) H, ̂)_(j_1 i j_2 j_3 \; tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3) - sum_(tilde(alpha)_7 \, tilde(alpha)_8) H_(delta tilde(alpha)_7) tilde(H)^(tilde(alpha)_7 tilde(alpha)_8) accent(upright("dd")_(upright("I")) H, ̂)_(j_1 i j_2 j_3 \; tilde(alpha)_1 tilde(alpha)_8 tilde(alpha)_2 tilde(alpha)_3)] thin\
 & quad quad quad quad quad quad quad quad quad times Z_(upright("IA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin\
 & + sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) [accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) - sum_(tilde(alpha)_7 \, tilde(alpha)_8) H_(delta tilde(alpha)_7) tilde(H)^(tilde(alpha)_7 tilde(alpha)_8) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; tilde(alpha)_8 tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)] thin\
 & quad quad quad quad quad quad quad quad quad times Z_(upright("IB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin\
 & + sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) [accent(upright("dd")_(upright("II")) H, ̂)_(j_1 j_2 i j_3 \; tilde(alpha)_1 tilde(alpha)_2 delta tilde(alpha)_3) - sum_(tilde(alpha)_7 \, tilde(alpha)_8) H_(delta tilde(alpha)_7) tilde(H)^(tilde(alpha)_7 tilde(alpha)_8) accent(upright("dd")_(upright("II")) H, ̂)_(j_1 j_2 i j_3 \; tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_8 tilde(alpha)_3)] thin\
 & quad quad quad quad quad quad quad quad quad times Z_(upright("IIA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin\
 & + sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) [accent(upright("dd")_(upright("II")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) - sum_(tilde(alpha)_7 \, tilde(alpha)_8) H_(delta tilde(alpha)_7) tilde(H)^(tilde(alpha)_7 tilde(alpha)_8) accent(upright("dd")_(upright("II")) H, ̂)_(i j_1 j_2 j_3 \; tilde(alpha)_8 tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)] thin\
 & quad quad quad quad quad quad quad quad quad times Z_(upright("IIB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin\
 & + O #h(-0.17em) (1 / n^2) thin . $<eq:very-general-finite-width-solution>

这里我们用最后几个字母（和各种下标）定义了最终张量：

$ Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) equiv Y_2^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) thin \, $<eq:implicit-ZA-tensor>

$ Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) equiv Y_2^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) + eta / 2 X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) thin \, $<eq:implicit-ZB-tensor>

$ Z_(upright("IA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv - Y_3^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) - eta / 2 Y_4^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin \, $<eq:implicit-ZA-tensor-I>

$ Z_(upright("IB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv - Y_3^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) - eta / 2 Y_4^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin $

$ - eta / 2 Y_1^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) - eta^2 / 6 X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin \, $<eq:implicit-ZB-tensor-I>

$ Z_(upright("IIA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv - Y_3^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin \, $<eq:implicit-ZA-tensor-II>

$ Z_(upright("IIB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv - Y_3^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) - Y_3^(tilde(alpha)_2 tilde(alpha)_1 tilde(alpha)_3 tilde(alpha)_5 tilde(alpha)_4 tilde(alpha)_6) - Y_3^(tilde(alpha)_1 tilde(alpha)_3 tilde(alpha)_2 tilde(alpha)_4 tilde(alpha)_6 tilde(alpha)_5) thin $

$ - eta Y_4^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) - eta Y_1^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin \, $<eq:implicit-ZB-tensor-II>

利用了先前简写张量 @eq:damping-force-sum-dNTK 和 @eq:damping-force-sum-NTK-minus——@eq:damping-force-sum-NTK-two。#footnote[注意对最后这些张量中的 @eq:implicit-ZB-tensor-II，为把解 @eq:very-general-finite-width-solution 中各种贡献整理成适当形式，我们用了 $accent(upright("dd")_(upright("II")) H, ̂)_(i j_1 j_2 j_3 \; delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)$ 的对称性并重新标记各种哑样本指标。] 这些#strong[算法投影子] @eq:implicit-ZA-tensor——@eq:implicit-ZB-tensor-II，用于把初始训练误差投影到 dNTK 的两种不同组合、第一个 ddNTK 的两种不同组合以及第二个 ddNTK 的另外两种组合上，全都根据梯度下降算法细节。作为最后健全性检查，注意对训练集输入 $delta arrow.r tilde(alpha) in cal(A)$，有限宽解 @eq:very-general-finite-width-solution 中方括号中的量各自消失，我们恢复完全训练条件 @eq:fully-trained-condition-really。

在结束本小节前，让我们详述算法依赖。第一，注意我们的两步解 @eq:finite-width-network-output-general-data 与梯度下降解 @eq:very-general-finite-width-solution 形式相同，但算法投影子不同：

$ Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) equiv 1 / 2 tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) tilde(H)^(tilde(alpha)_2 tilde(alpha)_4) thin \, #h(2em) Z_(upright("IB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv - 1 / 6 tilde(H)^(tilde(alpha)_1 tilde(alpha)_4) tilde(H)^(tilde(alpha)_2 tilde(alpha)_5) tilde(H)^(tilde(alpha)_3 tilde(alpha)_6) thin \, $<eq:ZB-two-step>

其余全为零。显然这些算法有非常不同的归纳偏置！第二，我们可以通过取 $eta arrow.r 0$（参见脚注 @eq:footnote-continuum-limit）研究动力学的 ODE 极限：这种情况下，我们看到 ODE 动力学有解

$ Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) = Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) equiv Y_2^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) thin \, $<eq:ODE-YZ>

$ Z_(upright("IA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) = Z_(upright("IB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) = Z_(upright("IIA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv - Y_3^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) thin $<eq:ODE-YZ-ddNTK-1>

$ Z_(upright("IIB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) equiv - Y_3^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) - Y_3^(tilde(alpha)_2 tilde(alpha)_1 tilde(alpha)_3 tilde(alpha)_5 tilde(alpha)_4 tilde(alpha)_6) - Y_3^(tilde(alpha)_1 tilde(alpha)_3 tilde(alpha)_2 tilde(alpha)_4 tilde(alpha)_6 tilde(alpha)_5) thin \, $<eq:ODE-YZ-ddNTK-II-2>

其中 $Y_2^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4)$ 和 $Y_3^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6)$ 分别由 @eq:damping-force-sum-NTK-minus 和 @eq:damping-force-sum-NTK-one 给出，反演张量 $X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4)$（@eq:implicit-X-tensor）现在满足

$ sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (tilde(H)_(tilde(alpha)_3 tilde(alpha)_5) delta_(tilde(alpha)_4 tilde(alpha)_6) + delta_(tilde(alpha)_3 tilde(alpha)_5) tilde(H)_(tilde(alpha)_4 tilde(alpha)_6)) = delta_(med tilde(alpha)_5)^(tilde(alpha)_1) delta_(med tilde(alpha)_6)^(tilde(alpha)_2) thin \, $<eq:ODE-X>

另一反演张量 $X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6)$（@eq:implicit-X3-tensor）现在满足

$  & delta_(med tilde(alpha)_7)^(tilde(alpha)_1) delta_(med tilde(alpha)_8)^(tilde(alpha)_2) delta_(med tilde(alpha)_9)^(tilde(alpha)_3) thin\
= & sum_(tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) X_(upright("III"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) #scale(x: 180%, y: 180%)[\(] tilde(H)_(tilde(alpha)_4 tilde(alpha)_7) delta_(tilde(alpha)_5 tilde(alpha)_8) delta_(tilde(alpha)_6 tilde(alpha)_9) + delta_(tilde(alpha)_4 tilde(alpha)_7) tilde(H)_(tilde(alpha)_5 tilde(alpha)_8) delta_(tilde(alpha)_6 tilde(alpha)_9) + delta_(tilde(alpha)_4 tilde(alpha)_7) delta_(tilde(alpha)_5 tilde(alpha)_8) tilde(H)_(tilde(alpha)_6 tilde(alpha)_9) #scale(x: 180%, y: 180%)[\)] thin thin . $<eq:ODE-X-III>

这完全捕捉了这些完全训练后网络的梯度流与梯度下降之间的差异。一般地，我们猜想对有限宽网络，领头阶完全训练后解取 @eq:very-general-finite-width-solution 的普适形式，所有#emph[算法依赖]由六个#emph[算法投影子]编码：$Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4)$、$Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4)$、$Z_(upright("IA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6)$、$Z_(upright("IB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6)$、$Z_(upright("IIA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6)$ 和 $Z_(upright("IIB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6)$。#footnote[更准确地说，我们猜想所述猜想对 MSE 损失成立。对交叉熵损失，解将取稍不同形式，但同样划分为算法无关部分和由类似算法投影子描述的算法相关部分。]

最后，理解我们解 @eq:very-general-finite-width-solution 中剩余误差的含义。它并不是一个实际实例化然后通过许多许多梯度下降步完全训练的网络误差，而是我们对这类特定完全训练后网络有效描述的误差。当然，如果需要，我们的有效理论形式体系可以计算高阶修正。不过领头阶有限宽修正对大多数情形应足够：例如对深度 $L = 10$ 层、每隐藏层宽 $n = 100$ 个神经元的网络，我们的有效描述只差 $tilde.op \( L \/ n \)^2 = 1 %$。

此外，对任何理论分析，从无限宽到有限宽时解的主要定性差异出现在我们从自由理论走向相互作用理论、从线性动力学走向非线性动力学时。因此，给出解 @eq:very-general-finite-width-solution 的有效理论确实“尽可能简单……”，同时仍提供对真实深度学习模型的极准确描述。

=== 有限宽下的预测
<subsec:prediction-at-finite-width>
用两种不同方式解出训练动力学后，我们现在可以相当一般地研究网络在来自测试集 $dot(beta) in cal(B)$ 的新输入 $x_(dot(beta))$ 上的预测。

在有限宽下，完全训练后网络的预测普遍由随机方程

$  & z_(i \; dot(beta)) \( t = T \) thin\
= & z_(i \; dot(beta)) - sum_(tilde(alpha)_1 \, tilde(alpha)_2) H_(dot(beta) tilde(alpha)_1) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) #h(-0.17em) (z_(i \; tilde(alpha)_2) - y_(i \; tilde(alpha)_2)) thin\
 & + sum_(j \, tilde(alpha)_1 \, tilde(alpha)_2) [accent(Delta H, ̂)_(i j \; dot(beta) tilde(alpha)_1) - sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) H_(dot(beta) tilde(alpha)_3) tilde(H)^(tilde(alpha)_3 tilde(alpha)_4) accent(Delta H, ̂)_(i j \; tilde(alpha)_4 tilde(alpha)_1)] tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) #h(-0.17em) (z_(j \; tilde(alpha)_2) - y_(j \; tilde(alpha)_2)) thin\
 & - sum_(j \, k\
tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) [accent(Delta H, ̂)_(i j \; dot(beta) tilde(alpha)_1) - sum_(tilde(alpha)_5 \, tilde(alpha)_6) H_(dot(beta) tilde(alpha)_5) tilde(H)^(tilde(alpha)_5 tilde(alpha)_6) accent(Delta H, ̂)_(i j \; tilde(alpha)_6 tilde(alpha)_1)] tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) accent(Delta H, ̂)_(j k \; tilde(alpha)_2 tilde(alpha)_3) tilde(H)^(tilde(alpha)_3 tilde(alpha)_4) #h(-0.17em) (z_(k \; tilde(alpha)_4) - y_(k \; tilde(alpha)_4)) thin\
 & + sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4) [accent(upright("d") H, ̂)_(j_1 i j_2 \; tilde(alpha)_1 dot(beta) tilde(alpha)_2) - sum_(tilde(alpha)_5 \, tilde(alpha)_6) H_(dot(beta) tilde(alpha)_5) tilde(H)^(tilde(alpha)_5 tilde(alpha)_6) accent(upright("d") H, ̂)_(j_1 i j_2 \; tilde(alpha)_1 tilde(alpha)_6 tilde(alpha)_2)] thin\
 & quad quad quad quad quad quad quad quad quad quad times Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & + sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4) [accent(upright("d") H, ̂)_(i j_1 j_2 \; dot(beta) tilde(alpha)_1 tilde(alpha)_2) - sum_(tilde(alpha)_5 \, tilde(alpha)_6) H_(dot(beta) tilde(alpha)_5) tilde(H)^(tilde(alpha)_5 tilde(alpha)_6) accent(upright("d") H, ̂)_(i j_1 j_2 \; tilde(alpha)_6 tilde(alpha)_1 tilde(alpha)_2)] thin\
 & quad quad quad quad quad quad quad quad quad quad times Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (z_(j_1 \; tilde(alpha)_3) - y_(j_1 \; tilde(alpha)_3)) (z_(j_2 \; tilde(alpha)_4) - y_(j_2 \; tilde(alpha)_4)) thin\
 & + sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) [accent(upright("dd")_(upright("I")) H, ̂)_(j_1 i j_2 j_3 \; tilde(alpha)_1 dot(beta) tilde(alpha)_2 tilde(alpha)_3) - sum_(tilde(alpha)_7 \, tilde(alpha)_8) H_(dot(beta) tilde(alpha)_7) tilde(H)^(tilde(alpha)_7 tilde(alpha)_8) accent(upright("dd")_(upright("I")) H, ̂)_(j_1 i j_2 j_3 \; tilde(alpha)_1 tilde(alpha)_8 tilde(alpha)_2 tilde(alpha)_3)] thin\
 & quad quad quad quad quad quad quad quad quad quad times Z_(upright("IA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin\
 & + sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) [accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; dot(beta) tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) - sum_(tilde(alpha)_7 \, tilde(alpha)_8) H_(dot(beta) tilde(alpha)_7) tilde(H)^(tilde(alpha)_7 tilde(alpha)_8) accent(upright("dd")_(upright("I")) H, ̂)_(i j_1 j_2 j_3 \; tilde(alpha)_8 tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)] thin\
 & quad quad quad quad quad quad quad quad quad quad times Z_(upright("IB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin\
 & + sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) [accent(upright("dd")_(upright("II")) H, ̂)_(j_1 j_2 i j_3 \; tilde(alpha)_1 tilde(alpha)_2 dot(beta) tilde(alpha)_3) - sum_(tilde(alpha)_7 \, tilde(alpha)_8) H_(dot(beta) tilde(alpha)_7) tilde(H)^(tilde(alpha)_7 tilde(alpha)_8) accent(upright("dd")_(upright("II")) H, ̂)_(j_1 j_2 i j_3 \; tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_8 tilde(alpha)_3)] thin\
 & quad quad quad quad quad quad quad quad quad quad times Z_(upright("IIA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin\
 & + sum_(j_1 \, j_2 \, j_3 \,\
tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 \, tilde(alpha)_5 \, tilde(alpha)_6) #h(-0.17em) #h(-0.17em) [accent(upright("dd")_(upright("II")) H, ̂)_(i j_1 j_2 j_3 \; dot(beta) tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3) - sum_(tilde(alpha)_7 \, tilde(alpha)_8) H_(dot(beta) tilde(alpha)_7) tilde(H)^(tilde(alpha)_7 tilde(alpha)_8) accent(upright("dd")_(upright("II")) H, ̂)_(i j_1 j_2 j_3 \; tilde(alpha)_8 tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)] thin\
 & quad quad quad quad quad quad quad quad quad quad times Z_(upright("IIB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) (z_(j_1 \; tilde(alpha)_4) - y_(j_1 \; tilde(alpha)_4)) (z_(j_2 \; tilde(alpha)_5) - y_(j_2 \; tilde(alpha)_5)) (z_(j_3 \; tilde(alpha)_6) - y_(j_3 \; tilde(alpha)_6)) thin\
 & + O #h(-0.17em) (1 / n^2) thin . $<eq:very-general-finite-width-solution-DONT-CHANGE>

支配。这个公式勉强可以印在 T 恤上。#footnote[为更好促进这种品牌意识，首先回忆对近核方法我们能把模型预测压缩为#emph[训练后核] @eqtrained-kernel-prediction；类似地，我们可以把有限宽网络预测 @eq:very-general-finite-width-solution-DONT-CHANGE 压缩为#strong[训练后 NTK] $H_(i j \; delta tilde(alpha))^sharp$ 的形式：

$ z_(i \; dot(beta)) \( t = T \) = z_(i \; dot(beta)) - sum_(j \, k \, tilde(alpha)_1 \, tilde(alpha)_2) H_(i j \; dot(beta) tilde(alpha)_1)^sharp tilde(H^sharp)_(j k)^(tilde(alpha)_1 tilde(alpha)_2) (z_(k \; tilde(alpha)_2) - y_(k \; tilde(alpha)_2)) + O #h(-0.17em) (1 / n^2) thin \, $<eq:trained-NTK-prediction>

它采取#emph[（神经正切）核预测] @eq:kernel-prediction 形式。为看这如何运作，让我们把训练后 NTK 分解为自由项与训练依赖项：

$ H_(i j \; delta tilde(alpha))^sharp equiv hat(H)_(i j \; delta tilde(alpha)) + bb(H)_(i j \; delta tilde(alpha)) thin . $<eq:trained-NTK>

请不要把这个分解与先前分解 @eq:free-interaction-decomposition-for-NTK 混淆：前者便于求解训练动力学，而这个新分解用于在 @eq:trained-NTK-prediction 中确定训练后 NTK。考虑仅限制到训练集的训练后 NTK 的逆

$ tilde(H^sharp)_(j k)^(tilde(alpha)_1 tilde(alpha)_2) equiv (hat(H)^(- 1))_(j k)^(tilde(alpha)_1 tilde(alpha)_2) - sum_(tilde(alpha)_3 \, tilde(alpha)_4) bb(H)_(j k \; tilde(alpha)_3 tilde(alpha)_4) tilde(H)^(tilde(alpha)_1 tilde(alpha)_3) tilde(H)^(tilde(alpha)_2 tilde(alpha)_4) + O #h(-0.17em) (1 / n^2) thin \, $<eq:trained-NTK-inverse>

把它连同分解 @eq:trained-NTK 代入公式 @eq:trained-NTK-prediction，我们得到

$ z_(i \; dot(beta)) \( t = T \) = & z_(i \; dot(beta)) - sum_(j \, k \, tilde(alpha)_1 \, tilde(alpha)_2) hat(H)_(i j \; dot(beta) tilde(alpha)_1) (hat(H)^(- 1))_(j k)^(tilde(alpha)_1 tilde(alpha)_2) (z_(k \; tilde(alpha)_2) - y_(k \; tilde(alpha)_2)) thin\
 & - sum_(j \, tilde(alpha)_1 \, tilde(alpha)_2) [bb(H)_(i j \; dot(beta) tilde(alpha)_1) - sum_(tilde(alpha)_3 \, tilde(alpha)_4) H_(dot(beta) tilde(alpha)_3) tilde(H)^(tilde(alpha)_3 tilde(alpha)_4) bb(H)_(i j \; tilde(alpha)_4 tilde(alpha)_1)] tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) \( z_(j \; tilde(alpha)_2) - y_(j \; tilde(alpha)_2) \) + O #h(-0.17em) (1 / n^2) thin . $<eq:trained-NTK-prediction-expanded>

这个表达式右边第一行的项给出解的自由贡献 @eq:free-solution-general-end-of-time，第二行项给出相互作用贡献 @eq:interacting-solution-in-limit，封装有限宽下非平凡表征学习的效应。通过匹配 @eq:trained-NTK-prediction-expanded 和 @eq:very-general-finite-width-solution-DONT-CHANGE 右边各项，可以找到 $H_(i j \; delta tilde(alpha))^sharp$ 的具体形式。你也可以把训练依赖部分 $bb(H)_(i j \; delta tilde(alpha))$ 用阻尼力 @eq:damping-force-definition 隐式表达为

$ eta sum_(s = 0)^oo bb(F)_(i \; delta) \( s \) = - sum_(j \, tilde(alpha)_1 \, tilde(alpha)_2) bb(H)_(i j \; delta tilde(alpha)_1) thin tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) (z_(j \; tilde(alpha)_2) - y_(j \; tilde(alpha)_2)) thin \, $<eq:ntk-data-dependent-in-terms-of-force>

比较 @eq:trained-NTK-prediction-expanded 与 @eq:interacting-solution-in-limit 即可清楚。这个隐式表达式也清楚表明 $bb(H)_(i j \; delta tilde(alpha))$ 的形式不唯一，总可通过加上与 $sum_(tilde(alpha)_2) tilde(H)^(tilde(alpha)_1 tilde(alpha)_2) (z_(j \; tilde(alpha)_2) - y_(j \; tilde(alpha)_2))$ 正交的项调整。无论如何，有了训练后 NTK，你现在可以把有限宽预测公式 @eq:trained-NTK-prediction 印在任何新生 AI 的连体衣上。] 对这个表达式，我们按 @eq:newton-step-generalized-first 展开了随机 NTK 子张量的完整逆；特别地，第二行或多或少是无限宽核预测 @eq:kernel-prediction，第三和第四行项是由 NTK 涨落引起的有限宽修正。进一步，算法投影子 @eq:implicit-ZA-tensor——@eq:implicit-ZB-tensor-II 包含解的所有有限宽算法依赖，因此这个一般解 @eq:very-general-finite-width-solution-DONT-CHANGE 可以描述我们的两个显式解，无论我们分两步训练 @eq:finite-width-network-output-general-data、许多许多步训练 @eq:very-general-finite-width-solution，还是用任何其他使用 MSE 损失的优化算法选择。

此外，这个解 @eq:very-general-finite-width-solution-DONT-CHANGE 描述我们系综中#emph[特定]网络的预测：实例间差异编码在特定初始网络输出 $z$、NTK 涨落 $accent(Delta H, ̂)$、dNTK $accent(upright("d") H, ̂)$、第一个 ddNTK $accent(upright("dd")_(upright("I")) H, ̂)$ 和第二个 ddNTK $accent(upright("dd")_(upright("II")) H, ̂)$ 中。既然我们显式知道这些变量初始化时的统计，我们也能完整分析完全训练后分布的统计。着眼于讨论这些统计的深度依赖，我们现在恢复层指标。

首先也是最重要的，均值预测由

$ m_(i \; dot(beta)) equiv & bb(E) [z_(i \; dot(beta))^(\( L \)) \( T \)] thin\
= & m_(i \; dot(beta))^(upright("NTK")) + 1 / n_(L - 1) (m_(i \; dot(beta))^(Delta upright("NTK")) + m_(i \; dot(beta))^(upright("dNTK")) + m_(i \; dot(beta))^(upright("ddNTK-I")) + m_(i \; dot(beta))^(upright("ddNTK-II"))) thin\
 & - 1 / n_(L - 1) sum_(tilde(alpha)_1 \, tilde(alpha)_2) H_(dot(beta) tilde(alpha)_1)^(\( L \)) tilde(H)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) (m_(i \; tilde(alpha)_2)^(Delta upright("NTK")) + m_(i \; tilde(alpha)_2)^(upright("dNTK")) + m_(i \; tilde(alpha)_2)^(upright("ddNTK-I")) + m_(i \; tilde(alpha)_2)^(upright("ddNTK-II"))) + O #h(-0.17em) (1 / n^2) thin \, $<eq:very-general-finite-width-solution-mean-2>

给出，其中第一项是（神经正切）核预测

$ m_(i \; dot(beta))^(upright("NTK")) equiv sum_(tilde(alpha)_1 \, tilde(alpha)_2) H_(dot(beta) tilde(alpha)_1)^(\( L \)) tilde(H)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) thin \, $<eq:infinite-width-ish-contribution-to-the-bias>

另外四类项来自领头阶有限宽修正。具体地：#emph[（i）] NTK 的涨落给出

$ m_(i \; delta)^(Delta upright("NTK")) equiv sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) (A_(\( delta tilde(alpha)_1 \) \( tilde(alpha)_2 tilde(alpha)_3 \))^(\( L \)) + B_(delta tilde(alpha)_2 tilde(alpha)_1 tilde(alpha)_3)^(\( L \)) + n_L B_(delta tilde(alpha)_3 tilde(alpha)_1 tilde(alpha)_2)^(\( L \))) tilde(H)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) tilde(H)_(\( L \))^(tilde(alpha)_3 tilde(alpha)_4) y_(i \; tilde(alpha)_4) thin thin $<eq:mean-prediction-DNTK-contribution>

其中我们用 @eq:NTH-variance-decomposition 按分解为张量 $A^(\( L \))$ 和 $B^(\( L \))$ 计算 NTK 方差；#emph[（ii）] dNTK 给出

$ m_(i \; delta)^(upright("dNTK")) equiv & - sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) #scale(x: 300%, y: 300%)[\[] 2 (P_(delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) + Q_(delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) + n_L Q_(delta tilde(alpha)_2 tilde(alpha)_1 tilde(alpha)_3)^(\( L \))) Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) thin\
 & quad quad quad quad med med + #scale(x: 180%, y: 180%)[\(] n_L P_(tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) + Q_(tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) + Q_(tilde(alpha)_1 tilde(alpha)_2 delta tilde(alpha)_3)^(\( L \)) #scale(x: 180%, y: 180%)[\)] Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) thin\
 & quad quad quad quad med med + #scale(x: 180%, y: 180%)[\(] P_(tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) + n_L Q_(tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) + Q_(tilde(alpha)_1 tilde(alpha)_2 delta tilde(alpha)_3)^(\( L \)) #scale(x: 180%, y: 180%)[\)] Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_4 tilde(alpha)_3) #scale(x: 300%, y: 300%)[\]] y_(i \; tilde(alpha)_4) thin \, $<eq:mean-prediction-dNTK-contribution>

其中我们用 @eq:cross-dNTK-general-leading 按分解为张量 $P^(\( L \))$ 和 $Q^(\( L \))$ 计算 dNTK-预激活互关联；#emph[（iii）] 第一个 ddNTK 给出

$  & m_(i \; delta)^(upright("ddNTK-I")) thin\
equiv & - sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_6) #scale(x: 180%, y: 180%)[\[] R_(delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) #scale(x: 180%, y: 180%)[\(] Z_(upright("IB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) + Z_(upright("IB"))^(tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_1 tilde(alpha)_5 tilde(alpha)_6 tilde(alpha)_4) + Z_(upright("IB"))^(tilde(alpha)_3 tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_6 tilde(alpha)_4 tilde(alpha)_5) #scale(x: 180%, y: 180%)[\)] thin\
 & #h(2em) quad med med + R_(tilde(alpha)_1 delta tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) Z_(upright("IA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) + R_(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 delta)^(\( L \)) Z_(upright("IA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_5 tilde(alpha)_6 tilde(alpha)_4) + R_(tilde(alpha)_1 tilde(alpha)_3 delta tilde(alpha)_2)^(\( L \)) Z_(upright("IA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_6 tilde(alpha)_4 tilde(alpha)_5) #scale(x: 180%, y: 180%)[\]]\
 & #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) med times #scale(x: 180%, y: 180%)[\[] y_(i \; tilde(alpha)_4) #scale(x: 180%, y: 180%)[\(] sum_j y_(j \; tilde(alpha)_5) y_(j \; tilde(alpha)_6) + n_L K_(tilde(alpha)_5 tilde(alpha)_6)^(\( L \)) #scale(x: 180%, y: 180%)[\)] + y_(i \; tilde(alpha)_5) K_(tilde(alpha)_6 tilde(alpha)_4)^(\( L \)) + y_(i \; tilde(alpha)_6) K_(tilde(alpha)_4 tilde(alpha)_5)^(\( L \)) #scale(x: 180%, y: 180%)[\]] thin $<eq:mean-prediction-ddNTK-I-contribution>

其中我们用 @eq:decomposition-ddNTK 按分解为张量 $R^(\( L \))$ 计算第一个 ddNTK 均值；#emph[（iv）] 第二个 ddNTK 给出

$  & m_(i \; delta)^(upright("ddNTK-II")) thin\
equiv & - sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_6) #scale(x: 180%, y: 180%)[\[] S_(delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) Z_(upright("IIB"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) + T_(delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) Z_(upright("IIB"))^(tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_1 tilde(alpha)_5 tilde(alpha)_6 tilde(alpha)_4) + U_(delta tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) Z_(upright("IIB"))^(tilde(alpha)_3 tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_6 tilde(alpha)_4 tilde(alpha)_5) thin\
 & #h(2em) quad med med + S_(tilde(alpha)_1 tilde(alpha)_2 delta tilde(alpha)_3)^(\( L \)) Z_(upright("IIA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_5 tilde(alpha)_6 tilde(alpha)_4) + T_(tilde(alpha)_1 delta tilde(alpha)_3 tilde(alpha)_2)^(\( L \)) Z_(upright("IIA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4 tilde(alpha)_5 tilde(alpha)_6) + U_(tilde(alpha)_1 tilde(alpha)_3 tilde(alpha)_2 delta)^(\( L \)) Z_(upright("IIA"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_6 tilde(alpha)_4 tilde(alpha)_5) #scale(x: 180%, y: 180%)[\]]\
 & #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) med times #scale(x: 180%, y: 180%)[\[] y_(i \; tilde(alpha)_4) #scale(x: 180%, y: 180%)[\(] sum_j y_(j \; tilde(alpha)_5) y_(j \; tilde(alpha)_6) + n_L K_(tilde(alpha)_5 tilde(alpha)_6)^(\( L \)) #scale(x: 180%, y: 180%)[\)] + y_(i \; tilde(alpha)_5) K_(tilde(alpha)_6 tilde(alpha)_4)^(\( L \)) + y_(i \; tilde(alpha)_6) K_(tilde(alpha)_4 tilde(alpha)_5)^(\( L \)) #scale(x: 180%, y: 180%)[\]] thin $<eq:mean-prediction-ddNTK-II-contribution>

其中我们用 @eq:decomposition-ddNTK-II 按分解为张量 $S^(\( L \))$、$T^(\( L \))$ 和 $U^(\( L \))$ 计算第二个 ddNTK 均值。

有趣的是，我们看到均值预测不仅依赖 NTK 微分——如我们预期，鉴于有限宽非平凡表征学习——还依赖 NTK 方差，参见 @eq:mean-prediction-DNTK-contribution。这自然，因为每个网络用自己#emph[特定] NTK 拟合训练数据，因此所得完全训练后特定输出 @eq:very-general-finite-width-solution-DONT-CHANGE 依赖 NTK 涨落，正如已强调的。一般地，理解两类贡献之间的权衡确实重要；在下一小小节我们将回到整体系综中随机涨落与定向表征学习之间的相互作用。

此外，看 ddNTK 贡献 @eq:mean-prediction-ddNTK-I-contribution 和 @eq:mean-prediction-ddNTK-II-contribution 中关于 $y_(i \; tilde(alpha))$ 三次的项，我们看到对 $i eq.not j$，观测输出第 $j$ 个分量影响均值预测第 $i$ 个分量。正如我们在贝叶斯推断均值预测 @eq:mean-posterior-prediction-by-exact-Bayesian-at-finite-width 中所见，这是有限宽神经网络连线性质的一个后果。为看连线性质的另一表现，考虑协方差：

$ upright("Cov") #h(-0.17em) [z_(i_1 \; dot(beta)_1)^(\( L \)) \( T \) \, thin z_(i_2 \; dot(beta)_2)^(\( L \)) \( T \)] equiv bb(E) [z_(i_1 \; dot(beta)_1)^(\( L \)) \( T \) med z_(i_2 \; dot(beta)_2)^(\( L \)) \( T \)] - bb(E) [z_(i_1 \; dot(beta)_1)^(\( L \)) \( T \)] bb(E) [z_(i_2 \; dot(beta)_2)^(\( L \)) \( T \)] thin . $<eq:definition-of-covariance-fully-trained-reprint-prolly>

虽然我们不会完整打印这个量——完整表达式与页面限制不太合得来——你可以通过考虑某些特定贡献容易地获得洞见。例如，我们可以通过看下面这个对协方差的贡献看到输出分量连线的印记：

$  & sum_(j_1 \, j_2\
tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) bb(E) [z_(i_2 \; dot(beta)_2)^(\( L \)) accent(upright("d") H, ̂)_(i_1 j_1 j_2 \; dot(beta)_1 tilde(alpha)_1 tilde(alpha)_2)^(\( L \))] Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) bb(E) [(z_(j_1 \; tilde(alpha)_3)^(\( L \)) - y_(j_1 \; tilde(alpha)_3)) (z_(j_2 \; tilde(alpha)_4)^(\( L \)) - y_(j_2 \; tilde(alpha)_4))] thin\
= & 1 / n_(L - 1) delta_(i_1 i_2) sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) #scale(x: 300%, y: 300%)[\[] (n_L P_(dot(beta)_1 tilde(alpha)_1 tilde(alpha)_2 dot(beta)_2)^(\( L \)) + Q_(dot(beta)_1 tilde(alpha)_1 tilde(alpha)_2 dot(beta)_2)^(\( L \)) + Q_(dot(beta)_1 tilde(alpha)_2 tilde(alpha)_1 dot(beta)_2)^(\( L \))) G_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \)) thin\
 & quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad + P_(dot(beta)_1 tilde(alpha)_1 tilde(alpha)_2 dot(beta)_2)^(\( L \)) #scale(x: 180%, y: 180%)[\(] sum_j y_(j \; tilde(alpha)_3) y_(j \; tilde(alpha)_4) #scale(x: 180%, y: 180%)[\)] #scale(x: 300%, y: 300%)[\]] Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) thin\
 & + 1 / n_(L - 1) sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) Q_(dot(beta)_1 tilde(alpha)_1 tilde(alpha)_2 dot(beta)_2)^(\( L \)) Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (y_(i_1 \; tilde(alpha)_3) y_(i_2 \; tilde(alpha)_4) + y_(i_1 \; tilde(alpha)_4) y_(i_2 \; tilde(alpha)_3)) thin \, $<eq:finite-width-fully-trained-cov-wiring-term>

它来自 $z_(i_2 \; dot(beta)_2)^(\( L \)) \( T \)$ 中一个 $z_(i_2 \; dot(beta)_2)^(\( L \))$ 因子与 $z_(i_1 \; dot(beta)_1)^(\( L \)) \( T \)$ 中涉及算法投影子 $Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4)$ 的一个 dNTK 项之间的互关联。特别地，当真实输出对 $i_1$ 和 $i_2$ 都有非零分量时，最后一行最后一项显示出连线。这种情况下，这个关联 @eq:finite-width-fully-trained-cov-wiring-term 意味着给定 $z_(i_2 \; dot(beta)_2)^(\( L \)) \( T \)$ 时 $z_(i_1 \; dot(beta)_1)^(\( L \)) \( T \)$ 的测试集预测可以被移动（$i_1 eq.not i_2$）：参见我们在 @subsec:Hebbian 中以有限宽先验中的#emph[一起发放]归纳偏置讨论 Hebb 学习、随后在 @subsec:presence-FF-Bayes 中讨论它如何导致后验分布#emph[连在一起]的相关讨论。这里，解的协方差中存在这种连线意味着对系综中每个网络，这种连线贡献出现方式不同：初始化时参数的实例间涨落打破了输出神经元之间的置换对称性。这类连线提示每个网络能利用不同初始输出分量之间的涨落，在学习过程中把这类分量相互关联起来。

更广泛地说，与无限宽核预测 @eq:kernel-prediction 不同，有限宽预测 @eq:very-general-finite-width-solution-DONT-CHANGE 现在具有非高斯统计。特别地，由于有限宽预测是初始化时网络输出、NTK、dNTK 和 ddNTK 的非平凡泛函，而我们已知这些量的联合分布 $p #scale(x: 180%, y: 180%)[\(] z^(\( L \)) \, thin hat(H)^(\( L \)) \, thin accent(upright("d") H, ̂)^(\( L \)) \, thin accent(upright("dd")_(upright("I")) H, ̂)^(\( L \)) \, thin accent(upright("dd")_(upright("II")) H, ̂)^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D) #scale(x: 180%, y: 180%)[\)]$ 是#emph[近高斯分布]，那么完全训练后分布 $p #scale(x: 180%, y: 180%)[\(] z^(\( L \)) \( T \) thin #scale(x: 180%, y: 180%)[\|] cal(D) #scale(x: 180%, y: 180%)[\)]$ 也是。特别地，存在非平凡更高点连通关联函数；这类关联函数的显式表达式很难在任何媒介格式中展示，尽管所需全部信息包含在 @eq:very-general-finite-width-solution-DONT-CHANGE 中，而且聚焦任何特定感兴趣项并不太难。这类关联函数携带的信息可能包含对完全训练后网络某些行为的有用洞见，很可能值得进一步考虑。

==== 有限宽下的泛化
<generalization-at-finite-width>
讨论了有限宽预测 @eq:very-general-finite-width-solution-DONT-CHANGE 与无限宽核预测 @eq:kernel-prediction 之间许多定性差异后，现在让我们作一些定量陈述。为高层次理解与我们 @sec:generalization-at-infinity 广泛无限宽分析相比泛化在有限宽下如何修正，我们需要确定有限宽修正相对于预测的相对重要性大小，即这些修正如何依赖隐藏层宽度 $n_ell$ 和网络深度 $L$。特别地，我们想理解有限宽下广义偏差-方差权衡 @eq:bias-variance-decomposition-generalized-mse 的修正。

让我们从偏差项 $m_(i \; dot(beta)) - y_(i \; dot(beta))$ 开始，我们只需看 @eq:very-general-finite-width-solution-mean-2 中的均值预测 $m_(i \; dot(beta))$。特别地，我们需要比较第一项 @eq:infinite-width-ish-contribution-to-the-bias（它或多或少对应无限宽核预测 $m_(i \; dot(beta))^oo$，直到 NTK 均值的次领头不重要修正）与其他有限宽均值贡献 @eq:mean-prediction-DNTK-contribution——@eq:mean-prediction-ddNTK-II-contribution。

现在，在 @eq:very-general-finite-width-solution-mean-2 的有限宽贡献中，第一组大括号内的项在每个张量 $A^(\( L \))$、$B^(\( L \))$、$P^(\( L \))$、$Q^(\( L \))$、$R^(\( L \))$、$S^(\( L \))$、$T^(\( L \))$ 和 $U^(\( L \))$ 中都有一个对应测试输入的样本指标 $dot(beta)$。因此，即使对我们 @subsec:robustness-from-infinite-GD 研究的含一个训练样本的训练集，这些项的特定细节也需要理解 NTK 方差、预激活-dNTK 互关联和 ddNTK 均值递归的渐近多输入解；这样的分析有点烦人，先前留给追求刺激者的冒险，感兴趣者的简短说明手册埋在 @sec:dNTK-criticality 脚注 @foot:thrill-seekers-guide 中。不幸的是，我们这里不打算再更新那本手册，而且不更新也不会错过太多。#footnote[特别地，我们预期这第一组项在定性上类似于下一段我们将讨论的第二组项，尽管特定一阶细节可能不同。]

相反，@eq:very-general-finite-width-solution-mean-2 第二组大括号内的项可以用我们手头已有的结果分析。因此，为以少量努力非线性地获得大量直觉，让我们只把无限宽项 @eq:infinite-width-ish-contribution-to-the-bias 与这最后一组项比较。特别地，由于这两组项前面都有共同预因子 $sum_(tilde(alpha)_1 \, tilde(alpha)_2) H_(dot(beta) tilde(alpha)_1)^(\( L \)) tilde(H)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2)$——其效应已在 @sec:generalization-at-infinity 分析——我们只需理解 @eq:very-general-finite-width-solution-mean-2 第二组括号内张量的深度与宽度依赖。这里我们将对单个训练集输入 $x_(tilde(alpha)) = x$ 计算这些张量，为记号简洁在本分析余下部分省略训练样本指标。

为看到物理，最简单的是看许多许多步梯度下降的 ODE 极限 $eta arrow.br 0$，此时算法投影子取特别简单的形式：

$ Z_(upright("A")) = Z_(upright("B")) = frac(1, 2 (tilde(H)^(\( L \)))^2) thin \, quad Z_(upright("IA")) = Z_(upright("IB")) = Z_(upright("IIA")) = frac(- 1, 6 (tilde(H)^(\( L \)))^3) thin \, quad Z_(upright("IIB")) = frac(- 1, 2 (tilde(H)^(\( L \)))^3) thin \, $<eq:ode-algo-projector-single-input>

参见 @eq:damping-force-sum-NTK-minus、@eq:damping-force-sum-NTK-one 和 @eq:ODE-YZ——@eq:ODE-X-III 推导这些表达式。#footnote[退离 ODE 极限，对有限学习率 $eta$ 的许多许多步梯度下降，单输入 dNTK 算法投影子 @eq:implicit-ZA-tensor 和 @eq:implicit-ZB-tensor 改为由

$ Z_(upright("A")) = frac(1, #scale(x: 120%, y: 120%)[\(] tilde(H)^(\( L \)) #scale(x: 120%, y: 120%)[\)]^2) (frac(1 - eta tilde(H)^(\( L \)), 2 - eta tilde(H)^(\( L \)))) thin \, #h(2em) Z_(upright("B")) = frac(1, 2 #scale(x: 120%, y: 120%)[\(] tilde(H)^(\( L \)) #scale(x: 120%, y: 120%)[\)]^2) thin . $

给出。连同 ddNTK 算法投影子的类似单输入极限，这将意味着同一组比值 @eq:all-the-ratios 决定泛化误差偏差项，不过现在带额外 $eta$ 依赖。特别地，投影子 $Z_(upright("A"))$ 当全局学习率从下方接近 $eta arrow.tr 2 \/ tilde(H)^(\( L \))$ 时发散。这个发散是预期的：如我们在脚注 @footnote:convergence-dynamics 中指出，为使训练动力学在许多许多步 $t arrow.r oo$ 后收敛，我们需要 $\| \| I - eta hat(H) \| \|_oo < 1$。如果你检查，也会看到一些 ddNTK 算法投影子有同样发散。] 把这些投影子 @eq:ode-algo-projector-single-input 代入均值预测的 dNTK 和 ddNTK 贡献 @eq:mean-prediction-DNTK-contribution——@eq:mean-prediction-ddNTK-II-contribution，然后考虑均值预测 $m_(i \; dot(beta))$（@eq:very-general-finite-width-solution-mean-2）的 $1 \/ n$ 部分，我们看到所有各项都正比于下列无量纲比之一：

$ frac(A^(\( L \)), n_(L - 1) (tilde(H)^(\( L \)))^2) thin \, #h(2em) frac(B^(\( L \)), n_(L - 1) (tilde(H)^(\( L \)))^2) thin \, #h(2em) frac(P^(\( L \)), n_(L - 1) (tilde(H)^(\( L \)))^2) thin \, #h(2em) frac(Q^(\( L \)), n_(L - 1) (tilde(H)^(\( L \)))^2) thin \,\
frac(R^(\( L \)) K^(\( L \)), n_(L - 1) (tilde(H)^(\( L \)))^3) thin \, #h(2em) frac(S^(\( L \)) K^(\( L \)), n_(L - 1) (tilde(H)^(\( L \)))^3) thin \, #h(2em) frac(T^(\( L \)) K^(\( L \)), n_(L - 1) (tilde(H)^(\( L \)))^3) thin \, #h(2em) frac(U^(\( L \)) K^(\( L \)), n_(L - 1) (tilde(H)^(\( L \)))^3) thin . $<eq:all-the-ratios>

因此，这八个比值决定有限宽效应相对于领头无限宽项的大小。#footnote[顺带一提，@eq:all-the-ratios 第一行最后两个比值的形式，是我们在 @eq:scaling-relations-dNTK 中用 NTK 均值的两个因子除 dNTK-预激活互关联张量的最终理由，参见我们在 @eq:dimensions-of-P-Q 附近的量纲分析讨论。类似地，@eq:all-the-ratios 第二行四个比值的形式是比值 @eq:scaling-relations-ddNTKs 和 @eq:scaling-relations-ddNTKs-2 的最终理由。对这后一组比值，我们其实应写 $K^(\( L \)) + n_L^(- 1) sum_j y_j^2$ 而不只是 $K^(\( L \))$，特别是当 $K^(\( L \))$ 在 $L$ 中表现为非平凡幂律时；那种情况下，我们其实应按 @eq:rescale-true-outputs 附近讨论用幂律因子 $L^(- p_0 \/ 2)$ 重新缩放目标输出 $y_(i \; tilde(alpha))$。]

重要的是，回忆 NTK 方差的标度律 @eq:NTK-scaling-laws、dNTK-预激活互关联的 @eq:dNTK-scaling-laws 以及 dNTK-预激活互关联的 @eq:scaling-relations-ddNTKs 和 @eq:scaling-relations-ddNTKs-2，我们看到这些无量纲比每一个都将按深宽比 $L \/ n$ 标度（除了次领头的 $U^(\( L \))$ 贡献）。因此总体而言，对有限宽修正我们应发现

$ m_(i \; dot(beta)) - m_(i \; dot(beta))^oo = O #h(-0.17em) (L / n) thin \, $

其中确切一阶常数不重要。重要的是我们确认了对这个修正总体标度的预期，按我们有效理论的#emph[截断]标度：$r equiv L \/ n$。类似地，我们可以通过看协方差 @eq:definition-of-covariance-fully-trained-reprint-prolly 分析泛化误差方差项，但那是大量工作很少回报；这样的分析只会确认领头有限宽修正再次是 $O #h(-0.17em) (L \/ n)$ 阶。

一般地，鉴于深宽比 $L \/ n$ 同时控制系综涨落#emph[和]表征学习，该比值的最优值很可能非零但也小。特别地，表征学习受深度增强，但 $L \/ n$ 过大的网络既会影响系综均值预测，也许更重要的是只在处理#emph[特定]网络时导致指数大的问题：对足够大的 $L \/ n$，我们的典型性原理可能失效，从而泛化误差可能开始表现指数行为。#footnote[在 @sec:signal_prop_finite_width 讨论#emph[涨落]时，我们解释过 $L \/ n$ 过大可能使让特定网络表现为临界成为困难精细调校问题。

一方面，这类涨落对泛化误差偏差部分的贡献是看出这类涨落下游效应可能在训练后导致问题的一种方式。另一方面，涨落可能破坏特定网络临界性这一事实是另一个问题。前者影响整个系综，后者影响单个网络。]

这进一步解释了我们的有效理论描述在 $O #h(-0.17em) (L \/ n)$ 的成功：$L \/ n$ 消失的描述，即无限宽极限，过于简单，无法建模实践中深度神经网络的性质；对更大 $L \/ n$ 的描述，即包含许多高阶修正的#emph[小]宽度或#emph[过]深区域，描述的是不太可能可训练的网络；对 $L \/ n$ 小但非零的描述，即精确到 $O #h(-0.17em) (L \/ n)$ 的领头有限宽有效理论，尽可能简单，同时仍准确描述实践中工作良好的网络。#footnote[为更好理解区分可训练区域与过深区域的尺度，见附录 @app:mi-stuff。关于固定宽度下如何把可训练区域扩展到更大深度的讨论，见我们对附录 @app:residual 中残差网络的讨论。]

总之，我们看到所有领头有限宽修正都完全按我们长期预期的标度，并且高层次讨论了深度与宽度的潜在权衡。原则上，我们可以进一步分析，计算附近输入的多输入递归，计算协方差中所有项，并求出泛化误差中所有带具体系数的 $O #h(-0.17em) (L \/ n)$ 贡献。#footnote[你也可以记住这种标度，更容易地数值计算相关递归的多输入版本，以确定特定感兴趣激活函数的总体系数。这将是分析 $mono("ReLU")$ 类 $mono("GELU")$ 和 $mono("SWISH")$ 网络这些解的一种方式。] 如果我们这样做，它能告诉我们什么？特别地，我们能否不作实验就从理论上优化特定激活函数的深宽比 $L \/ n$？

遗憾的是，在我们工作的阶数，我们还不能用训练结束时的预测公式 @eq:very-general-finite-width-solution-DONT-CHANGE 优化深宽比 $L \/ n$：泛化对深宽比的线性依赖意味着其导数与比值无关；相反，我们需要计算 $O #h(-0.17em) (L^2 \/ n^2)$ 阶更高阶修正才能优化比值——这很难，但在我们发展的有效理论框架中至少直接。#footnote[在 @sec:information-beyond-infinity 中，我们将从#emph[信息论]视角计算这类高阶效应。这一分析将给出优化网络深宽比 $r$ 的启发式处方：我们考虑一个被认为有益于构建表征的辅助#emph[无监督学习]目标，并按#emph[那个]准则而不是泛化误差来优化深宽比。这个设置中，我们能通过权衡领头效应与高阶效应来确定不同激活函数的最优深宽比。这精神上有些类似于 Newton 法通过权衡损失领头下降与次领头损失增加来优化整体学习率，参见 @sec:giant-leap 脚注 @footnote:newtons-method 中关于 Newton 法的讨论。] 在 $O #h(-0.17em) (L \/ n)$ 阶，我们最多只能通过看总体系数符号来了解非零 $L \/ n$ 是否改进泛化。与其经历那番麻烦，我们不如通过尝试理解有限宽下#emph[算法依赖]如何在泛化误差偏差项内导致额外权衡，从均值预测 $m_(i \; dot(beta))$ 中再多榨取一点价值。

==== 训练算法的归纳偏置
<inductive-bias-of-the-training-algorithm>
如多次提到的，通过基于梯度学习优化的无限宽与有限宽网络的一个关键差异，是有限宽网络完全训练后解的#emph[算法依赖]。特别地，解——至少对 MSE 损失——取普适形式 @eq:very-general-finite-width-solution-DONT-CHANGE，解对训练算法的全部依赖编码在#emph[算法投影子] $Z_(upright("A"))$、$Z_(upright("B"))$、$Z_(upright("IA"))$、$Z_(upright("IB"))$、$Z_(upright("IIA"))$ 和 $Z_(upright("IIB"))$ 中，我们已在 @eq:ZB-two-step 对两个二阶更新、@eq:implicit-ZA-tensor——@eq:implicit-ZB-tensor-II 对许多许多步梯度下降、@eq:ODE-YZ——@eq:ODE-YZ-ddNTK-II-2 对梯度下降 ODE 极限显式建立其函数形式。通过这种普适投影，我们现在有理论手段把#emph[训练算法的归纳偏置]与完全训练后神经网络中存在的所有其他归纳偏置分离开。这提供自然方式从理论上评估不同训练算法的相对优劣。

仅通过凝视随机预测 @eq:very-general-finite-width-solution-DONT-CHANGE 就明显的一个方面是，算法投影子只诱导对有限宽预测的 NTK-微分部分的投影，不能影响 NTK-涨落贡献。更具体地，让我们继续讨论泛化误差中的偏差项。特别地，偏差由如下差给出：

$ m_(i \; dot(beta)) - y_(i \; dot(beta)) thin . $

一方面，显然均值预测中的 NTK 方差贡献 @eq:mean-prediction-DNTK-contribution（编码在 $A^(\( L \))$ 和 $B^(\( L \))$ 中）是不可约的，完全独立于训练算法；这个不可约 NTK 方差贡献以固定方式依赖训练数据，源于 NTK 在参数不同实现间的实例间涨落。另一方面，投影子总作用在 NTK-微分张量 $P^(\( L \))$、$Q^(\( L \))$、$R^(\( L \))$、$S^(\( L \))$、$T^(\( L \))$ 和 $U^(\( L \))$ 上；这意味着 dNTK 和 ddNTK 对网络预测的效应可由训练算法调整，并可对不同数据集和任务作不同调校。

重申先前关于权衡的讨论：一方面，NTK 涨落贡献可能有害，因为它导致任何#emph[特定]网络临界性失效。另一方面，后一个 NTK-微分贡献是有限宽非平凡表征学习的最终来源，因此让这个贡献大一些会很好。有了这些算法投影子，我们现在有直接手段增强后一收益而固定前一成本。

理解这些算法投影子的一种方式，是把它看作学习算法的样本空间#emph[对偶描述]，类似于我们在 @sec:lazy-kernel 和 @sec:nonlinear-model 中探索的特征函数 $phi.alt_j \( x \)$ 与核 $k \( x_(delta_1) \, x_(delta_2) \)$ 之间的关系。从参数空间微观视角，学习算法如梯度下降显式作用在参数上。训练结束时，算法所有细节都隐含在训练后参数 $theta^star.op$ 中，使其对模型预测的影响难以理解。从这一视角，算法易于定义（@sec:gd），但对一般相互作用机器学习模型明显难以分析（@subsec:real-GD-at-finite-width）。然而，如果你能分析或#emph[求解]模型以找到其样本空间对偶描述，那么算法投影子使学习算法的影响显式化。#footnote[这就是我们在 @eq:lofty-goal-refined 中说对训练后系综以学习算法为条件会是#emph[简单]的意思。]

类似于（近）线性模型的（近）核视角，算法投影子在泛化误差中的出现意味着我们可以开始直接#emph[工程化]它们：要么选择它们直接用于形如 @eq:very-general-finite-width-solution-DONT-CHANGE 的预测公式，要么尝试寻找算法投影子的参数空间对偶。虽然我们预期后一任务困难——就像找到特定核对应的特征函数往往很难——但它可能非常值得探索，作为直接工程化训练算法归纳偏置的手段。#footnote[这也可看作非线性或相互作用机器学习模型的另一个优势。对线性模型，解总独立于学习算法细节（@subsec:algorithmic-independence-at-infinity）。]

特别地，我们预期通过设计更适合架构细节或底层数据集/任务性质的算法，这可能显著改进泛化。#footnote[由于算法投影子有样本指标，算法的#emph[最优]选择一般将依赖训练集的细节与结构，以及模型定义。] 这个设计过程原则上可如下进行：#emph[（i）] 工程化算法投影子所期望的函数形式；然后 #emph[（ii）] 确定导致投影子具有这些期望性质或特定函数形式的参数空间训练算法。虽然这种#strong[逆向算法设计]的更多细节超出本书范围，我们认为这种#emph[对偶]分析路线有潜力解锁对训练算法归纳偏置、网络架构归纳偏置以及模型最终成功之间关系的更深入理解。

==== 没有地方使梯度下降 = 精确贝叶斯推断
<theres-no-place-where-gradient-descent-exact-bayesian-inference>
最后，好奇的读者可能想知道我们在 @subsec:NTKprediction 中详述的无限宽极限下梯度下降优化与精确贝叶斯推断之间的联系，是否持续到更现实的有限宽网络。简言之，答案是否定的。

详细地说，回忆匹配无限宽下基于梯度学习与贝叶斯推断的训练超参数设置 @eq:last-layer-bayes-learning-rate 和 @eq:hidden-layer-bayes-learning-rate。特别地，后一条件 @eq:hidden-layer-bayes-learning-rate 要求关掉隐藏层中的任何学习：

$ lambda_b^(\( ell \)) = 0 thin \, #h(2em) lambda_W^(\( ell \)) = 0 thin \, #h(2em) "对" quad ell < L thin . $<eq:hidden-layer-bayes-learning-rate-reprint>

重要的是，这使隐藏层 NTK 精确为零：对任意有限宽，$ell < L$ 时 $hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) = 0$，参见 @eq:NTH-recursion-without-expectation。接下来，翻回去看 dNTK-预激活互关联张量的 $P$-和 $Q$-递归 @eq:dNTKP-recursion-explicit 和 @eq:dNTKQ-recursion-explicit，然后你大概还想翻更回去看 $F$-和 $B$-递归 @eq:F-recursion 和 @eq:B-recursion。（我们会在这里等你回来。）你应立即注意到问题：如果隐藏层 NTK 均值为零，则在此阶 $B^(\( ell \)) = 0$、$F^(\( ell \)) = 0$，这一切合起来意味着 $P^(\( L \)) = Q^(\( L \)) = 0$。因此 dNTK 的所有效应被关掉。类似地，如果你翻回去看 $R$-、$S$-、$T$-和 $U$-递归 @eq:R-recursion 和 @eq:S-recursion——@eq:U-recursion，会注意到 ddNTK 的所有效应也被关掉。因此我们的有限宽基于梯度学习系综均值预测 @eq:very-general-finite-width-solution-mean-2 #emph[不能]匹配有限宽精确贝叶斯后验均值 @eq:mean-posterior-prediction-by-exact-Bayesian-at-finite-width。

注意这种不匹配事后看来显而易见；只训练最后一层 @eq:hidden-layer-bayes-learning-rate-reprint 时，我们得到线性模型 @eq:linear-model-BI。换句话说，由于 @eq:hidden-layer-bayes-learning-rate-reprint 的超参数选择导致模型具有训练过程中固定的随机特征，这些设置不可能有表征学习。相反，我们在 @subsec:presence-RL-Bayes 研究有限宽精确贝叶斯推断时发现了非平凡表征学习。

最终，对贝叶斯推断我们只关心预激活分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$，而对基于梯度学习我们需要考虑联合预激活-NTK-dNTK-ddNTK 分布 $p #h(-0.17em) (z^(\( L \)) \, hat(H)^(\( L \)) \, accent(upright("d") H, ̂)^(\( L \)) \, accent(upright("dd")_(upright("I")) H, ̂)^(\( L \)) \, accent(upright("dd")_(upright("II")) H, ̂)^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D))$，它纳入初始化时预激活导数的统计：这些模型输出导数对精确贝叶斯推断器不可见。

== ddNTK 的 RG 流：完整表达式
<sec:gross-ddNTK-things>
这些表达式有点可怕，所以我们决定把它们藏在这里章末。因此它们真正需要只出于三个原因：#emph[（i）] 显式检查超参数设置 @eq:hidden-layer-bayes-learning-rate-reprint 下没有任何 NTK 微分，从而确认梯度下降与贝叶斯推断之间的联系在有限宽下不持续；#emph[（ii）] 检查我们 @sec:ddNTKs 中讨论的 ddNTK 深度-宽度标度细节；#emph[（iii）] 更一般地计算 ddNTK 对系综均值预测的贡献 @eq:mean-prediction-ddNTK-I-contribution 和 @eq:mean-prediction-ddNTK-II-contribution 对多输入——解析或数值——或计算随机预测 @eq:very-general-finite-width-solution-DONT-CHANGE 的其他高阶统计。

==== $accent(upright("dd")_(upright("I")) H, ̂)$ 随机前向方程
<widehattextdd_textih-stochastic-forward-equation>
$  & accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 i_3 \; delta_0 delta_1 delta_2 delta_3)^(\( ell + 1 \)) thin\
= & med med med delta_(i_0 i_1) lambda_W^(\( ell + 1 \)) / n_ell #h(-0.17em) #h(-0.17em) sum_(j_0 \, j_1 \, j_2 \, j_3 = 1)^(n_ell) #h(-0.17em) #h(-0.17em) delta_(j_0 j_1) W_(i_2 j_2)^(\( ell + 1 \)) W_(i_3 j_3)^(\( ell + 1 \)) sigma_(j_1 \; delta_1)^(\( ell \)) sigma_(j_2 \; delta_2)^(' thin \( ell \)) sigma_(j_3 \; delta_3)^(' thin \( ell \)) thin\
 & #h(2em) #h(2em) quad times #scale(x: 180%, y: 180%)[\[] sigma_(j_0 \; delta_0)^('' thin \( ell \)) hat(H)_(j_0 j_2 \; delta_0 delta_2)^(\( ell \)) hat(H)_(j_0 j_3 \; delta_0 delta_3)^(\( ell \)) + sigma_(j_0 \; delta_0)^(' thin \( ell \)) accent(upright("d") H, ̂)_(j_0 j_2 j_3 \; delta_0 delta_2 delta_3)^(\( ell \)) #scale(x: 180%, y: 180%)[\]] thin\
 & + delta_(i_0 i_2) lambda_W^(\( ell + 1 \)) / n_ell #h(-0.17em) #h(-0.17em) sum_(j_0 \, j_1 \, j_2 \, j_3 = 1)^(n_ell) #h(-0.17em) #h(-0.17em) delta_(j_0 j_2) W_(i_3 j_3)^(\( ell + 1 \)) W_(i_1 j_1)^(\( ell + 1 \)) sigma_(j_2 \; delta_2)^(\( ell \)) sigma_(j_3 \; delta_3)^(' thin \( ell \)) sigma_(j_1 \; delta_1)^(' thin \( ell \)) thin\
 & #h(2em) #h(2em) quad times #scale(x: 180%, y: 180%)[\[] sigma_(j_0 \; delta_0)^('' thin \( ell \)) hat(H)_(j_0 j_3 \; delta_0 delta_3)^(\( ell \)) hat(H)_(j_0 j_1 \; delta_0 delta_1)^(\( ell \)) + sigma_(j_0 \; delta_0)^(' thin \( ell \)) accent(upright("d") H, ̂)_(j_0 j_3 j_1 \; delta_0 delta_3 delta_1)^(\( ell \)) #scale(x: 180%, y: 180%)[\]] thin\
 & + delta_(i_0 i_3) lambda_W^(\( ell + 1 \)) / n_ell #h(-0.17em) #h(-0.17em) sum_(j_0 \, j_1 \, j_2 \, j_3 = 1)^(n_ell) #h(-0.17em) #h(-0.17em) delta_(j_0 j_3) W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \)) sigma_(j_3 \; delta_3)^(\( ell \)) sigma_(j_1 \; delta_1)^(' thin \( ell \)) sigma_(j_2 \; delta_2)^(' thin \( ell \)) thin\
 & #h(2em) #h(2em) quad times #scale(x: 180%, y: 180%)[\[] sigma_(j_0 \; delta_0)^('' thin \( ell \)) hat(H)_(j_0 j_1 \; delta_0 delta_1)^(\( ell \)) hat(H)_(j_0 j_2 \; delta_0 delta_2)^(\( ell \)) + sigma_(j_0 \; delta_0)^(' thin \( ell \)) accent(upright("d") H, ̂)_(j_0 j_1 j_2 \; delta_0 delta_1 delta_2)^(\( ell \)) #scale(x: 180%, y: 180%)[\]] thin\
 & + #h(-0.17em) #h(-0.17em) sum_(j_0 \, j_1 \, j_2 \, j_3 = 1)^(n_ell) #h(-0.17em) #h(-0.17em) W_(i_0 j_0)^(\( ell + 1 \)) W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \)) W_(i_3 j_3)^(\( ell + 1 \)) sigma_(j_1 \; delta_1)^(' thin \( ell \)) sigma_(j_2 \; delta_2)^(' thin \( ell \)) sigma_(j_3 \; delta_3)^(' thin \( ell \)) thin\
 & #h(2em) #h(2em) quad times #scale(x: 180%, y: 180%)[\[] sigma_(j_0 \; delta_0)^(' thin \( ell \)) accent(upright("dd")_(upright("I")) H, ̂)_(j_0 j_1 j_2 j_3 \; delta_0 delta_1 delta_2 delta_3)^(\( ell \)) + sigma_(j_0 \; delta_0)^('' thin \( ell \)) accent(upright("d") H, ̂)_(j_0 j_1 j_2 \; delta_0 delta_1 delta_2)^(\( ell \)) hat(H)_(j_0 j_3 \; delta_0 delta_3)^(\( ell \)) thin\
 & #h(2em) #h(2em) quad #h(2em) + sigma_(j_0 \; delta_0)^('' thin \( ell \)) accent(upright("d") H, ̂)_(j_0 j_2 j_3 \; delta_0 delta_2 delta_3)^(\( ell \)) hat(H)_(j_0 j_1 \; delta_0 delta_1)^(\( ell \)) + sigma_(j_0 \; delta_0)^('' thin \( ell \)) accent(upright("d") H, ̂)_(j_0 j_3 j_1 \; delta_0 delta_3 delta_1)^(\( ell \)) hat(H)_(j_0 j_2 \; delta_0 delta_2)^(\( ell \)) thin\
 & #h(2em) #h(2em) #h(2em) #h(2em) + sigma_(j_0 delta_0)^(''' \( ell \)) hat(H)_(j_0 j_1 \; delta_0 delta_1)^(\( ell \)) hat(H)_(j_0 j_2 \; delta_0 delta_2)^(\( ell \)) hat(H)_(j_0 j_3 \; delta_0 delta_3)^(\( ell \)) #scale(x: 180%, y: 180%)[\]] thin \, $<eq:ddNTK-forward-equation>

==== $accent(upright("dd")_(upright("II")) H, ̂)$ 随机前向方程
<widehattextdd_textiih-stochastic-forward-equation>
$  & accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 i_3 i_4 \; delta_1 delta_2 delta_3 delta_4)^(\( ell + 1 \)) thin\
= & delta_(i_1 i_3) delta_(i_2 i_4) (lambda_W^(\( ell + 1 \)) / n_ell)^2 #h(-0.17em) #h(-0.17em) sum_(j \, k = 1)^(n_ell) #h(-0.17em) #h(-0.17em) sigma_(j \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(j \; delta_3)^(\( ell \)) sigma_(k \; delta_4)^(\( ell \)) hat(H)_(j k \; delta_1 delta_2)^(\( ell \)) thin\
 & + delta_(i_1 i_2) lambda_W^(\( ell + 1 \)) / n_ell #h(-0.17em) #h(-0.17em) sum_(j_1 \, dots.h \, j_4 = 1)^(n_ell) #h(-0.17em) #h(-0.17em) delta_(j_1 j_2) W_(i_3 j_3)^(\( ell + 1 \)) W_(i_4 j_4)^(\( ell + 1 \)) sigma_(j_1 \; delta_1)^(' thin \( ell \)) sigma_(j_2 \; delta_2)^(' thin \( ell \)) sigma_(j_3 \; delta_3)^(' thin \( ell \)) sigma_(j_4 \; delta_4)^(' thin \( ell \)) hat(H)_(j_1 j_3 \; delta_1 delta_3)^(\( ell \)) hat(H)_(j_2 j_4 \; delta_2 delta_4)^(\( ell \)) thin\
 & + delta_(i_1 i_3) lambda_W^(\( ell + 1 \)) / n_ell #h(-0.17em) #h(-0.17em) sum_(j_1 \, dots.h \, j_4 = 1)^(n_ell) #h(-0.17em) #h(-0.17em) delta_(j_1 j_3) W_(i_2 j_2)^(\( ell + 1 \)) W_(i_4 j_4)^(\( ell + 1 \)) sigma_(j_3 \; delta_3)^(\( ell \)) sigma_(j_4 \; delta_4)^(' thin \( ell \)) sigma_(j_1 \; delta_1)^(' thin \( ell \)) thin\
 & #h(2em) #h(2em) quad times #scale(x: 180%, y: 180%)[\[] sigma_(j_2 \; delta_2)^('' thin \( ell \)) hat(H)_(j_2 j_1 \; delta_2 delta_1)^(\( ell \)) hat(H)_(j_2 j_4 \; delta_2 delta_4)^(\( ell \)) + sigma_(j_2 \; delta_2)^(' thin \( ell \)) accent(upright("d") H, ̂)_(j_2 j_1 j_4 \; delta_2 delta_1 delta_4)^(\( ell \)) #scale(x: 180%, y: 180%)[\]] thin\
 & + delta_(i_2 i_4) lambda_W^(\( ell + 1 \)) / n_ell #h(-0.17em) #h(-0.17em) sum_(j_1 \, dots.h \, j_4 = 1)^(n_ell) #h(-0.17em) #h(-0.17em) delta_(j_2 j_4) W_(i_1 j_1)^(\( ell + 1 \)) W_(i_3 j_3)^(\( ell + 1 \)) sigma_(j_4 \; delta_4)^(\( ell \)) sigma_(j_3 \; delta_3)^(' thin \( ell \)) sigma_(j_2 \; delta_2)^(' thin \( ell \)) thin\
 & #h(2em) #h(2em) quad times #scale(x: 180%, y: 180%)[\[] sigma_(j_1 \; delta_1)^('' thin \( ell \)) hat(H)_(j_1 j_2 \; delta_1 delta_2)^(\( ell \)) hat(H)_(j_1 j_3 \; delta_1 delta_3)^(\( ell \)) + sigma_(j_1 \; delta_1)^(' thin \( ell \)) accent(upright("d") H, ̂)_(j_1 j_2 j_3 \; delta_1 delta_2 delta_3)^(\( ell \)) #scale(x: 180%, y: 180%)[\]] thin\
 & + #h(-0.17em) #h(-0.17em) sum_(j_1 \, j_2 \, j_3 \, j_4 = 1)^(n_ell) #h(-0.17em) #h(-0.17em) W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \)) W_(i_3 j_3)^(\( ell + 1 \)) W_(i_4 j_4)^(\( ell + 1 \)) sigma_(j_3 \; delta_3)^(' thin \( ell \)) sigma_(j_4 \; delta_4)^(' thin \( ell \)) thin\
 & #h(2em) #h(2em) quad times #scale(x: 180%, y: 180%)[\[] sigma_(j_1 \; delta_1)^(' thin \( ell \)) sigma_(j_2 \; delta_2)^(' thin \( ell \)) accent(upright("dd")_(upright("II")) H, ̂)_(j_1 j_2 j_3 j_4 \; delta_1 delta_2 delta_3 delta_4)^(\( ell \)) + sigma_(j_1 \; delta_1)^('' thin \( ell \)) sigma_(j_2 \; delta_2)^('' thin \( ell \)) hat(H)_(j_1 j_2 \; delta_1 delta_2)^(\( ell \)) hat(H)_(j_1 j_3 \; delta_1 delta_3)^(\( ell \)) hat(H)_(j_2 j_4 \; delta_2 delta_4)^(\( ell \)) thin\
 & #h(2em) #h(2em) #h(2em) quad + sigma_(j_1 \; delta_1)^(' thin \( ell \)) sigma_(j_2 \; delta_2)^('' thin \( ell \)) hat(H)_(j_2 j_4 \; delta_2 delta_4)^(\( ell \)) accent(upright("d") H, ̂)_(j_1 j_2 j_3 \; delta_1 delta_2 delta_3)^(\( ell \)) + sigma_(j_2 \; delta_2)^(' thin \( ell \)) sigma_(j_1 \; delta_1)^('' thin \( ell \)) hat(H)_(j_1 j_3 \; delta_1 delta_3)^(\( ell \)) accent(upright("d") H, ̂)_(j_2 j_1 j_4 \; delta_2 delta_1 delta_4)^(\( ell \)) #scale(x: 180%, y: 180%)[\]] thin \, $<eq:ddNTK-II-forward-equation>

==== $accent(upright("dd")_(upright("I")) H, ̂)$ 递归
<widehattextdd_textih-recursion>
第一个 ddNTK 的均值分解为

$  & bb(E) [accent(upright("dd")_(upright("I")) H, ̂)_(i_0 i_1 i_2 i_3 \; delta_0 delta_1 delta_2 delta_3)^(\( ell \))] thin\
= & 1 / n_(ell - 1) [delta_(i_0 i_1) delta_(i_2 i_3) R_(delta_0 delta_1 delta_2 delta_3)^(\( ell \)) + delta_(i_0 i_2) delta_(i_3 i_1) R_(delta_0 delta_2 delta_3 delta_1)^(\( ell \)) + delta_(i_0 i_3) delta_(i_1 i_2) R_(delta_0 delta_3 delta_1 delta_2)^(\( ell \))] thin . $

张量 $R_()^(\( ell \))$ 满足如下逐层递归：

$  & R_(delta_0 delta_1 delta_2 delta_3)^(\( ell + 1 \)) thin\
= & lambda_W^(\( ell + 1 \)) C_W^(\( ell + 1 \)) ⟨sigma_(delta_0)^('') sigma_(delta_1) sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \))) H_(delta_0 delta_2)^(\( ell \)) H_(delta_0 delta_3)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \)))) (lambda_W^(\( ell + 1 \)) ⟨sigma_(delta_0)^('') sigma_(delta_1)⟩_(G^(\( ell \)))) B_(delta_0 delta_0 delta_2 delta_3)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \)))) [lambda_W^(\( ell + 1 \)) (⟨sigma_(delta_0)^('') sigma_(delta_1)⟩_(G^(\( ell \))) P_(delta_0 delta_2 delta_3 delta_0)^(\( ell \)) + ⟨sigma'_(delta_0) sigma'_(delta_1)⟩_(G^(\( ell \))) P_(delta_0 delta_2 delta_3 delta_1)^(\( ell \)))] thin\
 & + (C_W^(\( ell + 1 \)))^2 ⟨sigma_(delta_0)^(''') sigma'_(delta_1) sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \))) H_(delta_0 delta_1)^(\( ell \)) H_(delta_0 delta_2)^(\( ell \)) H_(delta_0 delta_3)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \)))) (C_W^(\( ell + 1 \)) ⟨sigma_(delta_0)^(''') sigma'_(delta_1)⟩_(G^(\( ell \)))) B_(delta_0 delta_0 delta_2 delta_3)^(\( ell \)) H_(delta_0 delta_1)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \)))) [C_W^(\( ell + 1 \)) (⟨sigma_(delta_0)^(''') sigma'_(delta_1)⟩_(G^(\( ell \))) P_(delta_0 delta_2 delta_3 delta_0)^(\( ell \)) + ⟨sigma_(delta_0)^('') sigma_(delta_1)^('')⟩_(G^(\( ell \))) P_(delta_0 delta_2 delta_3 delta_1)^(\( ell \)))] H_(delta_0 delta_1)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \)))) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_0) sigma'_(delta_1)⟩_(G^(\( ell \)))) R_(delta_0 delta_1 delta_2 delta_3)^(\( ell \)) thin + O #h(-0.17em) (1 / n) thin . $<eq:R-recursion>

==== $accent(upright("dd")_(upright("II")) H, ̂)$ 递归
<widehattextdd_textiih-recursions>
第二个 ddNTK 的均值分解为

$  & bb(E) [accent(upright("dd")_(upright("II")) H, ̂)_(i_1 i_2 i_3 i_4 \; delta_1 delta_2 delta_3 delta_4)^(\( ell \))] thin\
= & 1 / n_(ell - 1) [delta_(i_1 i_2) delta_(i_3 i_4) S_(delta_1 delta_2 delta_3 delta_4)^(\( ell \)) + delta_(i_1 i_3) delta_(i_4 i_2) T_(delta_1 delta_3 delta_4 delta_2)^(\( ell \)) + delta_(i_1 i_4) delta_(i_2 i_3) U_(delta_1 delta_4 delta_2 delta_3)^(\( ell \))] thin . $

张量 $S_()^(\( ell \))$ 满足如下逐层递归：

$  & S_(delta_1 delta_2 delta_3 delta_4)^(\( ell + 1 \)) thin\
= & C_W^(\( ell + 1 \)) lambda_W^(\( ell + 1 \)) ⟨sigma'_(delta_1) sigma'_(delta_2) sigma'_(delta_3) sigma'_(delta_4)⟩_(G^(\( ell \))) H_(delta_1 delta_3)^(\( ell \)) H_(delta_2 delta_4)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_3) sigma'_(delta_4)⟩_(G^(\( ell \)))) [lambda_W^(\( ell + 1 \)) ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(G^(\( ell \))) + C_W^(\( ell + 1 \)) H_(delta_1 delta_2)^(\( ell \)) ⟨sigma_(delta_1)^('') sigma_(delta_2)^('')⟩_(G^(\( ell \)))] B_(delta_1 delta_2 delta_3 delta_4)^(\( ell \)) thin\
 & + (C_W^(\( ell + 1 \)))^2 ⟨sigma_(delta_1)^('') sigma_(delta_2)^('') sigma'_(delta_3) sigma'_(delta_4)⟩_(G^(\( ell \))) H_(delta_1 delta_2)^(\( ell \)) H_(delta_1 delta_3)^(\( ell \)) H_(delta_2 delta_4)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(G^(\( ell \)))) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_3) sigma'_(delta_4)⟩_(G^(\( ell \)))) S_(delta_1 delta_2 delta_3 delta_4)^(\( ell \)) + O #h(-0.17em) (1 / n) thin . $<eq:S-recursion>

张量 $T_()^(\( ell \))$ 满足如下逐层递归：

$  & T_(delta_1 delta_3 delta_4 delta_2)^(\( ell + 1 \)) thin\
= & (lambda_W^(\( ell + 1 \)))^2 ⟨sigma'_(delta_1) sigma'_(delta_2) sigma_(delta_3) sigma_(delta_4)⟩_(G^(\( ell \))) H_(delta_1 delta_2)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (lambda_W^(\( ell + 1 \)))^2 sum_(delta_5 \, dots.h \, delta_8 in cal(D)) ⟨z_(delta_5) sigma'_(delta_1) sigma_(delta_3)⟩_(G^(\( ell \))) ⟨z_(delta_6) sigma'_(delta_2) sigma_(delta_4)⟩_(G^(\( ell \))) G_(\( ell \))^(delta_5 delta_7) G_(\( ell \))^(delta_6 delta_8) F_(delta_7 delta_1 delta_8 delta_2)^(\( ell \)) thin\
 & + C_W^(\( ell + 1 \)) lambda_W^(\( ell + 1 \)) ⟨sigma'_(delta_1) sigma_(delta_2)^('') sigma_(delta_3) sigma'_(delta_4)⟩_(G^(\( ell \))) H_(delta_2 delta_1)^(\( ell \)) H_(delta_2 delta_4)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) C_W^(\( ell + 1 \)) lambda_W^(\( ell + 1 \)) H_(delta_2 delta_4)^(\( ell \)) sum_(delta_5 \, dots.h \, delta_8 in cal(D)) ⟨z_(delta_5) sigma'_(delta_1) sigma_(delta_3)⟩_(G^(\( ell \))) ⟨z_(delta_6) sigma_(delta_2)^('') sigma'_(delta_4)⟩_(G^(\( ell \))) G_(\( ell \))^(delta_5 delta_7) G_(\( ell \))^(delta_6 delta_8) F_(delta_7 delta_1 delta_8 delta_2)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) C_W^(\( ell + 1 \)) lambda_W^(\( ell + 1 \)) ⟨sigma'_(delta_2) sigma'_(delta_4)⟩_(G^(\( ell \))) (⟨sigma_(delta_1)^('') sigma_(delta_3)⟩_(G^(\( ell \))) Q_(delta_2 delta_4 delta_1 delta_1)^(\( ell \)) + ⟨sigma'_(delta_1) sigma'_(delta_3)⟩_(G^(\( ell \))) Q_(delta_2 delta_4 delta_1 delta_3)^(\( ell \))) thin\
 & + C_W^(\( ell + 1 \)) lambda_W^(\( ell + 1 \)) ⟨sigma'_(delta_2) sigma_(delta_1)^('') sigma_(delta_4) sigma'_(delta_3)⟩_(G^(\( ell \))) H_(delta_1 delta_2)^(\( ell \)) H_(delta_1 delta_3)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) C_W^(\( ell + 1 \)) lambda_W^(\( ell + 1 \)) H_(delta_1 delta_3)^(\( ell \)) sum_(delta_5 \, dots.h \, delta_8 in cal(D)) ⟨z_(delta_5) sigma'_(delta_2) sigma_(delta_4)⟩_(G^(\( ell \))) ⟨z_(delta_6) sigma_(delta_1)^('') sigma'_(delta_3)⟩_(G^(\( ell \))) G_(\( ell \))^(delta_5 delta_7) G_(\( ell \))^(delta_6 delta_8) F_(delta_7 delta_2 delta_8 delta_1)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) C_W^(\( ell + 1 \)) lambda_W^(\( ell + 1 \)) ⟨sigma'_(delta_1) sigma'_(delta_3)⟩_(G^(\( ell \))) (⟨sigma_(delta_2)^('') sigma_(delta_4)⟩_(G^(\( ell \))) Q_(delta_1 delta_3 delta_2 delta_2)^(\( ell \)) + ⟨sigma'_(delta_2) sigma'_(delta_4)⟩_(G^(\( ell \))) Q_(delta_1 delta_3 delta_2 delta_4)^(\( ell \))) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)))^2 ⟨sigma'_(delta_1) sigma'_(delta_3)⟩_(G^(\( ell \))) ⟨sigma'_(delta_2) sigma'_(delta_4)⟩_(G^(\( ell \))) T_(delta_1 delta_3 delta_4 delta_2)^(\( ell \)) thin\
 & + (C_W^(\( ell + 1 \)))^2 ⟨sigma_(delta_1)^('') sigma_(delta_2)^('') sigma'_(delta_3) sigma'_(delta_4)⟩_(G^(\( ell \))) H_(delta_1 delta_2)^(\( ell \)) H_(delta_1 delta_3)^(\( ell \)) H_(delta_2 delta_4)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)))^2 H_(delta_1 delta_3)^(\( ell \)) H_(delta_2 delta_4)^(\( ell \)) sum_(delta_5 \, dots.h \, delta_8 in cal(D)) ⟨z_(delta_5) sigma_(delta_1)^('') sigma'_(delta_3)⟩_(G^(\( ell \))) ⟨z_(delta_6) sigma_(delta_2)^('') sigma'_(delta_4)⟩_(G^(\( ell \))) G_(\( ell \))^(delta_5 delta_7) G_(\( ell \))^(delta_6 delta_8) F_(delta_7 delta_1 delta_8 delta_2)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)))^2 H_(delta_2 delta_4)^(\( ell \)) ⟨sigma'_(delta_1) sigma'_(delta_3)⟩_(G^(\( ell \))) (⟨sigma_(delta_2)^(''') sigma'_(delta_4)⟩_(G^(\( ell \))) Q_(delta_1 delta_3 delta_2 delta_2)^(\( ell \)) + ⟨sigma_(delta_2)^('') sigma_(delta_4)^('')⟩_(G^(\( ell \))) Q_(delta_1 delta_3 delta_2 delta_4)^(\( ell \))) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)))^2 H_(delta_1 delta_3)^(\( ell \)) ⟨sigma'_(delta_2) sigma'_(delta_4)⟩_(G^(\( ell \))) (⟨sigma_(delta_1)^(''') sigma'_(delta_3)⟩_(G^(\( ell \))) Q_(delta_2 delta_4 delta_1 delta_1)^(\( ell \)) + ⟨sigma_(delta_1)^('') sigma_(delta_3)^('')⟩_(G^(\( ell \))) Q_(delta_2 delta_4 delta_1 delta_3)^(\( ell \))) thin\
 & + O #h(-0.17em) (1 / n) thin . $<eq:T-recursion>

张量 $U_()^(\( ell \))$ 满足如下逐层递归：

$ U_(delta_1 delta_4 delta_2 delta_3)^(\( ell + 1 \)) = & (C_W^(\( ell + 1 \)))^2 ⟨sigma_(delta_1)^('') sigma_(delta_2)^('') sigma'_(delta_3) sigma'_(delta_4)⟩_(G^(\( ell \))) H_(delta_1 delta_2)^(\( ell \)) H_(delta_1 delta_3)^(\( ell \)) H_(delta_2 delta_4)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_1) sigma'_(delta_4)⟩_(G^(\( ell \)))) (C_W^(\( ell + 1 \)) ⟨sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \)))) U_(delta_1 delta_4 delta_2 delta_3)^(\( ell \)) + O #h(-0.17em) (1 / n) thin . $<eq:U-recursion>
