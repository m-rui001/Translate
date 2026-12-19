= 表征学习
<ch:features>
#block[
几乎不可否认，一切理论的最高目标，是让不可约的基本要素尽可能简单、尽可能少，同时又不放弃对任何一条经验材料的充分表征。

Albert Einstein，1933 年讲座“论理论物理的方法” \[65\]。

]
上一章我们理解到线性模型无法从数据学习特征。因此，无限宽极限过于简单，不能为深度学习提供充分表征；为了纳入其不可约的基本要素——表征学习——研究有限宽网络在#emph[定性上]很重要。

本章前半部分，我们将通过把网络输出梯度下降更新的泰勒展开扩展到全局学习率 $eta$ 的二阶，分析其领头修正。进一步看到在 NTK 更新的一阶泰勒展开中出现类似贡献后，我们将展示这个修正是有限宽效应。NTK 从固定升级为动态，表明对有限宽网络，组成 NTK 的特征函数本身在训练过程中从数据学习。

遗憾的是，对动力学的完整 $O #h(-0.17em) (1 \/ n)$ 贡献还包括来自把网络输出更新按全局学习率 $eta$ 展开到三阶、以及类似地把 NTK 更新按 $eta$ 展开到二阶的项。虽然要真正计算完全训练后有限宽网络的分布必须纳入这些贡献，但网络输出的 $O #h(-0.17em) (eta^2)$ 展开与 NTK 的 $O #h(-0.17em) (eta)$ 展开已足以定性研究这些模型中表征学习的机制。

考虑到这一点，为把表征学习的教学与真实 MLP  messy 的现象学细节分开，本章后半部分我们将聚焦于一个简化模型，它等价于这个 $O #h(-0.17em) (eta^2)$ 截断，并给出表征学习的最小定性图景。我们讨论的这些最小模型构成一类有效且可能有用的执行表征学习的机器学习模型，不过恼人的是有限宽 MLP 不在这一类中。认真倾听这些真实 MLP，我们将在下一整章（@ch:eot）中完整细致地算出它们的 $O #h(-0.17em) (1 \/ n)$ 训练动力学。

首先，在 @sec:dNTK 中我们将算出对预激活更新的这个 $eta$ 二阶贡献以及对 NTK 更新的 $eta$ 一阶贡献。这让我们能把所有表征学习源自一个不可约基本要素：#emph[神经正切核的微分]（dNTK）：正如 NTK 支配预激活的 $eta$ 领头阶动力学，dNTK 支配 NTK 的 $eta$ 领头阶动力学。

这样把 dNTK 识别为表征学习的驱动者之后，在 @sec:dNTK-RG 中我们将递归确定它作为网络层 $ell$ 的函数与预激活的关联。具体地，我们将先推导 dNTK 的随机前向方程，然后计算确定初始化时预激活-NTK-dNTK 联合分布统计所需的其余递归。因此，本节镜像了我们在 @ch:ngp 和 @ch:NTKa 中#emph[RG 流]分析的结构。重要的是，我们将看到所有涉及 dNTK 的统计都是 $O #h(-0.17em) (1 \/ n)$ 阶，因而只在有限宽下贡献。

在 @sec:dNTK-criticality 中，我们将应用临界性与普适性原理分析新的 dNTK 递归。由于我们的所有超参数已由 @ch:eft-mlp 中预激活的平行分析（固定初始化超参数）和 @ch:eft-ntk 中 NTK 的分析（固定训练超参数）确定，这里我们的焦点将是在这些固定超参数下计算 dNTK 统计的深度和宽度标度。正如你可能猜到的，我们将在两个普适类（@subsec:dntk_criticality_scale_invariant 和 @subsec:dntk_criticality_tanh_univ）中发现，dNTK 的效应——因而表征学习的一个来源——正比于我们的有效理论截断，即深宽比 $L \/ n$。

既然已经牢固确立 NTK 在有限宽下演化——并且算出了其动力学的一个重要贡献——在 @sec:nonlinear-model 中我们将退一步寻找更广阔背景，镜像我们在 @sec:lazy-kernel 中对无限宽网络的讨论。为此，在 @subsec:nonlinear-models 中我们将引入一类#emph[非线性模型]——特别聚焦于#emph[二次模型]——从而最小地扩展传统机器学习主力——线性模型。这个二次模型提供表征学习的#emph[最小模型]，独立于任何神经网络抽象。此外，这些模型简单且完全可分析，却能捕捉表征学习的本质。

解出蕴含的#emph[近线性二次回归]问题后，在 @subsec:nearly-kernel-methods 中我们将进一步给出二次模型解的对偶描述，称之为#emph[近核方法]。这将让我们识别在这个最小设置中对应 dNTK 的对象，并展示如何用从数据学习的#emph[训练后]核作测试集预测。总体而言，我们希望这个框架作为一类学习表征的新近简单机器学习模型，具有进一步的理论和实践意义。

此时，这些近核方法与有限宽网络之间的联系——至少在 $eta^2$ 阶——将几乎显然，在 @subsec:nonlinear-at-finite 中我们将使之显式。这样，我们将精确理解深度学习如何是表征学习的#emph[非最小]模型。最终我们将得出结论：深度学习的力量在于#emph[深]——由逐层 RG 流诱导的网络架构归纳偏置——提供了作为#emph[学习]起点的特别好初始特征选择。这些观察对我们在下一章解释有些凌乱的有限宽解很有帮助。

== 神经正切核的微分
<sec:dNTK>
回忆梯度下降第一步中，任意特定网络第 $ell$ 层参数的变化由 @eq:gd-update-lambda 给出：

$ macron(d) theta_mu^(\( ell \)) equiv theta_mu^(\( ell \)) \( t = 1 \) - theta_mu^(\( ell \)) \( t = 0 \) = - eta sum_nu lambda_(mu nu)^(\( ell \)) (sum_(k = 1)^(n_L) sum_(tilde(alpha) in cal(A)) frac(partial cal(L)_(cal(A)), partial z_(k \; tilde(alpha))^(\( L \))) frac(d z_(k \; tilde(alpha))^(\( L \)), d theta_nu^(\( ell \)))) thin . $<eq:gd-update-theta-for-one-last-time>

本节中显式指定每个参数来自哪一层会有帮助。特别地，这里 $theta_mu^(\( ell \))$ 表示第 $ell$ 层偏置 $theta_mu^(\( ell \)) equiv b_i^(\( ell \))$ 或第 $ell$ 层权重 $theta_mu^(\( ell \)) equiv W_(i j)^(\( ell \))$，而第 $ell$ 层模型参数指标 $mu \, nu$ #emph[仅]遍历第 $ell$ 层偏置向量 $b_i^(\( ell \))$ #emph[和]权重矩阵 $W_(i j)^(\( ell \))$ 的所有分量。此外，为强调学习率张量 $lambda_(mu nu)^(\( ell \))$ 只连接给定层 $ell$ 内的参数，我们为清晰起见给它装饰了层指标。目前我们让 $lambda_(mu nu)^(\( ell \))$ 在一层内任意作用，不过最终我们关心它是对角的情形，每层有两个训练超参数 $lambda_b^(\( ell \))$ 和 $lambda_W^(\( ell \))$，如常。

进一步提醒，不带显式步长自变量的量取在初始化时求值——虽然有时我们也会显式写出 $t = 0$ 以额外强调——我们的样本指标记号是：训练集 $tilde(alpha) in cal(A)$ 中输入用#emph[顶部带波浪的 alpha]，测试集 $dot(beta) in cal(B)$ 中输入用#emph[顶部带点的 beta]，可能在任一集合中的输入用#emph[无装饰的 delta] $delta in cal(D) = cal(A) union cal(B)$。

现在，为超越无限宽极限，我们需要把第 $ell$ 层预激活的变化按参数更新展开到#emph[二阶]：

$ macron(d) z_(i \; delta)^(\( ell \)) equiv & z_(i \; delta)^(\( ell \)) \( t = 1 \) - z_(i \; delta)^(\( ell \)) \( t = 0 \) thin\
= & sum_(ell_1 = 1)^ell sum_mu frac(d z_(i \; delta)^(\( ell \)), d theta_mu^(\( ell_1 \))) macron(d) theta_mu^(\( ell_1 \)) + 1 / 2 sum_(ell_1 \, ell_2 = 1)^ell sum_(mu_1 \, mu_2) frac(d^2 #h(-0.17em) z_(i \; delta)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \))) macron(d) theta_(mu_1)^(\( ell_1 \)) macron(d) theta_(mu_2)^(\( ell_2 \)) + dots.h thin . $<eq:preactivation-change-second-order-in-model-parameter>

注意第 $ell$ 层预激活 $z_(i \; delta)^(\( ell \))$ 不能依赖比第 $ell$ 层更深的层 $ell'$ 中的模型参数 $theta_mu^(\( ell' \))$。因此当 $ell' > ell$ 时，我们有 $d z_(i \; delta)^(\( ell \)) \/ d theta_mu^(\( ell' \)) = 0$，所以上面表达式中层求和截断在 $ell$。

接下来，我们要稍微改写出现在预激活展开 @eq:preactivation-change-second-order-in-model-parameter 中的参数 $theta_mu^(\( ell_a \))$ 的参数更新方程 @eq:gd-update-theta-for-one-last-time，即对层 $ell_a lt.eq ell$ 中有贡献的参数。为此，我们用链式法则把输出层预激活 $z_(k \; tilde(alpha))^(\( L \))$ 关于第 $ell_a$ 层模型参数的导数分解为

$ frac(d z_(k \; tilde(alpha))^(\( L \)), d theta_nu^(\( ell_a \))) = sum_j frac(d z_(k \; tilde(alpha))^(\( L \)), d z_(j \; tilde(alpha))^(\( ell \))) frac(d z_(j \; tilde(alpha))^(\( ell \)), d theta_nu^(\( ell_a \))) thin \, $<eq:chain-rule-rules>

对中间层 $ell$ 满足 $ell_a lt.eq ell$。用这个分解，我们可以把参数更新 @eq:gd-update-theta-for-one-last-time 改写为

$ macron(d) theta_mu^(\( ell_a \)) = - eta sum_nu lambda_(mu nu)^(\( ell_a \)) (sum_(j \, k \, tilde(alpha)) frac(partial cal(L)_(cal(A)), partial z_(k \; tilde(alpha))^(\( L \))) frac(d z_(k \; tilde(alpha))^(\( L \)), d z_(j \; tilde(alpha))^(\( ell \))) frac(d z_(j \; tilde(alpha))^(\( ell \)), d theta_nu^(\( ell_a \)))) = - eta sum_(nu \, j \, tilde(alpha)) lambda_(mu nu)^(\( ell_a \)) thin epsilon.alt_(j \; tilde(alpha))^(\( ell \)) frac(d z_(j \; tilde(alpha))^(\( ell \)), d theta_nu^(\( ell_a \))) thin \, $<eq:parameter-update-rewritten-error-factor>

其中最后等式我们引入了#emph[第 $ell$ 层误差因子]

$ epsilon.alt_(j \; tilde(alpha))^(\( ell \)) equiv sum_(k = 1)^(n_L) frac(partial cal(L)_(cal(A)), partial z_(k \; tilde(alpha))^(\( L \))) frac(d z_(k \; tilde(alpha))^(\( L \)), d z_(j \; tilde(alpha))^(\( ell \))) = frac(d cal(L)_(cal(A)), d z_(j \; tilde(alpha))^(\( ell \))) thin . $<eq:ellth-error-chain>

把参数更新的这个形式 @eq:parameter-update-rewritten-error-factor 代入第 $ell$ 层预激活更新 @eq:preactivation-change-second-order-in-model-parameter，我们的二阶展开变为

$ macron(d) z_(i \; delta)^(\( ell \)) = & - eta sum_(j \, tilde(alpha)) (sum_(ell_1 = 1)^ell sum_(mu \, nu) lambda_(mu nu)^(\( ell_1 \)) frac(d z_(i \; delta)^(\( ell \)), d theta_mu^(\( ell_1 \))) frac(d z_(j \; tilde(alpha))^(\( ell \)), d theta_nu^(\( ell_1 \)))) epsilon.alt_(j \; tilde(alpha))^(\( ell \)) thin\
 & + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) (sum_(ell_1 \, ell_2 = 1)^ell thin thin sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2) lambda_(mu_1 nu_1)^(\( ell_1 \)) lambda_(mu_2 nu_2)^(\( ell_2 \)) frac(d^2 #h(-0.17em) z_(i \; delta)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \))) frac(d z_(j_1 \; tilde(alpha)_1)^(\( ell \)), d theta_(nu_1)^(\( ell_1 \))) frac(d z_(j_2 \; tilde(alpha)_2)^(\( ell \)), d theta_(nu_2)^(\( ell_2 \)))) epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( ell \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( ell \)) thin\
 & + dots.h thin \, $<eq:preactivation-change-second-order-in-model-parameter-II>

它关于这类误差因子是#emph[二次的]。这里，逐层处理参数以及每个学习率张量 $lambda_(mu nu)^(\( ell_a \))$ 限制在单层 $ell_a$ 至关重要；否则我们的分解 @eq:parameter-update-rewritten-error-factor 和更新方程 @eq:preactivation-change-second-order-in-model-parameter-II 会复杂得多。

自然地，更新方程 @eq:preactivation-change-second-order-in-model-parameter-II 第一个括号中的对象是随机#emph[第 $ell$ 层 NTK] @eq:midNTH-definition

$ hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) equiv sum_(ell_1 = 1)^ell sum_(mu \, nu) lambda_(mu nu)^(\( ell_1 \)) frac(d z_(i_1 \; delta_1)^(\( ell \)), d theta_mu^(\( ell_1 \))) frac(d z_(i_2 \; delta_2)^(\( ell \)), d theta_nu^(\( ell_1 \))) thin \, $<eq:ell-layer-ntk-def-with-layer-indices>

到现在你已很熟悉，只是在这个定义版本中我们显式表示对层的求和，而对参数指标 $mu \, nu$ 的求和逐层进行。

相反，第二个括号中的对象是新的。#footnote[这个对象最早未命名地出现在 \[66\] 和 \[67\] 中，时间大致相同。这里我们将计算其递归，确定其随深度的标度，并通过强调它与表征学习的联系来强调其物理重要性。] 我们称这个对象为随机#strong[第 $ell$ 层神经正切核微分]（dNTK），记作

$ accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \)) equiv sum_(ell_1 \, ell_2 = 1)^ell thin thin sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2) lambda_(mu_1 nu_1)^(\( ell_1 \)) lambda_(mu_2 nu_2)^(\( ell_2 \)) frac(d^2 #h(-0.17em) z_(i_0 \; delta_0)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \))) frac(d z_(i_1 \; delta_1)^(\( ell \)), d theta_(nu_1)^(\( ell_1 \))) frac(d z_(i_2 \; delta_2)^(\( ell \)), d theta_(nu_2)^(\( ell_2 \))) thin . $<eq:dNTK-definition>

这里，NTK 和 dNTK 上的帽子提醒我们这些对象是随机的，依赖初始化时模型参数的特定实现。此外，由定义注意 dNTK 在其第二和第三对配对指标 $\( i_1 \, delta_1 \) arrow.l.r \( i_2 \, delta_2 \)$ 上对称，而第一神经-样本指标 $\( i_0 \, delta_0 \)$ 与另两个区分。

使用两个定义 @eq:ell-layer-ntk-def-with-layer-indices 和 @eq:dNTK-definition，我们的二阶展开 @eq:preactivation-change-second-order-in-model-parameter-II 可以更紧凑地写为

$ macron(d) z_(i \; delta)^(\( ell \)) = - eta sum_(j \, tilde(alpha)) hat(H)_(i j \; delta tilde(alpha))^(\( ell \)) epsilon.alt_(j \; tilde(alpha))^(\( ell \)) + eta^2 / 2 sum_(j_1 \, j_2 \, tilde(alpha)_1 \, tilde(alpha)_2) accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2)^(\( ell \)) epsilon.alt_(j_1 \; tilde(alpha)_1)^(\( ell \)) epsilon.alt_(j_2 \; tilde(alpha)_2)^(\( ell \)) + dots.h thin . $<eq:preactivation-updated-finite-width>

换句话说，我们又得到一个按误差因子的幂级数。为了最终理解预激活在 $1 \/ n$ 领头阶下梯度下降如何演化，我们实际上需要把这个展开扩展到 $eta^3$ 阶，这又需要我们引入若干额外张量。与其现在操心，我们把它推迟到 @ch:eot。不管那些额外高阶项，由 @eq:preactivation-updated-finite-width 我们已经看到，需要知道预激活（编码误差因子 $epsilon.alt_(j \; tilde(alpha))^(\( ell \))$）、NTK $hat(H)_(i j \; delta tilde(alpha))^(\( ell \))$ 和 dNTK $accent(upright("d") H, ̂)_(i j_1 j_2 \; delta tilde(alpha)_1 tilde(alpha)_2)^(\( ell \))$ 的联合统计。

最后，解释我们为 dNTK 选择名称和符号的理由：考虑一步梯度下降后第 $ell$ 层 NTK 的领头阶更新：

$ macron(d) H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) equiv & H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) \( t = 1 \) - H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) \( t = 0 \) thin\
= & sum_(ell_1 = 1)^ell sum_(mu_1) frac(d H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \))) macron(d) theta_(mu_1)^(\( ell_1 \)) + dots.h thin\
= & - eta sum_(ell_1 = 1)^ell sum_(mu_1) [frac(d, d theta_(mu_1)^(\( ell_1 \))) (sum_(ell_2 = 1)^ell sum_(mu_2 \, nu_2) lambda_(mu_2 nu_2)^(\( ell_2 \)) frac(d z_(i_1 \; delta_1)^(\( ell \)), d theta_(mu_2)^(\( ell_2 \))) frac(d z_(i_2 \; delta_2)^(\( ell \)), d theta_(nu_2)^(\( ell_2 \))))] [sum_(nu_1) lambda_(mu_1 nu_1)^(\( ell_1 \)) sum_(j \, tilde(alpha)) frac(d z_(j \; tilde(alpha))^(\( ell \)), d theta_(nu_1)^(\( ell_1 \))) epsilon.alt_(j \; tilde(alpha))^(\( ell \))] + dots.h thin\
= & - eta sum_(j \, tilde(alpha)) [sum_(ell_1 \, ell_2 = 1)^ell thin thin sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2) lambda_(mu_1 nu_1)^(\( ell_1 \)) lambda_(mu_2 nu_2)^(\( ell_2 \)) frac(d^2 #h(-0.17em) z_(i_1 \; delta_1)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \))) frac(d z_(i_2 \; delta_2)^(\( ell \)), d theta_(nu_2)^(\( ell_2 \))) frac(d z_(j \; tilde(alpha))^(\( ell \)), d theta_(nu_1)^(\( ell_1 \)))] epsilon.alt_(j \; tilde(alpha))^(\( ell \)) thin\
 & - eta sum_(j \, tilde(alpha)) [sum_(ell_1 \, ell_2 = 1)^ell thin thin sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2) lambda_(mu_1 nu_1)^(\( ell_1 \)) lambda_(mu_2 nu_2)^(\( ell_2 \)) frac(d z_(i_1 \; delta_1)^(\( ell \)), d theta_(mu_2)^(\( ell_2 \))) frac(d^2 #h(-0.17em) z_(i_2 \; delta_2)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(nu_2)^(\( ell_2 \))) frac(d z_(j \; tilde(alpha))^(\( ell \)), d theta_(nu_1)^(\( ell_1 \)))] epsilon.alt_(j \; tilde(alpha))^(\( ell \)) + dots.h thin\
= & - eta sum_(j \, tilde(alpha)) (accent(upright("d") H, ̂)_(i_1 i_2 j \; delta_1 delta_2 tilde(alpha))^(\( ell \)) + accent(upright("d") H, ̂)_(i_2 i_1 j \; delta_2 delta_1 tilde(alpha))^(\( ell \))) epsilon.alt_(j \; tilde(alpha))^(\( ell \)) + dots.h thin . $<eq:dNTK-naming>

这里第三行我们插入 NTK 定义 @eq:ell-layer-ntk-def-with-layer-indices 和 $ell_1 lt.eq ell$ 的参数更新 @eq:parameter-update-rewritten-error-factor，最后一行用了 dNTK 定义 @eq:dNTK-definition。于是我们看到，dNTK 乘以全局学习率并与第 $ell$ 层误差因子收缩，给出一步梯度下降后第 $ell$ 层 NTK 的更新。#footnote[请不要把表示 NTK 首次更新的斜体、带横线、无帽记号 $macron(d) H_(i_1 i_2 \; delta_1 delta_2)^(\( ell \))$ 与表示 dNTK 的非斜体、无横线、带帽记号 $accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \))$ 混淆。本章我们聚焦 dNTK 的统计，下一章评价 NTK 动力学时不使用这个记号。]

既然我们知道无限宽 NTK 是#emph[冻结的] $hat(H)^(\( ell \)) arrow.r upright(Theta)^(\( ell \))$，NTK 更新与 dNTK 之间的关系意味着 dNTK 必须是有限宽效应，在严格无限宽极限 $accent(upright("d") H, ̂)^(\( ell \)) arrow.r 0$ 下消失。类似地，在无限宽下我们把预激活更新 @eq:preactivation-updated-finite-width 截断为关于全局学习率 $eta$ 线性，参见 @eq:GD-preactivation-at-infty。下一节我们将递归计算 dNTK 并显式证明 $accent(upright("d") H, ̂)^(\( ell \)) = O #h(-0.17em) (1 \/ n)$，从而验证这一切。

== dNTK 的 RG 流
<sec:dNTK-RG>
正如标题所示，本节结构平行于 @ch:ngp——我们在那里算出预激活分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的逐层表征群（RG）流——以及 @ch:NTKa——我们在那里算出 NTK-预激活联合分布 $p #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的逐层 RG 流。具体地，我们现在将算出预激活、NTK 和 dNTK 的有效第 $ell$ 层联合分布：

$ p #scale(x: 180%, y: 180%)[\(] z^(\( ell \)) \, thin hat(H)^(\( ell \)) \, thin accent(upright("d") H, ̂)^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D) #scale(x: 180%, y: 180%)[\)] thin . $

这个分析重要有两个原因：#emph[（i）] 首先，理解这个第 $ell$ 层联合分布在 $1 \/ n$ 阶的统计，是理解用基于梯度学习训练的深度神经网络领头非平凡有限宽修正的必要前提；#emph[（ii）] 其次，在 @sec:nonlinear-model 中我们将看到非零 dNTK 是网络展现表征学习的充分条件，因此通过展示 dNTK 是 $1 \/ n$ 阶，我们将牢固确立领头阶有限宽有效理论能描述深度学习这一本质性质。

第零，我们建立 dNTK 的随机迭代方程（@subsec:dNTK-recursions）。然后开始统计分析：第一，我们看到 dNTK 在第一层恒为零（@subsec:first-layer-zero-dNTK）。第二，我们看到第二层中 dNTK 与预激活之间存在非平凡互关联（@subsec:second-layer-nonzero-dNTK）。第三也是最后，我们推出控制这种 dNTK-预激活互关联在更深层累积的一般递归（@subsec:deeper-layer-growing-dNTK）。

=== dNTK 的前向方程
<subsec:dNTK-recursions>
正如在 @sec:NTH-recursions 中算出 NTK 统计递归前需要推导随机前向迭代方程 @eq:NTH-recursion-without-expectation，这里我们为 dNTK 推导这样的方程。

让我们先写出第 $\( ell + 1 \)$ 层 dNTK 定义 @eq:dNTK-definition：

$ accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell + 1 \)) equiv sum_(ell_1 \, ell_2 = 1)^(ell + 1) [sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2) lambda_(mu_1 nu_1)^(\( ell_1 \)) lambda_(mu_2 nu_2)^(\( ell_2 \)) frac(d^2 #h(-0.17em) z_(i_0 \; delta_0)^(\( ell + 1 \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \))) frac(d z_(i_1 \; delta_1)^(\( ell + 1 \)), d theta_(nu_1)^(\( ell_1 \))) frac(d z_(i_2 \; delta_2)^(\( ell + 1 \)), d theta_(nu_2)^(\( ell_2 \)))] thin . $<eq:dNTK-definition-again>

为确定其前向方程，我们需要显式计算关于第 $\( ell + 1 \)$ 层参数的导数，并用链式法则把所有第 $\( ell + 1 \)$ 层量用第 $ell$ 层量改写。根据 $ell_1$ 与 $ell_2$ 的值，对层双重求和有三种情形需要考虑。

第一，当两层都为最大 $ell_1 = ell_2 = ell + 1$ 时没有贡献。最后再回忆一次预激活前向方程：

$ z_(i \; delta)^(\( ell + 1 \)) = b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) sigma_(j \; delta)^(\( ell \)) thin \, $<eq:mlp-foward-pass-reprint-lol>

我们看到第 $\( ell + 1 \)$ 层预激活总是关于第 $\( ell + 1 \)$ 层模型参数 $theta_mu^(\( ell + 1 \))$ 线性的。因此这种情形下 dNTK 定义 @eq:dNTK-definition-again 中的二阶导数为零。

第二，当 $ell_1 = ell + 1$ 且 $ell_2 < ell + 1$ 时，有来自第 $\( ell + 1 \)$ 层权重的贡献，而没有来自第 $\( ell + 1 \)$ 层偏置的贡献。考虑偏置 $theta_(mu_1)^(\( ell_1 \)) = b_j^(\( ell + 1 \))$，第 $\( ell + 1 \)$ 层导数给出克罗内克 δ

$ frac(d z_(i \; delta)^(\( ell + 1 \)), d b_j^(\( ell + 1 \))) = delta_(i j) thin \, $

因此二阶导数再次为零：

$ frac(d^2 z_(i \; delta)^(\( ell + 1 \)), d b_j^(\( ell + 1 \)) d theta_(mu_2)^(\( ell_2 \))) = 0 thin . $

转而考虑权重矩阵 $theta_(mu_1)^(\( ell_1 \)) = W_(j k)^(\( ell + 1 \))$，第 $\( ell + 1 \)$ 层导数不是常数：

$ frac(d z_(i \; delta)^(\( ell + 1 \)), d W_(j k)^(\( ell + 1 \))) = & delta_(i j) sigma_(k \; delta)^(\( ell \)) thin . $<eq:first-derivative-mundane-other>

于是二阶导数求值为非平凡的东西：

$ frac(d^2 z_(i \; delta)^(\( ell + 1 \)), d W_(j k)^(\( ell + 1 \)) d theta_(mu_2)^(\( ell_2 \))) = & delta_(i j) sigma_(k \; delta)^(' thin \( ell \)) frac(d z_(k \; delta)^(\( ell \)), d theta_(mu_2)^(\( ell_2 \))) thin \, $<eq:second-derivative-mundane>

而剩余的导数通过链式法则给出

$ frac(d z_(i \; delta)^(\( ell + 1 \)), d theta_(nu_2)^(\( ell_2 \))) = sum_k W_(i k)^(\( ell + 1 \)) sigma_(k \; delta)^(' thin \( ell \)) frac(d z_(k \; delta)^(\( ell \)), d theta_(nu_2)^(\( ell_2 \))) thin \, $<eq:first-derivative-mundane>

把这三个导数求值 @eq:first-derivative-mundane-other、@eq:second-derivative-mundane 和 @eq:first-derivative-mundane 代入 dNTK 定义 @eq:dNTK-definition-again 中 $ell_1 = ell + 1$ 与 $ell_2 < ell + 1$ 的项，我们得到

$  & sum_(ell_2 = 1)^ell sum_(j \, k) lambda_(W_(j k)^(\( ell + 1 \)) W_(j k)^(\( ell + 1 \))) sum_(mu_2 \, nu_2) lambda_(mu_2 nu_2)^(\( ell_2 \)) frac(d^2 z_(i_0 \; delta_0)^(\( ell + 1 \)), d W_(j k)^(\( ell + 1 \)) d theta_(mu_2)^(\( ell_2 \))) frac(d z_(i_1 \; delta_1)^(\( ell + 1 \)), d W_(j k)^(\( ell + 1 \))) frac(d z_(i_2 \; delta_2)^(\( ell + 1 \)), d theta_(nu_2)^(\( ell_2 \))) thin\
= & lambda_W^(\( ell + 1 \)) / n_ell sum_(ell_2 = 1)^ell sum_(j \, k) sum_(mu_2 \, nu_2) lambda_(mu_2 nu_2)^(\( ell_2 \)) (delta_(i_0 j) thin sigma_(k \; delta_0)^(' thin \( ell \)) frac(d z_(k \; delta_0)^(\( ell \)), d theta_(mu_2)^(\( ell_2 \)))) (delta_(i_1 j) thin sigma_(k \; delta_1)^(\( ell \))) (sum_(k_2) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) frac(d z_(k_2 \; delta_2)^(\( ell \)), d theta_(nu_2)^(\( ell_2 \)))) thin\
= & lambda_W^(\( ell + 1 \)) / n_ell delta_(i_0 i_1) sum_(k_0 \, k_2) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_0 \; delta_1)^(\( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \)) thin . $<eq:dNTK-mid-one-final-layer-term>

为得到这个结果，第二行我们实施了权重单层内学习率选择 @eq:diag_LR，

$ lambda_(W_(j_1 k_1)^(\( ell + 1 \)) W_(j_2 k_2)^(\( ell + 1 \))) = delta_(j_1 j_2) delta_(k_1 k_2) lambda_W^(\( ell + 1 \)) / n_ell thin \, $

重要的是按 $n_ell$ 重新缩放，第三行我们用了随机 NTK 定义 @eq:ell-layer-ntk-def-with-layer-indices 并重新标记哑指标。由对称性，当 $ell_2 = ell + 1$ 且 $ell_1 < ell + 1$ 时必有类似贡献。该项由 @eq:dNTK-mid-one-final-layer-term 交换神经-样本指标对 $\( i_1 \, delta_1 \) arrow.l.r \( i_2 \, delta_2 \)$ 得到。

第三也是最后，当 $ell_1 < ell + 1$ 与 $ell_2 < ell + 1$ 时，偏置和权重都对二阶导数贡献。当 $theta_mu^(\( ell_1 \))$ 与 $theta_nu^(\( ell_2 \))$ 不是来自第 $\( ell + 1 \)$ 层时，我们在 @eq:first-derivative-mundane 中计算了它们的一阶导数，而它们的二阶导数由

$ frac(d^2 z_(i \; delta)^(\( ell + 1 \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \))) = sum_k W_(i k)^(\( ell + 1 \)) sigma_(k \; delta)^('' thin \( ell \)) frac(d z_(k \; delta)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \))) frac(d z_(k \; delta)^(\( ell \)), d theta_(mu_2)^(\( ell_2 \))) + sum_k W_(i k)^(\( ell + 1 \)) sigma_(k \; delta)^(' thin \( ell \)) frac(d^2 z_(k \; delta)^(\( ell \)), d theta_(mu_1)^(\( ell_1 \)) d theta_(mu_2)^(\( ell_2 \))) thin . $<eq:second-derivative-all-previous>

给出。把这些二阶导数项乘以学习率张量 $lambda_(mu_1 nu_1)^(\( ell_1 \)) thin lambda_(mu_2 nu_2)^(\( ell_2 \))$ 和适当的一阶导数 @eq:first-derivative-mundane，并实施 dNTK 定义 @eq:dNTK-definition-again 中对 $ell_1$、$ell_2$、$mu_1$、$nu_1$、$mu_2$、$nu_2$ 的所有求和，@eq:second-derivative-all-previous 的第一项给出贡献

$ sum_(k_0 \, k_1 \, k_2) W_(i_0 k_0)^(\( ell + 1 \)) W_(i_1 k_1)^(\( ell + 1 \)) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^('' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_1 \; delta_0 delta_1)^(\( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \)) thin \, $<eq:dNTK-mid-no-final-layer-term-1>

其中我们两次用了 NTK 定义 @eq:ell-layer-ntk-def-with-layer-indices；而 @eq:second-derivative-all-previous 的第二项给出贡献

$ sum_(k_0 \, k_1 \, k_2) W_(i_0 k_0)^(\( ell + 1 \)) W_(i_1 k_1)^(\( ell + 1 \)) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) accent(upright("d") H, ̂)_(k_0 k_1 k_2 \; delta_0 delta_1 delta_2)^(\( ell \)) thin \, $<eq:dNTK-mid-no-final-layer-term-2>

其中我们用了一次 dNTK 定义 @eq:dNTK-definition。

合并三类贡献 @eq:dNTK-mid-one-final-layer-term、@eq:dNTK-mid-no-final-layer-term-1 和 @eq:dNTK-mid-no-final-layer-term-2，我们得到一个相当复杂的随机迭代方程：

$ accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell + 1 \)) = & sum_(k_0 \, k_1 \, k_2) W_(i_0 k_0)^(\( ell + 1 \)) W_(i_1 k_1)^(\( ell + 1 \)) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) accent(upright("d") H, ̂)_(k_0 k_1 k_2 \; delta_0 delta_1 delta_2)^(\( ell \)) thin\
 & + sum_(k_0 \, k_1 \, k_2) W_(i_0 k_0)^(\( ell + 1 \)) W_(i_1 k_1)^(\( ell + 1 \)) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^('' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_1 \; delta_0 delta_1)^(\( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \)) thin\
 & + lambda_W^(\( ell + 1 \)) / n_ell delta_(i_0 i_1) sum_(k_0 \, k_2) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_0 \; delta_1)^(\( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \)) thin\
 & + lambda_W^(\( ell + 1 \)) / n_ell delta_(i_0 i_2) sum_(k_0 \, k_1) W_(i_1 k_1)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_0 \; delta_2)^(\( ell \)) hat(H)_(k_0 k_1 \; delta_0 delta_1)^(\( ell \)) thin . $<eq:forward-eq-for-dNTK>

这就是#strong[dNTK 的前向方程]；接下来我们将算出确定其统计的递归。

=== 第一层：dNTK 为零
<subsec:first-layer-zero-dNTK>
回忆 @sec:first-layer-gaussian 和 @sec:first-layer-deterministic-NTK：初始化时第一层预激活

$ z_(i \; delta)^(\( 1 \)) equiv b_i^(\( 1 \)) + sum_(k = 1)^(n_0) W_(i k)^(\( 1 \)) x_(k \; delta) thin \, $<eq:first-layer-preactivation-def-reprint-for-one-last-time>

按照零均值高斯分布 @eq:first-layer-distribution-HS-derivation 分布，而 NTK $hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( 1 \)) = delta_(i_1 i_2) H_(delta_1 delta_2)^(\( 1 \))$ 是确定的 @eq:NTHinitial。

正如刚才讨论的，由于预激活关于模型参数线性，它们的二阶导数必为零。因此 dNTK 在第一层平凡地为零：

$ accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( 1 \)) equiv sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2) lambda_(mu_1 nu_1)^(\( 1 \)) lambda_(mu_2 nu_2)^(\( 1 \)) frac(d^2 #h(-0.17em) z_(i_0 \; delta_0)^(\( 1 \)), d theta_(mu_1)^(\( 1 \)) d theta_(mu_2)^(\( 1 \))) frac(d z_(i_1 \; delta_1)^(\( 1 \)), d theta_(nu_1)^(\( 1 \))) frac(d z_(i_2 \; delta_2)^(\( 1 \)), d theta_(nu_2)^(\( 1 \))) = 0 thin . $<eq:dNTK-initial>

这给出我们递归的初始条件。

注意这个结果本应被预期，因为第一层 NTK @eq:NTHinitial 独立于模型参数，因此在任何训练下都不改变。正如我们先前对第一层预激活和第一层 NTK——分别是零均值高斯的和固定的——所见，dNTK 的这个第一层结果将代表其在所有层的无限宽极限。

=== 第二层：非零 dNTK
<subsec:second-layer-nonzero-dNTK>
现在分析第二层中的 dNTK @eq:forward-eq-for-dNTK。再次记住第一层 NTK @eq:NTHinitial 是确定的且在其神经元指标上对角，即 $hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( 1 \)) = delta_(i_1 i_2) H_(delta_1 delta_2)^(\( 1 \))$；并第一次记住 dNTK 在第一层为零 $accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( 1 \)) = 0$（由 @eq:dNTK-initial），前向方程 @eq:forward-eq-for-dNTK 在第二层简化为

$ accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( 2 \)) = & H_(delta_0 delta_1)^(\( 1 \)) H_(delta_0 delta_2)^(\( 1 \)) sum_(k = 1)^(n_1) W_(i_0 k)^(\( 2 \)) W_(i_1 k)^(\( 2 \)) W_(i_2 k)^(\( 2 \)) sigma_(k \; delta_0)^('' thin \( 1 \)) sigma_(k \; delta_1)^(' thin \( 1 \)) sigma_(k \; delta_2)^(' thin \( 1 \)) thin\
 & + delta_(i_0 i_1) lambda_W^(\( 2 \)) / n_1 H_(delta_0 delta_2)^(\( 1 \)) sum_(k = 1)^(n_1) W_(i_2 k)^(\( 2 \)) sigma_(k \; delta_0)^(' thin \( 1 \)) sigma_(k \; delta_1)^(\( 1 \)) sigma_(k \; delta_2)^(' thin \( 1 \)) thin\
 & + delta_(i_0 i_2) lambda_W^(\( 2 \)) / n_1 H_(delta_0 delta_1)^(\( 1 \)) sum_(k = 1)^(n_1) W_(i_1 k)^(\( 2 \)) sigma_(k \; delta_0)^(' thin \( 1 \)) sigma_(k \; delta_1)^(' thin \( 1 \)) sigma_(k \; delta_2)^(\( 1 \)) thin . $<eq:forward-eq-for-dNTK-second-layer>

有趣的是，由于每一项都有奇数个权重，dNTK 的均值将为零，我们必须考察互关联来寻找非零的领头 dNTK 统计。

最简单的互关联是与单个预激活的互关联。考虑第二层 dNTK @eq:forward-eq-for-dNTK-second-layer 与第二层预激活

$ z_(i \; delta)^(\( 2 \)) = b_i^(\( 2 \)) + sum_(k = 1)^(n_1) W_(i k)^(\( 2 \)) sigma_(k \; delta)^(\( 1 \)) thin \, $<eq:second-layer-preactivations-reprint-for-one-last-time>

的乘积并取期望，我们得到

$  & bb(E) [accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( 2 \)) z_(i_3 \; delta_3)^(\( 2 \))]\
= & H_(delta_0 delta_1)^(\( 1 \)) H_(delta_0 delta_2)^(\( 1 \)) (C_W^(\( 2 \)) / n_1)^2 (delta_(i_0 i_3) delta_(i_1 i_2) + delta_(i_0 i_1) delta_(i_2 i_3) + delta_(i_0 i_2) delta_(i_1 i_3)) sum_(k = 1)^(n_1) bb(E) [sigma_(k \; delta_0)^('' thin \( 1 \)) sigma_(k \; delta_1)^(' thin \( 1 \)) sigma_(k \; delta_2)^(' thin \( 1 \)) sigma_(k \; delta_3)^(\( 1 \))] thin\
 & + lambda_W^(\( 2 \)) / n_1 H_(delta_0 delta_2)^(\( 1 \)) delta_(i_0 i_1) delta_(i_2 i_3) C_W^(\( 2 \)) / n_1 sum_(k = 1)^(n_1) bb(E) [sigma_(k \; delta_0)^(' thin \( 1 \)) sigma_(k \; delta_1)^(\( 1 \)) sigma_(k \; delta_2)^(' thin \( 1 \)) sigma_(k \; delta_3)^(\( 1 \))] thin\
 & + lambda_W^(\( 2 \)) / n_1 H_(delta_0 delta_1)^(\( 1 \)) delta_(i_0 i_2) delta_(i_1 i_3) C_W^(\( 2 \)) / n_1 sum_(k = 1)^(n_1) bb(E) [sigma_(k \; delta_0)^(' thin \( 1 \)) sigma_(k \; delta_1)^(' thin \( 1 \)) sigma_(k \; delta_2)^(\( 1 \)) sigma_(k \; delta_3)^(\( 1 \))] thin\
= & 1 / n_1 (delta_(i_0 i_3) delta_(i_1 i_2) + delta_(i_0 i_1) delta_(i_2 i_3) + delta_(i_0 i_2) delta_(i_1 i_3)) C_W^(\( 2 \)) H_(delta_0 delta_1)^(\( 1 \)) C_W^(\( 2 \)) H_(delta_0 delta_2)^(\( 1 \)) ⟨sigma''_(delta_0) sigma'_(delta_1) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( 1 \))) thin\
 & + 1 / n_1 delta_(i_0 i_1) delta_(i_2 i_3) lambda_W^(\( 2 \)) C_W^(\( 2 \)) H_(delta_0 delta_2)^(\( 1 \)) ⟨sigma'_(delta_0) sigma_(delta_1) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( 1 \))) thin\
 & + 1 / n_1 delta_(i_0 i_2) delta_(i_1 i_3) lambda_W^(\( 2 \)) C_W^(\( 2 \)) H_(delta_0 delta_1)^(\( 1 \)) ⟨sigma'_(delta_0) sigma'_(delta_1) sigma_(delta_2) sigma_(delta_3)⟩_(G^(\( 1 \))) thin $<eq:second-layer-dNTK-mid>

为得到最终结果，第一等式我们从 @eq:second-layer-preactivations-reprint-for-one-last-time 中丢掉偏置项，因为它在期望下消失，并用 $bb(E) [W_(i_1 j_1)^(\( 2 \)) W_(i_2 j_2)^(\( 2 \))] = delta_(i_1 i_2) delta_(j_1 j_2) C_W^(\( 2 \)) \/ n_1$（@eq:weight-variance-def-naive）对权重作了各种威克收缩。第二等式我们记住第一层预激活分布是零均值高斯，其两点关联函数在神经元指标上对角，$bb(E) [z_(i_1 \; delta_1)^(\( 1 \)) z_(i_2 \; delta_2)^(\( 1 \))] = delta_(i_1 i_2) G_(delta_1 delta_2)^(\( 1 \))$（@eq:first-layer-distribution-HS-derivation），并利用这一点把全期望换成高斯期望然后完成求和。

正如我们先前对 NTK 方差 @eq:NTH-variance-decomposition-second 和 NTK-预激活互关联 @eq:F-and-D-decomposition 所做，把这个 dNTK-预激活互关联 @eq:second-layer-dNTK-mid 分解为两个只含样本指标的张量会很方便：

$ bb(E) [accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( 2 \)) z_(i_3 \; delta_3)^(\( 2 \))] equiv & 1 / n_1 [delta_(i_0 i_3) delta_(i_1 i_2) P_(delta_0 delta_1 delta_2 delta_3)^(\( 2 \)) + delta_(i_0 i_1) delta_(i_2 i_3) Q_(delta_0 delta_1 delta_2 delta_3)^(\( 2 \)) + delta_(i_0 i_2) delta_(i_1 i_3) Q_(delta_0 delta_2 delta_1 delta_3)^(\( 2 \))] thin . $<eq:dntk-second-layer-decomposition>

与第二层互关联的显式公式 @eq:second-layer-dNTK-mid 比较，我们看到这些张量有如下定义

$ P_(delta_0 delta_1 delta_2 delta_3)^(\( 2 \)) equiv (C_W^(\( 2 \)))^2 H_(delta_0 delta_1)^(\( 1 \)) H_(delta_0 delta_2)^(\( 1 \)) ⟨sigma''_(delta_0) sigma'_(delta_1) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( 1 \))) thin \, $<eq:dNTKP-second-layer>

$ Q_(delta_0 delta_1 delta_2 delta_3)^(\( 2 \)) equiv (C_W^(\( 2 \)))^2 H_(delta_0 delta_1)^(\( 1 \)) H_(delta_0 delta_2)^(\( 1 \)) ⟨sigma''_(delta_0) sigma'_(delta_1) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( 1 \))) + lambda_W^(\( 2 \)) C_W^(\( 2 \)) H_(delta_0 delta_2)^(\( 1 \)) ⟨sigma'_(delta_0) sigma_(delta_1) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( 1 \))) thin \, $<eq:dNTKQ-second-layer>

并且它们显明是一阶的。#footnote[互关联张量 $P_(delta_0 delta_1 delta_2 delta_3)^(\( 2 \))$（@eq:dNTKP-second-layer）——更一般地，更深层的 $P_(delta_0 delta_1 delta_2 delta_3)^(\( ell \))$——只在其中间样本指标 $delta_1 arrow.l.r delta_2$ 的交换下对称。同时，由 @eq:dNTKQ-second-layer 显明可见另一互关联张量 $Q_(delta_0 delta_1 delta_2 delta_3)^(\( 2 \))$ 完全没有对称性。] 总体而言，dNTK-预激活互关联 @eq:dntk-second-layer-decomposition 是 $1 \/ n_1$ 阶，在严格无限宽极限 $n_1 arrow.r oo$ 下消失。

这些张量 @eq:dNTKP-second-layer 和 @eq:dNTKQ-second-layer——以及它们的更深层兄弟——控制预激活与 dNTK 之间所有领头有限宽关联，实际上封装了 $1 \/ n$ 阶 dNTK 的全部效应。正如接下来展示的，任何其他 dNTK-预激活互关联，例如 $bb(E) [accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \)) z_(j_3 \; delta_3)^(\( ell \)) z_(j_4 \; delta_4)^(\( ell \)) z_(j_5 \; delta_5)^(\( ell \))]$，在此阶总可以表达为 $P_()^(\( ell \))$ 与 $Q_()^(\( ell \))$ 组合的形式。

=== 更深层：增长的 dNTK
<subsec:deeper-layer-growing-dNTK>
如同 @sec:first-layer-gaussian$thin parallel thin$@sec:first-layer-deterministic-NTK$thin parallel thin$@subsec:first-layer-zero-dNTK 和 @sec:second-layer-non-gaussian$thin parallel thin$@sec:second-layer-fluctuating-NTK$thin parallel thin$@subsec:second-layer-nonzero-dNTK，本节平行于我们分析更深层 RG 流的其他各节（@sec:deeper-layer-accumulation$thin parallel thin$@sec:deeper-layer-accumulation-NTK）。

继续推进，我们先需要计算带三个权重插入的层间公式（扩展 @subsec:interlayer-interlude 中的工作），然后立即用它得到 dNTK-预激活互关联的递归。

==== 幕间 2：再论层间关联
<interlude-2-interlayer-correlations-reloaded>
由于 dNTK 前向方程 @eq:forward-eq-for-dNTK 中有含一个或三个第 $\( ell + 1 \)$ 层权重矩阵的项，我们需要带一个或三个权重插入的层间公式。

先回忆层间关联生成函数 @eq:master-weight-insertion：

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) e^(sum_(i \, j) cal(J)_(i j) W_(i j)^(\( ell + 1 \))) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) \, accent(upright("d") H, ̂)^(\( ell \)))] thin\
= & exp #h(-0.17em) (frac(C_W^(\( ell + 1 \)), 2 n_ell) sum_(i \, j) cal(J)_(i j)^2) #h(-0.17em) bb(E) [#h(-0.17em) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨cal(O) #scale(x: 180%, y: 180%)[\(] z_(i \; delta)^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) / n_ell sum_(j = 1)^(n_ell) cal(J)_(i j) sigma_(j \; delta)^(\( ell \)) #scale(x: 180%, y: 180%)[\)]⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) \, accent(upright("d") H, ̂)^(\( ell \)))] thin . $<eq:master-weight-insertion-reprint>

这个公式中，$cal(O)$ 只是第 $\( ell + 1 \)$ 层预激活的一般函数，而 $cal(Q)$ 是我们任意第 $ell$ 层对象的函数；特别地，由于该公式的原始推导不依赖 $cal(Q)$ 的具体细节，我们也把第 $ell$ 层 dNTK 纳入了其宗量。

考虑到这一点，我们在分析无限宽极限下（缺乏）表征学习时已经写下一个权重插入的层间公式 @eq:one-weight-insertion。为省得你翻回去刷新记忆，稍作记号调整后重印于此：

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i j)^(\( ell + 1 \)) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) \, accent(upright("d") H, ̂)^(\( ell \)))] thin\
= & C_W^(\( ell + 1 \)) / n_ell sum_(delta in cal(D)) bb(E) [⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i \; delta)^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) hat(G)^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sigma_(j \; delta)^(\( ell \)) thin thin cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) \, accent(upright("d") H, ̂)^(\( ell \)))] thin . $<eq:one-weight-insertion-reprint-ish>

这可以通过对生成函数 @eq:master-weight-insertion-reprint 关于源求导一次 $frac(d, d cal(J)_(i j))$ 然后把源设为零而容易地重新导出。

相反，三权重插入公式将是新的。对生成函数 @eq:master-weight-insertion-reprint 关于源求导三次 $frac(d, d cal(J)_(i_0 j_0)) frac(d, d cal(J)_(i_1 j_1)) frac(d, d cal(J)_(i_2 j_2))$ 然后把源设为零 $cal(J)_() = 0$，我们得到

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_0 j_0)^(\( ell + 1 \)) W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \)) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) \, accent(upright("d") H, ̂)^(\( ell \)))] thin\
= & (C_W^(\( ell + 1 \)) / n_ell)^2 delta_(i_0 i_1) delta_(j_0 j_1) sum_(delta in cal(D)) bb(E) [⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_2 \; delta)^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) hat(G)^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) sigma_(j_2 \; delta)^(\( ell \)) thin cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) \, accent(upright("d") H, ̂)^(\( ell \)))] thin\
 & + (C_W^(\( ell + 1 \)) / n_ell)^2 delta_(i_0 i_2) delta_(j_0 j_2) sum_(delta in cal(D)) bb(E) [⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_1 \; delta)^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) hat(G)^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) sigma_(j_1 \; delta)^(\( ell \)) thin cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) \, accent(upright("d") H, ̂)^(\( ell \)))] thin\
 & + (C_W^(\( ell + 1 \)) / n_ell)^2 delta_(i_1 i_2) delta_(j_1 j_2) sum_(delta in cal(D)) bb(E) [⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_0 \; delta)^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) hat(G)^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) sigma_(j_0 \; delta)^(\( ell \)) thin cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) \, accent(upright("d") H, ̂)^(\( ell \)))] thin\
 & + (C_W^(\( ell + 1 \)) / n_ell)^3 #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(delta_0 \, delta_1 \, delta_2 in cal(D)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) bb(E) [⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial^3 cal(O), partial z_(i_0 \; delta_0)^(\( ell + 1 \)) partial z_(i_1 \; delta_1)^(\( ell + 1 \)) partial z_(i_2 \; delta_2)^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) hat(G)^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sigma_(j_0 \; delta_0)^(\( ell \)) sigma_(j_1 \; delta_1)^(\( ell \)) sigma_(j_2 \; delta_2)^(\( ell \)) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) \, accent(upright("d") H, ̂)^(\( ell \)))] thin . $<eq:three-weight-insertions>

直观上，我们可以这样理解这个公式：前三项每一项来自与两个权重插入形成一个威克收缩，然后在剩余权重与隐藏在 $cal(O)$ 中 $z^(\( ell + 1 \))$ 里的权重之间形成另一个收缩；而最后一项来自三个权重插入各自与可观测量 $cal(O)$ 内部的其他权重形成收缩。

==== dNTK-预激活互关联
<dntk-preactivation-cross-correlations>
让我们先用上面导出的层间公式证明：dNTK 对联合分布 $p #scale(x: 180%, y: 180%)[\(] z^(\( ell \)) \, thin hat(H)^(\( ell \)) \, thin accent(upright("d") H, ̂)^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D) #scale(x: 180%, y: 180%)[\)]$ 在 $1 \/ n$ 阶统计的所有贡献，都由 dNTK 与单个预激活的互关联 $bb(E) [accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \)) thin z_(i_3 \; delta_3)^(\( ell + 1 \))]$ 捕捉。为此，我们考察非常一般形式的 dNTK-预激活互关联：

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) thin accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell + 1 \))] thin\
= & delta_(i_0 i_1) lambda_W^(\( ell + 1 \)) / n_ell sum_(k_0 \, k_2) bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_0 \; delta_1)^(\( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \))] thin\
 & + delta_(i_0 i_2) lambda_W^(\( ell + 1 \)) / n_ell sum_(k_0 \, k_1) bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_1 k_1)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_0 \; delta_2)^(\( ell \)) hat(H)_(k_0 k_1 \; delta_0 delta_1)^(\( ell \))] thin\
 & + sum_(k_0 \, k_1 \, k_2) bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_0 k_0)^(\( ell + 1 \)) W_(i_1 k_1)^(\( ell + 1 \)) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^('' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_1 \; delta_0 delta_1)^(\( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \))] thin\
 & + sum_(k_0 \, k_1 \, k_2) bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_0 k_0)^(\( ell + 1 \)) W_(i_1 k_1)^(\( ell + 1 \)) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) accent(upright("d") H, ̂)_(k_0 k_1 k_2 \; delta_0 delta_1 delta_2)^(\( ell \))] thin . $<eq:cross-dNTK-general>

这里，我们对 dNTK 前向方程 @eq:forward-eq-for-dNTK 乘以第 $\( ell + 1 \)$ 层预激活的一般可观测量 $cal(O) #h(-0.17em) (z^(\( ell + 1 \)))$ 后取期望。我们也按随后计算它们的顺序排列了四项。

首先简化前两项。对 @eq:cross-dNTK-general 第一项使用单权重插入层间公式 @eq:one-weight-insertion-reprint-ish，我们得到

$  & lambda_W^(\( ell + 1 \)) / n_ell delta_(i_0 i_1) sum_(k_0 \, k_2) bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_0 \; delta_1)^(\( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \))] thin\
= & frac(lambda_W^(\( ell + 1 \)) C_W^(\( ell + 1 \)), n_ell^2) sum_(k_0 \, k_2) sum_(delta_() in cal(D)) delta_(i_0 i_1) bb(E) [⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_2 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) hat(G)^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) sigma_(k_2 \; delta_())^(\( ell \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_0 \; delta_1)^(\( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \))] thin\
= & frac(lambda_W^(\( ell + 1 \)) C_W^(\( ell + 1 \)), n_ell^2) sum_(k \, m) sum_(delta_() in cal(D)) delta_(i_0 i_1) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_2 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) bb(E) [sigma_(k \; delta_1)^(\( ell \)) sigma_(m \; delta_())^(\( ell \)) sigma_(k \; delta_0)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) hat(H)_(k m \; delta_0 delta_2)^(\( ell \))] + O #h(-0.17em) (1 / n^2) thin\
= & 1 / n_ell lambda_W^(\( ell + 1 \)) / C_W^(\( ell + 1 \)) sum_(delta_() in cal(D)) delta_(i_0 i_1) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_2 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) F_(delta_1 delta_0 delta_3 delta_2)^(\( ell + 1 \)) + O #h(-0.17em) (1 / n^2) thin \, $<eq:dNTK-cross-correlation-contribution-1>

其中第三行我们用 Schwinger-Dyson 公式 @eq:SD-again 把度规涨落在其均值 $G^(\( ell + 1 \))$ 附近展开，注意含涨落的第二项是次领头的；最后一行我们把剩余期望识别为来自 @eq:F-recursion-almost-there 的 NTK-预激活互关联张量 $F^(\( ell + 1 \))$ 的定义（差常数）。#footnote[注意这是第 $\( ell + 1 \)$ 层量，而不是我们通常放在递归右边的第 $ell$ 层量。如果你愿意，可以用 $F$ 递归 @eq:F-recursion 把它重新表达成更复杂的第 $ell$ 层量集合。]

类似地，对 @eq:cross-dNTK-general 第二项，我们得到相同贡献，只差神经-样本指标对的交换，如 $\( i_1 \, delta_1 \) arrow.l.r \( i_2 \, delta_2 \)$。

接下来处理 @eq:cross-dNTK-general 第三项。应用三权重插入层间公式 @eq:three-weight-insertions，我们得到

$  & sum_(k_0 \, k_1 \, k_2) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_0 k_0)^(\( ell + 1 \)) W_(i_1 k_1)^(\( ell + 1 \)) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^('' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_1 \; delta_0 delta_1)^(\( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \))] thin\
= & (C_W^(\( ell + 1 \)))^2 / n_ell delta_(i_0 i_1) sum_(delta_() in cal(D)) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_2 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) {1 / n_ell sum_(k \, m) bb(E) [sigma_(m \; delta_())^(\( ell \)) sigma_(k \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) hat(H)_(k k \; delta_0 delta_1)^(\( ell \)) hat(H)_(k m \; delta_0 delta_2)^(\( ell \))]} thin\
 & + (C_W^(\( ell + 1 \)))^2 / n_ell delta_(i_0 i_2) sum_(delta_() in cal(D)) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_1 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) {1 / n_ell sum_(k \, m) bb(E) [sigma_(m \; delta_())^(\( ell \)) sigma_(k \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_1)^(' thin \( ell \)) hat(H)_(k k \; delta_0 delta_2)^(\( ell \)) hat(H)_(k m \; delta_0 delta_1)^(\( ell \))]} thin\
 & + (C_W^(\( ell + 1 \)))^2 / n_ell delta_(i_1 i_2) sum_(delta_() in cal(D)) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_0 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) {1 / n_ell sum_(k \, m) bb(E) [sigma_(m \; delta_())^(\( ell \)) sigma_(m \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) hat(H)_(m k \; delta_0 delta_1)^(\( ell \)) hat(H)_(m k \; delta_0 delta_2)^(\( ell \))]} thin\
 & + O #h(-0.17em) (1 / n^2) thin \, $<eq:dNTK-cross-correlation-contribution-2>

其中每一项我们再次用了 Schwinger-Dyson 公式 @eq:SD-again 把度规涨落在其均值 $G^(\( ell + 1 \))$ 附近展开，拾取来自平均度规的领头贡献，然后把高斯期望移到完整第 $ell$ 层期望之外。注意最后那个正比于 $partial^3 cal(O)$ 的候选末项是次领头的：

$  & (C_W^(\( ell + 1 \)))^3 sum_(delta_() \, delta_4 \, delta_5 in cal(D)) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial^3 cal(O), partial z_(i_0 \; delta_())^(\( ell + 1 \)) partial z_(i_1 \; delta_4)^(\( ell + 1 \)) partial z_(i_2 \; delta_5)^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) thin\
 & quad quad times 1 / n_ell^3 sum_(k_0 \, k_1 \, k_2) bb(E) [sigma_(k_0 \; delta_())^(\( ell \)) sigma_(k_1 \; delta_4)^(\( ell \)) sigma_(k_2 \; delta_5)^(\( ell \)) sigma_(k_0 \; delta_0)^('' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) hat(H)_(k_0 k_1 \; delta_0 delta_1)^(\( ell \)) hat(H)_(k_0 k_2 \; delta_0 delta_2)^(\( ell \))] = O #h(-0.17em) (1 / n^2) thin . $

为看出原因，把每个随机 NTK 分解为均值与涨落 @eq:NTK-fluc-decomposition（$hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) = delta_(i_1 i_2) H_(delta_1 delta_2)^(\( ell \)) + accent(Delta H, ̂)_(i_1 i_2 \; delta_1 delta_2)^(\( ell \))$）并计算所得四项。每种情形你都会发现这些项被 $O #h(-0.17em) (1 \/ n^2)$ 压低，原因是克罗内克 δ 约束了三重求和和/或来自涨落的额外 $1 \/ n$ 压低。

最后处理一般互关联 @eq:cross-dNTK-general 的第四也是最后一项。再次应用三权重插入层间公式 @eq:three-weight-insertions 并只取领头部分，我们得到

$  & sum_(k_0 \, k_1 \, k_2) bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_0 k_0)^(\( ell + 1 \)) W_(i_1 k_1)^(\( ell + 1 \)) W_(i_2 k_2)^(\( ell + 1 \)) sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_2 \; delta_2)^(' thin \( ell \)) accent(upright("d") H, ̂)_(k_0 k_1 k_2 \; delta_0 delta_1 delta_2)^(\( ell \))] thin\
= & (C_W^(\( ell + 1 \)))^2 / n_ell sum_(delta_() in cal(D)) delta_(i_0 i_1) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_2 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) {1 / n_ell sum_(k \, m) bb(E) [sigma_(k \; delta_0)^(' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_())^(\( ell \)) accent(upright("d") H, ̂)_(k k m \; delta_0 delta_1 delta_2)^(\( ell \))]} thin\
 & + (C_W^(\( ell + 1 \)))^2 / n_ell sum_(delta_() in cal(D)) delta_(i_0 i_2) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_1 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) {1 / n_ell sum_(k \, m) bb(E) [sigma_(k \; delta_0)^(' thin \( ell \)) sigma_(m \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_())^(\( ell \)) accent(upright("d") H, ̂)_(k m k \; delta_0 delta_1 delta_2)^(\( ell \))]} thin\
 & + (C_W^(\( ell + 1 \)))^2 / n_ell sum_(delta_() in cal(D)) delta_(i_1 i_2) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_0 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) {1 / n_ell sum_(k \, m) bb(E) [sigma_(m \; delta_0)^(' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_())^(\( ell \)) accent(upright("d") H, ̂)_(m k k \; delta_0 delta_1 delta_2)^(\( ell \))]} thin\
 & + O #h(-0.17em) (1 / n^2) thin . $<eq:dNTK-cross-correlation-contribution-3>

注意花括号中的因子实际上是一阶的，因为——正如我们在第二层所见并将为一般层 $ell$ 递归证明——领头 dNTK-预激活互关联是 $1 \/ n$ 阶。同时，最后那个正比于 $partial^3 cal(O)$ 的候选末项也是次领头的：

$  & (C_W^(\( ell + 1 \)))^3 sum_(delta_3 \, delta_4 \, delta_5 in cal(D)) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial^3 cal(O), partial z_(i_0 \; delta_3)^(\( ell + 1 \)) partial z_(i_1 \; delta_4)^(\( ell + 1 \)) partial z_(i_2 \; delta_5)^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) K^(\( ell + 1 \))) thin\
 & quad quad times 1 / n_ell^3 sum_(k_0 \, k_1 \, k_2) bb(E) [(sigma_(k_0 \; delta_0)^(' thin \( ell \)) sigma_(k_0 \; delta_3)^(\( ell \))) (sigma_(k_1 \; delta_1)^(' thin \( ell \)) sigma_(k_1 \; delta_4)^(\( ell \))) (sigma_(k_2 \; delta_2)^(' thin \( ell \)) sigma_(k_2 \; delta_5)^(\( ell \))) accent(upright("d") H, ̂)_(k_0 k_1 k_2 \; delta_0 delta_1 delta_2)^(\( ell \))] = O #h(-0.17em) (1 / n^2) thin . $

为看出原因，注意该期望是另一个 dNTK-预激活互关联，因而至多是 $1 \/ n$ 阶。进一步，只有当三个神经指标 $k_0 \, k_1 \, k_2$ 中有两个重合时我们才得到这种 $1 \/ n$ 阶贡献：这从我们用 $P$-$Q$ 分解计算这类 dNTK-预激活互关联时出现的克罗内克 δ 模式应清楚；参见第二层的 @eq:dntk-second-layer-decomposition，或往下一段看更深层的 @eq:cross-dNTK-general-leading。这意味着对所有三个神经指标的求和将限制为只有两个独立求和；再考虑 $1 \/ n^3$ 预因子，这一项的总贡献因而按 $tilde.op \( 1 \/ n^3 \) \( n^2 \) \( 1 \/ n \) tilde.op 1 \/ n^2$ 标度。

把所有求得的贡献 @eq:dNTK-cross-correlation-contribution-1（两次）、@eq:dNTK-cross-correlation-contribution-2 和 @eq:dNTK-cross-correlation-contribution-3 代入一般 dNTK-预激活互关联表达式 @eq:cross-dNTK-general，我们得到

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) thin accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell + 1 \))] thin\
= & 1 / n_ell sum_(delta_() in cal(D)) #scale(x: 300%, y: 300%)[\[] delta_(i_1 i_2) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_0 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) P_(delta_0 delta_1 delta_2 delta_())^(\( ell + 1 \)) thin\
 & quad quad quad quad + delta_(i_0 i_1) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_2 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) Q_(delta_0 delta_1 delta_2 delta_())^(\( ell + 1 \)) + delta_(i_0 i_2) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i_1 \; delta_())^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) G^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) Q_(delta_0 delta_2 delta_1 delta_())^(\( ell + 1 \)) #scale(x: 300%, y: 300%)[\]] + O #h(-0.17em) (1 / n^2) \, $<eq:cross-dNTK-general-leading>

其中我们引入了第二层张量 $P^(\( 2 \))$（@eq:dNTKP-second-layer）和 $Q^(\( 2 \))$（@eq:dNTKQ-second-layer）的第 $\( ell + 1 \)$ 层推广：

$ P_(delta_0 delta_1 delta_2 delta_3)^(\( ell + 1 \)) equiv (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(k \, m = 1)^(n_ell) bb(E) [sigma_(m \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) hat(H)_(m k \; delta_0 delta_1)^(\( ell \)) hat(H)_(m k \; delta_0 delta_2)^(\( ell \))] thin $<eq:dNTKP-recursion-implicit>

$ + (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(k \, m = 1)^(n_ell) bb(E) [sigma_(m \; delta_0)^(' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) accent(upright("d") H, ̂)_(m k k \; delta_0 delta_1 delta_2)^(\( ell \))] + O #h(-0.17em) (1 / n) thin \, $

$ Q_(delta_0 delta_1 delta_2 delta_3)^(\( ell + 1 \)) equiv (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(k \, m = 1)^(n_ell) bb(E) [sigma_(k \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) hat(H)_(k k \; delta_0 delta_1)^(\( ell \)) hat(H)_(k m \; delta_0 delta_2)^(\( ell \))] + lambda_W^(\( ell + 1 \)) / C_W^(\( ell + 1 \)) F_(delta_1 delta_0 delta_3 delta_2)^(\( ell + 1 \)) thin $

$ + (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(k \, m = 1)^(n_ell) bb(E) [sigma_(k \; delta_0)^(' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) accent(upright("d") H, ̂)_(k k m \; delta_0 delta_1 delta_2)^(\( ell \))] + O #h(-0.17em) (1 / n) thin . $<eq:dNTKQ-recursion-implicit>

为看出这些一般表达式如何约化到第二层中我们得到的 $P_(delta_0 delta_1 delta_2 delta_3)^(\( 2 \))$ 和 $Q_(delta_0 delta_1 delta_2 delta_3)^(\( 2 \))$（@eq:dNTKP-second-layer 和 @eq:dNTKQ-second-layer），回忆第一层 NTK 是确定的且在神经元指标上对角 $hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( 1 \)) = delta_(i_1 i_2) H_(delta_1 delta_2)^(\( 1 \))$，第一层 dNTK 为零 $accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( 1 \)) = 0$，以及第二层中我们得到 NTK-预激活互关联张量 $F_(delta_1 delta_0 delta_3 delta_2)^(\( 2 \)) = (C_W^(\( 2 \)))^2 H_(delta_0 delta_2)^(\( 1 \)) ⟨sigma_(delta_1) sigma_(delta_3) sigma'_(delta_0) sigma'_(delta_2)⟩_(G^(\( 1 \)))$（@eq:F-recursion-second）。

最后注意通过把可观测量设为 $cal(O) = z_(i_3 \; delta_3)^(\( ell + 1 \))$，我们得到

$ bb(E) [accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell + 1 \)) z_(i_3 \; delta_3)^(\( ell + 1 \))] = & 1 / n_ell [delta_(i_0 i_3) delta_(i_1 i_2) P_(delta_0 delta_1 delta_2 delta_3)^(\( ell + 1 \)) + delta_(i_0 i_1) delta_(i_2 i_3) Q_(delta_0 delta_1 delta_2 delta_3)^(\( ell + 1 \)) + delta_(i_0 i_2) delta_(i_1 i_3) Q_(delta_0 delta_2 delta_1 delta_3)^(\( ell + 1 \))] thin . $<eq:dntk-ell-layer-decomposition>

重要的是，这意味着在 $1 \/ n$ 的领头非零阶，我们这个与单个预激活的基本 dNTK-预激活互关联分解 @eq:dntk-ell-layer-decomposition 中的张量，完全决定更复杂可观测量的般 dNTK-预激活互关联 @eq:cross-dNTK-general-leading。#footnote[换句话说，在我们这个 $1 \/ n$ 阶，我们总可以把任意期望中的第 $ell$ 层 dNTK 替换为如下微分算子

$ accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \)) arrow.r 1 / n_(ell - 1) sum_(delta_() in cal(D)) #scale(x: 300%, y: 300%)[\[] delta_(i_1 i_2) P_(delta_0 delta_1 delta_2 delta_())^(\( ell \)) frac(partial, partial z_(i_0 \; delta_())^(\( ell \))) + delta_(i_0 i_1) Q_(delta_0 delta_1 delta_2 delta_())^(\( ell \)) frac(partial, partial z_(i_2 \; delta_())^(\( ell \))) + delta_(i_0 i_2) Q_(delta_0 delta_2 delta_1 delta_())^(\( ell \)) frac(partial, partial z_(i_1 \; delta_())^(\( ell \))) #scale(x: 300%, y: 300%)[\]] thin \, $<eq:cross-dNTK-general-leading-operator>

其中系数 $P^(\( ell \))$ 和 $Q^(\( ell \))$ 非涨落。使用这个替换时，我们必须记住导数作用在乘以 dNTK 的所有第 $ell$ 层预激活上；即在作此替换前把 dNTK 移到期望的最左边。] 因此，为了在分析中完全纳入 dNTK 的领头效应，我们只需计算 $P^(\( ell \))$ 和 $Q^(\( ell \))$ 的递归。#footnote[任何预激活-NTK-dNTK 互关联如 $bb(E) [accent(Delta H, ̂)_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) accent(upright("d") H, ̂)_(i_3 i_4 i_5 \; delta_3 delta_4 delta_5)^(\( ell \)) z_(i_6 \; delta_6)^(\( ell \))]$，以及任何更高阶 dNTK 关联如 $bb(E) [accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( ell \)) accent(upright("d") H, ̂)_(i_3 i_4 i_5 \; delta_3 delta_4 delta_5)^(\( ell \))]$ 都是次领头的。我们不会显式展示这一点，不过自己算出来可能带来额外安宁；两个例子对第二层（$L = 2$）都相对简单。]

==== $P$ 递归
<p-recursion>
为找到 $P^(\( ell \))$ 的递归，我们需要计算 @eq:dNTKP-recursion-implicit 中的两个期望。

对第一个期望，把 NTK 分解为均值与涨落 $hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) = delta_(i_1 i_2) H_(delta_1 delta_2)^(\( ell \)) + accent(Delta H, ̂)_(i_1 i_2 \; delta_1 delta_2)^(\( ell \))$，我们得到

$  & 1 / n_ell^2 sum_(k \, m) bb(E) [sigma_(m \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) hat(H)_(m k \; delta_0 delta_1)^(\( ell \)) hat(H)_(m k \; delta_0 delta_2)^(\( ell \))] thin\
= & 1 / n_ell ⟨sigma_(delta_0)^('') sigma'_(delta_1) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( ell \))) H_(delta_0 delta_1)^(\( ell \)) H_(delta_0 delta_2)^(\( ell \)) + 1 / n_(ell - 1) ⟨sigma_(delta_0)^('') sigma_(delta_3)⟩_(G^(\( ell \))) ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(G^(\( ell \))) B_(delta_0 delta_0 delta_1 delta_2)^(\( ell \)) + O #h(-0.17em) (1 / n^2) thin . $<eq:P-recursion-piece-1>

特别地，由 NTK 均值与 NTK 涨落构成的交叉项消失，因为来自均值的克罗内克 δ 约束了双重求和，而涨落给出额外 $1 \/ n$ 压低。如果这个解释太快，你应复习我们从 @eq:Bstart 到 @eq:B-recursion 对 $B$ 递归的较慢推导，它在形式上与上面的 @eq:P-recursion-piece-1 完全相同，只是样本指标和导数的位置不同。

对 @eq:dNTKP-recursion-implicit 的第二个期望，我们只需对第 $ell$ 层应用一般互关联公式 @eq:cross-dNTK-general-leading，从而把它简化为

$  & 1 / n_ell sum_(k \, m = 1)^(n_ell) bb(E) [sigma_(m \; delta_0)^(' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) accent(upright("d") H, ̂)_(m k k \; delta_0 delta_1 delta_2)^(\( ell \))] thin\
= & frac(1, n_ell n_(ell - 1)) #h(-0.17em) sum_(k \, m = 1)^(n_ell) sum_(delta_4 in cal(D)) #scale(x: 300%, y: 300%)[\[] ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial, partial z_(m \; delta_4)^(\( ell \))) (sigma_(m \; delta_0)^(' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(G^(\( ell \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) P_(delta_0 delta_1 delta_2 delta_4)^(\( ell \)) + delta_(m k) times O #h(-0.17em) (1) #h(-0.17em) #scale(x: 300%, y: 300%)[\]] + O #h(-0.17em) (1 / n) thin\
= & (n_ell / n_(ell - 1)) [⟨sigma_(delta_0)^('') sigma_(delta_3)⟩_(G^(\( ell \))) ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(G^(\( ell \))) P_(delta_0 delta_1 delta_2 delta_0)^(\( ell \)) + ⟨sigma'_(delta_0) sigma'_(delta_3)⟩_(K^(\( ell \))) ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(K^(\( ell \))) P_(delta_0 delta_1 delta_2 delta_3)^(\( ell \))] + O #h(-0.17em) (1 / n) thin . $

这里第二行，我们干脆把正比于 $delta_(m k)$ 的 $Q^(\( ell \))$ 项写作 $O #h(-0.17em) (1)$；这些项的细节无关紧要，因为当我们带着限制 $m = k$ 完成双重求和时它们是次领头的。至于正比于 $P^(\( ell \))$ 的项，$k = m$ 的对角贡献同样次领头；领头贡献来自满足 $k eq.not m$ 的非对角部分 $\( n_ell^2 - n_ell \)$，对其导数只作用在四个激活中的两个上，然后我们可以进一步用高斯因子化把每一项写成单神经元高斯期望的乘积。

把这两个简化后的期望代回 $P^(\( ell + 1 \))$ 的表达式 @eq:dNTKP-recursion-implicit，我们得到递归：

$ P_(delta_0 delta_1 delta_2 delta_3)^(\( ell + 1 \)) = & (C_W^(\( ell + 1 \)))^2 #h(-0.17em) #h(-0.17em) ⟨sigma_(delta_0)^('') sigma'_(delta_1) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( ell \))) H_(delta_0 delta_1)^(\( ell \)) H_(delta_0 delta_2)^(\( ell \)) thin\
 & + (n_ell / n_(ell - 1)) (C_W^(\( ell + 1 \)))^2 ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(G^(\( ell \))) thin\
 & quad times #h(-0.17em) #h(-0.17em) #scale(x: 300%, y: 300%)[\[] #h(-0.17em) #h(-0.17em) ⟨sigma_(delta_0)^('') sigma_(delta_3)⟩_(#h(-0.17em) G^(\( ell \))) #h(-0.17em) P_(delta_0 delta_1 delta_2 delta_0)^(\( ell \)) #h(-0.17em) #h(-0.17em) + #h(-0.17em) ⟨sigma'_(delta_0) sigma'_(delta_3)⟩_(#h(-0.17em) G^(\( ell \))) #h(-0.17em) P_(delta_0 delta_1 delta_2 delta_3)^(\( ell \)) #h(-0.17em) #h(-0.17em) + #h(-0.17em) ⟨sigma_(delta_0)^('') sigma_(delta_3)⟩_(#h(-0.17em) G^(\( ell \))) #h(-0.17em) B_(delta_0 delta_0 delta_1 delta_2)^(\( ell \)) #h(-0.17em) #scale(x: 300%, y: 300%)[\]] #h(-0.17em) #h(-0.17em) + #h(-0.17em) O #h(-0.17em) (1 / n) thin . $<eq:dNTKP-recursion-explicit>

有趣的是，我们看到这个 dNTK 张量 $P^(\( ell \))$ 与 NTK 均值 $H^(\( ell \))$ 以及 NTK 方差张量 $B^(\( ell \))$ 混合。由于 $H^(\( ell \))$ 和 $B^(\( ell \))$ 是一阶的，且 $P^(\( 1 \)) = 0$，这个递归表明 $P^(\( ell \))$ 将对所有层 $ell$ 递归保持一阶。

==== $Q$ 递归
<q-recursion>
为找到 $Q^(\( ell \))$ 的递归，我们需要算出 @eq:dNTKQ-recursion-implicit 中的两个期望。

对第一个期望，再次把 NTK 分解为均值与涨落 $hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( ell \)) = delta_(i_1 i_2) H_(delta_1 delta_2)^(\( ell \)) + accent(Delta H, ̂)_(i_1 i_2 \; delta_1 delta_2)^(\( ell \))$，我们得到

$  & 1 / n_ell^2 sum_(k \, m) bb(E) [sigma_(k \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) hat(H)_(k k \; delta_0 delta_1)^(\( ell \)) hat(H)_(k m \; delta_0 delta_2)^(\( ell \))] thin\
= & 1 / n_ell^2 sum_k bb(E) [sigma_(k \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) sigma_(k \; delta_3)^(\( ell \))] H_(delta_0 delta_1)^(\( ell \)) H_(delta_0 delta_2)^(\( ell \)) + 1 / n_ell^2 sum_k bb(E) [sigma_(k \; delta_3)^(\( ell \)) sigma_(k \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(k \; delta_2)^(' thin \( ell \)) accent(Delta H, ̂)_(k k \; delta_0 delta_1)^(\( ell \))] H_(delta_0 delta_2)^(\( ell \)) thin\
 & + 1 / n_ell^2 sum_(k \, m) bb(E) [sigma_(k \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) accent(Delta H, ̂)_(k m \; delta_0 delta_2)^(\( ell \))] H_(delta_0 delta_1)^(\( ell \)) thin\
 & + 1 / n_ell^2 sum_(k \, m) bb(E) [sigma_(k \; delta_0)^('' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) accent(Delta H, ̂)_(k k \; delta_0 delta_1)^(\( ell \)) accent(Delta H, ̂)_(k m \; delta_0 delta_2)^(\( ell \))] thin\
= & 1 / n_ell ⟨sigma_(delta_0)^('') sigma'_(delta_1) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( ell \))) H_(delta_0 delta_1)^(\( ell \)) H_(delta_0 delta_2)^(\( ell \)) thin\
 & + 1 / n_(ell - 1) sum_(delta_4 \, delta_5 \, delta_6 \, delta_7) H_(delta_0 delta_1)^(\( ell \)) ⟨z_(delta_4) sigma_(delta_0)^('') sigma'_(delta_1)⟩_(G^(\( ell \))) ⟨z_(delta_5) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( ell \))) G_(\( ell \))^(delta_4 delta_6) G_(\( ell \))^(delta_5 delta_7) F_(delta_6 delta_0 delta_7 delta_2)^(\( ell \)) + O #h(-0.17em) (1 / n^2) thin . $

这里从第二表达式到第三表达式，我们必须计算四个期望：第一个期望在领头阶给出单神经元高斯期望；第二个期望次领头，参见 @eq:most-general；第三个期望也可用同一一般 NTK-预激活互关联公式 @eq:most-general 计算，但这里给出正比于 $F^(\( ell \))$ 的领头项；最后一个期望因未配对的 $m$ 神经指标而消失，参见 @eq:correlator-paradise 中类似操作和分解 @eq:NTH-variance-decomposition。

为简化 @eq:dNTKQ-recursion-implicit 的第二个期望，我们可以再次对第 $ell$ 层应用一般互关联公式 @eq:cross-dNTK-general-leading：

$  & 1 / n_ell sum_(k \, m = 1)^(n_ell) bb(E) [sigma_(k \; delta_0)^(' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)) accent(upright("d") H, ̂)_(k k m \; delta_0 delta_1 delta_2)^(\( ell \))] thin\
= & frac(1, n_ell n_(ell - 1)) sum_(k \, m = 1)^(n_ell) sum_(delta_4 in cal(D)) #scale(x: 300%, y: 300%)[\[] ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial, partial z_(m \; delta_4)^(\( ell \))) (sigma_(k \; delta_0)^(' thin \( ell \)) sigma_(k \; delta_1)^(' thin \( ell \)) sigma_(m \; delta_2)^(' thin \( ell \)) sigma_(m \; delta_3)^(\( ell \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(G^(\( ell \))) Q_(delta_0 delta_1 delta_2 delta_4)^(\( ell \)) #scale(x: 300%, y: 300%)[\]] + O #h(-0.17em) (1 / n) thin\
= & (n_ell / n_(ell - 1)) [⟨sigma_(delta_2)^('') sigma_(delta_3)⟩_(K^(\( ell \))) ⟨sigma'_(delta_0) sigma'_(delta_1)⟩_(G^(\( ell \))) Q_(delta_0 delta_1 delta_2 delta_2)^(\( ell \)) + ⟨sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \))) ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(G^(\( ell \))) Q_(delta_0 delta_1 delta_2 delta_3)^(\( ell \))] + O #h(-0.17em) (1 / n) thin . $

这里第二行这次我们甚至没有写出正比于 $delta_(m k)$ 的项；正如之前计算 $P$ 递归时所见，双重求和的限制 $k = m$ 会使这类项次领头。最后等式——同样类似 $P$ 递归——我们保留 $k eq.not m$ 的非对角项，求导，使用高斯因子化，并完成双重求和。

把这两个简化期望代回 $Q^(\( ell + 1 \))$ 的表达式 @eq:dNTKQ-recursion-implicit，我们得到本书的最后一个递归：

$ Q_(delta_0 delta_1 delta_2 delta_3)^(\( ell + 1 \)) = & (C_W^(\( ell + 1 \)))^2 #h(-0.17em) #h(-0.17em) ⟨sigma_(delta_0)^('') sigma'_(delta_1) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( ell \))) H_(delta_0 delta_1)^(\( ell \)) H_(delta_0 delta_2)^(\( ell \)) + lambda_W^(\( ell + 1 \)) / C_W^(\( ell + 1 \)) F_(delta_1 delta_0 delta_3 delta_2)^(\( ell + 1 \)) thin\
 & + #h(-0.17em) (n_ell / n_(ell - 1)) #h(-0.17em) (C_W^(\( ell + 1 \)))^2 #h(-0.17em) #h(-0.17em) ⟨sigma'_(delta_0) sigma'_(delta_1)⟩_(G^(\( ell \))) #h(-0.17em) #h(-0.17em) [⟨sigma_(delta_2)^('') sigma_(delta_3)⟩_(G^(\( ell \))) Q_(delta_0 delta_1 delta_2 delta_2)^(\( ell \)) + ⟨sigma'_(delta_2) sigma'_(delta_3)⟩_(G^(\( ell \))) Q_(delta_0 delta_1 delta_2 delta_3)^(\( ell \))] thin\
 & + #h(-0.17em) (n_ell / n_(ell - 1)) #h(-0.17em) (C_W^(\( ell + 1 \)))^2 #h(-0.17em) #h(-0.17em) H_(delta_0 delta_1)^(\( ell \)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(delta_4 \, dots.h \, delta_7 in cal(D)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨z_(delta_4) sigma_(delta_0)^('') sigma'_(delta_1)⟩_(G^(\( ell \))) #h(-0.17em) #h(-0.17em) ⟨z_(delta_5) sigma'_(delta_2) sigma_(delta_3)⟩_(G^(\( ell \))) #h(-0.17em) G_(\( ell \))^(delta_4 delta_6) G_(\( ell \))^(delta_5 delta_7) F_(delta_6 delta_0 delta_7 delta_2)^(\( ell \)) thin\
 & + O #h(-0.17em) (1 / n) thin . $<eq:dNTKQ-recursion-explicit>

有趣的是，这种情况下我们看到这个 dNTK 张量 $Q^(\( ell \))$ 与 NTK 均值 $H^(\( ell \))$ 以及 NTK-预激活互关联张量 $F^(\( ell \))$ 混合。#footnote[可能也有兴趣的是，虽然 $F^(\( ell \))$ 递归 @eq:F-recursion 和 $B^(\( ell \))$ 递归 @eq:B-recursion 由 NTK 均值 $H^(\( ell \))$ 提供源，但除此之外不与任何有限宽张量混合；而 NTK-预激活互关联张量 $D^(\( ell \))$ 的递归 @eq:D-recursion 与四点顶点 $V^(\( ell \))$ 混合，NTK 方差张量 $A^(\( ell \))$ 的递归 @eq:A-recursion 则同时与 $V^(\( ell \))$ 和 $D^(\( ell \))$ 混合。因此至少在此阶，似乎 $F^(\( ell \))$ 和 $B^(\( ell \))$ 类型的关联与涨落对 dNTK 诱导的表征学习可能有用，而 $V^(\( ell \))$、$D^(\( ell \))$ 和 $A^(\( ell \))$ 可能更多与实例间涨落相关。] 再次，由于 $H^(\( ell \))$ 和 $F^(\( ell \))$ 都是一阶的，且 $Q^(\( 1 \)) = 0$，这个递归表明 $Q^(\( ell \))$ 也将对所有层 $ell$ 递归保持一阶。\
总之，连同一般 dNTK-预激活互关联公式 @eq:cross-dNTK-general-leading，$P$-$Q$ 递归 @eq:dNTKP-recursion-explicit 和 @eq:dNTKQ-recursion-explicit 表明领头 dNTK-预激活互关联被 $1 \/ n$ 压低。换句话说，dNTK 的效应#emph[只在有限宽下]可见。

== 初始化时 dNTK 的有效理论
<sec:dNTK-criticality>
本节平行于我们先前关于预激活统计和 NTK-预激活联合统计的有效理论工作（@ch:eft-mlp$thin parallel thin$@ch:eft-ntk）。特别地，既然我们已经知道许多不同理由说明临界性为何必不可少（参见 @ch:eft-mlp、@ch:bayesian-inference、@ch:eft-ntk 和 @ch:NTHb），我们将少花时间讨论不选临界初始化超参数的灾难性后果，多花时间寻找临界点 $P$-与 $Q$-递归的渐近解。

正如我们在 @ch:eft-mlp 中讨论预激活临界性和 @ch:eft-ntk 中讨论 NTK 临界性时所做的，本节中我们设偏置方差 $C_b^(\( ell \))$ 和缩放权重方差 $C_W^(\( ell \))$ 在所有层均匀：

$ C_b^(\( ell \)) = C_b thin \, #h(2em) C_W^(\( ell \)) = C_W thin . $<eq:ntk-chapter-initialziation-hyperparameters-dropped-layer-dependence-reprint>

进一步镜像 @sec:signal_prop_finite_width 和 @sec:ntk_criticality——@sec:ntk_criticality_tanh_univ，我们考虑具有均匀隐藏层宽度的 MLP：

$ n_1 = dots.h = n_(L - 1) equiv n thin . $<eq:ntk-chapter-layer-widths-equalized-reprint>

最后，类似 @ch:eft-ntk，我们只聚焦单输入统计，把多输入递归的计算留给追求刺激者的冒险。#footnote[你需要把 $gamma^(\[ a \])$ 推广为张量积 $gamma^(\[ a \]) dot.o gamma^(\[ b \])$，然后按你想展开的有限宽张量的对称性进一步分解这样的基。] <foot:thrill-seekers-guide>

作好这些选择后，让我们写下 $P_()^(\( ell \))$ 和 $Q_()^(\( ell \))$ 的领头单输入递归。去掉样本指标和在 $1 \/ n$ 中次领头的贡献，特别把平均度规替换为核 $G^(\( ell \)) arrow.r K^(\( ell \))$、把 NTK 均值替换为冻结 NTK $H^(\( ell \)) arrow.r upright(Theta)^(\( ell \))$，递归 @eq:dNTKP-recursion-explicit 和 @eq:dNTKQ-recursion-explicit 约化为

$ P_()^(\( ell + 1 \)) = C_W^2 ⟨sigma^('') sigma' sigma' sigma⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^2 + C_W chi_perp^(\( ell \)) ⟨sigma^('') sigma⟩_(K^(\( ell \))) B_()^(\( ell \)) thin $

$ + [C_W chi_perp^(\( ell \)) ⟨sigma^('') sigma⟩_(K^(\( ell \))) + (chi_perp^(\( ell \)))^2] P_()^(\( ell \)) thin \, $<eq:dNTKP-recursion-single-input>

$ Q_()^(\( ell + 1 \)) = C_W^2 ⟨sigma^('') sigma' sigma' sigma⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^2 + lambda_W^(\( ell + 1 \)) / C_W F_()^(\( ell + 1 \)) + 2 h^(\( ell \)) chi_parallel^(\( ell \)) upright(Theta)_()^(\( ell \)) F_()^(\( ell \)) thin $<eq:dNTKQ-recursion-single-input>

$ + [C_W chi_perp^(\( ell \)) ⟨sigma^('') sigma⟩_(K^(\( ell \))) + (chi_perp^(\( ell \)))^2] Q_()^(\( ell \)) thin \, $

初始条件（参见 @subsec:first-layer-zero-dNTK）为

$ P_()^(\( 1 \)) = Q_()^(\( 1 \)) = 0 thin . $<eq:dntk-initial-conditions>

为简化这些表达式，我们回忆了两个磁化率，平行磁化率 @eq:chi-parallel 和垂直磁化率 @eq:chi-perp，它们由

$ chi_parallel^(\( ell \)) & equiv C_W / K^(\( ell \)) ⟨sigma' sigma z⟩_(K^(\( ell \))) thin \,\
chi_perp^(\( ell \)) & equiv C_W ⟨sigma' sigma'⟩_(K^(\( ell \))) thin \, $

给出；我们也回忆了我们最不喜欢的辅助函数 @eq:h-function

$ h^(\( ell \)) & equiv 1 / 2 frac(d, d K^(\( ell \))) chi_perp^(\( ell \)) = frac(C_W, 2 K^(\( ell \))) ⟨sigma^('') sigma' z⟩_(K^(\( ell \))) thin \, $<eq:h-function-reprint-new>

不过右边通过分部积分给出了它的新表达式，参见 @eq:gaussian-integration-by-parts-formula。

为在临界点解这些递归，我们需要记住可观测量的标度拟设 @eq:master-scaling-ansatz：

$ cal(O)_()^(\( ell \)) & = (1 / ell)^(p_(cal(O))) [c_(0 \, 0) + c_(1 \, 1) (frac(log ell, ell)) + c_(1 \, 0) (1 / ell) + c_(2 \, 2) (frac(log^2 ell, ell^2)) + dots.h] thin . $<eq:master-scaling-ansatz-reprint-the-second>

这里，求解 dNTK 递归将给出新的临界指数 $p_P$ 和 $p_Q$，分别描述 $P_()^(\( ell \))$ 与 $Q_()^(\( ell \))$ 的渐近深度标度。

此外，为理解 dNTK-预激活互关联的相对大小，我们需要像之前在 @sec:signal_prop_finite_width 和 @sec:ntk_criticality 中那样识别适当的无量纲量。这种情况下，结果我们将发现应该用（冻结）NTK 的两个因子归一化：

$ frac(P_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^2) tilde.op 1 / n (1 / ell)^(p_P - 2 p_Theta) thin \, #h(2em) frac(Q_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^2) tilde.op 1 / n (1 / ell)^(p_Q - 2 p_Theta) thin \, $<eq:scaling-relations-dNTK>

其中右边 $p_Theta$ 是冻结 NTK 的临界指数。

为看出为什么这些是应考虑的适当量，回忆我们在 @sec:perturbation 脚注 @foot:dimensional-analysis 中对#emph[量纲分析]的讨论，以及记号 $\[ z \]$ 意为“$z$ 以 $\[ z \]$ 为单位计量”。看 @eq:preactivation-updated-finite-width 中预激活的二阶更新，并记住我们只能相加具有相同量纲的项，必须有

$ \[ z \] = \[ eta \] thin \[ epsilon.alt \] thin \[ hat(H) \] = \[ eta \]^2 thin \[ epsilon.alt \]^2 thin \[ accent(upright("d") H, ̂) \] thin \, $<eq:dNTK-dimensional-analysis>

由此清楚 $\[ eta \] thin \[ epsilon.alt \] = \[ z \] thin \[ hat(H) \]^(- 1)$，随后我们看到 $P$ 和 $Q$ 具有 NTK 平方的量纲：

$ \[ P \] = \[ Q \] equiv \[ z \] thin \[ accent(upright("d") H, ̂) \] = \[ hat(H) \]^2 thin . $<eq:dimensions-of-P-Q>

如果这仍显得有点反直觉，考虑这些特定比值 @eq:scaling-relations-dNTK 的效用在我们于 @subsec:prediction-at-finite-width 中分析完全训练后有限宽网络的随机预测时会更加明显。

解出两个普适类的 $P$-与 $Q$-递归并考察这些无量纲量 @eq:scaling-relations-dNTK 后，我们将再次发现超越普适类的#emph[标度律]：

$ p_P - 2 p_Theta = - 1 thin \, quad p_Q - 2 p_Theta = - 1 thin . $<eq:dNTK-scaling-laws>

具体地，我们将看到这些定律对尺度不变和 $K^star.op = 0$ 普适类都成立。#footnote[更具体地，对尺度不变类，我们将发现 $P^(\( ell \))$ 恒为零，且 $Q^(\( ell \))$ 单独决定领头有限宽 dNTK-预激活互关联。] 因此，我们能得出结论：预激活-NTK-dNTK 联合分布的所有领头有限宽效应都是#emph[相关的]——在 RG 流意义上——由同一个 $ell \/ n$ 微扰截断控制。

既然对将要看到的东西做好了充分准备，让我们实际求解两个重要普适类的 dNTK 递归。

=== 尺度不变普适类
<subsec:dntk_criticality_scale_invariant>
首先回忆一些先前结果，计算递归 @eq:dNTKP-recursion-single-input 和 @eq:dNTKQ-recursion-single-input 需要它们。对尺度不变普适类，由 @eq:needed-to-recall-in-kernel-learning-chapter-II、@eq:helper-ntk-scale-invariant-h 和 @eq:gaussian-expectation-ntk-scale-invariant-2 我们知道

$ chi_perp^(\( ell \)) = C_W A_2 equiv chi thin \, #h(2em) h^(\( ell \)) = 0 thin \, #h(2em) ⟨sigma' sigma' sigma sigma⟩_(K^(\( ell \))) = A_4 K^(\( ell \)) thin \, $<eq:dntk-prior-results-scale>

提醒一下 $A_2 equiv \( a_(+)^2 + a_(-)^2 \) \/ 2$ 和 $A_4 equiv \( a_(+)^4 + a_(-)^4 \) \/ 2$，而 $a_plus.minus$ 是激活函数正/负线性部分各自的斜率，参见 @eq:scale-invariant-one-kink。

接下来，我们看到递归 @eq:dNTKP-recursion-single-input 和 @eq:dNTKQ-recursion-single-input 中所有新高斯期望都涉及激活的二阶导数。对这些，对非线性尺度不变激活函数我们需要稍加小心，因为它们在原点有不可微折点。（对线性激活函数 $sigma^('') \( z \) = 0$，没有微妙之处。）对第一个新期望，注意可以分部积分为

$ ⟨sigma^('') sigma⟩_K = & 1 / sqrt(2 pi K) integral_(- oo)^oo d z e^(- frac(z^2, 2 K)) (frac(d, d z) sigma') sigma = 1 / K ⟨z sigma' sigma⟩_K - ⟨sigma' sigma'⟩_K = 0 thin \, $<eq:scale-invariant-higher-derivative-first>

其中最后等式我们用了

$ 1 / K ⟨z sigma' sigma⟩_K = ⟨sigma' sigma'⟩_K = A_2 thin . $

类似地，对另一个新高斯期望分部积分，我们得到

$ ⟨sigma^('') sigma' sigma' sigma⟩_K = 1 / K ⟨z sigma' sigma' sigma' sigma⟩_K - 2 ⟨sigma^('') sigma' sigma' sigma⟩_K - ⟨sigma' sigma' sigma' sigma'⟩_K thin . $<eq:scale-invariant-higher-derivative-second>

整理后容易看出

$ ⟨sigma^('') sigma' sigma' sigma⟩_K = frac(1, 3 K) ⟨z sigma' sigma' sigma' sigma⟩_K - 1 / 3 ⟨sigma' sigma' sigma' sigma'⟩_K = 0 thin \, $

其中最后等式我们用了

$ 1 / K ⟨z sigma' sigma' sigma' sigma⟩_K = ⟨sigma' sigma' sigma' sigma'⟩_K = A_4 thin . $

因此，我们可以安全忽略这两个新期望。

代入 @eq:dntk-prior-results-scale 中所有内容并忽略可忽略期望，我们的单输入递归 @eq:dNTKP-recursion-single-input 和 @eq:dNTKQ-recursion-single-input 极其简单：

$ P_()^(\( ell + 1 \)) = & chi^2 P_()^(\( ell \)) thin \,\
Q_()^(\( ell + 1 \)) = & chi^2 Q_()^(\( ell \)) + lambda_W^(\( ell + 1 \)) / C_W F_()^(\( ell + 1 \)) thin . $<eq:dNTKQ-recursion-single-input-relu>

特别地，由于初始条件 @eq:dntk-initial-conditions 为 $P_()^(\( 1 \)) = 0$，我们立即看到 $P_()^(\( ell \))$ 对所有层恒为零：

$ P_()^(\( ell \)) = 0 thin . $<eq:P-vanish-scale-invariant>

相反，对 $Q_()^(\( ell \))$ 我们看到磁化率 $chi$ 一般会导致指数行为。

现在，通过设初始化超参数为 $C_b = 0$ 和 $C_W = 1 \/ A_2$ 调到尺度不变临界。结果这固定磁化率为 1，$chi = 1$，并使核对所有层固定为 $K^(\( ell \)) = K_()^star.op$。此外，按学习率等效原理选择训练超参数，它指示我们选择与层无关的学习率 @eq:super-scale-invariant：

$ lambda_b^(\( ell \)) = tilde(lambda)_b / L thin \, #h(2em) lambda_W^(\( ell \)) = tilde(lambda)_W / L thin . $<eq:learning-rate-EP-scale-invariant-reprint-for-dNTK>

最后，有了这些超参数选择，冻结 NTK 的单输入解 @eq:frozen-ntk-critical-solution-relu 和 NTK-预激活互关联 $F_()^(\( ell \))$（@eq:F-solution）的单输入解由

$ upright(Theta)_()^(\( ell \)) = (tilde(lambda)_b + tilde(lambda)_W A_2 K_()^star.op) ell / L thin \, $<eq:frozen-ntk-critical-solution-relu-reprint>

$ F_()^(\( ell \)) = frac(ell \( ell - 1 \), 2 L) [A_4 / A_2^2 (tilde(lambda)_b + tilde(lambda)_W A_2 K_()^star.op) K_()^star.op] thin . $<eq:F-solution-reprint>

给出。代入临界初始化超参数、固定核、学习率 @eq:learning-rate-EP-scale-invariant-reprint-for-dNTK 以及 $F_()^(\( ell \))$ 的表达式 @eq:F-solution-reprint，$Q$ 递归 @eq:dNTKQ-recursion-single-input-relu 变为

$ Q_()^(\( ell + 1 \)) = Q_()^(\( ell \)) + frac(ell \( ell + 1 \), 2 L^2) [A_4 / A_2 (tilde(lambda)_b + tilde(lambda)_W A_2 K_()^star.op) tilde(lambda)_W K_()^star.op] thin . $

这个简单递归由

$ Q_()^(\( ell \)) = frac(ell \( ell^2 - 1 \), 6 L^2) [A_4 / A_2 (tilde(lambda)_b + tilde(lambda)_W A_2 K_()^star.op) tilde(lambda)_W K_()^star.op] thin \, $<eq:Q-solution-scale-invariant>

精确求解，它满足初始条件 $Q_()^(\( 1 \)) = 0$。

有了这个解，我们可以识别与 $Q_()^(\( ell \))$ 的大 $ell$ 行为相关的临界指数：$p_Q = - 3$。进一步，我们看到无量纲量 @eq:scaling-relations-dNTK 将如所承诺满足标度律 @eq:dNTK-scaling-laws：

$ p_Q - 2 p_Theta = - 1 thin \, $

其中我们也用了上面 @eq:frozen-ntk-critical-solution-relu-reprint 中重印的尺度不变冻结 NTK 解的 $p_Theta = - 1$。更具体地，把 $upright(Theta)_()^(\( ell \))$ 的解 @eq:frozen-ntk-critical-solution-relu-reprint 和 $Q_()^(\( ell \))$ 的解 @eq:Q-solution-scale-invariant 代入无量纲比 @eq:scaling-relations-dNTK，我们得到

$ frac(Q_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^2) = frac(A_4, 6 A_2) [frac(tilde(lambda)_W K_()^star.op, tilde(lambda)_b + tilde(lambda)_W A_2 K_()^star.op)] ell / n + dots.h thin . $

这样，我们验证了尺度不变激活函数领头 dNTK-预激活互关联的 $ell \/ n$ 标度。

=== $K_()^star.op = 0$ 普适类
<subsec:dntk_criticality_tanh_univ>
对 $K^star.op = 0$ 普适类，我们再次从回忆一些先前结果开始。首先，由 @eq:chi-parallel-expansion-K-star-equals-zero、@eq:chi-perp-expansion-K-star-equals-zero、@eq:gaussian-expectation-k-star-3 和 @eq:h-function-reprint-new 我们知道：

$ chi_parallel \( K \) = (C_W sigma_1^2) [1 + 2 a_1 K + O #h(-0.17em) (K^2)] thin \, $<eq:recalling-expansion-for-the-sake-of-dntk-for-one-last-time-1>

$ chi_perp \( K \) = (C_W sigma_1^2) [1 + b_1 K + O #h(-0.17em) (K^2)] thin \, $<eq:recalling-expansion-for-the-sake-of-dntk-for-one-last-time-2>

$ C_W^2 ⟨sigma' sigma' sigma sigma⟩_K = (C_W sigma_1^2)^2 [K + O \| 1 (K^2)] thin \, $<eq:recalling-expansion-for-the-sake-of-dntk-for-one-last-time-3>

$ h #h(-0.17em) (K) = 1 / 2 frac(d, d K) chi_perp \( K \) = (C_W sigma_1^2) [b_1 / 2 + O #h(-0.17em) (K^1)] thin . $<eq:recalling-expansion-for-the-sake-of-dntk-for-one-last-time-4>

为解释这些结果，记住我们把激活函数泰勒展开为

$ sigma \( z \) = sum_(p = 0)^oo frac(sigma_p, p !) z^p thin \, $<eq:taylor-expansion-k-star-reprint-last>

为方便定义了如下泰勒系数组合

$ a_1 equiv (sigma_3 / sigma_1) + 3 / 4 (sigma_2 / sigma_1)^2 med \, $<eq:a1-recall-last>

$ b_1 equiv (sigma_3 / sigma_1) + (sigma_2 / sigma_1)^2 thin \, $<eq:b1-recall-last>

并要求这个类中的所有激活函数满足 $sigma_0 = 0$ 和 $sigma_1 eq.not 0$。然后作类似泰勒展开并逐阶进行高斯积分，我们可以把递归 @eq:dNTKP-recursion-single-input 和 @eq:dNTKQ-recursion-single-input 中的新高斯期望计算为

$ C_W ⟨sigma^('') sigma⟩_K = (C_W sigma_1^2) [\( 2 a_1 - b_1 \) K + O #h(-0.17em) (K^2)] thin \, $<eq:doing-expansion-for-the-sake-of-dntk-for-one-last-time-3>

$ C_W^2 ⟨sigma^('') sigma' sigma' sigma⟩_K = (C_W sigma_1^2)^2 [\( - 6 a_1 + 7 b_1 \) K + O #h(-0.17em) (K^2)] thin . $<eq:doing-expansion-for-the-sake-of-dntk-for-one-last-time-4>

现在，让我们直接跳入 $K^star.op = 0$ 临界性 @eq:k-star-equals-zero-critical-initialization，把初始化超参数调为 $C_b = 0$ 和 $C_W = 1 \/ sigma_1^2$。同时按学习率等效原理调训练超参数；对 $K^star.op = 0$ 激活函数它由 @eq:super-tanh-general 给出：

$ lambda_b^(\( ell \)) = tilde(lambda)_b (1 / ell)^(p_perp) L^(p_perp - 1) thin \, #h(2em) lambda_W^(\( ell \)) = tilde(lambda)_W (L / ell)^(p_perp - 1) thin \, $

其中垂直扰动的临界指数定义为 $p_perp equiv b_1 \/ a_1$。有了这些超参数设置，也记录递归需要的其他单输入解：核 $K_()^(\( ell \))$（@eq:initial-tanh-wthout-subleading）、冻结 NTK $upright(Theta)_()^(\( ell \))$（@eq:frozen-ntk-k-star-solution）、NTK-预激活互关联 $F^(\( ell \))$（@eq:F-k-star-solution）以及 NTK 方差 $B^(\( ell \))$（@eq:B-k-star-solution）：

$ K^(\( ell \)) = [frac(1, \( - a_1 \))] 1 / ell + dots.h thin \, $<eq:oh-really-we-have-to-recall-this-again-dots-yes>

$ upright(Theta)_()^(\( ell \)) = [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] (L / ell)^(p_perp - 1) + dots.h thin \, $<eq:K-star-frozen-NTK-dNTK-reprint>

$ F_()^(\( ell \)) = frac(1, \( 5 - p_perp \)) [frac(1, \( - a_1 \))] [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] (L / ell)^(p_perp - 1) + dots.h thin \, $

$ B_()^(\( ell \)) = L^(2 p_perp - 2) / 3 [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 (1 / ell)^(2 p_perp - 3) + dots.h thin . $<eq:NTKB-final-reprint-for-dNTK>

最后，把我们收集的所有结果与调校 @eq:recalling-expansion-for-the-sake-of-dntk-for-one-last-time-1——@eq:recalling-expansion-for-the-sake-of-dntk-for-one-last-time-4 和 @eq:doing-expansion-for-the-sake-of-dntk-for-one-last-time-3——@eq:NTKB-final-reprint-for-dNTK 代入 $P$ 递归 @eq:dNTKP-recursion-single-input 和 $Q$ 递归 @eq:dNTKQ-recursion-single-input，我们得到

$ P_()^(\( ell + 1 \)) = [1 - frac(\( p_perp + 2 \), ell) + dots.h] P_()^(\( ell \)) + frac(\( p_perp - 2 \), 3) [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 (L / ell)^(2 p_perp - 2) + dots.h thin \, $<eq:P-recursion-K-star>

$ Q_()^(\( ell + 1 \)) = [1 - frac(\( p_perp + 2 \), ell) + dots.h] Q_()^(\( ell \)) thin $<eq:Q-recursion-K-star>

$ + frac(1, \( 5 - p_perp \)) [\( 1 - p_perp \) frac(tilde(lambda)_W sigma_1^2, \( - a_1 \)) - p_perp tilde(lambda)_b] [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] (L / ell)^(2 p_perp - 2) + dots.h thin . $

先处理 $P$ 递归。把标度拟设 @eq:master-scaling-ansatz-reprint-the-second 代入递归 @eq:P-recursion-K-star 并匹配各项，我们得到渐近解

$ P_()^(\( ell \)) = & - L^(2 p_perp - 2) / 3 (frac(2 - p_perp, 5 - p_perp)) [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 (1 / ell)^(2 p_perp - 3) + dots.h thin . $<eq:P-K-star-asymptotic>

因此，这个 dNTK-预激活互关联的临界指数为 $p_P = 2 p_perp - 3$；代入 $K^star.op = 0$ 冻结 NTK 解 @eq:K-star-frozen-NTK-dNTK-reprint 中的 $p_Theta = p_perp - 1$ 后，我们得到所承诺的标度律 @eq:dNTK-scaling-laws：

$ p_P - 2 p_Theta = - 1 thin \, $

更具体地，把 $upright(Theta)^(\( ell \))$ 的解 @eq:K-star-frozen-NTK-dNTK-reprint 与 $P^(\( ell \))$ 的解 @eq:P-K-star-asymptotic 代入无量纲比 @eq:scaling-relations-dNTK，我们得到

$ frac(P_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^2) = & - 1 / 3 (frac(2 - p_perp, 5 - p_perp)) ell / n + dots.h thin \, $

它 #emph[（i）] 按 $ell \/ n$ 标度，#emph[（ii）] 独立于训练超参数，#emph[（iii）] 给定 $p_perp lt.eq 1$ 时显明为负。#footnote[为在不翻回 @ch:NTHb 脚注 @foot:p-perp-less-than-or-equal-to-zero 的情况下回忆为什么 $p_perp lt.eq 1$：#emph[（i）] 记住为使核 $K^(\( ell \))$ 在渐近趋近 $K^star.op = 0$ 不动点时保持正，必须有 $a_1 < 0$，参见 @eq:oh-really-we-have-to-recall-this-again-dots-yes；#emph[（ii）] 注意 $b_1 gt.eq a_1$，参见 @eq:a1-recall-last 和 @eq:b1-recall-last；#emph[（iii）] 意识到 $a_1 < 0$ 与 $b_1 gt.eq a_1$ 一起意味着 $p_perp equiv b_1 \/ a_1 lt.eq 1$。]

类似地，对 $Q$ 递归 @eq:Q-recursion-K-star，把标度拟设 @eq:master-scaling-ansatz-reprint-the-second 代入递归 @eq:Q-recursion-K-star 并最后匹配一次各项，我们得到

$ Q_()^(\( ell \)) = frac(L^(2 p_perp - 2), \( 5 - p_perp \)^2) [1 - p_perp - frac(tilde(lambda)_b, tilde(lambda)_b + tilde(lambda)_W sigma_1^2 \/ \( - a_1 \))] [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 (1 / ell)^(2 p_perp - 3) thin . $

这给出临界指数 $p_Q = 2 p_perp - 3$ 和无量纲比

$ frac(Q_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^2) = frac(1, \( 5 - p_perp \)^2) [1 - p_perp - frac(tilde(lambda)_b, tilde(lambda)_b + tilde(lambda)_W sigma_1^2 \/ \( - a_1 \))] ell / n + dots.h thin . $<eq:Q-ratio>

这样，我们已完全验证标度律 @eq:dNTK-scaling-laws：

$ p_Q - 2 p_Theta = - 1 thin . $

#block[
$lozenge.filled.medium$$lozenge.filled.medium$$lozenge.filled.medium$$lozenge.filled.medium$

]
总之，所有非零无量纲 dNTK-预激活互关联在有限宽展开领头阶都将按 $ell \/ n$ 增长。由于 dNTK 导致 NTK 动态化，这足以看出深有限宽网络是表征学习者。

下一节，我们将放下对深 MLP 的直接研究，转而聚焦于一个直接纳入非零 dNTK 效应的表征学习教学模型。再下一章，我们将回到有限宽网络，完成计算训练后宽而深有限宽 MLP 有效分布的目标。下一节提出的简化模型将使理解我们后续这类完全训练后网络分析的结果更容易。

== 非线性模型与近核方法
<sec:nonlinear-model>
在 @sec:lazy-kernel 中，我们把无限宽网络置于机器学习模型的更广阔背景中。在那里我们讨论了无限宽网络如何既可理解为具有固定随机特征的#emph[线性模型]，对偶地也可理解为核由冻结 NTK 给出的#emph[核方法]。现在我们准备为有限宽网络寻找更广阔背景。

本章我们看到，计算有限宽网络动力学所需的统计（@sec:dNTK-RG 和 @sec:dNTK-criticality）比无限宽网络复杂得多，非平凡地纳入网络函数的二阶导数。这种额外复杂性不可约地封装在单个对象中：dNTK（@sec:dNTK）。dNTK 使 NTK 在训练中演化，导致从训练数据非平凡的#emph[表征学习]。

本节目标是把这一性质从深度学习框架中抽象出来，提炼为一个捕捉其所有重要特征的#strong[表征学习最小模型]。这样的模型提供研究深度神经网络所展现表征学习类型的框架，但更简洁、更广泛。换句话说，我们希望这一努力将扩展机器学习的标准工具箱。

首先在 @subsec:nonlinear-models 中，我们将把 @subsec:linear-models 中讨论的线性模型扩展到#emph[非线性模型]。然后在 @subsec:nearly-kernel-methods 中，我们将给出这些非线性模型的对偶描述——#emph[近核方法]——扩展我们在 @subsec:kernel-methods 中讨论的标准核方法。最后在 @subsec:nonlinear-at-finite 中，正如我们先前在 @subsec:linear-at-infinity 中对无限宽网络所作的对应，我们将看到如何用这个新框架理解有限宽网络。

=== 非线性模型
<subsec:nonlinear-models>
回忆 @subsec:linear-models：#emph[线性模型]由 @eq:linear-model-def

$ z_i \( x_delta \; theta \) = sum_(j = 0)^(n_f) W_(i j) phi.alt_j \( x_delta \) thin \, $<eq:linear-model-def-reprint>

给出，其中模型参数由权重矩阵 $theta = W_(i j)$ 给出，模型特征由#emph[特征函数] $phi.alt_j \( x \)$ 给出，我们再次采用老派约定纳入偏置，包括一个常数特征 $phi.alt_0 \( x \) equiv 1$，使偏置向量由 $W_(i 0) equiv b_i$ 给出。注意由于这里我们不是特别讨论神经网络，没有神经元指标或层指标。相反，这个方程中 $delta$ 是#emph[样本指标]，遍历数据集 $delta in cal(D)$ 中的 $N_(cal(D))$ 个样本；$i$ 是#emph[向量指标]，遍历模型输出 $z_i$ 的 $n_("输出")$ 个向量分量；$j$ 是#emph[特征指标]，遍历 $\( n_f + 1 \)$ 个不同特征。这个设置中，特征函数 $phi.alt_j \( x \)$ 在输入样本 $x$ 上计算，权重矩阵 $W_(i j)$ 决定第 $j$ 个特征对输出第 $i$ 个分量的影响。传统上，特征函数 $phi.alt_j \( x \)$ 常被#emph[设计]成使线性模型在优化即#emph[线性回归]后对所需任务工作良好。

为超越这个线性范式，让我们稍微#emph[变形]它，得到#strong[非线性模型]：

$ z_i \( x_delta \; theta \) = sum_(j = 0)^(n_f) W_(i j) phi.alt_j \( x_delta \) + epsilon.alt / 2 sum_(j_1 \, j_2 = 0)^(n_f) W_(i j_1) W_(i j_2) psi_(j_1 j_2) \( x_delta \) + dots.h thin . $<eq:nonlinear-model-def>

这里 $epsilon.alt lt.double 1$ 是控制变形大小的小参数，更重要的是，我们引入了另一组具有#emph[两个]特征指标的特征函数 $psi_(j_1 j_2) \( x \)$，使模型关于其权重非线性。按定义，$psi_(j_1 j_2) \( x \)$ 在特征指标 $j_1 arrow.l.r j_2$ 的交换下对称，因子 $1 \/ 2$ 是由于双重求和的重复计数。出于稍后会说清的原因，我们把 $psi_(j_1 j_2) \( x \)$ 的每个分量称为#strong[元特征函数]，因此有 $\( n_f + 1 \) \( n_f + 2 \) \/ 2$ 个不同元特征函数。

为熟悉这个模型的特征，让我们看给定模型参数 $W_(i j) arrow.r W_(i j) + macron(d) W_(i j)$ 小变化时模型输出如何改变：

$  & z_i \( x_delta \; theta + macron(d) theta \) thin\
= & z_i \( x_delta \; theta \) + sum_(j = 0)^(n_f) macron(d) W_(i j) thin [phi.alt_j \( x_delta \) + epsilon.alt sum_(j_1 = 0)^(n_f) W_(i j_1) psi_(j_1 j) \( x_delta \)] + epsilon.alt / 2 sum_(j_1 \, j_2 = 0)^(n_f) macron(d) W_(i j_1) macron(d) W_(i j_2) psi_(j_1 j_2) \( x_delta \) + dots.h thin\
= & z_i \( x_delta \; theta \) + sum_(j = 0)^(n_f) macron(d) W_(i j) thin phi.alt_(i j)^(upright("E")) \( x_delta \; theta \) + epsilon.alt / 2 sum_(j_1 \, j_2 = 0)^(n_f) macron(d) W_(i j_1) macron(d) W_(i j_2) psi_(j_1 j_2) \( x_delta \) + dots.h thin \, $<eq:quadratic-model-small-step>

其中最后一行我们用#strong[有效特征函数]总结了方括号中的量：

$ phi.alt_(i j)^(upright("E")) \( x_delta \; theta \) equiv frac(d z_i \( x_delta \; theta \), d W_(i j)) = phi.alt_j \( x_delta \) + epsilon.alt sum_(k = 0)^(n_f) W_(i k) psi_(k j) \( x_delta \) thin . $<eq:effective-feature-def>

其效用如下：模型对改变参数的线性响应，就好像它#emph[有效地]有一个特征函数 $phi.alt_(i j)^(upright("E")) \( x_delta \; theta \)$，而该函数本身依赖模型参数值。此外，给定模型参数 $W_(i k) arrow.r W_(i k) + macron(d) W_(i k)$ 小变化时有效特征函数的变化为

$ phi.alt_(i j)^(upright("E")) \( x_delta \; theta + macron(d) theta \) = phi.alt_(i j)^(upright("E")) \( x_delta \; theta \) + epsilon.alt sum_(k = 0)^(n_f) macron(d) W_(i k) thin psi_(k j) \( x_delta \) thin . $<eq:effective-features-small-step>

因此，有效特征 $phi.alt_(i j)^(upright("E")) \( x_delta \; theta \)$ 是#emph[可学习的]，像线性模型一样演化；而对这些有效特征，元特征 $psi_(k j) \( x_delta \)$ 扮演通常由特征扮演的角色。#footnote[元特征 $psi_(k j) \( x_delta \)$ 在有效特征的线性模型中扮演这一角色，解释了我们选择的名字。另注意这个设置中我们假设特征函数 $phi.alt_j \( x \)$ 和元特征函数 $psi_(j_1 j_2) \( x \)$ 都由模型设计者选取，正如先前线性模型的特征函数那样。] 这样，我们可以把非线性模型看作具有层级结构：特征按照 @eq:effective-features-small-step 仿佛由线性模型描述地演化，而模型输出按照 @eq:quadratic-model-small-step 以更复杂的非线性方式演化。

注意我们可以进一步扩展这种层级结构，例如通过用参数三次项变形非线性模型 @eq:nonlinear-model-def，并纳入三指标#emph[元-元特征函数]，类似地让元特征函数学习。#footnote[这类变形本质上等价于在任意一般模型函数 $z_i \( x_delta \; theta \)$ 的泰勒展开中纳入更多项，其中线性模型是基础模型，而非线性模型 @eq:nonlinear-model-def 给出展开的第一次改进。] 然而，由于二次项已足以提供表征学习的最小模型——正如非零 dNTK 足以在 MLP 中诱导非平凡表征学习——从现在起我们将显式把模型 @eq:nonlinear-model-def 截断在二次阶，得到#strong[二次模型]。#footnote[在 $1 \/ n$ 展开的领头阶，有限宽网络不能自洽地由截断二次模型描述；相反它们落入一类#emph[三次模型]，具有演化的元特征函数。这是这类有限宽网络成为#emph[非最小]表征学习者的方式之一，也是在进入更复杂有限宽网络及其动态 dNTK 分析前先讨论二次模型的主要原因。]

为理解这个模型中表征学习如何工作，我们应在给定训练集 $cal(A)$ 下寻找权重 $W_(i j)^star.op$ 的最优值。镜像先前对线性模型所做的，让我们最小化 MSE 损失；对二次模型它由

$ cal(L)_(cal(A)) \( theta \) & = 1 / 2 sum_(tilde(alpha) in cal(A)) sum_(i = 1)^(n_("输出")) #scale(x: 180%, y: 180%)[\[] y_(i \; tilde(alpha)) - z_i \( x_(tilde(alpha)) \; theta \) #scale(x: 180%, y: 180%)[\]]^2\
 & = 1 / 2 sum_(tilde(alpha) in cal(A)) sum_(i = 1)^(n_("输出")) [y_(i \; tilde(alpha)) - sum_(j = 0)^(n_f) W_(i j) thin phi.alt_j \( x_(tilde(alpha)) \) - epsilon.alt / 2 sum_(j_1 \, j_2 = 0)^(n_f) W_(i j_1) W_(i j_2) psi_(j_1 j_2) \( x_(tilde(alpha)) \)]^2 thin . $<eq:quadratic-regression>

给出。用这种二次模型 @eq:nonlinear-model-def 作监督学习没有特定名称，但如果有，我们大概都会同意它应叫#strong[二次回归]。不过，与线性回归中 MSE 损失 @eq:linear-regression 关于模型参数是二次的不同，二次回归中损失关于参数是#emph[四次]的，一般不能给出解析解。尽管如此，我们可以通过按小参数 $epsilon.alt$ 展开微扰地求二次回归问题的解，此时回归是#emph[近线性的]。

==== 近线性二次回归
<nearly-linear-quadratic-regression>
对损失 $cal(L)_(cal(A))$（@eq:quadratic-regression）关于模型参数 $W_(i j_0)$ 求导并设为零，我们得到

$ 0 = sum_(tilde(alpha)) phi.alt_(i j_0)^(upright("E")) \( x_(tilde(alpha)) \; theta^star.op \) [z_i \( x_(tilde(alpha)) \; theta^star.op \) - y_(i \; tilde(alpha))] thin \, $<eq:quadratic-optimization-implict-features>

清楚表明有效特征 @eq:effective-feature-def 给出模型的线性响应。接下来代入二次模型 @eq:linear-model-def-reprint 和有效特征函数 @eq:effective-feature-def 并整理，我们得到

$  & sum_(tilde(alpha) in cal(A)) #h(-0.17em) {sum_(j_1 = 0)^(n_f) W_(i j_1)^star.op phi.alt_(j_1) \( x_(tilde(alpha)) \) phi.alt_(j_0) \( x_(tilde(alpha)) \) + epsilon.alt #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(j_1 \, j_2 = 0)^(n_f) #h(-0.17em) #h(-0.17em) W_(i j_1)^star.op W_(i j_2)^star.op #h(-0.17em) [phi.alt_(j_1) \( x_(tilde(alpha)) \) psi_(j_2 j_0) \( x_(tilde(alpha)) \) #h(-0.17em) + 1 / 2 psi_(j_1 j_2) \( x_(tilde(alpha)) \) phi.alt_(j_0) \( x_(tilde(alpha)) \)]} thin\
= & sum_(tilde(alpha) in cal(A)) y_(i \; tilde(alpha)) [phi.alt_(j_0) \( x_(tilde(alpha)) \) + epsilon.alt sum_(j_1 = 0)^(n_f) W_(i j_1)^star.op psi_(j_1 j_0) \( x_(tilde(alpha)) \)] + O #h(-0.17em) (epsilon.alt^2) thin . $<eq:nonlinear-model-implicit-expression>

这个表达式包含我们在线性回归 @eq:linear-model-implicit-expression 中看到的两个项，以及三个正比于元特征 $psi_(j_1 j_2) \( x \)$ 的额外项。此外我们截断了 $O #h(-0.17em) (epsilon.alt^2)$ 项，因为假设 $epsilon.alt$ 是参数上小的。重要的是，我们清楚看到方程整体非线性，有两个关于权重的二次项。用物理学语言，线性回归的线性方程是#emph[自由的]且可精确求解，而二次回归的非线性方程是#emph[相互作用的]。由于 $epsilon.alt$ 乘在所有与二次回归关联的新项上，非线性项都小，因此 @eq:nonlinear-model-implicit-expression 展现#emph[弱相互作用]动力学。这意味着我们可以通过微扰论系统地解这个非线性方程。

考虑到这一点，让我们把最优权重矩阵分解为自由线性部分和相互作用非线性部分：

$ W_(i j)^star.op equiv W_(i j)^(upright("F")) + W_(i j)^(upright("I")) thin \, $<eq:quadratic-optimization-decomposition-parameters>

其想法是自由部分 $W_(i j)^(upright("F"))$ 将解自由线性回归方程 @eq:linear-model-implicit-expression，而相互作用部分 $W_(i j)^(upright("I"))$ 将解代入 $W_(i j)^(upright("F"))$ 的解后剩余的线性化方程。鉴于二次回归问题 @eq:nonlinear-model-implicit-expression 在 $epsilon.alt arrow.r 0$ 极限下变成线性回归问题 @eq:linear-model-implicit-expression，我们自然预期最优权重的相互作用部分应正比于小参数 $W_(i j)^(upright("I")) = O #h(-0.17em) (epsilon.alt)$。

让我们在当前语境下快速回顾 @subsec:linear-models 中线性回归的#strong[直接优化]解：定义 $\( n_f + 1 \)$ 乘 $\( n_f + 1 \)$ 对称矩阵 @eq:no-good-matrix-name

$ M_(j_1 j_2) equiv sum_(tilde(alpha) in cal(A)) phi.alt_(j_1) #h(-0.17em) \( x_(tilde(alpha)) \) thin phi.alt_(j_2) #h(-0.17em) \( x_(tilde(alpha)) \) thin \, $<eq:no-good-matrix-name-reprint>

二次回归问题 @eq:nonlinear-model-implicit-expression 的线性部分可以写成

$ sum_(j_1 = 0)^(n_f) W_(i j_1)^(upright("F")) M_(j_1 j_0) = sum_(tilde(alpha) in cal(A)) y_(i \; tilde(alpha)) phi.alt_(j_0) \( x_(tilde(alpha)) \) thin \, $

它可以通过乘以逆 $\( M^(- 1) \)_(j_0 j)$ 求解：

$ W_(i j)^(upright("F")) = sum_(j_0 = 0)^(n_f) sum_(tilde(alpha) in cal(A)) y_(i \; tilde(alpha)) phi.alt_(j_0) \( x_(tilde(alpha)) \) (M^(- 1))_(j_0 j) thin . $<eq:linear-regression-optimal-reprint>

回忆若处于特征多于训练样本 $\( n_f + 1 \) > N_(cal(A))$ 的#emph[过参数化]区域，逆 $\( M^(- 1) \)_(j_0 j)$ 不唯一存在，但我们可以用正则化技巧 @eq:inverse-of-M-regularized 挑出特定逆。往后，我们假设处于这个过参数化区域且逆以此方式选取。

接下来，把分解 @eq:quadratic-optimization-decomposition-parameters 代入方程 @eq:nonlinear-model-implicit-expression，收集 $epsilon.alt$ 阶项，并记住 $W_(i j)^(upright("I")) = O #h(-0.17em) (epsilon.alt)$，我们对线性化相互作用动力学求得

$ sum_(j_1 = 0)^(n_f) W_(i j_1)^(upright("I")) M_(j_1 j_0) = & epsilon.alt sum_(j_1 = 0)^(n_f) W_(i j_1)^(upright("F")) sum_(tilde(alpha) in cal(A)) y_(i \; tilde(alpha)) psi_(j_1 j_0) \( x_(tilde(alpha)) \) - epsilon.alt sum_(j_1 \, j_2 = 0)^(n_f) W_(i j_1)^(upright("F")) W_(i j_2)^(upright("F")) sum_(tilde(alpha) in cal(A)) phi.alt_(j_1) \( x_(tilde(alpha)) \) psi_(j_2 j_0) \( x_(tilde(alpha)) \) thin\
 & - epsilon.alt / 2 sum_(j_1 \, j_2 = 0)^(n_f) W_(i j_1)^(upright("F")) W_(i j_2)^(upright("F")) sum_(tilde(alpha) in cal(A)) phi.alt_(j_0) \( x_(tilde(alpha)) \) psi_(j_1 j_2) \( x_(tilde(alpha)) \) + O #h(-0.17em) (epsilon.alt^2) thin . $

这里右边前两项实际上相互抵消，因为自由解满足

$ sum_(j = 0)^(n_f) W_(i j)^(upright("F")) phi.alt_j \( x_(tilde(alpha)) \) = y_(i \; tilde(alpha)) thin \, $<eq:one-nice-property-of-free-solution>

即对过参数化模型，优化模型的线性部分能正确预测所有训练集样本。#footnote[这在 @subsec:kernel-methods 中详细展示。注意对#emph[欠参数化]模型，解仍可分析，但细节会不同。我们这里聚焦过参数化模型，因为 #emph[（i）] 深度学习模型通常过参数化；#emph[（ii）] 我们怀疑我们模型展现的表征学习类型在那个区域最有用。我们将在尾声 @epi:overparameterization 中更多阐述这一点。] 作此抵消后，我们可以乘以逆 $\( M^(- 1) \)_(j_0 j)$ 找到解：

$ W_(i j)^(upright("I")) = - epsilon.alt / 2 sum_(j_1 \, j_2 \, j_3 = 0)^(n_f) W_(i j_1)^(upright("F")) W_(i j_2)^(upright("F")) sum_(tilde(alpha) in cal(A)) [psi_(j_1 j_2) \( x_(tilde(alpha)) \) phi.alt_(j_3) \( x_(tilde(alpha)) \)] (M^(- 1))_(j_3 j) + O #h(-0.17em) (epsilon.alt^2) thin . $<eq:nearly-linear-regression-optimal>

特别地，自由解 @eq:linear-regression-optimal-reprint 与相互作用解 @eq:nearly-linear-regression-optimal 一起，把非线性优化问题 @eq:nonlinear-model-implicit-expression 解到 $epsilon.alt$ 阶。#footnote[实践中作近线性二次回归时，最有意义的做法大概是先求最优线性参数 $W_(i j)^(upright("F"))$，然后代回 @eq:nearly-linear-regression-optimal 求额外非线性参数 $W_(i j)^(upright("I"))$。]

最后，得到解后，我们可以丢弃训练数据，只存储最优参数 $W_(i j)^star.op = W_(i j)^(upright("F")) + W_(i j)^(upright("I"))$，对新测试输入 $x_(dot(beta))$ 作预测：

$ z_i \( x_(dot(beta)) \; theta^star.op \) = & sum_(j = 0)^(n_f) W_(i j)^star.op phi.alt_j \( x_(dot(beta)) \) + epsilon.alt / 2 sum_(j_1 \, j_2 = 0)^(n_f) W_(i j_1)^star.op W_(i j_2)^star.op psi_(j_1 j_2) \( x_(dot(beta)) \) thin\
= & sum_(j = 0)^(n_f) W_(i j)^(upright("F")) phi.alt_j \( x_(dot(beta)) \) + sum_(j = 0)^(n_f) W_(i j)^(upright("I")) phi.alt_j \( x_(dot(beta)) \) + epsilon.alt / 2 sum_(j_1 \, j_2 = 0)^(n_f) W_(i j_1)^(upright("F")) W_(i j_2)^(upright("F")) psi_(j_1 j_2) \( x_(dot(beta)) \) + O #h(-0.17em) (epsilon.alt^2) thin\
= & 1 / 2 sum_(j = 0)^(n_f) W_(i j)^star.op [phi.alt_j \( x_(dot(beta)) \) + phi.alt_(i j)^(upright("E")) \( x_(dot(beta)) \; theta^star.op \)] + O #h(-0.17em) (epsilon.alt^2) thin . $<eq:nearly-kernel-prediction-nearly-kernel-methods-before-duality>

这里我们给了两种思考最优输出的方式。第一和第二行，我们只是把二次模型 @eq:nonlinear-model-def 的预测用固定特征 $phi.alt_j \( x_(dot(beta)) \)$ 和固定元特征 $psi_(j_1 j_2) \( x_(dot(beta)) \)$ 表达，这种呈现使非线性显明。重新分组各项并使用定义 @eq:effective-feature-def 后，最后一行我们反而把模型预测写成线性模型形式，其中我们看到这种解释下的特征是固定未学习特征与学习到的有效特征的平均。从这个视角，表征学习是显明的：有效特征 $phi.alt_(i j)^(upright("E")) \( x_(dot(beta)) \; theta^star.op \)$ 通过最优参数依赖于训练数据 $W_(i j)^star.op = W_(i j)^star.op \( x_(tilde(alpha)) \, y_(tilde(alpha)) \)$。

总之，我们的非线性二次模型 @eq:nonlinear-model-def 充当表征学习的最小模型。正如很快将看到的，它捕捉了非零但固定 dNTK 的特征演化机制。

==== #emph[旁白]：线性回归与二次回归的模型比较
<aside-model-comparison-of-linear-regression-and-quadratic-regression>
在转向二次模型的对偶样本空间描述前，让我们简要作线性回归与二次回归的模型比较。特别地，让我们思考这些模型类的#emph[模型复杂度]。#footnote[关于模型复杂度的进一步讨论，直接聚焦过参数化深度学习模型，见尾声 @epi:overparameterization。]

对线性回归和二次回归，模型参数数量都由组合权重矩阵 $W_(i j)$ 的元素数给出：

$ P equiv n_("输出") times \( n_f + 1 \) thin . $<eq:parameters-in-linear-model>

由于在固定且相等参数数量下两个模型都完全记住同一训练集，我们显然不能朴素地用奥卡姆剃刀启发（@subsec:bayesian-model-comparison）作模型比较。这使我们的模型比较有些微妙。

一方面，从某种意义说二次模型更复杂，因为它每个参数计算多得多输入的函数。具体地，按每个参数计，我们需要为二次模型指定比线性模型多得多的底层函数：即我们需要

$ \( n_f + 1 \) + [1 / 2 \( n_f + 1 \) \( n_f + 2 \)] = O #h(-0.17em) (P^2) thin $<eq:quadratic-model-feature-to-parameters>

个数来指定 $phi.alt_j \( x \)$ #emph[和] $psi_(j_1 j_2) \( x \)$，而只需要#emph[仅仅]

$ \( n_f + 1 \) = O #h(-0.17em) (P) thin $<eq:linear-model-feature-to-parameters>

个数来指定 $phi.alt_j \( x \)$。特别地，模型函数的计数由元特征函数 $psi_(j_1 j_2) \( x \)$ 主导。因此这类复杂度并不真正由模型参数计数 $P$ 捕捉；相反它体现在模型结构中，即增加了元特征函数 $psi_(j_1 j_2) \( x \)$。

另一方面，我们可以把这些额外元特征函数解释为根据显式表征学习归纳偏置#emph[约束]二次模型。#footnote[类似地，我们可能朴素地认为向损失加入形如 $sum_(mu = 1)^P a_mu theta_mu^2$ 的#emph[正则化]项，因为额外结构而使模型更复杂，尽管它是众所周知的过拟合补救。相反，可能更好地把这个正则化项看作对优化模型参数平方范数的#emph[约束]归纳偏置。] <footnote:regularization-again> 特别地，这个额外结构用 $O #h(-0.17em) (epsilon.alt)$ 个调校的 $W_(i j)^(upright("I"))$ 修改线性模型解 @eq:linear-regression-optimal-reprint，受在任何学习发生前定义的 $O #h(-0.17em) (P^2)$ 个元特征约束。假设这些元特征函数是#emph[有用的]，我们可能预期二次模型过拟合更少、泛化更好。#footnote[有趣的是，对二次模型，#emph[有效特征函数] @eq:effective-feature-def 的数量实际上与模型参数数量相同：$n_("输出") times \( n_f + 1 \) = P$。由于元特征函数只通过这些有效特征进入模型预测（参见 @eq:nearly-kernel-prediction-nearly-kernel-methods-before-duality），这进一步强调，尽管模型结构增加，实际上并没有 $O #h(-0.17em) (P^2)$ 个独立自由度可用于拟合训练数据。] （事实上，这正是引入它们的全部意义。）

后一点值得再讨论一下。过拟合的一个典型特征，是参数被极其#strong[精细调校]；这些调校在某种意义上是#emph[不自然的]，因为它们可以来自过参数化模型提供的极端灵活性，使模型#emph[精确]穿过所有训练点，却对测试预测极为不利。#footnote[这通常用线性回归的多项式基特征函数来说明，有时称为#emph[多项式回归]。此时考虑标量输入 $x$ 的标量函数 $f \( x \)$ 的线性模型：

$ z \( x_delta \; theta \) = sum_(j = 0)^(n_f) w_j phi.alt_j \( x_delta \) equiv w_0 + w_1 x_delta + w_2 x_delta^2 + dots.h + w_(n_f) x_delta^(n_f) thin . $

如果数据中有任何噪声，当模型过参数化 $n_f + 1 > N_(cal(A))$ 时，这个一维函数的图像会作 $tilde.op n_f$ 次剧烈转折以穿过 $N_(cal(A))$ 个训练点。（如果目标函数是带噪声的简单线性函数，即 $f \( x \) = a x + b + epsilon$，其中 $epsilon$ 是方差 $sigma_epsilon^2 lt.double 1$ 小的零均值高斯噪声，这尤其令人联想。）为作这些转折，由 @eq:linear-regression-optimal-reprint 计算的最优系数 $w_j^star.op$ 会被精细调到许多有效数字。模型参数中这类精细调校问题表明模型不自然或错误；事实上，这个问题在高能理论物理中的类比称为#emph[自然性]（参见例如 \[68\] 的非技术讨论）。] 向参数范数加入正则化项——即我们刚在脚注 @footnote:regularization-again 中讨论的那个——对抗这种调校：优化问题上的额外约束把参数范数推向零，有效促进参数稀疏性。这里我们看到，由于对最优权重的非线性贡献 $W_(i j)^(upright("I"))$ 被固定为小，$O #h(-0.17em) (epsilon.alt)$，它加入的约束——如果有用——可以对抗线性解 $W_(i j)^(upright("F"))$ 中可能出现的任何精细调校，并导致更好泛化。

=== 近核方法
<subsec:nearly-kernel-methods>
既然我们对非线性模型相对于线性模型的潜在优势有了更多参数空间直觉，现在让我们发展二次回归的#emph[对偶]样本空间描述，其中 dNTK 的二次模型类比自然出现。

从预测公式 @eq:nearly-kernel-prediction-nearly-kernel-methods-before-duality 第二行的表达式开始，代入自由解 @eq:linear-regression-optimal-reprint 和相互作用解 @eq:nearly-linear-regression-optimal，我们得到

$ z_i \( x_(dot(beta)) \; theta^star.op \) = & sum_(tilde(alpha) in cal(A)) y_(i \; tilde(alpha)) [sum_(j_1 \, j_2 = 0)^(n_f) phi.alt_(j_1) \( x_(tilde(alpha)) \) (M^(- 1))_(j_1 j_2) phi.alt_(j_2) \( x_(dot(beta)) \)] thin\
 & + epsilon.alt / 2 sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) y_(i \; tilde(alpha)_1) y_(i \; tilde(alpha)_2) sum_(j_1 \, j_2 \, j_3 \, j_4 = 0)^(n_f) phi.alt_(j_1) \( x_(tilde(alpha)_1) \) (M^(- 1))_(j_1 j_3) phi.alt_(j_2) \( x_(tilde(alpha)_2) \) (M^(- 1))_(j_2 j_4) thin\
 & quad quad thin times #h(-0.17em) [psi_(j_3 j_4) \( x_(dot(beta)) \) - #h(-0.17em) #h(-0.17em) sum_(tilde(alpha) in cal(A)) psi_(j_3 j_4) \( x_(tilde(alpha)) \) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(j_5 \, j_6 = 0)^(n_f) #h(-0.17em) #h(-0.17em) phi.alt_(j_5) \( x_(tilde(alpha)) \) (M^(- 1))_(j_5 j_6) #h(-0.17em) #h(-0.17em) phi.alt_(j_6) \( x_(dot(beta)) \)] + O #h(-0.17em) (epsilon.alt^2) thin . $<eq:nearly-linear-regression-optimal-cleaner>

为简化这个表达式，回忆我们在讨论#emph[核方法]时导出的公式 @eq:kernel-trick-result：

$ sum_(j_1 \, j_2 = 0)^(n_f) phi.alt_(j_1) \( x_(tilde(alpha)) \) (M^(- 1))_(j_1 j_2) phi.alt_(j_2) \( x_(dot(beta)) \) = k_(dot(beta) tilde(alpha)_1) tilde(k)^(tilde(alpha)_1 tilde(alpha)) thin \, $<eq:kernel-trick-result-reprint>

其中#emph[核]在 @eq:kernel-with-features 中定义为

$ k_(delta_1 delta_2) equiv k #h(-0.17em) (x_(delta_1) \, x_(delta_2)) equiv sum_(j = 0)^(n_f) phi.alt_j #h(-0.17em) (x_(delta_1)) phi.alt_j #h(-0.17em) (x_(delta_2)) thin \, $<eq:kernel-with-features-reprint>

它提供特征空间中两个输入 $x_(i \; delta_1)$ 和 $x_(i \; delta_2)$ 之间相似度的度量。把这个公式 @eq:kernel-trick-result-reprint 代回二次回归预测公式 @eq:nearly-linear-regression-optimal-cleaner，我们得到

$ z_i \( x_(dot(beta)) \; theta^star.op \) = & sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) k_(dot(beta) tilde(alpha)_1) tilde(k)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) thin\
 & + epsilon.alt / 2 sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) y_(i \; tilde(alpha)_1) y_(i \; tilde(alpha)_2) sum_(j_1 \, j_2 \, j_3 \, j_4 = 0)^(n_f) phi.alt_(j_1) \( x_(tilde(alpha)_1) \) (M^(- 1))_(j_1 j_3) phi.alt_(j_2) \( x_(tilde(alpha)_2) \) (M^(- 1))_(j_2 j_4) thin\
 & quad quad quad quad quad quad quad quad times [psi_(j_3 j_4) \( x_(dot(beta)) \) - sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) k_(dot(beta) tilde(alpha)_1) tilde(k)^(tilde(alpha)_1 tilde(alpha)_2) psi_(j_3 j_4) \( x_(tilde(alpha)_2) \)] + O #h(-0.17em) (epsilon.alt^2) thin \, $<eq:nearly-linear-regression-optimal-cleanerer>

它已经开始看起来好一点了。

为进一步简化这个表达式，我们需要理解如下形式的对象：

$ sum_(j_1 \, j_2 \, j_3 \, j_4 = 0)^(n_f) epsilon.alt thin phi.alt_(j_1) \( x_(tilde(alpha)_1) \) (M^(- 1))_(j_1 j_3) phi.alt_(j_2) \( x_(tilde(alpha)_2) \) (M^(- 1))_(j_2 j_4) psi_(j_3 j_4) \( x_delta \) thin . $

从我们推导核方法公式 @eq:kernel-trick-result-reprint 所采取的步骤 @eq:kernel-trick 中汲取灵感，让我们用两个训练集核作用在这个对象上：

$  & sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) [sum_(j_1 \, j_2 \, j_3 \, j_4 = 0)^(n_f) epsilon.alt thin phi.alt_(j_1) \( x_(tilde(alpha)_1) \) (M^(- 1))_(j_1 j_3) phi.alt_(j_2) \( x_(tilde(alpha)_2) \) (M^(- 1))_(j_2 j_4) psi_(j_3 j_4) \( x_delta \)] tilde(k)_(tilde(alpha)_1 tilde(alpha)_3) tilde(k)_(tilde(alpha)_2 tilde(alpha)_4) thin\
= & sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) sum_(j_1 \, dots.h \, j_6 = 0)^(n_f) epsilon.alt thin phi.alt_(j_1) \( x_(tilde(alpha)_1) \) (M^(- 1))_(j_1 j_3) phi.alt_(j_2) \( x_(tilde(alpha)_2) \) (M^(- 1))_(j_2 j_4) thin\
 & quad quad times psi_(j_3 j_4) \( x_delta \) phi.alt_(j_5) \( x_(tilde(alpha)_1) \) phi.alt_(j_5) \( x_(tilde(alpha)_3) \) phi.alt_(j_6) \( x_(tilde(alpha)_2) \) phi.alt_(j_6) \( x_(tilde(alpha)_4) \) thin\
= & sum_(j_1 \, dots.h \, j_6 = 0)^(n_f) epsilon.alt thin M_(j_1 j_5) (M^(- 1))_(j_1 j_3) M_(j_2 j_6) (M^(- 1))_(j_2 j_4) psi_(j_3 j_4) \( x_delta \) phi.alt_(j_5) \( x_(tilde(alpha)_3) \) phi.alt_(j_6) \( x_(tilde(alpha)_4) \) thin\
= & sum_(j_1 \, j_2 = 0)^(n_f) epsilon.alt thin psi_(j_1 j_2) \( x_delta \) phi.alt_(j_1) \( x_(tilde(alpha)_3) \) phi.alt_(j_2) \( x_(tilde(alpha)_4) \) thin . $<eq:nearly-kernel-trick>

第二行我们用核定义 @eq:kernel-with-features-reprint 把两个核换成特征函数，第三行我们用对称矩阵 $M_(j_1 j_2)$ 的定义 @eq:no-good-matrix-name-reprint 替换两对特征函数，最后一行我们干脆让这些矩阵与其逆相消。

最后这个表达式提示，一个重要且值得定义的对象是

$ mu_(delta_0 delta_1 delta_2) equiv sum_(j_1 \, j_2 = 0)^(n_f) epsilon.alt thin psi_(j_1 j_2) \( x_(delta_0) \) phi.alt_(j_1) \( x_(delta_1) \) phi.alt_(j_2) \( x_(delta_2) \) thin \, $<eq:meta-kernel-definition>

我们称之为#strong[元核]。#footnote[这个对象的另一个名字是#emph[核的微分]，我们可能把它记作 $mu_(delta_0 delta_1 delta_2) arrow.r upright("d") k_(delta_0 delta_1 delta_2)$。这个名-符对突出了我们即将与有限宽网络建立的联系，但在构造更广泛表征学习模型的语境下也许不够一般。] 类似于核方法的核 @eq:kernel-with-features-reprint，元核是参数无关张量，在其最后两个样本指标 $delta_1 arrow.l.r delta_2$ 的交换下对称，并完全由定义模型的固定特征与元特征函数给出。思考 @eq:meta-kernel-definition 的一种方式是：对固定特定输入 $x_(delta_0)$，元核计算另外两个输入 $x_(delta_1)$ 和 $x_(delta_2)$ 之间不同的特征空间内积。另注意由于在元核定义 @eq:meta-kernel-definition 中纳入了小参数 $epsilon.alt$，我们应把 $mu_(delta_0 delta_1 delta_2)$ 也看作参数上小的。

有了这个定义，关系 @eq:nearly-kernel-trick 现在可以简洁地总结为

$  & sum_(j_1 \, j_2 \, j_3 \, j_4 = 0)^(n_f) epsilon.alt thin phi.alt_(j_1) #h(-0.17em) \( x_(tilde(alpha)_1) \) (M^(- 1))_(j_1 j_3) phi.alt_(j_2) \( x_(tilde(alpha)_2) \) (M^(- 1))_(j_2 j_4) psi_(j_3 j_4) \( x_delta \) thin\
= & sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) mu_(delta tilde(alpha)_3 tilde(alpha)_4) tilde(k)^(tilde(alpha)_3 tilde(alpha)_1) tilde(k)^(tilde(alpha)_4 tilde(alpha)_2) thin . $

最后，把这个简单关系代回 @eq:nearly-linear-regression-optimal-cleanerer，我们得到

$ z_i \( x_(dot(beta)) \; theta^star.op \) = & sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) k_(dot(beta) tilde(alpha)_1) tilde(k)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) thin\
 & + 1 / 2 sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) #h(-0.17em) [mu_(dot(beta) tilde(alpha)_1 tilde(alpha)_2) - #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(tilde(alpha)_5 \, tilde(alpha)_6 in cal(A)) k_(dot(beta) tilde(alpha)_5) tilde(k)^(tilde(alpha)_5 tilde(alpha)_6) mu_(tilde(alpha)_6 tilde(alpha)_1 tilde(alpha)_2)] #h(-0.17em) #h(-0.17em) (tilde(k)^(tilde(alpha)_1 tilde(alpha)_3) y_(i \; tilde(alpha)_3)) #h(-0.17em) #h(-0.17em) (tilde(k)^(tilde(alpha)_2 tilde(alpha)_4) y_(i \; tilde(alpha)_4)) thin . $<eq:nearly-linear-regression-optimal-cleanest>

当二次模型的预测这样计算时，我们特此称之为#emph[近核机器]或#strong[近核方法]。#footnote[与核方法不同，这个解实际上依赖学习算法细节。例如，如果我们用#emph[梯度下降]而不是#emph[直接优化] @eq:quadratic-optimization-implict-features 来优化二次回归损失 @eq:quadratic-regression，那么我们会改为得到（对零初始化 $W_(i j) = 0$）

$ z_i \( x_(dot(beta)) \; theta^star.op \) = & sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) k_(dot(beta) tilde(alpha)_1) tilde(k)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) thin\
 & + sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) #h(-0.17em) [mu_(tilde(alpha)_1 dot(beta) tilde(alpha)_2) - #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(tilde(alpha)_5 \, tilde(alpha)_6 in cal(A)) k_(dot(beta) tilde(alpha)_5) tilde(k)^(tilde(alpha)_5 tilde(alpha)_6) mu_(tilde(alpha)_1 tilde(alpha)_6 tilde(alpha)_2)] Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) thin\
 & + sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) #h(-0.17em) [mu_(dot(beta) tilde(alpha)_1 tilde(alpha)_2) - #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(tilde(alpha)_5 \, tilde(alpha)_6 in cal(A)) k_(dot(beta) tilde(alpha)_5) tilde(k)^(tilde(alpha)_5 tilde(alpha)_6) mu_(tilde(alpha)_6 tilde(alpha)_1 tilde(alpha)_2)] Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) thin $<eq:nearly-linear-regression-optimal-with-projectors>

作为近核方法预测公式，其中#emph[算法投影子]由

$ Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) equiv & tilde(k)^(tilde(alpha)_1 tilde(alpha)_3) tilde(k)^(tilde(alpha)_2 tilde(alpha)_4) - sum_(tilde(alpha)_5) tilde(k)^(tilde(alpha)_2 tilde(alpha)_5) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_5 tilde(alpha)_3 tilde(alpha)_4) thin \,\
Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) equiv & tilde(k)^(tilde(alpha)_1 tilde(alpha)_3) tilde(k)^(tilde(alpha)_2 tilde(alpha)_4) - sum_(tilde(alpha)_5) tilde(k)^(tilde(alpha)_2 tilde(alpha)_5) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_5 tilde(alpha)_3 tilde(alpha)_4) + eta / 2 X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) thin \, $

给出，张量 $X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4)$ 隐式满足

$ sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) X_(upright("II"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) (tilde(k)_(tilde(alpha)_3 tilde(alpha)_5) delta_(tilde(alpha)_4 tilde(alpha)_6) + delta_(tilde(alpha)_3 tilde(alpha)_5) tilde(k)_(tilde(alpha)_4 tilde(alpha)_6) - eta tilde(k)_(tilde(alpha)_3 tilde(alpha)_5) tilde(k)_(tilde(alpha)_4 tilde(alpha)_6)) = delta_(med tilde(alpha)_5)^(tilde(alpha)_1) delta_(med tilde(alpha)_6)^(tilde(alpha)_2) thin \, $<eq:implicit-X-tensor-nearly-kernel-version>

全局学习率为 $eta$。遍历 @subsec:real-GD-at-finite-width 后，这个梯度下降解的来源应清楚。这种#emph[算法依赖]对非线性过参数化模型是预期的，也是有限宽网络的重要特征。不过本节余下部分我们将继续分析直接优化公式 @eq:nearly-linear-regression-optimal-cleanest，取 $Z_(upright("A"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) = 0$ 和 $Z_(upright("B"))^(tilde(alpha)_1 tilde(alpha)_2 tilde(alpha)_3 tilde(alpha)_4) = tilde(k)^(tilde(alpha)_1 tilde(alpha)_3) tilde(k)^(tilde(alpha)_2 tilde(alpha)_4) \/ 2$。] <footnote:algo-dependence-quadratic-regression>

类似线性模型，我们再次有两种方式思考非线性二次模型预测的解：一方面，我们可以用最优参数 @eq:linear-regression-optimal-reprint 和 @eq:nearly-linear-regression-optimal 作预测 @eq:nearly-kernel-prediction-nearly-kernel-methods-before-duality；另一方面，我们可以用公式 @eq:nearly-linear-regression-optimal-cleanest 作#emph[近核预测]，其中特征、元特征和模型参数都不出现。也就是说，我们成功地把特征空间量 $phi.alt_j \( x \)$、$psi_(j_1 j_2) \( x \)$ 和 $W_(i j)^star.op$ 换成了样本空间量 $k_(delta tilde(alpha))$、$mu_(delta_0 tilde(alpha)_1 tilde(alpha)_2)$ 和 $y_(i \; tilde(alpha))$。正如先前核方法情形，这成立是因为在预测公式 @eq:nearly-kernel-prediction-nearly-kernel-methods-before-duality 中所有特征指标都被收缩，因此结果中只出现形如 $k_(delta tilde(alpha))$ 和 $mu_(delta_0 tilde(alpha)_1 tilde(alpha)_2)$ 的组合，而不出现特征或元特征本身的值。#footnote[正如我们在 @ch:NTHb 脚注 @footnote:kernel-vs-feature-functions 中对核方法的讨论，某些情形下我们预期指定和计算元核 $mu_(delta_0 delta_1 delta_2)$ 比指定和计算元特征函数 $psi_(j_1 j_2) \( x \)$ 简单得多。虽然凭空挑出这些似乎困难，也许有其他受启发的、不要求神经网络底层描述的方式来确定这些函数。确定一般三输入函数 $mu \( x_(delta_0) \, x_(delta_1) \, x_(delta_2) \) equiv mu_(delta_0 delta_1 delta_2)$ 成为元核的充分必要条件会很有趣。] 这种微观特征空间描述与宏观样本空间描述之间的对偶，是 @sec:ET-approach 中讨论的有效理论方法的另一实现；在 @ch:eot 讨论有限宽网络动力学后，我们将在尾声 @epi:overparameterization 中更广泛地回到并评论这种对偶。

最后，正如先前对核方法所见，近核预测通过与前见样本直接比较计算。此时，它有一个正比于 $y_(i \; tilde(alpha)_2)$ 的关于真实输出线性的部分，还有一个正比于 $y_(i \; tilde(alpha)_1) y_(i \; tilde(alpha)_2)$ 的关于不同训练样本真实输出二次的新部分。这样，近核方法也是#emph[基于记忆]的方法，涉及记住整个训练集。

==== 训练后核预测
<trained-kernel-prediction>
尽管这些近核方法是#emph[非常接近]核方法的，由于参数之间相互作用的存在，它们之间有真正的定性差异。在 @subsec:nonlinear-models 描述的特征空间图景中，这种差异体现在有效特征 $phi.alt_(i j)^(upright("E")) \( x \, theta \)$ 的非平凡特征学习上，如二次模型预测公式 @eq:nearly-kernel-prediction-nearly-kernel-methods-before-duality 最后一行所表达。为从对偶样本空间图景更好理解这一点，让我们类似地定义#strong[有效核]

$ k_(i i \; delta_1 delta_2)^(upright("E")) \( theta \) equiv & sum_(j = 0)^(n_f) phi.alt_(i j)^(upright("E")) \( x_(delta_1) \; theta \) thin phi.alt_(i j)^(upright("E")) \( x_(delta_2) \; theta \) thin \, $<eq:effective-kernel-def>

它用我们的有效特征 @eq:effective-feature-def 度量两个输入 $x_(delta_1)$ 和 $x_(delta_2)$ 之间依赖参数的相似度。有趣的是，我们看到模型实际上为每个输出分量 $i$ 给出不同有效核。#footnote[这里在有效核下标中使用两个 $i$ 表示输出分量只是我们的约定；稍后在稍不那么最小的模型 @eq:stochastic-kernel-ntk-parameter-dependent 中我们会要求具有非对角分量的版本。] 让我们通过计算训练结束时的有效核来稍微更好理解这一点：

$ k_(i i \; delta_1 delta_2)^(upright("E")) \( theta^star.op \) equiv & sum_(j = 0)^(n_f) phi.alt_(i j)^(upright("E")) \( x_(delta_1) \; theta^star.op \) thin phi.alt_(i j)^(upright("E")) \( x_(delta_2) \; theta^star.op \) thin\
= & sum_(j = 0)^(n_f) phi.alt_j \( x_(delta_1) \) thin phi.alt_j \( x_(delta_2) \) + #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(j_1 \, j_2 = 0)^(n_f) #h(-0.17em) #h(-0.17em) #h(-0.17em) W_(i j_1)^(upright("F")) [psi_(j_1 j_2) \( x_(delta_1) \) phi.alt_(j_2) \( x_(delta_2) \) + psi_(j_1 j_2) \( x_(delta_2) \) phi.alt_(j_2) \( x_(delta_1) \)] + O #h(-0.17em) (epsilon.alt^2) thin\
= & k_(delta_1 delta_2) + sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) \( mu_(delta_1 delta_2 tilde(alpha)_1) + mu_(delta_2 delta_1 tilde(alpha)_1) \) tilde(k)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) + O #h(-0.17em) (epsilon.alt^2) thin . $<eq:evolving-kernel-methods-kernel>

为得到最后一行，我们代入自由解 @eq:linear-regression-optimal-reprint，然后暗中使用如下关系

$ phi.alt_(j_0) \( x_(tilde(alpha)) \) (M^(- 1))_(j_0 j_1) psi_(j_1 j_2) \( x_(delta_1) \) phi.alt_(j_2) \( x_(delta_2) \) = sum_(tilde(alpha)_1 in cal(A)) mu_(delta_1 delta_2 tilde(alpha)_1) tilde(k)^(tilde(alpha)_1 tilde(alpha)) thin \, $

它可以用类似于 @eq:kernel-trick 和 @eq:nearly-kernel-trick 中操作的推导得到。#footnote[注意如果我们改用梯度下降优化二次回归损失 @eq:quadratic-regression，那么训练结束时的有效核 $k_(i i \; delta_1 delta_2)^(upright("E")) \( theta^star.op \)$ 会比上面直接优化的表达式 @eq:evolving-kernel-methods-kernel 有不同形式，参见脚注 @footnote:algo-dependence-quadratic-regression 的讨论。] 这里在 @eq:evolving-kernel-methods-kernel 我们看到有效核从核发生移动，包括正比于元核的贡献以及真实训练输出 $y_(i \; tilde(alpha))$；这正是赋予有效核输出分量依赖的原因。

最后，再定义一个核：

$ k_(i i \; delta_1 delta_2)^sharp equiv 1 / 2 [k_(delta_1 delta_2) + k_(i i \; delta_1 delta_2)^(upright("E")) \( theta^star.op \)] thin . $<eq:learned-unlearned-kernels-averaged>

这个#strong[训练后核]在来自线性模型的简单核方法核与学习到的近核方法有效核之间取平均。按通常方式定义在训练集上求值的训练后核子矩阵的逆

$ sum_(tilde(alpha)_2 in cal(A)) tilde(k^sharp)_(i i)^(tilde(alpha)_1 tilde(alpha)_2) tilde(k^sharp)_(i i \; tilde(alpha)_2 tilde(alpha)_3) = delta_(med tilde(alpha)_3)^(tilde(alpha)_1) thin \, $

这个最终表述的效用在于，近核预测公式 @eq:nearly-linear-regression-optimal-cleanest 现在可以压缩为

$ z_i \( x_(dot(beta)) \; theta^star.op \) = sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) k_(i i \; dot(beta) tilde(alpha)_1)^sharp tilde(k^sharp)_(i i)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) + O #h(-0.17em) (epsilon.alt^2) thin \, $<eqtrained-kernel-prediction>

它采取#emph[核预测]形式，但好处是非平凡特征演化被纳入训练后核中。#footnote[为验证公式，使用训练后核定义 @eq:learned-unlearned-kernels-averaged，然后用 Schwinger-Dyson 方程 @eq:stochastic-metric-inversion 按有效核展开以计算矩阵逆。结果应与近核预测公式 @eq:nearly-linear-regression-optimal-cleanest 一致。] 这就是表征学习在近核方法中显现自身的方式。

最后注意，在我们表征学习的最小模型中，$n_("输出")$ 个不同输出分量之间没有#emph[连线]或混合：虽然预测 $z_i \( x_(dot(beta)) \; theta^star.op \)$ 关于真实输出 $y_(i \; tilde(alpha))$ 是二次的——最容易在 @eq:nearly-linear-regression-optimal-cleanest 中看到——它仍只涉及第 $i$ 个分量。从#strong[训练后核预测] @eqtrained-kernel-prediction 的视角，每个输出分量 $i$ 都有一个与之预测相关的#emph[不同]训练后核，但第 $i$ 个预测从不依赖满足 $i' eq.not i$ 的其他真实输出分量 $y_(i' \; tilde(alpha))$。

不过，这种无连线是我们有意设计的；这个表征学习模型真正意在#emph[最小]。为使输出分量混合，我们必须稍微推广二次模型。接下来在解释如何用近核方法框架描述有限宽网络时我们就这样做。

=== 作为非线性模型的有限宽网络
<subsec:nonlinear-at-finite>
虽然本节迄今讨论与深度学习框架有些脱节，其中许多内容对你来说仍应相当熟悉。例如，训练结束时有效核公式 @eq:evolving-kernel-methods-kernel 似乎与 NTK 更新 @eq:dNTK-naming 相关，如果我们把元核 $mu_(delta_0 delta_1 delta_2)$ 认同为 dNTK $accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)$，并作出我们在 @subsec:linear-at-infinity 中对核方法核与 NTK 的先前认同。现在让我们使有限宽网络与非线性模型之间的联系更精确。

首先，对神经网络，让我们通过

$ phi.alt_(i \, mu)^(upright("E")) \( x_delta \; theta \) equiv frac(d z_(i \; delta)^(\( L \)), d theta_mu) thin . $<eq:feature-function-stochastic-reprint>

定义有效特征函数 $phi.alt_(i j)^(upright("E")) \( x_delta \; theta \)$（@eq:effective-feature-def）的类比。

注意对无限宽网络的线性模型描述，模型输出的导数是常数，这些特征在整个训练中完全#emph[固定]。相反，对二次模型和有限宽网络，导数 @eq:feature-function-stochastic-reprint 不是常数，因此这些有效特征随模型参数移动而在训练中演化。至于函数逼近器本身，在参数小变化 $theta arrow.r theta + macron(d) theta$ 后，网络输出演化为

$ z_(i \; delta)^(\( L \)) \( theta + macron(d) theta \) & = z_(i \; delta)^(\( L \)) \( theta \) + sum_(mu = 1)^P frac(d z_(i \; delta)^(\( L \)), d theta_mu) macron(d) theta_mu + 1 / 2 sum_(mu \, nu = 1)^P frac(d^2 z_(i \; delta)^(\( L \)), d theta_mu d theta_nu) macron(d) theta_mu macron(d) theta_nu + dots.h thin \,\
 & = z_(i \; delta)^(\( L \)) \( theta \) + sum_(mu = 1)^P phi.alt_(i \, mu)^(upright("E")) \( x_delta \; theta \) thin macron(d) theta_mu + epsilon.alt / 2 sum_(mu \, nu = 1)^P hat(psi)_(i \, mu nu) \( x_delta \) thin macron(d) theta_mu macron(d) theta_nu + dots.h thin \, $<eq:Taylor-expanding-the-finite-width-network-function>

其中我们还通过

$ epsilon.alt hat(psi)_(i \, mu nu) \( x_delta \) equiv frac(d^2 z_(i \; delta)^(\( L \)), d theta_mu d theta_nu) thin . $<eq:nonlinear-feature-function-stochastic>

为神经网络定义了元特征函数 $psi_(j_1 j_2) \( x_delta \)$ 的类比。

对此讨论，我们截断了 @eq:Taylor-expanding-the-finite-width-network-function 中的“$dots.h$”，使输出更新关于参数小变化恰好二次。经此截断，有限宽神经网络的更新 @eq:Taylor-expanding-the-finite-width-network-function 与我们对二次模型小步后发现的更新方程 @eq:quadratic-model-small-step 相同。#footnote[考虑我们二次模型定义 @eq:nonlinear-model-def，我们已把小区参数 $epsilon.alt$ 纳入认同。对 MLP，这个参数将由架构自动设定，等于有效理论截断，即网络深宽比：$epsilon.alt equiv L \/ n$。然而对这类有限宽网络，还需要纳入 $epsilon.alt equiv L \/ n$ 阶额外项才能有一致描述，我们很快会解释。]

进一步注意对无限宽网络的线性模型描述，元特征函数 @eq:nonlinear-feature-function-stochastic 恒为零——因为任何线性函数二阶导数为零——因而对动力学没有影响。对二次截断的有限宽网络，这些元特征 @eq:nonlinear-feature-function-stochastic 是参数上小的但不再为零；它们在初始化时被随机采样，然后在训练过程中固定，因此戴上帽子。因此，在二次阶我们把这些元特征函数 $hat(psi)_(i \, mu nu) \( x \)$ 称为#strong[随机元特征]，正如对无限宽网络我们把特征函数称为#emph[随机特征]。

建立了特征空间中的联系后，让我们在对偶样本空间描述中建立类似联系。首先，与有效特征函数 @eq:feature-function-stochastic-reprint 相关的是有效核 $k_(i i \; delta_1 delta_2)^(upright("E")) \( theta \)$（@eq:effective-kernel-def）的类比，定义为

$ k_(i_1 i_2 \; delta_1 delta_2)^(upright("E")) \( theta \) = sum_(mu \, nu) lambda_(mu nu) thin phi.alt_(i_1 \, mu)^(upright("E")) \( x_(delta_1) \; theta \) phi.alt_(i_2 \, nu)^(upright("E")) \( x_(delta_2) \; theta \) = sum_(mu \, nu) lambda_(mu nu) frac(d z_(i_1 \; delta_1)^(\( L \)), d theta_mu) frac(d z_(i_2 \; delta_2)^(\( L \)), d theta_nu) equiv H_(i_1 i_2 \; delta_1 delta_2)^(\( L \)) #h(-0.17em) \( theta \) thin . $<eq:stochastic-kernel-ntk-parameter-dependent>

这里我们用了核的更一般定义 @eq:kernel-with-features-weighted 以纳入学习率张量；由于有效特征 @eq:feature-function-stochastic-reprint 依赖参数，最后等式我们用了 NTK 最一般定义 @eq:NTH-definition，并给它一个 $theta$ 宗量 $H_(i_1 i_2 \; delta_1 delta_2)^(\( L \)) #h(-0.17em) \( theta \)$ 以表明其参数依赖。特别地，如果我们在初始化 $theta = theta \( t = 0 \)$ 处用随机特征

$ hat(phi.alt)_(i \, mu) \( x_delta \) equiv phi.alt_(i \, mu)^(upright("E")) #scale(x: 180%, y: 180%)[\(] x_delta \; theta \( t = 0 \) #scale(x: 180%, y: 180%)[\)] = frac(d z_(i \; delta)^(\( L \)), d theta_mu) #scale(x: 300%, y: 300%)[\|]_(theta = theta \( t = 0 \)) thin \, $<eq:stochastic-feature-at-init-reprint>

计算有效核，我们只会得到初始化时通常的第 $L$ 层随机 NTK @eq:midNTH-definition：

$ hat(k)_(i_1 i_2 \; delta_1 delta_2) equiv k_(i_1 i_2 \; delta_1 delta_2)^(upright("E")) #h(-0.17em) #scale(x: 180%, y: 180%)[\(] theta \( t = 0 \) #scale(x: 180%, y: 180%)[\)] & = sum_(mu \, nu) lambda_(mu nu) thin hat(phi.alt)_(i_1 \, mu) \( x_(delta_1) \) thin hat(phi.alt)_(i_2 \, nu) \( x_(delta_2) \) thin\
 & = sum_(mu \, nu) lambda_(mu nu) (frac(d z_(i_1 \; delta_1)^(\( L \)), d theta_mu) frac(d z_(i_2 \; delta_2)^(\( L \)), d theta_nu)) #scale(x: 300%, y: 300%)[\|]_(theta = theta \( t = 0 \)) #h(-0.17em) #h(-0.17em) equiv hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( L \)) thin . $<eq:stochastic-kernel-ntk-reprint>

对无限宽网络，这个 NTK 在训练中不演化，由初始化时 @eq:feature-function-stochastic 的#emph[随机特征]组成。相反，正如我们在 @sec:dNTK 中所见，对有限宽网络，有效核 @eq:stochastic-kernel-ntk-parameter-dependent 在训练中#emph[确实]演化，就像二次模型的类似有效核 @eq:effective-kernel-def 那样。

最后，类似于二次模型的元核 @eq:meta-kernel-definition，我们可以从随机特征 @eq:stochastic-feature-at-init-reprint 和随机元特征 @eq:nonlinear-feature-function-stochastic 为有限宽网络构造元核：

$ hat(mu)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2) & equiv sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2) med epsilon.alt lambda_(mu_1 nu_1) lambda_(mu_2 nu_2) hat(psi)_(i_0 \, mu_1 mu_2) \( x_(delta_0) \) thin hat(phi.alt)_(i_1 \, nu_1) \( x_(delta_1) \) thin hat(phi.alt)_(i_2 \, nu_2) \( x_(delta_2) \)\
 & = sum_(mu_1 \, nu_1 \,\
mu_2 \, nu_2) lambda_(mu_1 nu_1) lambda_(mu_2 nu_2) (frac(d^2 #h(-0.17em) z_(i_0 \; delta_0)^(\( L \)), d theta_(mu_1) d theta_(mu_2)) frac(d z_(i_1 \; delta_1)^(\( L \)), d theta_(nu_1)) frac(d z_(i_2 \; delta_2)^(\( L \)), d theta_(nu_2))) #scale(x: 300%, y: 300%)[\|]_(theta = theta \( t = 0 \)) equiv accent(upright("d") H, ̂)_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)^(\( L \)) thin \, $<eq:stochastic-meta-kernel-definition>

其中我们稍推广了先前元核定义 @eq:meta-kernel-definition，纳入学习率张量。#footnote[这里稍更一般的元核定义应被理解为类似稍更一般的核定义 @eq:kernel-with-features-weighted。] 这样，我们现在已把随机元核 @eq:stochastic-meta-kernel-definition 认同为第 $L$ 层随机 dNTK @eq:dNTK-definition。

建立了所有这些联系后，我们的最小二次模型与有限宽神经网络之间有三个显著差异。

第一，从随机特征和随机元特征的定义 @eq:stochastic-feature-at-init-reprint 和 @eq:nonlinear-feature-function-stochastic 应清楚，这些函数是随机的而非设计的：它们由神经网络架构细节决定，并依赖初始化时随机采样参数的值。我们可以更一般地把这种具有随机函数 $hat(phi.alt)_j \( x \)$ 和 $hat(psi)_(j_1 j_2) \( x \)$ 的形如 @eq:nonlinear-model-def 的二次模型称为#strong[随机元特征模型]，推广我们在 @subsec:linear-at-infinity 中结合无限宽网络和线性模型讨论的#emph[随机特征模型]概念。

第二，正如我们在 @subsec:nearly-kernel-methods 末尾讨论的，二次模型 @eq:nonlinear-model-def 在作测试集输入近核预测 @eq:nearly-linear-regression-optimal-cleanest 时，不把训练集真实输出的不同分量连在一起。相反，我们很快将在 @subsec:prediction-at-finite-width 中展示有限宽网络预测确实具有这种连线性质。二次模型的这个缺陷其实是我们在构造最小表征学习模型时有意消除额外复杂性的设计。为在二次模型中纳入连线，我们可以稍微推广为

$ z_i \( x_delta \; theta \) = sum_(mu = 1)^P theta_mu hat(phi.alt)_(i \, mu) \( x_delta \) + epsilon.alt / 2 sum_(mu \, nu = 1)^P theta_mu theta_nu hat(psi)_(i \, mu nu) \( x_delta \) thin . $<eq:nonlinear-model-def-less-minimal>

这个稍不那么最小的模型现在允许参数 $theta_mu$ 连接到各种不同输出分量，因为特征函数和元特征函数现在也带有指定输出分量的向量指标。#footnote[注意这些特征函数可能有约束，参见随机特征 @eq:NTK-weight-features 的显式形式。这些约束最终导致无限宽模型不连线，同时允许有限宽下任意特定网络的预测连线。这些约束可以看作一种#emph[权重绑定]。]

第三，正如本章贯穿提到的，网络输出更新的领头有限宽贡献包括 $O #h(-0.17em) (eta^3)$ 项。为捕捉这些效应，我们需要把二次模型 @eq:nonlinear-model-def 变形为#strong[三次模型]：

$ z_i \( x_delta \; theta \) = sum_(mu = 1)^P theta_mu hat(phi.alt)_(i \, mu) \( x_delta \) + 1 / 2 sum_(mu \, nu = 1)^P theta_mu theta_nu hat(psi)_(i \, mu nu) \( x_delta \) + 1 / 6 sum_(mu \, nu \, rho = 1)^P theta_mu theta_nu theta_rho hat(Psi)_(i \, mu nu rho) \( x_delta \) thin . $<eq:cubic-model-def>

这里随机#strong[元-元特征函数]由网络输出的三阶导数给出：

$ hat(Psi)_(i \, mu nu rho) \( x_delta \) equiv frac(d^3 z_(i \; delta)^(\( L \)), d theta_mu d theta_nu d theta_rho) thin \; $<eq:third-derative-random>

加入这个三次项将使元特征有效演化得仿佛由线性模型描述，而特征反过来有效演化得仿佛由二次模型描述。#footnote[为使这一联系精确，我们必须不在三次模型定义 @eq:cubic-model-def 中给小区参数 $epsilon.alt$，而是在控制随机元-元特征模型的联合分布统计 $p \( hat(phi.alt)_(i \, mu) \, hat(psi)_(i \, mu nu) \, hat(Psi)_(i \, mu nu rho) \)$ 中给。示意性地，非平凡组合如下：

$ bb(E) [hat(phi.alt)^2] = O #h(-0.17em) (1) thin \, #h(2em) bb(E) [hat(psi) thin hat(phi.alt)^2 z] = O #h(-0.17em) (epsilon.alt) thin \, #h(2em) bb(E) [hat(Psi) thin hat(phi.alt)^3] = O #h(-0.17em) (epsilon.alt) thin \, #h(2em) bb(E) [hat(psi)^2 thin hat(phi.alt)^2] = O #h(-0.17em) (epsilon.alt) thin . $

下一章我们将分别把这些组合认同为 NTK、dNTK 以及（即将揭示的）两个 ddNTK。重要的是，由于所有这些组合在 $epsilon.alt = L \/ n$ 中同阶，为自洽描述有限宽网络，我们需要把它们看作三次模型。] 总之，对深度 $L > 1$ 的有限宽网络，这个不那么最小的模型 @eq:cubic-model-def 是一致描述，具有随机特征 @eq:stochastic-feature-at-init-reprint、随机元特征 @eq:nonlinear-feature-function-stochastic 和随机元-元特征 @eq:third-derative-random。

==== 深度学习：表征学习的非最小模型
<deep-learning-a-non-minimal-model-of-representation-learning>
表征学习是使深度学习激动人心的重要部分。我们的表征学习最小模型向我们表明，我们实际上可以把#emph[学习]分析与#emph[深]分析解耦：简单二次模型 @eq:nonlinear-model-def 对一般特征函数 $phi.alt_j \( x \)$ 与元特征函数 $psi_(j k) \( x \)$ 选择，或对偶地，对核 $k_(delta_1 delta_2)$ 与元核 $mu_(delta_0 delta_1 delta_2)$ 选择，展现非平凡表征学习。特别地，元核使从训练数据学习特征成为可能；我们希望这个更广泛的表征学习模型类本身具有理论和实践意义。

当然，#emph[深]度学习是表征学习的非最小模型，这些核与元核的结构#emph[确实]重要。具体地，对深度神经网络，编码在预激活-NTK-dNTK 联合分布 $p #scale(x: 180%, y: 180%)[\(] z^(\( L \)) \, thin hat(H)^(\( L \)) \, thin accent(upright("d") H, ̂)^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D) #scale(x: 180%, y: 180%)[\)]$ 中的这些函数统计由表征群流递归控制——参见 @ch:ngp、@ch:NTKa 和 @sec:dNTK-RG——其细节由底层架构和超参数隐含决定。特别地，我们可以通过记住在把函数逼近应用于特定领域或数据集时，选择 MLP 之外的其他架构可以带来巨大改进，来理解这种 RG 流的重要性：RG 流#emph[就是]深度学习架构的归纳偏置。#footnote[注意我们在本节概述的非线性模型与近核方法形式体系也应描述这些其他深度学习架构，只要它们容许围绕无限宽（或无限通道、无限头）极限展开。特别地，我们这里学到的关于表征学习与训练动力学的一切都可沿用；唯一区别是我们会有不同函数 $phi.alt_(i \, mu) \( x \)$ 和 $psi_(i \, mu nu) \( x \)$，导致不同核与元核 $k_(i_1 i_2 \; delta_1 delta_2)$ 和 $mu_(i_0 i_1 i_2 \; delta_0 delta_1 delta_2)$，它们可以从与本书研究不同的递归集构建。] 因此，即使在展现非平凡表征学习的模型集合中，这些选择——初始特征、元特征等等——仍然非常重要。#footnote[在附录 @app:residual 中，我们将通过研究#emph[残差网络]直接探索这个问题的一个方面：这类网络让我们引入一个参数，在单个网络中可解释为以更多层表征群流换取系综中更多有效实现的权衡。]

深度学习的全部力量很可能来自深——即由许多迭代层的深度模型中神经元之间相互作用诱导的#emph[表征群流]——与学习——即有限宽下存在的非线性动力学相互作用诱导的#emph[表征学习]——共同作用。本书呈现的深度学习理论原理，正是让你能完全一般地分析这两个不可约基本要素的原理。
