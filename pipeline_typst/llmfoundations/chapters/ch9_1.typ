#import "../template.typ": *

= 提示

*提示*（prompting）是指向 LLM 提供特定输入或线索，以生成期望输出或执行任务的过程。例如，若想让 LLM 将一句话从英文翻译为中文，可以这样提示：

#promptbox[
  #h(2em) Translate the text from English to Chinese.

  #h(2em) Text: The early bird catches the worm.

  #h(2em) Translation: #blank(2em)
]

提示对 LLM 至关重要，因为它直接影响这些模型理解并回应用户查询的有效程度。精心设计的提示可以引导 LLM 生成更准确、相关且符合语境的回答。此外，这一过程可以迭代改进：通过分析 LLM 的回答，用户可以调整提示以更贴合具体需求。鉴于提示在应用 LLM 中的重要性，提示设计已成为使用和开发 LLM 的用户与开发者的一项基本技能。提示设计的重要性日益增长，催生了称为*提示工程*的活跃研究领域，我们通过设计有效提示来更好地利用 LLM，并增强其在实际应用中的实用性。

与提示相关的一个重要概念是*上下文学习*。提示 LLM 时，我们可以向上下文添加新信息，例如问题求解的示例，使 LLM 能从该上下文学习如何解决问题。下面是一个用几个情感极性分类示例来提示 LLM 的例子。

#promptbox[
  #h(2em) Here are some examples of text classification.

  #h(2em) Example 1: We had a delightful dinner together. $arrow.r$ Label: Positive

  #h(2em) Example 2: I'm frustrated with the delays. $arrow.r$ Label: Negative

  #h(2em) What is the label for “That comment was quite hurtful.”?

  #h(2em) Label: #blank(2em)
]

上下文学习通常被视为 LLM 在预训练之后涌现的一种能力。尽管可以通过训练或调优让 LLM 执行新任务，但上下文学习提供了一种非常高效的方式来适配这些模型，而无需任何训练或调优。这或许也是 LLM 最显著的特征之一：它们在预训练期间确实学到了关于世界和语言的通用知识，我们可以轻松地将其应用于新挑战。此外，上下文学习反映了使 AI 系统更具泛化性和用户友好性的更广泛趋势：用户不必要求专业工程师为每个独特任务微调模型，而是可以更直观地与 LLM 交互，只需提供示例或按需调整上下文即可。

本章关注 LLM 中的提示技术。首先考虑提示工程中几种常用且有趣的提示设计；然后讨论对这些方法的一系列改进；最后探索自动化提示设计的方法。

== 一般提示设计

本节介绍提示设计的基本概念，并给出如何提示 LLM 执行各种 NLP 任务的示例。由于提示的有效性在很大程度上取决于所使用的 LLM，不同 LLM 的提示往往不同，因此很难给出涵盖所有 LLM 和下游任务的完整提示列表。所以这里的讨论不针对任何特定 LLM，目标在于提供提示设计的指导原则。

=== 基础

“提示”一词有多种用法。本章将提示定义为输入给 LLM 的文本，记为 $bold(x)$。LLM 根据条件概率 $op("Pr") (bold(y)|bold(x))$ 生成输出 $bold(y)$。在这一生成过程中，提示作为预测的条件，可以包含任何有助于描述和解决问题的信息。

提示可以由提示模板（简称模板）生成~@liu-etal:2023pre。模板是一段包含占位符或变量的文本，每个占位符可填入具体信息。下面是两个向 LLM 询问周末建议的模板。

#promptbox[
  #h(2em) Please give me some suggestions for a fun weekend.

  #h(2em) #blank(2em)
]

#promptbox[
  #h(2em) If $brace.l*upright("premise")*brace.r$, what are your suggestions for a fun weekend.

  #h(2em) #blank(2em)
]

第一个模板只是指示 LLM 返回一些建议，因此它只是一段没有变量的文本。第二个模板中的变量 $brace.l*upright("premise")*brace.r$ 需要由用户指定，为提出建议提供前提。例如，若输入

$ upright("premise") &= "the weather is nice this weekend", $

则可生成提示：

#promptbox[
  #h(2em) If the weather is nice this weekend,

  #h(2em) what would you suggest for a fun weekend?

  #h(2em) #blank(2em)
]

也可以设计包含多个变量的模板。下面是一个比较两个句子语义相似度的例子。

#promptbox[
  #h(2em) Here is a sentence

  #h(2em) $brace.l*upright("sentence1")*brace.r$

  #h(2em) Here is another sentence

  #h(2em) $brace.l*upright("sentence2")*brace.r$

  #h(2em) Compute the semantic similarity between the two sentences

  #h(2em) #blank(2em)
]

格式化提示的一种流行方式是采用“名称：内容”风格书写每个输入或输出。例如，可以描述 John 和 David 两人的对话，并让 LLM 续写对话。下面是这样一种提示模板。

#promptbox[
  #h(2em) John: $brace.l*upright("utterance1")*brace.r$

  #h(2em) David: $brace.l*upright("utterance2")*brace.r$

  #h(2em) John: $brace.l*upright("utterance3")*brace.r$

  #h(2em) David: $brace.l*upright("utterance4")*brace.r$

  #h(2em) John: $brace.l*upright("utterance5")*brace.r$

  #h(2em) David: $brace.l*upright("utterance6")*brace.r$

  #h(2em) John: $brace.l*upright("utterance7")*brace.r$

  #h(2em) David: #blank(2em)
]

“名称：内容”格式可用于定义我们希望 LLM 执行的任务。例如，由于“Q”和“A”分别是“Question”和“Answer”的常用缩写，可以用如下模板进行问答：

#promptbox[
  #h(2em) Q: $brace.l*upright("question")*brace.r$

  #h(2em) A: #blank(2em)
]

该格式还可用于描述更复杂的任务。例如，下面给出翻译任务的规格说明：

#promptbox[
  #h(2em) Task: Translation

  #h(2em) Source language: English

  #h(2em) Target language: Chinese

  #h(2em) Style: Formal text

  #h(2em) Template: Translate the following sentence: $brace.l*upright("sentence")*brace.r$

  #h(2em) #blank(2em)
]

实际系统中，通常用 JSON 等键值对表示和存储此类数据#footnote[JSON 表示为：

  #promptbox[
    {
      #h(2em) "Task": "Translation",
      #h(2em) "Source language": "English",
      #h(2em) "Target language": "Chinese",
      #h(2em) "Style": "Formal text",
      #h(2em) "Template": "Translate the following sentence: $brace.l*upright("sentence")*brace.r$",
    }
  ]。]

当问题难以用属性化方式描述时，更常见的是用清晰详细的描述指示 LLM。具体做法很多，例如给 LLM 分配角色并提供充分上下文。下面是一个指示 LLM 扮演专家回答儿童问题的模板。

#promptbox[
  You are a computer scientist with extensive knowledge in the field of deep learning.

  Please explain the following computer-related concept to a child around 10 years old, using simple examples whenever possible.

  $brace.l*upright("concept")*brace.r$

  #blank(2em)
]

文本“You are a computer scientist ... deep learning.”有时称为系统提示（或系统信息），用于帮助 LLM 理解所被要求执行任务的语境或约束。

=== 上下文学习

LLM 在推断期间也可以发生学习，上下文学习就是这样一种方法：提示中包含问题求解的示例，LLM 可从这些示例中学习如何解决新问题。由于该过程不更新模型参数，上下文学习可视为一种无需额外训练或微调就能高效激活预训练所学知识的方式。这使 LLM 能快速适配新问题，并在无需任务特定调整的情况下扩展预训练模型的能力。

上下文学习可以通过比较三种方法来理解：零样本学习、单样本学习和少样本学习。零样本学习顾名思义不涉及传统的“学习”过程，而是直接使用 LLM 处理训练中未见的新问题。实践中，可以迭代调整提示来引导 LLM 生成更好的回答，而不示范求解步骤或提供示例。考虑下面的例子：假设想把 LLM 用作帮助纠正英文句子的助手，零样本学习提示为

#promptbox[
  #table(
    columns: 2,
    align: (right, left,),
    [#text(fill: gray)[SYSTEM]], [You are a helpful assistant, and are great at grammar correction.],
    [#v(0.2cm)
#text(fill: gray)[USER]], [You will be provided with a sentence in English. The task is],
    [], [to output the correct sentence.],
    [], [Input: She don't like going to the park.],
    [], [Output: #blank(2em)],
  )
]

这里灰色文字用于表示提示的不同字段。

在单样本学习中，我们在提示中加入一个如何纠正句子的示例，从而让 LLM 从这一新增经验中学习。

#promptbox[
  #table(
    columns: 2,
    align: (right, left,),
    [#text(fill: gray)[SYSTEM]], [You are a helpful assistant, and are great at grammar correction.],
    [#v(0.2cm)
#text(fill: gray)[DEMO]], [You will be provided with a sentence in English. The task is],
    [], [to output the correct sentence.],
    [], [Input: There is many reasons to celebrate.],
    [], [Output: There are many reasons to celebrate.],
    [#v(0.2cm)
#text(fill: gray)[USER]], [You will be provided with a sentence in English. The task is],
    [], [to output the correct sentence.],
    [], [Input: She don't like going to the park.],
    [], [Output: #blank(2em)],
  )
]

进一步地，可以加入更多示例来实现少样本学习。

#promptbox[
  #table(
    columns: 2,
    align: (right, left,),
    [#text(fill: gray)[SYSTEM]], [You are a helpful assistant, and are great at grammar correction.],
    [#v(0.2cm)
#text(fill: gray)[DEMO1]], [You will be provided with a sentence in English. The task is],
    [], [to output the correct sentence.],
    [], [Input: There is many reasons to celebrate.],
    [], [Output: There are many reasons to celebrate.],
    [#v(0.2cm)
#text(fill: gray)[DEMO2]], [You will be provided with a sentence in English. The task is],
    [], [to output the correct sentence.],
    [], [Input: Me and my friend goes to the gym every day.],
    [], [Output: My friend and I go to the gym every day.],
    [#v(0.2cm)
#text(fill: gray)[USER]], [You will be provided with a sentence in English. The task is],
    [], [to output the correct sentence.],
    [], [Input: She don't like going to the park.],
    [], [Output: #blank(2em)],
  )
]

在少样本学习中，我们实质上是提供一个将某些输入映射到相应输出的模式。只要提示中包含足够（但通常较少）数量的示例，LLM 就会尝试遵循该模式进行预测。也可以用更简单的模式达到这一效果，例如用如下少样本提示进行中译英：

#promptbox[
  #table(
    columns: 4,
    align: (right, right, center, left,),
    [#h(0.5em) #text(fill: gray)[DEMO]], [现在], [$arrow.r$], [now],
    [], [来], [$arrow.r$], [come],
    [], [去], [$arrow.r$], [go],
    [], [男孩], [$arrow.r$], [boy],
    [#text(fill: gray)[USER]], [女孩], [$arrow.r$], [#blank(2em)],
  )
]

如果 LLM 足够强大，少样本学习可使它解决复杂的数学推理等问题。例如，考虑如下先将两数求和再除以它们乘积的任务。

#promptbox[
  #table(
    columns: 4,
    align: (right, right, center, left,),
    [#h(0.5em) #text(fill: gray)[DEMO]], [$12 5$], [$arrow.r$], [$(12 + 5)/(12 times 5) = 0.283$],
    [], [$3 1$], [$arrow.r$], [$(3 + 1)/(3 times 1) = 1.33$],
    [], [$-9 4$], [$arrow.r$], [$(-9 + 4)/(-9 times 4) = 0.138$],
    [], [$15 15$], [$arrow.r$], [$(15 + 15)/(15 times 15) = 0.133$],
    [#text(fill: gray)[USER]], [$19 73$], [$arrow.r$], [#blank(2em)],
  )
]

在许多实际应用中，上下文学习的有效性很大程度上取决于提示质量以及预训练 LLM 的基本能力。一方面，需要大量提示工程努力来开发合适的提示，帮助 LLM 更有效地从示例中学习；另一方面，更强的 LLM 能更好地利用上下文学习执行新任务。例如，假设想用 LLM 将因纽特语单词翻译为英语。如果 LLM 未在因纽特语数据上预训练，其对因纽特语的理解会很弱，无论怎样提示都难以表现良好。此时需要继续用更多因纽特语数据训练 LLM，而不是试图寻找更好的提示。

另一个有趣问题是探究上下文学习如何在预训练中出现以及推断时为何有效。一种直观解释是：虽然 LLM 在预训练期间获得了问题求解知识，但巨大的输出空间使新任务难以选出正确预测；提供示例则引导 LLM 走向“正确”路径。此外，一些研究者尝试从贝叶斯推断~@xie-etal:2022an、梯度下降~@dai-etal:2023can @von-etal:2023transformers、线性回归~@akyurek-etal:2023what、元学习~@garg-etal:2022can 等不同视角解释上下文学习。

=== 提示工程策略

设计提示高度依赖经验。一般而言，提示 LLM 执行同一任务有多种方式，我们常需要多次试错迭代才能找到满意的提示。为更高效地编写好提示，可以遵循某些策略。常见的提示原则包括：

- *尽可能清晰地描述任务*。将 LLM 应用于解决问题时，需要提供精确、具体、清晰的问题描述，并指示 LLM 按预期行为。当我们希望 LLM 输出满足某些期望时，这一点尤为重要。例如，假设我们对气候变化感到好奇，一个要求 LLM 提供信息的简单提示是：

#promptbox[
  #h(2em) Tell me about climate change.

  #h(2em) #blank(2em)
]

由于该指令过于笼统，LLM 可能生成涉及气候变化任意方面的回答，未必符合我们的具体兴趣。此时可以使用更具体详细的提示，例如：

#promptbox[
  Provide a detailed explanation of the causes and effects of climate change, including the impact on global temperatures, weather patterns, and sea levels. Also, discuss possible solutions and actions being taken to mitigate these effects.

  #blank(2em)
]

现在假设我们打算向 10 岁儿童解释气候变化，可以进一步调整上述提示：

#promptbox[
  Explain the causes and effects of climate change to a 10-year-old child. Talk about how it affects the weather, sea levels, and temperatures. Also, mention some things people are doing to help. Try to explain in simple terms and do not exceed 500 words.

  #blank(2em)
]

- *引导 LLM 思考*。LLM 展现出惊人的“思考”能力。一个常见例子是，训练良好的 LLM 在数学推理等被认为具有挑战性的任务上取得了令人印象深刻的性能。在提示工程中，需要以适当的提示激活 LLM 的思考能力，尤其是对需要大量推理努力的问题。许多情况下，被指示“思考”的 LLM 与直接执行同一任务的模型相比，可产生完全不同的结果。例如，#cite(<kojima-etal:2022large>, form: "prose") 发现只需在每个提示末尾加上“Let's think step by step”，就能提升 LLM 在若干推理任务上的性能。提示 LLM“思考”有多种方式，一种方法是先指示 LLM 生成问题推理步骤，再给出最终答案。例如考虑求解数学问题，下面是一个简单提示：

#promptbox[
  You are a mathematician. You will be provided with a math problem. Please solve the problem.

  #blank(2em)
]

由于解决数学问题需要详细推理过程，若 LLM 试图直接得出答案很可能出错。因此可以明确要求 LLM 在得出结论前遵循给定推理过程：

#promptbox[
  You are a mathematician. You will follow these detailed reasoning steps when solving math problems.

  Step 1: Problem Interpretation.

  The mathematician carefully listens to your query and understands the intricate details of the mathematical challenge you have presented.

  Step 2: Strategy Formulation.

  Drawing upon their extensive knowledge, the mathematician chooses the most effective strategy tailored to the type of math problem, whether it is algebra, calculus, or geometry.

  Step 3: Detailed Calculation.

  With precision and expertise, the mathematician performs the necessary calculations step by step, adhering to all mathematical principles.

  Step 4: Solution Review.

  Before providing the final answer, the mathematician meticulously checks the calculations for accuracy and offers a concise explanation or rationale for the solution.

  You will be provided with a math problem. Please solve the problem.

  $brace.l*upright("problem")*brace.r$

  #blank(2em)
]

引导 LLM“思考”的另一种方式是与 LLM 进行多轮交互。例如，第一步可以指示 LLM 直接求解问题：

#promptbox[
  You will be provided with a math problem. Please solve the problem.

  $brace.l*upright("problem")*brace.r$

  #blank(2em)
]

现在得到了问题的初步答案。作为第二步，提示 LLM 评估答案的正确性，必要时重新修改以找到更好的解：

#promptbox[
  You will be provided with a math problem, along with a solution. Evaluate the correctness of this solution, and identify any errors if present. Then, work out your own solution.

  Problem: $brace.l*upright("problem")*brace.r$

  Solution: $brace.l*upright("solution")*brace.r$

  #blank(2em)
]

这里给出的提示与 LLM 推理问题的大量研究密切相关。由于该主题涵盖一大类方法，无法在此完整讨论所有相关问题；但将在第 @sec:advanced-prompting 节较详细地讨论如何通过更多推理改进提示。
- *提供参考信息*。如前节所述，可以在提示中包含示例，让 LLM 从这些示例中上下文学习如何执行任务。事实上，鉴于 LLM 卓越的语言理解能力，可以向提示中加入任何类型文本，使模型基于丰富上下文预测。许多应用中，我们有多种与用户查询相关的信息；我们常希望 LLM 的输出局限于相关文本，而不是进行无约束预测。一个例子是 RAG：使用 IR 系统检索用户查询的相关文本，并提示 LLM 基于提供的相关文本生成回答。下面提示给出了一个例子。

#promptbox[
  You are an expert that can generate answers to input queries. You have now been provided with a query and the corresponding context information. Please generate an answer based on this context information. Note that you need to provide the answer in your own words, not just copy from the context provided.

  Context information: $brace.l*upright("IR-result")*brace.r$

  Query: $brace.l*upright("query")*brace.r$

  #blank(2em)
]

如果上下文信息高度可靠，甚至可以限制 LLM 仅使用所给文本回答。示例如下：

#promptbox[
  You are an expert tasked with generating answers from input queries. You have been provided with a query and corresponding context information, organized in a table where each row represents a useful record. Please generate an answer using only this context information. Ensure that you provide the answer in your own words.

  Context information: $brace.l*upright("table")*brace.r$

  Query: $brace.l*upright("query")*brace.r$

  #blank(2em)
]

处理现实问题时，我们常有关于问题的先验知识和额外信息，有助于产生更好答案；在提示中考虑这些信息通常有助于改进结果。
- *注意提示格式*。一般而言，LLM 性能对所输入提示高度敏感，有时提示的微小修改可能导致模型输出巨大变化。一个有趣的例子是改变提示中句子的顺序可能导致 LLM 生成不同结果。为使提示易于阅读并减少歧义，通常以清晰方式格式化提示。例如为提示定义若干字段并在每个字段填入不同信息；还可以使用代码风格提示，因为 LLM 能理解和生成自然语言与代码。下面是一个执行翻译的代码风格提示，其中给出了一个示例。

#promptbox[
  [English] = [I have an apple.]

  [German] = [Ich habe einen Apfel.]

  [English] = [I have an orange.]

  [German] = #blank(2em)
]

LLM 可以接收多种格式的文本，这使我们能够使用控制字符、XML 标签和特定格式来表示复杂数据。此外，明确指定输入和输出的格式化或结构化方式也很有用。例如，可以用引号界定文本片段并相应提示 LLM（如在提示中加入“输入文本用双引号界定”）。

以上仅讨论了几种编写好提示的策略。这样的方法当然还有很多，需要读者通过实践发展自己的方法。感兴趣的读者可参考各种在线文档获取更多信息，例如 OpenAI 关于 GPT 系列模型的手册#footnote[见 #link("https://platform.openai.com/docs/guides/prompt-engineering/six-strategies-for-getting-better-results")。]。

=== 更多示例

本小节考虑更多提示 LLM 执行各种 NLP 任务的示例。这里的目的不是给出这些任务的标准提示，而是通过简单示例说明如何提示 LLM 解决 NLP 问题。

==== 文本分类

文本分类也许是 NLP 中最常见的问题之一。许多任务都可宽泛地归为给给定文本分配预定义标签。这里考虑情感分析中的极性分类问题。选择极性分类作为示例，是因为它是最流行且定义最明确的文本分类任务之一。在极性分类的一般设置中，目标是将给定文本归为三类之一：负面、正面或中性。下面是一个简单提示（为便于阅读，用高亮标出提示中的任务描述）。

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Analyze the polarity of the following text and classify it as positive, negative, or neutral.]

  Text:

  The service at the restaurant was slower than expected, which was a bit frustrating.

  #underline[The polarity of the text can be classified as negative.]
]

为完整起见，我们展示了 LLM 生成的回答（带下划线文本）。

虽然答案正确，但 LLM 生成的是描述性句子而非离散标签。该挑战源于 LLM 本质上被设计为生成文本而非分配离散标签，因此分类被视为文本生成问题。于是需要另一个系统将 LLM 输出映射到标签空间（该过程称为*标签映射*）。例如，我们从“The polarity of the text can be classified as negative”中提取“negative”。多数情况下这很简单，因为可用简单启发式识别标签词；但偶尔 LLM 可能不使用这些标签词表达分类结果，此时问题变得复杂，需要从生成文本到预定义标签的映射。

诱导 LLM 输出标签的一种方法是将问题重新表述为完形填空任务。例如，下面展示了一个类完形的极性分类提示。

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Analyze the polarity of the following text and classify it as positive, negative, or neutral.]

  Text:

  The service at the restaurant was slower than expected, which was a bit frustrating.

  The polarity of the text is #underline[negative]
]

我们可以用 LLM 补全文本，用最合适的词填入空白。理想情况下填入的词应为 $upright("positive")$、$upright("negative")$ 或 $upright("neutral")$，但 LLM 不保证生成这些标签词。解决该问题的一种方法是将输出空间约束到标签词集合，并选择概率最高的一个，于是输出标签为

$ upright("label") &= op("argmax")_(y in Y) op("Pr") (y|bold(x)), $

其中 $y$ 表示填入空白的词元（或词），$Y$ 表示标签词集合 $brace.l upright("positive"), upright("negative"), upright("neutral")brace.r$。

另一种用 LLM 生成标签的方法是用提示约束输出，例如提示 LLM 从预定义标签集中预测。示例如下：

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Analyze the polarity of the following text and classify it as positive, negative, or neutral.]

  Text:

  The service at the restaurant was slower than expected, which was a bit frustrating.

  What is the polarity of the text?

  Just answer: positive, negative, or neutral.

  #underline[Negative]
]

情感分析是常见 NLP 问题，LLM 通过预训练或微调一般已能很好理解。因此可以用简单指令提示 LLM 执行该任务。但对新的分类问题，可能需要提供额外任务细节（如分类标准），使 LLM 正确执行。为此可在提示中加入更详细的任务描述和/或分类示例。下面是一个例子：

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Analyze the polarity of the following text and classify it as positive, negative, or neutral. Here's what each category represents:]

  #highlight(fill: rgb("#9af5af"))[Positive: This indicates that the text conveys a positive emotion or attitude. For example, texts expressing happiness, satisfaction, excitement, or admiration are considered positive.]

  #highlight(fill: rgb("#9af5af"))[Negative: This refers to a text that expresses a negative emotion or attitude. It encompasses feelings of sadness, anger, frustration, or criticism.]

  #highlight(fill: rgb("#9af5af"))[Neutral: Neutral sentiment is used to describe texts that do not exhibit clear positive or negative emotions but instead convey informational, factual, or indifferent tones.]

  Text:

  The service at the restaurant was slower than expected, which was a bit frustrating.

  What is the polarity of the text?

  #underline[Negative]
]

虽然用 LLM 做分类问题看似直接，但仍有一些问题未得到很好解决。例如处理大量类别时，有效提示 LLM 仍然具有挑战性。注意若面对非常困难的分类问题且有一定量标注数据，微调 LLM 或采用“BERT + 分类器”类架构也是可取的做法。

==== 信息抽取

许多 NLP 任务可表述为信息抽取问题，即从非结构化文本中识别并抽取特定信息，包括命名实体、关系、事件和其他相关数据点。信息抽取的目标是将原始数据转换为可轻松分析并用于各种下游应用的结构化格式。

由于信息抽取涵盖问题广泛，无法全部讨论。我们从命名实体识别开始——这是 NLP 中长期以来备受关注的核心任务。命名实体识别是识别并分类文本中命名实体的任务，这些实体通常包括专有名词以及日期、货币值、百分比等其他表达。首先考虑从给定文本中抽取人名的简单例子#footnote[文本来自 #link("https://edition.cnn.com/travel")。]。

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Identify all person names in the provided text.]

  Text:

  Is the UK really doing that badly or have travel trends shifted, post-pandemic? For Tom Jenkins, CEO of the European Tourism Organisation, it's the latter. “I think the UK is doing perfectly well but we'll see more people going to Europe,” he says of 2024, adding that there's “allegedly a slight plateau of American demand for the UK.”

  #underline[The person name identified in the provided text is:]

  #underline[Tom Jenkins]
]

接下来可以扩大范围，抽取所有命名实体。

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Identify and classify all named entities in the provided text into categories such as person names, locations, dates, and organizations. List each entity with its type on one line.]

  Text:

  Is the UK really doing that badly or have travel trends shifted, post-pandemic? For Tom Jenkins, CEO of the European Tourism Organisation, it's the latter. “I think the UK is doing perfectly well but we'll see more people going to Europe,” he says of 2024, adding that there's “allegedly a slight plateau of American demand for the UK.”

  #underline[1. Tom Jenkins - Person Name]

  #underline[2. European Tourism Organisation - Organization]

  #underline[3. UK - Location]

  #underline[4. Europe - Location]

  #underline[5. 2024 - Date]
]

给定识别出的命名实体后，还可以对文本应用其他信息抽取任务。例如识别命名实体之间的关系（称为*关系抽取*），相应提示如下：

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Given a text and a list of named entities identified within it, analyze and describe the relationships between these entities. Explain how each entity is contextually related to others.]

  Text:

  Is the UK really doing that badly or have travel trends shifted, post-pandemic? For Tom Jenkins, CEO of the European Tourism Organisation, it's the latter. “I think the UK is doing perfectly well but we'll see more people going to Europe,” he says of 2024, adding that there's “allegedly a slight plateau of American demand for the UK.”

  Named Entity:

  Tom Jenkins, European Tourism Organisation, UK, Europe, 2024

  #underline[Tom Jenkins - European Tourism Organisation: Tom Jenkins is the CEO of the European Tourism Organisation. This indicates a professional association where Tom Jenkins likely has a significant role in directing the organization's activities, especially those related to tourism in Europe.]

  #underline[...]
]

如果 LLM 经过微调以遵循指令，使其适配各种信息抽取任务相对直接。下面是信息抽取的通用提示模板：

#promptbox[
  #highlight(fill: rgb("#9af5af"))[You will be provided with a text. Your task is to $brace.l*upright("task-description")*brace.r$]

  Text: $brace.l*upright("text")*brace.r$

  #blank(2em)
]

这里 $upright("task-description")$ 是任务指令，例如：

#h(2em) _extract the keywords from the text._

#h(2em) _extract the key events from the text._

#h(2em) _detect the coreference and anaphoric links between entities from the text._

通常，提供更详细的任务描述会使 LLM 给出更准确的回答。

==== 文本生成

在 NLP 中，“文本生成”一词使用广泛，涵盖许多问题，其中许多侧重于根据输入生成新内容。这些问题可大致分为两类：1) 从初始输入文本继续写（称为*文本补全*）；2) 将输入文本转换为另一文本（称为*文本变换*）。这里给出前者的提示示例，后者稍后讨论。

文本补全的一个简单例子是从几个初始句子开始续写故事。

#promptbox[
  #highlight(fill: rgb("#9af5af"))[You are a writer who is great at writing stories. You are provided with a few sentences to start with. Please continue the story from the provided sentences.]

  Start of the story:

  One sunny afternoon, Lily discovered a tiny, golden key hidden under a rock in her backyard. Curious, she picked it up and wondered what it might unlock. Just then, her cat, Whiskers, began to meow excitedly, leading her towards the old oak tree at the edge of the garden.

  #underline[Lily followed Whiskers, her heart pounding with excitement and a touch of nervousness. The old oak tree had always seemed mysterious to her, its gnarled branches casting long shadows even on the brightest days. As they reached the tree, Whiskers darted ahead and started pawing at something buried beneath a pile of autumn leaves ...]
]

同样，可以给定对话上下文补全对话。

#promptbox[
  #highlight(fill: rgb("#9af5af"))[You are provided with a conversation between a tourist and a taxi driver. Please complete the conversation.]

  Tourist: Could you take me to the downtown museum, please?

  Taxi Driver: Of course! First time in the city?

  Tourist: Yes, any must-see places around?

  Taxi Driver: Definitely check out the botanical gardens after the museum. They're nearby and quite beautiful.

  #underline[Tourist: Great, thanks for the tip!]

  #underline[Taxi Driver: No problem. Enjoy your visit!]
]

除简单续写外，该范式还可扩展到指令驱动的生成任务：模型根据用户要求“补全”回答，要求可指定期望的风格、语气、长度和内容。例如用户可能要求正式报告、创意故事或编程代码。下面是按预定义约束生成诗歌的提示示例：

#promptbox[
  #highlight(fill: rgb("#9af5af"))[You are a poet. Please write a poem based on the following requirements.]

  Theme: Spring's rejuvenation

  Structure: Four-line poem with a consistent rhythm

  Emotion: Convey a sense of happiness and renewal through vivid spring imagery.

  #underline[Spring awakens beneath the golden sun]

  #underline[Fresh blossoms dance with morning light]

  #underline[Green fields whisper gentle songs of joy]

  #underline[New hopes arise with every spring breeze]
]

此外，当 LLM 在包含自然语言和编程语言的语料上预训练或微调时，可以提示它执行文本到代码生成任务，即把自然语言指令转换为可运行代码。下面示例展示如何提示 LLM 编写 Python 函数：

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Please write a Python function to calculate the average of a list of numbers.]

  #underline[def calculate\_average(numbers):]

  #h(2em) #underline[if numbers: \# Check if the list is not empty]

  #h(4em) #underline[return sum(numbers) " / " len(numbers)]

  #h(2em) #underline[else:]

  #h(4em) #underline[return 0 \# Return 0 if the list is empty]
]

==== 文本变换

典型文本变换任务包括机器翻译、摘要、文本风格转换等，所用提示与前面给出的没有显著差别。这里给出几个示例说明这些提示。

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Translate the following text from English to Spanish.]

  Text:

  The quick brown fox jumps over the lazy dog.

  #underline[El rápido zorro marrón salta sobre el perro perezoso.]
]

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Summarize the following article in no more than 50 words:]

  Article:

  In recent years, urban areas have been facing significant challenges related to sustainability and environmental management. Cities are experiencing higher rates of pollution, increased traffic congestion, and greater demands on infrastructure. This growth has led to numerous environmental issues, including elevated levels of air and water pollution, increased waste production, and strained public services ...

  #underline[Urban areas are grappling with sustainability challenges, such as rising pollution, traffic congestion, and infrastructure demands ...]
]

#promptbox[
  #highlight(fill: rgb("#9af5af"))[Rewrite this text in a formal tone.]

  Text:

  Hey, what's up? Long time no see!

  #underline[Hello, how have you been? It has been quite some time since we last met!]
]

==== 问答

在问答中，系统给定一个问题并应产生适当回答。通用问答的提示模板可以是：

#promptbox[
  $brace.l*upright("question")*brace.r$

  #blank(2em)
]

#promptbox[
  Question: $brace.l*upright("question")*brace.r$

  Answer: #blank(2em)
]

#promptbox[
  Q: $brace.l*upright("question")*brace.r$

  A: #blank(2em)
]

问答在 NLP 中很重要，因为许多问题都可表述为问答任务，尤其是近期许多推理任务都以问答形式定义。例如在 MMLU 基准~@hendrycks-etal:2021measuring 中，每个示例由一道选择题组成，要求 LLM 选择正确答案。下面给出回答该数据集中问题的提示示例：

#promptbox[
  $(bb(Z),*)$ is a group with $a*b = a+b+1$ for all $a$, $b$ in $bb(Z)$. The inverse of $a$ is

  (A) $0$

  (B) $-2$

  (C) $a-2$

  (D) $(2+a)*-1$

  #underline[D]
]

另一个广泛使用的基准是 GSM8K 数据集~@cobbe-etal:2021training，包含数千道小学数学习题。对每道题，我们用 LLM 生成自然语言解答。下面是一个用于求解 GSM8K 问题的提示。

#promptbox[
  #table(
    columns: 3,
    align: (right, left, left,),
    [#text(fill: gray)[DEMO]], [
      Q: Jerry's two daughters play softball on different teams. They each have 8 games this season. Each team practices 4 hours for every game they play. If each game lasts for 2 hours, how many hours will Jerry spend at the field watching his daughters play and practice altogether?

      A: Jerry will spend $8$ games $times 2$ hours per game $= 16$ hours watching one daughter play her games. He will spend $16 times 2 = 32$ hours watching both daughters play their games. He will spend $8$ games $times 4$ hours of practice $= 32$ hours watching one daughter practice. He will spend $32 times 2 = 64$ hours watching both daughters practice. He will spend a total of $32$ hours watching games $+ 64$ hours watching practice $= 96$ hours. \#\#\#\# $96$

      Q: Mary bought six apples from the store. From the apples she bought, for each that Mary ate, she planted two trees from the remaining ones. How many apples did Mary eat?

      A: She planted eight trees. This means she used half of that amount of apples, which is $8 " trees" div 2 " trees/apple" = 4$ apples. That means that she planted four of the six apples she bought, leaving only $6 " apples" - 4 " apples" = 2$ apples to be eaten. \#\#\#\# $2$
    ],
    [#text(fill: gray)[USER]], [
      Q: Boris has 100 apples. Beck has 23 fewer apples than Boris. If Boris gives Beck 10 apples, how many fewer apples does Beck have than Boris now?

      A: #underline[Boris starts with $100$ apples and gives Beck $10$ apples, leaving him with $100 - 10 = 90$ apples. Initially, Beck has $23$ fewer apples than Boris, giving him a starting count of $100 - 23 = 77$ apples. After receiving $10$ apples from Boris, Beck's total comes to $77 + 10 = 87$ apples. Consequently, Beck now has $90 - 87 = 3$ fewer apples than Boris. \#\#\#\# 3]
    ],
  )
]

这里采用了少样本提示。LLM 从这些问题-解答示例中不仅学习如何解题，还学习如何格式化输出。例如计算最终结果出现在 \#\#\#\# 词元之后，$≪ dots.c ≫$ 标注详细计算步骤（称为*计算标注*）#footnote[预测时，看到 $≪ dots.c ≫$ 就使用计算器；更具体地，一旦 LLM 在 $≪ dots.c ≫$ 中遇到“=”，计算器就计算“=”左侧的表达式。该方法有助于减少 LLM 的计算错误。]。
