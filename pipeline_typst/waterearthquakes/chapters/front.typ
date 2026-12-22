#import "../style.typ": *
// ============================================================
//  丛书信息、前言与致谢（罗马页码）
// ============================================================

#heading(level: 1, numbering: none, outlined: false, bookmarked: true)[丛书简介]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.7em)
  set text(size: 9.6pt)
  text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[Lecture Notes in Earth System Sciences（地球系统科学讲义）]
})

#par[
  “地球系统科学讲义”（Lecture Notes in Earth System Science，LNESS）丛书报道地球系统科学研究与教学中的新进展：从纳米与微米尺度现象的精细研究，到包括早期形成、演化与未来状态在内的整个地球系统。本丛书具有充分的跨学科性，涵盖岩石圈、大气圈、水圈与生物圈，以及人类与它们的相互作用。丛书出版以下作品：高级专题专著、质量上乘且具有广泛意义的技术报告，以及专题明确、内容聚焦且具有卓越价值的研讨会、考察与调查报告。顾名思义，丛书格外欢迎基于高级课程的手稿，例如讲座与教程合集、实验与野外课程教材以及暑期学校讲义。Lecture Notes in Earth System Science（LNESS）现亦收录 Springer 地球科学开放获取会议论文集。本丛书出版的会议论文集均可在知识共享许可协议下在线免费阅读，各篇论文的版权仍归作者所有。
]

#v(0.4em)
#block(inset: (left: 8pt), stroke: (left: 1pt + rule-gray))[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #set text(size: 9pt)
  更多关于本丛书的信息见 #link("http://www.springer.com/series/10529")[http://www.springer.com/series/10529]。
]

#heading(level: 1, numbering: none, outlined: false, bookmarked: true)[前言]

水与地震，乍看之下是两个彼此分离的主题，但它们确实相互作用。过去十年间，美国中部大陆发生了大量地震，这些地震由烃类开采过程中伴生有毒废水的注入所诱发，便是明证。这一现象推动了大量关于诱发地震活动的研究，进而使人们对水与地震相互作用的理解取得了远超我们约十年前出版第一本著作《地震与水》（Earthquakes and Water）时所呈现的进展。有三个新的研究方向与机遇推动了地震与水相互作用的研究。其一是越来越多地利用地下水的潮汐响应对地震引起的地下水系统变化进行定量化，这使地震水文学领域从偏重描述的研究转向更加定量的科学。其二，若干钻入活动断层带的钻探项目为断层的力学与热学性质提供了新的认识。其三，过去十年间的多次大地震产生了大量新数据，揭示出一些此前未知、出人意料的地下水对地震的响应。这些进展促使我们撰写本书，它与我们的第一部著作有显著不同。

众所周知，地震会在地表水和地下水中诱发广泛的响应。过去二十年对这些响应的研究表明，地壳渗透率——控制地下水流动与运移的最重要参数——是一种随时间和空间演化的动态性质。地壳渗透率的动态特性可能对我们理解地下水流动、污染物运移、矿物与矿床的形成以及地下储层安全具有根本意义。所观测到的现象还使我们能够探测浅部地壳中水文地质过程与力学变形之间的相互作用。因此，它们为了解水循环、构造运动与地壳性质之间的相互作用提供了洞见。正因如此，地震水文学研究也有望对地震前兆的本质提供更定量、更深入的理解，并评估它们是否确实是前兆。

本书的重点是理解地震诱发或改变的水文现象，以及诱发地震的水文地质过程。然而，“地震的水文学”与“地震诱发的水文现象”之间的界限有时是模糊的。例如，触发地震有时被解释为触发地震之后孔隙压力重新分布的结果。因此，触发地震活动可能是地震诱发水文现象的一个例子。所以，对后者的研究对于更好地理解至少某些地震的力学机制可能具有重要意义。

#v(0.8em)
#align(right)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  美国伯克利\
  Chi-Yuen Wang　（王其允）\
  Michael Manga　（迈克尔·曼加）
]

#heading(level: 1, numbering: none, outlined: false, bookmarked: true)[致谢]

我们要感谢许多学生、博士后和同事，他们与我们合作开展了与本书所综述主题相关的研究项目，或参加了我们讲授的“地震水文学”课程中富于启发的讨论。特别感谢 Christian Mohr 翻译了伊曼努尔·康德（Emmanuel Kant）的一段引文，用作第 1 章的开篇。感谢以下同事阅读本书部分章节的初稿并提出宝贵意见：薛莲、石泽明和张燕阅读了第 5 章，薛莲阅读了第 6 章，细野隆弘（Takahiro Hosono）和 Steven Breen 阅读了第 7 章，石耀霖阅读了第 8 章。感谢索诺玛生态中心（Sonoma Ecology Center）和 Gaye Lub 在我们继 2014 年南纳帕地震之后开展野外工作的初期阶段提供的协助，感谢王中和（Chung-Ho Wang）提供台湾的水位数据，感谢 Simon Cox 提供新西兰的液化数据，感谢河圭哲（Kyoochui Ha）提供韩国温度测量的技术细节。我们还要感谢 Emily Brodsky、Mai-Linh Doan、薛莲、Andrew Barbour、细野隆弘、Simon Cox、Heiko Woith、石耀霖、石泽明、张燕、廖欣、朱爱玉、Douglas Dreger、Shemin Ge、Tom Holzer、Matthew Weingarten、Chris Huber、Joel Rowland、Martin Saar、Max Rudolph、Noah Randolph-Flagg、Theresa Sawi、Mark Tingay、Richard Davies、Maria Brumm、Steve Breen、Marco Bonini、Zack Geballe、刘伟群、Ikuro Sumita、Atsuko Namiki、Steve Ingebritsen、Shaul Hurwitz、Christian Mohr、Oliver Korup、翟光、Manoocher Shirzaei、贾叶平（Yeeping Chia）和王中和（Chung-Ho Wang）富有启发的交流。Susan Storch 和 Lee-Ping Wang 协助收集了图 9.17 中的数据。最后，感谢美国国家科学基金会、密勒基础科学研究所以及美国国家航空航天局对本书研究与综合工作的支持。

#v(0.8em)
#align(right)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  美国伯克利\
  Chi-Yuen Wang\
  Michael Manga
]
