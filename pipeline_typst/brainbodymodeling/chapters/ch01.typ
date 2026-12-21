#import "../template.typ": *

= 第 1 章　EMBC 2019 上的肿瘤治疗电场：构建 TTFields 剂量测定与治疗计划框架的路线图

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Ze’ev Bomzon、Cornelia Wenger、Martin Proescholdt、Suyash Mohan]]

== 1　引言

肿瘤治疗电场 (TTFields) 是频率范围为 100-500 kHz、强度为 1-5 V/cm 的电场，已知可抑制癌性肿瘤的生长。自 2011 年以来，TTFields 已被批准用于治疗多形性胶质母细胞瘤 (GBM) \[19,20,21\]。最近，该疗法获得 FDA 批准用于治疗恶性胸膜间皮瘤（MPM）\[4\]。TTFields 通过放置在患者皮肤上靠近肿瘤的两对换能器阵列进行无创传输（见图 1）。在任何情况下，仅使用一对数组来创建字段，而第二对则关闭。阵列对的放置使得所创建的场大致正交，并且有源阵列的切换大约每秒发生一次。这导致产生交变电场，该电场周期性地改变方向。该场由便携式场发生器产生。治疗是连续的，因为临床数据分析显示设备使用（患者接受治疗的时间比例）与患者结果之间存在正相关\[2\]。

#figimg("1", [左上图显示了用于向大脑输送TTFields的Optune™设备。该设备包括一个便携式电池供电的电场发生器，连接到四个换能器阵列，这些阵列放置在头皮上，如右上图和右下图所示。左下角的图片显示了使用TTFields治疗胸部肿瘤的换能器阵列的放置位置。], "figures/ch01_fig1.jpg", width: 84%)

临床前研究表明，TTFields 的抗有丝分裂作用具有频率和强度依赖性。在细胞特异性频率下观察到对不同细胞类型的抑制作用\[6,9,10\]，并且场的强度越高，抑制作用越强。如上所述，TTFields 的效果也是时间依赖性的，使用率越高，患者生存率越高 \[18\]。EF-14 试验的事后分析显示，使用 TTFields+替莫唑胺 (TMZ) 治疗且使用率达到 90% 或以上的患者的总生存期为 24 个月，而单独接受 TMZ 治疗的患者的总生存期为 16.03 个月 \[18\]。最近，Ballo 等人的一项研究。\[2\]表明，在新诊断的 GBM 患者中，生存率与递送至瘤床的 TTFields 剂量相关。剂量定义为功率损耗密度乘以使用量。这些发现表明，通过严格的治疗计划，可以显着改善患者的治疗效果，其中使用数值模拟来确定优化 TTField 到肿瘤床的输送的阵列布局。随着肿瘤的发展，该计划可以定期调整，以最大限度地提高肿瘤进展区域的治疗效果。

以实用且有意义的方式执行此类自适应规划需要一个严格且经过科学验证的框架来定义 TTFields 剂量并显示剂量分布如何影响不同恶性肿瘤的疾病进展（TTFields 剂量测定）。适应性计划还需要一套关于如何最好地执行治疗计划的原则，以及基于上述原则设计用于优化治疗的数值方法和算法。这些原则应源自我们对 TTFields 剂量测定以及剂量分布如何影响疾病的理解。有效的治疗计划策略还需要质量保证和不确定性分析，以了解模型、数值求解器和阵列位置的不确定性如何影响场分布，从而创建质量保证系统，以确保在允许的不确定性范围内遵守计划。

在2019年EMBC上，多场专题讲座讨论了与TTFields剂量测定和治疗计划相关的关键内容。本文的目的是简要概述这项工作，并讨论其如何为新兴的TTFields剂量测定和治疗计划领域奠定基础。

== 2　TTFields剂量测定和治疗计划概述

图2是描述实现TTFields治疗计划有效方案所需步骤的流程图。

#figcetz("2", [流程图，描述治疗计划所涉及的步骤，以及如何将这些步骤整合到临床的有效工作流程中], {
  canvas({
    import "@preview/cetz:0.5.3": draw
    import draw: *

let bx(y, t) = {
  rect((-4.7, y - 0.34), (4.7, y + 0.34), stroke: 0.9pt + c-main-d, fill: c-soft2, radius: 2pt)
  content((0, y), text(size: 8.4pt, fill: c-main-d)[#t])
}
let ar(x1, y1, x2, y2, col: c-main) = line((x1, y1), (x2, y2), stroke: 1.1pt + col, mark: (end: ">", fill: col, scale: 0.5))
let ys = (0, -0.95, -1.9, -2.85, -3.8, -4.75, -5.7, -6.65)
bx(ys.at(0), [获取显示肿瘤与患者身体的影像数据])
bx(ys.at(1), [勾画靶区])
bx(ys.at(2), [建立患者特异性模型])
bx(ys.at(3), [利用数值仿真优化治疗计划])
bx(ys.at(4), [医师评估治疗计划])
bx(ys.at(5), [按批准的计划开始治疗])
bx(ys.at(6), [随访影像检查])
bx(ys.at(7), [按批准的计划继续治疗])
for i in range(7) {
  ar(0, ys.at(i) - 0.36, 0, ys.at(i + 1) + 0.38)
}
content((0.35, -4.26), text(size: 7.6pt, fill: c-accent)[计划批准])
line((4.7, -3.8), (5.45, -3.8), (5.45, -0.95), stroke: 1.1pt + c-amber)
ar(5.45, -0.95, 4.72, -0.95, col: c-amber)
content((5.62, -2.4), text(size: 7.4pt, fill: c-amber)[计划#linebreak()不满意])
line((-4.7, -5.7), (-5.35, -5.7), (-5.35, -0.95), stroke: 1.1pt + c-amber)
ar(-5.35, -0.95, -4.72, -0.95, col: c-amber)
content((-5.55, -3.25), text(size: 7.4pt, fill: c-amber)[需要#linebreak()新计划])
line((4.7, -6.65), (5.1, -6.65), (5.1, -5.7), stroke: 1.1pt + c-accent)
ar(5.1, -5.7, 4.72, -5.7, col: c-accent)
content((4.45, -6.2), text(size: 6.8pt, fill: c-accent)[无需更改计划])

  })
}, width: 92%)

该过程的第一步是临床评估和轮廓绘制。在此步骤中，规划医生检查患者的影像数据，识别活动性肿瘤区域，并选择应优化 TTFields 剂量的目标区域。医生还可以确定要避免的区域，例如皮肤上不应放置换能器阵列的区域。接下来，成像数据用于创建患者特定的计算模型，该模型可用于模拟 TTFields 向患者的输送。在 TTFields 治疗计划的背景下，该模型涉及创建患者的三维表示，其中将电导率分配给每个点。模型、目标区域和回避区域是优化算法的输入，该优化算法寻求找到优化目标区域中的剂量的换能器阵列布局，同时避免将换能器阵列放置在回避结构上。优化算法通常需要迭代使用数值解算器，模拟针对不同阵列布局向患者输送 TTFields。该过程的输出将是治疗患者的最佳阵列布局，以及使医生能够评估计划质量的定量和视觉辅助工具。这些辅助工具可能包括描述患者体内场分布的彩色图以及描述目标区域和其他感兴趣区域内 TTFields 剂量分布的剂量体积直方图 (DVH)。一旦制定了医生认为满意的计划，患者就会被指导如何将换能器阵列放置在他们的身体上，并开始治疗。定期对患者进行随访。在这些随访期间，当医生评估疾病进展时，可能会获得患者的额外成像。新的成像数据可以显示肿瘤对治疗有反应的区域和/或肿瘤进展的区域。根据患者的反应和进展模式，医生可能决定重新计划，以加强对新目标区域的治疗。

建立有效的TTFields治疗计划框架所需的三个关键组成部分是：

#glist(
  [TTFields剂量测定：了解如何准确确定TTFields剂量，以及了解TTFields剂量分布如何影响疾病进展和患者结局。],
  [创建患者特异性模型：能够以快速可靠的方式准确计算患者体内的电场分布，对于TTFields治疗计划至关重要。这反过来又需要具备构建患者特异性3D模型的能力，在该模型中，模型内每个点的电导率都得到明确定义，从而可以计算出准确的剂量分布。],
  [用于监测治疗反应的先进影像学：能够准确绘制肿瘤及其内部发生的变化的影像学技术。])

以下是关于在 EMBC 2019 上所展示工作的讨论，其中涉及这三个主题。

== 3　TTFields剂量测定

如上所述，临床前研究表明，TTFields 对癌细胞的影响取决于场的频率、强度以及暴露在场中的持续时间。EF-14 试验比较了接受放化疗+TTFields 治疗的患者的结局与仅接受放化疗的患者的结局。该试验的事后分析表明，患者结果与设备使用率（积极治疗时间的百分比）呈正相关\[2\]。

最近，Ballo等人\[2\]发表了一项研究，其中他们将TTFields剂量定义为功率损耗密度乘以使用时间，并表明在EF-14试验人群中，在肿瘤床接受较高剂量的患者表现出总体改善。Bomzon等人曾在2019年EMBC上对这项工作进行了总结\[3\]。

该研究纳入了总共 N = 340 名在 EF-14 试验中接受 TTFields 的患者。患者的真实头部模型源自使用先前描述的方法在基线处捕获的 T1 对比度增强图像 \[24\]。每个患者的换能器阵列布局均从 EF-14 记录中获得，治疗前 6 个月期间输送给患者的平均使用量和平均电流来自患者使用的 TTFields 设备的日志文件。使用 Sim4Life（瑞士苏黎世 ZMT）对 TTFields 输送到患者进行有限元模拟。计算肿瘤床内的平均场强、功率损耗密度和剂量密度，所述肿瘤床包括总肿瘤体积和3毫米宽的肿瘤周围边界区域。确定了平均场强、功率损耗密度和剂量密度的值，将患者分为 OS 差异最具统计学意义的两组。#super[脚注1]

图 3 显示了根据 TTFields 剂量将患者分为两组时的总生存期 (OS) 的 Kaplan-Meier 曲线。当肿瘤床中的平均 TTFields 剂量 \> 0.77 mW/cm #super[3] 时，中位 OS（和未显示的 PFS 数据）显着更长：OS（25.2 个月与 20.4 个月，p = 0.003，HR = 0.611）和 PFS（8.5 个月与 6.7 个月，p = 0.02，HR = 0.699）。在类似的分析中，根据 TTFields 强度划分患者，当肿瘤床处的平均 TTFields 强度 \>1.06 V/cm 时，中位 OS 和 PFS 较长，OS（24.3 个月与 21.6 个月，p = 0.03，HR = 0.705）和 PFS（8.1 个月与 7.9 个月，p = 0.03，HR = 0.721）。

#figimg("3", [Kaplan-Meier曲线显示了EF-14试验期间接受TTFields治疗的患者的总生存期。该图显示了根据肿瘤床平均剂量将患者分为两组时的生存曲线。图表清楚地显示，在肿瘤床处接受平均剂量高于0.77 mW/cm #super[3]的患者组中，生存期有所改善。（图表改编自Ballo等人\[2\]）], "figures/ch01_fig3.jpg", width: 84%)

这项工作为定义 TTFields 剂量奠定了基础。它表明 TTFields 剂量可以根据功率和使用情况来定义，并且向肿瘤床输送更高剂量的 TTFields 确实可以改善 OS。因此，TTFields 治疗计划的首要原则是治疗计划应努力最大化递送到包括肿瘤和肿瘤周围区域的区域的平均剂量，类似于放射治疗计划。放射治疗计划和 TTFields 治疗计划之间的主要区别在于，由于放射治疗具有剧毒性质；放射治疗计划还需要考虑回避结构，其中应限制辐射剂量。这增加了规划过程的复杂性。TTFields 的毒性非常低，据报道，唯一的不良反应是皮肤毒性 \[19, 22\]。因此，无需计划治疗以最小化关键结构中的剂量。然而，将皮肤上的回避区域纳入不应放置阵列的计划中可能是明智的。

最后，应该强调的是，TTFields 治疗计划可以受益于了解场的分布如何改变肿瘤的进展。此类知识可能有助于设计更有效的策略来规划 TTFields 的交付。这些方法的目的是通过向肿瘤更有可能生长的区域提供更高的剂量来抑制肿瘤生长，或者通过增强这些区域的场强度来阻止肿瘤生长到关键结构。

== 4　患者特异性模型创建

为了正确进行TTFields施加的数值模拟，有必要创建针对具体患者的准确计算模型\[11, 12, 24, 25, 26\]。这涉及创建代表患者的3D体积，其中将介电特性（主要是电导率）分配给每个体素。

可以使用两种不同的方法来创建这些模型：

#glist(
  [对患者的医学影像进行分割，以识别模型中的各种组织类型，并为每种组织类型分配典型的电导率值\[26\]],
  [根据成像数据中的某些信号（这些信号提供有关某一点介电特性的信息），将导电性从成像数据映射到患者模型中的每个体素，从而为每个体素分配导电性值\[26, 27\]])

迄今为止，大多数与 TTFields 相关的建模工作都依赖于患者数据的分段以及为每种组织类型分配电导率值。电导率值已根据文献中出现的经验测量值分配给组织。报告的健康大脑组织的电导率值具有高度的确定性，因为在比较不同报告时报告的测量结果相对一致。然而，关于脑肿瘤电特性的信息很少甚至没有。由于对 TTFields 的反应似乎取决于递送到肿瘤床的剂量，并且由于肿瘤的剂量将受到肿瘤电特性的影响，因此获得有关肿瘤电特性的可靠数据非常重要。在 EMBC 2019 上，Proescholdt 等人。\[17\] 提供了有关该主题的数据。数据依赖于对 53 名不同组织学和恶性程度的肿瘤患者进行的组织探针测量：低级别胶质瘤 (n = 5)、胶质母细胞瘤 (GBM；n = 16)、脑膜瘤 (n = 19)、脑转移瘤 (n = 10) 和其他组织学类型（1 例颅咽管瘤、1 例淋巴瘤、1 例神经瘤）。从肿瘤的重要隔室和坏死周围隔室（如果存在）获取组织探针。从每个区域采样了几个探针（最多五个）。采集后，立即使用平行板装置测定从探针中取出的组织碎片的电特性。在 20 Hz–1 MHz 频率下记录样品的阻抗。这些测量结果揭示了不同肿瘤类型中观察到的电导率之间存在显着差异，脑膜瘤显示出最低电导率（平均电导率\[S/m\]：0.189；范围：0.327-0.113），GBM组织表现出最高电导率值（平均电导率\[S/m\]：0.382；范围：0.533-0.258）。一致地，与实体瘤区室相比，肿瘤的坏死周围区域表现出较低的电导率值，并且在一种特定组织学诊断的肿瘤中也表现出显着的瘤内异质性。本研究的结果总结于图 4 中。

#figimg("4", [(a) 箱线图显示四种不同脑肿瘤类型测量的电导率分布：脑膜瘤、低级别胶质瘤、脑转移瘤和胶质母细胞瘤。不同肿瘤类型的电导率不同，胶质母细胞瘤中测得的中位电导率最高，脑膜瘤中测得的中位电导率最低。在所有肿瘤类型中，观察到电导率的高度异质性。(b) 条形图显示了几位 GBM 患者的肿瘤实性区域和坏死周围区域测量的平均电导率。令人惊讶的是，肿瘤坏死周围区域的电导率始终较低], "figures/ch01_fig4.jpg", width: 62%)

这项研究揭示了颅内肿瘤的介电特性，目前在数值模型中尚未得到考虑。为了提高模型质量并更好地预测肿瘤周围的场分布，需要了解异质性的原因。在此期间，需要进行敏感性分析，分析改变肿瘤电特性对场分布的影响，以便完成我们对如何最好地规划 TTFields 治疗以及与该规划相关的不确定性的理解。

EMBC 2019 还包括 Wenger 等人的演讲。\[26\]，讨论了使用基于水含量的电特性断层扫描 (wEPT) 来创建用于 TTFields 相关数值模拟的患者模型。wEPT 是一种成像断层扫描技术，根据麦克斯韦混合理论 \[13\]，将电导率 σ 和相对介电常数 ε 建模为含水量 (WC) 的单调函数。WC 图是通过将具有不同重复时间 (TR) 的两个 T1w 图像的图像比率 (IR) 映射到含水量的传递函数来找到的。此前，wEPT 被用来在动物脑样本和荷瘤大鼠中绘制 200 kHz 的 WC、σ 和 ε 图像，结果好坏参半 \[26\]。当将基于 wEPT 的预测与使用平行板设置的组织样本的经验测量进行比较时，我们发现健康组织中基于 wEPT 的估计之间具有良好的匹配性，而肿瘤内的匹配质量较差。在 EMBC 2019 上，展示了有关 wEPT 在绘制人脑电特性方面的适用性的数据。为此，用于 wEPT 映射的图像包括具有类似于传统 T1w MRI 的短 TR 的图像和具有相同参数（长 TR 除外）的质子密度 (PD) 图像（图 5）。

#figimg("5", [（左上）用于计算 TTFields 感应电场分布的胶质母细胞瘤患者的四面体网格，以及（上中）通过分割 T1c 图像并为每种组织类型分配电导率值创建的模型和（右上）使用 wEPT 创建的模型的电导率分布（顶行）。底行显示了通过分割创建的（中下）模型和使用 wEPT 创建的（右下）模型中的场分布。左下角的流程图显示了 wEPT 方案。首先根据 T1w 和 PD 图像计算图像比率 (IR)。接下来，从IR求出WC，并从WC求出电导率。请注意，方程中的参数是使用经验数据的曲线拟合得出的，如 Wenger 等人所述。\[26\]], "figures/ch01_fig5.jpg", width: 84%)

使用 wEPT 创建了参与 EF-14 试验的三名患者的 EP 图。根据之前的实验和 MRI 扫描仪特定参数，通过曲线拟合找到了适应的 wEPT 模型系数。结果分析表明，wEPT 对健康脑组织（白质和灰质）中 WC、σ 和 ε 的估计似乎准确且与文献报道相当。整个组织的特性也相对均匀，并且患者之间差异不大。相反，wEPT 对肿瘤组织（坏死、增强和非增强肿瘤）中 σ 和 ε 的估计具有高度异质性，患者之间的差异很大。

这些结果与我们之前的研究结果相结合，显示了类似 wEPT 的方法在绘制大脑电特性方面的潜力。然而，结果表明，单独的 wEPT 不足以绘制肿瘤的电特性以及肿瘤的异质性。未来的研究应侧重于了解组织微观结构与组织在 200 kHz 下的电特性之间的联系。当这些过程被很好地理解后，就可以设计出精确绘制电特性的方法。

== 5　用于监测治疗反应的先进成像

适应性治疗计划的一个关键组成部分是成像。对肿瘤进行成像并有效评估反应的能力是绘制肿瘤对治疗有反应的区域和识别疾病进展区域的关键。然后可以针对进展区域调整治疗。此外，先进的成像技术具有早期识别组织和细胞水平上发生的分子和生物反应的潜力。这些变化可能表明对特定治疗方案的反应或抵抗，使治疗医生能够尽早调整治疗，以提高积极结果的可能性。在 TTField 的背景下，这可能意味着调整换能器阵列位置，以增加进展区域的剂量，从而抑制该区域的肿瘤生长。

在 EMBC Mohan 等人。提出了一项研究，调查使用先进成像来绘制对 TTFields 的响应 \[14\]。12 名患者（包括新诊断的 GBM 患者和复发性 GBM 患者）之前接受过标准护理最大安全切除和放化疗，并接受了 TTFields。患者接受基线（开始 TTFields 治疗之前）和两次随访（开始 TTFields 后 1 个月和 2 个月）3 T MRI 图像采集。DTI 数据是通过单次自旋回波 EPI 序列使用 30 个方向获取的。对原始 DTI 数据进行运动和涡流校正，并使用内部软件生成平均扩散率 (MD) 和分数各向异性 (FA) 的参数图。使用 T2\* 加权梯度回波 EPI 序列进行灌注加权成像 (PWI)，该序列的时间分辨率为 2.1 秒。构建了渗漏校正脑血容量（CBV）图。3D-EPSI 是使用基于自旋回波的序列获得的。EPSI 数据使用代谢成像和数据分析系统 (MIDAS) 软件包进行处理。MD、FA、EPSI \[胆碱 (Cho)/肌酸 (Cr)\]、CBV 图和 FLAIR 图像共同配准到对比后 T1 加权图像，并使用半自动算法对对比增强肿瘤进行分割。计算每个时间点的 MD、FA、相对 CBV (rCBV) 和 Cho/Cr 的中值，以及第 90 个百分位数的 rCBV (rCBVmax) 值。评估基线和随访时间点之间每个参数的百分比变化。

图像分析表明，在 2 个月的随访中，相对于基线，MD 呈增加趋势（约 3%），FA 呈下降趋势（约 8%）。此外，还观察到 Cho/Cr 和 rCBV max 从基线到 TTFields 后的降低。所有患者在 2 个月的随访中均临床稳定。MD、FA 和 Cho/Cr 的变化可能表明细胞生长受到抑制。rCBVmax 的减少可能表明与 TTFields 相关的抗血管生成作用以及治疗后肿瘤床内灌注减少。这些初步结果表明，先进的 MR 成像可能有助于评估 GBM 患者对 TTFields 的反应。需要进一步的工作来在更大的患者队列中验证这些发现，其中这些发现可能与 PFS 和 OS 的临床终点相关。充分利用这些发现的力量来制定 TTFields 治疗计划还需要进行研究，寻求将图像中观察到的基于体素的变化与模拟得出的场强度分布模式联系起来。此类研究的完成将为医生提供有关如何规划和动态调整 TTFields 剂量分布的宝贵信息，以最大限度地发挥其对肿瘤的持续作用。

== 6　讨论与结论

在本章中，我们概述了在2019年EMBC上所介绍的一些与TTFields相关的研究。本章介绍的研究涉及三个关键领域，它们共同为TTFields剂量测定和治疗计划领域奠定了基础：

#glist(
  [TTFields剂量的定义以及剂量对患者结局的影响],
  [创建患者特异性计算模型，用于模拟TTFields的输送],
  [用于监测治疗反应的先进影像学技术])

TTFields 剂量测定和治疗计划领域还处于起步阶段。EMBC 2019 上提出的工作不仅为该领域提供了基础，还强调了与该领域相关的许多悬而未决的问题。Bomzon 等人提出的工作。为 TTFields 剂量提供了可靠且相对直观的定义，即场提供的平均功率。作者清楚地表明了肿瘤床 TTFields 剂量与患者生存率之间的联系。然而，有效治疗计划所需的关键点是了解剂量分布如何影响进展模式。肿瘤真的倾向于进展到 TTFields 剂量较低的区域吗？在更基本的层面上，给定 TTFields 剂量分布图，我们能否预测肿瘤在某个区域进展的概率？

Wenger 等人提出的工作。展示了基于图像的电属性断层扫描准确绘制患者体内电导率的潜力，从而提供了一种快速、准确的方法来创建 TTFields 治疗计划所需的患者特定模型。这项工作还强调了为了准确绘制肿瘤附近组织的电特性而需要弥合的困难和知识差距。Proescholdt 等人的工作。表明肿瘤的电特性确实具有高度异质性。因此，可能需要用于对肿瘤组织特性进行建模的准确方法，以便在执行治疗计划时准确地对肿瘤附近的电场分布进行建模。

最后，Mohan所介绍的研究成果展示了先进成像技术在识别肿瘤内部代谢和生理变化方面的潜力。这些变化可被用作对治疗的反应的标志，并可根据治疗过程中的情况进行调整，以制定治疗方案。

因此，在EMBC上展示的研究成果的结合提出了随着TTFields剂量测定和治疗计划领域的发展需要回答的关键问题：

#glist(
  [TTFields剂量分布如何影响进展模式？肿瘤是否在剂量较低的区域进展？],
  [我们如何改进针对具体患者的导电性成像方法，特别是在肿瘤周围？],
  [我们是否可以利用先进的影像学技术来有效监测疾病的缓解/进展，以便以自适应的方式更好地定制治疗方案？])

TTFields 治疗计划成熟所需的最后一个组成部分是开发类似于放射治疗计划所使用的临床质量保证 (QA) 系统。该系统旨在确定与治疗计划相关的不确定性及其对剂量分布的影响。这反过来又可能导致临床指南的制定，这些指南涉及用于 TTFields 治疗计划的计算模型的所需精度、分配给各种组织类型的电特性的所需精度以及开始治疗时换能器阵列在皮肤上放置的所需精度。回答这些问题的关键是研究 TTFields 传递数值模拟对上述所有参数的敏感性，以及旨在通过实验验证模拟的研究，例如使用合适的拟人模型。该 QA 框架的开发将能够在执行 TTFields 治疗计划时得出最佳实践指南，从而指导与复杂的治疗计划程序融入临床相关的实用性。

作为结论，我们注意到 TTFields 治疗计划可以从利用数学模型预测肿瘤进展的新兴研究中受益匪浅 \[1,7,8\]。这些模型试图将肿瘤细胞密度、细胞增殖率和细胞侵袭性等因素的信息纳入预测肿瘤随时间进展的模型中。放射组学方法可用于提取肿瘤的相关信息，并将其输入此类模型中\[5\]。然后可以对特定药物或放射治疗对肿瘤进展的影响进行建模，患者将从量化的特定治疗中获得潜在的益处 \[15, 16\]。这些模型的自然扩展是纳入 TTFields 剂量分布。事实上，之前已经报道过这样做的尝试\[18\]。可以评估不同TTFields治疗计划的益处，并选择最佳计划。当对患者进行监测并收集额外的成像数据时，可以更新治疗计划、治疗组合和患者特定模型，以持续为患者提供最佳护理。

总之，TTFields正在成为抗癌斗争中不断扩大的工具库中的一个有力补充。开发用于TTFields治疗计划的有效技术将有助于最大限度地发挥这种令人兴奋的治疗方式的效用，最终改善患者的结局。

== 参考文献

#reflist((
  [Alfonso, J., Talkenberger, K., Seifert, M., Klink, B., Hawkins-Daarud, A., Swanson, K., et al. (2017). The biology and mathematical modelling of glioma invasion: A review. Journal of the Royal Society, Interface, 14 (136), 20170490.],
  [Ballo, M., Urman, N., Lavy-Shahaf, G., Grewal, J., Bomzon, Z., & Toms, S. (2019). Correlation of tumor treating fields dosimetry to survival outcomes in newly diagnosed glioblastoma: A large-scale numerical simulation-based analysis of data from the phase 3 EF-14 randomized trial. International Journal of Radiation Oncology Biology Physics, 104 (5), 1106.],
  [Bomzon, Z., Urman, N., Levi, S., Lavy-Shahaf, G., Toms, S., & Matthew, B. (2019). Development of a framework for tumor treating fields dosimetry and treatment planning using computational phantoms (I). Berlin: EMBC.],
  [Ceresoli, G., Aerts, J., Dziadziuszko, R., Ramlau, R., Cedres, S., van Meerbeeck, J., et al. (2019). Tumour treating fields in combination with pemetrexed and cisplatin or carboplatin as first-line treatment for unresectable malignant pleural mesothelioma (STELLAR): A multicentre, single-arm phase 2 trial. The Lancet Oncology, 20 (12), 1702–1709.],
  [Gaw, N., Hawkins-Daarud, A., Hu, L., Yoon, H., Wang, L., Xu, Y., et al. (2019). Integration of machine learning and mechanistic models accurately predicts variation in cell density of glioblastoma using multiparametric MRI. Scientific Reports, 9 (1), 10063.],
  [Giladi, M., Schneiderman, R., Voloshin, T., Porat, Y., Munster, M., Blat, R., et al. (2015). Mitotic spindle disruption by alternating electric fields leads to improper chromosome segregation and mitotic catastrophe in cancer cells. Scientific Reports, 5, 18046.],
  [Hawkins-Daarud, A., Johnston, S., & Swanson, K. (2019). Quantifying uncertainty and robustness in a biomathematical model–based patient-specific response metric for glioblastoma. JCO Clinical Cancer Informatics, 3, 1–8.],
  [Hu, L., Yoon, H., Eschbacher, J., Baxter, L., Dueck, A., Nespodzany, A., et al. (2019). Accurate patient-specific machine learning models of glioblastoma invasion using transfer learning. AJNR. American Journal of Neuroradiology, 40 (3), 418–425.],
  [Kirson, E., Dbalý, V., Tovaryš, F., Vymazal, J., Soustiel, J., Itzhaki, A., et al. (2007). Alternating electric fields arrest cell proliferation in animal tumor models and human brain tumors. Proceedings of the National Academy of Sciences of the United States of America, 104 (24), 10152–10157.],
  [Kirson, E., Gurvich, Z., Schneiderman, R., Dekel, E., Itzhaki, A., Wasserman, Y., et al. (2004). Disruption of cancer cell replication by alternating electric fields. Cancer Research, 64 (9), 3288–3295.],
  [Korshoej, A., Hansen, F., Mikic, N., von Oettingen, G., Sørensen, J., & Thielscher, A. (2018). Importance of electrode position for the distribution of tumor treating fields (TTFields) in a human brain. Identification of effective layouts through systematic analysis of array positions for multiple tumor locations. PLoS ONE, 13 (8), e0201957.],
  [Korshoej, A., Hansen, F., Thielscher, A., Von Oettingen, G., & Sørensen, J. (2017). Impact of tumor position, conductivity distribution and tissue homogeneity on the distribution of tumor treating fields in a human brain: A computer modeling study. PLoS ONE, 12 (6), e0179214.],
  [Michel, E., Hernandez, D., & Lee, S. (2017). Electrical conductivity and permittivity maps of brain tissues derived from water content based on T1-weighted acquisition. Magnetic Resonance in Medicine, 77 (3), 1094–1103.],
  [Mohan, S. (2019). Advanced imaging for monitoring response to TTFields in glioblastoma patients. Berlin: EMBC.],
  [Neal, M., Trister, A., Ahn, S., Baldock, A., Bridge, C., Guyman, L., et al. (2013a). Response classification based on a minimal model of glioblastoma growth is prognostic for clinical outcomes and distinguishes progression from pseudoprogression. Cancer Research, 73 (10), 2976–2986.],
  [Neal, M., Trister, A., Cloke, T., Sodt, R., Ahn, S., Baldock, A., et al. (2013b). Discriminating survival outcomes in patients with glioblastoma using a simulation-based, patient-specific response metric. PLoS ONE, 8 (1), e51951.],
  [Proescholdt, M., Haj, A., Lohmeier, A., Stoerr Eva-Maria, E.-M., Eberl, P., Brawanski, A., et al. (2019). The dielectric properties of brain tumor tissue. Berlin: EMBC.],
  [Raman, F., Scribner, E., Saut, O., Wenger, C., Colin, T., Fathallah-Shaykh, H.M. (2016). Computational Trials: Unraveling Motility Phenotypes, Progression Patterns, and Treatment Options for Glioblastoma Multiforme. PLoS One. 11 (1), e0146617. https:\/\/doi.org/10.1371/journal.pone.0146617PMCID: PMC4710507],
  [Stupp, R., Taillibert, S., Kanner, A., Kesari, S., Steinberg, D., Toms, S., et al. (2015). Maintenance therapy with tumor-treating fields plus temozolomide vs temozolomide alone for glioblastoma a randomized clinical trial. JAMA: The Journal of the American Medical Association, 314 (23), 2535–2543.],
  [Stupp, R., Taillibert, S., Kanner, A., Read, W., Steinberg, D., Lhermitte, B., et al. (2017). Effect of tumor-treating fields plus maintenance temozolomide vs maintenance temozolomide alone on survival in patients with glioblastoma: A randomized clinical trial. JAMA, 318 (23), 2306–2316.],
  [Stupp, R., Wong, E., Kanner, A., Steinberg, D., Engelhard, H., Heidecke, V., et al. (2012). NovoTTF-100A versus physician’s choice chemotherapy in recurrent glioblastoma: A randomised phase III trial of a novel treatment modality. European Journal of Cancer, 48 (14), 2192–2202.],
  [Taphoorn, M., Dirven, L., Kanner, A., Lavy-Shahaf, G., Weinberg, U., Taillibert, S., et al. (2018). Influence of treatment with tumor-treating fields on health-related quality of life of patients with newly diagnosed glioblastoma a secondary analysis of a randomized clinical trial. JAMA Oncology, 4 (4), 495–504.],
  [Toms, S.A., Kim, C.Y., Nicholas, G., Ram, Z. (2019) Increased compliance with tumor treating fields therapy is prognostic for improved survival in the treatment of glioblastoma: a subgroup analysis of the EF-14 phase III trial. J Neurooncol. 141 (2):467–473. Published online 2018 Dec 1. https:\/\/doi.org/10.1007/s11060-018-03057-zPMCID: PMC6342854.],
  [Urman, N., Levy, S., Frenkel, A., Manzur, D., Hershkovich, H., Naveh, A., et al. (2019). Investigating the connection between tumor-treating fields distribution in the brain and glioblastoma patient outcomes. A simulation-based study utilizing a novel model creation technique. In N. Urman, S. Levy, A. Frenkel, D. Manzur, H. Hershkovich, A. Naveh, et al. (Eds.), Brain and human body modeling (pp. 139–154). Cham: Springer. Chapter],
  [Wenger, C., Hershkovich, H., Tempel-Brami, C., Giladi, M., & Bomzon, Z. (2019). Water-content electrical property tomography (wEPT) for mapping brain tissue conductivity in the 200–1000 kHz range: Results of an animal study. In C. Wenger, H. Hershkovich, C. Tempel-Brami, M. Giladi, & Z. Bomzon (Eds.), Brain and human body modeling (pp. 367–393). Cham: Springer. Chapter],
  [Wenger, C., Miranda, P., Salvador, R., Thielscher, A., Bomzon, Z., Giladi, M., et al. (2018). A review on tumor-treating fields (TTFields): Clinical implications inferred from computational modeling. IEEE Reviews in Biomedical Engineering, 11, 195–207.],
  [Wenger, C., Salvador, R., Basser, P., & Miranda, P. (2016). Improving tumor treating fields treatment efficacy in patients with glioblastoma using personalized array layouts. International Journal of Radiation Oncology Biology Physics, 94, 1137.]))
