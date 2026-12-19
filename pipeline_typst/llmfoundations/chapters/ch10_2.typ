#import "../template.typ": *

== 改进的人类偏好对齐

上一节回顾了强化学习基本概念和 RLHF 的一般框架。本节讨论 RLHF 的一些改进以及实现人类偏好对齐的替代方法。

=== 更好的奖励建模 <sec:better-reward-modeling>

第 @sec:training-reward-models 节强调了从人类偏好学习以及使用成对排序损失训练奖励模型的任务。这里考虑更多奖励建模方法。讨论相对通用，由于奖励模型广泛用于许多强化学习问题，这里讨论的方法很容易应用于 RLHF 及相关应用。

==== 监督信号

奖励模型训练可宽泛地视为排序问题：模型学习为输出赋分，使所得排序反映人类指示的偏好。从排序角度训练奖励模型有几种方法。

一种方法是将成对排序扩展到列表排序。对数据集中的每个样本，可用 LLM 生成多个输出，并请人类专家为这些输出排序。例如给定四个输出 $brace.l bold(y)_(1),bold(y)_(2),bold(y)_(3),bold(y)_(4)brace.r$，一种可能排序为 $bold(y)_(2) succ bold(y)_(3) succ bold(y)_(1) succ bold(y)_(4)$。建模此类排序的一种直接方式是累加成对比较损失，例如通过累积所有输出对上的损失定义列表损失：

$ cal(L)_(upright("list")) &= -bb(E)_(mat(delim: #none, (bold(x),Y) tilde.op cal(D)_(r))) [ frac(2, N(N-1)) sum_(mat(delim: #none, bold(y)_(a) in Y, bold(y)_(b) in Y; bold(y)_(a) succ bold(y)_(b))) log op("Pr") (bold(y)_(a) succ bold(y)_(b) | bold(x)) ], $

其中 $Y$ 是输出列表，$N$ 是列表中的输出数量。$op("Pr") (bold(y)_(a) succ bold(y)_(b) | bold(x))$ 可用 Bradley-Terry 模型定义，即 $op("Pr") (bold(y)_(a) succ bold(y)_(b) | bold(x)) = upright("Sigmoid") (r(bold(x),bold(y)_(a))-r(bold(x),bold(y)_(b)))$。这里省略 $op("Pr") (dot.op)$ 上的 $phi$ 上标以保持记号简洁。

Bradley-Terry 模型用于列表排序的一种扩展可涉及考虑整个输出列表而非仅成对比较的排序机制。一个这样的模型是 *Plackett-Luce 模型*，它推广 Bradley-Terry 模型以处理排序中的多个项目~@plackett:1975analysis。在 Plackett-Luce 模型中，对列表中每个项目定义“价值”，反映其相对其他项目被选中的强度。对这里的奖励建模问题，$bold(y)$ 在列表 $Y$ 中的价值可定义为

$ alpha (bold(y)) &= exp (r(bold(x),bold(y))). $

则 $bold(y)$ 被选为 $Y$ 中最高排名项目的概率为

$ op("Pr") (bold(y)" 被选中"|bold(x),Y) &= frac(alpha (bold(y)), sum_(bold(y)' in Y) alpha (bold(y)')) \
  &= frac(exp (r(bold(x),bold(y))), sum_(bold(y)' in Y) exp (r(bold(x),bold(y)'))). $

假设 $Y̊$ 是有序列表 $bold(y)_(j_(1)) succ bold(y)_(j_(2)) succ dots.c succ bold(y)_(j_(N))$，该有序列表的总对数概率可定义为各选择阶段条件对数概率之和：

$ log op("Pr") (Y̊ | bold(x)) &= log op("Pr") (bold(y)_(j_(1)) succ bold(y)_(j_(2)) succ dots.c succ bold(y)_(j_(N)) | bold(x)) \
  &= log op("Pr") (bold(y)_(j_(1)) | bold(x), brace.l bold(y)_(j_(1)),bold(y)_(j_(2)),...,bold(y)_(j_(N))brace.r) + \
  &log op("Pr") (bold(y)_(j_(2)) | bold(x), brace.l bold(y)_(j_(2)),...,bold(y)_(j_(N))brace.r) + \
  &dots.c + \
  &log op("Pr") (bold(y)_(j_(N)) | bold(x), brace.l bold(y)_(j_(N))brace.r) \
  &= sum_(k = 1)^(N) log op("Pr") (bold(y)_(j_(k)) | bold(x), Y̊_(>= k)), $

其中 $Y̊_(>= k)$ 表示第 $k$ 阶段仍未选中的输出子集，即 $Y̊_(>= k) = brace.l bold(y)_(j_(k)),...,bold(y)_(j_(N))brace.r$。给定对数概率 $log op("Pr") (Y̊ | bold(x))$，可定义基于 Plackett-Luce 模型的损失函数：

$ cal(L)_(upright("pl")) &= -bb(E)_((bold(x),Y̊) tilde.op cal(D)_(r)) [ log op("Pr") (Y̊ | bold(x)) ]. $

还有许多其他用于建模排序的成对和列表方法，如 RankNet~@burges-etal:2005learning 和 ListNet~@cao-etal:2007learning。这些方法都可归入学习排序方法的大家族，且大多适用于建模人类偏好的问题。不过讨论这些方法超出本章范围，感兴趣的读者可参考该主题的书籍~@liu:2009learning @li2011:learning。

除成对和列表排序外，逐点方法提供了训练奖励模型和捕捉人类偏好的另一种方式。与关注不同输出相对排序的方法不同，逐点方法独立处理每个输出。例如人类专家可为单个输出赋分（如五分制评分），目标是调整奖励模型使其输出与这些分数对齐。实现逐点训练的一种简单方式是通过回归技术，将每个输出的奖励作为目标变量。令 $phi.alt (bold(x),bold(y))$ 为人类给定 $bold(x)$ 时对 $bold(y)$ 赋予的分数，可通过最小化预测奖励 $r(bold(x),bold(y))$ 与实际人类反馈 $phi.alt (bold(x),bold(y))$ 之间的损失（通常基于均方误差或其他回归损失）训练逐点奖励模型，例如：

$ cal(L)_(upright("point")) &= bb(E)_((bold(x),bold(y)) tilde.op cal(D)_(r)) [ (phi.alt (bold(x),bold(y)) - r(bold(x),bold(y)) )^(2)]. $

虽然逐点方法概念上更简单，且能直接引导奖励模型预测分数，但在 RLHF 中未必总是最佳选择。一个问题是这些方法可能难以应对人类反馈的高方差，尤其当不同专家对相似输出给出不一致分数时；由于它们关注拟合绝对分数而非相对差异，评分不一致可能导致模型性能差。此外拟合特定评分输出可能损害泛化，尤其 RLHF 中训练数据往往非常有限。相反，考虑相对偏好的方法可促进学习更泛化的偏好模式。不过在某些场景下逐点方法可能仍适用，例如训练数据丰富且获得准确一致标注成本低的任务。

事实上，为使训练奖励模型的监督信号更鲁棒，也可在训练中引入额外正则项。例如若将@eq:ppo-objective-llm 中第一项 $U_(upright("ppo-clip"))(bold(x),bold(y);theta)$ 视为一种广义奖励，则第二项（即惩罚项）可视为奖励模型的一种正则化，只是这里目标是训练策略而非奖励模型。另一个例子是 #cite(<eisenstein-etal:2023helping>, form: "prose") 基于奖励平方和开发正则项，并将其加入 RLHF 中的成对比较损失：

$ cal(L)_(upright("reg")) &= cal(L)_(upright("pair")) -lambda bb(E)_((bold(x),bold(y)_(a),bold(y)_(b)) tilde.op cal(D)_(r)) [ (r(bold(x),bold(y)_(a)) + r(bold(x),bold(y)_(b)) )^(2) ] \
  &= -bb(E)_((bold(x),bold(y)_(a),bold(y)_(b)) tilde.op cal(D)_(r)) [ log op("Pr")_(phi) (bold(y)_(a) succ bold(y)_(b) | bold(x)) ] \
  &-lambda bb(E)_((bold(x),bold(y)_(a),bold(y)_(b)) tilde.op cal(D)_(r)) [ (r(bold(x),bold(y)_(a)) + r(bold(x),bold(y)_(b)) )^(2) ], $

其中 $lambda$ 是正则项权重。用该正则项优化有助于缓解奖励模型的欠定性#footnote[若存在多组替代参数能达到相同目标，则称模型是欠定的。]。

==== 稀疏奖励与稠密奖励

如第 @sec:human-preference-alignment 节所述，人类反馈提供的奖励通常稀疏：只在序列末尾观察到，而非在整个生成过程中持续给出。处理稀疏奖励一直是强化学习的关注点，也是许多实际应用的挑战之一。例如在机器人学中，奖励函数常需塑形以方便优化，而非仅依赖序列末尾奖励。已开发多种方法解决该问题：一种常见方法是奖励塑形，即修改原函数包含中间奖励，从而提供更即时反馈；也可采用课程学习对任务排序使其复杂度逐渐增加，帮助模型先掌握简单任务再逐步准备更复杂挑战。还有许多方法可缓解稀疏奖励影响，如内在动机和事后经验回放；其中大多数是通用的，在更广泛强化学习文献中有大量讨论，如 #cite(<Sutton-and-Barto:2018RL>, form: "prose") 的经典教材。

虽然这里不详细讨论缓解稀疏奖励的方法，但有一个有趣问题：为什么稀疏奖励在 RLHF 中如此成功？回顾第 @sec:rl-basics 节：每个时间步 $t$ 收到的监督信号不是当前动作的奖励，而是从 $t$ 到最后一个时间步累积奖励的某种形式。此类监督信号在序列上是稠密的，因为序列末尾获得的奖励可回传到任意时间步。换言之，稀疏奖励被转化为稠密监督信号。此外，从奖励塑形角度，#cite(<ng1999-etal:policy>, form: "prose") 表明 $t$ 时刻的奖励计算为

$ r'(s_(t),a_(t),s_(t+1)) &= r(s_(t),a_(t),s_(t+1)) + f(s_(t),a_(t),s_(t+1)), $ <eq:transformed-reward-function>

其中 $r'(dot.op)$ 是变换后的奖励函数，$r(dot.op)$ 是原奖励函数，$f(dot.op)$ 是塑形奖励函数。为确保变换奖励函数下策略的最优性，塑形奖励函数可写为

$ f(s_(t),a_(t),s_(t+1)) &= gamma Phi (s_(t+1)) - Phi (s_(t)), $ <eq:shaping-reward-function>

其中 $Phi (s)$ 称为状态 $s$ 的势能值。若将 $Phi (s)$ 定义为@eq:general-value-function 中的价值函数，并将@eq:shaping-reward-function 代入@eq:transformed-reward-function，得到

$ r'(s_(t),a_(t),s_(t+1)) &= r(s_(t),a_(t),s_(t+1)) + gamma V(s_(t+1)) - V(s_(t)). $

有趣的是，该表达式等价于 PPO 中使用的一步时序差分误差，这将基于优势的方法与奖励塑形联系起来：优势本质上就是一种塑形奖励。

另一方面，采用序列末尾奖励的原因之一在于 RLHF 任务的性质。与智能体与动态环境交互的传统强化学习环境不同，RLHF 任务常涉及基于语言或其他高级认知过程的复杂决策。这些过程不易获得频繁且有意义的中间奖励，因为动作的质量和适当性只有在观察其对整个序列或任务更大语境的影响后才能充分评估。此时基于人类反馈的奖励信号虽然非常稀疏，但通常信息量大且准确。因此这种稀疏性加上人类反馈的高信息量和准确性，可使学习既鲁棒又高效。

==== 细粒度奖励 <sec:fine-grained-rewards>

许多应用中，目标比仅评估整段文本更复杂。例如情感分析中，我们常不仅确定文本情感，还需通过将其与文本讨论主题的具体方面关联来更详细分析情感。考虑句子“The camera of the phone is excellent, but the battery life is disappointing”：需要分别分析关于相机和电池表达的情感，这种分析称为基于方面的情感分析，相比一般情感分析能提供对客户评论更细粒度的理解。

对奖励建模问题，常需以类似细粒度级别建模序列的不同部分。一种直接方式是将序列划分为不同段并独立计算每段奖励~@wu-etal:2023finegrained。假设可按某种准则将输出词元序列 $bold(y)$ 划分为 $n_(s)$ 段 $brace.l overline(bold(y))_(1),...,overline(bold(y))_(n_(s))brace.r$，然后用奖励模型评估每段。考虑输入 $bold(x)$、完整输出 $bold(y)$ 和具体段 $overline(bold(y))_(k)$，第 $k$ 段的奖励分数为

$ r^(k) &= r(bold(x), bold(y), overline(bold(y))_(k)). $

整个输出序列的总奖励分数就是这些段级奖励之和：

$ r(bold(x),bold(y)) &= sum_(k=1)^(n_(s)) r(bold(x), bold(y), overline(bold(y))_(k)). $

然后可用该奖励 $r(bold(x),bold(y))$ 通过 PPO 等标准 RL 算法训练策略。

该方法的一个问题是段级训练奖励模型不如从整段文本人类偏好学习直接，因为难以获得段级人类偏好数据。对类评分问题（如根据错误信息程度对某段评分），一种简单方法是为每段分配评分并用逐点方法训练奖励模型。例如可用强 LLM 对序列 $overline(bold(y))_(1)...overline(bold(y))_(k-1)$ 和 $overline(bold(y))_(1)...overline(bold(y))_(k)$ 打分，得到分数 $s(overline(bold(y))_(1)...overline(bold(y))_(k-1))$ 和 $s(overline(bold(y))_(1)...overline(bold(y))_(k))$，然后定义段 $overline(bold(y))_(k)$ 的分数为两者之差：

$ s(overline(bold(y))_(k)) &= s(overline(bold(y))_(1)...overline(bold(y))_(k)) - s(overline(bold(y))_(1)...overline(bold(y))_(k-1)). $

利用这些段级分数，可用回归损失训练奖励模型：

$ cal(L)_(upright("rating")) &= bb(E)_((bold(x),bold(y),overline(bold(y))_(k)) tilde.op cal(D)_(r)) [ (s(overline(bold(y))_(k)) - r(bold(x), bold(y), overline(bold(y))_(k)))^(2) ]. $

有时对齐可视为分类问题，例如评估某段是否存在伦理问题。此时段可由人工或额外分类器标记为伦理/非伦理。给定这些离散标签，可用分类损失训练奖励模型。假设真实标签为 $hat(r) in brace.l 1,-1 brace.r$，其中 $-1$ 表示非伦理段，$1$ 表示伦理段，令 $r(bold(x), bold(y), overline(bold(y))_(k))$ 表示奖励模型产生的标量输出#footnote[为使奖励模型输出分类概率或 logits，可相应调整第 @sec:training-reward-models 节描述的线性层。]，则可用合页损失训练奖励模型：

$ cal(L)_(upright("hinge")) &= bb(E)_((bold(x),bold(y),overline(bold(y))_(k)) tilde.op cal(D)_(r)) [ max (0, 1 - r(bold(x), bold(y), overline(bold(y))_(k)) dot.op hat(r)) ], $

其中 $hat(r) in brace.l 1,-1 brace.r$ 表示真实标签。

剩余问题是如何将 $bold(y)$ 划分为段。一种方法是定义固定长度分段，将 $bold(y)$ 划分为等长块；但这未必总是理想，因为序列内容可能与固定边界不对齐。另一种方法是根据特定语言学或语义线索（如句子边界、主题转换或文本中其他有意义结构）分段，可通过语言分段系统或提示 LLM 识别序列中的自然断点实现。还有一种方法是根据序列复杂度动态分段，例如在奖励分数发生显著变化处定义段，这可能对应被建模任务的转变。

==== 奖励模型的组合

奖励模型可视为环境的代理。由于真实环境往往过于复杂或未知，开发完美环境代理一般不可能；因此使 LLM 与这一不完美代理过度对齐可能导致性能下降，称为*过度优化问题*~@stiennon-etal:2020learning @gao-etal:2023scaling#footnote[该问题也称*奖励黑客*或*奖励博弈*~@krakovna-etal:2020specification @skalse-etal:2022defining @pan-etal:2022theeffects，指智能体试图欺骗奖励模型但未使行为与任务真正预期目标对齐的现象。想象一位学生被布置作业，完成作业可获得积分或表扬，学生可能想方设法以最小努力完成作业以最大化奖励，例如复制粘贴网上或先前作业的解答而非自己解题。]。也可用古德哈特定律解释：*当一种度量变成目标时，它就不再是好的度量*~@goodhart:1984problems。

解决过度优化问题并不容易，目前尚无完全令人满意的方案。理想方法可能是开发能完美捕捉任务真正目标并防止智能体“欺骗”的预言机奖励模型；但由于真实世界环境复杂且难以定义所有影响结果的相关因素，构建此类模型极其困难。更实际的方法是组合多个奖励模型，从而减少单一奖励模型导致的训练目标与真实目标不匹配~@coste-etal:2024reward。

组合一组奖励模型概念上直接，通常可表述为集成学习问题。一种简单但常见的方法是将这些模型输出组合以获得更可靠的奖励估计：

$ r_(upright("combine")) &= sum_(k=1)^(K) w_(k) dot.op r_(k)(bold(x),bold(y)), $

其中 $r_(k)(dot.op)$ 是集成中第 $k$ 个奖励模型，$w_(k)$ 是 $r_(k)(dot.op)$ 的权重，$K$ 是奖励模型数量。组合奖励随后可用于监督策略训练。事实上组合不同模型有很多方式，例如可用贝叶斯模型平均进行预测，或开发融合网络学习组合不同模型预测；也可将任务表述为多目标优化问题，用多个奖励模型同时训练策略。这些方法在优化和机器学习文献中已广泛讨论~@miettinen:1999nonlinear @Bishop:2006。

除模型组合方法外，另一个重要问题是如何收集或构造多个不同奖励模型。最简单方法之一是采用集成学习技术，例如从给定数据集的不同子集或不同数据源开发多样奖励模型。对 RLHF，也可基于对齐不同方面的考量构造奖励模型：例如开发评估输出事实准确性的奖励模型和评估输出完整性的另一个模型，二者互补，可组合以改进对输出的整体评估。另一种方法是采用不同现成 LLM 作为奖励模型，该方法简单实用，因为许多强预训练 LLM 可直接获得，只需很少或无需修改即可使用。这引出一个有趣问题：与其他 LLM 对齐的 LLM 能否优于那些 LLM？乍看可能不行——直观上，仅基于有限监督模仿其他 LLM 的目标 LLM 难以完全捕捉监督者的细微行为；但鉴于 LLM 强泛化能力，该方法实际上可能非常有益。例如用开源或商业 LLM 作为奖励模型已在 LLM 对齐中表现出强劲性能，甚至在若干流行任务上取得最先进结果~@lambert-etal:2024rewardbench。

=== 直接偏好优化

虽然学习奖励模型是强化学习的标准步骤，但它使整个训练过程比标准有监督训练复杂得多。训练可靠奖励模型本身不易，训练不佳的奖励模型会极大影响策略学习结果。现在考虑一种替代对齐方法，称为*直接偏好优化*（*DPO*），它通过消除显式建模奖励的需求简化训练框架~@rafailov-etal:2024direct。该方法直接基于用户偏好优化策略，而不训练单独奖励模型，从而可以类有监督学习方式实现人类偏好对齐。@fig:rlhf-vs-dpo 比较了标准 RLHF 方法与 DPO 方法。

#figure(
  image("../images/figure-rlhf-vs-dpo.svg", width: 100%),
  caption: [标准 RLHF（PPO）与 DPO 对比。RLHF 中人类偏好数据用于训练奖励模型，再用其训练策略和价值函数；DPO 中人类偏好数据使用更直接，直接在该数据上训练策略，无需训练奖励模型。],
) <fig:rlhf-vs-dpo>

推导 DPO 目标前，先回顾 RLHF 中策略训练目标。如第 @sec:rlhf-training-llms 节所述，策略通常通过优化带惩罚项的损失函数训练。DPO 方法假设一个简单损失函数，其中给定输入 $bold(x)$ 时输出 $bold(y)$ 的质量由奖励模型 $r(bold(x),bold(y))$ 评估，因此训练目标为

$ tilde(theta) &= op("argmin")_(theta) bb(E)_(bold(x) tilde.op cal(D)) bb(E)_(bold(y) tilde.op pi_(theta) (dot.op|bold(x))) [ underbrace(-r(bold(x),bold(y)), "损失") + beta underbrace((log pi_(theta) (bold(y)|bold(x)) - log pi_(theta_(upright("ref"))) (bold(y)|bold(x)) ), "惩罚") ]. $ <eq:dpo-basic-objective>

注意该优化问题中只有项 $pi_(theta) (bold(y)|bold(x))$ 依赖目标策略 $pi_(theta) (dot.op)$；奖励模型 $r(bold(x), bold(y))$ 和参考模型 $pi_(theta_(upright("ref"))) (bold(y)|bold(x))$ 在给定 $bold(x)$ 和 $bold(y)$ 时假设固定。与 PPO 相比这是强假设，但后面将看到它简化了问题且对推导 DPO 目标很重要。

由于 $theta$ 是待优化变量，整理@eq:dpo-basic-objective 右侧以明确对 $theta$ 的依赖：

$ &tilde(theta) \
  &= op("argmin")_(theta) bb(E)_(bold(x) tilde.op cal(D)) bb(E)_(bold(y) tilde.op pi_(theta) (dot.op|bold(x))) [ beta log pi_(theta) (bold(y)|bold(x)) - beta log pi_(theta_(upright("ref"))) (bold(y)|bold(x)) - r(bold(x),bold(y)) ] \
  &= op("argmin")_(theta) bb(E)_(bold(x) tilde.op cal(D)) bb(E)_(bold(y) tilde.op pi_(theta) (dot.op|bold(x))) [ log pi_(theta) (bold(y)|bold(x)) - (log pi_(theta_(upright("ref"))) (bold(y)|bold(x)) + frac(1, beta) r(bold(x),bold(y)) ) ] \
  &= op("argmin")_(theta) bb(E)_(bold(x) tilde.op cal(D)) bb(E)_(bold(y) tilde.op pi_(theta) (dot.op|bold(x))) [ underbrace(log pi_(theta) (bold(y)|bold(x)), "依赖 theta") - underbrace(log (pi_(theta_(upright("ref"))) (bold(y)|bold(x)) exp (frac(1, beta) r(bold(x),bold(y)) ) ), "不依赖 theta") ]. $ <eq:dpo-raw-objective-with-no-normalization>

该式将目标函数定义为策略对数概率与 $bold(y)$ 的另一函数之差。这种目标形式不理想，因为通常更希望看到两个分布之差，以将其解释为分布间的某种散度。一个简单想法是将第二项（即 $log pi_(theta_(upright("ref"))) (bold(y)|bold(x)) exp (frac(1, beta) r(bold(x),bold(y)))$）转化为 $bold(y)$ 域上的对数概率分布：若将 $pi_(theta_(upright("ref"))) (bold(y)|bold(x)) exp (frac(1, beta) r(bold(x),bold(y)))$ 视为 $y$ 的未归一化概率，可除以归一化因子转化为归一化概率：

$ Z(bold(x)) &= sum_(bold(y)) pi_(theta_(upright("ref"))) (bold(y)|bold(x)) exp (frac(1, beta) r(bold(x),bold(y)) ). $

于是定义概率分布

$ pi^(*) (bold(y)|bold(x)) &= frac(pi_(theta_(upright("ref"))) (bold(y)|bold(x)) exp (frac(1, beta) r(bold(x),bold(y)) ), Z(bold(x))). $

将@eq:dpo-raw-objective-with-no-normalization 改写为

$ tilde(theta) &= op("argmin")_(theta) bb(E)_(bold(x) tilde.op cal(D)) bb(E)_(bold(y) tilde.op pi_(theta) (dot.op|bold(x))) [ log pi_(theta) (bold(y)|bold(x)) - log frac(pi_(theta_(upright("ref"))) (bold(y)|bold(x)) exp (frac(1, beta) r(bold(x),bold(y)) ), Z(bold(x))) \
  &- log Z(bold(x)) ] \
  &= op("argmin")_(theta) bb(E)_(bold(x) tilde.op cal(D)) bb(E)_(bold(y) tilde.op pi_(theta) (dot.op|bold(x))) [ log pi_(theta) (bold(y)|bold(x)) - log pi^(""*) (bold(y)|bold(x)) - log Z(bold(x)) ] \
  &= op("argmin")_(theta) bb(E)_(bold(x) tilde.op cal(D)) [ bb(E)_(bold(y) tilde.op pi_(theta) (dot.op|bold(x))) [ log pi_(theta) (bold(y)|bold(x)) - log pi^(""*) (bold(y)|bold(x)) ] \
  &- bb(E)_(bold(y) tilde.op pi_(theta) (dot.op|bold(x))) [ log Z(bold(x)) ] ] \
  &= op("argmin")_(theta) bb(E)_(bold(x) tilde.op cal(D)) [ underbrace(D_(upright("KL")) (pi_(theta) (dot.op|bold(x)) || pi^(""*) (dot.op|bold(x)) ), "KL 散度") - underbrace(log Z(bold(x)), "关于 theta 为常数") ]. $

由于 $log Z(bold(x))$ 与 $theta$ 无关，不影响 $op("argmin")_(theta)$ 结果，可从目标中移除。于是得到新训练目标，通过最小化 $pi_(theta) (dot.op|bold(x))$ 与 $pi^(""*) (dot.op|bold(x))$ 之间 KL 散度找到最优策略 $pi_(theta)$：

$ tilde(theta) &= op("argmin")_(theta) bb(E)_(bold(x) tilde.op cal(D)) [ D_(upright("KL")) (pi_(theta) (dot.op|bold(x)) || pi^(""*) (dot.op|bold(x)) ) ]. $

显然该优化问题的解为

$ pi_(theta) (bold(y)|bold(x)) &= pi^(""*) (bold(y)|bold(x)) \
  &= frac(pi_(theta_(upright("ref"))) (bold(y)|bold(x)) exp (frac(1, beta) r(bold(x),bold(y))), Z(bold(x))). $

给定该方程，可用目标模型 $pi_(theta) (bold(y)|bold(x))$、参考模型 $pi_(theta_(upright("ref"))) (bold(y)|bold(x))$ 和归一化因子 $Z(bold(x))$ 表示奖励 $r(bold(x),bold(y))$：

$ r(bold(x),bold(y)) &= beta (log frac(pi_(theta) (bold(y)|bold(x)), pi_(theta_(upright("ref"))) (bold(y)|bold(x))) + log Z(bold(x)) ). $ <eq:dpo-reward-model-expression>

这很有趣：最初我们想用奖励模型 $r(bold(x),bold(y))$ 学习策略 $pi_(theta) (dot.op)$，最终却得到基于策略的奖励模型表示。将@eq:dpo-reward-model-expression 定义的奖励模型应用于 Bradley-Terry 模型以计算偏好概率（亦见第 @sec:training-reward-models 节）：

$ op("Pr")_(theta) (bold(y)_(a) succ bold(y)_(b) | bold(x)) &= upright("Sigmoid") (r(bold(x),bold(y)_(a))-r(bold(x),bold(y)_(b))) \
  &= upright("Sigmoid") (beta (log frac(pi_(theta) (bold(y)_(a)|bold(x)), pi_(theta_(upright("ref"))) (bold(y)_(a)|bold(x))) + log Z(bold(x)) ) - \
  &beta (log frac(pi_(theta) (bold(y)_(b)|bold(x)), pi_(theta_(upright("ref"))) (bold(y)_(b)|bold(x))) + log Z(bold(x)) ) ) \
  &= upright("Sigmoid") ( beta log frac(pi_(theta) (bold(y)_(a)|bold(x)), pi_(theta_(upright("ref"))) (bold(y)_(a)|bold(x))) - beta log frac(pi_(theta) (bold(y)_(b)|bold(x)), pi_(theta_(upright("ref"))) (bold(y)_(b)|bold(x))) ). $

该公式很优雅，因为它将奖励之差转化为比率函数之差，无需计算 $Z(bold(x))$。因此不再需要奖励模型，只需目标策略和参考模型即可计算偏好概率。最后可通过最小化如下 DPO 损失函数训练目标策略：

$ cal(L)_(upright("dpo")) (theta) &= -bb(E)_((bold(x),bold(y)_(a),bold(y)_(b)) tilde.op cal(D)_(r)) [ log op("Pr")_(theta) (bold(y)_(a) succ bold(y)_(b) | bold(x)) ]. $

该损失函数形式与 RLHF 训练奖励模型所用损失非常相似（见@eq:pairwise-reward-loss-expectation），但需注意这里损失依赖策略参数（即 $theta$）而非奖励模型参数（即 $phi$）。

DPO 的主要优点在于简单高效：DPO 目标非常直接，直接针对基于偏好的反馈优化，不依赖单独开发的奖励模型；此外 DPO 通常样本效率更高，因为它从固定数据集学习，无需 PPO 中计算昂贵的采样过程。这使 DPO 成为人类偏好对齐的流行方法，尤其当通过强化学习开发和应用奖励模型具有挑战性时。

DPO 可宽泛视为一种*离线强化学习*方法，训练数据预先收集固定，无探索。相比之下，PPO 等在线强化学习方法需要通过与环境交互（用奖励模型作为代理）探索新状态，也有其独特优势：在线强化学习的一个好处是允许智能体通过从实时反馈学习持续适应环境变化，即不受预收集数据静态性质限制，可发现新问题求解策略；此外探索可帮助智能体覆盖更广泛状态-动作对，从而改进泛化。这对 LLM 可能是重要优势，因为泛化被视为应用此类大模型的关键方面。

=== 自动偏好数据生成

虽然从人类偏好学习是对齐 LLM 的有效且流行方法，但标注偏好数据成本高。从人类反馈学习不仅可扩展性有限，还可能引入偏差，因为人类反馈本质主观。因此可转向 AI 反馈方法，在解决可扩展性和一致性问题同时避免人工标注员的局限。

与指令微调数据生成类似，用 LLM 生成偏好数据很直接。给定一组输入，先用 LLM 生成输出对，然后提示 LLM 在给定对应输入下判断每对输出中哪个更受偏好。下面是提示 LLM 为一对客服回答生成偏好标签的例子。

#promptbox[
  Consider a customer service scenario where a customer poses a request. You will review two responses to this request. Please indicate which response is preferred. Note that a good response should be courteous, clear, and concise. It should address the customer's concern directly, provide helpful information or a solution, and maintain a positive tone.

  Request:

  _Hello, I noticed that my order hasn't arrived yet, though it was scheduled to arrive several days ago. Could you please update me on its status? Thank you!_

  Response A:

  _I'm very sorry for the delay and understand how disappointing this can be. We're doing our best to sort this out quickly for you._

  Response B:

  _Hey, stuff happens! Your package will get there when it gets there, no need to stress._

  #underline[Response A is preferred.]
]

收集此类偏好标签后，可将其连同输入和两个回答用于训练奖励模型。当然可考虑提供若干示例或使用 CoT 等复杂提示技术提升标注性能，例如在提示中加入一个示例，展示基于 CoT 理由说明两个回答中为何偏好某个。

除偏好标签外，还可获得与每个标签关联的概率~@lee-etal:2023rlaif。一种简单方法是从 LLM 输出的概率中提取标签词元（如“A”“B”）的概率，然后用 Softmax 或其他归一化技术将这些概率重新归一化为标签上的分布。如第 @sec:better-reward-modeling 节所述，这些偏好标签概率可作为训练奖励模型的逐点监督信号。

虽然扩大 AI 数据生成很容易，确保其准确性和多样性仍至关重要。这里数据质量和多样性不仅涉及偏好标注，还涉及模型的输入和输出，因此常需使用多种技术获得大规模高质量数据。例如可通过使用不同 LLM、提示、上下文示例等生成多样模型输出和标注~@cui-etal:2024ultra。#cite(<dubois-etal:2024alpacafarm>, form: "prose") 报告成对偏好数据的变异性对于从人类或 AI 反馈训练 LLM 都很重要。

虽然从 AI 反馈学习可扩展性高且通常比人类反馈更一致，但该方法更适合有客观性能指标可用的定义良好任务；相比之下，从人类反馈学习在使 AI 系统与人类价值观、偏好及需理解细微主观语境的复杂现实任务对齐时更有优势。可结合这些方法训练同时受益于人类洞见和 AI 反馈可扩展性的 LLM。

=== 逐步对齐

到目前为止，对齐讨论主要关注使用奖励模型评估整个输入输出序列对。这些方法可轻松适配到可基于最终答案验证输出正确性的场景。例如计算数学表达式的任务中，若答案正确奖励模型可给正面反馈，错误则给负面反馈。但在许多需要复杂推理的问题中，仅检查最终结果正确性不足以学习。想象一个学生只得到一道难题的最终答案：知道最终答案对错无助于学生找出哪里出错以及如何计算正确答案；更好的方法是用逐步分解的求解过程引导学生，帮助理解这些步骤背后的概念和逻辑。

第 3 章研究了提示 LLM 明确写出中间步骤或推理过程的 CoT 方法，看到将问题分解为更小部分可使解决路径更易理解并提高输出准确性。这些方法可自然扩展到 LLM 对齐，即在推理中间步骤监督模型。考虑推理任务中 LLM 为给定输入产生一系列推理步骤 $bold(y) = brace.l overline(bold(y))_(1),...,overline(bold(y))_(n_(s))brace.r$，假设推理结果包含在最后一步 $overline(bold(y))_(n_(s))$ 中且易于验证。对该推理问题，#cite(<uesato-etal:2022solving>, form: "prose") 将 LLM 微调方法分为两类：

- *基于结果的方法*。仅在最终结果验证时进行监督，这是本章讨论的从人类反馈学习的标准方法，例如优化 LLM 最大化某种形式的奖励 $r(bold(x),bold(y))$。
- *基于过程的方法*。除最后一步外，对所有中间步骤施加监督。为此需开发奖励模型在每步给出监督信号，并设计能利用此类监督信号的损失函数。

@fig:outcome-vs-process-based-approaches 展示了一道数学问题的两个 LLM 输出。虽然两个输出最终答案都正确，但第二个输出在求解过程中有错误。基于结果的方法忽略这些错误并为整个解答给正面反馈；基于过程的方法则可考虑这些错误并对详细推理步骤提供额外指导。

#figure(
  image("../images/figure-reasoning-paths-for-process-based-approaches.svg", width: 100%),
  caption: [对一道数学问题的两个 LLM 回答。回答 1 中最终结果和所有推理步骤都正确；回答 2 中最终结果正确，但推理过程有错误（红色高亮）。基于结果的方法认为两个回答都正确；基于过程的方法可在奖励建模中考虑回答 2 的错误。],
) <fig:outcome-vs-process-based-approaches>

基于过程方法的关键挑战是需在（可能很长的）推理路径中获得步骤级反馈。可从现有数据集收集或生成与问题对应的推理路径，由人类专家为每步标注正确性标签，这些标注可直接训练 LLM 或作为奖励建模中的奖励。但实践中常采用更丰富标注~@lightman-etal:2024lets：除“正确”和“错误”标签外，步骤还可标为“中性”，表示该步技术上可能正确但在整个推理过程中仍可能有问题。此外为提升数据标注效率，可采用主动学习等技术：识别明显错误通常对从推理错误中学习贡献不大，相反标注模型自信认为正确但实际有问题的步骤往往更有效。

给定一组步骤级标注的推理路径及对应输入，可训练奖励模型提供反馈以监督策略学习。奖励模型可视为分类模型，架构可为 Transformer 解码器上堆叠 Softmax 层。第 $k$ 步，奖励模型将问题描述（记为 $bold(x)$）和目前为止生成的推理步骤（记为 $overline(bold(y))_(<= k)$）作为输入，输出标签集 $brace.l"正确", "错误"brace.r$ 或 $brace.l"正确", "错误", "中性"brace.r$ 上的概率分布。然后用学习到的奖励模型通过评估每步正确性来评估推理路径。建模正确性的一种简单方法是统计被分类为“正确”的步骤数：

$ r(bold(x),bold(y)) &= sum_(k=1)^(n_(s)) delta ("正确", C(bold(x),overline(bold(y))_(<= k))), $

其中 $C(bold(x),overline(bold(y))_(<= k))$ 表示概率最大的标签。也可用分类对数概率定义整个路径的奖励：

$ r(bold(x),bold(y)) &= sum_(k=1)^(n_(s)) log op("Pr") ("正确"|bold(x),overline(bold(y))_(<= k)), $

其中 $op("Pr") ("正确"|bold(x),overline(bold(y))_(<= k))$ 表示奖励模型生成的“正确”标签概率。奖励分数 $r(bold(x),bold(y))$ 随后可照常用于 RLHF 训练策略。

虽然这里将讨论限制在数学问题，但所述方法通用，可应用于涉及多步推理和决策的广泛任务。此外评估步骤质量时可考虑多方面而非仅正确性：例如对话系统中回答不仅要准确，还要在多轮对话中语境适当；若模型给出正确回答但在进行中的对话语境中未能保持连贯，步骤级反馈可帮助模型识别纠正此类偏差。另注意基于过程的方法与第 @sec:fine-grained-rewards 节讨论的细粒度奖励建模相关：所有这些方法本质上都旨在通过将输出分解为更小更易管理的步骤为 LLM 提供更详细监督，但基于过程的反馈更关注根据前面步骤评估当前步骤正确性，而第 @sec:fine-grained-rewards 节方法强调独立评估每步。

逐步对齐 LLM 的思想具有很大应用潜力，尤其考虑到近期 LLM 使用转向更复杂推理任务。例如 GPT o1 和 o3 模型都设计有更高级推理技术（如长内部 CoT）以解决科学和数学推理等挑战性问题~@openai:2024learning。这些任务常依赖长而复杂的推理路径，因此似乎有必要在推理过程中引入详细监督信号。此外从实践角度看，对长推理路径的有效监督不仅提升推理性能，还帮助模型消除不必要推理步骤，从而降低推理复杂度并提高效率。

=== 推断时对齐

本节到目前为止探讨了多种使模型与人类偏好和标注对齐的方法，但许多方法的一个重要局限是必须微调 LLM。对 RLHF 及其变体，用奖励模型训练 LLM 计算昂贵且不稳定，导致应用时复杂度和成本增加。此时可考虑在推断时对齐，避免额外复杂度和努力。

实现推断时对齐的一种简单方式是用奖励模型从 LLM 生成的 $N$ 个备选输出中选择最佳，称为 *Best-of-$N$ 采样*（*BoN 采样*）。BoN 采样可视为一种重排序。事实上重排序方法在机器翻译等 NLP 任务中已长期广泛使用，通常用于训练复杂模型成本高的场景；此时直接重排输出能以极低成本纳入复杂模型#footnote[重排序方法也有助于探索所谓模型错误和搜索错误，尽管这些问题在 LLM 语境中不常讨论。例如假设有一个旧模型和一个更强的新模型，可用新模型从旧模型的 $N$ 最佳列表中选择最佳输出作为预言机输出；预言机输出与原 $N$ 最佳列表 top-1 输出的性能差异反映新模型带来的性能增益：若增益显著，可说旧模型有更多模型错误；若增益小，可能说明问题在搜索错误，即未找到最佳候选。]。

BoN 采样过程中，LLM 接收输入序列 $bold(x)$ 并生成 $N$ 个不同输出序列 $brace.l hat(bold(y))_(1),...,hat(bold(y))_(N)brace.r$：

$ brace.l hat(bold(y))_(1),...,hat(bold(y))_(N)brace.r &= upright("argTopN")_(bold(y)) [ op("Pr") (bold(y)|bold(x)) ], $

其中 $upright("argTopN")$ 操作返回使 $op("Pr") (bold(y)|bold(x))$ 最大的 top-$N$ 输出。这些输出可按模型所用搜索算法（如采样或束搜索）以多种方式生成。生成 $N$ 最佳候选后，用奖励模型评估并选择最佳：

$ hat(bold(y))_(upright("best")) &= op("argmax")_(hat(bold(y)) in brace.l hat(bold(y))_(1),dots.h,hat(bold(y))_(N)brace.r) r(bold(x),hat(bold(y))). $

值得注意的是，BoN 采样结果也受 $N$ 最佳列表多样性影响，这是大多数重排序方法的常见问题。理想情况下 $N$ 最佳候选应质量较高但彼此差异足够大；在许多文本生成系统中 $N$ 最佳输出非常相似，常只差一两个词。多样性问题在 LLM 中更具挑战性，因为 LLM 生成的 $N$ 最佳输出措辞可能不同但语义往往很相似。实践中可调整模型超参数和/或使用不同 LLM 生成更多样候选用于重排；不过与许多实际系统一样，需在选择高质量候选与确保生成输出足够变化之间权衡。

BoN 采样也可用于训练 LLM。密切相关的方法是*拒绝采样*：先用奖励模型从 $N$ 最佳列表中选择“最佳”输出，然后用这些选中的输出微调 LLM。这样可用比 RLHF 简单得多的方法将人类偏好引入 LLM 训练。许多 LLM 已采用拒绝采样进行微调~@nakano-etal:2021webgpt @touvron-etal:2023llama2。

== 小结

本章探讨了一系列对齐 LLM 的技术，特别是使 LLM 遵循指令并与人类偏好对齐的微调方法。微调 LLM 的一个好处是计算高效：与基于大规模神经网络优化的预训练不同，微调是后训练步骤，计算开销较低；此外它更适合解决预训练中不易解决的问题，如人类价值对齐。对 AI 对齐的广泛关注也导致该主题研究论文激增，难以全面涵盖所有近期技术；不过我们尝试较详细介绍对齐的基本方法，如指令微调和 RLHF。

虽然本章关注 LLM 对齐技术，但*AI 对齐*一词是广泛概念，一般指确保 AI 系统行为与人类价值观、目标和期望一致的过程。AI 对齐思想可追溯到 AI 早期，一个被广泛引用的描述来自数学家兼计算机科学家 Norbert Wiener 的文章~@wiener:1960some：

#align(center)[
  _If we use, to achieve our purposes, a mechanical agency with whose operation we cannot efficiently interfere ... we had better be quite sure that the purpose put into the machine is the purpose which we really desire._
]

当时对齐尚未成为 AI 研究的核心关注，但今天它极大影响着各种 AI 系统设计。例如机器人学中对齐对确保自主机器人安全与人类及其环境交互至关重要；自动驾驶中汽车不仅需遵守交通法规，还需做出优先考虑人类安全、避免事故并处理伦理困境的复杂实时决策。

当前 AI 研究中，对齐常通过开发与真实目标类似的替代目标并引导 AI 系统朝向该目标来实现。然而设计 AI 对齐目标非常困难：一个原因是人类价值观多样且常依赖语境，难以提炼为单一普遍适用的目标函数；此外现实世界环境复杂，价值观和目标常相互冲突或随时间演变，进一步使对齐努力复杂化。即使能定义合适目标，AI 系统也可能找到非预期方式实现它，导致技术上满足目标但有害或适得其反的“未对齐”结果。

这些挑战持续推动 AI 研究朝向更对齐的系统，无论是通过开发感知世界的新机制，还是通过更高效可泛化的方法使系统适配给定任务。更重要的是，随着 AI 系统变得更强大智能，尤其近期 LLM 进展在处理许多挑战性问题时展现惊人能力，AI 对齐需求变得更加迫切。研究者开始关注 AI 安全，并警告社区需极其谨慎地开发和发布 AI 系统以防其未对齐~@russell:2019human @bengio-etal:2024managing。
