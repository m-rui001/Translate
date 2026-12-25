#import "../template.typ": *

= 第 15 章　用 k-means 聚类方法简化数值人体模型

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Kyoko Fujimoto、Leonardo M. Angelone、Sunder S. Rajan、Maria Ida Iacono]]

== 1　引言

计算模型被广泛用于确保磁共振成像 (MRI) 期间与射频 (RF) 相关的患者安全。它可以在解剖学详细的数值人体模型中评估射频功率吸收和比吸收率 (SAR)。此类评估对于植入式设备患者的安全尤其重要。

射频引起的加热取决于患者的身体特征 \[1\]，因此，预计人体数值模型足够详细，能够估计患者群体之间的差异；然而，耗时的模型生成过程阻碍了实现现实的安全评估。

数量有限的解剖学上真实的数值人体模型可用于研究和开发。目前可用的全身数值模型有 26-77 个解剖结构 \[2,3,4,5\]。之前的一项研究表明，三种不同的介电特性（肌肉、脂肪和肺）足以估计 5 毫米分辨率的 SAR \[6\]；然而，还有尺寸小于 5 毫米的可植入设备，可以植入非常薄的解剖结构，例如动脉和静脉。因此，可能需要更详细的模型来进行稳健的射频感应加热评估。此外，一项使用更高分辨率模型的研究表明，血管SAR可以比最大标准凝胶体模SAR值高出十倍\[7\]。了解数值模型简化​​的局限性不仅有助于减少模型生成分割所需的时间，而且有助于制造能够准确反映体内结果的标准体模。

在本研究中，我们使用 k 均值聚类方法（聚类分析中常用的矢量量化方法之一）来减少详细人体模型中具有不同介电特性的解剖结构类型的数量。然后我们研究了 SAR 相对于簇数量的差异。然后，通过计算选定动脉中五个支架轨迹的背景切向电场 (E #sub[tan])，使用简化模型来模拟射频暴露的测试场景。

== 2　方法

=== 2.1　k-means 聚类

k 均值聚类应用于 AustinMan 模型 \[5\] 的解剖结构的电导率和介电常数，该模型具有 MATLAB（The MathWorks Inc.，Natick，MA，美国）中的 61 个不同的解剖结构。模拟中使用了具有不同介电特性配置的 10 种模型变体：一种具有原始 61 个解剖结构和 51 种介电特性的完整模型，以及具有不同数量介电特性簇（k = 33、30、27、24、21、18、15、12 和 9）的九个模型。使用距离总和作为距离度量，并选择具有 33 个簇的模型作为起点，因为对于超过 34 个簇的数量，距离小于 0.5。k = 9 的聚类示例如图 1（a）所示。

#figimg("1", [(a) 基于绝对差之和的 k 均值聚类示例。不同的颜色代表不同的簇。计算的质心值用于模拟簇内的解剖结构。(b) 显示了具有完整属性和九个属性的分段模型的冠状视图], "figures/ch15_fig1.jpg", width: 84%)

=== 2.2　计算建模设置

计算建模设置是使用市售的有限差分时域平台 Sim4Life（瑞士苏黎世医疗科技公司）实现的。对长 700 毫米、直径 650 毫米、具有理想激励的 32 端口 16 梯级鸟笼线圈进行了建模。所有载流线圈结构都被建模为完美电导体（PEC）。通过向线圈提供 128 MHz 的连续正弦波来进行电磁模拟。

应用惠更斯方法 \[8\] 来促进完整模型和简化模型之间的公平比较。首先使用空载线圈计算入射场，然后使用 1 毫米各向同性网格计算人体模型内的电磁场。建模软件可以使用较粗糙的网格来估计电磁场，特别是使用聚类模型，这将减少计算负担。然而，为了促进完整模型和聚类模型之间的公平比较，本研究中使用了与 AustinMan 模型相同的分辨率来离散化模型。所有模型均在髋骨成像标志处进行模拟。

=== 2.3　SAR计算

通过计算完整模型和聚类模型之间的平均和最大百分比差异，比较单体素 SAR (SAR #sub[raw])、1 g 平均 SAR (SAR #sub[1g]) 和 10 g 平均 SAR (SAR #sub[10g]) 结果。通过 SAR 值的线性回归对每对进行体素比较。所有 SAR 值均根据模型的原始质量密度值计算，并标准化为等于 2 W/kg 的全身平均 SAR \[9\]。所有分析均在 MATLAB 中进行。

=== 2.4　血管内与支架相切的电场

为了模拟射频加热评估的测试案例，在 AustinMan 动脉的五个位置选择了支架轨迹，如 Fujimoto 等人所述。\[10\]。对升主动脉、肱动脉、股动脉、髂动脉和腘动脉的五个案例研究进行了分析。支架轨迹是根据每条血管的中心线创建的，该中心线是通过对选定的血管进行二值化并确定模型连续轴向切片的质心在 MATLAB 中计算得出的。然后将中心线导入 Sim4Life 以创建平滑的轨迹。使用 Sim4Life 中的 IMSAFE 模块沿每个轨迹计算 E #sub[tan] 值。对于每个簇数量，离线计算 E #sub[tan] 值的大小。

== 3　结果

每个 k 聚类模型的介电特性值由 k 质心确定。全模型和k = 9模型的聚类图和冠状切片示例如图1所示。图1（a）所示的质心分布在原始介电常数值从1（空气）到90（肾脏）和原始电导率值从0（空气）到2.1（脑脊液）的范围内。例如，通过这些质心，皮肤、肌肉、隔膜和肝脏成为 k = 9 聚类模型中的一簇。每个 SAR 图的最大强度投影表明，无论使用的介电特性数量如何，不同模型中的 SAR #sub[1g] 和 SAR #sub[10g] 图在质量上是相似的（图 2）。

#figimg("2", [使用具有完整、33 聚类和 9 聚类属性的模型进行模拟时得出的 SAR #sub[1g] 和 SAR #sub[10g] 的最大强度投影。三个 SAR #sub[1g] 和 SAR #sub[10g] 地图之间没有观察到主观差异], "figures/ch15_fig2.jpg", width: 62%)

平均和最大百分比差异（表 1）显示 SAR 的平均差异高达 15.3%。示例横截面（横向切片）SAR 图如图 3 所示。与皮肤上的完整模型相比，12 聚类模型估计了更高的 SAR #sub[raw] 值，而 SAR #sub[1g] 和 SAR #sub[10g] 的值相似。当与其余简化模型和完整模型进行比较时，观察到了这种趋势。将完整模型的 SAR 值与每个聚类模型的 SAR 值进行比较，结果表明所有聚类模型都与完整模型具有高度相关性（图 4）。在选定的支架路径中计算的 E#sub[tan] 值在完整模型和集群模型中相似（图 5）。

#tab("1", [完整和聚类 SAR raw、SAR 1g 和 SAR 10g 地图之间计算的平均值和最大值的百分比差异], [
  #set text(size: 8.0pt)
  #table(
  columns: (1fr,)*7,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[完整 SAR 地图与聚类 SAR 地图之间的百分比差异]], [#strong[]], [#strong[]], [#strong[]], [#strong[]], [#strong[]], [#strong[]], [#strong[\# 集群]], [#strong[SAR #sub[原始]]], [#strong[SAR #sub[1g]]], [#strong[SAR #sub[10g]]], [#strong[]], [#strong[]], [#strong[]], [#strong[平均值]], [#strong[最大]], [#strong[平均值]], [#strong[最大]], [#strong[平均值]], [#strong[最大]], [#strong[]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [33],
  [0.0%],
  [54.9%],
  [0.0%],
  [114.8%],
  [0.0%],
  [152.7%],
  [30],
  [0.2%],
  [56.9%],
  [0.2%],
  [114.8%],
  [0.1%],
  [152.7%],
  [27],
  [3.0%],
  [177.8%],
  [2.8%],
  [115.0%],
  [2.3%],
  [152.6%],
  [24],
  [2.7%],
  [53.8%],
  [2.5%],
  [115.1%],
  [2.1%],
  [152.6%],
  [21],
  [15.1%],
  [151.8%],
  [11.7%],
  [117.4%],
  [9.4%],
  [156.3%],
  [18],
  [15.3%],
  [168.9%],
  [11.8%],
  [116.5%],
  [9.3%],
  [156.6%],
  [15],
  [8.1%],
  [171.8%],
  [6.3%],
  [115.4%],
  [4.8%],
  [152.6%],
  [12],
  [12.0%],
  [183.7%],
  [10.0%],
  [118.0%],
  [8.0%],
  [153.9%],
  [9],
  [10.4%],
  [183.5%],
  [8.4%],
  [116.6%],
  [6.7%],
  [153.6%],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

#figimg("3", [完整模型和集群 k = 12 模型的横截面 SAR 地图。显示的切片包括完整模型和 12 聚类模型之间 SAR #sub[raw] 地图差异最大的体素（参见表 1）。最大的差异在于 AustinMan 手臂和躯干接触处的皮肤], "figures/ch15_fig3.jpg", width: 84%)

#figimg("4", [完整 SAR #sub[1g] 和 SAR #sub[10g] 值之间的散点图。线性拟合用线条和 R #super[2] 值显示。所有斜率值均接近 1。因此，每对之间存在一对一的相关性。33、30 和 15 聚类模型显示出特别高的相关性], "figures/ch15_fig4.svg", width: 62%)

#figimg("5", [计算通常植入短支架的选定血管路径上的 E #sub[tan]], "figures/ch15_fig5.jpg", width: 62%)

== 4　讨论

聚类分析表明，将介电特性的数量从 51 个（原始）减少到 30 个，对平均 SAR 结果的影响不到 0.2%。介电性能数量的进一步降低与平均和最大 SAR 差异不呈线性相关。k = 18 时，最大平均 SAR 差异为 15.3%。完整 SAR 值和 30 聚类 SAR 值之间的每个体素对高度相关。我们的结果表明，不仅减少了生成模型的分割时间，而且还使用了解剖结构较少的现有模型，从而减少了计算时间。

E #sub[tan] 结果（图 5）表明它们与簇的数量并不线性相关。换句话说，如升主动脉、髂动脉和股动脉轨迹所示，具有少量簇的模型可以像完整模型模拟一样估计 E #sub[tan] 结果。

本研究中的所有结果都是在髋骨标志处模拟的。由于电场分布根据暴露质量而变化，因此簇的最佳数量可能会根据成像地标而变化。这项研究的另一个局限性是仅研究了一组射频线圈尺寸和一个场强。正如之前的研究表明 \[11\]，两者都会影响场分布和由此产生的最佳簇数。

我们的 k 均值聚类方法仅基于介电特性。结合介电特性的位置可能有助于改进聚类模型。不同的方法（例如高斯隐马尔可夫随机场模型）可能能够帮助生成不仅基于介电特性而且基于相邻体素的空间约束的聚类模型。

== 5　结论

基于介电特性的简化数值模型可以显示等效的 SAR 结果。对聚类方法的进一步研究可以通过简化模型生成和减少计算时间来实现有效的 MRI 安全评估。

== 参考文献

#reflist((
  [Murbach, M., Cabot, E., Neufeld, E., et al. (2010). Local SAR enhancements in anatomically correct children and adult models as a function of position within 1.5 T MR body coil. Progress in Biophysics and Molecular Biology, 107 (3), 428–433.],
  [Christ, A., Kainz, W., Hahn, E. G., et al. (2010). The virtual family—Development of surface-based anatomical models of two adults and two children for dosimetric simulations. Physics in Medicine and Biology, 55, N23–N38.],
  [Nagaoka, T., Watanabe, S., Sakurai, K., et al. (2004). Development of realistic high-resolution whole-body voxel models of Japanese adult males and females of average height and weight, and application of models to radio-frequency electromagnetic-field dosimetry. Physics in Medicine and Biology, 49, 1–15.],
  [Visible Human Project.: https:\/\/www.nlm.nih.gov/research/visible/visible\_human.html.],
  [Massey, J. W., & Yilmaz, A. E. (2016). AustinMan and AustinWoman: High-Fidelity, anatomical voxel models developed from the VHP color images. Conference Proceedings: Annual International Conference of the IEEE Engineering in Medicine and Biology Society, 3346–3349.],
  [Homann, H., Börnert, P., Eggers, H., et al. (2011). Toward individualized SAR models and in vivo validation. Magnetic Resonance in Medicine, 66 (6), 1767–1776.],
  [Fujimoto, K., Angelone, L. M., & Lucano, E. et al. (2017) Conf. Proc. BMES/FDA.],
  [Benkler, S., Chavannes, N., & Kuster, N. (2009). Novel FDTD Huygens source enables highly complex simulation scenarios on ordinary PCs. Conf Proc IEEE APSURSI, 2009, 1–4.],
  [IEC 60601-2-33. (2010). Magnetic resonance equipment for medical diagnosis testing.],
  [Fujimoto, K., Angelone, M. L., Lucano, E., et al. (2018). Radio-frequency safety assessment of stents in blood vessels during magnetic resonance imaging. Frontiers in Physiology, 9, 1439.],
  [Fujimoto, K, Angelone, L. M., & Lucano, E., et al. (2017). Effect of simulation settings on local specific absorption rate (SAR) in different anatomical structures. In Proceedings of ISMRM Workshop on Ensuring RF Safety in MRI: Current Practices & Future Directions.]))
