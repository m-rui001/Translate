#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#show: book

#page(margin: 0pt, numbering: none, header: none, footer: none, paper: "a4")[
  #block(width: 100%, height: 5.6cm, fill: rgb("#6d3b1e"))[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #align(center + horizon)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 8.8pt, fill: rgb("#e8d5c0"), tracking: 0.12em)[ROUTLEDGE WORLD ARCHAEOLOGY　·　劳特利奇世界考古学丛书]
      #v(0.85cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 38pt, weight: "bold", fill: rgb("#fbf6ef"))[伊朗考古]
      #v(0.32cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 15.5pt, fill: rgb("#f0dfcc"))[从旧石器时代到阿契美尼德帝国]
    ]
  ]
  #block(width: 100%, height: 13.4cm, clip: true, image("figures/fig_2.10.jpg", width: 100%))
  #block(width: 100%, height: 9.6cm, fill: rgb("#2d1b10"))[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #align(center + horizon)[
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 13.5pt, fill: rgb("#f3e6d8"))[罗杰·马修斯　哈桑·法泽利·纳什利　著]
      #v(0.3cm)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 12pt, fill: rgb("#dcc7ae"))[坟头草　译]
      #v(1.0cm)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 8.8pt, fill: rgb("#bda68c"))[THE ARCHAEOLOGY OF IRAN FROM THE PALAEOLITHIC TO THE ACHAEMENID EMPIRE]
      #v(0.28cm)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 8.2pt, fill: rgb("#bda68c"), tracking: 0.1em)[ROUTLEDGE　TAYLOR & FRANCIS GROUP]
    ]
  ]
]
#counter(page).update(1)
#set page(numbering: "i")
#align(center)[
  #v(4.2cm)
  #set par(first-line-indent: 0pt, justify: false)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 23pt, weight: "bold", fill: accent)[伊朗考古]
  #v(0.6cm)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 14pt, fill: luma(60))[从旧石器时代到阿契美尼德帝国]
  #v(2.2cm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, fill: luma(90), tracking: 0.1em)[ROUTLEDGE WORLD ARCHAEOLOGY]
  #v(0.4cm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, fill: luma(110), style: "italic")[The Archaeology of Iran from the Palaeolithic to the Achaemenid Empire]
]

#pagebreak()
#align(center)[
  #v(3.2cm)
  #set par(first-line-indent: 0pt, justify: false)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 27pt, weight: "bold", fill: accent)[伊朗考古]
  #v(0.55cm)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 16pt, fill: luma(40))[从旧石器时代到阿契美尼德帝国]
  #v(1.7cm)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 12.5pt)[罗杰·马修斯　哈桑·法泽利·纳什利　著]
  #v(0.35cm)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 11pt, fill: luma(60))[坟头草　译]
  #v(0.9cm)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 9.6pt, fill: luma(80))[插图编辑：艾米·理查森（Amy Richardson）]
  #v(2.2cm)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 9.5pt, fill: luma(70), tracking: 0.08em)[ROUTLEDGE　世界考古学丛书]
  #v(0.4cm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, fill: luma(100))[LONDON AND NEW YORK]
]

#pagebreak()
#v(1.2cm)
#set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.55em)
#set text(size: 9pt, fill: luma(45), font: ("Times New Roman", "Noto Serif SC"))
#text(weight: "bold", size: 10pt)[伊朗考古：从旧石器时代到阿契美尼德帝国]

原著：Roger Matthews and Hassan Fazeli Nashli, *The Archaeology of Iran from the Palaeolithic to the Achaemenid Empire*. London and New York: Routledge, 2022.

First published 2022 by Routledge, 2 Park Square, Milton Park, Abingdon, Oxon, OX14 4RN, and by Routledge, 605 Third Avenue, New York, NY 10158.

© 2022 Roger Matthews and Hassan Fazeli Nashli. 插图编辑：Amy Richardson。

The Open Access version of this book, available at www.taylorfrancis.com, has been made available under a Creative Commons Attribution-Non Commercial-No Derivatives 4.0 license（知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议，CC BY-NC-ND 4.0）。

ISBN: 978-1-032-12332-5 (hbk)；978-0-415-69169-7 (pbk)；978-1-003-22412-9 (ebk)；DOI: 10.4324/9781003224129。

封面图片：© Bruno Overlaet（英文原版封面）；中文版封面采用原书图 2.10（照片来源：Hassan Fazeli Nashli）。

中文译本由坟头草翻译、整理并排版，仅供学术研究与学习交流之用；原著权利归原作者与 Routledge 所有。译文如有疏漏，敬请读者指正。

#pagebreak()
#align(center)[
  #v(7.2cm)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.9em)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 12pt, fill: luma(50), style: "italic")[本书献给伊朗的过去之未来，以及所有研习它的人。]
]

#pagebreak()
#v(1.0cm)
#set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.62em)
#text(font: ("Noto Sans SC", "Times New Roman"), size: 14pt, weight: "bold", fill: accent)[劳特利奇世界考古学丛书]
#v(0.4cm)
#text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, fill: luma(90))[Routledge World Archaeology]
#v(1.0cm)
#text(size: 9.6pt, fill: luma(40))[丛书书目（据英文原版）：]
#text(size: 9.4pt)[_The Ancient Central Andes_　Jeffrey Quilter]
#text(size: 9.4pt)[_Prehistoric Britain, 2nd edition_　Timothy Darvill]
#text(size: 9.4pt)[_Ancient Turkey_　Antonio Sagona, Paul Zimansky]
#text(size: 9.4pt)[_Ancient Southeast Asia_　John Norman Miksic, Goh Geok Yian]
#text(size: 9.4pt)[_Archaeology of the Southwest, 3rd edition_　Maxine E. McBrinn, Linda S. Cordell]
#text(size: 9.4pt)[_Archaeology of Pacific Oceania: Inhabiting a Sea of Islands_　Mike Carson]
#text(size: 9.4pt)[_The Archaeology of Iran from the Palaeolithic to the Achaemenid Empire_　Roger Matthews, Hassan Fazeli Nashli]

#pagebreak()
#outline(title: [目录], depth: 2)

#pagebreak()
#list-of-figures()
#pagebreak()
#list-of-tables()

#pagebreak()
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[前言与致谢]

这本书的制作花费了相当长的时间。它的历史始于2002年的一次电子邮件交流，这次交流导致了一次旅行，从而制定了计划并提交了资助申请。居里夫人国际奖学金计划的成功使我们中的一个人能够与另一个人一起在雷丁大学度过两年（2011-2013年），为本书进行研究。现在，距离该团契开始整整十年多了，我们已经准备好将我们的船下水了。愿他们风雨不要太大。

在这本书中，我们在很大程度上借鉴了全球学者对从旧石器时代到铁器时代的伊朗问题的研究，采取了一种反复强调和探索考古证据的特殊价值的方法。这些章节大致按时间顺序排列，第4章至第11章也按地区顺序排列。我们的方法是首先呈现来自关键地点的证据，以粗体形式逐个地点、逐个地区地引用，并考虑与每个时期乃至更广泛的范围相关的主要主题、辩论和问题。在第12章中，我们通过回到第1章中阐述的关键问题来结束本卷。

关于地点、民族和其他专有名称的拼写，我们没有尝试在整本书中强加标准的拼写法。我们的方法始终接受通用做法，即我们几乎总是指每个遗址的第一个或主要挖掘机所采用的拼写，包括 Tal、Tall、Tell、Tol、Tapeh、Tappeh、Tepe、Teppe 等高度不同的拼写。在常用的地方，我们通常保留前缀 Tal 或 Tepe 名称，特别是在遗址分布图随附的按字母顺序排列的列表中。同样，我们对在专有名称中使用 enclitic 或 ezāfe 也没有采取强硬立场，同样遵循常见用法。除第4章外，所有日期均以校准 BC 形式给出，无论是源自辐射分析还是其他方式。

我们非常感谢世界各地的许多人使本书得以出版。首先，我们衷心感谢所有支持本书研究、支持本书彩色制作以及作为开放获取出版物免费提供的资助组织。欧盟 FP7居里夫人入境国际奖学金计划（赠款 PIIF-GA-2010-271787）、雷丁大学考古学、地理和环境科学研究基金、雷丁大学考古系研究基金、雷丁大学专着开放获取基金、雷丁大学研究捐赠信托基金以及欧盟地平线2020计划为第4-6章的研究提供了慷慨的资助通过欧洲研究理事会为 MENTICA 项目提供的高级赠款——中东新石器时代转型：综合社区方法（赠款 ERC AdG 787264）。北京大学人文社会科学研究所让我们之一（HFN）在2019年长期专注于本书的研究。

我们永远感谢 John Alden、Fereidoun Biglari、François Desset、Claudia Glatz、John Curtis、Benjamin Mutin、Holly Pittman、Amy Richardson、Mitchell Rothman、Geoffrey Summers、Lloyd Weeks、Ruth Young 和 Melinda Zeder 抽出时间阅读书籍提案、起草文本并提供富有洞察力和支持性的反馈。芭芭拉·赫尔温 (Barbara Helwing) 尚未出版的关于公元前三千年考古学和伊朗西部年代学的《奥秘》卷代表了综合性学术的一项令人印象深刻的壮举，在本书出版前仅短暂提及过。我们衷心感谢芭芭拉允许访问该卷。数十位学者通过倾听或通过电子邮件发送 pdf 提供了帮助——如果我们没有在这里提及您的名字，请接受我们最深切的感谢和诚挚的歉意。我们还要感谢德黑兰和伊朗其他地方以各种方式提供帮助的许多学生和同事，特别是：Babak Rafiei Alavi、Hussainali Kavoush、Mehrdad Malekzadeh、Mehdi Omidfar、Mojtaba Safari 和 Mahnaz Sharifi。

我们很幸运能够筹集到足够的资金来支持我们对全书彩色插图的愿景，从而能够包含总共500多个人物。正如下面的名单所强调的那样，学者们对我们在这项努力中提出的各种支持请求的回应异常慷慨和普遍。对于提供图像和/或相关许可方面的帮助，我们向以下人员（按姓氏字母顺序排列）表示深切的谢意，并在相关图片说明中适当引用：

#block(width: 100%, above: 0.4em, below: 0.6em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
#text(size: 8.8pt, fill: luma(50))[Akbar Abedi, Hassan Afshari, Damien Agut-Labordère, Roonak Ahmadinia, Hojatollah Ahmadpour, Loghman Ahmadzadeh, Sajjad Alibaigi, Abbas Alizadeh, Karim Alizadeh, Susan Allison, Javier Álvarez-Mon, Sheler Amelirad, Marta Ameri, Sara Andam, Alireza Askari, Mohammad Atayi, Hassan Basafa, Reinhard Bernbeck, Anne-Catherine Biedermann, Fereidoun Biglari, Alireza Binandeh, Andrea Blaser, Rémy Boucharlat, François Bridey, Nicole Brisch, Pascal Butterlin, Pierfrancesco Callieri, Stacy Carolin, B. N. Chagny, Alireza Askeri Chaverdi, Philippe Clancier, Nicholas Conard, Julien Cuny, John Curtis, Roberto Dan, Michael Danti, Hojjat Darabi, Hossein Davoudi, Mostafa Dehpahlavan, François Desset, Mustapha Djabellaoui, Morteza Djamali, Geoff Emberling, Nasir Eskandari, Virginie Fabre, Hamid Fahimi, Nicolas Filicic, Omran Garazhian, Iravani Ghadim, Mahmudy Gharaie, Taher Ghasimi, Felicity Goldsack, Hilary Gopnik, Michael Gregg, Mohammad-Ali Hamzeh, Ata Hasanpour, Yousef Hassanzadeh, Barbara Helwing, Morteza Hessari, Reza Heydari, Frank Hole, Ehsan Hoseini, Javad Hossainzadeh, Mozhgan Jayez, Francis Joannès, Mehdi Kazempour, Morteza Khanipour, Hosein Azizi Kharanaghi, Stephan Kroll, Karl Lamberg-Karlovsky, Alessandra Lazzari, Suzanne Leroy, Cynthia Mackey, Ali Mahfroozi, Wendy Matthews, David Meier, Behzad Mofidi-Nasrabadi, Abbas Moghaddam, Hussain Moradi, Mehdi Mortazavi, Peder Mortensen, Benjamin Mutin, Reza Naseri, Jebrael Nokandeh, Kyle Olson, Bruno Overlaet, Clélia Paladre, Alessio Palmisano, Hermann Parzinger, Stephanie Peeters, Alessandro Pezzati, Peter Pfälzner, Christian Piller, Holly Pittman, Clemens Reichel, Reza Rezalou, Tobias Richter, Adriano Rossi, Mitchell Rothman, Sara Saeedi, Seyed Mansour Seyed Sajjadi, Alireza Sardari, Martin Sauvage, Arash Sharifi, Ashish Sinha, Arkadiusz Sołtysiak, Gil Stein, Geoffrey Summers, Ilkhan Tabasom, Margareta Tengberg, Judith Thomalsky, Chris Thornton, Aliakbar Vahdati, Hamid Reza Valipour, Regis Vallet, Massimo Vidale, Mary Voigt, Jade Whitlam, Nicola Woods, Ramin Yashmi, Ruth Young, Rouhollah Yousefi, Paul Zimansky and Zahra Sanatgar.]]

我们要特别感谢 Routledge 的所有人，他们在过去十年多的时间里，在这个项目的发展过程中表现出了非凡的耐心和理解，尤其是 Matthew Gibbons，以及 codeMantra 的 Kangan Gupta 和 Assunta Petrone 的最后推动者。

如果没有几位特别人士的支持和投入，本书的完成是不可能的。我们永远感谢莫妮卡·帕尔梅罗·费尔南德斯和大卫·穆德在本书准备的许多方面提供的巨大帮助，特别是插图和参考书目，他们与艾米·理查森一起编写了本书的大量参考书目，我们相信这些参考书目本身将成为未来几年宝贵的研究资源。艾米·理查森 (Amy Richardson) 负责监督与插图相关的所有事项，并制作了大量插图，包括创新的解释性地图，我们对艾米·理查森 (Amy Richardson) 表示最深的谢意，她的能力和独创性在本书的每一页中都熠熠生辉。共同撰写这本书还有一个额外的好处，那就是使我们能够在合作研究中开发新的方向，这肯定会在未来几年取得成果。最后，我们向我们的合作伙伴和同事 Wendy Matthews 和 Ommolbanin Nasrzadeh Nashli 致以最深切的感谢，他们从开始到完成一直鼓励并参与该项目。非常感谢大家！

#align(right)[#set par(first-line-indent: 0pt)
罗杰·马修斯英国雷丁2021年8月26日]
#align(right)[#set par(first-line-indent: 0pt)
哈桑·法泽利·纳什利德黑兰，伊朗伊斯兰共和国4 Shahrivar 1400]
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"

#include "chapters/ch02.typ"

#include "chapters/ch03.typ"

#include "chapters/ch04.typ"

#include "chapters/ch05.typ"

#include "chapters/ch06.typ"

#include "chapters/ch07.typ"

#include "chapters/ch08.typ"

#include "chapters/ch09.typ"

#include "chapters/ch10.typ"

#include "chapters/ch11.typ"

#include "chapters/ch12.typ"

#include "chapters/refs.typ"
#include "chapters/index.typ"
