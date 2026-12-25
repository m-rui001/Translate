#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 第 25 章　分子束的光栅衍射：奥托·斯特恩概念的当代实现
#byline([Wieland Schöllkopf])
#block(width: 100%, above: -0.55em, below: 0.55em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.7em)
  #align(center)[#text(size: 8.6pt, fill: luma(75))[Fritz-Haber-Institut der Max-Planck-Gesellschaft，Faradayweg 4-6，14195 Berlin，Germany\
  电子邮箱：wschoell\@fhi-berlin.mpg.de]]
]
#abstract[一个世纪前，奥托·斯特恩在汉堡大学的新实验室着手分子束实验时，他的兴趣之一就是证明路易·德布罗意不久前预言的原子和分子的波动性。由于衍射和干涉效应为波动行为提供了确凿证据，奥托·斯特恩及其同事构思了两个利用他们创新的分子束方法的物质波衍射实验。第一个设想假定分子射线在掠入射条件下从平面刻线光栅上相干散射，第二个则基于从解理晶体表面的相干散射。后一设想使斯特恩及其合作者得以证明原子和分子的波动行为，并验证德布罗意的公式。然而，前一实验却未能为物质波衍射提供证据。直到 2007 年，人们才用现代分子束装置重新尝试光栅衍射实验。实验中观测到完全分辨的物质波衍射图样，证实了奥托·斯特恩实验设想的可行性。对该实验的正确解释考虑了量子反射——另一种与粒子图像不相容、斯特恩及其同时代人未曾预见的波动效应。]

== 1　引言

几乎一个世纪前，奥托·斯特恩及其汉堡大学的同事进行开创性分子束实验的时代，正是量子物理在实验与理论上都取得颠覆性突破的时期。理论方面，可以说包括法国物理学家路易·德布罗意关于有质量粒子波动性的工作 [1]。他提出了一个相当简单的物质波波长 $lambda_("dB")$ 公式，预言它等于海森堡常数 $h$ 与质量为 $m$、速度为 $v$ 的粒子的经典动量 $p = m v$ 之积的倒数。

#eqn("1", $ lambda_("dB") = frac(h, m v) $)

鉴于物质波概念的胆识与德布罗意公式的简洁，实验家——尤其是像奥托·斯特恩这样由理论家转行的实验家——必定感到有必要去寻找德布罗意物质波存在的实验证据，这并不奇怪。

衍射和干涉是波动行为的明确表现。因此，奥托·斯特恩及其同事利用他们的分子束方法构思了两个物质波衍射实验。他们必须面对这样一个事实：根据式 (1)，即使在室温条件下，轻原子的典型德布罗意波长也处于亚纳米量级。要观察如此小波长的衍射效应，需要衍射光学元件，如周期同样很小的光栅或网格。在他们 1929 年发表于《物理学杂志》（Zeitschrift für Physik）的 UzM 第 11 号论文《论分子射线的反射》（Über die Reflexion von Molekularstrahlen）（图 1）[2] 中#footnote[UzM 代表 Untersuchungen zur Molekularstrahlmethode，即斯特恩汉堡分子束实验室的系列出版物，意为“分子射线方法研究”；参见本卷 Bretislav Friedrich 与 Horst Schmidt-Böcking 的《奥托·斯特恩的分子束方法及其对量子物理的影响》一文。]，弗里德里希·克瑙尔和奥托·斯特恩概述了他们认为有前途并加以尝试的两种观察分子束衍射的方法。第一种假定原子或分子在掠入射条件下从平面刻线（机械加工）光栅上散射，第二种则基于从解理晶体表面的散射。

后一种方法本质上类似于晶体点阵的 X 射线衍射，这一现象到 20 世纪 20 年代中期已为人熟知。马克斯·冯·劳厄、瓦尔特·弗里德里希和保罗·克尼平于 1912 年首次观测到它，为 X 射线的波动性和晶体点阵的周期结构提供了确凿证据（关于冯·劳厄实验的历史叙述见文献 [3]）。X 射线波长与轻原子在热能下的典型德布罗意波长为同一量级。周期为亚纳米的晶体点阵与这些波长相匹配，因而产生较大的衍射角。显然，主要区别在于分子束不像 X 射线那样可以穿透晶体。因此，奥托·斯特恩的方法依赖于分子束从解理晶体表面反射，而该表面必须在原子尺度上清洁且有序，才能实现原子或分子的相干散射。虽然克瑙尔和斯特恩能够观察到晶体表面的镜面反射，却未能给出分子束受晶体点阵周期性衍射的确切证据。几个月后，在实验装置有所改进之后，奥托·斯特恩与伊曼纽尔·埃斯特曼才给出了明确的衍射证据 [4]。奥托·斯特恩分子束实验室的这项工作首次为原子和分子的物质波行为提供了确凿证据。此外，埃斯特曼和斯特恩还对原子和分子的路易·德布罗意波长公式，即式 (1)，进行了定量检验和验证 [4–6]。

#figimg("1", "ch25_f01.png", [弗里德里希·克瑙尔与奥托·斯特恩的 UzM 第 11 号论文《论分子射线的反射》首页，载于 1929 年《物理学杂志》（1928 年 12 月 24 日收稿）[2]。其英文摘要写道：$chem("H2")$ 和 He 的分子束在近掠入射条件下从高度抛光的表面发生镜面反射。反射率行为与德布罗意的波动理论一致。寻找刻线光栅衍射证据的尝试尚未取得结果。对于岩盐的解理表面（在较陡的入射角下）也观察到了反射。在解理晶体表面观察到的现象很可能源于衍射，尽管完整的解释仍然缺失。], width: 92%)

克瑙尔和斯特恩第二种方法的成功给我们留下了问题：他们为用分子束演示物质波衍射而设想的第一种概念——掠入射条件下从机械加工线光栅反射的分子束的衍射——又是怎么回事？本文其余部分将聚焦于这一实验。在第 2 节中，我们将回顾克瑙尔和斯特恩如何设计并实现光栅衍射实验，看看他们用 1928 年的分子束装置得到了什么结果。在第 3 节中，我们将描述该实验的现代实现，并在考虑量子反射的情况下讨论对结果的解释。来自原子–表面相互作用势吸引长程分支的量子反射是另一种与粒子描述不相容的量子波现象。尽管它和衍射一样，是量子波动行为的直接后果和证据，但在 1928 年并未被预见。

== 2　克瑙尔与斯特恩 1928 年的光栅衍射实验

在 UzM 第 11 号论文的第一段中，克瑙尔和斯特恩描述了他们为观察物质波衍射而尝试的两种实验方法的考虑。德文原文如下：

#notebox[
#set par(first-line-indent: 0em, justify: false)
Der Nachweis der Wellennatur schien uns am bequemsten mit einem Gitter zu führen zu sein. Am nächsten läge es, an die bei den Röntgenstrahlen mit so großem Erfolg benutzten Kristallgitter zu denken. Doch ist von vornherein schwer zu übersehen, ob hier Reflexion und Beugung auftreten werden, weil es im Gegensatz zu den Röntgenstrahlen bei den de Broglie-Wellen auf den Potentialverlauf an der äußeren Grenze der Kristalloberfläche ankommt. Wir beabsichtigen deshalb, optische Strichgitter zu benutzen. Hierfür ist die Voraussetzung, dass es zunächst gelingt, Molekularstrahlen spiegelnd zu reflektieren.
]

为方便不熟悉德语的读者，这里给出中文译文：

#notebox[
「用光栅来证明波动性，在我们看来最为方便。最自然的想法是想到在 X 射线研究中取得巨大成功的晶体点阵。然而，从一开始就很难预见那里是否会出现反射和衍射，因为与 X 射线不同，对于德布罗意波，关键在于晶体表面外边界处的势能分布。因此我们打算使用光学刻线光栅。其前提是首先能够成功地使分子射线发生镜面反射。」
]

显然，克瑙尔和斯特恩并不确定原子在晶体表面所受的相互作用势是否会以及在多大程度上妨碍对衍射的观察。因此，他们在追寻物质波衍射的过程中打算（也）采用光学刻线光栅。要使这一方案奏效，前提是实现镜面般的（镜面）反射。

在接下来的文字中，克瑙尔和斯特恩解释了为什么掠入射是实验设计的关键方面。首先，掠入射几何允许使用较大的（宏观）光栅周期（0.01–0.1 mm 量级）来衍射小至 0.1 nm 的波长。在掠入射时，决定衍射角的有效周期是光栅周期沿入射分子束运动方向的投影。因此，对于 1 mrad 的掠射角，周期为 10 微米的光栅的有效周期小至 10 nm。虽然这仍比我们要处理的德布罗意波长大致大 100 倍，但它产生的衍射角可达数毫弧度，完全在实验分辨率之内。其次，克瑙尔和斯特恩估计其良好抛光表面的表面粗糙度在 10–100 nm 量级，这会在陡入射时妨碍镜面反射。然而，正如光学中所知，即使是粗糙表面，在掠入射条件下也会变成高反射表面。克瑙尔和斯特恩假定，若要获得良好的反射率，粗糙度乘以入射角的正弦必须小于德布罗意波长。这就是为什么他们预期在毫弧度入射角下能从其表面得到分子束的镜面反射。有趣的是，在这一考虑中，克瑙尔和斯特恩忽略了原子–表面相互作用势对反射率可能产生的影响。

=== 2.1　装置

克瑙尔和斯特恩使用的装置已在前一篇论文 UzM 第 10 号 [7] 中有一定详细的描述，该文与他们的 UzM 第 11 号论文背靠背发表于 1929 年《物理学杂志》第 53 卷。该装置使他们能够产生包括 He、$chem("H2")$、Ne、Ar、$chem("CO2")$ 在内的各种气体的分子束。从图 2 重新绘制的原始示意图可见，主要部件包括：(i) 分子束源；(ii) 探测器；(iii) 三狭缝束准直系统；(iv) 包围的真空系统。这四个部件在当时似乎都是最先进的，与以前使用的分子束装置相比有显著改进。

#figcetz("2", [克瑙尔与斯特恩 1928 年所用实验装置示意图，复制自原始论文 UzM 第 10 号和第 11 号。红色虚线圆圈标出放大图 (b)（引自文献 [2]）所示衍射光栅在 (a)（引自文献 [7]）所示分子束装置中的安装位置。右下图画出承载各狭缝与光栅座的横向精密镍钢杆的梯形截面。标记 $A_f$、$A_b$ 和 $O$ 表示三条准直狭缝：Auffängerspalt（收集狭缝）、Abbildespalt（成像狭缝）和 Ofenspalt（炉狭缝，即源狭缝）。快门 ($S$) 位于成像狭缝下游。如原文所述，光栅衍射实验中还使用了图中未画出的第四条狭缝 Vorspalt（前置狭缝），它位于 $O$ 与 $A_b$ 之间，作为 $A_b$ 上游的差分抽气级。], canvas({
  import draw: *
  let ink = rgb("#222222")
  let red = rgb("#d62728")
  let metal = luma(225)
  // ===== 面板 (a)：1928 年装置剖面 =====
  content((9.0, 9.35), text(size: 8pt)[(a)])
  // 外真空腔体
  rect((6.3, 2.2), (13.4, 8.1), stroke: (paint: ink, thickness: 1.1pt))
  // 中间隔板（右为源室，左为束室）
  line((10.0, 2.2), (10.0, 4.6), stroke: (paint: ink, thickness: 0.8pt))
  line((10.0, 6.4), (10.0, 8.1), stroke: (paint: ink, thickness: 0.8pt))
  // 顶部两台汞扩散泵（颈管 + 球泡）
  for px0 in (7.5, 11.4) {
    rect((px0 - 0.16, 8.1), (px0 + 0.16, 9.0), fill: luma(235), stroke: (paint: ink, thickness: 0.6pt))
    circle((px0, 9.25), radius: (0.34, 0.42), fill: luma(225), stroke: (paint: ink, thickness: 0.6pt))
    line((px0 - 0.16, 8.55), (px0 + 0.16, 8.55), stroke: (paint: ink, thickness: 0.8pt))
  }
  // 底部抽气口与“接泵”箭头
  rect((8.3, 1.2), (9.4, 2.2), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  rect((9.7, 1.2), (10.8, 2.2), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  line((9.55, 2.05), (9.55, 1.25), mark: (end: "stealth"), stroke: (paint: ink, thickness: 0.7pt))
  content((9.55, 0.8), text(size: 7pt)[接泵])
  // 左下方接压力计的管路
  rect((6.8, 0.5), (7.5, 2.2), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  content((6.55, 0.15), text(size: 7pt)[接压力计])
  // 横向精密镍钢杆
  rect((6.55, 4.25), (13.15, 4.75), fill: metal, stroke: (paint: ink, thickness: 0.8pt))
  // 准直狭缝 Af、Ab、O 与快门 S
  let slits = ((8.15, $A_f$), (10.35, $A_b$), (12.15, $O$))
  for (sx, lab) in slits {
    line((sx, 4.75), (sx, 5.38), stroke: (paint: ink, thickness: 1.6pt))
    line((sx, 5.78), (sx, 6.35), stroke: (paint: ink, thickness: 1.6pt))
    content((sx, 6.62), text(size: 7.5pt)[#lab])
  }
  line((9.5, 4.75), (9.5, 5.45), stroke: (paint: ink, thickness: 1.8pt))
  line((9.5, 5.75), (9.5, 6.15), stroke: (paint: ink, thickness: 1.8pt))
  content((9.4, 6.55), text(size: 7.5pt)[$S$])
  // 束流路径（虚线）
  line((12.15, 5.58), (6.9, 5.58), stroke: (paint: luma(120), thickness: 0.45pt, dash: "dashed"))
  line((6.95, 5.58), (6.95, 2.25), stroke: (paint: luma(120), thickness: 0.45pt, dash: "dashed"))
  // 红色虚线圆：光栅安装位置
  circle((9.92, 5.55), radius: 0.98, stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
  // 红色虚线：指向放大图 (b)
  line((9.0, 5.95), (4.75, 6.35), stroke: (paint: red, thickness: 0.7pt, dash: "dashed"))
  line((9.15, 5.05), (4.65, 3.05), stroke: (paint: red, thickness: 0.7pt, dash: "dashed"))
  // 右下角镍钢杆梯形截面及尺寸
  line((12.15, 1.05), (13.55, 1.05), stroke: (paint: ink, thickness: 0.7pt))
  line((12.45, 0.45), (13.25, 0.45), stroke: (paint: ink, thickness: 0.7pt))
  line((12.15, 1.05), (12.45, 0.45), stroke: (paint: ink, thickness: 0.7pt))
  line((13.55, 1.05), (13.25, 0.45), stroke: (paint: ink, thickness: 0.7pt))
  content((12.85, 1.22), text(size: 6.2pt)[2 cm])
  content((13.72, 0.75), angle: 90deg, text(size: 6.2pt)[1 cm])
  content((13.35, 0.15), text(size: 6.2pt)[1 cm])
  // ===== 面板 (b)：光栅座放大图 =====
  content((0.55, 7.65), text(size: 8pt)[(b)])
  circle((2.85, 4.55), radius: 2.45, stroke: (paint: red, thickness: 0.9pt, dash: "dashed"))
  // 镍钢杆
  rect((0.55, 2.75), (5.15, 3.25), fill: metal, stroke: (paint: ink, thickness: 0.8pt))
  content((3.35, 2.45), text(size: 6.2pt)[镍钢杆])
  // 光栅片（略倾斜，掠入射）
  line((1.25, 3.75), (3.55, 4.12), stroke: (paint: ink, thickness: 2.2pt))
  content((2.45, 5.35), text(size: 7pt)[反射光栅])
  // 弹簧与调节螺钉
  for sx in (1.65, 2.75) {
    line((sx, 3.25), (sx, 3.6), stroke: (paint: luma(80), thickness: 0.6pt))
    line((sx, 3.3), (sx - 0.12, 3.4), (sx + 0.12, 3.5), (sx - 0.12, 3.6), stroke: (paint: luma(80), thickness: 0.55pt))
    line((sx, 2.75), (sx, 2.1), stroke: (paint: ink, thickness: 0.6pt))
    rect((sx - 0.18, 1.95), (sx + 0.18, 2.12), fill: luma(150), stroke: (paint: ink, thickness: 0.5pt))
  }
  content((2.2, 1.55), text(size: 6.2pt)[弹簧与调节螺钉])
  // 支撑柱
  rect((3.35, 3.25), (3.6, 3.95), fill: luma(170), stroke: (paint: ink, thickness: 0.5pt))
  // 右侧带狭缝的竖板
  rect((4.15, 3.25), (4.38, 4.15), fill: luma(60), stroke: none)
  rect((4.15, 4.5), (4.38, 5.35), fill: luma(60), stroke: none)
  // 入射束（虚线）与反射束（实线）
  line((4.9, 4.45), (3.25, 4.2), mark: (end: "stealth"), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  line((1.15, 4.9), (2.95, 4.18), mark: (end: "stealth"), stroke: (paint: ink, thickness: 0.7pt))
  content((4.15, 5.65), text(size: 6.5pt)[入射分子束])
}))

*分子束源：*气体被送入束源，并通过一条窄缝（宽 10 至 20 µm）逸出到周围的真空室中。用今天的话说，该源可称为泻流源，其中分子束的速度分布继承自狭缝上游气体的麦克斯韦–玻尔兹曼分布。因此，与过去几十年中可用的、固有速度分布很窄的超声自由射流膨胀源不同，克瑙尔和斯特恩的束具有较大的速度展宽。根据式 (1)，这对应于很宽的德布罗意波长分布。换句话说，克瑙尔和斯特恩的源并不产生单色物质波。尽管如此，他们通过加热源或将其冷却到约 130 K，能够将平均速度进而将平均德布罗意波长调节多达 50%。

*束准直与真空系统：*如同经典光学，只有在实验装置中实现空间相干性，才能观察到物质波衍射。这是通过三条准直狭缝实现的：第一条限定源（上面描述的源狭缝）；第二条限制束的发散；第三条限定探测器的角分辨率（下面描述的探测器狭缝）。三条狭缝均宽 10–20 µm、高 1 cm。从图 2b 所示的示意图可以看出，第二条狭缝还起到有效隔开右侧源室真空与左侧束室真空的作用。两个腔室由两台 Leybold 制造的汞扩散泵抽至 $10^(-5)$ Torr 的基底真空压强 [7]。

*探测器：*在几年前进行的斯特恩–格拉赫实验中，银原子束的探测是通过把束沉积在玻璃板上来完成的。让实验运行一段时间后，检查沉积层的厚度和位置。虽然这种方法能在斯特恩–格拉赫实验中探测到著名的双斑图样，但不能可靠地定量测量束强度，更不用说该技术不适用于气体分子束。克瑙尔和斯特恩在 UzM 第 10 号论文 [7] 中描述的探测器代表了一大进步。他们的探测器本质上是一根带有窄入口狭缝的皮托管（宽 10–20 µm，与源狭缝相同）。检测器中积聚的滞止压强由一台改进的皮拉尼型真空计测量，克瑙尔和斯特恩使其在液氮温度下工作。他们达到了约 $10^(-8)$ Torr 的惊人绝对灵敏度 [7]。在 $10^(-5)$ Torr 量级的基底真空压强下，这给出 $10^(-3)$ 的相对灵敏度，从而满足衍射实验所需的灵敏度。

*光学元件——反射镜与光栅：*克瑙尔和斯特恩在反射率测量中使用了不同材料的反射镜：玻璃、钢和铜锡合金（speculum metal）。文中指出，每面反射镜都经过了最彻底的抛光。他们在衍射实验中使用的刻线光栅均用铜锡合金制成，周期分别为 10、20 和 40 µm。文中没有提供关于光栅刻划方式或槽形可能是什么的任何信息。

=== 2.2　结果

克瑙尔和斯特恩观察到 He 和 $chem("H2")$ 束从由上述三种材料中任一种制成的平面固体表面发生镜面反射。他们发现反射率从铜锡合金到玻璃再到钢略有下降，并把这解释为这些材料经抛光后可达到的表面质量有所不同。此外，对于每面反射镜，他们观察到反射率随入射角增大而强烈下降。作为例子，他们给出了一张 $chem("H2")$ 束从铜锡合金反射镜反射的反射率表，其中包含四个数据点，反射率从 1 mrad 入射角下的 5% 降至 2.25 mrad 下的 0.75%。此外，他们通过把束源冷却到 $-150 °"C"$，能够增大分子束的平均德布罗意波长。他们指出，当分子束的平均德布罗意波长增大 1.5 倍时，观察到的反射率增大了 1.5 倍。

尽管观察到分子束的镜面反射很有希望，但当克瑙尔和斯特恩使用铜锡合金制成的刻线光栅时，却未能观察到衍射。他们在 0.5 至 3 mrad 的入射角范围内寻找衍射信号，但没有找到可靠的证据：

#notebox[
#set par(first-line-indent: 0em, justify: false)
Wiewohl wir mehrmals Andeutungen eines Maximums gefunden zu haben glauben, gelang es uns nicht, sein Vorhandensein sicherzustellen.
]

「尽管我们多次认为自己看到了［衍射］极大值的迹象，却未能确认它的存在。」

他们在文章的摘要中明确说明了这一点，其中总结道：Die Versuche, Beugung an Strichgittern nachzuweisen, gaben noch kein Resultat，译成中文即「寻找刻线光栅衍射证据的尝试尚未取得结果」。

显然，奥托·斯特恩曾计划用改进后的装置再次尝试刻线光栅的物质波衍射。正如 UzM 第 11 号第 782 页所述，一台具有“极高抽速”的泵已在 Leybold 公司为斯特恩的实验室建造。斯特恩希望这台更强大的泵能进一步提高分子束强度。我们不知道这一装置升级是否得以实施。到斯特恩不得不离开汉堡的时候，他的实验室仍未观察到刻线光栅的衍射。如果观察到了，它本会比如被写入 Robert Frisch 和 Otto Stern 1933 年为《物理学手册》（Handbuch der Physik）撰写的章节中 [6]。在本卷 Peter Toennies 的《奥托·斯特恩与波粒二象性》一文中，读者会看到对奥托·斯特恩 1961 年一次访谈的记述，他在访谈中强调了自己对光栅衍射实验的兴趣。正如我们将在第 3 节中看到的，奥托·斯特恩的实验方案在概念上完全可行。

=== 2.3　关于弗里德里希·克瑙尔的历史注记

从历史角度看，考察弗里德里希·克瑙尔颇有意思：他是奥托·斯特恩的助手，也是关于刻线光栅反射的 UzM 第 11 号论文的唯一合著者。克瑙尔的维基百科条目提供了以下基本生平信息：克瑙尔 1897 年生于哥廷根，第一次世界大战后在哥廷根和汉诺威求学。1924 年他在哥廷根任 Robert Wichard Pohl 的助手，同年迁往汉堡，在那里作为奥托·斯特恩的合作者工作，直到斯特恩 1933 年离开。那一年克瑙尔完成了特许任教资格（Habilitation）。他留在汉堡大学，1939 年被任命为副教授。第二次世界大战期间，他为德国核计划，即所谓的“铀俱乐部”（Uranverein）工作。战后他继续在汉堡大学研究所工作，直至 1963 年。他于 1979 年去世。

与奥托·斯特恩和伊曼纽尔·埃斯特曼不同，弗里德里希·克瑙尔不是犹太人后裔。因此，他 1933 年并未被迫离开大学职位。然而，颇令人意外的是，弗里德里希·克瑙尔签署了《德国大学和高等学校教授对阿道夫·希特勒及国家社会主义国家的效忠誓言》#footnote[Bekenntnis der Professoren an den Universitäten und Hochschulen zu Adolf Hitler und dem nationalsozialistischen Staat überreicht vom Nationalsozialistischen Lehrerbund Deutschland, Gau Sachsen, 1933, Dresden-A. 1, Zinzendorfstr. 2.]，该誓言于 1933 年 11 月 11 日在莱比锡向公众公布。威廉·楞次也在签署者之列。楞次是汉堡理论物理研究所的所长，沃尔夫冈·泡利曾与该研究所有联系。根据伊西多·拉比的回忆 [8]，楞次必定与斯特恩的小组有密切联系（另见文献 [9]）。克瑙尔和楞次为什么签署纳粹效忠誓言？是出于信念、恐惧，还是机会主义？这对于克瑙尔与奥托·斯特恩以及埃斯特曼等几个月前被迫离职的小组成员的关系意味着什么？在卓有成效地合作进行开创性分子束实验约九年之后，人们难道不会期待对前同事抱有一些团结，或者至少是同情吗？寻找这些问题的答案超出了本文的范围，而且看来仅凭少数公开文件也不太可能为答案提供线索。

== 3　克瑙尔–斯特恩实验的现代实现

在 UzM 第 11 号引入的两种新实验方法中，只有从晶体表面的散射导致了物质波衍射的观测，而从刻线光栅的散射则没有。前一种方法被奥托·斯特恩及其合作者在后续实验中采用，使他们得以观察到例如衍射图样中出现的异常凹陷 [10]。这一现象后来由 Lennard-Jones 和 Devonshire 用选择性吸附加以解释 [11]（见本卷 Peter Toennies 关于奥托·斯特恩与波粒二象性的文章），并发展成为测量原子–表面相互作用势的重要方法。继斯特恩实验室的开创性实验之后，从晶体表面散射的氦原子成为表面科学中的工具，在世界各地许多实验室得到广泛应用 [12]。

与分子束从晶体表面散射的成功故事相反，光栅衍射方法没有得到进一步研究。如果奥托·斯特恩能够继续在汉堡的工作，他也许会再次尝试这一实验。但其他从事分子束研究的群体可能认为光栅衍射实验不值得一试，因为原子和分子的德布罗意波此时已得到充分证实。结果，克瑙尔和斯特恩的光栅衍射实验随时间流逝几乎被遗忘了。

20 世纪 90 年代，随着原子光学与原子干涉测量 [13, 14] 这一新领域的出现，情况开始改变。麻省理工学院（美国马萨诸塞州剑桥）David Pritchard 的小组首先演示了钠原子束从透射光栅的衍射 [15]。该光栅是周期仅为 200 nm 的自支撑纳米结构。微加工与光刻技术的巨大进步使制造如此小的结构成为可能。与克瑙尔和斯特恩的实验不同，对于自支撑光栅，分子束可以穿过亚微米狭缝而不发生散射，并且（几乎）不与光栅材料相互作用。因此，从固体表面反射不再是观察光栅衍射图样的前提。随后，纳米级透射光栅被用于各种原子、分子和团簇分子束的衍射实验，包括 $chem("Na2")$ [16]、亚稳态 $chem("He")^*$ [17]、基态 He、$chem("He2")$ 和 $chem("He3")$ [18, 19]、稀有气体原子 [20]、$chem("CH3F")$ 与 $chem("CHF3")$ 分子 [21]。此外，维也纳大学的 Markus Arndt 及其同事从 $chem("C60")$ 富勒烯开始，观测到了大质量复杂粒子的衍射图样 [22]（见本卷 Markus Arndt 的文章）。关于透射光栅衍射实验以及透射光栅在原子与分子干涉仪中应用的全面综述可参见文献 [14]。

虽然已有若干小组完成了分子束从纳米级透射光栅的衍射，但最初的克瑙尔和斯特恩实验直到 2007 年才被重新尝试。下面我们描述该实验现代实现的装置、观测到的结果及其解释。

=== 3.1　实验装置

我们 2007 年使用的分子束装置示意于图 3 [23]。奥托·斯特恩分子束实验的遗产仍然清晰可见，当然，束源、探测器、真空系统和光栅的各种技术实现都有所不同，更不用说克瑙尔和斯特恩当时还没有的计算机化数据采集方法了。

束是通过纯 $#super[4]chem("He")$ 气体从源室（滞止温度 $T_0$、压强 $P_0$）经过直径 5 µm 的孔口自由射流膨胀到高真空中形成的。如图 3 所示，束由两条各宽 20 µm 的窄狭缝准直，它们位于源下游 15 cm 和 115 cm 处。第三条宽 25 µm 的探测器入口狭缝位于光栅下游 38 cm 处，把原子束的角宽度限制为半高全宽约 120 µrad。探测器是一台电子轰击电离质谱仪，可以围绕图 3 所示的角 $theta$ 精确转动。反射光栅位于水平原子束轴与竖直探测器转轴的交点处，使入射束以掠入射方式接近（入射掠射角 $theta_("in") <= 20 "mrad"$），光栅刻线平行于转轴。衍射图样通过固定入射角、绕 $theta$ 转动探测器并在每个角位置测量信号来获得。此外，还可以把光栅完全移出束路，从而测量直接束剖面，即未受扰动的入射束随 $theta$ 的变化。

与斯特恩的装置比较，除了单纯的技术进步之外，还有两个本质区别。第一个是现代分子束源。由于源室中的高滞止压强与非常小的 5 µm 直径孔口相结合，膨胀气体中 He 原子的碰撞率非常大。结果，膨胀是绝热且等熵的，导致气体迅速冷却 [25]。气体中的低温等价于束速度分布中较窄的速度展宽。窄度通常用速度比来量化，它表示束的平均速度与速度宽度之比。对于氦，已观测到低于 1 mK 的温度和几百的速度比 [26, 27]。膨胀有效地把源室中氦气的动能转化为分子束均匀的定向运动。根据德布罗意公式，即式 (1)，窄的速度分布意味着窄的波长分布。换句话说，现代源产生的氦束实际上是单色的。相比之下，20 世纪 20 年代的泻流束则以宽的速度分布和波长分布为特征。

大多数（如果不是全部）现代分子束装置共有的第二个质的改进是电离探测器。进入探测器的中性 He 原子首先与动能约 100 eV 的电子碰撞而被电离。离子经高压加速，在磁场中按质量筛选，最后用倍增器高效探测。这一探测方案的瓶颈是低效的电离步骤。据估计，只有 $10^(-6)$ 至 $10^(-5)$ 的中性 He 原子被电离。然而，这种低探测效率仍允许比克瑙尔和斯特恩 1928 年所用的皮托管探测方案好得多的灵敏度。有趣的是，伊曼纽尔·埃斯特曼在 1962 年 12 月接受 John L. Heilbron 访谈时描述道，他曾在 20 世纪 20 年代初试图在斯特恩的实验室里建造电子轰击电离探测器 [28]：

#notebox[
「分子束技术的一大问题在于（探测）端；我们无法很好地探测。（……）然后，我认为伟大的进步是 Langmuir–Taylor 探测器，那是 Taylor 在汉堡做访问科学家时研究出来的。但它只对有限数量的元素或物质有效。然后我们尝试了各种办法，我尝试过的其中一种就是现在所谓的交叉束方法；意思是用电子轰击中性原子，使其电离，然后收集离子。离子比中性粒子容易探测得多。但我没有成功；我没能把它做出来。这种方法现在在许多地方都相当成功地使用着，但当时需要比那时可用的好得多的真空技术和电子技术。我尝试这个的时候大概是在 1923 或 1924 年。」
]

2007 年使用的反射光栅由平坦石英基底上一条长 56 mm 的微结构阵列构成，阵列包含厚 110 nm、宽 10 µm、长 5 mm 的平行铬条。它由商用铬掩模坯料通过电子束光刻制成。如图 3 的插图所示，铬条的中心距，因而周期 $d$，为 20 µm。在这种几何下，对于所使用的所有入射角，铬条之间的石英表面都被铬条完全遮蔽。我们预计，在把光栅装入装置（环境真空约为 $8 times 10^(-7)$ mbar）之前暴露于空气时，表面已形成一层氧化铬。没有进行原位表面处理。

#figcetz("3", [Zhao 等人 2007 年为观察分子束在掠入射条件下从反射光栅相干散射而使用的实验装置示意图 [24]。在概念上，现代装置与克瑙尔和斯特恩 1928 年使用的装置基本类似，而技术实现的不同主要源于真空、微加工技术和电子学的进步。图左上角的插图给出了光栅处产生的衍射束草图。我们采用负衍射级比镜面束更靠近光栅表面的约定。入射角 $theta_("in")$ 和探测角 $theta$ 均相对于光栅表面平面定义。], canvas({
  import draw: *
  let ink = rgb("#222222")
  let red = rgb("#c0392b")
  let green = rgb("#3f9b3f")
  // ===== 左上角插图：反射光栅微结构 =====
  rect((0.25, 7.35), (6.55, 10.35), stroke: (paint: ink, thickness: 0.6pt))
  // 石英基底与铬条
  line((1.0, 8.2), (5.55, 8.2), stroke: (paint: rgb("#8fb4d8"), thickness: 3.0pt))
  content((4.7, 7.72), text(size: 6.5pt)[石英基底])
  content((1.25, 7.72), text(size: 6.5pt)[反射光栅])
  for sx in (1.55, 2.25, 2.95, 3.65, 4.35, 5.05) {
    line((sx, 8.2), (sx, 8.55), stroke: (paint: luma(70), thickness: 2.0pt))
  }
  content((4.45, 10.05), text(size: 6.5pt)[微结构阵列])
  line((4.5, 9.88), (4.35, 8.64), stroke: (paint: luma(90), thickness: 0.45pt), mark: (end: "stealth"))
  // 尺寸标注 d = 20 µm
  line((1.55, 8.95), (2.25, 8.95), stroke: (paint: ink, thickness: 0.45pt))
  line((1.55, 8.85), (1.55, 9.05), stroke: (paint: ink, thickness: 0.45pt))
  line((2.25, 8.85), (2.25, 9.05), stroke: (paint: ink, thickness: 0.45pt))
  content((1.9, 9.2), text(size: 6.2pt)[$d = 20$ µm])
  // 铬条高度 110 nm
  content((1.1, 9.8), text(size: 6.2pt)[110 nm])
  line((1.2, 9.65), (1.55, 8.62), stroke: (paint: luma(90), thickness: 0.4pt), mark: (end: "stealth"))
  // 掠入射 He 束
  line((0.55, 8.68), (2.35, 8.68), mark: (end: "stealth"), stroke: (paint: rgb("#d68910"), thickness: 0.8pt))
  content((0.75, 8.9), text(size: 6.5pt, fill: rgb("#b9770e"))[He])
  content((2.0, 8.32), text(size: 6.2pt)[$theta_("in")$])
  // 衍射级次
  let ords = ((8.86, text(size: 6.2pt)[$-1$ 级]), (9.16, text(size: 6.2pt)[$0$ 级]), (9.46, text(size: 6.2pt)[$1$ 级]))
  for (oy, lab) in ords {
    line((2.4, 8.68), (4.95, oy), mark: (end: "stealth"), stroke: (paint: rgb("#d68910"), thickness: 0.7pt))
    content((5.6, oy), lab)
  }
  // ===== 主装置示意 =====
  // 基座与距离标尺
  rect((0.8, 2.5), (13.35, 3.1), fill: rgb("#dce9f5"), stroke: (paint: rgb("#9bb8d3"), thickness: 0.5pt))
  let ticks = (1.3, 2.1, 4.1, 7.9, 9.9, 12.2)
  for tx in ticks {
    line((tx, 3.1), (tx, 3.6), stroke: (paint: luma(120), thickness: 0.45pt, dash: "dotted"))
  }
  let dims = ((1.7, "1 cm"), (3.1, "4 cm"), (6.0, "100 cm"), (8.9, "40 cm"), (11.05, "38 cm"))
  for (dx, lab) in dims {
    content((dx, 2.8), text(size: 6.3pt)[#lab])
  }
  // 源、撇取器
  rect((0.35, 6.35), (1.25, 7.05), fill: rgb("#f7dc6f"), stroke: (paint: ink, thickness: 0.6pt))
  content((0.8, 5.85), text(size: 6.5pt)[源\ $T_0, P_0$])
  line((1.45, 6.7), (2.25, 6.7), stroke: (paint: ink, thickness: 2.2pt))
  content((1.85, 5.9), text(size: 6.5pt)[撇取器])
  // 束流路径与各元件
  let beamc = rgb("#c0392b")
  line((1.3, 6.7), (9.9, 5.55), stroke: (paint: beamc, thickness: 0.8pt))
  line((9.9, 5.55), (13.55, 7.08), stroke: (paint: beamc, thickness: 0.8pt))
  // 狭缝 1、2
  for (sx, sy, lab, ly) in ((4.1, 6.42, [狭缝 1], 5.35), (7.9, 5.84, [狭缝 2], 4.95)) {
    line((sx, sy - 0.55), (sx, sy - 0.07), stroke: (paint: ink, thickness: 1.6pt))
    line((sx, sy + 0.07), (sx, sy + 0.55), stroke: (paint: ink, thickness: 1.6pt))
    content((sx, ly), text(size: 6.5pt)[#lab])
  }
  // 方波光栅（水平放置，掠入射）
  rect((8.75, 5.12), (11.05, 5.42), fill: rgb("#d5f0d5"), stroke: (paint: green, thickness: 0.7pt))
  for gx in range(0, 9) {
    line((8.9 + gx * 0.25, 5.14), (8.9 + gx * 0.25, 5.40), stroke: (paint: green, thickness: 0.7pt))
  }
  content((9.9, 4.6), text(size: 6.5pt)[方波光栅])
  // 坐标轴与角度
  line((9.9, 5.55), (11.1, 5.55), mark: (end: "stealth"), stroke: (paint: ink, thickness: 0.55pt))
  line((9.9, 5.55), (9.9, 6.75), mark: (end: "stealth"), stroke: (paint: ink, thickness: 0.55pt))
  content((11.25, 5.55), text(size: 6.5pt)[$x$])
  content((9.9, 6.95), text(size: 6.5pt)[$y$])
  content((9.55, 5.8), text(size: 6.5pt)[$theta_("in")$])
  content((10.85, 6.05), text(size: 6.5pt)[$theta$])
  // 狭缝 3、磁铁、电离与探测器
  line((12.2, 6.2), (12.2, 6.44), stroke: (paint: ink, thickness: 1.5pt))
  line((12.2, 6.58), (12.2, 6.86), stroke: (paint: ink, thickness: 1.5pt))
  content((12.2, 5.85), text(size: 6.5pt)[狭缝 3])
  rect((12.55, 6.86), (12.95, 7.1), fill: luma(130), stroke: (paint: ink, thickness: 0.4pt))
  rect((12.55, 6.42), (12.95, 6.64), fill: luma(130), stroke: (paint: ink, thickness: 0.4pt))
  content((13.15, 7.42), text(size: 6.3pt)[磁铁])
  rect((13.35, 6.75), (14.05, 7.3), fill: luma(200), stroke: (paint: ink, thickness: 0.5pt))
  content((13.7, 6.42), text(size: 6.3pt)[离子探测器])
  line((12.35, 7.65), (12.55, 6.9), mark: (end: "stealth"), stroke: (paint: rgb("#2e64b0"), thickness: 0.6pt))
  content((12.25, 7.88), text(size: 6.5pt, fill: rgb("#2e64b0"))[$e^-$])
}))

=== 3.2　结果

图 4 给出了一组衍射图样，测量时源保持在 $T_0 = 20 "K"$，对应于德布罗意波长 $lambda_("dB") = 2.2 "Å"$。入射掠射角 $theta_("in")$ 从 3 mrad 变化到 15 mrad。在每个衍射图样中，镜面反射（0 级衍射峰）表现为最强的峰，其探测角等于入射掠射角。镜面峰的强度从 $theta_("in") = 3.1 "mrad"$ 时约 600 counts/s 持续下降到 $theta_("in") = 15.2 "mrad"$ 时仅 13 counts/s。在 $theta_("in") = 3.1 "mrad"$ 时，在大于镜面角的角度（“远离”表面的衍射）至少可以看到七个正级衍射峰。

对于给定的入射角 $theta_("in")$、光栅周期 $d$ 和德布罗意波长 $lambda_("dB")$，由经典光学中熟知的光栅方程 $cos(theta_("in")) - cos(theta_n) = n lambda_("dB") \/ d$ [29] 直接计算第 $n$ 级衍射角 $theta_n$。计算出的衍射角在实验误差范围内与观测值一致，证实了把这些峰解释为光栅衍射峰 [24]。请注意，随着入射角增大，负级衍射峰陆续出现并从光栅表面冒出。新衍射束的出现伴随着衍射峰之间通量的突然重新分布。这些出射束共振已针对由闪耀刻线光栅衍射的 He 原子束进行了研究 [30]。

#figimg("4", "ch25_f04.svg", [德布罗意波长 $lambda_("dB") = 2.2 "Å"$ 的 He 原子束从周期为 20 µm 的平面光栅散射时，在 3 至 15 mrad 的不同入射角下观测到的衍射图样（引自文献 [24]）。数字表示分配给各峰的衍射级次。在每条谱中，镜面峰最强，其峰高随入射角增大而迅速衰减。], width: 78%)

相对衍射峰强度随入射掠射角显著变化。例如，对于 $theta_("in") = 3.1 "mrad"$，偶级峰和奇级峰高度相近，并随衍射级次增大几乎单调下降。然而，随着入射掠射角增大，正偶级衍射峰趋向于消失。此外，$-2$ 级峰可见明显的峰高变化：当 $theta_("in")$ 从 7.4 mrad 增至 9.1 mrad 时，它急剧下降。

图 4 这样的衍射图样一定正是奥托·斯特恩梦寐以求的。这里展示的数据表明，斯特恩的设想完全可行。妨碍克瑙尔和斯特恩用机械加工光栅观察到衍射的，是他们那个时代有限的实验技术，当时无法提供所需的高束通量、高效探测和高真空条件。

=== 3.3　量子反射

峰高随入射角增大而迅速衰减，证实了奥托·斯特恩的推测：最高的反射率出现于最掠入射的条件下。图 5 给出了反射率对入射角依赖关系的定量分析。反射率通过把衍射图样中所有峰的面积求和来确定。该和除以直接束的面积即得反射率。直接束（图中未画出）是在光栅完全移出束路时测量的。不同入射角和源温度下的反射率在图 5 中以半对数图画出，作为入射原子的波矢垂直于表面的分量 $k_("perp")$ 的函数。显然，所有数据点落在同一条曲线上。在直到约 $0.11 "nm"^(-1)$ 的小垂直波矢处，曲线迅速衰减，而在大于约 $0.13 "nm"^(-1)$ 处，衰减速率变缓。

当衍射光栅被平面表面取代时，也发现同样的特征反射率行为 [31]。如果不把原子–表面相互作用的微妙效应包括进来，就无法通过考虑波从粗糙表面散射来理解这种行为。图 5 中也画出了不存在表面势时的预期依赖关系。虽然无相互作用模型中的反射率在垂直波矢趋于零的极限下也趋于 1，但该模型显然无法描述反射率对 $k_("perp")$ 的依赖关系。

当考虑来自原子–表面相互作用势的量子反射时，与观测数据有相当好的一致性。量子反射和衍射一样，是一种与粒子图像不相容的波动效应。量子反射背后的基本思想示于图 6a、b，其中原子–表面相互作用势 $V(z)$ 用方势阱近似，即当 $z < a$ 时 $V(z) = infinity$，当 $z > b$ 时 $V(z) = 0$，当 $a <= z <= b$ 时 $V(z) = V_0$，其中 $V_0$ 为负。这里变量 $z$ 表示原子到表面的距离，$a$ 和 $b$ 是正常数。

在经典粒子描述中（图 6a），一个从正 $z$ 方向接近势阱区、初始动能为 $E_("kin")$ 的入射 He 原子在 $z = b$ 进入势阱时会获得能量；其动能正好增加了阱深 $V_0$。粒子以相应更大的速度撞向陡峭的排斥壁，在经典转向点处被散射回来。离开势阱时，其动能又降回初始值。

在量子波图像中（图 6b），如果初始动能 $E_("kin")$ 足够小，使得量子效应可以观察到，描述就不同了。此时我们必须处理一个接近 $z = b$ 处势阶的波。正如量子力学告诉我们的，在这种情况下，势阶处存在非零的反射概率（即使对于我们系统中的“向下台阶”也是如此）。这种量子波反射概率随入射原子的德布罗意波长增大而增大。对于像图 6b 所示的不连续台阶，它甚至在动能趋于零的极限下趋近于 1。

方势阱模型是对原子–表面势的简化近似。在更现实的模型中，台阶必然会被平滑化，如图 6c 所示。即使如此，只要原子的入射能量足够小，在势的吸引分支处仍会有可观的反射概率。这种物质波反射机制称为量子反射，它在没有经典转向点、而且矛盾的是，在没有排斥力作用于入射原子的情况下也会发生。后一方面尤其反直觉，与经典描述不相容。

图 6d 展示了一个现实的原子–表面势模型。图中所示例子描述的是 He 原子与银表面之间的相互作用，阱深约为 6 meV。吸引势分支用函数 $V(z) = -C_4 \/ ((z + L) z^3)$ 建模，描述范德瓦耳斯–卡西米尔相互作用。原子特定长度 $L$（对 He 而言 $L approx 10 "nm"$）标志着从 $z << L$ 处的范德瓦耳斯区（$V(z) prop z^(-3)$）到 $z >> L$ 处的卡西米尔–波尔德区（$V(z) prop z^(-4)$）的过渡。虽然这一势看起来平滑，但可以证明其量子反射概率在零能极限下会趋近于 1 [32]。

原子从固体表面的量子反射已在理论上得到描述 [32–38]。它首先在超冷亚稳态原子的实验中被观察到 [39]，后来也在玻色–爱因斯坦凝聚体中被观察到 [40, 41]。在这些实验中，观察量子反射所需的极小原子速度是通过把陷阱中的稀薄原子气体冷却到超冷温度来实现的。获得这些速度的另一种方法是在掠入射下让原子束或分子束从固体表面散射 [24, 31, 42]。由于掠入射几何，垂直于表面的相关速度 $z$ 分量可以趋近极小的值，从而允许观察量子反射。只要表面（至少局部）是均匀的，相对较大的平行速度分量就不会影响量子反射过程。已有报道称，氦束从平面表面 [31, 42] 以及层流光栅 [24] 和闪耀刻线光栅 [30] 发生量子反射。

此外，对于弱束缚的基态氦二聚体（$chem("He2")$ 结合能约 0.1 µeV）和三聚体（$chem("He3")$ 结合能约 10 µeV），也观察到了来自光栅的反射和衍射 [43, 44]。按照上述经典散射描述，分子–表面势阱区中的力必然会导致化学键断裂，因为阱深（10 meV 量级）分别约为氦二聚体和三聚体结合能的 $10^5$ 倍和 $10^3$ 倍。因此，观察到二聚体和三聚体的反射为量子反射提供了直接证据。此外，发现衍射图样这一点表明，量子反射导致物质波的相干反射。

#figimg("5", "ch25_f05.svg", [具有各种德布罗意波长的 He 原子在多种掠入射角下从周期为 20 µm 的平面光栅散射时的反射概率，作为入射原子波矢法向分量的函数画出 [24]。每种颜色对应不同的波长。虚线给出在数据点（箭头左侧）小垂直波矢处拟合的一维量子反射计算。点划线表示在不存在原子–表面相互作用势时，波从粗糙表面（均方根粗糙度 4 nm）散射所计算的反射概率。], width: 82%)

#figcetz("6", [原子从固体表面发生量子反射的图解。在 a 和 b 中，原子–表面相互作用势用方势阱模型近似，并结合经典粒子图像 (a) 与量子波图像 (b)。在 c 中方势阱被平滑化，而 d 展示了作为实际例子的 He 原子与银表面之间的势。势的长程吸引分支表现出从中间 $z$ 处的范德瓦耳斯区到极大 $z$ 处的卡西米尔–波尔德区的过渡。], canvas({
  import draw: *
  let ink = rgb("#222222")
  let red = rgb("#c0392b")
  let blue = rgb("#3b6fb6")
  let green = rgb("#2e8b57")
  let x0l = 1.35
  let x0r = 8.15
  let y0t = 5.25
  let y0b = 0.75
  let wplot = 5.3
  let hplot = 3.9
  let px(x, x0) = x0 + x / 4.2 * wplot
  let py(y, y0) = y0 + (y + 6.3) / 11.1 * hplot
  // 公共坐标轴绘制
  let frame(x0, y0, lab_y) = {
    rect((x0, y0), (x0 + wplot, y0 + hplot), stroke: (paint: ink, thickness: 0.55pt))
    // x 轴刻度与数字
    for i in range(0, 5) {
      let x = px(i, x0)
      line((x, y0), (x, y0 - 0.08), stroke: (paint: ink, thickness: 0.45pt))
      content((x, y0 - 0.28), text(size: 6.2pt)[#i])
    }
    // y 轴刻度
    for v in (-6, -4, -2, 0, 2, 4) {
      let y = py(v, y0)
      line((x0, y), (x0 - 0.08, y), stroke: (paint: ink, thickness: 0.45pt))
      if lab_y {
        content((x0 - 0.17, y), text(size: 6.2pt)[#v])
      }
    }
    content((x0 + wplot / 2, y0 - 0.62), text(size: 6.8pt)[距表面距离 $z$ [nm]])
    if lab_y {
      content((x0 - 0.95, y0 + hplot / 2), angle: 90deg, text(size: 6.8pt)[势能 [meV]])
    }
  }
  // 方势阱
  let squarewell(x0, y0) = {
    let a = 0.28
    let b = 1.35
    let v0 = -5.4
    let path = (
      (px(a, x0), py(4.75, y0)),
      (px(a, x0), py(v0, y0)),
      (px(b, x0), py(v0, y0)),
      (px(b, x0), py(0, y0)),
      (px(4.18, x0), py(0, y0)),
    )
    line(..path, stroke: (paint: red, thickness: 1.1pt))
    line((px(b, x0), py(-6.25, y0)), (px(b, x0), py(4.75, y0)), stroke: (paint: luma(150), thickness: 0.45pt, dash: "dotted"))
    line((px(0.1, x0), py(1.35, y0)), (px(4.18, x0), py(1.35, y0)), stroke: (paint: luma(130), thickness: 0.45pt, dash: "dotted"))
  }
  // 势能曲线（c 面板）
  let smoothwell(x0, y0) = {
    let pts = (
      (0.26, 4.75), (0.28, 2.6), (0.31, 0.6), (0.35, -1.6), (0.41, -3.6),
      (0.49, -5.0), (0.58, -5.4), (0.68, -5.25), (0.8, -4.6), (0.95, -3.55),
      (1.1, -2.4), (1.25, -1.45), (1.42, -0.75), (1.62, -0.33), (1.9, -0.12),
      (2.3, -0.04), (2.9, -0.01), (4.18, 0),
    ).map(((x, y)) => (px(x, x0), py(y, y0)))
    catmull(..pts, stroke: (paint: red, thickness: 1.1pt))
    line((px(1.35, x0), py(-6.25, y0)), (px(1.35, x0), py(4.75, y0)), stroke: (paint: luma(150), thickness: 0.45pt, dash: "dotted"))
  }
  // 波包绘制
  let packet(x0, y0, xa, xb, amp, cycles, paint, phase: 0) = {
    let pts = range(0, 37).map(i => {
      let u = i / 36
      let x = xa + u * (xb - xa)
      let env = calc.sin(u * calc.pi)
      let yy = 1.35 + amp * env * calc.sin(u * cycles * 2 * calc.pi + phase)
      (px(x, x0), py(yy, y0))
    })
    catmull(..pts, stroke: (paint: paint, thickness: 0.85pt))
  }
  // ===== 面板 (a) =====
  frame(x0l, y0t, true)
  content((x0l - 0.55, y0t + hplot + 0.28), text(size: 8pt)[(a)])
  squarewell(x0l, y0t)
  // 经典粒子与转向点
  circle((px(2.8, x0l), py(1.35, y0t)), radius: 0.11, fill: blue, stroke: none)
  line((px(2.72, x0l), py(1.35, y0t)), (px(0.45, x0l), py(1.35, y0t)), mark: (end: "stealth"), stroke: (paint: ink, thickness: 0.6pt))
  circle((px(0.28, x0l), py(1.35, y0t)), radius: 0.11, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  content((px(1.35, x0l), py(2.75, y0t)), text(size: 6.5pt)[经典转向点])
  line((px(1.25, x0l), py(2.55, y0t)), (px(0.4, x0l), py(1.55, y0t)), stroke: (paint: luma(80), thickness: 0.45pt), mark: (end: "stealth"))
  content((px(2.65, x0l), py(2.7, y0t)), text(size: 6.5pt)[入射原子])
  line((px(2.65, x0l), py(2.5, y0t)), (px(2.78, x0l), py(1.6, y0t)), stroke: (paint: luma(80), thickness: 0.45pt), mark: (end: "stealth"))
  line((px(0.72, x0l), py(-5.4, y0t)), (px(0.72, x0l), py(1.35, y0t)), mark: (start: "stealth", end: "stealth"), stroke: (paint: ink, thickness: 0.55pt))
  content((px(1.15, x0l), py(-2.7, y0t)), text(size: 6.5pt)[$E_("tot")$])
  line((px(3.45, x0l), py(0, y0t)), (px(3.45, x0l), py(1.35, y0t)), mark: (start: "stealth", end: "stealth"), stroke: (paint: ink, thickness: 0.55pt))
  content((px(3.78, x0l), py(0.65, y0t)), text(size: 6.5pt)[$E_("kin")$])
  // ===== 面板 (b) =====
  frame(x0r, y0t, false)
  content((x0r - 0.55, y0t + hplot + 0.28), text(size: 8pt)[(b)])
  squarewell(x0r, y0t)
  packet(x0r, y0t, 2.45, 3.75, 0.55, 2.3, green)
  packet(x0r, y0t, 0.5, 1.25, 0.5, 2.0, blue)
  packet(x0r, y0t, 1.1, 1.85, 0.34, 2.0, rgb("#d98c8c"), phase: 1.2)
  line((px(2.95, x0r), py(0.35, y0t)), (px(2.25, x0r), py(0.35, y0t)), mark: (end: "stealth"), stroke: (paint: luma(70), thickness: 0.55pt))
  content((px(2.95, x0r), py(3.0, y0t)), text(size: 6.5pt)[入射原子])
  line((px(2.72, x0r), py(2.8, y0t)), (px(3.1, x0r), py(1.6, y0t)), stroke: (paint: luma(80), thickness: 0.45pt), mark: (end: "stealth"))
  line((px(0.72, x0r), py(-5.4, y0t)), (px(0.72, x0r), py(1.35, y0t)), mark: (start: "stealth", end: "stealth"), stroke: (paint: ink, thickness: 0.55pt))
  content((px(1.15, x0r), py(-2.7, y0t)), text(size: 6.5pt)[$E_("tot")$])
  line((px(3.45, x0r), py(0, y0t)), (px(3.45, x0r), py(1.35, y0t)), mark: (start: "stealth", end: "stealth"), stroke: (paint: ink, thickness: 0.55pt))
  content((px(3.78, x0r), py(0.65, y0t)), text(size: 6.5pt)[$E_("kin")$])
  // ===== 面板 (c) =====
  frame(x0l, y0b, true)
  content((x0l - 0.55, y0b + hplot + 0.28), text(size: 8pt)[(c)])
  smoothwell(x0l, y0b)
  line((px(0.1, x0l), py(1.35, y0b)), (px(4.18, x0l), py(1.35, y0b)), stroke: (paint: luma(130), thickness: 0.45pt, dash: "dotted"))
  packet(x0l, y0b, 2.2, 3.35, 0.52, 2.2, green)
  packet(x0l, y0b, 0.82, 1.45, 0.46, 1.8, blue)
  packet(x0l, y0b, 1.25, 1.95, 0.32, 1.9, rgb("#d98c8c"), phase: 1.2)
  line((px(2.75, x0l), py(0.35, y0b)), (px(2.05, x0l), py(0.35, y0b)), mark: (end: "stealth"), stroke: (paint: luma(70), thickness: 0.55pt))
  // ===== 面板 (d) =====
  frame(x0r, y0b, false)
  content((x0r - 0.55, y0b + hplot + 0.28), text(size: 8pt)[(d)])
  let realpts = (
    (0.53, 4.75), (0.55, 2.2), (0.58, -0.6), (0.63, -3.8), (0.69, -5.7),
    (0.76, -5.9), (0.85, -4.55), (0.97, -3.0), (1.1, -1.85), (1.28, -1.05),
    (1.5, -0.55), (1.8, -0.26), (2.2, -0.12), (2.7, -0.055), (3.3, -0.025), (4.15, -0.01),
  ).map(((x, y)) => (px(x, x0r), py(y, y0b)))
  catmull(..realpts, stroke: (paint: red, thickness: 1.1pt))
  // 黄色公式框
  rect((px(0.85, x0r), py(2.85, y0b)), (px(3.45, x0r), py(4.45, y0b)), fill: rgb("#ffe36e"), stroke: none)
  content((px(2.15, x0r), py(3.65, y0b)), text(size: 6.4pt)[$V(z) = -frac(C_4, (z + L) z^3)$])
  rect((px(1.65, x0r), py(1.35, y0b)), (px(2.95, x0r), py(2.55, y0b)), fill: rgb("#ffe36e"), stroke: none)
  content((px(2.3, x0r), py(1.95, y0b)), text(size: 5.9pt)[$V(z) approx -C_3 \/ z^3$])
  rect((px(3.03, x0r), py(1.35, y0b)), (px(4.18, x0r), py(2.55, y0b)), fill: rgb("#ffe36e"), stroke: none)
  content((px(3.6, x0r), py(1.95, y0b)), text(size: 5.9pt)[$V(z) approx -C_4 \/ z^4$])
  // 左右箭头与区域标注
  line((px(2.85, x0r), py(0.9, y0b)), (px(2.0, x0r), py(0.9, y0b)), mark: (end: "stealth"), stroke: (paint: ink, thickness: 0.6pt))
  line((px(3.2, x0r), py(0.9, y0b)), (px(4.0, x0r), py(0.9, y0b)), mark: (end: "stealth"), stroke: (paint: ink, thickness: 0.6pt))
  content((px(2.25, x0r), py(0.25, y0b)), text(size: 5.6pt)[范德瓦耳斯])
  content((px(2.25, x0r), py(-1.5, y0b)), text(size: 5.6pt)[$(z << L)$])
  content((px(3.68, x0r), py(0.25, y0b)), text(size: 5.6pt)[卡西米尔–波尔德])
  content((px(3.68, x0r), py(-1.5, y0b)), text(size: 5.6pt)[$(z >> L)$])
  content((px(2.4, x0r), py(-3.8, y0b)), text(size: 6.2pt)[$L approx 10 "nm"$（对 He）])
}))

== 4　结论

弗里德里希·克瑙尔和奥托·斯特恩在 UzM 第 11 号论文中描述的实验旨在观察 He 和 $chem("H2")$ 束在掠入射条件下从刻线衍射光栅散射时的物质波衍射。他们能够观察到镜面般的反射，反射率随入射角减小和德布罗意波长增大而增大。但未能探测到衍射峰。该实验的现代重现于 2007 年在德国柏林马克斯·普朗克学会弗里茨–哈伯研究所完成。在概念上，现代装置与奥托·斯特恩实验室所用的装置一致。然而，其强分子束源和灵敏的电子轰击电离探测器胜过了 20 世纪 20 年代的对应设备。结合更好的真空系统和现代电子学，这使得观察完全分辨的 He 原子束衍射图样成为可能，包括直到第七级的衍射峰。可以认为，2007 年观察到的衍射图样正是克瑙尔和斯特恩曾期望看到的。

用现代设备得到的结果清楚表明，克瑙尔和斯特恩的实验构思良好；只要有足够的信号，它注定会成功。尽管奥托·斯特恩及其同事并不知道原子–表面相互作用会导致量子反射，因而在原子和分子从表面的相干散射中起关键作用，这一结论仍然成立。虽然他们在解理晶体表面衍射的背景下确实考虑了原子–表面相互作用，但对光栅却忽略了它。很可能弗里德里希·克瑙尔和奥托·斯特恩早在 Shimizu 首次确凿演示这种效应 [39] 之前 80 多年，就在无意中首次观察到了原子从固体表面的量子反射。具有讽刺意味的是，量子反射本身就是一种无法用粒子解释的波动现象。因此，对原子量子反射的观察为原子的德布罗意波提供了证据，而这正是奥托·斯特恩想要观察的。

*致谢*　我感谢我的长期合作者 Bum Suk Zhao 教授（韩国蔚山科学技术院，UNIST）。他的辛勤而出色的工作对于我们在这篇文章中描述的联合衍射实验的成功至关重要。我还要感谢 Peter Toennies 教授（德国哥廷根马克斯·普朗克动力学与自组织研究所）。作为我的论文导师，他教会了我进行分子束实验的艺术——这是奥托·斯特恩一个世纪前留下的遗产。此外，我感谢 Gerard Meijer 教授（德国柏林马克斯·普朗克学会弗里茨–哈伯研究所，FHI）使我能够在 FHI 从事分子束衍射实验。最后但同样重要的是，我感谢 Bretislav Friedrich 教授（德国柏林 FHI）就奥托·斯特恩及其遗产进行了许多富有启发的讨论，并感谢他和 Horst Schmidt-Böcking 教授（德国法兰克福歌德大学）为组织这次独一无二的奥托·斯特恩纪念活动所付出的努力。

== 参考文献

#refs[
#ref(1, [L. de Broglie, Recherches sur la théorie des quanta. Annales de Physique 10, 22–128 (1925)])
#ref(2, [F. Knauer, O. Stern, The Reflection of Molecular Beams. Zeitschrift für Physik 53, 779–791 (1929)])
#ref(3, [M. Eckert, Max von Laue and the discovery of X-ray diffraction in 1912. Ann. Phys. 524, A83–A85 (2012)])
#ref(4, [I. Estermann, O. Stern, Diffraction of molecular beams. Zeitschrift für Physik 61, 95–125 (1930)])
#ref(5, [I. Estermann, R. Frisch, O. Stern, Molecular ray problems. Experiments with monochromatic de Broglie waves of molecular beams. Physikalische Zeitschrift 32, 670–674 (1931)])
#ref(6, [O.R. Frisch, O. Stern, Handbuch der Physik, ed. by H. Geiger, K. Scheel, Vol. XXII, II. Teil (Negative und positive Strahlen), 2 edn. (Springer, Berlin, Germany, 1933), pp. 313–354])
#ref(7, [F. Knauer, O. Stern, Intensity measurements on molecular beams of gases. Zeitschrift für Physik 53, 766–778 (1929)])
#ref(8, [T.S. Kuhn, Interview of I.I. Rabi (1963). Available online at www.aip.org/history-programs/niels-bohr-library/oral-histories/4836])
#ref(9, [J.P. Toennies, H. Schmidt-Böcking, B. Friedrich, J.C.A. Lower, Otto Stern (1888–1969): the founding father of experimental atomic physics. Ann. Phys. (Berlin) 523, 1045–1070 (2011)])
#ref(10, [R. Frisch, O. Stern, Abnormality in the specular reflection and diffraction of molecular beams of crystal cleavage planes. I. Zeitschrift für Physik 84, 430–442 (1933)])
#ref(11, [J.E. Lennard-Jones, A.F. Devonshire, Diffraction and selective adsorption of atoms at crystal surfaces. Nature 137, 1069–1070 (1936)])
#ref(12, [G. Benedek, J.P. Toennies, Atomic Scale Dynamics at Surfaces: Theory and Experimental Studies with Helium Atom Scattering (Springer, Berlin, Germany, 2018)])
#ref(13, [P.R. Berman (ed.), Atom Interferometry (Academic Press, New York, 1997)])
#ref(14, [A.D. Cronin, J. Schmiedmayer, D.E. Pritchard, Optics and interferometry with atoms and molecules. Rev. Mod. Phys. 81, 1051–1129 (2009)])
#ref(15, [D.W. Keith, M.L. Schattenburg, H.I. Smith, D.E. Pritchard, Diffraction of atoms by a transmission grating. Phys. Rev. Lett. 61, 1580 (1988)])
#ref(16, [M.S. Chapman, et al., Optics and interferometry with Na2 molecules. Phys. Rev. Lett. 74, 4783 (1995)])
#ref(17, [O. Carnal, A. Faulstich, J. Mlynek, Diffraction of metastable helium atoms by a transmission grating. Appl. Phys. B 53, 88 (1991)])
#ref(18, [W. Schöllkopf, J.P. Toennies, Nondestructive mass selection of small van der Waals clusters. Science 266, 1345 (1994)])
#ref(19, [W. Schöllkopf, J.P. Toennies, The nondestructive detection of the helium dimer and trimer. J. Chem. Phys. 104, 1155 (1996)])
#ref(20, [R.E. Grisenti, et al., Determination of atom-surface van der Waals potentials from transmission-grating diffraction intensities. Phys. Rev. Lett. 83, 1755–1758 (1999)])
#ref(21, [W. Schöllkopf, R.E. Grisenti, J.P. Toennies, Time-of-flight resolved transmission-grating diffraction of molecular beams. Eur. Phys. J. D 28, 125 (2004)])
#ref(22, [M. Arndt, O. Nairz, J. Vos-Andreae, C. Keller, G. van der Zouw, A. Zeilinger, Wave-particle duality of C60 molecules. Nature 401, 680 (1999)])
#ref(23, [This apparatus was built in the 1990s in Prof. J.P. Toennies’s Dept. of Molecular Interactions in the Max-Planck-Institut für Strömungsforschung in Göttingen, Germany, and was relocated to the Fritz-Haber-Institut der Max-Planck-Gesellschaft in Berlin, Germany in 2005 where it has been in use since then])
#ref(24, [B.S. Zhao, S.A. Schulz, S.A. Meek, G. Meijer, W. Schöllkopf, Quantum reflection of helium atom beams from a microstructured grating. Phys. Rev. A 78, 010902(R) (2008)])
#ref(25, [H. Buchenau, E.L. Knuth, J. Northby, J.P. Toennies, C. Winkler, Mass spectra and time-of-flight distributions of helium cluster beams. J. Chem. Phys. 92, 6875 (1990)])
#ref(26, [J. Wang, V.A. Shamamian, B.R. Thomas, J.M. Wilkinson, J. Riley, C.F. Giese, W.R. Gentry, Speed ratios greater than 1000 and temperatures less than 1 mk in a pulsed He beam. Phys. Rev. Lett. 60, 696–699 (1988)])
#ref(27, [L.W. Bruch, W. Schöllkopf, J.P. Toennies, The formation of dimers and trimers in free jet 4He cryogenic expansions. J. Chem. Phys. 117, 1544–1566 (2002)])
#ref(28, [J.L. Heilbron, Interview of Immanuel Estermann (1962). Available online at www.aip.org/history-programs/niels-bohr-library/oral-histories/4593])
#ref(29, [M. Born, E. Wolf, Principles of Optics, 6th edn. (Cambridge University Press, Cambridge, 1997)])
#ref(30, [B.S. Zhao, G. Meijer, W. Schöllkopf, Emerging beam resonances in atom diffraction from a reflection grating. Phys. Rev. Lett. 104, 240404 (2010)])
#ref(31, [B.S. Zhao, H.C. Schewe, G. Meijer, W. Schöllkopf, Coherent reflection of He atom beams from rough surfaces at grazing incidence. Phys. Rev. Lett. 105, 133203 (2010)])
#ref(32, [H. Friedrich, G. Jacoby, C.G. Meister, Quantum reflection by Casimir-van der Waals potential tails. Phys. Rev. A 65, 032902 (2002)])
#ref(33, [R.B. Doak, A.V.G. Chizmeshya, Sufficiency conditions for quantum reflection. Europhys. Lett. 51, 381–387 (2000)])
#ref(34, [A. Mody, M. Haggerty, J.M. Doyle, E.J. Heller, No-sticking effect and quantum reflection in ultracold collisions. Phys. Rev. B 64, 085418 (2001)])
#ref(35, [S. Miret-Artés, E. Pollak, Scattering of He atoms from a microstructured grating: quantum reflection probabilities and diffraction patterns. J. Phys. Chem. Lett. 8, 1009–1013 (2017)])
#ref(36, [J. Petersen, E. Pollak, S. Miret-Artés, Quantum threshold reflection is not a consequence of a region of the long-range attractive potential with rapidly varying de Broglie wavelength. Phys. Rev. A 97, 042102 (2018)])
#ref(37, [G. Rojas-Lorenzo, J. Rubayo-Soneira, S. Miret-Artés, E. Pollak, Quantum reflection of rare-gas atoms and clusters from a grating. Phys. Rev. A 98, 063604 (2018)])
#ref(38, [G. Rojas-Lorenzo, J. Rubayo-Soneira, S. Miret-Artés, E. Pollak, Quantum threshold reflection of He-atom beams from rough surfaces. Phys. Rev. A 101, 022506 (2020)])
#ref(39, [F. Shimizu, Specular reflection of very slow metastable neon atoms from a solid surface. Phys. Rev. Lett. 86, 987–990 (2001)])
#ref(40, [T.A. Pasquini, et al., Quantum reflection from a solid surface at normal incidence. Phys. Rev. Lett. 93, 223201 (2004)])
#ref(41, [T.A. Pasquini, et al., Low velocity quantum reflection of Bose-Einstein condensates. Phys. Rev. Lett. 97, 093201 (2006)])
#ref(42, [V. Druzhinina, M. DeKieviet, Experimental observation of quantum reflection far from threshold. Phys. Rev. Lett. 91, 193202 (2003)])
#ref(43, [B.S. Zhao, G. Meijer, W. Schöllkopf, Quantum reflection of He2 several nanometers above a grating surface. Science 331, 892–894 (2011)])
#ref(44, [B.S. Zhao, W. Zhang, W. Schöllkopf, Non-destructive quantum reflection of helium dimers and trimers from a plane ruled grating. Mol. Phys. 111, 1772–1780 (2013)])
]

#block(width: 100%, above: 1.0em)[
  #set par(first-line-indent: 0em, justify: true, leading: 0.76em)
  #text(size: 8.8pt)[开放获取　本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）授权，允许以任何媒介或格式使用、共享、改编、分发与复制，只要适当注明原作者与来源、提供知识共享许可协议的链接，并说明是否作了改动。本章中的图像或其他第三方材料包含在本章的知识共享许可协议之内，除非在材料的致谢中另有说明。如果材料未包含在本章的知识共享许可协议之内，且您的预期用途不被法定条例允许或超出许可范围，则需要直接从版权所有者处获得许可。]
]
