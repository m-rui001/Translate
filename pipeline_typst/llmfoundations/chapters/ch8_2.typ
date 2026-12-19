#import "../template.typ": *

== 大规模训练 <sec:llm-training-at-scale>

作为开发 LLM 的第一步，我们需要在大量数据上训练这些模型。训练任务是标准的：目标是最大化对数似然，可通过梯度下降实现。然而，当我们同时扩大模型规模和数据量时，优化问题变得极具挑战性。例如，大模型通常使训练过程不稳定。本节讨论 LLM 大规模训练中固有的若干问题，包括数据准备、模型修改和分布式训练；此外还讨论 LLM 的缩放定律，它有助于理解训练效率和效果。

=== 数据准备

数据在 NLP 中的重要性再怎么强调也不为过。随着神经网络规模增大，对数据的需求持续增加。例如，开发 LLM 的预训练可能需要数万亿词元（见@tab:training-data-size-llm），比训练传统 NLP 模型所用数据大几个数量级。一般而言，我们希望收集尽可能多的训练数据；但更大的训练数据集并不意味着更好的训练结果，LLM 的发展在创建或收集这些数据集方面提出了新问题。

#figure(
  table(
    columns: 3,
    align: (left, right, left,),
    [LLM], [词元数], [数据],
    [GPT-3-175B~@brown-etal:2020language], [0.3T], [网页、书籍、维基百科],
    [Falcon-180B~@almazrouei-etal:2023falcon], [3.5T], [网页、书籍、对话、],
    [], [], [代码、技术文章],
    [PaLM-540B~@chowdhery-etal:2022palm], [0.78T], [网页、书籍、对话、],
    [], [], [代码、维基百科、新闻],
    [Gemma-7B~@gemma:24], [6T], [网页、数学、代码],
    [Llama3.1-405B~@dubey2024llama], [15.6T], [通用文本、数学、],
    [], [], [推理数据、代码、],
    [], [], [多语言文本],
    [DeepSeek-V3~@liu2024deepseek], [14.8T], [多语言文本、数学、],
    [], [], [代码],
    [Qwen3-235B-A22B~@qwen:2025qwen3], [36T], [多语言文本、书籍、],
    [], [], [代码、推理数据、],
    [], [], [合成数据],
  ),
  caption: [部分 LLM 报告的预训练词元数及主要数据类别。T 表示一万亿词元。词元数取决于分词器，且可能包含对训练数据的重复采样。],
  kind: table,
) <tab:training-data-size-llm>

第一个问题是数据质量。长期以来，高质量数据被视为训练数据驱动 NLP 系统的关键。将各种来源的原始文本直接输入模型通常不可取。例如，近期 LLM 训练所用数据中很大一部分来自网页抓取，其中常包含错误和不适当内容，如有毒语言和捏造事实。此外，由于 AI 的广泛使用，互联网上机器生成内容日益泛滥，为过滤网页抓取语料带来了进一步挑战。研究表明，在未过滤数据上训练 LLM 可能有害~@raffel-etal:2020exploring。提高数据质量通常需要在数据处理流程中整合严格的过滤和清洗步骤。例如，#cite(<penedo-etal:2023refinedweb>, form: "prose") 表明，采用一系列启发式处理技术后，其网页抓取数据的 90% 可在 LLM 训练前被丢弃。除大规模网页抓取文本外，LLM 训练数据常包括书籍、学术论文、社交媒体用户生成内容及其他多样语料。最新 LLM 大多在这样组合的数据集上训练，这些数据集被发现对所得模型的强劲性能很重要。

第二个问题是数据多样性。我们希望训练数据覆盖尽可能多的数据类型，使训练出的模型易于适配不同下游任务。人们普遍认识到，训练数据的质量和多样性对 LLM 都非常重要。一个有趣的例子是，将编程代码纳入训练数据被发现对 LLM 有益，不仅体现在增强编程能力，也体现在改进复杂问题（尤其是需要 CoT 提示的问题）的推理。 “多样性”概念还可扩展到语言多样性。例如，许多 LLM 在多语言数据上训练，因此可用单个模型处理多种语言；虽然该方法在多语言和跨语言任务上表现强劲，但其在特定语言上的性能很大程度上取决于这些语言数据的数量和质量，在某些情况下对低资源语言效果较差。

第三个问题是训练数据中的偏差。这并非 LLM 独有问题，而是存在于许多 NLP 系统中。常见例子是性别偏差，即 LLM 表现出不合理的偏好或刻板印象，这在一定程度上可归因于训练语料中的类别不平衡：例如在历史文本中，“护士”一词不成比例地与女性关联。为消除数据偏差，一种常见做法是平衡不同人口类别（如性别、族裔和方言）的表示。数据偏差与上述多样性问题内在相关。由于许多 LLM 使用以英语为中心的数据训练和对齐，它们天然偏向英语人群普遍持有的文化价值观和视角；增加训练数据中的语言和文化多样性可部分缓解这些偏差。

大规模数据收集的另一个问题是隐私。如果 LLM 在来源广泛的数据上训练，可能导致敏感信息（如知识产权和个人数据）暴露的风险。考虑到 LLM 能够表示其训练数据中的模式，可能无意中记住并复现具体细节，这一问题尤其令人担忧。隐私保护的一种简单方法是移除或匿名化敏感信息，例如应用匿名化技术从训练数据中去除个人可识别信息，防止 LLM 从这些数据中学习。然而实践中擦除或删改所有敏感数据很困难，因此许多 LLM（尤其是面向公众服务的）通常配合能够检测潜在敏感数据暴露的系统，或经过微调以拒绝某些可能导致信息泄露的请求。

=== 模型修改

训练 LLM 具有挑战性。一个常见问题是，随着模型规模扩大，优化过程变得日益不稳定。例如，使用梯度下降时需要选择小学习率才能稳定训练，但这又大幅增加训练时间。有时即使精心设计训练配置，训练也可能在优化过程中某些点发散。LLM 训练通常受多种因素影响，如参数初始化、批处理和正则化。这里重点关注对标准 Transformer 架构的常见修改与改进，这些对稳定训练 LLM 很重要。

==== 带残差连接的层归一化

层归一化用于稳定深层神经网络的训练，其过程是减去均值并除以标准差。通过这种方式归一化层输出，可以有效缓解内部协变量偏移并增强训练稳定性。在 Transformer 中，层归一化通常与残差连接一起使用。如第 @sec:decoder-only-transformers 节所述，子层可基于后归一化架构（在残差块之后进行层归一化）或前归一化架构（在残差块内部进行层归一化）。虽然两种架构在基于 Transformer 的系统中都广泛使用~@wang-etal:2019learning，但前归一化架构已被证明对训练深层 Transformer 尤其有用。因此，大多数 LLM 基于前归一化架构，即 $upright("output") = F(upright("LNorm") (upright("input"))) + upright("input")$。

层归一化函数的一种广泛使用形式为

$ upright("LNorm") (bold(h)) &= bold(alpha) ⊙ frac(bold(h) - mu, sigma + epsilon) + bold(beta), $

其中 $bold(h)$ 是 $d$ 维实值向量，$mu$ 是 $bold(h)$ 所有条目的均值，$sigma$ 是相应标准差，$epsilon$ 用于数值稳定性；$bold(alpha) in bb(R)^(d)$ 和 $bold(beta) in bb(R)^(d)$ 是增益项和偏置项。

层归一化的一种变体称为均方根（RMS）层归一化，它只对输入向量重新缩放而不重新居中~@zhang-sennrich:2019root。RMS 层归一化函数为

$ upright("RMSNorm") (bold(h)) &= bold(alpha) ⊙ frac(bold(h), sigma_(upright("rms")) + epsilon), $

其中 $sigma_(upright("rms"))$ 是 $bold(h)$ 的均方根，即 $sigma_(upright("rms")) = (frac(1, d) sum_(k=1)^(d) h_(k)^(2))^(frac(1, 2))$。该层归一化函数用于 Llama 系列等 LLM。

==== FFN 中的激活函数

在 Transformer 中，FFN 子层旨在为表示学习引入非线性，并被发现有助于防止自注意力学到的表示退化#footnote[这里退化指表示矩阵在处理后秩显著降低的现象。]~@dong-etal:2021attention。这些子层中使用的标准 FFN 形式可表示为

$ upright("FFN") (bold(h)) &= sigma (bold(h) bold(W)_(h) + bold(b)_(h)) bold(W)_(f) + bold(b)_(f) , $ <eq:llm-ffn-basic>

其中 $bold(W)_(h) in bb(R)^(d times d_(h))$、$bold(b)_(h) in bb(R)^(d_(h))$、$bold(W)_(f) in bb(R)^(d_(h) times d)$ 和 $bold(b)_(f) in bb(R)^(d)$ 是参数，$d_(h)$ 是隐藏层大小。函数 $sigma (dot.op)$ 是隐藏层的激活函数。$sigma (dot.op)$ 的常见选择是*修正线性单元*（*ReLU*）：

$ sigma_(upright("relu")) (bold(h)) &= max (bold(0), bold(h)). $

在实际实现中，增大 $d_(h)$ 是有益的，因此在 LLM 中通常将其设为远大于 $d$ 的数。然而，过大的隐藏层大小会给训练和部署带来挑战，此时激活函数的选择在宽 FFN 中发挥更重要的作用。

现代 LLM 中提出了几种有效的 ReLU 替代方案。使用最广泛的一种是*高斯误差线性单元*（*GeLU*），可视为 ReLU 的平滑近似。GeLU 不根据输入符号应用硬阈值，而是用标准正态分布的累积分布函数对每个输入加权。具体地，GeLU 函数逐元素定义为

$ sigma_(upright("gelu")) (bold(h)) &= bold(h) ⊙ Phi (bold(h)), $

其中 $Phi (dot.op)$ 表示标准正态分布 $cal(N) (bold(0),bold(1))$ 的累积分布函数。GeLU 已被 BERT、GPT-3 和 BLOOM 等若干 LLM 采用。

另一类流行的激活函数是*门控线性单元*（*GLU*）族。GLU 的基本形式为

$ sigma_(upright("glu")) (bold(h)) &= sigma (bold(h)bold(W)_(1) + bold(b)_(1)) ⊙ (bold(h)bold(W)_(2) + bold(b)_(2)), $

其中 $bold(W)_(1), bold(W)_(2) in bb(R)^(d times d_(h))$ 和 $bold(b)_(1), bold(b)_(2) in bb(R)^(d_(h))$ 是模型参数。注意 GLU 机制有效地替代了标准 FFN 中的单一线性投影与激活步骤，直接将输入 $bold(h)$ 映射到扩展的隐藏维度 $d_(h)$。底层激活函数 $sigma (dot.op)$ 的不同选择产生不同 GLU 变体。例如，若将 $sigma (dot.op)$ 定义为 GELU 函数，得到 GeGLU 函数：

$ sigma_(upright("geglu")) (bold(h)) &= sigma_(upright("gelu")) (bold(h)bold(W)_(1) + bold(b)_(1)) ⊙ (bold(h)bold(W)_(2) + bold(b)_(2)). $

该激活函数已成功应用于 Gemma 等 LLM。

或者，若将 $sigma (dot.op)$ 定义为 Swish 函数 $sigma_(upright("swish")) (bold(h)) = bold(h) ⊙ upright("Sigmoid") (c bold(h))$~@ramachandran-etal:2017searching，则得到 SwiGLU 函数：

$ sigma_(upright("swiglu")) (bold(h)) &= sigma_(upright("swish")) (bold(h)bold(W)_(1) + bold(b)_(1)) ⊙ (bold(h)bold(W)_(2) + bold(b)_(2)). $

PaLM 和 Llama 模型系列都依赖 SwiGLU 函数作为 FFN 层。关于 GLU 变体及其影响的更全面讨论，读者可参阅 #cite(<shazeer-etal:2020glu>, form: "prose") 的工作。

==== 移除偏置项

另一种流行的模型设计是移除 LLM 中仿射变换的偏置项。该简化可应用于层归一化、QKV 注意力的输入投影以及 FFN 子层。例如，可修改@eq:llm-ffn-basic 得到无偏置项的 FFN：

$ upright("FFN") (bold(h)) &= sigma (bold(h) bold(W)_(h)) bold(W)_(f). $

#cite(<chowdhery-etal:2022palm>, form: "prose") 报告移除偏置项有助于提高 LLM 的训练稳定性。该方法已被 Llama 和 Gemma 等若干 LLM 采用。

==== 其他问题

许多 LLM 还修改了位置嵌入模型，例如用旋转位置嵌入替代正弦位置编码，这些模型将在第 @sec:long-sequence-modeling 节讨论。

注意虽然模型修改在 LLM 开发中很常见，训练稳定性可以通过许多不同方式提高。例如，随训练进行而增大批量大小已被发现对某些 LLM 有用。一般而言，实现稳定高效的大规模 LLM 训练需要精心设计的设置，如学习率调度、优化器选择、并行训练策略和混合精度训练方法。其中一些方面是高度工程化的，因此通常需要多次训练运行才能得到满意的 LLM。

=== 分布式训练 <sec:llm-distributed-training>

训练 LLM 需要大量计算资源。提高训练效率的一种常见方法是使用大规模分布式系统。幸运的是，随着神经网络在 AI 中的兴起，深度学习软件和硬件不断发展，使实现 LLM 和进行计算更加容易。例如，现在可以使用深度学习软件框架和多 GPU 机器轻松微调 LLM。然而，扩大 LLM 训练规模仍具挑战性，需要大量努力来开发硬件和软件系统以实现稳定高效的分布式训练。

分布式训练中的一个重要考虑是并行性。并行有多种形式：数据并行、模型并行、张量并行和流水线并行。尽管将计算分配到设备上的方式不同，这些并行方法都基于相似的思想：训练问题可划分为可同时执行的更小任务。LLM 训练中的并行性问题已得到广泛研究~@narayanan-etal:2021efficient @fedus-etal:2022switch，这里概述基本概念。

- *数据并行*。该方法是训练神经网络使用最广泛的并行方法之一。为说明，考虑使用标准 delta 规则进行梯度下降的最简单情况：

$ theta_(t+1) &= theta_(t) - eta dot.op frac(partial L_(theta_(t))(cal(D)_(upright("mini"))), partial theta_(t)), $

其中新参数 $theta_(t+1)$ 通过沿负损失梯度方向以步长 $eta$ 更新最新参数 $theta_(t)$ 得到。$frac(partial L_(theta_(t))(cal(D)_(upright("mini"))), partial theta_(t))$ 是损失对参数 $theta_(t)$ 的梯度，在训练样本小批量 $cal(D)_(upright("mini"))$ 上计算。在数据并行中，我们将 $cal(D)_(upright("mini"))$ 划分为 $N$ 个更小的批次，记为 $brace.l cal(D)^(1),dots.c,cal(D)^(N)brace.r$，然后将这些批次分发给 $N$ 个工作节点，每个节点对应一个批次。数据分发后，这些工作节点可同时工作。整个小批量的梯度通过聚合各工作节点计算的梯度得到：

$ frac(partial L_(theta_(t))(cal(D)_(upright("mini"))), partial theta_(t)) &= underbrace(frac(partial L_(theta_(t))(cal(D)^(1)), partial theta_(t)), "工作节点 1") + underbrace(frac(partial L_(theta_(t))(cal(D)^(2)), partial theta_(t)), "工作节点 2") + dots.c + underbrace(frac(partial L_(theta_(t))(cal(D)^(N)), partial theta_(t)), "工作节点 N"). $

在理想条件下，若工作节点协调良好且通信开销小，数据并行可实现接近 $N$ 倍的训练加速。
- *模型并行*。虽然数据并行简单有效，但它要求每个工作节点运行整个 LLM 并执行完整的前向和反向传播。随着 LLM 变大，有时在单个设备上加载和执行 LLM 变得不可行。此时可将 LLM 解耦为更小的组件并在不同设备上运行。一种简单方式是将层堆叠中的连续层分组，并把每组分配给一个工作节点，称为朴素模型并行。工作节点按照堆叠中的层顺序串行运行：前向传播从底层到上层处理输入，反向传播从上层到底层传播误差梯度。例如，考虑一个具有 $L$ 个堆叠块的 Transformer 解码器，为分散计算负载，每个块分配给一个工作节点。下图展示了该模型一次前向和反向传播的运行。

#align(center)[
  #table(
    columns: 9,
    align: (center, center, center, center, center, center, center, center, center,),
    [节点 $L$], [], [], [], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(L)$] (#text(fill: blue)[$arrow.t$])], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(L)$] (#text(fill: red)[$arrow.b$])], [], [], [],
    [...], [], [], [...], [], [], [...], [], [],
    [节点 $2$], [], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(2)$] (#text(fill: blue)[$arrow.t$])], [], [], [], [], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(2)$] (#text(fill: red)[$arrow.b$])], [],
    [节点 $1$], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(1)$] (#text(fill: blue)[$arrow.t$])], [], [], [], [], [], [], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(1)$] (#text(fill: red)[$arrow.b$])],
  )
]

这里 $upright("B")_(l)$ 表示块 $l$ 的计算，符号 #text(fill: blue)[$arrow.t$] 和 #text(fill: red)[$arrow.b$] 分别表示前向和反向传播。注意该并行方法迫使工作节点按顺序运行，工作节点必须等待前一个节点完成工作，导致设备大部分时间空闲。实际系统中，模型并行通常与其他并行机制结合使用，以最大化设备利用率。
- *张量并行*。并行也可在单个计算步骤内进行。一种常见方法是将大参数矩阵分块，将输入张量分别与各块相乘，然后拼接乘法结果形成输出。例如，考虑 FFN 子层中表示 $bold(h) in bb(R)^(d)$ 与参数矩阵 $bold(W)_(h) in bb(R)^(d times d_(h))$ 的乘法（见@eq:llm-ffn-basic）。可将矩阵 $bold(W)_(h) in bb(R)^(d times d_(h))$ 竖直切分为 $M$ 个子矩阵：

$ bold(W)_(h) &= mat(delim: "[", bold(W)_(h)^(1), bold(W)_(h)^(2), dots.c, bold(W)_(h)^(M)), $

其中每个子矩阵 $bold(W)_(h)^(k)$ 的形状为 $d times frac(d_(h), M)$。$bold(h)$ 与 $bold(W)_(h)$ 的乘法可表示为

$ bold(h) bold(W)_(h) &= bold(h) mat(delim: "[", bold(W)_(h)^(1), bold(W)_(h)^(2), dots.c, bold(W)_(h)^(M)) \
    &= mat(delim: "[", bold(h) bold(W)_(h)^(1), bold(h) bold(W)_(h)^(2), dots.c, bold(h) bold(W)_(h)^(M)). $

我们可以在 $M$ 个设备上分别执行矩阵乘法 $brace.l bold(h) bold(W)_(h)^(1), bold(h) bold(W)_(h)^(2), dots.c ,bold(h) bold(W)_(h)^(M) brace.r$。由此将大矩阵乘法分布到多个设备上，每个设备可能只有相对较小的内存。从现代 GPU 设计角度看，GPU 上的张量并行提供了两级、基于瓦片（tile）的并行计算方法：首先在较高级别将矩阵乘法分解为可直接装入 GPU 内存的子矩阵乘法；然后在较低级别使用专为 GPU 优化的基于瓦片的并行算法在 GPU 上执行这些子矩阵乘法。
- *流水线并行*。上面在模型并行中描述了一种将模型组件组分布到多设备的简单方法，但效率较低，因为处理时一次只有一个设备被激活。流水线并行通过在不同设备上的计算之间引入重叠来解决该问题~@harlap-etal:2018pipedream @huang-etal:2019gpipe。为此，一批样本被分为若干微批次，然后这些微批次像往常一样由每个工作节点处理。一旦一个微批次被某个工作节点处理并传递给下一个节点，下一个微批次立即在同一工作节点上接替。换言之，我们创建了一条流水线，当多个作业输入时，不同计算步骤可以重叠。下图展示处理 3 个微批次的流水线并行。

#align(center)[
  #table(
    columns: 15,
    align: (center, center, center, center, center, center, center, center, center, center, center, center, center, center, center,),
    [节点 $L$], [], [], [], [], [], [], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(L,1)$] #box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(L,2)$] #box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(L,3)$]], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(L,1)$] #box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(L,2)$] #box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(L,3)$]], [], [], [], [], [], [],
    [...], [], [], [], [], [], [...], [], [], [...], [], [], [], [], [],
    [节点 $2$], [], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(2,1)$]], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(2,2)$]], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(2,3)$]], [], [], [], [], [], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(2,1)$]], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(2,2)$]], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(2,3)$]], [],
    [节点 $1$], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(1,1)$]], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(1,2)$]], [#box(fill: blue.lighten(70%), inset: 2pt)[$upright("B")_(1,3)$]], [], [], [], [], [], [], [], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(1,1)$]], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(1,2)$]], [#box(fill: red.lighten(70%), inset: 2pt)[$upright("B")_(1,3)$]],
  )
]

这里 $upright("B")_(l,k)$ 表示第 $l$ 个工作节点对第 $k$ 个微批次的处理。理想情况下我们想最大化微批次数量，从而最小化工作节点的空闲时间；但实践中使用小批量微批次常会降低 GPU 利用率并增加任务切换成本，进而可能降低系统整体吞吐量。

并行处理的终极目标是实现效率的线性增长，即单位时间处理的样本数随设备数线性增加。然而分布式训练很复杂，除并行方法外还受到许多因素影响。与分布式系统相关的一个问题是通信成本：分布式系统可看作一组联网节点，每个节点可执行本地计算或向其他节点传递数据；节点数量很大时，跨节点分发和收集数据代价高昂，有时并行带来的时间节省会被大网络的通信开销抵消。大规模分布式系统的另一个问题是节点同步引入额外成本：常见情况是某些节点完成时间更长，导致其他节点等待最慢的节点。虽然可使用异步训练处理计算资源异构性，但可能导致梯度陈旧且收敛无保证。此外，随着节点增加，训练期间节点崩溃的概率更高，需要确保整个系统容错。在许多实际设置中，为提升可扩展性，还需考虑架构设计、数据传输与计算重叠、负载均衡、内存带宽等额外问题。

训练 LLM 的计算开销如此之大，以至于即使已使用分布式训练，研究人员和工程师仍常采用各种模型压缩与加速方法提高训练效率~@weng:2021large。一个例子是混合精度训练，即在每个节点上使用低精度数据（如 FP16 和 FP8）计算梯度，并使用较高精度数据（如 FP32/FP64）更新模型~@micikevicius-etal:2018mixed。该方法的一个关键操作是梯度累积，需要在节点间累积和同步梯度。然而由于浮点加法的非结合性，这会导致不同节点累积梯度出现细微数值差异，可能影响模型收敛和最终性能。当参与分布式训练的节点很多时，该问题更明显，尤其考虑到低精度数值计算可能遇到上溢和下溢问题以及不同硬件设备间的不一致性。因此分布式系统设计需考虑这些数值计算问题，以确保满意结果和收敛。

=== 缩放定律

LLM 的成功表明，使用更多资源训练更大的语言模型可以提升模型性能。研究人员将这一现象描述为 LLM 的*缩放定律*。更具体地说，缩放定律描述 LLM 性能与训练中涉及因素（如模型规模、训练所用计算量和训练数据量）之间的关系。例如，#cite(<hestness-etal:2017deep>, form: "prose") 表明深度神经网络的性能是训练数据规模的幂律函数：起初训练数据量较小时，模型性能提升缓慢；随后使用更多训练数据时，模型进入性能快速提升阶段，性能曲线遵循幂律趋势；最终性能提升再次变慢，更多数据不会带来显著收益。@fig:scaling-power-law-curve 给出了这类曲线的一个示例。

在 NLP 中，传统观点认为随着训练规模扩大，性能增益会在某一点消失。但近期结果表明，如果在更大尺度上考虑问题，扩大训练规模仍是获得更强 LLM 的非常有效的方法。例如，无论是闭源还是开源 LLM，即使已经使用了数万亿词元训练，仍能从更多数据中受益。

随着模型训练规模增加，LLM 展现出新能力，称为 LLM 的*涌现能力*。例如，#cite(<wei-etal:2022emergent>, form: "prose") 研究了 LLM 在不同模型规模和计算资源量下的缩放特性，其工作表明当模型规模扩大到一定程度时某些能力会涌现。对涌现能力的观察证明了大规模训练在提升 LLM 性能方面的作用，也在一定程度上促使研究人员不断尝试训练更大的模型。随着更大更强的语言模型不断出现，我们对缩放定律的理解不断成熟，这有助于研究人员预测训练中的 LLM 性能，并估计达到给定性能水平所需的计算资源。

#figure(
  image("../images/figure-a-curve-of-scaling-laws.svg", width: 100%),
  caption: [测试误差对某个感兴趣的变量（如训练数据集大小）的缩放定律~@hestness-etal:2017deep。缩放定律曲线可分为三个阶段：初始阶段使用更多训练数据时测试误差缓慢下降，但仅持续很短时间；第二阶段测试误差急剧下降，曲线成为幂律曲线；此后第三阶段误差下降再次放缓。注意存在不可约误差，无论训练数据多少都无法消除。],
) <fig:scaling-power-law-curve>

为理解模型性能如何随训练中各种因素缩放，通常将模型性能表示为这些因素的函数。例如，最简单情况下可将 LLM 的损失或误差表示为单个感兴趣变量的函数。然而并不存在能够描述这种关系的通用缩放定律，而是提出不同函数来拟合 LLM 的学习曲线。

令 $x$ 为感兴趣的变量（如模型参数量），$cal(L) (x)$ 为给定 $x$ 时模型的损失（如测试数据上的交叉熵损失）。$cal(L) (x)$ 的最简单形式是幂律：

$ cal(L) (x) &= a x^(b), $

其中 $a$ 和 $b$ 是通过经验估计的参数。尽管简单，该函数成功地从模型规模（记为 $N$）和训练数据集规模（记为 $D$）角度解释了语言模型和机器翻译系统的缩放行为~@gordon-etal:2021data @hestness-etal:2017deep。例如，#cite(<kaplan-etal:2020scaling>, form: "prose") 发现其语言模型性能在初始瞬态期之后随 $N$ 或 $D$ 呈幂律提升，并用 $cal(L) (N) = ( frac(N, 8.8 times 10^(13)) )^(-0.076)$ 和 $cal(L) (D) = ( frac(D, 5.4 times 10^(13)) )^(-0.095)$ 表示这些关系（见@fig:power-law-scaling-for-model-size-and-dataset-size）。

#figure(
  image("../images/figure-model-performance-against-model-size-and-training-dataset-size.svg", width: 100%),
  caption: [测试损失对模型规模（$N$）和训练数据集规模（$D$）的变化（数据点仅作示意）。图中分别绘制了测试损失关于 $N$ 的函数 $cal(L) (N) = ( frac(N, 8.8 times 10^(13)) )^(-0.076)$ 以及关于 $D$ 的函数 $cal(L) (D) = ( frac(D, 5.4 times 10^(13)) )^(-0.095)$ ~@kaplan-etal:2020scaling。],
) <fig:power-law-scaling-for-model-size-and-dataset-size>

对该缩放定律的一种改进是在幂律中加入*不可约误差*项，此时 $cal(L) (x)$ 的形式为

$ cal(L) (x) &= a x^(b) + epsilon_(infinity) , $ <eq:scaling-laws-m2-form>

其中 $epsilon_(infinity)$ 是考虑未知变量所致误差的不可约误差，即使 $x arrow.r infinity$ 也存在。@eq:scaling-laws-m2-form 是建模 LLM 缩放定律最广泛使用的形式之一。例如，#cite(<rosenfeld-etal:2020constructive>, form: "prose") 提出了同时包含模型缩放和数据集缩放的缩放定律：

$ cal(L) (N,D) &= a N^(b) + c D^(d) + epsilon_(infinity). $

这种形式的一个例子是 Chinchilla 缩放定律，它表明每个词元的测试损失是 $N$ 和 $D$ 的反幂律函数之和加上额外的不可约误差项。#cite(<hoffmann-etal:2022training>, form: "prose") 将该缩放定律表示为

$ cal(L) (N,D) &= underbrace(frac(406.4, N^(0.34)), "模型缩放") + underbrace(frac(410.7, D^(0.28)), "数据集缩放") + underbrace(1.69, "不可约误差"). $

上述所有缩放定律都基于单调函数，因此不能覆盖具有拐点的函数（如双下降曲线）。为此，研究人员探索了更复杂的函数来拟合学习曲线，例如见 #cite(<alabdulmohsin-etal:2022revisiting>, form: "prose") 和 #cite(<caballero-etal:2023broken>, form: "prose") 的工作。

缩放定律的意义在于为 LLM 研究提供方向性指导：如果我们仍处于幂律曲线区域，使用更多资源训练更大模型是非常有前景的方向。虽然该结果迫使大型研究机构和公司投入巨资计算资源训练更大模型（代价非常昂贵），缩放定律持续推动着 AI 边界向前拓展。另一方面，理解缩放定律有助于研究人员在训练 LLM 时做出明智决策，例如给定手头计算资源可以估计 LLM 的最终性能。

关于本节缩放定律的最后一点说明：对 LLM 而言，更低的测试损失并不总是意味着在所有下游任务上表现更好。适配 LLM 还需微调和提示等若干步骤，这些可能影响最终结果。因此不同下游任务的缩放定律在实践中可能有所不同。

== 长序列建模 <sec:long-sequence-modeling>

我们已经看到，在大规模训练中，通过扩大数据和计算资源可以开发更强大的语言模型；但缩放也可以沿其他维度发生。例如，在许多现代应用中，LLM 常需要适配以处理很长的序列。常见场景是在标准长度文本上预训练 LLM，随后将其应用于远超预训练所见长度的序列。这里用 $op("Pr") (bold(y)|bold(x))$ 表示生成文本的条件概率，其中 $bold(x)$ 是上下文，$bold(y)$ 是生成文本。广义而言，长序列建模问题可分为三类：

- *长上下文文本生成*（即 $bold(x)$ 是长序列），例如为长文档生成简短摘要。
- *长文本生成*（即 $bold(y)$ 是长序列），例如根据几个关键词生成完整故事。
- *长上下文且长文本生成*（即 $bold(x)$ 和 $bold(y)$ 都是长序列），例如生成一篇长文档的中译英译文。

近年来，NLP 研究人员更关注在涉及极长输入文本的任务上应用和评估 LLM。想象一个 LLM 阅读包含数万行代码的 C++ 源文件，并概述该源文件对应程序的功能。这类能够处理广泛文本上下文的模型通常称为*长上下文 LLM*。本节将限制在长上下文 LLM 上，但所讨论方法可用于其他问题。

对 Transformer 而言，处理长序列计算开销很大，因为自注意力的计算成本随序列长度二次增长，使训练和部署这类模型处理很长输入变得不可行。两条研究路线尝试使 Transformer 适应长上下文语言建模：

- 第一条探索高效训练方法和模型架构，从长序列数据中学习自注意力模型。
- 另一条使预训练 LLM 通过适度微调或无需微调处理长序列。

这里简要讨论前者，因为可在高效 Transformer 架构的一般讨论中找到~@Tay-etal:2020efficient @xiao-and-zhu:2023introduction；重点讨论后者，突出近期 LLM 中的流行方法，并讨论这些长序列模型的优势与局限。

=== 硬件与并行计算优化

首先从高性能计算角度考虑对标准 Transformer 模型的改进。其中大多数改进虽非专门为 LLM 设计，但已广泛应用于各种深度学习模型~@kim-etal:2023full。一种常用方法是采用降低精度的数据格式。例如，模型可使用 16 位浮点（FP16/BF16）甚至 8 位整数（INT8）量化，而不使用标准 32 位浮点（FP32）运算。使用这些低精度数据类型可提高计算效率和内存吞吐量，从而更容易处理更长序列。另一种方法是通过硬件感知技术改进 Transformer，例如在现代 GPU 上，使用 IO 感知的自注意力实现可提高 Transformer 效率~@dao-etal:2022flashattention @kwon-etal:2023efficient。

处理长序列的另一种方式是通过序列并行~@li-etal:2023sequence @korthikanti-etal:2023reducing。具体地，考虑位置 $i$ 的查询 $bold(q)_(i)$ 关注键 $bold(K)$ 和值 $bold(V)$ 的一般问题。我们可以沿序列维度（即按行）划分 $bold(K)$，得到一组子矩阵 $brace.l bold(K)^([1]),dots.c,bold(K)^([n_(u)])brace.r$，每个对应序列的一个片段；类似地可得到 $bold(V)$ 的子矩阵 $brace.l bold(V)^([1]),dots.c,bold(V)^([n_(u)])brace.r$。然后将每对 $bold(K)^([u])$ 和 $bold(V)^([u])$ 分配给一个计算节点（如 GPU 集群中的一块 GPU），被分配的节点可并行运行，从而使注意力操作并行化。

回顾自注意力模型的输出可写为

$ op("Att")_(upright("qkv")) (bold(q)_(i),bold(K),bold(V)) &= sum_(j=0)^(m-1) alpha_(i,j) bold(v)_(j) , $ <eq:seq-parallel-qkv>

其中 $alpha_(i,j)$ 是位置 $i$ 与 $j$ 之间的注意力权重。在 Transformer 中，$alpha_(i,j)$ 通过归一化 $bold(q)_(i)$ 与 $bold(k)_(j)$ 的缩放点积得到。令 $beta_(i,j)$ 表示 $bold(q)_(i)$ 与 $bold(k)_(j)$ 之间的注意力分数，有

$ beta_(i,j) &= frac(bold(q)_(i) dot.op bold(k)_(j), sqrt(d)) + upright("Mask") (i,j), $

其中 $upright("Mask") (i,j)$ 是位置对 $(i,j)$ 的因果掩码值。然后定义注意力权重 $alpha_(i,j)$ 为

$ alpha_(i,j) &= op("Softmax") (beta_(i,j)) \
  &= frac(exp (beta_(i,j)), sum_(j') exp (beta_(i,j'))) . $ <eq:seq-parallel-att-weight>

在每个计算节点上都需要实现这些方程。给定分配给该节点的键和值，计算@eq:seq-parallel-att-weight 右侧的分子（即 $exp (beta_(i,j))$）很直接，因为所需信息都存储在该节点上；但计算分母需要对所有 $j'$ 求和 $exp (beta_(i,j'))$，这需要与其他节点传输数据。为说明，假设 $bold(v)_(j)$ 和 $bold(k)_(j)$ 放在节点 $u$ 上，可将@eq:seq-parallel-att-weight 改写为

$ &alpha_(i,j) \
  &= frac(overbrace(exp (beta_(i,j)), "节点 u"), underbrace(sum_(bold(k)_(j') in bold(K)^([1])) exp (beta_(i,j')), "节点 1") + dots.c + underbrace(sum_(bold(k)_(j') in bold(K)^([u])) exp (beta_(i,j')), "节点 u") + dots.c + underbrace(sum_(bold(k)_(j') in bold(K)^([n_(u)])) exp (beta_(i,j')), "节点 n_(u)")) , $ <eq:seq-parallel-att-weight-distributed>

其中记号 $bold(k)_(j') in bold(K)^([u])$ 表示 $bold(k)_(j')$ 是 $bold(K)^([u])$ 的一个行向量。在直接实现中，首先在相应节点上分别执行求和 $brace.l sum_(bold(k)_(j') in bold(K)^([u])) exp (beta_(i,j')) brace.r$，然后从不同节点收集这些求和结果合并为最终结果。这在并行处理语境中对应于集合操作；此类操作有许多高效实现（如 all-reduce 操作），因此所有 $exp (beta_(i,j))$ 值之和可用集合通信工具包中的优化例程计算。

给定注意力权重 $brace.l alpha_(i,j)brace.r$，随后使用@eq:seq-parallel-qkv 计算注意力结果。问题可重新表示为

$ &op("Att")_(upright("qkv")) (bold(q)_(i),bold(K),bold(V)) \
  &= underbrace(sum_(bold(v)_(j') in bold(V)^([1])) alpha_(i,j') bold(v)_(j'), "节点 1") + dots.c + underbrace(sum_(bold(v)_(j') in bold(V)^([u])) alpha_(i,j') bold(v)_(j'), "节点 u") + dots.c + underbrace(sum_(bold(v)_(j') in bold(V)^([n_(u)])) alpha_(i,j') bold(v)_(j'), "节点 n_(u)") . $ <eq:seq-parallel-qkv-distributed>

与@eq:seq-parallel-att-weight-distributed 类似，@eq:seq-parallel-qkv-distributed 可在并行处理中作为归约操作实现：首先在不同节点上同时执行值的加权求和，然后通过集合操作收集这些节点的结果。

注意虽然本节主要关注长序列建模，但序列并行的大部分动机来自深度网络的分布式训练方法（见第 @sec:llm-distributed-training 节）。因此这些方法的实现可以建立在相同的并行处理库上。

=== 高效架构

将 Transformer 应用于长序列的一个困难是标准自注意力在时间和内存复杂度上随序列长度二次增长。此外，自回归生成需要维护*键值缓存*（或 *KV 缓存*），其大小随处理的词元增多而增加。虽然 KV 缓存占用随序列长度线性增长，但对于极长上下文，该内存需求变得难以承受，使标准 LLM 部署不切实际。因此，长上下文 LLM 的模型架构通常偏离标准 Transformer，转而开发更高效的变体和替代方案。

一种方法是用稀疏注意力替代标准自注意力。这类模型受到以下观察的启发：长序列中的注意力分布往往高度偏斜，因此只有一小部分词元显著影响任何给定词元的上下文。于是可以剪除绝大部分注意力权重，以高度压缩的形式表示该机制。为说明，考虑标准自注意力形式：

$ op("Att")_(upright("qkv")) (bold(Q),bold(K),bold(V)) &= alpha (bold(Q),bold(K)) bold(V) , $ <eq:qkv-attention-attention-weights>

其中注意力权重矩阵 $alpha (bold(Q),bold(K)) in bb(R)^(m times m)$ 由下式得到：

$ alpha (bold(Q),bold(K)) &= op("Softmax") (frac(bold(Q) bold(K)^(top), sqrt(d)) + bold("Mask")) \
  &= mat(delim: "[", alpha_(0,0), 0, 0, dots.c, 0; alpha_(1,0), alpha_(1,1), 0, dots.c, 0; alpha_(2,0), alpha_(2,1), alpha_(2,2), dots.c, 0; dots.v, dots.v, dots.v, dots.down, dots.v; alpha_(m-1,0), alpha_(m-1,1), alpha_(m-1,2), dots.c, alpha_(m-1,m-1)). $

每个行向量 $mat(delim: "[", alpha_(i,0), dots.c, alpha_(i,i), 0, dots.c, 0)$ 对应于词元上的一个分布，表示第 $i$ 个词元如何关注其他词元。由于语言模型只根据左侧上下文预测下一个词元，通常将位置 $i$ 的注意力模型输出写为

$ op("Att")_(upright("qkv")) (bold(q)_(i),bold(K)_(<= i),bold(V)_(<= i)) &= mat(delim: "[", alpha_(i,0), dots.c, alpha_(i,i)) mat(delim: "[", bold(v)_(0); dots.v; bold(v)_(i)) \
  &= sum_(j = 0)^(i) alpha_(i,j) bold(v)_(j), $

其中 $bold(K)_(<= i) = mat(delim: "[", bold(k)_(0); dots.v; bold(k)_(i))$ 和 $bold(V)_(<= i) = mat(delim: "[", bold(v)_(0); dots.v; bold(v)_(i))$ 是截至位置 $i$ 的键和值。

在标准自注意力中，向量 $mat(delim: "[", alpha_(i,0), dots.c, alpha_(i,i))$ 被假设为稠密的，即几乎所有有效条目都非零。在稀疏注意力中，只计算这些条目的预定义子集，其余条目显式忽略（置零）。令 $G subset.eq brace.l 0,dots.c,i brace.r$ 表示活动（非零）条目的索引集，则稀疏注意力模型在位置 $i$ 的输出为

$ op("Att")_(upright("sparse")) (bold(q)_(i),bold(K)_(<= i),bold(V)_(<= i)) &= sum_(j in G) alpha'_(i,j) bold(v)_(j). $

这里 $brace.l alpha'_(i,j)brace.r$ 在 $G$ 上归一化，因此其值不同于原始注意力权重（实际上 $alpha'_(i,j) > alpha_(i,j)$）。模型的稀疏性由 $G$ 的大小决定。不同稀疏注意力模型的区别在于定义 $G$ 的方式。一种简单方法基于启发式设计的模式定义 $G$，例如一种广泛使用的模式让 $G$ 覆盖位于位置 $i$ 附近的词元窗口~@parmar-etal:2018image。

虽然稀疏注意力通过稀疏操作减少计算，但这类模型仍有明显局限：推断期间需保留整个 KV 缓存（即 $bold(K)_(<= i)$ 和 $bold(V)_(<= i)$）。若序列很长，存储缓存会非常耗内存。为此可考虑另一类不显式保留 KV 缓存的注意力模型，线性注意力就是其中一种~@katharopoulos-etal:2020transformers。它使用核函数 $phi (dot.op)$ 将每个查询和键映射到特征空间，分别得到 $bold(q)'_(i) = phi (bold(q)_(i))$ 和 $bold(k)'_(i) = phi (bold(k)_(i))$。通过用线性形式替代 Softmax 归一化#footnote[在该变换后的新空间中，Softmax 归一化可转化为简单的缩放归一化。]，所得注意力模型形式为

$ op("Att")_(upright("qkv")) (bold(q)_(i),bold(K)_(<= i),bold(V)_(<= i)) &approx op("Att")_(upright("linear")) (bold(q)'_(i),bold(K)'_(<= i),bold(V)_(<= i)) \
  &= frac(bold(q)'_(i) mu_(i), bold(q)'_(i) nu_(i)), $

其中 $mu_(i)$ 和 $nu_(i)$ 以循环方式计算：

$ mu_(i) &= mu_(i-1) + {bold(k)'}_(i)^(top) bold(v)_(i) $ <eq:linear-attention-mu-llm>
$ nu_(i) &= nu_(i-1) + {bold(k)'}_(i)^(top) . $ <eq:linear-attention-nu-llm>

$mu_(i)$ 和 $nu_(i)$ 可视为截至位置 $i$ 的历史摘要。该模型的一个好处是无需显式存储所有过去的键和值，只需使用最新的表示 $mu_(i)$ 和 $nu_(i)$，因此每步计算成本为常数，模型可轻松扩展到处理长序列。

事实上，当我们采用循环模型的视角时，这种长序列建模的序列化方法自然出现。循环模型每次读取一个词元（或少量词元），用这些输入更新循环状态，然后在下一个词元到来前丢弃它们；每一步的输出仅基于循环状态而非所有先前状态，内存占用由固定大小的循环状态决定。循环模型可用于数据以流形式到达且可在任意时间步预测的实时学习场景。在 NLP 中，将循环模型应用于语言建模是学习序列表示最早的尝试之一。尽管 Transformer 已成为 LLM 的基础架构，循环模型仍然是强大的模型，尤其对于开发高效 LLM。例如，循环模型尤其是 Mamba 等现代状态空间模型~@gu-and-dao:2023mamba 在语言建模中重新兴起，并被重新视为 Transformer 的有前景替代方案。

@fig:comparison-of-efficient-llm-architectures 比较了本小节讨论的模型。由于这些模型以及其他未提及的模型已在相关综述中广泛讨论~@Tay-etal:2020efficient @xiao-and-zhu:2023introduction，这里不再展开更详尽的讨论。

#figure(
  image("../images/figure-long-context-llm-architectures.svg", width: 100%),
  caption: [自注意力、稀疏注意力、线性注意力和循环模型的示意图。蓝色方框 = 用于产生位置 $i$ 输出的缓存状态；$f(dot.op)$ = 循环单元。],
) <fig:comparison-of-efficient-llm-architectures>

=== 缓存与内存 <sec:long-context-cache-and-memory>

基于标准 Transformer 架构的 LLM 采用全局（稠密）注意力机制。在自回归推断期间，这些模型需要存储整个左侧上下文以预测未来词元，这要求 KV 缓存保留所有先前生成词元的表示（即键和值）。因此该缓存的内存占用随推断进行线性增长。前面几节讨论了通过稀疏注意力、线性注意力等高效注意力算法缓解上下文瓶颈的方法。一个相关的替代方法是通过辅助记忆模块显式编码和压缩上下文。

==== 固定大小的 KV 缓存

一种直接方法是用固定大小的记忆模型表示键和值。假设有一个保留上下文信息的记忆 $upright("Mem")$，可将位置 $i$ 的注意力操作写成一般形式

$ op("Att") (bold(q)_(i),upright("Mem")) &= op("Att")_(upright("qkv")) (bold(q)_(i),bold(K)_(<= i),bold(V)_(<= i)). $

在该模型中，$upright("Mem")$ 就是 KV 缓存，即 $upright("Mem") = (bold(K)_(<= i), bold(V)_(<= i))$，因此 $upright("Mem")$ 的大小由 $i$ 决定。若将 $upright("Mem")$ 定义为固定大小，则执行 $op("Att") (bold(q)_(i),upright("Mem"))$ 的成本将是固定的。设计 $upright("Mem")$ 有几种替代方式。

- 最简单的方法之一是考虑固定大小的先前键值窗口，于是 $upright("Mem")$ 为

$ upright("Mem") &= (bold(K)_([i - n_(c) + 1,i]),bold(V)_([i - n_(c) + 1,i])), $

其中 $n_(c)$ 表示窗口大小。记号 $bold(K)_([i - n_(c) + 1,i])$ 和 $bold(V)_([i - n_(c) + 1,i])$ 表示位置 $i-n_(c)+1$ 到 $i$ 的键和值#footnote[更形式化地，$bold(K)_([i - n_(c) + 1,i]) = mat(delim: "[", bold(k)_(i - n_(c) + 1); dots.v; bold(k)_(i))$，$bold(V)_([i - n_(c) + 1,i]) = mat(delim: "[", bold(v)_(i - n_(c) + 1); dots.v; bold(v)_(i))$。为记号简洁，有时将 $bold(K)_([i - n_(c) + 1,i])$ 记为 $brace.l bold(k)_(i - n_(c) + 1),dots.c,bold(k)_(i)brace.r$，将 $bold(V)_([i - n_(c) + 1,i])$ 记为 $brace.l bold(v)_(i - n_(c) + 1),dots.c,bold(v)_(i)brace.r$。]。该模型可视为一种局部注意力模型。
- 也可以将 $upright("Mem")$ 定义为一对摘要向量，从而得到更压缩的历史表示。总结先前键值的一种简单方式是使用这些向量的滑动平均。例如，将 $upright("Mem")$ 定义为前 $n_(c)$ 个键和值的无加权滑动平均：

$ upright("Mem") &= (frac(sum_(j=i - n_(c) + 1)^(i) bold(k)_(j), n_(c)) , frac(sum_(j=i - n_(c) + 1)^(i) bold(v)_(j), n_(c)) ). $

或者使用加权滑动平均：

$ upright("Mem") &= ( frac(sum_(j=i - n_(c) + 1)^(i) beta_(j - i + n_(c)) bold(k)_(j), sum_(j=1)^(n_(c)) beta_(j)) , frac(sum_(j=i - n_(c) + 1)^(i) beta_(j - i + n_(c)) bold(v)_(j), sum_(j=1)^(n_(c)) beta_(j)) ). $

这里 $brace.l beta_(1),dots.c,beta_(n_(c))brace.r$ 是系数，可作为模型参数学习或通过启发式确定。例如可设为递增系数（即 $beta_(1) < beta_(2) < dots.c < beta_(n_(c) -1) < beta_(n_(c))$），以赋予更接近 $i$ 的位置更大权重。我们可以将滑动平均扩展到包含截至 $i$ 的所有位置，得到键和值的累积平均：

$ upright("Mem") &= ( frac(sum_(j=0)^(i) bold(k)_(j), i+1), frac(sum_(j=0)^(i) bold(v)_(j), i+1) ). $

一般而言，累积平均可写成递归形式：

$ upright("Mem")_(i) &= frac((bold(k)_(i),bold(v)_(i)) + i dot.op upright("Mem")_(i-1), i + 1), $

其中 $upright("Mem")_(i)$ 和 $upright("Mem")_(i-1)$ 分别表示当前位置和先前位置上的累积平均。该模型的一个优点是推断期间只需存储单个键值对，而不必存储所有键值对。注意上述记忆模型与循环模型相关，更先进的技术已被用于开发 Transformer 中自注意力机制的替代方案~@ma-etal:2023mega。
- 记忆 $upright("Mem")$ 也可以是一个神经网络：每一步它同时接收记忆的先前输出和模型的当前状态作为输入，产生新的记忆输出。该神经网络可表述为函数

$ upright("Mem") &= upright("Update") (S_(upright("kv")), upright("Mem")_(upright("pre"))) . $ <eq:long-seq-mem-update>

这里 $upright("Mem")$ 和 $upright("Mem")_(upright("pre"))$ 分别表示当前步和上一步的记忆输出，$S_(upright("kv"))$ 是一组键值对，表示模型的近期状态。该形式很通用，可通过选择不同的 $upright("Update") (dot.op)$ 和 $S_(upright("kv"))$ 配置开发各种记忆模型。例如，若 $S_(upright("kv"))$ 仅包含最新键值对 $(bold(k)_(i),bold(v)_(i))$ 且 $upright("Update") (dot.op)$ 定义为循环单元，则@eq:long-seq-mem-update 可表示为一个类 RNN 模型：

$ upright("Mem") &= f((bold(k)_(i),bold(v)_(i)), upright("Mem")_(upright("pre"))), $

其中 $f(dot.op)$ 是循环单元。出于效率考虑，递归也可应用于段级建模：将序列划分为若干段，并将 $S_(upright("kv"))$ 视为一个段，对 $upright("Update") (dot.op)$ 应用循环模型将得到在段上操作的记忆模型。一个特例是将 $upright("Update") (dot.op)$ 定义为 FIFO 函数，将 $S_(upright("kv"))$ 加入记忆并从记忆中移除最旧的键值段：

$ upright("Mem") &= upright("FIFO") (S_(upright("kv")), upright("Mem")_(upright("pre"))). $

考虑一个包含两段的记忆：一段为当前段，一段为前一段。在注意力操作中，每个位置可访问最近两个连续段中的历史键值对。虽然概念简单，这种滑动分块局部记忆及其变体已被段级循环架构广泛采用~@dai-etal:2019transformer @hutchins-etal:2022block @bulatov-etal:2022recurrent。
- 上述记忆模型可扩展到包含多个记忆。该方法的一个例子是压缩 Transformer~@rae-etal:2020:compressive，它使用两种不同的固定大小记忆：一种建模局部上下文（记为 $upright("Mem")$），另一种建模并压缩长期历史（记为 $upright("CMem")$）。该模型的 KV 缓存是 $upright("Mem")$ 与 $upright("CMem")$ 的组合，注意力函数可写为

$ op("Att")_(upright("com")) (bold(q)_(i),upright("Mem"),upright("CMem")) &= op("Att")_(upright("qkv")) (bold(q)_(i), [upright("Mem"),upright("CMem")]), $

其中 $[upright("Mem"),upright("CMem")]$ 是 $upright("Mem")$ 与 $upright("CMem")$ 的组合记忆。与标准段级模型类似，压缩 Transformer 按块处理序列：每个段包含 $n_(s)$ 个连续词元，$S_(upright("kv"))^(k)$ 表示从第 $k$ 段生成的原始键值对。新段到来时，$upright("Mem")$ 通过 FIFO 队列更新：追加来自 $S_(upright("kv"))^(k)$ 的 $n_(s)$ 个新键值对，同时移除 $n_(s)$ 个最旧的键值对：

$ upright("Mem") &= upright("FIFO") (S_(upright("kv"))^(k), upright("Mem")_(upright("pre"))). $

被移出的键值对不会被丢弃，而是经过压缩网络：$n_(s)$ 个原始对压缩为更少的 $frac(n_(s), c)$ 个浓缩键值对。然后 $upright("CMem")$ 作为第二级 FIFO 队列，追加这 $frac(n_(s), c)$ 个压缩对并丢弃其最旧的 $frac(n_(s), c)$ 个条目以保持固定大小：

$ upright("CMem") &= upright("FIFO") (C_(upright("kv"))^(k), upright("CMem")_(upright("pre"))), $

其中 $C_(upright("kv"))^(k)$ 表示压缩键值对集合。压缩 Transformer 隐含地假设局部上下文应以最小信息损失显式表示，而长距离上下文可以更压缩。
- 我们已经看到全局和局部上下文都有用，且都可用注意力模型建模。这一观点促使注意力模型扩展到结合局部与长期记忆~@ainslie-etal:2020etc @zaheer-etal:2020big @gupta-berant:2020gmat。一种简单但广泛使用的方法是在注意力中纳入序列的前几个词元作为全局词元，通常与其他稀疏注意力模型结合使用。纳入全局词元的一个优点是它充当注意力汇（attention sink），吸收过多注意力分数，从而在上下文很大时稳定模型性能~@xiao-etal:2024efficient。然而一个缺点是使用固定大小的全局记忆可能导致信息损失：处理长序列时需要扩大 KV 缓存以充分表示上下文，但这又增加计算成本。

@fig:comparison-kv-cache-optimizations 展示了上述方法的示意图。注意虽然这里关注 KV 缓存优化，但该问题与上一节讨论的问题密切相关。迄今提到的所有方法都可宽泛地归为高效注意力方法，广泛应用于各种 Transformer 变体。

#figure(
  image("../images/figure-fixed-size-memory.svg", width: 100%),
  caption: [LLM 中固定大小 KV 缓存的示意图。蓝色方框表示 LLM 推断期间生成的键和值，绿色方框表示主记忆中存储或编码的键和值，橙色方框表示压缩记忆中存储或编码的键和值。],
) <fig:comparison-kv-cache-optimizations>

==== 基于记忆的模型

上面讨论的记忆建模基于对 KV 缓存的更新，所得模型通常称为*内部记忆*。现在考虑另一类模型，称为*外部记忆*，它独立运行以为 LLM 访问大规模上下文。其中许多方法源于*基于记忆的方法*，这一概念在经典机器学习中已被广泛研究~@Bishop:2006。一个常见例子是最近邻算法：我们将上下文表示存储在数据存储中，并查询它以找到最相似的已存储表示；然后利用检索到的上下文表示增强当前查询的注意力机制。

这里考虑 *$k$ 近邻*（*$k$-NN*）方法，它是基于记忆的方法中最流行的之一。由于本节关注语言建模，我们将数据存储中的样本定义为对应于某个上下文状态的键值对。注意这里“上下文”是宽泛概念，不仅指文本生成中的序列前缀。例如，可以将整个数据集视为预测词元的上下文，这使我们能在一组序列中检索最相似的上下文，而不是仅在给定序列前缀中检索。虽然本小节仍限制在单序列的上下文建模，但讨论更一般的情形。

假设有一组键 $brace.l bold(k)_(j)brace.r$ 及其对应的值 $brace.l bold(v)_(j)brace.r$，并将这些键值对存储在向量数据库#footnote[向量数据库（或向量存储）是一种数据库，提供高度优化的检索接口，用于查找与查询向量紧密匹配的已存储向量。]中。对于每个查询 $bold(q)_(i)$，我们通过增大以 $bold(q)_(i)$ 为中心的球半径来找到其 $k$ 个最近邻，直到球包含 $brace.l bold(k)_(j)brace.r$ 中的 $k$ 个数据点。这得到 $k$ 个键及其对应值的集合，记为 $upright("Mem")_(k upright("nn"))$。如前，令 $upright("Mem")$ 表示查询的局部记忆，例如邻近词元的 KV 缓存；目标是使查询 $bold(q)_(i)$ 同时关注局部记忆 $upright("Mem")$ 与长期记忆 $upright("Mem")_(k upright("nn"))$。将两者纳入注意力模型当然有几种方式：例如简单合并为单一 KV 缓存 $[upright("Mem"),upright("Mem")_(k upright("nn"))]$，并通过标准 QKV 注意力让 $bold(q)_(i)$ 关注它；或者分别使用 $upright("Mem")$ 和 $upright("Mem")_(k upright("nn"))$ 进行注意力。后者的一个例子是 #cite(<wu-etal:2021memorizing>, form: "prose") 开发的模型，它线性组合两种注意力：

$ op("Att") (bold(q)_(i),upright("Mem"),upright("Mem")_(k upright("nn"))) &= bold(g) ⊙ op("Att")_(upright("local")) + (1 - bold(g)) ⊙ op("Att")_(k upright("nn")) \
  op("Att")_(upright("local")) &= op("Att") (bold(q)_(i),upright("Mem")) \
  op("Att")_(k upright("nn")) &= op("Att") (bold(q)_(i),upright("Mem")_(k upright("nn"))). $

这里 $bold(g) in bb(R)^(d)$ 是系数向量，可以是学习得到的门控输出。

给定上述基于 $k$-NN 的记忆模型，剩余任务是确定哪些键值对保留在数据存储中。对于标准语言建模任务，我们将序列中先前见过的词元视为上下文，因此可将所有这些词元的键和值加入数据存储；此时得到的基于 $k$-NN 的注意力模型本质上等价于稀疏注意力模型~@gupta-etal:2021memory。

或者可将上下文从一条序列扩展到一组序列：例如收集训练数据集中所有序列的键值对并加入数据存储以建模更大上下文，从而 LLM 可基于广义上下文预测词元。该方法的问题是若涉及许多序列，计算成本可能很大。由于这些序列是训练数据的一部分，可在运行 LLM 前为数据存储中的向量构建和优化索引，从而可以非常高效地检索相似向量，如同现代向量数据库通常实现的那样。

事实上，上述所有方法都代表了更广泛的检索增强范式。除了将检索到的向量直接注入注意力机制，还可在输出分布层面应用检索。一个典型应用是 *$k$-NN 语言建模*（*$k$-NN LM*）~@khandelwal-etal:2020generalization。其直觉是 Transformer 网络内相似的隐藏状态对跨不同上下文的相似下一个词元具有很强的预测性。在 $k$-NN LM 中，数据存储中的每一项存储为元组 $(bold(z),w)$，其中 $bold(z)$ 表示 LLM 在特定位置的最终隐藏状态，$w$ 表示该位置实际观察到的下一个词元。通常通过将整个训练数据集输入 LLM 离线构建该数据存储。

推断期间，给定序列前缀，LLM 生成当前隐藏状态 $bold(h)_(i)$。我们用 $bold(h)_(i)$ 查询数据存储，检索 $k$ 个最匹配的状态，得到元组集合 $brace.l (bold(z)_(1),w_(1)),dots.c,(bold(z)_(k),w_(k))brace.r$，目标词元 $brace.l w_(1),dots.c,w_(k)brace.r$ 作为参考输出。为利用这些参考，我们将检索距离转化为词表 $V$ 上的概率分布。令 $d(bold(h)_(i), bold(z)_(j))$ 为距离度量，则由 $k$-NN 检索分配给词元 $v in V$ 的概率质量通过聚合检索邻居的 softmax 归一化相似度计算：

$ op("Pr")_(k upright("nn")) (v|bold(h)_(i)) &prop sum_((bold(z)_(j), w_(j)) in "top-" k, w_(j) = v) exp (-d(bold(h)_(i), bold(z)_(j))). $ <eq:knn-lm-dist>

若词元 $v$ 未出现在检索到的 $k$ 个邻居中，其概率 $op("Pr")_(k upright("nn")) (v|bold(h)_(i))$ 为零。最后，使用可调超参数 $lambda in [0,1]$ 在此基于检索的分布与 LLM 分类头生成的标准参数分布 $op("Pr")_(upright("lm")) (dot.op|bold(h)_(i))$ 之间线性插值：

$ op("Pr") (dot.op|bold(h)_(i)) &= lambda dot.op op("Pr")_(k upright("nn")) (dot.op|bold(h)_(i)) + (1 - lambda) dot.op op("Pr")_(upright("lm")) (dot.op|bold(h)_(i)). $

然后像往常一样，可通过最大化概率 $op("Pr") (y|bold(h)_(i))$ 选择下一个词元 $y$。

与信息检索（IR）系统类似，数据存储可存储和检索文本数据。例如，可在具有全文索引的搜索引擎中存储一组文本文档，然后搜索与给定文本查询匹配的文档。将 IR 技术应用于 LLM 引出了称为*检索增强生成*（*RAG*）的通用框架。RAG 框架工作方式如下：我们以上下文 $bold(x)$ 作为查询，通过高效 IR 技术从数据存储中找到 $k$ 个最相关的文档块 $brace.l bold(c)_(1),dots.c,bold(c)_(k)brace.r$#footnote[实际应用中，查询通常由查询生成系统生成，该系统可能用词元变体和查询意图扩展查询。]。这些搜索结果通过提示模板 $g(dot.op)$ 与原始上下文结合#footnote[例如，模板可以是：]，产生增强后的 LLM 输入：

#promptbox[
  #align(center)[
    #h(4em) message = {\*$bold(c)_(1)$\*} $dots.c$ {\*$bold(c)_(k)$\*}

    #h(4em) input: {\*$bold(x)$\*}

    #h(4em) output: #blank(2em)
  ]
]

#uneq[$ bold(x)' &= g(bold(c)_(1),dots.c,bold(c)_(k),bold(x)). $]

@fig:comparison-external-memories 比较了 LLM 中不同外部记忆的使用。

#figure(
  image("../images/figure-knn-models-for-llms.svg", width: 100%),
  caption: [用于语言建模的外部记忆（或数据存储）示意图。],
) <fig:comparison-external-memories>

然后我们使用 $bold(x)'$ 作为上下文，用模型 $op("Pr") (bold(y)|bold(x)')$ 预测后续文本。RAG 的一个优点是无需修改 LLM 架构，而是通过额外的 IR 系统增强 LLM 输入。

==== 记忆容量

LLM 中的记忆模型，无论是简单的键值缓存还是外部数据存储，都可宽泛地视为上下文信息的编码器。理想情况下，在说某个记忆模型能代表词元预测的全部上下文之前，必须确保模型能准确重构该上下文的任何部分。标准 KV 缓存就是这样的模型，因为它保留完整序列历史；此时称模型具有充分（或无界）的上下文记忆容量。但在许多实际应用中，完全记忆并非必要，主要目标是使 LLM 能访问显著的上下文信息。因此开发了本节所述的高效压缩记忆模型。注意序列越长，低容量记忆模型越难捕捉关键上下文信息，因此处理长上下文时常直接扩大记忆容量。

虽然高容量记忆模型通常理想，但训练和部署计算成本高。一个具有挑战性的场景是词元以连续流到达，使上下文无限增长。为这种流式任务开发 LLM 很困难，因为需要在极长序列上训练 Transformer。一种潜在解决方案是使用非参数方法，如基于检索的方法。例如前面所述，可用向量数据库存储所有生成的键值对，从而通过外部记忆模型有效表示上下文。虽然该方法绕过了 Transformer 固有的上下文长度限制，但外部记忆模型的构建和维护带来显著计算开销；此外这些模型通常应用于上下文预先给出且在推断期间保持静态的问题，因此不适合动态、流式上下文建模。

在上下文大小持续增长的情况下，应用固定大小记忆模型是一种常用方法。例如在循环模型中，任意长度序列可摘要为一组隐藏状态，每步计算成本固定。虽然早期深度学习应用于 NLP 时发现循环模型不太擅长处理序列建模中的长距离依赖，但近期进展表明其变体现在能有效建模极长序列~@bulatov-etal:2022recurrent @hutchins-etal:2022block @munkhdalai-etal:2024leave @ma-etal:2024megalodon。

LLM 中的记忆容量没有统一的一般定义。一种简单方法可能考虑保留上下文信息使用了多少存储，例如记忆容量可由 Transformer 中 KV 缓存的大小或基于检索方法中向量数据库的大小定义。一个相关概念是模型复杂度。机器学习中有多种定义模型复杂度的方法，最简单的方法之一是计算参数数量；但需强调这里讨论的记忆模型主要用于存储信息，而非增加可训练参数，因此记忆容量大的模型不一定更复杂。尽管如此，实践中确定记忆模型的容量并不简单。一般而言，需要在最大化性能与控制内存占用之间权衡。

=== 跨头与跨层共享

在 Transformer 中，KV 缓存是一种可沿多个维度（如头、层和序列长度）动态调整的数据结构。例如，考虑一个 $L$ 层的 LLM，每层有 $tau$ 个注意力头，每个头产生 $d_(h)$ 维输出。推断期间我们存储多达 $m$ 个词元的键和值，该缓存机制的空间复杂度为 $O(L dot.op tau dot.op d_(h) dot.op m)$。如前所述，可通过为更少词元缓存键值来降低复杂度，例如滑动窗口注意力用固定大小窗口缓存局部上下文中的键值，其空间复杂度为 $O(L dot.op tau dot.op d_(h) dot.op m_(w))$，其中 $m_(w)$ 为窗口大小。

除了减小 $m$，还可以沿其他维度减小 KV 缓存大小。一种广泛使用的方法是在多头自注意力中实现跨头共享。回顾第 @sec:decoder-only-transformers 节：多头自注意力使用多组查询、键和值（每组称为一个头），每组照常执行 QKV 注意力机制，可表示为

$ upright("Output") &= upright("Merge") (upright("head")_(1),dots.c,upright("head")_(tau)) bold(W)^(upright("head")), $

其中 $upright("head")_(j) in bb(R)^(d_(h))$ 是第 $j$ 个头的输出，用标准 QKV 注意力函数计算：

$ upright("head")_(j) = op("Att")_(upright("qkv")) (bold(q)_(i)^([j]),bold(K)_(<= i)^([j]),bold(V)_(<= i)^([j])). $

这里 $bold(q)_(i)^([j])$ 表示位置 $i$ 的查询向量，$bold(K)_(<= i)^([j])$ 和 $bold(V)_(<= i)^([j])$ 表示截至位置 $i$ 的相应键矩阵和值矩阵，每个向量都投影到第 $j$ 个特征子空间。因此该多头注意力模型可解释为在一组特征子空间上并行执行注意力（见@fig:comparison-of-multihead-attention-models (b)）。KV 缓存需要保留所有这些头的键和值，即 $brace.l (bold(K)_(<= i)^([1]),bold(V)_(<= i)^([1])),dots.c,(bold(K)_(<= i)^([tau]),bold(V)_(<= i)^([tau]))brace.r$。

#figure(
  image("../images/figure-sharing-for-the-KV-cache.svg", width: 100%),
  caption: [基于不同多头与共享机制的 QKV 注意力示意图。(a) = 单头注意力，(b–e) = 多头注意力。],
) <fig:comparison-of-multihead-attention-models>

多头注意力模型的一种改进称为*多查询注意力*（*MQA*），它在头之间共享键和值，同时为每个头保留不同的查询~@shazeer:2019fast。MQA 中只有一组键和值 $(bold(K)_(<= i), bold(V)_(<= i))$，以及 $tau$ 个查询 $brace.l bold(q)_(i)^([1]),dots.c,bold(q)_(i)^([tau])brace.r$，每个对应不同头。对每个头有

$ upright("head")_(j) = op("Att")_(upright("qkv")) (bold(q)_(i)^([j]),bold(K)_(<= i),bold(V)_(<= i)). $

@fig:comparison-of-multihead-attention-models (c) 展示了该模型。通过共享键和值，KV 缓存大小为 $O(L dot.op d_(h) dot.op m)$。

*分组查询注意力*（*GQA*）是 Transformer 多头注意力和 MQA 的自然扩展~@ainslie-etal:2023gqa。在 GQA 中，头被分为 $n_(g)$ 组，每组对应一组共享的键和值，因此有 $n_(g)$ 组键值 $brace.l (bold(K)_(<= i)^([1]),bold(V)_(<= i)^([1])),dots.c,(bold(K)_(<= i)^([n_(g)]),bold(V)_(<= i)^([n_(g)]))brace.r$，见@fig:comparison-of-multihead-attention-models (d)。令 $g(j)$ 为第 $j$ 个头的组 id，GQA 模型可表示为

$ upright("head")_(j) = op("Att")_(upright("qkv")) (bold(q)_(i)^([j]),bold(K)_(<= i)^([g(j)]),bold(V)_(<= i)^([g(j)])). $

GQA 的 KV 缓存大小为 $O(L dot.op n_(g) dot.op d_(h) dot.op m)$。GQA 的一个优点是通过调整 $n_(g)$ 可在计算效率与模型表达能力之间权衡：当 $n_(g) = tau$ 时模型成为标准多头注意力；当 $n_(g) = 1$ 时成为 MQA 模型。

共享也可以跨层进行，这类方法属于共享权重和共享激活方法家族，已在 Transformer 中广泛使用~@dehghani-etal:2018universal @lan-etal:2020albert。例如，可以跨层共享 KV 激活或注意力权重，以减少计算和内存占用~@xiao-etal:2019sharing @brandon-etal:2024reducing。@fig:comparison-of-multihead-attention-models (e) 展示了该方法，其中某层的查询直接访问较低层的 KV 缓存。

=== 位置外推与插值

由于 Transformer 层对输入具有顺序不变性，需要某种方式在输入词元中编码位置信息。通常将位置嵌入加到词元嵌入上，然后将组合后的嵌入输入 Transformer 层堆叠。此时位置 $i$ 的嵌入可表示为

$ bold(e)_(i) &= bold(x)_(i) + upright("PE") (i) , $ <eq:long-context-pe-base>

其中 $bold(x)_(i) in bb(R)^(d)$ 表示词元嵌入，$upright("PE") (i) in bb(R)^(d)$ 表示位置 $i$ 的位置嵌入。由于词元嵌入 $bold(x)_(i)$ 与位置无关，位置嵌入 $upright("PE") (i)$ 编码了词元的绝对或相对上下文。一种直接实现是将 $upright("PE") (i)$ 视为一组可学习变量，与其余模型参数联合训练，使模型能为每个离散位置学习唯一的向量表示，从而根据词元在序列中出现的位置区分它们。

当推断时遇到的序列长度与训练时所见长度相近时，使用学习向量表示绝对位置效果尚可。但在实际 LLM 预训练中，受计算可行性限制必须对训练序列施以严格的最大长度限制（如 $m_(l)$），而下游部署时又常希望将训练好的模型应用于显著更长的序列。此时使用学习位置嵌入有明显缺点：训练阶段未观察到的位置没有训练好的嵌入。

建模位置信息的另一种替代方法是开发能够泛化的位置嵌入：一旦训练完成，嵌入模型可用于处理更长序列。假设在最大长度为 $m_(l)$ 的序列上训练位置嵌入模型，并希望将训练好的模型应用于长度为 $m$（$m ≫ m_(l)$）的序列。如果模型仅在有限位置范围上训练，那么它无法处理该范围之外的新数据。@fig:pe-for-a-range-of-positions (a) 展示了一个例子：若学习到的嵌入模型缺乏外推能力，就无法建模训练域之外的数据点。

#figure(
  image("../images/figure-positional-embedding-extrapolation-and-interpolation.svg", width: 100%),
  caption: [不同位置嵌入行为在序列长度连续统上的示意图。蓝色点表示训练期间显式观察到的位置，红色点表示推断时遇到的未见位置。子图 (a) 中嵌入模型记住了训练域而无法泛化；子图 (b) 和 (c) 中模型分别通过外推和插值成功泛化到未见长度。],
) <fig:pe-for-a-range-of-positions>

使位置嵌入模型泛化的方法有几种，可分为两类。

- *外推*。在已观察数据点（即位置）上学习的模型可直接用于为超出原始范围的数据点赋予有意义的值。例如，若模型学习到位置 $brace.l 1, dots.c, 10 brace.r$ 上的连续函数关系，理论上可计算同一函数在位置 15 处的值，并保持相对于先前词元的正确相对距离和几何性质。@fig:pe-for-a-range-of-positions (b) 说明了这一概念：拟合训练域的函数平滑延伸以估计分布外坐标的值。
- *插值*。该方法将更大范围的数据点映射到原始观察范围内。例如，假设有一个为范围 $[1,10]$ 设计的模型，当给定新范围 $[1,20]$ 时，可将每个数除以 2 缩放到 $[1,10]$ 内，从而用训练于 $[1,10]$ 的模型描述扩大到 $[1,20]$ 的数据点。@fig:pe-for-a-range-of-positions (c) 说明了该方法。

事实上，许多系统中的位置嵌入已实现一定程度的泛化。例如，最常见的正弦编码使用正弦和余弦函数，可自然延伸到任意长度序列。虽然该方法看似直接简单，但显著延长待处理序列时表现不佳。本小节将讨论基于外推或插值的几种替代方法。

==== 带可学习偏置的注意力

@eq:long-context-pe-base 的一个问题是嵌入模型独立处理每个词元，因而忽略不同词元之间的距离。该模型的常见改进称为相对位置嵌入，即考虑词元之间的成对关系~@shaw-etal:2018self。其总体思想是计算任意一对位置之间的偏移并将其纳入自注意力模型。带相对位置嵌入的最简单自注意力形式之一为

$ op("Att")_(upright("qkv")) (bold(q)_(i),bold(K)_(<= i),bold(V)_(<= i)) &= sum_(j=0)^(i) alpha (i,j) bold(v)_(j) \
  alpha (i,j) &= op("Softmax") (frac(bold(q)_(i) bold(k)_(j)^(top) + {upright("PE") (i,j)}, sqrt(d)) + upright("Mask") (i,j) ). $ <eq:attention-weight-base-T5>

该模型与原始自注意力模型的唯一区别是在查询-键乘积中加入偏置项 $upright("PE") (i,j)$。直观上，$upright("PE") (i,j)$ 可解释为位置对 $i$ 和 $j$ 的距离惩罚：随着 $i$ 与 $j$ 之间距离增大，$upright("PE") (i,j)$ 减小。

$upright("PE") (i,j)$ 可以有几种不同定义。这里考虑 T5 版本的相对位置嵌入，称为 T5 偏置~@raffel-etal:2020exploring。对每对查询 $bold(q)_(i)$ 和键 $bold(k)_(j)$，它们之间的偏移定义为#footnote[在语言建模中，查询只能关注其左侧上下文，因此 $i - j >= 0$。在更一般的自注意力情形中，词元可关注序列中所有词元，当 $i < j$ 时可能出现负偏移。]

$ d(i,j) &= i - j. $

对偏置 $upright("PE") (i,j)$ 的一种朴素表述是为每个可能的离散偏移分配不同的可学习标量，即 $upright("PE") (i,j) = u_(i-j)$，其中 $u_(i-j)$ 是与精确距离 $i - j$ 绑定的参数。然而简单地为每个偏移赋唯一值会将模型限制在训练中观察到的偏移范围内：当 $i-j$ 大于训练的最大偏移时，模型无法泛化。

T5 偏置推广了这一方法：不再为每个可能整数偏移分配唯一参数，而是将这些位置偏移分组为不同的“桶”，映射到同一桶的所有偏移共享一个可学习参数。具体而言，给定 $n_(b)$ 个桶，分配策略定义如下：

- 对于前半部分桶（索引 $0$ 到 $floor.l frac(n_(b), 2) floor.r - 1$），映射是一一对应的：每个偏移映射到唯一桶，桶 $0 arrow.l.r$ 偏移 0，桶 $1 arrow.l.r$ 偏移 1，依此类推，线性映射可表示为 $b(i - j) = i - j$。
- 对于其余半数桶（索引 $floor.l frac(n_(b), 2) floor.r$ 到 $n_(b) - 1$），桶大小按对数增长，因此更大偏移被分到逐渐更宽的区间。对于偏移 $i - j >= floor.l frac(n_(b), 2) floor.r$，桶索引计算为：

$ b(i - j) &= floor.l frac(n_(b), 2) floor.r + floor.l frac(log (i - j) - log (floor.l frac(n_(b), 2) floor.r), log (upright("dist")_(upright("max"))) - log (floor.l frac(n_(b), 2) floor.r)) dot.op (n_(b) - floor.l frac(n_(b), 2) floor.r - 1) floor.r, $

其中 $upright("dist")_(upright("max"))$ 是超参数，表示最大期望偏移阈值。
- 当 $i - j >= upright("dist")_(upright("max"))$ 时，偏移被截断并放入最后一个桶 $n_(b) - 1$。换言之，该桶作为兜底，容纳超出期望序列长度的任意大距离。

综合起来，分桶函数定义为

#uneq[$ &b(i - j) \
  &= cases(i - j & "若 " 0 <= i - j < floor.l frac(n_(b), 2) floor.r, min (n_(b) - 1, floor.l frac(n_(b), 2) floor.r + floor.l frac(log (i - j) - log (floor.l frac(n_(b), 2) floor.r), log (upright("dist")_(upright("max"))) - log (floor.l frac(n_(b), 2) floor.r)) dot.op (n_(b) - floor.l frac(n_(b), 2) floor.r - 1) floor.r ) & "若 " i - j >= floor.l frac(n_(b), 2) floor.r.) $]

@fig:qk-distances-in-buckets-T5 展示了这些桶的示意。可以看到前半部分桶中每个桶只对应一个 $i - j$ 值，而后半部分桶大小随 $i - j$ 增大而增加，最后一个桶用于处理任意长度序列。

#figure(
  image("../images/figure-T5-buckets.svg", width: 100%),
  caption: [T5 模型中将查询-键偏移分配到桶的示意图（$n_(b) = 32$，$upright("dist")_(upright("max"))=1024$）。方框表示桶。前半部分桶使用固定桶大小，后半部分桶按对数增大桶大小，最后一个桶包含前面桶未覆盖的所有查询-键偏移。],
) <fig:qk-distances-in-buckets-T5>

所有映射到同一桶 $b(i-j)$ 的相对距离共享相同的可学习偏置标量 $u_(b(i-j))$。将 $upright("PE") (i,j) = u_(b(i-j))$ 代入@eq:attention-weight-base-T5，最终注意力权重计算为#footnote[注意在 #cite(<raffel-etal:2020exploring>, form: "prose") 的 T5 模型中，查询-键乘积的缩放操作被移除，此时注意力权重 $alpha (i,j)$ 为]

$ alpha (i,j) &= op("Softmax") (bold(q)_(i) bold(k)_(j)^(top) + u_(b(i-j)) + upright("Mask") (i,j)). $

$ alpha (i,j) &= op("Softmax") ( frac(bold(q)_(i) bold(k)_(j)^(top) + {u_(b(i-j))}, sqrt(d)) + upright("Mask") (i,j) ), $

参数 $brace.l u_(0),dots.c,u_(n_(b)-1)brace.r$ 与模型其他参数联合学习。需要强调该模型能泛化到长序列：相似查询-键偏移的 $upright("PE") (i,j)$ 共享同一参数，鉴于大偏移在训练中较少见，这种共享策略对良好泛化尤其重要。实践中通常将 $n_(b)$ 设为适中数值，从而有助于控制位置嵌入模型的过拟合。

==== 带固定偏置的注意力

相对位置嵌入模型基于添加到自注意力查询-键乘积上的一组学习偏置。另一种方法是通过预定义启发式直接给这些偏置赋固定值，而非从数据中学习。基于启发式方法的一个好处是不依赖训练，一旦设置好偏置就可直接应用于任意序列。

这类方法的一个例子是 #cite(<press-etal:2022train>, form: "prose") 提出的方法，称为*带线性偏置的注意力*（*ALiBi*）。在 ALiBi 中，偏置项定义为负的缩放查询-键偏移：

$ upright("PE") (i,j) &= -beta dot.op (i - j) \
  &= beta dot.op (j - i) , $ <eq:abili-bias>

其中 $beta$ 是缩放因子。将该项加入查询-键乘积得到新的注意力权重形式：

$ alpha (i,j) &= op("Softmax") (frac(bold(q)_(i) bold(k)_(j)^(top) + {beta dot.op (j - i)}, sqrt(d)) + upright("Mask") (i,j) ). $

该模型可解释为对注意力分数 $bold(q)_(i) bold(k)_(j)^(top)$ 施加线性惩罚，惩罚量随键 $j$ 远离查询 $i$ 的步数增加。@fig:T5-and-ALiBi-biases 比较了 T5 偏置与 ALiBi 偏置。

#figure(
  image("../images/figure-T5-and-Alibi-biases.svg", width: 100%),
  caption: [带偏置的查询-键乘积（上 = T5 偏置，下 = ALiBi 偏置）。偏置的颜色范围从浅蓝（绝对值小）到深蓝（绝对值大）。],
) <fig:T5-and-ALiBi-biases>

原则上标量超参数 $beta$ 可通过在验证集上网格搜索调优；但 #cite(<press-etal:2022train>, form: "prose") 表明，无需调优，只要在各注意力头上系统地设置 $beta$ 就能在多种任务上取得强劲性能。具体而言，对于包含 $n_(upright("head"))$ 个头的多头自注意力层，$beta$ 值按几何级数递减，第 $k$ 个头的标量定义为

$ beta_(k) &= 2^(-frac(8k, n_(upright("head")))). $ <eq:alibi-beta>

ALiBi 方法提供了一种简单形式的相对位置嵌入。还有其他利用偏移 $i - j$ 设计查询-键偏置的类似方法，@tab:query-key-biases-comparison 比较了这些偏置。顺带一提，@eq:abili-bias 右侧形式类似于传统基于特征系统中使用的基于距离的特征；例如在统计机器翻译系统中，此类特征广泛用于建模词重排问题，从而得到能在不同翻译任务间良好泛化的模型~@Koehn:2010。

#figure(
  table(
    columns: 2,
    align: (left, left,),
    [方法], [查询-键偏置（$upright("PE") (i,j)$）],
    [T5~@raffel-etal:2020exploring], [$u_(b(i-j))$],
    [ALiBi~@press-etal:2022train], [$-beta dot.op (#box(fill: gray.lighten(70%), $i - j$))$],
    [Kerple~@chi-etal:2022kerple], [$-beta_(1) (#box(fill: gray.lighten(70%), $i - j$))^(beta_(2))$（幂）],
    [], [$-beta_(1) log (1 + beta_(2) (#box(fill: gray.lighten(70%), $i - j$)))$（对数）],
    [Sandwich~@chi-etal:2023dissecting], [$sum_(k=1)^(overline(d)/2) cos ((#box(fill: gray.lighten(70%), $i - j$))/10000^(2k/overline(d)) )$],
    [FIRE~@li-etal:2024functional], [$f( psi (#box(fill: gray.lighten(70%), $i - j$))/psi (max (m_(upright("len")),i)) )$],
  ),
  caption: [作为相对位置嵌入的查询-键偏置。$beta$、$beta_(1)$、$beta_(2)$、$overline(d)$ 和 $m_(upright("len"))$ 为超参数。在 T5 模型中，$b(i-j)$ 表示分配给 $i - j$ 的桶；在 FIRE 模型中，$psi (dot.op)$ 表示单调递增的界函数（如 $psi (x) = log (c x+1)$），$f(dot.op)$ 是 FFN。],
  kind: table,
) <tab:query-key-biases-comparison>

==== 旋转位置嵌入

与正弦嵌入类似，旋转位置嵌入使用预定义的频率尺度~@su-etal:2024roformer。回顾在正弦嵌入模型中，绝对位置表示为由不同频率正弦和余弦函数组成的固定向量，然后与词元嵌入相加；旋转位置嵌入则通过在复数域中对词元嵌入施加具有几何意义的旋转来建模位置上下文，得到基于乘法交互的形式：

$ bold(e)_(i) &= bold(x)_(i) R(i) , $ <eq:additive-embedding-e-base>

其中 $R(i) in bb(R)^(d times d)$ 是表示对词元嵌入 $bold(x)_(i) in bb(R)^(d)$ 所做旋转的旋转矩阵。

为简单起见，先考虑仅有两维的嵌入，稍后再回到更一般的形式。假设有 2 维词元嵌入表示为行向量 $bold(x) = mat(delim: "[", x_(1), x_(2))$，可将其表示为平面中从原点 $(0,0)$ 指向 $(x_(1), x_(2))$ 的向量。该向量逆时针旋转指在保持模长不变的情况下绕原点移动向量，如@fig:vector-rotation (a) 所示。旋转程度通常用特定角度 $theta$ 定义，数学上可表示为

$ op("Ro") (bold(x),theta) &= bold(x) R_(theta) \
  &= mat(delim: "[", x_(1), x_(2)) mat(delim: "[", cos theta, sin theta; -sin theta, cos theta) \
  &= mat(delim: "[", cos theta dot.op x_(1) - sin theta dot.op x_(2), sin theta dot.op x_(1) + cos theta dot.op x_(2)). $

#figure(
  image("../images/figure-rotation-examples.svg", width: 100%),
  caption: [平面中向量旋转的示意图。子图 (a) 和 (b) 分别展示单步和多步旋转；子图 (c) 展示两个不同句子中词元 _cat_ 和 _sleeping_ 的嵌入。这些句子中每个词元带下标以表示其位置。若将词元表示为向量，可通过旋转这些向量加入位置信息，旋转保持向量之间的“距离”。例如，由于 _cat_ 与 _sleeping_ 在两个句子中的距离相同，其嵌入之间的夹角在旋转过程中也保持不变。],
) <fig:vector-rotation>

其中 $R_(theta) = mat(delim: "[", cos theta, sin theta; -sin theta, cos theta)$ 是旋转矩阵。若对同一向量执行两次或多次旋转，可将向量继续旋转，这源于连续旋转的复合仍是旋转。更形式化地说，将向量旋转角度 $theta$ 重复 $t$ 次可表示为

$ op("Ro") (bold(x),t theta) &= bold(x) R_(t theta) \
  &= mat(delim: "[", cos t theta dot.op x_(1) - sin t theta dot.op x_(2), sin t theta dot.op x_(1) + cos t theta dot.op x_(2)). $

如果将 $t$ 解释为以 $bold(x)$ 表示的词元在序列中的位置，就会发现上式定义了一个简单的位置嵌入模型。如@fig:vector-rotation (b) 所示，从位置 0 开始移动词元，每向前移动一步就将向量旋转角度 $theta$；到达位置 $t$ 时，带位置上下文的词元表示为 $op("Ro") (bold(x),t theta)$。由于旋转不改变嵌入的模长，词元的原始“含义”得以保留，位置信息则在旋转时注入嵌入。

理解向量旋转的常见方式是通过复数。很容易通过双射线性映射将 2D 欧氏空间 $bb(R)^(2)$ 中的每个向量 $bold(x) = mat(delim: "[", x_(1), x_(2))$ 变换为复空间 $bb(C)$ 中的复数 $bold(x)' = x_(1) + mono(i) x_(2)$。此时将 $bold(x)$ 旋转角度 $t theta$ 对应于乘以 $e^(mono(i) t theta)$。由于 $e^(mono(i) t theta) = cos t theta + mono(i) sin t theta$，旋转操作可重新表示为

$ bold(x) R_(t theta) &arrow.r.bar bold(x)' e^(mono(i) t theta) \
  &= (x_(1) + mono(i) x_(2)) (cos t theta + mono(i) sin t theta) \
  &= cos t theta dot.op x_(1) - sin t theta dot.op x_(2) + mono(i) (sin t theta dot.op x_(1) + cos t theta dot.op x_(2)). $

这里将词元表示 $bold(x)' e^(mono(i) t theta)$ 记为 $C(bold(x),t theta)$。位置 $t$ 和 $s$ 处词元表示的内积可写为

$ chevron.l C(bold(x),t theta), C(bold(y),s theta) chevron.r &= (bold(x)' overline(bold(y)')) e^(mono(i) (t - s) theta) , $ <eq:rope-inner-product>

其中 $overline(bold(y)')$ 是 $bold(y)'$ 的复共轭。该内积结果包含项 $t - s$，因此可建模两个词元之间的偏移。

现在回到 2D 欧氏空间中的表示。$op("Ro") (bold(x),t theta)$ 与 $op("Ro") (bold(y),s theta)$ 的点积可写为 $(t - s)theta$ 的函数：

$ op("Ro") (bold(x),t theta) [op("Ro") (bold(y),s theta)]^(top) &= bold(x) R_(t theta) [bold(y) R_(s theta)]^(top) \
  &= bold(x) R_(t theta) [R_(s theta)]^(top) bold(y)^(top) \
  &= bold(x) R_((t - s) theta) bold(y)^(top). $

给定该结果，若将 $op("Ro") (bold(x),t theta)$ 和 $op("Ro") (bold(y),s theta)$ 分别视为查询和键，则自注意力操作将隐含地建模相对位置上下文。

这种旋转位置嵌入可扩展到多维嵌入。对于 $d$ 维词元嵌入 $bold(x) = mat(delim: "[", x_(1), x_(2), dots.c, x_(d))$，可将其视为 $frac(d, 2)$ 维复向量 $bold(x)' = mat(delim: "[", x'_(1), x'_(2), dots.c, x'_(d/2)) = mat(delim: "[", x_(1) + mono(i) x_(2), x_(3) + mono(i) x_(4), dots.c, x_(d-1) + mono(i) x_(d))$，其中每对连续项组成一个复数。于是复空间中的旋转位置嵌入为

$ C(bold(x),t theta) &= sum_(k=1)^(d/2) x'_(k) e^(mono(i) t theta_(k)) arrow(e)_(k), $

其中 $arrow(e)_(k)$ 是第 $k$ 个坐标非零、其余为 0 的标准基向量~@biderman-etal:2021rotary。

虽然该公式表达较复杂，但其在 $d$ 维欧氏空间中的等价形式较容易理解，可写为

$ op("Ro") (bold(x),t theta) &= mat(delim: "[", x_(1), x_(2), dots.c, x_(d)) mat(delim: "[", R_(t theta_(1)), , , ; , R_(t theta_(2)), , ; , , dots.down, ; , , , R_(t theta_(d/2))) , $ <eq:rope-base>

其中 $R_(t theta_(k)) = mat(delim: "[", cos t theta_(k), sin t theta_(k); -sin t theta_(k), cos t theta_(k))$，$theta = mat(delim: "[", theta_(1), dots.c, theta_(d/2))$ 是控制不同维度旋转角度的参数。通常将 $theta_(k)$ 设为 $10000^(-frac(2(k-1), d))$，类似于正弦嵌入中的设置。

实际实现中，@eq:rope-base 可改写为仅依赖向量逐元素乘积与加法的形式：

$ op("Ro") (bold(x),t theta) &= mat(delim: "[", x_(1); x_(2); dots.v; x_(d-1); x_(d))^(top) ⊙ mat(delim: "[", cos t theta_(1); cos t theta_(1); dots.v; cos t theta_(d/2); cos t theta_(d/2))^(top) + mat(delim: "[", -x_(2); x_(1); dots.v; -x_(d); x_(d-1))^(top) ⊙ mat(delim: "[", sin t theta_(1); sin t theta_(1); dots.v; sin t theta_(d/2); sin t theta_(d/2))^(top) . $ <eq:rope-simple>

最后改写@eq:additive-embedding-e-base，得到位置 $i$ 的嵌入形式：

$ bold(e)_(i) &= op("Ro") (bold(x)_(i),i theta). $

==== 位置插值

在位置插值中，目标是将新序列中的位置映射到训练时观察到的范围。假设模型在位置索引 $[0, m_(l)]$ 上训练，当推断需要处理长度 $m > m_(l)$ 时，压缩范围 $[0,m]$ 中的位置，使其表示适配原始域 $[0,m_(l)]$。

为说明，考虑上述旋转位置嵌入模型。每个词元的嵌入由变换 $op("Ro") (bold(x)_(i), i theta)$ 给出，其中参数向量为 $theta = mat(delim: "[", theta_(1), dots.c, theta_(d/2))$。如@eq:rope-simple 所示，$op("Ro") (bold(x)_(i), i theta)$ 依赖不同特征维度上周期函数的组合：

$ cos i theta &= mat(delim: "[", cos i theta_(1), dots.c, cos i theta_(d/2)) $ <rope-cos-theta>
$ sin i theta &= mat(delim: "[", sin i theta_(1), dots.c, sin i theta_(d/2)) , $ <rope-sin-theta>

$theta_(k)$ 遵循指数形式

$ theta_(k) &= b^(-frac(2(k-1), d)), $

其中 $b$ 是基数。$cos i theta_(k)$ 和 $sin i theta_(k)$ 的周期为

$ T_(k) &= 2 pi dot.op b^(frac(2(k-1), d)). $

线性位置插值背后的关键直觉是调整这些周期，使新的扩展位置可编码在预训练边界 $[0,m_(l)]$ 内。最直接的方式是将 $T_(k)$ 按外推比例 $frac(m, m_(l))$ 线性放大：

$ T'_(k) &= frac(m, m_(l)) dot.op 2 pi dot.op b^(frac(2(k-1), d)). $

这样 $[0, m]$ 中所有位置索引被均匀压缩到 $[0, m_(l)]$。该线性缩放可通过将嵌入模型中的位置索引除以缩放因子实现~@chen-etal:2023extending，修改后的线性位置插值模型为

$ op("Ro")'(bold(x)_(i),i theta) &= op("Ro") (bold(x)_(i),frac(m_(l), m) i theta ). $

另一种位置插值方法是对基数 $b$ 进行缩放，称为 *NTK 感知缩放 RoPE*#footnote[该方法最初由在线论坛提出：#link("https://www.reddit.com/r/LocalLLaMA/comments/14lz7j5/ntkaware_scaled_rope_allows_llama_models_to_have/")。]。假设基数 $b$ 按因子 $lambda$ 缩放，目标是使新模型在最高频率维度（即 $k = frac(d, 2)$ 的最后一个维度）上的周期与线性位置插值模型一致。将 $k = frac(d, 2)$ 代入指数得 $frac(2(d/2-1), d) = frac(d-2, d)$，令周期相等：

$ 2 pi dot.op (lambda b)^(frac(d-2, d)) &= frac(m, m_(l)) dot.op 2 pi dot.op b^(frac(d-2, d)). $

解此方程可分离出 $lambda$：

$ lambda^(frac(d-2, d)) &= frac(m, m_(l)). $

于是

$ lambda &= ( frac(m, m_(l)) )^(frac(d, d-2)). $

该方法得到修改后的嵌入模型：

$ op("Ro")'(bold(x)_(i),i theta) &= op("Ro") (bold(x)_(i),i theta'), $

其中

$ theta' &= mat(delim: "[", (lambda b)^(-frac(0, d)), (lambda b)^(-frac(2, d)), dots.c, (lambda b)^(-frac(d-2, d))). $

注意缩放基数提供了一种跨 $theta$ 不同维度非均匀缩放周期的方法。该方法被发现有助于将 LLM 扩展到更长序列，并已有多项改进~@peng-etal:2024yarn @ding-etal:2024longrope。

=== 讨论 <sec:long-context-llm-remarks>

本节介绍了多种长上下文语言建模方法，最后讨论与这些方法相关的一些有趣问题。

==== 对长上下文的需求

长上下文 LLM 的终极目标之一是使这些模型能够精确编码无限上下文。这里“无限上下文”指 LLM 连续处理不断到来的词元的能力，这促使开发能处理很长上下文或流式数据的 LLM。如第 @sec:long-context-cache-and-memory 节所述，通常使用固定大小记忆模型处理持续扩展的上下文；许多此类系统基于循环架构或其变体，因为它们天然适合建模过去输入影响持续存在的序列数据。实现无限记忆的另一种方式是开发自注意力模型的替代方案，例如使用连续空间注意力模型编码上下文，从而消除对上下文长度的依赖~@martins-etal:2022former。

研究长上下文 LLM 时，自然会想哪些机制可以解释语言建模中长上下文的使用。我们能否将无限上下文的表示压缩到相对较小的模型中？所有上下文词元都对预测下一个词元有用吗？能否预先知道哪些上下文信息对预测至关重要？这些问题的普遍答案并不明显，但它们启发了关于可解释模型的后续研究，并已发现一些有趣结果。例如，#cite(<deletang-etal:2024language>, form: "prose") 进行了大量实验，表明 LLM 是强大的上下文压缩器。虽然将预测模型视为压缩模型在机器学习中早已有研究，但它也为理解 LLM 缩放定律提供了洞见。此外，#cite(<pal-etal:2023future>, form: "prose") 和 #cite(<wu-etal:2024language>, form: "prose") 研究了截至当前计算步学到的内部特征（即使未针对此显式优化）是否已足以准确预测未来多步的词元。注意语言建模中对长上下文的需求高度依赖于所处理的问题，一个相关问题是 LLM 应用在哪里以及如何评估它们。例如在摘要任务中可能只需提炼并关注文本的几个关键方面，而在类检索任务中需要“记住”整个上下文以便访问相关信息。本小节稍后讨论评估问题。

==== 预训练还是适配 LLM？

训练 LLM 需要大量计算资源。虽然直接在长序列上训练 LLM 很直接，但对大数据集来说训练成本高得难以承受。常见做法是在通用数据集上预训练 LLM，然后以适度微调投入进行适配。例如，具有相对或旋转位置嵌入的 LLM 可直接在预训练阶段于大规模数据上训练；虽然所得模型在推断阶段可能表现出一定长度外推能力，但在更长序列上微调可能更有效。

理想情况下，我们希望用标准 Transformer 架构预训练 LLM 并将它们适配到新任务，这样可利用许多现成 LLM 高效适配处理长序列。然而采用新架构时，似乎不可避免地需要从零训练这些模型，这给开发长上下文 LLM 带来实际困难：无法利用训练良好的预训练模型，必须自行训练。另一方面，微调仍是适配某些与预训练架构不同的 LLM 的有效方式。一个例子是使用外部记忆增强的模型：在这些模型中预训练 LLM 固定，重点在于 LLM 如何与外部记忆模块交互。例如在 RAG 中，通常微调 LLM 以改善其对检索增强输入的使用；另一个例子是用全注意力训练 LLM，然后在微调阶段替换为稀疏注意力，预训练 LLM 为新模型参数提供初始化，然后照常微调。

==== 评估长上下文 LLM

评估长上下文 LLM 很重要，但这是 NLP 中相对较新的问题。总体思想是，如果向 LLM 输入长上下文，可检查其输出以判断它是否理解整个上下文并在预测后续词元时加以利用。传统 NLP 研究中，此类评估通常旨在考察 NLP 模型处理长距离依赖的能力；然而近期 LLM 使用的上下文长度远大于几年前 NLP 系统所用的长度，这促使研究人员为长上下文 LLM 开发新的评估基准和指标。

一种方法是使用困惑度指标，但尽管简单，该方法往往反映的是 LLM 利用局部上下文而非全局上下文的能力，因此有必要开发针对长上下文 LLM 的评估方法。流行方法包括各种合成任务，使用人工生成或修改的数据评估长上下文 LLM 的特定能力。例如在大海捞针#footnote[#link("https://github.com/gkamradt/LLMTest_NeedleInAHaystack")]和密钥检索任务~@mohtashami-and-jaggi:2024random @chen-etal:2023extending 中，要求 LLM 从大量给定文本中识别并提取一小段相关信息；这里假设具有足够记忆的 LLM 在处理新信息时应记住文本较早部分，从而能从文本中挑出可能稀疏且隐藏在大量无关信息中的相关细节。或者在复制记忆任务（简称复制任务）中，要求 LLM 多次重复输入文本或特定片段；这些任务最初用于测试循环模型保留和回忆先前见过词元的程度~@hochreiter-schmidhuber:1997long @arjovsky-etal:2016unitary，近来也被用于评估 LLM~@bulatov-etal:2022recurrent @gu-and-dao:2023mamba。

评估长上下文 LLM 的另一种方法是在涉及很长输入序列的 NLP 任务上测试它们，例如长文档或多文档摘要、长文档问答、代码补全等。该方法的一个优点是可使评估与用户期望一致。

尽管已开发许多方法，但仍没有评估长上下文 LLM 的通用方式~@liu-etal:2024forgetting。一个问题是这些方法大多关注 LLM 的特定方面，而非其建模极长上下文的基本能力。即使 LLM 能从输入中挑出适当文本片段，也不能说它真正理解了整个上下文；它可能只是记住了上下文中的某些重要部分，甚至仅通过预训练学到的模型回忆答案。此外，许多任务所用数据规模小且较初步，导致评估结果与实际应用性能存在差异。一个更有趣的问题是 LLM 结果受许多其他因素和实验设置影响，例如使用不同提示可导致非常不同的结果，这使评估更具挑战性，因为性能提升可能不完全来自更好的长上下文建模，存在夸大性能增益的风险。尽管如此，长上下文 LLM 的开发与评估仍有许多开放问题，例如这些模型仍存在上下文长度受限、延迟高等局限，研究这些问题很可能是未来有价值的方向。

== 小结

本章讨论了 LLM 的概念及相关技术。这可视为对 LLM 的总体（虽不全面）介绍，为后续章节讨论更高级主题奠定基础。此外，我们探讨了扩大 LLM 规模的两种方式：第一种关注 LLM 的大规模预训练，这对开发最先进模型至关重要；第二种关注使 LLM 适配长输入的方法，包括优化注意力模型、设计更高效压缩的 KV 缓存、引入记忆模型以及探索更好的位置嵌入。

LLM 的强大之处在于能够突破为有限特定任务训练 NLP 模型的限制。相反，LLM 通过简单的词元预测任务——给定前面上下文预测序列中的下一个词元——从大量文本中学习。一种普遍观点是，通过大量重复该词元预测任务，LLM 可以获得关于世界和语言的某些知识，并应用于新任务。因此，通过将任何任务表述为给定提示预测后续词元的任务，就可以提示 LLM 执行它。语言模型中的这种涌现能力来自多个维度，如扩大训练规模、模型规模和上下文规模。不可否认，缩放定律目前是开发大语言模型所采用的基本原理，尽管仅增大模型规模尚未证明足以实现 AGI。这些不断扩大规模的 LLM 已展现出通用语言理解、生成和推理能力。更近期研究发现，在推断时扩展计算（即测试时计算）也能显著提升复杂推理任务的表现~@openai:2024learning。

鉴于其惊人能力，LLM 在技术和应用方面都引起了极大兴趣，研究兴趣的爆发也带来了大量新技术和新模型。然而考虑到该领域快速演进，我们并不试图对 LLM 各个方面进行全面文献综述；读者仍可从综述文章~@zhao-etal:2023survey @minaee-etal:2024large 或针对特定主题的更聚焦讨论~@ruan-etal:2024abigsurveyofllms 中获取关于 LLM 的知识。
