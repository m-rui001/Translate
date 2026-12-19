#pagebreak(weak: true)
#heading(level: 1, numbering: none, outlined: true)[前言]

本书是分布式算法理论的入门教材，重点介绍分布式图算法（网络算法）。涵盖的主题包括：

- *计算模型：* 分布式算法究竟是什么？当我们说一个分布式算法求解某个计算问题时，究竟是什么意思？
- *算法设计与分析：* 哪些计算问题可以用分布式算法求解？哪些问题可以*高效*求解？怎样求解？
- *可计算性与计算复杂性：* 哪些计算问题*根本无法*用分布式算法求解？哪些问题不能*高效*求解？原因是什么？又该如何证明？

本书不要求读者具备分布式系统的预备知识。书中假定读者掌握离散数学与图论的基本知识，并熟悉本科阶段的计算模型、计算复杂性、算法与数据结构等课程中的基本概念。

#heading(level: 2, numbering: none, outlined: true)[关于本课程]

本教材用于支持阿尔托大学（Aalto University）的讲座课程 *CS-E4510 分布式算法*。该课程为 5 个 ECTS 学分，共 12 周讲座。每周我们讲授本书的一章，学生须完成该章的测验以及至少三道习题。

#heading(level: 2, numbering: none, outlined: true)[致谢]

感谢
Jaakko Alasaari、Alkida Balliu、Sebastian Brandt、Arthur Carels、Jacques Charnay、Faith Ellen、Massimo Equi、Aelitta Ezugbaya、Mika Göös、Jakob Greistorfer、Jana Hauer、Nikos Heikkilä、Joel Kaasinen、Samu Kallio、Mirco Kroon、Siiri Kuoppala、Teemu Kuusisto、Dang Lam、Tuomo Lempiäinen、Christoph Lenzen、Darya Melnyk、Abdulmelik Mohammed、Christopher Purcell、Mikaël Rabie、Joel Rybicki、Joona Savelainen、Stefan Schmid、Paul Schulte、Roelant Stegmann、Aleksandr Tereshchenko、Verónica Toro Betancur、Przemysław Uznański 以及 Jussi Väisänen
对反馈、讨论、意见以及协助安排本课程所提供的帮助。本工作部分得到芬兰科学院（Academy of Finland）资助，项目编号 252018。

#heading(level: 2, numbering: none, outlined: true)[网站]

更新与补充材料请见：

#align(center, link("https://jukkasuomela.fi/da2020/")[https://jukkasuomela.fi/da2020/])

#heading(level: 2, numbering: none, outlined: true)[许可]

本作品采用*知识共享署名 4.0 国际公共许可协议*（Creative Commons Attribution 4.0 International Public License）授权。要查看该许可协议的副本，请访问：

#align(center, link("https://creativecommons.org/licenses/by/4.0/")[https://creativecommons.org/licenses/by/4.0/])
