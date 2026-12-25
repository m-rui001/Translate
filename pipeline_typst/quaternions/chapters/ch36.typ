#import "../style.typ": *


= 第36章　双曲空间

本章将为双曲平面引入的概念推广到三维双曲空间；我们基本上遵循相同的提纲，因此论述同样简略。

== 36.1　双曲空间

关于双曲几何的一般性、百科全书式的参考文献是 Ratcliffe 的著作 [Rat2006]。进一步的参考文献还包括 Elstrodt–Grunewald–Mennicke [EGM98, 第1章]、Iversen [Ive92, 第VIII章] 以及 Marden [Mard2007]。

#defn("36.1.1")[上半空间是集合
$ H^3 := bb(C) times bb(R)_(>0) = { (x, y) = (x_1 + x_2 i, y) in bb(C) times bb(R) : y > 0 }. $

双曲空间是赋予了由下列双曲长度元诱导的度量的集合 $H^3$：
$ d s^2 := frac(abs(d x)^2 + d y^2, y^2) = frac(d x_1^2 + d x_2^2 + d y^2, y^2). $]

*36.1.2.* 空间 $H^3$ 是具有常截面曲率 $-1$ 的唯一三维（连通且）单连通黎曼流形。相应于上述双曲长度元的体积元为
$ d V := frac(d x_1 d x_2 d y, y^3). $

*36.1.3.* 双曲空间中的一个竖直半平面，是指 $y$ 任意而坐标 $x$ 被限制在 $bb(C)$ 中某条直线上的点集。限制在每个竖直半平面上的双曲长度元都（等价于）双曲平面上的双曲长度元。因此，$H^3$ 包含许多等距嵌入的 $H^2$ 副本。

*36.1.4.* 无穷远处的球面是集合
$ b d H^3 = P^1(bb(C)) = bb(C) union { infinity } $
（类似于 $H^2$ 的无穷远处圆），其中 $bb(C)$ 的像对应于 $t = 0$ 的点的轨迹。于是我们定义完备上半空间为
$ H^3_* := H^3 union b d H^3. $

$H^3_*$ 上的拓扑定义如下：取无穷远点 $infinity$ 的邻域基本系为
$ { (x, y) in H^3 : y > M } union { infinity } $
其中 $M > 0$；而对于 $z in bb(C)$，则取与 $z$ 相切的开球连同 $z$ 本身作为邻域基本系。

*36.1.5.* 度量空间 $H^3$ 是完备的，并且 $H^3$ 上的拓扑与欧氏度量诱导的拓扑相同。

$H^3$ 中的测地线是与 $bb(C)$ 正交的欧氏半圆以及竖直半直线：任意两点都位于一个竖直双曲平面内（见 36.1.3），所以这个结论可以由双曲平面的情形推出。（或者，施加 $PSL_2(bb(C))$ 中的一个元素，只需证明竖直轴
$ Z = { (0, y) : y > 0 } $
是一条测地线，再像 (33.5.4) 中那样论证即可得到结论。）因此，$H^3$ 是唯一测地空间。

*36.1.6.* 正如两个不同的点确定一条测地线，三个不同的点也确定一个测地平面：它是经过第三个点以及连接另外两点的测地线上的某一点的所有测地线的并（所取的点任意）。在测地平面中，平面内两点之间的测地线包含于该平面内。

由上一段可知，$H^3$ 中的测地平面是与 $bb(C)$ 正交的欧氏半球以及竖直半平面，如图 36.1.7 所示。

#fig("36.1.7")[$H^3$ 中的测地线与测地平面]

== 36.2　等距变换

与 $H^2$ 的情形类似，在那里保定向等距变换由通过线性分式变换作用的 $PSL_2(bb(R))$ 给出；在本节中，我们将识别出双曲空间 $H^3$ 的等距变换同样来自 $PSL_2(bb(C))$。

*36.2.1.* 群 $PSL_2(bb(C))$ 通过线性分式变换作用在无穷远处的球面 $P^1(bb(C))$ 上。我们将此作用延拓到 $H^3$ 上（定义几乎相同！）如下。我们作如下识别：
$ H^3 arrow.r H = bb(C) + bb(C) j $
$ (x, y) mapsto z = x + y j $
其中回忆 $j x = overline(x) j$，对 $x in bb(C) = bb(R) + bb(R) i subset.eq bb(H)$ 成立。于是定义作用映射
$ SL_2(bb(C)) times H^3 arrow.r H^3, quad (g, z) mapsto g z = (a z + b)(c z + d)^(-1), $
其中
$ g = mat(a, b; c, d) in SL_2(bb(C)). $

若 $z = x + y j$，则在坐标中（习题 36.3）
#eqn("36.2.3")[$g(z) = frac((a x + b) overline((c x + d)) + a overline(c) y^2 + y j, norm(c z + d)^2).$ \ $ g(z) = frac((a x + b) overline((c x + d)) + a overline(c) y^2 + y j, norm(c z + d)^2). $]

其中
$ norm(c z + d)^2 = nrd(c z + d) = abs(c x + d)^2 + abs(c)^2 y^2. $
因此该映射的像落在 $H^3$ 中。（将此公式与 (33.3.8) 中 $SL_2(bb(R))$ 的作用相比较。）

#lem("36.2.4")[映射 (36.2.2) 定义了 $SL_2(bb(C))$ 在 $H^3$ 上的群作用。

]

*证明.* 我们将四元数射影直线定义为集合
$ P^1(bb(H)) := { (alpha, beta) : alpha, beta in bb(H), (alpha, beta) ne (0, 0) } slash tilde $
其中等价关系为 $(alpha, beta) tilde (alpha gamma, beta gamma)$，对 $gamma in bb(H)^times$ 成立；记 $(alpha : beta) in P^1(bb(H))$ 为 $(alpha, beta)$ 的等价类。我们验证 $SL_2(bb(C))$ 通过下式作用在 $P^1(bb(H))$ 上：
$ mat(a, b; c, d) dot (alpha : beta) = (a alpha + b beta : c alpha + d beta); $
$SL_2(bb(C))$ 的左作用与 $bb(H)^times$ 的右作用交换。

将此作用限制到由 $z mapsto (z : 1)$ 给出的 $H^3 arrow.r P^1(bb(H))$ 上，得到
$ (z : 1) mapsto (a z + b : c z + d) = ((a z + b)(c z + d)^(-1) : 1), $
正如上面所述。$ □$

现在我们证明 $PSL_2(bb(C))$ 通过等距变换作用在 $H^3$ 上。这可以直接由公式验证，但需要一些努力；我们更愿意在一组方便的生成元上验证这一点，因此首先得到 $SL_2(bb(C))$ 的如下分解（参见命题 33.4.2）。

*36.2.5.* 令
$ K := SU(2) = { mat(a, b; -overline(b), overline(a)) in M_2(bb(C)) : abs(a)^2 + abs(b)^2 = 1 } tilde.eq bb(H)^1, $
$ A := { mat(a, 0; 0, 1/a) : a in bb(R)_(>0) } tilde.eq bb(R), $
$ N := { mat(1, b; 0, 1) : b in bb(C) } tilde.eq bb(C). $

我们有 $K = Stab_(SL_2(bb(C)))(j)$：由 (36.2.3) 可见，当且仅当
$ abs(c)^2 + abs(d)^2 = 1 $
且
$ a overline(c) + b overline(d) = 0 $
时，$g j = (a j + b)(c j + d)^(-1)$。将第一个方程代入第二个方程，并使用 $a d - b c = 1$，得到 $a = overline(d)$，从而 $b = -overline(c)$。

令 $z = x + y j$，其余元素的作用为：
#eqn("36.2.6")[$mat(a, 0; 0, 1/a)(z) = a^2 (x + y j),$ \ $ mat(a, 0; 0, 1/a)(z) = a^2 (x + y j), $]
$ mat(1, b; 0, 1)(z) = (x + b) + y j. $

#lem("36.2.7", title: [伊瓦萨瓦分解])[乘法映射给出一个同胚
$ N times A times K tilde.eq SL_2(bb(C)). $

]

*证明.* 我们采用命题 33.4.2 证明中的相同方法。为证明满射，令 $z = g(j) = x + y j$，取
$ n_g = mat(1, -x; 0, 1) in N $
使得 $(n_g g)(j) = y j$；然后令
$ a_g = mat(1/sqrt(y), 0; 0, sqrt(y)) in A, $
于是 $(a_g n_g g)(j) = j$，并且
$ a_g n_g g in Stab_(SL_2(bb(C)))(j) = K. $ □

#lem("36.2.8")[群 $SL_2(bb(C))$ 由子群 $A$、$N$ 以及元素
$ mat(0, -1; 1, 0) $
生成；该元素在 $H^3$ 上的作用为
#eqn("36.2.9")[$mat(0, -1; 1, 0)(z) = -z^(-1) = frac(1, norm(z)^2)(-overline(x) + y j),$ \ $ mat(0, -1; 1, 0)(z) = -z^(-1) = frac(1, norm(z)^2)(-overline(x) + y j), $]
其中，当 $z = x + y j$ 时，
$ norm(z)^2 = nrd(z) = abs(x)^2 + y^2. $

]

*证明.* 证明与引理 33.4.4 中的证明相同。$ □$

#rem("36.2.10")[事实上，生成元
$ mat(a, 0; 0, 1/a) $
是多余的，但我们在此不使用这一事实。]

我们现在可以研究这一分解对双曲空间几何的影响。

#thm("36.2.11")[映射 (36.2.2) 定义了 $op("PSL")_2(bb(C))$ 在 $bb(H)^3$ 上一个忠实且传递的等距作用。]

*证明.* 使用引理 36.2.8 中的生成元。作用忠实这一点直接可得。为证明传递性，只需说明 $bb(H)^3$ 是 $j$ 的轨道。若 $z=x+y j in bb(H)^3$，先施以平移
$
mat(1, -x; 0, 1)
$
将问题化为 $z=y j$，再将其化归到双曲平面的情形。

接下来证明 $op("PSL")_2(bb(C)) mapsto op("Isom")^+(bb(H)^3)$。对于引理 36.2.8 前两种情形中的生成元，由度量的定义可立即验证 $d g(s)=d s$；第三种情形可直接检验（习题 36.4）。每种情形都保持定向。□

*36.2.12.* 群 $op("PSL")_2(bb(C))$ 在测地线上传递作用，因而也在距离固定的点对上传递作用：由 $op("PSL")_2(bb(C))$ 在 $bb(H)^3$ 上的传递作用，每一点都可映到 $j$；再施以 $op("Stab")_(op("SL")_2(bb(C))) j=op("SU")(2)$ 中的元素，可将任意另一点 $u$ 移到 $t j$，其中 $t ge 1$，且由双曲平面中的距离公式有 $log t = rho(j,u)$。由此可得
#eqn("36.2.13")[$cosh rho(z,z') = 1 + frac(abs(z-z')^2, 2 y y')
= 1 + frac(abs(x-x')^2 + (y-y')^2, 2 y y')$]
验证 (36.2.13) 在特殊情形 $z=j$ 且 $z'=y j$（$y>0$）成立即可；再利用前述传递作用，以及 (36.2.13) 右端在 $op("SL")_2(bb(C))$ 作用下不变这一事实。后者同样可用引理 36.2.8 中的生成元验证。

#thm("36.2.14")[我们有
#eqn("36.2.15")[$op("Isom")^+(bb(H)^3) tilde.eq op("PSL")_2(bb(C))$]
以及
#eqn("36.2.16")[$op("Isom")(bb(H)^3) tilde.eq op("PSL")_2(bb(C)) ⋊ bb(Z)/2 bb(Z)$]
其中 $bb(Z)/2 bb(Z)$ 的非平凡元素在 $op("PSL")_2(bb(C))$ 上作用为复共轭，在 $bb(H)^3$ 上作用为 $(z,t) mapsto (overline(z),t)$。]

*证明.* 仿照定理 33.5.5 进行论证。取 $varphi in op("Isom")(bb(H)^3)$，并令
$
Z = {y j : y > 0} subset.eq bb(H)^3.
$
则 $Z$ 是一条测地线（见 36.1.5），所以 $varphi(Z)$ 也是一条测地线。由传递性，存在等距变换 $g in op("PSL")_2(bb(C))$ 将 $varphi(j)$ 映回 $j$，故不妨设 $varphi(j)=j$；仿照 $bb(H)^2$ 的情形继续论证，还可设 $varphi$ 固定 $Z$ 上的每一点。令 $H=bb(R)+bb(R)j subset.eq bb(H)^3$。则 $H$ 是包含 $Z$ 的测地半平面，所以 $varphi(H)$ 也是如此，且必为一个竖直半平面。保持 $Z$ 不动的等距旋转
$
mat(e^(i theta), 0; 0, e^(-i theta))
$
作用后，还可进一步假设 $varphi$ 固定 $H$。

现在令 $z=x+y j$，且 $varphi(z)=z'=x'+y'j$。取 $r+s j in H$。则
$
rho(z,r+s j)=rho(varphi(z),varphi(r+s j))=rho(z',r+s j)
$
故由 (36.2.13) 得
$
frac(abs(x-r)^2+(y-s)^2, 2 s y)
=
frac(abs(x'-r)^2+(y'-s)^2, 2 s y').
$
令 $s to infinity$，得到 $y=y'$ 且对所有 $r in bb(R)$ 都有 $abs(x-r)=abs(x'-r)$，于是 $R e(x)=R e(x')$ 且 $I m(x)=pm I m(x')$。由连续性，符号由 $g$ 唯一确定；因此或者 $varphi(z)=z$，或者 $varphi(z)=overline(x)+y j$，如所称。□

*36.2.17.* 群 $op("PSL")_2(bb(C))$ 还可以通过庞加莱延拓作一种“纯几何”的定义，具体如下。

将 $g in op("SL")_2(bb(C))$ 视为莫比乌斯变换，它在黎曼球面 $bb(P)^1(bb(C))=bb(C) union {infinity}$ 上诱导一个双全纯映射。这个映射可表示为 $bb(P)^1(bb(C))$ 中圆上的反演，或 $bb(C)$ 中圆与直线上的反演所组成的复合，并且反演的个数为偶数（至多四个）（习题 36.2）。我们已将 $bb(P)^1(bb(C))$ 识别为边界 $b d bb(H)^3$；对于 $bb(P)^1(bb(C))$ 中的每个圆，都有唯一一个半球面与 $b d bb(H)^3$ 相交于该圆；若该圆是一条直线，则取一个竖直半平面。然后，我们依次关于相应的半球面或半平面提升 $g in op("PSL")_2(bb(C))$ 的作用。事实证明，这些变换的复合所给出的作用不依赖于所选圆。

为验证 $op("PSL")_2(bb(C))$ 以等距变换作用，我们需要知道关于半球面或竖直半平面的反演是 $bb(H)^3$ 的等距变换。注意到引理 36.2.8 中前两类生成元（伸缩和平移）都是等距变换后，问题可归结为验证关于单位半球面的反演
$
z mapsto frac(z, norm(z)^2)
$
是等距变换；而这归结为习题 36.4 中要求进行的同一计算。

*36.2.18.* 与 $bb(H)^2$ 的情形类似，我们可以如下分类 $bb(H)^3$ 的等距变换。取 $g in op("PSL")_2(bb(C))$。

(i) 若 $pm "Tr"(g) in (-2,2)$，则 $g$ 是椭圆型的：它在 $b d bb(H)^3$ 上有两个不同的不动点，并固定二者之间测地线上的每一点；这条测地线称为它的轴，而 $g$ 绕其轴作（双曲）旋转。

(ii) 若 $pm "Tr"(g) in bb(R) setminus [-2,2]$，则 $g$ 是双曲型的；若 $pm "Tr"(g) in bb(C) setminus bb(R)$，则 $g$ 是拟双曲型的。（有些作者将这两种情形合并。）在这些情形下，$g$ 在 $b d bb(H)^3$ 上有两个不动点，且通过这两个点的直线在 $g$ 的作用下保持不变；$g$ 在 $bb(H)^3$ 中没有不动点。

(iii) 最后，在其余情形下，若 $pm "Tr"(g)=pm 2$，则 $g$ 是抛物型的：它在 $b d bb(H)^3$ 上有唯一一个不动点，在 $bb(H)^3$ 中没有不动点。

== 36.3　单位球、洛伦兹与对称空间模型

#defn("36.3.1")[双曲单位球是（开）单位圆盘
#eqn("36.3.2")[$D^3 := {w=(w_1,w_2,w_3) in bb(R)^3 : norm(w)^2 < 1}$]
它配备双曲度量
#eqn("36.3.3")[$d s := frac(2 norm(d w), 1-norm(w)^2)$]
以及体积形式
#eqn("36.3.4")[$d V := frac(8 d w_1 d w_2 d w_3, (1-norm(w)^2)^3).$]
无穷远处的球面是边界
$
b d D^3 = {w in bb(R)^3 : norm(w)=1}.
$]

*36.3.5.* 映射
#eqn("36.3.5")[$phi: bb(H)^3 arrow.r D^3, quad z mapsto w=(z-j)(1-j z)^(-1);
quad
phi^(-1): D^3 arrow.r bb(H)^3, quad w mapsto z=(w+j)(1+j w)^(-1)$]
定义了 $bb(H)^3$ 与 $D^3$ 之间的共形等价，并将 $j$ 映为 $phi(j)=0$。$D^2$ 上的双曲度量是通过识别 (36.3.5) 从 $bb(H)^3$ 上的双曲度量推前（诱导）得到的。我们得到
#eqn("36.3.6")[$cosh rho(w,w')=1+frac(2 norm(w-w')^2, (1-norm(w)^2)(1-norm(w')^2)).$]
在单位球模型中，测地线是 $D^3$ 与欧氏圆或直线的交，这些圆或直线与无穷远处的球面正交；类似地，测地平面是 $D^3$ 与欧氏球面或欧氏平面的交，这些球面或平面与无穷远处的球面正交。

*36.3.7.* $D^3$ 的等距变换由 $bb(H)^3$ 的等距变换推前得到。具体而言，先作识别
#eqn("36.3.8")[$D^3 arrow.r bb(H), quad w mapsto w_1+w_2 i+w_3 j.$]
再定义对合
#eqn("36.3.9")[$*: bb(H) arrow.r bb(H), quad
alpha=t+xi+y j+z k mapsto k overline(alpha) k^(-1)=t+xi+y j-z k$]
以及群
#eqn("36.3.10")[$op("SU")_2(bb(H), *) =
{mat(alpha, beta; beta^*, alpha^*) : alpha,beta in bb(H), nrd(alpha)-nrd(beta)=1}.$]

我们得到
$
op("SU")_2(bb(H), *) tilde.eq phi op("SL")_2(bb(C)) phi^(-1)
$
其中 $phi$ 如 36.3.5 所定义。群 $op("SU")_2(bb(H), *)$ 在 $D^3$ 上的作用为
$
g w=(alpha w+beta)(beta^*w+alpha^*)^(-1).
$

*36.3.11.* 最后，还有洛伦兹模型
#eqn("36.3.12")[$L^3 := {(t,x) in bb(R)^4 : -t^2+x_1^2+x_2^2+x_3^2=-1, t>0}$]
其度量为
$
d s^2 := -d t^2+d x_1^2+d x_2^2+d x_3^2
$
且保持定向的等距变换由 $op("SO")(3,1) le op("SO")(3,1)$ 中将 $L^3$ 映到自身的子群给出。洛伦兹模型与上半空间模型之间的关系依赖于李代数的特殊同构 $s o_(3,1) tilde.eq s l_(2,bb(C))$ 以及双覆盖 $op("SL")_2(bb(C)) arrow.r op("SO")^+(3,1)$。

最后，我们来讨论 $bb(H)^3$ 的对称空间模型，它类似于第 34.6 节。

*36.3.13.* 群 $G:=op("SL")_2(bb(C))$ 具有由 $M_2(bb(C)) tilde.eq bb(C)^4$ 上通常结构诱导的度量空间结构。由于 $G$ 在 $bb(H)^3$ 上传递作用，且 $j$ 的稳定子为 $K=op("SU")(2)$，
#eqn("36.3.14")[$G/K=op("SL")_2(bb(C))/op("SU")(2) arrow.r bb(H)^3,
quad g K mapsto g j;$]
由伊瓦萨瓦分解（引理 36.2.7），存在同胚
$
op("SL")_2(bb(C))/op("SU")(2) tilde.eq N A.
$

由恒等式
#eqn("36.3.15")[$norm(g)^2=2 cosh rho(j,g j)$]
（$g in op("SL")_2(bb(C))$，证明方法与 (34.6.5) 相同），映射 (36.3.14) 是一个同胚；进一步，对度量按 (36.3.15) 显式重新参数化后，它甚至是等距映射。

#rem("36.3.16")[用 $op("PSL")_2(bb(C))$ 代替 $op("PSL")_2(bb(R))$，也有关于单位切丛的类似结论，见 33.8.2。]

#rem("36.3.17")[更一般地，定义双曲上半空间
$
H^n := {(x,y) in bb(R)^n times bb(R): y>0}
$
并赋予度量
$
d s^2=frac(abs(d x)^2+d y^2, y^2).
$
空间 $H^n$ 是测地线唯一的空间，也是双曲 $n$ 维空间的一个模型。$H^n$ 中的测地线是正交圆；并且通过一个共形映射，上半空间可等距映射到（开）单位球模型
$
D^n := {x in bb(R)^n : abs(x)<1}
$
其度量为
$
d s^2=frac(4(d x_1^2+cdots+d x_n^2), (1-x_1^2-cdots-x_n^2)^2).
$]

并且双曲面模型为
$
L^n := { (t, x) in bb(R)^(n+1) : -t^2 + x_1^2 + dots + x_n^2 = -1, t > 0 }
$
其中
$
d s^2 = -d t^2 + d x_1^2 + dots + d x_n^2.
$

Cannon–Floyd–Kenyon–Parry [CFKP97] 介绍并比较了这些模型（以及更多模型），Benedetti–Petronio [BP92] 和 Ratcliffe [Rat2006] 的著作则对其作了详细处理。

双曲 $n$-空间 $H^n$ 还具有如下对称空间描述。$H^n$ 的等距变换群是 ${r m SO}(n,1)$，保定向等距变换的子群是 ${r m SO}^+(n,1)$，即 ${r m SO}(n,1)$ 中包含单位矩阵的连通分支。$H^n$ 中每一点的稳定子都共轭于 ${r m SO}(n)$（在单位球模型中，这是绕原点旋转，且不动点为原点），因此
$
H^n tilde.eq SO^+(n,1) / SO(n).
$

== 36.4　勃兰特群与克莱因群

#thm("36.4.1")[设 $G := PSL_2(bb(C))$，且 $Gamma le G$ 为一个子群。则下列条件等价：

(1) $Gamma$ 是离散的（赋予子空间拓扑）；

(2) 对所有 $z in H^3$，都有 $abs(Stab_Gamma(z)) < infinity$，并且存在 $z$ 的一个开邻域 $U$，使得 $gamma U sect U = emptyset$ 蕴含 $gamma in Stab_Gamma(z)$；

(3) 对所有紧子集 $K subset.eq H^3$，仅有有限多个 $gamma in Gamma$ 使得 $K sect gamma K = emptyset$；

(4) 对所有 $z in H^3$，轨道 $Gamma z subset.eq H^3$ 是离散的，且 $abs(Stab_Gamma(z)) < infinity$。

此外，若这些等价条件成立，则商空间 $Gamma backslash H^3$ 是豪斯多夫空间，并且对于所有满足 $Stab_Gamma(z) = {1}$ 的点 $z in H^3$，商映射 $pi: H^3 arrow.r Gamma backslash H^3$ 在 $z$ 处是局部等距。]

*证明.* 结合定理 34.5.1 以及命题 34.7.2 的适当修改后的证明即可。点的稳定子是有限的，这是因为 $w = 0$ 在 $SU_2(@ B B _ H @, *)$ 中的稳定子是 $SU(2)$，所以它在 $Gamma$ 中的稳定子是紧群 $SU(2)$ 的离散子群，因而必然有限（但不一定是循环群）。特别地，子群 $Gamma le PSL_2(bb(C))$ 是离散的，当且仅当 $Gamma$ 在 $H^3$ 上的作用是游荡的，从而是适当的。□

#defn("36.4.2")[克莱因群是 $PSL_2(bb(C))$ 的离散子群。]

设 $F subset.eq bb(C)$ 是一个虚二次域，其整数环为 $R = bb(Z)_F$。由于 $R subset.eq bb(C)$ 是离散的，所以 $PSL_2(R) subset.eq PSL_2(bb(C))$ 也是离散的。

#defn("36.4.3")[域 $F$ 上的勃兰特群是克莱因群
$
PSL_2(R) subset.eq PSL_2(bb(C)).
$
]

#rem("36.4.4")[勃兰特群因 Bianchi [Bia1892] 的工作而得名；他研究了作为作用于双曲空间的离散群的勃兰特群，并在某些情形下找到了生成元。更多内容参见 Fine 的著作 [Fin89]。]

== 36.5　双曲体积

本节按照 Thurston [Thu97, 第 7 章] 中 Milnor 所写的章节（该章节也发表于 Milnor [Milno82, 附录]）考察双曲多面体的体积；另见 Ratcliffe [Rat2006, §10.4] 的完整处理。

#defn("36.5.1")[Lobachevsky 函数定义为
$
L: bb(R) arrow.r bb(R)
$
以及
#eqn("36.5.2")[$L(theta) = - integral_0^theta log(abs(2 sin t)) d t.$]
]

Lobachevsky 函数也称为 Clausen 积分，或者更通常地称为对数正弦积分。

*36.5.3.* 根据微积分基本定理，Lobachevsky 函数的一阶导数为
$
L'(theta) = -log(abs(2 sin theta)),
$
所以 $L$ 在
$
L(pi/6) = 0.50747 dots
$
处取得最大值，在
$
L(5pi/6) = -L(pi/6)
$
处取得最小值。二阶导数为
$
L''(theta) = -cot theta.
$
图 36.5.4 中勾画了该函数的图像。

#fig("36.5.4")[Lobachevsky 函数 $L$]

#lem("36.5.5")[$L(theta)$ 是奇函数，以 $pi$ 为周期，并满足恒等式
#eqn("36.5.6")[$L(n theta) = n sum_(j=0)^(n-1) L(theta + j pi/n)$]
对所有 $n in bb(Z)$ 成立。]

*证明.* 由于
$
L'(theta) = -log(abs(2 sin theta))
$
是偶函数，且 $L(0) = 0$，我们得到 $L(theta)$ 是奇函数，即对所有 $theta in bb(R)$ 都有
$
L(-theta) = -L(theta).
$

令 $n in bb(Z)$。由
$
z^n - 1 = product_(j=0)^(n-1) (z - e^(2 pi i j/n))
$
出发，代入 $z = e^(-2 i t)$，并对所有 $theta in bb(R)$ 使用
$
abs(e^(2 i theta) - 1) = abs(1 - e^(2 i theta)) = abs(2 sin theta),
$
得到
$
abs(2 sin(n t))
 = abs(1 - e^(2 op("int")))
 = product_(j=0)^(n-1) abs(e^(-2 i t) - e^(2 pi i j/n))
 = product_(j=0)^(n-1) abs(2 sin(t + j pi/n)).
$

对其积分，并作变量替换 $x = n t$，得到
#eqn("36.5.7")[$integral_0^theta log(abs(2 sin x)) d x
 = sum_(j=0)^(n-1) integral_(j pi/n)^(theta + j pi/n) log(abs(2 sin x)) d x.$]

从而对所有 $theta in bb(R)$ 有
#eqn("36.5.8")[$1/n L(n theta)
 = sum_(j=0)^(n-1) L(theta + j pi/n)
   - sum_(j=0)^(n-1) L(j pi/n).$]

在式 (36.5.8) 中代入 $theta = pi/n$，通过裂项相消得到
$
1/n L(pi) = L(pi) - L(0) = L(pi),
$
因此 $L(pi) = 0$。

现在，由于 $L'(theta)$ 以 $pi$ 为周期，且 $L(0) = L(pi) = 0$，我们得到
$
L(theta + pi) = L(theta),
$
所以 $L$ 也以 $pi$ 为周期。最后，
$
sum_(j=0)^(n-1) L(j pi/n)
 = -sum_(j=0)^(n-1) L(-j pi/n)
 = -sum_(j=0)^(n-1) L((n-j) pi/n)
 = sum_(j=0)^(n-1) L(j pi/n),
$
从而
$
sum_(j=0)^(n-1) L(j pi/n) = 0,
$
由式 (36.5.8) 即得结论。□

#cor("36.5.9")[$
L(2 theta) = 2L(theta) + 2L(theta + pi/2)
            = 2L(theta) - 2L(pi/2 - theta).
$]

推论 36.5.9 称为 $L$ 的倍角公式。

*证明.* 在引理 36.5.5 中取 $n = 2$。□

定义了所需的函数之后，我们现在回到几何应用。

#defn("36.5.10")[理想四面体是指其顶点位于无穷远处的球面上、且其棱为（无穷长）测地线的四面体。]

*36.5.11.* 一个理想四面体由从任一顶点出发的棱上的三个二面角 $alpha$、$beta$、$gamma$ 决定；这些角之和为 $2pi$，因为在 $bb(C)$ 中形成的影三角形的角之和为 $2pi$。图 36.5.12 给出了示意图。

#fig("36.5.12")[理想四面体及其在 $bb(C)$ 中的影]

#prop("36.5.13")[二面角为 $alpha$、$beta$、$gamma$ 的理想四面体的体积为
$
L(alpha) + L(beta) + L(gamma).
$
]

*证明.* 我们遵循 Milnor [Milno82, 附录，引理 2]；另见 Thurston（–Milnor）[Thu97, 定理 7.2.1] 以及 Ratcliffe [Rat2006, 定理 10.4.10]。不失一般性，可以设一个顶点在无穷远点 $infinity$，且有限面位于单位球面上。投影到 $x$-平面内的单位圆盘上，我们得到一个内接于单位圆的三角形，其角为 $alpha$、$beta$、$gamma$，并且
$
alpha + beta + gamma = 2pi.
$
我们作该三角形的重心细分，并将 6 个体积相加。对由下列不等式定义的区域 $T(alpha)$，积分体积元
$
d x_1 d x_2 d y / y^3
$
：
#eqn("36.5.14")[$y ge 1 - abs(x)^2, quad
0 le x_2 le x_1 tan(alpha), quad
0 le x_1 le cos(alpha).$]

关于 $y$ 积分，得到
$
integral integral integral_(T(alpha))
  (d x_1 d x_2 d y) / y^3
 = integral integral
   (d x_1 d x_2) / (2 y^2)
   b i g|_(y = sqrt(1 - abs(x)^2))^(infinity)
 = integral integral
   (d x_1 d x_2) / (2(1 - x_1^2 - x_2^2)),
$
其中积分区域满足
$
0 le x_1 le cos(alpha), quad
0 le x_2 le x_1 tan(alpha).
$

通过代换 $x_1 = cos theta$，得到 $d x_1 = -sin theta d theta$，且 $pi/2 ge theta ge alpha$。利用部分分式分解，有
$ integral (d u)/(a^2-u^2) = (1/(2a)) log((a+u)/(a-u)) 。$

取 $a = sqrt(1-x_1^2) = sin theta$，对 $x_2$ 积分，得到
#eqn("36.5.15")[$integral_alpha^(pi/2) integral_0^(cos theta tan alpha) (sin theta d x_2)/(sin^2 theta-x_2^2) d theta
&= 1/4 integral_alpha^(pi/2) log((sin theta+x_2)/(sin theta-x_2))|_(x_2=0)^(x_2=cos theta tan alpha) d theta \
&= 1/4 integral_alpha^(pi/2) log((sin theta cos alpha+cos theta sin alpha)/(sin theta cos alpha-cos theta sin alpha)) d theta \
&= 1/4 integral_alpha^(pi/2) log((2 sin(theta+alpha))/(2 sin(theta-alpha))) d theta \
&= -1/4 (L(pi/2+alpha)-L(2 alpha)-L(pi/2-alpha)).$]

最后，使用倍增公式（推论 36.5.9）
$ L(2 alpha) = 2L(alpha)+L(alpha+pi/2)-L(pi/2-alpha) ；$
代入后得到体积 $L(alpha)/2$，再对其余 5 个三角形求和，即得结论。□

现在定义一种标准四面体，用于计算体积。设 $T_(alpha,gamma)$ 是一个顶点在 $infinity$、其余顶点 $A,B,C$ 位于单位半球上的四面体；它们在 $bb(C)$ 上的投影为 $A',B',C'$，其中 $A'=0$，使得 $A'B'C'$ 是一个欧几里得三角形，在 $B'$ 处的角为 $pi/2$，在 $A'$ 处的角为 $alpha$。从 $A$ 到 $infinity$ 的射线处的二面角为 $alpha$。设沿 $B C$ 的二面角为 $gamma$。这些锐角确定了 $T_(alpha,gamma)$ 的等距类，我们称 $T_(alpha,gamma)$ 为角为 $alpha,gamma$ 的标准四面体。图示见图 36.5.18。

#cor("36.5.16")[$
vol(T_(alpha,gamma)) = 1/4 (L(alpha+gamma)+L(alpha-gamma)+2L(pi/2-alpha)).
$]

*证明.* 一种证明方法是将标准四面体表示为理想四面体的带符号组合，再使用命题 36.5.13。另一种证明方法是直接重复积分 (36.5.15)，得到
#eqn("36.5.17")[$vol(T_(alpha,gamma)) = 1/4 integral_gamma^(pi/2) log((2 sin(theta+alpha))/(2 sin(theta-alpha))) d theta \
= -1/4 (L(pi/2+alpha)-L(alpha+gamma)-L(pi/2-alpha)+L(gamma-alpha)),$]
整理后即得结论。□

#fig("36.5.18")[标准四面体]

*36.5.19.* 由习题 36.11 可得傅里叶展开
#eqn("36.5.20")[$L(theta) = sum_(n=1)^infinity (sin(2n theta))/(2n^2).$]

级数 (36.5.20) 收敛较慢，但如习题 36.12 所示，对 $cot theta$ 的 Laurent 级数展开积分两次，可得
$ L(theta) = theta(1-log(abs(2theta))) + sum_(n=1)^infinity (abs(B_(2n))(2theta)^(2n+1))/(4n(2n+1)!) ，$
其中
$ x/(e^x-1) = sum_(k=0)^infinity B_k x^k/k! = 1-x/2+x^2/12-x^4/720+... ，$
因此 $abs(B_2)=1/6$、$abs(B_4)=1/30$ 等等；这些数称为伯努利数。

== 36.6　皮卡模群

本节仿照经典模群 $PSL_2(bb(Z))$ 的情形，考虑 $K=bb(Q)(i)$ 时的一个特殊情形，即一个满比安基群。

#defn("36.6.1")[群 $PSL_2(bb(Z)[i])$ 称为（满）皮卡模群。]

本节中，我们记 $Gamma = PSL_2(bb(Z)[i])$。为理解群 $Gamma$ 的结构，我们沿用第 35.1 节的步骤，首先寻找一个基本集。

#prop("36.6.2")[$
◊ = {z=x+y j in bb(H)^3 : abs(z)^2 ge 1, abs(R e x) le 1/2, 0 le I m x le 1/2}.
$]
那么，$◊$ 是 $Gamma$ 在 $bb(H)^3$ 上作用的一个基本集，并且 $PSL_2(bb(Z)[i])$ 由下列元素生成：
#eqn("36.6.4")[$mat(1, 1; 0, 1), quad
mat(1, i; 0, 1), quad
mat(i, 0; 0, -i), quad
mat(0, -1; 1, 0).$]

命题 36.6.2 中的集合 $◊$ 显示于图 36.6.5。

#fig("36.6.5")[皮卡群 $PSL_2(bb(Z)[i])$ 在 $bb(H)^3$ 上作用的基本集 $◊$]

*证明.* 首先，我们用一个显式的约化算法证明：对所有 $z in bb(H)^3$，存在由矩阵 (36.6.4) 构成的一个字 $gamma$，使得 $gamma z in ◊$。设 $z=x+y j in bb(H)^3$。回忆作用 (36.2.6)，当 $b in bb(Z)[i]$ 时，元素
$mat(1,b;0,1)$
通过平移 $z mapsto z+b$ 作用。因此，反复应用 (36.6.4) 中前两个矩阵后，可设 $abs(R e x), abs(I m x) le 1/2$。接着应用矩阵
$mat(i,0;0,-i)$，
它的作用为 $z mapsto (i z)(-i)^(-1)=i^2(x-y j)=-x+y j$，于是可设 $I m x ge 0$。现在若 $z in ◊$，也就是说 $norm(z)^2 ge 1$，则结论成立。否则，$norm(z)^2 < 1$，我们应用矩阵
$gamma=mat(0,-1;1,0)$，
由 (36.2.9)，它的作用为
$ gamma z = z' = (1/norm(z)^2)(-x+y j)=x'+y'j $
且 $y'=y/norm(z)^2>y$，然后重复上述步骤。由于 $Gamma z$ 是离散的，这个过程会在有限步后终止：集合
$Gamma z c a p {z'=x'+y'j in bb(H)^3 : abs(R e x') le 1/2, abs(I m x') le 1/2, y le y' le 1}$
离散且紧致，故为有限集。

接下来，若 $z,z' in ◊$ 且 $z in op("int")(◊)$，并且 $z'=gamma z$，其中 $gamma in Gamma$，则 $gamma=1$ 且 $z=z'$；这可直接仿照引理 35.1.10 证明（细节见习题 36.7）。由此，仿照引理 35.1.12，并取 $z_0=2j in op("int")(◊)$，可知矩阵 (36.6.4) 生成 $PSL_2(bb(Z)[i])$。□

一组稍为方便的生成元，以及它们在基本集上给出的粘合关系，见图 36.6.7。

#rem("36.6.6")[通过对基本集 $◊$ 的结构作更深入的考察，我们将在第 37 章得到 $Gamma$ 的一个表示：
$ Gamma tilde.eq chevron.l gamma_1,gamma_2,gamma_3,gamma_4 backslash | backslash gamma_1^2=gamma_2^2=gamma_4^2=1,backslash (gamma_3 gamma_1)^3=(gamma_3 gamma_2)^2=(gamma_3 gamma_4)^2=(gamma_2 gamma_1)^2=(gamma_4 gamma_1)^3=1 chevron.r $.]

#fig("36.6.7")[皮卡群 $PSL_2(bb(Z)[i])$ 在 $bb(H)^3$ 上作用的生成元]

*36.6.8.* 我们利用上一节的公式计算这个基本域的体积。首先，利用对称性将 $diamond$ 三角剖分（四面体剖分），如图 36.6.9 所示。

#fig("36.6.9")[$diamond$ 的三角剖分]

令
#eqn("36.6.10")[$T := {z = x_1 + x_2 i + y j in H^3 : 0 le x_2 le x_1 le 1/2, x_1^2 + x_2^2 + y^2 ge 1}.$]
利用 $Gamma$ 的对称性可知，$op("vol")(diamond) = 4op("vol")(T)$。我们有 $T = T_(alpha,gamma)$，这是一个标准四面体，其中 $alpha = pi/4$，二面角 $gamma = pi/3$。

现在利用来之不易的体积公式（推论 36.5.16），得到
#eqn("36.6.11")[$op("vol")(T) = frac(1,4) (L(pi/4 + pi/3) + L(pi/4 - pi/3) + 2L(pi/4)).$]
由引理 36.5.5（取 $n = 3$），有
#eqn("36.6.12")[$frac(1,3) L(3pi/4) = L(pi/4) + L(pi/4 + pi/3) + L(pi/4 + 2pi/3);$]
而
$
L(3pi/4) = L(pi - pi/4) = -L(pi/4),
$
$
L(pi/4 + 2pi/3) = L(pi/4 + 2pi/3 - pi) = L(pi/4 - pi/3),
$
将式 (36.6.12) 代入式 (36.6.11)，得到
#eqn("36.6.13")[$op("vol")(T) = frac(1,6) L(pi/4) = 0.07633 dots.$]

因此，
$
op("vol")(diamond) = 4 op("vol")(T) = frac(2,3) L(pi/4) = 0.30532 dots
$

*36.6.14.* 我们以这个体积计算的一个优美推论作结，并借此预览稍后将证明的体积公式。由傅里叶展开式 (36.5.20)，有
#eqn("36.6.15")[$L(pi/4) = sum_(n=1)^infinity frac(1,2) frac(sin(n pi/2),n^2) = sum_(n=1)^infinity frac(1,2) frac(chi(n),n^2),$]
其中
$
chi(n) = cases(
  0 & "若" 2 divides n,
  1 & "若" n equiv 1 (mod 4),
  -1 & "若" n equiv -1 (mod 4).
)
$
这是模 4 的非平凡狄利克雷特征。我们可以通过 $L$ 级数将和式 (36.6.15) 解析延拓到 $bb(C)$：
$
L(s, chi) = sum_(n=1)^infinity frac(chi(n),n^s)
$
其中 $s in bb(C)$ 且 $op("Re") s > 1$。对它的一般研究构成了本书第三部分的核心内容。在这里，我们只需注意到 $L(2, chi) = 2L(pi/4) = 0.915965 dots$，所以
$
op("vol")(diamond) = op("vol")(Gamma backslash H^3) = frac(1,3) L(2, chi) = 0.30532 dots
$
更一般地，宾尼群的商空间体积与相应虚域的一个 $L$ 值有关；我们将在第 39 章进一步探讨这一主题。

== 习题

#exer("36.1")[设 $z in H^3$ 且 $g = mat(a, b; c, d) in op("PSL")_2(bb(C))$。证明
$
(a z + b)(c z + d)^(-1) = (z c + d)^(-1)(z a + b).
$]

#exer("36.2")[▷ 以原点为圆心、半径为 $r$ 的圆上的反演定义为映射
$
z mapsto r^2 overline(z)/abs(z)^2 = r^2/z,
$
如图 36.6.16 所示。

#fig("36.6.16")[以 $r$ 为半径的圆上的反演]

在此映射下，$0 mapsto infinity$ 且 $infinity mapsto 0$，因此得到一个反全纯映射 $bb(P)^1(bb(C))$。关于 $bb(C)$ 中一条直线的反演就是关于该直线的反射。验证 $op("PSL")_2(bb(C))$ 中每个元素都可以写成至多四个关于 $bb(C)$ 中圆或直线的反演的复合（等价地，通过立体投影，这些反演对应于 $bb(P)^1(bb(C))$ 中的圆）。]

#exer("36.3")[▷ 验证 $op("SL")_2(bb(C))$ 在 $H^3 subset.eq H$ 上的作用满足式 (36.2.3)。]

#exer("36.4")[▷ 设 $g = mat(0, -1; 1, 0) in op("SL")_2(bb(C))$。证明 $g$ 在 $H^3$ 上的作用为
$
g z = frac(1,norm(z)^2)(-x + y j)
$
其中 $norm(z)^2 = abs(x)^2 + y^2$，并证明 $g$ 是双曲等距变换。]

#exer("36.5")[设 $Gamma le op("PSL")_2(bb(C))$ 是一个子群（赋予子空间拓扑）。证明 $Gamma$ 在 $H^3$ 上的作用是游荡作用，当且仅当 $Gamma$ 是离散的（参见命题 34.7.2）。]

#exer("36.6")[证明命题 36.6.2 中的约化算法以与习题 35.4 对 $bb(Z)$ 的处理类似的方式，恢复 $bb(Z)[i]$ 上的欧几里得算法。]

#exer("36.7")[▷ 考虑 $Gamma = op("PSL")_2(bb(Z)[i])$ 的基本集 $diamond$（式 (36.6.3)）。证明：若 $z, z' in diamond$ 且 $z in op("int")(diamond)$，并且 $z' = gamma z$（其中 $gamma in Gamma$），则 $gamma = 1$ 且 $z = z'$（参见引理 35.1.10）。]

#exer("36.8")[设 $omega = e^(2pi i/3) in bb(C)$。域 $bb(Q)(omega) = bb(Q)(sqrt(-3))$ 在范数下是欧几里得域，就像 $bb(Q)(i)$ 一样。给出群 $op("PSL")_2(bb(Z)[omega])$ 的基本域描述，使之类似于命题 36.6.2。[当且仅当 $d = -3, -4, -7, -8, -11$ 时，$d < 0$ 的域 $bb(Q)(sqrt(d))$ 是欧几里得域，因此对于这些情形也可以给出类似的论证，但难度逐渐增加。关于群表示，见 Fine [Fin89, §4.3]。]]

#exer("36.9")[▷ 考虑 $H^3$ 中的超平面平分面（参见习题 33.8）。设 $z_1, z_2 in H^3$ 且 $z_1 ne z_2$。令
$
H(z_1,z_2) = {z in H^3 : rho(z,z_1) le rho(z,z_2)}
$
为到 $z_1$ 和 $z_2$ 距离相等或更接近 $z_1$ 的点的轨迹，并令
$
L(z_1,z_2) = op("bd") H(z_1,z_2).
$
证明 $H(z_1,z_2)$ 是凸半空间（即对其中任意两点，它们之间的测地线段都包含在该半空间内），并且
$
L(z_1,z_2) = {z in H^3 : rho(z,z_1) = rho(z,z_2)}
$
是测地线，且等于连接 $z_1$ 与 $z_2$ 的测地线段的垂直平分线。]

#exer("36.10")[利用倍角公式证明 Lobachevsky 函数 $L(theta)$ 的倍增公式，已知 $L(pi/2) = 0$。]

#exer("36.11")[▷ 本题中，我们证明傅里叶展开式
#eqn("36.6.17")[$L(theta) = sum_(n=1)^infinity frac(sin(2n theta),2n^2).$]

(a) 定义二对数函数
$
L i_2(z) = sum_(n=1)^infinity frac(z^n,n^2);
$
证明当 $abs(z) < 1$ 时该级数收敛，并且
$
L i_2(z) = -integral_0^z frac(log(1-w),w) d w.
$

(b) 证明
#eqn("36.6.18")[$2i L(theta) = L i_2(e^(2i theta)) - frac(pi^2,6) + pi theta - theta^2.$]
[提示：对 $0 < theta < pi$ 两边求导，再利用 $theta arrow.r 0$ 时的极限值，计算 $L i_2(1) = pi^2/6$。]

(c) 对式 (36.6.18) 取虚部，证明式 (36.6.17)。]

#exer("36.12")[▷ 如式 (36.5.19) 所示，对 $k ge 0$ 定义 $B_k in bb(Q)$，使得
#eqn("36.6.19")[$frac(x,e^x - 1) = sum_(k=0)^infinity B_k frac(x^k,k!) = 1 - frac(x,2) + frac(x^2,12) - frac(x^4,720) + dots.$]

(a) 在式 (36.6.19) 中代入 $x = 2i z$，得到
$
z cot z = 1 + sum_(k=2)^infinity B_k frac((2i z)^k,k!).
$

(b) 对 (a) 积分两次，证明
$
L(theta) = theta (1 - log abs(2theta)) + sum_(n=1)^infinity frac(abs(B_(2n))(2theta)^(2n+1),4n(2n+1)!).
$
[另见习题 40.3。]]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议（http://creativecommons.org/licenses/by-nc/4.0/）授权。该协议允许任何非商业性使用、共享、改编、分发及以任何媒介或格式复制本章内容，但须适当注明原作者和来源，提供知识共享许可协议的链接，并说明是否作出修改。

除非材料的致谢说明另有注明，本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中。如果某项材料不在本章的知识共享许可协议范围内，而你拟进行的使用又不受法律法规许可，或超出许可范围，则须直接向版权持有人取得许可。
