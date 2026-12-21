#import "../template.typ": *

= 第 20 章　面向脑刺激 BEM-FMM 建模的通用头部模型预处理

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[William A. Wartman]]

== 1　引言

经颅磁刺激 (TMS) 是一种无创神经刺激方法，其中放置在受试者头部附近的线圈会在大脑内感应电流 \[7,10,13\]。然而，线圈和皮层之间的中间组织强烈影响感应电场（从而影响感应电流）。初级电场和头部组织之间相互作用的数值模拟对于预测总感应电场的行为并找到最终的激活位点是必要的。此外，广泛的受试者间差异导致实际场与使用通用头部模型计算的预期场强烈偏离。为了最大限度地减少模拟场和实际场之间的偏差，必须使用准确、高分辨率、特定于受试者的头部模型来计算模拟场。

Dropbox 存储库 \[2\] 中可供学术使用的 TMS 工具包（完整的计算代码和支持文档）就是这样一种 TMS 模拟器，它利用 \[4, 9\] 中描述的边界元快速多极方法 (BEM-FMM)。该工具包是为 MATLAB R2019a 编写的，依赖于图像处理工具箱、偏微分方程工具箱/天线工具箱以及统计和机器学习工具箱。其核心 FMM 方法是 \[3\] 的方法，经许可包含在可再发行软件包中。

该工具包使用户能够使用预定义或自定义的线圈 CAD 模型和特定主题的头部模型来模拟 TMS 行为。这些头部模型由一组嵌套的 3D 三角形网格组成，其中每个网格标记具有不同电特性的两个组织之间的边界（例如，一个网格遵循皮肤/颅骨边界，另一个网格遵循灰质 (GM)/白质 (WM) 边界）\[5\]。由于 BEM-FMM 算法直接根据这些界面上的感应电荷进行操作 \[8\]，因此它对于阻碍传统体积有限元法 (FEM) 模拟（包括相交网格）的几种常见网格缺陷具有鲁棒性。BEM-FMM 算法还支持计算任意靠近组织界面的位置处的净电场，其中 FEM 例程无法提供超过底层体积网格分辨率的场分辨率。

尽管 BEM-FMM 算法对常见网格缺陷具有鲁棒性，但软件工具包的当前实现仅适用于一种特定的网格划分方案：其中每个网格代表恰好两个组织之间的边界。这是 SimNIBS v2.1 管道 \[11, 12, 14, 15, 16, 17\] 的标准输出格式，它生成的网格体一层一层地叠在一起。例如，颅骨和脑脊液（CSF）之间的边界完全包围和包围CSF和灰质（GM）之间的边界，而GM又完全包围和包围灰质和白质（WM）之间的边界。本练习的目标是添加对第二个网格划分方案的支持，其中每个网格代表单个组织的整个外边界。采用这种网格划分方案的模型是 MIDA 模型，由 IT’IS 基金会创建 \[6\]

MIDA 头部模型包含 115 个 CAD 组织模型，总共有超过 1100 万个三角形面。该模型是根据一名 29 岁健康女性志愿者的扫描结果制作的。数据是通过多种医学成像方法编制的，包括 MRI、MRA 和 DTI。这些多样化的成像方法保证了至少一组图像中存在大多数组织的高对比度图像，并且图像分辨率接近500μm。特别注意获得神经组织和脉管系统的高对比度图像。整个数据集由三位专家使用手动和自动分割技术独立进行分割，并将他们各自的分割组合起来以产生高度准确的最终分割。然后将三角测量算法应用于生成的体素模型，以提取每个组织的三角形网格表面\[6\]。

模型组织的几种选择如图1和图2所示。1、2、3、4、5、6、7、8、9和10。使用的网格处理软件是开源的MeshLab v2016.12\[1\]。与使其能够在 BEM-FMM 工具包中使用的任务相关的模型的一些特征如下：

#glistx((
  [相邻网格通常在其界面处具有重合的三角形面。例如，观察图 1 和 2 中的 GM、CSF 和脉管系统。4、5 和 6。],
  [一些网格包括多个歧管表面。CSF 特别包括散布在整个颅骨体积中的大量封闭表面（见图 5 和 10）。]))

#figimg("1", [MIDA头部模型表皮网格], "figures/ch20_fig1.jpg", width: 84%)

#figimg("2", [MIDA 模型的选定网格位于皮下脂肪组织下方。肌肉显示为粉红色，骨骼显示为白色，腺体显示为绿色，粘膜显示为柠檬绿，软骨显示为橙色], "figures/ch20_fig2.jpg", width: 84%)

#figimg("3", [颅骨、椎骨和其他骨头（白色）；椎间盘（橙色）；静脉和动脉（蓝色和红色）；和脑神经（黄色）], "figures/ch20_fig3.jpg", width: 84%)

#figimg("4", [灰质（灰色）、脑脊液（浅黄色）、脑神经（深黄色）、静脉（蓝色）和动脉（红色）。注意 CSF、GM、静脉和动脉的紧密距离], "figures/ch20_fig4.jpg", width: 84%)

#figimg("5", [脑脊液网与所有其他组织隔离。注意小脑位置附近可见大量的小而孤立的隔室。另请注意 CSF 网顶部附近静脉的紧密通道（与图 4 相比）], "figures/ch20_fig5.jpg", width: 84%)

#figimg("6", [灰质（灰色）、动脉（红色）、静脉（蓝色）、脑神经和脊髓（黄色）。其他大脑小部件呈浅灰色], "figures/ch20_fig6.jpg", width: 84%)

#figimg("7", [白质（白色）、动脉（红色）、静脉（蓝色）、神经/脊髓（黄色）和其他小脑网（灰色）。注意小脑白质的非常精细的结构], "figures/ch20_fig7.jpg", width: 84%)

#figimg("8", [静脉（蓝色）、动脉（红色）和神经（黄色）与其他组织分离], "figures/ch20_fig8.jpg", width: 84%)

#figimg("9", [MIDA 头部模型的神经，具有视交叉和视束。前方向是朝向页面顶部，上方向是页面外], "figures/ch20_fig9.jpg", width: 84%)

#figimg("10", [与所有其他组织隔离的脑脊液网内部视图。注意大量的隔离隔间], "figures/ch20_fig10.jpg", width: 84%)

== 2　方法

=== 2.1　网格预处理

由于 MIDA 模型的组织网格通常不是嵌套的（即，给定的 MIDA 组织网格显式分割该网格与任何其他组织之间的每个边界），因此相邻的组织网格各自包含形成它们之间边界的面的副本。当两个相邻的组织网格同时加载时，它们的共享边界包括两组重合的小面，其中一组由每个组织网格贡献。这些重合的面必然共享重合的质心，这反过来又产生了使模拟结果无效的奇点。图 11 描述了三个假设网格（对象 1、对象 2 和对象 3）的这种情况。虽然对象 1 和对象 2 都分割了它们的共享边界，但为了简单起见，对象 3 没有明确地将其与对象 1 和 2 的边界分割。每个网格都被分配了一个默认的外部电导率，该电导率源自对周围组织的手动检查。

#figimg("11", [对象 3（具有内部电导率 σ #sub[3]）包围并包围对象 1（具有内部电导率 σ #sub[1]）和对象 2（具有内部电导率 σ #sub[2]），因此对象 1 和对象 2 最初将 σ #sub[3] 列为其各自网格中所有面的外部电导率。由于对象 1 和对象 2 均显式地分段了它们的相互接口，因此该接口最初包含两个对象贡献的重合面。在此示例中，对象 2 的接口分面副本已被删除，而对象 1 的分面副本保留。对象 1 界面处的小面仍将 σ #sub[1] 列为其内部电导率，但已将其外部电导率从 σ #sub[3] 更改为 σ #sub[2]], "figures/ch20_fig11.jpg", width: 84%)

MATLAB 统计和机器学习工具箱的函数 knnsearch 首先用于配对具有重合质心的面。每对中的一个面被指定为要保留的面，另一个被指定为要删除的面。将要保留的面的外电导率设置为等于要删除的面的内电导率，并且为要保留的面更新相关的对比度信息。对所有重合面对完成此过程后，与要删除的面相关的所有信息（例如，质心、面积、连通性）都将被删除，并且任何现在未引用的顶点将从顶点列表中清除（并且面连通性信息将根据需要进行更新）。

== 3　结果

最终的测试设置模拟了 TMS 配置，旨在针对 MIDA 模型的中央前回的运动手区域（手旋钮区域，\[18\]）。使用的线圈模型是具有圆形横截面导线的通用 8 字形线圈，如图 12 所示。该线圈近似于由时变电流 $frac(d I, d t) = 9.4 e 7 med A m p e r e s \/ italic(sec)$ 驱动的 16,000 个基本电流段。

#figimg("12", [本次测试采用的线圈模型], "figures/ch20_fig12.jpg", width: 84%)

使用 BEM-FMM 算法对 MIDA 模型进行预处理总共花费了大约 525 秒。在这 525 秒中，需要 138 秒来解决重合面。在最初的 11 M 个面中，大约 5.4 M 被移除，大约 5.6 M 保留。表 1 列出了与每个预处理步骤相关的时间。

#tab("1", [预处理时间], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*3,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[步骤说明]], [#strong[步长时间（秒）]], [#strong[刻面数]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [从磁盘加载所有网格],
  [48.16],
  [11,008,306],
  [计算面特征（例如法向量）],
  [84.89],
  [11,008,306],
  [指定初始电导率],
  [4.83],
  [11,008,306],
  [查找并解决重合面],
  [137.97],
  [11,008,306],
  [查找拓扑邻居（用于电荷低通滤波）],
  [30.08],
  [5,632,767],
  [查找 BEM-FMM 积分邻居],
  [17.52],
  [5,632,767],
  [评估邻域积分],
  [169.80],
  [5,632,767],
  [将数据保存到磁盘],
  [30.82],
  [5,632,767],
  [总预处理时间],
  [524.24],
  [],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

根据四个简单的几何规则，线圈模型位于头部模型上方：

#glistx((
  [线圈的中心线穿过手柄区域上的选定点。],
  [线圈的中心线垂直于皮肤表面。],
  [沿线圈中心线从线圈到皮肤表面的距离为10毫米。],
  [主场方向（线圈坐标系的 y 轴）大致垂直于目标点处中央前回图案的脑回冠和相关脑沟壁。]))

图 13 显示了该测试设置在 100 次 GMRES 迭代后的 BEM-FMM 收敛曲线，图 14 显示了前 15 次迭代的收敛曲线。在 15 次迭代内，相对残差远低于阈值 10 #super[−3]，表明 15 次迭代产生的结果在可接受的误差范围内。该测试在运行频率为 2.1 GHz、具有 256 GB RAM 的 32 核 Intel® Xeon® E5-2683 v4 CPU 上运行。在这台机器上，560 万个面进行 15 次 GMRES 迭代所需的总计算时间为 373 秒。

#figimg("13", [100 次 GMRES 迭代的收敛曲线], "figures/ch20_fig13.jpg", width: 84%)

#figimg("14", [15 次 GMRES 迭代的收敛曲线], "figures/ch20_fig14.jpg", width: 84%)

图15显示了灰质/脑脊液界面（a，c）和白质/灰质界面（b，d）处的电场模拟结果。图 15 (a, b) 显示了各个表面电场强度的热图（以 V/m 为单位）。图 15 (c, d) 显示了总电场的焦点估计。在这些图中，在总场强在该特定表面观察到的最大场强的 80% 到 100% 范围内的每个面上绘制了小蓝色球。我们看到，简单的几何线圈定位规则根本无法刺激所需区域，而是在远处脑沟而不是目标运动手区域产生局部最大值。这进一步强化了 TMS 应用特定主题头部建模的必要性。

#figimg("15", [表面场和焦点。(a)：灰质表面的电场强度（V/m）。(b)：白质表面的电场强度（V/m）。(c)：灰质表面的高场强位置（观察到的绝对最大场的 80-100%）。(d)：白质表面的高场强位置（观察到的绝对最大场的 80–100%）], "figures/ch20_fig15.jpg", width: 84%)

图 16、18 和 20 描绘了与 MIDA 受试者的 T1 MRI 数据共同配准的组织网格的横截面。这些横截面的平面穿过白质表面上出现最大电场强度的点。粉色球体绘制在每个 WM 面的中心，该面所经历的场强度在该表面上最大电场强度的 80-100% 范围内。图17和图19示出了图17和图19的最大场位置附近（即±10mm）的电场强度的等值线图。分别为16和18。

#figimg("16", [通过白质体积中最大电场位置的冠状横截面。彩色痕迹表示穿过横截面的组织网格的轮廓。在经历高场强的位置绘制粉红色小球（WM 体积中观察到的最大场的 80-100%）], "figures/ch20_fig16.jpg", width: 84%)

#figimg("17", [白质体积内最大电场位置附近电场强度的冠状平面等值线图。该图的边界对应于图16中的白框], "figures/ch20_fig17.jpg", width: 84%)

#figimg("18", [通过白质体积中最大电场位置的横截面。彩色痕迹表示穿过横截面的组织网格的轮廓。在经历高场强的位置绘制粉红色小球（WM 体积中观察到的最大场的 80-100%）], "figures/ch20_fig18.jpg", width: 84%)

#figimg("19", [白质体积内最大电场位置附近电场强度的横向平面等值线图。该图的边界对应于图18中的白框], "figures/ch20_fig19.jpg", width: 84%)

#figimg("20", [通过白质体积中最大电场位置的矢状面横截面。彩色痕迹表示穿过横截面的组织网格的轮廓。在经历高场强的位置绘制粉红色小球（WM 体积中观察到的最大场的 80-100%）], "figures/ch20_fig20.jpg", width: 84%)

== 4　结论

BEM-FMM TMS 建模工具包已与以前不受支持的头部网格方案兼容，其中每个网格对应于一个组织的整个外表面。使用 MIDA 头部模型对修改进行了测试，该模型采用了新支持的网格方案。使用 MIDA 模型成功执行了仿真，在 15 次 GMRES 迭代内实现了收敛。与新网格格式相关的性能损失仅发生在预处理阶段，对电场计算性能几乎没有影响。该工具包现在适用于更广泛的头部模型，并且对于网格通常具有重合面的模型更加稳健。

== 参考文献

#reflist((
  [Cignoni P, Callieri M, Corsini M, Dellepiane M, Ganovelli F, Ranzuglia G. (2008). MeshLab: an open-source mesh processing tool. Sixth Eurographics Italian Chapter Conference (pp. 129–136).],
  [Dropbox Repository (2019, November). TMS Modeling Package v1.1 Fall 2019. Online: https:\/\/www.dropbox.com/sh/0s0tl30a74wevr3/AAAEGu70k9Fx72hEkfdx3qfAa?dl=0.],
  [Gimbutas Z, Greengard L, Magland J, Rachh M, Rokhlin V. (2019). fmm3D documentation. Release 0.1.0. Online: https:\/\/github.com/flatironinstitute/FMM3D.],
  [Htet, A. T., Saturnino, G. B., Burnham, E. H., Noetscher, G., Nummenmaa, A., & Makarov, S. N. (2019a). Comparative performance of the finite element method and the boundary element fast multipole method for problems mimicking transcranial magnetic stimulation (TMS). Journal of Neural Engineering, 16, 1–13. https:\/\/doi.org/10.1088/1741-2552/aafbb9.],
  [Htet, A. T., Burnham, E. H., Noetscher, G. M., Pham, D. N., Nummenmaa, A., & Makarov, S. N. (2019b). Collection of CAD human head models for electromagnetic simulations and their applications. Biomedical Physics & Engineering Express, 6 (5), 1–13. https:\/\/doi.org/10.1088/2057-1976/ab4c76.],
  [Iacono, M. I., Neufeld, E., Akinnagbe, E., Bower, K., Wolf, J., Vogiatzis Oikonomidis, I., et al. (2015). MIDA: A multimodal imaging-based detailed anatomical model of the human head and neck. PLoS One, 10 (4), e0124126. https:\/\/doi.org/10.1371/journal.pone.0124126.],
  [Kobayashi, M., & Pascual-Leone, A. (2003). Transcranial magnetic stimulation in neurology. Lancet Neurology, 2 (3), 145–156. PMID: 12849236.],
  [Makarov, S. N., Noetscher, G. M., & Nazarian, A. (2015). Low-frequency electromagnetic modeling for electrical and biological systems using MATLAB (pp. 648). New York: Wiley. ISBN-10: 1119052564.],
  [Makarov, S. N., Noetscher, G. M., Raij, T., & Nummenmaa, A. (2018). A quasi-static boundary element approach with fast multipole acceleration for high-resolution bioelectromagnetic models. IEEE Transactions on Biomedical Engineering, 65 (12), 2675–2683. https:\/\/doi.org/10.1109/TBME.2018.2813261.],
  [McMullen D. (2017, November 11). NIMH non-invasive brain stimulation E-Field modeling workshop. Online: https:\/\/www.nimh.nih.gov/news/events/2017/brainstim/nimh-non-invasive-brain-stimulation-e-field-modeling-workshop.shtml.],
  [Nielsen, J. D., Madsen, K. H., Puonti, O., Siebner, H. R., Bauer, C., Madsen, C. G., Saturnino, G. B., & Thielscher, A. (2018). Automatic skull segmentation from MR images for realistic volume conductor models of the head: Assessment of the state-of-the-art. NeuroImage, 174, 587–598. https:\/\/doi.org/10.1016/j.neuroimage.2018.03.001.],
  [Opitz, A., Paulus, W., Will, S., Antunes, A., & Thielscher, A. (2015). Determinants of the electric field during transcranial direct current stimulation. NeuroImage, 109, 140–150. https:\/\/doi.org/10.1016/j.neuroimage.2015.01.033.],
  [Rossi, S., Hallett, M., Rossini, P. M., Pascual-Leone, A., & Safety of TMS Consensus Group. (2009 Dec). Safety, ethical considerations, and application guidelines for the use of transcranial magnetic stimulation in clinical practice and research. Clinical Neurophysiology, 120 (12), 2008–2039. https:\/\/doi.org/10.1016/j.clinph.2009.08.016.],
  [Thielscher, A., Antunes, A., & Saturnino, G. B. (2015). Field modeling for transcranial magnetic stimulation: A useful tool to understand the physiological effects of TMS? Conference Proceedings: Annual International Conference of the IEEE Engineering in Medicine and Biology Society, 222–225. https:\/\/doi.org/10.1109/EMBC.2015.7318340.],
  [Saturnino, G. B., Puonti, O., Nielsen, J. D., Antonenko, D., Madsen, K. H., & Thielscher, A. (2019a). SimNIBS 2.1: A comprehensive pipeline for individualized electric field modelling for transcranial brain stimulation. In S. Makarov, G. Noetscher, & M. Horner (Eds.), Brain and human body modeling. New York: Springer. ISBN 9783030212926.],
  [Saturnino, G. B., Madsen, K. H., & Thielscher, A. (2019b). Efficient electric field simulations for transcranial brain stimulation. bioRxiv, 541409. https:\/\/doi.org/10.1101/541409.],
  [Saturnino, G. B., Madsen, K. H., & Thielscher, A. (2019c Nov 6). Electric field simulations for transcranial brain stimulation using FEM: An efficient implementation and error analysis. Journal of Neural Engineering, 16 (6), 066032. https:\/\/doi.org/10.1088/1741-2552/ab41ba.],
  [Yousry, T. A., Schmid, U. D., Alkadhi, H., Schmidt, D., Peraud, A., Buettner, A., et al. (1997). Localization of the motor hand area to a knob on the precentral gyrus.A new landmark. Brain, 120, 141e57. https:\/\/doi.org/10.1093/brain/120.1.141.]))
