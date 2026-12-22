#import "../template.typ": *

#heading(level: 1)[作者简介]

#block(above: 1.2em, below: 1em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.7em)
  #set text(size: 9.8pt)
  #let contrib(name, aff) = {
    block(above: 0.35em, below: 0.65em)[
      #text(font: head-font, weight: "bold", size: 10pt)[#name]　#aff
    ]
  }
  #contrib[Jorge L. Armony][麦吉尔大学精神病学系与道格拉斯精神健康大学研究所，加拿大魁北克省蒙特利尔；国际大脑、音乐与声音研究实验室]
  #contrib[Judith Becker][密歇根大学，美国密歇根州安娜堡]
  #contrib[Simon E. Fisher][马克斯·普朗克心理语言学研究所，以及唐德斯脑、认知与行为研究所，荷兰奈梅亨]
  #contrib[W. Tecumseh Fitch][维也纳大学认知生物学系，奥地利]
  #contrib[Bruno Gingras][因斯布鲁克大学心理学研究所，奥地利]
  #contrib[Jessica Grahn][西安大略大学脑与心智研究所及心理学系，加拿大安大略省伦敦]
  #contrib[Yuko Hattori][京都大学灵长类研究所，日本]
  #contrib[Marisa Hoeschele][维也纳大学认知生物学系，奥地利]
  #contrib[Henkjan Honing][阿姆斯特丹大学阿姆斯特丹脑与认知中心及逻辑、语言与计算研究所，荷兰]
  #contrib[Dieuwke Hupkes][阿姆斯特丹大学逻辑、语言与计算研究所，荷兰]
  #contrib[David Huron][俄亥俄州立大学音乐学院及认知与脑科学中心，美国哥伦布]
  #contrib[Yukiko Kikuchi][纽卡斯尔大学医学院神经科学研究所，英国]
  #contrib[Julia Kursell][阿姆斯特丹大学音乐学系，荷兰]
  #contrib[Marie-Élaine Lagrois][蒙特利尔大学心理学系，加拿大魁北克省蒙特利尔；国际大脑、音乐与声音研究实验室]
  #contrib[Hugo Merchant][墨西哥国立自治大学神经生物学研究所认知神经科学系，胡里基利亚校区，墨西哥克雷塔罗]
  #contrib[Björn Merker][瑞典克里斯蒂安斯塔德]
  #contrib[Iain Morley][牛津大学社会与文化人类学研究所，英国牛津]
  #contrib[Aniruddh D. Patel][塔夫茨大学心理学系，美国马萨诸塞州梅德福；加拿大高级研究院（CIFAR）脑、心智与意识阿兹列里项目，加拿大多伦多]
  #contrib[Isabelle Peretz][蒙特利尔大学心理学系，加拿大；国际大脑、音乐与声音研究实验室]
  #contrib[Martin Rohrmeier][德累斯顿工业大学艺术与音乐科学研究所，德国德累斯顿]
  #contrib[Constance Scharff][柏林自由大学生物学研究所，德国柏林]
  #contrib[Carel ten Cate][莱顿大学生物学研究所，荷兰，以及莱顿大学莱顿脑与认知研究所，荷兰]
  #contrib[Laurel J. Trainor][麦克马斯特大学心理学、神经科学与行为系，加拿大安大略省汉密尔顿]
  #contrib[Sandra E. Trehub][多伦多大学密西沙加分校，加拿大安大略省密西沙加]
  #contrib[Peter Tyack][圣安德鲁斯大学生物学院海洋哺乳动物研究组，英国圣安德鲁斯]
  #contrib[Dominique T. Vuvan][蒙特利尔大学心理学系，加拿大魁北克省蒙特利尔；国际大脑、音乐与声音研究实验室]
  #contrib[Geraint A. Wiggins][伦敦玛丽女王大学电子工程与计算机科学学院，英国伦敦]
  #contrib[Willem Zuidema][阿姆斯特丹大学逻辑、语言与计算研究所，荷兰]
]
