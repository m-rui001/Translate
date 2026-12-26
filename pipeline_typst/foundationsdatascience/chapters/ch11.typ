#import "../template.typ": *

// 第 11 章　小波

#heading(level: 1)[第 11 章　小波]

给定一个函数向量空间，我们希望得到一组能够张成该空间的正交归一基函数。傅里叶变换提供了一组基于正弦和余弦的基函数。我们经常处理具有有限支撑的函数，在这种情况下，我们希望基向量也具有有限支撑。此外，我们还希望有一种高效的算法，用于计算函数在该基下展开的系数。


#heading(level: 2)[11.1　伸缩]

我们通过首先引入伸缩来开始小波的构建。伸缩是一种将所有距离按同一因子缩放的映射。

#eqn($ => $)

伸缩方程是指这样一个方程：其中一个函数由它自身的缩放版本和平移版本的线性组合来定义。例如，

#eqn($ f(x) = sum_(k=0)^(d-1) c_k f(2x-k). $)

这方面的一个例子是 $f(x)$ =$f(2x) + f(2x -)$ 1)，其解 $f(x)$ 在 $0 <= x < 1$ 时等于 1，在其他处为零。该方程如下图所示。实线矩形是 $f(x)$，虚线矩形是 $f(2x)$ 和 $f(2x - 1).$。

#eqrows((
  $ f(x) $,
  $ f(2x) f(2x-1) $,
  $ 0 frac(1,2) 1 $
))

另一个例子是 $f(x)$ =$frac(1, 2)f(2x) + f(2x -)$ 1) +$frac(1, 2)f(2x - 2).$，下图展示了一个解。函数 $f(x)$ 用实线表示。函数 $frac(1, 2)f(2x),$ $f(2x + 1),$ 和 $frac(1, 2)f(2x -)$ 2) 用点线表示。

#eqrows((
  $ 1 $,
  $ f(x) f(2x-1) $,
  $ frac(1,2) f_(frac((2x) frac(1,2), 0 1 2)) (2x-2) $
))

若一个伸缩方程具有 $sum_(k=1)^(d-1) c_k f(2x - k)$) 的形式，则我们说方程中所有伸缩都是因子为二的缩减。

引理11.1 若一个所有伸缩都是因子为二的缩减的伸缩方程有解，则方程右侧的系数之和为二，或者解的积分 $integral_(-infinity)^infinity f(x) d x$ 为零。

证明：将伸缩方程两边从 $-infinity$ 到 $+infinity.$ 积分

#eqrows((
  $ integral_(-infinity)^infinity f(x) d x = integral_(-infinity)^infinity sum_(k=0)^(d-1) c_k f(2x-k) d x = sum_(k=0)^(d-1) c_k integral_(-infinity)^infinity f(2x-k) d x $,
  $ = sum_(k=0)^(d-1) c_k integral_(-infinity)^infinity f(2x) d x = frac(1,2) sum_(k=0)^(d-1) c_k integral_(-infinity)^infinity f(x) d x $
))

若 $integral_(-infinity)^infinity f(x) d x != 0,$，则两边同除以 $integral_(-infinity)^infinity f(x) d x$ 得 $sum_(k=0)^(d-1) c_k$ = 2

上述证明交换了求和与积分的次序。只要该函数的 1-范数有限，这一操作就是有效的。另请注意，二进伸缩方程存在非零解，其中所有伸缩都是因子 2 的缩减，而系数之和不等于二，例如

#eqn($ f(x) = f(2x) + f(2x-1) + f(2x-2) + f(2x-3) $)

或

#eqn($ f(x)=f(2x)+2f(2x-1)+2f(2x-2)+2f(2x-3)+f(2x-4). $)

在这些例子中，$f(x)$ 取正值和负值，且 $integral_(-infinity)^infinity f(x) d x = 0.$


#heading(level: 2)[11.2　Haar 小波]

设 $phi(x)$ 为伸缩方程 $f(x) = f(2x) + f(2x - 1)$ 的解。函数 $phi$ 称为尺度函数或尺度向量，用于生成二维函数族 $phi_(j k)(x) = phi(2^j x - k)$，其中 $j$ 和 $k$ 为非负整数。其他作者将 $phi_(j k) = phi(2^j x - k)$ 按 $2^(j/2)$ 进行缩放，使 2-范数 $integral_(-infinity)^infinity phi_(j k)^2 (t) d t$ 为 1。然而，出于教学目的，更倾向于简化记号以便于理解。

对于给定的 $j$ 值，平移版本 ${phi_(j k) | k >= 0}$ 张成一个空间 $V_j$。空间 $V_0, V_1, V_2, dots.c$ 越来越大，能够对函数给出越来越好的逼近。$phi(x)$ 是伸缩方程的解这一事实意味着，对任意固定的 $j$，$phi_(j k)$ 都是 ${phi_(j+1, k') | k' >= 0}$ 的线性组合，这保证了 $V_j subset.eq V_(j+1)$。正因如此，在设计小波系统时，希望尺度函数满足一个伸缩方程。对于给定的 $j$ 值，平移后的 $phi_(j k)$ 在 $integral phi_(j k)(x) phi_(j l)(x) d x = 0$ 对 $k != l$ 的意义下是正交的。

注意，对于每个 $j$，函数集合 $phi_(j k), k = 0, 1, 2, dots.c$ 构成向量空间 $V_j$ 的一组基，并且彼此正交。对所有 $j$ 和 $k$ 的基向量集合 $phi_(j k)$ 构成一个超完备基，并且对于不同的 $j$ 取值并不正交。由于 $phi_(j k)$、$phi_(j+1, 2k)$ 和 $phi_(j+1, 2k+1)$ 线性相关，对于每个 $j$ 取值，删除 $k$ 为奇数时的 $phi_(j+1, k)$，从而得到一组线性无关的基向量。为得到一组正交基向量，定义

#eqn($ psi_(j k)(x) = cases(
  1 quad & (2k)/2^j <= x < (2k+1)/2^j,
  -1 quad & (2k+1)/2^j <= x < (2k+2)/2^j,
  0 quad & "其他"
) $)

并将 $phi_(j, 2k)$ 替换为 $psi_(j+1, 2k)$。基本上，就是将三个函数 $phi(x)$、$phi(2x)$、$phi(2x - 1)$ 替换为两个函数 $phi(x)$ 和 $psi(x)$。

#heading(level: 3)[哈尔小波]

#eqn($ phi(x) = cases(1 quad & 0 <= x < 1, 0 quad & "其他") $)

#eqn($ psi(x) = cases(
  1 quad & 0 <= x < 1/2,
  -1 quad & 1/2 <= x < 1,
  0 quad & "其他"
) $)

基集变为

#eqrows((
  $ phi_(00), quad psi_(10) $,
  $ psi_(20), quad psi_(22) $,
  $ psi_(30), quad psi_(32), quad psi_(34), quad psi_(36) $,
  $ psi_(40), quad psi_(42), quad psi_(44), quad psi_(46), quad psi_(48), quad psi_(4,10), quad psi_(4,12), quad psi_(4,14) $
))

#figimg("11.1", [与Haar小波相关联的尺度函数集合。], "/figures/ch11_fig11_1.png", width: 86%)

要逼近一个只有有限支撑的函数，请选择尺度向量 $phi(x)$，使其尺度等于待表示函数的支撑尺度。接着，对某个固定的 $j$ 值，用一组尺度函数 $phi(2^j x - k), k = 0, 1, dots.c$ 来逼近该函数。$j$ 的值由所需逼近精度决定。基本上，$x$ 轴已被划分成大小为 $2^(-j)$ 的区间，并且在每个区间内该函数由一个固定值逼近。正是函数上的这一逼近被表达为基函数的线性组合。

一旦选定 $j$ 的值，就在 $2^j$ 个点上对该函数采样，每个宽度为 $2^(-j)$ 的区间内取一个点。设采样值为 $s_0, s_1, dots.c$。该函数的近似为 $sum_(k=0)^(2^j-1) s_k phi(2^j x - k)$，并由向量 $(s_0, s_1, dots.c, s_(2^j-1))$ 表示。现在的问题是用基向量而非非正交的尺度函数集合 $phi_(j k)(x)$ 来表示该函数的近似。下面的例子说明了这一点。

要表示对应于诸如 $(3, 1, 4, 8, 3, 5, 7, 9)$ 的向量，需要找到满足下式的 $c_i$：

#eqn($ mat(delim: "[", 3; 1; 4; 8; 3; 5; 7; 9) = mat(delim: "[",
  1, 1, 1, 0, 1, 0, 0, 0;
  1, 1, 1, 0, -1, 0, 0, 0;
  1, 1, -1, 0, 0, 1, 0, 0;
  1, 1, -1, 0, 0, -1, 0, 0;
  1, -1, 0, 1, 0, 0, 1, 0;
  1, -1, 0, 1, 0, 0, -1, 0;
  1, -1, 0, -1, 0, 0, 0, 1;
  1, -1, 0, -1, 0, 0, 0, -1
) mat(delim: "[", c_1; c_2; c_3; c_4; c_5; c_6; c_7; c_8). $)

第一列表示尺度函数 $phi(x)$，后续各列表示 $psi$。图 11.2 中的树展示了一种高效的方法，用于求出在上述基中表示向量 $(3, 1, 4, 8, 3, 5, 7, 9)$ 的系数。树中的每个顶点包含其两个子节点所代表量的平均值。根节点给出向量中元素的平均值，本例中为 5。这个平均值就是上述矩阵第一列中基向量的系数。第二个基向量将八个元素的平均值转换为前四个元素的平均值 4 和后四个元素的平均值 6，其系数为 -1。沿着树向上计算即可确定各基向量的系数。

#eqn($ mat(delim: "[", 3; 1; 4; 8; 3; 5; 7; 9) &= 5 mat(delim: "[", 1; 1; 1; 1; 1; 1; 1; 1) - mat(delim: "[", 1; 1; 1; 1; -1; -1; -1; -1) \
&quad - 2 mat(delim: "[", 1; 1; -1; -1; 0; 0; 0; 0) - 2 mat(delim: "[", 0; 0; 0; 0; 1; 1; -1; -1) + mat(delim: "[", 1; -1; 0; 0; 0; 0; 0; 0) \
&quad - 2 mat(delim: "[", 0; 0; 1; -1; 0; 0; 0; 0) - mat(delim: "[", 0; 0; 0; 0; 1; -1; 0; 0) - mat(delim: "[", 0; 0; 0; 0; 0; 0; 1; -1). $)

#figimg("11.2", [函数平均树], "/figures/ch11_fig11_2.png", width: 46%)

#heading(level: 2)[11.3　小波系统]

到目前为止，我们使用简单易懂的Haar小波解释了小波。现在考虑一般的小波系统。小波系统由来自伸缩方程的基本尺度函数$phi ( x ) ,$构建而成。基本尺度函数的伸缩和平移给出了二维的尺度函数集合$phi_(j k)$，其中

#eqn($ phi_(j k) (x) = phi (2^j x - k) . $)

对于固定的$j,$值，$phi_(j k)$张成一个空间$V_j .$。如果$phi ( x )$满足伸缩方程

#eqn($ phi (x) = sum_(k = 0)^(d - 1) c_k phi (2 x - k) , $)

则$phi_(j k)$是各$phi_(j +1 ,k)$的线性组合，这意味着$V_0 subset.eq V_1 subset.eq V_2 subset.eq V_3 dots.c .$


#heading(level: 2)[11.4　求解伸缩方程]

考虑求解伸缩方程

#eqn($ phi(x) = sum_(k=0)^(d-1) c_k phi(2x - k) $)

以得到一个小波系统的尺度函数。也许最简单的方法是先假设一个解，然后通过逐次逼近计算尺度函数，如下列用于 Daubechies 尺度函数的程序所示：

#eqn($ phi(x) = frac(1 + sqrt(3), 4) phi(2x) + frac(3 + sqrt(3), 4) phi(2x - 1) + frac(3 - sqrt(3), 4) phi(2x - 2) + frac(1 - sqrt(3), 4) phi(2x - 3). $)

所得的解实际上是 $phi(x)$ 在某个所需分辨率下的采样值。

程序 Compute-Daubechies：

通过生成一个向量来设置 $phi(x)$ 的初始近似，该向量的分量近似于 $phi(x)$ 在等距 $x$ 值处的采样值。

从伸缩方程的系数开始。

#eqn($ c_1 = frac(1 + sqrt(3), 4), quad c_2 = frac(3 + sqrt(3), 4), quad c_3 = frac(3 - sqrt(3), 4), quad c_4 = frac(1 - sqrt(3), 4) $)

执行以下循环，直到 $phi(x)$ 的值收敛。

#block(width: 100%, inset: (left: 1.4em), stroke: (left: 0.6pt + luma(150)))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  *begin*\

  通过对 $phi(x)$ 的相邻值取平均来计算 $phi(2x)$，并用零填充表示 $phi(2x)$ 的向量的剩余一半。\

  通过将 $phi(2x)$ 的内容平移适当距离来计算 $phi(2x - 1)$、$phi(2x - 2)$ 和 $phi(2x - 3)$，丢弃从右端移出的零并在左端补零。\

  使用上述 $phi(2x - 1)$、$phi(2x - 2)$ 和 $phi(2x - 3)$ 的值，在 $phi(2x)$ 的伸缩方程中计算 $phi(x)$ 的新近似。\

  *end*
]

若某个矩阵的特征向量为单位向量，则该迭代计算过程的收敛速度很快。

#figimg("11.3", [Daubechies 尺度函数及相应小波], "/figures/ch11_fig11_3.png", width: 76%)

求解伸缩方程的另一种方法

考虑伸缩方程 $phi(x) = frac(1, 2) phi(2x) + phi(2x - 1) + frac(1, 2) phi(2x - 2)$，并考虑支集在 $0 <= x < 2$ 中的连续解。

#eqrows((
  $ phi(0) = frac(1, 2) phi(0) + phi(-1) + phi(-2) = frac(1, 2) phi(0) + 0 + 0, quad phi(0) = 0 $,
  $ phi(2) = frac(1, 2) phi(4) + phi(3) + phi(2) = frac(1, 2) phi(2) + 0 + 0, quad phi(2) = 0 $,
  $ phi(1) = frac(1, 2) phi(2) + phi(1) + phi(0) = 0 + phi(1) + 0, quad phi(1) "任意" $
))

设 $phi(1) = 1$，则

#eqrows((
  $ phi(1/2) = frac(1, 2) phi(1) + phi(0) + frac(1, 2) phi(-1) = 1/2 $,
  $ phi(3/2) = frac(1, 2) phi(3) + phi(2) + frac(1, 2) phi(1) = 1/2 $,
  $ phi(1/4) = frac(1, 2) phi(1/2) + phi(-1/2) + frac(1, 2) phi(-3/2) = 1/4 . $
))

人们可以继续这一过程，计算更大的 $j$ 值下的 $phi(i/2^j)$，直到 $phi(x)$ 近似到所需精度。如果 $phi(x)$ 像本例中一样是一个简单的方程，就可以猜测它的形式，并验证该形式满足伸缩方程。


#heading(level: 2)[11.5　伸缩方程的条件]

我们希望得到一个函数向量空间的基，其中每个基向量都具有有限支撑，并且基向量彼此正交。这通过一个小波系统实现，该系统由一个满足伸缩方程的尺度函数的移位版本，以及一组不同尺度和移位的小波组成。为了使尺度函数具有非零积分，引理11.1要求伸缩方程的系数之和为 2。尽管 Haar 系统的尺度函数 $phi(x)$ 具有 $phi(x)$ 与 $phi(x-k)$（$k > 0$）正交的性质，但对于伸缩方程 $phi(x) = frac(1, 2) phi(2x) + phi(2x - 1) + frac(1, 2) phi(2x - 2)$ 的尺度函数而言，这一性质并不成立。尺度函数的整数移位正交以及尺度函数具有有限支撑这两个条件，对伸缩方程的系数施加了额外条件。这些条件将在接下来的两个引理中展开。

引理11.2 设

#eqn($ phi(x) = sum_(k=0)^(d-1) c_k phi(2x - k). $)

若对 $k != 0$，$phi(x)$ 与 $phi(x-k)$ 正交，且 $phi(x)$ 已归一化，使得 $integral_(-infinity)^infinity phi(x) phi(x-k) d x = delta(k)$，则 $sum_(i=0)^(d-1) c_i c_(i-2k) = 2 delta(k)$。

证明：假设 $phi(x)$ 已归一化，使得 $integral_(-infinity)^infinity phi(x) phi(x-k) d x = delta(k)$，则

#eqrows((
  $ integral_(-infinity)^infinity phi(x) phi(x - k) d x = integral_(-infinity)^infinity sum_(i=0)^(d-1) c_i phi(2x - i) sum_(j=0)^(d-1) c_j phi(2x - 2k - j) d x $,
  $ = sum_(i=0)^(d-1) sum_(j=0)^(d-1) c_i c_j integral_(-infinity)^infinity phi(2x - i) phi(2x - 2k - j) d x $
))

尺度系数与小波系数的方程如下。

#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #set text(size: 9.2pt)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.2em,
    row-gutter: 0.85em,
    align: center + horizon,
    $phi(x) = sum_(k=0)^(d-1) c_k phi(2x - k)$, $integral_(-infinity)^infinity phi(x) phi(x - k) d x = delta(k)$,
    $sum_(j=0)^(d-1) c_j = 2$, $sum_(j=0)^(d-1) c_j c_(j-2k) = 2 delta(k)$,
    $c_k = 0 quad "除非" quad 0 <= k <= d-1$, $d "为偶数"$,
    $sum_(j=0)^(d-1) c_(2j) = sum_(j=0)^(d-1) c_(2j+1)$, $psi(x) = sum_(k=0)^(d-1) b_k phi(x - k)$,
    $integral_(-infinity)^infinity phi(x) psi(x - k) d x = 0$, $integral_(-infinity)^infinity psi(x) d x = 0$,
    $integral_(-infinity)^infinity psi(x) psi(x - k) d x = delta(k)$, $sum_(i=0)^(d-1) (-1)^k b_i b_(i-2k) = 2 delta(k)$,
    $sum_(j=0)^(d-1) c_j b_(j-2k) = 0$, $sum_(j=0)^(d-1) b_j = 0$,
    $b_k = (-1)^k c_(d-1-k)$, [],
  )
]

人们据此设计小波系统，使上述条件得到满足。

由于

#eqrows((
  $ integral_(-infinity)^infinity phi(2x - i) phi(2x - 2k - j) d x = frac(1, 2) integral_(-infinity)^infinity phi(y - i) phi(y - 2k - j) d y $,
  $ = frac(1, 2) integral_(-infinity)^infinity phi(y) phi(y + i - 2k - j) d y $,
  $ = frac(1, 2) delta(2k + j - i), $
))

因此

#eqn($ integral_(-infinity)^infinity phi(x) phi(x - k) d x = sum_(i=0)^(d-1) sum_(j=0)^(d-1) c_i c_j frac(1, 2) delta(2k + j - i) = frac(1, 2) sum_(i=0)^(d-1) c_i c_(i-2k). $)

由于 $phi(x)$ 已归一化，使得 $integral_(-infinity)^infinity phi(x) phi(x-k) d x = delta(k)$，由此可得

#eqn($ sum_(i=0)^(d-1) c_i c_(i-2k) = 2 delta(k). $)

引理11.2给出了伸缩方程系数的一个必要但不充分条件，即尺度函数的平移之间要正交。应当注意，引理11.2的条件对以下三角形的或分段二次解并不成立：

#eqn($ phi(x) = frac(1, 2) phi(2 x) + phi(2 x - 1) + frac(1, 2) phi(2 x - 2) $)

及

#eqn($ phi(x) = frac(1, 4) phi(2 x) + frac(3, 4) phi(2 x - 1) + frac(3, 4) phi(2 x - 2) + frac(1, 4) phi(2 x - 3) $)

它们相互重叠而不正交。

要使 $phi(x)$ 具有有限支集，伸缩方程只能含有限项。这在以下引理中得以证明。

引理11.3 若 0 $<= x < d$ 是 $phi(x),$ 的支集，且整数平移集合 ${ phi(x -)$ $k | k >= 0 },$ 线性无关，则 $c_k$ = 0，除非 $0 <= k <= d - 1.$

证明：若 $phi(x)$ 的支集是 $0 <= x < d,$，则 $phi(2x)$ 的支集是 $0 <= x < frac(d, 2).$。若

#eqn($ phi(x) = sum_(k=-infinity)^infinity c_k phi(2x - k) $)

方程两边的支集必须相同。由于 $phi(x - k)$) 线性无关，求和的上下限实际上从 $k$ = 0 到 $d -$ 1，并且

#eqn($ phi(x) = sum_(k=0)^(d-1) c_k phi(2x - k) . $)

由此可得，除 $0 <= k <= d - 1.$ 的情况外 $c_k$ = 0，即

整数移位的线性无关性条件对证明至关重要，若无此条件，该引理不成立。

还应注意，当 $k != 0$ 时 $sum_(i =0)^(d - 1) c_i c_(i - 2 k)$ = 0，这意味着 $d$ 为偶数，因为当 $d$ 为奇数且 $k$ = $frac(d - 1, 2)$ 时。

#eqn($ sum_(i=0)^(d-1) c_i c_(i-2k) = sum_(i=0)^(d-1) c_i c_(i-d+1) = c_(d-1) c_0 . $)

要使$c_(d - 1) c_0$为零，$c_(d - 1)$或$c_0$必须为零。由于$c_0$ = 0或$c_(d - 1)$ = $0 ,$，只有$d -$ - 1个非零系数。从现在起，我们假设$d$为偶数。如果伸缩方程有$d$项，且系数满足线性方程$sum_(k =0)^(d - 1) c_k$ = 2以及$frac(d, 2)$个二次方程$sum_(i =0)^(d - 1) c_i c_(i - 2 k) = 2 delta ( k )$（其中$1 <= k <= frac(d - 1, 2) ,$），那么对于$d > 2$，有$frac(d, 2) -$ - 1个系数可用于设计小波系统以获得所需性质。


#heading(level: 2)[11.6　由尺度函数导出小波]

在小波系统中，母小波由尺度函数 $phi(x)$ 的缩放版本的整数平移的线性组合构造而成。设母小波 $psi(x)$ 由 $psi(x) = sum_(k=0)^(d-1) b_k phi(2x - k)$ 给出。要求母小波 $psi(x - k)$ 的整数平移相互正交，并且母小波的整数平移与尺度函数 $phi(x)$ 正交。这些条件对系数 $b_k$ 施加了限制，这正是接下来两个引理的主题。

引理11.4（$psi(x)$与$psi(x - k)$的正交性）设$psi(x)$=$sum_(k=0)^(d - 1) b_k phi(2x - k).$。若$psi(x)$与$psi(x - k)$在 $k != 0$ 时正交，且$psi(x)$已经规范化$k = 0$，使得$integral_(-infinity)^infinity psi(x) psi(x - k) d x = delta(k),$，则

#eqn($ sum_(i=0)^(d-1) (-1)^k b_i b_(i-2k) = 2 delta(k) . $)

证明：类似于引理11.2。

引理11.5（$phi(x)$ 与 $psi(x - k)$ 的正交性）设 $phi(x) = sum_(k=0)^(d-1) c_k phi(2x - k)$ 且 $psi(x) = sum_(k=0)^(d-1) b_k phi(2x - k)$。若

#eqn($ integral_(-infinity)^infinity phi(x) phi(x - k) d x = delta(k) quad "且" quad integral_(-infinity)^infinity phi(x) psi(x - k) d x = 0 $)

对所有 $k$ 成立，则 $sum_(i=0)^(d-1) c_i b_(i-2k) = 0$ 对所有 $k$ 成立。

证明：

#eqn($ integral_(x=-infinity)^infinity phi(x) psi(x-k) d x = integral_(x=-infinity)^infinity sum_(i=0)^(d-1) c_i phi(2x-i) sum_(j=0)^(d-1) b_j phi(2x-2k-j) d x = 0 . $)

交换积分与求和的次序

#eqn($ sum_(i=0)^(d-1) sum_(j=0)^(d-1) c_i b_j integral_(x=-infinity)^infinity phi(2x-i) phi(2x-2k-j) d x = 0 $)

代入$y = 2x - i$，可得

#eqn($ frac(1, 2) sum_(i=0)^(d-1) sum_(j=0)^(d-1) c_i b_j integral_(y=-infinity)^infinity phi(y) phi(y-2k-j+i) d y = 0 $)

因此，

#eqn($ sum_(i=0)^(d-1) sum_(j=0)^(d-1) c_i b_j delta(2k+j-i) = 0 $)

对$j$求和，可得

#eqn($ sum_(i=0)^(d-1) c_i b_(i-2k) = 0 $)

引理11.5给出了母小波的整数平移与尺度函数正交时，$phi(x)$ 和 $psi(x)$ 方程中系数的条件。此外，母小波的整数平移与尺度函数正交还要求 $b_k = (-1)^k c_(d - 1 - k).$

引理11.6 设尺度函数 $phi(x)$ 等于 $sum_(k=0)^(d-1) c_k phi(2x-k)$，小波函数 $psi(x)$ 等于 $sum_(k=0)^(d-1) b_k phi(2x-k).$。若尺度函数正交

#eqn($ integral_(-infinity)^infinity phi(x) phi(x-k) d x = delta(k) $)

且小波函数与尺度函数正交

#eqn($ integral_(x=-infinity)^infinity phi(x) psi(x-k) d x = 0 $)

对所有 $k,$ 成立，则 $b_k = (-1)^k c_(d - 1 - k).$

证明：由引理11.5，对所有 $k.$，$sum_(j=0)^(d-1) c_j b_(j - 2k)$ = 0。将 $sum_(j=0)^(d-1) c_j b_(j - 2k)$ = 0 按奇偶下标分开，得到

#eq("(11.1)", $ sum_(j=0)^(frac(d, 2)-1) c_(2j) b_(2j-2k) + sum_(j=0)^(frac(d, 2)-1) c_(2j+1) b_(2j+1-2k) = 0 $)

对所有 $k.$ 成立

#eqrows((
  $ c_0 b_0 + c_2 b_2 + c_4 b_4 + dots.c + c_1 b_1 + c_3 b_3 + c_5 b_5 + dots.c = 0 quad k = 0 $,
  $ c_2 b_0 + c_4 b_2 + dots.c + c_3 b_1 + c_5 b_3 + dots.c = 0 quad k = 1 $,
  $ c_4 b_0 + dots.c + c_5 b_1 + dots.c = 0 quad k = 2 $
))

由引理11.2和引理11.4，$sum_(j=0)^(d-1) c_j c_(j - 2k) = 2 delta(k)$ 且 $sum_(j=0)^(d-1) b_j b_(j - 2k) = 2 delta(k)$ 对所有 $k$ 成立。将奇数项与偶数项分开，得

#eq("(11.2)", $ sum_(j = 0)^(frac(d, 2) - 1) c_(2 j) c_(2 j - 2 k) + sum_(j = 0)^(frac(d, 2) - 1) c_(2 j + 1) c_(2 j + 1 - 2 k) = 2 delta(k) $)

且

#eq("(11.3)", $ sum_(j = 0)^(frac(d, 2) - 1) b_(2 j) b_(2 j - 2 k) + sum_(j = 0)^(frac(d, 2) - 1) (-1)^j b_(2 j + 1) b_(2 j + 1 - 2 k) = 2 delta(k) $)

对所有 $k.$

#eqrows((
  $ c_0 c_0 + c_2 c_2 + c_4 c_4 + dots.c + c_1 c_1 + c_3 c_3 + c_5 c_5 + dots.c = 2 quad k = 0 $,
  $ c_2 c_0 + c_4 c_2 + dots.c + c_3 c_1 + c_5 c_3 + dots.c = 0 quad k = 1 $,
  $ c_4 c_0 + dots.c + c_5 c_1 + dots.c = 0 quad k = 2 $,
  $ b_0 b_0 + b_2 b_2 + b_4 b_4 + dots.c + b_1 b_1 - b_3 b_3 + b_5 b_5 - dots.c = 2 quad k = 0 $,
  $ b_2 b_0 + b_4 b_2 + dots.c - b_3 b_1 + b_5 b_3 - dots.c = 0 quad k = 1 $,
  $ b_4 b_0 + dots.c + b_5 b_1 - dots.c = 0 quad k = 2 $
))

令 $C_e$ =$( c_0 , c_2 , . . . , c_(d - 2) ) , C_o$ =$( c_1 , c_3 , . . . , c_(d - 1) ) , B_e$ =$( b_0 , b_2 , . . . , b_(d - 2) ) ,$，且 $B_o$ = $( b_1 , b_3 , . . . , b_(d - 1) ) .$。式(12.1)、式(12.2)和式(11.3)可以表示为这些序列的卷积#footnote[$( a_0 , a_1 , . . . , a_(d - 1) )$与$( b_0 , b_1 , . . . , b_(d - 1) )$的卷积记作$( a_0 , a_1 , . . . , a_(d - 1) ) ast ( b_0 , b_1 , . . . , b_(d - 1) )$，是序列$( a_0 b_(d - 1) , a_0 b_(d - 2) + a_1 b_(d - 1) , a_0 b_(d - 3) + a_1 b_(d - 2) + a_3 b_(d - 1) . . . , a_(d - 1) b_0 ) .$]。式(12.1)为 $C_e ast B_e^R + C_o ast B_o^R = 0 ,$，式(12.2)为 $C_e ast C_e^R + C_o ast C_o^R = delta(k) ,$，式(11.3)为 $B_e ast B_e^R + B_o ast B_o^R = delta(k) ,$，其中上标 $R$ 表示序列反转。这些方程可以写成矩阵形式：

#eqrows((
  $ mat(delim: "(", C_e, C_o  C_e^R, B_e^R  2 delta, 0)) $,
  $ ast_(R R) = $,
  $ mat(B_e, B_o  C_o, B_o  0, 2 delta) $
))

取傅里叶变换或$z$变换可得

#eqrows((
  $ mat(delim: "(", F(C_e), F(C_o)  F(C_e^R), F(B_e^R)  2, 0)) $,
  $ R_R = $,
  $ mat(F(B_e), F(B_o)  F(C_o), F(B_o)  0, 2) $
))

其中$F$表示该变换。取行列式可得

#eqn($ (F(C_e) F(B_o) - F(B_e) F(C_o)) (F(C_e) F(B_o) - F(C_o) F(B_e)) = 4 $)

因此，$F ( C_e ) F ( B_o ) - F ( C_o ) F ( B_e ) = 2$，而逆变换给出

#eqn($ C_e ast B_o - C_o ast B_e = 2 delta(k) $)

与$C_e^R$卷积可得

#eqn($ C_e^R ast C_e ast B_o - C_e^R ast B_e ast C_o = C_e^R ast 2 delta(k) $)

现在$sum_(j =0)^(d - 1) c_j b_(j - 2 k)$ = 0，所以$- C_e^R ast B_e = C_o^R ast B_o .$，因此

#eqrows((
  $ C_e^R ast C_e ast B_o + C_o^R ast B_o ast C_o = 2 C_e^R ast delta(k) $,
  $ (C_e^R ast C_e + C_o^R ast C_o) ast B_o = 2 C_e^R ast delta(k) $,
  $ 2 delta(k) ast B_o = 2 C_e^R ast delta(k) $,
  $ C_e = B_o^R $
))

因此，对偶数$i.$有$c_i = 2 b_(d - 1 - i)$。用类似论证，与$C_0^R$卷积可得

#eqn($ C_0^R ast C_e ast B_0 - C_0^R ast C_0 ast B_e = 2 C_0^R delta(k) $)

由于$C^R ast B_0 = - C_0^R ast B_e$

#eqrows((
  $ -C_e^R ast C_e^R ast B_e - C_0^R ast C_0 ast B_e = 2 C_0^R delta(k) $,
  $ -(C_e ast C_e^R + C_0^R ast C_0) ast B_e = 2 C_0^R delta(k) $,
  $ -2 delta(k) B_e = 2 C_0^R delta(k) $,
  $ -B_e = C_0^R $
))

因此，对所有奇数$i$有$c_i = - 2 b_(d - 1 - i)$，从而对所有$i.$有$c_i = ( - 1)^i 2 b_(d - 1 - i)$


#heading(level: 2)[11.7　小波正交的充分条件]

第11.6节给出了尺度函数和小波定义中的$b_k$和$c_k$对于某些正交性质的必要条件。在本节中，我们证明这些条件对于某些正交条件也是充分的。人们希望小波系统满足某些条件。

1.$phi(x). psi_j (2^j x - k),$ 所有尺度和位移的小波均与尺度函数正交

#glistx((
  [所有小波彼此正交。即],
))

#eqn($ integral_(-infinity)^infinity psi_j (2^j x - k) psi_l (2^l x - m) d x = delta(j - l) delta(k - m) $)

3.$phi(x)$ 与 $psi_(j k), j <= l$ 以及所有 $k,$ 张成 $V_l,$，即由 $phi(2^l x - k)$ 对所有 $k.$ 张成的空间

这些条目在以下引理中证明。第一个引理给出了定义中小波系数 $b_k$ 的充分条件

#eqn($ psi(x) = sum_k b_k psi(2 x - k) $)

使小波与尺度函数正交。该引理表明，若小波系数等于尺度系数的逆序并交替取负号，则小波与尺度函数正交。

引理11.7 若 $b_k = (-1)^k c_(d - 1 - k),$，则对所有 $j$ 和 $l.$ 有 $integral_(-infinity)^infinity phi(x) psi(2^j x - l) d x = 0$

证明：假设 $b_k = (-1)^k c_(d - 1 - k).$ 我们首先证明，对于 $k.$ 的所有值，$phi(x)$) 与 $psi(x - k)$) 正交。然后我们修改证明，以表明对于所有 $j$ 和 $k.$，$phi(x)$ 与 $psi(2^j x - k)$ 正交。

假设 $b_k = (-1)^k c_(d - 1 - k).$ 则

#eqrows((
  $ integral_(-infinity)^infinity phi(x) psi(x - k) = integral_(-infinity)^infinity sum_(i=0)^(d-1) c_i phi(2x - i) sum_(j=0)^(d-1) b_j phi(2x - 2k - j) d x $,
  $ = sum_(i=0)^(d-1) sum_(j=0)^(d-1) c_i (-1)^j c_(d-1-j) integral_(-infinity)^infinity phi(2x - i) phi(2x - 2k - j) d x $,
  $ = sum_(i=0)^(d-1) sum_(j=0)^(d-1) (-1)^j c_i c_(d-1-j) delta(i - 2k - j) $,
  $ = sum_(j=0)^(d-1) (-1)^j c_(2k+j) c_(d-1-j) $,
  $ = 0 = c_(2k) c_(d-1) - c_(2k+1) c_(d-2) + dots.c + c_(d-2) c_(2k-1) - c_(d-1) c_(2k) $
))

最后一步要求 $d$ 为偶数，这是我们已对所有尺度函数所作的假设。

对于小波为 $psi(2^j - l),$ 的情况，首先将 $phi(x)$ 表示为 $phi(2^(j - 1) x - n).$ 的线性组合。现在对每一项

#eqn($ integral_(-infinity)^infinity phi(2^(j-1) x - m) psi(2^j x - k) d x = 0 $)

为看出这一点，代入 $y = 2^(j - 1) x.$，则

#eqn($ integral_(-infinity)^infinity phi(2^j x - m) psi(2^j x - k) d x = frac(1, 2^(j - 1)) integral_(-infinity)^infinity phi(y - m) psi(2 y - k) d y $)

根据前面的论证，该式为 0。

下一个引理给出了系数 $b_k$ 的条件，这些条件足以使小波正交。

引理11.8 若 $b_k = (-1)^k c_(d - 1 - k),$，则

#eqn($ integral_(-infinity)^infinity frac(1, 2^j) psi_j (2^j x - k) frac(1, 2^k) psi_l (2^l x - m) d x = delta(j - l) delta(k - m) . $)

证明：第一层小波是正交的。

#eqrows((
  $ integral_(-infinity)^infinity psi(x) psi(x - k) d x = integral_(-infinity)^infinity sum_(i = 0)^(d - 1) b_i phi(2 x - i) sum_(j = 0)^(d - 1) b_j phi(2 x - 2 k - j) d x $,
  $ = sum_(i = 0)^(d - 1) b_i sum_(j = 0)^(d - 1) b_j integral_(-infinity)^infinity phi(2 x - i) phi(2 x - 2 k - j) d x $,
  $ = sum_(i = 0)^(d - 1) sum_(j = 0)^(d - 1) b_i b_j delta(i - 2 k - j) $,
  $ = sum_(i = 0)^(d - 1) b_i b_(i - 2 k) $,
  $ = sum_(i = 0)^(d - 1) (-1)^i c_(d - 1 - i) (-1)^(i - 2 k) c_(d - 1 - i + 2 k) $,
  $ = sum_(i = 0)^(d - 1) (-1)^(2 i - 2 k) c_(d - 1 - i) c_(d - 1 - i + 2 k) $
))

用 $j$ 替换 $d - 1 - i$ 得到

#eqn($ sum_(j = 0)^(d - 1) c_j c_(j + 2 k) = 2 delta(k) $)

小波尺度不同时的正交性示例。

#eqrows((
  $ integral_(-infinity)^infinity psi (2 x ) psi ( x - k ) d x = integral_(-infinity)^infinity sum_(i =0)^(d - 1) b_i phi (4 x - i ) sum_(j =0)^(d - 1) b_j phi (2 x - 2 k - j ) d x $,
  $ = sum_(i =0)^(d - 1) sum_(i =0)^(d - 1) b_i b_j integral_(-infinity)^infinity phi (4 x - i ) phi (2 x - 2 k - j ) d x $
))

由于$phi (2 x - 2 k - j ) = sum_(l =0)^(d - 1) c_l phi (4 x - 4 k - 2 j - l )$

#eqrows((
  $ integral_(-infinity)^infinity psi (2 x ) psi ( x - k ) d x = sum_(i =0)^(d - 1) sum_(j =0)^(d - 1) sum_(l =0)^(d - 1) b_i b_j c_l integral_(-infinity)^infinity psi (4 x - i ) phi (4 x - 4 k - 2 j - l ) d x $,
  $ = sum_(i =0)^(d - 1) sum_(j =0)^(d - 1) sum_(l =0)^(d - 1) b_i b_j c_l delta ( i - 4 k - 2 j - l ) $,
  $ = sum_(i =0)^(d - 1) sum_(j =0)^(d - 1) b_i b_j c_(i - 4 k - 2 j) $
))

由于$sum_(j =0)^(d - 1) c_j b_(j - 2 k) = 0 , sum_(i =0)^(d - 1) b_i c_(i - 4 k - 2 j) = delta ( j - 2 k )$，因此

#eqn($ integral_(-infinity)^infinity psi (2 x ) psi ( x - k ) d x = sum_(j =0)^(d - 1) b_j delta ( j - 2 k ) = 0 . $)

尺度函数与不同尺度小波的正交性。

#eqrows((
  $ integral_(-infinity)^infinity phi ( x ) psi (2 x - k ) d x = integral_(-infinity)^infinity sum_(j =0)^(d - 1) c_j phi (2 x - j ) psi (2 x - k ) d x $,
  $ = sum_(j =0)^(d - 1) c_j integral_(-infinity)^infinity phi (2 x - j ) psi (2 x - k ) d x $,
  $ = frac(1, 2) sum_(j =0)^(d - 1) c_j integral_(-infinity)^infinity phi ( y - j ) psi ( y - k ) "dy" $,
  $ = 0 $
))

如果$psi$的尺度为$2^j , phi$，则可展开为$phi$的线性组合，其尺度为$2^j$，而它们都与$psi.$正交。


#heading(level: 2)[11.8　用小波表示函数]

给定具有尺度函数 $phi$ 和母小波 $psi$ 的小波系统，我们希望用该小波系统的标准正交基来表示函数 $f(x)$。首先，我们将用尺度函数 $phi_(j k)(x) = phi(2^j x - k).$ 来表示 $f(x)$。为此，我们将构建一棵类似于图11.2中Haar系统的树，只是系数的计算会复杂得多。回想一下，树中某一层的系数是用该层精度的尺度函数表示 $f(x)$ 的系数。

令 $f(x)$ =$sum_(k=0)^infinity a_(j k) phi_j(x - k)$，其中 $a_(j k)$ 是用第 $j$ 层尺度函数展开 $f(x)$ 时的系数。由于 $phi_j(x - k)$ 彼此正交

#eqn($ a_(j k) = integral^infinity f ( x ) phi_j ( x - k ) d x. $)

用 $phi_(j+1)$ 展开 $phi_j$ 得到 $x = -infinity$

#eqrows((
  $ a_(j k) = integral_(x = -infinity)^infinity f(x) sum_(m=0)^(d-1) c_m phi_(j+1)(2x - 2k - m) d x $,
  $ = sum_(m=0)^(d-1) c_m integral_(x = -infinity)^infinity f(x) phi_(j+1)(2x - 2k - m) d x $,
  $ = sum_(m=0)^(d-1) c_m a_(j+1,2k+m) $
))

令 $n = 2k + m.$。现在 $m = n - 2k.$。然后

#eq("(11.4)", $ a_(j k) = sum_(n=2k)^(d-1) c_(n-2k) a_(j+1,n) $)

在构造与图11.2类似的树时，叶节点处的值是在大小为$2^(- j)$的区间内对函数采样得到的值。使用式11.4在沿树向上移动时计算数值。如果我们想用尺度函数表示$f(x)$)，就可以使用树中的系数。然而，我们希望用一个尺度函数来表示$f(x)$)，该尺度函数的尺度是$f(x)$的支撑，并结合小波，从而得到一组正交基函数。要做到这一点，我们需要计算小波的系数。树根处的值就是尺度函数的系数。然后我们沿树向下移动，计算小波的系数。


#heading(level: 2)[11.9　设计小波系统]

在设计小波系统时，伸缩方程中有许多参数。如果在伸缩方程中使用$d$项，就可以用一个自由度来满足

#eqn($ sum_(i=0)^(d-1) c_i = 2 $)

这保证了存在一个具有非零均值的解。另外的$frac(d, 2)$个自由度用于满足

#eqn($ sum_(i=0)^(d-1) c_i c_(i-2k) = delta(k) $)

这保证了正交性。剩余的$frac(d, 2) -$个自由度可用于获得一些理想性质，例如光滑性。光滑性似乎与尺度函数的消失矩有关。有关系统设计的内容超出了本书的范围，可在文献中找到。


#heading(level: 2)[11.10　应用]

小波广泛用于图像和语音的数据压缩，以及计算机视觉中的图像表示。与傅里叶变换的正弦和余弦不同，小波除了具有频率信息外，还具有空间局部性，这对于更好地理解图像内容以及将不同图像的片段相互关联非常有用。小波也被用于在高度嘈杂的信道上发送数据的电力线通信协议中。


#heading(level: 2)[11.11　文献注记]

1909年，阿尔弗雷德·哈尔（Alfred Haar）提出了具有有限支撑的函数的规范正交基。在其基础上，Daubechies \[Dau90\] 推广了哈尔的工作并开创了小波领域。关于小波的参考文献很多。一些可能有用的包括 Strang 和 Nguyen 的《小波与滤波器组》\[SN97\]，以及 Burrus、Gopinath、Guo 的《小波与小波变换入门》\[BGG97\]。


#heading(level: 2)[11.12　习题]

练习11.1 给出膨胀方程$f ( x ) = f (2 x )+ f (2 x - k )$的一个解，使其满足$f (0) = 1 .$。假设$k$为整数。

练习11.2 除 $f(x)=1$（当 $0 <= x < 1$）和 $f(x)=0$（其他情形）的常数倍之外，方程 $f(x) = f(2x) + f(2x - 1)$ 是否还有其他解？

练习11.3 是否存在满足 $f(x)$ =$frac(1,2)f(2x)$ +$f(2x-)$ 1) +$frac(1,2)f(2x-)$ 2) 且 $f(0)=f(1)=1$ 和 $f$ (2)=0 的解？

练习11.4 伸缩方程的解是什么？

#eqn($ f(x) = f(2x) + f(2x - 1) + f(2x - 2) + f(2x - 3) $)

练习11.5 考虑伸缩方程

#eqn($ f(x) = f(2x) + 2 f(2x - 1) + 2 f(2x - 2) + 2 f(2x - 3) + f(2x - 4) $)

#glistx((
  [该伸缩方程的解是什么？],
  [$integral_(-infinity)^infinity f(x) d$ 的值是多少？],
))

练习11.6 下列各族的伸缩方程的解分别是什么？

#eqrows((
  $ 1. f(x) = f(2x) + f(2x - 1) $,
  $ f(x) = frac(1, 12) f(2x) + frac(1, 21) f(2x - 1) + frac(1, 21) f(2x - 2) + frac(1, 21) f(2x - 3) $,
  $ f(x) = frac(1 2, 4) f(2x) + frac(2 1, 4) f(2x - 1) + frac(2 1, 4) f(2x - 2) + frac(2 1, 4) f(2x - 3) + frac(1, 4) f(2x - 4) + frac(1, 4) f(2x - 5) $,
  $ + frac(1, 4) f(2x - 6) + frac(1, 4) f(2x - 7) $,
  $ f(x) = frac(1, k) f(2x) + frac(1, k) f(2x) + dots.c + frac(1, k) f(2x) $,
  $ 2. f(x) = frac(1, 13) f(2x) + frac(2, 33) f(2x - 1) + frac(2, 33) f(2x - 2) + frac(1, 31) f(2x - 3) $,
  $ f(x) = frac(1 3, 1 4) f(2x) + frac(3 3, 4 4) f(2x - 1) + frac(3 3, 4 4) f(2x - 2) + frac(3 1, 4 1) f(2x - 3) $,
  $ f(x) = frac(14, 51) f(2x) + frac(44, 5k) f(2x - 1) + frac(44, 5) f(2x - 2) + frac(41, 5) f(2x - 3) $,
  $ f(x) = frac(51, k) f(2x) + frac(5k - 1, k) f(2x - 1) + frac(k - 1, k) f(2x - 2) + frac(1, k) f(2x - 3) $
))

#eqrows((
  $ 3. f(x) = frac(1, 2^3) f(2x) + frac(1, 2^1) f(2x - 1) + frac(1, 2^3) f(2x - 2) + frac(1, 2^1) f(2x - 3) $,
  $ f(x) = frac(2^3, 2^5) f(2x) - frac(2^1, 3^2) f(2x - 1) + frac(2^3, 2^5) f(2x - 2) - frac(2^1, 3^2) f(2x - 3) $,
  $ f(x) = frac(2^5, 2) f(2x) - frac(3^2, 2) f(2x - 1) + frac(2^5, 2) f(2x - 2) - frac(3^2, 2) f(2x - 3) $,
  $ f(x) = frac(2^(1 + 2k), 2) f(2x) - frac(2^k - 1, 2) f(2x - 1) + frac(1 + 2^(2k), 2) f(2x - 2) - frac(2^k - 1, 2) f(2x - 3) $,
  $ 4. f(x) = frac(1, 3^4) f(2x) + frac(2, 3^1) f(2x - 1) + frac(2, 3^5) f(2x - 2) + frac(1, 3^2) f(2x - 3) $,
  $ f(x) = (3^4)/(3^7) f(2x) - (3^1)/(4^3) f(2x - 1) + (3^5)/(3^8) f(2x - 2) - (3^2)/(5^3) f(2x - 3) $,
  $ f(x) = (3^7)/3 f(2x) - (4^3)/3 f(2x - 1) + (3^8)/3 f(2x - 2) - (5^3)/3 f(2x - 3) $,
  $ f(x) = frac(3^1 + 3k, 3) f(2x) - frac(2 - 3k, 3) f(2x - 1) + frac(2 + 3^3 k, 3) f(2x - 2) - frac(1 - 3k, 3) f(2x - 3) $
))

练习11.7

#glistx((
  [伸缩方程 $f(x)$ =$frac(1,2)f(2x)+frac(3,2)f(2x-)$ 1) 的解是什么？提示：编写一个程序看看解的样子。编写一个程序看看解的样子。],
))

#glistx((
  [当方程改为 $f(x)$ =$frac(1,3)f(2x)+$ 时，$frac(5,3)f(2x-)$ 的解 1) 如何变化？],
))

3.$f(2x) + 3 f(2x -)$ 若系数不再像 $f(x) =$ 中那样和为二，则解1)如何变化？

练习11.8 若 $f(x)$ 受频带限制 $2 pi,$，证明

#eqn($ f(x) = sum_(k=0)^infinity f(k) frac(op("sin")(pi(x - k)), pi(x - k)). $)

提示：使用奈奎斯特采样定理，该定理表明受频带 $2 pi$ 限制的函数完全由间隔一个单位的采样确定。注意，这一结果意味着

#eqn($ f(k) = integral_(-infinity)^infinity f(x) frac(op("sin")(pi(x - k)), pi(x - k)) d x $)

练习11.9 计算由伸缩方程  得到的尺度函数的近似

#eqn($ phi(x) = frac(1 + 3, 4) phi(2x) + frac(3 + sqrt(3), 4) phi(2x - 1) + frac(3 - sqrt(3), 4) phi(2x - 2) + frac(1 - sqrt(3), 4) phi(2x - 3). $)

练习11.10 设 $f(x)$ 由半圆 $(x - frac(1, 2))^2 + y^2$ =$frac(1, 4)$ 和 $y >=$ 0 组成，其中 $0 <= x <=$ 1，其余为0。

#glistx((
  [使用精度 $j$ = 4，求出尺度函数和小波的系数，其中小波 $j$ 由膨胀方程 $D_4$ 定义， 对应 $D_4$，由膨胀方程  定义，],
))

#eqn($ phi(x) = frac(1 + 3, 4) phi(2x) + frac(3 + 3, 4) phi(2x - 1) + frac(3 - sqrt(3), 4) phi(2x - 2) + frac(1, 4) sqrt(3) phi(2x - 3) $)

#glistx((
  [对精度 $j = 4 .$ 画出半圆的近似图],
))

练习11.11 伸缩方程的所有解的集合是什么？

#eqn($ phi(x) = frac(1 + sqrt(3), 4) phi(2x) + frac(3 + sqrt(3), 4) phi(2x - 1) + frac(3 - sqrt(3), 4) phi(2x - 2) + frac(1 - sqrt(3), 4) phi(2x - 3) $)

练习11.12 证明：若由伸缩方程定义的尺度函数是正交的，则伸缩方程中偶数系数之和必等于奇数系数之和。即，$sum_k c_(2 k)$ = $sum_k c_(2 k +1) .$
