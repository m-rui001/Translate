#import "../template.typ": *
#tbl("22.3", [温度升高对不同生态系统中间宿主中吸虫寄生虫净效应（由寄生虫及其宿主和宿主—寄生虫相互作用实验研究确定）。星号表示热浪], table(
  columns: (14%, 11%, 11%, 15%, 15%, 20%, 14%),
  inset: 3.0pt,
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y==0 { rgb("#e8f1f2") } else { none },
  table.header([*寄生虫*], [*生态系统*], [*温度（°C）*], [*第一中间宿主*], [*第二中间宿主*], [*净效应*], [*参考文献*]),
  [Ribeiroia ondatrae], [淡水], [13, 20, 26], [螺（Planorbella trivolvis）], [两栖动物蝌蚪（Pseudacris regilla）], [26 °C 囊蚴数最低；20 °C 蝌蚪畸形最高], [Paull and Johnson (2011); Paull et al. (2012)],
  [Maritrema novaezealandense], [潮间带], [16, 20, 25, 30, 34], [螺（Zeacumantus subcarinatus）], [端足类（Paracalliope novizealandiae）], [25 °C 囊蚴发育最高], [Studer et al. (2010)],
  [Maritrema novaezealandense（温度变异性研究）], [潮间带], [15, 15+5, 15+10, 15+15, 15+hw\*], [螺（Zeacumantus subcarinatus）], [端足类（Paracalliope novizealandiae）], [15+5 °C 和 15 °C+hw 端足类感染最高], [Studer and Poulin (2013)],
  [Himasthla elongata], [潮间带], [10, 22, 28], [螺（Littorina littorea）], [贻贝（Mytilus edulis 广义）], [22 °C 对贻贝净感染性最高], [Díaz-Morales et al. (2022)]
))
