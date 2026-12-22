#import "../template.typ": *

// ================= 前言 =================
#ch[前　言]

#quote-block[
  #set text(size: 10.2pt)
  #align(center)[#text(font: sans, weight: "bold", size: 11pt)[确定性之终结]]
]

经典物理学及与之密切相关的工程力学取得了巨大成功——例如第谷·布拉赫（Tycho Brahe）的数据所验证的开普勒定律的精确性——却使我们陷入了确定性思维：尽管工程师们时刻要与数据不确定性打交道，但在今天的技术系统设计与使用实践中，模型不确定性的量化乃至结构不确定性的驾驭仍很少见到。

在本书中，我们完全承认普里戈金（Prigogine）所说的“确定性之终结”#footnote[Prigogine, I., Stengers, I.: *The End of Certainty: Time's Flow and the Laws of Nature*. Free Press, New York (1997).]在社会技术系统中的意义。工程师的理性，乃至直觉，都建立在可靠的数据以及对相关现实的可靠想象之上。安全且可持续系统的设计，需要探索完整的设计空间，而不仅仅是向其中迈出一小步；它需要一种整体视角：从资源或部件出发，一直抵达社会技术系统及其随时间的演化。

这一洞见，以及安全与可持续性（包括成本、能源与材料消耗）的首要地位，迫使我们去驾驭不确定性，特别是作为不确定性最重要表现形式的无知。安全与可持续性是解决“未知的未知”的主要目标：驾驭不确定性是当今科学、工业与社会在方法论、技术、经济与社会学层面的一项根本任务。这也促成了当前科学范式的形成。

“科学发现，工业应用，人类适应”#footnote[A Century of Progress: Official Guide—Book of the Fair, 1933. A Century of Progress, Chicago (1933).]是一种过时的范式。今天，它已被“负责任研究与创新”（RRI）乃至开放科学#footnote[Nordmann, A.: Vorlesung Ingenieurwissenschaft und Gesellschaft, TU Darmstadt (2019).]所取代。因此，“科学推动”还是“社会拉动”更恰当的问题，实际上已由绝大多数科学家广泛赞同后者而得到回答。就工程设计与工程科学而言，“社会拉动”始终是其动力，因为以可持续方式满足社会需求，正是任何工程工作的任务。本书通过提出驾驭技术系统中不确定性的创新方法、技术与策略，为这一任务作出贡献。

= 本书背后的故事

2007 年，六位当时均为达姆施塔特工业大学成员的工程师和数学家——Reiner Anderl、Herbert Birkhofer、Peter Groche、Holger Hanselka、Alexander Martin 与 Stefan Ulbrich——认识到，不确定性常常在产品生命周期中未经驾驭地传播。尽管公差综合以及当时已经兴起的不确定性量化已是庞大的科学领域，人们仍意识到缺少一种贯穿产品生命周期驾驭不确定性的整体策略。换言之，在综合与使用中驾驭不确定性，其意义远比量化产品生命周期各阶段的不确定性更加广泛。事实上，驾驭不确定性本身就包含不确定性量化。

自 1950 年起，田口玄一（Genichi Taguchi）通过将随机学与优化等应用数学方法应用于设计与生产过程，创立了他的稳健设计方法论，从而开创了驾驭不确定性的先河。因此，从一开始就显而易见：必须把工程学与应用数学的专业知识结合起来。工程师与数学家的合作已被证明对双方都极为有益。在 2016 年以来的近期研究阶段，法学、历史学和语言学的视角（它们都体现在本书中）也对驾驭不确定性作出了贡献。

自 2009 年 1 月至 2021 年 3 月，围绕“机械工程中的不确定性驾驭”这一主题开展了持续研究。期间，来自机械工程学院、数学学院、法学院、语言学系与历史学系的十余个研究组通力合作。所有参与的研究人员均列于本前言之后，总数近 100 人，蔚为壮观。此外，还有许多由这些研究人员指导的学生，在其研究工作中围绕本书主题开展了工作。所有用作验证本书结论的试验台与机电演示系统——例如模块化主动弹簧—阻尼系统、主动空气弹簧和 3D 伺服压力机——均在研究组的车间中建造，达姆施塔特工业大学 20 余名车间员工为此提供了支持。

在如此漫长的岁月里，研究工作始终得到德国研究基金会（DFG）的资助——项目编号 57157498——即协同研究中心（SFB）805。我们感谢其他德国高校同行的支持与关注。他们在三次主要评审以及项目最初和最后阶段的两次附加研究中担任了评审专家。我们还要感谢 DFG 对本研究的资助，特别感谢 Ursula von Gliscynski、Wieland Biedermann 和 Ferdinand Hollmann 的关注与支持，他们在漫长的岁月里一直陪伴着这项研究。

= 开放性、摩擦与智力环境

一所大学里存在一个多至 100 名研究人员、首席研究员（PI）与学生组成的受资助研究团队，是不可忽视的结构。SFB 805“机械工程承载系统的不确定性驾驭”源于六位同事的一次讨论，因而是自下而上研究的典型例子。借用非线性热力学的类比，这一结构可称为耗散结构。众所周知，其形成的前提条件有二：一是开放的系统边界，二是摩擦。对于一所有工科背景的大学，如达姆施塔特工业大学，自 19 世纪建校以来便对社会（包括工业界）保持开放。我们感谢学校为实验研究提供了昂贵的研究环境，包括作为开放科学一部分的研究数据管理。控制论创始人诺伯特·维纳（Norbert Wiener）这样概括大学的使命：“智识与技术环境必须先得其所，思想才能绽放。”#footnote[Wiener, N.: *Invention: The Care and Feeding of Ideas*. MIT Press, Cambridge, Mass (1994).]

这种被需要的、也是被给予的开放性，同样促成了人员（与思想）的流动。Holger Hanselka 与 Roland Platz 在最初五年分别作为发言人与科学管理者成功塑造了 SFB 805 的研究工作。Daniela Wagner 从一开始就承担项目管理工作。2013 年 Holger Hanselka 被任命为卡尔斯鲁厄理工学院（KIT）校长后，Peter Pelz 接过了塑造和领导研究的任务，直至 2021 年，共八年。他的同事 Philipp Hedrich、Ingo Dietrich 与 Manuel Rexer 给予了他协助。在准备最后一个资助期时，Peter Pelz 得到了同事 Ulrich Konigorski 与 Jürgen Rödel 的建议。

大多数昔日的博士生与硕士生如今正把思想带入工业界。教授这一职业本身就是思想的超级传播者。因此可以积极地评价：前首席研究员 Ulf Lorenz 现任教于锡根大学，Lena Altherr 任教于明斯特应用技术大学；前博士生 Tobias Eifler 与 Kai Mecke 如今分别在丹麦科技大学和威廉港亚德应用技术大学从事教学与科研。此外，SFB 805 还衍生出三家初创公司，使思想向工业界的转移成为可能。

编者感谢所有作者从各不相同的视角作出的贡献，希望这些贡献使本书值得一读。最后，我们特别感谢 Nicolas Brötz、Jakob Hartig、Dorothea Saur 与 Christoph Eyrich 为本书投入的一整年密集工作。他们完善了我们的团队：与作者讨论、管理这一庞大的图书项目，以及——非常重要的——进行大量质量检查与改进，使一本书真正有价值。

我们很高兴能够以开放科学的精神促成了一本开放获取的图书。

#align(right)[
  德国，达姆施塔特\
  Peter F. Pelz\
  Peter Groche\
  Marc E. Pfetsch\
  Maximilian Schaeffner
]

// ================= 致谢 =================
#ch[致　谢]

感谢以下为协同研究中心（SFB）805 作出贡献的人员：

#let namelist(ns) = grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  column-gutter: 0.6em,
  row-gutter: 0.42em,
  ..ns.map(n => text(size: 9.4pt, n)),
)

#namelist((
  "Nassr Al-Baradoni", "Thomas Hauer", "Jörg Avemann", "Michael Haydn",
  "Thomas Bedarff", "Fuzhang He", "Matthias Berger", "Philipp Hedrich",
  "Christian Bölling", "Felix Heimrich", "Matthias Brenneis", "Marlene Helfert",
  "Andreas Bretz", "Benjamin Hess", "Nicolas Brötz", "Daniel Hesse",
  "Stefan Calmano", "Florian Hoppe", "Ingo Dietrich", "Laura Joggerst",
  "Thorsten Ederer", "Sebastian Kersting", "Tobias Eifler", "Eckhard Kirchner",
  "Roland Engelhardt", "Maximilian Knoll", "Georg Enss", "Jan Koenen",
  "Tina Felber", "Christina König", "Paul Felber", "Philip Kolvenbach",
  "Robert Feldmann", "Ulrich Konigorski", "David Fischer", "Matthias Kraft",
  "Tillmann Freund", "Martin Krech", "Tristan Gally", "Lisa Kristl",
  "Christopher Gehb", "Anja Kuttich-Meinlschmidt", "Thiemo Germann", "Philipp Leise",
  "Felix Geßner", "Eric Lenz", "Mehmet Görtan", "Jonathan Lenz",
  "Benedict Götz", "Sushan Li", "Sebastian Güth", "Sophie Loidolt",
  "Kai Habermehl", "Julian Lotz", "Jakob Hartig", "Gerhard Ludwig",
  "Shashidhar Mallapur", "Pia Schlemmer", "Sonja Mars", "Philipp Schmidt",
  "Daniel Martin", "Johann Schmitt", "Alexander Matei", "Andreas Schmitt",
  "Johannes Mathias", "Sebastian Schmitt", "Michael Maurer", "Fiona Schulte",
  "Kai Mecke", "Astrid Seekatz", "Christiane Melzer", "Adrian Sichau",
  "Dirk Molitor", "Nicolai Simon", "Lucia Mosch", "Julian Sinz",
  "Thomas Müller", "Britta Späh", "Marius Oberle", "André Sprenger",
  "Steffen Ochs", "Georg Staudter", "Serge Parfait Ondoua", "Markus Türk",
  "Tuğrul Öztürk", "Angela Vergé", "Sebastian Pokutta", "Daniela Wagner",
  "Nils Preuß", "Moritz Weber", "Manuel Rexer", "Matthias Weigold",
  "Majid Rezaei", "Marion Wiebel", "José Rios", "Heinrich Wiener",
  "Stefan Rothenbücher", "René Winterstein", "Marlene Schaffland-Utz", "Jan Wolf",
  "Maximilian Schäffner", "Jan Würtenberger", "Matthias Scheitza", "Maximilian Zocholl",
))

#v(0.6em)
2008 年至 2021 年间，以下首席研究员（PI）曾为或现为 SFB 805 成员：

#namelist((
  "Eberhard Abele", "Ulf Lorenz", "Lena Altherr", "Alexander Martin",
  "Reiner Anderl", "Tobias Melz", "Herbert Birkhofer", "Jürgen Nuffer",
  "Andrea Bohn", "Peter Pelz", "Ralph Bruder", "Marc Pfetsch",
  "Peter Groche", "Roland Platz", "Holger Hanselka", "Stefan Ulbrich",
  "Hermann Kloberdanz", "Janine Wendt", "Michael Kohler", "Kai Wolf",
))
