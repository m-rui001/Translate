#import "../template.typ": *

= 第 16 章　使用解剖学人体模型进行 3T MRI 系统的 FEM SAR 仿真

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Alexander Prokop、Tilmann Wittig、Abhay Morey]]

== 1　引言

比吸收率 (SAR)，即单位组织质量的耗散功率，用于量化人体暴露于 100 kHz 至 6 GHz 频率范围电磁场的情况。为了近似温升分布，通常对 1 g (SAR-1g) 或 10 g 的质量进行平均。IEC/IEEE 62704-1 标准 \[1\] 中定义了在直线六面体网格中使用时域有限差分 (FDTD) 方法或有限积分理论 (FIT) 计算确定电磁场后使用的平均程序。

然而，使用有限元方法 (FEM)，通常在非结构化（即四面体或弯曲单元网格）上计算电磁场，62704-1 平均程序对此不直接适用。因此，在IEC/IEEE 62704-4标准\[2\]中，定义了迭代采样过程。其输出可与 62704-1 平均程序一起使用。

下面，我们将展示这种为无线通信设备标准应用而开发的采样程序如何也适用于磁共振成像 (MRI) 系统等设备的其他场分布，对于这些设备，SAR 也是评估患者安全的重要量。

== 2　模拟设置

以全 3D 方式模拟 3 Tesla 的通用 MRI RF 线圈，并在 128 MHz 下谐振，并结合解剖学上正确的人体模型 (HBM)，即女性可见人体模型 \[3, 4\]；组织特性基于典型的 Gabriel \[5\] 参数，背景组织建模为脂肪（图 1）。线圈电容器在 3D 模型中由端口表示，因此可以在后处理中通过电磁电路联合仿真轻松调整线圈。在完整的模拟运行期间，相对粗糙的网格就足够了，因为不需要解析 HBM 的任何细节。结果字段记录在包含 HBM 的惠更斯盒中。

#figimg("1", [使用 HBM 进行 MRI 线圈设置], "figures/ch16_fig1.jpg", width: 84%)

下一步，获得的场将用作仅包含人体模型的模拟的等效场源 (EFS)。结果与完整模拟的一致性已得到验证，如\[6\]中所示。EFS已应用于网格步长为2毫米的FIT六面体时域模拟和约100万个四面体网格的FEM频域模拟。

SAR-1g 已在 2 毫米离散化网格上计算出 FIT，并使用不同的 FEM 采样步骤，缩放至可接受的 1 W 功率。

作为初始采样步骤，62704-4 \[2\] 建议保持在平均质量除以最大出现质量密度所得商的立方根以下，在我们的示例中，骨骼为 2000 kg/m #super[3]，从而产生 7.94 mm 的最大初始网格步长。我们选择初始网格步长为 5 毫米。

== 3　结果

下图显示了冠状截面中的 SAR-1g 分布。采用 5 毫米采样时，最大 SAR-1g 为 0.264 W/kg。图2a显示了具有最大值的平面；看到胃和肠之间的红点。对于 2 毫米采样，最大 SAR-1 g 为 0.37 W/kg，但位置不同。图 2b 显示胃/肠点仅出现小幅上升。在图中。从图3a和3b中，我们看到实际最大SAR-1g位置在右臂，其中图3a所示的5毫米采样结果仅具有0.123 W/kg的局部最大值。

#figimg("2", [(a) 左：SAR-1g，在 y = −65 处进行 5 毫米采样；(b) 右：SAR-1g，在 y = −65 处进行 2 毫米采样], "figures/ch16_fig2.jpg", width: 84%)

#figimg("3", [(a) 左：SAR-1g，在 y = 63 处进行 5 毫米采样；(b) 右：SAR-1g，在 y = 63 处进行 2 毫米采样], "figures/ch16_fig3.jpg", width: 84%)

图 4a 和 4b 显示 1 毫米采样 (0.341 W/kg) 和最大 SAR-1g 值和位置的 FIT 结果 (0.338 W/kg) 非常吻合。

#figimg("4", [(a) 左：SAR-1g，在 y = 63 处进行 1 毫米采样；(b) 右：根据 62704-1 在 y = 63 时来自 FIT 的 SAR-1g], "figures/ch16_fig4.jpg", width: 84%)

图 5 沿图 6 中的虚线比较了具有不同采样步骤的 FEM SAR-1g 与 FIT SAR-1g。

#figimg("5", [不同采样步骤的 FEM SAR-1g 与 FIT SAR-1g 沿 x = 30、y = 50 的直线进行比较], "figures/ch16_fig5.jpg", width: 84%)

#figimg("6", [用于在平面 y = 50 中进行比较的虚线], "figures/ch16_fig6.jpg", width: 84%)

如图 2a 所示，5 毫米采样在 z = 680 毫米附近显示出峰值，而在更精细的采样和 FIT 结果中不存在该峰值。FIT 的 1 毫米和 2 毫米采样结果存在一些微小偏差，具有合理的相对误差或在 SAR 非常低的区域。

== 4　SAR 分布剖面

图7、8和9显示了每个坐标方向的每个平面的最大SAR -1g，即图7显示了坐标x从-250到250（从右到左身体部分）处每个矢状平面中的最大SAR-1g，清楚地显示了右臂在x = -200处的最大值。这种表示可以称为 SAR 剖面，有助于定义 62704-4 中描述的子体积，以避免在低暴露区域进行精细采样。

#figimg("7", [SAR 剖面显示沿 x 的平面最大值], "figures/ch16_fig7.jpg", width: 84%)

#figimg("8", [SAR 剖面显示沿 y 的平面最大值], "figures/ch16_fig8.jpg", width: 84%)

#figimg("9", [显示沿 z 平面方向最大值的 SAR 剖面], "figures/ch16_fig9.jpg", width: 84%)

== 5　结论

调查表明，可以达成良好的一致，但在限制对次区域的评估时需要小心，如 62704-4 \[2\] 的第 6.2.2.2 e) 条所建议。这项工作中介绍的 SAR 配置文件在这里可能会有所帮助。调查案例表明，从初始采样开始，应选择至少足够大的子区域，以便在排除的区域中 SAR 分布低于全球最大值的 10%。

== 参考文献

#reflist((
  [IEC/IEEE 62704-1. (2017). Determining the peak spatial-average specific absorption rate (SAR) in the human body from wireless communications devices, 30 MHz to 6 GHz – Part 1: General requirements for using the finite-difference time-domain (FDTD) method for SAR calculations. www.iec.ch],
  [IEC/IEEE 62704-4. (2020). Determining the peak spatial-average specific absorption rate (SAR) in the human body from wireless communications devices, 30 MHz to 6 GHz – Part 4: General requirements for using the finite-element method for SAR calculations. www.iec.ch],
  [Yanamadala, et al. (2016). Multi-purpose VHP-female version 3.0 cross-platform computational human model. In EuCAP16, Davos, Switzerland, April 2016, pp. 1–5.],
  [Massey, J. W., Prokop, A., & Yılmaz, A. E. (2017). A comparison of two anatomical body models derived from the female Visible Human Project data. In: EMBC’17, Jeju Island, Korea, July 2017.],
  [Andreuccetti, D., Fossi, R., & Petrucci, C. (1997). An Internet resource for the calculation of the dielectric properties of body tissues in the frequency range 10 Hz–100 GHz. In IFAC-CNR, Florence (Italy). Based on data published by C. Gabriel et al. in 1996. \[Online\]. Available: http:\/\/niremf.ifac.cnr.it/tissprop/],
  [Prokop, A., Wittig, T., & Levine, S. (2018). Efficient computational investigation of implant RF safety with anatomical human models in MRI systems. In IEEE EMBC, Honululu, USA, July 2018.]))
