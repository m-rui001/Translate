#import "../style.typ": *


= 致谢

本书始于我在 2010 年冬季学期于麦吉尔大学开设的一门课程讲义，课程题为《四元数代数与志村曲线的计算方面》。我要感谢 Math 727 班的同学们，他们进行了宝贵的讨论并指出了错误：Dylan Attwell-Duval、Xander Faber、Luis Finotti、Andrew Fiori、Cameron Franc、Adam Logan、Marc Masdeu、Jungbae Nam、Aurel Page、Jim Parks、Victoria de Quehen、Rishikesh、Shahab Shahabi 和 Luiz Takei。这门课程是专题学期“应用与实验科学中的数论”的一部分，由 Henri Darmon、Eyal Goren、Andrew Granville 和 Mike Rubinstein 在魁北克蒙特利尔的数学研究中心（CRM）组织。此次延长访问得以成行，承蒙佛蒙特大学工程与数学学院院长 Dominico Grasso 和数学与统计系主任 Jim Burgmeier 慷慨相助。我由衷感谢他们的支持。

长时间搁笔之后，我在加州大学伯克利分校休假期间继续写作。几位学生参加了这些讲座，并提供了有益的反馈：Watson Ladd、Andrew Niles、Shelly Manber、Eugenia Rosu、Emmanuel Tsukerman、Victoria Wood 和 Alex Youcis。感谢 Ken Ribet 资助我的访问并帮助组织这些讲座。我在达特茅斯学院 2013 年秋季学期和 2014 年冬季学期的休假，得益于副院长 David Kotz 的努力；感谢他给予我的支持。休假期间，我进一步完善了本书，为在法国萨兰莱班贝桑松数学实验室举办的短期课程做准备。该课程以勃兰特模为主题，是“数论中的代数与显式方法短期课程”的一部分，由 Cécile Armana 和 Christophe Delaunay 组织。

此外，我还要感谢 2014 年春季在达特茅斯参加 Math 125《四元数代数》课程的各位耐心同学（Daryl Deford、Tim Dwyer、Zeb Engberg、Michael Firrisa、Jeff Hein、Nathan McNew、Jacob Richey、Tom Shemanske、Scott Smedinghoff 和 David Webb），以及 2015 年夏季参加 Math 125《离散群几何》课程的同学（Angelica Babei、Ben Breen、Sara Chari、Melanie Dennis、James Drain、Tim Dwyer、Jon Epstein、David Freund、Sam Kater、Michael Musty、Nicolas Petit、Sam Schiavone、Scott Smedinghoff 和 Everett Sullivan）。我也十分感谢 2015 年秋季在布朗大学计算与实验数学研究所（ICERM）授课期间收到的反馈。当时的课程属于“朗兰兹纲领计算方面”学期项目。特别感谢 Henri Cohen、Edgar Costa、David Farmer、Winnie Li、David Roberts 和 Drew Sutherland 提出的意见与问题。

撰写本书期间，我获得了美国国家科学基金会数学科学部的资助：项目“四元数代数、志村曲线与模形式：算法与算术”（DMS-0901971，2009 年 7 月至 2011 年 8 月）以及 CAREER 项目“算术几何中的显式方法”（DMS-1151047，2012 年 7 月至 2018 年 7 月）；此外，我还获得了西蒙斯数学与物理科学合作项目资助“算术几何、数论与计算”（自 2017 年 9 月起）。本书的开放获取出版部分得益于达特茅斯学院通过教师研究与专业发展基金、John M. Manley Huntington 奖以及达特茅斯图书馆开放获取出版项目提供的慷慨支持。

我在达特茅斯学院任教期间写作本书，多少也算合情合理：四元数的历史与达特茅斯的数学史交织在一起。十九世纪达特茅斯教授唯一的数学著作出自 Arthur Sherburne Hardy 博士之手；他是 1881 年四元数著作《四元数要义》[Har1881] 的作者。Brown 对这本书的评价是：

这本书虽算不上鼓舞人心，却足够合用。达特茅斯竟能开设这样一门艰深领域的课程，本身就颇为难得；只要恰好同时有学生和教师，这门课实际上还开过几次 [Bro61, 第 2 页]。

我只希望本书能得到更好的评价！

说些个人的话：在我的数学人生中，我受益于许多卓越教师与合作者的洞见；他们带来的积极影响，希望也能在这份手稿中有所体现。在众多给予我启发和指引的人中，我特别要感谢 Pete L. Clark、Bas Edixhoven、Benedict Gross、Hendrik Lenstra 和 Bjorn Poonen。

还要感谢许多提供宝贵意见、纠正错误、解答问题并给予反馈的人：Konstantin Ardakov、Sarah Arpin、Asher Auel、Andreas Bächle、John Boxall、Ben Breen、Juliusz Brzezinski、Billy Chan、Pierre Clare、France Dacar、Lassina Dembélé、Juanita Duque Rosero、Kirsten Eisentraeger、John Enns、Zak Evans、Steven Galbraith、Darij Grinberg、Joseph Gunther、Jonathan Hanke、Thorsten Herrig、Aleksander Horawa、Will Jagy、Ariyan Javanpeykar、BoGwang Jeon、Chan-Ho Kim、Robert Kucharczyk、Joel Laity、Dion Leijnse、Patrick Lenning、Chao Li、Wen-Wei Li、Benjamin Linowitz、Travis Morrison、Ariel Pacetti、Lorenz Panny、Jennifer Park、Carl Pomerance、Jose Pujol、Matthieu Rambaud、John Riccardi、Sam Roven、Nithi Rungtanapirom、Ciaran Schembri、sibilant、Jana Sotakova、Tom Shemanske、Daniel Smertnig、Jim Stankewicz、Kate Stange、Drew Sutherland、Nicole Sutherland、Jacob Swenberg、Anne van Weerden、Annalena Wernz、Mckenzie West、Dana Williams、Jiangwei Xue 和 Vitthal Yellambalse。C. Emily I. Redelmeier 为图表提供了出色的技术协助，我对此深表谢意。特别感谢匿名审稿人提出的建设性意见，也感谢 Sara Chari、Peter Landweber、Joe Quinn 和 Grant Molnar 仔细审读本书。书中尚存的错误和疏漏当然由我本人负责；若您发现错误或有其他建议（例如补充参考文献、替代证明、更多习题或应用），请通过 jvoight\@gmail.com 联系我。已汇总的勘误和修订版将发布在本书网页 http://quatalg.org 上。

在本书写作过程中，有些时刻进展艰难；我由衷感谢那些曾给予我鼓励的人：Srinath Baba、Chantal David、Matthew Greenberg 和 Kristina Loeschner、全国教师发展与多元化中心（NCFDD）的 Laurie Johnson、David Michaels、Tom Shemanske，以及我的母亲 Connie Voight。感谢你们所有人！我也感谢 Springer 的编辑 Marc Strauss 和 Loretta Bartolini，他们给予了专业的指导。最后，我要向我的伴侣 Brian Kennedy 表达最深切的谢意：没有他的耐心、沉着和机智，本书便不可能完成。俗话说，幸福是一段旅程，而非一个目的地；我想，幸福的数学也是如此。很幸运，在这段旅程中，我拥有个人生活和职业生涯上的陪伴。
