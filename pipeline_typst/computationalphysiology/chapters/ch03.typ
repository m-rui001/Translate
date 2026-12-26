#import "../template.typ": *

#h1[第 3 章　心脏缺血几何增强与心律失常风险分层机器学习]

#block(width: 100%, above: 0.3em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
  #align(center)[
    #text(size: 10.8pt, fill: luma(35))[Ambre Bertrand, Carolyna Yamamoto, Giulia Monopoli, Thomas Schrotter, Lena Myklebust, Julie J. Uv, Hermenegild J. Arevalo, Mary M. Maleckar]
  ]
  #v(0.35em)
  #align(center)[
    #set text(size: 8.4pt, fill: luma(75))
    #set par(leading: 0.66em, spacing: 0.24em)
    Ambre Bertrand：英国牛津大学计算机科学系；Carolyna Yamamoto：美国约翰斯·霍普金斯大学生物医学工程系；\
    Giulia Monopoli：挪威 Simula 研究实验室计算生理学系、奥斯陆大学数学系；Thomas Schrotter：奥地利格拉茨医科大学 Gottfried Schatz 研究中心医学物理与生物物理分部；\
    Lena Myklebust、Julie J. Uv：挪威 Simula 研究实验室计算生理学系、奥斯陆大学信息学系；\
    Hermenegild J. Arevalo、Mary M. Maleckar：挪威 Simula 研究实验室计算生理学系。\
    通讯作者：Mary M. Maleckar（#link("mailto:mmaleck@simula.no")[#text("mmaleck@simula.no")]）。
  ]
]

#block(width: 100%, fill: box-bg, stroke: (left: 2.4pt + accent2), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt, above: 0.8em, below: 1.0em)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.80em, spacing: 0.55em)
  #set text(size: 9.7pt)
  #text(weight: "bold", fill: accent)[摘要]　心室心律失常常作为心肌梗死（MI）的并发症发生，其原因是心脏结构与电生理发生了显著改变。若不加以治疗，这些改变可能导致心源性猝死（SCD）。因此，准确评估心梗后患者的风险预测对于实现早期干预和改善患者预后至关重要。本工作提出一种改善心梗后患者心律失常风险评估的新方法。我们提出一条新的流水线，用于构建生理上逼真的、基于图像的患者心脏模型，与公开可用的流水线相比能生成更真实的网格。我们生成了 90 个 MI 患者心脏几何的库，并利用这些心脏模型通过电生理（EP）仿真估计折返的可能性。然而，由于该方法计算代价高昂，我们还引入一条数据增强流水线来训练用于风险分层的机器学习（ML）模型，从而实现对仿真结果准确、实时的预测。我们训练得到的 ML 模型准确率达到 $88.0%$，F1 分数为 $48%$，每个病例的预测时间为 $0.01$ 秒（相比之下，EP 仿真每个病例约需 $5$ 小时）。总之，本文工作提高了个体化双心室几何的精度，提出了一种新的瘢痕分布数据增强方法，并将心梗后心律失常风险预测时间缩短了五个数量级以上。
]

== 3.1　引言

心室心律失常是 MI 的常见后果，并与心梗后患者 SCD 的显著增加相关 [1, 2]。当流向某部分心肌的血液减少或完全停止时（通常是由于冠状动脉狭窄或完全闭塞），就会发生梗死。随后机体启动快速修复过程以重建梗死心肌并维持心室的结构完整性，最终形成瘢痕 [3]。心室瘢痕组织的特征是致密纤维化，由胶原和纤维细胞组成，同时也包含残留心肌细胞束的区域。致密纤维化的异质性存在可导致传导阻滞，从而勾画出潜在折返环路的边界。纤维化还促进缓慢组织传导的发生，而这是折返机制形成的关键因素 [4]。这些因素共同营造了一个易损环境，成为心室心律失常的基质。纤维组织在启动和维持心室心律失常中的作用确实复杂，目前仍是一个活跃的研究领域 [5, 6, 7]。及时、准确地预测这些心律失常对于实现早期干预和改善心梗后患者预后至关重要，因此是一个亟待解决的重要临床挑战。

对于有风险的患者，植入式心律转复除颤器（ICD）可以预防心律失常事件的发生，使这些装置成为高危心梗后患者的首选治疗方法 [8]。然而，ICD 植入费用高昂且伴随不良反应 [9]。因此，开发无创方法以前瞻性地识别心律失常风险最高的心梗后患者亚群具有重要价值。

基于图像的、机制性的心脏电功能计算模型已成功用于预测心律失常风险 [10, 11]。尽管有效，这些方法依赖于复杂且计算昂贵的模型。因此，人们越来越需要更高效的方法。通过用统计模型替代机制性仿真，可以仅基于数据、无需现象学信息来学习物理过程输入与输出之间的关系。深度学习（DL）模型因其分析大量数据并识别复杂模式的能力而成为一种有前景的解决方案 [12, 13, 14, 15]。虽然这些统计方法与机制性仿真相比降低了计算成本，但要获得准确结果需要大量训练数据 [16]。

数据增强可以通过对现有数据进行操作来增加训练数据集的规模和复杂性，从而帮助解决这一问题。增强数据集使模型接触更多异质病例并减轻过拟合，从而提升模型对未见病例的泛化能力 [17]。为此，心脏电功能的生物物理仿真可用于在生理预期范围内生成大量数据。因此，DL 模型能够更好地捕捉局部尺度上的过程细节，并更好地表征全局尺度上的群体异质性，从而提高其进行个体化心律失常风险预测的准确性。

本研究旨在利用增强的、生物物理上准确的、基于图像的心脏模型来改进心梗后患者的风险分层。在 [14] 工作的基础上，我们提出一条新的网格生成流水线，从患者的磁共振（MR）图像出发获得逼真的解剖模型，包括心室瘢痕位置和纤维取向。为增加人群的变异性，我们通过改变瘢痕特征（包括大小、厚度和位置）来增强从临床 MR 图像获得的原始解剖模型。随后，我们对 100 多个不同的建模病例进行个体化电生理仿真，使用变化的传导速度获得心室中的激动序列，以反映健康组织和瘢痕的组织特性。接着，根据仿真结果中是否观察到折返，确定每个病例的心律失常风险。

理解健康心肌与瘢痕的解剖特性同室性心律失常之间的病理生理联系，可为识别有风险患者的方法提供依据。利用增强数据集和仿真输出，我们训练一个图卷积神经网络（GCN），根据心肌的区域特性预测折返的发生。我们的模型能够以 $88.0%$ 的准确率模拟仿真结果，并将预测时间缩短五个数量级，从而实现快速、个体化的风险分层。

== 3.2　方法

=== 3.2.1　数据集

可用数据为丹麦哥本哈根 Rigshospitalet 提供的标准短轴晚期钆增强磁共振图像（LGE MRI），包含 30 例确诊的首次 MI 病例。更多细节读者可参阅 [14]。

=== 3.2.2　数据增强

==== 3.2.2.1　心室网格生成

对每次扫描，将 LGE MRI 图像栈导入 ADAS 3D（版本 2.12.0），并使用其预训练模型自动对齐切片。左心室（LV）心外膜和心内膜轮廓使用 ADAS 3D 自动分割模型自动生成，仅需少量手动调整。对于右心室（RV），则手动分割心外膜和心内膜，然后生成轮廓。

#figimg("3.1", [左：短轴 LGE MRI。右：左心室（LV）和右心室（RV）的心外膜与心内膜轮廓。], "figures/ch3_fig3_1.png", width: 90%)

提取出的轮廓（图 3.2（A））使用基于 Blender（版本 3.01）的自动预处理脚本进行细化。细化确保心室基底部保持一致的平坦（图 3.2（B））。所得表面（心室基底部、LV 心外膜与心内膜、RV 心外膜与心内膜以及室间隔）表示一个封闭的双心室网格表面（图 3.2（C））。

#figimg("3.2", [(A) 由左右心室心外膜和心内膜轮廓生成的表面网格（绿色），以及由 50% FWHM 生成的瘢痕表面网格（红色）。(B) 基底部平坦的心室网格。(C) 封闭表面的双心室网格及平滑后的瘢痕网格。], "figures/ch3_fig3_2.svg", width: 90%)

这些表面使用 gmsh（版本 4.8.4）[18] 进行组合、缩放并渲染为单个三维四面体网格。基于 [14] 的考虑，我们对每个生成的网格选择 $400$ µm 的空间分辨率。此时，生成的三维网格不含任何心肌纤维信息。为给给定网格生成纤维信息，使用了基于 [19] 工作的实现。最后，为了能够运行 openCARP 仿真 [20]，使用 meshtool [21] 将所得网格转换为相应的 CARP 格式。

==== 3.2.2.2　瘢痕网格生成

在 ADAS 3D 中生成 LV 心外膜和心内膜轮廓后，使用半高全宽（FWHM）阈值方法对 LV 瘢痕组织进行表征。对于每次 LGE MRI 扫描，至少生成 3 种不同的瘢痕几何，使用不同的 FWHM 百分比：$30%$、$50%$（图 3.2（A））以及 $20%$ 至 $70%$ 之间除 $30%$ 或 $50%$ 之外的任意百分比值。随后，每个瘢痕表面网格在 Blender 中进行细化，以确保瘢痕组织包含在左心室内，并丢弃表面积小于 $10$ mm² 的小瘢痕块。此外，细化过程通过消除伪影并平滑瘢痕表面来提高瘢痕表面的质量（图 3.2（C））。最后，将瘢痕表面纳入三维四面体网格生成过程。

为扩充每个网格的瘢痕群体，我们开发了一种人工瘢痕生成算法，将瘢痕组织注入给定的双心室几何中。该算法针对网格内一组手动或随机选择的源点求解 Eikonal 波动方程 [22]。在可调的时间段之后，传播波前所包围的体积被标记为新瘢痕组织（图 3.3）。此外，生成的瘢痕组织内部区域被标记为梗死组织，而外部区域被标记为边界带。可以控制波传播速度以生成复杂的瘢痕形状。

#figimg("3.3", [人工瘢痕生成示意及示例。基于源点（黄色）计算传播波。被包围的体积表示新瘢痕组织，包含边界带（浅红）和缺血组织（深红）。], "figures/ch3_fig3_3.png", width: 92%)

==== 3.2.2.3　网格特征提取

在 ADAS 3D 中生成 LV 心外膜和心内膜轮廓后，为 LV 计算 17 个美国心脏协会（AHA）节段。AHA 节段是一种被广泛接受的临床惯例，用于定义 LV 的不同解剖区域 [23]。对每个节段，我们计算节段质量、LV 壁厚度、节段内瘢痕质量以及瘢痕百分比。除节段外，LV 心内膜与心外膜之间的区域被分为 10 层（第 1 层对应心内膜表面，第 10 层对应心外膜表面）。对每个节段，我们还计算 10 层中每一层的层表面积、瘢痕面积和瘢痕百分比。

#figblock("3.4", [左心室解剖划分为 17 个 AHA 节段以及从心内膜到心外膜的 10 层。瘢痕阈值为 50% FWHM。], {
  align(center, box(width: 92%, canvas({
    import draw: *
    // 左：长轴切面示意
    content((-4.6, 3.15), text(size: 8.2pt, weight: "bold", {[左心室长轴切面（17 个 AHA 节段）]}))
    // 外轮廓（心外膜）与内轮廓（心内膜）
    line((-5.3, 2.4), (-5.15, -1.5), stroke: 1.2pt + rgb("#b05a5a"))
    line((-5.3, 2.4), (-0.9, 2.4), stroke: 1.2pt + rgb("#b05a5a"))
    line((-0.9, 2.4), (-0.72, -1.15), stroke: 1.2pt + rgb("#b05a5a"))
    line((-5.15, -1.5), (-1.6, -2.25), stroke: 1.2pt + rgb("#b05a5a"))
    line((-1.6, -2.25), (-0.95, -1.55), stroke: 1.2pt + rgb("#b05a5a"))
    line((-0.95, -1.55), (-0.72, -1.15), stroke: 1.2pt + rgb("#b05a5a"))
    // 心肌壁带（浅橙）
    line((-4.95, 2.35), (-4.82, -1.35), stroke: 5.2pt + rgb("#f0c48d"))
    line((-4.82, 2.35), (-1.15, 2.35), stroke: 5.2pt + rgb("#f0c48d"))
    line((-1.15, 2.35), (-0.98, -1.25), stroke: 5.2pt + rgb("#f0c48d"))
    line((-4.82, -1.35), (-1.5, -2.0), stroke: 5.2pt + rgb("#f0c48d"))
    // 分层虚线
    for k in (1, 2, 3, 4) {
      line((-4.98 + k*0.13, 2.3), (-4.85 + k*0.13, -1.32), stroke: 0.35pt + rgb("#996b32"))
    }
    content((-4.2, 2.72), text(size: 7.2pt, {[基底部]}))
    content((-2.5, -2.55), text(size: 7.2pt, {[心尖部]}))
    content((-6.55, 0.8), text(size: 7.2pt, {[心外膜面\ 第 10 层]}))
    content((0.1, 0.8), text(size: 7.2pt, {[心内膜面\ 第 1 层]}))
    line((-6.05, 0.35), (-4.95, 0.1), stroke: 0.5pt + luma(60), mark: (end: "stealth", scale: 0.4))
    line((-0.3, 0.35), (-0.98, 0.1), stroke: 0.5pt + luma(60), mark: (end: "stealth", scale: 0.4))
    // 右：10 层柱状示意
    content((3.2, 3.45), text(size: 8.2pt, weight: "bold", {[心肌壁 10 层与瘢痕比例]}))
    let bx = 2.35
    let bw = 1.4
    for k in range(10) {
      let yy = -0.85 + k * 0.33
      let fillc = if k == 0 { rgb("#e8a0a0") } else if k == 9 { rgb("#f3c6c6") } else { rgb("#f2e4cf") }
      rect((bx, yy), (bx + bw, yy + 0.3), fill: fillc, stroke: 0.4pt + luma(150))
      content((bx - 0.35, yy + 0.15), text(size: 6.6pt, {[#(k + 1)]}))
    }
    content((bx + bw/2, 2.72), text(size: 7.2pt, {[心外膜]}))
    content((bx + bw/2, -1.18), text(size: 7.2pt, {[心内膜]}))
    content((4.75, 1.2), text(size: 7.4pt, {[瘢痕阈值：\ 50% FWHM]}))
    line((4.15, 0.95), (3.82, 0.48), stroke: 0.5pt + luma(60), mark: (end: "stealth", scale: 0.4))
  })))
})

=== 3.2.3　电生理仿真

在 [14] 工作的基础上，我们采用 ten Tusscher 模型 [24] 模拟健康心脏组织中的电波传播。通过调控离子电导以及沿横向和纵向的组织电导率降低，我们的模型捕捉了 MI 后发生的复杂损伤进展。健康组织和缺血区域所用的参数与 [14] 的工作相同。

==== 3.2.3.1　刺激点选择

对于刺激点的选择，我们采用与 [14] 不同的策略。我们没有为每个 AHA 节段选择一个刺激点，而是选择位于瘢痕附近的刺激点。[25] 表明，急性缺血中的期前搏动首先发生在邻近缺血区域的健康心肌中；因此，靠近瘢痕组织的刺激点更有可能诱导折返。此外，刺激点的选择遵循与第 3.2.2.2 节所述人工瘢痕生成方法类似的策略。具体而言，以每个瘢痕的边界带作为 Eikonal 波传播算法的起点。短时间后传播波前所包围的体积表示靠近瘢痕的组织（图 3.5）。在该体积内，我们选择若干点，并确保它们之间至少相隔最小距离。

#figblock("3.5", [刺激点选择示意及示例。从边界带区域（浅红）出发计算传播波。被包围的体积（浅黄）表示靠近瘢痕组织的区域。在该区域内最多选取 17 个刺激点。], {
  align(center, box(width: 80%, canvas({
    import draw: *
    // 心肌组织块
    rect((-5.6, -1.9), (5.6, 1.9), fill: rgb("#f2e4cf"), stroke: 0.7pt + luma(120), radius: 2pt)
    // 瘢痕核心
    circle((-2.4, 0.2), radius: 0.8, fill: rgb("#b55a5a"), stroke: 0.6pt + rgb("#7a2f2f"))
    // 边界带
    circle((-2.4, 0.2), radius: 1.25, fill: rgb("#e8a8a8").transparentize(30%), stroke: 0.7pt + rgb("#b55a5a"))
    // 激活波前区域（浅黄）
    circle((-1.2, 0.45), radius: 1.65, fill: rgb("#f7e3a1").transparentize(25%), stroke: 0.8pt + rgb("#b98b24"))
    // 候选刺激点（绿色）
    for (x, y) in ((-0.8, 1.1), (-0.1, 0.55), (-1.3, -0.25), (0.35, 1.35), (0.65, 0.1), (-0.45, -0.75), (0.9, 0.95), (0.2, 1.75)) {
      circle((x, y), radius: 0.085, fill: rgb("#2f8a55"), stroke: 0.4pt + rgb("#1f5f3a"))
    }
    content((-4.55, -0.35), text(size: 7.2pt, fill: rgb("#7a2f2f"), {[瘢痕核心]}))
    line((-3.95, -0.15), (-3.18, 0.08), stroke: 0.5pt + rgb("#7a2f2f"), mark: (end: "stealth", scale: 0.4))
    content((-4.45, 1.45), text(size: 7.4pt, fill: rgb("#8a3a3a"), {[边界带]}))
    line((-3.7, 1.35), (-3.35, 0.75), stroke: 0.5pt + rgb("#8a3a3a"), mark: (end: "stealth", scale: 0.4))
    content((2.15, 1.5), text(size: 7.4pt, fill: rgb("#7a5a14"), {[传播波前包围区域（近瘢痕区）]}))
    line((2.1, 1.3), (0.95, 0.75), stroke: 0.5pt + rgb("#7a5a14"), mark: (end: "stealth", scale: 0.4))
    content((2.2, -0.95), text(size: 7.4pt, fill: rgb("#1f5f3a"), {[候选刺激点（最多 17 个）]}))
    line((1.9, -0.8), (1.15, -0.15), stroke: 0.5pt + rgb("#1f5f3a"), mark: (end: "stealth", scale: 0.4))
    content((0, -2.35), text(size: 7.2pt, fill: luma(70), {[从边界带出发的 Eikonal 传播：波前在短时间 $Delta t$ 内扩展]}))
  })))
})

==== 3.2.3.2　易损性仿真方案

我们按照 [14] 所指出的不同位置（见第 3.2.3.1 节）执行仿真方案。概括而言，每次仿真都施加称为 S1 的起搏刺激。最初，这些 S1 刺激以 $350$ 毫秒的固定周期长度施加，随后 $200$ 毫秒后施加 S2 刺激。如果该阶段未观察到心律不齐，我们以 $10$ 毫秒为步长逐渐缩短 S1 与 S2 之间的时间间隔。继续该过程，直到在心脏内检测到异常折返环路，或 S2 刺激未能传播。在 S2 刺激未能传播的情况下，我们在最后一次成功的 S2 施加后 $250$ 毫秒引入 S3 刺激，并遵循与之前相同的过程。如果在 S3 刺激后仍未检测到折返，则在 $250$ 毫秒后再引入一个额外的 S4 刺激，遵循与 S2、S3 刺激相同的方案。最后，将所得结果分类为：无折返、暂时性折返或持续性折返。

=== 3.2.4　心律失常风险预测模型

上述电生理仿真能够准确估计每个受试者的心室激动时间以及（若存在）折返环路。仿真输出通过全现象学的多尺度建模流水线获得，需要高性能计算（HPC）资源。因此，该方法计算代价高昂。从临床角度看，这一局限产生了对更快方法的需求：既能可靠估计所关注的结果，又能避免对 HPC 资源的需求，而 HPC 资源在临床环境中通常稀缺。在此，我们提出一种基于大量虚拟病例群体的仿真模型机器学习模拟器，以加速折返风险预测，并在临床中免去对 HPC 的需求。整体模型流水线如图 3.6 所示。

#figblock("3.6", [基于心脏图表征的心律失常风险预测模型流程，包括全局与局部性质。该模型基于图卷积网络（GCN），并使用从数值仿真得到的真实标签（折返或无折返）训练。], {
  align(center, box(width: 100%, canvas({
    import draw: *
    // 四个处理框
    rect((-6.6, -0.85), (-3.6, 0.75), fill: rgb("#eef5f8"), stroke: 0.8pt + accent, radius: 2pt)
    rect((-3.1, -0.85), (-0.1, 0.75), fill: rgb("#eef5f8"), stroke: 0.8pt + accent, radius: 2pt)
    rect((0.4, -0.85), (3.4, 0.75), fill: rgb("#eaf4f2"), stroke: 0.8pt + accent2, radius: 2pt)
    rect((3.9, -0.85), (6.9, 0.75), fill: rgb("#fbf4e8"), stroke: 0.8pt + rgb("#b06a1f"), radius: 2pt)
    content((-5.1, 0.42), anchor: "center", text(size: 7.6pt, {[#text(size: 7.6pt, weight: "bold")[心脏双心室网格]]}))
    content((-5.1, -0.16), anchor: "center", text(size: 6.2pt, fill: luma(55), {[基于 LGE MRI \ 个体化几何]}))
    content((-1.6, 0.42), anchor: "center", text(size: 7.6pt, {[#text(size: 7.6pt, weight: "bold")[图构建]]}))
    content((-1.6, -0.16), anchor: "center", text(size: 6.2pt, fill: luma(55), {[17 节点 · 72 边 \ 全局结构 $+$ 局部特征]}))
    content((1.9, 0.42), anchor: "center", text(size: 7.6pt, {[#text(size: 7.6pt, weight: "bold")[GCN 分类器]]}))
    content((1.9, -0.16), anchor: "center", text(size: 6.2pt, fill: luma(55), {[两层隐藏层 \ $h = 2$，39 个参数]}))
    content((5.4, 0.42), anchor: "center", text(size: 7.6pt, {[#text(size: 7.6pt, weight: "bold")[风险预测]]}))
    content((5.4, -0.16), anchor: "center", text(size: 6.2pt, fill: luma(55), {[折返（1）\ 无折返（0）]}))
    for (x0, x1) in ((-3.52, -3.18), (-0.02, 0.32), (3.48, 3.82)) {
      line((x0, -0.05), (x1, -0.05), stroke: 0.8pt + luma(50), mark: (end: "stealth", scale: 0.5))
    }
    // 上方特征说明框
    rect((-4.1, 1.15), (2.9, 2.45), fill: rgb("#f7fafb"), stroke: 0.55pt + luma(150), radius: 2pt)
    content((-0.6, 2.14), anchor: "center", text(size: 6.3pt, fill: luma(55), {[全局特征：17 个 AHA 节段作为节点，相邻连接为边（72 条）]}))
    content((-0.6, 1.80), anchor: "center", text(size: 6.3pt, fill: luma(55), {[节点局部特征：节段体积与瘢痕体积（单位：ml）]}))
    content((-0.6, 1.46), anchor: "center", text(size: 6.3pt, fill: luma(55), {[模型输出：该病例发生折返的概率及二分类风险]}))
    line((-0.6, 1.13), (-0.6, 0.78), stroke: 0.55pt + luma(90), mark: (end: "stealth", scale: 0.4))
    content((0.15, -1.25), anchor: "center", text(size: 6.4pt, fill: luma(70), {[训练与评估：104 个训练病例（25 位患者）/ 25 个测试病例（5 位患者），80%–20% 划分]}))
  })))
})

==== 3.2.4.1　训练数据生成

我们的预测模型使用来自 [14] 所述原始数据集的数据开发。该数据集包含 129 个病例：30 个基于图像的原始患者个体化心脏模型，加上 99 个具有不同瘢痕大小和透壁程度的增强模型，每位患者共 1 至 5 个病例。来自同一患者的病例要么用于训练，要么用于测试，而不同时用于二者，以避免训练数据信息泄漏到测试集。鉴于数据集规模较小，将其以 80%–20% 的比例划分为训练集和测试集，得到 104 个训练病例（25 位患者）和 25 个测试病例（5 位患者）。

每个病例的真实标签来自 [14] 中确定心室激动时间、折返环路及后续心律失常风险的数值仿真结果。从这些仿真中提取的二值标签表示每个仿真病例中是否观察到折返（存在为 1，不存在为 0）。

==== 3.2.4.2　数据表示

鉴于解剖模型的复杂性，在将其用作机器学习模型的输入之前，降维和特征提取是必要的预处理步骤，以高效地捕获数据。我们通过基于 17 个 AHA 左心室节段 [23] 为每个模型构建图表示，在全局尺度上概括心脏模型的结构特性。每个图包含 17 个节点和 72 条边；该结构对所有病例都相同。每个节点对应一个 AHA 节段，边表示相邻节段之间存在的连接。这种表示使我们能够以解剖学上准确的方式隐式编码心脏结构，而不必以表格形式表示这些信息。此外，我们为每个节段加入两项计算得到的区域组织特征：节段体积（ml）和瘢痕体积（ml）。对于不存在瘢痕的节段，后者设为零。这些逐病例变化的局部特征被编码在对应相关节段的每个节点的特征向量中。

==== 3.2.4.3　模型架构

图卷积网络扩展了最初为网格状欧氏空间开发的传统卷积神经网络架构，将相同的滤波原理应用于图状数据 [26]。我们开发了一个模型，使用 GCN 层处理由图输入封装的数据，然后接一个分类模块执行二分类。我们提出一种基于 GCN 的图级预测架构，其结构如下：

#nlist((
  [一个输入 GCN 层，尺寸为 $(2, h)$，后接修正线性单元（ReLU）激活。],
  [两个隐藏 GCN 层，尺寸为 $(h, h)$，用于卷积节点级特征，后接 ReLU 激活。],
  [一个输出 GCN 层，尺寸为 $(h, 1)$，得到单个节点级特征。],
  [一个全连接线性层，尺寸为 $(17, 1)$，从 17 个节点级输出得到单个输出特征。],
  [最后的 sigmoid 激活层，得到介于 0 与 1 之间的概率形式的最终预测。],
))

通常，隐藏层的大小 $eta$ 选为输入与输出大小之间的中间值。鉴于每个节点有两个输入特征和一个输出，我们选择 $eta = 2$ 作为合适的隐藏层大小。由于数据集规模较小，仅实现两个隐藏层以避免过拟合。该模型共有 39 个参数，不到数据集规模的一半，这也有助于最大限度降低过拟合的可能性。

==== 3.2.4.4　训练与评估

选择二元交叉熵作为训练模型的合适损失函数，因为它衡量预测概率与真实二值标签之间的差异。鉴于数据集规模较小，我们以批大小 1、学习率 0.001 并使用 Adam 优化器 [27] 训练模型 200 个 epoch。

使用不同指标评估模型在预测折返存在与否方面的性能。准确率衡量两种结果中正确分类的观测比例，而 F1 分数结合精确率和召回率，衡量模型对单一结果类型进行分类的性能。F1 分数是评估二分类器性能的典型指标。

==== 3.2.4.5　实现与软件

我们使用 Python v3.10、PyTorch v1.4 和 PyTorch Geometric v2.3.1。模型在 Google Colab 上使用 NVIDIA T4 GPU、12.7 GB 系统内存和 78.2 GB 磁盘存储进行训练。

== 3.3　结果

=== 3.3.1　网格流水线

图 3.7 展示了该流水线生成的部分网格。使用表面网格的整个高度（例如图 3.2）生成的 CARP 文件大小约为 [14] 中文件的两倍。

#figimg("3.7", [使用 50% FWHM 时由我们的网格流水线生成的 30 个网格中的 25 个。每个网格包含心脏组织（绿色）和瘢痕组织（红色）。], "figures/ch3_fig3_7.svg", width: 92%)

为了将网格大小降低到与 [14] 相似的水平，我们决定将网格生成限制在双心室网格几何下部 25% 的部分。此外，这一步还大大减少了 EP 仿真的计算时间。在网格几何下部 25% 内不存在瘢痕组织的情况下，我们使用第 3.2.2.2 节的瘢痕注入算法替换瘢痕。

=== 3.3.2　EP 仿真

尽管减小了网格尺寸，我们仍遗憾地未能规定时间内完成整个双心室群体的所有 EP 仿真。鉴于这一情况，我们决定使用 [14] 的数据来构建心律失常风险预测模型。

=== 3.3.3　心律失常风险预测模型的性能

从 [14] 取得的仿真结果汇总于图 3.8。在 129 次仿真中，有 53 个病例诱导出折返，其余 76 个病例得到健康的心室激动模式，未观察到折返。在此，我们将诱导出折返的病例视为正类。将数据集划分为训练集和测试集后，我们在训练集中得到 40 个正病例（64 个负病例），在测试集中得到 10 个正病例（15 个负病例）。如图 3.8 所示，我们观察到瘢痕大小增大与折返发生之间的趋势，并且折返百分比最高的区域位于左心室靠近左前降支（LAD）的区域。

#figimg("3.8", [（左）129 个仿真心室激动序列中折返发生的分布。存在与不存在折返分别用 1 和 0 表示。瘢痕位置用具有最大瘢痕体积的 AHA 节段定义。（右）相关动脉中折返发生情况及发生频率的汇总。], "figures/ch3_fig3_8.svg", width: 96%)

我们的模型在所提供的带标签病例上进行二分类训练。104 个病例的训练时间为 1 分 37 秒。在 25 个测试病例上评估时，训练后模型的准确率为 $88.0%$，F1 分数为 $48.0%$。该模型对单个病例的预测时间为 $0.01$ 秒。

== 3.4　讨论

在本项目中，我们提出了一种用于心梗后患者双心室网格生成和快速心律失常风险评估的新方法。我们的工作在多个方面改进了 [14] 的工作。

我们采用了一套全面的工作流来处​​理和准备心脏成像数据，最终目标是创建患者个体化的心室三维模型。为实现这一目标，我们应用了若干关键步骤和方法。对 LV 使用 ADAS 软件进行自动轮廓生成，展示出很高的准确性，仅需极少的人工调整；而对 RV 则采用手动分割。对提取轮廓的细化、统一表面网格的生成以及逼真心肌纤维信息的引入，共同促成了详细三维模型的创建。

我们引入了多种增强技术来改进 LV 内瘢痕组织的表征。这些技术不仅提高了瘢痕建模的精度，还使人们能够探索多样的瘢痕几何以进行深入分析。首先，使用 FWHM 阈值方法表征 LV 内的瘢痕组织。为使瘢痕几何多样化，对每次 LGE MRI 扫描生成三种不同的瘢痕构型。其次，为进一步丰富每个网格内的瘢痕群体，开发了一种创新的人工瘢痕生成算法。

因此，我们创新的网格生成流水线成功产生了一系列多样化的患者个体化双心室网格，具有逼真的瘢痕几何，从而为通过机制性 EP 仿真评估心律失常风险提供了有价值的资源。由于时间限制，我们未能完成所有双心室群体的仿真；转而使用 [14] 已有的数据来构建心律失常风险预测模型。

我们的预测模型能够以高准确率对折返事件进行分类，但 F1 分数较低，这可能是由于数据集规模较小所致。模型架构的设计通过包含相对较少的可训练参数来考虑这一点。然而，考虑到训练样本数量有限，模型仍可能难以正确学习这些参数。从数据集中提取的输入特征数量较少可能是另一个潜在局限。我们相信，当应用于更大、更丰富的数据集时，模型性能将会提高。

此外，所提出模型的结构使其可以很容易地扩展为预测折返位置：只需在节点级而不是图级执行分类即可。

尽管存在这些局限，我们的模型能够比原始数值仿真显著更快地预测所关注的结果。通常，对于单个患者，使用与 [14] 类似的方法和计算资源，一次 EP 仿真可能需要超过 5 小时才能完成。相比之下，我们的 GCN 模型仅需 $0.01$ 秒即可预测心律失常的存在。这一预测时间的改进代表了五个数量级以上的加速。这在临床环境中尤为重要，因为决策可能对时间敏感，而强大的 HPC 资源未必可用。此外，快速预测时间对于进一步的計算研究也可能有利，例如生成大量虚拟病例群体，以研究参数推断并探索健康和患病患者队列中的趋势 [28, 29]。

总之，我们提出了一条新的心脏网格流水线和基于 ML 的预测模型，用于确定心梗后患者的心律失常风险。我们的流水线能够基于二维 LGE MRI 扫描重建个体化且生理上准确的人体心室三维网格。利用患者个体化的双心室网格，我们模拟了心室上的电传播，并确定了由折返引起的心律失常风险。我们的预测模型能够从机制性仿真中学习，并显著加快预测时间。这项工作为更准确、更快速的心律失常风险分层计算方法铺平了道路，有助于改善心梗后患者的治疗策略和长期结局。

== 3.5　致谢

本工作部分得到挪威研究理事会（303178、309762）的支持。仿真在 Sigma2（挪威高性能计算与数据存储国家基础设施）提供的资源上进行。

== 参考文献

#reflist((
  [DM Henkel, BJ Witt, BJ Gersh, SJ Jacobsen, SA Weston, RA Meverden, and VL Roger. Ventricular arrhythmias after acute myocardial infarction: a 20-year community study. *Am Heart J*, 151(4):806–812, 2006.],
  [DP Zipes and HJ Wellens. Sudden cardiac death. *Circulation*, 98:2334–2351, 1998.],
  [Yao Sun and Karl T. Weber. Infarct scar: a dynamic tissue. *Cardiovascular Research*, 46(2):250–256, 05 2000.],
  [William G Stevenson. Ventricular scars and ventricular tachycardia. *Transactions of the American Clinical and Climatological Association*, 120:403, 2009.],
  [I Kazbanov, K ten Tusscher, and A Panfilov. Effects of heterogeneous diffuse fibrosis on arrhythmia dynamics and mechanism. *Sci Rep*, 6:20835, 2016.],
  [F Leyva, A Zegard, O Okafor, and et al. Model-based feature augmentation for cardiac ablation target learning from images. *J Am Coll Cardiol*, 79:665–678, 2022.],
  [Thao P Nguyen, Zhilin Qu, and James N Weiss. Cardiac fibrosis and arrhythmogenesis: the road to repair is paved with perils. *Journal of molecular and cellular cardiology*, 70:83–91, 2014.],
  [Zachary Goldberger and Rachel Lampert. Implantable cardioverter-defibrillators: expanding indications and technologies. *JAMA*, 295(7):809–818, 2006.],
  [Douglas S Lee, Andrew D Krahn, Jeffrey S Healey, David Birnie, Eugene Crystal, Paul Dorian, Christopher S Simpson, Yaariv Khaykin, Douglas Cameron, Amir Janmohamed, et al. Evaluation of early complications related to de novo cardioverter defibrillator implantation: insights from the ontario icd database. *Journal of the American College of Cardiology*, 55(8):774–782, 2010.],
  [Hermenegild Arevalo, Gernot Plank, Patrick Helm, Henry Halperin, and Natalia Trayanova. Tachycardia in post-infarction hearts: insights from 3d image-based ventricular models. *PloS one*, 8(7):e68872, 2013.],
  [Hermenegild J Arevalo, Fijoy Vadakkumpadan, Eliseo Guallar, Alexander Jebb, Peter Malamas, Katherine C Wu, and Natalia A Trayanova. Arrhythmia risk stratification of patients after myocardial infarction using personalized heart models. *Nature communications*, 7(1):11437, 2016.],
  [Natalia A Trayanova. Learning for prevention of sudden cardiac death, 2021.],
  [AK Feeny, MK Chung, A Madabhushi, et al. Artificial intelligence and machine learning in arrhythmias and cardiac electrophysiology. *circ arrhythm electrophysiol* 13 (8): e7952, 2020.],
  [Mary M Maleckar, Lena Myklebust, Julie Uv, Per Magne Florvaag, Vilde Strøm, Charlotte Glinge, Reza Jabbari, Niels Vejlstrup, Thomas Engstrøm, Kiril Ahtarovski, et al. Combined in-silico and machine learning approaches toward predicting arrhythmic risk in post-infarction patients. *Frontiers in Physiology*, 12:745349, 2021.],
  [D Dalton, H Gao, and D Husmeier. Emulation of cardiac mechanics using graph neural networks. *Computer Methods in Applied Mechanics and Engineering*, 401:115645, 2022.],
  [Natalia A Trayanova, Dan M Popescu, and Julie K Shade. Machine learning in arrhythmia and electrophysiology. *Circulation research*, 128(4):544–566, 2021.],
  [RC Lozoya, B Berte, H Cochet, P Jais, N Ayache, and M Sermesant. Model-based feature augmentation for cardiac ablation target learning from images. *IEEE Trans Biomed Eng*, 66:30–40, 2019.],
  [Christophe Geuzaine and Jean-François Remacle. Gmsh: A 3-d finite element mesh generator with built-in pre-and post-processing facilities. *International journal for numerical methods in engineering*, 79(11):1309–1331, 2009.],
  [Jason D Bayer, Robert C Blake, Gernot Plank, and Natalia A Trayanova. A novel rule-based algorithm for assigning myocardial fiber orientation to computational heart models. *Annals of biomedical engineering*, 40:2243–2254, 2012.],
  [Gernot Plank, Axel Loewe, Aurel Neic, Christoph Augustin, Yung-Lin Huang, Matthias A.F. Gsell, Elias Karabelas, Mark Nothstein, Anton J. Prassl, Jorge Sánchez, Gunnar Seemann, and Edward J. Vigmond. The opencarp simulation environment for cardiac electrophysiology. *Computer Methods and Programs in Biomedicine*, 208:106223, 2021.],
  [Aurel Neic, Matthias A.F. Gsell, Elias Karabelas, Anton J. Prassl, and Gernot Plank. Automating image-based mesh generation and manipulation tasks in cardiac modeling workflows using meshtool. *SoftwareX*, 11:100454, 2020.],
  [Zhisong Fu, Robert M Kirby, and Ross T Whitaker. A fast iterative method for solving the eikonal equation on tetrahedral domains. *SIAM Journal on Scientific Computing*, 35(5):C473–C494, 2013.],
  [M Cerqueira, N Weissman, V Dilsizian, A Jacobs, S Kaul, W Laskey, D Pennell, J Rumberger, T Ryan, and M Verani. Standardized myocardial segmentation and nomenclature for tomographic imaging of the heart. *Circulation*, 105:539–542, 2002.],
  [Kirsten HWJ Ten Tusscher and Alexander V Panfilov. Alternans and spiral breakup in a human ventricular tissue model. *American Journal of Physiology-Heart and Circulatory Physiology*, 291(3):H1088–H1100, 2006.],
  [R. Coronel, F. J. Wilms-Schopman, L. R. Dekker, and M. J. Janse. Heterogeneities in [k+]o and tq potential and the inducibility of ventricular fibrillation during acute regional ischemia in the isolated perfused porcine heart. *Circulation*, 92:120–129, 1995.],
  [Thomas N. Kipf and Max Welling. Semi-supervised classification with graph convolutional networks, 2017.],
  [Diederik P. Kingma and Jimmy Ba. Adam: A method for stochastic optimization, 2017.],
  [S.A. Niederer, Y Aboelkassem, C.D. Cantwell, C Corrado, S Coveney, E.M. Cherry, T Delhaas, Fenton F.H., A.V. Panfilov, P Pathmanathan, G Plank, M Riabiz, C.H. Roney, R.W. Dos Santos, and L Wang. Creation and application of virtual patient cohorts of heart models. *Philos Trans A Math Phys Eng Sci*, 378(2173):20190558, 2020.],
  [S. A. Niederer, M. S. Sacks, M Girolami, and K Willcox. Scaling digital twins from the artisanal to the industrial. *Nat Comput Sci*, 1(5):313–320, 2021.],
))
