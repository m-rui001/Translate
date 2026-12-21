#import "../template.typ": *
#tbl("22.6", [展示气候变化相关多重胁迫对寄生虫和宿主—寄生虫相互作用效应精选研究。除非另有说明，所有寄生虫均为吸虫], table(
  columns: (17%, 18%, 15%, 31%, 19%),
  inset: 3.0pt,
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y==0 { rgb("#e8f1f2") } else { none },
  table.header([*寄生虫*], [*宿主*], [*胁迫*], [*相互作用*], [*参考文献*]),
  [Acanthoparyphium spinulosum], [Cerithideopsis californica（软体动物）], [温度 × 盐度], [尾蚴死亡率增加、活动降低], [Koprivnikar et al. (2010)],
  [], [], [盐度 × pH], [尾蚴死亡率增加、活动降低], [],
  [Euhaplorchis californiensis], [], [温度 × 盐度], [无联合效应], [],
  [], [], [盐度 × pH], [无联合效应], [],
  [Maritrema novaezealandense], [Zeacumantus subcarinatus（软体动物）], [温度 × 盐度], [对逸出尾蚴数量无联合效应], [Koprivnikar and Poulin (2009)],
  [Philophthalmus sp.], [], [], [一次试验无联合效应。尾蚴输出随温度增加下降但在最低盐度（30 ppt）更明显], [],
  [Himasthla sp.], [Littorina scutulata（软体动物）], [温度 × pCO2], [对尾蚴活动游泳期无联合效应；总尾蚴寿命减少], [Franzova et al. (2019)],
  [Maritrema subdolum], [Peringia（=Hydrobia）ulvae（软体动物）], [温度 × 盐度], [对尾蚴存活无联合效应；尾蚴逸出温度依赖，15 °C 时随盐度增加逸出减少，20 和 25 °C 时随盐度增加逸出增加], [Mouritsen (2002)],
  [Himasthla elongata], [Littorina littorea（第一中间宿主，软体动物）；Mytilus edulis（第二中间宿主，软体动物）], [温度 × 盐度], [对尾蚴活动、感染性或贻贝易感性无联合效应], [Bonmarito et al. (2020)],
  [Metschnikowia bicuspidata（真菌）], [Daphnia longispina 种复合体], [温度 × 农药], [更高温度下戊唑醇对寄生虫效应更大], [Cuco et al. (2018)],
  [Metschnikowia bicuspidata（真菌）], [Daphnia longispina 种复合体], [温度 × 蓝细菌], [减少真菌流行], [Manzi et al. (2020)],
  [Batrachochytrium dendrobatidis（真菌）], [绿金钟蛙（Litoria aurea）], [温度 × 盐度], [温度从 13 升至 25 °C 且盐度从 0.5 ppt 升至 3.5—4.5 ppt 清除蛙感染], [Clulow et al. (2018)]
))
