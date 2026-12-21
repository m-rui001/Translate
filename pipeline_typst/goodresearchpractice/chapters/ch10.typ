#import "../template.typ": *
#import "../figures.typ": *

#chap(10, [将稳健性融入转化研究])

#byline([Betül R. Erdogan and Martin C. Michel])

#affil-note(([B. R. Erdogan], [Department of Pharmacology, School of Pharmacy, Ankara University, Ankara, Turkey], [M. C. Michel (\*)], [Department of Pharmacology, Johannes Gutenberg University, Mainz, Germany], [e-mail: marmiche\@uni-mainz.de],))

#chap-outline((([1], [引言]), ([2], [同质模型与异质模型]), ([2.1], [动物种属与品系]), ([2.2], [动物性别]), ([2.3], [年龄]), ([2.4], [合并症]), ([3], [转化偏倚]), ([3.1], [单一与多种病理生理机制]), ([3.2], [干预时机]), ([3.3], [药代动力学与剂量选择]), ([4], [结论]),))

非临床研究是决定是否将候选治疗药物推进至临床的基础。

出于伦理和经济两方面的原因，这些研究需要具备转化稳健性。

在多个物种中得到证实的关键发现，在人类中同样出现的可能性更大。

鉴于患者群体的异质性，临床前研究或至少包含多项研究的项目需要反映这种异质性，

患者人群、临床前研究或至少包含多项……的项目

例如，在研究品系、性别、年龄等方面，研究需要反映这种异质性，并且

然而，引入这种异质性

需要更大规模的研究/项目，以便在变异性增大的情况下维持统计功效。

除了经典的偏倚来源（例如与缺乏随机化和

分配隐藏相关）之外，转化研究还面临一些特殊的潜在偏倚来源，例如由某种模型引入的偏倚，该模型可能无法反映患者潜在病理生理学的全貌；

由治疗时机所界定的偏倚；或者

在给药决策中隐含的偏倚，以及药代动力学特征方面的种间差异所导致的偏倚。

对于每一项研究，都需要仔细权衡所有这些因素。

谱。对每一种情况，都需要仔细权衡所有这些因素之间的平衡

研究与项目。

#kw-line[年龄 · 合并症 · 异质性 · 稳健性 · 性别 · 转化研究]

#sec("1", [引言])

在人体（尤其是患者）中测试新药，出于伦理与经济两方面的原因，都需要有充分而稳健的非临床证据体系 (Wieschowski et al. 2018)。从伦理角度看，人体参与临床研究的前提是新药可能为某种疾病提供更有效和/或更安全的治疗。从经济角度看，将一个候选药物推进到临床概念验证评估需要约 2000 万欧元的投资，对于首创药物（first-in-class）尤其如此。支持伦理与经济主张的证据通常来自动物研究。如果人体材料难以获得 (Alini et al. 2008)，或者待治疗的病症过于复杂或认识过于有限、无法仅从体外研究外推 (Michel and Korstanje 2016)，动物模型就可能变得尤为重要。虽然现有治疗表明这可以成功实现，但仍有大量实例显示，实验性治疗在动物模型中看似有前景，却因缺乏疗效而在临床研究中失败。失败临床项目的突出例子包括肌萎缩侧索硬化 (Perrin 2014)、肿瘤学中的抗血管生成治疗 (Martić-Kehl et al. 2015)、若干心血管疾病 (Vatner 2016)、脓毒症 (Shukla et al. 2014) 以及卒中相关神经保护 (Davis 2006)。因此，提高非临床研究稳健性的理念并不新颖，已被倡导了 20 多年 (Hsu 1993; Stroke Therapy Academic Industry Roundtable (STAIR) 1999)。尽管如此，技术质量差和报告问题仍然大量存在 (Chang et al. 2015; Kilkenny et al. 2009)，并且尽管动物研究结果有前景，临床开发项目仍不断因缺乏疗效而失败。

可推广性体现的是来自某一模型的结果对其他模型有多大适用性。在转化研究的背景下，这转化为一个问题：实验模型中的发现是否也可能在患者中出现。临床前动物研究的可推广性是可能的，但前提是这些研究具有可重复性、可重复验证性和稳健性。本章讨论导致转化研究缺乏稳健性的原因，以及解决这些问题的成本/收益。在此背景下，我们将稳健性定义为：即使对实验方法进行某些修改（例如更换品系或物种），原则上仍可确认的结果。只有非临床模型中稳健的发现，才可能预测临床概念验证研究中的结果。出于显而易见的原因，转化研究只有在具有可重复性的情况下才可能

是稳健的，即如果另一位研究者完全按照原始研究者的做法去做，将获得可比的结果。提高可重复性的一般因素，如随机化、盲法、选择适当的样本量和分析技术，以及避免因选择性报告结果而产生的偏倚 (Lapchak et al. 2013; Snyder et al. 2016)，此处不予讨论，因为本书其他章节已对此进行了深入探讨。然而应当指出，在大多数旨在具有转化价值的研究中，公认的提高可重复性的措施并未得到遵守 (Kilkenny et al. 2009)，报告标准也往往较差 (Chang et al. 2015)。

在此背景下，关注各种疾病的学术团体已针对本领域动物研究的设计、实施、分析和报告制定了专门建议，例如阿尔茨海默病（Snyder et al. 2016）、动脉粥样硬化（Daugherty et al. 2017）、肺纤维化（Jenkins et al. 2017）、多发性硬化（Amor and Baker 2012; Baker and Amor 2012）、风湿病学（Christensen et al. 2013）、卒中（Lapchak et al. 2013; Stroke Therapy Academic Industry Roundtable (STAIR) 1999）或 1 型糖尿病（Atkinson 2011; Graham and Schuurman 2015）；此外，人们还提出了跨越多种疾病、具有更高转化价值的动物研究指南（Anders and Vielhauer 2007）。我们也将讨论这些跨疾病的方法。

#sec("2", [同质模型与异质模型])

同质模型，例如近交系或单一性别的实验动物，本身具有较小的变异性，因此在给定动物数量（样本量）下具有更高的统计功效来发现差异。相比之下，接受治疗的人群往往更具异质性，例如在性别、种族、年龄、合并症和合并用药方面。虽然由于严格的纳入和排除标准，III 期临床研究中的异质性通常仍然有限，但已上市药物所使用的人群则更具异质性。这给转化研究带来了根本性挑战。同质性更高的模型往往需要更少的动物即可获得统计功效，但反映药物预期适用的广泛患者群体的机会可能较小。相比之下，异质性更高的转化研究项目可能成本更高，但如果能一致地显示疗效，则应更有可能预测患者中的疗效。下文讨论了异质性的一些常见来源。不过，这些仅是示例，建议研究者系统考虑模型和实验条件选择所隐含的成本与机遇（图 1）。

#subsec("2.1", [动物种属与品系])

尽管哺乳动物共享许多调控系统，但各物种在某一通路的功能作用方面可能存在差异。例如，β3-肾上腺素能受体是啮齿动物中脂肪分解的主要调节因子，尤其是在棕色脂肪组织中；这一

#figcetz("10.1", [异质性的程度影响项目/研究成本与转化稳健性：均一性与异质性之间需要权衡。], cetz-figs.e1, width: 84%)

是 β3 肾上腺素受体激动剂用于治疗肥胖和 2 型糖尿病的临床开发的基础。然而，多家制药公司的代谢性 β3 肾上腺素受体激动剂项目在 II 期试验中失败（Michel and Korstanje 2016），因为成人体内的棕色脂肪组织很少，且人类白色脂肪组织中的脂解主要由 β1 肾上腺素受体驱动（Barbe et al. 1996）。类似地，α1 肾上腺素受体是大鼠心脏心肌收缩力的主要调节因素，但在人心脏中的作用有限，甚至可能没有作用（Brodde and Michel 1999）。因此，所靶向的机制应当在用作临床前模型的动物种属以及人体内均发挥作用。当缺乏相应的人体数据时，应比较在系统发育上足够不同的多个动物品系和种属，即大鼠研究的确证不应在小鼠中进行，而或许应在犬或非人灵长类中进行。这种做法长期以来一直是毒理学中的标准实践，监管机构要求至少提供两个种属的数据，其中一种必须是非啮齿类。

这一主题的一种变体是同一物种内不同品系之间的差异。例如，大鼠品系在实验性自身免疫性脑脊髓炎诱导后的胸腺萎缩程度上可能存在差异（Nacka-Aleksić et al. 2018），或在

链脲佐菌素诱导的 1 型糖尿病中膀胱肥大的程度上存在差异（Arioglu Inan et al. 2018）。类似地，近交品系可能比远交品系产生更均一的反应，因而可能需要更小的样本量；然而，近交品系中所选定的性状可能提供的信息较少。例如，近交 Wistar-Kyoto 大鼠常被用作自发性高血压大鼠研究中的正常血压对照。然而，Wistar-Kyoto 大鼠可能与自发性高血压大鼠共有某些表型，例如排尿频率增加和膀胱逼尿肌活动幅度增大，而其他正常血压品系中并未观察到这些现象（Jin et al. 2010）。

#subsec("2.2", [动物性别])

除了少数性别特异性疾病，如子宫内膜异位症或良性前列腺增生外，疾病通常同时影响男性和女性——尽管患病率往往不同。因此，大多数药物必须对两性均有效。许多药物类别在两性中的疗效相似，例如毒蕈碱拮抗剂治疗膀胱过度活动症（Witte et al. 2009），而直接比较两性的临床前数据也曾预测到这一点（Kories et al. 2003）。另一方面，男性和女性对某一给定药物的反应可能存在差异，至少是在定量层面上；例如，血管加压素受体激动剂去氨加压素对女性夜尿的减轻程度大于男性（Weiss et al. 2012）。此类发现可能导致在混合性别人群中开展的研究失败。因此，稳健的临床前数据应证明药物对两性均有效。然而，大多数临床前研究未将性别作为一个变量加以考虑，且在很大程度上仅限于雄性动物（Tierney et al. 2017；Pitkänen et al. 2014）。例如，在 1 型糖尿病链脲佐菌素模型中，71 组膀胱肥大的组间比较仅有 12 组报告了雌性大鼠的数据（Arioglu Inan et al. 2018）。作为回应，NIH 已发布了关于将性别视为生物学变量的指导意见（National Institutes of Health 2015）。该指南要求在基金申请中同时使用两性，除非目标疾病主要影响某一种性别。关于性别差异作用的更详细讨论，参见 Rizzo 等人的第 9 章。

一般来说，在两种性别中都开展临床前研究会付出一定代价。一项旨在考察药物与溶媒在雄性及雌性大鼠中的效应并比较两性间效应的研究，不仅需要两倍的组数，而且在校正多重比较时还需要每组更多的动物以维持统计功效。这使特定研究的成本更高 (Tannenbaum and Day 2017)，而经费不足被视为不在研究设计中纳入两种性别的主要原因 (McCarthy 2015)。另一种替代方案是开展一项基于混合性别的单一研究。这对于检测出有效治疗可能更为稳健，但如果药物在其中一种性别中的疗效明显较低，则也可能产生更多的假阴性。鉴于针对某一疾病状态研究多种动物模型可能是有益的（见下文），第三种选择可以是在一种模型中使用雄性、在另一种模型中使用雌性，以在整个项目范围内实现两性的均衡代表性。

如果两项研究得出相似的结果，这种做法效果很好。然而，如果它们显示出不同的结果，人们就无从知道这种差异是源于实验动物的性别还是源于模型，从而需要开展更多的研究。

#subsec("2.3", [年龄])

在多个器官系统和病理状况中开展的研究表明，老龄动物的反应与青少年动物不同，例如在大脑 (Scerri et al. 2012)、血管 (Mukai et al. 2002) 或膀胱 (Frazier et al. 2006) 中。尽管如此，大鼠实验中最常用的年龄组在实验开始时约为 12 周龄，即青少年期，而大多数疾病主要影响年龄大得多的患者。此外，老年人可能对副作用更为敏感，例如，因为他们表现出通透性更高的血脑屏障 (Farrall and Wardlaw 2009) 或更易发生直立性低血压 (Mets 1995)，从而以不利的方式改变疗效/耐受性的平衡。老年人的肾功能减退同样如此，这会影响研究药物的药代动力学，且其方式无法从青少年动物的研究中预测。虽然老龄动物的实验比青少年动物的实验更昂贵（一只 2 岁龄大鼠的价格可能是一只 12 周龄动物的十倍），但不能想当然地认为年轻动物对主要影响老年人的疾病状态具有很高的预测性。在需要获得与目标人群年龄组相当的临床前数据与老龄动物成本显著更高之间的矛盾，可以通过至少开展一项针对老龄动物的关键临床前研究来解决。

#subsec("2.4", [合并症])

一种新药所针对的疾病常常与其他疾病相关联。这可以反映出，在某一年龄组中患病率较高的两种疾病常常因偶然因素而同时发生，例如，因为两者的患病率都随年龄增长而升高。然而，这也可能是由两种疾病具有共同的根源所致。前者的一个例子是，有报道称因膀胱过度活动综合征就诊的患者同时患有动脉高血压（37.8%）、糖尿病（15.4%）、良性前列腺增生（男性患者中占 37.3%），以及抑郁症和充血性心力衰竭（各占 6.5%）（Schneider et al. 2014），而这些都是与年龄相关的疾病。后者的一个例子是以动脉粥样硬化为共同危险因素的疾病，包括高血压、心力衰竭和卒中。无论两种疾病状态之间存在关联的原因是什么，合并症都可能影响药物对目标疾病的作用。因此，实验性卒中治疗的研究大多是在其他方面健康的动物中进行的（Sena et al. 2007）。一种据称具有抗卒中作用的药物——自由基清除剂 NXY-059——凸显了这可能会产生误导性数据。尽管该药已在九项临床前研究中接受测试，但在一项临床概念验证研究中失败了；然而，

其临床前研究资料包中仅有一项研究涉及具有相关合并症的动物，而该研究显示的疗效明显小于其他研究（MacLeod et al. 2008）。更多地依赖具有相关合并症的动物模型，或许能够阻止该候选药物进入临床研究，从而使研究受试者免受无效治疗，并为申办公司节省大量资源。同样地，提高稳健性与增加成本之间的平衡，可以通过在一些具有相关合并症的动物模型和另一些不具有相关合并症的动物模型中都开展研究来实现。

更一般地说，跨物种、性别、年龄组或合并症缺乏一致性不仅是一个障碍，而且也可能提供有价值的信息，因为某一群体中的不同发现（如果在该群体内部是一致的）可能指向重要的新研究途径（Bespalov et al. 2016a）。

#sec("3", [转化偏倚])

导致可重复性差的偏倚可能出现在多个层面，包括模型和样本的选择、研究的实施、结果的检测、各实验组之间不均衡的脱落以及报告（Green 2015; Hooijmans et al. 2014）。其中大多数属于可重复性差的普遍性问题，本书其他章节已有论述。我们将重点关注与转化研究特别相关的方面。

#subsec("3.1", [单一与多种病理生理机制])

如果主要缺陷已知且能在动物中重现（例如特定基因的突变），那么动物模型的选择会更容易。然而，即便如此，也并非完全清楚动物与人类对突变的生理反应是否相同。许多综合征可能是多种潜在病理生理机制的结果。例如，动脉高血压可能由嗜铬细胞瘤中的儿茶酚胺释放过多所致，可能由库欣病中的糖皮质激素水平升高所致，可能由肾脏疾病患者等情况下肾素-血管紧张素系统活性增强所致，也可能由康恩综合征患者等情况下盐皮质激素水平升高所致。因此，血管紧张素受体拮抗剂在大多数动物模型中能有效降低血压，但在血压正常的动物、因高盐摄入而患高血压的动物或糖尿病 Goto-Kakizaki 大鼠中几乎没有作用（Michel et al. 2016）。作为一个反例，β-肾上腺素受体拮抗剂能降低许多高血压患者的血压，但在嗜铬细胞瘤中可能使其升高。因此，如果依赖有限的动物模型组合，而这些模型仅反映与待治疗患者群体中一小部分人相关的病理生理机制，就可能得出误导性的结果。尽管不相关的模型常常产生阳性结果（MacLeod et al. 2008），但它们并不能推动那些有可能成为获批疗法的候选药物向前发展。选择相关的动物模型时，应当仔细考虑待治疗人类疾病背后的病理生理机制（Green 2002）。

然而，这可能说起来容易做起来难，尤其是在多因素疾病和/或对其潜在病理生理机制了解有限的疾病中。

#subsec("3.2", [干预时机])

激活或抑制某一机制，在疾病的预防与治疗中，或在疾病的早期与晚期阶段，其效果未必相同（Green 2002）。脓毒症就是一个例子。脓毒症的一个常用模型是给予脂多糖。许多在该模型中作为预处理或与致病因子共同给药时发现有活性的药物，在患者中却未能带来获益，推测至少部分原因是脂多糖所引发的早期病理生理级联反应不同于脓毒症后期的机制。患者通常需要在脓毒症症状充分显现时接受治疗；因此，在脓毒症症状出现数小时后才开始治疗的研究有望具有更高的转化价值（Wang et al. 2015）。同样，许多疾病在患者中被诊断时往往已处于晚期，此时可能已经发生了部分不可逆的过程。组织纤维化就是一例，它比预防更难消退（Michel et al. 2016）。另一个例子是肿瘤学，其中原发肿瘤的生长可能涉及与转移不同的机制（Heger et al. 2014）。此外，结局的评估必须与具有临床意义的时间点相匹配（Lapchak et al. 2013）；例如，β-肾上腺素受体激动剂可急性改善心力衰竭患者的心功能，但长期使用反而增加了死亡率（The German Austrian Xamoterol-Study Group 1988）。因此，只有当动物模型能够反映治疗所针对的临床情境时，才能期望其具有预测性。

#subsec("3.3", [药代动力学与剂量选择])

大多数药物对其分子靶点的选择性有限。如果药物剂量相对于作用于该靶点所需剂量不足，则可能出现假阴性效应（Green 2002），从而可能导致一个有前景的候选药物被错误地放弃。更常见的情况是，给予实验动物的治疗剂量高于所需剂量，这可能导致脱靶效应，从而产生假阳性数据。测试多个剂量，最好同时测定每个剂量的药代动力学，可能有助于避免分别因剂量不足和剂量过高而导致的假阴性和假阳性结论。此外，过高的剂量可能导致不良反应，使疗效/耐受性比值向不利方向偏移，从而可能导致项目被不合理地终止。仔细比较药代动力学与药效学效应可以改善对来自异质性模型数据的解读（Snyder et al. 2016），这在 QTc 间期延长中已得到证实（Gotta et al. 2015）。QTc 间期延长可作为离子通道功能改变的结果而发生，

这可能损害心脏的心室复极，并可能易导致多形性室性心动过速（尖端扭转型室性心动过速），进而可能引起晕厥和猝死。生物标志物，尤其是靶点结合标志物的使用，可能对此进一步有所助益（Bespalov et al. 2016b）。通常建议在最终确定研究设计之前，检索特定物种的药代动力学数据信息，以确定最合适的剂量（Kleiman and Ehlers 2016）。

此外，期望的药物效应和不良药物效应可能表现出不同的时间特征。一个例子是用于治疗良性前列腺增生症状的 α1-肾上腺素受体拮抗剂。同时降低血压可能是其使用中的一种不良反应。最初的动物研究通常比较药物对尿道内压的影响（作为疗效的替代指标）和对血压的影响（作为耐受性的替代指标）（Witte et al. 2002）。然而，后来的研究明确表明，某些 α1-肾上腺素受体拮抗剂在较晚时间点在靶组织中的浓度高于血浆中的浓度；这使得可以以较低的峰值血浆水平和血压效应进行给药，同时维持治疗疗效，从而为提高耐受性提供了依据（Franco-Salinas et al. 2010）。

#sec("4", [结论])

研究在规划、执行、分析、解读和报告各个层面上的偏倚是导致可重复性差的普遍来源（Green 2015; Hooijmans et al.2014）。诸如动物模型的选择、疾病阶段以及所测试剂量等额外层面，增加了转化研究中潜在的偏倚。转化研究的另一个主要障碍与模型同质性和异质性之间的平衡有关。虽然更大的异质性更可能代表待治疗的患者群体，但它也需要更大规模的研究。这些研究不仅成本更高，而且在伦理上还涉及在所用动物数量与统计功效和结果稳健性之间进行权衡（Hawkins et al. 2013）。关于适当权衡的结论可能不仅针对某一疾病或某一治疗，还取决于研究开展的环境，例如学术界、生物技术公司以及大型制药企业（Frye et al. 2015）。由于没有普遍适用的准则来实现最佳平衡，转化研究人员应仔细考虑所选研究设计的影响，并在解读所得结果时应用其固有的局限性。

虽然这些考量需要根据所关注的疾病和干预措施加以调整，但仍可得出一些更为普遍的建议。我们通常能很好地理解患者在症状上达到何种程度的改善才具有临床意义，但在动物模型中往往缺乏类似的理解。尽管如此，我们认为研究者宜审慎考虑：他们在实验模型中观察到的效应，其量级若在患者中得到确认，是否可被视为具有临床意义。有观点认为，为将一种新疗法用于患者提供最终依据的非临床研究“需要在细节关注、实验严谨性和统计功效上……与临床试验本身同样严格”(Howells et al. 2014)。在这方面，关键临床试验应以多中心设计为基础以限制中心特异性偏倚（这在很大程度上反映了未知的未知因素），长期以来一直是金标准。尽管大多数非临床研究在单一实验室开展，但临床前多中心研究的实例正在出现 (Llovera et al. 2015; Maysami et al. 2016)。临床前多中心研究虽然提高了稳健性，但它们只是提升质量的一个组成部分，并不能取代批判性思维。

临床试验本身”（Howells et al. 2014）。在这方面，长期以来公认的金标准是：关键性临床试验应采用多中心设计，以限制主要由“未知的未知”所导致的中心特异性偏倚。虽然大多数非临床研究都在单一实验室开展，但临床前多中心研究的实例正不断涌现（Llovera et al. 2015; Maysami et al. 2016）。临床前多中心研究虽然能提高稳健性，但它们只是提升质量的组成部分之一，并不能替代批判性思维。

致谢 BRE 是一名博士生，由土耳其科学技术研究理事会（TUBITAK – 2211/A）资助。MCM 实验室关于可重复性的工作部分由欧洲临床前数据质量（EQIPD）联盟资助。本项目获得了创新药物计划 2 联合行动计划（Innovative Medicines Initiative 2 Joint Undertaking）的资助，资助协议编号为 777364。该联合行动计划得到欧盟“地平线 2020”研究与创新计划以及 EFPIA 的支持。

#sec-plain([参考文献])

#refs-list(([Alini M, Eisenstein SM, Ito K, Little C, Kettler AA, Masuda K, Melrose J, Ralphs J, Stokes I, Wilke HJ (2008) Are animal models useful for studying human disc disorders/degeneration? Eur Spine J 17:2–19], [Amor S, Baker D (2012) Checklist for reporting and reviewing studies of experimental animal models of multiple sclerosis and related disorders. Mult Scler Relat Disord 1:111–115], [Anders H-J, Vielhauer V (2007) Identifying and validating novel targets with in vivo disease models: guidelines for study design. Drug Discov Today 12:446–451], [Arioglu Inan E, Ellenbroek JH, Michel MC (2018) A systematic review of urinary bladder hypertrophy in experimental diabetes: part I. streptozotocin-induced rat models. Neurourol Urodyn 37:1212–1219], [Atkinson MA (2011) Evaluating preclinical efficacy. Sci Transl Med 3:96cm22], [Baker D, Amor S (2012) Publication guidelines for refereeing and reporting on animal use in experimental autoimmune encephalomyelitis. J Neuroimmunol 242:78–83], [Barbe P, Millet L, Galitzky J, Lafontan M, Berlan M (1996) In situ assessment of the role of the ß1-, ß2- and ß3-adrenoceptors in the control of lipolysis and nutritive blood flow in human subcutaneous adipose tissue. Br J Pharmacol 117:907–913], [Bespalov A, Emmerich CH, Gerlach B, Michel MC (2016a) Reproducibility of preclinical data: one man’s poison is another man’s meat. Adv Precision Med 1:1–10], [Bespalov A, Steckler T, Altevogt B, Koustova E, Skolnick P, Deaver D, Millan MJ, Bastlund JF, Doller D, Witkin J, Moser P, O’Donnell P, Ebert U, Geyer MA, Prinssen E, Ballard T, MacLeod M (2016b) Failed trials for central nervous system disorders do not necessarily invalidate preclinical models and drug targets. Nat Rev Drug Discov 15:516–516], [Brodde OE, Michel MC (1999) Adrenergic and muscarinic receptors in the human heart. Pharmacol Rev 51:651–689], [Chang C-F, Cai L, Wang J (2015) Translational intracerebral hemorrhage: a need for transparent descriptions of fresh tissue sampling and preclinical model quality. Transl Stroke Res 6:384–389], [Christensen R, Bliddal H, Henriksen M (2013) Enhancing the reporting and transparency of rheumatology research: a guide to reporting guidelines. Arthritis Res Ther 15:109], [Daugherty A, Tall AR, Daemen MJAP, Falk E, Fisher EA, García-Cardeña G, Lusis AJ, Owens AP, Rosenfeld ME, Virmani R (2017) Recommendation on design, execution, and reporting of animal atherosclerosis studies: a scientific statement from the American Heart Association. Arterioscler Thromb Vasc Biol 37:e131–e157], [Davis S (2006) Optimising clinical trial design for proof of neuroprotection in acute ischaemic stroke: the SAINT clinical trial programme. Cerebrovasc Dis 22(Suppl 1):18–24], [Farrall AJ, Wardlaw JM (2009) Blood-brain-barrier: ageing and microvascular disease: systematic review and meta-analysis. Neurobiol Aging 30:337–352], [Franco-Salinas G, de la Rosette JJMCH, Michel MC (2010) Pharmacokinetics and pharmacodynamics of tamsulosin in its modified-release and oral-controlled absorption system formulations. Clin Pharmacokinet 49:177–188], [Frazier EP, Schneider T, Michel MC (2006) Effects of gender, age and hypertension on ß-adrenergic receptor function in rat urinary bladder. Naunyn Schmiedebergs Arch Pharmacol 373:300–309], [Frye SV, Arkin MR, Arrowsmith CH, Conn PJ, glicksman MA, Hull-Ryde EA, Slusher BS (2015) Tackling reproducibility in academic preclinical drug discovery. Nat Rev Drug Discov 14:733–734], [Gotta V, Cools F, van Ammel K, Gallacher DJ, Visser SAG, Sannajust F, Morissette P, Danhof M, van der Graaf PH (2015) Inter-study variability of preclinical in vivo safety studies and translational –exposure-QTc relationships a PKPD meta-analysis. Br J Pharmacol 172:4364–4379], [Graham ML, Schuurman H-J (2015) Validity of animal models of type 1 diabetes, and strategies to enhance their utility in translational research. Eur J Pharmacol 759:221–230], [Green AR (2002) Why do neuroprotective drugs that are so promising in animals fail in the clinic? An industry perspective. Clin Exp Pharmacol Physiol 29:1030–1034], [Green SB (2015) Can animal data translate to innovations necessary for a new era of patient-centred and individualised healthcare? Bias in preclinical animal research. BMC Med Ethics 16:53], [Hawkins D, Gallacher E, Gammell M (2013) Statistical power, effect size and animal welfare: recommendations for good practice. Anim Welf 22:339–344], [Heger M, van Golen RF, Broekgaarden M, Michel MC (2014) The molecular basis for the pharmacokinetics and pharmacodynamics of curcumin and its metabolites in relation to cancer. Pharmacol Rev 66:222–307], [Hooijmans CR, Rovers MM, de Vries RB, Leenaars M, Ritskes-Hoitinga M, Langendam MW (2014) SYRCLE’s risk of bias tool for animal studies. BMC Med Res Methodol 14:43], [Howells DW, Sena ES, Macleod MR (2014) Bringing rigour to translational medicine. Nat Rev Neurol 10:37], [Hsu CY (1993) Criteria for valid preclinical trials using animal stroke models. Stroke 24:633–636], [Jenkins RG, Moore BB, Chambers RC, Eickelberg O, Königshoff M, Kolb M, Laurent GJ, Nanthakumar CB, Olman MA, Pardo A, Selman M, Sheppard D, Sime PJ, Tager AM, Tatler AL, Thannickal VJ, White ES (2017) An official American Thoracic Society workshop report: use of animal models for the preclinical assessment of potential therapies for pulmonary fibrosis. Am J Respir Cell Mol Biol 56:667–679], [Jin LH, Andersson KE, Kwon YH, Yoon SM, Lee T (2010) Selection of a control rat for conscious spontaneous hypertensive rats in studies of detrusor overactivity on the basis of measurement of intra-abdominal pressures. Neurourol Urodyn 29:1338–1343], [Kilkenny C, Parsons N, Kadyszewski E, Festing ME, Cuthill IC, Fry D, Hutton J, Altman DG (2009) Survey of the quality of experimental design, statistical analysis and reporting of research using animals. PLoS One 4:e7824], [Kleiman RJ, Ehlers MD (2016) Data gaps limit the translational potential of preclinical research. Sci Transl Med 8:320ps321–320ps321], [Kories C, Czyborra C, Fetscher C, Schneider T, Krege S, Michel MC (2003) Gender comparison of muscarinic receptor expression and function in rat and human urinary bladder: differential regulation of M2 and M3? Naunyn Schmiedebergs Arch Pharmacol 367:524–531], [Lapchak PA, Zhang JH, Noble-Haeusslein LJ (2013) RIGOR guidelines: escalating STAIR and STEPS for effective translational research. Transl Stroke Res 4:279–285], [Llovera G, Hofmann K, Roth S, Salas-Perdomo A, Ferrer-Ferrer M, Perego C, Zanier ER, Mamrak U, Rex A, Party H, Agin V, Frauchon C, Orset C, Haelewyn B, De Simoni MG, Dirnagl U, Grittner U, Planas AM, Plesnila N, Vivien D, Liesz A (2015) Results of a preclinical randomized controlled multicenter trial (pRCT): anti-CD49d treatment for acute brain ischemia. Sci Transl Med 7:299ra121], [MacLeod MR, van der Worp HB, Sena ES, Howells DW, Dirnagl U, Donnan GA (2008) Evidence for the efficacy of NXY-059 in experimental focal cerebral ischaemia is confounded by study quality. Stroke 39:2824–2829], [Martić-Kehl MI, Wernery J, Folkers G, Schubiger PA (2015) Quality of animal experiments in antiangiogenic cancer drug development – a systematic review. PLoS One 10:e0137235], [Maysami S, Wong R, Pradillo JM, Denes A, Dhungana H, Malm T, Koistinaho J, Orset C, Rahman M, Rubio M, Schwaninger M, Vivien D, Bath PM, Rothwell NJ, Allan SM (2016) A cross-laboratory preclinical study on the effectiveness of interleukin-1 receptor antagonist in stroke. J Cereb Blood Flow Metab 36:596–605], [McCarthy MM (2015) Incorporating sex as a variable in preclinical neuropsychiatric research. Schizophr Bull 41:1016–1020], [Mets TF (1995) Drug-induced orthostatic hypotension in older patients. Drugs Aging 6:219–228], [Michel MC, Korstanje C (2016) ß3-Adrenoceptor agonists for overactive bladder syndrome: role of translational pharmacology in a re-positioning drug development project. Pharmacol Ther 159:66–82], [Michel MC, Brunner HR, Foster C, Huo Y (2016) Angiotensin II type 1 receptor antagonists in animal models of vascular, cardiac, metabolic and renal disease. Pharmacol Ther 164:1–81], [Mukai Y, Shimokawa H, Higashi M, Morikawa K, Matoba T, Hiroki J, Kunihiro I, Talukder HMA, Takeshita A (2002) Inhibition of renin-angiotensin system ameliorates endothelial dysfunction associated with aging in rats. Arterioscler Thromb Vasc Biol 22:1445–1450], [Nacka-Aleksić M, Stojanović M, Pilipović I, Stojić-Vukanić Z, Kosec D, Leposavić G (2018) Strain differences in thymic atrophy in rats immunized for EAE correlate with the clinical outcome of immunization. PLoS One 13:e0201848], [National Institutes of Health (2015) Consideration of sex as a biological variable in NIH-funded research, NIH guideline for using male and female animals. NIH, Betheda. https://grants.nih. gov/grants/guide/notice-files/NOT-OD-15-102.html], [Perrin S (2014) Preclinical research: make mouse studies work. Nature 507:423–425], [Pitkänen A, Huusko N, Ndode-Ekane XE, Kyyriäinen J, Lipponen A, Lipsanen A, Sierra A, Bolkvadze T (2014) Gender issues in antiepileptogenic treatments. Neurobiol Dis 72:224–232], [Scerri C, Stewart CA, Balfour DJK, Breen KC (2012) Nicotine modifies in vivo and in vitro rat hippocampal amyloid precursor protein processing in young but not old rats. Neurosci Lett 514:22–26], [Schneider T, Arumi D, Crook TJ, Sun F, Michel MC (2014) An observational study of patient satisfaction with fesoterodine in the treatment of overactive bladder: effects of additional educational material. Int J Clin Pract 68:1074–1080], [Sena E, van der Worp HB, Howells D, Macleod M (2007) How can we improve the pre-clinical development of drugs for stroke? Trends Neurosci 30:433–439], [Shukla P, Rao GM, Pandey G, Sharma S, Mittapelly N, Shegokar R, Mishra PR (2014) Therapeutic interventions in sepsis: current and anticipated pharmacological agents. Br J Pharmacol 171:5011–5031], [Snyder HM, Shineman DW, Friedman LG, Hendrix JA, Khachaturian A, Le Guillou I, Pickett J, Refolo L, Sancho RM, Ridley SH (2016) Guidelines to improve animal study design and reproducibility for Alzheimer’s disease and related dementias: for funders and researchers. Alzheimers Dement 12:1177–1185], [Stroke Therapy Academic Industry Roundtable (STAIR) (1999) Recommendations for standards regarding preclinical neuroprotective and restorative drug development. Stroke 30:2752–2758], [Tannenbaum C, Day D (2017) Age and sex in drug development and testing for adults. Pharmacol Res 121:83–93], [Tierney MC, Curtis AF, Chertkow H, Rylett RJ (2017) Integrating sex and gender into neurodegeneration research: a six-component strategy. Alzheimers Dement Transl Res Clin Interv 3:660–667], [The German Austrian Xamoterol-Study Group (1988) Double-blind placebo-controlled comparison of digoxin and xamoterol in chronic heart failure. Lancet 1:489–493], [Vatner SF (2016) Why so few new cardiovascular drugs translate to the clinics. Circ Res 119:714–717], [Wang Z, Sims CR, Patil NK, Gokden N, Mayeux PR (2015) Pharmacological targeting of sphingosine-1-phosphate receptor 1 improves the renal microcirculation during sepsis in the mouse. J Pharmacol Exp Ther 352:61–66], [Weiss JP, Zinner NR, Klein BM, Norgaard JP (2012) Desmopressin orally disintegrating tablet effectively reduces nocturia: results of a randomized, double-blind, placebo-controlled trial. Neurourol Urodyn 31:441–447], [Wieschowski S, Chin WWL, Federico C, Sievers S, Kimmelman J, Strech D (2018) Preclinical efficacy studies in investigator brochures: do they enable risk–benefit assessment? PLoS Biol 16:e2004879], [Witte DG, Brune ME, Katwala SP, Milicic I, Stolarik D, Hui YH, Marsh KC, Kerwin JF Jr, Meyer MD, Hancock AA (2002) Modeling of relationships between pharmacokinetics and blockade of agonist-induced elevation of intraurethral pressure and mean arterial pressure in conscious dogs treated with α1-adrenoceptor antagonists. J Pharmacol Exp Ther 300:495–504], [Witte LPW, Peschers U, Vogel M, de la Rosette JJMCH, Michel MC (2009) Does the number of previous vaginal deliveries affect overactive bladder symptoms or their response to treatment? LUTS 1:82–87],))

#oa-note()
