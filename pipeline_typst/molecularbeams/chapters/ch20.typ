#import "../template.typ": *

= 第 20 章　分子束的操控与控制：斯塔克减速器的发展

#byline([Gerard Meijer])

#abstract[利用电场和磁场对原子束与分子束进行态选择性操控，对分子束领域的成功至关重要。最初，这种操控只涉及横向运动。本章介绍斯塔克减速器的发展历程，它使人们也能操控分子束中分子的纵向运动。]

== 1　引言

“分子束诞生于漏气——真空技术的原罪——它们是准直过的缕缕分子，穿过其舞台般的一间间真空腔室[…]。从登场到退场只有短短几毫秒，它们却以保留剧目的丰富多样与宽广跨度，俘获了日益壮大的观众群。”这是 John B. Fenn 在 30 多年前为他关于分子束的经典著作之一所写的前言中，深情回顾分子束漫长而丰富的历史时所说的话 [1]。他当时不可能预见到，人类对分子束的控制水平后来会取得如此惊人的飞跃。特别是，此后为减速和储存分子束而发展起来的方法——借此把分子束登台表演的时间延长了好几个数量级——使一整批全新的实验成为可能。

束流中中性分子的运动可以用非均匀电场和磁场来操控。静场可用于偏转或聚焦分子，而随时间变化的场则可用来把分子束减速或加速到任意所需的速度。本文给出一份历史综述，强调分子束偏转与聚焦实验在量子力学的发展与检验中所起的重要作用。我们描述用电场减速和加速分子束的最初尝试与成功实现，也就是斯塔克减速器的发展。自 1998 年斯塔克减速器首次成功演示以来，人们已发展出各种利用电场和磁场来操控分子束的元件，由此得到了可以把分子储存在静态阱中、或注入分子储存环或同步加速器等装置中的实验系统。低碰撞能量下的新型交叉束散射研究、对俘获分子或慢分子的高分辨率光谱研究，以及对俘获分子的寿命测量，都已变得可能 [2]。

== 2　分子束的偏转与聚焦

原子束与分子束在物理学和化学的许多实验中发挥了中心作用——从量子力学基本方面的开创性检验到分子反应动力学——并获得了广泛的应用 [1]。如今已有成熟的基于激光的方法，能够对束中的原子和分子进行灵敏且量子态选择性的探测。在早期，这类探测方法还很缺乏，束中的粒子只能通过例如“热丝”（朗缪尔–泰勒）探测器、电子碰撞电离，或在束流装置末端把粒子沉积到衬底上再离线研究等方式来探测。为了在整个探测过程中实现量子态选择性，这些方法与非均匀电场和磁场区段相结合，以影响粒子在飞向探测器途中的轨迹。

第一篇讨论极性分子束穿过非均匀电场时偏转程度的论文，是近一个世纪前——1921 年 7 月底——投给《物理学杂志》（Zeitschrift für Physik）的 [3]。这篇论文的作者是 Hartmut Kallmann 和 Fritz Reiche，他们是柏林威廉皇帝物理化学与电化学研究所（即今天的马克斯·普朗克弗里茨·哈伯研究所）Fritz Haber 的同事。Kallmann 和 Reiche 在文中写道，他们进行分析是为了支持“该研究所正在进行的”实验，这些实验要判定偶极矩究竟是单个分子本身的属性，还是只有当分子与其他分子紧邻时才会被诱导出来；这个问题在当时争论激烈。他们论证说，让一束分子束——即稀薄但高度准直的分子样品——穿过非均匀电场，应当能够监测分子的偏转，从而确定其偶极矩的数值——前提是它们确实有偶极矩。在论文的引言中，他们一般性地讨论了运动偶极分子在非均匀电场以及非均匀磁场中所受的力。然而在具体分析中，他们只限于电场情形，并假设双原子分子的偶极矩垂直于角动量矢量，即沿核间轴方向的角动量分量为零。

这篇论文投出后不久，便落入了奥托·斯特恩的视线，促使他把自己一项实验背后的理论写成论文——用他的话说，这项实验“他已经和同事瓦尔特·格拉赫做了一段时间了”。斯特恩只晚了约一个月，于 1921 年 8 月底把论文投给同一份期刊。在论文的一条脚注中，他明确说明自己发表这篇论文的原因是 Kallmann 和 Reiche 即将发表的论文，并总结说两篇论文恰好互补，因为他的论文“讨论的是偶极矩平行于角动量矢量的情形，而这对于磁性原子来说通常是成立的” [4]。在文中，斯特恩描述了一种通过测量带磁矩的原子束穿过非均匀磁场时的偏转，来实验检验空间量子化的方法 [4]。关于柏林早期电偏转实验的进一步记载，在文献或档案中再也找不到了；而斯特恩和格拉赫则在一年之内——1922 年 2 月——完成了他们著名的实验 [5]。极性分子束的电偏转，则是由斯特恩的研究生 Erwin Wrede 若干年后在汉堡首次演示的 [6]。有趣的是，直到我们 2009 年重新发现 Kallmann 和 Reiche 的这篇文章之前，它几乎一直无人注意，仅被引用过七次；而斯特恩在论文脚注中对这篇文章的重要提及，当时还无法给出最终参考文献。自那以后，它每年被引用的次数都不止一次。

最初的实验几何构型都是为了产生强磁场或强电场梯度，以高效地把粒子从束流轴线上偏转出去。1939 年，Isidor Rabi 引入了分子束磁共振方法：前后使用两个磁体，产生梯度方向相反的非均匀磁场。在这种装置中，第一个磁体引起的粒子偏转由第二个磁体补偿，于是粒子沿一条 S 形路径被引导到探测器。在磁体区段之间诱导到“其他空间量子化态”的跃迁，可以通过探测器信号的相应减小而被探测到。这提供了一种精确测量核磁矩或其他磁矩的新方法 [7]。后来，磁场 [8, 9] 和电场 [10] 两种几何构型都被设计出来，用于把处于选定量子态的粒子聚焦到探测器上。

一个静电四极聚焦器，即由四根交替施加正负电压的圆柱形电极组成的装置，曾被用来把氨分子束耦合进微波腔。这种静电四极透镜聚焦处于所谓低场趋向反转双重态上能级的氨分子，同时使处于低能级（高场趋向）的氨分子散焦。这样在微波腔中产生的氨分子布居数反转分布，促成了 Gordon、Zeiger 和 Townes 在 1954–1955 年发明微波激射器（maser）[11, 12]。除了对受激发射放大微波这一壮观现象的观测之外，这些聚焦元件更普遍地使人们能够以高分辨率和良好灵敏度记录分子束中的微波谱。通过依次使用多个多极聚焦器，并在其间设置与电磁辐射的相互作用区，人们发展出了多种多样的装置，用以揭示原子和分子的量子结构。在散射实验中，多极聚焦器被用来研究空间位阻效应，即研究进攻分子的取向如何影响其反应活性 [13]。分子束共振方法的变体以及采用态选择器的散射装置，在许多实验室中得到实现，产生了关于稳定分子、自由基和分子复合物的大量详细信息，从而极大地促进了我们今天对分子内和分子间作用力的理解。

== 3　减速或加速分子束的早期尝试

由此可见，用电场和磁场对原子束与分子束进行态选择性操控，几乎与原子分子束领域本身一样古老，而且实际上对该领域的成功至关重要。Norman Ramsey 后来发明了分离振荡场方法，并撰写了一部极具影响力的分子束方法著作 [14]；他在自传中回忆说，1937 年他来到 Rabi 的实验室时，Rabi 对分子束研究的未来相当灰心，而这种沮丧直到 Rabi 发明分子束磁共振方法之后才消失 [15]。然而，尽管用外场操控分子束在过去已被广泛且极为成功地使用，这种操控一直只涉及分子的横向运动。

当分子束中的速度分布相当宽时，态选择性偏转场可以用来提供一定的速度选择。人们使用过偏置或成角度的分子束几何构型，在这种构型中，偏转场只使慢（快）原子或分子获得足够大（小）的偏转，从而穿过装置并到达探测器，等等。人们曾尝试用这种方法把慢氨分子选择性地装载进微波腔，以产生线宽超窄的微波激射器 [16]。在贝尔电话实验室，人们设计了一个静电抛物面反射器，通过把慢氨分子偏转 180 度来选择性地把它们耦合进微波腔 [17]。这些方法都有一个缺陷，正如当时所说的：“众所周知，从盒上小孔逸出的分子的速度分布并不是麦克斯韦分布，而是偏离它，低速分子较少”，这可能是由与“从后面”追来的快分子碰撞造成的 [17]。

20 世纪 50 年代末，人们提出了另一种方法：设计能产生“多重减速势垒”的电场，以主动操控束中分子的纵向运动，也就是使氨分子减速 [18]。麻省理工学院物理系在 John G. King 的指导下，正是为此目的建造了一套相当紧凑的实验装置，由源室、减速室以及慢分子偏转与探测室组成 [19]。这台长约 20 cm 的减速器由十个平行板电容器线性排列而成，能够在 1 mm 的极板间距上维持 30 kV 的电压差。处于 $J = K = 1$ 反转双重态中低场趋向能级（上能级）的氨分子，在进入电容器的高电场区时失去动能。当分子处于电容器内部均匀电场中时，若缓慢地把电场降为零，分子离开电容器时就不会重新获得失去的动能，这一过程可以重复进行。实验使用连续束，整个电极阵列施加同一高压，形式为频率固定为 6 kHz 的正弦波。因此，相邻平行板电容器之间的距离以及它们的长度必须做得使越来越慢的分子到达下一级时总是恰好用同样长的时间，也就是说，这些距离和长度必须沿分子束方向逐渐减小。该装置设计用于把氨分子从初速度 200 m/s 减速到末速度 35 m/s，并在出口处选择性地探测被减速的分子。这个项目也受制于前面提到的同一缺陷，即在初速度 200 m/s 处的氨分子不够多，无法产生可探测的信号。这项工作在 Robert Golub 的博士论文中有详细描述 [20]，但此后没有产生进一步的发表成果。

在物理化学界，Lennard Wharton 为演示分子束的电场加速所做的实验努力要知名得多。20 世纪 60 年代中期，他在芝加哥大学建造了一台分子束装置，其中包含一条 33 英尺长的加速器。加速器由 600 个加速级组成，旨在把处于高场趋向态的 LiF 分子的动能从 0.2 eV 提高到 2.0 eV，也就是把 LiF 分子从 1200 m/s 加速到 3800 m/s，目的是把这些高能束用于反应散射研究。每个加速级由两根半球形端头的棒构成，棒径 0.5 mm，间距 0.5 mm。束流还利用额外的交变梯度透镜在横向上保持汇聚。一篇面向大众的科学报道介绍了这项工作，并附有加速原理示意图和“化学加速器”的照片，于 1968 年发表在《科学美国人》上 [21]。这台约 11 米长装置的照片重印于图 1。同样，这里使用的也是连续分子束，高压以固定频率的正弦波形式施加到电极阵列上，这意味着相邻电场级之间必须越隔越远，以补偿分子越来越快的速度，这也解释了这台分子束装置为何如此之长。这项工作还产生了一篇优秀的论文，从理论上分析了处于高场趋向态的极性分子束的聚焦 [22]。然而，加速实验并不成功，不仅因为在交变梯度装置中电极阵列的对准非常关键，还因为设计加速器模块时对能够稳定获得的电场强度估计过于乐观。这正是参与该项目的博士生 Edward A. Bromberg 在其博士论文中得出的结论，他总结道：“既未能证明粒子被加速，也未能证明中性粒子不能被加速” [23]。John King 的减速实验和 Lennard Wharton 的加速实验，都在博士生完成论文后停止了。随着激光的发明，人们对把慢分子用作微波激射介质的兴趣下降了；而 John Fenn 及其同事对种子超声 He 和 H₂ 束中重粒子的气体动力学加速所作的里程碑式演示 [24]，则使分子束加速器变得过时。由于这些早期尝试的失败，此后几十年里，那些想用电场或磁场减速分子束以进行高分辨率光谱学和计量学研究的科研人员，在争取经费方面遇到了困难 [25]。

#figimg("1", "ch20_f01.png", [伦纳德·沃顿在芝加哥大学建造的“化学加速器”照片，用于产生能量约为 2 电子伏特的分子束。照片从两端展示了这台长偶极加速器。在炉中加热产生的分子（左侧）被电场沿长管加速送往反应室（右侧）。转载自 [21]。], width: 92%)

== 4　用电场减速 CO（$a^3 Pi$）分子

我在荷兰奈梅亨的天主教大学（Katholieke Universiteit Nijmegen，2004 年起更名为拉德堡德大学）学习物理，并在 Antoni Dymanus 和 Jörg Reuss 领导的原子与分子物理系完成了本科和博士研究。从第一天起，也就是从 1984 年 2 月起，我就接触到各种各样的分子束装置；那里到处都在使用静电和磁态选择器以及聚焦元件。例如，早在 20 世纪 70 年代，Antoni Dymanus 及其学生就用这些装置测量了水分子的磁性质和分子四极矩张量 [26] 以及一氧化碳的电性和磁性 [27]，这些结果至今仍是该领域的标准数据。在我作为博士生的期间，Jörg Reuss 为前面提到的关于“原子与分子束方法”的经典著作撰写了题为“用非光学方法进行态选择”的一章，作为奈梅亨的贡献 [1]。

在国外做博士后之后，我获得了在奈梅亨启动自己研究项目的机会，当时该系刚更名为分子与激光物理系，我于 1995 年 1 月接替了 Jörg Reuss 的职位。我和博士生 Rienk Jongma 对亚稳态 CO（$a^3 Pi$）分子进行了二维成像，以现代手段研究种子分子束中的质量聚焦现象以及静电六极聚焦器的性能 [28]。我们证明，用脉冲激光在确定的时间、确定的位置制备到单一量子态的亚稳态 CO 分子，非常适合用来研究分子束中一般的速度分布和空间分布，尤其适合研究分子束的电场和磁场操控。亚稳态 CO 分子能存活几毫秒 [29]，对分子束实验来说已经足够长；而且由于其内能约为 6 eV，当它们撞击表面时释放的俄歇电子可以实现高效的时间分辨和空间分辨探测。CO 电子基态转动能级的斯塔克位移非常小，而亚稳态 $a^3 Pi$ 态中 $J = 1$ 转动能级的位移在约 100 kV/cm 的电场中量级为 1 cm⁻¹。当用脉冲激光在强电场内把 CO 分子态选择性地制备到亚稳态时，与电场的相互作用就突然被“开启”。这促使我们提出了一种方案，在形状合适的静电阱中把亚稳态 CO 分子束缚在稳定的“行星”轨道上 [30]。由于这种束缚方案只对速度低于约 22 m/s 的 CO 分子有效，我们讨论了如何获得这样的慢分子，并在论文的最后一节提到了用电场减速极性分子的可能性 [30]。后者受到了我们论文（匿名）审稿人的批评性评论，这促使我们尝试在实验上证明：当 CO（$a^3 Pi$）分子在强电场内部被制备到高场趋向态时，它们在离开高场区时确实会减速，损失的动能与能级的斯塔克位移相同。然而，即使把 CO 种子在 Xe 中，我们束中 CO 分子的动能仍然太大，无法明确探测到单个 140 kV/cm 平行板电场级的减速效应。显然，我们需要么强得多的电场，要么更多的电场级。1997 年春天，我把这些实验告诉 Jörg Reuss 时，他说他隐约记得“芝加哥的 Wharton”做过一项类似的实验，但不知道更多细节。这是我第一次听说 Lennard Wharton 早先的实验；这让我感到宽慰，因为我已经纳闷了好一阵：为什么用电场加速或减速分子束从未被演示过——至少现在我知道有人试过了。

1997 年 12 月，Rick Bethlem 作为博士生进入我的系。他受聘参与一个研究内嵌富勒烯物理性质的项目，其中包括合成诸如 CO 被包封在富勒烯笼中的小分子，以及随后对这种“盒中哑铃”运动的光谱表征。在他开始读博之前我们的一次早期会面中，我向他介绍了我们提出的把慢 CO 分子束缚在稳定轨道上的方案，以及我们用单个电场级演示分子束减速的尝试。Rick 对这个课题十分着迷——它其实更符合他的背景和兴趣——于是我们决定让他转换研究项目，开始用电场减速亚稳态 CO 分子。当时，我还与系里其他成员一起积极参与红外自由电子激光实验 [31]；午餐时我们讨论电子直线加速器（LINAC）的工作原理，以及能否以及如何为中性极性分子建造对应的装置。我们特别讨论了：是按照 Basov 的提议 [18]，把“多重减速势垒”与电磁辐射场结合起来才能重复减速过程，还是也可以快速地把电场开启和关闭；我们得出结论，两者都应当可行，并决定采用随时间变化的电场方案。在网上搜索“慢分子”一词时，相当意外地，最先跳出来的结果之一是 John King 1959 年的一页会议摘要，其中简要描述了他实验室正在进行的氨减速实验 [19]（他在那里提到一个 1 m 长、25 级的平行板电容器阵列，使用 100 kV/cm 的电场，也就是说比 Robert Golub 后来报道的更长，但电场更低 [20]），而我们在 Lennard Wharton 后来的工作中没有找到对它的引用。与 John King 和 Lennard Wharton 早先的尝试不同，我们使用种子脉冲束，而且不必依赖于某一固定频率的随时间变化的高压。相反，我们可以利用市售的高压开关，它们能够按任意预先编程的时间序列快速（亚微秒）开启和关闭。这使得我们可以设计一个阵列——在我们的第一个实验中有 63 个等间距的电场级，中心距 5.5 mm——并且在输入和输出速度上拥有完全的灵活性。每个电场级中的电场，是通过向两根平行的直径 3 mm 的圆柱形棒施加高压形成的，两棒中心相距 4.6 mm，为分子束留下 1.6 mm 的开口。两根相对的棒由两个独立的高压开关同时从地电位切换到 +10 kV 和 −10 kV，从而在同时也提供横向聚焦的几何构型中产生最高 125 kV/cm 的电场。为了在二维上获得横向聚焦，相邻的电极对交替地水平放置和垂直放置。所有水平电极对和所有垂直电极对分别电连接并交替切换，总共需要四个独立的高压开关。这台长 35 cm 的原型“斯塔克减速器”的照片以及实验装置示意图示于图 2。图 2 右侧示意性地画出了切换所发生在其中的两种电场构型。

#figimg("2", "ch20_f02.png", [Rick Bethlem 双手拿着原型的斯塔克减速器。左侧伸出的六极杆用于优化束流进入斯塔克减速器的耦合。照片下方是省略了六极杆的实验装置示意图。将 5% CO 种子在 Xe 中的混合气通过脉冲阀膨胀到真空中，产生脉冲分子束。穿过撇取器后，CO 分子被脉冲激光激发到 $a^3 Pi$ 态 $J = 1$ 能级中低场趋向的 $Lambda$ 双重态上分量。亚稳态分子随后穿过斯塔克减速器，并通过监测它们撞击洁净金表面时发射的电子来探测。右侧示意性地给出交替用于减速亚稳态 CO 分子的两种电场构型。], width: 92%)

图 3 给出了最初的测量结果，它们首次给了我们存在减速分子信号的线索，图中用蓝色虚线作为“视觉引导”标出——在这里确实需要这样的引导。Rick Bethlem 原定于 1998 年 11 月在荷兰 Lunteren 举行的荷兰 AMO 学界年会上作关于减速实验的口头报告，他在会上展示了就在几天前才得到的这些结果。在此会后的几周里，我们设法大大改进了这些初步结果，并演示了把处于低场趋向态的亚稳态 CO（$a^3 Pi$，$J = 1$）分子从 225 m/s 减速到 98 m/s，每个电场级使它们的动能降低近 0.8 cm⁻¹ [32]。两年后，我们又演示了——仍然是 CO（$a^3 Pi$，$J = 1$）分子，但这次是处于高场趋向态——的相稳定加速（和减速），所用的是由十二个偶极透镜以交变梯度构型组成的阵列 [33]。这些正是 John King 和 Lennard Wharton 在近四十年前着手要做的实验的成功演示，其实现得益于我们所选的体系，即激光制备的亚稳态 CO 分子所提供的优势，以及高压开关技术的进步。

#figimg("3", "ch20_f03.png", [当使用越来越多的减速级时观测到的亚稳态 CO 分子到达时间分布，从完全不用减速级（最下面的曲线）到全部使用（最上面的曲线）。不施加电场时，到达时间集中在脉冲激光发射后约 2.5 ms 处，即在亚稳态 CO 分子制备后约 2.5 ms 处，分布大致为高斯型。在分子到达探测器之前信号中的尖峰来自高压开关的电噪声，它们指示了电场被切换了多少次。施加电场时会发生横向聚焦，可以看到更多分子到达探测器，并且具有高度结构化的时间分布。蓝色虚线表示同步分子的到达时间，即那些每级都经历了预期恒定减速量的 CO 分子；随着使用的减速级增多，可以看到它们到达得更晚。插图给出了在高达 150 kV/cm 的电场中，CO $a^3 Pi$ 态 $J = 1$ 能级各组分的斯塔克位移的测量值（实心圆点和方块）与计算值。], width: 72%)

当我们关于斯塔克减速器的第一篇手稿还在审稿时，我于 1999 年 7 月在 ITAMP 的一次研讨会上介绍了主要结果和未来计划。在那里，Daniel Kleppner 告诉我，尽管 John King 的减速工作都没有发表，但他的一位学生应该写过一篇博士论文；我们随后找到了 Robert Golub 的博士论文。有趣的是，Robert Golub 在 1967 年的博士论文中提到，“最近 L. Wharton 提出过一个用类似方案加速分子的建议” [20]；至于 Lennard Wharton 在多大程度上知道 John King 的实验，目前仍不清楚。在同一次研讨会上，Hossein Sadeghpour 向我介绍了伯克利 Harvey Gould 课题组正在进行的、旨在用电场减速分子的实验。在我们的工作发表后不久，他们也发表了一篇文章，给出了用随时间变化的电场减速 Cs 原子的数据 [34]。

== 5　结语

斯塔克减速器使得产生一包一包的、在空间中有取向的态选择分子成为可能，并且其六维相空间分布可以由计算机控制。如本章所述，这种水平的分子束操控首先是用电场实现的，但到目前为止也已经用随时间变化的磁场实现，并且在较小程度上用电磁辐射场实现。这些方法合在一起，使各种各样的新实验成为可能。在这里（试图）把它们全部列出就太过分了，感兴趣的读者可参阅前面提到的 2012 年的综述 [2] 及其中的参考文献。

作为此后出现的一些精选亮点，我想提及 Rick Bethlem 及其同事对分子喷泉的实验实现 [35]、Gerhard Rempe 课题组对低温分子离心机的演示 [36]、Edvardas Narevicius 课题组对分子氧的磁减速与俘获 [37]，以及 Bas van de Meerakker 课题组的高分辨率碰撞实验 [38]。

“如果把二维聚焦的规则推广到三维，就拥有了粒子俘获所需的全部要素。”这是 Wolfgang Paul 在其诺贝尔演讲中的表述 [39]；就粒子阱背后的物理原理而言，确实就是这么简单。然而，要在实验上实现中性粒子的俘获，主要挑战在于产生足够慢的粒子，使它们能被俘获在所能制造的相对较浅的阱中。当粒子被束缚在一条线附近而不是一个点周围时，对粒子动能的要求就宽松得多，因此人们最先演示了把中子储存在一个直径 1 米的磁六极环面中 [40]。三维阱中俘获原子之所以可行，是在 Na 原子被激光冷却到足够低的温度、从而能被束缚在四极磁阱中之后 [41]。斯塔克减速器首次实现了把中性氨分子三维俘获在四极静电阱中 [42]，甚至早于它被用于演示中性分子的静电储存环 [43]。

极性分子的操控与带电粒子的操控之间显然有很大的相似之处，带电粒子物理领域所用的概念可以、而且已经被应用于中性极性分子，反之亦然。Hartmut Kallmann 和 Wolfgang Paul 都是在把注意力转向控制带电粒子运动之前，先研究了中性分子束的偏转与聚焦；有趣的是，多极场实际上最先是在分子束物理中使用的。来自带电粒子物理的灵感对斯塔克减速器——中性极性分子的直线加速器——的发展起了关键作用。它同样启发了分子同步加速器的实现，如图 4 所示；在其中，态选择的中性分子被保持在一个紧凑的粒子包中行进超过 1 英里，把它们登台表演的时间延长到许多秒 [44]。

#figimg("4", "ch20_f04.png", [直径 0.5 m 的分子同步加速器照片，它由 40 个直六极杆排成一个圆环。速度为 125 m/s 的氘化氨分子被注入同步加速器，并保持在一个 2.5 mm 长的粒子包中，即使在绕行一千多圈之后，也就是行进距离超过 1 英里之后依然如此。插图显示，被俘获分子的数量以 3.2 s 的 1/e 时间衰减，其中由黑体辐射引起的光抽运以及与背景气体的碰撞各占一半。], width: 92%)

== 参考文献

#refs[
#ref(1, [G. Scoles, Ed., Atomic and Molecular Beam Methods, vol. 1 & 2 (Oxford University Press, New York, NY, USA, 1988 & 1992). ISBN 0195042808])
#ref(2, [S.Y.T. van de Meerakker, H.L. Bethlem, N. Vanhaecke, G. Meijer, Manipulation and control of molecular beams. Chem. Rev. 112, 4828–4878 (2012)])
#ref(3, [H. Kallmann, F. Reiche, Über den Durchgang bewegter Moleküle durch inhomogene Kraftfelder. Zeitschrift für Physik 6, 352–375 (1921)])
#ref(4, [O. Stern, Ein Weg zur experimentellen Prüfung der Richtungsquantelung im Magnetfeld. Zeitschrift für Physik 7, 249–253 (1921)])
#ref(5, [W. Gerlach, O. Stern, Der experimentelle Nachweis der Richtungsquantelung im Magnetfeld. Zeitschrift für Physik 9, 349–352 (1922)])
#ref(6, [E. Wrede, Über die Ablenkung von Molekularstrahlen elektrischer Dipolmoleküle im inhomogenen elektrischen Feld. Zeitschrift für Physik 44, 261–268 (1927)])
#ref(7, [I.I. Rabi, S. Millman, P. Kusch, J.R. Zacharias, The molecular beam resonance method for measuring nuclear magnetic moments. Phys. Rev. 55, 526–535 (1939)])
#ref(8, [H. Friedburg, W. Paul, Optische Abbildung mit neutralen Atomen. Die Naturwissenschaften. 38, 159–160 (1951)])
#ref(9, [H.G. Bennewitz, W. Paul, Eine Methode zur Bestimmung von Kernmomenten mit fokussiertem Atomstrahl. Zeitschrift für Physik 139, 489–497 (1954)])
#ref(10, [H.G. Bennewitz, W. Paul, C. Schlier, Fokussierung polarer Moleküle. Zeitschrift für Physik 141, 6–15 (1955)])
#ref(11, [J.P. Gordon, H.J. Zeiger, C.H. Townes, Molecular microwave oscillator and new hyperfine structure in the microwave spectrum of NH3. Phys. Rev. 95, 282–284 (1954)])
#ref(12, [J.P. Gordon, H.J. Zeiger, C.H. Townes, The maser—new type of microwave amplifier, frequency standard, and spectrometer. Phys. Rev. 99, 1264–1274 (1955)])
#ref(13, [R. Levine, R. Bernstein, Molecular Reaction Dynamics and Chemical Reactivity (Oxford University Press, New York, 1987)])
#ref(14, [N.F. Ramsey, Molecular Beams, in The International Series of Monographs on Physics (Oxford University Press, London, 1956)])
#ref(15, [N.F. Ramsey, http://nobelprize.org/nobel_prizes/physics/laureates/1989/ramsey-autobio.html])
#ref(16, [D.C. Lainé, Molecular beam masers. Rep. Prog. Phys. 33, 1001–1067 (1970)])
#ref(17, [L.D. White, Ammonia maser work at Bell telephone laboratories, in Proceedings of the 13th Annual Symposium on Frequency Control (Fort Monmouth, U.S. Army Signal Research and Development Laboratory, 1959), pp. 596–602])
#ref(18, [N.G. Basov, A.N. Oraevskii, Use of slow molecules in a maser. Soviet Phys. JETP 37, 761–763 (1960)])
#ref(19, [J.G. King, Experiments with slow molecules, in Proceedings of the 13th Annual Symposium on Frequency Control (Fort Monmouth, U.S. Army Signal Research and Development Laboratory, Asbury Park, 1959), p. 603])
#ref(20, [R. Golub, On Decelerating Molecules (Ph.D. thesis, MIT, Cambridge, USA, 1967)])
#ref(21, [R. Wolfgang, Chemical accelerators. Sci. Am. 219(4), 44–52 (1968)])
#ref(22, [D. Auerbach, E.E.A. Bromberg, L. Wharton, Alternate-gradient focusing of molecular beams. J. Chem. Phys. 45, 2160–2166 (1966)])
#ref(23, [E.E.A. Bromberg, Acceleration and Alternate-Gradient Focusing of Neutral Polar Diatomic Molecules. Ph.D. thesis, University of Chicago, USA (1972)])
#ref(24, [N. Abuaf, J.B.A.R.P. Andres, J.B. Fenn, D.G.H. Marsden, Molecular beams with energies above one volt. Science 155, 997–999 (1967)])
#ref(25, [E.A. Hinds, Private communication (Heidelberg, 1999)])
#ref(26, [J. Verhoeven, A. Dymanus, Magnetic properties and molecular quadrupole tensor of the water molecule by beam-maser Zeeman spectroscopy. J. Chem. Phys. 52, 3222–3233 (1970)])
#ref(27, [W.L. Meerts, A. Dymanus, Electric and magnetic properties of carbon monoxide by molecular-beam electric-resonance spectroscopy. Chem. Phys. 22, 319–324 (1977)])
#ref(28, [R.T. Jongma, Th. Rasing, G. Meijer, Two-dimensional imaging of metastable CO molecules. J. Chem. Phys. 102, 1925–1933 (1995)])
#ref(29, [J.J. Gilijamse, S. Hoekstra, S.A. Meek, M. Metsälä, S.Y.T. van de Meerakker, G. Meijer, G.C. Groenenboom, The radiative lifetime of metastable CO (a3, v=0). J. Chem. Phys. 127, 221102-1–221102-4 (2007)])
#ref(30, [R.T. Jongma, G. von Helden, G. Berden, G. Meijer, Confining CO molecules in stable orbits. Chem. Phys. Lett. 270, 304–308 (1997)])
#ref(31, [G. von Helden, I. Holleman, G.M.H. Knippels, A.F.G. van der Meer, G. Meijer, Infrared resonance enhanced multiphoton ionization of fullerenes. Phys. Rev. Lett. 79, 5234–5237 (1997)])
#ref(32, [H.L. Bethlem, G. Berden, G. Meijer, Decelerating neutral dipolar molecules. Phys. Rev. Lett. 83, 1558–1561 (1999)])
#ref(33, [H.L. Bethlem, A.J.A. van Roij, R.T. Jongma, G. Meijer, Alternate gradient focusing and deceleration of a moleclar beam. Phys. Rev. Lett. 88, 133003-1–133003-4 (2002)])
#ref(34, [J.A. Maddi, T.P. Dinneen, H. Gould, Slowing and cooling molecules and neutral atoms by time-varying electric-field gradients. Phys. Rev. A 60, 3882–3891 (1999)])
#ref(35, [C. Feng, A.P.P. van der Poel, P. Jansen, M. Quintero-Pérez, T.E. Wall, W. Ubachs, H.L. Bethlem, Molecular fountain. Phys. Rev. Lett. 117, 253201-1–253201-5 (2016)])
#ref(36, [X. Wu, T. Gantner, M. Koller, M. Zeppenfeld, S. Chervenkov, G. Rempe, A cryofuge for cold-collision experiments with slow polar molecules. Science 358, 645–648 (2017)])
#ref(37, [Y. Segev, M. Pitzer, M. Karpov, N. Akerman, J. Narevicius, E. Narevicius, Collisions between cold molecules in a superconducting magnetic trap. Nature 572, 189–193 (2019)])
#ref(38, [T. de Jongh, M. Besemer, Q. Shuai, T. Karman, A. van der Avoird, G.C. Groenenboom, S.Y.T. van de Meerakker, Imaging the onset of the resonance regime in low-energy NO-He collisions. Science 368, 626–630 (2020)])
#ref(39, [W. Paul, Electromagnetic traps for charged and neutral particles. Angew. Chem. Int. Ed. Engl. 29, 739–748 (1990)])
#ref(40, [K.-J. Kügler, W. Paul, U. Trinks, A magnetic storage ring for neutrons. Phys. Lett. B. 72, 422–424 (1978)])
#ref(41, [A.L. Migdall, J.V. Prodan, W.D. Phillips, T.H. Bergeman, H.J. Metcalf, First observation of magnetically trapped neutral atoms. Phys. Rev. Lett. 54, 2596–2599 (1985)])
#ref(42, [H.L. Bethlem, G. Berden, F.M.H. Crompvoets, R.T. Jongma, A.J.A. van Roij, G. Meijer, Electrostatic trapping of ammonia molecules. Nature 406, 491–494 (2000)])
#ref(43, [F.M.H. Crompvoets, H.L. Bethlem, R.T. Jongma, G. Meijer, A prototype storage ring for neutral molecules. Nature 411, 174 (2001)])
#ref(44, [P.C. Zieger, S.Y.T. van de Meerakker, C.E. Heiner, H.L. Bethlem, A.J.A. van Roij, G. Meijer, Multiple packets of neutral molecules revolving for over one mile. Phys. Rev. Lett. 105, 173001-1–173001-4 (2010)])
]
