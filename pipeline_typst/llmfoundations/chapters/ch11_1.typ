#import "../template.typ": *

= 推断

预训练并微调 LLM 后，便可将其应用于新数据的预测。该过程称为推断：LLM 计算给定输入下可能输出的概率，并选择概率最大的输出。推断问题一般表示为

$ hat(bold(y)) &= op("argmax")_(bold(y)) op("Pr") (bold(y)|bold(x)), $ <eq:llm-argmax-base>

其中 $bold(x)$ 是输入序列，$bold(y)$ 是可能的输出序列，$hat(bold(y))$ 是最佳输出序列。

这也许是 NLP 中广泛使用的公式之一，可追溯到基于概率模型的语音识别和机器翻译系统早期。虽然在某些应用中（如用很小语言模型预测单个词元），求解该优化问题似乎微不足道，但大多数情况下计算挑战来自计算 $op("Pr") (bold(y)|bold(x))$ 和执行 $op("argmax")$ 操作两方面。因此本章要处理的问题是：1) 给定训练好的 LLM 高效计算预测概率；2) 为 $hat(bold(y))$ 设计高效近似搜索。

从高层次看，这些是人工智能中的基本问题，已得到广泛研究，因此许多成熟技术可直接应用；例如可用贪心搜索实现高效推断系统。另一方面，也可考虑模型特定优化（如 Transformer 的高效注意力模型）进一步提升效率。但在许多实际应用中，仍需仔细组合各种技术在准确性与效率间权衡。

推断问题在 LLM 中的重要性还在于许多应用场景需处理极长序列。近期研究发现，推断时加入额外提示和上下文信息（如长思维链提示）可显著提升 LLM 性能。这提供了扩展 LLM 的新途径：通过增加推断时计算可获得更好结果。例如通过推断时缩放，#cite(<openai:2024learning>, form: "prose") 的 o1 与 #cite(<deepseek:2025r1>, form: "prose") 的 R1 系统在复杂推理和编程任务上表现出色，这反过来促使 NLP 领域更关注高效推断问题。

本章介绍 LLM 推断的基本概念与算法，包括预填充-解码框架、搜索（解码）算法和推断性能评估指标；然后介绍提高 LLM 推断效率的方法，涵盖加速系统和压缩模型的一组技术；最后讨论推断时缩放——它被视为推断优化的重要应用。

== 预填充与解码

本节介绍预填充-解码框架，这是描述和实现 LLM 推断最常见的方法。先介绍记号与背景知识，再说明框架细节，如 LLM 推断的解码算法。

=== 预备知识

虽然本书已多次描述 LLM，这里先简要定义记号，便于后续讨论并使本章自包含。

#table(
  columns: 3,
  align: (right, left, left,),
  [$bold(x)$：], [输入词元序列，可视为“提示”，包含指令、用户输入及任何拟输入 LLM 的额外上下文。$bold(x)$ 包含 $m+1$ 个词元，记为 $x_(0)dots.c x_(m)$，其中 $x_(0)$ 是起始符号 $chevron.l upright("SOS") chevron.r$。],
  [$bold(y)$：], [输出词元序列，也称对输入的响应。$bold(y)$ 包含 $n$ 个词元，记为 $y_(1)dots.c y_(n)$。],
  [$bold(y)_(<i)$：], [位置 $i$ 之前的输出词元，即 $bold(y)_(<i) = y_(1)dots.c y_(i-1)$。],
  [$op("Pr") (bold(y)|bold(x))$：], [使用 LLM 给定 $bold(x)$ 生成 $bold(y)$ 的概率。若 LLM 参数为 $theta$，可写为 $op("Pr")_(theta) (bold(y)|bold(x))$。],
  [$[bold(x),bold(y)]$：], [$bold(x)$ 与 $bold(y)$ 拼接的词元序列，即 $[bold(x),bold(y)] = x_(0) dots.c x_(m) y_(1) dots.c y_(n)$。有时用 $upright("seq")_(bold(x),bold(y))$ 表示 $[bold(x),bold(y)]$。],
  [$op("Pr") ([bold(x),bold(y)])$：], [使用 LLM 生成词元序列 $[bold(x),bold(y)]$ 的概率。],
)

如@eq:llm-argmax-base 所述，LLM 推断的目标是最大化 $op("Pr") (bold(y)|bold(x))$。条件概率建模在 NLP 中常见，乍看似乎是序列到序列建模问题（用编码器-解码器模型将一个序列转换为另一个），但这里讨论的不是序列到序列问题或编码器-解码器架构，而是如前面章节所述可用仅解码器模型解决。为此可将对数尺度概率 $log op("Pr") (bold(y)|bold(x))$ 解释为 $log op("Pr") ([bold(x),bold(y)])$ 与 $log op("Pr") (bold(x))$ 之差：

$ log op("Pr") (bold(y)|bold(x)) &= log op("Pr") ([bold(x),bold(y)]) - log op("Pr") (bold(x)), $

其中 $log op("Pr") ([bold(x),bold(y)])$ 和 $log op("Pr") (bold(x))$ 可分别在序列 $[bold(x),bold(y)]$ 和 $bold(x)$ 上运行 LLM 获得。例如可用链式法则计算生成 $bold(x)$ 的概率：

$ log op("Pr") (bold(x)) &= log op("Pr") (x_(0)dots.c x_(m)) \
  &= log [ op("Pr") (x_(0)) op("Pr") (x_(1)|x_(0)) dots.c op("Pr") (x_(m)|x_(0)dots.c x_(m-1)) ] \
  &= underbrace(log op("Pr") (x_(0)), =0) + sum_(j=1)^(m) log op("Pr") (x_(j)|bold(x)_(<j)) \
  &= sum_(j=1)^(m) log op("Pr") (x_(j)|bold(x)_(<j)). $

换言之，计算 $bold(x)$ 每个位置上的词元预测对数概率并对所有对数概率求和。注意由于 $x_(0)$ 是预定义起始符号，这里省略其贡献。

然而在常见 LLM 实现中，无需计算输入序列的对数概率，而是用 LLM 直接按下式计算输出序列的对数概率：

$ log op("Pr") (bold(y)|bold(x)) &= sum_(i=1)^(n) log op("Pr") (y_(i)|bold(x),bold(y)_(<i)), $ <eq:llm-log-prob-y-x-sum>

其中 $bold(x)$ 与 $bold(y)_(<i)$ 共同构成预测 $y_(i)$ 的上下文。按文献常见记号，将 $op("Pr") (y_(i)|bold(x),bold(y)_(<i))$ 作为 $op("Pr") (y_(i)|[bold(x),bold(y)_(<i)])$ 的简写。

现在处理@eq:llm-argmax-base 描述的推断问题有两个子问题：

- *模型计算*：建模 $op("Pr") (y_(i)|bold(x),bold(y)_(<i))$ 并高效计算。
- *搜索*：就 $log op("Pr") (bold(y)|bold(x))$ 寻找最优（或次优）输出序列。

第二个子问题是 NLP 中的经典问题。第 @sec:llm-decoding-algorithms 节将展示有若干成熟算法可高效搜索可能输出序列空间。第一个子问题需要语言模型给出给定上下文词元序列时词表 $V$ 上的分布，可通过训练 Transformer 解码器实现：

$ op("Pr") (dot.op|bold(x),bold(y)_(<i)) &= op("Softmax") (bold(H) bold(W)^(o))_(m+i) \
  bold(H) &= upright("Dec") ([bold(x),bold(y)_(<i)]). $ <eq:llm-token-predic-prob-softmax>

这里 $upright("Dec") (dot.op)$ 产生表示序列，每个表示对应输入序列的一个位置。因此输入 $[bold(x),bold(y)_(<i)]$ 时，$bold(H)$ 是 $i' times d$ 矩阵，$d$ 是每个表示的维度，$i' = m+i$ 是上下文词元数。随后可用 Softmax 层将这些表示转换为词元分布。$bold(W)^(o) in bb(R)^(d times |V|)$ 是 Softmax 层的线性映射矩阵，$bold(H) bold(W)^(o)$ 将 $bold(H)$ 中 $d$ 维表示变换为 $|V|$ 维表示；下标 $m+i$ 表示 Softmax 仅作用于位置 $m+i$ 的表示。@fig:llm-transformer-decoder-achitecture 展示了该架构。

#figure(
  image("../images/figure-llm-decoder.svg", width: 100%),
  caption: [LLM 的仅解码器架构。解码器由嵌入层和堆叠的 Transformer 层组成；在每个 Transformer 层中，输入先经过自注意力模块再经过 FFN。解码器输出为表示序列，作为 Softmax 层输入， Softmax 层为每个位置生成词元分布。],
) <fig:llm-transformer-decoder-achitecture>

$upright("Dec") (dot.op)$ 是由嵌入网络和若干堆叠自注意力与 FFN 网络组成的 Transformer 解码网络。这里不详细介绍 Transformer，读者可从文献轻松学习；但值得指出推断困难部分来自 Transformer 中的自注意力机制。回顾一般单头自注意力形式：

$ op("Att")_(upright("qkv")) (bold(q)_(i'),bold(K),bold(V)) &= op("Softmax") (frac(bold(q)_(i') bold(K)^(top), sqrt(d))) bold(V), $ <eq:llm-single-head-qkv-attention>

其中 $bold(q)_(i') in bb(R)^(d)$ 是位置 $i'$（即 $y_(i)$ 的位置）的查询，$bold(K)$ 和 $bold(V) in bb(R)^(i' times d)$ 是截至 $i'$ 的键和值。

推断每一步调用自注意力函数 $op("Att")_(upright("qkv")) (dot.op)$，随后经 FFN 生成融合当前词元及其左侧上下文信息的 $d$ 维表示。该过程在 $L$ 层自注意力与 FFN 中重复，形成 Transformer 层堆叠，第 $L$ 层输出即最终表示。

每次模型让位置 $i'$ 关注所有先前位置，产生 $2 i'$ 次向量乘积（$bold(q)_(i') bold(K)^(top)$ 乘 $i'$ 次，$op("Softmax") (frac(bold(q)_(i') bold(K)^(top), sqrt(d)))$ 与 $bold(V)$ 相乘 $i'$ 次）。因此生成长度为 $upright("len")$ 的序列时，自注意力网络时间复杂度为 $O(L times d times upright("len")^(2))$。显然由于对序列长度的二次复杂度，该模型长序列推断较慢；因此许多 Transformer 改进和替代模型关注比二次复杂度更快的高效方法，如稀疏注意力机制和线性时间模型。高效 Transformer 的详细讨论见前面章节，本节关注标准 Transformer 架构。

注意自注意力中某层的查询、键、值都是同一输入（即前一层输出）的线性映射。一旦生成新的键值对，它会在后续推断步骤中反复使用。与其在推断时重新生成这些键值对，更理想的是将它们存储在称为*键值缓存*或 *KV 缓存*的结构中。因此 $(bold(K),bold(V))$ 可自然视为 KV 缓存，更新如下：

$ bold(K) &= upright("Append") (bold(K), bold(k)_(i')), $ <eq:kv-cache-update-k>
$ bold(V) &= upright("Append") (bold(V), bold(v)_(i')), $ <eq:kv-cache-update-v>

其中 $(bold(k)_(i'), bold(v)_(i'))$ 是位置 $i'$ 新生成的键值对，$upright("Append") (bold(a),bold(b))$ 表示将行向量 $bold(b)$ 追加到矩阵 $bold(a)$。@fig:kv-cache-llm 展示了 Transformer 解码器如何使用 KV 缓存工作。

#figure(
  image("../images/figure-llm-kv-cache.svg", width: 100%),
  caption: [KV 缓存示意图。在某个位置更新 KV 缓存，执行注意力操作，然后移动到下一位置重复该过程。],
) <fig:kv-cache-llm>

最后，计算 $log op("Pr") (bold(y)|bold(x))$ 的过程总结如下：

+ 将 $bold(x)$ 与 $bold(y)$ 拼接为序列 $[bold(x),bold(y)]$，对该序列的每个位置 $i'$ 执行以下步骤。
+ 计算位置 $i'$ 词元的嵌入，将所得嵌入作为初始表示输入 Transformer 层堆叠。
    + 在每个 Transformer 层中，输入表示先经过自注意力网络再经过 FFN。在自注意力网络中，输入表示被变换为 $bold(q)_(i')$、$bold(k)_(i')$ 和 $bold(v)_(i')$；然后用 $bold(k)_(i')$ 和 $bold(v)_(i')$ 更新 KV 缓存 $(bold(K),bold(V))$（见@eq:kv-cache-update-k 至 @eq:kv-cache-update-v）；随后通过让 $bold(q)_(i')$ 关注 $(bold(K),bold(V))$ 计算注意力输出（见@eq:llm-single-head-qkv-attention）。
    + 若 $i' > m$（即 $i = i' - m >= 1$），取 Transformer 堆叠输出并通过 Softmax 层计算词元预测概率 $op("Pr") (y_(i)|bold(x),bold(y)_(<i))$（见@eq:llm-token-predic-prob-softmax）。
+ 到达序列末尾时，对 $i in [1,n]$ 将 $log op("Pr") (y_(i)|bold(x),bold(y)_(<i))$ 求和得到 $log op("Pr") (bold(y)|bold(x))$（见@eq:llm-log-prob-y-x-sum）。

=== 两阶段框架 <sec:llm-inference-prefilling-and-decoding>

如前所述，语言建模是标准自回归过程，每次在先前词元条件下生成一个词元。对 Transformer 而言，这要求模型维护存储过去表示的 KV 缓存，并让新生成的表示关注该 KV 缓存。从 KV 缓存计算角度看，LLM 推断自然分为两个阶段：

- *预填充*。预填充阶段为输入序列 $bold(x)$ 初始化 KV 缓存，之所以称为预填充，是因为模型在真正开始词元生成前准备并存储输入中每个词元的键值对。LLM 中预填充过程可表示为

$ upright("cache") &= upright("Dec")_(upright("kv")) (bold(x)), $ <eq:prefilling-kv-cache>

其中 $upright("Dec")_(upright("kv")) (dot.op)$ 是解码网络（与 $upright("Dec") (dot.op)$ 相同），但返回自注意力中的 KV 缓存而非输出表示。$upright("cache")$ 是一个列表：

$ upright("cache") &= brace.l upright("cache")^(1),dots.c,upright("cache")^(L)brace.r, $

其中 $upright("cache")^(l)$ 表示第 $l$ 层的键值对。
- *解码*。解码阶段基于 KV 缓存继续生成词元，如@fig:kv-cache-llm 所示。新词元输入解码器时，我们在每层通过加入新键值对更新 KV 缓存，更新后的缓存随后用于自注意力计算；当满足某停止准则（如生成结束符号）时停止生成。解码目标是找到最佳预测序列：

$ hat(bold(y)) &= op("argmax")_(bold(y)) op("Pr") (bold(y)|upright("cache")). $ <eq:llm-argmax-kv-cache>

虽然概率模型仍以 $bold(x)$ 为条件，但解码过程在由 $bold(x)$ 计算的 KV 缓存上操作，因此用 $op("Pr") (bold(y)|upright("cache"))$ 替代 $op("Pr") (bold(y)|bold(x))$ 以强调对 KV 缓存的依赖。

预填充与解码过程如@fig:prefilling-and-decoding 所示。注意两过程共享相同底层自回归模型，但如@tab:prefilling-vs-decoding 所示，它们在若干方面不同，导致实践中实现差异很大。

本质上，虽然预填充仍基于自回归词元预测，但可视为编码过程，因为目标不是生成词元，而是为解码阶段后续步骤构建上下文表示（即 KV 缓存）。在这个意义上，它与 BERT 等基于编码器的模型有些相似，将输入序列编码为上下文化词元表示序列；但与 BERT 生成双向序列表示不同，预填充基于标准语言建模任务，因而单向。注意由于整个序列 $bold(x)$ 一次性输入模型，所有查询可打包在一起，自注意力操作在 $bold(x)$ 上并行执行。令 $bold(Q)$ 为打包为一个矩阵的查询，预填充中的自注意力模型可定义为

$ op("Att")_(upright("qkv")) (bold(Q),bold(K),bold(V)) &= op("Softmax") (frac(bold(Q) bold(K)^(top), sqrt(d)) + bold("Mask")) bold(V), $ <eq:llm-prefilling-qkv-attention>

#figure(
  image("../images/figure-filling-and-decoding.svg", width: 100%),
  caption: [预填充与解码过程示意图。预填充中整个输入序列一起处理并填充 KV 缓存；解码中 LLM 基于预填充的 KV 缓存逐步生成输出序列。],
) <fig:prefilling-and-decoding>

其中 $bold(Q), bold(K), bold(V) in bb(R)^((m+1) times d)$。$bold("Mask") in bb(R)^((m+1) times (m+1))$ 是保证每个词元只关注自身及序列中前面词元的掩码，通过将对应未来词元的掩码值设为很大负数表示：例如对查询 $bold(q)_(i)$ 和键 $bold(k)_(j)$，若 $i < j$ 则将条目 $(i,j)$ 设为 $-infinity$。一次自注意力计算处理序列的一个优点是可更好利用现代 GPU 并行计算能力，从而加速预填充。一般而言，预填充过程被视为计算受限（compute-bound），因为将多个计算操作合并为一次操作减少了数据传输次数，性能瓶颈通常来自计算能力而非内存带宽。

解码是标准的从左到右文本生成过程：基于 KV 缓存自回归地每次预测一个词元来生成词元序列。每个新生成词元需关注所有先前词元，遵循@eq:llm-single-head-qkv-attention。因此解码过程由于频繁访问 KV 缓存而是内存受限（memory-bound）的；生成词元越多，解码成本显著增长。多数情况下解码比预填充计算开销更大。注意这不仅因为解码中 LLM 逐个生成词元并反复更新 KV 缓存；如下一小节所示，解码时可能需探索多个不同词元序列，使问题更复杂且成本进一步增加。

#figure(
  table(
    columns: 3,
    align: (right, left, left,),
    [], [预填充], [解码],
    [目标], [建立初始上下文 $bold(x)$。], [在初始输入后继续生成词元 $bold(y)$。],
    [词元可见性], [$bold(x)$ 中词元一次性给出。], [$bold(y)$ 中词元顺序生成，即预测一个词元依赖先前生成词元。],
    [上下文使用], [构建输入上下文或编码表示。], [使用缓存的键值对（来自预填充）生成后续词元。],
    [资源限制], [计算受限], [内存受限],
    [计算成本], [高], [很高],
  ),
  caption: [预填充与解码对比。],
  kind: table,
) <tab:prefilling-vs-decoding>

=== 解码算法 <sec:llm-decoding-algorithms>

到目前为止，LLM 推断讨论主要集中在模型计算问题，即如何计算 $op("Pr") (bold(y)|bold(x))$。现在转向搜索问题：给定 LLM $op("Pr") (bold(y)|bold(x))$，如何在给定输入序列 $bold(x)$ 时高效生成高质量输出序列 $hat(bold(y))$？朴素地可考虑所有输出序列，计算每个的预测概率，然后选概率最高者。该方法可保证全局最优，但直接穷举搜索对 LLM 不可行，因为可能输出序列数随 $bold(y)$ 长度指数增长。

实践中常用各种启发式搜索算法（如贪心搜索和基于采样的搜索）近似求解，每种方法都在搜索质量与计算效率之间权衡。因此搜索问题成为探索与利用之间的平衡：目标是在不探索整个空间的情况下找到能产生高质量输出的高效策略。

在更详细讨论这些方法之前，先非形式化定义搜索空间及其表示。LLM 推断中，将假设定义为输入输出序列的元组；由于推断期间 $bold(x)$ 固定，可简单将每个假设视为输出序列。搜索空间记为 $cal(Y)$，是模型可生成的所有可能假设（即输出序列）的集合，LLM 推断的搜索问题可重新表述为

$ hat(bold(y)) &= op("argmax")_(bold(y) in {cal(Y)}) op("Pr") (bold(y)|bold(x)). $ <eq:llm-general-decoding-objective>

在 NLP 中，$cal(Y)$ 通常表示为树数据结构以便搜索。@fig:llm-decoding-search-tree 展示了小词表产生的搜索树示例。该例中节点表示可被许多序列共享的前缀序列；搜索从树根开始，树根可视为所有可生成序列的起点#footnote[这里由于 LLM 预测基于 $bold(x)$，可将根视为 $bold(x)$ 的表示。]。每个子节点通过向序列添加词表中的一个词元扩展父节点前缀，并附带给定前缀下预测该词元的概率。该过程持续进行，每个节点进一步分支为额外子节点，每个表示用另一个词元扩展序列的新可能。搜索树因此向更深更宽增长，表示随追加词元而指数增长的潜在序列数。这种结构使我们能高效遍历可能序列，用从根到该节点路径上累积的对数概率评估每个序列。例如@fig:llm-decoding-search-tree 中从根到节点 17 的路径对应输出序列“_Cats are playful._”，预测对数概率 $log op("Pr") (bold(y)|bold(x))$ 是该路径上所有节点对数概率之和。

#figure(
  image("../images/figure-search-tree.svg", width: 100%),
  caption: [解码搜索树。每个节点通过考虑所有可能词元扩展树，每个词元通向表示文本潜在延续的新节点。这里高亮了经过节点 0、3、9、11 和 17 的路径，该路径表示输出序列“_cats are playful._”，其对数概率可通过累加这些节点的对数概率计算。],
) <fig:llm-decoding-search-tree>

一般而言，搜索树按层组织，每层包含同一深度的所有节点，因此可视为逐层扩展，每层对应一个解码步骤。随着搜索进行，新词元追加到这些序列，逐步扩展它们。

令 $Y_(i)$ 为 LLM 在第 $i$ 步生成的序列集合。$Y_(i)$ 可通过用词表 $V$ 中所有可能下一词元扩展 $Y_(i-1)$ 中每个序列得到，递归形式为

$ Y_(i) &= Y_(i-1) times V, $

其中 $Y_(i-1) times V$ 表示 $Y_(i-1)$ 与 $V$ 的笛卡尔积（即 $Y_(i-1)$ 中每个序列与 $V$ 中每个词元拼接）。注意若 $Y_(i-1)$ 中某序列已完成（如以 $chevron.l upright("EOS") chevron.r$ 词元结尾），则不再扩展。令 $Psi (Y_(i))$ 为 $Y_(i)$ 中所有完整序列的集合，则搜索空间可表示为

$ cal(Y) &= Psi (Y_(1)) union.big Psi (Y_(2)) union.big dots.c union.big Psi (Y_(n_(upright("max")))), $

其中 $n_(upright("max"))$ 是序列最大长度。

大多数解码算法遵循这种逐层搜索过程。然而 $cal(Y)$ 包含指数级大量序列，直接在如此巨大空间中搜索计算上不可行，因此实际解码算法常依赖剪枝搜索空间、避免探索低质量序列的策略。例如每个解码步骤中 $Y_(i)$ 可如下获得：

$ Y_(i) &= upright("Prune") (Y_(i-1) times V), $

其中 $upright("Prune") (dot.op)$ 是选择性移除不太可能产生高质量结果的序列的函数。一般期望 $|Y_(i)| ≪ |Y_(i-1)| dot.op |V|$，从而每步可大幅减少考虑的序列数，确保计算负载不随序列长度指数增长。

接下来介绍这些解码算法：有些已在序列到序列模型中讨论过，另一些在 LLM 中更常用。

==== 贪心解码

贪心搜索（或贪心解码）是 NLP 中使用最广泛的解码方法之一，尤其在机器翻译等文本生成任务中。其思想很简单：生成每一步选择预测概率最高的下一词元。对每个序列 $bold(y) = y_(1)dots.c y_(i) in Y_(i-1) times V$，可用 $log op("Pr") (bold(y)|bold(x))$ 评估。该对数概率可容易地计算：

$ log op("Pr") (bold(y)|bold(x)) &= log op("Pr") (y_(1)dots.c y_(i)|bold(x)) \
  &= underbrace(log op("Pr") (bold(y)_(<i)|bold(x)), "已累加到父节点") + underbrace(log op("Pr") (y_(i)|bold(x),bold(y)_(<i)), "当前节点新计算"), $

这里第一项是从根到父节点路径的对数概率之和，已在前面的解码步骤计算；第 $i$ 步只需计算第二项，即 LLM 产生的标准词元预测对数概率。

第 $i$ 步的“最佳”词元选为

$ y_(i)^(upright("top") 1) &= op("argmax")_(y_(i) in V) log op("Pr") (y_(1)dots.c y_(i)|bold(x)) \
  &= op("argmax")_(y_(i) in V) [ underbrace(log op("Pr") (bold(y)_(<i)|bold(x)), "关于 y_(i) 固定") + log op("Pr") (y_(i)|bold(x),bold(y)_(<i)) ] \
  &= op("argmax")_(y_(i) in V) log op("Pr") (y_(i)|bold(x),bold(y)_(<i)). $

因此到第 $i$ 步生成的“最佳”序列为

$ bold(y)^(upright("top") 1) &= y_(1)dots.c y_(i-1) y_(i)^(upright("top") 1). $

最后，$Y_(i)$ 只包含该序列：

$ Y_(i) &= brace.l bold(y)^(upright("top") 1)brace.r. $

@fig:llm-decoding-methods (a) 展示了解码一步中的贪心选择。贪心搜索计算高效且实现简单，其主要缺点在于次优性——高质量序列可能在解码早期被剪掉。因此贪心搜索适合要求速度和简单的任务；对需要更好搜索结果的任务，束搜索等同时探索多条潜在路径的替代策略更可取。

#figure(
  image("../images/figure-decoding-methods-one-step.svg", width: 100%),
  caption: [贪心解码、束解码、top-$k$ 解码和 top-$p$ 解码方法（一个解码步骤中）的示意图。],
) <fig:llm-decoding-methods>

==== 束解码

束搜索（或束解码）是贪心搜索的自然扩展。束搜索不在每步只保留单个最可能序列，而是维护固定数量的最佳候选序列，称为“束宽”$K$。@fig:llm-decoding-methods (b) 给出了示意。

与只扩展一个父节点的贪心搜索不同，束搜索考虑 $Y_(i-1)$ 中所有 $K$ 个序列的扩展。第 $i$ 步，通过计算集合 $Y_(i-1) times V$ 的完整序列对数概率来评估所有可能延续，然后选择累积概率最高的 top $K$ 序列构成 $Y_(i)$：

$ Y_(i) &= brace.l bold(y)^(upright("top") 1),dots.c,bold(y)^(upright("top") K)brace.r \
  &= upright("argTopK")_(bold(y) in Y_(i-1) times V) log op("Pr") (bold(y)|bold(x)), $ <eq:llm-beam-search-k-best>

其中 $upright("argTopK")$ 对所有被评估序列的概率排序并返回 top $K$ 候选。调整束宽 $K$ 可平衡搜索效率与准确性：更大束探索更广搜索空间，但性能增益往往递减。实际 LLM 推断中，较小束宽（如 $K=2$ 到 $K=5$）通常足以实现高质量生成。注意虽然束搜索历史上在机器翻译等序列生成任务中扮演重要角色，现在开放式 LLM 文本生成更常用基于采样的解码方法，因为能产生更多样灵活的输出。

==== 基于采样的解码

贪心和束搜索都产生确定性输出：给定 LLM，每次处理相同输入时输出总是相同。确定性确保在需要一致结果的应用（如正式文档生成，变化输出可能导致混淆或错误）中的可预测性和可靠性；但这些方法的一个缺点是缺乏多样性和灵活性。例如在故事生成或对话智能体等创造性任务中，确定性系统生成的通用或重复输出往往不够吸引人。

为给 LLM 输出引入变化，可使用基于采样的解码方法，常用方法有两种。

- *Top-$k$ 采样*。在生成过程每步从最可能的 top-$k$ 候选词元中选择下一词元~@fan-etal:2018hierarchical。令 $overline(V)_(i)$ 为 top-$k$ 采样的选择池，定义为

$ overline(V)_(i) &= brace.l y_(i)^(upright("top") 1),dots.c,y_(i)^(upright("top") k)brace.r, $

其中 $brace.l y_(i)^(upright("top") 1),dots.c,y_(i)^(upright("top") k)brace.r$ 是根据预测概率选出的 top-$k$ 词元（见@eq:llm-beam-search-k-best）。确定选择池后，在 $overline(V)_(i)$ 上重新归一化概率分布，一种最简单方式是重新归一化其概率：

$ overline(op("Pr")) (y_(i)|bold(x),bold(y)_(<i)) &= frac(op("Pr") (y_(i)|bold(x),bold(y)_(<i)), sum_(y_(j) in overline(V)_(i)) op("Pr") (y_(j)|bold(x),bold(y)_(<i))). $ <eq:llm-topk-sampling-renormalization>

也可用 Softmax 函数计算分布：

$ overline(op("Pr")) (y_(i)|bold(x),bold(y)_(<i)) &= frac(exp (u_(y_(i))), sum_(y_(j) in overline(V)_(i)) exp (u_(y_(j)))), $

其中 $u_(y_(i))$ 是词元 $y_(i)$ 的 logit。然后从该分布采样词元 $overline(y)_(i)$：

$ overline(y)_(i) &tilde.op overline(op("Pr")) (y_(i)|bold(x),bold(y)_(<i)). $

相应序列为 $overline(bold(y)) = y_(1)dots.c y_(i-1) overline(y)_(i)$，$Y_(i)$ 为

$ Y_(i) &= brace.l overline(bold(y))brace.r. $ <eq:llm-topk-sampling-yi-final>
- *Top-$p$ 采样*。该方法也称*核采样*，流程与 top-$k$ 采样类似，但不从固定大小候选池抽取，而是从累积概率超过预定义阈值 $p$ 的最小词元集合中选择下一词元~@holtzman-etal:2020the，从而避免从长尾低概率词元预测导致不连贯或无意义输出。为获得 top-$p$ 采样的候选池，可按预测概率对所有词元排序，然后从概率最高词元开始不断加入候选池，直到池中词元累积概率达到或超过 $p$（此时候选池大小记为 $k_(p)$）。候选池可表示为

$ overline(V)_(i) &= brace.l y_(i)^(upright("top") 1),dots.c,y_(i)^(upright("top"){k_(p)})brace.r. $

后续步骤（如分布重新归一化和采样）与 top-$k$ 采样相同（见@eq:llm-topk-sampling-renormalization 至 @eq:llm-topk-sampling-yi-final）。

@fig:llm-decoding-methods (c–d) 展示了 top-$k$ 和 top-$p$ 采样方法。通过将选择限制到较小的高概率词元集合，这些方法在随机性与连贯性之间取得平衡，允许多样输出同时保持合理相关性和流畅性。但 $k$ 或 $p$ 的值必须仔细选择：若 $k$ 或 $p$ 太小，输出可能仍过于确定（更像贪心解码）；若太大，LLM 可能产生退化输出。

为进一步控制词元选择过程的随机性，重新归一化分布 $overline(op("Pr")) (dot.op)$ 通常通过带温度参数的 Softmax 函数获得：

$ overline(op("Pr")) (y_(i)|bold(x),bold(y)_(<i)) &= frac(exp (u_(y_(i))/beta), sum_(y_(j) in overline(V)_(i)) exp (u_(y_(j))/beta)), $

这里 $beta$ 是温度参数，控制由 logits 导出的概率分布锐度。@fig:llm-softmax-with-temperature 展示了不同温度下上述函数生成的分布简单示例：温度较高时所得概率分布更均匀，因为 logits 差异被缩小，意味着候选池中每个词元被选中的机会更均等，生成输出更多样；相反温度较低时分布更尖锐，高概率词元更可能被选，常产生更确定输出。例如若将 $p$ 设为 1 并将 $beta$ 设为非常小（趋近零），top-$p$ 采样将等价于贪心搜索。

#figure(
  image("../images/figure-softmax-with-different-temperatures.svg", width: 100%),
  caption: [不同温度参数 $beta$ 下 Softmax 函数生成分布的直方图估计。],
) <fig:llm-softmax-with-temperature>

==== 带惩罚项的解码

文本生成解码方法的一个常见改进是修改搜索目标，例如可用最小贝叶斯风险（MBR）解码替代最大后验（MAP）解码~@kumar-etal:2004minimum，从选择单个最可能输出转向选择使可能输出分布上期望风险最小的输出。这里探讨将惩罚项纳入解码的方法，它们提供了一种简单而有效的使解码更可控的方式。

回顾@eq:llm-general-decoding-objective，解码目标是最大化输出序列似然；加入惩罚项后，目标扩展为包含惩罚生成文本中某些行为的额外因素。新目标的一般形式为

$ hat(bold(y)) &= op("argmax")_(bold(y) in cal(Y)) [ log op("Pr") (bold(y)|bold(x)) - lambda dot.op upright("Penalty") (bold(x),bold(y)) ], $ <eq:llm-decoding-objective-with-penalty>

其中 $upright("Penalty") (bold(x),bold(y))$ 是量化给定输入 $bold(x)$ 时生成序列 $bold(y)$ 违反某些约束或表现不良行为程度的函数。$upright("Penalty") (dot.op)$ 设计非常灵活，可纳入广泛约束或先验知识。下面给出一些常见惩罚函数类型。

- *重复惩罚*。抑制模型生成重复或冗余文本。惩罚函数可衡量生成序列中重复词元或短语的频率，并按其出现次数施加成比例惩罚。
- *长度惩罚*。确保生成序列符合期望长度。例如文本摘要任务中，惩罚函数可惩罚过短或过长输出。
- *多样性惩罚*。促进生成文本的变化。例如束搜索中可衡量生成假设之间的相似度，鼓励模型探索不同假设。
- *基于约束的惩罚*。强制与生成文本内容或风格相关的特定约束。例如机器翻译中，惩罚函数可惩罚偏离期望语气或术语的输出。

一般而言，可将 $upright("Penalty") (bold(x),bold(y))$ 视为定义给定输入序列 $bold(x)$ 时生成序列 $bold(y)$ 所赋代价的函数；也可定义为评估 LLM 生成 $bold(y)$ 时隐藏状态。例如 #cite(<su-etal:2022contrastive>, form: "prose") 开发了计算预测词元表示与先前生成词元表示之间最大距离的惩罚项，使搜索目标惩罚退化输出（如大量重复的文本）。

@eq:llm-decoding-objective-with-penalty 描述的方法通用且可轻松适配不同搜索算法：例如贪心搜索中可每步保留使 $log op("Pr") (bold(y)|bold(x)) - lambda dot.op upright("Penalty") (bold(x),bold(y))$ 最大的单个序列；基于采样的搜索中可基于该式排序并选择排名靠前序列构成候选池。

==== 投机解码

*投机解码*（speculative decoding）源于*投机执行*概念：系统对未来动作做出有根据的猜测并提前执行，若猜测正确则结果立即可用，从而加速处理。在 LLM 推断中，假设有两个模型：一个较小较快的模型（称为草稿模型）和一个完整更强的模型（称为验证模型）。这两个模型代表 LLM 推断的两端：草稿模型高效但不太准确；验证模型通常是我们想运行的模型，但很慢。给定前缀，先用草稿模型投机预测一串可能的未来词元；这是标准自回归解码过程，但由于草稿模型高效，实践中仍然很快。然后验证模型并行评估这些投机词元，检查预测词元在验证模型下能否被接受。注意由于可一次性处理这些词元，验证可在单步中同时对所有词元完成，而非逐词元进行。若投机词元正确则接受并继续下一组词元；若错误则丢弃错误猜测并用验证模型生成新词元。

更具体地，来看 #cite(<leviathan-etal:2023fast>, form: "prose") 工作中的投机解码方法。该方法中草稿模型是小语言模型，记为 $op("Pr")_(q) (y_(i)|bold(x),bold(y)_(<i))$；验证模型是完整 LLM，记为 $op("Pr")_(p) (y_(i)|bold(x),bold(y)_(<i))$。目标是给定前缀用草稿模型自回归预测最多 $tau$ 个词元，然后用验证模型在投机预测被拒绝处生成最后一个词元。@fig:speculative-decoding-one-step 展示了解码过程的一步。为简单起见，这里描述贪心版投机解码。

#figure(
  image("../images/figure-speculative-decoding.svg", width: 100%),
  caption: [投机解码一步示意图。目标是用草稿模型预测尽可能多的下一词元，包含四个子步骤：给定上下文，先用草稿模型预测接下来 $tau$ 个词元；然后用验证模型并行评估这些预测；接着确定可接受的最大预测词元数；最后用验证模型在接受的词元后预测一个新词元。],
) <fig:speculative-decoding-one-step>

投机解码算法可总结如下：

- 给定前缀 $[bold(x),bold(y)_(<= i)]$，用草稿模型预测接下来 $tau$ 个连续词元，记为 $brace.l hat(y)_(i+1),dots.c,hat(y)_(i+tau)brace.r$。这是逐词元生成过程：

$ hat(y)_(i+t) &= op("argmax")_(y_(i+t)) op("Pr")_(q) (y_(i+t)|bold(x),bold(y)_(<= i),hat(y)_(i+1)dots.c hat(y)_(i+t-1)). $
- 用验证模型评估 $brace.l hat(y)_(i+1),dots.c,hat(y)_(i+tau)brace.r$，即计算 $brace.l op("Pr")_(p) (hat(y)_(i+1)|bold(x),bold(y)_(<= i))$、$dots.c$、$op("Pr")_(p) (hat(y)_(i+tau)|bold(x),bold(y)_(<= i),hat(y)_(i+1)dots.c hat(y)_(i+tau-1))brace.r$。注意可并行计算这些概率，因此该验证步骤高效。
- 确定可接受的最大投机词元数。为保持记号简洁，将 $op("Pr")_(q) (hat(y)_(i+t)|bold(x),bold(y)_(<= i),hat(y)_(i+1)dots.c hat(y)_(i+t-1))$ 和 $op("Pr")_(p) (hat(y)_(i+t)|bold(x),bold(y)_(<= i),hat(y)_(i+1)dots.c hat(y)_(i+t-1))$ 简记为 $q(hat(y)_(i+t))$ 和 $p(hat(y)_(i+t))$。接受规则定义如下：若 $q(hat(y)_(i+t)) <= p(hat(y)_(i+t))$ 则接受该投机；若 $q(hat(y)_(i+t)) > p(hat(y)_(i+t))$ 则以概率 $1-frac(p(hat(y)_(i+t)), q(hat(y)_(i+t)))$ 拒绝该投机。从 $hat(y)_(i+1)$ 起，可接受连续投机词元的最大数为

$ n_(a) &= min brace.l t-1 | 1 <= t <= tau, r_(t) > frac(p(hat(y)_(i+t)), q(hat(y)_(i+t))) brace.r, $

其中 $r_(t)$ 是从均匀分布 $U(0,1)$ 抽取的变量。若所有投机词元都被接受，则设 $n_(a)=tau$。
- 给定 $n_(a)$，保留投机词元 $brace.l hat(y)_(i+1),dots.c,hat(y)_(i+n_(a))brace.r$，然后用验证模型在位置 $i+n_(a)+1$ 做出新预测：

$ overline(y)_(i+n_(a)+1) &= op("argmax")_(y_(i+n_(a)+1)) op("Pr")_(p) (y_(i+n_(a)+1)|bold(x),bold(y)_(<= i),hat(y)_(i+1)dots.c hat(y)_(i+n_(a))). $
- 以上描述了投机解码一步，结果序列（包含上下文和预测词元）如下所示：

#align(center)[
  #image("../images/figure-speculative-sequence.svg", width: 90%)
]

完成该步后，将预测词元 $brace.l hat(y)_(i+1),dots.c,hat(y)_(i+n_(a)),overline(y)_(i+n_(a)+1) brace.r$ 加入上下文并重复上述过程。

实践中通常希望使用较小草稿模型，使预测 $brace.l hat(y)_(i+1),dots.c,hat(y)_(i+n_(a))brace.r$ 计算成本更低；但过小草稿模型不够准确，会导致较小 $n_(a)$。因此需仔细选择草稿模型以权衡计算效率与准确性。

==== 停止准则

停止准则是 LLM 推断的关键组件，通常涉及规则或条件，规定模型在解码期间何时停止生成文本。大多数 LLM 被训练生成序列结束词元（如 $chevron.l upright("EOS") chevron.r$ 或 $chevron.l /s chevron.r$）以标记生成文本结束，因此最简单策略是生成该词元时停止。对同时探索多个假设的束搜索，可继续直到生成给定数量的完整序列。

实际应用中通常不希望生成很长序列，因此需降低解码成本并避免不必要冗长。一种常用停止准则是输出最大长度：一旦生成预定数量词元就停止。也可根据实际计算成本（如计算资源或时间约束）停止；例如聊天机器人等实时应用中，解码可能需在时间限制后停止以确保响应性。

另一种方法根据 LLM 行为设计停止准则。例如若预测下一词元的概率低于某阈值则停止；除基于概率的停止外，可实现重复检测模块，当模型开始重复词元或短语超过预定义限制时触发停止，有助于防止冗余或不连贯输出。

=== LLM 推断的评估指标

评估 LLM 推断系统性能涉及多种指标，用于衡量模型满足质量、鲁棒性、可用性和效率等期望标准的程度。与大多数 NLP 系统一样，可用困惑度和 F1 分数等标准 NLP 评估指标评估 LLM；也可测试其对歧义或挑战性输入（包括对抗样本、扰动输入和分布外数据）的处理来检查鲁棒性。此外，可通过测量生成输出在流畅性、连贯性、相关性和多样性方面与用户期望的符合程度来评估可用性；人类评估者可评价文本自然性或回答是否语境适当、逻辑一致。还可加入伦理和公平性指标，确保 LLM 避免延续偏差或生成有害内容。

上述评估指标主要关注输出质量；鉴于部署和服务 LLM 成本高昂，效率指标对从业者也非常重要。下面是一些常用效率指标~@nvidia-nim-llm-benchmarking：

- *请求延迟*。衡量从向 LLM 发送请求到收到完整响应所花总时间，包括数据传输、模型处理以及向用户返回输出的时间。
- *吞吐量*。衡量系统单位时间可处理的请求数或生成词元数，通常报告为每秒请求数（RPS）或每秒词元数（TPS）。
- *首词元时间*（TTFT）。衡量发送请求到生成响应第一个词元之间的时间。若数据传输耗时不多，TTFT 主要由预填充阶段和生成第一个词元所需时间组成。
- *词元间延迟*（ITL）。指生成第一个词元之后每个后续词元所需时间，反映解码过程效率。
- *资源利用率*。衡量推断期间模型的计算资源使用（如 CPU 和 GPU 利用率）和内存消耗。

除这些指标外，能效和成本效率是大规模部署 LLM 的实际考量：能效衡量推断期间模型消耗的电力量；成本效率评估部署和维护模型相关的总费用。

一般而言，选择合适评估指标取决于具体任务和应用。虽然质量指标对评估 LLM 必不可少，效率指标对其在实际应用中有效部署同样关键。综合评估框架应包含两类指标，以准确衡量 LLM 性能和实用性。
