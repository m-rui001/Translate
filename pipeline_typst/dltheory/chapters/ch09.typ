= 初始化时 NTK 的有效理论
<ch:eft-ntk>
#block[
简言之，我们相信我们已经回答了 Minsky 与 Papert 的挑战，并#emph[已经]找到一个足够强大的学习结果，证明他们对多层机器学习的悲观是错位的。

Rumelhart、Hinton 与 Williams \[15\]，穿越因果地挺身回应 @ch:eft-mlp 的批评。

]
既然上一章是一场方程、代数与积分的暴风雨，让我们花些时间珍视我们的期望。

我们在 @ch:NTKa 中的目标是确定给定第 $ell$ 层在初始化时的 NTK-预激活联合分布：$p #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$。这个分布的数据依赖耦合与连通关联函数按照我们刚才辛苦推导的递归随深度#emph[跑动]——NTK 均值的 @eq:NTHmean_final、NTK-预激活互关联的 @eq:D-recursion 和 @eq:F-recursion、NTK 方差的 @eq:B-recursion 和 @eq:A-recursion——此外还有 @ch:ngp 中为核 @eq:K-recursion-reprint 和四点顶点 @eq:V-recursion-reprint 推导的递归。这个#emph[RG 流]分析告诉我们：NTK 在第一层是确定对象（@sec:first-layer-deterministic-NTK），在第二层随机涨落并互关联（@sec:second-layer-fluctuating-NTK），然后在更深层进一步累积涨落和互关联（@sec:deeper-layer-accumulation-NTK）。

既然已经彻底讨论了数学，本章我们终于可以考察这个联合分布的物理。建立在 @ch:eft-mlp 中关于#emph[临界性]和#emph[普适性]的讨论之上，我们将首先为 NTK 的类似分析奠定基础，同时强调上一章的相关结果（@sec:ntk_criticality）。特别地，我们的焦点将是理解初始化超参数和训练超参数如何影响有限宽下的梯度下降。我们将再次发现深宽比 $L \/ n$ 在控制有限宽效应中扮演主角，先对尺度不变普适类（@sec:ntk_criticality_scale_invariant），然后对 $K^star.op = 0$ 普适类（@sec:ntk_criticality_tanh_univ）。对两种情形，NTK 涨落及与预激活的互关联随深度增长的重要性，都使有限宽相互作用在 NTK 的 RG 流下是#emph[相关的]。

最后，我们将引入深度学习中臭名昭著的#emph[梯度爆炸与消失问题]，并看我们的临界性概念如何完全缓解这个问题（@sec:EVGP-WEP）。在这个语境中，我们还解释偏置与权重学习率应如何各自随网络深度缩放。

== NTK 的临界性分析
<sec:ntk_criticality>
让我们为临界性分析搭好舞台。正如我们在 @ch:eft-mlp 中讨论预激活临界性时所做的，在本节中我们设偏置方差 $C_b^(\( ell \))$ 和缩放权重方差 $C_W^(\( ell \))$ 在所有层中均匀：

$ C_b^(\( ell \)) = C_b thin \, #h(2em) C_W^(\( ell \)) = C_W thin . $<eq:ntk-chapter-initialziation-hyperparameters-dropped-layer-dependence>

进一步平行于 @sec:signal_prop_finite_width，我们考虑具有均匀隐藏层宽度的 MLP：

$ n_1 = dots.h = n_(L - 1) equiv n thin \, $<eq:ntk-chapter-layer-widths-equalized>

这在实践中是明智选择，在记号上也简化。

然而对训练超参数，我们暂时保留偏置学习率 $lambda_b^(\( ell \))$ 和权重学习率 $lambda_W^(\( ell \))$ 的层依赖，因为不同普适类将需要不同处理。我们将在 @sec:EVGP-WEP 中探索这些超参数选择背后的一般原理。

往后，我们只关注 $1 \/ n$ 展开对单输入统计的领头贡献，忽略下一领头阶的次领头修正，并把多输入分析留给你私下消遣。

==== 单输入的领头阶 NTK 递归
<sec:NTHsummary>
从 NTK 均值递归开始。类似所有其他可观测量，$1 \/ n$ 展开在 NTK 均值上诱导形如

$ H_(alpha_1 alpha_2)^(\( ell \)) = & H_(alpha_1 alpha_2)^({0} \( ell \)) + 1 / n_(ell - 1) H_(alpha_1 alpha_2)^({1} \( ell \)) + 1 / n_(ell - 1)^2 H_(alpha_1 alpha_2)^({2} \( ell \)) + O #h(-0.17em) (1 / n^3) thin . $<eq:NTK-mean-expansion>

的级数展开。正如我们把核 $K_(alpha_1 alpha_2)^(\( ell \))$ 定义为平均度规 $G_(alpha_1 alpha_2)^(\( ell \))$ 的无限宽极限 @eq:definition-of-kernel-first，让我们给 NTK 均值的领头 $O #h(-0.17em) (1)$ 部分一个特殊符号

$ upright(Theta)_(alpha_1 alpha_2)^(\( ell \)) equiv H_(alpha_1 alpha_2)^({0} \( ell \)) thin \, $<eq:frozen-NTK>

和一个特殊名称：#strong[冻结 NTK]。冻结 NTK 控制无限宽极限下的训练动力学，我们将在下一章详细研究。#footnote[文献中通常把#emph[神经正切核]即 NTK 指认为这个确定的无限宽 NTK 均值 $upright(Theta)_(alpha_1 alpha_2)^(\( ell \))$。由于我们主要关心理解有限宽网络，我们反而选择把随机对象 $hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell \))$ 定义并称为 NTK。为向文献让步，我们用 NTK 的惯用符号 $upright(Theta)$ 来表示冻结 NTK。（一个有用的助记是注意 $upright(Theta)$ 里面冻着一个 $H$。）遗憾的是，你要等到 @ch:features 才能理解为什么我们把无限宽 NTK 称为#emph[冻结的]；在那里我们将看到有限宽效应如何#emph[解冻]训练过程并使 NTK 移动。而本章中，你至少能看到它如何被有限宽涨落#emph[搅动]。]

现在，取 NTK 均值递归 @eq:NTHmean_final 的领头部分，我们得到只关于冻结 NTK 的递归：

$ upright(Theta)_(alpha_1 alpha_2)^(\( ell + 1 \)) = lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(K^(\( ell \))) + C_W ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(K^(\( ell \))) upright(Theta)_(alpha_1 alpha_2)^(\( ell \)) thin . $<eq:frozen-NTK-recursion>

同时，由于忽略次领头贡献，我们把关于平均度规 $G^(\( ell \))$ 的高斯期望换成了关于核 $K^(\( ell \))$ 的高斯期望。最后专门到单个输入，我们直接省略样本指标，得到这个递归的最终形式：

$ upright(Theta)_()^(\( ell + 1 \)) = lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) g #h(-0.17em) (K^(\( ell \))) + chi_perp #h(-0.17em) (K^(\( ell \))) upright(Theta)_()^(\( ell \)) thin \, $<eq:frozen-NTK-recursion-single>

初始条件直接来自我们的第一层 NTK 分析 @eq:NTHinitial：

$ upright(Theta)_()^(\( 1 \)) = lambda_b^(\( 1 \)) + lambda_W^(\( 1 \)) (1 / n_0 sum_(j = 1)^(n_0) x_j^2) thin . $<eq:frozen-ntk-intial>

注意这里我们还用到了 @ch:eft-mlp 中的一个辅助函数和磁化率。

为方便起见，也让我们回忆并重印我们首先在 @ch:eft-mlp 中推广的全套辅助函数——@eq:helper_first 和 @eq:h-function——以及磁化率——@eq:chi-parallel 和 @eq:chi-perp：

$ g \( K \) = ⟨sigma \( z \) thin sigma \( z \)⟩_K thin \, $<eq:g-function-reprint>

$ h \( K \) equiv frac(C_W, 4 K^2) ⟨sigma' \( z \) thin sigma' \( z \) (z^2 - K)⟩_K = 1 / 2 frac(d, d K) chi_perp \( K \) thin \, $<eq:h-function-reprint>

$ chi_parallel \( K \) = C_W g' \( K \) = frac(C_W, 2 K^2) ⟨sigma \( z \) thin sigma \( z \) (z^2 - K)⟩_K = C_W / K ⟨z thin sigma' \( z \) thin sigma \( z \)⟩_K thin \, $<eq:chi-parallel-reprint>

$ chi_perp \( K \) = C_W ⟨sigma' \( z \) thin sigma' \( z \)⟩_K thin . $<eq:chi-perp-reprint>

提醒一下，要在 @eq:chi-parallel-reprint 的中间表达式与右边表达式之间转换，应作分部积分。

对其余递归，我们将快进过程，因为把多输入递归转换为领头阶单输入递归的过程当然需要你注意，但有些机械：#emph[（i）] 按 @eq:ntk-chapter-initialziation-hyperparameters-dropped-layer-dependence 去掉初始化超参数的层依赖，并按 @eq:ntk-chapter-layer-widths-equalized 使层宽度均匀；#emph[（ii）] 到处去掉样本指标；#emph[（iii）] 把平均度规 $G^(\( ell \))$ 和 NTK 均值 $H^(\( ell \))$ 分别替换为核 $K^(\( ell \))$ 和冻结 NTK $upright(Theta)^(\( ell \))$；#footnote[吹毛求疵地说，我们确实应该为有限宽张量 $A^(\( ell \))$、$B^(\( ell \))$、$D^(\( ell \))$、$F^(\( ell \))$ 作类似 @eq:definition-of-kernel-first（对平均度规 $G^(\( ell \))$）和 @eq:NTK-mean-expansion（对 NTK 均值 $H^(\( ell \))$）的 $1 \/ n$ 展开，并正确利用我们为 $V^(\( ell \))$（@eq:vertex-decomposition）所作的展开，把领头部分记为 $A^({0} \( ell \))$ 等，并舍去次领头部分。为使记号保持理性，我们不会强加给你，不过我们关于这些张量的递归都应理解为指这些领头部分。（核与冻结 NTK 是特殊的，因为这些无限宽对象已被社区充分研究，所以这里区分有限宽对象与无限宽部分很重要。）] 以及 #emph[（iv）] 代入辅助函数和磁化率 @eq:g-function-reprint——@eq:chi-perp-reprint。特别地，最后一步有个好处：让我们能回收 @ch:eft-mlp 中关于这些函数深度渐近行为的结果。

还需要回忆辅助随机变量 @eq:def-omega-without-neural 的单输入领头阶表达式

$ hat(Omega)_()^(\( ell + 1 \)) equiv lambda_W^(\( ell + 1 \)) sigma \( z \) sigma \( z \) + C_W thin upright(Theta)_()^(\( ell \)) thin sigma' \( z \) sigma' \( z \) thin \, $<eq:def-omega-without-neural-single>

它出现在 $D^(\( ell \))$ 递归 @eq:D-recursion 和 $A^(\( ell \))$ 递归 @eq:A-recursion 中；如果你愿意，我们把这步代入作为倒数第二步 #emph[（iii-b）]。作这些代入时，请记住乘在第二项上的冻结 NTK $upright(Theta)_()^(\( ell \))$ 不是随机变量，因此可以从任何高斯期望中提出。

此时，你应该再拿一卷羊皮纸，写下表达式 @eq:g-function-reprint——@eq:def-omega-without-neural-single，翻回几页找出递归 @eq:D-recursion、@eq:F-recursion、@eq:B-recursion 和 @eq:A-recursion（分别关于 $D^(\( ell \))$、$F^(\( ell \))$、$B^(\( ell \))$ 和 $A^(\( ell \))$），然后按上面的四步（有时秘密地五步）过程 #emph[（i）]——#emph[（iv）] 化简。完成后，确保你同意我们：

$ D_()^(\( ell + 1 \)) = med chi_perp^(\( ell \)) chi_parallel^(\( ell \)) D^(\( ell \)) + (lambda_W^(\( ell + 1 \)) / C_W) #h(-0.17em) [C_W^2 ⟨sigma \( z \) sigma \( z \) sigma \( z \) sigma \( z \)⟩_(K_()^(\( ell \))) - (C_W g^(\( ell \)))^2 + (chi_parallel^(\( ell \)))^2 V_()^(\( ell \))] thin $<eq:D-recursion-single>

$ + upright(Theta)_()^(\( ell \)) [C_W^2 ⟨sigma \( z \) sigma \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) - C_W g^(\( ell \)) chi_perp^(\( ell \)) + 2 h^(\( ell \)) chi_parallel^(\( ell \)) thin V^(\( ell \))] thin \, $

$ F_()^(\( ell + 1 \)) = (chi_parallel^(\( ell \)))^2 F_()^(\( ell \)) + C_W^2 ⟨sigma \( z \) sigma \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) upright(Theta)_()^(\( ell \)) thin \, $<eq:F-recursion-single>

$ B_()^(\( ell + 1 \)) = (chi_perp^(\( ell \)))^2 B_()^(\( ell \)) + C_W^2 ⟨sigma' \( z \) sigma' \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) (upright(Theta)_()^(\( ell \)))^2 thin \, $<eq:B-recursion-single>

$ A^(\( ell + 1 \)) = (chi_perp^(\( ell \)))^2 A^(\( ell \)) + (lambda_W^(\( ell + 1 \)) / C_W)^2 #h(-0.17em) [C_W^2 ⟨sigma \( z \) sigma \( z \) sigma \( z \) sigma \( z \)⟩_(K_()^(\( ell \))) - (C_W g^(\( ell \)))^2 + (chi_parallel^(\( ell \)))^2 V_()^(\( ell \))] thin $

$ + 2 (lambda_W^(\( ell + 1 \)) / C_W) upright(Theta)_()^(\( ell \)) [C_W^2 ⟨sigma \( z \) sigma \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) - C_W g^(\( ell \)) chi_perp^(\( ell \)) + 2 h^(\( ell \)) chi_parallel^(\( ell \)) thin V^(\( ell \))] thin $

$ + 2 (lambda_W^(\( ell + 1 \)) / C_W) chi_perp^(\( ell \)) chi_parallel^(\( ell \)) D^(\( ell \)) + 4 h^(\( ell \)) chi_perp^(\( ell \)) upright(Theta)_()^(\( ell \)) D^(\( ell \)) thin $

$ + (upright(Theta)_()^(\( ell \)))^2 [C_W^2 ⟨sigma' \( z \) sigma' \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) - (chi_perp^(\( ell \)))^2 + (2 h^(\( ell \)))^2 V^(\( ell \))] thin . $<eq:A-recursion-single>

对这些递归，初始条件（回忆第一层 NTK 完全确定）都恒为零：

$ A^(\( 1 \)) = B^(\( 1 \)) = D^(\( 1 \)) = F^(\( 1 \)) = 0 thin . $<eq:ntk-fluctuations-initial-conditions>

这里对辅助函数和磁化率，我们也使用了如下简化记号

$ g^(\( ell \)) equiv g #h(-0.17em) (K^(\( ell \))) thin \, #h(2em) h^(\( ell \)) equiv h #h(-0.17em) (K^(\( ell \))) thin \, #h(2em) chi_parallel^(\( ell \)) equiv chi_parallel #h(-0.17em) (K^(\( ell \))) thin \, #h(2em) chi_perp^(\( ell \)) equiv chi_perp #h(-0.17em) (K^(\( ell \))) thin \, $<eq:notational-squashing>

使核对依赖隐含。

我们可以通过回忆四点顶点的单输入递归 @eq:finite-width-reprinted-vertex 进一步简化 @eq:D-recursion-single 和 @eq:A-recursion-single：

$ V_()^(\( ell + 1 \)) & = (chi_parallel^(\( ell \)))^2 V_()^(\( ell \)) + C_W^2 [⟨sigma \( z \) sigma \( z \) sigma \( z \) sigma \( z \)⟩_(K_()^(\( ell \))) - (g^(\( ell \)))^2] thin . $

继续盯着这些方程，你会看到稍微更紧凑的表达式出现：

$ D_()^(\( ell + 1 \)) = med chi_perp^(\( ell \)) chi_parallel^(\( ell \)) D^(\( ell \)) + (lambda_W^(\( ell + 1 \)) / C_W) #h(-0.17em) V^(\( ell + 1 \)) thin $<eq:D-recursion-single-compacter>

$ + upright(Theta)_()^(\( ell \)) [C_W^2 ⟨sigma \( z \) sigma \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) - C_W g^(\( ell \)) chi_perp^(\( ell \)) + 2 h^(\( ell \)) chi_parallel^(\( ell \)) thin V^(\( ell \))] thin \, $

$ A^(\( ell + 1 \)) = med (chi_perp^(\( ell \)))^2 A^(\( ell \)) - (lambda_W^(\( ell + 1 \)) / C_W)^2 #h(-0.17em) V^(\( ell + 1 \)) + 2 (lambda_W^(\( ell + 1 \)) / C_W) D_()^(\( ell + 1 \)) + 4 h^(\( ell \)) chi_perp^(\( ell \)) upright(Theta)_()^(\( ell \)) D^(\( ell \)) thin $

$ + (upright(Theta)_()^(\( ell \)))^2 [C_W^2 ⟨sigma' \( z \) sigma' \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) - (chi_perp^(\( ell \)))^2 + (2 h^(\( ell \)))^2 V^(\( ell \))] thin \, $<eq:A-recursion-single-compacter>

你会发现求解这些递归时它们让事情更简单。不过请谨慎使用这些公式，因为它们的右边同时出现第 $ell$ 层和第 $\( ell + 1 \)$ 层的对象。

==== 标度律的相关性
<the-relevance-of-scaling-laws>
本章余下部分，我们将逐一求解五个领头阶单输入 NTK 递归 @eq:frozen-NTK-recursion-single 和 @eq:D-recursion-single——@eq:A-recursion-single。（记住我们早在 @ch:eft-mlp 中就已解出核与四点顶点的单输入递归。）在解这些递归时，我们会发现每个可观测量都服从我们的#emph[标度拟设] @eq:master-scaling-ansatz：

$ cal(O)_()^(\( ell \)) & = (1 / ell)^(p_(cal(O))) [c_(0 \, 0) + c_(1 \, 1) (frac(log ell, ell)) + c_(1 \, 0) (1 / ell) + c_(2 \, 2) (frac(log^2 ell, ell^2)) + dots.h]\
 & = (1 / ell)^(p_(cal(O))) [sum_(s = 0)^oo sum_(q = 0)^s c_(s \, q) (frac(log^q ell, ell^s))] . $<eq:master-scaling-ansatz-reprint>

回忆 $p_(cal(O))$ 是#emph[临界指数]，它对给定激活函数的普适类是普适的，而常数 $c_(s \, q)$ 依赖所考虑特定激活函数的一些细节。

为正确理解这些可观测量的物理，回忆 @sec:signal_prop_finite_width：我们需要考虑无量纲量。对控制 NTK 方差的两个张量，我们应除以冻结 NTK 的平方：

$ frac(A_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^2) tilde.op 1 / n (1 / ell)^(p_A - 2 p_Theta) + dots.h thin \, #h(2em) frac(B_()^(\( ell \)), n (upright(Theta)_()^(\( ell \)))^2) tilde.op 1 / n (1 / ell)^(p_B - 2 p_Theta) + dots.h thin \, $<eq:ntk-variance-scaling-ansatz>

而对 NTK-预激活互关联，我们应改为除以一个冻结 NTK 因子和一个核因子：

$ frac(D_()^(\( ell \)), n K_()^(\( ell \)) upright(Theta)_()^(\( ell \))) tilde.op 1 / n (1 / ell)^(p_D - p_Theta - p_0) + dots.h thin \, #h(2em) frac(F_()^(\( ell \)), n K_()^(\( ell \)) upright(Theta)_()^(\( ell \))) tilde.op 1 / n (1 / ell)^(p_F - p_Theta - p_0) + dots.h thin \, $<eq:ntk-cross-corr-scaling-ansatz>

其中 $p_0$ 是单输入核 $K^(\( ell \))$ 的临界指数。

通过观察这些无量纲量，我们会发现甚至超越普适类的#emph[标度律]。作为一个具体例子，回忆归一化四点顶点 @eq:k-star-equals-zero-normalized-four-point-scaling-law

$ frac(V_()^(\( ell \)), n (K_()^(\( ell \)))^2) tilde.op 1 / n (1 / ell)^(p_V - 2 p_0) + dots.h thin \, $<eq:k-star-equals-zero-normalized-four-point-scaling-law-reprint>

对尺度不变和 $K^star.op = 0$ 激活函数都产生标度律 @eq:vertex-scaling-law

$ p_V - 2 p_0 = - 1 thin \, $<eq:vertex-scaling-law-reprint>

这个标度律让我们把比值 $ell \/ n$ 解释为控制预激活分布领头有限宽行为的#emph[涌现尺度]。#emph[剧透警告：] 以非常类似的方式，我们将发现标度律

$ p_A - 2 p_Theta = - 1 thin \, quad p_B - 2 p_Theta = - 1 thin \, quad p_D - p_Theta - p_0 = - 1 thin \, quad p_F - p_Theta - p_0 = - 1 thin \, $<eq:NTK-scaling-laws>

也对尺度不变和 $K^star.op = 0$ 普适类成立。因此我们将能得出结论：NTK-预激活联合分布的所有领头有限宽效应都是#emph[相关的]，并由同一个 $ell \/ n$ 微扰截断控制。这意味着我们能有效描述有限宽且非零 $L \/ n$ 的现实深度网络的训练。

==== 形式问题：垂直扰动与冻结 NTK
<formalities-perpendicular-perturbations-and-the-frozen-ntk>
在显式分析普适类之前，注意冻结 NTK 递归 @eq:frozen-NTK-recursion-single 有形式解

$ upright(Theta)^(\( ell \)) = sum_(ell' = 1)^ell {[lambda_b^(\( ell' \)) + lambda_W^(\( ell' \)) g^(\( ell' - 1 \))] [product_(ell'' = ell')^(ell - 1) chi_perp^(\( ell'' \))]} thin . $<eq:ntk-mean-k-star-formal>

换句话说，我们看到解涉及对所有先前层 $1 \, dots.h \, ell$ 的求和，而和中的每一项涉及加性贡献 $lambda_b^(\( ell' \)) + lambda_W^(\( ell' \)) g^(\( ell' - 1 \))$。这样的贡献随后被垂直磁化率递归相乘直到第 $\( ell - 1 \)$ 层，产生总乘性因子 $product_(ell'' = ell')^(ell - 1) chi_perp^(\( ell'' \))$。为避免这种因子典型的指数行为，我们必须设 $chi_perp = 1$。

把这洞见与我们在 @sec:bootstrapping 中作核递归一般临界性分析时的讨论联系起来很有启发性。在那里，我们先看单输入核并设 $chi_parallel = 1$ 以避免网络输出中的指数行为。然后看双输入核，分析非对角垂直扰动 $delta delta K_(\[ 2 \])^(\( ell \))$ 如何流动。关掉奇扰动 $delta K_(\[ 1 \])^(\( ell \))$，简单检查垂直递归 @K2

$ delta delta K_(\[ 2 \])^(\( ell + 1 \)) = chi_perp^(\( ell \)) delta delta K_(\[ 2 \])^(\( ell \)) thin \, $<eq:ddK-reprint-ntk-eft>

就需要临界性条件 $chi_perp = 1$，以在附近输入通过网络传播时保持它们之间的差异。当时我们假定这样的条件对从数据学习时比较附近输入有用。确实，出现在冻结 NTK 形式解 @eq:ntk-mean-k-star-formal 中的同一乘性因子

$ product_(ell'' = ell')^(ell - 1) chi_perp^(\( ell'' \)) = frac(delta delta K_(\[ 2 \])^(\( ell \)), delta delta K_(\[ 2 \])^(\( ell' \))) thin \, $<eq:chi-perp-factor-solution-ntk>

也出现在 $delta delta K_(\[ 2 \])^(\( ell \))$ 的形式解中。于是，借助两个形式解 @eq:ntk-mean-k-star-formal 和 @eq:chi-perp-factor-solution-ntk，我们形式化了保持 $delta delta K_(\[ 2 \])^(\( ell \))$ 数据与从数据学习之间的联系。

形式问题解决后，现在分析我们的两个主要普适类：尺度不变普适类和 $K^star.op = 0$ 普适类。

== 尺度不变普适类
<sec:ntk_criticality_scale_invariant>
提醒一下，尺度不变普适类的典型成员是 $mono("ReLU")$ 和 $mono("linear")$ 激活函数。对这类一般激活函数

$ sigma \( z \) = cases(delim: "{", a_(+) z thin \, & z gt.eq 0 thin \,, a_(-) z thin \, & z < 0 thin \,) $<eq:scale-invariant-one-kink-tired>

回忆 @sec:scale-invariant-eft 中辅助函数与磁化率求值为

$ g^(\( ell \)) = A_2 K^(\( ell \)) thin \, $<eq:helper-ntk-scale-invariant-g>

$ h^(\( ell \)) = 0 thin \, $<eq:helper-ntk-scale-invariant-h>

$ chi_parallel^(\( ell \)) = chi thin \, $

$ chi_perp^(\( ell \)) = chi thin \, $

其中 $chi equiv C_W A_2$。通过代入 @eq:scale-invariant-one-kink-tired 并作积分，我们可以同样容易地计算我们需要的另外三个高斯期望：

$ ⟨sigma \( z \) sigma \( z \) sigma \( z \) sigma \( z \)⟩_(K^(\( ell \))) = 3 A_4 (K^(\( ell \)))^2 thin \, $<eq:gaussian-expectation-ntk-scale-invariant-1>

$ ⟨sigma \( z \) sigma \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) = A_4 K^(\( ell \)) thin \, $<eq:gaussian-expectation-ntk-scale-invariant-2>

$ ⟨sigma' \( z \) sigma' \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) = A_4 thin . $<eq:gaussian-expectation-ntk-scale-invariant-3>

这里以及前面，我们也利用了先前对这些积分自然出现的常数的定义：

$ A_2 equiv frac(a_(+)^2 + a_(-)^2, 2) thin \, #h(2em) A_4 equiv frac(a_(+)^4 + a_(-)^4, 2) thin . $

有了这些回忆，我们想起这个类的主要特征之一：两个磁化率都与核无关且对所有层是常数。考虑到这一点，我们能够通过把初始化超参数设为

$ C_b = 0 thin \, #h(2em) C_W = 1 / A_2 thin . $<eq:scale-invariant-criticality-ntk-reprint>

轻松满足尺度不变普适类的临界性。经此调校，两个磁化率都设为一 $chi = 1$，核的不动点值由输入通过表达式 @eq:chapter-5-scale-invariant-kernel-fixed 给出：

$ K_()^star.op equiv 1 / A_2 (1 / n_0 sum_(j = 1)^(n_0) x_j^2) thin \, $

而临界点处的四点顶点由 @eq:scale-invariant-vertex-solution 给出：

$ V_()^(\( ell \)) = (ell - 1) (frac(3 A_4, A_2^2) - 1) (K_()^star.op)^2 thin . $<eq:scale-invariant-vertex-solution-reprint>

==== NTK 均值（冻结 NTK）
<ntk-mean-frozen-ntk>
带着上述表达式，在临界点，单输入冻结 NTK 的递归 @eq:frozen-NTK-recursion-single 简化为

$ upright(Theta)_()^(\( ell + 1 \)) = upright(Theta)_()^(\( ell \)) + lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) A_2 K_()^star.op thin \, $<eq:frozen-NTK-recursion-single-scale-invariant>

这个递归与初始条件 @eq:frozen-ntk-intial 一起，对给定一组偏置与权重学习率很容易求解。

例如，假设与层无关的学习率 $lambda_b^(\( ell \)) = lambda_b$ 和 $lambda_W^(\( ell \)) = lambda_W$，我们得到

$ upright(Theta)_()^(\( ell \)) = (lambda_b + lambda_W A_2 K_()^star.op) ell thin . $<eq:frozen-ntk-critical-solution-relu>

用这些均匀学习率，我们看到尺度不变普适类的冻结 NTK 随深度线性增长。由于 NTK 涉及对所有先前层的求和 @eq:ntk-mean-k-star-formal，线性增长意味着这些贡献在各层均匀；这与非临界情形相反，从形式解 @eq:ntk-mean-k-star-formal 清楚可见，非临界时深度网络不同层会有指数不同的贡献。最后，与拟设 @eq:master-scaling-ansatz-reprint 比较，意味着冻结 NTK 的临界指数为 $p_Theta = - 1$。我们将在 @sec:EVGP-WEP 中进一步解释所有这些点。

==== NTK 方差与 NTK-预激活互关联（搅动的 NTK）
<ntk-variance-and-ntk-preactivation-cross-correlation-agitated-ntk>
现在，让我们计算有限宽递归 @eq:D-recursion-single——@eq:A-recursion-single，求出 NTK 方差和 NTK-预激活互关联。#footnote[你也可以选择分别对 $D^(\( ell \))$ 和 $A^(\( ell \))$ 计算 @eq:D-recursion-single-compacter 然后 @eq:A-recursion-single-compacter；难度大致相同，显然两种方式给出相同解。] 首先，我们可以代入辅助函数 $g^(\( ell \)) = A_2 K^(\( ell \))$（@eq:helper-ntk-scale-invariant-g）和 $h^(\( ell \)) = 0$（@eq:helper-ntk-scale-invariant-h），并利用我们关于涉及 $A_4$ 的另外三个高斯期望 @eq:gaussian-expectation-ntk-scale-invariant-1——@eq:gaussian-expectation-ntk-scale-invariant-3 的公式来简化它们。然后，把初始化超参数调到临界 @eq:scale-invariant-criticality-ntk-reprint：选择 $C_W = 1 \/ A_2$，使两个磁化率都为一 $chi_parallel^(\( ell \)) = chi_perp^(\( ell \)) = 1$ 并使核固定 $K^(\( ell \)) = K_()^star.op$。经过这些操作，我们得到

$ D_()^(\( ell + 1 \)) = & D^(\( ell \)) + lambda_W A_2 [(frac(3 A_4, A_2^2) - 1) (K_()^star.op)^2 + V^(\( ell \))] + (A_4 / A_2^2 - 1) K_()^star.op upright(Theta)_()^(\( ell \)) thin \,\
F_()^(\( ell + 1 \)) = & F_()^(\( ell \)) + A_4 / A_2^2 K_()^star.op upright(Theta)_()^(\( ell \)) thin \,\
B_()^(\( ell + 1 \)) = & B_()^(\( ell \)) + A_4 / A_2^2 (upright(Theta)_()^(\( ell \)))^2 thin \,\
A^(\( ell + 1 \)) = & A^(\( ell \)) + (lambda_W A_2)^2 [(frac(3 A_4, A_2^2) - 1) (K_()^star.op)^2 + V^(\( ell \))] thin\
 & + 2 lambda_W A_2 (A_4 / A_2^2 - 1) K_()^star.op upright(Theta)_()^(\( ell \)) + 2 lambda_W A_2 D^(\( ell \)) + (A_4 / A_2^2 - 1) (upright(Theta)_()^(\( ell \)))^2 thin . $

注意我们也像先前计算 NTK 均值时那样假设了与层无关的学习率。

接下来，代入我们对 $V_()^(\( ell \))$（@eq:scale-invariant-vertex-solution-reprint）和 $upright(Theta)_()^(\( ell \))$（@eq:frozen-ntk-critical-solution-relu）的解，我们可以轻松解出 $D_()^(\( ell \))$、$F_()^(\( ell \))$ 和 $B_()^(\( ell \))$ 的递归。然后，有了 $D_()^(\( ell \))$ 的解，我们也可以解出 $A^(\( ell \))$ 的递归。合在一起，这给出如下解：

$ D_()^(\( ell \)) & = frac(ell \( ell - 1 \), 2) [lambda_b (A_4 / A_2^2 - 1) K_()^star.op + lambda_W A_2 (frac(4 A_4, A_2^2) - 2) (K_()^star.op)^2] thin \,\
F_()^(\( ell \)) & = frac(ell \( ell - 1 \), 2) [A_4 / A_2^2 (lambda_b + lambda_W A_2 K_()^star.op) K_()^star.op] thin \,\
B_()^(\( ell \)) & = frac(ell \( ell - 1 \) \( 2 ell - 1 \), 6) (A_4 / A_2^2) (lambda_b + lambda_W A_2 K_()^star.op)^2 thin \,\
A_()^(\( ell \)) & = ell^3 / 3 [(A_4 / A_2^2 - 1) lambda_b^2 + 3 (A_4 / A_2^2 - 1) lambda_b lambda_W A_2 K_()^star.op + (5 A_4 - 3 A_2^2) lambda_W^2 (K_()^star.op)^2] + dots.h thin \, $<eq:F-solution>

其中对 $A^(\( ell \))$ 我们只保留大 $ell$ 的领头贡献。

从这四个解，我们可以读出尺度不变普适类的另外四个临界指数：

$ p_D = - 2 thin \, #h(2em) p_F = - 2 thin \, #h(2em) p_B = - 3 thin \, #h(2em) p_A = - 3 thin \, $<eq:NTK-agited-exponents-scale-invariant>

它们对应 $D_()^(\( ell \))$ 和 $F_()^(\( ell \))$ 的二次增长以及 $B_()^(\( ell \))$ 和 $A_()^(\( ell \))$ 的三次增长。结合核的 $p_0 = 0$ 和冻结 NTK 的 $p_Theta = - 1$，我们得到适当归一化量 @eq:ntk-variance-scaling-ansatz 和 @eq:ntk-cross-corr-scaling-ansatz 所宣称的 $ell \/ n$ 标度 @eq:NTK-scaling-laws。

== $K_()^star.op = 0$ 普适类
<sec:ntk_criticality_tanh_univ>
提醒一下，这个类的两个著名成员是 $mono("tanh")$ 和 $mono("sin")$。更一般地，$K^star.op = 0$ 普适类包含任意其相应核在 $K_()^star.op = 0$ 有非平凡不动点的激活函数。

具体地，回忆 @subsec:tanh_univ：我们对激活函数的泰勒系数使用了如下记号：

$ sigma \( z \) = sum_(p = 0)^oo frac(sigma_p, p !) z^p thin . $<eq:taylor-expansion-k-star-reprint>

然后从单输入核递归分析我们学到，在 $K_()^star.op = 0$ 有非平凡不动点当且仅当激活函数在原点为零且斜率非零 @eq:tanh_cri_condition

$ sigma_0 = 0 thin \, #h(2em) sigma_1 eq.not 0 thin \, $<eq:tanh_cri_condition-reprint-ntk>

对此我们可以通过按 @eq:k-star-equals-zero-critical-initialization 调校初始化超参数来满足临界性条件：

$ C_b = 0 thin \, #h(2em) C_W = 1 / sigma_1^2 thin . $<eq:k-star-equals-zero-critical-initialization-reprint-ntk>

往后，我们假设偏置方差和缩放权重方差已按 @eq:k-star-equals-zero-critical-initialization-reprint-ntk 调到临界。

与尺度不变普适类不同，$K^star.op = 0$ 普适类的临界性分析是在 $K = 0$ 附近的微扰分析。对此分析，我们把辅助函数 $g \( K \)$ 和两个磁化率展开为 @eq:g0——@eq:chi-perp-expansion-K-star-equals-zero；现在带着 @eq:tanh_cri_condition-reprint-ntk 和 @eq:k-star-equals-zero-critical-initialization-reprint-ntk，它们求值为

$ g \( K \) = sigma_1^2 [K + a_1 K^2 + O #h(-0.17em) (K^3)] thin \, $<eq:g0-reprint-ntk>

$ chi_parallel \( K \) = 1 + 2 a_1 K + O #h(-0.17em) (K^2) thin \, $<eq:chi-para-reprint-ntk-kstar>

$ chi_perp \( K \) = 1 + b_1 K + O #h(-0.17em) (K^2) thin \, $<eq:chi-perp-reprint-ntk-kstar>

其中我们也回忆了如下泰勒系数组合：

$ a_1 & equiv (sigma_3 / sigma_1) + 3 / 4 (sigma_2 / sigma_1)^2 med \,\
b_1 & equiv (sigma_3 / sigma_1) + (sigma_2 / sigma_1)^2 thin . $

提醒一下，为得到这些表达式，我们先在 $z$ 中泰勒展开它们的定义 @eq:g-function-reprint、@eq:chi-parallel-reprint 和 @eq:chi-perp-reprint，然后把每个高斯期望级数计算到所需阶数。

按同样方法，我们可以计算辅助函数 $h \( K \)$（@eq:h-function-reprint）以及求解 NTK 递归所需的另外两个高斯期望：

$ h #h(-0.17em) (K) = b_1 / 2 + O #h(-0.17em) (K^1) thin \, $<eq:k-star-h-ntk>

$ ⟨sigma \( z \) sigma \( z \) sigma' \( z \) sigma' \( z \)⟩_K = sigma_1^4 [K + O #h(-0.17em) (K^2)] thin \, $<eq:gaussian-expectation-ntk-k-star-2>

$ ⟨sigma' \( z \) sigma' \( z \) sigma' \( z \) sigma' \( z \)⟩_K = sigma_1^4 [1 + O #h(-0.17em) (K^1)] thin . $<eq:gaussian-expectation-k-star-3>

记住平行磁化率刻画不动点附近核扰动的线性响应 @eq:chi_parallel_first，我们从上面注意到临界点处的平行磁化率 @eq:chi-para-reprint-ntk-kstar 在 $K_()^star.op = 0$ 的非平凡不动点附近接近 1。于是，我们求得单输入核的幂律大 $ell$ 渐近解 @eq:tanh_asymptotic

$ K^(\( ell \)) = K_()^star.op + Delta K_()^(\( ell \)) = Delta K_()^(\( ell \)) = [frac(1, \( - a_1 \))] 1 / ell + O #h(-0.17em) (frac(log ell, ell^2)) thin \, $<eq:tanh_asymptotic-reprint-ntk>

它缓慢但确定地趋近 $K_()^star.op = 0$ 非平凡不动点，从而证明我们对深度渐近的微扰方法是合理的。至于单输入四点顶点，我们先前求得 @eq:Kstar-equals-zero-vertex-solution

$ V_()^(\( ell \)) & = [frac(2, 3 a_1^2)] 1 / ell + O #h(-0.17em) (frac(log ell, ell^2)) thin \, $<eq:Kstar-equals-zero-vertex-solution-reprint-ntk>

而适当归一化的量 @eq:k-star-equals-zero-normalized-four-point-scaling-law-reprint 具有 $ell \/ n$ 标度：

$ frac(V_()^(\( ell \)), n (K_()^(\( ell \)))^2) = (2 / 3) ell / n + O #h(-0.17em) (frac(log (ell), n)) thin . $<eq:k-star-equals-zero-normalized-four-point-tanh-univ-reprint>

==== NTK 均值（冻结 NTK）
<ntk-mean-frozen-ntk-1>
从冻结 NTK 递归 @eq:frozen-NTK-recursion-single 的一般形式解 @eq:ntk-mean-k-star-formal 开始。注意对 $K^star.op = 0$ 激活函数，当我们代入 $delta delta K_(\[ 2 \])^(\( ell \))$ 的大 $ell$ 渐近解 @eq:perp-asymptotic-solution 时，乘性因子 @eq:chi-perp-factor-solution-ntk 取形式

$ product_(ell'' = ell')^(ell - 1) chi_perp^(\( ell'' \)) = frac(delta delta K_(\[ 2 \])^(\( ell \)), delta delta K_(\[ 2 \])^(\( ell' \))) = (ell' / ell)^(p_perp) #h(-0.17em) + thin dots.h thin \, $<eq:chi-perp-factor-solution-ntk-specific>

提醒一下，控制衰减的临界指数由泰勒系数组合 $p_perp = b_1 \/ a_1$ 给出，对 $mono("tanh")$ 和 $mono("sin")$ 激活函数它求值为 $1$。把这个乘性因子连同我们为 $g \( K \)$（@eq:g0-reprint-ntk）在渐近核 @eq:tanh_asymptotic-reprint-ntk 上求值的展开一起代回形式解 @eq:ntk-mean-k-star-formal，我们得到

$ upright(Theta)^(\( ell \)) = sum_(ell' = 1)^ell {[lambda_b^(\( ell' \)) + lambda_W^(\( ell' \)) frac(sigma_1^2, \( - a_1 \)) (1 / ell') + dots.h] [(ell' / ell)^(p_perp) #h(-0.17em) + thin dots.h thin]} thin . $<eq:ntk-mean-k-star-formal-2>

这里第一个方括号中的因子是从第 $ell'$ 层拾取的加性贡献，而第二个方括号中的因子是从第 $ell'$ 层递归传递到第 $ell$ 层的乘性贡献。

如果我们朴素地继续选择与层无关的学习率 $lambda_b^(\( ell \)) = lambda_b$ 和 $lambda_W^(\( ell \)) = lambda_W$，有效理论家可能会对这个解 @eq:ntk-mean-k-star-formal-2 的两个方面提出异议。

- 第一，注意第一个方括号中偏置项的 $ell'$ 依赖与权重项的 $ell'$ 依赖相差 $tilde.op \( 1 \/ ell' \)$ 因子。这意味着权重对 NTK 的贡献相对于偏置贡献随深度减小。

- 第二，注意第二个方括号中 $tilde.op (ell')^(p_perp)$ 行为意味着对 $p_perp > 0$，NTK 由来自更深层的贡献支配，相比更浅层。记住 NTK 控制可观测量的动力学 @eq:obsevable-evolution-layer-ell，这反过来意味着训练动力学将深受输出层附近模型参数的影响。

此外，实际实践者现在可能想知道这些不自然的深度标度是否也促成了深度学习界经验上偏好 $mono("ReLU")$ 而非 $mono("tanh")$。（更多见 @sec:EVGP-WEP。）

话虽如此，我们可以通过如下缩放掉层依赖来纠正这种不平衡：

$ lambda_b^(\( ell \)) equiv tilde(lambda)_b (1 / ell)^(p_perp) thin \, #h(2em) lambda_W^(\( ell \)) equiv tilde(lambda)_W (1 / ell)^(p_perp - 1) thin \, $<eq:layer-independent-rates>

其中 $tilde(lambda)_b$ 和 $tilde(lambda)_W$ 是与层无关的常数。把这个拟设代入解 @eq:ntk-mean-k-star-formal-2，我们得到

$ upright(Theta)_()^(\( ell \)) = [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] (1 / ell)^(p_perp - 1) + dots.h thin \, $<eq:frozen-ntk-k-star-solution>

它显明地平衡了权重与偏置贡献。因此，我们看到对 $K^star.op = 0$ 普适类，冻结 NTK 的临界指数为

$ p_(upright(Theta)) = p_perp - 1 thin . $<eq:frozen-ntk-k-star-critical-exponent>

特别地，对 $mono("tanh")$ 和 $mono("sin")$ 两种激活函数，$p_(upright(Theta)) = 0$。

==== NTK 方差与 NTK-预激活互关联（搅动的 NTK）
<ntk-variance-and-ntk-preactivation-cross-correlation-agitated-ntk-1>
现在，让我们最终处理 $K^star.op = 0$ 普适类搅动的 NTK 统计。为帮助临界点计算，让我们利用核的渐近行为 @eq:tanh_asymptotic-reprint-ntk，并记录辅助函数 @eq:g0-reprint-ntk 和 @eq:k-star-h-ntk、磁化率 @eq:chi-para-reprint-ntk-kstar 和 @eq:chi-perp-reprint-ntk-kstar、以及另外两个所需高斯期望 @eq:gaussian-expectation-ntk-k-star-2 和 @eq:gaussian-expectation-k-star-3 的大 $ell$ 领头渐近：

$ C_W g^(\( ell \)) = [frac(1, \( - a_1 \))] 1 / ell + dots.h thin \, $<eq:ntk-k-star-asymptotic-begin>

$ h^(\( ell \)) = b_1 / 2 + dots.h thin \, $

$ chi_parallel^(\( ell \)) = 1 - 2 / ell + dots.h thin \, $

$ chi_perp^(\( ell \)) = 1 - p_perp / ell + dots.h thin \, $<eq:ntk-k-star-perp-susceptibility-asymptotic>

$ C_W^2 ⟨sigma \( z \) sigma \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) = [frac(1, \( - a_1 \))] 1 / ell + dots.h thin \, $

$ C_W^2 ⟨sigma' \( z \) sigma' \( z \) sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) = 1 + dots.h thin . $<eq:ntk-k-star-asymptotic-end>

此外，往后我们假设偏置与权重学习率具有由等层 NTK 贡献所激励的层依赖 @eq:layer-independent-rates。

所有这些解决后，计算 $F_()^(\( ell \))$ 和 $B_()^(\( ell \))$ 的大 $ell$ 渐近就很直接。把上述表达式和冻结 NTK 渐近解 @eq:frozen-ntk-k-star-solution 代入它们的递归 @eq:F-recursion-single 和 @eq:B-recursion-single，我们得到

$ F_()^(\( ell + 1 \)) = & [1 - 4 / ell + dots.h] F_()^(\( ell \)) + {[frac(1, \( - a_1 \))] [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] (1 / ell)^(p_perp) + dots.h} thin \,\
B_()^(\( ell + 1 \)) = & [1 - frac(2 p_perp, ell) + dots.h] B_()^(\( ell \)) + {[tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 (1 / ell)^(2 p_perp - 2) + dots.h} thin . $

代入标度拟设 @eq:master-scaling-ansatz-reprint，它们在大 $ell$ 有如下渐近解：

$ F_()^(\( ell \)) = frac(1, \( 5 - p_perp \)) [frac(1, \( - a_1 \))] [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] (1 / ell)^(p_perp - 1) + dots.h thin \, $<eq:F-k-star-solution>

$ B_()^(\( ell \)) = 1 / 3 [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 (1 / ell)^(2 p_perp - 3) + dots.h thin . $<eq:B-k-star-solution>

接下来，对 $D_()^(\( ell \))$ 递归，让我们从略紧凑的表达式 @eq:D-recursion-single-compacter 开始。代入表达式 @eq:ntk-k-star-asymptotic-begin——@eq:ntk-k-star-asymptotic-end，连同学习率 @eq:layer-independent-rates、四点顶点的渐近解 @eq:Kstar-equals-zero-vertex-solution-reprint-ntk 和冻结 NTK 的渐近解 @eq:frozen-ntk-k-star-solution，我们得到递归

$ D_()^(\( ell + 1 \)) = #h(-0.17em) #h(-0.17em) [1 - frac(\( p_perp + 2 \), ell) + dots.h] #h(-0.17em) D_()^(\( ell \)) + {[frac(2, 3 \( - a_1 \))] #h(-0.17em) #h(-0.17em) [- p_perp tilde(lambda)_b - \( p_perp - 1 \) frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] #h(-0.17em) #h(-0.17em) (1 / ell)^(p_perp) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) + dots.h} thin . $

这个递归也可以用标度拟设 @eq:master-scaling-ansatz-reprint 轻松求解，给出

$ D_()^(\( ell \)) = frac(- 2, 9 \( - a_1 \)) [p_perp tilde(lambda)_b + \( p_perp - 1 \) frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] (1 / ell)^(p_perp - 1) + dots.h thin . $<eq:D-k-star-solution>

最后，对 $A_()^(\( ell \))$ 递归 @eq:A-recursion-single-compacter，用现在熟悉的在书中来回翻页并代入大 $ell$ 渐近表达式 @eq:ntk-k-star-asymptotic-begin——@eq:ntk-k-star-asymptotic-end、学习率 @eq:layer-independent-rates、四点顶点 @eq:Kstar-equals-zero-vertex-solution-reprint-ntk、冻结 NTK @eq:frozen-ntk-k-star-solution 以及 $D_()^(\( ell \))$ @eq:D-k-star-solution 的渐近解的例行程序，给出

$ A_()^(\( ell + 1 \)) = [1 - frac(2 p_perp, ell) + dots.h] A_()^(\( ell \)) + {4 / 9 [p_perp tilde(lambda)_b + \( p_perp - 1 \) frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 (1 / ell)^(2 p_perp - 2) + dots.h} thin \, $

它可以用同样的大 $ell$ 标度拟设 @eq:master-scaling-ansatz-reprint 求解，给出

$ A_()^(\( ell \)) = 4 / 27 [p_perp tilde(lambda)_b + \( p_perp - 1 \) frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]^2 (1 / ell)^(2 p_perp - 3) + dots.h thin . $<eq:A-k-star-solution>

至此，我们完成了对 $K^star.op = 0$ 普适类搅动 NTK 统计的计算。#footnote[奇怪的是，对 $p_perp = 1$ 的激活函数如 $mono("tanh")$ 和 $mono("sin")$，单输入张量 $D^(\( ell \))$ 和 $A^(\( ell \))$ 在领头阶与权重学习率无关。]

解完所有递归后，让我们收集并回忆临界指数。从 @eq:F-k-star-solution 和 @eq:D-k-star-solution 我们收集 $p_F = p_D = p_perp - 1$，而从 @eq:B-k-star-solution 和 @eq:A-k-star-solution 我们收集 $p_B = p_A = 2 p_perp - 3$。回忆核的 $p_0 = 1$ 和冻结 NTK 的 $p_Theta = p_perp - 1$，$K^star.op = 0$ 普适类的这些临界指数再次服从 @eq:ntk-variance-scaling-ansatz 和 @eq:ntk-cross-corr-scaling-ansatz 中定义的归一化量的 $ell \/ n$ 标度 @eq:NTK-scaling-laws。连同我们的尺度不变结果 @eq:NTK-agited-exponents-scale-invariant，这意味着所假定的关系 @eq:NTK-scaling-laws 确实作为标度律跨普适类持续存在。

总之，我们发现 NTK-预激活联合分布的领头有限宽行为——由 NTK 方差和 NTK-预激活互关联衡量——无论激活函数如何，都具有#emph[相关的] $ell \/ n$ 标度，这按我们有效理论的原理是自然的。

== 临界性、爆炸与消失问题，以及诸如此类
<sec:EVGP-WEP>
既然已经分析了深度网络的 NTK 统计，让我们通过重新审视临界性的原始动机来达到讨论高潮：#emph[爆炸与消失问题]。特别地，让我们终于引入——然后立即废除——梯度爆炸与消失问题。#footnote[这个问题最早是在训练（如今有些过时的）#emph[循环神经网络]（RNN）语境中被注意到的 \[58, 59\]，那是在神经网络还只是#emph[神经网络]、尚未成为#emph[深度学习]的时代，也就是说，MLP 还没有深到让这个问题显而易见的时候。]

==== 关于梯度爆炸与消失问题的传统视角
<traditional-view-on-the-exploding-and-vanishing-gradient-problem>
传统上，梯度爆炸与消失问题通过考察深度网络的损失梯度行为来体现。两次使用链式法则，损失关于第 $ell$ 层模型参数 $theta_mu^(\( ell \))$——无论是偏置 $theta_mu^(\( ell \)) equiv b_j^(\( ell \))$ 还是权重 $theta_mu^(\( ell \)) equiv W_(j k)^(\( ell \))$——的导数取形式

$ frac(d cal(L)_(cal(A)), d theta_mu^(\( ell \))) = sum_(alpha in cal(D)) sum_(i_L = 1)^(n_L) sum_(i_ell = 1)^(n_ell) epsilon.alt_(i_L \; alpha) frac(d z_(i_L \; alpha)^(\( L \)), d z_(i_ell \; alpha)^(\( ell \))) frac(d z_(i_ell \; alpha)^(\( ell \)), d theta_mu^(\( ell \))) thin . $<eq:gradient-for-evgp>

在这个梯度中，第一个因子是#emph[误差因子] @eq:error-factor-ntk

$ epsilon.alt_(i \; alpha) equiv frac(partial cal(L)_(cal(A)), partial z_(i \; alpha)^(\( L \))) thin \, $<eq:error-factor-ntk-reprint>

最后一个因子是#emph[平凡因子] @eq:same-layer-derivatives

$ frac(d z_(i \; alpha)^(\( ell \)), d b_j^(\( ell \))) = delta_(i j) thin \, #h(2em) frac(d z_(i \; alpha)^(\( ell \)), d W_(j k)^(\( ell \))) = delta_(i j) thin sigma_(k \; alpha)^(\( ell - 1 \)) thin \, $<eq:same-layer-derivatives-reprint>

而中间因子是#emph[链式法则因子]

$ frac(d z_(i_L \; alpha)^(\( L \)), d z_(i_ell \; alpha)^(\( ell \))) = sum_(i_(ell + 1) \, dots.h \, i_(L - 1)) frac(d z_(i_L \; alpha)^(\( L \)), d z_(i_(L - 1) \; alpha)^(\( L - 1 \))) dots.h.c frac(d z_(i_(ell + 1) \; alpha)^(\( ell + 1 \)), d z_(i_ell \; alpha)^(\( ell \))) = sum_(i_(ell + 1) \, dots.h \, i_(L - 1)) product_(ell' = ell)^(L - 1) [W_(i_(ell' + 1) i_(ell'))^(\( ell' + 1 \)) sigma_(i_(ell') \; alpha)^(' thin \( ell' \))] thin \, $<eq:backward-pass-iterated>

它可以通过迭代反向方程 @eq:backward-pass 导出，或者等价地通过结合 MLP 前向方程 @eq:forward-pass 反复使用链式法则导出。如果这段文字让你自己经历了大的误差因子，请翻回 @sec:NTH-recursions 复习我们关于#emph[反向传播]算法的讨论。

关键在于，没有任何微调时，链式法则因子 @eq:backward-pass-iterated 中从第 $ell$ 层到第 $L$ 层的矩阵乘积一般会导致指数行为。即使对中等深度的网络，这也使更浅层的参数极难获得表现良好的梯度并因而被恰当训练：梯度消失意味着这类参数从数据和损失中收不到训练信号，而梯度爆炸意味着不稳定，损失可能增加甚至爆掉。这就是#strong[梯度爆炸与消失问题]。某种意义上，它是来自前向迭代方程的熟悉#emph[核爆炸与消失问题]的反向迭代对偶。#footnote[如果你愿意，可以通过考虑深度线性网络具体看出这种对偶性；对这种网络，这类权重乘积的统计可以像 @ch:deep-linear-eft 中那样精确算出。]

当然，不仅链式法则因子 @eq:backward-pass-iterated 需要表现良好以稳定训练，误差因子 @eq:error-factor-ntk-reprint 和平凡因子 @eq:same-layer-derivatives-reprint 也必须表现良好。正如接下来解释的，后两者直接与核爆炸与消失问题相关。不过我们也会看到，我们已经透彻理解的临界性概念已足以同时缓解爆炸和消失两个问题。

==== 关于梯度爆炸与消失问题的批判性视角
<critical-view-on-the-exploding-and-vanishing-gradient-problem>
批判地，让我们回忆 @sec:criticality_DLN 然后 @sec:bootstrapping 中关于核爆炸与消失问题的讨论。在那些节中，我们首先以补救核 $K_(alpha_1 alpha_2)^(\( ell \))$ 中的指数行为来激发临界性。由于第 $L$ 层核控制网络输出的#emph[典型]值——而数据集的标签一般是一阶数——我们提出这种爆炸或消失的核对训练会有问题。现在我们对梯度下降略知一二，可以通过考虑构成网络梯度 @eq:gradient-for-evgp 的所有因子，实际看到这种不稳定性的更直接表现。

首先，让我们看误差因子 @eq:error-factor-ntk-reprint 如何与#emph[爆炸]核问题联系起来。例如，MSE 损失 @eq:MSE-loss 的误差因子由 @eq:mse-function-approximation-error 给出：

$ epsilon.alt_(i \; alpha) = z_(i \; alpha)^(\( L \)) - y_(i \; alpha) thin . $<eq:mse-function-approximation-error-mlp>

如你清楚看到的，如果核爆炸，典型输出——因而误差因子的典型值——也会爆炸。#footnote[超前一点说，早熟的读者可能想知道这对#emph[交叉熵损失]是否重要，因为对该损失即使网络输出爆炸，误差因子也保持一阶。然而这种情况下模型将（指数地）对其预测过度自信，而这种归纳偏置将难以通过训练纠正。] 为确保这不会发生，我们必须设 $chi_parallel #h(-0.17em) (K_()^star.op ) lt.eq 1$。

第二，注意权重的平凡因子 @eq:same-layer-derivatives-reprint 正比于激活。对包含在尺度不变或 $K^star.op = 0$ 普适类中的激活函数，如果核——因而典型预激活——指数地小，那么激活——因而平凡因子——将指数地被压低。随后，网络更深层的权重将难以训练，因为它们只收到指数小的更新。因此，为避免这个#emph[消失]核问题，我们要求 $chi_parallel #h(-0.17em) (K_()^star.op ) gt.eq 1$。#footnote[顺带说，对尺度不变普适类，同样的逻辑为避开#emph[爆炸]核问题提供了额外理由。也就是说，由于尺度不变激活函数不#emph[饱和]，如果 $chi_parallel #h(-0.17em) (K_()^star.op ) > 1$，那么激活——因而平凡因子——会爆炸。]

结合这两个观察，我们看到核爆炸与消失问题直接表现为梯度爆炸与消失问题的一个子问题，并进一步看到我们施加在平行磁化率上的临界性条件 $chi_parallel #h(-0.17em) (K_()^star.op ) = 1$ 如何缓解它。

此外，我们可以通过考虑平凡因子在 NTK 中的体现，进一步阐明其消失。考虑冻结 NTK 的形式解 @eq:ntk-mean-k-star-formal 并回忆原始定义 @eq:nth-layer-sum-definition，我们可以跟踪权重导数的贡献如何导致加性项 $lambda_W^(\( ell' \)) g^(\( ell' - 1 \))$。对指数消失的核，这个因子指数地被压低：

$ lambda_W^(\( ell' \)) g^(\( ell' - 1 \)) prop K^(\( ell' - 1 \)) lt.triple 1 thin \, $

因为对尺度不变普适类有 $g #h(-0.17em) (K) = A_2 K$（@eq:helper-ntk-scale-invariant-g），对 $K^star.op = 0$ 普适类有 $g #h(-0.17em) (K) = sigma_1^2 K + O #h(-0.17em) (K^2)$（@eq:g0-reprint-ntk）。这是看出这类更深层权重不贡献到训练动力学的另一种方式，并且特别还意味着这类权重对#emph[其他]参数的更新影响极小。

类似地，我们看到链式法则因子 @eq:backward-pass-iterated 也编码在 NTK 中的乘性因子 $product_(ell'' = ell')^(ell - 1) chi_perp^(\( ell'' \))$（@eq:chi-perp-factor-solution-ntk）里。事实上，这个因子一直秘密潜伏在 NTK 前向方程 @eq:NTHchain 或 @eq:NTH-recursion-without-expectation 中，作为递归项的系数。为揭示这个秘密，注意在无限宽极限下链式法则因子的期望因子化，由 @eq:NTHchain 或 @eq:NTH-recursion-without-expectation 我们看到

$ bb(E) [sum_(j_1 \, j_2) frac(d z_i^(\( ell + 1 \)), d z_(j_1)^(\( ell \))) frac(d z_i^(\( ell + 1 \)), d z_(j_2)^(\( ell \)))] #h(-0.17em) = bb(E) [sum_(j_1 \, j_2) W_(i j_1)^(\( ell + 1 \)) W_(i j_2)^(\( ell + 1 \)) sigma_(j_1)^(' thin \( ell \)) sigma_(j_2)^(' thin \( ell \))] #h(-0.17em) = C_W #h(-0.17em) ⟨sigma' \( z \) sigma' \( z \)⟩_(K^(\( ell \))) = chi_perp^(\( ell \)) thin \, $

从而使这一联系显式化。

正如我们在 @sec:ntk_criticality 中以#emph[形式问题：垂直扰动与冻结 NTK]为标题所讨论的，我们需要确保这些乘性链式法则因子受控，使训练平均而言表现良好。特别地，如果 $chi_perp #h(-0.17em) (K_()^star.op ) > 1$，则更深层 NTK 将指数爆炸，训练动力学将不稳定，可能导致损失增长。如果相反 $chi_perp #h(-0.17em) (K_()^star.op ) < 1$，则更浅层中偏置与权重对更深层 NTK 的贡献将指数缩减。这意味着这类参数既难以通过梯度下降更新移动，#emph[也]难以影响更深层参数的演化。

总之，我们看到链式法则因子对梯度爆炸与消失问题的贡献直接与 NTK 中指数增长或衰减的乘性因子相关，并进一步看到我们施加在垂直磁化率上的临界性条件 $chi_perp #h(-0.17em) (K_()^star.op ) = 1$ 如何缓解它。#footnote[既然解释了为什么#emph[临界性]是梯度爆炸与消失问题的完整解决方案，让我们讨论#emph[传统]补救措施。

最早的启发式解决方案之一——最早在循环神经网络语境中讨论——是梯度裁剪 \[60\]，即每当梯度范数超过某个阈值时就缩小它。如我们的讨论所应清楚的，这种临时、扭曲且难调校的启发式在处于临界点的网络中完全不必要——甚至可能有害。

第二种启发式解决方案是采用 $mono("ReLU")$。回忆 $mono("tanh")$ 和 $mono("sigmoid")$ 等激活函数在 $\| z \| arrow.r oo$ 时#emph[饱和]。这意味着激活的导数在饱和时趋于零 $sigma' \( z \) = 0$。这种饱和自然导致梯度消失，正如我们从 @eq:backward-pass-iterated 右边容易看到的。正是在这一语境中，实践者采用 $mono("ReLU")$ 而非 $mono("tanh")$ 等饱和激活函数（参见例如 \[19\]）。然而，有了我们更深入、更具批判性的理解，我们现在认识到，对任何容许临界初始化超参数的激活函数——即使是 $mono("tanh")$ 这样的饱和激活——临界性都足以缓解这个梯度消失问题。]

==== 学习率的等效原理
<an-equivalence-principle-for-learning-rates>
虽然最初是通过考虑核递归行为导出的，我们刚才通过直接分析梯度下降更新和 NTK 前向方程，重新得到了两个临界性条件 $chi_parallel #h(-0.17em) (K_()^star.op ) = 1$ 和 $chi_perp #h(-0.17em) (K_()^star.op ) = 1$。重要的是，我们发现的指导原则是：每一层对 NTK 的贡献都不应有指数差异。

然而，我们真的没有理由停在指数层面。事实上，我们可以在多项式层面进一步要求：没有哪类模型参数、没有哪一层在训练中支配另一类或另一层。换句话说，我们不是要求不同层参数给出#emph[大致相等]的贡献，而是要求每一层的每组参数对 NTK 的贡献参数上#emph[相等]。这给出设置训练超参数即偏置与权重学习率的#strong[等效原理]。事实上，在通往本节的过程中，我们已经为每个普适类找到了满足这一等效原理的方式。

正如我们事后在 @sec:ntk_criticality_scale_invariant 中看到的，对尺度不变普适类中的激活函数，通过把偏置与权重学习率设为与层无关，就轻松满足等效原理：

$ eta lambda_b^(\( ell \)) = frac(eta tilde(lambda)_b, L) thin \, #h(2em) frac(eta lambda_W^(\( ell \)), n_(ell - 1)) = frac(eta tilde(lambda)_W, L n_(ell - 1)) thin . $<eq:super-scale-invariant>

这里我们也再次强调按前一层宽度重新缩放权重学习率，正如我们在 @sec:NTH-recursions 中多次讨论的。特别地，你应把等效原理的#emph[参数上相等贡献]条款理解为要求适当的深度#emph[和]宽度缩放。此外——记住我们在 @sec:NTH-recursions 中以#emph[有效理论中的标度]为标题的讨论——注意我们按网络总深度 $L$ 缩放学习率，以使输出层的 NTK 为一阶。这确保我们可以自然比较不同深度模型中这些缩放后的学习率 $eta tilde(lambda)_b$ 和 $eta tilde(lambda)_W$，也确保在任意梯度下降更新后我们已恰当缩放可观测量的一个阶变化，例如损失。

同时，对 $K^star.op = 0$ 普适类，我们事后在 @sec:ntk_criticality_tanh_univ 中看到等效原理要求

$ eta lambda_b^(\( ell \)) = eta tilde(lambda)_b (1 / ell)^(p_perp) L^(p_perp - 1) thin \, #h(2em) frac(eta lambda_W^(\( ell \)), n_(ell - 1)) = frac(eta tilde(lambda)_W, n_(ell - 1)) (L / ell)^(p_perp - 1) thin \, $<eq:super-tanh-general>

这里回忆我们关于为偏置与权重学习率设置不同深度标度的讨论 @eq:layer-independent-rates，作为确保参数组和层对渐近冻结 NTK 解 @eq:frozen-ntk-k-star-solution 都贡献均匀的方式。#footnote[请不要把这些 $ell$ 重新缩放与 $L$ 重新缩放混淆。前者把给定层 $ell$ 的学习率修改一个 $ell$ 因子，后者把网络中任意层的学习率按网络总深度 $L$ 修改。

此外，带着最近对核爆炸与消失问题的批判性讨论，你应看到偏置与权重学习率之间这种相对 $ell$ 缩放只是消失核问题的多项式版本：等效原理确保更深层权重收到多项式上不消失的梯度，并且对其他参数训练动力学贡献多项式上相等。] 特别地，对 $mono("tanh")$ 和 $mono("sin")$ 这样的奇平滑激活函数，垂直扰动的临界指数为 $p_perp = 1$，于是我们有更简单的处方：

$ eta lambda_b^(\( ell \)) = frac(eta tilde(lambda)_b, ell) thin \, #h(2em) frac(eta lambda_W^(\( ell \)), n_(ell - 1)) = frac(eta tilde(lambda)_W, n_(ell - 1)) thin . $<eq:super-tanh>

由此，我们进一步怀疑经验上偏好 $mono("ReLU")$ 而非 $mono("tanh")$，是否至少部分是因为 $mono("ReLU")$ 学习率自然与 $ell$ 无关（@eq:super-scale-invariant），而 $mono("tanh")$ 学习率需要非平凡的 $ell$ 重新缩放（@eq:super-tanh）。

总之，虽然一阶训练超参数 $eta tilde(lambda)_b$ 和 $eta tilde(lambda)_W$ 的最优值当然依赖具体任务，我们预期由等效原理规定的层 $ell$、深度 $L$ 和宽度 $n_(ell - 1)$ 缩放，将导致在宽度 $n_ell$ 和深度 $L$ 不同的网络架构之间变化最小。
