// 1 Introduction
#import "../cetz_figs.typ": *
= 第 1 章 引言

渲染是根据 3D 场景的描述生成图像的过程。显然，这是一项范围广泛的任务，可以有许多种实现方法。#emph[基于物理的]技术试图模拟现实；也就是说，它们运用物理学原理来建模光与物质之间的相互作用。虽然基于物理的方法看似是实现渲染最显而易见的方式，但在实践中，它直到过去大约 15 年才得到广泛采用。

本书介绍 #raw("pbrt")，这是一个基于光线追踪算法的物理渲染系统。它能够渲染复杂场景的逼真图像，例如图 1.1 所示的场景。（除本章中少数在出现时特别说明的例外，本书中的所有图像均由 #raw("pbrt") 渲染。）

大多数计算机图形学书籍会介绍算法和理论，有时还辅以代码片段。相比之下，本书将理论与一个功能完备的渲染系统的完整实现结合起来。此外，该系统的全部源代码均以开源许可证发布；截至 2023 年 11 月 1 日，本书全文也可在 pbr-book.org/4ed 免费在线获取。网站上还提供示例场景以及有关 #raw("pbrt") 的更多信息，网址为 pbrt.org。

#figure(
  [
#image("/figures/4ed__kroken-view-ch1.jpg", width: 455.0pt)
  ],
  caption: [图 1.1：由 #raw("pbrt") 渲染的场景。#emph[Kroken] 场景包含复杂的几何体、材质和光传输。在渲染系统中妥善处理所有这些效果，便有可能渲染出这样具有照片级真实感的图像。这个场景以及许多其他场景均可从 #raw("pbrt") 网站下载。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

== 1.1 文学化编程

在创建 TEX 排版系统的过程中，Donald Knuth 基于一个简单却具有革命性的想法提出了一种新的编程方法论。用 Knuth 的话说：“让我们改变对程序构造的传统态度：不要再把主要任务想象成指导计算机做什么，而要专注于向人解释我们希望计算机做什么。”他将这种方法论命名为#emph[文学化编程]。本书（包括你正在阅读的这一章）本身就是一个篇幅很长的文学化程序。这意味着，在阅读本书的过程中，你将读到 #raw("pbrt") 渲染系统的完整实现，而不只是它的高层描述。

文学化程序使用一种元语言编写，这种语言将文档排版语言（例如 TEX 或 HTML）与编程语言（例如 C++）混合在一起。两个独立的系统负责处理这种程序：“织入器”把文学化程序转换成适合排版的文档，而“拆解器”则生成适合编译的源代码。我们的文学化编程系统是自行开发的，但在很大程度上受到了 Norman Ramsey 的 #raw("noweb") 系统的影响。

文学化编程元语言提供了两项重要特性。第一项是能够将说明文字与源代码混合在一起。这项特性使程序描述与实际源代码处于同等地位，从而鼓励人们认真进行设计和文档编写。第二项是提供了一套机制，可以按与编译器输入完全不同的顺序向读者呈现程序代码。因此，程序可以按照合乎逻辑的方式进行描述。每个具名代码块都称为一个#emph[片段]，而每个片段都可以按名称引用其他片段。

作为一个简单示例，考虑函数 #raw("InitGlobals()")，它负责初始化程序的所有全局变量：#footnote[本节中的示例代码仅用于说明，并不是 #raw("pbrt") 本身的一部分。]

```
void InitGlobals() {
    nMarbles = 25.7;
    shoeSize = 13;
    dielectric = true;
}
```

尽管这个函数很简短，但在缺少上下文的情况下仍然难以理解。例如，变量 #raw("nMarbles") 为什么可以取浮点值？仅凭这段代码，读者必须搜遍整个程序，找出每个变量在哪里声明、如何使用，才能理解其用途以及合法取值的含义。虽然这种系统组织方式对编译器来说没有问题，但人类读者更希望分别看到每个变量的初始化代码，并将其放在声明和使用该变量的代码附近。

在文学化程序中，可以改为像这样编写 #raw("InitGlobals()")：

```
<<Function Definitions>>=
void InitGlobals() {
    <<Initialize Global Variables>>
}
```

这里定义了一个名为 \<\<Function Definitions\>\> 的片段，其中包含 #raw("InitGlobals()") 函数的定义。#raw("InitGlobals()") 函数本身引用了另一个片段 \<\<Initialize Global Variables\>\>。由于初始化片段尚未定义，除了推测它会包含对全局变量的赋值之外，我们对这个函数一无所知。（不过，我们可以点击它右侧的加号提前查看；这样会展开该片段的全部最终代码。）

目前，仅使用片段名称恰好提供了恰当的抽象层次，因为此时还没有声明任何变量。当我们在程序后面某处引入全局变量 #raw("shoeSize") 时，便可以写出

```
<<Initialize Global Variables>>=
shoeSize = 13;
```

这里我们开始定义 \<\<Initialize Global Variables\>\> 的内容。当文学化程序被拆解成用于编译的源代码时，文学化编程系统会把代码 #raw("shoeSize = 13;") 替换到 #raw("InitGlobals()") 函数的定义中。等号后面的符号表示稍后还会有更多代码加入这个片段。点击该符号，就会跳转到添加这些代码的位置。

在本书后文中，我们可能会定义另一个全局变量 #raw("dielectric")，并可以将它的初始化追加到该片段中：

```
<<Initialize Global Variables>>+=
dielectric = true;
```

片段名后面的 += 符号表示我们向先前定义的片段中添加了内容。此外，该符号还指向此前向 \<\<Initialize Global Variables\>\> 添加代码的位置。

展开后，这三个片段会变成如下代码

```
void InitGlobals() {
    // Initialize Global Variables
    shoeSize = 13;
    dielectric = true;
}
```

通过这种方式，我们可以将复杂的函数分解为逻辑上彼此独立的部分，从而使其更容易理解。例如，可以将一个复杂函数写成一系列片段：

```
<<Function Definitions>>+=
void complexFunc(int x, int y, double *values) {
    <<Check validity of arguments>>
    if (x < y) {
        <<Swap x and y>>
    }
    <<Do precomputation before loop>>
    <<Loop through and update values array>>
}
```

同样，每个片段的内容都会在 #raw("complexFunc()") 中内联展开，以供编译。在文档中，我们可以依次介绍每个片段及其实现。这种分解方式让我们能够每次只展示几行代码，从而更容易理解。采用这种编程风格的另一个优点是，通过将函数拆分成若干逻辑片段，并使每个片段都具有单一且界限明确的用途，每个片段都可以独立编写、验证或阅读。一般而言，我们会尽量将每个片段控制在 10 行以内。

从某种意义上说，文学化编程系统只是一个增强型的宏替换软件包，只不过它专门针对重新编排程序源代码这一任务进行了优化。这看起来似乎只是微不足道的改变，但实际上，文学化编程与其他组织软件系统的方式截然不同。

== 1.2 照片级真实感渲染与光线追踪算法

照片级真实感渲染的目标是创建一幅三维场景图像，使其与同一场景的照片无法区分。在描述渲染过程之前，需要先明确一点：在此语境下，#emph[无法区分]这一说法并不精确，因为它涉及人类观察者，而不同的观察者可能会对同一幅图像产生不同的感知。尽管本书会讨论一些感知问题，但要对某位特定观察者的精确特性进行建模十分困难，而且尚未得到完全解决。在大多数情况下，只要准确模拟光的物理规律及其与物质的相互作用，我们便认为足够了；同时，我们依靠对显示技术的理解，向观看者呈现尽可能最佳的图像。

既然我们如此专注于对光进行真实模拟，那么提出这样一个问题似乎很有必要：#emph[光是什么]？通过光产生的感知是我们存在的基础，因此这个看似简单的问题自有文字记载以来就一直萦绕在著名哲学家和物理学家的心头。古印度胜论派哲学学派（公元前 5—6 世纪）认为，光是由沿射线高速传播的微小粒子组成的。公元前 5 世纪，希腊哲学家恩培多克勒提出，神圣之火从人眼中涌出，并与来自太阳的光线结合，从而产生视觉。在 18 至 19 世纪间，艾萨克·牛顿、托马斯·杨和奥古斯丁-让·菲涅耳等博学家支持彼此冲突的理论，分别将光建模为波动传播或粒子传播的结果。在同一时期，安德烈-玛丽·安培、约瑟夫-路易·拉格朗日、卡尔·弗里德里希·高斯和迈克尔·法拉第研究了电与磁之间的关系；詹姆斯·克拉克·麦克斯韦最终将它们突然且引人注目地统一起来，形成了如今被称为#emph[电磁学]的综合理论。

在这一理论框架中，光表现为一种波动现象：灯泡灯丝中电子等带电粒子的运动，会扰动周围的#emph[电场]，而这种扰动会从光源向外传播。电场振荡还会引起#emph[磁场]的次级振荡，磁场继而又增强电场的振荡，如此循环往复。这两种场之间的相互作用形成了一种能够自行传播的波，可以传播极其遥远的距离；例如，在晴朗的夜空中可见的遥远恒星所发出的光，可以跨越数百万光年。20 世纪初，马克斯·普朗克、马克斯·玻恩、埃尔温·薛定谔和维尔纳·海森堡的工作使我们的理解发生了又一次重大转变：在微观层面，能量和动量等基本属性是量子化的，这意味着它们只能以某个基本量的整数倍存在，而这个基本量称为#emph[量子]。对于电磁振荡而言，这种量子称为#emph[光子]。从这个意义上说，我们对物理世界的理解完成了一个循环：一旦转向极小的尺度，光便再次表现出粒子般的行为，而这种行为与其整体的波动本性并存。

那么，我们通过模拟光来生成真实感图像的目标，与这一切有什么关系呢？面对这座由 increasingly advanced explanations 构成的高塔，一个根本问题随之而来：为了达到照片级真实感，我们必须在这座高塔上攀登多高？非常幸运的是，答案竟然是“根本不需要爬多高”。可见光所包含的波极其微小，从波峰到波谷只有几百纳米。光复杂的波动行为会在这些微小尺度上显现，但在模拟厘米或米量级的物体时，它几乎不会产生什么影响。这是个极好的消息，因为对任何大于几微米的对象进行细致的波级模拟都不切实际：如果渲染图像必须达到这种细节程度，计算机图形学就不会以如今的形式存在。相反，我们主要会使用 16 世纪至 19 世纪初发展起来的方程，这些方程将光建模为沿射线传播的粒子。由此便产生了一种更高效的计算方法，其核心操作称为#emph[光线追踪]。

从概念上讲，光线追踪是一种简单的算法；它沿着一条光线穿过场景的路径前进，同时模拟光线与环境中物体的相互作用以及从物体表面反弹的过程。尽管编写光线追踪器的方法有很多，但所有这类系统至少都会模拟以下对象和现象：

- #emph[相机：]相机模型决定如何以及从何处观察场景，包括如何将场景图像记录在传感器上。许多渲染系统会从相机出发生成观察光线，然后将其追踪到场景中，以确定每个像素处有哪些物体可见。

- #emph[光线与物体求交：]我们必须能够精确判断给定光线在何处与给定几何物体相交。此外，还需要确定物体在交点处的某些属性，例如表面法线或材质。大多数光线追踪器还提供了检测光线与多个物体求交的机制，通常会返回沿该光线最近的交点。

- #emph[光源：]如果没有光照，渲染场景就几乎没有意义。光线追踪器必须对光在整个场景中的分布进行建模，不仅要考虑光源本身的位置，还要考虑它们将能量分布到空间中的方式。

- #emph[可见性：]为了判断某个光源是否在表面上的一点沉积能量，我们必须知道从该点到光源之间是否存在一条无遮挡的路径。幸运的是，这个问题在光线追踪器中很容易回答：我们只需构造一条从表面指向光线的光线，求出最近的光线—物体求交点，并将求交距离与光源距离进行比较即可。

- #emph[表面上的光散射：]每个物体都必须提供对其外观的描述，包括光如何与物体表面相互作用的信息，以及被重新辐射（或#emph[散射]）的光的性质。表面散射模型通常经过参数化，以便能够模拟多种多样的外观。

- #emph[间接光传输：]由于光可以在从其他表面反弹或穿过其他表面之后才到达某个表面，因此通常需要追踪额外的光线来捕捉这种效果。

- #emph[光线传播：]我们需要知道沿光线传播的光在穿过空间时会发生什么。如果我们渲染的是真空中的场景，光能量沿光线保持恒定。虽然真正的真空在地球上并不常见，但对于许多环境来说，它是一个合理的近似。对于在雾、烟、地球大气等介质中追踪光线，还有更复杂的模型可用。



本节将简要讨论这些模拟任务。下一节中，我们将展示 #raw("pbrt") 面向底层模拟组件的高层接口，并给出一个简单的渲染算法，该算法通过对穿过场景的光路进行随机采样来生成图像。

=== 1.2.1 相机与胶片

几乎每个人都用过相机，并熟悉它的基本功能：你表示想要记录一张世界的图像（通常是按下按钮或点击屏幕），图像便被记录到胶片上或由电子传感器记录下来。#footnote[尽管数字传感器如今比物理胶片更为常见，但在两者皆可使用的情况下，我们将统一使用“胶片”一词来指代二者。] 最简单的摄影装置之一叫做#emph[针孔相机]。针孔相机由一个不透光的盒子构成，盒子一端有一个极小的孔（图 1.2）。当孔被打开时，光线进入并落在贴在盒子另一端的相纸上。尽管结构简单，这种相机至今仍在使用，主要用于艺术目的。要让胶片获得足够的光线以形成图像，需要很长的曝光时间。

#figure(
  [
#fig-pinhole()
  ],
  caption: [图 1.2：针孔相机。可视空间由胶片穿过针孔的投影确定。],
  numbering: none,
  gap: 8pt,
)

虽然大多数相机比针孔相机复杂得多，但它是模拟的一个方便起点。相机最重要的功能是定义场景中将被记录到胶片上的部分。在图 1.2 中可以看到，将针孔与胶片边缘相连会形成一个延伸到场景中的双重棱锥。不在这个棱锥内的物体无法成像到胶片上。由于实际相机所成像的形状比棱锥更复杂，我们将这个可能成像到胶片上的空间区域称为#emph[可视空间]。

理解针孔相机的另一种方式是把胶片平面放在针孔前方但距离相同的位置（图 1.3）。注意，将针孔与胶片相连所定义的可视空间与之前完全相同。当然，这并不是制造真实相机的可行方式，但就模拟而言，它是一个方便的抽象。当胶片（或图像）平面位于针孔前方时，针孔通常被称为#emph[眼睛]。

#figure(
  [
#image("/figures/Introduction__pha01f03.svg", width: 120.3pt)
  ],
  caption: [图 1.3：当我们模拟针孔相机时，我们把胶片放在针孔前方的成像平面处，并把针孔改称为#emph[眼睛]。],
  numbering: none,
  gap: 8pt,
)

现在我们来到渲染中的关键问题：在图像的每个点上，相机记录的是什么颜色？这个问题的答案部分取决于场景的哪个部分在该点可见。回想最初的针孔相机，显然只有沿针孔与胶片上某点之间的向量传播的光线才能对该胶片位置产生贡献。在我们这种胶片平面位于眼睛前方的模拟相机中，我们关心的是从图像点传播到眼睛的光量。

因此，相机模拟器的一项重要任务是：取图像上的一个点，并生成#emph[光线]，使得沿这些光线入射的光对该图像位置产生贡献。由于光线由一个起点和一个方向向量组成，对于图 1.3 的针孔相机模型而言，这个任务特别简单：它以针孔作为起点，以从针孔指向成像平面的向量作为光线方向。对于涉及多片透镜的更复杂相机模型，计算与图像上给定点相对应的光线可能会更加复杂。

沿光线到达相机的光通常在不同波长上携带不同的能量。人类视觉系统将这种波长变化解释为颜色。大多数相机传感器针对对应于红、绿、蓝三种颜色的波长分布分别进行测量，这足以向人类观察者重建场景的视觉外观。（4.6 节将更详细地讨论颜色。）因此，#raw("pbrt") 中的相机也包含一个胶片抽象，它既存储图像，又对胶片传感器对入射光的响应进行建模。

#raw("pbrt") 的相机与胶片抽象将在第 5 章中详细描述。由于将图像位置转换为光线的过程被封装在相机模块中，而胶片抽象负责确定传感器对光的响应，渲染系统的其余部分便可以专注于计算沿这些光线的光照。

=== 1.2.2 光线—物体求交

每当相机生成一条光线时，渲染器的第一个任务就是确定这条光线首先与哪个物体相交（如果存在的话），以及交点在哪里。这个交点就是沿该光线的可见点，我们需要在该点模拟光与物体的相互作用。为了求出交点，我们必须针对场景中的所有物体测试该光线的求交情况，并选出光线最先相交的那个物体。给定一条光线 $upright(r)$，我们首先将其写成#emph[参数形式]：

#align(center)[$ upright(r) (t) = upright(o) + t bold(d) , $]

其中，$upright(o)$ 是光线的原点，$bold(d)$ 是其方向向量，$t$ 是一个参数，其有效取值范围为 $[0 , ∞)$。指定光线的参数值 $t$ 并计算上述方程，即可得到光线上的一点。

求光线 $upright(r)$ 与由隐式函数 $F (x , y , z) = 0$ 定义的表面之间的交点通常很容易。我们先将光线方程代入隐式方程，得到一个仅以 $t$ 为参数的新函数。然后求解该函数得到 $t$，并将最小的正根代入光线方程，从而找到所需的交点。例如，以原点为球心、半径为 $r$ 的球，其隐式方程为

#align(center)[$ x^(2) + y^(2) + z^(2) - r^(2) = 0 . $]

代入光线方程后，可得

#align(center)[$ (upright(o)_(x) + t bold(d)_(x))^(2) + (upright(o)_(y) + t bold(d)_(y))^(2) + (upright(o)_(z) + t bold(d)_(z))^(2) - r^(2) = 0 , $]

其中，下标表示点或向量的相应分量。对于给定的光线和给定的球，除 $t$ 外的所有值均已知，因此会得到一个易于求解的关于 $t$ 的二次方程。如果没有实根，光线未与球相交；如果有实根，则最小的正根给出交点。

仅有交点还不足以满足光线追踪器其余部分的需要；它还必须了解表面在该点处的某些属性。首先，需要确定该点处的材质表示，并将其传递给光线追踪算法的后续阶段。其次，为了对该点进行着色，还需要交点处的其他几何信息。例如，表面法线 $bold(n)$ 是始终需要的。尽管许多光线追踪器只使用 $bold(n)$，但像 #raw("pbrt") 这样更复杂的渲染系统还需要更多信息，例如位置和表面法线对表面局部参数化的各种偏导数。

#figure(
  [
#image("/figures/Introduction__moana-island-view.jpg", width: 455.0pt)
  ],
  caption: [图 1.4：#emph[Moana Island] 场景，由 #raw("pbrt") 渲染。这个来自一部动画长片的模型展示了电影渲染场景所具有的极高复杂度（Walt Disney Animation Studios 2018）。它包含超过 1.46 亿个独立三角形；由于大量使用对象实例化，该场景的真实几何复杂度实际上达到数百亿个三角形。#emph[（场景由 Walt Disney Animation Studios 提供。）]],
  numbering: none,
  gap: 8pt,
)

当然，大多数场景都由多个对象组成。蛮力方法是依次用光线测试每个对象，并从所有交点中选取最小的正 $t$ 值，以找到最近的交点。这种方法虽然正确，但非常缓慢，即使对于复杂度适中的场景也是如此。更好的方法是引入一种#emph[加速结构]，在光线求交过程中快速排除整组对象。这种快速剔除无关几何体的能力，使光线追踪通常能在 $O (m log n)$ 时间内运行，其中 $m$ 是图像中的像素数，$n$ 是场景中的对象数。#footnote[尽管光线追踪的对数复杂度常被誉为其关键优势之一，但这种复杂度通常只在平均意义下成立。计算几何文献中已经发表了许多保证具有对数运行时间的光线追踪算法，但这些算法仅适用于某些类型的场景，而且预处理和存储开销非常昂贵。Szirmay-Kalos 和 Márton 提供了相关文献的线索（Kelemen and Szirmay-Kalos 2001）。实际上，本书介绍的光线求交算法是亚线性的，但如果不付出昂贵的预处理和巨大的内存占用代价，就总能构造出使光线追踪以 O(mn) 时间运行的最坏情况场景。令人欣慰的是，表示真实环境的场景通常不会表现出这种最坏情况行为。]（不过，构建加速结构本身至少必然需要 O(n) 时间。）得益于加速结构的高效性，像图 1.4 所示那样高度复杂的场景也能在合理的时间内完成渲染。

#raw("pbrt") 的几何接口及其针对各种形状的实现将在第 6 章中介绍，加速接口及其实现则在第 7 章中展示。

=== 1.2.3 光分布

光线与对象求交阶段会给出待着色的点，以及该点处局部几何的一些信息。回想一下，我们的最终目标是求出沿相机方向离开该点的光量。为此，我们需要知道有多少光#emph[到达]该点。这既涉及场景中光的#emph[几何]分布，也涉及其#emph[辐射度量]分布。对于非常简单的光源（例如点光源），照明的几何分布只需知道光源的位置即可。然而，现实世界中并不存在点光源，因此基于物理的照明通常以#emph[面]光源为基础。这意味着光源与一个从其表面发射光的几何对象相关联。不过，本节仍将使用点光源来说明光分布的各个组成部分；第 4 章和第 12 章会更严谨地讨论光的度量与分布。

我们经常希望知道交点 $upright(p)$ 周围的微分面积上沉积了多少光功率（图 1.5）。假设点光源具有功率 $upright(Phi)$，并且向各个方向均匀辐射光。这意味着包围该光源的单位球面上每单位面积的功率为 $upright(Phi) / (4 pi)$。（这些量将在第 4.1 节中解释并形式化。）

#figure(
  [
#image("/figures/Introduction__pha01f05.svg", width: 228.0pt)
  ],
  caption: [图 1.5：用于确定点光源在点 $upright(p)$ 处产生的单位面积功率的几何构造。该点到光源的距离记为 $r$。],
  numbering: none,
  gap: 8pt,
)

如果考虑两个这样的球（图 1.6），显然较大球面上一点处的单位面积功率必然小于较小球面上一点处的功率，因为相同的总功率被分布到了更大的面积上。具体而言，到达半径为 $r$ 的球面上一点处的单位面积功率与 $1 / r^(2)$ 成正比。

#figure(
  [
#image("/figures/Introduction__pha01f06.svg", width: 112.5pt)
  ],
  caption: [图 1.6：由于点光源向各个方向均匀辐射光，因此相同的总功率会落在所有以该光源为球心的球面上。],
  numbering: none,
  gap: 8pt,
)

此外，可以证明，如果微小表面片 d$A$ 相对于从表面点指向光源的向量倾斜了角度 $theta$，那么沉积在 d$A$ 上的功率与 $cos theta$ 成正比。综合以上各项，单位面积上的微分功率 d$E$（即#emph[微分辐照度]）为

#align(center)[$ upright(d) E = frac(upright(Phi) cos theta, 4 pi r^(2)) . $]

已经熟悉计算机图形学基础光照知识的读者会发现，这个方程中包含两条熟悉的定律：上文提到的倾斜表面光照的余弦衰减，以及光照强度与距离 $r$ 的平方成反比的衰减规律。

#figure(
  [
#image("/figures/Introduction__zero-day-frame52.jpg", width: 455.0pt)
  ],
  caption: [图 1.7：包含数千个光源的场景。这个场景中的光源数量太多，无法在计算反射光的每个点上都考虑所有光源。尽管如此，通过对光源进行随机采样，仍然可以高效地渲染它。#emph[（场景由 Beeple 提供。）]],
  numbering: none,
  gap: 8pt,
)

包含多个光源的场景很容易处理，因为光照是#emph[线性的]：每个光源的贡献可以分别计算，再求和得到总体贡献。光的线性性意味着可以采用复杂的算法，在场景中每个被着色的点处只随机采样部分光源的光照；这是 12.6 节的主题。图 1.7 展示了一个包含数千个光源的场景，就是以这种方式渲染的。

=== 1.2.4 可见性

上一节描述的光照分布忽略了一个非常重要的组成部分：#emph[阴影]。只有当从被着色点到光源位置的路径未被遮挡时，该光源才会为这个点贡献光照（图 1.8）。

#figure(
  [
#image("/figures/Introduction__pha01f08.svg", width: 207.4pt)
  ],
  caption: [图 1.8：只有当从接收点看去光源未被遮挡时，光源才会向表面沉积能量。左边的光源照亮了点 $upright(p)$，而右边的光源则没有。],
  numbering: none,
  gap: 8pt,
)

幸运的是，在光线追踪器中很容易判断光源从被着色点是否可见。我们只需构造一条新光线，其原点位于表面点，方向指向光源。这类特殊光线被称为#emph[阴影光线]。如果我们在场景中追踪这条光线，就可以通过将求得的交点的参数 $t$ 值与光源位置沿光线的参数 $t$ 值进行比较，来检查在光线原点与光源之间是否存在交点。如果光源与表面之间没有遮挡物，就计入该光源的贡献。

=== 1.2.5 表面处的光散射

现在我们已经能够计算对一个点进行正确着色所必需的两项信息：它的位置以及入射光照。接下来需要确定入射光照在表面处如何被#emph[散射]。具体来说，我们关心的是沿最初追踪以找到交点的那条光线被散射回来的光能量大小，因为那条光线通向相机（图 1.9）。

#figure(
  [
#image("/figures/Introduction__pha01f09.svg", width: 210.7pt)
  ],
  caption: [图 1.9：表面散射的几何关系。沿方向 $omega_(upright(i))$ 到达的入射光在点 $upright(p)$ 处与表面相互作用，并沿方向 $omega_(upright(o))$ 被散射回相机。散射向相机的光量由入射光能量与 BRDF 的乘积给出。],
  numbering: none,
  gap: 8pt,
)

场景中的每个对象都提供一个#emph[材质]，它描述了该对象表面上每一点的外观属性。这一描述由#emph[双向反射分布函数]（BRDF）给出。该函数告诉我们有多少能量从入射方向 $omega_(upright(i))$ 反射到出射方向 $omega_(upright(o))$。我们将把点 $upright(p)$ 处的 BRDF 写作 $f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i)))$。（按照惯例，方向 $omega$ 是单位向量。）

#figure(
  [
#image("/figures/Introduction__head-subsurface.jpg", width: 455.0pt)
  ],
  caption: [图 1.10：使用 BSSRDF 建模散射的头部模型。准确地对次表面光传输进行建模，而不是假设光从进入表面的同一点离开，能显著提升渲染图像的真实感。#emph[（模型由 Infinite Realities, Inc. 提供。）]],
  numbering: none,
  gap: 8pt,
)

将 BRDF 的概念推广到透射光（得到 BTDF），或推广到从表面任一侧到达的光的一般散射，都很容易。描述一般散射的函数称为#emph[双向散射分布函数]（BSDF）。#raw("pbrt") 支持多种 BSDF 模型；它们将在第 9 章中介绍。更为复杂的是#emph[双向散射表面反射分布函数]（BSSRDF），它对从表面上不同于入射点的位置离开的光进行建模。要再现牛奶、大理石或皮肤等半透明材质，这是必需的。BSSRDF 将在 图 1.10 展示了由 #raw("pbrt") 渲染的一幅基于人类头部模型的图像，其中皮肤的散射使用 BSSRDF 建模。

=== 1.2.6 间接光传输

Turner Whitted 关于光线追踪的开创性论文（1980）强调了它的#emph[递归]特性，正是这一点使得在渲染图像中包含间接镜面反射和透射成为可能。例如，如果一条来自相机的光线击中像镜子这样的光亮物体，我们可以围绕交点处的表面法线反射该光线，并递归调用光线追踪例程来求得到达镜面上该点的光，再将其贡献累加到原始的相机光线上。同样的技术也可用于追踪与透明物体相交的透射光线。许多早期的光线追踪示例都展示镜子和玻璃球（图 1.11），因为这类效果很难用其他渲染技术捕捉。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Introduction__spheres-whitted.jpg", width: 100%)), align(center, text(size: 8pt)[(a) Whitted 光线追踪])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Introduction__spheres-sppm.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 随机渐进光子映射])),
)
  ],
  caption: [图 1.11：早期光线追踪场景的原型。注意其中镜面物体和玻璃物体的使用，这凸显了该算法处理这类表面的能力。(a) 使用 Whitted 1980 年的原始光线追踪算法渲染，(b) 使用#emph[随机渐进光子映射]（SPPM）渲染，这是一种现代先进的光传输算法，将在 sec:photon-mapping 节中介绍。SPPM 能够准确模拟穿过球体的光的聚焦效果。],
  numbering: none,
  gap: 8pt,
)

一般而言，从物体上某一点到达相机的光量等于该物体发射的光（如果它本身是光源）与反射光量之和。这一思想由#emph[光传输方程]（也常被称为#emph[渲染方程]）形式化，它以#emph[辐射亮度]来度量光，辐射亮度是一种将在 4.1 节中定义的辐射度量单位。该方程表明，从点 $upright(p)$ 沿方向 $omega_(upright(o))$ 的出射辐射亮度 $L_(upright(o)) (upright(p) , omega_(upright(o)))$，等于该点在该方向上的发射辐射亮度 $L_(upright(e)) (upright(p) , omega_(upright(o)))$，加上围绕 $upright(p)$ 的球面 $cal(S)^(2)$ 上来自所有方向的入射辐射亮度，并按 BSDF $f (upright(p) , omega_(upright(o)) , omega_(upright(i)))$ 和一个余弦项进行缩放：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(o)) (upright(p) , omega_(upright(o))) = L_(upright(e)) (upright(p) , omega_(upright(o))) + integral_(cal(S)^(2)) f (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) . $, text(size: 8.5pt)[( 1.1 )])

我们将在 4.3.1 节和 13.1.1 节中给出这个方程更完整的推导。除了最简单的场景之外，解析地求解这个积分是不可能的，因此我们必须做出简化假设，或者使用数值积分技术。

Whitted 光线追踪算法通过忽略来自大多数方向的入射光，并且只针对通向光源的方向以及完全反射和折射方向计算 $L_(upright(i)) (upright(p) , omega_(upright(i)))$，简化了这个积分。换言之，它将积分转化为对少数几个方向求和。在第 1.3.6 节中，我们将看到，对式 (1.1) 进行简单的随机采样即可生成逼真的图像，其中既包含复杂的照明效果，也包含复杂的表面散射效果。在本书余下的内容中，我们将展示如何使用更 sophisticated 的随机采样算法来大幅提高这种通用方法的效率。

=== 1.2.7 光线传播

#figure(
  [
#image("/figures/Introduction__explosion-figure.jpg", width: 423.8pt)
  ],
  caption: [图 1.12：使用参与介质建模的爆炸。由于 #raw("pbrt") 能够模拟详细参与介质模型中的光发射、散射和吸收，因此它能够渲染出这样的图像。#emph[（场景由 Jim Price 提供。）]],
  numbering: none,
  gap: 8pt,
)

到目前为止的讨论都假设光线在真空中传播。例如，在描述点光源的光分布时，我们假设光的功率均匀分布在以光源为球心的球面上，并且在传播过程中不会衰减。烟雾、雾或尘埃等#emph[参与介质]的存在会使这一假设不再成立。这些效应值得模拟：许多有趣的现象都可以用参与介质来描述。图 1.12 展示了由 #raw("pbrt") 渲染的爆炸场景。即使不那么引人注目，几乎所有户外场景也都会受到参与介质的显著影响。例如，地球的大气会使远处物体的色彩显得不那么饱和。

参与介质可以通过两种方式影响沿光线传播的光。首先，介质会因吸收光或将其散射到其他方向而#emph[消光]（或#emph[衰减]）光。我们可以通过计算光线起点与交点之间的#emph[透射率] $T_(r)$ 来描述这一效应。透射率告诉我们，在交点处散射的光有多少能够返回光线起点。

参与介质还可以增加沿光线传播的光。当介质自身发光（如火焰），或者介质将其他方向的光散射回这条光线时，就会发生这种情况。我们可以通过数值计算#emph[体积光传输方程]来求得这一量，方法与计算光传输方程以确定表面反射光量时相同。关于参与介质和体积渲染的详细内容，我们将留到第 11 章和第 14 章再介绍。

== 1.3 pbrt：系统概述

#raw("pbrt") 采用标准的面向对象技术构建：对于若干基本类型中的每一种，系统都规定了一个接口，该类型的实现必须满足这个接口。例如，#raw("pbrt") 要求表示场景几何体的特定形状实现提供一组方法，其中包括一个返回该形状包围盒的方法，以及另一个测试其是否与给定光线相交的方法。反过来，系统的大部分功能都可以完全基于这些接口来实现；例如，用于检查光源与着色点之间是否存在遮挡物体的代码会调用形状求交方法，而无须考虑场景中具体存在哪些类型的形状。

#figure(
  [
#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr, 1fr,),
  align: (left + horizon,)*3,
  inset: 4pt,
  stroke: 0.4pt + luma(180),
  table.header([#strong[基类]], [#strong[源文件]], [#strong[章节]]),
  [#raw("Spectrum")], [#raw("base/spectrum.h"), #raw("util/spectrum.h"), #raw("util/spectrum.cpp")], [4.5],
  [#raw("Camera")], [#raw("base/camera.h"), #raw("cameras.h"), #raw("cameras.cpp")], [5.1],
  [#raw("Shape")], [#raw("base/shape.h"), #raw("shapes.h"), #raw("shapes.cpp")], [6.1],
  [#raw("Primitive")], [#raw("cpu/primitive.h"), #raw("cpu/primitive.cpp"),#raw("cpu/accelerators.h"), #raw("cpu/accelerators.cpp"),], [7.1],
  [#raw("Sampler")], [#raw("base/sampler.h"), #raw("samplers.h"), #raw("samplers.cpp")], [8.3],
  [#raw("Filter")], [#raw("base/filter.h"), #raw("filters.h"), #raw("filters.cpp")], [8.8.1],
  [#raw("BxDF")], [#raw("base/bxdf.h"), #raw("bxdfs.h"), #raw("bxdfs.cpp")], [9.1.2],
  [#raw("Material")], [#raw("base/material.h"), #raw("materials.h"), #raw("materials.cpp")], [10.5],
  [#raw("FloatTexture")], [], [],
  [#raw("SpectrumTexture")], [#raw("base/texture.h"), #raw("textures.h"), #raw("textures.cpp")], [10.3],
  [#raw("Medium")], [#raw("base/medium.h"), #raw("media.h"), #raw("media.cpp")], [11.4],
  [#raw("Light")], [#raw("base/light.h"), #raw("lights.h"), #raw("lights.cpp")], [12.1],
  [#raw("LightSampler")], [#raw("base/lightsampler.h"), #raw("lightsamplers.h"), #raw("lightsamplers.cpp")], [12.6],
  [#raw("Integrator")], [#raw("cpu/integrators.h"), #raw("cpu/integrators.cpp")], [1.3.3],
)
]
  ],
  caption: [表 1.1：主要接口类型。#raw("pbrt") 的大部分功能都是围绕这里列出的 14 个关键基类实现的。可以很容易地为其中每一种类型添加新的实现，从而扩展系统功能。],
  numbering: none,
  gap: 8pt,
)

这些关键基类共有 14 个，汇总于表 1.1。为其中某种类型向系统添加新的实现非常简单：该实现必须提供所需的方法，必须经过编译并链接到可执行文件中，同时还必须修改场景对象创建例程，以便在解析场景描述文件时根据需要创建该对象的实例。附录 C.4 将更详细地讨论如何扩展系统。

C++ 中的惯常做法是使用抽象基类来规定这些类型的接口，由抽象基类定义纯虚函数，再让具体实现继承这些基类并实现所需的虚函数。这样一来，给定一个指向任意基类类型对象的指针，编译器就会负责生成调用适当方法的代码。#raw("pbrt") 的前三个版本都采用了这种方法，但在本版本中，由于增加了对图形处理器（GPU）渲染的支持，因此需要一种更具可移植性的方法，即基于#emph[标签的分派]：为每种具体类型实现分配一个唯一的整数，用于在运行时确定其类型。（有关此主题的更多信息，请参见第 1.5.7 节。）在 #raw("pbrt") 中以这种方式实现的多态类型全部定义在 #raw("base/") 目录下的头文件中。

本版本的 #raw("pbrt") 能够在支持 C++17 并提供光线求交测试 API 的 GPU 上运行。#footnote[在撰写本书时，这些功能仅在 NVIDIA 硬件上可用，但将 #raw("pbrt") 移植到未来提供这些功能的其他架构上并不会太困难。] 我们对系统进行了精心设计，使 #raw("pbrt") 的几乎全部实现都能同时在 CPU 和 GPU 上运行，其形式与第 2 章至第 12 章中的介绍完全一致。因此，在后面的大部分内容中，我们通常不会过多区分 CPU 与 GPU。

#raw("pbrt") 的 CPU 与 GPU 渲染路径之间的主要区别在于数据流以及并行化方式——实际上，也就是各个部分如何连接在一起。本章稍后介绍的基本渲染算法，以及第 13 章和第 14 章介绍的光传输算法，都只能在 CPU 上运行。GPU 渲染管线将在第 15 章讨论，不过它同样也能在 CPU 上运行（但效率不如专门针对 CPU 的光传输算法）。

尽管 #raw("pbrt") 当前的实现已经能够很好地渲染许多场景，但学生、研究人员和开发者仍经常对它进行扩展。本节收录了这些工作中的一批优秀图像。图 1.13、图 1.14 和图 1.15 均由一门渲染课程的学生制作；该课程的期末项目要求为 #raw("pbrt") 扩展新功能，以渲染出此前无法渲染的图像。这些图像是那门课程中最优秀的作品之一。

#figure(
  [
#image("/figures/Introduction__nightsnow.jpg", width: 455.0pt)
  ],
  caption: [图 1.13：Guillaume Poncin 和 Pramod Sharma 对 #raw("pbrt") 进行了多方面的扩展，实现了许多复杂的渲染算法，从而为斯坦福 CS348b 渲染竞赛制作了这幅获奖图像。树木采用 L-systems 程序化建模，一个辉光图像处理滤波器增强了树上灯光的视觉真实感，积雪用元球（metaballs）程序化建模，而次表面散射算法则考虑了光线在雪层内部传播一段距离后才离开雪层的效果，使积雪呈现出逼真的外观。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Introduction__icecave.jpg", width: 455.0pt)
  ],
  caption: [图 1.14：Abe Davis、David Jacobs 和 Jongmin Baek 渲染了这幅令人惊叹的冰洞图像，获得了 2009 年斯坦福 CS348b 渲染竞赛的大奖。他们首先实现了一个冰川化物理过程的模拟，即雪在多年间不断降落、融化和重新冻结、形成分层冰层的过程。随后，在生成冰的几何模型之前，他们还模拟了融水径流对冰的侵蚀。冰体内部的光散射采用体积光子映射进行模拟；冰的蓝色完全来自于对冰体积中波长相关的光吸收的建模。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Introduction__cotton_candy.jpg", width: 455.0pt)
  ],
  caption: [图 1.15：Chenlin Meng、Hubert Teo 和 Jiren Zhu 渲染了这幅茶杯中棉花糖的诱人图像，赢得了 2018 年斯坦福 CS348b 渲染竞赛的大奖。他们用多层曲线对棉花糖建模，然后在中心填充参与介质，以高效地模拟其内部的散射。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Introduction__crown.jpg", width: 371.4pt)
  ],
  caption: [图 1.16：Martin Lubich 使用 #emph[Blender] 对奥地利帝国皇冠场景进行了建模；它最初使用 #emph[LuxRender] 渲染，后者最初是 #raw("pbrt-v1") 代码库的一个分支。该皇冠由大约 350 万个三角形组成，由六个面光源照亮，其发射光谱基于真实光源的实测数据。它最初以每像素 1280 个采样在四核 CPU 上经过 73 小时计算渲染完成。在现代 GPU 上，#raw("pbrt") 以相同的采样率渲染该场景只需 184 秒。],
  numbering: none,
  gap: 8pt,
)

=== 1.3.1 执行阶段

从概念上讲，#raw("pbrt") 可以划分为三个执行阶段。首先，它解析用户提供的场景描述文件。场景描述是一个文本文件，其中指定了构成场景的几何形状、它们的材质属性、照亮它们的光源、虚拟相机在场景中的位置，以及系统中所有各个算法所用的参数。场景文件格式在 #raw("pbrt") 网站 pbrt.org 上有文档说明。

解析阶段的结果是一个 #raw("BasicScene") 类的实例，它存储了场景规格，但尚未达到适合渲染的形式。在第二个执行阶段，#raw("pbrt") 会创建与场景对应的具体对象；例如，如果指定了透视投影，那么在这一阶段会根据指定的视点参数创建相应的 #raw("PerspectiveCamera") 对象。#raw("pbrt") 的先前版本将前两个阶段混在一起，但在本版本中我们将它们分开了，因为 CPU 和 GPU 渲染路径在内存中表示场景的方式上存在一些差异。

在第三个阶段，主渲染循环开始执行。#raw("pbrt") 的运行时间通常大部分花费在这一阶段，而本书的大部分内容也正是针对在这一阶段执行的代码。为了统筹渲染，#raw("pbrt") 实现了一个#emph[积分器]（integrator），之所以这样命名，是因为它的主要任务是计算式 (1.1) 中的积分。

=== 1.3.2 #raw("pbrt") 的 main() 函数

#raw("pbrt") 可执行文件的 #raw("main()") 函数定义在 #raw("pbrt") 源代码所在目录中的文件 #raw("cmd/pbrt.cpp") 里，即 #raw("pbrt") 发行版中的 #raw("src/pbrt")。它只有大约一百五十行代码，其中大部分用于处理命令行参数及相关的事务性工作。

```
<<main program>>=
int main(int argc, char *argv[]) {
    <<Convert command-line arguments to vector of strings>>
    <<Declare variables for parsed command line>>
    <<Process command-line arguments>>
    <<Initialize pbrt>>
    <<Parse provided scene description files>>
    <<Render the scene>>
    <<Clean up after rendering the scene>>
}
```

#raw("pbrt") 并不直接操作传递给 #raw("main()") 函数的 #raw("argv") 值，而是将提供的参数转换为一个 #raw("std::string") 的向量。这样做不仅是为了让 #raw("string") 类使用起来更方便，也是为了支持非 ASCII 字符集。第 B.3.2 节提供了关于字符编码及其在 #raw("pbrt") 中处理方式的更多信息。

```
<<Convert command-line arguments to vector of strings>>=
std::vector<std::string> args = GetCommandLineArguments(argv);
```

在本书正文中，我们只会包含 #raw("main") 函数部分片段的定义。有些片段，比如处理用户提供的命令行参数解析的那一段，既足够简单又足够冗长，不值得为它们增加几页篇幅。不过，我们会包含声明存储选项值变量的那个片段。

```
<<Declare variables for parsed command line>>=
PBRTOptions options;
std::vector<std::string> filenames;
```

#raw("GetCommandLineArguments()") 函数和 #raw("PBRTOptions") 类型会连同其定义所在页码一起出现在页边的#emph[迷你索引]（mini-index）中。迷你索引几乎为每页中使用或提及的所有函数、类、方法和成员变量提供了指向其定义的指引。（为简洁起见，我们会把 #raw("Ray") 这类使用极其广泛的类，以及前几页刚刚介绍的类型或方法从迷你索引中省略。）

#raw("PBRTOptions") 类存储各种渲染选项，这些选项通常更适合在命令行中指定而非在场景描述文件中指定——例如，#raw("pbrt") 在渲染过程中应输出多少进度信息。它被传递给 #raw("InitPBRT()") 函数，该函数汇总了在执行任何其他工作之前必须完成的各项系统级初始化任务。例如，它会初始化日志系统，并启动一组用于 #raw("pbrt") 并行化的线程。

```
<<Initialize pbrt>>=
InitPBRT(options);
```

参数解析并验证完毕后，#raw("ParseFiles()") 函数接手处理前面所述三个执行阶段中的第一个。在 #raw("BasicSceneBuilder") 和 #raw("BasicScene") 这两个类（分别在 C.2 节和 C.3 节中介绍）的协助下，它循环遍历提供的文件名，依次解析每个文件。如果运行 #raw("pbrt") 时未提供文件名，它会从标准输入读取场景描述。本书不会介绍场景描述文件分词与解析的具体机制，但解析器的实现可以在 #raw("src/pbrt") 目录下的文件 #raw("parser.h") 和 #raw("parser.cpp") 中找到。

```
<<Parse provided scene description files>>=
BasicScene scene;
BasicSceneBuilder builder(&scene);
ParseFiles(&builder, filenames);
```

场景描述解析完成后，会调用两个函数之一来渲染场景。#raw("RenderWavefront()") 同时支持 CPU 和 GPU 渲染路径，可并行处理约一百万个图像采样。它是第 15 章的主题。#raw("RenderCPU()") 使用一个 #raw("Integrator") 实现来渲染场景，且仅在 CPU 上运行时可用。它使用的并行度远低于 #raw("RenderWavefront()")，只并行渲染与 CPU 线程数量相同的图像采样。

这两个函数首先将 #raw("BasicScene") 转换为适合高效渲染的形式，然后把控制权交给特定于处理器的积分器。（有关这一过程的更多信息见附录 C.3。）目前我们先略过这种转换的细节，重点关注 #raw("RenderCPU()") 中更有趣的主渲染循环。为此，我们先把高效的场景表示视为已知条件。

```
<<Render the scene>>=
if (Options->useGPU || Options->wavefront)
    RenderWavefront(scene);
else
    RenderCPU(scene);
```

图像渲染完成后，#raw("CleanupPBRT()") 会负责妥善关闭系统，例如终止由 #raw("InitPBRT()") 启动的线程。

```
<<Clean up after rendering the scene>>=
CleanupPBRT();
```

=== 1.3.3 积分器接口

在 #raw("RenderCPU()") 渲染路径中，渲染工作由一个实现了 #raw("Integrator") 接口的类实例负责。由于 #raw("Integrator") 的实现只能在 CPU 上运行，我们将把 #raw("Integrator") 定义为一个包含纯虚方法的标准基类。#raw("Integrator") 及其各种实现分别定义在文件 #raw("cpu/integrator.h") 和 #raw("cpu/integrator.cpp") 中。

```
<<Integrator Definition>>=
class Integrator {
  public:
    <<Integrator Public Methods>>
    <<Integrator Public Members>>
  protected:
    <<Integrator Protected Methods>>
};
```

#raw("Integrator") 的基类构造函数接受一个表示场景中所有几何对象的 #raw("Primitive")，以及一个存放场景中所有光源的数组。

```
<<Integrator Protected Methods>>=
Integrator(Primitive aggregate, std::vector<Light> lights)
    : aggregate(aggregate), lights(lights) {
    <<Integrator constructor implementation>>
}
```

场景中的每个几何对象都由一个 #raw("Primitive") 表示，它主要负责将指定其几何形状的 #raw("Shape") 与描述其外观的 #raw("Material") 组合起来（例如对象的颜色，或者它具有哑光还是光泽表面）。随后，场景中的所有几何图元会被收集到一个聚合图元中，并存储在 #raw("Integrator::aggregate") 成员变量里。这种聚合图元是一种特殊的图元，它本身保存了对许多其他图元的引用。该聚合实现将场景中的所有图元存储在一种加速数据结构中，从而减少与远离给定光线的图元进行不必要的光线求交测试的次数。由于它实现了 #raw("Primitive") 接口，因此对系统的其余部分而言，它与单个图元没有任何区别。

```
<<Integrator Public Members>>=
Primitive aggregate;
std::vector<Light> lights;
```

场景中的每个光源都由一个实现了 #raw("Light") 接口的对象表示，该接口允许光源指定自身形状以及能量发射分布。有些光源需要知道整个场景的包围盒，但创建它们时该信息尚不可用。因此，#raw("Integrator") 的构造函数会调用它们的 #raw("Preprocess()") 方法，并传入这些包围盒。此时，任何“无限”光源也会被存入一个单独的数组。这类光源将在第 12.5 节介绍，用于模拟无限远处的光源；例如，地球表面接收到的天空光就可以合理地采用这种模型。有时只需要遍历这些光源，而对于包含数千个光源的场景，如果仅仅为了找到它们就遍历所有光源，效率会很低。

```
<<Integrator constructor implementation>>=
Bounds3f sceneBounds = aggregate ? aggregate.Bounds() : Bounds3f();
for (auto &light : lights) {
    light.Preprocess(sceneBounds);
    if (light.Type() == LightType::Infinite)
        infiniteLights.push_back(light);
}
```

```
<<Integrator Public Members>>+=
std::vector<Light> infiniteLights;
```

#raw("Integrator") 必须提供 #raw("Render()") 方法的实现，该方法不接受其他参数。场景表示初始化完成后，#raw("RenderCPU()") 函数会调用此方法。积分器的任务是按照聚合图元和光源的设定渲染场景。除此之外，如何定义渲染场景的具体含义由各个积分器自行决定，并可使用它所需的任何其他类（例如相机模型）。这个接口有意设计得非常通用，以支持广泛的实现方式；例如，可以实现一个 #raw("Integrator")，只在分布于场景中的一组稀疏点上测量光照，而不是生成规则的二维图像。

```
<<Integrator Public Methods>>=
virtual void Render() = 0;
```

#raw("Integrator") 类提供两个与光线—图元求交有关的方法，供其子类使用。#raw("Intersect()") 接受一条光线和一个最大参数距离 #raw("tMax")，将给定光线追踪到场景中；如果在 #raw("tMax") 之前光线与某个图元相交，就返回与光线命中的最近图元相对应的 #raw("ShapeIntersection") 对象。（#raw("ShapeIntersection") 结构在第 6.1.3 节中定义。）需要注意的一点是，该方法的返回值使用类型 #raw("pstd::optional")，而不是 C++ 标准库中的 #raw("std::optional")；出于第 1.5.5 节所讨论的原因，我们在 #raw("pstd") 命名空间中重新实现了标准库的某些部分。

```
<<Integrator Method Definitions>>=
pstd::optional<ShapeIntersection>
Integrator::Intersect(const Ray &ray, Float tMax) const {
    if (aggregate) return aggregate.Intersect(ray, tMax);
    else           return {};
}
```

还要注意 #raw("Intersect()") 的签名中首字母大写的浮点类型 #raw("Float")：#raw("pbrt") 中几乎所有浮点值都声明为 #raw("Float")。（唯一的例外是少数明确需要 32 位 #raw("float") 或 64 位 #raw("double") 的情况，例如将二进制值保存到文件时。）根据 #raw("pbrt") 的编译标志，#raw("Float") 是 #raw("float") 或 #raw("double") 的别名，不过在实际应用中，单精度 #raw("float") 几乎总是足够。#raw("Float") 定义在 #raw("pbrt.h") 头文件中，#raw("pbrt") 中的所有其他源文件都会包含该头文件。

```
<<Float Type Definitions>>=
#ifdef PBRT_FLOAT_AS_DOUBLE
    using Float = double;
#else
    using Float = float;
#endif
```

#raw("Integrator::IntersectP()") 与 #raw("Intersect()") 方法密切相关。它检查光线上是否存在交点，但只返回一个布尔值，表示是否找到了交点。（其名称中的“P”表示这是一个计算谓词的函数，采用了 Lisp 编程语言中常见的命名惯例。）由于它不需要寻找最近的交点，也不需要返回有关交点的其他几何信息，因此 #raw("IntersectP()") 通常比 #raw("Integrator::Intersect()") 更高效。该例程用于阴影光线。

```
<<Integrator Method Definitions>>+=
bool Integrator::IntersectP(const Ray &ray, Float tMax) const {
    if (aggregate) return aggregate.IntersectP(ray, tMax);
    else           return false;
}
```

=== 1.3.4 ImageTileIntegrator 与主渲染循环

在实现一个通过模拟光传输来渲染图像的基本积分器之前，我们先定义两个 #raw("Integrator") 的子类，为该积分器以及后续的许多积分器实现提供额外的通用功能。我们先介绍继承自 #raw("Integrator") 的 #raw("ImageTileIntegrator")。下一节将定义继承自 #raw("ImageTileIntegrator") 的 #raw("RayIntegrator")。

#raw("pbrt") 的所有基于 CPU 的积分器都使用相机模型来定义观察参数，并且都通过将图像划分为多个图块、让不同处理器处理不同图块来并行化渲染。因此，#raw("pbrt") 包含一个 #raw("ImageTileIntegrator")，为这些任务提供通用功能。

```
<<ImageTileIntegrator Definition>>=
class ImageTileIntegrator : public Integrator {
  public:
    <<ImageTileIntegrator Public Methods>>
  protected:
    <<ImageTileIntegrator Protected Members>>
};
```

除了聚合图元和光源之外，#raw("ImageTileIntegrator") 的构造函数还接受一个 #raw("Camera")，用于指定观察参数和镜头参数，例如位置、朝向、对焦和视场。由相机保存的 #raw("Film") 负责图像存储。#raw("Camera") 类是第 5 章大部分内容的主题，而 #raw("Film") 将在第 5.4 节中介绍。#raw("Film") 负责将最终图像写入文件。

该构造函数还接受一个 #raw("Sampler")；它的作用更为微妙，但其实现会显著影响系统所生成图像的质量。首先，采样器负责在图像平面上选择点，这些点决定了最初向场景中追踪哪些光线。其次，它负责提供随机样本值，积分器会用这些值来估计光传输积分，即式 (1.1) 的值。例如，有些积分器需要在光源上选取随机点，以计算面光源产生的照明。生成这些样本的良好分布是渲染过程中的一个重要环节，会显著影响整体效率；第 8 章将重点讨论这一主题。

```
<<ImageTileIntegrator Public Methods>>=
ImageTileIntegrator(Camera camera, Sampler sampler,
        Primitive aggregate, std::vector<Light> lights)
    : Integrator(aggregate, lights), camera(camera),
      samplerPrototype(sampler) {}
```

```
<<ImageTileIntegrator Protected Members>>=
Camera camera;
Sampler samplerPrototype;
```

对于 #raw("pbrt") 的所有积分器而言，每个像素最终计算出的颜色都基于随机采样算法。如果每个像素的最终值由多个样本的平均值计算得到，那么图像质量就会提升。在样本数较少时，采样误差表现为图像中颗粒状的高频噪声，但随着样本数量的增加，误差会以可预测的速率下降。（该主题将在 2.1.4 节中更深入地讨论。）因此，#raw("ImageTileIntegrator::Render()") 以每像素少量样本的#emph[波次]（wave）来渲染图像。在前两个波次中，每个像素只取一个样本。在下一个波次中取两个样本，之后每个波次的样本数翻倍，直至达到上限。虽然按波次渲染与先对单个像素取完所有样本再处理下一个像素这两种方式对最终图像没有影响，但这种计算组织方式意味着在渲染过程中可以预览最终图像——此时所有像素都已有一些样本，而不是少数像素有很多样本而其余像素一个样本都没有。

由于 #raw("pbrt") 被并行化为多线程运行，这种方式需要在性能上取得平衡。线程获取新图像块的任务是有开销的，并且在每个波次结束时，一旦没有更多工作可做，一些线程就会闲置，而其他线程仍在处理分配给它们的图像块。这些考量促成了这种有上限的翻倍方案。

```
<<ImageTileIntegrator Method Definitions>>=
void ImageTileIntegrator::Render() {
    <<Declare common variables for rendering image in tiles>>
    <<Render image in waves>>
}
```

在渲染开始之前，还需要一些额外的变量。首先，积分器的实现需要在计算每条光线贡献的过程中分配少量临时内存来存储表面散射属性。由此产生的大量内存分配很容易压垮系统常规的内存分配例程（例如 #raw("new")），后者必须通过多线程维护复杂的数据结构来追踪空闲内存。一个朴素的实现可能会在内存分配器上花费相当大比例的计算时间。

为了解决这个问题，#raw("pbrt") 提供了一个 #raw("ScratchBuffer") 类，用于管理一小块预先分配好的内存缓冲区。#raw("ScratchBuffer") 分配非常高效，只需递增一个偏移量即可。#raw("ScratchBuffer") 不允许单独释放某次分配；相反，所有分配必须一次性释放，而这只需重置该偏移量即可完成。

由于 #raw("ScratchBuffer") 并非线程安全，无法被多个线程同时使用，因此使用 #raw("ThreadLocal") 模板类为每个线程创建一个独立的实例。其构造函数接受一个 lambda 函数，该函数返回它所管理类型的一个新对象实例；在这里，调用默认的 #raw("ScratchBuffer") 构造函数即可。#raw("ThreadLocal") 则负责处理为每个线程维护该对象独立副本的细节，并按需进行分配。

```
<<Declare common variables for rendering image in tiles>>=
ThreadLocal<ScratchBuffer> scratchBuffers(
    []() { return ScratchBuffer(); } );
```

大多数 #raw("Sampler") 实现都需要维护一些状态，例如当前像素的坐标。这意味着多个线程不能并发使用同一个 #raw("Sampler")，因此 #raw("ThreadLocal") 也被用于 #raw("Sampler") 的管理。#raw("Sampler") 提供了一个 #raw("Clone()") 方法，用于创建其采样器类型的新实例。最初提供给 #raw("ImageTileIntegrator") 构造函数的 #raw("Sampler")（即 #raw("samplerPrototype")）在这里用于提供这些副本。

```
<<Declare common variables for rendering image in tiles>>+=
ThreadLocal<Sampler> samplers(
    [this]() { return samplerPrototype.Clone(); });
```

向用户提供渲染工作已完成多少以及还需多长时间完成的提示是很有帮助的。这一任务由 #raw("ProgressReporter") 类处理，它的第一个参数是工作项的总数。这里，工作总量是每个像素所取样本数乘以像素总数。使用 64 位精度来计算该值非常重要，因为对于每像素样本数较多的高分辨率图像，32 位的 #raw("int") 可能不够用。

```
<<Declare common variables for rendering image in tiles>>+=
Bounds2i pixelBounds = camera.GetFilm().PixelBounds();
int spp = samplerPrototype.SamplesPerPixel();
ProgressReporter progress(int64_t(spp) * pixelBounds.Area(), "Rendering",
                          Options->quiet);
```

在下文中，当前波次要取的样本范围由 #raw("waveStart") 和 #raw("waveEnd") 给出；#raw("nextWaveSize") 给出下一个波次要取的样本数。

```
<<Declare common variables for rendering image in tiles>>+=
int waveStart = 0, waveEnd = 1, nextWaveSize = 1;
```

有了这些变量之后，渲染便持续进行，直到所有像素都取到了所需数量的样本。

```
<<Render image in waves>>=
while (waveStart < spp) {
    <<Render current wave’s image tiles in parallel>>
    <<Update start and end wave>>
    <<Optionally write current image to disk>>
}
```

#raw("ParallelFor2D()") 函数遍历各个图像块，并发地执行多个循环迭代；它是 B.6 节中介绍的并行相关工具函数的一部分。循环体由一个 C++ lambda 表达式提供。#raw("ParallelFor2D()") 会自动选择图像块的大小，以平衡两个方面的考量：一方面，我们希望图像块的数量显著多于系统中的处理器数量。某些图像块的处理时间很可能比其他块短，因此如果处理器与图像块之间是例如 1:1 的对应关系，那么一些处理器在完成自己的工作后会闲置，而其他处理器仍在处理图像中自己负责的区域。（图 1.17 绘制了渲染示例图像中各图像块所耗时间的分布，说明了这一问题。）另一方面，图像块过多也会损害效率。在并行 #raw("for") 循环中，线程获取更多工作会有少量固定开销，图像块越多，这笔开销需要支付的次数就越多。因此 #raw("ParallelFor2D()") 会综合考虑待处理区域的范围和系统中的处理器数量来选择图像块的大小。

```
<<Render current wave’s image tiles in parallel>>=
ParallelFor2D(pixelBounds, [&](Bounds2i tileBounds) {
    <<Render image tile given by tileBounds>>
});
```

#figure(
  [
#image("/figures/Introduction__pha01f17.svg", width: 269.3pt)
  ],
  caption: [图 1.17：图 1.11 场景中渲染每个图像块所耗时间的直方图。横轴以秒为单位度量时间。注意执行时间的巨大差异，这说明图像的不同部分所需的计算量差别很大。],
  numbering: none,
  gap: 8pt,
)

给定一个待渲染的图像块后，实现首先为当前执行的线程获取 #raw("ScratchBuffer") 和 #raw("Sampler")。如前所述，#raw("ThreadLocal::Get()") 方法负责处理为每个线程分配并返回各自实例的细节。

拿到这些之后，实现使用基于范围的 #raw("for") 循环遍历图像块中的所有像素，该循环使用 #raw("Bounds2") 类提供的迭代器，随后告知 #raw("ProgressReporter") 已完成了多少工作。

```
<<Render image tile given by tileBounds>>=
ScratchBuffer &scratchBuffer = scratchBuffers.Get();
Sampler &sampler = samplers.Get();
for (Point2i pPixel : tileBounds) {
    <<Render samples in pixel pPixel>>
}
progress.Update((waveEnd - waveStart) * tileBounds.Area());
```

给定一个要取一个或多个样本的像素后，通过 #raw("StartPixelSample()") 通知该线程的 #raw("Sampler") 开始为当前像素生成样本，这使它能够设置任何依赖于当前正在处理像素的内部状态。然后由积分器的 #raw("EvaluatePixelSample()") 方法负责计算指定样本的值，之后通过调用 #raw("ScratchBuffer::Reset()") 释放在 #raw("ScratchBuffer") 中可能分配的任何临时内存。

```
<<Render samples in pixel pPixel>>=
for (int sampleIndex = waveStart; sampleIndex < waveEnd; ++sampleIndex) {
    sampler.StartPixelSample(pPixel, sampleIndex);
    EvaluatePixelSample(pPixel, sampleIndex, sampler, scratchBuffer);
    scratchBuffer.Reset();
}
```

在提供了纯虚函数 #raw("Integrator::Render()") 的实现之后，#raw("ImageTileIntegrator") 现在要求其子类实现如下的 #raw("EvaluatePixelSample()") 方法。

```
<<ImageTileIntegrator Public Methods>>+=
virtual void EvaluatePixelSample(Point2i pPixel, int sampleIndex,
    Sampler sampler, ScratchBuffer &scratchBuffer) = 0;
```

在当前波次的并行 #raw("for") 循环完成之后，计算下一个波次要处理的样本索引范围。

```
<<Update start and end wave>>=
waveStart = waveEnd;
waveEnd = std::min(spp, waveEnd + nextWaveSize);
nextWaveSize = std::min(2 * nextWaveSize, 64);
```

如果用户提供了 #raw("–write-partial-images") 命令行选项，则在处理下一波样本之前，会将进行中的图像写入磁盘。我们在此不列出负责这一工作的片段 \<\<Optionally write current image to disk\>\>。

=== 1.3.5 RayIntegrator 的实现

正如 #raw("ImageTileIntegrator") 集中实现了与将图像划分为图块的积分器相关的功能，#raw("RayIntegrator") 则为从相机出发追踪光线路径的积分器提供了常用功能。第 13 章和第 14 章中实现的所有积分器都继承自 #raw("RayIntegrator")。

```
<<RayIntegrator Definition>>=
class RayIntegrator : public ImageTileIntegrator {
  public:
    <<RayIntegrator Public Methods>>
};
```

它的构造函数只是将所提供的对象传递给 #raw("ImageTileIntegrator") 的构造函数。

```
<<RayIntegrator Public Methods>>=
RayIntegrator(Camera camera, Sampler sampler, Primitive aggregate,
              std::vector<Light> lights)
    : ImageTileIntegrator(camera, sampler, aggregate, lights) {}
```

#raw("RayIntegrator") 实现了来自 #raw("ImageTileIntegrator") 的纯虚方法 #raw("EvaluatePixelSample()")。在给定像素处，它使用自己的 #raw("Camera") 和 #raw("Sampler") 生成一条射入场景的光线，然后调用由子类提供的 #raw("Li()") 方法，以确定沿该光线到达图像平面的光量。正如我们将在后续章节中看到的，该方法返回值的单位与光线原点处的入射光谱辐射亮度有关，在公式中通常用符号 $L_(upright(i))$ 表示——该方法也正是因此得名。这个值会被传递给 #raw("Film")，由它记录该光线对图像的贡献。

图 1.18 总结了这种方法中使用的主要类以及它们之间的数据流。

#figure(
  [
#image("/figures/Introduction__pha01f18.svg", width: 335.8pt)
  ],
  caption: [图 1.18：#raw("RayIntegrator::EvaluatePixelSample()") 计算所涉及的类关系。#raw("Sampler") 为要采集的每个图像样本提供采样值。#raw("Camera") 将样本转换为从胶片平面出发的相应光线，而 #raw("Li()") 方法计算沿该光线到达胶片的辐射亮度。样本及其辐射亮度会被传递给 #raw("Film")，由它将二者的贡献存储到图像中。],
  numbering: none,
  gap: 8pt,
)

```
<<RayIntegrator Method Definitions>>=
void RayIntegrator::EvaluatePixelSample(Point2i pPixel, int sampleIndex,
        Sampler sampler, ScratchBuffer &scratchBuffer) {
    <<Sample wavelengths for the ray>>
    <<Initialize CameraSample for current sample>>
    <<Generate camera ray for current sample>>
    <<Trace cameraRay if valid>>
    <<Add camera ray’s contribution to image>>
}
```

每条光线都携带若干个离散波长 $lambda$ 处的辐射亮度（默认情况下为四个）。在计算每个像素的颜色时，#raw("pbrt") 会在不同的像素样本中选择不同的波长，使最终结果能更好地反映所有波长上的正确结果。为了选择这些波长，#raw("Sampler") 首先提供一个采样值 #raw("lu")。该值均匀分布，范围为 $[0 , 1)$。随后，#raw("Film::SampleWavelengths()") 方法将这个样本映射为一组特定波长，同时考虑其关于胶片传感器响应随波长变化的模型。大多数 #raw("Sampler") 实现都会确保：若在一个像素中采集多个样本，这些样本总体上在 $[0 , 1)$ 上分布良好。相应地，它们也就能确保所采样的波长在有效波长范围内分布良好，从而提高图像质量。

```
<<Sample wavelengths for the ray>>=
Float lu = sampler.Get1D();
SampledWavelengths lambda = camera.GetFilm().SampleWavelengths(lu);
```

#raw("CameraSample") 结构记录相机应为胶片上的哪个位置生成光线。这个位置同时受到采样器提供的采样位置以及重建滤波器的影响；该滤波器用于将多个采样值滤波为像素的单个值。#raw("GetCameraSample()") 负责处理这些计算。#raw("CameraSample") 还存储与光线相关联的时间以及一个镜头位置样本，二者分别用于渲染包含运动物体的场景，以及模拟非针孔光圈的相机模型。

```
<<Initialize CameraSample for current sample>>=
Filter filter = camera.GetFilm().GetFilter();
CameraSample cameraSample = GetCameraSample(sampler, pPixel, filter);
```

#raw("Camera") 接口提供了两种生成光线的方法：#raw("GenerateRay()") 返回给定图像采样位置对应的光线；#raw("GenerateRayDifferential()") 返回#emph[光线微分]，其中包含相机为图像平面上沿 $x$ 和 $y$ 两个方向相隔一个像素的样本所生成光线的信息。光线微分可用于改善第 10 章中定义的一些纹理函数的结果，因为它使计算纹理随像素间距变化的快慢成为可能，而这是纹理抗锯齿的关键组成部分。

对于给定的相机，某些 #raw("CameraSample") 值可能并不对应于有效的光线。因此，#raw("pstd::optional") 被用于相机返回的 #raw("CameraRayDifferential")。

```
<<Generate camera ray for current sample>>=
pstd::optional<CameraRayDifferential> cameraRay =
    camera.GenerateRayDifferential(cameraSample, lambda);
```

如果相机光线有效，那么经过一些额外准备后，它会被传递给 #raw("RayIntegrator") 子类对 #raw("Li()") 方法的实现。除了返回沿光线 #raw("L") 的辐射亮度外，子类还负责初始化一个 #raw("VisibleSurface") 类实例；该类记录光线在每个像素处所相交表面（如果有）的几何信息，供诸如 #raw("GBufferFilm") 这类在每个像素中存储的信息不只是颜色的 #raw("Film") 实现使用。

```
<<Trace cameraRay if valid>>=
SampledSpectrum L(0.);
VisibleSurface visibleSurface;
if (cameraRay) {
    <<Scale camera ray differentials based on image sampling rate>>
    <<Evaluate radiance along camera ray>>
    <<Issue warning if unexpected radiance value is returned>>
}
```

在将光线传递给 #raw("Li()") 方法之前，#raw("ScaleDifferentials()") 方法会缩放微分光线，以考虑每个像素采集多个样本时胶片平面上样本之间的实际间距。

```
<<Scale camera ray differentials based on image sampling rate>>=
Float rayDiffScale =
    std::max<Float>(.125f, 1 / std::sqrt((Float)sampler.SamplesPerPixel()));
cameraRay->ray.ScaleDifferentials(rayDiffScale);
```

对于不在每个像素中存储几何信息的 #raw("Film") 实现，可以省去填充 #raw("VisibleSurface") 类的工作。因此，只有在必要时，调用 #raw("Li()") 方法时才会传入指向该类的指针，否则将传入空指针。积分器实现随后应仅在 #raw("VisibleSurface") 非空时初始化它。

#raw("CameraRayDifferential") 还携带一个与光线相关联的权重，用于缩放返回的辐射亮度值。对于简单的相机模型，每条光线的权重都相同；但更准确地模拟透镜系统成像过程的相机模型，可能会生成一些贡献大于其他光线的光线。这样的相机模型可能会模拟到达胶片平面边缘的光少于到达中心的光，这种效应称为#emph[暗角]。

```
<<Evaluate radiance along camera ray>>=
bool initializeVisibleSurface = camera.GetFilm().UsesVisibleSurface();
L = cameraRay->weight *
    Li(cameraRay->ray, lambda, sampler, scratchBuffer,
       initializeVisibleSurface ? &visibleSurface : nullptr);
```

#raw("Li()") 是一个纯虚方法，#raw("RayIntegrator") 的子类必须实现它。它返回给定光线原点处、在指定波长处采样的入射辐射亮度。

```
<<RayIntegrator Public Methods>>+=
virtual SampledSpectrum Li(
    RayDifferential ray, SampledWavelengths &lambda, Sampler sampler,
    ScratchBuffer &scratchBuffer, VisibleSurface *visibleSurface) const = 0;
```

渲染过程中的错误有一个常见副作用，就是会计算出不可能出现的辐射亮度值。例如，除以零会产生等于 IEEE 浮点无穷大或“非数”值的辐射亮度值。渲染器会检查这些情况，并在遇到它们时打印错误消息。这里我们不包含执行此操作的代码片段 \<\<Issue warning if unexpected radiance value is returned\>\>。如果你对其细节感兴趣，请参阅 #raw("cpu/integrator.cpp") 中的实现。

在已知到达光线原点的辐射亮度后，调用 #raw("Film::AddSample()")，根据该样本的加权辐射亮度更新图像中的相应像素。关于采样值如何记录到胶片中的细节，将在第 5.4 节和第 8.8 节中说明。

```
<<Add camera ray’s contribution to image>>=
camera.GetFilm().AddSample(pPixel, L, lambda, &visibleSurface,
                           cameraSample.filterWeight);
```

=== 1.3.6 随机游走积分器

尽管我们花了几页篇幅介绍最终形成 #raw("RayIntegrator") 的积分器基础设施实现，但现在可以在更简单的上下文中着手实现光传输积分算法，而不必从实现一个完整的 #raw("Integrator::Render()") 方法开始。本节将介绍的 #raw("RandomWalkIntegrator") 继承自 #raw("RayIntegrator")，因此多线程、从相机生成初始光线以及将沿该光线的辐射亮度加入图像等细节均已处理妥当。该积分器在更简单的上下文中工作：光线已经给定，它的任务是计算到达光线原点的辐射亮度。

回想一下，在 1.2.7 节中我们提到过，在没有参与介质的情况下，光线所携带的辐射在穿过自由空间时是不会发生变化的。在此积分器的实现中，我们将忽略参与介质存在的可能性，这使我们得以迈出第一步：给定一条光线与场景中几何体的第一个交点，到达光线起点的辐射就等于该交点沿朝向光线起点方向离开的辐射。该出射辐射由光传输方程 (1.1) 给出，尽管想以闭式解的形式对其求值是不可能的。因此需要采用数值方法，#raw("pbrt") 中所用的方法基于蒙特卡洛积分，它使得基于对被积函数的逐点求值来估计积分值成为可能。第 2 章将对蒙特卡洛积分进行介绍，并在全书的使用过程中陆续引入更多的蒙特卡洛技术。

为了计算出射辐射，#raw("RandomWalkIntegrator") 实现了一种简单的蒙特卡洛方法，它基于逐步构建#emph[随机游走]（random walk），即在场景表面上连续随机选取一系列点，以构建从相机出发的携带光线的路径。这种方法实际上是以相反的方向模拟真实世界中的图像形成过程，即从相机而非光源出发。这种反向做法在物理上依然是有效的，因为 #raw("pbrt") 所基于的光的物理模型是时间可逆的。

#figure(
  [

  ],
  caption: [图 1.19：使用 #raw("RandomWalkIntegrator") 渲染的 #emph[Watercolor] 场景视图。由于 #raw("RandomWalkIntegrator") 不能处理完美镜面，桌面上的两个玻璃杯呈现为黑色。此外，即便使用了每像素 8,192 个样本，渲染结果仍然布满高频噪声。（例如，注意远处的墙壁和椅子的底座。）#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

尽管随机游走采样算法的实现总共只有二十多行代码，但它能够模拟复杂的光照和着色效果；图 1.19 展示了使用它渲染的一幅图像。（不过，要达到那样的质量，该图像需要耗费许多个小时的计算。）在本节的剩余部分，我们将略过该积分器实现的一些数学细节，重点放在对这一方法的直观理解上，后续章节会填补这些空白，并以更严格的方式解释这一技术以及更复杂的技术。

```
<<RandomWalkIntegrator Definition>>=
class RandomWalkIntegrator : public RayIntegrator {
  public:
    <<RandomWalkIntegrator Public Methods>>
  private:
    <<RandomWalkIntegrator Private Methods>>
    <<RandomWalkIntegrator Private Members>>
};
```

该积分器以递归方式对随机游走进行求值。因此，其 #raw("Li()") 方法的实现几乎只是通过调用 #raw("LiRandomWalk()") 方法启动递归而已。#raw("Li()") 的大多数参数只是原样传递下去，不过对于这个简单的积分器来说 #raw("VisibleSurface") 会被忽略，同时添加了一个额外的参数用于跟踪递归深度。

```
<<RandomWalkIntegrator Public Methods>>=
SampledSpectrum Li(RayDifferential ray, SampledWavelengths &lambda,
        Sampler sampler, ScratchBuffer &scratchBuffer,
        VisibleSurface *visibleSurface) const {
    return LiRandomWalk(ray, lambda, sampler, scratchBuffer, 0);
}
```

```
<<RandomWalkIntegrator Private Methods>>=
SampledSpectrum LiRandomWalk(RayDifferential ray,
        SampledWavelengths &lambda, Sampler sampler,
        ScratchBuffer &scratchBuffer, int depth) const {
    <<Intersect ray with scene and return if no intersection>>
    <<Get emitted radiance at surface intersection>>
    <<Terminate random walk if maximum depth has been reached>>
    <<Compute BSDF at random walk intersection point>>
    <<Randomly sample direction leaving surface for random walk>>
    <<Evaluate BSDF at surface for sampled direction>>
    <<Recursively trace ray to estimate incident radiance at surface>>
}
```

第一步是找到光线与场景中各形状之间最近的交点。如果没有找到交点，说明光线已经离开了场景。否则，作为 #raw("ShapeIntersection") 结构的一部分返回的一个 #raw("SurfaceInteraction") 会提供关于交点局部几何属性的信息。

```
<<Intersect ray with scene and return if no intersection>>=
pstd::optional<ShapeIntersection> si = Intersect(ray);
if (!si) {
    <<Return emitted light from infinite light sources>>
}
SurfaceInteraction &isect = si->intr;
```

如果没有找到交点，光线沿途仍可能携带着来自某些光源（如 #raw("ImageInfiniteLight")）的辐射，这些光源并没有与之关联的几何体。#raw("Light::Le()") 方法允许这类光源针对给定光线返回其辐射。

```
<<Return emitted light from infinite light sources>>=
SampledSpectrum Le(0.f);
for (Light light : infiniteLights)
    Le += light.Le(ray, lambda);
return Le;
```

如果找到了有效的交点，我们就必须在该交点处对光传输方程进行求值。第一项 $L_(upright(e)) (upright(p) , omega_(upright(o)))$ 是发射辐射，这一项很容易处理：发射是场景规格说明的一部分，通过调用 #raw("SurfaceInteraction::Le()") 方法即可获得发射辐射，该方法接受所关注的出射方向作为参数。这里，我们关注的是沿光线反方向发射的辐射。如果物体不发光，该方法会返回一个值为零的光谱分布。

```
<<Get emitted radiance at surface intersection>>=
Vector3f wo = -ray.d;
SampledSpectrum Le = isect.Le(wo, lambda);
```

对光传输方程第二项的求值需要在交点 $upright(p)$ 周围的方向球面上计算一个积分。运用蒙特卡洛积分的原理可以证明：如果以相等的概率在所有可能方向上选取方向 $omega'$，那么积分的估计值可以计算为 BSDF $f$（描述 $upright(p)$ 处材质的光散射属性）、入射光照 $L_(upright(i))$ 以及一个余弦因子的加权乘积：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(cal(S)^(2)) f (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) ≈ frac(f (upright(p) , omega_(upright(o)) , omega') L_(upright(i)) (upright(p) , omega') abs(cos theta'), 1 / 4 pi) . $, text(size: 8.5pt)[( 1.2 )])

换言之，给定一个随机方向 $omega'$，估计积分值需要对该方向上的被积函数各项进行求值，然后再乘以因子 $4 pi$ 进行缩放。（这一因子在 A.5.2 节中推导得出，与单位球面的表面积有关。）由于只考虑了单个方向，蒙特卡洛估计值与积分真实值相比几乎总是存在误差。不过可以证明，像这样的估计在#emph[期望意义上]是正确的：通俗地讲，即它们平均而言会给出正确的结果。对多个相互独立的估计取平均通常可以减小这一误差——这正是每像素采集多个样本这一做法的由来。

估计中的 BSDF 和余弦因子很容易求值，于是只剩下 $L_(upright(i))$，即入射辐射，是未知的。然而，请注意，我们发现自己又回到了最初调用 #raw("LiRandomWalk()") 时所处的起点：我们有一条光线，希望求出其起点处的入射辐射——对 #raw("LiRandomWalk()") 的递归调用将给出答案。

在计算积分的估计值之前，我们必须考虑终止递归。#raw("RandomWalkIntegrator") 会在预设的最大深度 #raw("maxDepth") 处停止。如果没有这一终止条件，算法可能永远无法终止（例如，设想一个满是镜子的走廊场景）。这个成员变量在构造函数中根据场景描述文件中可设置的一个参数进行初始化。

```
<<RandomWalkIntegrator Private Members>>=
int maxDepth;
```

```
<<Terminate random walk if maximum depth has been reached>>=
if (depth == maxDepth)
    return Le;
```

如果随机游走尚未终止，则会调用 #raw("SurfaceInteraction::GetBSDF()") 方法来求交点处的 BSDF。它会先对纹理函数求值以确定表面属性，然后初始化 BSDF 的表示。它通常需要为构成 BSDF 表示的对象分配内存；由于这些内存只需在处理当前光线时保持有效，因此会向其传入 #raw("ScratchBuffer") 供其进行分配。

```
<<Compute BSDF at random walk intersection point>>=
BSDF bsdf = isect.GetBSDF(ray, lambda, camera, scratchBuffer, sampler);
```

接下来，我们需要采样一个随机方向 $omega'$，以计算式 (1.2) 中的估计值。函数 #raw("SampleUniformSphere()") 在给定 \[0,1) 区间 $[0 , 1)$ 内的两个均匀值的情况下，返回单位球面上均匀分布的一个方向，这里的两个均匀值由采样器提供。

```
<<Randomly sample direction leaving surface for random walk>>=
Point2f u = sampler.Get2D();
Vector3f wp = SampleUniformSphere(u);
```

现在，除了入射辐射亮度之外，蒙特卡洛估计中的所有因子都可以很容易地计算出来。#raw("BSDF") 类提供了一个 #raw("f()") 方法，用于计算给定方向对下的 BSDF；与表面法线夹角的余弦则可用 #raw("AbsDot()") 函数计算，该函数返回两个向量点积的绝对值。如果两个向量都已归一化——这里二者确实如此——那么该值就等于二者夹角余弦的绝对值（见第 3.3.2 节）。

对于给定的方向，BSDF 的值可能为零，因此 #raw("fcos") 的值也可能为零。例如，如果表面不透射，而两个方向位于表面的两侧，那么 BSDF 就为零。#footnote[如果 BSDF 只进行反射，那么检查这一点并只在与光线位于表面同一侧的方向上采样是很容易的，但对于这个简单的积分器，我们不必为此费心。] 在这种情况下，没有理由继续随机游走，因为后续点不会对结果产生任何贡献。

```
<<Evaluate BSDF at surface for sampled direction>>=
SampledSpectrum fcos = bsdf.f(wo, wp) * AbsDot(wp, isect.shading.n);
if (!fcos)
    return Le;
```

剩下的任务是计算沿采样方向 $omega'$ 离开表面的新光线。这项工作由 #raw("SpawnRay()") 方法完成，它返回一条从交点沿给定方向出发的光线，并确保光线与表面之间留有足够的偏移，从而不会因舍入误差而错误地再次与该表面相交。得到这条光线后，就可以递归调用 #raw("LiRandomWalk()") 来估计入射辐射亮度，从而完成对式 (1.2) 的估计。

```
<<Recursively trace ray to estimate incident radiance at surface>>=
ray = isect.SpawnRay(wp);
return Le  + fcos * LiRandomWalk(ray, lambda, sampler, scratchBuffer,
                                 depth + 1) / (1 / (4 * Pi));
```

这种简单方法有许多缺陷。例如，如果发光表面很小，大多数光线路径都找不到任何光源，因此需要追踪大量光线才能形成准确的图像。在点光源这一极限情况下，图像将是全黑的，因为与这种光源相交的概率为零。对于将光集中散射到一组方向上的 BSDF 模型，也存在类似问题。在理想镜面将入射光沿单一方向散射的极限情况下，#raw("RandomWalkIntegrator") 永远无法随机采样到该方向。

通过更巧妙地运用蒙特卡洛积分技术，可以解决这些问题以及其他问题。在后续章节中，我们将介绍一系列改进，从而得到准确得多的结果。第 13 章至第 15 章定义的积分器正是这些发展的 culmination。它们仍然建立在 #raw("RandomWalkIntegrator") 所使用的相同基本思想之上，但效率和稳健性都高得多。图 1.20 将 #raw("RandomWalkIntegrator") 与一种改进后的积分器进行了比较，展示了可能达到的改进幅度。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Introduction__watercolor-randomwalk.jpg", width: 100%)), align(center, text(size: 8pt)[(a) RandomWalkIntegrator])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Introduction__watercolor-path.jpg", width: 100%)), align(center, text(size: 8pt)[(b) PathIntegrator])),
)
  ],
  caption: [图 1.20：#emph[水彩]场景渲染，每像素使用 32 个样本。(a) 使用 #raw("RandomWalkIntegrator") 渲染。(b) 使用 #raw("PathIntegrator") 渲染，它采用相同的基本思路，但使用了更复杂的蒙特卡洛技术。在工作量大致相同的情况下，#raw("PathIntegrator") 得到的图像明显更好，均方误差降低了 $54.5 ×$。],
  numbering: none,
  gap: 8pt,
)

== 1.4 如何阅读本书

我们编写本书时，假定读者会大致按从前到后的顺序阅读。我们尽量减少对尚未介绍的概念和接口的前向引用，但在书中任何位置，我们都假定读者已经熟悉此前的内容。有些章节会深入讨论高级主题，部分读者可能希望略过，尤其是在初次阅读时；每个高级章节的标题都带有一个星号。

由于系统采用模块化设计，主要要求是读者熟悉 #raw("Point3f")、#raw("Ray") 和 #raw("SampledSpectrum") 等底层类；熟悉表 1.1 中列出的抽象基类所定义的接口；并了解最终会调用积分器 #raw("RayIntegrator::Li()") 方法的渲染循环。例如，掌握这些知识后，如果读者不关心基于透视投影矩阵的相机模型究竟如何将 #raw("CameraSample")s 映射为光线，就可以跳过该相机的实现，只需记住 #raw("Camera::GenerateRayDifferential()") 方法会以某种方式把 #raw("CameraSample") 转换为 #raw("RayDifferential")。

本书余下内容分为四个主要部分，每部分包含若干章。首先，第 2 章至第 4 章介绍系统的基础。第 2 章简要介绍蒙特卡洛积分背后的关键思想，第 3 章随后描述 #raw("Point3f")、#raw("Ray") 和 #raw("Bounds3f") 等广泛使用的几何类。第 4 章介绍测量光所用的物理单位，以及 #raw("pbrt") 用于表示光谱分布的 #raw("SampledSpectrum") 类。该章还讨论颜色，即人对光谱的感知；这种感知会影响渲染器接收输入和生成输出的方式。

本书第二部分讨论成像以及场景几何的表示方式。第 5 章定义 #raw("Camera") 接口和几种不同的相机实现，随后讨论将到达胶片的光谱辐射亮度转换为图像的整个过程。第 6 章介绍 #raw("Shape") 接口，并给出若干形状的实现，包括演示如何对它们执行光线求交测试。第 7 章描述加速结构的实现，这些结构通过跳过光线必然不会相交的图元测试来提高光线追踪的效率。最后，第 8 章的主题是 #raw("Sampler") 类，它们在图像平面上放置样本，并为蒙特卡洛积分提供随机样本。

本书第三部分讨论光，以及光如何从表面和参与介质中散射。第 9 章包含一组类，用于定义多种类型的表面反射。第 10 章描述的材质利用这些反射函数实现多种不同的表面类型，例如塑料、玻璃和金属。材质属性（颜色、粗糙度等）的空间变化由纹理建模，纹理也将在第 10 章中介绍。第 11 章引入描述光在参与介质中如何散射和吸收的抽象，第 12 章随后描述光源接口以及多种光源实现。

最后一部分将本书其余内容中的所有思想结合起来，实现若干有趣的光传输算法。第 13 章和第 14 章中的积分器展示了蒙特卡洛积分的多种不同应用，用以计算比 #raw("RandomWalkIntegrator") 更准确的光传输方程近似。第 15 章随后描述一个在 GPU 上运行的高性能积分器的实现，它基于与 CPU 积分器实现相同的全部类。

本书最后一章（第 16 章）对系统设计决策进行了简要回顾与讨论，并给出了一些比各章习题更具挑战性的项目建议。附录提供了更多的蒙特卡洛采样算法，介绍了各种实用工具函数，并详细说明了在解析输入文件时场景描述是如何构建的。

=== 1.4.1 习题

每章末尾都附有与该章内容相关的习题。每道习题按难度分为三个等级：

- 只需一两个小时即可完成的习题

- 适合作为课程作业的阅读和/或实现任务，大约需要 10 到 20 小时的工作量

- 适合作为课程期末项目的建议，可能需要 40 小时或更长时间才能完成



=== 1.4.2 查看图像

书中多处插图对比了使用不同算法渲染同一场景的结果。与本书前几版一样，我们已尽力确保这些差异在印刷页面上清晰可辨，但即使高质量的印刷也无法与现代显示技术相媲美，尤其是在高动态范围显示器日益普及的今天。

因此，我们把插图中使用的所有渲染图像都放到了网上。例如，本章第一幅图（图 1.1）可通过网址 pbr-book.org/4ed/fig/1.1 访问，其余图像均遵循相同的命名规则。

=== 1.4.3 在线版

自 2023 年 11 月 1 日起，本书的完整内容将在 pbr-book.org/4ed 上免费在线提供。（本书上一版已可在该网站查阅。）

由于篇幅限制，在线版包含了一些印刷版未能收录的内容。这些内容都是对本书正文的补充。例如，其中包括一个额外相机模型的实现、一个 kd-tree 加速结构，以及关于双向光传输算法的完整一章。（这些补充材料几乎全部来自本书的上一版。）

== 1.5 使用与理解代码

#raw("pbrt") 的源代码可从 pbr-book.org 下载。该网站还提供了额外的文档、用 #raw("pbrt") 渲染的图像、示例场景、勘误表以及缺陷报告系统的链接。我们鼓励你访问该网站并订阅 #raw("pbrt") 邮件列表。

#raw("pbrt") 使用 C++ 编写，但我们尽量限制了生僻语言特性的使用，以便非 C++ 专家也能读懂。贴近核心语言特性也有助于系统的可移植性。只要适用，我们就会使用 C++ 丰富的标准库，但不会在正文中讨论标准库函数调用的语义。我们期望读者在需要时自行查阅标准库文档。

书中偶尔会省略 #raw("pbrt") 源代码的简短片段。例如，当需要处理多种情况且代码几乎完全相同时，我们只给出其中一种情况，并注明其余情况的代码已从正文中省略。类的默认构造函数通常不予展示，正文中也不包含诸如每个源文件开头的各种 #raw("#include") 指令之类的细节。所有省略的代码都可以在 #raw("pbrt") 源代码发行版中找到。

=== 1.5.1 源代码组织结构

用于构建 #raw("pbrt") 的源代码位于 #raw("pbrt") 发行版的 #raw("src") 目录下。该目录中包含 #raw("src/ext")（存放 #raw("pbrt") 所使用的各种第三方库的源代码）和 #raw("src/pbrt")（存放 #raw("pbrt") 的源代码）。本书不会讨论第三方库的实现。

#raw("src/pbrt") 目录中的源文件主要是各种接口类型的实现。例如，#raw("shapes.h") 和 #raw("shapes.cpp") 实现了 #raw("Shape") 接口，#raw("materials.h") 和 #raw("materials.cpp") 是各种材质，等等。该目录还包含解析 #raw("pbrt") 场景描述文件的源代码。

#raw("src/pbrt") 目录下的 #raw("pbrt.h") 头文件是系统中所有其他源文件最先包含的文件。它包含少量宏和广泛使用的前向声明，不过为了提高编译效率，我们尽量保持其简短，并尽量减少它所包含的其他头文件数量。

#raw("src/pbrt") 目录下还有若干子目录，它们的作用如下：

- #raw("base")：定义表 1.1 所列 12 种公共接口类型中接口的头文件（#raw("Primitive") 和 #raw("Integrator") 仅支持 CPU，因此定义在 #raw("cpu") 目录的文件中）。

- #raw("cmd")：包含为 #raw("pbrt") 构建的可执行文件的 #raw("main()") 函数的源文件。（除 #raw("pbrt") 可执行文件外，还包括执行各种图像处理操作的 #raw("imgtool")，以及包含单元测试的 #raw("pbrt_test")。）

- #raw("cpu")：CPU 专用代码，包括 #raw("Integrator") 的实现。

- #raw("gpu")：GPU 专用源代码，包括在 GPU 上分配内存和启动计算任务的函数。

- #raw("util")：较低层次的工具代码，其中大部分与渲染无关。

- #raw("wavefront")：#raw("WavefrontPathIntegrator") 的实现，该积分器在第 15 章介绍，可同时运行于 CPU 和 GPU。



=== 1.5.2 命名约定

函数和类通常采用驼峰命名法（Camel case），即每个单词首字母大写，单词之间不加分隔符。一个例外是容器类的某些方法：当它们与 C++ 标准库功能对应时，会遵循标准库的命名约定（例如迭代器的 #raw("size()")、#raw("begin()") 和 #raw("end()")）。变量同样采用驼峰命名法，但首字母小写，少数全局变量除外。

我们还尽量让命名与数学记号保持一致：例如，用 #raw("p") 这样的变量表示点 $upright(p)$，用 #raw("w") 表示方向 $omega$。我们偶尔会在变量末尾加上 #raw("p") 来表示带撇号的符号：用 #raw("wp") 表示 $omega'$。下划线用于表示公式中的下标：例如用 #raw("theta_o") 表示 $theta_(upright(o))$。

不过，我们对下划线的使用并不完全一致。较短的变量名常常省略下划线——我们用 #raw("wi") 表示 $omega_(upright(i))$，前面也已经见过用 #raw("Li") 表示 $L_(upright(i))$ 的用法。此外，我们偶尔也用下划线将一个单词与小写的数学符号分开。例如，对于采样函数 $f$ 的方法，我们用 #raw("Sample_f") 而不是 #raw("Samplef")（后者可读性较差），也不用 #raw("SampleF")（后者会掩盖与函数 $f$ 的联系——“函数 $F$ 是在哪里定义的？”）。

=== 1.5.3 指针还是引用？

C++ 提供了两种不同的机制，用于按引用将对象传递给函数或方法：指针和引用。如果函数参数并非用作输出变量，那么这两种机制都可以避免在栈上传递整个结构的开销。#raw("pbrt") 中的惯例是：当参数将被函数或方法完全改变时使用指针；当参数的部分内部状态将被改变，但不会被完全重新初始化时使用引用；当参数完全不会被改变时使用 #raw("const") 引用。这条规则的一个重要例外是，如果我们希望能够传入 #raw("nullptr") 来表示某个参数不可用或不应被使用，那么始终使用指针。

=== 1.5.4 抽象与效率

设计软件系统的接口时，一个主要的矛盾在于如何在抽象与效率之间作出合理的权衡。例如，许多程序员严格地将所有类中的所有数据都设为 #raw("private")，并提供方法来获取或修改这些数据项的值。对于简单的类（例如 #raw("Vector3f")），我们认为这种做法不必要地隐藏了实现的一项基本属性——该类包含三个浮点坐标——而我们有理由预期这一点永远不会改变。当然，完全不进行信息隐藏并暴露所有类的全部内部细节，会导致代码维护噩梦；但我们认为，在整个系统中审慎地暴露基本设计决策并无不妥。例如，#raw("Ray") 由一个点、一个向量、一个时间以及它所在的介质来表示，这一决策无需隐藏在抽象层之后。暴露这类细节后，其他地方的代码会更简短，也更容易理解。

在编写软件系统并作出这类权衡时，需要牢记的一点是系统最终的预期规模。#raw("pbrt") 大约有 70,000 行代码，而且永远不会增长到一百万行代码；系统所采用的信息隐藏程度应当反映这一事实。为了适应复杂程度高得多的系统而设计接口，只会浪费程序员的时间，而且很可能还会造成运行时效率低下。

=== 1.5.5 pstd

我们在 #raw("pstd") 命名空间中重新实现了 C++ 标准库的一个子集；为了能够在 CPU 和 GPU 上交替使用这些部分，这是必要的。就阅读 #raw("pbrt") 的源代码而言，#raw("pstd") 中的任何内容都提供与 #raw("std") 中对应实体相同的功能、类型和方法。因此，本书正文不会介绍 #raw("pstd") 的用法。

=== 1.5.6 分配器

在 #raw("pbrt") 中，表示场景的对象所需的几乎所有动态内存分配，都是通过对象创建方法所接收的某个 #raw("Allocator") 实例完成的。在 #raw("pbrt") 中，#raw("Allocator") 是 C++ 标准库中 #raw("pmr::polymorphic_allocator") 类型的简写。它定义在 #raw("pbrt.h") 中，因此所有其他源文件都可以使用它。

```
<<Define Allocator>>=
using Allocator = pstd::pmr::polymorphic_allocator<std::byte>;
```

#raw("std::pmr::polymorphic_allocator") 的实现提供了几个用于分配和释放对象的方法。以下三个方法在 #raw("pbrt") 中得到了广泛使用：#footnote[由于 #raw("pmr::polymorphic_allocator") 是 C++ 中近期才加入、尚未得到广泛使用的一项特性，但它在 #raw("pbrt") 中被广泛使用，因此我们打破惯例，在本书正文中介绍这项标准库功能。]

```
void *allocate_bytes(size_t nbytes, size_t alignment);
template <class T> T *allocate_object(size_t n = 1);
template <class T, class... Args> T *new_object(Args &&... args);
```

第一个方法 #raw("allocate_bytes()") 分配指定字节数的内存。接下来的 #raw("allocate_object()") 分配一个数组，其中包含指定类型 #raw("T") 的 #raw("n") 个对象，并使用默认构造函数初始化每个对象。最后一个方法 #raw("new_object()") 分配一个类型为 #raw("T") 的对象，并使用所提供的参数调用其构造函数。对于每种分配方式，都有相应的释放方法：#raw("deallocate_bytes()")、#raw("deallocate_object()") 和 #raw("delete_object()")。

将分配器与 C++ 标准库中的数据结构结合使用时，一个棘手的细节是，容器的分配器在其构造函数运行完毕后便固定下来。因此，如果将一个容器赋值给另一个容器，即使目标容器存储的所有值都会被更新，其分配器仍保持不变。（即使使用 C++ 的移动语义也是如此。）因此，在 #raw("pbrt") 中，对象的构造函数通常会在成员初始化列表中为它们所包含的容器传递分配器，即使这些容器此时尚未准备好设置其中存储的值。

使用显式内存分配器，而不是直接调用 #raw("new") 和 #raw("delete")，有几个优点。它不仅便于跟踪已分配内存的总量等操作，还便于替换成针对大量小规模分配进行优化的分配器，这在第 7 章构建加速结构时很有用。以这种方式使用分配器，还便于在使用 GPU 渲染时将场景对象存储在 GPU 可见的内存中。

=== 1.5.7 动态分派

如第 1.3 节所述，在 #raw("pbrt") 中，通常不会使用虚函数对多态类型进行动态分派（主要的例外是 #raw("Integrator")）。取而代之的是使用 #raw("TaggedPointer") 类来表示指向某一组指定类型之一的指针；它包含用于运行时类型识别并进而实现动态分派的机制。（其实现见附录 B.4.4。）采用它的原因有两个。

首先，在 C++ 中，继承自抽象基类的对象实例包含一个隐藏的虚函数表指针，用于解析虚函数调用。在大多数现代系统上，这个指针占用 8 字节内存。8 字节看似不多，但我们发现，在使用早期版本的 #raw("pbrt") 渲染复杂场景时，仅形状和图元的虚函数指针就会占用相当多的内存。使用 #raw("TaggedPointer") 类时，类型信息不会带来额外的存储开销。

虚函数表的另一个问题是，它们存储的是指向可执行代码的函数指针。当然，这正是虚函数表应有的作用，但这一特性意味着，一个虚函数表可以有效地支持来自 CPU 或 GPU 的方法调用，却无法同时支持来自两者的调用，因为面向不同处理器的可执行代码存储在不同的内存位置。然而，在使用 GPU 进行渲染时，能够从两种处理器调用方法是非常有用的。

对于所有只是调用多态对象方法的代码，使用 #raw("pbrt") 的 #raw("TaggedPointer") 代替虚函数不会造成任何差别，唯一的区别是方法调用使用 #raw(".") 运算符，就像对 C++ 引用所使用的那样。第 4.5.1 节介绍了 #raw("Spectrum")，这是本书中第一个基于 #raw("TaggedPointer") 的类；该节更详细地说明了 #raw("pbrt") 的动态分派方案是如何实现的。

=== 1.5.8 代码优化

我们力求通过精心选择算法而非局部微优化来使 #raw("pbrt") 高效，这样系统会更容易理解。不过，效率是渲染不可分割的一部分，因此我们会在全书各处讨论性能问题。

无论是 CPU 还是 GPU，处理性能的增长速度都持续快于从主内存向处理器加载数据的速度。这意味着等待从内存中取值可能成为主要的性能瓶颈。我们讨论的最重要的优化都与减少不必要的内存访问，以及以能带来连贯访问模式的方式组织算法和数据结构有关；关注这些问题对程序执行速度的提升，远比减少执行的指令总数更为显著。

=== 1.5.9 调试与日志

调试渲染器可能颇具挑战性，尤其是当结果大多数时候正确但并非总是正确时。#raw("pbrt") 提供了许多便于调试的设施。

其中最重要的是一套单元测试。我们发现单元测试在 #raw("pbrt") 的开发过程中极其宝贵，因为它能让人确信被测试的功能很可能是正确的。有了这种保证，在调试时就不必再纠结诸如“我能确定这里使用的哈希表本身不是我 bug 的来源吗？”之类的问题。反过来说，一个失败的单元测试几乎总是比渲染器生成的错误图像更容易调试；在我们调试 #raw("pbrt") 的过程中，许多测试都是随之逐步添加的。文件 #raw("code.cpp") 的单元测试位于 #raw("code_tests.cpp") 中。所有单元测试通过调用 #raw("pbrt_test") 可执行文件来执行，并且可以通过命令行选项选择特定的测试。

#raw("pbrt") 代码库中遍布着许多断言，其中大部分未包含在本书正文中。这些断言检查那些绝不应为真的条件，一旦在运行时发现为真，就会报错并立即退出。（#raw("pbrt") 中所用断言宏的定义见 B.3.6 节。）断言失败会为错误的来源提供第一条线索；与单元测试一样，断言有助于聚焦调试工作，至少提供了一个起点。#raw("pbrt") 中一些计算开销较大的断言仅在调试构建中启用；如果渲染器崩溃或产生错误输出，值得尝试运行调试构建，看看是否有一条额外的断言失败并给出线索。

我们还努力使 #raw("pbrt") 在给定像素样本处的执行具有确定性。调试渲染器的一个难题是那种只在渲染计算进行数分钟或数小时后才发生的崩溃。有了确定性执行，就可以在单个像素样本处重新开始渲染，从而更快地回到崩溃点。此外，崩溃时 #raw("pbrt") 会打印诸如“Rendering failed at pixel (16, 27) sample 821. Debug with --debugstart 16,27,821”之类的消息。“debugstart”之后打印的值取决于所使用的积分器，但足以在接近崩溃点处重新开始其计算。

最后，在调试过程中打印数据结构中存储的值往往很有用。我们为 #raw("pbrt") 的几乎所有类都实现了 #raw("ToString()") 方法。它们返回对象的 #raw("std::string") 表示，以便在程序执行期间轻松打印其完整的对象状态。此外，当格式化字符串中出现 #raw("%s") 说明符时，#raw("pbrt") 自定义的 #raw("Printf()") 和 #raw("StringPrintf()") 函数（B.3.3 节）会自动使用对象的 #raw("ToString()") 方法返回的字符串。

=== 1.5.10 并行性与线程安全

在 #raw("pbrt") 中（大多数光线追踪器也是如此），渲染时绝大部分数据都是只读的（例如场景描述和纹理图像）。场景文件的大部分解析以及场景在内存中的表示的创建都是由单一线程完成的，因此在该执行阶段几乎没有同步问题。#footnote[例外情况包括：我们会尝试并行加载图像贴图和二进制几何文件、对纹理图像执行的一些图像重采样，以及 #raw("BVHAggregate") 某一变体的构建，不过所有这些都非常局部化。] 在渲染期间，多个线程对所有只读数据的并发读取访问在 CPU 和 GPU 上都能正常工作；我们只需关心内存中的数据被修改的情况。

一般而言，系统中的底层类和结构不是线程安全的。例如，#raw("Point3f") 类存储三个 #raw("float") 值来表示三维空间中的一个点，多个线程同时调用修改它的方法是不安全的。（当然，多个线程可以同时将 #raw("Point3f") 用作只读数据。）使 #raw("Point3f") 线程安全所带来的运行时开销会对性能产生实质性影响，而收益却微乎其微。

#raw("Vector3f")、#raw("Normal3f")、#raw("SampledSpectrum")、#raw("Transform")、#raw("Quaternion") 和 #raw("SurfaceInteraction") 等类也是如此。这些类通常要么在场景构建时创建，然后作为只读数据使用，要么在渲染期间在栈上分配，且仅由单个线程使用。

工具类 #raw("ScratchBuffer")（用于高性能临时内存分配）和 #raw("RNG")（伪随机数生成）同样不允许多线程安全使用；这些类存储的状态在其方法被调用时会被修改，而用互斥锁保护其状态修改的开销相对于它们执行的计算量来说过于高昂。因此，在前面诸如 #raw("ImageTileIntegrator::Render()") 方法之类的代码中，#raw("pbrt") 会在栈上为每个线程分配这些类的实例。

除了两个例外，表 1.1 中列出的基类型的实现都可以安全地供多个线程同时使用。只要稍加注意，实现这些基类的新实例时通常可以很直接地做到其方法不修改任何共享状态。

第一个例外是 #raw("Light") 的 #raw("Preprocess()") 方法实现。这些方法由系统在场景构建期间调用，其实现通常会修改对象中的共享状态。因此，允许实现者假定只有一个线程会调用这些方法是很有帮助的。（这与另一个考虑是两回事：这些方法的计算密集型实现可能会使用 #raw("ParallelFor()") 来并行化其计算。）

第二个例外是 #raw("Sampler") 类的实现；它们的方法同样不被要求是线程安全的。这是另一个如果提出该要求就会带来过高性能和可扩展性影响的例子；多个线程同时尝试从单个 #raw("Sampler") 获取样本会限制系统的整体性能。因此，如 1.3.4 节所述，使用 #raw("Sampler::Clone()") 为每个渲染线程创建一个唯一的 #raw("Sampler")。

#raw("pbrt") 中的所有独立函数都是线程安全的（前提是多个线程不会向这些函数传入指向同一数据的指针）。

=== 1.5.11 扩展系统

我们编写本书并构建 #raw("pbrt") 系统的一个目标，是让开发者和研究人员能够更轻松地尝试渲染领域的新想法（或旧想法！）。计算机图形学的一大乐趣，就是编写新软件来生成一幅新图像；即使只对系统做些小改动，试验起来也很有趣。本书各处的练习提出了许多可对系统进行的修改，小到细微调整，大到开放式的大型研究项目。附录 C 的 C.4 节进一步介绍了如何为表 1.1 中列出的接口添加新实现。

=== 1.5.12 缺陷

尽管我们通过大量测试竭尽全力确保 #raw("pbrt") 正确无误，但其中仍不可避免地存在一些缺陷。

如果你认为自己在系统中发现了一个缺陷，请按以下步骤操作：

+ 使用未经修改的最新版本 #raw("pbrt") 复现该缺陷。

+ 查看 pbrt.org 上的在线讨论论坛和缺陷跟踪系统。你遇到的问题可能是已知缺陷，也可能源于对某项常见功能的误解。

+ 尽量找出能够演示该缺陷的最简单测试用例。许多缺陷只需几行场景描述文件就能复现，而使用简单场景进行调试要比使用复杂场景容易得多。

+ 通过我们的在线缺陷跟踪系统提交一份详细的缺陷报告。请务必附上能够演示该缺陷的场景文件，并详细说明你为什么认为 #raw("pbrt") 在该场景中的行为不正确。如果你能提供修复该缺陷的补丁，那就更好了！



我们会定期在 #raw("pbrt") 源代码仓库中发布缺陷修复和小型改进。（请注意，我们通常会先让缺陷报告累积几个月，然后再集中处理；不要把这看作我们不重视这些报告的迹象！）不过，我们不会对 #raw("pbrt") 源代码做重大修改，以免它与本书所介绍的系统产生偏离。

== 1.6 基于物理的渲染简史

在 20 世纪 70 年代计算机图形学发展的早期，最重要的问题是可见性算法和几何表示等基础问题。当时，1 MB 内存还是罕见而昂贵的奢侈品，而一台每秒能执行一百万次浮点运算的计算机要花费数十万美元，因此计算机图形学所能处理的复杂程度也相应受到限制，任何试图为渲染而精确模拟物理的方法都不可行。

随着计算机性能增强、价格降低，人们开始考虑计算量更大的渲染方法，这也使基于物理的方法变得切实可行。#emph[Blinn 定律]简洁地解释了这一发展过程：“随着技术进步，渲染时间保持不变。”

Jim Blinn 的这句简单陈述揭示了一个重要约束：给定必须渲染的图像数量——无论是为一篇研究论文渲染寥寥几幅，还是为一部故事片渲染十多幅——每幅图像能够占用的处理时间都是有限的。可用的计算资源是一定的，而渲染又必须在一定时间内完成，因此每幅图像所能投入的计算量必然存在上限。

Blinn 定律还表达了这样一种观察：人们希望渲染出的图像与他们实际能够渲染出的图像之间始终存在差距。随着计算机速度不断提升，内容创作者并没有以更快的速度渲染与过去相同的场景，而是持续利用增强的计算能力，配合更复杂的渲染算法来渲染更复杂的场景。渲染会不断消耗所有可用的计算能力。

=== 1.6.1 研究

20 世纪 80 年代，图形学研究者开始认真考虑基于物理的渲染方法。Whitted 的论文（1980）提出使用光线追踪计算全局光照效果，为精确模拟场景中的光分布打开了大门。他的方法所渲染出的图像与此前的图像明显不同，激发了人们对这一方法的浓厚兴趣。

基于物理的渲染在早期的另一项重要进展，是 Cook 和 Torrance 的反射模型（1981、1982），它将微表面反射模型引入了图形学领域。除其他贡献外，他们还证明了精确建模微表面反射能够准确渲染金属表面；而早期方法无法很好地表现金属。

不久之后，Goral 等人（1984）将热传输领域的文献与渲染联系起来，展示了如何利用基于物理的光传输近似来纳入全局漫反射光照效果。该方法基于有限元技术，场景中各表面区域之间会相互交换能量。由于与一种相关的物理单位有关，这种方法后来被称为“辐射度”。随后，Cohen 和 Greenberg（1985）以及 Nishita 和 Nakamae（1985）的工作又带来了重要改进。基于物理的方法再次生成了以往渲染图像中从未出现过的光照效果，促使许多研究者投身于这一领域的改进工作。

虽然辐射度方法建立在物理单位和能量守恒的基础上，但人们逐渐认识到，它无法发展成实用的渲染算法：其渐近计算复杂度是难以处理的 $O (n^(2))$，而且为了获得良好结果，必须沿阴影边界对几何模型重新进行细分；研究者很难为此开发出稳健而高效的细分算法。因此，辐射度在实际应用中的采用范围有限。

在辐射度方法盛行的那些年里，有一小批研究者致力于基于光线追踪和蒙特卡洛积分的物理渲染方法。当时，许多人对他们的工作持怀疑态度；蒙特卡洛积分误差造成的明显图像噪声似乎无法避免，而基于辐射度的方法至少在相对简单的场景中能很快给出赏心悦目的结果。

1984 年，Cook、Porter 和 Carpenter 提出了分布式光线追踪，将 Whitted 的算法推广到可计算相机产生的运动模糊和散焦模糊、光滑表面产生的模糊反射，以及面光源提供的照明（Cook 等人，1984），从而证明光线追踪能够生成一系列重要的柔和光照效果。

不久之后，Kajiya（1986）提出了路径追踪；他对渲染问题（光传输积分方程）给出了严格的表述，并展示了如何应用蒙特卡洛积分来求解。这项工作需要巨大的计算量：用路径追踪渲染一幅包含两个球体的 $256 × 256$ 像素图像，在一台 IBM 4341 计算机上需要 7 小时的计算，而该计算机首次发布时的价格约为 28 万美元（Farmer 1981）。Kajiya 还与 von Herzen 一起将体渲染方程引入图形学（Kajiya and von Herzen 1984）；该方程描述了光在参与介质中的散射。

Cook 等人和 Kajiya 的工作再次带来了前所未见的图像，展示了基于物理的方法的价值。在随后的几年里，Arvo 和 Kirk（1990）以及 Kirk 和 Arvo（1991）的论文描述了蒙特卡洛方法在真实感图像合成方面的重要工作。Shirley 的博士论文（1990）以及 Shirley 等人（1996）的后续工作，是基于蒙特卡洛方法研究的重要贡献。Hall 的著作《#emph[Illumination and Color in Computer Generated Imagery]》（1989）是最早以基于物理的框架来阐述渲染的书籍之一，而 Andrew Glassner 的《#emph[Principles of Digital Image Synthesis]》则奠定了该领域的基础（1995）。Ward 的 #emph[Radiance] 渲染系统是一个早期的开源基于物理的渲染系统，专注于照明设计（Ward 1994）；Slusallek 的 #emph[Vision] 渲染器则旨在弥合基于物理的方法与当时广泛使用但并非基于物理的 #emph[RenderMan] 接口之间的差距（Slusallek 1996）。

在 Torrance 和 Cook 的工作之后，康奈尔大学计算机图形学项目的大量研究都聚焦于基于物理的方法。Greenberg 等人（1997）总结了这项工作的动机，他们有力地论证了基于真实世界物体材质属性的测量以及对人类视觉系统的深入理解来实现物理精确渲染的必要性。

基于物理的渲染向前迈出的关键一步是 Veach 的工作，其博士论文（Veach 1997）对此进行了详细阐述。Veach 推进了蒙特卡洛渲染的关键理论基础，同时开发了多重重要性采样、双向路径追踪和 Metropolis 光传输等新算法，大幅提升了渲染效率。以 Blinn 定律为指导，我们相信这些效率上的显著提升对于这些方法的实际应用至关重要。

大约在同一时期，随着计算机变得更快、更加并行化，许多研究者开始追求实时光线追踪；Wald、Slusallek 和 Benthin 发表了一篇有影响力的论文，描述了一个高度优化的光线追踪器，其效率远超以往的光线追踪器（Wald et al. 2001b）。随后的许多论文提出了效率越来越高的光线追踪算法。尽管这些工作大多并非基于物理，但其成果推动了光线追踪加速结构和光线追踪几何组件性能的巨大进步。由于基于物理的渲染通常大量使用光线追踪，这项工作反过来也起到了与计算机提速相同的有益作用，使得用物理方法渲染更复杂的场景成为可能。

至此，我们结束对基于物理的渲染研究进程中关键步骤的总结，尽管还有更多的工作已经完成。本书后续各章的“延伸阅读”部分将详细涵盖这些工作。

=== 1.6.2 制作领域

随着 20 世纪 80 年代计算机能力的提升，计算机图形学开始被用于动画和电影制作。早期的例子包括 Jim Blinn 在 1981 年对 #emph[Voyager 2] 号飞掠土星的渲染，以及电影《#emph[Star Trek II: The Wrath of Khan]》（1982）、《#emph[Tron]》（1982）和《#emph[The Last Starfighter]》（1984）中的视觉特效。

在计算机生成图像的早期制作应用中，基于光栅化的渲染（尤其是 Reyes 算法（Cook et al. 1987））是唯一可行的选择。原因之一是当时的计算能力不足以支持复杂的反射模型或基于物理的光线追踪所能提供的全局光照效果。更重要的是，光栅化具有一个重要优势：它不要求整个场景表示都能装入主内存。

在内存远不如今天充裕的年代，几乎所有有趣的场景都大到无法装入主内存。基于光栅化的算法使得在任意时刻只需在内存中保存完整场景表示的一小部分就能渲染场景成为可能。如果整个场景无法装入主内存，全局光照效果就很难实现；多年来，在计算机系统受限的情况下，内容创作者实际上认定几何与纹理的复杂度比光照复杂度（进而物理精确性）对视觉真实感更为重要。

当时的许多从业者还认为，基于物理的方法不适合制作需求：计算机图形学的一大优点就是可以毫无顾忌地“作弊”以实现 desired 的艺术效果。例如，普通电影的灯光师常常费尽心思地布置光源，使其不被摄影机拍到，或者花费大量精力布置一盏灯来照亮演员，同时避免过多光线照到背景。计算机图形学则提供了这样的机会：例如，实现一个光源模型，让它照射到角色上的光量是照射到背景物体上的两倍。多年来，这种能力似乎比物理精确性有用得多。

有特定需求要将渲染图像与实拍的真实世界环境相匹配的视觉特效从业者，率先实现了对真实世界光照和着色效果的采集，并在 20 世纪 90 年代末和 21 世纪初成为基于物理方法的早期采用者。（例如，关于 ILM 在该领域的早期工作历史，可参见 Snow（2010）。）

在此期间，Blue Sky Studios 采用了基于物理的制作流程（Ohmer 1997）。他们于 1992 年为博朗剃须刀制作的广告所呈现的照片级真实感引起了众多关注，而他们于 1998 年上映的短片《#emph[Bunny]》则是蒙特卡洛全局光照应用于制作的早期范例。其视觉效果与使用 Reyes 渲染的电影和短片截然不同，因而受到广泛关注。Blue Sky 后来的长篇电影也沿用了这一方法。遗憾的是，Blue Sky 从未发表过其方法的重要技术细节，限制了其更广泛的影响力。

在 21 世纪初，#emph[mental ray] 光线追踪系统被多家工作室采用，主要用于视觉特效。它是一款高效的光线追踪器，实现了复杂精妙的全局光照算法。其开发者的主要关注点是计算机辅助设计和产品设计应用，因此缺少电影制作所要求的一些功能，例如处理极其复杂的场景以及海量纹理贴图的能力。

继 #emph[Bunny] 之后，另一个分水岭出现在 2001 年。那一年，Marcos Fajardo 带着其 #emph[Arnold] 渲染器的早期版本来到 SIGGRAPH 大会。他在蒙特卡洛图像合成课程中展示的图像不仅包含复杂的几何体、纹理和全局光照，而且只需几十分钟即可渲染完成。虽然这些场景的复杂程度不及当时电影制作所使用的场景，但他的成果展示了许多由全局光照与复杂场景相结合所带来的创作机会。

Fajardo 将 #emph[Arnold] 带到了 Sony Pictures Imageworks，在那里，团队开始把它改造成能够满足制作需求的基于物理的渲染系统。必须解决许多问题，包括高效的运动模糊、可编程着色、对超大规模复杂场景的支持，以及场景几何体和纹理的延迟加载。#emph[Arnold] 首次应用于电影 #emph[Monster House]，如今已作为商业产品提供。

在 21 世纪初，Pixar 的 #emph[RenderMan] 渲染器开始支持混合光栅化与光线追踪算法，并纳入了多种用于计算复杂场景中全局光照解的创新算法。#emph[RenderMan] 最近被重写为一款基于物理的光线追踪器，其总体系统架构遵循 #raw("pbrt")（Christensen 2015）。

基于物理的蒙特卡洛渲染方法之所以能在制作领域取得成功，一个主要原因在于它们最终提高了艺术家的生产力。以下是其中一些重要因素：

- 相关算法本质上只有一个质量调节旋钮：每个像素采集多少个样本；这对艺术家来说极为方便。光线追踪算法也适合进行渐进式细化，并且只需每个像素采集少量样本，就能快速计算粗略预览；基于光栅化的渲染器不具备同等能力。

- 采用基于物理的反射模型后，设计表面材质变得更加容易。早先使用的不一定守恒能量的反射模型时，人们可能会把物体放在单一光照环境中，同时调整其表面反射参数。该物体在这种环境中可能看起来很棒，但移到另一种光照环境后往往显得完全不对，因为表面反射的能量过少或过多：表面属性被设成了不合理的值。

- 用光线追踪计算出的阴影质量远高于光栅化方法。无需再调整阴影贴图分辨率、偏移量和其他参数，这为灯光艺术家省去了一项令人不快的工作。此外，基于物理的方法会由方法本身自然产生反弹光照和其他柔和光照效果，而不必依靠艺术家手动调节。



截至本书成稿时，基于物理的渲染已广泛用于制作电影中的计算机生成图像；图 1.21 和图 1.22 展示了两部近期采用基于物理方法的电影中的图像。

#figure(
  [
#image("/figures/Introduction__gravity.jpg", width: 455.0pt)
  ],
  caption: [图 1.21：#emph[Gravity]（2013）呈现了逼真太空环境中壮观的计算机生成图像，其中包含体积散射和大量各向异性金属表面。该图像使用 #emph[Arnold,] 生成，这是一套考虑全局光照的基于物理的渲染系统。图片由 Warner Bros. 和 Framestore 提供。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Introduction__alita.jpg", width: 455.0pt)
  ],
  caption: [图 1.22：这幅来自 #emph[Alita: Battle Angel]（2019）的图像同样使用基于物理的渲染系统完成。图片由 Weta Digital 制作，© 2018 Twentieth Century Fox Film Corporation。保留所有权利。],
  numbering: none,
  gap: 8pt,
)

== 延伸阅读

在一篇开创性的早期论文中，Arthur Appel（1968）首次描述了用光线追踪解决隐藏面问题并在多边形场景中计算阴影的基本思路。Goldstein 和 Nagel（1971）随后展示了如何用光线追踪渲染包含二次曲面的场景。Kay 和 Greenberg（1979）描述了一种渲染透明效果的光线追踪方法，而 Whitted 发表在 #emph[CACM] 上的开创性文章则介绍了一种通用的递归光线追踪算法，能够准确模拟镜面表面的反射与折射，以及点光源产生的阴影（Whitted 1980）。Whitted 最近撰写了一篇文章，介绍了光线追踪早期的发展历程（Whitted 2020）。

除了第 1.6 节讨论的著作外，早期关于基于物理的渲染和图像合成的重要书籍还包括 Cohen 与 Wallace 的 #emph[Radiosity and Realistic Image Synthesis]（1993）、Sillion 与 Puech 的 #emph[Radiosity and Global Illumination]（1994），以及 Ashdown 的 #emph[Radiosity: A Programmer’s Perspective]（1994），这些著作主要介绍有限元辐射度方法。SIGGRAPH 蒙特卡洛光线追踪课程的讲义包含大量实用信息（Jensen 等，2001a、2003）；尽管至今已近二十年，其中许多内容仍然适用。

在一篇关于光线追踪系统设计的论文中，Kirk 和 Arvo（1988）提出了许多如今已成为渲染器设计经典的原则。他们的渲染器实现为一个核心内核，封装了基本渲染算法，并通过精心构造的面向对象接口与图元和着色例程交互。这种方法使系统易于扩展新的图元和加速方法。#raw("pbrt") 的设计正是基于这些理念。

直到今天，#emph[Introduction to Ray Tracing]（Glassner 1989a）仍是光线追踪器基础设计的优秀参考书。该书介绍了当时光线追踪的技术水平，其中由 Heckbert 撰写的一章勾勒了基本光线追踪器的设计。较近一些的 Shirley 和 Morley 的 #emph[Realistic Ray Tracing]（2003）提供了一份通俗易懂的光线追踪入门，并附有一个基本光线追踪器的完整源代码。Suffern 的著作（2007）也以平缓的方式介绍了光线追踪。Shirley 的 #emph[Ray Tracing in One Weekend] 系列（2020）则是一份易于上手的入门读物，让人体验编写光线追踪器的乐趣。

康奈尔大学的研究人员历经多年开发了一个渲染测试平台；Trumbore、Lytle 和 Greenberg（1993）介绍了它的设计与总体结构。其前身由 Hall 和 Greenberg（1983）介绍。该系统是一组松散耦合的模块和库，每个模块或库都只负责一项任务（光线与物体求交加速、图像存储等），其编写方式便于组合适当的模块，以研究和开发新的渲染算法。这个测试平台相当成功，为康奈尔大学直至 20 世纪 90 年代所开展的大量渲染研究奠定了基础。

#emph[Radiance] 是第一个广泛可用、从根本上基于物理量的开源渲染器。它旨在为建筑设计执行准确的光照模拟。Ward 在一篇论文和一本著作中介绍了它的设计与历史（Ward 1994；Larson and Shakespeare 1998）。#emph[Radiance] 采用 UNIX 风格设计，由一组相互协作的程序组成，每个程序负责渲染流程中的一个不同部分。Duff（1985）最早描述了这种通用的渲染架构。

Glassner（1993）的 #emph[Spectrum] 渲染架构同样专注于基于物理的渲染，并通过一种基于信号处理的问题表述方式来处理渲染。它是一个采用插件架构构建的可扩展系统；#raw("pbrt") 使用参数/值列表来初始化主要抽象接口实现的方法，与 #emph[Spectrum] 的做法相似。#emph[Spectrum] 的一个显著特点是，描述场景的所有参数都可以是时间的函数。

Slusallek 和 Seidel（1995，1996；Slusallek 1996）介绍了 #emph[Vision] 渲染系统。该系统同样基于物理原理，并设计为支持各种各样的光传输算法。尤其是，它有一个宏大的目标，即同时支持蒙特卡洛光传输算法和基于有限元的光传输算法。

已有许多论文介绍其他渲染系统的设计与实现，其中包括面向娱乐和艺术应用的渲染器。Reyes 架构构成了 Pixar 的 #emph[RenderMan] 渲染器的基础，最早由 Cook 等人（1987）介绍；Apodaca 和 Gritz（2000）总结了对原始算法的多项改进。Gritz 和 Hahn（1996）介绍了 #emph[BMRT] 光线追踪器。Sung 等人（1998）介绍了 #emph[Maya] 建模与动画系统中的渲染器；Driemeyer 和 Herken 关于其 API 的著作则介绍了 #emph[mental ray] 渲染器的部分内部结构（Driemeyer and Herken 2002）。Bigler 等人（2006）介绍了高性能交互式光线追踪器 #emph[Manta] 的设计。

#emph[OptiX] 为高性能光线追踪引入了一种尤为有趣的设计方法：它在运行时进行 JIT 编译，以生成光线追踪器的专用版本，将用户提供的代码（如材质求值和采样）与渲染器提供的代码（如高性能的光线与物体求交）交织在一起。Parker 等人（2010）介绍了这一系统。

最近，Eisenacher 等人讨论了 Disney 的 #emph[Hyperion] 渲染器所采用的光线排序架构（Eisenacher et al. 2013），Lee 等人则撰文介绍了 DreamWorks 的 #emph[MoonRay] 渲染系统的实现（Lee et al. 2017）。Keller 等人（2017）介绍了 #emph[Iray] 光线追踪器的实现。

2018 年，#emph[ACM Transactions on Graphics] 的一期专刊收录了多篇论文，介绍五个用于故事片制作的渲染系统的实现。这些论文详尽地讨论了各个渲染器，非常值得阅读。其中包括 Burley 等人对 Disney 的 #emph[Hyperion] 渲染器的介绍（2018）、Christensen 等人关于 Pixar 现代 #emph[RenderMan] 的论文（2018）、Fascione 等人对 Weta Digital 的 #emph[Manuka] 的介绍（2018）、Georgiev 等人关于 Solid Angle 版 #emph[Arnold] 的论文（2018），以及 Kulla 等人关于 Sony Pictures Imageworks 所用 #emph[Arnold] 版本的论文（2018）。

标准渲染算法根据 3D 场景描述生成图像，而 #emph[Mitsuba 2] 系统则围绕相应的逆问题进行设计。它使用可在 GPU 和 CPU 上高效运行的 JIT 编译内核，计算相对于场景参数的导数。随后，这些内核被用于优化算法的内循环，以重建与用户提供的输入图像一致的 3D 场景。第 16.3.1 节将进一步讨论这一主题。Nimier-David 等人（2019）介绍了该系统的设计与实现。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Apodaca, A. A., and L. Gritz. 2000. #emph[Advanced RenderMan: Creating CGI for Motion Pictures.] San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Appel, A. 1968. Some techniques for shading machine renderings of solids. In #emph[AFIPS 1968 Spring Joint Computer Conference] #emph[32], 37–45.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J., and D. Kirk. 1990. Particle transport and image synthesis. #emph[Computer Graphics (SIGGRAPH ’90 Proceedings)] #emph[24] (4), 63–66.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ashdown, I. 1994. #emph[Radiosity: A Programmer’s Perspective]. New York: John Wiley & Sons.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bigler, J., A. Stephens, and S. Parker. 2006. Design for parallel interactive ray tracing systems. #emph[IEEE Symposium on Interactive Ray Tracing], 187–95.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Burley, B., D. Adler, M. J-Y. Chiang, H. Driskill, R. Habel, P. Kelly, P. Kutz, Y. K. Li, and D. Teece. 2018. The design and evolution of Disney’s Hyperion renderer. #emph[ACM Transactions on Graphics] #emph[37] (3), 33:1–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Christensen, P. 2015. The path-tracing revolution in the movie industry. #emph[ACM SIGGRAPH 2015 Course], 24:1–7.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Christensen, P., J. Fong, J. Shade, W. Wooten, B. Schubert, A. Kensler, S. Friedman, C. Kilpatrick, C. Ramshaw, M. Bannister, B. Rayner, J. Brouillat, and M. Liani. 2018. RenderMan: An advanced path-tracing architecture for movie rendering. #emph[ACM Transactions on Graphics] #emph[37] (3), 30:1–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cohen, M., and D. P. Greenberg. 1985. The hemi-cube: A radiosity solution for complex environments. #emph[SIGGRAPH Computer Graphics] #emph[19] (3), 31–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cohen, M., and J. Wallace. 1993. #emph[Radiosity and Realistic Image Synthesis]. San Diego: Academic Press Professional.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., and K. E. Torrance. 1981. A reflectance model for computer graphics. #emph[Computer Graphics (SIGGRAPH ’81 Proceedings)] #emph[15], 307–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., and K. E. Torrance. 1982. A reflectance model for computer graphics. #emph[ACM Transactions on Graphics] #emph[1] (1), 7–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., L. Carpenter, and E. Catmull. 1987. The Reyes image rendering architecture. #emph[Computer Graphics (Proceedings of SIGGRAPH ’87)] #emph[21] (4), 95–102.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., T. Porter, and L. Carpenter. 1984. Distributed ray tracing. #emph[Computer Graphics (SIGGRAPH ’84 Proceedings)] #emph[18], 137–45.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Driemeyer, T., and R. Herken. 2002. #emph[Programming mental ray]. Wien: Springer-Verlag.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Duff, T. 1985. Compositing 3-D rendered images. #emph[Computer Graphics (Proceedings of SIGGRAPH ’85)] #emph[19], 41–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Eisenacher, C., G. Nichols, A. Selle, and B. Burley. 2013. Sorted deferred shading for production path tracing. #emph[Computer Graphics Forum (Proceedings of the 2013 Eurographics Symposium on Rendering)] #emph[32] (4), 125–32.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Farmer, D. F. 1981. Comparing the 4341 and M80/40. #emph[Computerworld] #emph[15] (6), 9–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fascione, L., J. Hanika, M. Leone, M. Droske, J. Schwarzhaupt, T. Davidovič, A. Weidlich, and J. Meng. 2018. Manuka: A batch-shading architecture for spectral path tracing in movie production. #emph[ACM Transactions on Graphics] #emph[37] (3), 31:1–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Georgiev, I., T. Ize, M. Farnsworth, R. Montoya-Vozmediano, A. King, B. Van Lommel, A. Jimenez, O. Anson, S. Ogaki, E. Johnston, A. Herubel, D. Russell, F. Servant, and M. Fajardo. 2018. Arnold: A brute-force production path tracer. #emph[ACM Transactions on Graphics] #emph[37] (3), 32:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. (ed.) 1989a. #emph[An Introduction to Ray Tracing]. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. 1993. Spectrum: An architecture for image synthesis, research, education, and practice. #emph[Developing Large-Scale Graphics Software Toolkits, SIGGRAPH ’93 Course Notes], #emph[3], 1:14–43.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. 1995. #emph[Principles of Digital Image Synthesis]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Goldstein, R. A., and R. Nagel. 1971. 3-D visual simulation. #emph[Simulation] #emph[16] (1), 25–31.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Goral, C. M., K. E. Torrance, D. P. Greenberg, and B. Battaile. 1984. Modeling the interaction of light between diffuse surfaces. #emph[Proceedings of the 11th Annual Conference on Computer Graphics and Interactive Techniques (SIGGRAPH ’84)] #emph[18] (3), 213–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Greenberg, D. P., K. E. Torrance, P. S. Shirley, J. R. Arvo, J. A. Ferwerda, S. Pattanaik, E. P. F. Lafortune, B. Walter, S.-C. Foo, and B. Trumbore. 1997. A framework for realistic image synthesis. #emph[Proceedings of SIGGRAPH ’97], Computer Graphics Proceedings, Annual Conference Series, 477–94.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gritz, L., and J. K. Hahn. 1996. BMRT: A global illumination implementation of the RenderMan standard. #emph[Journal of Graphics Tools] #emph[1] (3), 29–47.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hall, R. 1989. #emph[Illumination and Color in Computer Generated Imagery]. New York: Springer-Verlag.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hall, R. A., and D. P. Greenberg. 1983. A testbed for realistic image synthesis. #emph[IEEE Computer Graphics and Applications] #emph[3] (8), 10–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W., J. Arvo, M. Fajardo, P. Hanrahan, D. Mitchell, M. Pharr, and P. Shirley. 2001a. State of the art in Monte Carlo ray tracing for realistic image synthesis. In #emph[SIGGRAPH 2001 Course 29], Los Angeles.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W., J. Arvo, P. Dutré, A. Keller, A. Owen, M. Pharr, and P. Shirley. 2003. Monte Carlo ray tracing. In #emph[SIGGRAPH 2003 Courses], San Diego.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kajiya, J. T. 1986. The rendering equation. In #emph[Computer Graphics (SIGGRAPH ’86 Proceedings)] #emph[20], 143–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kajiya, J. T., and B. P. Von Herzen. 1984. Ray tracing volume densities. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’84)], Volume 18, 165–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kay, D. S., and D. P. Greenberg. 1979. Transparency for computer synthesized images. In #emph[Computer Graphics (SIGGRAPH ’79 Proceedings)], Volume 13, 158–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Keller, A., C. Wächter, M. Raab, D. Seibert, D. van Antwerpen, J. Korndörfer, and L. Kettner. 2017. The Iray light transport simulation and rendering system. arXiv:1705.01263 \[cs.GR\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kirk, D. B., and J. Arvo. 1991. Unbiased sampling techniques for image synthesis. #emph[Computer Graphics (SIGGRAPH ’91 Proceedings)], Volume 25, 153–56.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kirk, D., and J. Arvo. 1988. The ray tracing kernel. In #emph[Proceedings of Ausgraph ’88], 75–82.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kulla, C., A. Conty, C. Stein, and L. Gritz. 2018. Sony Pictures Imageworks Arnold. #emph[ACM Transactions on Graphics] #emph[37] (3), 29:1–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Larson, G. W., and R. A. Shakespeare. 1998. #emph[Rendering with Radiance: The Art and Science of Lighting Visualization]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lee, M., B. Green, F. Xie, and E. Tabellion. 2017. Vectorized production path tracing. In #emph[Proceedings of High Performance Graphics (HPG ’17)], 10:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nimier-David, M., D. Vicini, T. Zeltner, W. Jakob. 2019. Mitsuba 2: A retargetable forward and inverse renderer. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2019)] #emph[38] (6), 203:1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nishita, T., and E. Nakamae. 1985. Continuous tone representation of three-dimensional objects taking account of shadows and interreflection. #emph[SIGGRAPH Computer Graphics] #emph[19] (3), 23–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ohmer, S. 1997. Ray Tracers: Blue Sky Studios. #emph[Animation World Network], http://www.awn.com/animationworld/ray-tracers-blue-sky-studios.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Parker, S. G., J. Bigler, A. Dietrich, H. Friedrich, J. Hoberock, D. Luebke, D. McAllister, M. McGuire, K. Morley, A. Robison, and M. Stich. 2010. OptiX: A general purpose ray tracing engine. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2010)] #emph[29] (4), 66:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P. 1990. Physically based lighting calculations for computer graphics. Ph.D. thesis, Department of Computer Science, University of Illinois, Urbana–Champaign.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P. 2020. Ray Tracing in One Weekend Series. https://raytracing.github.io/.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P., and R. K. Morley. 2003. #emph[Realistic Ray Tracing]. Natick, Massachusetts: A. K. Peters.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P., C. Y. Wang, and K. Zimmerman. 1996. Monte Carlo techniques for direct lighting calculations. #emph[ACM Transactions on Graphics] #emph[15] (1), 1–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sillion, F., and C. Puech. 1994. #emph[Radiosity and Global Illumination]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Slusallek, P. 1996. Vision—An architecture for physically-based rendering. Ph.D. thesis, University of Erlangen.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Slusallek, P., and H.-P. Seidel. 1995. Vision—An architecture for global illumination calculations. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[1] (1), 77–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Slusallek, P., and H.-P. Seidel. 1996. Towards an open rendering kernel for image synthesis. In #emph[Eurographics Rendering Workshop 1996], 51–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Snow, J. 2010. Terminators and Iron Men: Image-based lighting and physical shading at ILM. #emph[SIGGRAPH 2010 Course: Physically-Based Shading Models in Film and Game Production].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Suffern, K. 2007. #emph[Ray Tracing from the Ground Up]. Natick, Massachusetts: A. K. Peters.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sung, K., J. Craighead, C. Wang, S. Bakshi, A. Pearce, and A. Woo. 1998. Design and implementation of the Maya renderer. In #emph[Pacific Graphics ’98].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Trumbore, B., W. Lytle, and D. P. Greenberg. 1993. A testbed for image synthesis. In #emph[Developing Large-Scale Graphics Software Toolkits], SIGGRAPH ’93 Course Notes, Volume 3, 4-7–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Veach, E. 1997. Robust Monte Carlo methods for light transport simulation. Ph.D. thesis, Stanford University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., P. Slusallek, and C. Benthin. 2001b. Interactive distributed ray tracing of highly complex models. In #emph[Rendering Techniques 2001: 12th Eurographics Workshop on Rendering], 277–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ward, G. J. 1994. The Radiance lighting simulation and rendering system. In #emph[Proceedings of SIGGRAPH ’94], 459–72.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Whitted, T. 1980. An improved illumination model for shaded display. #emph[Communications of the ACM] #emph[23] (6), 343–49.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Whitted, T. 2020. Origins of global illumination. #emph[IEEE Computer Graphics and Applications] #emph[40] (1), 20–27.]]

#v(0.25em)

== 习题

+ 理解 #raw("pbrt") 的一个好方法，是在调试器中跟踪单条光线的辐射亮度值计算过程。构建一个带有调试符号的 #raw("pbrt") 版本，并设置调试器，使其使用一个不太复杂的场景运行 #raw("pbrt")。在 #raw("ImageTileIntegrator::Render()") 方法中设置断点，然后跟踪光线如何生成、其辐射亮度值如何计算，以及它的贡献如何加入图像。第一次这样做时，你可能希望将 #raw("–nthreads 1") 作为命令行参数传给 #raw("pbrt")，以指定只使用一个执行线程；这样可以确保所有计算都在主处理线程中完成。根据你的调试器在程序以多线程运行时逐语句跟踪程序的难易程度，这样做可能会让你更容易理解程序的运行过程。当你在本书后续内容中对系统细节有了更深入的了解后，可以重复这一过程，并更仔细地跟踪系统的特定部分。


