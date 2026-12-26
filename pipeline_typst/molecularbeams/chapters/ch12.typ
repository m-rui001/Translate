#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 第 12 章　单次事件中电子动量与位置量子测量的精度极限
#byline([H. Schmidt-Böcking　S. Eckart　H. J. Lüdde　G. Gruber　T. Jahnke#footnote[核物理研究所，法兰克福大学，德国法兰克福 60438；理论物理研究所，法兰克福大学，德国法兰克福 60438。电子邮箱：hsb\@atom.uni-frankfurt.de；schmidtb\@atom.uni-frankfurt.de。]])

#abstract[
本文从实验者的角度，讨论在给定时刻对单个电子的动量和位置进行现代最先进的“量子测量”#footnote[这里所用的“量子测量”一词，是指测量从量子粒子的单次散射过程中产生的原子粒子的参数。]及其实验确定的精度极限#footnote[“在给定时刻”指恰在散射过程之后。（应当注意，反应过程的持续时间通常极短，约为阿秒量级。）]。我们通过实际已经完成的实验例子表明，在给定时刻量子粒子之间的一次反应中，只有出射粒子的动量能够以亚原子分辨率测量，而它们的位置则不能。动量与位置这两个共轭变量之间的这一根本差异，源于在单次事件测量中，只有总动量而非位置作为时间的函数守恒。我们强调，与普遍的看法不同，海森堡的“不确定性关系”（UR）[1] 并不限制单次事件测量中可达到的动量分辨率。因此，海森堡关于在单次事件测量中量子粒子的位置或动量（速度）只能高精度地测量其一的说法，与真实实验相矛盾。UR 只陈述对两个共轭变量进行大量重复单次事件测量时，平均统计涨落之间的一种关联。文中详细讨论了真实测量过程及其关于动量和位置的精度。
]

== 1　引言

奥托·斯特恩是真空运动原子和分子高分辨率动量谱学的先驱。1920 至 1922 年间，格拉赫和斯特恩在法兰克福完成了他们著名的 Stern-Gerlach（斯特恩-格拉赫）实验（SGE）。他们获得银原子的横向亚原子动量分辨率为 0.1 a.u. [2]。今天，现代最先进的光谱仪设备，例如 Scienta 电子谱仪 [3] 或 COLTRIMS 反应显微镜 C-REMI [4]，可以提供更好的分辨率。成像系统 C-REMI 甚至可以通过探测量子过程中出射的所有带电碎片的动量，符合测量多个粒子。于是，一次这样的单量子过程的完整纠缠动力学可以被可视化。然而，在这类高分辨率实验中，实验者无法获得关于粒子相对位置的任何直接信息。对于单个事件，量子反应中的绝对位置和相对位置都是不可测量的。本文的目的是通过给出实验例子，说明如海森堡 [1] 所讨论的单次事件散射测量中电子动量与位置的精度极限。

量子测量的目标，例如量子弹丸在真空中与靶原子的散射，是获得关于量子力学碰撞过程的信息。这样的测量怎样才能进行呢？实验者必须把弹丸和靶对象制备在动量确定、并尽可能也处于位置确定的状态中。这通常通过经典方法实现。如下文所示，弹丸和靶对象的动量态可以以亚原子精度制备，但在给定时刻的位置永远无法以原子尺度的精度控制。原因在于，真空中没有任何粒子能够在测量系统中完全静止，因此位置不随时间守恒。换句话说，实验者无法以亚原子精度预言碰撞的碰撞参数，碰撞参数是统计分布的。因此，必须把接二连三的大量单次事件测量累加起来，才能得到统计分布。

统计分布包含两个误差来源：第一，每个单次事件测量的系统误差。这实际上就是水平误差棒，它只由制备的质量和经典探测装置的质量决定。这个误差棒几乎不依赖于海森堡不确定性关系。第二，纵坐标值上的统计误差，它取决于探测到的事件数，而不依赖于单次事件测量的精度。所有单次事件测量的总和，即统计分布，才适合与理论比较。

量子实验中参数的精度极限是什么？探测装置只提供辅助值，再由此推测量子过程的信息。这类辅助值包括：碰撞发生的时间。它可以通过经典方法（见下文）以约 50 皮秒的精度确定。碰撞过程中可以发射电子和离子碎片，它们各自具有所谓的末态动量。发射之后，它们立即在谱仪装置中运动；在该装置中，带电量子粒子通过电磁力与宏观探测装置交换动量。最后，粒子撞击探测器，探测器可以放置在离碰撞区任意距离处。探测器测量到的辅助值是：探测器撞击位置和时间。典型情况下，它们的测量精度为 50 μm 和 50 皮秒。应当注意，这些辅助量使实验者能够推断粒子在探测装置中的轨迹，并从粒子轨迹确定实验室系中的末态动量（见下文）。

为了在单个事件中获得亚原子动量精度（实验室系），单次事件碰撞系统质心的速度矢量（即总动量）必须由制备方法已知。因此，守恒定律对于实现单次事件量子测量具有根本的重要性。只有当随时间变化的守恒性质在测量通常极短的持续时间内严格成立时，一个可观测量才能以亚原子精度被测量。总线性动量、总角动量和总能量守恒，但位置不守恒。于是，所有碎片的被测动量可以针对质心运动进行修正，因为总动量守恒。对于位置不存在守恒定律，因此位置测量中的大不确定性无法避免。因此，海森堡关于高分辨率位置测量是可能的、而且这种位置测量甚至是一切量子测量之基础的设想，与真实实验完全矛盾。

自 1927 年以来，已有大量论文在波动图像内讨论 UR 对量子测量的推论。据我们所知，还没有一篇文献从实验者的观点分析单次事件量子测量的约束和纯粹经典的实验极限。尽管海森堡在其论文 [1] 的引言中考虑了单个粒子的运动学和力学，以及在“给定时刻”测量单个电子的位置和速度（动量），但他的 UR（$Delta x dot Delta p >= ℏ$）只适用于大量重复单次事件测量中两个共轭变量的平均统计涨落，并且可以被看作是对未来粒子性质的预言。

因此，我们提出以下两条陈述：

#table(
  stroke: none,
  inset: (x: 0pt, y: 2pt),
  columns: (auto, 1fr),
  column-gutter: 0.55em,
  align: (right + top, left + top),
  [陈述 1．], [UR 适用于大系综的统计分布或重复测量，而不适用于单次事件测量的分辨率。],
  [陈述 2．], [单次事件测量只能提供粒子过去性质的信息，而绝不可能预言未来的性质，因为粒子对探测器的撞击会改变粒子的动量和位置状态。],
)

第一条陈述与先前重新审视这一讨论的工作一致。例如，Ballentine [5]、Park 和 Margenau [6] 以及 Briggs [7, 8] 都反驳了海森堡的单次事件解释，并得出结论说它只适用于由相似制备的系统组成的大系综。

哪些量子反应参数是可测量的，可达到的精度是多少？我们通过说明一个“真实”量子实验的概念来讨论这个问题。作为典型量子测量的范例，我们选择了电子或离子在气态靶原子上的散射，随后用现代“最先进”探测设备对所有反应碎片进行符合探测。

我们将讨论以下三点发现：

#table(
  stroke: none,
  inset: (x: 0pt, y: 2pt),
  columns: (auto, 1fr),
  column-gutter: 0.55em,
  align: (right + top, left + top),
  [1．], [可以测量所有出射带电碎片的末态动量。由于每次单次事件测量都要花费一些时间（从制备到探测），整个散射系统总动量随时间的守恒是真实测量中获得优异分辨率的关键性质。在短暂的测量期间，所有粒子的动量由于动量守恒定律而彼此“关联”，即它们在最终撞击经典探测器之前的整个时间内甚至处于动力学纠缠之中（参见文献 [7] 及其与本文相关的评论）。],
  [2．], [在量子反应中发射的单个自由运动电子的角动量似乎无法探测。然而，如果电子动能可以归属到某个确定的跃迁，那么量子态（的量子数）就可以推断出来。在离子-原子碰撞过程中，符合测量却可以提供单个粒子的角动量信息。在完全多粒子符合测量的情况下，当核碰撞平面被确定时，这种额外信息在某些情形中可以用来推断角动量，例如某些角动量态由于空间量子化只发射到特定区域，就像在斯特恩-格拉赫实验中那样（例如参见本文图 4 中的数据）。],
  [3．], [还可以从制备态和末态中所有粒子的被测动量精确确定电子激发能的大小，因为总能量也守恒（假定制备态中的弹丸和靶处于基态）。于是激发能就是初态与末态动能之差。],
)

与海森堡的说法相反，UR 并不限制单次量子测量中可达到的动量（速度）分辨率。UR 只间接影响这种测量的分辨率，因为它影响弹丸和靶原子碰撞前态的制备质量。Kennard 在 1927 年 [9] 就已强调过这一点，他从理论上考虑了散射电子在经典探测装置中的通过，并得出结论：

#notebox[
“在本文讨论的情形中，我们完全没有发现与经典结果的任何量子论偏差。这类简单情形中唯一的量子特征，在于由海森堡不确定性定律所规定的初值的原则性不确定性。”（原文：“In the cases discussed here, we did not find any quantum theoretical deviation from the classically calculated values. The only quantum influence in such cases originates from the effect that the preparation state values are indeterminate in accordance to Heisenberg’s Uncertainty Relation.”）
]

今天，关于统计解释与单次事件解释的争论仍未收敛（支持单次事件解释的论文以及反对这一解释的论文见 [5–16]）。

在接下来的各节中，我们讨论动量（速度）和位置单次事件测量的纯实验方面与实验精度极限，并给出例子：

#table(
  stroke: none,
  inset: (x: 0pt, y: 2pt),
  columns: (auto, 1fr),
  column-gutter: 0.55em,
  align: (right + top, left + top),
  [第 2 节：], [讨论单次事件测量的方案与时间演化，从测量的制备开始，接着是量子反应过程，最后以经典测量装置对带电碎片的探测结束。],
  [第 3 节：], [介绍用飞行时间（TOF）轨迹成像进行电子动量（速度）测量。我们基于实验结果，考虑电子的现实实验情景。],
  [第 4 节：], [通过多碎片符合技术确定单个电子的角动量态。],
  [第 5 节：], [讨论电子位置测量的实验极限。我们还表明，海森堡关于 γ 显微镜的“思想实验”是不可行的。],
  [第 6 节：], [考虑自由运动单电子动量与位置测量精度的乘积。给出了在撞击探测器瞬间以一步法同时测量自由运动电子动量和位置的新实验技术。在这种方法中，电子动量与探测器撞击位置实验误差棒的乘积可以比 $ℏ$ 小若干个数量级。],
)

== 2　量子测量方案

我们考虑这样的实验：弹丸束在超高真空中与气态靶相交，以确保受控的单次事件条件，即每个测量周期内只发生一次反应过程。由于量子测量的统计性质（要给出统计分布），人们必须把许多弹丸制备在“几乎相同”的碰撞前态，并把许多靶对象制备在受控的“几乎相同”的动量和位置态。在制备碰撞前态时，“几乎相同”意味着这种制备仍受到海森堡 UR 对大量系综弹丸和靶的动量与位置涨落宽度的限制。例如，在离子-原子碰撞中，实验者无法精确调整碰撞参数以获得相同的偏转角。碰撞参数的选择纯粹是统计性质的。因此，实验必须用许多这样的单个弹丸和靶对象反复进行。最后，对巨量单次事件求和，实验者便获得一个统计分布，从而能够提取末态涨落宽度（借助理论，还能提取量子力学性质或波函数的性质）。

=== 2.1　量子测量的时间演化

图 1 给出了单次事件量子实验的方案以及这样一个完整量子测量过程的时间演化。测量可分为三个相继阶段：制备时间（碰撞前阶段，A 区）、反应时间（B 区），以及反应之后、反应产物撞击探测器之前的时间（碰撞后阶段，C 区）。在实验者看来，宏观制备阶段 A（碰撞前）以及宏观谱仪系统 C（碰撞后）中粒子的动量和轨迹都可以用经典物理定律处理。非常微小的反应区域 B（典型尺度为原子到微米量级）是纯粹的量子力学区域，必须相应地处理。B 区中的动力学无法由实验者直接观测。A 区和 C 区的经典行为在理论上由伴随论文 [7, 8] 的成像定理予以证明。这一结果表明，在传播到宏观距离或从宏观距离传播之后，量子波函数的位置变量和动量变量服从经典关系。

#figcetz("1", [量子测量的时间演化。A 表示弹丸 (1) 与靶 (2) 相互作用之前的时间间隔；B 是量子散射过程 (3) 发生（于时刻 $t_0$）的极短时间间隔；C 是出射的反应粒子 (4) 在经典探测装置内飞行的时间间隔。粒子最终在探测器 (6) 上被探测到。探测器产生一个电子信号 (7)（典型持续时间为纳秒量级），提供关于量子散射事件的时间信息，该信息以电子方式存储在计算机 (8) 中。], canvas({
  import draw: *
  // 时间轴
  line((0.4, 2.15), (13.9, 2.15), mark: (end: "stealth"), stroke: 0.7pt)
  content((13.65, 1.75), text(size: 7.5pt)[时间])
  // 区域分隔与标注
  line((4.35, 0.75), (4.35, 3.3), stroke: (dash: "dashed", paint: luma(140), thickness: 0.5pt))
  line((5.85, 0.75), (5.85, 3.3), stroke: (dash: "dashed", paint: luma(140), thickness: 0.5pt))
  content((2.3, 3.55), text(size: 8pt, weight: "bold")[A　制备阶段])
  content((5.1, 3.55), text(size: 8pt, weight: "bold")[B　反应])
  content((9.3, 3.55), text(size: 8pt, weight: "bold")[C　碰撞后（经典探测装置）])
  // 弹丸 (1)
  line((0.8, 2.6), (4.0, 2.6), mark: (end: "stealth"), stroke: 0.8pt)
  content((1.6, 2.85), text(size: 7.5pt)[弹丸 (1)])
  // 靶 (2)
  circle((4.6, 2.15), radius: 0.12, fill: luma(60))
  line((4.6, 1.6), (4.6, 2.0), stroke: 0.8pt, mark: (end: "stealth"))
  content((4.35, 1.58), text(size: 7.5pt)[靶 (2)], anchor: "east")
  // 反应 (3)
  for a in range(0, 8) {
    let ang = a * 45deg
    line((5.1, 2.15), (5.1 + 0.32 * calc.cos(ang), 2.15 + 0.32 * calc.sin(ang)), stroke: 0.55pt)
  }
  content((5.55, 1.30), text(size: 7.5pt)[(3)　$t_0$], anchor: "west")
  // 出射粒子 (4)
  line((5.5, 2.2), (11.6, 2.75), stroke: (paint: rgb("#1f5fa8"), thickness: 0.75pt, dash: "dashed"), mark: (end: "stealth"))
  line((5.5, 2.1), (11.6, 1.75), stroke: (paint: rgb("#b03a2e"), thickness: 0.75pt, dash: "dashed"), mark: (end: "stealth"))
  content((8.5, 2.95), text(size: 7.5pt, fill: rgb("#1f5fa8"))[出射反应粒子 (4)])
  // 探测器 (6)
  line((11.75, 1.35), (11.75, 3.0), stroke: 1.6pt + luma(50))
  content((12.05, 3.15), text(size: 7.5pt)[探测器 (6)])
  // 电子信号 (7)
  rect((12.0, 0.55), (14.55, 1.35), stroke: 0.5pt + luma(120), radius: 0.05)
  content((12.25, 1.13), text(size: 6.5pt)[信号 (7)])
  line((12.25, 0.75), (12.55, 0.75), (12.65, 1.15), (12.78, 0.62), (12.93, 0.82), (13.4, 0.78), (14.35, 0.78), stroke: (paint: rgb("#1f5fa8"), thickness: 0.9pt))
  // 计算机 (8)
  rect((12.1, 3.35), (14.05, 4.15), stroke: 0.6pt + luma(90), radius: 0.05)
  content((13.07, 3.75), text(size: 7.5pt)[计算机 (8)])
  line((11.95, 2.15), (12.1, 3.35), stroke: (dash: "dashed", paint: luma(120), thickness: 0.5pt), mark: (end: "stealth"))
}))

反应中发射的反应产物在 C 区与宏观测量装置相互作用。在宏观装置中，它们可以被视为具有经典确定动量（沿经典轨迹运动）的经典粒子，因为它们在 C 区实际上只通过施加的电谱仪场或磁谱仪场与测量装置交换动量。碎片与谱仪中剩余气体之间的任何相互作用都可以排除，因为真空压强非常低（典型地低于 $10^(-8)$ 毫巴）。在宏观探测装置的末端，位置灵敏探测器在实验室系中测量每个碎片的撞击位置，并分别测量每个碎片的撞击时间（如果需要，所有碎片都可以符合测量）。正如 Popper [17] 所指出的，完成一次测量之后，实验者总是为每个单次事件确定“过去”的运动学参数，而 UR 则对大量重复单次事件测量结果的统计分布作出对未来的预言。

== 3　用飞行时间（TOF）轨迹成像进行电子动量（速度）测量

=== 3.1　动量（速度）测量的实验方案

下面我们描述采用动量成像方法对电离过程产生的带电粒子进行量子测量。离开反应区 B 后（见图 1，时刻 $t_0 + 1 "ns"$），带电碎片开始在 C 区沿具有经典确定动量的“准经典”轨迹运动（见文献 [7, 8]），因为在 C 区它们几乎只通过经典力与谱仪交换动量。从反应点起可以忽略量子力学碰撞后相互作用的距离 $d$，可以通过比较相互作用力的强度，即动量交换的大小，来粗略估计。在 B 区，电子与离子之间的力占主导；在 C 区，谱仪场施加在带电粒子上的力占主导。这是因为电子与离子之间的力依赖于它们的距离 $d$。假定离子是单电荷的，则电子-离子力为 $F_("ion") = e^2 \/ d^2$（原子单位）。对于 $d = 1000$ a.u.，得到 $F_("ion") = 10^(-6)$ a.u.；对于 $d = 1$ μm，得到 $F_("ion") = 2.8 times 10^(-9)$ a.u.。测量装置场中的经典力强度可以由谱仪中的电场强度估计。该场典型地大于 10 V/cm，因此对电子而言，起作用的谱仪力为 $F_("eS") > e dot 10 "V/cm" = 1.92 times 10^(-9)$ a.u.。因此，对于大于几十微米的距离 $d$，电子-离子力强度可以忽略，出射碎片只与谱仪场相互作用，由于动量守恒（带电碎片与谱仪发生纠缠）而给出确定的经典轨迹。碎片在谱仪中的动量变化以及由此决定的经典轨迹，取决于电磁场设计和碎片的末态动量 $bold(p)_("fn")$。

静电场把电子和带正电的离子碎片加速到相反方向。碎片最终由放置在相反方向的两个位置灵敏、时间灵敏探测器探测（图 2 只画出一个方向）。由于谱仪对带正电和带负电的粒子提供近乎 $4 pi$ 的探测效率，它能够捕获反应过程在动量空间中的完整图像。

于是，发射碎片的末态动量测量可以通过精确确定 C 部分经典探测装置中的粒子轨迹来实现。要确定每个粒子的完整经典轨迹，只需测量经典位置参数 $bold(r)_0 = (x_0, y_0, z_0)$ 和 $bold(r)_("fn") = (x_("fn"), y_("fn"), z_("fn")$ 以及时间 $t_0$ 和 $t_("fn")$（见图 2）。两个时间参数都可以用约 50 皮秒的精度确定：$t_0$ 可以通过使用时间聚束的弹丸束测量，$t_("fn")$ 则通过使用“最先进”的经典探测装置 [4] 测量。靶位置和探测器上的撞击位置可以以优于 50 μm 的精度测量（甚至可以达到 10 μm）。若已知（或已校准）电磁场位形并测量了上述参数，碎片的末态动量矢量就可以用简单的经典方程 [4] 轻松推得。尽管所有辅助参数都只能用宏观精度测量，电子和离子的动量（速度）却可以获得亚原子分辨率。

#figcetz("2", [经典谱仪中带电量子粒子的轨迹成像技术方案 [4]。电子动量矢量（蓝色箭头）即所谓“末态动量”，是电子相对于反应过程质心系统从碰撞过程中发射时具有的动量。], canvas({
  import draw: *
  // 装置外框
  rect((1.1, 1.1), (12.4, 5.1), stroke: (paint: luma(150), thickness: 0.5pt, dash: "dotted"), radius: 0.08)
  // 超声气体射流
  line((4.9, 5.05), (4.9, 3.15), mark: (end: "stealth"), stroke: (paint: rgb("#1f5fa8"), thickness: 0.9pt))
  content((4.9, 5.45), text(size: 7.5pt)[超声气体射流])
  content((8.0, 4.72), text(size: 7pt)[测量 $x_0, y_0, z_0 + t_0$\ $(Delta x_0, Delta y_0, Delta z_0 + Delta t_0)$])
  line((4.9, 3.0), (6.0, 4.05), stroke: (paint: luma(130), thickness: 0.45pt, dash: "dashed"))
  // 入射粒子束
  line((0.45, 2.1), (4.55, 2.95), mark: (end: "stealth"), stroke: (paint: rgb("#c58b00"), thickness: 0.9pt))
  content((2.2, 1.72), text(size: 7.5pt)[入射粒子束])
  // 相互作用点
  circle((4.9, 3.0), radius: 0.09, fill: luma(40))
  // 电子动量矢量（蓝色）
  line((4.9, 3.0), (6.05, 3.65), mark: (end: "stealth"), stroke: (paint: rgb("#1f5fa8"), thickness: 1.0pt))
  content((5.95, 3.95), text(size: 7.5pt, fill: rgb("#1f5fa8"))[电子动量])
  // 电子轨迹
  line((4.9, 3.0), (6.4, 3.35), (8.2, 3.15), (10.1, 3.0), (11.65, 3.15), stroke: (paint: rgb("#1f5fa8"), thickness: 0.85pt, dash: "dashed"))
  content((8.65, 2.65), text(size: 7.5pt, fill: rgb("#1f5fa8"))[电子轨迹])
  // 电场 + 磁场区域
  rect((6.6, 1.65), (10.35, 4.55), stroke: (paint: luma(160), thickness: 0.55pt, dash: "dashed"), radius: 0.06)
  for k in (0, 1, 2, 3) {
    line((7.05 + k * 1.0, 1.8), (7.05 + k * 1.0, 4.4), stroke: (paint: luma(180), thickness: 0.45pt))
  }
  content((8.45, 1.35), text(size: 7.5pt)[电场＋磁场])
  // 成像探测器
  line((12.15, 1.75), (12.15, 4.45), stroke: 1.8pt + rgb("#b03a2e"))
  content((12.75, 4.55), text(size: 7.5pt)[成像探测器])
  content((12.85, 1.45), text(size: 6.8pt)[测量 $x_("fn"), y_("fn"), z_("fn") + t_("fn")$\ $(Delta x_("fn"), Delta y_("fn"), Delta z_("fn") + Delta t_("fn"))$])
  line((11.7, 3.15), (12.15, 3.15), stroke: (paint: rgb("#1f5fa8"), thickness: 0.7pt), mark: (end: "stealth"))
  // 坐标轴
  line((1.5, 0.65), (2.35, 0.65), mark: (end: "stealth"), stroke: 0.55pt)
  line((1.5, 0.65), (1.5, 1.45), mark: (end: "stealth"), stroke: 0.55pt)
  content((2.5, 0.62), text(size: 6.5pt)[$x$])
  content((1.48, 1.58), text(size: 6.5pt)[$y$])
  content((1.15, 0.42), text(size: 6.5pt)[$z$（出平面）])
}))

C-REMI [4] 就是这样一种“最先进”的动量成像装置。图 3 给出了这种探测方案的示意。反应发生在弹丸束与靶束（例如内部极冷的超声气体射流）的微小交叉区域内。图 3 中的蓝色和红色曲线表示离子碎片（红线）和电子（蓝线）在谱仪中的经典轨迹。借助电场和磁场，几乎所有碎片都被投影到位置灵敏探测器上，从而获得很高的多符合探测效率。

#figcetz("3", [C-REMI 的方案 [4]，它能够以 $4 pi$ 立体角符合成像所有发射的带电粒子（离子：红色轨迹；电子：蓝色轨迹）。弹丸束在 C-REMI 中心与超声气体射流（从下方）相交，引发量子反应过程。施加的电场叠加上磁场（见棕色线圈），把所有带电碎片／电子投影到位置灵敏和时间灵敏探测器上。], canvas({
  import draw: *
  // 腔室
  rect((2.2, 1.15), (12.2, 5.05), stroke: 0.6pt + luma(110), radius: 0.1)
  // 磁场线圈（上下）
  rect((4.1, 5.15), (10.3, 5.55), stroke: 0.6pt + rgb("#8b5a2b"), fill: rgb("#f3e6d8"), radius: 0.15)
  rect((4.1, 0.65), (10.3, 1.05), stroke: 0.6pt + rgb("#8b5a2b"), fill: rgb("#f3e6d8"), radius: 0.15)
  content((7.2, 5.78), text(size: 7.5pt, fill: rgb("#7a4a1d"))[磁场线圈])
  // 下方标签右移，避开穿过线圈的超声气体射流箭头
  content((7.45, 0.36), anchor: "west", text(size: 7.5pt, fill: rgb("#7a4a1d"))[磁场线圈])
  // 电场透镜
  for k in (0, 1, 2, 3, 4) {
    line((4.6 + k * 1.15, 1.55), (4.6 + k * 1.15, 4.65), stroke: (paint: luma(175), thickness: 0.7pt))
  }
  content((7.2, 4.8), text(size: 7.5pt)[电场透镜])
  // 离子探测器（左侧蓝圆）
  circle((2.25, 3.1), radius: 0.75, stroke: 0.8pt + rgb("#1f5fa8"), fill: rgb("#dce9f7"))
  content((1.35, 2.15), text(size: 7pt, fill: rgb("#1f5fa8"))[离子探测器])
  // 电子探测器（右侧红板）
  rect((11.95, 1.75), (12.35, 4.45), stroke: 0.7pt + rgb("#b03a2e"), fill: rgb("#f6dcd8"))
  content((12.55, 4.65), text(size: 7pt, fill: rgb("#b03a2e"))[电子探测器])
  // 超声气体射流
  line((7.2, 0.15), (7.2, 2.65), mark: (end: "stealth"), stroke: (paint: rgb("#1f5fa8"), thickness: 0.85pt))
  content((7.45, 1.38), box(fill: white, inset: 1pt)[#text(size: 7.2pt)[超声气体射流]], anchor: "west")
  // 入射粒子束
  line((3.0, 1.55), (11.2, 4.35), mark: (end: "stealth"), stroke: (paint: rgb("#c58b00"), thickness: 0.9pt))
  content((3.75, 1.38), box(fill: white, inset: 1pt)[#text(size: 7.5pt, fill: rgb("#9a6c00"))[入射粒子束]])
  // 相互作用点
  circle((7.2, 3.1), radius: 0.1, fill: luma(35))
  // 离子轨迹（红）向左
  line((7.2, 3.1), (5.7, 3.55), (4.1, 3.4), (2.95, 3.1), stroke: (paint: rgb("#b03a2e"), thickness: 0.8pt), mark: (end: "stealth"))
  content((4.6, 3.82), text(size: 7pt, fill: rgb("#b03a2e"))[离子轨迹])
  // 电子轨迹（蓝）向右
  line((7.2, 3.1), (8.6, 2.65), (10.1, 2.8), (11.9, 3.1), stroke: (paint: rgb("#1f5fa8"), thickness: 0.8pt), mark: (end: "stealth"))
  content((9.1, 2.35), text(size: 7pt, fill: rgb("#1f5fa8"))[电子轨迹])
}))

在讨论真实实验情景之前，我们首先相对于原子系统中的标准尺度，定义单次事件量子测量中“好”分辨率与“差”分辨率。原子参数的标准尺度由氢原子中电子的经典特征定义。经典 K 壳层半径为 $r_K = 5.29 times 10^(-9)$ cm，用来定义长度的原子单位（a.u.）。氢原子 K 壳层中电子的经典速度为 $v_K = 2.18 times 10^8$ cm/s，定义 1 a.u. 的速度。氢原子 K 壳层中电子的经典动量为 $p = m_e v_K = 1$ a.u.。时间的原子单位定义为氢 K 壳层半径除以相应电子速度，即 $5.29 times 10^(-9)$ cm 除以 $2.18 times 10^8$ cm/s，给出 24 阿秒。此外，电子电荷 $e$ 和质量也设为 1 a.u.，因此 $ℏ$ 也等于 1 a.u.。

于是，相对于这些原子单位来定义单次事件量子测量的分辨率，就显得非常合理。“好”的亚原子分辨率约为 1 a.u. 的百分之几，“非常好”的分辨率约为千分之一甚至更好。差的分辨率则大于 1 a.u.。

=== 3.2　电子动量（速度）测量及其可达分辨率

这里针对两个量子过程讨论动量（速度）可达到的实验精度。第一个是转移电离过程

#dmath[$10 "keV" chem("He^2+") + chem("He") => chem("He^1+") + chem("He^2+") + e,$]

由 Schmidt 等人 [18] 研究。该实验旨在寻找电子流中的涡旋，这些涡旋应当能在出射电子的速度／动量分布中看到。为了在电子动量分布中显现这种效应，单次事件需要很高的实验动量分辨率（$delta p = 0.01$ a.u.）。此外，必须与出射离子作符合测量，以便确定碰撞过程中准分子的取向。这是通过 C-REMI 方法实现的。在这种慢碰撞过程中，会形成准分子轨道，电子通过少数选定的角动量态被提升到连续谱。

图 4 给出了测得的电子动量分布，以及所达到的单次事件分辨率 $delta p$（黑色方块）和一个动量涨落宽度 $chevron.l p chevron.r$ 的例子（它随电子能量变化）。应当注意，在 Schmidt 等人的这个实验中，由于其他实验要求，电子探测器到交叉区域（气体射流-弹丸束）的距离只有 3 cm。这样短的距离限制了动量分辨率，因为 TOF 非常短。尽管如此，仍获得了 0.01 a.u. 的分辨率。这个分辨率可以通过增加该距离来改善。

为了展示 C-REMI 对电子动量的高分辨能力，这里讨论一个数值例子，一种“思想实验”，即电子撞击使 He 电离的过程

#dmath[$e + chem("He") => chem("He^1+") + 2e.$]

今天这样的实验是可行的。

附录 A 描述了所需的电子束质量的制备，它使弹丸能够具有所需的高动量精度。为了获得所需的优异“飞行时间”TOF 分辨率，探测器应尽可能远离 B 区，即谱仪应尽可能大。

#figimg("4", "ch12_f04.png", [a 在核碰撞平面内测得的电子速度分布，以弹丸速度 $v_p = 0.63$ a.u. 为单位，对应小核散射角 $< 1.25$ mrad。b 垂直于核碰撞平面。c、d 相应的理论预言。以弹丸速度 $v_p = 0.63$ a.u. 运动的电子动量为 0.63 a.u. [18]。单次事件的实验分辨率 $delta p = 0.01$ a.u. 对应于大约 1 meV 的能量分辨率。], width: 72%)

对于区域 C 内的轨迹长度（从 B 区到电子探测器表面）为 2 m，轨迹测量的角分辨率约为弹丸束与靶束交叉宽度之和加上探测器位置分辨率，再除以轨迹长度。该比值约为 $2 dot 50 "μm" \/ 200 "cm" approx 0.5 times 10^(-4)$。这个几何比值限制了 $x$ 和 $y$ 方向的横向动量分辨率。纵向动量分辨率（$z$ 方向）取决于 TOF 分辨率。以 2 a.u. 动量运动的电子速度为 $4.38 times 10^(+8)$ cm/s，它在 C 区内的总 TOF 为 $200 "cm" \/ 4.38 times 10^(+8) "cm/s" = 450 "ns"$。因此相对 TOF 分辨率 $Delta "TOF" \/ "TOF"$ 约为 $10^(-4)$，对于动量为 2 a.u. 的电子，总体动量精度为 $2 times 10^(-4)$ a.u.。

我们想指出，在 C-REMI 中测量的是运动粒子的速度和质量，由此直接得到动量。速度在宏观上很大，因此可以用宏观经典 TOF 装置直接测量。海森堡也考虑了测量原子中束缚电子的速度（动量）。他的方法将在附录 B 中与通过康普顿散射过程测量束缚电子动量的可能性一起讨论。

== 4　单电子角动量的测量

任何束缚电子通常除了自身的自旋之外，还具有轨道角动量。由于自旋-轨道耦合，原子中的所有电子形成一个整体，提供量子化的总角动量。如果实验者只能测量一个出射电子的动量（所谓单参数测量），那么实验者几乎无法对电子原先束缚于其中的量子态作出任何陈述。在单参数测量的情况下，只能从大量相同电离过程的电子动量分布，对多极分布的类型以及所涉及的角动量转移作出陈述。因此，在量子反应中发射的单个自由运动电子的角动量似乎无法探测。

然而，如果电子动能可以归属到确定量子态之间的单个跃迁，那么其量子数就可以推断出来。此外，在离子-原子碰撞过程中，在完全多粒子符合测量的情况下，当核碰撞平面也被确定时，这种额外信息在某些情形中可以用来推断单个出射电子的角动量态。在慢离子-原子碰撞过程中，碰撞期间会形成准分子电子轨道，它们相对于核-核散射平面具有锐利的角量化。于是不同的角动量态由于空间量子化只发射到不同区域，就像在斯特恩-格拉赫实验中那样（例如参见本文图 4 中的数据）。例如，如果在转移电离过程中电子从这些准分子态跃迁到连续谱 [18]，那么垂直于核-核散射平面的 $x$-$y$ 平面中的电子会以离散的横向动量发射（图 4），并且图 4 中不同的准分子轨道，例如 1 和 2，可以清楚地加以区分。正如在斯特恩-格拉赫实验中一样，这些离散的横向动量对应于某些角动量态，它们可以在符合测量中被辨别出来。

这清楚地证明（图 4：实验与理论的比较），在符合实验中，准分子态的方向量子化变得可测量，因此在选定的碰撞系统中，单个出射电子的角动量态也可以被确定。

== 5　电子位置测量及可达分辨率

海森堡把给定时刻单个电子位置的测量描述为任何参数测量的基础。他提出通过探测两个相继时刻的电子位置来测量速度。他用思想实验解释了自己关于位置测量的观点：“如果要想理解‘粒子的位置’，例如电子（相对于测量参考系）的位置的定义意味着什么，就必须描述明确规定的实验途径，说明如何测量‘电子的位置’；否则位置的定义就没有意义。”他接着说：“这样的实验途径并不缺乏，它们可以以无限的精度测量‘电子的位置’。”（第 174 页）[1]。因此，由于观测是不连续的，他把轨迹看成一条不连续的路径。在第 185 页他接着说：“我相信，经典轨迹的外观正是通过其观测而显现出来的。”

海森堡提出使用所谓的 γ 显微镜来测量量子对象（例如电子）在给定时刻的位置。他断言 [1]：“光学显微镜的分辨率只受光的波长限制。使用短波长的 X 射线，分辨率应当没有限制。”这种光子显微镜测量的方案只能在波动图像中解释（因此必须探测许多光子）。但必须确保在测量的曝光时间内对象不改变其位置。借助这样的显微镜（透镜组合），可以放大微小物体并把它们的像投影到探测器（例如照相底片）上。物体上的位置与探测器上的位置之间存在一一对应（只在横向平面内有效）。因此，借助透镜，非常小的量子对象上的相对位置可以被放大，从而变得可观测。应当注意，要把原子的几何尺寸（直径约 $10^(-8)$ cm）放大，并同时把分子中原子的相对位置放大到 1 mm 的宏观尺寸，这种“显微镜”装置的放大倍数必须超过 $10^6$。

海森堡确信，如果光的波长足够短以分辨亚原子结构，那么使用这种光学显微镜技术，电子在给定时刻的位置甚至可以以“终极”精度测量#footnote[有若干原因使海森堡所谓的 γ 显微镜无法在给定时刻以所需的 $10^(-10)$ cm 或更好分辨率测量原子内某个选定电子的位置：第一，由于 γ 脉冲的焦点是宏观尺寸（大于 1 μm²），γ 脉冲的散射光子会与原子或分子中的不同电子相互作用，测量原则上无法辨认哪些光子是在那一个特定电子上散射的。第二，波长为 $10^(-10)$ cm（或 $h nu = 1.2$ MeV）的光子被电子散射的康普顿截面小于 $10^(-25)$ cm²。因此，每阿秒脉冲在 1 μm² 焦点内需要超过 $10^(+19)$ 个光子，才能在这个电子上散射约 100 个光子。这样的光子脉冲所携带的能量功率相当于太阳总能量发射的 1%。第三是技术原因：γ 显微镜需要针对 1 MeV 光子的高精度透镜系统，把 1 μm² 的焦点尺寸放大，以使宏观探测器上不同的电子可以区分。海森堡还提出使用高能 α 粒子作为散射弹丸（因为它们的德布罗意波长更短）来建造超高分辨率显微镜，甚至估计可达 $10^(-12)$ cm 的位置分辨率。他在第 175 页写道：“当两个非常快的粒子在极短的时间间隔 $Delta t$ 内相继在同一个电子上散射时，两次碰撞位置之间的距离为 $Delta l$。根据已对 α 粒子观测到的散射定律，我们可以得出结论：如果 $Delta t$ 能做得足够小、α 粒子足够快，那么 $Delta l$ 可以小到 $10^(-12)$ cm。”对于几 MeV 的 α 粒子束，这要求束中 α 粒子之间的相对距离约为 $10^(-11)$ cm。α 粒子的这一相对距离比氢分子中通常的核间距小约一千倍。相对距离为 $10^(-11)$ cm 的 α 粒子会以巨大的库仑斥力相互排斥，产生 α 束巨大的不可控横向动量。]。“给定时刻”总是指一个曝光时间期，在此期间运动电子的位置必须被视为“冻结”的。对于电子探测，这样的时间期必须短于一阿秒。

因此，为了用 γ 显微镜获得亚原子分辨率的电子位置图像，就必须在一阿秒的“曝光”时间内使许多光子在同一个电子上散射（因为电子以约光速 1% 的典型速度运动）。由于这些 γ 散射截面（康普顿散射）是核尺度的，一阿秒内的光子脉冲强度必须超过每脉冲 $10^19$ 个光子，且聚焦在直径 1 μm 的焦点内。这种测量还有一个问题：实验者无法控制光子在靶原子或分子的哪个电子上散射。这两种效应使这样的 γ 显微镜测量在物理上不可行。

此外，如上所述，每个康普顿散射过程对电子态都是破坏性的，因此电子态会立即改变。这种向电子传递动量、并从而随后改变电子位置的扰动效应，玻尔 [19] 已经认识到。这些论据表明，海森堡的 γ 显微镜不适合测量电子在给定时刻的位置。

在一阿秒曝光时间内，由于截面极小，同一个电子上至多可能散射一个光子。因此，实验者通过康普顿散射获得的唯一信息就是只探测到一个光子，提供一个动量矢量。即使这个光子动量矢量以亚原子精度测量，反应位置也永远无法仅从这个矢量以优于散射前靶位置制备精度的精度推断出来。

相比之下，重核或原子的位置测量可以用 γ 显微镜进行，因为原子或原子核的速度通常小一万倍。因此，即使对于几飞秒的曝光时间，重粒子的位置也可以被视为“冻结”的。目前，分子中重原子的这类相对位置测量已经常规地用 FEL X 射线脉冲 [20] 进行，可达到约 5 Å 的横向位置分辨率。用冷冻电子显微镜 [21] 可以达到约 3 Å 的稍好分辨率。

人们可能期望，在进行多符合测量，即以优异分辨率测量同一反应的若干碎片的动量矢量时，可以通过重建所有动量矢量的交点来推断反应发生的位置。即使所有碎片在探测器上的撞击位置都能以原子位置分辨率测量，动量矢量仍然具有有限的角不确定性，这又受到靶制备的限制。由于探测装置的宏观尺寸，即使这些矢量的角不确定性极小，也会破坏在实验室系中对反应区域进行的任何精确位置测量。

== 6　自由运动单电子实际测量中动量精度与位置精度的乘积

教科书中给出的、关于同时测量电子位置与动量（波动图像）的不确定性关系（UR）的典型演示实验，是把这个“波”散射到一个窄缝上（第一步）。散射波在屏幕上产生电子波的干涉图样（第二步）。按照大多数教科书的说法，这些电子的位置与动量只能以这样的两步方式测量：第一步由缝宽测量位置，第二步由屏幕上的干涉图样测量动量。电子在理论上由狭缝前后不同的波函数描述：通过狭缝之前，电子被描述为具有确定动量本征值但在 $x$ 位置未局域化的平面波；恰在狭缝之后，电子被描述为在位置和动量上具有一定分布的波包。因此，在前往屏幕的途中，电子处于一个不是动量算符本征态的状态。在两个时间步骤中，UR 都得到满足。这是两个算符不对易的结果。因此，波函数受到扰动，并在第二步测量（动量测量）中产生概念上不可避免的不确定性。从许多单次事件测量的横向动量分布中的干涉结构，可以确定德布罗意波长 $lambda$，从而确定电子动量 $p$。

现在我们来估计，采用现代最先进的探测装置，在单次事件过程中两个精度宽度的乘积 $Delta x dot Delta p_x >= ℏ$ 可以做到多小。我们特别关心实验位置分辨率与实验动量分辨率的乘积是否可以做到小于 $ℏ$。凭借今天的探测技术，对于单电子探测，两步探测方案可以用准一步探测方案代替：把窄缝“升级”为非常小的像素探测器，它同时测量撞击位置和时间。于是我们考虑单个运动电子撞击位置灵敏探测器时刻的动量和位置。可以构造这样的探测器，它能以几 a.u. 的精度测量电子在探测器上的撞击位置，$delta x y = 2$ a.u.（见附录 C）。在单次事件中，这个探测器在电子撞击瞬间还提供一个非常快的电子信号（时间分辨率 $< 50$ 皮秒），给出关于电子速度的精确信息。此外，如果电子从那里发射的相互作用区域位置和相互作用时间已知到宏观精度，就可以确定电子的飞行时间 TOF。精确知道发射点到探测器的距离 $d$（例如 $d = 2$ m 和 $d = 0.1$ mm），就可以精确计算电子速度：假设测得的 TOF 例如为 $456.6 plus.minus 0.1$ ns，而 $d$ 为 $200.00 plus.minus 0.01$ cm，则电子速度为 $v_e = 2 dot 200.00 "cm" \/ 456.6 "ns" = 4.3800 times 10^(+8)$ cm/s，误差棒为 $plus.minus 0.025%$。把速度换算为 a.u.，得到 $v_e = p_z = 2.0021 plus.minus 0.001$ a.u.（$p_z$ 是飞行方向上的电子动量）。在垂直方向上，动量误差为 $delta p_(x,y) = (0.1 "mm" \/ 2000 "mm") dot 2.0021 "a.u." approx 10^(-4)$ a.u.。因此，在单次事件测量的情况下，动量测量与位置测量的实验误差棒乘积可以做到 $delta p_(x y) dot delta x y approx 10^(-4) "a.u." dot 2 "a.u." = 2 times 10^(-4)$ a.u.，远小于 $ℏ$。

然而，有人可能争辩说，探测加制备仍然是两步测量。但无论如何，在单个事件中，精度的乘积可以做得远小于 $ℏ$。因此，一旦粒子被探测到，就可以定义该粒子在过去所走过的轨迹，使得对这个自由运动单电子的动量测量与位置测量精度乘积不受 $ℏ$ 的限制。

== 7　结论

我们已经表明，在单次事件量子测量中，出射电子或离子的动量能够以高的亚原子精度测量；而且，如果给已经探测到的粒子赋予轨迹，动量测量的精度极限并不受海森堡 UR 的限制。在单次事件测量中，位置测量的精度永远无法接近或优于 1 a.u.，因为位置与动量这两个共轭参数并不具有 UR 所暗示的表面物理对称性，即动量测量与位置测量之间存在差异。根本原因在于：在单个事件中，动量随时间守恒（即它们处于动力学纠缠之中），而位置不守恒。量子反应中动量测量与位置测量作为时间的函数的这一根本差异，从波动描述中也同样显而易见（见附录 D）。即使在极短的单次事件测量期间，位置波函数也会随时间展宽。

对于自由运动的单个粒子，在撞击探测器的瞬间，动量和探测器上的位置也可以借助位置灵敏探测器结合飞行时间测量，以一步法同时探测到。实验动量分辨率 $delta p$ 与探测器上位置分辨率 $delta x$ 的乘积可以做得远小于 $ℏ$。

== 致谢

作者感谢 John Briggs、Tilman Sauer、Bretislav Friedrich、Reinhard Dörner、Robert Griffiths 和 Lothar Schmidt 进行了许多极有价值的讨论并对稿件提出修改。

== 附录 A

动量非常确定的电子（$p_z = 2.000$ a.u.）可以通过光电离产生。选择初级光子能量为 $h dot nu = 78.988 "eV" plus.minus 0.007 "eV"$（线偏振光子）。这些光子可以单电离 He 原子。在我们的例子中，一个动能为 $54.392 plus.minus 0.007$ eV 的电子和一个动能为 7.4 meV 的 He 反冲离子背对背地发射。在 He 质心系中，两个自由运动的粒子（电子和反冲离子）具有大小相同、方向相反的动量（$bold(p)_e = -bold(p)_("rec") = 2.000$ a.u.，精度约为 $10^(-3)$ a.u.）。光子电离发射的电子和反冲离子的角分布是完美的偶极分布。

由于被电离的 He 原子在电离瞬间在实验室系中并非静止，必须针对 He 原子在实验室系中的运动对电子动量矢量进行修正。末态电子速度约为 5000 km/s，而冷的超声 He 射流的内部速度展宽低于 50 m/s。因为 He 射流沿负 $y$ 方向运动，所以对电子在 $z$ 方向的修正可以以足够的精度进行。此外，入射光子给 He 原子质心的极小动量冲量（$p_("photon") approx 0.021$ a.u.）只使 He 速度改变约 10 m/s。因此，电子动量的绝对值可以以约 $10^(-3)$ a.u. 的精度已知。现在可以通过准直系统（在 $x$ 和 $y$ 方向准直）定义末态电子束的方向。在 $z$ 方向距离 2 m 处使用双缝系统，每个缝宽 10 微米（在 $x$ 和 $y$ 方向），这样准直后的电子束角发散度为 $delta = 20\/(2 times 10^(+6)) "rad" = 10^(-5)$ rad。由于镜像电荷形成，电子与缝内电子之间的动量交换也微不足道。因此，电子束的动量具有宽度 $p_(x,y,z) < 10^(-3)$ a.u.，即该电子束中的每个电子在 $z$ 方向都具有 2.000 a.u. 的动量（在 $x$、$y$、$z$ 三个方向上精度均约为 $10^(-3)$ a.u.）。通过改变初级光子能量，可以改变电子束的动量。类似地，光子束和慢离子束也可以获得相似的动量分辨率结果。

== 附录 B

海森堡还描述了一种测量原子中束缚电子速度（动量）的方法。海森堡测量束缚电子速度的方法抄自经典物理：在经典物理中，粒子的速度由测得的距离除以测得的时间差来确定。海森堡的想法是通过在两个瞬间的 γ 光子散射来探测电子位置（对于束缚电子，两个瞬间相隔小于 $10^(-11)$ cm）。这要求以亚阿秒的时间间隔同时非常精确地测量位置和时间。正如我们在第 4 节所讨论的，以所需分辨率进行这样的位置和时间测量在物理上是不可能的。此外，海森堡担心，由于光子的动量冲量，光子在康普顿散射过程之前和之后的电子速度（动量）并不相同，因此冲量之前的速度测量似乎不可获得。

1927 年，海森堡还不知道，人们可以通过对散射康普顿光子和出射电子进行符合测量，同时测量散射前后两者的电子动量。由于散射过程中的动量守恒，散射前后两个电子动量都可以以很高分辨率（$delta p = 10^(-2)$ 至 $10^(-3)$ a.u.）确定。这在光子能量高、光子动量转移大、因而“冲量近似”得到很好满足时是可能的 [22]。在康普顿电离的“冲量近似”中，出射电子被视为准非束缚电子，因此康普顿电离引起的整个原子的动量变化相当小，剩余离子只充当旁观者。因此，符合测量可以精确确定 $bold(P)_("e ionized")$，即康普顿散射后出射电子的动量矢量，以及 $bold(P)_("e bound")$，即散射前束缚电子的未知动量矢量（见图 5 中的矢量方程）。当海森堡在 1927 年写论文时，研究量子过程的实验技术与今天相比还处于“原始”状态。符合测量所需的纳秒量级精确时间测量在当时是无法想象的。第一代符合技术刚刚由 Bothe 和 Geiger 在 1924 年发明 [23]，但 Bothe 和 Geiger 的时间分辨率被限制在毫秒的几分之一。

不使用高能光子撞击，也可以使用非常快的离子 [24] 或电子撞击 [25] 对束缚电子进行同样类型的动量谱学测量。

海森堡还考虑了利用散射红光的 Doppler 效应（波长移动）测量束缚电子的速度。海森堡在第 177 页写道 [1]：“如果粒子速度恒定（没有外力作用），那么通过测量可以很容易地定义粒子速度。人们可以把红光散射到粒子上，并通过 Doppler 移动测量其速度。光的波长越长，测量就越精确，因为每个光子引起的粒子速度变化越小。按照方程 (1)（UR）所预言的，位置的确定则相应地越不精确。要测量给定时刻的速度，原子核和其他电子的库仑力必须突然消失，以保证从此以后速度恒定，这是进行测量所必需的。”然而，Doppler 效应方法只能确定粒子在入射红光的传播方向上的速度分量。此外，红光光子会散射在整个原子上，而不是单个电子上，因此只能探测原子的速度。

#figcetz("5", [康普顿散射的动量矢量图。点线矢量 $bold(P)_("Sum initial")$ 和 $bold(P)_("Sum final")$ 分别表示初态中撞击光子 $bold(P)_gamma$（已制备且精确已知）与束缚电子 $bold(P)_("e bound")$（未知）的和矢量，以及末态中出射电子 $bold(P)_("e ionized")$ 与散射光子 $bold(P)_(gamma')$（均已精确测量）的和矢量。], canvas({
  import draw: *
  // 公式框
  content((7.2, 5.25), box(inset: 4pt, stroke: 0.4pt + luma(160), radius: 2pt)[$bold(P)_("e bound") = bold(P)_(gamma') + bold(P)_("e ionized") - bold(P)_gamma$])
  // 坐标轴
  let ox = 5.4
  let oy = 2.55
  line((1.0, oy), (12.8, oy), stroke: (paint: luma(170), thickness: 0.4pt))
  line((ox, 0.75), (ox, 4.45), stroke: (paint: luma(170), thickness: 0.4pt))
  content((12.35, oy - 0.28), text(size: 6.5pt)[$x$])
  content((ox + 0.2, 4.38), text(size: 6.5pt)[$y$])
  // 光滑正弦波（光子）：按法向偏移采样，避免折线锯齿
  let wcol = rgb("#1f5fa8")
  let wave(a, b, amp: 0.13, cycles: 4, lw: 0.75pt) = {
    let (x0, y0) = a
    let (x1, y1) = b
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / len
    let ny = dx / len
    let pts = ()
    for i in range(121) {
      let t = i / 120
      let off = amp * calc.sin(2 * calc.pi * cycles * t)
      pts.push((x0 + dx * t + nx * off, y0 + dy * t + ny * off))
    }
    line(..pts, stroke: (paint: wcol, thickness: lw))
  }
  // 入射光子波
  wave((0.9, oy), (4.45, oy), amp: 0.13, cycles: 4.25)
  // 入射光子动量 P_gamma
  line((ox, oy), (ox + 2.7, oy), mark: (end: "stealth"), stroke: 1.0pt + luma(35))
  content((ox + 1.35, oy + 0.33), box(fill: white, inset: 1pt)[$bold(P)_gamma$])
  // 束缚电子 P_e bound（向下）
  line((ox, oy), (ox, oy - 1.65), mark: (end: "stealth"), stroke: 1.0pt + luma(35))
  content((ox - 0.28, oy - 1.15), box(fill: white, inset: 1pt)[$bold(P)_("e bound")$], anchor: "east")
  // 出射电子 P_e ionized（右上）
  line((ox, oy), (ox + 2.0, oy + 1.45), mark: (end: "stealth"), stroke: 1.0pt + luma(35))
  content((ox + 2.25, oy + 1.20), box(fill: white, inset: 1pt)[$bold(P)_("e ionized")$], anchor: "west")
  // 散射光子 P_gamma'（右上较陡）
  line((ox, oy), (ox + 1.35, oy + 1.95), mark: (end: "stealth"), stroke: 1.0pt + luma(35))
  content((ox + 1.20, oy + 2.08), box(fill: white, inset: 1pt)[$bold(P)_(gamma')$])
  // 散射光子波（带出射箭头）
  wave((6.9, 4.35), (8.55, 4.35), amp: 0.13, cycles: 3.5)
  line((8.55, 4.35), (8.95, 4.35), mark: (end: "stealth"), stroke: 0.75pt + wcol)
  // 初态与末态总动量（点线）
  line((ox, oy), (ox + 2.7, oy - 1.65), mark: (end: "stealth"), stroke: (paint: luma(60), thickness: 0.8pt, dash: "dotted"))
  content((ox + 1.25, oy - 1.02), box(fill: white, inset: 1pt)[$bold(P)_("Sum initial")$])
  line((ox + 1.35, oy + 1.95), (ox + 2.7, oy - 1.65), mark: (end: "stealth"), stroke: (paint: luma(60), thickness: 0.8pt, dash: "dotted"))
  content((ox + 3.05, oy - 1.38), box(fill: white, inset: 1pt)[$bold(P)_("Sum final")$], anchor: "west")
  // 入射光子标签
  content((2.55, oy + 0.38), text(size: 7pt, fill: wcol)[入射光子 $bold(P)_gamma$])
  content((7.75, 4.78), text(size: 7pt, fill: wcol)[散射光子 $bold(P)_(gamma')$])
}))

== 附录 C

今天，原则上可以建造位置分辨率优于 10 a.u.、时间分辨率 50 皮秒的宏观位置灵敏电子或离子探测器。这种探测器可以是非常小的像素探测器，也可以是大面积位置灵敏探测器。这样的探测器可以由两个部件重新组装而成：一个商用的位置灵敏通道板探测器（在 $x$ 和 $y$ 方向的标准位置分辨率分别为 50 μm），以及一个非常薄（纳米厚度）的规则排列孔洞掩模，每个孔的直径小于 10 a.u.；电子和离子只有撞击到这样的孔中时才能被探测到（掩模到探测器表面的距离仅为几纳米）。然后它们在探测器中感应出一个电子信号。从这个单一电子信号同时获得位置和时间信息。孔与孔之间的距离为 100 μm，因此该探测装置能够在实验室系中绝对尺度上确定每个粒子的撞击位置，位置测量精度为 10 a.u.。因此，可以以 $delta x approx delta y approx 10$ a.u. 的分辨率探测该粒子撞击在 $x$ 和 $y$ 方向上的位置。

== 附录 D

与时间相关的守恒定律对于实现高分辨率单次事件量子测量具有根本的重要性。这种守恒对总线性动量、总角动量和总能量成立，但对位置不成立。这在粒子图像中是显然的，在波动图像中也是如此。在图 6 中可以看到，空间波函数随时间线性展宽，而动量波函数保持其狭窄宽度，该宽度由测量的制备决定。如果反应过程中发射了若干碎片，那么在它们飞向探测器的过程中，动量守恒适用于每个碎片。与测量装置经典电磁场的动量交换可以由每个碎片的经典测量轨迹确定，从而以高分辨率修正。

自由运动粒子的位置空间与动量空间随时间变化的不对称性，在波动方法中也同样明显，它源于时间传播 $U = exp(T dot E)$（其中 $E(p) = p^2 \/ 2$）破坏了位置空间与动量空间之间的对称性。

#figcetz("6", [位置空间 (a) 与动量空间 (b) 中的傅里叶极限波函数。位置空间和动量空间中的相位都是平坦的，振幅为高斯分布。波函数 c 由 a 经时间 $T = 10$ a.u. 传播得到。动量空间中得到的波函数 d 为 $Psi_2 = Psi_1 dot exp(T dot E)$，其中 $E(p) = p^2 \/ 2$。$Psi_2$ 在动量空间中的振幅与 b 相同，但具有二次相位。在位置空间中，振幅分布比 a 更宽。], canvas({
  import draw: *
  let blue = rgb("#1f77b4")
  let orange = rgb("#d95f02")
  // 单个面板：ox, oy 为左下角，title 为标题，xlab 为横轴标签，mode 为 1/2/3/4
  let panel(ox, oy, title, xlab, mode) = {
    let W = 5.4
    let H = 3.25
    // 边框
    rect((ox, oy), (ox + W, oy + H), stroke: 0.55pt + luma(70))
    // 标题
    content((ox + W / 2, oy + H + 0.28), text(size: 7.5pt)[#title])
    // 中点相位轴
    let mid = oy + H / 2
    // 振幅曲线映射：amp 0..1 -> 0..H
    let xpos(x) = ox + (x + 50) / 100 * W
    let amp_y(a) = oy + a * H
    let ph_y(ph) = oy + (ph + 500) / 1000 * H
    // 绘制高斯与相位
    if mode == 1 or mode == 2 {
      let pts = range(0, 101).map(i => {
        let x = -50 + i
        let a = calc.exp(-(x / 6.0) * (x / 6.0))
        (xpos(x), amp_y(a))
      })
      line(..pts, stroke: (paint: blue, thickness: 0.8pt))
      line((xpos(-9), ph_y(0)), (xpos(9), ph_y(0)), stroke: (paint: orange, thickness: 0.8pt))
    } else if mode == 3 {
      let pts = range(0, 101).map(i => {
        let x = -50 + i
        let a = calc.exp(-(x / 15.0) * (x / 15.0))
        (xpos(x), amp_y(a))
      })
      line(..pts, stroke: (paint: blue, thickness: 0.8pt))
      let ppts = range(0, 101).map(i => {
        let x = -50 + i
        let ph = -300 + 0.08 * x * x
        (xpos(x), ph_y(ph))
      })
      line(..ppts, stroke: (paint: orange, thickness: 0.8pt))
    } else {
      let pts = range(0, 101).map(i => {
        let x = -50 + i
        let a = calc.exp(-(x / 6.0) * (x / 6.0))
        (xpos(x), amp_y(a))
      })
      line(..pts, stroke: (paint: blue, thickness: 0.8pt))
      let ppts = range(0, 33).map(i => {
        let x = -6 + i * 12 / 32
        let ph = 250 - 8 * x * x
        (xpos(x), ph_y(ph))
      })
      line(..ppts, stroke: (paint: orange, thickness: 0.8pt))
    }
    // 刻度与数字
    content((ox + W / 2, oy - 0.62), text(size: 6.5pt)[#xlab])
    content((xpos(-50), oy - 0.08), text(size: 6pt)[-50], anchor: "north")
    content((xpos(0), oy - 0.08), text(size: 6pt)[0], anchor: "north")
    content((xpos(50), oy - 0.08), text(size: 6pt)[50], anchor: "north")
    content((ox - 0.10, oy), text(size: 6pt)[0], anchor: "east")
    content((ox - 0.10, oy + H / 2), text(size: 6pt)[0.5], anchor: "east")
    content((ox - 0.10, oy + H), text(size: 6pt)[1], anchor: "east")
    content((ox + W + 0.12, oy), text(size: 6pt)[-500], anchor: "west")
    content((ox + W + 0.12, oy + H / 2), text(size: 6pt)[0], anchor: "west")
    content((ox + W + 0.12, oy + H), text(size: 6pt)[500], anchor: "west")
    // 图例
    rect((ox + W - 2.05, oy + H - 0.52), (ox + W - 0.06, oy + H - 0.08), fill: white, stroke: 0.4pt + luma(80))
    line((ox + W - 1.96, oy + H - 0.19), (ox + W - 1.70, oy + H - 0.19), stroke: (paint: blue, thickness: 0.7pt))
    content((ox + W - 1.62, oy + H - 0.19), text(size: 5.0pt)[振幅（任意单位）], anchor: "west")
    line((ox + W - 1.96, oy + H - 0.39), (ox + W - 1.70, oy + H - 0.39), stroke: (paint: orange, thickness: 0.7pt))
    content((ox + W - 1.62, oy + H - 0.39), text(size: 5.0pt)[相位（弧度）], anchor: "west")
  }
  panel(0.75, 5.45, [$Psi_1 (x)$], [位置（a.u.）], 1)
  panel(7.95, 5.45, [$Psi_1 (p)$], [动量（a.u.）], 2)
  panel(0.75, 1.1, [$Psi_2 (x)$], [位置（a.u.）], 3)
  panel(7.95, 1.1, [$Psi_2 (p)$], [动量（a.u.）], 4)
  // 面板字母标签（a,b,c,d）覆盖 mode 数字
  content((1.03, 8.45), text(size: 8pt, weight: "bold")[(a)])
  content((8.23, 8.45), text(size: 8pt, weight: "bold")[(b)])
  content((1.03, 4.1), text(size: 8pt, weight: "bold")[(c)])
  content((8.23, 4.1), text(size: 8pt, weight: "bold")[(d)])
}))

== 参考文献
#refs[
#ref(1, [W. Heisenberg, Über den anschaulichen Inhalt der quantentheoretischen Kinematik und Mechanik. Zeit. f. Phys. 43(3), 172–198 (1927)])
#ref(2, [W. Gerlach, O. Stern, Der experimentelle Nachweis der Richtungsquantelung im Magnetfeld. Z. Physik, 9, 349–352 (1922); W. Gerlach, O. Stern, Über die Richtungsquantelung im Magnetfeld. Ann. Physik, 74, 673–699 (1924)])
#ref(3, [https://www.scientaomicron.com/en/system-solutions/electron-spectroscopy])
#ref(4, [R. Dörner et al., Phys. Rep. 330, 95 (2000) and J. Ullrich et al., Rep. Prog. Phys. 66, 1463 (2006)])
#ref(5, [L.E. Ballentine, Rev. Mod. Phys. 42(4), 358–381 (1970)])
#ref(6, [J.L. Park, H. Margenau, Simultaneous measurability in quantum theory. Int. J. Theor. Phys. 1(3), 211–283 (1968); H. Margenau, Measurements in quantum mechanics. Ann. Phys. 23, 469–485 (1963)])
#ref(7, [J.S. Briggs, Quantum or classical perception of Atomic Motion, Chapter 11 of these proceedings arXiv:1707.05006])
#ref(8, [J.S. Briggs, J.M. Feagin, New J. Phys. 18, 033028 (2016); J.S. Briggs, J.M. Feagin, J. Phys. B At. Mol. Opt. Phys. 46, 025202 (2013); J.M. Feagin, J.S. Briggs, J. Phys. B At. Mol. Opt. Phys. 47, 1155202 (2014)])
#ref(9, [H. Kennard, Z. f. Phys. 44, 326 (1927)])
#ref(10, [E.C. Kemble, _Fundamental Principles of Quantum Mechanics with Elementary Applications_ (McGraw Hill, 1937)])
#ref(11, [D. Deutsch, Uncertainty in quantum measurements. Phys. Rev. Lett. 50, 631–634 (1983)])
#ref(12, [M.R.H. Rudge, M.J. Seaton, Proc. Roy. Soc. London A283, 262 (1965)])
#ref(13, [W.E. Lamb, Nucl. Phys. B (Proc. Suppl,) 6, 197–201 (1989)])
#ref(14, [M. Schlosshauer, Rev. Mod. Phys. 76, 1267–1305 (2004)])
#ref(15, [P. Busch, P.J. Lathi, The Standard Model of Quantum Measurement Theory: History and Applications in _Foundations of Physics_, 26, 7 (1996), pp. 875–893; P. Busch, T. Heinonen, P. Lathi, Heisenberg’s uncertainty principle. Phys. Rep. 452, 155–176 (2007)])
#ref(16, [R.B. Griffiths, What quantum measurements measure. Phys. Rev. A 96, 032110 (2017) 14. D. Sen, The uncertainty relations in quanten mechanics. Curr. Sci. 107(2) (2014)])
#ref(17, [K.R. Popper, _Quantum theory and the schism in physics_—from the “Postscript to the Logic of Scientific discovery” page 22–23, Routledge (1989) and _The Logic of Scientific Discovery_ page 225–226, Hutchinson])
#ref(18, [L.Ph.H. Schmidt, C. Goihl, D. Metz, H. Schmidt-Böcking, R. Dörner, S.Yu. Ovchinnikov, J.H. Macek, D.R. Schultz, Vortices associated with the wave function of a single electron emitted in slow ion-atom collisions. Phys. Rev. Lett. 112, 083201 (2014); L.Ph.H. Schmidt, M. Schöffler, C. Goihl, T. Jahnke, H. Schmidt-Böcking, R. Dörner, Quasimolecular electron promotion beyond the 1 sσ and 2 pπ channels in slow collisions of He2+ and He. Phys. Rev. A, 94, 052701 (2016)])
#ref(19, [N. Bohr, Nature 121, 580 (1928)])
#ref(20, [H.N. Chapman et al., Nature 470, 73 (2011)])
#ref(21, [W. Kühlbrandt, Microscopy: Cryo-EM enters a new era. eLife 3:e03678, 4 p (2014)])
#ref(22, [B.K. Chatterjee, L.A. LaJohn, S.C. Roy, Investigations on compton scattering: new directions. Rad. Phys. Chem. 75, 2165 (2006)])
#ref(23, [W. Bothe, H. Geiger, Ein Weg zur experimentellen Nachprüfung der Theorie von Bohr, Kramers, und Slater. Z. Phys. Band 26, S. 44 (1924); W. Bothe, H. Geiger, Über das Wesen des Comptoneffekts; ein experimenteller Beitrag zur Theorie der Strahlung. Z. Phys. Band 32, S. 639–663 (1925)])
#ref(24, [R. Moshammer, et al., Low-energy electrons and their dynamical correlation with the recoil-ions for single ionization of helium by fast, heavy-ion impact. Phys. Rev. Lett. 73 (1994) 3371; R. Moshammer, et al., The dynamics of target ionization by fast highly charged projectiles. Nucl. Instr. Meth. B 107, 62 (1996); R. Moshammer, et al., The dynamics of target single and double ionization induced by the virtual photon field of fast heavy ions x-ray and inner-shell processes. AIP Conf. Proc. 389, 153 (1996); J. Ullrich, et al., Recoil ion momentum spectroscopy. J. Phys. B 30, 2917 (1997) Topical Review])
#ref(25, [E. Weigold, I. McCarthy, _Ion Electron Momentum Spectroscopy_ (Springer, 1999). ISBN 978-1-4615-477])
]

#block(width: 94%, above: 1em, below: 0.5em)[
#set par(first-line-indent: 0em, leading: 0.72em, justify: true)
#text(size: 8.4pt, fill: luma(80))[开放获取声明：本章依据知识共享署名 4.0 国际许可协议（CC BY 4.0，http://creativecommons.org/licenses/by/4.0/）授权开放获取，允许以任何媒介或格式使用、共享、改编、分发与复制，只要适当署名原作者与来源、提供该许可协议链接并说明是否作出修改。本章中的图像或其他第三方材料均包含在本章的许可协议之内，除非在材料的署名行中另有说明；若材料未包含在本章的许可协议之内，且您的预期使用不被法律规定所允许或超出许可范围，您需要直接向版权持有人取得许可。]
]
