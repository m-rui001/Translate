#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 第 16 章　用双色场在各向同性样品中诱导对映敏感永久多极矩

#byline([Andres F. Ordonez#footnote[马克斯-玻恩研究所，Max-Born-Str. 2A，12489 柏林，德国；电子邮箱：ordonez\@mbi-berlin.de]　Olga Smirnova#footnote[马克斯-玻恩研究所，Max-Born-Str. 2A，12489 柏林，德国；柏林工业大学，Straße des 17. Juni 135，10623 柏林，德国；电子邮箱：smirnova\@mbi-berlin.de]])

#abstract[我们发现，双色场可以通过共振电子激发，在一个 $3 omega$ 光子对三个 $omega$ 光子方案中，在初始各向同性的手性分子样品中诱导无场永久偶极矩。这些永久偶极矩是对映敏感的，并可通过两种颜色之间的相对相位控制。当两种颜色线偏振相互垂直时，两条路径之间的干涉诱导出对分子手性和取向敏感的激发，导致激发分子单轴取向，并产生垂直于偏振平面的对映敏感永久偶极矩。我们还发现，尽管相应的一个 $2 omega$ 光子对两个 $omega$ 光子方案不能产生对映敏感永久偶极矩，但它可以产生对映敏感永久四极矩，后者同样可通过双色相对相位控制。]

== 1　引言

手性（handedness）是使我们能够区分左手和右手的几何性质。像手一样，许多分子有两种可能版本，它们互为不可叠加的镜像（相反的对映体）。

#figcetz("1", [$omega$ 与 $omega$-$2 omega$ 装置中的对称性。*a* 圆偏振场（圆形箭头）与手性分子的各向同性样品（用 $chi$ 表示）相互作用，产生垂直于偏振平面的净光电子流（一般为矢量信号）（向上箭头）。镜像反射表明，同一场与相反对映体（用 $-chi$ 表示）的相互作用产生相反电流。*b* 基频与二次谐波线偏振相互垂直的场（$infinity$ 形箭头）与各向同性手性样品相互作用，产生四极光电子流（一般为四极信号）。镜像反射表明，同一场与相反对映体的相互作用产生相反电流。在 (a) 和 (b) 中，改变偏振时信号反转来自对完整系统作 $180 degree$ 旋转（未画出），该旋转改变偏振但不改变各向同性样品（见文献 [14] 的图 2–4）。], canvas(length: 1cm, {
  import draw: *
  let ink = luma(35)
  let green = rgb("#1e8e3e")
  let red = rgb("#c0392b")
  let blue = rgb("#2e6fb7")
  let plane = rgb("#d6e9f5")
  // 面板 a
  content((0.25, 7.05), anchor: "center", text(size: 9.5pt, weight: "bold")[a])
  // 镜面
  line((0.45, 3.55), (6.75, 3.55), (6.55, 3.97), (0.25, 3.97), close: true, fill: plane, stroke: 0.35pt + luma(170))
  content((3.5, 3.76), anchor: "center", text(size: 6.0pt, fill: luma(95))[镜面])
  // a 上部
  arc((2.05, 5.85), start: 35deg, stop: -300deg, radius: 0.58, mark: (end: "stealth", fill: green), stroke: 1.1pt + green)
  circle((2.05, 5.85), radius: 0.17, fill: red, stroke: none)
  content((2.05, 5.85), anchor: "center", text(size: 8pt, fill: white)[$chi$])
  line((2.05, 6.02), (2.05, 6.88), mark: (end: "stealth", fill: blue), stroke: 1.4pt + blue)
  content((2.5, 6.58), anchor: "west", text(size: 6.2pt, fill: blue)[净电流])
  // a 下部（镜像）
  arc((2.05, 2.25), start: 215deg, stop: -150deg, radius: 0.58, mark: (end: "stealth", fill: green), stroke: 1.1pt + green)
  circle((2.05, 2.25), radius: 0.17, fill: red, stroke: none)
  content((2.05, 2.25), anchor: "center", text(size: 7pt, fill: white)[$-chi$])
  line((2.05, 2.25), (2.05, 1.28), mark: (end: "stealth", fill: blue), stroke: 1.4pt + blue)
  content((2.5, 1.55), anchor: "west", text(size: 6.2pt, fill: blue)[净电流])
  // 面板 b
  content((7.55, 7.05), anchor: "center", text(size: 9.5pt, weight: "bold")[b])
  line((7.75, 3.55), (14.15, 3.55), (13.95, 3.97), (7.55, 3.97), close: true, fill: plane, stroke: 0.35pt + luma(170))
  content((10.85, 3.76), anchor: "center", text(size: 6.0pt, fill: luma(95))[镜面])
  // b 上部：∞ 形双色场 + 四极电流
  arc((10.51, 5.85), start: 20deg, stop: 340deg, radius: 0.34, mark: (end: "stealth", fill: green), stroke: 1.0pt + green)
  arc((11.19, 5.85), start: 20deg, stop: 340deg, radius: 0.34, mark: (end: "stealth", fill: green), stroke: 1.0pt + green)
  circle((10.85, 5.85), radius: 0.16, fill: red, stroke: none)
  content((10.85, 5.85), anchor: "center", text(size: 7.5pt, fill: white)[$chi$])
  for dx in (-0.7, 0.7) {
    line((10.85, 5.85), (10.85 + dx, 5.85 + 0.7), mark: (end: "stealth", fill: blue), stroke: 1.1pt + blue)
  }
  content((10.85, 6.95), anchor: "center", text(size: 6.2pt, fill: blue)[四极电流])
  // b 下部（镜像）
  arc((10.51, 2.25), start: 200deg, stop: -160deg, radius: 0.34, mark: (end: "stealth", fill: green), stroke: 1.0pt + green)
  arc((11.19, 2.25), start: 200deg, stop: -160deg, radius: 0.34, mark: (end: "stealth", fill: green), stroke: 1.0pt + green)
  circle((10.85, 2.25), radius: 0.16, fill: red, stroke: none)
  content((10.85, 2.25), anchor: "center", text(size: 6.5pt, fill: white)[$-chi$])
  for dx in (-0.7, 0.7) {
    line((10.85, 2.25), (10.85 + dx, 2.25 - 0.7), mark: (end: "stealth", fill: blue), stroke: 1.1pt + blue)
  }
  content((10.85, 0.95), anchor: "center", text(size: 6.2pt, fill: blue)[四极电流])
}))

这种源于手性分子对称性降低（缺乏非正常对称轴）的“额外自由度”，导致了非手性分子中所没有的有趣行为 [1–6]，并对生物学产生了深远影响 [7, 8]。

此外，由于相反对映体共享质量、能谱等基本性质，人们常常必须恰恰依赖这种手性行为来区分相反对映体——这在化学中是一项极其重要的实际任务 [9, 10]。

这种手性行为的一个例子是称为光电子圆二色性（PECD）的现象 [4, 11–13]，它由圆偏振光照射各向同性手性分子样品产生净光电子流组成 [14–16]。这个光电子流源于相反方向发射的光电子数量不同，沿偏振平面法线方向（由于整体柱对称性），并且当对映体或圆偏振反转时改变符号（见图 1a）。重要的是，PECD 发生在电偶极近似内，这使得典型的 PECD 信号比传统对映敏感信号（如圆二色性 CD）强多个数量级，后者依赖超出电偶极近似的相互作用 [10, 17]。此外，电偶极近似还排除了入射光波矢的影响，因而也排除了光子动量的影响。

既然：分子在空间中随机取向，电场是圆偏振的，且光子动量在 PECD 中不起任何作用；那么自然要问：为什么会出现垂直于偏振平面的净光电子流？从对称性角度看，问题反而是：对于非手性分子，是什么对称性阻止了这种电流产生？答案很简单：在电偶极近似下#footnote[超出电偶极近似时，光的波矢会破坏反射对称性。]，由各向同性非手性分子与圆偏振电场组成的系统关于偏振平面内的反射是对称的#footnote[注意，圆偏振光在电偶极近似内不是手性的，因此光本身的手性在 PECD 中不起作用 [14]。]，因此垂直于偏振平面的电流必须为零。当非手性分子被手性分子取代时，这种镜像对称性被打破，PECD 电流出现 [14]。

虽然这种对称性分析不能提供具体机制方面的答案，但它提供的洞见适用于电偶极近似内发生的若干其他密切相关效应，这些效应依赖限制在平面内的电场偏振，并产生垂直于该平面的对映敏感矢量响应 [3, 14, 18–23]。例如，如果圆偏振光的光子能量不足以电离分子，手性分子导致的反射对称性缺失会导致垂直于偏振平面的振荡束缚电流 [14, 23]。在这种情况下，电流来自束缚态激发以及电偶极算符期望值的相关振荡。对映敏感性反映在振荡相位中，相反对映体中振荡反相。

类似地，人们也可能期望能够诱导垂直于偏振平面、且相反对映体方向相反的永久电偶极矩（即电偶极算符期望值的非零零频分量）。事实上，这类静态电偶极矩已在光学整流背景下被研究 [24–28]，其中两个能量接近的激发态被单色圆偏振光共振激发。最近，对映敏感静态偶极矩也在强非共振光脉冲诱导的分子取向背景下得到研究 [29–32]。这类光脉冲激发转动动力学，并导致分子某一轴取向，且在脉冲结束后仍保持。这里我们表明，无场对映敏感永久电偶极矩及相关取向也可以在纯电子激发背景下于超快时间尺度诱导，而不依赖转动动力学。我们通过一光子和三光子激发路径的干涉实现这一点。

最近，单色 PECD 向正交线偏振的双色 $omega$–$2 omega$ 场的扩展已被观察到 [33–35]（见图 1b）。正如我们在文献 [36, 37] 中讨论的，这是一个例子，说明分子手性不仅可以反映在标量（如 CD）和矢量（如 PECD）可观测量中，还可以反映在更高阶张量可观测量中。这里我们表明，线性偏振相互垂直的双色 $omega$–$2 omega$ 场可以在各向同性手性分子样品中诱导对映敏感永久四极矩。

== 2　激发对映敏感永久偶极矩

考虑图 2 所示的激发方案，其中来自一个 $3 omega$ 光子路径和三个 $omega$ 光子路径的贡献之间的干涉控制手性分子态 $|3 chevron.r$ 的布居。为简单起见，我们首先考虑通过态 $|1 chevron.r$ 和 $|2 chevron.r$ 的中间共振进行激发。这些态中存在共振并非本质，后面会讨论，但它简化分析。假定场具有形式

#eqn("1", $ bold(E)^L (t) = F(t) [ bold(E)_omega^L e^(-i omega t) + bold(E)_(3 omega)^L e^(-3 i omega t) ] + "c.c.", $)

其中 $F(t)$ 是光滑包络，$bold(E)_omega^L$ 和 $bold(E)_(3 omega)^L$ 指定每个频率的偏振和相位，上标 $L$ 和 $M$ 分别表示实验室系和分子系中的矢量与函数。对于给定的分子取向 $ϱ equiv alpha beta gamma$（其中 $alpha beta gamma$ 是欧拉角），相互作用后的波函数为

#eqn("2", $ Psi^M (r^M, ϱ) = sum_(i=0)^3 a_i (ϱ) e^(-i omega_i t) psi_i^M (r^M), $)

其中 $psi_i^M (r^M)$ 是态 $|i chevron.r$ 在分子系中的坐标表示。在微扰区域有

#eqn("3", $ a_3 (ϱ) = A_3^((1)) [bold(d)_(3,0)^L (ϱ) dot bold(E)_(3 omega)^L] + A_3^((3)) [bold(d)_(3,2)^L (ϱ) dot bold(E)_omega^L] [bold(d)_(2,1)^L (ϱ) dot bold(E)_omega^L] [bold(d)_(1,0)^L (ϱ) dot bold(E)_omega^L], $)

其中 $A_3^((1))$ 和 $A_3^((3))$ 是一阶和三阶耦合常数，依赖失谐和包络（见附录）。对其他振幅 $a_i$ 也有类似表达式。跃迁偶极矩 $bold(d)_(i,j)^M equiv chevron.l psi_i^M (r^M) | bold(d)^M | psi_j^M (r^M) chevron.r$ 在分子系中固定，并已用旋转矩阵 $bold(R)(ϱ)$ 按 $bold(d)_(i,j)^L (ϱ) = bold(R)(ϱ) bold(d)_(i,j)^M$ 表达到实验室系。

#figcetz("2", [用于在各向同性手性分子样品中产生对映敏感永久偶极矩的激发方案。], canvas(length: 1.7cm, {
  import draw: *
  let ink = luma(35)
  let blue = rgb("#2e6fb7")
  let red = rgb("#c0392b")
  // 能级
  for (y, lab) in ((0.7, $|0 chevron.r$), (1.9, $|1 chevron.r$), (3.1, $|2 chevron.r$), (4.7, $|3 chevron.r$)) {
    line((0.6, y), (2.0, y), stroke: 0.9pt + ink)
    content((2.15, y), anchor: "west", text(size: 8.5pt, math.equation(lab)))
  }
  // 跃迁箭头
  line((1.15, 0.78), (1.15, 4.62), mark: (end: "stealth", fill: blue), stroke: 1.2pt + blue)
  content((1.0, 2.7), anchor: "east", text(size: 8pt, fill: blue, math.equation($3 omega$)))
  line((1.72, 0.78), (1.72, 1.82), mark: (end: "stealth", fill: red), stroke: 1.0pt + red)
  line((1.72, 1.98), (1.72, 3.02), mark: (end: "stealth", fill: red), stroke: 1.0pt + red)
  line((1.72, 3.18), (1.72, 4.62), mark: (end: "stealth", fill: red), stroke: 1.0pt + red)
  content((1.88, 1.3), anchor: "west", text(size: 8pt, fill: red, math.equation($omega$)))
  content((1.88, 2.5), anchor: "west", text(size: 8pt, fill: red, math.equation($omega$)))
  content((1.88, 3.9), anchor: "west", text(size: 8pt, fill: red, math.equation($omega$)))
}))

电偶极算符在分子系中的期望值 $chevron.l bold(d)^M (ϱ) chevron.r equiv chevron.l Psi^M (r^M, ϱ) | bold(d)^M | Psi^M (r^M, ϱ) chevron.r$ 具有如下形式的零频分量：

#eqn("4", $ chevron.l bold(d)^M (ϱ) chevron.r_(omega=0) = sum_(i=0)^3 |a_i (ϱ)|^2 bold(d)_(i,i)^M, $)

即给定分子取向的永久偶极矩是每个态的永久偶极矩按脉冲结束时其取向相关布居加权之和。

将 $chevron.l bold(d)^M (ϱ) chevron.r_(omega=0)$ 变换到实验室系并对所有分子取向平均，得到永久偶极矩

#eqn("5", $ chevron.l bold(d)^L chevron.r_(omega=0) equiv integral d ϱ chevron.l bold(d)^L (ϱ) chevron.r_(omega=0). $)

态 $|3 chevron.r$ 对此表达式的贡献为#footnote[我们使用文献 [14] 中的式 (A16) 作为干涉项。直接项消失，因为可能非零的场赝矢量是纯虚的，例如 $(bold(E)_(3 omega)^(* ) times bold(E)_(3 omega))$，而相伴的分子赝标量是实的，且耦合系数出现在绝对值内，见文献 [38]。]

#eqn("6", $ chevron.l bold(d)_3^L chevron.r_(omega=0) equiv integral d ϱ |a_3 (ϱ)|^2 bold(d)_(3,3)^L (ϱ) = A_3^((1) *) A_3^((3)) chi_3 bold(Z)^L + "c.c.", $)

其中 $integral d ϱ equiv integral_0^(2 pi) d alpha integral_0^pi d beta integral_0^(2 pi) d gamma \/ 8 pi^2$ 是对所有分子取向的积分，我们定义了

#eqn("7", $ chi_i equiv 1/30 [ (bold(d)_(2,1)^M dot bold(d)_(1,0)^M) bold(d)_(3,2)^M + (bold(d)_(3,2)^M dot bold(d)_(1,0)^M) bold(d)_(2,1)^M + (bold(d)_(3,2)^M dot bold(d)_(2,1)^M) bold(d)_(1,0)^M ] dot (bold(d)_(3,0)^M times bold(d)_(i,i)^M), $)
#eqn("8", $ bold(Z)^L equiv (bold(E)_omega^L dot bold(E)_omega^L) (bold(E)_omega^L times bold(E)_(3 omega)^(L *) ). $)

$chi_3$ 是旋转不变的分子赝标量，即与分子取向无关的分子量。相反对映体具有相反符号，非手性分子为零；$chi_3$ 编码了 $chevron.l bold(d)_3^L chevron.r_(omega=0)$ 的对映敏感性。$chi_3$ 的选择定则可直接从式 (7) 读出。特别地，如果 $bold(d)_(3,0)^M$ 与 $bold(d)_(3,3)^M$ 共线，它为零。$bold(Z)^L$ 是光赝矢量——它是只依赖光偏振、在反演操作下不变的矢量；$bold(Z)^L$ 决定 $chevron.l bold(d)_3^L chevron.r_(omega=0)$ 的方向。$bold(Z)^L$ 的选择定则可直接从式 (8) 读出。特别地，如果 $omega$ 是圆偏振（$bold(E)_omega^L dot bold(E)_omega^L = 0$）或 $omega$ 与 $3 omega$ 线偏振相互平行（$bold(E)_omega^L times bold(E)_(3 omega)^(L *) = 0$），它为零。

例如，如果我们选择 $omega$ 与 $3 omega$ 线偏振相互垂直，比如 $bold(E)_omega^L = bold(x)^L$，$bold(E)_(3 omega)^L = e^(-i phi) bold(y)^L$，其中 $bold(x)^L$ 和 $bold(y)^L$ 是沿各轴的单位矢量，那么

#eqn("9", $ bold(E)^L (t) = 2 F(t) [cos(omega t) bold(x)^L + cos(3 omega t + phi) bold(y)^L] $)

并得到

#eqn("10", $ chevron.l bold(d)_3^L chevron.r_(omega=0) = 2 chi_3 frak(R) { A_3^((1) *) A_3^((3)) e^(i phi) } bold(z)^L, $)

即 $chevron.l bold(d)_3^L chevron.r_(omega=0)$ 垂直于偏振平面，其大小和符号可通过相对相位 $phi$ 控制。注意，耦合系数 $A_3^((1))$ 和 $A_3^((3))$ 的相对相位（例如可通过改变失谐来修改）也必须考虑。

态 $|1 chevron.r$ 和 $|2 chevron.r$ 对永久偶极矩 (5) 的贡献与式 (10) 具有相同结构，只是耦合常数和分子赝标量分别为 $chi_1$ 和 $chi_2$［见式 (7)］。由于 $|a_0|^2 = 1 - |a_1|^2 - |a_2|^2 - |a_3|^2$，基态的贡献涉及与 $|1 chevron.r$、$|2 chevron.r$、$|3 chevron.r$ 相关的耦合常数以及一个分子赝标量 $chi_0$［见式 (7)］。这些贡献合起来给出

#eqn("11", $ chevron.l bold(d)^L chevron.r_(omega=0) = 2 { &(chi_1 - chi_0) frak(R) { A_1^((1)) A_1^((3) *) e^(i phi) } \ & + (chi_2 - chi_0) frak(R) { A_2^((2) prime *) A_2^((2)) e^(i phi) } \ & + (chi_3 - chi_0) frak(R) { A_3^((1) *) A_3^((3)) e^(i phi) } } bold(z)^L $)

其中 $A_1^((1))$ 和 $A_1^((3))$ 分别是跃迁 $|0 chevron.r ->^(omega) |1 chevron.r$ 和 $|0 chevron.r ->^(3 omega) |3 chevron.r ->^(-omega) |2 chevron.r ->^(-omega) |1 chevron.r$ 的耦合系数；$A_2^((2))$ 和 $A_2^((2) prime)$ 分别是跃迁 $|0 chevron.r ->^(omega) |1 chevron.r ->^(omega) |2 chevron.r$ 和 $|0 chevron.r ->^(3 omega) |3 chevron.r ->^(-omega) |2 chevron.r$ 的耦合系数。

在没有通过态 $|1 chevron.r$ 和 $|2 chevron.r$ 的中间共振时，式 (3) 中三阶项的贡献变为对所有中间态 $|j chevron.r$ 和 $|k chevron.r$ 的求和，由系数 $A_(3;j k)^((3))$ 加权。中间态在脉冲结束时不再保留布居，永久偶极矩取形式

#eqn("12", $ chevron.l bold(d)^L chevron.r_(omega=0) &= 2 sum_(j,k) (chi_(3;j k) - chi_(0;j k)) frak(R) { A_3^((1) *) A_(3;j k)^((3)) bold(Z)^L } \ &= 2 F_0^4 [2 pi delta_sigma (Delta)]^2 sum_(j,k) (chi_(3;j k) - chi_(0;j k)) / ((omega_(k,0) - 2 omega_L) (omega_(j,0) - omega_L)) frak(R) { bold(Z)^L } $)

这在任意偏振下都成立［见式 (8)］。这里 $chi_(i;j k)$ 由式 (7) 给出，替换 $1 -> j$ 和 $2 -> k$。在第二个等式中，我们明确写出了耦合常数，$omega_(i,j) equiv omega_i - omega_j$，$Delta equiv omega_(3,0) - 3 omega_L$，并取 $integral_(-infinity)^infinity d t F(t) e^(i omega t) equiv 2 pi F_0 delta_sigma (omega)$，其中 $delta_sigma (omega)$ 是 $sigma$ 趋于无穷小时的狄拉克 $delta$。

== 2.1　导致对映敏感永久偶极矩机制的简单图像

我们应用的取向平均程序 [38] 虽然非常强大，但也相当形式化。下面我们说明，产生永久偶极矩 $chevron.l bold(d)^L chevron.r_(omega=0)$ 的机制源于激发对分子取向和手性的敏感性，从而诱导初始各向同性样品的单轴且对映敏感取向。我们指出，激发诱导的是取向（$arrow.t$）而不是仅仅排列（$arrow.t arrow.b$），并且这种取向还是对映敏感的。

考虑场 (9) 与一个假想分子的相互作用，其中 $bold(d)_(1,0)^M$ 和 $bold(d)_(3,0)^M$ 相互垂直，且 $bold(d)_(3,2)^M = bold(d)_(2,1)^M = bold(d)_(1,0)^M$。为简单起见，我们再次假定中间态被共振激发，且只有态 $|3 chevron.r$ 具有非零永久偶极矩。激发态 $|3 chevron.r$ 的布居 $P_3 (ϱ) equiv |a_3 (ϱ)|^2$ 为［见式 (3)］

#eqn("13", $ P_3 (ϱ) = |A_3^((1))|^2 P_(3 omega) (ϱ) + |A_3^((3))|^2 P_omega (ϱ) + 2 frak(R) { A_3^((1) *) A_3^((3)) e^(i phi) } P_(omega,3 omega) (ϱ) $)

其中

#eqn("14", $ P_omega (ϱ) equiv (bold(d)_(1,0)^L (ϱ) dot bold(x)^L)^6, quad P_(3 omega) (ϱ) equiv (bold(d)_(3,0)^L (ϱ) dot bold(y)^L)^2, $)
#eqn("15", $ P_(omega,3 omega) (ϱ) equiv [bold(d)_(3,0)^L (ϱ) dot bold(y)^L] [bold(d)_(1,0)^L (ϱ) dot bold(x)^L]^3. $)

$P_omega$ 将选择 $bold(d)_(1,0)^L$ 沿 $bold(x)^L$ 轴排列的分子取向。$P_(3 omega)$ 将选择 $bold(d)_(3,0)^L$ 沿 $bold(y)^L$ 轴排列的分子取向。$P_(omega,3 omega)$ 将选择 $bold(d)_(1,0)^L$ 沿 $bold(x)^L$ 轴排列且 $bold(d)_(3,0)^L$ 沿 $bold(y)^L$ 轴排列的分子取向。这些取向如图 3b 所示。虽然直接项 $P_omega$ 和 $P_(3 omega)$ 不区分这一取向子集 ${ϱ_i}_(i=1)^4$，但干涉项 $P_(omega,3 omega)$ 对取向 $ϱ_1$ 和 $ϱ_3$ 为正，对取向 $ϱ_2$ 和 $ϱ_4$ 为负。这造成取向为 $ϱ_1$、$ϱ_3$ 的激发分子数与取向为 $ϱ_2$、$ϱ_4$ 的分子数之间的不平衡。如图 3 所示，这种不平衡相当于分子轴 $bold(d)_(1,0)^M times bold(d)_(3,0)^M$ 被取向。也就是说，场 (9) 在态 $|3 chevron.r$ 中诱导分子样品的无场单轴取向。只要 $bold(d)_(3,3)^M$ 沿该取向轴有非零分量，即只要 $bold(d)_(3,3)^M dot (bold(d)_(1,0)^M times bold(d)_(3,0)^M) != 0$，永久偶极矩的出现就随之而来。注意，根据式 (7)，这与 $chi_3 != 0$ 一致。如果我们现在考虑图 3 所示情形关于偏振平面的镜像反射——这等价于在对映体互换的同时保持场不变——我们立即看到 $bold(d)_(3,3)^M$ 因而 $chevron.l bold(d)_3^L chevron.r_(omega=0)$ 指向相反方向，这解释了 $chevron.l bold(d)_3^L chevron.r_(omega=0)$ 的对映敏感性。

#figcetz("3", [对场 (9) 和假想分子（$bold(d)_(1,0)$ 与 $bold(d)_(3,0)$ 相互垂直，且 $bold(d)_(3,2) = bold(d)_(2,1) = bold(d)_(1,0)$）导致对映敏感永久偶极矩机制的简化分析。只显示 $bold(d)_(3,3)$ 垂直于由 $bold(d)_(1,0)$ 和 $bold(d)_(3,0)$ 定义的平面的分量。*a.* 实验室系。*b.* $bold(d)_(1,0)$ 沿 $x$ 排列且 $bold(d)_(3,0)$ 沿 $y$ 排列的分子取向。*c.* 每种分子取向的干涉项 (15) 的符号。干涉将取向 $ϱ_1$ 和 $ϱ_3$ 与取向 $ϱ_2$ 和 $ϱ_4$ 区分开，因而使分子轴 $bold(d)_(3,3)$ 取向。这导致非零永久偶极矩。], canvas(length: 1.25cm, {
  import draw: *
  let ink = luma(35)
  let red = rgb("#c0392b")
  let green = rgb("#2e8b57")
  let blue = rgb("#2e6fb7")
  // 面板 a：实验室系
  content((0.35, 4.55), anchor: "center", text(size: 9.5pt, weight: "bold")[a])
  line((1.15, 2.15), (2.55, 2.15), mark: (end: "stealth", fill: ink), stroke: 0.6pt + ink)
  content((2.55, 1.88), anchor: "center", text(size: 7pt, math.equation($x$)))
  line((1.15, 2.15), (1.15, 3.55), mark: (end: "stealth", fill: ink), stroke: 0.6pt + ink)
  content((0.9, 3.55), anchor: "center", text(size: 7pt, math.equation($y$)))
  circle((1.15, 2.15), radius: 0.11, fill: rgb("#cfe2f3"), stroke: 0.5pt + ink)
  circle((1.15, 2.15), radius: 0.035, fill: ink, stroke: none)
  content((0.75, 1.8), anchor: "center", text(size: 7pt, math.equation($z$)))
  // 面板 b：四种取向
  let col(cx, idx, sign, orient) = {
    content((cx, 4.55), anchor: "center", text(size: 8pt, math.equation($ϱ_#idx$)))
    let (ox, oy) = orient
    let (sx, sy) = sign
    // 圆点/叉号
    circle((ox, oy), radius: 0.13, fill: rgb("#cfe2f3"), stroke: 0.6pt + ink)
    if idx == 1 or idx == 3 {
      circle((ox, oy), radius: 0.04, fill: ink, stroke: none)
    } else {
      line((ox - 0.07, oy - 0.07), (ox + 0.07, oy + 0.07), stroke: 0.7pt + ink)
      line((ox - 0.07, oy + 0.07), (ox + 0.07, oy - 0.07), stroke: 0.7pt + ink)
    }
    // d1,0（红，水平）与 d3,0（绿，竖直）
    let rx = if idx == 1 or idx == 2 { 1 } else { -1 }
    let ry = if idx == 1 or idx == 4 { 1 } else { -1 }
    line((ox + rx * 0.18, oy), (ox + rx * 0.62, oy), mark: (end: "stealth", fill: red), stroke: 0.9pt + red)
    line((ox, oy + ry * 0.18), (ox, oy + ry * 0.62), mark: (end: "stealth", fill: green), stroke: 0.9pt + green)
    // 标签
    content((ox + 0.16, oy + 0.2), anchor: "west", text(size: 5.8pt, fill: blue, math.equation($bold(d)_(3,3)$)))
    content((ox + rx * 0.42, oy - 0.22), anchor: "center", text(size: 5.8pt, fill: red, math.equation($bold(d)_(1,0)$)))
    if ry > 0 {
      content((ox + 0.28, oy + 0.46), anchor: "west", text(size: 5.8pt, fill: green, math.equation($bold(d)_(3,0)$)))
    } else {
      content((ox + 0.28, oy - 0.46), anchor: "west", text(size: 5.8pt, fill: green, math.equation($bold(d)_(3,0)$)))
    }
  }
  col(4.25, 1, (1, 1), (3.85, 2.35))
  col(6.55, 2, (1, -1), (6.15, 3.05))
  col(8.85, 3, (-1, -1), (9.30, 3.05))
  col(11.15, 4, (-1, 1), (11.60, 2.35))
  // 面板 c：干涉项符号
  content((2.55, 0.85), anchor: "center", text(size: 6.4pt, math.equation($"sgn"(P_(omega,3 omega))$)))
  let sign_x = (3.85, 6.15, 9.30, 11.60)
  for (i, s) in ((1, $+$), (2, $-$), (3, $+$), (4, $-$)) {
    content((sign_x.at(i - 1), 0.85), anchor: "center", text(size: 10pt, math.equation(s)))
  }
}))

由于永久偶极矩 $chevron.l bold(d)^L chevron.r_(omega=0)$ 的出现依赖于激发态 $|3 chevron.r$ 中的分子被取向，我们预期 $chevron.l bold(d)^L chevron.r_(omega=0)$ 至少存活几皮秒，然后因分子转动而衰减。偶极矩在皮秒时间尺度上的衰减应导致宽带 THz 发射 [39]，并具有对映敏感相位。此外，对转动动力学的量子处理可能揭示分子取向的复苏（例如见文献 [31]）。

== 3　激发对映敏感永久四极矩

现在考虑图 4 所示的控制方案，其中来自一个 $2 omega$ 光子路径和两个 $omega$ 光子路径的贡献之间的干涉控制手性分子态 $|2 chevron.r$ 的布居。此时场为

#eqn("16", $ bold(E)^L (t) = F(t) [ bold(E)_omega^L e^(-i omega t) + bold(E)_(2 omega)^L e^(-2 i omega t) ] + "c.c." $)

与上一节一样，我们首先假定存在中间共振，然后考虑中间态不共振的情况。波函数与式 (2) 相同，但求和到 $i = 2$，

#eqn("17", $ a_2 (ϱ) = A_2^((1)) [bold(d)_(2,0)^L (ϱ) dot bold(E)_(2 omega)^L] + A_2^((2)) [bold(d)_(2,1)^L (ϱ) dot bold(E)_omega^L] [bold(d)_(1,0)^L (ϱ) dot bold(E)_omega^L]. $)

#figcetz("4", [用于在各向同性手性分子样品中产生对映敏感永久四极矩的激发方案。], canvas(length: 1.7cm, {
  import draw: *
  let ink = luma(35)
  let blue = rgb("#2e6fb7")
  let red = rgb("#c0392b")
  for (y, lab) in ((0.7, $|0 chevron.r$), (1.9, $|1 chevron.r$), (3.7, $|2 chevron.r$)) {
    line((0.6, y), (2.0, y), stroke: 0.9pt + ink)
    content((2.15, y), anchor: "west", text(size: 8.5pt, math.equation(lab)))
  }
  line((1.15, 0.78), (1.15, 3.62), mark: (end: "stealth", fill: blue), stroke: 1.2pt + blue)
  content((1.0, 2.2), anchor: "east", text(size: 8pt, fill: blue, math.equation($2 omega$)))
  line((1.72, 0.78), (1.72, 1.82), mark: (end: "stealth", fill: red), stroke: 1.0pt + red)
  line((1.72, 1.98), (1.72, 3.62), mark: (end: "stealth", fill: red), stroke: 1.0pt + red)
  content((1.88, 1.3), anchor: "west", text(size: 8pt, fill: red, math.equation($omega$)))
  content((1.88, 2.8), anchor: "west", text(size: 8pt, fill: red, math.equation($omega$)))
}))

以及 $a_1 (ϱ)$ 的类似表达式。永久电四极算符在分子系中的期望值 $chevron.l bold(Q)_(p,q)^M (ϱ) chevron.r equiv chevron.l Psi^M (r^M, ϱ) | bold(Q)_(p,q)^M | Psi^M (r^M, ϱ) chevron.r$（其中 $p,q = x,y,z$）将具有如下形式的零频分量：

#eqn("18", $ chevron.l bold(Q)_(p,q)^M (ϱ) chevron.r_(omega=0) = sum_(i=0)^2 |a_i (ϱ)|^2 chevron.l bold(Q)_(p,q)^M chevron.r_(i,i) $)

其中 $chevron.l bold(Q)_(p,q)^M chevron.r_(i,i) equiv chevron.l psi_i^M | bold(Q)_(q,p)^M | psi_i^M chevron.r$。将 $chevron.l bold(Q)_(p,q)^M (ϱ) chevron.r_(omega=0)$ 变换到实验室系并对所有分子取向平均，得到永久四极矩

#eqn("19", $ chevron.l bold(Q)_(p,q)^L chevron.r_(omega=0) equiv integral d ϱ chevron.l bold(Q)_(p,q)^L (ϱ) chevron.r_(omega=0). $)

态 $|2 chevron.r$ 对此表达式的贡献为（见附录）

#eqn("20", $ chevron.l (bold(Q)_2^L)_(p,q) chevron.r_(omega=0) equiv integral d ϱ |a_2 (ϱ)|^2 chevron.l bold(Q)_(p,q)^L (ϱ) chevron.r_(2,2) $)
#eqn("21", $ = chevron.l (bold(Q)_2^L)_(p,q) chevron.r_(omega=0)^("(achiral)") + [ A_2^((1) *) A_2^((2)) chi'_2 bold(Z)'_(p,q)^L + "c.c." ] $)

其中 $chevron.l (bold(Q)_2^L)_(p,q) chevron.r_(omega=0)^("(achiral)")$ 来自 $|a_2 (ϱ)|^2$ 中的对角项，不是对映敏感的。$chi'_2$ 是旋转不变的分子赝标量（对非手性分子为零），编码 $chevron.l (bold(Q)_2^L)_(p,q) chevron.r_(omega=0)$ 的对映敏感性，定义为

#eqn("22", $ chi'_i equiv 1/30 { [ (bold(d)_(1,0)^M times bold(d)_(2,0)^M) dot (chevron.l bold(Q)^M chevron.r_(i,i) bold(d)_(2,1)^M) ] + [ (bold(d)_(2,1)^M times bold(d)_(2,0)^M) dot (chevron.l bold(Q)^M chevron.r_(i,i) bold(d)_(1,0)^M) ] } $)

其中 $chevron.l bold(Q)^M chevron.r_(i,i)$ 是四极矩阵，即 $chevron.l bold(Q)^M chevron.r_(i,i) bold(d)_(2,1)^M$ 和 $chevron.l bold(Q)^M chevron.r_(i,i) bold(d)_(1,0)^M$ 表示矩阵与矢量的乘法。$bold(Z)'_(p,q)^L$ 是二阶对称场赝张量。它按如下方式编码 $chevron.l (bold(Q)_2^L)_(p,q) chevron.r_(omega=0)$ 对场偏振的依赖：

#eqn("23", $ bold(Z)'_(p,q)^L equiv (bold(E)_omega^L times bold(E)_(2 omega)^(L *))_p (bold(E)_omega^L)_q + (bold(E)_omega^L times bold(E)_(2 omega)^(L *))_q (bold(E)_omega^L)_p. $)

这个表达式表明，如果 $omega$ 与 $2 omega$ 线偏振相互平行，或者 $omega$ 与 $2 omega$ 圆偏振且反向旋转，则 $bold(Z)'_(p,q)^L$ 的所有分量都为零。

例如，如果我们取 $omega$ 与 $2 omega$ 线偏振相互垂直，比如 $bold(E)_omega^L = bold(x)^L$，$bold(E)_(2 omega)^L = e^(-i phi) bold(y)^L$，那么

#eqn("24", $ bold(E)^L (t) = 2 F(t) [cos(omega t) bold(x)^L + cos(2 omega t + phi) bold(y)^L], $)

并得到

#eqn("25", $ chevron.l (bold(Q)_2^L)_(p,q) chevron.r_(omega=0) = chevron.l (bold(Q)_2^L)_(p,q) chevron.r_(omega=0)^("(achiral)") + 2 chi'_2 frak(R) { A_2^((1) *) A_2^((2)) e^(i phi) } (delta_(p,z) delta_(q,x) + delta_(q,z) delta_(p,x)). $)

此外，可以证明对于场 (24)，非手性项在 $p != q$ 时消失（见附录），因此对映敏感的 $x z$ 分量为

#eqn("26", $ chevron.l (bold(Q)_2^L)_(x,z) chevron.r_(omega=0) = 2 chi'_2 frak(R) { A_2^((1) *) A_2^((2)) e^(i phi) }, $)

即它没有非手性背景，并可通过相对相位 $phi$ 控制。其他非对角分量 $x y$ 和 $y z$ 消失。

态 $|1 chevron.r$ 对永久四极矩 (19) 的贡献与式 (26) 具有相同结构，只是耦合常数和分子赝标量 $chi'_1$ 不同［见式 (22)］。由于 $|a_0|^2 = 1 - |a_1|^2 - |a_2|^2$，基态的贡献涉及与 $|1 chevron.r$ 和 $|2 chevron.r$ 相关的耦合常数以及分子赝标量 $chi'_0$［见式 (22)］。这些贡献合起来给出

#eqn("27", $ chevron.l bold(Q)_(x,z)^L chevron.r_(omega=0) = 2 { (chi'_1 - chi'_0) frak(R) { A_1^((1)) A_1^((2) *) e^(i phi) } + (chi'_2 - chi'_0) frak(R) { A_2^((1) *) A_2^((2)) e^(i phi) } }, $)

其中 $A_1^((1))$ 和 $A_1^((2))$ 分别是跃迁 $|0 chevron.r ->^(omega) |1 chevron.r$ 和 $|0 chevron.r ->^(2 omega) |2 chevron.r ->^(-omega) |1 chevron.r$ 的耦合系数。永久四极矩的其他非对角元消失，对角项不是对映敏感的。

与上一节一样，在没有通过态 $|1 chevron.r$ 的中间共振时，式 (17) 中二阶项的贡献变为对所有中间态 $|j chevron.r$ 的求和。中间态在脉冲结束时不再保留布居，永久四极矩取形式

#eqn("28", $ chevron.l bold(Q)_(x,z)^L chevron.r_(omega=0) = 2 sum_j (chi'_(2;j) - chi'_(0;j)) frak(R) { A_2^((1) *) A_(2;j)^((2)) e^(i phi) } = 2 F_0^3 [2 pi delta_sigma (Delta)]^2 sum_j (chi'_(2;j) - chi'_(0;j)) / (omega_(j,0) - omega_L) cos phi, $)

其中 $Delta equiv omega_(2,0) - 2 omega_L$，$chi_(i;j)$ 由式 (22) 给出并作替换 $1 -> j$，其他符号按式 (12) 引入。

与图 3 类似的简化分析在图 5 中给出，针对场 (24) 与假想分子相互作用的情形，其中 $bold(d)_(1,0)^M$、$bold(d)_(2,0)^M$ 和 $chevron.l bold(Q)^M chevron.r_(2,2)$ 按图示相互取向，且 $bold(d)_(2,1)^M = bold(d)_(1,0)^M$。态 $|2 chevron.r$ 的布居由干涉项决定

#eqn("29", $ P_(omega,2 omega) (ϱ) equiv [bold(d)_(2,0) (ϱ) dot bold(y)] [bold(d)_(1,0) (ϱ) dot bold(x)]^2, $)

该干涉项对取向 $ϱ_1$ 和 $ϱ_4$ 为正，对取向 $ϱ_2$ 和 $ϱ_3$ 为负。这导致分子轴 $bold(d)_(2,0)^M$ 被取向。如果 $bold(d)_(2,2)^M$ 沿 $bold(d)_(2,0)^M$ 有非零分量，就会出现永久偶极矩。然而，这个永久偶极矩包含在偏振平面内，因此在系统关于偏振平面反射时不会改变。由于这种反射等价于对映体改变，该永久偶极矩不是对映敏感的。相反，如图 5 所示，取向 $ϱ_1$、$ϱ_4$ 与取向 $ϱ_2$、$ϱ_3$ 之间的不平衡足以产生对映敏感永久四极矩，它确实在偏振平面反射时改变。

#figcetz("5", [对场 (24) 和假想分子（$bold(d)_(1,0)$、$bold(d)_(2,0)$ 和 $chevron.l bold(Q) chevron.r_(2,2)$ 按图示相互取向，且 $bold(d)_(2,1) = bold(d)_(1,0)$）导致对映敏感永久四极矩机制的简化分析。蓝色和红色球代表负电荷和正电荷。*a.* 实验室系。*b.* $bold(d)_(1,0)$ 沿 $x$ 排列且 $bold(d)_(2,0)$ 沿 $y$ 排列的分子取向。*c.* 每种分子取向的干涉项 (29) 的符号。干涉使分子轴 $bold(d)_(2,0)$ 取向，这与 $bold(d)_(1,0)$ 沿 $x$ 排列一起解释了非零永久四极矩。], canvas(length: 1.25cm, {
  import draw: *
  let ink = luma(35)
  let red = rgb("#c0392b")
  let blue = rgb("#2e6fb7")
  let green = rgb("#2e8b57")
  let brown = rgb("#a0522d")
  // 面板 a：实验室系（三维视角）
  content((0.35, 4.8), anchor: "center", text(size: 9.5pt, weight: "bold")[a])
  line((1.2, 2.3), (2.6, 2.3), mark: (end: "stealth", fill: ink), stroke: 0.6pt + ink)
  content((2.6, 2.02), anchor: "center", text(size: 7pt, math.equation($x$)))
  line((1.2, 2.3), (1.2, 3.7), mark: (end: "stealth", fill: ink), stroke: 0.6pt + ink)
  content((0.95, 3.7), anchor: "center", text(size: 7pt, math.equation($y$)))
  line((1.2, 2.3), (0.55, 1.65), mark: (end: "stealth", fill: ink), stroke: 0.6pt + ink)
  content((0.4, 1.5), anchor: "center", text(size: 7pt, math.equation($z$)))
  // 面板 b：四种取向与四极电荷分布
  let col(cx, idx, orient) = {
    content((cx, 4.9), anchor: "center", text(size: 8pt, math.equation($ϱ_#idx$)))
    let (x, y) = orient
    let (rx, ry) = if idx == 1 or idx == 2 { (0.52, -0.47) } else { (-0.52, 0.47) }
    let (gx, gy) = if idx == 1 or idx == 4 { (0, 0.62) } else { (0, -0.62) }
    // 四极取向随分子取向变化：ρ1、ρ4 为竖直排布，ρ2、ρ3 为水平排布
    if idx == 1 or idx == 4 {
      circle((x, y + 0.19), radius: 0.1, fill: red, stroke: none)
      circle((x, y - 0.19), radius: 0.1, fill: red, stroke: none)
      circle((x - 0.19, y), radius: 0.1, fill: blue, stroke: none)
      circle((x + 0.19, y), radius: 0.1, fill: blue, stroke: none)
    } else {
      circle((x - 0.19, y), radius: 0.1, fill: red, stroke: none)
      circle((x + 0.19, y), radius: 0.1, fill: red, stroke: none)
      circle((x, y + 0.19), radius: 0.1, fill: blue, stroke: none)
      circle((x, y - 0.19), radius: 0.1, fill: blue, stroke: none)
    }
    // d1,0（棕）与 d2,0（绿）
    line((x + rx * 0.32, y + ry * 0.32), (x + rx, y + ry), mark: (end: "stealth", fill: brown), stroke: 0.9pt + brown)
    line((x, y + gy * 0.48), (x, y + gy), mark: (end: "stealth", fill: green), stroke: 0.9pt + green)
    content((x + rx * 1.18, y + ry * 1.18), anchor: if rx > 0 { "west" } else { "east" }, text(size: 5.8pt, fill: brown, math.equation($bold(d)_(1,0)$)))
    content((x + 0.16, y + gy * 1.02), anchor: "west", text(size: 5.8pt, fill: green, math.equation($bold(d)_(2,0)$)))
    let qx = if idx == 1 or idx == 2 { x - 0.5 } else { x + 0.5 }
    content((qx, y + 0.08), anchor: if idx == 1 or idx == 2 { "east" } else { "west" }, text(size: 5.5pt, fill: blue, math.equation($chevron.l bold(Q) chevron.r_(2,2)$)))
  }
  col(4.35, 1, (3.95, 2.65))
  col(6.75, 2, (6.35, 3.35))
  col(9.15, 3, (9.55, 3.35))
  col(11.55, 4, (11.95, 2.65))
  // 面板 c：干涉项符号
  content((2.55, 1.05), anchor: "center", text(size: 6.4pt, math.equation($"sgn"(P_(omega,2 omega))$)))
  let sign_x = (3.95, 6.35, 9.55, 11.95)
  for (i, s) in ((1, $+$), (2, $-$), (3, $-$), (4, $+$)) {
    content((sign_x.at(i - 1), 1.05), anchor: "center", text(size: 10pt, math.equation(s)))
  }
}))

== 4　结论

我们已经表明，利用共振激发电子跃迁的微扰双色场，可以在初始各向同性手性分子样品中诱导永久偶极矩和四极矩。这些永久多极矩是对映敏感的，其符号可通过两种颜色之间的相对相位控制。导致这些永久偶极矩（或四极矩）的机制源于分子的单轴取向，而单轴取向的发生是由于激发对分子取向的选择性。这种取向性激发可以用基频及其二次（或三次）谐波线偏振相互垂直的场实现。对映敏感永久偶极矩通过三 $omega$ 光子对一 $3 omega$ 光子干涉获得。对映敏感四极矩通过两 $omega$ 光子对一 $2 omega$ 光子干涉获得。在后一种情况下，也可以产生永久偶极矩，但它不是对映敏感的。我们预期这些永久多极矩至少存活几皮秒，然后因分子转动而衰减。多极矩的这种皮秒变化原则上应导致具有对映敏感相位的宽带 THz 发射。

虽然我们关注的是依赖两条路径之间干涉的机制，但也可以通过依赖光子阶数重要的直接路径来诱导永久偶极矩。例如，这可以使用文献 [29] 中的脉冲序列实现。

在强激光场中，当有质动力势与激光频率可比时，利用所谓 Freeman 共振 [40] 有效激发 Rydberg 态，有可能通过取向敏感激发高效产生对映敏感永久偶极矩和四极矩。由于 Rydberg 态极化率很大，我们预期左手和右手对映体的取向有显著对比。左右对映体的相反取向及其各自诱导的永久偶极矩为利用静电场进行对映体分离创造了机会。

#subhead[致谢]

我们衷心感谢德国科学基金会（DFG）优先项目 SPP 1840“定制强场中的量子动力学”在项目 SM 292/5-1 内的支持。

== 附录

=== 耦合系数 $A_f^((n))$

考虑哈密顿量 $H = H_0 + H'(t)$，其中 $H_0$ 是含时无关的无场哈密顿量，$H'(t)$ 可视为微扰。如果 $t = 0$ 时系统处于态 $|0 chevron.r$，则在 $t = T$ 时发现系统处于态 $|f chevron.r$ 的概率幅可写为 $a_f = a_f^((1)) + a_f^((2)) + dots.c$，其中

#eqn("30", $ a_f^((N)) = (1/i)^N integral_0^T d t_N dots integral_0^(t_3) d t_2 integral_0^(t_2) d t_1 chevron.l f | H'_I (t_N) dots H'_I (t_2) H'_I (t_1) | 0 chevron.r $)

且 $H'_I (t) = e^(i H_0 t) H'(t) e^(-i H_0 t)$。在电偶极近似中，$H' = - bold(d) dot bold(E)(t)$。对于场 $bold(E)(t) = F(t) bold(E)_omega e^(-i omega t) + "c.c."$，来自吸收 $N$ 个光子对 $a_f^((N))$ 的贡献给出

#eqn("31", $ a_f^((N)) = sum_(j_1,j_2,dots,j_(N-1)) a_(f;j_1,j_2,dots,j_(N-1))^((N)), $)

其中求和遍及通过中间态 $|j_1 chevron.r, |j_2 chevron.r, dots, |j_(N-1) chevron.r$ 的不同量子路径。每条路径的振幅可写为

#eqn("32", $ a_(f;j_1,j_2...,j_(N-1))^((N)) &= A_(f;j_1,j_2,...,j_(N-1))^((N)) (omega) \ & quad times (bold(d)_(f,j_(N-1)) dot bold(E)_omega) dots (bold(d)_(j_2,j_1) dot bold(E)_omega) (bold(d)_(j_1,0) dot bold(E)_omega), $)

耦合系数 $A_(f;j_1,j_2,...,j_(N-1))^((N)) (omega)$ 携带关于光频率、包络和失谐的信息：

#eqn("33", $ A_(f;j_1,j_2,...,j_(N-1))^((N)) (omega) &= i^N integral_0^T d t_N F(t_N) e^(i (omega_(f,j_(N-1)) - omega) t_N) \ & quad times integral_0^(t_3) d t_2 F(t_2) e^(i (omega_(j_2,j_1) - omega) t_2) \ & quad times integral_0^(t_2) d t_1 F(t_1) e^(i (omega_(j_1,0) - omega) t_1), $)

其中 $omega_(i j) equiv omega_i - omega_j$。涉及光子发射的路径对 $a_f^((N))$ 的贡献需要在相应跃迁的式 (32) 中把 $bold(E)_omega$ 换成 $bold(E)_omega^*$#footnote[如果跃迁偶极矩是复数，还必须取复共轭。这里假定它们是实数。]，在式 (33) 中把 $omega$ 换成 $-omega$。

在共振路径情形下，式 (31) 中的求和简化为单项，这是正文若干部分的假设。那里我们把 $A_f^((N))$ 写作 $A_(f;j_1,j_2,...,j_(N-1))^((N))$ 的简写。

=== 第 3 节所需的取向积分

把式 (17) 代入式 (20) 得

#eqn("34", $ chevron.l bold(Q)_(p,q)^L chevron.r_(omega=0) = |A_2^((1))|^2 I_(p,q)^((2 omega)) + |A_2^((2))|^2 I_(p,q)^((omega)) + [ A_2^((1) *) A_2^((2)) I_(p,q)^((omega,2 omega)) + "c.c." ], $)

其中积分 $I_(p,q)^((2 omega))$、$I_(p,q)^((omega))$、$I_(p,q)^((omega,2 omega))$ 定义为

#eqn("35", $ I_(p,q)^((2 omega)) equiv integral d ϱ (bold(d)_(2,0)^L (ϱ) dot bold(E)_(2 omega)^L)^2 chevron.l bold(Q)_(p,q)^L chevron.r_(2,2), $)
#eqn("36", $ I_(p,q)^((omega)) equiv integral d ϱ [bold(d)_(2,1)^L (ϱ) dot bold(E)_omega^L] [bold(d)_(1,0)^L (ϱ) dot bold(E)_omega^L]^2 chevron.l bold(Q)_(p,q)^L chevron.r_(2,2), $)
#eqn("37", $ I_(p,q)^((omega,2 omega)) equiv integral d ϱ [bold(d)_(2,1)^L (ϱ) dot bold(E)_omega^L] [bold(d)_(1,0)^L (ϱ) dot bold(E)_omega^L] [bold(d)_(2,0)^L (ϱ) dot bold(E)_(2 omega)^(L *)] chevron.l bold(Q)_(p,q)^L chevron.r_(2,2). $)

这些积分可按文献 [38] 中的程序求解。我们首先对任意偏振求解 $I_(p,q)^((omega,2 omega))$，然后证明当 $p != q$、$bold(E)_omega^L = bold(x)$、$bold(E)_(2 omega)^L = e^(-i phi) bold(y)^L$ 时 $I_(p,q)^((2 omega))$ 和 $I_(p,q)^((omega))$ 为零。

#subhead[关于 $I_(p,q)^((omega,2 omega))$ 的积分]

我们处理如下形式的积分

#eqn("38", $ I_(i_4 i_5) = integral d ϱ (bold(a)^L dot bold(B)^L) (bold(b)^L dot bold(B)^L) (bold(c)^L dot bold(C)^L) bold(Q)_(i_4,i_5)^L = I_(i_1 i_2 i_3 i_4 i_5; lambda_1 lambda_2 lambda_3 lambda_4 lambda_5)^((5)) a_(lambda_1)^M b_(lambda_2)^M c_(lambda_3)^M bold(Q)_(lambda_4,lambda_5)^M B_(i_1)^L B_(i_2)^L C_(i_3)^L, $)

其中

#eqn("39", $ I_(i_1 i_2 i_3 i_4 i_5; lambda_1 lambda_2 lambda_3 lambda_4 lambda_5)^((5)) equiv integral d ϱ l_(i_1 lambda_1) l_(i_2 lambda_2) l_(i_3 lambda_3) l_(i_4 lambda_4) l_(i_5 lambda_5), $)

$bold(a)^M$、$bold(b)^M$、$bold(c)^M$ 是固定在分子系中的任意矢量，$bold(Q)_(i_4,i_5)^M$ 是固定在分子系中的任意二阶对称张量。到实验室系的变换由 $v_i^L (ϱ) = l_(i lambda)(ϱ) v_lambda^M$（对矢量）和 $bold(Q)_(i_1,i_2)^L (ϱ) = l_(i_1 lambda_1)(ϱ) l_(i_2 lambda_2)(ϱ) bold(Q)_(lambda_1,lambda_2)^M$（对二阶张量）给出，其中 $l_(i lambda)(ϱ)$ 是方向余弦矩阵，我们对重复指标求和，实验室系分量用拉丁指标，分子系分量用希腊指标。$bold(B)^L$ 和 $bold(C)^L$ 是固定在实验室系中的任意矢量。利用文献 [38] 中的式 (31) 得到

#eqn("40", $ I_(i_4 i_5) = 1/30 [ & epsilon_(lambda_1 lambda_3 lambda_4) delta_(lambda_2 lambda_5) epsilon_(i_1 i_3 i_4) delta_(i_2 i_5) + epsilon_(lambda_1 lambda_3 lambda_5) delta_(lambda_2 lambda_4) epsilon_(i_1 i_3 i_5) delta_(i_2 i_4) \ & + epsilon_(lambda_2 lambda_3 lambda_4) delta_(lambda_1 lambda_5) epsilon_(i_2 i_3 i_4) delta_(i_1 i_5) + epsilon_(lambda_2 lambda_3 lambda_5) delta_(lambda_1 lambda_4) epsilon_(i_2 i_3 i_5) delta_(i_1 i_4) ] \ & times a_(lambda_1)^M b_(lambda_2)^M c_(lambda_3)^M bold(Q)_(lambda_4,lambda_5)^M B_(i_1)^L B_(i_2)^L C_(i_3)^L $)

其中使用了 $epsilon_(i_1 i_2 i_3) B_(i_2) B_(i_3) = epsilon_(lambda_1 lambda_2 lambda_3) Q_(lambda_2 lambda_3) = 0$。第一项可改写为

#eqn("41", $ & epsilon_(lambda_1 lambda_3 lambda_4) delta_(lambda_2 lambda_5) epsilon_(i_1 i_3 i_4) delta_(i_2 i_5) a_(lambda_1)^M b_(lambda_2)^M c_(lambda_3)^M bold(Q)_(lambda_4,lambda_5)^M B_(i_1)^L B_(i_2)^L C_(i_3)^L \ &= (bold(a)^M times bold(c)^M)_(lambda_4) bold(Q)_(lambda_4,lambda_5)^M b_(lambda_5)^M (bold(B)^L times bold(C)^L)_(i_4) B_(i_5)^L \ &= [ (bold(a)^M times bold(c)^M) dot (bold(Q)^M bold(b)^M) ] (bold(B)^L times bold(C)^L)_(i_4) B_(i_5)^L. $)

对其余项作类似运算得到

#eqn("42", $ I_(i_4 i_5) &= 1/30 { [ (bold(a)^M times bold(c)^M) dot (bold(Q)^M bold(b)^M) + (bold(b)^M times bold(c)^M) dot (bold(Q)^M bold(a)^M) ] \ & quad times [ (bold(B)^L times bold(C)^L)_(i_4) B_(i_5)^L + (bold(B)^L times bold(C)^L)_(i_5) B_(i_4)^L ] }. $)

作替换 ${bold(a),bold(b),bold(c),bold(Q)} -> {bold(d)_(2,1),bold(d)_(1,0),bold(d)_(2,0),chevron.l bold(Q) chevron.r_(2,2)}$，${bold(B),bold(C)} -> {bold(E)_omega,bold(E)_(2 omega)^*}$，${i_4,i_5} -> {p,q}$，并利用式 (34) 和 (37)，即得式 (21)–(23)。

#subhead[关于 $I_(p,q)^((2 omega))$ 的积分]

假定 $bold(E)_(2 omega)$ 线偏振，我们必须处理如下形式的积分

#eqn("43", $ I_(i_3 i_4) = integral d ϱ [bold(a)^L dot bold(B)^L] [bold(a)^L dot bold(B)^L] bold(Q)_(i_3 i_4)^L = I_(i_1 i_2 i_3 i_4; lambda_1 lambda_2 lambda_3 lambda_4)^((4)) a_(lambda_1)^M a_(lambda_2)^M bold(Q)_(lambda_3,lambda_4)^M B_(i_1)^L B_(i_2)^L, $)

其中

#eqn("44", $ I_(i_1 i_2 i_3 i_4; lambda_1 lambda_2 lambda_3 lambda_4)^((4)) equiv integral d ϱ l_(i_1 lambda_1) l_(i_2 lambda_2) l_(i_3 lambda_3) l_(i_4 lambda_4), $)

并使用与上一小节相同的记号。利用文献 [38] 中的式 (19) 得

#eqn("45", $ I_(i_3 i_4) = bold(F)_(i_3 i_4)^((4)) dot bold(M)^((4)) bold(G)_(i_3 i_4)^((4)), $)

其中 $bold(F)_(i_3 i_4)^((4))$ 由下式给出

#eqn("46", $ bold(F)_(i_3 i_4)^((4)) = mat(delim: "(", delta_(i_1 i_2) delta_(i_3 i_4); delta_(i_1 i_3) delta_(i_2 i_4); delta_(i_1 i_4) delta_(i_2 i_3)) B_(i_1)^L B_(i_2)^L = mat(delim: "(", (B^L)^2 delta_(i_3 i_4); B_(i_3)^L B_(i_4)^L; B_(i_3)^L B_(i_4)^L), $)

对于 $bold(B)^L = bold(y)^L$，有 $B_i^L = delta_(i y)$，因此 $B_(i_3)^L B_(i_4)^L = delta_(i_3 y) delta_(i_4 y) = delta_(i_3 i_4) delta_(i_3 y)$，这给出 $bold(F)_(i_3 i_4)^((4)) prop delta_(i_3 i_4)$ 和 $I_(i_3 i_4) prop delta_(i_3 i_4)$。替换 ${bold(a),bold(Q),bold(B),i_3,i_4} -> {bold(d)_(2,0),chevron.l bold(Q) chevron.r_(2,2),bold(y),p,q}$ 于是给出 $I_(p,q)^((2 omega)) prop delta_(p,q)$。

#subhead[关于 $I_(p,q)^((omega))$ 的积分]

假定 $bold(E)_omega$ 线偏振，我们必须处理如下形式的积分

#eqn("47", $ I_(i_5,i_6) &= integral d ϱ [bold(a)^L dot bold(B)^L] [bold(b)^L dot bold(B)^L] [bold(a)^L dot bold(B)^L] [bold(b)^L dot bold(B)^L] bold(Q)_(i_5 i_6)^L \ &= I_(i_1 i_2 i_3 i_4 i_5 i_6; lambda_1 lambda_2 lambda_3 lambda_4 lambda_5 lambda_6)^((6)) a_(lambda_1)^M b_(lambda_2)^M a_(lambda_3)^M b_(lambda_4)^M \ & quad times bold(Q)_(lambda_5,lambda_6)^M B_(i_1)^L B_(i_2)^L B_(i_3)^L B_(i_4)^L, $)

其中

#eqn("48", $ I_(i_1 i_2 i_3 i_4 i_5 i_6; lambda_1 lambda_2 lambda_3 lambda_4 lambda_5 lambda_6)^((6)) = integral d ϱ l_(i_1 lambda_1) l_(i_2 lambda_2) l_(i_3 lambda_3) l_(i_4 lambda_4) l_(i_5 lambda_5) l_(i_6 lambda_6), $)

并使用与前面小节相同的记号。利用 [38] 中的表 II，有

#eqn("49", $ I_(i_5,i_6) = bold(F)_(i_5 i_6)^((6)) dot bold(M)^((6)) bold(G)_(i_3 i_4)^((6)), $)

其中 $(bold(F)_(i_5 i_6)^((6)))_r equiv f_r^((6)) B_(i_1)^L B_(i_2)^L B_(i_3)^L B_(i_4)^L$，$f_r^((6))$（$r = 1,2,dots,15$）在文献 [38] 的表 II 中给出。对于 $bold(B)^L = bold(x)^L$，有 $B_i^L = delta_(i x)$，因此

#eqn("50", $ (bold(F)_(i_5 i_6)^((6)))_r = cases(delta_(i_5 i_6) & r = 1 "," 4 "," 7, delta_(i_5 x) delta_(i_6 x) & "其他") $)

由于 $delta_(i_5 x) delta_(i_6 x) = delta_(i_5 i_6) delta_(i_5 x)$，于是 $bold(F)_(i_5 i_6)^((6)) prop delta_(i_5 i_6)$ 且 $I_(i_5,i_6) prop delta_(i_5 i_6)$。替换 ${bold(a),bold(b),bold(Q),bold(B),i_5,i_6} -> {bold(d)_(1,0),bold(d)_(2,1),chevron.l bold(Q) chevron.r_(2,2),bold(x),p,q}$ 于是给出 $I_(p,q)^((omega)) prop delta_(p,q)$。

== 参考文献

#refs[
  #ref(1, [E.U. Condon, Rev. Mod. Phys. 9(4), 432 (1937). https://doi.org/10.1103/RevModPhys.9.432. URL https://link.aps.org/doi/10.1103/RevModPhys.9.432])
  #ref(2, [K. Soai, T. Shibata, H. Morioka, K. Choji, Nature 378(6559), 767 (1995). https://doi.org/10.1038/378767a0. URL https://www.nature.com/articles/378767a0. Number: 6559 Publisher: Nature Publishing Group])
  #ref(3, [P. Fischer, F. Hache, Chirality 17(8), 421 (2005). https://doi.org/10.1002/chir.20179. URL https://onlinelibrary.wiley.com/doi/abs/10.1002/chir.20179])
  #ref(4, [S. Beaulieu, A. Ferré, R. Géneaux, R. Canonge, D. Descamps, B. Fabre, N. Fedorov, F. Légaré, S. Petit, T. Ruchon, V. Blanchet, Y. Mairesse, B. Pons, New J. Phys. 18(10), 102002 (2016). https://doi.org/10.1088/1367-2630/18/10/102002. URL http://stacks.iop.org/1367-2630/18/i=10/a=102002])
  #ref(5, [K. Banerjee-Ghosh, O.B. Dor, F. Tassinari, E. Capua, S. Yochelis, A. Capua, S.H. Yang, S.S.P. Parkin, S. Sarkar, L. Kronik, L.T. Baczewski, R. Naaman, Y. Paltiel, Science 360(6395), 1331 (2018). https://doi.org/10.1126/science.aar4265. URL https://science.sciencemag.org/content/360/6395/1331. Publisher: American Association for the Advancement of Science Section: Report])
  #ref(6, [D.S. Sanchez, I. Belopolski, T.A. Cochran, X. Xu, J.X. Yin, G. Chang, W. Xie, K. Manna, V. Süß, C.Y. Huang, N. Alidoust, D. Multer, S.S. Zhang, N. Shumiya, X. Wang, G.Q. Wang, T.R. Chang, C. Felser, S.Y. Xu, S. Jia, H. Lin, M.Z. Hasan, Nature 567(7749), 500 (2019). https://doi.org/10.1038/s41586-019-1037-2. URL https://www.nature.com/articles/s41586-019-1037-2])
  #ref(7, [S. Mason, Chemical Society Reviews 17, 347 (1988). https://doi.org/10.1039/CS9881700347. URL https://pubs.rsc.org/en/content/articlelanding/1988/cs/cs9881700347])
  #ref(8, [D.G. Blackmond, Proc. Nat. Acad. Sci. 101(16), 5732 (2004). https://doi.org/10.1073/pnas.0308363101. URL https://www.pnas.org/content/101/16/5732])
  #ref(9, [G.Q. Lin, Q.D. You, J.F. Cheng, Chiral Drugs: Chemistry and Biological Action (Wiley, Hoboken, NJ, 2011)])
  #ref(10, [N. Berova, P.L. Polavarapu, K. Nakanishi, R.W. Woody, Comprehensive Chiroptical Spectroscopy, vol. 1 (Wiley, Hoboken, NJ, 2012)])
  #ref(11, [B. Ritchie, Phys. Rev. A 13(4), 1411 (1976). URL http://journals.aps.org/pra/abstract/10.1103/PhysRevA.13.1411])
  #ref(12, [N. Böwering, T. Lischke, B. Schmidtke, N. Müller, T. Khalil, U. Heinzmann, Phys. Rev. Lett. 86(7), 1187 (2001). https://doi.org/10.1103/PhysRevLett.86.1187. URL http://link.aps.org/doi/10.1103/PhysRevLett.86.1187])
  #ref(13, [I. Powis, in Advances in Chemical Physics (Wiley, New York, 2008), pp. 267–329. URL http://onlinelibrary.wiley.com/doi/10.1002/9780470259474.ch5/summary])
  #ref(14, [A.F. Ordonez, O. Smirnova, Phys. Rev. A 98(6), 063428 (2018). https://doi.org/10.1103/PhysRevA.98.063428. URL https://link.aps.org/doi/10.1103/PhysRevA.98.063428])
  #ref(15, [A.F. Ordonez, O. Smirnova, Phys. Rev. A 99(4), 043416 (2019). https://doi.org/10.1103/PhysRevA.99.043416. URL https://link.aps.org/doi/10.1103/PhysRevA.99.043416])
  #ref(16, [A.F. Ordonez, O. Smirnova, Phys. Rev. A 99(4), 043417 (2019). https://doi.org/10.1103/PhysRevA.99.043417. URL https://link.aps.org/doi/10.1103/PhysRevA.99.043417])
  #ref(17, [L.D. Barron, J. Am. Chem. Soc. 101(1), 269 (1979). https://doi.org/10.1021/ja00495a071. URL http://dx.doi.org/10.1021/ja00495a071])
  #ref(18, [J.A. Giordmaine, Phys. Rev. 138(6A), A1599 (1965). https://doi.org/10.1103/PhysRev.138.A1599. URL https://link.aps.org/doi/10.1103/PhysRev.138.A1599])
  #ref(19, [P.M. Rentzepis, J.A. Giordmaine, K.W. Wecht, Phys. Rev. Lett. 16(18), 792 (1966). https://doi.org/10.1103/PhysRevLett.16.792. URL https://link.aps.org/doi/10.1103/PhysRevLett.16.792])
  #ref(20, [D. Patterson, M. Schnell, J.M. Doyle, Nature 497(7450), 475 (2013). https://doi.org/10.1038/nature12150. URL http://www.nature.com/nature/journal/v497/n7450/full/nature12150.html])
  #ref(21, [D. Patterson, J.M. Doyle, Phys. Rev. Lett. 111(2), 023008 (2013). https://doi.org/10.1103/PhysRevLett.111.023008. URL http://link.aps.org/doi/10.1103/PhysRevLett.111.023008])
  #ref(22, [A. Yachmenev, S.N. Yurchenko, Phys. Rev. Lett. 117(3), 033001 (2016). https://doi.org/10.1103/PhysRevLett.117.033001. URL https://link.aps.org/doi/10.1103/PhysRevLett.117.033001])
  #ref(23, [S. Beaulieu, A. Comby, D. Descamps, B. Fabre, G.A. Garcia, R. Géneaux, A.G. Harvey, F. Légaré, Z. Mašín, L. Nahon, A.F. Ordonez, S. Petit, B. Pons, Y. Mairesse, O. Smirnova, V. Blanchet, Nat. Phys. 14(5), 484 (2018). https://doi.org/10.1038/s41567-017-0038-z. URL https://www.nature.com/articles/s41567-017-0038-z])
  #ref(24, [N.I. Koroteev, J. Experim. Theor. Phys. 79(5), 681 (1994). URL http://jetp.ac.ru/cgi-bin/e/index/e/79/5/p681?a=list])
  #ref(25, [S. Woźniak, G. Wagnière, Opt. Commun. 114(1), 131 (1995). https://doi.org/10.1016/0030-4018(94)00498-J. URL http://www.sciencedirect.com/science/article/pii/003040189400498J])
  #ref(26, [R. Zawodny, S. Woźniak, G. Wagnière, Opt. Commun. 130(1), 163 (1996). https://doi.org/10.1016/0030-4018(96)00224-6. URL http://www.sciencedirect.com/science/article/pii/0030401896002246])
  #ref(27, [B.S. Wozniak, Mol. Phys. 90(6), 917 (1997). https://doi.org/10.1080/002689797171913. URL https://www.tandfonline.com/doi/abs/10.1080/002689797171913. Publisher: Taylor & Francis])
  #ref(28, [P. Fischer, A.C. Albrecht, Laser Phys. 12(8), 1177 (2002)])
  #ref(29, [E. Gershnabel, I.S. Averbukh, Phys. Rev. Lett. 120(8), 083204 (2018). https://doi.org/10.1103/PhysRevLett.120.083204. URL https://link.aps.org/doi/10.1103/PhysRevLett.120.083204])
  #ref(30, [I. Tutunnikov, E. Gershnabel, S. Gold, I.S. Averbukh, J. Phys. Chem. Lett. 9(5), 1105 (2018). https://doi.org/10.1021/acs.jpclett.7b03416. URL https://doi.org/10.1021/acs.jpclett.7b03416])
  #ref(31, [I. Tutunnikov, J. Floß, E. Gershnabel, P. Brumer, I.S. Averbukh, Phys. Rev. A 100(4), 043406 (2019). https://doi.org/10.1103/PhysRevA.100.043406. URL https://link.aps.org/doi/10.1103/PhysRevA.100.043406])
  #ref(32, [A.A. Milner, J.A.M. Fordyce, I. MacPhail-Bartley, W. Wasserman, V. Milner, I. Tutunnikov, I.S. Averbukh, Phys. Rev. Lett. 122(22), 223201 (2019). https://doi.org/10.1103/PhysRevLett.122.223201. URL https://link.aps.org/doi/10.1103/PhysRevLett.122.223201])
  #ref(33, [P.V. Demekhin, A.N. Artemyev, A. Kastner, T. Baumert, Phys. Rev. Lett. 121(25), 253201 (2018). https://doi.org/10.1103/PhysRevLett.121.253201. URL https://link.aps.org/doi/10.1103/PhysRevLett.121.253201])
  #ref(34, [P.V. Demekhin, Phys. Rev. A 99(6), 063406 (2019). https://doi.org/10.1103/PhysRevA.99.063406. URL https://link.aps.org/doi/10.1103/PhysRevA.99.063406])
  #ref(35, [S. Rozen, A. Comby, E. Bloch, S. Beauvarlet, D. Descamps, B. Fabre, S. Petit, V. Blanchet, B. Pons, N. Dudovich, Y. Mairesse, Phys. Rev. X 9(3), 031004 (2019). https://doi.org/10.1103/PhysRevX.9.031004. URL https://link.aps.org/doi/10.1103/PhysRevX.9.031004])
  #ref(36, [A.F. Ordonez, O. Smirnova, \[physics\] (2020). URL http://arxiv.org/abs/2009.03660])
  #ref(37, [A.F. Ordonez, O. Smirnova, \[physics\] (2020). URL http://arxiv.org/abs/2009.03655])
  #ref(38, [D.L. Andrews, T. Thirunamachandran, J. Chem. Phys. 67(11), 5026 (1977). https://doi.org/10.1063/1.434725. URL http://aip.scitation.org/doi/citedby/10.1063/1.434725])
  #ref(39, [D.J. Cook, R.M. Hochstrasser, Opt. Lett. 25(16), 1210 (2000). https://doi.org/10.1364/OL.25.001210. URL https://www.osapublishing.org/ol/abstract.cfm?uri=ol-25-16-1210])
  #ref(40, [R.R. Freeman, P.H. Bucksbaum, H. Milchberg, S. Darack, D. Schumacher, M.E. Geusic, Phys. Rev. Lett. 59(10), 1092 (1987). https://doi.org/10.1103/PhysRevLett.59.1092. URL https://link.aps.org/doi/10.1103/PhysRevLett.59.1092])
]
