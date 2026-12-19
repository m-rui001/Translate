#import "../template.typ": *

== 高级提示方法 <sec:advanced-prompting>

本章到目前为止介绍了 LLM 提示的基本概念，并给出了若干 NLP 任务提示。现在考虑几种提高提示有效性的技术。

=== 思维链 <sec:chain-of-thought>

本章和前面章节已多次遇到*思维链*（*CoT*）的概念~@wei-etal:2022chain @chowdhery-etal:2022palm。CoT 方法提供了一种简单方式，提示 LLM 对复杂问题生成逐步推理，从而以更像人的方式处理任务。CoT 不直接得出结论，而是指示 LLM 生成推理步骤，或从详细推理过程的示例中学习。为说明 CoT，考虑文献中常见的代数计算问题。假设给定代数问题

#h(5em) _Calculate the average of the numbers 2, 4, and 9._

我们可以将其表述为问题来提示 LLM：

#promptbox[
  Q: Please calculate the average of the numbers $2$, $4$, and $9$.

  A: #underline[The answer is $6$.]
]

对于非平凡推理任务，直接提示 LLM 未必总能得到正确答案。一种简单改进是在提示中加入类似问题的示例，让 LLM 从示例中学习。

#promptbox[
  Q: Please calculate the average of the numbers $1$, $3$, $5$, and $7$.

  A: The answer is $4$.

  Q: Please calculate the average of the numbers $2$, $4$, and $9$.

  A: #underline[The answer is $7$.]
]

这里的问题在于，虽然展示了一个相似的问答对，LLM 仍难以推理出正确答案。在 CoT 中，LLM 不仅从问题与答案的对应关系中学习，还受益于推导答案所用的详细求解步骤。为此可在提示中加入一些推理步骤，得到 CoT 提示：

#promptbox[
  Q: Please calculate the mean square of the numbers 1, 3, 5, and 7.

  A: #highlight(fill: rgb("#9af5af"))[Calculate the square of each number: $1^(2) = 1$, $3^(2)=9$, $5^(2)=25$, and $7^(2)=49$. Sum the squares, $1+9+25+49=84$. There are $4$ numbers in total. Divide the sum by the number of items, $84 / 4 = 21$.] The answer is $21$.

  Q: Please calculate the average of the numbers $2$, $4$, and $9$.

  A: #underline[#highlight(fill: rgb("#9af5af"))[Calculate $2 + 4 + 9$, which equals $15$. There are three numbers. Divide the total sum by the count, resulting in $15/3=5$.] The answer is $5$.]
]

这里用绿色高亮了推理步骤。通过提供详细推理示例，鼓励 LLM 生成通向正确答案的中间步骤。

使用 CoT 提示有几方面好处。第一，CoT 使 LLM 能将复杂问题分解为更小的顺序推理步骤，这类似人类逐步解决复杂问题，对需要详细多步推理的任务尤其有效。第二，CoT 使推理过程更透明、可解释；由于中间推理步骤可见，我们能更好理解结论如何得出。第三，如果用户能理解推理过程背后的逻辑，就更可能信任 LLM 的预测，这在医学、教育和金融等领域应用 LLM 时尤为重要。第四，CoT 是一种上下文学习方法，因此适用于大多数训练良好的现成 LLM；此外，CoT 提供了将 LLM 适配到不同类型问题的高效方式，甚至可通过探索各种替代推理路径启发更有创意的解，而这些在直接得出结论时可能不明显。

上述方法需要提供一个或多个 CoT 推理示例，通常称为少样本 CoT 方法。相比之下，零样本 CoT 不需要此类示例，而是通过在提示中加入特定指令来提示 LLM 逐步推理。例如下面是一个零样本 CoT 提示。

#promptbox[
  Q: Please calculate the average of the numbers $2$, $4$, and $9$.

  A: #highlight(fill: rgb("#9af5af"))[Let's think step-by-step.] #underline[We have three numbers: $2$, $4$, and $9$. Add these numbers together, $2+4+9=15$. Determine how many numbers there are, which in this case is three. The average is calculated by dividing the total sum by the number of elements. Completing the division gives $15/3 = 5$. So the answer is $5$.]
]

按照“Let's think step by step”指令，LLM 被提示生成详细推理步骤。如 #cite(<kojima-etal:2022large>, form: "prose") 的工作所述，用此类指令提示可能导致 LLM 只生成推理步骤而没有明确结论；此时可用第二轮提示从推理步骤中提取答案。例如，#cite(<kojima-etal:2022large>, form: "prose") 构造第二轮提示，将第一轮的输入和输出合并，LLM 可利用该组合输入继续推理并生成正确答案。此外，也可以用“Let's think logically”“Please show me your thinking steps first”等其他指令提示 LLM 推理。

虽然我们用代数推理问题说明了 CoT 方法，但这些方法可应用于多种问题。CoT 的典型应用包括数学推理、逻辑推理、常识推理、符号推理、代码生成等。@fig:cot-application-examples 给出了在不同任务中应用 CoT 的更多示例。

#figure(
  table(
    columns: 2,
    align: (left, left,),
    [
      *Q*: What home entertainment equipment requires cable? \
      Answer Choices: (a) radio shack (b) substation (c) television (d) cabinet \
      *A*: #highlight(fill: rgb("#9af5af"))[The answer must require cable. Of the above choices, only television requires cable.] So the answer is (c). \
      \
      *Q*: What type of person typically contracts illness? \
      Answer Choices: (a) hospital (b) head (c) sick person (d) elderly person (e) doctor's office \
      *A*: #highlight(fill: rgb("#9af5af"))[The answer must be a person susceptible to illness. Of the choices, "elderly person" is correct because they typically have weaker immune systems.] So the answer is (d). \
      #align(center)[（a）CSQA]
    ],
    [
      *Q*: Do hamsters provide food for any animals? \
      *A*: #highlight(fill: rgb("#9af5af"))[Hamsters are prey animals. Prey are food for predators. Thus, hamsters provide food for some animals.] So the answer is yes. \
      \
      *Q*: Can you use Microsoft Office without internet? \
      *A*: #highlight(fill: rgb("#9af5af"))[Yes, you can use Microsoft Office applications, although features like cloud storage and online collaboration require internet.] So the answer is yes. \
      #align(center)[（b）StrategyQA]
    ],
    [
      *Q*: Complete the rest of the sequence, making sure that the parentheses are closed properly. Input: $[$ $brace.l$ \
      *A*: #highlight(fill: rgb("#9af5af"))[Let's think step by step.] \
      0: empty stack \
      1: $[$ ; stack: $[$ \
      2: $brace.l$ ; stack: $[$ $brace.l$ \
      So the answer is $brace.r$ $]$. \
      \
      *Q*: Complete the rest of the sequence, making sure that the parentheses are closed properly. Input: $<$ $[$ $[$ \
      *A*: #highlight(fill: rgb("#9af5af"))[Let's think step by step.] \
      0: empty stack \
      1: $<$ ; stack: $<$ \
      2: $[$ ; stack: $<$ $[$ \
      3: $[$ ; stack: $<$ $[$ $[$ \
      So the answer is $]$ $]$ $>$. \
      #align(center)[（c）Dyck 语言]
    ],
    [
      *Q*: Take the last letters of the words in "Elon Musk" and concatenate them. \
      *A*: #highlight(fill: rgb("#9af5af"))[The last letter of "Elon" is "n". The last letter of "Musk" is "k". Concatenating them is "nk".] The answer is nk. \
      \
      *Q*: Take the last letters of each word in "Renata Mariela Mona Kristin" and concatenate them. \
      *A*: #highlight(fill: rgb("#9af5af"))[The last letter of "Renata" is "a". The last letter of "Mariela" is "a". The last letter of "Mona" is "a". The last letter of "Kristin" is "n". Concatenating them is "aaan".] The answer is aaan. \
      #align(center)[（d）末字母拼接]
    ],
  ),
  caption: [CoT 在四种不同推理任务中的应用，包括 CSQA、StrategyQA、Dyck 语言和末字母拼接。CoT 部分用绿色高亮。],
) <fig:cot-application-examples>

CoT 是提示工程中最活跃的研究课题之一，不仅提升了 LLM 提示的性能，也推动了对 LLM 推理能力评估与验证的大量研究。虽然本节关注 CoT 的基本思想，但可从多个方面改进它。例如可将推理过程视为在众多可能路径中搜索的问题，每条路径由多个中间状态（即推理步骤）组成。一般而言，希望搜索空间定义良好且足够大，从而更可能找到最优结果。因此当前 LLM 研究的一个方向是设计更好的推理过程表示结构，使 LLM 能应对更复杂的推理挑战，这些结构包括树结构~@yao-etal:2024tree、图结构~@besta-etal:2024graph 等。利用这些推理路径的紧凑表示，LLM 可探索更广泛的决策路径，类似于系统 2 思维#footnote[#cite(<kahneman:2011thinking>, form: "prose") 所描述的系统 1 与系统 2 思维代表两种不同的认知处理模式。系统 1 快速、自动、直觉且情绪化，毫不费力且迅速地运作，常引导我们日常的决策、判断和印象；系统 2 缓慢、审慎且分析性，在我们需要进行复杂计算时被激活。]。另一条研究路线关注通过多轮交互提示 LLM，包括将复杂问题分解为子问题、验证与改进模型输出、采用模型集成等。注意这些方法及所涉问题不仅限于 CoT，事实上它们常作为改进 LLM 的更一般方法，而 CoT 可视为测试 LLM 能力的一种方式。后续小节将讨论其中一些问题。

在结束 CoT 讨论前，还应考虑其实际局限。一个主要局限是少样本 CoT 需要详细的多步推理示例，这些示例无论自动还是人工获取都可能很困难；此外，没有将复杂问题分解为更简单求解步骤的标准方法，这往往高度依赖用户经验；此外，中间步骤的错误也会影响最终结论的准确性。关于 CoT 优缺点的进一步讨论，感兴趣的读者可参考近期综述~@chu-etal:2023survey @yu-etal:2023towards @zhang-etal:2023igniting。

=== 问题分解 <sec:problem-decomposition>

我们已看到 LLM 可通过将复杂问题分解为更简单的子问题而受益。这种方法可视为更广泛的*问题分解*范式的一个例子，心理学和计算机科学已对此进行了广泛探索和讨论。从心理学角度看，复杂问题求解指利用有助于克服问题障碍的知识来解决问题的过程#footnote[较形式化的定义见 #cite(<frensch-and-funke:2014complex>, form: "prose") 的书：*复杂问题求解发生于通过行为和/或认知的多步活动克服给定状态与期望目标状态之间障碍的过程*。]。解决复杂问题往往没有清晰路径，但采用分解问题的策略通常有利，使相应子问题能以更少努力处理。例如考虑写一篇关于 AI 风险的博客：若仅用“Please write a blog about the risks of AI”提示 LLM，模型可能生成结构和写作风格随意的博客；更好的方法是先给出博客大纲，并提供各部分更详细信息。考虑如下提示：

#promptbox[
  You are a blog writer. Please follow the provided outline below to write a blog about the risks of AI.

  - Introduction: Introduce AI, its relevance, and the importance of understanding its risks for youth.
  - Privacy Concerns: Discuss how AI might compromise personal privacy through interactions online.
  - Misinformation: Explore AI's role in spreading misinformation and influencing young people's decisions.
  - Cyberbullying: Highlight how AI tools can be utilized in cyberbullying and the impact on mental health.
  - Tips for Safe AI Use: Offer guidelines for responsible AI usage and promote critical thinking.
  - Conclusion: Recap main points and encourage proactive engagement with AI ethics.

  #blank(2em)
]

这里给出每部分的标题和要点，LLM 可利用该结构将写作任务分解为为各部分填充内容。注意博客结构可由人提供，也可自动生成：例如先用 LLM 生成大纲，再要求它按大纲完成写作。

在计算机科学中，分解复杂问题是软硬件系统设计中的常用策略。一个著名例子是分治范式，常用于为可归约为更简单、更易管理问题的计算问题设计算法。例如，考虑判断一篇文档是否讨论 AI 风险的问题，可用如下提示指示 LLM。

#promptbox[
  You are provided with a text. Please determine whether it discusses the risks of AI.

  $brace.l*upright("document")*brace.r$

  #blank(2em)
]

如果文档很长，推断计算开销可能很大。也可以将文档划分为相对较短的片段，对每个片段执行相同任务，这些片段可并行处理以进一步降低计算成本。接下来判断每个片段与 AI 风险主题的相关性，然后用另一个提示生成最终输出。

#promptbox[
  Your task is to determine whether a text discusses the risks of AI. This text has been divided into segments, and you have obtained the relevance of each segment to the topic of AI risks. Based on this, please provide your final result.

  Segment 1: $brace.l*upright("relevance-to-the-topic1")*brace.r$

  Segment 2: $brace.l*upright("relevance-to-the-topic2")*brace.r$

  Segment 3: $brace.l*upright("relevance-to-the-topic3")*brace.r$

  ...

  #blank(2em)
]

现在回到提示中问题分解的更一般讨论。虽然问题分解可应用于各种 NLP 问题，但近期在推理任务中讨论和测试更多。对复杂推理任务，常需要多步推理路径才能得出正确结论。我们可用三种不同方式让 LLM 进行推理：第一，LLM 直接得出结论，即不显式展示推理过程，底层推理保持隐式、不可解释；第二，提示 LLM 生成通向结论的多步推理路径（如 CoT），但仅运行一次 LLM，所有中间推理步骤在单次预测中生成；第三，将原问题分解为若干子问题，分别通过多次运行 LLM 或使用其他系统处理。这里关注第三种与问题分解密切相关的方法。不过更全面的讨论可涵盖所有方法，前两种本章已有所讨论。

问题分解的一般框架包含两个要素：

- *子问题生成*。将输入问题分解为若干子问题。
- *子问题求解*。求解每个子问题，并通过推理导出中间与最终结论。

这两个问题可建模为不同方式，从而形成各种问题分解方法。一种方法是将它们视为两步过程中的独立步骤。例如考虑本小节开头描述的博客写作任务：第一步一次性将整个问题分解为子问题（即列出博客大纲）；第二步顺序或按其他顺序求解子问题（即按需为各部分填充内容）；最终输出组合各子问题的求解结果。该方法简单直接，但假设问题具有可组合性，因而更适合写作和代码生成等任务。

然而许多现实问题需要复杂推理，其关键特征是推理路径并非预先固定，可能依赖推理中获得的中间结果。此时不宜预先固定地生成子问题，而应根据输入问题动态生成子问题，若可能则在推理过程中即时生成。这使问题分解比设计分治算法更具挑战性。理想情况下希望联合设计子问题生成系统和子问题求解系统，但更实用且广泛使用的方法是为这些任务采用独立模型；实现这一点的一种直接方式是通过提示或调优模型来适配任务。

这里考虑基于上述思想的一种方法，称为*由易到难提示*（least-to-most prompting）~@zhou-etal:least。其动机来自困难推理问题的挑战——这些问题无法仅靠从少量示例泛化解决；对此更有效的策略是遵循逐步推进的子问题序列系统性地通向结论。更具体地，在由易到难提示中，子问题生成通过用指令和/或示例提示 LLM 完成。下面是一个用于子问题生成的 2 样本提示：

#promptbox[
  #table(
    columns: 3,
    align: (right, left, left,),
    [#text(fill: gray)[TASK]], [
      Your task is to decompose a problem into several sub-problems. You will be given a few examples to illustrate how to achieve this.
    ],
    [#text(fill: gray)[DEMO]], [
      Q: In a community, 5% of the population are infants, 15% are children, 40% are adults, and 40% are seniors. Which group makes up the largest portion of the population?

      A: To answer the question "Which group makes up the largest portion of the population?", we need to know: "#highlight(fill: rgb("#9af5af"))[How many percent are infants?]", "#highlight(fill: rgb("#9af5af"))[How many percent are children?]", "#highlight(fill: rgb("#9af5af"))[How many percent are adults?]", "#highlight(fill: rgb("#9af5af"))[How many percent are seniors?]".

      Q: Alice, Bob, and Charlie brought beads for their group project in their craft class. Alice has twice as many beads as Bob, and Bob has five times as many beads as Charlie. If Charlie has 6 beads, how many beads can they use for their craft project?

      A: To answer the question "How many beads can they use for their craft project?", we need to know: "#highlight(fill: rgb("#9af5af"))[How many beads does Bob have?]", "#highlight(fill: rgb("#9af5af"))[How many beads does Alice have?]".
    ],
    [#text(fill: gray)[USER]], [
      Q: The environmental study conducted from 2015 to 2020 revealed that the average temperature in the region increased by 2.3 degrees Celsius. What was the duration of the environmental study?

      A: #underline[To answer the question "#highlight(fill: rgb("#f1948a"))[What was the duration of the environmental study?]", we need to know: "#highlight(fill: rgb("#99caf0"))[When did the environmental study start?]", "#highlight(fill: rgb("#edc46b"))[When did the environmental study end?]".]
    ],
  )
]

通过从示例中学习，LLM 可为新问题“What was the duration of the environmental study?”生成两个子问题（分别用蓝色和橙色高亮）。给定这些子问题后，我们顺序求解：对每个子问题，将所有先前生成的问答对作为上下文，然后产生答案。对于上述例子，需要先提示 LLM 回答第一个子问题：

#promptbox[
  #table(
    columns: 3,
    align: (right, left, left,),
    [], [The environmental study conducted from 2015 to 2020 revealed that the average temperature in the region increased by 2.3 degrees Celsius.],
    [#text(fill: gray)[SUB-PROB1]], [
      Q: #highlight(fill: rgb("#99caf0"))[When did the environmental study start?]

      A: #underline[The environmental study started in #highlight(fill: rgb("#99caf0"))[2015].]
    ],
  )
]

得到第一个子问题的答案后，继续第二个子问题，此时将第一个子问题及其答案也包含在输入中：

#promptbox[
  #table(
    columns: 3,
    align: (right, left, left,),
    [], [The environmental study conducted from 2015 to 2020 revealed that the average temperature in the region increased by 2.3 degrees Celsius.],
    [#text(fill: gray)[SUB-PROB1]], [
      Q: #highlight(fill: rgb("#99caf0"))[When did the environmental study start?]

      A: The environmental study started in #highlight(fill: rgb("#99caf0"))[2015].
    ],
    [#text(fill: gray)[SUB-PROB2]], [
      Q: #highlight(fill: rgb("#edc46b"))[When did the environmental study end?]

      A: #underline[The environmental study ended in #highlight(fill: rgb("#edc46b"))[2020].]
    ],
  )
]

最后，使用 LLM 根据所有子问题答案求解原问题：

#promptbox[
  #table(
    columns: 3,
    align: (right, left, left,),
    [], [The environmental study conducted from 2015 to 2020 revealed that the average temperature in the region increased by 2.3 degrees Celsius.],
    [#text(fill: gray)[SUB-PROB1]], [
      Q: #highlight(fill: rgb("#99caf0"))[When did the environmental study start?]

      A: The environmental study started in #highlight(fill: rgb("#99caf0"))[2015].
    ],
    [#text(fill: gray)[SUB-PROB2]], [
      Q: #highlight(fill: rgb("#edc46b"))[When did the environmental study end?]

      A: The environmental study ended in #highlight(fill: rgb("#edc46b"))[2020].
    ],
    [#text(fill: gray)[FINAL]], [
      Q: #highlight(fill: rgb("#f1948a"))[What was the duration of the environmental study?]

      A: #underline[The duration of the environmental study was #highlight(fill: rgb("#f1948a"))[5 years].]
    ],
  )
]

由易到难方法提供了提示 LLM 分别生成并求解子问题的基本方式。可从几方面改进：一种简单改进是应用各种高级提示技术，而无需改变问题分解框架，例如在提示中引入 CoT 以提升子问题生成与求解的推理性能。

另一种改进是探索更好分解问题、组织求解路径的方法。为描述这些方法，用 $p_(0)$ 表示输入问题，用 $brace.l p_(1),dots.c,p_(n) brace.r$ 表示与 $p_(0)$ 对应的子问题。在由易到难提示中，我们将 $p_(0)$ 分解为 $brace.l p_(1),dots.c,p_(n) brace.r$：

$ brace.l p_(1),dots.c,p_(n) brace.r &= G(p_(0)), $ <eq:least-to-most-problem-decomposition>

其中 $G(dot.op)$ 表示子问题生成函数。然后顺序求解子问题 $brace.l p_(1),dots.c,p_(n)brace.r$，得到答案序列 $brace.l a_(1),dots.c,a_(n)brace.r$。为回答第 $i$ 个子问题 $p_(i)$，将原问题 $p_(0)$ 和所有先前生成的问题-答案对都放入上下文用于预测，答案 $a_(i)$ 为

$ a_(i) &= S_(i)(p_(i),brace.l p_(0),p_(<i),a_(<i)brace.r), $ <eq:least-to-most-answer-i>

其中 $p_(<i)=brace.l p_(1),dots.c,p_(i-1)brace.r$，$a_(<i)=brace.l a_(1),dots.c,a_(i-1)brace.r$，$S_(i)(dot.op)$ 表示在上下文 $brace.l p_(0),p_(<i),a_(<i)brace.r$ 下求解子问题 $p_(i)$ 的函数。最后一步是生成原问题 $p_(0)$ 的答案，可类似@eq:least-to-most-answer-i 表示为

$ a_(0) &= S_(0)(p_(0),brace.l p_(<= n),a_(<= n)brace.r). $

改进该模型的一种方式是修改 $G(dot.op)$ 函数，使模型能动态生成答案。与其一次性生成所有子问题，可在求解过程中逐个生成~@dua-etal:2022successive。为此可将@eq:least-to-most-problem-decomposition 替换为

$ p_(i) &= G_(i)(p_(0),brace.l p_(<i),a_(<i)brace.r). $

由此得到逐步运行的子问题生成模型。在第 $i$ 步，首先将原问题 $p_(0)$ 与先前推理历史 $brace.l p_(<i),a_(<i)brace.r$ 一起提示 LLM 生成新子问题 $p_(i)$，然后在相同上下文条件下用相同或另一个 LLM 求解该子问题（见@eq:least-to-most-answer-i）。该方法通过允许 LLM 在中间推理步骤动态生成并求解子问题，有效扩展了其推理能力。因此推理路径不预先固定，模型可在求解过程中选择和调整推理策略。

改进上述模型的另一种方式是开发更好的子问题求解器。前面将 $S_(i)(dot.op)$ 限制为被提示求解子问题 $p_(i)$ 的 LLM；实际上可将其扩展到任何能处理该子问题的系统。例如，$S_(i)(dot.op)$ 可调用 IR 系统，从而访问更广泛的数据；也可将 $S_(i)(dot.op)$ 用作计算器以准确完成数学计算。若子问题 $p_(i)$ 复杂且需要多个中间步骤，还可进一步将 $p_(i)$ 分解为更小子问题，例如将 $S_(i)(dot.op)$ 定义为生成并求解子问题的递归程序。这为问题求解引入递归，使我们可以通过迭代分解处理问题，从而定义问题求解的层次结构~@khot2023:decomposed。

该表述的进一步推广是将其视为强化学习问题：典型方法是将求解过程建模为决策过程，每一步根据当前状态采取动作，动作可包括所有子问题生成与求解函数（即 $G_(i)(dot.op)$ 和 $S_(i)(dot.op)$），因此动作序列对应一条求解路径。由于强化学习讨论超出本章范围，这里不精确描述该学习任务；不过开发一个智能体或控制器来决定何时以及如何生成和求解子问题也是自然选择。

在 NLP 中，问题分解与多跳问答的长期研究相关~@mavi-etal:2024multi。该任务要求系统从多段文本中收集并组合信息，为复杂问题提供准确答案。例如，要回答“What is the capital of the country where Albert Einstein was born?”，需要知道“Where was Albert Einstein born?”和“What is the capital of Germany?”。该领域及相关领域的早期工作已研究问题分解问题，尽管方法可能不基于 LLM。例如一种流行方法是开发额外神经模型生成更简单的问题，以处理原问题的不同方面~@andreas-etal:2016neural @talmor-etal:2018web @min-etal:2019multi，该问题生成器可批量或顺序创建问题。

广义而言，问题分解也与 NLP 中的组合性问题相关~@drozdov-etal:2022compositional @press-etal:2023measuring。例如在语义解析中，我们将自然语言句子映射为结构化意义表示：将句子分解为组成部分，基于这些部分的意义及组合规则理解句子。该领域早期研究中，高度组合性的句子被视为较容易的测试用例，因为分解这类句子并组合各部分意义相对直接；但当需要对新的数据进行组合性建模时，任务变得困难得多，此时希望系统具有更好的*组合泛化*能力。在近期 LLM 研究中，该问题常在组合推理任务中讨论，例如 SCAN#footnote[SCAN 任务（CommAI 导航任务的简化版本）旨在评估 LLM 执行组合泛化的能力~@lake-etal:2018generalization，涉及将自然语言命令翻译为动作序列。例如命令“jump opposite left and walk thrice”可翻译为动作序列“LTURN LTURN JUMP WALK WALK WALK”。]，因为它被视为测试 LLM 语言理解与推理能力的重要方面。这也为开发和检验问题分解方法提出了新任务。

在 LLM 中，问题分解的一个有趣应用是工具使用。某些情况下需要将外部工具集成到 LLM 中以访问训练或微调中无法获得的准确数据。例如，LLM 可集成 API 获取天气更新、股价或新闻等实时数据，从而对用户查询提供最新回答。使用工具时，LLM 预测可能包含指示在何处以及如何调用外部 API 的标记，这需要将问题分解为子问题，部分由 LLM 处理，部分由外部工具处理。更详细讨论见第 @sec:rag-and-tool-use 节。

=== 自我改进 <sec:self-refinement>

许多情况下 LLM 的预测可能不准确或有缺陷。鉴于当前 LLM 能够执行改进和纠正等任务，探索使这些模型自我改进输出的方法很有价值。自我改进是人类认知过程和日常行为中的常见现象：例如设计产品时，设计师可能先制作基本原型，然后在评估和测试后改进设计以提升用户体验和功能，这一改进过程可迭代多次直至满意。预测-再改进范式在 NLP 中历史悠久，一个早期例子是 Brill 标注器~@brill:1992simple，其中句子的初始词性标注结果可通过基于规则的系统迭代改进。在深度学习时代，许多序列到序列工作（如语法纠错和文本改写）也可视为该范式的例子。

我们可以提示 LLM 进行自我改进。考虑一个简单例子：先用 LLM 将一段中文翻译为英文，然后用同一模型改进译文。下面是提示模型翻译的方式：

#promptbox[
  Translate the following text from Chinese to English:

  Chinese:

  一系列考古发现奠定红山文化在中华文明起源研究中的重要地位。最新公布的研究成果认为，大约从距今5800年开始，中华大地上各个区域相继出现较为明显的社会分化，进入文明起源的加速阶段。

  English:

  #underline[A series of discoveries have cemented the significant role of the Hongshan culture in studies on the origins of Chinese civilization. The latest research findings suggest that, starting from around 5800 years ago, many regions across China began to experience noticeable social differentiations, entering an accelerated phase in the origin of civilization.]
]

然后可提示它改进译文：

#promptbox[
  You are provided with a Chinese text along with its English translation. Please refine the translation to improve its accuracy and fluency if necessary.

  Chinese:

  一系列考古发现奠定红山文化在中华文明起源研究中的重要地位。最新公布的研究成果认为，大约从距今5800年开始，中华大地上各个区域相继出现较为明显的社会分化，进入文明起源的加速阶段。

  English:

  A series of discoveries have cemented the significant role of the Hongshan culture in studies on the origins of Chinese civilization. The latest research findings suggest that, starting from around 5800 years ago, many regions across China began to experience noticeable social differentiations, entering an accelerated phase in the origin of civilization.

  Refinement:

  #underline[A series of #highlight(fill: rgb("#9af5af"))[archaeological] discoveries have cemented the significant role of the Hongshan culture in studies on the origins of Chinese civilization. The latest research findings #highlight(fill: rgb("#9af5af"))[suggest] that, starting from around 5800 years ago, #highlight(fill: rgb("#9af5af"))[various] regions across China began to experience noticeable social differentiations, entering an accelerated phase in the origin of civilization.]
]

这里对输入译文的修改用绿色高亮。该过程可迭代进行：每一步以前一步的译文作为输入，提示 LLM 产生可能更好的译文。

上述例子中，对初始模型输出的改进是通过简单指令“Please refine it!”提示 LLM 实现的。然而这种改进仅依赖 LLM 的指令跟随能力，没有关于如何以及何处改进的指导或监督。更有效的方法是考虑对需要改进的具体方面给出反馈，例如提示“Please correct all the grammatical errors in the translation”，使模型在改进时更专注于语法纠错。

使用 LLM 进行自我改进的一般框架包含三步~@madaan-etal:2024self：

- *预测*。使用 LLM 产生初始模型输出。
- *反馈收集*。获得对模型输出的反馈。
- *改进*。使用 LLM 根据反馈改进模型输出。

后两步可重复多次，形成迭代自我改进过程。该框架中，获得准确详细的反馈至关重要，因为它指导后续改进步骤。一般而言，反馈可通过多种方式获得~@fernandes-etal:2023bridging @pan-etal:2024automatically：可以人工检查模型预测以识别问题，也可以使用反馈模型自动生成反馈。例如，在某些标注数据上训练的奖励模型可帮助评估模型输出并返回表示质量的分数。

由于本章关注 LLM 提示，我们考虑使用 LLM 提供反馈。为说明，考虑生成优质用户问题回答的例子：

- 首先照常用提示 LLM 回答输入问题。

#promptbox[
  Generate a response to the question: "What are some major environmental concerns today?"

  Response:

  #underline[Major environmental concerns today include climate change, air and water pollution, deforestation, loss of biodiversity, and ocean degradation.]
]

- 然后使用如下提示再次提示同一 LLM 对生成的回答给出反馈。

#promptbox[
  You will be provided with a question and its corresponding response. Evaluate the accuracy and depth of this response, and identify any factual inaccuracies or areas where additional details could enhance understanding.

  Question:

  What are some major environmental concerns today?

  Response:

  Major environmental concerns today include climate change, air and water pollution, deforestation, loss of biodiversity, and ocean degradation.

  Feedback:

  #underline[The response provided is accurate and highlights key environmental concerns. However, it would benefit from more specific and detailed descriptions of these concerns. Here are suggestions for improvement:]

  #h(1em) #underline[1. Include specific examples of environmental issues.]

  #h(1em) #underline[2. Add information about major pollutants.]

  #h(1em) #underline[3. Specify the regions most affected.]
]

- 给定 LLM 产生的反馈，提示它改进回答。

#promptbox[
  You will be provided with a question, its corresponding response, and some feedback on this response.

  Question:

  What are some major environmental concerns today?

  Response:

  Major environmental concerns today include climate change, air and water pollution, deforestation, loss of biodiversity, and ocean degradation.

  Feedback:

  The response provided is accurate and highlights key environmental concerns. However, it would benefit from more specific and detailed descriptions of these concerns. Here are suggestions for improvement:

  #h(1em) 1. Include specific examples of environmental issues.

  #h(1em) 2. Add information about major pollutants.

  #h(1em) 3. Specify the regions most affected.

  Now refine the response based on the provided feedback.

  Refined Response:

  #underline[Key environmental concerns include climate change, evidenced by rising global temperatures and severe weather patterns; significant air and water pollution in urban and industrial areas; rampant deforestation in regions like the Amazon, causing biodiversity loss; and ocean degradation, highlighted by coral reef bleaching and widespread overfishing.]
]

理想情况下，若采用强大的 LLM，希望无需额外训练即可完成全部三步；另一方面，若有足够的目标任务标注数据，可用有监督学习提升 LLM 性能。例如可微调 LLM 使其更好适配改进任务，或使用可能不基于 LLM 的任务特定模型~@welleck-etal:2023generating @schick-etal:2023peer。广义而言，提升 LLM 的自我改进能力可视为对齐问题。例如，研究发现某些自我纠正能力可通过 RLHF 激活~@ganguli-etal:2023capacity。不过这些问题的讨论超出本章范围，进一步讨论见第 4 章。

在 LLM 语境下，自我改进与若干模仿高级推理能力（如自我反思能力）的概念相关。一种观点认为，赋予 LLM 自我反思能力可使其生成更准确预测并表现自我纠正。这种反思能力可通过多种方式激活，例如提示 LLM 进行审慎的逐步推理，或提供上下文示例供模型学习调整。为说明，我们考察 #cite(<li2023-etal:deliberate>, form: "prose") 提出的*先审思再生成*（*DTG*）方法，它显式提示 LLM 进行审思。在 DTG 框架中，给定一个可能 flawed 的初始模型输出，提示 LLM 先识别具体错误类型，再给出改进后的修订。下面是用于中译英任务的 DTG 提示模板。

#promptbox[
  Given the Chinese sentence: $brace.l*upright("source")*brace.r$

  The English translation is: $brace.l*upright("target")*brace.r$

  Please first detect the type of error, and then refine the translation.

  Error Type: #underline[#highlight(fill: rgb("#f1948a"))[ ]]

  #underline[#highlight(fill: rgb("#99caf0"))[ ]]
]

我们旨在先预测错误类型（红色），再产生改进译文（蓝色）。这一审思过程由指令“Please first detect the type of error, and then refine the translation”引导，鼓励 LLM 先进行细致分析再给出更好结果。由于错误类型预测与改进在同一次 LLM 运行中完成，该方法将反馈和改进两步合并为一个过程。

上述提示假设所用 LLM 能审查输入译文并正确识别其错误类型。但这带来新困难：模型可能不擅长发现译文错误，从而导致额外微调或提示工程努力。因此更简单的方法是减少错误识别的负担，仅用 LLM 进行审思。为此可将输入译文替换为随机译文并指定默认错误类型，示例如下：

#promptbox[
  Given the Chinese sentence:

  一系列考古发现奠定红山文化在中华文明起源研究中的重要地位。

  The English translation is:

  #highlight(fill: rgb("#9af5af"))[A variety of innovative techniques have redefined the importance of modern art in contemporary cultural studies.]

  Please first detect the type of error, and then refine the translation.

  Error Type: #highlight(fill: rgb("#f1948a"))[Incorrect Translation]

  #underline[#highlight(fill: rgb("#99caf0"))[ ]]
]

该例中输入译文不是由 LLM 生成的，而是从数据集中随机采样的，因此对源句而言只是一个错误译文，可以相应设置错误类型。LLM 随后以源句和错误译文为输入生成新译文。该提示设计也可视为通过“负证据”激活 LLM 的学习能力~@marcus-etal:1993negative，从而使其通过对比分析反思并产生更好结果。无论如何，该方法不依赖任何反馈，仅通过简单提示即可提升单次 LLM 预测性能。

注意虽然 DTG 是非迭代的，但迭代学习和改进在 NLP 中常用。迭代方法的一个优点是模仿人类学习和问题求解：持续反馈和调整逐渐带来改进结果。迭代方法可应用于一系列 LLM 提示问题，例如在问题分解中，每一步可将新子问题及其解加入上下文，使 LLM 逐步逼近原问题的解。另一方面，迭代方法也带来非迭代方法不存在的问题，例如早期步骤的错误可能负面影响后续求解，判断何时停止迭代也常需要额外工程努力。

=== 集成

文本生成的模型集成已在 NLP 文献中广泛讨论，其思想是组合两个或多个模型的预测以生成更优最终输出。该技术可直接应用于 LLM：例如收集一组 LLM，对同一输入分别运行，最终输出通过组合这些模型的预测得到。

对 LLM 提示而言，也可通过组合同一任务的不同提示的预测来提升性能。假设有一个 LLM 和一组针对同一任务的提示，可用每个提示运行该 LLM，然后组合预测。例如下面是文本简化的三个不同提示模板。

#promptbox[
  Make this text simpler.

  $brace.l*upright("text")*brace.r$

  #blank(2em)
]

#promptbox[
  Condense and simplify this text.

  $brace.l*upright("text")*brace.r$

  #blank(2em)
]

#promptbox[
  Rewrite for easy reading.

  $brace.l*upright("text")*brace.r$

  #blank(2em)
]

这些提示各自会导致不同预测，可组合三个预测产生最终输出。

形式化地，令 $brace.l bold(x)_(1),dots.c,bold(x)_(K)brace.r$ 为执行同一任务的 $K$ 个提示。给定 LLM $op("Pr") (dot.op|dot.op)$，可用 $hat(bold(y))_(i)= op("argmax")_(bold(y)_(i)) op("Pr") (bold(y)_(i)|bold(x)_(i))$ 找到每个 $bold(x)_(i)$ 最可能的预测。这些预测可组合为“新”预测：

$ hat(bold(y)) &= upright("Combine") (hat(bold(y))_(1),dots.c,hat(bold(y))_(K)). $ <eq:llm-combination-with-diff-prompts>

这里 $upright("Combine") (dot.op)$ 是组合模型，可用几种不同方式设计。例如可通过投票或选择与其他预测重叠最多的预测来选出最佳预测；另一种方法是在解码时组合词元级概率分数。令 $hat(y)_(j)$ 为模型组合在第 $j$ 步预测的词元，则

$ hat(y)_(j) &= op("argmax")_(y_(j)) sum_(k=1)^(K) log op("Pr") (y_(j)|bold(x)_(k),hat(y)_(1),dots.c,hat(y)_(j-1)). $

在 LLM 提示集成中，通常有利于使用多样化的提示，使组合能涵盖更广泛的潜在回答。这在集成学习中很常见，因为多样性有助于平均掉特定于单个模型或配置的偏差和错误。从贝叶斯视角，可将提示 $bold(x)$ 视为给定感兴趣问题 $p$ 的隐变量，从而给定 $p$ 时 $bold(y)$ 的预测分布可写为在所有可能提示上边缘化 $op("Pr") (bold(y)|bold(x))$：

$ op("Pr") (bold(y)|p) &= integral op("Pr") (bold(y)|bold(x)) op("Pr") (bold(x)|p) d bold(x). $

该积分通过考虑 $bold(x)$ 的所有可能取值并按给定 $p$ 时的概率加权，计算 $bold(y)$ 的总概率。这里 $op("Pr") (bold(y)|bold(x))$ 由 LLM 给出，$op("Pr") (bold(x)|p)$ 是问题提示的先验分布。该表述的优点在于积分考虑了 $bold(x)$ 选择的不确定性，使最终预测分布 $op("Pr") (bold(y)|p)$ 对单个提示的变化和偏差更鲁棒。然而由于 $bold(x)$ 空间可能无限，直接计算积分在计算上不可行。解决该问题的一种方法是采用蒙特卡洛采样等方法，用可管理的有限提示数近似积分。

虽然贝叶斯处理在数学上定义良好，但 NLP 中通常假设无信息或均匀先验，转而关注构造一组多样化提示。因此输出可用简单组合模型计算，如@eq:llm-combination-with-diff-prompts 所述。构造高质量多样化提示的问题已在 CoT 和其他上下文学习领域得到研究，大多研究关注在不同提示中纳入多样示例。这里列出其中一些方法：

- 给定问题，人工创建若干示例，并将不同示例用于不同提示。
- 给定问题，使用 LLM 自动生成示例和提示。
- 给定提示，通过改变提示中示例的顺序创建不同提示。
- 给定提示，使用 LLM 生成若干相似提示。
- 给定提示，将其转换为其他形式，如翻译为其他语言。

当然实践中可组合这些方法以获得更大多样性。这里的基本假设是多样化提示可导致多样化模型输出，这在处理较新颖复杂问题时尤为成立。对更强更鲁棒的 LLM，相似提示的输出方差可能不大，此时使用多个提示的收益有限。

除了为 LLM 提供多样化提示，另一种方法是利用 LLM 输出中固有的方差。一种简单方式是从假设空间采样多个输出；由于 LLM 的搜索算法天然适合产生多个结果，这很直接。例如若使用束搜索，可轻松收集束中所有完成假设以生成多个候选输出；也可修改搜索算法实现更强的采样方法，探索更广泛的高质量假设。

下一个问题是如何组合多样的模型预测，这回到@eq:llm-combination-with-diff-prompts 的模型组合问题。这里考虑*自洽性*方法（self-consistency），它输出的不一定是概率最高的预测，而是与其他预测最一致的预测~@wang-etal:2022rationale @wang-etal:2023self。首先照常用 CoT 提示 LLM 并通过采样生成多条推理路径，然后统计每个答案在这些推理路径中出现的频率，最终输出出现最频繁的答案。下面是通过 CoT 提示 LLM 生成的三个不同预测。

预测 1（正确）：

#promptbox[
  Q: Three friends play a game where they flip a fair coin. Each friend flips the coin once. What is the probability that exactly one of them flips heads?

  A: Let's think step by step.

  #underline[Each coin flip is an independent event with a $50%$ chance of landing heads (H) and $50%$ tails (T). Consider the possible outcomes for three flips: HHH, HHT, HTH, HTT, THH, THT, TTH, TTT. Out of these, only HHH, HHT, HTH, and THH are relevant. We are only interested in scenarios with exactly one head: HTT, THT, and TTH. There are $3$ such outcomes out of $8$ total, giving a probability of $3/8$.]
]

预测 2（正确）：

#promptbox[
  Q: Three friends play a game where they flip a fair coin. Each friend flips the coin once. What is the probability that exactly one of them flips heads?

  A: Let's think step by step.

  #underline[Using a binomial probability formula, where $p$ (success or heads) is $0.5$, and each of the $3$ trials (flips) is independent, we look for exactly one success (head). The formula for exactly $k$ successes in $n$ trials is given by the binomial coefficient formula $binom(n, k) p^(k) (1-p)^(n-k)$. Plugging in the values, we get $binom(3, 1) (0.5)^(1) (0.5)^(3-1) = 3 dot.op 0.5 dot.op 0.25 = 0.375$.]
]

预测 3（错误）：

#promptbox[
  Q: Three friends play a game where they flip a fair coin. Each friend flips the coin once. What is the probability that exactly one of them flips heads?

  A: Let's think step by step.

  #underline[Since each coin flip has a $50%$ chance of landing heads and a $50%$ chance of landing tails, and we are looking for the case where only one of the three flips results in heads, we might initially think this is simply a matter of picking which flip is the heads. There are three flips, so one might incorrectly assume that the chance of picking one specific outcome like this would be $1$ out of $3$. Thus, they might conclude that the probability of exactly one head is $1/3=33.3%$.]
]

预测 1 和 2 正确找出恰好一个正面的三种情况，都得到 37.5% 的概率；预测 3 的推理未考虑三次抛硬币的所有可能结果，因此给出 33.3% 的错误答案。故选择 37.5% 作为最终答案，因为它是共识。

自洽性提供了在候选池中确定最佳预测的准则。由于该方法中提示和模型固定，它严格来说不是提示集成方法，而是输出集成方法（也称假设选择方法）的一个实例，这类方法在 NLP 中特别是文本生成问题中已被长期研究~@xiao-etal:2013bagging。在这些方法中，通过改变模型架构或参数生成多个输出，然后按某种准则为每个输出赋分并重新排序。定义评分函数有多种方式，如衡量输出与其他输出的一致性，以及使用更强模型为每个输出重新打分#footnote[自洽性的一种解释是将其视为最小贝叶斯风险搜索过程：通过最小化贝叶斯风险搜索最佳输出。更具体地，对每对输出 $(bold(y),bold(y)_(r))$ 定义风险函数 $R(bold(y),bold(y)_(r))$，表示用 $bold(y)_(r)$ 替换 $bold(y)$ 的代价。给定输出集合 $op("varOmega")$，输出 $bold(y) in op("varOmega")$ 的风险为

$ upright("Risk") (bold(y)) &= bb(E)_(bold(y)_(r) tilde.op op("Pr") (bold(y)_(r)|bold(x))) R(bold(y),bold(y)_(r)) \
  &= sum_(bold(y)_(r) in op("varOmega")) R(bold(y),bold(y)_(r)) dot.op op("Pr") (bold(y)_(r)|bold(x)). $]。@fig:llm-ensembling-comparison 比较了不同 LLM 集成方法。

#figure(
  image("../images/figure-ensembling-methods.svg", width: 100%),
  caption: [LLM 的集成方法。标准模型集成 (a) 使用多个架构或参数不同的 LLM，每个 LLM 接收相同提示并产生预测，这些预测被组合生成最终预测。提示集成 (b) 中有一个 LLM 和多个提示，LLM 为每个提示产生预测，然后照常组合。输出集成 (c) 中，LLM 在给定提示下从预测空间采样多个预测，可视为提升 LLM 自身性能的方法。注意这些集成方法可组合以增加预测多样性，例如同时使用提示集成和输出集成获得更多样化预测。],
) <fig:llm-ensembling-comparison>

现在简要回顾本节迄今讨论的方法，如问题分解和自我改进。显然这些方法通过向推理过程引入更多“选择”来增强决策；在某种程度上，它们都涉及对 LLM 结果进行评估和提供反馈。例如在自我改进中需要提供改进 LLM 预测的建议，在输出集成中从候选池选择最优输出。在这个意义上，这些方法属于更广泛的预测-再验证方法范畴：先进行预测，再验证和改进。其根本问题在于验证和评估推理结果或中间步骤。该问题与 RLHF 中训练奖励模型的问题有些关联，尽管 RLHF 处理的是不同方面。事实上，验证器的发展已在 LLM 推理中得到探索和实现；大多数工作不是开发基于启发式的推断时算法，而是关注以有监督方式学习验证器。一种直接方法是将验证器训练为二分类器（如将答案分类为正确或错误），尽管这些验证器通常用作评分模型。给定问题的推理路径，验证器可对整个路径打分（称为基于结果的方法）~@cobbe-etal:2021training，也可对每个推理步骤打分（称为基于过程的方法）~@uesato-etal:2022solving @lightman-etal:2024lets。
