#import "lib.typ": *

= 11 训练数据归因

[P] 对于所关注的模型行为，第 6–10 节研究产生该行为的内部特征、组件及其交互与演化。训练数据归因（TDA）把焦点从模型内部转向训练数据，寻找强烈塑造模型行为的训练样本。TDA 的应用包括但不限于：识别有影响力的训练样本、检测训练–测试泄漏，以及在不重新训练的情况下诊断模型失败[295, 368, 168]。尽管按本综述的标准 TDA 通常不是机制方法，它可以在多方面补充机制可解释性。例如，通过揭示特定训练样本如何塑造恶意行为，TDA 可以促成有效的训练数据过滤，以防止不良行为、甚至其内部机制在下一代模型训练中形成。受这一应用启发，本节聚焦于事后的训练数据归因方法，把给定目标模型的行为与其训练样本联系起来。本节不包括干预数据管线的技术，如过滤预训练语料、重平衡人口统计代表性和调度记忆。

[P] TDA 分为两种互补进路。*逐字数据归因*通过识别模型输出与训练语料之间精确或近乎精确的字符串匹配来检测显式记忆。这类搜索使用后缀数组和 infini-gram 模型等技术，可扩展到数万亿词元。*基于梯度的数据归因*估计训练样本如何影响模型参数与预测，能够捕捉并不表现为逐字复现的有影响力样本。两类方法提供正交视角：一类回答“模型是否在该训练样本上使用了死记硬背来回答这个问题？”；另一类回答“该训练样本在多大程度上影响了该模型的这一特定行为？”

== 11.1 逐字数据归因：OLMoTrace 与最大匹配跨度

[P] ROOTS Search Tool[380]和 GAIA Search[381]等早期语料搜索工具确立了为透明性与数据探索而查询预训练语料的实践。OLMoTrace[295]结合后缀数组、infini-gram 模型和最大匹配跨度抽取[294]，把这一实践扩展到数万亿词元，使其与其说是一种影响函数意义上的数据归因方法，不如说是一种用于识别模型可能记住内容的检索工具。

#callout("blue", [后缀数组（SA）])[
  长度为 $T_1$ 的字符串 $x$ 的*后缀数组*是一个整数数组，按字典序表示 $x$ 全部后缀的起始位置。对于长度为 $T_2$ 的查询，它能在 $cal(O)(T_2 log T_1)$ 时间内高效进行子串搜索，而朴素搜索需要 $cal(O)(T_2 T_1)$。

  ==== 示例

  令 $x = mono("banana" + "$")$，其全部后缀为：

  - 0: `banana$`
  - 1: `anana$`
  - 2: `nana$`
  - 3: `ana$`
  - 4: `na$`
  - 5: `a$`
  - 6: `$`

  因此后缀数组为
  $
  "SA"(x) = [6, 5, 3, 1, 0, 4, 2] .
  $
]

#callout("blue", [Infini-Gram 模型])[
  *infini-gram 模型*把 n-gram 模型扩展到任意长度的前缀，通过对训练语料中最长匹配序列回退来实现。形式上，对词元 $w_i$：
  $
  P_oo (w_i divides w_(1:i-1)) = frac("cnt"(w_(i-n+1:i) divides cal(D)), "cnt"(w_(i-n+1:i-1) divides cal(D))), quad n = max {n' : "cnt"(w_(i-n'+1:i-1) divides cal(D)) > 0},
  $
  其中 $w_(1:i-1)$ 是前置词元，$cal(D)$ 是训练语料。

  Infini-gram 实现在后缀数组之上，后者允许在海量语料上快速进行子串查询。
]

#callout("blue", [最大匹配跨度])[
  给定模型输出和训练语料，*最大匹配跨度*（maximal matching span）是一个连续词元序列，满足：

  + 在训练数据中至少逐字出现一次；
  + 不截断单词，也不包含多余分隔符（如句号或换行），跨度边界除外；
  + 不包含在满足 1 与 2 的更长跨度之内。

  OLMoTrace 通过结合后缀数组搜索与 infini-gram 查询、针对分词调整边界、并只保留最长的非重叠跨度来识别最大匹配跨度。
]

#callout("green", [OLMoTrace 流程])[
  ==== 语言模型输出

  “Celine Dion is a Canadian singer known for her powerful voice and wide […]”

  ==== 流程步骤

  + 对语言模型输出分词。
  + 对每个开始新词的词元，用 infini-gram 查询后缀数组，找到训练语料中最长匹配前缀。
  + 调整跨度边界，避免截断单词或包含分隔符。
  + 只保留最大跨度（不包含在更长匹配中的跨度）。

  ==== 找到的示例跨度

  - “Celine Dion […] Born on March 30, 1968, in”
  - “Charlemagne, Quebec, Canada, Dion began”
  - “performing at a young age and gained […]”
  - “Her career took off when she won the 1988”
  - “Eurovision Song Contest with the song ’Ne”

  这一过程把语言模型输出直接连接到训练语料，从而能够识别并归因被记忆的内容。
]

#callout("blue", [OLMoTrace 算法])[
  ==== 输入

  模型输出词元 $S_1^L$、训练语料词元 $T_1^N$、后缀数组 $A_1^N$。

  ==== 步骤

  + 扫描 $S_1^L$ 中的每个词元位置 $t$，只考虑开始新词的词元。
  + 查询后缀数组 $A_1^N$，找到训练语料中的候选匹配位置。
  + 使用 infini-gram 查询确定从 $t$ 开始的最长匹配前缀，必要时回退到较短 n-gram。
  + 调整匹配长度，避免截断单词或包含多余分隔符。
  + 收集所有满足上述条件的跨度 $(t, t + "length")$。
  + 滤除包含在更长重叠跨度中的跨度，只保留最大匹配。
]

==== 作为机制可解释性工具的局限

[P] 逐字归因擅长事实记忆，却难以处理组合式或综合式输出。对于翻译、诗歌或推理等任务，OLMoTrace（以及其他逐字匹配方法）可以识别训练数据中出现的文本片段，但这些匹配并不能解释模型如何组合来自多个来源的信息来产生输出。

#callout("green", [多语言输出上的 OLMoTrace])[
  ==== 提示

  “用中文写一个关于爱读书的女孩的短篇故事。”

  ==== 补全（中文）

  “……一个叫雪儿的小公主，她有一只可爱的小狐狸伴在身边。她喜欢坐在竹林间看着远方。某日，一场突如其来的山洪导致雪……”

  ==== OLMoTrace 识别出的有影响力样本

  OLMoTrace 在训练数据集中识别出以下最大匹配跨度：

  - 跨度：“一个叫雪儿的小公主，她有一只可爱的小狐狸伴在身边。她喜欢坐在竹林间看着远方”——匹配到预训练语料。
  - 跨度：“她喜欢阅读关于科技、心理学和历史的书籍，业余时间还会参加编程课”——匹配到后训练（指令微调）数据。

  该示例展示了 OLMoTrace 如何跨不同训练来源追踪多语言输出，把模型生成直接联系到它们在预训练与后训练数据集中被记忆的源头。
]

== 11.2 基于梯度的归因：通过扰动理解数据影响

[P] 基于梯度的方法估计每个训练样本对模型预测的影响程度。

=== 11.2.1 核心思想：参数对训练数据的响应

[P] *影响函数*（influence functions）估计如果某个训练样本被稍微增加权重，模型参数与预测将如何变化[251, 168]。下面介绍其核心思想。

[P] 考虑由 $theta$ 参数化的神经网络。经过充分训练后，其参数将收敛到
$
theta^(*) = arg min_theta cal(L)_("train")(theta),
$
其中 $cal(L)_("train")(dot.op)$ 是汇总训练目标，计算为：
$
cal(L)_("train")(theta) := 1/n sum_(i = 1)^n cal(L)(z_i, theta) .
$
${z_i divides i = 1, dots.h, n}$ 是训练集，$cal(L)(dot.op)$ 是诸如交叉熵的损失函数。注意，尽管按定义 $theta^(*)$ 应是全局最优，但即使它实际上是局部最优，也不影响后续分析。

[P] 现在，假设我们把训练样本 $z_m$ 的权重增加一小量 $epsilon$。新的汇总训练目标变为：
$
cal(L)_epsilon (theta) := cal(L)_("train")(theta) + epsilon cal(L)(z_m, theta) .
$
它对应一组新的模型参数 $theta_epsilon^(*)$，表示为：
$
theta_epsilon^(*) = arg min_theta cal(L)_epsilon (theta) .
$
这一表达式不是闭式公式，不能高效地得到 $theta_epsilon^(*)$。暴力方法是使用新目标训练神经网络并观察新的收敛参数；然而这种方法计算代价极高。因此我们转而利用 $theta_epsilon^(*)$ 的特定性质。注意，按定义它必须满足一阶最优性条件：
$
nabla_theta cal(L)_epsilon (theta) |_(theta = theta_epsilon^(*)) = nabla_theta cal(L)_("train")(theta_epsilon^(*)) + epsilon dot.op nabla_theta cal(L)(z_m, theta_epsilon^(*)) = 0 .
$
这促使我们定义函数来联系 $theta$ 与 $epsilon$：
$
F(theta, epsilon) := nabla_theta cal(L)_("train")(theta) + epsilon dot.op nabla_theta cal(L)(z_m, theta) .
$
注意 $F(theta^(*), 0) = 0$，这使我们能够考虑隐函数定理。

[P] 为应用隐函数定理，我们假设 $F(theta, epsilon)$ 在 $(theta, epsilon) = (theta^(*), 0)$ 附近的小区域内连续可微。此外，$F(theta, epsilon)$ 关于 $theta$ 在 $(theta^(*), 0)$ 处的雅可比矩阵，即
$
frac(partial F(theta, epsilon), partial theta) |_(theta = theta^(*), epsilon = 0) = nabla_theta^2 cal(L)_("train")(theta^(*)) eq.colon H_(theta^(*)),
$
是可逆的。$H_(theta^(*))$ 表示训练损失的 Hessian。这些假设允许我们应用隐函数定理。

[P] 由隐函数定理，存在 $epsilon = 0$ 的一个邻域 $V$ 以及 $V$ 上唯一的连续可微函数 $epsilon mapsto theta_epsilon^(*)$，使得对所有 $epsilon in V$ 有 $F(theta_epsilon^(*), epsilon) = 0$。换言之，对足够小的 $epsilon$，$theta_epsilon^(*)$ 是 $cal(L)_epsilon (dot.op)$ 在 $theta^(*)$ 附近的驻点。而且，其导数由下式给出：
$
frac(d theta_epsilon^(*), d epsilon) = - [frac(partial F(theta, epsilon), partial theta) |_(theta = theta_epsilon^(*))]^(-1) frac(partial F(theta_epsilon^(*), epsilon), partial epsilon) .
$
回顾 $F(theta, epsilon)$ 的表达式，我们还有
$
frac(partial F(theta, epsilon), partial epsilon) |_(theta = theta_epsilon^(*)) = nabla_theta cal(L)(z_m, theta) |_(theta = theta_epsilon^(*)) .
$
令 $epsilon = 0$，使 $theta_epsilon^(*) = theta_0^(*) = theta^(*)$ 且 $frac(partial F(theta, epsilon), partial theta) |_(theta = theta_epsilon^(*)) = H_(theta^(*))$，可得：
$
frac(d theta_epsilon^(*), d epsilon) |_(epsilon = 0) = - H_(theta^(*))^(-1) nabla_theta cal(L)(z_m, theta^(*)) .
$
该量描述模型参数如何响应训练样本 $z_m$ 重要性的无穷小增加。

[P] 为度量对测试时量 $M(theta, z_("test"))$（例如模型在测试样本 $z_("test")$ 上的测试损失）的影响，我们应用链式法则：
$
cal(I)_M (z_m, z_("test")) := frac(d M(theta_epsilon^(*), z_("test")), d epsilon) |_(epsilon = 0) = - nabla_theta M(theta^(*), z_("test"))^top H_(theta^(*))^(-1) nabla_theta cal(L)(z_m, theta^(*)) .
$
量 $cal(I)_M (z_m, z_("test"))$ 称为*影响分数*。进一步，由导数定义，对足够小的 $epsilon$ 有
$
M(theta_epsilon^(*), z_("test")) - M(theta^(*), z_("test")) approx epsilon dot.op cal(I)_M (z_m, z_("test")) .
$
也就是说，影响分数量化了训练样本 $z_m$ 对测试样本 $z_("test")$ 的模型下游损失的一阶效应。

=== 11.2.2 近端 Bregman 响应与广义 Gauss–Newton

[P] 经验结果表明，上文介绍的原始影响函数形式在实践中表现不佳。这源于多个在现实中很少成立的假设。例如，对已训练神经网络，其参数 $theta$ 几乎不会恰好位于局部或全局极小值 $theta^(*)$。此外，Hessian $H_(theta^(*))$ 通常因某些小特征值而不可逆或数值不稳定。这些局限促使研究者在不作不现实假设的情况下表述影响函数。一种经典方法称为*近端 Bregman 响应函数*（PBRF）[27]。它寻找在接近原始参数的同时最小化新训练目标的模型参数。下面概述其核心思想。

[P] 令每个训练样本 $z_i = (x_i, y_i)$，其中 $x_i$ 是输入，$y_i$ 是标签，$u_i (theta) = f(x_i, theta)$ 是模型（以 $theta$ 参数化）在输入 $x_i$ 下的输出，如 logit 向量。稍微滥用记号，我们把逐样本训练损失记为
$
cal(L)(z_i, theta) := cal(L)(u_i (theta), y_i) = cal(L)(f(x_i, theta), y_i),
$
其中 $cal(L)(dot.op, y)$ 是如原始影响函数形式中的损失函数。这里我们额外假设 $cal(L)(dot.op, y)$ 对其第一个参数 $u$ 是凸的，许多常用损失函数（如交叉熵损失）都满足。

[P] 由于后面表述会用到 Bregman 散度，我们下一步引入这一概念。具体而言，对给定的凸函数 $cal(L)(u, y)$（如上所述）且标签 $y$ 固定，两个模型输出 $u$ 与 $u'$ 的 Bregman 散度为：
$
D_(cal(L)) (u, u'; y) = cal(L)(u, y) - cal(L)(u', y) - (nabla_v cal(L)(v, y) |_(v = u'))^top (u - u'),
$
即 $cal(L)(dot.op, y)$ 在 $u$ 处超出其从 $u'$ 出发的一阶泰勒近似的量。

[P] 现在引入 PBRF 表述。从加权目标 $cal(L)_epsilon (theta)$ 出发，PBRF 表示为：
$
cal(P)_epsilon (theta) := 1/n sum_(i = 1)^n D_(cal(L)) (f(x_i, theta), f(x_i, theta^s); y_i) + epsilon dot.op cal(L)(z_m, theta) + lambda/2 parallel(theta - theta^s) parallel^2,
$
$
theta_epsilon^("PBRF") := arg min_theta cal(P)_epsilon (theta),
$
其中 $theta^s$ 表示原始训练好的模型参数（注意不要求它是局部或全局最优）。Bregman 散度替换了原损失函数。同时加入带正正则化系数 $lambda$ 的近端项。$theta_epsilon^("PBRF")$ 搜索这样一组模型参数：它最好地对应于对 $z_m$ 的加权，同时使其在整个训练集上的预测接近原始预测，并保持在 $theta^s$ 附近。

[P] 在这一构造中，对任意 $theta$，Bregman 项和近端项都非负，且在 $theta = theta^s$ 处为零。由于当 $epsilon = 0$ 时这是 $cal(P)_epsilon$ 仅有的两项，$theta^s$ 是 $cal(P)_0$ 的全局极小值（即 $theta^s = theta_0^("PBRF")$），*无论训练是否已经收敛*。

[P] 与原始形式一样，$theta_epsilon^("PBRF")$ 目前没有闭式公式。然而，观察到 $nabla_theta cal(P)_epsilon (theta) |_(theta = theta_epsilon^("PBRF")) = 0$，我们定义
$
tilde(F)(theta, epsilon) := nabla_theta cal(P)_epsilon (theta) = 1/n sum_(i = 1)^n nabla_theta D_(cal(L)) (f(x_i, theta), f(x_i, theta^s); y_i) + epsilon dot.op nabla_theta cal(L)(z_m, theta) + lambda (theta - theta^s),
$
其中 $tilde(F)(theta^s, 0) = 0$。我们假设 $f(x_i, dot.op)$ 与 $cal(L)(dot.op, y)$ 二阶连续可微，使 $tilde(F)$ 在 $(theta^s, 0)$ 附近的小区域内连续可微。然后验证 $frac(partial tilde(F)(theta, epsilon), partial theta)$ 在 $(theta, epsilon) = (theta^s, 0)$ 处可逆——这是使用隐函数定理的最后一个前提。通过直接计算（此处省略详细过程），可得
$
frac(partial tilde(F)(theta, epsilon), partial theta) |_(theta = theta^s, epsilon = 0) = underbrace(1/n sum_(i = 1)^n J_i^top H_i J_i, := G) + lambda I,
$
其中 $u_i^s := u_i (theta^s)$，$J_i := frac(partial u_i (theta), partial theta) |_(theta = theta^s)$ 是输出–参数雅可比矩阵，$H_i := nabla_u^2 cal(L)(u, y_i) |_(u = u_i^s)$ 是损失–输出 Hessian。矩阵 $G$ 是*广义 Gauss–Newton*（GGN）矩阵。值得注意的是，由于 $cal(L)(dot.op, y_i)$ 的凸性，$H_i$ 半正定，因此 $G$ 也半正定（因为对任意 $v$，$v^top G v = 1/n sum_i (J_i v)^top H_i (J_i v) gt.eq 0$）。结果 $G + lambda I$ 正定，因而可逆。与 $nabla_theta^2 cal(L)_("train")(theta^(*))$ 的情形不同，$G + lambda I$ 的可逆性由构造保证。

[P] 已知 $partial tilde(F)(theta, epsilon) \/ partial epsilon = nabla_theta cal(L)(z_m, theta)$，我们应用隐函数定理得到
$
frac(d theta_epsilon^("PBRF"), d epsilon) |_(epsilon = 0) = - (G + lambda I)^(-1) nabla_theta cal(L)(z_m, theta^s) .
$
由链式法则，测试时量 $M(theta, z_("test"))$ 上的影响分数变为
$
cal(I)_M^("PBRF") (z_m, z_("test")) := frac(d M(theta_epsilon^("PBRF"), z_("test")), d epsilon) |_(epsilon = 0) = - nabla_theta M(theta^s, z_("test"))^top (G + lambda I)^(-1) nabla_theta cal(L)(z_m, theta^s) .
$
如上所示，用 $G + lambda I$ 计算的影响函数正是 PBRF 在 $epsilon = 0$ 处的导数。Bae et al. [27] 从经验上证实，这类影响估计与实际 PBRF 对齐良好。

=== 11.2.3 解决 GGN 的计算与显存瓶颈

[P] GGN 矩阵 $G in bb(R)^(p times p)$（$p$ 是模型参数数）的规模对现代语言模型可能极其巨大，使 $(G + lambda I)^(-1)$ 的计算代价高昂。因此后续方法借助优化文献中的技术，避免显式计算该逆矩阵。

==== Kronecker 因子化近似曲率（K-FAC）

[P] Martens & Grosse [316] 提出 *Kronecker 因子化近似曲率*（K-FAC），用一组较小的矩阵近似大型 Fisher 信息矩阵（FIM）。对以 $theta^s$ 参数化的已训练神经网络，FIM 定义为
$
bold(F) := 1/n sum_(i = 1)^n bb(E)_(hat(y) tilde.op p(dot.op divides x_i, theta^s)) [nabla_theta log p(hat(y) divides x_i, theta^s) nabla_theta log p(hat(y) divides x_i, theta^s)^top],
$
其中 $hat(y)$ 是从模型在 $x_i$ 上的预测分布中采样的样本。例如，假设任务是三分类（$c_1, c_2, c_3$），模型预测分布为 $pi_i = upright("softmax")(u_i^s) = (0.5, 0.3, 0.2)$。若采样标签为 $hat(y) = c_2$，则 $log p(hat(y) divides x_i, theta^s) = log 0.3$。

[P] 尽管 K-FAC 近似的是 FIM 而非 GGN，但在合适的概率假设下，对于常见损失函数这些矩阵是等价的。例如，对 softmax 交叉熵，输出对数似然梯度的期望外积等于损失–输出 Hessian：
$
bb(E)_(hat(y) tilde.op p(dot.op divides x_i, theta^s)) [nabla_u log p(hat(y) divides u) nabla_u log p(hat(y) divides u)^top]_(u = u_i^s) = "diag"(pi_i) - pi_i pi_i^top = H_i .
$
应用链式法则便得
$
bold(F) = 1/n sum_(i = 1)^n J_i^top H_i J_i = G .
$
这表明我们可以用 K-FAC 近似 PBRF 影响分数中使用的 GGN。

[P] 现在回到 K-FAC 本身，它高效近似 FIM。首先，它忽略层间曲率，把 $bold(F)$ 近似为每层一个块的块对角矩阵。考虑一个神经网络，其中每层 $ell$ 有权重矩阵 $W_ell in bb(R)^(d_("out") times d_("in"))$、输入激活 $h_(ell - 1)$ 和预激活 $s_ell = W_ell h_(ell - 1)$（与 $theta^s$ 中的上标 $s$ 无关）。遵循 Grosse et al. [168]，*伪梯度*定义为 $cal(D)_(s_ell) := nabla_(s_ell) log p(hat(y) divides x, theta^s) in bb(R)^(d_("out"))$——流回 $s_ell$ 的梯度。层权重的伪梯度是 $cal(D)_(s_ell) h_(ell - 1)^top$。其向量化给出 $h_(ell - 1) ⊗ cal(D)_(s_ell)$，其中 $⊗$ 表示 Kronecker 积。利用 $⊗$ 的性质 $(A ⊗ B)^top = A^top ⊗ B^top$ 与 $(A ⊗ B)(C ⊗ D) = (A C) ⊗ (B D)$，该层在 FIM 中的块（记作 $bold(F)_ell$）可表示为
$
bold(F)_ell = underbrace(bb(E)[(h_(ell-1) h_(ell-1)^top) ⊗ (cal(D)_(s_ell) cal(D)_(s_ell)^top)], in bb(R)^(d_("in") d_("out") times d_("in") d_("out"))) approx underbrace(bb(E)[h_(ell-1) h_(ell-1)^top], := bold(A)_(ell-1) in bb(R)^(d_("in") times d_("in"))) ⊗ underbrace(bb(E)[cal(D)_(s_ell) cal(D)_(s_ell)^top], := bold(S)_ell in bb(R)^(d_("out") times d_("out"))) .
$
该近似把期望分离为两个独立因子：激活与伪梯度。因此 K-FAC 每个块只需存储 $d_("in")^2 + d_("out")^2$ 个条目，而不是 $(d_("in") d_("out"))^2$ 个条目。当两个因子可逆时，它们的 Kronecker 积可以分别求逆：
$
(bold(A)_(ell-1) ⊗ bold(S)_ell)^(-1) = bold(A)_(ell-1)^(-1) ⊗ bold(S)_ell^(-1) .
$
这显著降低了存储 $G$ 所需显存以及计算 $G + lambda I$ 逆的代价。

==== 特征值校正 K-FAC（EK-FAC）与 ASTRA

[P] EK-FAC[155]通过校正特征值改进了 K-FAC。近期工作采用该技术把影响函数方法扩展到现代 LLM[168]。ASTRA[473]进一步把 EK-FAC 用作 Neumann 级数迭代的预条件子，以更少超参数调优获得更高质量的 GGN-向量积。这些努力使影响函数对于拥有数十亿参数的现代语言模型日益实用。

=== 11.2.4 基于重训练的影响估计：datamodels 与 TRAK

[P] 一些方法探索重训练模型来估计归因。最朴素的方法是增加或移除每个训练样本的权重，在修改后的训练集上重新训练模型，并观察模型在测试样本上输出的变化。Ilyas et al. [216] 提出 *datamodels*，通过在训练数据的随机子集上重新训练许多模型，并拟合一个线性回归——从每个训练样本是否被包含的二元指示预测模型在测试样本上的输出——来更高效地估计每个训练样本对测试样本的归因。每个拟合系数随后表示该训练样本对测试样本的影响。

[P] 然而，datamodels 仍计算代价高昂，因为它需要训练许多模型。*用随机投影后核进行追踪*（TRAK；[368]）提供了更高效的替代。TRAK 首先使用模型参数附近的一阶泰勒展开把训练好的模型近似为线性模型；然后应用随机投影降低梯度维度，并在这个低维空间中估计训练样本影响；最后在少量已训练模型上平均估计，以减少训练随机性带来的波动。TRAK 以显著更低的计算成本达到与 datamodels 相当的归因质量[368]。

=== 11.2.5 利用训练轨迹的高效影响估计：TracIn

[P] TracIn[148]使用沿训练轨迹求值的梯度估计训练数据影响，而无需计算 Hessian 的逆。其核心思想来自单次随机梯度下降（SGD；[400]）更新对测试样本损失的影响。

[P] 假设训练步骤 $t$ 时的模型参数为 $theta^t$。使用训练样本 $z_m$、学习率 $eta_t$ 的一次 SGD 更新为：
$
theta^(t + 1) = theta^t - eta_t nabla_theta cal(L)(z_m, theta^t) .
$
简单移项得
$
theta^(t + 1) - theta^t = - eta_t nabla_theta cal(L)(z_m, theta^t) .
$
于是由一阶泰勒展开，测试样本 $z_("test")$ 损失的变化可近似为
$
cal(L)(z_("test"), theta^(t + 1)) - cal(L)(z_("test"), theta^t) approx nabla_theta cal(L)(z_("test"), theta^t)^top (theta^(t + 1) - theta^t) = - eta_t nabla_theta cal(L)(z_("test"), theta^t)^top nabla_theta cal(L)(z_m, theta^t) .
$
上式把训练样本 $z_m$ 上的损失梯度与测试样本 $z_("test")$ 上的梯度以及 $z_("test")$ 上测试损失的变化联系起来。正点积表明该训练更新将降低测试损失，负值则相反。

[P] TracIn 把这一思想扩展到整个训练过程。其基于检查点的实用变体 TracInCP 通过对模型检查点上的梯度点积求和来估计影响：
$
"TracInCP"(z_m, z_("test")) = sum_(t in cal(C)) eta_t nabla_theta cal(L)(z_("test"), theta^t)^top nabla_theta cal(L)(z_m, theta^t),
$
其中 $cal(C)$ 表示选定的训练检查点。更大的正分数表明 $z_m$ 对降低测试损失贡献更大。

[P] 与基于 Hessian 的影响函数不同，TracIn 不需要矩阵求逆。然而，TracInCP 只使用选定检查点处的梯度近似训练样本影响，这可能损害估计准确性。

=== 11.2.6 示例说明

[P] 基于梯度的影响函数可以识别有影响力的训练样本，而不要求它们与当前模型输出完全一致。它们补充逐字归因，并揭示更微妙的影响。下面给出一个把它们用于英译中翻译任务的例子。

#callout("green", [翻译示例上的基于梯度归因])[
  ==== 提示（英文）

  “I went to the park to play frisbee with my dog. She loves catching the frisbee and running with it. Sometimes she gets too excited and won’t let go when I try to take it from her. Playing frisbee with her is always fun and great exercise for both of us. Chinese:”

  ==== 识别出的基于梯度的有影响力的训练样本

  - “Maybe I just feel like I could do anything, I want the whole world dancing to my music and wearing my clothes.” 也我只是感觉可以做任何事情，我想全世界都跳舞听我的音乐，穿着我的衣服。
  - “She continued to slay on screen, battling snakes, bank robbers and a serial killers subconscious.” 她继续在大荧幕上，行动阻击手的意作。
  - “Her music career took off with her first studio album on the six.” 她的音乐生涯在她的第一张专辑出现了巨色。
  - “In 1999 this double threat was riding high until hooking up with Ben Affleck, dubbed Bennifer.” 1999年，這雙一直高歌遠，直到和本。艾弗萊克在一起本尼弗。
  - “Lo found it difficult to brush off the box office sink, eventually entering a professional rough patch.” 發現很難刷掉票房水槽，最終進入了一個粗糙的修補。

  ==== 观察

  影响函数识别出影响了翻译的训练文档，即使没有精确的逐字匹配。这表明基于梯度的方法能够捕捉超出逐字方法所能揭示的影响。
]

=== 11.2.7 近期扩展与局限

[P] 近期工作扩展训练数据归因以处理训练随机性。*分布 TDA*（d-TDA）估计输出分布如何依赖数据集[330]。Georgiev et al. [156] 提出了应对扩散模型的 TRAK 变体。更近期的工作把 TDA 直接连接到机制可解释性[257, 176]；例如，Kowal et al. [257] 引入 *概念影响*（Concept Influence），使归因可以在由模型内部（如稀疏自编码器特征）表示的语义概念层面进行。这使 TDA 更接近理解“训练数据如何塑造特定内部计算”的机制目标。然而，根本技术挑战仍然存在，包括沿训练轨迹累积的近似误差、由数据顺序等随机性导致的跨训练运行波动，以及扩展到前沿模型时的显存与计算瓶颈。这些局限促使该方向进一步研究。

==== 小结

[P] 训练数据归因把模型行为追溯到训练数据。OLMoTrace 等逐字方法识别被记忆的跨度，而影响函数等基于梯度的方法估计单个训练样本对下游模型预测的贡献。这些方法在大规模上仍有限。与此同时，近期工作已开始把数据归因连接到内部特征与机制。在前文各节综述了 AI 可解释性的主要方法论家族之后，第 12 节把它们组织为六种研究取向，它们在目标、假设和前进路径上各不相同。
