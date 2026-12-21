#import "../template.typ": *
#import "../figures.typ": *

#chap(7, [失控？实验研究中对照组基线变异性的管理])

#byline([Paul Moser])

#affil-note(([Abstract], [P. Moser (\*)], [Cerbascience, Toulouse, France], [e-mail: pmoser\@cerbascience.com],))

#chap-outline((([1], [什么是对照组？]), ([2], [对照组的基本考量]), ([2.1], [将动物分配至对照组]), ([2.2], [对照组应设多大样本量？]), ([2.3], [对照与盲法]), ([3], [主要对照]), ([3.1], [选择合适的对照处理：并非所有阴性对照都是等同的]), ([3.2], [溶媒对照]), ([3.3], [假手术对照]), ([3.4], [非中性对照组]), ([3.5], [突变、转基因和基因敲除动物的对照]), ([4], [阳性对照]), ([5], [次级对照]), ([5.1], [基线值能否用作对照？]), ([5.2], [历史对照值]), ([6], [何时不需要对照组？]), ([7], [结论]),))

对照组旨在显示在无感兴趣干预的情况下会发生什么

（阴性对照），或显示预期会产生效应的干预的效应

（阳性对照）。尽管它们通常给出我们能够

预期的结果，但它们是所有实验（无论是体外还是

体内）必不可少的组成部分，并在任何实验设计中承担若干重要作用。

也许最重要的是，它们有助于你理解那些

无法从实验中完全消除的变量的影响，从而将其纳入

对处理效应的分析中。正因如此，务必在受试对象、随机化、

盲法等方面将它们与其他实验组同等对待。

这也意味着，在几乎所有情况下都需要

同期对照组。历史对照和基线对照组的作用略有

不同，不能完全替代作为实验不可分割组成部分而实施的对照组。

若使用得当，良好的对照组不仅能验证

你的实验，还为评价你所施加处理的效应提供了基础。

#kw-line[基线值 · 盲法 · 历史对照 · 阴性对照组 · 阳性对照组 · 假手术对照 · 溶媒]

#sec("1", [什么是对照组？])

正如 Donald Rumsfeld 就大规模杀伤性武器所说的那句名言，世上有已知的已知、已知的未知和未知的未知。实验也是如此。通过良好的实验设计，我们力图尽可能消除前两类（即我们已知的事物）的影响。对照组的目的则在于了解第三类的影响。这个术语听起来令人安心，仿佛我们已设法驾驭了实验，使研究服从于我们的意志。实则恰恰相反：对照组是一种心照不宣的承认，不仅承认我们无法控制的一切事物，更承认那些我们甚至尚未意识到的事物，即未知的未知。

选择合适的对照组与研究目的密切相关。要明确证明你的实验处理在测试系统中产生了（或未产生）效应，就需要有一个可与之比较的数值。良好的对照组使你能够做到这一点——糟糕的对照组则意味着你无法进行有效的比较来评估测试条件的活性；更糟糕的是，还意味着你可能最终得出无效的结论。

文献中描述了若干种类型的对照组，包括阳性对照、阴性对照、假手术对照、溶媒对照和比较对照（Johnson and Besselsen 2002）。这些大致可分为阴性对照和阳性对照。需要注意的是，在许多研究中这些术语的使用非常随意，正如 Kramer 和 Font（2017）正确指出的那样，说明对照组用于何种目的比使用可能产生误导的阳性或阴性之类的标签更好。通常所说的阴性对照包括溶媒组和假手术组，预期它们能显示在缺乏所关注干预措施的情况下会发生什么。这些对照是必要的，因为所有研究都可能受到意外效应的影响。

相比之下，阳性对照预期会产生效应。它们用于表明该研究能够检测到预期方向上的效应，从而表明实验方案对预期有效的干预措施具有敏感性。它们还可用于显示活性物质可能产生的效应大小。阳性对照与你的测试处理处于类似的境地：它们需要一个良好的阴性对照才能发挥作用。此外，与测试处理一样，它们也必须经过相同的随机化和盲法程序，并且必须纳入实验设计与分析。

还应当区分我们可称之为主要对照和次要对照的两类。两者都有价值，但适用于不同领域。主要对照就是我们通常所认为的对照，即接受除所研究变量以外的所有实验程序、且针对所研究的具体实验问题设立的组。相比之下，次要对照（如历史对照值）可用于检查实验的一致性，或者在基线数据的情况下，可用于验证实验开始时各处理组的同质性。几乎在所有情况下，主要对照组的存在对于从研究中得出有效结论都是必不可少的。

尽管本综述主要讨论体内实验，但所讨论的几乎全部要点同样适用于体外实验。事实上，体外研究处于一个令人羡慕的位置：可以以极低的额外成本添加额外的对照组，而且通常不会引发体内研究中需要考虑的重要伦理问题。除此之外，就盲法、随机化和统计分析而言，体外研究对实验设计的要求与体内研究完全相同（Festing 2001）。这同样适用于研究中纳入的任何阴性对照和阳性对照。

在这篇简短的综述中，我将只讨论前瞻性对照组的使用，它最适合非临床研究。回顾性对照常用于流行病学临床研究，用以研究诸如妊娠期用药、物质滥用等，以及在随机临床试验不符合伦理的情况（例如 Andrade 2017; Szekér et al. 2017）；它们会引发其他一些问题，这些问题与非临床研究并非特别相关，在此不予讨论。

#sec("2", [对照组的基本考量])

#subsec("2.1", [将动物分配至对照组])

通过正确的随机化来避免偏倚，是任何实验设计的基本但不可或缺的组成部分（见“盲法与随机化”一章），这同样适用于对照组。对照组应与实验中的任何其他实验组一样对待。对照组的受试对象必须来自与其他组相同的总体，从而使实验在同质的总体上进行。这意味着，对照组通常不应使用历史值或基线值。如下文所述，在某些特定情况下，这样做要么不可行，要么允许一定的灵活性。

#subsec("2.2", [对照组应设多大样本量？])

正如其他地方所讨论的那样（见“为转化研究构建稳健性”一章），实验具有足够的统计功效是至关重要的。但是，改变实验中各组相对样本量是否会影响我们检测效应的能力？大多数非临床研究对所有处理组（包括对照组）使用相似的组样本量，并且有一些关于

实验设计的文章只给出了这一种选择（例如 Haimez 2002; Aban and George 2015; Singh et al. 2016）。Bate 和 Karp（2014）更深入地考察了各组相对样本量的问题，他们表明，当计划进行所有两两比较时，传统的均衡设计确实是最佳实验设计。然而，当计划的比较是若干处理组与单一对照组之间的比较时，让对照组拥有相对较多的动物会使灵敏度略有提升。例如，在一项有 30 只受试对象、分为 4 个处理组和 1 个对照组的实验中，与 5 个各含 6 只的等大小组相比，若对照组有 10 只受试对象、每个处理组有 5 只，则检测给定效应量的统计功效高出 2% 至 5%。相比之下，如果相对于对照组增大处理组的样本量（在每次实验受试对象总数相同的情况下），统计功效会显著下降，在某些最不利的情形下可低 25%。因此，显而易见，对照组的受试对象数量永远不应少于处理组。

有时人们会忍不住增加第二个实验，以提高 n 值或扩大所测试治疗的剂量范围。合并实验的做法相当普遍，但并非总能从数据呈现中看出来。合并来自两个具有相同处理组的研究的数据集尤其难以察觉，除非这是原始实验设计的一部分，否则应将其视为一种 p 值操纵（p-hacking）(Simmons et al. 2011; Head et al. 2015)，即对数据进行操控直至达到显著性。稍微容易察觉但更危险的是合并涉及不同实验组的实验。Lew (2008) 强调了这一问题，他指出，如果不对各个实验分别进行分析，就可能得出错误的结论。图 1a 给出了一个例子。合并来自不同实验的数据的另一个问题是，可能因辛普森悖论（Simpson's paradox）而导致误读 (Ameringer et al. 2009)。在这种情况下，将各研究合并所得出的结论与分别分析各个组成研究所得出的结论不同（图 1b）。辛普森悖论是由混杂变量在不同实验之间的分布不均衡造成的，通常是不等组大小的结果。非临床工作中已发表的例子即使有也寥寥无几，但在临床试验中这已被强调为一个问题，例如 Rucker 和 Schumacher (2008) 所描述的降糖药罗格列酮（rosiglitazone）的例子，他们描述了一项对若干研究进行的荟萃分析，其结果与每项单独研究的结论相反。Julious 和 Mullee (1994) 还给出了另一个关于两种肾结石治疗方法有效性的例子。

归根结底，合并实验并由此扩大对照组 n 值所带来的最大问题，与使用历史对照（见下文）的问题相同：它消除了设置对照组的一个根本理由，即控制影响某一特定研究的未知变量。如果对照组中的动物数量与处理组不同（如 Lew 2008 所描述的例子），或者如果 ANOVA 的自由度与等组大小不相符，就应怀疑存在这种情况。遗憾的是，我可以举一个来自我自己工作的例子：为扩大剂量范围而合并了两个实验，见 Moser 和 Sanger (1999) 图 2 中的第二幅图。该图显示了五个剂量

#figimg("7.1", [合并来自两个对照值不同的独立实验的数据所导致的实验结局误读。面板 a 显示了两个实验（平均值 × SD，n = 6），其中两个处理剂量与溶媒无差异（t 检验），而合并后的数据集（此时溶媒组 n = 12）则产生了显著的双相效应（与溶媒相比，两个剂量的 p \< 0.05，Dunnett 检验）。面板 b 显示了两个将体温变化与血浆药物水平相关联的实验。在每个实验中，药物均显示出使体温升高的微弱趋势。然而，当两者合并时，药物似乎产生了相反的作用，即降低体温。这是辛普森悖论的一个例子。尽管两组图均由模拟数据构建，但它们凸显了分别分析各独立实验的重要性], "figures/f07_1.png", width: 86%)

在强迫游泳试验中测试了吲哚洛尔，但该图合并了两个实验，每个实验各评估了四个剂量。需要为我们辩解的是，我们在方法部分和图注中都明确说明了这一点，并且对两个实验进行了统计学同质性比较。然而回顾来看，更好的做法本应是将两个实验分别呈现于不同的图中（或至少作为同一图上的两个独立数据集），并分别进行统计分析。在没有什么需要隐瞒的情况下，保持透明总是更好的选择。

#subsec("2.3", [对照与盲法])

盲法是任何实验的基本组成部分（见“盲法与随机化”一章），并且必须同样适用于所有对照组。如果你知道某只动物接受了对照物质，那么你就有可能使该动物的数据产生偏倚。Pfizer 的 Machin et al. (2009) 在一项研究中证明了这一点，

#figimg("7.2", [在神经病理性疼痛的胫神经横断模型中，使用 von Frey 纤毛测定的缩足阈值。比较了溶剂预处理与加巴喷丁（100 mg/kg PO）在非盲法和盲法条件下的结果（：p \< 0.001，Mann-Whitney U 检验；n = 6）。所示为数据中位数值；线条表示极差范围。图根据 Machin et al. (2009) 中呈现的数据绘制], "figures/f07_2.png", width: 56%)

他们表明，在一项使用 von Frey 纤毛评估触觉镇痛作用的神经病理性疼痛研究中，采用盲法开展实验大幅增加了对照组的变异性（图 2）。尽管阳性对照药加巴喷丁的效应在两种条件下看起来相似，但请注意，这主要是由于天花板效应，并不意味着阳性对照组较少受到这种偏倚的影响。事实上，Machin et al. (2009) 在摘要中指出，未损毁动物的典型值约为 8 g，因此非盲法开展研究可能会夸大阳性对照的效应。Holman et al. (2015) 研究了盲法对效应量的影响，并表明在超过 83 项研究中，盲法的作用是减小 Hedges’s g（即阳性对照与阴性对照均值之差除以合并标准差），在某些情况下减小幅度相当大。他们的综述强调了在一项研究中对所有实验组应用盲法的重要性。

#sec("3", [主要对照])

#subsec("3.1", [选择合适的对照处理：并非所有阴性对照都是等同的])

按照定义，我们期望阳性对照在我们的试验中产生效应，而阴性对照则基本上应与溶剂无法区分。事实上，溶剂通常是大多数人使用的阴性对照。我认为，溶剂组严格来说并不是阴性对照组，而更多的是用于评估基线的组别，

以此来判断其他对照组和处理所产生的效应。它的作用在于评估你无法完全控制的因素或无法避免的干预（如给药时的动物操作、饲养条件等）的影响。这种中性对照严格来说不能作为阴性对照的一个原因是，其他实验变量可能与这些不可避免的干预发生交互作用。

这方面已有一些有据可查的实例。例如，已有研究表明，为给大鼠植入脑室内插管所需的手术操作步骤本身就足以改变钙拮抗剂与毒扁豆碱相互作用所引起的行为反应 (Bourson and Moser 1989)。这些实验显示，在大鼠中，假损伤操作消除了硝苯地平对毒扁豆碱所致打哈欠的增强作用，而对硝苯地平增强阿扑吗啡所致打哈欠的作用没有影响。该研究还表明，仅术前给药处理（即去甲丙咪嗪和戊巴比妥）或 7 天隔离就足以降低毒扁豆碱引起的打哈欠反应，并消除硝苯地平对该反应的增强作用。

#subsec("3.2", [溶媒对照])

这似乎是最简单的一类对照组——在相同条件下（预处理时间、体积、浓度等）单纯给予用于配制受试物的溶媒。这种表面的简单性容易让人忽视围绕溶媒选择存在的许多问题。我们关于溶媒效应的大部分数据来自毒理学研究，在这些研究中，就致癌性研究而言，对照动物可能接受溶媒长达 2 年。在这种情况下，主要关注的是溶媒的耐受性和长期毒性，并且已有若干文献指出了多种潜在溶媒的最大耐受剂量 (ten Tije et al. 2003; Gad et al. 2006)。然而，这些浓度虽然可能被耐受，并不意味着它们没有行为学效应。Castro et al. (1995) 考察了几种常用溶媒对小鼠运动的影响，发现含 Tween、DMSO 和乙醇的溶媒在远低于 Gad et al. (2006) 所标示的良好耐受水平的浓度下就产生了显著效应。Matheus et al. (1997) 研究了将 Tween、丙二醇和 DMSO 注入大鼠背侧导水管周围灰质后对高架十字迷宫行为的影响。有趣的是，Castro et al. (1995) 发现 DMSO 降低运动，而 Matheus et al. (1997) 却发现它增加进臂次数。浓度高于 15% 的 DMSO 也被发现会改变大鼠的睡眠结构 (Cavas et al. 2005)。

食物奖赏在许多行为学研究中被广泛用作激励因素，尤其是研究操作性行为的研究。已有研究表明，改变摄食条件以调节动机可影响操作辨别任务中的反应率 (Lotfizadeh et al. 2012)，因此可以预期，使用油类等高热量溶媒可能具有类似效应。尽管似乎还没有已发表的实例，但这是我在下文所述情形中观察到的一种现象

在接受延迟位置匹配任务训练的大鼠中。使用油性溶媒几乎完全消除了反应 (Moser 未发表观察)，尽管我们并未确定这是由于溶媒的高热量含量，还是由于直接将大量油给予胃内后所引起的消化不良所致。

除内在的行为学效应外，许多此类溶剂还会干扰受试药物的药代动力学。ten Tije 等 (2003) 综述了溶剂对联合给药化疗药物药代动力学的临床与非临床影响，Kim 等 (2007) 则报告了溶剂对大鼠体内杀虫剂溴氰菊酯 ADME 特性的显著影响。其中较为突出的例子包括：与市售制剂相比，以 Tween 80 配制的达那唑在犬体内的生物利用度提高了 16 倍 (Erlich et al. 1999)；以 cremephor EL 配制的紫杉醇，其血/血浆比值最多降低 40% (Loos et al. 2002)。

#subsec("3.3", [假手术对照])

当认为实验方案中有一部分操作预期会对结果产生影响时，通常使用“假手术对照”这一术语。尽管可以说与给予药物溶剂相关的操作和注射过程也可能产生某种影响，但“假手术对照”一词通常用于存在某种外科干预的情形。例如，如果实验涉及脑的化学性损伤，则假手术对照将接受类似的外科操作，但不注射毒素，其中包括麻醉、置于脑立体定位仪上、头皮切口、颅骨钻孔、将假套管降入脑内（这一步常被省略）、伤口缝合以及适当的术后护理。如果干预是外科手术切除组织，则假手术对照动物将被麻醉并开腹/开颅，但不进行内部干预，随后缝合伤口并给予与损伤组相同的术后护理。此类组别是必不可少的，因为麻醉和术后疼痛可对实验动物造成很大的应激 (Hüske et al. 2016)。此外，麻醉还被证明会对大鼠记忆产生持久影响 (Culley et al. 2003)。作为一项旨在理解肝再生相关过程的研究的一部分，Werner 等 (2014) 报告了与部分肝切除相比，假手术操作和麻醉对大鼠肝脏 microRNA 表达模式的影响。他们发现，肝切除使 49 种 microRNA 发生改变，假剖腹手术使 45 种发生改变，其中 10 种 microRNA 在真实手术和假手术后均表现出相似的变化。单纯麻醉的影响则小得多，仅有一种 microRNA 的变化方向与手术一致。Cole 等 (2011) 也强调了假手术的影响，他们比较了创伤性脑损伤研究中使用的标准假手术操作（用钻或手工钻孔开颅）与单纯麻醉的效应。他们发现，传统的假手术对照诱导了显著的促炎性、形态学和行为学改变，而这些改变可能会干扰脑损伤模型的解释。

#subsec("3.4", [非中性对照组])

许多实验设计需要不止一个对照组。许多情形都需要一个中性对照组（假处理、未处理等）、一个接受干预的组（药物激发、损伤等）以及一个阳性对照或比较组（一种已知可逆转干预效应的处理——见下文）。将中性对照与干预对照进行比较可显示干预产生了效应——随后干预组便成为旨在逆转其效应的各种处理的比较对象。这种干预可能是损伤对行为的影响（例如 Hogg et al. 1998）、诸如苯丙胺的用以增加自发活动的药物激发（例如 Moser et al. 1995），或诸如饲养条件、饮食、光照周期等的环境改变（例如 He et al. 2010）。能够证明与中性基线相比（或在某些情况下与假处理对照相比），该干预产生了可靠的变化，这一点很重要。如上文所述，这些对照不再是中性的，只有通过适当的预备实验，你才能确定这些干预（假处理或非假处理）在多大程度上干扰了研究的主要目的。这样的预备实验最终有助于减少动物数量，否则可能需要在每个实验中纳入中性对照、假处理对照和干预对照，而不只是假处理对照和干预对照。你预期使用某一特定实验设计的次数，应有助于引导你找到限制动物使用的最佳方案。

#subsec("3.5", [突变、转基因和基因敲除动物的对照])

这是一个庞大的主题，值得单独一篇综述来讨论（见“遗传背景与性别：对药理学研究中研究结果可推广性的影响”一章），此处仅作一些浅显的讨论。与非基因修饰动物相比，突变动物的使用正在增加（例如 UK Home Office statistics, 2017: https://www.gov.uk/government/statistics/statistics-of-scientific-procedures-on-livinganimals-great-britain-2017），并且它们在对照组的选择方面带来了特殊问题。如果转基因动物以纯合子群体形式维持，与最初的未修饰创始品系相比，它们将逐渐出现遗传漂变。建议采用杂合子繁育，并以野生型同窝仔动物作为纯合子动物的对照（Holmdahl and Malissen 2012）。另一种做法是使用来自创始品系的动物，但正如 Kelmensen 所强调的，由于品系数目的增多，这种做法充满困难（https://www.jax.org/news-and-insights/jaxblog/2016/june/there-is-no-such-thing-as-a-b6-mouse）。此外，已知背景品系对转基因动物的表型有重大影响（例如 Brayton et al. 2012; Fontaine and Davis 2016）。Jackson Laboratories 在其网站上有一个专门帮助研究人员为转基因动物选择合适对照的页面：https://www.jax.org/jax-mice-and-services/customer-support/technical-sup port/breeding-and-husbandry-support/considerations-for-choosing-controls。使用

条件性表达系统（突变可以有条件地表达或不表达）能极大提高转基因动物中对照组的针对性（例如 Justice et al. 2011）。

使用同窝仔动物并非总是可行，尤其是在自发性高血压大鼠（SHR）这类近交系突变动物的情况下。对于 SHR，做法是使用 Wistar-Kyoto 大鼠作为血压正常对照，因为它源自相同的祖先 Wistar 品系，但其作为对照的适宜性受到了质疑（Zhang-James et al. 2013）。

#sec("4", [阳性对照])

阴性对照只有一项职责，即提供一个用于评判其他干预措施的基线；而阳性对照则可同时身兼数职。它们可以 (a) 表明实验条件对活性干预措施具有敏感性，(b) 提供可作为评判其他干预措施依据的参考效应量，以及 (c) 提供参考效应，以便评判该特定实验与历史研究的一致性。如果阳性对照与阴性（如溶媒）对照组没有差异，那么在利用新的受试物对结果作出任何解释之前，需要先对数据进行研究。图 3 展示了同时设有阴性对照和阳性对照的实验的一些可能结果，并提示了应当如何解释这些结果。

实验 1 \*

实验 3 \* 阳性对照与该实验无效，受试物阳性对照的配制方式是否不同？

#figimg("7.3", [阳性对照与阴性对照无显著差异时结果的解释。在第一种情形，即实验 1 中，溶媒组 (Veh) 和阳性对照组 (Pos) 均处于其历史范围之内（分别对应水平方向的浅蓝色和绿色阴影框）。星号表示与溶媒相比具有显著差异。在实验 2 和实验 3 中，阳性对照和阴性对照均超出其预期范围。在这两种情形之间，如何解释受试物 T1 和 T2 的效应以及应当提出的问题各不相同。本图受到 PAASP 一篇文章（https://paasp.net/heads-i-win- tails-you-lose/）的启发并改编自该文], "figures/f07_3.png", width: 90%)

证明实验条件对活性干预措施（通常是临床上有活性的物质）具有敏感性，是使用阳性对照的主要原因。正如我们未必知道所有可能影响阴性对照组反应的变量一样，我们同样无法知道所有可能影响我们预期会起作用的干预措施反应的变量。有时实验就是不像我们预期的那样起作用。一个经典的例子是噪声对苯二氮䓬类药物耐受性形成的影响。通常情况下，长期用苯二氮䓬类药物治疗会导致对其抗焦虑和镇静作用产生耐受性。然而，在实验室翻修期间进行的一系列研究未能显示出这一效应，随后更为严格受控的研究表明，在噪声应激条件下，苯二氮䓬类药物会对其镇静作用产生耐受性，但不会对其抗焦虑作用产生耐受性 (File and Fernandes 1994)。

阳性对照的第二种和第三种用途带有一定的质量控制性质。在药物研发过程中，常常需要将一种新化合物与已在临床中显示出效果的化合物或竞争对手的先导化合物进行比较。当研究作用机制相似的化合物时，这一点尤为突出。然而，对于新型作用机制，应保持一定的谨慎。实验条件常常被“优化”，以便检测已知化合物，而这可能会降低其检测具有新型作用机制的化合物的能力。焦虑模型为此提供了一些例证：所有抗焦虑测试都能检测出苯二氮䓬类（benzodiazepines），这是多年来唯一可用的焦虑治疗药物，但这些测试对具有其他作用机制的候选抗焦虑药（如 5-HT1A 部分激动剂，例如丁螺环酮（buspirone））的反应通常较差，后者在临床中已显示出阳性效果，但在动物模型中表现充其量并不一致（如 Moser 1989; Moser et al. 1990）。

当阳性对照未如预期起作用时，重要的是核查历史数值，以确保不是阴性对照产生了异常反应。在任何此类情况下，都必须明确我们所说的“起作用”是什么意思。许多药物可能产生速率依赖性副作用（例如，当活动水平低时增加行为，当活动水平高时减少行为），从而掩盖或增强另一种效应（如 Sanger and Blackman 1976）。在特定的实验设置中意识到这些可能性，有助于更好地理解实验中实际发生了什么。

最后，重要的是实验中所有组都应受到同等对待。我的意思是，它们是初始实验设计的组成部分，与其他组一样接受相同的盲法和随机化，并纳入实验分析。人们可能会先使用简单的两组检验分析阳性对照和阴性对照，如果结果显著，就宣布实验成功。随后进行多组比较，将受试物质的效果与阴性对照进行比较。这样的分析并没有在相同条件下比较阳性对照和受试物质的效果。这引入了一种偏倚，偏向于宣布实验已经“成功”（即阳性对照与阴性对照相比有显著差异），而纳入所有实验组的多组比较可能并不显著。在某些情况下，阳性效应可能表现为单侧损伤，此时

采用受试者内检验来验证实验、却采用受试者间检验来评价受试物质，会加剧这种偏倚。任何未将所有实验组一并纳入的分析都应谨慎看待。

#sec("5", [次级对照])

#subsec("5.1", [基线值能否用作对照？])

基线值可以是非常有用的比较点，但它们与针对后续处理或干预的对照并不相同。如果我们认为对照的设计目的是测量实验中外部变量的影响，那么基线按定义就无法控制随时间发生的后续变化。许多生理参数会随时间变化，例如自主活动量和体温，它们表现出明显的昼夜节律变化（如 Moser and Redfern 1985）。还有许多其他因素能够改变药物效应并随时间变化，例如代谢酶的活性（Redfern and Moser 1988）。

这些变异可以改变药物的作用。用一个测量体温的简单例子即可说明这一点。啮齿动物的体温在 24 h 内呈波动变化，在光照期处于低谷，在黑暗期达到峰值。取决于我们在一天中的何时给药，与基线比较时可能会得出药物升高或降低了体温的结论，而实际上药物并无作用（如 Redfern and Moser 1988）。反之亦然：当与基线比较时，受试物的真实作用可能被昼夜节律变异所掩盖或增强。

测量基线值往往是使实验各组齐同的第一步。必须采用适当的随机化使各组尽可能一致，且基线值的离散程度不应过大。若基线值范围较宽，可采用分层随机化（如 Altman 1999），但实验效应独立于基线的可能性极小。许多药物作用具有基线依赖性或速率依赖性，例如药物对自主活动的影响（如 Glick and Milloy 1973），而且始终存在效应由均值回归所致的风险（如 Morton and Torgerson 2005）。

一种常见做法是将基线用作某种对照值，即以“相对基线的变化”作为主要变量。当基础变量的方差较低时（如未经处理的动物在一天中某一特定时刻的体温），这可能有用；但当测量值显示出较大方差和均值回归时（如未经处理的动物在一天中某一特定时刻的自主活动），则会产生危险的混杂。分析原始数据或分析相对基线的变化量，可能得出不同的统计学结论（如 Le Cudennec and Castagné 2014）。相对基线的变化可作为探索性分析之用，但仍需非常谨慎地解释：在大多数情况下，重复测量分析很可能是总体上更为令人满意的方法。

因此，在非常特定的条件下，基线可以用作对照值。然而，这些条件要求基线值齐同且方差较低，并且实验必须在很短的时间段内完成。这对许多类型的研究可能限制很大，但在适当时，将基线用作对照可以成为减少研究中动物使用数量并提高统计功效的良好途径（部分原因在于低变异的必要性，也在于使用了受试者内统计），这两点在伦理学上都是可取的。

#subsec("5.2", [历史对照值])

与实验中的任何组一样，对照组也可能仅仅因为从总体中随机选取数据而产生虚假结果。此时，相对于该对照组的差异可能被解释为其他组中处理的效果，而事实上差异正是由对照组造成的。正确地进行统计功效设计可以限制这种情况的发生频率，但仍可能时有发生。对于经常开展的实验，例如筛选研究，可以通过将对照组与历史对照进行比较来对此加以控制。

由于对照组的目的是为实验处理提供一个同期的比较基准，因此历史值显然无法履行对照组的全部功能。尤其是，历史对照无法控制某一特定实验所特有的那些“未知的未知”可能带来的影响。事实上，已有研究提出，在肌萎缩侧索硬化（ALS）的 SOD-1 模型中，某些受试物所得结果不可靠，历史对照可能是其原因之一（Scott et al. 2008）；Papageorgiou 等（2017）也证明了在临床研究中用历史对照代替同期对照会引入偏倚。

与此同时，历史对照可以提供一个额外的比较点，为实验操作提供一定的有效性依据。如果你的对照值偏离历史参考值，就能帮助你判断数据是否可能不可靠，并有可能识别出其他此前未知的变量，从而帮助你改进实验方案。同期对照的设计目的并不是提供一个某种意义上独立于当前研究的“真实”值，而是让你能够正确地评价当前的研究。

然而，在某些条件下，或者如果你愿意放宽对真正对照组的部分要求，并且你有一套常规使用的程序，那么在有些情况下，历史对照值可能优于同期对照，并可整合进你的实验中。

其中一种情况已有相当长的历史，即毒理学研究中的情形。例如，有些罕见肿瘤可在大鼠中自发发生，其发生率低于任何规模合理的对照组所能可靠检出的水平。如果在处理组中观察到此类肿瘤，那可能只是偶然，但与未出现此类肿瘤的对照组进行比较，并不能帮助判断情况是否如此。这在毒理学

检测中是一个严重问题，美国毒理病理学会（Society for Toxicologic Pathology）专门成立了历史对照数据工作组（Historical Control Data Working Group）对该问题进行了较为深入的考察。他们针对啮齿类动物增生性病变所进行的完整讨论及最佳实践建议已由 Keenan 等（2009）发表。体外毒性研究也类似，例如体外微核试验中，历史对照被认为对评价数据质量和解释潜在的阳性结果很重要，这一方法已载入 OECD 遗传毒理学检测指南（Lovell et al. 2018）。

有人提出，对于反复进行的研究，历史对照有可能替代同期对照（如 Festing and Altman 2002）。Kramer 和 Font（2017）有力地论证了应将历史对照视为同期对照的替代方案，并对典型条件进行了多项模拟，展示了如何有效利用历史对照来减少动物用量。

#sec("6", [何时不需要对照组？])

简短的回答是：几乎从不。然而，在某些情况下，罕见或个案性事件可以作为效应的初步证据加以报告。两个众所周知且略带调侃意味的例子包括雨伞对狮口袭击的保护作用（Anderson 1991）以及跳伞时使用降落伞以防受伤（Smith and Pell 2003）。尽管采用了幽默的方式，这两篇论文都提出了严肃的观点，而且后者被广泛引用，用以呈现一种类似于某些医疗实践的情境，即某种治疗措施的获益如此显而易见，以至于无需检验。然而，最近的一项分析发现，这种类比往往是错误的：当真正在随机对照临床试验中进行评估时，这类“显而易见”的发现中只有一小部分（27%）显示出显著获益（Hayes et al. 2018）。因此，即使你认为结果如此显而易见，以至于不需要设置像样的对照组，也要意识到你很可能是错的。此外，如果这一点在临床假设中经常成立，我怀疑对于非临床研究而言，它可能几乎在所有情况下都成立。

#sec("7", [结论])

良好的对照组是你的研究得以立足的地面。没有它们，谁知道你会跌落到何处。

#sec-plain([参考文献])

#refs-list(([Aban IB, George B (2015) Statistical considerations for preclinical studies. Exp Neurol 270:82–87], [Altman DG (1999) How to randomize. BMJ 319:703–704], [Ameringer S, Serlin RC, Ward S (2009) Simpson’s paradox and experimental research. Nurs Res 58:123–127], [Anderson DR (1991) Umbrellas and lions. J Clin Epidemiol 44:335–337], [Andrade C (2017) Offspring outcomes in studies of antidepressant-treated pregnancies depend on the choice of control group. J Clin Psychiatry 78:e294–e297], [Bate S, Karp NA (2014) Common control group – optimising the experiment design to maximise sensitivity. PLoS One 9(12):e114872. https://doi.org/10.1371/journal.pone.0114872], [Bourson A, Moser PC (1989) The effect of pre- and post-operative procedures on physostigmineand apomorphine-induced yawning in rats. Pharmacol Biochem Behav 34:915–917], [Brayton CF, Treuting PM, Ward JM (2012) Pathobiology of aging mice and GEM: background strains and experimental design. Vet Pathol 49:85–105], [Castro CA, Hogan JB, Benson KA, Shehata CW, Landauer MR (1995) Behavioral effects of vehicles: DMSO, ethanol, Tween-20, Tween-80, and emulphor-620. Pharmacol Biochem Behav 50:521–526], [Cavas M, Beltran D, Navarro JF (2005) Behavioural effects of dimethyl sulfoxide (DMSO): changes in sleep architecture in rats. Toxicol Lett 157:221–232], [Cole JT, Yarnell A, Kean WS, Gold E, Lewis B, Ren M, McMullen DC, Jacobowitz DM, Pollard HB, O’Neill JT, Grunberg NE, Dalgard CL, Frank JA, Watson WD (2011) Craniotomy: true sham for traumatic brain injury, or a sham of a sham? J Neurotrauma 28:359–369], [Culley DJ, Baxter M, Yukhananov R, Crosby G (2003) The memory effects of general anesthesia persist for weeks in young and aged rats. Anesth Analg 96:1004–1009], [Erlich L, Yu D, Pallister DA, Levinson RS, Gole DG, Wilkinson PA, Erlich RE, Reeve LE, Viegas TX (1999) Relative bioavailability of danazol in dogs from liquid-filled hard gelatin capsules. Int J Pharm 179:49–53], [Festing MF (2001) Guidelines for the design and statistical analysis of experiments in papers submitted to ATLA. Altern Lab Anim 29:427–446], [Festing MF, Altman DG (2002) Guidelines for the design and statistical analysis of experiments using laboratory animals. ILAR J 43:244–258], [File SE, Fernandes C (1994) Noise stress and the development of benzodiazepine dependence in the rat. Anxiety 1:8–12], [Fontaine DA, Davis DB (2016) Attention to background strain is essential for metabolic research: C57BL/6 and the International Knockout Mouse Consortium. Diabetes 65:25–33], [Gad SC, Cassidy CD, Aubert N, Spainhour B, Robbe H (2006) Nonclinical vehicle use in studies by multiple routes in multiple species. Int J Toxicol 25:499–521], [Glick SD, Milloy S (1973) Rate-dependent effects of d-amphetamine on locomotor activity in mice: possible relationship to paradoxical amphetamine sedation in minimal brain dysfunction. Eur J Pharmacol 24:266–268], [Haimez C (2002) How much for a star? Elements for a rational choice of sample size in preclinical trials. Trends Pharmacol Sci 23:221–225], [Hayes MJ, Kaestner V, Mailankody S, Prasad V (2018) Most medical practices are not parachutes: a citation analysis of practices felt by biomedical authors to be analogous to parachutes. CMAJ Open 6:E31–E38], [He M, Su H, Gao W, Johansson SM, Liu Q, Wu X, Liao J, Young AA, Bartfai T, Wang M-W (2010) Reversal of obesity and insulin resistance by a non-peptidic glucagon-like peptide-1 receptor agonist in diet-induced obese mice. PLoS One 5:e14205], [Head ML, Holman L, Lanfear R, Kahn AT, Jennions MD (2015) The extent and consequences of p-hacking in science. PLoS Biol 13:e1002106], [Hogg S, Sanger DJ, Moser PC (1998) Mild traumatic lesion of the right parietal cortex in the rat: characterisation of a conditioned freezing deficit and its reversal by dizocilpine. Behav Brain Res 93:157–165], [Holman L, Head ML, Lanfear R, Jennions MD (2015) Evidence of experimental bias in the life sciences: why we need blind data recording. PLoS Biol 13:e1002190], [Holmdahl R, Malissen B (2012) The need for littermate controls. Eur J Immunol 42:45–47], [Hüske C, Sander SE, Hamann M, Kershaw O, Richter F, Richter A (2016) Towards optimized anesthesia protocols for stereotactic surgery in rats: analgesic, stress and general health effects of], [injectable anesthetics. A comparison of a recommended complete reversal anesthesia with traditional chloral hydrate monoanesthesia. Brain Res 1642:364–375], [Johnson PD, Besselsen DG (2002) Practical aspects of experimental design in animal research. ILAR J 43:202–206], [Julious SA, Mullee MA (1994) Confounding and Simpson’s paradox. BMJ 309:1480], [Justice MJ, Siracusa LD, Stewart AF (2011) Technical approaches for mouse models of human disease. Dis Model Mech 4:305–310], [Keenan C, Elmore S, Francke-Carroll S, Kemp R, Kerlin R, Peddada S, Pletcher J, Rinke M, Schmidt SP, Taylor I, Wolf DC (2009) Best practices for use of historical control data of proliferative rodent lesions. Toxicol Pathol 37:679–693], [Kim KB, Anand SS, Muralidhara S, Kum HJ, Bruckner JV (2007) Formulation-dependent toxicokinetics explains differences in the GI absorption, bioavailability and acute neurotoxicity of deltamethrin in rats. Toxicology 234:194–202], [Kramer M, Font E (2017) Reducing sample size in experiments with animals: historical controls and related strategies. Biol Rev 92:431–445], [Le Cudennec C, Castagné V (2014) Face-to-face comparison of the predictive validity of two models of neuropathic pain in the rat: analgesic activity of pregabalin, tramadol and duloxetine. Eur J Pharmacol 735:17–25], [Lew MJ (2008) On contemporaneous controls, unlikely outcomes, boxes and replacing the ‘Student’: good statistical practice in pharmacology, problem 3. Br J Pharmacol 155:797–803], [Loos WJ, Szebeni J, ten Tije AJ, Verweij J, van Zomeren DM, Chung KN, Nooter K, Stoter G, Sparreboom A (2002) Preclinical evaluation of alternative pharmaceutical delivery vehicles for paclitaxel. Anti-Cancer Drugs 13:767–775], [Lotfizadeh AD, Redner R, Edwards TL, Quisenberry AJ, Baker LE, Poling A (2012) Effects of altering motivation for food in rats trained with food reinforcement to discriminate between d-amphetamine and saline injections. Pharmacol Biochem Behav 103:168–173], [Lovell DP, Fellows M, Marchetti F, Christiansen J, Elhajouji A, Hashimoto K, Kasamoto S, Li Y, Masayasu O, Moore MM, Schuler M, Smith R, Stankowski LF Jr, Tanaka J, Tanir JY, Thybaud V, Van Goethem F, Whitwell J (2018) Analysis of negative historical control group data from the in vitro micronucleus assay using TK6 cells. Mutat Res 825:40–50], [Machin I, Gurrel R, Corradini L (2009) Impact of study blinding on outcome of behavioural studies in pain research. Proceedings of the British Pharmacological Society. http://www.pa2online. org/abstracts/1Vol7Issue3abst002P.pdf], [Matheus MG, de-Lacerda JC, Guimarães FS (1997) Behavioral effects of “vehicle” microinjected into the dorsal periaqueductal grey of rats tested in the elevated plus maze. Braz J Med Biol Res 30:61–64], [Morton V, Torgerson DJ (2005) Regression to the mean: treatment effect without the intervention. J Eval Clin Pract 11:59–65], [Moser PC (1989) An evaluation of the elevated plus-maze test using the novel anxiolytic buspirone. Psychopharmacology 99:48–53], [Moser PC, Redfern PH (1985) Circadian variation in behavioural responses to 5-HT receptor stimulation. Psychopharmacology 86:223–227], [Moser PC, Sanger DJ (1999) 5-HT1A receptor antagonists neither potentiate nor inhibit the effects of fluoxetine and befloxatone in the forced swim test in rats. Eur J Pharmacol 372:127–134], [Moser PC, Moran PM, Frank RA, Kehne JH (1995) Reversal of amphetamine-induced behaviours by MDL 100,907, a selective 5-HT2A antagonist. Behav Brain Res 73:163–167], [Moser PC, Tricklebank MD, Middlemiss DN, Mir AK, Hibert MF, Fozard JR (1990) Characterization of MDL 73005EF as a 5-HT1A selective ligand and its effects in animal models of anxiety: comparison with buspirone, 8-OH-DPAT and diazepam. Br J Pharmacol 99:343–349], [Papageorgiou SN, Koretsi V, Jäger A (2017) Bias from historical control groups used in orthodontic research: a meta-epidemiological study. Eur J Orthod 39:98–105], [Redfern PH, Moser PC (1988) Factors affecting circadian variation in responses to psychotropic drugs. Ann Rev Chronopharmacol 4:107–136], [Rucker G, Schumacher M (2008) Simpson’s paradox visualized: the example of the rosiglitazone meta-analysis. BMC Med Res Methodol 8:34], [Sanger DJ, Blackman DE (1976) Rate-dependent effects of drugs: a review of the literature. Pharmacol Biochem Behav 4:73–83], [Scott S, Kranz JE, Cole J, Lincecum JM, Thompson K, Kelly N, Bostrom A, Theodoss J, Al-Nakhala BM, Vieira FG, Ramasubbu J, Heywood JA (2008) Design, power, and interpretation of studies in the standard murine model of ALS. Amyotroph Lateral Scler 9:4–15], [Simmons JP et al (2011) False-positive psychology: undisclosed flexibility in data collection and analysis allows presenting anything as significant. Psychol Sci 22:1359–1366], [Singh VP, Pratap K, Sinha J, Desiraju K, Bahal D, Kukreti R (2016) Critical evaluation of challenges and future use of animals in experimentation for biomedical research. Int J Immunopathol Pharmacol 29:551–561], [Smith GCS, Pell JP (2003) Parachute use to prevent death and major trauma related to gravitational challenge: systematic review of randomised controlled trials. BMJ 327:1459], [Szekér S, Fogarassy G, Vathy-Fogarassy A (2017) Comparison of control group generating methods. Stud Health Technol Inform 236:311–318], [ten Tije AJ, Verweij J, Loos WJ, Sparreboom A (2003) Pharmacological effects of formulation vehicles. Clin Pharmacokinet 42:665–685], [Werner W, Sallmon H, Leder A, Lippert S, Reutzel-Selke A, Morgül MH, Jonas S, Dame C, Neuhaus P, Iacomini J, Tullius SG, Sauer IM, Raschzok N (2014) Independent effects of sham laparotomy and anesthesia on hepatic microRNA expression in rats. BMC Res Notes 7:702], [Zhang-James Y, Middleton FA, Faraone SV (2013) Genetic architecture of Wistar-Kyoto rat and spontaneously hypertensive rat substrains from different sources. Physiol Genomics 45: 528–538],))

#oa-note()
