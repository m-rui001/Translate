#import "template.typ": *

// 表 4.1 描述单条蠕变曲线的经验模型
#let tab_4_1() = tableblock("4.1", [描述单条蠕变曲线的经验模型（经 Elsevier 许可转载自 [4]）], {
  set text(size: 7.9pt)
  table(
    columns: (0.9fr, 0.72fr, 1.28fr, 1.42fr, 1.32fr, 0.62fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 3.2pt, y: 3.2pt),
    align: (left + top, center + top, center + horizon, center + horizon, center + horizon, center + top),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header(
      [模型], [参数], [应变速率—应变], [应变速率—时间], [应变—时间], [文献]
    ),
    [θ 模型，初始], [$theta_1, theta_2$], [$dot(epsilon)_"prim" = theta_2 (theta_1 - epsilon)$], [$dot(epsilon)_"prim" = theta_1 theta_2 e^(-theta_2 t)$], [$theta_1 (1 - e^(-theta_2 t))$], [[5, 6]],
    [θ 模型，第三], [$theta_3, theta_4$], [$dot(epsilon)_"tert" = theta_4 (epsilon + theta_3)$], [$dot(epsilon)_"tert" = theta_3 theta_4 e^(theta_4 t)$], [$theta_3 (e^(theta_4 t) - 1)$], [[5, 7]],
    [ϕ 模型，初始], [$phi_1, phi_2$], [$dot(epsilon)_"prim" = phi_1 epsilon^(-phi_2)$], [$dot(epsilon)_"prim" = phi_1 (phi_1 (1 + phi_2) t)^(-phi_2 \/ (1 + phi_2))$], [$(phi_1 (1 + phi_2) t)^(1 \/ (1 + phi_2))$], [[1, 8]],
    [ϕ 模型，第三], [$phi_3, phi_4$], [$dot(epsilon)_"tert" = phi_3 epsilon^(phi_4)$], [$dot(epsilon)_"tert" = phi_3 (phi_3 (1 - phi_4) t)^(phi_4 \/ (1 - phi_4))$], [$(phi_3 (1 - phi_4) t)^(1 \/ (1 - phi_4))$], [[8]],
    [Ω 模型，初始], [$Omega_1, Omega_2$], [$dot(epsilon)_"prim" = Omega_1 e^(-Omega_2 epsilon)$], [$dot(epsilon)_"prim" = frac(Omega_1, Omega_1 Omega_2 t + 1)$], [$frac(ln(Omega_1 Omega_2 t + 1), Omega_2)$], [[9]],
    [Ω 模型，第三], [$Omega_3, Omega_4$], [$dot(epsilon)_"tert" = Omega_3 e^(Omega_4 epsilon)$], [$dot(epsilon)_"tert" = frac(Omega_3, 1 - Omega_3 Omega_4 t)$], [$-frac(ln(1 - Omega_3 Omega_4 t), Omega_4)$], [[10,11,12]],
  )
})

// 表 5.1 铝的蠕变速率比
#let tab_5_1() = tableblock("5.1", [铝的蠕变速率比], {
  datatable(([温度，°C], [应力，MPa], [应力变化引起的蠕变速率比], [温度变化引起的蠕变速率比]), (
    ([27], [0.02 → 50], [$2 times 10^(21)$], table.cell(rowspan: 2)[—]),
    ([650], [0.02 → 50], [$6 times 10^(13)$],),
    ([27 → 650], [0.02], [—], [$1 times 10^(17)$]),
    ([27 → 650], [50], [—], [$4 times 10^(9)$]),
  ), widths: (1fr, 1fr, 1.35fr, 1.35fr))
})

// 表 5.2 铜的蠕变速率比
#let tab_5_2() = tableblock("5.2", [铜的蠕变速率比], {
  datatable(([温度，°C], [应力，MPa], [应力变化引起的蠕变速率比], [温度变化引起的蠕变速率比]), (
    ([75], [1 → 180], [$4 times 10^(21)$], table.cell(rowspan: 2)[—]),
    ([600], [1 → 180], [$2 times 10^(13)$],),
    ([75 → 600], [1], [—], [$6 times 10^(15)$]),
    ([75 → 600], [180], [—], [$2 times 10^(9)$]),
  ), widths: (1fr, 1fr, 1.35fr, 1.35fr))
})

// 表 7.1 研究的 Cu–Co 合金
#let tab_7_1() = tableblock("7.1", [所研究的 Cu–Co 合金（\* 700 °C 为时效温度；0.33 为固溶 Co 含量）], {
  set text(size: 7.8pt)
  table(
    columns: (0.62fr, 0.8fr, 0.72fr, 0.8fr, 0.85fr, 0.78fr, 0.78fr, 0.8fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 3pt, y: 3pt),
    align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header(
      [Co，wt.%], [热处理温度，°C], [热处理状态], [颗粒体积分数], [固溶 Co，wt.%], [颗粒半径，nm], [颗粒间距，nm], [Orowan 应力，MPa]
    ),
    [0.88], [600], [欠时效], [0.00567], [0.33], [1.2], [41], [593],
    [0.88], [600], [时效], [0.00567], [0.33], [4.2], [98], [250],
    [0.88], [600], [过时效], [0.00567], [0.33], [17.2], [405], [60],
    [2.48], [600], [时效], [0.0222], [0.33], [7.6], [90], [272],
    [4.04], [700\*], [时效], [0.0344], [0.33\*], [22.6], [215], [113],
  )
})

// 表 11.1 1Cr0.5Mo 带保持时间滞后回线数据
#let tab_11_1() = tableblock("11.1", [1Cr0.5Mo 带保持时间滞后回线的数据（经 Taylor & Francis 许可转载自 [17]）], {
  set text(size: 7.4pt)
  table(
    columns: (0.62fr, 0.62fr, 0.65fr, 0.68fr, 0.68fr, 0.78fr, 0.72fr, 0.85fr, 0.95fr, 0.95fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 2.5pt, y: 3pt),
    align: center + horizon,
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header(
      [预蠕变], [$epsilon_"tot"$，%], [$sigma_"range"$，MPa], [$N_"cycl"$], [$N_"init"$], [$n_"cav"$，$"mm"^(-2)$], [$Delta sigma_"hold"$，MPa], [$Delta epsilon_"hold" times 10^(-2)$，%], [$Delta epsilon_"cr_tens" times 10^(-4)$，%], [$Delta epsilon_"cr_cmpr" times 10^(-4)$，%]
    ),
    [否], [0.92], [590], [720], [540], [905], [62], [4.5], [6.2], [$-8.2$],
    [否], [0.64], [559], [1590], [1283], [1097], [52], [3.8], [2.8], [$-4.4$],
    [否], [1.2], [655], [490], [348], [173], [86], [6.3], [9.7], [$-13$],
    [否], [1.53], [669], [409], [334], [1156], [91], [6.7], [14], [$-18$],
    [是], [0.55], [447], [1710], [1489], [3202], [60], [4.4], [4.3], [$-6.5$],
    [是], [0.83], [494], [671], [568], [3359], [79], [5.8], [9.1], [$-14$],
    [是], [1.11], [502], [576], [517], [2233], [82], [6.0], [15], [$-21$],
  )
})

// 表 14.1 时间—温度参数（TTP）示例
#let tab_14_1() = tableblock("14.1", [时间—温度参数（TTP）示例], {
  set text(size: 8.4pt)
  table(
    columns: (1.05fr, 1.9fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 4pt, y: 3.2pt),
    align: (left + horizon, left + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header([参数], [表达式]),
    [Larson–Miller (LM)], [$"TTP"_"LM" = T [log (t) + C_"LM"]$],
    [Manson–Haferd (MH)], [$"TTP"_"MH" = (log (t) - log (t_a))/(T - T_a)$],
    [Manson–Brown (MB)], [$"TTP"_"MB" = (log (t) - log (t_a))/(T - T_a)^r$],
    [Orr–Sherby–Dorn (OSD)], [$"TTP"_"OSD" = log (t) + C_"OSD" \/ T$],
    [Manson–Succop (MS)], [$"TTP"_"MS" = log (t) + C_"MS" dot T$],
    [Sud aviation (SA)], [$"TTP"_"SA" = log (t) + C_"SA" dot log (T)$],
    [Goldhoff–Sherby (GS)], [$"TTP"_"GS" = (log (t) - log (t_a))/(1\/T - 1\/T_a)$],
  )
})

// 表 14.2 蠕变断裂数据外推的 ECCC 后评估检验（PAT）
#let tab_14_2() = tableblock("14.2", [蠕变断裂数据外推的 ECCC 后评估检验（PAT，经 Elsevier 许可转载自 [36]）], {
  set text(size: 8.1pt)
  table(
    columns: (0.7fr, 2.3fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 4pt, y: 3pt),
    align: (left + horizon, left + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header([检验], [内容]),
    [PAT 1.1], [直观检查模型对数据的拟合是否良好],
    [PAT 1.2], [在扩展的温度和应力范围内断裂曲线的物理行为],
    [PAT 1.3], [断裂曲线一阶导数,检查斜率是否过陡],
    [PAT 2.1], [预测与试验断裂时间的回归,避免偏差],
    [PAT 2.2], [各炉次单独分析],
    [PAT 3.1], [去除最长 50% 时间数据后重新分析],
    [PAT 3.2], [每个温度下去除最低应力 10% 数据后重新分析],
  )
})

// 表 14.3 由图 14.2 主曲线插值得到的误差估计
#let tab_14_3() = tableblock("14.3", [由图 14.2 主曲线插值得到的误差估计], {
  set text(size: 8.0pt)
  table(
    columns: (0.75fr, 0.85fr, 1.05fr, 0.98fr, 0.98fr, 0.88fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 3pt, y: 3pt),
    align: center + horizon,
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header([温度，°C], [断裂时间，h], [应力，MPa], [相对插值误差 $E_"interp"$，%], [相对回归误差 $E_"regr"$，%], [相对总误差 $E_"tot"$，%]),
    [550], [100000], [177.6 ± 21.6], [4.3], [7], [12.1],
    [600], [100000], [112.6 ± 14.9], [4.7], [7.5], [13.2],
    [650], [100000], [70.6 ± 10.2], [5.2], [8.2], [14.5],
    [700], [100000], [42 ± 6.8], [5.8], [9], [16.3],
    [550], [200000], [167.1 ± 22], [4.4], [7.7], [13.2],
    [600], [200000], [105.2 ± 15.1], [4.8], [8.4], [14.3],
    [650], [200000], [65.5 ± 10.3], [5.2], [9.1], [15.8],
    [700], [200000], [38 ± 6.8], [5.9], [10.2], [17.9],
  )
})

// 表 14.4 由主曲线外推得到的误差估计（321H）
#let tab_14_4() = tableblock("14.4", [由主曲线外推得到的误差估计（321H）], {
  set text(size: 8.0pt)
  table(
    columns: (0.72fr, 0.72fr, 0.8fr, 0.92fr, 0.98fr, 0.95fr, 0.85fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 2.8pt, y: 3pt),
    align: center + horizon,
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header([多项式阶数], [温度，°C], [断裂时间，h], [应力，MPa], [相对外推误差 $E_"extrap"$，%], [相对回归误差 $E_"regr"$，%], [相对总误差 $E_"tot"$，%]),
    [4], [750], [70000], [20.1 ± 8.2], [27.2], [9.7], [40.9],
    [4], [750], [100000], [17 ± 8.2], [33.6], [9.7], [48.0],
    [6], [750], [70000], [20.1 ± 13.2], [49.5], [9.7], [65.7],
    [6], [750], [100000], [17 ± 15.1], [70.1], [9.7], [88.5],
  )
})

// 表 14.5 不同 TTP 对 Sanicro 25 的误差估计
#let tab_14_5() = tableblock("14.5", [不同 TTP 下由主曲线插值所得 Sanicro 25 奥氏体不锈钢（22Cr25Ni4W1.5Co3CuNbN）的误差估计（经 Taylor & Francis 许可转载自 [36]）], {
  set text(size: 7.8pt)
  table(
    columns: (0.62fr, 0.72fr, 0.82fr, 0.95fr, 1.0fr, 0.95fr, 0.78fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 2.6pt, y: 3pt),
    align: center + horizon,
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header([方法], [温度，°C], [断裂时间，h], [应力，MPa], [相对插值误差 $E_"interp"$，%], [相对回归误差 $E_"regr"$，%], [相对总误差 $E_"tot"$，%]),
    table.cell(rowspan: 2)[OSD], [700], [100000], [91.7 ± 6.8], [3.1], [4.0], [7.4],
    [700], [200000], [78.3 ± 6.8], [3.2], [5.0], [8.6],
    table.cell(rowspan: 2)[LM], [700], [100000], [95.6 ± 7.4], [3.2], [4.2], [7.7],
    [700], [200000], [83.6 ± 7.4], [3.3], [5.2], [8.9],
    table.cell(rowspan: 2)[MS], [700], [100000], [97.1 ± 8], [3.0], [4.8], [8.2],
    [700], [200000], [84.5 ± 8.1], [3.1], [5.9], [9.6],
    table.cell(rowspan: 2)[SA], [700], [100000], [95.2 ± 6.1], [3.0], [3.1], [6.4],
    [700], [200000], [82.5 ± 6], [3.1], [3.9], [7.3],
    table.cell(rowspan: 2)[GS], [700], [100000], [93.2 ± 6.6], [3.2], [3.6], [7.0],
    [700], [200000], [80.5 ± 6.5], [3.3], [4.5], [8.1],
  )
})

// 表 14.6 Super304H 的部分蠕变性能
#let tab_14_6() = tableblock("14.6", [Super304H 的部分蠕变性能（经 Taylor & Francis 许可转载自 [37]）], {
  set text(size: 8.2pt)
  table(
    columns: (0.8fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 3pt, y: 3.2pt),
    align: center + horizon,
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header([温度，°C], [起始应力，MPa], [最短断裂时间，h], [最长断裂时间，h], [回归误差，%]),
    [600], [194.1], [113], [83985], [12.5],
    [650], [133.4], [59], [46324], [1.5],
    [700], [84.1], [95], [38293], [2.7],
    [750], [42.3], [70], [52178], [2.5],
  )
})

// 表 14.7 Super304H 约束神经网络蠕变断裂预测的误差分析
#let tab_14_7() = tableblock("14.7", [Super304H 约束神经网络蠕变断裂预测的误差分析（经 Taylor & Francis 许可转载自 [37]）], {
  set text(size: 7.9pt)
  table(
    columns: (0.72fr, 0.78fr, 1.0fr, 1.0fr, 1.0fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 3pt, y: 3pt),
    align: center + horizon,
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.header([参数数], [温度，°C], [预测蠕变断裂强度，MPa\ 70000 h], [100000 h], [200000 h]),
    [9], [600], [187.4 ± 30], [174.6 ± 30.3], [149.2 ± 30],
    [9], [650], [110.1 ± 5.6], [101.1 ± 6.6], [84.5 ± 9.3],
    [9], [700], [64.9 ± 4.8], [59.2 ± 5.6], [49.1 ± 7.9],
    [9], [750], [39.3 ± 2.2], [35.7 ± 2.5], [29.5 ± 3.3],
    [13], [600], [187.4 ± 30], [174.6 ± 30], [149.2 ± 36],
    [13], [650], [110.1 ± 6.6], [101.1 ± 9.4], [84.5 ± 20],
    [13], [700], [64.9 ± 6.2], [59.2 ± 9], [49.1 ± 20],
    [13], [750], [39.3 ± 2.5], [35.7 ± 3.3], [29.5 ± 6.4],
    [21], [600], [187.4 ± 30], [174.6 ± 32], [149.2 ± 65],
    [21], [650], [110.1 ± 9.8], [101.1 ± 21], [–],
    [21], [700], [64.9 ± 11.6], [59.2 ± 29], [–],
    [21], [750], [39.3 ± 3.1], [35.7 ± 6.1], [–],
  )
})
