= 初始化时预激活的有效理论
<ch:eft-mlp>

#block[
我们相信这一工作领域极其重要且丰富，但我们预期它的成长需要一定程度批判性分析，而它更浪漫的倡导者一直不愿追求这种分析……

Minsky 与 Papert，在他们的 1988 年扩充版《感知机》序言中 \[43\]。

]
深度学习最核心的定义特征是把组件层层堆叠起来，以获得#emph[深层]神经网络架构。尽管经验上偏爱更深的网络，但#emph[为什么]深对学习有好处却一点也不显然。对每层固定神经元数而言，更深意味着参数多得多，而在深度学习中，更多参数常常带来更好性能。但还有其他方式包含更多参数。例如，为什么不用一个非常宽的单隐藏层？事实上，在严格无限宽极限下，这种单层模型拥有的参数数量与任何更深 MLP 相同：无穷。

思考深度效应的正确方式不是只计算模型参数数量，而是问：当给 MLP 增加一层时会发生什么。在 @ch:ngp 中，我们发展了一套形式体系，正是通过感兴趣可观测量的递归来处理这个问题，使我们能计算加入一层时初始网络输出分布如何变化。那么我们需要的是一个工具，从这些递归中有效提取出显式的深度依赖。

在 @ch:ngp 发展的有效理论形式体系基础上，本章将把 @ch:deep-linear-eft 中对深度线性网络进行的临界性与涨落分析推广到具有任意非线性激活函数的 MLP。受上一章在宽区域（$n gt.double 1$）找到简化的成功启发，我们现在在深度大的极限（$L gt.double 1$）中寻求额外简化。#footnote[根据 @sec:solution_DLN 中的讨论，这意味着我们先取大宽度极限，然后再看大深度极限。] 我们将先分析每层神经元数无穷的极限，然后从这个极限退回，考虑宽度和深度大但有限的网络。结果将是这些渐近极限下预激活两点与四点关联函数的显式表达式。#footnote[尽管这些解具有渐近性质，我们注意到这些工具中有许多是为研究强相互作用而发展的，其中实践中为 $3$ 的参数被取为无穷。因此有时甚至取 $3 tilde.op oo$，因为 $1 \/ 3 lt.double 1$ 可以作为微扰参数使用 \[44\]。]

这将让我们处理输入信号在初始化时通过深度神经网络的许多层传播时会发生什么的问题（@sec:bootstrapping）。我们将理解到，初始化超参数的一阶值——即偏置方差 $C_b^(\( ell \))$ 和缩放权重方差 $C_W^(\( ell \))$——对可观测量的行为具有显著的定性影响，正如我们在 @ch:deep-linear-eft 中对深度线性网络所见。特别地，我们将解释神经网络行为如何随深度增加而对这些初始化超参数越来越敏感。#footnote[这一分析的最初部分最早在一系列论文 \[45, 46, 47\] 中完成，使用了最终在无限宽极限下与我们等价的不同技术。扩展这一分析，我们将根据#emph[临界性原理]确定两个非常一般的条件，让我们能找出初始化超参数的正确一阶值。在 @sec:generalization-at-infinity 中，我们将看到，对这些条件的需要也可以通过要求完全训练后的网络泛化良好来理解。]

这样的调校把网络带到#emph[临界性]，这个术语借自统计物理，用来描述自相似系统。为此，我们给出对给定激活函数和网络架构把初始化超参数调到临界值的一般处方（@sec:scale-invariant-eft 和 @sec:non-scale-invariant-eft）。在此过程中，我们还识别出一些不允许临界性的激活函数。我们还将看到，某些激活函数在调到临界时彼此行为非常相似，突出显示了与统计物理中#emph[普适性]概念的重要联系。

对临界点处有限宽修正的研究随后把我们引向本章主要结果之一：一个由网络深度与宽度之比 $L \/ n$ 给出的#emph[涌现尺度]（@sec:signal_prop_finite_width）。这个深宽比最终充当我们的有效理论的#emph[截断]，控制有效理论的适用区域，也决定有限宽修正相对于无限宽描述的强度和重要性。在谱系的一端，我们发现网络越矮越胖，它们就越像无限宽对应物；另一端，瘦高网络越来越被神经元之间#emph[相互作用]导致的非高斯#emph[涨落]支配。总体而言，这推广了我们在 @sec:fluctuations_DLN 中对深度线性网络的涨落分析。

最后，我们将通过处理并解决临界性分析中对 $mono("ReLU")$ 等非平滑激活函数出现的一个微妙之处（@sec:finite_angle），来结束本章。

== 核的临界性分析
<sec:bootstrapping>
本章大部分时间的目标是把 @ch:deep-linear-eft 中讨论的临界性概念推广到具有一般激活函数 $sigma \( z \)$ 的深层 MLP。我们的出发点是上一章推导的核递归

$ K_(alpha beta)^(\( ell + 1 \)) = C_b + C_W ⟨sigma_alpha sigma_beta⟩_(K^(\( ell \))) thin \, $<eq:kernel-recursion-reminder>

提醒一下，#emph[核] $K_(alpha beta)^(\( ell \))$ 由 @eq:leading-kernel-reminder 定义，是平均度规 $G_(alpha beta)^(\( ell \))$ 的无限宽极限。这里为了限制不同超参数的数量，我们已设偏置方差 $C_b^(\( ell \)) = C_b$ 和缩放权重方差 $C_W^(\( ell \)) = C_W$ 与层无关。这个递归的初始条件由第一层核

$ K_(alpha beta)^(\( 1 \)) = C_b + C_W #h(-0.17em) (1 / n_0 sum_(i = 1)^(n_0) x_(i \; alpha) x_(i \; beta)) thin \, $<eq:kernel-initial-condition>

给出，由输入內积 $sum_(i = 1)^(n_0) x_(i \; alpha) x_(i \; beta)$ 设定。我们的目标是分析核如何随层变化；正如我们将看到的，核层面的这种分析足以在 $1 \/ "宽度"$ 的领头阶确定临界初始化超参数。

对深度线性网络，激活关于核的高斯期望就是核本身 $⟨sigma_alpha sigma_beta⟩_(K^(\( ell \))) = ⟨z_alpha z_beta⟩_(K^(\( ell \))) = K_(alpha beta)^(\( ell \))$，递归方程简单到我们足以得到完整解。然而，走出 $mono("linear")$ 激活函数的领域后，核递归出现两个需要小心的新复杂之处：（i）期望值 $⟨sigma_alpha sigma_beta⟩_(K^(\( ell \)))$ 是核的非线性函数；（ii）对两个不同输入 $alpha eq.not beta$，递归会把非对角分量 $K_(alpha beta)^(\( ell \))$ 与对角分量 $K_(alpha alpha)^(\( ell \))$、$K_(beta beta)^(\( ell \))$ 混合起来。

让我们用一个 $mono("二次")$ 激活函数 $sigma \( z \) = z^2$ 来说明这一点。到现在这应当已是第二本能：计算 @eq:kernel-recursion-reminder 需要两对威克收缩，给出

$ K_(alpha beta)^(\( ell + 1 \)) & = C_b + C_W ⟨z_alpha^2 z_beta^2⟩_(K^(\( ell \))) thin\
 & = C_b + C_W (K_(alpha alpha)^(\( ell \)) K_(beta beta)^(\( ell \)) + 2 K_(alpha beta)^(\( ell \)) K_(alpha beta)^(\( ell \))) thin . $

于是，与深度线性网络不同，对二次激活，$K_(alpha beta)^(\( ell + 1 \))$ 不仅依赖 $K_(alpha beta)^(\( ell \))$，还依赖 $K_(alpha alpha)^(\( ell \))$ 和 $K_(beta beta)^(\( ell \))$，需要为 $alpha eq.not beta$ 解三个耦合的非线性递归方程。这种混合对非线性激活函数是普遍的。

对实践者来说这是好消息：核的非对角元素与网络的泛化能力有关。对深度线性网络，缺少通过非线性的混合暗示着一种#emph[归纳偏置]，限制了这类网络为样本对发展非平凡关联的能力。虽然混合在实践中是好事，在理论上却是障碍，尽管是可以克服的障碍。由于核递归至多混合两个输入，分析单个输入情形和两个不同输入情形就足够了。下面我们依次进行这些分析，着眼于导出临界性的一般条件。

==== 单个输入
<a-single-input>
核的每个对角分量都可以自行自洽求解。具体地，把单个输入标记为 $alpha = 0$，

$ K_00^(\( ell + 1 \)) & = C_b + C_W ⟨sigma \( z_0 \) thin sigma \( z_0 \)⟩_(K^(\( ell \))) thin\
 & = C_b + C_W g #h(-0.17em) (K_00^(\( ell \))) thin . $<eq:kernel-diagonal>

这里我们引入一个辅助函数

$ g #h(-0.17em) (K) equiv ⟨sigma \( z \) thin sigma \( z \)⟩_K equiv 1 / sqrt(2 pi K) integral_(- oo)^oo d z med e^(- frac(z^2, 2 K)) thin sigma \( z \) thin sigma \( z \) thin \, $<eq:helper_first>

以强调期望 $⟨sigma \( z_0 \) sigma \( z_0 \)⟩_(K^(\( ell \)))$ 只是核单个分量 $K_00^(\( ell \))$ 的函数。通过先关注单输入核，我们可以在面对核分量混合之前先处理非线性。

特别地，单输入递归 @eq:kernel-diagonal 实际上在告诉我们输入

$ K_00^(\( ell \)) = bb(E) [1 / n_ell sum_(i = 1)^(n_ell) (z_(i \; 0)^(\( ell \)))^2] thin \, $<eq:midpoint-kernel-def>

的预激活平均大小如何随层 $ell$ 变化，递归初始条件由 @eq:kernel-initial-condition 设定。出于我们在 @sec:criticality_DLN 中考虑过的同样理由，我们希望核 $K_00^(\( ell \))$ 既不是指数爆炸，也不是指数消失。然而，这种指数行为是普遍的，所以对大多数初始化超参数 $(C_b \, C_W)$ 选择，核要么指数爆炸到无穷处的#emph[平凡]不动点，要么指数坍缩到有限值 $K_00^star.op$ 处的平凡不动点。因此，我们的第一个临界性条件是缓解单输入的这种核爆炸或坍缩问题。

有一种古老技术用于分析像单输入核递归 @eq:kernel-diagonal 这样的非线性递归：在不动点附近线性化。也就是说，我们先找出递归的不动点，即满足

$ K_00^star.op = C_b + C_W g #h(-0.17em) (K_00^star.op) thin \, $<eq:fixed_single>

的值 $K_00^star.op$，然后在它附近把核展开为

$ K_00^(\( ell \)) = K_00^star.op + Delta K_00^(\( ell \)) . $<eq:fixed-point-expansion-Delta-K>

单输入递归 @eq:kernel-diagonal 的这个展开导出线性化递归

$ Delta K_00^(\( ell + 1 \)) = chi_parallel #h(-0.17em) (K_00^star.op) Delta K_00^(\( ell \)) + O #h(-0.17em) (Delta^2) thin \, $<eq:single_expand>

其中我们引入了#strong[平行磁化率]

$ chi_parallel \( K \) & equiv C_W g' #h(-0.17em) (K) thin\
 & = C_W frac(d, d K) [1 / sqrt(2 pi K) integral_(- oo)^oo d z thin e^(- frac(z^2, 2 K)) sigma \( z \) thin sigma \( z \)] thin\
 & = frac(C_W, 2 K^2) ⟨sigma \( z \) thin sigma \( z \) (z^2 - K)⟩_K thin . $<eq:chi_parallel_first>

磁化率 $chi_parallel \( K \)$ 刻画核对不动点附近扰动的敏感程度，名字正由此而来：核值根据 $chi_parallel #h(-0.17em) (K_00^star.op) > 1$ 还是 $chi_parallel #h(-0.17em) (K_00^star.op) < 1$ 而指数地从不动点值发散开或收缩向它。（“#emph[平行]”这个标签将在本节最末尾解释。）

于是我们看到，为了在线性阶缓解单输入的这个#emph[核爆炸与消失问题]，我们要求把初始化超参数 $(C_b \, C_W)$ 调到使

$ chi_parallel #h(-0.17em) (K_00^star.op) = 1 thin \, $<eq:parallel_criticality>

其中不动点值 $K_00^star.op$ 由不动点方程 @eq:fixed_single 隐式定义。

正如稍后详述，根据激活函数选择，临界性可以以三种方式发生。

- 第一，正如我们对深度线性网络所见，单输入核可以完美地保持为 $K_00^(\( ell \)) = K_00^(\( 1 \)) = C_b + C_W (sum_i x_(i \; 0) x_(i \; 0) \/ n_0)$，产生一条由输入范数 $sum_i x_(i \; 0) x_(i \; 0)$ 参数化的不动点线。我们将在 @sec:scale-invariant-eft 中看到这对#emph[尺度不变]激活函数发生，原因是 @eq:single_expand 中缺少高阶修正 $O #h(-0.17em) (Delta^(p > 1))$。

- 第二，核可以缓慢衰减到对所有输入范数都成立的固定点 $K_00^star.op = 0$，具有幂律 $K_00^(\( ell \)) tilde.op 1 \/ ell^q$（$0 < q lt.eq 1$）。我们将在 @subsec:tanh_univ 中看到这对包括 $mono("tanh")$ 和 $mono("sin")$ 的一类激活函数发生，原因是 @eq:single_expand 中存在 $O #h(-0.17em) (Delta^(p > 1))$ 修正。

- 第三，临界性可以以向非零不动点值 $K_00^star.op eq.not 0$ 的幂律衰减发生。我们将在 @subsec:half_stability 中看到这对 $mono("SWISH")$ 和 $mono("GELU")$ 激活函数发生。

在所有这些情形中，当初始化超参数调到临界时，我们称 $K_00^star.op = K_00^star.op #h(-0.17em) (C_b^("临界") \, C_W^("临界"))$ 为#strong[非平凡不动点]，以区别于一般超参数下扰动呈指数行为的平凡不动点。

==== 两个输入
<two-inputs>
现在，给定两个不同输入，用样本指标 $alpha = plus.minus$ 标记它们。对这样一对输入，我们需考虑三个不同核分量：$K_(+ +)^(\( ell \))$、$K_(- -)^(\( ell \))$ 和 $K_(+ -)^(\( ell \)) = K_(- +)^(\( ell \))$。单输入分析可直接应用于确定对角分量 $K_(+ +)^(\( ell \))$ 和 $K_(- -)^(\( ell \))$ 的层依赖，因此为完成分析，我们需要在给定对角部分解的情况下提取非对角分量 $K_(+ -)^(\( ell \))$ 的层依赖。这样的分析将给出第二个临界性条件，它与 @eq:parallel_criticality 一起确定给定激活函数的临界初始化超参数 $(C_b \, C_W)^("临界")$。

最终，我们的方法是在两个输入完全重合的退化极限 $x_(i \; +) \, x_(i \; -) arrow.r x_(i \; 0)$ 附近线性化。在这样的极限下，配对两个输入的所有方式都相同，因此完整核矩阵的所有分量必须取同一值，即 $K_(+ +)^(\( ell \)) \, K_(- -)^(\( ell \)) \, K_(+ -)^(\( ell \)) arrow.r K_00^(\( ell \))$。于是每个递归都退化为同一个单输入递归 @eq:kernel-diagonal，我们知道它有不动点值 $K_00^star.op$。这意味着重合极限解

$ mat(delim: "(", K_(+ +)^(\( ell \)), K_(+ -)^(\( ell \)); K_(- +)^(\( ell \)), K_(- -)^(\( ell \))) = mat(delim: "(", K_00^star.op, K_00^star.op; K_00^star.op, K_00^star.op) = K_00^star.op mat(delim: "(", 1, 1; 1, 1) thin \, $<eq:coincidental-solution>

也必须是两输入完整核递归的不动点。

为了理解完整核矩阵如何趋近这个退化不动点，我们需要考虑三种不同扰动。第一种对应单输入分析中出现的扰动 $Delta K_00^(\( ell \))$，它控制核四个分量的平均如何趋近不动点值 $K_00^star.op$。接下来，从重合极限退回时，单个输入分裂成两个不同输入 $x_(i \; 0) arrow.r x_(i \; +) \, x_(i \; -)$。然后可以设想把这两个输入分开，使它们具有不同大小，即 $sum_i x_(i \; +)^2 eq.not sum_i x_(i \; -)^2$，并跟踪这种差异通过网络后的预期演化：

$ R^(\( ell \)) equiv bb(E) [1 / n_ell sum_(i = 1)^(n_ell) (z_(i \; +)^(\( ell \)))^2] - bb(E) [1 / n_ell sum_(i = 1)^(n_ell) (z_(i \; -)^(\( ell \)))^2] = K_(+ +)^(\( ell \)) - K_(- -)^(\( ell \)) thin . $<eq:radial-distance-def>

这样的扰动其实仍被单输入分析覆盖，因为对角分量 $K_(+ +)^(\( ell \))$ 和 $K_(- -)^(\( ell \))$ 的演化相互独立，它们趋近不动点只由单输入递归控制。

最后，与其考虑平方之差，我们可以考虑差的平方：

$ D^(\( ell \)) equiv bb(E) [1 / n_ell sum_(i = 1)^(n_ell) (z_(i \; +)^(\( ell \)) - z_(i \; -)^(\( ell \)))^2] = K_(+ +)^(\( ell \)) + K_(- -)^(\( ell \)) - 2 K_(+ -)^(\( ell \)) thin \, $<eq:distance-def>

其中为得到右边表达式，我们展开了二项式并利用了核分量的定义。这个量度量两个输入经过网络 $ell$ 层后的差异大小，即使这些输入本身大小相同（$sum_i x_(i \; +)^2 = sum_i x_(i \; -)^2$）也可以非零。重要的是，这个距离度量 $D^(\( ell \))$ 依赖核的非对角分量 $K_(+ -)^(\( ell \))$，因此我们预期分析这个扰动会给出新东西。正如我们将看到的，在 $D^(\( ell \)) = 0$ 下这个第三扰动 $D^(\( ell \))$ 趋近重合不动点的行为将给出第二个临界性条件。它与单输入临界性条件 @eq:parallel_criticality 一起，足以完全确定临界初始化超参数。

让我们把上述讨论翻译成数学。为此，把完整核矩阵投影到如下基会很方便：

$ K_(alpha_1 alpha_2)^(\( ell \)) = mat(delim: "(", K_(+ +)^(\( ell \)), K_(+ -)^(\( ell \)); K_(- +)^(\( ell \)), K_(- -)^(\( ell \))) = K_(\[ 0 \])^(\( ell \)) gamma_(alpha_1 alpha_2)^(\[ 0 \]) + K_(\[ 1 \])^(\( ell \)) gamma_(alpha_1 alpha_2)^(\[ 1 \]) + K_(\[ 2 \])^(\( ell \)) gamma_(alpha_1 alpha_2)^(\[ 2 \]) thin \, $<eq:kernel-expand-gamma>

其中我们引入了对称矩阵

$ gamma_(alpha_1 alpha_2)^(\[ 0 \]) equiv mat(delim: "(", 1, 1; 1, 1) thin \, med med med gamma_(alpha_1 alpha_2)^(\[ 1 \]) equiv mat(delim: "(", 1, 0; 0, - 1) thin \, med med med gamma_(alpha_1 alpha_2)^(\[ 2 \]) equiv mat(delim: "(", 1, - 1; - 1, 1) thin . $<eq:gamma_def>

在这个基中，核的分量为

$ K_(\[ 0 \])^(\( ell \)) = 1 / 4 [K_(+ +)^(\( ell \)) + K_(- -)^(\( ell \)) + 2 K_(+ -)^(\( ell \))] = bb(E) [1 / n_ell sum_(i = 1)^(n_ell) (frac(z_(i \; +)^(\( ell \)) + z_(i \; -)^(\( ell \)), 2))^2] thin \, $<eq:K0-decomposition>

$ K_(\[ 1 \])^(\( ell \)) = 1 / 2 [K_(+ +)^(\( ell \)) - K_(- -)^(\( ell \))] = 1 / 2 R^(\( ell \)) thin \, $<eq:K1-decomposition>

$ K_(\[ 2 \])^(\( ell \)) = 1 / 4 [K_(+ +)^(\( ell \)) + K_(- -)^(\( ell \)) - 2 K_(+ -)^(\( ell \))] = 1 / 4 D^(\( ell \)) thin . $<eq:K2-decomposition>

这个基是策略性地选取的，使 $K_(\[ 1 \])^(\( ell \))$ 和 $K_(\[ 2 \])^(\( ell \))$ 都对应两个不同输入的两个自然距离度量——大小之差 $R^(\( ell \))$ 与差的大小 $D^(\( ell \))$——并且二者在重合极限下都消失。剩下的分量 $K_(\[ 0 \])^(\( ell \))$ 度量两个第 $ell$ 层预激活的整体平均大小，或质心大小。

这个基还有两个以后会有用的好性质：（i）$K_(\[ 0 \])^(\( ell \))$ 和 $K_(\[ 2 \])^(\( ell \))$ 在两个输入宇称交换 $+ arrow.l.r -$ 下都是偶的（不变的），而 $K_(\[ 1 \])^(\( ell \))$ 是奇的，在 $+ arrow.l.r -$ 时改变符号 $K_(\[ 1 \])^(\( ell \)) arrow.r - K_(\[ 1 \])^(\( ell \))$；（ii）$gamma^(\[ a \])$ 矩阵是正交的。#footnote[这种对称性分解类似于物理学家用来按自旋组织粒子的张量分解。操作上，我们可以通过取样本指标迹并归一化，把任意 $2 times 2$ 矩阵 $M_(alpha beta)$ 投影到 $gamma^(\[ a \])$ 基中的分量 $M_(\[ a \])$：

$ M_(\[ a \]) = frac(sum_(alpha \, beta) M_(alpha beta) gamma_(beta alpha)^(\[ a \]), sum_(alpha \, beta) gamma_(alpha beta)^(\[ a \]) gamma_(beta alpha)^(\[ a \])) thin \, $<eq:trace-projection>

其中 $alpha \, beta in { + \, - }$。容易验证 $gamma_(alpha beta)^(\[ a \])$ 矩阵本身在这个内积 @eq:trace-projection 下正交。]

现在，让我们用这个新基讨论重合不动点 @eq:coincidental-solution 附近的扰动。这些扰动可以用两个无穷小分离的输入点 $x_(i \; +)$ 和 $x_(i \; -)$，围绕#strong[中点输入] $x_(i \; 0) equiv \( x_(i \; +) + x_(i \; -) \) \/ 2$ 扰动为

$ x_(i \; plus.minus) = x_(i \; 0) plus.minus 1 / 2 delta x_i thin . $<eq:x-pm>

非常自然地解释。这些预激活 $z_(i \; plus.minus)^(\( ell \)) equiv z_i^(\( ell \)) \( x_plus.minus \)$ 的动力学随后编码这些扰动信号通过网络随层深度 $ell$ 的演化。重合极限对应 $delta x_i arrow.r 0$；从该极限退回时，我们应该能把 $K_(\[ a \])^(\( ell \))$ 分量在它们重合极限值 $K_(\[ 0 \])^(\( ell \)) = K_00^(\( ell \))$ 和 $K_(\[ 1 \])^(\( ell \)) = K_(\[ 2 \])^(\( ell \)) = 0$ 附近展开。这导致展开

$ K_(\[ 0 \])^(\( ell \)) = K_00^(\( ell \)) + delta delta K_(\[ 0 \])^(\( ell \)) + O #h(-0.17em) (delta^4) thin \, $<eq:kernel-expand-1>

$ K_(\[ 1 \])^(\( ell \)) = delta K_(\[ 1 \])^(\( ell \)) + delta delta delta K_(\[ 1 \])^(\( ell \)) + O #h(-0.17em) (delta^5) thin \, $<eq:kernel-expand-2>

$ K_(\[ 2 \])^(\( ell \)) = delta delta K_(\[ 2 \])^(\( ell \)) + delta delta delta delta K_(\[ 2 \])^(\( ell \)) + O #h(-0.17em) (delta^6) thin \, $<eq:kernel-expand-3>

其中核扰动在 $delta x$ 中的阶数由前面的 $delta^p$ 表示，并且我们利用了分量 $K_(\[ a \])^(\( ell \))$ 在宇称对称 $+ arrow.l.r -$ 下的偶/奇行为来限制每个展开中出现的项。#footnote[当激活函数 $sigma \( z \)$ 足够平滑时这些展开有效。对 $mono("ReLU")$ 等非平滑激活函数，这些展开更复杂，但仍可分析。我们将在 @sec:finite_angle 中更详细地考虑这些微妙之处。] <foot:kink1> 接下来，我们用这些展开来确定领头扰动 $delta K_(\[ 1 \])^(\( ell \))$ 和 $delta delta K_(\[ 2 \])^(\( ell \))$ 围绕其不动点值的行为是指数的、幂律的还是常数。

为此，我们需要按 $delta$ 逐阶展开原始核递归 @eq:kernel-recursion-reminder。在踏上代数旅程之前，先想想应该预期什么。在 $delta$ 的零阶，我们只会恢复单输入核递归 @eq:kernel-diagonal：

$ K_00^(\( ell + 1 \)) = C_b + C_W g #h(-0.17em) (K_00^(\( ell \))) thin . $

这应当使我们在单输入分析中的记号选择不再神秘，因为 $K_00^(\( ell \))$ 只是单个输入 $x_0$ 的核，而这个输入对应一对输入的中点 $x_(+) \, x_(-)$（见 @eq:x-pm）。往后我们将把 $K_00^(\( ell \))$ 称为#strong[中点核]。#footnote[我们注意到 $K_(\[ 0 \])^(\( ell \))$ 是第 $ell$ 层预激活 $\( z_(i \; +)^(\( ell \)) + z_(i \; -)^(\( ell \)) \) \/ 2$ 中点的核，与中点输入 $x_0$ 传播到第 $ell$ 层所得的预激活的中点核 $K_00^(\( ell \))$ 并不完全相同。差别由 @eq:kernel-expand-1 表达，并且在 $delta$ 展开的领头阶量中可以忽略。]

接下来，在 $delta$ 的一阶，我们将得到递归

$ delta K_(\[ 1 \])^(\( ell + 1 \)) = chi_parallel #h(-0.17em) (K_00^(\( ell \))) delta K_(\[ 1 \])^(\( ell \)) thin . $<eq:K1_naive>

这是可以预期的。由于宇称对称性，$delta K_(\[ 1 \])^(\( ell + 1 \))$ 在这一阶只能正比于 $delta K_(\[ 1 \])^(\( ell \))$，而比例因子必定正是平行磁化率，因为 $K_(\[ 1 \])^(\( ell \)) = 1 / 2 [K_(+ +)^(\( ell \)) - K_(- -)^(\( ell \))]$ 的行为与单输入核相同：如果单输入核呈指数行为，那么这个差也应如此。

最后，在 $delta$ 的二阶，我们预期形如

$ delta delta K_(\[ 2 \])^(\( ell + 1 \)) = ["某量"] delta delta K_(\[ 2 \])^(\( ell \)) + ["某量"'] (delta K_(\[ 1 \])^(\( ell \)))^2 + ["某量"''] delta delta K_(\[ 0 \])^(\( ell \)) thin \, $<eq:K2_naive>

的递归，这是给定 $delta delta K_(\[ 2 \])^(\( ell \))$ 偶宇称对称性下它能取的最一般形式，其中 $["某些量"]$ 可以是单输入核 $K_00^(\( ell \))$ 的函数。在本小节余下部分，我们将推导 $["某量"]$ 和 $["某量"']$ 的形式，同时证明由于 $gamma_(alpha beta)^(\[ a \])$ 矩阵的正交性，$["某量"'']$ 消失。

即使在这个启发式分析层面，方程组的自举性质也应已清楚。首先，我们求出中点核 $K_00^(\( ell \))$ 的解，它随后通过 @eq:K1_naive 自举出 $delta K_(\[ 1 \])^(\( ell \))$ 的层依赖；后者的解又输入 @eq:K2_naive，并与 $K_00^(\( ell \))$ 一起自举出 $delta delta K_(\[ 2 \])^(\( ell \))$ 的层依赖。换句话说，我们不必同时面对三个耦合非线性递归，而可以逐一求解解耦后的递归。

==== 推导自举递归
<deriving-bootstrapped-recursions>
现在让我们踏上代数旅程。目标是把核递归 @eq:kernel-recursion-reminder 展开到 $delta$ 的二阶。这需要把 $⟨sigma \( z_(+) \) sigma \( z_(+) \)⟩_(K^(\( ell \)))$、$⟨sigma \( z_(-) \) sigma \( z_(-) \)⟩_(K^(\( ell \)))$ 和 $⟨sigma \( z_(+) \) sigma \( z_(-) \)⟩_(K^(\( ell \)))$ 计算到该阶，它们都是二维高斯积分。与其分别处理所有这些高斯积分，我们不如计算任意函数 $⟨F (z_(+) \, z_(-))⟩_(K^(\( ell \)))$ 的高斯期望，然后代入 $F (z_(+) \, z_(-)) = sigma \( z_(+) \) sigma \( z_(+) \)$、$sigma \( z_(-) \) sigma \( z_(-) \)$ 或 $sigma \( z_(+) \) sigma \( z_(-) \)$。此外，我们会发现这个一般表达式 $⟨F (z_(+) \, z_(-))⟩_(K^(\( ell \)))$ 在后续章节会派上用场。

为了计算这个高斯期望，自然应在核的本征基中写出积分，而不是在 $(z_(+) \, z_(-))$ 坐标中。把这样的正交归一 eigenvectors 记为 ${hat(e)^u \, hat(e)^w}$，它们满足本征方程

$ sum_(beta = plus.minus) K_(alpha beta)^(\( ell \)) hat(e)_beta^u = lambda_u hat(e)_alpha^u thin \, #h(2em) sum_(beta = plus.minus) K_(alpha beta)^(\( ell \)) hat(e)_beta^w = lambda_w hat(e)_alpha^w thin \, $<eq:eigen-equation-you-know>

本征值分别为 $lambda_u$ 和 $lambda_w$。变换到由

$ z_alpha \( u \, w \) = u hat(e)_alpha^u + w hat(e)_alpha^w thin \, $<eq:coordinate_transformation>

定义的坐标 $\( u \, w \)$，高斯期望变为

$ ⟨F #h(-0.17em) (z_(+) \, z_(-))⟩_(K^(\( ell \))) = frac(integral d u d w med exp #h(-0.17em) (- frac(u^2, 2 lambda_u) - frac(w^2, 2 lambda_w)) F #scale(x: 180%, y: 180%)[\(] z_(+) (u \, w) \, med z_(-) (u \, w) #scale(x: 180%, y: 180%)[\)], integral d u d w med exp #h(-0.17em) (- frac(u^2, 2 lambda_u) - frac(w^2, 2 lambda_w))) thin . $<eq:diagonalized-gaussian-integral-in-abstract>

正如我们在 @sec:perturbation 中所讨论的，这个方程表达了这样一个观念：$\( u \, w \)$ 坐标基使核对角化，从而分布分解为 $p \( z_(+) \, z_(-) \) = p \( u \) p \( w \)$。分母中的积分表示这个因子化高斯期望的归一化因子。

现在，我们需要实际确定本征值 $lambda_u$、$lambda_w$ 和本征向量 ${hat(e)^u \, hat(e)^w}$。我们从现在已经熟悉的重合极限 $delta arrow.r 0$ 开始微扰本征分析。正如我们在 @eq:kernel-expand-1 附近所讨论的，在这个极限下核是退化的：

$ K_(alpha beta)^(\( ell \)) = K_00^(\( ell \)) gamma_(alpha beta)^(\[ 0 \]) = K_00^(\( ell \)) mat(delim: "(", 1, 1; 1, 1) thin \, $

其中 $gamma_(alpha beta)^(\[ 0 \])$ 分量等于中点核 $K_(\[ 0 \])^(\( ell \)) = K_00^(\( ell \))$，其他分量消失。这样的矩阵有归一化本征向量

$ hat(e)_alpha^u = 1 / sqrt(2) vec(1, 1) thin \, #h(2em) "与" #h(2em) hat(e)_alpha^w = 1 / sqrt(2) vec(1, - 1) thin \, $<eq:eigen-degenerate>

本征值分别为 $lambda_u = 2 K_00^(\( ell \))$ 和 $lambda_w = 0$。#footnote[这里 $w$ 的零本征值表示矩阵退化。这意味着 $w$ 坐标的分布由狄拉克 δ 函数给出，$p \( w \) = delta \( w \)$，表明在此极限下真的只有一个输入。]

接下来，让我们从重合极限退回，回看 $K_(\[ 0 \, 1 \, 2 \])^(\( ell \))$ 围绕中点核的 $delta$ 展开 @eq:kernel-expand-1——@eq:kernel-expand-3。对本征向量 $hat(e)_plus.minus^(u \, w)$ 和本征值 $lambda_(u \, w)$ 作类似展开，我们可以逐阶求解本征方程 @eq:eigen-equation-you-know。#footnote[对物理学家，注意这是量子力学中二阶定态微扰论。] 完成这些展开（在页边——或者如果这不是你自己的书——在私人笔记本中）并求解 @eq:eigen-equation-you-know 到二阶，我们得到归一化本征向量

$ hat(e)_alpha^u & = vec(hat(e)_(+)^u, hat(e)_(-)^u) = 1 / sqrt(2) vec(1 + frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \))) - 1 / 8 (frac(delta K_(\[ 1 \])^(\( ell \)), K_00^(\( ell \))))^2, 1 - frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \))) - 1 / 8 (frac(delta K_(\[ 1 \])^(\( ell \)), K_00^(\( ell \))))^2) + O #h(-0.17em) (delta^3) thin \,\
hat(e)_alpha^w & = vec(hat(e)_(+)^w, hat(e)_(-)^w) = 1 / sqrt(2) vec(1 - frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \))) - 1 / 8 (frac(delta K_(\[ 1 \])^(\( ell \)), K_00^(\( ell \))))^2, - 1 - frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \))) + 1 / 8 (frac(delta K_(\[ 1 \])^(\( ell \)), K_00^(\( ell \))))^2) + O #h(-0.17em) (delta^3) thin \, $<eq:kernel-eigenvectors>

和相应本征值

$ lambda_u & = 2 K_00^(\( ell \)) + 2 delta delta K_(\[ 0 \])^(\( ell \)) + frac((delta K_(\[ 1 \])^(\( ell \)))^2, 2 K_00^(\( ell \))) + O #h(-0.17em) (delta^4) thin \,\
lambda_w & = 2 delta delta K_(\[ 2 \])^(\( ell \)) - frac((delta K_(\[ 1 \])^(\( ell \)))^2, 2 K_00^(\( ell \))) + O #h(-0.17em) (delta^4) thin . $<eq:kernel-eigs>

即使你没有私人笔记本，也很容易在草稿纸上验证 @eq:kernel-eigenvectors 和 @eq:kernel-eigs 把 @eq:eigen-equation-you-know 解到 $O #h(-0.17em) (delta^2)$。

现在，解出本征问题后，我们可以实施坐标变换。在此之前，注意 $u$ 坐标与坐标 $z_0$ 密切相关，后者是对应中点输入的预激活。这使得用 $z_0$ 作为坐标而不是 $u$ 非常自然。我们可以通过把 $u$ 重新缩放为

$ frac(u^2, 2 lambda_u) = frac(z_0^2, 2 K_00^(\( ell \))) thin \, $

来实现，并在积分 @eq:diagonalized-gaussian-integral-in-abstract 中换变量，使 $u$ 上的高斯积分变成 $z_0$ 上的高斯积分，方差由中点核 $K_00^(\( ell \))$ 给出。经过这个缩放，完整坐标变换变为

$ z_plus.minus \( z_0 \, w \) = z_0 #h(-0.17em) [1 plus.minus (frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \)))) + (frac(delta delta K_(\[ 0 \])^(\( ell \)), 2 K_00^(\( ell \)))) + O #h(-0.17em) (delta^3) med] + w / sqrt(2) [plus.minus 1 + O #h(-0.17em) (delta)] thin . $<eq:new-coordinate-transformation>

这里，我们可以把方括号中乘 $w$ 的项截断在 $O #h(-0.17em) (1)$，因为 $w$ 坐标均值为零、方差为 $lambda_w = O #h(-0.17em) (delta^2)$。这意味着在进行 $w$ 积分时，正比于 $w^0$ 的项为 $O #h(-0.17em) (1)$ 阶，正比于 $w^2$ 的项为 $O #h(-0.17em) (delta^2)$ 阶，更高阶项是次领头的，当然所有奇次项都消失。相反，$z_0$ 坐标均值为零、方差为 $K_00^(\( ell \)) = O #h(-0.17em) (1)$，因此我们实际上需要保留到 $O #h(-0.17em) (delta^2)$ 的项。

接下来，我们需要把这个表达式 @eq:new-coordinate-transformation 代入任意函数

$ F #h(-0.17em) (z_(+) \, z_(-)) = F #scale(x: 180%, y: 180%)[\(] z_(+) #h(-0.17em) (z_0 \, w) #h(-0.17em) \, med z_(-) #h(-0.17em) (z_0 \, w) #scale(x: 180%, y: 180%)[\)] thin \, $<eq:function-in-new-coordinate>

现在视作两个独立高斯变量 $z_0$ 和 $w$ 的函数，并对它们积分。为此，首先需要在 $F #h(-0.17em) (z_0 \, z_0)$ 附近对 $delta$ 和 $w$ 都作泰勒展开。这给出

$  & F #h(-0.17em) (z_(+) \, z_(-)) thin\
= & F #h(-0.17em) (z_0 \, z_0) + z_0 (frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \)))) (partial_(+) - partial_(-)) F + z_0 (frac(delta delta K_(\[ 0 \])^(\( ell \)), 2 K_00^(\( ell \)))) (partial_(+) + partial_(-)) F thin\
 & + z_0^2 (frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \))))^2 frac((partial_(+) - partial_(-))^2 F, 2) + w^2 / 2 frac((partial_(+) - partial_(-))^2 F, 2) thin\
 & + \( "含奇数个" w \) + O #h(-0.17em) (delta^3 \, w^2 delta \, w^4) thin \, $<eq:expectation-of-general-F>

其中简写 $partial_(+)^p partial_(-)^q F equiv partial_(+)^p partial_(-)^q F \( z_(+) \, z_(-) \) \|_(z_(+) = z_(-) = z_0)$。关于 $w$ 的高斯积分很容易计算，只需把 $w^2$ 替换为其方差 $lambda_w$（@eq:kernel-eigs）。最后，我们把最终答案用变量 $z_0$ 的单变量高斯期望表达——回忆它的方差由标量中点核 $K_00^(\( ell \))$ 给出——得到

$  & ⟨F \( z_(+) \, z_(-) \)⟩_(K^(\( ell \))) thin\
= & ⟨F \( z_0 \, z_0 \)⟩_(K_00^(\( ell \))) + (frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \)))) ⟨z_0 (partial_(+) - partial_(-)) F⟩_(K_00^(\( ell \))) + (frac(delta delta K_(\[ 0 \])^(\( ell \)), 2 K_00^(\( ell \)))) ⟨z_0 (partial_(+) + partial_(-)) F⟩_(K_00^(\( ell \))) thin\
 & + 1 / 2 ⟨[delta delta K_(\[ 2 \])^(\( ell \)) + (frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \))))^2 (z_0^2 - K_00^(\( ell \)))] (partial_(+) - partial_(-))^2 F⟩_(K_00^(\( ell \))) + O #h(-0.17em) (delta^3) thin . $<eq:F-expectaiton-final>

这就完成了对一般期望的计算。

为了应用这个公式计算核递归 @eq:kernel-recursion-reminder 中的期望 $⟨sigma \( z_alpha \) sigma \( z_beta \)⟩_(K^(\( ell \)))$，回忆 @eq:gamma_def 中 gamma 矩阵的定义并注意

$ [sigma \( z_alpha \) sigma \( z_beta \)] \|_(z_(+) = z_(-) = z_0) & = sigma \( z_0 \) sigma \( z_0 \) gamma_(alpha beta)^(\[ 0 \]) thin \,\
{(partial_(+) - partial_(-)) [sigma \( z_alpha \) sigma \( z_beta \)]} \|_(z_(+) = z_(-) = z_0) & = 2 sigma' \( z_0 \) sigma \( z_0 \) gamma_(alpha beta)^(\[ 1 \]) thin \,\
{(partial_(+) + partial_(-)) [sigma \( z_alpha \) sigma \( z_beta \)]} \|_(z_(+) = z_(-) = z_0) & = 2 sigma' \( z_0 \) sigma \( z_0 \) gamma_(alpha beta)^(\[ 0 \]) thin \,\
{(partial_(+) - partial_(-))^2 [sigma \( z_alpha \) sigma \( z_beta \)]} \|_(z_(+) = z_(-) = z_0) & = 2 sigma'' \( z_0 \) sigma \( z_0 \) gamma_(alpha beta)^(\[ 0 \]) + 2 sigma' \( z_0 \) sigma' \( z_0 \) gamma_(alpha beta)^(\[ 2 \]) thin . $

把它们分别代入一般表达式 @eq:F-expectaiton-final，我们得到

$  & ⟨sigma \( z_alpha \) sigma \( z_beta \)⟩_(K^(\( ell \))) thin\
= & [⟨sigma \( z_0 \) sigma \( z_0 \)⟩_(K_00^(\( ell \))) + O #h(-0.17em) (delta^2)] gamma_(alpha beta)^(\[ 0 \]) thin\
+ & [(frac(delta K_(\[ 1 \])^(\( ell \)), K_00^(\( ell \)))) ⟨z_0 sigma' \( z_0 \) sigma \( z_0 \)⟩_(K_00^(\( ell \)))] gamma_(alpha beta)^(\[ 1 \]) thin\
+ & [delta delta K_(\[ 2 \])^(\( ell \)) ⟨sigma' \( z_0 \) sigma' \( z_0 \)⟩_(K_00^(\( ell \))) + (frac(delta K_(\[ 1 \])^(\( ell \)), 2 K_00^(\( ell \))))^2 ⟨(z_0^2 - K_00^(\( ell \))) sigma' \( z_0 \) sigma' \( z_0 \)⟩_(K_00^(\( ell \)))] gamma_(alpha beta)^(\[ 2 \]) thin . $<eq:useful-much-later-too>

矩阵 $⟨sigma \( z_alpha \) sigma \( z_beta \)⟩_(K^(\( ell \)))$ 在 $gamma_(alpha beta)^(\[ a \])$ 基中的系数可以直接从上面的表达式读出。因此，把它代入完整核递归 @eq:kernel-recursion-reminder 的右边，我们可以把该方程左边在这个基中展开为

$ K_(alpha beta)^(\( ell + 1 \)) = K_(\[ 0 \])^(\( ell + 1 \)) gamma_(alpha beta)^(\[ 0 \]) + K_(\[ 1 \])^(\( ell + 1 \)) gamma_(alpha beta)^(\[ 1 \]) + K_(\[ 2 \])^(\( ell + 1 \)) gamma_(alpha beta)^(\[ 2 \]) thin \, $

并令两边相等，求出这个基中每个分量的递归。结果就在下面。

==== 小结
<summary>
刚才我们解释了如何推导递归

$ K_00^(\( ell + 1 \)) = C_b + C_W thin g #h(-0.17em) (K_00^(\( ell \))) thin \, $<K0>

$ delta K_(\[ 1 \])^(\( ell + 1 \)) = chi_parallel #h(-0.17em) (K_00^(\( ell \))) delta K_(\[ 1 \])^(\( ell \)) thin \, $<K1>

$ delta delta K_(\[ 2 \])^(\( ell + 1 \)) = chi_perp #h(-0.17em) (K_00^(\( ell \))) delta delta K_(\[ 2 \])^(\( ell \)) + h #h(-0.17em) (K_00^(\( ell \))) (delta K_(\[ 1 \])^(\( ell \)))^2 thin . $<K2>

这里现在已经熟悉的辅助函数 @eq:helper_first 定义为

$ g #h(-0.17em) (K) = ⟨sigma \( z \) thin sigma \( z \)⟩_K thin \, $<eq:g-function>

我们已在 @eq:chi_parallel_first 中遇到的平行磁化率为

$ chi_parallel \( K \) = C_W g' \( K \) = frac(C_W, 2 K^2) ⟨sigma \( z \) thin sigma \( z \) (z^2 - K)⟩_K = C_W / K ⟨z thin sigma' \( z \) thin sigma \( z \)⟩_K thin \, $<eq:chi-parallel>

#strong[垂直磁化率]新引入为

$ chi_perp \( K \) equiv C_W ⟨sigma' \( z \) thin sigma' \( z \)⟩_K thin \, $<eq:chi-perp>

而从扰动 $delta K_(\[ 1 \])^(\( ell \))$ 生成扰动 $delta delta K_(\[ 2 \])^(\( ell + 1 \))$ 的辅助函数为

$ h #h(-0.17em) (K) equiv frac(C_W, 4 K^2) ⟨sigma' \( z \) thin sigma' \( z \) (z^2 - K)⟩_K = 1 / 2 frac(d, d K) chi_perp \( K \) thin . $<eq:h-function>

在 @eq:chi-parallel 和 @eq:h-function 的最后步骤中，我们使用了单变量高斯期望的如下恒等式：

$ frac(d, d K) [1 / sqrt(2 pi K) integral_(- oo)^oo d z thin e^(- frac(z^2, 2 K)) F \( z \)] = & frac(1, 2 K^2) [1 / sqrt(2 pi K) integral_(- oo)^oo d z thin e^(- frac(z^2, 2 K)) F \( z \) \( z^2 - K \)] thin\
= & frac(1, 2 K) [1 / sqrt(2 pi K) integral_(- oo)^oo d z thin e^(- frac(z^2, 2 K)) z frac(d, d z) F \( z \)] thin \, $<eq:gaussian-integration-by-parts-formula>

其中从第一行到第二行进行了分部积分。这三个递归 @K0——@K2 足以完全确定初始化超参数并把网络调到临界。

第一个方程 @K0 是中点核 $K_00^(\( ell \))$ 的递归。为分析这个方程，我们寻找满足 $K_00^star.op = C_b + C_W g #h(-0.17em) (K_00^star.op)$ 的不动点值 $K_00^star.op$，然后在该不动点附近线性化为 $K_00^(\( ell \)) = K_00^star.op + Delta K_00^(\( ell \))$。这样做，我们看到 $Delta K_00^(\( ell + 1 \)) = chi_parallel #h(-0.17em) (K_00^star.op) Delta K_00^(\( ell \)) + O #h(-0.17em) (Delta^2)$，并认识到平行磁化率 $chi_parallel #h(-0.17em) (K_00^star.op)$ 支配偏离不动点值 $K_00^star.op$ 的扰动 $Delta K_00^(\( ell \))$ 的增长/衰减。

第二个方程 @K1 是第一方程 @K0 的伪装，因为 $delta K_(\[ 1 \])^(\( ell \))$ 分量是两个输入预激活大小之差 $R^(\( ell \)) = (K_(+ +)^(\( ell \)) - K_(- -)^(\( ell \))) \/ 2$ 的领头项。因此，同一磁化率 $chi_parallel #h(-0.17em) (K_00^(\( ell \)))$ 支配其增长/衰减。另一种视角是：$delta K_(\[ 1 \])^(\( ell \))$ 分量可以通过考虑一个与原输入 $x_(i \; 0)$ 平行的扰动 $delta x_i prop x_(i \; 0)$ 来生成，它造成两个输入范数之差。这一偏差自然由 $R^(\( ell \))$ 度量，而设 $chi_parallel #h(-0.17em) (K_00^star.op) = 1$ 确保这样的扰动既不指数爆炸也不指数消失。经过漫长旅程，这解释了为什么我们称这种磁化率为#emph[平行]。

第三个递归 @K2 是新东西，控制两个输入之差大小 $D^(\( ell \)) = 4 delta delta K_(\[ 2 \])^(\( ell \)) + O #h(-0.17em) (delta^4)$ 的层依赖。正如 @K2 右边两项所示，第 $ell + 1$ 层的这种扰动由第 $ell$ 层的两类扰动产生。一项 $prop #h(-0.17em) (delta K_(\[ 1 \])^(\( ell \)))^2$ 由第 $ell$ 层具有不同范数的预激活生成。另一项 $prop delta delta K_(\[ 2 \])^(\( ell \))$ 由第 $ell$ 层具有非零差 $D^(\( ell \))$ 的预激活生成，即使预激活具有相同范数也存在。这种无穷小区域中的同范数扰动对应与中点输入#emph[垂直]的输入扰动，即 $sum_(i = 1)^(n_0) x_(i \; 0) thin delta x_i = 0$。垂直磁化率 $chi_perp #h(-0.17em) (K_00^star.op)$ 决定这类垂直扰动的动力学。#footnote[另一种观点是，对给定网络实例，这个垂直磁化率 $chi_perp #h(-0.17em) (K_00^(\( ell \)))$ 控制预激活相对于输入变化的改变。要看出这一点，注意距离 $D^(\( ell \))$ 在扰动领头阶可以改写为

$ D^(\( ell \)) = 1 / n_ell sum_(i = 1)^(n_ell) bb(E) [(z_(i \; +)^(\( ell \)) - z_(i \; -)^(\( ell \)))^2] = 1 / n_ell sum_(i = 1)^(n_ell) bb(E) [(sum_(j = 1)^(n_0) frac(d z_(i \; 0)^(\( ell \)), d x_(j \; 0)) delta x_j)^2 med] + O #h(-0.17em) (delta^4) thin . $

这使量 $chi_perp #h(-0.17em) (K_00^star.op)$ 对控制臭名昭著的#emph[梯度爆炸与消失问题]很有意义，我们将在 @ch:eft-ntk 中把这一视角具体化。] <footnote:Jacobian> 由于非零距离 $D^(\( ell \))$ 对于能够比较和对比传播到第 $ell$ 层后的两个输入 $x_(i \; plus.minus)$ 至关重要，我们需要确保这个量表现良好。为避免指数行为，我们要求 $chi_perp #h(-0.17em) (K_00^star.op) = 1$。

综合起来，我们的临界性一般概念要求以下两个条件成立#footnote[注意这进一步强调了系综的必要性。在 @sec:MLP_distribution 中，我们通过指出#emph[零初始化] $b_i^(\( ell \)) = W_(i j)^(\( ell \)) = 0$ 不能打破一层中 $n_ell$ 个神经元的置换对称性来引入初始化分布的动机。这里我们更一般地看到，任何零均值确定性（即 $C_W = 0$）权重分布——包括零初始化——都无法满足临界性条件 $chi_parallel = chi_perp = 1$，因为两个磁化率 @eq:chi-parallel 和 @eq:chi-perp 都正比于 $C_W$。这样的零权重初始化总是会经历向 $K_00^star.op = C_b$ 处平凡不动点的指数衰减。] <footnote:zero-init-and-criticality>

$ chi_parallel #h(-0.17em) (K_00^star.op) = 1 thin \, #h(2em) chi_perp #h(-0.17em) (K_00^star.op) = 1 med \, $<eq:criticality-conditions>

其中中点核的不动点值 $K_00^star.op$ 由

$ K_00^star.op = C_b + C_W g #h(-0.17em) (K_00^star.op) thin . $

隐式定义。这些条件足以确保整个核矩阵在领头阶被保留，即

$ Delta K_00^(\( ell + 1 \)) = Delta K_00^(\( ell \)) + O #h(-0.17em) (Delta^2) thin \, #h(2em) K_(\[ 1 \])^(\( ell + 1 \)) = K_(\[ 1 \])^(\( ell \)) + O #h(-0.17em) (delta^3) thin \, #h(2em) K_(\[ 2 \])^(\( ell + 1 \)) = K_(\[ 2 \])^(\( ell \)) + O #h(-0.17em) (delta^4) thin . $

这把我们在深度线性网络中讨论的临界性概念推广了。@ch:deep-linear-eft 在接下来的两节中，我们将给出对任意非线性激活函数寻找这些临界初始化超参数 $\( C_b \, C_W \)^("临界")$ 的处方。

== 尺度不变激活的临界性
<sec:scale-invariant-eft>
现在，让我们应用刚发展的形式体系，把临界性分析推广到#emph[尺度不变]激活函数。回忆 @sec:activations：尺度不变激活函数满足

$ sigma \( lambda z \) = lambda sigma \( z \) thin \, $<eq:scale-invariant-def-eft-chapter>

对任意正缩放 $lambda > 0$ 成立，并且总取形式

$ sigma \( z \) = cases(delim: "{", a_(+) z thin \, & z gt.eq 0 thin \,, a_(-) z thin \, & z < 0 thin .) $<eq:scale-invariant-one-kink>

提醒一下，这类激活包括 $mono("linear")$ 激活（取 $a_(+) = a_(-) = 1$）以及 $mono("ReLU")$（取 $a_(+) = 1$ 和 $a_(-) = 0$）。

这些激活函数特别简单之处在于，临界性条件 @eq:criticality-conditions 即 $chi_parallel #h(-0.17em) (K_00^(\( ell \))) = chi_perp #h(-0.17em) (K_00^(\( ell \))) = 1$ 可以精确求解。首先，我们可以容易地计算 $g \( K \)$（@eq:g-function），它化为实半直线上的两个高斯积分乘以偶多项式，给出

$ g \( K \) = A_2 K thin \, $<eq:needed-to-recall-in-kernel-learning-chapter-I>

其中引入了一个依赖激活函数的常数

$ A_2 equiv frac(a_(+)^2 + a_(-)^2, 2) thin . $

由 @eq:chi-parallel，我们看到可以通过对该表达式关于 $K$ 求导再乘以 $C_W$ 来求 $chi_parallel \( K \)$。检查 @eq:chi-perp，我们看到为得到 $chi_perp \( K \)$，可以在实半直线上再做两个简单高斯积分。合在一起，我们求得两个磁化率相等且与 $K_00^(\( ell \))$ 无关：

$ chi_parallel #h(-0.17em) (K_00^(\( ell \))) = chi_perp #h(-0.17em) (K_00^(\( ell \))) = A_2 C_W equiv chi thin . $<eq:needed-to-recall-in-kernel-learning-chapter-II>

最后，$h \( K \)$（@eq:h-function）恒为零，因为它是 $chi_perp \( K \)$ 的导数。

有了这些，我们可以把尺度不变激活的一般核递归 @K0、@K1、@K2 写为

$ K_00^(\( ell + 1 \)) = C_b + chi K_00^(\( ell \)) thin \, $<eq:recursion-scale-invariant-spin-0>

$ delta K_(\[ 1 \])^(\( ell + 1 \)) = chi delta K_(\[ 1 \])^(\( ell \)) thin \, $

$ delta delta K_(\[ 2 \])^(\( ell + 1 \)) = chi delta delta K_(\[ 2 \])^(\( ell \)) thin . $<eq:scale-invariant-perpendicular-naive>

这些很容易求解。正如初始化超参数 $C_W$ 在 @sec:criticality_DLN 中支配核爆炸与消失问题，这里的常数磁化率 $chi = A_2 C_W$ 支配同一问题：

- 如果 $chi > 1$，所有量在 $ell$ 中指数爆炸，趋向无穷处的平凡不动点。

- 如果 $chi < 1$，核的不动点值由 $K_00^star.op = frac(C_b, 1 - chi)$ 给出，不动点附近所有扰动随 $ell$ 指数消失。

- 如果 $C_W = 1 \/ A_2$ 且 $C_b = 0$，则网络处于临界。不仅每个扰动都保持常数，#footnote[需要提出一个告诫。虽然预激活范数 $K_(\[ 0 \])^(\( ell \))$ 和平行扰动 $K_(\[ 1 \])^(\( ell \))$ 的恒定性是精确的，但 $K_(\[ 2 \])^(\( ell \))$ 的恒定性是我们无穷小扰动分析的产物。事实上，@sec:finite_angle 中对非线性尺度不变激活函数的有限角度分析描述了 $K_(\[ 2 \])^(\( ell \))$ 如何从大 $ell$ 时的幂律衰减 $tilde.op 1 \/ ell^2$ 交叉过渡而来，对小的 $ell$ 近乎常数。简言之，在 @sec:criticality_DLN 中看到的整个核矩阵的保持是 $mono("linear")$ 激活的特殊性质；对非线性尺度不变激活函数，某些可观测量会有缓慢的幂律衰减。这种幂律行为与指数行为相比相当良性，是临界点的典型特征。] <foot:kink2> 而且任何 $K_00^star.op$ 值都充当非平凡不动点，即存在#emph[一条非平凡不动点线]。#footnote[对物理学家，注意类似的固定点线常出现在具有恰当边缘变形的尺度不变场论中。] 特别地，不动点的值由

  $ K_00^star.op = 1 / A_2 (1 / n_0 sum_(i = 1)^(n_0) x_(i \; 0)^2) thin . $<eq:chapter-5-scale-invariant-kernel-fixed>

  给出。

- 如果 $C_W = 1 \/ A_2$ 且 $C_b > 0$，则在这个无穷小分析层面 $delta K_(\[ 1 \])^(\( ell \))$ 和 $delta delta K_(\[ 2 \])^(\( ell \))$ 保持常数。然而 $K_00^(\( ell \))$ 线性增长向无穷处的非平凡不动点，速率由 $C_b$ 设定。由于核没有表现出任何指数行为，这样的网络在广义上处于临界。这种#strong[半临界性]产生一条由 $C_b$ 参数化的#emph[半临界初始化超参数线]，位于 $\( C_b \, C_W \)$ 张成的超参数平面中。

总之，这项研究推广了 @sec:criticality_DLN 中对深度线性网络的分析，并确定

$ (C_b \, C_W)^("临界") = (0 \, 1 / A_2) thin \, $<eq:criticality_scale_invariant>

（其中 $A_2 = \( a_(+)^2 + a_(-)^2 \) \/ 2$）为尺度不变激活函数的临界初始化超参数。#footnote[我们在这里看到，在 @ch:deep-linear-eft 中对深度线性网络的 $C_b = 0$ 简化是完全合理的，#emph[事后看来]。] 对 $mono("ReLU")$ 激活函数，这再现了 #emph[Kaiming 初始化] $(C_b \, C_W)^("临界") = \( 0 \, 2 \)$ \[48\]。

== 超越尺度不变激活的普适性
<sec:non-scale-invariant-eft>
上一节处理的所有激活函数都共享一个相当特殊的性质：尺度不变性 @eq:scale-invariant-def-eft-chapter。这一性质导致平行与垂直磁化率相等且与核无关，$chi_parallel \( K \) = chi$ 和 $chi_perp \( K \) = chi$，从而使我们能大幅简化这些激活函数的临界性分析。#footnote[与核无关的性质直接来自尺度不变性，因为任何依赖都会把尺度引入问题。] 这样的分析表明，配备尺度不变激活函数的网络在临界点处会在#emph[表征群流]下表现相似。

在理论物理中，临界点处行为相似的系统称为属于同一#strong[普适类]。#footnote[描述的这类系统的有效作用量在迭代粗粒化下收敛，使得在长程尺度上这些系统共享相同的底层数学模型或#emph[有效理论]，与特定系统的微观细节无关。这种现象称为#strong[普适性] \[49\]。我们在此借用了该术语。]

这促使我们使用同样的术语“普适类”来刻画在表征群流下共享相同极限行为的激活函数，从而推进我们在 @sec:marginalization-group-flow 中开始的#emph[RG 流与 RG 流]之间的联系。形成一个普适类的激活函数在流经许多层后会有完全相同的有效描述，意味着描述预激活分布的有效理论与特定激活函数的细节无关。普适性的力量在于，一个#emph[单一的]有效理论让我们能理解同一普适类中许多不同激活函数的临界性。

显然，所有尺度不变激活函数形成一个普适类。然而，使我们可以轻松分析这个#strong[尺度不变普适类]的简化——例如磁化率与核无关——对其他激活函数并不成立。对 $mono("sigmoid")$、$mono("tanh")$ 或 $mono("SWISH")$ 等激活函数，我们需要发展更一般的算法来寻找临界初始化超参数。在 @subsec:strategize 中，我们将说明该算法如何工作，然后在 @subsec:no_thinking_no_money、@subsec:tanh_univ 和 @subsec:half_stability 中分析具体激活函数。

=== 一般策略
<subsec:strategize>
让我们从一些回忆开始。如最近在 @sec:bootstrapping 中讨论的，对初始化超参数 $C_b$ 和 $C_W$ 的一般选择，单输入 $x_0$ 的核递归

$ K_00^(\( ell + 1 \)) = C_b + C_W g #h(-0.17em) (K_00^(\( ell \))) thin \, $<eq:kernel_rec>

有不动点解满足

$ K_00^star.op = C_b + C_W g #h(-0.17em) (K_00^star.op) thin \, $<eq:kernel_fixed_eq>

其中辅助函数

$ g #h(-0.17em) (K) equiv ⟨sigma \( z \) sigma \( z \)⟩_K thin \, $<eq:helper-function-general-strategy>

被理解为核值 $K$ 的函数。我们的目标是找到临界初始化超参数，使相关的不动点值 $K_00^star.op = K_00^star.op #h(-0.17em) (C_b \, C_W)$ 给出 $chi_parallel #h(-0.17em) (K_00^star.op) = chi_perp #h(-0.17em) (K_00^star.op) = 1$。

我们实际如何找到这些临界值？概念上，最明显的路线——在@fig:tanh_critical 中对 $mono("tanh")$ 激活函数作了图示——是如下过程：

+ 对每对 $C_b$ 和 $C_W$ 值（$C_b gt.eq 0$、$C_W gt.eq 0$），求核的不动点值 $K_00^star.op = K_00^star.op #h(-0.17em) (C_b \, C_W)$，它由 $K_00^star.op = C_b + C_W g_0 #h(-0.17em) (K_00^star.op)$ 隐式定义，并满足约束 $K_00^star.op gt.eq 0$。

+ 用 $K_00^star.op #h(-0.17em) (C_b \, C_W)$ 计算 $chi_parallel #h(-0.17em) (K_00^star.op)$ 和 $chi_perp #h(-0.17em) (K_00^star.op)$，在 $\( C_b \, C_W \)$ 平面中扫描取值，直到两个临界性条件 $chi_parallel = 1$ 和 $chi_perp = 1$ 同时满足。

#figure([#block[
  #box(image("../images/algorithm_and_criticality_condition_tanh.pdf", width: 85.0%))
  ]],
  caption: [
    确定非平凡不动点的两种算法，以 $mono("tanh")$ 激活函数为例图示。#strong[左：] 条件 $chi_perp^star.op = 1$（实线）和 $chi_parallel^star.op = 1$（虚线）在 $\( C_W \, C_b \)$ 超参数平面中对 $mono("tanh")$ 激活函数定义的直线。这两条线的交给出临界初始化超参数 $\( C_W \, C_b \) = \( 1 \, 0 \)$。#strong[右：] 条件 @easycriticality 的左边作为 $K_00^star.op$ 的函数作图。所作曲线在 $K_00^star.op arrow.r 0$ 时达到 1。
  ]
)
<fig:tanh_critical>

然而，对一般激活函数，这个算法在数值和解析上都实际繁琐。为了得到更便于实现的算法，让我们稍微重新整理逻辑。首先注意，对候选不动点值 $K_00^star.op$，设

$ C_W = [⟨sigma' \( z \) sigma' \( z \)⟩_(K_00^star.op)]^(- 1) thin \, $<CWcri>

$ C_b = K_00^star.op - ⟨sigma \( z \) sigma \( z \)⟩_(K_00^star.op) / ⟨sigma' \( z \) sigma' \( z \)⟩_(K_00^star.op) thin \, $<Cbcri>

同时满足不动点方程 $K_00^star.op = C_b + C_W g_0 #h(-0.17em) (K_00^star.op)$ 和第一个临界性条件 $chi_perp #h(-0.17em) (K_00^star.op) = 1$。第二个临界性条件 $chi_parallel #h(-0.17em) (K_00^star.op) = 1$ 则等价于 $chi_perp #h(-0.17em) (K_00^star.op) \/ chi_parallel #h(-0.17em) (K_00^star.op) = 1$，即下面这个期望之比：

$ [frac(2 K^2 ⟨sigma' \( z \) sigma' \( z \)⟩_K, ⟨sigma \( z \) sigma \( z \) (z^2 - K)⟩_K)] #scale(x: 300%, y: 300%)[\|]_(K = K_00^star.op) = 1 thin \, $<easycriticality>

它与初始化超参数 $C_W$ 和 $C_b$ 无关。因此，我们可以使用下面更简单的算法：

+ 扫描 $K_00^star.op gt.eq 0$ 的值直到 @easycriticality 满足。

+ 把所得 $K_00^star.op$ 值代入 @CWcri 和 @Cbcri，计算临界初始化超参数（并确保 $C_b gt.eq 0$）。

在@fig:tanh_critical 中，@easycriticality 的左边作为 $K_00^star.op$ 的函数对 $mono("tanh")$ 激活函数作图；我们看到它在 $K_00^star.op = 0$ 时达到 1。然后在 $K_00^star.op arrow.r 0$ 极限下计算方程 @CWcri 和 @Cbcri，即可高效得到 $mono("tanh")$ 的临界初始化超参数：$\( C_W \, C_b \) = \( 1 \, 0 \)$。#footnote[即使中点核的不动点值为零，这也是一个#emph[非平凡]不动点。特别地，我们将在 @subsec:tanh_univ 中看到，在 $K_00^star.op = 0$ 有非平凡不动点的核形成一个#emph[普适类]，其特征是 $ell$ 中的良性幂律衰减。实践中，幂律行为意味着对任意有限深度核都保持有限。]

顺便注意，尺度不变激活函数对任意不动点值 $K_00^star.op$ 都平凡地满足条件 @easycriticality，因为磁化率等于同一个与核无关的常数 $chi_parallel #h(-0.17em) (K) = chi_perp #h(-0.17em) (K) = chi$。容易验证，对这个普适类，上述算法恢复了 @sec:scale-invariant-eft 中给出的临界初始化超参数 @eq:criticality_scale_invariant。

=== 没有临界性：sigmoid、softplus、非线性单项式等
<subsec:no_thinking_no_money>
对某些激活函数，核的非平凡不动点不存在。例如，考虑 $mono("sigmoid")$ 激活函数

$ sigma \( z \) = frac(1, 1 + e^(- z)) thin . $

该激活函数的条件 @easycriticality 在@fig:no-crit 中作图。虽然该条件在 $K_00^star.op = 0$ 时满足，但在该极限下计算 @Cbcri 给出 $C_b = - (frac(sigma \( 0 \), sigma' \( 0 \)))^2 < 0$。由于偏置方差不能为负，这是非物理的。#footnote[$C_b = - (frac(sigma \( 0 \), sigma' \( 0 \)))^2$ 的极限值提示，条件 $sigma \( 0 \) = 0$ 和 $sigma' \( 0 \) eq.not 0$ 可能是激活函数具有非平凡不动点的必要约束。] 因此 $mono("sigmoid")$ 不能调到临界，不应使用。#footnote[类似地，作为逻辑函数的非平滑极限，$mono("感知机")$ 激活函数更糟，不值得讨论。]

#figure([#block[
  #box(image("../images/criticality_sigmoid_and_softplus.pdf", width: 85.0%))
  ]],
  caption: [
    条件 @easycriticality 的左边作为 $K_00^star.op$ 的函数，对 $mono("sigmoid")$ 激活函数（左）和 $mono("softplus")$ 激活函数（右）作图。对 $mono("sigmoid")$，所作曲线在 $K_00^star.op arrow.r 0$ 时达到 1，但相关临界初始化超参数 $\( C_b \, C_W \)$ 是非物理的，因为 $C_b < 0$。对 $mono("softplus")$，曲线达不到 1。这些激活函数不能调到临界。
  ]
)
<fig:no-crit>

接下来考虑 $mono("softplus")$ 激活函数

$ sigma \( z \) = log #h(-0.17em) (1 + e^z) thin \, $

提醒一下，它是 $mono("ReLU")$ 的平滑近似。在@fig:no-crit 中画出条件 @easycriticality，我们看到它对任何 $K_00^star.op gt.eq 0$ 都不能满足。因此，与 $mono("ReLU")$ 不同，$mono("softplus")$ 不能调到临界。这支持了业界的一种传说：尽管二者相似且 $mono("softplus")$ 光滑，$mono("ReLU")$ 仍优于 $mono("softplus")$。

正如下一小节将看到的，这些激活函数的真正问题是它们在 $z = 0$ 处不穿过零。有一个简单修复，即通过对每个激活作适当常数平移使

$ sigma \( 0 \) = 0 thin \, $

经过这种平移，$mono("sigmoid")$ 变成 $mono("tanh")$，不过预激活和激活都缩放了一半。这样缩放的 $mono("tanh")$ 确实容许临界初始化，读完下一小节的讨论后容易验证。

考虑到这一点，让我们看看非线性穿过零的激活函数会怎样。为简单起见，取任意非线性 $mono("monomial")$ 激活函数

$ sigma \( z \) = z^p thin \, quad p = 2 \, 3 \, 4 \, dots.h thin . $

在这种情况下，直接高斯积分把条件 @easycriticality 转换为约束

$ frac(p, 2 p - 1) = 1 thin \, $

这对非线性单项式不能成立，因为 $p eq.not 1$。因此这类非线性单项式也不应用于深层网络。更重要的是，除了 $sigma \( 0 \) = 0$，临界性似乎还要求条件

$ sigma' \( 0 \) eq.not 0 thin \, $

我们将在下一小节更一般地研究它。

本小节讨论的所有激活函数都不可能临界，这意味着应劝阻使用它们。虽然对浅层网络问题有所缓解——因为指数行为破坏信号的层数较少——但随着网络越来越深，临界性变得越来越必不可少。

=== $K_()^star.op = 0$ 普适类：tanh、sin 等
<subsec:tanh_univ>
在 @subsec:strategize 中，我们通过数值考察得知 $mono("tanh")$ 在 $K_00^star.op = 0$ 处有非平凡不动点。此外，在上一小节 @subsec:no_thinking_no_money 中，我们的分析提示条件 $sigma \( 0 \) = 0$ 和 $sigma' \( 0 \) eq.not 0$ 对任何平滑激活函数具有非平凡不动点都很重要。

在本小节中，我们将把这两个观察联系起来。特别地，在 $K_00^star.op = 0$ 附近，我们可以通过在 $K_00^star.op = 0$ 附近泰勒展开并直接积分高斯期望，解析地分析核递归 @K0——@K2。这一分析将表明，条件 $sigma \( 0 \) = 0$ 和 $sigma' \( 0 \) eq.not 0$ 是平滑激活函数在 $K_00^star.op = 0$ 处有非平凡不动点的充分必要条件，从而引出我们第二个普适类的定义。

让我们用如下记号表示任意解析激活函数的泰勒系数：

$ sigma \( z \) = sum_(p = 0)^oo frac(sigma_p, p !) z^p thin . $<eq:taylor-expansion-activation>

把这个展开代入辅助函数定义 @eq:helper-function-general-strategy 并作高斯积分，我们得到

$ g #h(-0.17em) (K) = ⟨sigma \( z \) sigma \( z \)⟩_K = sigma_0^2 + (sigma_1^2 + 2 sigma_0 sigma_2) K + O #h(-0.17em) (K^2) thin . $

由此我们看到，中点核递归 $ K_00^star.op = C_b + C_W g #h(-0.17em) (K_00^star.op) thin \, $ 的不动点在 $K_00^star.op = 0$ 有解当且仅当 $C_b = C_W sigma_0^2 = 0$。回忆 $C_W = 0$ 违反临界性条件，我们必须选择 $sigma_0 = 0$。下面我们假设已作此选择。

继续带着 $sigma_0 = 0$ 和 $C_b = 0$，把展开 @eq:taylor-expansion-activation 代入磁化率表达式 @eq:chi-parallel 和 @eq:chi-perp，并作高斯积分，我们得到

$ C_W g \( K \) = (C_W sigma_1^2) [K + a_1 K^2 + a_2 K^3 + O #h(-0.17em) (K^4)] thin \, $<eq:g0>

$ chi_parallel \( K \) = (C_W sigma_1^2) [1 + 2 a_1 K + 3 a_2 K^2 + O #h(-0.17em) (K^3)] thin \, $<eq:chi-parallel-expansion-K-star-equals-zero>

$ chi_perp \( K \) = (C_W sigma_1^2) [1 + b_1 K + O #h(-0.17em) (K^2)] thin \, $<eq:chi-perp-expansion-K-star-equals-zero>

这里我们也把 $g \( K \)$ 展开到核的更高阶，系数 $a_1$、$a_2$ 和 $b_1$ 由激活函数泰勒系数的如下组合给出：

$ a_1 equiv (sigma_3 / sigma_1) + 3 / 4 (sigma_2 / sigma_1)^2 med \, $<eq:a1>

$ a_2 equiv 1 / 4 (sigma_5 / sigma_1) + 5 / 8 (sigma_4 / sigma_1) (sigma_2 / sigma_1) + 5 / 12 (sigma_3 / sigma_1)^2 thin \, $

$ b_1 equiv (sigma_3 / sigma_1) + (sigma_2 / sigma_1)^2 thin . $<eq:b1>

容易验证，例如对 $mono("tanh")$，这些系数取如下值 $a_1 = - 2$、$a_2 = 17 \/ 3$、$b_1 = - 2$。现在考察展开 @eq:chi-parallel-expansion-K-star-equals-zero 和 @eq:chi-perp-expansion-K-star-equals-zero，我们看到为满足临界性条件 $chi_parallel #h(-0.17em) (K_00^star.op = 0) = 1$ 和 $chi_perp #h(-0.17em) (K_00^star.op = 0) = 1$，必须设 $C_W = 1 \/ sigma_1^2$。为确保有限方差，我们还看到激活函数必须满足 $sigma_1 eq.not 0$。

于是，对任意平滑激活函数在 $K_00^star.op = 0$ 处有非平凡不动点，必要且充分条件是 $sigma \( z \)$ 满足

$ sigma_0 = 0 thin \, #h(2em) sigma_1 eq.not 0 thin . $<eq:tanh_cri_condition>

对这样的激活，临界初始化超参数然后由

$ (C_b \, C_W)^("临界") = (0 \, 1 / sigma_1^2) thin . $<eq:k-star-equals-zero-critical-initialization>

给出。再强调一下，任何满足条件 @eq:tanh_cri_condition 并以 @eq:k-star-equals-zero-critical-initialization 初始化的激活都将在 $K_00^star.op = 0$ 处有非平凡不动点。在原点为零且一阶导数非零的激活函数集合构成#strong[$K^star.op = 0$ 普适类]。其典型成员是 $mono("tanh")$ 激活函数，不过显然这个类中有非常多成员，例如 $mono("sin")$ 激活函数也是成员。

确定了临界初始化超参数后，现在让我们尝试理解 $K^star.op = 0$ 普适类的核行为。我们将看到，当调到临界时，满足 @eq:tanh_cri_condition 的激活在 RG 流下都表现相似，核的大深度行为只依赖 $sigma \( z \)$ 的前几个泰勒系数。

==== 中点核的深度渐近分析
<deep-asymptotic-analysis-for-the-midpoint-kernel>
回忆不动点附近的展开 $K_00^(\( ell \)) = K_00^star.op + Delta K_00^(\( ell \))$ 并考虑 $g \( K \)$ 的展开 @eq:g0，在 $K_00^star.op = 0$ 临界点处的中点核递归变为

$ Delta K_00^(\( ell + 1 \)) = Delta K_00^(\( ell \)) + a_1 (Delta K_00^(\( ell \)))^2 + a_2 (Delta K_00^(\( ell \)))^3 + O #h(-0.17em) ((Delta K_00^(\( ell \)))^4) thin . $<eq:K-star-equals-zero-single-input-imprecise>

由于临界性的全部要点是缓解指数行为，我们预期回到 $K_00^(\( ell \)) = 0$ 不动点的衰减更平缓。考虑到这一点，让我们把幂律拟设 $Delta K_00^(\( ell \)) tilde.op (1 / ell)^(p_0)$ 代入 @eq:K-star-equals-zero-single-input-imprecise。注意 $(frac(1, ell + 1))^(p_0) = 1 / ell^(p_0) [1 - p_0 / ell + O #h(-0.17em) (1 / ell^2)]$ 并匹配两边领头项，我们得到解

$ Delta K_00^(\( ell \)) = [frac(1, \( - a_1 \))] 1 / ell + dots.h thin . $<eq:initial-tanh-wthout-subleading>

因此，临界点处的行为是温和的幂律衰减，具有#strong[临界指数] $p_0 = 1$。这样的指数对 $K^star.op = 0$ 普适类称为#emph[普适的]，因为它完全独立于特定激活函数的细节。

重要的是，为使这个渐近解自洽，必须有 $\( - a_1 \) > 0$ 以确保核为正。如果相反有 $\( - a_1 \) < 0$，则渐近解 @eq:initial-tanh-wthout-subleading 为负，从而无效。此时不动点会不稳定，指数地把核从 $K_00^star.op = 0$ 排斥开。#footnote[一般而言，$\( - a_1 \) < 0$ 意味着在 $K_00^star.op = 0$ 之外 $chi_parallel > 1$，它先以幂律、再以指数排斥中点核。然而，我们在 @sec:scale-invariant-eft 中对尺度不变激活讨论的半临界性是例外。对这个普适类，$a_1 = 0$，因此向无穷处不动点的增长由幂律支配。] 我们将在下一小节看到 $mono("SWISH")$ 和 $mono("GELU")$ 激活函数在 $K_00^star.op = 0$ 附近表现出这种不稳定性。

此外，在上一小节我们提示，不满足 $sigma \( 0 \) = 0$ 的激活函数也许可以通过常数平移挽救。特别地，也许 $mono("softplus")$ 可以通过减去常数 $log \( 2 \)$ 使 $sigma \( 0 \) = 0$ 而得救？然而，在这种情况下 $\( - a_1 \) < 0$，而核会被唯一候选非平凡不动点 $K_00^star.op = 0$ 排斥。又由于在 $K = 0$ 之外 $chi_parallel \( K \) > 1$，中点核将指数发散。因此，尽管作了这一尝试，我们看到 $mono("softplus")$ 无法挽救。

回到解 @eq:initial-tanh-wthout-subleading，我们实际上可以做比“$dots.h$”好得多的次领头渐近分析。作为改进拟设的第一个猜测，让我们在 $Delta K_00^(\( ell \))$ 中纳入次领头 $1 \/ ell^2$ 项。不过，如果试图匹配 @eq:K-star-equals-zero-single-input-imprecise 两边的项，会发现无法抵消 $1 \/ ell^3$ 项。我们反而可以在拟设中再加入带独立系数的 $log \( ell \) \/ ell^2$。这会产生额外的 $1 \/ ell^3$ 项，允许自洽解。通常对我们考虑的任何可观测量 $cal(O)^(\( ell \))$，大 $ell$ 渐近展开的正确#strong[标度拟设]形式是

$ cal(O)_()^(\( ell \)) & = (1 / ell)^(p_(cal(O))) [c_(0 \, 0) + c_(1 \, 1) (frac(log ell, ell)) + c_(1 \, 0) (1 / ell) + c_(2 \, 2) (frac(log^2 ell, ell^2)) + dots.h]\
 & = (1 / ell)^(p_(cal(O))) [sum_(s = 0)^oo sum_(q = 0)^s c_(s \, q) (frac(log^q ell, ell^s))] \, $<eq:master-scaling-ansatz>

其中临界指数 $p_(cal(O))$ 预期对给分类是普适的，而常数 $c_(s \, q)$ 将依赖特定激活函数的细节。对 $cal(O)^(\( ell \)) = Delta K_00^(\( ell \))$ 推进这一过程，我们可以系统地确定核扰动的次领头行为：

$ Delta K_00^(\( ell \)) & = [frac(1, \( - a_1 \))] 1 / ell + [frac(- \( a_2 - a_1^2 \), a_1^3)] frac(log #h(-0.17em) (ell / ell_0), ell^2) thin\
 & + [frac(- (a_2 - a_1^2)^2, a_1^5)] [log #h(-0.17em) (ell / ell_0)]^2 / ell^3 + [(a_2 - a_1^2)^2 / a_1^5] frac(log #h(-0.17em) (ell / ell_0), ell^3) + O #h(-0.17em) (1 / ell^3) thin \, $<eq:tanh_asymptotic>

若付出足够努力，按上述标度拟设 @eq:master-scaling-ansatz 纳入更高阶修正，这个渐近展开可精化到任意程度。

这里，常数 $ell_0$ 未被大 $ell$ 渐近分析确定，并且通过

$ K_00^(\( 1 \)) = 1 / sigma_1^2 1 / n_0 sum_(i = 1)^(n_0) x_(i \; 0)^2 thin \, $

非平凡地依赖输入范数；当缩放权重方差调到临界 $C_W = 1 \/ sigma_1^2$ 时，它设定核递归 @eq:kernel-recursion-reminder 的初始条件 @eq:kernel-initial-condition。为理解这意味着什么，让我们假设 $chi_parallel \( K \)$ 在 $K gt.eq 0$ 上单调递减且 $chi_parallel \( 0 \) = 1$——正如 $mono("tanh")$ 那样——并考虑输入 $x_(i \; 0)$ 具有非常大的大小时会发生什么。这样的范数大的输入会导致第一层中点核 $K_00^(\( 1 \)) gt.double 1$ 取大值。在区间 $0 < k_sharp < K_00^(\( ell \))$（对某常数 $k_sharp$）中，核 $K_00^(\( ell \))$ 会比 $chi_parallel \( k_sharp \)^ell$ 衰减更快（$chi_parallel \( k_sharp \) < 1$），直到进入 $K_00^star.op = 0$ 附近的幂律区域。这个未定常数 $ell_0$ 是复杂交叉行为的残余，捕捉中点核的领头#emph[数据依赖]。

此外，中点核的渐近展开 @eq:tanh_asymptotic 在 RG 流下有一个很好的解释。虽然衰减的临界指数 $p_0 = 1$ 对该普适类是普适的，我们看到各项系数确实依赖激活函数细节，尽管只依赖前几个泰勒系数。事实上，随着 $ell$ 越来越大，依赖的系数越来越少，领头项只依赖 $a_1$（@eq:a1）。在这个渐近极限中，$K^star.op = 0$ 普适类中任何在零点附近具有相同前三阶泰勒系数的激活函数都将完全无法区分。因此，从表征群流视角看，网络更深的后果之一，是让激活函数的特定细节变得越来越无关。

最后，提请所有有志的“激活函数设计者”注意：我们可以通过微调激活函数的泰勒系数来设计 $p_0 = 1$ 以外的临界指数。例如，如果通过平衡 $sigma_3$ 和 $sigma_2$ 来设 $a_1 = 0$，则只要 $\( - a_2 \) > 0$，核就以 $1 \/ sqrt(ell)$ 幂律衰减趋近 $K_00^star.op = 0$ 非平凡不动点。这种微调的必要性表明，$tilde.op 1 \/ ell$ 行为对 $K^star.op = 0$ 普适类中的激活函数是普遍的。#footnote[更准确地说，我们应该定义 $K^star.op = 0$ 普适类时加上要求 $a_1 eq.not 0$。这又会引导我们定义一整个普适类家族，以对 $a_1 \, a_2 \,$ 等的微调程度为标签，或等价地以临界指数 $p_0$ 的值为标签。]

==== 平行扰动的深度渐近分析
<deep-asymptotic-analysis-for-parallel-perturbations>
接下来，让我们求解平行扰动的 $delta K_(\[ 1 \])^(\( ell \))$ 递归。把 $chi_parallel \( K \)$ 的展开 @eq:chi-parallel-expansion-K-star-equals-zero 代入递归 @K1，我们得到代数方程

$ delta K_(\[ 1 \])^(\( ell + 1 \)) = [1 + 2 a_1 Delta K_00^(\( ell \)) + 3 a_2 (Delta K_00^(\( ell \)))^2 + O #h(-0.17em) ((Delta K_00^(\( ell \)))^3)] delta K_(\[ 1 \])^(\( ell \)) thin . $<eq:parallel-agebraic>

然后，代入 $Delta K_00^(\( ell \))$ 的大 $ell$ 解 @eq:tanh_asymptotic 以及基于标度拟设 @eq:master-scaling-ansatz 的 $delta K_(\[ 1 \])^(\( ell \))$ 的大 $ell$ 渐近展开，通过匹配两边项来求解所得方程：

$ delta K_(\[ 1 \])^(\( ell \)) = delta_parallel / ell^2 [1 + frac(2 a_1 (a_2 - a_1^2), a_1^3) frac(log #h(-0.17em) (ell / ell_0), ell) + O #h(-0.17em) (1 / ell)] thin . $

检查我们的解，我们识别出 $K^star.op = 0$ 普适类的第二个临界指数：$p_parallel = 2$，对应 $delta K_(\[ 1 \])^(\( ell \))$ 的 $1 \/ ell^2$ 衰减。这个指数的特定值是意料之中的。如前所述，平行扰动只是两个范数不同的输入的单输入核之差，$K_(\[ 1 \])^(\( ell \)) = (K_(+ +)^(\( ell \)) - K_(- -)^(\( ell \))) \/ 2$。领头的 $1 \/ ell^2$ 标度出现，是因为对角分量 $K_(+ +)^(\( ell \))$ 和 $K_(- -)^(\( ell \))$ 由相同渐近行为支配直到 $log \( ell \) \/ ell^2$ 阶，包括相同系数。因此，领头差在 $1 \/ ell^2$ 阶出现，原因是类似于 @eq:tanh_asymptotic 的 $K_(+ +)^(\( ell \))$ 和 $K_(- -)^(\( ell \))$ 展开中依赖输入的不同常数 $ell_(+)$ 和 $ell_(-)$，以及未定常数 $delta_parallel prop log #h(-0.17em) (ell_(+) \/ ell_(-))$。这样，这个常数显式携带了平行扰动的数据依赖。

==== 垂直扰动的深度渐近分析
<deep-asymptotic-analysis-for-perpendicular-perturbations>
最后，让我们通过求解垂直扰动的 $delta delta K_(\[ 2 \])^(\( ell \))$ 递归来结束分析。先把 $chi_perp \( K \)$ 的展开 @eq:chi-perp-expansion-K-star-equals-zero 代入递归 @K2。由于我们想聚焦于满足 $sum_(i = 1)^(n_0) x_(i \; 0) thin delta x_i = 0$ 的垂直扰动，我们还会通过设 $delta K_(\[ 1 \])^(\( ell \)) = 0$ 来关掉平行扰动。合在一起得到代数方程

$ delta delta K_(\[ 2 \])^(\( ell + 1 \)) = [1 + b_1 Delta K_00^(\( ell \)) + O #h(-0.17em) ((Delta K_00^(\( ell \)))^2)] delta delta K_(\[ 2 \])^(\( ell \)) thin . $

代入 $Delta K_00^(\( ell \))$ 的大 $ell$ 渐近解，并用基于标度拟设 @eq:master-scaling-ansatz 的 $delta delta K_(\[ 2 \])^(\( ell \))$ 的另一个大 $ell$ 渐近展开求解所得方程，我们得到

$ delta delta K_(\[ 2 \])^(\( ell \)) = delta^2 / ell^(b_1 / a_1) [1 + frac(b_1 (a_2 - a_1^2), a_1^3) frac(log #h(-0.17em) (ell / ell_0), ell) + O #h(-0.17em) (1 / ell)] thin \, $<eq:perp-asymptotic-solution>

其中 $delta^2$ 是另一个未被大 $ell$ 解确定的常数，这里非平凡地关联于输入之差的大小：$sum_(i = 1)^(n_0) (x_(i \; +) - x_(i \; -))^2$。这里我们看到，假定的临界指数 $p_perp equiv b_1 \/ a_1$ 温和地依赖激活函数细节。

然而，注意对 $mono("tanh")$ 和 $mono("sin")$ 这样的奇激活函数会发生好事。在这种情况下，由 @eq:a1 和 @eq:b1 我们看到 $a_1 = b_1$，当把普适类限制到奇激活时，给我们一个真正的临界指数 $p_perp = 1$。这意味着垂直扰动按 $ell$ 的幂衰减，与中点核衰减到不动点的幂 $tilde.op 1 \/ ell$ 相同。因此在临界点，比值 $K_(\[ 2 \])^(\( ell \)) \/ K_(\[ 0 \])^(\( ell \))$ 在领头阶固定，保留了附近垂直输入之间的夹角。重要的是，这确保输入点之间的关系在 RG 流下守恒，即使信号通过非常深的网络传播。

此外，垂直扰动较温和的衰减提示它们以某种意义比平行扰动更重要。这是因为深度足够时，$K_(\[ 1 \])^(\( ell \))$ 分量将相对于 $K_(\[ 0 \])^(\( ell \))$ 和 $K_(\[ 2 \])^(\( ell \))$ 分量成为次领头，原因是前者的 $1 \/ ell^2$ 标度相比后两者的 $1 \/ ell$ 标度。因此，往后我们将忽略核的这些平行扰动。

=== 半稳定普适类：SWISH 等与 GELU 等
<subsec:half_stability>
在这个最后的小节中，我们考虑另外两个半流行的激活函数，以探索远离零的非平凡不动点，$K_00^star.op eq.not 0$。

#figure([#block[
  #box(image("../images/criticality_condition_swish_and_gelu.pdf", width: 85.0%))
  ]],
  caption: [
    条件 @easycriticality 的左边作为 $K_00^star.op$ 的函数，对 $mono("SWISH")$ 激活函数（左）和 $mono("GELU")$ 激活函数（右）作图。对两种激活函数，所作曲线都在 $K_00^star.op = 0$ 以及非零半稳定非平凡不动点 $K_00^star.op eq.not 0$ 处达到 1（黑点）。
  ]
)
<fig:half-crit>

- $mono("SWISH")$ 激活函数定义为

  $ sigma \( z \) = frac(z, 1 + e^(- z)) thin . $

  类似于对 $mono("softplus")$ 的直觉，$mono("SWISH")$ 意在作为 $mono("ReLU")$ 的平滑版本。按照我们在 @subsec:strategize 中寻找临界初始化超参数的一般算法，我们实际上找到了核的两个非平凡不动点，见@fig:half-crit。特别地，条件 @easycriticality 在 $K_00^star.op = 0$（$(C_b \, C_W) = (0 \, 4)$）处以及在 $K_00^star.op approx 14.32017362$ 处满足：

  $ (C_b \, C_W) approx (0.55514317 \, 1.98800468) thin . $<eq:swish-half-criticality>

  对 $K_00^star.op = 0$ 非平凡不动点，可以验证 $\( - a_1 \) < 0$，因此它不稳定。对 $K_00^star.op approx 14.3$ 非平凡不动点，展开中点核递归为 $K_00^(\( ell \)) = K_00^star.op + Delta K_00^(\( ell \))$，得到

  $ Delta K_00^(\( ell + 1 \)) = Delta K_00^(\( ell \)) + tilde(a)_1 (Delta K_00^(\( ell \)))^2 + O #h(-0.17em) ((Delta K_00^(\( ell \)))^3) thin \, $

  其中 $\( - tilde(a)_1 \) approx - 2.84979219 dot.op 10^(- 6)$。

  这里，有限不动点周围的大 $ell$ 渐近分析与 $K_00^star.op = 0$ 情形相同，导致

  $ Delta K_00^(\( ell \)) tilde.op [1 / (- tilde(a)_1)] 1 / ell thin . $

  然而解释略有不同，因为不动点值 $K_00^star.op approx 14.3$ 非零。特别地，这意味着当 $K_00^(\( ell \)) < K_00^star.op$ 时核被吸引到不动点，而当 $K_00^(\( ell \)) > K_00^star.op$ 时核被排斥。#footnote[对 $mono("SWISH")$ 的半临界初始化超参数 @eq:swish-half-criticality，在 $K_00^star.op approx 14.5$ 处有一个#emph[平凡]不动点，当 $K_00^(\( ell \)) > 14.3$ 时它指数吸引中点核。] 因此，这个不动点是#strong[半稳定的]，所以该激活函数也许算半有用。不过实践中 $\| tilde(a)_1 \|$ 足够小，使 $mono("SWISH")$ 在 $K_00^(\( ell \)) tilde.op K_00^star.op approx 14.3$ 附近表现得几乎尺度不变。

- $mono("GELU")$ 激活定义为

  $ sigma \( z \) = z / 2 [1 + upright("erf") (z / sqrt(2))] thin \, $

  提醒一下，它是另一种平滑化的 $mono("ReLU")$。按照我们的临界性配方，条件 @easycriticality 再次被满足两次：在 $K_00^star.op = 0$（$(C_b \, C_W) = (0 \, 4)$）以及在 $K_00^star.op = frac(3 + sqrt(17), 2)$ 处：

  $ (C_b \, C_W) approx (0.17292239 \, 1.98305826) thin \, $<eq:gelu-half-criticality>

  见@fig:half-crit。与 $mono("SWISH")$ 类似，$K_00^star.op = 0$ 处的不动点不稳定，$\( - a_1 \) = - 6 \/ pi < 0$；而 $K_00^star.op = frac(3 + sqrt(17), 2)$ 处的不动点半稳定，这里 $\( - tilde(a)_1 \) approx \( 1.43626419 \) dot.op 10^(- 4)$。注意这里 $tilde(a)_1$ 的符号与 $mono("SWISH")$ 的符号不同。因此，这次当 $K_00^(\( ell \)) > K_00^star.op$ 时中点核被吸引到不动点，而当 $K_00^(\( ell \)) < K_00^star.op$ 时被排斥。#footnote[对 $mono("GELU")$ 的半临界初始化超参数 @eq:gelu-half-criticality，在 $K_00^star.op approx 3.2$ 处有一个#emph[平凡]不动点，当 $K_00^(\( ell \)) < frac(3 + sqrt(17), 2) approx 3.6$ 时它指数吸引中点核。] 注意 $\| tilde(a)_1 \|$ 的绝对值对 $mono("GELU")$ 比 $mono("SWISH")$ 更大，意味着它表现得没那么尺度不变，也不那么像 $mono("ReLU")$。

与平移后的 $mono("softplus")$ 只容许 $K_00^star.op = 0$ 处一个不稳定非平凡不动点不同，这里 $mono("GELU")$ 和 $mono("SWISH")$ 激活函数的非单调性产生了 $K_00^star.op eq.not 0$ 处的半稳定非平凡不动点。它们都是#emph[半稳定普适类]的代表。对这两种类 $mono("ReLU")$ 激活函数，$K_00^star.op eq.not 0$ 半稳定非平凡不动点的临界初始化超参数与临界 $mono("ReLU")$ 初始化 $(C_b \, C_W) = \( 0 \, 2 \)$ 非常相似；每个类中的激活实际上只是 $mono("ReLU")$ 的小扰动。同时，特定核值 $K_00^star.op eq.not 0$ 处存在不动点这一事实——无论多么弱——表明了特定尺度的引入。这是看出这些普适类破坏尺度不变性的一种方式。

总之，尽管类 $mono("ReLU")$ 且平滑，$mono("SWISH")$ 和 $mono("GELU")$ 都劣于 $mono("ReLU")$ 本身。如果你想用平滑激活函数，就用 $mono("tanh")$。

== 涨落
<sec:signal_prop_finite_width>
既然我们完全理解了如何把无限宽网络调到临界，让我们从这个大 $n$ 极限退回，分析现实网络的行为。具体地，我们将把对深度线性网络进行的有限宽分析（@sec:fluctuations_DLN）推广到具有非线性激活函数的 MLP。在深入之前，先回顾进行这种分析的动机。

第一，注意实践者只使用单个网络而不是网络系综。#footnote[实际上某些情况下实践者可以使用网络系综，不过这类模型的计算代价随系综中网络数成正比增长。] 正如我们讨论过的，有时单个实例一般会偏离均值。因此，为了理解感兴趣的观测量的#emph[典型]单实例行为，我们不仅要计算均值，还要计算围绕均值的实例间涨落。正如我们在 @sec:fluctuations_DLN 中解释的，这类涨落一般是有限宽效应，由 $1 \/ n$ 压低的四点顶点 $V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell \))$ 控制。如果涨落很大，那么即使从调到临界的初始化分布采样，单个实例也可能表现很差。

第二，我们在 @sec:deeper-layer-accumulation 中看到，无限宽第 $ell$ 层预激活分布分解为

$ p #h(-0.17em) (z_1^(\( ell \)) \, dots.h \, z_(n_ell)^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = p #h(-0.17em) (z_1^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) dots.h.c p #h(-0.17em) (z_(n_ell)^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) + O #h(-0.17em) (1 / n_ell) thin \, $<eq:infinite-distribution-factorization>

其中每个神经元上的分布 $p #h(-0.17em) (z_i^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 由统计独立的分布给出。（为强调这里的神经元依赖，我们保留了神经元指标并省略样本指标。）回忆 @sec:perturbation 中关于相互作用与统计独立性的讨论，这意味着神经元之间的层内关联完全是有限宽现象。稍后我们将展示这种相互作用的缺失如何联系到无限宽网络的表征在基于梯度的学习过程中无法演化这一事实。因此，理解这些有限宽效应是理解实际网络如何从输入数据学习的前提。#footnote[我们将在 @ch:bayesian-inference 中更详细地讨论这些关联在 MLP 归纳偏置中的作用，然后在 @ch:features 中把这些相互作用与表征学习联系起来。]

第三，有限宽修正可以改变可观测量的均值。正如我们在 @sec:loop-correction 中看到的，有限宽下所有可观测量原则上都收到无穷级数的次领头修正。例如，度规的一个可能有限宽 NLO 修正 $G_(alpha_1 alpha_2)^({1} (ell))$ 可以移动无限宽度规 $G_(alpha_1 alpha_2)^({0} \( ell \)) equiv K_(alpha_1 alpha_2)^(\( ell \))$，即核。这样的有限宽修正可能潜在地破坏临界性，因为我们对临界初始化超参数的推导显式依赖核的无限宽不动点值。#footnote[在 @subsec:relu_univ_revisit 中我们将展示 NLO 度规 $G_(alpha_1 alpha_2)^({1} (ell)) = 0$ 对尺度不变普适类消失，这就是为什么我们在 @ch:deep-linear-eft 中没有讨论深度线性网络的这类修正。]

本节将有两个主要收获。

- 第一，我们将发现领头有限宽涨落按网络深宽比 $L \/ n$ 标度。我们已经在 @sec:fluctuations_DLN 中看到这个#emph[涌现尺度]对 $mono("linear")$ 激活函数的重要性；这里我们看到它对非线性激活函数非常普遍地持续存在。用 @sec:marginalization-group-flow 的语言，这意味着有限宽修正在表征群流下是#emph[相关的]，更深的网络越来越偏离简单的无限宽极限。这强调了在分析这类网络时纳入这些修正的重要性；并且考虑到过深网络会遭受压倒性涨落这一事实，提示我们的微扰有效理论在实际网络也表现最好的区域最有效。

- 第二，只要对 $C_W$ 作适当的 $O #h(-0.17em) (1 \/ n)$ 修正，NLO 度规 $G_(alpha_1 alpha_2)^({1} (ell))$ 就次于核 $K_(alpha_1 alpha_2)^(\( ell \))$。这意味着 NLO 度规在插值极限（$n \, L arrow.r oo$，$L \/ n$ 固定）中消失，因此对大多数深度合理的宽网络可以安全忽略。

==== 再次：单个输入
<a-single-input-reloaded>
为了说明有限宽的重要定性效应，我们再次专门考虑单个输入。这一选择的理由可以通过另一个二重清单最好地理解：

- 一旦两个初始化超参数 $C_b$ 和 $C_W$ 通过核的单输入与双输入分析在领头阶调到临界，唯一的额外调校来自 NLO 度规 $G_(alpha_1 alpha_2)^({1} (ell))$ 的单输入分析。因此，顶点和 NLO 度规的多输入解不会给临界性分析增加任何东西。

- 双输入顶点中最有趣的部分是给出网络输入输出雅可比矩阵方差的分量。（正如我们在脚注 @footnote:Jacobian 中描述的，这个雅可比的均值由核的 $K_(\[ 2 \])^(\( ell \))$ 分量捕捉。）然而，对这个输入输出方差的预期分析将被我们在 @ch:NTKa 中对神经正切核方差的分析所包含；后者更直接地给出与训练相关的梯度方差。

在本节余下部分，我们将省略 $alpha = 0$ 样本指标，因为只考虑单个输入时这种记号不必要地笨重。我们还会通过选取所有隐藏层宽度相等来进一步简化：

$ n_1 = n_2 = dots.h.c = n_(L - 1) equiv n thin . $<eq:chapter-eft-hidden-layer-widths-equal>

除了是明智选择外，这在记号上意味着我们不必到处带着 $n_ell \/ n_(ell - 1)$ 的因子。基于这些决定，来自 @ch:ngp 的相关递归变为

$ K_()^(\( ell + 1 \)) = C_b + C_W g #h(-0.17em) (K_()^(\( ell \))) thin \, $<eq:finite-width-reprinted-kernel>

$ V_()^(\( ell + 1 \)) = chi_parallel^2 #h(-0.17em) (K_()^(\( ell \))) V_()^(\( ell \)) + C_W^2 [⟨sigma^4 \( z \)⟩_(K_()^(\( ell \))) - ⟨sigma^2 \( z \)⟩_(K_()^(\( ell \)))^2] thin \, $<eq:finite-width-reprinted-vertex>

$ G_()^({1} (ell + 1)) = chi_parallel #h(-0.17em) (K_()^(\( ell \))) G_()^({1} (ell)) + 1 / 8 thin j #h(-0.17em) (K_()^(\( ell \))) V_()^(\( ell \)) / (K_()^(\( ell \)))^2 thin \, $<eq:finite-width-reprinted-self-energy>

其中辅助函数 $g \( K \)$ 和平行磁化率 $chi_parallel \( K \)$ 定义在 @eq:helper_first 和 @eq:chi-parallel 中，我们还定义了另一个辅助函数

$ j \( K \) equiv C_W ⟨sigma \( z \) thin sigma \( z \) #h(-0.17em) [(z^2 / K)^2 - 6 (z^2 / K) + 3]⟩_K thin . $<eq:g4>

通过照搬我们在 @sec:scale-invariant-eft 和 @sec:non-scale-invariant-eft 中对 $K_00^(\( ell \))$、$delta K_(\[ 1 \])^(\( ell \))$、$delta delta K_(\[ 2 \])^(\( ell \))$ 的自举分析，可以对每个普适类求解这三个递归。

=== 尺度不变普适类的涨落
<subsec:relu_univ_revisit>
回忆 @sec:scale-invariant-eft：尺度不变普适类包含任意形如

$ sigma \( z \) = cases(delim: "{", a_(+) z thin \, & z gt.eq 0 thin \,, a_(-) z thin \, & z < 0 thin \,) $<eq:scale-invariant-reprinted>

的激活函数，其中以 $mono("ReLU")$ $\( a_(+) = 1 \, a_(-) = 0 \)$ 作为要记住的典型成员。还回忆对这个类，我们算出辅助函数为 $g \( K \) = A_2 K$、平行磁化率为 $chi_parallel = A_2 C_W equiv chi$，其中依赖激活的常数由 $A_2 equiv \( a_(+)^2 + a_(-)^2 \) \/ 2$ 给出。新递归 @eq:finite-width-reprinted-vertex 和 @eq:finite-width-reprinted-self-energy 中的其他项也可以通过计算半直线上的高斯积分来求值，给出

$ C_W^2 [⟨sigma^4 \( z \)⟩_K - ⟨sigma^2 \( z \)⟩_K^2] = C_W^2 (3 A_4 - A_2^2) K^2 thin \, #h(2em) j \( K \) = 0 thin \, $<eq:acctivation-function-gaussian-cov>

带有一个新的依赖激活的常数

$ A_4 equiv frac(a_(+)^4 + a_(-)^4, 2) thin \, $

与我们的另一常数 $A_2$ 配对。有了这些表达式，三个递归可以简化为

$ K_()^(\( ell + 1 \)) = C_b + chi K_()^(\( ell \)) thin \, $<eq:kernel-scale-invariant-after-sub>

$ V_()^(\( ell + 1 \)) = chi^2 (frac(3 A_4, A_2^2) - 1) (K_()^(\( ell \)))^2 + chi^2 thin V_()^(\( ell \)) thin \, $<eq:vertex-scale-invariant-after-sub>

$ G_()^({1} (ell + 1)) = chi thin G_()^({1} (ell)) thin . $<eq:self-energy-scale-invariant-after-sub>

提醒一下，我们已在 @sec:scale-invariant-eft 中解了核递归。现在事情相当简单。

- 第一，回忆 @sec:first-layer-gaussian：第一层预激活分布总是精确高斯，意味着第一层两点关联函数在 $n$ 的所有阶都简单地由第一层核 $K_()^(\( 1 \))$ 给出：

  $ bb(E) [z_i^(\( 1 \)) z_j^(\( 1 \))] = delta_(i j) K^(\( 1 \)) thin . $<eq:two-point-first-layer-reprinted>

  这意味着第一层 NLO 度规必须消失 $G_()^({1} (1)) = 0$，而递归 @eq:self-energy-scale-invariant-after-sub 随后告诉我们 NLO 度规在任何后续层也消失。因此，对尺度不变普适类中的激活，我们得知单输入度规在 $O #h(-0.17em) (1 \/ n)$ 处得不到修正。

- 第二，让我们通过设 $C_b = 0$ 和 $C_W = 1 \/ A_2$ 聚焦于临界性。正如 @sec:scale-invariant-eft 中讨论的，这种超参数设置把核固定为依赖输入的与层无关常数：

  $ K_()^(\( ell \)) = K_()^star.op equiv 1 / A_2 (1 / n_0 sum_(i = 1)^(n_0) x_i^2) thin . $

  特别地，这意味着单输入核的临界指数为 $p_0 = 0$。设 $chi = 1$ 并把这个表达式代入 @eq:vertex-scale-invariant-after-sub，我们得到四点顶点的线性增长解

  $ V_()^(\( ell \)) = (ell - 1) (frac(3 A_4, A_2^2) - 1) (K_()^star.op)^2 thin . $<eq:scale-invariant-vertex-solution>

  通过检查，我们识别出尺度不变普适类的另一个临界指数：假设 $V^(\( ell \)) tilde.op \( 1 \/ ell \)^(p_V)$，则 $p_V = - 1$。这个指数编码顶点在 RG 流下的线性增长。

  特别值得注意的是，@eq:scale-invariant-vertex-solution 前面的系数对 $mono("linear")$ 激活算出为 $(frac(3 A_4, A_2^2) - 1) = 2$，而 $mono("ReLU")$ 激活为 $5$。显然 $mono("ReLU")$ 网络中的涨落显著强于深度线性网络。更一般地，我们得出结论：这类涨落的强度#emph[不是]普适的。

- 第三，让我们通过设 $C_W = 1 \/ A_2$ 但把偏置方差设为任意正常数 $C_b > 0$ 来重新考察半临界性。正如我们在 @sec:scale-invariant-eft 中看到的，这时核线性增长向无穷处的非平凡不动点 $K_()^(\( ell \)) tilde.op ell$，即 $p_0 = - 1$。把这样的解代入顶点递归 @eq:vertex-scale-invariant-after-sub，我们看到四点顶点三次增长 $V_()^(\( ell \)) tilde.op ell^3$，即 $p_V = - 3$。不过，适当的无量纲量——把顶点用核的平方归一化——仍随 $ell$ 线性增长，即 $p_V - 2 p_0 = - 1$。#footnote[再展开一点：请先重读 @sec:perturbation 中关于#emph[量纲分析]的脚注 @foot:dimensional-analysis。现在，如果我们给预激活一个量纲 $\[ z \] = zeta$，则对核有 $\[ K \] = zeta^2$，对四点顶点有 $\[ V \] = zeta^4$。因此比值 $V \/ K^2$ 是无量纲的。] 所以即使对半临界性，有限宽修正的普适 $ell \/ n$ 标度仍被保持。

=== $K_()^star.op = 0$ 普适类的涨落
<subsec:tanh_univ_revisit>
现在考虑 $K^star.op = 0$ 普适类。提醒一下，这个类包含所有满足 $sigma \( 0 \) = 0$ 和 $sigma' \( 0 \) eq.not 0$ 的平滑激活函数，其中以 $mono("tanh")$ 作为要记住的典型成员。在 @subsec:tanh_univ 中，我们确定这个类中的激活在 $K_()^star.op = 0$ 有非平凡不动点，并发现相关临界初始化超参数由 $C_b = 0$ 和 $C_W = 1 \/ sigma_1^2$ 给出。在本小节余下部分，我们将聚焦于处于临界的这类网络。

照搬 @subsec:tanh_univ 中求解核递归的方法，我们可以通过在 $z = 0$ 附近泰勒展开激活并显式计算高斯积分，来求顶点递归 @eq:finite-width-reprinted-vertex 和 NLO 度量递归 @eq:finite-width-reprinted-self-energy 中的高斯期望。记住临界性条件 $C_W = 1 \/ sigma_1^2$，这给出以下表达式：

$ chi_parallel \( K \) = 1 + 2 a_1 K + 3 a_2 K^2 + O #h(-0.17em) (K^3) thin \, $<eq:chi-parallel-agebriac>

$ C_W^2 [⟨sigma^4 \( z \)⟩_K - ⟨sigma^2 \( z \)⟩_K^2] = 2 K^2 + (- 52 a_1 + 60 b_1) K^3 + O #h(-0.17em) (K^4) thin \, $<eq:first-part-of-vertex-algebriac>

$ frac(j \( K \), 8 K^2) = a_1 + 3 a_2 K + O #h(-0.17em) (K^2) thin . $<eq:g4-algebriac-k-star>

这里 $chi_parallel #h(-0.17em) (K)$ 的表达式直接重印自 @subsec:tanh_univ。类似地，为减少你来回翻页的时间，我们也重印原来由 @eq:tanh_asymptotic 给出的核扰动的大 $ell$ 渐近展开：

$ Delta K_()^(\( ell \)) & = [frac(1, \( - a_1 \))] 1 / ell + [frac(- \( a_2 - a_1^2 \), a_1^3)] frac(log #h(-0.17em) (ell / ell_0), ell^2) thin\
 & + [frac(- (a_2 - a_1^2)^2, a_1^5)] [log #h(-0.17em) (ell / ell_0)]^2 / ell^3 + [(a_2 - a_1^2)^2 / a_1^5] frac(log #h(-0.17em) (ell / ell_0), ell^3) + O #h(-0.17em) (1 / ell^3) thin . $<k-star-equals-zero-kernel-solution-reprinted>

==== 四点顶点
<four-point-vertex>
现在，让我们求四点顶点的解。把 @eq:chi-parallel-agebriac 和 @eq:first-part-of-vertex-algebriac 代入单输入顶点递归 @eq:finite-width-reprinted-vertex，给出代数方程

$ V_()^(\( ell + 1 \)) & = V_()^(\( ell \)) [1 + 4 a_1 Delta K_()^(\( ell \)) + (6 a_2 + 4 a_1^2) (Delta K_()^(\( ell \)))^2 + dots.h] thin\
 & + 2 (Delta K_()^(\( ell \)))^2 + (- 52 a_1 + 60 b_1) (Delta K_()^(\( ell \)))^3 + dots.h thin . $

使用我们的大 $ell$ 渐近展开标度拟设 @eq:master-scaling-ansatz

$ V_()^(\( ell \)) = (1 / ell)^(p_V) [\# + \#' frac(log ell, ell) + \#'' / ell + dots.h] thin \, $<eq:vertex-scaling-ansatz>

以及对 $Delta K_()^(\( ell \))$ 使用 @k-star-equals-zero-kernel-solution-reprinted，然后匹配各项，我们得到

$ V_()^(\( ell \)) & = [frac(2, 3 a_1^2)] 1 / ell + [frac(2 \( a_2 - a_1^2 \), 3 a_1^4)] frac(log #h(-0.17em) (ell / ell_0), ell^2) thin\
 & + [frac(5 a_2 + a_1 \( 82 a_1 - 90 b_1 \), 3 a_1^4)] 1 / ell^2 + O #h(-0.17em) (frac(log^2 \( ell \), ell^3)) thin \, $<eq:Kstar-equals-zero-vertex-solution>

其中常数尺度 $ell_0$ 与上面 $Delta K_()^(\( ell \))$ 展开中的相同，同样携带解的数据依赖。我们还可以读出支配 $K^star.op = 0$ 普适类顶点渐近衰减的临界指数：$p_V = 1$。

注意这里指数 $p_V = 1$ 的值和四点顶点 $V^(\( ell \)) tilde.op 1 \/ ell$ 的行为，与我们在尺度不变普适类中发现的指数 $p_V = - 1$ 的值及相关行为 $V^(\( ell \)) tilde.op ell$ 不同。还要注意，我们在核行为 $p_0 = 1$ 与 $p_0 = 0$ 中也看到了这种差异，分别对应 $K^star.op = 0$ 类和尺度不变类。然而，当转而考虑无量纲量

$ frac(V_()^(\( ell \)), n (K_()^(\( ell \)))^2) tilde.op 1 / n (1 / ell)^(p_V - 2 p_0) + dots.h thin \, $<eq:k-star-equals-zero-normalized-four-point-scaling-law>

时，我们看到其标度在两类激活之间一致：

$ p_V - 2 p_0 = - 1 thin . $<eq:vertex-scaling-law>

因此，这个#strong[标度律]在不同普适类之间成立。由于归一化量 @eq:k-star-equals-zero-normalized-four-point-scaling-law 控制可观测量的领头有限宽修正——这在 @sec:fluctuations_DLN 中详细讨论过——这样的定律意味着这些修正在表征群流下总是#emph[相关的]。

具体地，归一化顶点函数对尺度不变普适类为

$ frac(V_()^(\( ell \)), n (K_()^(\( ell \)))^2) = (frac(3 A_4, A_2^2) - 1) ell / n + O #h(-0.17em) (1 / n) thin \, $<eq:k-star-equals-zero-normalized-four-point-relu-univ>

对 $K^star.op = 0$ 普适类为

$ frac(V_()^(\( ell \)), n (K_()^(\( ell \)))^2) = (2 / 3) ell / n + O #h(-0.17em) (frac(log (ell), n)) thin \, $<eq:k-star-equals-zero-normalized-four-point-tanh-univ>

有实际意义的是，这意味着相同深度和宽度的 $mono("ReLU")$ 网络与 $mono("tanh")$ 网络对这类修正会有大致相似的敏感度。然而，这个量的 $O #h(-0.17em) (1)$ 系数#emph[确实]依赖特定激活函数：$mono("ReLU")$ 为 $5$，$mono("tanh")$ 为 $2 \/ 3$。在附录 @app:mi-stuff 中，我们将用#emph[信息论]工具进一步分析，并看它如何导致特定激活函数选择下不同的偏好深宽比 $L \/ n$。

==== NLO 度规（裸）
<nlo-metric-bare>
接下来，让我们求解 NLO 度规递归 @eq:finite-width-reprinted-self-energy。代入 $chi_parallel \( K \)$ 的 @eq:chi-parallel-agebriac 和 $j \( K \)$ 的 @eq:g4-algebriac-k-star，我们得到

$ G_()^({1} (ell + 1)) = G_()^({1} (ell)) [1 + 2 a_1 Delta K_()^(\( ell \)) + dots.h] + V_()^(\( ell \)) [a_1 + 3 a_2 Delta K_()^(\( ell \)) + dots.h] thin . $<eq:nlo-metric-recursion-bare>

现在已经熟悉的，让我们假设大 $ell$ 标度拟设

$ G_()^({1} (ell)) = \# (1 / ell)^(p_1) + dots.h thin \, $<eq:nlo-metric-scaling-ansatz>

其中 $p_1$ 是相关临界指数。通过代入先前的解——对 $Delta K^(\( ell \))$ 使用 @k-star-equals-zero-kernel-solution-reprinted，对 $V_()^(\( ell \))$ 使用 @eq:Kstar-equals-zero-vertex-solution——自举 @eq:nlo-metric-recursion-bare，然后插入我们对 $G_()^({1} (ell))$ 的拟设 @eq:nlo-metric-scaling-ansatz 并匹配各项，我们得到

$ G_()^({1} (ell)) = - [frac(1, 3 \( - a_1 \))] + O #h(-0.17em) (frac(log (ell), ell)) thin . $<eq:k-star-equal-zero-self-energy>

这个解要求我们设 $p_1 = 0$，并给出一个在 $ell$ 中为常数的领头贡献。把它与核结合，我们看到有限宽修正后的两点关联函数

$ bb(E) [z_i^(\( ell \)) z_j^(\( ell \))] = delta_(i j) [K^(\( ell \)) + 1 / n G_()^({1} (ell)) + O #h(-0.17em) (1 \/ n^2)] thin \, $<eq:two-point-with-leading-finite-width-reprinted>

由

$ K^(\( ell \)) + 1 / n G_()^({1} (ell)) = [frac(1, \( - a_1 \))] (1 / ell - frac(1, 3 n)) + dots.h thin . $<eq:k-star-full-two-point-with-self-energy>

给出。这个结果应与尺度不变普适类形成对比，在那里 NLO 度规恒为零。

对 NLO 度规，应考虑的适当无量纲量是两点关联函数 @eq:two-point-with-leading-finite-width-reprinted 中修正项与无限宽项之比：

$ 1 / n G_()^({1} (ell)) / K^(\( ell \)) tilde.op 1 / n (1 / ell)^(p_1 - p_0) + dots.h thin \, $<eq:nlo-dimensionless-ratio>

其中指数 $p_1 - p_0$ 控制这个 NLO 修正的相对重要性。在这种情况下我们看到 $p_1 - p_0 = - 1$，意味着上述比值按深宽比 $ell \/ n$ 标度。这再次说明我们有效理论的微扰截断 $ell lt.tilde n$。不过在这个特定情形中，这种标度结果是未能在有限宽下正确调校初始化超参数 $C_W$ 的产物，我们接下来会看到。

==== NLO 度规（重整化）
<nlo-metric-renormalized>
在 @subsec:tanh_univ 中，我们学会了如何为 $K^star.op = 0$ 普适类寻找临界初始化超参数，用核分量的无限宽递归固定超参数 $C_b$ 和 $C_W$。然而，在 @sec:loop-correction 中我们解释过，在大 $n$ 展开中计算的所有可观测量都会收到无穷级数的 $1 \/ n$ 次领头修正。这提示我们本应允许在临界点通过考虑大 $n$ 展开

$ C_b^(\( ell \)) = c_b^(\( ell \) {0}) + c_b^(\( ell \) {1}) / n_(ell - 1) + c_b^(\( ell \) {2}) / n_(ell - 1)^2 + dots.h thin \, $<eq:Cb-expansion>

$ C_W^(\( ell \)) = c_W^(\( ell \) {0}) + c_W^(\( ell \) {1}) / n_(ell - 1) + c_W^(\( ell \) {2}) / n_(ell - 1)^2 + dots.h thin \, $<eq:CW-expansion>

进一步微调初始化超参数，允许我们按 $1 \/ n$ 逐阶调整这些超参数。这样的展开可能在微扰论的每一阶给出额外临界性条件。

考虑有限宽递归 @eq:finite-width-reprinted-vertex 和 @eq:finite-width-reprinted-self-energy，我们看到这类次领头调校不会影响依赖四点顶点的可观测量的领头阶结果，因为这类可观测量的领头贡献已经在 $O #h(-0.17em) (1 \/ n)$ 阶。然而，这些调校确实影响 NLO 度规的解，因为 NLO 度规本身是次领头的。

具体地，NLO 度规递归 @eq:finite-width-reprinted-self-energy 有一个额外贡献，来自把展开 @eq:Cb-expansion 和 @eq:CW-expansion 代入核递归 @eq:finite-width-reprinted-kernel。正比于 $c_b^(\( ell \) {1})$ 或 $c_W^(\( ell \) {1})$ 的项现在是次领头的，因而贡献到 NLO 度规递归：

$ G_()^({1} (ell + 1)) = [c_b^(\( ell \) {1}) + c_W^(\( ell \) {1}) g #h(-0.17em) (K^(\( ell \)))] + chi_parallel^(\( ell \)) G_()^({1} (ell)) + 1 / 8 thin j #h(-0.17em) (K_()^(\( ell \))) V_()^(\( ell \)) / (K_()^(\( ell \)))^2 thin . $<eq:nlo-metric-recursion-renormalized>

用这种新的“重整化”视角，我们看到先前“裸”小节中的分析只是次领头修正 $c_b^(\( ell \) {1}) = c_W^(\( ell \) {1}) = 0$ 的一种特定选择。更一般地，在这个次领头阶我们确实有额外可调的旋钮。

代入 $chi_parallel \( K \)$ 的 @eq:chi-parallel-agebriac、$j \( K \)$ 的 @eq:g4-algebriac-k-star 和 $g \( K \)$ 的 @eq:g0，我们得到代数方程

$ G_()^({1} (ell + 1)) = & c_b^(\( ell \) {1}) + c_W^(\( ell \) {1}) sigma_1^2 [K^(\( ell \)) + a_1 (K^(\( ell \)))^2 + dots.h]\
 & + G_()^({1} (ell)) [1 + 2 a_1 K_()^(\( ell \)) + dots.h] + V_()^(\( ell \)) [a_1 + 3 a_2 K_()^(\( ell \)) + dots.h] thin . $

代入核的解 @k-star-equals-zero-kernel-solution-reprinted 和顶点解 @eq:Kstar-equals-zero-vertex-solution——确保在两者中包括 $ell$ 次领头项——插入 $G_()^({1} (ell))$ 的大 $ell$ 标度拟设 @eq:nlo-metric-scaling-ansatz 并匹配各项，我们得到调校

$ c_b^(\( ell \) {1}) = 0 thin \, #h(2em) c_W^(\( ell \) {1}) = 2 / 3 c_W^(\( ell \) {0}) = frac(2, 3 sigma_1^2) thin \, $<eq:fine-critical-tuning>

产生渐近压低的 NLO 度规解

$ G_()^({1} (ell)) = 2 / 3 [frac(3 a_2 - a_1^2, \( - a_1 \)^3)] 1 / ell + O #h(-0.17em) (frac(log \( ell \), ell^2)) thin \, $<eq:nlo-metric-subleading>

其临界指数为 $p_1 = 1$。具体地，需要调校 $c_b^(\( ell \) {1})$ 来压低线性增长的 $tilde.op ell$ 贡献，而调校 $c_W^(\( ell \) {1})$ 消去我们先前在 @eq:k-star-equal-zero-self-energy 中发现的常数 $O #h(-0.17em) (1)$ 项。

- 从某种意义上说，我们之前在裸分析中很幸运：不做 $c_b^(\( ell \) {1}) = 0$ 调校重做分析时，无量纲比值 @eq:nlo-dimensionless-ratio 随深度二次增长，意味着 NLO 度规在 $ell tilde.op sqrt(n)$ 时支配核。这个次领头修正在达到有效理论的 $ell \/ n$ 微扰截断之前就在参数上变大，实际上意味着它是指数增长的；$c_b^(\( ell \) {1}) eq.not 0$ 最终破坏临界性。

- 从另一种意义上说，我们之前不走运：没有 $c_W^(\( ell \) {1}) = 2 / 3 c_W^(\( ell \) {0})$ 调校时，NLO 度规是领头的 $ell \/ n$ 修正。我们现在看到，若正确处理，$p_1 - p_0 = 0$，无量纲比值 @eq:nlo-dimensionless-ratio 在领头阶随深度为 $O #h(-0.17em) (1)$。这样的修正称为 RG 流下的#emph[边缘]修正。这意味着，虽然我们总得考虑#emph[相关的]四点顶点修正，但只要遵守有限宽调校 @eq:fine-critical-tuning，就应当能忽略 NLO 度规修正。

最后，需要把这类微扰修正纳入临界初始化超参数，为实践中当网络深度 $L$ 接近网络宽度 $n$ 时可能出错提供了另一种视角。即使对这类网络的系综，平均量也需要越来越精细的调校——例如 @eq:Cb-expansion 和 @eq:CW-expansion——才能使描述系综的有效理论达到临界。对任何合理的 $n$ 值，这类修正会很快比表示超参数所用的浮点精度极限更精细。因此实践中把这类大的方形网络调到临界基本上变得不可能。#footnote[注意这与 @sec:solution_DLN 中对深度线性网络描述的大深度混沌行为是完全不同的问题。对尺度不变普适类，NLO 度规修正消失，因此 $c_W^(\( ell \) {1}) = 0$。]

== 尺度不变普适类的有限角度分析
<sec:finite_angle>
本节我们将面对尺度不变普适类激活函数的一个重要微妙之处。

回忆这个类中的激活函数取形式

$ sigma \( z \) = cases(delim: "{", a_(+) z thin \, & z gt.eq 0 thin \,, a_(-) z thin \, & z < 0 thin \,) $<eq:scale-invariant-one-kink-reprint-finite-angle>

并且通常在原点 $z = 0$ 有折点（除了#emph[退化]成员 $mono("linear")$ 激活函数，它有 $a_(+) = a_(-)$）。在脚注 @foot:kink1 中，我们在给出核的 $delta$ 展开 @eq:kernel-expand-1——@eq:kernel-expand-3 后首次提到存在一个微妙之处，略微质疑我们对非平滑 $sigma \( z \)$ 展开的有效性。在脚注 @foot:kink2 中，我们随后描述了这一微妙之处的主要后果。特别地，我们声称对非线性尺度不变激活函数，临界点垂直扰动 $delta delta K_(\[ 2 \])^(\( ell \))$ 作为层函数取常数值是微扰 $delta$ 展开的产物。为正确理解这一声称，我们需要算出这个类激活函数的完整非微扰核递归。这进而让我们能看到上述对核分量 $delta delta K_(\[ 2 \])^(\( ell \))$ 大 $ell$ 渐近行为的修正。

对这一分析，聚焦于具有相同范数的两个输入 $x_(i \; plus.minus)$ 就足够了。在先前设置中，我们假设两个输入彼此靠近，使其差 $delta x_i equiv \( x_(i \; +) - x_(i \; -) \)$ 是微扰小的，$delta x_i lt.double 1$；这里我们对它们的差完全不作假设。鉴于网络演化的对称性，对应这两个输入的两个预激活的各自范数也将相等：

$ K_d^(\( ell \)) equiv bb(E) [1 / n_ell sum_(i = 1)^(n_ell) (z_(i \; +)^(\( ell \)))^2] = bb(E) [1 / n_ell sum_(i = 1)^(n_ell) (z_(i \; -)^(\( ell \)))^2] thin . $<eq:our-points-ghave-equal-norms>

几何上这意味着我们的预激活共同生活在一个半径为 $sqrt(n_ell K_d^(\( ell \)))$ 的 $n_ell$ 维球面上；代数上这意味着平行分量消失 $K_(\[ 1 \])^(\( ell \)) = 0$，参见 @eq:K1-decomposition。往后我们将把 $K_d^(\( ell \))$ 称为#strong[对角核]。#footnote[在微扰意义上，#emph[对角核] $K_d^(\( ell \))$ 在 $delta$ 展开的领头阶等于#emph[中点核] $K_00^(\( ell \))$——中点输入 $x_(i \; 0) equiv \( x_(i \; +) + x_(i \; -) \) \/ 2$ 的核——参见 @eq:kernel-expand-1——@eq:kernel-expand-3。非微扰地，这两个核非常不同。最生动地看出这一点，考虑两个对跖输入 $x_(i \; +) = - x_(i \; -)$。此时中点输入是零向量 $x_(i \; 0) = 0$，第一层中点核由 $K_00^(\( 1 \)) = C_b^(\( 1 \))$ 给出。相反，对角核由 $K_d^(\( 1 \)) = C_b^(\( 1 \)) + \( C_W^(\( 1 \)) \/ n_0 \) sum_(i = 1)^(n_0) x_(i \; plus.minus)^2$ 中任一个给出。]

剩下的动力学变量是预激活之间的极角。因此，我们可以用如下参数化分解两输入核矩阵：

$ K_(alpha_1 alpha_2)^(\( ell \)) = mat(delim: "(", K_(+ +)^(\( ell \)), K_(+ -)^(\( ell \)); K_(- +)^(\( ell \)), K_(- -)^(\( ell \))) = K_d^(\( ell \)) mat(delim: "(", 1, cos #h(-0.17em) (psi^(\( ell \))); cos #h(-0.17em) (psi^(\( ell \))), 1) thin \, #h(2em) psi^(\( ell \)) in [0 \, pi] thin . $<eq:angle-parametrization>

极角 $psi^(\( ell \))$ 从 $0$——此时预激活在 $z_(i \; +) = z_(i \; -)$ 处重合，使核矩阵退化——变化到 $pi$——此时它们在 $z_(i \; +) = - z_(i \; -)$ 处反关联。到目前为止我们所做的只是固定两个输入的范数相等并把核分解为特定坐标选择；这样的选择和参数化可应用于任意激活函数分析。下面我们专门考虑尺度不变激活函数，对这个类可以推导出极角的非微扰递归。

==== 极角的 RG 流
<rg-flow-of-the-polar-angle>
对角核遵循现在已熟悉的单输入核递归 @eq:kernel-diagonal：

$ K_d^(\( ell + 1 \)) = C_b + C_W thin g #h(-0.17em) (K_d^(\( ell \))) = C_b + A_2 C_W K_d^(\( ell \)) thin \, $

其中右边我们代入了尺度不变普适类的显式细节 @eq:recursion-scale-invariant-spin-0，并回忆 $A_2 equiv (a_(+)^2 + a_(-)^2) \/ 2$。这部分分析直接从 @sec:scale-invariant-eft 延续过来。这里回忆，对任意初始化超参数选择我们都能轻松解出递归，特别地，通过设 $C_b = 0$ 和 $A_2 C_W = 1$ 达到临界，此时对角核保持精确常数：$K_d^(\( ell \)) = K_d^(\( 1 \)) equiv K_d^star.op$。

确定了大小的演化后，我们现在需要找到极角 $psi^(\( ell \))$ 的递归。把新分解 @eq:angle-parametrization 代入完整核递归 @eq:kernel-recursion-reminder，递归的非对角分量变为

$ K_d^(\( ell + 1 \)) cos #h(-0.17em) (psi^(\( ell + 1 \))) = C_b + C_W ⟨sigma #h(-0.17em) (z_(+)) sigma #h(-0.17em) (z_(-))⟩_(K^(\( ell \))) thin . $<eq:off-diagonal-recursion>

在这个参数化中，高斯期望读作

$ ⟨sigma #h(-0.17em) (z_(+)) sigma #h(-0.17em) (z_(-))⟩_(K^(\( ell \))) equiv frac(integral d z_(+) d z_(-) med sigma #h(-0.17em) (z_(+)) sigma #h(-0.17em) (z_(-)) e^(- 1 / 2 sum_(alpha_1 \, alpha_2 = plus.minus) K_(\( ell \))^(alpha_1 alpha_2) z_(alpha_1) z_(alpha_2)), 2 pi K_d^(\( ell \)) sin #h(-0.17em) (psi^(\( ell \)))) thin \, $<eq:painful-integral>

其中分母来自计算行列式 $sqrt(lr(|2 pi K^(\( ell \))|))$。为进一步推进，我们需要计算这个痛苦的积分。

在计算一般情形之前，先聚焦于 $mono("ReLU")$。设 $a_(+) = 1$ 和 $a_(-) = 0$，我们看到当 $z_(+) > 0$ 和 $z_(-) > 0$ 时高斯期望的宗量为 $sigma #h(-0.17em) (z_(+)) sigma #h(-0.17em) (z_(-)) = z_(+) z_(-)$，否则消失。这意味着高斯期望 @eq:painful-integral 完全集中在第一象限。此外，注意被积函数在宇称 $(z_(+) \, z_(-)) arrow.r (- z_(+) \, - z_(-))$ 下不变，我们可以巧妙地把第一象限上的积分替换为第一和第三象限上积分的一半。这让我们把上述高斯期望改写为

$ ⟨sigma #h(-0.17em) (z_(+)) sigma #h(-0.17em) (z_(-))⟩_(K^(\( ell \))) = & frac(1 / 2 integral d z_(+) d z_(-) #scale(x: 120%, y: 120%)[\|]_(z_(+) z_(-) > 0) med z_(+) z_(-) thin e^(- 1 / 2 sum_(alpha_1 \, alpha_2 = plus.minus) K_(\( ell \))^(alpha_1 alpha_2) z_(alpha_1) z_(alpha_2)), 2 pi K_d^(\( ell \)) sin #h(-0.17em) (psi^(\( ell \)))) thin . $<eq:nifty-step>

上述结果其实是整个推导中唯一巧妙的一步；其余都只是一连串赫拉克勒斯式的坐标变换。

该序列中有三个坐标变换：

$ z_plus.minus = & frac(u plus.minus w, sqrt(2))\
= & sqrt(frac(K_d^(\( ell \)) [1 + cos #h(-0.17em) (psi^(\( ell \)))], 2)) med x plus.minus sqrt(frac(K_d^(\( ell \)) [1 - cos #h(-0.17em) (psi^(\( ell \)))], 2)) med y thin\
= & sqrt(frac(K_d^(\( ell \)) [1 + cos #h(-0.17em) (psi^(\( ell \)))], 2)) med r cos \( phi.alt \) plus.minus sqrt(frac(K_d^(\( ell \)) [1 - cos #h(-0.17em) (psi^(\( ell \)))], 2)) med r sin \( phi.alt \) thin . $<eq:Herculean-0>

第一个使核对角化从而分布因子化 $p \( z_(+) \, z_(-) \) = p \( u \) p \( w \)$，第二个用核的本征值归一化坐标，最后一个把笛卡尔坐标换成极坐标。#footnote[与 @eq:kernel-eigenvectors 和 @eq:kernel-eigs 中的微扰计算不同，这里的对角化和归一化是非微扰精确的。再想想，虽然我们总能像 @eq:Herculean-0 那样换坐标，但从 @eq:painful-integral 到 @eq:nifty-step 我们用到了 $mono("ReLU")$ 的细节，从而确立了受限的积分区域以及该区域内被积函数的简化形式 $sigma #h(-0.17em) (z_(+)) sigma #h(-0.17em) (z_(-)) arrow.r z_(+) z_(-)$。对一般激活函数，新坐标 @eq:Herculean-0 下的积分仍难计算，我们将不得不求助于按 $psi^(\( ell \))$ 的微扰展开——最终类似于 $delta$ 展开——才能取得进展。] 因此，这让我们把 @eq:nifty-step 指数中的和改写为

$ sum_(alpha_1 \, alpha_2 = plus.minus) K_(\( ell \))^(alpha_1 alpha_2) z_(alpha_1) z_(alpha_2) = frac(u^2, K_d^(\( ell \)) [1 + cos #h(-0.17em) (psi^(\( ell \)))]) + frac(w^2, K_d^(\( ell \)) [1 - cos #h(-0.17em) (psi^(\( ell \)))]) = x^2 + y^2 = r^2 thin \, $<eq:Herculean-1>

而被积函数中的乘积变为

$ z_(+) z_(-) = frac(K_d^(\( ell \)) r^2, 2) [cos \( 2 phi.alt \) + cos #h(-0.17em) (psi^(\( ell \)))] thin \, $<eq:Herculean-2>

积分测度变换为

$ d z_(+) d z_(-) = K_d^(\( ell \)) sin #h(-0.17em) (psi^(\( ell \))) r thin d r thin d phi.alt thin . $<eq:Herculean-3>

把 @eq:Herculean-1——@eq:Herculean-3 代回高斯期望 @eq:nifty-step，我们得到

$ ⟨sigma #h(-0.17em) (z_(+)) sigma #h(-0.17em) (z_(-))⟩_(K^(\( ell \))) = & frac(K_d^(\( ell \)), 8 pi) #h(-0.17em) [integral_0^oo #h(-0.17em) #h(-0.17em) #h(-0.17em) d r med r^3 e^(- r^2 / 2)] #h(-0.17em) integral_0^(2 pi) d phi.alt #scale(x: 180%, y: 180%)[\|]_(cos \( 2 phi.alt \) + cos (psi^(\( ell \))) > 0) #h(-0.17em) #h(-0.17em) [cos \( 2 phi.alt \) + cos #h(-0.17em) (psi^(\( ell \)))] thin . $<eq:relu-non-perturbative-mid>

剩下的现在相对直接。径向积分可以通过另一个坐标变换 $s = r^2 \/ 2$ 求值：

$ integral_0^oo d r med r^3 e^(- r^2 / 2) = integral_0^oo d s med 2 s thin e^(- s) = #scale(x: 180%, y: 180%)[\[] - 2 e^(- s) - 2 s thin e^(- s) #scale(x: 180%, y: 180%)[\]] #scale(x: 180%, y: 180%)[\|]_0^oo = 2 thin . $<eq:relu-radial-integral>

对角度积分，注意 $cos \( 2 phi.alt \)$ 的任意函数在四个区间 $tilde(phi.alt) equiv 2 phi.alt in \[ 0 \, pi \] \, \[ pi \, 2 pi \] \, \[ 2 pi \, 3 pi \] \, \[ 3 pi \, 4 pi \]$ 上给出相同贡献。进一步，在第一个区间内约束 $cos #h(-0.17em) (tilde(phi.alt)) > - cos #h(-0.17em) (psi^(\( ell \)))$ 可以简单地表达为 $tilde(phi.alt) < pi - psi^(\( ell \))$。合在一起，这让我们写出

$  & integral_0^(2 pi) d phi.alt #scale(x: 180%, y: 180%)[\|]_(cos \( 2 phi.alt \) + cos (psi^(\( ell \))) > 0) [cos \( 2 phi.alt \) + cos #h(-0.17em) (psi^(\( ell \)))] thin\
= & 4 integral_0^pi frac(d tilde(phi.alt), 2) #scale(x: 240%, y: 240%)[\|]_(cos \( tilde(phi.alt) \) + cos (psi^(\( ell \))) > 0) [cos \( tilde(phi.alt) \) + cos #h(-0.17em) (psi^(\( ell \)))] thin\
= & 2 integral_0^(pi - psi^(\( ell \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) d tilde(phi.alt) [cos #h(-0.17em) (tilde(phi.alt)) + cos #h(-0.17em) (psi^(\( ell \)))] = 2 sin #h(-0.17em) (psi^(\( ell \))) + 2 (pi - psi^(\( ell \))) cos #h(-0.17em) (psi^(\( ell \))) thin . $<eq:relu-angle-integral>

把 @eq:relu-radial-integral 和 @eq:relu-angle-integral 代入 @eq:relu-non-perturbative-mid，我们最终得到 $mono("ReLU")$ 激活高斯期望的表达式：

$ ⟨sigma #h(-0.17em) (z_(+)) sigma #h(-0.17em) (z_(-))⟩_(K^(\( ell \))) = frac(K_d^(\( ell \)), 2 pi) [sin #h(-0.17em) (psi^(\( ell \))) + (pi - psi^(\( ell \))) cos #h(-0.17em) (psi^(\( ell \)))] thin . $

现在，让我们对任意尺度不变激活函数 @eq:scale-invariant-one-kink-reprint-finite-angle 计算痛苦积分 @eq:painful-integral。一般而言，有来自第一象限正比于 $a_(+)^2$ 的贡献，以及来自第三象限正比于 $a_(-)^2$ 的类似贡献，二者在我们的巧妙技巧后都带约束 $z_(+) z_(-) > 0$。然后还有来自第二和第四象限的贡献，二者都正比于 $a_(+) a_(-)$ 并带约束 $z_(+) z_(-) < 0$。按照与我们之前对 $mono("ReLU")$ 非常相似的步骤，我们可以把高斯期望 @eq:painful-integral 计算为

$ ⟨sigma #h(-0.17em) (z_(+)) sigma #h(-0.17em) (z_(-))⟩_(K^(\( ell \))) = & med frac(K_d^(\( ell \)), 2 pi) \( a_(+)^2 + a_(-)^2 \) integral_0^(pi - psi^(\( ell \))) d tilde(phi.alt) [cos #h(-0.17em) (tilde(phi.alt)) + cos #h(-0.17em) (psi^(\( ell \)))] thin\
 & + frac(K_d^(\( ell \)), 2 pi) \( 2 a_(+) a_(-) \) integral_(pi - psi^(\( ell \)))^pi d tilde(phi.alt) [cos #h(-0.17em) (tilde(phi.alt)) + cos #h(-0.17em) (psi^(\( ell \)))] thin\
= & med frac(K_d^(\( ell \)), 2 pi) (a_(+) - a_(-))^2 [sin #h(-0.17em) (psi^(\( ell \))) - psi^(\( ell \)) cos #h(-0.17em) (psi^(\( ell \)))] thin\
 & + (frac(a_(+)^2 + a_(-)^2, 2)) K_d^(\( ell \)) cos #h(-0.17em) (psi^(\( ell \))) thin . $<eq:evaluated-gaussian-expectation>

核非对角部分的完整非微扰递归 @eq:off-diagonal-recursion 因此求值为

$  & K_d^(\( ell + 1 \)) cos #h(-0.17em) (psi^(\( ell + 1 \)))\
= & C_b + C_W #h(-0.17em) {frac(K_d^(\( ell \)), 2 pi) (a_(+) - a_(-))^2 #h(-0.17em) [sin #h(-0.17em) (psi^(\( ell \))) - psi^(\( ell \)) cos #h(-0.17em) (psi^(\( ell \)))] #h(-0.17em) + #h(-0.17em) (frac(a_(+)^2 + a_(-)^2, 2)) K_d^(\( ell \)) cos #h(-0.17em) (psi^(\( ell \)))} thin . $<eq:off-diagonal-recursion-integrated>

这里我们注意到，尽管算出了高斯期望，我们仍要处理递归在 $psi^(\( ell + 1 \))$ 中高度非线性这一事实。

趁你在这里、我们抓住了你的注意力，让我们再记录尺度不变普适类的另一个非微扰高斯期望结果：$⟨sigma' #h(-0.17em) (z_(+)) sigma' #h(-0.17em) (z_(-))⟩_(K^(\( ell \)))$。这里的积分比上面未取导数的积分容易计算得多，因为在每个象限中期望的宗量 $sigma' #h(-0.17em) (z_(+)) sigma' #h(-0.17em) (z_(-))$ 是常数。按上述相同步骤，这个情形我们得到

$ ⟨sigma' #h(-0.17em) (z_(+)) sigma' #h(-0.17em) (z_(-))⟩_(K^(\( ell \))) = & frac(\( a_(+)^2 + a_(-)^2 \), 4 pi) [integral_0^oo d r med r e^(- r^2 / 2)] integral_0^(2 pi) d phi.alt #scale(x: 180%, y: 180%)[\|]_(cos \( 2 phi.alt \) + cos (psi^(\( ell \))) > 0) thin\
 & + frac(2 a_(+) a_(-), 4 pi) [integral_0^oo d r med r e^(- r^2 / 2)] integral_0^(2 pi) d phi.alt #scale(x: 180%, y: 180%)[\|]_(cos \( 2 phi.alt \) + cos (psi^(\( ell \))) < 0) thin\
= & (frac(a_(+)^2 + a_(-)^2, 2)) - frac(psi^(\( ell \)), 2 pi) (a_(+) - a_(-))^2 thin . $<eq:johnny-b-goode>

我们猜你们现在还没准备好接受它。但你们未来的自己会爱上它。#footnote[这个结果在 @sec:generalization-at-infinity 中研究无限宽尺度不变普适类的泛化误差时会非常有用。]

==== 极角的临界性分析
<criticality-analysis-of-the-polar-angle>
算完递归后，让我们调到临界，并算出极角 $psi^(\( ell \))$ 正确的大 $ell$ 渐近行为。在尺度不变临界点 $C_b = 0$、$A_2 C_W = 1$ 处工作，其中对角核保持常数 $K_d^(\( ell \)) = K_d^star.op$，非对角递归 @eq:off-diagonal-recursion-integrated 简化为关于极角的解耦递归：

$ cos #h(-0.17em) (psi^(\( ell + 1 \))) = & cos #h(-0.17em) (psi^(\( ell \))) + rho [sin #h(-0.17em) (psi^(\( ell \))) - psi^(\( ell \)) cos #h(-0.17em) (psi^(\( ell \)))] thin . $<eq:off-diagonal-recursion-at-criticality>

这里方便地定义了一个新常数

$ rho equiv 1 / pi (a_(+) - a_(-))^2 / (a_(+)^2 + a_(-)^2) thin \, $<eq:rho-definition>

它封装特定尺度不变激活函数的所有细节。粗略地说，$rho$ 是激活函数在原点处折点程度的无量纲度量，对 $mono("linear")$ 激活函数等于零，对 $mono("ReLU")$ 为 $1 \/ pi$。我们立即看到，极角只在且仅对 $rho = 0$ 时精确保持。特别地，我们在 @sec:criticality_DLN 中对 $mono("linear")$ 激活函数看到的完整两输入核矩阵的保持并不推广到该普适类的其他成员。

为了确定极角 $psi^(\( ell \))$ 的大 $ell$ 行为，我们需要一种分析递归 @eq:off-diagonal-recursion-at-criticality 的方法。正如我们一直强调的，分析这类非线性递归的主要工具是找到一个不动点，然后在它附近线性化。#footnote[由于我们已经非微扰地计算了高斯期望 @eq:evaluated-gaussian-expectation，并充分考虑了激活函数缺乏平滑性——常数 $rho$（@eq:rho-definition）刻画其折点程度——此时采用微扰展开完全安全。] 通过检查递归，显然 $psi^star.op = 0$ 是不动点。因此我们应聚焦于小角度区域：$psi^(\( ell \)) lt.double 1$。

在递归 @eq:off-diagonal-recursion-at-criticality 中将三角函数围绕消失的极角展开，线性化递归变为

$ psi^(\( ell + 1 \)) = psi^(\( ell \)) sqrt(1 - frac(2 rho, 3) psi^(\( ell \)) + O #h(-0.17em) (psi^2)) = psi^(\( ell \)) - rho / 3 (psi^(\( ell \)))^2 + O #h(-0.17em) (psi^3) thin . $<eq:off-diagonal-recursion-at-criticality-Taylor>

为求解这个递归，我们可以使用标度拟设 @eq:master-scaling-ansatz，这里它读作

$ psi^(\( ell \)) & = (1 / ell)^(p_psi) [c_(0 \, 0) + O #h(-0.17em) (frac(log ell, ell))] thin \, $

其中临界指数 $p_psi$ 支配极角的衰减。把这个拟设代入递归 @eq:off-diagonal-recursion-at-criticality-Taylor 并匹配方程两边项，我们得到解

$ psi^(\( ell \)) = (3 / rho) 1 / ell + O #h(-0.17em) (frac(log ell, ell^2)) thin . $<eq:scale-invariant-polar-angle>

由此可以读出临界指数 $p_psi = 1$，它是普适的，除了 $rho = 0$ 的退化 $mono("linear")$ 极限，该情形我们有 $p_psi = 0$。

为了把这一结果重新用本章其余部分的语言表达，让我们使用 @eq:trace-projection 把两输入核 @eq:angle-parametrization 投影到 $gamma_(alpha beta)^(\[ a \])$ 表示，然后代入 @eq:scale-invariant-polar-angle：

$ K_(\[ 0 \])^(\( ell \)) = K_d^(\( ell \)) [frac(1 + cos #h(-0.17em) (psi^(\( ell \))), 2)] = K_d^star.op + O #h(-0.17em) (1 / ell^2) thin \, $<eq:finite-angle-spin-0-solution>

$ K_(\[ 2 \])^(\( ell \)) = K_d^(\( ell \)) [frac(1 - cos #h(-0.17em) (psi^(\( ell \))), 2)] = K_d^star.op (frac(9, 4 rho^2)) 1 / ell^2 + O #h(-0.17em) (frac(log ell, ell^3)) thin . $<eq:finite-angle-spin-2-solution>

这些解构成我们先前在脚注 @foot:kink2 中所声称内容的基础。特别地，垂直扰动 $K_(\[ 2 \])^(\( ell \))$ 从对小的深度 $ell lt.double ell_(upright("cross"))$ 近乎常数，交叉过渡为对大的深度 $ell gt.double ell_(upright("cross"))$ 的幂律衰减 $tilde.op 1 \/ ell^2$。#footnote[对 $rho = 0$ 的深度线性网络，解 @eq:finite-angle-spin-2-solution 退化而不适用。不过，从我们刚才的讨论可知，对这类网络极角在任何深度都保持常数。] 这意味着尺度不变垂直扰动的真正临界指数是 $p_perp = 2$。

这里，交叉尺度 $ell_(upright("cross"))$ 大约由

$ ell_(upright("cross")) tilde.op frac(3, rho psi^(\( ell = 1 \))) tilde.op frac(3, 2 rho) sqrt(K_(\[ 0 \])^(\( ell = 1 \)) / K_(\[ 2 \])^(\( ell = 1 \))) thin . $<eq:chrono-cross>

给出。我们通过把由第一层条件设定的小深度常数答案与由 @eq:scale-invariant-polar-angle 给出的大 $ell$ 渐近答案相等得到它；在 @eq:chrono-cross 右边我们进一步用 @eq:finite-angle-spin-0-solution 和 @eq:finite-angle-spin-2-solution 把极角 $psi^(\( ell = 1 \))$ 用核分量表达。我们看到，这个初始角 $psi^(\( ell = 1 \))$ 越小——即两个输入彼此越靠近——我们原先对朴素垂直递归 @eq:scale-invariant-perpendicular-naive 的常数解有效的时间越长，幂律区域开始起作用所需的时间也越长。

上述讨论解释了为什么我们的 $delta$ 展开没有看到这个交叉：在这种分析中，按构造 $K_(\[ 2 \])^(\( ell = 1 \))$ 是无穷小的。这意味着交叉尺度 @eq:chrono-cross 被推到无穷远，对微扰论不可见。另一种看出这一点的方式是：对两个输入的小分离，我们可以把角度改写为

$ psi^(\( ell \)) approx 2 sqrt(frac(delta delta K_(\[ 2 \])^(\( ell \)), K_d^star.op)) + dots.h thin \, $

因此角度递归 @eq:off-diagonal-recursion-at-criticality-Taylor 在平方并重新整理项后可以改写为

$ delta delta K_(\[ 2 \])^(\( ell + 1 \)) = delta delta K_(\[ 2 \])^(\( ell \)) - frac(4 rho, 3 sqrt(K_d^star.op)) (delta delta K_(\[ 2 \])^(\( ell \)))^(3 / 2) + dots.h thin . $

遗憾的是，无法通过泰勒展开产生这样的非整数幂 $3 \/ 2$。给定我们对垂直扰动 $K_(\[ 2 \])^(\( ell \))$ 的拟设 @eq:kernel-expand-3，这解释了为什么修正项先前不可见。（对平滑激活函数没有这个问题；我们的泰勒展开和随后的分析对 $K^star.op = 0$ 普适类完全可以信赖。）

这里的总体教训是：每当遇到奇异的（singular）高斯期望时，我们都要非常小心。将来需要对非线性尺度不变激活函数考虑多个输入时，我们会确保回忆这里的结果。
