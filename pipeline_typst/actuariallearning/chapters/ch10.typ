#import "../template.typ": *

= 第 10 章　自然语言处理

自然语言处理（NLP）是一个发展极为迅速的领域，研究语言、交流与文本识别。本章旨在介绍 NLP。NLP 领域的重要里程碑包括 Bengio et al. \[28, 29\] 提出的词嵌入思想，Mikolov et al. \[275, 276\] 开发的 word2vec 这一高效词嵌入工具，以及 Pennington et al. \[300\] 和 Chaubard et al. \[68\] 提供的预训练词嵌入模型 GloVe#footnote[https://nlp.stanford.edu/projects/glove/.] 和详细的教学材料。#footnote[https://nlp.stanford.edu/teaching/.] Ferrario–Nägelin 的教程\[126\] 对 NLP 工作流程作了出色概述。该概述区分了三种方法：（1）经典方法，使用词袋和词性袋模型对文本文档进行分类；（2）现代方法，使用词嵌入获得词典的低维表示，随后再作进一步处理；（3）当代方法，仅使用最少量的文本预处理，但直接将原始数据输入机器学习算法。我们讨论这些不同方法，并展示如何用它们从索赔描述中提取相关信息，以预测索赔类型和索赔额；在精算文献中，关于这一主题的首批论文由 Lee et al. \[236\] 和 Manski et al. \[264\] 发表。

== 10.1　特征预处理与词袋

NLP 需要大量的特征预处理与特征工程，因为不同文本在语言、语法、缩写、拼写错误等方面可能差异很大。当前的发展旨在使这一过程自动化，然而，其中许多步骤仍是（繁琐的）人工工作。这里的目标是呈现处理语言、执行文本识别和文本理解的完整工作流程。作为示例，我们使用第 13.3 节中描述的索赔数据；该数据通过 Frees \[135\] 的书籍项目提供，包含美国威斯康星州政府机构的财产索赔。数据摘录见清单 10.1；我们关注第 11 行，该行为每笔索赔提供（非常）简短的索赔描述。

#envblock([清单 10.1 威斯康星地方政府财产保险基金（LGPIF）数据集摘录，第 11 行包含简短索赔描述], [
#align(center)[#image("../figures/fig_ch10_x01.png", width: 100%)]
], listing: true)

第一步需要对文本进行预处理，使其适合预测建模。这第一步称为分词。本质上，分词用整数标记词语，即所用词汇表由整数编码。在这一步中必须处理若干问题，如大小写、标点、拼写错误和差异、缩写等。对这些问题的不同处理会导致不同结果；关于这一主题的更多内容，参见 Ferrario–Nägelin \[126\] 第 1 节。我们仅使用 R keras \[77\] 中提供的名为 text\_tokenizer() 的标准例程，并采用其标准设置。

#envblock([清单 10.2 R keras 中的分词\[77\]], [
#align(center)[#image("../figures/fig_ch10_x02.png", width: 100%)]
], listing: true)

清单 10.2 中的 R 代码展示了分词的关键步骤。第 4 行从所有可用的索赔描述中提取相关词汇。清单 10.1 中总计 5’424 条索赔描述使用了 W = 2′237 个不同单词。这会重复计算不同拼写，例如“color”与“colour”。

图 10.1 展示了清单 10.1 的索赔描述中最常用的单词。这些单词（按此顺序）为：“at”、“damage”、“damaged”、“vandalism”、“lightning”、“to”、“water”、“glass”、“park”、“fire”、“hs”、“wind”、“light”、“door”、“es”、“and”、“of”、“vehicle”、“pole”和“power”。我们观察到，其中许多单词与保险索赔直接相关，例如“damage”和“vandalism”；另一些是常见停用词，如“at”和“to”；还有缩写，如“hs”和“es”，分别代表高中和小学。

#fig("10.1", [清单 10.1 索赔描述中最常用的单词], [#image("../figures/fig_ch10_10_1.png", width: 76%)])

#envblock([清单 10.3 单词与文本编码], [
#align(center)[#image("../figures/fig_ch10_x03.png", width: 100%)]
], listing: true)

下一步是将分词得到的（整数）标签 1 ≤ w ≤ W 分配给文本中的单词。所有文本/句子的最大长度为 T = 11 个单词。这一步骤以及用零填充句子使其达到相同长度 T 的操作见清单 10.3 的第 1–7 行。该清单的第 11 行和第 14 行给出了两个明确的文本示例

#dmath($ upright("text") = \( w_1 \, dots.h \, w_T \)^top in cal(W)_0^T \, $)

其中我们为所使用的词汇表$cal(W)_0$设定

#dmath($ cal(W) = { 1 \, dots.h \, W } med subset med bb(N) #h(2em) upright(" 且 ") #h(2em) cal(W)_0 = cal(W) union { 0 } . $)

标签 0 用于将较短文本填充到公共长度 T = 11。词袋法嵌入到$bb(N)_0^W$中

#eqn("10.1", $ psi : cal(W)_0^T arrow.r bb(N)_0^W \, #h(2em) upright("text") mapsto psi \( upright("text") \) = (sum_(t = 1)^T upright(bold(1))_({ w_t = w }))_(w in cal(W))^top . $)

词袋 ψ(text) 统计每个单词$w in cal(W)$在给定文本中出现的频率；相应代码见清单 10.2 的第 10 行。词袋映射 ψ 不是单射，因为单词的出现顺序丢失，因此句子的语义也丢失。例如，以下两个句子的词袋相同：“The claim is expensive.”和“Is the claim expensive?”。这就是称其为“词袋”（无序）的原因。这种词袋编码类似于独热编码，即如果每个文本仅由一个单词组成，T = 1，那么我们得到独热编码，其中 W 描述不同水平的数量，见 (7.28)。词袋$psi \( mono(t e x t) \) in bb(N)_0^W$可直接用作回归模型的输入。该方法的缺点是输入通常是高维的（且可能稀疏），建议仅考虑高频词。

#envblock([清单 10.4 停用词移除与词形还原], [
#align(center)[#image("../figures/fig_ch10_x04.png", width: 100%)]
], listing: true)

此外，可以移除停用词。我们在下面执行这一移除，因为像‘and’或‘to’这样的高频停用词可能对理解（简短的）索赔描述没有本质贡献；停用词移除的代码见代码清单10.4第4行。此外，还可以进行词干提取，这意味着通过截去前缀、后缀、词形变化、变格等，将屈折形式还原为其词干。词形还原是一种更复杂的屈折形式还原方式，它利用词汇表和形态分析；示例见代码清单10.4第5行。如果对我们的示例执行移除停用词和词形还原这两个步骤，不同词的数量从2’237减少到1’982。

可以执行的另一个步骤是用词性（POS）属性标注词语。这些POS属性表明相应词语在相应句子中用作名词、形容词、副词等。于是我们将所得编码称为词性袋（bag-of-POS）。我们暂不这样做，因为将在后续章节介绍更复杂的方法。

== 10.2　词嵌入

词袋（10.1）可以解释为：用{0, 1}#super[W];中的独热编码表示每个词$w in cal(W) = { 1 \, dots.h \, W }$，然后对给定文本中出现的所有词的这些独热编码进行聚合。Bengio et al. \[28, 29\] 提出了词嵌入技术，将词映射到低维欧几里得空间$bb(R)^b$，b ≪ W，使得$bb(R)^b$中的邻近性与词义相似性相关联，例如，在保险语境下，‘rain’、‘water’和‘flood’在$bb(R)^b$中彼此应比与‘vandalism’更接近。这正是使用嵌入层的嵌入映射（7.31）所提出的思想。因此，我们寻找一个嵌入映射

#eqn("10.2", $ bold(e) : cal(W) arrow.r bb(R)^b \, #h(2em) w mapsto bold(e) \( w \) \, $)

将每个词w（更确切地说，其词元化结果）映射为b维向量e(w)，其中给定嵌入维数b ≪ W。现在的一般思想是，词义相似性可以从词语所使用的上下文中学习得到。也就是说，当我们考虑一个文本

#dmath($ upright("text") = \( w_1 \, dots.h \, w_(t - 1) \, w_t \, w_(t + 1) \, dots.h \, w_T \)^top \, $)

那么也许可以从其邻居w#sub[t−j];和w#sub[t+j];推断出w#sub[t];，其中j ≥ 1。这解释了词w#sub[t];的上下文，并且使用合适的学习工具，也应该能够学习w#sub[t];的同义词，因为这些同义词会处于相似的上下文中。

更数学地说，我们假设存在一个概率分布p，定义在所有长度为T的文本集合上（使用零填充到共同长度）

#dmath($ bb(T) = {upright("text") = \( w_1 \, dots.h \, w_T \)^top} subset.eq cal(W)_0^T \, $)

使得随机选取的文本∈T以概率p(w#sub[1];, …, w#sub[T];) ∈ \[0, 1)出现。于是，可以通过研究w#sub[t];在给定其上下文时的条件概率来获得对词w#sub[t];从其上下文的推断，即

#eqn("10.3", $ p (w_t\| w_1 \, dots.h \, w_(t - 1) \, w_(t + 1) \, dots.h \, w_T) = frac(p \( w_1 \, dots.h \, w_T \), p \( w_1 \, dots.h \, w_(t - 1) \, w_(t + 1) \, dots.h \, w_T \)) . $)

由于概率分布 p 通常是未知的，我们旨在从可用数据中学习它。这一思想被 Mikolov 等人\[275, 276\] 采纳，他们设计了词到向量（word2vec）算法。Pennington 等人\[300\] 设计了另一种称为全局向量（GloVe）的算法；我们也参考 Chaubard 等人\[68\]。我们将在以下各节描述这些算法。

=== 10.2.1　词到向量算法

估计 (10.3) 中概率 p 有两种方式。我们既可以像 (10.3) 中那样尝试根据其上下文预测中心词 w#sub[t];，也可以尝试根据中心词 w#sub[t]; 预测上下文，后者是对 (10.3) 应用贝叶斯法则。若忽略上下文中词的顺序，后一种变体称为 skip-gram，前一种变体称为连续词袋（CBOW）。这两种方法由 Mikolov 等人\[275, 276\] 提出。

==== Skip-gram 方法

通常，推断 T 上的一般概率分布 p 过于复杂。因此，我们作出一个简化假设。从实际语言学角度看，这一简化假设并不合理，但足以获得合理的词嵌入映射$bold(e) : cal(W) arrow.r bb(R)^b$。我们假设在给定中心词 w#sub[t]; 的条件下，上下文词条件独立同分布。选择固定的上下文（窗口）大小$c in bb(N)$，我们尝试在所有满足该条件独立同分布假设的概率 p 上最大化对数似然

#eqn("10.4", $ ell_(bold(W)) & = & sum_(i = 1)^n log p (w_(i \, t - c) \, dots.h \, w_(i \, t - 1) \, w_(i \, t + 1) \, dots.h \, w_(i \, t + c)\| w_(i \, t))\
 & = & sum_(i = 1)^n sum_(- c lt.eq j lt.eq c \, j eq.not 0) log p (w_(i \, t + j)\| w_(i \, t)) \, $)

观测数据矩阵$bold(W) = \( w_(i \, t - c) \, dots.h \, w_(i \, t + c) \)_(1 lt.eq i lt.eq n) in cal(W)^(n times \( 2 c + 1 \))$具有 n 个独立行。因此，在给定中心词的条件下上下文词条件独立同分布时，概率 (10.4) 推断给定中心词 w#sub[i,t]; 在固定大小 c 的对称窗口内（各个）上下文词的出现。在下文中，我们直接使用对数似然 (10.4)，假设对于索引 j 存在上下文词 w#sub[i,t+j];，否则相应项就直接从 (10.4) 的和中删去。

剩余步骤是从数据矩阵 W 估计条件概率 p(w#sub[t+j];|w#sub[t];)。这一步将为我们提供嵌入 (10.2)。该估计步骤通过采用一种类似于分类响应 GLM 的方法得到，见第 5.7 节。我们对上下文词 w#sub[s]; 和中心词 w#sub[t];（对所有 j）作如下设定

#eqn("10.5", $ p lr(\(w_s|) w_t\) = frac(exp ⟨tilde(bold(e)) \( w_s \) \, bold(e) \( w_t \)⟩, sum_(w = 1)^W exp ⟨tilde(bold(e)) \( w \) \, bold(e) \( w_t \)⟩) med in med \( 0 \, 1 \) \, $)

其中 e 和$tilde(bold(e))$是两个（不同的）嵌入映射 (10.2)，它们具有相同的嵌入维度$b in bb(N)$。因此，我们分别针对中心词和上下文词构造两个不同的嵌入 e 和$tilde(bold(e))$，并选择这些嵌入（嵌入权重），使得对于给定观测 W，对数似然 (10.4) 达到最大。这些假设给出嵌入映射中负对数似然的最小化问题，即我们在嵌入 e 和$tilde(bold(e))$上最小化

#eqn("10.6", $ - ell_(bold(W)) & = & - sum_(i = 1)^n sum_(- c lt.eq j lt.eq c \, j eq.not 0) log (frac(exp ⟨tilde(bold(e)) \( w_(i \, t + j) \) \, bold(e) \( w_(i \, t) \)⟩, sum_(w = 1)^W exp ⟨tilde(bold(e)) \( w \) \, bold(e) \( w_(i \, t) \)⟩))\
 & = & - sum_(i = 1)^n (sum_(- c lt.eq j lt.eq c \, j eq.not 0) ⟨tilde(bold(e)) \( w_(i \, t + j) \) \, bold(e) \( w_(i \, t) \)⟩ - 2 c log (sum_(w = 1)^W exp ⟨tilde(bold(e)) \( w \) \, bold(e) \( w_(i \, t) \)⟩)) . $)

这些最优嵌入使用梯度下降算法的一种变体来学习。由于我们需要学习 2bW 个参数，这通常会导致一个非常高维的优化问题，并且在梯度下降算法中，(10.6) 中最后一项（归一化项）的计算可能非常昂贵。因此，我们在下面介绍负采样方法。

==== 连续词袋模型

对于 CBOW 方法，我们从上下文大小为$c in bb(N)$且给定观测 W 的对数似然出发。

#dmath($ sum_(i = 1)^n log p (w_(i \, t)\| w_(i \, t - c) \, dots.h \, w_(i \, t - 1) \, w_(i \, t + 1) \, dots.h \, w_(i \, t + c)) . $)

同样，我们需要降低复杂度，这需要对上述内容进行近似。假设上下文词的嵌入映射由$tilde(bold(e)) : cal(W) arrow.r bb(R)^b$给出。然后，我们对上下文词的嵌入取平均，以预测中心词。定义 w#sub[i,t]; 的上下文词（固定窗口大小为 c）的平均嵌入为：

#dmath($ tilde(e)_(i \, t) = frac(1, 2 c) sum_(- c lt.eq j lt.eq c \, j eq.not 0) tilde(bold(e)) \( w_(i \, t + j) \) . $)

采用与 (10.5) 类似的拟设，完整对数似然近似为：

#eqn("10.7", $ sum_(i = 1)^n log p (w_(i \, t)\| tilde(e)_(i \, t)) & = & sum_(i = 1)^n log (frac(exp ⟨tilde(e)_(i \, t) \, bold(e) \( w_(i \, t) \)⟩, sum_(w = 1)^W exp ⟨tilde(e)_(i \, t) \, bold(e) \( w \)⟩))\
 & = & sum_(i = 1)^n ⟨tilde(e)_(i \, t) \, bold(e) \( w_(i \, t) \)⟩ - log (sum_(w = 1)^W exp ⟨tilde(e)_(i \, t) \, bold(e) \( w \)⟩) . $)

再次将梯度下降方法应用于负对数似然，以学习最优嵌入映射 e 和$tilde(bold(e))$。

注 10.1。在 skip-gram 和 CBOW 两种情况下，我们为中心词和上下文词分别估计两个独立的嵌入 e 和$tilde(bold(e))$。通常，CBOW 更快，但 skip-gram 在频率较低的词上表现更好。

==== 负采样

(10.6) 和 (10.7) 中存在计算问题，因为 (10.6) 和 (10.7) 中的概率归一化是对所有可用词$w in cal(W)$进行汇总。这可能带来很高的计算要求，因为我们需要在每个梯度下降步骤中执行该计算。因此，Mikolov 等人\[276\] 将对数似然优化问题 (10.6) 转化为二分类问题。考虑由中心词 w 与上下文词$tilde(w)$组成的对$\( w \, tilde(w) \) in cal(W) times cal(W)$。我们引入二值响应变量 Y ∈{1, 0}，用于表明观测$\( W \, tilde(W) \) = \( w \, tilde(w) \)$是来自真实的中心词-上下文词对（来自我们的文本），还是来自虚假的中心词-上下文词对（随机生成的）。选择伯努利 EF 的典范连接（logistic/sigmoid 函数），我们作如下拟设（在 skip-gram 方法中），以检验中心词-上下文词对$\( w \, tilde(w) \)$的真实性：

#eqn("10.8", $ bb(P) [Y = 1\| w \, tilde(w)] = frac(1, 1 + exp {- chevron.l tilde(bold(e)) \( tilde(w) \) \, bold(e) \( w \) chevron.r}) . $)

具体做法如下：(1) 对给定的窗口大小 c，考虑我们文本中的所有中心词-上下文词对$\( w_i \, tilde(w)_i \) in cal(W) times cal(W)$，并为其赋予响应 Y#sub[i]; = 1。假设我们有 N 个这样的观测。(2) 通过分别从数据 (w#sub[i];)#sub[1≤i≤N]; 和$\( tilde(w)_i \)_(1 lt.eq i lt.eq N)$中进行有放回或无放回的独立重采样，随机选择彼此独立的 W#sub[N+k]; 和$tilde(W)_(N + k)$，模拟 N 个独立同分布的对$\( W_(N + k) \, tilde(W)_(N + k) \)$，1 ≤ k ≤ N。为这些（虚假的）对赋予响应 Y#sub[N+k]; = 0。(3) 将以下对数似然作为嵌入映射 e 和$tilde(bold(e))$的函数进行最大化：

#eqn("10.9", $ ell_(bold(Y)) & = & sum_(i = 1)^(2 N) log bb(P) [Y = Y_i\| w_i \, tilde(w)_i]\
 & = & sum_(i = 1)^N log (frac(1, 1 + exp chevron.l - tilde(bold(e)) \( tilde(w)_i \) \, bold(e) \( w_i \) chevron.r)) + sum_(k = N + 1)^(2 N) log (frac(1, 1 + exp chevron.l tilde(bold(e)) \( tilde(w)_k \) \, bold(e) \( w_k \) chevron.r)) . $)

这种方法称为负采样，因为我们采样的是不应出现在文本中的虚假对或负对$\( W_(N + k) \, tilde(W)_(N + k) \)$（因为 W#sub[N+k]; 和$tilde(W)_(N + k)$是彼此独立生成的）。二分类 (10.9) 旨在通过让真实对的标量积$chevron.l tilde(bold(e)) \( tilde(w)_i \) \, bold(e) \( w_i \) chevron.r$较大、让虚假对的标量积$chevron.l tilde(bold(e)) \( tilde(w)_k \) \, bold(e) \( w_k \) chevron.r$较小来检测负对。前者意味着$tilde(bold(e)) \( tilde(w)_i \)$和 e(w#sub[i];) 在嵌入空间$bb(R)^b$中应指向同一方向。对 w#sub[i]; 的同义词也应如此，因此我们得到所期望的行为：同义词或含义相近的词倾向于聚集。

例 10.2（采用负采样的 word2vec）。我们通过构建基于负采样的 word2vec 嵌入给出一个例子。为此，我们旨在通过寻找最优嵌入映射 e 和$tilde(bold(e)) : cal(W) arrow.r bb(R)^b$来最大化对数似然 (10.9)。为构建这些嵌入映射，我们使用第 13.3 节所述的 Wisconsin LGPIF 数据。第一个决策（超参数）是嵌入维度 b 的选择。英语有数百万个不同单词，这些单词应（在某种意义上）稠密地嵌入到一个 b 维欧氏空间中。b 的典型取值在 50 到 300 之间变化。我们的 LGPIF 数据词汇量要小得多，在本例中我们选择 b = 2，因为这使我们能够很好地展示学习到的嵌入。然而，除了用于示例说明外，我们不应选择如此小的维度，因为正如我们将看到的，它无法提供区分单词的足够灵活性。

我们考虑第 13.3 节所述的所有可用索赔文本。这些是来自训练和验证数据集的 6’031 篇文本（此处纳入验证数据，以便有更多文本用于学习嵌入；这与第 10.1 节不同）。我们从这两个数据集中提取索赔描述，并对文本进行一些预处理。这包括将所有字母转换为小写、删除诸如 !”/& 等特殊字符以及删除停用词。此外，我们删除单词 ‘damage’ 和 ‘damaged’，因为这两个词在我们的保险索赔描述中非常常见，见图 10.1，但它们并不能进一步说明索赔类型。然后我们进行词形还原，见代码清单 10.4，并利用 GloVe 数据库，#footnote[https://nlp.stanford.edu/projects/glove/.] 调整词汇表，另见例 10.4。后一步是（繁琐的）人工工作，我们进行这一步是为了能够将我们的结果与预训练的 word2vec 版本进行比较。

完成这一预处理后，我们应用分词器，见代码清单 10.2 第 4 行。这样得到 1′829 个不同的词。为构建我们的（示例性）嵌入，我们仅考虑在所有文本中至少出现 20 次的词，共有 W = 142 个词。因此，后续分析仅基于这 W = 142 个最高频词。当然，我们可以通过纳入任何可从互联网下载的文本扩大词汇表。由于我们希望进行保险索赔分析，这些文本应与保险语境相关，从而使学习到的嵌入反映保险经验；我们将在下文注 10.4 中回到这一点。此处我们暂不这样做，而是将这 W = 142 个词嵌入欧几里得平面（b = 2）。

#envblock([代码清单 10.5 最高频词的分词], [
#align(center)[#image("../figures/fig_ch10_x05.png", width: 100%)]
], listing: true)

代码清单 10.5 展示了最高频词的分词，并在第 4 行构建（缩短后的）文本 w#sub[1];、w#sub[2];、…，其中仅考虑这些最高频词$w in cal(W) = { 1 \, dots.h \, W }$。我们总共得到 4’746 个文本，它们至少包含来自$cal(W)$的两个词，因此可用于 skip-gram 的中心-上下文对$\( w \, tilde(w) \) in cal(W) times cal(W)$的构建。第 7–8 行给出了针对大小为 c = 2 的窗口构建这些对的代码。我们从文本中总共得到 N = 23′952 个中心-上下文对$\( w_i \, tilde(w)_i \)$。我们为这些对赋予响应 Y#sub[i]; = 1。对于假对，我们对真对$\( W_(N + i) \, tilde(W)_(N + i) \) = \( w_i \, tilde(w)_(tau \( i \)) \)$的第二个分量进行随机置换，其中 τ 是 {1, …, N} 的随机置换。这些假对赋予响应 Y#sub[N+i]; = 0。因此，我们总共有 2N = 47′904 个观测$\( Y_i \, w_i \, tilde(w)_i \)$，1 ≤ j ≤ 2N，可用于学习嵌入 e 和$tilde(bold(e))$。

#envblock([代码清单 10.6 负采样的 R 代码], [
#align(center)[#image("../figures/fig_ch10_x06.png", width: 100%)]
], listing: true)

代码清单 10.6 展示了使用负采样（10.9）进行嵌入学习的 R 代码。该网络有 2bW = 568 个需要从数据中学习的嵌入权重。代码清单 10.6 第 10 行还涉及另外两个参数。这两个参数通过截距 β#sub[0]; 平移标量积，并通过常数 β#sub[1]; 对其进行缩放。我们可以设定 (β#sub[0];, β#sub[1];) = (0, 1)，然而，保持这两个参数可训练所得到的结果更好地以原点为中心。当然，这两个参数不会损害论证，因为它们只是将（10.8）替换为一个略有不同的模型

#dmath($ bb(P) [Y = 1\| w \, tilde(w)] = frac(1, 1 + exp {- beta_0 - beta_1 chevron.l tilde(bold(e)) \( tilde(w) \) \, bold(e) \( w \) chevron.r}) = frac(e^(beta_0), e^(beta_0) + e^(- beta_1 chevron.l tilde(bold(e)) \( tilde(w) \) \, bold(e) \( w \) chevron.r)) \, $)

以及

#dmath($ bb(P) [Y = 0\| w \, tilde(w)] = 1 - frac(e^(beta_0), e^(beta_0) + e^(- beta_1 chevron.l tilde(bold(e)) \( tilde(w) \) \, bold(e) \( w \) chevron.r)) = frac(e^(- beta_0), e^(- beta_0) + e^(beta_1 chevron.l tilde(bold(e)) \( tilde(w) \) \, bold(e) \( w \) chevron.r)) . $)

我们使用梯度下降算法的 nadam 版本拟合该模型，拟合得到的嵌入权重可通过 get\_weights(model) 提取。

图10.2展示了所有词$w in cal(W)$的学习得到的嵌入权重$bold(e) \( w \) in bb(R)^2$。我们将与承保危险相重合的词以红色突出显示，见代码清单10.1第10行。“vehicle”一词位于第一象限，其周围是“pole”“truck”“garage”“car”“traffic”。“vandalism”一词位于第三象限，其周围是“graffito”“window”“pavilion”、城市和公园的名称，以及表示初中的“ms”。最后，“fire”“wind”“lightning”和“hail”位于第一象限和第四象限，靠近“water”；这些词的周围是“bldg”（建筑）、“smoke”“equipment”“alarm”“safety”“power”“library”等。我们得出结论：这些嵌入在保险索赔语境中完全合理。注意，我们已经进行了一些预处理，而嵌入还可通过进一步预处理得到改进，例如，使用了“vandalism”与“vandalize”或“hs”与“high school”。

#fig("10.2", [使用负采样的二维 skip-gram 嵌入；红色为承保危险“vehicle”“fire”“lightning”“wind”“hail”“water”和“vandalism”], [#image("../figures/fig_ch10_10_2.png", width: 76%)])

另一个值得注意的观察是，这些嵌入倾向于围绕原点形成一个圆，见图10.2。这是通过将 W = 142 个不同词嵌入到 b = 2 维空间、使不相似的词彼此最优地排斥而实现的。$square.filled.medium$

=== 10.2.2　全局向量算法

第二种流行的词嵌入方法是 Pennington 等人\[300\] 提出的全局向量（GloVe）方法，我们也可参考 Chaubard 等人\[68\]。GloVe 是一种无监督学习方法，它在所有可用文本上进行词—词聚类（中心词—上下文词对）。假设对所有文本进行分词后得到词$w in cal(W)$。选择一个固定的上下文窗口大小$c in bb(N)$，并定义矩阵

#dmath($ bold(C) = vec(C \( w \, tilde(w) \))_(w \, tilde(w) in cal(W)) med in med bb(N)_0^(W times W) \, $)

其中$C \( w \, tilde(w) \)$统计 w 与$tilde(w)$在所有可用文本中的共现次数，这些文本中词$tilde(w)$在给定窗口大小 c 下作为中心词 w 的上下文词出现。我们注意到，C 是一个对称矩阵，且通常稀疏，因为许多词不会出现在其他词的上下文中（在有限多个文本上）。图10.3展示了例10.2的中心词—上下文词对$\( w \, tilde(w) \)$的共现矩阵 C，该矩阵基于 W = 142 个词和 23’952 个中心词—上下文词对。彩色像素表示数据中出现的词对$C \( w \, tilde(w) \) > 0$，空白区域对应文本中未观察到的词对$C \( w \, tilde(w) \) = 0$。该图确认了中心词—上下文词对的稀疏性；词语按其文本中的出现频率排序。

#fig("10.3", [例10.2的中心词—上下文词对$\( w \, tilde(w) \)$的共现矩阵 C；色标给出观测频率], [#image("../figures/fig_ch10_10_3.png", width: 76%)])

在一项实证分析中，Pennington 等人\[300\] 观察到，需要考虑的关键量是固定上下文词下的比值。也就是说，对于上下文词$tilde(w)$，研究中心词 w 和 v 的一个函数（以右侧存在为前提）。

#dmath($ \( w \, v \, tilde(w) \) med mapsto med F \( w \, v \, tilde(w) \) = frac(C \( w \, tilde(w) \) \/ sum_(tilde(u) in cal(W)) C \( w \, tilde(u) \), C \( v \, tilde(w) \) \/ sum_(tilde(u) in cal(W)) C \( v \, tilde(u) \)) med = med frac(hat(p) \( tilde(w) \| w \), hat(p) \( tilde(w) \| v \)) \, $)

$hat(p)$表示经验概率。一项实证分析表明，这种方法似乎能够很好地判别词的含义，参见 Pennington 等\[300\] 第 3 节。进一步的简化与假设给出如下拟设，详情参见 Pennington 等\[300\]，

#dmath($ log C \( w \, tilde(w) \) med approx med ⟨tilde(bold(e)) \( tilde(w) \) \, bold(e) \( w \)⟩ + tilde(beta)_(tilde(w)) + beta_w \, $)

带有截距$tilde(beta)_(tilde(w)) \, beta_w in bb(R)$。仍然存在一个问题，即由于某些对$\( w \, tilde(w) \)$未被观测到，$log C \( w \, tilde(w) \)$可能并非良定义。因此，Pennington 等\[300\] 提出求解一个加权平方误差损失函数问题，以找到嵌入映射$bold(e) \, tilde(bold(e))$和截距$tilde(beta)_(tilde(w)) \, beta_w in bb(R)$。其目标函数为

#eqn("10.10", $ sum_(w \, tilde(w) in cal(W)) chi \( C \( w \, tilde(w) \) \) (log C \( w \, tilde(w) \) - ⟨tilde(bold(e)) \( tilde(w) \) \, bold(e) \( w \)⟩ - tilde(beta)_(tilde(w)) - beta_w)^2 \, $)

其中权重函数为

#dmath($ x gt.eq 0 med mapsto med chi \( x \) = (frac(x and x_(upright(m a x)), x_(upright(m a x))))^alpha \, $)

对于 x#sub[max]; \> 0 且 α \> 0。Pennington 等\[300\] 指出，该模型对截断点 x#sub[max]; 的依赖较弱，他们建议 x#sub[max]; = 100，并且次线性行为似乎优于线性行为，例如建议选择 α = 3∕4。在这些选择下，通过针对给定数据最小化目标函数 (10.10) 可找到嵌入 e 和$tilde(bold(e))$。注意$lim_(x arrow.b 0) chi \( x \) \( log x \)^2 = 0$。例 10.3（GloVe 词嵌入）。我们给出一个使用 GloVe 嵌入模型的例子，并重新使用例 10.2 的数据；我们也使用与该例完全相同的预处理。我们从 N = 23′952 个中心词-上下文对开始。

第一步，我们统计共现$C \( w \, tilde(w) \)$的数量。实际出现的对仅有 4’972 个，$C \( w \, tilde(w) \) > 0$，这对应于图 10.3 中的颜色。利用这 4’972 个对，我们必须拟合 568 个嵌入权重（对于嵌入维度 b = 2）和 284 个截距$tilde(beta)_(tilde(w)) \, beta_w$，因此总共有 852 个参数。该拟合的结果如图 10.4 所示。

#fig("10.4", [二维 GloVe 嵌入；红色表示承保危险“车辆”、“火灾”、“闪电”、“风”、“冰雹”、“水”和“恶意破坏”], [#image("../figures/fig_ch10_10_4.png", width: 76%)])

图 10.4 的总体情况与图 10.2 相似，例如，“vandalism”被“graffito”“window”“pavilion”、城市和公园的名称、“ms”和“es”所包围；或者“vehicle”被“pole”“traffic”“street”“signal”所包围。然而，原点周围词语的聚类显示了 GloVe 与 word2vec 的负采样之间的一个关键差异。这里的问题在于我们没有足够多的观测。共有 4’972 个出现的中心-上下文对，$C \( w \, tilde(w) \) > 0$。其中 2’396 个对恰好出现一次，$C \( w \, tilde(w) \) = 1$，这几乎是观测的一半，$C \( w \, tilde(w) \) > 0$。GloVe (10.10) 在对数尺度上考虑这些观测，这为恰好出现一次的对提供了$log C \( w \, tilde(w) \) = 0$。假设截距也设为 0，则这些对的加权平方损失可通过设置$tilde(bold(e)) \( tilde(w) \) = 0$或 e(w) = 0 来最小化。这正是我们在图 10.4 中观察到的，因此，成功拟合 GloVe 将需要更多（更频繁的）观测。$square.filled.medium$注 10.4（预训练词嵌入）。在实际应用中，我们依赖预训练词嵌入。对于 GloVe，有可下载的预训练版本。#footnote[https://nlp.stanford.edu/projects/glove/.]这些预训练版本包含 400K 词的词汇表，并且存在嵌入维度 b = 50、100、200、300 的版本。这些 GloVe 已在 Wikipedia 2014 和 Gigaword 5 上训练，提供了大约 6B 个词元。另一个可下载的预训练开源模型是 spaCy。#footnote[https://spacy.io/models/en\#en\_core\_web\_md.]

如果我们在非常特定的场景中工作，预训练嵌入可能会存在问题。例如，Wisconsin LGPIF 数据在索赔描述中包含单词“Lincoln”。现在，Lincoln 是 Wisconsin 的一个县，是 Wisconsin 的 Kewaunee County 的一个镇，是一位前美国总统，有 Lincoln 纪念堂，是一个常见的街道名称，是一个汽车品牌，并且有以此为名的餐馆。在我们的语境中，Lincoln 最常用于指 Lincoln Elementary and Middle Schools。另一方面，在预训练嵌入中，Lincoln 的另一种含义很可能占主导地位，因此该嵌入对于我们的保险问题可能并不合理。

== 10.3　实验：使用词嵌入进行预测建模

本节给出一个将词嵌入技术应用于预测建模场景的例子。该例子基于清单 10.1 中展示的 Wisconsin LGPIF 数据集。我们的目标是根据清单 10.1 第 11 行的索赔描述预测第 10 行的危险类型。我们执行与例 10.2 相同的数据清洗过程。这为我们提供了 W = 1’829 个不同的词，并且所得的（短）索赔描述的最大长度为 T = 9。用零填充后，我们得到 n = 6’031 条由文本给出的索赔描述；我们将填充应用于句子的左端。

#envblock([使用负采样的 Word2vec], [
我们首先采用使用负采样的 word2vec 嵌入技术。我们遵循例 10.2，为了成功嵌入可用词$w in cal(W)$，我们将词表限制为至少使用 20 次的词。这将词表从 1’892 个不同词缩减到 142 个不同词。索赔描述的数量缩减到 5’883，因为 148 条索赔描述不包含这 142 个不同词中的任何词，因此（基于这个缩减后的词表）无法被归为一种危险类型。

在第一次分析中，我们选择嵌入维数 b = 2，这为我们提供了图 10.2 所示的 word2vec 嵌入映射。基于这些嵌入，我们旨在根据索赔描述预测危险类型。我们有 9 种不同的危险类型：Fire、Lightning、Hail、Wind、WaterW、WaterNW、Vehicle、Vandalism 和 Misc。#footnote[WaterW 与天气相关的水索赔有关，WaterNW 与非天气相关的水索赔有关。]因此，我们设计一个具有 9 个不同标签的分类模型，参见第 2.1.4 节。
])

#envblock([程序清单 10.7 基于 word2vec 嵌入进行危险类型预测的 R 代码], [
#align(center)[#image("../figures/fig_ch10_x07.png", width: 100%)]
], listing: true)

危险类型预测的 R 代码见程序清单 10.7。关键部分显示在第 5 行。即嵌入映射$bold(e) \( w \) in bb(R)^b$、$w in cal(W)$用从例 10.2 得到的嵌入权重 wordEmb 初始化，并且这些嵌入权重被声明为不可训练。#footnote[填充产生的零被映射到原点。]然后，这些特征被输入到一个具有两个 FN 层的 FN 网络，两个 FN 层分别有 (q#sub[1];, q#sub[2];) = (20, 15) 个神经元，作为输出激活函数，我们选择 softmax 函数。该模型有 286 个不可训练的嵌入权重，以及 r = (9 ⋅ 2 + 1)20 + (20 + 1)15 + (15 + 1)9 = 839 个可训练参数。

我们使用梯度下降法的 nadam 版本拟合该网络，并在整个数据集的 20% 验证集上执行早停。该网络在几秒内完成拟合，结果展示在图 10.5（左）中。该图显示了预测值与观测值（行对应预测，列对应观测）的混淆矩阵。总体结果看起来相当好，仅难以区分 WaterN 与 WaterNW 索赔。

#fig("10.5", [基于负采样的 word2vec 嵌入进行危险类型预测的混淆矩阵：（左）b = 2 维嵌入；（右）b = 10 维嵌入；各列表示观测值，各行表示预测值], [#image("../figures/fig_ch10_10_5.png", width: 100%)])

在第二项分析中，我们将嵌入维度增加到 b = 10，并执行与上述完全相同的过程。较高的嵌入维度使嵌入映射能够更好地按词义区分词语。然而，我们不应选择过高的 b，因为我们只有 142 个不同的词和 47’904 个中心-上下文对$\( w \, tilde(w) \)$来学习这些嵌入$bold(e) \( w \) in bb(R)^b$。较高的嵌入维度还会增加代码清单 10.7 第 9 行第一个 FN 层中的网络权重数量。这一次，我们需要训练 r = (9 ⋅ 10 + 1)20 + (20 + 1)15 + (15 + 1)9 = 2′279 个参数。结果见图 10.5（右侧）。与二维嵌入相比，我们观察到总体改善。表 10.1 也证实了这一点，该表给出了偏差损失和误分类率。

#tab("10.1", [以偏差损失和误分类率汇总的风险预测结果], [#tablebody[
#table(
  columns: 5,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 2, fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数数量]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[偏差]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[误分类]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[网络]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[word2vec 负采样，b = 2]],
  table.cell(align: left + horizon)[286],
  table.cell(align: left + horizon)[839],
  table.cell(align: left + horizon)[0.1442],
  table.cell(align: left + horizon)[19.9%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[word2vec 负采样，b = 10]],
  table.cell(align: left + horizon)[1’430],
  table.cell(align: left + horizon)[2’279],
  table.cell(align: left + horizon)[0.0912],
  table.cell(align: left + horizon)[13.7%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[使用所有词的 FN GloVe，b = 50]],
  table.cell(align: left + horizon)[91’500],
  table.cell(align: left + horizon)[9’479],
  table.cell(align: left + horizon)[0.0802],
  table.cell(align: left + horizon)[11.7%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[使用所有词的 LSTM GloVe，b = 50]],
  table.cell(align: left + horizon)[91’500],
  table.cell(align: left + horizon)[3’369],
  table.cell(align: left + horizon)[0.0802],
  table.cell(align: left + horizon)[12.1%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[词相似性嵌入，b = 7]],
  table.cell(align: left + horizon)[12’810],
  table.cell(align: left + horizon)[1’739],
  table.cell(align: left + horizon)[0.1396],
  table.cell(align: left + horizon)[21.1%]
)
]])

#envblock([预训练 GloVe 嵌入], [
在下一项分析中，我们使用预训练 GloVe 嵌入，见注 10.4。这使我们能够使用 n = 6′031 条索赔描述中出现的全部 W = 1′892 个词，并且可以对这些索赔全部分类。也就是说，与基于自训练 word2vec 嵌入分类的 5’883 条索赔相比，这里我们可以对更多索赔进行分类。除此之外，所有建模步骤均按上述选择。仅来自预训练 glove.6B.50d 的更高嵌入维度 b = 50 就将网络参数量增加到 r = (9 ⋅ 50 + 1)20 + (20 + 1)15 + (15 + 1)9 = 9′479 个参数；注意，91’500 个嵌入权重并未训练，因为它们来自预训练 GloVe 嵌入。使用带早停的 nadam 优化器可得到图 10.6（lhs）中的结果。使用该预训练 GloVe 嵌入可带来进一步提升，表 10.1 也验证了这一点。使用预训练 GloVe 有两方面作用。一方面，它使我们能够使用索赔描述中的所有词，从而提高预测精度。另一方面，这些嵌入并未针对保险问题进行调整，因为它们是在 Wikipedia 和 Gigaword 文本上训练的。在本例中，前者的优势超过了后者的不足。

#fig("10.6", [使用预训练 GloVe（b = 50）进行危险类型预测的混淆矩阵：FN 网络（lhs）和 LSTM 网络（rhs）；列表示观测值，行表示预测值], [#image("../figures/fig_ch10_10_6.png", width: 90%)])
])

上述所有结果均使用代码清单 10.7 中的 FN 网络。我们作出这一选择，是因为我们的文本最大长度为 T = 9，非常短。一般而言，文本应被理解为时间序列，而 RN 网络是分析这些时间序列的典型选择。因此，我们再次研究预训练 GloVe 嵌入，但使用 LSTM 架构处理文本；LSTM 层参见第 8.3.1 节。

#envblock([代码清单 10.8：使用 LSTM 架构进行危险类型预测的 R 代码], [
#align(center)[#image("../figures/fig_ch10_x08.png", width: 100%)]
], listing: true)

代码清单 10.8 展示了所使用的 LSTM 架构。在第 9 行，我们将变量 return\_sequences 设为 true，这意味着所有中间步骤$bold(z)_t^(\[ 1 \])$（1 ≤ t ≤ T）均输出到第 10 行的时间分布 FN 层；时间分布层参见第 8.2.4 节。该 LSTM 网络具有 r = 4(50 + 1 + 10)10 + (10 + 1)10 + (90 + 1)9 = 3′369 个参数。代码清单 10.8 第 11 行的展平层将 T = 9 个输出$bold(z)_t^(\[ 2 \]) in bb(R)^(q_2)$（1 ≤ t ≤ T，维度为 q#sub[2]; = 10）转换为大小为 Tq#sub[2]; = 90 的向量。该向量随后被输入到第 12 行的输出层。在此阶段，可以通过在展平层与输出层之间设置最大池化层来降低参数维度。

我们使用预训练的 GloVe 嵌入将该 LSTM 架构拟合到数据上。结果见图 10.6（右侧）和表 10.1。我们得到相同的偏差损失，且误分类率略差于 FN 网络情形（使用相同的预训练 GloVe 嵌入）。注意，偏差损失是在估计的分类概率上计算的，而标签由

#dmath($ hat(Y) = hat(Y) \( bold(x) \) = arg max_(k = 1 \, dots.h \, 9) hat(p)_k \( bold(x) \) . $)

因此，估计概率上的改进可能不会完全反映在预测标签上。

#envblock([词（余弦）相似度], [
在最终分析中，我们使用预训练的 GloVe 嵌入$bold(e) \( w \) in bb(R)^50$，但首先尝试降低嵌入维度 b。为此，我们遵循 Lee 等人\[236\] 的做法，并考虑词相似度。我们可以通过考虑词 w 和$w' in cal(W)$的嵌入的标量积来定义它们的相似度

#eqn("10.11", $ upright(s i m)^(\( u \)) \( w \, w' \) = ⟨bold(e) \( w \) \, bold(e) \( w' \)⟩ #h(2em) upright(" 或 ") #h(2em) upright(s i m)^(\( n \)) \( w \, w' \) = frac(⟨bold(e) \( w \) \, bold(e) \( w' \)⟩, parallel bold(e) \( w \) parallel zws_2 parallel bold(e) \( w' \) parallel zws_2) . $)

第一个是无加权版本，第二个是用相应欧几里得范数缩放的归一化版本，从而使相似度度量位于 \[−1, 1\] 内。事实上，后者也称为余弦相似度。为了降低嵌入维度，并且由于我们有一个涉及灾害名称的分类问题，我们可以评估所有使用的词$w in cal(W)$与灾害$h in cal(H) = { mono(f i r e) \, mono(l i g h t n i n g) \, mono(h a i l) \, mono(w i n d) \, mono(w a t e r) \, mono(v e h i c l e) \, mono(v a n d a l i s m) }$的（余弦）相似度。注意，水被进一步划分为与天气相关和非天气相关的索赔，并且还有一个称为 misc 的灾害类型，它汇集了其余所有内容。我们可以在$cal(H)$中选择更多词，以更精确地描述这些水和其他索赔。如果我们仅使用$cal(H)$，则得到一个$b = \| cal(H) \| = 7$维嵌入映射

#eqn("10.12", $ w in cal(W)_0 mapsto bold(e)^(\( a \)) \( w \) = ("sim"^(\( a \)) \( w \, upright("fire") \) \, dots.h \, "sim"^(\( a \)) \( w \, upright("vandalism") \))^top in bb(R)^(b = 7) \, $)

对于 a ∈{u, n}。这为我们给出了每个的预处理特征

#eqn("10.13", $ upright("text") mapsto (bold(e)^(\( a \)) \( w_1 \) \, dots.h \, bold(e)^(\( a \)) \( w_T \))^top in bb(R)^(T times b) . $)

Lee 等人\[236\] 对这些嵌入应用最大池化层，然后将其输入 GAM 分类模型。我们在这里使用不同的方法，直接使用无加权（a = u）文本表示 (10.13) 作为网络的输入，该网络可以是代码清单 10.7 中的 FN 网络类型，或代码清单 10.8 中的 LSTM 类型。如果我们使用 FN 网络类型，则得到表 10.1 最后一行和图 10.7 中的结果。

#fig("10.7", [使用词相似度 (10.12)–(10.13) 且 a = u 进行灾害类型预测的混淆矩阵；列显示观测值，行显示预测值], [#image("../figures/fig_ch10_10_7.png", width: 76%)])
])

将通过嵌入 (10.12) 和 (10.13) 得到的词相似度结果与其他预测结果进行比较，我们得出结论：与直接使用 word2vec 或 GloVe 嵌入相比，这种词相似度方法并不完全具有竞争力。投影 (10.12) 似乎对我们的分类任务区分得不够充分。

== 10.4　实验：深度词表示学习

上述所有示例都依赖于通过执行某种提供词语相似性聚类的无监督学习，将词语$w in cal(W)$嵌入到欧几里得空间$bold(e) \( w \) in bb(R)^b$中。这种方法的优点在于嵌入与回归或分类任务解耦，因而在计算上具有吸引力。此外，一旦学习到合适的嵌入，它就可以用于若干不同任务（遵循迁移学习的思想）。预训练嵌入的缺点在于，该嵌入并非针对当前回归任务。这一点已在注 10.4 中讨论过，其中我们强调某些词语（如 Lincoln）的含义在很大程度上取决于其语境。

近期的 NLP 旨在尽可能少地对文本进行预处理，而是尝试将原始句子直接输入 RN 网络，例如 LSTM 或 GRU 架构。这在计算上要求高得多，因为我们必须同时学习嵌入和网络权重；涉及参数的数量可参见表 10.1。本节虽短，但其目的是给出一个示例，尽管我们的 NLP 数据库相当小；后一种方法通常需要庞大的数据库以及相应的计算能力。Ferrario–Nägelin \[126\] 提供了一个关于电影评论分类的更全面示例。在他们的分析中，他们评估了约 50’000 条电影评论，每条使用 235 至 2’498 个词。他们的分析在 ETH 高性能计算（HPC）基础设施 Euler#footnote[https://scicomp.ethz.ch/wiki/Euler] 上实施，运行时间在 20 至 30 分钟之间，参见 Ferrario–Nägelin \[126\] 的表 8。

由于我们既没有足够的计算能力，也没有足够大的数据来拟合这样的 NLP 应用，我们从初始嵌入权重$bold(e) \( w \) in bb(R)^b$开始进行梯度下降拟合，这些权重来自 word2vec 或 GloVe 嵌入。在梯度下降拟合过程中，我们允许这些权重相对于当前回归任务发生变化。与第 10.3 节相比，这仅需要对 R 代码作少量修改，即唯一需要的修改是将代码清单 10.7 和 10.8 第 5 行中的 FALSE 改为 TRUE。这一改动使我们能够在梯度下降拟合过程中学习适配后的权重。由此得到的分类模型现在非常高维，我们需要仔细评估早停规则，否则模型将（在样本内）过拟合学习数据。

在图 10.8 中，我们给出了与图 10.5 中自训练的 word2vec 嵌入相对应的结果，相应的数值结果见表 10.2。我们观察到，通过让嵌入权重在网络拟合过程中被学习，两种情况下的预测准确率均有所提高，并且对于嵌入维度 b = 2 和 b = 10，我们分别得到 11.6% 和 11.0% 的误分类率，参见表 10.2。

#fig("10.8", [维度 b = 2 和 b = 10 下的混淆矩阵，以及相对于图 10.5 中预训练 word2vec 嵌入的嵌入变化], [#image("../figures/fig_ch10_10_8.png", width: 76%)])

#tab("10.2", [以偏差损失和误分类率汇总的危险率预测结果：预训练嵌入与网络学习嵌入的对比], [#tablebody[
#table(
  columns: 5,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 2, fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数数量]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[偏差]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[误分类]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[不可训练]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[可训练]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[word2vec 负采样，b = 2]],
  table.cell(align: left + horizon)[286],
  table.cell(align: left + horizon)[839],
  table.cell(align: left + horizon)[0.1442],
  table.cell(align: left + horizon)[19.9%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[word2vec 改进嵌入，b = 2]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[1’125],
  table.cell(align: left + horizon)[0.0814],
  table.cell(align: left + horizon)[11.7%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[word2vec 负采样，b = 10]],
  table.cell(align: left + horizon)[1’430],
  table.cell(align: left + horizon)[2’279],
  table.cell(align: left + horizon)[0.0912],
  table.cell(align: left + horizon)[13.7%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[word2vec 改进嵌入，b = 10]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[3’709],
  table.cell(align: left + horizon)[0.0714],
  table.cell(align: left + horizon)[10.5%]
)
]])

图10.8（右侧）展示了嵌入如何从初始（预训练）嵌入 e#super[(0)];(w)（来自 word2vec 负采样）变为学习得到的嵌入$hat(bold(e)) \( w \)$。我们根据(10.11)中定义的无加权相似度度量来衡量这些变化，该度量由下式给出

#eqn("10.14", $ ⟨bold(e)^(\( 0 \)) \( w \) \, hat(bold(e)) \( w \)⟩ . $)

上方水平线是人工设定的阈值，用于识别嵌入发生显著变化的词 w。这些词是‘vandalism’、‘lightning’、‘grafito’、‘fence’、‘hail’、‘freeze’、‘blow’和‘breakage’。因此，这些词获得了不同的嵌入位置/含义，这更有利于我们的分类任务。

对预训练的 GloVe 嵌入也可进行类似分析。由于 GloVe 嵌入并非在保险语境中学习得到，且这些嵌入将被调整以适应保险预测问题，因此我们预期嵌入会有更大变化。此处我们不给出明确分析，因为要进行全面分析，我们需要（远）更多的数据。

我们以一些评述来结束本例。我们再次强调，我们可用的数据极少，并且我们预期对更长的索赔描述会得到（甚至好得多的）结果。特别是，我们的数据不足以区分天气相关的水损索赔与非天气相关的水损索赔，因为索赔描述似乎聚焦于水损索赔本身，而非其原因。下一步，应当使用索赔描述来预测索赔额，或者在其仅基于传统表格特征时改进其预测。这里我们看到了一些潜力，尤其是关于医疗索赔，因为医疗报告可能清楚地表明索赔的严重程度，而且这些报告也可能对康复过程提供一些洞见。因此，我们这个小型示例可能只是让人初步了解（非结构化）文本数据能做到什么。遗憾的是，清单10.1中的 LGPIF 数据并未为索赔额预测给出任何令人满意的结果，原因有若干。首先，数据相当异质，范围从小额索赔到极大额索赔，并且 EDF 的任何成员都难以对该数据进行建模；我们将在第11.3.2节回到异质数据的另一种建模方案。其次，索赔描述的解释力不强，因为它们太短，无法提供更详细的信息。第三，数据仅有5’424起索赔，与我们所试图解决的问题的复杂度相比，这似乎很小。

== 10.5　展望：创建注意力

在文本识别问题中，显然，句子中并非所有单词都具有相同的重要性。在上述示例中，我们已移除停用词，因为它们可能干扰对我们文本的关键理解。移除停用词意味着我们更加关注剩余的单词。RN 网络常常难以为句子的不同部分给出正确的识别。因此，注意力层近来越来越受欢迎。注意力层是网络架构中的特殊模块，允许网络对特征中某些部分的信息赋予更大权重，以强调其重要性。注意力机制由 Bahdanau 等\[21\] 引入。对注意力建模有不同方式，最流行的是所谓的点积注意力，参见 Vaswani 等\[366\]；在精算文献中，我们提及 Kuo–Richman \[231\] 和 Troxler–Schelldorfer \[354\]。

我们首先描述一种简单的注意力机制。考虑一个句子$mono(t e x t) = \( w_1 \, dots.h \, w_T \) in cal(W)_0^T$，它在嵌入映射$bold(e) : cal(W)_0 arrow.r bb(R)^b$下给出嵌入句子。我们选择权重矩阵$U_Q in bb(R)^(b times b)$和截距向量$bold(u)_Q in bb(R)^b$。基于这些选择，对于我们句子中的每个单词 w#sub[t];，我们考虑称为查询的得分，

#eqn("10.15", $ bold(q)_t = tanh (bold(u)_Q + U_Q bold(e) \( w_t \)) med in med \( - 1 \, 1 \)^b . $)

该矩阵收集所有查询。它通过对嵌入句子应用具有 b 个神经元的时间分布 FN 层而得到。

这些查询 q#sub[t]; 用一个所谓的键$bold(k) in bb(R)^b$进行评估，从而得到注意力权重

#eqn("10.16", $ alpha_t = frac(exp ⟨bold(k) \, bold(q)_t⟩, sum_(s = 1)^T exp ⟨bold(k) \, bold(q)_s⟩) med in med \( 0 \, 1 \) #h(2em) upright("对所有 ") 1 lt.eq t lt.eq T . $)

使用这些注意力权重，我们将句子文本编码为

#eqn("10.17", $ mono(t e x t) = \( w_1 \, dots.h \, w_T \) med mapsto med bold(w)^(*) & = & sum_(t = 1)^T alpha_t bold(e) \( w_t \)\
 & = & (bold(e) \( w_1 \) \, dots.h \, bold(e) \( w_T \)) bold(alpha) med in med bb(R)^b . $)

因此，我们为每个句子文本分配一个分类概率向量 α = α(text) ∈ Δ#sub[T];（见第 2.1.4 节、(6.22) 和 (5.69)），它将此句子文本编码为 b 维向量$bold(w)^(*) in bb(R)^b$。该向量随后由网络进一步处理。这种构造称为自注意力机制，因为文本$\( w_1 \, dots.h \, w_T \) in cal(W)_0^T$被用于构造 (10.15) 中的查询；当然，这些查询也可能来自完全不同的来源。在上述设定中，假定嵌入映射$bold(e) : cal(W)_0 arrow.r bb(R)^b$已经指定，我们必须学习以下参数$U_Q in bb(R)^(b times b)$和$bold(u)_Q \, bold(k) in bb(R)^b$。

对这种自注意力机制有若干推广和修改。最常见的是将 (10.17) 中的向量$bold(w)^(*) in bb(R)^b$扩展为矩阵$W^(*) = \( bold(w)_1^(*) \, dots.h \, bold(w)_q^(*) \) in bb(R)^(b times q)$。该矩阵 W#super[∗]; 可解释为具有 q 个神经元$bold(w)_j^(*) in bb(R)^b$，1 ≤ j ≤ q。为此，将键$bold(k) in bb(R)^b$替换为矩阵值键$K = \( bold(k)_1 \, dots.h \, bold(k)_q \) in bb(R)^(b times q)$。这允许计算注意力权重矩阵

#dmath($ A & = & (alpha_(t \, j))_(1 lt.eq t lt.eq T \, 1 lt.eq j lt.eq q) med = med (frac(exp ⟨bold(k)_j \, bold(q)_t⟩, sum_(s = 1)^T exp ⟨bold(k)_j \, bold(q)_s⟩))_(1 lt.eq t lt.eq T \, 1 lt.eq j lt.eq q)\
 & = & thin upright(s o f t m a x) (Q K) med in med \( 0 \, 1 \)^(T times q) \, $)

其中 softmax 函数按列应用。即，注意力权重矩阵 A ∈ (0, 1)#super[T×q]; 的各列（1 ≤ j ≤ q）均被归一化为总权重 1，这等价于 (10.16)。这用于编码句子文本

#eqn("10.18", $ (bold(e) \( w_1 \) \, dots.h \, bold(e) \( w_T \)) in bb(R)^(b times T) med mapsto med W^(*) & = & (bold(e) \( w_1 \) \, dots.h \, bold(e) \( w_T \)) A\
 & = & (sum_(t = 1)^T alpha_(t \, j) bold(e) \( w_t \))_(1 lt.eq j lt.eq q) med in med bb(R)^(b times q) . $)

映射 (10.18) 称为注意力层。下面给出一些说明。

注 10.5。

#bullist((
[
编码(10.18)给出了(10.17)的一种自然多维扩展。关键部分是注意力权重 α#sub[j]; ∈ Δ#sub[T];，它们对不同的词 (w#sub[t];)#sub[1≤t≤T]; 进行加权。在多维情形下，我们（沿不同方向）多次执行这种加权机制，从而能够从句子中提取不同特征。相比之下，在(10.17)中我们只执行一次。这类似于从一个神经元到一个由 q 个神经元组成的层。
],
[
上述结构使用自注意力机制，因为查询涉及词本身，并且权重矩阵$U_Q in bb(R)^(b times b)$和截距向量$bold(u)_Q in bb(R)^b$通过梯度下降学习。关于键$K in bb(R)^(b times q)$，人们通常选择另一种自注意力机制，即选择一个（非线性）函数 K = K(w#sub[1];, …, w#sub[T];) 来推断最优键。
],
[
这些注意力层也是 transformer 模型的构建模块。Transformer 模型使用维度为$W^(*) in bb(R)^(b times T)$的注意力层(10.18)和跳跃连接来变换输入
#eqn("10.19", $ W = (bold(e) \( w_1 \) \, dots.h \, bold(e) \( w_T \)) in bb(R)^(b times T) med mapsto med frac(W + W^(*), 2) in bb(R)^(b times T) . $)
堆叠多个这样的层(10.19)，通过为当前预测任务对特征 W 中的重要信息进行加权，从而变换原始输入 W。与 LSTM 层相比，这不再顺序筛选文本，而是直接作用于文本中似乎重要的部分。
],
[
注意力机制应用于一个呈现句子数值编码的矩阵。Kuo–Richman \[231\] 提出将该注意力机制更一般地应用于分类特征分量。假设我们有 T 个分类特征分量 x#sub[1];, …, x#sub[T];，将它们嵌入到 b 维欧氏空间后，我们得到一个表示，见(7.31)。自然地，现在可以通过对这个嵌入的各个分量施加不同的注意力来进一步处理它，具体使用注意力层(10.18)；或者我们可以使用 transformer 层(10.19)。
]
,))

例10.6。我们重新审视第10.3节的危险类型预测示例。我们选择 b = 10 的 word2vec 嵌入（使用负采样）和表10.1中预训练的 GloVe 嵌入。然后，通过使用单个注意力神经元对嵌入应用注意力机制(10.15)–(10.17)，对这些嵌入进行进一步处理。代码清单10.9给出了相应实现。第9行是查询(10.15)，第10–13行是键和注意力权重(10.16)，第15行是编码(10.17)。随后我们通过深度 d = 2 的 FN 网络处理这些编码，并使用 softmax 输出激活得到分类概率。注意，在代码清单10.9第5行，我们将学习到的词嵌入 e(w) 保持为不可训练。

#envblock([代码清单10.9 使用 q = 1 的注意力层进行危险类型预测的 R 代码], [
#align(center)[#image("../figures/fig_ch10_x09.png", width: 100%)]
], listing: true)

表10.3给出了结果，图10.9展示了混淆矩阵。我们得出结论：结果相当相似，这种注意力机制在这里似乎效果很好，而且参数更少。$square.filled.medium$

#fig("10.9", [危险类型预测的混淆矩阵：（左）在 b = 10 的 word2vec 嵌入上使用注意力层，（右）在 b = 50 的预训练 GloVe 嵌入上使用注意力层；各列表示观测值，各行表示预测值], [#image("../figures/fig_ch10_10_9.png", width: 100%)])

#tab("10.3", [以偏差损失和误分类率汇总的危险预测结果], [#tablebody[
#table(
  columns: 5,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 2, fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数数量]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[偏差]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[误分类]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[网络]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[word2vec 负采样，b = 10]],
  table.cell(align: left + horizon)[1’430],
  table.cell(align: left + horizon)[2’279],
  table.cell(align: left + horizon)[0.0912],
  table.cell(align: left + horizon)[13.7%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[word2vec 注意力，b = 10]],
  table.cell(align: left + horizon)[1’430],
  table.cell(align: left + horizon)[799],
  table.cell(align: left + horizon)[0.0784],
  table.cell(align: left + horizon)[12.0%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[FN GloVe 使用所有词，b = 50]],
  table.cell(align: left + horizon)[91’500],
  table.cell(align: left + horizon)[9’479],
  table.cell(align: left + horizon)[0.0802],
  table.cell(align: left + horizon)[11.7%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[GloVe 注意力，b = 50]],
  table.cell(align: left + horizon)[91’500],
  table.cell(align: left + horizon)[4’079],
  table.cell(align: left + horizon)[0.0824],
  table.cell(align: left + horizon)[12.6%]
)
]])
