#import "../template.typ": *

= 第 9 章　卷积神经网络

前两章讨论了全连接前馈神经（FN）网络和循环神经（RN）网络。全连接 FN 网络是用于表格数据深度表示学习的网络原型。这类网络从特征 x 中提取全局性质。RN 网络是 FN 网络对时间序列数据的适应性改造。卷积神经（CN）网络是第三类网络，其特长是从特征中提取局部结构。最初，它们被引入语音和图像识别，旨在寻找特征 x 不同部分中的相似结构。例如，若 x 是由像素构成的图片，并且我们想根据其内容对该图片进行分类，则会尝试在这幅图片的不同位置寻找相似结构（对象）。CN 网络适合此任务，因为它们使用具有固定窗口大小的滤波器（核）进行工作。这些滤波器随后扫描整幅图片，以检测图片不同位置处的相似局部结构。CN 网络由 Fukushima \[145\] 和 LeCun 等\[234, 235\] 于 20 世纪 80 年代引入，并已在许多应用中取得巨大成功。我们对 CN 网络的介绍基于 Meier–Wüthrich \[269\] 的教程。对于真实数据应用，有许多预训练的 CN 网络库可供下载并用于若干不同任务；图像识别的一个例子是 Krizhevsky 等\[226\] 的 AlexNet。

== 9.1　普通卷积神经网络层

在结构上，CN 网络架构与 FN 网络架构相似，只是它们用 CN 层替换某些 FN 层。因此，我们首先介绍 CN 层，并应牢记 FN 层 (7.5) 的结构。简言之，FN 层考虑经非线性激活的内积$chevron.l bold(w)_j^(\( m \)) \, bold(z) chevron.r$，而 CN 层用一类卷积$bold(W)_j^(\( m \)) * bold(z)$替换这些内积。

=== 9.1.1　输入张量与通道

我们从输入张量$bold(z) in bb(R)^(q^(\( 1 \)) times dots.h.c times q^(\( K \)))$开始，其维度为 q#super[(1)]; ×⋯ × q#super[(K)];。该输入张量 z 是一个阶（长度）为$K in bb(N)$的多维数组，其元素为$z_(i_1 \, dots.h \, i_K) in bb(R)$，其中 1 ≤ i#sub[k]; ≤ q#super[(k)]; 且 1 ≤ k ≤ K。阶 K = 2 的特殊情形是矩阵$bold(z) in bb(R)^(q^(\( 1 \)) times q^(\( 2 \)))$。该矩阵可以表示一幅维度为 q#super[(1)]; × q#super[(2)]; 的黑白图像，矩阵元素$z_(i_1 \, i_2) in bb(R)$描述对应像素 (i#sub[1];, i#sub[2];) 中灰度的强度。彩色图像通常具有红、绿、蓝（RGB）三个颜色通道，这种 RGB 图像可由阶为 3 的张量$bold(z) in bb(R)^(q^(\( 1 \)) times q^(\( 2 \)) times q^(\( 3 \)))$表示，其中 q#super[(1)]; × q#super[(2)]; 为图像维度，q#super[(3)]; = 3 描述三个颜色通道，即描述像素 (i#sub[1];, i#sub[2];) 中 RGB 颜色的强度。

通常，通过以具有单个通道 q#super[(3)]; = 1 的 3 阶张量$bold(z) in bb(R)^(q^(\( 1 \)) times q^(\( 2 \)) times q^(\( 3 \)))$表示黑白图像，黑白图像与 RGB 图像的结构得以统一。这一思想将贯穿本章使用。也就是说，如果我们考虑一个 K 阶张量$bold(z) in bb(R)^(q^(\( 1 \)) times dots.h.c times q^(\( K - 1 \)) times q^(\( K \)))$，则前 K − 1 个分量 (i#sub[1];, …, i#sub[K−1];) 将充当具有自然拓扑的空间分量，而最后的分量 1 ≤ i#sub[K]; ≤ q#super[(K)]; 称为通道，反映例如灰度（对于 q#super[(K)]; = 1）或 RGB 强度（对于 q#super[(K)]; = 3）。

在下文的第 9.1.3 节中，我们还将研究时间序列数据，其中我们拥有 2 阶张量（矩阵）。第一个分量反映时间 1 ≤ t ≤ q#super[(1)];，即对于时间序列数据，空间分量是时间性的，而第二个分量（通道）描述在每个时间点 t 测量/观测到的不同元素。

=== 9.1.2　通用卷积神经网络层

我们从 K 阶输入张量$bold(z) in bb(R)^(q_(m - 1)^(\( 1 \)) times dots.h.c times q_(m - 1)^(\( K \)))$开始。该张量的前 K − 1 个分量具有空间结构，第 K 个分量表示通道。CN 层对该张量应用（局部）卷积操作。我们选择滤波器大小，也称为窗口大小或核大小，对于 1 ≤ k ≤ K − 1 为$f_m^(\( k \)) lt.eq q_(m - 1)^(\( k \))$，以及$f_m^(\( K \)) = q_(m - 1)^(\( K \))$。该滤波器大小通过下式确定 CN 操作的输出维度：

#eqn("9.1", $ q_m^(\( k \)) =^(upright("def.")) q_(m - 1)^(\( k \)) - f_m^(\( k \)) + 1 \, $)

对于 1 ≤ k ≤ K。因此，图像尺寸按滤波器的窗口大小缩小。特别地，通道分量 k = K 的输出维度为$q_m^(\( K \)) = 1$，即所有通道被压缩为一个标量输出。空间分量 1 ≤ k ≤ K − 1 保留其空间结构，但其维度根据 (9.1) 减小。

CN 操作是一个映射（注意，由于通道被压缩，张量的阶从 K 降至 K − 1；索引 j 稍后解释）

#eqn("9.2", $ bold(z)_j^(\( m \)) : bb(R)^(q_(m - 1)^(\( 1 \)) times dots.h.c times q_(m - 1)^(\( K \))) & arrow.r & bb(R)^(q_m^(\( 1 \)) times dots.h.c times q_m^(\( K - 1 \))) #h(2em)\
bold(z) & mapsto & bold(z)_j^(\( m \)) \( bold(z) \) = (z_(i_1 \, dots.h \, i_(K - 1) \; j)^(\( m \)) \( bold(z) \))_(1 lt.eq i_k lt.eq q_m^(\( k \)) \; 1 lt.eq k lt.eq K - 1) \, $)

对于固定的激活函数$phi.alt : bb(R) arrow.r bb(R)$取值

#eqn("9.3", $ z_(i_1 \, dots.h \, i_(K - 1) \; j)^(\( m \)) \( bold(z) \) = phi.alt (w_(0 \, j)^(\( m \)) + sum_(l_1 = 1)^(f_m^(\( 1 \))) dots.h.c sum_(l_K = 1)^(f_m^(\( K \))) w_(l_1 \, dots.h \, l_K \; j)^(\( m \)) thin z_(i_1 + l_1 - 1 \, dots.h \, i_(K - 1) + l_(K - 1) - 1 \, l_K)) \, $)

对于给定的截距$w_(0 \, j)^(\( m \)) in bb(R)$和滤波器权重

#eqn("9.4", $ bold(W)_j^(\( m \)) = (w_(l_1 \, dots.h \, l_K \; j)^(\( m \)))_(1 lt.eq l_k lt.eq f_m^(\( k \)) \; 1 lt.eq k lt.eq K) med in med bb(R)^(f_m^(\( 1 \)) times dots.h.c times f_m^(\( K \))) \; $)

网络参数具有维度$r_m = 1 + product_(k = 1)^K f_m^(\( k \))$。

乍看之下，这一 CN 操作显得相当复杂。让我们给出一些说明，以便更好地理解并采用更紧凑的记号。(9.3) 中的操作选择角点 (i#sub[1];, …, i#sub[K−1];, 1) 作为基点，然后读取（离散）窗口中的张量元素

#eqn("9.5", $ \( i_1 \, dots.h \, i_(K - 1) \, 1 \) + [0 : f_m^(\( 1 \)) - 1] times dots.h times [0 : f_m^(\( K - 1 \)) - 1] times [0 : f_m^(\( K \)) - 1] \, $)

使用给定的滤波器权重$bold(W)_j^(\( m \))$。然后，通过相应地改变基点 (i#sub[1];, …, i#sub[K−1];, 1)，但保持滤波器权重$bold(W)_j^(\( m \))$固定，该窗口在整个张量 z 上移动。这一操作类似于卷积；然而，在 (9.3) 中，$z_(i_1 + l_1 - 1 \, dots.h \, i_(K - 1) + l_(K - 1) - 1 \, l_K)$中的索引与经典（数学）卷积相比沿相反方向运行。尽管如此，通过略微滥用记号，我们使用卷积算子的符号 ∗ 来简记 (9.2)。这给出了紧凑记号：

#eqn("9.6", $ bold(z)_j^(\( m \)) : bb(R)^(q_(m - 1)^(\( 1 \)) times dots.h.c times q_(m - 1)^(\( K \))) & arrow.r & bb(R)^(q_m^(\( 1 \)) times dots.h.c times q_m^(\( K - 1 \))) #h(2em)\
bold(z) & mapsto & bold(z)_j^(\( m \)) \( bold(z) \) = phi.alt (w_(0 \, j)^(\( m \)) + bold(W)_j^(\( m \)) * bold(z)) \, $)

#overview[具有对应于$1 lt.eq i_k lt.eq q_m^(\( k \))$的激活值，1 ≤ k ≤ K − 1，]

#dmath($ phi.alt (w_(0 \, j)^(\( m \)) + bold(W)_j^(\( m \)) * bold(z))_(i_1 \, dots.h \, i_(K - 1)) = z_(i_1 \, dots.h \, i_(K - 1) \; j)^(\( m \)) \( bold(z) \) \, $)

#overview[其中后者由 (9.3) 给出。]

注记 9.1。

#bullist((
[
这种记法的妙处在于，我们现在可以看到它与 FN 层的类比。也就是说，(9.6) 恰好扮演了 FN 神经元 (7.6) 的角色，但 CN 运算$w_(0 \, j)^(\( m \)) + bold(W)_j^(\( m \)) * bold(z)$取代了内积$chevron.l bold(w)_j^(\( m \)) \, bold(z) chevron.r$，并相应地计入截距。
],
[
FN 神经元 (7.6) 可视为 CN 运算 (9.6) 的特例。也就是说，若有一个阶为 K = 1 的张量，则输入张量（向量）可表示为$bold(z) in bb(R)^(q_(m - 1)^(\( 1 \)))$。即没有空间分量，而只有$q_(m - 1) = q_(m - 1)^(\( 1 \))$个通道。在这种情况下，对于滤波器权重$bold(W)_j^(\( m \)) in bb(R)^(q_(m - 1)^(\( 1 \)))$，我们有$bold(W)_j^(\( m \)) * bold(z) = chevron.l bold(W)_j^(\( m \)) \, bold(z) chevron.r$，并且假设 z 不包含截距分量。因此，在张量阶为 1 的情形下，CN 运算就归结为 FN 神经元。
],
[
在 CN 运算中，我们利用了张量 z 具有空间结构这一特点，而 FN 运算则不然。CN 运算接受维度为$product_(k = 1)^K q_(m - 1)^(\( k \))$的空间输入，并将该输入映射为维度为$product_(k = 1)^(K - 1) q_m^(\( k \))$的空间对象。为此，它使用$r_m = 1 + product_(k = 1)^K f_m^(\( k \))$个滤波器权重。FN 运算接受维度为 q#sub[m−1]; 的输入，并将其映射为一维神经元激活值；为此，它使用 1 + q#sub[m−1]; 个参数。若将输入维度对应起来，可以观察到 r#sub[m]; ≪ 1 + q#sub[m−1];，因为通常滤波器大小为$f_m^(\( k \)) lt.double q_(m - 1)^(\( k \))$，其中 1 ≤ k ≤ K − 1。因此，CN 运算使用的参数少得多，因为滤波器仅通过 ∗ 运算平移滤波器窗口 (9.5) 来局部作用。
]
,))

这一理解现在使我们能够定义 CN 层。注意，映射 (9.6) 带有下标 j，表明这是单个投影（滤波器提取），称为滤波器。通过选择多个不同的滤波器$\( w_(0 \, j)^(\( m \)) \, bold(W)_j^(\( m \)) \)$，我们可以如下定义 CN 层。

#overview[选择$q_m^(\( K \)) in bb(N)$个滤波器，每个滤波器具有 r#sub[m]; 维的滤波器权重$\( w_(0 \, j)^(\( m \)) \, bold(W)_j^(\( m \)) \)$，$1 lt.eq j lt.eq q_m^(\( K \))$。CN 层是一个映射]

#eqn("9.7", $ bold(z)^(\( m \)) : bb(R)^(q_(m - 1)^(\( 1 \)) times dots.h.c times q_(m - 1)^(\( K \))) & arrow.r & bb(R)^(q_m^(\( 1 \)) times dots.h.c times q_m^(\( K \))) #h(2em)\
bold(z) & mapsto & bold(z)^(\( m \)) \( bold(z) \) = (bold(z)_1^(\( m \)) \( bold(z) \) \, dots.h \, bold(z)_(q_m^(\( K \)))^(\( m \)) \( bold(z) \)) \, $)

#overview[其中滤波器$bold(z)_j^(\( m \)) \( bold(z) \) in bb(R)^(q_m^(\( 1 \)) times dots.h.c times q_m^(\( K - 1 \)))$、$1 lt.eq j lt.eq q_m^(\( K \))$由 (9.6) 给出。]

CN 层 (9.7) 通过保留输入张量 z 前 K − 1 个分量上的空间结构，将$q_(m - 1)^(\( K \))$个输入通道转换为$q_m^(\( K \))$个输出滤波器。更数学地看，CN 层和网络已由 Zhang 等\[403, 404\]、Mallat \[263\] 以及 Wiatowski–Bölcskei \[382\] 等人研究。这些作者证明，CN 网络具有某些平移不变性质和形变稳定性。这恰好解释了为什么这些网络能够识别输入张量中不同位置处的相似对象。基本上，通过在整个张量上平移滤波器窗口 (9.5)，我们试图从张量中提取局部结构，这些结构在该张量的不同位置提供相似信号。设想一幅图像，我们试图识别一只狗；这样一只狗可能位于图像中的不同位置，而一个在该图像上移动的滤波器（窗口）则试图定位图像中的狗。

一个 CN 层 (9.7) 定义了一个由上标索引#super[(m)];所索引的层；对于深度表示学习，我们现在必须组合多个此类 CN 层，但也可以将 CN 层与 FN 层或 RN 层组合。在此之前，我们需要介绍一些对 CN 网络建模有用的专用层和工具，这将在下文第9.2节中完成。

=== 9.1.3　示例：时间序列分析与图像识别

大多数 CN 网络示例基于时间序列数据或图像。前者具有一维时间分量，后者具有二维空间分量。因此，这两个示例分别给出阶为 K = 2 和 K = 3 的张量。我们将此类示例作为一般阶 K ≥ 2 的张量的具体应用来简要讨论。

==== 使用 CN 网络进行时间序列分析

对于时间序列分析，我们通常有时间点 0 ≤ t ≤ T 处的观测$bold(x)_t in bb(R)^(q_0)$。将此类时间序列数据整理为张量形式可得到

#dmath($ bold(x) = bold(x)_(0 : T)^top = \( bold(x)_0 \, dots.h \, bold(x)_T \)^top in bb(R)^(\( T + 1 \) times q_0) = bb(R)^(q_0^(\( 1 \)) times q_0^(\( 2 \))) \, $)

其中$q_0^(\( 1 \)) = T + 1$，且$q_0^(\( 2 \)) = q_0$。我们在关于 RN 网络的第8章中见过此类示例。因此，对于时间序列数据，CN 网络的输入是阶为 K = 2 的张量，其时间分量的维数为 T + 1，并且在每个时间点 t 处有 q#sub[0]; 个测量值（通道）$bold(x)_t in bb(R)^(q_0)$。CN 网络试图在该时间序列数据 x#sub[0:T]; 的不同时间点寻找相似结构。因此，对于第一个 CN 层 m = 1，我们选择$q_1 in bb(N)$个滤波器，并考虑映射

#eqn("9.8", $ bold(z)^(\( 1 \)) & : bb(R)^(\( T + 1 \) times q_0) arrow.r bb(R)^(\( T - f_1 + 2 \) times q_1)\
bold(x)_(0 : T)^top & mapsto bold(z)^(\( 1 \)) \( bold(x)_(0 : T)^top \) = (z_1^(\( 1 \)) \( bold(x)_(0 : T)^top \) \, dots.h \, z_(q_1)^(\( 1 \)) \( bold(x)_(0 : T)^top \)) \, $)

其中滤波器 1 ≤ j ≤ q#sub[1]; 由 (9.6) 给出，且窗口大小固定为$f_1 in bb(N)$。由 (9.8) 可观察到，考虑窗口大小 f#sub[1]; 后，时间序列的长度从 T + 1 缩短为 T − f#sub[1]; + 2。在金融数学中，结构 (9.8) 常被称为滚动窗口，它沿时间序列 x#sub[0:T]; 移动并提取相应信息。

我们已经介绍了两种不同的架构来处理时间序列信息 x#sub[0:T];，这些不同架构服务于不同目的。若我们试图预测时间序列的下一个响应，RN 网络架构最为合适。也就是说，我们通常通过循环结构处理历史观测以预测下一个响应，例如，这正是图 8.4 和图 8.5 背后的动机。使用 CN 网络架构的动机则不同，因为我们试图在不同时间寻找相似结构，例如，在金融时间序列中，我们可能对发现超过 20% 的下跌感兴趣。后者是一种局部分析，由局部滤波器（具有有限窗口大小）来探索。

==== 图像识别

图像识别将 (9.8) 扩展一阶，成为阶为 K = 3 的张量。通常，我们有尺寸（像素）为 I × J 的图像，并具有三个颜色通道 RGB。这些图像随后可表示为

#dmath($ bold(x) med = med \( bold(x)_1 \, bold(x)_2 \, bold(x)_3 \) med in med bb(R)^(I times J times 3) = bb(R)^(q_0^(\( 1 \)) times q_0^(\( 2 \)) times q_0^(\( 3 \))) \, $)

其中$bold(x)_1 in bb(R)^(I times J)$是红色强度，$bold(x)_2 in bb(R)^(I times J)$是绿色强度，$bold(x)_3 in bb(R)^(I times J)$是蓝色强度。

选择窗口大小$f_1^(\( 1 \)) times f_1^(\( 2 \))$和$q_1 in bb(N)$个滤波器，以得到该 CN 层

#eqn("9.9", $ bold(z)^(\( 1 \)) : bb(R)^(I times J times 3) & arrow.r & bb(R)^(\( I - f_1^(\( 1 \)) + 1 \) times \( J - f_1^(\( 2 \)) + 1 \) times q_1) #h(2em)\
\( bold(x)_1 \, bold(x)_2 \, bold(x)_3 \) & mapsto & bold(z)^(\( 1 \)) \( bold(x)_1 \, bold(x)_2 \, bold(x)_3 \) = (bold(z)_1^(\( 1 \)) \( bold(x)_1 \, bold(x)_2 \, bold(x)_3 \) \, dots.h \, bold(z)_(q_1)^(\( 1 \)) \( bold(x)_1 \, bold(x)_2 \, bold(x)_3 \)) \, $)

使用滤波器$bold(z)_j^(\( 1 \)) \( bold(x)_1 \, bold(x)_2 \, bold(x)_3 \) in bb(R)^(\( I - f_1^(\( 1 \)) + 1 \) times \( J - f_1^(\( 2 \)) + 1 \))$，1 ≤ j ≤ q#sub[1];。因此，我们压缩每个滤波器 j 中的 3 个通道，但保留图像的空间结构（通过卷积运算 ∗）。

对于只有一个颜色通道的黑白图片，我们保留图片的空间结构，并将输入张量修改为三阶张量，其形式为

#dmath($ bold(x) med = med \( bold(x)_1 \) med in med bb(R)^(I times J times 1) . $)

== 9.2　卷积神经网络专用工具

=== 9.2.1　零填充

我们已经看到，CN 运算会按滤波器尺寸减小输出的大小，见 (9.1)。因此，如果我们从大小为 100 × 50 × 1 的图像开始，并且滤波器尺寸由$f_m^(\( 1 \)) = f_m^(\( 2 \)) = 9$给出，那么输出的维度将为$92 times 42 times q_1^(\( 3 \))$，见 (9.9)。有时，这种维度缩减并不实用，而填充有助于保持原始形状。用$p_m^(\( k \))$个参数填充张量 z，1 ≤ k ≤ K − 1，意味着张量在所有 K − 1 个空间方向上进行扩展，通常是通过添加该大小的零来实现的，因此填充后的张量具有维度

#dmath($ (p_m^(\( 1 \)) + q_(m - 1)^(\( 1 \)) + p_m^(\( 1 \))) times dots.h.c times (p_m^(\( K - 1 \)) + q_(m - 1)^(\( K - 1 \)) + p_m^(\( K - 1 \))) times q_(m - 1)^(\( K \)) . $)

这意味着输出滤波器将具有以下维度

#dmath($ q_m^(\( k \)) = q_(m - 1)^(\( k \)) + 2 p_m^(\( k \)) - f_m^(\( k \)) + 1 \, $)

其中 1 ≤ k ≤ K − 1。如果$2 p_m^(\( k \)) - f_m^(\( k \)) + 1 = 0$，则原始张量尺寸的空间维度得以保留。填充不会添加任何额外参数，而仅用于重塑张量。

=== 9.2.2　步幅

步幅用于跳过输入张量 z 的一部分，以减小输出的大小。如果输入张量是分辨率非常高的图像，这可能很有用。选择步幅参数$s_m^(\( k \))$，1 ≤ k ≤ K − 1。然后我们可以将 (9.3) 中的求和替换为以下项

#dmath($ sum_(l_1 = 1)^(f_m^(\( 1 \))) dots.h.c sum_(l_K = 1)^(f_m^(\( K \))) w_(l_1 \, dots.h \, l_K \; j)^(\( m \)) thin z_(s_m^(\( 1 \)) \( i_1 - 1 \) + l_1 \, dots.h \, s_m^(\( K - 1 \)) \( i_(K - 1) - 1 \) + l_(K - 1) \, l_K) . $)

这仅通过将窗口平移整数倍来提取张量离散网格上的张量元素，另见 (9.5)，

#dmath($ (s_m^(\( 1 \)) \( i_1 - 1 \) \, dots.h \, s_m^(\( K - 1 \)) \( i_(K - 1) - 1 \) \, 1) + [1 : f_m^(\( 1 \))] times dots.h times [1 : f_m^(\( K - 1 \))] times [0 : f_m^(\( K \)) - 1] \, $)

并且输出的大小相应减小。如果我们选择步幅$s_m^(\( k \)) = f_m^(\( k \))$，1 ≤ k ≤ K − 1，则得到输入张量 z 空间部分的一个划分，这将用于最大池化层 (9.11)。

=== 9.2.3　膨胀

膨胀与步幅类似，但不同之处在于它扩大滤波器尺寸，而不是跳过输入张量中的某些位置。选择膨胀参数$e_m^(\( k \))$，1 ≤ k ≤ K − 1。然后可将(9.3)中的求和替换为以下项

#dmath($ sum_(l_1 = 1)^(f_m^(\( 1 \))) dots.h.c sum_(l_K = 1)^(f_m^(\( K \))) w_(l_1 \, dots.h \, l_K \; j)^(\( m \)) thin z_(i_1 + e_m^(\( 1 \)) \( l_1 - 1 \) \, dots.h \, i_(K - 1) + e_m^(\( K - 1 \)) \( l_(K - 1) - 1 \) \, l_K) . $)

这将滤波器权重应用于离散网格上的张量条目

#dmath($ \( i_1 \, dots.h \, i_(K - 1) \, 1 \) + e_m^(\( 1 \)) [0 : f_m^(\( 1 \)) - 1] times dots.h times e_m^(\( K - 1 \)) [0 : f_m^(\( K - 1 \)) - 1] times [0 : f_m^(\( K \)) - 1] \, $)

其中区间$e_m^(\( k \)) \[ 0 : f_m^(\( k \)) - 1 \]$遍历跨度为$e_m^(\( k \))$的网格，1 ≤ k ≤ K − 1。因此，在相对平滑图像时，我们并不读取所有像素，而只读取窗口中的每第$e_m^(\( k \))$个像素。这也会减小输出张量的尺寸。

=== 9.2.4　池化层

如上所述，如果不应用零填充，张量在每个空间方向上的维度会因滤波器尺寸而减小。一般而言，深度表示学习遵循自编码范式，即将高维输入降为低维表示。在 CN 网络中，这通常（高效地）由所谓的池化层完成。从本质上讲，池化层的工作方式与 CN 层类似（具有固定窗口尺寸），但我们不是应用卷积运算∗，而是对窗口应用最大值运算以提取主导张量元素。

对于 K 阶张量 z 的空间分量，我们选择固定窗口尺寸和步幅$s_m^(\( k \)) = f_m^(\( k \))$，1 ≤ k ≤ K − 1。最大池化层由下式给出

#eqn("9.10", $ bold(z)^(\( m \)) : bb(R)^(q_(m - 1)^(\( 1 \)) times dots.h.c times q_(m - 1)^(\( K \))) & arrow.r & bb(R)^(q_m^(\( 1 \)) times dots.h.c times q_m^(\( K \))) #h(2em)\
bold(z) & mapsto & bold(z)^(\( m \)) \( bold(z) \) = upright(M a x P o o l) \( bold(z) \) \, $)

其维度为$q_m^(\( K \)) = q_(m - 1)^(\( K \))$，且对于 1 ≤ k ≤ K − 1

#eqn("9.11", $ q_m^(\( k \)) = ⌊q_(m - 1)^(\( k \)) \/ f_m^(\( k \))⌋ \, $)

其激活为$1 lt.eq i_k lt.eq q_m^(\( k \))$，1 ≤ k ≤ K，

#dmath($ upright(M a x P o o l) \( bold(z) \)_(i_1 \, dots.h \, i_K) & = & max_(1 lt.eq l_k lt.eq f_m^(\( k \)) \,\
1 lt.eq k lt.eq K - 1) z_(f_m^(\( 1 \)) \( i_1 - 1 \) + l_1 \, dots.h \, f_m^(\( K - 1 \)) \( i_(K - 1) - 1 \) + l_(K - 1) \, i_K) . $)

或者，可将(9.11)中的向下取整替换为向上取整，并用零填充以获得正确的基数。这会从（空间）窗口中提取最大值

#dmath($ & (f_m^(\( 1 \)) \( i_1 - 1 \) \, dots.h \, f_m^(\( K - 1 \)) \( i_(K - 1) - 1 \) \, i_K) + [1 : f_m^(\( 1 \))] times dots.h.c times [1 : f_m^(\( K - 1 \))] times \[ 0 \]\
 & quad = [f_m^(\( 1 \)) \( i_1 - 1 \) + 1 : f_m^(\( 1 \)) i_1] times dots.h.c times [f_m^(\( K - 1 \)) \( i_(K - 1) - 1 \) + 1 : f_m^(\( K - 1 \)) i_(K - 1)] times \[ i_K \] \, $)

分别针对每个通道$1 lt.eq i_K lt.eq q_(m - 1)^(\( K \))$。因此，选择最大池化算子，使其提取每个通道和每个窗口的最大值，这些窗口构成张量空间部分的划分。这根据(9.11)减小张量的维度；例如，若考虑尺寸为 I × J = 180 × 50 的 RGB 图像的三阶张量，并应用窗口尺寸为$f_m^(\( 1 \)) = 10$和$f_m^(\( 2 \)) = 5$的最大池化层，我们得到维度缩减

#dmath($ 180 times 50 times 3 med mapsto med 18 times 10 times 3 . $)

有时也用平均算子替换(9.10)中的最大值算子，这称为平均池化层。

=== 9.2.5　展平层

展平层执行将张量重新排列为向量的变换，从而使展平层的输出可用作 FN 层的输入。即，

#eqn("9.12", $ bold(z)^(\( m \)) & : bb(R)^(q_(m - 1)^(\( 1 \)) times dots.h.c times q_(m - 1)^(\( K \))) arrow.r bb(R)^(q_m)\
bold(z) & mapsto bold(z)^(\( m \)) \( bold(z) \) = (z_(1 \, 1 \, dots.h \, 1) \, dots.h \, z_(q_(m - 1)^(\( 1 \)) \, dots.h \, q_(m - 1)^(\( K \))))^top \, $)

其中$q_m = product_(k = 1)^K q_(m - 1)^(\( k \))$。我们已经在代码清单 7.4 的第 8 行和第 11 行中，在嵌入层之后使用了展平层。

== 9.3　卷积神经网络架构

=== 9.3.1　CN 网络架构的说明性示例

我们现在准备将所有内容整合起来。假设我们有由三阶张量$bold(x)^(\( 0 \)) in bb(R)^(I times J times 3)$描述的 RGB 图像，该张量对固定尺寸 I × J 图像的三条 RGB 通道进行建模。此外，我们有表格特征信息$bold(x)^(\( 1 \)) in cal(X) subset { 1 } times bb(R)^q$，用于描述数据的进一步属性。也就是说，我们有一个输入变量 (x#super[(0)];, x#super[(1)];)，并旨在使用合适的回归函数预测响应变量 Y。

#eqn("9.13", $ \( bold(x)^(\( 0 \)) \, bold(x)^(\( 1 \)) \) med mapsto med mu \( bold(x)^(\( 0 \)) \, bold(x)^(\( 1 \)) \) = bb(E) [Y \|bold(x)^(\( 0 \)) \, bold(x)^(\( 1 \))] . $)

我们选择两个卷积层 z#super[(CN1)]; 和 z#super[(CN2)];，每个卷积层后分别接一个最大池化层 z#super[(Max1)]; 和 z#super[(Max2)];。然后我们应用展平层 z#super[(flatten)]; 将学习到的表示转换为向量形式。这些层根据 (9.7)、(9.10) 和 (9.12) 选择，并具有匹配的输入和输出维度，从而使以下复合运算定义明确。

#dmath($ bold(z)^(\( 5 : 1 \)) = (bold(z)^(\( upright(f l a t t e n) \)) compose bold(z)^(\( upright(M a x) 2 \)) compose bold(z)^(\( upright(C N) 2 \)) compose bold(z)^(\( upright(M a x) 1 \)) compose bold(z)^(\( upright(C N) 1 \))) : bb(R)^(I times J times 3) arrow.r bb(R)^(q_5) . $)

代码清单 9.1 提供了一个示例，从 I × J × 3 = 180 × 50 × 3 的输入张量 x#super[(0)]; 开始，并得到一个 q#sub[5]; = 60 维的学习表示$bold(z)^(\( 5 : 1 \)) \( bold(x)^(\( 0 \)) \) in bb(R)^60$。

#envblock([代码清单 9.1 keras 中的 CN 网络架构], [
#align(center)[#image("../figures/fig_ch09_x01.png", width: 100%)]
], listing: true)

#envblock([代码清单 9.2 CN 网络架构汇总], [
#align(center)[#image("../figures/fig_ch09_x02.png", width: 100%)]
], listing: true)

代码清单 9.2 给出了该架构的汇总，提供了降维映射（编码）。

#dmath($ 180 times 50 times 3 arrow.r^(upright("CN1")) 170 times 45 times 10 arrow.r^(upright("Max1")) 17 times 9 times 10 arrow.r^(upright("CN2")) 12 times 6 times 5 arrow.r^(upright("Max2")) 4 times 3 times 5 arrow.r^(upright("flatten")) 60 . $)

第一个 CN 层（m = 1）涉及$q_1^(\( 3 \)) r_1 = 10 dot.op \( 1 + 11 dot.op 6 dot.op 3 \) = 1' 990$个滤波器权重$\( w_(0 \, j)^(\( 1 \)) \, bold(W)_j^(\( 1 \)) \)_(1 lt.eq j lt.eq q_1^(\( 3 \)))$（包括截距），第二个 CN 层（m = 3）涉及$q_3^(\( 3 \)) r_3 = 5 dot.op \( 1 + 6 dot.op 4 dot.op 10 \) = 1' 205$个滤波器权重$\( w_(0 \, j)^(\( 3 \)) \, bold(W)_j^(\( 3 \)) \)_(1 lt.eq j lt.eq q_3^(\( 3 \)))$。总共，我们有一个维度为 3′195 的网络参数需要在该 CN 网络架构中拟合。

为了执行预测任务 (9.13)，我们将 RGB 图像 x#super[(0)]; 的学习表示$bold(z)^(\( 5 : 1 \)) \( bold(x)^(\( 0 \)) \) in bb(R)^(q_5)$与表格特征$bold(x)^(\( 1 \)) in cal(X) subset { 1 } times bb(R)^q$拼接。该拼接向量通过深度为 d ≥ 1 的 FN 网络架构 z#super[(d+5:6)]; 进行处理，以提供输出。

#dmath($ (bold(z)^(\( 5 : 1 \)) \( bold(x)^(\( 0 \)) \) \, bold(x)^(\( 1 \))) med mapsto med bb(E) \[Y lr(|bold(x)^(\( 0 \)) \, bold(x)^(\( 1 \))]) = g^(- 1) ⟨bold(beta) \, bold(z)^(\( d + 5 : 6 \)) (bold(z)^(\( 5 : 1 \)) \( bold(x)^(\( 0 \)) \) \, bold(x)^(\( 1 \)))⟩ \, $)

对于给定的连接函数 g。最后一步可以完全类比第 7 章完成，并且这种网络架构的拟合使用 SGD 算法的变体。

=== 9.3.2　实验：远程信息处理数据

我们给出一个 CN 网络示例，研究远程信息处理汽车驾驶数据的时间序列。遗憾的是，该数据并非公开可用。近年来，远程信息处理汽车驾驶数据在精算学中越来越受欢迎，因为该数据提供了超越经典特征（驾驶员年龄、驾驶考试年份等）的汽车驾驶员信息，并且由于它直接基于驾驶习惯和驾驶风格，能够更好地区分优秀驾驶员和不良驾驶员。

远程信息处理数据具有许多不同方面。原始远程信息处理数据通常由高频 GPS 位置数据组成，例如逐秒数据，从中可以计算出速度、加速度和方向变化等若干不同统计量。除 GPS 位置数据外，它通常还包含来自车辆仪表盘的车速，以及来自加速度计的各方向加速度。因此，通常有三种不同来源可用于提取速度和加速度。在实践中，数据质量往往是一个问题，因为这三种不同来源可能给出显著不同的数值，Meng 等\[271\] 对这些数据质量问题进行了更广泛的讨论。远程信息处理 GPS 数据通常还辅以进一步信息，例如发动机转速、行程的日间时段、道路与交通状况、天气状况、交通规则违规等。随后，对这些原始远程信息处理数据进行预处理，例如提取特殊驾驶操作（超速、急加速、急刹车、急右转和急左转）、计算总距离、分析不同日间时段和工作日的行驶距离。关于分析此类统计量以进行预测建模的参考文献，我们参考 Ayuso 等 \[17–19\]、Boucher 等\[42\]、Huang–Meng \[193\]、Lemaire 等\[246\]、Paefgen 等\[291\]、So 等\[344\]、Sun 等\[347\] 和 Verbelen 等\[370\]。Wüthrich \[388\] 和 Gao 等\[151, 154, 155\] 采用了另一种方法，即这些作者将速度和加速度的远程信息处理数据聚合为所谓的速度-加速度 v-a 热图。这些 v-a 热图被视为图像，例如可由 CN 网络进行分析；Zhu–Wüthrich \[407\] 已针对图像分类进行了这种分析，Gao 等\[154\] 则将其用于索赔频率建模。最后，Weidner 等\[377, 378\] 的工作通过执行傅里叶分析，直接作用于远程信息处理 GPS 数据的时间序列。

本节旨在通过使用 CN 网络直接分析这些行程的远程信息处理数据的时间序列，将单独的汽车驾驶行程分配给正确的驾驶员。因此，我们在略有不同的数据上复现 Gao–Wüthrich \[156\] 的分析。作为示例，我们选择 3 名汽车驾驶员，并称他们为驾驶员 A、驾驶员 B 和驾驶员 C。对这 3 名驾驶员中的每一位，我们选择 180 秒的单独汽车驾驶行程，并每秒分析其速度-加速度-角度变化（v-a-Δ）模式。因此，对于 t = 1, …, T = 180，我们研究三个输入通道

#dmath($ bold(x)_(s \, t) = \( v_(s \, t) \, a_(s \, t) \, Delta_(s \, t) \)^top in \[ 2 \, 50 \] upright("km/h") times \[ - 3 \, 3 \] upright("m/s")^2 times \[ 0 \, 1 \/ 2 \] subset bb(R)^3 \, $)

其中 1 ≤ s ≤ S 标记所考虑驾驶员的所有单独行程。该数据已通过剔除怠速阶段和 50km/h 以上的速度并拼接剩余片段进行预处理。我们进行此预处理，是因为不希望驾驶员因其特殊的怠速阶段特征或更可能出现在高速公路上而被识别。加速度已在 ±3m/s#super[2]; 处删失，因为我们不能排除更极端的观测是由数据质量问题造成的（注意，加速度由 GPS 坐标计算，如果信号不完全精确，可能导致极端加速度观测）。最后，角度变化以每秒正弦绝对值度量（在 1∕2 处删失），即我们不区分左转和右转。这为我们提供了三个时间序列通道，给出二阶张量

#dmath($ bold(x)_s = (\( v_(s \, 1) \, a_(s \, 1) \, Delta_(s \, 1) \)^top \, dots.h \, \( v_(s \, 180) \, a_(s \, 180) \, Delta_(s \, 180) \)^top)^top in bb(R)^(180 times 3) \, $)

对于 1 ≤ s ≤ S。此外，有一个分类响应 Y#sub[s]; ∈{A, B, C}，指示行程 s 由哪位驾驶员驾驶。

图 9.1 展示了这三名驾驶员 A（上）、B（中）和 C（下）各自的前三个行程 x#sub[s];，每个行程 T = 180 秒；注意这 180 秒是在每个行程内的随机位置选取的。第一行红色线条显示加速度模式 (a#sub[t];)#sub[1≤t≤T];，第二行黑色线条显示角度变化模式 (Δ#sub[t];)#sub[1≤t≤T];，最后一行蓝色线条显示速度模式 (v#sub[t];)#sub[1≤t≤T];。

#fig("9.1", [驾驶员 A（上）、驾驶员 B（中）和驾驶员 C（下）的前 3 个行程；每个行程为 180 秒，红色显示加速度模式 (a#sub[t];)#sub[t];，黑色显示角度变化模式 (Δ#sub[t];)#sub[t];，蓝色显示速度模式 (v#sub[t];)#sub[t];], [#image("../figures/fig_ch09_9_1.png", width: 76%)])

表 9.1 总结了可用数据。我们总共有 932 个单独行程，并随机将这些行程划分为由 744 个行程组成的学习数据$cal(L)$和包含其余行程的测试数据$cal(T)$。目标是训练一个分类模型，将测试数据$cal(T)$正确分配给正确的驾驶员。作为特征信息，我们使用长度为 180 秒的远程信息处理数据 x#sub[s];。我们设计一个具有响应集$cal(Y) = { upright(A) \, upright(B) \, upright(C) }$的逻辑分类回归模型。因此，我们得到一个向量值参数 EF，其响应具有 3 个水平，见第 2.1.4 节。

#tab("9.1", [行程汇总以及学习数据集$cal(L)$和测试数据集$cal(T)$的选择], [#tablebody[
#table(
  columns: 5,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[驾驶员 A]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[驾驶员 B]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[驾驶员 C]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[总计]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[行程次数 S]],
  table.cell(align: left + horizon)[261],
  table.cell(align: left + horizon)[385],
  table.cell(align: left + horizon)[286],
  table.cell(align: left + horizon)[932],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[学习数据$cal(L)$]],
  table.cell(align: left + horizon)[209],
  table.cell(align: left + horizon)[307],
  table.cell(align: left + horizon)[228],
  table.cell(align: left + horizon)[744],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[测试数据$cal(T)$]],
  table.cell(align: left + horizon)[52],
  table.cell(align: left + horizon)[78],
  table.cell(align: left + horizon)[58],
  table.cell(align: left + horizon)[188],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均速度 v#sub[t];]],
  table.cell(align: left + horizon)[24.8],
  table.cell(align: left + horizon)[30.4],
  table.cell(align: left + horizon)[30.2],
  table.cell(align: left + horizon)[km/h],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均加速/制动 |a#sub[t];|]],
  table.cell(align: left + horizon)[0.56],
  table.cell(align: left + horizon)[0.61],
  table.cell(align: left + horizon)[0.74],
  table.cell(align: left + horizon)[m/s#super[2];],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均角度变化 Δ#sub[t];]],
  table.cell(align: left + horizon)[0.065],
  table.cell(align: left + horizon)[0.054],
  table.cell(align: left + horizon)[0.076],
  table.cell(align: left + horizon)[—sin—/s]
)
]])

为处理车联网数据 x#sub[s];，我们设计了一个 CN 网络架构，该架构具有三个卷积层 z#super[(CNj)];，1 ≤ j ≤ 3，每个卷积层之后接一个最大池化层 z#super[(Maxj)];，然后应用一个丢弃层 z#super[(DO)];，最后是一个提供逻辑响应分类的全连接 FN 层 z#super[(FN)];；这与 Gao–Wüthrich \[156\] 所使用的网络架构相同。代码见清单 9.3，其中描述了映射

#dmath($ bold(z)^(\( 8 : 1 \)) & = (bold(z)^(\( upright("FN") \)) compose bold(z)^(\( upright("DO") \)) compose bold(z)^(\( upright("Max3") \)) compose bold(z)^(\( upright("CN3") \)) compose bold(z)^(\( upright("Max2") \)) compose bold(z)^(\( upright("CN2") \)) compose bold(z)^(\( upright("Max1") \)) compose bold(z)^(\( upright("CN1") \))) :\
 & quad bb(R)^(T times 3) arrow.r \( 0 \, 1 \)^3 . $)

#envblock([清单 9.3 用于单次汽车行程分配的 CN 网络架构], [
#align(center)[#image("../figures/fig_ch09_x03.png", width: 100%)]
], listing: true)

第一个 CN 与池化层 z#super[(Max1)]; ∘z#super[(CN1)]; 使用 12 个滤波器将维度 180 × 3 映射为维度 58 × 12 的张量；最大池化使用向下取整 (9.11)。第二个 CN 与池化层 z#super[(Max2)]; ∘z#super[(CN2)]; 使用 10 个滤波器映射为 18 × 10，第三个 CN 与池化层 z#super[(Max3)]; ∘z#super[(CN3)]; 使用 8 个滤波器映射为 1 × 8。实际上，最后一个最大池化层是全局最大池化层，提取 8 个滤波器中的每一个的最大值。接下来，我们应用丢弃率为 30% 的丢弃层以防止过拟合。最后，我们应用全连接 FN 层，使用 softmax 输出激活函数将 8 个神经元映射到 3 个类别输出，该函数提供逻辑类别指数族（EF）的典范连接。网络架构汇总见清单 9.4。总共涉及 1’237 个需要拟合的网络参数。

#envblock([清单 9.4 个体汽车行程分配的 CN 网络架构汇总], [
#align(center)[#image("../figures/fig_ch09_x04.png", width: 100%)]
], listing: true)

我们选择学习数据$cal(L)$中的 744 个行程训练该网络以完成分类任务，见表 9.1。我们使用多类交叉熵损失函数，见 (4.19)，将学习数据$cal(L)$的 80% 作为训练数据$cal(U)$，其余 20% 作为验证数据$cal(V)$，以跟踪过拟合。我们使用回调函数取回验证损失最小的网络，回调函数参见清单 7.3。由于学习数据相对较小，且为减少随机性，我们使用 nagging 预测器，对 10 个不同的网络拟合结果（使用不同随机种子）取平均。这些拟合后的网络随后为我们提供映射

#dmath($ bold(z)^(\( 8 : 1 \)) : bb(R)^(T times 3) arrow.r \( 0 \, 1 \)^3 \, #h(2em) bold(x) mapsto bold(z)^(\( 8 : 1 \)) \( bold(x) \) = (z_A^(\( 8 : 1 \)) \( bold(x) \) \, z_B^(\( 8 : 1 \)) \( bold(x) \) \, z_C^(\( 8 : 1 \)) \( bold(x) \))^top \, $)

并且对每个行程$bold(x)_s in bb(R)^(T times 3)$，我们得到分类

#dmath($ hat(Y)_s = arg max_(y in { A \, B \, C }) z_y^(\( 8 : 1 \)) \( bold(x)_s \) . $)

表 9.2 展示了测试数据$cal(T)$上的样本外结果。平均而言，所有行程中超过 80% 被正确分配；纯随机分配的成功率将为 33%。这表明该分配问题可以相当成功地解决，而且 CN 网络架构确实能够学习远程信息处理行程数据 x#sub[s]; 中的结构，从而区分汽车驾驶员。这听起来很有前景。事实上，远程信息处理汽车驾驶数据似乎非常透明，这当然也引发了隐私问题。在不足之处，我们应当提到，从该方法中我们无法真正看出网络学到了什么，以及它如何区分不同行程。

#tab("9.2", [样本外混淆矩阵], [#tablebody[
#table(
  columns: 4,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[真实标签]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[驾驶员 A]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[驾驶员 B]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[驾驶员 C]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[预测标签 A]],
  table.cell(align: left + horizon)[39],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[2],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[预测标签 B]],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[66],
  table.cell(align: left + horizon)[6],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[预测标签 C]],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[50],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[正确分配的百分比]],
  table.cell(align: left + horizon)[75.0%],
  table.cell(align: left + horizon)[84.6%],
  table.cell(align: left + horizon)[86.2%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[测试数据中的出行次数]],
  table.cell(align: left + horizon)[52],
  table.cell(align: left + horizon)[78],
  table.cell(align: left + horizon)[58]
)
]])

有若干方法试图通过提取 CN 层中的滤波器激活值来可视化网络在不同层中学到的内容；另一些方法则试图对网络进行反演，以回溯哪些激活值和权重对某一输出贡献最大，例如我们提到 Shrikumar 等人的 DeepLIFT \[339\]。更多分析与参考文献参见 Meier–Wüthrich \[269\] 教程第 4 节。我们不再进一步讨论，并结束本例。

=== 9.3.3　实验：死亡率曲面建模

我们重新审视第 8.4.2 节的死亡率示例，其中我们使用 LSTM 架构处理原始死亡率数据以进行预测，见图 8.13。我们将对该架构作一个（微小）改动，即仅将 LSTM 编码器替换为 CN 网络编码器。这一方法已在文献中得到提倡，例如 Perla 等人\[301\]、Schnürch–Korn \[330\] 和 Wang 等人\[375\]。这些文献之间的一个主要区别在于，是将死亡率张量视为二阶张量（反映时间序列数据）还是三阶张量（将死亡率曲面视为图像）。在本例中，我们将把死亡率张量解释为单色图像，这要求我们通过增加一个通道分量来扩展 (8.23)

#dmath($ bold(x)_(t - tau : t - 1) & = \( bold(x)_(t - tau) \, dots.h \, bold(x)_(t - 1) \)^top\
 & = (M_(x \, s))_(t - tau lt.eq s lt.eq t - 1 \, med x_0 lt.eq x lt.eq x_1) in bb(R)^(tau times \( x_1 - x_0 + 1 \) times 1) = bb(R)^(5 times 100 times 1) \, $)

回看期为 τ = 5。LSTM 单元将该张量/矩阵编码为 20 维向量，随后将其与国家代码和性别代码的嵌入 (8.24) 拼接。我们在此使用相同架构，只是将 LSTM 部分替换为 (8.25) 中的 CN 网络，相应代码见代码清单 9.5 的第 14–17 行。

#envblock([代码清单 9.5 用于直接处理原始死亡率 (M#sub[x,t];)#sub[x,t]; 的 CN 网络架构], [
#align(center)[#image("../figures/fig_ch09_x05.png", width: 86%)]
], listing: true)

第 15 行将输入张量 5 × 100 × 1 映射为具有 10 个滤波器的张量 1 × 96 × 10，最大池化层将该张量缩减为 1 × 12 × 10，展平层将该张量编码为 120 维向量。随后将该向量与国家代码和性别代码的嵌入向量拼接，由此得到 r = 12′570 个网络参数，因此，LSTM 架构与 CN 网络架构使用的待拟合网络参数数量大致相同。我们接着采用与第 8.4.2 节相同的训练、验证和测试数据划分，即我们使用 1950 至 2003 年的数据拟合网络架构，随后用该架构预测 2004 至 2018 日历年。结果见表 9.3。

#tab("9.3", [日历年 2004 ≤ t ≤ 2018 的样本外均方损失比较；数值单位为 10#super[−4];], [#tablebody[
#table(
  columns: 7,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[女性]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[男性]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[LC]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[LSTM]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[CN]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[LC]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[LSTM]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[CN]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[奥地利 AUT]],
  table.cell(align: left + horizon)[0.765],
  table.cell(align: left + horizon)[0.312],
  table.cell(align: left + horizon)[0.635],
  table.cell(align: left + horizon)[2.527],
  table.cell(align: left + horizon)[1.169],
  table.cell(align: left + horizon)[1.569],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[比利时 BE]],
  table.cell(align: left + horizon)[0.371],
  table.cell(align: left + horizon)[0.311],
  table.cell(align: left + horizon)[0.290],
  table.cell(align: left + horizon)[2.835],
  table.cell(align: left + horizon)[0.960],
  table.cell(align: left + horizon)[1.100],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[瑞士 CH]],
  table.cell(align: left + horizon)[0.654],
  table.cell(align: left + horizon)[0.478],
  table.cell(align: left + horizon)[0.772],
  table.cell(align: left + horizon)[1.609],
  table.cell(align: left + horizon)[1.134],
  table.cell(align: left + horizon)[2.035],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[西班牙 ESP]],
  table.cell(align: left + horizon)[1.446],
  table.cell(align: left + horizon)[0.514],
  table.cell(align: left + horizon)[0.199],
  table.cell(align: left + horizon)[1.742],
  table.cell(align: left + horizon)[0.245],
  table.cell(align: left + horizon)[0.240],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[法国 FRA]],
  table.cell(align: left + horizon)[0.175],
  table.cell(align: left + horizon)[1.684],
  table.cell(align: left + horizon)[0.309],
  table.cell(align: left + horizon)[0.333],
  table.cell(align: left + horizon)[0.363],
  table.cell(align: left + horizon)[0.770],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[意大利 ITA]],
  table.cell(align: left + horizon)[0.179],
  table.cell(align: left + horizon)[0.330],
  table.cell(align: left + horizon)[0.186],
  table.cell(align: left + horizon)[0.874],
  table.cell(align: left + horizon)[0.320],
  table.cell(align: left + horizon)[0.421],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[荷兰 NL]],
  table.cell(align: left + horizon)[0.426],
  table.cell(align: left + horizon)[0.315],
  table.cell(align: left + horizon)[0.266],
  table.cell(align: left + horizon)[1.978],
  table.cell(align: left + horizon)[0.601],
  table.cell(align: left + horizon)[0.606],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[葡萄牙 POR]],
  table.cell(align: left + horizon)[2.097],
  table.cell(align: left + horizon)[0.464],
  table.cell(align: left + horizon)[0.416],
  table.cell(align: left + horizon)[1.848],
  table.cell(align: left + horizon)[1.239],
  table.cell(align: left + horizon)[1.880]
)
]])

我们观察到，在我们的案例中，CN 网络架构对女性群体给出了良好结果，而对男性群体，我们更倾向于 LSTM 架构。在现阶段，我们更愿意将其视为概念验证，因为我们尚未真正对网络架构进行微调，SGD 拟合也尚未完善，例如通常会使用更大的架构并结合丢弃法，等等。此处我们不做这些处理，但关于更精细的微调，可参考相关文献 Perla et al. \[301\]、Schnürch–Korn \[330\] 和 Wang et al. \[375\]。
