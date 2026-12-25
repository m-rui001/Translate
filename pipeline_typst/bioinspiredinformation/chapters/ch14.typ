#import "../template.typ": *

#h1([第 14 章　脉冲耦合振荡器系综模拟箱水母伞缘神经系统的模式识别])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Jan Bielecki、Tom Birkoben、Maximiliane Noll、Jan-Freiberg、Peer Wulff、Heinrich Terlau、Hermann Kohlstedt]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　迅速扩展的仿生学领域模仿了经过进化时间提炼出来的生物学原理，以解决技术、医学和材料科学中的问题。生物模型神经电路中的信息处理可以为未来高效计算系统提供指导，例如，低功耗伴随着出色的模式识别能力。在这里，我们将箱形水母 Tripedalia Cytophora 的神经系统中的视觉信息处理视为模式识别硬件的模板，以操作自引导机器人车辆或自动驾驶助手。基于可编程单结晶体管 (PUT) 的耦合弛豫型振荡器的 LTspice XVII 模拟能够模拟 T.cystophora 中枢神经系统的基本视觉功能。讨论了这种模拟在实际硬件电路中的转移，包括可能的限制。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　生物模型系统 · 箱水母 · 弛豫型振荡器 · 脉冲耦合振荡器 · LTspice XVII 仿真
]

#blist(([神经模式],
  [中央模式发生器],
  [自动模式识别],
  [神经回路],
  [振荡器],
  [神经工程],
  [神经接口技术及应用],))

#h2([1　简介])

研究生物模型系统是为了了解独特的生物过程和机制。沿着这些思路，对各种物种进行了研究，因为人们相信，在模型生物体中进行的探索将有助于深入了解包括人类在内的其他生物体的工作原理。已被广泛研究的众所周知的例子有小鼠、大鼠、斑马鱼、果蝇、果蝇和线虫秀丽隐杆线虫\[1, 2, 3, 4\]。尽管细节上存在巨大差异，但人们相信最基本的发育机制在所有动物中都有重现，并且是从最早的动物祖先进化而来的。因此，阐明一种动物的发育过程对于理解另一种动物的发育通常很重要\[5\]。尽管模型系统对于生物学比较研究具有重要意义，但它们也可能为仿生工程领域提供新颖的指导方针。其目标是从功率效率和灵敏度的角度提取进化形成的基本生物机制，并将其转化为技术。相对简单的囊泡毛虫神经系统中的视觉信息处理为逆向工程模式识别电子硬件提供了独特的机会，从而避免了处理计算机运行模式识别软件的需要。快速响应的模式识别硬件可以支持自引导机器人车辆或自动驾驶助手。在这里，我们考虑箱型水母的视觉系统，并在包含一组耦合张弛型振荡器的电子电路中实现其光通信原理\[6, 7\]。在第一阶段，我们通过 LTSpice XVII \[8\] 模拟电路。在目前的理论研究中，具有固定拓扑的耦合弛豫型振荡器启用了用于协调游泳、悬停和转弯的基本箱形水母运动效应器激活\[9\]。

#h2([2　箱形水母：解剖学、动态和行为])

箱形水母 Tripedalia Cytophora 正在成为基本视觉信息处理的新模型系统。 T. Cystophora 视觉系统和神经系统的照片如图 1 所示\[10\]。 T. Cystophora 模型系统之所以有吸引力，是因为其像脊椎动物一样的相机型眼睛 \[11, 12\]、多种不同的视觉行为 \[13, 14, 15, 16\] 以及由大约 1000-1500 个处理神经元组成的实验上易于处理的中枢神经系统 \[17, 18\]。

#figimg("1", [Tripedalia Cystophora 的视觉系统和神经系统。 a 红树林栖息箱形水母 Tripedalia Cystophora 的成年标本的钟形直径约为 10 毫米。 b、c 眼脑复合体（rhopalia）各有 6 只眼睛（四种形态不同类型）和处理神经回路。四个罗帕利亚由一根灵活的茎悬挂在钟的两侧，并由远端的水晶压下。传递运动信号的表皮柄神经位于柄的内侧。环绕的环神经实现了视网膜间的通讯（a）。 PE：凹坑眼，SE：狭缝眼，ULE：上晶状体眼，LLE：下晶状体眼。], "/figures/ch14_fig01.png", width: 81.1%)

囊水母和一般箱形水母的视觉系统由四种不同类型的 24 只眼睛组成。其中八个是像脊椎动物一样的相机型镜片眼睛，配有具有渐变折射率的“马蒂森比率”镜片、具有基于视蛋白的光感受器的视网膜以及适应定向视觉的颜料屏幕\[12, 19, 20\]。眼睛分布在称为 rhopalia 的四个感觉结构上（见图 1b 和 c），每个感觉结构都有两只晶状体眼睛和四只“小”眼睛 \[12, 20\]。 rhopalium还携带用于处理从眼睛收集的视觉信息的处理神经元电路。水母通过一根包含传出表皮运动神经的柔性柄悬挂在动物的两侧，并通过环绕水母钟的环形神经相互连接（图1a）\[21\]。据认为，环神经参与眼间通讯，并且至少在某种程度上协调钟的收缩\[22\]。远端的半水硫酸钙晶体 \[23\] 确保了 rhopalium 的恒定垂直方向，从而确保晶状体眼睛的恒定视野 \[15, 24\]。晶状体眼睛被认为是调节特定视觉行为的特殊用途眼睛。上部晶状体的眼睛被引出水面并进入斯内尔的窗口。斯涅尔窗是一种由空气和水之间的折射率差异产生的物理现象，它在视觉上将水面上 180$""^compose$ 半球压缩成大约 97$""^compose$ 水下圆锥体。略低于 100$""^compose$ 的视野与上镜片眼睛与斯内尔窗口完美匹配\[12\]。通过调整视野的方向和角度以适应从斯涅耳窗接收到的视觉信息，上晶状体眼睛可以将红树林树冠和开阔天空之间的对比线检测为黑暗背景上的亮线\[24\]。因此，T.cystophora 可以利用陆地线索进行长距离导航\[15\]。潮汐流不断造成将 T. Cystophora 卷入红树林溪泻湖中部并随后进入公海的风险。离开主要栖息地对这种动物来说将是致命的，因为T.cystophora在阳光穿过红树林树叶和支柱根之间产生的光轴中觅食\[16\]，那里有丰富的照相桡足类猎物。因此，如果动物发现自己在开阔的天空下，它会迅速转身并游回树冠下\[15\]。下部镜片的眼睛被引导至水中 60$""^compose$ 并以大约 170$""^compose$ 的视野扫描水下环境中是否存在潜在危险的物体 \[12, 13\]。研究表明，下晶状体眼睛优先于上晶状体眼睛，表明水下输入比水上输入更重要\[25\]。从直觉上看，这是一个明智的优先顺序，因为与红树林支柱根部的碰撞会对脆弱的箱形水母钟造成致命伤害。如前所述，rhopalia 通过环神经相互连接，动物的整体行为是由于 rhopalia 之间的协调而产生的，优先考虑 rhopalia 检测视觉环境的变化 \[26, 27, 28\]。

当T. Cystophora遇到水下障碍物时，它会进行4-5次快速钟形收缩，转动120-180$""^compose$并游走（图2）\[13\]。这种独特的视觉行为由下晶状体眼睛调节，并且基于真实的空间视觉。动物对不同对比度的障碍物表现出分级回避反应，较高的对比度产生更大的反应——大概是水下距离的固有衡量标准\[14\]。在树冠下，T. Cystophora 探索红树林栖息地，在光轴中寻找觅食机会（图 2a）。当动物遇到水下物体时，它会通过该物体与周围水域的对比度来估计距离。当对比度超过响应阈值时（图2b），将启动避障行为，如前所述，该行为包括4-5次快速钟收缩和天盖的方向控制（图2c）。帆膜是箱形水母钟状开口的膜状收缩物，可以不对称地收缩，以形成由钟状收缩产生的水流的定向控制喷射推进力\[26\]。这使得动物能够在 2-3 个钟形收缩内转动 180°$""^compose$。钟形收缩电机输出信号是由位于柄基部的rhopalium上的振荡细胞或起搏器细胞产生的\[18, 29\]。起搏细胞从未被明确识别，但被认为是文献中描述的“巨型神经元”\[17, 18\]。无论位于矢神经系统 (RNS) 的哪个位置，起搏细胞都会产生游泳起搏信号，以 1:1 的方式收缩箱形水母钟。固有起搏器细胞频率为 3-4 Hz，通过神经肽能介导 \[30\] 抑制至约 0.5-1 Hz。后者对应于在红树林栖息地悠闲地游泳和觅食。从完全展开的铃声到完全展开的铃声的一次铃声收缩的持续时间约为 250 毫秒，对应于 4 Hz 的绝对生理相关最大值。通常，即使在避障事件中，动物也会表现出小于 3 Hz 的游泳收缩。

#figimg("2", [避障行为。在红树林栖息地航行的三足足必须避免与水下物体碰撞，以防止损坏脆弱的钟。 b 当箱形水母遇到距离足够近、足以构成直接危险的障碍物时，动物会启动避障行为。 c 避障行为包括 4-5 次快速钟形收缩、转向 120-180$""^compose$ 并游离障碍物], "/figures/ch14_fig02.svg", width: 95.3%)

游泳起搏器信号可以通过抽吸电极（细胞外电生理学）从传出表皮柄神经（图 3）记录。起搏器信号是 45 ms 信号，其轮廓很容易从常规动作电位中辨别出来（图 3d）。由于游泳收缩是 T. Cystophora 唯一的运动方式，因此起搏器信号表征了整个动物的行为。当向下晶状体眼睛呈现开灯和关灯刺激时，这种相关性很突出。如果将 rhopalium 放在黑暗中几分钟，起搏器信号频率将稳定在 0.5-1 Hz 左右。如果随后下晶状体眼睛受到光刺激，起搏器信号频率将突然降低，有时甚至完全停止。相反，对光适应的下晶状体眼睛的关灯刺激将导致起搏器信号频率突然增加。开灯响应是持久的（分钟级），而关灯响应是瞬态的，持续约 10 秒 \[25\]。起搏器信号响应与T.cystophora的觅食行为直接相关。当箱形水母进入趋光桡足类猎物丰富的光井（灯亮）时，动物将停止游泳并开始用伸出的触手被动下沉捕鱼。如果 T. Cystophora 无意中游出光轴（灯关闭），它将执行多次高频游钟收缩、转动并尝试重新定位光轴 \[16\]。

#figimg("3", [起搏器信号可预测三足足的行为。 a 为了记录运动神经元输出信号（起搏器信号），在距铃的距离约 2/3 处横切茎。 b 本节显示了两个位于内侧的表皮柄神经 (EN)，可以在其中连接细胞外电生理抽吸电极。 c 电极就位后，可以对下晶状体眼 (LLE) 进行视觉刺激，并记录响应的起搏器活动。 d 从 EN（红色箭头）记录的内在起搏器信号活动。起搏器信号的持续时间（45 毫秒）比正常动作电位明显更长。 ULE：上晶状体眼睛。], "/figures/ch14_fig03.svg", width: 95.3%)

进入眼睛晶状体的光线首先被晶状体折射并聚焦到视网膜上。眼睛上下晶状体的晶状体质量非常高，能够在视网膜上产生高空间分辨率的图像。然而，晶状体眼睛的视网膜移动得比晶状体焦平面更靠近晶状体。这种严重的焦点不足被认为会消除精细的图像细节，以避免处理电路过载。在焦点不足的情况下，感光器的感受野为 15–20$""^compose$，具体取决于它们在视网膜中的位置 \[12\]。上、下晶状体眼睛分别包含 400 个和 600 个锥状感光器。光敏感性是通过 c 型视蛋白 (cnidops)、cAMP 和使感光膜超极化的视蛋白 Gs 途径实现的 \[31, 32\]。光感受器通过内陷的化学突触相互连接\[33\]，并且由于盒水母视网膜是外翻的，因此直接在假定的二阶神经元上进行连接。外翻的视网膜意味着光线直接照射到外部感光信号，并且动物没有像脊椎动物眼睛那样的盲点，其中传入视神经离开视网膜（视盘）。

RNS 的组织结构尚不清楚。然而，由晶状体眼睛检测到的视觉信息在假定的二阶神经元中进行处理，随后应用于调节游泳起搏器信号频率。游泳起搏器细胞群是处理感觉信息的中央汇聚和翻译中心。视觉输入反过来调节起搏器细胞簇的活动，并在这里转化为控制箱形水母钟的运动效应器的运动信号。游泳铃收缩是箱形水母运动的唯一方式，因此游泳起搏器信号可以用作动物行为的指示。如前所述，优点是我们不需要检查整个动物来确定对给定视觉刺激的行为反应\[25, 34\]。

脊椎动物光感受器通过 c 型视蛋白和 G 蛋白 cGMP 转导级联发出信号 \[35\]，从而光感受器响应光刺激而超极化 \[36\]。在哺乳动物视网膜中，双极细胞选择性地响应感光器活动。在黑暗中，视锥细胞不断释放谷氨酸，使双极细胞膜保持超极化，但在光照下，感光细胞膜的超极化会减少谷氨酸的释放，从而诱导双极细胞膜去极化。相反，关闭双极细胞在光照条件下保持超极化，并响应光照关闭事件而去极化。视网膜神经节细胞随后整合来自多个双极细胞的神经元信息，以产生与接收到的信息相对应的放电率。神经节细胞具有圆形感受野，具有专门的中心和拮抗的周围区域（例如ON-中心-OFF-周围）。根据神经节细胞的类型，放电率由中心或周围区域的光照射来调节。中心神经节细胞在昏暗的照明下具有较低的放电率，并且响应于其感受野中心的光刺激而迅速增加放电。相反，偏离中心的神经节细胞在光照条件下以低速率放电，并通过对其感受野中心的光照刺激快速增加放电率\[36\]。相应类别的双极细胞和神经节细胞具有兴奋性连接，因此中心双极细胞去极化会增加中心神经节细胞放电率。对于偏心双极和偏心神经节细胞连接也是如此。哺乳动物类别之间存在物种差异，但双极细胞通常会整合来自多个光敏感感光器的视觉信息，并且与神经节细胞类似，具有对抗性的中心-环绕感受野组织\[36\]。

神经节细胞的放电率提供了对照射中心和周围区域的光强度差异的测量。因此，关于强度的微小差异和神经节细胞感受野的中心-周围组织的信息被设计为主要报告对比线而不是绝对强度\[36\]。适应最佳扫描适当环境和模式识别的视网膜是整个动物界视觉系统的固有功能\[36, 37\]。与指导我们所有视觉行为的人类通用眼睛不同，箱形水母具有特殊用途的眼睛，可以扫描视野以获取特定的视觉信息（参见匹配的过滤器）\[37\]。基于多个特殊用途眼睛的视觉策略可能看起来能量昂贵，但需要中枢神经系统中的计算电路少得多。根据免疫组织化学染色，估计 T. Cystophora 有大约 1000 个神经元可用于处理来自 rhopalium 上所有六只眼睛的视觉信息并调节多种视觉行为 \[17\]。因此，推测视网膜神经系统（RNS）是高度分隔的，这表明服务于一只特定眼睛的实际神经元网络要小得多\[24, 30\]。为了转移到电子设备中，起搏器可以被视为具有特定固有频率的振荡器，该频率由视觉输入调制。对于三足藻来说，在下眼晶状体中安装这种类型的匹配滤光器将是有利的，以扫描视网膜中的对比线，这意味着即将到来的水下障碍物。这可以启动规避动作并引导动物避免碰撞。目前，我们对避障行为所涉及的细胞机制知之甚少，但从之前的工作中，我们可以了解如何在箱型水母视觉系统中完成障碍物检测（或模式识别）以及如何生成运动信号。在囊泡毛虫的外翻视网膜中，光感受器直接连接在二级神经元上，其功能可能类似于人类视网膜中的双极细胞。二阶神经元可以将超极化光感受器信号转化为向起搏细胞发出的开中心和离中心兴奋信号。在 T.cystophora RNS 柄区域近端部分中发现了三组巨大的神经元，可能是起搏细胞簇。每组都对特定神经肽具有阳性免疫反应性 (ir+) \[18\]。由于已经在三个不同的起搏器簇中发现了三种特定神经肽的ir+，并且可以从传出表皮柄神经记录游泳起搏器信号（图3d）（图3c），所以很有吸引力的是，两个从属起搏器细胞簇汇聚成一个末端起搏器细胞簇，为效应器产生运动信号。此外，理所当然的是，由于感光细胞的一般形态以及从晶状体眼睛到假定的起搏细胞簇的距离，两种细胞类型之间至少存在一层中间神经元。这再次支持了双极细胞组织类比的假设。假设 rhopalium 中有两个主要控制单元；在上下晶状体眼睛中，每只眼睛的二级神经元可以汇聚成一个巨大的神经元/起搏细胞簇（子簇），类似于哺乳动物的视网膜神经节细胞。这些子簇将汇聚到末端起搏器细胞簇上，该细胞簇将整合来自整个 RNS 的信号并产生表皮柄神经的适当的行为调节运动信号。来自两个晶状体眼睛的信号汇聚和终端簇中两个潜在簇输出的偏差超出了本章的范围，但有证据表明来自下晶状体眼睛的感觉输入优先于 rhopalium 上的其他眼睛 \[25\]。理论上，这种偏差可以在子簇-末端簇连接处整合。

在这里，我们将考虑下晶状体眼睛对避障行为的调节。据推测，这可能基于视网膜中的模式识别和起搏细胞簇中的振荡器频率同步。将下晶状体眼的光感受器、二阶神经元和 T.cystophora 中相应的起搏细胞簇视为与哺乳动物视网膜的光感受器、双极细胞和神经节细胞类似的三层矩阵。

矩阵 I 级：光感受器

箱形水母下晶状体眼的视网膜由大约 600 个感光器组成，每个感光器的接收角约为 20$""^compose$ \[12\]。如前所述，具有 c 型视蛋白的光感受器响应光刺激而超极化，并且推测箱形水母也是如此 \[31, 32\]。光响应意味着光感受器仅记录光强度的变化，而恒定的光会导致适应和图像褪色或失明\[38\]。无论视蛋白类型如何，适应都会发生在整个后生动物的光感受器中，并且动物必须制定适当的策略来抵消适应。在哺乳动物中，动眼神经产生的注视眼球运动不断刷新视网膜图像，以避免不动性失明\[39\]。箱形水母利用钟形收缩作为注视眼球运动，可以通过这种方式检测视野中静止的物体\[24\]。

矩阵级别 II：二阶神经元

光感受器直接连接在 T.cystophora 外翻视网膜的二级神经元上。与双极细胞类似，偏离中心的二阶神经元可能通过保持去极化状态来响应去极化光感受器（光关闭），并响应超极化光感受器（光开启）而超极化。相反，ON中心二阶神经元响应超极化光感受器（光打开）而去极化，并随着去极化光感受器（光关闭）而超极化\[36\]。简而言之，ON中心的二阶神经元响应于光的开启而发出信号，OFF中心的神经元响应于光的关闭而发出信号。应用于矩阵时，当合适的视觉刺激（光或暗）施加到它们各自的视野（接受角）时，我们现在将激活一系列二阶神经元。当二阶神经元中的“预编程”视觉图像填充下眼晶状体的视野时，所有二阶神经元可能会同时去极化。因此，如果 T.cystophora 遇到速度限制标志（图 4），图像将与中心和中心外二阶神经元的矩阵相吻合，并且完全兴奋信号将被转发到相应的中心和中心外子簇起搏细胞。模式检测的一个重要方面是，由于光感受器本质上是二元的（无论是否响应刺激），响应阈值很重要。如果阈值太低，太多冗余信息将被转发到处理电路；如果阈值太高，则可能会丢失重要信息。图 4c 显示了在杂乱的视觉环境（圆圈内的数字）中检测限速标志的足够灵敏度的阈值。 T.cystophora 对速度限制标志的响应是近似值，因为它们的光感受器对红光没有响应，但在 CCD 或 CMOS 单色传感器中不会遇到这个问题。

基质三级：起搏细胞

假设，与哺乳动物视网膜中的双极细胞和神经节细胞连接相似，几个二阶神经元聚集在亚簇起搏细胞上。这种神经元回路结构似乎是合乎逻辑的，因为神经毡中的神经元比起搏细胞多得多。这种形态表明一个矩阵，即中心二阶神经元会聚在一个中心亚簇起搏细胞上。同样，偏离中心的二阶神经元会聚在偏离中心的子簇起搏细胞上。中心和中心外的二阶神经元分别与中心和中心外的亚簇起搏细胞形成兴奋性突触。这导致亚簇起搏细胞（振荡器）响应二阶神经元的兴奋性突触前电位而高频放电\[36\]。按照这一推理，当识别出预先编码的模式时，例如水下 60 km/h 的限速标志（图 4），所有子簇起搏器细胞同步高频放电，终端起搏器细胞启动避障运动信号。在我们的自动驾驶助手类比中，潜在车辆的速度将减慢（或加速）至 60 公里/小时。

#figimg("4", [代表Tripadalia Cystophora 视网膜感知的图像质量。限速标志 60 公里/小时。 b 与 (a) 单色（单视蛋白）中的图像相同，并针对 T.cystophora 下晶状体眼睛中大约 600 像素/光感受器的分辨率进行了调整。 c 与 (b) 中的图像相同，但调整了响应阈值], "/figures/ch14_fig04.svg", width: 95.3%)

#h2([3　由一组脉冲耦合振荡器设计的箱形水母])

如前所述，箱形水母的视觉系统和矢神经系统（RNS）可以被视为与脊椎动物视网膜耦合的执行器。 RNS 中的视觉信息处理水平与人类视网膜在模式识别、对比线检测和对比度估计方面的预处理水平相当。不同之处在于，人类视网膜信息被发送到大脑中的高级处理中心以驱动行为动作，而箱形水母的运动效应器信号是直接在 RNS 内产生的。在目前的工作中，我们对所描述的模式识别和振荡器同步进行建模，以实现避障行为所需的终端起搏器集群输出。为了简化，我们使用了最简单的模式：一个白色像素，一个黑色像素。每个像素的光强度由感觉振荡器监测，当满足内部标准时，该振荡器会增加发射频率。在我们的实验中，两个像素的图案可以以四种方式变化：开-关、开-开、关-开、关-关。通过使用一个中心和一个偏心感觉振荡器（子簇起搏器细胞等效物）来监测所呈现的模式，同时满足两个振荡器标准的模式将是开-关组合。在图 5 中，该功能以抽象视图的形式进行描述，该抽象视图包括用于刺激 1（ON 振荡器）和刺激 2（OFF 振荡器）的两个相互作用的输入振荡器。这些振荡器耦合并连接到“同步”振荡器单元（终端集群起搏器单元等效）。当两个感觉振荡器同时识别出开关模式时，振荡器同相发射并产生增加的信号幅度。同步振荡器通过开始发射并产生启动避障行为所需的电机信号来响应增加的幅度。当振荡器解耦时，观察不到振幅增加，并且同步振荡器保持沉默。下面讨论该过程的技术实现。

#figimg("5", [模拟 T. Cystophora 视觉信息处理的抽象功能图。两个输入振荡器响应光电二极管（传感器输入）上的光强度。当两个输入振荡器响应适当的视觉刺激而被激活时，同步振荡器启动 2 Hz 尖峰的激活序列。另见图 10], "/figures/ch14_fig05.svg", width: 95.3%)

该感觉振荡实验证明了视网膜神经系统可以通过利用互连的感觉调制亚簇起搏细胞来完成模式识别并做出回避动作的反应。末端簇起搏细胞放电活动依次由子簇起搏细胞的同步活动（从而信号幅度）调节。为了部分模仿电子硬件中箱形水母神经元网络的复杂功能，LTspice XVII（线性技术）应用并模拟了一组弛豫型振荡器。弛豫型振荡器表现出神经元的漏积分和激发（LIF）机制，因此被应用于电子模拟基本神经元功能\[40\]。

#figimg("6", [张弛型振荡器的机械式 (a) 和电子式 (b)], "/figures/ch14_fig06.svg", width: 95.3%)

为了解释这种振荡器的基本功能，图 6a 和 b 分别描绘了张弛型振荡器的机械版本和电气版本。机械模型（图 6a）基于一个跷跷板，其中一个机翼（左）上有一个质量，右翼上有一个永久电荷（这里是水）。如果右侧容器中的质量变得大于左侧容器中的质量，跷跷板会突然渗水，水容器会变空。跷跷板返回到原来的位置，并且该过程以自我维持的方式再次重复。电子版本（图6b）由恒压源$V_0$、电阻器R、电容器C和辉光放电灯组成。电流 I 通过电阻对电容器充电。如果达到辉光灯的阈值电压，灯就会对电容器放电，并伴有短暂的可见光火花，整个过程再次开始\[41\]。脉冲的周期由电阻器、电容器和灯的阈值电压设置。与神经元的泄漏积分和放电 (LIF) 模型的相似性是显而易见的。在这项工作中，应用了基于半导体的弛豫型范德波尔振荡器（可编程单结晶体管）\[42\]。可编程单结晶体管 (PUT) 2N6027 用作电气开关 \[43\]。 PUT 是由无源器件组成的小型电路的一部分。基本电路如图 7a 所示。 PUT 的三个端子是栅极 G、阴极 C 和阳极 A。在电源电压 V 恒定的情况下，电流流过 R1。该电流对电容器 C1 充电，并且 PUT 阳极的电压增加。如果达到 PUT 的阈值电压，PUT 将切换到导通状态。因此，电容器通过从阳极流向阴极的电流而放电。在电阻器 R4 处，可以以电压尖峰的形式测量这种放电。如果从阳极到阴极的电压足够高，则电流可以流动。阈值电压取决于由电阻器R2和R3组成的分压器，因此可以调节。振荡器的尖峰频率根据其电路参数而变化。时间常数 $tau = R_1 * C_1$ 以及分压器 R2 和 R3 定义了振荡器的脉冲频率 $f_(o s c)$。图7b定性地描绘了阳极端子$V_A$和阴极端子$V_C$处的电压迹线。将三个基于 PUT 的振荡器耦合起来，模拟箱形水母视觉系统的基本机制。

#figimg("7", [弛豫型范德波尔振荡器的电路（a）和相应的电压曲线（b）。 $V_A$显示了电容C1的充电曲线以及达到PUT阈值电压时的瞬间放电曲线。电压 $V_C$ 显示 PUT 阴极电容器的放电尖峰], "/figures/ch14_fig07.svg", width: 95.3%)

作为振荡器之间的耦合机制，使用门到门耦合（图8）。当未达到 PUT 的阈值电压时，栅极电压保持恒定。当 PUT 开关时，电流会流动，并且电压会以阴极反向电压尖峰的形式短暂击穿。耦合中的电容器用于滤除低频，尤其是电压的直流部分。在尖峰时刻，电容器相当于短路，有电流流过。这意味着分压器改变其值，并且第二个振荡器也更有可能启动。因此，两个振荡器是脉冲耦合的\[44, 45, 46, 47\]。如果两个振荡器之间的频率差足够小，就会发生同步。同步只能通过频率彼此足够相似的振荡器来实现。如果差异太大，即使具有强耦合，也不会发生同步。在这项工作中，如图 5 所示的耦合振荡器方案已转移到电子电路设计并在第一级中由 LTspice XVII 进行相应的模拟 \[8\]。模式识别功能使用三个振荡器并持续两个阶段。视觉刺激被编码在电压 V1 和 V2 中。高电压相当于ON模式，0V电压相当于OFF模式。两个电压源的选择方式应使两个二进制输入（OFF-OFF、OFF-ON、ON-OFF、ON-ON）的所有可能组合随时间发生（图 9）。

#figimg("8", [两个耦合弛豫型范德波尔振荡器的电路。两个振荡器通过 RC 电路耦合。电容器用作振荡器之间的直流去耦。一个振荡器的触发会导致另一个振荡器的相移，并且在耦合电阻有限的情况下可能会导致同步], "/figures/ch14_fig08.svg", width: 70.5%)

#figimg("9", [完整设置的电路。 ON 和 OFF 振荡器位于左侧，接收来自 V1 和 V2 的输入。耦合元件就位并且正确的输入模式可以发生同步，并且右侧的同步振荡器开始尖峰。选择值：$R 1 = 1 med M Omega$、$R 2 = 750 med k Omega$、$R 3 = R 7 = R 17 = 100 med k Omega$、$R 4 = R 10 = R 18 = 200 med k Omega$、$R 5 = R 8 = R 12 = R 13 = 1 med k Omega$、$R 6 = 420 med k Omega$、$R 9 = 1.6 med M Omega$、$R 11 = 2 med M Omega$、$R 14 = R 16 = 10 med k Omega$、$R 15 = 9 med M Omega$, $C 1 = C 2 = C 5 = 0.1 med mu F$, $C 3 = C 4 = 1 med mu F$, $V 3 = V 4 = V 5 = 10 med V$], "/figures/ch14_fig09.svg", width: 95.3%)

对于两个振荡器的充电电阻 R2 和 R6，选择值 $750 med k Omega$ 和 $420 med k Omega$)，如果没有来自 V1 和 V2 的正确激励，就不会发生同步。 2N7002 是 n MOSFET，用作压控开关。如果 V1 或 V2 施加正电压，则相应的 n-MOSFET 开关并且电流可以流过器件。受 V1 影响的振荡器称为 ON 振荡器。如果向 n-MOSFET 施加正电压，它就会切换，并且第二个电阻器会并联到充电电阻器。总充电电阻的新值可以通过 $R_(g e s) = R_1 * R_2 \/ R_1 + R_2$ 计算。第二个电阻的选择方式是使总电阻 $R_(g e s)$ 几乎等于 OFF 振荡器的充电电阻。因此，在刺激的时刻，两个振荡器的同步成为可能。第二个振荡器称为 OFF 振荡器，因为只有在没有 V2 激励的情况下才可能实现同步。当 V2 施加正电压作为激励时，n-MOSFET 切换到导通状态，此时电阻器与电容器并联。这会导致流经电阻器的漏电流以及到达电容器的电流减少。因此，电容器的充电过程比以前需要更长的时间，并且振荡器的频率下降。该下降如此之高，以至于两个振荡器之间不可能再次同步。阴极产生的电压尖峰是第二级的输入。第二级仅由一个振荡器组成：仅当第一级的振荡器同步触发时，它才会出现尖峰。两个光耦合器 (PC817A) 用作电压相关开关，同样实现与输入电路的潜在去耦。两个光耦合器均与其中一个 PUT 的阴极连接。因此，振荡器产生的电压尖峰是光耦合器的输入。仅当两个光耦合器同时打开时，电流才会对同步振荡器的电容器充电。因此，只有当光耦合器同时从其输入振荡器接收到电压尖峰时，同步振荡器才会产生尖峰——这相当于输入振荡器的同步。

#figimg("10", [前两个面板显示输入随时间的变化（图 9 中的 V1 和 V2）。图 3 显示了 ON 和 OFF 振荡器的频率与输入激励的关系。图 4 显示了同步振荡器的尖峰行为，该同步振荡器仅在出现正确的输入模式时出现尖峰，并引起 ON 和 OFF 振荡器的同步], "/figures/ch14_fig10.svg", width: 95.3%)

#h2([4　结论])

生物模型系统为开发新颖的计算架构提供了有吸引力的指导，这些架构可以通过同样低的功耗表现出增强的模式识别能力。在这项工作中，我们演示了两个输入振荡器和一个同步振荡器如何模拟 T.cystophora rhopalial 神经系统中的基础视觉信息处理。仅当两个输入振荡器实现正确的输入模式并随后启动激活序列（2 Hz 尖峰信号）时，同步振荡器才会触发（图 10）。这不仅验证了箱形水母神经系统中的模式识别功能可以通过顺序连接的振荡器来实现，而且还验证了该功能可以逆向工程到硬件电子设备中。目前的工作考虑了一种非常简陋的模式，只有两个像素，但通过一些工程工作，可以扩展硬件组件以支持盒状水母视网膜传感器中的大约 600 个像素。这将能够从复杂的视觉环境中提取特定的视觉信息（例如速度限制）（图 4）。然后，并行插入的每个可能的速度限制的模式识别滤波器将立即报告允许的特定速度，因为只有识别准确视觉提示的同步振荡器才会启动激活序列。随后，自动驾驶车辆将能够使用硬件单元保持正确的速度，而不是占用车载计算机的处理能力。 T.cystophora 模型系统中集成了一种优先机制，有利于最当前危险的感官信息。特殊用途的镜片眼睛，上下镜片眼睛，各自具有模式识别功能，但针对的视觉输入却截然不同。上部晶状体的眼睛指向水柱之外，并关注在视野外围保持红树林树冠和开阔天空之间的对比线，这表明动物在栖息地内筑巢\[15\]。下晶状体眼睛负责指导避障行为，并负责与可能损坏动物脆弱的钟的水下障碍物保持安全距离\[13\]。与障碍物的碰撞会带来更大的危险，并且与调整动物相对于栖息地的位置相比，避免碰撞更加需要时间。因此，与上透镜眼相比，下透镜眼具有优先权\[25\]，这是合乎逻辑的。通过添加具有压倒性权限的模式识别过滤器，例如当行人或接近的车辆出现时，我们的硬件模型将内置安全措施，以应对明显且当前的危险——如果监控超驰滤波器的同步振荡器将启动激活序列，则无论速度限制同步振荡器的输入如何，车辆都可能突然停止。 T. Cystophora 神经元网络将子簇起搏细胞的偏差整合到终端簇起搏细胞中，但对于技术建模，我们需要另一层同步振荡器来完成决策功能（图 11）。

#figimg("11", [T. Cystophora 神经系统包含一种固有的终端起搏器超控机制，以避免立即发生危险。为了转移到电子电路中，必须添加额外的决策振荡器电平来完成这种固有的超驰功能。在该图中，“视觉刺激”代表光感受器层和二阶神经元层。输入层包括子簇起搏器细胞，它们通过高频发射响应适当的视觉输入。同步振荡器依次产生 2 Hz 激活序列，以响应来自同步振荡器的对齐尖峰。这里，如果 Sync1 和 Sync2 同时激活，Sync2 具有优先权，并且附加的决策振荡电路将评估此偏差并产生适合 Sync2 的激活序列], "/figures/ch14_fig11.svg", width: 95.3%)

#h2([参考文献])

#reflist(([Hales, K.G., Korey, C.A., Larracuente, A.M., Roberts, D.M.: Genetics on the fly: a primer on the drosophila model system. Genetics 201(3), 815–842 (2015)],
  [Phifer-Rixey, M., Nachman, M.W.: Insights into mammalian biology from the wild house mouse Mus musculus. ELife 4(April), e05959 (2015)],
  [Meyers, Jason R.: Zebrafish: Development of a vertebrate model organism: zebrafish: development of a vertebrate model organism. In: Current Protocols Essential Laboratory Techniques, vol. 16, no. 1, p. e19 (2018)],
  [Rankin, C.H., Beck, C.D.O., Chiba, C.M.: Caenorhabditis elegans: a new model system for the study of learning and memory. Behav. Brain Res. 37(1), 89–92 (1990)],
  [Blair Hedges, S.: The origin and evolution of model organisms. Nat. Rev. Genet. 3, 838–849 (2002)],
  [Pikovsky, A., Rosenblum, M., Kurths, J.: Synchronization: A Universal Concept in Nonlinear Sciences. Cambridge Nonlinear Science Series 12. Cambridge University Press, New York (2003)],
  [Strogatz, S.H.: Nonlinear Dynamics and Chaos: With Applications to Physics, Biology, Chemistry, and Engineering, 2nd edn. Westview Press, A Member of the Perseus Books Group, Boulder, CO (2015)],
  [Brocard, G.: The LTSpice XVII Simulator: Commands and Applications: Manual, Methods and Applications, 1st edn. Würth Elektronik. Künzelsau: Swiridoff Verlag (2021)],
  [Low, L.A., Reinhall, P.G., Storti, D.W., Goldman, E.B.: Coupled van Der Pol Oscillators as a simplified model for generation of neural patterns for jellyfish locomotion. Struct. Control Health Monit. 13(1), 417–429 (2006)],
  [Bielecki, J., Garm, A.: Vision made easy: cubzoans can advance our understanding of systems-level visual information processing. In: Results and Problems in Cell Differentiation, vol. 65, pp. 599–624 (2018)],
  [Kozmik, Z., Ruzickova, J., Jonasova, K., Matsumoto, Y., Vopalensky, P., Kozmikova, I., Strnad, H., et al.: Assembly of the cnidarian camera-type eye from vertebrate-like components. Proc. Natl. Acad. Sci. 105(26), 8989–8993 (2008)],
  [Nilsson, D.-E., Gislén, L., Coates, M.M., Skogh, C., Garm, A.: Advanced optics in a jellyfish eye. Nature 435(7039), 201–205 (2005)],
  [Garm, A., O’Connor, M., Parkefelt, L., Nilsson, D.-E.: Visually guided obstacle avoidance in the box jellyfish Tripedalia Cystophora and Chiropsella Bronzie. J. Exp. Biol. 210(20), 3616–3623 (2007)],
  [Garm, A., Hedal, I., Islin, M., Gurska, D.: Pattern- and contrast-dependent visual response in the box jellyfish Tripedalia Cystophora. J. Exp. Biol. 216(24), 4520–4529 (2013)],
  [Garm, A., Oskarsson, M., Nilsson, D.-E.: Box jellyfish use terrestrial visual cues for navigation. Curr. Biol. 21(9), 798–803 (2011)],
  [Buskey, E.: Behavioral adaptations of the Cubozoan Medusa Tripedalia Cystophora for feeding on copepod (Dioithona Oculata) Swarms. Mar. Biol. 142(2), 225–232 (2003)],
  [Skogh, C., Garm, A., Nilsson, D.-E., Ekström, P.: Bilaterally symmetrical Rhopalial nervous system of the box jellyfish Tripedalia Cystophora. J. Morphol. 267(12), 1391–1405 (2006)],
  [Nielsen, S.K.D., Koch, T.L., Wiisbye, S.H., Grimmelikhuijzen, C.J.P., Garm, A.: Neuropeptide expression in the box jellyfish Tripedalia Cystophora-new insights into the complexity of a ‘Simple’ nervous system. J. Comp. Neurol. 529(11), 2865–2882 (2021)],
  [Matthiessen, L.: Untersuchungen über den Aplanatismus und die Periscopie der Krystalllinsen in den Augen der Fische. Pflüger, Archiv für die Gesammte Physiologie des Menschen und der Thiere 21(1), 287–307 (1880)],
  [Garm, A., Andersson, F., Nilsson, D.-E.: Unique structure and optics of the lesser eyes of the box jellyfish Tripedalia Cystophora. Vis. Res. 48(8), 1061–1073 (2008)],
  [Garm, A., Poussart, Y., Parkefelt, L., Ekström, P., Nilsson, D.-E.: The ring nerve of the box jellyfish Tripedalia Cystophora. Cell Tissue Res. 329(1), 147–157 (2007)],
  [Satterlie, R.A.: Neuronal control of swimming in jellyfish: a comparative story. Can. J. Zool. 80(10), 1654–1669 (2002)],
  [Boelmann, F., Epple, M., Stje, I., Tiemann, H.: Statoliths of calcium sulfate hemihydrate are used for gravity sensing in Rhopaliophoran Medusae (Cnidaria). In: Buerlein, E. (ed.) Handbook of Biomineralization, pp. 261–272. Wiley-VCH Verlag GmbH, Weihnheim, Germany (2007)],
  [Bielecki, J., Høeg, J.T., Garm, A.: Fixational eye movements in the earliest stage of metazoan evolution. PLoS ONE 8(6), e66442 (2013). (Edited by Eric James Warrant)],
  [Garm, A., Mori, S.: Multiple photoreceptor systems control the swim pacemaker activity in box jellyfish. J. Exp. Biol. 212(24), 3951–3960 (2009)],
  [Petie, R., Garm, A., Nilsson, D.-E.: Visual control of steering in the box jellyfish Tripedalia Cystophora. J. Exp. Biol. 214(17), 2809–2815 (2011)],
  [Petie, R., Garm, A., Nilsson, D.-E.: Contrast and rate of light intensity decrease control directional swimming in the box jellyfish Tripedalia Cystophora (Cnidaria, Cubomedusae). Hydrobiologia 703(1), 69–77 (2013)],
  [Stöckl, A.L., Petie, R., Nilsson, D.-E.: Setting the pace: new insights into central pattern generator interactions in box jellyfish swimming. PLOS ONE 6(11), 1–11 (2011)],
  [Yatsu, N.: Notes on the physiology of Charybdea Rastonii. J. Coll. Sci. Imp. Univ. Tokyo, 40(December), 1–12 (1917)],
  [Bielecki, J., Nachman, G., Garm, A.: Swim pacemaker response to bath applied neurotransmitters in the cubozoan Tripedalia Cystophora. J. Comp. Phys. A 199(9), 785–797 (2013)],
  [Plachetzki, D.C., Degnan, B.M., Oakley, T.H.: The origins of novel protein interactions during animal opsin evolution. PLoS ONE 2(10), e1054 (2007). (Edited by Berend Snel)],
  [Koyanagi, M., Takano, K., Tsukamoto, H., Ohtsu, K., Tokunaga, F., Terakita, A.: Jellyfish vision starts with CAMP signaling mediated by Opsin-Gs cascade. Proc. Natl. Acad. Sci. 105(40), 15576–15580 (2008)],
  [Clark Gray, G., Martin, V.J., Satterlie, R.A.: Ultrastructure of the retinal synapses in cubozoans. Biol. Bull. 217(1), 35–49 (2009)],
  [Garm, A., Bielecki, J.: Swim pacemakers in box jellyfish are modulated by the visual input. J. Comp. Physiol. A 194(7), 641 (2008)],
  [Stryer, L.: Cyclic GMP cascade of vision. Ann. Rev. Neurosci. 9(1), 87–119 (1986)],
  [Kandel, E.R., Schwartz, J.H. (eds.): Principles of Neural Science. Internat, 4 edn. McGraw-Hill, New York, NY (2000)],
  [Wehner, R.: Matched Filters’-neural models of the external world. J. Comp. Physiol. A 161(4), 511–531 (1987)],
  [Fain, G.L., Matthews, H.R., Carter Cornwall, M., Koutalos, Y.: Adaptation in vertebrate photoreceptors. Physiol. Rev. 81(1), 117–151 (2001)],
  [Kowler, E.: Eye movements: the past 25 years. Vis. Res. 51(13), 1457–1483 (2011)],
  [Lim, H., Ahn, H.-W., Kornijcuk, V., Kim, G., Seok, J.Y., Kim, I., Hwang, C.S., Jeong, D.S.: Relaxation oscillator-realized artificial electronic neurons, their responses, and noise. Nanoscale 8(18), 9629–9640 (2016)],
  [Pearson, S.O., St, H., Anson, G.: The neon tube as a means of producing intermittent currents. Proc. Phys. Soc. Lond. 34(1), 204–212 (1921)],
  [van der Pol, B.: LXXXVIII. On ‘Relaxation-Oscillations.’ Lond. Edinburgh Dublin Philos. Mag. J. Sci. 2(11), 978–992 (1926)],
  [Floyd, T.L.: Electronic Devices, 5th edn. Prentice Hall, Upper Saddle River, N.J (1999)],
  [Mirollo, R.E., Strogatz, S.H.: Synchronization of pulse-coupled biological oscillators. SIAM J. Appl. Math. 50(6), 1645–1662 (1990)],
  [Bard Ermentrout, G., Bard, G., Chow, C.C.: Modeling neural oscillations. Physiol. Behav. 77(4), 629–633 (2002)],
  [Christensen, A.L., O’Grady, R., Dorigo, M.: From fireflies to fault-tolerant swarms of robots. IEEE Trans. Evol. Comput. 13(September), 754–766 (2009)],
  [Ignatov, M., Hansen, M., Ziegler, M., Kohlstedt, H.: Synchronization of two memristively coupled van Der Pol oscillators. Appl. Phys. Lett. 108(8), 084105 (2016)],))
