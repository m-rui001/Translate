#import "../template.typ": *

= 生成模型

近年来 NLP 最重大的进展之一是大语言模型（LLM）的发展。这一突破促进了能够以接近人类水平理解和生成自然语言的系统的诞生。这些系统甚至展现出了推理能力——这是人工智能中长期存在的挑战。凭借这些成就，NLP 取得了实质性进展，进入了一个研究新时代，开始解决日益复杂的问题，例如构建能够与人类流畅交互的对话智能体。

语言建模的概念可以追溯到 #cite(<shannon:1951prediction>, form: "prose") 早期的实验。在其工作中，Shannon 提出了一个语言模型来估计英文文本的可预测程度——*在已知前面 $N$ 个字母的情况下，文本的下一个字母能在多大程度上被预测*。虽然 Shannon 的实验是初步的，但语言建模的基本目标和方法几十年来基本未变。许多年里，特别是在 2010 年之前，语言建模的主流方法是 $n$ 元文法方法~@Jurafsky-and-Martin:2008。在 $n$ 元文法语言建模中，我们估计给定前 $n-1$ 个词时某个词的概率，因此序列概率可以近似为 $n$ 元文法概率的乘积。这些概率通常由文本中 $n$ 元文法的平滑相对计数来估计。尽管方法简单，它已在 NLP 中广泛应用。例如，现代统计语音识别和机器翻译系统的成功在很大程度上依赖于 $n$ 元文法语言模型~@jelinek:1998statistical @Koehn:2010。

将神经网络应用于语言建模长期以来一直是一个活跃的研究领域，而重大突破来自深度学习技术的进步。一项被广泛引用的研究是 #cite(<Bengio-et-al:2003>, form: "prose") 的工作，其中使用端到端训练的前馈网络对 $n$ 元文法概率建模。该模型的一个重要成果是词的分布式表示，即词嵌入。词嵌入不将词表示为离散变量，而是将词映射到低维实值向量，从而能够在连续表示空间中捕捉词及词 $n$ 元组之间的语义关系。因此，语言模型不再受维数灾难的困扰，而可以用紧凑的神经模型表示指数数量的 $n$ 元组。

通过神经语言模型学习词表示的思想启发了后续 NLP 中的表示学习研究。然而，在该方法提出后的头几年里，它并未引起 NLP 社区的显著兴趣。大约在 2012 年，通过简单的词预测任务从大规模文本中学习词嵌入取得了重大进展。包括 Word2Vec 在内的多种方法被提出以有效学习此类嵌入，随后成功应用于各种 NLP 系统~@mikolov:2013efficient @Mikolov-et-al:2013distributed。随着这些进展，研究人员开始使用更强大的语言模型（如基于 LSTM 的模型）探索序列表示学习~@sutskever-etal:2014sequence @peters-etal:2018deep。随后，在 Transformer 架构提出后，序列表示的研究兴趣和进展迅速增长。随着 Transformer 架构的兴起，语言建模的概念被推广到涵盖在不同范式下学习预测词的模型。许多强大的基于 Transformer 的模型使用这些词预测任务进行预训练，并成功应用于各种下游任务~@devlin-etal:2019bert。

事实上，在大规模数据上训练语言模型已将 NLP 研究带入激动人心的时代。尽管语言建模长期被视为一项与人工智能更广泛目标没有直接联系的基础技术，它却催生了能够通过反复词预测获得通用知识的智能系统。近期研究表明，一个训练良好的单一 LLM 可以执行广泛的任务，并以极少的适配泛化到新任务~@bubeck-etal:2023sparks。这代表着迈向更高级人工智能形式的一步，并激励人们进一步探索开发作为一类基础模型的更强大语言模型。

本章讨论生成式 LLM 的基本概念。为简单起见，我们用 LLM 指代 GPT 之类的生成模型，尽管广义上该术语也可能包括 BERT 等非生成模型。首先概述 LLM，包括构建此类模型的关键步骤；然后讨论 LLM 面临的两个关键规模化挑战：如何大规模训练 LLM，以及如何改进它们以处理长上下文输入；最后简要总结。

== LLM 简要介绍

本节介绍本章及后续章节所需的大语言模型基本概念。我们将交替使用“词”和“词元”这两个术语，两者都指语言建模中使用的基本单位，尽管其原始含义略有不同。

在给出技术细节之前，先考虑语言模型如何工作。语言建模的核心目标是估计词元序列的概率。令 $brace.l x_(0), x_(1), dots.c, x_(m)brace.r$ 为词元序列，其中 $x_(0)$ 是起始符号 $chevron.l s chevron.r$（或 $chevron.l upright("SOS") chevron.r$）#footnote[在 BERT 等某些模型中会前置 [CLS] 之类的特殊词元，尽管其作用不同于自回归模型中的起始符号。]。该序列的概率可用链式法则分解：

$ op("Pr") (x_(0),dots.c,x_(m)) &= op("Pr") (x_(0)) dot.op op("Pr") (x_(1)|x_(0)) dot.op op("Pr") (x_(2)|x_(0),x_(1)) dots.c op("Pr") (x_(m)|x_(0),dots.c,x_(m-1)) \
  &= product_(i=0)^(m) op("Pr") (x_(i)|x_(0),dots.c,x_(i-1)), $ <eq:lm-basic-form>

或者用对数形式表示为

$ log op("Pr") (x_(0),dots.c,x_(m)) &= sum_(i=0)^(m) log op("Pr") (x_(i)|x_(0),dots.c,x_(i-1)). $ <eq:lm-basic-form-log>

这里 $op("Pr") (x_(i)|x_(0),dots.c,x_(i-1))$ 是给定所有前面词元 $brace.l x_(0),dots.c, x_(i-1)brace.r$ 时词元 $x_(i)$ 的概率#footnote[假设当 $i=0$ 时 $op("Pr") (x_(i)|x_(0),dots.c,x_(i-1))=op("Pr") (x_(0))=1$。因此 $op("Pr") (x_(0),dots.c,x_(m)) = op("Pr") (x_(0))op("Pr") (x_(1),dots.c,x_(m)|x_(0))=op("Pr") (x_(1),dots.c,x_(m)|x_(0))$。]。在深度学习时代，语言建模的典型方法是使用深度神经网络估计这些概率：为该项任务训练的神经网络接收上下文序列 $x_(0),dots.c,x_(i-1)$，并输出词表 $V$ 上的概率分布（记为 $op("Pr") (dot.op|x_(0),dots.c,x_(i-1))$）。概率 $op("Pr") (x_(i)|x_(0),dots.c,x_(i-1))$ 对应该分布中与词元 $x_(i)$ 关联的条目。

应用训练好的语言模型时，一个常见任务是给定上下文寻找最可能的下一个词元。这可表述为

$ hat(x)_(i) &= op("argmax")_(x_(i) in V) op("Pr") (x_(i)|x_(0),dots.c,x_(i-1)). $

我们可以迭代地进行词元预测，从而顺序生成文本：每一步预测最可能的词元 $hat(x)_(i)$，然后将其追加到上下文中以预测下一个词元 $hat(x)_(i+1)$。这形成了一个自回归的从左到右生成过程，实现@eq:lm-basic-form 和 @eq:lm-basic-form-log。为说明这一点，考虑在给定前缀“$chevron.l s chevron.r a$”时生成三个词元，如@tab:lm-generation-abcd 所示。接下来讨论 LLM 在实践中如何构建、训练和应用。

#figure(
  table(
    columns: 4,
    align: (left, left, left, left,),
    [上下文], [预测], [决策规则], [序列概率],
    [$chevron.l s chevron.r a$], [$b$], [$op("argmax")_(x_(2) in V) op("Pr") (x_(2)|chevron.l s chevron.r a)$], [$op("Pr") (chevron.l s chevron.r) dot.op op("Pr") (a|chevron.l s chevron.r) dot.op$ #box(fill: gray.lighten(70%), inset: 2pt)[$op("Pr") (b|chevron.l s chevron.r a)$]],
    [$chevron.l s chevron.r a b$], [$c$], [$op("argmax")_(x_(3) in V) op("Pr") (x_(3)|chevron.l s chevron.r a b)$], [$op("Pr") (chevron.l s chevron.r) dot.op op("Pr") (a|chevron.l s chevron.r) dot.op op("Pr") (b|chevron.l s chevron.r a) dot.op$],
    [], [], [], [#box(fill: gray.lighten(70%), inset: 2pt)[$op("Pr") (c|chevron.l s chevron.r a b)$]],
    [$chevron.l s chevron.r a b c$], [$d$], [$op("argmax")_(x_(4) in V) op("Pr") (x_(4)|chevron.l s chevron.r a b c)$], [$op("Pr") (chevron.l s chevron.r) dot.op op("Pr") (a|chevron.l s chevron.r) dot.op op("Pr") (b|chevron.l s chevron.r a) dot.op$],
    [], [], [], [$op("Pr") (c|chevron.l s chevron.r a b) dot.op$ #box(fill: gray.lighten(70%), inset: 2pt)[$op("Pr") (d|chevron.l s chevron.r a b c)$]],
  ),
  caption: [通过语言模型在给定前缀 $chevron.l s chevron.r a$ 时生成三个词元 $b c d$ 的示意图。每一步中，模型从 $V$ 中选择一个词元 $x_(i)$，使 $op("Pr") (x_(i)|x_(0),dots.c,x_(i-1))$ 最大；随后该词元被追加到上下文序列末尾。下一步基于新的上下文重复相同过程。],
  kind: table,
) <tab:lm-generation-abcd>

=== 仅解码器 Transformer <sec:decoder-only-transformers>

按照标准做法，语言模型的输入是词元序列（记为 $brace.l x_(0),dots.c,x_(m-1)brace.r$）。每一步生成一个新词元并追加到序列中，用于下一次预测。为此，语言模型在每个位置 $i$ 输出概率分布 $op("Pr") (dot.op|x_(0),dots.c,x_(i-1))$，下一个词元按该分布生成（例如通过采样或贪心解码）。模型通过最大化对数似然 $sum_(i=1)^(m) log op("Pr") (x_(i)|x_(0), dots.c,x_(i-1))$ 来训练#footnote[注意 $sum_(i=1)^(m) log op("Pr") (x_(i)|x_(0),dots.c,x_(i-1)) = sum_(i=0)^(m) log op("Pr") (x_(i) | x_(0),dots.c,x_(i-1))$，因为 $log op("Pr") (x_(0)) = 0$。]。

这里重点关注仅解码器 Transformer 架构，它是 LLM 采用最广泛的模型架构之一。输入的词元序列表示为 $d_(e)$ 维向量序列 $brace.l bold(e)_(0),dots.c,bold(e)_(m-1)brace.r$，每个向量 $bold(e)_(i)$ 是 $x_(i)$ 的词元嵌入与位置 $i$ 的位置嵌入之和。模型的核心是一叠 Transformer 块（或层），每个块包含两个子层：自注意力子层和 FFN 子层。这些子层可以采用后归一化架构

$ upright("output") &= upright("LNorm") (F(upright("input")) + upright("input")) , $ <eq:post-norm-lm>

或前归一化架构

$ upright("output") &= F(upright("LNorm") (upright("input"))) + upright("input") , $ <eq:pre-norm-lm>

其中 $upright("input")$ 和 $upright("output")$ 分别表示输入和输出，二者均为 $m times d$ 矩阵；它们的第 $i$ 行可解释为序列中第 $i$ 个词元的上下文表示。

$F(dot.op)$ 是子层的核心函数：对于 FFN 子层，$F(dot.op)$ 是两层 FFN；对于自注意力子层，$F(dot.op)$ 是多头自注意力函数。一般而言，自注意力以 QKV 注意力的形式表示：

$ op("Att")_(upright("qkv")) (bold(Q),bold(K),bold(V)) &= op("Softmax") (frac(bold(Q) bold(K)^(top), sqrt(d)) + bold("Mask")) bold(V) , $ <eq:qkv-attention-lm>

其中 $bold(Q)$、$bold(K)$ 和 $bold(V) in bb(R)^(m times d)$ 分别是查询、键和值。需要注意的是，预测某个词元时只考虑其前面的词元，因此在自注意力中引入掩码变量 $bold("Mask") in bb(R)^(m times m)$ 来实现这一点：若 $i >= k$，则 $bold("Mask")$ 的条目 $(i,k)$ 取值为 0，否则取值为 $-infinity$。

给定表示 $bold(H) in bb(R)^(m times d)$，多头自注意力函数可定义为

$ F(bold(H)) &= upright("Merge") (upright("head")_(1),dots.c,upright("head")_(tau)) bold(W)^(upright("head")), $

其中 $upright("Merge") (dot.op)$ 表示对其输入进行拼接，$bold(W)^(upright("head")) in bb(R)^(d times d)$ 是参数矩阵。$upright("head")_(j)$ 是在表示的一个子空间上做 QKV 注意力的输出：

$ upright("head")_(j) &= op("Att")_(upright("qkv")) (bold(Q)^([j]),bold(K)^([j]),bold(V)^([j])). $

这里 $bold(Q)^([j])$、$bold(K)^([j])$ 和 $bold(V)^([j])$ 是通过线性变换投影到第 $j$ 个子空间的查询、键和值：

$ bold(Q)^([j]) &= bold(H) bold(W)_(j)^(q) \
  bold(K)^([j]) &= bold(H) bold(W)_(j)^(k) \
  bold(V)^([j]) &= bold(H) bold(W)_(j)^(v), $

其中 $bold(W)_(j)^(q)$、$bold(W)_(j)^(k)$ 和 $bold(W)_(j)^(v) in bb(R)^(d times frac(d, tau))$ 是变换的参数矩阵。

#figure(
  image("../images/figure-lm-decoder-only-architecture.svg", width: 100%),
  caption: [用于语言建模的 Transformer 解码器架构。核心组件是 $L$ 个堆叠的 Transformer 块，每个块包含一个自注意力子层和一个 FFN 子层。为防止模型访问右侧上下文，在自注意力中加入掩码变量。输出层使用 Softmax 函数，根据前面的词元序列生成下一个词元的概率分布。推断时，模型接收前一步预测的词元来预测下一个词元，重复该过程直到序列结束。$brace.l bold(z)_(0),dots.c,bold(z)_(m-1)brace.r$ 表示 Transformer 块的输入，$brace.l bold(h)_(0)^(L),dots.c,bold(h)_(m-1)^(L)brace.r$ 表示最后一个 Transformer 块的输出。],
) <fig:llm-transformer-decoder>

假设有 $L$ 个 Transformer 块，在最后一个块的输出之上构建 Softmax 层，输出词表上的 $m$ 个分布序列：

$ mat(delim: "[", op("Pr") (dot.op | x_(0)); op("Pr") (dot.op | x_(0),x_(1)); dots.v; op("Pr") (dot.op | x_(0),dots.c,x_(m-1))) &= op("Softmax") (bold(H)^(L) bold(W)^(o)), $

其中 $bold(H)^(L)$ 是最后一个 Transformer 块的输出，$bold(W)^(o) in bb(R)^(d times |V|)$ 是参数矩阵。

@fig:llm-transformer-decoder 展示了用于语言建模的 Transformer 架构。该模型的推断遵循自回归过程：每次语言模型以前缀 $x_(0),dots.c,x_(i-1)$ 为输入，预测使概率 $op("Pr") (x_(i)|x_(0),dots.c,x_(i-1))$ 最大的词元 $x_(i)$。需要注意的是，尽管实现细节不同，许多 LLM 共享上述相同架构；它们之所以称为大模型，是因为深度和宽度都很大。@tab:llm-model-size-comparison 列出了几个 LLM 的模型规模及其配置。

#figure(
  table(
    columns: 5,
    align: (left, right, right, right, right,),
    [LLM], [参数量], [深度 $L$], [宽度 $d$], [头数],
    [], [], [], [], [（Q/KV）],
    [GPT-1~@radford-etal:2018improving], [0.117B], [12], [768], [12/12],
    [GPT-2~@radford-etal:2019language], [1.5B], [48], [1,600], [25/25],
    [GPT-3~@brown-etal:2020language], [175B], [96], [12,288], [96/96],
    table.cell(rowspan: 3)[Llama2~@touvron-etal:2023llama2], [7B], [32], [4,096], [32/32],
    [13B], [40], [5,120], [40/40],
    [70B], [80], [8,192], [64/64],
    table.cell(rowspan: 3)[Llama3/3.1~@dubey2024llama], [8B], [32], [4,096], [32/8],
    [70B], [80], [8,192], [64/8],
    [405B], [126], [16,384], [128/8],
    table.cell(rowspan: 3)[Gemma2~@team2024gemma], [2B], [26], [2,304], [8/4],
    [9B], [42], [3,584], [16/8],
    [37B], [46], [4,608], [32/16],
    table.cell(rowspan: 3)[Qwen2.5~@yang2024qwen2], [0.5B], [24], [896], [14/2],
    [7B], [28], [3,584], [28/4],
    [72B], [80], [8,192], [64/8],
    table.cell(rowspan: 1)[DeepSeek-V3~@liu2024deepseek], [671B], [61], [7,168], [128/128],
    table.cell(rowspan: 3)[Falcon~@penedo-etal:2023refinedweb], [7B], [32], [4,544], [71/71],
    [40B], [60], [8,192], [128/128],
    [180B], [80], [14,848], [232/232],
    [Mistral~@jiang-etal:2023mistral], [7B], [32], [4,096], [32/32],
  ),
  caption: [部分 LLM 在模型规模、深度、宽度和头数方面的比较（$a\/b$ 表示查询使用 $a$ 个头，键和值均使用 $b$ 个头）。],
  kind: table,
) <tab:llm-model-size-comparison>

=== 训练 LLM

现在假设给定一个包含 $K$ 条序列的训练集 $cal(D)$。每条序列 $bold(x) = x_(0) dots.c x_(m)$ 的对数似然可用语言模型计算：

$ cal(J)_(theta) (bold(x)) &= sum_(i=1)^(m) log op("Pr")_(theta) (x_(i)|x_(0),dots.c,x_(i-1)) . $ <eq:llm-training-loss-likelihood>

其中 $cal(L)_(theta) (dot.op)$ 和 $op("Pr")_(theta) (dot.op)$ 的下标 $theta$ 表示语言模型的参数。最大似然训练的目标定义为

$ hat(theta) &= op("argmax")_(theta) sum_(bold(x) in cal(D)) cal(J)_(theta) (bold(x)) . $ <eq:llm-training-mle>

以上述目标训练基于 Transformer 的语言模型通常被视为神经网络的标准优化过程，可以使用梯度下降算法实现，现有深度学习工具包对此有广泛支持。有些令人惊讶的是，随着语言模型演变为计算更密集的架构并在更大数据集上训练，模型性能持续提升~@kaplan-etal:2020scaling。这些成功促使 NLP 研究人员不断扩大训练数据和模型规模，以构建越来越强大的语言模型。

然而，随着语言模型变大，我们面临新的训练挑战，与训练相对较小的模型相比，问题的性质发生了显著变化。挑战之一是需要大规模分布式系统来管理数据、模型参数和训练流程。开发和维护此类系统需要在软件和硬件工程以及深度学习专业知识方面投入大量精力。一个相关问题是，扩大训练规模需要巨大的计算资源才能在合理时间内完成训练。例如，从零开始训练一个数百亿参数的 LLM 通常需要数百或数千块 GPU，这大大增加了训练成本，尤其是模型开发过程中还需要大量实验迭代。此外，从优化的角度看，扩大网络深度和参数量时训练过程可能变得高度不稳定，因此往往需要修改架构来适应大规模训练。第 @sec:llm-training-at-scale 节将更详细地讨论这些问题。

=== 微调与应用 LLM

LLM 预训练完成后，即可应用于各种 NLP 任务。传统上，语言模型被用作其他系统的组件，例如在统计机器翻译系统中广泛用于为译文打分。相比之下，在生成式 AI 中，LLM 被视为完整系统，利用其生成特性来解决 NLP 问题。一种常见方式是用文本描述目标任务，然后提示 LLM 根据描述生成文本。这是一个标准的文本生成任务：模型从给定上下文开始续写或补全文本。

更形式化地，令 $bold(x) = x_(0) dots.c x_(m)$ 表示用户提供的上下文词元序列，$bold(y) = y_(1) dots.c y_(n)$ 表示紧随其后的词元序列。LLM 的推断过程可定义为在给定 $bold(x)$ 时寻找最可能的序列 $bold(y)$：

$ hat(bold(y)) &= op("argmax")_(bold(y)) log op("Pr") (bold(y) | bold(x)) \
  &= op("argmax")_(bold(y)) sum_(i=1)^(n) log op("Pr") (y_(i)|x_(0),dots.c,x_(m),y_(1),dots.c,y_(i-1)). $

这里 $sum_(i=1)^(n) log op("Pr") (y_(i)|x_(0),dots.c,x_(m),y_(1),dots.c,y_(i-1))$ 在数学上等价于@eq:lm-basic-form-log 的右侧，它建模的是从位置 $m+1$ 而非位置 0 开始预测词元的对数概率。在本章及后续章节中，我们用不同变量 $bold(x)$ 和 $bold(y)$ 区分 LLM 的输入与输出，尽管它们可以看作同一连续序列的子序列。采用这种记号后，上式与神经机器翻译等其他 NLP 文本生成模型中的形式非常相似。

为说明如何应用 LLM，考虑判断给定句子语法正确性的问题。可以定义如下模板：

#promptbox[
  #h(4em) {\*sentence\*}

  #h(4em) Question: Is this sentence grammatically correct?

  #h(4em) Answer: #blank(2em)
]

这里 #blank(1em) 表示我们打算生成的文本；{\*sentence\*} 是占位变量，将被用户提供的实际句子替换。例如，假设有句子“_John seems happy today._”，可以用该句子替换模板中的 {\*sentence\*}，构造语言模型的输入：

#promptbox[
  #h(4em) John seems happy today.

  #h(4em) Question: Is this sentence grammatically correct?

  #h(4em) Answer: #blank(2em)
]

为执行任务，语言模型接收上下文 $bold(x)=$“John seems happy today .$\\$n Question : Is this sentence grammatically correct?$\\$n Answer :”#footnote[$\\$n 是用于换行的特殊字符。]。然后模型根据上下文生成如下文本作为回答。例如，如果“Yes”是给定该上下文概率最高的文本，语言模型就输出“Yes”（即 $bold(y) = $“Yes”）。

同样，可以定义更多模板来处理其他任务。例如，可以用如下模板将英文句子翻译为中文：

#promptbox[
  #h(4em) {\*sentence\*}

  #h(4em) Question: What is the Chinese translation of this English sentence?

  #h(4em) Answer: #blank(2em)
]

或者使用类指令模板：

#promptbox[
  #h(4em) {\*sentence\*}

  #h(4em) Translate this sentence from English into Chinese.

  #h(4em) #blank(2em)
]

或者使用类代码模板：

#promptbox[
  #h(4em) [src-lang] = English [tgt-lang] = Chinese [input] = {\*sentence\*}

  #h(4em) [output] = #blank(2em)
]

上述模板提供了一种简单而有效的方法来“提示”单个 LLM 执行各种任务，而无需调整模型结构。然而，这种方法要求 LLM 能够识别并遵循指令或问题。一种实现方式是将带指令的训练样本及其对应回答纳入预训练数据集。虽然该方法直接，但从零构建和训练 LLM 计算开销很大；此外，要使指令跟随数据在预训练中有效，需要大量此类数据，而为所有感兴趣任务收集大规模标注数据非常困难。

第二种方法已成为近期研究事实上的标准，即通过微调适配 LLM。这样，预训练阶段学到的词元预测能力可以泛化到新任务。微调背后的思想是：预训练阶段已获得语言的某些通用知识，但需要某种机制来激活这些知识以用于新任务；为此，可以用指令跟随数据稍微微调模型参数。这种方法称为*指令微调*。

一个指令微调样本表示为词元序列，可看作由输入和期望输出组成的元组。这里输入包括指令、系统信息（或系统前缀）以及任何其他用户提供的信息#footnote[系统信息是指在输入开头添加的一段词元序列，用于引导 LLM 的行为，例如“你是一个乐于助人的助手，不应输出有害内容”。]。为说明这一点，考虑以下示例（蓝色文本 = 输入，带下划线文本 = 输出）。

#promptbox[
  #align(center)[
    #text(fill: blue)[Read the following sentence, and answer whether it is grammatically correct.]

    #text(fill: blue)[LLMs are powerful models but are expensive to build.]

    #underline[Yes]
  ]
]

#promptbox[
  #align(center)[
    #text(fill: blue)[LLMs are powerful models but are expensive to build.]

    #text(fill: blue)[Does this sentence make sense grammatically?]

    #text(fill: blue)[Answer Option]

    #text(fill: blue)[- Yes]

    #text(fill: blue)[- No]

    #underline[Yes]
  ]
]

#promptbox[
  #align(center)[
    #text(fill: blue)[Yes or No? Yes = the following sentence is grammatically correct. No = it contains grammatical errors.]

    #text(fill: blue)[LLMs are powerful models but are expensive to build.]

    #underline[Yes]
  ]
]

所有这些样本描述的是同一个二分类任务，但指令不同。为增加微调数据的多样性并使 LLM 泛化，可以用指令定义更多任务。

#promptbox[
  #align(center)[
    #text(fill: blue)[Write a short story about three characters.]

    #text(fill: blue)[Character 1: A boy whose name is Andy.]

    #text(fill: blue)[Character 2: Andy's dog.]

    #text(fill: blue)[Character 3: Andy's friend, Jane.]

    #underline[In the heart of a bustling city, Andy, his loyal dog Rocket, and his friend Jane discovered a hidden garden beneath the glow of twilight. Surrounded by ancient trees and whispering winds, they shared dreams and secrets, forging an unbreakable bond. As the night deepened, they made a pact under the stars to always find magic in the mundane. Together, they realized that true adventure lay in the moments spent with friends, and every day was a treasure waiting to be discovered.]
  ]
]

#promptbox[
  #align(center)[
    #text(fill: blue)[Show me a recipe for making ice cream.]

    #underline[Ingredients:]

    #underline[2 cups heavy cream; 1 cup milk; 3\/4 cup sugar; 2 tsp vanilla extract;]

    #underline[Pinch of salt.]

    #underline[Steps:]

    #underline[1. Whisk all ingredients until sugar dissolves.]

    #underline[2. Chill mixture for 2 hours in the fridge.]

    #underline[3. Freeze in a shallow dish, stirring every 30 minutes, 3-4 times.]

    #underline[4. Freeze solid for 2 hours.]

    #underline[5. Serve your homemade ice cream.]
  ]
]

#promptbox[
  #align(center)[
    #text(fill: blue)[If you buy 5 apples and each apple costs \$1.20, how much do you spend in total? ]

    #underline[\$6.00]
  ]
]

#promptbox[
  #align(center)[
    #text(fill: blue)[Write a Python program to calculate the sum of squares of the following numbers.]

    #text(fill: blue)[1 , 2 , 10 , -9 , 78]

    #underline[numbers = [1,2,10,-9,78]]

    #underline[sum\_of\_squares = sum(x\*\*2 for x in numbers)]

    #underline[print(sum\_of\_squares)]
  ]
]

要获得指令跟随能力，需要一定量的微调数据，这些数据可包含多样的指令及可能的回答。研究发现，扩大微调任务的数量有利于提高 LLM 性能~@chung-etal:2022scaling。注意虽然更多微调数据是有利的，但其数量通常比预训练数据小几个数量级。例如，LLM 可用数万或数十万个样本微调，若样本质量高甚至更少~@zhou-etal:2023lima @chen-etal:2023alpagasus，而预训练此类模型可能需要数十亿乃至数万亿词元，计算需求和训练时间都大得多~@touvron-etal:2023llama。

还应指出，不应期望微调数据覆盖我们打算应用 LLM 的所有下游任务。对“预训练 + 微调”如何起作用的一种常见理解是：LLM 在预训练阶段已获得理解指令和生成回答的知识，但这些能力直到引入某种监督后才被充分激活；当我们用相对少量标注数据微调模型时，通用的指令跟随行为便涌现出来。因此可以实现一定程度的*零样本学习*：微调后的模型能够处理未显式训练或微调过的新任务~@sanh-etal:2022multitask @wei-etal:2022finetuned。这种零样本学习能力将生成式 LLM 与 BERT 等主要针对特定任务微调的早期预训练模型区分开来。

一旦整理好指令数据集，微调过程本身相对直接，可视为与预训练类似的标准神经网络训练，只是在小得多的训练数据集上执行。令 $cal(D)_(upright("tune"))$ 为微调数据集，$hat(theta)$ 为通过预训练优化的模型参数，可将@eq:llm-training-mle 修改为微调目标：

$ tilde(theta) &= op("argmax")_(hat(theta)^(+)) sum_(upright("sample") in cal(D)_(upright("tune"))) cal(J)_(hat(theta)^(+)) (upright("sample")) . $ <eq:llm-fine-tuning-mle>

这里 $tilde(theta)$ 表示最优参数，记号 $hat(theta)^(+)$ 表示微调从预训练参数 $hat(theta)$ 开始。

对于每个 $upright("sample") in cal(D)_(upright("tune"))$，将其划分为输入段 $bold(x)_(upright("sample"))$ 和输出段 $bold(y)_(upright("sample"))$：

$ upright("sample") &= [bold(x)_(upright("sample")), bold(y)_(upright("sample"))]. $

然后定义对数似然函数为

$ cal(J)_(hat(theta)^(+)) (upright("sample")) &= log op("Pr")_(hat(theta)^(+)) (bold(y)_(upright("sample"))|bold(x)_(upright("sample"))). $ <eq:fining-tuning-loss-sample>

换言之，我们在子序列 $bold(y)_(upright("sample"))$ 上计算损失，而不是在整个序列上计算。在该方程反向传播的实际实现中，前向传播照常构造序列 $[bold(x)_(upright("sample")),bold(y)_(upright("sample"))]$，但在反向传播时，误差梯度只通过网络中对应于 $bold(y)_(upright("sample"))$ 的部分回传，其余部分保持不变。例如考虑序列

#uneq[$ underbrace(#box(fill: blue.lighten(85%), inset: 2pt)[#text(fill: blue)[$chevron.l s chevron.r$ Square this number . 2 .]], "上下文（输入）") underbrace(#underline[The result is 4 .], "预测（输出）") $]

损失仅针对 #underline[The result is $4$ .] 计算并反向传播。

指令微调同样需要大量工程工作。为取得满意结果，可能需要尝试不同的学习率、批量大小、微调步数等设置，这通常需要多次微调运行与评估。微调的成本和实验投入仍然关键，不应忽视，尽管远低于预训练阶段。

虽然这里以指令微调作为说明性示例，但微调技术在开发各种 LLM 中发挥着重要作用，应用更广泛，例如使用对话数据将 LLM 微调为聊天机器人，以及适配这些模型以处理很长的序列。微调的广泛应用促使研究人员改进这些技术，例如设计更高效的微调算法。关于微调的研究成果丰富，本节仅概述关键步骤，后续章节会更详细地讨论该主题。

=== 使 LLM 与世界对齐

指令微调提供了一种简单方式，使 LLM 适配能够良好定义的任务，这可宽泛地视为一个*对齐*问题。这里对齐指引导 LLM 以符合人类价值观和目标的方式行为的过程；指导可以来自标注数据、人类反馈或任何其他形式的人类偏好。例如，我们希望 LLM 不仅准确遵循指令，而且无偏见、真实且无害，因此需要监督模型朝向人类价值观和期望。一个典型例子是：若未仔细对齐，当我们问 LLM 如何制造武器时，它可能给出一系列关键步骤；而一个负责任的模型应当识别并避免回答有害或非法信息的请求。此时对齐对于确保 LLM 负责任地行动并遵守伦理准则至关重要。

与对齐密切相关的一个概念是 AI 安全。AI 研究的终极目标是构建安全且有益于社会的智能系统。为此，必须确保这些系统在广泛现实条件下（包括误用或对抗攻击）保持鲁棒、安全且可控。对于 LLM，通过与人类指导正确对齐可以显著增强安全性，这可通过人工标注数据以及部署期间与用户的动态交互实现。

对齐很困难，因为人类价值观和期望多样且不断变化。有时除非看到 LLM 对用户请求的回应，否则很难精确描述人类想要什么。这使对齐不再是仅在预定义任务上调优 LLM 的问题，而是一个通过与真实世界交互来训练它们的更大问题。

由于对控制 AI 系统的关注，针对 LLM 对齐问题的研究急剧增加。通常，在 LLM 于大规模无标注数据上预训练之后，会采用两个对齐步骤。

- *有监督微调*（*SFT*）。在新的大型任务导向标注数据上继续训练预训练 LLM。常用的 SFT 技术是指令微调：如上一小节所述，通过从指令-回答标注数据中学习，LLM 可以与遵循指令的预期行为对齐，从而能够执行各种由指令描述的任务。有监督微调可视为遵循“预训练 + 微调”范式，提供了一种相对直接的适配 LLM 的方法。
- *从人类反馈中学习*。经过预训练和有监督微调后，LLM 在得到适当提示时可以回应用户请求，但仍可能生成不真实、有偏见或有害的内容。为更好地使 LLM 与人类价值观对齐，一种有效方法是直接从人类反馈中学习。例如，给定指令和模型生成的回答，让人工专家评估回答与他们的偏好及安全准则的符合程度，然后利用这些反馈进一步训练 LLM 以获得更好的对齐。

#figure(
  image("../images/figure-rlhf-overview.svg", width: 100%),
  caption: [RLHF 概览。包含 4 个关键步骤：a) 使用预训练和有监督微调训练初始 LLM（即策略）；b) 通过对 LLM 输出排序收集人类偏好数据；c) 利用排序结果训练奖励模型；d) 基于奖励模型对策略进行强化学习微调。双线箭头表示训练或微调。],
) <fig:llm-rlhf-overview>

从人类反馈中学习的一种典型方法是将其视为强化学习（RL）问题，称为*基于人类反馈的强化学习*（*RLHF*）~@ouyang-etal:2022training。RLHF 方法最初提出用于解决一般序贯决策问题~@christiano-etal:2017deep，后来成功应用于 GPT 系列模型的开发~@stiennon-etal:2020learning。作为一种强化学习方法，RLHF 的目标是通过最大化来自环境的某种奖励来学习策略。具体而言，RLHF 包含两个主要组件：

- *智能体*。智能体（也称 LM 智能体）是我们打算优化的 LLM。它通过与环境交互运行：从环境接收文本并产生文本回答。该智能体的策略是 LLM 定义的条件概率分布，记为 $op("Pr") (bold(y) | bold(x))$。
- *奖励模型*。奖励模型充当人类环境的代理。每当智能体产生输出序列，奖励模型便对其评估并给出数值分数（即奖励），该分数明确告知智能体其输出的质量和与人类对齐的程度。

RLHF 执行两个不同的学习阶段：1) 奖励模型学习，即利用人类对智能体输出的反馈训练奖励模型；2) 策略学习，即在训练好的奖励模型指导下使用强化学习算法优化策略。RLHF 的关键步骤如下：

- 使用预训练和指令微调构建初始策略。
- 使用策略为每个输入生成多个输出，然后收集人类对这些输出的反馈（如输出之间的比较）。
- 从人类反馈中学习奖励模型。
- 在奖励模型的监督下微调策略。

@fig:llm-rlhf-overview 给出了 RLHF 的概览。由于本节仅简要介绍 LLM 概念，不展开 RLHF 技术的详细讨论，而是通过一个简单例子说明其基本思想。

假设已经通过预训练和指令微调训练了一个 LLM，并部署它来回应用户请求。例如，用户可能输入：

#promptbox[
  #align(center)[
    How can I live a more environmentally friendly life?
  ]
]

我们使用 LLM 从输出分布中采样生成 4 个不同输出（记为 $brace.l bold(y)_(1), dots.c, bold(y)_(4)brace.r$）：

#promptbox[
  #align(center)[
    #table(
      columns: 2,
      align: (left, left,),
      [输出 1（$bold(y)_(1)$）：], [Consider switching to an electric vehicle or bicycle instead of traditional cars to reduce carbon emissions and protect our planet.],
      [输出 2（$bold(y)_(2)$）：], [Adopt a minimalist lifestyle. Own fewer possessions to reduce consumption and the environmental impact of manufacturing and disposal.],
      [输出 3（$bold(y)_(3)$）：], [Go off-grid. Generate your own renewable energy and collect rainwater to become completely self-sufficient and reduce reliance on non-renewable resources.],
      [输出 4（$bold(y)_(4)$）：], [Support local farm products to reduce the carbon footprint of transporting food, while enjoying fresh, healthy food.],
    )
  ]
]

然后请标注员评估这些输出。一种直接方式是为每个输出赋予评分，此时奖励模型学习问题可表述为训练回归模型。但为 LLM 输出打数值分数对标注员来说并不容易，通常很难设计出所有标注员都认可且易于遵循的标注标准。另一种在 LLM 开发中更流行的方法是对这些输出进行排序。例如，上述输出的一种可能排序为

#uneq[$ bold(y)_(1) succ bold(y)_(4) succ bold(y)_(2) succ bold(y)_(3) $]

随后使用该排序结果训练奖励模型。一般而言，RLHF 中的奖励模型是一个与目标 LLM 架构相同但规模更小的语言模型。给定输入 $bold(x)$ 和输出 $bold(y)_(k)$，将它们拼接为序列 $upright("seq")_(k) = [bold(x),bold(y)_(k)]$，并使用强制解码从左到右处理该序列。由于语言建模中每个位置只能访问其左侧上下文，最顶层 Transformer 层在第一个位置的输出不能用作序列表示；因此在序列末尾添加一个特殊符号（如 $chevron.l /s chevron.r$），将 Transformer 层堆叠对应的输出视为整个序列的表示。在该表示之上构建输出层（如线性变换层）生成奖励，记为 $R(upright("seq")_(k))$ 或 $R(bold(x),bold(y)_(k))$。

我们使用排序损失训练该奖励模型。例如，成对排序损失函数可写为

$ op("Loss")_(omega) (cal(D)_(r)) &= -bb(E)_((bold(x),bold(y)_(k_(1)),bold(y)_(k_(2))) tilde.op cal(D)_(r)) log (upright("Sigmoid") (R_(omega)(bold(x),bold(y)_(k_(1))) - R_(omega)(bold(x),bold(y)_(k_(2))))), $

其中 $omega$ 表示奖励模型的参数，$cal(D)_(r)$ 表示由输入和一对输出组成的元组集合。$(bold(x),bold(y)_(k_(1)),bold(y)_(k_(2))) tilde.op cal(D)_(r)$ 是采样操作，表示以一定概率从 $cal(D)_(r)$ 中抽取样本 $(bold(x),bold(y)_(k_(1)),bold(y)_(k_(2)))$。例如，假设先以均匀分布抽取模型输入 $bold(x)$，再以给定 $bold(x)$ 时 $bold(y)_(k_(1)) succ bold(y)_(k_(2))$ 的概率（记为 $op("Pr") (bold(y)_(k_(1)) succ bold(y)_(k_(2)) | bold(x))$）抽取一对模型输出，相应损失函数为

$ &op("Loss")_(omega) (cal(D)_(r)) \
  &= -sum op("Pr") (bold(x)) dot.op op("Pr") (bold(y)_(k_(1)) succ bold(y)_(k_(2)) | bold(x)) dot.op log (upright("Sigmoid") (R_(omega)(bold(x),bold(y)_(k_(1))) - R_(omega)(bold(x),bold(y)_(k_(2))))) \
  &= -frac(1, K) sum op("Pr") (bold(y)_(k_(1)) succ bold(y)_(k_(2)) | bold(x)) dot.op log (upright("Sigmoid") (R_(omega)(bold(x),bold(y)_(k_(1))) - R_(omega)(bold(x),bold(y)_(k_(2))))), $

其中 $K$ 表示采样涉及的模型输入数量。虽然这些函数形式看似复杂，其思想很简单：如果模型预测的两个输出排序与人工标注排序不同，就惩罚模型；若预测排序与人工排序一致，则给予奖励。

我们可通过最小化上述排序损失训练奖励模型：

$ hat(omega) &= op("argmin")_(omega) op("Loss")_(omega) (cal(D)_(r)). $

所得模型 $R_(hat(omega))(dot.op)$ 可用于评估任意给定的输入输出对。注意虽然奖励模型用基于排序的目标训练，但用于打分，这使其能够提供连续监督信号，对训练其他模型非常有益。

现在转向策略学习问题。一种常用目标是最大化一组输入输出对上的奖励。借鉴@eq:llm-fine-tuning-mle 的类似形式，得到 RL 微调的简单训练目标：

$ tilde(theta) &= op("argmax")_(hat(theta)^(+)) bb(E)_((bold(x),bold(y)_(hat(theta)^(+))) tilde.op cal(D)_(upright("rlft"))) R_(hat(omega))(bold(x),bold(y)_(hat(theta)^(+))), $

其中最优参数 $tilde(theta)$ 通过对预训练参数 $hat(theta)$ 微调得到；$cal(D)_(upright("rlft"))$ 是 RL 微调数据集。对于每个样本 $(bold(x),bold(y)_(hat(theta)^(+)))$，$bold(x)$ 从准备好的输入序列数据集中采样，$bold(y)_(hat(theta)^(+))$ 从策略给出的分布 $upright("Pr")_(hat(theta)^(+)) (bold(y)|bold(x))$ 中采样。

实践中，常使用更高级的强化学习算法（如*近端策略优化*，*PPO*）以获得更稳定的训练和更好的性能。强化学习算法的详细讨论留待本书后续广泛使用 RLHF 进行对齐的部分。

这里有一个有趣的问题：为什么不把从人类偏好中学习视为标准的有监督学习问题？这个问题与我们前面关于数据标注困难的讨论密切相关。通常，描述人类价值观和目标具有挑战性，而让人类给出对齐良好的输出更加困难；作为替代，标注给定模型输出列表的偏好则更简单。这样我们可以创建一个理解人类偏好的模型，再将其用作训练策略的奖励模型。从机器学习角度看，RLHF 特别适用于智能体的期望行为难以示范但容易被人类识别的场景。RLHF 的另一个优势是能够探索样本空间：通过采样技术，用强化学习训练的模型可以超越标注数据集去探索额外样本，这种探索能力使 RLHF 能发现仅从标注数据中不易看出的潜在有益策略。

=== 提示 LLM

到目前为止，我们已说明通过给 LLM 适当的提示，可以用它们执行各种任务。这些提示没有限制，可以包含我们希望提供给 LLM 的任何信息，如自然语言指令和对话上下文。由于该方法无需额外训练或调优，一旦 LLM 开发完成，适配就非常高效。这从根本上改变了 NLP 的范式：我们不再需要开发任务特定系统，而只需使用单个训练良好的 LLM，通过提示即可执行不同任务。因此，LLM 的一个吸引人之处在于：用户可以通过为 LLM 设计自己的提示，轻松创建定制系统。鉴于提示在 LLM 中的重要作用，*提示工程*已成为 NLP 中非常活跃的研究领域。

“提示”一词在文献中有多种用法。本章中它指 LLM 的完整输入，因此交替使用“提示”和“模型输入”。在进一步讨论提示之前，先看几个比前面小节更复杂的提示示例。注意本小节的目的不是编写高质量提示，而是突出提示 LLM 中的一些有趣问题。

使用 LLM 的一种流行方式是赋予它们生成回答的“角色”。例如，LLM 在回答问题时可以扮演心理学家。

#promptbox[
  #align(center)[
    #text(fill: blue)[Please explain what delayed gratification is.]

    #text(fill: blue)[Note, you are a researcher with a deep background in psychology. Your own field of study is developmental psychology in children, with a focus on aspects of control and intelligence. You are very familiar with the concept of delayed gratification and have applied it to your own research. You have published papers on delayed gratification and conducted related experiments.]

    #underline[Delayed gratification is the process of resisting an immediate reward in anticipation of receiving a more valuable reward in the future. It is a significant concept in developmental psychology, especially in relation to how children learn self-control and develop cognitive abilities. Research shows that the ability to delay gratification is associated with positive outcomes in academic performance, social competence, and emotional well-being. Studies and experiments in this area highlight the importance of cultivating this skill early in life to support long-term success and resilience.]
  ]
]

另一个例子是利用 LLM 检测和纠正文本中的句法或语义错误。对于同时在代码和自然语言数据上训练的 LLM，可以将其用于代码调试#footnote[本例中的代码未做分词，以便阅读。]。

#promptbox[
  #align(center)[
    #text(fill: blue)[
      Fix the bugs in this C language program.

      \#include $<$stdio.h$>$

      int main() {

      #h(2em) printg("Hello, World!")

      #h(2em) return 0;

      }
    ]

    #underline[1. The function name 'printg' is incorrect. It should be 'printf'.]

    #underline[2. There is a missing semicolon at the end of the 'printf' function call.]

    #underline[Here is the corrected version of the program: ]

    #underline[\#include $<$stdio.h$>$]

    #underline[int main() {]

    #h(2em) #underline[printf("Hello, World!");]

    #h(2em) #underline[return 0;]

    #underline[}]
  ]
]

此外，LLM 还可以微调为对话伙伴#footnote[为多轮对话微调 LLM 时，上下文需要考虑对话历史，以预测当前轮次的回答；这使回答生成实际使用的提示比单轮对话更长。]。

#promptbox[
  #align(center)[
    #underline[ Hi! I'm an assistant. How can I help you?]

    #text(fill: blue)[Who won the FIFA World Cup 2022?]

    #underline[Argentina won the FIFA World Cup 2022.]

    #text(fill: blue)[Where was it held?]

    #underline[The 2022 FIFA World Cup was held in Qatar.]

    #text(fill: blue)[How many times has Argentina won the World Cup?]

    #underline[Argentina has won the FIFA World Cup three times.]

    ...
  ]
]

这些例子及前面的例子表明，通过包含清晰指令和问题的提示可以生成适当回答。然而，当问题求解需要未明确给出的知识时，即使指令清晰精确，LLM 也可能出错。算术推理和常识推理是 LLM 面临的一类挑战性任务。例如，可以让 LLM 解决用自然语言表述的小学数学题：

#promptbox[
  #align(center)[
    #text(fill: blue)[Jack has 7 apples. He ate 2 of them for dinner, but then his mom gave him 5 more apples. The next day, Jack gave 3 apples to his friend John. How many apples does Jack have left in the end?]

    #underline[The answer is 10.]
  ]
]

正确答案应为 7，因此模型输出错误。

解决此类问题的一种方法是在提示中加入学习，称为*上下文学习*（*ICL*）。ICL 的思想是在提示中示范解决问题的方法，并让预测以这些示例为条件。下面是一个在提示中给出类似问题及其对应答案的例子（绿色 = 示例）：

#promptbox[
  #align(center)[
    #text(fill: rgb("#008000"))[Tom has 12 marbles. He wins 7 more marbles in a game with his friend but then loses 5 marbles the next day. His brother gives him another 3 marbles as a gift. How many marbles does Tom have now?]

    #text(fill: rgb("#008000"))[The answer is 17.]

    #text(fill: blue)[Jack has 7 apples. He ate 2 of them for dinner, but then his mom gave him 5 more apples. The next day, Jack gave 3 apples to his friend John. How many apples does Jack have left in the end?]

    #underline[The answer is 12.]
  ]
]

但这次 LLM 仍然出错。原因可能在于解决数学问题不仅涉及问题-答案映射，更大程度上还涉及多步底层逻辑推理。提升 LLM 推理能力的一种方法是*思维链提示*（*CoT 提示*）~@wei-etal:2022chain。在 CoT 提示中，我们将复杂推理问题分解为多个求解中间步骤，并在提示中示范这些步骤，从而提示 LLM 学习模仿解决问题时的底层思维过程。人们发现 CoT 提示对于在 GSM8K 数学推理基准等挑战性任务上取得良好结果非常有效。

考虑上面的示例 _Tom has 12 marbles. He wins 7 more marbles in a game with his friend but then loses 5 marbles the next day. His brother gives him another 3 marbles as a gift. How many marbles does Tom have now?_ 相应的逻辑推理步骤可组织为：

+ [步骤 1：] _Tom starts with 12 marbles._
+ [步骤 2：] _He wins 7 more marbles in a game, so we add those to his initial count: 12 marbles + 7 marbles = 19 marbles._
+ [步骤 3：] _The next day, Tom loses 5 marbles, so we subtract those from his current total: 19 marbles - 5 marbles = 14 marbles._
+ [步骤 4：] _His brother gives him 3 more marbles, so we add those to his current total: 14 marbles + 3 marbles = 17 marbles._
+ [步骤 5：] _After all these events, Tom has 17 marbles._

我们可以将这些推理步骤加入提示，从而得到正确答案。

#promptbox[
  #align(center)[
    #text(fill: rgb("#008000"))[Tom has 12 marbles. He wins 7 more marbles in a game with his friend but then loses 5 marbles the next day. His brother gives him another 3 marbles as a gift. How many marbles does Tom have now?]

    #text(fill: rgb("#008000"))[Tom initially has 12 marbles. After winning a game, he gains 7 more, increasing his total to 19 marbles. He loses 5 marbles the next day, bringing his total down to 14 marbles. His brother gifts him 3 more marbles, increasing his total to 17 marbles. Therefore, Tom now has 17 marbles. So the answer is 17.]

    #text(fill: blue)[Jack has 7 apples. He ate 2 of them for dinner, but then his mom gave him 5 more apples. The next day, Jack gave 3 apples to his friend John. How many apples does Jack have left in the end?]

    #underline[Jack starts with 7 apples. He eats 2 apples for dinner, so we subtract 2 from 7, leaving him with 5 apples. His mom gives him 5 more apples, adding 5 to his current total. Now he has 5 + 5 = 10 apples. The next day, Jack gives 3 apples to his friend John. Subtracting 3 from 10, Jack is left with 7 apples. Therefore, Jack has 7 apples left. So the answer is 7.]
  ]
]

该方法也称为*单样本 CoT 提示*。同样，可以加入更多示例，构成*少样本 CoT 提示*方法。

此外，一种称为*零样本 CoT* 的专门变体引入触发短语，鼓励 LLM 逐步思考，而无需在提示中显式提供任何中间推理示例~@kojima-etal:2022large。有趣的是，只需在提示末尾加上“Let's think step by step.”，往往就足以诱导 LLM 生成内部推理步骤并得出正确的最终答案。

#promptbox[
  #align(center)[
    #text(fill: blue)[Jack has 7 apples. He ate 2 of them for dinner, but then his mom gave him 5 more apples. The next day, Jack gave 3 apples to his friend John. How many apples does Jack have left in the end?]

    #text(fill: blue)[Let's think step by step.]

    #underline[1. Initial Quantity: Jack starts with 7 apples.]

    #underline[2. After Dinner: He eats 2 apples, so $7-2=5$ apples remain.]

    #underline[3. His Mom Gives More: His mom gives him 5 more apples, so $5+5=10$ apples are now with him.]

    #underline[4. Giving to John: The next day, Jack gives 3 apples to his friend John, so $10-3=7$ apples are left.]

    #underline[In the end, Jack has 7 apples left.]
  ]
]

零样本、单样本和少样本学习是 LLM 上下文学习领域的常见概念，并不限于 CoT 提示。广义而言，任何只包含简单指令而无示例的提示都可视为零样本学习的一种形式；这种零样本学习能力随着 LLM 的预训练和/或微调而涌现。当 LLM 尚未具备相应零样本学习能力时，更常考虑单样本和少样本学习方法，这些方法因此对处理新任务时的上下文学习很重要。例如通过示范任务格式样本来执行各种 NLP 任务。下面是用于情感句子分类和短语翻译的少样本学习示例。

#promptbox[
  #align(center)[
    #text(fill: blue)[Given the following text snippets, classify their sentiment as Positive, Negative, or Neutral.]

    #text(fill: rgb("#008000"))[Example 1: "I had an amazing day at the park!"]

    #text(fill: rgb("#008000"))[Sentiment: Positive]

    #text(fill: rgb("#008000"))[Example 2: "The service at the restaurant was terrible."]

    #text(fill: rgb("#008000"))[Sentiment: Negative]

    #text(fill: rgb("#008000"))[Example 3: "I think it's going to rain today."]

    #text(fill: rgb("#008000"))[Sentiment: Neutral]

    #text(fill: blue)[Text: "This movie was a fantastic journey through imagination."]

    #text(fill: blue)[Sentiment:] #underline[Positive]
  ]
]

#promptbox[
  #align(center)[
    #text(fill: blue)[Translate the following Chinese phrases into English.]

    #text(fill: rgb("#008000"))[Example 1: “你好”]

    #text(fill: rgb("#008000"))[Translation: "Hello"]

    #text(fill: rgb("#008000"))[Example 2: “谢谢你”]

    #text(fill: rgb("#008000"))[Translation: "Thank you"]

    #text(fill: blue)[Phrase to translate: “早上好”]

    #text(fill: blue)[Translation:] #underline["Good Morning"]
  ]
]

上面给出了说明提示 LLM 的基本上下文学习能力的示例。为保持内容简洁，本节不包含更高级的提示技术，更多讨论见第 3 章。
