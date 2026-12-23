#import "../template.typ": *
#import "../figures.typ": *

#chap(8, [研究工具的质量])

#byline([Dario Doller and Paul Wes])

#affil-note(([D. Doller (\*)], [Alcyoneus/ScienceWorks, Sparta, NJ, USA], [P. Wes], [Centers for Therapeutic Innovation, Pfizer Inc., New York, NY, USA], [e-mail: paul.wes\@pfizer.com],))

#chap-outline((([1], [引言]), ([2], [二十一世纪的药物]), ([2.1], [化学工具与药物]), ([3], [首要之事：同一性与纯度]), ([3.1], [伊文思蓝案例]), ([3.2], [研究用试剂的身份与纯度]), ([4], [药物特异性还是药物选择性？]), ([5], [物种选择性]), ([5.1], [动物品系与使用体内模型的临床前有效性]), ([5.2], [生物靶点序列的差异]), ([5.3], [代谢]), ([6], [我们给予的剂量并不总是直接决定我们所观察到的效应]), ([6.1], [体外效价测定结果不一致的情况]), ([7], [化学模态：并非所有药物生而平等]), ([8], [受体占有率与靶点结合]), ([9], [放射性配体与 PET 配体作为化学工具]), ([10], [作为靶点验证工具的单克隆抗体]), ([10.1], [适合通过 mAb 进行验证的靶点]), ([10.2], [体内研究的四大支柱]), ([10.3], [抗体制备的质量控制]), ([10.4], [同种型]), ([10.5], [选择性]), ([11], [结语]),))

#abstract-box[
药物发现研究是一项复杂的工程，由代表不同相关领域的科学家组成的团队共同开展。除了对现有知识有深入了解之外，在活动启动时，一些关键的相关概念仍属未知。这通常被视为一种可接受的风险，通过在项目推进过程中实时获取理解来加以缓解。在药物发现背景下开展的所有生物学研究，化学物质都发挥着作用，无论是内源性的还是外源性加入所研究系统的。此外，新知识往往在现有专业领域的交界处蓬勃涌现。由于训练背景的差异，为研究团队加入化学家的视角，至少可以避免可能代价高昂的错误，理想情况下还能使任何生物学研究更加丰富。因此，团队成员中有一位化学家似乎是很自然的。然而，情况未必总是如此，因此我们提出一些建议，以尽量减少在支持药物发现的生物学研究中因化学相关问题而导致不可重复性的风险，并使这些工作更加稳健、更具影响力。这些建议包括对同一性与纯度、靶点与种属选择性，以及正构或变构小分子或抗体等化学模态的讨论。鉴于潜在化学/生物系统相互作用的巨大多样性，我们并不打算提供一份万无一失的生物学实验操作指南。敬请自行探索，风险自负！
]

#kw-line[抗体 · 生物学假设 · 生物制品 · 化学生物学 · 化学模态 · 化学探针 · 关键路径 · 同一性 · 纯度 · 药物发现的质量 · 选择性 · 小分子 · 种属选择性]

#sec("1", [引言])

鉴于所涉及诸多科学领域的复杂性和广度，药物发现研究堪称团队活动的典型范例。科学研究产生的新知识的完整性、质量和影响力，建立在个人和集体对客观性、问责性和管理责任等核心价值观的遵循之上（The National Academies of Sciences, Engineering, and Medicine 2017）。这在生命科学和药物发现中尤为重要，因为我们同时致力于开发新知识以促成新发现，引导项目团队发明有效的疗法，为饱受严重疾病折磨的患者带来改变生活的深远影响。这绝非易事！

药物发现可能成为一项代价极其高昂的事业，而对构思欠佳的策略的投资可能对一个组织造成毁灭性打击，无论该组织是工业界还是学术界、营利性还是非营利性、成熟机构还是初创企业。在单一药物靶点与疾病状态之间寻找因果关系，仍然是理解人类生物学和病理生理学的一项艰巨任务。正如人们广泛承认的那样，这些领域目前仍存在重大的知识空白。

为力求最大化成功的机会，每个项目在构思阶段都与一个关于疾病的生物学假设相关联：对科学……的确切表述

#figcetz("8.1", [生物学假说示例及其与“靶点—疾病”关联的关系。], cetz-figs.d1, width: 86%)

一个概念被认为可导致疾病治疗的基础。在项目执行过程中，团队的目标要么是反驳这些假设，要么是为其添加支持证据。可以认为，每一项旨在提供支持性证据或排除核心生物学假设的非冗余、合理的研究都必须开展。然而，现实决定了资源总是有限的。因此，团队将生物学假设付诸实践，并界定出所需的最小研究集合，以提供适当的去风险水平（这一水平因人而异），并较为合理地支持该生物学假设，这一集合被称为关键路径。因此，确立一个将靶点与疾病相联系的、界定清晰的生物学假设，是为项目团队划定范围的关键（图 1）。

选择与待治疗疾病相关联的生物学靶点，是项目成功的必要条件——但并非充分条件。基于构思欠佳的假设或执行不力的策略开展工作，除非有意外发现，否则必然因缺乏疗效而导致失败。因此，最高效的项目团队会设法提出经共识达成的、合乎逻辑且合理的项目里程碑，这些里程碑要么确立反对该生物学假设的证据并建议终止项目，要么成功地最小化向临床验证推进过程中的风险。读者会意识到，在此阶段确保临床疗效并不属于可能实现的成果范畴。

化学物质在药物发现背景下开展的所有生物学研究中都发挥作用，无论是内源性的，还是外源性添加到所研究系统中的。在项目策略的执行过程中，将通过购买或化学合成获得多种化合物，并对其进行实验研究，以阐明项目团队所做的决策。这些化合物包括化学探针、放射性配体、成像剂和候选药物。因此，虽然将一位化学家纳入团队似乎很自然，但遗憾的是，由于种种原因，情况并非总是如此。化学家的贡献常常被错误地认为除了提供受试物之外并无其他价值。这种任务分离虽然看似提高了效率，却限制了跨学科之间的潜在协同效应，而后者正是获取新知识的关键。

尽管如此，本章旨在讨论不同化合物以及其他研究试剂和工具所需满足的某些资质方面，以最大化科学的质量并最小化实验被误读的可能性。我们并不打算提供一份开展生物学实验的万无一失的指南，因为化学/生物系统相互作用的潜在多样性使我们无法实现这一目标。

#sec("2", [二十一世纪的药物])

“可成药性”这一概念于上世纪末前后被提出，用以界定在生物靶标的某一给定结合位点上找到配体的可能性，其最初的构想是以小分子作为药物（通常符合 Lipinski 五规则，即 Ro5）、以蛋白质作为生物靶标 (Hopkins and Groom 2003; Workman 2003)。如今，能够对病理生理学进行适当调控以用于治疗的化学模态在数量和性质上均有显著增加。这些化学模态涵盖的范围很广：一端是设计参数日益超出 Ro5 规定范围的小分子 [如氧甾醇 (Blanco et al.2018)、环肽、千道尔顿级化学（千道尔顿级化学指分子量介于 500 至 1,000 道尔顿之间的大环化合物）、PROTACs (Churcher 2017)]，另一端则是归入“生物制品”名下的分子实体，如抗体、抗体-药物偶联物、多肽和寡核苷酸。

随着如此众多不同的化学模态被纳入科学家的武器库，药物发现项目团队理应为其核心生物学假设中的作用机制得到证实——即药物确实按照该机制发挥作用——获取实验支持，并以优势证据的形式呈现。换言之，要获得机制性证据，证明药物“如其宣称的那样”发挥其作用。这项工作包括对生物学研究中所用化学探针进行全面的表征与确认。

#subsec("2.1", [化学工具与药物])

药物重定位是指利用处于后期临床阶段的化合物或已获批药物来治疗其他疾病。它借助了此前针对该活性药物成分所做的工作，从而缩短了开发成本与时间周期，近来已成为一个备受关注的领域 (Doan et al. 2011)。临床上已在使用的药物常常根据其作用方式被用作化学探针。需要指出的是，一个化合物获得监管机构批准用于临床或兽医治疗，并不必然使其成为高质量的化学探针。例如，化学探针在其对生物靶标的选择性方面必须达到极高的标准。另一方面，对于以临床使用为目标的药物而言，对分子靶标缺乏选择性（即多药理学）不仅可能不成问题，反而可能正是其疗效以及与同类药物相区别的基础。

#sec("3", [首要之事：同一性与纯度])

用于生物学测试的化学探针和候选药物样品从何而来？从历史上看，这些化合物通常由药物化学家在本单位的实验室中合成。在将新合成的

化合物提交生物学测试之前的最后一步，是确定其同一性和纯度符合预期规格。

化合物管理部门负责收集这些样品，并负责管理多年来规模和结构多样性不断增长的企业化合物库。他们还负责将待测化合物递送至相应的实验室。这一流程确保了正确的化合物以正确的数量送达正确的地点。

然而，情况已经发生了变化。如今，大多数药物研究机构都在一定程度上借助外部的、独立的合同研究组织（CRO）来合成其研究活动所需的小分子，或借助化合物库的商业供应商来开展苗头化合物发现活动。事实上，相当一部分初创生物技术机构没有实验室，其 100% 的实验都在异地实验室进行。化合物在合成后往往要经过数千公里的运输才能到达检测地点。如何确保用于检测的化合物身份无误？所有这些运输和操作如何影响受试物的纯度及其潜在降解？

在没有受过化学专业训练的人员（他们通常以无歧义的化学结构进行沟通）提供帮助的情况下，为生物学研究申请化学工具时，一个显而易见却常被忽视的步骤是：确保所订购的化合物正是研究中拟使用的实际化学成分。换言之，明确无疑地鉴定研究工具，包括其来源（若为商业供应商，包括目录号和批号）以及用于表征该化合物的检测方法，通过提供一个明确的起点，对生物学研究的可重复性具有重大影响。

化学品的名称可能存在歧义。有些药物被赋予了官方通用非专有名称，即国际非专有名称（INN），其确切目的正是通过为每种活性成分提供一个唯一的标准化名称，使沟通更加精确，从而避免处方错误。然而，研究中使用的大多数化合物并未从监管机构获得 INN。例如，在 SciFinder 中检索化学品“cholesterol”（胆固醇），会显示若干“其他名称”；而被称为 Prozac™（氟西汀）的药物则有 50 多个不同名称，其中一些列于表 1。

使用化合物的化学文摘社登记号（CAS RN）很可能是避免化合物名称沟通错误的最佳方式（https://www.cas.org/support/documentation/chemical-substances/faqs）。CAS 登记库被认为是最权威的已公开化学物质信息集合，涵盖从 1957 年至今科学文献中鉴定的物质，以及可追溯至 20 世纪初的其他物质。该数据库每天更新，新增数千种新物质。本质上，CAS RN 是一个唯一的数字标识符，最多可包含十位数字，由连字符分为三部分。它仅标识一种物质。数字序列本身不具有化学意义。例如，胆固醇的 CAS RN 为 57-88-5。然而，CAS RN 也并非万无一失。例如，氟西汀游离碱及其盐酸盐具有不同的 CAS RN（54910-89-3 和 56296-78-7，

#tableblock("8.1", [SciFinder 中发现的胆固醇（左）或 Prozac™（右）的不同名称], table(columns: (0.5000fr, 0.5000fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Cholesterol (8CI)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Benzenepropanamine, N-methyl-γ-\[4-(trifluoromethyl)phenoxy\]-, hydrochloride (9CI)]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[(3β)-Cholest-5-en-3-ol]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[( )-N-Methyl-3-phenyl-3-\[4-(trifluoromethyl)phenoxy\] propylamine hydrochloride]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[( )-Cholesterol]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Affectine]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[3β-Hydroxycholest-5-ene]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Deproxin]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[5:6-Cholesten-3β-ol]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Fluoxac]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Cholest-5-en-3β-ol]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Fluoxeren]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[胆固醇]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[盐酸氟西汀]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Dythol]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Fluoxil]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Lidinit]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[LY 110140]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Lidinite]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Lilly 110140]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[NSC 8798]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[N-甲基-3-(4-三氟甲基苯氧基)-3-苯基丙胺盐酸盐]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[海洋胆固醇]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[N-甲基-3-\[4-(三氟甲基)苯氧基\]-3-苯基丙胺盐酸盐]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[胆固醇醇]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Profluzac]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[维生素 D 原]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Prozac]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[SyntheChol]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Prozac 20]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Δ5-胆甾烯-3β-醇]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[……等等]],
  table.hline(stroke: 0.9pt),
), note: none)

等等）。因此，建议咨询化学家，以避免代价高昂的错误。

在评估化学样品的纯度方面，越来越多的机构通过指定的药物化学家来管理合同研究组织（CRO）对化合物的按需合成。这两个团队必须密切合作以支持项目活动。所合成的类似物只有在具备充分表征且具有明确的分析数据、并与正确的化学结构和纯度相符时才被接受交付（通常称为分析证书或 CoA）。通常，会提供元素分析，其结果应在实验误差范围内与化合物分子式一致，同时提供一组紫外（UV）、红外、H-1 或 C-13 核磁共振谱，以及采用不同检测方法（如总离子流、紫外吸收）的色谱图。此外还会标明外观（油状物、粉末、晶体、颜色）和预期纯度（以百分比表示）。

市售化学品，无论是以单个形式购入还是作为化合物库的一部分购入，均为预先制成的，并非总是附带现行的 CoA 或一组波谱数据。其原因各异。因此，我们更倾向于关注确保所测试化合物正确无误的方法。

此外，CRO 也提供化合物管理服务，无论是否在合成地开展。购入的化合物会被接收、贴上条形码、储存、称重、挑取并运送用于测试。当化合物管理在需要运输的机构外部进行时，或者最后一次化学分析是在过去某个时间进行的（例如一年前），强烈建议在测试前进行质量控制，以确认该化合物的身份

正确，且其纯度处于可接受水平，理想情况下与该样品最初合成时所得的水平相近。

#subsec("3.1", [伊文思蓝案例])

伊文思蓝（Evans blue，1）是一种用于评估血脑屏障（BBB）对大分子通透性的化合物。该化合物于 1914 年首次报道 (Evans et al. 1914; Saunders et al. 2015)，被广泛用于旨在探究 BBB 结构和功能完整性的机制研究。其基本原理是：血清白蛋白不能穿过健康的 BBB，而几乎所有伊文思蓝都与白蛋白结合，因而使脑组织不着色。当 BBB 受损时，与白蛋白结合的伊文思蓝进入中枢神经系统（CNS），产生典型的蓝色（图 2）。然而，用现代技术仔细审视该化合物的性质（如从商业来源获得者，图 3）会发现一些问题。例如，某来源标明其化学纯度为 75%，元素分析与理论值显著不符，且其固态性质多变（晶态、无定形）(www.sigmaaldrich.com/lifescience.html)。晶态之间的差异可能影响药物的溶解度，而高达 25% 的未知杂质的存在会为此类材料所进行的实验引入随机因素。这些因素与实验最佳实践不相符，但可由研究团队中一名熟练的化学家轻松纠正。

1

生物学研究中使用的试剂的纯度与其质量和可重复性密切相关。例如，脂多糖（LPS）是存在于革兰氏阴性菌外膜中的大分子。在化学上，它们是由多种脂质和多糖通过共价键连接而成的混合物 (Moran 2001)。LPS 是一种微生物相关分子模式，能强效激活固有免疫细胞。外周给予 LPS 被用作炎症动物模型中的免疫激发。然而，市售 LPS 样品存在显著的变异性，通常表现出一定范围的效价，部分原因在于纯化 LPS 的方法种类繁多 (Darveau and Hancock 1983; Johnson and Perry 1976; Apicella

#figimg("8.2", [显示伊文思蓝染色效果的啮齿类动物脑], "figures/f08_2.png", width: 64%)

#figimg("8.3", [某商业伊文思蓝样品的技术说明书示例], "figures/f08_3.png", width: 90%)

2008)。事实上，某些制剂可能含有大量核酸污染物，它们会激活不同的固有免疫受体，从而产生不同的生物学效应。这导致使用 LPS 的生物学研究结果出现变异性，限制了其效用 (Ray et al. 1991; Lee et al. 2013)。更适合于生物学研究的 LPS 形式是对照标准内毒素（CSE），它是一种以鲎血细胞凝固作为功能性检测方法对其活性进行标准化的 LPS 制剂。事实上，对小鼠脑和血浆细胞因子的分析以及

#figimg("8.4", [芳基哌嗪 2 以 HBr 盐形式在储存过程中转化为溴代哌嗪 3 (Moran 2001)], "figures/f08_4.png", width: 88%)

在 CSE 处理后分离出的犬尿氨酸途径代谢物表明，在体内神经炎症模型中，其结果质量优于 LPS（Lee et al. 2013）。

即使化合物的纯度和身份在合成后立即进行了评估，有些化合物仍可能随时间而降解。固体样品如此，以二甲基亚砜（DMSO）溶液形式储存的样品也是如此。冻融循环会加剧降解，尤其是在样品暴露于空气的情况下。例如，在一项旨在寻找黑色素浓缩激素受体 1（MCHR1）拮抗剂的高通量筛选中，芳基哌嗪 2 曾被认为是命中化合物。然而，在通过重新合成对该命中化合物进行确认时，发现该化合物的实际结构为 3（Tarrant et al. 2017）。其原因在于，在制备结束时，化合物以氢溴酸盐的形式沉淀分离，随后以 10 μM 的浓度储存于 DMSO 中。然而，在氧气（来自空气）存在的情况下，解冻后的溶液按照图 4 所示的化学反应发生了反应。

总之，确认任何实验中所用全部化合物的身份和纯度，是一个简单且必要的步骤，有助于充分利用所付出的努力、开展严谨的科学实验并避免代价高昂的错误。

#subsec("3.2", [研究用试剂的身份与纯度])

不仅明确确认化合物的身份和纯度十分重要，对研究中使用的所有生物学工具也同样必不可少。对于体外研究，应鉴定细胞系的身份并确认其无支原体感染。在研究中，科学家所使用的细胞系并非他们所认为的那样，这种情况出人意料地常见，从而导致已发表报告出现错误、数据无法重复以及资源浪费（Chatterjee 2007; Drexler et al. 2002; Masters 2000）。在一组广为人知的研究中发现，全球范围内使用的细胞系中有很大一部分是 HeLa 细胞（Nelson-Rees et al. 1974, 1981），即首个建立的人类癌细胞系。在其他研究中，提交给细胞库保存的细胞系中有 17–36% 被发现与所

声称的不符，甚至来自不同的物种（Markovic and Markovic 1998; MacLeod et al. 1999）。细胞系的身份可通过显微镜检查、生长曲线分析和核型分析进行评估。然而，确认细胞系身份最确定性的检测是进行短串联重复序列分型的 DNA 指纹分析（Masters 2000; MacLeod et al. 1997）。该服务由多家 CRO 提供。

为确保已发表工作的可重复性，重要的是纳入细胞培养实验的全部细节。这包括所使用的任何细胞系的来源，在适用的情况下包括供应商和目录编号。指明实验中使用的传代次数范围也可能具有相关性，因为这可能影响功能结果（Briske-Anderson et al. 1997; Esquenet et al. 1997; Yu et al. 1997; Wenger et al. 2004）。所有培养条件同样如此，包括接种密度、培养时间、培养基组成以及是否使用抗生素。

细胞生物学研究中的另一个常见陷阱是支原体对细胞的感染（Drexler and Uphoff 2002）。支原体是一类缺乏细胞壁的细菌，对常见抗生素具有耐药性。支原体感染可通过多种方式影响细胞行为和代谢，从而干扰任何结果（Drexler et al. 2002; Kagemann et al. 2005; Lincoln and Gabridge 1998）。支原体太小，常规显微镜无法检出，实验室通常通过 DNA 染色、PCR 或支原体酶活性进行筛查（Drexler and Uphoff 2002; Lawrence et al. 2010）。这项工作应常规开展，而且由于快速检测试剂盒的普及，其操作相对简便且具有成本效益。

许多人在细胞培养中使用抗生素。然而，更好的做法是避免使用抗生素。抗生素会掩盖无菌操作技术和质量控制中的失误，并选择出耐药细菌，包括支原体（Lincoln and Gabridge 1998）。此外，被抗生素杀死的少量细菌仍可能通过微生物相关分子（如 LPS）对细胞产生影响，LPS 是固有免疫细胞的强效激活剂（Witting and Moller 2011）。

对于体内研究，应注意确保使用正确的小鼠品系和品系亚系。应追踪并报告完整的遗传命名和来源。由于自发突变和奠基者效应，来自不同供应商的小鼠品系可能存在显著差异。例如，研究发现，来自某一供应商的常用 C57BL/6J 近交小鼠品系含有 α-突触核蛋白基因的自发缺失，而另一供应商的同一品系则没有（Specht and Schoepfer 2001）。α-突触核蛋白突变是帕金森病的一个遗传学病因，该领域的许多研究人员一直在无意中使用这一品系，可能干扰了他们的结果。

#sec("4", [药物特异性还是药物选择性？])

首先：药物和化学探针在任何靶点上都不是特异性作用的。它们不可能是特异性的，因为即使是高亲和力药物，在某一浓度下也会开始与次级靶点发生相互作用。因此，充其量只能说某些化合物是“高选择性的”。

确定化合物对多种反靶点或亚型选择性的典型方法基于体外检测，即针对各个受试样品测试其在某一靶点上的结合亲和力或功能活性指标。对某一给定靶点的选择性通常以药物在该靶点上效应的定量指标之间的比值来表征。相当数量的此类检测组合可从商业机构以及政府资助机构和学术机构获得。然而，无论此类反向筛选的数量有多大，总会有一些靶点仍然未知、无法检测，或者存在体外检测方法尚不存在的模式。例如，取决于其结合协同性的大小，化合物由于结合于变构位点，在放射性配体结合检测中可能显示也可能不显示与正构配体竞争的信号。在这种情况下，功能筛选可能看起来是更好的选择（Christopoulos and Kenakin 2002）。然而，要排除该化合物作为沉默变构调节剂的可能性，则需结合使用结合筛选和功能筛选。这些检测未必总能现成获得，因此需要开展额外的研究（Gregory et al. 2010）。

其次，化合物的选择性作用取决于进行检测时所采用的浓度。在使用可透过细胞的化学抑制剂（如蛋白激酶抑制剂）来探究蛋白质功能时，这是一个尤为重要的问题。在该领域，鉴于人类基因组编码的此类蛋白质数量众多（>500 种）且蛋白激酶的 ATP 结合位点高度保守（大多数抑制剂正是与该位点相互作用），确定化合物的选择性是一项艰巨的任务。由于该领域的重要性很高，已有相当多的此类抑制剂可从商业供应商处获得，最值得注意的是由学术机构在线提供（http://www.kinase-screen.mrc.ac.uk/；http://www.chemicalprobes.org/；https://probeminer.icr.ac.uk/\#/）。通常，利用广泛的面板检测对某一化合物针对特定激酶所宣称的“特异性”已被证明并不现实，从而导致关于某激酶参与某一机制的错误结论。已有研究针对在完整细胞中使用蛋白激酶抑制剂的研究提出了发表建议标准（Cohen 2009）。这些标准包括：针对大型蛋白激酶面板进行筛选（最好 >100 种），使用至少两种不同结构化学型的抑制剂确认功能效应，证明有效浓度与阻止已确立的生理靶点磷酸化所需的浓度相当，对类似物进行有意义的排序，以及在不同实验室进行重复。例如，假设化合物 A 抑制激酶 X 的内在亲和力 Ki = 1 nM，相对于非期望的反靶激酶 Z（Ki' = 1 μM）具有 1,000 倍的选择性。在可比的基质中以 30 nM 的抑制剂浓度进行体外研究时，将选择性地占据靶点 X 的结合位点而非反靶 Z，所测得的效应可视为源自激酶 X。另一方面，以 10 μM 的抑制剂浓度进行相同研究，则产生的结果源自对激酶 X（完全）和 Z（高度）的抑制（Smyth and Collins 2009）。

重要的是要理解，临床使用的治疗药物并不需要具有选择性。事实上，大多数并不具有选择性，而由交叉反应产生的效应

甚至可能对治疗特性有益。然而，在靶点识别与验证工作中，当某一生物学假设正受到检验时，因交叉反应问题而误读研究观察结果的风险可以很容易地被降低。尽管化学生物学界做出了努力，最近的一篇文献讨论了化学探针持续被广泛滥用的证据，以及与工具化合物选择和利用相关的挑战，并就生物学家能够且应当如何在其使用的探针上更加审慎提出了建议（Blagg and Workman 2017）。

#sec("5", [物种选择性])

物种选择性一词指的是这样一种现象：化合物的效应可能因进行检测的系统之生物学来源而异。所观察到的差异的机制来源可能多种多样，几乎涵盖药物发现的各个方面，从因氨基酸序列差异而缺乏与生物学靶点的结合、与基质组分非特异性结合的差异、药物吸收的不同、对基质组分（如血浆水解酶）的稳定性，到被同源（甚至可能未表达）的蛋白质（如细胞色素 P450 或醛氧化酶）进行的药物代谢，或仅仅是物种间生理学的差异（如挪威大鼠与老年 C57BL/6J 小鼠），甚至同一动物物种不同品系之间的差异（如 Wistar 与 Sprague Dawley 大鼠）。

#subsec("5.1", [动物品系与使用体内模型的临床前有效性])

当使用同一物种的不同品系时，对化合物作用的药理学反应，或与临床前物种体内研究中所观察到的效应相关联的有效剂量或暴露范围，可能会发生变化。例如，与 DBA/2J 小鼠相比，C57BL/6J 小鼠对糖精表现出更强的偏好，且对与可卡因配对的糖精线索的回避更少（Freet et al. 2013a）。而在使用阿片受体激动剂的小鼠和大鼠研究中，已有报道称痛觉敏感性存在品系差异（Freet et al. 2013b）。Wistar 和 Sprague-Dawley 是生命科学研究中最常选用的大鼠品系，但其他近交或远交品系也偶有使用（Freet et al. 2013b; Festing 2014）。最近设计了一项系统性研究，以评估大鼠品系（Lewis、Fischer F344 和 Wistar Kyoto）以及其他重要参数（如研究者、供应商和疼痛检测方法）对吗啡（一种被广泛研究、在本工作中用作原型的镇痛药）效应的影响。研究考察了三种实验方案：热板法、完全弗氏佐剂（CFA）诱导的炎症性痛觉过敏，以及自主活动。结果发现，在炎症损伤前后，痛觉阈值及对吗啡的敏感性均存在品系和供应商依赖性的差异。作者得出结论：使用特定品系或临床前模型所开展研究的转化价值是有限的，并提出了降低这一风险的方法（Hestehave et al. 2019）。

#subsec("5.2", [生物靶点序列的差异])

靶受体基本构建单元的化学性质改变，可能导致化学探针的生物学活性（亲和力或效能）出现重大差异。最著名的例子来自作用于蛋白质靶点的小分子领域。此类改变可能由突变引起，并表现为功能缺失或功能获得性突变。例如，编码富亮氨酸重复激酶 2（LRRK2）的基因中的常染色体显性遗传突变是帕金森病最常见的遗传病因（Rideout 2017），而某些突变则与罕见疾病相关（Platzer et al. 2017）。

物种选择性是药物发现项目中的一个重大但并非无法克服的挑战。例如，嘌呤能受体家族（包括腺苷受体（ARs）、P2Y 和 P2X 受体）以在大鼠中相比小鼠或人受体倾向于表现出活性降低而著称。一些早期工具化合物所报道的亚型选择性数值，在对多个临床前物种进行充分的药理学表征后得到了修正。例如，广泛用于研究 A2A AR 激活的工具化合物 4，在大鼠和小鼠中具有较高的 AR 亚型选择性，但在人 ARs 上该选择性降低（Jacobson and Muller 2016）。

遗憾的是，这些观察结果并不少见。这表明，最佳实践要求在使用对应于不同相关物种的受体来检测候选药物或工具化合物的活性时保持比对与一致，并凸显了在没有适当的实验确认的情况下跨物种外推生物学活性的风险。

#subsec("5.3", [代谢])

Lu AF09535（5）是一种 mGluR5 负向变构调节剂，用于探索性治疗重度抑郁症。在早期临床开发过程中，通过常规生物分析方法和高度灵敏的 14C 标记微剂量给药，均在人体中观察到该药物出现意料之外的低暴露。

这一观察结果归因于经由人类特异性代谢途径的广泛代谢，因为所用的临床前种属（大鼠和犬）中并未观察到相应程度的代谢。

体外和体内模型的组合（包括人源化肝脏嵌合小鼠与对照动物的比较）表明，醛氧化酶（AO）参与了 Lu AF09535 的生物转化（Jensen et al. 2017）。大鼠或犬中不表达与 AO 等同的蛋白。食蟹猴被推荐作为研究潜在人体 AO 代谢的合适替代种属（Hutzler et al. 2014）。

#sec("6", [我们给予的剂量并不总是直接决定我们所观察到的效应])

在使用化学工具开展研究时，尤其是在体内研究中，实验观察结果常常被解释为源于所给药的化合物。然而，情况并非总是如此，严谨的研究需要按照所检验的假设，建立母体化合物与生物学靶点之间的这种直接联系。

例如，化合物 6 是一种 MCHR1 拮抗剂，具有强效的体外活性。在亚慢性饮食诱导肥胖模型（DIO）中进行体内测试时，它显示出疗效。然而，一项代谢物鉴定研究表明，大量伯醇 7 仍留在循环中。随后合成了醇 7，其显示出对 MCHR1 效应的强效体外抑制作用。在体内，其大鼠药代动力学性质非常好，且该化合物能够透过血脑屏障。正如预期，在 DIO 模型中进行测试时，其疗效优于其甲氧基前体 6。鉴于其良好的理化性质，化合物 7 成为 NGD-4715，并进入 1 期临床试验，后因观察到改变睡眠结构的机制性效应而终止（Moran 2001）。

此外，对于“行为良好”的化合物，在假定的作用部位测得的游离浓度应与使用体外结合或功能检测方法获得的亲和力或效价相称。必须提醒的是，归根结底，这些药物浓度代表着一定的受体占有率，该占有率预计在使用不同检测方法进行评估时保持一致，并且理想情况下可转化至临床。

这些关系通常通过“暴露图”进行可视化呈现，即在图中比较不同体外、离体和体内有效试验的结果（图 5）。

#subsec("6.1", [体外效价测定结果不一致的情况])

有时，使用重组受体蛋白测得的化合物效价会与使用细胞基质测得的结果不完全重叠。由于细胞检测基质与重组环境相比在化学和结构上更为复杂，所测得的效价往往较低。这通常归因于细胞膜通透性差、非特异性结合增加导致游离浓度降低，或仅仅是两种检测中相关结合伙伴的浓度存在差异（例如，ATP 浓度对激酶抑制剂而言过高）。

另一方面，有时化合物在细胞基质中的效价会高于重组检测。这种罕见效应可能由活性药物代谢产物或翻译后修饰的形成（细胞系统具有代谢能力）、未知蛋白质-蛋白质相互作用的存在（纯化的重组系统忽略了细胞定位，并避免了与其他细胞组分如蛋白质或核酸的接触），或由转运体系统驱动的化合物细胞内定位所解释。对这类变化的解读并非总是可行，因为细胞检测中通常不测定靶点占有率。对于变构药物，细胞系统中的左移提示存在与受试物呈正协同作用的内源性组分。

#sec("7", [化学模态：并非所有药物生而平等])

靶点降低风险工作受益于使用不同性质的化学工具进行实验。由于技术的进步，属于生物制品类别（如蛋白质、寡核苷酸）的探针化合物往往能更快地开发到足以开展生物学假设早期测试的质量水平。另一方面，开发一种在靶点上具有所需活性且对反靶点具有选择性的小分子，通常需要投入大量的财力和人力资源。表 2 比较了这些化学模态的一些特性。

#figimg("8.5", [不一致的暴露图与一致的暴露图], "figures/f08_5.png", width: 92%)

不一致的暴露图

一致的暴露图

#tableblock("8.2", [小分子药物与生物药的一些特征], table(columns: (0.1800fr, 0.4100fr, 0.4100fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小分子药物]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[生物药]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[大小]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小（单一分子）· 低分子量（至约 1,000 amu）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[大（相关分子的混合物）· 高分子量（\>\>1,000 amu）]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[结构]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[简单、明确，与生产工艺无关]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[复杂（异质），由确切的生产工艺决定]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[修饰]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[明确]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[多种选择]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[生产]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[通过化学合成生产 · 化学过程可预测 · 可制备完全相同的复制品 · 生产成本低]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[在活细胞培养中生产 · 从起始物料到最终 API 难以控制 · 目前极难确保完全相同的复制品 · 生产成本高]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[表征]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[易于在化学和物理层面上实现完全表征]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[在化学组成和异质性方面无法完全表征]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[稳定性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[相对稳定]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[相对不稳定，对外部条件敏感]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[免疫原性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[大多无免疫原性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[具有免疫原性]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[脑穿透性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[确定脑穿透和受体占据的方法已较为明确]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[已针对脑靶点开发出双功能抗体；对于其他类型的生物制品，确定脑靶点结合仍是一项挑战]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[血浆半衰期]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[通常为数小时]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数天至数月]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[给药方案]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[多为每日 1–2 次]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[可能长于一个月]],
  table.hline(stroke: 0.9pt),
), note: none)

#sec("8", [受体占有率与靶点结合])

如引言所述，任何药物发现项目的最终检验是在人类中探索临床假设。理想情况下，药物将显示出有效性和安全性并最终上市。然而，大多数药物发现项目未能实现这些目标。此时次优的结果是能够排除该生物学假设。从逻辑上讲，这至少要求能够证明在作用部位具有足够的临床受体占有率（即药物与病理生理学相关组织中的生物学靶点结合），并进一步证明靶点结合（即观察到由受体占有率所衍生的预期功能效应）。

靶点结合通常是根据用探针化合物处理后生物系统中的功能性观察结果推断的。当研究具有大量既往生化或行为表型知识的系统时，这或许是合理的。然而，当对新的生物系统和靶点进行研究时，实际测定受体占有率程度能为得出所观察到的表型是由受试物与受体之间的

分子相互作用所产生的这一结论提供更有力的支持依据。例如，GPCR 拮抗剂或激动剂可能分别在截然不同的受体占有率程度上引起其功能效应（分别为功能性抑制或激活）。对于前者，受体占有率通常与受体的抑制水平相平行，而激动剂可能在仅占据受体很小一部分的情况下发挥功能效应（Michel and Seifert 2015），有时该比例低到在考虑实验误差之后实际难以测量（Finnema et al. 2015）。

#sec("9", [放射性配体与 PET 配体作为化学工具])

用放射性原子标记的化学工具常用于药物发现项目中的诸多任务，包括结合亲和力测定、药物药代动力学、离体或体内受体占有率或 BBB 通透性等。

PET 示踪剂通常合成含有碳-11（t1/2 = 20.4 min）和/或氟-18（t1/2 = 109.7 min）作为放射性同位素。放射性配体最常含有氚（t1/2 = 12.3 年）、碳-14（t1/2 = 5,730 年）、磷-32（t1/2 = 14 天）、硫-35（t1/2 = 87 天）或碘-125（t1/2 = 60 天）。

正如对“冷”（非放射性标记）化学工具所解释的那样，重要的是要认识到不同类型的放射性配体之间并不存在既定的等级关系。每种工具都是本着“适用即目的”（fit-for-purpose）的理念设计的。换言之，一种优秀的用于人类的 PET 示踪剂可能适合、也可能不适合临床前使用，而且其短半衰期很可能使其无法用作例如放射性配体结合测定。

已有研究基于 62 个临床成功的 PET 配体以及 15 个作为不良性质对照的失败放射性配体的理化性质、脑渗透性和非特异性结合，建立了用于辅助发现高质量新型 PET 配体的标准（Zhang et al. 2013）。该分析所选取的性质包括 cLogP、cLogD、MW、TPSA、HBD 和 pKa。应当考虑到，这只是由一个研究小组开发的 PET 配体设计的一种方法。其他不同的方法也已得到验证并取得了成功的结果。脑内靶点的定位及其具体身份是需要考虑的重要参数（Van de Bittner et al. 2014）。借助液相色谱-串联质谱法（LC-MS/MS）灵敏度的不断提高，非标记配体也被用于测定体内受体占有率。在一项回顾性分析中，研究者利用体内 LC-MS/MS 确定了若干非标记 PET 配体的脑渗透性、结合潜力和脑暴露动力学，并将其与非人灵长类动物和人体中的 PET 配体表现进行了比较（Joshi et al. 2014）。

PET 配体质量的一个关键参数是其在所关注的生物学靶点上的选择性。最佳实践要求首先通过体外试验、随后通过体内系统充分确证这种选择性，以最大程度降低对实验观察结果作出误判的风险。最近报道了一个关于化合物 [11C]-JNJ-42491293（8）验证研究的颇具启发的例子，该化合物是一种用于研究代谢型谷氨酸 2 受体（mGluR2）的 PET

配体候选物，而 mGluR2 是中枢神经系统疾病的一个药物靶点（Leurquin-Sterk et al. 2017）。化合物 8 对人 mGluR2 受体具有高亲和力（IC50 约为 9 nM）。在 Wistar 大鼠中开展的临床前研究显示其具有中等程度的脑渗透性，随后在脑区的分布与基于已知 mGluR2 表达所预期的分布一致。然而，一个额外的意外观察结果提示其在心脏组织中具有高滞留。为探究这一问题，该团队利用野生型大鼠及其 mGluR2 敲除对应品系开展了比较性 PET 研究。这些研究表明其在体内与一个尚未鉴定的分子靶点存在脱靶结合，并凸显了开展体外与体内比较研究以对 PET 放射性配体进行严格验证的重要性。

#sec("10", [作为靶点验证工具的单克隆抗体])

单克隆抗体（mAb）作为支持靶点验证的工具，为小分子提供了颇具吸引力的替代选择。与小分子相比，mAb 有可能以相对较快的速度针对所关注的靶点生成具有高亲和力和高选择性的抗体。mAb 相较小分子还具有一项优势，即它们有可能破坏热力学稳定的大分子相互作用。尽管小分子别构调节剂也能实现这种效应，但化合物优化的任务可能较为复杂（Watson et al. 2005）。在体内，mAb 通常表现出比小分子长得多的半衰期，因此可能更适合于长期靶点验证实验，因为可以较低频率给药。

尽管 mAb 通常用作拮抗剂来检验所关注的靶点，但也可以生成激动性 mAb。免疫激动性抗体的设计及其作为癌症治疗潜在疗法的开发所涉及的应用与潜在挑战已有综述（Mayes et al. 2018）。

#subsec("10.1", [适合通过 mAb 进行验证的靶点])

由于抗体是通常由 B 细胞分泌进入循环的大分子，单克隆抗体（mAb）的靶标范围传统上被认为局限于

细胞外蛋白或细胞表面蛋白。近年来，有些出乎意料的是，人们发现 mAb 也可能具备靶向细胞内蛋白（包括胞质蛋白）的能力。其机制仍不清楚，因为 mAb 所处的拓扑区室与胞质不同。许多细胞表达针对抗体 Fc 恒定区的受体，从而使抗体能够被摄取进入细胞的内体-溶酶体区室。某些胞质抗原可能通过自噬作用被递送至内体-溶酶体区室。例如，神经元蛋白 tau 可能就是如此：在病理状态下，tau 发生聚集并成为自溶酶体降解的靶标 (Congdon et al. 2013; Sankaranarayanan et al. 2015)。

此外，细胞在胞质中表达一种高亲和力 Fc 受体 TRIM21，它在介导针对病毒感染的细胞内免疫中发挥重要作用 (Mallery et al. 2010)。TRIM21 还含有一个泛素连接酶结构域，使抗原/抗体复合物能够被靶向至蛋白酶体进行降解。在靶标验证实验中，可利用抗体工具通过该途径靶向内源性蛋白使其降解 (Yanamandra et al. 2013)。mAb 进入胞质的机制目前仍知之甚少。

#subsec("10.2", [体内研究的四大支柱])

药物作用四大支柱的概念 (Bunnage et al. 2013) 同样适用于抗体和小分子。对于可溶性靶标，重要的是确定靶标在靶组织中的浓度，以及在该组织中达到的抗体可溶性（“游离”）分数。游离 mAb 浓度必须显著高于 mAb 对其靶标的亲和力，以确保靶标被 mAb 饱和。对于细胞表面靶标，应确定靶标是否作为疾病过程的一部分从细胞释放。靶标的可溶性形式可能作为“汇”螯合 mAb，而通过测定感兴趣组织中的 mAb 浓度未必能检测到这一点。同样，如果细胞表面靶标在 mAb 结合后发生内化，可能会迅速耗竭 mAb。不过，这一点可通过适当的药代动力学时间进程剂量-反应研究来确定。

另一个潜在挑战是产生针对 mAb 的免疫原性。也就是说，宿主可能产生针对受试 mAb 的抗体，从而中和其活性和疗效。因此，有必要监测针对生物制剂的免疫反应，尤其是在未观察到疗效时。为降低免疫原性风险，受试 mAb 的宿主应与动物模型为同一物种（即小鼠 mAb 应用于小鼠模型，而非大鼠模型，反之亦然）。

#subsec("10.3", [抗体制备的质量控制])

生成和纯化抗体的方法多种多样。mAb 可由杂交瘤克隆产生，也可在永生化细胞系中通过重组表达制得。可利用 Protein A 或 G 亲和柱和/或分子排阻色谱（SEC）从培养上清液中纯化 mAb。仅用 Protein A/G 柱纯化的 mAb 可能不够纯净，因为血清中的其他蛋白可能黏附于柱子或抗体上。此外，如果用普通血清培养细胞，Protein A/G 柱也会结合血清中的内源性抗体。这会增加测定目标抗体浓度的难度。另一个潜在隐患是 Protein A/G 会浸出到抗体制备物中。对此应直接加以处理。

经 SEC 纯化的抗体通常更纯、更可靠。SEC 不仅能将 mAb 与其他污染物分离，还可将 mAb 单体与可能存在的 mAb 聚集体分开。聚集的抗体可能产生假象，或许是由于其对低亲和力抗原的亲和力（avidity）增强所致。这可能导致结合检测（如免疫组化、ELISA）甚至体外或体内功能检测中出现脱靶反应性。

另一个需要考虑的非常重要的污染物是 LPS 或内毒素。如上所述，内毒素是革兰氏阴性菌细胞壁的一种成分，也是哺乳动物免疫细胞的强效激活剂。灭菌不能去除内毒素，因此除非设备和试剂明确标明无内毒素（或“无热原”），否则抗体制备物即使无菌，也可能含有内毒素（Witting and Moller 2011; Weinstein et al. 2008）。内毒素必然会干扰任何基于免疫的终点，如果动物出现炎症诱发的病态行为，还可能影响其他体内终点，如认知或运动测试（Weinstein et al. 2008; Remus and Dantzer 2016）。

#subsec("10.4", [同种型])

抗体同种型的选择可能深刻影响抗体在验证实验中的效力。不同同种型因对 Fcγ 受体的作用不同而具有不同的效应功能（Jonsson and Daeron 2012; Wes et al.2016）。结合 Fcγ 受体可触发多种细胞反应，如吞噬作用和促炎细胞因子释放。在某些情况下，为显现效力需要效应功能，例如需要免疫细胞清除抗原时。在另一些情况下，效应功能并不重要，例如抗体的作用是通过阻断配体与其受体的相互作用所驱动时。效应功能还可能通过引起作用部位的炎症反应而干扰结果解读。在这些情况下，使用无效应功能的抗体可能更为理想。

必须确保抗体的任何效应都不是由效应功能而非抗原结合所引起。例如，如果 mAb 的靶点在某个同时表达 Fcγ 受体的免疫细胞上表达，则对该

细胞的调节可能是通过 Fcγ 受体而非靶点实现的。因此，阴性对照抗体应始终具有相同的同种型。

#subsec("10.5", [选择性])

为了正确解读使用 mAb 开展的靶点验证实验，当然至关重要的是使用对靶点具有高度选择性的 mAb。选择性通常通过在 SDS-PAGE 后进行 Western blot 检测抗体并观察到正确大小的条带来确定。然而，SDS-PAGE Western blot 检测的是变性蛋白质，因此可能还有其他蛋白质在天然状态下被该抗体识别。此外，出现大小正确的条带并不能确凿证明该条带就是目标靶点。检验特异性的一种方法是使用抗原序列的肽段竞争信号。然而，交叉反应性可能源于共享的表位，而抗原肽也可能将其竞争掉。最好的对照是在基因敲除动物中检测该抗体，或者在没有敲除动物时，使用 CRISPR、shRNA 或其他敲低技术在细胞中敲除靶点。事实上，已有例子表明，有些 mAb 在 Western blot 上识别出大小正确的条带，但当该靶点的敲除模型出现后，该条带并未消失。确保正确检测目标靶点的最佳方法是针对你的靶点使用多种独立的 mAb，理想情况下它们针对不同的表位。

GPCR、配体门控离子通道（LGIC）和转运体是关键性的细胞膜结合生物学靶点，常被研究用于多种潜在的 CNS 治疗。针对这些受体的生物学研究常使用靶向它们的抗体，尽管其有用性因选择性而受到质疑。越来越多的报告表明，多种 GPCR 和 LGIC（包括来自商业来源的）缺乏选择性（Michel et al. 2009; Berglund et al. 2008）。评估抗体选择性的两项常用标准是：加入封闭肽后染色消失，以及在检测针对不同受体亚型的抗体时观察到组织中不同的染色模式。这些标准虽然合理，但可能不足以断言抗体的选择性。已有研究提出了被认为足够可靠、可证明 GPCR 抗体选择性的标准：

1. 在不表达该受体的基因修饰动物的组织免疫组化研究或免疫印迹中，染色消失。

2. 当使用基因工具敲低特定受体表达的动物或细胞系时，某一抗体的染色显著减少。

3. 将特定受体的多个亚型转染到同一宿主细胞系中时，目标受体呈阳性染色，而

将某一给定受体的不同亚型导入同一宿主细胞系，而它并不在

4. 针对 GPCR 不同表位（如 N 端、胞内环和 C 端）的多种抗体在

免疫组化或免疫印迹中显示出非常相似的染色模式（Bradbury and Plückthun 2015）。

抗体质量问题及其对生物学研究可重复性的影响，

抗体质量问题及其对生物学研究可重复性的影响

似乎相当宽泛。

2008 年的一份报告指出，在约 5,000 种商业抗体中，不到一半在其指定靶点上表现出所宣称的选择性。此外，一些生产商能持续提供质量良好的抗体，而另一些则不能 (Berglund et al. 2008)。有人提出，“如果所有抗体都以其序列加以定义并以重组方式制备，那么全世界的研究人员将能够在相同条件下使用相同的结合试剂。”为执行这一策略，需要两个步骤。第一步是获得广泛使用的杂交瘤制备单克隆抗体的序列。事实上，有人建议应将多克隆抗体完全逐步淘汰出研究领域。第二步是研究界应转向能够直接产生易于测序和表达的重组结合试剂的方法 (Bradbury and Plückthun 2015)。这一提议在短期内的可行性似乎存在挑战。

总之，虽然抗体被广泛用作辅助靶点验证的化学工具，但如果未对其充分表征，它们仍存在可能导致可重复性问题的问题。

#sec("11", [结语])

在过去十年中，生命科学领域取得了重大进展。若没有日益精细复杂的认识以及对更丰富的化学模态中高质量探针化合物设计的帮助，这是无法实现的。反过来，改进的工具又使人们能够提出新的问题以检验新的假设，从而加深对基础生物学和病理生理学的理解，这是发现治疗疾病的新疗法过程中的关键一步。化学是疾病治疗解决方案的一部分（并非双关语）。对化学更好的理解会带来更好的药物。

药物发现项目需要社会作出重大投入。科学家倾注数十年的努力与牺牲。投资者承担数十亿美元的风险。患者在等待，理应得到我们所有寻求新缓解药物以减轻其痛苦之人的最符合伦理的行为。正确的前进道路是开展高质量且严谨的科学研究。

#sec-plain([参考文献])

#refs-list(([Apicella MA (2008) In: DeLeo FR, Otto M (eds) Bacterial pathogenesis: methods and protocols. Humana Press, pp 3–13], [Berglund L, Bjorling E, Oksvold P, Fagerberg L, Asplund A, Szigyarto CA, Persson A, Ottosson J, Wernerus H, Nilsson P, Lundberg E, Sivertsson A, Navani S, Wester K, Kampf C, Hober S, Ponten F, Uhlen M (2008) A genecentric human protein atlas for expression profiles based on antibodies. Mol Cell Proteomics 7:2019–2027. https://doi.org/10.1074/mcp.R800013-MCP200], [Blagg J, Workman P (2017) Choose and use your chemical probe wisely to explore cancer biology. Cancer Cell 32:268–270. https://doi.org/10.1016/j.ccell.2017.07.010], [Blanco M-J, La D, Coughlin Q, Newman CA, Griffin AM, Harrison BL, Salituro FG (2018) Breakthroughs in neuroactive steroid drug discovery. Bioorg Med Chem Lett 28:61–70], [Bradbury A, Plückthun A (2015) Reproducibility: standardize antibodies used in research. Nature 518:27–29. https://doi.org/10.1038/518027a], [Briske-Anderson MJ, Finley JW, Newman SM (1997) The influence of culture time and passage number on the morphological and physiological development of Caco-2 cells. Proc Soc Exp Biol Med 214:248–257], [Bunnage ME, Chekler EL, Jones LH (2013) Target validation using chemical probes. Nat Chem Biol 9:195–199. https://doi.org/10.1038/nchembio.1197], [Chatterjee R (2007) Cell biology. Cases of mistaken identity. Science 315:928–931. https://doi.org/10.1126/science.315.5814.928], [Christopoulos A, Kenakin T (2002) G protein-coupled receptor allosterism and complexing. Pharmacol Rev 54:323–374], [Churcher I (2017) Protac-induced protein degradation in drug discovery: breaking the rules or just making new ones? J Med Chem 61:444–452], [Cohen P (2009) Guidelines for the effective use of chemical inhibitors of protein function to understand their roles in cell regulation. Biochem J 425:53–54. https://doi.org/10.1042/bj20091428], [Congdon EE, Gu J, Sait HB, Sigurdsson EM (2013) Antibody uptake into neurons occurs primarily via clathrin-dependent Fcgamma receptor endocytosis and is a prerequisite for acute tau protein clearance. J Biol Chem 288:35452–35465. https://doi.org/10.1074/jbc.M113.491001], [Darveau RP, Hancock R (1983) Procedure for isolation of bacterial lipopolysaccharides from both smooth and rough Pseudomonas aeruginosa and Salmonella typhimurium strains. J Bacteriol 155:831–838], [Doan TL, Pollastri M, Walters MA, Georg GI (2011) In: Annual reports in medicinal chemistry, vol 46. Elsevier, pp 385–401], [Doller D (2017) Allosterism in drug discovery, RSC drug discovery series no. 56. Royal Society of Chemistry, Cambridge], [Drexler HG, Uphoff CC (2002) Mycoplasma contamination of cell cultures: incidence, sources, effects, detection, elimination, prevention. Cytotechnology 39:75–90. https://doi.org/10.1023/A:1022913015916], [Drexler HG, Uphoff CC, Dirks WG, MacLeod RA (2002) Mix-ups and mycoplasma: the enemies within. Leuk Res 26:329–333], [Esquenet M, Swinnen JV, Heyns W, Verhoeven G (1997) LNCaP prostatic adenocarcinoma cells derived from low and high passage numbers display divergent responses not only to androgens but also to retinoids. J Steroid Biochem Mol Biol 62:391–399], [Evans HM, Bowman FB, Winternitz M (1914) An experimental study of the histogenesis of the miliary tubercle in vitally stained rabbits. J Exp Med 19:283–302], [Festing MF (2014) Evidence should trump intuition by preferring inbred strains to outbred stocks in preclinical research. ILAR J 55:399–404. https://doi.org/10.1093/ilar/ilu036], [Finnema SJ, Scheinin M, Shahid M, Lehto J, Borroni E, Bang-Andersen B, Sallinen J, Wong E, Farde L, Halldin C, Grimwood S (2015) Application of cross-species PET imaging to assess neurotransmitter release in brain. Psychopharmacology 232:4129–4157. https://doi.org/10.1007/s00213-015-3938-6], [Freet CS, Arndt A, Grigson PS (2013a) Compared with DBA/2J mice, C57BL/6J mice demonstrate greater preference for saccharin and less avoidance of a cocaine-paired saccharin cue. Behav Neurosci 127:474–484. https://doi.org/10.1037/a0032402], [Freet CS, Wheeler RA, Leuenberger E, Mosblech NA, Grigson PS (2013b) Fischer rats are more sensitive than Lewis rats to the suppressive effects of morphine and the aversive kappa-opioid agonist spiradoline. Behav Neurosci 127:763–770. https://doi.org/10.1037/a0033943], [Gregory KJ, Malosh C, Turlington M, Morrison R, Vinson P, Daniels JS, Jones C, Niswender CM, Conn PJ, Lindsley CW, Stauffer SR (2010) Probe reports from the NIH Molecular Libraries Program. National Center for Biotechnology Information], [Hestehave S, Abelson KSP, Bronnum Pedersen T, Munro G (2019) The analgesic efficacy of morphine varies with rat strain and experimental pain model: implications for target validation efforts in pain drug discovery. Eur J Pain 23(3):539–554. https://doi.org/10.1002/ejp.1327], [Hopkins A, Groom C (2003) Small molecule—protein interactions. Springer, pp 11–17], [Hutzler JM, Cerny MA, Yang YS, Asher C, Wong D, Frederick K, Gilpin K (2014) Cynomolgus monkey as a surrogate for human aldehyde oxidase metabolism of the EGFR inhibitor BIBX1382. Drug Metab Dispos 42:1751–1760. https://doi.org/10.1124/dmd.114.059030], [Jacobson KA, Muller CE (2016) Medicinal chemistry of adenosine, P2Y and P2X receptors. Neuropharmacology 104:31–49. https://doi.org/10.1016/j.neuropharm.2015.12.001], [Jensen KG, Jacobsen AM, Bundgaard C, Nilausen DO, Thale Z, Chandrasena G, Jorgensen M (2017) Lack of exposure in a first-in-man study due to aldehyde oxidase metabolism: investigated by use of 14C-microdose, humanized mice, monkey pharmacokinetics, and in vitro methods. Drug Metab Dispos 45:68–75. https://doi.org/10.1124/dmd.116.072793], [Johnson K, Perry M (1976) Improved techniques for the preparation of bacterial lipopolysaccharides. Can J Microbiol 22:29–34], [Jonsson F, Daeron M (2012) Mast cells and company. Front Immunol 3:16. https://doi.org/10.3389/fimmu.2012.00016], [Joshi EM, Need A, Schaus J, Chen Z, Benesh D, Mitch C, Morton S, Raub TJ, Phebus L, Barth V (2014) Efficiency gains in tracer identification for nuclear imaging: can in vivo LC-MS/MS evaluation of small molecules screen for successful PET tracers? ACS Chem Neurosci 5:1154–1163. https://doi.org/10.1021/cn500073j], [Kagemann G, Henrich B, Kuhn M, Kleinert H, Schnorr O (2005) Impact of mycoplasma hyorhinis infection on L-arginine metabolism: differential regulation of the human and murine iNOS gene. Biol Chem 386:1055–1063. https://doi.org/10.1515/bc.2005.121], [Lawrence B, Bashiri H, Dehghani H (2010) Cross comparison of rapid mycoplasma detection platforms. Biologicals 38:218–223. https://doi.org/10.1016/j.biologicals.2009.11.002], [Lee A, Budac D, Charych E, Bisulco S, Zhou H, Moller T, Campbell B (2013) Control standard endotoxin as a potential tool to reduce the variability observed with lipopolysaccharide. Brain Behav Immun 32:e27], [Leurquin-Sterk G, Celen S, Van Laere K, Koole M, Bormans G, Langlois X, Van Hecken A, Te Riele P, Alcazar J, Verbruggen A, de Hoon J, Andres JI, Schmidt ME (2017) What we observe in vivo is not always what we see in vitro: development and validation of 11C-JNJ-42491293, a novel Radioligand for mGluR2. J Nucl Med 58:110–116. https://doi.org/10.2967/jnumed.116.176628], [Lincoln CK, Gabridge MG (1998) Cell culture contamination: sources, consequences, prevention, and elimination. Methods Cell Biol 57:49–65], [MacLeod RA, Dirks WG, Reid YA, Hay RJ, Drexler HG (1997) Identity of original and late passage Dami megakaryocytes with HEL erythroleukemia cells shown by combined cytogenetics and DNA fingerprinting. Leukemia 11:2032–2038], [MacLeod RA, Dirks WG, Matsuo Y, Kaufmann M, Milch H, Drexler HG (1999) Widespread intraspecies cross-contamination of human tumor cell lines arising at source. Int J Cancer 83:555–563], [Mallery DL, McEwan WA, Bidgood SR, Towers GJ, Johnson CM, James LC (2010) Antibodies mediate intracellular immunity through tripartite motif-containing 21 (TRIM21). Proc Natl Acad Sci U S A 107:19985–19990. https://doi.org/10.1073/pnas.1014074107], [Markovic O, Markovic N (1998) Cell cross-contamination in cell cultures: the silent and neglected danger. In Vitro Cell Dev Biol Anim 34:1–8. https://doi.org/10.1007/s11626-998-0040-y], [Masters JR (2000) Human cancer cell lines: fact and fantasy. Nat Rev Mol Cell Biol 1:233–236. https://doi.org/10.1038/35043102], [Mayes PA, Hance KW, Hoos A (2018) The promise and challenges of immune agonist antibody development in cancer. Nat Rev Drug Discov 17:509–527. https://doi.org/10.1038/nrd.2018.75], [Michel MC, Seifert R (2015) Selectivity of pharmacological tools: implications for use in cell physiology. A review in the theme: cell signaling: proteins, pathways and mechanisms. Am J Physiol Cell Physiol 308:C505–C520. https://doi.org/10.1152/ajpcell.00389.2014], [Michel MC, Wieland T, Tsujimoto G (2009) Springer], [Moran AP (2001) In: Mobley HLT, Mendz GL, Hazell SL (eds) Helicobacter pylori: physiology and genetics. ASM Press], [Nelson-Rees WA, Flandermeyer RR, Hawthorne PK (1974) Banded marker chromosomes as indicators of intraspecies cellular contamination. Science 184:1093–1096], [Nelson-Rees WA, Daniels DW, Flandermeyer RR (1981) Cross-contamination of cells in culture. Science 212:446–452], [Platzer K, Yuan H, Schutz H, Winschel A, Chen W, Hu C, Kusumoto H, Heyne HO, Helbig KL, Tang S, Willing MC, Tinkle BT, Adams DJ, Depienne C, Keren B, Mignot C, Frengen E, Stromme P, Biskup S, Docker D, Strom TM, Mefford HC, Myers CT, Muir AM, LaCroix A, Sadleir L, Scheffer IE, Brilstra E, van Haelst MM, van der Smagt JJ, Bok LA, Moller RS, Jensen UB, Millichap JJ, Berg AT, Goldberg EM, De Bie I, Fox S, Major P, Jones JR, Zackai EH, Abou Jamra R, Rolfs A, Leventer RJ, Lawson JA, Roscioli T, Jansen FE, Ranza E, Korff CM, Lehesjoki AE, Courage C, Linnankivi T, Smith DR, Stanley C, Mintz M, McKnight D, Decker A, Tan WH, Tarnopolsky MA, Brady LI, Wolff M, Dondit L, Pedro HF, Parisotto SE, Jones KL, Patel AD, Franz DN, Vanzo R, Marco E, Ranells JD, Di Donato N, Dobyns WB, Laube B, Traynelis SF, Lemke JR (2017) GRIN2B encephalopathy: novel findings on phenotype, variant clustering, functional consequences and treatment aspects. J Med Genet 54:460–470. https://doi.org/10.1136/jmedgenet-2016-104509], [Ray A, Redhead K, Selkirk S, Poole S (1991) Variability in LPS composition, antigenicity and reactogenicity of phase variants of Bordetella pertussis. FEMS Microbiol Lett 79:211–218], [Remus JL, Dantzer R (2016) Inflammation models of depression in rodents: relevance to psychotropic drug discovery. Int J Neuropsychopharmacol 19:pyw028. https://doi.org/10.1093/ijnp/pyw028], [Rideout HJ (2017) Neuronal death signaling pathways triggered by mutant LRRK2. Biochem Soc Trans 45:123–129. https://doi.org/10.1042/bst20160256], [Sankaranarayanan S, Barten DM, Vana L, Devidze N, Yang L, Cadelina G, Hoque N, DeCarr L, Keenan S, Lin A, Cao Y, Snyder B, Zhang B, Nitla M, Hirschfeld G, Barrezueta N, Polson C, Wes P, Rangan VS, Cacace A, Albright CF, Meredith J Jr, Trojanowski JQ, Lee VM, Brunden KR, Ahlijanian M (2015) Passive immunization with phospho-tau antibodies reduces tau pathology and functional deficits in two distinct mouse tauopathy models. PloS One 10: e0125614. https://doi.org/10.1371/journal.pone.0125614], [Saunders NR, Dziegielewska KM, Møllgård K, Habgood MD (2015) Markers for blood-brain barrier integrity: how appropriate is Evans blue in the twenty-first century and what are the alternatives? Front Neurosci 9:385], [Smyth LA, Collins I (2009) Measuring and interpreting the selectivity of protein kinase inhibitors. J Chem Biol 2:131–151. https://doi.org/10.1007/s12154-009-0023-9], [Specht CG, Schoepfer R (2001) Deletion of the alpha-synuclein locus in a subpopulation of C57BL/6J inbred mice. BMC Neurosci 2:11–11. https://doi.org/10.1186/1471-2202-2-11], [Tarrant J, Hodgetts K, Chenard B, Krause J, Doller D (2017) The discovery of the MCH-1 receptor antagonist NGD-4715 for the potential treatment of obesity. Compr Med Chem III:488–515. https://doi.org/10.1016/B978-0-12-409547-2.13785-0], [The National Academies of Sciences, Engineering, and Medicine (2017) Fostering integrity in research. National Academies Press], [Van de Bittner GC, Ricq EL, Hooker JM (2014) A philosophy for CNS radiotracer design. Acc Chem Res 47:3127–3134. https://doi.org/10.1021/ar500233s], [Watson C, Jenkinson S, Kazmierski W, Kenakin T (2005) The CCR5 receptor-based mechanism of action of 873140, a potent allosteric noncompetitive HIV entry inhibitor. Mol Pharmacol 67:1268–1282. https://doi.org/10.1124/mol.104.008565], [Weinstein JR, Swarts S, Bishop C, Hanisch U-K, Möller T (2008) Lipopolysaccharide is a frequent and significant contaminant in microglia-activating factors. Glia 56:16–26. https://doi.org/10.1002/glia.20585], [Wenger SL, Senft JR, Sargent LM, Bamezai R, Bairwa N, Grant SG (2004) Comparison of established cell lines at different passages by karyotype and comparative genomic hybridization. Biosci Rep 24:631–639. https://doi.org/10.1007/s10540-005-2797-5], [Wes PD, Sayed FA, Bard F, Gan L (2016) Targeting microglia for the treatment of Alzheimer’s Disease. Glia 64:1710–1732. https://doi.org/10.1002/glia.22988], [Witting A, Moller T (2011) Microglia cell culture: a primer for the novice. Methods Mol Biol 758:49–66. https://doi.org/10.1007/978-1-61779-170-3\_4], [Workman P (2003) Overview: translating Hsp90 biology into Hsp90 drugs. Curr Cancer Drug Targets 3:297–300], [Yanamandra K, Kfoury N, Jiang H, Mahan TE, Ma S, Maloney SE, Wozniak DF, Diamond MI, Holtzman DM (2013) Anti-tau antibodies that block tau aggregate seeding in vitro markedly decrease pathology and improve cognition in vivo. Neuron 80:402–414. https://doi.org/10.1016/j.neuron.2013.07.046], [Yu H, Cook TJ, Sinko PJ (1997) Evidence for diminished functional expression of intestinal transporters in Caco-2 cell monolayers at high passages. Pharm Res 14:757–762], [Zhang L, Villalobos A, Beck EM, Bocan T, Chappie TA, Chen L, Grimwood S, Heck SD, Helal CJ, Hou X, Humphrey JM, Lu J, Skaddan MB, McCarthy TJ, Verhoest PR, Wager TT, Zasadny K (2013) Design and selection parameters to accelerate the discovery of novel central nervous system positron emission tomography (PET) ligands and their application in the development of a novel phosphodiesterase 2A PET ligand. J Med Chem 56:4568–4579. https://doi.org/10.1021/jm400312y],))

#oa-note()
