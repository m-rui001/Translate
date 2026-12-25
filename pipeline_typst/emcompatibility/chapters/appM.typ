#import "../template.typ": *
#import "../figures.typ": *

#h1[附录 M　经验法则]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  有时现在一个“还行”的答案比迟到一个“好”答案更重要。\ 
  ——埃里克·博加廷
]

本附录包含对每位 EMC 设计工程师有用的经验法则和简化、易记公式。

#h2[M.1　空气击穿电压]

$V approx 3 thin "kV/mm"$

图 M.1 表明，海平面空气击穿电压约为 5 kV/mm，5000 m 高度约为 3 kV/mm。为避免意外电压击穿，通常假设空气击穿电压为 3 kV/mm。

#fig("M.1", [帕邢原始曲线显示空气击穿电压与压力的关系 [1]], image("../figures/figM.1.svg", width: 64%))

#h2[M.2　方波谐波幅度]

假设：理想方波，上升/下降时间为 0 s，脉冲持续时间为 50%（见图 M.2）。

#eqn("M.1", $ V_(n,"RMS") approx 4/pi · 1/n · (V_"pp")/(2 sqrt(2)) approx (0.45 V_"pp")/n $)

其中：

#dlist((
  ([$V_(n,"RMS")$], [第 $n$ 次谐波正弦波的 RMS 值 [V]]),
  ([$V_"pp"$], [理想方波的峰峰值 [V]]),
))

$n = "奇次谐波"$（1、3、5……），对于理想方波信号，偶次谐波幅度为 0 V。

#fig("M.2", [理想方波及其前七次谐波], image("../figures/figM.2.svg", width: 56%))

#h2[M.3　达到期望电场强度的天线输入功率]

#eqn("M.2", $ P_t = (E · d)^2/(30 · G_"it") = (E · d)^2/(30 · 10^(G_"it" ["dBi"]/10)) $)

其中：

#dlist((
  ([$P_t$], [在距离 $d$ 处达到电场强度 $E$ 时发射天线输入端子的 RMS 输入功率（假设自由空间、视距、距离 $d$ 处于远场并沿发射天线主瓣方向且与发射天线极化匹配）[W]]),
  ([$E$], [电场 RMS 场强 [V/m]]),
  ([$G_"it"$], [发射天线相对于各向同性辐射器的增益（无量纲）]),
  ([$G_"it" ["dBi"]$], [发射天线相对于各向同性辐射器的增益 [dBi]]),
  ([$d$], [距发射天线的距离 [m]]),
))

#h2[M.4　数字信号带宽]

$B approx 0.35/t_"10%–90%"$

$B$ [Hz] 是数字信号频谱中最高显著频率，$t_"10%–90%"$ [s] 是数字信号从 10% 到 90% 的最小上升/下降时间。

#h2[M.5　传输线临界长度]

$l_"critical" > lambda/10$

长度超过信号波长 $lambda$ 十分之一的传输线不应再用集总 RLC 元件建模，而应使用其特性阻抗 $Z_0$ [Ω]。更多细节见第 66 页 7.2.3 节。

#h2[M.6　导线的特性阻抗]

$Z_0 approx 100 thin Omega "至" 150 thin Omega$

一对导线的典型特性阻抗 $Z_0$ [Ω] 为 100 Ω 至 150 Ω [3]。

#h2[M.7　单位长度电容]

$C' approx 50 thin "fF/mm"$

假设：小导线（例如 AWG26）或窄 PCB 走线（例如 0.25 mm），用塑料绝缘，正向和回流路径彼此靠近（$< 1$ mm）。更多细节见第 73 页 7.4 节。

#h2[M.8　单位长度电感]

$L' approx 1 thin "nH/mm"$

假设：小导线（例如 AWG26）或窄 PCB 走线（例如 0.25 mm）。该值表示环路单位长度电感：正向与回流路径的内、外及互感。更多细节见第 73 页 7.4 节。

#h2[M.9　CMOS 输入阻抗]

$R_"in" > 1 thin "G"Omega$，$C_"in" approx 5 thin "pF"$

集成 CMOS 电路的输入电容 $C_"in"$ [F] 常与驱动器输出附近的外部输出电阻 $R_"ext"$ [Ω] 组合使用，以控制数字信号的上升和下降时间（见图 M.3）。

#fig("M.3", [$R_"out"$ [Ω] 用于控制电压瞬态], image("../figures/figM.3.svg", width: 56%))

#h2[M.10　小环路中差模电流产生的电场]

#eqn("M.3", $ E_("DM,max") approx cases(
  (1.32 · 10^(-14) (I_"DM" f^2 A)/d & "无反射接地平面"),
  (2.64 · 10^(-14) (I_"DM" f^2 A)/d & "有反射接地平面（第 114 页图 9.7）"),
) $)

其中：

#dlist((
  ([$E_("DM,max")$], [远场测得、面积 $A$、周长 $< lambda\/4$ 的电小电流环路在差模电流 $I_"DM"$ 驱动下辐射的最大 RMS 场强 [V/m]（第 121 页 9.9.1 节）]),
  ([$I_"DM"$], [差模电流 RMS 值 [A]]),
  ([$f$], [正弦电流信号频率 [Hz]]),
  ([$A$], [电流环路面积 [m²]]),
  ([$d$], [到电流环路中心的距离 [m]]),
))

#h2[M.11　短电缆中共模电流产生的电场]

#eqn("M.4", $ E_("CM,max") approx cases(
  (0.63 · 10^(-6) (I_"CM" f l)/d & "无反射接地平面"),
  (1.26 · 10^(-6) (I_"CM" f l)/d & "有反射接地平面（第 114 页图 9.7）"),
) $)

其中：

#dlist((
  ([$E_("CM,max")$], [远场测得、长度 $l < lambda\/4$ 的电短电缆在共模电流 $I_"CM"$ 驱动下辐射的最大 RMS 场强 [V/m]（第 122 页 9.9.2 节）]),
  ([$I_"CM"$], [沿电缆共模电流 RMS 值 [A]]),
  ([$f$], [正弦电流信号频率 [Hz]]),
  ([$l$], [导体或传输线长度 [m]]),
  ([$d$], [到电缆中心的距离 [m]]),
))

#h2[M.12　电缆谐振时共模电流产生的电场]

#eqn("M.5", $ E_"max" approx cases(
  (60 I_"CM"/d & "无反射接地平面"),
  (120 I_"CM"/d & "有反射接地平面（第 114 页图 9.7）"),
) $)

其中：

#dlist((
  ([$E_"max"$], [阻抗匹配、极化匹配、视距路径下，由 $I_"CM"$ 驱动的谐振结构（在 $I_"CM"$ 频率处谐振）在距离 $d$ 处的最大 RMS 电场 [V/m]]),
  ([$I_"CM"$], [沿谐振结构流动的 RMS 共模电流 [A]]),
  ([$d$], [测量 $E_"max"$ 处距天线的距离 [m]]),
))

#h2[M.13　电缆谐振时共模电压产生的电场]

#eqn("M.6", $ E_"max" approx cases(
  (0.8 V_"CM"/d & "λ/2 偶极子，无反射接地平面"),
  (1.6 V_"CM"/d & "λ/2 偶极子，有反射接地平面（第 114 页图 9.7）"),
  (1.6 V_"CM"/d & "λ/4 单极子，无反射接地平面"),
  (3.2 V_"CM"/d & "λ/4 单极子，有反射接地平面（第 114 页图 9.7）"),
) $)

其中：

#dlist((
  ([$E_"max"$], [阻抗匹配、极化匹配、视距路径下，由 $V_"CM"$ 驱动的谐振结构（在 $V_"CM"$ 频率处谐振）在距离 $d$ 处的最大 RMS 电场 [V/m]]),
  ([$V_"CM"$], [驱动谐振结构的 RMS 共模电压 [V]]),
  ([$d$], [测量 $E_"max"$ 处距天线的距离 [m]]),
))

#h2[M.14　给定天线功率的电场强度]

#eqn("M.7", $ E = (sqrt(30 P_t G_"it"))/d = (sqrt(30 P_t 10^(G_"it" ["dBi"]/10)))/d $)

其中：

#dlist((
  ([$E$], [输入功率 $P_t$ 下距离发射天线 $d$ 处电场 RMS 场强（假设自由空间、视距、距离 $d$ 处于远场并沿发射天线主瓣方向且与发射天线极化匹配）[V/m]]),
  ([$P_t$], [发射天线的 RMS 输入功率 [W]]),
  ([$G_"it"$], [发射天线相对于各向同性辐射器的增益（无量纲）]),
  ([$G_"it" ["dBi"]$], [发射天线相对于各向同性辐射器的增益 [dBi]]),
  ([$d$], [距发射天线的距离 [m]]),
))

#h2[M.15　电化腐蚀]

为防止不同金属连接的电化腐蚀，不同金属的电化序电压差在受控环境中应 $<= 0.5$ V，在严酷环境中应 $<= 0.15$ V [2]。更多细节见第 311 页附录 H。

#h2[M.16　PCB 平面上的回流电流]

实心参考平面 PCB 上的回流路径 [3]：

#blist((
  [$f < 100$ kHz：回流电流散布在整个参考平面上。],
  [$f > 1$ MHz：回流电流直接在正向信号走线正下方流动。],
))

#h2[M.17　过孔电容与电感]

$C_"via" approx 0.4 thin "pF"$#footnote[$C_"via" approx 0.0555 eta'_r (h d_1)/(d_2 - d_1)$，其中 $h$ 为 PCB 厚度 [mm]，$d_1$ 为过孔焊盘直径 [mm]，$d_2$ 为反焊盘（焊盘与铜平面之间空隙区域）直径 [mm]，$C_"via"$ 为近似过孔电容 [pF] [4]。]，$L_"via" approx 1.2 thin "nH"$#footnote[$L_"via" approx h/5 · (1 + ln((4h)/d))$，其中 $h$ 为 PCB 厚度 [mm]，$d$ 为过孔内径 [mm]，$L_"via"$ 为近似过孔电感 [nH] [4]。]

#h2[参考文献]

#ref-entry[[1] Forecasting of High Voltage Insulation Performance: Testing of Recommended Potting Materials and of Capacitors. 1984. URL: https://ntrs.nasa.gov/api/citations/19840024610/downloads/19840024610.pdf.]
#ref-entry[[2] Jung-Chul (Thomas) Eun. Handbook of Engineering Practice of Materials and Corrosion. 1st edition. Springer Nature Switzerland AG, 2020.]
#ref-entry[[3] Dr. Todd H. Hubing. EMC Question of the Week: 2017–2020. LearnEMC, LLC, 2021.]
#ref-entry[[4] James A. McCall Stephen H. Hall Garret W. Hall. High-Speed Digital System Design - A Handbook of Interconnect Theory and Design Practices. John Wiley & Sons, Inc., 2000.]
