#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

已有若干强大的自监督学习方法可用于 Transformer 编码器或解码器。将这些方法用于预训练编码器-解码器模型相对直接。一种常见选择是将编码器-解码器模型训练为语言模型：编码器接收一个序列前缀，解码器生成剩余序列。但这不同于标准的因果语言建模——后者从第一个词元开始自回归地生成整个序列；这里编码器一次性处理前缀，然后解码器以因果语言建模的方式预测后续词元。更准确地说，这是一个*前缀语言建模*问题：语言模型在给定作为预测上下文的前缀的条件下，预测后续序列。

考虑下面的例子：

#uneq[$ underbrace(upright("[CLS]") " The puppies are frolicking", "前缀") &arrow.r underbrace(chevron.l s chevron.r " outside the house .", "后续序列") $]

我们可以直接用这样的例子训练编码器-解码器模型。编码器学习理解前缀，解码器则学习基于这种理解继续写作。对于大规模预训练，可以很容易地从无标注文本构造大量训练样例。

值得注意的是，要使预训练编码器-解码器模型在多语言和跨语言任务（如机器翻译）中有效，应当在多语言数据上训练。这通常要求词表包含多种语言的词元。这样，模型能够学习跨语言的共享表示，从而在多语言和跨语言场景中具备语言理解与生成能力。

预训练编码器-解码器模型的第二种方法是掩码语言建模。如第 @sec:encoder-only-pre-training 节所述，该方法随机将序列中的词元替换为掩码符号，然后训练模型根据损坏后的序列预测这些被掩码的词元。

举例来说，考虑对句子

#align(center)[
  The puppies are frolicking outside the house .
]

进行掩码与重构的任务。通过掩掉两个词元（例如 _frolicking_ 和 _the_），我们得到如下 BERT 风格的模型输入与输出：

#uneq[$ &upright("[CLS]") " The puppies are " upright("[MASK]") " outside " upright("[MASK]") " house ." \
  &arrow.r chevron.l s chevron.r #blank(1em) #blank(1em) #blank(1em) " frolicking " #blank(1em) " the " #blank(1em) #blank(1em) $]

这里 #blank(1em) 表示被掩码、不进行词元预测的位置。通过改变文本中被掩码词元的比例，该方法可以推广到 BERT 风格训练或语言建模风格训练~@song-etal:2019mass。例如，若掩掉所有词元，则模型被训练生成整个序列：

#uneq[$ &upright("[CLS]") " " upright("[MASK]") " " upright("[MASK]") " " upright("[MASK]") " " upright("[MASK]") " " upright("[MASK]") " " upright("[MASK]") " " upright("[MASK]") " " upright("[MASK]") \
  &arrow.r chevron.l s chevron.r "The puppies are frolicking outside the house ." $]

此时，我们将解码器训练为语言模型。

注意，在编码器-解码器架构中，可以用编码器读取掩码序列，并用解码器预测原始序列。以此为目标，我们实质上得到了一个去噪自编码器：编码器将损坏的输入变换为某种隐藏表示，解码器从该隐藏表示重构未损坏的输入。下面是去噪训练的一个输入输出示例：

#uneq[$ &upright("[CLS]") " The puppies are " upright("[MASK]") " outside " upright("[MASK]") " house ." \
  &arrow.r chevron.l s chevron.r "The puppies are frolicking outside the house ." $]

通过学习将损坏序列映射到其未损坏的对应序列，模型获得了在编码器端理解、在解码器端生成的能力。@fig:encoder-decoder-masked-lm 展示了如何以 BERT 风格和去噪自编码目标训练编码器-解码器模型。

#figure(
  image("../images/figure-enc-dec-masked-language-modeling.svg", width: 100%),
  caption: [使用 BERT 风格和去噪自编码方法训练编码器-解码器模型。两种方法的编码器输入都是损坏的词元序列，其中部分词元被掩码并替换为 $upright("[MASK]")$（简记为 $upright("[M]")$）。解码器预测这些被掩码的词元，但方式不同：在 BERT 风格训练中，解码器只需对被掩码词元计算损失，序列中其余词元可以简单视为 $upright("[MASK]")$ 词元；在去噪自编码中，解码器以自回归方式预测所有词元组成的序列，因此损失如标准语言建模那样由这些词元的损失累加得到。],
) <fig:encoder-decoder-masked-lm>

由于我们随机选择要掩码的词元，也可以掩码连续词元~@joshi-etal:2020spanbert。示例如下：

#uneq[$ &upright("[CLS]") " The puppies are " upright("[MASK]") " outside " upright("[MASK]") " " upright("[MASK]") " ." \
  &arrow.r chevron.l s chevron.r "The puppies are frolicking outside the house ." $]

考虑连续被掩码词元的另一种方式是将其表示为跨度。这里我们沿用 #cite(<raffel-etal:2020exploring>, form: "prose") 的工作，使用 $upright("[X]")$、$upright("[Y]")$ 和 $upright("[Z]")$ 表示覆盖一个或多个连续被掩码词元的哨兵词元。采用这种记号，上述训练样例可以重新表示为：

#uneq[$ &upright("[CLS]") " The puppies are " upright("[X]") " outside " upright("[Y]") " ." \
  &arrow.r chevron.l s chevron.r upright("[X]") " frolicking " upright("[Y]") " the house " upright("[Z]") $]

其思想是将损坏序列表示为包含占位槽的序列，训练任务是利用周围上下文用正确词元填充这些槽。该方法的一个优点是训练中使用的序列更短，从而提高训练效率。注意掩码语言建模为训练编码器-解码器模型提供了非常通用的框架，可以通过调整各种设置得到不同的训练版本，例如改变被掩码词元的比例和掩码跨度的最大长度。

==== 去噪训练

如果将编码器-解码器预训练视为去噪自编码问题，则损坏输入的方式有很多。例如，除了随机词元掩码之外，还可以修改词元或重新排列它们的顺序。

假设有一个编码器-解码器模型能够将输入序列 $bold(x)$ 映射到输出序列 $bold(y)$：

$ bold(y) &= upright("Decode")_(omega) (upright("Encode")_(theta) (bold(x))) \
  &= upright("Model")_(theta,omega) (bold(x)), $

其中 $theta$ 和 $omega$ 分别是编码器和解码器的参数。在去噪自编码中，我们向 $bold(x)$ 加入一些噪声，得到含噪的损坏输入 $bold(x)_(upright("noise"))$。将 $bold(x)_(upright("noise"))$ 输入编码器后，训练解码器重构原始输入。训练目标可以定义为：

$ (hat(theta),hat(omega)) &= op("argmin")_(theta,omega) op("Loss") (upright("Model")_(theta,omega) (bold(x)_(upright("noise"))),bold(x)), $

这里损失函数 $op("Loss") (upright("Model")_(theta,omega) (bold(x)_(upright("noise"))),bold(x))$ 衡量模型 $upright("Model")_(theta,omega) (bold(x)_(upright("noise")))$ 重构原始输入 $bold(x)$ 的效果。我们可以像往常一样选择交叉熵损失。

给定模型架构和训练框架后，剩下的问题是如何损坏输入。#cite(<lewis-etal:2020bart>, form: "prose") 在其 *BART* 模型中提出了几种损坏输入序列的方法。

- *词元掩码*。这与掩码语言建模中使用的掩码方法相同：随机选择词元并替换为 $upright("[MASK]")$。
- *词元删除*。该方法与词元掩码类似，但不是将选中的词元替换为特殊符号 $upright("[MASK]")$，而是将其从序列中删除。下面的例子比较了词元掩码与词元删除两种方法。

#align(center)[
  #table(
    columns: 2,
    align: (right, left,),
    [原始（$bold(x)$）：], [The puppies are #underline[frolicking] outside #underline[the] house .],
    [词元掩码（$bold(x)_(upright("noise"))$）：], [The puppies are $upright("[MASK]")$ outside $upright("[MASK]")$ house .],
    [词元删除（$bold(x)_(upright("noise"))$）：], [The puppies are #text(fill: gray)[#strike[frolicking]] outside #text(fill: gray)[#strike[the]] house .],
  )
]

其中原始序列中带下划线的词元被掩码或删除。
- *跨度掩码*。在序列上随机采样互不重叠的跨度，每个跨度用 $upright("[MASK]")$ 掩码。也允许长度为 0 的跨度，此时只需在序列的某个位置插入 $upright("[MASK]")$。例如，可以用跨度掩码将上述序列损坏为

#align(center)[
  #table(
    columns: 2,
    align: (right, left,),
    [原始（$bold(x)$）：], [The #underline[0] puppies are #underline[frolicking outside the] house .],
    [跨度掩码（$bold(x)_(upright("noise"))$）：], [The $upright("[MASK]")$ puppies are $upright("[MASK]")$ house .],
  )
]

这里跨度 _frolicking outside the_ 被替换为单个 $upright("[MASK]")$；$underline(0)$ 表示长度为 0 的跨度，因此在 _The_ 和 _puppies_ 之间插入了 $upright("[MASK]")$。跨度掩码引入了新的预测挑战：模型需要知道要从一个跨度生成多少个词元。该问题与机器翻译中的 fertility 建模非常相似~@brown-etal:1993mathematics。

如果考虑由多个句子组成的序列，还可以应用其他损坏方法。BART 模型中有两种这样的方法。

- *句子重排*。该方法随机置换句子，使模型学会对文档中的句子重新排序。例如，考虑两个连续句子：

#align(center)[
  Hard work leads to success . Success brings happiness .
]

我们可以重排这两个句子，得到损坏的输入序列：

#align(center)[
  Success brings happiness . Hard work leads to success .
]

- *文档旋转*。该任务的目标是识别序列的起始词元。首先从序列中随机选择一个词元，然后旋转序列使被选中的词元成为第一个词元。例如，假设我们从上述序列中选择词元 _leads_，旋转后的序列为

#align(center)[
  #canvas({
    draw.content((-0.1, 0), text(size: 8pt, fill: luma(50))[Hard work], anchor: "east")
    draw.line((-0.95, 0.03), (0.02, 0.03), stroke: 0.6pt)
    draw.content((0.1, 0), text(size: 8pt)[leads to success . Success brings happiness .], anchor: "west")
    draw.content((6.1, 0), text(size: 8pt)[Hard work], anchor: "west")
    draw.bezier((-0.5, -0.16), (6.55, -0.16), (-0.5, -0.72), (6.55, -0.72), mark: (end: "stealth", scale: 0.6), stroke: 0.6pt, dash: "dashed")
    draw.content((0.55, 0.42), text(size: 7pt)[选中的起始词], anchor: "south")
    draw.line((0.55, 0.34), (0.55, 0.18), mark: (end: "stealth", scale: 0.55), stroke: 0.5pt)
  })
]

其中 _leads_ 之前的子序列 _Hard work_ 被追加到序列末尾。

预训练时，可以应用多种损坏方法来学习鲁棒的模型，例如为每个训练样本随机选择其中一种方法。实践中，编码器-解码器预训练的结果在很大程度上取决于所使用的输入损坏方法，因此通常需要通过仔细实验来选择适当的训练目标。

=== 预训练任务的比较

到目前为止，我们已讨论了多种预训练任务。由于同一训练目标常常可以应用于不同架构（例如掩码语言建模可用于仅编码器和编码器-解码器预训练），仅根据模型架构对这些任务分类是不够的。我们改为根据训练目标进行总结。

- *语言建模*。通常指序列生成的自回归过程：每一步中，模型仅根据前面的上下文预测下一个词元。
- *掩码语言建模*。遵循一般的掩码-预测框架：随机掩码序列中的词元，并利用整个掩码后的序列预测这些词元。
- *排列语言建模*。与掩码语言建模相似，但通过置换分解顺序去掉了固定的从左到右限制。它保持输入序列不变，但重排分解（预测）顺序；每次预测基于随机选择的一些上下文词元。
- *判别式训练*。在判别式训练中，监督信号来自分类任务。预训练模型被集成到分类器中，并与分类器其余部分一起训练以提升分类性能。
- *去噪自编码*。该方法用于编码器-解码器模型预训练。输入是损坏的序列（带有掩码、删除或置换等噪声），模型被训练以重构原始序列。

@tab:comparison-of-pre-training-tasks 用示例说明了这些方法及其变体。虽然示例中的输入/输出格式通常与具体模型无关，但我们明确标出了每种预训练任务兼容的模型架构。每个示例的输入是词元序列，输出是词元序列或某些概率。对于语言建模等生成任务，上标用于表示目标端的生成顺序；若省略上标，则表示输出词元可以自回归或并行（非自回归）预测。在源端，我们假设序列经过标准的 Transformer 编码过程，即每个词元在自注意力中都能看到整个序列。唯一的例外是排列语言建模，它在编码器端通过设置注意力掩码实现自回归生成过程。为简化讨论，我们从每个示例的目标端去掉了词元 $chevron.l s chevron.r$。

#figure(
  {
    set text(size: 8.8pt)
    table(
      columns: (auto, auto, auto, auto, 1fr, 1.5fr),
      align: (right, center, center, center, left, left,),
    [方法], [Enc], [Dec], [E-D], [输入], [输出],
    [#text(fill: purple)[因果 LM]], [], [$bullet$], [$bullet$], [], [The$""^(1)$ kitten$""^(2)$ is$""^(3)$ chasing$""^(4)$ the$""^(5)$ ball$""^(6)$ .$""^(7)$],
    [#text(fill: purple)[前缀 LM]], [], [$bullet$], [$bullet$], [$upright("[C]")$ The kitten is], [chasing$""^(1)$ the$""^(2)$ ball$""^(3)$ .$""^(4)$],
    [#text(fill: teal)[掩码 LM]], [$bullet$], [], [$bullet$], [$upright("[C]")$ The kitten $upright("[M]")$ chasing the $upright("[M]")$ .], [#blank(0.7em) #blank(0.7em) is #blank(0.7em) #blank(0.7em) ball #blank(0.7em)],
    [#text(fill: teal)[MASS 式]], [$bullet$], [], [$bullet$], [$upright("[C]")$ The kitten $upright("[M]")$ $upright("[M]")$ $upright("[M]")$ ball .], [#blank(0.7em) #blank(0.7em) is chasing the #blank(0.7em) #blank(0.7em)],
    [#text(fill: teal)[BERT 式]], [$bullet$], [], [$bullet$], [$upright("[C]")$ The kitten $upright("[M]")$ #text(fill: gray)[playing] the $upright("[M]")$ .], [#blank(0.7em) kitten is chasing #blank(0.7em) ball #blank(0.7em)],
    [#text(fill: rgb("#8b4513"))[排列 LM]], [$bullet$], [], [], [$upright("[C]")$ The kitten is chasing the ball .], [The$""^(5)$ kitten$""^(7)$ is$""^(6)$ chasing$""^(1)$ the$""^(4)$ ball$""^(2)$ .$""^(3)$],
    [#text(fill: aqua)[下一句]], table.cell(rowspan: 2)[$bullet$], [], [], [$upright("[C]")$ The kitten is chasing the ball .], [$op("Pr") ("IsNext" | "representation-of-[C]")$],
    [#text(fill: aqua)[预测]], [], [], [Birds eat worms .], [],
    [#text(fill: aqua)[句子]], table.cell(rowspan: 2)[$bullet$], [], [], [$upright("Sent")_(a)$: The kitten is chasing the ball .], [$upright("Score") (upright("Sent")_(a), upright("Sent")_(b))$],
    [#text(fill: aqua)[比较]], [], [], [$upright("Sent")_(b)$: A cat is running after a toy .], [],
    [#text(fill: aqua)[词元分类]], [$bullet$], [], [], [$upright("[C]")$ The kitten is chasing the ball .], [$op("Pr") (dot.op|"The")$ $op("Pr") (dot.op|"kitten")$ ... $op("Pr") (dot.op|".")$],
    [#text(fill: orange)[词元重排]], [], [], [$bullet$], [$upright("[C]")$ . kitten the chasing The is ball], [The$""^(1)$ kitten$""^(2)$ is$""^(3)$ chasing$""^(4)$ the$""^(5)$ ball$""^(6)$ .$""^(7)$],
    [#text(fill: orange)[词元删除]], [], [], [$bullet$], [$upright("[C]")$ The kitten is #text(fill: gray)[#strike[chasing]] the ball .], [The$""^(1)$ kitten$""^(2)$ is$""^(3)$ chasing$""^(4)$ the$""^(5)$ ball$""^(6)$ .$""^(7)$],
    [#text(fill: orange)[跨度掩码]], [], [], [$bullet$], [$upright("[C]")$ The kitten $upright("[M]")$ is $upright("[M]")$ .], [The$""^(1)$ kitten$""^(2)$ is$""^(3)$ chasing$""^(4)$ the$""^(5)$ ball$""^(6)$ .$""^(7)$],
    [#text(fill: orange)[哨兵掩码]], [], [], [$bullet$], [$upright("[C]")$ The kitten $upright("[X]")$ the $upright("[Y]")$], [$upright("[X]")^(1)$ is$""^(2)$ chasing$""^(3)$ $upright("[Y]")^(4)$ ball$""^(5)$ .$""^(6)$],
    [#text(fill: orange)[句子]], [], [], [$bullet$], [$upright("[C]")$ The ball rolls away swiftly . The], [The$""^(1)$ kitten$""^(2)$ is$""^(3)$ chasing$""^(4)$ the$""^(5)$ ball$""^(6)$ .$""^(7)$],
    [#text(fill: orange)[重排]], [], [], [], [kitten is chasing the ball .], [The$""^(8)$ ball$""^(9)$ rolls$""^(10)$ away$""^(11)$ swiftly$""^(12)$ .$""^(13)$],
    [#text(fill: orange)[文档]], [], [], [$bullet$], [$upright("[C]")$ chasing the ball . The ball rolls], [The$""^(1)$ kitten$""^(2)$ is$""^(3)$ chasing$""^(4)$ the$""^(5)$ ball$""^(6)$ .$""^(7)$],
    [#text(fill: orange)[旋转]], [], [], [], [away swiftly . The kitten is], [The$""^(8)$ ball$""^(9)$ rolls$""^(10)$ away$""^(11)$ swiftly$""^(12)$ .$""^(13)$],
    )
  },
  caption: [预训练任务比较，包括#text(fill: purple)[语言建模]、#text(fill: teal)[掩码语言建模]、#text(fill: rgb("#8b4513"))[排列语言建模]、#text(fill: aqua)[判别式训练]和#text(fill: orange)[去噪自编码]。$upright("[C]") = upright("[CLS]")$，$upright("[M]") = upright("[MASK]")$，$upright("[X]"), upright("[Y]")$ 为哨兵词元。Enc、Dec 和 E-D 分别表示方法可应用于仅编码器、仅解码器和编码器-解码器模型。对于生成任务，上标表示词元的生成顺序。],
  kind: table,
) <tab:comparison-of-pre-training-tasks>

虽然这些预训练任务各不相同，但可以在同一框架和实验设置下对它们进行比较~@dong-etal:2019unified @raffel-etal:2020exploring @lewis-etal:2020bart。注意这里不可能列出所有预训练任务，因为其数量众多。关于预训练任务的更多讨论，感兴趣的读者可参考相关综述~@qiu-etal:2020pre @han-etal:2021pre。

== 示例：BERT

本节介绍 BERT，它是 NLP 中使用最广泛的预训练序列编码模型之一。

=== 标准模型

由 #cite(<devlin-etal:2019bert>, form: "prose") 提出的标准 BERT 模型是一个双向 Transformer 编码器，通过两个自监督任务训练：掩码语言建模和下一句预测。总训练损失是这两个任务损失之和：

$ op("Loss")_(upright("BERT")) &= op("Loss")_(upright("mlm")) + op("Loss")_(upright("nsp")). $

按照深度学习的标准做法，我们通过最小化该损失来优化模型参数。训练时从文本语料中采样小批量数据，计算每个批次的 $op("Loss")_(upright("BERT"))$，并使用梯度下降或其变体迭代更新模型参数。该过程重复进行，直到满足停止准则，例如训练损失收敛或达到预设的最大步数。

==== 损失函数

一般而言，BERT 模型用于表示单个句子或一对句子，因此能处理各种下游语言理解问题。本节假设输入表示为包含两个句子 $upright("Sent")_(A)$ 和 $upright("Sent")_(B)$ 的序列：

#uneq[$ upright("[CLS]") " " upright("Sent")_(A) " " upright("[SEP]") " " upright("Sent")_(B) " " upright("[SEP]") $]

这里我们沿用 @devlin-etal:2019bert 的记号，使用 $upright("[SEP]")$ 表示分隔符。

给定该序列，可以分别得到 $op("Loss")_(upright("mlm"))$ 和 $op("Loss")_(upright("nsp"))$。对于掩码语言建模，随机选择一部分词元（通常为 15%）进行预测，然后以三种方式修改序列：

- *词元掩码*。所选词元的 80% 被掩码并替换为符号 $upright("[MASK]")$。例如：

#uneq[$ "原文：" &"[CLS] It is " underline("raining") " . [SEP] " underline("I") " need " underline("an") " " underline("umbrella") " . [SEP]" \
  "掩码：" &"[CLS] It is [MASK] . [SEP] I need [MASK] umbrella . [SEP]" $]

其中被选中的词元带下划线。预测被掩码词元促使模型从周围上下文学习表示。
- *随机替换*。所选词元的 10% 被替换为随机词元。例如：

#uneq[$ "原文：" &"[CLS] It is " underline("raining") " . [SEP] " underline("I") " need " underline("an") " " underline("umbrella") " . [SEP]" \
  "随机词元：" &"[CLS] It is raining . [SEP] I need a " #text(fill: red)[hat] " . [SEP]" $]

这有助于模型学会从损坏输入中恢复词元。
- *保持不变*。所选词元的 10% 保持不变。例如：

#uneq[$ "原文：" &"[CLS] It is " underline("raining") " . [SEP] " underline("I") " need " underline("an") " " underline("umbrella") " . [SEP]" \
  "保持不变：" &"[CLS] It is raining . [SEP] " #text(fill: red)[I] " need an umbrella . [SEP]" $]

尽管预测未改变的词元很简单，但这一策略至关重要：它鼓励模型保持对实际观察到的词的有意义表示，从而有助于缓解预训练（使用 $upright("[MASK]")$）与微调（不使用）之间的差异。

令 $cal(A) (bold(x))$ 表示词元序列 $bold(x)$ 中被选中位置的集合，$overline(bold(x))$ 表示 $bold(x)$ 修改后的序列。掩码语言建模的损失函数可定义为：

$ op("Loss")_(upright("mlm")) &= - sum_(i in cal(A) (bold(x))) log op("Pr")_(i) (x_(i)|overline(bold(x))), $

其中 $op("Pr")_(i) (x_(i)|overline(bold(x)))$ 是给定 $overline(bold(x))$ 时在位置 $i$ 预测 $x_(i)$ 的概率。@fig:example-bert-mlm-loss 给出了计算 $op("Loss")_(upright("mlm"))$ 的一个运行示例。

#figure(
  image("../images/figure-running-example-of-bert.svg", width: 100%),
  caption: [BERT 风格掩码语言建模的运行示例。首先随机选取 15% 的词元，然后以三种方式之一处理这些选中的词元：替换为 $upright("[MASK]")$ 词元（80% 的情况）、替换为随机词元（10% 的情况）或保持不变（10% 的情况）。模型被训练根据修改后的序列预测这些被选中的词元。$bold(e)_(i)$ 表示位置 $i$ 处词元的嵌入，灰色方框表示 Softmax 层。],
) <fig:example-bert-mlm-loss>

对于下一句预测，我们沿用第 @sec:pre-training-as-classification 节描述的方法。每个训练样本被赋予集合 $brace.l upright("IsNext"), upright("NotNext")brace.r$ 中的一个标签。例如：

#uneq[$ "序列：" &"[CLS] It is raining . [SEP] I need an umbrella . [SEP]" \
  "标签：" &"IsNext" \
  & \
  "序列：" &"[CLS] The cat sleeps on the windowsill . [SEP] Apples grow on trees . [SEP]" \
  "标签：" &"NotNext" $]

编码器对第一个词元 $upright("[CLS]")$ 的输出向量被视为序列表示，记作 $bold(h)_(upright("cls"))$（或 $bold(h)_(0)$）。在 $bold(h)_(upright("cls"))$ 之上构建分类器，从而计算给定 $bold(h)_(upright("cls"))$ 时标签 $c$ 的概率，即 $op("Pr") (c|bold(h)_(upright("cls")))$。分类问题可选择多种损失函数。例如，在最大似然训练中，可以定义 $op("Loss")_(upright("nsp"))$ 为

$ op("Loss")_(upright("nsp")) &= -log op("Pr") (c_(upright("gold"))|bold(h)_(upright("cls"))), $

其中 $c_(upright("gold"))$ 是该样本的正确标签。

==== 模型设置

如@fig:bert-architecture 所示，BERT 模型基于标准 Transformer 编码器架构。输入是嵌入序列，每个嵌入是词元嵌入、位置嵌入和段嵌入之和。

$ bold(e) &= bold(x) + bold(e)_(upright("pos")) + bold(e)_(upright("seg")). $

词元嵌入（$bold(x)$）和位置嵌入（$bold(e)_(upright("pos"))$）都与原始 Transformer 中使用的相同。段嵌入（$bold(e)_(upright("seg"))$）是新增的，用于指示词元属于 $upright("Sent")_(A)$ 还是 $upright("Sent")_(B)$。下面的例子说明了这一点：

#align(center)[
  #table(
    columns: 13,
    align: (right, center, center, center, center, center, center, center, center, center, center, center, center,),
    [词元], [$[upright("CLS")]$], [It], [is], [raining], [.], [$[upright("SEP")]$], [I], [need], [an], [umbrella], [.], [$[upright("SEP")]$],
    [$bold(x)$], [$bold(x)_(0)$], [$bold(x)_(1)$], [$bold(x)_(2)$], [$bold(x)_(3)$], [$bold(x)_(4)$], [$bold(x)_(5)$], [$bold(x)_(6)$], [$bold(x)_(7)$], [$bold(x)_(8)$], [$bold(x)_(9)$], [$bold(x)_(10)$], [$bold(x)_(11)$],
    [$bold(e)_(upright("pos"))$], [$upright("PE") (0)$], [$upright("PE") (1)$], [$upright("PE") (2)$], [$upright("PE") (3)$], [$upright("PE") (4)$], [$upright("PE") (5)$], [$upright("PE") (6)$], [$upright("PE") (7)$], [$upright("PE") (8)$], [$upright("PE") (9)$], [$upright("PE") (10)$], [$upright("PE") (11)$],
    [$bold(e)_(upright("seg"))$], [$bold(e)_(A)$], [$bold(e)_(A)$], [$bold(e)_(A)$], [$bold(e)_(A)$], [$bold(e)_(A)$], [$bold(e)_(A)$], [$bold(e)_(B)$], [$bold(e)_(B)$], [$bold(e)_(B)$], [$bold(e)_(B)$], [$bold(e)_(B)$], [$bold(e)_(B)$],
  )
]

#figure(
  image("../images/figure-bert-architecture.svg", width: 100%),
  caption: [BERT 的模型架构（Transformer 编码器）。输入词元首先表示为嵌入，每个嵌入是对应词元嵌入、位置嵌入和段嵌入之和；随后嵌入序列由堆叠的 Transformer 层处理。堆叠中的每一层包含一个自注意力子层和一个 FFN 子层。BERT 模型的输出是最终 Transformer 层产生的向量序列。],
) <fig:bert-architecture>

BERT 模型的主体是一个多层 Transformer 网络。一个 Transformer 层由自注意力子层和 FFN 子层组成，两个子层都遵循后归一化（post-norm）架构：$upright("output") = upright("LNorm") (F(upright("input")) + upright("input"))$，其中 $F(dot.op)$ 是子层的核心函数（自注意力模型或 FFN），$upright("LNorm") (dot.op)$ 是层归一化单元。通常堆叠若干 Transformer 层构成深层网络。对于序列中的每个位置，最终输出表示是最上层产生的实值向量。

开发 BERT 模型时可以考虑几个方面。

- *词表大小*（$|V|$）。在 Transformer 中，每个词元对应词表 $V$ 中的一个条目。大词表能覆盖更多词的表层变体，但可能增加存储需求。
- *嵌入大小*（$d_(e)$）。每个词元表示为一个 $d_(e)$ 维实值向量。如上所述，该向量是词元嵌入、位置嵌入和段嵌入之和，它们也都是 $d_(e)$ 维实值向量。
- *隐藏层大小*（$d$）。子层的输入和输出都是 $d$ 维的；此外，子层的大多数隐藏状态也是 $d$ 维向量。一般可将 $d$ 粗略视为网络宽度。
- *头数*（$n_(upright("head"))$）。自注意力子层需要指定多头自注意力中使用的头数。更多的头使模型能够同时关注来自更多表示子空间的信息。在实际系统中，通常设置 $n_(upright("head")) >= 4$。
- *FFN 隐藏层大小*（$d_("ffn")$）。Transformer 中 FFN 隐藏层的大小通常大于 $d$，例如典型设置为 $d_("ffn") = 4 d$。对于更大的 Transformer（如近期的大模型），$d_("ffn")$ 可能被设为非常大的值。
- *模型深度*（$L$）。使用深层网络是提升 Transformer 表达能力的有效方式。对于 BERT 模型，$L$ 通常设为 12 或 24，但更深层的网络也是可行的，可用于进一步增强。

这些超参数的不同设置会产生不同的模型规模。两种广泛使用的配置是 BERT$""_(upright("base"))$ 和 BERT$""_(upright("large"))$：

- BERT$""_(upright("base"))$：$d=768$，$L=12$，$n_(upright("head"))=12$，参数总量 $=110$M。
- BERT$""_(upright("large"))$：$d=1,024$，$L=24$，$n_(upright("head"))=16$，参数总量 $=340$M。

BERT 模型的训练遵循 Transformer 的标准流程。训练 BERT$""_(upright("large"))$ 等更大模型需要更多的训练投入和时间，这是预训练中的常见问题，尤其是当模型在极大量数据上训练时。实践中，训练效率往往是一个主要关注点。一种常见做法是先在相对较短的序列上训练 BERT 模型大量步数，然后在完整长度序列上继续训练剩余步数。

=== 更多训练与更大模型

BERT 是 NLP 中的一个里程碑，激发了大量后续工作。其中一个方向是扩大预训练规模，通常涉及两种途径：增加训练数据量和增加模型参数量。

*RoBERTa* 是对标准 BERT 模型的扩展，也是这类工作的一个例子~@liu-etal:2019roberta。它引入了两项主要改进：第一，仅使用更多训练数据和更多算力就能提升 BERT 模型，而无需改变模型架构；第二，如果扩大训练规模，去掉 NSP 损失并不会降低下游任务性能。这些发现提示了预训练的一个总体方向：可以通过在简单预训练任务上扩大规模来持续改进预训练。

改进 BERT 模型的第二种途径是增加模型参数量。例如，#cite(<he-etal:2021deberta>, form: "prose") 的工作通过同时增大模型深度和隐藏层大小，构建了一个 15 亿参数的类 BERT 模型。然而，扩大 BERT 及其他预训练模型的规模会给训练带来新的挑战，例如训练超大模型往往变得不稳定且难以收敛。这使问题更加复杂，需要仔细考虑模型架构、并行计算和参数初始化等多个方面。另一个例子中，#cite(<shoeybi-etal:2019megatron>, form: "prose") 成功训练了一个 39 亿参数的类 BERT 模型，使用了数百块 GPU 来应对增加的计算需求。

=== 更高效的模型

与其前身相比，BERT 在提出时是一个相对较大的模型，模型规模的增加导致更大的内存需求和更慢的推断。开发更小、更快的 BERT 模型是构建高效 Transformer 这一更广泛挑战的一部分，文献中已对此进行了大量讨论 @Tay-etal:2020efficient @xiao-and-zhu:2023introduction。不过，更深入地探讨这一主题超出了本节范围，这里我们关注 BERT 的几种高效变体。

在开发高效 BERT 模型方面，有几条研究路线特别值得关注。第一，知识蒸馏方面的工作，例如利用训练良好的教师模型的输出训练学生模型，表明可以通过从大模型迁移知识获得更紧凑的模型。由于 BERT 模型是包含多种不同层类型的多层网络，知识蒸馏可以应用于不同表示层次。例如，除了从输出层蒸馏知识之外，还可以引入衡量教师模型与学生模型隐藏层输出差异的训练损失~@sun2020-etal:mobilebert @jiao-etal:2020tinybert。事实上，知识蒸馏一直是学习小型预训练模型最广泛使用的技术之一。

第二，传统的模型压缩方法可以直接应用于 BERT。一种常见方法是对 Transformer 编码器应用通用剪枝方法~@gale-etal:2019state，通常包括移除整层~@fan-etal:2019reducing 或移除网络中一定比例的参数~@sanh-etal:2020movement @chen-etal:2020lottery。剪枝同样适用于多头注意力模型。例如，#cite(<michel-etal:2019sixteen>, form: "prose") 表明，移除部分注意力头不会显著降低 BERT 模型的性能，却能加速这些模型的推断。压缩 BERT 模型的另一种方法是量化~@shen-etal:2020qbert：将模型参数表示为低精度数值，可以大幅压缩模型。虽然该方法并非专为 BERT 模型设计，但对基于 Transformer 的大型架构十分有效。

第三，考虑到 BERT 模型是相对深层且大型的网络，另一条研究路线使用动态网络来适配这些模型以实现高效推断。该范式的一个想法是动态选择用于处理词元的层，例如在深度自适应模型中在某个最优深度退出，从而跳过层堆叠中剩余的层~@xin-etal:2020deebert @zhou-etal:2020bert。类似地，可以开发长度自适应模型，动态调整输入序列的长度：例如跳过输入序列中的部分词元，使模型减少在不重要词元上的计算负担，从而提升整体效率。

第四，还可以通过跨层共享参数来减小 BERT 模型的规模。一种简单方式是在层堆叠中共享整个 Transformer 层的参数~@dehghani-etal:2018universal @lan-etal:2020albert。除了减少参数量外，这还使多层 Transformer 网络可以复用同一层，从而在测试时节省内存占用。

=== 多语言模型

最初的 BERT 模型主要针对英语。该模型提出后不久便被扩展到许多语言。一种简单方式是为每种语言开发单独的模型；另一种在近期大语言模型研究中更流行的方式是直接在所有语言的数据上训练多语言模型。相应地，通过在 104 种语言的文本上训练，开发出了*多语言 BERT*（*mBERT*）模型#footnote[#link("https://github.com/google-research/bert/")]。与单语言 BERT 模型的主要区别在于，mBERT 使用更大的词表以覆盖多种语言的词元。因此，不同语言词元的表示被映射到同一空间中，从而实现跨语言的知识共享。

多语言预训练模型最重要的应用之一是跨语言迁移学习。在零样本跨语言设置中，模型使用源语言数据在某任务上微调，然后应用于目标语言的同一任务，而无需任何目标语言训练数据。例如，在跨语言文本分类中，可以在带标注的英文文档上微调多语言预训练模型，然后直接使用微调后的模型对中文文档进行分类。

对 mBERT 等多语言预训练模型的改进之一是在预训练中引入双语数据。双语训练不仅仅在多种语言的单语数据上训练，还显式建模两种语言词元之间的关系。所得模型将具备跨语言迁移能力，从而容易适配不同语言。#cite(<lample-conneau:2019cross>, form: "prose") 提出了一种预训练*跨语言语言模型*（*XLM*）的方法。在其工作中，跨语言语言模型可以用因果语言建模或掩码语言建模训练。对于掩码语言建模预训练，模型被视为编码器，训练目标与 BERT 相同：最大化输入中被掩码、替换为随机词元或保持不变的随机选中词元的概率。如果在预训练中考虑双语数据，每次采样一对对齐句子，然后将两个句子打包在一起形成用于训练的单一序列。例如，考虑一个英汉句子对

#align(center)[
  鲸鱼 是 哺乳 动物 。\
  $arrow.l.r$ Whales are mammals .
]

我们可以将它们打包成如下序列：

#align(center)[
  $upright("[CLS]")$ 鲸鱼 是 哺乳 动物 。 $upright("[SEP]")$ Whales are mammals . $upright("[SEP]")$
]

然后选择一定比例的词元并将其替换为 $upright("[MASK]")$：

#align(center)[
  $upright("[CLS]")$ $upright("[MASK]")$ 是 $upright("[MASK]")$ 动物 。 $upright("[SEP]")$ Whales $upright("[MASK]")$ $upright("[MASK]")$ . $upright("[SEP]")$
]

预训练的目标是在给定上述序列的条件下最大化被掩码词元概率的乘积。通过这种方式训练，模型既能学习表示英文和中文序列，又能捕捉两种语言词元之间的对应关系。例如，预测中文词元“鲸鱼”可能需要来自英文词元 _Whales_ 的信息。对齐两种语言的表示实质上将模型变成了一个“翻译”模型，因此该训练目标也称为*翻译语言建模*。@fig:translation-language-modeling 展示了该方法的示意图。

#figure(
  image("../images/figure-xlm-example.svg", width: 100%),
  caption: [翻译语言建模（TLM）示意图。为便于理解，这里给出一个所有选中词元都被掩码的简化例子：模型被训练预测这些被掩码的词元。由于输入序列包含来自两种语言的平行词元，预测一种语言中被掩码的词元时模型可以关注另一种语言的上下文，从而显式地强制跨语言对齐。在 #cite(<lample-conneau:2019cross>, form: "prose") 的原始 XLM 形式中，输入嵌入（即 $bold(e)_(i)$）是词元嵌入、位置嵌入和特定语言嵌入之和，这要求每个词元都被赋予语言标签以便模型区分语言。然而，在现代多语言预训练架构（如 XLM-R）中，显式指定语言已经不再必要，因为共享词表就足够了；此外，依赖语言嵌入会使代码切换难以处理。因此这里假设所有词元表示都与语言无关。],
) <fig:translation-language-modeling>

多语言预训练模型的一个优势是其天然具备处理语码混合（code-switching）的能力。在 NLP 和语言学中，语码混合指文本中在语言之间切换。例如，下面是一段同时包含中文和英文的混合语言文本：

#align(center)[
  周末 我们 打算 去 做 hiking ， 你 想 一起 来 吗 ？\
  （We plan to go hiking this weekend, would you like to join us?）
]

对于多语言预训练模型，我们不需要识别一个词元是中文还是英文；每个词元都只是共享词表中的一个条目。可以将其想象为创造了一门囊括我们想要处理的所有语言的“新”语言。

多语言预训练的结果受多种因素影响。在模型架构固定时，需要指定许多配置，如共享词表的大小、每种语言样本的数量（或比例）以及模型规模。#cite(<conneau-etal:2020unsupervised>, form: "prose") 指出了类 XLM 模型大规模多语言预训练中的几个有趣问题：第一，随着支持语言数量增加，需要更大的模型来处理这些语言；第二，更大的共享词表有助于建模语言多样性的增加；第三，低资源语言能从跨语言迁移中显著受益，尤其是当预训练语料中包含语言上相似的高资源语言时。然而，当固定容量的模型在过多语言上训练时，会出现称为*多语言诅咒*（或容量干扰）的现象：加入更多语言最终会迫使参数竞争，降低高资源语言的性能。因此在实际系统中，支持语言的数量与模型容量之间存在权衡。

== 应用 BERT 模型 <sec:pre-training-application>

BERT 模型预训练完成后，便可用于解决 NLP 问题。但 BERT 模型并不能直接用于下游任务，通常需要额外的微调来适配。第一步，我们需要一个预测器来使模型输出与目标任务对齐。令 $upright("BERT")_(hat(theta)) (dot.op)$ 表示参数为 $hat(theta)$ 的预训练 BERT 模型，$upright("Predict")_(omega) (dot.op)$ 表示参数为 $omega$ 的预测网络。将预测网络与 BERT 模型的输出集成，就得到处理下游任务的模型：

$ bold(y) &= upright("Predict")_(omega) (upright("BERT")_(hat(theta)) (bold(x))), $

其中 $bold(x)$ 是输入，$bold(y)$ 是适合该问题的输出。例如，在分类问题中，模型输出标签上的概率分布。

然后，我们收集一组带标注样本 $cal(D)$，并通过下式微调模型：

$ (tilde(omega),tilde(theta)) &= op("argmin")_(omega,hat(theta)^(+)) sum_((bold(x),bold(y)_(upright("gold"))) in cal(D)) op("Loss") (bold(y)_(omega,hat(theta)^(+)),bold(y)_(upright("gold"))), $

其中 $(bold(x),bold(y)_(upright("gold")))$ 表示输入及其对应输出的元组。该方程的记号看起来略复杂，但训练/调优过程是标准的：通过最小化训练数据上的损失来优化模型，得到优化后的参数 $tilde(omega)$ 和 $tilde(theta)$。优化从预训练参数 $hat(theta)$ 开始；这里用 $hat(theta)^(+)$ 表示参数以 $hat(theta)$ 初始化，用 $bold(y)_(omega,hat(theta)^(+))$ 表示使用参数 $omega$ 和 $hat(theta)^(+)$ 计算的模型输出。

利用微调后的参数 $tilde(omega)$ 和 $tilde(theta)$，我们可以将模型 $upright("Predict")_(tilde(omega)) (upright("BERT")_(tilde(theta)) (dot.op))$ 应用于同一任务的新数据。下游任务的形式决定了模型的输入输出格式以及预测网络的架构。下面列出 BERT 模型非常适合的一些任务。

- *分类*（单文本）。BERT 模型最广泛的应用之一是文本分类。在该任务中，BERT 模型接收词元序列并将其编码为向量序列，通常使用第一个输出向量 $bold(h)_(upright("cls"))$（或 $bold(h)_(0)$）作为整个文本的表示。预测网络以 $bold(h)_(upright("cls"))$ 为输入产生标签分布。令输入序列为 $upright("[CLS]") x_(1) x_(2) dots.c x_(m)$。@fig:bert-app-classification-single-text 展示了基于 BERT 的文本分类。

#figure(
  image("../images/figure-bert-app-classification-single-text.svg", width: 100%),
  caption: [基于 BERT 的单文本分类。灰色方框表示预测网络。],
) <fig:bert-app-classification-single-text>

许多 NLP 问题都可以归为文本分类任务，并且已有若干用于评估预训练模型的文本分类基准。例如，可以按语法正确性（grammaticality）或情感色彩（sentiment）对文本分类~@socher-etal:2013recursive @warstadt-etal:2019neural。注意预测网络可以是任何分类模型，例如深度神经网络或更传统的分类模型，整个模型随后可按标准分类模型的方式训练或微调。例如，预测网络可以只是一个 Softmax 层，模型参数可通过最大化正确标签的概率来优化。
- *分类*（文本对）。分类也可以在文本对上进行。假设有两个文本 $x_(1) dots.c x_(m)$ 和 $y_(1) dots.c y_(n)$，我们可以将它们拼接成一条长度为 $upright("len")$ 的单一序列，然后根据 $bold(h)_(upright("cls"))$ 向量为该组合文本序列预测标签，如@fig:bert-app-classification-two-texts 所示。

#figure(
  image("../images/figure-bert-app-classification-two-texts.svg", width: 100%),
  caption: [基于 BERT 的文本对分类。这里 $upright("len") = n + m + 2$。],
) <fig:bert-app-classification-two-texts>

文本对分类涵盖若干问题，包括语义等价判断（判断两个文本是否语义等价）~@dolan-brockett:2005automatically、文本蕴含判断（判断假设能否从前提逻辑推出或蕴含）~@bentivogli-giampiccolo:2011rte @williams-etal:2018broad、具身常识推断（判断给定上下文下事件是否可能发生）~@zellers-etal:2018swag，以及问答推断（判断答案是否对应给定问题）。
- *回归*。我们可以让预测网络输出实值分数，而不是生成标签分布。例如，在预测网络中加入 Sigmoid 层后，系统可用于计算两个给定句子之间的相似度。其架构与基于 BERT 的分类系统相同，仅改变输出层，如@fig:bert-app-regression-two-texts 所示。

#figure(
  image("../images/figure-bert-app-regression-two-texts.svg", width: 100%),
  caption: [基于 BERT 的文本对回归。],
) <fig:bert-app-regression-two-texts>

训练或微调时，像往常一样最小化模型输出的回归损失即可。
- *序列标注*。序列标注是一种适用于广泛 NLP 问题的机器学习方法：为输入序列中的每个词元分配一个标签，然后可由标签序列导出各种语言学标注。NLP 中序列标注的一个例子是词性（POS）标注，即为句子中的每个词标注对应的词性标签；另一个例子是命名实体识别（NER），为每个词标注 NER 标签并用这些标签识别命名实体。@fig:bert-app-sequence-labeling 展示了用于 NER 的模型架构。

#figure(
  image("../images/figure-bert-app-sequence-labeling.svg", width: 100%),
  caption: [基于 BERT 的命名实体识别序列标注。这里 $brace.l upright("B"), upright("I"), upright("O")brace.r$ 是 NER 的标签集。],
) <fig:bert-app-sequence-labeling>

在该模型中，我们使用 BIO 标记方案表示命名实体。例如，$upright("B")"-"upright("ORG")$ 表示一个组织名称的开头，$upright("I")"-"upright("ORG")$ 表示该词位于组织名称内部，$upright("O")$ 表示该词不属于任何命名实体。该 NER 模型可在每个位置输出标签集上的分布，记为 $bold(p)_(i)$；模型的训练或微调可基于这些分布 $brace.l bold(p)_(1),dots.c,bold(p)_(m)brace.r$ 进行。例如，设 $p_(i)(upright("tag")_(i))$ 是位置 $i$ 上正确标签的概率，训练损失可定义为负对数似然：

$ op("Loss") &= -frac(1, m) sum_(i=1)^(m) log p_(i)(upright("tag")_(i)). $

在给定训练好的 NER 模型后寻找最优标签序列是 NLP 中研究充分的问题，通常通过动态规划实现；在格上寻路的语境下，其复杂度为线性~@huang-etal:2009dynamic。
- *跨度预测*。有些 NLP 任务需要预测文本中的跨度，一个常见例子是阅读理解。在该任务中，给定查询 $x_(1) dots.c x_(m)$ 和上下文文本 $y_(1) dots.c y_(n)$，目标是找出 $y_(1) dots.c y_(n)$ 中回答查询的最佳连续跨度。该问题可表述为类序列标注任务：为每个 $y_(j)$ 预测标签以指示跨度的开始或结束。沿用 #cite(<seo-etal:2017bidirectional>, form: "prose") 的方法，我们在 $y_(j)$ 的 BERT 输出之上添加两个网络：一个生成 $y_(j)$ 作为跨度开始的概率（记为 $p_(j)^(upright("beg"))$），另一个生成 $y_(j)$ 作为跨度结束的概率（记为 $p_(j)^(upright("end"))$）。所得模型架构如@fig:bert-app-span-prediction 所示。

#figure(
  image("../images/figure-bert-app-span-prediction.svg", width: 100%),
  caption: [基于 BERT 的阅读理解跨度预测。],
) <fig:bert-app-span-prediction>

我们将查询和上下文文本打包得到输入序列，预测网络仅作用于上下文文本的输出，在每个位置生成概率 $p_(j)^(upright("beg"))$ 和 $p_(j)^(upright("end"))$。损失可通过在整个上下文文本上累加两个模型的负对数似然计算：

$ op("Loss") &= - frac(1, n) sum_(j=1)^(n) ( log p_(j)^(upright("beg")) + log p_(j)^(upright("end")) ). $

测试时，我们通过下式搜索最佳跨度：

$ (hat(j)_(1),hat(j)_(2)) &= op("argmax")_(1 <= j_(1) <= j_(2) <= n) ( log p_(j_(1))^(upright("beg")) + log p_(j_(2))^(upright("end")) ). $

- *用于编码器-解码器模型的编码*。虽然本节主要关注语言理解问题，但值得注意的是，BERT 模型可以应用于更广泛的 NLP 任务。事实上，在任何需要编码一段文本的场景中都可以使用 BERT 模型。尚未提及的一个应用是文本生成，包括机器翻译、摘要、问答和对话生成等一系列任务。这些任务可表述为序列到序列问题：用编码器表示源文本，用解码器生成对应的目标文本。应用 BERT 模型的一种直接方式是将其视为编码器：在微调前用预训练 BERT 模型的参数初始化编码器参数，然后像往常一样在文本对上微调编码器-解码器模型。@fig:bert-app-encoder-decoder 展示了将 BERT 模型应用于源端的神经机器翻译系统架构。

#figure(
  image("../images/figure-bert-app-encoder-decoder.svg", width: 100%),
  caption: [将 BERT 用作编码器-解码器模型中的编码器。这里 $x_(1) dots.c x_(m)$ 表示源序列，$y_(1) dots.c y_(n)$ 表示目标序列，$bold(e)_(1)^(x) dots.c bold(e)_(m)^(x)$ 表示 $x_(1) dots.c x_(m)$ 的嵌入序列，$bold(e)_(1)^(y) dots.c bold(e)_(n)^(y)$ 表示 $y_(1) dots.c y_(n)$ 的嵌入序列。适配器是可选的，用于将 BERT 模型的输出映射为更适合解码器的形式。],
) <fig:bert-app-encoder-decoder>

微调 BERT 模型是一个复杂的工程问题，受微调数据量、模型规模和所用优化器等因素影响。一般而言，我们希望充分微调这些模型，使其在下游任务中表现良好；然而，针对特定任务微调 BERT 模型可能导致过拟合，进而降低其泛化到其他任务的能力。例如，假设有一个在某个任务上表现良好的 BERT 模型，若再针对新任务微调它，可能会降低其在原任务上的性能。该问题与持续训练中的*灾难性遗忘*问题有关：神经网络在新样本上更新时会遗忘先前学到的信息。在实际应用中，缓解灾难性遗忘的一种常见方式是在微调中加入部分旧数据，用更多样化的数据训练模型；也可以使用专门针对灾难性遗忘的方法，如经验回放~@rolnick-etal:2019experience 和弹性权重巩固~@kirkpatrick-etal:2017overcoming。感兴趣的读者可参考相关综述了解持续学习中该问题的更详细讨论~@parisi-etal:2019continual @wang-etal:2023comprehensive @wang-etal:2023comprehensive2。

== 小结

本章介绍了 NLP 中预训练的一般概念，特别讨论了自监督预训练及其在仅编码器、仅解码器和编码器-解码器架构上的应用；此外，还介绍并比较了这些架构的多种预训练任务。作为例子，我们以 BERT 说明了如何通过掩码语言建模预训练序列模型，并将其应用于不同的下游任务。

近年来，在大规模自监督预训练的引领下，NLP 取得了显著进展。许多任务都取得了重大突破，不仅限于 NLP，还包括计算机视觉和人工智能的其他领域。这些进步背后的一个思想是：只需在极大量无标注数据上训练这些 AI 系统，就能学到关于世界的海量知识。例如，语言模型通过反复预测大规模文本中被掩码的词，可以学到语言的某些通用知识；因此，预训练语言模型可以作为基础模型，容易适配到特定的下游 NLP 任务。NLP 中的这一范式转变推动了强大的语言理解、生成和推理系统的发展~@manning:2022human。然而，需要认识到我们仍处于创造真正智能系统的早期阶段，前路漫长。尽管如此，大规模预训练为研究人员长期渴望开发的智能系统打开了大门，不过仍有若干关键研究领域有待探索，例如从有限数据中高效学习，以及获得复杂的推理与规划能力。

注意本章主要是介绍性的，无法覆盖预训练的所有方面。例如，微调预训练模型的方法有很多，提供了将模型适配到多样化场景的不同方式；此外，被视为近年来人工智能最重大成就之一的大语言模型也未在本章涵盖。这些主题将在后续章节中讨论。
