#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[附录　百分数点表、补充阅读材料与索引]

#heading(level: 2, outlined: true, bookmarked: true)[更正说明]

原书出版时误将摘要排错，已在各章更正。本书更新版见 https://doi.org/10.1007/978-3-030-95864-0 。

#heading(level: 2, outlined: true, bookmarked: true)[百分数点表]

表 1、2、3、4、5、6、7 包含检验多元分析中遇到的各种统计假设时有用的概率与百分数点。

#let backimg(file, cap) = block(width: 100%, breakable: false, above: 0.4em, below: 0.4em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image(file, width: 99%))
  #v(0.15em)
  #align(center, text(size: 8.6pt, weight: "bold")[#cap])
]

#pagebreak()
#backimg("../figures/back_906.svg", [表 1　标准正态概率（1）])
#backimg("../figures/back_907.svg", [表 1（续）　标准正态概率（2）])
#backimg("../figures/back_908.svg", [表 2　Student-$t$ 分布右尾百分数点])
#backimg("../figures/back_909.svg", [表 3　卡方分布右尾百分数点（1）])
#backimg("../figures/back_910.svg", [表 3（续）　卡方分布右尾百分数点（2）])
#backimg("../figures/back_911.svg", [表 4　$F$ 分布右尾 5% 点（1）])
#backimg("../figures/back_912.svg", [表 4（续）　$F$ 分布右尾 5% 点（2）])
#backimg("../figures/back_913.svg", [表 5　$F$ 分布右尾 1% 点（1）])
#backimg("../figures/back_914.svg", [表 5（续）　$F$ 分布右尾 1% 点（2）])
#backimg("../figures/back_915.svg", [表 6　独立性检验百分数点（1）])
#backimg("../figures/back_916.svg", [表 6（续）　独立性检验百分数点（2）])
#backimg("../figures/back_917.svg", [表 7　对角元素相等检验百分数点（1）])
#backimg("../figures/back_918.svg", [表 7（续）　对角元素相等检验百分数点（2）])
#backimg("../figures/back_919.svg", [表 7（续）　对角元素相等检验百分数点（3）])
#backimg("../figures/back_920.svg", [表 7（续）　对角元素相等检验百分数点（4）])
#backimg("../figures/back_921.svg", [表 7（续）　对角元素相等检验百分数点（5）])
#backimg("../figures/back_922.svg", [表 7（续）　对角元素相等检验百分数点（6）])
#backimg("../figures/back_923.svg", [表 7（续）　对角元素相等检验百分数点（7）])
#backimg("../figures/back_924.svg", [表 7（续）　对角元素相等检验百分数点（8）])

#pagebreak()
#heading(level: 2, outlined: true, bookmarked: true)[补充阅读材料]
#backimg("../figures/back_925.svg", [补充阅读材料：图书（1）])
#backimg("../figures/back_926.svg", [补充阅读材料：图书（2）])
#backimg("../figures/back_927.svg", [补充阅读材料：参考文献（1）])
#backimg("../figures/back_928.svg", [补充阅读材料：近期研究论文（1）])
#backimg("../figures/back_929.svg", [补充阅读材料：近期研究论文（2）])
#backimg("../figures/back_930.svg", [补充阅读材料：近期研究论文（3）])
#backimg("../figures/back_931.svg", [补充阅读材料：参考文献（2）])

#pagebreak()
#heading(level: 2, outlined: true, bookmarked: true)[作者索引]
#backimg("../figures/back_932.svg", [作者索引（1）])
#backimg("../figures/back_933.svg", [作者索引（2）])
#backimg("../figures/back_934.svg", [作者索引（3）])
#backimg("../figures/back_935.svg", [作者索引（4）])

#pagebreak()
#heading(level: 2, outlined: true, bookmarked: true)[主题索引]
#backimg("../figures/back_936.svg", [主题索引（1）])
#backimg("../figures/back_937.svg", [主题索引（2）])
#backimg("../figures/back_938.svg", [主题索引（3）])
