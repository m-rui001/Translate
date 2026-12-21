#import "../template.typ": *
#import "../cetzfigs.typ": cetz13

= 第一部分　曲线

= 第 1 章　ℝⁿ 中的曲线

许多有趣的曲线（例如“8”字形曲线）都有自交点，因此把曲线定义为 $RR^n$ 中某种特殊子集并非好主意。直观上，曲线是运动点的轨迹（即可以“参数化”描绘出来的对象）（参见图 1.1）。

#fig("1.1", [曲线可以描述为质点在空间中运动的轨迹。质点在时刻 $x$ 的位置由 $gamma (x)$ 给出。], width: 72%)

== 1.1　ℝⁿ 中的曲线是什么？

#defn("1.1")[
  曲线是光滑映射 $gamma : [a,b] -> RR^n$，使得其速度向量 $gamma'(x)$ 处处不为零，即
  $ gamma'(x) != 0 $
  对所有 $x in [a,b]$ 成立。
]

#remark("1.2")[
  若 $M subset RR^n$ 是任意子集，则称映射 $f : M -> RR^k$ 为*光滑的*（或 $C^infinity$），如果存在开集 $U subset RR^n$ 满足 $M subset U$，以及无限次可微映射 $tilde(f) : U -> RR^k$，使得 $f = tilde(f)|_M$（参见附录 A.1）。曲线的定义域也可以取开区间、半开区间，甚至有限个区间的并，而不必是闭区间 $[a,b]$。唯一可能产生的问题是这样一来光滑函数的积分未必总有定义。在本书的所有应用中，我们都可以坚持使用闭区间。
]

#defn("1.3")[
  若曲线 $gamma : [a,b] -> RR^n$ 可以延拓为周期为 $b-a$ 的光滑映射 $tilde(gamma) : RR -> RR^n$，即满足
  $ tilde(gamma)(x + (b-a)) = tilde(gamma)(x) $
  对所有 $x in RR$ 成立，则称 $gamma$ 是*闭曲线*。
]

#example("1.4")[
  #romlist(
    [
      四分之一圆是一条曲线：
      $ gamma : [-1/sqrt(2), 1/sqrt(2)] -> RR^2, quad gamma(x) = vec(t, sqrt(1 - x^2)). $
    ],
    [
      四分之一圆的另一种参数表示也是一条曲线：
      $ gamma : [pi/4, (3 pi)/4] -> RR^2, quad gamma(x) = vec(cos x, sin x). $
    ],
    [
      整个圆
      $ gamma : [0, 2 pi] -> RR^2, quad gamma(x) = vec(cos x, sin x) $
      是一条周期为 $2 pi$ 的闭曲线。它可以延拓为
      $ tilde(gamma) : RR -> RR^2, quad gamma(x) = vec(cos x, sin x). $
    ],
    [
      螺旋线是一条曲线：
      $ gamma : [a,b] -> RR^3, quad gamma(x) = vec(cos x, sin x, x). $
    ],
    [
      笛卡尔叶形线（见图 1.2）是一条曲线：
      $ gamma : [a,b] -> RR^2, quad gamma(t) = vec(x^3 - 4x, x^2 - 4) $
      从而
      $ gamma'(t) = vec(3x^2 - 4, 2x). $
    ],
    [
      尼尔抛物线（见图 1.2）由
      $ gamma : [a,b] -> RR^2, quad gamma(t) = vec(x^3, x^2). $
      给出。若 $0 in [a,b]$，它就不是曲线，因为在 $t=0$ 处
      $ gamma'(0) = vec(0, 0). $
    ],
  )
]

#fig("1.2", [圆（左）、笛卡尔叶形线（中）与尼尔抛物线（右）。], width: 78%)

就几何而言，我们沿曲线行进的速度并不真正重要，用于参数化的具体时间区间 $[a,b]$ 也不重要。不过，我们总假定曲线是有向的，因此关心沿曲线行进的方向。这意味着我们只对曲线在保定向重新参数化下保持不变的性质感兴趣（见图 1.3）。

#figc("1.3", [曲线的重新参数化由一个严格递增、导数处处不为零且把 $[c,d]$ 映到 $[a,b]$ 上的函数给出。], cetz13(), width: 58%)

#defn("1.5")[
  设 $gamma : [a,b] -> RR^n$ 与 $tilde(gamma) : [c,d] -> RR^n$ 是两条曲线。若存在双射光滑映射 $phi : [c,d] -> [a,b]$，使得对所有 $x in [c,d]$ 都有 $phi'(x) > 0$，并且 $tilde(gamma) = gamma compose phi$，则称 $tilde(gamma)$ 是 $gamma$ 的*保定向重新参数化*。
]

#example("1.6")[
  对于例 1.4 (i) 中的曲线 $gamma$ 与例 1.4 (ii) 中的 $tilde(gamma)$，我们有 $tilde(gamma) = gamma compose phi$，其中
  $ phi : [pi/4, (3 pi)/4] -> [-1/sqrt(2), 1/sqrt(2)], quad phi(x) = cos x. $
]

#remark("1.7")[
  保定向重新参数化是 $RR^n$ 中曲线集合上的等价关系。虽然我们最终只关心同一等价类中所有曲线共有的性质，但具体计算时仍总是取该等价类中的一个代表曲线 $gamma$。
]

== 1.2　长度与弧长

能够赋予一条曲线整体的最简单的数值量是它的长度。

#defn("1.8")[
  设 $gamma : [a,b] -> RR^n$ 是曲线。则函数
  $ v : [a,b] -> RR, quad t |-> |gamma'(t)| $
  称为 $gamma$ 的*速度*，而
  $ cal(L)(gamma) := integral_a^b v $
  称为 $gamma$ 的*长度*。
]

曲线的长度在重新参数化下不变：

#thm("1.9")[
  设 $gamma : [a,b] -> RR^n$ 与 $tilde(gamma) : [c,d] -> RR^n$ 是两条曲线，且存在微分同胚 $phi : [c,d] -> [a,b]$ 使得 $tilde(gamma) = gamma compose phi$。则 $gamma$ 与 $tilde(gamma)$ 具有相同的长度。
]

#proofbox[
  由变量代换公式，我们有
  $ cal(L)(tilde(gamma)) = integral_c^d |(gamma compose phi)'| = integral_c^d |gamma' compose phi| phi' = integral_a^b |gamma'| = cal(L)(gamma). $
  #h(1fr) □
]

#example("1.10")[
  #romlist(
    [
      对于半圆 $gamma : [0, pi] -> RR^2$，
      $ gamma(x) = vec(cos x, sin x), $
      有 $|gamma'| = 1$，因此 $cal(L)(gamma) = pi$。
    ],
    [
      线段 $gamma : [a,b] -> RR^2$，
      $ gamma(x) = vec(x, 0) $
      的长度为 $cal(L)(gamma) = b - a$。
    ],
  )
]

#defn("1.11")[
  $RR^n$ 的*刚体运动*是指形如
  $ g(bold(y)) = A bold(y) + bold(b) $
  的映射 $g : RR^n -> RR^n$，其中 $A in O(n)$ 是正交矩阵，$bold(b) in RR^n$ 是向量。
]

刚体运动正是保持点之间距离不变的环境空间 $RR^n$ 的变换。仅相差一个刚体运动的两形状称为*全等的*。与把曲线视为空间中运动质点轨迹的物理直觉相符，曲线长度在刚体运动下不变：

#thm("1.12")[
  设 $gamma : [a,b] -> RR^n$ 是曲线，$g : RR^n -> RR^n$ 是刚体运动。则
  $ cal(L)(g compose gamma) = cal(L)(gamma). $
]

#proofbox[
  对 $tilde(gamma) = g compose gamma$，有 $tilde(gamma) = A gamma + bold(b)$，且 $tilde(gamma)' = A gamma'$。因此
  $ cal(L)(tilde(gamma)) = integral_a^b |A gamma'| = integral_a^b |gamma'| = cal(L)(gamma). $
  #h(1fr) □
]

#defn("1.13")[
  设 $gamma : [a,b] -> RR^n$ 是曲线。则函数
  $ s : [a,b] -> RR, quad s(t) := cal(L)(gamma|_([a,t])) = integral_a^t |gamma'| $
  称为 $gamma$ 的*弧长函数*（或*弧长坐标*）。
]

不过在大多数情形下，弧长函数 $s$ 本身不如它的导数——速度 $s' = v = |gamma'|$——有用。只利用 $v$ 而不利用 $s$，我们就能定义关于弧长的导数：

#defn("1.14")[
  设 $gamma : [a,b] -> RR^n$ 是曲线，$v = |gamma'|$ 是它的速度。设 $g : [a,b] -> RR^k$ 是光滑函数。则定义 $g$ 关于弧长的导数为函数
  $ (d g)/(d s) := (g')/v, $
  并定义 $g$ 关于弧长的积分为
  $ integral_a^b g d s := integral_a^b g v. $
]

#remark("1.15")[
  等到我们在第 7.2 节学习了 1-形式之后，就可以把 $d s$ 解释为 $[a,b]$ 上的 1-形式，并把 $(d g)/(d s)$ 解释为 1-形式的商，正如莱布尼茨当年所梦想的那样。目前，它们只是 $[a,b]$ 上取值于 $RR^k$ 的函数。
]

#thm("1.16")[
  曲线 $gamma : [a,b] -> RR^n$ 的弧长函数 $s : [a,b] -> RR$ 是区间 $[a,b]$ 到区间 $[0,L]$（其中 $L = cal(L)(gamma)$）上的保定向微分同胚。重新参数化
  $ tilde(gamma) : [0,L] -> RR^n, quad tilde(gamma) = gamma compose s^(-1) $
  具有单位速度，即 $|tilde(gamma)'| = 1$。
]

#remark("1.17")[
  在曲线文献中，通常习惯直接假定所研究的曲线具有单位速度，常说它们“按弧长参数化”。本书不这样做，理由如下：
  #romlist(
    [利用定义 1.14 中关于弧长的导数，我们可以得到与单位速度曲线情形同样优美的公式，而无需真正改变参数化。],
    [处理长度变化的单参数曲线族 $t |-> gamma_t$ 时，不能假定所有曲线 $gamma_t$ 都按单位速度参数化。因此在这种情形下，无论如何都必须使用对任意曲线仍然成立的公式。],
    [在曲面的语境中，没有与曲线单位速度参数化明显对应的概念。因此，习惯性地依赖单位速度参数化，会使曲面理论看起来比实际与曲线理论的差异更大。],
  )
]

== 1.3　单位切向量与弯曲能量

#defn("1.18")[
  对于曲线 $gamma : [a,b] -> RR^n$，归一化速度向量场
  $ T : [a,b] -> S^(n-1), quad T = (d gamma)/(d s) = (gamma')/(|gamma'|) $
  称为 $gamma$ 的*单位切向量场*。
]

除长度之外，能够赋予曲线整体的最重要数值量是它的弯曲能量：

#defn("1.19")[
  设 $T$ 是曲线 $gamma : [a,b] -> RR^n$ 的单位切向量场。则
  $ cal(B)(gamma) = 1/2 integral_a^b chevron.l (d T)/(d s), (d T)/(d s) chevron.r d s $
  称为 $gamma$ 的*弯曲能量*。
]

弯曲能量在保定向重新参数化下不变。这一名称来自如下物理图像：

设想一根由某种弹性材料制成的细圆柱杆，长度为 $L$、半径为 $epsilon$。我们把圆柱弯成一条长度为 $L$ 的曲线 $gamma$ 的形状。在弯曲过程中，要确保不对圆柱施加任何扭转——例如把圆柱放入形状为 $gamma$ 的空心管中，让它在管内自由退扭（见图 1.4）。那么在 $epsilon -> 0$ 的极限下，把最初笔直的杆变成新形状所需的能量将与 $cal(B)(gamma)$ 成正比。

#fig("1.4", [一根杆被弯成曲线的形状，然后固定在一个瓷壳中；杆在保持形状的同时可以在壳内退扭。], width: 80%)

在后续章节中，我们将弄清楚：若把曲线在端点附近固定，而在其余部分任其极小化弯曲能量，会得到怎样的曲线（参见图 2.3）。我们还将找到处理扭转的方法。
