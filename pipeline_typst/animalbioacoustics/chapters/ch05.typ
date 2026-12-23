#import "../template.typ": *

#h1[第 5 章　空气声的声源—路径—接收器模型]
#align(center)[#text(size:9.8pt, fill:luma(60))[Ole Næsbye Larsen, William L. Gannon, Christine Erbe, Gianni Pavan, and Jeanette A. Thomas]]
#v(0.35em)
#h2[5.1 引言]
源-路径-接收器模型（SPRM）为职业健康与安全管理提供了一个通用框架。它用于危害控制，以最大限度地降低工人暴露于危害的风险。此类危害可能是化学物质（例如，制药实验室中泄漏的化合物）、物料（例如，建筑工地上坠落的砖块）或噪声。

化学危害的SPRM示例如图5.1a所示。源是一种有毒化学物质，它通过空气中的泄漏在

实验室内扩散，而接收器是一名制药工人。SPRM指导健康与安全管理者最大限度地降低暴露风险。1理想情况下，应消除源，但如果需要这种化学物质，这可能无法实现。或许可以用挥发性更低或毒性更小的化学物质来替代？可能有工程控制措施，例如安装隔离室（或手套箱）或排风罩。工程控制措施也可应用于化学物质传播的路径：安装通风设备、吸收材料或机械屏障，或简单地延长路径长度以增加稀释。最后，控制措施可应用于接收器：对化学物质的安全处理进行适当培训、限制工作时间、轮班以及佩戴个人防护装备（PPE）。就降低暴露风险而言，各项措施按有效性从高到低排列（称为控制层级）：消除、工程控制、程序控制，最后是PPE。

应用于噪声控制的SPRM有助于分解噪声暴露的各个组成部分，这些组成部分可以被修改以降低声学影响的风险。在图5.1b的示例中，源是一条繁忙的市中心道路。来自汽车的噪声

#imgfig("5.1", [源-路径-接收器模型的示例：(a) 实验室中的化学危害控制；(b) 城市中的交通噪声控制 a) 源 路径 接收器], "assets/figs/fig_5_1_zh.png")
传播到周围的住宅建筑。2 可以通过将所有交通迁移到城市旁路并禁止市中心的所有交通来消除源。或许可以用更安静的电动城市公交车服务来替代私家车交通。实施限速可降低噪声。一些城市对汽车实施噪声排放标准。长期工程解决方案可能包括修建隧道、用吸声材料重新铺设路面、沿道路安装隔声屏障墙或建造土堤。住宅建筑可以安装降噪（双层玻璃）窗户，居民可以将卧室设在建筑的对面一侧。SPRM的具体实施取决于应用场景。例如，公寓楼中的居民不会想在家里戴耳罩，但对于嘈杂工厂中的工人，这种PPE是常见做法。展示工作场所噪声控制步骤的海报如图5.2所示。

尽管SPRM最初是为管理工作场所危害而开发的，但它更广泛地适用于人类——以及动物——的日常生活。事实上，SPRM是基础性的。没有接收器，就没有危害。没有倾听者，就没有噪声。动物生物声学研究人员可能希望将SPRM应用于他们的项目，以识别可能影响结果的源、路径和接收器参数。本书的其他章节或明确或隐含地应用了SPRM。第13章关于噪声对动物的影响，提供了示例：源是公路，路径从公路延伸到周围的灌木丛，接收器是鸟类，由于噪声导致的栖息地退化，鸟类的丰度可能越靠近源越低。第11章涉及动物之间的声通信，因此源可能是一只雄蛙，路径可能穿过热带雨林，接收器是附近同种的雌蛙。第12章关于回声定位。在这里，源和接收器是同一个动物个体。蝙蝠对飞蛾进行回声定位，回声定位信号从飞蛾反射，

#imgfig("5.2", [WorkSafe New Zealand的海报，展示了工作场所噪声控制的步骤。\# WorkSafe, New Zealand Government, 2018; https:// www.worksafe.govt.nz/dmsdocument/3987-managingnoise-risk-poster。经许可转载；https://], "assets/figs/fig_5_2.png")
告知蝙蝠其猎物有多远。信号穿过环境两次：从蝙蝠到猎物再返回。第10章涵盖听力测量，其中源是受控和工程化的信号（通常是纯音），通过短距离或耳机播放给动物，接收器是正在测量听力的动物个体。第7章探讨陆地和海底的声音景观。源被分为地声（例如，风、雨和波浪）、生物声（即动物）和人类声（例如，飞机或船只）。路径穿过陆地上的空气、水下以及地面。声音景观被动声学监测中的接收器是录音机，它们收集并www.worksafe.govt.nz/about-us/about-this-site/copy right/。还有一个更精细的动画（WorkSafe，新西兰政府制作的SPRM动画；https://youtu.be/8Cq5UR5KssA；访问于2020年12月4日。）

存储声学数据以供后续在实验室中分析。以下各节首先探讨空气中声音传播的基本概念，然后将其应用于一个SPRM示例。

#h2[5.2 陆地环境中的声音传播]
声音传播所经过的环境会改变其声学特征，如频谱组成和声级。环境对生物声学信号的影响在Chappuis（1971）、Marten and Marler（1977）、Michelsen（1978）以及Wiley and Richards（1978）的经典著作中得到了充分探讨。

#imgfig("5.3", [影响空气中声音传播的一些因素的示意图。图片由Sara Torres Ortiz提供], "assets/figs/fig_5_3.png")
空气声传播（通常称为户外声音传播）具有多种现象特征。声音由于几何衰减（即扩散）和介质吸收而随距发送者的距离衰减。高频声音（即具有短波长的声音；关于频率和波长的定义见第4章）传播的距离比低频声音（即具有长波长的声音）短。环境和结构因素，如基底组成；地形轮廓；路径上的障碍物；植被覆盖量；风速和风向；风速、气温和湿度的垂直梯度（即增加或减少）；空气湍流；以及在小程度上的海拔（即大气压）都会影响空气中的声音传播（图5.3）。声音传播所沿的传播路径很少是直线，而是弯曲（即折射或衍射）、反射和散射。沿不同传播路径传播的同一声音可能发生相长干涉或相消干涉。接收到的声音是发送声音的较弱且通常失真的版本（Wahlberg and Larsen 2017）。

本节解释空气中声音传播的基本概念，并提供一些关于环境对传播影响的见解。一些环境因素（例如，空气温度、风速和风向以及湿度）在一天之中和不同季节之间变化，因此声音传播可能相当多变。已有声音传播模型可用于预测声音传播的距离、制作噪声地图、估计接收声音的声学（如频谱）特征变化，并识别可能阻碍或增强动物交流的因素（见 Lohr et al. 2003; Jensen et al. 2008）。生物声学研究者应考虑声音传播的特征，这可以解释接收者行为反应的变异性或声学交流的有效性。

#h2[5.2.1 射线追踪]
声波方程准确地描述了声音传播。这是一个四维（4-d：三个空间坐标和时间）二阶微分方程。关于声波方程的“简易”推导，见 Larsen and Radford (2018)。然而，在对称几何的最简单情形下（即均匀介质中无混响的全向信号），该方程可以简化并用一个变量来描述：到声源的距离（Wahlberg and Larsen 2017）。即便如此，在常见声音传播场景中遇到的各种多变条件下求解波

#imgfig("5.4", [(a) 一只公鸡栖息在树枝上的草图。当鸟鸣叫时，声音向各个方向发射（以几个示例黑色箭头标示）。绿色同心圆表示在时刻t1 t4向外传播声音的波前。波射线垂直于波前，指向声音传播的方向], "assets/figs/fig_5_4.png")
方程仍是一项相当艰巨的任务。幸运的是，存在更为简单的声音传播概念性原理，可以产生令人满意的结果。其中一个概念就是射线传播或射线追踪。

让我们考虑一个全向声源，它向所有方向等量地发射声音。图 5.4a 中啼叫的公鸡就是一个例子（尽管它仅在其啼叫的较低频率上才是全向的，而且它通常可能不会在栖息时啼叫，但为了科学……；Larsen and Dabelsteen 1990）。波射线指向声音传播的方向，并垂直于传播声音的波前。波前在三维空间中是球面（在二维中是圆）。惠更斯原理（以荷兰物理学家 Christiaan Huygens 命名）指出，波前上的每一点都可以被视为一个新的（次级）波的源。所有次级波前叠加起来构建下一个（时间上的）初级波前。图 5.4a 中时间 t3 的波前也在图 5.4b 中示出。该波前上的九个示例点被“随机”示出（作为小太阳）。它们各自创建自己的一组同心波前，绘制在时间 t4。次级传播。(b) 惠更斯原理的图示。时间 t4 波前上的每一点本身都可以被视为一个（次级）源；九个示例点用太阳标记。次级源的波前（示为黑色圆弧段）叠加产生新的初级波前，绘制在时间 t4波在某些地方相互抵消，但在距中心公鸡最远距离处，次级波前对齐产生时间 t4 的新初级波前。

当扩展的波前遇到环境特征（如植被或声速梯度）时，其形状发生变化，波射线的方向也发生改变。可以应用物理学定律和声音传播原理来追踪传播路径。这称为射线追踪。关于射线追踪的简易入门，见 Heller (2013)。Wahlberg and Larsen (2017) 建议将射线可视化为“一个小的声学粒子沿窄波束或射线以离散步长行进，并在表面反弹或被折射”。这种声场可视化方法于 1967 年首次引入（Krokstad et al. 2015），已广泛用于线性声学中，借助计算机现有的计算工具对户外声音传播现象进行建模（Attenborough et al. 1995）。

图 5.5 给出了射线追踪的一个例子。全向声源位于左下角，距地面 5 m、距离为 0，它发射 10-Hz 的纯音。图中示出了波射线并沿声音传播路径延伸。最初向上发射的声音在某一高度处向下弯折

#imgfig("5.5", [上图：模拟从距地面5 m的点源（左下角）发出的10-Hz空气声传播的射线追踪。该模型表明声音向下弯曲（向下折射，典型于夜间），并根据来自声源的初始方向在地面上反弹数次。注意比例尺：这些效应发生在距离远], "assets/figs/fig_5_5.png")
（取决于其初始发射角度）。这是夜间声音传播的典型特征。一旦射线击中地面，它们再次向上反射。声场（即空间中每个位置的接收级）通过对所有射线的声压求和来计算。射线传播密集的区域具有高接收级（传播损失小），而只有少数射线进入的区域具有低接收级（传播损失高）。上图：声源位于左下角，距地面 5 m。距离轴表示传播距离（最远 3000 m），比典型的动物声音交流距离长得多，后者通常仅达几百米。下图：10-Hz 声音的传播损失 PL（即衰减）的等值线图。修改自 Attenborough et al. (1995)。\# Acoustical Society of America, 1995。版权所有损失小）和只有少数射线进入的区域具有低接收级（高传播损失）。

例如，Ottemöller and Evers (2008) 使用射线追踪描述了 2005 年 12 月 11 日上午英国 Hemel Hempstead 附近 Buncefield 燃料库一次大规模蒸气云爆炸的声音传播。储罐溢出并释放了超过300 吨燃料。蒸气云形成并扩散到非常大的区域（80,000 m2 或约 20 英亩）后被点燃，触发了爆炸。爆炸规模巨大，造成广泛破坏，致 43 人受伤，并被英国和荷兰的地震台站检测到。这些数据提供了关于此次爆炸射线轨迹的重要信息。

#h2[5.2.2 几何声扩散]
自由场中全向声源发出的声音以球形模式均匀扩散（即向所有方向等量扩散）。自由场是均匀的（即没有温度或湿度梯度），且不受建筑物或植被阻挡。在空间中任何接收者位置，只有一小部分发射声音到达，因此接收声音相对于声源处发射的声能是衰减的。从声源到接收者的总声能衰减或损失称为传播损失（PL；旧称传输损失）。声源处的声压级（定义为距点声源 1 m 处；见第 4 章）称为声源级（SL），而距声源距离（即距离 r）处接收者的声压级称为接收级（RL）。这两个级之间的关系由式 5.1 给出：

#eqn("5.1", $ "RL" = "SL" - "PL" quad ("传播损失形式") $)

自由场中的传播损失称为球面扩散损失，可计算为 $"PL"_"sph" = 20 log_10 (r)$（该表达式的推导见 Wahlberg and Larsen 2017）。它与信号频率无关，仅取决于声源和声场的几何结构。因此，式 5.1 可重新表述为：

#eqn("5.2", $ "RL" = "SL" - 20 log_10 (r) $)

作为一阶近似，球面扩展是大型开阔区域（如草原）中陆生动物声音传播的良好模型。一般来说，如果一只鸟在地面上距离麦克风不超过约10 m处鸣唱，则只需考虑球面扩展。如果接收器距离鸟更远，则还必须考虑地面和大气效应。如果鸟在头顶飞过，则在确定传播特性时需要考虑球面扩展和大气效应。

如果其他衰减源可以忽略，则可用式5.2计算距接收器距离为r的发声动物的声源级。例如，如果一位生物声学家在距鸣唱鸟10 m处测得RL = 65 dB re 20 μPa，则SL（距鸟1 m处）为65 dB re 20 μPa + 20 log10(10) dB re 1 m = 85 dB re 20 μPa m（如Dabelsteen 1981）。类似地，如果有人以已知声源级85 dB re 20 μPa m回放声音，则在 1 km（$= 10^3 "m"$）距离处的预测 RL 为 25 dB re 20 μPa，因为 $20 log_10 (10^3) = 60$。在某些环境中，对于某些声源（即线声源而非点声源），空气声传播可以更好地描述为柱面扩展。对于无限长线声源，传播损失随距离的变化为 $"PL"_"cyl" = 10 log_10 (r)$，因此式 5.1 变为：

#eqn("5.3", $ "RL" = "SL" - 10 log_10 (r) $)

然而，大多数生物线声源是有限的，例如电线上排成一排鸣唱的鸟。（请注意，这个例子在严格声学意义上并非线声源。）这意味着几何扩展损失介于球面扩展损失和柱面扩展损失之间（图5.6）。当接收器距有限线声源的距离远小于有限线声源的长度时，衰减接近无限线声源的衰减（即10 log10(r)）；而在与有限线声源长度相当或更大的距离处，后者更像点声源，衰减按20 log10(r)发展。在足够远的距离上，所有声源都可以视为点声源。

#imgfig("5.6", [有限长度线声源在空气中因几何扩散引起的传播损失随距离r相对于有限线源长度L的变化。在距声源小于L的距离处，衰减接近3 dB/dd（柱面衰减），而在距离等于或大于L处，衰减变为6 dB/dd（球面衰减）；dd：距离加倍], "assets/figs/fig_5_6.png")
然而，传播损失远不止包括几何扩展损失，因为在距声源一定距离之外，RL随距离的减小大多比式5.2或5.3预测的更快。为了考虑这种额外衰减，Marten和Marler（1977）引入了过量衰减（EA）一词。这包括许多其他效应，如大气吸收、反射和散射、地面效应、植被覆盖衰减、空气温度和风梯度引起的折射以及湍流引起的衰减——而且通常还存在这些机制未能解释的剩余衰减（Wahlberg and Larsen 2017）。虽然几何扩展与频率无关，但贡献于EA的大多数效应都与频率有关，因此会改变发射声音的频谱。

在大多数生物声学场景中，适用球面衰减，式5.2可以重新表述为：

#eqn("5.4", $ "RL" = "SL" - 20 log_10 (r) - "EA" $)

以下各节分别探讨EA的这些组成部分。

#h2[5.2.3 空气中的声音吸收]
EA的一个重要且可预测的组成部分是空气吸收衰减。吸收是指声能转化为热能，主要由于空气分子的分子弛豫和空气的剪切黏度。吸收损失EAabs与距声源的距离r成正比：

#eqn("5.5", $ "EA"_"abs" = alpha r $)

吸收系数 $alpha$（以dB/m计）是声音频率、空气温度、相对湿度以及（程度较小的）大气压（或海拔）的复杂函数，此外还与氧分子和氮分子的特性有关（Attenborough 2007）。

例如，一个2 kHz的信号在标准大气压（1 atm）和20 °C下传播时，如果相对湿度（r.h.）为60%，衰减约为0.9 dB/100 m；而在10% r.h.时衰减约为4.5 dB/100 m（图5.7）。一般来说，干燥空气中的声音衰减大于潮湿空气中的衰减。这一效应在2 kHz以上的频率尤为显著。换言之，空气起到低通滤波器的作用，只允许低频声音从声源传播到远距离处（Attenborough 2007; Wahlberg and Larsen 2017; Larsen and Radford 2018）。因此，蝙蝠在远距离对目标进行回声定位时，使用高声源级来克服高频声音在空气中的衰减。这种低通滤波效应在直翅目昆虫和其他昆虫产生的宽带声音信号的野外观察中尤为明显（Römer 1998）。

空气声音吸收随一天中的时间和季节而变化，主要由于相对湿度的变化，相对湿度通常在下午达到峰值（见Larsson 2000; Attenborough 2007）。因此，如果野外实验需要精确的空气吸收值，则必须随时间测量相对湿度、大气压和空气温度，并将其用于后续计算（Wahlberg and Larsen 2017）。

然而，在大多数动物声通信发生的短距离（\<100 m）处，

#imgfig("5.7", [20 C时空气中四种不同相对湿度（r.h. %）下声吸收系数α（dB/100 m）随频率的变化。基于ISO 9613-1:1993（国际标准化组织。ISO 9613-1:1993，声学——户外声传播衰减——第1部分：大气声吸收的计算。国际标准化组织；https:// www.iso.org/standard/ 17426.html；2021年1月9日访问）], "assets/figs/fig_5_7.png")
且在10 kHz以下的频率，吸收在总传播损失中的作用与其他环境因素相比可能微不足道。例如，Garcia等人（2012）描述了披肩榛鸡（Bonasa umbellus）鼓翅发出的40 Hz翼拍信号。理论上，这些声音信号在距鼓翅鸟187 km处因空气吸收而衰减6 dB，而仅球面扩展损失就会使信号幅度在 1 km 距离处已降至大多数动物听阈以下（$"PL"_"sph" = 60 "dB re 1 m"$）。

#h2[5.2.4 反射、散射和衍射]
EA的第二个且较不可预测的组成部分是由反射、散射和衍射引起的衰减。当声波撞击坚硬表面时会被反射。反射可以用惠更斯原理解释。在图5.8a中，图5.4a中的公鸡非常远，以至于任何位置的波前都呈平面状（而非圆形），波射线是平行的（而非径向的）。图中画出了三条入射射线，分别在时间t1、t2和t3撞击表面（如道路）。根据惠更斯原理，道路上被撞击的每个点都充当次级波的源。图中在时间t3显示了两个次级波前。从第一条射线撞击的时间t1到时间t3，第一个波前已扩展了相当一段距离。第二个波前从第二条射线撞击的时间t2开始，到时间t3时扩展得较少。第三条射线在时间t3刚刚开始产生其次级波，其次级波前尚不可见。时间t3时次级波前的切线给出反射波的新波前。入射角（从法线量起）等于反射角（也从法线量起）。这被称为反射定律。它适用于所谓的镜面反射（如镜面反射）。

反射并不总是镜面的，而可能是漫反射的。在漫反射中，声音从表面向包括镜面方向在内的各个方向散射（图5.8b）。当表面不光滑而是粗糙时就会发生这种情况。散射取决于声波波长与散射体尺寸之比。当声波波长相对于表面粗糙度较长（即频率较低）时，所有声能都沿镜面方向反射。当波长较短（即频率较高）且小于表面不平整度的量级时，声音则向其他非镜面方向散射。例如，砾石路面会产生镜面a)

#imgfig("5.8", [(a) 来自远处公鸡的平面波在硬质表面上的镜面反射示意图。波前以绿色线条表示；它们垂直于波线，波线以黑色箭头表示。三条入射波线在时间t1 t3击中由小太阳标记的位置。根据惠更斯原理，每个这样的点产生一个次级波。次级波前叠加形成反射波的新波前，在时间t3显示，此时第三条波线刚刚击中，第二条], "assets/figs/fig_5_8_zh.png")
反射，频率低于15–20 kHz，但在更高频率下，砾石粗糙度相对于波长较大时，声音会向不同方向散射（Michelsen and Larsen 1983）。

混响是多次反射的结果，指的是即使声源关闭后声音仍持续存在的现象。在峡谷、洞穴或其他封闭空间中，声音在边界上反复弹射。混响声场是由反射声主导的空间（与声源附近由直达声主导的声场相对）。一旦声源关闭，混响声场将继续存在一段时间，但由于介质、边界（例如音乐室的墙壁）以及房间内吸收体（例如家具和人）的吸收而衰减。边界反射性越强，混响越大。

混响会严重改变接收声音的结构，是分析记录到的动物声音时最不希望出现的效果之一（图5.9）。这种随传播距离而发生的信号退化可以通过测量模糊比来量化（参见例如Dabelsteen et al. 1993）。接收到的声音持续时间比发射的声音更长，延迟的回声形成最终的“尾巴”。这种混响尾可以量化为尾信号比b)射线已开始产生次级波前，而第一条射线已产生最大的波前。入射角θi等于反射角θr。(b) 粗糙表面漫反射示意图，其中不平整度相对于入射声波波长较大。虽然也存在沿镜面方向的反射射线（由蓝色箭头表示），但入射声还向许多其他方向散射（由红色箭头表示）

（Holland et al. 2001）。因此，声音段的前沿相对保存良好，而尾沿则在混响环境中丢失。

当声波被部分阻挡时就会发生衍射。在图5.10a中，平面波（或许再次来自远处的公鸡）击中中央有开口的墙壁。击中墙壁的射线被反射（未画出）。击中开口的射线直接穿过。根据惠更斯原理，开口的每个点都充当次级波源。随着次级波前扩展，它们叠加形成新的波前，看起来在墙壁后方弯曲。这称为衍射。当障碍物为有限尺寸时也会发生（图5.10b）。

如果传播声波路径上的物体变得比墙壁小得多（例如灌木，或者可能只是空气中的一只昆虫），以至于波长比物体尺寸大得多（至少大10倍），那么声波会“忽略”该物体并无阻碍地传播。声音实际上无法“看见”该物体；它太小了。因此，在实验室实验中，生物声学家应确保从扬声器到实验动物的声音路径上的物体至少比刺激声的波长小10倍（Larsen 1995）。当

#imgfig("5.9", [在两个不同距离记录的一系列简单乌鸫（Turdus merula）鸣叫的声谱图和包络（振幅归一化并在时间上重新对齐）。上方声谱图显示由于距声源距离更远而比下方具有更高的混响。从白色到黑色的色标范围为96 dB，以6 dB为间隔], "assets/figs/fig_5_9.png")
波长与物体处于同一数量级或稍大时，则发生衍射散射（Bradbury and Vehrencamp 2011）。顾名思义，这是衍射和散射的结合，其中一些声音绕过物体弯曲，一些声音向各个方向散射，导致复杂的声场。

不同的表面或材料表现出不同程度的声反射、吸收和透射。坚硬、致密、光滑的表面（如铺砌道路、冰面、洞穴壁、峡谷、地下隧道、洞穴壁或圈养动物展区的墙壁）比多孔、柔软的的表面（如树叶、草地牧场或森林冠层）反射更多声能、吸收更少声能。表面或物体被视为粗糙还是光滑、坚硬还是柔软取决于声音的波长。在混交落叶林中，树叶存在时4 kHz以上频率的混响比无树叶时更强（Wiley and

Richards 1982）。在平静日的开阔场地中，混响基本上不存在。

#h2[5.2.5 地面效应]
EA的另一个组成部分是所谓的地面效应，它在地面声音传播中始终存在。来自位于地面上方一定高度处发送者（S）（例如4 m处的鸟）的声音信号将首先沿直达路径（PD）到达接收者（R；例如1.5 m处录音师的麦克风），片刻之后沿经地面反射的间接且更长的路径（PG）到达（图5.11a）。这导致沿PD和PG传播的声音之间形成随距离变化的干涉图案。该干涉图案在R的位置具有接收级增强的区域（由于相长干涉）和接收级衰减的区域（由于相消干涉）（图5.11b）。接收到的声音信号是发射信号的失真版本。它被称为梳状滤波，因为相消干涉产生“梳齿”，衰减信号中的某些频率，而相长干涉则增强信号中的其他频率。地面效应的量级取决于声音频率、发送者-接收者间隔距离和离地高度的几何关系、地面的粗糙度和柔软度，以及大气压、环境温度、相对覆盖场地（流阻率100 kPa s m−2，孔隙率30%，层深0.01 m）。红色曲线：与黑色曲线相同，但加入了更真实的空气吸收（20 °C、75%相对湿度、标准大气压）和中等湍流（均方折射率10−5）。模型中排除了温度和风致折射的影响，该模型由Keith Attenborough和Shahram Taherzadeh开发，并由Kenneth Kragh Jensen改进湿度以及湍流（见Attenborough et al. 2007）。声学上坚硬的表面（如岩石或固结砂）在延伸至较高频率的宽频率范围内产生梳状滤波效应，而声学上柔软的表面（如草地、森林地表或未压实的雪）主要在低频产生地面效应。录音师可以通过将麦克风尽可能实际地放置在柔软地面上方高处来减少地面效应。关于该现象的通用介绍，见Michelsen and Larsen (1983)或Wahlberg and Larsen (2017)。关于地面效应模型与户外录音的比较，见Jensen et al. (2008)。

#h2[5.2.6 植被覆盖引起的衰减]
植被对声音的吸收是EA的一个组成部分，随着声能通过黏性摩擦在植物材料中转化为热量，它可以进一步耗散远距离传播的空气声。植被对声音的吸收取决于材料的组成和表面的硬度，包括尤其在林地中常见的松软地面。叶片吸收的声能比树干多，而树干反射的声音比叶片多。所有这些都具有频率依赖性。

EA的这一组成部分不遵循任何简单规律，需要通过野外的传播实验来测量（例如 Dabelsteen et al. 1993）。Aylor (1972a, b) 通过扬声器发射声音并用传声器在一定距离处录音，测量了声音穿过各种农作物、灌木和树木的传播损失。他发现枝叶增强了吸收和散射。Price et al. (1988) 对不同森林环境中的植被衰减进行了建模和测量，并记录了树干的散射、成熟森林枯枝落叶层存在时增强的地面效应以及枝叶的衰减。枝叶衰减在1 kHz以上影响最大，并几乎随频率的对数线性增加。例如，穿过针阔混交林时，在24 m距离上的衰减从2 kHz时的约5 dB变化到4 kHz时的10 dB，而这正是许多鸣禽鸣唱的主导频率范围。这种枝叶衰减小于相同距离上由球面扩展引起的28 dB衰减（式5.2），但需要叠加在其上。

一些关于声音穿过植被传播的研究是出于衰减人为噪声（如道路噪声）的愿望，但总体而言且最令人惊讶的是，茂密的枝叶仅能产生少量的衰减。Martínez-Sala et al. (2006) 得出结论，一片15 m宽、树木规则排列的林带可以将汽车噪声衰减至少6 dB。其效果与更传统的噪声屏障相似。例如，Defrance et al. (2002) 发现100 m宽的林带能有效提供噪声的声学屏障，如图5.12所示，其中倍频程带声通过茂密枝叶广播并在森林中不同距离处记录。

目前，植被衰减尚未被充分理解。在能够准确预测不同种类植被对声音传播的影响之前，需要一个更大的数据库（参见 Attenborough et al. 2007）。

#h2[5.2.7 静止空气中的声速]
静止空气中的声速仅受环境空气温度的影响，并在极小程度上受气压（或海拔）的影响。然而，如果声音在有风条件下传播，有效声速将被风速修正，使得顺风风速会加到声速上，而逆风风速会从声速中减去。

声速决定了信号从发送者到接收者的到达时间，并使传播的声波从较高空气温度处弯向较低空气温度处（或从较高风速处弯向较低风速处）。21 −C时空气中的声速为344 m/s。在冰点0 −C时，空气中的声速为331 m/s。一个良好的

#imgfig("5.12", [倍频程噪声（63 Hz至8000 Hz）在穿过茂密植被传播三个距离后的衰减。数据来自ISO 9613-2:1996（国际标准化组织。ISO 9613-2:1996，声学——户外声传播衰减——第2部分：一般计算方法。国际标准化组织；https:// www.iso.org/standard/ 20649.html；2021年1月9日访问）], "assets/figs/fig_5_12.png")
含0.04% CO2的干燥空气中声速c与温度Tc（单位为 °C）的近似关系为：

#eqn("5.6", $ c = (331.45 + 0.607 T_c) "m/s" $)

#h2[5.2.8 静止空气中气温梯度引起的折射]
折射是由于声速变化而引起的声传播方向的改变。在图5.13a的例子中，介质1中的平面波遇到与介质2的界面。部分声能可能被反射（如图5.8a所示，图5.13a中未画出），部分能量被透射。透射波发生折射，因为两种介质中的声速不同。如果c1 \> c2，则透射波向法线方向弯曲（即远离界面；图5.13a）；如果c1 \< c2，则透射波远离法线方向弯曲（即朝向界面；图5.13b）。入射角和折射（透射）角通过斯涅尔定律（以荷兰天文学家和数学家Willebrord Snell命名）相关联：

#eqn("5.7", $ frac(sin theta_i, sin theta_t) = frac(c_1, c_2) $)

注意，虽然声音的频率在透射过程中不变，但波长确实会改变。根据 $c = lambda f$（见第 4 章关于声速的部分），在声速较低的介质中波长较小。

空气中的声波折射是由于气温和/或风速的垂直梯度而引起的一种常见现象。图5.13b展示了声速的逐渐变化，其中射线随着声速的增加而越来越向上弯曲。在陆地环境中，声源通常位于靠近地面的位置。声速随高度增加的声速剖面是向下折射的，而声速随高度减小的声速剖面是向上折射的。弯曲的传播路径会产生声音似乎来自非直观（即非直线）方向的效果。这种现象类似于声学蜃景，类比于光学蜃景，后者产生远处物体的位移图像，并且也是由（光的）折射引起的。

折射产生的EA可能为正也可能为负，因此RL可能比无折射大气中预测的更小或更大

#imgfig("5.13", [(a) 介质1（高声速）和介质2（低声速）边界处折射的示意图。显示了三条波线（黑色箭头），在时间t1-t3击中界面。每条波线（根据惠更斯原理）从由小太阳标记的点开始产生次级波。在时间t3，第三条波线刚刚到达界面，第二条波线已产生一个小的次级波，第一条波线的次级波已增长相当多。在时间t3绘制次级波的切线得到第二个介质中的新波前（绿色线条）], "assets/figs/fig_5_13_zh.png")
气温在一天中不断变化并产生变化的温度梯度。因此，在不同时间于同一位置录音可能产生不同的结果。因此，定期测量地面上不同高度处的环境温度可以使研究者了解声音传播是否在变化以及变化的速度。

白天静止空气中，靠近地面的空气既更温暖又更湿润，由于阳光加热地面（地面升温比其上方的空气快得多），可以建立起靠近地面空气更暖的稳定气温梯度。在较高海拔处，气温以0.01 °C/m递减（图5.14a）。因此，声波从靠近地面温度较高的位置弯向上方温度较低的位置（图5.14b）。水平射线将向上偏转，向下传播的射线在从地面反弹后也将向上偏转。因此，存在一条确定的极限射线，它定义了声源周围的声影介质。由于射线按定义垂直于波前，可以看出射线在第二种介质中向法线方向弯曲（$theta_t < theta_i$）。绘制了连续的波前以显示它们在声速较高的介质中间距更大，因此波长λ在声速较高的介质中更大。(b) 由声速垂直梯度引起的逐渐折射示意图。在所示例子中，c1 \< c2 \< c3 \< c4 \< c5区，其中声级下降的速度远快于仅由距离预测的速度（图5.14b）。虽然声影区无法通过直达路径到达，但它可能被附近房屋（或其他反射体）的反射以及穿过湍流的路径所照亮，因此声影区并非完全寂静。

例如，在晴朗且风力很小的日子里，地面处的气温可达 30 °C（c = 351 m/s），但在地面上方 2–3 m 处，气温可能只有 25 °C（c = 347 m/s）。这种递减在大气中持续以 1 °C/100 m 的速率向上延伸，即所谓的气温递减率。在这样的气温梯度下，位于地面上方几米处的声源发出的声线会向上弯曲，因为最靠近较暖地面的那部分波传播得最快。在一项精心进行的实验中，测得向上折射、强逆风传播和空气吸收的共同作用使 640 m 距离处传播声的声级比根据式 5.2 预测的值额外降低了多达 20 dB（Attenborough

#imgfig("5.14", [向上折射声速梯度对户外声传播影响的示意图。(a) 温度剖面：在静止空气中，气温及 consequently 声速向地面方向增加。(b) 波线追踪：来自声源（实心圆，此处距地面5 m）的声音向上折射，在声源周围靠近地面处形成圆形声影区。虚线表示从地面反弹的声线。(c) 风速剖面：在逆风方向产生类似的向上折射。箭头表示风向朝向声源（“逆风”），其长度表示风速。], "assets/figs/fig_5_14.png")
2007）。也许正是由于这个原因，鸟类在晴天时通常不在靠近地面的开阔环境中鸣唱。相反，它们在地面上方很高的飞行中鸣唱，或从栖木上鸣唱（Wiley 2009）。

在无风的夜晚，近地面可能出现相反的气温梯度（称为逆温），因为地面比其上方的空气冷却得更快。气温在地面上方 50–100 m 范围内升高，然后再次随高度降低。因此，声线向下弯曲并撞击地面（图 5.15）。逆温有利于远距离声传播，因为它导致的接收声级高于球面扩展所预测的值。因此，低频的非洲草原象（Loxodonta africana）声音在草原上的夜间通信距离翻倍，可达 10 km（Garstang et al. 1995）。在这些条件下，声能被引导形成波导，使得地表层内的扩展损失实际上是柱面扩展而非球面扩展。Garstang（2010）提出，一个响亮的经 Springer Nature 许可转载。Acoustic Conditions Affecting Sound Communication in Air and Underwater，Larsen and Radford (2018)，图 5.5.4。载于：H Slabbekoorn, RJ Dooling, AN Popper and RR Fay (eds). Effects of Anthropogenic Noise on Animals, Springer Handbook of Acoustic Research 66, Springer Science and Business Media, LLC, part of Springer Nature: New York, Heidelberg, Dordrecht, London。第 109–144 页。https://doi.org/10.1007/978-1-4939-8574-6\_5。\# Springer Nature, 2018。版权所有次声象鸣叫在正午时分传播不超过 1 km（即在 3 km2 的区域内可被听到），但夜间的象鸣叫可能在 300 km2 的区域内被听到（另见 Garstang et al. 1995; Larom et al. 1997）。大象可能会根据大气条件调整其低频鸣叫的时间安排和频次，并专门将其用于远距离通信。

气温梯度不仅出现在近地面，也可能出现在其他位置。Geiger（1965）发现，森林冠层内部及其上方的空气在日出后立即开始升温，而冠层下方的空气响应较慢。这形成了一个双线性声速剖面：冠层上方为向上折射梯度，冠层下方为向下折射梯度。因此，在日出后的一小段时间内，位于冠层下方的鸣禽以及例如吼猴（Alouatta sp.）相对于当天晚些时候能够增加其发声的传播距离（Wiley and Richards 1978; Wiley 2009）。

#imgfig("5.15", [向下折射声速梯度对户外声传播影响的示意图。(a) 温度剖面：在无风的夜晚，气温及 consequently 声速可能随距地面高度增加，直到温度递减开始。(b) 波线追踪：来自声源（实心圆，此处距地面5–10 m）的声音向下折射，产生比球面扩散预测更高的随距离声级。(c) 风速剖面：在顺风方向可能产生类似的向下折射及声级增加。箭头表示风向远离], "assets/figs/fig_5_15.png")
#h2[5.2.9 风速梯度引起的折射]
强风条件下不可能存在强气温梯度，因此在开阔环境中，风速对声传播的影响比气温梯度更大（Attenborough 2007）。风可能导致声方向发生偏移，使得声音看起来来自的方向与实际发送的方向不同（声海市蜃楼）。风速梯度可以增强或阻碍声传播，导致负的或正的 EA。实际声速是气温产生的声速与净风速之和。

Attenborough et al.（2007）报告了声速剖面之间的一般关系声源（“顺风”）及其长度风速。经 Springer Nature 许可转载。Acoustic Conditions Affecting Sound Communication in Air and Underwater，Larsen and Radford (2018)，图 5.5.5。载于：H Slabbekoorn, RJ Dooling, AN Popper and RR Fay (eds). Effects of Anthropogenic Noise on Animals, Springer Handbook of Acoustic Research 66, Springer Science and Business Media, LLC, part of Springer Nature: New York, Heidelberg, Dordrecht, London。第 109–144 页。https://doi.org/10.1007/978-1-4939-8574-6\_5。\# Springer Nature, 2018。版权所有c(z)、气温剖面 T(z) 和风速剖面 u(z) 之间的关系，其中 z 为地面以上高度，当风沿声传播方向吹时（当风逆传播方向吹时，加上 −u(z)）：

#eqn("5.8", $ c(z) = c(0) sqrt(frac(T(z) + 273.15, 273.15)) + u(z) $)

风速在地面处最低，并随高度增加（图 5.14c、5.15c）。逆风传播的声向上折射，顺风传播的声向下折射（图 5.14b、图 5.15b）。与温度梯度类似，这在逆风方向形成了一个声影区（图 5.14b），在那里听不到声音。在顺风方向，声音以波导方式传播（图 5.15b），损失较小。声在逆风中比在顺风中衰减更大。尽管存在这一

#imgfig("5.16", [噪声地图显示在靠近湖泊（湖泊等高线由细黑色曲线表示）且地形多变的地点（左上角深蓝色区域中的小红圈）向东发射枪声在距地面50 cm处的接收声级。颜色编码表示以5 dB为间隔的等分贝曲线。深色箭头表示风向，其长度对应于地图上的300 m], "assets/figs/fig_5_16.png")
常见现象，Wiley（2009）评论说，尚无文献记载动物会选择性地顺风通信的案例。但风速梯度引起的折射在美国东部起伏丘陵的美国内战战役中发挥了重要作用。19 世纪没有无线电通信，因此指挥官常常依靠他们所听到的前方战斗声音来做出部队调动的决策。葛底斯堡战役期间存在声影区，指挥官听不到仅 10 英里外的战斗声，而 150 英里外匹兹堡的人们却清楚地听到了这场小规模战斗（Ross 2000）。

声图描绘了声源随距离的衰减。声图采用鸟瞰视角，显示围绕声源360°范围内的衰减。此类声图可以在特定接收者高度上生成，或者通常显示一定高度范围内的最大接收级，旨在给出接收级的“保守”估计。衰减地面。注意风如何在上风向削弱枪声并在下风向增强它。噪声图由DELTA——FORCE Technology的一部分，丹麦Hørsholm——使用Nord2000软件计算（https://eng.mst.dk/ air-noise-waste/noise/traffic-noise/nord2000-nordicnoise-prediction-method/；访问于2020年12月23日）。图由奥胡斯大学Jesper Madsen提供从声源辐射的图样通常形状不规则（而非同心），有助于识别阻碍或促进声音传播的环境条件。声图绘制工具通常可以利用地形和地面吸收、气温以及风向和风速的数据。图5.16中的示例显示了风如何在上风向削弱枪声噪声但在下风向增强接收级。

#h2[5.2.10 空气湍流引起的衰减]
湍流指空气的不稳定且不规则运动。它极难建模和预测。湍流可由机械或热力原因引起。机械湍流由摩擦引起，例如当空气越过粗糙地面或经过房屋和树木等障碍物时。摩擦产生涡旋，从而产生湍流。

这种湍流在风速较高和地形较粗糙时更强。湍流在秋季风沿山坡下吹时尤为强烈。热力湍流在太阳不均匀加热地面时产生。例如，裸地比有植被覆盖的田地或水体升温更快。暖而密度较低的空气上升、冷而密度较高的空气下沉，从而建立对流气流。这些气流反过来可能产生涡旋。涡旋可从地面延伸至几百米高度。它们可以有不同的大小（高度和直径），较大的涡旋可能破碎成较小的涡旋。由于气温、梯度和风的作用，空气始终处于运动之中，而这种运动可能始终产生湍流。

湍流引起EA，EA随距声源的距离、湍流程度和声音频率而增加（见图5.11b中的红色曲线）。EA通常在白天和炎热晴朗的日子里最高。湍流对声音传播的一个特征是，固定位置的接收级随时间快速波动，并且在某一距离处，这种波动稳定在约6 dB的标准差（Daigle et al. 1983）。例如，Van Staaden和Römer（1997）报道，在夜间，非洲 bladder grasshopper（Bullacris intermedia）的鸣声在开阔草地上的声压级随距离的降低非常接近球面衰减每距离加倍6 dB的预期值。然而，在白天，由于空气湍流，衰减要大得多且变化更大。

关于室外声音传播的更深入阅读，请参见Attenborough et al. (2007)、Attenborough et al. (2007)、Larsen and Wahlberg (2017)、Wahlberg and Larsen (2017)或Larsen and Radford (2018)。

#h2[5.3 动物声通信的源—路径—接收者模型]
SPRM可用于研究动物之间的声通信。在图5.17的示例中，两只巴布亚企鹅（Pygoscelis papua）在南极洲的筑巢群落内进行通信。发送者（即声源）发出企鹅展示鸣叫。鸣叫在栖息地中传播，经历各种形式的衰减。接收者是另一只巴布亚企鹅。它可能以声音回应，从而成为下一个发送者。这种双向声通信是否成功取决于若干参数。

发送者和接收者的位置很重要；它们相距越近，通信很可能越好。如果声源发射图样是方向性的而非全向性的（即鸣叫可以朝特定方向发出），那么发送者朝向接收者的方向就很重要。同样，如果接收者的听觉具有方向性，那么接收者的朝向会影响通信成功率。更强的声源级将增加成功接收的可能性，除非环境高度混响，在这种情况下回声也会更响，并可能干扰通信成功。鸣叫的频率内容很重要，因为不同频率传播方式不同，而接收者的听觉能力是频率依赖的。

沿路径，部分鸣叫能量因几何扩散而损失，部分被空气、雪和土壤吸收。传播方向因岩石的反射和散射以及空气中声速梯度的折射而改变。在较长距离上，绕过山体的衍射可能起作用。环境中的环境噪声不影响声音传播；即它既不引起衰减也不改变传播方向。

环境中的环境噪声影响鸣叫是否被接收并正确解读。环境噪声可来源于非生物、生物或人为因素。风产生噪声，波浪和破冰也是如此。群落中的其他企鹅以其自身的声通信产生环境噪声。人类的存在（例如聊天中的游客踩着雪走向企鹅群落）可能增加环境噪声。接收者位置处的环境噪声降低了信噪比源 路径 接收者

#imgfig("5.17", [动物声通信中SPRM的示例。声源是一只在南极洲巢群中发出展示鸣叫的巴布亚企鹅。声传播路径使鸣叫穿过当地栖息地。接收者是邻近巢群中的另一只巴布亚企鹅，它可能以声学方式回应，从而成为下一个声源。影响成功通信的参数列在声源和接收者下方。沿路径，鸣叫经历各种], "assets/figs/fig_5_17_zh.png")
（SNR），即鸣叫被接收时的信噪比。临界比（特定于接收者的听觉系统；见第10章）决定了低于哪个SNR时鸣叫被环境噪声掩蔽而未被检测到。在中等SNR下，鸣叫可能被检测到但未被正确解读。掩蔽释放过程（也特定于接收者的听觉系统）包括共调制掩蔽释放和空间掩蔽释放（例如Erbe et al. 2016），有助于信号检测和解读。发送者处的环境噪声可能导致Lombard效应（Lombard 1911），即发送者提高其鸣叫的声源级，主动改变频谱特征以将声能移出最易受掩蔽的频率带，并重复鸣叫以增加被接收的可能性。最后，环境噪声可能在发送者和接收者中激发抗掩蔽策略，即它们改变各自的位置和朝向（彼此朝向对方）以促进通信成功。

导致衰减的传播效应。栖息地中的环境噪声来源于波浪、风和冰（非生物）、其他企鹅（生物）以及可能的人类（人为）。接收者处的环境噪声降低信噪比，从而降低鸣叫的可检测性。声源处的环境噪声可能导致声源级和重复（冗余）的增加以及频谱内容的偏移（Lombard效应）

#h2[5.3.1 发送者]
在动物声通信中，所发送的信号取决于发送者的物种、种群统计参数、行为状态以及许多其他因素。显然，不同的分类群产生不同的声音，从大象的次声隆隆声到蝙蝠的超声咔嗒声（关于动物声音的分类见第8章）。但即使是近缘物种也可能通过声学特征加以区分。例如，Gerhardt (1991) 发现，雄性东部灰树蛙（Dryophytes versicolor）和科氏灰树蛙（Dryophytes chrysoscelis）广告叫声中的脉冲数量是区分体型和体色相似的同域雄性的主要线索。虽然蝙蝠的物种特异性叫声已被认识数十年（Balcombe and Fenton 1988; Fenton and Bell 1981; O'Farrell et al. 1999），但近年来，在形态上难以区分的蝙蝠物种中已注意到声学差异（Gannon et al. 2001; Gannon et al. 2003; Gannon and Racz 2006）。我们记录和 documented 物种发声曲目的工作做得越多，生物声学家在识别发送者物种方面就越成功。

在同一物种内，生活在不同地理区域和栖息地的种群可能表现出声音差异，如意大利与英国灰林鸮（Strix aluco; Galeotti et al. 1996）、鼠兔（Ochotona spp.; Trefry and Hik 2010）以及黑猩猩（Pan troglodytes schweinfurthii; Mitani et al. 1992）所示。动物能够区分来自不同区域或种群的同种个体。听觉上的邻居-陌生者辨别已在凹耳湍蛙（Odorrana tormota; Feng et al. 2009）和桤木霸鹟（Empidonax alnorum; Lovell and Lein 2004）中得到证实，其中领域持有者对回放的邻居鸣声的反应不如对陌生者鸣声那样具有攻击性，即“亲敌效应”。

不仅种群身份，甚至个体身份也可能编码在发出的信号中；例如，在油鸱（Steatornis caripensis; Suthers 1994）、环纹獴（Mungos mungo; 图5.18; Jansen et al. 2012）以及黇鹿（Dama dama; Vannoni and McEligott 2007）中。Galeotti and Pavan (1991) 研究了意大利帕维亚的一个城市非鸣禽种群——灰林鸮，并证明雄性的领域鸣叫具有清晰的物种特异性结构，个体差异主要体现在叫声的最后一个音符上。蝙蝠在聚集时使用个体化的叫声。例如，Melendez and Feng (2010) 确定小棕蝠（Myotis lucifugus）的通信叫声在最低频率、最高频率和叫声持续时间上具有个体差异性。个体苍白蝠（Antrozous pallidus）在其他蝙蝠在场时发出低于其回声定位咔嗒声频率的独特叫声（Arnold and Wilkinson 2011）。Wilkinson and Boughman (1998) 提供了证据表明大矛鼻蝠（Phyllostomus hastatus）使用个体社会叫声来协调对聚集分布的花蜜和果实资源的取食。群居

#imgfig("5.18", [三只带状獴（两只雌性和一只雄性；从上到下）在a. 挖掘、b. 搜索和c. 在觅食地点之间移动时的近距离鸣叫声谱图。黑色箭头指向每个鸣叫的个体稳定基础音。虚线箭头指向谐波延伸部分，其持续时间与行为相关（Jansen et al. 2012）。\# Jansen et al.；https://link. springer.com/article/10.1186/1741-7007-10-97。根据知识共享署名许可发布；https:// creativecommons.org/licenses/by/2.0/], "assets/figs/fig_5_18.png")
动物，如企鹅、鸥类、鳍足类和蝙蝠，尤其依赖母幼之间的个体声学识别。这些母亲在觅食时常常将幼崽留在群体中，因此返回时正确识别自己的幼崽对适合度很重要。特别是在没有巢穴和物理地标的鸟类中，如王企鹅（Aptenodytes patagonicus），亲鸟与雏鸟之间的声学识别变得至关重要（Aubin and Jouventin 2002; Searby et al. 2004）。

随着生物体生长，其身体尺寸和发声器官的大小变大。一般而言，发出的声音从高频、低振幅声音过渡到低频、高振幅声音（Hardouin et al. 2014）。这在一定程度上是简单生理学的结果：动物无法有效地发出波长长的超过其发声器官尺寸的声音（例如，见 Michelsen 1992; Genevois and Bretagnolle 1994; Fletcher 2004, 以及 Larsen and Wahlberg 2017）。例如，Charlton et al. (2011) 报道雄性考拉（Phascolarctos cinereus）体型增大反映在发声共振峰间距更近上。（共振峰是指由声道共振引起的围绕特定频率的声能集中。）Stoeger-Horwath et al. (2007) 报道了非洲草原象的咕噜声和号角声随年龄的变化。咕噜声仅在小于2月龄的个体中记录到，而幼象直到3月龄才发出号角声。作者还报道了低频隆隆声随年龄的变化；较年长个体的隆隆声基频低于较年轻个体，且隆隆声持续时间有随年龄略微增加的趋势。威德尔海豹（Leptonychotes weddellii）幼崽在繁殖场发出高频叫声，这些叫声过渡为仅在冰上休息时使用的低频成体叫声（Thomas and Kuechle 1982）。Reby and McComb (2003) 报道马鹿（Cervus elaphus）雄鹿较低频的吼声与较大的年龄和体重相关，因此提供了关于繁殖状况的“诚实”线索。

在许多物种中，声学曲目中的性别特异性差异被用于确保正确的配偶选择（Hardouin et al. 2014）。发送者的繁殖状态和交配驱力常常体现在其声信号中。在鸣禽和许多直翅目昆虫中，只有雄性鸣唱（Miller et al. 2007; Riede et al. 2010）。鸣唱受与求偶相关的繁殖激素影响，鸣禽的鸣唱冗长、复杂，并以典型且可识别的声音序列重复。在雄性通过声学竞争以吸引雌性配偶的物种中，不合标准的求偶叫声可能表明呼叫者未成熟、年老或健康不佳。例如，Hardouin et al. (2007) 研究了法国奥莱龙岛上17只雄性角鸮（Otus scops）的鸣叫。较重的雄性角鸮发出较低频的鸣叫，这可能使它们比体重较轻的雄性具有竞争性交配优势。

情境进一步决定了声信号传递。例如，捕食者常常安静地狩猎，而猎物在意识到被潜近时保持沉默。一个经典案例是（猎物）蛾类试图用反信号干扰（捕食者）蝙蝠的回声定位信号以迷惑逼近的捕食者，这一案例又有了新的发展。Ter Hofstede and Ratcliffe (2016) 发现，“特定的捕食者反适应包括在大多数有耳猎物敏感范围之外的频率鸣叫、在猎物追逐期间改变回声定位叫声的模式和频率，以及安静或‘ stealth’回声定位。”亲代与子代之间的声学互动通常短暂且相对安静，以隐蔽和保护幼体。相比之下，具有高繁殖价值的信息，如求偶叫声或领域防御叫声，以及具有高生存价值的叫声，如幼体求救叫声或成体警报叫声，则被响亮且反复地发出。至此，已有研究表明三种伏翼蝠（Pipistrellus nathusii、P. pipistrellus 和 P. pygmaeus）的求救叫声在结构上趋同，“由一系列短持续时间、高强度的向下扫频调频元素组成，具有相对较强的谐波成分”（Russ et al. 2004）。该研究表明，拥有物种特异性信号不如拥有某种能引发蝙蝠对捕食者进行围攻的装置重要，无论蝙蝠是哪个物种。

声源位置的环境噪声也可能影响信号的发射级、重复率和频谱偏移（统称为Lombard效应；Brumm and Zollinger 2011）。例如，雄性túngara蛙（Engystomops pustulosus）在噪声与其正常鸣叫频带重叠时增加了鸣叫的声级、重复率和复杂性，但当噪声频率更高且不重叠时则不然（Halfwerk et al. 2016）。Brumm（2004）和Brumm and Todt（2003）指出，噪声环境中的鸟类鸣叫更响亮、更频繁，并重新调整自身位置，可能是为了提高声音被接收的可能性。同样，大蹄蝠（Rhinolophus ferrumequinum）在噪声环境中提高了鸣叫声级并偏移了频率（Hage et al. 2013）。Eliades and Wang（2012）研究了狨猴（Callithrix jacchus）Lombard效应的神经过程，发现发声强度的增加伴随着听觉皮层活动向正常反馈条件下发声时所观察到的神经反应模式转变。

许多动物的交流鸣叫接近全向性，即向所有方向均匀辐射——至少在其较低频率处如此（Larsen and Dabelsteen 1990）。然而，一些鸟类物种（如灯草鹀、莺类和雀类）表现出将鸣叫聚焦朝向猫头鹰方向以警告捕食者的能力。Yorzinski and Patricelli（2009）考察了10种雀形目鸟类反捕食鸣叫的声学方向性，发现一些鸟类会“从喙的侧面鸣叫”，头部指向远离同种个体的方向，显然是在尝试腹语行为。陆生动物是否能主动改变声音发射方向性以响应噪声（从而增强声学交流）尚需研究。

#h2[5.3.2 传播路径与声学环境]
当信号离开声源并在环境中传播时，会受到各种形式的衰减（如上文详述），因此接收者位置的声级低于声源级。此外，接收者位置的环境噪声会降低SNR，使接收者更难检测到信号。环境噪声可按其来源分类：非生物源、生物源或人为源。第7章提供了环境噪声的详细概述及示例声谱图。

在非生物环境噪声方面，风是主要贡献者，其噪声级随风速增加而增大。此外，请记住风的方向（即逆风或顺风）会影响声音传播的距离。风还会驱动其他类型的噪声，例如植被在风中移动产生的噪声。即使没有风，也可能有树枝在高温下吱嘎作响或断裂产生的噪声，或动物穿行时林下落叶沙沙作响的噪声。风还驱动波浪；海浪噪声或碎波噪声是沿海地区的典型噪声。即使没有风，流动的水体（如瀑布）也可能产生噪声。降水（即雨、冰雹、雷和闪电）会产生噪声。地震、地震轰鸣和火山喷发等地质事件为陆地声景贡献噪声。在极地地区，融冰和冰川崩解也会贡献环境噪声。

生物环境噪声来自环境中的动物。这些动物可能与目标物种相同或不同。若干类群在一天中的特定时间和季节大量鸣叫，显著提高环境噪声级（如蝉、螽斯或蛙类的合唱）。生物学家通常认为发声动物使用专门的发声解剖结构鸣叫（即鸟类的鸣管和哺乳动物的声带）。然而，大多数动物也能利用外部解剖结构产生机械声音，如蝗虫的翅摩擦发声、蜘蛛的腹部振动、啄木鸟的啄喙、松鼠的牙齿打颤、兔子的跺脚等。此外，动物还能产生非故意声音，如动物穿过森林时落叶沙沙声、呼吸噪声、飞行噪声、进食声音等，并非用于与同种个体交流。许多此类声音的示例声谱图见第7章声景以及第8章动物声音的检测与分类。

人为环境噪声来自飞机、道路交通、火车、船舶、军事活动、建筑活动等。人类活动对动物栖息地的不断侵占导致所有动物类群的噪声暴露增加（见第13章噪声影响）。

环境噪声在小时、天、月相、季节和年等时间尺度上变化。其原因在于声音传播效应和声源行为的共同作用。一天中的时间和一年中的季节影响声音传播。如上文所述，夜间声音可以传播到更远处被听到；例如，火车在夜间远处可闻，但白天则听不到。冬季在林中行走时，听者能听到比夏季茂密植被条件下远得多的声音。在许多动物中，发声速率在繁殖季节最高。昆虫、两栖动物和鸟类的合唱精确地将其喧鸣的开始时间与每年的繁殖季节同步。两栖动物在进入冬季 hibernation 时停止鸣叫，因此合唱可在晚秋骤然停止。一些鸟类迁徙，因此它们的鸣声在冬季声景中缺席。许多迁徙鸟类能发声，其飞行鸣叫可在春季迁徙经过某区域时暂时主导声景（如一群鸣叫的迁徙雁或一群啁啾的椋鸟）。然而，其他鸟类物种在温带地区越冬并全年发声（如红雀、麻雀和雪灯草鹀）。热带昆虫、蛙类和鸟类每年可繁殖多次，不迁徙也不冬眠，因此全年发声。所有动物都存在昼夜节律，鸟类在早晨鸣叫，昆虫在下午，蛙类在傍晚，夜行性动物在午夜。

#h2[5.3.3 接收者]
影响发送者的相同因素也可能影响接收者检测和解读信号的能力（即物种、种群、个体特征、年龄、性别、环境和环境噪声）。在物种层面上，不同物种通常在不同频率和声级上听到声音。换言之，听力图具有物种特异性（图5.19）。幸运的是，关于无脊椎动物、昆虫、爬行动物、两栖动物、鱼类、鸟类和哺乳动物听觉能力的数据不断积累（见第2卷）。尽管如此，听觉仍存在一定的种内和个体变异性（见第10章）。

例如，在美洲水貂（Neovison vison）中，听觉灵敏度和频率范围随出生后年龄显著变化。32日龄以下的幼崽几乎失聪，而三周后，它们的听力图在形状上开始接近成年个体，但灵敏度仍低于成年个体，尤其是在10 kHz以下（Brandt et al. 2013）。幼体听觉不成熟可能有充分的原因。例如，雄性果蝇（Drosophila melanogaster）只有在身体成熟到足以交配时才能听到雌性的飞行音调（Eberl and Kernan 2011）。这确保了雌性果蝇确认任何追逐的雄性均已成熟。听觉能力在成年个体的一生中还会进一步变化。由于解剖学和生理学老化导致的自然衰退称为老年性耳聋。听力损失也可由强声级的急性噪声暴露和中等噪声的慢性暴露引起（见第13章）。听力损失可能影响接收者听到和解读发送者信息的能力。例如，听觉受损的蛾通常通过规避飞行模式躲避蝙蝠捕食者，如果听不到蝙蝠的回声定位信号，就更容易被捕获。

接收者的性别很少影响其听觉能力；然而，Narins and Capranica（1976, 1980）提供了一个波多黎各树蛙——科基蛙（Eleutherodactylus coqui）听觉接收系统性别差异的例子。雄性和雌性树蛙对雄性双音节“co-qui”叫声的不同音节作出反应。雌性被叫声的qui部分吸引。雄性最关注叫声的co部分，这在雄性之间的攻击性互动中很重要。作者发现，内耳基底乳突在雄性和雌性中的调谐不同；雄性对叫声qui部分调谐的纤维较少，雌性对叫声co部分调谐的纤维较少。这些差异也出现在大脑中作出反应决策的高级神经元中。后续研究（Mason et al. 2003）显示牛蛙（Lithobates catesbeianus）中耳也存在类似的性别差异。

环境噪声是影响信号接收和解读的普遍因素。

金枪鱼 50 Hz-1.1 kHz (4.5 8va) 鸡 125 Hz-2 kHz (4.0 8va) 金鱼 20 Hz-3 kHz (7.2 8va) 牛蛙 100 Hz-3 kHz (4.9 8va) 鲶鱼 50 Hz-4 kHz (6.3 8va) 树蛙 50 Hz-4 kHz (6.3 8va) 金丝雀 250 Hz-8 kHz (5.0 8va) 玄凤鹦鹉 250 Hz-8 kHz (5.0 8va) 长尾鹦鹉 200 Hz-8.5 kHz (5.4 8va) 大象 17 Hz-10.5 kHz (9.3 8va) 猫头鹰 200 Hz-12 kHz (5.9 8va) 人类 31 Hz-19 kHz (9.3 8va) 毛丝鼠 52 Hz-33 kHz (9.3 8va) 马 55 Hz-33.5 kHz (9.3 8va) 牛 23 Hz-35 kHz (10.6 8va) 浣熊 100 Hz-40 kHz (8.6 8va) 绵羊 125 Hz-42.5 kHz (8.4 8va) 狗 64 Hz-44 kHz (9.4 8va) 雪貂 16 Hz-44 kHz (11.4 8va) 刺猬 250 Hz-45 kHz (7.5 8va) 豚鼠 47 Hz-49 kHz (10.0 8va) 兔 96 Hz-49 kHz (9.0 8va) 海狮 200 Hz-50 kHz (8.0 8va) 沙鼠 56 Hz-60 kHz (10.1 8va) 负鼠 500 Hz-64 kHz (7.0 8va) 白化大鼠 390 Hz-72 kHz (7.5 8va)  hooded大鼠 530 Hz-75 kHz (7.1 8va) 猫 55 Hz-77 kHz (10.5 8va) 小鼠 900 Hz-79 kHz (6.4 8va) 小棕蝠 10.3 kHz-115 kHz (3.5 8va) 白鲸 1 kHz-123 kHz (6.9 8va) 宽吻海豚 150 Hz-150 kHz (10.0 8va) 鼠海豚 75 Hz-150 kHz (11.0 8va) 0 C 1 C

#imgfig("5.19", [一些动物和人类的听觉范围。条形表示近似听觉频率范围，按上限截止频率递增排列；蓝色：鱼类，灰色：鸟类，绿色：蛙类，橙色：陆生哺乳动物，紫色：人类，棕色：海洋哺乳动物。红色垂直线为音符C0–C16的频率，以供比较。相邻C音符之间为一个倍频程。钢琴上的中央C为C4。全尺寸钢琴的范围仅略低于C1到C8，高于C11的音为超声。数据来自Fay (1988)、Fay and Popper], "assets/figs/fig_5_19.png")
信号在传播路径上经历了各种形式的衰减后，如果其幅度仍高于环境噪声的功率谱密度级加上接收者的临界比，则该信号可被听到。临界比本质上是信号检测所需的最小信噪比（关于临界比的更多信息见第10章）。信号辨别、识别以及最终舒适通信需要更高的信噪比（图5.20；Lohr 2 C 3 C 4 C 5 C 6 C 7 C 8 C 9 C 10 C 11 C 12 C 13 C 14 C 15 C 16 (1994)、Heffner (1983)、Heffner and Heffner (2007)、Lipman and Grassi (1942)、Warfield (1973) 和 West (1985)，此前由范德堡大学和路易斯安那州立大学汇编（http://lsu.edu/deafness/HearingRange.html；访问日期 2021 年 1 月 6 日），并由 Wikimedia Commons 作者 Cmglee 绘制。https://commons.wikimedia.org/wiki/File:Animal\_hearing\_frequency\_range.svg。该图采用 Creative Commons Attribution-Share Alike 3.0 Unported 许可协议；https://creativecommons.org/licenses/by-sa/3.0/deed.en et al. 2003；Dooling et al. 2009；Dooling and Blumenrath 2013；Dooling and Leek 2018）。一些鸟类利用这些限制，同时产生高幅度广播声和低幅度轻声。前者因覆盖大范围活动空间和许多潜在接收者而成为公共信号，后者因覆盖极小活动空间和极少接收者而成为私密信号（Larsen 2020）。

#imgfig("5.20", [围绕一只鸣叫鸟类的半径示意图，在该范围内可能检测、辨别和识别广播公共鸣叫。检测（即信号存在/缺失）可在最长距离（即最低SNR）内实现。信号辨别需要更高的SNR，然后是信号识别，最后是舒适通信，从而产生逐渐缩短的距离。在环境噪声更大时，这些距离会更短。对于叫声较弱的私密叫声或临界比较高的动物，这些半径也会更小（Erbe 等 2016）。© Erbe 等；https://doi.org/10.1016/j.marpolbul.2015.12.007。按 CC BY 4.0 许可；https://creativecommons.org/licenses/by/4.0/], "assets/figs/fig_5_20_zh.png")
一些动物的听觉系统具有内置的掩蔽释放过程，以减少环境噪声的影响。空间掩蔽释放源于动物的定向听觉能力。如果信号来自接收者更敏感的方向，而噪声来自接收者较不敏感的方向，则接收指向性可提高信噪比，使信号在更高的环境噪声中仍可被检测到。空间掩蔽释放在多个类群中已得到证实，包括热带蟋蟀（Paroecanthus podagrosus和Diatrypa sp.；Schmidt and Römer 2011）、灰树蛙（Bee 2008）、虎皮鹦鹉（Melopsittacus undulatus；Dent et al. 1997）和有色豚鼠（Cavia porcellus；Greene et al. 2018）。如果噪声是宽带的且其各频率的幅度调制相干一致，则可能实现共调制掩蔽释放。动物随后可能利用关于环境噪声越大，范围将更小。对于具有轻声私密叫声或更大临界比的动物，半径也将更小（Erbe et al. 2016）。\# Erbe et al.；https://doi.org/10.1016/j.marpolbul.2015.12.007。采用CC BY 4.0许可；https://creativecommons.org/licenses/by/4.0/信号频率之外的频率的噪声信息来滤除信号频带内的噪声。共调制掩蔽释放在灰树蛙（Bee and Vélez 2018）、欧洲椋鸟（Sturnus vulgaris；Klump and Langemann 1995）和家鼠（Mus musculus；Klink et al. 2010）中已得到证实。此外，动物还具有一系列优化声音接收的行为适应。例如，动物可以通过接近声源、倾斜头部、调整耳廓（哺乳动物的情况）或移动到远离噪声源的另一个位置来提高到达其耳朵的声音的信噪比（Nelson and Suthers 2004）。

#h2[5.4 总结]
源-路径-接收者模型（SPRM）在技术噪声控制中被广泛使用，并说明探索声源与接收器之间所有位置的信号以及理解影响观测的因素的重要性。本章以动物声通信为例构建了SPRM（也见第11章）。讨论了发送者和接收者的物种、年龄、性别、个体身份和行为状态的影响。接收动物的听力能力是通信成功的主要因素。

定义了与声音传播（或路径）相关的术语，并发展了户外声音传播的基本概念，辅以简单的方程。若干因素在声音传播中起重要作用：发送者与接收者之间的距离、气温、风（方向和速度）、沿路径的障碍物以及地面覆盖。阐述了声源级、接收级、声音吸收、反射、散射、混响、衍射、折射、声影区、声海市蜃楼、气温梯度和风速梯度的概念。应用了两种几何扩散类型（即球面和柱面）。提供了射线追踪的示例。讨论了陆地环境中的环境噪声（包括其非生物、生物和人为来源）及其对发送者和接收者的影响。

SPRM可应用于许多其他生物声学场景或研究，例如动物生物声呐（发送者和接收者为同一个体；见第12章）或噪声对动物的影响（声源可能是高速公路；见第13章）。在SPRM框架内考虑被动声学监测（对动物或声景）也很有用，以理解所记录的声源、环境对记录声景的影响以及记录系统（即接收器；见第2章和第7章）的影响（和潜在伪影）。SPRM还可指导生物声学家设计听力测量实验（其中声源为工程信号；见第10章）。SPRM是一个有助于生物声学研究设计和解释的基本概念。

#h2[5.5 补充资源]
以下网站最后访问日期为2021年2月3日。

NoiseModelling是由法国国家科学研究中心和古斯塔夫·埃菲尔大学开发的免费软件包，用于生成噪声地图：https://noise-planet.org/ noisemodelling.html • Dan Russell的声学与振动动画：https://www.acs.psu.edu/ drussell/demos.html

#h2[参考文献]
#ref-entry[Arnold B, Wilkinson G (2011) Individual specific contact calls of pallid bats Antrozous pallidus attract conspecifics. Behav Ecol Sociobiol 65:1581–1593. https://doi.org/10.1007/s00265-011-1168-4]
#ref-entry[Attenborough K (2007) Sound propagation in the atmosphere. In: Rossing TD (ed) Springer handbook of acoustics. Springer, New York, pp 113–147]
#ref-entry[Attenborough K, Taherzadeh S, Bass HE, Di X, Raspet R, Becker GR, Güdesen A, Chrestman A, Daigle GA, L’Espérance A, Gabillet Y, Gilbert KE, Li YL, White MJ, Naz P, Noble JM, van Hoof HAJM (1995) Benchmark cases for outdoor sound propagation models. J Acoust Soc Am 97(1):173–191. https://doi.org/10.1121/1.412302]
#ref-entry[Attenborough K, Li KM, Horoshenkov K (2007) Predicting outdoor sound. Taylor & Francis, London]
#ref-entry[Aubin T, Jouventin P (2002) How to vocally identify kin in a crowd: the penguin model. Adv Study Behav 31:243–277]
#ref-entry[Aylor D (1972a) Noise reduction by vegetation and ground. J Acoust Soc Am 51(2):197–205]
#ref-entry[Aylor D (1972b) Sound transmission through vegetation in relation to leaf area density, leaf width, and breadth of canopy. J Acoust Soc Am 51(1):411–414]
#ref-entry[Balcombe JP, Fenton MB (1988) The communication role of echolocation calls in vespertilionid bats. In: Nachtigall PE, Moore PWB (eds) Animal Sonar, NATO ASI science (Series A: Life Sciences), vol 156. Springer, Boston, MA]
#ref-entry[Bee MA (2008) Finding a mate at a cocktail party: spatial release from masking improves acoustic mate recognition in grey treefrogs. Anim Behav 75(5):1781–1791. https://doi.org/10.1016/j.anbehav.2007.10.032]
#ref-entry[Bee MA, Vélez A (2018) Masking release in temporally fluctuating noise depends on comodulation and overall level in Cope’s gray treefrog. J Acoust Soc Am 144(4):2354–2362. https://doi.org/10.1121/1.5064362]
#ref-entry[Bradbury JW, Vehrencamp SL (2011) Principles of animal communication, 2nd edn. Sinauer Associates, Sunderland, MA]
#ref-entry[Brandt C, Malmkvist J, Nielsen RL, Brande-Lavridsen N, Surlykke A (2013) Development of vocalization and hearing in American mink (Neovison vison). J Exp Biol 216:3542–3550]
#ref-entry[Brumm H (2004) The impact of environmental noise on song amplitude in a territorial bird. J Anim Ecol 73:434–440]
#ref-entry[Brumm H, Todt D (2003) Facing the rival: directional singing behaviour in nightingales. Behaviour 140(1):43–53]
#ref-entry[Brumm H, Zollinger SA (2011) The evolution of the Lombard effect: 100 years of psychoacoustic research. Behaviour 148(11–13):1173–1198. https://doi.org/10.1163/000579511X605759]
#ref-entry[Chappuis C (1971) Un exemple de l’influence du milieu sur les émissions vocales des oiseaux: L’évolution des chants en fôret équatoriale. Terre Vie 118:183–202]
#ref-entry[Charlton BD, Ellis WA, McKinnon AJ, Cowin GJ, Brumm J, Nilsson K, Fitch WT (2011) Cues to body size in the formant spacing of male koala (Phascolarctos cinereus) bellows: honesty in an exaggerated trait. J Exp Biol 214:3414–3422]
#ref-entry[Dabelsteen T (1981) The sound pressure level in the dawn song of the blackbird Turdus merula and a method for adjusting the level in experimental song to the level in natural song. Z Tierpsychol 56(2):137–149]
#ref-entry[Dabelsteen T, Larsen ON, Pedersen SB (1993) Habitat-induced degradation of sound signals: Quantifying the effects of communication sounds and bird location on blur ratio, excess attenuation, and signal-to-noise ratio in blackbird song. J Acoust Soc Am 93(4):2206–2220]
#ref-entry[Daigle GA, Piercy JE, Embleton T (1983) Line-of-sight propagation through atmospheric turbulence near the ground. J Acoust Soc Am 74(5):1505–1513]
#ref-entry[Defrance J, Barriere N, Premat E (2002) Forest as a meteorological screen for traffic noise. Proc. 9th ICSV, Orlando, FL, USA.]
#ref-entry[Dent ML, Larsen ON, Dooling RJ (1997) Free-field binaural unmasking in budgerigars (Melopsittacus undulatus). Behav Neurosci 111:590–598]
#ref-entry[Dooling RJ, Blumenrath SH (2013) Avian sound perception in noise. In: Brumm H (ed) Animal communication and noise, Animal signals and communication, vol 2. Springer-Verlag, Heidelberg, pp 229–250]
#ref-entry[Dooling RJ, Leek MR (2018) Communication masking by man-made noise. In: Slabbekoorn H, Dooling RJ, Popper AN, Fay RR (eds) Effects of anthropogenic noise on animals, Springer handbook of auditory research, vol 66, New York, pp 23–46]
#ref-entry[Dooling RJ, West EW, Leek MR (2009) Conceptual and computational models of the effects of anthropogenic noise on birds. Proc Inst Acoust 31(1):1]
#ref-entry[Eberl DF, Kernan MJ (2011) Recording sound-evoked potentials from the Drosophila antennal nerve. Cold Spring Harb Protoc 2011:prot5576]
#ref-entry[Eliades SJ, Wang X (2012) Neural correlates of the Lombard effect in primate auditory cortex. J Neurosci 32(31):10737–10748. https://doi.org/10.1523/JNEUROSCI.3448-11.2012]
#ref-entry[Erbe C, Reichmuth C, Cunningham KC, Lucke K, Dooling RJ (2016) Communication masking in marine mammals: a review and research strategy. Mar Pollut Bull 103:15–38. https://doi.org/10.1016/j.marpolbul.2015.12.007]
#ref-entry[Fay RR (1988) Hearing in vertebrates: a psychophysics databook. Hill-Fay Associates, Winnetka IL]
#ref-entry[Fay RR, Popper AN (1994) Comparative hearing: mammals. Springer handbook of auditory research series. Springer-Verlag, New York]
#ref-entry[Feng AS, Arch VS, Yu Z, Yu X-J, Xu Z-M, Shen J-X (2009) Neighbor–stranger discrimination in concave-eared torrent frogs, Odorrana tormota. Ethology 115(9):851–856]
#ref-entry[Fenton MB, Bell G (1981) Recognition of species of insectivorous bats by their echolocation calls. J Mammal 62:233–243]
#ref-entry[Fletcher NH (2004) A simple frequency-scaling rule for animal communication. J Acoust Soc Am 115:2334–2338]
#ref-entry[Galeotti P, Pavan G (1991) Individual recognition of male tawny owls (Strix aluco) using spectrograms of their territorial calls. Ethol Ecol Evol 3:113–126]
#ref-entry[Galeotti P, Appleby BM, Redpath SM (1996) Macro and microgeographical variations in the “hoot” of Italian and English Tawny Owls (Strix aluco). Ital J Zool 63:57–64]
#ref-entry[Gannon W, Racz GR (2006) Character displacement and ecomorphological analysis of two long-eared Myotis (M. auriculus and M. evotis). J Mammal 87(1):171–179]
#ref-entry[Gannon WL, Sherwin RE, de Carvalho TN, O’Farrell MJ (2001) Pinnae and echolocation call differences between Myotis californicus and M. ciliolabrum (Chiroptera: Vespertilionidae). Acta Chiropterologica 3(1):77–91]
#ref-entry[Gannon WL, O’Farrell MJ, Corben C, Bedrick EJ (2003) Call character lexicon and analysis of field recorded bat echolocation calls. In: Thomas JA, Moss CF, Vater M (eds) Echolocation in bats and dolphins. Univ Chicago Press, Chicago, IL, pp 478–484]
#ref-entry[Garcia M, Charrier I, Rendall D, Iwaniuk AN (2012) Temporal and spectral analyses reveal individual variation in a non-vocal acoustic display: the drumming display of the ruffed grouse (Bonasa umbellus, L.). Ethology 118(3):292–301]
#ref-entry[Garstang M (2010) Elephant infrasounds: Long-range communication. In: Brudzynski SM (ed) Handbook of mammalian vocalization: an integrative neuroscience approach. Elsevier BV, Oxford]
#ref-entry[Garstang M, Larom D, Raspe R, Lindeque M (1995) Atmospheric controls on elephant communication. J Exp Biol 198:939–951]
#ref-entry[Geiger R (1965) The climate near the ground. Harvard University Press, Cambridge, MA]
#ref-entry[Genevois F, Bretagnolle V (1994) Male blue petrels reveal their body mass when calling. Ethol Ecol Evol 6:377–383]
#ref-entry[Gerhardt HC (1991) Female mate choice in treefrogs: static and dynamic acoustic criteria. Anim Behav 42(4):615–635]
#ref-entry[Greene NT, Anbuhl KL, Ferber AT, DeGuzman M, Allen PD, Tollin DJ (2018) Spatial hearing ability of the pigmented Guinea pig (Cavia porcellus): minimum audible angle and spatial release from masking in azimuth. Hear Res 365:62–76. https://doi.org/10.1016/j.heares.2018.04.011]
#ref-entry[Hage SR, Jiang T, Berquist SW, Feng J, Metzner W (2013) Lombard effect in horseshoe bats. Proc Natl Acad Sci 110(10):4063–4068. https://doi.org/10.1073/pnas.1211533110]
#ref-entry[Halfwerk W, Lea AM, Guerra MA, Page RA, Ryan MJ (2016) Vocal responses to noise reveal the presence of the Lombard effect in a frog. Behav Ecol 27(2):669–676. https://doi.org/10.1093/beheco/arv204]
#ref-entry[Hardouin LA, Reby D, Bavoux C, Burneleau G, Bretagnolle V (2007) Communication of male quality in owl hoots. Am Nat 169(4):552–562]
#ref-entry[Hardouin LA, Thompson R, Stenning M, Reby D (2014) Anatomical bases of sex- and size-related acoustic variation in herring gull alarm calls. J Avian Biol 45:157–166]
#ref-entry[Heffner HH (1983) Hearing in large and small dogs: absolute thresholds and size of the tympanic membrane. Behav Neurosci 97:310–318]
#ref-entry[Heffner HE, Heffner RS (2007) Hearing ranges of laboratory animals. J Am Assoc Lab Anim Sci 46(1):20–22]
#ref-entry[Heller EJ (2013) Why you hear what you hear. Princeton University Press, Princeton, NJ]
#ref-entry[Holland J, Dabelsteen T, Pedersen SB, Paris AL (2001) Potential ranging cues contained within the energetic pauses of transmitted wren song. Bioacoustics 12(1):3–20]
#ref-entry[Jansen DA, Cant MA, Manser MB (2012) Segmental concatenation of individual signatures and context cues in banded mongoose (Mungos mungo) close calls. BMC Biol 10(1):97. https://doi.org/10.1186/1741-7007-10-97]
#ref-entry[Jensen KK, Larsen ON, Attenborough K (2008) Measurements and predictions of hooded crow (Corvus corone cornix) call propagation over open field habitats. J Acoust Soc Am 123(1):507–518]
#ref-entry[Klink KB, Dierker H, Beutelmann R et al (2010) Comodulation masking release determined in the mouse (Mus musculus) using a flanking-band paradigm. JARO 11:79–88. https://doi.org/10.1007/s10162-009-0186-7]
#ref-entry[Klump GM, Langemann U (1995) Comodulation masking release in a songbird. Hear Res 87(1):157–164. https://doi.org/10.1016/0378-5955(95)00087-K]
#ref-entry[Krokstad A, Svensson UP, Strøm S (2015) The early history of ray tracing in acoustics. In: Xiang N, Sessler G (eds) Acoustics, information, and communication. Modern acoustics and signal processing. Springer, Cham]
#ref-entry[Larom DL, Garstang M, Payne RR, Lindeque M (1997) The influence of surface atmospheric conditions on the range and area reached by animal vocalizations. J Exp Biol 200:421–431]
#ref-entry[Larsen ON (1995) Acoustic equipment and sound field calibration. In: Klump GM, Dooling RJ, Fay RR, Stebbins WC (eds) Methods in comparative psychoacoustics. Birkhäuser Verlag, Basel, pp 31–45]
#ref-entry[Larsen ON (2020) To shout or to whisper? Strategies for encoding public and private information in sound signals. In: Aubin T, Mathevon N (eds) Coding strategies in vertebrate acoustic communication, Animal signals and communication, vol 7. Springer Nature Switzerland AG, Cham, pp 11–44]
#ref-entry[Larsen ON, Dabelsteen T (1990) Directionality of blackbird vocalization. Implications for vocal communication. Ornis Scand 21:37–45]
#ref-entry[Larsen ON, Radford C (2018) Acoustic conditions affecting sound communication in air and underwater. In: Slabbekoorn H, Dooling RJ, Popper AN, Fay RR (eds) Effects of anthropogenic noise on animals. Springer handbook of acoustic research. Springer, New York, pp 109–144]
#ref-entry[Larsen ON, Wahlberg M (2017) Sound and sound sources. In: Brown CH, Riede T (eds) Comparative bioacoustics: an overview. Bentham Science Publishers, Sharjah, pp 3–62]
#ref-entry[Larsson C (2000) Weather effects on outdoor sound propagation. Int J Acoust Vib 5(1):33–36]
#ref-entry[Lipman EA, Grassi JR (1942) Comparative auditory sensitivity of man and dog. Amer J Psychol 55:84–89]
#ref-entry[Lohr B, Wright TF, Dooling RJ (2003) Detection and discrimination of natural calls in masking noise by birds: estimating the active space of a signal. Anim Behav 65:763–777]
#ref-entry[Lombard É (1911) Le signe de l’élévation de la voix. Annales des Maladies de L’Oreille et du Larynx XXXVII(2):101–109]
#ref-entry[Lovell SF, Lein MR (2004) Neighbor-stranger discrimination by song in a suboscine bird, the alder flycatcher, Empidonax alnorum. Behav Ecol 15(5):799–804]
#ref-entry[Marten K, Marler P (1977) Sound transmission and its significance for animal vocalization. I. Temperate habitats. Behav Ecol Sociobiol 2(3):271–290]
#ref-entry[Martínez-Sala R, Rubio C, García-Raffi LM, Sánchez-Pérez JV, Sánchez-Pérez EA, Llinares J (2006) Control of noise by trees arranged like sonic crystals. J Sound Vib 291:100–106]
#ref-entry[Mason MJ, Lin CC, Narins PM (2003) Sex differences in the middle ear of the bullfrog (Rana catesbeiana). Brain Behav Evol 61(2):91–101]
#ref-entry[Melendez KV, Feng AS (2010) Communication calls of little brown bats display individual-specific characteristics. J Acoust Soc Am 128:919–923]
#ref-entry[Michelsen A (1978) Sound reception in different environments. In: Ali MA (ed) Sensory ecology, NATO Adv Study Inst Ser, vol 18. Plenum Press, London, pp 345–373]
#ref-entry[Michelsen A (1992) Hearing and sound communication in small animals: evolutionary adaptations to the laws of physics. In: Webster DB, Fay RR, Popper AN (eds) The evolutionary biology of hearing. Springer-Verlag, New York, pp 61–77]
#ref-entry[Michelsen A, Larsen ON (1983) Strategies for acoustic communication in complex environments. In: Huber F, Markl H (eds) Neuroethology and behavioral physiology. Springer-Verlag, Berlin, pp 321–331]
#ref-entry[Miller EH, Williams J, Jamieson SE, Gilchrist HG, Mallory ML (2007) Allometry, bilateral asymmetry, and sexual differences in the vocal tract of common eiders Somateria mollissima and king eiders S. spectabilis. J Avian Biol 38:224–233]
#ref-entry[Mitani JC, Hasegawa T, Gros-Louis J, Marler P, Byrne R (1992) Dialects in wild chimpanzees? Am J Primatol 27:233–243. https://doi.org/10.1002/ajp.1350270402]
#ref-entry[Narins PM, Capranica RR (1976) Sexual differences in the auditory system of the tree frog Eleutherodactylus coqui. Science 192(4237):378–380]
#ref-entry[Narins PM, Capranica RR (1980) Neural adaptations for processing the two-note call of the Puerto Rican tree frog, Eleutherodactylus coqui. Brain Behav Evol 17:48–66]
#ref-entry[Nelson BS, Suthers RA (2004) Sound localization in a small passerine bird: discrimination of azimuth as a function of head orientation and sound frequency. J Exp Biol 207:4121–4133]
#ref-entry[O’Farrell MJ, Miller BW, Gannon WL (1999) Qualitative identification of free-flying bats using the Anabat detector. J Mammal 80(1):11–23]
#ref-entry[Ottemöller L, Evers LG (2008) Seismo-acoustic analysis of the Buncefield oil depot explosion in the UK, 2005 December 11. Geophys J Int 172(3):1123–1134]
#ref-entry[Price MA, Attenborough K, Heap NW (1988) Sound attenuation through trees: measurements and models. J Acoust Soc Am 84:1836–1844]
#ref-entry[Reby D, McComb K (2003) Anatomical constraints generate honesty: acoustic cues to age and weight in the roars of red deer stags. Anim Behav 65:519–530]
#ref-entry[Riede T, Fisher JH, Goller F (2010) Sexual dimorphism of the zebra finch syrinx indicates adaptation for high fundamental frequencies in males. PLoS One 5:e11368]
#ref-entry[Römer H (1998) The sensory ecology of acoustic communication in insects. In: Hoy RR, Popper AN, Fay RR (eds) Comparative hearing: insects. Springer handbook of auditory research. Springer-Verlag, New York, pp 63–96]
#ref-entry[Ross CD (2000) Outdoor sound propagation in the US Civil War. Appl Acoust 59:137–147]
#ref-entry[Russ J, Jones G, Mackie I, Racey P (2004) Interspecific responses to distress calls in bats (Chiroptera: Vespertilionidae): A function for convergence in call design? Anim Behav 67:1005–1014. https://doi.org/10.1016/j.anbehav.2003.09.003]
#ref-entry[Schmidt AKD, Römer H (2011) Solutions to the cocktail party problem in insects: selective filters, spatial release from masking and gain control in tropical crickets. PLoS One 6(12):e28593. https://doi.org/10.1371/journal.pone.0028593]
#ref-entry[Searby A, Jouventin P, Aubin T (2004) Acoustic recognition in macaroni penguins: an original signature system. Anim Behav 67:615–625]
#ref-entry[Stoeger-Horwath AS, Stoeger S, Schwammer HM, Kratochvil H (2007) Call repertoire of infant African elephants: first insights into the early vocal ontogeny. J Acoust Soc Am 121(6):3922–3931]
#ref-entry[Suthers RA (1994) Variable asymmetry and resonance in the avian vocal tract: a structural basis for individually distinct vocalizations. J Comp Physiol A 175:457–466]
#ref-entry[ter Hofstede HM, Ratcliffe JM (2016) Evolutionary escalation: the bat-moth arms race. J Exp Biol 219(11):1589–1602. https://doi.org/10.1242/jeb.086686]
#ref-entry[Thomas JA, Kuechle V (1982) Quantitative analysis of the underwater repertoire of the Weddell seal (Leptonychotes weddellii). J Acoust Soc Am 72:1730–1738]
#ref-entry[Trefry SA, Hik DS (2010) Variation in pika (Ochotona collaris, O. princeps) vocalizations within and between populations. Ecography 33:784–795]
#ref-entry[Van Staaden M, Römer H (1997) Sexual signalling in bladder grasshoppers: tactical design for maximizing calling range. J Exp Biol 200:2597–2608]
#ref-entry[Vannoni E, McEligott AG (2007) Individual acoustic variation in fallow deer (Dama dama) common and harsh groans: a source-filter theory perspective. Ethology 113:223–234]
#ref-entry[Wahlberg M, Larsen ON (2017) Propagation of sound. In: Brown CH, Riede T (eds) Comparative bioacoustics: an overview. Bentham Science Publishers, Sharjah, pp 63–121]
#ref-entry[Warfield D (1973) The study of hearing in animals. In: Gay W (ed) Methods of animal experimentation, IV. Academic Press, London, pp 43–143]
#ref-entry[West CD (1985) The relationship of the spiral turns of the cochlea and the length of the basilar membrane to the range of audible frequencies in ground dwelling mammals. J Acoust Soc Am 77:1091–1101]
#ref-entry[Wiley RH (2009) Signal transmission in natural environments. In: Squire LR (ed) Encyclopedia of neuroscience, vol 8. Academic Press, Oxford, pp 827–832]
#ref-entry[Wiley RH, Richards DG (1978) Physical constraints on acoustic communication in the atmosphere: Implications for the evolution of animal vocalizations. Behav Ecol Sociobiol 3:69–94]
#ref-entry[Wiley RH, Richards DG (1982) Adaptations for acoustic communication in birds: sound transmission and signal detection. In: Kroodsma DE, Miller EH, Quellet H (eds) Acoustic communication in birds. Academic Press, New York, pp 131–181]
#ref-entry[Wilkinson GS, Boughman JW (1998) Social calls coordinate foraging in greater spear-nosed bats. Anim Behav 55:337–350]
#ref-entry[Yorzinski JL, Patricelli GL (2009) Birds adjust acoustic directionality to beam their antipredator calls to predators and conspecifics. Proc R Soc B 277:923–932]

#block(above: 0.8em, below: 0.3em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 8.6pt, fill: luma(75))
  Open Access This chapter is licensed under the terms of the Creative Commons Attribution 4.0 International License (http://creativecommons.org/licenses/by/4.0/), which permits use, sharing, adaptation, distribution and reproduction in any medium or format, as long as you give appropriate credit to the original author(s) and the source, provide a link to the Creative Commons license and indicate if changes were made.
]
#imgfig("5.10", [(a) 声波通过孔径时衍射的示意图。波线由黑色箭头表示；波前由绿色线条表示。当来自远处公鸡的平面波击中墙壁时，开口中的每个点都充当一个源（由太阳标记）], "assets/figs/fig_5_10.png")
#imgfig("5.11", [预测的地面效应。(a) 发送器距地面4 m，接收器距地面1.5 m，水平间距50 m（未按比例）。直达波PD和反射波PG在R处叠加。(b) 对于波长同相的频率，叠加导致声级增强最多6 dB；对于在R处波长反相的频率，声级衰减最多20–30 dB。黑色曲线：该曲线表示需要加到几何衰减损失上的预测分贝值。地面被建模为草地-], "assets/figs/fig_5_11.png")
#v(0.4em)
#fnblock[G. Pavan 地球与环境科学系，帕维亚大学，帕维亚，意大利 电子邮箱：gianni.pavan\@unipv.it]
#fnblock[作者 2022 C. Erbe, J. A. Thomas (eds.), Exploring Animal Behavior Through Sound: Volume 1, https://doi.org/10.1007/978-3-030-97540-1\_5]
#fnblock[1 危害控制的SPRM示例。加拿大职业健康与安全中心，加拿大政府；https://www.ccohs.ca/oshanswers/hsprograms/hazard\_con trol.html；访问于2020年12月4日。]
#fnblock[2 交通噪声的SPRM示例。环境保护署，香港特别行政区政府 https://www.epd.gov.hk/ epd/noise\_education/young/eng\_young\_html/m3/m3. html；访问于2020年12月4日。]
#fnblock[次级波。次级波组合形成在三个连续时间点显示的新波前。波前看起来在孔径后方弯曲。(b) 声波经过有限障碍物时衍射的示意图]
#fnblock[掩蔽释放改善了灰树蛙的声学配偶识别。Anim Behav 75(5):1781–1791. https://doi.org/10.1016/j.anbehav.2007.10.032]
#fnblock[斑胸草雀的鸣管表明雄性对高基频的适应。PLoS One 5:e11368 Römer H (1998) 昆虫声通信的感官生态学]
#fnblock[通信。载于：Hoy RR, Popper AN, Fay RR]
#fnblock[大气中的声通信：]
#fnblock[本章中的图片或其他第三方材料均包含在本章的Creative Commons许可范围内，除非在材料署名行中另有说明。如果材料未包含在本章的Creative Commons许可范围内，且您的预期使用未获得法定法规许可或超出许可使用范围，您需要直接向版权持有人获得许可。]