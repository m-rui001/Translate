#import "template.typ": *

= 第 3 章 基本拾放

#figure(image("figures/pick.png", width: 70.0%),
  caption: [
    你的挑战：命令机器人拿起红色积木，并把它放到期望的位置/朝向上。
  ]
)

#todo-note[等我们拿到更好的 Schunk 模型后更新这张图。]

舞台已经搭好。你有你的机器人，我有一块红色泡沫积木。我要把它放在机器人面前的桌子上，你的目标是把它移动到桌面上期望的位置/朝向。我想把#emph[感知]问题再推迟一章，因此允许你假设自己能完美测量积木当前的位置/朝向。即便没有感知，完成这个任务也需要我们建立一套关于几何与运动学的基本工具箱；这是一个自然的起点。

首先，我们来建立一些运动学的术语和记号。在这个领域里，仔细的记号能带来巨大的回报，而草率的记号不可避免地会导致困惑与
bug。Drake
的开发者花了很多功夫来建立并记录一套一致的#link("https://drake.mit.edu/doxygen_cxx/group__multibody__notation.html")[多体记号]，我们称之为“单字记号”（Monogram
Notation）。文档里甚至包含这套记号背后的一些动机与哲学。本书将通篇使用单字记号。

如果你想获得比我这里更多的运动学背景，我最喜欢的参考书仍然是
[14]。至于免费的在线资源，Murray 等人 1994 年那本书的第 2、3
章（现在已经免费在线）[15] 也写得很好；Lynch 和 Park 的
#link("http://hades.mech.northwestern.edu/index.php/Modern_Robotics")[Modern Robotics]
前七章同样出色
[16]（他们还配了很好的视频）。遗憾的是，三本不同的参考书会给你三套（略有）不同的记号；我们的记号与
[14] 最相似。单字记号在 [17]
中有比较详细的展开。

请不要被需要了解的背景材料之多吓到！我个人的看法是，清晰地理解少数几个基本思想，就能让你在这里非常得心应手。细节以后需要时再补。

== 3.1 单字记号

#emph[接下来的概念看似简单，实则相当微妙。我见过非常聪明的人以为自己懂了，然后一次又一次地在记号上栽跟头。我自己也栽了好多年。请花一分钟仔细读读！]

也许几何学中最基本的概念是点的概念。点占据空间中的位置，并且可以有名字，例如点
$A$、$C$，或者更具描述性的名字，比如用 $B_(c m)$ 表示刚体 $B$
的质心。我们用位置向量 $p^A$ 来表示点的位置；这里的 $p$
代表位置（position），而不是点（point），因为其他几何量也可能有位置。

但我们得更仔细一些。位置实际上是一个相对量。严格地说，我们只应该写两个点彼此之间的位置。例如，我们用
$""^A p^C$ 表示点 $C$ 相对于点 $A$
的位置。左边的上标看起来很奇怪，但等我们开始变换点时，就会看到它带来的好处。

每当我们把一个（相对）位置描述为一组数值构成的向量时，就必须明确我们使用的是哪个坐标系，具体来说就是“表达坐标系”（expressed-in
frame）。我们所有的坐标系都由满足“右手定则”的正交单位向量定义。坐标系也有名字，比如
$F$。如果我想写点 $C$ 相对于点 $A$ 的位置、并表达在坐标系 $F$ 中，就写成
$""^A p_F^C$。如果我只想要这个向量的某个分量，例如 $x$ 分量，就用
$""^A p_(F_x)^C$。从某种意义上说，“表达坐标系”是一个实现细节；只有当我们想把这个多体量表示成向量（例如在计算机中）时，才需要它。

这套记号确实很重。我自己也并不喜欢它，但它是我拥有的最耐用的记号；当上下文清楚时，我们会使用简写。

#figure(image("figures/frames.png", width: 22.0%),
  caption: [
    坐标系示意。
  ]
)

有几个非常特殊的坐标系。我们用 $W$ 表示#emph[世界坐标系]。在 Drake
中，我们按车辆坐标来理解世界坐标系（$x$ 正方向朝前，$y$
正方向朝#emph[左]，$z$
正方向朝上）。另外一类特别重要的坐标系是#emph[体坐标系]：多体物理引擎中的每一个刚体都附有一个唯一的坐标系。我们通常用
$B_i$ 表示第 $i$ 个刚体的坐标系。

坐标系也有位置------它与其原点重合。因此，写 $""^W p_W^A$ 来表示点 $A$
相对于世界坐标系原点、表达在世界坐标系中的位置，完全合法。这里就轮到简写了。如果一个量的位置是从某个坐标系量起的，并且也表达在同一个坐标系中，我们就可以放心地省略下标：$""^F p^A equiv ""^F p_F^A$。此外，如果省略了“相对于”的部分，我们就假定这个点是相对于
$W$ 量起的，于是 $p^A equiv zws^W p_W^A$。

#figure(image("figures/notation.svg", width: 60.0%),
  caption: [
    单字记号示意。
  ]
)

坐标系还有朝向。我们用 $R$ 表示#emph[旋转]，并沿用同样的记号，写
$""^B R^A$ 表示坐标系 $A$ 相对于坐标系 $B$
的朝向。与向量不同，纯旋转没有额外的“表达坐标系”。

一个坐标系 $F$
可以由相对于另一个坐标系的位置和旋转完整地指定。把它们合在一起，我们称之为#link("https://drake.mit.edu/doxygen_cxx/group__multibody__spatial__pose.html")[#emph[空间位姿]]，或简称#emph[位姿]。#emph[空间变换]（或简称#emph[变换]）是位姿的“动词形式”。在
Drake 中，我们用
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1math_1_1_rigid_transform.html")[`RigidTransform`]
表示位姿/变换，并用字母 $X$ 来表示它。$""^B X^A$ 是坐标系 $A$
相对于坐标系 $B$ 的位姿。当我们谈论物体 $O$
的位姿、又没有明确提到参考坐标系时，我们指的是 $""^W X^O$，其中 $O$
是该物体的体坐标系。对位姿，我们不使用“表达坐标系”下标；我们总是希望位姿表达在参考坐标系中。

Drake
的#link("https://drake.mit.edu/doxygen_cxx/group__multibody__notation.html")[文档]还讨论了如何在代码中使用这套记号。简而言之，$""^B p_C^A$
写作 `p_BA_C`，$zws^B R^A$ 写作 `R_BA`，$zws^B X^A$ 写作
`X_BA`。我保证，它确实好用。

== 3.2 通过空间变换进行拾放

有了记号之后，我们就可以表述基本拾放问题的方法了。设我们的物体为
$O$，夹爪为 $G$。理想化的感知传感器告诉我们
$""^W X^O$。我们再创建一个坐标系 $O_d$ 来描述物体的“期望”位姿
$""^W X^(O_d)$。于是拾放操作就简单地变成了让 $X^O = X^(O_d)$。

#todo-note[在这里加一张图（等 Terry 的 PR 合入后）。]

为此，我们假设：夹爪张开时，物体相对于世界不动（$""^W X^O$
为常数）；夹爪闭合时，物体相对于夹爪不动（$""^G X^O$
为常数）。那么我们可以：

- 在世界中把夹爪 $X^G$
  移动到一个相对于物体的合适位姿：$""^O X^(G_(g r a s p))$；
- 闭合夹爪；
- 把夹爪和物体一起移动到期望位姿 $X^O = X^(O_d)$；
- 张开夹爪，收回手。

还有一个重要细节：为了接近物体而不与它碰撞，我们会在物体上方插入一个“预抓取位姿”
$""^O X^(G_(p r e g r a s p))$
作为中间步骤。放下物体时，我们也用同一个变换从物体处撤回。

显然，编写这个策略需要良好的工具来处理这些变换，并把夹爪位姿与机器人的关节角联系起来。

== 3.3 空间代数

从这里开始，我们会看到这套厚重记号带来的回报：我们要定义在不同坐标系之间转换位置、旋转、位姿等的规则。没有这套记号时，这不可避免地要让我把右手举在空中比划“右手定则”，脑袋在空间里转来转去。有了记号，事情就变成简单地把符号对齐；而我们更有可能得到正确答案！

下面是我们的空间量的基本代数规则：

- 当参考符号与目标符号匹配时，表达在同一坐标系中的位置可以相加：$ zws^A p_F^B + zws^B p_F^C = zws^A p_F^C . $
  加法满足交换律，加法逆元也定义良好：$ zws^A p_F^B = - zws^B p_F^A . $
  这些应该相当直观；请务必自己验证一下。
- 用一个旋转相乘可以改变“表达”坐标系：$ zws^A p_G^B = zws^G R^F zws^A p_F^B . $
  你可能会惊讶，仅靠一个旋转就足以改变表达坐标系，但这是真的。表达坐标系的位置#emph[不]影响两点之间的相对位置。
- 当参考符号与目标符号匹配时，旋转可以相乘：$ zws^A R^B med zws^B R^C = zws^A R^C . $
  逆运算也同样容易定义：$ [zws^A R^B]^(- 1) = zws^B R^A . $
  当旋转用旋转矩阵表示时，这就是字面上的矩阵求逆；而由于旋转矩阵是正交归一的，我们还有
  $R^(- 1) = R^T$。
- 当位置是相对于一个坐标系量起（并且也表达在同一个坐标系中）时，变换把这一切打包成一个方便的记号：$ zws^G p^A = zws^G X^F zws^F p^A = zws^G p^F + zws^F p_G^A = zws^G p^F + zws^G R^F zws^F p^A . $
- 变换可以复合：$ zws^A X^B zws^B X^C = zws^A X^C \, $
  并且有逆：$ [zws^A X^B]^(- 1) = zws^B X^A . $
  请注意，对于变换，我们一般#emph[没有] $X^(- 1)$ 等于
  $X^T$，不过它仍然具有简单的形式。

在实践中，变换是用#link("https://drake.mit.edu/doxygen_cxx/group__multibody__spatial__pose.html")[齐次坐标]实现的，但眼下我很乐意把它留作实现细节。

#example-box(title: "从相机坐标系到世界坐标系")[

【原书待补】 在这里加一张图。

设想我有一台固定在 workspace 中某个位姿的深度相机。把相机坐标系称为
$C$，用 $zws^W X^C$ 表示它在世界中的位姿。

深度相机返回的是相机坐标系中的点。因此，我们用 $zws^C p^(P_i)$ 来写点
$P_i$ 的位置。如果想把点转换到世界坐标系，只需做
$ p^(P_i) = X^C zws^C p^(P_i) . $

这是我们的一个主力操作。我们经常要把来自多个相机的点合并起来（通常合并到世界坐标系），并且总是需要以某种方式把相机坐标系与机器人坐标系联系起来。逆变换
$zws^C X^W$ 把世界坐标投影到相机坐标系，通常被称为相机的“外参”。

]

=== 3.3.1 三维旋转的表示

在上面的空间代数中，我用抽象的旋转概念写出了旋转规则。但要实现这套代数，我们得决定如何用少量实数值来表示这些旋转。三维旋转有#link("https://en.wikipedia.org/wiki/Rotation_formalisms_in_three_dimensions")[许多可能的表示]，它们各自适合不同的运算；遗憾的是，没有哪一种表示能统治所有场合。（这也是为什么二维里一切都更好的众多原因之一！）常见的表示包括
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1math_1_1_rotation_matrix.html")[3×3 旋转矩阵]、#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1math_1_1_roll_pitch_yaw.html")[欧拉角（例如横滚-俯仰-偏航）]、#link("https://devdocs.io/eigen3/classeigen_1_1angleaxis")[轴角]（也称“指数坐标”）以及#link("https://devdocs.io/eigen3/classeigen_1_1quaternion")[单位四元数]。在
Drake 中，我们提供了所有这些表示，并能轻松地在它们之间来回转换。

一个 3×3
的#link("https://drake.mit.edu/doxygen_cxx/group__multibody__spatial__pose.html#orientation_discussion")[旋转矩阵]是一个正交归一矩阵，其列由
$x$、$y$、$z$ 轴组成。具体来说，变换 $zws^G R^F$ 的第一列是坐标系 $F$ 的
$x$ 轴在 $G$ 中的表达，等等。

#link("https://en.wikipedia.org/wiki/Euler_angles")[欧拉角]通过一系列绕
$x$、$y$、$z$
轴的旋转来指定三维旋转。这些旋转的顺序很重要；可以用许多组合来描述任意三维旋转。所以我们在代码中使用
`RollPitchYaw`（更倾向于用它而不是更笼统的术语“欧拉角”），并#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1math_1_1_roll_pitch_yaw.html")[仔细记录其约定]。横滚是绕
$x$ 轴的旋转，俯仰是绕 $y$ 轴的旋转，偏航是绕 $z$
轴的旋转；这也被称为“外旋 X-Y-Z”欧拉角。

轴角用三个数来描述三维旋转：向量的方向是旋转轴，向量的模长是旋转角。你可以把单位四元数看作一种经过仔细归一化、具有神奇性质的轴角形式。我最喜欢的关于四元数的严谨描述大概是
[18] 的第 1 章。

为什么要这么多表示？“横滚-俯仰-偏航”难道不够吗？遗憾的是，不够。这个局限在考察横滚-俯仰-偏航与旋转矩阵之间的坐标转换时最容易看出。任意横滚-俯仰-偏航都可以转换成旋转矩阵，但逆映射有奇异性。特别是当俯仰角为
$pi / 2$
时，横滚和偏航变得无法区分。这在一个关于“万向节锁”的视频里有很好的描述，也展示了它在物理上的表现。类似地，当旋转角为零时，轴角表示中向量的方向也不是唯一确定的。当我们开始对旋转求导（例如写运动方程）时，这些奇异性就会成为问题。现在人们已经充分理解
[18]，要恰当地表示三维旋转群至少需要四个数；单位四元数是最常见的四元素表示。

== 3.4 正运动学

空间代数已经让我们非常接近拾放算法所需的东西了。但记住，我们与机器人的接口报告的是测量的关节位置，并且期望以关节位置的形式接收指令。所以剩下的任务是在关节角与笛卡尔坐标系之间转换。我们将分步完成，第一步是从关节位置到笛卡尔坐标系：这被称为#emph[正运动学]。

在本书中，我们用向量 $q$
表示机器人的关节位置（也称机器人的“构型”）。如果场景的构型还包括环境中的物体以及机器人，我们就用
$q$ 表示整个构型向量，并用例如 $q_(r o b o t)$
表示其中对应于机器人关节位置的子集。因此，正运动学的目标是产生映射：$ X^G = f_(k i n)^G \( q \) . $
此外，我们希望场景中我们定义的任何坐标系都能使用正运动学。我们的空间记号与空间代数让这个计算相对直接。

=== 3.4.1 运动学树

为了便于运动学及相关的多体计算，`MultibodyPlant`
把世界中的所有刚体组织成树形拓扑。除世界刚体之外的每个刚体都有一个父节点，通过一个
`Joint` 或“浮动基座”与之相连。

#example-box(title: "检查运动学树")[

Drake 提供了一些可视化支持来检查运动学树数据结构。iiwa
的运动学树更像藤蔓而不是树（它是串联机械臂），但灵巧手的树更有意思。我还把我们的积木加进了示例，这样你能看到“自由”刚体只是世界根节点下的另一个分支。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/kinematic_tree.ipynb")[Colab 笔记本]

\[待补：等拓扑可视化做得更好后插入。\]

]

每个 `Joint` 和“浮动基座”都关联着若干位置变量------它是构型向量 $q$
的一个子集------并且知道如何计算跨关节的、依赖构型的变换，从子关节坐标系
$J_C$ 到父关节坐标系
$J_P$：$zws^(J_P) X^(J_C) \( q \)$。此外，运动学树还定义了从关节坐标系到子刚体坐标系的（固定）变换
$zws^C X^(J_C)$，以及从关节坐标系到父坐标系的（固定）变换
$zws^P X^(J_P)$。合起来，我们可以计算任意刚体与其父节点之间依赖构型的变换：$ zws^P X^C \( q \) = zws^P X^(J_P) zws^(J_P) X^(J_C) \( q \) zws^(J_C) X^C . $

#todo-note[补充在 URDF、SDF 等中指定运动学树的示例或链接……]

你可能会以为，每次向 `MultibodyPlant`
添加一个关节就增加一个自由度。实际上恰好相反：每次添加一个#emph[刚体]，就增加了许多自由度；然后你可以添加关节来#emph[移除]这些自由度------关节就是约束。把机器人基座“焊接”到世界坐标系，会移除基座的全部浮动自由度。在子刚体与父刚体之间加一个转动关节，会移除除一个以外的全部自由度，依此类推。

=== 3.4.2 用于拾放的正运动学

为了计算夹爪在世界中的位姿
$X^G$，我们只需在运动学树中查询夹爪坐标系的父节点，然后递归地复合变换，直到到达世界坐标系。

#figure(image("figures/kinematic_frames_iiwa.png", width: 60.0%),
  caption: [
    iiwa（左）与 WSG 夹爪（右）上的运动学坐标系。对于每个坐标系，$x$
    正轴为红色，$y$ 正轴为绿色，$z$ 正轴为蓝色。希望这容易记住：XYZ
    $arrow.l.r.double$ RGB。
  ]
)

#figure(image("figures/kinematic_frames_gripper.png", width: 60.0%),
  caption: [
    WSG 夹爪上的运动学坐标系。
  ]
)

=== 3.4.3 夹爪坐标系的正运动学

我们来求夹爪在世界坐标系中的位姿
$X^G$。我们知道它是机器人构型的函数，而构型只是 `MultibodyPlant`
总状态的一部分（因此存储在 `Context`
中）。下面的示例展示了它是如何工作的。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/forward_kinematics.ipynb")[Colab 笔记本]

关键代码如下：

```python
gripper = plant.GetBodyByName("body", wsg)
pose = plant.EvalBodyPoseInWorld(context, gripper)
```

在幕后，`MultibodyPlant`
完成了我们上面描述的所有空间代数来返回位姿（而且还有一些巧妙的缓存，因为当你想求同一机器人上另一个坐标系的位姿时，可以复用大部分计算）。

=== 3.4.4 “浮动基座”物体的正运动学

考虑一个特殊情形：`MultibodyPlant`
中只添加了一个刚体，且没有任何关节。运动学树只有世界坐标系、刚体坐标系，二者通过“浮动基座”连接。那么正运动学函数
$ X^B = f_(k i n)^B \( q \) \, $ 在这种情况下是什么样子？如果 $q$
本身已经表示浮动基座的构型，那么 $f_(k i n)^B$ 是不是就是恒等函数？

这涉及我们如何表示变换的微妙之处，尤其是我们如何表示三维旋转。虽然我们的
`RigidTransform` 类使用旋转矩阵，但为了让空间代数更高效，我们在构型向量
$q$ 和 `Context` 中实际使用的是单位四元数，以获得紧凑的表示。

因此，在这个例子里，函数 $f_(k i n)^B$ 的软件实现恰恰就是把“位置 $times$
单位四元数”表示转换成“位姿（位置 $times$ 旋转矩阵）”表示的函数。

== 3.5 微分运动学（雅可比）

正运动学机制让我们能够计算夹爪位姿和物体位姿（都在世界坐标系中）。但如果我们的目标是把夹爪#emph[移动]到物体处，就应该理解关节角的变化与夹爪位姿变化之间的关系。这传统上被称为“微分运动学”。

乍一看，这很直接。位姿的变化与关节位置的变化通过正运动学的（偏）导数联系起来：

$ d X^B = frac(partial f_(k i n)^B \( q \), partial q) d q = J^B \( q \) d q . $

函数的偏导数在许多领域被称为“雅可比”（Jacobian）；在机器人学中，把运动学的导数叫别的名字反而少见。

这里的微妙之处，又来自我们对于三维旋转有多种表示（旋转矩阵、单位四元数……）。虽然三维旋转没有哪一种最好的表示，但对于#emph[微分]旋转，#emph[确实]可以有一种典范表示。在不担心奇异性也不损失一般性的情况下，我们可以用一个六分量向量来表示位姿的变化率，即#link("https://drake.mit.edu/doxygen_cxx/group__multibody__spatial__vectors.html")[#emph[空间速度]]：

$ zws^A V_C^B = mat(delim: "[", zws^A omega_C^B; zws^A upright("v")_C^B) . $

$zws^A V_C^B$ 是坐标系 $B$ 相对于坐标系 $A$
的空间速度（也叫“旋量/twist”），表达在坐标系 $C$
中；$zws^A omega_C^B in bb(R)^3$ 是#emph[角速度]（$B$ 相对于 $A$、表达在
$C$ 中），$zws^A upright("v")_C^B in bb(R)^3$
是#emph[平移速度]（沿用与位置相同的简写）。角速度是一个三维向量（有
$w_x \, w_y \, w_z$
分量）；这个向量的模长表示角速率，方向表示（瞬时）旋转轴。人们容易把它想成横滚、俯仰、偏航的时间导数，但事实并非如此；它可以通过一个#link("https://github.com/RobotLocomotion/drake/blob/d1a1d14b323c8a4a481a8d11fc8e9c527d63bf20/multibody/tree/rpy_ball_mobilizer.cc#L223")[线性映射]很容易地与那种表示互相转换。它也不是轴角表示的时间导数；那种转换可以在例如#link("https://math.stackexchange.com/questions/4534687/axis-angle-representation-of-angular-velocity")[这里]找到。

空间速度很好地融入了我们的空间代数：

旋转可以用来改变“表达”坐标系：$ zws^A upright("v")_G^B = zws^G R^F zws^A upright("v")_F^B \, #h(2em) zws^A omega_G^B = zws^G R^F zws^A omega_F^B . $
当表达在同一坐标系中时，角速度可以相加：$ zws^A omega_F^B + zws^B omega_F^C = zws^A omega_F^C \, $（这值得验证一下）并且有加法逆元
$zws^A omega_F^C = - zws^C omega_F^A$。平移速度的复合则稍微复杂一些：

$ zws^A upright("v")_F^C = zws^A upright("v")_F^B + zws^B upright("v")_F^C + zws^A omega_F^B times zws^B p_F^C . $

#details-box(summary: "这可以通过几步推导得到（点击三角形展开）")[

对 $ zws^A p^C = zws^A X^B zws^B p^C = zws^A p^B + zws^A R^B zws^B p^C $
求导，得到

$ zws^A upright("v")^C = & zws^A upright("v")^B + zws^A dot(R)^B zws^B p^C + zws^A R^B zws^B upright("v")^C\
= & zws^A upright("v")_A^B + zws^A dot(R)^B zws^B R^A zws^B p_A^C + zws^B upright("v")_A^C . $

允许我记 $dot(R) R^T = dot(R) R^(- 1)$ 为
$zws^A dot(R)^B zws^B R^A$（暂时省略坐标系）。事实证明，$dot(R) R^T$
总是反对称矩阵。要对 $R R^T = I$ 求导，得到

$ dot(R) R^T + R dot(R)^T = 0 arrow.r.double dot(R) R^T = - R dot(R)^T arrow.r.double dot(R) R^T = - \( dot(R) R^T \)^T \, $

这正是反对称矩阵的定义。任意 3×3
反对称矩阵都可以用三个数参数化（具体到
$zws^A dot(R)^B zws^B R^A$，这恰恰就是我们的角速度向量
$zws^A omega^B$），并且可以写成叉积，所以
$zws^A dot(R)^B zws^B R^A zws^B p_A^C = zws^A omega_A^B times zws^B p_A^C$。在左右两边同乘
$zws^F R^A$ 改变表达坐标系，就得到我们的结果。

这表明，平移速度的加法逆元并不是通过交换参考坐标系和被测坐标系得到的；它稍微复杂一点：

$ - zws^A upright("v")_F^B = zws^B upright("v")_F^A + zws^A omega_F^B times zws^B p_F^A . $

]

#details-box(summary: "如果你熟悉螺旋理论（例如 [15] 和 [16] 中使用的），点击三角形看看这些约定之间如何对应。")[

螺旋理论（例如 [15] 和 [16]
中使用的）常常使用我们空间速度的一种特殊形式，称为“空间坐标系中的空间速度”/“空间旋量”，它在许多计算中很有用。这个量是
$zws^A V^(B_A)$，其中 $B_A$ 是固连在刚体 $B$ 上的坐标系（因此
$zws^B V^(B_A) = 0$），并且瞬时与 $A$ 处于相同位姿（因此
$zws^A p^(B_A) = 0$，$zws^A R^(B_A) = I$）[16] 第 3.3.2
节。这些条件化简为

$ zws^A V^(B_A) = mat(delim: "[", zws^A omega^(B_A); zws^A upright("v")^(B_A)) = mat(delim: "[", zws^A omega^(B_A) + zws^(B_A) omega_A^B; zws^A upright("v")^B + zws^B upright("v")_A^(B_A) + zws^A omega^B times zws^B p_A^(B_A)) = mat(delim: "[", zws^A omega^B; zws^A upright("v")^B + zws^A omega^B times zws^A p^B) . $

它也被称为“空间螺旋”。在许多机器人学文献中，螺旋 $\( v \, omega \)$
的排列顺序可能与我们的空间速度 $\( omega \, v \)$ 不同。

]

为什么角速度只需要三个分量，而旋转却不能这样？用轴角表示的模长来表示角度是有退化的，因为我们对角度的表示应当在
$2 pi$ 上周期，而用角速度的模长则没问题，因为角速度取值于
$\( - oo \, oo \)$ 而不回绕。

还有一个速度需要留意：我用 $v$ 表示装置的广义速度向量，它与 $q$
的时间导数密切相关（见下文）。空间速度 $""^A V^B$
有六个分量；平移或角速度 $""^B upright("v")^C$ 或 $""^B omega^C$
有三个分量；而广义速度向量的维数则是编码构型变量 $q$
的时间导数所需的任意大小。对于焊接到世界坐标系的
iiwa，这意味着它有七个分量。我尽量在本书中把这些不同的 $v$
排版得不一样。几乎总是能从上下文中清楚地区分它们。

#example-box(title: [不要假定 $dot(q) equiv v$])[

单位四元数表示有四个分量，但它们必须构成一个长度为 1
的“单位向量”。旋转矩阵有 9 个分量，但必须构成一个正交归一且
$det \( R \) = 1$
的矩阵。相当棒的是，对于旋转的时间导数，我们可以使用一个#emph[无约束]的三分量向量，也就是我们所说的角速度向量
$omega$。而且你真的应该用它；去掉这个约束会让数学和数值都更好。

但这会带来一个小麻烦。我们往往想把广义速度想成广义位置的时间导数。当模型中只有我们的
iiwa、且它焊接到世界坐标系时，这成立，因为所有关节都是每个只有一个自由度的转动关节。但一般情况下不能这样假定；当浮动基座的旋转是广义位置的一部分时，就不行。作为证据，这里有一个简单的例子：只往
`MultibodyPlant` 里加载一个刚体，然后打印它的 `Context`。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/qdot_vs_v.ipynb")[Colab 笔记本]

输出长这样：

```
Context
--------
Time: 0
States:
  13 continuous states
    1 0 0 0 0 0 0 0 0 0 0 0 0

plant.num_positions() = 7
plant.num_velocities() = 6

Position names: ['$world_base_link_qw', '$world_base_link_qx', '$world_base_link_qy', '$world_base_link_qz', '$world_base_link_x', '$world_base_link_y', '$world_base_link_z']
Velocity names: ['$world_base_link_wx', '$world_base_link_wy', '$world_base_link_wz', '$world_base_link_vx', '$world_base_link_vy', '$world_base_link_vz']
```

你可以看到，这个系统总共有 13 个状态变量。其中 7 个是位置
$q$，因为我们在位置向量中使用单位四元数；而速度只有 6 个
$v$，因为速度向量中使用角速度。显然，如果向量长度都不匹配，我们#emph[就没有]
$dot(q) = v$。

处理这个表示细节并不难；Drake 提供了 `MultibodyPlant` 方法
`MapQDotToVelocity` 和 `MapVelocityToQDot`
在二者之间来回转换。但你必须记得使用它们！

]

由于三维旋转有多种可能的表示，而且 $dot(q)$ 与 $v$
可能不同，实际上存在#strong[许多]不同的运动学雅可比。你可能会听到“解析雅可比”这个词，它指的是正运动学的显式偏导数（如式
（式）
所写）；以及“几何雅可比”，它把左侧的三维旋转换成空间速度。在 Drake 的
`MultibodyPlant`
中，我们目前通过以下方法提供几何雅可比版本：`CalcJacobianAngularVelocity`、`CalcJacobianTranslationalVelocity`
和
`CalcJacobianSpatialVelocity`；每个方法都有一个参数，用来指定你想要的是关于
$dot(q)$ 还是关于 $v$ 的雅可比。如果你真的喜欢解析雅可比，也可以用 Drake
的自动微分支持来获得它（效率低得多）。

#example-box(title: "拾放的运动学雅可比")[

我们重复上面的设置，但这次打印夹爪坐标系相对于世界坐标系、表达在世界坐标系中的雅可比。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/jacobian.ipynb")[Colab 笔记本]

]

== 3.6 微分逆运动学

几何雅可比给出了广义速度与空间速度之间的线性关系：$ V^G = J^G \( q \) v . $
这能给我们带来产生夹爪坐标系 $G$
变化所需的东西吗？如果我有一个期望的夹爪坐标系速度
$V^(G_d)$，那么命令关节速度 $v = [J^G \( q \)]^(- 1) V^(G_d)$ 怎么样？

=== 3.6.1 雅可比伪逆

每当你写出矩阵的逆时，重要的是检查矩阵是否真的可逆。首先做个合理性检查：$J^G \( q \)$
的维度是多少？我们知道空间速度有六个分量。我们的夹爪坐标系直接固连在
iiwa 的最后一个连杆上，而 iiwa 有七个位置，所以
$J^G \( q_(i i w a) \) in bb(R)^(6 times 7)$。这个矩阵不是方阵，因此没有逆。但自由度比期望空间速度所需的多（列数多于行数）其实是件好事，因为可能有许多能实现期望空间速度的
$v$ 的解。为了从中选一个（最小范数解），我们可以改用
#link("https://en.wikipedia.org/wiki/Moore%E2%80%93Penrose_inverse")[Moore-Penrose 伪逆]
$J^(+)$：

$ v = \[ J^G \( q \) \]^(+) V^(G_d) . $

伪逆是一个美妙的数学概念。当 $J$
是方阵且满秩时，伪逆返回系统真正的逆。当存在许多解时（这里指许多关节速度实现相同的末端执行器空间速度），它返回最小范数解（在最小二乘意义下最接近零的关节速度）。当不存在精确解时，它返回产生的空间速度尽可能接近期望末端执行器速度的关节速度，同样是在最小二乘意义下。多好啊！

#example-box(title: "我们的第一个末端执行器“控制器”")[

我们来写一个使用雅可比伪逆的简单控制器。首先，我们写一个新的
`LeafSystem`，定义一个输入端口（用于 iiwa 测量位置）和一个输出端口（用于
iiwa 关节速度指令）。在这个系统内部，我们会向 `MultibodyPlant`
询问夹爪雅可比，并计算能够实现期望夹爪空间速度的关节速度。

#sysbox("PseudoInverseController", inputs: ("iiwa_position",), outputs: ("iiwa_velocity_command",))

为了让这第一个示例保持简单，我们只命令一个恒定的夹爪空间速度，并且只运行几秒钟的仿真。

注意我们确实必须在图中再加入一个系统。控制器的输出是期望关节速度，而
iiwa 控制器期望的输入是期望关节位置。所以我们要在中间插入一个积分器。

我不指望你能理解这个示例中的每一行，但值得找出关键几行，试着改一改，看看会发生什么！

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/pseudoinverse.ipynb")[Colab 笔记本]

恭喜！现在真的动起来了。

]

=== 3.6.2 雅可比的可逆性

要理解伪逆何时能对任意空间速度给出精确解（恰好实现期望的空间速度），有一个简单的检查：雅可比的#emph[秩]必须等于行数（有时称为“行满秩”）。在我们的情形中，需要
$"rank" \( J \) = 6$。不过，给矩阵赋一个整数秩并不能说明全部问题；对于关节位置带噪声的浮点表示的真实机器人，当矩阵#emph[接近]秩亏时，（伪）逆就开始“爆炸”。因此更好的度量是观察最小的#link("https://en.wikipedia.org/wiki/Singular_value_decomposition")[奇异值]；当它趋近于零时，伪逆的范数会趋于无穷。

#example-box(title: "夹爪雅可比的可逆性")[

你可能注意到，在前面的某个示例中我打印了 $J^G$
的最小奇异值。再运行一次，看看能否找到使最小奇异值接近零的构型。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/jacobian.ipynb")[Colab 笔记本]

提示：试试机械臂非常伸直的构型（例如把关节 2 和 4 驱动到接近零）。

另一种发现奇异性的好方法是用你的伪逆控制器发送夹爪空间速度指令，把夹爪驱动到机器人
workspace
的极限。试试看！事实上，在使用末端执行器指令时这种情况很容易发生，我们会努力避免它。

]

如果对于某个感兴趣的坐标系（例如我们的夹爪坐标系 $G$），构型 $q$ 使
$"rank" \( J \( q_(i i w a) \) \) < 6$，我们称 $q$
为#emph[运动学奇异构型]。如果你使用末端执行器控制，要尽量避免靠近它们！iiwa
有许多优点，但诚然它的运动学 workspace
不算是其中之一。相信我，如果你试图让一台大型 Kuka
每天整天都伸进一个小小的厨房水槽，那么你会花掉相当多的时间来思考如何避开奇异点。

在实践中，如果我们不再把机器人基座螺栓固定在世界上某个固定位置，情况会好很多。移动基座会增加复杂性，但对于改善机器人的运动学
workspace 非常有效。

#example-box(title: "运动学奇异点真的存在吗？")[

讨论奇异点时，一个自然的问题是：它们是否在某种意义上真实存在，或者只是分析造成的假象？机器人会“爆炸”吗？它会机械地卡住吗？还是说只是我们的数学坏掉了？也许看一个极其简单的例子会有帮助。

设想一个两连杆机械臂，每根连杆长度为一。那么运动学化简为

$ p^G = mat(delim: "[", c_0 + c_(0 + 1); s_0 + s_(0 + 1)) \, $

其中我使用了（非常常见的）简写：$s_0$ 表示 $sin \( q_0 \)$，$c_0$ 表示
$cos \( q_0 \)$，$s_(0 + 1)$ 表示
$sin \( q_0 + q_1 \)$，等等。#emph[平移]雅可比是

$ J^G \( q \) = mat(delim: "[", - s_0 - s_(0 + 1), - s_(0 + 1); c_0 + c_(0 + 1), c_(0 + 1)) \, $

正如所料，当机械臂完全伸直时（例如
$q_0 = q_1 = 0$，此时第一行为零），它失去秩。

#web-demo("两连杆奇异性的交互式演示（原书为网页动画）", src: "data/two_link_singularities.html")

让我们让机器人沿 $x$ 轴运动，取
$q_0 \( t \) = 1 - t$，$q_1 \( t \) = - 2 + 2 t$。这显然在 $t = 1$
时经过奇异点
$q_0 = q_1 = 0$，然后又毫无困难地离开。事实上，它全程保持#emph[恒定]的关节速度（$dot(q)_0 = - 1$，$dot(q)_1 = 2$）就完成了这一切！所得轨迹是

$ p^G \( t \) = mat(delim: "[", 2 cos \( 1 - t \); 0) . $

有几件事需要理解。在奇异点处，机器人无法做任何事情让夹爪沿正 $x$
方向走得更远------这个奇异点是真实的。但同样真实的是，机器人也无法瞬时向
$- x$
方向退回。雅可比分析不是近似，而是对关节速度与夹爪速度之间关系的完美描述。然而，仅仅因为你不能实现向后的瞬时速度，并不意味着你到不了那里！在
$t = 1$ 时，尽管关节速度恒定、平移雅可比奇异，机器人却在沿 $- x$
方向#emph[加速]，$dot.double(p)_(W_x)^G \( t \) = - 2 cos \( 1 - t \)$。

【原书待补】 把这个例子改成两连杆 iiwa（就像我在 qp\_diff\_ik
笔记本里做的那样）。连杆长度并不完全是一比一，但很接近；可以取第二根连杆上距离合适的点，或者直接在这里补上比例关系的推导。

]

当雅可比没有唯一逆时，还有一个关于#emph[可积性]的有趣微妙之处需要注意。假设机器人在零时刻从关节构型
$q \( 0 \)$ 出发，对应末端执行器位姿
$X^G \( 0 \)$。现在我们用伪逆控制器执行一条末端执行器轨迹，在任务空间中沿一条闭合路径运动，在一时刻回到原来的末端执行器位姿：$X^G \( 1 \) = X^G \( 0 \)$。遗憾的是，并不能保证
$q \( 1 \) = q \( 0 \)$；这不仅仅是数值实现误差，众所周知，伪逆一般不会产生可积函数。[Mussa-Ivaldi91]
对此有透彻的讨论，并提出了一种加权伪逆，可以借助一个虚拟的“柔顺函数”恢复可积性条件。

== 3.7 定义抓取与预抓取位姿

我要把我的红色泡沫积木放到桌上。它的几何形状被#link("https://github.com/RobotLocomotion/models/blob/master/manipulation_station/061_foam_brick.sdf#L21")[定义]为一个
7.5cm × 5cm × 5cm
的盒子。作为参考，我们的夹爪在默认“张开”位置时两指间距为
10.7cm。夹爪的“手掌”距本体原点 3.625cm，手指长 8.2cm。

为了开个好头，我保证把物体放到桌上时物体坐标系的 $z$ 轴朝上（与世界 $z$
轴对齐），你可以假定它安全地放在机器人 workspace
内的桌面上。但我保留给物体任意初始偏航角的权利。别担心，你可能注意到了
iiwa 的第七个关节能让你非常好地旋转夹爪（远超我人类手腕的能力）。

注意，从视觉上看这个盒子有旋转对称性------我总可以把盒子绕它的 $x$
轴旋转 90
度，你根本分辨不出来。下一章开始使用感知时，我们会更多地思考这一点的后果。但眼下，使用仿真器中全知的“作弊端口”来获得积木无歧义的位姿就可以了。

#figure(image("figures/grasp_frames.png", width: 40.0%),
  caption: [
    夹爪坐标系与物体坐标系。对于每个坐标系，$x$ 正轴为红色，$y$
    正轴为绿色，$z$ 正轴为蓝色（XYZ $arrow.l.r.double$ RGB）。
  ]
)

仔细看看上图中夹爪坐标系的颜色，理解各轴的方向。我的想法是：考虑到手和物体的大小，我希望物体在夹爪坐标系中的#emph[期望]位置（单位为米）为

$ zws^(G_(g r a s p)) p^O = mat(delim: "[", 0; 0.11; 0) \, #h(2em) zws^(G_(p r e g r a s p)) p^O = mat(delim: "[", 0; 0.2; 0) . $

回忆一下，#emph[预抓取]位姿背后的逻辑是先移动到物体正上方的安全位置；如果我们非常靠近物体时唯一的夹爪运动就是从预抓取位姿到抓取位姿再返回的直线平移，那就允许我们（暂时）基本不必考虑碰撞。我希望夹爪的朝向设置为：物体的
$z$ 正轴与夹爪坐标系的 $y$ 负轴对齐，物体的 $x$ 正轴与夹爪的 $z$
正轴对齐。可以用

$ zws^(G_(g r a s p)) R^O = upright("MakeXRotation") (pi / 2) upright("MakeZRotation") (pi / 2) . $

来实现。我承认，这一次我又把右手举到空中比划了！我们可以一步步走一遍（看着上面的图）。把你的右手举在空中，摆成标准的“右手定则姿势”（食指朝前，中指朝左，拇指朝上）；我们把这个坐标系称为
$H$（代表手），并把它附着到物体坐标系上，于是
$zws^O R^H = I$。我们想理解你的手在夹爪坐标系中的朝向
$zws^(G_(g r a s p)) R^H$。从矩阵乘法的右侧往左侧看，我们首先绕当前 $z$
轴（你的拇指）旋转 90 度------你的食指应该指向左边。然后绕当前 $x$
轴（仍然朝前）旋转 90
度，于是你的食指朝上，中指朝向你，拇指朝右。正如所愿，$z$
正轴（你的拇指）与 $y$ 负轴对齐，$x$ 正轴（你的食指）与夹爪坐标系的 $z$
正轴对齐。

我们的预抓取位姿与抓取位姿具有相同的朝向。

#example-box(title: "计算抓取与预抓取位姿")[

#figure(image("figures/grasp_pose.png", width: 70.0%),
  caption: [
    夹爪相对于物体的抓取位姿。
  ]
)

这里有一个简单的示例：加载一个浮动的 Schunk
夹爪和一块积木，计算抓取/预抓取位姿（清楚地画出每个变换），并渲染手相对于物体的位置。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/grasp.ipynb")[Colab 笔记本]

希望你看到了拥有良好记号的价值。在写讲义的时候，我在决定物体在手中合适的相对位姿时，确实把右手举在空中比划；但一旦决定好，我把它打进去，一切就都工作了。

]

== 3.8 一条拾放轨迹

我们越来越接近了。我们知道怎样产生期望的夹爪位姿，也知道怎样用空间速度指令瞬时改变夹爪位姿。现在需要指定我们想让夹爪位姿如何随时间变化，以便把夹爪位姿转换成空间速度指令。

我们来定义希望夹爪依次经过的所有“关键帧”位姿，以及到达每个关键帧的时间。下面的示例正是这么做的。

#example-box(title: "规划草图")[

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/pick.ipynb")[Colab 笔记本]

#figure(image("figures/pick_sketch.png", width: 70.0%),
  caption: [
    夹爪的关键帧。机器人的基座将位于原点，所以我们在这里是从（看不见的）机器人肩膀上方往下看。手从中心附近的初始位姿开始，依次移动到预拾取、拾取、拾取后、避让、预放置、放置，最后回到放置后位姿。
  ]
)

【原书待补】 在这里加一条时间线图：从时刻零，到预抓取、抓取……

我是怎样选择时间的？我把所有东西都从时刻 $t = 0$
开始，其余时间都列为绝对时间（距零时刻的时间）。那是机器人醒来并看见积木的时刻。从起始位姿过渡到预抓取位姿应该花多久？一个真正好的答案可能取决于机器人精确的关节速度限制，但我们还不打算动得很快。于是我选择了一个保守的时间，与手要运动的总欧几里得距离成正比，比如取
$k = 10 med s \/ m$（也就是 $10 med c m \/ s$）：

$ t_(p r e g r a s p) = k ∥zws^(G_0) p^(G_(p r e g r a s p))∥_2 . $

从预抓取到抓取再返回的过渡，我就固定取 2
秒；在手指需要开/合的时段，也让夹爪静止 2 秒。

]

在计算机中表示轨迹有许多方式。Drake
里有一套相当不错的#link("https://drake.mit.edu/doxygen_cxx/namespacedrake_1_1trajectories.html")[轨迹]类。其中许多实现为#link("https://en.wikipedia.org/wiki/Spline_(mathematics)")[样条]------时间的分段多项式函数。在朝向之间插值需要一些小心，但对于位置，我们可以在各关键帧之间做简单的线性插值。这叫做“#link("https://en.wikipedia.org/wiki/First-order_hold")[一阶保持]”，Drake
的
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1trajectories_1_1_piecewise_polynomial.html")[PiecewisePolynomial]
类实现了它。对于旋转，我们会用“球面线性插值”（slerp），Drake 的
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1trajectories_1_1_piecewise_quaternion_slerp.html")[PiecewiseQuaternionSlerp]
实现了它，你可以在这个习题中探索。#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1trajectories_1_1_piecewise_pose.html")[PiecewisePose]
类则方便地把位置轨迹和朝向轨迹放在一起构造和操作。

#example-box(title: "用轨迹抓取")[

把它连接到三维可视化后，有许多方式可视化轨迹。下面我画出了#emph[位置]轨迹随时间的变化。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/pick.ipynb")[Colab 笔记本]

#figure(image("figures/gripper_position_trajectory.svg", width: 60.0%),
  caption: [
    夹爪位置轨迹随时间的变化。
  ]
)

有了三维数据，你可以#link("data/gripper_position_trajectory.html")[在三维中绘制它]；但我最喜欢的办法是在#link("data/gripper_trajectory.html")[我们的三维渲染器里看动画]！一定要试试
“Open controls \> Animation”
界面。你可以暂停，然后用时间滑块拖动查看轨迹。

关于如何把四维四元数可视化为被困在三维中的生物，有一场超级有趣的讨论，你可能会喜欢#link("https://eater.net/quaternions")[这一系列“可探索”视频]。

]

最后一个细节------我们还需要一条夹爪指令（张开/闭合）的轨迹。我们同样对它使用一阶保持。

== 3.9 整合起来

我们可以把 PseudoInverseController 稍微推广一下，为期望夹爪空间速度
$zws^W V^G$ 增加输入端口（在第一个版本中，它只是硬编码在控制器里的）。

#sysbox("PseudoInverseController", inputs: ("V_WG", "iiwa_position"), outputs: ("iiwa_velocity_command",))

我们构造的轨迹是#emph[位姿]轨迹，但控制器需要的是空间速度指令。幸运的是，我们用的轨迹类支持对轨迹求导。实际上，`PiecewiseQuaternionSlerp`
足够聪明，能把四分量四元数轨迹的导数作为三分量角速度轨迹返回；对
`PiecewisePose` 轨迹求导则返回空间速度轨迹。剩下的只是把系统图连起来。

#example-box(title: "完整的拾放演示")[

笔记本接下来的几个单元应该能给你一个相当令人满意的结果。#link("data/pick.html")[点这里可以不自己动手直接观看]。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/pick.ipynb")[Colab 笔记本]

#figure(image("figures/pick_diagram.svg", width: 100.0%),
  caption: [
    完整的拾放系统框图。
  ]
)

值得仔细审视结果。比如，如果你查看最终时刻的
`Context`，它离期望的最终夹爪位置有多近？你对关节位置满意吗？如果你把同一条轨迹反向运行，再来回运行（像工业机器人可能做的那样），你预计误差会累积吗？

]

== 3.10 带约束的微分逆运动学

上面的方案在许多情况下都能工作。我们本来可以继续往下走了。但只需再多做一点工作，就能得到一个鲁棒得多的解……一个在接下来许多章里都会令我们满意的解。

那么伪逆控制器有什么问题呢？我说它在奇异点附近表现不好，你不会感到意外。当雅可比的最小奇异值变小时，意味着逆中的某些值会变得非常大。如果你让控制器跟踪一个看起来合理的末端执行器空间速度，结果可能会得到极其巨大的速度指令。

不过还有其他重要的局限，也许更微妙。真实机器人在关节角、速度、加速度和力矩上都有约束，非常现实的约束。例如，如果你向
iiwa 控制器发送一条无法跟随的速度指令，那个速度会被裁剪。在我们运行 iiwa
的模式（关节阻抗模式）下，iiwa
对你的末端执行器目标一无所知。所以它很可能会简单地逐个关节独立地饱和你的速度指令。恐怕结果不会像较慢的末端执行器轨迹那么方便------你的末端执行器可能会严重偏离路线。

既然知道 iiwa
的极限，更好的方法是在控制器层面考虑这些约束。把位置、速度和加速度约束考虑进去相对直接；力矩约束需要完整的动力学模型，所以我们这里先不管它（不过它们#emph[可以]自然地接入这个框架）。

=== 3.10.1 把伪逆看作优化

我当初介绍伪逆时，说它几乎有魔法般的性质：当存在精确解时返回精确解，当不存在时返回（最小二乘范数意义下）尽可能好的解。只要认识到伪逆不过是一个最小二乘优化问题的最优解，这些性质就都可以理解了：

$ min_v lr(|J^G \( q \) v - V^(G_d)|)_2^2 . $

当我写这种形式的优化时，我把 $v$ 称为决策变量，用 $v^(*)$
表示最优解（使代价最小的决策变量值）。这个优化问题有闭式解，恰好就是伪逆给出的东西：

$ v^(*) = [J^G \( q \)]^(+) V^(G_d) . $

更一般地，我们将会使用数值方法来求解优化问题。

优化是一个极其丰富的主题，在本书中我们会用到许多优化工具。关于凸优化的严谨又易懂的绝佳读物，我强烈推荐
[20]；它免费在线，甚至只读第一章也会非常有价值。如果想看
Drake 中使用优化的简短介绍，请看看
#link("https://drake.mit.edu/tutorials/mathematical_program.html")[MathematicalProgram 教程]。我几乎把“数学规划”（mathematical
program）与“优化问题”当作同义词使用。如果我们实际上没有目标函数、只有约束，那么“数学规划”或许稍微更贴切一些。

=== 3.10.2 添加速度约束

一旦通过优化的视角理解了已有方案，我们就有了自然的途径来推广方法、显式地处理约束。速度约束是最容易添加的：

$ min_v &  & lr(|J^G \( q \) v - V^(G_d)|)_2^2 thin \,\
upright("s.t.") &  & v_(m i n) lt.eq v lt.eq v_(m a x) . $

你可以把它读成：“在满足关节速度约束的前提下，找到尽可能接近实现期望夹爪空间速度的关节速度。”它的解可能比“先解无约束优化、再事后把速度裁剪到约束范围内”好得多。

诚然，这在一般情形下是一个更难的问题。它的解不能只用雅可比伪逆来描述。相反，我们会在控制器每次求值时直接求解这个（小规模）优化问题。这个问题有凸二次目标函数和线性约束，因此属于凸二次规划（QP）类。这是一类特别好的优化问题，我们有非常强大的数值工具。

#example-box(title: "带速度约束的雅可比控制")[

为了帮助把微分逆运动学问题看成优化，我做了一个二次规划优化地形的可视化。在下面的笔记本中，你会看到约束用红色表示，目标函数用绿色表示。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/qp_diff_ik.ipynb")[Colab 笔记本]

]

=== 3.10.3 添加位置与加速度约束

只要约束对决策变量是线性的，我们就可以轻松地往 QP
中添加更多约束，而不会显著增加复杂性。那么怎样添加关节位置和加速度约束呢？

自然的方法是对这些约束做一阶近似。为此，控制器需要一个特征时间步/时间尺度，把速度决策关联到位置和加速度。我们用
$h$ 表示这个时间步。

控制器已经接受当前测量的关节位置 $q$
作为输入；现在我们再把当前测量的关节速度 $v$ 作为第二个输入。我们用
$v_n$
表示决策变量------下一个要命令的速度。对位置做简单的#link("https://en.wikipedia.org/wiki/Euler_method")[欧拉近似]、对加速度做一阶导数近似，就得到如下优化问题：

$ min_(v_n) quad & lr(|J^G \( q \) v_n - V^(G_d)|)_2^2 \,\
upright("s.t.") quad & v_(m i n) lt.eq v_n lt.eq v_(m a x) \,\
 & q_(m i n) lt.eq q + h v_n lt.eq q_(m a x) \,\
 & dot(v)_(m i n) lt.eq frac(v_n - v, h) lt.eq dot(v)_(m a x) . $

=== 3.10.4 关节居中

我们的雅可比是
$6 times 7$，所以我们的自由度实际上比末端执行器目标所需的更多。这不仅是机会，也是责任。当
$J^G$
的秩小于列数/自由度数时，我们指定的优化问题有无穷多个解，而我们却把它留给求解器去挑一个。通常凸优化求解器确实会挑一个合理的解，比如取约束的“解析中心”，或者对无约束问题取最小范数解。但为什么要交给运气？最好由我们完整地指定问题，使全局最优解唯一。

在基于雅可比的控制这一丰富历史中，有一个非常优雅的思想：实现一个“次级”控制，把它的输出投影到
$J^G$
的#emph[零空间]中，从而（在某些情况下）保证不干扰主末端执行器空间速度控制器。因此，为了完整地指定问题，我们会提供一个试图控制#emph[所有]关节的次级控制器。这里我们用一个简单的关节空间控制器
$v = K \( q_0 - q \)$；这是一个比例控制器，驱动机器人回到它的标称构型。

记 $P \( q \)$ 为从广义速度到 $J \( q \)$
零空间的线性映射。传统上机器人学中用伪逆来实现：$P = \( I - J^(+) J \)$；不过现在许多线性代数软件包都能直接给出雅可比
$J$ 的核空间的正交归一基。把 $P v approx P K \( q_0 - q \)$
作为次级目标加进去，可以用下式实现：

$ min_(v_n) quad & lr(|J^G \( q \) v_n - V^(G_d)|)_2^2 + epsilon.alt lr(|P \( q \) (v_n - K \( q_0 - q \))|)_2^2 \,\
upright("s.t.") quad & upright("constraints") . $

注意我们在次级目标前面放了标量
$epsilon.alt$。这里有一点很重要：如果没有约束，我们可以把 $epsilon.alt$
完全去掉------次级任务绝不会干扰跟踪空间速度的主任务。然而，如果有约束，约束可能导致两个目标冲突（见习题）。因此我们取
$epsilon.alt lt.double 1$，让主目标权重相对更大。但也不要让它太小，否则可能让求解器的数值变坏。我觉得
$epsilon.alt approx 0.01$ 刚刚好。

如果希望在存在约束时建立严格的任务优先级，还有更精细的方法（例如
[21, 22]）；但对于我们这里表述的简单优先级，惩罚方法已经相当合理。

=== 3.10.5 跟踪期望位姿

有时把微分 IK 的目标指定为跟踪期望位姿 $zws^A X^(G_d)$
会比显式指定期望空间速度更自然。但我们可以自然地把位姿指令转换成空间速度指令
$zws^A V_A^(G_d)$。平移分量很简单，我们用

$ zws^A p_A^(G_d) = zws^A p_A^G + h zws^A v_A^G quad arrow.r.double quad zws^A upright("v")_A^G = 1 / h (zws^A p_A^(G_d) - zws^A p_A^G) = 1 / h zws^G p_A^(G_d) . $

类似地，对于角速度，我们选

$ zws^A omega_A^G = 1 / h zws^G R^(G_d) \, $

其中 $zws^G R^(G_d)$ 以轴角形式表示。

=== 3.10.6 其他表述

一旦接受了在控制回路中求解一个小优化问题的思想，许多其他表述也都可以。你会在文献中发现很多。最小化指令空间速度与最终速度之间最小二乘距离，可能并不是最好的解。我们在
Drake
中大量使用的表述增加了一个额外约束：我们的解#strong[必须]沿指令空间速度的相同#emph[方向]运动。如果碰到约束，我们可能会慢下来，但（瞬时）不会偏离指令路径。如果你花很长时间为末端执行器精心规划了无碰撞路径，结果控制器只把这条路径当成一条建议，那就太可惜了。不过要注意，你的规划回放系统仍然需要足够聪明，意识到已经慢下来了（开环速度指令是不够的）。

$ max_(v_n \, alpha) quad & alpha \,\
upright("s.t.") quad & J^G \( q \) v_n = alpha V^(G_d) \,\
 & 0 lt.eq alpha lt.eq 1 \,\
 & upright("additional constraints") . $

你马上应该问自己：用一个标量缩放空间速度是否合理？这是另一个很好的习题。

在这个表述中，当雅可比降秩时会发生什么？注意 $v_n = 0 \, alpha = 0$
始终是这个问题的可行解。所以如果无法沿指令方向运动，机器人就会直接停下。

对于由人操作的遥操作，当无法严格沿指令方向运动时完全停下可能限制太强------操作员会觉得每次机器人接近约束时就“卡住”了。例如，设想机器人夹爪与桌子之间有一个避撞约束，操作员想沿桌面移动手。在严格表述下这实际上是不可能的。我们发现下面的松弛对操作员更直观：

$ max_(v_n \, alpha) quad & sum_i alpha_i \,\
upright("s.t.") quad & J^G \( q \) v_n = E \( q \) upright("diag") \( alpha \) E^(- 1) \( q \) V^(G_d) \,\
 & 0 lt.eq alpha_i lt.eq 1 \,\
 & upright("additional constraints") . $

这里 $E \( q \)$ 是从欧拉角表示的导数（例如
$frac(d, d t) \[ r o l l \, p i t c h \, y a w \, x \, y \, z \]$）到空间速度的#link("https://github.com/RobotLocomotion/drake/blob/d1a1d14b323c8a4a481a8d11fc8e9c527d63bf20/multibody/tree/rpy_ball_mobilizer.cc#L223")[线性映射]。注意我们可以避免使用可能奇异的
$E^(- 1) \( q \)$，改为用欧拉角导数来接受空间速度指令。对于熟悉优化的人来说，这看起来有点奇怪------对角矩阵是一个#emph[依赖坐标]的速度缩放。但这恰恰是重点：对于人类操作员，按
$x \, y \, z \, r o l l \, p i t c h \, y a w$
分量（通常指定在机器人基座坐标系中）逐个饱和速度指令更直观。当你试图让机器人末端执行器沿着桌面滑动时，指向桌子的速度分量会饱和，而与桌面正交的分量则不必饱和。重要的是，当你命令纯平移时，你永远不会看到末端执行器扭转；命令纯旋转时，也不会看到末端执行器平移。

#todo-note[更新框图]

#example-box(title: "Drake 的 DifferentialInverseKinematics")[

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/qp_diff_ik.ipynb")[Colab 笔记本]

]

在接下来的几章里，每当需要命令末端执行器时，我们都会使用这个微分逆运动学实现。

#todo-note[我们也可以很自然地在这里加入避撞约束。不过我还没介绍这些思想，所以等相关论述写好后应该链接过去。]

#todo-note[为逆运动学（包括非线性优化和闭式解，例如 IK-fast）找一个合适的归宿。]

== 3.11 习题

#exercise-box(title: "空间坐标系与位置")[

#figure(image("figures/grasp_frames.png", width: 60.0%),
  caption: [
    夹爪与积木以及各自的体坐标系。
  ]
)

我已经把夹爪和积木连同它们对应的体坐标系渲染出来了。请注意那些表示世界坐标系
$W$ 的非常细的彩色线。给定图中显示的构型，下面哪个可能是 $""^G p^O$
的值？

+ \[0.2, 0, -.2\]
+ \[0, 0.3, .1\]
+ \[0, -.3, .1\]

哪个可能是 $""^G p_W^O$ 的值？

]

#exercise-box(title: "角速度向量的可加性")[

#todo-note[待补充。]

]

#exercise-box(title: "球面线性插值（slerp）")[

对于位置，我们可以在点之间线性插值，也就是“一阶保持”。处理旋转时，我们不能简单线性插值，而必须使用球面线性插值（slerp）。本题的目标是深入探讨
slerp 的细节。

为此，我们考虑更简单的情形：旋转在 $bb(R)^2$
中，可以用复数表示。规则如下：二维向量 $\( x \, y \)$ 表示为复数
$z = x + y i$。要把这个向量旋转 $theta$，就乘以
$e^(i theta) = cos \( theta \) + i sin \( theta \)$。

#figure(image("figures/slerp.png", width: 50.0%),
  caption: [
    二维复平面上的旋转插值示意。
  ]
)

+ 让我们验证这确实有效。取二维向量
  $\( x \, y \) = \( 1 \, 1 \)$。把它转换成复数，用复数乘法乘以
  $z = e^(i pi \/ 4)$，再把结果转换回二维向量，能得到预期的结果吗？写出你的计算过程，并解释为什么这是预期的结果。

花一分钟让自己相信这个配方（从二维向量到复数、乘以
$e^(i theta)$、再转换回二维向量）在数学上等价于把原来的数乘以二维旋转矩阵：

$ R \( theta \) = mat(delim: "[", cos theta, - sin theta; sin theta, cos theta) . $

坐标系 $F$ 有一个朝向。我们可以用相对于世界坐标系的旋转来表示它，例如
$""^W R^F$。我们刚刚验证过，这个旋转可以用复数 $e^(i theta)$
表示。现在假设我们想在两个朝向（由坐标系 $F$ 和 $G$
表示）之间插值。我们该怎样在两个坐标系之间平滑插值，比如使用
$t in \[ 0 \, 1 \]$？你将在 (b) 和 (c) 部分中探索。

+ 尝试 1：考虑
  $z \( t \) = \( a_F * \( 1 - t \) + a_G * t \) + i \( b_F * \( 1 - t \) + b_G * t \)$。取
  $t = .5$。如果把二维向量 $\( 1 \, 1 \)$ 乘以
  $z \( t = .5 \)$，会发生什么？写出你的计算并解释哪里出了问题。
+ 尝试
  2：我们可以改用另一种表示：$z \( t \) = e^(i theta_F * \( 1 - t \) + i theta_G * t)$。如果把二维向量
  $\( 1 \, 1 \)$ 乘以 $z \( t = .5 \)$，会发生什么？同样写出你的计算。

四元数不过是这一思想向三维的推广。在二维中，用两个数加约束
$a^2 + b^2 = 1$ 来表示单个旋转可能显得低效（为什么不用 $theta$
呢？），但我们已经看到它是有效的。在三维中，我们可以用四个数
$x \, y \, z \, w$ 加上约束 $x^2 + y^2 + z^2 + w^2 = 1$
来表示三维旋转。在二维中只用 $theta$
完全可以；但在三维中只用三个数会导致像著名的#link("https://en.wikipedia.org/wiki/Gimbal_lock")[万向节锁]这样的问题。构成单位四元数的四个数为所有三维旋转提供了非退化的映射。

就像我们在二维中看到的，不能简单地线性插值四元数的四个数来插值朝向；相反，要使用四元数
slerp
对两个朝向之间的夹角进行线性插值。细节涉及一些四元数记号，但概念与二维相同。

]

#exercise-box(title: "缩放空间速度")[

#todo-note[待补充。在那之前，这里有一小段代码也许能让你相信这是合理的。]

```python
from pydrake.all import (
    PiecewiseQuaternionSlerp,
    RandomGenerator,
    UniformlyRandomQuaternion,
)

g = RandomGenerator()
q1 = UniformlyRandomQuaternion(g)
q2 = UniformlyRandomQuaternion(g)

alpha = 0.5
s1 = PiecewiseQuaternionSlerp([0, 1], [q1, q2])
s2 = PiecewiseQuaternionSlerp([0, 1 / alpha], [q1, q2])
print(s1.EvalDerivative(0.5))
print(s2.EvalDerivative(0.5 / alpha) / alpha)
```

]

#exercise-box(title: "平面机械臂")[

在本习题中，你将推导平面两连杆机械臂的平移正运动学
$""^A p ""^C = f \( q \)$ 和平移雅可比 $J \( q \)$。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/exercises/05_planar_manipulator.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 推导机械臂的正运动学；
+ 推导机械臂的雅可比矩阵；
+ 从雅可比分析机械臂的运动学奇异点。

]

#exercise-box(title: "探索雅可比")[

习题 3.5
要求你推导平面两连杆机械臂的平移雅可比。在本问题中，我们将在多连杆机械臂的背景下更详细地探索平移雅可比。

+ 对于平面两连杆机械臂，平面平移雅可比的大小是 2×2。考虑一个 N
  连杆机械臂，关节角为
  $\( q_0 \, q_1 \, dots.h \, q_(N - 1) \)$，末端执行器位置由
  $\( x \, y \, z \)$ 描述。平移雅可比的大小是多少？
+ 在考虑这些多连杆机械臂时，我们把可能的关节角空间称为#strong[构型空间]，把可能的末端执行器位置空间称为#strong[操作空间]。
  + 如果平移雅可比的形状使得构型空间的维数等于操作空间的维数，什么时候可以计算逆？（不要只回答“当雅可比可逆时”。）如果可以计算逆，要产生期望的末端执行器速度，可以命令多少组关节速度？
  + 考虑构型空间的维数大于操作空间的维数的情况。是否可能存在多组关节速度，都能产生期望的末端执行器速度？如果可能，什么时候会发生，能够命令多少组？如果不可能，解释为什么。
  + 继续
    b.ii，是否有时不存在任何一组关节速度能产生期望的末端执行器速度？请解释。
+ 下面，对于平面两连杆机械臂，我们在 $dot(q_1) - dot(q_2)$
  平面中画出关节速度的单位圆。这个圆通过平移雅可比映射为末端执行器速度空间中的椭圆。换句话说，这可视化了平移雅可比把关节速度空间映射到末端执行器速度空间。末端执行器速度空间中的椭圆称为#emph[可操作性椭球]。可操作性椭球直观地刻画了机器人在各个方向上移动末端执行器的能力。例如，椭球越接近圆，末端执行器就越容易沿任意方向运动。当机器人处于奇异点时，它无法在某些方向产生末端执行器速度。回想你在习题
  3.5 中探索的奇异点，在其中一个奇异点处，可操作性椭球会坍缩成什么形状？

#figure(image("figures/manipulability.png", width: 80.0%),
  caption: [
    平面两连杆机械臂两种不同姿态下的可操作性椭球。改编自
    [16]。
  ]
)

]

#exercise-box(title: "空间变换与抓取位姿")[

在本习题中，你将应用空间代数知识，把坐标系位姿写在不同参考坐标系中，并自己设计抓取位姿。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/exercises/07_rigid_transforms.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 使用空间代数把坐标系位姿表达在不同参考坐标系中；
+ 给定目标物体的构型和夹爪构型，设计抓取位姿。

]

#exercise-box(title: "机器人画家")[

在本习题中，你将设计有趣的轨迹让机器人跟随，并观察机器人在空中虚拟作画！你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/exercises/08_robot_painter.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 设计并计算指定轨迹的关键帧位姿；
+ 通过对关键帧插值构造轨迹。

]

#exercise-box(title: "二次规划入门")[

在本习题中，你将练习通过 Drake 的 MathematicalProgram
接口求解二次规划（QP）的语法。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/exercises/09_intro_to_qp.ipynb")[Colab：本笔记本]
中完成。

]

#exercise-box(title: "虚拟墙")[

在本习题中，你将使用基于优化的微分逆运动学方法，为机器人机械臂实现一堵虚拟墙。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/exercises/10_differential_ik_optimization.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 实现一个带关节速度限制的、基于优化的微分 IK 控制器；
+ 使用你自己的约束，用基于优化的微分 IK
  控制器在末端执行器空间中实现一堵虚拟墙。

]

#exercise-box(title: "相互竞争的目标")[

在关节居中一节中，我声称如果次级目标与主目标通过约束联系起来，它们可能相互竞争。为了看清这一点，考虑如下优化问题：

$ min_(x \, y) quad \( x - 5 \)^2 + \( y + 3 \)^2 . $

显然，最优解是
$x^(*) = 5 \, y^(*) = - 3$。而且目标函数是可分离的；加入第二个目标
$\( y + 3 \)^2$ 完全不影响第一个目标的解。

现在考虑带约束的优化：

$ min_(x \, y) quad & \( x - 5 \)^2 + \( y + 3 \)^2\
upright("s.t.") quad & x - y lt.eq 6 . $

如果去掉第二个目标，我们仍然会有
$x^(*) = 5$。按现在这样写出的优化，结果是什么（如果你愿意动手，这只需要几行代码）？我想你会发现，这些“正交”的目标实际上会相互竞争！

如果把问题改成

$ min_(x \, y) quad & \( x - 5 \)^2 + 1 / 100 \( y + 3 \)^2\
upright("s.t.") quad & x - y lt.eq 6 ? $

会发生什么？我想你会发现解相当接近 $x^(*) = 5$，但 $y^(*)$
与完全去掉“次级”目标时得到的 $y^(*) = 0$ 大不相同。

注意，如果约束在最优解处不起作用（例如 $x = 5 \, y = - 3$
已经满足约束），那么目标之间就不会竞争。

这看起来是个过于简单的例子。但我认为你会发现，它其实与上面零空间目标的表述中发生的情况相当类似。

]

#exercise-box(title: "运动坐标系的空间速度")[

#figure(image("figures/spatial_velocity_moving_frame.png", width: 80.0%),
  caption: [
    一个具有单运动关节的机械臂。坐标系 A 是机器人基座，坐标系 B
    位于末端执行器上。
  ]
)

上图显示了一个单关节机械臂。关节随时间转动，其角度是时间的函数
$theta \( t \)$。当 $t = 0$ 时，$theta \( t \) = 0$，连杆（臂）与坐标系
A 和坐标系 B 的 $y$ 轴对齐。在本习题中，我们将探索末端执行器的空间速度。

+ 对该机械臂，给定 $zws^B p^C \( 0 \) = \[ 1 \, 0 \, 0 \]^T$，写出
  $zws^A p^C \( 0 \)$。对于一般点 $C$，推导 3×3 旋转矩阵
  $""^A R ""^B \( t \)$ 和平移向量 $""^A p ""^B \( t \)$，使得
  $""^A p_A^C \( t \) = ""^A R ""^B \( t \) ""^B p_B^C + ""^A p ""^B \( t \)$。你的解应包含
  $l_0 \, l_1 \, l_2$ 和 $theta \( t \)$。
+ 证明对任意旋转矩阵 $R$，$hat(omega) equiv dot(R) R^(- 1)$ 满足
  $hat(omega) = - hat(omega)^T$。代入 $R = ""^A R ""^B \( t \)$
  验证你的证明。
+ 对该机械臂求解 $""^A V ""^B \( t \)$，表达为
  $l_0 \, l_1 \, l_2 \, theta \( t \)$ 和 $dot(theta) \( t \)$ 的函数。

]

#exercise-box(title: "三维旋转表示的挑战")[

在关于三维旋转表示的一节中，我提到没有一种三维旋转表示在所有方面都是最好的。在本问题中，你将探索几种最常用表示的一些出人意料的性质。

+ #emph[横滚-俯仰-偏航]：我们可以用一组“横滚-俯仰-偏航”角
  $\( r \, p \, y \)$
  来表示旋转。关于把这些单个角度旋转合成为单个旋转矩阵的顺序约定，请参考
  Drake 的
  #link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1math_1_1_roll_pitch_yaw.html")[RollPitchYaw]
  类。给定 $p = - pi \/ 2$，用 $r$ 和 $y$
  计算旋转矩阵。在所得矩阵中，$r$ 的变化与 $y$
  的变化相比如何？这对“横滚-俯仰-偏航”作为旋转表示说明了什么？提示：试着用#link("https://en.wikipedia.org/wiki/List_of_trigonometric_identities#Angle_sum_and_difference_identities")[角和三角恒等式]化简你的解：$ sin \( alpha + beta \) = sin alpha cos beta + cos alpha sin beta $
  $ cos \( alpha + beta \) = cos alpha cos beta - sin alpha sin beta $。
+ #emph[轴角]：考虑把右手坐标系绕其 $z$ 轴旋转 $pi \/ 2$
  弧度所得到的朝向。这个旋转会让 $x$ 正轴指向旋转前 $y$
  正轴的方向。表示这个旋转的一种方式是轴角向量
  $\( 0 \, 0 \, pi \/ 2 \)$。（回忆一下，该向量描述了旋转所绕的轴，其模长是旋转角。）这种表示不唯一。找出另外两组能给出相同旋转的轴角。
+ #emph[四元数]：单位四元数是一组四个数 $\( w \, x \, y \, z \)$，满足
  $w^2 + x^2 + y^2 + z^2 = 1$。单位四元数是表示朝向的极佳方式，因为它们没有奇异性（不像横滚-俯仰-偏航和轴角表示）。这使它们能可靠地用于朝向插值，但单位四元数仍然有“多重表示”问题。我们可以先计算
  $theta = 2 arccos \( w \)$，然后把单位四元数 $\( w \, x \, y \, z \)$
  转成轴角向量 $\( a_x \, a_y \, a_z \)$；对任意整数 $n$：

$ \( a_x \, a_y \, a_z \) = cases(delim: "{", frac(theta, sin \( theta \/ 2 \)) \( x \, y \, z \) & theta eq.not 2 n pi, \( 0 \, 0 \, 0 \) & theta = 2 n pi) $

证明对任意单位四元数
$\( w \, x \, y \, z \)$，$\( - w \, - x \, - y \, - z \)$
通过转换成轴角形式并化简三角表达式后表示相同的朝向。事实证明，每个朝向恰好对应两个单位四元数！提示
1：$arccos \( - alpha \) = pi - arccos \( alpha \)$ 且
$sin \( pi - beta \) = sin \( beta \)$（对任意 $alpha \, beta$）。提示
2：对任意角 $theta$，$theta plus.minus 2 pi$ 表示相同朝向。提示 3：注意
$frac(1, sin \( theta \/ 2 \))$ 等式的符号。

]

#exercise-box(title: "抓取并操作字母资产")[

在本习题中，我们将建立在第 3
章开发的#link("https://manipulation.csail.mit.edu/pick.html#example13")[拾放演示]之上。你将编程让机器人拾放与你姓名首字母对应的字母资产。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/pick/exercises/14_pickplace_initials.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 求出资产的抓取位姿与放置位姿；
+ 补全微分 IK 控制器；
+ 构建一个 `Diagram`，仿真控制 IIWA 操作字母资产。

]
