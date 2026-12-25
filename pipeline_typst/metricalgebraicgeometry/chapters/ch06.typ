// 第 6 章 曲率
#import "../style.typ": *
#import "../figures.typ": *

= 曲率

曲率概念是微分几何及其众多应用的核心。本章旨在对曲率作初步介绍，主要论点是探讨曲率如何与代数几何联系起来。我们从平面曲线出发，然后转向更一般的实代数簇。第三节讨论如何计算簇的管状邻域体积这一基本问题。

== 平面曲线

考虑光滑代数曲线 $C subset RR^2$。它以隐式表示给出，即两个实变量中次数 $d >= 1$ 的不可约多项式的零点集：

#dmath[$ f(x_1, x_2) in RR[x_1, x_2]. $]

我们关心曲线 $C$ 在其上一点 $x = (x_1, x_2)$ 处的曲率。几何上，曲率定义为沿曲线 $C$ 行进的单位法向量在 $x$ 处的变化率。确切地说，首先定义

#eqn("6.1")[$ N(x) := 1/(norm(nabla f(x))) nabla f(x), $]

其中列向量 $nabla f(x) = (partial f \/ partial x_1, partial f \/ partial x_2)^top$ 是多项式 $f$ 的梯度。对所有 $x in C$，$N(x)$ 的公式给出 $C$ 在 $x$ 处的一个法向量。称 $N(x)$ 为*单位法向量场*。类似地，单位切向量场由行向量

#eqn("6.2")[$ T(x) := (N(x)_2, -N(x)_1) $]

给出。

$C$ 在 $x$ 处的曲率定义为单位法向量场 $N(x)$ 沿切方向导数的（有向）大小。因此，曲率是下述标量：

#eqn("6.3")[$ c(x) := ⟨T(x), T(x)_1 · (partial N)/(partial x_1)(x) + T(x)_2 · (partial N)/(partial x_2)(x)⟩. $]

它度量 $N(x)$ 沿 $C$ 行进时的变化率。由于单位法向量场在曲线上的导数总是指向切方向，(6.3) 中曲率 $c(x)$ 的定义等价于恒等式：

#dmath[$ T(x)_1 · (partial N)/(partial x_1)(x) + T(x)_2 · (partial N)/(partial x_2)(x) = c(x) · T(x). $]

#fig("6.1", [左图显示椭圆的单位法向量场，右图显示沿椭圆行进时单位法向量场如何变化。右图中切向量的长度表示椭圆在各点处的曲率。], image("../figures/fig-6-1.svg", width: 90%))

#ex("6.1")[
  考虑由 $f(x) = x_1^2 + 4 x_2^2 - 1$ 定义的椭圆。图 6.1 的左图用绿色显示该椭圆，用黄色显示其单位法向量场 $N(x)$。右图通过 $c(x) · T(x)$ 显示曲率。右图中附在点 $x$ 上的黄色向量的长度给出 $x$ 处的曲率。在顶部和底部，椭圆相当平坦，法向量变化不大，因此曲率较小。在两侧，法向量变化更快，因此曲率较大。 ⋄
]

有向曲率的倒数记作 $r(x) := c(x)^(-1)$，称为（有向）*曲率半径*。事实上，曲线 $C$ 包含半径为 $abs(r(x))$、圆心为 $x - r(x) · N(x)$ 的圆的一个无穷小弧。这是在 $x$ 处最佳逼近 $C$ 的圆。该圆的圆心称为曲线 $C$ 在点 $x$ 处的*焦点*或*曲率中心*。公式中负号的原因是指向焦点的法向量朝与 $T(x)$ 相反的方向变化；见图 6.2。现在联系到我们的历史讨论。

#prop("6.2")[
  平面曲线 $C$ 的所有曲率中心所成集合的 Zariski 闭包，就是 1.3 节定义的 $C$ 的*渐屈线*。
]

#proof[
  考虑 $C$ 的局部参数化 $gamma(t)$，满足 $gamma(0) = x$ 且 $dot(gamma)(0) = T(x)$。令 $E$ 表示由 $C$ 的曲率中心描出的曲线。则由 $epsilon(t) := gamma(t) - r(gamma(t)) · N(gamma(t))$ 定义的曲线给出 $E$ 的局部参数化。该参数化在 $t = 0$ 处的导数等于

  #dmath[$ dot(epsilon)(0) = T(x) - ⟨nabla r(x), T(x)⟩ · N(x) - r(x) · (T(x)_1 · (partial N)/(partial x_1)(x) + T(x)_2 · (partial N)/(partial x_2)(x)). $]

  由于 $T(x)_1 · (partial N)/(partial x_1)(x) + T(x)_2 · (partial N)/(partial x_2)(x) = c(x) · T(x) = r(x)^(-1) · T(x)$，我们得到

  #eqn("6.4")[$ dot(epsilon)(0) = -⟨nabla r(x), T(x)⟩ · N(x). $]

  因此 $E$ 在 $epsilon(0) = x - r(x) · N(x)$ 处的切线就是 $C$ 在 $x$ 处的法线。曲线 $E$ 是法线族的包络。换言之，曲线 $E$ 是 $C$ 的渐屈线。 
]

#fig("6.2", [绿色曲线包含虚线圆的一个无穷小弧。该圆的灰色圆心是绿色曲线的一个焦点。指向焦点的红色法向量 $N(x)$ 变为一个朝与 $T(x)$ 相反方向略微倾斜的法向量。因此 $dot(N)(x) := T(x)_1 (partial N)/(partial x_1)(x) + T(x)_2 (partial N)/(partial x_2)(x)$ 是 $T(x)$ 的负倍数。], fig-6-2())

上述证明表明，曲率 $abs(c(x))$ 的绝对值是 $x$ 到其渐屈线上对应点的距离的倒数。事实上，后一点为 $x - r(x) · N(x)$，故它到 $x$ 的距离为 $abs(r(x)) = abs(c(x))^(-1)$。在本节余下部分，我们研究两类点：拐点与曲率临界点。这些点在 $C$ 上表现出特殊的曲率。拐点是 $C$ 局部平坦的点，曲率临界点是曲率取局部极值的点。

#defn("6.3")[
  设 $x in C$。若曲率为零，即 $c(x) = 0$，则称 $x$ 为*拐点*。若 $x$ 是函数 $C -> RR$、$x |-> c(x)$ 的临界点，则称 $x$ 为*曲率临界点*。
]

#ex("6.4")[
  考虑 Trott 曲线 $f(x) = 144(x^4 + y^4) - 225(x^2 + y^2) + 350 x^2 y^2 + 81$，如我们在图 2.1 中所做。它的次数为 $d = 4$。图 6.3 显示该曲线及其按定义 6.3 标出的点。首先用数值软件 HomotopyContinuation.jl [31] 计算拐点。这基于引理 6.7 中的表述。

  #raw(block: true, lang: "julia", "using HomotopyContinuation, LinearAlgebra
@var x y z; v = [x; y; z];
F = 144*(x^4 + y^4) - 225*(x^2 + y^2) + 350*x^2*y^2 + 81*z^4;
dF = differentiate(F, v);
H0 = differentiate(dF, v);
f = subs(F, z=>1);
h = subs(-det(H0), z=>1);
inflection_points = solve([f; h])")

  由定理 6.8，一般 $d$ 次曲线有 $3d(d-2) = 24$ 个复拐点。Felix Klein [107] 证明至多有 $d(d-2) = 8$ 个实拐点。事实上，对 Trott 曲线，我们找到 8 个实拐点。它们是图 6.3 中的黄色点。

  接下来，用引理 6.10 中的方程计算曲率临界点。

  #raw(block: true, lang: "julia", "f1, f2 = dF[1:2]
f11, f12, f12, f22 = H0[1:2,1:2];
hx, hy = differentiate(h,[x; y]);
g = f1 * f2 * (f11-f22) + f12 * (f2^2- f1^2);
c = subs(f2 * hy - f1 * hx - 3 * h * g, z=>1);
crit_curv = solve([f; c])")

  由定理 6.11，有 $2d(3d-5) = 56$ 个复曲率临界点。我们发现其中 24 个为实点；在这 24 个点中，有 8 个接近（但不等于）8 个拐点，这就是图中看不见它们的原因。其余 16 个曲率临界点在图 6.3 中用红色显示。由命题 6.5，曲率临界点对应于渐屈线上的尖点；图 6.4 显示了这一点。 ⋄
]

#fig("6.3", [Trott 曲线 (2.7) 及其拐点（黄色）与曲率临界点（红色）。], image("../figures/fig-6-3.svg", width: 48%))

#fig("6.4", [图中用蓝色显示 Trott 曲线 (2.7)，用红色显示其渐屈线。渐屈线上的尖点对应于图 6.3 中的红色曲率临界点。Trott 曲线有 24 个实曲率临界点。其中 8 个的曲率半径超出此图边界，因此我们只看到 16 个尖点。感谢 Emil Horobet 与 Pierpaola Santarsiero 帮助计算渐屈线的方程。], image("../figures/fig-6-4.svg", width: 86%))

#prop("6.5")[
  设 $C subset RR^2$ 是光滑代数曲线，$E subset RR^2$ 是其渐屈线。对任意点 $x in C$，设 $r(x)$ 为曲率半径，$Gamma (x) := x - r(x) · N(x) in E$ 为渐屈线上对应的点。则

  (a) $x$ 是拐点当且仅当 $Gamma (x)$ 是无穷远点；

  (b) $x$ 是曲率临界点当且仅当 $E$ 在 $Gamma (x)$ 处有尖点。
]

#proof[
  回忆 $c(x) = r(x)^(-1)$。点 $Gamma (x)$ 位于无穷远当且仅当 $c(x) = 0$，这意味着 $x$ 是拐点。这证明了第一项。对第二项，考虑 $C$ 的局部参数化 $gamma(t)$，满足 $gamma(0) = x$ 与 $dot(gamma)(0) = T(x)$。如命题 6.2 的证明，函数 $epsilon(t) := Gamma (gamma(t))$ 给出渐屈线 $E$ 的局部参数化。渐屈线在 $Gamma (x) = epsilon(0)$ 处有尖点，当且仅当 $dot(epsilon)(0) = 0$。由 (6.4)，后者等价于 $⟨nabla r(x), T(x)⟩ = 0$，其中 $T(x)$ 是单位切向量场 (6.2)。由于 $nabla c(x) = -nabla r(x) \/ r(x)^2$，该恒等式恰在曲率 $c(x)$ 于 $x$ 处临界时成立。 
]

现在目标是计算由一般 $d$ 次多项式 $f$ 给出的曲线的复拐点与曲率临界点数目。为此，先要更好理解曲率 $c(x)$。下面用 $f_i := partial f \/ partial x_i$ 与 $f_(i,j) := (partial^2 f)/(partial x_i partial x_j)$ 记偏导数。于是 Hessian 矩阵为

#dmath[$ H := mat(f_(1,1), f_(1,2); f_(1,2), f_(2,2)). $]

#lem("6.6")[
  $C$ 在 $x$ 处的曲率等于

  #dmath[$ c(x) = 1/(norm(nabla f(x))) · T(x) H(x) T(x)^top. $]
]

#proof[
  对 (6.1) 应用乘积法则，对某个标量函数 $a(x)$ 得到

  #dmath[$ T(x)_1 · (partial N)/(partial x_1)(x) + T(x)_2 · (partial N)/(partial x_2)(x) = norm(nabla f(x))^(-1) · H(x) T(x)^top + a(x) · nabla f(x). $]

  由于 $⟨T(x), nabla f(x)⟩ = 0$，式 (6.3) 给出断言。 
]

我们可以把引理 6.6 的公式更显式地写成

#eqn("6.5")[$ c(x) = (f_(1,1) · f_2^2 - 2 f_(1,2) · f_1 · f_2 + f_(2,2) · f_1^2)/(f_1^2 + f_2^2)^(3\/2)(x). $]

这个公式吸引代数几何学家，因为它用多项式 $f(x)$ 写出曲率。为使它更具吸引力，现在把 $C$ 嵌入复射影平面。对 $f$ 的齐次化，写作

#dmath[$ F(x_0, x_1, x_2) := x_0^d f(x_1/x_0, x_2/x_0). $]

三元型 $F$ 的 Hessian 是 $3 times 3$ 矩阵

#eqn("6.6")[$ H_0 = mat(F_(0,0), F_(0,1), F_(0,2); F_(0,1), F_(1,1), F_(1,2); F_(0,2), F_(1,2), F_(2,2)). $]

但现在通过令 $x_0 = 1$，把元素 $F_(i,j)$ 视为两个变量 $x = (x_1, x_2)$ 的非齐次多项式。我们可以用 $F$ 重写 $C$ 的曲率。下一引理可追溯到 Salmon [156]。

#lem("6.7")[
  $d$ 次曲线 $C$ 在点 $x$ 处的曲率等于

  #dmath[$ c(x) = (-det H_0)/((d-1)^2 · (f_1^2 + f_2^2)^(3\/2))(x). $]
]

#proof[
  把 (6.5) 中的多项式齐次化，得到 $c = P/Q$，其中

  #dmath[$ P = F_(1,1) · F_2^2 - 2 F_(1,2) · F_1 · F_2 + F_(2,2) · F_1^2 quad "且" quad Q = (F_1^2 + F_2^2)^(3\/2). $]

  由齐次多项式的 Euler 公式，有

  #eqn("6.7")[$ (d-1) · F_j = x_0 F_(0,j) + x_1 F_(1,j) + x_2 F_(2,j), quad 0 <= j <= 2. $]

  把它代入 $P$ 得到下述方程：

  #dmath[$
    (d-1)^2 · P &= (F_(1,1) F_(2,2) - F_(1,2)^2) · (x_1^2 F_(1,1) + x_2^2 F_(2,2) \
    &quad + 2(x_0 x_1 F_(0,1) + x_0 x_2 F_(0,2) + x_1 x_2 F_(1,2))) \
    &quad + x_0^2 (F_(0,1)^2 F_(2,2) - 2 F_(1,2) F_(0,1) F_(0,2) + F_(1,1) F_(0,2)^2).
  $]

  注意方程 $0 = d F = x_0 F_0 + x_1 F_1 + x_2 F_2$ 在曲线 $C$ 上成立。把 (6.7) 代入该方程，得到 $x_1^2 F_(1,1) + x_2^2 F_(2,2) + 2(x_0 x_1 F_(0,1) + x_0 x_2 F_(0,2) + x_1 x_2 F_(1,2)) = -x_0^2 F_(0,0)$。该恒等式在曲线 $C$ 上成立。由此得出

  #dmath[$ P = x_0^2/(d-1)^2 · (-(F_(1,1) F_(2,2) - F_(1,2)^2) F_(0,0) + F_(0,1)^2 F_(2,2) - 2 F_(1,2) F_(0,1) F_(0,2) + F_(1,1) F_(0,2)^2). $]

  后者为 $-x_0^2 · det H_0 \/ (d-1)^2$。令 $x_0 = 1$ 即完成证明。 
]

现在可以计算平面曲线的拐点数。这归功于 Felix Klein [107]。

#thm("6.8")[
  一般 $d$ 次曲线 $C$ 的复拐点数为 $3d(d-2)$。
]

Klein 还证明实拐点数至多为 $d(d-2)$。因此实界是复数计数的三分之一。这里给出定理 6.8 的一个简短证明。

#proof[
  由引理 6.7，$C$ 上的拐点由方程 $f = det H_0 = 0$ 定义。这是两个变量 $x = (x_1, x_2)$ 中两个多项式方程的方程组。$f$ 的次数为 $d$，$det H_0$ 的次数为 $3(d-2)$。Bézout 定理蕴涵拐点数至多为 $3d(d-2)$。为证明拐点数也至少为 $3d(d-2)$，使用参数延拓定理（定理 3.18），并证明存在具有此拐点数的 $d$ 次曲线。

  考虑一元多项式 $mat(g(x_1)) in RR[x_1]$，次数为 $d$，并令 $G(x_0, x_1)$ 为其齐次化。记 $M := mat(G_(0,0), G_(0,1); G_(0,1), G_(1,1))$ 为二元型 $G(x_0, x_1)$ 的 Hessian。我们假设：(1) $g$ 有 $d$ 个正则零点；(2) $det M = 0$ 只有正则零点；(3) $G = det M = 0$ 在 $PP^1$ 中无解。这三条都是 Zariski 开条件，所以几乎所有多项式 $g$ 都满足该假设。定义

  #dmath[$ f(x_1, x_2) := x_2^d - g(x_1). $]

  平面曲线 $f$ 的 Hessian (6.6) 满足 $det H_0 = d(d-1) · x_2^(d-2) · det M$。因此，$det H_0 = 0$ 当且仅当要么 $x_2 = 0$，要么 $x_1$ 是 $det M$ 的 $2(d-2)$ 个零点之一。这意味着 $x$ 是拐点，如果要么 $x = (x_1, 0)$ 且 $x_1$ 是 $g$ 的零点，要么 $x = (x_1, x_2)$，其中 $x_1$ 是 $det M$ 的零点且 $x_2^d = g(x_1)$。

  在第一种情形下，我们找到 $d$ 个拐点，每个的重数为 $d-2$。在第二种情形下，由于 $g(x_1) != 0$，我们找到 $2d(d-2)$ 个重数为一的正则拐点。现在，若对 $f$ 作微小扰动，则 $d$ 个重数为 $d-2$ 的点将分裂成 $d(d-2)$ 个拐点，而另外 $2d(d-2)$ 个拐点仍保持不同。总计给出 $3d(d-2)$ 个拐点。 
]

#cor("6.9")[
  对一般 $d$ 次平面曲线 $C$，其渐屈线的次数为 $3d(d-1)$。
]

#proof[
  通过把渐屈线与无穷远直线相交来计算次数。为此，考虑曲线 $C$ 在复射影平面 $PP_CC^2$ 中的 Zariski 闭包 $overline(C)$。由命题 6.2，渐屈线是映射 $Gamma : overline(C) -> PP_CC^2$、$x |-> x - r(x) · N(x)$ 的像。渐屈线上一点 $Gamma (x)$ 位于无穷远有两种原因：要么 $x in overline(C)$ 位于无穷远，要么 $x$ 是有限点且由命题 6.5 是曲线 $C$ 的复拐点。由于 $C$ 是一般 $d$ 次曲线，由定理 6.8，第一种有 $d$ 个点 $x$，第二种有 $3d(d-2)$ 个点 $x$。对每个位于无穷远的 $d$ 个点 $x in overline(C)$，Salmon [156, §119] 证明 $Gamma (x)$ 是尖点，其切线为无穷远直线。因此，把渐屈线与无穷远直线相交时，有 $d$ 个尖点（每个重数为三），再加上对应于 $C$ 的复拐点的 $3d(d-2)$ 个点。总之，渐屈线的次数为 $3d + 3d(d-2) = 3d(d-1)$。 
]

现在求曲率临界点的多项式方程。

#lem("6.10")[
  曲线 $C = { f(x) = 0 }$ 上的曲率临界点由下述方程定义：

  #dmath[$ (f_1^2 + f_2^2) · (f_2 · (partial det H_0)/(partial x_1) - f_1 · (partial det H_0)/(partial x_2)) - 3 det H_0 · g = 0, $]

  其中 $g := f_1 f_2 · (f_(1,1) - f_(2,2)) + f_(1,2)(f_2^2 - f_1^2)$。
]

#proof[
  $C$ 上的曲率临界点由方程

  #dmath[$ f(x) = f_2 (x) · (partial c(x))/(partial x_1) - f_1 (x) · (partial c(x))/(partial x_2) = 0 $]

  定义。由引理 6.7 与乘积法则，有

  #dmath[$ -(d-1)^2 (f_1^2 + f_2^2)^(5\/2) · (partial c(x))/(partial x_i) = (partial det H_0)/(partial x_i) · (f_1^2 + f_2^2) - 3 det H_0 · (f_1 · f_(1,i) + f_2 · f_(2,i)). $]

  这蕴涵上述多项式方程。 
]

#thm("6.11")[
  一般 $d$ 次平面曲线 $C$ 在复数域 $CC$ 上有 $2d(3d-5)$ 个曲率临界点。
]

#proof[
  回忆由命题 6.5，曲率临界点对应于渐屈线的有限尖点。Piene、Riener 与 Shapiro 在 [146, 命题 3.3] 中证明：在复射影平面中计数，一般 $d$ 次平面曲线 $C$ 的渐屈线上的尖点数为 $6d^2 - 9d$。如上面推论 6.9 的证明所述，Salmon [156, §119] 证明这些尖点中有 $d$ 个位于无穷远。因此，曲线 $C$ 有 $6d^2 - 9d - d = 2d(3d-5)$ 个复曲率临界点。 
]

== 代数簇

现在转向 $RR^n$ 中任意维数的光滑代数簇，目标是研究它们的曲率。这将引出第二基本形式与 Weingarten 映射的概念。这些是 Riemann 几何中的基本概念。标准教材通常在更一般的语境中呈现这些概念；例如见 [58, 120, 140]。本节的主要目标是用定义簇的多项式方程表述第二基本形式与 Weingarten 映射。

设 $X subset RR^n$ 是维数为 $m$ 的光滑代数簇。如平面曲线情形，考虑 $X$ 的单位法向量场 $N(x)$，并沿切向量场 $T(x)$ 对它求导。与平面曲线情形的主要区别是，通常有许多切方向和许多法方向。事实上，每种法方向与切方向的选择都定义一个曲率。类似于 (6.3)，我们定义 $X$ 在点 $x$ 处沿切方向 $T(x)$ 与法方向 $N(x)$ 的曲率为 $⟨T(x), T(x)_1 · (partial N)/(partial x_1)(x) + ··· + T(x)_n · (partial N)/(partial x_n)(x)⟩$。我们将看到，如平面曲线那样，这只依赖于固定点 $x$ 处 $T(x)$ 与 $N(x)$ 的值，而不依赖于这些场在 $x$ 附近的局部行为。

现在具体展开。假设 $X$ 的 Zariski 闭包不可约，其理想

#dmath[$ I(X) = ⟨f_1, ..., f_k⟩ $]

是素的。记多项式 $f_i$ 的梯度为 $nabla f_i$，其 Hessian 为 $H_i$（$i = 1, ..., k$）。$f_1, ..., f_k$ 在 $x$ 处的 Jacobian（的转置）记为

#dmath[$ J(x) := mat(nabla f_1, ..., nabla f_k) in RR^(n times k). $]

$X$ 上的光滑单位法向量场由

#eqn("6.8")[$ N(x) = (J(x) w(x))/(norm(J(x) w(x))) = 1/(norm(J(x) w(x))) sum_(i=1)^k w_i (x) · nabla f_i (x) $]

给出，其中 $w : X -> RR^k$ 是光滑函数，且对所有 $x$ 有 $w(x) in.not ker J(x)$。对 (6.8) 求导，对某个矩阵值函数 $R(x)$ 得到下述方程：

#dmath[$ d/(d x) N(x) = 1/(norm(J(x) w(x))) sum_(i=1)^k w_i (x) · H_i (x) + J(x) R(x). $]

现在固定点 $x in X$。记切向量为 $t := T(x) in T_x X$，法向量为 $v := J(x) w(x) in N_x X$。由于 $t^top J(x) = 0$，这蕴涵

#dmath[$ ⟨t, t_1 · (partial N)/(partial x_1) + ··· + t_n · (partial N)/(partial x_n)⟩ = 1/(norm(v)) · t^top (sum_(i=1)^k w_i H_i) t. $]

右端只依赖于 $T$ 与 $N$ 在 $x$ 处的值。

#defn("6.12")[
  实代数簇 $X$ 在光滑点 $x$ 处沿切方向 $t in T_x X$ 与法方向 $v in N_x X$ 的*曲率*是标量

  #dmath[$ c(x, t, v) := 1/(norm(v)) t^top (sum_(i=1)^k w_i · H_i) t, $]

  其中 $v = sum_(i=1)^k w_i nabla f_i in N_x X$。公式中使用上述记号。
]

#rem("6.13")[
  若 $X$ 的余维大于 $k$，则 $w_i$ 不唯一。但 $c(x, t, v)$ 的公式仍良定义。事实上，若 $sum_(i=1)^k w_i · nabla f_i = 0$，则 $t^top (sum_(i=1)^k w_i · H_i) t = 0$。
]

事实上，对 $x in X$ 与固定法向量 $v in N_x X$，曲率 $c(x, t, v)$ 是 $T_x X$ 上的二次型。该二次型称为 $X$ 在 $x$ 处沿 $v$ 的*第二基本形式*。通常记作

#eqn("6.9")[$ op("II")_v (t) := c(x, t, v). $]

与该二次型关联的线性映射是 *Weingarten 映射*。记它为

#eqn("6.10")[$ L_v : T_x X -> T_x X, quad L_v (t) = P_x (sum_(i=1)^k w_i · H_i · t), quad "其中" v = sum_(i=1)^k w_i nabla f_i, $]

其中 $P_x : RR^n -> T_x X$ 是到 $X$ 在 $x$ 处切空间的正交投影。由于 $L_v$ 是由实对称矩阵给出的自伴算子，其特征值全为实数。若 $norm(v) = 1$，则 $L_v$ 的特征值称为 $X$ 在 $x$ 处沿法方向 $v$ 的*主曲率*。主曲率之积称为 *Gauss 曲率*；主曲率的算术平均称为*平均曲率*。

由于主曲率是二次型 $op("II")_v (t)$ 的临界点，最大曲率

#eqn("6.11")[$ C(X) := max_(x in X, t in T_x X, v in N_x X) c(x, t, v) = max_(x in X, v in N_x X) max_(t in T_x X) c(x, t, v) $]

是在变动 $(x, v)$ 时所有主曲率的最大值。

#ex("6.14", title: [超曲面])[
  若 $X$ 由一个多项式 $f(x)$ 定义，则只有一个法方向（差一个符号）。此时定义 6.12 中的公式可写为

  #dmath[$ c(x, t) := 1/(norm(nabla f(x))) t^top H t, $]

  其中 $H$ 是 $f$ 的 Hessian。这推广了引理 6.6 中的公式。 ⋄
]

现在关注 $RR^3$ 中的曲面。设 $S subset RR^3$ 是光滑代数曲面，$x in S$。当 $S$ 在 $x$ 处的两个主曲率相等时，称 $x$ 为曲面 $S$ 的*脐点*（umbilic）。等价地，$S$ 在 $x$ 处的最佳二阶逼近是一个 2-球面。脐点可以表述为多项式方程组的零点，其复零点称为曲面 $S$ 的*复脐点*。Salmon [157] 计算了一般曲面的复脐点数。

#thm("6.15")[
  $RR^3$ 中一般 $d$ 次曲面有 $10d^3 - 28d^2 + 22d$ 个复脐点。
]

对 $d = 2$ 的二次曲面，我们有关于实脐点与曲率临界点数的结果。注意旋转和平移不影响曲率，并且在旋转与平移后，$RR^3$ 中每个二次曲面具有形式

#dmath[$ S = { a_1 x_1^2 + a_2 x_2^2 + a_3 x_3^2 = 1 }. $]

由定理 6.15，曲面 $S$ 有 12 个复脐点。下一定理在 [29] 中证明。我们假设 $a_1 a_2 a_3 (a_1 - a_2)(a_1 - a_3)(a_2 - a_3) != 0$。

#thm("6.16")[
  二次曲面 $S$ 的实脐点数等于

  - 若 $S$ 是椭球面（$a_1, a_2, a_3$ 为正）或双叶双曲面（一个 $a_i$ 为正、两个为负），则为 4；
  - 若 $S$ 是单叶双曲面（两个 $a_i$ 为正、一个为负），则为 0。
]

与平面曲线情形类似，若曲面 $S$ 上点 $x$ 处两个主曲率之一取临界值，则称 $x$ 为*曲率临界点*。第一个观察是脐点总是曲率临界点。这在 [29] 中证明。下述来自 [29] 的结果涵盖二次曲面情形。

#thm("6.17")[
  一般二次曲面 $S subset RR^3$ 有 18 个复曲率临界点。实曲率临界点数等于

  - 若 $S$ 是椭球面（$a_1, a_2, a_3$ 为正），则为 10；
  - 若 $S$ 是单叶双曲面（两个 $a_i$ 为正、一个为负），则为 4；
  - 若 $S$ 是双叶双曲面（一个 $a_i$ 为正、两个为负），则为 6。
]

#fig("6.5", [图示定理 6.16 与 6.17。左图显示一个椭球面，具有 4 个红色脐点与 6 个绿色曲率临界点。脐点也是曲率临界点，所以总共有 10 个。中图类似地显示一个单叶双曲面，具有 4 个绿色曲率临界点；右图显示一个双叶双曲面，具有 4 个红色脐点与 2 个绿色曲率临界点（所以总共有 6 个曲率临界点）。], image("../figures/fig-6-5.svg", width: 90%))

== 管状邻域的体积

本节研究实代数簇的管状邻域体积。我们将会看到，这与曲率密切相关。数值计算半代数集体积的方法将在第 14 章介绍。

簇 $X subset RR^n$ 的半径为 $epsilon$ 的*管状邻域*是集合

#dmath[$ op("Tube")(X, epsilon) := { u in RR^n divides d(u, X) < epsilon }, $]

其中 $d(u, X) = min_(x in X) norm(u - x)$ 是 $u$ 到 $X$ 的欧几里得距离。文献中有若干关于 $op("Tube")(X, epsilon)$ 体积上界的一般公式。例如，Lotz [125] 研究了一般完全交的情形；Bürgisser、Cucker 与 Lotz 研究了球面中（可能奇异的）超曲面 [36] 的情形。

现在陈述最一般的公式，它归功于 Basu 与 Lerario [14]。他们的定理对奇异簇也成立。定理的证明基于用一列光滑簇 $(X_k)_(k in NN)$ 在 Hausdorff 拓扑下逼近 $X$，并证明当 $k -> infinity$ 时 $X_k$ 的管状邻域体积可以得到控制。

#thm("6.18")[
  设 $X subset RR^n$ 是由次数不超过 $d$ 的多项式定义的 $m$ 维实簇。固定 $u in RR^n$，记 $B_r (u)$ 为以 $u$ 为圆心、半径 $r > 0$ 的球。对每个 $0 < epsilon <= r/(4 d m + m)$，有

  #dmath[$ (op("vol")(op("Tube")(X, epsilon) inter B_r (u)))/(op("vol")(B_r (u))) <= 4 e ((4 n d epsilon)/r)^(n-m). $]
]

光滑簇（事实上，$RR^n$ 的光滑子流形）的管状邻域体积由 Weyl 管公式给出。现在推导这个公式。更详细的推导与讨论可参考 Weyl 的原始论文 [175]。

设 $X subset RR^n$ 光滑，$N X$ 是 $X$ 的法丛。$epsilon$-法丛为

#dmath[$ N_epsilon X := { (x, v) in N X divides norm(v) < epsilon }. $]

（法向）指数映射是管状邻域的下述参数化：

#eqn("6.12")[$ phi_epsilon : N_epsilon X -> op("Tube")(X, epsilon), quad (x, v) |-> x + v. $]

#defn("6.19")[
  $X$ 的*可达性*（reach）定义为

  #eqn("6.13")[$ tau (X) := sup { epsilon > 0 divides phi_epsilon "是微分同胚" }. $]
]

若 $X$ 光滑且紧，则 (6.13) 中的集合非空，因此可达性 $tau (X)$ 是正实数；例如见 [121, 定理 6.24]。可达性的更多性质见第 7 与 15 章。下文假设 $X$ 紧。若不紧，则把 $X$ 替换为半代数集 $X inter B$，其中 $B$ 是球。

所需体积是常数函数 1 在管上的积分。若 $epsilon < tau (X)$，则指数映射 $phi_epsilon$ 是微分同胚，可以把该积分拉回法丛 $N_epsilon X$。确切地说，设 $A$ 是关于正交基表示 $phi_epsilon$ 的导数的矩阵。我们有

#eqn("6.14")[$ op("vol")(op("Tube")(X, epsilon)) = integral_(op("Tube")(X, epsilon)) d u = integral_(x in X) integral_(v in N_x X : norm(v) < epsilon) abs(det(A(x, v))) d v d x. $]

计算矩阵 $A := A(x, v)$。它表示线性映射

#dmath[$ T_((x,v)) N_epsilon X tilde.eq T_x X ⊕ N_x X -> RR^n tilde.eq T_x X ⊕ N_x X. $]

设 $B_1$ 是切空间 $T_x X$ 的一组正交基，$B_2$ 是法空间 $N_x X$ 的一组正交基。$T_x X ⊕ N_x X$ 的正交基为 ${(t, 0) divides t in B_1} union {(0, z) divides z in B_2}$。计算这些基向量在 $A$ 下的像。首先，设 $t in B_1$。若 $v = lambda · w$，$lambda = norm(v)$，且 $L_w$ 表示 (6.10) 中的 Weingarten 映射，则有

#dmath[$ A mat(t; 0) = t + (lambda · L_w) t. $]

这是因为 $(t, 0)$ 是曲线 $(x(t), v(t)) in N_epsilon X$ 的切向量，该曲线经过 $(x(0), v(0)) = (x, v)$，且 $norm(v(t))$ 为常数 $lambda$。若 $x(t)$ 在 $t = 0$ 处的导数为 $t$，则 $v(t)$ 在 $t = 0$ 处的导数为 $(lambda · L_w) t$，因为 $t$ 在 Weingarten 映射 $L_w$ 下的像是单位法向量 $lambda^(-1) · v(t)$ 的导数。求导的线性性蕴涵 $A(t, 0)^top$ 是这两项之和。

接下来考虑 $z in B_2$ 对应的基向量 $(0, z)$。它是 $N_epsilon X$ 中曲线 $(x(t), v(t))$ 的切向量，其中 $x(t)$ 为常数，$v(t)$ 是法空间 $N_x X$ 中的曲线，其在 $t = 0$ 处的导数为 $z$。这说明方程

#dmath[$ A mat(0; z) = z. $]

因此，关于正交基的矩阵表示为

#eqn("6.15")[$ A(x, v) = mat(I + lambda · L_w, 0; 0, I_(n-m)), quad m = dim X. $]

由于 $lambda = norm(v) < tau (X)$，$lambda · L_w$ 的特征值的绝对值至多为 1。这蕴涵 $A(x, v)$ 的行列式为正，因此

#dmath[$ abs(det(A(x, v))) = det(I_m + lambda · L_w). $]

变换 $v -> (w, lambda)$ 的 Jacobian 行列式为 $lambda^(n-m-1)$。把所有这些代入 (6.14) 的内层积分，得到管体积的下述积分：

#dmath[$ op("vol")(op("Tube")(X, epsilon)) = integral_(x in X) integral_(lambda=0)^epsilon integral_(w in N_x X : norm(w) = 1) lambda^(n-m-1) · det(I_m + lambda · L_w) d w d lambda d x. $]

展开该积分中的特征多项式，我们看到 $op("vol")(op("Tube")(X, epsilon))$ 是 $epsilon$ 的 $n$ 次多项式，其系数是 Weingarten 映射 $L_v$ 的主子式在 $X$ 上的积分。由于 $L_(-v) = -L_v$，$L_v$ 的奇数维子式的积分为零。所有这些导致：

#thm("6.20", title: [Weyl 管公式 [175]])[
  沿用上述记号，有

  #dmath[$ op("vol")(op("Tube")(X, epsilon)) = sum_(0 <= 2i <= m) kappa_(2i) (X) · epsilon^(n - m + 2i). $]
]

该多项式的系数 $kappa_(2i) (X)$ 称为 $X$ 的*曲率系数*。显式地，

#dmath[$ kappa_(2i) (X) = 1/(n - m + 2i) integral_(x in X) integral_(w in N_x X : norm(w) = 1) m_(2i) (L_w) d w d x, $]

其中 $m_(2i) (dot)$ 表示格式为 $2i times 2i$ 的主子式之和。

事实上，曲率系数 $kappa_0 (X)$ 总是等于 $X$ 的 $m$ 维体积乘以单位球 $B_(n-m) = {x in RR^(n-m) divides norm(x) <= 1}$ 的体积。这给出：

#cor("6.21")[
  $RR^n$ 中 $m$ 维紧簇 $X$ 的体积等于

  #dmath[$ op("vol")(X) = lim_(epsilon -> 0) (op("vol")(op("Tube")(X, epsilon)))/(epsilon^(n-m) · op("vol")(B_(n-m))). $]
]

下面讨论两个低维情形中的 Weyl 管公式，作为本章结束。

#ex("6.22", title: [曲线])[
  若 $X subset RR^n$ 是光滑代数曲线，则

  #dmath[$ op("vol")(op("Tube")(X, epsilon)) = epsilon^(n-1) · op("vol")(B_(n-1)) · op("length")(X). $]

  例如，平面曲线 $C$ 周围 $epsilon$-管的体积为 $2 epsilon · op("length")(C)$。 ⋄
]

#ex("6.23", title: [三维空间中的曲面])[
  设 $S = { f(x) = 0 } subset RR^3$ 是紧光滑代数曲面，Euler 示性数为 $chi (S)$。对 $epsilon < tau (S)$，其 $epsilon$-管的体积为

  #dmath[$ 2 epsilon op("area")(S) + epsilon^3 op("vol")(B_3) chi (S). $]

  下面证明这一点。Weyl 管公式蕴涵

  #dmath[$ op("vol")(op("Tube")(S, epsilon)) = 2 epsilon op("area")(S) + epsilon^3 kappa_2 (S), $]

  其中系数 $kappa_2 (S)$ 是 Gauss 曲率的积分：

  #dmath[$ kappa_2 (S) = 2/3 integral_(x in S) det(L_(N(x))^2) d x, $]

  其中 $N(x) = norm(nabla f(x))^(-1) · nabla f(x)$ 是由 $f$ 的梯度给出的 $S$ 在 $x$ 处的法向量场。曲面 $S$ 是可定向的，因为它位于 $RR^3$ 中。事实上，定向由法向量场 $N(x)$ 给出。Gauss–Bonnet 定理（例如见 [120, 定理 9.3]）蕴涵 Gauss 曲率的积分为 $2 pi · chi (S)$。此外，三维单位球的体积为 $op("vol")(B_3) = 4 pi \/ 3$。 ⋄
]
