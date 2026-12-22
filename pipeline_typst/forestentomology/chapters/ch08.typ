#import "../style.typ": *

#chapter(8)[昆虫与森林演替]

#author-line[Sean C. Thomas]

#affil-block(([引用：Thomas, S.C. (2021) Insects and forest succession. In: Forest Entomology, J. Allison, editor, Springer-Verlag, New York. In press.], [S. C. Thomas ✉ 多伦多大学林业与保护研究所，多伦多，安大略省，加拿大 电子邮箱：sc.thomas\@utoronto.ca],))

#h2([8.1 引言——植物生态学中“演替”的基础])

在西方思想中，长期以来甚至自古以来就有一种信念，认为森林，特别是那些相对不受人类明显影响的未经营森林，是永恒不变的；这就是德语词汇“urwald”或“原始森林”所蕴含的意义，它影响了19世纪林学和生态学等新兴科学学科诞生初期对森林的早期思考。然而，所有的森林，包括现存的古老森林，实际上都处于不断变化的状态中。除了由于季节性变化以及森林对环境变迁的响应所引起的变化外，森林几乎总是表现出物种组成、结构和生态系统过程的定向变化，这被称为演替（专栏 8.1）。通常，森林演替是由干扰（专栏 8.1）引发的，干扰被定义为一种（或多或少）离散的事件，在此过程中，部分或全部植被被破坏或从系统中移除。最常见的森林干扰因子是火灾、风暴、洪水以及（非常普遍的）人类活动导致的树木移除；然而，在许多森林生态系统中，包括昆虫在内的动物以及真菌病原体等微生物，也可能是重要的干扰因子。演替通常可以被视为干扰事件发生后系统生物恢复的过程。

专栏 8.1 演替与干扰的定义 “干扰”和“演替”这两个术语在生态学文献中都有着悠久的使用历史，关于其精确定义的争论也同样由来已久。对大多数生态学家而言，“干扰”意味着与离散事件（如火灾、风暴或森林采伐）相关的生物量的大幅且突然的减少。基于初级生产者生物量损失的干扰定义由 Grime (1979, 2006) 提出，也是最常被引用的定义。Grime 认为，更广泛的定义包含了太多类型的环境扰动，以至于失去了实用性：例如，森林群落对大气污染物或气候变化的响应，通常与皆伐后的变化几乎没有共同之处。同样，一些关于“演替”的提议定义涵盖了群落（或生态系统）结构、功能或组成的任何变化。然而，这种包罗万象的定义因过于宽泛而受到广泛批评，因为它包含了从群落漂移（稳定条件下单个物种种群的随机变异）到对大气污染物的响应等各种模式和过程。

在承认存在其他定义的同时，本章（以及大多数的生态学和林学文献）遵循以下本质上是对 Grime (1979; 2006) 定义的转述：

干扰：一种移除生物量的事件。演替：群落结构随时间的定向变化。

自生态学这门学科诞生以来，理解干扰后优势植被在结构、物种组成和多样性方面的演替变化一直是其核心焦点。许多关于演替的早期观点和概括——例如永恒不变的“原始森林”这一概念——尽管已被令人信服地证伪，却依然保持着惊人的影响力。因此，本文采用历史视角作为分析框架。

生态演替最早的1正式研究集中在沙丘植被上（Cowles 1899, 1901），但生态学家很快开始在森林生态系统中考察这一过程（Gleason 1917; Lee 1924）。由于树木寿命较长，由演替驱动的森林群落组成变化可能历经数百年至数千年。这一时间尺度对理解决定森林演替模式的机制提出了长期挑战，因为在正确的时间尺度上进行操纵性实验甚至连续观测几乎是不可能的。1 作为昆虫学家特别感兴趣的历史注记，在19世纪80年代，Pierre Mégnin 的工作（Michaud 等 2015）对生态演替理论的发展有着更早且惊人相似的贡献。Mégnin 受过兽医和昆虫学训练，他是第一个系统研究昆虫在人类尸体上定殖时间的人，旨在支持法医在法庭案件中的工作。他描述了八个在尸体上形成可预测序列的定殖昆虫“小队”，并使用“演替”一词来描述这种模式（Mégnin 1894）。这种模式的可预测性随后在文献中受到了美国医生 Murray Motter（Motter 1898）的挑战，这与 Clements-Gleason 争论的某些方面平行，但比后者早了二十多年（Michaud 等 2015）。因此，从简单的概念表征到复杂的模拟模型，模型在森林演替的研究中发挥了核心作用。一些最早的生态学计算机模拟模型，例如森林“间隙模型” JABOWA 和 FORET（Botkin 等 1972; Shugart 1984），专门旨在阐明森林演替的机制。这种对森林演替的关注至今仍是生态学建模中的核心课题（例如 Pacala 等 1993; Liu 和 Ashton 1995; Grimm 等 2005; Taylor 等 2009; Ma 等 2022）。然而，关于演替的早期探索依赖于更简单的概念模型，这些模型至今仍具影响力。

从历史上看，Frederic E. Clements (1916, 1936) 的著作对演替过程及其所涉及的生态机制的概念化产生了巨大影响。Clements 提出了两个核心理论。第一个观点是，演替通常通过促进作用进行，即定殖物种创造出有利于其他物种成功的条件。例如，早期定殖的树种会以某种方式增加土壤有机质和营养状况，从而使演替后期的物种能够成功定居和生长（Clements 1916）。第二个理论是顶级群落，在给定的土壤（生境）和气候条件下，演替会逐渐趋向于该群落（Clements 1936）。顶级群落被假设在很长一段时间内是稳定的，在物种组成上不表现出定向变化。

在随后的几年里，顶级群落概念和演替中促进作用的主导地位都受到了激烈的争论。最引人注目的是，Henry Gleason 提倡一种演替的个体论观点，提出生态群落以非决定论的方式形成和发展（Gleason 1926）。另一位有影响力的生态学家 Alexander Watt 描述了一些系统，在这些系统中，演替似乎是循环的，没有固定的终点（Watt 1947）。Frank Egler 提供的证据表明，在演替后期占据优势的物种通常在演替早期就已经存在，并且可能存在“优先效应”，即植物物种的早期存在可能会强烈影响随后的演替模式（Egler, 1954）。Egler 强烈反对他所称的 Clements 的“接力植物区系”模型，甚至悬赏 10,000 美元给任何能证明至少经历 5 个阶段的 Clements 式演替清晰案例的生态学家（Anderson 2018）。该奖金从未被领取。

顶级群落的概念同样受到了广泛的批评，在现代生态学中，它被视为一种在自然界中并未真正观察到的抽象概念。因此，特定的森林可能被认为是“演替后期”（即由演替早期不典型的物种占优势，且物种组成不经历快速的演替变化），但本质上没有哪片森林是真正不表现出定向变化的生态顶级群落。真正生态顶级群落不存在的主要原因是：（1）当前群落与气候条件不匹配；（2）干扰的持续存在，包括群落“内源性”的干扰（例如单株树木死亡后形成的林窗）；以及（3）大规模干扰的回归间隔足够短，以至于群落无法达到平衡（Pickett 和 McDonnell 1989）。

大量常用的术语和概念与生态演替相关（专栏 8.2）。有人认为与生态演替相关的术语存在大量的冗余（Pulsford 等 2016）；然而，在任何关于演替的讨论中，都很难避免陷入术语的泥潭。演替在经典上被描述为分为原生演替和次生演替（分别发生在“新”基质和“先前被占据”的基质上）；在次生演替中，源自干扰前群落的个体和结构被称为“生物遗产”。额外的描述词经常被用来描述演替的模式，包括“进展性”、“退行性”、“循环性”和“停滞性”演替。干扰后最初定殖于地点的物种通常被称为“先锋”物种。尽管 Clements 意义上的“顶级群落”这一术语和概念在现代生态学中已被摒弃，但演替后期的森林群落通常被称为“演替后期”，这类森林的典型特征是随着单株树木衰老死亡而形成林窗，从而产生内源性的小规模干扰事件。这种林窗的形成，连同林窗地点的森林再生过程，被称为“林窗动态”，是大多数演替后期森林的特征。

专栏 8.2 森林演替概念与术语 群落：在给定空间和时间内相互作用的一组生物，通常量化为这些生物的相对多度。

原生演替：发生在缺乏先前群落区域的演替，例如植物在新生沉积物上的定殖。

次生演替：发生在已有先前群落区域的演替。

进展性演替：伴随总生物量增加的演替。

退行性演替：伴随总生物量减少的演替。

循环性演替：物种随时间相互更替的演替。

停滞性演替：未出现典型演替阶段进程的演替，通常与人为影响或入侵物种效应有关。

先锋物种：干扰后早期的定殖物种；同义词包括“短命物种”、“逃逸物种”和“机会主义物种”。

林窗动态：晚期演替森林系统中树木死亡及随后的森林再生过程。

初始植物区系：一种理论，认为所有物种，包括那些在演替后期占优势的物种，在演替早期就已经存在，但其多度会发生变化。

接力植物区系：一种理论，认为物种群在演替过程中定殖于特定地点并随后消失，其典型作用是使该地点对自己变得不那么适宜，而对后续的物种群变得更加适宜。

生物遗产：从干扰前群落中保留下来的结构或生物。

演替系列：演替阶段。

演替后期群落：由演替后期（非先锋）物种占优势的群落。

原生林：未被采伐过的森林。

老龄林：定义多样——一种常见的生态学定义是表现出林窗动态的演替后期森林。

“老龄林”一词在某种程度上是有问题的。它带有 Clements 式顶级群落的内涵，因此一些生态学家和林学家避免使用它。在许多地区，存在基于管理目标或在法律框架中明确规定的“老龄林”工作定义。例如，在加拿大安大略省，法规将“老龄林”定义为优势树木树龄超过 70–150 年的森林，具体取决于生物地理区域和优势树种（Uhlig 等 2001）。从现代生态学的角度来看，“老龄林”通常被用作表现出林窗动态的演替后期森林的同义词；如下文所述，这是与林分结构发育阶段相关的常用用法。然而，最近的使用分析强调，“老龄林”的精确含义在生态学和林学文献中差异很大（Wirth 等 2009）。

#h2([8.2 森林群落的演替变化——模型与机制])

使用植物生态学研究作为理解包括昆虫在内的其他生物演替模式的基础，有几个原因。如上所述，生态学中关于演替思想的历史发展几乎完全基于植物群落。人们也普遍认为，植物在决定其他生物，特别是昆虫的多样性方面通常具有首要的重要性（Siemann 等 1998; Castagneyrol 和 Jactel 2012）。因此，人们通常会预期，驱动演替过程中植物物种更替和多样性变化的相同生态过程，也会在昆虫群落中得到反映。植物物种组成的变化可能是，也可能不是植被影响昆虫群落的主要机制。最近的研究强调了森林林分结构和动态的变化（与植物群落组成的变化不同）在理解森林昆虫演替模式中的重要性。此外，单株树木本身形态和生理上与年龄相关的变化，对于那些与活树密切相互作用的类群（如植食性昆虫和传粉者）的昆虫群落，可能会产生重要的后果。

早期植物生态学家所追求的那种关于演替的广泛概括或“定律”仍然难以捉摸。20 世纪 70 年代，Drury 和 Nisbet (1973) 以及 Connell 和 Slatyer (1977) 对演替模式和机制的各种观点进行了多元化的调和，他们关注的是机制而非最终形成的模式。一般机制可归类为涉及促进、耐受或抑制的过程。在“促进”作用中，物种以一种使其更适合其他物种定居的方式改变环境。演替中的耐受过程涉及资源水平的逐渐降低，以及根据物种耐受低资源能力进行的筛选；基于耐受性的演替模型已由 David Tilman (1982, 1985) 进行了详细阐述。“抑制”过程涉及所有物种对被取代的抵抗，使得早期定居者能够持续存在，直到它们完成生命周期。值得注意的是，“机制”和“模型”这两个术语本身的含义在生态演替相关研究中有着悠久的争论历史 (Pickett et al. 1989)。总的来说，“机制”是在较低组织层级上运作并解释在较高层级上观察到的模式的过程。最近一些在概念上统一群落生态学的努力，主张关注类似于种群遗传学中作用于基因频率的过程和机制（即选择、漂变、迁入和物种形成：Vellend 2016）；然而，这种关注似乎完全摒弃了对演替的研究。

从 20 世纪 60 年代开始，一个受到研究关注的核心问题是生态多样性（最常见的是通过局部物种丰富度或多样性指数来衡量的物种多样性）在演替过程中的发展。一个早期的概括是，物种多样性在演替过程中的增加是普遍现象 (Margalef 1968; Odum 1969)。然而，来自植物群落的经验数据通常并不支持这一说法 (Drury and Nisbet 1973)，尽管在热带森林中发现了物种多样性在演替后期林分中达到最大的证据 (Brünig 1973)。相比之下，自然干扰率高的群落通常被发现其植物物种多样性在演替早期达到峰值，例如澳大利亚硬叶林群落 (Purdie and Slatyer 1976) 以及一些西部针叶林 (Habeck 1968; Peet 1978)。其他研究在多种系统中提供了强有力的证据，表明森林植物多样性在演替中期达到峰值（演替过程中的驼峰型模式）（例如 Schoonmaker and McKee 1988; Sheil 2001）。

在热带森林演替中期观察到的物种丰富度峰值 (Eggeling 1947) 被用作 Joseph Connell 阐述具有影响力的中度干扰假说 (Connell 1978) 的主要例证。该假说指出，物种多样性预计在中等强度或频率的干扰下达到最大值：在高干扰制度下，只有少数物种（通常是先锋物种）能够存活；而在极低干扰下，预计会有少数物种在竞争中胜出。尽管通常归功于 Connell，但中度干扰假说的主要要素可以追溯到更早时期 (Wilkinson 1999)，特别是 Grime (1973) 和 Horn (1975) 的著作。

虽然直观，但中度干扰假说在理论基础上屡受质疑 (Huston 1979; Fox 2013)，且在经验证据上支持度并不高 (Mackey and Currie, 2001; Bongers et al. 2009)。特别是，早就有观点指出，局部（α）多样性对干扰的响应预计会随立地生产力而变化 (Huston 1979, 2014: 图 8.1)。Huston 的种群平衡理论预测，在生长速率极低的低生产力系统中，任何干扰都可能导致物种局部灭绝；在这种情况下，预计多样性峰值出现在低干扰率下。在生长速率极高的高生产力系统中，竞争排斥可能迅速发生，预计多样性峰值出现在高干扰下。该分析表明，中度干扰假说仅适用于中等生产力水平。尽管中度干扰假说的提出部分是为了解释多样性演替模式中的驼峰型模式，但其在这些模式中的应用仍然有些模糊。中度干扰假说和动态平衡模型都没有对干扰事件发生后立即预期的多样性水平做出明确预测，因为这在很大程度上取决于定居和“遗留”效应，而这些效应并不属于这两个模型的一部分。

另一个可能为演替过程中物种多样性的多变模式提供替代解释的假说是：在现行干扰制度下，景观尺度上最频繁出现的演替阶段，其多样性最高 (Denslow 1980)。这一论点的要旨是，根据岛屿生物地理学理论 (MacArthur and Wilson 1967)，区域物种库是生境面积的函数。因此，干扰频率较低的地区预计在演替后期林分中表现出最大多样性，因为有更多的机会通过迁入和物种形成来增加适应演替后期条件的区域物种库。相反，干扰频繁的地区以及从干扰中恢复缓慢的地区，预计会积累更大的适应演替早期生境的物种库。这一理论框架得出的预测是，物种多样性的演替模式可能会因区域干扰制度的不同而表现出显著的生物地理差异。

#fig("8.1", [基于人口统计学平衡模型（Huston 1979, 2014）的物种多样性与干扰机制之间的假定关系；在生产力的中等水平下，预计会出现“中度干扰假说”模式], [#figph("8.1")])

#h3([8.2.1 林分结构与动态])

演替模式本身主要从群落的物种组成（即物种多度和多样性模式）方面进行分析，而不是从结构特征方面。然而，如下文所述，长期以来也有应用林学文献在描述干扰事件后的森林再生模式时，侧重于林分结构而非物种组成。事实上，林分结构通常被认为是决定森林生物多样性模式的首要因素（例如 Spies 1998; McElhinny et al. 2005）。此处的森林结构通常根据宏观生境要素的模式来定义，例如树木密度和断面积、叶面积指数、林窗大小分布，以及粗木质残体的数量和腐烂等级，同时也涵盖了土壤特征，如枯落物层厚度、腐殖质形态，以及与林窗更新相关的坑丘地形的发育 (Spies 1998; Franklin et al. 2002)。

#fig("8.2", [林分替换干扰后林分发育的阶段。注意林分起始阶段密集草本植被和遗留结构的存在，郁闭阶段整齐、郁闭的林冠和缺乏下木植被，林下再发育阶段小型树冠间隙和耐阴植被的更新，以及“老龄林”阶段不均一的结构、林冠间隙、粗木质残体和成片的耐阴林下植被], [#figph("8.2")])

Oliver (1980) 描述的林分发育四阶段方案已被广泛采用（注意，类似的描述在较早的林学教科书中也很常见（例如 Toumey and Korstian 1937），并源自 19 世纪的德国林学文献）。该四阶段方案（图 8.2）将林分发育分为：(1) 林分起始阶段，即新的树木群落建立；(2) 郁闭竞争阶段，即树木为资源进行激烈竞争，并出现高密度依赖性死亡；(3) 林下层再起始阶段，即林冠中形成足够的林窗，允许地被植被发育和耐荫树种的补充；以及 (4) 老龄林阶段，其特征是个体树木的衰老和林窗动态。

最近对该方案的批评和扩展进行了一些重要的改进 (Franklin et al. 2002)。首先，来自干扰前林分的“遗留”投入，包括死树和活树，会严重影响林分发育，特别是在林分起始阶段。其次，老龄林阶段是多个不同林分发育阶段的集合。许多森林拥有被称为“长寿先锋树种”的物种，这些树木在开阔地定居，但可以存活数百年至 1000 多年（例如北美西部的花旗松 (_Pseudotsuga menziesii_)）。保留了这些长寿先锋树种的演替后期森林，在结构和物种组成上通常与更晚的阶段截然不同。部分由于这种效应，演替后期林分中通常会出现生物量积累的峰值，这通常应被视为与“老龄林”林分不同：“过渡性老龄林”一词有时被用来描述此类林分 (Wirth et al. 2009)。在某些系统中，存在一种明显的长期“生态系统退化”模式，表现为生产力下降，通常伴随着土壤酸化；这在北方森林中记录尤为详尽 (Wardle et al. 2003)，但似乎在许多森林系统中都很常见 (Wardle et al. 2004)。第三，存在一些重要的事件和过程，它们可能与所描述的林分发育阶段之间的过渡相对应，也可能不对应。例如，林冠郁闭通常被用来区分林分起始阶段和郁闭竞争阶段；然而，在林冠郁闭后并不会立即观察到密度依赖性死亡。个体树冠之间林窗的发育是林下层再起始阶段的标志性特征；这些林冠空隙通常源于“树冠羞避”效应（例如 Fish et al. 2006），这种效应在不同树种间差异很大，并对环境条件（如盛行风制度）做出响应。如上所述，“老龄林”一词在暗示 Clementsian “顶级”群落方面也存在问题，因此林分发育的后期阶段最好称为“演替后期”或“林窗动态”阶段。

除了森林结构而非组成可能是森林生物（特别是节肢动物）群落模式的更好预测指标这一观点外，关注林分结构和动态阶段对于发展关于森林演替的广泛概括也很重要。首先，显而易见的是，群落组成具有高度随机性，特别是在演替早期，因此通常不存在定义明确的“演替群落”。相比之下，有证据表明，林分结构特征在多种森林系统中通常遵循相似且可预测的模式 (Oliver and Larsen 1996)。因此，林分结构模式不仅与从昆虫生境角度来看重要的多种机制（例如粗木质残体、林冠树木衰老和林窗形成等遗留结构）密切相关，还可能增强不同研究之间的可比性。

John Lawton 在 20 世纪 80 年代提出了林分结构作为节肢动物多样性预测指标的一般概念 (Lawton 1983)；然而，其对森林结构的构想与上述内容有所不同。Lawton 关注的是林冠结构复杂性，并未考虑粗木质残体或土壤因素。Lawton 还预测结构复杂性会随林龄持续增加，而林分发育视角则指出，遗留结构和斑块状更新通常会导致干扰事件后不久环境异质性较高，而在郁闭竞争阶段环境异质性较低。因此，可以将林分结构发育作为昆虫群落演替模式预测指标的假说，视为 Lawton 植物结构假说的延伸，但又与之不同。

#h3([8.2.2 树木个体发育])

关于森林演替模式潜在机制的另一个近期视角，且与节肢动物群落特别相关，是树木生理和功能生物学中与年龄相关的变化。个体林冠树木的寿命通常贯穿于所观察到的演替模式的持续时间；在经营林和干扰回归间隔短的森林中，情况基本总是如此。树木在个体发育过程中，不仅在结构特征上，而且在生理上通常表现出巨大且可预测的变化，包括叶片和木质组织化学成分的巨大变化 (Meinzer et al. 2011)。从节肢动物的角度来看，一些重要的组织水平个体发育变化包括：(1) 叶片厚度和叶片单位面积质量增加 (Thomas and Winner 2002)；(2) 叶片氮浓度降低以及随之而来的叶片光合能力下降 (Bond 2000)；以及 (3) 叶片韧性增加 (Mason et al. 2013)。此类变化的机制包括随着树木生长而增加的树木水分运输限制 (Bond 2000; Koch et al. 2004)，以及分配模式的变化，包括随着树木年龄增长对生殖结构分配增加的影响 (Thomas 2011)。一些重要性状表现出强烈的非线性趋势，这可能是生殖分配效应的结果：例如，在温带阔叶树中，叶片氮含量和光合能力表现出驼峰型模式，在幼龄树中达到峰值 (Thomas 2010)。据推测，个体发育趋势可能部分反映了叶片植食性昆虫防御的选择压力 (Boege et al. 2011; Mason and Donovan 2015)。然而，植食性昆虫防御化合物的产生与树龄之间似乎没有普遍的模式 (Barton and Koricheva 2010)，间接防御和植食性耐受性同样表现出多变的模式 (Boege et al. 2011)。

树木结构在宏观方面的个体发育变化也很常见，其中一些早已被公认为对节肢动物的栖息地利用具有重要意义。树木通过木栓形成层产生逐层增加的树皮（周皮）细胞；因此，树皮厚度随树龄增加，并从基部向外围枝条逐渐减小。以木质组织为食的刺吸式昆虫（如蚧虫，半翅目胸喙亚目）必须穿透树皮组织，但能从树皮裂缝中降低的水分胁迫中获益。这种权衡被认为导致了在某些系统中观察到的中等大小树木上蚧虫丰度达到峰值的现象（Wardhaugh et al. 2006）。大枝条的产生可能导致土壤被截留在树冠内，形成独特的“树冠土壤”环境，在某些系统中，这是特化节肢动物群落的栖息地（Lindo and Winchester 2006）。正如 Lawton (1983) 所指出的，随着树木个体发育，分枝结构复杂性的增加可能对节肢动物栖息地有重要贡献。另一个宏观模式是与年龄相关的树冠稀疏化，这在温带（Nock et al. 2008）和热带（Quinn and Thomas 2015）树木中均有记录。老龄树木的冠内叶面积指数下降至刚进入林冠的幼龄树木所观察到的 1/2 或 1/3。表现出树冠稀疏化的老龄树木的树冠，可能为树冠昆虫提供了截然不同的热环境。此外，许多树种的繁殖延迟较长，且树木在个体发育过程中通常表现出增加的繁殖投入（Thomas 2011）；这些模式必然会影响依赖花或果实作为资源或栖息地要素的节肢动物。

#h2([8.3 森林昆虫演替的关键问题])

森林经营通常导致演替后期森林被结构简化、树种组成改变的幼龄森林所取代。昆虫和非昆虫节肢动物构成了大多数森林生态系统中宏观类群的主体，因此，了解昆虫群落与林分发育相关的变化至关重要。涉及这些响应的机制和过程，对于制定旨在减轻大规模森林经营不利影响的保护和管理方法同样具有核心意义。除了昆虫群落的森林尺度演替模式外，人们还预期会发现与个体活树老化相关的演替过程，以及与树木相关的结构（如死木）中的演替过程。这些模式既具有基础研究价值，又从管理角度对整个森林的演替模式有所贡献。此外，一些昆虫本身就是导致林分更替干扰事件的原因，并可能通过取食和其他相互作用影响森林演替过程。

本章余下部分将探讨以下问题：（1）森林节肢动物群落如何随林分发育在物种丰富度、总体丰度和群落组成方面发生变化，哪些机制解释了这些模式？（2）是否有证据表明森林节肢动物群落存在两个以上的不同演替阶段？（3）节肢动物多样性是否基本上随演替过程追踪植物多样性？（4）哪些昆虫类群通常依赖于演替后期森林，哪些机制和过程解释了这种依赖性？（5）与树木密切相关的森林节肢动物群落是否随树木大小和年龄而变化？（6）鉴于粗木质残体在驱动森林昆虫节肢动物的许多模式中的重要性，关于木质残体本身上的昆虫演替有何证据？最后，我将简要概述昆虫对森林演替过程的影响，包括导致林分更替干扰事件的昆虫，以及昆虫对森林演替的总体影响。

#h3([8.3.1 森林节肢动物群落中观察到的演替模式])

多样性与林龄之间关系的形态是演替模式的一个核心描述指标（图 8.1）。然而，许多已发表的关于森林昆虫演替的研究都是基于少数（通常仅 2 个）林分年龄、演替阶段或林分发育类别。研究往往缺乏真正的重复，使得无法将演替模式与林分间的变异区分开来。表 8.1 总结了那些具有真正重复（或通过 12 个或更多采样林分检查了连续变异）、包含 2 个以上类别，且涵盖了陆地森林节肢动物受干扰后至少 15 年恢复期的实证研究。

正如在旨在检验中度干扰假说的综合研究中所发现的那样（MacKey and Currie 2001; Shea et al. 2004），尽管在综合大型数据集时可能会出现该假说所预测的驼峰型关系，但在个别研究中并未始终观察到这种关系（Bongers et al. 2009; Yeboah and Chen 2016）。森林节肢动物群落物种丰富度的定性演替模式在不同研究和特定系统之间似乎存在相当大的差异（表 8.1）。总体而言，发现物种丰富度随林龄呈负趋势的研究比例略高于呈正趋势的研究（33% 对 27%）；只有 15% 的研究表现出驼峰型关系，即在中等林龄时达到峰值，而 9% 的研究显示出“U 型”模式（表 8.1）。然而，就生物群系而言，模式的二分法是明显的：在北方森林和温带森林中，大多数研究（68%）发现物种丰富度随林龄呈下降或 U 型模式，而在热带森林中，大多数研究（80%）显示物种增加或驼峰型模式（表 8.1）。

Paquin (2008) 是为数不多的评估了整个林龄和发育阶段范围内的模式的已发表著作之一。这项研究为北方森林中步甲科（Carabidae）甲虫的物种丰富度与林龄之间的“U 型”关系提供了令人信服的证据（图 8.3）。许多其他北方和温带森林研究没有足够的林龄范围或足够的重复，无法观察到极老龄林分中物种丰富度的增加。因此，观察到的负相关关系可能对应于“截断的”U 型模式。另一项涵盖了非常大年龄跨度的北方研究是 Gibb et al. (2013) 的研究，他们注意到在一个长期的演替序列中，物种丰富度主要在最老的林分中增加（且他们没有对采伐后不满 5 年的林分进行采样）。另外两项得到充分支持的 U 型模式研究也已发表：一项关于西班牙松树人工林中步甲科甲虫的研究（Taboada et al. 2008），以及一项关于墨西哥北部刺灌丛中叶甲科（Chrysomelidae）甲虫的研究（Sánchez-Reyes et al. 2019）。

总的来说，表 8.1 中报告的模式似乎既不支持中度干扰假说的预测，也不支持建立在其基础上的种群平衡模型（Huston 1979, 2014）的预测。北温带森林，特别是北方森林，其生产力远低于大多数热带森林，因此预计其多样性随林龄的下降（由于竞争排斥效应）会比热带森林不那么显著。然而，发现的趋势恰恰相反。一些重复性最好的研究显示了演替过程中物种丰富度的 U 型模式，这与预测的模式基本相反。观察到的模式通常与基于林分结构发育的机制更为一致。重要的栖息地要素（如粗木质残体）在幼龄林分中通常作为结构遗产而丰富，特别是在火灾和风倒等自然干扰事件之后。粗木质残体在北方生态系统中腐烂缓慢，因此预计这些遗产效应将持续数十年。新粗木质残体的补充，特别是以大型站立死树和大尺寸原木的形式，要求树木完成其生命周期，这可能需要 100 年或更长时间。因此，节肢动物多样性的 U 型模式可被预测为粗木质残体输入和动态的结果。在热带地区，由于高温、持续的高湿度以及白蚁和其他迅速消耗死木的生物的存在，粗木质残体更为短暂。因此，遗产结构在热带地区影响节肢动物演替模式的可能性较小。此外，热带森林可能提供了更多随林分发育而持续增加的结构性栖息地要素，例如与藤本植物和附生植物相关的要素。因此，热带地区节肢动物多样性在演替过程中普遍存在的正向趋势似乎也与林分结构机制一致。

#tab("8.1", [检查森林节肢动物演替模式的研究；所列研究包括在至少跨度15年的3个或更多林分年龄类别中进行的评估，且具有真实的重复（或跨越连续的年龄序列且总样本量至少为12个）。总多度（abund.）和物种丰富度（rich.）演替模式的定性描述如下：“−”和“+”分别表示随林分年龄或演替阶段而下降或增加，“hump”和“U”分别表示在中等年龄/阶段出现最大值或最小值，而“null”表示无明显可检测的响应], [#tbl("8.1")])

大多数关于森林节肢动物演替模式的研究都关注物种丰富度模式和物种组成的变化。大多数研究没有直接报告总体节肢动物丰度的模式；然而，在有报告的研究中，总体节肢动物丰度似乎表现出与物种丰富度相似的模式（表 8.1）。例如，Niemelä et al. (1996) 报告了北方森林中步甲科甲虫、蜘蛛和蚂蚁在演替过程中丰度和物种丰富度均有所下降。丰度模式本身在营养相互作用、养分循环和其他过程方面具有研究价值。在评估物种丰富度时也应考虑丰度模式（Gotelli and Colwell 2001）。最近的大多数研究通过使用稀疏化

#fig("8.3", [在加拿大魁北克省西部采样的黑云杉（_Picea mariana_）天然更新灾后林分中，步甲类估计物种丰富度（基于多度的覆盖度估计器，衍生自物种累积曲线分析：Chao 和 Yang 1993）与林分年龄之间的关系。根据 Paquin（2008）重新绘制], [#figph("8.3")])

曲线和相关统计数据（例如 Paquin 2008）完成了这一点。当然，更广泛的生物多样性可以通过多种指标进行评估，包括对均匀度和丰富度进行加权的常规物种多样性测度（如 Fisher’s alpha、Shannon–Wiener 指数、Simpson 指数等：Magurran 2013）、功能多样性测度（Mouchet et al. 2010）和系统发育多样性测度（Cadotte et al. 2010）。

值得一提的是，针对森林节肢动物演替研究的其他方法学局限性。基本上所有的研究都涉及以空间代替时间的时间序列。时间序列方法的一些偏差和局限性可以通过林分的真正重复来克服；然而，时间序列研究隐含地假设环境条件恒定（Pickett 1988; Johnson and Miyanishi 2008）。鉴于森林演替涉及的时间跨度很长，实际上没有其他选择；然而，未来的研究可以有效地应用新兴方法，将时间序列数据与直接的时间数据相结合（Damgaard 2019）。现有数据也高度偏向于少数分类群。例如，温带和北方系统中的大多数研究都集中在步甲科甲虫或蜘蛛上，这两者都可以使用陷阱法轻松采样。在演替模式方面几乎没有受到关注的主要森林节肢动物类群包括许多非昆虫节肢动物（例如等足类、蜈蚣、马陆、盲蛛——但参见 Schreiner et al. 2012），以及主要的昆虫类群，包括双翅目、半翅目和非蚂蚁类的膜翅目。

#h3([8.3.2 森林节肢动物群落中是否存在两个或多个不同的演替阶段？])

在几乎所有森林节肢动物演替的研究中，在受干扰后的地点和演替后期林分之间都检测到了群落组成的差异（表 8.1）。通常，人们会发现一组与更开阔栖息地相关的物种，一组森林物种，以及这两组物种之间的逐渐过渡。然而，一些研究提供了森林节肢动物存在明显的演替中期群落的证据。Niemalä et al. (1996) 提供了芬兰南部北方森林的证据，表明干扰后立即出现的步甲科和蚂蚁群落比幼龄、郁闭林分中的群落更类似于演替后期的群落。在对西班牙北部欧洲赤松（_Pinus sylvestris_）人工林的一项研究中，Taboada et al. (2008) 发现，最幼龄的林分表现出与周围开阔栖息地相似的步甲科甲虫群落，而在郁闭后（即在林分郁闭阶段：图 8.2），群落组成差异巨大且非常贫乏；老龄林分表现出与该地区天然松林更相似的物种组成。Paquin (2008) 提出的分析为火灾后黑云杉（_Picea mariana_）演替中四个不同的步甲科甲虫演替群落提供了证据：仅在火灾后前 2 年发现的具有 6 种指示物种的“火烧”演替群落，以及分别具有 2–4 种独特特征物种的“更新”、“成熟”和“老龄”群落。“更新”群落对应于步甲科甲虫多样性从第 \~ 3–170 年的逐渐下降（图 8.3）。

表 8.1 中唯一发现驼峰型响应模式的温带或北方研究，即对北阿尔卑斯山松林中直翅目昆虫演替模式的研究，也提供了 3 个不同昆虫群落的证据（Helbing et al. 2014）。在这种情况下，最早的演替阶段有很大比例的裸地，被推断为食物资源贫乏，而第二个演替阶段有一些树木更新，但本质上仍然是开阔的；直到第三个阶段才出现郁闭林分，这对应于物种丰富度的大幅下降。因此，这项研究虽然表面上似乎支持中度干扰假说，但也强烈暗示森林结构的变化是演替模式的主要驱动因素。

总之，深入研究演替过程中节肢动物群落格局的研究（至少在北方森林和温带森林系统中）通常发现了存在明显中间演替阶段的证据。就林分发育而言，这通常对应于林冠郁闭阶段（stem exclusion stage），并且可能包括能够在低光照条件、几乎没有林下植被和少量粗木质残体下生存的物种。

#h3([8.3.3 森林演替过程中节肢动物与植被多样性的关系])

如前所述，节肢动物多样性与植物多样性之间存在普遍关联这一观点已被广泛接受。许多植食性昆虫和种子捕食者具有狭窄的寄主范围；森林昆虫群落中广泛存在的专食性，曾是早期基于寄主树木林冠杀虫雾捕法推算全球昆虫多样性的著名基础（Erwin 1982）。Siemann 等（1998）基于对草本植物群落的大规模实验操控，提出了节肢动物与植被多样性之间存在普遍关系的证据。正如他们所指出的，总体相关性显著，但截距和 R² 值较低（观测到的总物种丰富度为 0.14），且昆虫植食性动物与更高营养级（捕食者和拟寄生物）的物种丰富度之间的关系更强。随后的研究也注意到了类似的格局（例如 Haddad 等 2009），在植物遗传多样性方面也观察到了可歌的相似效应（Johnson 等 2006）。观测研究表明，昆虫多样性与植物多样性之间存在密切联系，特别是在森林生态系统中（Basset 等 2012）以及在异质景观中（Zhang 等 2016）。然而，一项近期操控局地木本植物多样性的实验研究并未发现对昆虫多样性的影响（Yeeles 等 2017）。节肢动物多样性随演替的变化是否遵循植物的格局？表 8.1 中列出的研究很少检查这些关系，然而 Beck 等（2002）在对马来西亚尺蛾的研究中发现植被多样性与昆虫多样性之间存在强相关性，Nöske 等（2008）在厄瓜多尔山地森林中也发现了类似的结果。在更广泛的文献中，一个值得注意的反例是一项研究，该研究报告沿着乞力马扎罗山的演替梯度，尺蛾多样性与植被多样性之间没有显著关系（Axmacher 等 2004）。然而，在这种情况下，最古老的植被类型是单优势种的高海拔森林，其在空间上是隔离的，且海拔高于其他样地。其他显示植被多样性与昆虫多样性在演替过程中具有相对强相关性的热带研究包括：对印度尼西亚苏拉威西岛蝴蝶和粪金龟的研究（Schulze 等 2004），以及对墨西哥热带干林造瘿昆虫的研究（Cuevas-Reyes 等 2004）。关于更广泛格局的荟萃分析表明，通常在昆虫和植物多样性之间观察到正相关（合并相关系数约为 0.45），但这种关系在生境之间更强，且对初级消费者的作用比对次级消费者更强（Castagneyrol and Jactel 2012）。

#h3([8.3.4 哪些昆虫类群依赖于晚期演替森林？])

关于节肢动物类群与开放生境和森林生境总体关联的观察，其历史显然与昆虫学作为一门科学的历史一样悠久：直翅目、半翅目以及大多数蜜蜂和鳞翅目昆虫很可能在开阔区域被发现，而大多数等翅目、蜚蠊目和倍足纲动物则偏爱森林生境。当然，日常观察可能会具有误导性（并且偏向于最显眼的物种）；与晚期演替森林的具体关联通常不太明显，尽管从保护生物学的角度来看至关重要。

表 8.1 中代表的研究可能会提供一些关于格局的指示。最重要的一点是，几乎所有研究都发现类群内部存在多变的格局，其中一些物种与晚期演替林分相关。在广泛的分类群中，

#fig("8.4", [_Rhysodes sulcatus_：受保护关注的木质残体依赖型昆虫的一个实例。这种濒危的腐木甲虫原产于欧亚大陆，目前在其欧洲分布区的大部分地区已灭绝（照片鸣谢：Nikolas_Rahme-Flickr14929651712_09f4855d2b_k）], [#figph("8.4")])

那些似乎最始终如一地表现出与林分年龄呈正相关关系的类群包括大多数鳞翅目和等翅目昆虫，至少在热带地区是如此。对这一问题的思考说明了这些数据的稀疏程度：需要数百项涵盖所有节肢动物类群的类似研究才能进行充分的评估。

在缺乏此类数据的情况下，受威胁和濒危节肢动物物种名录提供了一些有用的信息。迄今为止最全面的评估是在欧盟进行的：在被评估的非水生昆虫类群中，15% 的树栖腐木甲虫被认为受到威胁，相比之下，9% 的蜜蜂和 9% 的蝴蝶受到威胁（Nieto 等 2014）。Eckelt 等（2018）提供了德国 168 种与晚期演替林分密切相关的甲虫名录。需要闭合森林生境中大型粗木质残体的甲虫物种似乎是受系统性威胁最严重的物种之一（图 8.4）。

#h3([8.3.5 与树木年龄和大小相关的昆虫演替])

Lawton（1983）指出，自然历史观察表明特定昆虫与特定年龄的树木相关联，但未能找到有关此现象的任何数据。近期关于树木个体发育过程中树木生理学存在巨大系统性差异的观察，推动了关于树木大小/年龄对与树木密切相关的昆虫群落（特别是植食性昆虫）影响的研究。因此，现在有许多研究允许检验特定昆虫在整个树木个体发育过程中的丰度格局。蚁植物（myrmecophytic trees）的个体发育演替一直是许多研究的主题。由于发育限制和蚂蚁扩散限制，这些树木需要一些时间来吸引蚂蚁（例如 Del Val and Dirzo 2003）；随后的蚁居昆虫对植食性昆虫群落产生强烈影响，并且最初的蚂蚁定居者通常会被其他物种取代（例如 Feldhaar 等 2003；Fonseca and Benson 2003；Dejean 等 2008）。因此，这些研究为追踪树木年龄和个体发育阶段的独特昆虫演替群落提供了清晰的实例。

除了对蚁植物的研究外，对树木个体发育对节肢动物群落影响的评估主要集中在植食性昆虫群落上。LeCorff and Marquis（1999）比较了两种橡树的林下幼树和成熟树上的植食性昆虫群落，发现群落组成存在差异，且林下层的植食性昆虫丰度和多样性更高。其他“幼树对成熟树”的研究得出了不同的结果。Basset（2001）发现新热带先锋树种 _Pourouma bicolor_ 成熟树中的植食性昆虫丰度和多样性增加。Jeffries 等（2006）在广泛的年代序列中对白栎（_Quercus alba_）叶片的植食性昆虫群落进行了采样，发现每单位叶面积的物种数量有所增加（从采样叶片的约 0.8 种/m² 增加到 1.2 种/m²）。Thomas 等（2010）提供了在异龄林中采样的糖槭（_Acer saccharum_）林冠叶片上植食性昆虫危害类型频率的数据，其中大多数危害类型可追溯到一个或两个主要物种。这些数据表明，危害类型的多样性与树木大小和年龄呈正相关（图 8.5）。因此，现有数据（尽管稀疏）表明植食性昆虫群落多样性随树木年龄（与林分年龄不同）增长的总体趋势。

固着生长的节肢动物可能与其寄主具有特别强的个体发育关联。如上所述，盾蚧（scale insect）的丰度通常在中等大小的树木上达到最大值（Wardhaugh 等 2006）。在一个热带干林中，Cuevas-Reyes 等（2004）发现，与成熟树相比，幼树上的造瘿水平（主要由瘿蚊科中蚋引起）普遍有增加的趋势，并推断这可能是由有利于虫瘿发育的未分化分生组织的可利用性更高所引起的。相比之下，枫树纺锤形瘿螨（maple spindle gall mite）的丰度随着树木年龄的增长而显著增加，

#fig("8.5", [糖槭（_Acer saccharum_）林冠叶片上节肢动物取食类型多样性的增加。显示了线性回归线（R = 0.473；P = 0.008）。数据来自 Thomas 等人（2010年）], [#figph("8.5")])

且虫瘿形成与叶片生理性能的大幅下降相关（Patankar 等 2011）；一种入侵并在虫瘿内产卵的捕食性螨虫也遵循这一格局（Patankar 等 2012）。

#h3([8.3.6 粗木质残体和其他离散生境要素上的昆虫演替])

如上所述，早期关于演替作为生态过程的文献主要集中在植物群落上。尽管如此，至少有一项具影响力的早期昆虫学研究，即 Savely（1939）的研究，他描述了美国东南部松树和橡树原木上节肢动物的演替格局。原木在第一年最初被韧皮部取食类群定居，特别是天牛科（Cerambycidae）、吉丁虫科（Buprestidae）和小蠹亚科（Scolytinae）的甲虫。这些物种促进了真菌对木材的分解，真菌进而与随后定居原木的各种食真菌和捕食性物种相联系（Savely 1939）。尽管所描述的格局显然与克莱门茨派演替的主流思想有亲缘关系，但 Savely 试图在物理过程的基础上理解昆虫演替，重点关注原木小气候和化学性质。

近年来，粗木质残体上的昆虫演替格局重新受到研究关注，重点是树栖腐木甲虫。通常，寄主范围狭窄的物种最初定居，而更多的广食性物种则在随后的腐烂等级中被发现（Grove 2002）。在多样性方面发现了不同的格局。Ulyshen and Hanula（2010）发现火炬松（_Pinus taeda_）中甲虫多样性在最早的腐烂等级中最高。相比之下，Hammond 等（2004）发现在杨树原木中甲虫多样性随腐烂过程而增加。Boulanger and Sirois（2014）描述了一个在火灾后定居立木死树的独特甲虫群落，以及另一个在倒伏后定居烧毁树木的群落。Ferro 等（2012）报告称，甲虫多样性在处于中等腐烂等级的原木中达到峰值，在早期、中期和晚期腐烂等级中发现了不同的群落（图 8.6）。

还有各种其他离散的（且通常短暂的）生境要素，类似于粗木质残体，森林节肢动物群落的演替在这些要素上很常见。例如，蚁巢室中的蚂蚁群落（例如 Fonseca and Benson 2003）、与动物尸体分解相关的昆虫（例如 Matuszewski 等 2010）、小型天然暂时性水体（植物储水容器，phytotelmata，如树洞和凤梨科植物形成的水体）（Greeney 2001；Rangel 等 2017）、较大的春季池塘（Bischof 等 2013）和动物践踏泥坑（Vanschoenwinkel 等 2011）。人们可以预期，这些生境中的演替格局会受到当地森林环境的影响，而森林环境本身又深受林分演替状态和结构的影响。这些生境要素内的演替格局也有望促进随林分年龄而变化的总体演替格局。这些相互作用受到的关注很少。

#fig("8.6", [韦恩图，显示按腐烂等级从粗木质残体中采样的栖息于死木的甲虫的物种重叠。圆圈的面积与观察到的物种总数成正比。最大的独特群落出现在中度腐烂的原木上。根据 Ferro 等人（2012年）重新绘制], [#figph("8.6")])

粗木质残体作为生境要素的重要性源于其在较长时间内提供资源并对微环境条件产生影响。另一个开始受到关注的森林干扰遗留物是火灾产生的木炭，它对土壤性质具有显着影响，并且通常强烈刺激树木生长（Wardle 等 1998；Thomas and Gale 2015）。独特的是，木炭在自然环境中寿命异常长，可能持续数千年或数万年，因此预计它将在多次林分更替干扰事件中存留下来。近年来的研究探讨了最近向土壤中添加“生物炭”（即设计用于土壤改良剂的木炭），以及长期存留的天然木炭的影响。尽管关于森林昆虫的数据非常有限，但迄今为止的研究表明，与木炭沉积相关的土壤节肢动物群落有可能发生巨大变化（Domene 2016）。最近的研究还表明，亚马逊“黑土地”（terra preta）土壤具有独特的节肢动物群落，这些土壤是由前美洲印第安人将木炭混入其中而形成的（Demetrio 等 2019）。

#h2([8.4 昆虫对森林演替的影响])

节肢动物对森林演替过程最戏剧化和最明显的影响，来自少数几种昆虫，它们本身可以通过在短时间内杀死大部分林冠树木，直接引发林分更替干扰事件。这些情况主要局限于北方森林和北温带森林，具体包括几种小蠹亚科甲虫——即山松甲虫（_Dendroctonus ponderosae_）、欧洲云杉树皮小蠹（_Ips typographus_）和南方松甲虫（_Dendroctonus frontalis_），以及三种鳞翅目昆虫：舞毒蛾（_Lymantria dispar_）、云杉色卷蛾（_Choristoneura_ spp.）和天幕毛虫（_Malacosoma americanum_）。此外，还有一些入侵物种的案例，它们在其原产地不会引起林分更替干扰，但在其引入地却能引起此类干扰。值得注意的例子包括光肩星天牛（_Anoplophora glabripennis_）和翡翠窄吉丁（_Agrilus planipennis_）。

这些树木寄主植物的寄主范围，至少在其原产地范围内，相对较小。例如，山松甲虫主要侵害 _Pinus contorta_，但在一定程度上也能取食糖松（_P. lambertiana_）、西地松（_P. monticola_）和黄松（_P. ponderosa_），并且最近已在杰克松（_P. banksiana_）上成功繁殖（Cullingham et al. 2011）。该物种之所以能充当更新林分的干扰因子，仅仅是因为 _P. contorta_ 在不列颠哥伦比亚省、艾伯塔省和美国西部的大片区域形成了基本上单一优势的森林。这就引发了一个关于未来森林演替的问题：甲虫致死区域是否会出现物种组成的彻底改变，或者可能进入演替停滞状态并完全失去森林覆盖？鉴于加拿大西部近年来发生的空前的山松甲虫危害，这是一个至关重要的问题。尽管山松甲虫是最极端的例子，但在昆虫作为更新林分干扰因子的几乎所有情况下，都会出现类似的问题。

近期关于由甲虫致死导致黑松林分树木完全死亡后植被响应的研究表明，林下草本植被在生产力和多样性方面均表现出较大的初期正向响应（Pec et al. 2015）。黑松具有宿存球果，并适应在更新林分的火灾后进行恢复。在不列颠哥伦比亚省中部，黑松在甲虫致死后的树木补充中基本上不存在，现有的亚高山冷杉（_Abies lasiocarpa_）幼苗库是树木更新的唯一来源（Astrup et al. 2008）。然而，在美国的部分地区（Collins et al. 2011; Kayes and Tinker 2012）以及山松甲虫构成新型影响的北方森林地区，人们观察到了更高的黑松更新量（Campbell and Antos 2015）。因此，似乎只有在某些地区，在山松甲虫引发的更新林分暴发之后，才会出现物种组成的彻底改变。

鉴于昆虫相对狭窄的寄主范围，昆虫作为真正的更新林分干扰因子基本上局限于北方森林和低多样性温带森林，这并不令人意外。然而，在大尺度昆虫暴发中，尽管可能并非真正的更新林分事件，在热带地区也能发现。安德森（Anderson 1961）在以龙脑香科植物 _Shorea albida_ 占优势的区域观察到了林分水平的落叶现象，这很可能是由某种特定的鳞翅目昆虫引起的。这种树木在婆罗洲的泥炭沼泽区形成了几乎单优的林分。在另一个新热带地区的单优势热带森林中也记录到了类似例子，该森林以 _P. gracilipes_ 为优势种（Nascimento and Proctor 1994）。代尔等人（Dyer et al. 2012）汇编了自然热带森林中的其他已知实例。总体而言，林分水平的落叶事件仅在低多样性热带森林中有报道，特别是单一物种占优势的区域。

除了昆虫引起更新林分干扰事件的极端情况外，昆虫对森林演替过程是否存在更普遍的影响？据推论，昆虫食叶行为可以通过降低植物物种之间的总体生长和竞争来减缓演替（Brown 1985）。或者，植食性昆虫对防御能力较差的早期演替物种产生更大影响，从而可能加速演替（Davidson 1993）。操纵性研究（主要针对易处理的非森林系统）根据系统的不同产生了多变的影响（Brown et al. 1988）。据推论，食籽性或种子捕食对演替过程的影响不同于食叶行为（Davidson 1993）。种子捕食者对大种子晚期演替树木的影响通常比对先锋物种的影响更大，因此预计会偏好后者。重要的昆虫种子捕食者类群包括象甲科、小蠹科和豆象科的甲虫、长蝽科半翅目昆虫、蟋蟀科直翅目昆虫，以及双翅目、膜翅目、鳞翅目和缨翅目成员。我不了解任何关于森林系统中食叶或种子捕食对演替模式影响的正式检验。东南亚龙脑香科植物的集中结实现象暗示了种子捕食对热带森林动态的潜在重要性，这被认为是应对种子捕食压力的进化响应（Janzen 1974; Lyal and Curran 2000）。作为种子捕食者重要类群的演替模式分析也同样缺乏。人们可能会预计这些类群在森林演替过程中多样性会大幅增加，特别是与大种子寄主类群相关的物种数量会增加。

#h2([8.5 结论])

从克莱门茨和格利森的时代到今天，演替一直是一个出了名的争论不休的话题。在阅读关于昆虫与森林演替的实证文献时，很明显，许多昆虫学家刻意回避了更广泛的生态学理论，满足于对特定系统特有的格局进行狭隘的描述。这种狭隘的描述会产生两个问题。首先，科学贡献构成了更广泛推广和检验现有理论的基础，这具有固有重要性。其次，如果理论没有被阐述，它往往仍然以未说明的假设和偏见的形式存在于研究者的脑海中。将老龄林无条件地假设为克莱门茨意义上的顶级群落是一种特别普遍的流行误解，盲目假设较老的森林林分必须具有更高丰富度的偏见也是如此。中度干扰假说是森林昆虫演替研究中最核心的理论基石，但森林昆虫学家应该意识到，对该理论的支持总体上较弱，且该理论本身的基础也是可疑的。演替过程在许多方面几乎可以肯定是系统特异性的和独特的；然而，本综述得出的主要结论是，森林结构发育（以及可能与树木个体发育相关的直接影响）作为理解森林昆虫演替格局的框架，通常比更抽象的理论表述更有用。

致谢 感谢桑迪·史密斯（Sandy Smith）对该主题的讨论，并感谢本卷编辑提出的建设性批评，这些批评有助于提高本文的质量。我向我的学术“谱系”成员（F.A. Bazzaz、L.C. Bliss、W.D. Billings、H.J. Oosting、W.S. Cooper 和 H.C. Cowles）表示感谢，他们的大部分职业生涯都奉献给了植物演替的研究。我也感谢 J. Weiner，我最初跟他一起学习了这里涵盖的大部分基础知识，并感谢 J. Allison 将昆虫学教材中的一章委托给一位执迷不悟的植物学家。

#refs-heading()

#refs-list((
  [Anderson JAR (1961) The destruction of Shorea albida forest by an unidentified insect. Emp For Rev 40:19–29],
  [Anderson J (2018) Egler’s \$10,000 succession challenge. In: Finlayson CM, Everard M, Irvine K, McInnes RJ, Middleton B, Van Dam AA, Davidson NC (eds) The Wetland Book: I: Structure and function, management, and methods. Springer, Netherlands, pp 43–45],
  [Astrup R, Coates KD, Hall E (2008) Recruitment limitation in forests: lessons from an unprecedented mountain pine beetle epidemic. For Ecol Manage 256:1743–1750],
  [Axmacher JC, Tünte H, Schrumpf M, Müller-Hohenstein K, Lyaruu HV, Fiedler K (2004) Diverging diversity patterns of vascular plants and geometrid moths during forest regeneration on Mt Kilimanjaro, Tanzania. J Biogeogr 31:895–904],
  [Barton KE, Koricheva J (2010) The ontogeny of plant defense and herbivory: characterizing general patterns using meta-analysis. Am Nat 175:481–493],
  [Basset Y (2001) Communities of insect herbivores foraging on saplings versus mature trees of Pourouma bicolor (Cecropiaceae) in Panama. Oecologia 129:253–260],
  [Basset Y, Cizek L, Cuénoud P, Didham RK, Guilhaumon F, Missa O et al (2012) Arthropod diversity in a tropical forest. Science 338(6113):1481–1484],
  [Beck J, Schulze CH, Linsenmair KE, Fiedler K (2002) From forest to farmland: diversity of geometrid moths along two habitat gradients on Borneo. J Trop Ecol 17:33–51],
  [Bischof MM, Hanson MA, Fulton MR, Kolka RK, Sebestyen SD, Butler MG (2013) Invertebrate community patterns in seasonal ponds in Minnesota, USA: Response to hydrologic and environmental variability. Wetlands 33:245–256],
  [Boege K, Barton KE, Dirzo R (2011) Influence of tree ontogeny on plant-herbivore interactions. In: Meinzer FC, Lachenbruch B, Dawson TE (eds) Size-and age-related changes in tree structure and function. Springer, Dordrecht, pp 193–214],
  [Bond BJ (2000) Age-related changes in photosynthesis of woody plants. Trends Plant Sci 5:349–353],
  [Bongers F, Poorter L, Hawthorne WD, Sheil D (2009) The intermediate disturbance hypothesis applies to trop. forests, but disturbance contributes little to tree diversity. Ecol Lett 12:798–805],
  [Botkin DB, Janak JF, Wallis JR (1972) Some ecological consequences of a computer model of forest growth. J Ecol 60:849–872],
  [Boulanger Y, Sirois L (2014) Postfire succession of saproxylic arthropods, with emphasis on Coleoptera, in the north boreal forest of Quebec. Environ Entomol 36:128–141],
  [Brown VK (1985) Insect herbivores and plant succession. Oikos 44:17–22],
  [Brown VK, Jepsen M, Gibson CWD (1988) Insect herbivory: effects on early old field succession demonstrated by chemical exclusion methods. Oikos 293–302],
  [Brumwell LJ, Craig KG, Scudder GG (1998) Litter spiders and carabid beetles in a successional Douglas-fir forest in British Columbia. Northwest Sci 72:94–95],
  [Brünig EF (1973) Species richness and stand diversity in relation to site and succession of forests in Sarawak and Brunei (Borneo). Amazoniana: Limnologia et Oecologia Regionalis Systematis Fluminis Amazonas 4:293–320],
  [Buddle CM, Spence JR, Langor DW (2000) Succession of boreal forest spider assemblages following wildfire and harvesting. Ecography 23:424–436],
  [Cadotte MW, Jonathan Davies T, Regetz J, Kembel SW, Cleland E, Oakley TH (2010) Phylogenetic diversity metrics for ecological communities: integrating species richness, abundance and evolutionary history. Ecol Lett 13:96–105],
  [Campbell EM, Antos JA (2015) Advance regeneration and trajectories of stand development following the mountain pine beetle outbreak in boreal forests of British Columbia. Can J for Res 45:1327–1337],
  [Castagneyrol B, Jactel H (2012) Unraveling plant–animal diversity relationships: a meta-regression analysis. Ecology 93:2115–2124],
  [Chao A, Yang MC (1993) Stopping rules and estimation for recapture debugging with unequal failure rates. Biometrika 80:193–201],
  [Clements FE (1916) Plant succession: an analysis of the development of vegetation (No. 242). Carnegie Institution of Washington],
  [Clements FE (1936) Nature and structure of the climax. J Ecol 24:252–284],
  [Collins BJ, Rhoades CC, Hubbard RM, Battaglia MA (2011) Tree regeneration and future stand development after bark beetle infestation and harvesting in Colorado lodgepole pine stands. For Ecol Manage 261:2168–2175],
  [Connell JH (1978) Diversity in tropical rain forests and coral reefs: high diversity of trees and corals is maintained only in a nonequilibrium state. Science 199:1302–1310],
  [Connell JH, Slatyer RO (1977) Mechanisms of succession in natural communities and their role in community stability and organization. Am Nat 111:1119–1144],
  [Cowles HC (1899) The ecological relations of the vegetation on the sand dunes of Lake Michigan. Bot Gaz 27, pp 95–117, 167–202, 281–308, 361–391],
  [Cowles HC (1901) The physiographic ecology of Chicago and vicinity; a study of the origin, development, and classification of plant societies. Bot Gaz 31:145–182],
  [Cuevas-Reyes P, Quesada M, Hanson P, Dirzo R, Oyama K (2004) Diversity of gall-inducing insects in a Mexican tropical dry forest: the importance of plant species richness, life-forms, host plant age and plant density. J Ecol 92:707–716],
  [Cullingham CI, Cooke JE, Dang S, Davis CS, Cooke BJ, Coltman DW (2011) Mountain pine beetle host-range expansion threatens the boreal forest. Mol Ecol 20:2157–2171],
  [Damgaard C (2019) A critique of the space-for-time substitution practice in community ecology. Trends Ecol Evol 34:416–421],
  [Davidson DW (1993) The effects of herbivory and granivory on terrestrial plant succession. Oikos 68:23–35],
  [Dejean A, Djiéto-Lordon C, Céréghino R, Leponce M (2008) Ontogenetic succession and the ant mosaic: an empirical approach using pioneer trees. Basic Appl Ecol 9:316–323],
  [Del Val E, Dirzo R (2003) Does ontogeny cause changes in the defensive strategies of the myrmecophyte Cecropia peltata? Plant Ecol 169:35–41],
  [Demetrio WC, Conrado AC, Acioli A, Ferreira AC, Bartz ML, James SW, et al (2019) A “dirty” footprint: anthropogenic soils promote biodiversity in Amazonian rainforests. bioRxiv, 552364],
  [Denslow JS (1980) Patterns of plant species diversity during succession under different disturbance regimes. Oecologia 46:18–21],
  [Domene X (2016) A critical analysis of meso-and macrofauna effects following biochar supplementation. In: Ralebitso-Senior TK, Orr CH (eds) Biochar application: Essential soil microbial ecology. Elsevier, Amsterdam, pp 268–292],
  [Drury WH, Nisbet IC (1973) Succession. J Arnold Arbor 54:331–368],
  [Dyer LA, Carson WP, Leigh EG (2012) Insect outbreaks in tropical forests: patterns, mechanisms, and consequences. In: Barbosa P, Letourneau DK, Agrawal AA (eds) Insect outbreaks revisited. Blackwell, New York, pp 219–245],
  [Eckelt A, Müller J, Bense J, Brustel H, Bußler H, Chittaro Y, Cizek L, Frei A, Holzer E, Kadej M, Kahlen M, Köhler F, Möller G, Mühle H, Sanchez A, Schaffrath U, Schmidl J, Smolis A, Szallies A, Németh T, Wurst C, Thorn S, Christensen RHB, Siebold S (2018) “Primeval forest relict beetles” of Central Europe: a set of 168 umbrella species for the protection of primeval forest remnants. J Insect Conserv 22:15–28],
  [Eggeling WJ (1947) Observations on the ecology of the Budongo rain forest, Uganda. J Ecol 20–87],
  [Egler FE (1954) Vegetation science concepts I. Initial floristic composition, a factor in old-field vegetation development with 2 figs. Vegetatio 4:412–417],
  [Erwin TL (1982) Tropical forests: their richness in Coleoptera and other arthropod species. Coleopterist’s Bull 36:74–75],
  [Feldhaar H, Fiala B, Maschwitz U (2003) Patterns of the Crematogaster-Macaranga association: the ant partner makes the difference. Insectes Soc 50:9–19],
  [Fernandes GW, Almada ED, Carneiro MAA (2010) Gall-inducing insect species richness as indicators of forest age and health. Environ Entomol 39:1134–1140],
  [Ferro ML, Gimmel ML, Harms KE, Carlton CE (2012) Comparison of coleoptera emergent from various decay classes of downed coarse woody debris in Great Smoky Mountains National Park, USA. Insecta Mundi 2012:1–80],
  [Fiedler K, Schulze CH (2004) Forest modification affects diversity (but not dynamics) of speciose tropical pyraloid moth communities. Biotropica 36:615–627],
  [Fish H, Lieffers VJ, Silins U, Hall RJ (2006) Crown shyness in lodgepole pine stands of varying stand height, density, and site index in the upper foothills of Alberta. Can J for Res 36:2104–2111],
  [Fonseca CR, Benson WW (2003) Ontogenetic succession in Amazonian ant trees. Oikos 102:407–412],
  [Fox JW (2013) The intermediate disturbance hypothesis should be abandoned. Trends Ecol Evol 28:86–92],
  [Franklin JF, Spies TA, Van Pelt R, Carey AB, Thornburgh DA, Berg DR, ... Bible, K (2002) Disturbances and structural development of natural forest ecosystems with silvicultural implications, using Douglas-fir forests as an example. For Ecol Manag 155:399–423],
  [Gibb H, Johansson T, Stenbacka F, Hjältén J (2013) Functional roles affect diversity-succession relationships for boreal beetles. PLoS ONE 8:e72764],
  [Gleason HA (1917) The structure and development of the plant association. Bull Torrey Bot Club 44:463–481],
  [Gleason HA (1926) The individualistic concept of the plant association. Bull Torrey Bot Club 53:7–26],
  [Gotelli NJ, Colwell RK (2001) Quantifying biodiversity: procedures and pitfalls in the measurement and comparison of species richness. Ecol Lett 4:379–391],
  [Greeney HF (2001) The insects of plant-held waters: a review and bibliography. J Trop Ecol 17:241–260],
  [Grime JP (1973) Competitive exclusion in herbaceous vegetation. Nature 242:344–347],
  [Grime JP (1979) Plant strategies and vegetation processes. John Wiley & Sons],
  [Grime JP (2006) Plant strategies, vegetation processes, and ecosystem properties. John Wiley & Sons],
  [Grimm V, Revilla E, Berger U, Jeltsch F, Mooij WM, Railsback SF et al (2005) Pattern-oriented modeling of agent-based complex systems: lessons from ecology. Science 310:987–991],
  [Grove SJ (2002) Saproxylic insect ecology and the sustainable management of forests. Annu Rev Ecol Syst 33:1–23],
  [Habeck JR (1968) Forest succession in the Glacier Park cedar-hemlock forests. Ecology 49:872–880],
  [Haddad NM, Crutsinger GM, Gross K, Haarstad J, Knops JM, Tilman D (2009) Plant species loss decreases arthropod diversity and shifts trophic structure. Ecol Lett 12:1029–1039],
  [Hammond HJ, Langor DW, Spence JR (2004) Saproxylic beetles (Coleoptera) using populus in boreal aspen stands of western Canada: spatiotemporal variation and conservation of assemblages. Can J for Res 34:1–19],
  [Haraguchi TF, Tayasu I (2016) Turnover of species and guilds in shrub spider communities in a 100-year post-logging forest chronosequence. Environ Entomol 45:117–126],
  [Helbing F, Blaeser TP, Löffler F, Fartmann T (2014) Response of Orthoptera communities to succession in alluvial pine woodlands. J Insect Conserv 18:215–224],
  [Heyborne WH, Miller JC, Parsons GL (2003) Ground dwelling beetles and forest vegetation change over a 17-year-period, in western Oregon, USA. For Ecol Manage 179:123–134],
  [Hilt N, Fiedler K (2005) Diversity and composition of Arctiidae moth ensembles along a successional gradient in the Ecuadorian Andes. Divers Distrib 11:387–398],
  [Horn HS (1975) Markovian properties of forest succession. In: Cody ML, Diamond JM (eds) Ecology and evolution of communities. Belknap Press, Cambridge, MA, pp 196–211],
  [Huston M (1979) A general hypothesis of species diversity. Am Nat 113:81–101],
  [Huston MA (2014) Disturbance, productivity, and species diversity: empiricism vs. logic in ecological theory. Ecology 95:2382–2396],
  [Inoue T (2003) Chronosequential change in a butterfly community after clear-cutting of deciduous forests in a cool temperate region of central Japan. Entomol Sci 6:151–163],
  [Janzen DH (1974) Tropical blackwater rivers, animals, and mast fruiting by the Dipterocarpaceae. Biotropica 6:69–103],
  [Jeffries JM, Marquis RJ, Forkner RE (2006) Forest age influences oak insect herbivore community structure, richness, and density. Ecol Appl 16:901–912],
  [Johnson EA, Miyanishi K (2008) Testing the assumptions of chronosequences in succession. Ecol Lett 11:419–431],
  [Johnson MT, Lajeunesse MJ, Agrawal AA (2006) Additive and interactive effects of plant genotypic diversity on arthropod communities and plant fitness. Ecol Lett 9:24–34],
  [Kayes LJ, Tinker DB (2012) Forest structure and regeneration following a mountain pine beetle epidemic in southeastern Wyoming. For Ecol Manage 263:57–66],
  [Klimes P, Idigel C, Rimandai M, Fayle TM, Janda M, Weiblen GD, Novotny V (2012) Why are there more arboreal ant species in primary than in secondary trop. forests? J Anim Ecol 81:1103–1112],
  [Koch GW, Sillett SC, Jennings GM, Davis SD (2004) The limits to tree height. Nature 428:851–854],
  [Koivula M, Kukkonen J, Niemelä J (2002) Boreal carabid-beetle (Coleoptera, Carabidae) assemblages along the clear-cut originated succession gradient. Biodivers Conserv 11:1269–1288],
  [Lawton JH (1983) Plant architecture and the diversity of phytophagous insects. Annu Rev Entomol 28:23–39],
  [Lawton JH, Bignell DE, Bolton B, Bloemers GF, Eggleton P, Hammond PM, Hodda M, Holt RD, Larsen TB, Mawdsley NA, Stork NE, Srivastava DS, Watt AD (1998) Biodiversity inventories, indicator taxa and effects of habitat modification in trop. forest. Nature 391:72–76],
  [LeCorff J, Marquis RJ (1999) Differences between understorey and canopy in herbivore community composition and leaf quality for two oak species in Missouri. Ecol Entomol 24:46–58],
  [Lee SC (1924) Factors controlling forest successions at Lake Itasca, Minnesota. Bot Gaz 78:129–174],
  [Lindo Z, Winchester NN (2006) A comparison of microarthropod assemblages with emphasis on oribatid mites in canopy suspended soils and forest floors associated with ancient western redcedar trees. Pedobiologia 50:31–41],
  [Liow LH, Sodhi NS, Elmqvist T (2001) Bee diversity along a disturbance gradient in tropical lowland forests of Southeast Asia. J Appl Ecol 38:180–192],
  [Liu J, Ashton PS (1995) Individual-based simulation models for forest succession and management. For Ecol Manage 73:157–175],
  [Lyal CHC, Curran LM (2000) Seed-feeding beetles of the weevil tribe Mecysolobini (Insecta: Coleoptera: Curculionidae) developing in seeds of trees in the Dipterocarpaceae. J Nat Hist 34:1743–1847],
  [Ma L, Hurtt G, Ott L, Sahajpal R, Fisk J, Lamb R, Tang H, Flanagan S, Chini L, Chattergee A, Sullivan J (2022) Global evaluation of the ecosystem demography model (ED v3. 0). Geosci Model Dev 15:1971–1994],
  [MacArthur RH, Wilson EO (1967) The theory of island biogeography. Princeton University Press, Princeton, NJ, USA],
  [Mackey RL, Currie DJ (2001) The diversity-disturbance relationship: is it generally strong and peaked? Ecology 82:3479–3492],
  [Magurran AE (2013) Measuring biological diversity. John Wiley & Sons],
  [Margalef R (1968) Perspectives in ecological theory. Univ. of Chicago Press, Chicago],
  [Matuszewski S, Bajerlein D, Konwerski S, Szpila K (2010) Insect succession and carrion decom+ition in selected forests of Central Europe. Part 2: composition and residency patterns of carrion fauna. Forensic Sci Int 195:42–51],
  [Mason CM, McGaughey SE, Donovan LA (2013) Ontogeny strongly and differentially alters leaf economic and other key traits in three diverse Helianthus species. J Exp Bot 64:4089–4099],
  [Mason CM, Donovan LA (2015) Does investment in leaf defenses drive changes in leaf economic strategy? A focus on whole-plant ontogeny. Oecologia 177:1053–1066],
  [McElhinny C, Gibbons P, Brack C, Bauhus J (2005) Forest and woodland stand structural complexity: its definition and measurement. For Ecol Manage 218:1–24],
  [McIver JD, Parsons GL, Moldenke AR (1992) Litter spider succession after clear-cutting in a western coniferous forest. Can J for Res 22:984–992],
  [Mégnin JP (1894) La faune des cadavres: application de l’entomologie à la médecine légale. Encyclopédie Scientifique des Aide-Mémoire. Gauthier-Villars, Paris, France],
  [Meinzer FC, Lachenbruch B, Dawson TE (eds) (2011) Size-and age-related changes in tree structure and function (Vol. 4). Springer Science & Business Media],
  [Michaud JP, Schoenly KG, Moreau G (2015) Rewriting ecological succession history: did carrion ecologists get there first? Q R Biol 90:45–66],
  [Motter MG (1898) A contribution to the study of the fauna of the grave. A study of one hundred and fifty disinterments, with some additional experimental observations. J N Y Entomol Soc 6:201–231],
  [Mouchet MA, Villéger S, Mason NW, Mouillot D (2010) Functional diversity measures: an overview of their redundancy and their ability to discriminate community assembly rules. Funct Ecol 24:867–876],
  [Müller J, Bußler H, Bense U, Brustel H, Flechtner G (2005) Urwald relict species—Saproxylic beetles indicating structural qualities and habitat tradition. Waldökologie Online 2:106–113],
  [Nascimento MT, Proctor J (1994) Insect defoliation of a monodominant Amazonian rainforest. J Trop Ecol 10:633–636],
  [Niemelä J, Haila Y, Punttila P (1996) The importance of small-scale heterogeneity in boreal forests: variation in diversity in forest-floor invertebrates across the succession gradient. Ecography 19:352–368],
  [Nieto A, Roberts SPM, Kemp J, Rasmont P, Kuhlmann M, García Criado M, Biesmeijer JC, Bogusch P, Dathe HH, De la Rúa P, De Meulemeester T, Dehon M, Dewulf A, Ortiz-Sánchez FJ, Lhomme P, Pauly A, Potts SG, Praz C, Quaranta M, Radchenko VG, Scheuchl E, Smit J, Straka J, Terzo M, Tomozii B, Window J, Michez D (2014) European red list of bees. Publication Office of the European Union, Luxembourg],
  [Niwa CG, Peck RW (2002) Influence of prescribed fire on carabid beetle (Carabidae) and spider (Araneae) assemblages in forest litter in southwestern Oregon. Environ Entomol 31:785–796],
  [Nock CA, Caspersen JP, Thomas SC (2008) Large ontogenetic declines in intra-crown leaf area index in two temperate deciduous tree species. Ecology 89:744–753],
  [Nöske NM, Hilt N, Werner FA, Brehm G, Fiedler K, Sipman HJ, Gradstein SR (2008) Disturbance effects on diversity of epiphytes and moths in a montane forest in Ecuador. Basic Appl Ecol 9:4–12],
  [Odum EP (1969) The strategy of ecosystem development. Science 164:262–270],
  [Oliver CD (1980) Forest development in North America following major disturbances. For Ecol Manage 3:153–168],
  [Oliver CD, Larson BC (1996) Forest stand dynamics: updated edition. John Wiley and sons],
  [Pacala SW, Canham CD, Silander JA Jr (1993) Forest models defined by field measurements: I. The design of a northeastern forest simulator. Can J for Res 23:1980–1988],
  [Paquin P (2008) Carabid beetle (Coleoptera: Carabidae) diversity in the black spruce succession of eastern Canada. Biol Cons 141:261–275],
  [Patankar R, Smith SM, Thomas SC (2011) A gall-inducing arthropod drives declines in canopy tree photosynthesis. Oecologia 167:701–709],
  [Patankar R, Beaulieu F, Smith SM, Thomas SC (2012) The life history of a gall-inducing mite: summer phenology, predation and influence of gall morphology in a sugar maple canopy. Agric for Entomol 14:251–259],
  [Pawson SM, Brockerhoff EG, Didham RK (2009) Native forest generalists dominate carabid assemblages along a stand age chronosequence in an exotic Pinus radiata plantation. For Ecol Manage 258:S108–S116],
  [Pec GJ, Karst J, Sywenky AN, Cigan PW, Erbilgin N, Simard SW, Cahill JF Jr (2015) Rapid increases in forest understory diversity and productivity following a mountain pine beetle (Dendroctonus ponderosae) outbreak in pine forests. PLoS One 10:e0124691],
  [Peet RK (1978) Forest vegetation of the Colorado Front Range: patterns of species diversity. Vegetatio 37:65–78],
  [Pickett STA (1988) Space-for-time substitution as an alternative to long term studies. In: Likens GE (ed) Long-term Studies in Ecology. Springer, New York, NY, pp 110–135],
  [Pickett STA, Collins SL, Armesto JJ (1987) Models, mechanisms and pathways of succession. Bot Rev 53:335–371],
  [Pickett STA, Kolasa J, Armesto JJ, Collins SL (1989) The ecological concept of disturbance and its expression at various hierarchical levels. Oikos 129–136],
  [Pickett ST, McDonnell MJ (1989) Changing perspectives in community dynamics: a theory of successional forces. Trends Ecol Evol 4:241–245],
  [Pulsford SA, Lindenmayer DB, Driscoll DA (2016) A succession of theories: purging redundancy from disturbance theory. Biol Rev 91:148–167],
  [Purdie RW, Slatyer RO (1976) Vegetation succession after fire in sclerophyll woodland communities in south-eastern Australia. Aust J Ecol 1:223–236],
  [Quinn EM, Thomas SC (2015) Age-related crown thinning in tropical forest trees. Biotropica 47:320–329],
  [Rangel JV, Araújo RE, Casotti CG, Costa LC, Kiffer WP Jr, Moretti MS (2017) Assessing the role of canopy cover on the colonization of phytotelmata by aquatic invertebrates: an experiment with the tank-bromeliad Aechmea lingulata. J Limnol 76:230–239],
  [Sánchez-Reyes UJ, Niño-Maldonado S, Clark SM, Barrientos-Lozano L, Almaguer-Sierra P (2019) Successional and seasonal changes of leaf beetles and their indicator value in a fragmented low thorn forest of northeastern Mexico (Coleoptera, Chrysomelidae). ZooKeys 2019:71–103],
  [Savely HE (1939) Ecological relations of certain animals in dead pine and oak logs. Ecol Monogr 9:321–385],
  [Schoonmaker P, McKee A (1988) Species composition and diversity during secondary succession of coniferous forests in the western Cascade Mountains of Oregon. For Sci 34:960–979],
  [Schreiner A, Decker P, Hannig K, Schwerk A (2012) Millipede and centipede (Myriapoda: Diplopoda, Chilopoda) assemblages in secondary succession: variance and abundance in Western German beech and coniferous forests as compared to fallow ground. Web Ecol 12:9–17],
  [Schulze CH, Waltert M, Kessler PJA, Pitopang R, Shahabuddin VD, Muhlenberg M, Gradstein SR, Leuschner C, Steffan-Dewenter I, Tscharntke T (2004) Biodiversity indicator groups of tropical land-use systems: Comparing plants, birds, and insects. Ecol Appl 14:1321–1333],
  [Shea K, Roxburgh SH, Rauschert ES (2004) Moving from pattern to process: coexistence mechanisms under intermediate disturbance regimes. Ecol Lett 7:491–508],
  [Sheil D (2001) Long-term observations of rain forest succession, tree diversity and responses to disturbance. Plant Ecol 155:183–199],
  [Shugart HH (1984) A theory of forest dynamics: the ecological implications of forest succession models. Springer, New York],
  [Siemann E, Tilman D, Haarstad J, Ritchie M (1998) Experimental tests of the dependence of arthropod diversity on plant diversity. Am Nat 152:738–750],
  [Spies TA (1998) Forest structure: a key to the ecosystem. Northwest Sci 72:34–36],
  [Taboada A, Kotze DJ, Tárrega R, Salgado JM (2008) Carabids of differently aged reforested pinewoods and a natural pine forest in a historically modified landscape. Basic Appl Ecol 9:161–171],
  [Taylor AR, Chen HY, VanDamme L (2009) A review of forest succession models and their suitability for forest management planning. For Sci 55:23–36],
  [Thomas SC (2010) Photosynthetic capacity peaks at intermediate size in temperate deciduous trees. Tree Physiol 30:555–573],
  [Thomas SC (2011) Age-related changes in tree growth and functional biology: the role of reproduction. In: Meinzer FC, Lachenbruch B, Dawson TE (eds) Size-and age-related changes in tree structure and function. Springer, Dordrecht, pp 33–64],
  [Thomas SC, Gale N (2015) Biochar and forest restoration: a review and meta-analysis of tree growth responses. New For 46:931–946],
  [Thomas SC, Sztaba A, Smith SM (2010) Herbivory patterns in mature sugar maple: variation with vertical canopy strata and tree ontogeny. Ecol Entomol 35:1–8],
  [Thomas SC, Winner WE (2002) Photosynthetic differences between saplings and adult trees: an integration of field results by meta-analysis. Tree Physiol 22:117–127],
  [Tilman D (1982) Resource competition and community structure. Princeton University Press, Princeton, NJ, USA],
  [Tilman D (1985) The resource-ratio hypothesis of plant succession. Am Nat 125:827–852],
  [Toumey JW, Korstian CF (1937) Foundations of silviculture upon an ecological basis. Wiley, New York],
  [Uhlig P, Harris A, Craig G, Bowling C, Chambers B, Naylor B, Beemer G (2001).Old growth forest definitions for Ontario. Ont Min Nat Res, Queen’s Printer for Ontario, Toronto, ON. 53 p],
  [Ulyshen MD, Hanula JL (2010) Patterns of saproxylic beetle succession in loblolly pine. Agric for Entomol 12:187–194],
  [Vanschoenwinkel B, Waterkeyn A, Nhiwatiwa T, Pinceel TOM, Spooren E, Geerts A et al (2011) Passive external transport of freshwater invertebrates by elephant and other mud-wallowing mammals in an African savannah habitat. Freshw Biol 56:1606–1619],
  [Veddeler D, Schulze CH, Steffan-Dewenter I, Buchori D, Tscharntke T (2005) The contribution of tropical secondary forest fragments to the conservation of fruit-feeding butterflies: effects of isolation and age. Biodivers Conserv 14:3577–3592],
  [Vellend M (2016) The theory of ecological communities (MPB-57) (Vol. 75). Princeton University Press, Princeton, NJ, USA],
  [Wardhaugh CW, Blakely TJ, Greig H, Morris PD, Barnden A, Rickard S et al (2006) Vertical stratification in the spatial distribution of the beech scale insect (Ultracoelostoma assimile) in Nothofagus tree canopies in New Zealand. Ecol Entomol 31:185–195],
  [Wardle DA, Hörnberg G, Zackrisson O, Kalela-Brundin M, Coomes DA (2003) Long-term effects of wildfire on ecosystem properties across an island area gradient. Science 300:972–975],
  [Wardle DA, Walker LR, Bardgett RD (2004) Ecosystem properties and forest decline in contrasting long-term chronosequences. Science 305:509–513],
  [Wardle DA, Zackrisson O, Nilsson MC (1998) The charcoal effect in Boreal forests: mechanisms and ecological consequences. Oecologia 115:419–426],
  [Watt AS (1947) Pattern and process in the plant community. J Ecol 35:1–22],
  [Wilkinson DM (1999) The disturbing history of intermediate disturbance. Oikos 84:145–147],
  [Wirth C, Messier C, Bergeron Y, Frank D, Fankhänel A (2009) Old-growth forest definitions: a pragmatic view. In: Wirth C et al (eds) Old-Growth Forests. Springer, Berlin, pp 11–33],
  [Yeboah D, Chen HY (2016) Diversity–disturbance relationship in forest landscapes. Landscape Ecol 31:981–987],
  [Yeeles P, Lach L, Hobbs RJ, Wees M, Didham RK (2017) Woody plant richness does not influence invertebrate community reassembly trajectories in a tree diversity experiment. Ecology 98:500–511],
  [Zhang K, Lin S, Ji Y, Yang C, Wang X, Yang C et al (2016) Plant diversity accurately predicts insect diversity in two tropical landscapes. Mol Ecol 25:4407–4419],
))

#oa-box()
