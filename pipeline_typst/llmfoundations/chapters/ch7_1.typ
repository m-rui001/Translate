#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw


= 预训练

神经序列模型（如 Transformer）的发展，以及大规模自监督学习方面的进步，为通用语言理解与生成打开了大门。这一成就很大程度上归功于预训练：我们从众多基于神经网络的系统中提取公共组件，并利用自监督在海量无标注数据上对它们进行训练。这些预训练模型作为基础模型，可以通过微调或提示轻松适配到不同任务。因此，自然语言处理的范式发生了根本性转变。在许多情况下，不再需要针对特定任务进行大规模有监督学习，而只需适配预训练的基础模型即可。

尽管预训练在近期的 NLP 研究中广受欢迎，但这一概念可以追溯到几十年前深度学习的早期。例如，早期预训练深度学习系统的尝试包括对 RNN、深度前馈网络、自编码器等进行无监督学习~@schmidhuber-etal:2015deep。在现代深度学习时代，各种词嵌入模型的大规模无监督训练部分地引发了预训练的复兴~@Mikolov-et-al:2013distributed @pennington2014glove。同一时期，预训练在计算机视觉领域也引起了广泛关注：骨干模型先在 ImageNet 等规模相对较大的有标注数据集上训练，然后应用于不同的下游任务~@he-etal:2019rethinking @zoph-etal:2020rethinking。NLP 中大规模预训练研究始于利用自监督学习构建语言模型。这一系列模型涵盖了许多著名例子，如 *BERT*~@devlin-etal:2019bert 和 *GPT*~@brown-etal:2020language，它们的核心思想相似：通过训练模型预测海量文本中被掩码的词或未来词，实现通用的语言理解与生成。尽管方法简单，所得模型在捕捉语言结构方面展现出惊人的能力，甚至无需针对这些结构进行显式训练。预训练任务的通用性使系统在大量 NLP 问题上表现优异，甚至超越了先前最先进的有监督系统。最近，预训练大语言模型取得了更大的成功，展现出通向更通用人工智能的激动人心的前景~@bubeck-etal:2023sparks。

本章在 NLP 背景下讨论预训练的概念。首先概述预训练方法及其应用；然后以 BERT 为例，说明如何通过称为*掩码语言建模*的自监督任务训练序列模型；接着讨论将预训练序列模型适配到各种 NLP 任务的方法。由于本章主要关注预训练范式，生成式大语言模型的详细讨论留待后续章节。

== NLP 中的预训练

NLP 中的预训练通常涉及两类任务：序列建模（或序列编码）和序列生成。尽管这些任务形式各异，为简单起见，我们用如下统一的模型来描述：

$ bold(o) &= g(x_(0),x_(1),dots.c,x_(m);theta) \
  &= g_(theta)(x_(0),x_(1),dots.c,x_(m)), $

其中 $brace.l x_(0), x_(1), dots.h, x_(m)brace.r$ 表示输入词元序列#footnote[这里假设词元是分词产生的基本文本单位。在 NLP 中，我们有时交替使用“词元”和“词”这两个术语，尽管它们的含义密切相关但略有不同。]，$x_(0)$ 表示附加在序列起始位置的特殊符号（$chevron.l s chevron.r$ 或 $bold([upright("CLS")])$），$g(dot.op;theta)$（也写作 $g_(theta)(dot.op)$）表示参数为 $theta$ 的神经网络，$bold(o)$ 表示该神经网络的输出。输出 $bold(o)$ 的形式因具体问题而异。例如，在词元预测任务（如语言建模）中，$bold(o)$ 是词表上的概率分布；在序列编码任务中，$bold(o)$ 是输入序列的表示，通常表示为一个实值向量序列。

这里需要考虑两个基本方面：

- 针对预训练任务优化 $theta$。与 NLP 中的标准学习问题不同，预训练并不假设模型将要应用的具体下游任务；相反，目标是训练一个能够泛化到多种任务的模型。
- 将预训练模型 $g_(hat(theta))(dot.op)$ 应用于下游任务。为了将这些模型适配到具体任务，我们需要使用有标注数据微调参数 $hat(theta)$，或者用任务描述对模型进行提示。

本节讨论处理这两个方面的基本概念。

=== 无监督、有监督与自监督预训练

在深度学习中，预训练是指在进一步微调并应用于下游任务之前优化神经网络的过程。该方法基于这样一个假设：在一个任务上预训练的模型可以有效地适配去执行另一个任务。因此，我们不需要在标注数据有限的任务上从零开始训练深层、复杂的神经网络，而是可以利用更容易获得监督信号的任务。这减少了对特定任务人工标注的依赖，使我们能够开发不局限于特定问题的更通用模型。

在深度学习推动神经网络复兴的过程中，许多早期的预训练尝试集中在*无监督学习*上。在这类方法中，神经网络的参数使用与具体目标任务没有直接关系的准则来优化。例如，可以训练模型最小化每一层输入向量的重构交叉熵~@bengio-etal:2006greedy。无监督预训练通常作为有监督学习之前的预备步骤，具有若干优点，例如有助于找到更好的局部极小值，并在训练过程中起到正则化作用~@erhan-etal:2010does。这些好处使后续的有监督学习阶段更容易、更稳定。

第二种方法是在*有监督学习*任务上预训练神经网络。例如，考虑一个旨在将输入序列编码为向量表示的序列模型。在预训练期间，该模型与一个分类层结合，在初始的有监督任务（如情感分析，即判断句子是正面还是负面）上进行训练。为了将预训练序列模型适配到下游任务（如判断序列是主观的还是客观的），我们将初始分类层替换为面向目标任务的新分类层。通常，我们需要使用任务特定的标注数据微调这个组合模型的参数，以优化其性能；微调后的模型随后用于对新序列进行分类。有监督预训练的主要优点是它与标准有监督学习范式直接对齐；然而，随着模型复杂度增加，对标注数据的需求也相应增长，当缺少大规模标注数据集时，这种预训练方式便面临挑战。

第三种方法是*自监督学习*。在这种范式中，神经网络利用从数据本身导出的监督信号进行训练，而非依赖人工标注。这通常通过直接从无标注数据构造训练任务来实现，例如预测输入的缺失部分。尽管自监督学习近来已成为 NLP 的主导方法，但其基本理念与*自训练*等较早的机器学习概念有相似之处。在自训练中，模型需要少量种子数据来构建初始分类器，然后由该分类器为无标注数据生成伪标签，这些伪标签随后用于迭代地改进和引导模型。该方法已成功应用于词义消歧~@yarowsky:1995unsupervised 和文档分类~@blum-and-tom:1998combining 等 NLP 领域。然而，与标准自训练不同，NLP 中的自监督预训练不依赖初始模型来分配离散的伪标签；相反，监督信号直接来自文本本身，整个模型从零开始训练。一个著名的例子是：在文本中掩码某些词元，并要求模型根据周围上下文预测它们，从而训练序列模型。这使得深度神经网络的大规模自监督学习成为可能，并促成了预训练在理解、生成和推理等众多任务中的成功。

@fig:unsupervised-supervised-self-supervised-pre-training 比较了上述三种预训练方法。自监督预训练非常成功，当前大多数最先进的 NLP 模型都基于这一范式。因此，本章及全书的其余部分将重点关注自监督预训练。我们将展示如何通过自监督预训练序列模型，以及如何应用这些预训练模型。

#figure(
  image("../images/figure-unsupervised-supervised-selfsupervised-pre-training.svg", width: 100%),
  caption: [无监督、有监督与自监督预训练示意图。在无监督预训练中，预训练在大规模无标注数据上进行，可视为后续优化过程获得良好起点的预备步骤，但预训练之后仍需付出相当努力用标注数据进一步训练模型。在有监督预训练中，基本假设是不同的（有监督）学习任务之间存在关联，因此可以先在一个任务上训练模型，再通过一定的训练或调优将所得模型迁移到另一个任务。在自监督预训练中，模型通过自监督在大规模无标注数据上进行预训练，能够以这种方式得到有效训练，并可通过微调或提示高效地适配新任务。],
) <fig:unsupervised-supervised-self-supervised-pre-training>

=== 适配预训练模型

如前所述，NLP 预训练中广泛使用两大类模型。

- *序列编码模型*。给定一个词或词元序列，序列编码模型将该序列表示为一个实值向量或一个向量序列，从而得到序列的表示。该表示通常用作另一个模型（如句子分类系统）的输入。
- *序列生成模型*。在 NLP 中，序列生成通常指根据给定上下文生成词元序列的问题。“上下文”一词在不同应用中含义不同。例如，在语言建模中它指前面的词元，在机器翻译中它指源语言序列#footnote[更准确地说，在机器翻译的自回归解码中，每个目标语言词元都同时基于其前面的词元和源语言序列生成。]。

预训练之后，我们需要不同的技术将这些模型应用于下游任务。这里我们关注以下两种方法。

==== 预训练模型的微调 <sec:fine-tuning-encoders>

对于序列编码预训练，适配预训练模型的一种常见方法是微调。令 $upright("Encode")_(theta) (dot.op)$ 表示参数为 $theta$ 的编码器，例如 $upright("Encode")_(theta) (dot.op)$ 可以是标准的 Transformer 编码器。假设我们已经以某种方式预训练了该模型并获得了最优参数 $hat(theta)$，就可以用它来编码输入序列：

$ bold(H) &= upright("Encode")_(hat(theta)) (bold(x)), $

其中 $bold(x)$ 是输入序列 $brace.l x_(0), dots.c, x_(m)brace.r$，$bold(H)$ 是输出表示，即实值向量序列 $brace.l bold(h)_(0),bold(h)_(1),dots.c,bold(h)_(m)brace.r$。由于编码器本身并不是一个独立的 NLP 系统，它通常作为组件集成到更大的系统中。例如，考虑一个识别给定文本极性（如正面、负面或中性）的文本分类问题。我们可以通过在编码器之上加一个分类器来构建文本分类系统。令 $upright("Classify")_(omega) (dot.op)$ 表示参数为 $omega$ 的神经网络，则文本分类模型可表示为

$ op("Pr")_(omega,hat(theta)) (dot.op|bold(x)) &= upright("Classify")_(omega) (bold(H)) \
  &= upright("Classify")_(omega) (upright("Encode")_(hat(theta)) (bold(x))). $

这里 $op("Pr")_(omega,hat(theta)) (dot.op|bold(x))$ 是标签集合 $brace.l upright("positive"), upright("negative"), upright("neutral")brace.r$ 上的概率分布，分布中概率最高的标签被选为输出。为保持记号简洁，我们用 $F_(omega,hat(theta))(dot.op)$ 表示 $upright("Classify")_(omega) (upright("Encode")_(hat(theta)) (dot.op))$。

由于模型参数 $omega$ 和 $hat(theta)$ 并未针对目标分类任务显式优化，我们不能直接使用这个组合模型，而必须使用针对该任务调整过的模型版本。一种典型方法是通过下游任务提供的显式标签对模型进行微调。我们可以在标注数据集上训练 $F_(omega,hat(theta))(dot.op)$，将其视为标准的有监督学习任务，这一微调过程产生进一步优化的参数 $tilde(omega)$ 和 $tilde(theta)$。另一种做法是冻结编码器参数 $hat(theta)$ 以保持其预训练状态，只优化 $omega$，从而使分类器能够高效地适配并有效地利用预训练编码器。

获得微调后的模型后，我们可以用它来分类新文本。例如，假设有一条发布在旅游网站上的评论：

#align(center)[
  I love the food here. It's amazing!
]

我们首先将这段文本分词为词元#footnote[文本可以有许多不同的分词方式。最简单的一种是将文本切分为英文单词和标点：$brace.l"I", "love", "the", "food", "here", ".", "It", "'s", "amazing", "!"brace.r$。]，然后将词元序列 $bold(x)_(upright("new"))$ 输入微调后的模型 $F_(tilde(omega),tilde(theta))(dot.op)$。模型给出类别上的分布：

$ F_(tilde(omega),tilde(theta))(bold(x)_(upright("new"))) &= mat(delim: "[", op("Pr") (upright("positive")|bold(x)_(upright("new"))), op("Pr") (upright("negative")|bold(x)_(upright("new"))), op("Pr") (upright("neutral")|bold(x)_(upright("new")))). $

然后我们选择概率最高的标签作为输出。在这个例子中是 $upright("positive")$。

一般来说，微调所使用的标注数据量相比预训练数据要小，因此微调的计算开销较低。这使得预训练模型的适配在实践中非常高效：给定一个预训练模型和一个下游任务，我们只需收集少量标注数据，并在这些数据上稍微调整模型参数即可。关于微调的更详细讨论见第 @sec:pre-training-application 节。

==== 预训练模型的提示

与序列编码模型不同，序列生成模型通常可以独立用于解决语言生成问题，如问答和机器翻译，无需额外模块。因此，将这些模型作为完整系统在下游任务上微调是很直接的。例如，我们可以在一些双语数据上微调预训练的编码器-解码器多语言模型，以提升其在特定翻译任务上的性能。

在各种序列生成模型中，一个值得注意的例子是在极大量数据上训练的大语言模型。这些模型只需根据前面的词元预测下一个词元。尽管词元预测是一个传统上用于语言建模的简单任务，但在大规模下执行它能使模型获得广泛的语言知识和世界知识。因此，预训练的大语言模型展现出卓越的词元预测能力，使得通过提示将众多 NLP 任务表述为简单的文本生成问题成为可能。例如，我们可以将上述文本分类问题表述为文本生成任务。

#align(center)[
  I love the food here. It's amazing! I'm #blank(3em)
]

这里 #blank(1em) 表示我们想要预测的词或短语（称为*补全*）。如果预测出的词是 _happy_、_glad_、_satisfied_ 或相关的正面词，我们就可以将文本分类为 $upright("positive")$。这个例子展示了一种简单的提示方法：将输入文本与 _I'm_ 拼接形成提示，然后由补全内容帮助决定原始文本应被赋予哪个标签。

鉴于大语言模型强大的语言理解与生成能力，提示可以指示这些模型执行更复杂的任务。下面的例子展示了如何指示 LLM 进行极性分类：

#promptbox[
  Assume that the polarity of a text is a label chosen from {positive, negative, neutral}. Identify the polarity of the input.

  #text(fill: blue)[Input]: I love the food here. It's amazing!

  #text(fill: red)[Polarity]: #blank(3em)
]

前两句话是对任务的描述。#text(fill: blue)[Input] 和 #text(fill: red)[Polarity] 分别表示输入和输出的指示符。我们希望模型补全文本，同时给出正确的极性标签。通过使用基于指令的提示，我们可以让大语言模型解决 NLP 问题，而无需额外训练。

这个例子还展示了大语言模型的零样本学习能力，即能够执行训练中未见过的任务。从神经网络中引出新能力的另一种方法是少样本学习，这通常通过*上下文学习*（*ICL*）实现。更具体地说，我们添加一些展示输入与输出如何对应的样本。这些样本称为*示例*（demonstrations），用于教会大语言模型如何执行任务。下面是一个带示例的例子：

#promptbox[
  Assume that the polarity of a text is a label chosen from {positive, negative, neutral}. Identify the polarity of the input.

  #text(fill: blue)[Input]: The traffic is terrible during rush hours, making it difficult to reach the airport on time.

  #text(fill: red)[Polarity]: Negative

  #text(fill: blue)[Input]: The weather here is wonderful.

  #text(fill: red)[Polarity]: Positive

  #text(fill: blue)[Input]: I love the food here. It's amazing!

  #text(fill: red)[Polarity]: #blank(3em)
]

提示和上下文学习在大语言模型近期的兴起中发挥了重要作用，我们将在第 3 章更详细地讨论这些技术。不过值得注意的是，尽管提示是适配大语言模型的一种强大方式，仍然需要一定的调优工作来确保模型能够准确遵循指令；此外，微调过程对于使模型的价值观与人类价值观对齐至关重要。关于微调的更详细讨论见第 4 章。

== 自监督预训练任务

本节考虑针对不同神经架构的自监督预训练方法，包括仅解码器、仅编码器和编码器-解码器架构。由于 Transformer 构成了 NLP 中大多数预训练模型的基础，我们将讨论限定于 Transformer。不过，预训练是一个宽泛的概念，为使本节简洁，我们仅简要介绍基本方法。

=== 仅解码器预训练 <sec:decoder-only-pre-training>

仅解码器架构已被广泛用于开发语言模型~@radford-etal:2018improving。例如，只需去掉 Transformer 解码器的交叉注意力子层，就可以将其用作语言模型。这样的模型根据前面的词元预测下一个词元在词表上的概率分布，预测输出是概率最高的词元。训练该模型的标准方式与传统语言建模相同，即最小化一组词元序列上的损失函数。

令 $upright("Decoder")_(theta) (dot.op)$ 表示参数为 $theta$ 的解码器。在每个位置 $i$，解码器根据前面的上下文 $brace.l x_(0), dots.h, x_(i)brace.r$ 生成下一个词元上的分布，记作 $op("Pr")_(theta) (dot.op|x_(0), dots.h, x_(i))$（简记为 $bold(p)_(i+1)^(theta)$）。假设同一位置上有金标准目标分布，记作 $bold(p)_(i+1)^(upright("gold"))$。在语言建模中，可以将 $bold(p)_(i+1)^(upright("gold"))$ 视为正确下一个词的一热表示。然后我们定义损失函数 $cal(L) (bold(p)_(i+1)^(theta), bold(p)_(i+1)^(upright("gold")))$ 来度量模型预测与目标分布之间的差异。在 NLP 中通常使用交叉熵损失。

给定词元序列 $bold(x) = brace.l x_(0),dots.c,x_(m)brace.r$，该序列上的损失是各个位置 $brace.l 0,dots.c,m-1 brace.r$ 上损失之和：

$ op("Loss")_(theta) (x_(0),dots.c,x_(m)) &= sum_(i=0)^(m-1) cal(L) (bold(p)_(i+1)^(theta),bold(p)_(i+1)^(upright("gold"))) \
  &= sum_(i=0)^(m-1) op("CrossEntropy") (bold(p)_(i+1)^(theta),bold(p)_(i+1)^(upright("gold"))), $

其中 $op("CrossEntropy") (dot.op)$ 表示标准交叉熵损失，$bold(p)_(i+1)^(upright("gold"))$ 是 $x_(i+1)$ 的一热表示。

该损失函数可以扩展到序列集合 $cal(D)$。此时，预训练的目标是找到使 $cal(D)$ 上的损失最小的最优参数：

$ hat(theta) &= op("argmin")_(theta) sum_(bold(x) in cal(D)) op("Loss")_(theta) (bold(x)). $

注意该目标在数学上等价于最大似然估计，也可以重新表述为：

$ hat(theta) &= op("arg")max_(theta) sum_(bold(x) in cal(D)) log op("Pr")_(theta) (bold(x)) \
  &= op("arg")max_(theta) sum_(bold(x) in cal(D)) sum_(i=0)^(|bold(x)|-2) log op("Pr")_(theta) (x_(i+1) | x_(0), dots.h, x_(i)). $

利用这些优化后的参数 $hat(theta)$，我们可以使用预训练语言模型 $upright("Decoder")_(hat(theta)) (dot.op)$ 计算给定序列每个位置上的概率 $op("Pr")_(hat(theta)) (x_(i+1) | x_(0),dots.c,x_(i))$。

=== 仅编码器预训练 <sec:encoder-only-pre-training>

如第 @sec:fine-tuning-encoders 节所定义，编码器 $upright("Encode")_(theta) (dot.op)$ 是一个读取词元序列 $bold(x) = brace.l x_(0), dots.h, x_(m)brace.r$ 并产生向量序列 $bold(H) = brace.l bold(h)_(0), dots.h, bold(h)_(m)brace.r$ 的函数#footnote[如果将 $bold(h)_(i)$ 视为行向量，则 $bold(H)$ 可写为 $bold(H) = mat(delim: "[", bold(h)_(0); dots.v; bold(h)_(m)).$]。训练该模型并不简单，因为我们没有金标准数据来衡量该函数产生的连续表示的质量。编码器预训练的一种典型方法是将编码器与任务特定的输出层结合，以获得现成的监督信号。@fig:pre-training-encoder-architecture 展示了预训练 Transformer 编码器的一种常见架构，我们在编码器之上加入一个 Softmax 层。该架构与基于解码器的语言模型基本相同，输出是概率分布序列：

$ mat(delim: "[", bold(p)_(1)^(bold(W),theta); dots.v; bold(p)_(m)^(bold(W),theta)) &= op("Softmax")_(bold(W)) (upright("Encode")_(theta) (bold(x))). $

#figure(
  image("../images/figure-pre-training-and-applying-encoders.svg", width: 100%),
  caption: [预训练 Transformer 编码器（左）以及随后应用预训练编码器（右）。在预训练阶段，编码器与 Softmax 层一起通过自监督训练。在应用阶段，去掉 Softmax 层，并将预训练编码器与预测网络结合以解决特定问题。通常，为了更好地适配这些任务，会使用标注数据对系统进行微调。],
) <fig:pre-training-encoder-architecture>

这里 $bold(p)_(i)^(bold(W),theta)$ 是位置 $i$ 处的输出分布 $op("Pr") (dot.op|bold(x))$。我们用 $op("Softmax")_(bold(W)) (dot.op)$ 表示 Softmax 层由 $bold(W)$ 参数化，即 $op("Softmax")_(bold(W)) (bold(H)) = op("Softmax") (bold(H) dot.op bold(W))$。为记号简洁，有时会省略每个概率分布上标中的 $bold(W)$ 和 $theta$。

该模型与标准语言模型的区别在于，输出 $bold(p)_(i)$ 在编码器预训练和语言建模中含义不同。在语言建模中，$bold(p)_(i)$ 是预测下一个词元的概率分布，遵循自回归解码过程：语言模型只观察位置 $i$ 及之前的词，并预测下一个词。相比之下，在编码器预训练中，整个序列一次性被观察到，因此当模型已经看到某个词元时，预测它就变得很简单。

==== 掩码语言建模

编码器预训练最流行的方法之一是*掩码语言建模*，它构成了著名的 BERT 模型的基础~@devlin-etal:2019bert。掩码语言建模的思想是通过掩掉输入序列中的部分词元，并训练模型预测被掩码的词元，从而构造预测挑战。在这个意义上，传统语言建模问题（有时称为*因果语言建模*）是掩码语言建模的特例：在每个位置，我们掩掉右侧上下文中的词元，并利用左侧上下文预测该位置的词元。然而，在因果语言建模中，只有左侧上下文用于词元预测，模型无法访问右侧上下文中的词元；而在掩码语言建模中，所有未被掩码的词元都用于预测，从而形成一个同时基于左右上下文进行预测的双向模型。

更形式化地说，对于输入序列 $bold(x)=x_(0)dots.c x_(m)$，假设我们掩掉位置 $cal(A) (bold(x)) = brace.l i_(1),dots.c,i_(u)brace.r$ 上的词元，于是得到掩码后的词元序列 $overline(bold(x))$，其中 $cal(A) (bold(x))$ 中每个位置的词元都被替换为特殊符号 $[upright("MASK")]$。例如，对于下面的序列

#align(center)[
  The early bird catches the worm
]

我们可能得到如下的掩码词元序列

#align(center)[
  The $[upright("MASK")]$ bird catches the $[upright("MASK")]$
]

其中我们掩掉了词元 _early_ 和 _worm_（即 $i_(1) = 2$，$i_(2) = 6$）。

现在我们有两条序列 $bold(x)$ 和 $overline(bold(x))$。模型经过优化，能够根据 $overline(bold(x))$ 正确预测 $bold(x)$。这可以看作类似自编码的过程，训练目标是最大化重构概率 $op("Pr") (bold(x)|overline(bold(x)))$。注意 $bold(x)$ 与 $overline(bold(x))$ 之间存在简单的逐位置对齐：$overline(bold(x))$ 中未被掩码的词元与 $bold(x)$ 同一位置的词元相同，因此无需考虑对这些未掩码词元的预测。这导出一个简化的训练目标，只最大化被掩码词元的概率。可以用最大似然估计的形式将该目标表示为

$ (hat(bold(W)),hat(theta)) &= op("argmax")_(bold(W),theta) sum_(bold(x) in cal(D)) sum_(i in cal(A) (bold(x))) log op("Pr")_(i)^(bold(W),theta) (x_(i)|overline(bold(x))), $

或者用交叉熵损失表示：

$ (hat(bold(W)),hat(theta)) &= op("argmin")_(bold(W),theta) sum_(bold(x) in cal(D)) sum_(i in cal(A) (bold(x))) op("CrossEntropy") (bold(p)_(i)^(bold(W),theta),bold(p)_(i)^(upright("gold"))), $

其中 $op("Pr")_(k)^(bold(W),theta) (x_(k)|overline(bold(x)))$ 是给定损坏输入 $overline(bold(x))$ 时位置 $k$ 上真实词元 $x_(k)$ 的概率，$bold(p)_(k)^(bold(W),theta)$ 是给定损坏输入 $overline(bold(x))$ 时位置 $k$ 上的概率分布。为说明这一点，考虑上面的例子，其中序列“_the early bird catches the worm_”的两个词元被掩码。对于该例，目标是最大化对数概率之和：

$ op("Loss") &= log op("Pr") (x_(2) = "early" | overline(bold(x)) = "[" upright("CLS") "] The " underbrace("[" upright("MASK") "]", overline(x)_(2)) " bird catches the " underbrace("[" upright("MASK") "]", overline(x)_(6))) + \
  & quad log op("Pr") (x_(6) = "worm" | overline(bold(x)) = "[" upright("CLS") "] The " underbrace("[" upright("MASK") "]", overline(x)_(2)) " bird catches the " underbrace("[" upright("MASK") "]", overline(x)_(6))). $

一旦获得优化后的参数 $hat(bold(W))$ 和 $hat(theta)$，就可以丢弃 $hat(bold(W))$，进而微调预训练编码器 $upright("Encode")_(hat(theta)) (dot.op)$，或直接将其应用于下游任务。

==== 排列语言建模

虽然掩码语言建模简单且应用广泛，但它引入了新问题。一个缺点是需要使用特殊词元 $[upright("MASK")]$ 时仅在训练时出现，测试时并不出现，导致训练与推断之间的差异。此外，自编码过程忽略了被掩码词元之间的依赖关系。例如在前面的例子中，对 $x_(2)$（即第一个被掩码的词元）的预测是独立于 $x_(6)$（即第二个被掩码的词元）进行的，尽管在句子语境中 $x_(6)$ 和 $x_(2)$ 彼此相关。

这些问题可以通过*排列语言建模*预训练方法解决~@yang-etal:2019xlnet。与因果语言建模类似，排列语言建模也进行词元的顺序预测；但与因果建模中预测遵循文本自然顺序（如从左到右或从右到左）不同，排列语言建模允许以任意顺序进行预测。方法很直接：我们确定一个词元预测顺序，然后按第 @sec:decoder-only-pre-training 节所述的标准语言建模方式训练模型。注意在这种方法中，文本中词元的实际顺序保持不变，只是预测这些词元的顺序与标准语言建模不同。例如，考虑一个包含 5 个词元的序列 $x_(0) x_(1) x_(2) x_(3) x_(4)$。令 $bold(e)_(i)$ 表示 $x_(i)$ 的嵌入（即词元嵌入与位置嵌入的组合）。在标准语言建模中，我们按 $x_(0) arrow.r x_(1) arrow.r x_(2) arrow.r x_(3) arrow.r x_(4)$ 的顺序生成序列，序列概率可通过生成过程建模：

$ op("Pr") (bold(x)) &= op("Pr") (x_(0)) dot.op op("Pr") (x_(1)|x_(0)) dot.op op("Pr") (x_(2)|x_(0),x_(1)) dot.op op("Pr") (x_(3)|x_(0),x_(1),x_(2)) dot.op \
  & quad op("Pr") (x_(4)|x_(0),x_(1),x_(2),x_(3)). $

实践中，模型以词元嵌入而非词元本身为条件，因此上式可改写为

$ op("Pr") (bold(x)) &= op("Pr") (x_(0)) dot.op op("Pr") (x_(1)|bold(e)_(0)) dot.op op("Pr") (x_(2)|bold(e)_(0),bold(e)_(1)) dot.op op("Pr") (x_(3)|bold(e)_(0),bold(e)_(1), bold(e)_(2)) dot.op \
  & quad op("Pr") (x_(4)|bold(e)_(0), bold(e)_(1), bold(e)_(2), bold(e)_(3)). $

现在，考虑另一种词元预测顺序：$x_(0) arrow.r x_(4) arrow.r x_(2) arrow.r x_(1) arrow.r x_(3)$。序列生成过程可表示为：

$ op("Pr") (bold(x)) &= op("Pr") (x_(0)) dot.op op("Pr") (x_(4)|bold(e)_(0)) dot.op op("Pr") (x_(2)|bold(e)_(0), bold(e)_(4)) dot.op op("Pr") (x_(1)|bold(e)_(0), bold(e)_(4), bold(e)_(2)) dot.op \
  & quad op("Pr") (x_(3)|bold(e)_(0), bold(e)_(4), bold(e)_(2), bold(e)_(1)) . $ <eq:permuted-factorization-lm-example>

这种新的预测顺序允许一些词元基于更广泛的上下文生成，而不像标准语言模型那样仅限于前面的词元。例如，在生成 $x_(3)$ 时，模型同时考虑其左侧上下文（即 $brace.l bold(e)_(0), bold(e)_(1), bold(e)_(2)brace.r$）和右侧上下文（即 $brace.l bold(e)_(4)brace.r$）。嵌入 $bold(e)_(0), bold(e)_(1), bold(e)_(2), bold(e)_(4)$ 包含了 $x_(0), x_(1), x_(2), x_(4)$ 的位置信息，从而保留了词元的原始顺序。因此，该方法某种程度上类似于掩码语言建模：我们掩掉 $x_(3)$，并利用其周围词元 $x_(0), x_(1), x_(2), x_(4)$ 预测该词元。

排列语言模型在 Transformer 上实现起来相对容易。由于自注意力本身具有排列不变性，且位置信息通过位置嵌入单独编码，我们无需显式重排输入序列就能得到如@eq:permuted-factorization-lm-example 的分解。相反，只需为自注意力设置合适的掩码即可完成排列。例如，考虑计算 $op("Pr") (x_(1) | bold(e)_(0), bold(e)_(4), bold(e)_(2))$ 的步骤：我们可以保持 $x_(0), x_(1), x_(2), x_(3), x_(4)$ 在原位置不变，只需在自注意力计算中阻止 $x_(1)$ 关注 $x_(3)$，如下图所示。

#align(center)[
  #canvas({
    let xs = range(5).map(i => (i * 1.35, 0))
    for i in range(5) {
      draw.content((i * 1.35, 0), text(size: 9pt)[$x_#i$], anchor: "center")
      let fill-col = if i == 3 { rgb("#d9d9d9") } else { rgb("#5b9bd5") }
      draw.rect((i * 1.35 - 0.32, -0.78), (i * 1.35 + 0.32, -0.14), fill: fill-col, stroke: 0.6pt + luma(40))
    }
    // 箭头：x0,x2,x4 指向 x1
    draw.bezier((0, 0.28), (1.08, 0.30), (0, 1.0), (0.85, 1.0), mark: (end: "stealth", scale: 0.6), stroke: 0.8pt)
    draw.bezier((2.7, 0.28), (1.62, 0.30), (2.6, 0.95), (1.9, 0.95), mark: (end: "stealth", scale: 0.6), stroke: 0.8pt)
    draw.bezier((5.4, 0.28), (1.78, 0.30), (4.2, 1.85), (1.0, 1.85), mark: (end: "stealth", scale: 0.6), stroke: 0.8pt)
    draw.content((-0.6, -0.46), text(size: 7.5pt)[自注意力掩码：], anchor: "east")
    draw.content((-0.6, -1.02), text(size: 6.8pt, fill: luma(60))[蓝色 = 有效注意力], anchor: "west")
    draw.content((-0.6, -1.32), text(size: 6.8pt, fill: luma(60))[灰色 = 被屏蔽的注意力], anchor: "west")
  })
  #v(0.15em)
  #text(size: 9pt)[排列语言建模示例：在计算 $x_(1)$ 的表示时，$x_(1)$ 可以关注 $x_(0)、x_(2)、x_(4)$，但不关注 $x_(3)$。]
]

为了更清晰地说明，@fig:comparison-of-masking-for-pre-training-lms 比较了因果语言建模、掩码语言建模和排列语言建模的自注意力掩码结果。

#figure(
  image("../images/figure-masking-for-different-language-models.svg", width: 100%),
  caption: [因果语言建模、掩码语言建模与排列语言建模的自注意力掩码结果比较。灰色单元格表示位置 $j$ 的词元不关注位置 $i$ 的词元；蓝色单元格 $(i,j)$ 表示位置 $j$ 的词元关注位置 $i$ 的词元。$bold(e)_(upright("mask"))$ 表示符号 $[upright("MASK")]$ 的嵌入，它是词元嵌入与位置嵌入的组合。],
) <fig:comparison-of-masking-for-pre-training-lms>

==== 将预训练编码器作为分类器 <sec:pre-training-as-classification>

训练编码器的另一种常见方法是使用分类任务。在自监督学习中，这通常通过从无标注文本构造新的分类挑战来实现。设计分类任务的方法多种多样，这里介绍两种流行任务。

一种简单的方法称为*下一句预测*（*NSP*），见于 BERT 的原始论文~@devlin-etal:2019bert。NSP 基于这样一个假设：好的文本编码器应能捕捉两个句子之间的关系。为了建模这种关系，NSP 使用两个连续句子 $upright("Sent")_(A)$ 和 $upright("Sent")_(B)$ 的编码器输出来判断 $upright("Sent")_(B)$ 是否是紧随 $upright("Sent")_(A)$ 的下一句。例如，假设 $upright("Sent")_(A) = "It is raining ."$，$upright("Sent")_(B) = "I need an umbrella ."$，编码器的输入序列可以是

#align(center)[
  $[upright("CLS")]$ It is raining . $[upright("SEP")]$ I need an umbrella . $[upright("SEP")]$
]

其中 $[upright("CLS")]$ 是起始符号（即 $x_(0)$），常用于编码器预训练；$[upright("SEP")]$ 是分隔两个句子的分隔符。该序列的处理遵循 Transformer 编码的标准流程：首先将每个词元 $x_(i)$ 表示为其对应的嵌入 $bold(e)_(i)$，然后将嵌入序列 $brace.l bold(e)_(0),dots.c,bold(e)_(m)brace.r$ 输入编码器，得到输出序列 $brace.l bold(h)_(0),dots.c,bold(h)_(m)brace.r$。由于 $bold(h)_(0)$ 通常被视为整个序列的表示，我们在其之上加入一个 Softmax 层来构建二分类系统。该过程如下图所示：

#align(center)[
  #table(
    columns: 13,
    align: (right, center, center, center, center, center, center, center, center, center, center, center, center,),
    [词元：], [#text(fill: red)[$[upright("CLS")]$]], [It], [is], [raining], [.], [$[upright("SEP")]$], [I], [need], [an], [umbrella], [.], [$[upright("SEP")]$],
    [嵌入：], [#text(fill: red)[$bold(e)_(0)$]], [$bold(e)_(1)$], [$bold(e)_(2)$], [$bold(e)_(3)$], [$bold(e)_(4)$], [$bold(e)_(5)$], [$bold(e)_(6)$], [$bold(e)_(7)$], [$bold(e)_(8)$], [$bold(e)_(9)$], [$bold(e)_(10)$], [$bold(e)_(11)$],
    [], [#text(fill: red)[$arrow.b$]], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$],
    [], table.cell(colspan: 12)[编码器],
    [], [#text(fill: red)[$arrow.b$]], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$],
    [编码：], [#text(fill: red)[$bold(h)_(0)$]], [$bold(h)_(1)$], [$bold(h)_(2)$], [$bold(h)_(3)$], [$bold(h)_(4)$], [$bold(h)_(5)$], [$bold(h)_(6)$], [$bold(h)_(7)$], [$bold(h)_(8)$], [$bold(h)_(9)$], [$bold(h)_(10)$], [$bold(h)_(11)$],
    [], [$arrow.b$],
    [], table.cell(colspan: 3)[Softmax],
    [], [$arrow.b$],
    [], table.cell(colspan: 3)[是否为下一句？],
  )
]

为生成训练样本，我们从文本语料中抽取句子对：正样本由两个实际连续的句子组成，负样本则将某个句子与语料中随机选取的另一个句子配对。因此，训练该模型就等同于训练一个分类器。通常，NSP 作为基于掩码语言建模的预训练中的一个附加训练损失函数使用。

将 Transformer 编码器作为分类器训练的第二类方法在词元层面施加基于分类的监督信号。例如，#cite(<clark-etal:2019electra>, form: "prose") 在其 ELECTRA 模型中提出训练一个 Transformer 编码器，以判断每个输入词元是与原始词元相同还是以某种方式被替换过。该方法的第一步是从给定的词元序列生成一条新序列，其中部分词元被改动。为此，应用一个小型掩码语言模型（称为生成器）：我们随机掩码一些词元，并训练该模型预测被掩码的词元。对于每个训练样本，该掩码语言模型在每个被掩码位置输出一个词元，它可能与原始词元不同。同时，我们训练另一个 Transformer 编码器（称为判别器）来判断每个预测词元是与原始词元相同还是被改动过。更具体地说，我们用生成器生成一条部分词元被替换的序列。示例如下：

#align(center)[
  #table(
    columns: 10,
    align: (right, center, center, center, center, center, center, center, center, center,),
    [原始：], [$[upright("CLS")]$], [The], [boy], [spent], [hours], [working], [on], [toys], [.],
    [], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$],
    [掩码：], [$[upright("CLS")]$], [The], [boy], [spent], [#text(fill: red)[$[upright("MASK")]$]], [working], [on], [#text(fill: red)[$[upright("MASK")]$]], [.],
    [], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [#text(fill: red)[$arrow.b$]], [$arrow.b$], [$arrow.b$], [#text(fill: red)[$arrow.b$]], [$arrow.b$],
    [], table.cell(colspan: 9)[生成器（小型掩码语言模型）],
    [], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [#text(fill: red)[$arrow.b$]], [$arrow.b$], [$arrow.b$], [#text(fill: red)[$arrow.b$]], [$arrow.b$],
    [替换：], [$[upright("CLS")]$], [The], [boy], [spent], [#text(fill: red)[decades]], [working], [on], [#text(fill: red)[toys]], [.],
  )
]

然后，我们使用判别器将这些词元标记为 $upright("original")$ 或 $upright("replaced")$，如下所示：

#align(center)[
  #table(
    columns: 10,
    align: (right, center, center, center, center, center, center, center, center, center,),
    [替换：], [$[upright("CLS")]$], [The], [boy], [spent], [#text(fill: red)[decades]], [working], [on], [#text(fill: red)[toys]], [.],
    [], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [#text(fill: red)[$arrow.b$]], [$arrow.b$], [$arrow.b$], [#text(fill: red)[$arrow.b$]], [$arrow.b$],
    [], table.cell(colspan: 9)[判别器（我们想要的模型）],
    [], [$arrow.b$], [$arrow.b$], [$arrow.b$], [$arrow.b$], [#text(fill: red)[$arrow.b$]], [$arrow.b$], [$arrow.b$], [#text(fill: red)[$arrow.b$]], [$arrow.b$],
    [标签：], [$upright("original")$], [$upright("original")$], [$upright("original")$], [$upright("original")$], [#text(fill: red)[$upright("replaced")$]], [$upright("original")$], [$upright("original")$], [#text(fill: red)[$upright("original")$]], [$upright("original")$],
  )
]

训练时，生成器作为掩码语言模型以最大似然估计优化，判别器则使用基于分类的损失作为分类器优化。在 ELECTRA 中，基于最大似然的损失与基于分类的损失被结合起来，共同训练生成器和判别器。另一种做法是使用生成对抗网络（GAN），即生成器被训练去欺骗判别器，而判别器被训练去区分生成器的输出与真实分布。然而，GAN 式训练使训练任务复杂化，也更难扩展。无论如何，训练完成后生成器会被丢弃，判别器的编码部分作为预训练模型用于下游任务。

=== 编码器-解码器预训练

在 NLP 中，编码器-解码器架构常用于建模序列到序列问题，如机器翻译和问答。除了这些典型的 NLP 序列到序列问题外，编码器-解码器模型还可以扩展来处理许多其他问题。一个简单的想法是将文本同时视为问题的输入和输出，从而可以直接应用编码器-解码器模型。例如，给定一段输入文本，我们可以指示模型生成描述其情感（如 _positive_、_negative_ 或 _neutral_）的文本。

这种想法使我们能够开发单一的文本到文本系统来解决任何 NLP 问题。我们可以将不同问题表述为相同的文本到文本格式：首先通过自监督训练一个编码器-解码器模型以获得通用的语言知识，然后使用针对性的文本到文本数据将其微调到特定的下游任务。

==== 掩码编码器-解码器预训练

在 #cite(<raffel-etal:2020exploring>, form: "prose") 的 *T5* 模型中，许多不同任务被表述为统一的文本到文本任务。T5 中的每个样本遵循如下格式：

#uneq[$ "源文本" &arrow.r "目标文本" $]

这里 $arrow.r$ 将源文本与目标文本分开：源文本由任务描述或指令以及提供给系统的输入组成，目标文本则是对输入任务的响应。例如考虑一个中译英任务，训练样本可以表示为：

#uneq[$ [upright("CLS")] "从中文翻译为英文：你好！" &arrow.r chevron.l s chevron.r "Hello!" $]

其中 $[upright("CLS")]$ 和 $chevron.l s chevron.r$ 分别是源端和目标端的起始符号#footnote[不同序列可以使用同一个起始符号。这里我们使用不同符号来区分编码器端和解码器端的序列。]。

同样地，我们可以用相同方式表达其他任务。例如

#uneq[$ &upright("[CLS]") bold("Answer:") " when was Albert Einstein born?" \
  &arrow.r chevron.l s chevron.r "He was born on March 14, 1879." \
  & \
  &upright("[CLS]") bold("Simplify:") " the professor, who has published numerous papers in his field," \
  &"will be giving a lecture on the topic next week." \
  &arrow.r chevron.l s chevron.r "The experienced professor will give a lecture next week." \
  & \
  &upright("[CLS]") bold("Text:") " John bought a new car. Hypothesis: John has a car." \
  &arrow.r chevron.l s chevron.r "Entailment" \
  & \
  &upright("[CLS]") bold("Score the translation from English to Chinese.") " English: when in Rome, do as" \
  &" the Romans do. Chinese: 人 在 罗马 就 像 罗马 人 一样 做事 。" \
  &arrow.r chevron.l s chevron.r 0.81 $]

其中指令用粗体标出。有趣的是，在最后一个例子中，我们将一个连续评分问题表述为文本生成任务：目标是生成表示数字 $0.81$ 的文本字符串，而不是输出连续的数值。

上述方法提供了一种通用的语言理解与生成新框架。任务指令和问题输入都以文本形式提供给系统，系统随后按照指令完成任务。该方法将不同问题统一在一起，其好处是能训练一个可同时执行许多任务的单一模型。

一般而言，将预训练模型适配到特定下游任务需要微调。在此过程中，可以用不同方式向模型指示任务，例如使用任务简称作为实际输入序列的前缀，或提供详细的任务描述。由于任务指令以文本形式提供并作为输入的一部分被处理，通用的指令跟随能力可以在预训练阶段获得。这极大地促进了零样本学习。例如，预训练模型常常能够泛化去解决训练中从未见过任务特定指令的新问题。
