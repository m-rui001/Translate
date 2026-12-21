#import "../template.typ": *

= 第 5 章　用于经颅直流电刺激电场分析的分区计算脑模型

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[M. A. Callejón-Leblic、Pedro C. Miranda]]

== 1　引言

tDCS 是一种无创大脑调制技术，通过放置在头皮上的两个或多个电极向大脑输送小幅度电流，从而产生皮质兴奋性和抑制性塑性变化\[1\]。尽管神经调节在改善认知和运动功能以及治疗几种神经系统和神经精神疾病方面显示出了有希望的结果\[2,3,4\]，但该领域仍然面临一个主要缺点：由于受试者和研究之间的巨大差异而导致缺乏可重复性\[5\]。

事实证明，源自磁共振成像 (MRI) 的真实计算模型对于估计 EF 幅度和大脑分布非常有用，揭示了个体解剖结构的影响是受试者间变异的主要原因 \[6,7,8,9,10\]。除此之外，经典的电极放置标准（其中一个电极通常位于神经目标上方，另一个电极距离一定距离）在预测电极之间的浅表和深层区域中相似甚至更高的值时受到了质疑\[10,11,12,13,14\]。正是由于这个原因，EF 幅度与观察到的 tDCS 神经生理学效应之间的相关性仍然存在争议 \[15,16,17\]。最近的建模研究强调，tDCS 引起的 EF 的影响不仅取决于它们的大小，还取决于它们与特定皮质目标的相对方向 \[18,19,20\]。

本章的结构如下：第 2 节简要回顾了最近的工作，解决了建模的 EF 幅度和/或方向与刺激响应之间的复杂关系。基于\[21\]中之前的工作，Sect.图3描述了基于有限元法（FEM）获得计算分割大脑模型所遵循的建模框架，用于分析皮层上切向和法向EF分量的分布。第 4 节介绍了不同皮质区域的平均和峰值切向以及法向 EF 值的估计值以及 tDCS 临床应用中通常使用的四种不同的电极组合。第 5 节讨论了所分析的各种电极组合之间观察到的主要差异。最后，教派。6 结束本章。

== 2　EF 幅度和方向与 tDCS 生理效应之间的关系

tDCS 中电极放置的传统标准源于 Nitsche 等人进行的初步研究。仅在左 M1-右眶上区 (RSOA) 电极组合中发现运动诱发电位 (TMS-MEP) 的显着调制 \[22, 23\]。与此明显矛盾的是，当前 MRI 驱动的计算 EF 模型预测，电极之间的中层和深层大脑区域有相当大的 EF 分布，距离假定的目标区域相对较远 \[9,11,14,24,25\]。

正如动物和体外研究所证明的，神经元膜兴奋性的变化对 EF 相对于不同神经元区室的方向敏感 \[26,27,28\]。然而，考虑到高度复杂的人类皮质的复杂解剖结构，将这些结果外推到人类体内研究并不简单。图 1 显示了人类皮质层上 EF 矢量的说明性方案以及切向和法向 EF 分量的定义。最近整合组织和细胞水平的宏观和微观效应的多尺度模型揭示了体细胞极化和法向 EF 之间的高度相关性，无论电极组合如何\[29\]。

#figimg("1", [电场及其方向分量的示意图。(a) 组织水平的现实计算 EF 模型。(b) 皮质片切片上切向和法向 EF 分量的描述。(c) EF方向与细胞水平神经元结构形态之间的关系], "figures/ch05_fig1.jpg", width: 84%)

在人群水平上，最近的研究研究了模拟的 EF 幅度和/或方向与 tDCS 引起的兴奋效应之间的相关性，但结果看似不同。例如，据 Fitscher 等人报道。在\[30\]中，运动皮层多焦点 tDCS 估计的较低幅度和法向 EF 值并不能解释与标准左 M1-RSOA 电极组合相比观察到的兴奋性变化增加。最近在\[31\]中，Antonenko 等人。在阳极、阴极和假刺激条件下对 24 名健康参与者进行闭眼静息态功能共振成像时应用 tD​​CS，以获取标准大垫左 M1-RSOA 电极组合。在阳极和阴极条件下，EF 幅度与目标左中央前回的法向分量相比，与生理效应具有更好的相关性。在另一项最近的工作中，福斯特等人。\[32\]分析了 15 名志愿者在 15 分钟、1 mA 阳极和阴极刺激后的 TMS-MEP 兴奋性反应，其中两个不同方向的 5 cm × 7 cm 电极放置在左侧 M1 上：一个电极的长轴与内外方向对齐，另一个电极顺时针旋转 45°。第二个电极固定在对侧眶上区域。尽管代表性脑模型中的建模结果并未揭示这两个电极组合的 EF 方向相对于 M1 的显着差异，但仅在 45° 旋转电极下才表现出阳极和阴极条件下兴奋反应的显着增强。这一结果与 M1 和运动前区域较高的 EF 幅度有关。

然而，其他作者最近发现的证据表明 tDCS 兴奋性变化确实对 EF 相对于皮质表面的方向敏感。例如，在\[20\]中，Laakso 等人。测量了 28 名健康受试者在 20 分钟假手术或 1 mA 阳极 tDCS 刺激之前和之后的 MEP，其中使用大垫电极覆盖右侧运动皮层。对于具有最强和最弱 EF 的个体，观察到调制 MEP 的相反效果，分别显示与 TMS 热点附近的手旋钮区域的法向分量高度相关。在另一项研究中 \[18\]，Rawji 等人。通过比较在 M1 周围放置 7 cm 的两个小电极的两种不同的电极组合，比较了 22 名健康志愿者通过 TMS-MEP 测量的 tDCS 引起的变化：一个电极组合的电极对齐，以便在后前 (PA) 方向上垂直于中央沟引导电流，而另一个电极组合的电极在内侧外侧 (ML) 方向上平行于中央沟引导电流。PA 电极组合的 TMS-MEP 显着后效应与通常指向手部区域的预测电流密度相关，而 ML 电极组合的兴奋效应不存在与该区域的不均匀 EF 方向有关。同样在\[19\]中，Hannah 等人。证实并进一步推进了行为运动学习以及感觉运动皮层上两个 PA 和 ML 导向的电极组合的结果。

在本节中，我们总结了最近研究建模 EF 与 tDCS 神经生理学效应之间关系的研究得出的主要结果。可以看出，对于 EF 大小或基于方向的机制尚未达成共识。在实验试验中观察到的变异性可能是由于使用不同的刺激参数和电极组合以及不同的建模方法造成的。尽管如此，我们可以得出结论，计算 EF 模型对于提高我们对模拟 EF 幅度和方向与 tDCS 实验中观察到的刺激现象之间复杂关系的理解至关重要。在本章中，针对各种常见的 tDCS 临床电极组合，对代表性大脑模型上切向和法向 EF 分量的分布进行了计算分析。

== 3　tDCS 中的计算分割脑模型

=== 3.1　头部解剖

创建头部的真实计算模型的常见做法是根据个体解剖结构对 T1 和 T2 加权磁共振图像 (MRI) 进行分割。将 MRI 转换为 EF 分布的过程在 \[33\] 中有进一步解释。也就是说，基于大脑图谱的计算模型也引起了研究人员的兴趣，因为它们能够代表平均人类大脑。这就是本章将重点介绍的计算模型的情况，该模型基于 0.5 mm #super[3] ICBM152 V2009b 对称模板，该模板源自 152 名成人 MRI 扫描的非线性平均值，具有内部脑组织的高解剖细节 \[34\]。这里，SimNIBS \[35\]（v2.0，http:\/\/simnibs.de/）的早期版本采用了 Freesurfer (https:\/\/surfer.nmr.mgh.harvard.edu/)，据报道可以提供更高分辨率的皮质回和脑沟形态 \[36\]，用于分割并获得 ICBM152 内部脑组织的 3D 表面网格，例如灰质 (GM)、白质 (WM)、小脑和心室。关于非脑组织，Huang 等人。在\[37\]中，将同一模板的先前版本ICBM152 v6共同配准并重新切片到ICBM152 V2009b的相同MRI空间，该模板更好地保留了头皮和颅骨的解剖特征。通过人为地将所得的 MRI 与平均几个头部重叠，他们能够将视野 (FOV) 向下延伸到颈部，从而生成一个名为 ICBM-NY（纽约）头部模型的完整头部模型。Huang 等人提供的 ICBM-NY 分割掩模。在这里进行细分以获得外部头部组织（例如头皮、颅骨、眼球、气腔和脑脊液）的 3D 三角形表面网格。这些组织的非流形组装以及后处理操作，例如平滑、重新网格化和清洁小型解剖颅骨细节和其他组织不规则性，均在 Mimics 3-matic 软件（v16，https:\/\/www.materialise.com/es/medical/software/mimics）中手动进行。基于ICBM152模板得到的计算头模型如图2所示。

#figimg("2", [Huang 等人提供的基于 ICBM152 V2009b 模板和 ICBM152-NY 分割掩模的计算头模型视图。在\[37\]中。该模型包括不同的组织，如头皮、颅骨、椎骨、眼球、气腔、脑脊液、GM、WM、小脑、脑干和心室。使用 Mimics 3-matic 手动建模眼孔和枕骨大孔等颅骨开口], "figures/ch05_fig2.jpg", width: 84%)

=== 3.2　皮层分区

使用多模态神经影像研究和 EF 建模可能有助于识别 tDCS 中真正的目标皮质区域。因此，不同皮质或大脑区域的划分（通常称为脑分区\[38\]）可能有助于对传递到不同大脑亚结构的 EF 剂量进行有用的定量比较。许多神经影像和 EF 建模软件工具箱包括基于可用大脑图谱的大脑分区的特定标记工具。\[39\] 中报告的多模态分割被认为是迄今为止文献中最详细的分割之一，它源自人类连接组项目 1.0 版（HCP-MMP 1.0，https:\/\/balsa.wustl.edu/WN56）。它描述了每个半球 180 个区域，根据皮质解剖、功能和连接标准分为 22 个区域。在这项工作中，我们基于 Freesurfer 版本的 HCP-MMP 1.0 分区数据 \[40\] 在 ICBM152 模型中标记了这 22 个区域（见图 3）。表1列出了22个区域的名称，其中每个半球被分为6个主要部分，包括视觉皮层（VC）、体感和运动皮层（SMC）、听觉皮层（AC）、颞叶皮层（TC）、顶叶皮层（PC）和额叶皮层（FC）。

#figimg("3", [根据表 1 中的颜色代码，皮质分为每个半球 22 个皮质区域], "figures/ch05_fig3.jpg", width: 84%)

#tab("1", [HCP-MMP 1.0 中 22 个分区皮质区域的列表], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*2,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[皮层分区]], [#strong[分区皮质区域]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [视觉/枕叶皮层],
  [1. 初级视觉皮层：PVC],
  [],
  [2. 早期视觉皮层：EVC],
  [],
  [3. 背侧视觉通路皮层：DSVC],
  [],
  [4. 腹侧视觉通路皮层：VSVC],
  [],
  [5. MT+ 复合体邻近视觉区：MT+CNVA],
  [躯体感觉与运动皮层],
  [6. 躯体感觉与运动皮层：SMC],
  [],
  [7. 旁中央小叶与中扣带皮层：PLMC],
  [],
  [8. 前运动皮层：PMC],
  [],
  [9. 后岛盖皮层：POC],
  [听觉皮层],
  [10. 早期听觉皮层：EAC],
  [],
  [11. 听觉联合皮层：AAC],
  [],
  [12. 岛叶与额岛盖皮层：IFOC],
  [颞叶皮层],
  [13. 内侧颞叶皮层：MTC],
  [],
  [14. 外侧颞叶皮层：LTC],
  [顶叶皮层],
  [15. 颞顶枕交界区：TPOJ],
  [],
  [16. 顶上小叶皮层：SPC],
  [],
  [17. 顶下小叶皮层：IPC],
  [],
  [18. 后扣带皮层：PCC],
  [额叶皮层],
  [19. 前扣带与内侧前额叶皮层：ACMPC],
  [],
  [20. 眶额与极额叶皮层：OPFC],
  [],
  [21. 额下皮层：IFC],
  [],
  [22. 背外侧前额叶皮层：DLPC],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

=== 3.3　tDCS 电极组合

双极大垫盐水浸泡电极是 tDCS 临床试验中最常用的电极。阳极（兴奋性）和阴极（抑制性）刺激都是可能的，唯一的区别是所产生的 EF 的方向，而不是分布 \[41\]。如图 4 所示，考虑了由 7 cm × 5 cm 矩形、6 mm 厚的电极组成的四个双极电极组合。这使得能够分析 tDCS 临床应用中常见目标的各个皮质区域的 EF 分布：运动皮层（C3-右眶上区 RSOA）、背外侧前额叶皮层 (F3-RSOA)、视觉皮层 (Oz-Cz) 和听觉皮层 (T8-T7)。根据10-20 EEG系统确定这些位置的头皮坐标。

#figimg("4", [tDCS 临床应用中常用的电极组合：C3-RSOA、F3-RSOA、Oz-Cz 和 T8-T7。阳极（正极）为红色，阴极（负极）为蓝色], "figures/ch05_fig4.jpg", width: 84%)

=== 3.4　tDCS 的物理原理

tDCS 的物理原理是一个导电体体积，其表面附着有两个或多个电极 \[42\]。通过连接的电极注入的电流导致离子净流过头部组织，这可以用电场 $arrow(E)$ (V/m) 或电流密度 $arrow(J) = sigma arrow(E)$ (A/m #super[2]) 来描述。反过来，这些电流导致可兴奋神经元的膜电位发生变化，这些神经元的膜电位会被兴奋或抑制，具体取决于所施加的刺激（阳极或阴极）、感应电场的大小及其与目标神经节段的相对方向。

该生物电问题可以根据拉普拉斯方程进行数学建模，即 ∇ ∙ (σ ∇ phi) = 0，它为导电头部组织中的标量电势 Φ 提供了稳态解。由此，可以导出电场 $arrow(E) = arrow(- nabla 𝛷)$ 和电流密度 $arrow(J) = sigma arrow(E)$。所需的边界条件通常是 (i) 内部边界处法向电流密度的连续性，$- arrow(n) bullet (arrow(J_1) - arrow(J_2)) = 0 \;$ (ii) 外部边界处的电隔离，$- arrow(n) arrow(bullet J) = 0$；(iii) 通过电极注入恒定电流 I #sub[0] 的浮动电位边界条件：这样，在电极边界上施加恒定电压 V = V #sub[0]，使得总法向电流密度 $arrow(J)$ 等于比电流 I #sub[0]，即 $integral_(partial 𝛺) (- arrow(n) bullet arrow(J)) d S = I_0 .$

=== 3.5　有限元计算

鉴于人体头部和脑组织的解剖结构高度复杂，拉普拉斯方程的近似解只能通过使用有限元法（FEM）等数值计算技术来获得\[43\]。因此，FEM 软件（例如此处使用的 Comsol Multiphysics（v5.3a，www.comsol.com））为类似于头部解剖结构的四面体体积网格的每个节点处的电势 Φ 提供了解决方案（见图 5）。FEM 计算的另一个关键要素是头部组织的电导率 σ (S/m)，通常模拟为均匀各向同性导体体积。尽管对准确的电导率值存在争议，但最近的体内测量结果 \[44\] 显示与建模文献中常用的值相当一致，特别是对于 GM、WM 和头皮，如表 2 \[41\] 所示。

#figimg("5", [用于 FEM 计算的体积网格], "figures/ch05_fig5.jpg", width: 84%)

#tab("2", [不同头部组织的电导率值（S/m）], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*2,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[组织]], [#strong[电导率 σ（S/m）]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [头皮],
  [0.33],
  [颅骨],
  [0.008],
  [脑脊液（CSF）],
  [1.79],
  [灰质（GM）],
  [0.33],
  [白质（WM）],
  [0.15],
  [眼球],
  [1.5],
  [含气腔隙],
  [1×10#super[-14]],
  [海绵电极],
  [2],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

== 4　结果

=== 4.1　沿皮层深度的切向与法向电场分布

在皮质表面上计算的切向 $divides t arrow(E) divides$ 和法向 $divides n arrow(E) divides$ EF 分量如图 2 和 3 所示。图 6 和图 7 展示了临床试验中常用的 1 mA 注入电流和四个 tDCS 电极组合。为了比较，EF 组件通过每个电极组合获得的峰值进行标准化。每个组件、半球和电极组合的峰值如表 3 所示，并将在下一小节中讨论。

#figimg("6", [临床应用中常用的四个电极组合的切向 EF 分量的归一化幅度：C3-RSOA（第一行）、F3-RSOA（第二行）、Oz-Cz（第三行）和 T8-T7（第四行）], "figures/ch05_fig6.jpg", width: 84%)

#figimg("7", [临床应用中常用的四个电极组合的法向 EF 分量的归一化幅度：C3-RSOA（第一行）、F3-RSOA（第二行）、Oz-Cz（第三行）和 T8-T7（第四行）], "figures/ch05_fig7.jpg", width: 84%)

#tab("3", [常见电极组合的峰值切向与法向电场（V/m）], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*5,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[电极组合]], [#strong[左半球切向 $|t E|$]], [#strong[左半球法向 $|n E|$]], [#strong[右半球切向 $|t E|$]], [#strong[右半球法向 $|n E|$]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [C3-RSOA],
  [0.25],
  [0.39],
  [0.18],
  [0.27],
  [F3-RSOA],
  [0.20],
  [0.28],
  [0.21],
  [0.28],
  [Oz-Cz],
  [0.23],
  [0.29],
  [0.21],
  [0.29],
  [T8-T7],
  [0.29],
  [0.31],
  [0.19],
  [0.31],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

图 6 和图 7 显示了广泛分布在脑回的切向分量和主要集中在较深脑沟的法向分量的共存，正如文献\[41\]之前所强调的那样。CSF 的薄厚度和高电导率可以部分解释这种双重分布：当电流通过头部在两个电极之间到达 CSF 时，离子被驱动通过这个薄导电层。这种情况发生在最薄区域（脑回）的切向方向，而最深区域（脑沟）则垂直发生，这导致了皮质上这种特别有趣的切向和正态 EF 分布形式。还值得注意的是，与模仿人类头部的简化多层球体得出的结果不同，该结果显示切向 EF 分量主要分布在电极之间，而法向 EF 分量强烈限制在电极下方 \[45, 46\]，高度复杂的大脑的不规则解剖结构导致切向和法向 EF 热点分散在皮层上 \[13\]。

除了解剖学之外，电极的相对位置和电极间距离也构成了决定通过皮质表面的 EF 分布的关键变量 \[24,47,48,49,50,51\]。例如，例如，图6和图7显示C3-RSOA在整个左半球和右额叶皮层上表现出穿过皮层的大量分布的切向分量。这是由于阳极 C3 位于左半球中部，导致电流线通过头部组织流向 RSOA 处的阴极。另一方面，对于分析的第二个电极组合 F3-RSOA，通过将阳极从 C3 移动到 F3 来减少电极间距离，增强了电极之间额叶皮层中切向和法向 EF 的焦点。在 Oz-Cz 的情况下，由于阳极和阴极在正中矢状面上对齐，切向和法向 EF 在两个半球上分布更加对称，主要分布在顶叶和枕叶皮质上。最后，T8-T7（阳极和阴极相对放置）产生的 EF 模式主要局限于电极下方的颞叶皮层。

=== 4.2　不同皮层区域切向与法向电场的均值与峰值

如图 8 所示，计算了每个半球 22 个皮质区域的 4 个电极组合的平均切向 $divides t arrow(E) divides$ 和正常 $divides n arrow(E) divides$ EF 值：C3-RSOA、F3-RSOA、Oz-Cz 和 T8-T7。在大多数皮质区域，$divides t arrow(E) divides$ 的平均值略高于 $divides n arrow(E) divides$ 的平均值。所考虑的四个电极组合的皮层峰值列于表 3 中，并在图 9 中进行了比较。还应该指出的是，在 $divides t arrow(E) divides$ 的情况下，峰值通常是平均值的两倍，而对于 $divides n arrow(E) divides$，该比率约为平均值的四倍。然而，还发现了一些半球和电极组合特定的特征。

#figimg("8", [临床应用中通常使用的 4 个电极组合的 22 个半球皮质区域的平均切向和法向 EF 值 (V/m)：C3-RSOA、F3-RSOA、Oz-Cz 和 T8-T7。颜色代码同图3], "figures/ch05_fig8.jpg", width: 84%)

#figimg("9", [所分析的不同电极组合的模拟峰值切向和法向 EF 值。该图还描绘了左右半球均观察到峰值的皮质区域], "figures/ch05_fig9.jpg", width: 84%)

例如，正如预期的那样，由于其非对称配置，C3-RSOA 在左右半球上遇到了一些明显的差异。如图 8 所示，在 SMC、POC 和 DLPFC 等左半球区域计算出高于 0.10 V/m 的较高平均 $divides t arrow(E) divides$ 和 $divides n arrow(E) divides$ 值。$divides t arrow(E) divides$ 和 $divides n arrow(E) divides .$ 在阳极附近的左侧 IPC 上获得了 0.14 V/m 的最高值。相比之下，在右半球的大部分区域通常发现较低的平均 $divides t arrow(E) divides upright("and") divides n arrow(E) divides$ 值，这是由于 RSOA 电极下较厚的颅骨和充满空气的鼻窦所致。如图 9 所示，在靠近每个半球的阳极和阴极的左侧 IPC 和右侧 OPFC 上估计的 $divides t arrow(E) divides$ 峰值分别为 0.25 和 0.18 V/m。关于法向分量，在 POC 上预测约 0.4 V/m 的峰值位于左半球阳极底部边缘下方。此外，在右半球电极附近的 OPFC 上发现 $divides n arrow(E) divides$ 的峰值为 0.27 V/m。在 SMC 和 PMC 等区域计算出 0.2 和 0.25 V/m 的峰值。

与 C3-RSOA 相比，F3-RSOA 导致两个半球大部分皮质区域的平均 $divides t arrow(E) divides$ 和 $divides n arrow(E) divides$ EF 值低于 0.06 V/m。仅在额叶皮层区域发现了接近 0.08 V/m 的较高平均值。该电极组合展示的增强的焦点（尽管幅度较低）可以通过较小的电极间距离来解释。对于右侧和左侧 OPFC 上的 $divides t arrow(E) divides$ 和 $divides n arrow(E) divides$ 分别计算出约 0.20 和 0.28 V/m 的峰值。此外，在目标左 DLPFC 上估计峰值法向 EF 接近 0.28 V/m。

在 Oz-Cz 电极组合的情况下，在阳极 (Oz) 上边缘附近，左 DSVC 和左 IPC 的较高平均 $divides t arrow(E) divides$ 值分别为 0.15 和 0.13 V/m。对于平均 $divides n arrow(E) divides$ 值，在大多数皮质区域中发现略低于 0.10 V/m 的值，但在左侧和右侧 IPC 上发现了接近 0.14 V/m 的较高平均值。在视觉皮层区域（例如左 PVC 和右 EVC）计算出略高于 0.20 V/m 的 $divides t arrow(E) divides$ 峰值值。有趣的是，在左右 PCC 中都看到了高于 0.20 V/m 的 $divides n arrow(E) divides$ 峰值值，大约位于阳极和阴极之间的中间位置。

最后，在 T8-T7 的大多数皮质区域中发现平均 $divides t arrow(E) divides$ 和 $divides n arrow(E) divides$ 值低于 0.1 V/m。由于其特殊配置，两个电极均放置在对侧耳朵上方，因此在刺激电极附近的左右 IPC 上估计了 0.15 V/m 的较高平均值。在左半球，左 IPC 和 LTC 中分别发现约 0.3 V/m 的 $divides t arrow(E) divides$ 和 $divides n arrow(E) divides$ 峰值。阳极下方右侧 LTC 上的 $divides n arrow(E) divides$ 也估计有 0.3 V/m 的高峰值。

== 5　总结与讨论

已确认所有分析的电极组合的总体趋势，皮质回和脑沟上的切向和法向 EF 分别具有显着的解剖分布。电极之间的大多数皮质区域的 $divides t arrow(E) divides$ 平均值较高，这可以解释标准 tDCS 经常报告的低空间分辨率。相反，预测 $divides n arrow(E) divides$ 在电极边缘下方和靠近电极边缘的脑沟区域中的峰值 EF 值较高，具有一些电极组合特定的特征。

具体而言，C3-RSOA 在体感和运动皮层以及顶叶皮层附近的区域显示 $divides n arrow(E) divides$ 的最高峰值。阳极 C3 以下区域的 $divides n arrow(E) divides$ 值较高，这与最近强调法向 EF 分量与特定运动目标的相关性的研究结果一致 \[20, 29\]。然而，还必须注意的是，其他实验研究实际上发现 EF 幅度与脑回区域（例如左中央前回）的神经生理兴奋反应之间存在更大的相关性。对于法向分量，较大的受试者间变异性阻碍了与生理参数的相关性\[31\]。与这些结果一致，我们的结果还表明，回旋区域的 EF 幅度主要解释切向 EF，并且在平均大脑模型中观察到一致的较高平均回旋切向 EF 分布。

针对左侧 DLPC 的 F3-RSOA 电极组合表现出较低的 $divides t arrow(E) divides$ 和 $divides n arrow(E) divides$ 值，可能是由于电极下方存在充满空气的鼻窦和较厚的颅骨。在这个电极组合中观察到了限制在电极之间的额叶区域的更聚焦的 EF 模式，并且可以通过它们较短的电极间距离来解释。通过 OPFC 发现了 $divides t arrow(E) divides$ 和 $divides n arrow(E) divides$ 峰值值。这些结果可能证实了之前的建模研究，这些研究表明内侧前额叶皮层是 tDCS 中抑郁症的新目标 \[10\]。此外，之前分析受试者间变异性的建模工作也报告了与针对左运动皮层的经典 C3-RSOA 电极组合相比，F3-RSOA 受试者额叶皮质上的 EF 值差异更大 \[6\]。

关于 Oz-Cz，该电极组合在阴极下方的枕叶/视觉皮层区域显示了较高的平均和峰值 $divides t arrow(E) divides$ 值。有趣的是，在两个刺激电极之间的 PCC 中间也可以看到 $divides n arrow(E) divides$ 峰值，从而证实了 \[12\] 中先前的建模结果。

对于 T7-T8，先前对听觉 tDCS 的计算结果报告了刺激电极周围限制的电流密度的平均值较高 \[52\]。我们的结果与之前的结果一致，表明在刺激电极附近的听觉皮层和 LTC 区域，两个半球均受到较高的平均和峰值 $divides t arrow(E) divides$ 和 $divides n arrow(E) divides$ EF 值的刺激。最后，值得注意的是，所分析的四个电极组合中的三个，C3-RSOA、Oz-Cz 和 T8-T7，显示出比 IPC 更高的平均切向和法向 EF 值，这可能是由于局部 CSF 变薄所致。

== 6　结论

在本章中，我们对 tDCS 临床应用中常用的不同电极组合的代表性分割脑 FEM 模型上电场的切向和法向分量的分布进行了计算分析。结果证实了皮质上存在双重 EF 模式，该模式基于广泛的脑回分布的切向分量和脑沟限制的法向 EF 分量。一个悬而未决的问题是，EF 成分对皮质形态的这种明显依赖性是否是大垫 tDCS 报告的低焦点的原因，或者相反，它实际上是否需要显着的基于方向的机制来实现不同神经节段的刺激结果。因此，为了澄清这一争议，用生理测量验证计算 EF 模型至关重要。我们的分析有助于设计新的实验研究，从而更好地了解与 tDCS 中不同 EF 成分相关的潜在调节机制。

== 参考文献

#reflist((
  [Stagg, C. J., Antal, A., & Nitsche, M. A. (2018, September). Physiology of transcranial direct current stimulation. The Journal of ECT, 34 (3), 144–152.],
  [Truong, D. Q., & Bikson, M. (2018, September). Physics of transcranial direct current stimulation devices and their history. The Journal of ECT, 34 (3), 137–143.],
  [Morya, E., et al. (2019, November). Beyond the target area: An integrative view of tDCS-induced motor cortex modulation in patients and athletes. Journal of Neuroengineering and Rehabilitation, 16 (1), 1–29.],
  [Yavari, F., Jamil, A., Mosayebi Samani, M., Vidor, L. P., & Nitsche, M. A. (2018, February). Basic and functional effects of transcranial electrical stimulation (tES)—An introduction. Neuroscience and Biobehavioral Reviews, 85, 81–92.],
  [Bikson, M., et al. (2018, May). Rigor and reproducibility in research with transcranial electrical stimulation: An NIMH-sponsored workshop. Brain Stimulation, 11 (3), 465–480.],
  [Laakso, I., Tanaka, S., Mikkonen, M., Koyama, S., Sadato, N., & Hirata, A. (2016, August). Electric fields of motor and frontal tDCS in a standard brain space: A computer simulation study. NeuroImage, 137, 140–151.],
  [Ciechanski, P., Carlson, H. L., Yu, S. S., & Kirton, A. (2018, July). Modeling transcranial direct-current stimulation-induced electric fields in children and adults. Frontiers in Human Neuroscience, 12, 1–14.],
  [Mikkonen, M., Laakso, I., Tanaka, S., & Hirata, A. (2020, January). Cost of focality in TDCS: Interindividual variability in electric fields. Brain Stimulation, 13 (1), 117–124.],
  [Evans, C., Bachmann, C., Lee, J. S. A., Gregoriou, E., Ward, N., & Bestmann, S. (2020, January). Dose-controlled tDCS reduces electric field intensity variability at a cortical target site. Brain Stimulation, 13 (1), 125–136.],
  [Csifcsák, G., Boayue, N. M., Puonti, O., Thielscher, A., & Mittner, M. (2018, July). Effects of transcranial direct current stimulation for treating depression: A modeling study. Journal of Affective Disorders, 234, 164–173.],
  [Huang, Y., Dmochowski, J. P., Su, Y., Datta, A., Rorden, C., & Parra, L. C. (2013, December). Automated MRI segmentation for individualized modeling of current flow in the human head. Journal of Neural Engineering, 10 (6), 1–26.],
  [Rampersad, S. M., et al. (2014, May). Simulating transcranial direct current stimulation with a detailed anisotropic human head model. IEEE Transactions on Neural Systems and Rehabilitation Engineering, 22 (3), 441–452.],
  [Opitz, A., Paulus, W., Will, S., Antunes, A., & Thielscher, A. (2015, April). Determinants of the electric field during transcranial direct current stimulation. NeuroImage, 109, 140–150.],
  [Gomez-Tames, J., Asai, A., & Hirata, A. (2019, December). Significant group-level hotspots found in deep brain regions during transcranial direct current stimulation (tDCS): A computational analysis of electric fields. Clinical Neurophysiology, 131, 755–765.],
  [Bestmann, S., & Ward, N. (2017, July). Are current flow models for transcranial electrical stimulation fit for purpose? Brain Stimulation, 10 (4), 865–866.],
  [Peterchev, A. V. (2017, March). Transcranial electric stimulation seen from within the brain. eLife, 6, 1–3.],
  [Polanía, R., Nitsche, M. A., & Ruff, C. C. (2018, February). Studying and modifying brain function with non-invasive brain stimulation. Nature Neuroscience, 21 (2), 174–187.],
  [Rawji, V., et al. (2018, March). tDCS changes in motor excitability are specific to orientation of current flow. Brain Stimulation Basic Translation and Clinical Research in Neuromodulation, 11 (2), 289–298.],
  [Hannah, R., Iacovou, A., & Rothwell, J. C. (2019, May). Direction of TDCS current flow in human sensorimotor cortex influences behavioural learning. Brain Stimulation, 12 (3), 684–692.],
  [Laakso, I., Mikkonen, M., Koyama, S., Hirata, A., & Tanaka, S. (2019, December). Can electric fields explain inter-individual variability in transcranial direct current stimulation of the motor cortex? Scientific Reports, 9 (1), 1–10.],
  [Callejon-Leblic, M. A., & Miranda, P. C. (2019). A computational analysis of the electric field components in transcranial direct current stimulation. In: 41st Annual International Conference of the IEEE Engineering in Medicine and Biology Society (EMBC), Berlin, Germany, pp. 5913–5917, July 2019.],
  [Nitsche, M. A., & Paulus, W. (2000, September). Excitability changes induced in the human motor cortex by weak transcranial direct current stimulation. The Journal of Physiology, 527 (3), 633–639.],
  [Nitsche, M. A., et al. (2007, April). Shaping the effects of transcranial direct current stimulation of the human motor cortex. Journal of Neurophysiology, 97 (4), 3109–3117.],
  [Opitz, A., Yeagle, E., Thielscher, A., Schroeder, C., Mehta, A. D., & Milham, M. P. (2018, November). On the importance of precise electrode placement for targeted transcranial electric stimulation. NeuroImage, 181, 560–567.],
  [Huang, Y., & Parra, L. C. (2019, January). Can transcranial electric stimulation with multiple electrodes reach deep targets? Brain Stimulation, 12 (1), 30–40.],
  [Liu, A., et al. (2018, vs). Immediate neurophysiological effects of transcranial electrical stimulation. Nature Communications, 9 (1), 1–10.],
  [Chakraborty, D., Truong, D. Q., Bikson, M., & Kaphzan, H. (2018, August). Neuromodulation of axon terminals. Cerebral Cortex, 28 (8), 2786–2794.],
  [Rahman, A., et al. (2013, May). Cellular effects of acute direct current stimulation: Somatic and synaptic terminal effects. The Journal of Physiology, 591 (10), 2563–2578.],
  [Seo, H., & Jun, S. C. (2019, March). Relation between the electric field and activation of cortical neurons in transcranial electrical stimulation. Brain Stimulation, 12 (2), 275–289.],
  [Fischer, D. B., et al. (2017, August). Multifocal tDCS targeting the resting state motor network increases cortical excitability beyond traditional tDCS targeting unilateral motor cortex. NeuroImage, 157, 34–44.],
  [Antonenko, D., et al. (2019, September). Towards precise brain stimulation: Is electric field simulation related to neuromodulation? Brain Stimulation, 12 (5), 1159–1168.],
  [Foerster, Á., et al. (2019, March). Effects of electrode angle-orientation on the impact of transcranial direct current stimulation on motor cortex excitability. Brain Stimulation, 12 (2), 263–266.],
  [Miranda, P. C., Callejón-Leblic, M. A., Salvador, R., & Ruffini, G. (2018, December). Realistic modeling of transcranial current stimulation: The electric field in the brain. Current Opinion Biomedical Engineering, 8, 20–27.],
  [Fonov, V., Evans, A. C., Botteron, K., Almli, C. R., McKinstry, R. C., & Collins, D. L. (2011, January). Unbiased average age-appropriate atlases for pediatric studies. NeuroImage, 54 (1), 313–327.],
  [Windhoff, M., Opitz, A., & Thielscher, A. (2013, April). Electric field calculations in brain stimulation based on finite elements: An optimized processing pipeline for the generation and usage of accurate individual head models. Human Brain Mapping, 34 (4), 923–935.],
  [Nielsen, J. D., et al. (2018, July). Automatic skull segmentation from MR images for realistic volume conductor models of the head: Assessment of the state-of-the-art. NeuroImage, 174, 587–598.],
  [Huang, Y., Parra, L. C., & Haufe, S. (2016, October). The New York Head-A precise standardized volume conductor model for EEG source localization and tES targeting. NeuroImage, 140, 150–162.],
  [Eickhoff, S. B., Yeo, B. T. T., & Genon, S. (2018, November). Imaging-based parcellations of the human brain. Nature Reviews Neuroscience, 19 (11), 672–686.],
  [Glasser, M. F., et al. (2016, August). A multi-modal parcellation of human cerebral cortex. Nature, 536 (7615), 171–178.],
  [Mills, K. (2016). HCP-MMP1.0 projected on fsaverage. FigShare (dataset). https:\/\/doi.org/10.6084/m9.figshare.3498446.v2. Last access: December 2019.],
  [Miranda, P. C., Mekonnen, A., Salvador, R., & Ruffini, G. (2013, April). The electric field in the cortex during transcranial current stimulation. NeuroImage, 70, 48–58.],
  [Makarov, S. N., Noetscher, G. M., & Nazarian, A. (2016). Low-frequency electromagnetic modeling for electrical and biological systems using MATLAB. Hoboken: Wiley., ISBN: 978-1-119-05256-2.],
  [Makarov, S. N., et al. (2017, June). Virtual human models for electromagnetic studies and their applications. IEEE Reviews in Biomedical Engineering, 10, 95–121.],
  [Koessler, L., et al. (2017, February). In-vivo measurements of human brain tissue conductivity using focal electrical current injection through intracerebral multicontact electrodes. Human Brain Mapping, 38 (2), 974–986.],
  [Faria, P., Hallett, M., & Miranda, P. C. (2011 December). A finite element analysis of the effect of electrode area and inter-electrode distance on the spatial distribution of the current density in tDCS. Journal of Neural Engineering, 8 (6), 066017.],
  [Truong, D. Q., et al. (2014, July). Clinician accessible tools for GUI computational models of transcranial electrical stimulation: BONSAI and SPHERES. Brain Stimulation, 7 (4), 521–524.],
  [Ramaraju, S., Roula, M. A., & McCarthy, P. W. (2018, February). Modelling the effect of electrode displacement on transcranial direct current stimulation (tDCS). Journal of Neural Engineering, 15 (1), 1–7.],
  [Saturnino, G. B., Antunes, A., & Thielscher, A. (2015, October). On the importance of electrode parameters for shaping electric field patterns generated by tDCS. NeuroImage, 120, 25–35.],
  [Salvador, R., Wenger, C., Nitsche, M. A., & Miranda, P. C. (2015, November). How electrode montage affects transcranial direct current stimulation of the human motor cortex. In: Proceedings of the Annual International Conference of the IEEE Engineering in Medicine and Biology Society, EMBS, pp. 6924–6927.],
  [Bai, S., Dokos, S., Ho, K. A., & Loo, C. (2014, February). A computational modelling study of transcranial direct current stimulation montages used in depression. NeuroImage, 87, 332–344.],
  [Bikson, M., Datta, A., Rahman, A., & Scaturro, J. (2010, December). Electrode montages for tDCS and weak transcranial electrical stimulation: Role of ‘return’ electrode’s position and size. Clinical Neurophysiology, 121 (12), 1976–1978.],
  [Wagner, S., et al. (2014, February). Investigation of tDCS volume conduction effects in a highly realistic head model. Journal of Neural Engineering, 11 (1), 1–14.]))
