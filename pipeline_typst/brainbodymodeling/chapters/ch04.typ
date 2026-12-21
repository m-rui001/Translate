#import "../template.typ": *

= 第 4 章　利用颅骨重塑手术、手术规划与有限元方法改进肿瘤治疗电场

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Nikola Mikic、Anders R. Korshoej]]

== 1　引言

肿瘤治疗电场 (TTFields) 是用于治疗胶质母细胞瘤 (GBM) 的交替场 (200 kHz)，胶质母细胞瘤是最致命的癌症疾病之一。胶质母细胞瘤是一种恶性脑癌，会导致严重的神经功能恶化和生活质量下降，目前尚无治愈方法。TTFields 最近作为手术、放射治疗和化疗之外的一种新型治疗方式被引入。使用放置在头皮上的两对电极阵列以无创方式诱导电场。由于电导率低，大量电流被屏蔽到颅内空间，可能会影响治疗效果。最近，颅骨重塑手术（SR-surgery）被提出来解决这个问题。SR 手术包括在肿瘤上形成颅骨缺损或使颅骨变薄，以将电流重定向到病理部位并集中增强场强度。这一概念的安全性和可行性在临床 1 期试验 (OptimalTTF-1) 中得到了验证，这也表明了有希望的生存益处。本章介绍 OptimalTTF-1 试验中用于规划 SR 手术和评估治疗效果的 FE 方法。我们不会介绍试验的详细建模结果，而是介绍模型开发和电场计算的一般概念。敬请读者参考 Wenger 等人。\[1\] 更全面地概述 TTFields 建模的临床意义和应用。

== 2　胶质母细胞瘤

GBM是中枢神经系统最常见、最具侵袭性的原发性恶性肿瘤之一\[2\]。GBM 是一种 WHO IV 级胶质瘤，其特征是侵袭性生长和显着的退行性变。丹麦GBM的年龄标准化发病率为男性6.3/10万人年，女性3.9/10万人年，中位年龄为66岁，中位总生存期为11.2个月\[3\]，与其他西方国家的生存估计非常吻合\[4\]。如今，标准治疗包括最大程度的手术切除，随后进行放疗，同时辅以替莫唑胺化疗\[5\]。

== 3　肿瘤治疗电场

在寻找 GBM 新治疗方案的过程中，TTFields 最近被引入作为与辅助替莫唑胺并行应用的第四种补充治疗方式。TTField 是低强度 (100–500 V/m) 和中频 (200 kHz) 的交变电场，通过头部和大脑在以个性化模式无创地放置在患者头皮上的电极之间传输（图 1）。电场尤其影响分裂细胞，因此主要影响癌细胞。TTFields 的治疗效果通过两个物理原理来解释：介电电泳和偶极子排列。结合起来，这两个原理会影响带电和可极化结构的正常运动，包括隔膜和微管蛋白，这对有丝分裂的成功起着重要作用。因此，这些机制的破坏会导致细胞死亡\[1\]。在新诊断的 GBM 患者中，与单独化疗相比，TTField 治疗联合化疗已被证明对中位总生存期 (OS) 和中位无进展生存期 (PFS) 有显着影响 \[6\]。最近对 GBM 患者 TTField 治疗研究的荟萃分析进一步得出结论，TTFields 是一种有效且安全的治疗方式 \[7\]。最近，TTFields 的积极作用导致美国国家综合癌症网络将 TTFields 作为 TTFields 的 1 类推荐，用于选定的新诊断 GBM 患者群体 \[8\]。

#figimg("1", [TTField 疗法。两对电极阵列连接到患者随身携带的袋子中的 TTField 发生器 (a)。阵列放置在患者的头部 (b)。每个阵列对使用 50:50 占空比按顺序 (c) 感应交替的 TTField。（患者照片经患者许可发布（Novocure 提供）。该图改编自 Korshoej 等人 \[10\]）], "figures/ch04_fig1.jpg", width: 84%)

关于TTFields的实际使用，建议患者尽可能多地佩戴有源装置——指定为依从性水平。高于 50% 的依从性阈值与改善的结果呈正相关，但只有 \>90% 的依从性才能对生存率产生最大影响 \[9\]，因此建议尽可能持续治疗。

== 4　TTFields 剂量测定

近年来，有限元（FE）方法已被用来估计患者头部和肿瘤中TTFields强度的分布，目的是改进技术设计和治疗实施。这种方法背后的基本原理是，高场强度与更长的总生存期\[11\]和体外肿瘤杀灭率的增加呈正相关\[12, 13\]，因此场估计可以被认为是一种 TTField 剂量测定方法，具有潜在的应用于个体治疗计划、识别预期治疗反应者以及预测预期治疗预后和脑部复发的地形模式。尽管之前的研究已经确定场强是一个高度相关的替代剂量参数，但众所周知，场频率、治疗持续时间和空间相关性等其他因素也会影响 TTFields 的疗效\[14,15,16\]。目前正在进行的工作是完善剂量测定方法并建立与临床结果密切相关的黄金标准。

== 5　颅骨重塑手术和有限元建模的实用性

作为有限元建模实用程序的一个例子，我们最近证明，颅骨的高电阻率会导致大量电流被屏蔽，不受颅内感兴趣区域的影响，这可能会影响治疗效果。为了克服这一障碍，我们提出了一种颅骨重塑手术（SR-surgery），旨在引入局部颅骨缺损（颅骨电阻率降低），从而将肿瘤抑制电流重定向到潜在的感兴趣区域（图 2）\[17\]。SR手术包括在肿瘤区域上使颅骨变薄或形成钻孔或更大的颅骨缺损（开颅手术），这会导致这些区域的场强度（即治疗剂量）增加（图3），并进一步减少沉积在皮肤中的浪费电能（图2b）。

#figimg("2", [颅骨切除术对人体头部模型中场和电流分布的影响。（转载自 Korshoej 等人 \[17\]）。(a) 患者头部的表面表征，左/右 (L/R) 和前/后 (A/P) 阵列对位于头皮上。中间图显示了在肿瘤区域上方进行开颅手术（圈出）的情况​​下，由相应阵列配置引起的脑表面电流密度分布。与没有开颅手术的情况（最右侧的图）相比，很明显，开颅手术会导致大量电流流经开颅手术并流向下方的大脑区域。(b) 该面板显示的结果与 (a) 类似，但分别显示了皮肤和电极表面的电流分布。开颅手术重新分配了外加电流流过电极的方式，更重要的是，它导致流经电极之间皮肤的电流减少，而是将电流重新导向颅骨孔下方的大脑区域], "figures/ch04_fig2.jpg", width: 84%)

#figimg("3", [不同颅骨切除术配置的效果。(a) 该图显示了不同尺寸的圆形开颅手术未进行切除时，肿瘤区域和肿瘤周围区域（肿瘤周围 2 cm）的峰值场和中位场值。红线代表前/后阵列对，黑线代表左/右阵列对。开颅手术的增强效果趋于在直径 5-7 厘米左右趋于稳定，相当于潜在肿瘤的大小。星号代表肿瘤上分布有四个 15 毫米钻孔的配置的等效值。这种配置与 5 厘米直径的颅骨切除术同样有效。(b) 该面板显示的结果与面板 a 类似，但在切除之后。尽管在给定情况下平稳趋势不太明显，但仍适用相同的结论。(c) 该面板显示了所研究的颅骨切除术配置的示例，其中包括底层大脑、肿瘤和肿瘤周围区域以及大脑表面的场强度。（该图转载自Korshoej等人\[17\]）], "figures/ch04_fig3.jpg", width: 84%)

为了寻找临床实施的可行方法，我们之前探索了许多不同的去骨瓣配置，发现底层肿瘤的场强随着去骨瓣直径的增加而增加，直到颅骨缺损与底层感兴趣区域的大小大致相同。当缺陷区域超过潜在病变的大小时，它会导致电流分流并通过预期目标，因此不会有助于进一步增强所需区域的剂量（图 4）。此外，我们发现使用分布在感兴趣区域的多个较小的钻孔比单个颅骨切除术更有效。通过这种方法，可以在每个颅骨缺损区域实现更高的场增强，这使得从临床安全角度来看该方法是有利的。

#figimg("4", [颅骨重塑在单个试验病例中的效果。OptimalTTF-1 试验中患者大脑和切除腔内场强分布的表面表示。此外，中间面板显示了应用于给定患者的 SR 手术配置，右侧面板显示了颅骨切除术后的视野分布。在给定病例中，SR 手术使切除腔周围瘤周区域的磁场增强了约 50%。（该图改编自 Korshoej 等人\[10\]）], "figures/ch04_fig4.jpg", width: 84%)

最近，我们在临床 1 期试验中证明了 SR 手术概念的安全性和可行性（OptimalTTF-1，clinicaltrials.gov ID：NCT02893137）。我们发现 SR 手术联合 TTFields 与干预相关的严重不良事件无关，观察到的不良事件可归因于药物治疗或单独 TTField 治疗。此外，与可比患者队列的历史数据相比，该试验进一步表明了有希望的治疗效果，延长了总生存期和无进展生存期\[18\]。

== 6　SR 手术规划和评估中电场建模的目的和动机

在 OptimalTTF-1 试验中，我们将电场建模用于多种目的。最重要的动机是需要一种方法来确保登记的患者从参与试验中获得预期的益处。由于所有入组患者均接受了 SR 手术，因此除了手术区域颅骨保护减少相关的风险之外，还必须接受手术本身的潜在风险，出于伦理原因，我们要求预期剂量增加相当大。因此，我们将病理区域（即残余肿瘤或肿瘤周围边界区）的平均预期场增强设置为 \>25%。这是使用相当快速和灵活的建模方法进行评估的，其中基于健康个体的 MRI 数据（见下文），将模拟实际患者病例的肿瘤虚拟地引入到预先存在的计算头模型中。采用该方法的原因是我们需要一种技术来快速评估和探索各种配置下的 SR 手术益处。在丹麦，法律要求在疑似肿瘤诊断或疾病进展确定后 2 周内开始对癌症患者进行治疗（即在本例中进行手术）。因此，不可能在手术前为每个入组患者构建详细且个性化的头部模型，因为该过程非常耗时。相反，我们采用了灵活的方法，模型创建和手术计划可以在大约 2 天内完成。患者登记后立即开始计算。我们使用该模型探索不同的 SR 手术配置，并确定每位患者具有最高视场增益的最佳配置。然后使用该配置来指导手术。作为预定规则，总颅骨缺损面积必须 \<30 cm #super[2]。

除了验证治疗效果外，一个重要的动机是能够将 MRI 上疾病复发的地形模式与治疗患者 TTField 分布的详细个体评估相关联。这项工作本质上是探索性的，需要基于个体患者的 MRI 数据的准确计算模型。此外，这些更准确的模型将有助于验证初步术前模拟中获得的估计。这项工作仍在进行中，超出了本文的范围，但该概念说明了如何使用有限元建模来解决和探索 TTField 治疗的许多临床相关方面。以下部分将重点描述快速灵活的建模技术的基本框架，该技术用于在患者入组时评估治疗效果。

== 7　电场计算的物理基础

在我们继续讨论头部模型的构建之前，我们将简要介绍计算所假设的物理框架。考虑到生物组织的介电特性、TTFields 的低到中频（200 kHz）以及头部的小宽度（大约 20 cm）\[19\]，我们可以假设 TTFields 表现出准稳态。因此，电势 φ 可以用拉普拉斯方程来近似

#eq("1", $ nabla bullet (sigma nabla phi) = 0  \,  $)

其中 ∇∙ 是散度算子，σ 是实值电导率 \[20\]。在我们的计算中，我们使用有限元方法获得拉普拉斯静电势方程的近似数值解。然后，通过从欧姆定律获取电位分布的梯度和电流密度，并使用导出的场和分配给元素的标量电导率，最初导出场分布。每个电极对的所有分布都是单独计算的，因为它们在实际治疗场景中按顺序激活。此外，在将虚拟计划的 SR 手术引入模型之前和之后都进行了计算。这使我们能够计算各个感兴趣区域（包括肿瘤和肿瘤周围边界区域）平均场强度的绝对和相对变化，从而量化干预引起的预期场增强。

== 8　创建头部模型

用于计算的头部模型是根据数据集“almi5”构建的，该数据集是使用 SimNIBS \[21\] 创建的，可从 simnibs.org 获取。该模型最初由五个体积组成，即皮肤、颅骨、脑脊液（CSF）、灰质（GM）和白质（WM）。为了整合肿瘤、坏死区域和切除腔，我们对每位患者的模型表面网格 STL 文件进行了后处理。后处理基于患者术前 MRI 图像病理区域的形态学测量，包括钆增强 T1 序列。肿瘤被纳入GM体积，坏死区域被纳入肿瘤内部，切除腔被纳入CSF体积。使用 MeshFix “清理”编辑后的表面网格的自相交和三角形退化。随后，使用 Gmsh (gmsh.info) 对相邻表面封装的所有体积进行细分，以构建四面体计算网格。颅骨缺陷，即虚拟 SR 手术，最初是在 MeshMixer 中通过生成闭合（通常是球形或圆柱形）紧凑表面文件以所需的几何配置和位置穿过颅骨的外部和内部边界来概述的。然后使用这些体积来定义二进制体积掩模，用于选择要包含在外科颅骨缺陷中的元素。然后，基于移除的颅骨组织将被传导性更好的皮肤组织替代的假设，这些元件被分配与皮肤相同的均匀各向同性传导率。颅骨上的孔通常位于肿瘤和切除边界的正上方。然后以试错的方式测试了许多配置，然后使用 Gmsh 可视化为 SR 手术选择的模型，并将其用作与神经导航技术相结合的手术指导框架（图 5）。

#figimg("5", [SR-患者的手术计划如图 4 所示。(a) 对比增强 T1 MRI 显示肿瘤/切除。(b) 患者头部模型显示预期切除腔的近似值。(c) SR 手术计划概要。(d 和 e) 重建骨板的图像。创建四个钻孔（直径 15 毫米），内板在肿瘤上方 5 厘米直径区域变薄。(f) SR 手术结果的 CT 扫描。（图和图例转载自Korshoej等人\[10\]）], "figures/ch04_fig5.jpg", width: 84%)

== 9　TTFields 换能器阵列的放置

3 × 3 TTField 电极阵列的位置可最大限度地提高每位患者的 TTField 强度，并描绘为每位患者计划的临床治疗场景。在正常的临床环境中，阵列布局是使用 NovoTAL #super[®] 软件 (Novocure™) 确定的。NovoTAL #super[®] 使用头部尺寸和肿瘤尺寸/位置的单独测量来为每个治疗个体设计布局，从而最大化肿瘤中的场强度。然而，SR 手术引起的电流密度和电场的改变和重新分布可以说使这种方法无效，因此我们使用 Korshoej 等人中概述的优化和个性化阵列放置的指导原则来规划阵列布局。\[22, 23\] 以及确定 TTFields 分布的通用原则 \[24, 25\]。基本上，阵列的放置方式使得每对阵列中的一个阵列中的一排边缘换能器覆盖肿瘤（图6）和颅骨的重塑区域，而同一对中的另一个阵列则放置在颅骨的另一侧，确保电流流过颅骨中的孔并流向头部的另一侧，从而在肿瘤中感应高场。这种方法基于这样的观察：电极阵列周围的组织中会感应出更强的场（“边缘效应”）。因此，不希望颅骨孔位于阵列的中心部分下方或距阵列较远的位置，因为这会减少可能通过孔的电流量。使用 SimNIBS GUI 和自定义 Matlab 脚本（Mathworks, Inc.）进行电极的虚拟放置。有关更多详细信息，请参阅\[23\]。

#figimg("6", [边缘效应及电极阵列定位原理。图 a 和 b 分别显示了试验中参与者的左/右阵列对引起的电流密度 (a) 和场强度 (b) 的皮肤表面表征。两个面板都表明，阵列外围附近存在更强的场和电流。图 c – e 说明了将阵列放置在患者头部时所采用的基本原理。图 c 显示了虚拟引入的 2 厘米直径肿瘤（具有 1.4 厘米直径中央坏死核心）对于不同肿瘤位置和阵列位置的平均场强度。具体来说，我们测试了同一水平面（b 和 c）中两个阵列对的正交配置 15 度逐步旋转对场的影响。这种旋转是围绕中心颅尾轴进行的。所有轮换都对十一个肿瘤进行了研究。特别地，肿瘤沿着冠状平面中的轴从深层位置（距离正中平面30mm）平移到浅表位置（距离正中平面50mm）。肿瘤位于阵列中心换能器的平面内。对于所有肿瘤，当阵列对均与矢状面成 45 度定向（即倾斜）时，可获得最大平均场强度（图 e）。默认布局（即前/后和左/右，图 d）对于这些肿瘤来说效率最低。Korshoej 等人进一步阐述了这些结果。\[23\] 该数字已改编自其中。这些研究的结论是，阵列的放置应使每对阵列中的一个阵列的边缘放置在靠近肿瘤（和引入的颅骨缺损）的位置，而同一对中的另一个阵列则放置在头部的另一侧。在 OptimalTTF-1 试验中定位阵列时也采用了这种方法。（该图的面板 c – e 转载自 Korshoej 等人 \[23\]）], "figures/ch04_fig6.jpg", width: 84%)

== 10　边界条件和组织电导率

使用由头部解剖边界和阵列换能器顶部的固定电势定义的狄利克雷边界条件进行计算。特别地，一对阵列中的一个阵列的换能器中的电势被设置为1V，而另一个阵列的电极中的电势被设置为-1V。使用具有1E-9的定义公差的共轭梯度求解器获得数值近似。然后重新调整所有电势、场和电流密度，以获得流过阵列的 1.8A 总电流，相当于 Optune™ 设备提供的电流量。这使我们能够模拟阵列中的所有电极都连接到同一电源的实际场景。在所有计算中，根据先前体外和体内研究的测量结果，将统一的各向同性标量电导率值 σ 分配给体积中的所有节点（皮肤 0.25 S/m、骨骼 0.010 S/m、脑脊液 1.654 S/m、肿瘤 0.24 S/m 和坏死 1.00 S/m \[23\]）。所有传感器均采用厚度为 0.5 毫米、电导率为 1.0 S/m 的导电凝胶底层进行建模。

== 11　OptimalTTF-1 试验中的颅骨重塑手术

在 OptimalTTF-1 试验中，共有 15 名受试者入组。肿瘤位于颞叶 (N = 5)、顶叶 (N = 2)、额叶 (N = 2)、枕叶 (N = 1)、额顶叶 (N = 3) 和顶枕叶 (N = 2) 区域，所有患者均可获得 \>25% 的视野增强（中位数 37%，范围 25-67%）。所应用的颅骨缺损的平均面积为 10.5 cm #super[2]（范围为 7–24 cm #super[2]），感兴趣区域的平均绝对场值在 100–200 V/m 范围内。10 名患者有 4-6 个钻孔（直径 15-18 毫米），两名患者接受全颅骨切除术（椭圆形，半轴直径分别约为 60 × 50 毫米和 85 × 65 毫米）。一名患者有 5 个 15 毫米钻孔，一名 25 毫米微型颅骨切除术，而其余两名患者分别有 7 个和 8 个 20 毫米钻孔。图 7 显示了 SR 手术的两种不同配置的示例，而图 5f 中给出了第三个示例。将重塑的区域放置在切除腔/边界和残留肿瘤上方。如果可能，并且切除腔延伸到上层颅骨的估计厚度超过 3 毫米的区域，则进行颅骨减薄。低于此限制的区域中的颅骨变薄被认为不太显着，因为在这些情况下电导率的相对增益太小。对于患有颞部肿瘤的患者，颞骨的鳞状区域因此仅被钻孔穿孔，而留下骨桥来支撑上方的颞肌并保持美观的完整性。所有手术均由训练有素的神经外科医生进行。该手术在技术上可行，易于实施，并且增加的额外手术时间不到15分钟。总生存期为 15.0 个月，CI95% = \[9.6；16.2\]，1年总生存率为64%，CI95% = \[35; 85\]，与历史数据相比，这是有希望的。

#figimg("7", [SR 手术配置的另外两个示例的 CT 重建。(a) 肿瘤区域上方的全颅骨切除术（85 × 65 mm，椭圆形）。这相当于切除手术期间创建的标准开颅骨瓣。(b) SR 手术前后，肿瘤区域、切除腔上方及其周围边界分布有 7 个钻孔（直径 18 mm）。（该图转载自 Korshoej 等人 \[10\]）], "figures/ch04_fig7.jpg", width: 84%)

== 12　结论

在本章中，我们介绍了 TTFields 的一般概念以及该治疗的主要适应症（胶质母细胞瘤）的背景信息。我们阐述了实施有限元建模剂量测定的技术框架和基本原理，作为规划和评估颅骨重塑手术与 GBM 肿瘤治疗电场治疗相结合的方法。我们已经说明了如何使用 SR 手术来增加 GBM 肿瘤中的 TTField 剂量以及用于量化这种增强的技术。所提出的框架在一期临床试验中被采用，以验证参加试验的患者的预期疗效，并进一步计算每位患者所实现的场增强。此次结束的试验表明，SR 手术方法是安全、可行的，并且可能改善 GBM 首次复发患者的生存率 \[18\]。采用了两种不同的建模方法，一种是快速但不太准确的方法，在基于健康个体的计算模型中虚拟引入代表性肿瘤或切除腔，另一种是基于个体患者的 MRI 数据，这种方法更准确，但也太耗时，无法用于快速术前计算。这里我们主要重点描述简化框架的原理和工作流程。尽管我们认为这种方法足以满足给定的目的，但未来的工作需要改进 FE 管道，以提高时间效率并准备患者特定模型，如 \[17\] 中所示。这样的模型既可以提高解剖精度，也可以进行个性化的各向异性电导率估计，为计算提供更准确和现实的基础。在 OptimalTTF-1 试验中，我们对大多数患者进行了必要的 MRI 扫描，以在术前、术后和疾病复发时进行个体化建模。基于这些数据，我们的目标是进行个性化和精细的事后模拟，以准确地再现实际的颅骨重塑配置，包括颅骨变薄，从而更准确地估计 SR 手术的有益效果。这对于进一步详细探索 TTFields 的剂量反应关系和开颅增强 TTFields 的效果时非常有价值。此外，我们正在努力简化和自动化模拟流程，以便在 SR 手术之前实现快速、准确的剂量估计和治疗计划。理想情况下，此类程序还可以使用自动优化程序，而不是当前的探索性方法，以确保最大剂量增强。最后，我们正在完成 OptimalTTF-1 试验的分析，这将为该概念的临床意义提供重要的启示。未来的临床二期试验正在计划中以测试治疗效果。

== 参考文献

#reflist((
  [Wenger, C., Miranda, P., Salvador, R., Thielscher, A., Bomzon, Z., Giladi, M., et al. (2018). A review on Tumor Treating Fields (TTFields): Clinical implications inferred from computational modeling. IEEE Reviews in Biomedical Engineering, 11, 195.],
  [Omuro, A., & DeAngelis, L. M. (2013). Glioblastoma and other malignant gliomas: A clinical review. JAMA, 310 (17), 1842–1850.],
  [Hansen, S., Rasmussen, B. K., Laursen, R. J., Kosteljanetz, M., Schultz, H., Nørgård, B. M., et al. (2018). Treatment and survival of glioblastoma patients in Denmark: The Danish neuro-oncology registry 2009–2014. Journal of Neuro-Oncology, 139 (2), 479–489.],
  [Ostrom, Q. T., Gittleman, H., Liao, P., Vecchione-Koval, T., Wolinsky, Y., Kruchko, C., et al. (2017). CBTRUS statistical report: Primary brain and other central nervous system tumors diagnosed in the United States in 2010–2014. Neuro-Oncology, 19 (Suppl 5), v1–v88.],
  [Weller, M., van den Bent, M., Hopkins, K., Tonn, J. C., Stupp, R., Falini, A., et al. (2014). EANO guideline for the diagnosis and treatment of anaplastic gliomas and glioblastoma. The Lancet Oncology, 15 (9), e395–e403.],
  [Stupp, R., Taillibert, S., Kanner, A., Read, W., Steinberg, D. M., Lhermitte, B., et al. (2017). Effect of tumor-treating fields plus maintenance temozolomide vs maintenance temozolomide alone on survival in patients with glioblastoma: A randomized clinical trial. JAMA, 318 (23), 2306–2316.],
  [Magouliotis, D. E., Asprodini, E. K., Svokos, K. A., Tasiopoulou, V. S., Svokos, A. A., & Toms, S. A. (2018). Tumor-treating fields as a fourth treating modality for glioblastoma: A meta-analysis. Acta Neurochirurgica, 160, 1–8.],
  [National Comprehensive Cancer Network. (2017). NCCN guidelines version 1.2017. Sub-Committees Central Nervous System Cancers.],
  [Toms, S., Kim, C., Nicholas, G., & Ram, Z. (2018). Increased compliance with tumor treating fields therapy is prognostic for improved survival in the treatment of glioblastoma: A subgroup analysis of the EF-14 phase III trial. Journal of Neuro-Oncology, 141, 1–7.],
  [Korshoej, A. R., Mikic, N., Hansen, F. L., Thielscher, A., Saturnino, G. B., & Bomzon, Z. (2019). Enhancing tumor treating fields therapy with skull-remodeling surgery. The role of finite element methods in surgery planning. 2019 41st annual international conference of the IEEE Engineering in Medicine and Biology Society (EMBC) (pp. 6995–6997). IEEE.],
  [Ballo, M. T., Urman, N., Lavy-Shahaf, G., Grewal, J., Bomzon, Z., & Toms, S. (2019). Correlation of tumor treating fields dosimetry to survival outcomes in newly diagnosed glioblastoma: A large-scale numerical simulation-based analysis of data from the phase 3 EF-14 randomized trial. International Journal of Radiation Oncology, Biology, Physics, 104 (5), 1106–1113.],
  [Kirson, E. D., Dbaly, V., Tovarys, F., Vymazal, J., Soustiel, J. F., Itzhaki, A., et al. (2007 Jun 12). Alternating electric fields arrest cell proliferation in animal tumor models and human brain tumors. Proceedings of the National Academy of Sciences of the United States of America, 104 (24), 10152–10157.],
  [Kirson, E. D., Gurvich, Z., Schneiderman, R., Dekel, E., Itzhaki, A., Wasserman, Y., et al. (2004). Disruption of cancer cell replication by alternating electric fields. Cancer Research, 64 (9), 3288–3295.],
  [Korshoej, A. R., & Thielscher, A. (2018). Estimating the intensity and anisotropy of tumor treating fields using singular value decomposition. Towards a more comprehensive estimation of anti-tumor efficacy. 2018 40th Annual international conference of the IEEE Engineering in Medicine and Biology Society (EMBC). IEEE.],
  [Korshoej, A. R., Sørensen, J. C. H., Von Oettingen, G., Poulsen, F. R., & Thielscher, A. (2019). Optimization of tumor treating fields using singular value decomposition and minimization of field anisotropy. Physics in Medicine & Biology, 64 (4), 04NT03.],
  [Korshoej, A. R. (2019). Estimation of TTFields intensity and anisotropy with singular value decomposition: A new and comprehensive method for dosimetry of TTFields. In Brain and human body modeling: Computational human modeling at EMBC 2018 (pp. 173–193). Cham: Springer. Chapter],
  [Korshoej, A. R., Saturnino, G. B., Rasmussen, L. K., von Oettingen, G., Sørensen, J. C. H., & Thielscher, A. (2016). Enhancing predicted efficacy of tumor treating fields therapy of glioblastoma using targeted surgical craniectomy: A computer modeling study. PLoS One, 11 (10), e0164051.],
  [Korshoej, A., Lukacova, S., Sørensen, J. C., Hansen, F. L., Mikic, N., Thielscher, A., et al. (2018). ACTR-43. Open-label phase 1 clinical trial testing personalized and targeted skull remodeling surgery to maximize ttfields intensity for recurrent glioblastoma–interim analysis and safety assessment (Optimalttf-1). Neuro-Oncology, 20 (Suppl 6), vi21–vi21.],
  [Wenger, C., Salvador, R., Basser, P. J., & Miranda, P. C. (2015). The electric field distribution in the brain during TTFields therapy and its dependence on tissue dielectric properties and anatomy: A computational study. Physics in Medicine & Biology, 60, 7339–7357.],
  [Miranda, P. C., Mekonnen, A., Salvador, R., & Basser, P. J. (2014). Predicting the electric field distribution in the brain for the treatment of glioblastoma. Physics in Medicine and Biology, 59 (15), 4137.],
  [Saturnino, G. B., Antunes, A., & Thielscher, A. (2015). On the importance of electrode parameters for shaping electric field patterns generated by tDCS. NeuroImage, 120, 25–35.],
  [Korshoej, A. R., Hansen, F. L., Mikic, N., Thielscher, A., von Oettingen, G. B., & JCH, S. (2017). Exth-04. Guiding principles for predicting the distribution of tumor treating fields in a human brain: A computer modeling study investigating the impact of tumor position, conductivity distribution and tissue homogeneity. Neuro-Oncology, 19 (Suppl 6), vi73.],
  [Korshoej, A. R., Hansen, F. L., Mikic, N., von Oettingen, G., JCH, S., & Thielscher, A. (2018). Importance of electrode position for the distribution of tumor treating fields (TTFields) in a human brain. Identification of effective layouts through systematic analysis of array positions for multiple tumor locations. PLoS One, 13 (8), e0201957.],
  [Lok, E., San, P., Hua, V., Phung, M., & Wong, E. T. (2017). Analysis of physical characteristics of Tumor Treating Fields for human glioblastoma. Cancer Medicine, 6, 1286.],
  [Korshoej, A. R., Hansen, F. L., Thielscher, A., von Oettingen, G. B., & Sørensen, J. C. H. (2017). Impact of tumor position, conductivity distribution and tissue homogeneity on the distribution of tumor treating fields in a human brain: A computer modeling study. PLoS One, 12 (6), e0179214.]))
