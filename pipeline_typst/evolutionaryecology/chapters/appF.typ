#import "../template.typ": *
#import "../figures.typ": *

#apphead("F", [习题答案])

#exerline("2–1", [2701])
#exerline("2–2", [$-36$])
#exerline("2–3", [$37 slash 39$])
#exerline("2–4", [$0.94871794871795$])
#exerline("2–5", [2889])
#exerline("2–6", [$pi, 4 pi, 9 pi, 16 pi$ 和 $25 pi$。])
#exerline("2–7", [])
#maple[
```text
> expand((x-2)*(x+4)*(x-5));
3
2
x
- 3 x
- 18 x + 40
```
]
#exerline("2–8", [])
#maple[
```text
> factor(24 + x^4 - 10*x^3 + 35*x^2 - 50*x);
(x - 1) (x - 2) (x - 3) (x - 4)
```
]
#exerline("2–10", [Maple 命令是 `plot(x^(1/3), x=0..1)`。这个函数的描述留给你。])
#exerline("2–11", [Maple 命令是 `plot(1 - exp(-x), x=0..1)`。])
#exerline("2–12", [])
#maple[
```text
> solve(1-exp(-x) = 1/2, x);
ln(2)
```
]
#exerline("2–13", [有几种方式写这个过程，其中一种是：])
#maple[
```text
g := proc(x)
1 - exp(-x);
end proc;
```
]

#exerline("3–1", [])
#maple[
```text
> simplify(diff(k*x^n, x));
(n - 1)
k x
n
> simplify(diff(log(x), x));
1/x
> simplify(diff(exp(k*x), x));
k exp(k x)
> simplify(diff(f(x) + g(x), x));
d/dx f(x) + d/dx g(x)
> simplify(diff(f(x) * g(x), x));
(d/dx f(x)) g(x) + f(x) (d/dx g(x))
> simplify(diff(f(x) / g(x), x));
((d/dx f(x)) g(x) - f(x) (d/dx g(x))) / g(x)^2
> simplify(diff(f(g(x)), x));
D(f)(g(x)) D(g)(x)
```
]

#exerline("3–2", [$d f slash d x = 0$])
#exerline("3–3", [$d f slash d x = a$])
#exerline("3–4", [$d f slash d x = 2 a x$])
#exerline("3–5", [$d f slash d x = 3 a x^2$])
#exerline("3–6", [$d f slash d x = 0 + b + 2 c x + 3 d x^2$])
#exerline("3–7", [0])
#exerline("3–8", [3])
#exerline("3–9", [$3 - 6x$])
#exerline("3–10", [$3 - 6x$（你能看出为什么这个导数与上一个相同吗？）])
#exerline("3–11", [$9 e^(3x)$])
#exerline("3–12", [$1 slash x$])
#exerline("3–13", [])
#maple[
```text
> simplify(diff( (3 + 4*x - 5*x^2)/(x^2 + exp(x)), x));
2
2
-4 x
+ exp(x) - 14 x exp(x) - 6 x + 5 x
exp(x)
------------------------------------------------
2
2
(x
+ exp(x))
```
]

#exerline("4–1", [群体中有 $N P_(11)$ 个基因型为 $A_1 A_1$ 的个体和 $N P_(12)$ 个基因型为 $A_1 A_2$ 的个体。前者每个携带两个 $A_1$ 拷贝，后者每个携带一个。因此 $A_1$ 拷贝总数为 $2 N P_(11) + N P_(12)$。除以 $2N$（基因总数）便得到 $A_1$ 在群体中的相对频率：$p = P_(11) + 1/2 P_(12)$。])
#exerline("4–2", [当 $w_(11) = w_(12) = 1$、$w_(22) = 0.8$（因此 $A_1$ 为显性）时，$Delta p(0.1) = .01933174224$，而 $Delta p(0.9) = .001803607214$。因此，显性等位基因稀有（或等价地，隐性等位基因常见）时变化速率更快。])
#exerline("4–3", [用方程 4.1 定义 `p2`、用方程 4.2 定义 `dp` 后，我输入 `simplify(p2 - p - dp);`，Maple 的回答是 `0`。])
#exerline("4–4", [计算非常简单：])
$ w_1 - w_2 = p w_(11) + q w_(12) - q w_(22) - p w_(12) = p(w_(11) - w_(12)) + q(w_(12) - w_(22)) $

#exerline("4–5", [首先输入 $w_1$ 和 $w_2$ 的公式以及三个基因型适应度，然后计算：])
#maple[
```text
> subs(p=0.1, w1 - w2);
.85
```
]
由于答案为正，等位基因 1 受到青睐。

#exerline("4–6", [])
#maple[
```text
> subs(p=0.1, w1 - w2);
-.35
```
]
现在差值为负，所以等位基因 2 受到青睐。

#exerline("4–7", [])
#maple[
```text
> solve(w1=w2, p);
.6666666667
```
]

#exerline("4–9", [按上面定义 `wbar` 后：])
#maple[
```text
> f := ((w11 - w12)*p + (w12 - w22)*q);
f := (w11 - w12) p + (w12 - w22) (1 - p)
> simplify(f - diff(wbar,p)/2);
0
```
]

#exerline("4–10", [在 0 和 1 处有不稳定平衡，在 $3 slash 4$ 处有稳定平衡。])
#exerline("4–13", [这只会得到 $3 slash 4$ 处的平衡。])

#exerline("5–1", [])
#maple[
```text
> f := x - 2*x*x;
2
f := x - 2 x
# One-liner sets derivative equal to 0 and solves
> solve(diff(f, x)=0, x);
1/4
# Substitute solution into 2nd derivative
> subs(x=1/4, diff(f, x, x));
-4
```
]
二阶导数为负，所以 $x = 1 slash 4$ 是局部最大值。

#exerline("5–2", [])
#maple[
```text
> f := x*exp(-x);
f := x exp(-x)
> solve(diff(f,x)=0, x);
1
> subs(x=1, diff(f,x,x));
-exp(-1)
```
]
二阶导数为负，所以 $x = 1$ 是局部最大值。

#exerline("5–3", [0.1281250000、0.1624310220、0.2033491664、0.6119042892 和 0.9999999989。])
#exerline("5–4", [0.1657303371、0.2489153132、0.3371758950、0.6574744675 和 0.7499999312。])

#exerline("5–5", [下面是计算 $1 slash i^2$ 的两种方法：])
#maple[
```text
> p := 1;
p := 1
> for i from 1 to 10 do p := p*1/(i*i) end do:
> p;
1/13168189440000
> # At this point, Maple thinks i=11.
You must unassign it
> # before using it in the product statement below.
> i := 'i';
i := i
> product(1/(i*i), i=1..10);
1/13168189440000
```
]

#exerline("5–6", [])
#maple[
```text
1  interface(echo=4);
2  # Using a for loop to calculate means, mean squares, and
3  # the mean cross product.
4
5  # Data
6  x := [3,2,12,12];
7  y := [6,8,4,8];
8
9  # Initialization
10 mx := 0;
11 my := 0;
12 mxx := 0;
13 myy := 0;
14 mxy := 0;
15
16 # n is the number of observations.
17 n := nops(x);
18
19 # Loop over data accumulating sums
20 for i from 1 to n do
21 mx := mx + x[i];
22 my := my + y[i];
23 mxx := mxx + x[i]*x[i];
24 myy := myy + y[i]*y[i];
25 mxy := mxy + x[i]*y[i];
26 end do:
27
28 # Turn sums into means
29 mx := mx/n;
30 my := my/n;
31 mxx := mxx/n;
32 myy := myy/n;
33 mxy := mxy/n;
34
35 print(mx,my,mxx,myy,mxy);
```
]

#exerline("6–1", [稳定平衡在 $x = 2$。顺便说一句，$x = 0$ 处还有一个不稳定平衡，只有通过解 $d w slash d x = 0$（使用方程 6.1）才会发现它。解 $d s(x) slash d x = s(x) slash x$ 或 $d log w slash d x = 0$ 可能更容易。你用哪种方法我都不在意。要证明 $x = 2$ 处的平衡稳定，需要计算 $w$（或 $log w$）的二阶导数，并在 $x = 2$ 处求值。这个导数为负，所以平衡稳定。在 Maple 中，计算 $d^2 w slash d x^2$ 用 `diff(w,x,x)`。])
#exerline("6–2", [唯一的正平衡是稳定的，位于 $x = 2.1462$。无论怎样处理这个问题，Maple 可能都会给出一个涉及所谓“LambertW”的答案。别担心，只需用 `evalf` 函数把答案换成浮点数。你可能会得到几个答案，但只有一个应为正；忽略负答案。])
#exerline("6–3", [下面是一个完成该习题的 Maple 程序：])
#maple[
```text
interface(echo=4);
# Definitions
w := b*s(x);
s := proc(x) (x-1)^(1/2) end proc;
T := 20;
# xsf is solution for standard Smith-Fretwell model
xsf := solve(diff(s(x), x) = s(x)/x, x);
# Definitions for sib rivalry model
constr := c*b^2 + (x-c)*b - T = 0;
c := 1;
# Solve constraint for b using positive root of quadratic formula
b := (-(x-c) + sqrt((x-c)^2 + 4*c*T))/(2*c);
# Solve for fitness maximum in sib rivalry model
xsr := solve(diff(log(w), x)=0, x);
# Print the two solutions side by side
evalf(xsf), evalf(xsr);
```
]
运行它，你会发现 Smith–Fretwell 模型下 $hat(x) = 2$，而同胞竞争模型下 $hat(x) = 6.16$。

#exerline("7–1", [一阶条件给出 $hat(x) = -1 + sqrt(2) approx 0.414$。在此点，二阶条件给出 $frac(d^2 ln w, d x^2) |_(x=hat(x)) = 1.707$。由于这个值为正，$hat(x)$ 不最大化适应度；事实上，它最小化适应度。])

#exerline("8–1", [我们关心两个图的左边缘，因为那里 $p_B = 1$、$p_A = 0$。在面板 1 中，该边缘处 $w_B > w_A$，所以结果 8.1 意味着策略 B 抵抗 A 的入侵。在面板 2 中，该边缘处 $w_A = w_B$，而边缘附近的点 $w_B > w_A$。因此结果 8.2 意味着 B 抵抗 A 的入侵。由于 A 和 B 是唯一可行的策略，每个图都意味着 B 能抵抗所有替代策略的入侵，因此是 ESS。])
#exerline("8–3", [在交点 $hat(p)_H$ 左侧，$w_H > w_D$。（这成立是因为 $V > V slash 2$。）在 $hat(p)_H$ 右侧，$w_H < w_D$，因为（在给定参数值下）$(V - C) slash 2 < 0$。])
#exerline("8–4", [平衡发生在两个适应度相等之处。在该点，$1 slash p_m = 2 slash (1 - p_m)$，这意味着 $p_m = 1 slash 3$。在你的图中，两条线应在这个值处相交。要点是：如果儿子昂贵，母亲应少生儿子。])

#exerline("9–1", [适应度之差为 $Pi(H, I) - Pi(D, I) = p(V - C) slash 2 + (1 - p)V - (1 - p)V slash 2 = V(p slash 2 + (1 - p) - (1 - p) slash 2) - C p slash 2 = V slash 2 - C p slash 2$，当 $V = C p$ 或 $p = V slash C$ 时它等于 0。])
#exerline("9–2", [假设某个混合策略 $J$ 以概率 $u$ 采用鹰、以概率 $1 - u$ 采用鸽。其收益为 $Pi(J, I) = u Pi(H, I) + (1 - u) Pi(D, I)$。但由于 $H$ 和 $D$ 面对 $I$ 的收益相同，我们可以用 $Pi(H, I)$ 替换 $Pi(D, I)$，得到 $Pi(J, I) = u Pi(H, I) + (1 - u) Pi(H, I) = Pi(H, I)$。因此，$J$、$H$ 和 $D$ 面对 $I$ 时的收益都相同。])
#exerline("9–3", [为计算猎物的最优响应函数，我们首先把两个纯策略的适应度写成 $x$ 的函数：$w_(W L) = -(1 - x) b$ 和 $w_(W R) = -x b$。因此猎物的平均适应度为 $w_2 = y w_(W L) + (1 - y) w_(W R) = -y(1 - x) b - (1 - y) x b = -y(1 - 2x) b - x b$。如果 $x < 1 slash 2$，那么 $w_2$ 随 $y$ 减小，所以 $y$ 的最优值为零；如果 $x > 1 slash 2$，那么 $y$ 的最优值为 1。])

#exerline("12–1", [$w = (1 slash 3) times (3 slash 2) + (2 slash 3) times (3 slash 4) = 1$。])
#exerline("12–2", [$x_0' = v$。])
#exerline("12–3", [亲代与后代之间性状值的平均差异，对等位基因 $A_1$ 为 $x_1' - x_1 = -u$，对等位基因 $A_0$ 为 $x_0' - x_0 = v$。因此 $EE[w_i (x_i' - x_i)] = -p u W_1 slash W + q v W_0 slash W$。根据 Price 方程，平均性状值变化等于这个量加上前一个模型中的协方差（方程 12.12）。因此 $Delta x = frac(p q (W_1 - W_0), W) + frac(q v W_0 - p u W_1, W)$。])
#exerline("12–4", [对于魅力模型，表如下：])
#grid(
  columns: (auto, auto, auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.32em,
  align: center,
  [*组分*], [$f_i$], [$x_i$], [$W_i$], [$w_i$],
  [有魅力], [$x$], [1], [$b$], [$x^(-1)$],
  [无魅力], [$1 - x$], [0], [0], [0],
)
#exerline("12–5", [用表中的数据，$x = 2.25$，$W = 2$，$EE[x_i w_i] = 2.375$，$Cov(x_i, w_i) = 0.125$。由于 $x_i' = x_i$，Price 方程中的第二项为零，$Delta x = 0.125$。])

#exerline("13–1", [当 $overline(p) = 0$ 或 $overline(p) = 1$ 时 $u - overline(p) = 0$；当 $0 < overline(p) < 1$ 时 $u - overline(p) > 0$。因此，在这个模型中，只要 $0 < overline(p) < 1$，汉密尔顿法则就给出 $overline(p)$ 增加的条件。])
#exerline("13–2", [在这个模型中，$u$ 化简为 $p(p - 3) slash (3 p^2 - 4 p - 1)$。当 $p$ 等于 0、$2 slash 3$ 或 1 时 $u - p = 0$。当 $0 < p < 2 slash 3$ 时为正，当 $2 slash 3 < p < 1$ 时为负。当汉密尔顿法则成立时，$p$ 将朝 $p = 2 slash 3$ 的平衡移动。])
#exerline("13–3", [存活率作为亲代投资的函数：])
#maple[
```text
> s := proc(x) 1 - exp(-(x-1)) end;
s := proc(x) 1-exp(-x+1) end
```
]
求 Smith–Fretwell 平衡——母亲控制的情形。（我们只关心正答案。）
#maple[
```text
> evalf(solve(diff(s(x), x) = s(x)/x, x));
-.8414056605, 2.146193221
```
]
现在考虑后代控制的情形，后代的操纵只使自身受益。
#maple[
```text
> evalf(solve(diff(s(x), x)
> = 0.5*s(x)/x, x));
-.3733745453, 2.923938750
```
]
注意 $2.9 > 2.1$，所以每个后代获得更多。现在假设同胞为半同胞，每个后代获得更多：
#maple[
```text
> evalf(solve(diff(s(x), x)
> = 0.25*s(x)/x, x));
-.1726105583, 3.780080782
```
]
#exerline("13–4", [以下继续习题 13–3 的答案。现在考虑后代操纵影响规模为 $m$ 的窝的情形。下面是需要解的方程：])
#maple[
```text
> eq := diff(s(x),x) = s(x)*(1 - 0.5^m)/x;
eq := exp(-x + 1)
m
(1 - exp(-x + 1)) (1 - .5 )
= ---------------------------
x
```
]
用 $m = 1$ 求解（即规模为 1 的窝）：
#maple[
```text
> evalf(solve(subs(m=1,eq), x));
-.3733745453, 2.923938750
```
]
这里我们假设 $r = 1 slash 2$，所以 $m = 1$ 的情形与上面的全同胞情形相同。接着是 $m = 5$：
#maple[
```text
> evalf(solve(subs(m=5,eq), x));
-.8102496257, 2.178174244
```
]
接着是 $m = 15$：
#maple[
```text
> evalf(solve(subs(m=15,eq), x));
-.8413751429, 2.146223739
```
]
受影响的同胞越多，最优点就越接近母亲控制在 2.146 处的最优点。当 $m = 100$ 时，答案与母亲控制几乎相同：
#maple[
```text
> evalf(solve(subs(m=100,eq), x));
-.8414056604, 2.146193221
```
]
总之，小窝导致胎儿最优点与母亲最优点之间出现差异；但当窝大时，这种差异消失。因此，我们应预期在窝小的物种中看到比窝大的物种更多的冲突。

#exerline("14–1", [这个问题可以重新表述为：什么 $t$ 值使 $e^(r t) = 2$？为解这个方程，两边取自然对数，然后除以 $r$。结果 $t_d = (ln 2) slash r approx 0.69 slash r$ 称为倍增时间。])
#exerline("14–2", [第一步是定义一个等于更新方程右边的变量：])
#maple[
```text
>#Set up renewal eqn:
> rh := sum('exp(-r*x)* l[x+1]*m[x+1]', x=0..10):
```
]
经过一些试验，我发现：
#maple[
```text
> evalf(subs(r=0.1,rh));
1.009415775
> evalf(subs(r=0.2,rh));
.6123337140
```
]
由于这些答案把 1 夹在中间，$r$ 必定位于 0.1 和 0.2 之间。然后我用 `fsolve` 更精确地求答案：
#maple[
```text
> rrenew := fsolve(rh=1,r, 0.1..0.2);
rrenew := .1018420077
```
]
这是由更新方程确定的增长率。它告诉我们，群体在每个时间单位中大约增长 10%。由于这些人口数据按 5 年间隔制表，这里的时间单位是五年。

#exerline("14–3", [上面定义的 `leslie` 过程可以再次使用。它给出的 Leslie 矩阵四舍五入到两位小数后如下：])
$ L = mat(delim: "[", 0, 0, 0.17, 0.52, 0.54, 0.49, 0.42, 0.18, 0.02, 0; 0.91, 0, 0, 0, 0, 0, 0, 0, 0, 0; 0, 0.96, 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0.94, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0.92, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0.91, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0.90, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0.89, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0.88, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0, 0.86, 0) $

#exerline("14–4", [我用 `Eigenvalues` 过程求 $lambda$ 和 $r$：])
#maple[
```text
> evals := Eigenvalues(L);
evals := 0, 0, 0, 0, 0, 0, 0, 0, 0,
1.107208535,
.3622041335 + .7317423441 I,
.3622041335 - .7317423441 I,
- .08682185875 + .7249856868 I,
- .08682185875 - .7249856868 I,
- .4966823304 + .3155985247 I,
- .4966823304 - .3155985247 I,
-.5600076923, -.1046007229, 0
> lambda := %[10];
lambda := 1.107208535
> rleslie := log(lambda);
rleslie := .1018420145
```
]
这个答案与从更新方程得到的结果几乎相同。

#exerline("14–5", [前面的习题表明，群体以每 5 年年龄区间 0.1 的指数速率增长。年增长率为其 $1 slash 5$，约为 0.02。群体每年以 2% 的速率增长。])

#exerline("15–1", [这个假设意味着 $N$ 增加会使所有女性的生育力按相同比例下降，无论年龄。许多其他假设也是可能的。例如，随着 $N$ 增加，生育力下降可能主要落在年长女性身上。我不知道关于这个问题的数据，所以很难判断哪个假设最合理。不过，我们可以试验不同的假设。如果所有假设都导致基本相同的答案，那么选择哪一个就不太重要。这称为*敏感性分析*。])
#exerline("15–2", [改变 $delta$ 的符号会改变不等式的方向。因此，不等式 15.6 变为 #eqn("F.1", $ frac(q, 1 - q) < frac(e^(-5 r) l_(45), 2 m_(40) l_(40)) $) 用黑猩猩数据，$r approx 0.0045$，所以这个不等式为 $frac(q, 1 - q) < frac(exp[-5 times 0.0045] times 0.1510, 2 times 0.5 times 0.2114) = 0.698$，即 $q < 0.41$。这个条件说，只要年长雌性的分娩死亡率低于 41%，黑猩猩的生育模式就能抵抗降低晚年生育力的突变。这个条件几乎肯定得到满足。])
#exerline("15–3", [密度依赖模型需要调整 $m_(40)$，它变为 $0.5 slash R_0$，其中 $R_0 = 1.1159$（见方程 15.9）。不等式 F.1 变为 $q slash (1 - q) < frac(0.1510 times 1.1159, 2 times 0.5 times 0.2114) = 0.797$，即 $q < 0.44$。这说，只要年长雌性的分娩死亡率低于 44%，黑猩猩的生育模式就能抵抗降低晚年生育力的突变。同样，很容易相信这个不等式得到满足。])
#exerline("15–4", [和以前一样，改变 $delta$ 的符号会改变不等式的方向。在不等式 15.13 中令 $r = 0$ 并反转不等号方向，得到 $gamma < 1$。如果这个条件得到满足，那么选择反对降低 45 岁女性生育力的突变。因此，黑猩猩模式是稳定的，如果对年轻女性生育力的边际效应小于对年长女性生育力的边际效应。回想人类模式是稳定的，如果对年轻女性的边际效应更大。从黑猩猩模式（无更年期）到人类模式的变化，会由任何提高 $gamma$ 值的东西引起——任何增强年长女性提高女儿生育力能力的因素。])
#exerline("15–5", [黑猩猩模式（无更年期）在 $beta < 2 phi$ 时稳定。换句话说，如果祖母对女儿生育力的效应小于她们通过生理权衡（以牺牲晚年存活为代价强调早期生育）能为自身提供收益的两倍，该模式就是稳定的。])

#exerline("C–1", [$overline(x) = 1/3 (0 times 0 + 1 times 2 + 2 times 1) = 4 slash 3$。])
#exerline("C–2", [在我们的数据集（2、1、1）中，有两个值为 1 的元素，总共有三个元素，所以 $p_1 = 2 slash 3$。类似地 $p_2 = 1 slash 3$。没有值为 0 的元素，所以 $p_0 = 0$。])
#exerline("C–3", [$overline(x) = 0 times 1 slash 10 + 1 times 2 slash 10 + 3 times 1 slash 10 + 4 times 4 slash 10 = 2 slash 10 + 3 slash 10 + 16 slash 10 = 21 slash 10 = 2.1$。])
#exerline("C–4", [$EE[3] = 3$。])
#exerline("C–5", [$EE[2X] = 10$。])
#exerline("C–6", [$EE[2X + 3Y] = 10 + 18 = 28$。])
#exerline("C–7", [$EE[a X + b Y^2] = a EE[X] + b EE[Y^2]$。])
#exerline("C–9", [均值和方差分别为 8.75 和 18.1875。])
#exerline("C–10", [首先，由方程 C.4，$EE[a X] = a EE[X]$。接着 $V[a X] = EE[(a X)^2] - EE[a X]^2 = EE[a^2 X^2] - a^2 EE[X]^2 = a^2 (EE[X^2] - EE[X]^2) = a^2 V[X]$。])
#exerline("C–11", [$overline(x) = 4 slash 3$，$overline(y) = 6 slash 3 = 2$，$Cov(x, y) = [(2 - 4 slash 3)(3 - 2) + (1 - 4 slash 3)(2 - 2) + (1 - 4 slash 3)(1 - 2)] slash 3 = [2 slash 3 + 0 + 1 slash 3] slash 3 = 1 slash 3$。])
