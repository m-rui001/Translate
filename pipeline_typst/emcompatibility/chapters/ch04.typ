#import "../template.typ": *
#import "../figures.typ": *

#h1[第 4 章　频率与波长]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  如果你想探寻宇宙的奥秘，请从能量、频率和振动的角度去思考。\
  ——尼古拉·特斯拉
]

#h2[4.1　EMC 与频率]

一般来说，传导 EMC 发射与抗扰度测试的频率低于辐射 EMC 发射与抗扰度测试。

#blist((
  [#strong[传导射频发射。] 人们认为连接到电气设备的电缆可能充当天线（当设备向这些电缆感应传导发射时）。因此，设置传导射频发射限值是为了避免所连电缆（电源线、通信线）产生辐射。通常，传导射频发射规定的频率为 $f = 150 "kHz"$ 至 $30 "MHz"$ [1]。],
  [#strong[辐射射频发射。] 辐射射频发射往往出现在更高频率（兆赫兹范围，取决于设备的最大尺寸 [m]）。因此，监管机构通常规定 $f = 30 "MHz"$ 至 $f = 6 "GHz"$ 的射频辐射限值 [1]。],
  [#strong[传导射频抗扰度。] 如上所述，所连电缆被认为充当天线。因此，传导射频抗扰度测试用于评价电气与电子设备在受到射频场向所连电缆感应的传导骚扰时的功能抗扰度。传导射频抗扰度测试通常在 $f = 150 "kHz"$ 至 $80 "MHz"$ 频率范围内进行 [4]。],
  [#strong[辐射射频发射。] 辐射射频抗扰度测试旨在证明电气与电子设备在受到手机等无线设备以及其他辐射干扰时的抗扰度。辐射射频抗扰度测试通常在 $f = 80 "MHz"$ 至 $6 "GHz"$ 频率范围内进行 [3]。],
  [#strong[辐射磁场抗扰度。] 磁场抗扰度测试通常在电源频率下进行：50 Hz 与 60 Hz [5]。],
  [#strong[共模低频骚扰。] 在某些领域，还规定了 $f = 0 "Hz"$ 至 $f = 150 "kHz"$ 的传导 EMC 抗扰度测试 [2]。其目的是证明电气与电子设备在受到传导共模骚扰时的抗扰度，例如来自电源线电流、变频器以及接地系统中回流泄漏电流的骚扰。],
))

由国际电信联盟（ITU）管理的无线电频谱最高可达 3000 GHz#footnote[无线电波是频率任意低于 3000 GHz（3 THz）的电磁波，在空间中无需人工波导即可传播。3 THz 已经位于红外频段（300 GHz–430 THz）；可见光从 430 THz 开始。]，并划分为 12 个 ITU 频段。表 4.1 给出了 ITU 频段及其对应波长与典型应用。

#tab("4.1", [ITU 频段及其在自由空间中对应的波长 [11]], {
  datatable(
    ([频段编号], [符号], [频率范围], [对应波长], [应用示例]),
    (
      ("1", [极低频（ELF）], [3–30 Hz], [100 000–10 000 km], [潜艇通信]),
      ("2", [超低频（SLF）], [30–300 Hz], [10 000–1 000 km], [潜艇通信]),
      ("3", [特低频（ULF）], [300–3 000 Hz], [1 000–100 km], [矿井内通信、潜艇]),
      ("4", [甚低频（VLF）], [3–30 kHz], [100–10 km], [导航、时标信号、潜艇]),
      ("5", [低频（LF）], [30–300 kHz], [10–1 km], [导航、时标信号、AM 广播、业余无线电]),
      ("6", [中频（MF）], [300–3 000 kHz], [1 000–100 m], [AM 广播、业余无线电、雪崩信标]),
      ("7", [高频（HF）], [3–30 MHz], [100–10 m], [短波广播、业余无线电]),
      ("8", [甚高频（VHF）], [30–300 MHz], [10–1 m], [FM 广播、电视、飞机、业余无线电、气象无线电]),
      ("9", [特高频（UHF）], [300–3 000 MHz], [1–0.1 m], [WiFi、手机、蓝牙、GPS、电视]),
      ("10", [超高频（SHF）], [3–30 GHz], [100–10 mm], [WiFi、手机、射电天文、卫星]),
      ("11", [极高频（EHF）], [30–300 GHz], [10–1 mm], [天文、遥感、武器]),
      ("12", [至高频（THF）], [300–3 000 GHz], [1–0.1 mm], [THz 时域光谱、层析成像]),
    ),
    widths: (auto, 1.25fr, auto, auto, 1.6fr),
    size: 7.8pt,
  )
})

#h2[4.2　波长与频率]

#h3[4.2.1　任意介质中的波长]

正弦电磁波（图 4.1）的频率 $f$ [Hz] 与其波长 $λ$ [m] 具有如下关系 [6]：

#eqnlines("4.1", $ lambda = v/f = (2 pi)/beta \
  = 1/f sqrt((epsilon' mu' - epsilon'' mu'')/2 · (sqrt(1 + ((epsilon' mu'' + epsilon'' mu')/(epsilon' mu' - epsilon'' mu''))^2) + 1)) $)

#fig("4.1", [正弦波信号的波长 $lambda$], fig-4-1())

其中：

#dlist((
  ([$v$], [信号传播速度 [m/sec]]),
  ([$f$], [正弦信号频率 [Hz]]),
  ([$beta$], [传播常数 [1/m]；见式 7.53]),
  ([$epsilon'$], [波所穿过介质的复介电常数 $epsilon = epsilon' - j epsilon''$ 的实部 [F/m]]),
  ([$epsilon''$], [波所穿过介质的复介电常数 $epsilon = epsilon' - j epsilon''$ 的虚部 [F/m]]),
  ([$mu'$], [波所穿过介质的复磁导率 $mu = mu' - j mu''$ 的实部 [H/m]]),
  ([$mu''$], [波所穿过介质的复磁导率 $mu = mu' - j mu''$ 的虚部 [H/m]]),
))

#h3[4.2.2　绝缘介质中的波长]

对于绝缘体（$mu'_r = 1$）且介质损耗与磁损耗可忽略（$epsilon'' = 0$、$mu'' = 0$）的情况，频率为 $f$ [Hz] 的正弦电磁波的波长可写为：

#eqn("4.2", $ lambda = v/f = 1/(f sqrt(mu_0 epsilon_0 epsilon'_r)) = c/(f sqrt(epsilon'_r)) $)

其中：

#dlist((
  ([$v$], [信号传播速度 [m/sec]]),
  ([$f$], [正弦信号频率 [Hz]]),
  ([$c$], [$1 \/ sqrt(mu_0 epsilon_0) = 2.998 · 10^8 "m/sec"$ = 光速]),
  ([$mu_0$], [$12.57 · 10^(-7) "H/m"$ = 真空磁导率，绝对磁导率]),
  ([$epsilon_0$], [$8.854 · 10^(-12) "F/m"$ = 真空介电常数，绝对介电常数]),
  ([$epsilon'_r$], [相对介电常数，绝缘体的介电常数]),
))

#h3[4.2.3　真空中的波长]

对于真空（以及近似空气），正弦电磁波波长的计算简化为 [10]：

#eqn("4.3", $ lambda = c/f = 1/(f sqrt(mu_0 epsilon_0)) $)

其中：

#dlist((
  ([$c$], [$1 \/ sqrt(mu_0 epsilon_0) = 2.998 · 10^8 "m/sec"$ = 光速]),
  ([$f$], [正弦信号频率 [Hz]]),
))

#h3[4.2.4　良导体介质中的波长]

当正弦电磁波穿过良导体（是穿过而并非沿表面传播！例如穿过屏蔽层）且磁损耗可忽略（$mu'' = 0$）时，波长可按下式计算 [10]：

#eqn("4.4", $ lambda = sqrt((4 pi)/(f mu' sigma)) $)

其中：

#dlist((
  ([$f$], [正弦信号频率 [Hz]]),
  ([$mu'$], [$mu'_r mu_0$ = 复磁导率（$mu = mu' - j mu''$）的实部 [H/m]]),
  ([$sigma$], [波所传播介质的电导率 [S/m]]),
))

#h2[4.3　信号沿导线、电缆与 PCB 走线的波长]

必须理解，信号传播速度 $v$ [m/sec] 取决于电磁场传播所经过的传输介质。因此，具有相同频率 $f$ [Hz] 的同一信号，在裸导线（周围为空气）中的波长 $lambda$ [m] 与在电缆或 PCB 走线（周围为一种或多种绝缘材料）中的波长不同。沿导线、电缆与 PCB 走线传播的信号——其中介质损耗与磁损耗可忽略（$epsilon'' = 0$、$mu'' = 0$），且导体周围的材料假定为非磁性（$mu'_r = 1$）——其波长 $lambda$ 由下式给出 [9]：

#eqn("4.5", $ lambda = v/f = c/(f sqrt(epsilon_"reff")) = c/(f · "VF") $)

其中：

#dlist((
  ([$v$], [信号传播速度 [m/sec]]),
  ([$f$], [正弦信号频率 [Hz]]),
  ([$c$], [$2.998 · 10^8 "m/sec"$ = 光速]),
  ([$epsilon_"reff"$], [电磁场传播所经过材料的有效相对介电常数（介电常数）]),
  (["VF"], [速度因子]),
))

#h3[4.3.1　裸导线上的信号波长]

频率为 $f$ [Hz] 的信号沿裸导线（或周围为空气的天线）传播时，其波长 $lambda$ [m] 仅取决于光速 $c$ [m/sec] 与信号频率 $f$ [Hz]（$v = c$，因为 $epsilon'_r = 1$ 且 $mu'_r = 1$，因此 $"VF" = 1$）[9]：

#eqn("4.6", $ lambda_"blankwire" = c/f $)

其中：

#dlist((
  ([$c$], [$1 \/ sqrt(mu_0 epsilon_0) = 2.998 · 10^8 "m/sec"$ = 光速]),
  ([$f$], [正弦信号频率 [Hz]]),
))

#h3[4.3.2　电缆与 PCB 走线上的信号波长]

频率为 $f$ 的信号沿导线、电缆或印制电路板（PCB）走线传播时，其波长 $lambda$ 为 [9]：

#eqn("4.7", $ lambda_"cable/PCBtrace" = c/(f · sqrt(epsilon_"reff")) $)

其中：

#dlist((
  ([$c$], [$1 \/ sqrt(mu_0 epsilon_0) = 2.998 · 10^8 "m/sec"$ = 光速]),
  ([$f$], [正弦信号频率 [Hz]]),
  ([$epsilon_"reff"$], [电磁波传播所经过介质的有效介电常数（相对介电常数）]),
))

#fig("4.2", [传输线示例。(a) PCB 走线：微带线。(b) 双绞线电缆。(c) PCB 走线：带状线。(d) PCB 走线：带参考面的共面波导], fig-4-2())

有效介电常数 $epsilon_"reff"$ 定义为传输线的等效均匀介电常数，即使存在不同介质（例如微带线中的 FR-4 与空气；见图 4.2a）。对于电缆与 PCB，假定相对磁导率 $mu'_r$ 等于 1.0，因为绝缘材料是非磁性的。因此，速度因子（VF）主要取决于电磁波传播所经过的有效相对介电常数 $epsilon_"reff"$。有效介电常数 $epsilon_"reff"$ 的计算取决于绝缘材料和传输线的几何结构（例如排线、微带线、共面波导等），因为不同介质中电场线的数量取决于传输线的几何结构。图 4.2 展示了一些常见传输线，表 4.2 给出了对应的 $epsilon_"reff"$。

传输介质的速度因子（VF）是电磁信号波前穿过该介质的速度 $v$ [m/sec] 与真空中光速 $c = 2.998 · 10^8 "m/sec"$ 之比：

#eqn("4.8", $ "VF" = v/c $)

因此，速度因子（VF）越小，波长 $lambda$ [m] 也越小。

在进行 EMC 发射测量与故障排查时，常常需要确定频率为 $f$ [Hz] 的某种非预期骚扰的波长 $lambda$ [m]，因为一旦知道了骚扰的波长，就可以寻找该骚扰的潜在天线（例如寻找长度为 $l = lambda/4$ 或 $l = lambda/2$ 的电缆）。表 4.3 给出了不同 $epsilon_"reff"$ 的速度因子以及在给定频率 $f$ [Hz] 下对应的波长 $lambda$ [m]。

#tab("4.2", [不同传输线与绝缘材料的近似速度因子（VF）。$epsilon_"reff"$ 的计算依据：[7, 8, 12]], {
  datatable(
    ([材料], [$epsilon_r$], [传输线], [$epsilon_"reff"$], [VF]),
    (
      ([#grid(columns: 1)[FR-4（PCB 用玻纤环氧树脂）]], [4.5], [微带线（$w = 0.3 "mm"$，$h = 0.5 "mm"$）], [3.1], [0.57]),
      ([], [], [带状线（FR-4 环氧树脂内）], [4.5], [0.47]),
      ([], [], [共面波导（$w = 0.3 "mm"$，$h = 0.5 "mm"$，$s = 0.5 "mm"$）], [3.0], [0.58]),
      ([聚乙烯（PE）], [2.26], [双绞线电缆], [2.26], [0.67]),
      ([], [], [排线], [1.3], [0.88]),
      ([聚氯乙烯（PVC）], [3.0], [双绞线电缆], [3.0], [0.58]),
      ([], [], [排线], [1.5], [0.82]),
      ([#grid(columns: 1)[聚四氟乙烯（PTFE、特氟龙）]], [2.1], [双绞线电缆], [2.1], [0.69]),
      ([], [], [排线], [1.3], [0.88]),
      ([], [], [同轴电缆], [2.1], [0.69]),
    ),
    widths: (1.35fr, auto, 2fr, auto, auto),
    size: 8pt,
  )
})

#tab("4.3", [给定频率 $f$ [Hz] 和介电常数 $epsilon'_r$ 时的波长 $lambda$ [m]], {
  datatable(
    ([频率 [Hz]], [$lambda$ [m] 自由空间 $epsilon_r = 1$], [$lambda$ [m] $epsilon_r = 1.5$，VF = 0.82], [$lambda$ [m] $epsilon_r = 3.0$，VF = 0.58], [$lambda$ [m] $epsilon_r = 4.5$，VF = 0.47]),
    (
      ([1 Hz], [300 000 000], [246 000 000], [174 000 000], [141 000 000]),
      ([10 Hz], [30 000 000], [24 600 000], [17 400 000], [14 100 000]),
      ([100 Hz], [3 000 000], [2 460 000], [1 740 000], [1 410 000]),
      ([1 kHz], [300 000], [246 000], [174 000], [141 000]),
      ([10 kHz], [30 000], [24 600], [17 400], [14 100]),
      ([100 kHz], [3 000], [2 460], [1 740], [1 410]),
      ([1 MHz], [300], [246], [174], [141]),
      ([10 MHz], [30], [25], [17], [14]),
      ([100 MHz], [3.0], [2.5], [1.7], [1.4]),
      ([1 GHz], [0.30], [0.25], [0.17], [0.14]),
      ([10 GHz], [0.030], [0.025], [0.017], [0.014]),
      ([100 GHz], [0.0030], [0.0025], [0.0017], [0.0014]),
      ([1 THz], [0.00030], [0.00025], [0.00017], [0.00014]),
    ),
    widths: (auto, 1.1fr, 1.3fr, 1.25fr, 1.25fr),
    size: 8pt,
    align-x: center,
  )
})

#h3[4.3.3　小结]

#blist((
  [#strong[波长。] 频率为 $f$ [Hz] 的正弦信号的波长 $lambda$ [m] 取决于电磁波传播所经过的介质，因为传播速度 $v$ [m/sec] 随介电性质与磁性质 $epsilon$ [F/m]、$mu$ [H/m] 而改变。],
  [#strong[沿导体的信号波长。]],
))
#eqn("4.9", $ lambda = v/f = c/(f sqrt(epsilon_"reff")) $)
其中：
#dlist((
  ([$v$], [信号传播速度 [m/sec]]),
  ([$f$], [正弦信号频率 [Hz]]),
  ([$epsilon_"reff"$], [电磁波传播所经过介质的有效介电常数（相对介电常数）]),
))
#blist((
  [#strong[自由空间中电磁波的波长。]],
))
#eqn("4.10", $ lambda = c/f $)
其中：
#dlist((
  ([$c$], [$1 \/ sqrt(mu_0 epsilon_0) = 2.998 · 10^8 "m/sec"$ = 光速]),
  ([$f$], [正弦电磁波频率 [Hz]]),
))

#h2[参考文献]

#ref-entry[[1] CISPR 32 Electromagnetic compatibility of multimedia equipment – Emission requirements. International Electrotechnical Commission (IEC). 2015.]
#ref-entry[[2] Electromagnetic compatibility (EMC) - Part 4–16: Testing and measurement techniques - Test for immunity to conducted, common mode disturbances in the frequency range 0 Hz to 150 kHz. International Electrotechnical Commission (IEC). 2015.]
#ref-entry[[3] Electromagnetic compatibility (EMC) - Part 4–3: Testing and measurement techniques - Radiated, radio-frequency, electromagnetic field immunity test. International Electrotechnical Commission (IEC). 2020.]
#ref-entry[[4] Electromagnetic compatibility (EMC) - Part 4–6: Testing and measurement techniques - Immunity to conducted disturbances, induced by radio-frequency fields. International Electrotechnical Commission (IEC). 2013.]
#ref-entry[[5] Electromagnetic compatibility (EMC) - Part 4–8: Testing and measurement techniques - Power frequency magnetic field immunity test. International Electrotechnical Commission (IEC). 2009.]
#ref-entry[[6] Arthur von Hippel. Dielectrics and Waves. Artech House, 1954.]
#ref-entry[[7] Peter Lefferson. “Twisted Magnet Wire Transmission Line”. In: IEEE Transactions on parts, hybrids, and packaging Vol. PHP-7.No. 4 (1971).]
#ref-entry[[8] R. Majidi-Ahy M. Riaziat I.J. Feng and B.A. Auld. “Single-mode operation of coplanar waveguides”. In: Electronic Letters (No. 24 Nov. 19, 1987).]
#ref-entry[[9] Clayton R. Paul. Introduction to electromagnetic compatibility. 2nd edition. John Wiley & Sons Inc., 2008.]
#ref-entry[[10] David M. Pozar. Microwave engineering. 4th edition. Newens, 2012.]
#ref-entry[[11] Radio Regulations - Articles. International Telecommunication Union (ITU). 2020.]
#ref-entry[[12] Brian C. Wadell. Transmission line design handbook. Artech House Inc., 1991.]
