#import "../template.typ": *

= 第 12 章　前瞻性评估的方法学挑战
#chapmeta([Felipe Cerdas, Joris Baars, Abdur-Rahman Ali, Nicolas von Drachenfels], [可持续制造与生命周期工程教研室，机床与生产技术研究所（IWF），布伦瑞克工业大学，德国布伦瑞克；Fraunhofer 表面工程与薄膜研究所（IST），德国不伦瑞克；不伦瑞克电池实验室工厂（BLB），布伦瑞克工业大学，德国不伦瑞克], [生命周期评价；锂离子电池；规模化；不确定性；清单数据])


== 12.1 引言

环境与社会影响评估最初是从环境核算的角度发展起来的，用于回顾性地识别现有或过去技术的影响与热点 \[33\]。随着这些评估方法越来越多地被用作工程工具，人们需要能够引导创新走向可持续发展的替代性评估方法。对于处于开发过程早期阶段的新兴技术而言，情况尤其如此 \[2\]。新兴技术既包括尚未上市的创新产品与工艺（如新型电池技术），也包括对市场上已有产品和技术的新的改进 \[4\]。为了评估这些技术的影响，必须对未来市场或未来生产技术进行预测，并考虑经济、环境和社会条件随时间的变化 \[18\]。

前瞻性评估是一种面向未来的方法，可用于评估新兴技术以及预计未来将发生重大变化的成熟技术的环境、经济和社会影响 \[6\]。前瞻性评估有时也被称为事前评估、面向未来的评估、早期评估、预判性评估、探索性评估或基于情景的评估，但这些方法的定义，以及它们究竟指同一种方法还是同一方法的细微变体，在文献中的表述并不一致 \[4, 6, 9\]。在本节中，前瞻性评估的定义为：在考虑可能影响该技术、其社会条件及其环境相关物质流的社会、技术、经济和政策发展的基础上，对未来某一时间点进行的系统性评估 \[2, 18, 48\]。

前瞻性评估的一个关键优势在于，可以在开发过程的早期阶段主动做出决策，以最大限度地减少甚至防止被评估技术未来潜在的环境、经济和社会负面影响 \[22, 31, 50\]。与回顾性评估一样，前瞻性评估也为决策者（包括技术开发者、政策制定者和制造商）提供指导。前瞻性评估的结果可根据研究的目标与范围以多种方式加以利用。例如，评估结果可以告知技术开发者在开发早期即可实施的有价值的改进，支持利益相关方识别能够推动进一步研究与技术发展的投资机会，向政策制定者提供基于所评估政策实施情景的建议，并引导制造商选择被认为相对更具可持续性的技术应用方向 \[7, 9\]。因此，在该技术以更大生产规模实施之前，其未来潜力与未来挑战就已得到界定 \[50\]。

因此，前瞻性评估对于评估尚未进入市场、仍处于开发阶段的新兴电池技术具有重要价值。通过在早期阶段对这些技术进行评估，可以更容易地实施缓解措施，并在生产技术放大至工业化生产的过程中对其施加影响。目前，尚不存在针对新兴电池技术或其他技术开展前瞻性评估的标准方法。这给在决策情境中使用评估结果带来了挑战 \[4, 17\]。尽管回顾性评估也存在类似的挑战，但 Hetherington 等人认为，前瞻性评估的挑战更为突出，原因在于必须在技术开发时间框架内应用评估结果，具有很强的时间敏感性 \[19\]。这些挑战主要涉及数据可得性、放大问题、不确定性以及结果的可比性 \[19\]。

本节重点讨论将前瞻性评估应用于新兴电池技术所面临的挑战。在以下各节中，将定义并讨论前瞻性评估的四个关键挑战，包括数据可得性与质量（第 12.2 节）、放大问题（第 12.3 节）、不确定性管理（第 12.4 节）以及可比性（第 12.5 节）。第 12.6 节最后对新兴电池技术前瞻性评估的研究与发展进行展望。

== 12.2 数据可得性与质量

数据可得性有限，且质量往往低于满足前瞻性评估目标所需的水平 \[9\]。一手数据（即实测原始数据）通常稀缺且/或涉及保密。虽然这对回顾性 LCA 而言也是已知的挑战，但前瞻性评估的关键区别在于，数据根本尚未获得，或仅基于实验室规模 \[33\]。在这一规模下，物料投入和能耗数据难以收集，因为生产条件尚未优化，且生产工艺本身的可行性仍在研究之中。实验室规模的测量通常导致能耗不能代表更大规模的生产条件，而物料消耗则因投入量大和产品收率低而失真 \[11, 15\]。

因此，数据的可得性与质量在很大程度上取决于被评估技术的技术成熟度（TRL）和制造成熟度（MRL）。TRL 表示从 1（概念开发）到 9（小规模生产）的等级，反映技术的成熟度和功能就绪程度；而 MRL 表示技术组件与子系统的制造成熟度等级 \[15\]。对于新兴技术，TRL 通常介于 2（概念可行）到 5（经实验室规模生产验证）之间，对应的 MRL 介于 2（已确定新的制造概念）到 5（已模拟原型生产）之间 \[31\]。Gavankar 等人发现，随着技术和制造成熟度等级的提高，单位产出的环境负担很可能显著降低 \[15\]。

在电池技术方面，Greenwood 等人 \[16\] 批评 TRL 过于笼统，难以一致地应用于电池。他们借鉴 TRL、MRL 及其他成熟度等级，开发了电池组件成熟度等级（BC-RL）框架。在 BC-RL 中，根据技术能够利用现有生产和电芯装配工艺的程度定义了三种技术类型，并划分了九个阶段，从实验室生产（阶段 1）到商业化（阶段 9）。

如表 12.1 所示，在每个 BC-RL 阶段，可以使用不同的数据来源对电池组件和电芯进行评估。例如，在理论概念开发阶段，数据可得性不足以开展完整的 LCA。在这种情况下，简化 LCA 方法（例如忽略部分上游或下游工艺、混合使用定性与定量数据等）更为适用，可用于筛选目的 \[3, 12\]。类似地，在第 3 阶段，可利用实验室生产的纽扣电池原型来建立新技术的简化 LCA。然而，使用简化 LCA 时，新兴技术会带来复杂的挑战，所有利益相关方都应理解这些挑战，以便做出有效的开发决策 \[19\]。例如，产品的功能可能尚未明确界定（如纳米材料），系统在放大时会发生改变——缺乏对其在更大规模下如何运行的了解，加工阶段可能未完全确定，副产物的用途不明确，且报废处理方式未知。因此，需要采用其他技术手段（如替代物、工艺模拟）来填补数据空白，并在生产规模环境下评估该技术（将在第 12.3 节进一步讨论）。

#tabcap("12.1")[Greenwood 等人\[16\]提出的电池组件就绪度等级，以及电池组件和单体电池评价示例]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (12.74fr, 17.56fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[电池组件就绪度等级]]], table.cell(fill: luma(236))[#align(center)[#strong[评价示例]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[1. 理论概念开发]]],
  [电池用纳米材料的环境筛查\[13\]],
  table.cell(fill: luma(236))[#align(center)[#strong[2. 基本组件特性测定]]],
  [虚构双石墨单体电池的材料成本估算\[37\]],
  table.cell(fill: luma(236))[#align(center)[#strong[3. 小规格全电池的电化学特性测定——系统级概念验证]]],
  [基于硫化物固态电解质实验室规模扣式电池的 LCA \[55\]],
  table.cell(fill: luma(236))[#align(center)[#strong[4. 商业规模单体电池的电化学特性测定——系统级原型]]],
  [基于实验室制备的 Sn#sub[0.9]Mn#sub[0.1O2]负极软包电池为遥控车辆供电的 LCA \[5\]],
  table.cell(fill: luma(236))[#align(center)[#strong[5. 可规模化组件生产的概念验证开发]]],
  [结合中试和实验室规模数据，预测电池级硫酸钴加工的环境影响\[38\]],
  table.cell(fill: luma(236))[#align(center)[#strong[6. 工业规模组件生产工艺开发]]],
  [基于工艺建模估算 LiPF₆ 的工业生产成本和能耗\[43\]],
  table.cell(fill: luma(236))[#align(center)[#strong[7. 可规模化单体电池生产的概念验证开发]]],
  [基于中试生产线单体电池的 LCA \[11\]],
  table.cell(fill: luma(236))[#align(center)[#strong[8. 工业规模单体电池生产工艺开发]]],
  [基于计算得出的 7 GWh 单体电池生产线从厂门到厂门的 GHG 排放\[10\]],
  table.cell(fill: luma(236))[#align(center)[#strong[9. 建立组件和单体电池生产商业化工厂]]],
  [对现有 30 GWh 工厂生产的汽车用锂离子电池包进行自上而下的 LCA \[42\]]
)
]

对于前瞻性评估而言，背景数据同样具有重要意义 \[8, 17, 35\]。前景数据是与被评估技术相关的数据，包括其相关组件和工艺；而背景数据则指被评估技术上游和下游更远处的工艺数据。例如，电力结构的背景变化会影响电动汽车和电池技术的未来影响 \[30, 35, 54\]。因此，评估所用的背景数据中也必须纳入电力结构的变化，以便更准确地捕捉纯电动汽车的未来影响 \[8\]。

可获得的数据及其质量决定了研究结果在多大程度上可用于对比性论断或热点评估 \[56\]。研究目标必须透明，并与数据质量相适应。此外，还必须同时考虑质量水平与评估所需的时间，以及获得结果的时间安排，以便有效地影响设计与开发阶段。

== 12.3 放大问题与建模选择

在前瞻性评估中还需做出额外的建模选择，以确定新兴产品系统的预期影响，包括定义功能单位、系统边界、分配方法和放大系数。这些挑战并非前瞻性评估所独有，但由于数据缺口以及诸多未知因素（例如产品系统未来的应用方式以及生产工艺将如何在更大规模上实施），这些挑战在前瞻性评估中变得更为突出 \[19\]。

依赖实验室规模数据开展前瞻性生命周期评价（LCA）是一项重大挑战，因为这需要对前端清单数据进行放大。在典型的放大过程中，首先在实验室对工艺进行优化，随后经过若干步骤对技术进行放大，最后才建造大型设施 \[45\]。这包括对实验室规模工艺的初步验证并建造微型装置，随后建造中试装置以验证工艺，最终模拟工业规模生产。由于实际放大过程耗时较长，前瞻性评估采用各种数据外推技术来预测技术未来在工业规模上的实施 \[47\]。对于新兴电池而言，产品放大有多种方法，此处定义的规模分别处于电极、单体电池或电池包层面。

=== 12.3.1 产品层面（单体电池与电池包）的放大

产品层面的放大包括确定产品材料组成的任务，其他物质流和能量流均与之相关联。对于在现有技术基础上进行的渐进式创新（例如电极厚度增加），需要对已有的单体电池设计进行调整。性能-质量模型是计算单体电池设计变化对材料组成影响的最常用工具。这类模型通常基于电子表格，可用于多种不同的电池化学体系和电池格式，因为它们常用于成本评估中。传统锂离子技术领域的著名例子包括 BatPaC 模型 \[32\]、CellEst 模型 \[52\] 以及 Schünemann 开发的质量模型 \[39\]。

针对电池新技术的前瞻性评估通常基于实验室制造的用于实验目的的原型电池（例如纽扣电池或小型软包电池）。然而，实验室规模制造的原型电池并不总能与工业用电池相比较 \[27\]，以其作为评估基础可能导致影响的低估或高估。例如，实验室制造的固态电池通常含有相对较厚的固体电解质（固态聚合物和复合聚合物通常为 80–200 μm，无机电解质可达 1 mm），但需将其减薄至 25 μm 以下才能实现高能量密度 \[58\]。Zhang 等人 \[55\] 的研究表明，实验室制造的纽扣电池中这种较厚的无机固体电解质（1 mm）占总制造能耗的 97.1%，其全球变暖潜势影响约为传统锂离子电池的两倍。

在对新技术的前瞻性评估中，可采用不同方法将新型电池技术从实验室规模或理论概念电池进行放大。这些方法包括使用基于基本计算的实验室制造电池、经过改造的电子表格类模型以及更先进的电化学模型。第一种方法使用基本（线性）计算来估计实验室制造的原型电池未来可能的放大情况。例如，Zhang 等人 \[55\] 将纽扣电池中使用的 1 mm 厚固体电解质线性缩减至 20 μm 厚度，以量化其环境效益。类似地，Wolff 等人 \[53\] 使用一组线性方程将实验室制造的锂硫纽扣电池放大，以代表一个 50 kWh 的车用电池。虽然这种简单的放大对近似估算有用，但通常会忽略电池的技术复杂性。为纳入这种技术复杂性，需要使用更先进的模型来模拟特定的单体电池设计，并将其作为清单数据的输入。由于不同电池类型在结构上的相似性，现有的基于电子表格的模型可以改造用于新的电池化学体系。例如，Peters 等人 \[34\] 使用改进的 BatPaC 模型，基于不同钠离子活性材料的电化学参数，获得了不同钠离子电池类型的清单数据及相关生命周期环境影响。

上述两类模型对于建立原材料、生产和生命周期末端阶段的生命周期清单（LCI）十分重要。对于 LCA 所预期的整体性分析而言，还需要理解电池的使用阶段。这项任务需要更先进的电化学模型来理解电池的老化机制及其在整个生命周期内的性能。电化学模型已与 LCA 相耦合，以更系统地评估电池设计参数（如电极厚度、孔隙率和环境温度）以及运行工况对锂离子电池能量密度、生命周期及相关环境影响的效应 \[24, 25\]。这种详细电化学模型与 LCA 或成本评估等系统分析模型之间的耦合只是近期才被提出，目前尚未被广泛采用或普及。

=== 12.3.2 单元过程层面的放大

在生产生命周期阶段的背景下，单元过程层面的放大方法可定义为：预测目前处于较低 MRL 的新工艺在更高 MRL 下如何运行的程序 \[47\]。这一放大过程的目标是生成该单元过程的潜在物质流和能量流，以及潜在的排放流和废物流。根据 Parvatker 和 Eckelman \[33\] 以及 van der Giesen 等人 \[48\] 的研究，可以确定一系列通用的 LCI 生成方法（见图 12.1）。方法的选择在很大程度上取决于评估可用的数据和时间以及被评估技术的 MRL。将较低 TRL 和 MRL 的数据放大至商业规模也会影响结果的准确性并引入不确定性（将在第 12.4 节中更详细地讨论）。

#figimg("12.1", [在不确定性、准确性、数据可得性和制造就绪度（MRL）方面生成生命周期清单数据的方法。（改编自 van der Giesen 等人 \[48\] 以及 Parvatker 和 Eckelman \[33\]）], "/figures/fig12.1.png", width: 16.2cm)

当无法直接从商业化工厂或 LCI 数据库获取清单数据时，首选的 LCI 生成方法是过程模拟。过程模拟是指使用过程模拟软件（如 Aspen Plus、CHEMCAD 或 HSC Sim）建立的稳态和动态模拟模型，在化学工程与过程工程中常用于分析、设计和改进生产工艺。由于此类模型通常需要详细的工艺运行参数，因此工艺的制造就绪度必须相对较高。其次是过程模拟之后的手工计算方法 \[47\]，包括高级工艺计算、基本工艺计算以及基于化学计量关系的计算。与基本工艺计算不同，高级工艺计算包含更多细节，例如生产规模、设备效率、设备尺寸以及生产工艺中所用每台设备的能耗需求计算 \[33\]。在最低的 MRL 层级，可使用基于分子结构的模型和替代物来生成工艺清单数据。基于分子结构的模型尚未被广泛应用于清单数据的生成。

在所介绍的方法中，过程计算主要用于生产生命周期阶段的规模化计算。在许多情况下，可以借助生产工程知识预判工艺设计。如果生产过程与现有过程相似，量纲分析便是缩放 LCI 的有效工具 \[57\]。这尤其适用于化学生产系统，因为针对这类系统已经开发出若干基于过程计算的规模放大框架 \[36, 40\]。然而，电池生产工艺链包含过程工程、制造和电气过程，因此移用这些规模放大框架还会面临额外挑战。将 LCI 从实验室或中试规模扩展至大规模生产时，以下因素描述了低 MRL 下的情形 \[11\]：

考虑这些因素后，单元过程的规模放大需要纳入生产系统视角。在电池生产单元系统中，干燥室对能源需求起着关键作用。干燥室的建模方法日益精确，同时也日趋复杂 \[1, 49\]。规模放大时，采用与干燥室面积相关的关键参数可能是可行的，例如 Vogt 等人所述的参数 \[49\]。根据干燥室所在位置，能源需求通常在 0.85–0.975 kWh h⁻¹ m⁻² 和 0.05–0.7 kg CO₂-eq h⁻¹ m⁻² 范围内。

所介绍的 LCI 生成和规模化方法可应用于大多数生命周期阶段。然而，电池使用阶段需要采用不同的规模化方法，例如上一小节介绍的电化学模型。此外，还可应用学习率或经验曲线来估算技术性能参数的未来发展 \[44\]。虽然这些方法已用于技术经济评估，但利用学习率为前景系统生成 LCI 数据还是一个相对较新的概念。

== 12.4 不确定性管理

由于缺乏可用于评估的实证数据，新兴技术的前瞻性 LCA 被认为是 LCA 领域的一项挑战。这意味着必须对未来发展作出假设。实证数据的缺失，加上所评估未来情景存在高度不确定性，可能导致不同前瞻性 LCA 研究的结果存在不确定性 \[48\]。这会使决策者难以有效利用评估结果。鉴于这些挑战，不确定性管理成为新兴技术前瞻性 LCA 中至关重要的一环。

为应对这些挑战，必须采用稳健且透明的方法管理新兴技术前瞻性 LCA 中的不确定性，以确保评估结果可靠，并使决策者能够对结果抱有信心。针对前瞻性 LCA 的不确定性管理，人们已提出多种方法，包括敏感性分析、情景分析和 Monte Carlo 模拟 \[45\]。这些方法可用于识别结果中的主要不确定性来源，并评估其对评估结果的影响。此外，不确定性有多种类型，包括参数不确定性、情景不确定性和模型不确定性 \[23\]。本节重点讨论前瞻性 LCA 中最常见的参数不确定性和情景不确定性。

参数不确定性是指 LCA 研究所用输入数据的变异性和不可靠性 \[29\]。使用 LCA 评估的各类产品都存在这种不确定性，但在新兴技术中尤为突出。输入数据可能因信息缺乏或所收集数据存在变异而具有不确定性。多种因素会造成输入数据的变异，其中最常见的来源包括数据收集、数据质量、模型不确定性和测量不确定性。例如，能源消耗、排放或材料使用数据可能受到测量误差、生产过程变异或市场能源结构变化的影响。为处理参数不确定性，LCA 从业者通常采用敏感性分析，考察输入参数变化对 LCA 总体结果的影响。Monte Carlo 方法也是处理参数不确定性的常用方法：它利用概率分布对输入数据建模，并进行多次模拟以考虑变异性。

LCA 情景中的不确定性源自建模过程中的选择，例如目标与范围阶段所作的假设或规模放大计算 \[45\]。这种不确定性在新兴技术的前瞻性 LCA 中尤为常见，因为相关信息有限，且技术未来发展存在高度不确定性 \[23\]。例如，对背景数据集中的电网发展作出假设时，选择不同的假设可能使 LCA 结果具有很大的不确定性。为降低情景不确定性，研究人员通常采用敏感性分析，探究关键假设或边界条件的变化如何影响 LCA 总体结果 \[26\]。此外，前瞻性 LCA 可用于探索极端情景（或开展预期性 LCA），也可用于评估不同边界条件下结果的稳健性 \[51\]。

已有多项研究致力于处理前瞻性 LCA 中的不确定性，包括 Cooper 和 Gutowski 提出的概率分布选择方法 \[7\]、Lacirignola 等人用于检验全局敏感性分析结果稳健性的程序 \[23\]、Marini 和 Blanc 利用 Sobol 指数识别不确定性贡献参数的方法 \[26\]、Ravikumar 等人检验 LCA 结果显著差异的统计方法（Ravikumar et. al. 2018），以及 Wender 等人提出的预期性 LCA \[51\]。

总之，不确定性管理是新兴技术前瞻性 LCA 中至关重要的一环。采用现有方法记录 LCA 结果中的不确定性，有助于更广泛地接受这些结果。无论选择何种方法来减轻不确定性，考虑不确定性对于确保前瞻性 LCA 研究结果的可靠性和可信度都至关重要。若忽视不确定性，可能会得出不可靠且具有误导性的结果，从而难以就新兴技术的可持续性作出知情决策。

== 12.5 可比性

LCA 已成为评估新兴技术环境影响的广泛应用方法。然而，研究结果之间的可比性可能受到多种因素影响，相关因素包括 LCA 研究目的、LCA 的功能、系统边界以及指定的生命周期影响评价方法 \[45\]。

=== 12.5.1 研究目的

在前瞻性生命周期评价中，研究目的对决定结果的可比性起着关键作用。研究目的通常可分为（i）比较技术或（ii）识别热点，这两类目的主要用于回顾性评估。与回顾性评估不同，前瞻性评估需要区分不同技术就绪水平（TRL）之间的比较，例如实验室规模与工业规模生产之间的比较；也需要区分技术就绪水平相近但制造成熟度水平（MRL）不同的比较，例如实验室制备的 Li-ion 电池单体与实验室制备的固态电池单体之间的比较。评估处于不同 TRL 的技术可能是最具挑战性的任务，且往往导致比较准确性较低。为提高结果的可比性和可解释性，必须在前瞻性评估中说明技术的就绪水平和生产规模，并在研究中明确陈述 \[15\]。如第 12.2 节所述，采用各种规模放大方法也有助于比较具有不同 TRL 的技术。

LCA 研究的目的也是决定不同研究结果可比性的关键因素。例如，旨在比较产品中不同材料环境影响的研究，其系统边界会不同于旨在比较特定材料不同生产过程生命周期影响的研究。系统边界的选择会影响研究结果，因此也会影响目的不同的研究之间结果的可比性 \[6\]。

最后，LCA 研究目标还会影响功能单位，而功能单位是 LCA 方法学的关键方面。功能单位是用于比较不同技术或产品的计量单位。要使结果具有可比性，必须明确界定功能单位，并确保不同研究之间保持一致 \[46\]。

=== 12.5.2 功能性

功能单位是开展 LCA 的关键组成部分，因为它量化了产品系统的性能。界定功能单位的难点在于，新兴技术未来的功能可能尚未完全明确。处于早期阶段的系统容易发生变化，随着产品日趋成熟，还可能发展出其他功能。Hischier 等人的一项研究表明，LCA 结果差异的主要影响因素在于是否明确定义了功能单位 \[20\]。

为克服这一挑战，需要为功能单位设定范围，或考虑多个功能单位。Simon 等人提出的框架 \[41\] 纳入了实验室规模过程的功能分析，有助于界定系统功能。作者还必须认识到功能单位定义方面的问题，并研究不同功能单位的影响，以分析产品在整个生命周期中的全部功能。不过需要注意的是，界定功能单位可能颇具挑战性，尤其是在产品用途尚不明确时。由于规模放大存在不确定性，且功能可能发生变化或降低，这可能导致结果不准确。

例如，在评估电动汽车电池的环境影响时，可采用不同的功能单位，例如一个电池包或单体电池、1 kilogram of battery、1 kilowatt hour of storage capacity，或 1 kilometre driven，以评估不同情形 \[28\]。在这种情况下，基于共同的功能单位（如 1 watt hour of capacity）对 LCA 结果进行归一化，有助于比较不同新兴电池技术的评估结果。在评估中纳入多个功能单位，并分析功能单位选择的敏感性，可以更深入地了解环境表现。

=== 12.5.3 系统边界

系统边界是影响不同 LCA 研究结果可比性的关键因素。系统边界决定研究纳入生命周期的范围，其选择会显著影响研究结果。例如，系统边界较窄的研究可能未涵盖某项技术或产品相关的所有环境影响；而系统边界较宽的研究则可能纳入与该技术或产品无关的环境影响 \[6\]。

系统边界的选择也会影响结果的详细程度和准确性。例如，较窄的系统边界可能对技术中的特定过程进行详细分析，但无法充分体现该技术的总体环境影响。另一方面，较宽的系统边界可能全面呈现该技术的情况，却无法提供评估特定过程或影响所需的详细程度。因此，必须说明系统边界中各过程的纳入或排除范围。比较相似系统的研究应尽可能纳入公平比较和评估现有技术所需的过程。

=== 12.5.4 生命周期影响评价

生命周期影响评价方法的选择是影响不同 LCA 研究结果可比性的另一个关键因素。不同方法各有优缺点，方法选择会显著影响研究结果。例如，某些方法可能更适合评估新兴技术的影响，而另一些方法则可能更适合比较不同生产过程的影响 \[45\]。

在影响评价阶段，用于计算影响的方法也可能有所不同，从而导致不同结果。有些方法采用额外的区域化影响类别，而另一些方法采用全球影响类别，这可能造成结果存在显著差异。因此，有必要选择适当的方法来表征该系统的影响\[33\]。此外，为了提高与以往及未来研究的可比性，尽可能纳入更多影响类别和评价方法将有助益。

使用过时的 LCIA 方法可能导致错误结论，因为新兴技术未来可能造成现有 LCIA 类别尚未涵盖的未知影响。此外，各种影响类别有不同的特征化因子可供选择，因此建议使用不同的特征化因子开展 LCA \[20\]。

在设计早期阶段的评价中，数据往往有限，因而难以确定所有影响类别\[11\]。此外，由于缺少 LCIA 类别、LCI 数据不足，或对新影响缺乏了解，新物质可能造成的环境影响也会被忽视。因此，对新兴技术开展前瞻性 LCA 时，需要采用标准化的 LCIA 方法。

== 12.6 结论与展望

本节讨论了前瞻性评价的定义，以及如何利用其结果为技术开发者、政策制定者和制造商提供信息。本节还指出，目前尚无开展前瞻性评价的标准方法。文中识别并讨论了若干挑战，包括数据可用性、规模化问题、不确定性和可比性。这些挑战彼此紧密关联，且很大程度上与数据可用性和放大方法的选择有关，进而增加了不确定性，也使评价结果难以与现有技术进行比较。

将前瞻性评价用于电动汽车电池等新兴技术面临重大挑战，所有利益相关方都必须了解这些挑战，并确保对其进行透明报告。LCA 结果缺乏透明度，尤其是在前瞻性研究中，这就要求清晰描述并说明评价过程中所作的所有假设。前瞻性评价结果能够为识别新兴技术的环境影响提供有价值的见解，也可用于展望减缓策略。

然而，重要的是要注意，前瞻性 LCA 并不预测未来，而是探究一系列可能的情景，以界定该技术可能运行的空间。这使得新兴技术能够与现有技术进行公平比较，并有助于验证可引导技术迈向理想未来状态的设计方案。

总之，在评价新兴技术时采用前瞻性 LCA，有望为了解这些技术未来的发展提供有价值的见解。通过探究各种情景并实施系统化的不确定性管理，前瞻性 LCA 能够支持决策者引导技术迈向理想的未来状态。至关重要的是，应透明地报告这些评价结果，并确保所有利益相关方——包括技术开发者、政策制定者、行业决策者和社会公众——都能理解这些结果，从而确保其在决策中得到有效运用。

== 参考文献

#refitem(1, [Ahmed S, Nelson PA, Dees DW (2016) Study of a dry room in a battery manufacturing plant using a process model. J Power Sources 326:490–497. https://doi.org/10.1016/j.jpowsour.2016.06.107])
#refitem(2, [Arvidsson R, Tillman A-M, Sandén BA, Janssen M, Nordelöf A, Kushnir D, Molander S (2018) Environmental assessment of emerging technologies: recommendations for prospective LCA. J Ind Ecol 22(6):1286–1294. https://doi.org/10.1111/jiec.12690])
#refitem(3, [Baumann M, Häringer M, Schmidt M, Schneider L, Peters JF, Bauer W et al (2022) Prospective sustainability screening of sodium-ion battery cathode materials. Adv Energy Mater 12(46):2202636. https://doi.org/10.1002/aenm.202202636])
#refitem(4, [Bergerson JA, Brandt A, Cresko J, Carbajales-Dale M, MacLean HL, Matthews HS et al (2020) Life cycle assessment of emerging technologies: evaluation techniques at different stages of market and technical maturity. J Ind Ecol 24(1):11–25. https://doi.org/10.1111/jiec.12954])
#refitem(5, [Birrozzi A, Bautista SP, Asenbauer J, Eisenmann T, Ashton TE, Groves AR et al (2022) Toward the potential scale-up of Sn0.9Mn0.1O2‖LiNi0.6Mn0.2Co0.2O2 Li-Ion batteries – powering a remote-controlled vehicle and life cycle assessment. Adv Mater Technol 7(11):2200353. https://doi.org/10.1002/admt.202200353])
#refitem(6, [Buyle M, Audenaert A, Billen P, Boonen K, Van Passel S (2019) The future of ex-ante LCA? Lessons learned and practical recommendations. Sustainability 11(19):5456. https://doi.org/10.3390/su11195456])
#refitem(7, [Cooper DR, Gutowski TG (2020) Prospective environmental analyses of emerging technology: a critique, a proposed methodology, and a case study on incremental sheet forming. J Ind Ecol 24(1):38–51. https://doi.org/10.1111/jiec.12748])
#refitem(8, [Cox B, Bauer C, Mendoza Beltran A, van Vuuren DP, Mutel CL (2020) Life cycle environmental and cost comparison of current and future passenger cars under different energy scenarios. Appl Energy 269(5):115021. https://doi.org/10.1016/j.apenergy.2020.115021])
#refitem(9, [Cucurachi S, van der Giesen C, Guinée J (2018) Ex-ante LCA of emerging technologies. Procedia CIRP 69:463–468. https://doi.org/10.1016/j.procir.2017.11.005])
#refitem(10, [Degen F, Schütte M (2022) Life cycle assessment of the energy consumption and GHG emissions of state-of-the-art automotive battery cell production. J Clean Prod 330:129798. https://doi.org/10.1016/j.jclepro.2021.129798])
#refitem(11, [von Drachenfels N, Engels P, Husmann J, Cerdas F, Herrmann C (2021) Scale-up of pilot line battery cell manufacturing life cycle inventory models for life cycle assessment. Procedia CIRP 98:13–18. https://doi.org/10.1016/j.procir.2020.12.002])
#refitem(12, [Ellingsen LA-W, Holland A, Drillet J-F, Peters W, Eckert M, Concepcion C et al (2018) Environmental screening of electrode materials for a rechargeable aluminum battery with an AlCl 3 /EMIMCl electrolyte. Materials (Basel) 11(6). https://doi.org/10.3390/ma11060936])
#refitem(13, [Ellingsen LA-W, Hung CR, Majeau-Bettez G, Singh B, Chen Z, Whittingham MS, Strømman AH (2016) Nanotechnology for environmentally sustainable electromobility. Nat Nanotechnol 11(12):1039–1051. https://doi.org/10.1038/nnano.2016.237 PubMed])
#refitem(14, [Erakca M, Pinto Bautista S, Moghaddas S, Baumann M, Bauer W, Leuthner L, Weil M (2023) Closing gaps in LCA of lithium-ion batteries: LCA of lab-scale cell production with new primary data. J Clean Prod 384:135510. https://doi.org/10.1016/j.jclepro.2022.135510])
#refitem(15, [Gavankar S, Suh S, Keller AA (2015) The role of scale and technology maturity in life cycle assessment of emerging technologies: a case study on carbon nanotubes. J Ind Ecol 19(1):51–60. https://doi.org/10.1111/jiec.12175])
#refitem(16, [Greenwood M, Wrogemann JM, Schmuch R, Jang H, Winter M, Leker J (2022) The Battery Component Readiness Level (BC-RL) framework: a technology-specific development framework. J Power Sources Adv 14:100089. https://doi.org/10.1016/j.powera.2022.100089])
#refitem(17, [Haase M, Wulf C, Baumann M, Rösch C, Weil M, Zapp P, Naegler T (2022) Prospective assessment of energy technologies: a comprehensive approach for sustainability assessment. Energ Sustain Soc 12(1):119. https://doi.org/10.1186/s13705-022-00344-6])
#refitem(18, [Hauschild MZ, Rosenbaum RK, Olsen SI (2018) Life cycle assessment. Springer, Cham https://doi.org/10.1007/978-3-319-56475-3])
#refitem(19, [Hetherington AC, Borrion AL, Griffiths OG, McManus MC (2014) Use of LCA as a development tool within early research: challenges and issues across different sectors. Int J Life Cycle Assess 19(1):130–143. https://doi.org/10.1007/s11367-013-0627-8])
#refitem(20, [Hischier R, Salieri B, Pini M (2017) Most important factors of variability and uncertainty in an LCA study of nanomaterials – findings from a case study with nano titanium dioxide. NanoImpact 7:17–26. https://doi.org/10.1016/j.impact.2017.05.001])
#refitem(21, [Hung CR, Ellingsen LA-W, Majeau-Bettez G (2020) LiSET: a framework for early-stage life cycle screening of emerging technologies. J Ind Ecol 24(1):26–37. https://doi.org/10.1111/jiec.12807])
#refitem(22, [Klöpffer W, Curran MA, Frankl P, Heijungs R, Köhler A, Olsen SI (2007) Nanotechnology and life cycle assessment. A systems approach to nanotechnology and the environment. Synthesis of results obtained at a workshop Washington, DC 2–3 October 2006. European Commission, DG Research, jointly with the Woodrow Wilson International Center for Scholars])
#refitem(23, [Lacirignola M, Blanc P, Girard R, Pérez-López P, Blanc I (2017) LCA of emerging technologies: addressing high uncertainty on inputs’ variability when performing global sensitivity analysis. Sci Total Environ 578:268–280. https://doi.org/10.1016/j.scitotenv.2016.10.066 PubMed])
#refitem(24, [Lybbert M, Ghaemi Z, Balaji AK, Warren R (2021) Integrating life cycle assessment and electrochemical modeling to study the effects of cell design and operating conditions on the environmental impacts of lithium-ion batteries. Renew Sustain Energy Rev 144:111004 https://doi.org/10.1016/j.rser.2021.111004])
#refitem(25, [Ma R, Deng Y (2022) The electrochemical model coupled parameterized life cycle assessment for the optimized design of EV battery pack. Int J Life Cycle Assess 27(2):267–280. https://doi.org/10.1007/s11367-022-02026-z])
#refitem(26, [Marini C, Blanc I (2014) Towards prospective life cycle assessment: how to identify key parameters inducing most uncertainties in the future? Application to photovoltaic systems installed in Spain. In: Computational science and its applications—ICCSA 2014. Lecture notes in computer science, vol 8581. https://doi.org/10.1007/978-3-319-09150-1\_51])
#refitem(27, [Marks T, Trussler S, Smith AJ, Xiong D, Dahn JR (2011) A guide to Li-ion coin-cell electrode making for academic researchers. J Electrochem Soc 158(1):A51. https://doi.org/10.1149/1.3515072])
#refitem(28, [Matheys J, Van Autenboer W, Timmermans JM, Van Mierlo J, Van Den Bossche P, Maggetto G (2007) Influence of functional unit on the life cycle assessment of traction batteries. Int J Life Cycle Assess 12(3):191–196. https://doi.org/10.1065/lca2007.04.322])
#refitem(29, [Mendoza Beltran A, Prado V, Font Vivanco D, Henriksson PJ, Guinéé JB, Heijungs R (2018) Quantified uncertainties in comparative life cycle assessment: what can be concluded?. Environ Sci & Technol 52(4): 2152–2161])
#refitem(30, [Mendoza Beltran A, Cox B, Mutel C, Vuuren DP, Font Vivanco D, Deetman S et al (2020) When the background matters: using scenarios from integrated assessment models in prospective life cycle assessment. J Ind Ecol 24(1):64–79. https://doi.org/10.1111/jiec.12825])
#refitem(31, [Moni SM, Mahmud R, High K, Carbajales-Dale M (2020) Life cycle assessment of emerging technologies: a review. J Ind Ecol 24(1):52–63. https://doi.org/10.1111/jiec.12965])
#refitem(32, [Nelson PA, Gallagher, KG, Bloom ID, Dees DW (2012) Modeling the performance and cost of lithium-ion batteries for electric-drive vehicles – second edition. United States. https://doi.org/10.2172/1209682])
#refitem(33, [Parvatker AG, Eckelman MJ (2019) Comparative evaluation of chemical life cycle inventory generation methods and implications for life cycle assessment results. ACS Sustain Chem Eng 7(1):350–367. https://doi.org/10.1021/acssuschemeng.8b03656])
#refitem(34, [Peters JF, Baumann M, Binder JR, Weil M (2021) On the environmental competitiveness of sodium-ion batteries under a full life cycle perspective – a cell-chemistry specific modelling approach. Sustain Energy Fuels 5(24):6414–6429. https://doi.org/10.1039/D1SE01292D])
#refitem(35, [Philippot M, Alvarez G, Ayerbe E, van Mierlo J, Messagie M (2019) Eco-efficiency of a lithium-ion battery for electric vehicles: influence of manufacturing country and commodity prices on GHG emissions and costs. Batteries 5(1):23. https://doi.org/10.3390/batteries5010023])
#refitem(36, [Piccinno F, Hischier R, Seeger S, Som C (2016) From laboratory to industrial scale: a scale-up framework for chemical processes in life cycle assessment studies. J Clean Prod 135:1085–1097. https://doi.org/10.1016/j.jclepro.2016.06.164])
#refitem(37, [Placke T, Heckmann A, Schmuch R, Meister P, Beltrop K, Winter M (2018) Perspective on performance, cost, and technical challenges for practical dual-ion batteries. Joule 2(12):2528–2550. https://doi.org/10.1016/j.joule.2018.09.003])
#refitem(38, [Rinne M, Elomaa H, Lundström M (2021) Life cycle assessment and process simulation of prospective battery-grade cobalt sulfate production from Co-Au ores in Finland. Int J Life Cycle Assess 26(11):2127–2142. https://doi.org/10.1007/s11367-021-01965-3])
#refitem(39, [Schünemann J-H (2015) Modell zur Bewertung der Herstellkosten von Lithiumionenbatteriezellen. Göttingen: Sierke])
#refitem(40, [Shibasaki M, Fischer M, Barthel L (2007) Effects on life cycle assessment – scale up of processes. Advances in Life Cycle Engineering for Sustainable Manufacturing Businesses – proceedings of the 14th CIRP conference on life cycle engineering, pp 377–381. https://doi.org/10.1007/978-1-84628-935-4\_65])
#refitem(41, [Simon B, Bachtin K, Kiliç A, Amor B, Weil M (2016) Proposal of a framework for scale-up life cycle inventory: a case of nanofibers for lithium iron phosphate cathode applications. Integr Environ Assess Manag 12(3):465–477. https://doi.org/10.1002/IEAM.1788 PubMed])
#refitem(42, [Sun X, Luo X, Zhang Z, Meng F, Yang J (2020) Life cycle assessment of lithium nickel cobalt manganese oxide (NCM) batteries for electric passenger vehicles. J Clean Prod 273:123006. https://doi.org/10.1016/j.jclepro.2020.123006])
#refitem(43, [Susarla N, Ahmed S (2019) Estimating cost and energy demand in producing lithium hexafluorophosphate for Li-ion battery electrolyte. Ind Eng Chem Res 58(9):3754–3766. https://doi.org/10.1021/acs.iecr.8b03752])
#refitem(44, [Thomassen G, van Passel S, Dewulf J (2020) A review on learning effects in prospective technology assessment. Renew Sustain Energy Rev 130(June):109937. https://doi.org/10.1016/j.rser.2020.109937])
#refitem(45, [Thonemann N, Schulte A, Maga D (2020) How to conduct prospective life cycle assessment for emerging technologies? A systematic review and methodological guidance. Sustainability 12(3):1192. https://doi.org/10.3390/su12031192])
#refitem(46, [Troy S, Schreiber A, Reppert T, Gehrke H-G, Finsterbusch M, Uhlenbruck S, Stenzel P (2016) Life cycle assessment and resource analysis of all-solid-state batteries. Appl Energy 169(23):757–767. https://doi.org/10.1016/j.apenergy.2016.02.064])
#refitem(47, [Tsoy N, Steubing B, van der Giesen C, Guinée J (2020) Upscaling methods used in ex ante life cycle assessment of emerging technologies: a review. Int J Life Cycle Assess 25(9):1680–1692. https://doi.org/10.1007/s11367-020-01796-8])
#refitem(48, [van der Giesen C, Cucurachi S, Guinée J, Kramer GJ, Tukker A (2020) A critical view on the current application of LCA for new technologies and recommendations for improved practice. J Clean Prod 259:120904. https://doi.org/10.1016/j.jclepro.2020.120904])
#refitem(49, [Vogt M, Dér A, Khalid U, Cerdas F, Herrmann C (2022) Model-based planning of technical building services and process chains for battery cell production. J Clean Prod 370(June):133512. https://doi.org/10.1016/j.jclepro.2022.133512])
#refitem(50, [Villares M, Işıldar A, van der Giesen C, Guinée J (2017) Does ex ante application enhance the usefulness of LCA? A case study on an emerging technology for metal recovery from e-waste. Int J Life Cycle Assess 22(10):1618–1633. https://doi.org/10.1007/s11367-017-1270-6])
#refitem(51, [Wender BA, Prado V, Fantke P, Ravikumar D, Seager TP (2018) Sensitivity-based research prioritization through stochastic characterization modeling. Int J Life Cycle Assess 23(2):324–332. https://doi.org/10.1007/s11367-017-1322-y])
#refitem(52, [Wentker M, Greenwood M, Leker J (2019) A bottom-up approach to lithium-ion battery cost modeling with a focus on cathode active materials. Energies 12(3):1–18. https://doi.org/10.3390/en12030504])
#refitem(53, [Wolff D, Canals Casals L, Benveniste G, Corchero C, Trilla L (2019) The effects of lithium sulfur battery ageing on second-life possibilities and environmental life cycle assessment studies. Energies 12(12):2440. https://doi.org/10.3390/en12122440])
#refitem(54, [Xu C, Steubing B, Hu M, Harpprecht C, van der Meide M, Tukker A (2022) Future greenhouse gas emissions of automotive lithium-ion battery cell production. Resour Conserv Recycl 187:106606 https://doi.org/10.1016/j.resconrec.2022.106606])
#refitem(55, [Zhang J, Ke X, Gu Y, Wang F, Zheng D, Shen K, Yuan C (2022) Cradle-to-gate life cycle assessment of all-solid-state lithium-ion batteries for sustainable design and manufacturing. Int J Life Cycle Assess 27(2):227–237. https://doi.org/10.1007/s11367-022-02023-2])
#refitem(56, [Zimmermann AW, Langhorst T, Moni S, Schaidle JA, Bensebaa F, Bardow A (2022) Life-cycle and techno-economic assessment of early-stage carbon capture and utilization technologies—a discussion of current challenges and best practices. Front Clim 4, Article 841907:434. https://doi.org/10.3389/fclim.2022.841907])
#refitem(57, [Zlokarnik M (1991) Dimensional analysis and scale-up in chemical engineering. Springer, Berlin/Heidelberg. https://doi.org/10.1007/978-3-642-76673-2])
#refitem(58, [Zuo Y, Yu Y, Feng J, Zuo C (2022) Ultrathin Al–air batteries by reducing the thickness of solid electrolyte using aerosol jet printing. Sci Rep 12(1):9801. https://doi.org/10.1038/s41598-022-14080-6 PubMed PubMedCentral])
