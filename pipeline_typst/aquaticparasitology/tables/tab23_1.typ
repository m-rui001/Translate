#import "../template.typ": *
#tbl("23.1", [主要养殖鱼种及其寄生虫实例：按活重计全球产量份额，海洋（M）与淡水（F）分列], table(
  columns: (16%, 12%, 18%, 14%, 40%),
  inset: 2.8pt,
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y==0 { rgb("#e8f1f2") } else { none },
  table.header([*物种*], [*2020 年全球产量份额（%）*], [*主要生产国*], [*养殖系统（养成）*], [*主要关注寄生虫*]),
  [大西洋鲑 *Salmo salar*], [23.6（M）], [挪威、智利、英国、加拿大、法罗群岛、澳大利亚], [海水网箱], [*Lepeophtheirus salmonis*（c）、*Neoparamoeba perurans*（p）],
  [虱目鱼 *Chanos chanos*], [14（M）], [菲律宾、印度尼西亚、台湾], [海水网箱、池塘], [*Amyloodinium ocellatum*（d）、*Lernaea cyprinacea*（c）、*Caligus epidemicus*（c）、*Haplorchis yokogawai*（t）#super[a]、*Procerovum calderoni*（t）#super[a]、*Rocinella typicus*（i）、*Capillaria* sp.（n）],
  [草鱼 *Ctenopharyngodon idellus*], [11.8（F）], [中国、马来西亚、新加坡、婆罗洲、印度尼西亚、泰国、台湾、菲律宾], [池塘], [*Ichthyophthirius multifiliis*（p）、*Clonorchis sinensis*（t）#super[a]、*Bothriocephalus gowkongensis*（ce）、*Dactylogyrus lamellatus*（m）、*Sanguinicola armatus*（t）],
  [鲢 *Hypophthalmichthys molitrix*], [10（F）], [中国、印度、孟加拉国], [池塘], [*Clonorchis sinensis*（t）#super[a]、*Dactylogyrus hypophthalmichthys*（m）、*Dactylogyrus aristichthys*（m）、*Sanguinicola lungensis*（t）、*Lernaea* sp.（c）],
  [尼罗罗非鱼 *Oreochromis niloticus*], [9（F）], [中国、印度尼西亚、墨西哥、洪都拉斯、哥伦比亚、巴西], [网箱], [*Cichlidogyrus halli*（m）、*Cichlidogyrus mbirizei*（m）、*Cichlidogyrus thurstonae*（m）、*Cichlidogyrus tilapiae*（m）、*Scutogyrus longicornis*（m）、*Prohemistomum vivax*（t）#super[a] ],
  [鲤 *Cyprinus carpio*], [8.6（F）], [中国、印度、孟加拉国、印度尼西亚、以色列、捷克、波兰], [池塘], [*Ichthyophthirius multifiliis*（p）、*Clonorchis sinensis*（t）#super[a]、*Sanguinicola inermis*（d）、*Khawia japonensis*（ce）],
  [Catla *Catla catla*], [7.2（F）], [印度、孟加拉国、缅甸、老挝、巴基斯坦、泰国], [池塘、鲤综合养殖], [*Lernaea* spp.（c）、*Dactylogyrus kalyanensis*（m）、*Dactylogyrus labei*（m）],
  [金头鲷 *Sparus aurata*], [3.4（M）], [土耳其、希腊、埃及、西班牙、突尼斯、克罗地亚], [海水网箱], [*Amyloodinium ocellatum*（d）、*Sparicotyle chrysophrii*（m）、*Ceratothoa parallela*（i）],
  [日本琥珀鱼 *Seriola quinqueradiata*], [1.6（M）], [日本、韩国], [海水网箱], [*Benedenia seriolae*（m）、*Neobenedenia girellae*（m）、*Heteraxine heterocerca*（m）、*Microsporidium seriolae*（mi）、*Caligus spinosus*（c）、*Paradeontacylix buri*（t）、*Myxobolus acanthogobii*（my）],
  [尖吻鲈 *Lates calcarifer*], [1.3（M）], [澳大利亚、印度尼西亚、泰国、以色列、巴布亚新几内亚、瓦努阿图、马来西亚、新加坡、台湾、越南], [海水网箱], [*Neobenedenia girellae*（m）、*Cruoricola lates*（t）、*Parasanguinicola vastispina*（t）、*Lernanthropus* sp.（c）]
))
