#import "../template.typ": *

= 附录 A　若干技术细节

== A.1　光滑映射

可微映射 $f : U -> RR^n$ 的标准定义要求 $U$ 是 $RR^k$ 的开子集。这样的 $f$ 称为*光滑的*，如果其所有分量函数的所有高阶偏导数
$ (partial^m f_i)/(partial x_(j_1) dots.c partial x_(j_m)) $
都存在。

另一方面，我们希望把 $RR^n$ 中的曲线定义为定义在闭区间 $[a,b] subset RR$ 上的某些光滑映射 $gamma : [a,b] -> RR^n$。类似地，我们希望用 $RR^2$ 中某类紧子集 $M$ 作为曲面 $f : M -> RR^n$ 的定义域。因此必须处理更一般的定义域：

#defn("A.1")[
  设 $U subset RR^k$ 是开集，$M := overline(U)$ 是其闭包。则函数 $f : M -> RR^n$ 称为*光滑的*，若存在开集 $tilde(U) subset RR^n$ 满足 $M subset tilde(U)$，以及光滑函数 $tilde(f) : tilde(U) -> RR^n$，使得
  $ tilde(f)|_M = f. $
  对 $x in M$，定义
  $ (partial^m f_i)/(partial x_(j_1) dots.c partial x_(j_m)) := (partial^m tilde(f)_i)/(partial x_(j_1) dots.c partial x_(j_m)). $
]

为使这个定义有意义，必须验证 $f$ 的高阶偏导数定义良好：

#thm("A.2")[
  定义 A.1 中定义的 $f$ 的高阶偏导数与 $tilde(U)$ 的选取以及 $f$ 到 $tilde(U)$ 的延拓 $tilde(f)$ 无关。
]

#proofbox[
  因为 $M$ 的每个点 $x in M$ 都是点 $y in U$ 的极限点，且 $tilde(f)$ 的偏导数连续，我们有
  $ (partial^m tilde(f)_i)/(partial x_(j_1) dots.c partial x_(j_m))(x) = lim_(y -> x, y in U) (partial^m tilde(f))/(partial x_(j_1) dots.c partial x_(j_m))(y) = lim_(y -> x, y in U) (partial^m f)/(partial x_(j_1) dots.c partial x_(j_m))(y). $
  #h(1fr) □
]

讨论曲线或曲面的重新参数化时，我们使用如下概念：

#defn("A.3")[
  设 $M, tilde(M) subset RR^k$ 是两个子集，分别是开子集 $U, tilde(U) subset RR^n$ 的闭包。则光滑映射 $f : M -> tilde(M)$ 称为*微分同胚*，若它是双射且其逆 $f^(-1) : tilde(M) -> M$ 也光滑。
]

== A.2　函数工具箱

本书若干处需要构造所谓的*隆起函数*，即 $RR^k$ 上的非负光滑函数，它在给定点的一个小邻域外为零，但在该点处不为零。

#defn("A.4")[
  设 $f : A -> RR$ 是定义在 $A subset RR^k$ 上的函数。则 $f$ 的*支集*定义为
  $ "supp" f := {x in RR^k | forall epsilon > 0 exists y in A "使得" |y - x| < epsilon "且" f(y) != 0}. $
]

下面的定理容易证明。

#thm("A.5")[
  若 $f : U -> RR$ 是开集 $U subset RR^k$ 上的光滑函数，且 $"supp" f subset U$，则 $f$ 可以延拓为光滑函数 $tilde(f) : RR^k -> RR$，定义如下：
  $ tilde(f)(x) := cases(f(x) & "当" x in U, 0 & "当" x in.not U). $
]

构造支集包含在给定开集 $U subset RR^k$ 中的函数的基本构件，是由
$ f(x) = cases(0 & "当" x <= 0, e^(-1/x) & "当" x > 0) $
给出的函数 $f : RR -> RR$。显然，$f$ 在所有点 $x != 0$ 处光滑。不难验证它在 $x = 0$ 处也光滑。图 A.1 给出了 $f$ 的图像。

#fig("A.1", [光滑函数 $f : RR -> RR$，当 $x < 0$ 时 $f(x) = 0$。], width: 64%)

工具箱中的第二个函数是由
$ g(x) = f(1 - x^2) = cases(0 & "当" |x| >= 1, e^(-1/(1 - x^2)) & "当" |x| < 1) $
给出的所谓*隆起函数* $g : RR -> RR$。作为光滑函数的复合，$g$ 也光滑（见图 A.2）。

#fig("A.2", [隆起函数 $g : RR -> RR$。], width: 64%)

$g$ 的其他版本，如
$ tilde(g)(x) = g(epsilon(x - x_0)), $
可以调整到只在任意指定的区间内非零。工具箱中的另一个函数是由
$ h(x) = integral_(-1)^x g $
给出的 $h : RR -> RR$，以及像上面 $tilde(g)$ 那样作平移与缩放的 $h$ 的变体。

最后，我们需要多变量的隆起函数（见图 A.3），例如由
$ hat(g)(x) = f(1 - ||x||^2) $
给出的函数 $hat(g) : RR^k -> RR$。

#fig("A.3", [$RR^2$ 上的隆起函数 $hat(g)$。], width: 58%)
