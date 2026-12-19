#import "template.typ": *

= 第 6 章 运动规划

我们的工具箱里还需要几项基本技能。在本章中，我们将探索运动学轨迹运动规划的一些强大方法。

我其实差不多为自己在写到这么后面才讲这个主题而感到自豪。像我们在料箱拾取那章那样，为夹爪位姿写一个相对简单的脚本，确实能解决许多有趣的问题。但有很多理由让我们想要更自动化的解：

+ 当环境变得更加杂乱时，写这样一个简单的解就更困难，而且我们可能不仅要担心夹爪与环境的碰撞，还要担心机械臂与环境的碰撞。
+ 如果我们做的是“移动操作”------机械臂安装在移动基座上------那么机器人可能必须在许多不同环境中工作。即便
  workspace
  几何上不复杂，每次伸手时它也可能有足够大的不同，需要自动化的（但也许仍然简单的）规划。
+ 如果机器人整天在一个简单已知的环境中工作，那么优化它正在执行的轨迹可能是有意义的；我们常常能显著加快操作过程。

事实上，如果你运行过#link("clutter.html#clutter_clearing")[杂物清理演示]，我会说运动规划失败是那个方案迄今最大的限制：手或物体有时会撞到相机或料箱，或者微分逆运动学策略（实际上忽略了关节角）有时会让机器人折到自己身上。在本章中，我们将开发工具把这一点大大改善！

我需要做一个重要的告诫。对于操作中的运动规划，人们非常强调避碰问题。尽管我自己在这个领域也做过一些工作，但我其实很不喜欢无碰撞运动规划的问题表述。我认为总体而言，机器人太害怕撞到世界了（因为撞到时事情仍会出错）。我不认为人类每次伸手都在解这些复杂的几何问题……即便在稠密杂乱环境中伸手时也一样。我甚至怀疑我们其实很不擅长解这些问题。我更愿意看到这样的机器人：即使只有非常粗糙/近似的穿过杂乱环境的运动规划也能表现良好，不怕发生偶然接触，并且发生接触时仍能完成任务！

== 6.1 逆运动学

本章的目标是求解运动轨迹。但我认为，如果你真正理解如何求解逆运动学，那么你就已经掌握了规划轨迹所需的大部分内容。

我们知道#link("pick.html#kinematics")[正运动学]给出了从关节角到例如夹爪位姿的（非线性）映射：$X^G = f_(k i n) \( q \)$。所以自然人们会认为逆运动学（IK）问题是求解逆映射
$q = f_(k i n)^(- 1) \( X^G \)$。但就像我们处理微分逆运动学那样，我想把逆运动学看成更一般的问题：在丰富的代价与约束下寻找关节角；而可能的运动学约束空间确实非常丰富。

例如，当我们为料箱拾取#link("clutter.html#grasp_candidates")[评估候选抓取]时，我们对手相对于某个对跖抓取的朝向只有一个软偏好。那种情况下，指定夹爪的
6
自由度位姿并寻找一组精确满足它的关节角，会是过度约束的规范。我想说，我们很少只有末端执行器位姿约束需要推理；我们几乎总是既有联合空间中的代价或约束（例如关节限位），也有笛卡尔空间中的其他代价或约束（例如非穿透约束）。

#figure(align(center)[#block(stroke: 0.5pt + rgb("#b0b0b0"), radius: 2pt, inset: 14pt)[#link("https://www.youtube.com/embed/m1rv4d_zUCY")[▶ 在线交互演示（在浏览器中打开）]]],
  caption: [我们在人形机器人工作中大量使用了丰富的逆运动学规范。上面的视频是交互式逆运动学界面的一个例子（这里用来帮助我们弄清楚怎样把我们的大型人形机器人塞进小小的
Polaris
里）。#link("https://www.youtube.com/watch?v=E_CVq0lWfSc")[这里还有另一个视频]，展示同一个工具用于
Valkyrie
人形机器人，其中我们确实指定了末端执行器位姿，但也加入了关节居中目标和静态稳定性约束
[72, 73]。],)

=== 6.1.1 从末端执行器位姿到关节角

鉴于逆运动学在机器人学中显而易见的重要性，你大概不会惊讶于关于它已有大量文献。但你可能会惊讶于这些解可以变得多么广泛和完整。正运动学
$f_(k i n)$
一般来说是非线性函数，但它是一个高度结构化的函数。事实上，除了少数例外（比如你的机器人有#link("https://www.hindawi.com/journals/mpe/2016/1761968/fig4/")[螺旋关节]，也叫螺杆关节），控制我们机器人合法笛卡尔位置的方程实际上是#emph[多项式]。“但等等！我运动学方程里那些正弦和余弦呢？”你会说。三角项出现在我们想把关节角与笛卡尔坐标联系起来的时候。在
$bb(R)^3$ 中，对于同一刚体上的两个点 $A$ 和 $B$，它们之间的（平方）距离
$parallel p^A - p^B parallel^2$
是常数。而关节只是相邻刚体上位置之间的多项式约束，例如它们占据笛卡尔空间中的同一点。参见
[74] 的精彩综述。

#todo-note[例子：两连杆机械臂的三角与多项式运动学。]

理解多项式方程的解是代数几何的主题。关于运动学理论、符号算法和数值算法都有深厚的文献。即便对于非常复杂的运动学拓扑，例如#link("https://en.wikipedia.org/wiki/Four-bar_linkage")[四杆机构]和
#link("https://en.wikipedia.org/wiki/Stewart_platform")[Stewart-Gough 平台]，我们也能数出解的个数，和/或理解解的连续流形。例如，[74]
描述了一个相当大的数值代数几何工具箱（基于同伦方法），在困难的运动学问题上取得了令人印象深刻的结果。

基于代数几何的运动学算法传统上针对离线全局分析，常常不是为控制回路中所需的快速实时逆运动学解设计的。如今，六或七自由度机械臂实时逆运动学最流行的工具是一个叫“IKFast”的工具，见
[75] 第 4.1 节，它因为有效的开源实现而流行起来。IKFast
并不关注完备性，而是使用许多近似，为“容易”的运动学问题提供快速且数值鲁棒的解。它利用的事实是：六自由度机械臂上的六自由度位姿约束（对大多数串联链机械臂）有“闭式”解，产生相同末端执行器位姿的关节空间构型数量有限；对于七自由度机械臂，它在六自由度求解器之上，在最后一个自由度上加了一层采样。

#todo-note[添加调用（或实现与 IKFast/Bertini 等价的东西）的例子。Bertini 2 似乎有
Python 绑定（但不在 pip 上），而且是 GPL3。]

这些显式解很重要，因为它们提供了对方程的深刻洞察，而且速度可能快到足以用在更复杂的求解方法内部。但这些解并不能直接提供我上面倡导的丰富规范；特别是，一旦我们有不平等约束而不是等式约束，它们就失效了。对于更丰富的规范，我们要转向优化。

=== 6.1.2 逆运动学作为约束优化

与其把逆运动学表述为 $ q = f_(k i n)^(- 1) \( X^G \) \, $
不如考虑把同一个问题作为优化来求解：

$ min_q & quad \| q - q_0 \|^2 \,\
upright("s.t.") & quad X^G = f_(k i n) \( q \) \, $

其中 $q_0$
是某个舒适的标称位置。直接写逆映射有点问题，尤其是我们有时有多个（甚至无穷多个）解或者没有解。这个优化表述稍微更精确一些------如果有多个关节角达到相同的末端执行器位置，我们偏好最接近标称关节位置的那个。但转向优化视角的真正价值在于，它让我们能接入一个丰富的额外代价与约束库。

#figure(image("figures/shelf_ik.png", width: 60.0%),
  caption: [
    一个更丰富的逆运动学问题：求解关节角
    $q$，使机器人能伸进架子并抓住物体，同时避免碰撞。
  ]
)

我们#link("pick.html#diff_ik_w_constraints")[已经讨论过]把#emph[微分]逆运动学作为优化问题来求解。在那个工作流中，我们先使用运动学雅可比的伪逆，后来逐步转向逆问题的最小二乘表述。在更一般的最小二乘设定中，我们可以加入额外代价与约束，保护我们不受（接近）奇异雅可比的影响，并考虑关节限位、关节速度限制等额外约束。我们甚至可以加入避碰约束。其中一些约束是构型
$q$
的相当非线性/非凸函数，但在微分运动学设定中，我们只寻求标称构型附近的小变化
$Delta q$，因此对这些非线性/非凸约束做线性/凸近似相当合理。

现在我们来考虑完整表述：我们试图直接求解非线性/非凸优化，而不限制只能对初始
$q$ 做小改动。这在计算上要难得多。使用 SNOPT
这样强大的非线性优化求解器，我们常常能解出这些问题，甚至能以交互速率求解（下面的例子相当有趣）。但没有保证。有可能解存在，但求解器返回“不可行”。

当然，微分 IK 问题和完整 IK 问题密切相关。事实上，你可以把微分 IK
算法看作对完整非线性问题做一步（投影）梯度下降或一步#link("https://en.wikipedia.org/wiki/Sequential_quadratic_programming")[序列二次规划]。

Drake 提供了一个很好的
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1multibody_1_1_inverse_kinematics.html")[InverseKinematics]
类，方便把许多标准运动学/多体约束组装进
`MathematicalProgram`。花一分钟看看它提供的约束。你可以添加关于两个刚体相对位置和/或朝向的约束，或者要求两个刚体之间距离大于某个最小值（例如用于非穿透）或小于某个距离等。这就是我希望你思考
IK 问题的方式：它是一个逆问题，但拥有可能非常丰富的代价与约束集合。

#example-box(title: "交互式 IK")[

尽管问题非凸，且约束求值的计算成本不低，我们常常能以交互速率求解它。我在章节笔记本中组装了几个例子：

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/interactive_ik.ipynb")[Colab 笔记本]

在第一个版本中，我加了滑块让你控制末端执行器的期望位姿。这是 IK
问题的简单版本，适合更显式的解，但我们仍然用完整的非线性优化 IK
引擎来求解（它确实包含关节限位约束）。这个演示看起来不会和讲义里第一个例子差太多------那个例子里你用遥操作命令机器人去拿红色积木。事实上，微分
IK 也能很好地解决这个问题。

在第二个例子中，我通过在机器人正前方加一个柱子，试图突出非线性 IK
问题与微分 IK 问题的区别。因为我们的微分 IK 和 IK
表述都能接受避碰约束，两种解都会试图防止你让机械臂撞上柱子。但如果你把目标末端执行器位置从柱子的一侧移到另一侧，完整
IK 求解器可以切换到机械臂位于柱子另一侧的新解，而微分 IK
永远无法完成这个跳跃（它会停留在柱子的第一侧，拒绝碰撞）。

#figure(image("figures/ik_post_1.png", width: 40.0%),
  caption: [
    当期望末端执行器位置沿正 $y$ 方向移动时，IK
    求解器能够找到机械臂从柱子另一侧绕过去的新解。
  ]
)

#figure(image("figures/ik_post_2.png", width: 40.0%),
  caption: [
    机械臂绕到柱子另一侧的另一个解。
  ]
)

]

能力越大，责任越大。逆运动学工具箱让你能表述复杂的优化，但你求解成功与否，部分取决于你对代价与约束的选择有多深思熟虑。我的基本建议是：

+ 尽量让目标（代价）简单；我通常只使用关于 $q$
  的“关节居中”二次代价。把本应是约束的项作为惩罚放进代价，会导致大量的代价函数调参，而这是件麻烦事。
+ 写最少的约束。你希望可行构型集合尽可能大。例如，如果你不需要完全约束夹爪的朝向，就不要那样做。

我下面用这个例子来跟进第二点。

#example-box(title: "抓取圆柱")[

我们用 IK
来抓取圆柱。你可以把它想成扶手，如果你愿意的话。假设我们沿圆柱从哪里抓、以什么朝向抓都无所谓。那么我们就应该只用这些约束的最简版本写出
IK 问题。

在笔记本中，我编写了这个的一个版本。我现在把圆柱的位姿放到滑块上，这样你可以在
workspace 中移动它，观察 IK 求解器决定怎样摆放机器人。特别是，如果你沿
$plus.minus y$
移动圆柱，你会看到机器人不会试图跟随……直到手到达圆柱末端。非常棒！

#figure(image("figures/grasp_cylinder_1.png", width: 30.0%),
  caption: [
    抓取圆柱的 IK 构型（位置 1）。
  ]
)

#figure(image("figures/grasp_cylinder_2.png", width: 30.0%),
  caption: [
    抓取圆柱的 IK 构型（位置 2）。
  ]
)

#figure(image("figures/grasp_cylinder_3.png", width: 30.0%),
  caption: [
    抓取圆柱的 IK 构型（位置 3）。
  ]
)

可以想象有多种方式实现这个约束。我是这样做的：

```python
ik.AddPositionConstraint(
    frameB=gripper_frame, p_BQ=[0, 0.1, -0.02],
    frameA=cylinder_frame, p_AQ_lower=[0, 0, -0.5], p_AQ_upper=[0, 0, 0.5])
ik.AddPositionConstraint(
    frameB=gripper_frame, p_BQ=[0, 0.1, 0.02],
    frameA=cylinder_frame, p_AQ_lower=[0, 0, -0.5], p_AQ_upper=[0, 0, 0.5])
```

换句话说，我在夹爪坐标系中定义了两个点；用 `AddPositionConstraint`
方法的记号，它们是
$zws^B p^Q$。回忆#link("pick.html#grasp_frames")[夹爪坐标系]使得
$\[ 0 \, .1 \, 0 \]$ 正好位于两个夹爪垫之间；你应该花点时间理解
$\[ 0 \, .1 \, - 0.02 \]$ 和 $\[ 0 \, .1 \, 0.02 \]$
在哪里。我们的约束要求这两个点都恰好位于圆柱的中心线段上。这是我让绕圆柱轴的朝向不受约束、同时干净地刻画圆柱位置约束的紧凑方式。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/interactive_ik.ipynb")[Colab 笔记本]

]

我们提供了丰富的约束语言来指定 IK
问题，包括许多涉及机器人运动学以及机器人与世界几何的约束（例如最小距离约束）。让我们花点时间欣赏一下我们要求优化器解决的几何谜题。

#example-box(title: "可视化构型空间")[

让我们回到 iiwa 伸进架子的例子。这个 IK
问题有两个主要约束：1）我们希望目标球心位于夹爪中心；2）我们希望机械臂避免与架子碰撞。为了画出这些约束，我冻结了
iiwa 的三个关节，只留下在 $x$-$z$ 平面中对应的三个运动。

#figure(image("figures/shelf_ik2.png", width: 40.0%),
  caption: [
    左：iiwa 伸进架子的 IK
    问题。右：抓取球约束在构型空间中的可视化------可视化器中的 x,y,z
    轴对应平面化 iiwa 的三个关节角。
  ]
)

#figure(image("figures/shelf_ik_cspace_grasp_constraint.png", width: 40.0%),
  caption: [
    抓取球约束在构型空间中的可视化。
  ]
)

为了可视化约束，我在平面化 iiwa
的三个关节角上采样了稠密网格，若约束满足则把网格元素赋为 1，否则为
0，然后运行 marching cubes
算法提取这个约束在构型空间中真实三维几何的近似。“抓住球”约束产生了我上面右侧画出的漂亮绿色几何；它被关节限位裁剪。另一方面，避碰约束要复杂得多。要看到这一点，你最好打开这个#link("data/iiwa_shelves_configuration_space.html")[三维可视化]，自己四处浏览。可怕！

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/cspace.ipynb")[Colab 笔记本]

]

#example-box(title: "可视化 IK 优化问题")[

为了帮助你体会我们所表述的问题，我做了一个优化地形的可视化。先看看#link("data/shelf_ik_prog_zoom.html")[这里]的地形；这里只画了返回解附近的一小块区域。你可以用
Meshcat 控件显示/隐藏每个单独的代价和约束，确保你理解。

按照建议，我把代价地形（#emph[绿色]曲面）保持为简单的二次关节居中代价。约束在可行时画成#emph[蓝色]，不可行时画成#emph[红色]：

- 关节限位约束在这里只是一个简单的“包围盒”约束（对于包围盒约束只画红色不可行区域，以避免可视化过于杂乱）。
- 位置约束有三个元素：末端执行器的 $x$、$y$、$z$ 位置。$y$
  位置约束平凡满足（全蓝），因为机械臂只有使它在 $x$-$z$
  平面中运动的关节。另外两个看起来全是红色，但如果你关掉 $y$
  的可视化，会看到每个里面都有两条很小的蓝色条带。那就是我们紧位置约束的条件。
- 但最令人印象深刻/可怕的是“最小距离”（无碰撞）约束。虽然上面可视化了构型空间，你在这里能看到把距离作为实值函数可视化，揭示了我们交给求解器的优化地形。

这里所有蓝色区域的交集定义了上面例子中的构型空间。这个可视化的全部代码在笔记本里都有，你可以在那里找到代价与约束的精确表述：

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/optimization_landscape.ipynb")[Colab 笔记本]

你也应该快速看看#link("data/shelf_ik_prog.html")[完整的优化地形]。这是与上面可视化相同的一组曲面，但现在画在关节限位内关节角的整个定义域上。像
SNOPT 这样的非线性优化器有时真的很了不起！

]

=== 6.1.3 全局逆运动学

对于恰好六自由度、无约束的逆运动学，我们有闭式解。对于带有丰富代价与约束的广义逆运动学问题，我们有一个在实践中效果很好但受局部极小值影响（因此即使可行解存在也可能找不到）的非线性优化问题。如果我们放弃以交互速率求解优化问题，是否有希望鲁棒地求解更丰富的
IK 表述？理想情况下达到全局最优？

这其实是一个极其相关的问题。逆运动学有许多离线应用，没有任何严格的时序要求。设想你想生成训练数据来训练神经网络学习你的逆运动学；这将是全局
IK 的完美应用。或者如果你想做 workspace
分析，看看机器人能否到达你为它设计的 workspace
中所有需要到达的位置，那么你也想用全局
IK。我们下面要研究的一些运动规划策略也会把计算分为离线的“构建”阶段，使在线“查询”阶段快得多。

根据我的经验，通用全局非线性求解器------例如基于混合整数非线性规划（MINLP）方法或
#link("https://en.wikipedia.org/wiki/Satisfiability_modulo_theories")[可满足性模理论（SMT）]求解器中使用的区间算术------通常无法扩展到完整机械臂的复杂度。但如果我们只稍微限制支持的代价与约束类别，就能取得进展。

Drake 提供了 [76] 中描述的
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1multibody_1_1_global_inverse_kinematics.html")[GlobalInverseKinematics]
方法的实现，使用混合整数凸优化。求解时间在几秒量级；它能在远不到一分钟内求解完整的带约束双臂问题。[77]
使用通过一系列半定规划松弛的凸优化，求解该问题的窄版本（仅末端执行器位姿和关节限位）；理解这种方法对更大类别的代价与约束效果如何将非常有趣。

=== 6.1.4 逆运动学与微分逆运动学

我们什么时候该用 IK，什么时候该用微分 IK？IK
求解更全局的问题，但不保证成功。它也不保证在代价/约束发生小变化时对 $q$
做小改变；所以你最终可能向机器人发送很大的 $Delta q$
指令。当你需要求解更全局的问题时使用
IK，而我们在下一节产生的轨迹优化算法是生成实际 $q$ 轨迹的自然延伸。微分
IK
对于增量运动效果极好------例如，如果你能在末端执行器空间中设计平滑指令，并简单地在关节空间中跟踪它们。

=== 6.1.5 使用逆运动学进行抓取规划

在我们第一个使用采样的#link("clutter.html#grasp_sampling")[抓取选择]版本中，我们放了一个目标，奖励手从物体上方抓取的朝向。这是我们真正想解决的问题的一个（有时很差的）替代指标：我们希望抓取在机器人某个“舒适”位置下可实现。所以对我们抓取打分度量的一个简单而自然的扩展是：对候选抓取求解一个逆运动学问题，并且不在末端执行器朝向上放代价，而是直接使用关节居中代价作为目标。此外，如果
IK 问题返回不可行，我们应该拒绝该样本。

这个想法有一个非常好的扩展，一旦采取优化视角就会变得自然，而且也是向我们下一节轨迹规划的一个很好过渡。设想任务不仅要求我们在杂物中拿起物体，还要求我们在杂物中小心地放置物体。这种情况下，好的抓取涉及手相对于物体的一个位姿，它#emph[同时优化]拾取构型和放置构型。可以表述一个优化问题，决策变量同时包括
$q_(p i c k)$ 和 $q_(p l a c e)$，并用约束强制
$zws^O X^(G_(p i c k)) = zws^O X^(G_(p l a c e))$。当然我们仍然可以加入所有其他丰富的代价与约束。在
#link("pose.html#tri_dishloading")[TRI 的装盘项目]中，这种方法被证明非常重要。在水槽里拿起杯子和把它放进洗碗机架子都是高度受限的，因此我们需要同时优化来找到成功的抓取。

#todo-note[这里加一个简单的代码示例。]

== 6.2 运动学轨迹优化

一旦你理解了逆运动学的优化视角，你就已经差不多理解了运动学轨迹优化。现在的基本思想不是独立求解多个逆运动学问题，而是在单个优化中同时求解一串关节角。更好的是，让我们定义一个参数化关节轨迹
$q_alpha \( t \)$，其中 $alpha$
是参数向量。那么对我们逆运动学问题的一个简单扩展就是写类似：

$ min_(alpha \, T) & quad T \,\
upright("s.t.") & quad X^(G_(s t a r t)) = f_(k i n) \( q_alpha \( 0 \) \) \,\
 & quad X^(G_(g o a l)) = f_(k i n) \( q_alpha \( T \) \) \,\
 & quad forall t \, quad lr(|dot(q)_alpha \( t \)|) lt.eq v_(m a x) . $

我把它读作“找到一条轨迹
$q_alpha \( t \)$，$t in \[ 0 \, T \]$，使夹爪以最短时间从起点移动到目标”。

最后一个方程表示速度限制；这是我们告诉优化器机器人不能瞬间从起点传送到目标的唯一方式。除了这一行看起来有点非标准外，它几乎就像联合求解两个逆运动学问题，只是我们不是让求解器对
$q$ 求梯度，而是对 $alpha$ 求梯度。这用链式法则就能轻松做到。

=== 6.2.1 轨迹参数化

那么有趣的问题变成：我们实际上怎样用参数向量 $alpha$ 参数化轨迹
$q \( t \)$？如今你可能会想，$q_alpha \( t \)$ 可以是一个神经网络，输入
$t$、输出 $q$，并用 $alpha$
表示网络的权重和偏置。当然可以，但对于这样标量输入的问题，我们常常采用更简单、更稀疏的参数化，通常基于多项式。

用多项式参数化轨迹有很多方式。例如在#emph[动态]运动规划中，#link("https://underactuated.csail.mit.edu/trajopt.html#direct_collocation")[直接配点方法]使用#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1trajectories_1_1_piecewise_polynomial.html")[分段三次多项式]表示状态轨迹，而#link("https://underactuated.csail.mit.edu/trajopt.html#pseudo-spectral")[伪谱方法]使用拉格朗日多项式。每种情况下，基函数的选择都是为了让算法能利用该基的某种特性。在动态运动规划中，很大焦点在于动态方程的积分精度，以确保得到动态约束的可行解。

当我们规划全驱动机械臂的运动时，通常较少担心动态可行性，而更多关注运动学。对于#emph[运动学]轨迹优化，所谓的
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1trajectories_1_1_bspline_trajectory.html")[B 样条轨迹]参数化有几个特别好的性质可供利用：

- B 样条的导数仍是 B 样条（次数降低一），其系数是原系数的线性组合。
- 基函数本身非负且稀疏。这赋予 B
  样条多项式的系数（称为#emph[控制点]）很强的几何解释。
- 特别是，整条轨迹保证位于活跃控制点（基不为零的控制点）的凸包内。

合起来，这意味着我们可以对有限参数化的轨迹做优化，同时利用凸包性质，用#emph[线性]约束保证关节位置及其任意阶导数在
$forall t in \[ 0 \, T \]$
上满足限制。如果用大多数其他多项式基，要获得这种保证会昂贵得多。

#todo-note[在这里写出 B 样条的数学；并顺便清理 Drake 的记号/实现。特别是，我想清除
KinematicTrajectoryOptimization 中对符号计算的使用。我的
`RussTedrake/drake:bsplinebasis_derivatives` 分支已经开始为 trajopt
工作流获取解析导数。]

注意
#link("https://en.wikipedia.org/wiki/B-spline")[B 样条]与#link("https://en.wikipedia.org/wiki/B%C3%A9zier_curve")[贝塞尔曲线]密切相关。但“B-spline”里的“B”其实只是代表“basis”（基础/基）------不，我没开玩笑；而“#link("https://en.wikipedia.org/wiki/Composite_B%C3%A9zier_curve")[贝塞尔样条]”略有不同。

#todo-note[一个简单的交互式 GUI，用来移动控制点并可视化样条。]

=== 6.2.2 优化算法

Drake 中默认的
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1planning_1_1trajectory__optimization_1_1_kinematic_trajectory_optimization.html")[`KinematicTrajectoryOptimization`]
类优化一条轨迹：用 B 样条表示区间 $s in \[ 0 \, 1 \]$ 上的路径
$r \( s \)$，外加一个对应于轨迹时长 $T$
的标量决策变量。最终轨迹把路径与时间重缩放结合起来：$q \( t \) = r \( t \/ T \)$。这是表示未知时长轨迹的特别好方式，并且仍然可以利用凸包性质。速度约束仍然是线性的；加速度及更高阶导数的约束会变成非线性，但如果满足它们仍蕴含
$forall t in \[ 0 \, T \]$ 上的严格界限。

由于 `KinematicTrajectoryOptimization` 是用 Drake 的
`MathematicalProgram`
写的，默认情况下它会根据可用的求解器自动选择我们认为最好的求解器。如果优化只有凸代价和约束，它会被分派给凸优化求解器。但大多数情况下我们会加入来自运动学的非凸#link("https://drake.mit.edu/doxygen_cxx/group__solver__evaluators.html")[代价与约束]。因此在大多数情况下，默认求解器仍然是
SQP 求解器 SNOPT。你可以自由实验其他求解器！

我们可以加入运动学轨迹优化问题的最有趣约束之一是
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1multibody_1_1_minimum_distance_lower_bound_constraint.html")[MinimumDistanceLowerBoundConstraint]；当所有潜在碰撞对之间的最小距离都大于零时，我们就避免了碰撞。但请注意，这些碰撞约束只能在路径上的离散采样点
$s_i in \[ 0 \, 1 \]$ 处施加。#emph[它们并不保证轨迹在
$forall t in \[ 0 \, T \]$ 上无碰撞。]
要利用凸包性质需要导数约束的特殊性质；对于更一般的非线性约束我们没有这些性质。一个常见策略是在优化期间沿区间在适量采样点处加约束，然后在机器人上执行之前对优化后的轨迹做更密集的碰撞检查。

#example-box(title: "在架子之间运动的运动学轨迹优化")[

作为热身，我提供了一个简单的例子：平面 iiwa 从顶层架子伸进中层架子。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/kinematic_trajectory_optimization.ipynb")[Colab 笔记本]

如果你仔细看代码，我实际上必须解这个轨迹优化两次才能让 SNOPT
返回好解（不幸的是，由于它是局部优化，这种情况会发生）。对这个具体问题，有效的策略是先在不加避碰约束的情况下求解一次，然后把得到的轨迹作为带避碰约束问题的初始猜测。

代码中另一件要注意的事是我用来在优化器求解时画出轨迹蓝色小线的“可视化回调”。可视化回调的实现方式是告诉求解器一个依赖所有变量、但总是返回零代价的代价函数；每次求解器计算代价函数时它都会被调用。我这里的做法肯定会使优化变慢，但这是获得求解器何时在数值上“挣扎”的直觉的绝佳方式。我认为，这个领域中拥有最快、最鲁棒求解器的人/论文，与花时间可视化并调教求解器数值的人高度相关。

]

#example-box(title: "用于杂物清理的运动学轨迹优化")[

我们也可以用 `KinematicTrajectoryOptimization`
为杂物清理例子做规划。这个优化更鲁棒，不需要解两次。我只用一个平凡的初始轨迹作为种子，以避免机器人试图绕基座旋转
270 度而不是走较短路径的解。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/kinematic_trajectory_optimization.ipynb")[Colab 笔记本]

]

#todo-note[展示 TRI 装盘项目中的例子。]

运动规划文献中还有许多相关的运动学轨迹优化方法，它们在参数化或求解技术上（或两者）有所不同。比较著名的包括
CHOMP [78]、STOMP [79] 和 KOMO
[80]。

例如，KOMO
是少数使用#link("https://en.wikipedia.org/wiki/Augmented_Lagrangian_method")[增广拉格朗日方法]把约束优化问题转写为无约束问题、再用简单但快速的基于梯度求解器的轨迹优化技术之一
[81]。基于增广拉格朗日的方法似乎是当今最流行、最成功的；我希望很快在
Drake 中提供好的实现！但比较这些不同求解器时确实要小心------如果 SNOPT
不能把代价优化到并让约束满足默认容差（约
1e-6），它可能宣布失败，而增广拉格朗日方法从不报告失败，也很少追求这种精度。

当运动学轨迹优化成功时，它们是对运动规划问题令人无比满意的解。它们给出了非常自然且富有表现力的语言来指定期望运动（也许需要采样非线性约束是唯一例外），并且求解速度足够快，可用于在线规划。唯一的问题是：它们并不总能成功。因为基于非凸优化，它们容易陷入局部极小值，即使可行路径存在也可能找不到。

#example-box(title: "无碰撞轨迹优化中的局部极小值")[

考虑下面图像中一个点机器人从起点（蓝色圆）移动到目标（绿色圆）、避开红色盒子碰撞的极简最短路径例子。即便不涉及
B 样条的复杂性，我们也可以写出如下形式的优化：

$ min_(q_0 \, . . . \, q_N) quad & sum_(n = 0)^(N - 1) \| q_(n + 1) - q_n \|_2^2 & \
upright("subject to") quad & q_0 = q_(s t a r t)\
 & q_N = q_(g o a l)\
 & \| q_n \|_1 gt.eq 1 & forall n \, $

其中最后一行是避碰约束，要求每个采样点都在 $ell_1$
球（我为红色盒子几何形状选的方便模型）#emph[外部]。或者，我们可以写一个稍微高级的约束，维持每个#strong[线段]都在障碍物外（而不只是顶点）。下面是这个优化问题的一些可能解：

#figure(image("figures/redbox_shortest_path.png"),
  caption: [
    红色盒子周围的最短路径：全局最优（左）与局部最优（右）。
  ]
)

#figure(image("figures/redbox_shortest_path_local_minima.png"),
  caption: [
    红色盒子周围最短路径的局部极小值。
  ]
)

【原书待补】 修复 meshcat 线宽。

左边的解是问题的（全局）最小值；右边的解显然是局部极小值。一旦非线性求解器在考虑从右侧绕过障碍物的路径，它就极不可能找到从左侧绕过的解，因为解必须首先变差（违反碰撞约束）才能变好。

【原书待补】 做一个 B 样条版本。

]

为了应对这个限制，无碰撞运动规划领域已经大幅转向基于采样的方法。

== 6.3 基于采样的运动规划

我的目标是尽快给出这一节的完整草稿！在此期间，我强烈推荐 Steve LaValle
的书 [82]，并看看
#link("https://ompl.kavrakilab.org/")[Open Motion Planning Library]。我们在
Drake
中有针对碰撞引擎优化的常见基于采样算法的强实现，并#link("https://github.com/RobotLocomotion/drake/issues/14431")[希望很快公开]。

#figure(image("figures/h5chess-static.gif"),
  caption: [
    一些令人难以置信的早期（约 2002
    年）基于采样的运动规划结果，#link("http://www.kuffner.org/james/humanoid/planning.php")[来自 James Kuffner]（鼠标悬停图片可播放动画）。这些运动学复杂且维度相当高。
  ]
)

#figure(image("figures/h5chess.gif", width: 40.0%),
  caption: [
    James Kuffner 的早期人形机器人运动规划动画。
  ]
)

#figure(image("figures/h6crouchchair.gif", width: 40.0%),
  caption: [
    早期人形机器人下蹲椅子运动规划动画。
  ]
)

#figure(image("figures/h6crouchchair-static.gif", width: 40.0%),
  caption: [
    人形机器人下蹲椅子规划的静态帧。
  ]
)

=== 6.3.1 快速探索随机树（RRT）

#example-box(title: "基础 RRT")[

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/rrt.ipynb")[Colab 笔记本]

]

#example-box(title: "RRT“捕虫陷阱”")[

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/rrt.ipynb")[Colab 笔记本]

]

=== 6.3.2 概率路线图（PRM）

=== 6.3.3 后处理

捷径化（short-cutting）、#link("https://github.com/RobotLocomotion/drake/issues/11827")[随时 B 样条光滑器]

=== 6.3.4 实践中的基于采样规划

有许多优化和启发式可以显著改善这些方法的有效性……（优化的碰撞检测、加权欧氏距离等）

== 6.4 带凸集图（GCS）的运动规划

轨迹优化技术允许对代价与约束进行丰富规范，包括连续曲线上的导数约束，并且可以扩展到高维构型空间，但它们本质上基于局部（梯度）优化，受局部极小值困扰。基于采样的规划器做更全局的推理，并提供（概率）完备性的概念，但难以容纳连续曲线上的导数约束，在高维中也很吃力。有没有办法兼得两者之长？

我和学生们一直在研究一种新的运动规划方法，试图弥合这一差距。它建立在一个把连续优化与组合优化（例如图上的）混合在一起的通用优化框架之上，我们称之为“凸集图”（Graphs
of Convex Sets，GCS）。

为了引出动机，让我们想想为什么 PRM
难以处理连续曲率约束。在路线图构建阶段，我们要花大量工作用碰撞检测器证明连接两个顶点的直线段无碰撞（通常只到某个采样分辨率，尽管可以做得更好
[83]）。然后，在线查询阶段，我们在离散图中搜索一条从起点到目标的（不连续）分段线性最短路径。一旦我们想光滑这条路径或用连续曲线近似它，就无法保证这条路径仍然无碰撞，而且它当然也可能不是最短路径。因为我们的离线路线图构建只考虑了线段，它没有为在线优化留出空间。当我们引入动力学时，这更令人担忧------运动学上可行的路径在加入动态约束后可能不再可行。虽然基于采样的规划#link("https://ompl.kavrakilab.org/planners.html#control_planners")[可以适配]这些所谓的“运动学-动力学规划”或“基于控制的规划”问题，但由于一些#link("https://underactuated.mit.edu/planning.html")[微妙的原因]，这些算法不如纯运动学基于采样的规划版本成功。

#todo-note[在这里加一张 PRM =\> GCS 的图。]

对 PRM
工作流的一个相对较小的改动是：每次我们选一个样本，不是只把构型空间点加入图中，而是把该点扩展成构型空间中的一个（凸）区域。我们很乐意多做一些离线计算来找到又大又好的区域，因为在线查询阶段的回报很显著。首先，我们可以做出稀疏得多的图------少量区域就能覆盖构型空间的很大一部分------这也让我们能扩展到更高维。但也许更重要的是，现在我们有灵活性在连续曲线上在线优化，只要它们保持在凸区域内。这需要对图搜索算法进行推广，使其能同时优化穿过图的离散路径和连续曲线的参数；这正是
GCS 提供的推广。

=== 6.4.1 凸集图

GCS 框架最初在 [84] 中提出，我们在 Drake
中有成熟的#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1geometry_1_1optimization_1_1_graph_of_convex_sets.html")[实现]。它是一个通用优化框架，用于结合组合优化（如图搜索）与连续优化（如我们上面研究的运动学轨迹优化）。GCS
可以为任何“网络流”优化提供连续扩展（参见
[85]），但对于运动规划，我们感兴趣的第一个问题是图上的最短路径。

考虑一个非常经典的问题：在左图所示的图上找到从源点 $s$ 到目标 $t$
的（加权）最短路径。该问题由一组顶点、一组（可能有向的）边以及每条边的通行代价描述。

#figure(image("figures/shortest_path.svg", width: 49.0%),
  caption: [
    左：图上的最短路径问题。右：凸集图。
  ]
)

#figure(image("figures/shortest_path_between_convex_sets.svg", width: 49.0%),
  caption: [
    凸集之间的最短路径。
  ]
)

GCS
对这个问题提供了一个简单但强大的推广：每当我们访问图中的一个顶点时，也允许从与该顶点关联的一个凸集中选取一个元素。边的长度可以是相应集合中连续变量的凸函数，我们还可以在边上写凸约束（任何解路径都必须满足）。

凸集图上的最短路径问题可以编码 NP-Hard
问题，但它们可以表述为混合整数凸优化（MICP）。这个框架之所以强大，是因为这个
MICP
有非常强且高效的#emph[凸松弛]；这意味着如果从二元变量松弛到连续变量，就能得到（几乎）原
MICP 的解。这意味着求解 GCS
问题达到全局最优时，可以比之前的转写快若干个数量级。但在实践中我们发现，#emph[只求解凸松弛]（再加一点取整）几乎总是足以恢复最优解。如今，在
GCS 的机器人应用中，我们几乎从不求解完整的 MICP。

你可以在我的#link("http://underactuated.mit.edu/optimization.html#gcs")[欠驱动讲义]中找到关于
GCS 的更多细节和例子，以及在 [86] 中对 GCS
作为混合离散与连续优化通用工具的详尽易读论述。

=== 6.4.2 GCS（运动学）轨迹优化

GCS
为在图自然表示的混合离散/连续优化问题上做优化提供了非常通用的机制。但我们怎样把运动规划问题转写成
GCS？我们首先在论文《Motion planning around obstacles with convex
optimization》[87]
中提出了这里描述的转写。既然本章已经花时间讨论了运动规划问题固有的非凸性，你就能理解我们为什么喜欢这个标题！我们能使用凸优化有效地全局求解这些问题，应该会有点让人惊讶。

暂时假设给定无碰撞空间的一个凸分解。这是一个强假设，我们将在下面论证它。

#figure(image("figures/gcs_simple_2d_obstacles.svg", width: 49.0%),
  caption: [
    #emph[左：] 一个带红色障碍物的简单二维构型空间。#emph[右：]
    无碰撞构型空间的一个凸分解。
  ]
)

#figure(image("figures/gcs_simple_2d_regions.svg", width: 49.0%),
  caption: [
    无碰撞构型空间的凸区域分解。
  ]
)

注意，如果我们在同一个凸无碰撞区域中有两个点，那么连接它们的直线也保证无碰撞。当点位于两个构型空间区域的交集中时，它们可以连接穿过多个区域的连续路径。这就是我们转写的精髓。这意味着，对于
GCS
中的每次访问顶点，我们希望在一个构型空间区域中选取#emph[两个点]，使路径位于该区域内。所以
GCS 中的凸集不是构型空间区域本身，而是对于 $n$ 维构型空间有 $2 n$
个变量的集合，前 $n$ 个和后 $n$
个都在该构型空间区域内。用集合记号说，就是该集合与自身的笛卡尔积。当且仅当构型空间区域相交时，我们在这些集合之间加无向边，并在每条边上加约束：第一个集合中的第二个点必须等于第二个集合中的第一个点。

#example-box(title: "简单二维构型空间中的 GcsTrajOpt")[

让我们在上面描绘的简单构型空间上运行 GCS
轨迹优化。我把起点放在左下角，目标放在右上角。我会运行算法两次：一次用最小距离目标，一次用最小时间目标（带速度约束）：

#figure(image("figures/gcs_simple_2d_first_order_min_length.svg", width: 49.0%),
  caption: [
    #emph[左：] 最小距离代价下的 GcsTrajOpt 解。#emph[右：]
    最小时间代价（带速度约束）下的 GcsTrajOpt 解。
  ]
)

#figure(image("figures/gcs_simple_2d_first_order_min_time.svg", width: 49.0%),
  caption: [
    最小时间代价（带速度约束）下的 GcsTrajOpt 解。
  ]
)

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/gcs_simple_2d_cspace.ipynb")[Colab 笔记本]

]

我们可以大幅推广。与其在每个集合中只放一条线段，我们可以利用贝塞尔曲线的凸包性质保证固定次数的整条连续路径都位于集合内。利用贝塞尔曲线的导数性质，我们可以对速度加入凸约束（例如速度限制），并保证曲线即使在区域交界处也光滑。不过，为了定义这些速度，我们需要知道沿路径行进的速率，因此我们还引入了时间缩放参数化，很像我们在上面运动学轨迹优化中做的那样，在每个凸集中都有时间缩放参数。

结果是一个相当丰富的轨迹优化框架，它在 GCS
凸优化框架中编码了我们想要用于轨迹优化的许多（但诚然不是全部）代价与约束。例如，我们可以写的目标包括：

- 时间（轨迹时长），
- 路径长度（用上界近似），
- 路径“能量”的上界（例如 $integral \| dot(q) \( t \) \|_2^2$），

以及约束包括：

- 路径导数连续性（到任意阶），
- 速度约束（对所有 $t$ 严格强制，而不只是在采样点），
- 额外的凸位置和/或路径导数约束，例如初始和最终位置速度。

我们自动施加路径连续性约束和区域约束（整条轨迹保持在构型空间区域并集内），并且对所有
$t$
保证，而不只是采样点。你可以找到#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1planning_1_1trajectory__optimization_1_1_gcs_trajectory_optimization.html")[在 Drake 中的实现]。

#example-box(title: "简单二维构型空间中的 GcsTrajOpt（续）")[

这是运行与上面例子几乎相同的最小时间优化的结果，但这次我们用五阶贝塞尔曲线和时间缩放参数化每一段，并要求连续到四阶导数（“snap”）。

#figure(image("figures/gcs_simple_2d_fifth_order_min_time.svg", width: 60.0%),
  caption: [
    五阶贝塞尔曲线的最小时间轨迹。
  ]
)

检查轨迹导数可以看出速度光滑，并且在#emph[整条]轨迹上都保持在速度界
$\[ - 1 \, 1 \]$ 内，而不只是在采样点。

#figure(image("figures/gcs_simple_2d_fifth_order_min_time_velocities.svg", width: 60.0%),
  caption: [
    五阶轨迹的速度界验证。
  ]
)

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/gcs_simple_2d_cspace.ipynb")[Colab 笔记本]

]

非凸轨迹优化当然可以容纳更丰富的代价与约束，但没有 GCS
能提供的全局优化和完备性。我们不断往 GCS
轨迹优化框架中加入更多代价与约束------一些看似非凸的约束其实有精确的凸重表述，另一些有很好的凸近似。这自然引向两种技术的融合：我们可以把更复杂代价与约束的凸近似用于
GCS 凸松弛，然后在取整步骤中使用非线性优化，一旦 GCS
选出了穿过图的离散路径，就精确处理非凸性，从而给出强初始猜测
[88]。在 Drake 中可以通过 GCS 的 `AddCost` 和
`AddConstraint` 方法的 `use_in_transcription`
选项实现，并且只把非线性约束加到 `Transcription::kRestriction`。

#todo-note[更多例子]

=== 6.4.3 （无碰撞）构型空间的凸分解

好，那么我们怎样获得无碰撞构型空间的凸分解？先认真对待与 PRM
的类比。如果我们在构型空间中采样一个无碰撞点，那么把它膨胀成凸区域的正确方式是什么？

当我们处理凸几何时，答案更简单。在我看来，用在欧氏空间 $bb(R)^3$
中的凸形状来近似机器人的几何是合理的。尽管许多机器人（如
iiwa）有非凸网格几何，我们常常可以用更简单凸几何的并集很好地近似它们；有时这些是圆柱和球这样的基本体，或者我们可以直接在网格上做凸分解。但即使几何在欧氏空间中是凸的，把它们当作构型空间中的凸形状通常也是#emph[不合理]的。

有一些例外。如果你的构型空间只涉及平移，或者你的机器人几何对旋转不变（例如点机器人或球形机器人），那么构型空间仍然是凸的；这是最早把构型空间这一概念确立为机器人学核心数学对象的关键观察之一
[89]。这对移动机器人（甚至用球体近似的四旋翼）可以成立。这种情况下，很容易计算采样点处任意一对凸体之间的最小欧氏距离，例如把点膨胀成合适半径的球
[90]。为了找到更大的区域，我们大量使用了 [91]
中提出的、#link("https://drake.mit.edu/doxygen_cxx/group__geometry__optimization.html#gafd8111a93cb3461e05bec3477ee736f6")[在 Drake 中实现]的迭代区域膨胀（IRIS）算法。该算法在寻找分离超平面与寻找最大体积内接椭球之间交替，以“膨胀”区域，使（区域体积的高效近似）局部最大化。

可以把 IRIS
算法扩展到在更一般（非凸）构型空间中寻找大的凸区域。我们用两种方式做到了：

- #strong[使用非线性规划（NP）]。在 [92] 的 IRIS-NP
  算法中（#link("https://drake.mit.edu/doxygen_cxx/group__geometry__optimization.html#ga3a51e0fec449a0abcf498f78a2a390a8")[在 Drake 中实现]），我们把寻找最近碰撞的凸优化替换为
  SNOPT
  这样的非线性优化求解器。我们随机采样潜在碰撞，使算法在概率上可靠；实践中该算法相对较快，但#emph[不保证]区域完全无碰撞。我们最近通过
  #link("https://github.com/orgs/RobotLocomotion/projects/5/views/1?pane=issue&itemId=75484893")[IRIS-NP2]------[93]
  中提出------大幅提升了这条流水线的性能，它能创建更大的区域……
- #strong[使用零阶优化（ZO）]。通过把 IRIS-NP
  中的非线性优化替换为零阶优化（不需要梯度；只使用采样），IRIS-ZO
  产生的区域稍小，但可以轻松并行化 [93]。
- #strong[使用代数运动学 +
  平方和优化]。利用我们大多数机器人的运动学可以用（有理）多项式表示这一想法，我们可以使用多项式优化工具来搜索严格的非碰撞证书
  [94]（#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1geometry_1_1optimization_1_1_cspace_free_polytope.html")[在 Drake 中实现]）。这种方法往往较慢，但结果是可靠的。我们在这里必须做的一个牺牲是，我们在原空间的#link("http://underactuated.mit.edu/lyapunov.html#stereographic")[球极投影]坐标中寻找凸区域。实践中这代表坐标系的轻微扭曲（因此轨迹……）。

#example-box(title: "构型空间中的 IRIS")[

让我们在之前玩过的 iiwa 伸进架子的例子中运行
`IrisNp`（IRIS-NP）算法。我们将使用机械臂完整的 7
个自由度以及原始碰撞几何。我希望这个例子展示两件事：(1) 使用 `IrisNp`
的机制；(2) 即使面对复杂的构型空间几何，这些 IRIS 区域也能覆盖很多体积。

`IrisNp`
可以用单个种子点配置；算法迭代会从该点周围的小区域开始，并把它“膨胀”以最大化构型空间体积的局部近似。我们可以用
`InverseKinematics` 找到一个伸进顶层架子的种子构型
$q$。但如果我们只从那里运行
IRIS，它找到的区域不会填满架子内部空间，而会爬出架子去覆盖架子外部大得多的构型空间。为了避免这一点，我们会运行
IRIS 两次：一次用机器人的“home
构型”作为种子，它会在架子外长出一个区域。然后我们再用架子内的 IK
种子运行
IRIS，但加一个额外约束，用第一个区域作为障碍物（要求它们不重叠）。这会迫使第二个区域利用架子内部的体积来最大化体积。

笔记本还展示了第二种方法，使用更新的
`IrisNp2`（IRIS-NP2）[93]。我们不用障碍物，而是对架子内若干目标求解
IK，并从包含所有这些构型的最小椭球开始启动
IRIS。从这个起始椭球只运行一次迭代，就能让区域保持在架子内。（`IrisNp2`
不支持构型空间障碍物，所以第一种方法仍然使用 `IrisNp`。）

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/iris_in_configuration_space.ipynb")[Colab 笔记本]

另一种获得这个体积的方法（现在更受我青睐）是：用逆运动学在感兴趣区域收集许多构型空间样本，然后计算
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1geometry_1_1optimization_1_1_hyperellipsoid.html#a0783f7f2e02468471d114e49cbbfa4fd")[`MinimumVolumeCircumscribedEllipsoid`]
用作 IRIS 的
#link("https://drake.mit.edu/doxygen_cxx/structdrake_1_1geometry_1_1optimization_1_1_iris_options.html#ae65f515b41261e98fb16dd1e810cba48")[`starting_ellipse`]。然后我们只运行一次
IRIS
迭代，就得到一个很好的区域，其体积概念对应于覆盖构型空间的这块区域。这种方法避免了把先前区域当作障碍物的假约束（因此能得到更大的区域），运行更快（因为只用一次
IRIS 迭代），也更可并行化。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/iris_in_configuration_space.ipynb")[Colab 笔记本]

]

如果继续沿用与 PRM 的类比，可以想象通过随机采样、拒绝位于碰撞中或已有
IRIS
区域中的样本、然后膨胀剩余样本来做空间的凸分解。但事实上我们可以做得更好------用相同数量的区域覆盖更大比例的构型自由空间，或者用更少的区域覆盖相似体积。我们目前执行这种凸分解的最佳算法是通过计算“可见性图”的“最小团覆盖”
[95]（#link("https://drake.mit.edu/doxygen_cxx/namespacedrake_1_1planning.html#ace53f3f8045d8eb96867bcd6eda63ed0")[在 Drake 中实现]）。

#example-box(title: "简单二维构型空间中的 GcsTrajOpt（续）")[

如果我们在简单二维例子上以构型空间 96%
的覆盖阈值运行“最小团覆盖”算法，就会得到这样的自动分解：

#figure(image("figures/gcs_simple_2d_clique_cover.svg", width: 60.0%),
  caption: [
    自动最小团覆盖分解。
  ]
)

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/gcs_simple_2d_cspace.ipynb")[Colab 笔记本]

]

在实践中，对 7 自由度机械臂、甚至多达约 10
个自由度，尝试计算相当稠密的构型空间覆盖似乎是相当可行的。但对于更高维，我认为试图覆盖构型空间每个角落是一个错误目标。我非常倾向于用代表构型空间中“重要”区域的采样点来初始化团覆盖算法。有时我们通过手动种子（调用逆运动学）来做，或者检查来自遥操作演示、来自另一个规划器（能生成计划但可能没有相同保证）、甚至来自强化学习策略的轨迹。

#example-box(title: "IRIS 构建器")[

这里有一个笔记本，包含若干不同的工具来引导你的 IRIS 区域创建。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/iris_builder.ipynb")[Colab 笔记本]

]

=== 6.4.4 GcsTrajOpt 示例

#example-box(title: "光滑曲线应该用什么代价函数？")[

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/gcs_derivatives.ipynb")[Colab 笔记本]

]

#example-box(title: "iiwa 伸进架子")[

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/iris_builder.ipynb")[Colab 笔记本]

]

#example-box(title: "双臂 iiwa")[

]

=== 6.4.5 变体与扩展

快速路径规划（FPP）[96]。许多运动规划实例不需要 GCS
的全部能力；启发式近似常常能找到很好的解。FPP
不是同时考虑离散与连续变量来求解完整 GCS
问题，而是在离散问题与连续问题之间交替，寻找局部极小值。FPP 通常比
`GcsTrajectoryOptimization` 更快，并且由于使用交替，它能处理
`GcsTrajectoryOptimization`
无法处理的导数约束（例如加速度约束）。不过，FPP
能支持的凸集/约束类别更有限。（Drake
实现#link("https://github.com/RobotLocomotion/drake/issues/20388")[即将推出]！）

在流形上的 GCS，包括移动操作 [97] 和双臂操作 [98]。

带动态约束的
GCS。对于由分段仿射动力学描述、具有凸目标和约束的离散时间系统，GCS
提供了迄今为止最强的表述
[84]。也可以更直接地推理连续曲线上的连续动态约束（更多内容即将推出！）。

穿过接触的规划。令人惊叹的是，我们现在对带接触的准静态操作有了紧的凸松弛
[99]。最初的例子相当简单（以便我们仔细研究问题，并把求解器扩展的细节推后），但你可以期待我们很快在这个方向带来更多内容。

不确定性下的规划（即将推出！）。

任务与运动规划（即将推出！）。[100] 展示了从时序逻辑到 GCS
的自然转写。

GCS 作为（反馈）策略（即将推出！）。

== 6.5 时间最优路径参数化

#todo-note[完成这一节！Boyd 的论文对凸目标的写法更清楚一些。Tobia
说他对更高阶导数也有一些笔记。]

一旦有了运动计划，一个自然的问题是：在速度、加速度和力矩限制约束下，我们最快能以多快执行这个计划？

为了研究这个，让我们再次定义一个轨迹
$upright(bold(q)) \( t \)$，通过路径参数化 $upright(bold(r)) \( s \)$
和时间参数化 $s \( t \)$ 定义在区间 $t in \[ t_0 \, t_f \]$ 上，使得

$ upright(bold(q)) \( t \) = upright(bold(r)) \( s \( t \) \) \, upright(" 其中 ") s \( t \) in \[ 0 \, 1 \] \, s \( t_0 \) = 0 \, s \( t_f \) = 1 . $

我们将约束 $forall t in \[ t_0 \, t_f \] \, dot(s) \( t \) > 0$，使得从
$s$ 到 $t$ 的逆映射总是存在。这种参数化的好处是，当
$upright(bold(r)) \( s \)$ 固定时，我们可能想放在
$upright(bold(q)) \( t \)$ 上的许多目标和约束，实际上在 $s \( t \)$
的导数中是凸的。为了看到这一点，使用简写
$upright(bold(r))' \( s \) = frac(partial upright(bold(r)), partial s) \, upright(bold(r))'' \( s \) = frac(partial^2 upright(bold(r)), partial s^2)$
等，写出

$ dot(upright(bold(q))) & = upright(bold(r))' \( s \) dot(s) \,\
dot.double(upright(bold(q))) \( t \) & = upright(bold(r))'' \( s \) dot(s)^2 + upright(bold(r))' \( s \) dot.double(s) . $

甚至更重要/更令人兴奋的是，把这些项代入#link("https://underactuated.mit.edu/multibody.html#manipulator")[机械臂方程]，得到：

$ upright(bold(u)) \( s \) = upright(bold(m)) \( s \) dot.double(s) + upright(bold(c)) \( s \) dot(s)^2 + macron(upright(bold(tau)))_g \( s \) \, $

其中 $upright(bold(u)) \( s \)$ 是在缩放时间 $s \( t \)$
的指令力矩，并且

$ upright(bold(m)) \( s \) & = upright(bold(M)) \( upright(bold(r)) \( s \) \) upright(bold(r))' \( s \) \,\
upright(bold(c)) \( s \) & = upright(bold(M)) \( upright(bold(r)) \( s \) \) upright(bold(r))'' \( s \) + upright(bold(C)) \( upright(bold(r)) \( s \) \, upright(bold(r))' \( s \) \) upright(bold(r))' \( s \) \,\
macron(upright(bold(tau)))_g \( s \) & = upright(bold(tau))_g \( upright(bold(r)) \( s \) \) . $

下一个关键步骤是引入变量替换：$b \( s \( t \) \) = dot(s)^2 \( t \)$，并注意†
$b' \( s \) = 2 dot.double(s)$。

† 因为 $dot(b) \( s \) = b' \( s \) dot(s)$ 且
$dot(b) \( s \) = 2 dot(s) dot.double(s)$。

我们将用参数化轨迹在区间 $s in \[ 0 \, 1 \]$ 上表示
$b \( s \)$。让我们看看可以在采样时间点 $s_i = s \( t_i \)$
处把一组极其有用的代价与约束写成 $b \( s \)$ 的凸函数：

- 单调性约束：$ b \( s_i \) gt.eq epsilon.alt arrow.r.double dot(s) \( t_i \) > 0 . $
- 速度限制是包围盒约束：$ forall j \, thin dot(q)_(m i n \, j)^2 lt.eq r'_j \( s_i \)^2 b \( s_i \) lt.eq dot(q)_(m a x \, j)^2 arrow.r.double dot(upright(bold(q)))_(m i n) lt.eq dot(upright(bold(q))) \( t_i \) lt.eq dot(upright(bold(q)))_(m a x) . $
- 加速度限制是线性约束：$ dot.double(upright(bold(q)))_(m i n) lt.eq upright(bold(r))'' \( s_i \) b \( s_i \) + 1 / 2 upright(bold(r))' \( s_i \) b' \( s_i \) lt.eq dot.double(upright(bold(q)))_(m a x) arrow.r.double dot.double(upright(bold(q)))_(m i n) lt.eq dot.double(upright(bold(q))) \( t_i \) lt.eq dot.double(upright(bold(q)))_(m a x) . $
- 力矩限制是线性约束：

$ upright(bold(u))_(m i n) lt.eq 1 / 2 upright(bold(m)) \( s_i \) b' \( s_i \) + upright(bold(c)) \( s_i \) b \( s_i \) + macron(upright(bold(tau)))_g \( s_i \) lt.eq upright(bold(u))_(m a x) arrow.r.double\
upright(bold(u))_(m i n) lt.eq upright(bold(u)) \( t_i \) lt.eq upright(bold(u))_(m a x) . $

- 最小化总时长是凸目标：$ t_f - t_0 = integral_(t_0)^(t_f) 1 d t = integral_0^1 1 / sqrt(b \( s \)) d s . $
  这看起来非凸，但可以用……写出来。

虽然我们希望有限数量的约束足以蕴含这些约束在整个时间区间
$\[ t_0 \, t_f \]$
上成立，但实践中我们只在足够多的采样时刻强制约束，放弃严格保证。

这些时间最优路径参数化（TOPP）在 1980 年代被广泛研究（例如
[101]），用的是定制算法，例如试图找出 bang-bang
轨迹的所有切换时刻。[102, 103, 104]
建立了这里描述的与凸优化的联系。[105]
做了一个流行的数值实现，叫做
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1multibody_1_1_toppra.html")[TOPPRA]（基于可达性分析的时间最优路径参数化）。我们在
[87]
中大量使用了这些思想（并详细阐明了与贝塞尔曲线参数化的联系）。你可以在
Drake 中找到
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1trajectories_1_1_path_parameterized_trajectory.html")[PathParameterizedTrajectory]
类。

一个常见问题是，TOPP
能否用来写轨迹的#emph[加加速度]（或更高阶导数）的凸约束：

$ accent(upright(bold(q)), ⃛) \( t \) = upright(bold(r))''' \( s \) dot(s)^3 \( t \) + 3 upright(bold(r))'' \( s \) dot(s) \( t \) dot.double(s) \( t \) + upright(bold(r))' \( s \) accent(s, ⃛) \( t \) . $

这个问题之所以出现，是因为许多工业机械臂有必须遵守的加加速度限制。[103]
处理了这个问题的一个版本。（更多内容即将推出……）

== 6.6 习题

#exercise-box(title: "开门")[

在本习题中，你将实现一个基于优化的逆运动学求解器来打开橱柜门。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/exercises/door_opening.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 写出抓住橱柜把手这一 IK 问题的约束；
+ 把 IK 问题形式化为优化问题的一个实例；
+ 用 MathematicalProgram 实现该优化问题。

]

#exercise-box(title: "RRT 运动规划")[

在本习题中，你将实现并分析课堂上介绍的 RRT 算法。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/exercises/rrt_planning.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 为 Kuka 机械臂实现 RRT 算法；
+ 回答关于其性质的问题；
+ 为 Kuka 机械臂实现 RRT-Connect 算法。

]

#exercise-box(title: "改进 RRT 路径质量")[

由于节点生成是随机过程，RRT 输出的路径常常看起来有些笨拙（“RRT
之舞”是许多机器人学家最喜欢的舞步）。有许多策略可以改进路径质量，在本问题中我们探索两种。为了本问题，我们假设路径质量指路径长度，即目标是找到最短可能路径，距离以关节空间欧几里得距离度量。

+ 改进路径质量的一种策略是通过“捷径化”后处理路径，尝试用更短的线段替换路径中已有部分
  [106]。这通常用以下算法实现：1）沿路径随机选择两个不相邻的节点。2）尝试用
  RRT
  的扩展算子连接它们。3）如果所得路径更好，就用新的更好路径替换现有路径。重复步骤
  1-3，直到满足终止条件（通常是有限步数或时间）。对本问题，我们可以假定扩展算子是关节空间中的直线。考虑下图，其中
  RRT 找到了一条从 $q_(s t a r t)$ 到 $q_(g o a l)$
  相当笨拙的路径。有一个障碍物（红色），$q_(s t a r t)$ 和 $q_(g o a l)$
  用蓝色标出（免责声明：此图是手动生成的，用作说明示例）。

#figure(image("figures/shortcutting.png", width: 80.0%),
  caption: [
    捷径化示例。
  ]
)

找出使捷径化算法产生更短路径的一对节点（即当前解路径上两个节点，直接连接它们会得到更短的路径）。假定距离度量是二维欧几里得距离。
\2.
作为后处理技术，捷径化在现有路径上推理，并允许对图做局部“重连”。它是一种启发式，并不保证树会编码最短路径。为了探索这一点，让我们放大
RRT 的一次迭代（如下图所示），其中 $q_(s a m p l e)$
是随机生成的构型，$q_(n e a r)$ 是现有树上最近的节点，$q_(n e w)$ 是从
$q_(n e a r)$ 沿 $q_(s a m p l e)$ 方向的 RRT 扩展步。当标准 RRT
算法（你在前面习题中实现的）把 $q_(n e w)$
加入树时，它的父节点是哪个节点？如果我们希望树编码从起始节点
$q_(s t a r t)$ 到树中每个节点的最短路径，$q_(n e w)$
的父节点应该是什么？

#figure(image("figures/rrtstar_step.png", width: 60.0%),
  caption: [
    RRT\* 重连步骤示意。
  ]
)

这种动态“重连”以发现最小代价路径（对我们而言是最短距离）的思想，是 RRT
渐近最优变体 RRT\* [107] 的关键。随着样本数趋于无穷，RRT\*
会找到到目标的最优路径！这与“朴素”RRT
不同，后者可证明是次优的（这个证明的直觉是：RRT
在搜索时会“困住”自己，因为无法找到更好的路径）。

]

#exercise-box(title: "用凸优化分解无障碍空间")[

在本习题中，你将实现 IRIS 算法 [91]
的一部分；该算法通过一系列凸优化计算大的无障碍空间区域。这些区域可以被多种规划方法使用，搜索从起点到目标、同时保持无碰撞的轨迹。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/exercises/taskspace_iris.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 实现一个 QP，找到障碍物上离自由空间中椭球最近的点；
+ 实现算法的一部分：搜索一组把自由空间椭球与所有障碍物分离的超平面。

]

#exercise-box(title: "规划并放置")[

在本习题中，你将建立在前面几章字母资产操作习题之上。你将使用 RRT-Connect
规划并仿真一条在杂乱环境中操作你姓名首字母的无碰撞轨迹。然后，你将实现捷径化来改善路径质量并减少一些“RRT
之舞”。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/exercises/5_plan_place_initials.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 定义关键帧位姿；
+ 实现一个基于优化的逆运动学函数，对每个关键帧位姿求解可行的机器人构型；
+ 实现 RRT-Connect；
+ 实现捷径化。

]

#exercise-box(title: "用 IRIS 和 GCS 在关节空间中规划穿越架子的 Iiwa 路径")[

在本习题中，你将练习用 IRIS 寻找大的无碰撞构型空间区域，并用 GCS 为 Kuka
Iiwa 机械臂在关节空间中穿越这些区域规划轨迹。你将在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/exercises/gcs_with_kuka_iiwa.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 在关节空间中围绕期望的起点和终点定义并计算 IRIS 区域；
+ 表述一个穿过 IRIS 区域的 GCS 轨迹规划问题，并求解以规划 Iiwa
  的关节空间路径。

]

#exercise-box(title: "围绕架子外部的轨迹优化")[

通过本习题，你将更好地理解机器人周围的环境如何影响你表述和求解轨迹优化问题时所采用的技术。具体来说，我们将考察在
Iiwa 运动学 workspace
边界附近操作，以及当夹爪绕过架子外部时复杂碰撞约束的影响。你将在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/trajectories/exercises/kinematic_trajopt_around_shelf_iiwa.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 在 Kuka Iiwa 的完整关节空间中定义并求解不带碰撞约束的运动学轨迹优化；
+ 给先前表述加入碰撞约束，用先前的“空手道劈砍”轨迹作为初始猜测，诊断为什么第二次迭代在默认求解器参数内无法收敛；
+ 研究信息更丰富的初始猜测如何更快地收敛到解。

]
