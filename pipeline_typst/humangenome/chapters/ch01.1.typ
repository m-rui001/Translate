#import "../template.typ": *
#chapter("1.1", [人类群体遗传学中一些非常有用的数字], en: "Some Very Useful Numbers for human population genetics")

当你思考基因组和基因组数据时，对速率与尺度有一个量级概念往往很有用#footnote[关于这个主题，这里有一本极好的专著式著作，侧重细胞生物学，可免费在线阅读：Milo R, Phillips R. *Cell biology by the numbers*. Garland Science; 2015。]。

#sec([基因组属性])

#tab("1.1a", {
  set text(size: 9.6pt)
  grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    row-gutter: 0.42em,
    stroke: (x, y) => if y > 0 { (top: 0.35pt + luma(200)) },
    align: (left + horizon, right + horizon),
    [*属性*], [*数值*],
    [基因组大小（单倍体）], [3.1 Gb],
    [染色体数目], [23 对],
    [编码基因数目], [$tilde 20\,000$],
    [每个基因的外显子数（中位数）], [8],
    [每兆碱基基因数（均值）], [6.5],
    [蛋白编码外显子总占比], [基因组 1%],
    [基因总占比（内含子+外显子）], [基因组 40%],
    [活跃染色质（单一细胞类型）], [基因组 1%],
    [活跃染色质（全部细胞类型）], [基因组 13%],
  )
}, [人类基因组的若干基本属性与尺度。])

#sec([长度尺度（数量级）])

#tab("1.1b", {
  set text(size: 9.6pt)
  grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    row-gutter: 0.42em,
    stroke: (x, y) => if y > 0 { (top: 0.35pt + luma(200)) },
    align: (left + horizon, right + horizon),
    [*结构*], [*典型长度*],
    [转录因子结合位点], [10 bp],
    [增强子], [100 bp – 1 kb],
    [外显子（编码）], [150 bp],
    [每个基因的编码长度（中位数）], [1200 bp],
    [内含子], [1 – 50 kb],
    [基因（前体 mRNA）], [10 – 100 kb],
    [连锁不平衡（LD）的范围], [10 kb – 1 Mb（随位点与群体而异）],
    [增强子–启动子相互作用], [1 kb – 1 Mb],
    [染色质拓扑结构域（TAD）], [$tilde 1$ Mb],
    [染色体长度], [47 Mb – 250 Mb],
  )
}, [人类基因组中常见结构的长度尺度。])

#sec([遗传变异])

#tab("1.1c", {
  set text(size: 9.6pt)
  grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    row-gutter: 0.42em,
    stroke: (x, y) => if y > 0 { (top: 0.35pt + luma(200)) },
    align: (left + horizon, right + horizon),
    [*量*], [*典型值*],
    [杂合度], [$0.5 - 1.0 times 10^(-3)$（随群体而异）],
    [人与黑猩猩的分歧度], [$1.4 times 10^(-2)$],
    [常见 SNP 数目], [$tilde 8$ 百万（全球样本中 MAF $> 5%$）],
    [用于全基因组 SNP 标记的 SNP 数], [$tilde 1$ 百万],
    [群体间 $F_("ST")$], [$tilde 0.10 - 0.15$（洲际之间）],
  )
}, [人类遗传变异的基本量级。])

#sec([群体遗传学参数])

#tab("1.1d", {
  set text(size: 9.6pt)
  grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    row-gutter: 0.42em,
    stroke: (x, y) => if y > 0 { (top: 0.35pt + luma(200)) },
    align: (left + horizon, right + horizon),
    [*参数*], [*典型值*],
    [每代每个碱基对的突变率], [$1.3 times 10^(-8)$（父母年龄 30 岁时）],
    [每年每个碱基对的突变率], [$4.0 times 10^(-10)$],
    [每个孩子的新发突变数], [$tilde 70$],
    [重组率], [每 Mb 1.2 厘摩（均值，两性平均）],
    [每个卵子的交叉数], [$tilde 42$],
    [每个精子的交叉数], [$tilde 26$],
    [有效群体大小], [$10\,000 - 20\,000$（即 $H\/4 mu$）],
  )
}, [人类群体遗传学的关键参数。])

#sec([群体分化的时间尺度（仅供参考）])

#tab("1.1e", {
  set text(size: 9.6pt)
  grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    row-gutter: 0.42em,
    stroke: (x, y) => if y > 0 { (top: 0.35pt + luma(200)) },
    align: (left + horizon, right + horizon),
    [*事件*], [*时间*],
    [人与黑猩猩的共同祖先], [6.5 MY],
    [人与尼安德特人/丹尼索瓦人的共同祖先], [600 KY],
    [最深的人类群体分化], [$tilde 200$ KY],
    [走出非洲的迁徙], [65–100 KY],
    [最深的非非洲群体分化], [65 KY],
  )
}, [人类群体分化与迁徙的大致时间尺度。MY = 百万年；KY = 千年。])

#sec([注释与参考文献])

#refs(
  [1], [关于这个主题的一本优秀专著式著作，侧重细胞生物学，可免费在线阅读：Milo R, Phillips R. *Cell biology by the numbers*. Garland Science; 2015.]
)
