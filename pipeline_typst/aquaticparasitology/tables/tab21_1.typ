#import "../template.typ": *
#tbl("21.1", [主要模型参数及其与体型的异速关系、测量单位、计算所用公式和对应参考文献。W（kg）为宿主体型，Ω（mm#super[3]）为寄生虫体型（依 De Leo et al. 2016）], table(
  columns: (29%, 13%, 32%, 26%),
  inset: 3.0pt,
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y==0 { rgb("#e8f1f2") } else { none },
  table.header([*参数*], [*单位*], [*函数/值*], [*参考文献*]),
  [*宿主*], [], [], [],
  [K 食草哺乳动物寄生虫自由容纳量], [个/km#super[2]], [\= 10#super[3] W#super[−0.93]], [Peters (1986, p 167)],
  [r 人均种群增长率], [—], [\= 0.9 W#super[−0.27]], [Damuth (1981); Peters (1986)],
  [d 人均死亡率], [年#super[−1]], [\= 0.4 W#super[−0.26]], [Peters (1986); Calder (1984)],
  [*寄生虫*], [], [], [],
  [λ 人均繁殖力], [卵/天], [\= 10#super[3.5] Ω#super[0.79]], [Hechinger et al. (2012)],
  [T 成熟时间（产卵前期）], [天], [\= 10#super[1.4] Ω#super[0.24]], [Hechinger et al. (2012)],
  [Pat 产卵期], [天], [\= 1.15 T#super[1.498] = 144 Ω#super[0.359]], [De Leo et al. (2016)],
  [μ 成虫死亡率], [天#super[−1]], [\= 1/Pat = 0.00693 Ω#super[−0.359]], [De Leo et al. (2016)],
  [σ 成熟率], [天#super[−1]], [1/T = 0.0398 Ω#super[−0.24]], [De Leo et al. (2016)],
  [S 存活至成熟蠕虫比例], [—], [σ(Ω)/(σ(Ω) + μ(Ω) + d(W))], [同 Morand and Poulin (2002)],
  [k 负二项分布聚集参数], [无量纲], [0.01 至 1.0 之间], [Shaw and Dobson (1995)],
  [H0 寄生虫传播饱和常数], [个/km#super[2]], [约束使 R0 < 10], [De Leo et al. (2016)],
  [α 每寄生虫人均寄生虫诱导死亡率], [宿主/寄生虫/时间], [\= ε Ω#super[q]/W#super[0.75]], [De Leo et al. (2016)]
))
