#import "../template.typ": *
#import "../figures.typ": *

#h1[第 6 章　射频参数]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 9.6pt, fill: luma(50))
  “阻抗匹配”这个词可以成为一个非常有用的隐喻，用来表达社会互动的重要方面。例如，社会网络——无论是在社会、公司、群体活动中，还是在婚姻与友谊等关系里——的顺畅高效运转，都需要良好的沟通，使信息在群体与个人之间被忠实地传递。当信息被耗散或“反射”时（例如一方没有在倾听），它就无法被忠实或高效地处理，最终不可避免地导致误解，这一过程正可类比。\
  ——杰弗里·韦斯特
]

#h2[6.1　反射系数 Γ]

当负载阻抗 $Z_"load"$ 是源阻抗的复共轭，即 $Z_"source" = Z_"load"^*$ 时（图 6.1），我们称之为阻抗匹配。在辐射发射与抗扰度 EMC 测试中，理解“匹配”这个术语以及如何量化它非常重要。所有 EMC 射频测量测试布置中的接收与发射天线都必须与其接收和发射设备阻抗（通常 $Z_0 = 50 thin Omega$）匹配。

反射系数 $Gamma$ 定义为 [6]：

#eqn("6.1", $ Gamma = V_"reflected" / V_"forward" $)

#eqn("6.2", $ Gamma = (Z_"load" - Z_"source") / (Z_"load" + Z_"source") $)

其中：

#dlist((
  ([$V_"forward"$], [传向负载的复正向电压波 [V]]),
  ([$V_"reflected"$], [由负载反射的复反射电压波 [V]]),
  ([$Z_"source"$], [复源阻抗 [Ω]]),
  ([$Z_"load"$], [复负载阻抗 [Ω]]),
))

#fig("6.1", [单端口电路及其反射系数 $Gamma$。对于单端口，$Gamma$ 等于散射参数 $s_11$], fig-6-1())

反射系数 $Gamma$ 通常也以 [dB] 给出：

#eqn("6.3", $ Gamma " [dB]" = 10 log_10 (P_"reflected" / P_"forward") $)

其中：

#dlist((
  ([$P_"reflected"$], [由负载反射的功率 [W]]),
  ([$P_"forward"$], [发送到负载（在负载端子上）的功率 [W]]),
))

#h2[6.2　电压驻波比（VSWR）]

VSWR 是无量纲的，表示电压驻波比。VSWR 表示传输线上驻波图形的最大电压与最小电压之比。它也是衡量阻抗匹配程度的参数。阻抗失配时会产生驻波。VSWR 值为 1 表示完全匹配。VSWR 值为 $infinity$ 表示完全失配（正向波 100% 被反射）。图 6.2 展示了一个驻波图形的示例。

#fig("6.2", [沿传输线的驻波图形示例（同频率的正向波 $V_"forward"$ 与其反射波 $V_"reflected"$ 的正弦包络曲线）], image("../figures/fig6.2.svg", width: 82%))

VSWR 可以用上述反射系数来计算 [6]：

#eqn("6.4", $ "VSWR" = (|V|_max)/(|V|_min) = (1 + |Gamma|)/(1 - |Gamma|) $)

其中：

#dlist((
  ([$|V|_max$], [驻波图形的最大值 [V]]),
  ([$|V|_min$], [驻波图形的最小值 [V]]),
  ([$|Gamma|$], [反射系数的模]),
))

#h2[6.3　回波损耗（RL）]

回波损耗 $op("RL")$ [dB] 是衡量源向负载传输功率的一种度量（图 6.3）。较低的 RL 值表明传输到负载的功率不多，而是被反射了。回波损耗 [dB] 始终为正值，它等于反射系数 $Gamma$ [dB] 乘以 −1 [5, 9]。

#eqn("6.5", $ op("RL") " [dB]" = 10 log_10 (P_"forward" / P_"reflected") = -20 log_10 |Gamma| $)

#eqn("6.6", $ op("RL") " [dB]" = -Gamma " [dB]" $)

其中：

#dlist((
  ([$P_"forward"$], [发送到负载（在负载端子上）的功率 [W]]),
  ([$P_"reflected"$], [由负载反射的功率 [W]]),
  ([$|Gamma|$], [反射系数的模]),
))

#fig("6.3", [具有正向功率 $P_"forward"$ 以及来自单端口电路的反射功率 $P_"reflected"$ 的源], fig-6-3())

#h2[6.4　插入损耗（IL）]

插入损耗 $op("IL")$ [dB] 这一术语通常用于描述因插入以下一个或多个部件（无源双端口网络）而引起的功率损耗量：

#blist((
  [传输线（电缆、PCB 走线）],
  [连接器],
  [无源滤波器],
))

插入损耗是图 6.4 中功率 $P_1$ 与 $P_2$ 之比，以 [dB] 表示。$P_1$ 表示源与负载直接相连时传输到负载的功率。$P_2$ 表示在源与负载之间插入无源双端口网络时传输到负载的功率 [2, 6]。

#eqn("6.7", $ op("IL") " [dB]" = 10 log_10 (P_1 / P_2) = -10 log_10 (P_2 / P_1) $)

其中：

#dlist((
  ([$P_1$], [源与负载直接相连（无无源双端口网络）时传输到负载的功率 [W]]),
  ([$P_2$], [在源与负载之间插入无源双端口网络时传输到负载的功率 [W]]),
))

#fig("6.4", [插入损耗], fig-6-4())

#h2[6.5　散射参数]

散射参数——也称 S 参数——常用于高频或微波工程中表征双端口电路（见图 6.5 与图 6.6）。散射参数描述双端口输入与输出处传输和反射的功率波分量 $a_1$、$b_1$、$a_2$、$b_2$ 之间的关系。入射功率波 $a$ 与反射功率波 $b$ 的物理量纲不是瓦特，而是 $sqrt("W")$。任意端口 $i$ 的正向功率波 $a_i$ 与反射功率波 $b_i$ 的一般定义如下 [1]：

#eqn("6.8", $ a_i = (V_i + Z_i I_i) / (2 sqrt(|Re(Z_i)|)) $)

#eqn("6.9", $ b_i = (V_i - Z_i^* I_i) / (2 sqrt(|Re(Z_i)|)) $)

其中：

#dlist((
  ([$V_i$], [结点第 $i$ 个端口输入处的复电压 [V]]),
  ([$I_i$], [流入结点第 $i$ 个端口的电流 [A]]),
  ([$Z_i$], [第 $i$ 个端口的复阻抗 [Ω]]),
  ([$Z_i^*$], [$Z_i$ 的复共轭]),
))

分母平方根取正实数值。

传向端口 1 的正向行波功率 $P_"1fwd"$ 与端口 1 的反射功率 $P_"1ref"$ 可写为：

#eqn("6.10", $ P_"1fwd" = 1/2 · |a_1|^2 = (|hat(V)_"1fwd"|^2) / (2 Re(Z_1)) $)

#eqn("6.11", $ P_"1ref" = 1/2 · |b_1|^2 = (|hat(V)_"1ref"|^2) / (2 Re(Z_1)) $)

其中：

#dlist((
  ([$hat(V)_"1fwd"$], [端口 1 正向电压的峰值 [V]]),
  ([$hat(V)_"1ref"$], [端口 1 反射电压的峰值 [V]]),
  ([$Re(Z_1)$], [端口 1 复阻抗 $Z_1$ 的实部 [Ω]]),
))

#fig("6.5", [双端口网络的散射参数], fig-6-5())

#fig("6.6", [S 参数用矢量网络分析仪测量。图中所示为 Rohde & Schwarz 的 R&S®ZNL6], image("../figures/fig6.6.png", width: 74%))

一般而言，S 参数 $s_(i j)$ 的确定方法是：用电压为 $V_j^+$ 的入射波激励端口 $j$，并测量端口 $i$ 处的出射电压波 $V_i^-$。结合图 6.5，四个散射参数可计算如下：

#eqn("6.12", $ s_11 = (b_1 / a_1) |_(a_2 = 0) = "输入反射系数" $)

#eqn("6.13", $ s_21 = (b_2 / a_1) |_(a_2 = 0) = "正向增益、正向传输" $)

#eqn("6.14", $ s_12 = (b_1 / a_2) |_(a_1 = 0) = "反向增益、反向传输" $)

#eqn("6.15", $ s_22 = (b_2 / a_2) |_(a_1 = 0) = "输出反射系数" $)

其中：

#dlist((
  ([$a_1$], [双端口输入端口处的入射功率波 [$sqrt("W")$]]),
  ([$b_1$], [双端口输入端口处的出射功率波 [$sqrt("W")$]]),
  ([$a_2$], [双端口输出端口处的入射功率波 [$sqrt("W")$]]),
  ([$b_2$], [双端口输出端口处的出射功率波 [$sqrt("W")$]]),
))

公式 6.12、6.14、6.13、6.15 表明，S 参数可以通过用参考阻抗（例如 $Z_0 = 50 thin Omega$）端接端口来确定。这意味着当输出端口 2 与其负载匹配时，$s_11 = Gamma$。对于单端口，$s_11$ 始终等于反射系数 $Gamma$。具有某一负载（由反射因子 $Gamma_L$ 给出）的双端口的输入反射系数 $Gamma_1$ 为：

#eqn("6.16", $ Gamma_1 = s_11 + (s_12 s_21 Gamma_L) / (1 - s_22 Gamma_L) $)

#h2[6.6　信噪比]

信噪比 $op("SNR")$ [dB] 是模拟或数字信号处理应用中的关键指标。SNR 值越大越好。SNR 定义为期望信号功率与不希望信号（噪声、干扰）功率之比 [3]：

#eqn("6.17", $ op("SNR") = P_"signal" / P_"noise" $)

#eqn("6.18", $ op("SNR") " [dB]" = 10 log_10 (P_"signal" / P_"noise") $)

其中：

#dlist((
  ([$P_"signal"$], [期望信号的功率 [W]]),
  ([$P_"noise"$], [不希望信号（噪声、干扰）的功率 [W]]),
))

#h2[6.7　噪声因子与噪声系数]

噪声因子 $F$ 与噪声系数 $op("NF")$ [dB] 是信号链中元器件引起的信噪比（SNR）劣化的度量。器件（例如放大器）的噪声因子定义为器件输入端 SNR 与器件输出端 SNR 之比 [3]：

#eqn("6.19", $ F = ("SNR")_i / ("SNR")_o $)

其中：

#dlist((
  ([$("SNR")_i$], [器件输入端信号的 SNR（线性，非 [dB]）]),
  ([$("SNR")_o$], [器件输出端信号的 SNR（线性，非 [dB]）]),
))

噪声系数 $op("NF")$ [dB] 定义为以 [dB] 表示的噪声因子 $F$：

#eqn("6.20", $ op("NF") = 10 log_10 (F) = 10 log_10 ((("SNR")_i) / (("SNR")_o)) $)

其中：

#dlist((
  ([$F$], [器件的噪声因子（线性，非 [dB]）]),
  ([$("SNR")_i$], [器件输入端信号的 SNR（线性，非 [dB]）]),
  ([$("SNR")_o$], [器件输出端信号的 SNR（线性，非 [dB]）]),
))

#fig("6.7", [增益为 $G_n$、噪声因子为 $F_n$ 的器件级联], fig-6-7())

#fig("6.8", [放大器的 1 dB 压缩点（$P_"1dB"$）], image("../figures/fig6.8.svg", width: 66%))

若多个器件级联（见图 6.7），总噪声因子 $F$ 可用 Friis 公式计算 [3]：

#eqnlines("6.21", $ F = F_1 + (F_2 - 1)/G_1 + (F_3 - 1)/(G_1 G_2) + (F_4 - 1)/(G_1 G_2 G_3) \
  + dots.c + (F_n - 1)/(G_1 G_2 G_3 dots.c G_(n-1)) $)

其中：

#dlist((
  ([$F_n$], [第 $n$ 个器件的噪声系数（线性，非 [dB]）]),
  ([$G_n$], [第 $n$ 个器件的增益（线性，非 [dB]）]),
))

信号链中的第一个放大器通常对总噪声系数 NF 的影响最大。式 6.21 表明，第一个器件应具有最低的噪声因子 $F_1$ 和较高的增益 $G_1$，因为任何后级的噪声系数都会被前面各级的增益相除。因此，后级的噪声系数要求会更为宽松。

无源元件（电缆、衰减器、滤波器）的噪声系数 NF [dB] 始终等于其损耗 $L$，对于无源元件可以设 $F = L$、$G = 1/L$（线性，非 [dB]）[3]，其中 $G$ 是增益。

#h2[6.8　1 dB 压缩点]

1 dB 压缩点 $P_"1dB"$ [dB] 是放大器的关键指标。除了许多因素之外，放大器的增益 $G$ [dB] 是放大器输入功率 $P_"in"$ [dBm] 的函数。$P_"1dB"$ 定义为放大器的输出功率 $P_"out"$ [dBm]（有时也定义为输入功率 $P_"in"$），在该点输出比理想情况下应有的值低 1 dB。换言之，$P_"1dB"$ 是放大器处于 1 dB 压缩点时的输出功率 $P_"out"$ [dBm]（图 6.8）。

一旦放大器达到其 $P_"1dB"$，它就进入压缩状态并成为非线性器件，产生失真、谐波与互调产物。因此，放大器应始终工作在 $P_"1dB"$ 以下。

#h2[6.9　频谱分析仪术语]

频谱分析仪测量信号各频率分量的功率。如今，频谱分析仪采用以下测量原理：

#blist((
  [#strong[超外差。] 模拟测量信号与扫频发生器频率信号混频到中频 IF，然后用分辨率带宽 RBW（IF 滤波器）进行带通滤波，最后进行测量（包络检波器）、低通滤波（VBW 滤波器）并显示（见图 6.9a）。],
  [#strong[FFT。] 对模拟测量信号采样并转换为数字信号，再用 FFT 算法计算该测量信号的频谱（见图 6.9a）。],
))

基本上，频谱分析仪有三种类型：

#blist((
  [扫频调谐分析仪采用超外差接收机的原理。它们扫描时间长、频率范围宽。],
  [FFT 分析仪采用 FFT 原理。它们频率范围有限、扫描时间短。],
  [混合超外差—FFT 分析仪结合了超外差测量与 FFT 计算的原理。它们比纯扫频调谐分析仪扫描时间更短，比 FFT 分析仪带宽更宽。],
))

#fig("6.9", [频谱分析仪原理框图。(a) 超外差原理。(b) FFT 原理], fig-6-9())

6.9.1–6.9.5 节解释频谱分析仪的基本术语。注：EMI 接收机是满足 CISPR 16-1-1 [8] 要求（动态范围、峰值检波等）的频谱分析仪。

#h3[6.9.1　频率范围]

频谱分析仪测量从起始频率到终止频率的输入信号。起始频率与终止频率之间的频率称为中心频率，二者之差为频率跨度。

#eqn("6.22", $ "中心频率" = ("起始频率" + "终止频率") / 2 $)

#eqn("6.23", $ "跨度" = "终止频率" - "起始频率" $)

#h3[6.9.2　分辨率带宽]

对于采用超外差原理的频谱分析仪，分辨率带宽（RBW）是图 6.9a 中带通 IF 滤波器的带宽。RBW 决定两个信号能被分辨为两个独立峰的最小间隔。RBW 越小，频率范围内的分辨率越好，噪声基底越低（见图 6.10）。

#fig("6.10", [用不同分辨率带宽（RBW）测量同一信号。测量由 Rohde & Schwarz 的 R&S®FSV3013 完成。(a) RBW = 120 kHz。(b) RBW = 9 kHz], image("../figures/fig6.10.png", width: 90%))

#h3[6.9.3　视频带宽]

对于采用超外差原理的频谱分析仪，视频带宽（VBW）是图 6.9a 中包络检波器之后低通滤波器的带宽。VBW 用于区分低功率谐波信号与噪声基底。VBW 越小，包络信号越平滑，噪声基底越低（见图 6.11）。

#fig("6.11", [用不同视频带宽（VBW）测量同一信号。测量由 Rohde & Schwarz 的 R&S®FSV3013 完成。(a) VBW = 200 kHz。(b) VBW = 1 Hz], image("../figures/fig6.11.png", width: 90%))

#h3[6.9.4　扫描时间]

对于采用超外差原理的频谱分析仪，扫描时间 $t_"sweep"$ [sec] 是记录整个频率范围（跨度）所需的时间 [4]：

#eqn("6.24", $ t_"sweep" = cases(
  (k · "span") / "RBW"^2 & "当 VBW" > "RBW",
  (k · "span") / ("RBW" · "VBW") & "当 VBW" <= "RBW",
) $)

其中：

#dlist((
  ([$k$], [取决于滤波器类型与所需精度水平的因子]),
  (["span"], [要显示的频率范围 [Hz]]),
  (["RBW"], [分辨率带宽 [Hz]]),
  (["VBW"], [视频带宽 [Hz]]),
))

#h3[6.9.5　检波器]

频谱分析仪使用不同的检波器类型（图 6.12）：

#blist((
  [#strong[准峰值检波器。] 准峰值检波器按规定的充电时间与放电时间确定测量信号的峰值 [4]。准峰值检波模式用于许多射频发射测量。],
  [#strong[平均值检波器。] 平均值检波器确定 IF 包络检波器输出端信号的线性平均值 [7]。许多 EMC 射频发射测量使用平均值检波器。],
  [#strong[峰值检波器。] 峰值检波器跟踪 IF 包络检波器输出端的信号，并在测量时间（也称驻留时间）内保持最大值，直到被强制放电 [7]。],
  [#strong[RMS 检波器。] RMS 检波器确定 IF 包络检波器输出端信号的 RMS 值 [7]。],
))

#fig("6.12", [频谱分析仪检波器类型比较（示意图）], image("../figures/fig6.12.svg", width: 78%))

#h2[6.10　小结]

表 6.1 汇总了阻抗匹配参数，表 6.2 比较了匹配与失配时的阻抗匹配参数。

#tab("6.1", [阻抗匹配参数。$Z_0$ [Ω] 表示系统阻抗。通常，系统阻抗为 $Z_0 = 50 thin Omega$（射频）、$Z_0 = 60 thin Omega$（CAN 总线）、$Z_0 = 75 thin Omega$（电视）或 $Z_0 = 100 thin Omega$（以太网）], {
  datatable(
    ([], [$f(Z_"load")$], [$f(Gamma)$], [$f("VSWR")$], [$f(op("RL") " [dB]")$]),
    (
      ([$Z_"load"$],
       [—],
       [$(1 + Gamma)/(1 - Gamma) · Z_0$],
       [$"VSWR"^(plus.minus 1) · Z_0$],
       [$((10^(op("RL")/20) + 1)/(10^(op("RL")/20) - 1))^(plus.minus 1) · Z_0$]),
      ([$Gamma$],
       [$(Z_"load" - Z_0)/(Z_"load" + Z_0)$],
       [—],
       [$plus.minus ("VSWR" - 1)/("VSWR" + 1)$],
       [$plus.minus 10^(-op("RL")/20)$]),
      (["VSWR"],
       [$max(Z_"load"/Z_0, Z_0/Z_"load")$],
       [$(1 + |Gamma|)/(1 - |Gamma|)$],
       [—],
       [$|(10^(op("RL")/20) + 1)/(10^(op("RL")/20) - 1)|$]),
      ([$op("RL")$],
       [$20 log_10 |(Z_"load" + Z_0)/(Z_"load" - Z_0)|$],
       [$-20 log_10 |Gamma| = -Gamma " [dB]"$],
       [$20 log_10 (("VSWR" + 1)/("VSWR" - 1))$],
       [—]),
    ),
    widths: (auto, 1.35fr, 1.35fr, 1.2fr, 1.45fr),
    size: 7.8pt,
    align-x: center,
  )
})

#tab("6.2", [阻抗匹配的定性分析], {
  datatable(
    ([匹配程度], [$Z_"load"$ [Ω]], [$|Gamma|$ [1]], [$|Gamma|$ [dB]], [$|"VSWR"|$ : 1 [1]], [$op("RL")$ [dB]], [功率传输 [%]], [功率反射 [%]]),
    (
      ([完全匹配], [$Z_"load" = Z_0$], [0], [−∞], [1:1], [∞], [100], [0]),
      ([良好匹配], [$Z_"load" = 0.7 · Z_0$ \ $Z_"load" = 1.4 · Z_0$], [0.2], [> −14 dB], [< 1.5:1], [> 14 dB], [> 96], [< 4]),
      ([较差匹配], [$Z_"load" = 0.5 dots 0.7 · Z_0$ \ $Z_"load" = 1.4 dots 1.9 · Z_0$], [0.2…0.3], [−14…−10 dB], [1.5:1…2:1], [10…14 dB], [89…96], [4…11]),
      ([失配], [$Z_"load" < 0.5 · Z_0$ \ $Z_"load" > 1.9 · Z_0$], [> 0.3], [0…−10 dB], [> 2:1], [0…10 dB], [< 89], [> 11]),
      ([全反射], [$Z_"load" = 0$ \ $Z_"load" = infinity$], [1], [0], [∞], [0], [0], [100]),
    ),
    widths: (auto, 1.35fr, auto, auto, auto, auto, auto, auto),
    size: 7.8pt,
  )
})

#h2[参考文献]

#ref-entry[[1] Kaneyuka Kurokawa. “Power Waves and the Scattering Matrix”. In: IEEE Transactions on Microwave Theory and Techniques Vol. 13.No. 2 (1965), pp. 194–202.]
#ref-entry[[2] Mathieu Melenhorst Mark van Helvoort. EMC for Installers - Electromagnetic Compatibility of Systems and Installations. CRC Press, 2019.]
#ref-entry[[3] Dr. Heinz Mathis. “Mobile Communications”. In: Fachhochschule OST (2003).]
#ref-entry[[4] Measuring with Modern Spectrum Analyzers - Educational Note. Rohde & Schwarz GmbH & Co. KG. Feb. 2013.]
#ref-entry[[5] Wendy M. Middleton. Reference Data For Engineers: Radio, Electronics, Computer and Communications. 9th edition. John Wiley & Sons, Inc., 2001.]
#ref-entry[[6] Clayton R. Paul. Introduction to electromagnetic compatibility. 2nd edition. John Wiley & Sons Inc., 2008.]
#ref-entry[[7] Specification for radio disturbance and immunity measuring apparatus and methods - Part 3: CISPR technical reports. International Electrotechnical Commission (IEC). 2010.]
#ref-entry[[8] Specification for radio disturbance and immunity measuring apparatus and methods – Part 1-1: Radio disturbance and immunity measuring apparatus – Measuring apparatus. International Electrotechnical Commission (IEC). 2009.]
#ref-entry[[9] Brian C. Wadell. Transmission line design handbook. Artech House Inc., 1991.]
