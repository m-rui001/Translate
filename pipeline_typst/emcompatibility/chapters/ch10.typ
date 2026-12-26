#import "../template.typ": *
#import "../figures.typ": *

#h1[第 10 章　趋肤效应]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  生活中没有什么可怕的东西，只有需要理解的东西。\ 
  现在正是多理解一些、以便少些恐惧的时候。\ 
  ——玛丽·居里
]

#h2[10.1　趋肤深度]

趋肤深度 $delta$ [m] 这一术语的介绍与定义（图 10.1）：

#blist((
  [#strong[导体。] 趋肤深度 $delta$ [m] 定义为：由于趋肤效应，电流密度从导体表面降到表面电流密度 $J_0$ [A/m²] 的 37% = $1/e = 1\/2.72$ 时距导体表面的距离。距导体表面距离 $d$ [m] 处的电流密度 $J_d$ [A/m²] 定义为 [2]：],
))

#eqn("10.1", $ |J_d| = |J_0| · e^(-d/delta) $)

其中：

#dlist((
  ([$|J_d|$], [距导体表面距离 $d$ 处电流密度的模 [A/m²]]),
  ([$|J_0|$], [导体表面电流密度的模 [A/m²]]),
  ([$d$], [距导体表面的距离 [m]]),
  ([$delta$], [趋肤深度 [m]]),
))

#blist((
  [#strong[屏蔽。] 设想一列场强为 $E_0$ [V/m]、$H_0$ [A/m] 的电磁平面波进入吸收材料（屏蔽层）。趋肤深度 $delta$ [m] 是电磁波穿过该吸收材料直到其场强降至 $E_0$ 或 $H_0$ 的 37% 时所必须行进的距离（图 10.2）。这意味着平面电磁波在行进距离 $delta$ 后，其功率降低了 $10 log_10 (1\/e^2) = 8.686$ dB。电磁平面波的衰减定义如下 [2]：],
))

#eqn("10.2", $ |E_d| = op("Re")(|E_0| · e^(-gamma d)) = op("Re")(|E_0| · e^(-alpha d) · e^(-j beta d)) = |E_0| · e^(-alpha d) = |E_0| · e^(-d/delta) $)
#eqn("10.3", $ |H_d| = op("Re")(|H_0| · e^(-gamma d)) = op("Re")(|H_0| · e^(-alpha d) · e^(-j beta d)) = |H_0| · e^(-alpha d) = |H_0| · e^(-d/delta) $)

其中：

#dlist((
  ([$|E_0|$], [电磁平面波进入屏蔽屏障表面时的电场强度 [V/m]]),
  ([$|H_0|$], [电磁平面波进入屏蔽屏障表面时的磁场强度 [A/m]]),
  ([$|E_d|$], [电磁平面波穿过屏蔽屏障距离 $d$ 后的电场强度 [V/m]]),
  ([$|H_d|$], [电磁平面波穿过屏蔽屏障距离 $d$ 后的磁场强度 [A/m]]),
  ([$gamma$], [屏蔽屏障材料的复传播常数 [1/m]]),
  ([$alpha$], [屏蔽屏障材料的衰减常数 [1/m]]),
  ([$beta$], [屏蔽屏障材料的相位常数（或相位因子）[rad/m]]),
  ([$d$], [距屏蔽屏障表面的距离 [m]]),
  ([$delta$], [趋肤深度 [m]]),
))

由式 10.2 和式 10.3 可知，趋肤深度 $delta$ [m] 定义为衰减常数 $alpha$ [1/m] 的倒数 [1]：

#eqn("10.4", $ delta = 1/alpha = 1/(omega sqrt((epsilon' mu' - epsilon'' mu'')/2 · (sqrt(1 + ((epsilon' mu'' + epsilon'' mu')/(epsilon' mu' - epsilon'' mu''))^2) - 1))) $)

其中：

#dlist((
  ([$omega$], [$2 pi f$ = 信号的角频率 [rad/s]]),
  ([$epsilon'$], [复介电常数（$epsilon = epsilon' - j epsilon''$）的实部 [F/m]]),
  ([$epsilon''$], [复介电常数（$epsilon = epsilon' - j epsilon''$）的虚部 [F/m]]),
  ([$mu'$], [复磁导率（$mu = mu' - j mu''$）的实部 [H/m]]),
  ([$mu''$], [复磁导率（$mu = mu' - j mu''$）的虚部 [H/m]]),
))

#fig("10.1", [趋肤深度 $delta$], fig-10-1())

#fig("10.2", [趋肤效应引起的电流密度 $J$ [A/m²]、电场强度 $E$ [V/m] 与磁场强度 $H$ [A/m] 的衰减], fig-10-2())

对于良导体（$sigma >> omega epsilon'$ 且 $epsilon'_r = 1.0$）且磁损耗可忽略（$mu'' = 0$），可写为 [2]：

#eqn("10.5", $ delta = sqrt(2/(omega mu'_r mu_0 sigma)) = 1/sqrt(pi f mu'_r mu_0 sigma) $)

其中：

#dlist((
  ([$delta$], [趋肤深度 [m]]),
  ([$omega$], [$2 pi f$ = 信号的角频率 [rad/s]]),
  ([$mu'_r$], [信号电流所流过或电磁波所穿行材料的相对磁导率 [1]]),
  ([$mu_0$], [$4 pi · 10^(-7) "H/m" = 12.57 · 10^(-7) "H/m"$ = 真空磁导率]),
  ([$sigma$], [信号电流所流过或电磁波所穿行材料的电导率 [S/m]]),
))

图 10.3 给出了银、铜、金、铝、镍、铁以及 316 不锈钢的一些趋肤深度示例值。计算铁磁金属（如镍、铁）的趋肤深度时，必须考虑以下几点：

#blist((
  [相对磁导率 $mu_r$ 取决于具体材料和合金。],
  [相对磁导率 $mu_r$ 取决于频率 $f$ [Hz] 和温度 $T$ [K]。],
))

#fig("10.3", [一些示例金属的趋肤深度。假设磁导率 $mu'_r$ 为常数。(a) 假定的电导率 $sigma$ 与磁导率 $mu'_r$ 表。(b) 趋肤深度 $delta$ 随频率 $f$ 的变化], image("../figures/fig10.3.png", width: 58%))

#h2[10.2　直流电阻与交流电阻]

任意导体的单位长度直流电阻 $R'_"DC"$ 与交流电阻 $R'_"AC"$ [Ω/m] 可写为 [2]：

#eqn("10.6", $ R'_"DC" = rho/A = 1/(sigma A) $)
#eqn("10.7", $ R'_"AC" = rho/A_"eff" = 1/(sigma A_"eff") $)

其中：

#dlist((
  ([$rho$], [导体材料的电阻率 [Ω·m]]),
  ([$sigma$], [导体材料的电导率 [S/m]]),
  ([$A$], [导体的截面积 [m²]]),
  ([$A_"eff"$], [电流有效流过的导体有效截面积 [m²]]),
))

对于直流电（DC，0 Hz），直流电流流过的截面积 $A_"eff"$ [m²] 等于导体截面积 $A$ [m²]。然而，对于频率为 $f$ [Hz] 的高频交流电，导体中电流产生的磁场迫使电流流向导体外表面，其结果是电流密度从导体芯部向导表面呈指数增长。信号频率 $f$ [Hz] 越高，电流有效流过的截面积 $A_"eff"$ [m²] 越小。

精确计算 $A_"eff"$ [m²] 很困难，但假设电流均匀分布在趋肤深度 $delta$ [m] 上，可以得到合理的近似。在 $D >> delta$ 的情况下，直径为 $D$ [m] 的圆导线（圆形导体）的近似有效面积 $A_("eff Wire")$ [m²] 可按下式计算：

#eqn("10.8", $ A_("eff Wire") approx A - A_"noCurr" = (D^2)/4 pi - ((D - 2 delta)^2)/4 pi = (D delta - delta^2) pi $)

其中：

#dlist((
  ([$A$], [直径为 $D$ 的圆导体的截面积 [m²]]),
  ([$A_"noCurr"$], [由于趋肤效应而无电流流过的导体近似截面积 [m²]]),
  ([$delta$], [趋肤深度 [m]]),
  ([$D$], [圆导体的直径 [m]]),
))

对于图 10.4 所示的 PCB 走线，有效面积 $A_("eff PCBtrace")$ [m²] 可近似计算为：

#fig("10.4", [利用趋肤深度 $delta$ 近似 $A_"eff"$], fig-10-4())

#eqn("10.9", $ A_("eff PCBtrace") approx A - A_"noCurr" = w h - (w - 2 delta)(h - 2 delta) = 2 delta (w + h) - 4 delta^2 $)

其中：

#dlist((
  ([$A$], [宽度 $w$、高度 $h$ 的 PCB 走线截面积 [m²]]),
  ([$A_"noCurr"$], [由于趋肤效应而无电流流过的导体近似截面积 [m²]]),
  ([$delta$], [趋肤深度 [m]]),
  ([$w$], [PCB 走线的宽度 [m]]),
  ([$h$], [PCB 走线的高度或厚度 [m]]),
))

图 10.5 给出了 PCB 走线与圆形铜导线的 $R'_"AC"$ [Ω/m] 对比。$R'_"AC"$ [Ω/m] 的计算是近似值，忽略了回流路径（邻近效应），并假设单根导体仅被空气包围。不过，该图可让人了解趋肤效应如何影响较高频率下的电阻。

#fig("10.5", [趋肤效应引起的电阻增大：PCB 铜走线（宽度 $w = 0.25$ mm、高度 $h = 35$ µm = 1 oz）与圆形铜导线（直径 $D = 1$ mm）对比], image("../figures/fig10.5.png", width: 78%))

#h2[10.3　表面电阻]

高度为 $h$ [m] 的薄层（如图 10.6 所示）的表面电阻（或薄层电阻）$R_s$ [Ω/□] 定义为 [4]：

#eqn("10.10", $ R_s = 1/(sigma h) $)

其中：

#dlist((
  ([$sigma$], [导体材料的电导率 [S/m]]),
  ([$h$], [薄导体层的高度或厚度 [m]]),
))

#fig("10.6", [高度 $h$、宽度 $w$、长度 $l$ 的薄片（薄层）。电流平行于长度 $l$ 流动（而非垂直于薄片）], fig-10-6())

对于良导体（$sigma >> omega epsilon'$）、磁损耗可忽略 $mu'' = 0$ 且处于高频（趋肤深度 $delta$ 远小于导体截面尺寸）时，导体薄层的厚度 $h$ [m] 可设为趋肤深度 $delta$ [m]，表面电阻 $R_s$ [Ω/□] 定义为 [3]：

#eqn("10.11", $ R_s = 1/(sigma delta) = sqrt((omega mu')/(2 sigma)) $)

其中：

#dlist((
  ([$sigma$], [导体材料的电导率 [S/m]]),
  ([$delta$], [趋肤深度 [m]]),
  ([$omega$], [$2 pi f$ = 信号的角频率 [rad/s]]),
  ([$mu'$], [$mu'_r mu_0$ = 施加外磁场时介质储存能量的能力 = 复磁导率（$mu = mu' - j mu''$）的实部 [H/m]]),
))

在高频下，电流在导体表面流动（趋肤效应），周长为 $p$ [m]、长度为 $l$ [m] 的导体的电阻可近似为：

#eqn("10.12", $ R approx R_s l/p = l/(sigma delta p) $)

其中：

#dlist((
  ([$R_s$], [导体材料的表面电阻 [Ω/□]]),
  ([$l$], [导体的长度 [m]]),
  ([$p$], [导体的周长 [m]]),
  ([$delta$], [趋肤深度 [m]]),
))

#h2[10.4　小结]

#blist((
  [#strong[良导体的趋肤深度 $delta$。]],
))

#eqn("10.13", $ delta = 1/sqrt(pi f mu'_r mu_0 sigma) $)

其中：

#dlist((
  ([$mu'_r$], [导体材料的相对磁导率 [1]]),
  ([$mu_0$], [$4 pi · 10^(-7) "H/m" = 12.57 · 10^(-7) "H/m"$ = 真空磁导率]),
  ([$sigma$], [导体材料的电导率 [S/m]]),
))

#blist((
  [#strong[电阻与频率。] 由于趋肤效应，导体电阻随频率升高而增大。作为近似，在趋肤深度 $delta$ [m] 远小于导体外部尺寸的情况下，可假设电流均匀分布在趋肤深度 $delta$ 上。],
  [#strong[表面电阻。] 良导体在高频下（趋肤深度 $delta$ 远小于导体截面尺寸）的表面电阻 $R_s$ [Ω/□]：],
))

#eqn("10.14", $ R_s = 1/(sigma delta) = sqrt((omega mu')/(2 sigma)) $)

其中：

#dlist((
  ([$sigma$], [导体材料的电导率 [S/m]]),
  ([$delta$], [趋肤深度 [m]]),
  ([$omega$], [$2 pi f$ = 信号的角频率 [rad/s]]),
  ([$mu'$], [$mu'_r mu_0$ = 施加外磁场时介质储存能量的能力 = 复磁导率（$mu = mu' - j mu''$）的实部 [H/m]]),
))

#h2[参考文献]

#ref-entry[[1] Arthur von Hippel. Dielectrics and Waves. Artech House, 1954.]
#ref-entry[[2] Clayton R. Paul. Introduction to electromagnetic compatibility. 2nd edition. John Wiley & Sons Inc., 2008.]
#ref-entry[[3] David M. Pozar. Microwave engineering. 4th edition. Newens, 2012.]
#ref-entry[[4] Brian C. Wadell. Transmission line design handbook. Artech House Inc., 1991.]
