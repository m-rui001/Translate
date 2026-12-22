#import "../template.typ": *

#partpage("第三篇", "土壤物理性质")

#chap(6, "土壤质地", "安伯·安德森", [
#obj[
  - 定义土壤质地
  - 将三种主要颗粒大小与其他土壤性质的影响对应起来
  - 给定砂、粉粒、黏粒的百分比，给出质地类别
  - 预测给定质地类别可能带来的管理问题
]
#kw[砂、粉粒、黏粒、质地、质地类别]

== 土壤颗粒

#block(width: 100%, inset: (x: 0.6em, y: 0.4em), fill: water-bg, stroke: (left: 1.8pt + accent2))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #text(size: 8.8pt)[*视频概览：*#link("https://www.youtube.com/watch?v=80DmbTZyWr4")[https://www.youtube.com/watch?v=80DmbTZyWr4]]
]

=== 颗粒大小

==== 砂

砂是细土物质中最大的颗粒，因为比它更大的任何物质都算作岩石碎屑。就像弹珠一样，这些颗粒之间不能紧密嵌合，从而留出充足的孔隙让空气和水分通过。通常这意味着排水良好，根系的气体交换更充分。不过不要以为砂质土壤就一定是干的——即使处于地下水位处的砂质土，其孔隙也会充满水。想想涨潮时的海滩：砂是湿的或被水淹没，但退潮后，砂能很快排干。

==== 粉粒

粉粒是中等大小的颗粒，通常摸起来柔软，像面粉一样。虽然粉粒被认为是较易侵蚀、作为建筑材料强度较低的颗粒，但通常有利于植物生长。这种土壤中保持的水分有较高比例可供植物利用；而且这类土壤通常较年轻，含有可风化矿物，能为植物生长提供一定肥力。在高粉粒土壤中，侵蚀可能是需要重点管理的问题。

==== 黏粒

黏粒是最小的颗粒，摸起来通常有“黏手”的感觉。其单位质量表面积远高于砂，因此与土壤中其他物质（如水）相互作用的能力更强。可以把黏粒想象成书中一页页的纸：在给定重量或体积下有很大表面积，水分要干透或穿过它需要很长时间。虽然黏粒能保持大量水分，但并非全部可供植物吸收。安排田间作业时间、提供通气、改善排水，都可能是黏质土壤中富有挑战性的方面。

== 质地类别

质地类别把砂、粉粒、黏粒含量相近的土壤归为一类，以帮助管理决策。我们可能会把“黏粒”当作一种颗粒来谈论，但“黏质质地”要求土壤中 40% 以上属于黏粒粒级。一般来说，对管理最重要的词放在最后，前面加上修饰词。

例如，考虑砂土（sand）、壤质砂土（loamy sand）和砂质壤土（sandy loam）。沿着三角形底部的坐标轴，我们看到：砂土需要至少 85% 的砂；壤质砂土需要 70%；而砂质壤土在黏粒含量也低时，砂的含量可以低至 45%。因此，与砂粒相关的管理难题（如持水能力低）在砂土中最突出，其次是壤质砂土，然后是砂质壤土。

#block(width: 100%, inset: (x: 0.6em, y: 0.4em), fill: water-bg, stroke: (left: 1.8pt + accent2))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #text(size: 8.8pt)[*视频概览：*#link("https://www.youtube.com/watch?v=jBEzgvxHC5A")[https://www.youtube.com/watch?v=jBEzgvxHC5A]]
]

#block(above: 0.7em, below: 0.6em, width: 100%, inset: (x: 0.6em, y: 0.45em), fill: luma(246), stroke: (left: 1.8pt + accent3))[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 9.8pt, weight: "bold", fill: accent)[了解更多]
  #v(0.15em)
  访问 NRCS 土壤质地计算器#super[1]，根据砂、粉粒和黏粒的百分比计算单点质地类别。
]

#kt[
  - 颗粒按大小分为砂、粉粒和黏粒
  - 每种颗粒关联不同的土壤功能或性质：
    - 砂：通气性高，持水和保肥能力低
    - 粉粒：强度低、易侵蚀，但有效水含量高
    - 黏粒：保肥和持水能力高，通气性低
  - 质地是决定土壤功能与管理难题的重要因素
]
#refs(([NRCS. (n.d.). *Soil Texture Calculator*. https://www.nrcs.usda.gov/wps/portal/nrcs/detail/soils/survey/?cid=nrcs142p2_054167],))
])

#chap(7, "土壤发生层", "安伯·安德森", [
#obj[
  - 将土壤发生层与层内发生的过程对应起来
  - 根据特征识别发生层
  - 根据给定的层序预测潜在的管理或利用难题
]
#kw[发生层、发育、亚层]

#block(width: 100%, inset: (x: 0.6em, y: 0.4em), fill: water-bg, stroke: (left: 1.8pt + accent2))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #text(size: 8.8pt)[*视频概览：*#link("https://www.youtube.com/watch?v=BUt9gAvb_1o")[https://www.youtube.com/watch?v=BUt9gAvb_1o]]
]

== 发生层概览

土壤发生层是描述土层内主要发生过程的一般性概念。下图概括主要发生层的颜色、黏粒含量趋势、结构与有机质含量趋势。

#tbl(
  [表：主要土壤发生层概览],
  table(
    columns: (auto, auto, auto, 1fr),
    align: (center + horizon, center + horizon, center + horizon, left + horizon),
    table.header([*发生层*], [*含义*], [*代表性颜色*], [*结构与特征*]),
    [*O*], [有机层], table.cell(fill: rgb("#4a3520"))[], [植物残体与腐殖质，常见于森林或湿地地表。],
    [*A*], [矿质表土层], table.cell(fill: rgb("#5a3d25"))[], [矿质颗粒与有机质混合，常具有团粒结构；是根系与生物活动最集中的部位。],
    [*E*], [淋溶层], table.cell(fill: rgb("#c7b29a"))[], [黏粒、铁铝氧化物等被淋失，颜色较浅；常呈片状结构。],
    [*B*], [淀积层/心土层], table.cell(fill: rgb("#8b6239"))[], [黏粒、铁铝氧化物、碳酸盐等在此淀积；常见块状、棱柱状或柱状结构。],
    [*C*], [母质层], table.cell(fill: rgb("#b59c7a"))[], [受成土作用影响较小、未固结的母质。],
    [*R*], [基岩], table.cell(fill: rgb("#c9bba7"))[], [坚硬基岩。],
    table.hline(),
  ),
  extra: [黏粒含量随深度呈增加—减少的曲线变化；有机质含量在表层最高，随深度迅速降低。示意性质参考原书插图（Madeline Schill 绘，2021，Soils—Iowa’s Nature Series）。],
)

== 过渡层

有时某一层并不清楚地属于某一种过程，而是两种过程叠加。这类层称为过渡层，用两个大写字母表示，如 AB 或 BA。两个字母中前者代表占优势的过程。看起来相似但在中间加上斜线的记号，如 E/B 或 B/E，表示该层中存在两种过程的明显斑块，而不是平滑过渡。

#block(above: 0.7em, below: 0.6em, width: 100%, inset: (x: 0.6em, y: 0.45em), fill: luma(246), stroke: (left: 1.8pt + accent3))[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 9.8pt, weight: "bold", fill: accent)[延伸探索！]
  #v(0.15em)
  访问 NRCS 官方土系描述页面，查找一个土系描述及其中的发生层。提示：看看美国是否有与你同名或你家乡、最喜欢的城镇同名的土系。#super[1]
]

== 亚层

额外的英文小写字母用于进一步区分发生层。

#block(width: 100%, inset: (x: 0.6em, y: 0.4em), fill: water-bg, stroke: (left: 1.8pt + accent2))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #text(size: 8.8pt)[*视频概览：*#link("https://youtu.be/XrN68MEAy4M")[https://youtu.be/XrN68MEAy4M]]
]

#block(above: 0.7em, below: 0.6em, width: 100%, inset: (x: 0.6em, y: 0.45em), fill: luma(246), stroke: (left: 1.8pt + accent3))[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 9.8pt, weight: "bold", fill: accent)[延伸探索！]
  #v(0.15em)
  NRCS 分类中使用的全部发生层与亚层的描述，见《土壤描述与采样野外手册》（Field Book for Describing and Sampling Soils）第 46—51 页。#super[2]
]

=== 编号

为了区分不同发生层，末尾的数字表示因结构、氧化还原特征或颜色等其他差异而分开的同一类型土层的多个出现。发生层开头的数字表示它属于不同的沉积物或母质。由于我们可能不知道存在多少种母质，也未必能挖得足够深以找到全部母质，因此即使较老的沉积物在底部，编号也从地表开始。

#kt[
  - 发生层是描述土层中主要过程的一般概念
  - 并非每种土壤都包含全部发生层，同一剖面中有时会出现多个同类型发生层
]
#refs((
  [Natural Resources Conservation Service. (n.d.). *USDA-NRCS Official Soil Series Description View by Name*. https://soilseries.sc.egov.usda.gov/osdname.aspx],
  [Natural Resources Conservation Service. (n.d.). *Field Book for Describing and Sampling Soils*. https://www.nrcs.usda.gov/resources/guides-and-instructions/field-book-for-describing-and-sampling-soils/],
))
])

#chap(8, "土壤结构", "安伯·安德森", [
#obj[
  - 识别土壤结构及影响其发育的因素
  - 根据土壤条件或发生层等附加信息预测可能存在的结构
  - 解释结构如何影响植物生长或其他土壤功能
  - 预测管理措施可能如何影响结构
]
#kw[结构、团聚、团粒状、片状、块状、棱柱状、柱状、无结构]

== 结构

土壤结构是土壤颗粒聚集形成团聚体的形状。土壤团聚体，或砂、粉粒、黏粒以及有时有机物质的集合体，可以呈现多种不同形状。结构之所以重要，是因为它形成关键的空隙区域，对水分运动、根系生长和土壤生物都至关重要。

可以想想教室或你当前阅读本文的空间：当材料被有效地组织在一起时，才有空间进行各种互动；如果只是一堆建筑材料，这个空间就无法发挥同样的功能。

#fig("figures/p054_1.jpg", "即使在同一土壤或同一区域，管理措施也会影响结构。摄影：Amber Anderson。", width: 32%, maxh: 7.8cm)

#figrow(("figures/p055_1.jpg", "figures/p055_2.jpg"), "（左）这片森林 A 层以团粒状结构为主，夹有少量小团块；（右）此处可见片状结构，虽然较脆弱，尤其在约 7—8 cm 处，土壤中的线理呈水平方向而非垂直方向。摄影：Amber Anderson。", h: 6.0cm)

#block(width: 100%, inset: (x: 0.6em, y: 0.4em), fill: water-bg, stroke: (left: 1.8pt + accent2))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #text(size: 8.8pt)[*视频概览：*#link("https://www.youtube.com/watch?v=lZoXBe8mqpc")[https://www.youtube.com/watch?v=lZoXBe8mqpc]]
]

== 影响团聚的因素

多种因素影响土壤颗粒如何团聚。生物活动、有机质添加、干湿交替、冻融交替通常会增强团聚；而耕作、压实以及钠等化学性质会降低团聚。

== 结构形状

=== 团粒状（粒状）

这些圆润的颗粒群不能紧密堆积，留下更多空间让水分通过。它们最常见于有机质含量较高、根系生长健康且无明显压实的 A 层。

=== 片状

片状结构常见于 E 层，其天然裂隙呈水平方向而非垂直方向。它们容易被耕作破坏。注意，这与土壤过湿时作业机械形成的“片状”不同：虽然看起来有些相似，但天然片状结构是长期形成的。

#figrow(("figures/p056_1.jpg", "figures/p056_2.jpg"), "（左）耕作的影响由此可见：右侧耕作土芯中块状结构较多，左侧取自永久牧场的土芯中团粒状结构较多；（右）明尼苏达州西北部一个非常大的棱柱状结构体。摄影：Amber Anderson。", h: 6.4cm)

=== 块状

块状结构体常见于 B 层或耕作 A 层。可按形状分为有尖锐棱角的角状块状（常见于黏粒含量较高的土壤）和棱角较圆润的亚角状块状。

=== 棱柱状

其天然裂隙在垂直方向上比水平方向更长。就像照片中这个巨大的棱柱体一样，棱柱状结构一般见于 B 层。水分和根系很可能优先沿着结构体之间的裂隙运动。

#figrow(("figures/p057_1.jpg", "figures/p057_2.jpg"), "（左）南达科他州受钠影响的土壤中的柱状结构，在橙色钉子以上约 25 cm 深度处有明显钠积累；（右）该土壤近期沉积，尚无时间发育结构，因此被归为无结构。摄影：Amber Anderson。", h: 6.2cm)

=== 柱状

柱状是当钠影响棱柱状结构时形成的一种特殊结构。钠分散颗粒，使棱柱体顶部形成“松饼顶”或“爆米花”般的外观。这类土壤在农艺管理上颇具挑战，水分和根系都可能难以顺利穿过。

=== 无结构或单粒

这些“无结构”的单元表明，该土壤自沉积以来经历的变化有限。在冰碛物中，大块土体很可能沿受力点破裂，而不是沿预先存在的结构面散开。美国中西部土壤在约 5 英尺深处可能尚未发育结构，因为结构发育需要某种作用；那里根系、冻融、干湿交替等因素的活跃程度较低，变化较慢。

对于单粒土壤，缺乏细颗粒或有机质意味着没有足够的力量把砂粒维系在一起。这种效应你在沙坑或海滩可能见过：轻微的扰动就会使砂散成单个颗粒。

== 管理的影响

由于植物生长往往会增加土壤结构的发育，植物生长越多，通常结构越好。在草原生态系统中，可以预期出现强团粒结构。耕作可能对土壤结构产生负面影响，特别是在土壤条件不佳（通常过湿）时作业。就像前面建筑材料的例子：建墙时若某面墙被拆除或损坏，就必须先重建它，从而拖慢工程进度。

#kt[
  - 结构很重要，因为它反映土壤颗粒的排列方式
  - 土壤结构会随条件变化或扰动而随时间改变
  - 结构形状多样，它们提示水分和根系可能沿哪些天然裂隙运动
  - 管理会影响土壤结构
]
])

#chap(9, "土壤颜色", "安伯·安德森", [
#obj[
  - 识别影响土壤颜色的主要因素
  - 概述如何使用芒塞尔土壤比色卡
  - 根据给定的用途，利用土壤颜色判断潜在的管理难题
]
#kw[颜色、色调、明度、彩度、芒塞尔土壤比色卡、氧化还原特征]

土壤颜色是许多人在被要求描述土壤时首先能识别出的性质之一。虽然我们可能以为它很均一，但土壤颜色向下进入土壤以及横跨景观时都会迅速变化。这些变化可以指示土壤中正在发生的重要过程。例如，灰色可能指示过湿，因而可能不是修建地下室的好地方。影响土壤颜色的主要因素包括有机质积累和物质积累，下面详细说明。

#fig("figures/p060_1.jpg", "田纳西州发现的独特土壤颜色。摄影：Amber Anderson。", width: 34%, maxh: 7.8cm)

== 有机质积累

有机质积累会使土壤变暗，这在表层很常见。在一些草原来源的土壤中，如左图所示，这一暗色层可达数英尺；甚至可能延伸整个可见深度，尤其是在漫滩或坡脚接受额外物质输入的地方。

#fig("figures/p061_1.jpg", "该图显示表层有大量有机质积累。摄影：Amber Anderson。", width: 40%, maxh: 8.0cm)

== 氧化还原反应

氧化还原（redox，即 reduction-oxidation 的缩写）源于土壤氧气水平的变化，通常是孔隙被水填满而不是被空气填满。氧气在静水中扩散缓慢，微生物活动会耗尽已有的氧，造成还原或厌氧条件。

如果还原态铁遇到氧气，例如在根孔通道中或地下水位附近，它就会被氧化，在土壤中形成红色斑点。即使在干燥条件下这些斑点也可见，从而记录了正常条件，而不受近期降雨影响。

#figrow(("figures/p061_2.jpg", "figures/p062_1.jpg"), "（左）表层大量有机质积累；（右）该土体中存在明显的氧化还原特征。摄影：Amber Anderson。", h: 7.4cm)

== 物质积累

钙、石膏等物质的积累在某些情况下也会使土壤着色。对于钙或石膏，会呈现白色，常出现在半干旱条件下的 B 层，或景观中水分携钙、石膏或其他盐分进入后蒸发掉的位置。由于盐分不能蒸发，它们便留在土壤中。

在半干旱区，降雨足以把钙等物质从表层带走，但不足以将物质完全淋出剖面，因此一般会在 B 层中积累。

#fig("figures/p062_2.jpg", "土壤 B 层中白色的钙积累。摄影：Amber Anderson。", width: 40%, maxh: 8.0cm)

== 芒塞尔土壤比色卡

由于“深色”“红色”这样的简单描述在不同人看来含义不同，土壤学家使用标准记号来记录土壤颜色。

土壤颜色按如下格式记录：色页/明度/彩度。例如：10YR 2/1。

- 色页（Page/Hue）：颜色混合的种类或色调
- 明度（Value）：明亮或暗黑的程度
- 彩度（Chroma）：色彩的强度

#fig("figures/p063_1.jpg", "将土块放在芒塞尔土壤比色卡下比对，有助于识别土壤颜色，如图所示。摄影：Amber Anderson。", width: 46%, maxh: 8.2cm)

=== 如何使用芒塞尔土壤比色卡

#block(width: 100%, inset: (x: 0.6em, y: 0.4em), fill: water-bg, stroke: (left: 1.8pt + accent2))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #text(size: 8.8pt)[*视频概览：*#link("https://iowastate.instructuremedia.com/embed/3f0f8ff0-f570-4635-8df1-0d1ce0ced869")[https://iowastate.instructuremedia.com/embed/3f0f8ff0-f570-4635-8df1-0d1ce0ced869]]
]

#kt[
  - 颜色很重要，因为它指示土壤中可能发生的过程
  - 物质积累、氧化还原反应和矿物学都会影响观察到的颜色
  - 芒塞尔土壤比色卡是使各地土壤颜色标准化的工具
]
])

#chap(10, "容重与理想化土壤", "安伯·安德森", [
#obj[
  - 识别理想化土壤中可能存在的组分
  - 讨论压实与管理的影响
  - 在给定适当测量值的情况下计算容重
]
#kw[容重、压实、有效水、无效水、孔隙度]

== 理想化土壤

#block(width: 100%, inset: (x: 0.6em, y: 0.4em), fill: water-bg, stroke: (left: 1.8pt + accent2))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #text(size: 8.8pt)[*视频概览：*#link("https://www.youtube.com/watch?v=iDx45_h23SM")[https://www.youtube.com/watch?v=iDx45_h23SM]]
]

在理想化的土壤中，约 50% 的体积为孔隙，其余 50% 为固相；孔隙中一部分被空气占据，一部分被植物可利用水占据，还有一部分是被土壤束缚、植物无法利用的水。固相的密度（颗粒密度）通常约为 2.65 g/cm³，因此理想土壤的容重约为该值的一半，即约 1.3 g/cm³。容重显著升高会减缓甚至阻止根系生长。

== 容重

容重（bulk density）是土壤烘干重量除以土壤总体积。由于我们预期颗粒密度约为 2.65 g/cm³，在孔隙度为 50% 的理想情况下，容重应约为该值的一半。容重显著偏高会减缓或停止根系生长。

#block(width: 100%, inset: (x: 0.6em, y: 0.4em), fill: water-bg, stroke: (left: 1.8pt + accent2))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #text(size: 8.8pt)[*视频概览：*#link("https://youtu.be/2UTwNJqmv0w")[https://youtu.be/2UTwNJqmv0w]]
]

== 压实

#block(width: 100%, inset: (x: 0.6em, y: 0.4em), fill: water-bg, stroke: (left: 1.8pt + accent2))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #text(size: 8.8pt)[*视频概览：*#link("https://youtu.be/ixgtfZu1ZZk")[https://youtu.be/ixgtfZu1ZZk]]
]

压实会减少大孔隙，增加容重，限制根系穿透和气体交换，并降低水分入渗能力。

#kt[
  - 理想化土壤在充满空气、有效水和无效水的孔隙之间保持平衡
  - 若以植物生长为目标进行管理，压实会产生多种负面影响
  - 容重是土壤密度的量度；高容重有利于建筑，但会抑制植物生长
]
])

#chap(11, "土壤亚层与诊断特征", "安伯·安德森", [
#obj[
  - 比较并区分表层诊断层、亚层和诊断特征
  - 识别常见亚层、表层诊断层、下层诊断层/诊断特征
]
#kw[土壤发生层、亚层、表层诊断层、下层诊断层]

如前章所述，发生层可以附加进一步的代号，表示该层中具有重要意义的特征或对管理的意义；也可以对地表和地下发现的主要特征加以命名。我们使用表层诊断层（epipedon）、诊断性下层（diagnostic subsurface horizon）和亚层（subhorizon）来描述主发生层代号（O、A、E、B、C、R）未涵盖的附加信息。

先了解以下定义：

- *诊断层（diagnostic horizon）*＝其性质符合土壤分类所规定标准的土层，即具有用于识别土壤类型的关键特征的土层。
- *表层诊断层（epipedon）*＝具有共同特征的一个或多个连续的表层土层的组合。
- *下层诊断层（endopedon）*＝具有共同特征的一个或多个连续的地下层土层的组合。
- *发生层代号（horizon designation）*＝赋予发生层、表示其性质的字母。

注意，任一给定的诊断层可以包含多个发生层代号。

== 术语与例子

=== 诊断性表层（Diagnostic Epipedons）

诊断性表层指具有关键识别特征的土壤表层。主要类型包括：

- *松软表层（Mollic）*：通常深厚、暗色，且盐基饱和度高（即非酸性阳离子饱和度高，见阳离子饱和度一章），表明有机质大量积累；常见于草原地区或有机物质积累的地方。由一个或多个 A 层组成。
- *暗色表层（Umbric）*：与松软表层相似，但盐基饱和度低。由一个或多个 A 层组成。
- *有机表层（Histic）*：表层以有机质为主而非矿质物质。由一个或多个 O 层组成。
- *人为表层（Anthropic）*：人类改造显著，如表层存在人类搬运的物质。由一个或多个 A 层组成。
- *淡色表层（Ochric）*：不符合其他表层诊断层的特征。由一个或多个 A 层组成。
- 更多信息和图片见 NRCS《土壤系统分类图解指南》#super[1]。

=== 诊断性下层（Diagnostic Endopedons）

诊断性下层是由一个或多个相邻、具有区别特征的地下发生层组成的组合。它们是土壤中位于表层之下的其他重要特征。可选类型很多，这里列举几种：

- *黏化层（Argillic）*：该层中有显著的淀积黏粒。由一个或多个 B 层组成。
- *漂白层（Albic）*：显著淋溶的发生层，因淋失而非过湿而呈灰色或浅色。由一个或多个 E 层组成。
- *钙积层（Calcic）*：显著的钙积累。由一个或多个 B 层组成。
- *舌状层（Glossic）*：E 与 Bt 的一种特殊形式，淀积（E 或漂白）物质呈“舌状”向下伸入淀积层。其 B 层部分可以是黏化层、低活性黏化层（kandic）或钠质层（natric）。
- *石质或准石质接触面（Lithic or paralithic contact）*：剖面中出现的基岩（硬或软）。
- *钠质层（Natric）*：显著的钠盐积累，并伴有淀积黏粒积累。由一个或多个 B 层组成。
- *灰化淀积层（Spodic）*：具有有机质和/或暗色矿物积累的亚土层。由一个或多个 B 层组成。
- *雏形层（Cambic）*：发育微弱（例如淀积极少），不符合其他诊断性下层的特征。由一个或多个 B 层组成。
- 还有更多类型，见 NRCS《土壤系统分类图解指南》#super[2]。

=== 亚层

亚层进一步指示某一层内发生的过程，通常在野外识别。它们可能与进一步的诊断层或特征相关，但可能没有相应的实验室数据来支持更高的分类命名。例如 Bt 与黏化层的区别：“t”是表示淀积黏粒的亚层代号，说明描述土壤时观察到了黏粒胶膜；而黏化层（Argillic）表示存在显著的淀积黏粒，NRCS 对大多数土壤一般定义为黏粒含量达到上覆层的 1.2 倍。在多数情况下，这两者会在同一深度被描述，但也可能黏粒增加不够显著，使 Bt 不能达到黏化层的标准。类似的差异还包括因颜色要求不符而不能归为漂白层的 E 层，或不能归为钙积层的 Bk 层。

#tbl(
  [表：常见亚层代号及其野外指示特征],
  table(
    columns: (auto, auto, 1fr),
    align: (center + horizon, center + horizon, left + horizon),
    table.header([*亚层字母*], [*常出现于哪些主发生层*], [*野外指示特征*]),
    [p], [A], [耕翻或扰动，可能有犁沟线，因耕作或人类活动造成压实，也可能有其他指示。],
    [g], [E、B、C], [因过湿而呈灰化（潜育）颜色。],
    [w], [B], [发育微弱，未明确归入其他亚层。],
    [t], [B], [黏粒胶膜。],
    [ss], [B], [滑擦面；胀缩性黏粒以相交角度相互滑动形成的摩擦面。],
    [k], [B], [白色团块或包膜，滴加 HCl 起泡。],
    [y], [B], [白色石膏晶体团块，滴加 HCl 不起泡。],
    [x], [B], [脆磐（fragipan），硅胶结的根系限制层。],
    [r], [C], [看起来像基岩，但可用手工工具挖掘。],
    [d], [C], [致密/限制根系的层次。],
    table.hline(),
  ),
  size: 8.2pt,
)

#tbl(
  [表：亚层野外指示与对应诊断层],
  table(
    columns: (auto, 1fr, auto),
    align: (center + horizon, left + horizon, center + horizon),
    table.header([*亚层*], [*所需野外指示*], [*若有实验室数据支撑，该层可能为*]),
    [Bt], [黏粒胶膜], [黏化层（Argillic）],
    [Bk], [遇 HCl 起泡的白色物质], [钙积层（Calcic）],
    [Bn], [柱状结构或盐生植被], [钠质层（Natric）],
    table.hline(),
  ),
  size: 8.4pt,
)

== 例子

下面的土壤剖面同时具有黏化层和钙积层两个诊断性下层。每个下层诊断层都由多个发生层组成，而且两个诊断性下层彼此重叠。该土壤自上而下的发生层代号为：

+ A
+ Bt
+ Btk
+ Bk

其中 Bt 和 Btk 亚层属于黏化层；Btk 和 Bk 亚层属于钙积诊断层。

#fig("figures/p070_1.jpg", "堪萨斯州东北部该剖面除活根外，还在上述深度（小根孔中）显示碳酸钙积累，并在剖面下部显示滑擦面。摄影：Amber Anderson。", width: 50%, maxh: 8.8cm)

#kt[
  - *诊断层*：其性质符合土壤分类所规定标准的土层，即具有用于识别土壤类型的关键特征的土层。
  - *表层诊断层*：具有共同特征的一个或多个连续的表层土层的组合。
  - *下层诊断层*：具有共同特征的一个或多个连续的地下层土层的组合。
  - *发生层代号*：赋予土层的、表示其性质的字母。
  - *诊断性下层*：具有区别特征的一个或多个相邻地下发生层的组合。
  - *诊断性表层*：具有关键识别特征的土壤表层。
]
#refs((
  [Soil Survey Staff. (2015). *Illustrated guide to soil taxonomy* (version 2). Lincoln, Nebraska: U.S. Department of Agriculture, Natural Resources Conservation Service. https://www.nrcs.usda.gov/sites/default/files/2022-06/Illustrated_Guide_to_Soil_Taxonomy.pdf],
  [ibid.],
))
])
