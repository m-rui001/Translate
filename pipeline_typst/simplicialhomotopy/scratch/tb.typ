#import "../template.typ": *
$ f : {1, dots.c, k} -> {1, dots.c, n} $
为把第 $i$ 块中每个元素送到数 $i$ 的映射，则把这同态记作 $f^* : Sigma_n -> Sigma_k$。于是映射 $gamma$ 可以描述为群 $Sigma_k$ 中的乘积：
$ gamma(sigma, tau_1, dots.c, tau_n) = f^* sigma dot "block"(tau_1, dots.c, tau_n) = "block"(tau_1, dots.c, tau_n) dot f^* sigma. $
现在映射 $N(E gamma)$ 给出所需的操作子复合。$Sigma_n$ 在 $E Sigma_n$ 上的作用如上所述，容易验证它们以所需方式与操作子复合相容。这样得到单纯与拓扑操作子 $"BE"_(Delta)$ 与 $"BE"_"Top"，其中