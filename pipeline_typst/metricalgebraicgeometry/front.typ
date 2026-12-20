// 前言、作者简介、致谢

本书源自我们为奥伯沃尔法赫（Oberwolfach）度量代数几何研讨班编写的讲义。奥伯沃尔法赫研讨班本质上是一所面向博士生和博士后的暑期学校。我们的研讨班于 2023 年 5 月 29 日至 6 月 2 日那一周举行。三位讲者每人讲授了全书的 15 章中的 5 章。授课之余，还有密集的工作讨论和富有启发的晚间交流。

在为研讨班准备材料时，我们受到如下想法的激励。19 世纪初，代数几何与微分几何之间并无区别，二者同属一门学科。几何学家研究三维空间中曲线与曲面的自然性质，例如曲率、奇点和定义方程。到了 20 世纪，这两条脉络分道扬镳。如今的标准课程把代数几何与微分几何安排在彼此相当孤立的课程中。

在当今，几何学对数据科学起着重要作用，这要求我们重新思考上文所惋惜的分裂。许多应用问题围绕度量问题展开，例如关于距离的优化问题。这些问题需要来自几何、代数与分析等不同领域的工具。

为了提供一条走向融合的路径，我们提出一组思想，称之为*度量代数几何*。这一术语是一个新造词，把度量几何与代数几何的名称结合在一起。它最初出现在 Madeleine Weinstein 的博士论文标题中（UC Berkeley，2021）。在古典基础之上，这一领域迈向一种新范式，把代数几何与微分几何中的概念结合起来，目标是发展适用于 21 世纪的实用工具。

科学中的许多问题都会导出实数域上的多项式方程。其解集是实代数簇。理解这些簇的距离、体积与角度——简而言之，理解其度量性质——对于数据建模与分析十分重要。优化与统计中的其他度量问题包括：极小化从某个簇到给定数据点的欧几里得距离。此外，在拓扑数据分析中，计算子流形的同调取决于曲率与瓶颈。相关的度量问题还出现在机器学习、计算机视觉几何、从数据中学习簇，以及 Voronoi 胞腔的研究之中。

本书面向广泛的研究者与学生读者，可供研讨班或自学使用。它也可作为研究生层次一学期课程的教材。关键先修要求是扎实的本科数学基础，尤其是代数与几何。统计、计算机科学与数值分析方面的课程训练，以及使用数学软件的经验，也会有所助益。

希望您喜欢本书。它将邀请您形成自己的视角，并与他人分享。

#v(0.8em)
#align(right)[
  Osnabrück　Paul Breiding \
  Stockholm　Kathlén Kohn \
  Leipzig　Bernd Sturmfels \
  2023 年 11 月
]

#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[作者简介]

*Paul Breiding* 是奥斯纳布吕克大学（University of Osnabrück）数据科学数学方法方向的教授。他还是 Emmy Noether 研究组组长，以及美因茨科学与文学学院成员。2021 年，他获得 SIAM 代数几何活动小组颁发的早期职业奖。Paul 的研究兴趣在于数值代数几何与随机代数几何。

*Kathlén Kohn* 是斯德哥尔摩 KTH 的终身轨助理教授。她利用代数方法研究计算机视觉、机器学习与统计问题背后的几何结构。因在计算机视觉方面的研究，Kathlén 于 2019 年获得国际计算机视觉大会（ICCV）最佳学生论文奖，并于 2023 年获得瑞典欧莱雅—联合国教科文组织“女性与科学”奖。

在加州大学伯克利分校工作多年之后，*Bernd Sturmfels* 现在担任德国莱比锡马克斯·普朗克数学科学研究所所长，领导非线性代数研究组。他出版了 10 部著作和 300 篇论文，指导过 60 多名博士生和无数博士后。Bernd 的研究兴趣涵盖代数几何、组合学，以及统计、优化与理论物理。

#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[致谢]

本书作者衷心感谢以下 21 位热情而勤勉的奥伯沃尔法赫度量代数几何研讨班参与者（研讨班于 2023 年 5 月 29 日至 6 月 2 日那一周举行）。他们在研讨班期间及之后的反馈，对本书的写作极为重要。没有他们的投入，这项工作将无法完成：

Patience Ablett、Yueqi Cao、Nick Dewaele、Mirte van der Eyden、Luca Fiorindo、Sofia Garzon Mora、Sarah-Tanja Hess、Emil Horobet、Nidhi Kaihnsa、Elzbieta Polak、Hamid Rahkooy、Bernhard Reinke、Andrea Rosana、Felix Rydell、Pierpaola Santarsiero、Victoria Schleis、Svala Sverrisdóttir、Ettore Teixeira Turatti、Máté László Telek、Angelica Marcela Torres Bustos 与 Beihui Yuan。

除奥伯沃尔法赫的参与者之外，我们还从许多其他人那里获得了反馈。我们非常感谢以下 26 位数学家对本书草稿版本发来的“错误报告”：

Viktoriia Borovik、Shelby Cox、Karel Devriendt、Sarah Eggleston、Hannah Friedman、Lukas Gustafsson、Marvin Hahn、Leonie Kayser、Yelena Mandelshtam、Orlando Marigliano、Stefano Mereta、Dmitrii Pavlov、Rosa Preiß、Kemal Rose、Anna-Laura Sattelberger、Elima Shehu、Luca Sodomaco、Monroe Stephenson、Francesca Tombari、Raluca Vlad、Ada Wang、Madeleine Weinstein、Maximilian Wiesmann、Daniel Windisch、Elias Wirth 与 Maksym Zubkov。

我们感谢 Chiara Meroni 对第 14 章的重要贡献。14.3 节中关于 SDP 层级的内容出自 Chiara。

最后，我们格外感谢 Thomas Endler 绘制了本书中的插图。也感谢 Madeline Brandt 提供了图 8.1 的草稿。
