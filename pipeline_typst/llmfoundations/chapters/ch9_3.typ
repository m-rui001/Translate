#import "../template.typ": *

=== RAG 与工具使用 <sec:rag-and-tool-use>

当标准 LLM 缺乏足够的事实准确性或无法访问最新知识时，通常采用 RAG。通过利用外部数据库和文档，RAG 能显著提高回答的上下文相关性和事实依据。该方法在需要高事实准确性和最新信息的场景中尤其有用，如复杂问答。

虽然前面章节已介绍 RAG，为完整起见这里简要概述其核心步骤：

- 准备一个文本集合作为外部知识源。
- 为给定查询检索相关文本。
- 将检索到的文本和查询一起输入 LLM，提示其产生最终预测。

步骤 1 和 2 可使用外部信息检索系统实现。例如可将文本集合存储在向量数据库中，然后使用基于向量的搜索技术检索相关文本。由于信息检索不是本章重点，假设这类系统可直接获得并使用。

这里展示如何提示 LLM 利用检索到的文本。为说明，考虑用 LLM 回答如下问题的例子：

#align(center)[
  _Where will the 2028 Olympics be held?_
]

我们可以简单地将该问题输入在线搜索引擎，它会返回在互联网上找到的相关文本片段，例如：

（维基百科）

_The 2028 Summer Olympics, officially the Games of the XXXIV Olympiad and commonly known as Los Angeles 2028 or LA28, is an upcoming international multi-sport event scheduled to take place from July 14-30, 2028, in the United States. ..._

（The Sporting News）

_In 2028, Los Angeles will become the third city, following London and Paris respectively, to host three Olympics after hosting the Summer Games in 1932 and 1984. It will also be the first time the United States has hosted an Olympic Games since the 2002 Winter Games in Salt Lake City. ..._

...

我们可以将这些检索到的文本作为额外上下文，提示 LLM 基于这些文本生成回答。下面是 RAG 提示示例。

#promptbox[
  Your task is to answer the following question. To help you with this, relevant texts are provided. Please base your answer on these texts.

  Question:

  Where will the 2028 Olympics be held?

  Relevant Text 1:

  The 2028 Summer Olympics, officially the Games of the XXXIV Olympiad and commonly known as Los Angeles 2028 or LA28 ...

  Relevant Text 2:

  In 2028, Los Angeles will become the third city, following London and Paris respectively, to host three Olympics after ...

  ...

  #underline[The 2028 Olympics will be held in Los Angeles.]
]

该提示假设提供的文本与问题相关，并期望 LLM 使用这些文本生成忠实回答。然而信息检索系统有时可能提供无关或错误文本，导致 LLM 给出错误答案。解决该问题的一种直接方式是提升信息检索系统的准确性；但正如大多数 AI 系统，错误仍可能发生。因此还需要增强 LLM 的鲁棒性，使其即使输入不准确也能做出合理预测。下面是一个新提示，使 LLM 更忠实于事实，并允许在提供信息不准确时选择不回答：

#promptbox[
  Your task is to answer the following question. To help you with this, relevant texts are provided. Please base your answer on these texts.

  #highlight(fill: rgb("#9af5af"))[Please note that your answers need to be as accurate as possible and faithful to the facts. If the information provided is insufficient for an accurate response, you may simply output "No answer!".]

  Question:

  Where will the 2028 Olympics be held?

  Relevant Text 1:

  The 2024 Summer Olympics, officially the Games of the XXXIII Olympiad and branded as Paris 2024, were an international multi-sport event ...

  ...

  #underline[#highlight(fill: rgb("#9af5af"))[No answer!]]
]

该例中 LLM 因提供的信息不足且与问题无关而拒绝回答。

RAG 和微调都是使用任务特定数据适配 LLM 的常见方法。标准 RAG 无需训练，可直接应用于 LLM；为进一步改进 RAG，也可微调 LLM，但这需要一定训练投入。例如可用人工标注数据微调 LLM，监督其学习拒绝回答。注意虽然上述示例看似简单，RAG 并不简单：从提示工程角度看，不同用例可能需要不同提示，尽管更广泛的目标是开发跨任务泛化的提示策略。许多情况下需要控制依赖检索上下文进行预测的程度：有时 LLM 必须严格基于提供的文本生成回答，另一些时候若提供的文本不足，则可能需要利用自身已有知识生成回答。RAG 的许多方面（如检索系统的改进）无法在本章涵盖，感兴趣的读者可参考 RAG 技术综述~@li-etal:2022survey @gao-etal:2023retrieval。

这里讨论 RAG 的一个原因是它可宽泛地视为一般问题分解框架的实例（见第 @sec:problem-decomposition 节）。RAG 将问题求解分为两步：第一步从各种知识源为给定查询收集相关支持信息；第二步基于收集的信息用 LLM 生成回答。若进一步扩展问题分解概念，会发现许多需要使用外部系统或工具的任务都可用类似方式处理，工具使用就是一个例子。在许多应用中，LLM 需借助外部数据库、API 甚至仿真工具来生成准确回答。例如 LLM 可访问金融市场实时数据以提供金融信息，或访问医学知识库提供个性化医学信息。这种集成通过允许 LLM 与外部系统交互（在某些情境下影响或控制外部系统）扩展了其能力，因此 LLM 可作为简单的自主智能体而非仅仅是文本生成器~@franklin-and-graesser:1996agent。

工具使用是一个广泛研究领域，这里将讨论范围缩小到可通过调用外部 API 解决部分子问题的任务~@parisi-etal:2022talm @gao-etal:2023pal。再次考虑让 LLM 回答“Where will the 2028 Olympics be held?”的例子。假设 LLM 可访问网页搜索工具，则可如下提示 LLM 使用网页搜索回答：

#promptbox[
  Your task is to answer the following question. You may use external tools, such as web search, to assist you.

  Question:

  Where will the 2028 Olympics be held?

  #underline[The information regarding this question is given as follows:]

  #underline[#highlight(fill: rgb("#9af5af"))[`{tool: web-search, query: "2028 Olympics"}`]]

  #underline[So the answer is: Los Angeles]
]

这里 `{tool: web-search, query: "2028 Olympics"}` 表示使用查询“2028 Olympics”向网页搜索系统发出请求。生成的工具命令被外部系统截获，执行相应工具并将返回结果追加到上下文；更新后的上下文随后反馈给 LLM 进行后续预测，于是模型可利用检索到的信息生成正确答案。

考虑另一个让 LLM 求解数学问题的例子。

#promptbox[
  Problem:

  A swimming pool needs to be filled with water. The pool measures 10 meters in length, 4 meters in width, and 2 meters in depth. Calculate the volume of the pool in cubic meters and then determine how many liters of water are needed to fill it (considering 1 cubic meter equals 1000 liters).

  Solution:

  #underline[To solve this problem, the LLM needs to first calculate the volume of the pool by using the formula for the volume of a rectangular prism: $"Length" times "Width" times "Depth".$ Therefore, the volume is $10 thin "m" times 4 thin "m" times 2 thin "m" =$ #highlight(fill: rgb("#9af5af"))[`{tool: calculator, expression: 10 * 4 * 2}`] $"m"^(3)$. Next, to find out how many liters of water are needed, the LLM multiplies the volume in cubic meters by 1000 (since 1 cubic meter equals 1000 liters). Thus, #highlight(fill: rgb("#9af5af"))[$80$] $times 1000 =$ #highlight(fill: rgb("#99caf0"))[`{tool: calculator, expression: 80*1000}`] $thin "liters".$]
]

这里字符串 `{tool: calculator, expression: 10 * 4 * 2}` 触发调用数学解释器计算表达式结果。注意结果（即 80）将替换 `{tool: calculator, expression: 10 * 4 * 2}`，并可在后续词元预测中被引用。例如在问题求解的最后一步，使用 80 而非 `{tool: calculator, expression: 10 * 4 * 2}`。

这里工具使用示例与前面讨论的 RAG 示例的一个关键区别在于：工具使用中可在推断期间调用外部函数；而在 RAG 中，检索到的文本在预测过程开始前就已提供。不过从语言建模角度看，二者相似：在生成最终结果前，我们通过人工或自动方式使用外部工具获取充分相关上下文。高层次解释是它们都依赖一个“智能体”，该智能体决定在何处以及如何调用外部函数以生成预测所需上下文。

工具使用的一个问题是原始 LLM 未经训练来生成必要的工具使用标记，因此需要微调 LLM 使其适应该类任务~@schick-etal:2024toolformer。由于本章关注提示，不展开该微调过程细节。简单来说，首先需要标注数据：对每个微调示例，将输出中需要使用外部工具的部分替换为预定义命令或标记；然后像往常一样用这些标注数据微调 LLM 参数。由此 LLM 获得生成调用外部工具命令的能力；推断时可执行模型输出中的工具使用命令，从外部工具获得帮助。

== 学习提示

本章到目前为止考虑了几种基本提示策略及其各种改进，但讨论的所有提示都是人工设计的，这带来若干问题。第一，设计高质量提示很困难，常需大量实验来识别有效提示；不同 LLM 对提示风格的敏感性可能不同，开发跨模型泛化良好的提示可能耗费大量资源。第二，人工提示设计高度依赖人类专业知识，可能限制方法多样性，并忽略对人类不明显但潜在有效的提示。第三，人创建的提示可能复杂冗长，导致 LLM 输入更长、计算成本更高。

本节讨论自动提示技术，旨在自动创建、优化和表示提示，使下游任务能更有效、高效地解决。这里特别考虑三个问题：

- 如何自动化设计和优化 LLM 提示的过程？
- 除纯文本字符串外是否还有提示的其他表示，如何学习这些表示？
- 如何使提示更简洁紧凑，从而降低其复杂度和长度？

注意可以在许多设置下研究这些问题：提示可针对特定 LLM 优化，也可设计为跨不同 LLM 泛化；不同设置会导致不同方法和应用场景，但方法之间可能在某些方面重叠。下面讨论将涵盖几种不同场景并讨论各种方法之间的联系。

=== 提示优化

由于提示设计费力，人们希望用机器学习模型为特定任务发现最优提示（称为*自动提示设计*或*提示优化*）。该方法可宽泛地视为*自动机器学习*（*AutoML*）的实例，AutoML 旨在减少或消除专家手动设计机器学习模型的需求。这里关注提示设计，而提示本身是离散结构，因此提示优化类似于机器学习中对离散模型架构的搜索。一个密切相关的领域是*神经架构搜索*（*NAS*），它通过探索可能神经网络空间来识别最优网络~@zoph-and-Le:2016neural @elsken-etal:2019nas。若将提示优化视为搜索过程，可描述包含以下组件的一般提示优化框架：

- *提示搜索空间*。定义算法可探索的所有可能提示。例如可编辑一些种子提示生成一组多样化候选提示。
- *性能估计*。选定提示后需评估，例如一种直接方式是将其输入 LLM 并在验证集上衡量性能。
- *搜索策略*。搜索过程通常与许多 AI 系统相同：每一步系统探索搜索空间中一组有希望的提示并评估，随着探索更多提示持续进行，搜索结果是停止前观察到的最佳性能提示。

这是一个非常通用的框架，不同提示优化系统可在各组件设计上不同。一种广泛使用的方法是以 LLM 为基础开发这些组件：初始提供若干提示，然后迭代以下过程直到满足停止准则：1) 在验证集上评估提示；2) 仅保留最有希望的提示维护候选池；3) 利用 LLM 从候选池推断相似提示以创建新提示。该方法的一个好处是可使用现成 LLM 执行上述任务，无需大量系统开发；为此可提示或微调 LLM 使其适应这些任务。这里考虑 #cite(<zhou-etal:2023large>, form: "prose") 的方法说明基于 LLM 的提示优化，包含以下步骤：

- *初始化*。令 $C$ 表示待探索的候选提示池。第一步向 $C$ 加入初始提示。这有几种方式：一种简单方法是针对给定任务人工创建提示，但许多情况下人类对如何编写有效提示知识有限，开发提示困难，此时希望用 LLM 生成提示。例如可直接向 LLM 提供任务描述，指示其编写提示：

#promptbox[
  You are given a task to complete using LLMs. Please write a prompt to guide the LLMs.

  $brace.l*upright("task-description")*brace.r$

  #blank(2em)
]

该方法直接，但仍需人工提供任务描述。另一种方法是给定任务的输入输出示例，用 LLM 生成提示。下面是一个提示模板。

#promptbox[
  You are provided with several input-output pairs for a task. Please write an instruction for performing this task.

  Input: $brace.l*upright("input") 1*brace.r$ Output: $brace.l*upright("output") 1*brace.r$

  Input: $brace.l*upright("input") 2*brace.r$ Output: $brace.l*upright("output") 2*brace.r$

  ...

  #blank(2em)
]

通过这种方式，LLM 可从提供的输入输出推断任务的相应指令。
- *评估*。得到候选池 $C$ 后需评估其中提示。一种方法是将每个提示输入 LLM，并在下游任务上评估结果；例如可用预定义指标评估给定输入时 LLM 的输出，或用输出的对数似然衡量提示质量。
- *剪枝*。若 $C$ 包含大量提示，合理的做法是剪去其中无希望的提示，减少后续步骤计算负担。这是标准剪枝问题：给定每个提示的评估分数，一种简单方法是只保留一定比例的提示，丢弃其余。
- *扩展*。扩展是搜索算法中用于探索搜索空间不同状态的关键操作，这里可定义为函数

$ C' &= upright("Expand") (C, f), $

其中 $C'$ 是使用模型 $f$ 从 $C$ 生成的新提示集合。若将 $f$ 视为 LLM，可通过指示 $f$ 基于 $C$ 生成新的相关提示来执行扩展：

#promptbox[
  Below is a prompt for an LLM. Please provide some new prompts to perform the same task.

  Input: $brace.l*upright("prompt")*brace.r$

  #blank(2em)
]

然后用 $C'$ 替换 $C$。评估、剪枝和扩展步骤可重复进行，从而逐渐探索更广泛的提示。

提示优化中扩展步骤起关键作用，因为它定义了如何探索搜索空间，而目标是以最小努力找到最优结果。对该步骤的一种改进是将问题视为改写任务：一种简单方法是应用现成改写系统（基于 LLM 或其他模型），将输入提示转换为语义等价形式~@jiang-etal:2020can；也可以为每个词元定义特定编辑操作（如插入和修改），通过应用这些操作将给定提示编辑为新提示~@prasad-etal:2023grips。此外，可应用进一步评估和剪枝过滤低质量提示。除将提示生成表述为改写问题外，还可在扩展时通过从反馈中学习提升提示质量~@pryzant-etal:2023automatic，这与第 @sec:self-refinement 节讨论的自我改进问题有些相关：可用 LLM 对输入提示生成反馈，并据此修订提示；该反馈-修订循环可重复多次，直到结果收敛或达到期望效果。

提示优化的另一种方法是应用经典优化技术。例如可将问题表述为进化计算问题，其中提示作为候选，随优化进展逐代进化~@guo-etal:2024connecting。由于相关领域已开发许多强大优化算法，它们可直接应用于该问题。

实践中我们可能倾向使用现有 LLM API 实现上述步骤，但这种方法高度依赖 LLM 的推断和上下文学习能力。如果这些 LLM 不够强且缺乏对任务的适配，可能在搜索中引入错误，例如在扩展时生成错误提示。此时更可取的做法是训练更适合任务的模型。该研究方向的一种方法采用强化学习，强化学习已广泛用于解决离散决策和优化问题。例如 #cite(<deng-etal:2022rlprompt>, form: "prose") 通过将基于 FFN 的适配器集成到 LLM 中开发了提示生成器：提示生成器作为典型策略网络训练，但只更新适配器参数，模型其余参数保持不变；训练时通过用另一个 LLM 测试生成的提示获得奖励，类似上述评估方法；训练完成后，用提示生成器生成新提示。

注意这里将提示简单视为词元序列，提示优化输出也是这样的序列。但严格来说，提示常包含多个组件，如指令、示例和用户输入。虽然所讨论方法大多是通用的，提示优化中大量工作关注为提示学习更好的指令，目标是根据给定任务生成有效指导 LLM 的指令。当然，提示优化概念也可扩展到学习提示的其他部分，例如在 CoT 中学习选择或生成示例已有大量研究兴趣~@liu-etal:2022makes @rubin-etal:2022learning @zhang-etal:2023automatic。学习指令与学习示例的一个区别是：用 LLM 生成高质量示例相对容易，学习示例通常关注如何从候选池采样合适示例；而学习指令的困难部分在于预训练 LLM 不适合预测指令质量，且在下游任务上测试这些指令计算开销大，这使优化方法应用成本高，探索多样化指令面临重大挑战。

=== 软提示

虽然人工或自动开发自然语言提示是直接且广泛应用的方法，但它存在一些问题。一个问题是自然语言提示可能复杂冗长，导致 LLM 处理时计算负担显著。在许多应用中，用户可能需要反复执行同一任务，将相同长提示多次输入 LLM 显然低效。另一个问题是，尽管提示通常表示为离散词元序列（称为*硬提示*）作为常规 LLM 输入，但 LLM 将其编码为连续向量，这引出是否存在更紧凑高效提示表示方式的问题。

本小节介绍*软提示*概念，可视为提示的隐含分布式表示。提示 LLM 时，我们关心向模型传达任务或问题以引出期望回答。可将硬提示定义为用户直接输入 LLM 以引导回答的显式预定义文本序列；相反，软提示可视为在 LLM 连续隐藏空间中表示的隐式、可适配提示模式。硬提示用自然语言表达且应对人类可理解，而软提示以对模型更易理解而非对人类更直观的格式编码。为说明，考虑一个简单提示：

#promptbox[
  Translate the sentence into Chinese.

  Consider it done!

  #blank(2em)
]

这里指令“Translate the sentence into Chinese”可视为硬提示，记为词元序列 $c_(1) dots.c c_(5)$。将这些词元输入 LLM 后，它们被转换为实值向量序列 $bold(h)_(1) dots.c bold(h)_(5)$，每个对应一个词元。可将 $bold(h)_(1) dots.c bold(h)_(5)$ 视为软提示的直观示意，如@fig:hard-and-soft-prompt-examples 所示。

#figure(
  image("../images/figure-hard-prompt-and-soft-prompt.svg", width: 100%),
  caption: [硬提示与软提示示意图。硬提示是我们输入 LLM 用于执行任务的指令；LLM 照常编码该指令，对应指令的中间表示可视为某种软提示。],
) <fig:hard-and-soft-prompt-examples>

虽然上述例子表明软提示可由硬提示变换生成，但二者之间不一定存在直接对应关系。事实上，甚至无需用有意义文本解释软提示：软提示表示为 LLM 隐藏空间中的连续向量，可作为可学习参数直接优化。这种处理使我们能探索超越文本的提示方法。另一个好处是软提示为编码如何引导 LLM 生成特定输出提供稠密可学习表示，这些表示的训练和应用所需计算成本远低于处理长硬提示。在重复使用同一提示的 LLM 推断应用中，该方法具有很大实用价值。

==== 使 LLM 适配简化提示

使 LLM 适配特定任务的一种明显方式是简单用标注数据微调模型。这导致多种 LLM 对齐方法，如有监督微调，通过将对给定提示的回答与监督信号对齐来更新模型参数。微调后的 LLM 将任务相关信息嵌入模型参数，因此面对与微调中相似的提示时能正确回应。

若进一步推进这一思想，可期望 LLM 在微调期间尽可能吸收任务提示知识。于是提示信息部分被模型参数捕获，微调后的 LLM 可用更少提示执行任务。这里考虑一种简单提示形式，只包含指令（记为 $bold(c)$）和用户输入（记为 $bold(z)$），提示可表示为如下元组：

$ bold(x) &= (bold(c), bold(z)). $

给定一组提示-回答对 $cal(D)=brace.l (bold(x),bold(y))brace.r$，微调目标是最小化该集合上的总损失。一种流行方法是最小化负对数似然（即最大化对数似然）：

$ hat(theta) &= op("argmax")_(theta) sum_((bold(x),bold(y)) in cal(D)) log op("Pr")_(theta) (bold(y)|bold(x)) \
  &= op("argmax")_(theta) sum_((bold(x),bold(y)) in cal(D)) log op("Pr")_(theta) (bold(y)|bold(c), bold(z)), $

其中 $op("Pr")_(theta) (dot.op|dot.op)$ 是参数为 $theta$ 的 LLM 预测的概率#footnote[实践中用预训练得到的参数初始化 $theta$，然后适度调整 $theta$，确保微调后结果不会过度偏离预训练结果。]。

一般而言，每个微调示例中的指令应遵循提示设计准则，例如好指令应尽可能清晰并详细描述任务。但上述方程描述的方法并未将指令限制为特定形式，这种灵活性允许我们以任意方式指示 LLM。考虑一个打算让 LLM 将英文句子翻译为中文的例子。当然，如本章前面所述，可以用指令

#h(4em) _Translate the following sentence from English to Chinese._

提示 LLM。若希望指令更简单，可改写为更简形式

#h(4em) _Translate this into Chinese._

甚至可将指令定义为单个短语

#h(4em) _Translate!_

通过微调，可使 LLM 遵循其中任意指令。从高效提示角度看，简化提示中指令具有计算优势：例如可用“Translate!”这样的简单指令执行通常需要复杂详细指令的任务，使推断时后续提示容易得多。另一方面，用过简指令微调 LLM 可能损害模型泛化：简化指令可能导致信息损失，使 LLM 更易过拟合微调数据，无法泛化到这些指令之外。当微调中同时包含复杂和简化指令时该问题更明显，因为可用标注数据常不足以覆盖广泛的指令变体。

使 LLM 适配简化指令的另一种方式是通过知识蒸馏。以上下文蒸馏（context distillation）方法为例~@snell-etal:2022learning，其目标是学习一个学生模型，使其能利用训练良好的指令跟随教师模型的简化指令。@fig:context-distillation 展示了该方法。教师模型用标准微调流程构建：先收集一定量包含指令、用户输入和正确回答的数据，然后用该数据集继续训练预训练模型。构建学生模型时需构造新数据集 $cal(D)'$，每个样本是由指令、对应简化指令和用户输入组成的元组，记为 $bold(x)' = (bold(c), bold(c)', bold(z))$。知识蒸馏通过最小化定义在教师和学生模型输出上的损失函数实现：

$ hat(theta) &= op("argmin")_(theta) sum_(bold(x)' in cal(D)') op("Loss") (op("Pr")^(t) (dot.op|dot.op), op("Pr")_(theta)^(s) (dot.op|dot.op), bold(x)'), $

#figure(
  image("../images/figure-contex-distillation.svg", width: 100%),
  caption: [上下文蒸馏示意图~@snell-etal:2022learning。教师模型是标准 LLM，将上下文和用户输入都作为模型输入并产生预测作为模型输出。然后简化上下文（如简化提示中的指令），用学生模型基于简化上下文和用户输入进行预测；通过最小化两模型预测之间的损失训练学生模型。],
) <fig:context-distillation>

其中 $op("Pr")^(t) (dot.op|dot.op)$ 表示预训练教师模型，$op("Pr")_(theta)^(s) (dot.op|dot.op)$ 表示参数为 $theta$ 的学生模型。为记号简洁，将 $op("Loss") (op("Pr")^(t) (dot.op|dot.op), op("Pr")_(theta)^(s) (dot.op|dot.op), bold(x)')$ 简写为 $op("Loss")$。常用损失是序列级损失，基本形式为

$ op("Loss") &= -sum_(bold(y)) op("Pr")^(t) (bold(y)|bold(c),bold(z)) log op("Pr")_(theta)^(s) (bold(y)|bold(c)',bold(z)). $

但该函数计算上不可行，因为需要对指数级大量可能输出序列求和。该方法的一个变体是用教师模型生成的输出来训练学生模型：对每个样本，用教师模型产生输出 $hat(bold(y)) = op("argmax")_(bold(y)) log op("Pr")^(t) (bold(y)|bold(c),bold(z))$，将 $hat(bold(y))$ 作为学习目标，损失函数为

$ op("Loss") &= -log op("Pr")_(theta)^(s) (hat(bold(y))|bold(c)', bold(z)). $ <eq:context-distillation-simple>

或者可以最小化两个模型生成的概率分布之间的距离~@askell-etal:2021general，例如将损失定义为两个输出分布的 KL 散度：

$ op("Loss") &= upright("D")_(upright("KL")) (upright("P")^(t) thin||thin upright("P")_(theta)^(s)), $ <eq:context-distillation-kl>

其中

$ upright("P")^(t) &= op("Pr")^(t) (dot.op|bold(c),bold(z)), \
  upright("P")^(s)_(theta) &= op("Pr")_(theta)^(s) (dot.op|bold(c)', bold(z)). $

通过微调或蒸馏简化提示不一定产生传统意义上的显式软提示，但这些方法有共同直觉：任务特定的提示行为可逐渐被吸收到模型内部紧凑的连续表示中。

虽然这里只将知识蒸馏限制在指令上，但讨论的方法是通用的。通过从教师模型输出中学习，提示中的知识可蒸馏到学生模型参数中，因此蒸馏后的模型可视为在参数中隐式编码了任务特定提示行为。该方法可应用于提示学习中的许多其他问题，例如压缩长上下文以及学习作为 LLM 特定组件的软提示。

==== 学习软提示以实现参数高效微调

全量微调更新所有模型参数，是将 LLM 适配到下游任务的常用方法。虽然微调计算开销远低于预训练，但实际应用成本仍高。该问题推动参数高效微调方法的发展，目标是尽量减少需要更新的参数数量。

一种称为*前缀微调*（prefix fine-tuning）的方法在每个 Transformer 层输入前添加一串可训练向量（前缀）~@li-liang:2021prefix。这些前缀可视为软提示，作为额外上下文引导模型在特定任务下的行为。微调期间只需学习前缀以嵌入任务特定知识，因此该方法高效，因为它只修改模型一小部分而非调整全部参数。

具体地，令深度 $l$ 层的输入为 $bold(H)^(l) = bold(h)_(0)^(l) bold(h)_(1)^(l) dots.c bold(h)_(m)^(l)$，该层输出可表示为

$ bold(H)^(l+1) &= upright("Layer") (bold(H)^(l)). $

在前缀微调中，我们在序列 $bold(h)_(0)^(l) bold(h)_(1)^(l) dots.c bold(h)_(m)^(l)$ 开头添加若干向量，记为 $bold(p)_(0)^(l) bold(p)_(1)^(l) dots.c bold(p)_(n)^(l)$。因此 $bold(H)^(l)$ 可写为

$ bold(H)^(l) = underbrace(bold(p)_(0)^(l) bold(p)_(1)^(l) dots.c bold(p)_(n)^(l), "可训练") underbrace(bold(h)_(0)^(l) bold(h)_(1)^(l) dots.c bold(h)_(m)^(l), "前一层输出"). $ <eq:prefix-finetuning-layer-input>

只保留最后 $m+1$ 个表示作为传递给下一层的隐藏状态：

$ overline(bold(H))^(l+1) &= upright("Layer") (bold(H)^(l))[-m-1:] \
  &= bold(h)_(0)^(l+1)bold(h)_(1)^(l+1)dots.c bold(h)_(m)^(l+1), $

其中 $[-m-1:]$ 表示提取序列最后 $m+1$ 个元素的切片操作。给定 $overline(bold(H))^(l+1)$，下一层的输入可用与@eq:prefix-finetuning-layer-input 相同的形式表示：

$ bold(H)^(l+1) &= bold(p)_(0)^(l+1) bold(p)_(1)^(l+1) dots.c bold(p)_(n)^(l+1) overline(bold(H))^(l+1) \
  &= bold(p)_(0)^(l+1) bold(p)_(1)^(l+1) dots.c bold(p)_(n)^(l+1) bold(h)_(0)^(l+1)bold(h)_(1)^(l+1)dots.c bold(h)_(m)^(l+1). $

这里每个 $bold(p)_(i) in bb(R)^(d)$ 可视为可学习参数。训练期间照常训练 $bold(p)_(0)^(l) bold(p)_(1)^(l) dots.c bold(p)_(n)^(l)$，原 Transformer 模型参数保持固定。

@fig:prefix-finetuning 展示了前缀微调用于翻译任务的示意。这里只有前缀向量 $bold(p)_(0)^(l)$ 和 $bold(p)_(1)^(l)$ 通过从输出层（即中文译文）反向传播的梯度更新；通过为翻译任务调整这些向量，模型相应适配。这使 $bold(p)_(0)^(l)$ 和 $bold(p)_(1)^(l)$ 充当提示，无需“Translate the following sentence from English to Chinese”这样的显式输入提示即可激活 LLM 执行任务。测试时将优化后的 $bold(p)_(0)^(l)$ 和 $bold(p)_(1)^(l)$ 前置到层中，LLM 便会翻译输入句子。注意前缀微调引入额外 $L times n times d$ 个参数，其中 $L$ 为层数，$n$ 为前缀数，$d$ 为每个前缀维度；该数量相比 LLM 总参数量小得多，使微调过程非常高效。

#figure(
  image("../images/figure-prefix-finetuning.svg", width: 100%),
  caption: [前缀微调用于翻译任务示意图（Look out! $arrow.r$ 小心！）。对每一层，在开头添加两个前缀 $bold(p)_(0)^(l)$ 和 $bold(p)_(1)^(l)$。训练 LLM 最小化给定输入下预测的损失，此过程中仅优化前缀，其余参数保持固定，因此模型仅用少量可训练参数即可适配任务。推断时，LLM 配合优化后的前缀工作，无需显式硬提示即可执行任务。],
) <fig:prefix-finetuning>

虽然前缀微调简单，但仍需修改 LLM。相反，将软提示与 LLM 分离可保留原始模型架构，使其在不同任务部署时更高效而无需调整核心模型。一种方法是提示微调（prompt tuning）~@lester-etal:2021power。与前缀微调类似，提示微调引入可训练向量，通过调整这些向量使 LLM 适配给定任务；区别在于提示微调只修改嵌入层。

回顾在 LLM 中每个输入词元 $z_(i)$ 由嵌入 $bold(e)_(i)$ 表示。这些嵌入通常由词元嵌入模型学习，然后作为 LLM 的真实输入，替代符号表示的词元。在提示微调中，在词元嵌入序列开头加入若干伪嵌入 $bold(p)_(0) dots.c bold(p)_(n)$，因此 LLM 的实际输入可表示为

$ underbrace(bold(p)_(0) bold(p)_(1) dots.c bold(p)_(n), "可训练") underbrace(bold(e)_(0) bold(e)_(1) dots.c bold(e)_(m), "词元嵌入"). $

注意伪嵌入无需对应自然语言中的任何词元，而可视为用于调节 LLM 的“软提示嵌入”。通过在任务特定数据上训练软提示嵌入，它们学习与词元嵌入 $bold(e)_(0) dots.c bold(e)_(m)$ 自适应交互并引导 LLM 行为。由于提示微调不改变预训练 LLM 的底层参数，它被视为一种轻量高效的微调方法，在提升任务特定性能的同时保持泛化能力。@fig:prefix-prompt-tuning 展示了提示微调示意。

#figure(
  image("../images/figure-prompt-tuning.svg", width: 100%),
  caption: [提示微调用于翻译任务示意图（Look out! $arrow.r$ 小心！）。软提示不是固定文本提示，而是添加在嵌入序列开头的可学习嵌入；微调期间仅优化这些提示嵌入，从而高效使 LLM 适配给定任务。优化后，提示嵌入用于在新数据到来时指示 LLM 执行任务。],
) <fig:prefix-prompt-tuning>

由于 $bold(p)_(0) bold(p)_(1) dots.c bold(p)_(n)$ 本身是一个序列，可用序列模型更好地表示它，例如用 Transformer 模型编码该序列，所得表示再作为 LLM 输入，即开发一个额外模型来编码软提示。改进提示的另一种方式是将软提示与硬提示结合，利用两类提示优势~@liu-etal:2023gpt：在嵌入序列中安排或穿插这些提示，可得到不同提示模式。@fig:prompt-pattern-soft-and-hard-prompts 展示了一种结合软硬提示的简单模式。

#figure(
  image("../images/figure-prompt-pattern-soft-and-hard-prompts.svg", width: 100%),
  caption: [结合软提示、硬提示与用户输入的提示模式。这里 $c_(0) dots.c c_(m')$ 表示硬提示，$bold(q)_(0) dots.c bold(q)_(m')$ 表示对应嵌入序列。],
) <fig:prompt-pattern-soft-and-hard-prompts>

这里考虑了在 LLM 中插入软提示的方法，但略去训练这些软提示的细节，假设读者熟悉标准有监督学习过程，即最大化给定模型输入时正确模型输出的似然。事实上，学习软提示可与 LLM 微调的许多问题联系起来。例如若将其视为上下文压缩问题，可应用前述知识蒸馏方法：在 #cite(<mu-etal:2024learning>, form: "prose") 的工作中，提示被压缩并表示为若干伪词元，追加到每个输入序列；这些伪词元的嵌入经过优化以模仿标准提示模型的预测，即将提示知识从教师模型蒸馏到伪词元中。

广义而言，许多参数高效微调方法都可视为学习某种软提示~@lialin-etal:2023scaling。当我们为某任务微调 LLM 的一部分时，该过程实质上可看作将任务相关提示信息注入模型的该特定部分。另一种广泛使用的参数高效微调方法是在现有模型层之间加入适配器层，从而只微调特定任务的适配器层而不改变底层架构或重新训练整个模型。在这个意义上，适配器层可视为编码提示和任务相关信息并与原 LLM 交互以帮助其适配的软提示。综上，@fig:comparison-of-soft-prompts-in-llms 比较了在 LLM 中使用软提示的不同方法。

#figure(
  image("../images/figure-soft-prompts-in-llms.svg", width: 100%),
  caption: [在 LLM 中使用软提示的示意图。蓝色表示可调软提示，灰色表示微调期间参数固定的组件。子图 (a) 中软提示是追加到 LLM 每一层的前缀；子图 (b) 中软提示用作 LLM 输入嵌入；子图 (c) 和 (d) 中软提示被宽泛视为为任务适配而微调的模型组件。],
) <fig:comparison-of-soft-prompts-in-llms>

==== 通过压缩学习软提示

学习软提示的另一种方法是将问题表述为压缩问题。一个简单例子是考虑用连续表示近似长上下文~@wingate-etal:2022prompt。假设有用户输入 $bold(z)$ 及其上下文 $bold(c)$（如长指令和示例），现在想学习上下文的压缩表示 $sigma$，使得在 $bold(z)$ 与 $sigma$ 条件下的预测尽可能接近在 $bold(z)$ 与 $bold(c)$ 条件下的预测。该目标可宽松表述为

$ hat(sigma) &= op("argmin")_(sigma) s(hat(bold(y)),hat(bold(y))_(sigma)), $

其中 $hat(bold(y)) = op("argmax")_(bold(y)) op("Pr") (bold(y)|bold(c),bold(z))$ 和 $hat(bold(y))_(sigma) = op("argmax")_(bold(y)) op("Pr") (bold(y)|sigma,bold(z))$ 分别是给定完整上下文和压缩上下文时 LLM 的预测，函数 $s(dot.op,dot.op)$ 衡量两个预测的差异。

实现这一点的一个通用框架是知识蒸馏，其中 $hat(bold(y))$ 和 $hat(bold(y))_(sigma)$ 可分别视为教师模型和学生模型的预测。该形式将讨论与前面上下文蒸馏问题联系起来，训练目标可类似@eq:context-distillation-simple 和 @eq:context-distillation-kl 定义。例如，简单的最大似然目标为

$ hat(sigma) &= op("argmax")_(sigma) log op("Pr") (hat(bold(y))|sigma, bold(z)). $

或者最小化输出分布之间的 KL 散度：

$ hat(sigma) &= op("argmin")_(sigma) upright("D")_(upright("KL")) (op("Pr") (dot.op|bold(c),bold(z)) thin||thin op("Pr") (dot.op|sigma,bold(z))). $

与@eq:context-distillation-simple 和 @eq:context-distillation-kl 中模型的区别在于，这里压缩上下文表示为实值向量（称为*提示嵌入*），而非普通词元。应用上述方法，将上下文从词元序列 $bold(c)$ 蒸馏到嵌入 $sigma$ 中。注意教师模型 $op("Pr") (dot.op|bold(c),bold(z))$ 与学生模型 $op("Pr") (dot.op|sigma,bold(z))$ 可能不共享相同架构或模型设置；实践中通常希望教师模型更强，而学生模型更小更高效。

虽然将完整上下文压缩为连续表示是学习软提示的直接方法，但它需要能处理长输入序列的教师模型。许多情况下上下文很长，应用 LLM 成本过高或不可行。长输入序列建模属于长上下文 LLM 高效方法的大范畴，已有许多技术解决该问题，例如推断时用固定大小 KV 缓存存储每一步的过去信息；高效 Transformer 架构和长上下文 LLM 已在本书广泛讨论，感兴趣读者可参阅第 2 章。

也有专门设计用于将长序列压缩为软提示的方法。这里以 #cite(<chevalier-etal:2023adapting>, form: "prose") 的方法为例，其基本思想是通过将输入序列压缩为固定大小表示来逐步学习软提示。为简单起见，用 $bold(z)$ 表示待压缩的整个输入序列。给定长输入序列，先将其划分为若干段 $brace.l bold(z)^(1), dots.c, bold(z)^(K)brace.r$，然后顺序处理这些段，每次生成截至当前已处理输入的表示，记为 $sigma^(<i+1)$。为此引入若干摘要词元 ${chevron.l upright("g")_(1) chevron.r, dots.c, chevron.l upright("g")_(kappa) chevron.r}$。每一步将段 $bold(z)^(i) = z_(1)^(i) dots.c z_(m_(i))^(i)$、先前压缩表示 $sigma^(<i)$ 和摘要词元 $chevron.l upright("g")_(1) chevron.r, dots.c, chevron.l upright("g")_(kappa) chevron.r$ 作为输入，用 LLM 在最后一个 Transformer 层产生相应隐藏表示序列。@fig:compressing-context-with-summary-tokens 展示了该过程。

#figure(
  image("../images/figure-compressing-context-with-summary-tokens.svg", width: 100%),
  caption: [将上下文段压缩为软提示示意图（$kappa = 2$，$m_(i) = 4$）。LLM 的输入包括上一步的软提示（$sigma^(<i)_(1)$ 和 $sigma^(<i)_(2)$）、段中词元（$z_(1), z_(2), z_(3),$ 和 $z_(4)$）以及摘要词元（$chevron.l upright("g")_(1) chevron.r$ 和 $chevron.l upright("g")_(2) chevron.r$）。给定这些输入，LLM 照常运行；随后提取最后一个 Transformer 层中对应摘要词元的输出，这些输出可视为到该段为止累积的软提示。],
) <fig:compressing-context-with-summary-tokens>

这里 $sigma^(<i)$ 本质上是记忆，模型以 RNN 方式运行：每次取一个段，通过编码先前记忆状态和该段来更新记忆；因此在最后一段产生的 $sigma^(<i)$ 是整个上下文序列的表示。学习这些表示的 Transformer 模型可以是标准 LLM，但需微调以适应该上下文表示任务。

注意这里简单地将*提示*和*上下文*视为相似术语，尽管二者并不相同。虽然我们宽泛地使用“提示”一词以包含提供给模型的上下文信息，但通常可将其视为一种上下文。从这个角度看，本节讨论的方法可应用于一般文本压缩问题。

=== 提示长度缩减

虽然软提示提供稠密隐藏表示，但通常不能直接解释，这种缺乏可解释性使用户难以理解提示如何影响 LLM 输出；此外修改软提示常需额外微调，限制了其在提示频繁变化的动态环境中的实用性。

提升提示效率的一种替代方法是简化提示文本本身。与软提示不同，简化后的文本提示仍可解释，并可由用户直接修改。例如下面是一个用于回答医疗和金融问题的提示：

#promptbox[
  The task involves developing a language model capable of understanding and responding to user inquiries across various domains, with a particular emphasis on healthcare and finance. Considering the broad range of potential queries, from the specifics of medical diagnoses to the nuances of financial regulations, the model must ensure a comprehensive understanding and accurate responses.

  Question:

  What are the best practices for using artificial intelligence in diagnosing cardiovascular diseases?

  #blank(2em)
]

可通过删除不重要的部分简化任务描述：

#align(center)[
  _The task involves developing a language model capable of understanding and responding to user inquiries #text(fill: gray)[#strike[across various domains, with a particular emphasis]] on healthcare and finance. #text(fill: gray)[#strike[Considering the broad range of potential queries, from the specifics of medical diagnoses to the nuances of financial regulations,]] The model must ensure a comprehensive understanding and accurate responses._
]

也可以将其改写为更短文本：

#align(center)[
  _The task involves developing a language model focused on healthcare and finance, capable of understanding and accurately responding to a wide range of user inquiries._
]

该问题可视为标准 NLP 任务——文本简化，因此用于文本简化的方法一般适用且不限于提示简化。实现方式很多：一种简单方法是定义一些启发式并识别可消除而不丢失关键信息的冗余词，例如根据每个词元对整体意义的贡献进行检查并移除贡献最小者~@li-etal:2023compressing @jiang-etal:2023llmlingua；另一种方法是将问题表述为序列到序列任务，给定文本简化标注数据，训练编码器-解码器模型将每个输入文本转换为简化形式。此外，鉴于许多 LLM 已微调并对齐用于执行文本简化任务，用这些模型简化提示很直接，例如可提示 LLM 在满足长度限制等约束下简化提示。

== 小结

本章讨论了与 LLM 提示相关的多种主题，讨论主要关注两个方面：

- 如何设计基本提示以引导 LLM 预测，并改进这些提示以更有效、高效地解决问题？
- 如何自动化提示的设计与表示？

这些问题的解决方案涉及一般提示设计以及更高级技术，如 CoT 和提示学习，近期研究已对此进行广泛探索。

在 NLP 中，提示可视为随 LLM 一起演进的技术，某种意义上它打开了这些模型在令人印象深刻的问题领域中实际应用的大门。事实上，若在一定程度上扩展提示概念，可追溯到机器学习和 NLP 的早期。例如许多 NLP 系统使用手工特征和模板来“提示”特定任务：设想开发一个指示文本正式或非正式的特征，可将该特征输入机器翻译系统，使翻译以输入文本类型为条件。

现代提示概念的广泛使用始于 NLP 领域大规模预训练模型的兴起。最初 BERT 等模型主要通过微调适配特定下游任务；但研究人员很快发现，通过设计特定“提示”——向输入添加某些词或句子——无需大量微调即可触发模型响应特定任务。这促使 NLP 社区开发和应用通用基础模型，通过提示即可处理各种任务而无需改变底层架构和预训练流程。

提示方法最初在较小模型上实验，后来在 GPT-3 等大模型上展现出令人印象深刻的能力，能响应各种任务的简单提示生成高质量文本。随着提示技术演进，提示工程成为关键研究领域。如本章所述，它宽泛地涉及设计有效提示以最大化模型性能，包括手工编写和自动生成的提示。近期研究探索如何通过少样本学习、零样本学习和 CoT 推理等技术增强提示有效性，使 LLM 能在广泛场景中有效工作。提示的一般讨论非常广泛，本章无法覆盖所有细节；关于更高级提示技术，读者可参考近期综述，主题包括上下文学习~@li:2023practical @dong-etal:2022survey、CoT~@chu-etal:2023survey @yu-etal:2023towards @zhang-etal:2023igniting、高效提示~@chang-etal:2024efficient 以及一般提示工程~@liu2023-etal:prompting @chen-etal:2023unleashing。

注意虽然理想情况下希望开发无需调整模型架构和参数的通用提示方法，但提示结果通常高度依赖给定 LLM 的质量和规模。对更强模型（如商业化在线 LLM），简单提示可能就足以指示其正确执行任务，此时提示工程相对容易，但仍需仔细改进提示；相反，对能力较弱或较小规模模型，可能需要精心设计提示才能达到期望效果。许多情况下，微调仍是使模型适配复杂提示策略所必需的。
