#import "../template.typ": *

= 第 23 章　复杂细胞拓扑稳态电流建模的边界元快速多极子方法示例

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Vishwanath Iyer、William A. Wartman、Aapo Nummenmaa、Sergey N. Makarov]]

== 1　引言

最近开发的边界元快速多极子方法或 BEM-FMM \[1, 2\] 的准静态公式基于以界面处感应电荷密度编写的积分方程，它与通用快速多极子方法自然耦合 \[3, 4\]。它有可能用于在细胞水平上对复杂的 3D 表面拓扑进行准静态电磁建模。在实践中，使用有限元方法或 FEM 对此类拓扑进行建模几乎是不可能的，特别是由于创建所需体积四面体网格的复杂性以及多个精细模型接头附近所需的高网格分辨率。

在本研究中，我们报告了 BEM-FMM 算法针对基于 CAD 的 SARS-CoV-2 刺突糖蛋白结构的经典（准）稳态电流建模的性能 \[5\]。这种结构是冠状病毒附着在目标物体上的机制的一部分，见图1a。目标对象本身不纳入本研究；仅报告和讨论了准静态建模的概念可能性和该方法的数值性能。

#figimg("1", [基于 CAD 的 SARS-CoV-2 刺突糖蛋白结构 \[5\]。不同蛋白质类型之间没有区别], "figures/ch23_fig1.jpg", width: 84%)

== 2　材料与方法

图 1b 显示了蛋白质 CAD 模型 \[5\]。据报道，SARS-CoV-2 病毒的总体粒径在 80-200 nm 范围内 \[6, 7\]，但图 1a 中显示的刺突糖蛋白结构要小得多，可能在 10-20 nm 范围内 \[8\]。蛋白质的电导率可能会有所不同\[9\]；我们假设蛋白质的宏观电导率接近于零，而周围体液的电导率为0.1 S/m。沿x轴施加幅度为1V/m的初级电场，如图1和2所示。分别为2和3。

#figimg("2", [CAD 对象表面的主入射电场和表面电荷密度分布（以 C/m #super[2] 为单位）], "figures/ch23_fig2.jpg", width: 84%)

#figimg("3", [CAD 对象表面外部的总电场分布（以 V/m 为单位）。注意显示放大场分布的插图], "figures/ch23_fig3.jpg", width: 84%)

整个曲面 CAD 模型有 234 万个面。发现九个面具有重合的面中心，尽管它们的顶点有些不同。在模拟之前，这些重复的面已从网格中删除。

== 3　结果

使用运行 MATLAB 2019b 的通用 Intel Xeon E5-2698 v4 CPU (2.10 GHz) Windows 服务器、256 GB RAM，执行 100 次 GMRES 迭代的数值解大约需要 10 分钟。迭代解最终的相对残差为4×10#super[−7]；电荷守恒定律满足在 10 #super[−5] 相对误差范围内。

图 2 显示了主电场的方向以及 CAD 对象表面上受外加电场影响的表面电荷密度分布（以 C/m #super[2] 为单位）。似乎不存在绝对电荷浓度最大的专用域。

同样，图 3 显示了 CAD 对象表面外侧的总电场分布（以 V/m 为单位）。一个可能有趣的观察结果是，蛋白质结构的某些垂直部分（图 3 中的插图）处的总电场变得相当大，这些部分在很大程度上仍然垂直于主场。关于表面场，模拟显示表面外部的总场可能超过主场高达 80 倍。需要进一步建模来证明这一结果的合理性。

表面外侧的法向场接近于零（这一事实也从当前的连续性条件得出），因此切向场几乎与总场重合。

我们进一步研究了相同的问题，但初级电场的方向不同。已经观察到类似的收敛结果，但场分布却截然不同。

== 4　讨论与结论

BEM-FMM 方法使我们能够使用通用 Windows 服务器在大约 10 分钟内对当前相当复杂的拓扑进行建模，并且具有高度的收敛精度。将不同的属性分配给微观结构的不同成分是很简单的。还可以多次克隆该结构并包括附近单元对象的效果。

事实上，所执行的建模任务仍然是纯粹的经典和“宏观”，不包括相关的量子效应。同时，它展示了通过 BEM-FMM 进行准静态建模的概念可能性，并展示了该方法的数值性能。

== 参考文献

#reflist((
  [Makarov, S. N., Noetscher, G. M., Raij, T., & Nummenmaa, A. (2018). A quasi-static boundary element approach with fast multipole acceleration for high-resolution bioelectromagnetic models. IEEE Transactions on Biomedical Engineering, 65 (12), 2675–2683. https:\/\/doi.org/10.1109/TBME.2018.2813261.],
  [Htet, A. T., Saturnino, G. B., Burnham, E. H., Noetscher, G., Nummenmaa, A., & Makarov, S. N. (2019a). Comparative performance of the finite element method and the boundary element fast multipole method for problems mimicking transcranial magnetic stimulation (TMS). Journal of Neural Engineering, 16, 1–13. https:\/\/doi.org/10.1088/1741-2552/aafbb9.],
  [Greengard, L., & Rokhlin, V. (1987). A fast algorithm for particle simulations. Journal of Computational Physics, 73 (2), 325–348. https:\/\/doi.org/10.1016/0021-9991(87)90140-9.],
  [Gimbutas, Z., Greengard, L., Magland, J., & Rachh, M. (2019). Rokhlin V. fmm3D Documentation. Release 0.1.0. 2019. Online: https:\/\/github.com/flatironinstitute/FMM3D],
  [Hernandez, J. (2020). Structure of the SARS-CoV-2 spike glycoprotein (closed state). Fri, 2020-03-13 12:38 PM. National Institutes of Health 3D Print Exchange. Online: https:\/\/3dprint.nih.gov/discover/3DPX-013123.],
  [Chen, N., Zhou, M., Dong, X., Qu, J., Gong, F., Han, Y., Qiu, Y., Wang, J., Liu, Y., Wei, Y., Xia, J., Yu, T., Zhang, X., & Zhang, L. (2020, Feb 15). Epidemiological and clinical characteristics of 99 cases of 2019 novel coronavirus pneumonia in Wuhan, China: a descriptive study. Lancet, 395 (10223), 507–513. Online: https:\/\/www.thelancet.com/action/showPdf?pii=S0140-6736%2820%2930211-7.],
  [Kim, J.-M., et al. (2020). Identification of Coronavirus Isolated from a Patient in Korea with COVID-19. Osong public health and research perspectives, 11 (1), 3–7. Online: https:\/\/www.ncbi.nlm.nih.gov/pmc/articles/PMC7045880/pdf/ophrp-11-3.pdf.],
  [Walls, A. C., Tortorici, M. A., Snijder, J., Xiong, X., Bosch, B.-J., Rey, F. A., & Veesler, D. (2017, Oct). Tectonic conformational changes of a coronavirus spike glycoprotein promote membrane fusion. Proceedings of the National Academy of Sciences, 114 (42), 11157–11162. https:\/\/doi.org/10.1073/pnas.1708727114. Online: https:\/\/www.pnas.org/content/pnas/114/42/11157.full.pdf],
  [Zhang, X. Y., Shao, J., Jiang, S. X., Wang, B., & Zheng, Y. (2015 Mar 27). Structure-dependent electrical conductivity of protein: Its differences between alpha-domain and beta-domain structures. Nanotechnology, 26 (12), 125702. https:\/\/doi.org/10.1088/0957-4484/26/12/125702.]))
