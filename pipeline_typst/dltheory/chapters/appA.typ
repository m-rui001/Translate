= 深度学习中的信息
<app:mi-stuff>
#block[
我们能够要求任何物理理论做到什么？……自然[是]一个困难的问题，但对人类心智并非谜团。

Ludwig Boltzmann \[76\]

]
在我们的#emph[初始化] @ch:introduction 中，我们从理论物理的透镜介绍了理解神经网络的有效理论进路。特别地，我们讨论了热力学如何澄清蒸汽机这样的人造机器的行为，随后描述了统计力学如何解释这类宏观律如何由众多微观组分的统计行为产生。借此视角，我们提出一个类似框架或可应用于深度学习理论这一困难问题，如今我们已经将其从#emph[预训练] @ch:tools 一路去魅直至#emph[训练的终点] @ch:eot 。

在本第一个附录中，我们将把深度学习与这些物理领域之间的联系刻画得更细致。为此，我们用#strong[信息论]重新表述此前若干结果。信息论最初由 Shannon 形式化，用以定量理解数字通信，它在统计力学之后约半个世纪发展起来，是最契合数字信息时代的统计微观理论。

尽管二者先验地处理非常不同的主题，统计力学与信息论共享一套语言，并最终都聚焦于同一个主要基本概念：#emph[熵]。对熵的一种特别精巧的组织方式定义了#emph[互信息]，这个正量可用于刻画对一个可观测量的测量能告知我们多少关于另一可观测量的信息。这给出了量化随机变量相互作用所致整体统计依赖的良好方式。因此，本附录第一节(@sec:information-theory)将自包含地介绍熵与互信息，并指出统计力学这一非常物理的模拟场景与信息论这一非常抽象的数字世界之间的联系。

借助这些新工具，我们将能进一步理解深度学习中的信息。特别地，对无限宽神经网络(@sec:information-infinite)，我们将获得关于层内神经元无相互作用以及临界性对于在深层网络中保持区分输入样本所必需信息之必要性的新视角。然后在有限宽下(@sec:information-beyond-infinity)，我们将用#emph[变分原理]证明：近高斯分布的#emph[最大熵原理]使我们能够计算到 $1 \/ n^3$ 阶的熵与信息，而只需知道截断到 $1 \/ n$ 阶的有效 $ell$ 层预激活分布。

在 $1 \/ n^2$ 阶，这将让我们看到一层内神经元群之间存在正比于深度增长的互信息，进一步量化有限宽下神经元的相互作用，并为我们 @subsec:Hebbian 中 Hebb 学习结果提供信息论解释与推广。

在 $1 \/ n^3$ 阶，我们将看到如何选取深宽比 $r equiv L \/ n$ 以最大化作为激活函数泛函的互信息。这个由无监督学习目标产生的最优深宽比 $r^star.op$，定义了一个依赖激活函数的标度，用以区分#emph[有效深]网络——表现良好——与#emph[过深]网络——不再可训练。

同样在 $1 \/ n^3$ 阶，将互信息推广到三组神经元将显示有限宽一层中的信息在神经元之间冗余存储。此分析为#emph[RG 流]的粗粒化机制提供了新视角，使我们理解输入信息如何被更深层神经元表征并共享。

最后，注意这里大多数计算聚焦于预激活的先验分布，用以研究网络架构与激活函数的归纳偏置，但这些信息论工具自然也可推广到本书通篇考虑的各种联合分布，以及贝叶斯后验分布和完全训练后网络的复杂分布。这留下许多待算之物，因此我们希望本章提供了一套有用的新工具箱，可进一步推进你对深度学习的理解。在我们的第二个也是最后一个附录 @app:residual 中，我们将在#emph[残差网络]背景下给出一个#emph[残差]示例来演示这一点。

== 熵与互信息
<sec:information-theory>
本节我们非常简要地概述熵与互信息概念，它们在#emph[统计力学] \[77\] 与#emph[信息论] \[78, 79\] 中都扮演本质角色。

从由概率分布 $p \( x \)$ 支配的离散随机变量 $x in cal(X)$ 开始。在此讨论中，把 $x$ 想成一个特定的可观测结果，把 $cal(X)$ 想成可能结果的集合很合适。概率分布的#strong[熵]由

$ cal(S) #h(-0.17em) [p \( x \)] equiv - sum_(x in cal(X)) p \( x \) log p \( x \) thin \, $<eq:entropy-shannon-formula-sum>

给出，它是分布的#emph[泛函]，以分布为输入并输出一个数。因此我们应把熵看作整个概率分布的一种性质。

为感受这个量为何有用，考虑它的两个极端。首先，当分布完全#emph[有序]——即 $p \( x \) = delta_(x x')$ 使 $p \( x' \) = 1$，某一结果 $x' in cal(X)$ 以#emph[绝对确定]出现而其他结果概率为零——熵最小，为

$ cal(S) #h(-0.17em) [p \( x \)] = - sum_(x in cal(X)) delta_(x x') log #h(-0.17em) (delta_(x x')) = 0 thin \, $<eq:entropy-minimal>

因为 $x'$ 贡献 $1 log \( 1 \) = 0$，其他 $x$ 值贡献 $0 log \( 0 \) = 0$。其次，当分布完全#emph[无序]——即 $p \( x \) = 1 \/ \| cal(X) \|$，可能结果 $x$ 均匀分布，没有哪个结果比其他更可能——熵最大，为

$ cal(S) #h(-0.17em) [p \( x \)] = - sum_(x in cal(X)) frac(1, \| cal(X) \|) log #h(-0.17em) (frac(1, \| cal(X) \|)) = log \( \| cal(X) \| \) thin . $<eq:entropy-maximal>

因此，在物理中熵常被视为由随机变量 $x$ 刻画的系统#strong[无序度]的度量。#footnote[既然我们此刻戴着物理学家的帽子，关于熵的单位有一句(无)序的话要说。按照我们在 @sec:perturbation 脚注~@foot:dimensional-analysis 对#emph[量纲分析]的讨论，概率的对数与#emph[作用量]同量纲，同样必须无量纲。不过，通过改变对数的底，我们可以改变 @eq:entropy-shannon-formula-sum 前的乘性常数，从而改变熵的含义:

- 仍戴着物理学家帽子，我们会用底为 $e$ 的自然对数，以名字很傻的单位#emph[奈特]度量熵。(有些物理学家还会把 @eq:entropy-shannon-formula-sum 乘以 Boltzmann 常数 $k_(upright("B"))$，这在#emph[热力学]中熵的宏观应用里很自然，此时熵的单位为#emph[焦耳每开尔文]。)

- 戴上计算机科学家的帽子——我们为正文下一段预先戴上——我们会用以 $2$ 为底的对数，以#emph[二进制数字]即大概熟悉的#strong[比特]为单位。这在信息论语境中最自然，此时熵 @eq:entropy-shannon-formula-sum 有时称为#emph[Shannon 熵]。比特也成为计算机内存单位的原因在于熵的状态计数直觉：一块能存储 $10^9$ 个 $mono("比特")$ 的硬盘有 $2^(10^9)$ 个独特状态，这些比特的任何特定排列，即系统的任何特定状态，先验等可能。

本章我们将使用自然底 $e$，这在研究高斯分布与近高斯分布的熵时也非常自然。] <footnote-entropy-dimensions-nats-vs-bits>在每个结果等可能的最大情形，熵也可解释为计数系统状态数的方式——即 $cal(X)$ 中不同结果的数目——因为它等于该计数的对数。#footnote[有限个状态上的均匀分布与熵最大值之间的这一联系，是#emph[最大熵原理]的一例，源自所谓 Laplace 的#emph[无差别原理]：没有任何其他信息时，系统处于任何特定状态的所有先验概率都应相等。(我们将在 @sec:information-beyond-infinity 讨论，当我们确实拥有关于状态的某些信息时，熵便不再由均匀分布最大化。)

注意，这一无差别原理作为微观统计力学的主要假设，被应用于(近似)等能的宏观热力学状态，而相关熵 @eq:entropy-maximal 有时称为#emph[Boltzmann 熵]。相比之下，完全一般的公式 @eq:entropy-shannon-formula-sum 在统计力学语境中有时称为#emph[Gibbs 熵]。

最后，对贝叶斯主义者而言，这一无差别原理提供了选择一组先验信念的自然方式，尊重此无差别原理的先验分布有时称为#emph[无信息先验]。尽管部分受到奥卡姆剃刀启发的推动，贝叶斯主义者#emph[主观]采纳此类先验，与 Bayes 因子自动且客观地体现奥卡姆剃刀非常不同，参见我们在 @subsec:bayesian-model-comparison 对贝叶斯模型比较的讨论。]

为获得更多直觉，考虑信息论的视角。在熵公式 @eq:entropy-shannon-formula-sum 中，期望内的量称为#strong[惊奇度]:

$ s \( x \) equiv - log p \( x \) = log #h(-0.17em) [frac(1, p \( x \))] thin \; $<eq:surprisal-def>

因为对特定结果 $x$，分布 $p \( x \)$ 量化观测到 $x$ 的频率或似然，而对数是其自变量的单调函数，惊奇度随结果 $x$ 的先验稀有性增长，从而量化实际观测到特定 $x$ 有多令人惊奇或有多少信息。因此，惊奇度也定量衡量作此观测后获得多少新#strong[信息]。对所有可能结果 $cal(X)$ 平均惊奇度即得熵 @eq:entropy-shannon-formula-sum，因此熵可理解为观测的预期惊奇度或可获信息量:

$ cal(S) #h(-0.17em) [p \( x \)] equiv bb(E) [s \( x \)] thin . $<eq:entropy-as-expectation-of-surprisal>

除各种良好解释外，熵还满足若干优美数学性质。首先，它明显非负:

$ cal(S) #h(-0.17em) [p \( x \)] gt.eq 0 thin . $<eq:entropy-positivity>

由概率允许范围 $0 lt.eq p \( x \) lt.eq 1$ 可知量 $- p \( x \) log p \( x \) gt.eq 0$ 非负，进而熵 @eq:entropy-shannon-formula-sum 是非负项之和。此外，熵取最小值并为零 @eq:entropy-minimal，当且仅当分布完全有序，即对某一结果由 Kronecker delta 给出。

熵的另一重要性质是对由因子化联合分布 $p \( x \, y \) = p \( x \) thin p \( y \)$ 描述、从而统计独立~@eq:independence-random-variables 的两个随机变量 $x in cal(X)$ 与 $y in cal(Y)$ 的#emph[可加性]:

$ cal(S) #h(-0.17em) [p \( x \, y \)] & = - sum_(x in cal(X) \, y in cal(Y)) p \( x \, y \) log p \( x \, y \)\
 & = - sum_(x in cal(X) \, y in cal(Y)) p \( x \) p \( y \) [log p \( x \) + log p \( y \)]\
 & = - sum_(x in cal(X)) p \( x \) log p \( x \) - sum_(y in cal(Y)) p \( y \) log p \( y \)\
 & = cal(S) #h(-0.17em) [p \( x \)] + cal(S) #h(-0.17em) [p \( y \)] thin . $<eq:entropy-additivity>

直观上，若两个可观测量独立，则分别观测它们各所得的预期信息量就是各自观测所得信息之和。对于个体结果概率很小的宏观系统，这使熵成为实际上有用的量：独立结果的概率相乘产生越来越小的数，而惊奇度以及熵则简单相加。

可加性 @eq:entropy-additivity 有非常物理的解释：熵通常是#strong[广延]量，即随系统的#strong[自由度]数或微观尺寸标度。考虑到熵的状态计数解释这应合理：若变量 $x$ 描述一块 $1 med mono("TB")$ 硬盘的可能内容，变量 $y$ 独立描述另一块 $1 med mono("TB")$ 硬盘的可能内容，则硬盘总存储容量可加，等于 $2 med mono("TB")$。由于组合"硬盘"系统可用状态数是各块"硬盘"状态数的乘积，它们的熵可加。

然而，若硬盘不独立而受#emph[约束]，使一块镜像另一块，则总存储容量#emph[次可加]，而等于 $1 med mono("TB")$。#footnote[这种配置有一个实际实现叫#emph[RAID 1]，其中 RAID 代表#emph[廉价磁盘冗余阵列]，通过在两块硬盘间制造数据冗余来实现容错。] 此时由于严格约束在两块硬盘内容间制造强关联，系统自由度只有我们天真以为的一半。

因此更一般地，对受其间非零相互作用约束的两个统计#emph[相关]可观测量，熵满足所谓#emph[次可加性]:

$ cal(S) #h(-0.17em) [p \( x \, y \)] < cal(S) #h(-0.17em) [p \( x \)] + cal(S) #h(-0.17em) [p \( y \)] thin . $<eq:entropy-subadditivity>

换言之，联合分布 $p \( x \, y \)$ 的熵总小于或等于边缘分布 $p \( x \)$ 与 $p \( y \)$ 的熵之和。这在物理上也直观：若两个随机变量统计相关，则对 $x$ 的观测传达了关于观测 $y$ 可能结果的信息，因此观测 $y$ 传达的信息不像我们事先不知道 $x$ 时那么多。#footnote[对数学好奇者，我们可把这个直觉变成简短证明。通常路线是先证明#emph[Jensen 不等式]，再将其应用于名为#strong[Kullback--Leibler(KL)散度]的辅助对象。

先陈述再证明 Jensen 不等式。考虑 $N$ 个元素 $a_(mu = 1 \, dots.h \, N)$ 上的离散概率分布，相应概率 $p_mu$ 满足 $sum_(mu = 1)^N p_mu = 1$。再考虑凸函数 $f \( a \)$，即对所有 $lambda in \[ 0 \, 1 \]$ 以及函数定义域内的数 $a_1$ 与 $a_2$ 满足

$ f #scale(x: 120%, y: 120%)[\(] lambda a_1 + \( 1 - lambda \) a_2 #scale(x: 120%, y: 120%)[\)] gt.eq lambda f \( a_1 \) + \( 1 - lambda \) f \( a_2 \) thin \, $<eq:convexity-def>

的函数。Jensen 不等式说此类函数的期望大于或等于函数作用于均值:

$ bb(E) [f \( a \)] gt.eq f #h(-0.17em) (bb(E) [a]) thin . $<eq:jensen-def>

这可对 $N$ 归纳证明。首先注意 $N = 1$ 时 @eq:jensen-def 显然成立。然后

$ bb(E) [f \( a \)] equiv sum_(mu = 1)^(N + 1) p_mu f \( a_mu \) = & p_(N + 1) f \( a_(N + 1) \) + (1 - p_(N + 1)) sum_(mu = 1)^N frac(p_mu, 1 - p_(N + 1)) f \( a_mu \) thin\
gt.eq & p_(N + 1) f \( a_(N + 1) \) + (1 - p_(N + 1)) f #h(-0.17em) (sum_(mu = 1)^N frac(p_mu, 1 - p_(N + 1)) a_mu) thin\
gt.eq & f #h(-0.17em) (p_(N + 1) a_(N + 1) + (1 - p_(N + 1)) sum_(mu = 1)^N frac(p_mu, 1 - p_(N + 1)) a_mu) = f #h(-0.17em) (bb(E) [a]) thin \, $

其中从第一行到第二行对 $N$ 个元素用了 Jensen 不等式 @eq:jensen-def，从第二行到第三行用了函数凸性 @eq:convexity-def。

下一步，引入离散变量 $x in cal(X)$ 的两个#emph[不同]概率分布 $p \( x \)$ 与 $q \( x \)$ 之间的 KL 散度(有时称#emph[相对熵]):

$ K L [p \( x \) thin \| \| thin q \( x \)] equiv sum_(x in cal(X)) p \( x \) log #h(-0.17em) [frac(p \( x \), q \( x \))] = - cal(S) #h(-0.17em) [p \( x \)] + cal(S) #h(-0.17em) [p \( x \) \, q \( x \)] thin \, $<eq:KL-divergence-def>

它是两个分布 $p \( x \)$ 与 $q \( x \)$ 的多泛函，且重要的是对其函数自变量#emph[不对称]。这里 $cal(S) #h(-0.17em) [p \( x \) \, q \( x \)] equiv - sum_(x in cal(X)) p \( x \) log q \( x \)$ 是非对称量，称为#emph[交叉熵]。正如 @subsec:cross-entropy 脚注~@footnote:KL 首次提到的,KL 散度是两个不同分布接近程度的一种非对称度量，并与#emph[交叉熵损失] @eq:loss-cross-entropy 密切相关。

最后，对凸函数 $f \( a \) = - log \( a \)$ 和离散元素 $a_mu = q \( x \) \/ p \( x \)$ 应用 Jensen 不等式，证明 KL 散度非负:

$ K L [p \( x \) thin \| \| thin q \( x \)] equiv sum_(x in cal(X)) p \( x \) log #h(-0.17em) [frac(p \( x \), q \( x \))] gt.eq - log #h(-0.17em) [sum_(x in cal(X)) p \( x \) frac(q \( x \), p \( x \))] = - log \( 1 \) = 0 thin . $<eq:KL-proof>

要完成证明，注意 KL 散度正性 @eq:KL-proof 在选择分布 $K L [p \( x \, y \) thin \| \| thin p \( x \) thin p \( y \)]$ 时蕴含熵次可加性 @eq:entropy-subadditivity。]

把这个论证倒过来，并把 @eq:entropy-subadditivity 左边右边互换，让我们定义两个随机变量之间的#strong[互信息]为:

$ cal(I) [p \( x \, y \)] & equiv cal(S) #h(-0.17em) [p \( x \)] + cal(S) #h(-0.17em) [p \( y \)] - cal(S) #h(-0.17em) [p \( x \, y \)] thin\
 & = sum_(x in cal(X) \, y in cal(Y)) p \( x \, y \) log #h(-0.17em) [frac(p \( x \, y \), p \( x \) thin p \( y \))] thin . $<eq:mutual-information>

这是联合概率分布的泛函，给出对 $x in cal(X)$ 的观测传达多少关于对 $y in cal(Y)$ 的观测的信息(反之亦然)的平均度量。如此重组后，我们看到熵的次可加性~@eq:entropy-subadditivity 蕴含互信息的非负性

$ cal(I) [p \( x \, y \)] gt.eq 0 thin \, $<eq:positivity-of-mutual-information>

等号成立当且仅当可观测结果集合 $cal(X)$ 与 $cal(Y)$ 统计独立。#footnote[注意互信息 @eq:mutual-information 也可看作联合分布 $p \( x \, y \)$ 与边缘分布乘积 $p \( x \) thin p \( y \)$ 之间的 KL 散度 @eq:KL-divergence-def。也就是说，互信息 $cal(I) [p \( x \, y \)]$ 告诉我们联合分布离独立分布乘积有多近，非零互信息标志统计依赖。] 因此，联合分布的互信息告诉我们关于产生非平凡关联的#emph[相互作用]的信息，那些关联正是统计依赖的标志。我们将在 @sec:information-infinite 显式计算无限宽神经网络的预激活互信息，并在 @sec:information-beyond-infinity 计算有限宽神经网络的：可以想见，有限宽下神经元的相互作用将导致非零互信息。

作为此类计算前的最后准备，我们需要把熵定义~@eq:entropy-shannon-formula-sum 从离散结果推广到连续随机变量:

$ cal(S) #h(-0.17em) [p \( x \)] equiv - integral #h(-0.17em) d x med p \( x \) thin log p \( x \) = bb(E) [s \( x \)] thin . $<eq:entropy-shannon-formula-integral>

熵仍是惊奇度 @eq:surprisal-def 的期望，但为取该期望，我们现在必须求积分而非求和。由于过渡到连续统实际涉及一个物理上有趣的微妙之处，让我们用几段来阐明这个定义 @eq:entropy-shannon-formula-integral。

首先从数学上理解这一微妙。由于随机变量是连续的，我们可以在连续#emph[结果空间] $cal(X)$ 中作平滑单调的坐标变换，从 $x$ 到 $tilde(x) equiv tilde(x) \( x \)$。由于这类坐标是任意的，自洽性要求观测到 $x$ 在区间 $\[ x_1 \, x_2 \]$ 之间的概率，与观测到 $tilde(x)$ 在 $\[ tilde(x) \( x_1 \) \, tilde(x) \( x_2 \) \]$ 中的概率相同。用方程表示，即

$ p \( x_1 < x < x_2 \) equiv integral_(x_1)^(x_2) d x med p \( x \) thin $

必须等于

$ p \( tilde(x)_1 < tilde(x) < tilde(x)_2 \) equiv integral_(tilde(x) \( x_1 \))^(tilde(x) \( x_2 \)) d tilde(x) med p \( tilde(x) \) = integral_(x_1)^(x_2) d x med frac(d tilde(x), d x) med p #scale(x: 180%, y: 180%)[\(] tilde(x) \( x \) #scale(x: 180%, y: 180%)[\)] thin \, $

其中最后一步用了积分测度在坐标变换下的标准变换性质。因此，两个分布 $p \( tilde(x) \)$ 与 $p \( x \)$ 必须满足

$ p #scale(x: 180%, y: 180%)[\(] tilde(x) \( x \) #scale(x: 180%, y: 180%)[\)] equiv frac(d x, d tilde(x)) med p \( x \) thin \, $<eq:probability-coordinate-change>

即单变量概率密度的著名坐标变换公式。那么期望惊奇度如何？在同一坐标变换下，熵 @eq:entropy-shannon-formula-integral 为

$ cal(S) #h(-0.17em) [p \( tilde(x) \)] = & - integral #h(-0.17em) d tilde(x) med p \( tilde(x) \) thin log p \( tilde(x) \) thin\
= & - integral d x thin frac(d tilde(x), d x) med frac(d x, d tilde(x)) med p \( x \) thin [log p \( x \) + log #h(-0.17em) (frac(d x, d tilde(x)))] thin\
= & cal(S) #h(-0.17em) [p \( x \)] + integral d x med p \( x \) thin log #h(-0.17em) (frac(d tilde(x), d x)) thin \, $<eq:entropy-shift-coordinate>

其中第二行再次用了积分测度的标准坐标变换性质，并用 @eq:probability-coordinate-change 把概率分布用旧坐标表示。因此，通过一般的(单调)坐标变换，我们能够通过巧妙选择变换的 Jacobian $d tilde(x) \/ d x$ 让熵取任意想要的值，甚至负值！

现在理解这一微妙之处的物理意义。考虑一个仅由乘性因子构成的坐标变换 $tilde(x) = c x$，这就像改变我们用来测量可观测量 $x$ 的基本单位，从 $mono("英寸")$ 变为 $mono("米")$。此时每个特定结果的惊奇度都平移同一常数 $Delta s \( x \) = log c$，熵亦然。因此对连续量，熵对测量可观测量的单位选择有加性敏感，我们的确应在定义熵 @eq:entropy-shannon-formula-integral 时一并指定这些单位。#footnote[对任何#emph[有量纲]可观测量，概率#emph[密度] $p \( x \)$ 也必须是有量纲的，以便观测到 $x$ 在区间 $\[ x_1 \, x_2 \]$ 中的概率 $p \( x_1 < x < x_2 \) equiv integral_(x_1)^(x_2) d x med p \( x \)$ 恰当地无量纲。然而，把 $p \( x \)$ 这样的有量纲对象按 $log p \( x \)$ 放入对数自变量是不合法的，正如我们在 @ch:tools 脚注~@foot:dimensional-analysis 所讨论。这是看待连续概率分布(即概率密度)需要指定测量单位才能恰当定义熵的另一种方式。

对好奇且可能担忧的读者，应指出包含我们贝叶斯模型比较中观测依赖的#emph[Bayes 因子]~@eq:bayes-factor 在观测 $y_(cal(A))$ 的坐标变换下不变。那里最终重要的是不同假设#emph[证据]的相对大小，而非各个证据的绝对值。

另外，请不要把概率密度的单位问题(它使熵平移一个加性常数)与我们在脚注~@footnote-entropy-dimensions-nats-vs-bits 讨论的熵单位(它使熵乘一个常数)混淆。注意对离散概率分布，概率分布给出简单概率，已经无量纲，参见脚注~@footnote-entropy-dimensions-nats-vs-bits 中的简短讨论。]

或许最明智的选择是按我们物理上可区分的最小 $x$ 测量来设置测量单位——换言之，按物理世界约束所设的精度极限。这一精度极限 $epsilon.alt$ 有时称为#emph[截断]，实践中意味着我们只关心发现 $x$ 在 $\[ x_0 \, x_0 + epsilon.alt \]$ 之间的离散概率。#footnote[请不要把这里的#emph[测量精度截断]与有效理论的#emph[微扰截断]——深宽比 $r equiv L \/ n$——混淆。虽然二者都可视为重要标度，其物理含义非常不同：前者给出两个可观测量的测量之间最小可分辨差异 $epsilon.alt equiv min \( \| z_2 - z_1 \| \)$；后者，有效理论截断 $L \/ n$ 设定在预激活分布 $p \( z \)$ 中必须计入有限宽修正的标度。] 这样的结果空间离散化随后将确保熵始终为正 @eq:entropy-positivity，因为我们现在再次处理离散概率。#footnote[在深度学习语境中，一个自然选择是网络变量的浮点表示精度极限。由于 `float` 类型的精度顾名思义相对于所存数值，或许可选择相关范围内的最小精度。]

若熵对某个有些任意的截断的这种物理敏感性让你困扰，也许你应考虑互信息的连续类比

$ cal(I) [p \( x \, y \)] & equiv cal(S) #h(-0.17em) [p \( x \)] + cal(S) #h(-0.17em) [p \( y \)] - cal(S) #h(-0.17em) [p \( x \, y \)] thin\
 & = integral #h(-0.17em) d x d y med p \( x \, y \) thin log #h(-0.17em) [frac(p \( x \, y \), p \( x \) thin p \( y \))] thin \, $<eq:mutual-information-continuous>

其中用熵给出的定义与离散情形 @eq:mutual-information 相同。特别地，互信息对测量坐标选择不敏感。要看清缘由，考虑两个连续随机变量 $x$ 与 $y$ 及独立单调坐标变换

$ p #scale(x: 180%, y: 180%)[\(] tilde(x) \( x \) #scale(x: 180%, y: 180%)[\)] = frac(d x, d tilde(x)) med p \( x \) thin \, #h(2em) p #scale(x: 180%, y: 180%)[\(] tilde(y) \( y \) #scale(x: 180%, y: 180%)[\)] = frac(d y, d tilde(y)) med p \( y \) thin \, #h(2em) p #scale(x: 180%, y: 180%)[\(] tilde(x) \( x \) \, tilde(y) \( y \) #scale(x: 180%, y: 180%)[\)] = frac(d x, d tilde(x)) frac(d y, d tilde(y)) med p \( x \, y \) thin \, $<eq:MI-invariant-transformations>

其中我们使用与上文类似的概率自洽性论证。据此，现在可以证明互信息 @eq:mutual-information-continuous 在这些坐标变换下保持不变:

$ cal(I) [p \( tilde(x) \, tilde(y) \)] & equiv cal(S) #h(-0.17em) [p \( tilde(x) \)] + cal(S) #h(-0.17em) [p \( tilde(y) \)] - cal(S) #h(-0.17em) [p \( tilde(x) \, tilde(y) \)] thin\
 & = integral #h(-0.17em) d tilde(x) d tilde(y) med p \( tilde(x) \, tilde(y) \) thin log #h(-0.17em) [frac(p \( tilde(x) \, tilde(y) \), p \( tilde(x) \) thin p \( tilde(y) \))] thin\
 & = integral #h(-0.17em) d x d y med p \( x \, y \) thin log #h(-0.17em) [frac(p \( x \, y \), p \( x \) thin p \( y \))] equiv cal(I) [p \( x \, y \)] thin . $<eq:mutual-information-invariant>

从第二行到第三行，坐标变换因子 $d x \/ d tilde(x)$ 与 $d y \/ d tilde(y)$ 在对数内部完全消去，而测度的变换消去了对数外的坐标变换因子。因此互信息对连续随机变量完全良定义，独立于截断 $epsilon.alt$。因此，在一致且固定地选择单位后，把熵作为计算互信息的中间步骤完全有效，我们将在后续各节利用这一事实。

最后，注意互信息概念可推广到多于两个随机变量。例如在 @sec:information-beyond-infinity，我们将考虑三个随机变量 $x in cal(X)$、$y in cal(Y)$ 与 $z in cal(Z)$ 之间的#strong[三方信息]:

$  & cal(I)_3 [p \( x \, y \, z \)] thin\
equiv & cal(I) [p \( x \, y \)] - cal(I) [p \( x \, y \| z \)] thin\
= & cal(S) #h(-0.17em) [p \( x \)] + cal(S) #h(-0.17em) [p \( y \)] + cal(S) #h(-0.17em) [p \( z \)] - cal(S) #h(-0.17em) [p \( x \, y \)] - cal(S) #h(-0.17em) [p \( y \, z \)] - cal(S) #h(-0.17em) [p \( z \, x \)] + cal(S) #h(-0.17em) [p \( x \, y \, z \)] thin\
= & sum_(x in cal(X) \, y in cal(Y) \, z in cal(Z)) p \( x \, y \, z \) thin log #h(-0.17em) [frac(p \( x \, y \) thin p \( y \, z \) thin p \( z \, x \), p \( x \) thin p \( y \) thin p \( z \) thin p \( x \, y \, z \))] thin . $<eq:TI-definition>

这里 $cal(I) [p \( x \, y \| z \)]$ 是以 $z$ 为条件的 $x$ 与 $y$ 之间联合分布的互信息，$p \( x \, y \| z \)$，而 $cal(I)_3 [p \( x \, y \, z \)]$ 的最终表达式清楚表明：#emph[(a)] 它对其三个自变量完全对称；#emph[(b)] 你想象中的连续类比独立于截断，并在类似 @eq:MI-invariant-transformations 的坐标变换下不变。

并非显而易见的是，三方信息既可为正也可为负。从 @eq:TI-definition 第一式，我们可以获得对三方信息含义的一些直觉：它衡量知道第三个随机变量(照此写法为 $z$)是增加还是减少另两个变量之间的互信息。当为正时，表明 $z$ 包含关于 $x$ 与 $y$ 的信息，因此知道 $z$ 会减少你通过测量 $y$ 所获关于 $x$ 的信息量；信息在这三个变量之间#emph[冗余]存储。当为负时，表明信息以如下方式分布于 $x$、$y$、$z$ 中：通过测量 $y$ 所获关于 $x$ 的信息，少于先知道 $z$ 时；此时信息在这三个变量之间#emph[协同]存储。#footnote[正三方信息的极端例子是 $x$、$y$、$z$ 完全相关、彼此精确副本。在这冗余情形中，$cal(I) [p \( x \, y \)] > 0$，因为知道 $y$ 就告诉你关于 $x$ 的一切；但 $cal(I) [p \( x \, y \| z \)] = 0$，因为以 $z$ 为条件意味着再观测 $y$ 没有什么关于 $x$ 可学。这种情形的例子是同一本书的三份副本。

负三方信息的极端例子是 $x$ 与 $y$ 的联合分布因子化 $p \( x \, y \) = p \( x \) thin p \( y \)$，但以 $z$ 为条件后不因子化 $p \( x \, y \| z \) eq.not p \( x \| z \) thin p \( y \| z \)$。在此协同情形中，$cal(I) [p \( x \, y \)] = 0$，因为无 $z$ 时变量统计独立，但 $cal(I) [p \( x \, y \| z \)] > 0$，因为存在由 $z$ 中介的关联。这种情形的例子可以是一种把密钥分发给三方的编码：知道任意两份对密钥毫无信息，但三份合起来可重构密钥。]

== 无限宽下的信息：临界性
<sec:information-infinite>
有了这段信息丰富的导言，现在让我们把这些抽象定义具体化，用以更好理解神经网络的先验分布。

首先聚焦于无限宽神经网络第 $ell$ 层的 $m$ 个预激活 $z_(i \; alpha)^(\( ell \))$。取决于你从正文何处来到本附录，你大概已牢记：此类预激活服从零均值高斯分布

$ p #h(-0.17em) (z_1 \, dots.h \, z_m #scale(x: 180%, y: 180%)[\|] cal(D)) = 1 / sqrt(lr(|2 pi K|)^m) exp #h(-0.17em) (- 1 / 2 sum_(i = 1)^m sum_(alpha_1 \, alpha_2 in cal(D)) K^(alpha_1 alpha_2) z_(i \; alpha_1) z_(i \; alpha_2)) thin \, $<eq:GP-for-once-more>

其中本式及本节中我们将在各处省略层指标以清爽表达。该分布的熵~@eq:entropy-shannon-formula-integral 为

$ cal(S) #h(-0.17em) [p #h(-0.17em) (z_1 \, dots.h \, z_m #scale(x: 180%, y: 180%)[\|] cal(D))] = & ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨1 / 2 sum_(i = 1)^m sum_(alpha_1 \, alpha_2 in cal(D)) K^(alpha_1 alpha_2) z_(i \; alpha_1) z_(i \; alpha_2)⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_K + log #h(-0.17em) (sqrt(lr(|2 pi K|)^m)) thin\
= & m / 2 (N_(cal(D)) + log lr(|2 pi K|)) = m / 2 log lr(|2 e pi K|) thin \, $<eq:entropy-preactivation-infinite-width-multi>

其中提醒 $lr(|2 pi e K|)$ 是 $N_(cal(D))$ 乘 $N_(cal(D))$ 矩阵 $2 pi e K_(alpha_1 alpha_2)$ 的行列式。#footnote[本节和下一节中，为方便我们忽略连续熵定义中的歧义，直接按公式 @eq:entropy-shannon-formula-integral 使用。这是允许的，因为我们最终关心的是互信息等独立于截断的量，而在解释 @eq:entropy-preactivation-infinite-width-multi 这样的熵时我们从不关心其绝对值。] 由此得出的结论是熵是#emph[广延]的，正比于联合分布 @eq:GP-for-once-more 中的神经元数 $m$。这展示了在深度学习语境下熵如何计数#emph[自由度]——此处是通过计数神经元——而对神经元数的精确可加性向我们表明无限宽一层中各个神经元无相互作用且统计独立。

为直接确认这一点，让我们计算同一层 $ell$ 中两组神经元 $cal(M)_1 = {1 \, dots.h \, m_1}$ 与 $cal(M)_2 = {m_1 + 1 \, dots.h \, m_1 + m_2}$ 之间的互信息。就其平凡性而言详尽得令人痛苦:

$  & cal(I) [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 #scale(x: 180%, y: 180%)[\|] cal(D))] thin\
= & cal(S) #h(-0.17em) [p #h(-0.17em) (z_1 \, dots.h \, z_(m_1) #scale(x: 180%, y: 180%)[\|] cal(D))] + cal(S) #h(-0.17em) [p #h(-0.17em) (z_(m_1 + 1) \, dots.h \, z_(m_1 + m_2) #scale(x: 180%, y: 180%)[\|] cal(D))] - cal(S) #h(-0.17em) [p #h(-0.17em) (z_1 \, dots.h \, z_(m_1 + m_2) #scale(x: 180%, y: 180%)[\|] cal(D))] thin\
= & [m_1 + m_2 - \( m_1 + m_2 \)] 1 / 2 log lr(|2 e pi K|) = 0 thin . $<eq:MIT-zeroth-order>

其中最后一行以三种不同方式用了 @eq:entropy-preactivation-infinite-width-multi。这一零互信息确认：在无限宽下，学习一层中某些神经元的激活不传达关于任何其他神经元激活的信息。要得到有限结果，我们必须从无限宽极限退后(@sec:information-beyond-infinity)。

尽管如此，对固定神经元我们确实期望不同输入之间存在非平凡关联，因而也有有限互信息。为研究这一点，取两个输入 $x_(i \; +)$ 与 $x_(i \; -)$，计算某一神经元 $z_(1 \; +)$ 与 $z_(1 \; -)$ 的预激活之间的互信息。把熵~@eq:entropy-preactivation-infinite-width-multi 代入互信息定义~@eq:mutual-information，得

$ cal(I) [p #h(-0.17em) (z_(1 \; +) \, z_(1 \; -) \| x_plus.minus)] = & 1 / 2 [log \( K_(+ +) \) + log \( K_(- -) \) - log #h(-0.17em) (K_(+ +) K_(- -) - K_(+ -)^2)] thin\
= & 1 / 2 log #h(-0.17em) (frac(K_(+ +) K_(- -), K_(+ +) K_(- -) - K_(+ -)^2)) thin . $<eq:MI-one-neuron-many-samples>

聚焦于范数相等从而 $K_(+ +) = K_(- -) = K_(\[ 0 \]) + K_(\[ 2 \])$ 且 $K_(+ -) = K_(\[ 0 \]) - K_(\[ 2 \])$ 的输入 $x_(i \; plus.minus)$，参见 @eq:K0-decomposition 与 @eq:K2-decomposition，我们可以把此互信息改写为

$ cal(I) [p #h(-0.17em) (z_(1 \; +) \, z_(1 \; -))] = 1 / 2 log #h(-0.17em) [frac((1 + K_(\[ 2 \]) / K_(\[ 0 \]))^2, 4 K_(\[ 2 \]) / K_(\[ 0 \]))] thin \, $

完全由无量纲比 $K_(\[ 2 \]) \/ K_(\[ 0 \])$ 参数化；对邻近输入 $x_(i \; plus.minus) = x_(i \; 0) plus.minus delta x_i \/ 2$，它刻画它们经网络传到第 $ell$ 层后的相对夹角。

这里有两个有趣极限。首先，当 $K_(\[ 2 \]) \/ K_(\[ 0 \]) arrow.r 0$ 时互信息变大。因为随着预激活之间相对夹角消失，它们彼此接近：知道一个输入的预激活就告知另一输入预激活的值。在分类问题中，若输入来自同一类，这是极好的先验；若来自不同类，则会使学习非常困难。其次，当 $K_(\[ 0 \]) = K_(\[ 2 \])$ 时互信息消失。因为此极限下核的非对角分量 $K_(+ -) = K_(\[ 0 \]) - K_(\[ 2 \])$ 消失：预激活变为统计独立。在分类问题中，若输入来自不同类——只要各类细节不以某种方式相关——这或许是好的先验；若输入来自同一类，则会使学习非常困难。总之，这暗示作为先验，我们不希望 $K_(\[ 2 \]) \/ K_(\[ 0 \])$ 太大或太小，最好通过同时设 $chi_parallel = 1$ 与 $chi_perp = 1$ 来保证，参见 @eq:criticality-conditions。这给出#emph[临界性]的信息论视角。

最后，虽然我们这里聚焦于初始化时网络的先验分布，我们也可在学习后用贝叶斯后验 @eq:posterior-at-infinite-width 或基于梯度学习的完全训练后分布 @eq:kernel-prediction 研究同样这些量。由于高斯分布的熵与其均值无关——均值可通过哑积分变量变换消去——无论哪种训练后无限宽网络的互信息都由同一表达式 @eq:MI-one-neuron-many-samples 给出，只是核替换为贝叶斯后验分布的协方差~@eq:GP-posterior-variance 或广义后验分布的协方差~@eq:generalized-posterior-variance。在后一情形，互信息将同时涉及核与冻结 NTK,其分析会得到与我们在 @subsec:robustness-from-infinite-GD 研究偏差-方差权衡时类似的结果。这将给出泛化的信息论视角。#footnote[类似地，对任一种后验分布研究 @eq:MI-one-neuron-many-samples 的三方信息推广，将为 @subsec:star-polation 的 $*$ 插值结果提供另一视角。]

== 有限宽下的信息：最优深宽比
<sec:information-beyond-infinity>
本节我们将看到有限宽网络具有对不同神经元间非零互信息的先验偏好。凭直觉——并类比于#emph[无监督]学习目标——假定非零互信息是合意的，我们可以用此计算在临界性处优化有限宽 MLP 的深宽比。这一#emph[最优深宽比] $r^star.op$ 定义了区分有效深网络——可由我们的有效理论进路描述——与过深网络——因强相互作用不可描述且因大涨落不可训练——的标度。#footnote[注意本节需要我们在 @sec:sum-rule 中推导宽而有限一层中 $m$ 个神经元有效分布时所用的跑动耦合表达式。因此，继续前重读该节可能有帮助。]

一般地，任何相互作用理论的熵与互信息都极难计算。然而当相互作用是#emph[近高斯]时，我们可以用微扰论。为此，其实有一个精巧的#emph[变分原理]可用来组织计算，先解释它。

与上一节一样，我们聚焦于第 $ell$ 层中 $m$ 个预激活的分布，省略(几乎)所有层指标，并仅关注单一输入 $x$。自时间伊始(@sec:perturbation)我们一直这样做：把概率分布用作用量表示为

$ p \( z_1 \, dots.h \, z_m \| x \) = e^(- S (z_1 \, dots.h \, z_m)) / Z thin \, $<eq:probability-action-appendix>

它必须由#emph[配分函数]
给出:

$ Z = integral [product_(i = 1)^m d z_i] e^(- S (z_1 \, dots.h \, z_m)) thin . $

用这些量，熵~@eq:entropy-shannon-formula-integral 可表示为

$ cal(S) #h(-0.17em) [p #h(-0.17em) (z_1 \, dots.h \, z_m \| x)] = log \( Z \) + 1 / Z integral [product_(i = 1)^m d z_i] e^(- S (z_1 \, dots.h \, z_m)) S \( z_1 \, dots.h \, z_m \) thin . $<eq:entropy-action-representation>

姑且提醒，请不要混淆作为预激活函数的作用量 $S \( z \)$，与作为概率分布泛函的熵 $cal(S) #h(-0.17em) [p \( z \)]$。#footnote[对使配分函数为 $Z = 1$ 的预激活 $z$ 单位选择，作用量恰为惊奇度 @eq:surprisal-def，因而熵是作用量的期望: $cal(S) #h(-0.17em) [p \( z \)] = bb(E) [S \( z \)]$ 。注意在热力学中，常数 $- log Z$ 有时称为#emph[自由能]；此讨论应清楚表明只有它对两个不同分布的相对值才有物理意义。]

为继续，采用#strong[变分拟设]：把作用量分为两部分

$ S \( z_1 \, dots.h \, z_m \) = S_(upright("F")) \( z_1 \, dots.h \, z_m \) + S_(upright("I")) \( z_1 \, dots.h \, z_m \) thin \, $<eq:variational-action>

其想法是第二项 $S_(upright("I"))$ 编码分布中微扰小的那部分。具体地，#strong[变分原理]指示我们选择 @eq:variational-action 中第一项 $S_(upright("F")) \( z \)$，使熵对 $S_(upright("I")) \( z \)$ 没有变分:

$ 0 = frac(delta cal(S) #h(-0.17em) [p \( z \)], delta S_(upright("I")) \( z \)) #scale(x: 240%, y: 240%)[\|]_(S_(upright("I")) \( z \) = 0) thin . $<eq:variational-principle-equation>

我们马上会满足它。此外，$S_(upright("I")) \( z \)$ 不应完全任意，而应构造得恰当反映预激活分布 $p \( z_1 \, dots.h \, z_m \| x \)$ 的统计。第一个此类约束来自要求：用变分作用量计算的两点关联函数由#emph[精确]单输入度量 $G$ 确定:

$ bb(E) [z_(i_1) z_(i_2)] equiv delta_(i_1 i_2) G thin . $<eq:variational-constraint>

第二个约束来自要求：用变分作用量计算的连通四点关联函数由#emph[精确]单输入四点顶角确定:

$ bb(E) [z_(i_1) z_(i_2) z_(i_3) z_(i_4)] \|_("连通") = 1 / n (delta_(i_1 i_2) delta_(i_3 i_4) + delta_(i_1 i_3) delta_(i_2 i_4) + delta_(i_1 i_4) delta_(i_2 i_3)) V thin . $<eq:variational-constraint-2>

约束 @eq:variational-constraint 与 @eq:variational-constraint-2 共同固定变分作用量 $S_(upright("I"))$ 的耦合，使完整作用量 @eq:variational-action 正确指定 $m$ 个神经元预激活分布 @eq:probability-action-appendix。#footnote[原则上还有来自高阶关联函数统计的附加约束，但它们对我们所处理的领头与次领头阶均次领头。]

为理解我们为何这样做，注意我们的变分原理最终不过是近高斯分布的#strong[最大熵原理]的实现。#footnote[对喜欢我们历史闲话的读者：最大熵原理由 Jaynes 发现，它在#emph[信息论]与#emph[统计力学]之间建立联系 \[80, 81\]。举例说，考虑统计力学的一个中心问题：求具有宏观平均能量 $overline(E) equiv bb(E) [E_i] = sum_i p_i E_i$ 的系统的基本#emph[微观态] $i$ 的概率分布 $p_i$。在能量可观测量约束 $sum_i p_i E_i = overline(E)$ 和分布归一化条件 $sum_i p_i = 1$ 下优化熵 @eq:entropy-shannon-formula-sum，应用最大熵原理便正确选出统计力学的#emph[Boltzmann 分布]（有时称#emph[Gibbs 分布]）

$ p_i prop e^(- beta E_i) thin \, $<eq:boltzmann-distribution>

这里 $beta$ 是依赖能量 $overline(E)$ 的 Lagrange 乘子，具有逆温度的物理解释 $beta = 1 \/ \( k_(upright("B")) T \)$，其中 $k_(upright("B"))$ 是前述 Boltzmann 常数，$T$ 是人人熟悉的温度。此例也展示统计力学如何把基本微观态 $i$ 的细节与 $overline(E)$、$T$ 等宏观热力学变量联系起来。] <foot:gibbs> 特别地，首先注意高斯分布本身可作为在固定一、二阶矩约束下最大化熵 @eq:entropy-shannon-formula-integral 的分布推出。#footnote[留意记录者：无固定信息时的最大熵分布是均匀分布，参见 @eq:entropy-maximal；固定一阶矩的最大熵分布是 Boltzmann 分布，参见 @eq:boltzmann-distribution；固定一、二阶矩的最大熵分布是高斯分布，参见几乎无处不在。] 稍后我们会看到，在 @eq:variational-principle-equation 中，我们正关于作用量偏离高斯的形变 $S_(upright("I"))$ 最大化分布的熵，约束是逐阶固定微扰论中更高阶累积量。一般地，当我们固定了可观测量信息而想找底层分布时，最大熵原理是合适程序。此处我们其实已知产生 $G$ 与 $V$ 的分布 @eq:probability-action-appendix，但仍可用此原理作为计算熵的便利工具。#footnote[特别地，此程序将组织我们对熵的微扰计算，确保我们只需计算形如 @eq:multi-neuron-expectation-reprint 的高斯期望。]

现在为满足变分原理 @eq:variational-principle-equation，选择

$ S_(upright("F")) \( z_1 \, dots.h \, z_m \) = frac(1, 2 G) sum_(i = 1)^m z_i^2 thin . $<eq:variational-free-choice>

重要的是，$G$ 不只是作用量 $S \( z \)$ 中二次系数的逆，而是我们实际会测到的#emph[精确]两点关联函数 @eq:variational-constraint，计入了相互作用所致完整级数修正，参见 @eq:self-energy-decomposition。#footnote[这将让我们用这些可测量表达熵，且完全无需实际计算此级数中任何修正。] 为看清此选择为何满足变分原理，先把对完整分布 @eq:probability-action-appendix 的期望改写为对具有相同方差 @eq:variational-constraint 的零均值高斯分布的更简单#emph[高斯]期望:

$ ⟨#h(-0.17em) ⟨z_(i_1) z_(i_2)⟩ #h(-0.17em)⟩_G = delta_(i_1 i_2) G thin . $

这里请回忆我们对方差为 $delta_(i_1 i_2) G$ 的多神经元函数高斯期望的记号 $⟨#h(-0.17em) ⟨dot.op⟩ #h(-0.17em)⟩_G$,

$ ⟨#h(-0.17em) ⟨f \( z_1 \, dots.h \, z_m \)⟩ #h(-0.17em)⟩_G equiv 1 / Z_G integral [product_(i = 1)^m d z_i] e^(- frac(1, 2 G) sum_(i = 1)^m z_i^2) f \( z_1 \, dots.h \, z_m \) thin \, $<eq:multi-neuron-expectation-reprint>

并注意此类高斯分布将需要不同的配分函数

$ Z_G equiv integral [product_(i = 1)^m d z_i] e^(- frac(1, 2 G) sum_(i = 1)^m z_i^2) = (2 pi G)^(m / 2) thin \; $

重要的是 $Z eq.not Z_G$。接下来，把熵~@eq:entropy-action-representation 用这些更简单期望改写为

$ cal(S) #h(-0.17em) [p #h(-0.17em) (z_1 \, dots.h \, z_m \| x)] = & log Z + bb(E) [frac(1, 2 G) sum_(i = 1)^m z_i^2] + 1 / Z integral [product_(i = 1)^m d z_i] e^(- frac(1, 2 G) sum_(i = 1)^m z_i^2) e^(- S_(upright("I"))) S_(upright("I")) thin\
= & m / 2 log \( 2 pi G \) + log #h(-0.17em) (Z / Z_G) + m / 2 + (Z / Z_G)^(- 1) ⟨#h(-0.17em) #h(-0.17em) ⟨e^(- S_(upright("I"))) S_(upright("I"))⟩ #h(-0.17em) #h(-0.17em)⟩_G thin \, $<eq:entropy-action-variational-representation>

其中第一等号只是代入 @eq:variational-action，第二等号用~@eq:multi-neuron-expectation-reprint 把所有完整期望改写为更简单高斯期望。然后对 $S_(upright("I"))$ 作泰勒展开，可计算配分函数之比:

$  & Z / Z_G = 1 / Z_G integral [product_(i = 1)^m d z_i] e^(- frac(1, 2 G) sum_(i = 1)^m z_i^2) (e^(- S_(upright("I")))) = ⟨#h(-0.17em) #h(-0.17em) ⟨e^(- S_(upright("I")))⟩ #h(-0.17em) #h(-0.17em)⟩_G thin\
= & 1 - ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G + 1 / 2 ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G - 1 / 6 ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^3⟩ #h(-0.17em) #h(-0.17em)⟩_G + O #h(-0.17em) (S_(upright("I"))^4) thin \, $<eq:variational-evaluation>

类似地，所需高斯期望为

$ ⟨#h(-0.17em) #h(-0.17em) ⟨e^(- S_(upright("I"))) S_(upright("I"))⟩ #h(-0.17em) #h(-0.17em)⟩_G = ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G - ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G + 1 / 2 ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^3⟩ #h(-0.17em) #h(-0.17em)⟩_G + O #h(-0.17em) (S_(upright("I"))^4) thin . $

把这些代回熵的变分表达式~@eq:entropy-action-variational-representation 并整理各项(你可能发现 $log \( 1 + x \) = x - x^2 / 2 + x^3 / 3 + dots.h$ 与 $1 \/ \( 1 + x \) = 1 - x + x^2 - x^3 + dots.h$ 有用)，得

$ cal(S) #h(-0.17em) [p #h(-0.17em) (z_1 \, dots.h \, z_m \| x)] = & m / 2 log \( 2 pi e G \) - 1 / 2 [⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G - ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G^2] thin\
 & + 1 / 3 [⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^3⟩ #h(-0.17em) #h(-0.17em)⟩_G - 3 ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G + 2 ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G^3] + O #h(-0.17em) (S_(upright("I"))^4) thin . $<eq:entropy-action-variational-representation-practical>

首先注意第一项恰是协方差为 $delta_(i_1 i_2) G$ 的多变量高斯分布的熵，参见 @eq:entropy-preactivation-infinite-width-multi。其次也是最重要的，注意原本正比于 $⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G$ 的线性项恰好抵消。换言之，我们对作用量分解的拟设 @eq:variational-action 配合选择 @eq:variational-free-choice，自动满足变分原理 @eq:variational-principle-equation。

最后顺带说明，来自二次项的领头修正确定是负的。#footnote[要看出这点，注意二次项方括号中表达式是作用量变分部分的方差，因而是正的: $⟨#h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em)⟩_G - ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G^2 = chevron.l #h(-0.17em) chevron.l (S_(upright("I")) - ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G)^2 chevron.r #h(-0.17em) chevron.r_G gt.eq 0$。] 这种负性实际上是数学自洽所必需：因为高斯分布最大化已知固定一、二阶矩的任意随机变量集合的熵，任何偏离高斯同时尊重此类矩约束的分布形变必然具有更少熵。当前情形下，我们的变分拟设 @eq:variational-action 给出零均值高斯分布的近高斯形变。#footnote[注意 @eq:entropy-action-variational-representation-practical 第二组方括号中的项是计算次领头阶修正所需。]

闲话说完，现在满足约束 @eq:variational-constraint 与 @eq:variational-constraint-2，然后用变分表达式 @eq:entropy-action-variational-representation-practical 计算有限宽网络中预激活的熵与互信息。

==== 领头阶修正：非零互信息
<leading-order-correction-nonzero-mutual-information>
在领头阶，我们已算好如何把变分作用量 $S_(upright("I"))$ 的耦合与单输入度量 $G$ 及单输入四点关联函数 $V$ 联系起来。回顾我们在 @sec:sum-rule 讨论积掉神经元时跑动耦合：作用量的领头修正为

$ S_(upright("I")) #h(-0.17em) (z_1 \, dots.h \, z_m) = 1 / 2 (g_m - 1 / G) sum_(i = 1)^m z_i^2 - v_m / 8 sum_(i \, j = 1)^m z_i^2 z_j^2 + O #h(-0.17em) (1 / n^2) thin \, $<eq:variational-action-first-order>

其中跑动二次耦合由 ~@eq:quadratic-reprint-m-emphasis 给出,

$ g_m = 1 / G + (frac(m + 2, 2)) frac(V, n G^3) + O #h(-0.17em) (1 / n^2) thin \, $<eq:quadratic-reprint-m-emphasis-reprint>

跑动四次耦合由~@eq:quartic-single-input-coupling-for-vertex 给出,

$ v_m = frac(V, n G^4) + O #h(-0.17em) (1 / n^2) thin . $<eq:quartic-single-input-coupling-for-vertex-reprint>

为得到 @eq:variational-action-first-order，请看 $m$ 个预激活分布表达式 @eq:m-neuron-action，再重排 @eq:variational-action 配合 @eq:variational-free-choice 解出 $S_(upright("I"))$。若不记得如何得 @eq:quadratic-reprint-m-emphasis-reprint 与 @eq:quartic-single-input-coupling-for-vertex-reprint，可翻回重读 @sec:sum-rule 最后一个小小节，或翻到下一小节，那里将在 $1 \/ n$ 展开更高阶重新推导这些表达式，参见 @eq:quadratic-reprint-m-emphasis-refined 与~@eq:quartic-single-input-coupling-for-vertex-refined。

既然这个作用量领头阶变分修正 $S_(upright("I"))$~@eq:variational-action-first-order 现已满足约束 @eq:variational-constraint 与 @eq:variational-constraint-2，我们现在可计算熵~@eq:entropy-action-variational-representation-practical 的领头修正:

$  & ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G - ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G^2 thin\
= & 1 / 4 (g_m - 1 / G)^2 sum_(i_1 \, i_2 = 1)^m [⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_1)^2 z_(i_2)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G - ⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_1)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G ⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_2)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G]\
 & - 1 / 8 (g_m - 1 / G) v_m sum_(i_1 \, i_2 \, i_3 = 1)^m [⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_1)^2 z_(i_2)^2 z_(i_3)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G - ⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_1)^2 z_(i_2)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G ⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_3)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G] thin\
 & + 1 / 64 v_m^2 sum_(i_1 \, i_2 \, i_3 \, i_4 = 1)^m [⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_1)^2 z_(i_2)^2 z_(i_3)^2 z_(i_4)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G - ⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_1)^2 z_(i_2)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G ⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_3)^2 z_(i_4)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G] + O #h(-0.17em) (1 / n^3) thin\
= & m / 2 (g_m - 1 / G)^2 G^2 #h(-0.17em) - frac(m \( m + 2 \), 2) (g_m - 1 / G) v_m G^3 #h(-0.17em) + frac(m \( m + 2 \) \( m + 3 \), 8) v_m^2 G^4 #h(-0.17em) + O #h(-0.17em) (1 / n^3) thin . $<eq:first-and-last-unrolling>

这里从第二行到末行，以下高斯期望公式可能有用:

$ sum_(i_1 \, dots.h \, i_k = 1)^m ⟨#h(-0.17em) #h(-0.17em) ⟨z_(i_1)^2 dots.h.c z_(i_k)^2⟩ #h(-0.17em) #h(-0.17em)⟩_G = m \( m + 2 \) dots.h.c \[ m + 2 \( k - 1 \) \] thin G^k thin \, $<eq:combinatorial-2m-resurrection>

它类似于~@eq:combinatorial-2m，下一小小节将反复使用，直到 $k = 6$。为完成计算，把二次耦合 @eq:quadratic-reprint-m-emphasis-reprint 与四次耦合 @eq:quartic-single-input-coupling-for-vertex-reprint 代入~@eq:first-and-last-unrolling，得

$ ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G - ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G^2 = frac(m \( m + 2 \), 8) (frac(V, n G^2))^2 + O #h(-0.17em) (1 / n^3) thin \, $

为变分作用量的方差。因此，熵~@eq:entropy-action-variational-representation-practical 为

$ cal(S) #h(-0.17em) [p #h(-0.17em) (z_1 \, dots.h \, z_m \| x)] = m / 2 log \( 2 pi e G \) - (m^2 + 2 m) / 16 (frac(V, n G^2))^2 + O #h(-0.17em) (1 / n^3) thin \, $<eq:entropy-second-order>

在有限宽下呈现非平凡修正。

让我们通过若干评论反思此公式。第一，注意修正确实为负，正如之前指出：高斯分布最大化固定协方差随机变量集合的熵，而我们的第一变分约束 @eq:variational-constraint 固定预激活的两点关联函数，故近高斯分布 @eq:probability-action-appendix 的熵必须小于同方差高斯分布的熵。第二，注意与之前所有结果不同，这里的领头修正是层宽倒数的#emph[二阶]，即 $tilde.op V^2 \/ n^2$ 而#emph[不是] $tilde.op V \/ n$。确实，由于一般近高斯作用量中的四次耦合 $v_m$ 可取任一号——对应肥尾或瘦尾分布——熵的领头修正必须正比于四次耦合的#emph[平方]之负 $v_m^2 prop V^2 \/ n^2$，以保证熵减小。#footnote[同一论证排除了来自六次耦合的形如 $O #h(-0.17em) (u_m) = O #h(-0.17em) (U \/ n^2)$ 的贡献，参见 @eq:variational-action-second-order，类似排除其他高阶耦合的线性贡献。] 最后，我们看到这一修正打破了我们在无限宽极限 @eq:entropy-preactivation-infinite-width-multi 中发现的神经元完全可加性。特别地，尽管熵的减少以 $1 \/ n^2$ 阶标度是微扰小的，它还#emph[二次]依赖 $m$。对神经元数的这种非线性表明有限宽下存在非平凡相互作用。

据此，我们可以通过计算两个不重叠神经元集合 $cal(M)_1 = {1 \, dots.h \, m_1}$ 与 $cal(M)_2 = {m_1 + 1 \, dots.h \, m_1 + m_2}$ 之间的互信息来刻画这种统计依赖:

$ cal(I) [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 \| x)] equiv & cal(S) #h(-0.17em) [p #h(-0.17em) (cal(M)_1 \| x)] + cal(S) #h(-0.17em) [p #h(-0.17em) (cal(M)_2 \| x)] - cal(S) #h(-0.17em) [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 \| x)] thin\
= & frac(m_1 m_2, 8) [frac(V^(\( ell \)), n_(ell - 1) (G^(\( ell \)))^2)]^2 + O #h(-0.17em) (1 / n^3) thin \, $<eq:MIT-second-order>

其中我们以三种不同方式用了熵公式 @eq:entropy-second-order，并恢复层指标以便更好解释该公式。这一非零互信息意味着——#emph[只有]在有限宽下——对给定层 $ell$，观测一组神经元 $cal(M)_1$ 的活动将传达关于另一组神经元 $cal(M)_2$ 活动的信息。这可看作我们在 @subsec:Hebbian 对条件方差 @eq:conditional-variance 所见的#emph[Hebb 学习]原理的信息论重述与推广：那里更简单地看到，一个神经元 $z_2^(\( ell \))$ 在给定第二个神经元 $z_1^(\( ell \)) = caron(z)_1^(\( ell \))$ 非典型观测时的方差自身也会非典型；这里我们可直接刻画一组神经元能了解另一不重叠组多少。#footnote[更一般地，计算多输入互信息以理解其数据依赖会很有趣。那时期望它由多输入四点顶角中介，并依赖数据集中四个样本不同分组的细节 $cal(D)$。]

最后，回忆我们对归一化顶角的#emph[标度律] @eq:k-star-equals-zero-normalized-four-point-scaling-law，我们看到互信息 @eq:MIT-second-order 随隐藏层深度 $ell$ 的#emph[平方]标度:

$ cal(I) [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 \| x)] prop ell^2 \/ n^2 thin . $<eq:MIT-second-order-depth>

就#emph[RG 流]而言，这意味着互信息是#emph[相关的]，暗示增长的互信息有助于粗粒化表征：随着细粒度特征被边缘化，更深隐藏层将具有增长的一组神经元群之间关联。换言之，通过增大熵中非线性次可加项的大小，这减少了这些更深层中独立可用的自由度数。#footnote[尝试用 \[82\] 的#emph[最优脑损伤]或 \[83\] 的#emph[彩票假说]解释它将会很有趣。]

==== 次领头阶修正：最优深宽比与三方信息
<nlo-correction-optimal-aspect-ratio-and-tripartite-information>
我们对有限宽互信息的领头阶结果 @eq:MIT-second-order-depth 天真地随深度无界增长，暗示越深总是越好。当然，若深度太大，这一天真答案会失效，因为微扰级数中的高阶项开始变得重要。要理解更大深度处的互信息，我们需要计算#emph[次领头阶]（NLO）修正。

把计算推进到下一层，我们需要确保两个变分约束 @eq:variational-constraint 与 @eq:variational-constraint-2 满足到次领头阶 $O #h(-0.17em) (1 \/ n^2)$。原则上这意味着我们还需在变分作用量 $S_(upright("I"))$ 中计入 $O #h(-0.17em) (1 \/ n^2)$ #emph[六次]项:

$ S_(upright("I")) #h(-0.17em) (z_1 \, dots.h \, z_m) = 1 / 2 (g_m - 1 / G) sum_(i = 1)^m z_i^2 - 1 / 8 v_m sum_(i \, j = 1)^m z_i^2 z_j^2 + 1 / 24 u_m sum_(i \, j \, k = 1)^m z_i^2 z_j^2 z_k^2 + O #h(-0.17em) (1 / n^3) thin . $<eq:variational-action-second-order>

此类六次项最初在 @eq:general-L-action-sixth 引入；这里我们将其特化到第 $ell$ 层的 $m$ 个预激活，$u_m$ 为跑动六次耦合。

现在解释如何显式满足变分约束。首先，正如之前对 @eq:entropy-action-variational-representation-practical 中的熵所做，注意对一般可观测量可把其完整期望用更简单高斯期望表达为

$ bb(E) [cal(O)] equiv & 1 / Z integral [product_(i = 1)^m d z_i] e^(- S) cal(O) = (Z / Z_G)^(- 1) ⟨#h(-0.17em) #h(-0.17em) ⟨e^(- S_(upright("I"))) cal(O)⟩ #h(-0.17em) #h(-0.17em)⟩_G thin\
= & ⟨#h(-0.17em) ⟨cal(O)⟩ #h(-0.17em)⟩_G - #scale(x: 180%, y: 180%)[\[] ⟨#h(-0.17em) ⟨cal(O) S_(upright("I"))⟩ #h(-0.17em)⟩_G - ⟨#h(-0.17em) ⟨cal(O)⟩ #h(-0.17em)⟩_G ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G #scale(x: 180%, y: 180%)[\]] thin\
 & + 1 / 2 [⟨#h(-0.17em) #h(-0.17em) ⟨cal(O) S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G - 2 ⟨#h(-0.17em) ⟨cal(O) S_(upright("I"))⟩ #h(-0.17em)⟩_G ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G - ⟨#h(-0.17em) ⟨cal(O)⟩ #h(-0.17em)⟩_G ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G + 2 ⟨#h(-0.17em) ⟨cal(O)⟩ #h(-0.17em)⟩_G ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G^2] + O #h(-0.17em) (1 / n^3) thin \, $<eq:observable-with-variation>

其中最后等号把 $⟨#h(-0.17em) #h(-0.17em) ⟨e^(- S_(upright("I"))) cal(O)⟩ #h(-0.17em) #h(-0.17em)⟩_G$ 在 $S_(upright("I"))$ 中展开，并用了我们已在 @eq:variational-evaluation 求出的配分函数之比公式。物理上，第一个方括号表明：在相互作用理论中，可观测量的领头变分修正由可观测量与作用量变分部分的关联给出。

为满足度量第一约束 @eq:variational-constraint，可用此一般表达式 @eq:observable-with-variation，取可观测量

$ cal(O) equiv 1 / m sum_(i = 1)^m z_i^2 thin \, $

对此可用约束 @eq:variational-constraint 轻易看出 $bb(E) [cal(O)] = G$。用变分六次作用量 @eq:variational-action-second-order 计算同一期望，得

$ G = & 1 / m sum_(i = 1)^m bb(E) [z_i^2] thin\
= & G - (g_m - 1 / G) G^2 + frac(\( m + 2 \), 2) v_m G^3 + (g_m - 1 / G)^2 #h(-0.17em) G^3 - frac(\( m + 2 \) \( m + 4 \), 4) u_m G^4 thin\
 & - frac(3 \( m + 2 \), 2) (g_m - 1 / G) v_m G^4 + frac(\( m + 2 \) \( m + 3 \), 2) v_m^2 G^5 + O #h(-0.17em) (1 / n^3) thin . $<eq:metric-shifts-nlo-variational>

计算中你或许又会发现公式 @eq:combinatorial-2m-resurrection 有用。此表达式 @eq:metric-shifts-nlo-variational 展示相互作用理论如何修正两点关联函数。逐阶重排各项解出 $g_m$，得到~@eq:quadratic-reprint-m-emphasis-reprint 的 NLO 版本，它用度量和其他高阶耦合确定变分二次耦合:

$ g_m = 1 / G + frac(\( m + 2 \), 2) v_m G - frac(\( m + 2 \) \( m + 4 \), 4) u_m G^2 + frac(\( m + 2 \), 2) v_m^2 G^3 + O #h(-0.17em) (1 / n^3) thin . $<eq:quadratic-reprint-m-emphasis-refined>

接下来为满足四点顶角第二约束 @eq:variational-constraint-2，可用一般表达式 @eq:observable-with-variation，取可观测量

$ cal(O) equiv frac(1, m \( m + 2 \)) sum_(i \, j = 1)^m z_i^2 z_j^2 thin \, $

对此可用两约束 @eq:variational-constraint 与 @eq:variational-constraint-2 表明 $bb(E) [cal(O)] = G^2 + V \/ n$。现在按变分六次作用量 @eq:variational-action-second-order 计算 $cal(O)$，得

$ G^2 + V / n = & frac(1, m \( m + 2 \)) sum_(i \, j = 1)^m bb(E) [z_i^2 z_j^2] thin\
= & G^2 - 2 (g_m - 1 / G) G^3 + 3 (g_m - 1 / G)^2 #h(-0.17em) G^4 + \( m + 3 \) v_m G^4 - frac(\( m + 4 \)^2, 2) u_m G^5 thin\
 & - 4 \( m + 3 \) (g_m - 1 / G) v_m G^5 + frac(\( 5 m^2 + 34 m + 60 \), 4) v_m^2 G^6 + O #h(-0.17em) (1 / n^3) thin\
= & G^2 + v_m G^4 - \( m + 4 \) u_m G^5 + frac(\( m + 8 \), 2) v_m^2 G^6 + O #h(-0.17em) (1 / n^3) thin \, $

其中到第二行再次大量使用公式 @eq:combinatorial-2m-resurrection，到末行代入二次耦合的 @eq:quadratic-reprint-m-emphasis-refined。逐阶重排各项解出 $v_m$，得到~@eq:quartic-single-input-coupling-for-vertex-reprint 的 NLO 版本，它用两个约束和六次耦合确定变分四次耦合:

$ v_m = frac(V, n G^4) - frac(\( m + 8 \), 2) (frac(V, n G^3))^2 + \( m + 4 \) u_m G + O #h(-0.17em) (1 / n^3) thin . $<eq:quartic-single-input-coupling-for-vertex-refined>

最终我们有了计算熵 @eq:entropy-action-variational-representation-practical 的 NLO 修正所需全部部件。#footnote[原则上此阶还需继续求 $u_m$ 用附加六点顶角约束表达的表达式，但马上会看到 $u_m$ 并不出现在我们任何互信息表达式中。这是我们能分析这些次领头阶修正而无需额外计算 MLP 递归的原因。] 首先，反复使用公式~@eq:combinatorial-2m-resurrection 重新计算变分作用量方差的 NLO:

$  & ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G - ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G^2 thin\
= & m / 2 (g_m - 1 / G)^2 G^2 #h(-0.17em) - frac(m \( m + 2 \), 2) (g_m - 1 / G) v_m G^3 #h(-0.17em) + frac(m \( m + 2 \) \( m + 3 \), 8) v_m^2 G^4 thin\
 & + frac(m \( m + 2 \) \( m + 4 \), 4) (g_m - 1 / G) u_m G^4 - frac(m \( m + 2 \) \( m + 4 \)^2, 8) v_m u_m G^5 + O #h(-0.17em) (1 / n^4) thin\
= & frac(m \( m + 2 \), 8) [(v_m G^2)^2 - 2 \( m + 4 \) (v_m G^2) (u_m G^3)] + O #h(-0.17em) (1 / n^4) thin\
= & frac(m \( m + 2 \), 8) [(frac(V, n G^2))^2 - \( m + 8 \) (frac(V, n G^2))^3] + O #h(-0.17em) (1 / n^4) thin . $<eq:not-too-bad-1>

这里到倒数第二行用了二次耦合 NLO 表达式~@eq:quadratic-reprint-m-emphasis-refined，到末行用了四次耦合 NLO 表达式~@eq:quartic-single-input-coupling-for-vertex-refined。其次，类似计算熵表达式 @eq:entropy-action-variational-representation-practical 中的次领头项:

$  & ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^3⟩ #h(-0.17em) #h(-0.17em)⟩_G - 3 ⟨#h(-0.17em) #h(-0.17em) ⟨S_(upright("I"))^2⟩ #h(-0.17em) #h(-0.17em)⟩_G ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G + 2 ⟨#h(-0.17em) ⟨S_(upright("I"))⟩ #h(-0.17em)⟩_G^3 thin\
= & m (g_m - 1 / G)^3 G^3 - frac(9 m \( m + 2 \), 4) (g_m - 1 / G)^2 v_m G^4 thin\
 & + frac(3 m \( m + 2 \) \( m + 3 \), 2) (g_m - 1 / G) v_m^2 G^5 - frac(m \( m + 2 \) \( 5 m^2 + 34 m + 60 \), 16) v_m^3 G^6 + O #h(-0.17em) (1 / n^4) thin\
= & - frac(m \( m + 2 \) \( m + 8 \), 8) (v_m G^2)^3 + O #h(-0.17em) (1 / n^4) thin\
= & - frac(m \( m + 2 \) \( m + 8 \), 8) (frac(V, n G^2))^3 + O #h(-0.17em) (1 / n^4) thin . $<eq:not-too-bad-2>

把 @eq:not-too-bad-1 与 @eq:not-too-bad-2 代回熵的变分表达式 @eq:entropy-action-variational-representation-practical，最终得到

$  & cal(S) #h(-0.17em) [p #h(-0.17em) (z_1 \, dots.h \, z_m \| x)]\
= & m / 2 log \( 2 pi e G \) - (m^2 + 2 m) / 16 (frac(V, n G^2))^2 + (m^3 + 10 m^2 + 16 m) / 48 (frac(V, n G^2))^3 + O #h(-0.17em) (1 / n^4) thin . $<eq:entropy-third-order>

这一结果继而让我们计算两组神经元 $cal(M)_1 = {1 \, dots.h \, m_1}$ 与 $cal(M)_2 = {m_1 + 1 \, dots.h \, m_1 + m_2}$ 之间互信息的 NLO 修正:

$  & cal(I) [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 \| x)] thin\
equiv & cal(S) #h(-0.17em) [p #h(-0.17em) (cal(M)_1 \| x)] + cal(S) #h(-0.17em) [p #h(-0.17em) (cal(M)_2 \| x)] - cal(S) #h(-0.17em) [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 \| x)] thin\
= & frac(m_1 m_2, 8) [frac(V^(\( ell \)), n_(ell - 1) (G^(\( ell \)))^2)]^2 - frac(m_1 m_2 \( 20 + 3 m_1 + 3 m_2 \), 48) [frac(V^(\( ell \)), n_(ell - 1) (G^(\( ell \)))^2)]^3 + O #h(-0.17em) (1 / n^4) thin \, $<eq:MIT-third-order>

其中我们再次恢复了度量、四点顶角与层宽的层指标。注意正如所料，六次耦合 $u_m$ 最终消去了。#footnote[这是近高斯分布最大熵原理的又一体现。特别地，对一个满足固定两点关联函数与连通四点关联函数约束、而其余连通六点关联函数不受约束的零均值分布，其熵到 $1 \/ n^3$ 阶由表达式 @eq:entropy-third-order 给出。因此，若再加第三个固定连通六点关联函数的约束且 $U = O #h(-0.17em) (1 \/ n^2)$，则任何形如 $O #h(-0.17em) (v_m u_m) = O #h(-0.17em) (U V \/ n^3)$ 的项不能出现在 @eq:entropy-third-order，因为它们可能依赖 $U V$ 的符号而#emph[增加]熵。]

令人兴奋的是，这两项符号相反。为解释我们的兴奋，代入在末层 $ell = L$ 求值的归一化四点顶角标度解 @eq:k-star-equals-zero-normalized-four-point-scaling-law：

$ frac(V^(\( L \)), n_(L - 1) (G^(\( L \)))^2) equiv nu r thin . $<eq:scaling-solution-reprinted-for-MIT>

这里 $r equiv L \/ n$ 是网络总深宽比，$nu$ 是依赖激活函数的常数：对 $K^star.op = 0$ 普适类有~@eq:k-star-equals-zero-normalized-four-point-tanh-univ

$ nu = 2 / 3 thin \, $<eq:tanh-nu>

独立于激活函数本身细节；对尺度不变激活函数有~@eq:k-star-equals-zero-normalized-four-point-relu-univ

$ nu = (frac(3 A_4, A_2^2) - 1) thin \, $<eq:scale-invariant-nu>

其中 $A_2 equiv \( a_(+)^2 + a_(-)^2 \) \/ 2$ 与 $A_4 equiv \( a_(+)^4 + a_(-)^4 \) \/ 2$。#footnote[这给出 $mono("linear")$ 激活的 $nu = 2$，以及 $mono("ReLU")$ 的 $nu = 5$。]
把此标度解~@eq:scaling-solution-reprinted-for-MIT 代入互信息的 NLO 表达式 @eq:MIT-third-order，得

$ cal(I) [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 \| x)] = & frac(m_1 m_2, 8) nu^2 r^2 - frac(m_1 m_2 \( 20 + 3 m_1 + 3 m_2 \), 48) nu^3 r^3 + O #h(-0.17em) (r^4) thin . $<eq:MIT-third-order-tangible>

现在解释我们的兴奋。在一个极端，无限宽极限 $r arrow.r 0$ 下该互信息消失，如我们从 @eq:MIT-zeroth-order 已知。因此对小深宽比 $r lt.double 1$，第一领头项主导，互信息随深度增长。深度继续增大，第二项开始主导，#emph[减小]互信息。但我们由熵#emph[次可加性] @eq:positivity-of-mutual-information 知道互信息总有下界零，所以对足够大深宽比 $r$，这种减小将被附加高阶修正平衡。总之，我们期望在某个非零但不太大的 $r$，互信息达到局部最大。确实，最大化 @eq:MIT-third-order-tangible，我们得到网络的#strong[最优深宽比]:

$ r^star.op = (frac(4, 20 + 3 m_1 + 3 m_2)) 1 / nu thin \, $<eq:Banks-Zaks>

其中 $nu$ 包含激活函数的全部细节。#footnote[不必担心在求 @eq:Banks-Zaks 时忽略的高阶贡献 $O #h(-0.17em) (r^4)$：对特定激活函数选择即特定 $nu$ 选择，只要乘积 $nu r^star.op$ 对特定 $nu$ 和特定神经元分组 $\( m_1 \, m_2 \)$ 微扰小，最优值估计 @eq:Banks-Zaks 便#emph[后验]成立。顺带一提，此论证类比于非 Abel 规范理论中重整化群两圈#emph[Banks-Zaks 不动点]的论证 \[84\]。]

虽然并非显然，最大化诸如 @eq:scaling-solution-reprinted-for-MIT 的互信息与著名#strong[无监督学习]目标密切相关。#footnote[特别地，#emph[InfoMax 原理] \[85\] 建议最大化输入 $x$ 与表征 $z \( x \)$ 之间的互信息。相关概念包括对同一输入 $x$ 最大化不同表征 $z_1 \( x \)$ 与 $z_2 \( x \)$ 之间的互信息 \[86\]。可证明后者为 InfoMax 目标提供下界，从而激励我们此处的分析。] <footnote:info-max> 与目标是预测任意输入样本 $x$ 的真实输出 $y equiv f \( x \)$ 的#emph[监督]学习不同，在#emph[无监督]学习中目标是通过观察数据中的模式为一组输入样本学习表征。对人类生成的数据集，这有消除繁琐标注任务的优点。考虑到表征学习的好处(@ch:features)，用无监督算法(预)训练的模型常可在后续监督任务上高效微调，也应毫不奇怪。

在当前语境中，我们并未实际学习，而是先验地理解架构与激活函数的选择如何能导致更深层神经元间更大的互信息。#footnote[类似地，我们可把临界性分析看作一种无监督学习或预训练准则，借此先验地理解初始化超参数选择如何导致一个训练后泛化最稳健的系综，参见 @sec:generalization-at-infinity。] 特别地，比较 @eq:tanh-nu 与 @eq:scale-invariant-nu 中不同激活函数选择的 $nu$ 值，我们看到原则上由 $mono("tanh")$ 激活函数构建的网络应比由 $mono("ReLU")$ 激活函数构建的网络更深，才能在一层中具有相同互信息。

带着这一目标，我们应继续在所有可能划分 $\( m_1 \, m_2 \)$ 上最大化 @eq:MIT-third-order-tangible。这挑出跨越整层且大小相等的非常自然划分：$m_1 = m_2 = n_L \/ 2$。进一步最大化，得最优深宽比

$ r^star.op = (frac(4, 20 + 3 n_L)) 1 / nu thin \, $<eq:optimal-aspect-ratio-natural-choice>

以及最大互信息的相关值

$ cal(I) [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 \| x)] = 1 / 6 (frac(n_L, 20 + 3 n_L))^2 thin \, $<eq:optimal-MI-value>

特别地，这对应我们在脚注~@footnote:info-max 讨论的#emph[InfoMax]目标的下界。#footnote[虽然 @eq:optimal-MI-value 的值看似小，记住我们的分析完全基于学习发生之前的先验分布。]

关于 @eq:optimal-aspect-ratio-natural-choice 的最后评论：我们可把这个最优深宽比视为定义区分有效理论有效的有效深层区与强耦合且网络不再可训练的过深区的标度。下个附录讨论残差网络时我们将进一步推进此解释。

作为最后计算，考察大小分别为 $\( m_1 \, m_2 \, m_3 \)$ 个神经元、互不重叠子系统 $cal(M)_1$、$cal(M)_2$、$cal(M)_3$ 的#emph[三方信息]~@eq:TI-definition。对不同大小组合代入 @eq:entropy-third-order，得

$ cal(I)_3 [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 \, cal(M)_3 \| x)] = frac(m_1 m_2 m_3, 8) [frac(V^(\( ell \)), n_(ell - 1) (G^(\( ell \)))^2)]^3 + O #h(-0.17em) (1 / n^4) thin \, $<eq:TIM-third-order>

按 @eq:k-star-equals-zero-normalized-four-point-scaling-law 它随深度三次标度 $cal(I)_3 [p #h(-0.17em) (cal(M)_1 \, cal(M)_2 \, cal(M)_3 \| x)] prop ell^3 \/ n_(ell - 1)^3$，从而表明非零结果只在 $O #h(-0.17em) (1 \/ n^3)$ 阶首次出现。#footnote[后见之明显然：我们需要熵对大小 $m_i$ 至少有二次依赖才能得到互信息非零结果 @eq:MIT-second-order，同样需要至少三次依赖才能得到三方信息非零答案。] 重要的是，我们看到三方信息完全是#emph[正的]，意味着一层中任意三群神经元在 RG 流下形成#emph[冗余]表征：知道任一群 $cal(M)_1$ 的活动，意味着从观测第三群 $cal(M)_3$ 了解第二群 $cal(M)_2$ 的信息少于事先不知道 $cal(M)_1$ 时本会了解的。进一步理解此性质如何联系更深层表征群流的粗粒化机制将很有趣。#footnote[尝试用 \[82\] 的#emph[最优脑损伤]或 \[83\] 的#emph[彩票假说]解释它也很有趣。]
