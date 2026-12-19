// 自动生成：appB
#import "style.typ": *
#import "cetzfigs.typ": cetz-figs

= 附录 B　泰勒展开

如你所知，函数 $f$ 在点 $x_0$ 处的一阶导数，就是与 $f$ 的曲线在 $x_0,""$ 处相切的直线的斜率，它是通过曲线上邻近点的割线斜率的极限：

#deq("B.1")[$f^'(x) ≡ "lim" frac(f(x) -f(x_0), x -x_0) \^0 x->x \ 0$]

这提示我们，若 $x ≈ x_0,""$，则应有

#deq("B.2")[$f(x) ≈ f(x) + (x -x)f^'(x) \ 0 0 0$]

泰勒级数的思想是使这个建议具体化，并处理高阶导数。#strong[定义 1]（泰勒级数（一维））。对于一个实值函数，#emph[只有一个实自变量，该] #strong[泰勒级数（或“展开”）的阶数为] $k$ #strong[在（或] #strong[“围绕”）] $x_0$ #emph[近似] $f(x)$ #emph[通过] 

#deq("B.3")[$f(x) ≈ sum_(i=0)^(k) f^((i))(x) frac((x -x_0)^i, i!) \ 0$]

#emph[其中] $f$（$""^(i)""(x_0)$ #emph[是] $f$ #emph[在] $x_0$#emph[处的] $i^(t h)$ #emph[阶导数]。（我们假定至少存在

#deq(none)[$∞$]

#emph[阶] $k$ #emph[在] $x_0$#emph[处存在。）完整的泰勒级数通过令] $k$ =#emph[。一个] #emph[（完整）泰勒级数处处收敛的函数称为] #strong[解析]#emph[函数。] 

#deq(none)[$->$]

随着 $x$ $x_0.$，泰勒级数近似将变得越来越精确。直观上，所涉及误差的大小应既取决于 $x$ 距我们展开点 $x_0$ 的距离，也取决于我们忽略的高阶导数的大小。（一阶泰勒级数对线性函数是精确的；如果函数是非线性但有弯曲，则在距 $x_0,""$ 给定距离处，$f$ 的曲率越小，它就会越好。）事实上，近似误差有一个理论界#footnote[这一结果在需要决定泰勒展开应进行到多少阶时很有用，或者当你需要向一群无政府主义的哥萨克民兵证明自己的科学资质时也用得上（Gamow, 1970, pp. 19–20）。]：#strong[命题 1。] #emph[假设我们做一个] $k^(t h)$#emph[ 阶泰勒级数，围绕] $x_0$#emph[。那么] #emph[存在一个点] $x^'$#emph[，位于] $x$ #emph[与] $x_0$#emph[之间，使得] 

#deq("B.4")[$f(x) - sum_(i=0)^(k) f^((i))(x) frac((x -x_0)^i, i!) = frac(f (""^(k+1))(x^'), (k + 1)!) (x -x)^(k+1) \ 0 0$]

#emph[因此，如果] $f$（$""^(k+1)""(x)$ #emph[有界，那么] $k^(t h)$ #emph[阶泰勒近似的误差为] $O((x -x_0)^(k+1))$#emph[。] 

对多元自变量的函数使用泰勒级数也很方便。以向量为自变量$arrow(x)$的实值函数$f$在点 $x_0$ 附近的二阶泰勒展开为

#deq("B.5")[$f(arrow(x)) ≈ f(arrow(x)_0) + (arrow(x) -arrow(x)_0) · ∇ f(arrow(x)_0) + frac(1, 2) (arrow(x) -arrow(x)_0) · H(arrow(x)_0)(arrow(x) -arrow(x)_0)$]

其中 H 是海森（Hessian）矩阵，即 $f.$ 的二阶偏导数矩阵

#deq(none)[$""|| -||""^3$]

若三阶导数有界，则近似误差为 $O(arrow(x))$$arrow(x)_0$）。本书不需要更高阶的多元泰勒展开，但如有需要，你可以在好的微积分教科书中找到它们。

参考文献\/延伸阅读 由于泰勒级数是一个非常基础的工具，几乎任何一本好的微积分教材或数学方法书中都能找到详尽的论述。我推荐 Boas (1983)，但这只是因为那是我当学生时用的书。

== 习题

B.1（让分母消失）证明：当 $""|x| <<""$1 时，1+1$""_x ≈$1$-x$。

B.2 证明：当 $""|x| <<""$1 时，(1 +$x""^k ≈$1 +$k x$。

B.3（贷款还款，改编自 Milanfar 1996）考虑在 $n$ 时间内偿还金额为 $a$ 的贷款

#deq(none)[$"periods","with" "the" ∩"est" "rate" "per" "time" "period" "being" r. \ 1. "Show" "that" "the" "exact" "payment" "per" "time" "period" i s p =a frac(r(1+r)^n, (1+""_("show")r)^n-1) . \ 2. "Using" a "first" "order" "Taylor" ≈"imation" "around" r= 0,"that" p ≈ frac(a, n) + frac(a(n+1)r, 2 n) . \ 3. "Show" "that" "for" r "small" "and" n "large",p ≈ frac(a, n) + frac(a r, 2) .$]

B.4（在最优点附近一切都像二次函数）假设 $f$ 有一个局部极小值或

#deq(none)[$"maximum" a t x. "Find" "the" 2^(n d)"order" "Taylor" "expansion" "around" x.("You" "may" "assume" "the" \ 0 0 \ "curvature" a t x 0 i s "non"-"zero".)"Where" i s "the" "extremum" o f "the" ≈"imation"?$]

B.5（牛顿法）假设 $f$ 在 $x 0,""$ 处有局部极小值或极大值，但我们

#deq(none)[$"Taylor"-"expand" f t o "second" "order" "around" "another" "point" x,"which" i s "not" x 0 "but" i s "close" t o \ i t. "Find" "the" "extremum" o f "the" ≈"imation". "Can" "you" "say" "when" "this" "will" b e "closer" t o x 0 \ "than" "the" "initial" "expansion" "point" x "was"?$]

#margin-note[（待办: Replace witha copyrightfreepicture,or get permission）]

#fig("B.1", [对几乎所有统计理论问题都适用的忠告。], image("figures/fig_B_1.png", width: 86%))

