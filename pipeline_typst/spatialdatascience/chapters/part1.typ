// part-1（自动装配；译文源：work/typst/spatialdatascience/translated/part-1.md）
#import "../template.typ": *

#partpage("第一部分", "空间数据", sub: [本部分介绍空间数据科学的概念：地图、投影、矢量与栅格数据结构、软件、属性与支撑，以及数据立方体。本部分只使用 R 生成文本输出或图形；生成这些结果所用的 R 代码没有展示或解释，以免偏离主旨——第二部分将重点讨论 R 的使用。本书在线版（https://r-spatial.org/book/）在使用 R 代码的位置以可展开展示的隐藏区块给出代码，可按需展开并复制到剪贴板中执行和试验。R 代码的输出使用代码字体，并以 `#` 开头的行表示输出，例如：], tail: [
  #codeblock("library(sf)", size: 7.3pt)
  #outblock("# Linking to GEOS 3.12.1, GDAL 3.8.4, PROJ 9.4.0; sf_use_s2() is TRUE")
])
