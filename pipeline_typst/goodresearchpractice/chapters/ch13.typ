#import "../template.typ": *
#import "../figures.typ": *

#chap(13, [P 值漫谈：局部证据与全局误差])

#byline([Michael J. Lew])

#affil-note(([Abstract], [M. J. Lew (\*)], [Department of Pharmacology and Therapeutics, University of Melbourne, Parkville, VIC, Australia], [e-mail: michaell\@unimelb.edu.au],))

#chap-outline((([1], [引言]), ([1.1], [关于统计学的作用]), ([2], [关于 P 值的一切]), ([2.1], [假设检验与显著性检验]), ([2.2], [相互矛盾的指示]), ([2.3], [证据是局部的；错误率是全局的]), ([2.4], [关于 P 值的尺度]), ([2.5], [统计功效与期望 P 值]), ([3], [P 值的实际问题]), ([3.1], [显著性过滤：夸大机器]), ([3.2], [多重比较]), ([3.3], [P 值操纵]), ([3.4], [什么是统计模型？]), ([4], [P 值与推断]),))

本章揭开 P 值、假设检验和显著性检验的神秘面纱，并

引入局部证据与全局错误率的概念。局部证据

蕴含于本数据之中，与本次实验所关注的假设相关，

而总体错误率则属于统计分析和抽样的属性

程序的一种属性。通过简单的例子可以说明，在进行推断时，局部证据与全局错误

率可以且应当一并考虑。本章解释了用于假设检验的实验设计的功效

分析，以及更侧重局部视角的期望 P 值。本章阐述了与多重检验、

HARKing 和 P  hacking 相关的问题，并说明在许多情况下，

它们对局部证据和全局错误率的影响是相互冲突的，而这种冲突

总可以通过重复关键实验获得的新数据集加以克服。统计学

是复杂的，科学也是如此。二者都不存在唯一的正确做法，

普遍可接受的折中方案也可能并不存在。统计学提供了种类繁多的

工具，通过校准不确定性来辅助科学推断，但统计学

通过校准不确定性来辅助科学推断的工具，但统计

推断不能替代科学推断。P 值是证据的有用指标，

理应在基础药理学家的统计工具箱中占有一席之地。

#kw-line[证据 · 假设检验 · 多重检验 · P 值操纵（P-hacking） · P 值 · 科学推断 · 显著性过滤 · 显著性检验 · 统计推断]

#sec("1", [引言])

人们普遍认为，我们正处于一场“可重复性危机”之中，而统计方法的不当应用助长、甚至导致了不可重复性（Ioannidis 2005; Nuzzo 2014; Colquhoun 2014; George et al. 2017; Wagenmakers et al. 2018）。P 值是一个“普遍存在的问题”（Wagenmakers 2007），因为它们被误解、被误用，并且回答的是一个无人问津的问题（Royall 1997; Halsey et al. 2015; Colquhoun 2014）。它们要么夸大证据（Johnson 2013; Benjamin et al. 2018），要么与证据无法调和（Berger and Sellke 1987）。更糟糕的是，“P 值操纵”（P-hacking）放大了它们固有的缺陷（Fraser et al. 2018）。看来不可避免的结论是：应当消除 P 值，代之以贝叶斯因子（Goodman 2001; Wagenmakers 2007）或置信区间（Cumming 2008），或者干脆弃之不用（Trafimow and Marks 2015）。然而，归咎于 P 值的不可重复性责任中，很大一部分是建立在普遍而有害的误解之上的。

本章旨在澄清这些误解。有人可能会说这是一种鲁莽的尝试，因为历史表明它注定要失败；说它鲁莽还因为它与关于 P 值的许多传统观念相悖，因此会被一些人视为鼓吹不当的统计实践。不过这也无妨，因为关于 P 值的传统观念在重要方面是错误的，而这些错误助长了对哪些实践才是适当的错误假定。

#subsec("1.1", [关于统计学的作用])

统计学是复杂的#footnote[就连它的语法形式也很复杂：“statistics”看起来像复数名词，但指从数据计算出的数值时为复数，指学科或数据分析方法时则为单数。]，但在药理学家所学的统计学

教科书和课程中，通常被以简单化的方式呈现。因此，那些书的读者和

那些课程的毕业生如果错误地以为统计学是一套为了获得统计上有效的统计学显著性而需要套用的规则，也应当得到谅解。说明书上说，你把数据与配方匹配，摇动手柄，然后——中了：显著，或者不显著。如果你做对了，也许还会奖励你一颗星！无论这种简单化的统计学观点多么可以理解，它的局限性都太大了。它导致人们对有限的一套方法不加思考地使用，并过度依赖熟悉却被误解的 P 值。它妨碍了在科学推断中充分利用统计思维，并让糟糕的统计学为错误的推断背书。我们必须追求的不仅仅是统计学课程中对配方的死记硬背，因为统计学并不简单，而好的科学更难。因此，我把这样一个观念作为工作假设：优秀的科学家能够应对统计思维的复杂精妙之处。

我事先承认，要做出科学推断，并不一定非要有统计推断。例如，如果结果可以用“肉眼冲击检验”来处理，那就几乎不需要正式的统计分析。#footnote[换言之，就是一眼就能看穿、直击你双目之间的结果。在澳大利亚的习惯说法中，眼间撞击试验就是“明摆着的”试验。] 然而，

借助统计学，科学推断可以更加可靠地作出，因为统计学提供了一套丰富的工具来校准不确定性。统计分析在不确定程度相对均衡的朦胧“或许区”尤其有用——在这个区域，科学家最容易被偏倚左右，将噪声内的随机偏差过度解读。一项实施良好的统计分析所带来的额外洞见，可以防止人们出于想要发现某种值得注意之物的愿望而过度解读，从而减少错误结论的数量。

更充分地利用统计学方法确实有助于使药理学家出丑的次数减到最少，其途径是减少药理学期刊中假阳性结果的数量，并由此减少未能转化为治疗药物的有缺陷的先导化合物的数量（Begley and Ellis 2012）。然而，即便是最恰当地应用最适宜的统计学方法，也未必能如人们所设想的那样大幅提高已发表结果的可重复性，因为并非每一个未能被重复的结果都是假阳性，也并非每一个错误的结论都能通过更好的统计推断得以避免。

基础药理学研究通常使用生物学模型进行，例如细胞系、组织样本或实验动物，因此即使原始结果并非假阳性，当使用不同模型进行重复研究时也可能失败（Drucker 2016）。当原始结果关键性地依赖于未被识别的方​​法学细节，或依赖于

诸如抗体之类的试剂——这些试剂的特性可能随时间或来源而变化——时，重复研究也可能失败（Berglund et al. 2008; Baker and Dolgin 2017; Voelkl et al. 2018）。正是这类不可重复性（而非假阳性）导致了许多已发表的先导化合物未能转化为临床靶点或治疗药物（另见“为转化研究构建稳健性”一章）。这里所作的区分在于：假阳性推断缺乏“内部效度”，而可推广性失败缺乏“外部效度”，尽管后者本身是正确的。这是一个重要的区分，因为前者可以通过更恰当地使用统计学方法加以减少，而后者则不能。

统计学固有的客观性可以使我们出丑的次数减到最少，但仅仅做统计是不够的，因为统计学并不是一套供科学家遵循以自动作出科学推断的规则。要从经过校准的统计推断走向关于真实世界的可靠推断，就必须对统计分析进行解读；而且要有思想地、在对所用工具的特性以及所探测的真实世界系统性质有充分认识的情况下进行解读。有些研究人员可能会因为统计学无法提供这种确定性而感到不安，因为他们只想被告知他们的最新结果是否“真实”。无论把推断的责任推给统计学多么诱人，科学家所寻求的答案都无法仅靠统计学来给出。

#sec("2", [关于 P 值的一切])

P 值并非一切，但它也绝非可有可无。统计学中有许多有用的程序和工具并不涉及或不提供 P 值，但 P 值仍是基础药理学研究论文中使用最为广泛的推断统计量。

P 值不仅鲜有人为之辩护，反而常常遭到嘲讽（如 Berger and Sellke 1987; Lecoutre et al. 2001; Goodman 2001; Wagenmakers 2007）。即便如此，仍有人支持至少在附带某些注意事项的前提下继续将 P 值用于某些目的（如 Nickerson 2000; Senn 2001; García-Pérez 2016; Krueger and Heck 2017）。一个关键的注意事项是，必须清楚区分两类用法：一是将 P 值二分化为“显著”或“不显著”（通常基于设在 0.05 的阈值），二是实际给出的具体数值 P 值所承载的证据含义。前者来自假设检验，后者来自显著性检验。与许多读者所认为的和被教授的情况相反，二者并非同一回事。或许可以说，为保持显著性检验与假设检验之间明确区分而进行的斗争早已失败，但我在此必须继续这场斗争，因为这一区分对于理解 P 值的正确使用与误用至关重要。详细论述还可见

其他文献（Huberty 1993; Senn 2001; Hubbard et al. 2003; Lenhard 2006; Hurlbert and Lombardi 2009; Lew 2012）。

#subsec("2.1", [假设检验与显著性检验])

在比较显著性检验与假设检验时，习惯上指出前者是“Fisher 式”的（或者，也许是“新 Fisher 式”的（Hurlbert and Lombardi 2009）），而后者是“Neyman–Pearson 式”的。R.A. Fisher 并未发明显著性检验本身——Gossett 在 Fisher 的职业生涯开始之前就发表了后来成为 Student t 检验的方法（Student 1908），甚至那也还不是最早的例子——但 Fisher 确实通过其著作《研究工作者用统计方法》（Statistical Methods for Research Workers，1925）有效地推广了显著性检验的使用，并且将 P < 0.05 作为“显著性”标准的惯例也归功于（或归咎于！）他。需要注意的是，Fisher 的“显著”所指的是值得进一步考虑或研究之类的含义，这与将同一个词用于假设检验结果时所表示的含义不同。假设检验出现得较晚，始于 Neyman 和 Pearson 1933 年的论文，该文阐述了假设检验二分化的运作方式，并引入了“第一类错误”（假阳性错误；I 型错误）和“第二类错误”（假阴性错误；II 型错误）的概念，以及统计功效概念的形式化。

Neyman–Pearson 式假设检验不仅仅是一种简单的统计计算。它还是一种恰当地涵盖了实验规划和实验者行为的方法。在实验进行之前，实验者根据可接受的假阳性（即 I 型）错误率选择 α，即检验统计量分布中临界区域的大小，并根据可接受的假阴性（即 II 型）错误率设定样本量。实际上，样本量、功效#footnote[实验的“功效”等于 1 减去假阳性错误率，但它是真实效应量的函数，后文将对此加以解释。]和 α 相互权衡，以获得一项实验设计

并配以成本与错误率之间的适当组合。为使该程序的错误率得到良好校准，样本量和 α 必须在实验实施之前设定，这一细节常被药理学家忽视。实验完成并取得数据之后，检验的具体操作就是判定检验统计量的观测值是否落在由统计模型和原假设所给出的抽样分布下的预定临界区域内。当检验统计量的观测值落入临界范围时，结果为“显著”，分析者拒绝原假设。当检验统计量的观测值落在临界范围之外时，结果为“不显著”，原假设不被拒绝。

在当前实践中，将结果二分划分为显著与不显著，最常依据的是观测 P 值小于或大于

0.05 这一常规阈值，因此我们熟悉的是当 α = 0.05 时 P < 0.05 的表述。检验统计量落入临界范围与 P 值小于 α 之间的一一对应关系意味着这种做法本质上并无问题，但将 P 值作为假设检验的中间量会掩盖检验的本质，并助长显著性检验与假设检验的混同。

经典的 Neyman–Pearson 假设检验是一种接受程序，或称决策论程序（Birnbaum 1977; Hurlbert and Lombardi 2009），它既不需要也不提供 P 值。其输出是一个二元决策：要么拒绝原假设，要么不能拒绝原假设。相比之下，Fisher 的显著性检验给出的 P 值编码了数据中反对原假设的证据，但并不直接给出决策。P 值是当原假设为真时，观测到与所观测数据同样极端或更为极端的数据的概率。该概率由某种统计模型生成或确定，因此我们实际上应当在定义中加入“根据统计模型”这一短语。在 Fisher 传统中4，P 值是按证据意义来解读的：

根据统计模型，P 值越小，反对原假设的证据越强，原假设越难以成立。观测到的 P 值不附带任何行为或推断上的后果，也无需施加任何阈值，因为 P 值是一个连续指标。

在实践中，P 值的概率性质已被证明难以使用，因为人们往往错误地以为 P 值衡量的是原假设的概率或作出错误决策的概率——似乎相比于“当原假设为真时根据统计模型观测到同样极端或更为极端的数据的概率”这一拗口表述，他们更偏爱任何一种更值得关注或更简短的“概率”。所幸，P 值在任何常规用法中都不需要被解释为概率。我的建议是，忘掉 P 值可以被定义为概率这件事，而把它们视为数据惊人程度或异常程度的指标：P 值越小，与原假设为真时统计模型所预测的结果相比，数据就越令人意外。

显著性检验与假设检验的输出表面上看似乎等价（显著性水平和 P 值），这可能会助长二者的混淆，但教科书作者往往更助长了这种混淆，甚至到了提出一种兼具二者特征的混合方法的地步。这一问题根深蒂固：当 Neyman 和 Pearson 于 1933 年发表其假设检验时，人们立刻假定他们的检验是 Fisher 显著性检验的扩展。哲学与理论基础上的实质性差异很快为两位主角所察觉，Fisher 与 Neyman 之间由此发展出一种持久而激烈的个人恩怨（Lenhard 2006; Lehmann 2011）。这场恩怨很可能是造成今日之混乱的原因之一，因为有人指出，统计学教科书的作者们避免在这场恩怨中选边站——鉴于两位主角的激烈言辞和强势个性，这是一种可以理解的反应——要么只介绍其中一种方法而不提及另一种，要么将二者混杂在一起呈现（Cowles 1989; Huberty 1993; Halpin and Stam 2006）。

无论这种混淆的起源如何，显著性检验与假设检验在教科书中很少被作为不同的替代方案加以解释，这一事实使许多人错误地假定"显著性检验"与"假设检验"是同义词。它还促使人们使用二者的混合体，通常称为 NHST（原假设显著性检验）。NHST 一直遭到讥讽，例如被斥为"自相矛盾的杂烩"（Gigerenzer 1998）和"拼凑而成的框架"（Krueger and Heck 2017, p. 1），但各种版本的 NHST 仍比精心构建的假设检验与显著性检验的组合更为常见。NHST 的使用者几乎普遍假定自己"做得对"，而"P 值即 NHST"这一假定也持续存在，且大多不为人所注意，尤其是在那些大声疾呼废除 P 值的人的评论中。因此，我觉得有必要再添一个贬损性绰号：NHST 就像一只反体鸭嘴兽。鸭嘴兽曾一度被讥讽为赝品#footnote[嗯，这是传统看法，但可能有所夸大。对“鸭嘴兽”的首次科学描述是在英国由 Shaw and Nodder（1789）做出的，他们写道：“在所有已知的哺乳动物中，它的外形似乎最为奇特；它呈现出鸭喙完美地嫁接到四足动物头上的模样。这种相似如此精确，以至于乍看之下，自然会让人联想到某种以人工手段制造的欺骗性标本”。即便 Shaw 和 Nodder 真曾以为它是赝品，这种想法也没有持续多久。]——一种由数种动物器官拼凑而成的复合生物——

但它是一种真实的动物，虽稀有却美丽，且完美地适应了其生态位。常见的 NHST 被众多使用者视为一种正当的统计程序，但事实上，它是一个丑陋的复合体，几乎不适应于所有分析目的。

#subsec("2.2", [相互矛盾的指示])

没有人应当再使用 NHST，但我们究竟应该使用假设检验还是显著性检验？答案应当取决于你的分析目标是什么，但在实践中，它往往更多取决于你问的是谁。并非所有建议都是好建议，甚至专家们也未达成一致。对美国统计协会（ASA）关于 P 值的官方

声明所作出的回应就是一个例证。针对人们对 P 值误用与误解的广泛担忧，ASA 召集了一组专家来研究这些问题，并合作起草一份关于 P 值的官方声明（Wasserstein and Lazar 2016）。受邀撰写的评论与最终声明一同发表，即便粗略浏览这些针对该声明的评论，也能发现其中的疑虑与分歧。鉴于大多数评论出自专家组参与者之手，这种不安与异议恰恰印证了这一主题的难度。这也应当提示读者：他们对 P 值的实际使用熟悉，并不足以保证他们真正理解了 P 值。

ASA 关于 P 值的官方声明列出了关于 P 值与科学推断的六条编号原则：

1. P 值可以表明数据与某一特定统计

模型之间的不相容程度。2. P 值并不衡量所研究假设为真的概率，也不衡量

数据由随机偶然产生的可能性。3. 科学结论以及商业或政策决策不应仅

基于 P 值是否通过某一特定阈值。4. 恰当推断要求完整报告与透明度。5. P 值或统计显著性并不衡量效应量的大小或

结果的重要性。6. 就其本身而言，P 值并不能为关于某一

模型或假设的证据提供良好的度量。

这些原则都站得住脚——有些直接源自 P 值的定义，有些则是关于形成和报告科学结论的显而易见的好建议——但声明中甚至根本没有提及假设检验和显著性检验，因此它并未直接回答我在本节开头提出的问题：我们应当使用显著性检验还是假设检验。尽管如此，该声明提供了一个有用的视角，并且在这一问题上并非完全中立。它在原则 3 中反对使用阈值，该原则指出“科学结论以及商业或政策决策不应仅基于 p 值是否通过某一特定阈值”。没有阈值我们就无法使用假设检验。为避免任何读者以为其意图是不得使用 P 值，我指出 ASA 文件中对这一原则的解释性说明是这样开头的：

“明线规则”（Bright-line rule）是一个美国法律术语，指通过确立一条明确的、

#figimg("13.1", [P = 0.04 与 P = 0.06 并没有太大差别。左图与右图为编造的伪数据，用于使独立样本 Student t 检验分别得出单尾 P = 0.06（左）与 P = 0.04（右），每组 n = 5。y 轴为任意标度的测量值], "figures/f13_1.png", width: 86%)

基于客观因素作出的统一裁决。换言之，为了一致性与简洁性，情境的微妙之处与主观因素均被忽略。这样的规则在法律情境中或许有用，但它听起来并不像是一种适合作为科学推断基础的考量方式。因此，令人遗憾的是，机械的明线规则在基础药理学研究中如此频繁地被使用，而更糟糕的是，《英国药理学杂志》（British Journal of Pharmacology）的作者须知还要求这样做：

该指南的更新版本保留了这些要求（Curtis et al. 2018），但由于这是一条糟糕的要求，我提出三点反对意见。第一，例行使用任意的 P 值阈值来宣布结果显著，是在 P 值“足够小”与“不够小”之间强行做出全有或全无的区分，从而几乎忽略了 P 值所承载的全部证据内容。显著性阈值的任意性是众所周知的，其根源在于 P 值尺度上并不存在自然的截断点或拐点。如果有人还不信这一点有多重要，那么请注意：P = 0.06 的结果所包含的证据，与 P = 0.04 的结果所包含的证据之间的差异，并不足以支持相反的结论（图 1）。

对使用 P < 0.05 阈值这一要求的第二点反对意见是，只关注结果高于还是低于阈值，会使分析者对样本之外的信息视而不见。如果统计程序说弃用原假设（或不弃用），那么这一统计决策似乎就压倒并使得对证据、理论或科学价值的任何进一步考量都变得多余。这相当危险，因为所有相关材料都应被考虑并整合进科学推断之中。

第三点反对意见涉及达到该阈值所需的证据强度：《英国药理学杂志》的这条要求为基于

相对较弱的证据提出主张提供了许可。⁶ 当 P 值接近 0.05 时，对原假设

的证据性不利程度，若以似然比或贝叶斯因子来看，是出人意料地弱的（Goodman and Royall 1988; Johnson 2013; Benjamin et al. 2018），这种弱性仅通过“目测”即可确认（图 1）。

与弱证据相对应的固定阈值有时可能是合理的，但往往并非如此。正如 Carl Sagan 所言：“非凡的主张需要非凡的证据”。#footnote[这句话出自 1980 年的电视系列片《宇宙》（Cosmos），但可能源自 Laplace（1812），他写道：“非同寻常的主张所需要的证据分量必须与其奇特性相称”。［此为译文，原文为法语］。] 可以通过在提出非凡主张时设定

更低的阈值来克服最后这一点反对意见，但《英国药理学杂志》的要求坚持对整个研究中的所有检验适用同一阈值，从而排除了这种选择。

曾有研究者郑重提议将默认阈值降至 P < 0.005（Johnson 2013; Benjamin et al. 2018），但即便这能缓解证据薄弱的诟病，也无法解决将结果二分法为显著与不显著所带来的全部问题，该提议的众多作者对此也予以承认。

《英国药理学杂志》（British Journal of Pharmacology）是否应当强制执行其关于使用固定显著性阈值的 Neyman–Pearson 假设检验的指南？绝对不应。实验室药理学家通常应避免使用这类检验，因为它们并不适合基础药理学研究的实际情形。

假设检验的缺陷在于它给出的是全或无的结果，并导致对实验的“一次定终身”式反应。所谓全或无，是因为显著或不显著的结果是非此即彼的二分结果；所谓一次定终身，是因为一旦作出拒绝原假设的决定，就几乎没有明显理由再以相同或不同的方式重新检验该原假设。经典 Neyman–Pearson 假设检验框架内不存在将结果视为暂时性结果的机制。这在经典随机对照临床试验（RCT）的背景下并不特别成问题，因为 RCT 通常只有在临床前研究解决了相关生物学问题之后才开展。这使得研究的科学目标可以很单纯——其设计旨在为主要的科学问题提供确定性答案。因此，全或无、一次定终身的假设检验适合于 RCT。#footnote[临床试验有时会被汇总于荟萃分析中，但荟萃分析合并的基础是各试验所观察到的效应量和样本量，而不是被二分化的“显著”或“不显著”的结果。]然而，大多数基础药理学

实验室研究与 RCT 并无多少共同之处，因为它们由一系列相互关联、相互联系的实验组成，这些实验以不同方式共同支持主要推断。例如，一项基础药理学研究通常包括验证实验方法和试剂的实验、一种或多种药物的浓度-

反应曲线、阳性和阴性对照，以及服务于研究主要目的的其他辅助实验。所谓“主打”实验（假设存在这样一个实验）的设计及其结果的解释依赖于这些辅助实验的结果；即便只有一个科学假设，也可能利用研究中的观察结果以多种方式加以检验。正是所有实验的综合结果才构成科学推断的依据。假设检验全或无、一次定终身的结果，对基础研究的适用性不如对临床试验。

药理学实验室实验在另一些与统计方法选择相关的方面也不同于 RCT。与 RCT 相比，基础药理学研究成本非常低，实验可极快完成，结果几乎可立即用于分析。这些优势意味着药理学家可根据同一项研究中已获得的结果来设计该研究中的部分实验，#footnote[是的，在“适应性”临床试验中也会这样做，但它们并非此处作为对照的原型 RCT。]因此基础药理学

合乎逻辑的研究往往包含初步研究或探索性研究。基础研究与临床试验在错误推断的后果上也有所不同。随机对照试验（RCT）中的假阳性结果可能会因促使人们采用一种无效疗法而造成极大危害，但在更为初步的基础药理学研究领域，假阳性结果对更广泛世界的影响可能相对较小。可以认为，适用于临床试验领域的防止假阳性结果的统计学保护措施，在基础研究领域可能并不适用。本章后文将举例说明这一观点。

基础药理学研究的多面性意味着，产生二分类“是或否”结果的统计学方法，其相关性不如在典型 RCT 中那样强。从基础药理学实验得出的科学结论，应建立在对整套结果连同其他任何相关信息（包括既有证据和理论）进行深思熟虑的考量之上。二分类的“全或无”、一次性假设检验不太适应基础药理学实验的需要，而且很可能也不太适应大多数基础科学研究的需要。科学研究依赖于对证据的细致评估，而假设检验并不能充分支持这种评估。

#subsec("2.3", [证据是局部的；错误率是全局的])

理解 Fisher 显著性检验与 Neyman–Pearson 假设检验之间差异的一种方法，是认识到前者支持“局部”推断，而后者旨在防范“全局”长期错误。显著性检验的 P 值之所以是局部的，是因为它是这些数据中反对这一原假设的证据的一个指标。相比之下，关于

拒绝原假设的假设检验决策之所以是全局的，是因为它基于一个不参照观测数据设定的参数 α。假设检验的长期表现是程序本身的一种属性，与任何特定数据无关，因此是全局的。局部证据；全局错误。这并不是缺乏历史依据的归因，因为 Neyman 和 Pearson 明确表示他们更偏好全局错误保护而非局部证据，并阐明了他们设计假设检验的目标：

局部属性或信息与全局属性或信息之间的区别相对鲜为人知，但 Liu 和 Meng（2016）对局部/全局之分进行了更为技术性且更完整的讨论，用“个体化的”和“相关的”来描述局部，用“稳健的”来描述全局。他们证明了相关性与稳健性之间存在权衡，这需要分析者自行做出判断。简言之，具有良好长期误差性质的方法无疑是我们所期望的，但仅关注全局会使我们对与推断相关的局部信息视而不见。《英国药理学杂志》（British Journal of Pharmacology）的投稿须知是不恰当的，因为它完全着眼于全局，而且将每项实验结果二分法地划分为显著与不显著会妨碍深思熟虑的推断。

关于统计检验的许多争论与争议都围绕着一些或许可以通过局部与全局之分来阐明的问题，因此下文将反复提及这一区分。

#subsec("2.4", [关于 P 值的尺度])

为了能够安全地解读 P 值的局部、证据性含义，药理学家应当理解其尺度。正如药理学家非常熟悉的 EC50 一样，P 值也具有有界尺度，而且与 EC50 的情况一样，对 P 值进行几何（或对数）尺度化是合理的。P 值与对立假设证据的直观尺度之间的非线性关系可以从图 2 中窥见一斑。当然，对 P 值的证据含义进行几何尺度化意味着证据的描述语也应相应地尺度化，因此图 3 提出了这样一种尺度，其中 0.05 左右的 P 值被称为“微不足道”，以反映图 2 中条件 A 与对照之间真实差异的证据相对不那么令人信服。

#figimg("13.2", [简单证据的样貌。这些伪数据经人工设计，使独立样本 Student's t 检验（每组 n = 5）的单尾 P 值从 0.05 到 0.0001。最左侧的一组数值为对照，其他各组均与之比较；伪数据集 A、B、C 和 D 是通过对单一数据集进行算术调整而生成的，以获得所示的 P 值。y 轴为任意尺度的度量], "figures/f13_2.png", width: 86%)

#figimg("13.3", [P 值的证据性描述语。对立假设证据的强度随 P 值变小而呈半几何尺度变化。请注意，这些证据强度的描述语仅作示意之用，例如，若以为 P 值 0.001 在任何情况下都表示对立假设具有中等强度的证据，那将是一种错误], "figures/f13_3.png", width: 84%)

细心的读者会注意到，图 1、图 2 和图 3 中的 P 值都是单尾的。已发表的 P 值所采用的尾数并不一致，常常不作说明，而一个 P 值应当采用几尾也存在争议（例如参见 Dubey 1991; Bland and Bland 1994; Kobayashi 1997; Freedman 2008; Lombardi and Hurlbert 2009; Ruxton and Neuhaeuser 2010）。关于 P 值尾数的争论常常因局部考量与全局考量的差异而混淆不清。支持双尾的最有力理由与全局错误率有关，这意味着它们只适用于在假设检验中被二分为显著与不显著的 P 值。当 P 值被用作证据的指标时，这些理由可以放心地

忽略，因此我建议在药理学实验的一般应用中采用单尾 P 值——只要 P 值被解释为证据，而不是作为决策的替代物。（无论采用哪种方式，都应当始终说明尾数。）

#subsec("2.5", [统计功效与期望 P 值])

Neyman–Pearson 假设检验是一种决策程序，在若干假设条件下可以成为一种最优程序。这种最优性仅限于以下意义：对于任何指定的假阳性错误率，当原假设为假时，最小的样本能给出最高的拒绝原假设的功效。为实现这种最优性，需要在实验前通过功效分析来选择实验样本量和 α，并考虑两种指定类型错误的代价以及可能获得正确决策的收益。换言之，实验设计中内置了一个损失函数。然而，在临床试验领域之外，似乎很少有药理学家以这种方式设计实验。例如，一项针对发表于 Nature Medicine 的 22 篇基础生物医学研究论文的研究发现，其中没有一篇提及用功效分析来设定样本量（Strasak et al. 2007）；而对 British Journal of Pharmacology 最近一期（2018 年，第 175 卷第 17 期）研究论文的简单调查也给出了类似的情况：在 11 篇以 P < 0.05 作为统计学显著性标准的研究论文中，只有一篇明确说明了功效分析。值得注意的是，所有这些 BJP 论文都在方法部分声称遵循了实验设计与分析的指南，而这些指南将这一点列为首要要点：

Journal of Pharmacology and Experimental Therapeutics 最近一期（2018 年，第 366 卷第 3 期）同样如此，其 9 篇研究论文均未提及功效或样本量确定，尽管这些论文的作者都不需要为迎合要求这一点的指南而敷衍表态。

实际上，功效分析并不总是必要或有益的。对于更关注假设生成而非假设检验的初步实验或探索性实验，它们没有明确的作用，而发表于基础药理学期刊的实验中有很大一部分在性质上属于探索性或初步性的。尽管如此，这里仍对它们作详细描述，因为经验表明，许多药理学家觉得它们难以理解，而且它们对于规划验证性实验非常有用。

对于像 Student t 检验这样的简单检验，用于确定样本量的实验前功效分析很容易进行。Student t 检验的功效取决于：(1) 预先确定的可接受假阳性错误率 α（α 越大

功效越高）；(2) 真实效应量，我们将其记为 δ（δ 越大，功效越高）；(3) 总体标准差 σ（σ 越小，功效越高）；以及 (4) 样本量（n 越大，功效越高）。功效检验的常用做法是设定感兴趣的效应量和期望的最低功效，比如我们希望在预期标准差 σ = 2 的系统中检出 δ = 3 的真实效应。名为 R 的免费软件#footnote[www.r-project.org.]有一个函数 power.t.test()，它

给出如下结果：

按惯例将样本量向上取整至下一个整数，因此每组样本量将为 7。

虽然像这样的单点功效分析简单直接，但与分析者所提供的信息相比，它提供的信息相对较少，而且其输出结果特定于所指定的效应量——而这个效应量往往是不得不“猜测”出来的而非估计得到的，因为它正是作为研究对象的未知量。功效对效应量的图所提供的信息远比传统功效检验给出的点值丰富（图 4）。这些图形化的功效函数清楚地展示了样本量、效应量与假阴性结果风险（即 1 减去功效）三者之间的关系。

有些实验者在观察到的 P 值大得不尽如人意时，会忍不住进行实验后功效分析。他们想要回答样本量本应多大的问题，于是代入观察到的效应量和标准差，算出一个更大的样本量——总是更大——这个样本量或许本可以让他们得到所期望的小 P 值。他们随后的解释便是：要不是实验的功效不足，结果本应具有显著性。这种解释忽略了一个事实：观察到的效应量可能被夸大了，或者观察到的标准差可能被低估了，而且

效应量 ( / ) 效应量 ( / )

#figimg("13.4", [α = 0.05 和 0.005 时的功效函数。独立样本单侧 Student t 检验的功效表示为标准化真实效应量 δ /σ 的函数，样本量（每组）从 n = 3 到 n = 40。注意 δ = μ1  μ2 和 σ 是总体参数而非样本估计值], "figures/f13_4.png", width: 86%)

原假设可能是真的！这种做法通常是不恰当的且危险的（Hoenig and Heisey 2001）。观察到的 P 值与实验后功效之间存在一一对应关系，无论样本量多大，大于期望值的 P 值总是对应于观察效应量下的低功效，无论原假设是真还是假。功效分析在实验设计中是有用的，而非用于解释实验结果。

功效分析与二分化的 Neyman–Pearson 假设检验紧密相关，即便像图 4 那样将其扩展以给出完整的功效函数也是如此。然而，还有一种更贴近 Fisher 显著性检验的替代方法——这一方法更契合证据收集的目标。这种替代方法是绘制平均期望 P 值随效应量和样本量变化的函数图（Sackrowitz and Samuel-Cahn 1999; Bhattacharya and Habtzghi 2002）。中位数比均值更为相关，这既因为期望 P 值的分布非常偏斜，也因为中位数值提供了一种便利的解释：观测到的 P 值落在其两侧的概率各为 50%。一张展示期望 P 值第 90 百分位数的等价图则为实验样本量规划提供了另一种选择（图 5）。

《英国药理学杂志》是否应当强制执行其功效指南？总体而言不必，但药理学家在设计某些实验时应使用功效曲线或期望 P 值曲线，并且在使用时应当加以说明。对于旨在得出确定性、决定性结论的实验，用于样本量确定的功效分析非常重要，这也是为何在规划临床试验时要详细考虑样本量。尽管如上文所述，基础药理学研究论文中的大多数实验并非如此，但即便是初步实验也应在一定程度上加以规划，而功效曲线和期望 P 值曲线在这类工作中都很有用。

效应量（ / ） 效应量（ / ）

#figimg("13.5", [期望 P 值函数。由独立样本 Student's t 检验所得的期望 P 值表示为标准化真实效应量 δ /σ 的函数，样本量（每组）从 n = 3 到 n = 40。左图显示期望 P 值的中位数（即第 50 百分位数），右图显示第 90 百分位数。对于相应的样本量和效应量，可以预期 50% 的观测 P 值将落在中位线以下，90% 将落在第 90 百分位线以下。虚线表示 P = 0.05 和 0.005], "figures/f13_5.png", width: 86%)

#sec("3", [P 值的实际问题])

上节讨论了关于 P 值本质的最基本误解，但 P 值的批评者通常关注的是其他重要问题。在本节中，我将讨论显著性过滤、多重比较以及某些形式的 P  hacking（P 值操纵），并且我需要立即指出，大多数问题并非 P 值所特有，尽管其中一些问题是由将 P 值不幸地二分为显著与不显著所导致的。换言之，P 值的实际问题在很大程度上是与 P 值误用以及总体上草率的统计推断相关的实际问题。

#subsec("3.1", [显著性过滤：夸大机器])

人们很自然地会认为，在实验中观察到的效应量是真实效应量的良好估计，一般而言这可能是对的。然而，在一些常见情形下，观察到的效应量会持续高估真实效应量，有时甚至严重高估。这种高估取决于以下事实：夸大真实效应的实验结果更有可能具有统计学显著性，而我们更关注显著的结果，也更有可能报告它们。这一问题的关键在于对结果的一个子集——显著结果——的选择性关注，因此这一过程被恰当地称为显著性过滤。

如果抽样机制中没有任何异常，11 样本均值

是总体均值的无偏估计量，基于样本的标准差也近乎是总体标准差的无偏估计量。#footnote[方差是无偏的，但通过非线性平方根变换得到标准差会破坏这种无偏性。由小样本计算出的标准差倾向于低估真实标准差。例如，若真实标准差为 1，则 n = 5 的样本所观测到的标准差的期望平均值为 0.94。]因此我们

可以假定，平均而言，样本均值能为总体参数提供一个合理的“粗略估计”，观察到的标准差在一定程度上也是如此。对于所有样本的平均而言确实如此，但这一性质不能可靠地适用于任何特定样本。如果某个样本之所以受到关注，是因为它“具有统计学显著性”，那么该样本就可能对真实效应给出夸大的图景。这一现象通常称为显著性过滤。其作用方式相当容易描述，但如同往常一样，在其解释上存在一些复杂性。

假设我们能够从一个均值为 μ = 1、标准差为 σ = 1 的正态分布总体中，每次以 n = 5 的随机样本进行 100 次实验。我们预期，平均而言，样本均值 x 会围绕真实值 1 呈对称散布，基于样本的标准差 s 会围绕真实值 1 散布，尽管略有不对称。一组与该情形相符的 100 次模拟恰好显示了这一结果（见图 6 左图），x 的中位数为 0.97，s 的中位数为 0.94，两者分别接近理论期望值 1 和约 0.92。如果我们只关注观察到的 P 值小于 0.05 的结果（原假设为总体均值为 0），就会得到不同的图景，因为这些数值存在严重的偏倚（见图 6 右图）。在“显著”结果中，样本均值的中位数为 1.2，标准差的中位数为 0.78。

在这些模拟中，“显著”结果里均值和标准差的系统性偏倚看起来可能不算太严重，但通常将效应量按标准化比值 x /s 进行标度，#footnote[该比值通常称为 Cohen's d。药理学工作者不必理会 Cohen 关于小、中、大效应量的规定（Cohen 1992），因为这些规定远小于基础药理学实验中常见的效应。]而“显

著”结果中该比值的中位数比正确值足足大出 50%。更有甚者，样本越小、真实效应量越小、“显著性”的 P 值阈值越低，偏倚就越严重。

值得注意的是，即便是图 6 中效应量夸大最极端的结果——550%——在 Neyman–Pearson 假设检验框架内也不会被算作错误！它既不会导致对真原假设的错误拒绝，也不会导致对假原假设的不当未能拒绝，因此它既不是 I 类错误，也不是 II 类

样本均值，x　样本均值，x

标准差，s　标准差，s

#figimg("13.6", [显著性过滤器。图中圆点为从均值为 μ = 1、标准差为 σ = 1 的正态分布总体中抽取的 n = 5 个样本的均值与标准差。左图显示全部 100 个样本，右图仅显示 P \< 0.05 的结果。竖线和横线表示真实参数值。“显著”结果倾向于高估总体均值并低估总体标准差], "figures/f13_6.png", width: 86%)

误差。但它属于某种类型的误差，即对效应量大小的实质性估计误差。type M 误差（type M error）一词正是为此类误差而提出的（Gelman and Carlin 2014）。type M 误差既可能是低估，也可能是高估，但无论从理论上（Lu et al. 2018）还是从实践上看（Camerer et al. 2018），高估都更为常见。

显著性过滤器所致的效应量夸大，并非抽样、显著性检验或 P 值的结果，而是对所有结果中的一个子集——即“显著”子集——给予格外关注的结果。

显著性过滤器带来一种特殊的困难。它导致在平均值意义上的夸大，但任何具体结果无论是否“显著”，都可能相当接近正确的效应大小。例如，一个实际观测到的样本均值 x = 1.5 可能是对 μ = 1 的高估，可能是对 μ = 2 的低估，也可能非常接近 μ = 1.4；在不知道 μ 的情况下无法确定究竟是哪种情况，而如果 μ 是已知的，那么这项实验很可能一开始就没有必要进行。这意味着 type M 误差的可能性笼罩着任何因 P 值较小而引人关注的实验结果，在样本量较小时尤其如此。要更有信心地认为某个特定显著结果接近世界的真实状况，唯一的方法就是重复实验——第二次结果并非经由显著性过滤器筛选而出，因此其结果并不会带有高于平均水平的夸大风险，而整体推断可以由这两次结果共同提供信息。当然，旨在重复或复核某一有趣发现的实验应当考虑到可能的夸大，并在设计时赋予其比原始实验更高的统计功效。

#subsec("3.2", [多重比较])

多重检验是全局考虑与局部考虑之间的张力最为突出的情形。这也是 XKCD.com 上那张著名的糖豆漫画让人难以抗拒的情形（图 7）。漫画描绘的情景是：人们怀疑糖豆会导致痤疮，但一项检验发现“糖豆与痤疮之间没有关联（P > 0.05）”，于是便考虑是否只有某种颜色的糖豆才会导致痤疮。20 种颜色的糖豆分别独立接受检验，只有绿色糖豆的结果显著，“（P < 0.05）”。漫画结尾的报纸标题只提及绿色糖豆的结果，而且是以夸大其词的确定性来报道的。对该漫画的通常解读是，绿色糖豆的显著结果很可能是假阳性，因为毕竟当原假设为真时，以 P < 0.05 为阈值的假设检验平均每 20 次就会产生一次假阳性结果。

假设检验的次数越多，其中某一次产生假阳性结果的风险就越高。教科书对多重比较的应对方式是引入“校正”，即根据同一检验族中的检验次数调整阈值，以控制总体最大假阳性错误率，从而防止族系假阳性错误率被抬高。Bonferroni 校正是最广为人知的方法；虽然还有几种表现略好的替代“校正”方法，但没有一种像它那样简单。对漫画中这一检验族做 Bonferroni 校正，可将每次假设检验的显著性阈值设为 0.05/20 = 0.0025，从而把总体假阳性错误率维持在 5%。#footnote[你可能会注意到，此处忽略了不涉及颜色的第一次软糖豆试验。对于在多重性校正的意义上究竟哪些实验构成一个“族”，并没有固定的规则。]必须指出，这种保护并非没有代价，

因为多重性校正总是会削弱分析的统计功效。

我们无从得知绿色糖豆与痤疮之间这种“显著”关联能否经受住 Bonferroni 校正，因为原文并未给出实际的 P 值，#footnote[这有助于说明以报告“P 小于某值”代替实际 P 值这一做法的不足之处的一个方面。]但举例来说，一个低至 0.003 的 P 值作为显著性检验的结果已相当令人鼓舞，

按 Bonferroni 校正却会被判为“不显著”。这样的结果会让我们陷入两难，因为局部证据所支持的推断会显然与全局错误率的考虑相矛盾。然而，这种矛盾并不像表面看起来那样，因为显著性检验 P 值对应的原假设，与 Bonferroni 校正假设检验所检验的原假设并不是同一个。显著性检验的原假设只涉及绿色糖豆，而 Bonferroni 的原假设是一个总体原假设，即绿色糖豆与痤疮之间的关联为零，紫色糖豆与痤疮之间的关联为零，

#figimg("13.7", [多重检验漫画，引自 XKCD，https://xkcd.com/882/ 。], "figures/f13_7.png", width: 46%)

棕色糖豆与痤疮之间的关联也为零，依此类推。P 值的原假设是局部的，而总体原假设是全局的。全局原假设在证据尚不可得时（即用于功效计算和实验规划时）或许是恰当的，但数据到手之后，仅涉及绿色糖豆的局部原假设就变得更加重要。

重要的是，避免因整体不显著而对局部证据视而不见。毕竟，卡通中的证据模式恰恰是绿色着色剂导致痤疮时所预期的情况：绿色果冻豆与痤疮相关，而其他颜色则不然。（第一次试验中未能观察到混合果冻豆的效应，很容易用绿色剂量较低来解释。）如果绿色果冻豆试验的数据独立于其他颜色试验的数据，那么其他数据的存在——或对其进行的分析——就不可能影响绿色数据的性质。绿色果冻豆的数据在逻辑上不可能受到淡紫色和米色果冻豆在更晚时间点接受检验这一事实的影响——后续事件不可能影响先前事件——而且如果紫色或棕色果冻豆的检验竟然会影响随后针对绿色果冻豆的实验，那实验系统必定存在离奇的缺陷。如果多重检验并未影响数据，那么才有理由说它并未影响证据。

整体综合结果并不会抵消局部证据，甚至不会改变它，然而假阳性错误风险升高却是真实存在的。这给我们带来了一个两难困境，而遗憾的是，统计学并没有提供绕开它的办法。整体错误率和局部证据在不同的逻辑空间中运作（Thompson 2007），因此不存在严格统计学的方法将二者放在一起权衡。不过也并非毫无办法，因为统计学的局限性并不妨碍在做出推断时对局部问题和整体问题进行审慎的整合。只是在局部与整体指向不同方向时，我们不得不比平时更加谨慎。例如，在卡通的情形中，数据中的证据支持绿色果冻豆与痤疮存在关联这一想法（如果我们有确切的 P 值，就可以说明这种支持的程度），但由于数据是通过具有相当高假阳性错误率的方法获得的，我们应当多少有些不情愿直接采信这一证据。应当由卡通中的科学家（那位戴着护目镜的）就绿色果冻豆的效应形成一个暂定的科学结论，即便该推断是任何决定都应推迟到有更多证据时再作。无论推断如何，证据、理论、方法以及任何其他佐证或反驳信息都应被考虑并报告。

孤立来看，卡通中的实验大概只足以提示绿色果冻与痤疮之间的关联值得进一步研究（这一提示的认真程度与相关 P 值的大小成反比——

值）。要想能够报告一项关于这些果冻豆的推断，而不必在族系假阳性错误率和显著性筛选器周围含糊其辞，唯一的办法就是重新检验绿色果冻豆。来自独立实验的新数据将摆脱族系错误率升高的污染，也不受显著性筛选器夸大机器的影响。当然，所有原始实验都应与新实验一同报告，同时还应有纳入佐证或反驳信息及理论的论证。

要进行一项全新的实验才能就绿色软糖豆的效应得出直接明确的结论，这一事实意味着漫画中展示的实验系列是一项初步的、探索性研究。初步或探索性研究对科学进步至关重要，只要以初步研究的形式完整、公开地报告，就值得发表。科学家常常陷入一种模式，即歪曲导致其实验结果的过程，或许是出于一种错误认识，以为科学必须是假设驱动的 (Medawar 1963; du Prel et al. 2009; Howitt and Wilson 2014)。这种歪曲可能表现为暗示或明示绿色软糖豆是研究的预定对象，这种行为被称为 HARKing，即在结果已知之后提出假设；或者是樱桃采摘，即只呈现显著的结果。HARKing 之所以成问题，是因为不能用最初提示该假设的数据来检验该假设，因为这些数据总是支持该假设（否则它们就不会提示该假设！），而樱桃采摘则对全部证据的性质造成错误印象，并直接引入实验者偏倚。无论哪种情况，只关注众多观察中的异常观察都是糟糕的科学。只需寥寥数语、花费很少精力，就可以说明测试了 20 种颜色而只有绿色产生了统计学显著效应，然后科学家可以（也应该）提出绿色软糖豆会导致痤疮的假设，并用新数据检验该假设。

#subsec("3.3", [P 值操纵])

P-hacking 是指一项实验或其分析以获得足够小的 P 值来声称显著性为目标，而不是以阐明科学问题或检验假设为目标。蓄意的 P-hacking 确实存在，或许是由学术奖励体系和发表要求所内嵌的激励因素驱动的，但大多数 P-hacking 是偶然的——诚实的研究者由于无知而做了“错事”。P-hacking 并不总是像人们可能认为的那样错误，因为 P-hacking 这一概念的来源是仅关注对错误率的全局考量，尤其是假阳性错误率。最激烈反对 P-hacking 的人会指出假阳性错误风险的增加，却很少提到假阴性错误风险的降低。我斗胆指出，从局部证据的视角来看，某些类别的 P-hacking 看起来完全没有问题。局部与全局的区分使得对 P-hacking 可以有更加细致的回应。

有些 P-hacking 是彻头彻尾的欺诈。请看最近曝光的这个例子：

我并不指望有哪位读者会认为那种 P-hacking 是可以接受的。然而，欺诈性 P-hacking 与由于无知而进行的较为无辜的 P-hacking 之间的界限很难界定，尤其考虑到某些被嘲讽为 P-hacking 的行为作为科学研究计划的一部分可以完全正当。请看这份被描述为 P-hacking 的、针对 P 值大于 0.05 的应对方式樱桃采摘清单#footnote[原文指定了九项，但我只讨论了五项：挑樱桃！] (Motulsky 2014)：

被描述为 P 值操纵（P-hacking）的“使数值大于 0.05”的做法（Motulsky 2014）：

#glist([仅分析数据的一个子集；], [剔除可疑的离群值；], [调整数据（如除以体重）；], [转换数据（即取对数）；], [重复实验以增加样本量（n）。])

在进一步讨论之前，我需要指出，Motulsky 对 P 值操纵（P-hacking）的态度比我对他所列清单的处理方式所暗示的要更为现实。他写道：“如果你使用了任何形式的 P 值操纵，请将结论标注为‘初步的’。”(Motulsky 2014, p. 1019)。

如果省略未分析的部分是为了操纵 P 值，那么仅分析数据的一个子集便属于不正当做法；但如果省略是因为该部分与当前的科学问题无关，则不成问题。剔除可疑离群值同样只是有时不恰当：这取决于“离群值”一词的含义。如果它表示某个数据属于错误，如排印错误或转录错误，那么当然应将其剔除（或更正）。如果离群值是某一次实验运行技术失败的结果，那么或许应将其剔除，但某次实验运行的技术成败绝不能依据其数据对总体 P 值的影响来判定。如果“离群值”一词仅仅指数据集中某个数据比其他数据离均值更远，那么剔除它就要承担风险！剔除这类离群值会减小数据的变异性并给出更低的 P 值，但会显著增加假阳性结果的风险，这确实是一种不正当且有害的 P 值操纵形式。

通过标准化调整数据在某些情况下是恰当的——甚至是可取的。例如，如果一项研究涉及摄食量或器官质量，那么按体重进行标准化很可能是个好主意。此类数据处理

只有在以下情形下才应被视为 P 值操纵：分析者发现未标准化数据中的 P 值过大，于是尝试各种数据重新表达方式以寻找低 P 值，然后报告结果时仿佛这种数据表达方式原本就是既定的。对数转换是否属于 P 值操纵同样视情境而定。以药理学 EC50 或药物亲和力为例：它们严格以零为下界，因此其分布是偏态的。事实上，这些分布相当接近对数正态分布，因此在进行统计分析之前做对数转换是恰当且可取的。对 EC50 取对数可提高参数检验的统计功效，因此对 logEC50 进行显著性检验比对未经转换的 EC50 进行显著性检验通常给出更低的 P 值。有经验的分析者会选择对数转换，因为从经验和理论两方面已知这种转换能使数据更好地符合参数统计分析的预期。只有当选择对数转换时除能得到低 P 值之外别无任何理由，才可将其合理地归类为 P 值操纵。

列表中最后一种 P  hacking 形式比其他形式需要多得多地加以考虑，因为，嗯，统计学很复杂。具体的场景有助于这种考虑——这个场景对某些读者来说可能显得出奇地真实。假设你进行一项实验，两个独立分组（一组接受处理，一组为对照）每组各有 n = 5 个观测值，从 Student t 检验中得到 P 值为 0.07。你可能会停下来，把这一针对原假设的非常弱的证据纳入你的推断考量，但你决定更多数据会澄清情况。因此，你对实验进行一些额外的重复，使每组总共获得 n = 10 个观测值（包括最初的 5 个），并发现汇总数据的 P 值为 0.002。这一“显著”结果是假阳性错误的风险升高了，因为数据有两次机会引导你拒绝原假设。传统观点认为你进行了 P  hacking。然而，在抛弃这项实验之前还有更多需要考虑的内容。

传统观点通常采取全局视角。如上所述，它通常优先考虑假阳性错误而忽视其他一切，并称该程序无效。然而，额外的数据增加了实验的功效，并降低了任何真实效应量的期望 P 值。从局部证据的角度看，增加样本量提高了可用于推断的证据量，这是一件好事。在统计分析之后延长实验是好事还是坏事？传统答案认为它是坏事，因此传统建议是不要这样做！然而，更好的回应可能会在延长的坏效应与好效应之间取得平衡。对统计推断的局部方面与全局方面的考量可以得出一个更加细致入微的答案。所描述的程序对于一项初步实验来说是完全可接受的。

严格来说，该场景中的两阶段程序允许可选停止。该场景并未明确说明，但可以辨察出，其停止规则实际上是：运行 n = 5 并检查 P 值；如果它足够小，则停止并对原假设作出推断；如果 P 值不够小以至于不足以停止，

但仍然足够小，代表针对原假设的某些证据，则向每组增加 5 个额外观测值使 n = 10，停止并再次分析。我们不知道方案停止所需的期中 P 值必须低到什么程度，也不知道它最高可以是多少而仍能收集额外数据，但无论这些阈值设在何处，此类停止规则产生的假阳性率都高于停止的名义临界值所表明的水平。正因如此，传统观点（当然是全局视角）认为该方案无效，但更准确的说法是，除非像正式序贯检验那样对 P 值或 Neyman–Pearson 二分决策的阈值进行调整，否则此类方案将是无效的。有趣的是，假阳性率的升高未必很大。对所规定场景的模拟表明，以 P < 0.1 作为继续的阈值时，若第一阶段停止的临界值为 0.005，则总体假阳性错误率约为 0.008；若该临界值为 0.05，则约为 0.06。

假阳性率的增加（全局错误率）是真实存在的，但这并不意味着最终 P 值为 0.002 的证据意义发生了改变。它所提供的反对原假设的局部证据，与从样本量 n = 10 的更简单的单阶段方案中获得的证据完全相同。毕竟，这些数据与实验者从一开始就打算获得 n = 10 时的数据完全一致。可选停止改变了统计程序的全局特性，但并未改变包含在实际观测数据中的局部证据。

你可能会疑惑，局部证据怎么可能不受一个增加全局假阳性错误率的过程所影响。其原理在于，证据包含在数据之中，而错误率是程序的一种属性——证据是局部的，错误率是全局的。回想一下，假阳性错误只有在原假设为真时才会发生。如果原假设为真，那么该程序增加了数据引导我们作出假阳性决定的风险；但如果原假设为假，那么该程序则降低了作出假阴性决定的风险。在本例中究竟哪一方起了作用是无法得知的，因为我们并不知道这一局部原假设的真伪。有人可能会争辩说，全局假阳性决定风险的增加应当超过假阴性风险的降低，但这是一种价值判断，应当考虑到所涉实验的具体情况、该实验在整个研究中的作用，以及该情形中未予明确说明且因情境而异的其他背景因素。

那么，关于该情形下的结果可以说些什么呢？P = 0.002 的结果提供了反对原假设的中等强度证据，但它是通过一个假阳性错误特征欠佳的程序获得的。在根据证据进行推断时应当考虑这种欠佳性，但若说它改变了证据本身则只会造成混淆，因为包含证据的是数据，而欠佳性并没有改变数据。Motulsky 就实验存在可选停止时该如何处理给出了很好的建议：

鉴于基础药理学实验通常相对廉价且能快速完成，还可以在上述清单中增加一个选项：用一个全新的实验来佐证（或未能佐证）这些结果，该实验设计为具有更大的样本量（记住显著性筛选的夸大机器），并按照设计实施。一旦我们超越了“一次做完即了事”的全局主义思维模式，这样的选项就会显得显而易见。

#subsec("3.4", [什么是统计模型？])

我提醒读者，本章是在假定药理学工作者可以信赖、能够应对统计学的全部复杂性的前提下写成的。这一假定使我得以讨论诸如统计模型在统计分析中的作用之类不熟悉的概念。统计模型对于统计学的普通使用者来说往往是无形的，而这种无形性助长了对有缺陷且不恰当模型的轻率使用，从而促成了对 P 值等推断统计的误用。

统计模型使我们能够根据数据形成经过校准的统计推断和非平凡的（非显而易见的）概率陈述。模型通过为数据的各种可能排列赋予概率来实现这一点。统计模型可以看作是一组假设，不过更切实际的说法或许是：所选的统计模型把一组假设强加给了实验者。

统计模型可以有多种形式（McCullagh 2002），但独立样本的经典 Student’s t 检验所用的模型是颇有代表性的。该模型由两个总体（正态分布）的假定分布构成，其参数为均值（μ1 和 μ2）与标准差（σ1 和 σ2），#footnote[普通 Student's t 检验假定 σ1 = σ2，而 Welch-Scatterthwaite 变体放宽了这一假定。]以及一条

获取样本（例如从各组随机抽取 n = 6 个观测值

总体中随机抽取 n = 6 个观测值的样本）。均值之差的某个指定值作为原假设，因此 H0 : μ1  μ2 = δH0。检验统计量为#footnote[哦不！出现了一个方程！别担心，这是唯一的一个，而且反正现在停下不读也来不及了。]

t = （x1 - x2 的平均值 - δH0）/ √(sp² (1/n1 + 1/n2))

其中 x 为样本均值，sp 为合并标准差。在 t 的方程中显式纳入原假设项相对少见，但这很有用，因为它表明原假设不过是均值之差的一个可能取值。最常见的原假设认为均值之差为零——可称之为“零原假设”——在这种情况下，从方程中省略 δH0 不会造成数值上的差异。

当 μ1  μ2 = δH0 时，由该方程计算出的 t 值具有已知的分布，即 Student’s t 分布。#footnote[严格来说，它是中心 Student's t 分布。当 δ 6= δH0 时，它是非中心 t 分布（Cumming and Finch 2001）。]由于该分布

是已知的，因此可以为任意 α 水平的假设检验定义接受域，并且在显著性检验中可以将任意观测到的 t 值转换为 P 值。

药理学家在使用统计模型时可能面临的一个重要问题是：它终究只是一个模型。科学推断通常旨在传达关于现实世界的某些信息，而不是统计模型的迷你世界，而基于模型的获得某检验统计量值的概率与现实世界状态之间的联系总是间接的，且往往难以捉摸。试想观测到的 P 值为 0.002 所传达的含义。它表明，在感兴趣的参数被设定为原假设所指定的值时，与统计模型的期望相比，这些数据是奇怪的或不寻常的。当原假设为真时，统计模型预期 P 值为比如 0.002 的情况平均每千次中只出现两次。如果观测到这样的 P 值，那么就出现了以下情况之一：

#glist([发生了千分之二的随机抽样偶然事件；], [原假设所设定的参数值不接近真值；], [统计模型存在缺陷或不适用，因为其应用所依据的一项或多项假设有误。])

通常只考虑前两项，但最后一项同样重要，因为当统计模型存在缺陷或不适用时，模型的期望值与产生数据的现实系统便不再相关。图 8 以图示方式展示了这一问题。当我们利用该统计推断来支持关于现实世界的推断时，我们实际上默认了：

#figimg("13.8", [推断示意图：现实世界系统（研究总体）经抽样得到样本，借助统计模型由数据推断出期望结论。], "figures/f13_8.png", width: 80%)

(1) 产生数据的现实世界系统与统计模型中的总体类似；(2) 数据的获取方式能够很好地用统计模型的抽样规则来描述；(3) 观测到的数据与统计模型所假设的随机样本类似。这些假设的错误程度越大，基于模型的统计推断与所期望的现实世界推断之间的相关性就下降得越多。

对模型适用性的考量往往局限于总体分布（我的数据是否足够接近正态分布，从而可以使用 Student's t 检验？），但更重要的是考虑是否存在与推断目标相关的可界定的总体，以及实验单元（“受试对象”）是否近似于随机样本。细胞培养实验以总体界定不清而著称，而用动物组织进行的实验虽然可能具有可界定的总体，但动物通常来自动物繁育或饲养机构，不太可能是随机样本。诸如此类的问题意味着，统计方法所提供的不确定性校准可能或多或少未得到校准。要在现实世界中取得良好的推断表现，就必须将基于模型的统计推断与关于现实世界的科学推断灵活而周密地联系起来。

#sec("4", [P 值与推断])

P 值告诉你，当原假设为真时，数据与统计模型期望值的吻合程度如何。但正如我们所看到的，在可以放心地认为较低的 P 值足以作为原假设为假的充分理由之前，还必须考虑许多因素。此外，关于原假设的推断并不总是有用的。Royall 认为，在进行科学推断时应考虑三个基本的推断问题（Royall 1997）（此处经转述并重新排序）：

1. 这些数据说明了什么？2. 有了这些数据，我现在应该相信什么？3. 有了这些数据，我现在应该做什么或决定什么？

这些问题彼此不同，但并非完全相互独立，而且对其中任何一个问题都不存在唯一的最佳回答方式。

显著性检验的 P 值是针对第一个问题的回答。它传达的是数据在多大程度上反对原假设，P 值越小，越是在执意高喊“我不同意！”。然而，P 值所提供的回答充其量是不完整的，因为它绑定于某一特定统计模型中的某一特定原假设，而且它只捕获并传达可能与科学推断相关的部分信息。P 值的局限性可以类比为一张黑白照片：它捕捉到了场景的神韵，却遗漏了对于正确解读可能至关重要的色彩细节。

似然函数提供的信息比 P 值更为丰富，因此在回答“数据说明了什么”这一问题时，似然函数可以优于 P 值。然而，大多数药理学家对它们并不熟悉，而且它们也无法免受与统计模型的相关性以及实验方案的特殊性有关的问题的影响。#footnote[Royall（1997）以及其他基于似然的推断的支持者（如 Berger and Wolpert 1988）基于似然原理和（无关性）抽样规则原理提出了相反的论点，但若结合局部与全局的区分来看，这些论点可能会站不住脚。所幸这些问题超出了本章的范围。] 由于本章讨论的是 P 值，我们将不再进一步考虑

似然函数；那些正确地看出它们可能有用的人可以阅读 Royall 的著作（Royall 1997）。

Royall 的第二个问题是：有了这些数据，我现在应该相信什么？它要求将数据证据与获得这些证据之前的信念整合起来。利用贝叶斯方法可以将证据与先验信念进行正式的统计结合，但贝叶斯方法很少用于基础药理学实验的分析，也超出了本章讨论 P 值的范围。对 P 值的考量可以辅助信念方面的判断，因为当数据显示出强烈反对原假设时，人们应当更不倾向于

相信其为真；但重要的是要认识到，P 值并不以任何方式度量或传达信念。

Neyman–Pearson 假设检验框架是专门为回答第三个问题而设计的：它是一种决策论的框架。当然，只有在数据获得之前就已指定 α、并且有损失函数为实验设计提供依据时，它才算是一种良好的决策程序。而且，只有当针对某个原假设需要作出唯一决策时（如验收抽样和某些随机临床试验中可能的情形），它才有用。对于通常构成基础药理学研究的那一系列实验和观察而言，针对原假设作出唯一决策很少是一种充分的推断，因此假设检验不应作为默认的分析工具（而且任何情况下都不应使用混合式的 NHST）。

读者可能会觉得，本节未能就这三个问题中的任何一个给出做出推断的明确方法，而读者这样想是对的。统计学是一套帮助推断的工具，而不是一套推断的“菜谱”；关于真实世界的科学推断必须由科学家来做出。我编写这篇关于 P 值的“漫谈式指南”，意在倡导一种比统计显著性更具思考性的科学推断方法。毕竟，那些科学家对真实世界的了解总是远多于统计学，对所研究的系统也有更深入的理解。科学推断应当在有原则地考量现有证据、理论以及（有时是）知情意见之后做出。对证据的完整评价既包括考量局部证据的强度，也包括考量获得该证据的实验系统与统计模型的全局特性。这一过程往往很困难，正如统计学一样，而且没有“菜谱”可循。

#sec-plain([参考文献])

#refs-list(([Baker M, Dolgin E (2017) Reproducibility project yields muddy results. Nature 541(7637): 269–270], [Begley CG, Ellis LM (2012) Drug development: raise standards for preclinical cancer research. Nature 483(7391):531–533], [Benjamin DJ, Berger JO, Johannesson M, Nosek BA, Wagenmakers EJ, Berk R, Bollen KA, Brembs B, Brown L, Camerer C, Cesarini D, Chambers CD, Clyde M, Cook TD, De Boeck P, Dienes Z, Dreber A, Easwaran K, Efferson C, Fehr E, Fidler F, Field AP, Forster M, George EI, Gonzalez R, Goodman S, Green E, Green DP, Greenwald AG, Hadfield JD, Hedges LV, Held L, Ho T-H, Hoijtink H, Hruschka DJ, Imai K, Imbens G, Ioannidis JPA, Jeon M, Jones JH, Kirchler M, Laibson D, List J, Little R, Lupia A, Machery E, Maxwell SE, McCarthy M, Moore DA, Morgan SL, Munafó M, Nakagawa S, Nyhan B, Parker TH, Pericchi L, Perugini M, Rouder J, Rousseau J, Savalei V, Schönbrodt FD, Sellke T, Sinclair B, Tingley D, Van Zandt T, Vazire S, Watts DJ, Winship C, Wolpert RL, Xie Y, Young C, Zinman J, Johnson VE (2018) Redefine statistical significance. Nat Hum Behav 2:6–10], [Berger J, Sellke T (1987) Testing a point null hypothesis: the irreconcilability of P values and evidence. J Am Stat Assoc 82:112–122], [Berger JO, Wolpert RL (1988) The likelihood principle. Lecture notes–Monograph Series. IMS, Hayward], [Berglund L, Björling E, Oksvold P, Fagerberg L, Asplund A, Szigyarto CA-K, Persson A, Ottosson J, Wernérus H, Nilsson P, Lundberg E, Sivertsson A, Navani S, Wester K, Kampf C, Hober S, Pontén F, Uhlén M (2008) A genecentric Human Protein Atlas for expression profiles based on antibodies. Mol Cell Proteomics 7(10):2019–2027], [Bhattacharya B, Habtzghi D (2002) Median of the p value under the alternative hypothesis. Am Stat 56(3):202–206], [Birnbaum A (1977) The Neyman-Pearson theory as decision theory, and as inference theory; with a criticism of the Lindley-savage argument for Bayesian theory. Synthese 36(1):19–49], [Bland JM, Bland DG (1994) Statistics notes: one and two sided tests of significance. Br Med J 309 (6949):248], [Camerer CF, Dreber A, Holzmeister F, Ho T-H, Huber J, Johannesson M, Kirchler M, Nave G, Nosek BA, Pfeiffer T, Altmejd A, Buttrick N, Chan T, Chen Y, Forsell E, Gampa A, Heikensten E, Hummer L, Imai T, Isaksson S, Manfredi D, Rose J, Wagenmakers E-J, Wu H (2018) Evaluating the replicability of social science experiments in Nature and Science between 2010 and 2015. Nat Hum Behav 2:637–644], [Cohen J (1992) A power primer. Psychol Bull 112(1):155–159], [Colquhoun D (1971) Lectures on biostatistics. Oxford University Press, Oxford], [Colquhoun D (2014) An investigation of the false discovery rate and the misinterpretation of p-values. R Soc Open Sci 1(3):140216], [Cowles M (1989) Statistics in psychology: an historical perspective. Lawrence Erlbaum Associates, Inc., Mahwah], [Cumming G (2008) Replication and p intervals: p values predict the future only vaguely, but confidence intervals do much better. Perspect Psychol Sci 3(4):286–300], [Cumming G, Finch S (2001) A primer on the understanding, use, and calculation of confidence intervals that are based on central and noncentral distributions. Educ Psychol Meas 61(4): 532–574], [Curtis M, Bond R, Spina D, Ahluwalia A, Alexander S, Giembycz M, Gilchrist A, Hoyer D, Insel P, Izzo A, Lawrence A, MacEwan D, Moon L, Wonnacott S, Weston A, McGrath J (2015) Experimental design and analysis and their reporting: new guidance for publication in BJP. Br J Pharmacol 172(2):3461–3471], [Curtis MJ, Alexander S, Cirino G, Docherty JR, George CH, Giembycz MA, Hoyer D, Insel PA, Izzo AA, Ji Y, MacEwan DJ, Sobey CG, Stanford CC, Tiexeira MM, Wonnacott S, Ahluwalia A (2018) Experimental design and analysis and their reporting II: updated and simplified guidance for authors and peer reviewers. Br J Pharmacol 175(7):987–993. https://doi.org/10.1111/bph.14153], [Drucker DJ (2016) Never waste a good crisis: confronting reproducibility in translational research. Cell Metab 24(3):348–360], [du Prel J-B, Hommel G, Röhrig B, Blettner M (2009) Confidence interval or p-value?: Part 4 of a series on evaluation of scientific publications. Deutsches Ärzteblatt Int 106(19):335–339], [Dubey SD (1991) Some thoughts on the one-sided and two-sided tests. J Biopharm Stat 1(1): 139–150], [Fisher R (1925) Statistical methods for research workers. Oliver & Boyd, Edinburgh], [Fisher R (1960) Design of experiments. Hafner, New York], [Fraser H, Parker T, Nakagawa S, Barnett A, Fidler F (2018) Questionable research practices in ecology and evolution. PLoS ONE 13(7):e0200303], [Freedman LS (2008) An analysis of the controversy over classical one-sided tests. Clin Trials 5(6): 635–640], [García-Pérez MA (2016) Thou shalt not bear false witness against null hypothesis significance testing. Educ Psychol Meas 77(4):631–662], [Gelman A, Carlin J (2014) Beyond power calculations. Perspect Psychol Sci 9(6):641–651], [George CH, Stanford SC, Alexander S, Cirino G, Docherty JR, Giembycz MA, Hoyer D, Insel PA, Izzo AA, Ji Y, MacEwan DJ, Sobey CG, Wonnacott S, Ahluwalia A (2017) Updating the], [guidelines for data transparency in the British Journal of Pharmacology - data sharing and the use of scatter plots instead of bar charts. Br J Pharmacol 174(17):2801–2804], [Gigerenzer G (1998) We need statistical thinking, not statistical rituals. Behav Brain Sci 21:199–200], [Goodman SN (2001) Of P-values and Bayes: a modest proposal. Epidemiology 12(3):295–297], [Goodman SN, Royall R (1988) Evidence and scientific research. Am J Public Health 78(12): 1568–1574], [Halpin PF, Stam HJ (2006) Inductive inference or inductive behavior: Fisher and Neyman-Pearson approaches to statistical testing in psychological research (1940–1960). Am J Psychol 119(4): 625–653], [Halsey L, Curran-Everett D, Vowler S, Drummond G (2015) The fickle p value generates irreproducible results. Nat Methods 12(3):179–185], [Hoenig J, Heisey D (2001) The abuse of power: the pervasive fallacy of power calculations for data analysis. Am Stat 55:19–24], [Howitt SM, Wilson AN (2014) Revisiting “Is the scientific paper a fraud?”: the way textbooks and scientific research articles are being used to teach undergraduate students could convey a misleading image of scientific research. EMBO Rep 15(5):481–484], [Hubbard R, Bayarri M, Berk K, Carlton M (2003) Confusion over measures of evidence (p’s) versus errors (α’s) in classical statistical testing. Am Stat 57(3):171–178], [Huberty CJ (1993) Historical origins of statistical testing practices: the treatment of Fisher versus Neyman-Pearson views in textbooks. J Exp Educ 61:317–333], [Hurlbert S, Lombardi C (2009) Final collapse of the Neyman-Pearson decision theoretic framework and rise of the neoFisherian. Ann Zool Fenn 46(5):311–349], [Ioannidis JPA (2005) Why most published research findings are false. PLoS Med 2(8):e124], [Johnson VE (2013) Revised standards for statistical evidence. Proc Natl Acad Sci 110(48): 19313–19317], [Kobayashi K (1997) A comparison of one- and two-sided tests for judging significant differences in quantitative data obtained in toxicological bioassay of laboratory animals. J Occup Health 39(1): 29–35], [Krueger JI, Heck PR (2017) The heuristic value of p in inductive statistical inference. Front Psychol 8:108–116], [Laplace P (1812) Théorie analytique des probabilités], [Lecoutre B, Lecoutre M-P, Poitevineau J (2001) Uses, abuses and misuses of significance tests in the scientific community: won’t the Bayesian choice be unavoidable? Int Stat Rev/Rev Int Stat 69(3):399–417], [Lee SM (2018) Buzzfeed news: here’s how Cornell scientist Brian Wansink turned shoddy data into viral studies about how we eat, February 2018. https://www.buzzfeednews.com/article/stephaniemlee/brian-wansink-cornell-p-hacking.], [Lehmann E (2011) Fisher, Neyman, and the creation of classical statistics. Springer, Berlin], [Lenhard J (2006) Models and statistical inference: the controversy between Fisher and Neyman-Pearson. Br J Philos Sci 57(1):69–91. ISSN 0007-0882. https://doi.org/10.1093/bjps/axi152], [Lew MJ (2012) Bad statistical practice in pharmacology (and other basic biomedical disciplines): you probably don’t know P. Br J Pharmacol 166(5):1559–1567], [Liu K, Meng X-L (2016) There is individualized treatment. Why not individualized inference? Annu Rev Stat Appl 3(1):79–111. https://doi.org/10.1146/annurev-statistics-010814-020310], [Lombardi C, Hurlbert S (2009) Misprescription and misuse of one-tailed tests. Austral Ecol 34:447–468], [Lu J, Qiu Y, Deng A (2018) A note on type s & m errors in hypothesis testing. Br J Math Stat Psychol. Online version of record before inclusion in an issue], [McCullagh P (2002) What is a statistical model? Ann Stat 30(5):1125–1310], [Medawar P (1963) Is the scientific paper a fraud? Listener 70:377–378], [Motulsky HJ (2014) Common misconceptions about data analysis and statistics. Naunyn-Schmiedeberg’s Arch Pharmacol 387(11):1017–1023], [Neyman J, Pearson E (1933) On the problem of the most efficient tests of statistical hypotheses. Philos Trans R Soc Lond A 231:289–337], [Nickerson RS (2000) Null hypothesis significance testing: a review of an old and continuing controversy. Psychol Methods 5(2):241–301], [Nuzzo R (2014) Statistical errors: P values, the ‘gold standard’of statistical validity, are not as reliable as many scientists assume. Nature 506:150–152], [Royall R (1997) Statistical evidence: a likelihood paradigm. Monographs on statistics and applied probability, vol 71. Chapman & Hall, London], [Ruxton GD, Neuhaeuser M (2010) When should we use one-tailed hypothesis testing? Methods Ecol Evol 1(2):114–117], [Sackrowitz H, Samuel-Cahn E (1999) P values as random variables-expected P values. Am Stat 53:326–331], [Senn S (2001) Two cheers for P-values? J Epidemiol Biostat 6(2):193–204], [Shaw G, Nodder F (1789) The naturalist’s miscellany: or coloured figures of natural objects; drawn and described immediately from nature], [Strasak A, Zaman Q, Marinell G, Pfeiffer K (2007) The use of statistics in medical research: a comparison of the New England Journal of Medicine and Nature Medicine. Am Stat 61(1): 47–55], [Student (1908) The probable error of a mean. Biometrika 6(1):1–25], [Thompson B (2007) The nature of statistical evidence. Lecture notes in statistics, vol 189. Springer, Berlin], [Trafimow D, Marks M (2015) Editorial. Basic Appl Soc Psychol 37(1):1–2. https://doi.org/10.1080/01973533.2015.1012991], [Tukey JW (1991) The philosophy of multiple comparisons. Stat Sci 6(1):100–116], [Voelkl B, Vogt L, Sena ES, Würbel H (2018) Reproducibility of preclinical animal research improves with heterogeneity of study samples. PLOS Biol 16(2):e2003693–13], [Wagenmakers E-J (2007) A practical solution to the pervasive problems of p values. Psychonom Bull Rev 14(5):779–804], [Wagenmakers E-J, Marsman M, Jamil T, Ly A, Verhagen J, Love J, Selker R, Gronau QF, Šmíra M, Epskamp S, Matzke D, Rouder JN, Morey RD (2018) Bayesian inference for psychology. Part I: theoretical advantages and practical ramifications. Psychon Bull Rev 25:35–57], [Wasserstein RL, Lazar NA (2016) The ASA’s statement on p-values: context, process, and purpose. Am Stat 70(2):129–133],))

#oa-note()
