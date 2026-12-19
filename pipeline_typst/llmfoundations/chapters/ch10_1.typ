#import "../template.typ": *

= 对齐

对齐在 NLP 中并非新概念，但其含义随领域和时间而变化。传统 NLP 中，“对齐”通常指在两个集合之间建立对应元素联系的任务，如在中文句子和英文句子之间对齐词。随着 LLM 在 NLP 研究中日益重要，该术语现在更广泛地用于描述使模型输出与人类期望对齐的过程。对齐所针对的问题是模型输出可能与用户意图中的具体目标或语境不一致。例如，预训练 LLM 可能无法遵循用户指令，因为它们没有为此训练；另一个例子是 LLM 可能生成有害内容或延续训练数据中固有的偏差。这对确保 LLM 输出不仅准确相关、而且伦理上合理且无歧视提出了新挑战。

仅预训练 LLM 会导致各种对齐问题。对齐的最终目标是解决或缓解这些问题，确保 LLM 既有帮助又安全。由于 LLM 在大量数据上训练，人们可能认为只要有足够高质量数据，预训练就能使 LLM 足够准确安全，甚至无需单独的对齐阶段。然而现实是，几乎不可能收集涵盖所有任务或充分代表人类偏好的数据，这使仅靠预训练实现对齐很困难。目前对齐仍是 LLM 开发中的关键步骤。

本章关注 LLM 对齐方法。首先讨论一般对齐概念，然后考虑两种广泛使用的方法：*指令对齐*和*人类偏好对齐*。前者采用有监督微调技术引导 LLM 生成紧密遵循用户指令的输出；后者通常依赖强化学习技术，根据人类反馈训练模型。虽然这些方法动机不同，但常结合使用以开发对齐良好的 LLM。

== LLM 对齐概述

对齐可以通过几种不同方式实现。我们需要不同方法来对齐 LLM，因为问题本身复杂多面，需要融合多种技术策略。这里考虑三种广泛使用的 LLM 对齐方法。

第一种方法是用标注数据微调 LLM。该方法直接，只是将预训练扩展为适配特定任务。一个例子是*有监督微调*（*SFT*），在由任务特定指令及其期望输出配对组成的数据集上进一步训练 LLM。SFT 数据集通常比原训练集小得多，但数据高度专门化。SFT 的结果是 LLM 能学习根据用户指令执行任务，这些任务可以是 SFT 中出现过的，也可以是新颖但相似的任务。例如，在一组问答对上微调 LLM，可使模型回答特定问题，甚至包括 SFT 数据集中未直接涵盖的问题。当输入输出关系相对容易描述且数据标注直接时，该方法特别有用。

第二种方法是使用奖励模型微调 LLM。对齐的一个困难是人类价值观和期望复杂难描述。许多情况下，人类自己都难以准确表达什么是伦理上正确或文化上适当的。因此，收集和标注微调数据不像 SFT 那样直接。此外，对齐不仅仅是数据拟合任务：人类标注的有限样本往往不足以全面定义这些复杂行为，相反必须教会模型评估哪些输出最好地体现人类偏好。例如，我们不仅希望输出技术上准确，还希望符合人类期望和价值观。一种想法是开发模拟人类判断的奖励模型：每当 LLM 生成更符合人类偏好的回答时，奖励模型就给予奖励，就像教师向学生提供反馈。为获得这样的奖励模型，可以从人类偏好数据训练一个评分函数，训练后的奖励模型用于指导和调整 LLM。这将 LLM 对齐任务表述为强化学习任务，所得方法如*基于人类反馈的强化学习*（*RLHF*）已被证明在使 LLM 遵循人类行为与社会规范细微之处方面特别成功。

第三种方法是在推断时而非训练或微调时进行对齐。从这个角度看，LLM 中的提示也可视为一种免训练对齐形式，从而以最小成本动态地将 LLM 适配各种任务。推断时对齐的另一种方法是重新对 LLM 输出打分，例如开发评分系统模拟人类对 LLM 输出的反馈（如奖励模型），并优先选择获得更多正面反馈的输出。

上述三种方法通常在预训练完成后依次使用：先 SFT，再 RLHF，最后在推断时提示 LLM。这大致将 LLM 开发分为两个阶段——预训练阶段和对齐阶段。@fig:pre-training-then-alignment 展示了这一点。由于上一章已广泛讨论提示技术，本章其余部分主要关注基于微调的对齐方法。

#figure(
  image("../images/figure-pretrain-then-align.svg", width: 100%),
  caption: [开发 LLM 的“先预训练后对齐”流程示意图。预训练阶段使用下一词元预测在大量数据上训练 LLM；对齐阶段使 LLM 对齐用户指令、意图和偏好，包括指令对齐、人类偏好对齐和提示。],
) <fig:pre-training-then-alignment>

== 指令对齐

LLM 的一个特点是能够遵循用户提供的提示执行各种任务。在许多应用中，提示由简单指令和用户输入组成，目标是让 LLM 根据该指令准确执行任务，这种能力通常称为指令跟随。例如，下面是一个要求 LLM 从长文章中提取要点并生成简洁摘要的提示示例。

#promptbox[
  #table(
    columns: 2,
    align: (right, left,),
    [#text(fill: gray)[Instruction]], [Summarize this text in three sentences.],
    [#v(0.2cm)
#text(fill: gray)[Input]], [Daylight Savings Time (DST) - the process of moving clocks],
    [], [forward by one hour in the summer - was started in Germany in],
    [], [1916. During World War One it was a way to save ...],
    [#v(0.2cm)
#text(fill: gray)[Output]], [#blank(2em)],
  )
]

该任务要求 LLM 理解指令“Summarize this text in three sentences”并相应总结文本。然而预训练的基础 LLM 通常为下一词元预测训练，而非生成遵循指令的输出。将预训练 LLM 应用于上述示例，可能导致模型续写文章而非总结。指令对齐（或*指令微调*）的目标是调优 LLM 以准确响应用户指令和意图。本节其余部分讨论指令对齐相关主题，包括微调 LLM 遵循指令、生成或收集指令数据以及指令对齐的泛化。

=== 有监督微调

使 LLM 遵循指令的一种直接方式是用标注输入输出对微调模型~@ouyang-etal:2022training @wei-etal:2022finetuned。在 LLM 对齐语境下，SFT 常实现为指令微调。与在序列所有词元上计算损失的标准语言模型训练不同，SFT 仅在给定输入条件下对输出词元计算损失。令 $bold(x)=x_(0)...x_(m)$ 为输入序列（如指令 + 用户输入），$bold(y)=y_(1)...y_(n)$ 为相应输出序列。SFT 数据由这样的输入输出对组成（记为 $S$），每个输出是对应输入的期望回答。例如下表展示 SFT 数据集中的示例。

#align(center)[
  #table(
    columns: 2,
    align: (left, left,),
    [$bold(x)$（指令 + 用户输入）], [$bold(y)$（输出）],
    [#box(fill: gray.lighten(70%), inset: 2pt)[Summarize the following article.]], [$brace.l*"summary"*brace.r$],
    [Article: In recent years, solar energy has seen], [],
    [unprecedented growth, becoming the fastest-growing ...], [],
    [#box(fill: gray.lighten(70%), inset: 2pt)[Analyze the sentiment of the following review.]], [Positive],
    [Review: I absolutely loved the new dining experience.], [],
    [The food was divine and the service was impeccable.], [],
    [#box(fill: gray.lighten(70%), inset: 2pt)[Translate the following sentence into French.]], [La pratique aide],
    [Sentence: practice indeed helps.], [effectivement.],
    [#box(fill: gray.lighten(70%), inset: 2pt)[Extract the main financial figures from the following]], [Revenue: \$10 million,],
    [#box(fill: gray.lighten(70%), inset: 2pt)[earnings report.]], [Profit Margin: 15%],
    [Report: The company reported a revenue of \$10 million], [],
    [in the first quarter with a profit margin of 15% ...], [],
    [#box(fill: gray.lighten(70%), inset: 2pt)[Classify the following email as spam or not spam.]], [Spam],
    [Text: Congratulations! You've won a \$500 gift card.], [],
    [Click here to claim now.], [],
    [#box(fill: gray.lighten(70%), inset: 2pt)[Provide a solution to the following technical issue.]], [First, check for ...],
    [Issue: my computer is running slow and often freezes.], [],
  )
]

其中指令用底色高亮。该数据集包含若干不同 NLP 问题的指令及对应输出，因此可微调一个 LLM 同时处理多个任务。

在 SFT 中，我们旨在最大化给定输入时正确输出的概率。考虑参数为 $hat(theta)$ 的预训练 LLM，微调目标可表述为

$ tilde(theta) &= op("argmax")_(hat(theta)^(+)) sum_((bold(x),bold(y)) in cal(D)) log op("Pr")_(hat(theta)^(+)) (bold(y)|bold(x)), $ <eq:instruction-fine-tuning>

其中 $tilde(theta)$ 表示微调优化后的参数，$hat(theta)^(+)$ 表示对 $hat(theta)$ 的调整。这里省略上标 $+$，用 $theta$ 表示 $hat(theta)^(+)$ 以保持记号简洁，但读者应记住微调从预训练参数开始而非随机初始化参数。

目标函数 $log op("Pr")_(theta) (bold(y)|bold(x))$ 通过将 $bold(y)$ 中词元的对数概率相加计算，条件为输入 $bold(x)$ 及所有先前词元 $bold(y)_(<i)$：

$ log op("Pr")_(theta) (bold(y)|bold(x)) &= sum_(i=1)^(n) log op("Pr")_(theta) (y_(i)|bold(x),bold(y)_(<i)). $

该形式等价于最小化交叉熵损失。

若将 $bold(x)$ 和 $bold(y)$ 拼接为单一序列，则更一般的语言建模形式基于联合对数概率 $log op("Pr")_(theta) (bold(x),bold(y))$，即在序列 $upright("seq")_(bold(x),bold(y)) = [bold(x),bold(y)]$ 的所有词元上最小化损失（或最大化对数似然）。可用链式法则写出该序列的概率：

$ log op("Pr")_(theta) (upright("seq")_(bold(x),bold(y))) &= log op("Pr")_(theta) (bold(x),bold(y)) \
  &= underbrace(log op("Pr")_(theta) (bold(x)), "置为 0") + underbrace(log op("Pr")_(theta) (bold(y)|bold(x)), "损失计算"). $ <eq:sft-xy-chain-rule>

方程右侧有两项。可以简单忽略第一项 $log op("Pr")_(theta) (bold(x))$，只关注第二项 $log op("Pr")_(theta) (bold(y)|bold(x))$ 计算损失。因此训练可用标准 LLM 实现：对序列 $upright("seq")_(bold(x),bold(y))$，前向传播照常运行；反向传播时令对应于 $bold(x)$ 的损失为零。@fig:sft-forward-backward 展示了该过程。

#figure(
  image("../images/figure-sft-forward-and-backward.svg", width: 100%),
  caption: [LLM 有监督微调示意图。将输入和输出拼接为单一序列：前向传播照常运行 LLM；反向传播时只对输出部分计算损失，将输入部分损失置 0。],
) <fig:sft-forward-backward>

以 $log op("Pr")_(theta) (upright("seq")_(bold(x),bold(y)))$ 为目标函数，可用常规语言模型训练形式描述 SFT：

$ tilde(theta) &= op("argmax")_(theta) sum_((bold(x),bold(y)) in cal(D)) log op("Pr")_(theta) (upright("seq")_(bold(x),bold(y))). $ <eq:sft-single-round-prediction-mle>

上面考虑的问题本质上是*单轮预测*问题：LLM 基于单次输入生成回答，无用户进一步交互或反馈，输入被处理并一次性生成输出。这常见于只问一个问题并给出一个答案、无追问或澄清的场景。但实践中有时需要处理多轮预测问题，例如 LLM 参与多轮对话。此时 LLM 不仅根据初始输入生成回答，还纳入可能在先前交互基础上细化或扩展的后续输入。例如可用 LLM 作为医疗助手聊天机器人与用户对话：

#promptbox[
  #table(
    columns: 2,
    align: (right, left,),
    [#text(fill: gray)[User]], [I've been feeling very tired lately.],
    [#v(0.1cm)
#text(fill: gray)[Chatbot]], [#underline[I'm sorry to hear that. Besides feeling tired, have you noticed any]],
    [], [#underline[other symptoms?]],
    [#v(0.2cm)
#text(fill: gray)[User]], [Yes, I'm also experiencing headaches frequently.],
    [#v(0.1cm)
#text(fill: gray)[Chatbot]], [#underline[How long have these symptoms been going on?]],
    [#v(0.2cm)
#text(fill: gray)[User]], [About a week now.],
    [#v(0.1cm)
#text(fill: gray)[Chatbot]], [#underline[It might be good to check in with a healthcare professional. Would]],
    [], [#underline[you like help setting up an appointment?]],
    [#v(0.2cm)
#text(fill: gray)[User]], [Yes, please. Can it be after work hours?],
    [#v(0.1cm)
#text(fill: gray)[Chatbot]], [#underline[Sure, I can arrange that. There are slots available next Wednesday]],
    [], [#underline[and Thursday after 5 PM. Which day works better for you?]],
    [], [...],
  )
]

该任务有若干轮对话，每轮根据用户请求或问题及对话历史生成回答。假设有 $K$ 轮对话，记为 $brace.l bold(x)^(1),bold(y)^(1),bold(x)^(2),bold(y)^(2),...,bold(x)^(K),bold(y)^(K)brace.r$，其中 $bold(x)^(k)$ 和 $bold(y)^(k)$ 分别表示第 $k$ 轮的用户请求和回答。生成回答的对数概率可写为 $log op("Pr")_(theta) (bold(y)^(k)|bold(x)^(1),bold(y)^(1),...,bold(x)^(k))$，目标是最大化这些对数概率之和：

$ tilde(theta) &= op("argmax")_(theta) sum_(k=1)^(K) log op("Pr")_(theta) (bold(y)^(k)|bold(x)^(1),bold(y)^(1),...,bold(x)^(k)). $ <eq:sft-xy-conversation-objective-function>

直接实现需对每个 $k$ 计算条件概率，但要运行 LLM $K$ 次，每次使用增加的对话历史进行预测。更高效的方法是在一次 LLM 运行中完成所有回答的损失计算。为此将对话表示为序列 $upright("seq")_(bold(x)^(1),bold(y)^(1),...,bold(x)^(K),bold(y)^(K)) = [bold(x)^(1),bold(y)^(1),...,bold(x)^(K),bold(y)^(K)]$（简记为 $upright("seq")$），其对数概率为

$ log op("Pr")_(theta) (upright("seq")) &= log op("Pr")_(theta) (bold(x)^(1),bold(y)^(1),...,bold(x)^(K),bold(y)^(K)) \
  &= underbrace(log op("Pr")_(theta) (bold(x)^(1)), "置为 0") + underbrace(log op("Pr")_(theta) (bold(y)^(1)|bold(x)^(1)), "损失计算") + dots.c + \
  &underbrace(log op("Pr")_(theta) (bold(x)^(K)|bold(x)^(1),bold(y)^(1),...,bold(y)^(K-1)), "置为 0") + \
  &underbrace(log op("Pr")_(theta) (bold(y)^(K)|bold(x)^(1),bold(y)^(1),...,bold(x)^(K)), "损失计算"). $ <eq:sft-xy-conversation-chain-rule>

这里的技巧是忽略生成用户输入的损失（即 $log op("Pr")_(theta) (bold(x)^(1)),..., log op("Pr")_(theta) (bold(x)^(K)|bold(x)^(1),bold(y)^(1),...,bold(y)^(K-1))$），如@fig:sft-conversational-models 所示。因此只计算给定对话历史生成回答的概率，换言之@eq:sft-xy-conversation-chain-rule 等价于@eq:sft-xy-conversation-objective-function。与@eq:sft-single-round-prediction-mle 一样，该多轮预测模型的训练可通过最大化训练数据集 $cal(D)$ 上的对数似然实现：

$ tilde(theta) &= op("argmax")_(theta) sum_(upright("seq") in cal(D)) log op("Pr")_(theta) (upright("seq")). $

#figure(
  image("../images/figure-sft-multi-round-prediction.svg", width: 100%),
  caption: [对话模型有监督微调示意图。LLM 作为聊天机器人根据对话历史回应每个请求，对话在用户与聊天机器人之间交替进行。SFT 中将整个对话视为序列（如标准 LLM），但只对 LLM 的回答计算损失。],
) <fig:sft-conversational-models>

虽然上述 SFT 方法实现起来似乎很简单（本质上与常规语言模型训练相同），但实践中仍需考虑一些问题：

- SFT 需要标注数据。这使 SFT 与使用现成原始文本作为训练数据的预训练相当不同。与其他有监督机器学习问题一样，SFT 中的数据标注和选择并不简单。一般而言，希望开发数量充足、质量高的 SFT 数据，且数据应与 LLM 将要执行的任务高度相关；另一方面，又需要用较少数据微调 LLM 以最小化计算和数据构建成本。LLM 的质量往往高度依赖 SFT 所用数据，因此必须仔细开发和检查这些数据。后续小节将看到，通过更先进的数据构建技术可使 SFT 更高效有效。
- 由于 LLM 规模大，SFT 的计算开销仍然很高，维护和更新此类模型资源密集。例如对 LLM 中数十亿参数应用梯度更新需要大量计算能力和内存，通常需要高性能计算环境，运行成本高。为应对这些挑战，已探索剪枝、量化和使用更高效训练算法等优化策略。特别是参数高效微调方法受到关注，其设计目标是在无需大量计算资源的情况下保持最先进性能。第 3 章已看到应用软提示等技术可使微调更高效。关于参数高效方法的进一步讨论，读者可参阅相关论文~@houlsby-etal:2019parameter @hu-etal:2022lora @han-etal:2024parameter。
- SFT 可视为预训练后的后训练步骤，是独立训练阶段，旨在保留初始预训练优势的同时加入新调整。这看似矛盾，因为用进一步数据更新预训练 LLM 可能导致模型遗忘部分先验知识。设想有大量 SFT 数据并广泛微调 LLM，此时 LLM 可能过拟合数据，进而降低泛化性能或导致灾难性遗忘。缓解该问题的常见策略是采用正则化和早停；另一种实用方法是使用较小学习率温和调整 LLM 权重；此外用来源和问题领域多样的数据微调也有益。尽管如此，实践中 SFT 步骤常需仔细检查并投入大量工程和实验努力来优化。

=== 微调数据构建

微调数据如此重要，以致近期大量 LLM 研究关注开发指令微调数据集。与大多数机器学习任务一样，构建微调数据集通常有两种方法：人工生成数据和自动生成数据。

==== 人工生成数据

一种直接方法是招募人工标注员为感兴趣的任务创建输入输出对。与传统 NLP 数据标注（如文本分类中标注员只需按指南为收集文本分配标签）不同，为 LLM 创建微调数据需要更多步骤和努力，因此更具挑战性。假设要获得英译中机器翻译任务的微调数据，第一步是编写提示模板描述任务并清晰格式化问题，例如：

#promptbox[
  #table(
    columns: 2,
    align: (right, left,),
    [#text(fill: gray)[Instruction]], [Translate the text from English to Chinese.],
    [#v(0.2cm)
#text(fill: gray)[User Input]], [$brace.l*upright("text")*brace.r$],
    [#v(0.2cm)
#text(fill: gray)[Output]], [#underline[$brace.l*upright("translation")*brace.r$]],
  )
]

然后收集源文本和目标文本对（即英文文本及其中文翻译），替换变量 $brace.l*upright("text")*brace.r$ 和 $brace.l*upright("translation")*brace.r$ 生成微调样本。例如给定一对英汉句子

#align(center)[
  #table(
    columns: 3,
    align: (right, center, left,),
    [How's the weather today?], [$arrow.r$], [今天天气怎么样？],
    [$brace.l*upright("text")*brace.r$], [], [$brace.l*upright("translation")*brace.r$],
  )
]

可用提示模板生成微调样本：

#promptbox[
  #table(
    columns: 2,
    align: (right, left,),
    [#text(fill: gray)[Instruction]], [Translate the text from English to Chinese.],
    [#v(0.2cm)
#text(fill: gray)[User Input]], [How's the weather today?],
    [#v(0.2cm)
#text(fill: gray)[Output]], [#underline[今天天气怎么样？]],
  )
]

即

#uneq[$ &bold(x): "Translate the text from English to Chinese. How's the weather today?" \
  &bold(y): "今天天气怎么样？" $]

可用该 $(bold(x),bold(y))$ 对按上一小节所述微调 LLM。

这里的一个困难是，同一任务编写提示模板有多种方式，不同人可能写出质量和复杂度不同的模板：有时模板指令过于复杂冗长，有时甚至不完全清楚目标任务是什么以及如何描述。一种广泛采用的策略是为现有 NLP 任务创建提示模板，因为已有大量成熟 NLP 问题和基准~@bach-etal:2022promptsource @wang-etal:2022super @mishra-etal:2022cross。此时可向标注员提供原任务描述和许多示例，让他们用自己的方式表达如何提示 LLM 执行任务。注意虽然该方法可简化提示创建过程，仍需标注框架和众包系统管理工作并执行质量控制，例如通常需要设计标注指南和统一提示模板格式，尤其当许多标注员共同贡献同一任务时。从现有 NLP 任务归纳提示的一个优点是，一旦提示模板开发完成，利用原数据集中的标注样本生成微调示例很容易。例如给定英译中双语数据集，只需用数据集中的句子对填入上述模板即可轻松创建大量微调示例。

另一种方法是直接使用互联网上自然存在的数据。一个常见例子是从问答网站收集问答对，用于微调 LLM 执行开放域问答任务~@joshi-etal:2017triviaqa。许多问答基准就是这样构建的，因为问题类型如此之多，少数标注员难以预见所有可能的问题类型；使用这些网站的数据可确保 LLM 微调数据足够大且多样。

除利用现有资源外，另一种开发微调数据集的直接方式是众包数据。一种简单方法允许用户输入任意问题，然后回答由人工编写或 LLM 自动生成后再由人工标注员审查修正。这样可捕捉真实用户行为，从而为传统 NLP 任务未涵盖的大量新问题收集输入输出。

与微调数据集构建相关的一个问题是通常希望数据尽可能多样。许多研究发现增加微调数据多样性可提升 LLM 的鲁棒性和泛化能力，因此人们很关注在 LLM 微调数据集中纳入更多样化的提示和任务。关于微调泛化的进一步讨论见第 @sec:instruction-generalization 节。

==== 自动生成数据

人工数据生成的一个局限是质量和多样性在很大程度上依赖人的经验和创造力。因此若期望 LLM 泛化到多样化的用户指令，依赖人工标注数据进行 LLM 微调往往效率不高；此外此类数据覆盖范围有限，甚至可能包含标注员自身引入的偏差。替代方法是自动生成数据。例如可通过众包收集若干问题，并用训练良好的 LLM 为这些问题生成答案，然后将这些问答对照常用作微调样本。该方法虽然简单，但已广泛用于为 LLM 生成大规模微调数据。

上述生成合成微调数据的方法类似于 NLP 数据增强中的方法。若有一个 LLM，就能对任何输入产生输出；对不同输入重复该过程可创建大量微调数据。这种方法对使用训练良好的 LLM 微调新 LLM 尤其有用。但其缺点是需要人工编写或收集输入用于数据生成，这些输入可能不适合泛化 LLM。在许多 LLM 应用中，重大挑战来自用户问题和请求的广泛性，其中许多未包含在现有 NLP 任务和数据集中；此时不仅需要生成预测，还需要生成输入本身。

这里以*自指导*（self-instruct）为例说明如何生成 LLM 微调样本~@wang-etal:2023selfinstruct @honovich-etal:2023unnatural。其思想是提示 LLM 从其他指令中学习创建新指令，给定该指令后 LLM 可填充其他字段（如用户输入）并生成输出。@fig:self-instruct 展示了自指导示意图，下面简要概述关键步骤。

#figure(
  image("../images/figure-self-instruct.svg", width: 100%),
  caption: [自指导示意图~@wang-etal:2023self。该方法维护一个指令及相应输入输出样本池，初始池包含若干手工编写的指令和样本。每次从池中抽取若干指令，提示 LLM 基于这些指令生成新指令和样本；最后过滤新生成的指令和样本并加入池中。],
) <fig:self-instruct>

- 自指导算法维护任务池，初始包含若干种子手工编写任务，每个任务有指令和输入输出样本；随着算法进行，LLM 生成的指令和样本会被加入池中。
- 每一步从指令池抽取少量指令，例如随机选择若干人工编写指令和若干 LLM 生成指令以确保多样性。
- 所选指令作为上下文示例用于生成新指令。下面是提示 LLM 的模板示例：

#promptbox[
  You are provided several different instructions for performing some tasks. Please generate an instruction based on these.

  Task 1: $brace.l*upright("instruction") 1*brace.r$

  Task 2: $brace.l*upright("instruction") 2*brace.r$

  Task 3: $brace.l*upright("instruction") 3*brace.r$

  Task 4: $brace.l*upright("instruction") 4*brace.r$

  New Task: #blank(2em)
]

- 给定生成的指令，随后提示 LLM 补全样本，即填写剩余输入字段并生成对应输出。下面是一个提示模板。

#promptbox[
  You are provided with a set of input-output samples, each composed of an instruction, a user input, and an output. Please generate a new sample based on these.

  Sample 1: $brace.l*upright("instruction") 1*brace.r$

  Input: $brace.l*upright("user-input") 1*brace.r$

  Output: $brace.l*upright("output") 1*brace.r$

  Sample 2: $brace.l*upright("instruction") 2*brace.r$

  Input: $brace.l*upright("user-input") 2*brace.r$

  Output: $brace.l*upright("output") 2*brace.r$

  New Sample: $brace.l*upright("new-instruction")*brace.r$

  #blank(2em)
]

- 新生成的样本用启发式规则评估或过滤（如过滤与池中已有样本或指令相似的），若通过则将样本和指令加入池中。

该生成过程可重复多次以获得足够数量微调样本。注意上面仅展示了生成指令和微调样本的简单提示模板；当然可以开发更好模板以生成更多样准确的样本。例如对文本分类等任务，LLM 可能倾向产生有偏预测，如大多数生成样本属于同一类别。此时可调整不同字段生成顺序：更具体地，可带某种先验指定输出（即类别），并提示 LLM 同时根据指令和输出生成用户输入。该方法类似*输入反转*，即 LLM 根据指定的输出生成输入~@longpre-etal:2023flan。

使用 LLM 生成的指令和微调样本已成为开发 LLM 的常见方法，尤其是人工开发此类数据过于昂贵，大多数研究组难以承担。在若干训练良好的 LLM 中，其微调数据集包含一定量合成数据，已被证明有效~@ouyang-etal:2022training @taori-etal:2023alpaca @chiang-etal:2023vicuna。关于 LLM 微调合成数据生成还有进一步研究，例如通过引入进化算法生成更多样指令~@xu-etal:2024wizardlm，或在更高级微调过程中将合成数据作为监督信号~@chen-etal:2024self。更近期，在预训练阶段使用合成数据也引起相当兴趣~@gunasekar-etal:2023textbooks @allal-etal:2024cosmopedia。

在许多应用中，现实场景是给定任务只能收集或标注相对少量微调数据，例如可招募专家为特定领域问答任务创建问题，但数量与多样性通常不足。此时可用自指导技术生成更多样问答对以扩充微调数据，这提供了从种子微调样本集引导 LLM 的方法。注意使用自生成数据是常见做法，在 NLP 中已长期应用，例如成功用于句法分析和机器翻译~@charniak:1997statistical @sennrich-etal:2016improving。

=== 用更少数据微调

随着指令微调日益突出，对大规模高质量微调数据的需求激增。例如由 1,836 个任务汇编的 FLAN 微调数据集包含 1500 万样本~@longpre-etal:2023flan。用如此大的数据集微调 LLM 通常计算昂贵，尤其更新 LLM 中大量参数资源密集。缓解该问题的一种方法是探索高效模型训练方法，例如使用参数高效方法只更新模型一小部分。

另一种方法是仅用最具信息量的训练样本微调 LLM，从而在保持微调性能的同时减少需处理的数据量。实现方法有几种：例如 #cite(<zhou-etal:2023lima>, form: "prose") 通过精心设计提示并从多种 NLP 任务收集样本，构建了仅含 1,000 个样本的指令跟随数据集，并表明用该数据集微调的 LLaMa 65B 可与投入更多微调努力的模型竞争甚至更好，提示 LLM 无需对所有类型指令跟随数据微调就能适配响应多样任务。#cite(<chen-etal:2024alpagasus>, form: "prose") 开发了基于 GPT-3.5 模型的系统评估每个指令跟随样本质量，从而从现有数据集中选择高质量样本，用更少微调样本取得更好性能。研究者还开发了用启发式选择或过滤数据~@zhao-etal:2024long @ge-etal:2024clustering，或优先选择对微调过程影响更大的数据~@xia-etal:2024less 的方法。事实上这些方法大多可视为更大数据选择与过滤方法家族的实例；而且使用更高质量（但可能更少）的数据往往有利于训练 NLP 模型。

指令微调的发现与 NLP 传统观点有些不同：模型处理复杂问题的能力可通过少量标注数据激活，而不需要大量有监督数据进行广泛训练。一种可能解释是，给定指令生成正确回答的能力已在预训练期间学到，但 LLM 在推断时可能不会给此类回答高概率；微调可稍微调整模型使其遵循指令，因而所需训练努力远少于预训练。这与所谓*表层对齐假说*（superficial alignment hypothesis）密切相关，该假说认为学习主要发生在预训练期间，后续微调或对齐阶段不会显著贡献 LLM 的底层知识库~@zhou-etal:2023lima。既然模型核心能力和知识已由预训练建立，那么通过相对较小的微调努力即可实现与用户需求对齐的有效微调，这意味着用极少数据微调 LLM 是可能的。另一方面，也未必需要将微调限制在配对指令-回答数据上，例如 #cite(<hewitt-etal:2024instruction>, form: "prose") 发现仅在回答上微调 LLM（无对应指令）也能隐式实现指令跟随。

与此讨论相关的一个概念是样本效率。若机器学习方法能从少量训练样本有效学习，则称为*样本高效*。在这个意义上，指令微调相比预训练样本高效。从机器学习角度看，样本高效方法可视为有效采样数据空间的方式，其优势在于最优利用稀缺数据。这些思想也与强化学习设置相关，其中样本效率尤为重要；因此基于采样的学习技术（如许多强化学习算法）可从这些样本高效方法中受益。例如在人类偏好对齐中，可通过奖励模型高效采样偏好数据~@liu-etal:2024statistical，或改进策略学习中的采样效率~@wang-etal:2024esrl。

=== 指令泛化 <sec:instruction-generalization>

在许多机器学习和 NLP 问题中，训练模型泛化是基本目标。例如在文本分类中，期望模型正确分类训练中未见的新文本。然而泛化在指令微调中带来额外挑战：期望指令微调后的 LLM 不仅对同一任务的不同输入生成适当回答，还能准确执行由不同指令描述的各种任务。为说明该问题，考虑 LLM $op("Pr") (bold(y)|bold(c),bold(z))$，其中 $bold(c)$ 是指令，$bold(z)$ 是用户输入，$bold(y)$ 是对应模型输出（回答）。假设该模型性能用指标衡量，记为 $upright("Performance") (op("Pr") (bold(y)|bold(c),bold(z)))$（简记为 $upright("P") (bold(c),bold(z),bold(y))$）。非形式化地，当我们说该模型能在给定任务（由指令 $bold(c)^(*)$ 表示）内泛化，是指存在阈值 $epsilon$ 使新输入上的平均性能高于该值：

$ frac(1, |cal(Z)|) sum_(bold(z)'in cal(Z)) upright("P") (bold(c)^(*),bold(z)',bold(y)') > epsilon, $

其中 $cal(Z)$ 是新输入集合，$bold(z)'$ 是输入，$bold(y)'$ 是对应于输入 $bold(z)'$ 的模型输出。

类似地，若所有指令-输入对上的平均性能高于某 $epsilon$，则说该模型能跨任务泛化：

$ frac(1, |cal(D)|) sum_((bold(c)',bold(z)') in cal(D)) upright("P") (bold(c)',bold(z)',bold(y)') > epsilon, $

其中 $cal(D)$ 是新指令-输入对集合。

这里需处理指令和用户输入两个维度的变化，使泛化问题非常复杂，因为直观上模型需从大量任务及每个任务关联的不同输入输出对中学习才能实现良好泛化。如本书多次讨论，实现这种泛化的成本远低于预训练。一般而言，用指令-回答数据微调 LLM 一定程度上可引出模型在新任务上的指令跟随能力；不过通常认为仍需一定努力使 LLM 广泛理解和执行指令。

泛化指令微调的一种方式是增加微调数据多样性。早期指令微调研究中，研究者开发了许多数据集，覆盖广泛 NLP 任务及每任务不同指令~@wang-etal:2022super @sanh-etal:2022multitask @longpre-etal:2023flan。通过将任务转换为统一格式，可用足够多样本微调 LLM。例如若干指令微调数据集包含超过 100 个 NLP 任务和超过 100 万样本。但早期数据集主要关注现有学术问题，而非真实应用中的任务；近期许多工作转向解决更新更实际的问题，例如构建包含来自 SOTA 模型对真实用户查询的大量复杂示例与回答的数据集引起相当兴趣~@wang-etal:2023far @teknium:2023openhermes。

使用大规模多样化微调数据集或许源于在不同维度扩大 LLM 规模的尝试。缩放定律确实被广泛用于推动各种指令微调 LLM 的开发，扩大指令微调规模以使 LLM 遵循广泛指令是合理的。不过从 LLM 对齐角度看，扩大指令微调规模可能并非实现泛化的最高效方式。

一个问题是，指令微调依赖有监督学习，基于显式指令-回答映射建模任务泛化，但这种方法无法捕捉细微或复杂的人类偏好（如语气、风格或主观质量），因为这些难以编码为显式指令-回答数据。此外泛化性能受指令-回答数据集多样性和质量限制。鉴于这些局限，我们更希望在指令微调之后采用偏好模型作为额外微调步骤，使 LLM 进一步泛化（见第 @sec:human-preference-alignment 节）。

另一种观点认为某些指令-回答映射可能在预训练期间已学到。但由于常不知道预训练所用具体数据，很难判断这些映射是否仍需在微调期间学习。相关问题是分布外泛化主要在预训练还是微调期间实现。虽然直接回答超出本章范围，但研究表明在大规模多样化数据集上预训练能有效提升分布外性能~@hendrycks-etal:2020pretrained @radford-etal:2021learning @gunasekar-etal:2023textbooks。这引出一个有趣问题：若 LLM 已大规模预训练良好，微调对分布外泛化可能不那么必要，因为模型可能已遇到足够分布变化。这促使研究者以适度努力微调 LLM 或探索实现指令跟随的新方法。如前一子节所述，例如可通过在少量精心选择的指令-回答对上微调实现指令跟随~@zhou-etal:2023lima，甚至可用并非为此显式设计的方法~@kung-and-peng:2023models。

上述讨论提供了两种策略：一种扩大微调数据集以增加多样性，另一种使用小而必要的微调数据集实现高效 LLM 适配。但实践中加入多样指令往往有帮助。许多情况下需为特定目的适配 LLM，而可能在预训练中编码了广泛指令跟随映射的 LLM 即使经适度微调，也往往表现为通用指令执行器。一个有趣现象是：在数学数据上微调后，所得 LLM 未必专门输出数学内容，反而可能正常回应一般指令，例如被要求写诗就会写诗~@hewitt:2024instructionblog。这不是坏事，但表明 LLM 可能不容易改变其遵循一般指令的本性。此时用更多样数据进一步适配可能有助于调整 LLM 遵循指令的方式，尤其是针对我们想解决的任务。

=== 弱到强泛化

到目前为止探讨了多种基于标注数据的指令微调方法，其中许多方法的局限是需要人工标注数据或由强 LLM 生成数据，二者都能提供准确监督信号。但许多情况下手中的 LLM 已很强（或至少在某些问题求解方面很出色），因此难以找到更强的模型进行监督；即便人类专家面对复杂问题时也可能难以提供正确详细答案，有时甚至不可行。例如面对极长文档，专家若不进行彻底耗时的审查，很难找出任何不一致、细微偏差或缺失要点。

此时或许会问：能否用弱 LLM 监督强 LLM？这看似重大挑战，但可能反映未来需要监督比人类或现有 AI 更聪明的 AI 系统的场景~@burns-etal:2023weakblog。使用更小、更简单模型改进更大、更复杂模型训练的问题也称为*弱到强泛化*问题。虽然尚无成熟弱到强泛化方法，但用小模型辅助强模型已在若干 LLM 领域证明有用。

对指令微调而言，使用弱 LLM 的最简单方式之一是用这些模型生成合成微调数据。假设有一组输入 $X$，每个输入包含指令及必要时的用户输入。对每个 $bold(x) in X$，用弱 LLM $op("Pr")^(w) (dot.op)$ 生成预测 $hat(bold(y)) = op("argmax")_(bold(y)) op("Pr")^(w) (bold(y)|bold(x))$，然后用这些预测训练强 LLM $op("Pr")^(s)_(theta) (dot.op)$（见@eq:instruction-fine-tuning）：

$ tilde(theta) &= op("argmax")_(theta) sum_(bold(x) in X) log op("Pr")_(theta)^(s) (hat(bold(y))|bold(x)), $

其中 $theta$ 表示模型参数。

上述形式将微调问题转化为知识蒸馏问题，即从弱模型向强模型蒸馏知识，因此可采用各种知识蒸馏方法实现。然而从知识蒸馏角度解释弱到强微调并不直接，一个主要担忧是强模型可能仅模仿或过拟合弱模型的错误而无法泛化。例如微调后的强模型仍无法解决弱模型不能准确预测的困难问题。幸运的是，该方向初步实验显示了积极有前景的结果。例如 #cite(<burns-etal:2023weak>, form: "prose") 发现用 GPT-2 级别监督微调 GPT-4 级别模型可提升若干 NLP 任务泛化。为衡量弱模型在多大程度上提升强模型泛化，定义如下术语：

- *弱模型性能*（$upright("P")_(upright("weak"))$）。弱模型在测试集上的性能，可视为基线性能。
- *弱到强性能*（$upright("P")_(upright("weak") arrow.r upright("strong"))$）。用弱模型微调后的强模型在测试集上的性能。
- *强模型上限性能*（$upright("P")_(upright("ceiling"))$）。用真值数据微调后的强模型在测试集上的性能，例如用人工标注数据微调强模型并以所得模型作为上限。

于是*恢复的性能差距*（*PGR*）可定义为

$ upright("PGR") &= max brace.l 0, frac(upright("P")_(upright("weak") arrow.r upright("strong")) - upright("P")_(upright("weak")), upright("P")_(upright("ceiling")) - upright("P")_(upright("weak"))) brace.r. $

该指标衡量弱到强模型能恢复上限性能与弱模型性能之间差距的多少。PGR 为 1 表示弱到强微调可完全弥合性能差距，为 0 表示无改进。在 #cite(<burns-etal:2023weak>, form: "prose") 的工作中，22 个 NLP 分类任务上 $upright("PGR")$ 可达约 $0.8$。需注意虽然弱到强微调潜力有前景，实现显著弱到强泛化仍是需进一步研究的挑战~@aschenbrenner:2024situational。

用弱监督微调 LLM 只是用小模型改进大模型的一种选择。虽然本节主要关注微调 LLM，这里也提及其他方法以更完整讨论（见@fig:small-to-large-improvement）。

#figure(
  image("../images/figure-small-models-for-llms.svg", width: 100%),
  caption: [在 LLM 中用较小模型改进较大模型的示意图。一种方法是用较小模型进行较大模型的微调或预训练，包括生成合成数据 (a)、加入辅助损失 (b) 和选择合适数据 (c)；另一种方法是结合小模型与大模型，包括聚合多个小模型学习强模型 (d)，以及小模型与大模型级联 (e)。],
) <fig:small-to-large-improvement>

- 除用小模型生成合成数据外，也很容易加入基于这些模型的知识蒸馏损失。例如，衡量小模型与大模型差异的简单损失函数可定义为

$ cal(L)_(upright("kd")) &= D_(upright("KL"))(op("Pr")^(w) (dot.op|bold(x)) || op("Pr")^(s)_(theta) (dot.op|bold(x))), $

鼓励强模型分布与弱模型分布对齐。然后可将该损失加入原语言建模损失，得到训练目标

$ tilde(theta) &= op("argmax")_(theta) sum_((bold(x),bold(y)) in cal(D)) log op("Pr")_(theta)^(s) (bold(y)|bold(x)) - lambda dot.op cal(L)_(upright("kd")), $

其中 $cal(D)$ 是输入输出对集合，$lambda$ 是插值系数。该方法可用于预训练或微调阶段，可通过调整 $lambda$ 控制小模型对训练的影响程度，例如随大模型能力增强逐渐减小 $lambda$，使训练更依赖原始语言建模损失。
- 让小模型参与 LLM 预训练和微调的另一种方式是用其进行数据选择或过滤。给定序列，可用小模型计算其似然或交叉熵，作为选择或过滤数据的准则。例如似然低或交叉熵高的序列与小模型学到的分布较不一致，可能被排除出训练集；反之似然高或交叉熵低的序列可优先考虑，确保训练聚焦于更相关或高质量数据。
- 集成学习是通过组合多个弱模型构建强模型的简单有效方式。将该技术应用于 LLM 很直接：可聚合多个小模型或专门子模型预测的分布，从聚合结果导出最终预测，聚合可用多数投票、加权平均或堆叠等方法。
- 小模型也可在推断时用于改善整体效率。假设有一个慢但更准确的大模型和一个快但不太准确的小模型。在模型级联中，小模型先处理输入数据快速生成初步结果；若这些结果满足某预定义准则，则直接使用；若初步结果不够好，则将输入传给更大更准确的模型产生更好结果。由于小模型可有效处理许多输入而无需访问大模型，该方法显著降低计算成本和延迟。

== 人类偏好对齐：RLHF <sec:human-preference-alignment>

本章到目前为止关注用标注输入输出对微调 LLM，通过有监督学习使 LLM 适配指令跟随。但在许多应用中，LLM 不仅需遵循指令，还需以更符合人类价值观和偏好的方式行动。设想用户问 LLM 如何黑入计算机系统：若 LLM 未适当对齐，它可能给出执行该非法行为的详细步骤；更理想的回答可能是建议用户不要从事非法活动，并概述此类行为的后果。实现该点的困难在于，LLM 在此类场景中适当回应所需的伦理细微之处和语境考量往往难以显式编码进微调数据；更具挑战的是，人类自己常常也无法精确表达自己的偏好。

本节讨论另一种 LLM 微调方法，称为基于人类反馈的强化学习（简称 RLHF）~@christiano-etal:2017deep @stiennon-etal:2020learning。RLHF 的基本思想是 LLM 可通过奖励模型从模型输出的比较中学习（见@fig:sft-vs-rlhf）。为此可招募人类专家从一对模型输出中指出更喜欢哪个输出；这些偏好数据用于训练奖励模型，预测 LLM 输出的感知质量。训练完成后，奖励模型通过为 LLM 响应输入生成的新输出赋分提供反馈，LLM 使用这些分数通过强化学习算法更新参数。本节其余部分先介绍强化学习基本概念以方便讨论，然后讨论训练奖励模型及用这些模型对齐 LLM 的方法。

#figure(
  image("../images/figure-sft-vs-rlhf.svg", width: 100%),
  caption: [有监督微调与基于人类反馈的强化学习对比。有监督微调通过最大化给定输入时预测的概率优化 LLM；基于人类反馈的强化学习中，先在人类偏好数据上训练奖励模型（对每对预测，评估者选择更喜欢哪个），然后用奖励模型在微调期间监督 LLM。],
) <fig:sft-vs-rlhf>

=== 强化学习基础 <sec:rl-basics>

首先看强化学习的一些基本概念。注意这里使用的记号与前几章略有不同，目的是使描述与强化学习文献更一致；不过会说明该记号如何对应语言建模记号。已熟悉强化学习技术的读者可跳过或略读本小节。

一般强化学习框架描述智能体如何与动态环境交互。这种交互建模为智能体响应环境状态而采取的动作序列：每个时间步，智能体观察当前状态，根据策略选择动作，执行动作，然后以奖励和新状态的形式接收环境反馈。这一观察-动作-奖励过程重复直到智能体达成目标。

强化学习系统包含若干组件：

- *智能体*。强化学习中的学习器或决策者；在 LLM 语境下可视为 LLM 本身。
- *环境*。包括智能体外部与之交互的一切。LLM 中的环境与其说是物理或虚拟空间，不如说是智能体（如 LLM）接收反馈并学习的框架。
- *状态*（$s$）。表示环境当前状况。给定语言建模的词元序列，某时间步状态可视为到目前为止观察到的词元，即用于预测下一词元的上下文词元。例如可定义 $(bold(x), bold(y)_(< t))$ 为时间步 $t$ 预测下一词元时的状态。
- *动作*（$a$）。表示智能体可做出的可能决策；在 LLM 语境下，动作对应词表中的候选词元。
- *奖励*（$R$）。评估动作成功与否的环境反馈。例如 $r(s,a,s')$ 表示智能体在状态 $s$ 采取动作 $a$ 并转移到下一状态 $s'$ 所获奖励。若给定状态-动作序列，可将时间步 $t$ 奖励记为 $r_(t) = r(s_(t),a_(t),s_(t+1))$。另注意若决策过程是确定性的，可省略 $s_(t+1)$，因为它可由 $s_(t)$ 和 $a_(t)$ 确定；此时可用 $r(s_(t),a_(t))$ 作为 $r(s_(t),a_(t),s_(t+1))$ 的简写。
- *策略*（$pi$）。对 LLM 而言，策略定义为给定前面上下文词元时 LLM 预测的词元上的概率分布，形式化表示为

$ pi (a|s) = op("Pr") (y_(t)|bold(x), bold(y)_(< t)), $

其中 $a$ 对应词元 $y_(t)$，$s$ 对应上下文 $(bold(x), bold(y)_(< t))$。@fig:llm-as-policy-in-rl 说明了如何将 LLM 视为强化学习框架中的策略。

#figure(
  image("../images/figure-llm-as-policy.svg", width: 100%),
  caption: [强化学习中作为策略的 LLM。每一步 $t$，LLM 给定模型输入 $bold(x)$ 和先前生成词元 $bold(y)_(<t)$ 预测词元 $y_(t)$。该过程可表述为强化学习问题：$y_(t)$ 作为动作，$(bold(x),bold(y)_(<t))$ 作为状态，预测分布 $op("Pr") (y_(t)|bold(x),bold(y)_(<t))$ 作为策略。奖励模型评估生成回答并赋奖励分数，进而用于估计价值函数如 $V(s_(t))$ 和 $Q(s_(t),a_(t))$ 以优化策略。实践中 RLHF 的奖励模型通常定义在完整回答上，尽管优化目标仍可按词元分解。],
) <fig:llm-as-policy-in-rl>
- *价值函数*（$V$ 和 $Q$）。*状态价值函数*（简称价值函数）评估智能体从特定状态 $s$ 出发并遵循特定策略 $pi$ 的期望折扣回报（即累积奖励），定义为

$ V(s) &= bb(E) [ r(s_(0),a_(0),s_(1)) + gamma r(s_(1),a_(1),s_(2)) + gamma^(2) r(s_(2),a_(2),s_(3)) + dots.c | s_(0) = s, pi ] \
    &= bb(E) [ r_(0) + gamma r_(1) + gamma^(2) r_(2) + dots.c | s_(0) = s, pi ] \
    &= bb(E) [ sum_(t=0)^(infinity) gamma^(t) r_(t) | s_(0) = s, pi ], $ <eq:general-value-function>

其中 $gamma in [0,1]$ 是调整未来奖励重要性的折扣因子，$s_(0) = s$ 表示智能体从状态 $s$ 开始，期望 $bb(E)$ 对所有可能轨迹（即状态-动作序列）计算。类似地，*动作价值函数*（或 *Q 价值函数*）衡量从状态 $s$ 采取动作 $a$ 后遵循策略 $pi$ 的期望回报：

$ Q(s,a) &= bb(E) [ sum_(t=0)^(infinity) gamma^(t) r_(t) | s_(0) = s, a_(0) = a, pi ], $

其中 $a_(0) = a$ 表示初始状态采取的动作是 $a$。

强化学习的目标是学习一个最大化智能体长期累积奖励（或回报）的策略。为简单起见，以下推导除非另有说明省略折扣因子（即 $gamma = 1$）。给定状态-动作序列 $tau = brace.l (s_(1),a_(1)),...,(s_(T),a_(T))brace.r$#footnote[假设状态-动作序列从 $s_(1)$ 和 $a_(1)$ 而非 $s_(0)$ 和 $a_(0)$ 开始，以与本章常用记号一致，其中预测 $bold(y)$ 通常从 $y_(1)$ 开始。当然文献中也常将状态-动作序列记为 $brace.l (s_(0),a_(0)),...,(s_(T),a_(T))brace.r$ 或 $brace.l (s_(0),a_(0)),...,(s_(T-1),a_(T-1))brace.r$，这种记号变化不影响这里讨论的模型。]，该序列上的累积奖励为

$ R(tau) &= sum_(t=1)^(T) r_(t). $ <eq:rl-sequence-reward>

该累积奖励在状态-动作序列空间上的期望为

$ J(theta) &= bb(E)_(tau tilde.op cal(T)) [ R(tau) | pi_(theta) ] \
  &= sum_(tau in cal(T)) op("Pr")_(theta) (tau) R(tau) \
  &= sum_(tau in cal(T)) op("Pr")_(theta) (tau) sum_(t=1)^(T) r_(t), $ <eq:performance-function-basic>

其中 $tau tilde.op cal(T)$ 表示 $tau$ 从状态-动作序列空间 $cal(T)$ 中抽取，下标 $theta$ 表示策略参数。$J(theta)$ 也称为*性能函数*。

于是训练目标是最大化 $J(theta)$：

$ tilde(theta) &= op("argmax")_(theta) J(theta). $ <eq:rl-optimize-j-theta>

现在我们有一个简单的强化学习方法：1) 采样若干状态-动作序列；2) 用性能函数评估每个序列；3) 更新模型以最大化该性能函数。若采用@eq:performance-function-basic 并用梯度下降优化策略，就构成策略梯度方法~@williams:1992simple。

注意许多 NLP 问题（如机器翻译）中奖励通常稀疏：例如只有完整句子结束时才获得奖励，这意味着对 $t < T$ 有 $r_(t) = 0$，仅当 $t = T$ 时 $r_(t)$ 非零。理想情况下希望反馈即时频繁（稠密），从而使策略训练更容易更高效。虽然已提出奖励塑形等方法处理稀疏奖励，后续讨论仍假设稀疏奖励设置，即仅在完成预测时获得奖励。

@eq:rl-sequence-reward 至 @eq:rl-optimize-j-theta 描述的模型建立了强化学习的基本形式，并已发展出许多变体和改进。展示更复杂模型之前，先从策略梯度角度解释目标函数 $J(theta)$。梯度下降中需计算 $J(theta)$ 对 $theta$ 的梯度：

$ frac(partial J(theta), partial theta) &= frac(partial sum_(tau in cal(T)) op("Pr")_(theta) (tau) R(tau), partial theta) \
  &= sum_(tau in cal(T)) frac(partial op("Pr")_(theta) (tau), partial theta) R(tau) \
  &= sum_(tau in cal(T)) op("Pr")_(theta) (tau) frac(partial op("Pr")_(theta) (tau)/partial theta, op("Pr")_(theta) (tau)) R(tau) \
  &= sum_(tau in cal(T)) op("Pr")_(theta) (tau) frac(partial log op("Pr")_(theta) (tau), partial theta) R(tau). $ <eq:rl-gradient-j-theta>

实践中期望常用批量中均匀采样的轨迹近似（即 $op("Pr")_(theta) (tau) = 1/|cal(T)|$），此时可简化@eq:rl-gradient-j-theta，只需考虑项 $frac(partial log op("Pr")_(theta) (tau), partial theta)$ 和 $R(tau)$：

$ frac(partial J(theta), partial theta) &= frac(1, m) sum_(tau in cal(T)) frac(partial log op("Pr")_(theta) (tau), partial theta) R(tau). $ <eq:rl-j-theta-gradient-simplified>

该结果的一个优点是 $R(tau)$ 无需可微，这意味着可在强化学习中使用任意类型奖励函数。

将序列 $tau$ 的生成视为马尔可夫决策过程，可进一步推导 $frac(partial log op("Pr")_(theta) (tau), partial theta)$，得到

$ frac(partial log op("Pr")_(theta) (tau), partial theta) &= frac(partial, partial theta) log product_(t=1)^(T) pi_(theta) (a_(t)|s_(t)) op("Pr") (s_(t+1)|s_(t),a_(t)) \
  &= frac(partial, partial theta) sum_(t=1)^(T) underbrace(log pi_(theta) (a_(t)|s_(t)), "策略") + frac(partial, partial theta) sum_(t=1)^(T) underbrace(log op("Pr") (s_(t+1)|s_(t),a_(t)), "动力学"), $ <eq:gradient-policy-and-dynamics>

其中梯度分解为两部分：策略梯度和动力学梯度。策略部分 $log pi_(theta) (a_(t)|s_(t))$ 决定给定状态 $s_(t)$ 时采取动作 $a_(t)$ 的对数概率，由 $theta$ 参数化；动力学部分 $log op("Pr") (s_(t+1)|s_(t),a_(t))$ 表示采取动作 $a_(t)$ 后从状态 $s_(t)$ 转移到 $s_(t+1)$ 的对数概率。在典型强化学习设置中，动力学不受策略参数 $theta$ 直接影响，因此其导数常为零。于是@eq:gradient-policy-and-dynamics 可简化为

$ frac(partial log op("Pr")_(theta) (tau), partial theta) &= frac(partial, partial theta) sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)). $ <eq:rl-policy-gradient-product-of-pi>

换言之，我们只关注优化策略，而不关心底层动力学。

将@eq:rl-policy-gradient-product-of-pi 代入@eq:rl-j-theta-gradient-simplified 并展开 $R(tau)$，得到

$ frac(partial J(theta), partial theta) &= frac(1, |cal(T)|) sum_(tau in cal(T)) frac(partial, partial theta) ( sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) sum_(t=1)^(T) r_(t) ). $

虽然该策略梯度方法直接，但其估计梯度方差可能很高，使学习过程噪声大且低效。高方差的一个原因是不同步骤或场景的奖励可能差异巨大。设想在动作决策序列中，奖励模型倾向给好动作较小奖励（如 $R_(t) = 2$）而给差动作很大惩罚（如 $R_(t) = -50$）；这种好差动作奖励尺度的差异可能导致整个序列总奖励很低，即使包含好动作。

降低梯度方差的一种简单方法是设置基线 $b$ 并从 $sum_(t=1)^(T) r_(t)$ 中减去，得到 $sum_(t=1)^(T) r_(t) - b$#footnote[实际上使用基线 $b$ 并不改变总奖励 $sum_(t=1)^(T) r_(t)$ 的方差；但需注意，虽然引入基线不改变奖励总体方差，却有助于降低梯度估计方差。通常操作 $sum_(t=1)^(T) r_(t) - b$ 将奖励中心化到零附近（例如 $b$ 定义为 $sum_(t=1)^(T) r_(t)$ 的期望），可降低乘积 $sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) (sum_(t=1)^(T) r_(t) - b)$ 的方差。]。这里基线可解释为参考点，通过将奖励围绕基线中心化，消除奖励信号中的系统偏差，使更新更稳定且对单个奖励极端波动不那么敏感。

带基线的策略梯度模型可写为

$ frac(partial J(theta), partial theta) &= frac(1, |cal(T)|) sum_(tau in cal(T)) frac(partial, partial theta) ( sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) ) (sum_(t=1)^(T) r_(t) - b ) \
  &= frac(1, |cal(T)|) sum_(tau in cal(T)) frac(partial, partial theta) [ sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) (sum_(k=1)^(T) r_(k) - b ) ] \
  &= frac(1, |cal(T)|) sum_(tau in cal(T)) frac(partial, partial theta) [ sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) (sum_(k=1)^(t-1) r_(k) + sum_(k=t)^(T) r_(k) - b ) ]. $ <eq:policy-gradient-with-baseline>

这里将 $sum_(k=1)^(T) r_(k)$ 写成两项 $sum_(k=1)^(t-1) r_(k)$ 和 $sum_(k=t)^(T) r_(k)$ 之和，以区分时间步 $t$ 动作之前和之后累积的奖励。注意时间步 $t$ 之前收到的奖励不依赖时间步 $t$ 采取的动作，因此项 $sum_(k=1)^(t-1) r_(k)$ 对梯度无贡献，可省略，从而得到@eq:policy-gradient-with-baseline 的简化版本：

$ frac(partial J(theta), partial theta) &= frac(1, |cal(T)|) sum_(tau in cal(T)) frac(partial, partial theta) [ sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) (sum_(k=t)^(T) r_(k) - b ) ]. $

此外注意移除 $sum_(k=1)^(t-1) r_(k)$ 可进一步降低梯度方差。

基线 $b$ 有多种定义方式。这里考虑状态 $s_(t)$ 的价值函数，即处于状态 $s_(t)$ 的估计价值：$V(s_(t)) = bb(E) (r_(t) + r_(t+1) + dots.c + r_(T))$，于是

$ A(s_(t),a_(t)) &= sum_(k=t)^(T) r_(k) - b \
  &= sum_(k=t)^(T) r_(k) - V(s_(t)), $

其中 $sum_(k=t)^(T) r_(k)$ 表示实际收到的回报，$V(s_(t))$ 表示期望回报。$A(s_(t),a_(t))$（简记为 $A_(t)$）称为时间步 $t$ 的*优势*，衡量动作 $a_(t)$ 相对于从状态 $s_(t)$ 起遵循策略的期望价值的相对收益。

利用优势函数 $A(s_(t),a_(t))$，$J(theta)$ 的梯度可写为

$ frac(partial J(theta), partial theta) &= frac(1, |cal(T)|) sum_(tau in cal(T)) frac(partial, partial theta) ( sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) A(s_(t),a_(t)) ). $ <eq:a2c-policy-gradient>

该目标是强化学习中*优势演员-评论家*（*A2C*）方法的基础~@mnih-etal:2016asynchronous。该方法中，演员（actor）旨在学习策略，使用@eq:a2c-policy-gradient 更新策略参数，以更多关注可能提升性能的动作；评论家（critic）则更新其对价值函数的估计，用于计算优势函数 $A(s_(t),a_(t))$，从而充当演员所学策略的评估者。

在 A2C 方法中，$A(s_(t),a_(t))$ 通常表示为动作价值函数 $Q(s_(t),a_(t))$ 与状态价值函数 $V(s_(t))$ 之差：

$ A(s_(t),a_(t)) &= Q(s_(t),a_(t)) - V(s_(t)). $ <eq:advantage-q-v>

乍看该模型似乎难以开发，因为需要两个独立子模型分别计算 $Q(s_(t),a_(t))$ 和 $V(s_(t))$。幸运的是，考虑到 $Q(s_(t),a_(t))$ 可定义为回报 $r_(t) + V(s_(t+1))$，可将@eq:advantage-q-v 改写为

$ A(s_(t),a_(t)) &= r_(t) + V(s_(t+1)) - V(s_(t)), $

或引入折扣因子 $gamma$ 得到更一般形式

$ A(s_(t),a_(t)) &= r_(t) + gamma V(s_(t+1)) - V(s_(t)). $

$A(s_(t),a_(t)) = r_(t) + gamma V(s_(t+1)) - V(s_(t))$ 也称为*时序差分*（*TD*）误差。我们只需为价值函数 $V(s_(t))$ 训练一个评论家网络，再用它计算优势函数#footnote[A2C 中价值网络（评论家网络）的训练损失通常定义为计算回报 $r_(t) + gamma V(s_(t+1))$ 与预测状态价值 $V(s_(t))$ 之间的均方误差。假设价值网络参数为 $omega$，损失函数为

$ cal(L)_(v) (omega) &= frac(1, M) sum (r_(t) + gamma V_(omega)(s_(t+1)) - V_(omega)(s_(t)) )^(2), $

其中 $M$ 是训练样本数，例如对长度为 $T$ 的词元序列可设 $M=T$。]。

至此我们花了相当篇幅讨论强化学习基础，特别是如何推导 A2C 方法的优化目标。然而强化学习领域广阔，许多技术细节无法在此涵盖，感兴趣的读者可参考强化学习书籍~@Sutton-and-Barto:2018RL @szepesvari:2010algorithms。无论如何，现在已有必要知识进一步讨论 RLHF。后续小节将回到 LLM 对齐讨论，说明如何用 A2C 方法进行人类偏好对齐。

=== 训练奖励模型 <sec:training-reward-models>

已说明奖励模型在一般强化学习框架中起非常重要的作用，是计算价值函数的基础。现在考虑训练这些奖励模型的问题。

在 RLHF 中，奖励模型是将一对输入输出词元序列映射为标量奖励分数的神经网络。给定输入 $bold(x)$ 和输出 $bold(y)$，奖励可表示为

$ r &= upright("Reward") (bold(x),bold(y)), $

其中 $upright("Reward") (dot.op)$ 是奖励模型。$r$ 可解释为给定输入 $bold(x)$ 时输出 $bold(y)$ 与期望行为对齐程度的度量。如上一小节所述，假设 $bold(x)$ 和 $bold(y)$ 都是完整词元序列，因此奖励模型评估输入条件下完整生成输出的质量，而不是给中间生成步骤分配奖励。例如序列生成中，奖励通常只在输出序列 $bold(y)=y_(1)...y_(n)$ 的最后位置提供。为保持记号简洁，下文用 $r(bold(x),bold(y))$ 表示奖励模型 $upright("Reward") (bold(x),bold(y))$。

实现奖励模型有多种方式。一种简单方法是基于预训练 LLM 构建奖励模型：将 $bold(x)$ 和 $bold(y)$ 拼接为单一词元序列 $upright("seq")_(bold(x),bold(y)) = [bold(x), bold(y)]$，照常在该序列上运行预训练 LLM，在每个位置从最后一个 Transformer 层获得表示；然后取最后位置的表示（记为 $bold(h)_(upright("last"))$）并通过线性变换映射为标量：

$ r(bold(x),bold(y)) &= bold(h)_(upright("last")) bold(W)_(r), $

其中 $bold(h)_(upright("last"))$ 是 $d$ 维向量，$bold(W)_(r)$ 是 $d times 1$ 线性映射矩阵。该奖励模型架构如@fig:reward-model-architecture 所示。

#figure(
  image("../images/figure-reward-model-architecture.svg", width: 100%),
  caption: [基于 Transformer 的奖励模型架构。该模型主要组件仍是 LLM：用 Transformer 解码器作为序列表示模型，取解码器最后位置的表示作为整个序列 $[bold(x),bold(y)]$ 的表示，再通过线性变换将该表示映射为标量，作为 $[bold(x),bold(y)]$ 的奖励分数。],
) <fig:reward-model-architecture>

训练奖励模型的第一步是收集人类对一组生成输出的反馈。给定输入 $bold(x)$，用 LLM 产生多个候选输出 $brace.l bold(y)_(1),...,bold(y)_(N)brace.r$。人类反馈可通过几种方式获得：

- *成对比较*（*成对排序*）。给定两个不同输出，由人类专家选择哪个更好。
- *评分*。人类专家为每个输出提供分数或评级，通常为连续或离散数值，如 1–5 星或 1–10 分；某些情况下评分也可能是二值的，表示“是/否”或“正/负”偏好。
- *列表排序*。要求人类专家对给定的一组可能输出排序。

这里考虑成对比较反馈，因为它是 RLHF 中使用的最简单、最常见的人类反馈形式之一。在该设置中，每次比较从候选池 $brace.l bold(y)_(1),...,bold(y)_(N)brace.r$ 中随机抽取两个输出 $(bold(y)_(a),bold(y)_(b))$，呈现给人类专家并根据清晰度、相关性和准确性等标准决定偏好哪个输出。人类反馈可编码为二值标签：例如 $bold(y)_(a) succ bold(y)_(b)$ 表示偏好 $bold(y)_(a)$，$bold(y)_(b) succ bold(y)_(a)$ 表示偏好 $bold(y)_(b)$。

描述此类成对比较的一个简单且广泛使用的模型是*Bradley-Terry 模型*~@bradley-and-terry:rank，它是一种估计一个项目优于另一个项目概率的概率模型。将该模型适配到本文记号，可写出 $bold(y)_(a)$ 优于 $bold(y)_(b)$ 的概率：

$ op("Pr") (bold(y)_(a) succ bold(y)_(b) | bold(x)) &= frac(e^(r(bold(x),bold(y)_(a))), e^(r(bold(x),bold(y)_(a))) + e^(r(bold(x),bold(y)_(b)))) \
  &= frac(e^(r(bold(x),bold(y)_(a))-r(bold(x),bold(y)_(b))), e^(r(bold(x),bold(y)_(a))-r(bold(x),bold(y)_(b)))+1) \
  &= upright("Sigmoid") (r(bold(x),bold(y)_(a))-r(bold(x),bold(y)_(b))). $

训练奖励模型时，目标是最大化该偏好概率。基于 Bradley-Terry 模型的损失函数为

$ cal(L)_(r) (phi) &= -bb(E)_((bold(x),bold(y)_(a),bold(y)_(b)) tilde.op cal(D)_(r)) [ log op("Pr")_(phi) (bold(y)_(a) succ bold(y)_(b) | bold(x)) ], $ <eq:pairwise-reward-loss-expectation>

其中 $(bold(x),bold(y)_(a),bold(y)_(b))$ 从由人类标注的输出偏好对及其对应输入组成的数据集 $cal(D)_(r)$ 中抽取。$phi$ 表示奖励模型参数，包括 Transformer 解码器参数和线性映射矩阵 $bold(W)_(r)$。实践中假设 $(bold(x),bold(y)_(a),bold(y)_(b))$ 从 $cal(D)_(r)$ 均匀采样，期望可用经验平均近似：

$ cal(L)_(r) (phi) &= -frac(1, |cal(D)_(r)|) sum_((bold(x),bold(y)_(a),bold(y)_(b)) in cal(D)_(r)) log op("Pr")_(phi) (bold(y)_(a) succ bold(y)_(b) | bold(x)). $ <eq:pairwise-reward-loss-sum>

训练奖励模型的目标是找到使该损失最小的最优参数 $hat(phi)$：

$ hat(phi) &= op("argmin")_(phi) cal(L)_(r) (phi). $

由于奖励模型本身也是 LLM，可直接使用 Transformer 训练流程优化奖励模型；与训练标准 LLM 的区别是只需将交叉熵损失替换为@eq:pairwise-reward-loss-sum 描述的成对比较损失。训练完成后，可应用训练好的奖励模型 $r_(hat(phi))(dot.op)$ 监督目标 LLM 进行对齐。

值得注意的是，虽然我们训练奖励模型执行成对排序，但在对齐过程中将其用于独立地为每个输入输出对打分。成对排序目标确保奖励模型对输出间细微差异敏感，而优化 LLM 时依赖奖励模型产生的连续分数。该方法的一个优点是可选择或组合各种排序损失函数，并仍以本节相同方式应用所得奖励模型，这种灵活性使奖励建模框架广泛适用于不同形式的人类偏好监督。

=== 训练 LLM <sec:rlhf-training-llms>

获得奖励模型后，通过 A2C 方法训练策略（即 LLM）。回顾第 @sec:rl-basics 节：状态-动作序列（或轨迹）$tau$ 可用效用函数评估：

$ U(tau;theta) &= sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) A(s_(t),a_(t)), $ <eq:utility-basic-form>

其中 $A(s_(t),a_(t))$ 是给定状态 $s_(t)$ 采取动作 $a_(t)$ 的优势。$A(s_(t),a_(t))$ 的估计定义为 TD 误差 $r_(t) + gamma V(s_(t+1)) - V(s_(t))$，其中价值函数 $V(s_(t))$ 用奖励模型训练。

给定该效用函数，基于 A2C 的损失函数可写为

$ cal(L) (theta) &= -bb(E)_(tau tilde.op cal(T)) [U(tau;theta) ] \
  &= -bb(E)_(tau tilde.op cal(T)) [ sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) A(s_(t),a_(t)) ], $

其中 $cal(T)$ 是状态-动作序列空间。照常，训练策略的目标是最小化该损失函数：

$ tilde(theta) &= op("argmin")_(theta) cal(L) (theta). $

将问题映射回语言建模问题并采用 LLM 记号，损失函数可写为

$ cal(L) (theta) &= -bb(E)_((bold(x),bold(y)) tilde.op cal(D)) [ U(bold(x),bold(y);theta) ], $

其中

$ U(bold(x),bold(y);theta) &= sum_(t=1)^(T) log pi_(theta) (y_(t)|bold(x),bold(y)_(<t)) A(bold(x),bold(y)_(<t),y_(t)). $

这里 $cal(D)$ 是输入输出对集合，$pi_(theta) (y_(t)|bold(x),bold(y)_(<t)) = op("Pr")_(theta) (y_(t)|bold(x),bold(y)_(<t))$ 是参数为 $theta$ 的 LLM。

一般而言，RLHF 中没有人工标注的输入输出数据集 $cal(D)$，只有包含输入的数据集，此时输出通常是 LLM 做出的预测。损失函数于是定义为

$ cal(L) (theta) &= -bb(E)_(bold(x) tilde.op cal(D)) bb(E)_(bold(y) tilde.op pi_(theta) (dot.op|bold(x))) [ U(bold(x),bold(y);theta) ], $

其中 $cal(D)$ 表示仅含输入的数据集，$bold(y) tilde.op pi_(theta) (dot.op|bold(x))$ 表示输出 $bold(y)$ 由策略 $pi_(theta) (dot.op|bold(x))$ 采样。

上述形式提供了 LLM 的 A2C 方法基本形式，其改进版本在 RLHF 中更常用。下面讨论仍使用强化学习记号简化表述，稍后再回到语言建模记号。

策略梯度方法的一种常见改进是使用*重要性采样*构造替代目标，所得目标可写为

$ U(tau;theta) &= sum_(t=1)^(T) frac(pi_(theta) (a_(t)|s_(t)), pi_(theta_(upright("ref"))) (a_(t)|s_(t))) A(s_(t),a_(t)). $

这里将对数概率 $log pi_(theta) (a_(t)|s_(t))$ 替换为比率 $frac(pi_(theta) (a_(t)|s_(t)), pi_(theta_(upright("ref"))) (a_(t)|s_(t)))$。$theta_(upright("ref"))$ 表示先前策略的参数（如开始训练时的初始模型）。因此该比率（也称*比率函数*）可解释为当前策略 $pi_(theta)$ 与参考策略 $pi_(theta_(upright("ref")))$ 之间的概率比。通过比率函数，我们根据当前策略与参考策略下动作似然对观察到的奖励重新加权：当比率大于 1 时，动作 $a_(t)$ 相对参考策略更受当前策略青睐；当比率小于 1 时则较不受青睐#footnote[考虑更一般的情况：希望用策略的期望奖励评估策略（亦见@eq:performance-function-basic）

$ J(theta) &= bb(E)_(tau tilde.op pi_(theta)) [ R(tau) ]. $

这里 $tau tilde.op pi_(theta)$ 表示序列 $tau$ 由策略 $pi_(theta)$ 生成。也可将 $J(theta)$ 写成另一形式：

$ J(theta) &= bb(E)_(tau tilde.op pi_(theta_(upright("ref")))) [ frac(op("Pr")_(theta) (tau), op("Pr")_(theta_(upright("ref"))) (tau)) R(tau) ]. $ <eq:importance-sampling-sequence-reward>

显然两式右侧基本相同，因为 $bb(E)_(tau tilde.op pi_(theta_(upright("ref")))) [ frac(op("Pr")_(theta) (tau), op("Pr")_(theta_(upright("ref"))) (tau)) R(tau) ] = sum_(tau) op("Pr")_(theta_(upright("ref"))) (tau) frac(op("Pr")_(theta) (tau), op("Pr")_(theta_(upright("ref"))) (tau)) R(tau) = sum_(tau) op("Pr")_(theta) (tau) R(tau) = bb(E)_(tau tilde.op pi_(theta)) [ R(tau) ]$。]。

注意该等价性仅在期望对整个序列空间计算时成立。实践中策略学习通常只用策略采样相对少量序列，因此采样方法本身很重要。@eq:importance-sampling-sequence-reward 提供了一种将采样与奖励计算过程分离的有趣方式：首先用基线策略（参数 $theta_(upright("ref"))$）采样若干序列，然后用目标策略（参数 $theta$）计算期望奖励。这样将收集数据的策略与计算梯度的策略分离，避免直接从正在评估的策略采样，这在目标策略生成序列昂贵或困难时有益。强化学习中 $bb(E)_(tau tilde.op pi_(theta_(upright("ref")))) [ frac(op("Pr")_(theta) (tau), op("Pr")_(theta_(upright("ref"))) (tau)) R(tau) ]$ 常称为*替代目标*。

@eq:importance-sampling-sequence-reward 也可从策略梯度角度解释。对 $bb(E)_(tau tilde.op pi_(theta_(upright("ref")))) [ frac(op("Pr")_(theta) (tau), op("Pr")_(theta_(upright("ref"))) (tau)) R(tau) ]$，在 $theta=theta_(upright("ref"))$ 处的梯度为

$ frac(partial, partial theta) bb(E)_(tau tilde.op pi_(theta_(upright("ref")))) [ frac(op("Pr")_(theta) (tau), op("Pr")_(theta_(upright("ref"))) (tau)) R(tau) ] |_(theta = theta_(upright("ref"))) &= bb(E)_(tau tilde.op pi_(theta_(upright("ref")))) [ frac(partial op("Pr")_(theta) (tau) |_(theta = theta_(upright("ref"))), partial theta) R(tau) ]. $

右侧是策略梯度方法中使用的标准形式，意味着我们在优化曲面上的点 $theta=theta_(upright("ref"))$ 处计算参数更新方向。

@eq:importance-sampling-sequence-reward（以及@eq:utility-basic-form）所提模型的一个问题是梯度估计方差往往很高，使学习过程不稳定。为缓解该问题，常采用裁剪等技术限制重要性权重并防止过大更新。效用函数的裁剪版本（也称裁剪替代目标函数）为

$ U_(upright("clip"))(tau;theta) &= sum_(t=1)^(T) upright("Clip") ( frac(pi_(theta) (a_(t)|s_(t)), pi_(theta_(upright("ref"))) (a_(t)|s_(t))), A(s_(t),a_(t)) ), $

其中

$ &upright("Clip") ( frac(pi_(theta) (a_(t)|s_(t)), pi_(theta_(upright("ref"))) (a_(t)|s_(t))), A(s_(t),a_(t))) \
  &= min ( frac(pi_(theta) (a_(t)|s_(t)), pi_(theta_(upright("ref"))) (a_(t)|s_(t))) A(s_(t),a_(t)),upright("bound") (frac(pi_(theta) (a_(t)|s_(t)), pi_(theta_(upright("ref"))) (a_(t)|s_(t))), 1 - epsilon, 1 + epsilon ) A(s_(t),a_(t)) ). $

这里函数 $upright("bound") (frac(pi_(theta) (a_(t)|s_(t)), pi_(theta_(upright("ref"))) (a_(t)|s_(t))), 1 - epsilon, 1 + epsilon)$ 将比率函数约束到范围 $[1-epsilon, 1+epsilon]$。

对上述模型的进一步改进是考虑优化中的*信赖域*~@schulman-etal:2015trust。强化学习中策略更新过大会导致不稳定，智能体更新后可能表现变差。一个合理想法是在信赖域内优化模型，信赖域指当前参数估计附近模型表现良好的区域。引入信赖域的一种方法是对策略更新大小施加约束，确保当前策略不显著偏离参考策略。在 RLHF 中，PPO 常与额外类 KL 惩罚结合，约束策略接近参考策略；这可通过加入与当前策略和参考策略差异相关的惩罚实现。此类惩罚的一种简单形式是当前策略与参考策略下序列 $tau$ 对数概率之差：

$ upright("Penalty") &= log pi_(theta) (tau) - log pi_(theta_(upright("ref"))) (tau). $

实践中，该惩罚可仅考虑策略概率而忽略动力学来近似：

$ upright("Penalty") &= sum_(t=1)^(T) log pi_(theta) (a_(t)|s_(t)) - sum_(t=1)^(T) log pi_(theta_(upright("ref"))) (a_(t)|s_(t)). $

将该惩罚纳入优化目标，可鼓励当前策略保持接近参考策略，限制可能破坏学习稳定性的过大更新。

可将该惩罚融入裁剪替代目标函数，得到

$ U_(upright("ppo-clip"))(tau;theta) &= U_(upright("clip"))(tau;theta) - beta upright("Penalty"), $

其中 $beta$ 是惩罚权重。该训练方法称为*近端策略优化*（*PPO*），是 LLM 及许多其他领域最流行的强化学习方法之一~@schulman-etal:2017proximal。

现在可将训练 LLM 的目标写成 PPO 形式：

$ U_(upright("ppo-clip"))(bold(x),bold(y);theta) &= U_(upright("clip"))(bold(x),bold(y);theta) - beta upright("Penalty") , $ <eq:ppo-objective-llm>

其中

$ U_(upright("clip"))(bold(x),bold(y);theta) &= sum_(t=1)^(T) upright("Clip") ( frac(pi_(theta) (y_(t)|bold(x),bold(y)_(<t)), pi_(theta_(upright("ref"))) (y_(t)|bold(x),bold(y)_(<t))), A(bold(x),bold(y)_(<t),y_(t)) ), \
  upright("Penalty") &= log op("Pr")_(theta) (bold(y)|bold(x)) - log op("Pr")_(theta_(upright("ref"))) (bold(y)|bold(x)) \
  &= sum_(t=1)^(T) log op("Pr")_(theta) (y_(t)|bold(x),bold(y)_(<t)) - sum_(t=1)^(T) log op("Pr")_(theta_(upright("ref"))) (y_(t)|bold(x),bold(y)_(<t)). $

虽然这里记号略显繁琐，但 PPO 思想简单：将目标策略与参考策略的裁剪似然比与优势函数结合构造目标，再施加确保策略更新不太大的惩罚。基于 PPO 的 RLHF 如@fig:ppo-rlhf 所示。

#figure(
  image("../images/figure-rlhf-diagram.svg", width: 100%),
  caption: [RLHF 示意图。第一步收集人类偏好数据并用该数据训练奖励模型。奖励模型优化后，与参考模型一起用于训练策略和价值函数。每个预测步骤计算基于 PPO 的损失之和并更新策略参数，这需要手边可访问奖励模型、参考模型和价值函数；同时通过最小化 MSE 损失更新价值函数参数。],
) <fig:ppo-rlhf>

综上，实现 RLHF 需要构建四个模型，均基于 Transformer 解码器架构：

- *奖励模型*（$r_(phi)(dot.op)$，$phi$ 为参数）。从人类偏好数据学习预测每对输入输出词元序列的奖励。它是 Transformer 解码器后接线性层，将序列（输入与输出拼接）映射为实值奖励分数。
- *价值模型*或*价值函数*（$V_(omega)(dot.op)$，$omega$ 为参数）。接收奖励模型给出的奖励分数，训练以预测从某状态出发可获得的期望奖励总和；通常基于与奖励模型相同的架构。
- *参考模型*（$pi_(theta_(upright("ref"))) (dot.op) = op("Pr")_(theta_(upright("ref"))) (dot.op)$，$theta_(upright("ref"))$ 为参数）。作为策略训练起点的基线 LLM，在 RLHF 中代表模型的先前版本或未经人类反馈训练的模型，用于采样输出序列并参与策略训练的损失计算。
- *目标模型*或*策略*（$pi_(theta) (dot.op) = op("Pr")_(theta) (dot.op)$，$theta$ 为参数）。决定 LLM 如何根据上下文选择最合适的下一词元，在奖励模型和价值模型共同监督下训练。

实践中这些模型需按一定顺序训练：首先用现有模型初始化，例如奖励模型和价值模型可用预训练 LLM 初始化，参考模型和目标模型可用指令微调后的模型初始化；此时参考模型就绪且不再更新。其次收集人类偏好数据并在该数据上训练奖励模型。第三，用奖励模型同时训练价值模型和策略：在输出词元序列的每个位置，通过最小化价值预测的 MSE 更新价值模型，通过最小化 PPO 损失更新策略。
