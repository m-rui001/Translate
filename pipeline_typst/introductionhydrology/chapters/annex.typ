#import "../template.typ": *

#chapter-title[附录：数学基础]

#align(center)[#text(size: 11pt)[Anna-Riikka Leppäranta]]

#outline(title: none, depth: 2, indent: auto)

#heading(level: 2, outlined: false, bookmarked: true)[1. 引论]

本附录介绍理解水文学入门课程所需的基础数学，专为高中数学基础有限的学生编写。公式推导和数学命题证明部分从略。更多信息和基础数学可查阅合适的网站，例如用 GeoGebra 作图、用 WolframAlpha 解方程。在赫尔辛基大学系统内，学生可使用 MatLab。

#heading(level: 2, outlined: false, bookmarked: true)[2. 幂与多项式]

#heading(level: 3, outlined: false, bookmarked: true)[2.1 幂公式]

处理量纲、单位以及 10 的幂时需要幂运算规则，它们基于幂的定义：

#eqn("", $ a^n = underbrace(a dot a dot ... dot a, n "个" a "相乘") $)

因此，幂总可以转换为乘法直接处理。以下规则很有用：

#align(center)[
  #block(width: 92%)[
    #set par(first-line-indent: 0pt)
    #grid(columns: (1fr, 1fr), column-gutter: 1.6em, row-gutter: 1.0em,
      [$(1) quad a^m dot a^n = a^(m+n)$], [$(7) quad a^0 = 1, quad a != 0$],
      [$(2) quad a^m \/ a^n = a^(m-n)$], [$(8) quad a^(1\/n) = root(n, a)$],
      [$(3) quad (a b)^n = a^n b^n$], [$(9) quad (a+b)^2 = a^2 + 2 a b + b^2$],
      [$(4) quad (a\/b)^n = a^n \/ b^n$], [$(10) quad (a-b)^2 = a^2 - 2 a b + b^2$],
      [$(5) quad (a^m)^n = a^(m n)$], [$(11) quad (a+b)(a-b) = a^2 - b^2$],
      [$(6) quad a^1 = a$], [],
    )
  ]
]

负指数常用于文本中代替除号，例如 m/s = m s⁻¹。在数学物理中，解必须具有正确的单位，可用于检查计算。

#example[例 2.1　单位与量纲][
液体内压力 $p = rho g h$，其中 $g$ 是重力加速度，$h$ 是深度。方程可解出深度 $h = p \/ (rho g)$，深度单位为米，记为 $[h] = "m"$。单位检查如下：
#eqn("", $ [h] = ([p]) / ([rho][g]) = ("kg" dot "m" dot "s"^(-2) dot "m"^(-2)) / (("kg" dot "m"^(-3)) dot ("m" dot "s"^(-2))) = (("kg" dot "m"^(-2) dot "s"^(-2)) ("m"^3 dot "s"^2)) / ("kg" dot "m") = "m". $)
这里压力是单位面积上的力，力是质量乘加速度，因此压力用基本单位表示为 Pa = kg·m·s⁻²·m⁻²。

爱因斯坦、牛顿和帕斯卡在海滩玩捉迷藏。爱因斯坦闭上眼睛开始数数。帕斯卡跑开躲藏，但牛顿只是拿一根棍子在沙地上绕自己画了个正方形，留在原地。爱因斯坦睁眼看到了牛顿。爱因斯坦：“牛顿，你真的很不会玩，我已经找到你了！”牛顿：“不，你没有，你找到的是帕斯卡。看——一牛顿每平方米！”
]

#heading(level: 3, outlined: false, bookmarked: true)[2.2 10 的幂]

10 的幂用于表示很小和很大的数，计算器也采用这种表示。

#example[例 2.2　例 2.1 的应用][
(i) $10^3 = 10 dot 10 dot 10 = 1000$ \
(ii) $10^(-2) = 1 / 10^2 = 1 / 100 = 0.01$ \
(iii) $2.5 · 10^5 = 250 000$ \
(iv) $3.45 · 10^(-4) = 0.000345$ \
(v) 先处理幂可使计算更容易，例如 $10^4 · 10^2 / (10^3 · 10^(-2)) = 10^6 / 10^1 = 10^(6-1) = 10^5$。
]

注：单位词头对应 10 的幂，例如 (a) 千 = k = 1000 = $10^3$；(b) 毫 = m = 千分之一 = 0.001 = $10^(-3)$；(c) 微 = µ = $10^(-6)$；(d) 纳 = n = $10^(-9)$。

#heading(level: 3, outlined: false, bookmarked: true)[2.3 多项式]

多项式是由自变量（此处记为 $x$）的非负幂项和系数组成的函数。例如 $y = x^3$、$y = 3 x^2 - 7$ 和 $f(x) = x/2$ 是多项式，而 $y = sqrt(x)$ 和 $f(x) = 2/x$ 不是。多项式按次数或最高次项分类：

#li[零次：常数函数 $f(x) = a$，如 $f(x) = 5$、$y = 0$（图 1）。]
#li[一次：$f(x) = a x + b$，如 $f(x) = 3 x - 1$、$f(t) = 2 t$（图 1）。]
#li[二次：$f(x) = a x^2 + b x + c$，如 $f(x) = x^2 - 2 x + 10$、$y = x^2$（图 2）。其解由公式得到：]
#eqn("", $ x = (-b plus.minus sqrt(b^2 - 4 a c)) / (2 a), quad (a != 0) quad "(图 2)" $)
#li[高次多项式，例如 $f(x) = x^3$（奇次）和 $f(x) = x^4$（偶次）（图 2）。]

注：二次方程的解也可用于估计斜率（见例 3.2）。

#fig("A1", "/figures/fig_p253_0.svg", [图 1　常数和一次多项式的图像。], width: 11.5cm)

#fig("A2", "/figures/fig_p253_1.svg", [图 2　二次和三次多项式的图像。], width: 12.0cm)

#heading(level: 2, outlined: false, bookmarked: true)[3. 三角函数]

三角函数与角度和周期现象相关，在物理学中广泛使用。三角函数可用直角三角形各边之比定义（图 3；tri = 三，gono = 角，metric = 测量）。边之间有六种比，但通常只用三种：

#eqn("", $ sin alpha = a / c, quad cos alpha = b / c, quad tan alpha = a / b = (sin alpha)/(cos alpha). $)

此外还需要勾股定理 $a^2 + b^2 = c^2$。

#fig("A3", "/figures/fig_p253_2.svg", [图 3　直角三角形。], width: 6.5cm)

已知其中两个量时，可用三角函数和勾股定理求解直角三角形的任意边或角。角度可用度或弧度表示，$360° = 2 pi$ rad = 一整圈。

#example[例 3.1　矢量的分量][
通常把矢量分解为沿 $x$ 轴和 $y$ 轴的分量，用正弦和余弦函数很容易做到（图 4）：
#eqn("", $ v_x = v cos alpha, quad v_y = v sin alpha. $)
]

#fig("A4", "/figures/fig_p254_0.svg", [图 4　求矢量 $arrow(v)$ 的分量。], width: 6.5cm)

求解角度需要三角函数的反函数或反三角函数，记为 $arcsin x$、$arccos x$、$arctan x$，计算器上常记为 sin⁻¹、cos⁻¹、tan⁻¹。

#example[例 3.2][
方程 $2 sin^2 x + 3 sin x - 3 = 0$ 可用二次多项式情形求解（见 2.3 节）：
#eqn("", $ sin x = (-3 plus.minus sqrt(9 + 24)) / 4 = (-3 plus.minus sqrt(33)) / 4, $)
得到 $sin x = 0.186$ 或 $sin x = -1.686$。后一解不成立，因为总是 $|sin x| <= 1$，因此前者有效，$x = sin^(-1)(0.186) = 10.7°$（求锐角时）。
]

注：许多计算器和电子表格软件假设角度以弧度为单位；可通过 $sin 30° = 0.5 = sin(0.52 " rad")$ 检查所用系统。软件有转换函数。

注：三角函数有许多变换公式，例如倍角公式，可在手册中查到。若学过复数，变换公式可由欧拉公式 $e^(i phi) = cos phi + i sin phi$ 导出。

#heading(level: 3, outlined: false, bookmarked: true)[3.1 单位圆]

单位圆是半径等于 1 的圆（图 5）。可在圆内画直角三角形，使斜边与 $x$ 轴重合，于是可直接从坐标轴读出正弦和余弦（这就是单位圆的思想）。该圆还表示数学上的角度方向：从 $x$ 轴起逆时针为正；而地理方向从 $y$ 轴起顺时针为正。

#fig("A5", "/figures/fig_p255_0.svg", [图 5　单位圆。], width: 5.5cm)

*函数的图像* 正弦和余弦函数的图像是波（图 6），因为它们是周期函数，自变量 $x$ 每增加 $2 pi$ rad 就重复相同数值。许多自然现象（如湖泊表面波和土壤温度变化）都是周期的，正弦和余弦函数用于其分析。图像显示了正弦和余弦的特征：

#eqn("", $ sin 0 = 0, quad sin(pi/2) = 1, quad |sin x| <= 1 $)
#eqn("", $ cos 0 = 1, quad cos(pi/2) = 0, quad |cos x| <= 1 $)
#eqn("", $ sin x = cos(pi/2 - x). $)

#fig("A6", "/figures/fig_p255_1.png", [图 6　正弦和余弦函数的图像。], width: 11.0cm)

正切函数外观完全不同（图 7）。该函数在 $x = n pi/2$ 处无定义，因为此时 $cos x = 0$（$tan x = infinity$）。正切不像正弦和余弦那样有界，可取任意值。

#fig("A7", "/figures/fig_p255_2.svg", [图 7　正切函数的图像。], width: 6.0cm)

#heading(level: 2, outlined: false, bookmarked: true)[4. 指数与对数函数]

#heading(level: 3, outlined: false, bookmarked: true)[4.1 指数函数]

指数函数的变量在指数上，例如 $y = 2^x$ 或 $f(t) = 3 t e^t - 1$。指数函数的底数常为 $e = 2.71828...$，即欧拉数（自然常数）。本章采用以 $e$ 为底。

指数函数 $e^x$（$x >= 0$）随自变量迅速增大，相应地 $e^(-x)$（$x >= 0$）迅速减小（图 8）。“指数增长”或“指数衰减”常作为参照。指数函数 $e^x$ 对所有 $x$ 有定义，且值总为正。若指数是复杂函数，使用记号 $e^(f(x)) = exp[f(x)]$。处理指数函数时可利用幂运算规则（见 2.1 节），例如

#eqn("", $ e^x e^y = e^(x+y), quad e^(-x) = 1 / e^x, quad e^0 = 1. $)

#fig("A8", "/figures/fig_p256_0.png", [图 8　指数函数的图像。], width: 11.0cm)

#example[例 4.1　指数增长][
细菌种群增长在达到某一极限之前呈指数形式。种群通过一个个体分裂为两个细菌等方式增长，每次分裂后个体数翻倍。这可用函数 $f(x) = 2^x$ 描述，其中 $x$ 是分裂次数。
]

#heading(level: 3, outlined: false, bookmarked: true)[4.2 对数函数]

对数给出指数。对 $x > 0$：

#eqn("", $ log_k x = y, quad "当" k^y = x. $)

读作“以 $k$ 为底 $x$ 的对数为 $y$”。常用底数的对数记为 $log_e x = ln x$ 和 $log_10 x = lg x$。有些计算器把以 10 为底的对数记为 log。本章在下面例子之后只用自然对数，底数可容易地改变。

#example[例 4.2　计算对数][
(1) $log_2 8 = 3$，因为 $2^3 = 8$；\
(2) $lg 10 000 = 4$，因为 $10^4 = 10 000$；\
(3) $lg(1/100) = -2$，因为 $10^(-2) = 1/100$。
]

对数的计算规则由函数定义得到：

#eqn("", $ ln(x y) = ln x + ln y, quad ln(x/y) = ln x - ln y, quad ln x^a = a ln x. $)

定义还给出 $ln e^x = x$，$e^(ln x) = x$，$ln 1 = 0$。对数函数是指数函数的反函数，只对正的自变量有定义；随 $x$ 增大，其增长趋于零（图 9）。

#fig("A9", "/figures/fig_p257_0.svg", [图 9　对数函数的图像。], width: 7.5cm)

*求解指数方程* 例 4.2：对指数方程两边取对数（任意底）即可求解：

#eqn("", $ 2^t = 20 -> ln 2^t = ln 20 -> t ln 2 = ln 20 -> t = (ln 20)/(ln 2) approx 4.3. $)

*数据作图* 考察两个量之间的依赖关系时，把数据画在 $(x y)$ 坐标系中。为理解依赖关系，可进行坐标变换，使图上呈线性关系或直线。因此：

#numlist("(1)")[若 $y = a x + b$，$(x, y)$ 坐标系直接适用；]
#numlist("(2)")[对指数关系 $y = a e^(b x)$，在 $(x, ln y)$ 系中得到直线；]
#numlist("(3)")[对幂律关系 $y = a x^b$，在 $(ln x, ln y)$ 系中得到直线。]

自然对数的底可换成任意其他底。

#heading(level: 2, outlined: false, bookmarked: true)[5. 求导]

#heading(level: 3, outlined: false, bookmarked: true)[5.1 导数]

导数描述变化率。在曲线上给定点，导数等于曲线切线的斜率（图 10）。数学上，导数是割线斜率趋近切线斜率的极限，记为 $f'(x)$：

#eqn("", $ f'(x) = lim_(h -> 0) (f(x+h) - f(x)) / h = lim_(Delta x -> 0) (Delta f(x)) / (Delta x). $)

后一种写法在物理学中常用，$D$（delta）表示小变化。lim 表示当 $h$ 或 $Delta x$ 趋近零时的极限。函数 $f(x)$ 的导数可记为 $f'(x)$、$D f(x)$、$(dif f(x))/(dif x)$ 或 $dif/(dif x) f(x)$。函数也可多次求导，例如 $f(t)$ 的二阶导数记为 $f''(t)$ 或 $(dif^2 f(t))/(dif t^2)$。

#fig("A10", "/figures/fig_p258_0.svg", [图 10　导数等于切线斜率。], width: 8.0cm)

注：并非所有函数都有导数，即使连续函数也未必。例如 $f(x) = |x|$ 在 $x = 0$ 处有尖角，无法画切线。

*变化率* 变化率即导数，可由函数形式或图像考察。考察图 11 中的切线：(1) 在点 (1)，切线陡峭向上，导数为正，函数递增；(2) 在点 (2)，切线水平，变化率为零，函数在此有局部极大值——函数的极值（极小值和极大值）出现在导数为零的点（但并非所有导数为零的点都是极值）；(3) 在点 (3)，函数缓慢减小。

#fig("A11", "/figures/fig_p259_0.png", [图 11　曲线上的切线。], width: 8.0cm)

*物理学中的导数* 导数是考察变化量的关键工具。理解导数有助于阅读物理公式，例如 $(dif T)/(dif t)$ 表示温度 $T$ 随时间 $t$ 的变化率。求导可得到新量：距离 $s$ 对时间的一阶导数是速度 $v$，速度对时间的一阶导数是加速度 $a$：

#eqn("", $ frac(dif s, dif t) = v, quad frac(dif^2 s, dif t^2) = frac(dif v, dif t) = a. $)

这也可由图像推出：导数是切线斜率，即 $(Delta s)/(Delta t)$；距离的斜率 $(Delta s)/(Delta t)$ 具有速度的量纲。

*求导规则* 按上述定义用极限求导很繁琐，实际中利用求导规则。常用规则如下。求导是线性运算，可逐项进行，常数可直接提到前面：

#eqn("", $ D[f(x) + g(x)] = D f(x) + D g(x), quad D[a f(x)] = a D f(x). $)

此外：

#align(center)[
  #block(width: 92%)[
    #set par(first-line-indent: 0pt)
    #grid(columns: (1fr, 1fr), column-gutter: 1em, row-gutter: 0.5em,
      [$(1) quad D a = 0$（常数导数为零）], [$(5) quad D cos x = -sin x$],
      [$(2) quad D x = 1$], [$(6) quad D tan x = 1 / cos^2 x$],
      [$(3) quad D x^n = n x^(n-1)$], [$(7) quad D e^x = e^x$],
      [$(4) quad D sin x = cos x$], [$(8) quad D ln x = 1/x$],
    )
  ]
]

#example[例 5.2][
用求导规则可得：(1) $D(x^3 + 5 x - 1) = 3 x^2 + 5$；(2) $D(2 sin x) = 2 cos x$。
]

乘积、商和复合函数的求导规则分别为：

#eqn("", $ (1) quad D[f(x) g(x)] = f'(x) g(x) + f(x) g'(x) $)
#eqn("", $ (2) quad D(f(x) / g(x)) = (f'(x) g(x) - f(x) g'(x)) / [g(x)]^2 $)
#eqn("", $ (3) quad D f[g(x)] = f'[g(x)] g'(x). $)

#example[例 5.3　复合函数求导][
函数 $y = sin(x^2)$ 由两个函数复合而成：内函数 $g(x) = x^2$ 和外函数 $f(x) = sin x$。因此 $f[g(x)] = sin(x^2)$，$f'[g(x)] = cos(x^2)$，$g'(x) = 2 x$。由规则 (3) 得 $D sin(x^2) = cos(x^2) dot 2 x = 2 x cos(x^2)$。
]

#heading(level: 3, outlined: false, bookmarked: true)[5.2 偏导数]

偏导数用于多个自变量的函数。例如二元函数 $f(x, y)$ 的一阶偏导数为 $(partial f(x, y))/(partial x)$ 和 $(partial f(x, y))/(partial y)$。偏导与普通求导类似：对变量 $x$ 求导时，其他变量保持固定并当作常数。

#example[例 5.4][
函数 $f(x, y) = x^2 - 2 x y$ 的偏导数为
#eqn("", $ (partial (x^2 - 2 x y))/(partial x) = 2 x - 2 y, quad (partial (x^2 - 2 x y))/(partial y) = -2 x. $)
]

#example[例 5.5][
在许多实际计算中，偏导数可用有限差分比代替。例如，若风吹应力使长为 $L$ 的狭长湖水面倾斜，湖两端之间的静水压力差为
#eqn("", $ (partial p)/(partial x) = (partial (rho g h))/(partial x) = (rho g partial h)/(partial x) = (rho g Delta h)/L. $)
第一式使用静水压力定义（$rho$ 和 $g$ 是水密度和重力加速度），第二式假设 $rho$ 和 $g$ 为常数，第三式用湖面水位差 $Delta h$ 与湖长 $L$ 之比近似偏导数。
]

#heading(level: 2, outlined: false, bookmarked: true)[6. 积分]

#heading(level: 3, outlined: false, bookmarked: true)[6.1 原函数]

积分是求导的逆运算。求给定函数的原函数时，可考虑什么函数求导后得到它。因此

#eqn("", $ integral f(x) dif x = F(x), quad "若" F'(x) = f(x). $)

这里 $dif x$ 是积分因子，将在 6.2 节进一步讨论。

#example[例 6.1][
积分函数 $2 x$。它是 $x^2$ 的导数，因此 $integral 2 x dif x = x^2$。检验：$D x^2 = 2 x$，即找到了正确的原函数。另一方面，$D(x^2 + 5) = 2 x$ 且 $D(x^2 - 100) = 2 x$，因为常数的导数为零。因此原函数可加上任意常数，完整答案包含一个未定常数 $C$：$integral 2 x dif x = x^2 + C$。
]

*积分公式* 积分公式直接来自求导公式。常用公式如下。积分是线性运算，可逐项进行，常数系数可提到前面：

#eqn("", $ integral [f(x) + g(x)] dif x = integral f(x) dif x + integral g(x) dif x, quad integral a f(x) dif x = a integral f(x) dif x. $)

此外：

#align(center)[
  #block(width: 70%)[
    #set par(first-line-indent: 0pt)
    #grid(columns: (1fr, 1fr), column-gutter: 1.2em, row-gutter: 0.5em,
      [$(1) quad integral a dif x = a x + C$], [$(4) quad integral cos x dif x = sin x + C$],
      [$(2) quad integral x^n dif x = (x^(n+1))/(n+1) + C, x != -1$], [$(5) quad integral e^x dif x = e^x + C$],
      [$(3) quad integral sin x dif x = -cos x + C$], [$(6) quad integral 1/x dif x = ln|x| + C$],
    )
  ]
]

#example[例 6.2][
#eqn("", $ integral (9 x^2 - 5/x) dif x = integral 9 x^2 dif x - 5 integral 1/x dif x = 3 x^3 - 5 ln|x| + C. $)
]

更多积分指南见 6.3 节。

#heading(level: 3, outlined: false, bookmarked: true)[6.2 定积分]

定积分给出 $x$ 轴与函数曲线在区间 $[a, b]$ 之间的面积，记为

#eqn("", $ integral_a^b f(x) dif x = lr(F(x) |)_a^b = F(b) - F(a). $)

也可在给定区域 $A$ 上积分，记为 $A = integral_A f dif A$。

*面积* 若函数为常数或一次函数，$x$ 轴与函数曲线在 $[a, b]$ 间的面积很容易求（图 12）。例如对 $f(x) = x^2$，该面积无法用基本几何公式得到。一般地，面积计算基于把尽可能贴合图形的矩形相加（图 13）。矩形越窄，给出的面积越准确。矩形高度约等于该点函数值 $f$，底边是 $x$ 轴上的一小步 $dif x$，因此矩形面积为 $A(x) = f(x) dot dif x$。数值积分中把这些矩形面积相加近似总面积。积分号 $integral$ 实际上是拉长的“S”，表示求和。

#fig("A12", "/figures/fig_p262_0.svg", [图 12　面积计算。], width: 12.0cm)

#fig("A13", "/figures/fig_p262_1.svg", [图 13　用矩形计算面积。], width: 8.5cm)

#example[例 6.3　定积分计算][
(1) 二次函数：$integral_0^1 x^2 dif x = lr(1/3 x^3 |)_0^1 = 1/3 · 1^3 - 1/3 · 0^3 = 1/3$；\
(2) 指数函数：$integral_0^2 e^x dif x = lr(e^x |)_0^2 = e^2 - e^0 = e^2 - 1 approx 6.4$。
]

*物理学中的积分* 定积分给出面积或累积量，积分产生新量。例如速度对时间积分得到距离（参见物理学中的导数一节）。新量的量纲可由图形看出：积分是矩形 $x dot y$ 之和，因此速度对时间积分的单位为 s·m/s = m，即距离单位。

#heading(level: 3, outlined: false, bookmarked: true)[6.3 积分方法]

数学上积分比求导容易，因为大多数函数可积分；但实际中显式积分可能有挑战甚至不可能，例如看起来简单的函数 $f(x) = e^(x^2)$ 无法用初等函数表示，但定积分 $integral_a^b e^(x^2) dif x$ 可数值近似。这里介绍确定原函数的方法。若没有现成积分公式但已知求导规则，可导出积分公式；此外需明确是求原函数还是计算定积分。通常一个困难的积分问题有多种解法，应先试最熟悉的方法，不行再试下一种。

*链式法则* 由复合函数求导规则得到：

#eqn("", $ integral f'[g(x)] g'(x) dif x = f[g(x)]. $)

当复合函数和内函数的积分已知时可用此式。

#example[例 6.4][
考虑积分 $integral 2 x (x^2 + 1)^2 dif x$。取 $g(x) = x^2 + 1$（它确实出现在内层），则 $g'(x) = 2 x$。链式法则给出 $integral 2 x (x^2 + 1)^2 dif x = 1/3 (x^2 + 1)^3 + C$。结果可通过求导检验。
]

*换元法* 换元法基于链式法则，便于求原函数。该方法中把原函数的一部分换成更简单的形式；这样做时，$dif x$ 以及定积分的积分限也必须改变。

#example[例 6.5][
再次考虑积分 $integral 2 x (x^2 + 1)^2 dif x$。尝试代换 $t = x^2 + 1$，两边求导得 $dif t = 2 x dif x$。整理得
#eqn("", $ integral 2 x (x^2 + 1)^2 dif x = integral (x^2 + 1)^2 2 x dif x = integral t^2 dif t = 1/3 t^3 + C = 1/3 (x^2 + 1)^3 + C, $)
最后回代 $t = x^2 + 1$。
]

#example[例 6.6　定积分][
用换元法计算定积分 $integral_0^1 e^(3 x) dif x$。令 $t = 3 x$，则 $dif t = 3 dif x$ 或 $dif x = 1/3 dif t$。积分限需变换：$x = 0$ 时 $t = 0$，$x = 1$ 时 $t = 3$。代入得
#eqn("", $ integral_0^1 e^(3 x) dif x = integral_0^3 e^t 1/3 dif t = 1/3 lr(e^t |)_0^3 = 1/3 (e^3 - 1) approx 6.4. $)
]

*分部积分* 分部积分公式由乘积求导规则积分并整理得到（为清晰省略自变量 $x$）：

#eqn("", $ integral_a^b D(f g) dif x = integral_a^b (f' g + f g') dif x -> integral_a^b f' g dif x = lr(f g |)_a^b - integral_a^b f g' dif x. $)

其思想是把被积函数识别为两个函数的乘积，其中一个因子容易积分，另一个容易求导。应用公式后剩下的积分应比原积分更容易。

#example[例 6.7][
计算积分 $integral_0^1 x sin x dif x$。好选择是 $g(x) = x$，$g'(x) = 1$，以及 $f'(x) = sin x$，$f(x) = -cos x$。分部积分公式给出
#eqn("", $ integral_0^1 x sin x dif x = lr(-cos x dot x |)_0^1 - integral_0^1 (-cos x) dot 1 dif x = lr(-x cos x + sin x |)_0^1 = -cos 1 + sin 1 approx 0.30. $)
]

#heading(level: 2, outlined: false, bookmarked: true)[7. 微分方程]

#example[例 7.1　微分方程示例][
(1) 一阶简单微分方程：$(dif y)/(dif x) = 2 x$；\
(2) 含函数 $E$ 及其一阶导数的一阶微分方程：$(dif E)/(dif t) = -lambda E$；\
(3) 含函数 $h$ 及其对时间二阶导数的二阶微分方程：$m (dif^2 h)/(dif t^2) = -m g$。\
方程 (1) 可直接积分得解 $y = x^2 + C$；方程 (3) 也可通过两次积分求解，因为方程只在二阶导数中出现未知函数。通常直接积分不适用。本章讨论一阶可分离微分方程和线性微分方程的解法。
]

#heading(level: 3, outlined: false, bookmarked: true)[7.1 可分离微分方程]

可分离方程的形式为

#eqn("", $ (dif y)/(dif x) = p(x) q(y) $)

其中 $y$ 是 $x$ 的函数 $y = y(x)$。因此可分离方程一边是 $y$ 的导数，另一边是 $x$ 和 $y$ 的函数 $p(x)$ 与 $q(y)$ 的乘积。

#example[例 7.2][
(1) 只依赖 $y$ 的方程：$(dif y)/(dif x) = k y$，即 $p(x) = k$，$q(y) = y$；\
(2) 依赖 $x$ 和 $y$ 的方程：$(dif y)/(dif x) = y^2 / x$，即 $p(x) = 1/x$，$q(y) = y^2$。
]

例如方程 $(dif y)/(dif x) = x y - 1$ 不可分离。求解可分离方程时，先假设 $q(y) != 0$，把方程变形为把 $q(y)$ 移到左边，然后两边积分：

#eqn("", $ (dif y)/(dif x) = p(x) q(y) -> (dif y)/(dif x) dot 1/(q(y)) = p(x) -> integral (dif y)/(dif x) dot 1/(q(y)) dif x = integral p(x) dif x $)
#eqn("", $ integral 1/(q(y)) dif y = integral p(x) dif x. $)

最后直接积分求解。

#example[例 7.3][
解方程 $y (dif y)/(dif x) - 2 x = 0$。先化为 $(dif y)/(dif x) = (2 x)/y$，得 $p(x) = 2 x$，$q(y) = 1/y$，方程可分离。因此
#eqn("", $ integral y dif y = integral 2 x dif x -> 1/2 y^2 + C_1 = x^2 + C_2. $)
合并常数，解为 $1/2 y^2 - x^2 = C$。
]

#example[例 7.4][
求解表层水中阳光衰减方程 $(dif E)/(dif z) = -lambda E$。取 $E = y$，$z = x$，方程可分离，$p(x) = -lambda$，$q(E) = E$，因此
#eqn("", $ integral 1/E dif E = -integral lambda dif z -> ln|E| + C_1 = -lambda z + C_2 -> e^(ln|E| + C_1) = e^(-lambda z + C_2) $)
#eqn("", $ e^(ln|E|) = e^(-lambda z) e^C -> |E| = e^(-lambda z) e^C -> E = A e^(-lambda z). $)
这里对两边积分并把常数合并为一个（这是允许的，因为它们是任意常数）。最后一步可去掉 $|E|$ 的绝对值符号，因为 $E$ 必须为正，并把常数 $e^C$ 记为 $A$。解表明阳光在水中指数衰减。常数 $A$ 可由边界条件确定，例如 $E(0) = A$。
]

#heading(level: 3, outlined: false, bookmarked: true)[7.2 一阶线性微分方程]

一阶线性微分方程的标准形式为

#eqn("", $ (dif y)/(dif x) + P(x) y = Q(x). $)

它们对函数 $y$ 呈线性依赖。例如方程 $(dif y)/(dif x) + x y^2 + 1 = 0$ 不是线性的，因为 $y$ 是二次。标准形式的通解为

#eqn("", $ y = e^(-integral P(x) dif x) integral e^(integral P(x) dif x) Q(x) dif x. $)

#example[例 7.4][
解方程 $(dif y)/(dif x) - y/x = 2 x$。这里 $P(x) = -1/x$，$Q(x) = 2 x$，$integral P(x) dif x = -integral 1/x dif x = -ln x$。代入通解得
#eqn("", $ y = e^(ln x) integral e^(-ln x) dot 2 x dif x = x integral (1/x) dot 2 x dif x = x integral 2 dif x = x (2 x + C). $)
在初值问题中，常数 $C$ 由给定的初始条件确定。
]

#v(0.5em)
#small-note[致谢：衷心感谢 Laura Härkönen 博士从水生科学角度对本附录提出意见，也感谢《水文学导论》第一作者在数学与科学方面的合作。]
