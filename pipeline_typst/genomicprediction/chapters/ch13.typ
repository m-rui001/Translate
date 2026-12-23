// 第 13 章  Convolutional Neural Networks
// 自动生成，请勿手改；修改 translated/ch13_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 13 章　卷积神经网络

== 13.1　卷积神经网络的重要性

卷积神经网络(CNN 或 ConvNet)是一类专门用于分析具有某种空间结构输入数据的深度神经网络(Goodfellow et al. 2016)。CNN 主要利用图像作为输入来解决计算机视觉问题(如自动驾驶汽车、机器人、无人机、安防、医疗诊断、视障人士治疗等),因为它利用了数据的网格结构。CNN 的工作原理是先提取低层表示、局部边缘和点,然后组合成更高层表示、整体形状和轮廓。这些深度神经网络之所以得名,是因为它们应用卷积——一种线性数学运算。CNN 至少在其一层中使用卷积,而不是像前几章研究的前馈深度神经网络那样使用一般矩阵乘法。与其他分类算法相比,CNN 所需的预处理要少得多。因此,CNN 已被用于识别人脸、个体、肿瘤、物体、街道标志等。由于这类深度神经网络的成功商业应用,“深度学习”一词被创造出来,并成为对具有多个隐藏层的人工神经网络最流行的称呼。此外,它们的流行部分归因于当今最好的 CNN 能达到或超过人类水平的性能,而这在几十年前被大多数计算机视觉专家认为是不可能的。

CNN 的灵感来自猫的视觉皮层(Hubel and Wiesel 1959),其具有对视野中特定区域敏感的小细胞区域;这意味着当视野中特定区域被激发时,视觉皮层中的那些细胞也会被激活。此外,需要指出,被激发的细胞取决于视野中物体的形状和方向。这意味着水平边缘激发一些神经元,而垂直边缘激发另一些神经元(Hubel and Wiesel 1959)。

CNN 的成功应用并不限于上述例子,因为它们也被用于使用数字化文本作为输入解决自然语言处理相关问题,同时也是分析作为离散文本单元的词语的强大工具(Patterson and Gibson 2017)。此外,它们已被应用于:(a) 当声音数据表示为频谱图时对其进行分析;(b) 预测使用历史信息作为输入的时间序列(一维数据);(c) 情感分析。一般而言,CNN 非常流行于处理具有一定结构(如图像数据)(一维、二维、三维或更多维)、视频数据(三维)、遗传数据等输入数据。

CNN 是深度神经网络,能最高效地利用如今许多领域可用的非凡计算能力和非常大型的数据集。此外,CNN 绕过了显式定义分析中应包含或选择哪些自变量(输入)的需要,因为它们优化完整的端到端过程,将数据样本映射到与用于训练深度神经网络的大型标记数据集一致的输出(Wang et al. 2019)。经验证据表明,CNN 是使用多层滤波器进行图像分析的强大工具。此外,过去几年中准确率的提升如此巨大,已经改变了该领域的研究格局。低级图像特征(例如检测水平或垂直边缘、亮点或颜色变化)由第一批滤波器捕获,后续层捕获越来越复杂的早期特征组合;当训练数据集足够大时,CNN 大多数时候优于其他机器学习算法(Wang et al. 2019)。此外,CNN 有望优于前馈深度神经网络,因为它们利用了附近像素位置之间相关性的一部分。对于尝试标记图像中包含 1000 种不同物体中哪一种的分类问题,结果已从 84.6%(2012 年)提高到 2015 年的 96.4%。因此,CNN 正被应用于植物基因组学中的复杂任务,如:(a) 根和芽特征识别(Pound et al. 2017);(b) 叶片计数(Dobrescu et al. 2017; Giuffrida et al. 2018);(c) 生物和非生物胁迫分类(Ghosal et al. 2018);(d) 每盆种子计数(Uzal et al. 2018);(e) 麦穗检测(Hasan et al. 2018);(f) 估计植物形态和发育阶段(Wang et al. 2019)。这些例子展示了它们直接从图像准确估计植物表型的巨大潜力。

本章提供 CNN 相关的基本概念和定义,以及实施这类深度学习模型的主要要素。最后,提供了一些在基因组预测背景下的 CNN 示例。

== 13.2　张量

如今,所有当前的机器学习算法都使用张量作为基本数据结构。张量在机器学习中至关重要且如此基础,以至于 Google 的机器学习框架称为 TensorFlow。因此,这里详细定义这一概念。

在本文中,张量被理解为向量和矩阵向任意维度的推广。

=== 0 维张量

这些张量是仅由一个数字表示的标量;因此,我们称它们为零维张量(0D 张量)(Chollet and Allaire 2017)。例如,当测量墨西哥科利马市某一天的温度时,它可以为 30 °C,这是一个 0D 张量。另一个例子是某杂交种在特定年份或地点每公顷产量(吨),可以是每公顷 8 吨。

=== 1 维张量

这些张量是线性代数中定义的向量,即一维数字数组;因此,它们被称为一维张量(1D 张量)(Chollet and Allaire 2017)。这种张量恰好有一个轴。例如,同一杂交种在五个环境中测定的籽粒产量是一个 1D 张量;本例中它等于 GY = c(9, 7.8, 6.4, 8.2, 5.9)。1D 张量的另一个例子是墨西哥科利马过去 7 天(1 周)测定的温度,即 Tem = c(28, 29, 30, 32, 33, 34, 34.5)。

=== 2 维张量

这些张量是二维(行和列)的数字数组;因此,它们被称为二维张量(2D 张量)或矩阵数组。2D 张量的一个例子可以是同一杂交种在五个环境中超过 3 年测定的籽粒产量(表 13.1)。现在这个张量有两个轴。

#tabx("13.1", [2D 张量的示例], {
table(columns: (0.84fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[年份]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境 1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境 2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境 3]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境 4]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境 5]]
  ),
  table.cell(align: left + horizon)[第 1 年],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[7.8],
  table.cell(align: left + horizon)[6.4],
  table.cell(align: center + horizon)[8.2],
  table.cell(align: center + horizon)[5.9],
  table.cell(align: left + horizon)[第 2 年],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[6.8],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[7.5],
  table.cell(align: center + horizon)[5.5],
  table.cell(align: left + horizon)[第 3 年],
  table.cell(align: left + horizon)[8.0],
  table.cell(align: center + horizon)[7.2],
  table.cell(align: left + horizon)[6.3],
  table.cell(align: center + horizon)[7.8],
  table.cell(align: center + horizon)[5.7],
)
}, size: 7.8pt, long: false)

另一个例子是以灰度拍摄的图像信息,因为图像不过是像素值的矩阵。例如,灰度图像可以在两个维度(高度和宽度)中表示;假设图像高度 = 5 像素、宽度 = 5 像素,则 2D 张量如表 13.2 所示。

#tabx("13.2", [黑白图像的 2D 张量示例,高度 5 像素、宽度 5 像素], {
table(columns: (0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
)
}, size: 8.3pt, long: false)

本书中使用的大多数数据集都是 2D 张量,因为样本(或观测)在行(第一轴),每个观测测定的变量在列(第二轴)。

=== 3 维张量

这些张量是三维数字数组;因此,它们被称为三维张量(3D 张量)。3D 张量的一个例子是上面给出的例子,假设该性状在 3 年、五个环境和三个性状中测定(图 13.1)。

#figx("figures/ch13_13_Fig1.png", "13.1", [在五个环境、3 年和三个性状中测定的籽粒产量的 3D 张量], width: 16.30cm)

其他例子是三维彩色图像,除了以像素给出的高度和宽度外,还有另一个深度轴。这可以在图 13.2 中看到。理解图像的高度和宽度没有问题,但深度并不明确。因此,深度定义为将编码颜色类型的轴。例如,称为红—绿—蓝(RGB)的图像深度为 3,因为它们在该轴上编码三种原色(见图 13.2)。

// CeTZ 重绘:图 10.4 前馈深度人工神经网络（中文标注，对照原图 ch10_10_Fig4.png）
#import "@preview/cetz:0.5.3": canvas, draw

#figc({
  canvas(length: 1.0cm, {
    import draw: *
    let in-ys = (4.2, 3.2, 2.2, 1.2, 0.2, -0.8, -1.8, -2.8, -3.8)
    let hid-ys = (2.6, 0.9, -0.9, -2.6)
    let out-ys = (2.6, 0.9, -0.9, -2.6)
    // 全连接
    for ya in in-ys {
      for yb in hid-ys {
        line((-4.7, ya), (-2.1, yb), stroke: rgb("#9aa4ae").transparentize(35%), thickness: 0.38pt)
      }
    }
    for ya in hid-ys {
      for yb in hid-ys {
        line((-1.9, ya), (0.6, yb), stroke: rgb("#9aa4ae").transparentize(35%), thickness: 0.38pt)
      }
    }
    for ya in hid-ys {
      for yb in out-ys {
        line((0.8, ya), (3.1, yb), stroke: rgb("#9aa4ae").transparentize(35%), thickness: 0.38pt)
      }
    }
    // 层内节点
    let xlabs = ([$x_1$], [$x_2$], [$x_3$], [$x_4$], [$x_5$], [$x_6$], [$x_7$], [$x_8$], [$1$])
    for (k, y) in in-ys.enumerate() {
      circle((-4.95, y), radius: 0.19, fill: rgb("#eef3fa"), stroke: rgb("#4d7fae"), thickness: 0.7pt)
      content((-5.52, y), text(size: 8pt)[#xlabs.at(k)])
      content((-4.95, y + 0.34), text(size: 6.5pt, fill: rgb("#1f4e79"))[$(V_(0, #(k + 1)))$])
    }
    for (k, y) in hid-ys.enumerate() {
      circle((-2.0, y), radius: 0.25, fill: rgb("#eef3fa"), stroke: rgb("#1f4e79"), thickness: 0.8pt)
      content((-2.0, y), text(size: 7pt)[$V_(1,#(k + 1))$])
      circle((0.7, y), radius: 0.25, fill: rgb("#eef3fa"), stroke: rgb("#1f4e79"), thickness: 0.8pt)
      content((0.7, y), text(size: 7pt)[$V_(2,#(k + 1))$])
    }
    for (k, y) in out-ys.enumerate() {
      circle((3.2, y), radius: 0.25, fill: rgb("#e6f0e9"), stroke: rgb("#2d7a6a"), thickness: 0.8pt)
      content((3.2, y), text(size: 7pt)[$V_(3,#(k + 1))$])
      line((3.45, y), (4.15, y), stroke: rgb("#333333"), thickness: 0.7pt, mark: (end: "stealth"))
      content((4.45, y), text(size: 8pt)[$y_(#(k + 1))$])
    }
    // 标题与权重说明
    content((-4.95, 5.05), text(size: 8.5pt, weight: "bold", fill: rgb("#1f4e79"))[输入层 $V_0$])
    content((-2.0, 5.05), text(size: 8.5pt, weight: "bold", fill: rgb("#1f4e79"))[隐藏层 $V_1$])
    content((0.7, 5.05), text(size: 8.5pt, weight: "bold", fill: rgb("#1f4e79"))[隐藏层 $V_2$])
    content((3.2, 5.05), text(size: 8.5pt, weight: "bold", fill: rgb("#1f4e79"))[输出层 $V_3$])
    content((-3.35, -4.55), text(size: 8pt)[$w_((j i))^((1))$])
    content((-0.65, -4.55), text(size: 8pt)[$w_((k j))^((2))$])
    content((1.95, -4.55), text(size: 8pt)[$w_((l k))^((3))$])
  })
}, "10.4", [具有八个输入变量 $(x_1, dots, x_8)$、四个输出变量 $(y_1, y_2, y_3, y_4)$ 以及两个各含三个神经元的隐藏层的前馈人工深度神经网络])

=== 4 维张量

当我们将一个 3D 张量打包到新数组中时,就得到了这个数组。一个例子是向在 3 年、五个环境和三种性状中测定籽粒产量的示例添加一个额外维度。这个维度可以是样本(品系),意味着我们为每个品系测量一个 3D 张量。同样的想法也可用于 RGB 图像的 3D 张量示例,但假设在多张样本(植物或物体)上测量彩色图像(RGB),这将 3D 张量的信息转换为 4D 张量。

为实际目的,在 R 中我们应使用 `array_reshape()` 函数来重塑张量。作为说明,首先我们使用表 13.1 中对应 2D 张量的数据,并将此信息放入以下矩阵:

```
GY=matrix(c(9,7.8,6.4,8.2,5.9,7,6.8,6,7.5,5.5,8.0,7.2,6.3,7.8,5.7), ncol=5,byrow=T)
GY
> GY
 [,1] [,2] [,3] [,4] [,5]
[1,] 9 7.8 6.4 8.2 5.9
[2,] 7 6.8 6.0 7.5 5.5
[3,] 8 7.2 6.3 7.8 5.7
```

现在我将把 GY 2D 张量重塑为 1D 张量。

```
GY1=array_reshape(GY)
```

这产生一个具有 15 个元素的列向量,即 1D 张量,该 1D 张量的转置等于

```
GY1=array_reshape(GY, dim=c(15,1))
> t(GY1)
 [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8] [,9] [,10] [,11] [,12] [,13] [,14] [,15]
 [1,] 9 7.8 6.4 8.2 5.9 7 6.8 6 7.5 5.5 8 7.2 6.3 7.8 5.7
```

现在把 GY 2D 张量重塑为维度 1 × 5 × 3 的 3D 张量;R 代码为

```
GY2=array_reshape(GY, dim=c(1,5,3))
```

该输出是一个 3D 张量

```
> GY2
, , 1
 [,1] [,2] [,3] [,4] [,5]
[1,] 9 8.2 6.8 5.5 6.3
, , 2
 [,1] [,2] [,3] [,4] [,5]
[1,] 7.8 5.9 6 8 7.8
, , 3
 [,1] [,2] [,3] [,4] [,5]
[1,] 6.4 7 7.5 7.2 5.7
```

其中 , ,1; , , 2; 和 , , 3 是 3D 张量的深度 1、2 和 3,对于每个深度,输出维度为 1 × 5 的向量。

最后,我们将把 GY2 这个 3D 张量重塑为维度 15 × 3 的 2D 张量。

```
GY3 = array_reshape(GY2, dim = c(5,3))
```

该输出产生

```
> GY3
 [,1] [,2] [,3]
[1,] 9.0 7.8 6.4
[2,] 8.2 5.9 7.0
[3,] 6.8 6.0 7.5
[4,] 5.5 8.0 7.2
[5,] 6.3 7.8 5.7
```

类似地,你可以使用以下 R 代码将最后一个 2D 张量重塑为维度 5 × 1 × 1 × 3 的 4D 张量:

```
GY4 = array_reshape(GY3, dim = c(5,1,1,3))
```

该输出产生 4D 张量的每个分量。

```
> GY4
, , 1, 1
 [,1]
[1,] 9.0
[2,] 8.2
[3,] 6.8
[4,] 5.5
[5,] 6.3
, , 1, 2
 [,1]
[1,] 7.8
[2,] 5.9
[3,] 6.0
[4,] 8.0
[5,] 7.8
, , 1, 3
 [,1]
[1,] 6.4
[2,] 7.0
[3,] 7.5
[4,] 7.2
[5,] 5.7
```

输出分为三个块,每个块包含维度 5 × 1 的 2D 张量。每个块名称的最后两个数字分别指第 3 和第 4 维中的位置;对于所有块,第三个位置为 1(因为它只有一个维度),而第 4 维(第四个位置)包含数字 1、2 和 3(因为 3 个分量构成该维度)。

== 13.3　卷积

卷积一词来自拉丁语,意为“卷在一起”;它是一种将两组信息融合的数学运算。数学上,卷积是作用于两个函数以产生第三个函数的数学运算,第三个函数通常解释为原函数之一的修改(滤波)版本(Berzal 2018)。函数 f 和 g 的卷积(通常用 \* 或 ⋆ 表示)定义为一个函数翻转并平移后两个函数乘积的积分:

#eqn(none)[$ (f star.op g) (t) = integral^oo_(- oo) f (tau) g (t - tau) dif tau = integral^oo_(- oo) f (t - tau) g (tau) dif tau $]

在数字信号处理中,当我们使用离散信号时,上述积分变为求和(Berzal 2018):

#eqn(none)[$ (f star.op g) [n] = sum_(m = - oo)^oo f [m] g [n - m] = sum_(m = - oo)^oo f [n - m] g [m] $]

通常,卷积操作数之一是我们想要处理的信号 x\[n\],另一个是用于处理信号的滤波器 h\[n\]。当滤波器是有限且仅在域 {0, 1, ..., K − 1} 上定义时,卷积操作对信号的每个值执行 K 次乘法和 K − 1 次加法(Berzal 2018):

#eqn(none)[$ (x star.op h) [n] = sum_(k = 0)^(K - 1) h [k] times x [n - k] $]

根据 Berzal(2018),迄今我们是在单变量函数上定义的卷积操作,可以很容易地扩展到多维情况。对于定义在两个变量上的离散信号,以及应用大小 K₁ × K₂ 滤波器的情形,卷积使用以下表达式计算:

#eqn(none)[$ (x star.op h) [n_1 \, n_2] = sum_(k_1 = 0)^(K_1 - 1) sum_(k_2 = 0)^(K_2 - 1) h [k_1 \, k_2] times x [n_1 - k_1 \, n_2 - k_2] $]

在数字图像处理中,变量 \[n₁, n₂\] 对应图像像素的坐标 \[x, y\],卷积操作定义中出现的负号通常被正号替换,因此卷积计算为(Berzal 2018):

#eqn(none)[$ (x star.op h) [x \, y] = sum_(k_1 = 0)^(K_1 - 1) sum_(k_2 = 0)^(K_2 - 1) h [k_1 \, k_2] times x [x + k_1 \, y + k_2] $]

严格说,这不是卷积,而是一种称为互相关的类似运算。对于实信号的离散情况,唯一区别是所用滤波器 h\[x, y\] 相对于卷积的形式定义发生了反射(Berzal 2018)。由于差异很小,很多情况下我们称之为卷积。卷积的输入是原始数据或另一个卷积输出的特征图(Patterson and Gibson 2017)。最后,我们可以说卷积操作是一种奇特的乘法,是信号处理的关键。

为更好理解卷积操作是什么,我们使用一个简单例子。假设有一张由相机拍摄的灰度图像。这张 4 × 4 像素的图像可以由维度 4 × 4 的矩阵表示(图 13.3 左侧),我们对其应用维度 2 × 2 的滤波器(图 13.3 中间部分)。然后对原始图像的每个小块(与滤波器同样大小的方阵)与滤波器执行点积操作,产生右侧所示输出;我们可以看到第一个小块从底层图像左上角开始,我们逐步将滤波器在图像上移动,直到到达右下角。每一步中,滤波器与其边界内的输入数据值相乘,在输出特征图中创建一个条目(Patterson and Gibson 2017)。最终得到一个维度 3 × 3 的卷积矩阵,其维度低于原始矩阵。我们在图像上移动滤波器的步长称为步幅(stride);这意味着你可以一次将滤波器向右移动一、二、三等等步。

#figx("figures/ch13_13_Fig3.png", "13.3", [核(滤波器)维度为 2 × 2、步幅为 1 的 2D 卷积示例], width: 16.30cm)

图 13.3 中的卷积操作不是一次处理一个像素,而是取方形像素块然后通过滤波器。滤波器是一个维度小于原始图像的方阵,大小与小块相同。滤波器称为核(在支持向量机中是一个关键词,但含义不同),其作用是在图像像素中寻找模式。如果小块矩阵和滤波器在相同位置具有低值,点积将较小;否则将较大。可以使用维度 5 × 5 或 7 × 7 的矩阵作为核,但大多数时候核的维度是 3 × 3 矩阵。

卷积操作产生的输出矩阵称为激活图。该矩阵的列数称为宽度,取决于滤波器遍历底层图像所取的步长。较大的步幅(步长)导致更少步骤,产生更小的激活图矩阵。卷积神经网络的力量与卷积操作有关,因为步幅和滤波器越大,产生的激活图矩阵维度越小,这大大减少了所需计算资源。

图 13.3 显示输入图像高度为 $L_("h0") = 4$、宽度为 $L_("w0") = 4$、深度为 $L_("d0") = 1$,滤波器高度为 $F_("h0") = 2$、宽度为 $F_("w0") = 2$、深度为 $F_("d0") = 1$。假设使用步幅 $S_0 = 1$,输出矩阵也称为激活图。执行卷积操作后,输入图像高度为 $L_("h1") = L_("h0") - F_("h0") + 1 = 4 - 2 + 1 = 3$,宽度为 $L_("w1") = L_("w0") - F_("w0") + 1 = 4 - 2 + 1 = 3$,深度为 $L_("d1") = L_("d0") = F_("d0") = 1$(未改变)。一般而言,第 $l$ 层中步幅大于 1 时,激活图的高度、宽度和深度可分别计算为 $L_(h(l+1)) = (L_(h(l)) - F_(h(l))) / S_((l)) + 1$、$L_(w(l+1)) = (L_(w(l)) - F_(w(l))) / S_((l)) + 1$ 以及 $L_(d(l+1)) = L_(d(l)) = F_(d(l))$。

为完全理解卷积操作,下面提供其他示例。

图 13.4 中输入图像高度为 $L_("h0") = 5$、宽度为 $L_("w0") = 5$、深度为 $L_("d0") = 1$,滤波器高度为 $F_("h0") = 3$、宽度为 $F_("w0") = 3$、深度为 $F_("d0") = 1$;由于将使用步幅 1,执行卷积操作后的激活图高度为 $L_("h1") = L_("h0") - F_("h0") + 1 = 5 - 3 + 1 = 3$,宽度为 $L_("w1") = L_("w0") - F_("w0") + 1 = 5 - 3 + 1 = 3$,深度为 $L_("d1") = L_("d0") = F_("d0") = 1$(未改变)。

#figx("figures/ch13_13_Fig4.png", "13.4", [步幅为 1 的卷积操作示例], width: 16.30cm)

图 13.5 中输入图像高度为 $L_("h0") = 5$、宽度为 $L_("w0") = 5$、深度为 $L_("d0") = 1$,滤波器高度为 $F_("h0") = 3$、宽度为 $F_("w0") = 3$、深度为 $F_("d0") = 1$,但现在使用步幅 2($S_0 = 2$)。因此,执行卷积操作后的激活图高度为 $L_("h1") = (L_("h0") - F_("h0")) / S_0 + 1 = (5 - 3)/2 + 1 = 2$,宽度为 $L_("w1") = (L_("w0") - F_("w0")) / S_0 + 1 = (5 - 3)/2 + 1 = 2$,深度为 $L_("d1") = L_("d0") = F_("d0") = 1$(未改变)。

#figx("figures/ch13_13_Fig5.png", "13.5", [步幅为 2 的卷积操作示例], width: 16.30cm)

== 13.4　池化

池化是 CNN 中也需要的数学运算。池化操作将某个位置处的卷积操作输出替换为附近输出的汇总统计量。池化操作在机器学习中称为下采样或子采样。两种最流行的池化操作是最大池化和平均池化;如同卷积一样,该过程一次应用于一个小块。最大池化执行降维和去噪,而平均池化主要执行降维。最大池化操作将输入汇总为矩形邻域内的最大值,但不会向 CNN 引入任何新参数,其优点是该操作大大减少了模型中参数总数。例如,假设图 13.6 是输入(可以是图像的原始信息或图像的卷积信息),我们应用滤波器(核)维度为 2 × 2 的最大池化操作;最大操作取滤波器区域内四个数字中的最大值,维度 2 × 2 滤波器的池化过程从输入图像左上角开始;由于使用步长 1,我们以步长 1 在图像上移动滤波器,直到到达右下角。每一步中,对滤波器边界内的四个元素取最大值,据此创建输出矩阵。前四个值(左上角)的第一个输出值为 7,因为这是构成滤波器边界(3、3、7、4)的四个元素中的最大值。第二个值(滤波器向右移动一列后)为 5,因为在滤波器第一次滑动后,这是对应 3、4、4 和 5 的最大值;最后一个值为 6,对应最后一个切片(右下角)中 3、2、5 和 6 的最大值。本例中,使用步幅 1 的输出矩阵大小为 3,小于原始输入矩阵。通过在卷积后做池化,我们丢弃了一些信息;由于网络不关心模式的精确位置,知道模式是否存在就足够了。

#figx("figures/ch13_13_Fig6.png", "13.6", [滤波器 2 × 2、步幅 1 的最大池化], width: 16.30cm)

一般而言,应用最大池化或平均池化操作后的输出取决于大小为 $P_(h(l)) times P_(w(l))$ 的小网格区域和步幅 $S_((l))$。因此,在第 $l$ 层中应用步幅大于 1 的池化操作后,激活图的高度、宽度和深度可分别计算为 $L_(h(l+1)) = (L_(h(l)) - P_(h(l))) / S_((l)) + 1$、$L_(w(l+1)) = (L_(w(l)) - P_(w(l))) / S_((l)) + 1$ 以及 $L_(d(l+1)) = L_(d(l))$。例如,图 13.6 包含高度 $L_("h0") = 4$、宽度 $L_("w0") = 4$、深度 $L_("d0") = 1$ 的图像,使用高度 $P_("h0") = 2$、宽度 $P_("w0") = 2$、深度 $P_("d0") = 1$ 的滤波器和步幅 $S_0 = 1$,则执行最大池化操作后的输出激活图高度为 $L_("h1") = (L_("h0") - P_("h0")) / S_0 + 1 = 4 - 2 + 1 = 3$,宽度为 $L_("w1") = (L_("w0") - P_("w0")) / S_0 + 1 = 4 - 2 + 1 = 3$,深度为 $L_("d1") = L_("d0") = 1$(未改变)。

然而,如果我们对图 13.6 的相同输入应用步幅 2,输出矩阵维度为 2 × 2,因为执行最大池化操作后的输出激活图高度为 $L_("h1") = (L_("h0") - P_("h0")) / S_0 + 1 = (4 - 2)/2 + 1 = 2$,宽度为 $L_("w1") = (L_("w0") - P_("w0")) / S_0 + 1 = (4 - 2)/2 + 1 = 2$,深度为 $L_("d1") = L_("d0") = 1$(未改变),即池化后输出矩阵的维度减半(图 13.7)。步幅 2 意味着滤波器每次向右移动两列。

#figx("figures/ch13_13_Fig7.png", "13.7", [滤波器 2 × 2、步幅 2 的最大池化], width: 16.30cm)

图 13.8 对前两幅图给出的相同输入图像说明了滤波器(核)为 2 × 2、步幅为 1 的平均池化;唯一区别是现在不是取四个值中的最大值,而是在滤波器边界内计算平均值。对于图 13.8 左上角的前四个值,我们计算四个值(3、3、7、4)的平均值,得到 17/4 = 4.25。滤波器从输入图像左上角到右下角的其余右侧切片对应四个值的平均值也以相同方式计算。

#figx("figures/ch13_13_Fig8.png", "13.8", [滤波器 2 × 2、步幅 1 的平均池化], width: 16.30cm)

图 13.9 说明滤波器大小为 2 × 2、步幅为 2 的平均池化,其中输出是图 13.8 输出的一部分,但没有第 2 列和第 2 行中的元素,因为图 13.9 中使用的步幅为 2。

#figx("figures/ch13_13_Fig9.png", "13.9", [滤波器 2 × 2、步幅 2 的平均池化], width: 16.30cm)

滤波器大小不限于 2 × 2 的维度;它可以是任意大小,但正如上面指出的,最常见的滤波器大小是 2 × 2 维度,不过例如也可以应用大小 6 × 6、8 × 8 或任何其他大小的滤波器。图 13.10 说明最大池化操作中使用大小 3 × 3 的滤波器。本例中,对于对应滤波器边界的前九个值,最大值为 5。图像高度为 $L_("h0") = 5$、宽度为 $L_("w0") = 5$、深度为 $L_("d0") = 1$,使用高度 $P_("h0") = 3$、宽度 $P_("w0") = 3$、深度 $P_("d0") = 1$ 的滤波器和步幅 $S_0 = 1$。因此,执行最大池化操作后的输出激活图高度为 $L_("h1") = (L_("h0") - P_("h0")) / S_0 + 1 = 5 - 3 + 1 = 3$,宽度为 $L_("w1") = (L_("w0") - P_("w0")) / S_0 + 1 = 5 - 3 + 1 = 3$,深度为 $L_("d1") = L_("d0") = 1$(未改变)。

#figx("figures/ch13_13_Fig10.png", "13.10", [滤波器 3 × 3、步幅 1 的最大池化], width: 16.30cm)

池化操作在每个激活图层面上完成,而卷积操作同时使用所有特征图与滤波器组合以产生单个特征值;独立池化在每个特征图上操作以产生其他特征图,这意味着池化不改变特征图数量。简单说,池化创建的层深度与执行池化操作的层深度相同。众多池化操作中,最大池化是最流行的下采样操作,其次是平均池化。由对输入信息应用池化操作的层组成的池化层通常插入连续卷积层之间。卷积层后接池化层用于逐步减小数据表示的空间尺寸(宽度和高度)(Patterson and Gibson 2017)。除了减小表示尺寸外,池化层还有助于控制过拟合。当输入信息为三维(3D 张量)时,池化操作独立作用于输入的每个深度切片,这意味着张量的宽度和高度尺寸减小但深度不变。大多数时候,池化操作在图像的方形网格小块上执行。在 2D-CNN 中,图像内每个像素由其 x 和 y 位置以及表示图像通道(红、绿、蓝)的深度表示。本例中滤波器为 2 × 2 像素。它水平和垂直地在图像上移动。

== 13.5　序列数据 1D 张量的卷积操作

上述卷积操作用于 2D 张量,但也可应用于 1D 张量中的序列数据;不过现在不是从图像张量中提取 2D 小块,而是从序列中提取 1D 小块(子序列)(Chollet and Allaire 2017),如图 13.11 所示。

#figx("figures/ch13_13_Fig11.png", "13.11", [1D 卷积操作如何在数据序列上工作的示意], width: 14.29cm)

这种 1D 卷积操作用于捕获时间关系;因此,它们适合识别序列中的局部模式。由于该操作在每个小块上执行,在序列某个位置学到的模式可以在不同位置更好地被识别。当你感兴趣于从数据集较短(固定长度)的片段中捕获有趣特征,且特征在序列数据中的具体位置不重要时,这种 1D 卷积操作很有用。这种 1D 卷积操作对于处理时间序列数据或分析固定长度周期内的信号数据非常实用。此外,池化操作也可以按图 13.11 中对一维数据卷积操作所示类似方式执行。此外,1D-CNN 与 2D-CNN 不同,因为 1D-CNN 允许使用更大的滤波器尺寸。在 1D-CNN 中,大小 7 或 9 的滤波器仅包含 7 或 9 个特征向量;而在 2D-CNN 中,大小 7 的滤波器将包含 49 个特征向量,使其成为非常宽的选择。

== 13.6　CNN 的动机

前两章研究的前馈网络或全连接网络使用图像的所有信息作为输入。这意味着如果有 9500 × 8800 像素的图像,输入的维度应为 83,600,000 像素,因为该拓扑使用完整图像的堆叠信息作为输入,这在计算上非常昂贵。然而,通过应用卷积和池化,CNN 显著降低图像维度,而不会相关地丢失关键信息,使其更易处理。对于以图像为输入的 CNN 也优先于前馈网络,因为它们不仅擅长学习特征,而且可扩展到海量数据集,因为 CNN 可以从输入图像中提取边缘等高级特征而不会显著丢失信息。卷积和池化操作如何包含在深度学习训练过程中如图 13.12 所示。图 13.12 显示,大多数时候卷积层由三个阶段组成:首先对输入应用卷积操作,随后是非线性变换(如 ReLU、双曲正切或其他激活函数);然后应用池化操作。使用该卷积层,我们在不相关丢失信息的情况下显著减小输入尺寸。卷积层通过在每个图像上传递许多滤波器来拾取图像的不同信号,这对于在丢失关键信息的情况下减小原始图像(输入)尺寸很关键,而在早期卷积层中我们捕获图像中的边缘。应用卷积层的 CNN 可扩展且鲁棒,因为它学习特征空间的不同部分。需要指出,CNN 的输入不限于二维张量,可以是一维、二维、三维或更多维。

#figx("figures/ch13_13_Fig12.png", "13.12", [由卷积操作、ReLU 非线性变换和池化操作组成的卷积层用于减少输入数据的示意], width: 16.30cm)

第一个卷积层的输出后面可以跟更多卷积层,或者其输出可以直接堆叠(展平)以用作前馈网络的输入,如图 13.13 所示。

// CeTZ 重绘:图 13.13 卷积神经网络结构（中文标注，对照原图 ch13_13_Fig13.png）
#import "@preview/cetz:0.5.3": canvas, draw

#figc({
  canvas(length: 0.95cm, {
    import draw: *
    // 输入图像平面
    line((-7.0, 2.0), (-5.7, 2.65), (-5.7, -1.15), (-7.0, -1.8), close: true,
      fill: rgb("#eef5e3"), stroke: rgb("#6b8e4e"), thickness: 1.0pt)
    line((-6.75, 1.5), (-6.2, 1.5), (-6.1, 0.7), (-6.45, -0.2), (-6.2, -1.0),
      stroke: rgb("#c49a23"), thickness: 1.2pt)
    line((-6.55, 1.15), (-6.1, 0.55), stroke: rgb("#6b8e4e"), thickness: 1.2pt)
    line((-6.4, 0.25), (-5.98, -0.35), stroke: rgb("#6b8e4e"), thickness: 1.2pt)
    content((-6.35, 3.15), text(size: 8.5pt, weight: "bold", fill: rgb("#1f4e79"))[输入图像])
    // 卷积 + ReLU 特征块
    let fboxes = ((-4.55, 1.65, 0.95, 2.4), (-3.75, 1.4, 0.95, 2.1))
    for (x, y, w, h) in fboxes {
      line((x, y), (x + w, y + 0.45), (x + w, y - h + 0.45), (x, y - h), close: true,
        fill: rgb("#dbe8f4"), stroke: rgb("#4678a8"), thickness: 0.9pt)
    }
    // 省略号
    content((-2.75, 0.25), text(size: 15pt, fill: rgb("#555555"))[...])
    // 池化块
    line((-2.15, 1.35), (-1.15, 1.75), (-1.15, -0.95), (-2.15, -1.35), close: true,
      fill: rgb("#dcefe5"), stroke: rgb("#3d7f65"), thickness: 0.9pt)
    line((-1.95, 1.0), (-1.45, 1.2), (-1.45, -0.55), (-1.95, -0.75), close: true,
      fill: none, stroke: rgb("#3d7f65"), thickness: 0.6pt)
    // 展平长条
    for k in range(6) {
      let yy = 1.15 - k * 0.48
      line((0.15, yy), (0.75, yy), (0.75, yy - 0.3), (0.15, yy - 0.3), close: true,
        fill: rgb("#f2e6d8"), stroke: rgb("#9c6b3c"), thickness: 0.7pt)
    }
    // 全连接层
    let fc1 = (1.65, 1.1, 0.55, 0.0, -0.55, -1.1)
    let fc2 = (3.0, 1.25, 0.65, 0.05, -0.55, -1.15)
    for ya in fc1 {
      for yb in fc2 {
        line((1.85, ya), (2.80, yb), stroke: rgb("#b0b0b0").transparentize(25%), thickness: 0.35pt)
      }
    }
    for y in fc1 {
      circle((1.65, y), radius: 0.16, fill: rgb("#eef3fa"), stroke: rgb("#4678a8"), thickness: 0.7pt)
      line((0.85, y), (1.49, y), stroke: rgb("#b0b0b0").transparentize(25%), thickness: 0.35pt)
    }
    for y in fc2 {
      circle((3.0, y), radius: 0.16, fill: rgb("#dcefe5"), stroke: rgb("#3d7f65"), thickness: 0.7pt)
    }
    // 输出类别
    let outs = ([小麦], [玉米], [番茄], [⋮], [牛油果])
    for k in range(5) {
      let y = 1.45 - k * 0.66
      line((3.25, y), (4.15, y), stroke: rgb("#666666"), thickness: 0.55pt, mark: (end: "stealth"))
      content((4.68, y), text(size: 7.6pt)[#outs.at(k)])
    }
    content((4.55, 3.15), text(size: 8.5pt, weight: "bold", fill: rgb("#1f4e79"))[Softmax 分类])
    // 阶段说明
    let stage(x, txt) = {
      line((x - 0.65, -2.25), (x + 0.65, -2.25), stroke: rgb("#1f4e79"), thickness: 0.8pt)
      content((x, -2.72), text(size: 7.8pt, fill: rgb("#1f4e79"))[#txt])
    }
    stage(-6.35, [输入])
    stage(-3.9, [卷积 + ReLU])
    stage(-1.55, [池化])
    stage(0.5, [展平])
    stage(2.3, [全连接])
    stage(4.6, [分类])
    content((-2.65, -3.55), text(size: 8pt, weight: "bold")[特征学习])
    content((3.65, -3.55), text(size: 8pt, weight: "bold")[分类])
  })
}, "13.13", [卷积神经网络])

与其他机器学习算法相比,CNN 需要更少预处理,因为卷积层(卷积 + 非线性变换 + 池化)使得更高效地过滤噪声并捕获输入的空间和时间依赖成为可能。CNN 还提供更高效的拟合,因为它们由于输入尺寸减小而减少了需要估计的参数数量,并允许参数共享,还因为输入仅连接到部分神经元。此外,CNN 允许在许多情况下重用权重,这促进了即使数据集不是很大时的训练过程。图 13.13 表明,根据输入(图像)的复杂性,卷积层数可以多于一个以更精确地捕获低级细节,但计算资源肯定需要增加。图 13.13 还显示,在执行卷积层后,最后一个卷积层的输出被展平为列向量(堆叠为一个长向量),并馈入用于回归或分类目的的典型前馈深度神经网络;每次训练迭代都应用反向传播。

== 13.7　为什么处理图像时 CNN 优于前馈深度神经网络?

为解释为什么之前章节(第 10、11 和 12 章)研究的前馈网络不是处理图像的最佳选择,假设输入是 RGB 格式图像,即 256 × 256 × 3 像素的 3D 张量。这意味着对三种颜色(红、绿、蓝)中的每一种都有一个维度 256 × 256 的矩阵。将 3D 张量堆叠到 1D 张量意味着输入由 196,608 列组成,这需要为前馈网络(也称为全连接深度神经网络)第一个隐藏层中的每个节点学习相同数量的权重(参数)。假设第一个隐藏层使用 300 个神经元,这意味着仅第一个隐藏层就需要估计 58,982,400.00 个权重,这在计算上要求很高。然而,需要估计的参数数量越大,为避免过拟合应使用的训练集越大,这当然增加了训练过程所需计算资源。另一方面,有证据表明 CNN 至多需要前馈深度网络所需参数的一半,并显著提高准确率、减少训练时间。还有证据表明前馈深度神经网络在添加 5 个隐藏层后大多数时候不会显著提高准确率,而 CNN 可以通过添加更多隐藏层继续提高预测准确率;因此,有一些 CNN 应用使用多达 150 个隐藏层。前馈深度神经网络的另一个缺点是没有利用结构信息(像素之间的相关性),因为处理这些网络时,图像的 3D 张量格式被转换为线性 1D 张量,导致这种结构信息丢失。图 13.14 显示 3D 张量格式图像信息如何转换为线性 1D 张量作为前馈深度神经网络的输入。图 13.14 还显示,深度 = 3(三色)、宽度和高度为 256 像素的 3D 张量格式输入图像产生总大小 256 × 256 × 3 = 196,608 像素的输入。

#figx("figures/ch13_13_Fig14.png", "13.14", [转换为用于全前馈深度神经网络输入的 1D 张量的 3D 张量图像], width: 16.30cm)

由于 CNN 可以在每个深度处理原始 2D 图像,它们能够使用滤波器匹配识别形状并捕获像素之间的相关性。接下来,我们想开发一个机器学习算法,使用维度 256 × 256 × 3 的 3D 格式图像对患病和未患病小麦植株进行自动分类(Varma and Das 2018)。由于我们想在逻辑回归这样的线性模型下开发二分类结局分类器,预测变量(激活前)应为

#eqn(none)[$ z_i = sum_(j = 1)^(upright(196 \, 608)) w_j x_(i j) + b $]

权重 $w_j$（$1 <= j <= 196,608$）可以解释为感兴趣类别(患病植株)的滤波器,因此分类操作可以解释为与输入图像的滤波器匹配,如图 13.15 所示。

#figx("figures/ch13_13_Fig15.png", "13.15", [使用滤波器匹配的分类], width: 16.30cm)

使用滤波器匹配对线性滤波的这种解释证明有可能改进系统,但不是使用试图匹配整个图像的滤波器,而是可以使用较小的滤波器来尝试匹配图像局部区域中的物体。这具有以下优点:(a) 较小滤波器需要较小滤波器尺寸,因此参数更少;(b) 即使被检测物体在图像中移动,仍可使用同一滤波器,这带来平移不变性(Varma and Das 2018)。这是 CNN 背后的主要思想,如图 13.16 所示。特定层中滤波器数量增加会增加到下一层中特征图(即深度)的数量,而下一层中特征图数量取决于上一层卷积操作使用的滤波器数量。因此,不同隐藏层中特征图数量可能不同。需要注意,早期层中的滤波器捕获原始形状(垂直和水平边缘、角、点等),而后期层中的滤波器可捕获更复杂的组合。

#figx("figures/ch13_13_Fig16.png", "13.16", [CNN 中局部滤波器和特征图的说明], width: 16.30cm)

与 CNN 相关的重要问题在图 13.16 的 (a) 至 (d) 部分中解释。

图 13.16 的 (a) 部分试图解释前馈深度神经网络中滤波器匹配与 CNN 之间的关键差异。前馈深度神经网络使用比 CNN 更大的滤波器;CNN 滤波器保持深度尺寸,但高度和宽度小于原始图像的高度和宽度。这在图 13.16 的 (a) 部分中说明,其中对 256 × 256 × 3 的图像使用大小 7 × 7 × 3 的滤波器。

图 13.16 的 (b) 部分示例了使用 CNN 的滤波器匹配操作,我们可以清楚看到匹配过程是局部完成的,即在图像的小块或重叠小块中完成。滤波器匹配通过以下方程计算激活前($z_i$)和激活($y_i$)值来完成。这在滤波器的每个位置执行。

#eqn("13.1")[$ z_i = sum_(j = 1)^147 w_j x_(i j) + b $]

#eqn("13.2")[$ y_i = g (z_i) $]

方程 (13.1) 和 (13.2) 中的像素值 $x_(i j)$, $i = 1, 2, dots, 147$,称为局部感受野,对应图像大小 7 × 7 × 3 的局部小块,并随着滤波器在整幅图像上垂直和水平滑动而变化。滤波器只有 7 × 7 × 3 + 1 = 148 个参数,比图 13.15 给出的前馈深度神经网络所需的 256 × 256 × 3 + 1 = 196,609 个参数少得多。所需参数数量的这种减少是由于在 CNN 下参数是共享的。每次使用的局部图像小块以及滤波器都是 3D 张量结构,但方程 (13.1) 的乘法操作使用两个张量展平后的向量化版本(Varma and Das 2018)。卷积操作产生比全连接网络稀疏得多的神经网络。

滤波器在图像上移动,如图 13.16 的 (c) 部分所示,并在每个位置用方程 (13.1) 计算新的 $z_i$ 值,产生大小 250 × 250 的输出矩阵。该输出矩阵称为特征图(或激活图)。卷积就是这一操作的名字,它在将滤波器在图像上滑动的每个位置计算点积。特征图中的所有节点被调节为在输入层图像不同位置检测相同特征,因为特征图中所有节点使用相同滤波器。这意味着 CNN 能够不管物体在图像中的位置而检测物体;因此,CNN 具有平移不变性性质(Varma and Das 2018)。

上述例子说明了 CNN 如何使用单个滤波器工作,并能够捕获或检测输入图像中的单个模式。因此,我们需要添加更多滤波器来检测许多模式,每个滤波器产生自己的特征图,如图 13.16 的 (d) 部分所示。例如,特征图 1 只能检测垂直边缘,而特征图 2 只能检测水平边缘。这意味着隐藏 CNN 由特征图堆叠组成。

在前馈深度神经网络中,整个输入平面跨越滤波器,寻找跨越整幅图像的模式。另一方面,CNN 使用较小滤波器检测较小形状,并层次化地构建为更大形状和物体,以更详细地捕获图像信息。这是实用的,因为现实世界图像由很少跨越整幅图像的较小模式构建。得益于平移不变性性质,任何形状都可不管其在图像平面中的位置而被检测。

图 13.17 还对比了前馈深度神经网络与 CNN。图 13.17 顶部显示输入图像和第一个隐藏层中的神经元;当检测到图像中特定模式时,一个神经元被激活,但每个神经元寻找特定模式。另一方面,在 CNN 中,隐藏层的每个神经元被一个具有多个子神经元的特征图替换。使用局部滤波器计算激活图中每个子神经元的激活值,它在图像不同部分寻找相同模式。因此,在 CNN 中需要与在前馈深度神经网络中神经元数量一样多的特征图。图 13.17 还显示,使用 CNN 的算法中权重数量显著减少,代价是神经元数量增加。然而,神经元数量增加增加了所需计算资源,但这是我们在训练过程中需要减少需要估计参数数量所付出的代价(Varma and Das 2018)。

#figx("figures/ch13_13_Fig17.png", "13.17", [CNN 与深度前馈网络之间的关系], width: 12.41cm)

图 13.18 说明如何使用卷积操作在深度神经网络中实施多于一个隐藏层。从图中可以看到,这几乎与在输入层和第一个隐藏层之间执行卷积操作时相同。图 13.18 还显示,添加的第二个卷积隐藏层包含十个特征图,每个特征图由大小 7 × 7 × 10 的滤波器生成,第二个隐藏层的深度继承自第一个隐藏层;因此,这不是自由参数。在 CNN 中,初始隐藏层能够检测简单形状,这使后续层能够检测更复杂的形状。但要成功实施 CNN,我们需要调优:(a) 每个隐藏层所需的特征图数量(滤波器数量);(b) 滤波器大小;(c) 步幅大小(Varma and Das 2018)。

#figx("figures/ch13_13_Fig18.png", "13.18", [具有多个隐藏层的 CNN], width: 16.30cm)

== 13.8　说明性示例

=== 玉米的 CNN 示例

该数据集包含 101 个玉米品系,每个品系在两个环境(FLAT5I 和 BED2I)中研究,并用 101 个标记进行基因分型。第一个示例将使用一维 CNN,它们有助于捕获基因组标记之间的空间关系以及时间序列数据中的关系。

表型信息包含三列:一列用于环境(Env),另一列用于基因型(GID),最后一列用于籽粒产量(Yield):

```
> head(Pheno)
 GID Env Yield
1 GID7459918 FLAT5I 5.481080
2 GID7461686 FLAT5I 6.395386
3 GID7462121 FLAT5I 6.633570
4 GID7462462 FLAT5I 5.358746
5 GID7624708 FLAT5I 6.281305
6 GID7624898 FLAT5I 6.746165
```

使用 `tail()` 命令,我们可以看到数据集的最后六个观测:

```
> tail(Pheno)
 GID Env Yield
197 GID8057500 BED2I 4.658421
198 GID8057905 BED2I 5.235285
199 GID8058141 BED2I 4.768317
200 GID8058432 BED2I 4.899983
201 GID8059034 BED2I 4.820649
202 GID8059268 BED2I 5.097920
```

从中可以看到有 202 个观测和 101 个基因型,且每个基因型在两个环境中测定,如下所示。

```
> Env=unique(Pheno$Env)
> Env
[1] FLAT5I BED2I
Levels: FLAT5I BED2I
```

然后,使用以下代码行创建设计矩阵。

```
Z.E<-model.matrix(~0 + as.factor(Pheno$Env))
Z.G<-model.matrix(~0 + as.factor(Pheno$GID))
Z.G=Z.G%*%Markers_Final
```

接下来,使用以下代码行通过 BMTME 包创建训练—测试集:

```
pheno <- data.frame(GID =Pheno[, 1], Env =Pheno[, 2],
  Response =Pheno[, 3])
CrossV <- CV.KFold(Pheno, DataSetID = 'GID', K = 5, set_seed = 123)
```

然后我们选择响应变量并创建输入信息矩阵:

```
y=(Pheno[, 3])
X=cbind(Z.E,Z.G)
```

整个数据集包含 202 个观测,输入信息包含 103 个自变量。

从这个输出和输入信息($y$, $X$)中,我们提取了 161 个观测的训练样本用于训练($y_("trn")$, $X_("trn")$),其余观测用于测试($y_("tst")$, $X_("tst")$)。使用该输出和输入,下面展示基本的 1D CNN(1D-CNN),它由堆叠 `layer_conv_1d()` 和 `layer_max_pooling_1d` 组成。1D-CNN 实现中的基本差异在于模型指定,如下给出。

```
######Specification of the 1D-CNN model##############
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_conv_1d(filters=32, kernel_size=5, activation ="relu", input_shape=c(NULL, dim(X_trn)[2],1)) %>%
 layer_max_pooling_1d(pool_size =2) %>%
 layer_conv_1d(filters=64, kernel_size=5, activation ="relu") %>%
 layer_max_pooling_1d(pool_size =4, strides=1) %>%
 layer_conv_1d(filters=64, kernel_size=5, activation ="relu") %>%
 layer_max_pooling_1d(pool_size =6,strides=2) %>%
 layer_flatten() %>%
 layer_dense(units =500 , activation ="relu") %>%
 layer_dropout(rate =0) %>%
 layer_dense(units =1)
 summary(model_Sec)
```

如上所述,`layer_conv_1d()` 用于指定一维 CNN 的隐藏层,它需要二维输入,其中第一维是训练集中自变量数量,第二维是空间维度。然后在该层内部需要指定:滤波器数量、激活函数、核大小和步幅(默认为 1)。滤波器数量和核大小应由用户指定或调优。在 `layer_conv_1d()` 之后,使用 `layer_max_pooling_1d()` 函数添加池化层,它需要池化大小和步幅参数作为输入,池化层步幅默认等于 2。池化大小应由用户指定,本例中值 3、5 或 7 很常见。该方案与图 13.12 中给出的一致,图 13.12 说明卷积层由卷积操作、ReLU 非线性变换和池化操作组成以减少输入数据。然而,卷积操作后的 ReLU 和池化操作不是强制的。本例指定三个卷积层,它们之间的唯一差异是滤波器数量、激活函数类型、池化大小以及每个卷积层中指定的步幅。在第三个卷积层之后,使用 `layer_flatten()` 函数指定展平层,它将张量重塑为形状等于张量包含元素数量(不包括批量维度)。该层之后的层是全连接的,如同前馈神经网络中研究的层;第一层包含 500 个 units,输出层只有一个单元,因为我们要预测连续结局。注意 1D-CNN 独立处理输入小块,因为它们对时间步的顺序不敏感。

下面是 1D-CNN 模型的摘要。

由于输入有 103 个时间点,且第一个卷积层使用 32 个滤波器,该层输出为 (103 − 5 + 1) = 99 个时间点和 32 个滤波器,因为默认情况下该卷积操作的步幅 = 1。因此,该层所需参数数量等于 (32 + 1) × 5 = 192。然后对于第一次最大池化操作,输出包含 (99 − 2)/2 + 1 = 49 个时间点,深度为 32;由于不受池化操作影响,这里和所有最大池化操作中没有需要估计的参数(图 13.19)。对于第二个卷积操作,所需时间点等于 (49 − 5) + 1 = 45,深度等于 64,因为这是为该卷积操作指定的滤波器数。第二个卷积操作需要 32 × 5 × 64 + 64 = 10,304 个参数需要估计。对于第二个池化层,输出保持相同的 64 个滤波器作为深度,但时间点数量现在等于 (45 − 4)/1 + 1 = 42,因为现在步幅 = 1(图 13.19)。第三个卷积层有 64 个滤波器,因为这是为该层指定的值,但输出的时间点数量现在等于 (42 − 5) + 1 = 38;对于该操作,需要估计的参数数量等于 64 × 5 × 64 + 64 = 20,544(图 13.19)。然后第三次池化操作需要 (38 − 6)/2 + 1 = 17 个时间点,因为步幅等于 2,池化大小等于 6。然后展平层堆叠第三个池化层的最终输出;因此它产生 17 × 64 = 1088 的输出。由于在第一个前馈神经网络中我们特别使用了 500 个神经元,需要估计的参数数量等于 500 × (1088 + 1) = 544,500。最后,在前馈深度神经网络的输出层中需要 501 个参数,因为需要估计 500 个权重 + 1 个截距(图 13.19)。

#figx("figures/ch13_13_Fig19.png", "13.19", [具有三个卷积层和两个前馈神经网络层的 1D-CNN 摘要], width: 16.30cm)

下面给出在 1D-CNN 下实施网格搜索以调优所需超参数所需的标志。以下代码创建标志;该代码称为 `Code_Tuning_With_Flags_CNN_1D_1HL_2CHL.R`。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",32),
 flag_integer("Epoch1",500),
 flag_numeric("learning_rate", 0.001),
 flag_integer("filters",64),
 flag_numeric("KernelS", 3),
 flag_numeric("PoolS", 2),
 flag_numeric("val_split",0.2))
####b) Defining the DNN model
build_model<-function() {
model <- keras_model_sequential()
model %>%
 layer_conv_1d(filters=FLAGS$filters, kernel_size=FLAGS$KernelS, activation =FLAGS$activation1,input_shape=c(dim(X_trII)[2],1)) %>%
 layer_max_pooling_1d(pool_size =FLAGS$PoolS) %>%
 layer_conv_1d(filters=FLAGS$filters, kernel_size=FLAGS$KernelS, activation =FLAGS$activation1) %>%
 layer_max_pooling_1d(pool_size =FLAGS$PoolS) %>%
 layer_flatten() %>%
 layer_dense(units=FLAGS$units , activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =1)
#####c) Compiling the DNN model
model %>% compile(
 loss = "mse",
 optimizer =optimizer_adam(lr=FLAGS$learning_rate),
 metrics = c("mse"))
model}
model<-build_model()
model %>% summary()
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
early_stop <- callback_early_stopping(monitor = "val_loss",mode='min',patience =50)
###########d) Fitting the DNN model#################
model_Final<-build_model()
model_fit_Final<-model_Final %>% fit(
 X_trII, y_trII,
 epochs =FLAGS$Epoch1, batch_size =FLAGS$batchsize1,
 shuffled=F,
 validation_split =FLAGS$val_split,
 verbose=0,callbacks = list(early_stop,print_dot_callback))
```

在 a) 中给出滤波器数量、核大小、池化大小等的默认标志值。在 b) 中定义 DNN 模型,并将标志参数纳入 DNN 模型。但不是像前馈网络那样只指定全连接层(`layer_dense`),我们首先指定卷积层及其后的池化层,全连接层在末尾。但在指定全连接层之前,指定展平层将输入从 2D 或更高维张量转换为向量(一维张量)。全连接层的指定与之前研究的所有前馈网络完全相同;新增部分是卷积层的指定。该代码中卷积层仅在一维中指定;因此,用于拟合该 DNN 模型的 Keras 函数是 `layer_conv_1d()`,而池化过程使用 `layer_max_pooling_1d()` 函数。一维卷积层接受形状为 (样本, 时间特征) 的 2D 张量作为输入,并返回一个 2D 张量。

第一轴是时间轴上的 1D 窗口(小块),第二轴是输入张量(Chollet and Allaire 2017)。一维 CNN 可以识别序列中的时间模式,由于在每个子序列(窗口或小块)上执行相同输入变换,在序列特定位置学到的模式之后可在不同位置被识别,使一维 CNN 具有平移不变性(针对时间平移)。一维 CNN 对时间步顺序不敏感(超出卷积窗口大小的部分),因为它们独立处理输入小块(子序列);因此,当序列的整体顺序对时间模式处理没有根本意义时,它们应是良好选择。本例中指定两个卷积层;因此,上述代码(b 部分)在深度学习模型指定中出现两次 `layer_conv_1d()` 和 `layer_max_pooling_1d()`,位于展平层 `layer_flatten()` 之前。然而,要指定的卷积层数取决于具体问题,可以使用多于一个。展平层后的全连接层数也可以多于一个。最后,需要提到,在输出层中我们只指定一个神经元而未指定激活函数,因为要预测连续结局,默认将使用线性激活函数。对于除输出层外的所有激活函数,我们指定 relu 激活函数以捕获非线性模式。一维 CNN 的 `input_shape` 需要二维输入;因此我们将第一维指定为设计矩阵(X)的列数和 1,因为我们只有一维数据。在一维 CNN 中,使用核大小 7 或 9 很实用。

在代码的 c) 部分,模型用损失函数编译,并使用均方误差(MSE)作为指标。由于要预测的响应是连续的,这里也指定 `optimizer_adam()` 作为优化器。在 d) 部分,使用标志(a 部分)中指定的 epoch 数、批量大小和验证集比例拟合模型。本例中拟合过程使用早停方法完成。

上述名为 `Code_Tuning_With_Flags_CNN_1D_1HL_2CHL.R` 的代码在附录 1 给出的代码中。附录 1 给出的代码使用 tfruns 库(Allaire 2018)和 `tuning_run()` 函数执行网格搜索。实施的网格搜索如下所示。

```
 runs.sp<-tuning_run("Code_Tuning_With_Flags_00_CNN_1D_3HL_3CHL.R",runs_dir= '_tuningE1',flags=list(dropout1= c(0,0.05),
  units = seq(dim(X)[2]/2,2*dim(X)[2],40),
  activation1=("relu"),
  batchsize1=c(32),
  Epoch1=c(500),
  learning_rate=c(0.001),
  filters=c(32,64),
  KernelS=c(3),
  PoolS=c(1),
  val_split=c(0.2)),sample=1,confirm=FALSE,echo =F)
```

网格搜索由 16 种超参数组合组成:两个 dropout 值、四个 units 和两个滤波器值,其余超参数只有一个值。附录 1 给出的代码运行五折,每次使用四折训练,其余用于测试。预测性能以 MSE 和平均反正切绝对百分比误差(MAAPE)报告,因为我们要预测的结局是连续的。表 13.3 表明两个环境中的预测性能相似。

#tabx("13.3", [前馈深度神经网络部分不同隐藏层(HL)值和不同隐藏卷积层(HCL)数下、采用五外层折交叉验证的预测性能], {
table(columns: (0.55fr, 0.55fr, 1.37fr, 0.95fr, 0.95fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[HL]],
    table.cell(align: left + horizon)[#text(weight: "bold")[HCL]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: center + horizon)[1.0864],
  table.cell(align: center + horizon)[0.1819],
  table.cell(align: center + horizon)[0.1319],
  table.cell(align: center + horizon)[0.0111],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: center + horizon)[1.0869],
  table.cell(align: center + horizon)[0.2357],
  table.cell(align: center + horizon)[0.1904],
  table.cell(align: center + horizon)[0.0213],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: center + horizon)[0.3906],
  table.cell(align: center + horizon)[0.0375],
  table.cell(align: center + horizon)[0.0737],
  table.cell(align: center + horizon)[0.0036],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: center + horizon)[0.2979],
  table.cell(align: center + horizon)[0.0578],
  table.cell(align: center + horizon)[0.0922],
  table.cell(align: center + horizon)[0.0092],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: center + horizon)[0.4612],
  table.cell(align: center + horizon)[0.0563],
  table.cell(align: center + horizon)[0.0814],
  table.cell(align: center + horizon)[0.0049],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: center + horizon)[0.2719],
  table.cell(align: center + horizon)[0.0639],
  table.cell(align: center + horizon)[0.0845],
  table.cell(align: center + horizon)[0.0091],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: center + horizon)[0.4316],
  table.cell(align: center + horizon)[0.0148],
  table.cell(align: center + horizon)[0.0797],
  table.cell(align: center + horizon)[0.0016],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: center + horizon)[0.2145],
  table.cell(align: center + horizon)[0.0331],
  table.cell(align: center + horizon)[0.079],
  table.cell(align: center + horizon)[0.0047],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: center + horizon)[0.4604],
  table.cell(align: center + horizon)[0.0387],
  table.cell(align: center + horizon)[0.0814],
  table.cell(align: center + horizon)[0.0061],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: center + horizon)[0.2167],
  table.cell(align: center + horizon)[0.0435],
  table.cell(align: center + horizon)[0.0767],
  table.cell(align: center + horizon)[0.0073],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: center + horizon)[15.1851],
  table.cell(align: center + horizon)[14.8425],
  table.cell(align: center + horizon)[0.3065],
  table.cell(align: center + horizon)[0.2428],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: center + horizon)[8.2881],
  table.cell(align: center + horizon)[8.0526],
  table.cell(align: center + horizon)[0.321],
  table.cell(align: center + horizon)[0.2357],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: center + horizon)[0.4575],
  table.cell(align: center + horizon)[0.0495],
  table.cell(align: center + horizon)[0.0862],
  table.cell(align: center + horizon)[0.0064],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: center + horizon)[0.169],
  table.cell(align: center + horizon)[0.0273],
  table.cell(align: center + horizon)[0.0697],
  table.cell(align: center + horizon)[0.0075],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: center + horizon)[0.68],
  table.cell(align: center + horizon)[0.0839],
  table.cell(align: center + horizon)[0.1007],
  table.cell(align: center + horizon)[0.0081],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: center + horizon)[0.2333],
  table.cell(align: center + horizon)[0.0282],
  table.cell(align: center + horizon)[0.0819],
  table.cell(align: center + horizon)[0.0052],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: center + horizon)[0.5161],
  table.cell(align: center + horizon)[0.0375],
  table.cell(align: center + horizon)[0.0838],
  table.cell(align: center + horizon)[0.0053],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: center + horizon)[0.2663],
  table.cell(align: center + horizon)[0.0572],
  table.cell(align: center + horizon)[0.0878],
  table.cell(align: center + horizon)[0.0095],
)
}, size: 7.8pt, long: false)

== 13.9　2D 卷积示例

实施 2D-CNN 要求每个观测的输入至少为 2D 格式。因此,这些 CNN 有助于捕获输入数据中的空间关系;所以,当使用图像信息作为输入时它们最流行。在基因组选择背景下,输入数据(SNP)不是这种 2D 格式;因此,为使用 2D-CNN,开发了一组编码方法来克服这些限制。我们使用独热编码,即简单地将三种 SNP 基因型重新编码为三个 0/1 虚拟变量。使用该方法,可以在第一层中使用非线性激活函数对非线性关系建模。在独热编码下,每个标记由一个三维向量表示,在某个基因型索引处为 1,其余设为 0。为说明这一点,假设基因型 \[AA, Aa, aa\] 分别表示为 \[1, 0, 0\]、\[0, 1, 0\] 和 \[0, 0, 1\](图 13.20)。Liu 等(2019)、Bellot 等(2018)以及 Pérez-Enciso and Zingaretti(2019)使用了该方法,但 Liu 等(2019)还使用考虑缺失值的独热编码;输入向量是四维的,因为额外维度用于容纳缺失值。

#figx("figures/ch13_13_Fig20.png", "13.20", [基因型经独热编码的 CNN。A 表示纯合子,a 为参考纯合子,Aa 为杂合子。经两个 CNN 层处理的特征随后传递到输出处理块,其中包含展平层和全连接层], width: 16.30cm)

在解释实施 2D-CNN 的基本问题之前,我们注意将使用与说明 1D-CNN 相同的数据集,它包含 202 个观测;输入信息包含 101 个自变量,但区别在于现在为每个观测创建一个二维矩阵。这意味着每个观测输入高度为 101、宽度等于 3,等价于 101 × 3 的图像。

同样从输出和输入信息($y$, $X$)中,我们提取了包含 161 个观测的训练集($y_("trn")$, $X_("trn")$)和包含 41 个观测的测试集($y_("tst")$, $X_("tst")$)。下面展示如何通过堆叠 `layer_conv_2d()` 和 `layer_max_pooling_2d` 层实施 2D-CNN。

```
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_conv_2d(filters=32, kernel_size=c(3,3), activation ="relu", input_shape=c(dim(X_trn)[2], dim(X_trn)[3], dim(X_trn)[4])) %>%
 layer_max_pooling_2d(pool_size =c(5,1), strides =2) %>%
 layer_conv_2d(filters=64,kernel_size=c(3,1), activation ="relu") %>%
 layer_max_pooling_2d(pool_size =c(3,1), strides=3) %>%
 layer_conv_2d(filters=128, kernel_size=c(3,1), activation ="relu") %>%
 layer_max_pooling_2d(pool_size =c(2,1)) %>%
 layer_flatten() %>%
 layer_dense(units =384, activation ="relu",kernel_regularizer=regularizer_l2(0.001)) %>%
 layer_dropout(rate =0) %>%
 layer_dense(units =1)
 summary(model_Sec)
```

如上所述,2D-CNN 由堆叠 `layer_conv_2d()` 和 `layer_max_pooling_2d()` 组成。`layer_conv_2d()` 至少需要三个参数:滤波器数量、核大小、激活函数和输入形状(至少对第一个卷积层)。所有三个参数都需要用户指定;关于核大小,用户需要指定核的高度和宽度,它们可以不同。激活函数可以是深度学习中存在的任何函数,但大多数时候 CNN 中使用 ReLU 激活函数。关于 2D-CNN 的 `input_shape`,它需要是三维的:第一应为高度(本例中 101),第二为宽度(本例中 3),最后为图像或输入的深度(本例中 1)。

对于 `layer_max_pooling_2d()`,至少需要两个输入:一个是将被池化的小块的高度和宽度,第二个是步幅大小。本例中一个 `layer_conv_2d()` 后跟一个 `layer_max_pooling_2d()`,它们组成一个卷积层;因此,本例中实施三个卷积层,因为 `layer_conv_2d()` 和 `layer_max_pooling_2d()` 出现三次。在最后一个卷积层之后,使用 `layer_flatten()` 展平最后一个 `layer_max_pooling_2d()` 的输出。然后使用一个前馈层,用户为其提供神经元数。最后指定属于前馈层的输出层。图 13.21 给出了上述 2D-CNN 示例 Keras 代码产生的每个卷积层和前馈层的输出形状摘要。

#figx("figures/ch13_13_Fig21.png", "13.21", [具有三个卷积层和两个前馈神经网络层的 2D-CNN 摘要], width: 16.30cm)

由于 2D 输入阶为 101 × 3,且第一个卷积层使用 32 个滤波器,该层输出高度等于 (101 − 3 + 1) = 99,宽度等于 3 − 3 + 1 = 1(因为步幅 = 1),以及 32 个滤波器(用户指定)。该层所需参数数量等于 (32 × 9 + 32) = 320。然后对于第一次最大池化操作,输出宽度为 1,高度等于 (99 − 5)/2 + 1 = 48,深度等于 32。由于不受池化操作影响,这里和所有最大池化操作中没有需要估计的参数(图 13.21)。对于第二个卷积操作,宽度等于 1,高度等于 (48 − 3) + 1 = 46,深度等于 64,因为这是为该卷积操作指定的滤波器数。第二个卷积操作需要 32 × 3 × 64 + 64 = 6208 个参数需要估计。对于第二个池化层,输出保持相同的 64 个滤波器作为深度,加上宽度 1;高度等于 (46 − 3)/3 + 1 = 15,因为现在步幅 = 3(图 13.21)。第三个卷积层有 128 个滤波器,因为这是为该层指定的值,但输出现在宽度等于 1、高度等于 (15 − 3) + 1 = 13,而该操作需要估计的参数数量等于 64 × 3 × 128 + 128 = 24,704(图 13.21)。第三次池化操作宽度也为 1,高度为 (13 − 2)/2 + 1 = 6,因为步幅和池化大小都等于 2。展平层堆叠第三个池化层的最终输出并产生 6 × 128 = 768 的输出。由于在第一个前馈神经网络中我们指定使用 384 个神经元,需要估计的参数数量等于 384 × (768 + 1) = 295,296。最后,在前馈深度神经网络的输出层中需要 385 个参数,因为需要估计 384 个权重 + 1 个截距(图 13.21)。

同样,我们将为调优过程创建标志。以下代码创建 2D-CNN 下的标志,称为 `Code_Tuning_With_Flags_CNN_2D_2HL_1CHL.R`。该代码的细节如下:

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_integer("filters",5),
 flag_integer("KernelS",3),
 flag_integer("PoolS",1),
 flag_numeric("val_split",0.2))
####b) Defining the DNN model
build_model<-function() {
model<-keras_model_sequential()
model %>%
 layer_conv_2d(filters=FLAGS$filters, kernel_size=c(FLAGS$KernelS,FLAGS$KernelS), activation =FLAGS$activation1,input_shape=c(dim(X_trII)[2],dim(X_trII)[3],dim(X_trII)[4])) %>%
 layer_flatten() %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =1)
#####c) Compiling the DNN model
model %>% compile(
 loss = "mse",
 optimizer =optimizer_adam(lr=FLAGS$learning_rate),
 metrics = c("mse"))
model}
model<-build_model()
model %>% summary()
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
early_stop <- callback_early_stopping(monitor = "val_loss",mode='min',patience =50)
###########d) Fitting the DNN model#################
model_Final<-build_model()
model_fit_Final<-model_Final %>% fit(
 X_trII, y_trII,
 epochs =FLAGS$Epoch1, batch_size =FLAGS$batchsize1,
 shuffled=F,
 validation_split =FLAGS$val_split,
 verbose=0,callbacks = list(early_stop,print_dot_callback))
```

在上述代码的 a) 部分给出滤波器数量、核大小、池化大小等的默认标志值。在 b) 中定义具有一个卷积层的 DNN 模型,并在末尾指定两个全连接层。在指定全连接层之前,指定展平层将输入从 2D 或更高维张量转换为向量(一维张量)。全连接层的指定与之前研究的所有前馈网络和 1D-CNN 完全相同;新增部分是 2D 张量中卷积层的指定。现在我们使用 `layer_conv_2d()` 函数指定 2D 卷积,使用 `layer_max_pooling_2d()` 函数指定最大池化。卷积层需要三维输入信息(高度、宽度、深度),不包括批量维度,并返回 3D 张量作为输出(Chollet and Allaire 2017)。2D CNN 也具有平移不变性,因为它们可以识别图像中的局部模式,由于在从原始图像提取的所有小块中执行相同变换,在 2D 张量特定位置学到的模式之后可以在任何位置被识别。如本例所述,在展平层 `layer_flatten()` 之前使用 `layer_conv_2d()` 和 `layer_max_pooling_2d()` 指定了一个卷积层(见代码 b 部分);然而,用户可以根据手头问题实施多于一个卷积层和全连接层。本例中输出层只指定一个神经元,因为我们要预测连续结局。除输出层外,我们使用 ReLU 激活函数捕获非线性模式。我们在 `input_shape()` 函数中指定 3D 张量,第一个参数表示高度,第二个表示宽度,最后一个表示深度。在 2D CNN 中,使用核大小 3 × 3 或 5 × 5 非常流行。

在 c) 部分,由于感兴趣结局是连续的,模型使用 MSE 作为损失函数和指标编译,并指定 `optimizer_adam()` 作为优化器。在 d) 部分,使用标志(a 部分)中指定的 epoch 数、批量大小和验证集比例拟合模型。本例中拟合过程使用早停方法完成。

上述代码放在名为 `Code_Tuning_With_Flags_CNN_2D_2HL_2CHL.R` 的文件中,它用于附录 2 中实施具有卷积层的 2D 张量深度神经网络以预测连续响应变量。附录 2 给出的代码使用 tfruns 库(Allaire 2018)和 `tuning_run()` 函数执行网格搜索;实施的网格搜索如下所示。

```
runs.sp<-tuning_run("Code_Tuning_With_Flags_00_CNN_2D_2HL_1CHL.R",runs_dir = '_tuningE1',flags=list(dropout1= c(0,0.05),
   units = seq(dim(X)[2]/2,2*dim(X)[2],40),
   activation1=("relu"),
   batchsize1=c(32),
   Epoch1=c(500),
   learning_rate=c(0.001),
   filters=c(32,64),
   KernelS=c(3),
   PoolS=c(1),    val_split=c(0.2)),sample=1,confirm=FALSE,echo =F)
```

网格搜索由 16 种超参数组合组成:两个 dropout 值、四个 units 和两个滤波器值,其余超参数只有一个值。附录 2 给出的代码运行五折,每次使用四折训练,其余用于测试。由于要预测的结局是连续的,预测性能以 MSE 和 MAAPE 报告。表 13.4 显示两个环境中的预测性能相似。

#tabx("13.4", [2D-CNN 下具有一个隐藏卷积层(HCL)以及全连接层中 1、2 和 3 个隐藏层(HL)时的预测性能,实施了五外层折交叉验证], {
table(columns: (1.37fr, 0.55fr, 0.84fr, 0.84fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[HL]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[1.4724],
  table.cell(align: center + horizon)[0.2758],
  table.cell(align: center + horizon)[0.1616],
  table.cell(align: center + horizon)[0.0163],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[1.2572],
  table.cell(align: center + horizon)[0.2889],
  table.cell(align: center + horizon)[0.2095],
  table.cell(align: center + horizon)[0.0287],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[1.5223],
  table.cell(align: center + horizon)[0.4893],
  table.cell(align: center + horizon)[0.1577],
  table.cell(align: center + horizon)[0.0276],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[1.3068],
  table.cell(align: center + horizon)[0.3928],
  table.cell(align: center + horizon)[0.207],
  table.cell(align: center + horizon)[0.0428],
  table.cell(align: left + horizon)[FLAT5I],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[1.7384],
  table.cell(align: center + horizon)[0.4147],
  table.cell(align: center + horizon)[0.1718],
  table.cell(align: center + horizon)[0.0239],
  table.cell(align: left + horizon)[BED2I],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[1.5394],
  table.cell(align: center + horizon)[0.4565],
  table.cell(align: center + horizon)[0.2271],
  table.cell(align: center + horizon)[0.0396],
)
}, size: 7.8pt, long: false)

表 13.4 表明仅有一个隐藏层时观察到最佳预测,因为隐藏层更多时结果略差。为实施具有一个和三个隐藏层的模型,我们修改了 `Code_Tuning_With_Flags_00_CNN_2D_2HL_2CHL.R` 以及附录 2 代码中的隐藏层数。

最后,如前所述,CNN 可以捕获基因组标记之间的空间结构,因此这些深度神经网络方法已被一些作者应用于基因组选择,如 Liu 等(2019)、Bellot 等(2018)、Pérez-Enciso and Zingaretti(2019)、Ma 等(2018)、Zou 等(2019)和 Waldmann 等(2020)。但 CNN 相对于统计基因组选择模型的优越性是适度的,并且调优这些 CNN 需要大量时间。在基因组学中,大多数应用涉及功能基因组学,例子包括预测 DNA 和 RNA 结合蛋白以及增强子和顺式调控区域的序列特异性、甲基化状态、基因表达和剪接控制(Waldmann et al. 2020)。当应用于调控基因组学并直接改编自现代计算机视觉和自然语言处理应用的架构时,深度学习特别成功。

== 13.10　对深度学习的批评

为结束本章,我们需要提到深度学习的一些问题,以看到同一枚硬币的两面。这很重要,因为媒体将深度学习宣传为能利用数据解决所有关联和预测问题的万灵药,因此无需学习任何其他机器学习或统计学习算法——这完全是错误的。下面我们提供一些论据,说明为什么认为只需学习深度学习算法而不学其他统计机器学习方法完全错误:(A) 大多数深度学习模型不可解释,当目标是推断(关联)时,简单统计学习方法总是最佳选择;一般而言,基于深度学习的解决方案缺乏数学优雅性,对所得解的解释或对潜在现象的理解很少。(B) 很多时候简单统计机器学习算法(如多元回归或逻辑回归)对所需模型精度就工作得很好。这在一定程度上归因于“没有免费的午餐定理”,该定理指出没有一种模型能对每个问题都有效,因为一个问题的优秀模型的假设可能对另一个问题不成立;也归因于训练集大小,因为训练集越小,深度学习模型性能越差。此外,由于手头数据很多时候具有明显线性模式,没有理由用非线性模型(如多层感知机)解决该问题,这意味着不同问题需要不同的最佳方法。此外,当输入不具有结构且质量不高时,很多时候传统统计机器学习方法就足以获得足够好的预测性能。(C) 大多数传统统计机器学习算法不需要在计算机集群或图形处理器上运行的大规模计算,也不需要需要明智优化算法的复杂调优过程——这些优化算法需要有效初始化和逐步随机梯度学习才能表现合理。(D) 深度学习的许多成功应用仅由强大的经验证据支持,对底层范式的理论理解很少。此外,学习过程中使用的优化高度非凸,并且从理论观点看难以处理。

由于上述原因,Rami(2017)指出深度学习是“炼金术”,因为很多时候由于损失函数是非凸函数且仅保证局部最小值,即使花大量时间调优,也不可能或不容易得到合理解决方案。这是真的,因为用于选择超参数的调优方法需要蛮力,其实施由试错过程组成,主要是艺术而少有科学。Le Cun 是深度学习的重要推动者之一,他这样论证深度学习是“炼金术”: “在科学和技术史上,工程人工制品几乎总是先于理论理解:透镜和望远镜先于光学理论,蒸汽机先于热力学,计算机先于计算机科学。为什么?因为理论家会自发研究‘简单’现象,直到具有实际重要性时才会被吸引去研究复杂现象”(Elad 2017)。

然而,深度学习的成功应用可见于许多领域,即使在上文提到的许多问题中,这一工具的力量仍将继续重塑和影响不仅我们的日常生活,还有科学的许多其他领域。因此,重要的是将这一领域的优点引入我们自己的领域,以利用这一强大工具,并帮助提供该领域持续成长、改进和重塑我们日常生活与科学方法所需的强大理论背景。

此外,DL 方法有一些真正好的优点,因为它们可以高效地以原始形式处理自然数据,这是大多数统计机器学习模型无法做到的(Lecun et al. 2015)。DL 还被证明能提供更高准确率的模型,这些模型能高效发现高维数据中的模式,使其适用于多种领域。它们还使得更高效地在同一模型中纳入所有组学数据(代谢组学、蛋白质组学和转录组学)成为可能。然而,在基因组数据集中实施 DL 模型很困难,因为它们通常代表数量非常多的变量和数量很少的样本;但它们也提供了大量设计特定拓扑(深度神经网络)的机会,以更好地处理基因组选择中存在的数据类型。

=== 附录 1

实施具有三个卷积层的 1D-CNN 的代码

```
#setwd("~/Osval/Osval/DL_Phil")
rm(list=ls())
library(BMTME)
library(tensorflow)
library(keras)
library(plyr) ####ply
library(tidyr)
library(dplyr)
library(tfruns)
library(devtools)
options(bitmapType='cairo')
#use_session_with_seed(45)
tensorflow::tf$random$set_seed(45)
#########Loading the data
load("Data_Corn_Toy.RData")
######Phenotypic information
Pheno<-Pheno_Corn_Toy
head(Pheno)
tail(Pheno)
Env=unique(Pheno$Env)
Env
Markers_Final=Markers_Corn_Toy
dim(Markers_Final)
#####Genomic relationship matrix
G=G_Corn_Toy
#################Design matrices#################################
Z.E<-model.matrix(~0 + as.factor(Pheno$Env))
Z.G<-model.matrix(~0 + as.factor(Pheno$GID))
dim(Z.G)
Markers=Markers_Final
Z.G=Z.G%*%Markers
dim(Z.G)
############Selecting the response variable#######################
Y<-as.matrix(phenoMaizeToy[, -c(1, 2)])
####Training testing sets using the BMTME package###############
pheno <- data.frame(GID =Pheno[, 1], Env =Pheno[, 2],
  Response =Pheno[, 3])
CrossV <- CV.KFold(Pheno, DataSetID = 'GID', K = 5, set_seed = 123)
################Function for averaging the predictions############
summary.BMTMECV <- function(results, information= 'compact', digits = 4, ...) {
 results %>%
 group_by(Environment, Trait, Partition) %>%
 summarise(MSE = mean((Predicted-Observed)^2),
  MAAPE = mean(atan(abs(Observed-Predicted)/abs(Observed)))) %>%
 select(Environment, Trait, Partition, MSE, MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Environment, Trait) %>%
 summarise(SE_MAAPE = sd(MAAPE, na.rm = T)/sqrt(n()), MAAPE = mean(MAAPE, na.rm = T),
  SE_MSE = sd(MSE, na.rm = T)/sqrt(n()), MSE = mean(MSE, na.rm = T)) %>%
 select(Environment, Trait, MSE, SE_MSE, MAAPE, SE_MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_MSE <- NA
 presum$SE_MAAPE <- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
#######Final X and y for fitting the model###################
y=(Pheno[, 3])
X=cbind(Z.E,Z.G)
dim(X)
############Outer cross-validation#######################
digits=4
Names_Traits=colnames(Y)
results=data.frame()
t=1
for (o in 1:5){
# o=1
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=X[-tst_set,]
 X_trn=array_reshape(X_trn,dim=c(dim(X_trn)[1],dim(X_trn)[2],1))
 X_tst=X[tst_set,]
 X_tst=array_reshape(X_tst,dim=c(dim(X_tst)[1],dim(X_tst)[2],1))
 y_trn=(y[-tst_set])
 y_tst=(y[tst_set])
 dim(X_trn)
 dim(X_tst)
 ################Inner cross-validation###########################
 X_trII=X_trn
 y_trII=y_trn
 #########Using the tuning_fun function for tuning hyperparameters#####
 runs.sp<-tuning_run("Code_Tuning_With_Flags_00_CNN_1D_1HL_3CHL.R",runs_dir = '_tuningE1',flags=list(dropout1= c(0,0.05),
   units = seq(dim(X)[2]/2,2*dim(X)[2],40),
   activation1=("relu"),
   batchsize1=c(32),
   Epoch1=c(500),
   learning_rate=c(0.001),
   filters=c(32,64),
   KernelS=c(3),
   PoolS=c(1),
   val_split=c(0.2)),sample=1,confirm =FALSE,echo =F)
 # Ordering in decreasing order the prediction performance in the grid
 #runs=runs.sp[order(runs.sp$metric_val_mean_squared_error, decreasing = TRUE), ]
 runs=runs.sp[order(runs.sp$metric_val_mse, decreasing = TRUE), ]
 dim(runs)[1]
 ###########Selecting the best combination in terms of prediction performance####
 pos_opt=dim(runs)[1]
 opt_runs=runs[pos_opt,]
 #####Selecting the best hyperparameters
 Drop_O=opt_runs$flag_dropout1
 Epoch_O=opt_runs$epochs_completed
 Units_O=opt_runs$flag_units
 activation_O=opt_runs$flag_activation1
 batchsize_O=opt_runs$flag_batchsize1
 lr_O=opt_runs$flag_learning_rate
 filters_O=opt_runs$flag_filters
 Kernel_O=opt_runs$flag_KernelS
 pool_Size_O=opt_runs$flag_PoolS
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
 ###########Refitting the model with the optimal values###############
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_conv_1d(filters=filters_O, kernel_size=Kernel_O, activation =activation_O,input_shape=c(dim(X_trII)[2],1)) %>%
 layer_max_pooling_1d(pool_size =pool_Size_O) %>%
 layer_conv_1d(filters=filters_O, kernel_size=Kernel_O, activation =activation_O) %>%
 layer_max_pooling_1d(pool_size =pool_Size_O) %>%
 layer_conv_1d(filters=filters_O, kernel_size=Kernel_O, activation =activation_O) %>%
 layer_max_pooling_1d(pool_size =pool_Size_O) %>%
 layer_flatten() %>%
 layer_dense(units =Units_O , activation =activation_O) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =1)
 model_Sec %>% compile(
 loss = "mse",
 optimizer = optimizer_adam(lr=lr_O),
 metrics = c("mse"))
 ModelFited <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =batchsize_O, #####validation_split=0.2,early_stop,
 verbose=0,callbacks=list(print_dot_callback))
 ####Prediction of testing set ##########################
 Yhat=model_Sec%>% predict(X_tst)
 y_p=Yhat
 y_p_tst=as.numeric(y_p)
 ###########Saving the predictions of each outer testing set##########
 results<-rbind(results, data.frame(Position=tst_set,
  Environment=CrossV$Environments[tst_set],
  Partition=o,
  Units=Units_O,
  Epochs=Epoch_O,
  Observed=round(y[tst_set], digits), #$response, digits),
  Predicted=round(y_p_tst, digits),
  Trait=Names_Traits[t]))
 cat("CV=",o,"\n")
}
results
#############Average of prediction performance####################
Pred_Summary=summary.BMTMECV(results=results, information = 'compact', digits = 4)
Pred_Summary
write.csv(Pred_Summary,file="Corn_Toy_DL_CNN_1D_1HL_3CHL_Env+G.csv")
```

=== 附录 2

实施具有一个卷积隐藏层的 2D-CNN 的代码

```
rm(list=ls())
library(BMTME)
library(tensorflow)
library(keras)
library(plyr) ####ply
library(tidyr)
library(dplyr)
library(tfruns)
library(devtools)
options(bitmapType='cairo')
#use_session_with_seed(45)
tensorflow::tf$random$set_seed(0)
###Loading the data
load("Data_Corn_Toy.RData")
######Phenotypic information
Pheno<-Pheno_Corn_Toy
Env=unique(Pheno$Env)
Env
Markers_Final=Markers_Corn_Toy
dim(Markers_Final)
nclas=length(unique(as.factor(Markers_Final)))
nclas
unique(as.factor(Markers_Final))
head(Markers_Final[,1:4])
nmark=ncol(Markers_Final)
nrows=nrow(Markers_Final)
Mat_Mark=matrix(0, nrow=nrow(Markers_Final),ncol=3*ncol(Markers_Final))
for (i in 1:nrows){
#i=1
Mat_i=to_categorical(Markers_Final[i,],nclas)
Mat_i2=t(Mat_i)
Mat_Mark[i,]=array_reshape(Mat_i2,dim=c(1,3*nmark))
}
dim(Mat_Mark)
head(Mat_Mark[,1:10])
#####Genomic relationship matrix
G=G_Corn_Toy
#################Design matrices################################
Z.E<-model.matrix(~0 + as.factor(Pheno$Env))
Z.G<-model.matrix(~0 + as.factor(Pheno$GID))
dim(Z.G)
Markers=Mat_Mark
Z.G=Z.G%*%Markers
dim(Z.G)
############Selecting the response variable#######################
Y<-as.matrix(phenoMaizeToy[, -c(1, 2)])
####Training testing sets using the BMTME package###############
pheno <- data.frame(GID =Pheno[, 1], Env =Pheno[, 2],
  Response =Pheno[, 3])
CrossV <- CV.KFold(Pheno, DataSetID = 'GID', K = 5, set_seed = 123)
################Function for averaging the predictions############
summary.BMTMECV <- function(results, information= 'compact', digits = 4, ...) {
 results %>%
 group_by(Environment, Trait, Partition) %>%
 summarise(MSE = mean((Predicted-Observed)^2),
  MAAPE = mean(atan(abs(Observed-Predicted)/abs(Observed)))) %>%
 select(Environment, Trait, Partition, MSE, MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Environment, Trait) %>%
 summarise(SE_MAAPE = sd(MAAPE, na.rm = T)/sqrt(n()), MAAPE = mean(MAAPE, na.rm = T),
  SE_MSE = sd(MSE, na.rm = T)/sqrt(n()), MSE = mean(MSE, na.rm = T)) %>%
 select(Environment, Trait, MSE, SE_MSE, MAAPE, SE_MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_MSE <- NA
 presum$SE_MAAPE <- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
#######Final X and y for fitting the model###################
y=(Pheno[, 3])
#Z.G=Z.G[1:5,1:21]
#Z.G
#nmark=7
Z.GMar=array_reshape(Z.G,dim=c(nrow(Z.G),nmark,3,1),order="F")
Z.GMar
dim(Z.GMar)
X=Z.GMar
dim(X)
############Outer cross-validation#######################
digits=4
Names_Traits=colnames(Y)
results=data.frame()
t=1
#
for (o in 1:5){
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=X[-tst_set, , ,]
 X_trn=array_reshape(X_trn,dim=c(dim(X_trn)[1],nmark,3,1))
 X_tst=X[tst_set, , ,]
 X_tst=array_reshape(X_tst,dim=c(dim(X_tst)[1],nmark,3, 1))
 y_trn=(y[-tst_set])
 y_tst=(y[tst_set])
 dim(X_trn)
 dim(X_tst)
 ################Inner cross-validation###########################
 X_trII=X_trn
 y_trII=y_trn
 #######Using the tuning_fun function for tuning hyperparameters#####
 runs.sp<-tuning_run("Code_Tuning_With_Flags_00_CNN_2D_2HL_1CHL.R",runs_dir = '_tuningE1',flags=list(dropout1= c(0,0.05),
   units = seq(20,100,25),
   activation1=("relu"),
   batchsize1=c(16),
   Epoch1=c(500),
   learning_rate=c(0.01),
   filters=c(28,56),
   KernelS=c(3),
   reg_l2=c(0.001,0.01),
   PoolS=c(1),
   val_split=c(0.5)),sample=1,confirm =FALSE,echo =F)
 # Ordering in decreasing order the prediction performance in the grid
 #runs=runs.sp[order(runs.sp$metric_val_mean_squared_error, decreasing = TRUE), ]
 runs=runs.sp[order(runs.sp$metric_val_mse, decreasing = TRUE), ]
 dim(runs)[1]
 ###########Selecting the best combination in terms of prediction performance####
 pos_opt=dim(runs)[1]
 opt_runs=runs[pos_opt,]
 #####Selecting the best hyperparameters
 Drop_O=opt_runs$flag_dropout1
 Epoch_O=opt_runs$epochs_completed
 Units_O=opt_runs$flag_units
 activation_O=opt_runs$flag_activation1
 batchsize_O=opt_runs$flag_batchsize1
 lr_O=opt_runs$flag_learning_rate
 filters_O=opt_runs$flag_filters
 Kernel_O=opt_runs$flag_KernelS
 pool_Size_O=opt_runs$flag_PoolS
 L2_O=opt_runs$flag_reg_l2
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
 ###########Refitting the model with the optimal values###############
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_conv_2d(filters=filters_O, kernel_size=c(Kernel_O,Kernel_O), activation =activation_O,kernel_regularizer=regularizer_l2(L2_O),input_shape=c(dim(X_trII)[2],dim(X_trII)[3],dim(X_trII)[4])) %>%
 layer_max_pooling_2d(pool_size =c(1,1)) %>%
 layer_flatten() %>%
 layer_dense(units =Units_O, activation =activation_O,kernel_regularizer=regularizer_l2(L2_O)) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =Units_O, activation =activation_O,kernel_regularizer=regularizer_l2(L2_O)) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =1)
 model_Sec %>% compile(
 loss = "mae",
 optimizer = optimizer_adam(lr=lr_O),
 metrics = c("mae"))
 ModelFited <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =batchsize_O, #####validation_split=0.2,early_stop,
 verbose=0,callbacks=list(print_dot_callback))
 ####Prediction of testing set ##########################
 Yhat=model_Sec%>% predict(X_tst)
 y_p=Yhat
 y_p_tst=as.numeric(y_p)
 ###########Saving the predictions of each outer testing set##########
 results<-rbind(results, data.frame(Position=tst_set,
  Environment=CrossV$Environments[tst_set],
  Partition=o,
  Units=Units_O,
  Epochs=Epoch_O,
  Observed=round(y[tst_set], digits), #$response, digits),
  Predicted=round(y_p_tst, digits),
  Trait=Names_Traits[t]))
 cat("CV=",o,"\n")
}
results
#############Average of prediction performance#####################
Pred_Summary=summary.BMTMECV(results=results, information = 'compact', digits = 4)
Pred_Summary
write.csv(Pred_Summary,file="Corn_Toy_DL_CNN_2D_2HL_1CHL.csv")
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Allaire JJ (2018) Tfruns: training run tools for ‘tensorflow’. https://CRAN.R-project.org/package=tfruns],
  [\[2\]], [Bellot P, De Los Campos G, Pérez-Enciso M (2018) Can deep learning improve genomic prediction of complex human traits? Genetics 210:809–819],
  [\[3\]], [Berzal F (2018) Redes neuronales and deep learning. Editor Fernando Berzal],
  [\[4\]], [Chollet F, Allaire JJ (2017) Deep learning with R. Manning Publications, Manning Early Access Program (MEA), 1st edn],
  [\[5\]], [Dobrescu A, Valerio Giuffrida M, Tsaftaris SA (2017) Leveraging multiple datasets for deep leaf counting. In: Proceedings of the IEEE International Conference on Computer Vision, pp 2072–2079],
  [\[6\]], [Elad M (2017) Deep, Deep Trouble. Deep learning’s impact on image processing, mathematics and humanity. https://sinews.siam.org/Details-Page/deep-deep-trouble-4],
  [\[7\]], [Ghosal S, Blystone D, Singh AK et al (2018) An explainable deep machine vision framework for plant stress phenotyping. Proc Natl Acad Sci U S A 115(18):4613],
  [\[8\]], [Giuffrida MV, Doerner P, Tsaftaris SA (2018) Pheno-deep counter: a unified and versatile deep learning architecture for leaf counting. Plant J 96(4):880–890],
  [\[9\]], [Goodfellow I, Bengio Y, Courville A (2016) Deep learning. MAMIT Press, Cambridge],
  [\[10\]], [Hasan MM, Chopin JP, Laga H et al (2018) Detection and analysis of wheat spikes using convolutional neural networks. Plant Methods 14(1):100],
  [\[11\]], [Hubel D, Wiesel T (1959) Receptive fields of single neurons in the cat’s striate cortex. J Physiol 124(3):574–591],
  [\[12\]], [Lecun Y, Bengio Y, Hinton G (2015) Deep learning. Nature 521(7553):436–444. https://doi.org/10.1038/nature14539],
  [\[13\]], [Liu Y, Wang D, He F, Wang J, Joshi T, Xu D (2019) Phenotype prediction and genome-wide association study using deep convolutional neural network of soybean. Front Genet 10:1091. https://doi.org/10.3389/fgene.2019.01091],
  [\[14\]], [Ma W, Qiu Z, Song J, Li J, Cheng Q, Zhai J et al (2018) A deep convolutional neural network approach for predicting phenotypes from genotypes. Planta 248:1307–1318. https://doi.org/10.1007/s00425-018-2976-9],
  [\[15\]], [Patterson J, Gibson A (2017) Deep learning: a practitioner's approach. O’Reilly Media],
  [\[16\]], [Pérez-Enciso M, Zingaretti LM (2019) A guide on deep learning for complex trait genomic prediction. Genes 10:553],
  [\[17\]], [Pound MP, Atkinson JA, Townsend AJ et al (2017) Deep machine learning provides state-of-the-art performance in image-based plant phenotyping. Gigascience 6(10):1–10],
  [\[18\]], [Rami (2017) Ali Rahimi’s talk at NIPS(NIPS 2017 Test-of-time award presentation). https://www.youtube.com/watch?v=x7psGHgatGM],
  [\[19\]], [Uzal LC, Grinblat GL, Namías R et al (2018) Seed-per-pod estimation for plant breeding using deep learning. Comput Electron Agric 150:196–204],
  [\[20\]], [Varma S, Das S (2018) Deep learning. https://srdas.github.io/DLBook/index.html],
  [\[21\]], [Waldmann P, Pfeiffer C, Mészáros G (2020) Sparse convolutional neural networks for genome-wide prediction. Front Genet 11:25. https://doi.org/10.3389/fgene.2020.00025],
  [\[22\]], [Wang X, Xuan H, Evers B, Shrestha S, Pless R, Poland J (2019) High-throughput phenotyping with deep learning gives insight into the genetic architecture of flowering time in wheat. GigaScience 8:1–11],
  [\[23\]], [Zou J, Huss M, Abid A, Mohammadi P, Torkamani A, Telenti A (2019) A primer on deep learning in genomics. Nat Genet 51:12–18. https://doi.org/10.1038/s41588-018-0295-5],
)

