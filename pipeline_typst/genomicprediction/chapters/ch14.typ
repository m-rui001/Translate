// 第 14 章  Functional Regression
// 自动生成，请勿手改；修改 translated/ch14_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 14 章　函数型回归分析

== 14.1　函数线性回归分析的原理

具有标量响应(Y)和一个函数协变量(x(·))的一般函数线性回归模型定义为

#eqn("14.1")[$ Y = mu + integral_0^T x \( t \) beta \( t \) d t + epsilon.alt \, $]

其中 x(t) 和 β(t) 分别是中心化函数协变量和函数系数回归,ϵ 是随机误差,通常假设服从均值为 0、方差为 σ² 的正态分布。函数回归将线性回归模型的线性预测变量替换为系数函数 β(t) 与中心化协变量 x(t) 乘积的积分,这对应于连续的非延迟过程。

从模型的有限观测数中确定无限维 beta 系数 β(t) 是一项非常困难的任务。事实上,几乎总是可以找到误差等于 0 的满足模型的函数 β(t),并且存在无限多个给出相同预测的函数(Ramsay et al. 2009)。有几种过程可解决该问题(Cardot and Sarda 2006);其中一种基于基展开(Fourier、B 样条等),这里将采用并描述。

基展开解首先将 beta 系数函数 β(t) 表示为

#eqn("14.2")[$ beta \( t \) = sum_(l = 1)^(L_1) beta_l phi.alt_l \( t \) \, $]

其中 $phi.alt_l (dot)$, $l = 1, dots, L_1$, 是对应于函数空间基的前 $L_1$ 个元素的函数集合, $beta_l$ 是依赖于待表示函数的常数（Ramsay et al. 2009）。然后,通过假设 $beta(t)$ 的这种形式,模型（14.1）可表示为

#eqn(none)[$ Y = mu + sum_(l = 1)^(L_1) beta_l integral_0^T x \( t \) phi.alt_l \( t \) d t + epsilon.alt = mu + bold(x)^("T") bold(beta)_0 + epsilon.alt $]

#eqn("14.3")[$ = bold(x)^(* "T") bold(beta) + epsilon.alt \, $]

其中 $x^* = [1, x^"T"]^"T"$, $bold(x) = [x_1, dots, x_(L_1)]^"T"$, $x_l = integral_0^T x(t) phi.alt_l(t) dif t$, $l = 1, dots, L_1$。因此,如果 $y_i$（$i = 1, dots, n$）是模型（14.1）的独立观测,对应协变量函数 $x_i (dot)$（$i = 1, dots, n$）,则通过估计模型（14.3）中的参数获得 beta 系数函数的基展开解,然后在（14.2）中代入 $hat(bold(beta)) = [mu, hat(beta)_1, ..., hat(beta)_(L_1)]^"T"$ 获得 $beta(t)$ 的基于基的估计:

#eqn(none)[$ hat(beta) \( t \) = sum_(l = 1)^(L_1) hat(beta)_l phi.alt_l \( t \) . $]

当希望系数函数平滑时,一种更多控制的方法是通过使用粗糙度惩罚;它与高维基结合可以减少忽略某些重要特征或考虑某些外在特征的可能性(Ramsay et al. 2009)。然而,有时如果基函数数量小于样本中个体数量,不采用惩罚也可以获得良好结果(Ramsay et al. 2009)。

假设随机误差独立同分布于均值为 0、方差为 σ² 的正态随机变量,$epsilon.alt_1, ..., epsilon.alt_n tilde.op "iid" med N (0, sigma^2)$,则 $Y_i = mu + sum_(l = 1)^(L_1) x_(i l) beta_l + epsilon.alt_i tilde.op N (mu + sum_(l = 1)^(L_1) x_(i l) beta_l, sigma^2)$,其中 $x_(i l) = integral_0^T x_i(t) phi.alt_l(t) dif t$,i = 1, …, n,l = 1, …, L₁。因此,参数 β 和 σ² 的最大似然估计为

#eqn("14.4")[$ hat(bold(beta)) = (bold(X)^(* "T") bold(X)^(*))^(- upright(bold(1))) bold(X)^(* "T") bold(y) $]

#eqn("14.5")[$ hat(sigma)^2 = 1 / n (bold(y) - bold(X)^(*) hat(bold(beta)))^("T") (bold(y) - bold(X)^(*) hat(bold(beta))) \, $]

其中 $X^* = [1_n, X]$, $X = [x_1, dots, x_n]^"T"$ 假设列满秩（$n > L_1$）, $1_n$ 是维度 $n times 1$ 且所有元素等于 1 的向量, $bold(x)_i = [x_(i 1), ..., x_(i L_1)]^"T"$, $i = 1, ..., n$。

然而,实践中函数协变量通常未知且未被连续观测。通常只在有限数量的点 $t_1 < t_2 < dots < t_m$（时间或其他域中）测量。因此,为完成上述解,通常方法还假设协变量函数可以表示为一组基函数（$psi_l (dot)$, $l = 1, dots, L_2$）的线性组合:

#eqn("14.6")[$ x_i \( t \) = sum_(o = 1)^(L_2) c_(i o) psi_o \( t \) \, $]

其中 $c_(i o)$, $o = 1, dots, L_2$, 是每个观测 $i = 1, dots, n$ 待确定的常数。通常通过最小二乘确定;假设所有曲线在相同时间点观测,这可以计算为

#eqn("14.7")[$ hat(bold(c))_i = [hat(c)_(i 1) \, dots.h \, hat(c)_(i L_2)]^("T") = (bold(Psi)^("T") bold(Psi))^(- 1) bold(Psi)^("T") bold(x)_(bold(i)) (bold(t)) \, $]

其中 Ψ 是维度 m × L₂ 的矩阵,由下式给出:

#eqn("14.8")[$ bold(Psi) = mat(delim: "[", psi_1 (t_1), dots.h.c, psi_(L_2) (t_1);  psi_1 (t_2), dots.down, psi_(L_2) (t_2);  dots.v, dots.v, dots.v;  psi_1 (t_m), dots.h.c, psi_(L_2) (t_m)) $]

而 $x_i (t) = [x_i (t_1), dots, x_i (t_m)]^"T"$ 是观测个体 $i$ 协变量曲线的实际值向量。由此,$bold(x)_i = [x_(i 1), ..., x_(i L_1)]^"T"$ 的元素 $x_(i l) = integral_0^T x_i(t) phi.alt_l(t) dif t$ 可重新表示为 $x_(i l) = integral_0^T x_i(t) phi.alt_l(t) dif t = sum_(o = 1)^(L_2) hat(c)_(i o) integral_0^T psi_o(t) phi.alt_l(t) dif t = bold(x)_l^(* * "T") hat(bold(c))_i$,其中 $bold(x)_l^(* *) = [x_(l 1)^(*), ..., x_(l L_2)^(*)]^"T"$,$x_(l o)^(*) = integral_0^T phi.alt_l(t) psi_o(t) dif t$,$o = 1, dots, L_2$, $l = 1, dots, L_1$。由此, $x_i$ 可表示为

#eqn(none)[$ bold(x)_i = mat(delim: "[", bold(x)_1^(* * "T") hat(bold(c))_i;  dots.v;  bold(x)_(L_1)^(* * "T") hat(bold(c))_i) = mat(delim: "[", bold(x)_1^(* * "T");  dots.v;  bold(x)_(L_1)^(* * "T")) hat(bold(c))_i = mat(delim: "[", integral_0^T phi.alt_1 \( t \) psi_1 \( t \) d t, dots.h.c, integral_0^T phi.alt_1 \( t \) psi_(L_2) \( t \) d t;  dots.v, dots.down, dots.v;  integral_0^T phi.alt_(L_1) \( t \) psi_m \( t \) d t, upright(bold(dots.h.c)), integral_0^T phi.alt_(L_1) \( t \) psi_(L_2) \( t \) d t) hat(bold(c))_i = bold(Q) hat(bold(c))_i \, $]

其中

#eqn(none)[$ bold(Q) = mat(delim: "[", integral_0^T phi.alt_1 \( t \) psi_1 \( t \) d t, dots.h.c, integral_0^T phi.alt_1 \( t \) psi_(L_2) \( t \) d t;  dots.v, dots.down, dots.v;  integral_0^T phi.alt_(L_1) \( t \) psi_m \( t \) d t, bold(dots.h.c), integral_0^T phi.alt_(L_1) \( t \) psi_(L_2) \( t \) d t) . $]

现在,矩阵 X\* 可计算为

#eqn("14.9")[$ bold(X)^(*) = [upright(bold(1))_n thin bold(X)] \, $]

其中

#eqn(none)[$ bold(X) = mat(delim: "[", bold(x)_1^("T");  dots.v;  bold(x)_n^("T")) = mat(delim: "[", hat(bold(c))_1^("T") bold(Q)^("T");  dots.v;  hat(bold(c))_n^("T") bold(Q)^("T")) = mat(delim: "[", hat(bold(c))_1^("T");  dots.v;  hat(bold(c))_n^("T")) bold(Q)^("T") = mat(delim: "[", bold(x)_1 (bold(t))^("T") bold(Psi) (bold(Psi)^("T") bold(Psi))^(- 1);  dots.v;  bold(x)_n (bold(t))^("T") bold(Psi) (bold(Psi)^("T") bold(Psi))^(- 1)) bold(Q)^("T") = bold(X)^(* *) bold(Psi) (bold(Psi)^("T") bold(Psi))^(- 1) bold(Q)^("T") $]

其中 $bold(X)^(* *) = [bold(x)_1(bold(t)), ..., bold(x)_n(bold(t))]^"T"$。最后,参数估计的完整实用解通过(14.4)和(14.5)获得,但将 X\* 替换为(14.9)中计算的 X\*。

有几种提议用于选择表示 β(·) 系数函数的“最优”基数量(L₁)。一种方法是通过贝叶斯信息准则(Górecki et al. 2018),定义如下:

#eqn(none)[$ "BIC" = - 2 ell (hat(bold(beta)) \, hat(sigma)^2 \; bold(y)) + (L_1 + 1) log \( n \) \, $]

其中 $ell(hat(bold(beta)), hat(sigma)^2; bold(y))$ 是在参数 β 和 σ² 最大似然估计处评估的对数似然。这是在模型拟合(第一项)与其复杂度(第二项,模型中参数数量)之间的折中。一般而言,优先选择 BIC 最低的模型。特别地,使用该准则时,“最优”基函数数量对应最低 BIC。

当需要对估计曲线平滑时,一种控制方法是通过引入惩罚项,这将在后面描述。然而,有时只要基函数数量相对于数据量保持较小,无需惩罚也可获得良好结果(Ramsay et al. 2009)。

为选择表示函数协变量数据的“最优”基函数数量(L₂),我们也可以使用 BIC 准则。为此,考虑每条曲线在以下模型下带误差观测:

#eqn(none)[$ x_i (t_j) = sum_(o = 1)^(L_2) c_(i o) psi_o (t_j) + epsilon.alt_(i j) \, $]

其中对于每个 $i = 1, dots, n$, $epsilon.alt_(i j)$, $j = 1, dots, m$, 是独立随机变量,分布为 $N(0, sigma_x^2)$。那么待估计参数($bold(c)_i = (c_(i 1), ..., c_(i L_2))^"T"$ 和 $sigma_x^2$)的似然为

#eqn(none)[$ L (bold(c)_i \, sigma_x^2 \; bold(x)_i (bold(t))) = product_(j = 1)^m f_(n x_i (t_j)) (x_i (t_j))\
 = (frac(1, 2 pi sigma_x^2))^(m \/ 2) exp med [- frac(1, 2 sigma_x^2) sum_(j = 1)^m (x_i (t_j) - sum_(o = 1)^(L_2) c_(i o) psi_o (t_j))^2] . $]

由此, $c_i$ 和 $sigma_x^2$ 的最大似然分别为 $hat(bold(c))_i = [hat(c)_(i 1), ..., hat(c)_(i L_2)]^"T" = (bold(Psi)^"T" bold(Psi))^(-1) bold(Psi)^"T" bold(x)_i(bold(t))$ 和 $hat(sigma)_x^2 = 1/m sum_(j = 1)^m (x_i(t_j) - sum_(o = 1)^(L_2) hat(c)_(i o) psi_o(t_j))^2$。因此,在拟合回归模型之前,可以选择对应模型 BIC 最小的 L₂“最优”值来表示样本中的每条曲线:

#eqn(none)[$ "BIC" = - 2 log [L (hat(bold(c))_i \, hat(sigma)_x^(upright(bold(2))) \; bold(x)_i (bold(t)))] + (L_2 + 1) log \( m \) . $]

可如 Górecki 等(2018)所建议,采用 L₂ 的全局值,即所有表示曲线所得“最优”值的众数。注意 $c_i$ 的最大似然估计与上述最小二乘估计相同。

BIC 方法的另一种替代是通过使用不同 L₂ 值估计预测能力并选择预测性能最佳的值,来选择“最优”基函数数量(Ruppert et al. 2003)。一种方法是以预测均方误差为衡量预测性能的准则,使用留一交叉验证(LOOCV):

#eqn(none)[$ "C" "V"_1 (L_2) = sum_(j = 1)^m (x (t_j) - hat(x)_(- j) (t_j))^2 \, $]

其中 $hat(x)_(-j)(t_j)$ 是点 $j$ 的预测值 $x(t_j)$, 通过在无该点的情况下用 $L_2$ 个基表示函数获得,即

#eqn(none)[$ hat(x)_(- j) (t_j) = sum_(o = 1)^(L_2) hat(c)_(- j \, o) psi_o (t_j) \, $]

其中 $hat(bold(c))_(-j) = [hat(c)_1^(-j), ..., hat(c)_(L_2)^(-j)]^"T" = (bold(Psi)_(-j)^"T" bold(Psi)_(-j))^(-1) bold(Psi)_(-j)^"T" bold(x)_(-j)$,$Psi_(-j)$ 是维度 $(m - 1) times L_2$ 的矩阵,类似于（14.8）中定义的 $L_2$ 个基函数的设计基矩阵但去掉第 $j$ 行, $x_(-j)$ 是包含潜在函数 $x(t)$ 观测值的同一向量但去掉位置 $j$ 的值。对于特定基,最优基数量是 $upright("CV")_1 (L_2)$ 值最低者。

== 14.2　基函数

“基”是一组基函数（$phi.alt_l$, $l = 1, 2, 3, dots$）,使得“任意”函数 $x(t)$ 都可以通过其中 $L_2$ 个函数的线性组合按需近似:

#eqn(none)[$ x \( t \) = sum_(l = 1)^(L_2) c_l phi.alt_l \( t \) \, $]

其中 $c_l$ 是决定函数的值。

一般而言,要通过基函数以函数形式表示数据,需要:

#listblock(
  [(a)], [(a) 选择适当的基函数(多项式基、Fourier 基、B 样条基等)。],
  [(b)], [(b) 确定要考虑的基函数数量(L₂)。],
  [(c)], [(c) 估计系数 $c_l$, $l = 1, dots, L_2$。],
)

函数 x(t) 的平滑程度取决于所选择的 L₂ 值(L₂ 小使曲线更平滑),L₂ 的最优值可使用贝叶斯信息准则(BIC)(Górecki et al. 2018)或如前所述使用交叉验证来选择。

=== 14.2.1　Fourier 基

Fourier 基常用于周期或近周期数据,并且对于展开具有弱局部特性和近似恒定曲率的函数通常有用。它不适用于函数或其低阶导数不连续的数据(Ramsay et al. 2009)。

Fourier 基由以下函数创建:

#eqn(none)[$ phi.alt_1 (t) = 1 / sqrt(P) \, quad phi.alt_2 (t) = 1 / sqrt(P / 2) sin (omega t) \, quad phi.alt_3 (t) = 1 / sqrt(P / 2) cos (omega t) \, quad phi.alt_4 (t) = 1 / sqrt(P / 2) sin (2 omega t) \, $]

#eqn(none)[$ phi.alt_5 (t) = 1 / sqrt(P / 2) cos (2 omega t) \, quad phi.alt_6 (t) = 1 / sqrt(P / 2) sin (3 omega t) \, quad phi.alt_7 (t) = 1 / sqrt(P / 2) cos (3 omega t) \, dots.h \, $]

其中 ω 与周期 P 有关,ω = 2π/P;在实际应用中,通常取为观测到数据的 t 值范围(Ramsay et al. 2009)。

这些函数中前五个在区间 (0, 8) 上的图(周期 4)见图 14.1。垂直虚线是每个函数周期对应子区间的末端。该图可由以下 R 代码重现:

```
library(fda)
BF = create.fourier.basis(rangeval=c(0,8),nbasis=5,period=4)
plot(BF,xlab='t',ylab=expression(phi[i](t)),ylim=c(-.7,.9), lty=1:5,lwd=1)
abline(v=seq(4,8,4),lty=3,lwd=3)
legend('topright',paste('i = ',1:5,sep=''),lty=1:5,col=1:5, bty='n',lwd=1,ncol=3)
```

#figx("figures/ch14_14_Fig1.png", "14.1", [周期 4 的 Fourier 基前五个元素在区间 (0, 8) 上的图], width: 16.30cm)

=== 14.2.2　B 样条基

B 样条基通常用于非周期数据,其中底层函数局部平滑。B 样条基的系数可以快速计算;它们形成非常灵活的系统,因为即使基函数数量相对较少也可以获得非常好的函数近似。

B 样条是一种样条,它是分段多项式连续函数,并在区间上具有特定数量的连续导数。具体而言,观察区间 $[0, T] = (0, T_1] union (T_1, T_2] union dots union (T_K, T]$ 上具有内部节点 $T_j$（$j = 1, dots, K$, 通常放置以考虑数据变化点）的 $q + 1$ 阶样条是连续函数 $s_q$, 使得在每个子区间 $(T_(j - 1), T_j]$ 中存在次数 $q + 1$ 的多项式,且在每个节点具有 $q - 1$ 阶连续导数,即 $s_q$ 的 $d$ 阶导数 $s_q^((d))(T_j)$ 在每个节点处连续,对于每个 $d = 1, dots, q - 1$（Quarteroni et al. 2000; Hastie et al. 2009）。

事实上,给定节点序列上的 q + 1 阶 B 样条基是 q + 1 阶样条函数空间的基,即 q + 1 阶的任何样条函数都可以表示为 B 样条的线性组合;与其他基(例如截断幂基)相比,它在数值上非常有吸引力(Quarteroni et al. 2000; Hastie et al. 2009)。

一旦为样条选定阶数（$q + 1$）和内部节点 $T_j$（$j = 1, dots, K$）, 因为需要 $K + 1$ 个多项式（对应 $K + 1$ 个区间各一个）和 $K q$ 个约束（B 样条在内部节点的连续性 + 每个节点处 $q - 1$ 阶导数的连续性）, 基函数数量由下式给出:

#eqn(none)[$ L = (q + 1) (K + 1) - K q = q + K + 1 = "order" + "number" med "of" med "interior" med "knots" . $]

实际上,节点位置可以根据数据变化点选择,或允许观测时间在适当百分位数处确定其位置(图 14.2)。例如在 R 中,如果要在区间 (0, 12) 上具有三个特定内部节点(T₁ = 3、T₂ = 6、T₃ = 9)的 4 阶 B 样条,可以通过应用以下代码来定义、绘制和评估:

#figx("figures/ch14_14_Fig2.png", "14.2", [区间 (0, 12) 上内部节点 T₁ = 3、T₂ = 6 和 T₃ = 9 的 4 阶七个 B 样条基函数图], width: 13.64cm)

```
Order = 4 ; breaks = seq(0,12,3)
BS = create.bspline.basis(rangeval=c(0,12),norder=Order, breaks=breaks)
#Number of basis functions: 4 + 3
BS$nbasis
#Graphic of the seven basis functions
plot(BS,xlab='t')
#Evaluation of these seven basis functions in
tv= seq(0,12, length=100)
EBS = eval.basis(tv, basisobj=BS)
head(EBS)
matplot(tv,EBS,add=TRUE,type='o',pch='+')
```

或者,如果希望具有特定基数量(L₂)的某阶(q + 1)B 样条基,在 R 中可以像之前一样获得(图 14.3)。例如,具有六个基的 4 阶 B 样条将包含两个 (6−4) 个等间距内部节点,可用以下代码获得:

#figx("figures/ch14_14_Fig3.png", "14.3", [区间 (0, 12) 上 4 阶六个 B 样条基函数图], width: 13.64cm)

```
Order = 4; nbasis = 6
BS = create.bspline.basis(rangeval=c(0,12),norder = Order,nbasis = nbasis)
#Graphic of the 6 basis functions
plot(BS,xlab='t')
#Evaluation of this 6 basis functions in
tv= seq(0,12,length=100)
EBS = eval.basis(tv, basisobj=BS)
head(EBS)
matplot(tv,EBS,add=TRUE,type='o',pch='+')
```

同阶且基函数数量相同(图 14.4)但具有特定内部节点位置(T₁ = 2 和 T₂ = 7)的 B 样条基,可通过向 `create.bspline.basis` 函数添加参数 `breaks = c(0,2,7,12)` 获得:

```
breaks = c(0,2,7,12)
Order = 4; nbasis = 6
BS = create.bspline.basis(rangeval=c(0,12),norder = Order,nbasis = nbasis,
  breaks= breaks)
#Graphic of the six basis functions
plot(BS,xlab='t')
```

#figx("figures/ch14_14_Fig4.png", "14.4", [区间 (0, 12) 上具有特定内部节点 T₁ = 2 和 T₂ = 7 的 4 阶六个 B 样条基函数图], width: 12.63cm)

== 14.3　说明性示例

=== 例 14.1

为说明如何使用并能更好了解 Fourier 基和 B 样条基表示函数的性能,假设在区间 (0, 12) 中只有未知函数的 30 个等间距评估(tv,xv)信息:

tv = seq(0,12,length = 30)

xv = c(0.9, 0.924, 0.9461, 0.9658, 0.983, 0.9971, 1.008, 1.0152, 1.0187, 1.0181, 1.0133, 1.0042, 0.9906, 0.9727, 0.9504, 0.9237, 0.8928, 0.8579, 0.8192, 0.777, 0.7314, 0.683, 0.632, 0.5788, 0.5238, 0.4675, 0.4103, 0.3526, 0.2949, 0.2376)

该信息的图形表示见图 14.5,同时使用周期 30(观测域范围)的 Fourier 基(5、21 和 29 个基函数)对其作三种表示。由此可见,用五个基函数得到较差表示,而使用其他基数量(21 和 29)时,除区间边界外获得了几乎相同且合理的表示;这与 Gibbs 现象有关,即非周期函数的 Fourier 级数展开在区间边界处的伪振荡(Shizgal and Jung 2003)。

#figx("figures/ch14_14_Fig5.png", "14.5", [区间 (0, 12) 中 30 个等间距时间点上函数的 30 个评估(点)的图形表示,以及使用 5(黑色)、21(红色)和 29(绿色)个 Fourier 基函数的表示], width: 14.41cm)

图 14.6 显示相同数据,但加入了使用 2、3、4 和 5 阶 B 样条(均有两个内部节点 T₁ = 4 和 T₂ = 8)获得的潜在函数表示,它们分别对应 2 + 2 = 4、2 + 3 = 5、2 + 4 = 6 和 2 + 5 = 7 个基函数。从图中可以观察到 3 阶表示令人满意,并且几乎与 4 阶和 5 阶获得的表示重合。

```
#R code for B-spline representation
plot(tv,xv,type='p',xlab='t',ylab='x(t)')
breaks = seq(0,12,length=4)
Orderv = 2:5
for(i in 1:4)
{
 #A linear B-spline with two interior knots
 Order = Orderv[i]
 Degree = Order-1
 #No of basis functions= Order + length(breaks)-2
 nB = Order + length(breaks)-2
 BBS = create.bspline.basis(rangeval=c(0,12),norder=Order,breaks=breaks)
 EBBS = eval.basis(tv, basisobj=BBS)
 cv = solve(t(EBBS)%*%EBBS)%*%t(EBBS)%*%xv
 xv_p = EBBS%*%cv
 lines(tv,xv_p,col=i)
}
legend('topright',c('2 order B-spline (Linear)', '3 order B-spline (Quadratic)',
  '4 order B-spline (Cubic)','5 order B-spline'),
 lty=c(1,1,1,1),col=1:4,bty='n')
```

#figx("figures/ch14_14_Fig6.png", "14.6", [区间 (0, 12) 中 30 个等间距时间点上函数的 30 个评估(点)的图形表示,以及使用 2 阶(黑色)、3 阶(红色)、4 阶(绿色)和 5 阶(蓝色)B 样条的表示,每个均有两个内部节点 T₁ = 4 和 T₂ = 8], width: 16.30cm)

现在,分别使用 2、3、4 和 5 阶的 3、5、7 和 10 个 B 样条基,所得表示如图 14.7 所示。由此可见,使用 3 阶的五个 B 样条基(仅需两个等间距内部节点)时表示开始令人满意,表明 B 样条基具有灵活性。

#figx("figures/ch14_14_Fig7.png", "14.7", [区间 (0, 12) 中 30 个等间距时间点上函数的 30 个评估(点)的图形表示,以及分别使用 2、3、4 和 5 阶的 3、5、7 和 10 个基函数的 B 样条表示], width: 13.98cm)

重现图 14.7 的 R 代码

```
plot(tv,xv,type='p',xlab='t',ylab='x(t)')
Orderv = 2:5
#No of basis functions = Order + length(breaks)-2
nBv = c(3,5,7,10)
#Interior points
K = nBv - Orderv
for(i in 1:4)
{
 BBS = create.bspline.basis(rangeval=c(0,12),nbasis=nBv[i],
   norder=Orderv[i])
 EBBS = eval.basis(tv, basisobj=BBS)
 cv = solve(t(EBBS)%*%EBBS)%*%t(EBBS)%*%xv
 xv_p = EBBS%*%cv
 lines(tv,xv_p,col=i)
}
legend('topright',paste(nBv,' basis - order ', Orderv,sep=''),
 lty=c(1,1,1,1),col=1:4,bty='n')
```

一般而言,通过增加 B 样条的阶数或节点数量可以获得更灵活的曲线。然而,如果增加节点数量可能发生过拟合和方差增加,而减少节点数量可能产生偏差更大的不灵活函数(Perperoglou et al. 2019)。

=== 例 14.2

现在为说明如何使用 BIC 和 LOOCV 作为准则选择 Fourier 或 B 样条(针对选定的阶数)表示中的基函数数量,我们重新使用例 14.1 的数据点,但用随机高斯噪声扰动(见图 14.8)。

#figx("figures/ch14_14_Fig8.png", "14.8", [例 14.1 中受扰动的 30 个数据点的图形表示,以及两者中均使用 5、6 和 7 个基函数(L₂)的 Fourier 和 B 样条表示。左面板是用 BIC 获得的最优表示,右面板对应用 LOOCV 获得的最优表示], width: 16.30cm)

对于这些数据,图 14.9 显示 Fourier 和 B 样条表示中使用不同数量基函数对应的 BIC 准则值。两种情况中该准则的最低值都在五个基函数时获得,且所有情况下 B 样条的 BIC 准则更好。也显示在图 14.8 中用该最优基函数数量对数据点的表示;我们可以直观判断 B 样条表示更好,因为它更类似于例 14.1 中给出的未扰动潜在函数。使用 LOOCV 策略也获得类似结果:Fourier 和 B 样条分别需要 7 和 6 个基,对应表示也可在图 14.9 中观察。这些图可由以下 R 代码重现:

```
rm(list=ls())
#------
#Example 14.2: Perturbed data points of Example 14.1
#------
library(fda)
#Time points where the functions was observed
tv = seq(0,12,length=30)
#Values of the function in 30 points
xv = c(0.9, 0.924, 0.9461, 0.9658, 0.983, 0.9971, 1.008, 1.0152, 1.0187, 1.0181, 1.0133, 1.0042, 0.9906, 0.9727, 0.9504, 0.9237, 0.8928, 0.8579, 0.8192, 0.777, 0.7314, 0.683, 0.632, 0.5788, 0.5238, 0.4675, 0.4103, 0.3526, 0.2949, 0.2376)
set.seed(1)
xv = xv + rnorm(length(xv),0,0.10*mean(xv))
#plot(tv,xv,type='p',xlab='t',ylab='x(t)')
#Fourier
library(fda)
m = length(xv)
nbFv = seq(5,m-1,2)
BICFv = rep(0, length(nbFv))
AICFv = BICFv
for(l in 1:length(nbFv))
{ BF=create.fourier.basis(rangeval=c(0,12),nbasis=nbFv[l],period=diff(range(tv)))
 EBF = eval.basis(tv, basisobj=BF)
 cv = solve(t(EBF)%*%EBF)%*%t(EBF)%*%xv
 xv_p = EBF%*%cv
 sigma2 = mean((xv-xv_p)^2)
 ll = sum(dnorm(xv,xv_p,sqrt(sigma2),log = TRUE))
 BICFv[l] = -2*ll+(dim(EBF)[2]+1)*log(m)
 AICFv[l] = -2*ll+2*(dim(EBF)[2]+1)
}
#B-spline
library(fda)
Order = 4
#No of basis functions = Order + length(breaks)-2
nbBSv = (Order+1):(m-4)
BICBSv = rep(0,length(nbBSv))
for(l in 1:length(nbBSv))
{
 BBS = create.bspline.basis(rangeval=c(0,12),norder=Order,nbasis = nbBSv[l])
 EBBS = eval.basis(tv, basisobj=BBS)
 cv = solve(t(EBBS)%*%EBBS)%*%t(EBBS)%*%xv
 xv_p = EBBS%*%cv
 muv = EBBS%*%cv
 sigma2 = mean((xv-muv)^2)
 ll = sum(dnorm(xv,muv,sqrt(sigma2),log = TRUE))
 BICBSv[l] = -2*ll+(nbBSv[l]+1)*log(m)
}
#Behavior of the BIC for different models obtained using various
#number of Fourier or B-spline basis functions
par(mfrow=c(1,2))
plot(nbFv,BICFv,xlab='Number of basis functions (L2)', ylab='BIC',
 main='Fourier basis')
plot(nbBSv,BICBSv,xlab='Number of basis functions (L2)',ylab='BIC',
 main='B-spline basis')
#Fourier and B-spline representations with optimal number of
#basis functions as chosen by BIC
#Fourier
nboF_BIC = nbFv[which.min(BICFv)]
nboF_BIC
plot(tv,xv,type='p',xlab='t',ylab='x(t)',
 main='')#Optimal representation using BIC')
BF = create.fourier.basis(rangeval=c(0,12),nbasis=nboF_BIC,
  period=diff(range(tv)))
EBF = eval.basis(tv, basisobj=BF)
cv = solve(t(EBF)%*%EBF)%*%t(EBF)%*%xv
xv_p = EBF%*%cv
lines(tv,xv_p,col=1)
#B-spline
nboB_BIC = nbBSv[which.min(BICBSv)]
nboB_BIC
BBS = create.bspline.basis(rangeval=c(0,12),norder=Order,
  nbasis = nboB_BIC)
EBBS = eval.basis(tv, basisobj=BBS)
cv = solve(t(EBBS)%*%EBBS)%*%t(EBBS)%*%xv
xv_p = EBBS%*%cv
lines(tv,xv_p,col=2)
legend('topright',paste(c('Fourier (','B-Spline ('),
 c(nboF_BIC,nboB_BIC),c(')',')'),sep=''),
 col=1:2,lty=rep(1,2),bty='n')
#Choosing the optimal number of basis functions using 1FCV
PRESS_f<-function(A)
{
 Res = residuals(A)
 sum((Res/(1-hatvalues(A)))^2)
}
#Fourier basis
CVFv = nbFv
for(l in 1:length(nbFv))
{ BF=create.fourier.basis(rangeval=c(0,12),nbasis=nbFv[l],period=diff(range(tv)))
 EBF = eval.basis(tv, basisobj=BF)
 A = lm(xv~0+EBF)
 CVFv[l] = PRESS_f(A)
}
plot(nbFv,CVFv,xlab='No. of basis functions',ylab='PRESS')
nboF = nbBSv[which.min(CVFv)]
nboF
#B-spline basis
CVBSv = nbBSv
for(l in 1:length(nbBSv))
{
 BBS = create.bspline.basis(rangeval=c(0,12),norder=Order,nbasis = nbBSv[l])
 EBBS = eval.basis(tv, basisobj=BBS)
 A = lm(xv~0+EBBS)
 CVBSv[l] = PRESS_f(A)
}
plot(nbBSv[1:5],CVBSv[1:5],xlab='No. of basis',ylab='PRESS')
nboBS = nbBSv[which.min(CVBSv)]
nboBS
#Fourier and B-spline representations with optimal number of
#basis functions as choosen by BIC
par(mfrow=c(1,2))
plot(tv,xv,type='p',xlab='t',ylab='x(t)',
 main='BIC')
#Fourier
BF = create.fourier.basis(rangeval=c(0,12),nbasis=nboF_BIC,
  period=diff(range(tv)))
EBF = eval.basis(tv, basisobj=BF)
cv = solve(t(EBF)%*%EBF)%*%t(EBF)%*%xv
xv_p = EBF%*%cv
lines(tv,xv_p,col=1)
#B-spline
BBS = create.bspline.basis(rangeval=c(0,12),norder=Order,
  nbasis = nboB_BIC)
EBBS = eval.basis(tv, basisobj=BBS)
cv = solve(t(EBBS)%*%EBBS)%*%t(EBBS)%*%xv
xv_p = EBBS%*%cv
lines(tv,xv_p,col=2)
legend('topright',paste(c('Fourier (','B-Spline ('),c(5,5),
 c(')',')'),sep=''),
 col=1:2,lty=rep(1,2),bty='n')
#Optimal representation with 1FCV
plot(tv,xv,type='p',xlab='t',ylab='x(t)',
 main='LOOCV')
#Fourier
BF = create.fourier.basis(rangeval=c(0,12),nbasis=nboF,
  period=diff(range(tv)))
EBF = eval.basis(tv, basisobj=BF)
cv = solve(t(EBF)%*%EBF)%*%t(EBF)%*%xv
xv_p = EBF%*%cv
lines(tv,xv_p,col=1)
#B-spline
BBS = create.bspline.basis(rangeval=c(0,12),norder=Order,
  nbasis = nboBS)
EBBS = eval.basis(tv, basisobj=BBS)
cv = solve(t(EBBS)%*%EBBS)%*%t(EBBS)%*%xv
xv_p = EBBS%*%cv
lines(tv,xv_p,col=2)
legend('topright',paste(c('Fourier (','B-Spline ('),c(nboF,nboBS),
 c(')',')'),sep=''),
 col=1:2,lty=rep(1,2),bty='n')
```

#figx("figures/ch14_14_Fig9.svg", "14.9", [例 14.1 受扰动数据集中 Fourier 和 B 样条表示在不同基函数数量(L₂)下的 BIC 行为], width: 15.76cm)

=== 例 14.3

现在考虑使用高光谱图像数据预测小麦籽粒产量(吨/公顷)。本例考虑 Montesinos-López 等(2017a, b)所用数据的一部分:20 个品系和三个环境。对于每株个体植物,其叶片反射率 $x(t_j)$ 在 $m = 250$ 个波长(测量了 392 至 851 nm)及其生长的不同阶段测定,但这里使用的信息对应其中一个阶段。

图 14.10 显示 60 个观测对应的测定反射率,这些观测的颜色表示它们属于同一环境。所有这些曲线的 Fourier 和 B 样条表示见图 14.11,其中每种情况使用的基数量分别为 29 和 16;它们是 BIC 在所有曲线上最频繁选择的基函数数量(Fourier 为 29,B 样条为 12、16 和 73)的中位数(重现这些结果的 R 代码见附录 1)。

#figx("figures/ch14_14_Fig10.png", "14.10", [在 250 个波长(29, 394, 394, …, 851)测量的 60 个个体叶片反射率。颜色表示个体测定所在环境], width: 13.02cm)

#figx("figures/ch14_14_Fig11.png", "14.11", [使用 BIC 在所有曲线上获得的“最优”基函数数量的 Fourier 和 B 样条表示], width: 12.97cm)

对应协变量 Fourier 和 B 样条表示的响应观测值与预测值见图 14.12;两种情况都使用 L₁ = 21 个基函数表示 beta 系数函数 β(t)。拟合模型在两种表示下给出几乎相同的结果。

#figx("figures/ch14_14_Fig12.png", "14.12", [显示两个函数回归模型观测值与拟合值的图:左面板使用 29 个 Fourier 基函数表示协变量函数,并使用 21 个 Fourier 基函数表示 β(t);右面板使用 16 个 B 样条基函数表示协变量函数,并使用 21 个 B 样条基函数表示 β(t)], width: 12.63cm)

为让数据本身说明表示 β(t) 的合理 L₁ 值,两种表示都使用了 BIC。Fourier 情况下最优值为 L₁ = 11,而 B 样条基最优值为 L₁ = 14(见附录 1 的 R 代码)。用这些最优表示获得的预测值和残差见图 14.13,从中很难选择最佳者,因为二者给出几乎相同的结果。

#figx("figures/ch14_14_Fig13.png", "14.13", [使用协变量集(L₂ = 29 个 Fourier 基函数和 L₂ = 16 个 B 样条基函数)以及 beta 系数函数(L₁ = 11 个 Fourier 基函数和 L₁ = 14 个 B 样条基函数)的 Fourier(上)和 B 样条(下)表示获得的观测值与预测值以及残差正态 Q-Q 图], width: 14.17cm)

由于 B 样条似乎给出更好的协变量表示(见图 14.11),并给出与 Fourier 基相似的预测值(图 14.13),我们可以就更具信息性地决定两种表示的响应预测精度。为此,我们使用十个随机划分,每个划分中总数据集的 20% 用于度量预测准确性,其余用于拟合(训练)模型。结果见表 14.1;我们可以看到,平均而言 Fourier 基受青睐,因为跨所有划分平均时,这种基在 10 个划分中有 6 个提供更低的 MSE;因此它被认为是最好选项。通过比较相应 Fourier(149.8048)和 B 样条(159.5854)表示的 BIC 值也得到相同结论。

#tabx("14.1", [Fourier 和 B 样条表示在 10 个随机划分中的预测均方误差(MSE)], {
table(columns: (1.47fr, 1.68fr, 1.79fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[Fourier]],
    table.cell(align: left + horizon)[#text(weight: "bold")[B 样条]],
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.1717],
  table.cell(align: left + horizon)[0.2993],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.6049],
  table.cell(align: left + horizon)[0.6487],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.4385],
  table.cell(align: left + horizon)[0.4559],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.5006],
  table.cell(align: left + horizon)[0.4910],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.6164],
  table.cell(align: left + horizon)[0.6048],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.5403],
  table.cell(align: left + horizon)[0.6453],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.1456],
  table.cell(align: left + horizon)[0.1396],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.5004],
  table.cell(align: left + horizon)[0.5737],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.7551],
  table.cell(align: left + horizon)[0.7435],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.8042],
  table.cell(align: left + horizon)[0.9250],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.5077 (0.216)],
  table.cell(align: left + horizon)[0.5526 (0.2221)],
)
}, size: 8.8pt, long: false)

== 14.4　具有平滑系数函数的函数回归

如前所述,在函数预测变量(x(t))的表示中,确定 beta 系数函数 β(t) 时控制平滑的一种方法是引入正则化项:

#eqn("14.10")[$ "SS" "E"_lambda (bold(beta)) = sum_(i = 1)^n (y_i - mu - sum_(l = 1)^(L_1) x_(i l) beta_l)^2 + lambda J_beta \, $]

其中 $J_beta$ 是惩罚项,λ 是平滑参数,表示模型对数据拟合(第一项)与函数 β(·)平滑性(第二项)之间的折中。当 λ = 0 时,问题简化为无惩罚的最小二乘(或在正态误差下的最大似然);当 λ 增大时,粗糙度受到高度惩罚,以至于 β(t) 可以是常数。

通常惩罚项 $J_beta$ 基于 $p$ 阶导数的积分(Usset et al. 2016):

#eqn("14.11")[$ J_beta = integral_0^T [frac(d^p, d t^p) beta \( t \)]^2 d t \, $]

其中 $frac(d^p, d t^p) beta(t)$ 是函数 β(t) 的 p 阶导数。利用 $beta(t)$ 的表示（14.2）, $J_beta$ 可表示为

#eqn(none)[$ J_beta = bold(beta)^("T") bold(P) bold(beta) \, $]

其中 P 是方阵,元素为 $P_(i j) = integral_0^T phi.alt_i^((p))(t) phi.alt_j^((p))(t) dif t$, $i, j = 1, dots, L_1$, $phi.alt_i^((p))(t)$ 是 $phi.alt_i (t)$ 的 $p$ 阶导数。$p$ 的典型取值为 1 和 2。

通过关于参数 $beta_l$（$l = 1, dots, L_1$）最小化（14.10）, 可以获得函数 $beta(t)$ 的平滑解。然而,由于该解依赖于平滑参数,需要确定该参数。因此,如前面章节描述的 Ridge 和 Lasso 回归模型一样,这里首先采用交叉验证方法,后面将描述贝叶斯方法。

在惩罚项(14.11)下,惩罚平方和误差(14.10)可写为

#eqn("14.12")[$ "SS" "E"_lambda (bold(beta)) = lr(|lr(|bold(y) - upright(bold(1))_n mu - bold(X)^(*) bold(beta)^(*)|)|)^2 + lambda bold(beta)^(* "T") bold(D) med bold(beta)^(*) = S S E_lambda (bold(beta)^(*)) \, $]

其中 X\* = XΓ,β\* = Γᵀβ,且 P = ΓDΓᵀ 是惩罚矩阵 P 的谱分解。注意当矩阵 P 不满秩时,(14.12)中的惩罚项约化为 $lambda bold(beta)^(* "T") bold(D) bold(beta)^(*) = lambda bold(beta)_1^(* "T") bold(D)_1 bold(beta)_1^(*)$,其中 D₁ 是 D 去掉对应 P 的零特征值的行和列。因此,β(t) 对应的平滑解可表示为

#eqn(none)[$ hat(beta) \( t \) = sum_(l = 1)^(L_1) hat(beta)_l phi.alt_l \( t \) \, $]

其中 $hat(bold(beta)) = bold(Gamma) hat(bold(beta))^*$,而 $hat(bold(beta))^*$ 是(14.12)的解,也可用 glmnet R 包获得。

=== 例 14.4

为示例具有惩罚(14.11)的函数回归(14.10)的惩罚估计,这里重新使用例 14.3 的数据。为将其预测准确性与上一节描述的非惩罚函数回归比较,使用 100 个随机划分,每个划分中用数据集的 80% 训练模型,其余评估预测性能。训练模型时使用内部五折交叉验证选择最优参数(λ)并估计 $beta_l$ 系数。这在 beta 函数表示中使用 Fourier 和 B 样条基完成,两种情况都使用两个基。两种情况中,惩罚矩阵(14.11)及其谱分解元素(14.12)可在 R 中计算为

```
#Penalty matrix of derivative of order p
P_mat = eval.penalty(basisobj =Phi,Lfdobj=p)
ei_P = eigen(P_mat)
#Espectral descompositin of P_mat
gamma = ei_P$vectors #Γ
dv = ei_P$values#Eigenvalues of P_mat, elements of diagonal of D
dv = ifelse(dv<1e-10,0,dv)
```

其中 Phi 是 R 中创建的基(Fourier 或 B 样条),p 是惩罚矩阵中要使用的导数阶数的非负整数。一旦计算惩罚矩阵,(14.12)中模型的训练可在 R 中完成为

```
Xa = X_F%*%gamma
A_PFR = cv.glmnet(x =Xa,y = y ,alpha = 0, nfolds=k, penalty.factor=dv,
 standardize=FALSE,maxit=1e6)
```

其中 Xa 是 X\*,y 是响应变量对应值组成的向量,k 是用于指定训练模型并选择平滑参数“最优”值的内部 k 交叉验证的整数,dv 是惩罚矩阵的特征值,用于如(14.12)所要求指示 $beta_j^*$ 的不同惩罚,`standardize = FALSE` 表示不需要对 X\* 的列标准化。获得本例结果的完整 R 代码见附录 2。

使用 Fourier 表示和一阶导数惩罚时,对于 100 个随机划分,图 14.14 显示了惩罚函数回归(PFR)获得的 MSE 与非惩罚函数回归(FR)的 MSE 对比:在 100 个划分中有 78 个,PFR 获得更好 MSE(平均 0.7465 对 0.5545)。此外,在 FR 更好的划分(20%)中,PFR 的平均 MSE 大 35.48%(0.4051 对 0.5561);而在 PFR 更好的划分中,FR 的平均 MSE 大 51.55%(0.8428 对 0.5561)。

#figx("figures/ch14_14_Fig14.png", "14.14", [惩罚函数回归(PFR)的预测均方误差(MSE)与函数回归(FR)的 MSE 对比。绿色显示 PFR 获得 MSE 小于 FR 的情况], width: 13.62cm)

现在,对于 B 样条表示和一阶导数惩罚,相应结果也显示在图 14.14 中。本例中,在 100 个划分中有 55 个,PFR 获得更好 MSE(平均 0.5822 对 0.5630)。此外,在 FR 更好的划分(20%)中,PFR 的平均 MSE 大 27.18%(0.4887 对 0.6216);而在 PFR 更好的划分中,FR 的平均 MSE 大 27.87%(0.6587 对 0.5151)。因此,对于 Fourier 基表示,估计 beta 函数 β(·)时使用惩罚所得结果不同于不使用惩罚所得结果;而 B 样条表示中差异可忽略。这也许是因为 B 样条相对于 Fourier 基的自然平滑性。

对于使用 Fourier 表示的二阶导数惩罚,在 100 个划分中有 74 个且平均而言,PFR 的 MSE 也好于 FR(0.7465 对 0.5754)。实际上,在 PFR 更差的情况中,PFR 的平均 MSE 比相应 FR 大 34.87%;而在 FR 更差的情况中,平均 MSE 大 51.78%。

对于 B 样条基的二阶导数惩罚,平均而言 FR 好于 PFR(0.5822 对 0.6009),但这仅在 100 个划分中的 50 个中导致更小 MSE。此外,在 FR 更好的情况中,PFR 的平均 MSE 比 FR 平均值大 34.48%;而在另外一半情况中,FR 的平均 MSE 仅比 PFR 平均 MSE 大 24.25%。

== 14.5　函数回归的贝叶斯估计

与第 3 章和第 6 章所做类似,具有惩罚项(14.11)的惩罚平方误差解(14.12)与多元线性回归 $y_i = mu + sum_(l = 1)^(L_1) x_(i l) beta_l + epsilon.alt_i$（$y = 1_n mu + X beta + epsilon.alt$）中 $beta$ 后验分布的均值/众数重合,其先验分布为 $bold(beta) tilde.op N (bold(0), sigma_beta^2 bold(P)^(-1))$,其中 $sigma_beta^2 = lambda / sigma^2$。因此,为完成函数回归模型(14.1)中系数函数(β(t))平滑解的贝叶斯公式(PBFR),可为其余参数假设以下先验:$sigma^2 tilde.op chi_(v, S)^(-2)$ 和 $sigma_beta^2 tilde.op chi_(v_beta, S_beta)^(-2)$,其中 $chi_(v, S)^(-2)$ 表示形状参数 v、尺度参数 S 的缩放逆卡方分布。当 P 不满秩时,β 系数先验分布只需很小改变:例如在 Fourier 基中,其第一个元素是常数函数,因此 P 第一行和第一列的元素等于 0。

类似地,回归模型的贝叶斯公式可表示为 $y = 1_n mu + X^* beta^* + epsilon.alt$, 具有相同先验分布,除了现在 $bold(beta)^* tilde.op N (bold(0), sigma_beta^2 bold(I)_(L_1))$ 且 $X^* = X Gamma D^(-1/2)$, 其中 $bold(D)^(-1/2)$ 是 $D$ 的平方根矩阵的逆。这种等价性与第 6 章描述的贝叶斯 Ridge 回归(BRR)相同,因此可用 BGLR R 包实施。

=== 例 14.5

这里继续使用例 14.3 的数据集,但现在在另外 100 个随机划分中加入贝叶斯预测以探索预测性能。实施该模型的部分代码下面给出,所用完整代码见附录 3。

```
#Number of Fourier and B-spline basis functions to represent the covariable
#function
nbFo = 29
nbBSo = 16
#Functional regression with Fourier and B-splines
#Computing X for Fourier representation with L1 = 21 Fourier basis functions
#for the beta function
L1 = 21
P = diff(range(Wv))
Psi_F = create.fourier.basis(range(Wv), nbasis = nbFo,
  period = P)
SF_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_F,lambda=0,
  Lfdobj = 0)
Phi_F = create.fourier.basis(range(Wv), nbasis = L1,
  period = P)
Q = inprod(Phi_F,Psi_F)
c_mat = t(SF_mat$fd$coefs)
X_F = c_mat%*%t(Q)
dim(X_F)
#Computing X for B-spline representation with L1 = 21 B-spline basis functions
#for the beta function
L1 = 21
Psi_BS = create.bspline.basis(range(Wv), nbasis = nbBSo)
SBS_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_BS,lambda=0,
  Lfdobj = 0)
Phi_BS = create.bspline.basis(range(Wv), nbasis = L1,
  norder= 4)
Q = inprod(Phi_BS,Psi_BS)
c_mat = t(SBS_mat$fd$coefs)
X_BS = c_mat%*%t(Q)
dim(X_BS)
#Smoothing estimation using Fourier representation for the functional
#covariable and L1 = 21 Fourier basis
functions for the beta function
par(mfrow=c(1,2))
library(glmnet)
#Penalization with first derivate
P_mat_F = eval.penalty(Phi_F,Lfdobj=1)
ei_P = eigen(P_mat_F)
gamma = ei_P$vectors
dv = ei_P$values
dv = ifelse(dv<1e-10,0,dv)
X_Fa = X_F%*%gamma
#Grid of lambda values obtained by varying the proportion of variance explained
#by the functional predictor
lamb_FR_f<-function(Xa,dv,K=100,li=1e-1,ls=1-1e-12)
{
 Pos = which(dv<1e-10)
 D_inv = diag(1/dv[-Pos])
 PEV = seq(li,ls,length=K)
 Xa = Xa[,-Pos]
 lambv = (1-PEV)/PEV*mean(diag(Xa%*%D_inv%*%t(Xa)))
 lambv = exp(seq(min(log(lambv)),max(log(lambv)),length=K))
 sort(lambv,decreasing = TRUE)
}
lambda = lamb_FR_f(X_Fa,dv,K=1e2)
y=yv
library(BGLR)
#Linear predictor specification in BGLR for the PBFR model
Pos = which(dv>0)
#Matrix design for the non-penalized columns of X^a
X_Fa1 = X_Fa[,-Pos]
#Matrix design for the penalized columns of X^a
X_Fa2 = X_Fa[,Pos]%*%diag(1/sqrt(dv[Pos]))
ETA = list(list(X=X_Fa1,model='FIXED'),list(X=X_Fa2,model='BRR'))
#Linear predictor specification in BGLR for the BFR model
ETA_NP = list(list(X=X_F[,1],model='FIXED'),list(X=X_F[,-1],model='BRR'))
#Random cross-validation
RP = 100
set.seed(1)
MSEP_df = data.frame(RP=1:RP,MSEP_PFR=NA,MSEP_FR=NA,lamb_o=NA)
for(p in 1:RP)
{
 Pos_tst = sample(n,0.20*n)
 X_F_tr = X_F[-Pos_tst,]; n_tr = dim(X_F_tr)[1]
 y_tr = y[-Pos_tst]; y_tst = y[Pos_tst]
 #FR
 dat_df = data.frame(y=y,X=X_F)
 A_F = lm(y~.,data=dat_df[-Pos_tst,])
 yp_tst = predict(A_F,newdata = dat_df[Pos_tst,])
 MSEP_df$MSEP_FR[p] = mean((y_tst-yp_tst)^2)
 #PFR with first derivative
 A_PFR = cv.glmnet(x =X_Fa[-Pos_tst,],y = y[-Pos_tst] ,alpha = 0,
  nfolds=5,lambda=lambda/n_tr,
  penalty.factor=dv,
  standardize=FALSE,maxit=1e6)
 MSEP_df$lamb_o[p] = A_PFR$lambda.min
 yp_tst = predict(A_PFR,newx=X_Fa[Pos_tst,], s="lambda.min")[,1]
 MSEP_df$MSEP_PFR[p] = mean((y_tst-yp_tst)^2)
 #BGLR
 y_NA = y
 y_NA[Pos_tst] = NA
 A_BGLR = BGLR(y_NA,ETA= ETA,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR[p] = mean((y_tst-yp_tst)^2)
 A_BGLR = BGLR(y_NA,ETA= ETA_NP,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR_NP[p] = mean((y_tst-yp_tst)^2)
 cat('Partition = ', p,'\n')
}
MSEP_df
```

使用 Fourier 基和一阶导数惩罚,跨 100 个随机划分的平均 MSE(标准差)对于函数回归(FR)、惩罚函数回归(PFR)、惩罚贝叶斯函数回归(PBFR)和贝叶斯函数回归(BFR,$bold(beta) tilde.op N (bold(0), sigma_beta^2 bold(I)_(L_1))$)分别为 0.7744(0.3412)、0.6338(0.2871)、0.8585(0.2929)和 0.8092(0.2848)。在 100 个随机划分中,PFR 的 MSE 分别有 75、81 和 77 个优于 FR、PBFR 和 BFR 所得的划分。而仅在 100 个案例中的 5 个,PBFR 的 MSE 优于 BFR,使贝叶斯估计中的惩罚项不重要甚至有害(所用 R 代码见附录 3)。

使用 B 样条基和一阶导数惩罚,PFR(0.5718(0.2669))平均而言也好于 FR(0.6012(0.2681))、PBFR(0.8475(0.3333))和 BFR(0.7982(0.3112))。这里,在 100 个随机划分中有 62 个 PFR 的 MSE 小于 FR 的 MSE;而在 100 个随机划分中分别有 84 和 80 个它们优于 PBFR 和 BFR。此外,在贝叶斯预测中考虑惩罚项并不那么重要,因为仅在 100 个随机划分中的 8 个,PBFR 的 MSE 小于 BFR 对应的 MSE(所用 R 代码见附录 3)。

使用基于二阶导数的惩罚矩阵时,每种情况(Fourier 和 B 样条)的结果相似。

贝叶斯公式可以很容易扩展以考虑其他因素的效应。例如在例 14.5 中,环境效应可添加为

#eqn("14.13")[$ bold(y) = upright(bold(1))_n mu + bold(X)_E bold(beta)_E + bold(X) bold(beta) + bold(epsilon.alt) \, $]

其中 $X_E$ 是环境设计矩阵, $beta_E$ 是环境效应向量,可通过为 $beta_E$ 假设先验分布来完成贝叶斯公式。如第 6 章中 BGLR 包所描述,有几种选项:FIXED、BRR、BayesA、BayesB、BayesC 和 BL。下一示例使用第一种。

=== 例 14.6

这是例 14.5 的延续,用于说明通过贝叶斯公式(14.13)将环境信息加入预测任务时的性能。所得模型用 100 个随机划分评估,使用 Fourier 和 B 样条基及一阶导数惩罚。

实施本例的关键代码如下给出。

```
For Fourier basis
:
#Matrix design of environment
X_E = model.matrix(~0+Env,data=dat_F)[,-1]
#Linear predictor to PBFR + Env effect
ETA = list(list(X=X_E,model='FIXED'),list(X=X_Fa1,model='FIXED'),list(X=X_Fa2,model='BRR'))
# Linear predictor to BFR + Env effect
ETA_NP = list(list(X=X_E,model='FIXED'),list(X=X_F[,1],
  model='FIXED'),list(X=X_F[,-1],model='BRR'))
For B-spline
basis:
#Matrix design of environment
X_E = model.matrix(~0+Env,data=dat_F)[,-1]
#Linear predictor to PBFR + Env effect
ETA = list(list(X=X_E,model='FIXED'),list(X=X_Fa1,model='FIXED'),
  list(X=X_Fa2,model='BRR'))
#Linear predictor to BFR + Env effect
ETA_NP = list(list(X=X_E,model='FIXED'),list(X=X_BS,model='BRR'))
#Random cross-validation
RP = 100
set.seed(1)
MSEP_df = data.frame(RP=1:RP,MSEP_PFR=NA,MSEP_FR=NA,lamb_o=NA)
for(p in 1:RP)
{
 Pos_tst = sample(n,0.20*n)
 X_F_tr = X_F[-Pos_tst,]; n_tr = dim(X_F_tr)[1]
 y_tr = y[-Pos_tst]; y_tst = y[Pos_tst]
 #FR
 dat_df = data.frame(y=y,X=X_F)
 A_F = lm(y~.,data=dat_df[-Pos_tst,])
 yp_tst = predict(A_F,newdata = dat_df[Pos_tst,])
 MSEP_df$MSEP_FR[p] = mean((y_tst-yp_tst)^2)
 #PFR with first derivative
 A_PFR = cv.glmnet(x =X_Fa[-Pos_tst,],y = y[-Pos_tst] ,alpha = 0,
  nfolds=5,lambda=lambda/n_tr,
  penalty.factor=dv,
  standardize=FALSE,maxit=1e6)
 MSEP_df$lamb_o[p] = A_PFR$lambda.min
 yp_tst = predict(A_PFR,newx=X_Fa[Pos_tst,], s="lambda.min")[,1]
 MSEP_df$MSEP_PFR[p] = mean((y_tst-yp_tst)^2)
 #BGLR
 y_NA = y
 y_NA[Pos_tst] = NA
 A_BGLR = BGLR(y_NA,ETA= ETA,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR[p] = mean((y_tst-yp_tst)^2)
 A_BGLR = BGLR(y_NA,ETA= ETA_NP,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR_NP[p] = mean((y_tst-yp_tst)^2)
 cat('Partition = ', p,'\n')
 }
```

结果见表 14.2,其中第三和第四行对应四个拟合模型(PFR、FR、PBFR 和 BFR,均在模型预测变量中加入环境效应)使用 Fourier 基(协变量表示 L₂ = 29,beta 函数 β(·) 使用 L₁ = 21)时的 MSE 平均值(Mean)和标准差(SD)。对于经典函数回归模型(PFR 和 FR),两个带环境(PBFR 和 BFR)效应的贝叶斯模型都获得更好性能,但同样,无惩罚矩阵的贝叶斯模型更好(0.4382 对 0.4580)(完整代码见附录 4)。

#tabx("14.2", [Fourier 和 B 样条表示在 100 个随机划分中的预测均方误差(MSE),其中 PFR 和 FR 是例 14.4 使用的经典函数回归模型,PBFR 和 BFR 分别是函数项采用先验 $bold(beta) tilde.op N (bold(0), sigma_beta^2 bold(P)^(-1))$(具有基于一阶导数的惩罚矩阵)和 $bold(beta) tilde.op N (bold(0), sigma_beta^2 bold(I)_(L_1))$(无惩罚)的模型(14.13)], {
table(columns: (1.05fr, 0.63fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PFR]],
    table.cell(align: center + horizon)[#text(weight: "bold")[FR]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PBFR]],
    table.cell(align: center + horizon)[#text(weight: "bold")[BFR]]
  ),
  table.cell(rowspan: 2, align: left + horizon)[Fourier],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.6029],
  table.cell(align: center + horizon)[0.7797],
  table.cell(align: center + horizon)[0.4580],
  table.cell(align: center + horizon)[0.4382],
  table.cell(align: left + horizon)[标准差],
  table.cell(align: center + horizon)[0.2988],
  table.cell(align: center + horizon)[0.3593],
  table.cell(align: center + horizon)[0.2058],
  table.cell(align: center + horizon)[0.1986],
  table.cell(rowspan: 2, align: left + horizon)[B-spline],
  table.cell(align: left + horizon)[Mean],
  table.cell(align: center + horizon)[0.6138],
  table.cell(align: center + horizon)[0.6133],
  table.cell(align: center + horizon)[0.4304],
  table.cell(align: center + horizon)[0.4176],
  table.cell(align: left + horizon)[标准差],
  table.cell(align: center + horizon)[0.2695],
  table.cell(align: center + horizon)[0.2568],
  table.cell(align: center + horizon)[0.1729],
  table.cell(align: center + horizon)[0.1668],
)
}, size: 7.8pt, long: false)

对于 B 样条基,获得相似结果,但同样 PFR 和 FR 之间的差异不如之前观察到的那么重要(见附录 4)。因此,两种情况(Fourier 和 B 样条)中,向模型添加环境信息都改善了预测性能。一般而言,可以轻松使用 BGLR 包添加和探索额外信息,以确定其在感兴趣的预测任务中的重要性。

进一步的信息可以很容易地添加到模型中而不会有太多复杂问题。关于如何使用 BGLR R 包完成此事的更详细信息,见第 6 章。

=== 例 14.7

本示例是例 14.6 的扩展,在模型预测变量中添加环境与高光谱数据(函数协变量)的互作。对应项由下式给出:

#eqn(none)[$ integral_0^T x \( t \) beta_e \( t \) d t \, $]

其中 $beta_e (t)$ 是对应于函数部分的系数函数,表示第 $e$ 个环境与波长 $t$ 处反射率之间的互作（一般而言,是在时间 $t$ 测量的函数协变量）,以允许反射率效应随环境变化（见 Montesinos-López et al. 2017b）。假设环境 $e$ 中有 $n_e$ 个观测, $e = 1, dots, I$, 在用与 $beta(t)$ 相同基函数表示系数函数 $beta_e (t)$ 后($beta_e(t) = sum_(l = 1)^(L_(1 e)) beta_(e l) phi.alt_l(t)$),相应的重新表达模型为

#eqn("14.14")[$ bold(y) = upright(bold(1))_n mu + bold(X)_E bold(beta)_E + bold(X) bold(beta) + bold(X)_(E F) bold(beta)_(E F) + bold(epsilon.alt) \, $]

其中 $1_n$ 是维度 $n times 1$ 且所有元素等于 1 的向量, $bold(X) = [bold(x)_1, ..., bold(x)_n]^"T"$ 且 $bold(x)_i = [x_(i 1), ..., x_(i L_1)]^"T", i = 1, ..., n = n_1 + ... + n_I$, 如（14.4）和（14.5）中所定义, $X_E$ 是环境设计矩阵, $beta_E$ 是环境效应向量（见 14.13）, $X_(E F)$ 是环境—反射率互作效应的设计矩阵, $beta_(E F)$ 是对应的环境—反射率互作效应,如下给出:

#eqn(none)[$ bold(X)_(E F) = mat(delim: "[", bold(x)_1^("T"), upright(bold(0)), dots.h.c, upright(bold(0));  dots.v, dots.v, dots.v, dots.v;  bold(x)_(n_1)^("T"), upright(bold(0)), dots.h.c, upright(bold(0));  upright(bold(0)), bold(x)_(n_1 + 1)^("T"), dots.v, upright(bold(0));  upright(bold(dots.v)), dots.v, dots.v, dots.v;  upright(bold(0)), bold(x)_(n_1 + n_2)^("T"), dots.h.c, upright(bold(0));  dots.v, dots.v, dots.v, dots.v;  upright(bold(0)), upright(bold(0)), upright(bold(0)), bold(x)_(n - n_I + 1)^("T");  dots.v, dots.v, dots.v, dots.v;  upright(bold(0)), upright(bold(0)), upright(bold(0)), bold(x)_n^("T")) med "and" med bold(beta)_(E F) = mat(delim: "[", bold(beta)_1;  bold(beta)_2;  upright(bold(dots.v));  bold(beta)_I) . $]

该模型也用 100 个随机划分、Fourier 和 B 样条基以及有(PBFR (14.14))和无(BFR (14.14))一阶导数惩罚评估。结果见表 14.3,同时给出无互作项模型(模型 14.13)的预测性能。我们可以观察到,通过添加环境与函数协变量的互作,两个贝叶斯模型(PBFR 和 BFR)平均使 MSE 降低约 35%(PBFR (14.13)对 PBFR (14.14),以及 BFR (14.13)对 BFR (14.14));同样,在 Fourier 基中无惩罚矩阵的贝叶斯模型更好(0.2955 对 0.2899),而在 B 样条基中有惩罚矩阵的贝叶斯模型更好(0.2814 对 0.2818)。

#tabx("14.3", [Fourier 和 B 样条表示在 100 个随机划分中的预测均方误差(MSE);其中 PBFR (14.13)和 BFR (14.13)是模型(14.13)在函数项(Xβ)中使用和不使用基于一阶导数的惩罚矩阵时的 MSE,PBFR（14.14）和 BFR（14.14）是模型（14.14）在函数项（$X beta$, $X_(E F) beta_(E F)$）中使用和不使用基于一阶导数的惩罚矩阵时的 MSE], {
table(columns: (1.05fr, 0.63fr, 1.47fr, 1.37fr, 1.47fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PBFR (14.13)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[BFR (14.13)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PBFR (14.14)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[BFR (14.14)]]
  ),
  table.cell(rowspan: 2, align: left + horizon)[Fourier],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.4563],
  table.cell(align: center + horizon)[0.4387],
  table.cell(align: center + horizon)[0.2955],
  table.cell(align: center + horizon)[0.2899],
  table.cell(align: left + horizon)[标准差],
  table.cell(align: center + horizon)[0.2056],
  table.cell(align: center + horizon)[0.1992],
  table.cell(align: center + horizon)[0.1363],
  table.cell(align: center + horizon)[0.1313],
  table.cell(rowspan: 2, align: left + horizon)[B-spline],
  table.cell(align: left + horizon)[Mean],
  table.cell(align: center + horizon)[0.4510],
  table.cell(align: center + horizon)[0.4361],
  table.cell(align: center + horizon)[0.2814],
  table.cell(align: center + horizon)[0.2818],
  table.cell(align: left + horizon)[标准差],
  table.cell(align: center + horizon)[0.1892],
  table.cell(align: center + horizon)[0.1837],
  table.cell(align: center + horizon)[0.1149],
  table.cell(align: center + horizon)[0.1224],
)
}, size: 7.8pt, long: false)

最后,本章给出了函数回归的基本理论,并提供了使用 glmnet 和 BGLR 包说明基因组预测这一方法的示例。示例详细展示了如何利用基因组选择现有软件以更直接的方式实施函数回归分析。此外,示例使用小型数据集,以便用户可以在自己的计算机上运行并很好理解实施过程。

=== 附录 1

```
rm(list=ls(all=TRUE))
#Example 14.3
load('dat_ls.RData')
#Phenotypic data
dat_F = dat_ls$dat_F
head(dat_F)
#Wavelengths data
dat_W = dat_ls$dat_WL
colnames(dat_W)[1:8]
head(dat_W)[,1:8]
#Wavelengths used
Wv = as.numeric(substring(colnames(dat_W)[-(1:2)],2))
#Reflectance in each individual
X_W = unique(dat_W[,-(1:2)])
X_W = scale(X_W,scale=FALSE)
#Reflectance behavior as a function of wavelength for 10 individuals
W = matrix(Wv,nr=length(Wv),nc=60,byrow = FALSE)
matplot(W,t(X_W),xlab='Wavelengths',ylab='Reflectance',
 col=dat_W$Env,pch=1,cex=0.5)
#Optimal number of Fourier basis functions to represent the functional covariable
#of each individual
library(fda)
Perd = diff(range(Wv))
plot(Wv,X_W[1,])
m = length(Wv)
n = dim(dat_F)[1]
nbF = seq(3,m/2,2)
BIC_mat = matrix(NA,nr=length(nbF),nc = n)
for(l in 1:length(nbF))
{
 #Fourier basis for x(t)
 Psi_F = create.fourier.basis(range(Wv)+c(0,0), nbasis = nbF[l],
  period = Perd)
 SF_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_F,lambda=0,
  Lfdobj = 0)
 #plot(SF_mat,col=dat_F$Env,xlab='t',ylab='x(t)')
 Res_mat = t(residuals(SF_mat))
 sigmav = sqrt(rowMeans(Res_mat^2))
 ll_f<-function(Res)
 {
 sigma = sqrt(mean(Res^2))
 sum(dnorm(Res,0,sigma,log=TRUE))
 }
 llv = apply(Res_mat,1,ll_f)
 BIC_v = -2*llv+log(m)*(nbF[l]+1)
 BIC_mat[l,] = BIC_v
 cat('l=',l,'\n')
}
#Optimal nbF in each curve obtained with the BIC
nbFov = apply(BIC_mat,2,function(x)nbF[which.min(x)])
plot(nbFov,xlab='Individual',ylab='Optimal number of basis functions choosen by BIC')
#The median value of the more often selected number of basis functions across all curves
Tb = table(nbFov)
nbFo = as.numeric(names(Tb))[which(Tb==max(Tb))]
nbFo
nbFo = median(nbFo)
nbFo
#Optimal number of B-spline basis functions to represent the functional covariable
#of each individual
nbBS = seq(4,m/2,1)
BIC_mat = matrix(NA,nr=length(nbBS),nc = n)
for(l in 1:length(nbBS))
{
 #Fourier basis for x(t)
 Psi_BS = create.bspline.basis(range(Wv)+c(0,0), nbasis = nbBS[l], norder = 4)
 SBS_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_BS,lambda=0,
  Lfdobj = 0)
 #plot(SBS_mat,col=dat_F$Env,xlab='t',ylab='x(t)')
 Res_mat = t(residuals(SBS_mat))
 sigmav = sqrt(rowMeans(Res_mat^2))
 ll_f<-function(Res)
 {
 sigma = sqrt(mean(Res^2))
 sum(dnorm(Res,0,sigma,log=TRUE))
 }
 llv = apply(Res_mat,1,ll_f)
 #BIC_v = -2*llv+log(m)*(nbBS[l]-4+nbBS[l]+1)
 BIC_v = -2*llv+log(m)*(nbBS[l]+1)
 BIC_mat[l,] = BIC_v
 cat('l=',l,'\n')
}
#Optimal nbBS for each curve obtained with the BIC
nbBSov = apply(BIC_mat,2,function(x)nbBS[which.min(x)])
plot(nbBSov,xlab='Individual',ylab='Optimal number of basis functions choosen by BIC')
Tb = table(nbBSov)
barplot(Tb)
nbBSov = as.numeric(names(Tb))[which(Tb==max(Tb))]
nbBSo = median(nbBSov)
nbBSo
#Fourier and B-spline representations with the “optimal” number
#of basis functions obtained across the curves using the BIC
par(mfrow=c(1,2))
#Fourier representation of all curves using 29 Fourier basis functions
Psi_F = create.fourier.basis(range(Wv), nbasis = nbFo,
  period = Perd)
SF_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_F,lambda=0,
  Lfdobj = 0)
matplot(Wv,fitted(SF_mat),col=dat_F$Env,xlab='t (Wavelengths)',
 ylab='x(t) (Reflectance)',pch=1,type='l',
 main=paste('Fourier representation with\n ',nbFo,'basis functions',sep=' '))
#B-spline representation of all curves using 16 B-spline basis functions
Psi_BS = create.bspline.basis(range(Wv), nbasis = nbBSo)
SBS_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_BS,lambda=0,
  Lfdobj = 0)
matplot(Wv,fitted(SBS_mat),col=dat_F$Env,xlab='t (Wavelengths)',
 ylab='x(t) (Reflectance)',pch=1,type='l',
 main=paste('B-spline representation with\n ',nbBSo,
  'basis functions'',sep=' '))
#Functional regression with Fourier and B-splines
#Computing X for Fourier representation with L1 = 21 Fourier basis
#functions for the beta function
L1 = 21
Phi_F = create.fourier.basis(range(Wv), nbasis = L1,
  period = Perd)
Q = inprod(Phi_F,Psi_F)
c_mat = t(SF_mat$fd$coefs)
X_F = c_mat%*%t(Q)
dim(X_F)
X_F_df = data.frame(dat_W[,1:2],X_F)
#write.csv(X_F_df,file='X_F_df.csv')
#Computing X for B-spline representation with L1 = 21 B-spline basis functions
#for the beta function
L1 = 21
Phi_BS = create.bspline.basis(range(Wv), nbasis = L1,
  norder= 4)
Q = inprod(Phi_BS,Psi_BS)
c_mat = t(SBS_mat$fd$coefs)
X_BS = c_mat%*%t(Q)
dim(X_BS)
X_BS_df = data.frame(dat_W[,1:2],X_BS)
#write.csv(X_BS_df,file='X_BS_df.csv')
#OLS estimation using Fourier representation with L1 = 21 Fourier basis #functions for the beta function
par(mfrow=c(1,2))
yv = dat_F$y
A_F = lm(yv~X_F)
betav = coef(A_F)
#Plot of the 21 estimated Bj’s
#par(mar=c(5,5.1,2,2))
#plot(betav[-1],xlab=expression(j),ylab=expression(hat(beta)[j]))
#betaf_F = eval.basis(Wv,Phi_F)%*%betav[-1]
#plot(Wv,betaf_F)
#Fitted values
yp = fitted(A_F)
plot(yv,yp,xlab='y (Observed)',ylab='yp (Predicted)',
 main='Fourier basis functions \n 29 for x(t) and 21 for B(t)')
abline(a=0,b=1)
mean((yv-yp)^2)
#OLS estimation using Fourier representation with L1 = 21 B-spline basis
#functions for the beta function
yv = dat_F$y
A_BS = lm(yv~X_BS)
betav = coef(A_BS)
#Plot of the 21 estimated Bj’s
#par(mar=c(5,5.1,2,2))
#plot(betav[-1],xlab=expression(j),ylab=expression(hat(beta)[j]))
#betaf_BS = eval.basis(Wv,Phi_BS)%*%betav[-1]
#plot(Wv,betaf_F)
#Fitted values
yp = fitted(A_BS)
plot(yv,yp,xlab='y (Observed)',ylab='yp (Predicted)',
 main='B-spline basis functions \n 16 for x(t) and 21 for B(t)')
abline(a=0,b=1)
mean((yv-yp)^2)
#BIC to choose the optimal number of basis functions for the beta
#function (L1) in the Fourier representation of this
nbF_B = seq(3,29,2)
Tab = data.frame()
for(i in 1:length(nbF_B))
{
 Phi_F = create.fourier.basis(range(Wv), nbasis = nbF_B[i],
  period = Perd)
 Q = inprod(Phi_F,Psi_F)
 c_mat = t(SF_mat$fd$coefs)
 X_F = c_mat%*%t(Q)
 A = lm(yv~X_F)
 BIC = BIC(A)
 Tab = rbind(Tab,data.frame(nb = nbF_B[i],BIC=BIC))
}
plot(Tab$nb,Tab$BIC,xlab='Número de bases',ylab='BIC')
nbFo_B = Tab$nb[which.min(Tab$BIC)]
nbFo_B
#Observed and fitted values with “optimal” number of basis functions for
#the beta function (L1) with the Fourier representation
L1 = nbFo_B
Phi_F = create.fourier.basis(range(Wv), nbasis = L1,
  period = Perd)
Q = inprod(Phi_F,Psi_F)
c_mat = t(SF_mat$fd$coefs)
X_F = c_mat%*%t(Q)
dim(X_F)
A_F = lm(yv~X_F)
betav = coef(A_F)
betaf_F = eval.basis(Wv,Phi_F)%*%betav[-1]
plot(Wv,betaf_F)
#Fitted values
yp = fitted(A_F)
plot(yv,yp,xlab='y (Observed)',ylab='yp (Predicted)')
abline(a=0,b=1)
mean((yv-yp)^2)
#Q-Q Normal
ev = residuals(A_F)
sigma2 = mean(ev^2)
qqnorm(ev/sqrt(sigma2))
abline(a=0,b=1)
#BIC to choose the optimal number of basis functions for the beta
#function (L1) in the B-spline representation of this
nbBS_B = seq(5,45,1)
Tab = data.frame()
for(i in 1:length(nbBS_B))
{
 Phi_BS = create.bspline.basis(range(Wv), nbasis = nbBS_B[i],
  norder = 4)
 Q = inprod(Phi_BS,Psi_BS)
 c_mat = t(SBS_mat$fd$coefs)
 X_BS = c_mat%*%t(Q)
 A = lm(yv~X_BS)
 BIC = BIC(A)
 Tab = rbind(Tab,data.frame(nb = nbBS_B[i],BIC=BIC))
}
plot(Tab$nb,Tab$BIC,xlab='Number of basis functions',ylab='BIC')
nbBSo_B = Tab$nb[which.min(Tab$BIC)]
nbBSo_B
#Observed and fitted values with “optimal” number of basis functions for
#the beta function (L1) with the B-spline representation
L1 = nbBSo_B
Phi_BS = create.bspline.basis(range(Wv), nbasis = L1, norder = 4)
Q = inprod(Phi_BS,Psi_BS)
c_mat = t(SBS_mat$fd$coefs)
X_BS = c_mat%*%t(Q)
dim(X_BS)
A_BS = lm(yv~X_BS)
betav = coef(A_BS)
betaf_BS = eval.basis(Wv,Phi_BS)%*%betav[-1]
plot(Wv,betaf_BS)
#lines(Wv,betaf_F,col=2)
par(mfrow=c(2,2))
#Fourier
#Fitted values
yp = fitted(A_F)
plot(yv,yp,xlab='y (Observed)',ylab='yp (Predicted)')
abline(a=0,b=1)
mean((yv-yp)^2)
#Q-Q Normal
ev = residuals(A_F)
sigma2 = mean(ev^2)
qqnorm(ev/sqrt(sigma2))
abline(a=0,b=1)
#B-spline
#Fitted values
yp = fitted(A_BS)
#par(mfrow=c(1,2),oma = c(0, 0, 2, 0))
plot(yv,yp,xlab='y (Observed)',ylab='yp (Predicted)')#,main='B-spline representation')
abline(a=0,b=1)
mean((yv-yp)^2)
#Q-Q Normal
ev = residuals(A_BS)
sigma2 = mean(ev^2)
qqnorm(ev/sqrt(sigma2))
abline(a=0,b=1)
#mtext("Title for Two Plots", outer = T, cex = 1.5)
mean((yv-yp)^2)
#BIC of the models corresponding to the optimal Fourier and B-spline
#representations
BIC(A_F)
BIC(A_BS)
#Random partition to measure the prediction performance
#of Fourier and B-spline representations
set.seed(1)
MSEP = data.frame()
for(p in 1:10)
{
 Pos_j = sample(n,.20*n)
 dat_F_j = dat_F[-Pos_j,]
 X_W_j = X_W[-Pos_j,]
 #Fourier
 A_F = lm(yv[-Pos_j]~X_F[-Pos_j,])
 #Fitted values
 #yp = predict(A_F,newdata = data.frame(X_F[Pos_j,]))
 yp_F = cbind(1,X_F[Pos_j,])%*%coef(A_F)
 #B-spline
 A_BS = lm(yv[-Pos_j]~X_BS[-Pos_j,])
 yp_BS = cbind(1,X_BS[Pos_j,])%*%coef(A_BS)
 MSEP = rbind(MSEP,data.frame(MSEP_Fourier = mean((yv[Pos_j]-yp_F)^2),
  MSEP_BS = mean((yv[Pos_j]-yp_BS)^2)))
}
MSEP
```

=== 附录 2(例 14.4)

```
rm(list=ls(all=TRUE))
library(fda)
#Example 14.4 (data set of Example 14.3)
load('dat_ls.RData')
#Phenotypic data
dat_F = dat_ls$dat_F
head(dat_F)
yv = dat_F$y
n = length(yv)
#Wavelengths data
dat_W = dat_ls$dat_WL
colnames(dat_W)[1:8]
head(dat_W)[,1:8]
#Wavelengths used
Wv = as.numeric(substring(colnames(dat_W)[-(1:2)],2))
#Reflectance in each individual
X_W = unique(dat_W[,-(1:2)])
X_W = scale(X_W,scale=FALSE)
#Reflectance behavior as a function of wavelength for 10 individuals
W = matrix(Wv,nr=length(Wv),nc=60,byrow = FALSE)
matplot(W,t(X_W),xlab='Wavelengths',ylab='Reflectance',
 col=dat_W$Env,pch=1,cex=0.5)
#Number of Fourier and B-spline basis functions to represent the covariable
#function
nbFo = 29
nbBSo = 16
#Matrix design X computed with Fourier and B-spline bases
#Computing X for Fourier representation with L1 = 21 Fourier basis functions
#for the beta function
L1 = 21
P = diff(range(Wv))
Psi_F = create.fourier.basis(range(Wv), nbasis = nbFo,
  period = P)
SF_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_F,lambda=0,
  Lfdobj = 0)
Phi_F = create.fourier.basis(range(Wv), nbasis = L1,
  period = P)
Q = inprod(Phi_F,Psi_F)
c_mat = t(SF_mat$fd$coefs)
X_F = c_mat%*%t(Q)
dim(X_F)
#Computing X for B-spline representation with L1 = 21 B-spline basis functions
#for the beta function
L1 = 21
Psi_BS = create.bspline.basis(range(Wv), nbasis = nbBSo)
SBS_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_BS,lambda=0,
  Lfdobj = 0)
Phi_BS = create.bspline.basis(range(Wv), nbasis = L1,
  norder= 4)
Q = inprod(Phi_BS,Psi_BS)
c_mat = t(SBS_mat$fd$coefs)
X_BS = c_mat%*%t(Q)
dim(X_BS)
#Smoothing estimation using Fourier representation for the functional
#covariable and L1 = 21 Fourier basis functions for the beta function
par(mfrow=c(1,2))
library(glmnet)
#Penalization with first derivate (Changing the value Lfdobj=1 to Lfdobj=2, the penalty matrix #with second derivates is obtained)
P_mat_F = eval.penalty(Phi_F,Lfdobj=1)
ei_P = eigen(P_mat_F)
gamma = ei_P$vectors
dv = ei_P$values
dv = ifelse(dv<1e-10,0,dv)
X_Fa = X_F%*%gamma
#Grid of lambda values obtained by varying the proportion of variance explained
#by the functional predictor
lamb_FR_f<-function(Xa,dv,K=100,li=1e-1,ls=1-1e-12)
{
 Pos = which(dv<1e-10)
 D_inv = diag(1/dv[-Pos])
 PEV = seq(li,ls,length=K)
 Xa = Xa[,-Pos]
 lambv = (1-PEV)/PEV*mean(diag(Xa%*%D_inv%*%t(Xa)))
 lambv = exp(seq(min(log(lambv)),max(log(lambv)),length=K))
 sort(lambv,decreasing = TRUE)
}
lambda = lamb_FR_f(X_Fa,dv,K=1e2)
#Random cross-validation
y=yv
RP = 100
set.seed(1)
MSEP_df = data.frame(RP=1:RP,MSEP_PFR=NA,MSEP_FR=NA,lamb_o=NA)
for(p in 1:RP)
{
 Pos_tst = sample(n,0.20*n)
 X_F_tr = X_F[-Pos_tst,]; n_tr = dim(X_F_tr)[1]
 y_tr = y[-Pos_tst]; y_tst = y[Pos_tst]
 #FR
 dat_df = data.frame(y=y,X=X_F)
 A_F = lm(y~.,data=dat_df[-Pos_tst,])
 yp_tst = predict(A_F,newdata = dat_df[Pos_tst,])
 MSEP_df$MSEP_FR[p] = mean((y_tst-yp_tst)^2)
 #PFR with first derivative
 A_PFR = cv.glmnet(x =X_Fa[-Pos_tst,],y = y[-Pos_tst] ,alpha = 0,
  nfolds=5,lambda=lambda/n_tr,penalty.factor=dv,
  standardize=FALSE,maxit=1e6)
 #plot(A_PFR)
 MSEP_df$lamb_o[p] = A_PFR$lambda.min
 yp_tst = predict(A_PFR,newx=X_Fa[Pos_tst,], s="lambda.min")[,1]
 MSEP_df$MSEP_PFR[p] = mean((y_tst-yp_tst)^2)
 cat('Partition = ', p,'\n')
}
MSEP_df
#Mean and SD of MSEP across 100 RP
apply(MSEP_df[,-1],2,function(x)c(mean(x),sd(x)))
mean(MSEP_df$MSEP_PFR<MSEP_df$MSEP_FR)
plot(MSEP_df$MSEP_PFR,MSEP_df$MSEP_FR,
 col = ifelse(MSEP_df$MSEP_PFR<MSEP_df$MSEP_FR,
 3,1),xlab='MSEP PFR',ylab='MSEP FR',
 main='Fourier')
abline(a=0, b=1)
#Smoothing estimation using B-spline for the functional
#covariable and L1 = 21 B-spline basis functions for the beta function
library(glmnet)
#Penalization with first derivate (Changing the value Lfdobj=1 to Lfdobj=2, the penalty #matrix with second derivates is obtained)
P_mat_F = eval.penalty(Phi_BS,Lfdobj=1)
ei_P = eigen(P_mat_F)
gamma = ei_P$vectors
dv = ei_P$values
dv = ifelse(dv<1e-10,0,dv)
X_Fa = X_BS%*%gamma
#Grid of lambda values obtained by varying the proportion of variance explained
#by the functional predictor
lamb_FR_f<-function(Xa,dv,K=100,li=1e-1,ls=1-1e-12)
{
 Pos = which(dv<1e-10)
 D_inv = diag(1/dv[-Pos])
 PEV = seq(li,ls,length=K)
 Xa = Xa[,-Pos]
 lambv = (1-PEV)/PEV*mean(diag(Xa%*%D_inv%*%t(Xa)))
 lambv = exp(seq(min(log(lambv)),max(log(lambv)),length=K))
 sort(lambv,decreasing = TRUE)
}
lambda = lamb_FR_f(X_Fa,lambv,K=1e2)
#Random cross-validation
y=yv
RP = 100
set.seed(1)
MSEP_df = data.frame(RP=1:RP,MSEP_PFR=NA,MSEP_FR=NA,lamb_o=NA)
for(p in 1:RP)
{
 Pos_tst = sample(n,0.20*n)
 X_F_tr = X_BS[-Pos_tst,]; n_tr = dim(X_F_tr)[1]
 y_tr = y[-Pos_tst]; y_tst = y[Pos_tst]
 #FR
 dat_df = data.frame(y=y,X=X_BS)
 A_F = lm(y~.,data=dat_df[-Pos_tst,])
 yp_tst = predict(A_F,newdata = dat_df[Pos_tst,])
 MSEP_df$MSEP_FR[p] = mean((y_tst-yp_tst)^2)
 #PFR with first derivative
 A_PFR = cv.glmnet(x =X_Fa[-Pos_tst,],y = y[-Pos_tst] ,alpha = 0,
  nfolds=5,lambda=lambda/n_tr,penalty.factor=dv,
  standardize=FALSE,maxit=1e6)
 #plot(A_PFR)
 MSEP_df$lamb_o[p] = A_PFR$lambda.min
 yp_tst = predict(A_PFR,newx=X_Fa[Pos_tst,], s="lambda.min")[,1]
 MSEP_df$MSEP_PFR[p] = mean((y_tst-yp_tst)^2)
 cat('Partition = ', p,'\n')
}
MSEP_df
#Mean and SD of MSEP across 100 RP
apply(MSEP_df[,-1],2,function(x)c(mean(x),sd(x)))
mean(MSEP_df$MSEP_PFR<MSEP_df$MSEP_FR)
plot(MSEP_df$MSEP_PFR,MSEP_df$MSEP_FR,
 col = ifelse(MSEP_df$MSEP_PFR<MSEP_df$MSEP_FR,
 3,1),xlab='MSEP PFR',ylab='MSEP FR',
 main='B-spline')
abline(a=0,b=1)
```

=== 附录 3(例 14.5)

```
rm(list=ls(all=TRUE))
library(fda)
#Example 14.5
load('dat_ls.RData')
#Phenotypic data
dat_F = dat_ls$dat_F
head(dat_F)
yv = dat_F$y
n = length(yv)
#Wavelengths data
dat_W = dat_ls$dat_WL
colnames(dat_W)[1:8]
head(dat_W)[,1:8]
#Wavelengths used
Wv = as.numeric(substring(colnames(dat_W)[-(1:2)],2))
#Reflectance in each individual
X_W = unique(dat_W[,-(1:2)])
X_W = scale(X_W,scale=FALSE)
#Number of Fourier and B-spline basis functions to represent the covariable
#function
nbFo = 29
nbBSo = 16
#Functional regression with Fourier and B-splines
#Computing X for Fourier representation with L1 = 21 Fourier basis functions
#for the beta function
L1 = 21
P = diff(range(Wv))
Psi_F = create.fourier.basis(range(Wv), nbasis = nbFo,
  period = P)
SF_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_F,lambda=0,
  Lfdobj = 0)
Phi_F = create.fourier.basis(range(Wv), nbasis = L1,
  period = P)
Q = inprod(Phi_F,Psi_F)
c_mat = t(SF_mat$fd$coefs)
X_F = c_mat%*%t(Q)
dim(X_F)
#Computing X for B-spline representation with L1 = 21 B-spline basis functions
#for the beta function
L1 = 21
Psi_BS = create.bspline.basis(range(Wv), nbasis = nbBSo)
SBS_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_BS,lambda=0,
  Lfdobj = 0)
Phi_BS = create.bspline.basis(range(Wv), nbasis = L1,
  norder= 4)
Q = inprod(Phi_BS,Psi_BS)
c_mat = t(SBS_mat$fd$coefs)
X_BS = c_mat%*%t(Q)
dim(X_BS)
#Smoothing estimation using Fourier representation for the functional
#covariable and L1 = 21 Fourier basis functions for the beta function
par(mfrow=c(1,2))
library(glmnet)
#Penalization with first derivate
P_mat_F = eval.penalty(Phi_F,Lfdobj=1)
ei_P = eigen(P_mat_F)
gamma = ei_P$vectors
dv = ei_P$values
dv = ifelse(dv<1e-10,0,dv)
X_Fa = X_F%*%gamma
#Grid of lambda values obtained by varying the proportion of variance explained
#by the functional predictor
lamb_FR_f<-function(Xa,dv,K=100,li=1e-1,ls=1-1e-12)
{
 Pos = which(dv<1e-10)
 D_inv = diag(1/dv[-Pos])
 PEV = seq(li,ls,length=K)
 Xa = Xa[,-Pos]
 lambv = (1-PEV)/PEV*mean(diag(Xa%*%D_inv%*%t(Xa)))
 lambv = exp(seq(min(log(lambv)),max(log(lambv)),length=K))
 sort(lambv,decreasing = TRUE)
}
lambda = lamb_FR_f(X_Fa,dv,K=1e2)
y=yv
library(BGLR)
#Linear predictor specification in BGLR for the PBFR model
Pos = which(dv>0)
#Matrix design for the non-penalized columns of X^a
X_Fa1 = X_Fa[,-Pos]
#Matrix design for the penalized columns of X^a
X_Fa2 = X_Fa[,Pos]%*%diag(1/sqrt(dv[Pos]))
ETA = list(list(X=X_Fa1,model='FIXED'),list(X=X_Fa2,model='BRR'))
#Linear predictor specification in BGLR for the BFR model
ETA_NP = list(list(X=X_F[,1],model='FIXED'),list(X=X_F[,-1],model='BRR'))
#Random cross-validation
RP = 100
set.seed(1)
MSEP_df = data.frame(RP=1:RP,MSEP_PFR=NA,MSEP_FR=NA,lamb_o=NA)
for(p in 1:RP)
{
 Pos_tst = sample(n,0.20*n)
 X_F_tr = X_F[-Pos_tst,]; n_tr = dim(X_F_tr)[1]
 y_tr = y[-Pos_tst]; y_tst = y[Pos_tst]
 #FR
 dat_df = data.frame(y=y,X=X_F)
 A_F = lm(y~.,data=dat_df[-Pos_tst,])
 yp_tst = predict(A_F,newdata = dat_df[Pos_tst,])
 MSEP_df$MSEP_FR[p] = mean((y_tst-yp_tst)^2)
 #PFR with first derivative
 A_PFR = cv.glmnet(x =X_Fa[-Pos_tst,],y = y[-Pos_tst] ,alpha = 0,
  nfolds=5,lambda=lambda/n_tr,
  penalty.factor=dv,
  standardize=FALSE,maxit=1e6)
 MSEP_df$lamb_o[p] = A_PFR$lambda.min
 yp_tst = predict(A_PFR,newx=X_Fa[Pos_tst,], s="lambda.min")[,1]
 MSEP_df$MSEP_PFR[p] = mean((y_tst-yp_tst)^2)
 #BGLR
 y_NA = y
 y_NA[Pos_tst] = NA
 A_BGLR = BGLR(y_NA,ETA= ETA,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR[p] = mean((y_tst-yp_tst)^2)
 A_BGLR = BGLR(y_NA,ETA= ETA_NP,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR_NP[p] = mean((y_tst-yp_tst)^2)
 cat('Partition = ', p,'\n')
}
MSEP_df
#Mean and SD of MSEP across 10 RP
Tab = apply(MSEP_df[,-1],2,function(x)c(mean(x),sd(x)))
Tab
#Smoothing estimation using B-spline representation for the functional
#covariable and L1 = 21 B-spline basis functions for the beta function
library(glmnet)
#Penalization with first derivate
P_mat_F = eval.penalty(Phi_BS,Lfdobj=1)
ei_P = eigen(P_mat_F)
gamma = ei_P$vectors
dv = ei_P$values
dv = ifelse(dv<1e-10,0,dv)
X_Fa = X_BS%*%gamma
#Grid of lambda values obtained by varying the proportion of variance explained
#by the functional predictor
lamb_FR_f<-function(Xa,dv,K=100,li=1e-1,ls=1-1e-12)
{
 Pos = which(dv<1e-10)
 D_inv = diag(1/dv[-Pos])
 PEV = seq(li,ls,length=K)
 Xa = Xa[,-Pos]
 lambv = (1-PEV)/PEV*mean(diag(Xa%*%D_inv%*%t(Xa)))
 lambv = exp(seq(min(log(lambv)),max(log(lambv)),length=K))
 sort(lambv,decreasing = TRUE)
}
lambda = lamb_FR_f(X_Fa,dv,K=1e2)
#Random cross-validation
y=yv
library(BGLR)
Pos = which(dv>0)
X_Fa1 = X_Fa[,-Pos]
X_Fa2 = X_Fa[,Pos]%*%diag(1/sqrt(dv[Pos]))
ETA = list(list(X=X_Fa1,model='FIXED'),list(X=X_Fa2,model='BRR'))
ETA_NP = list(list(X=X_BS,model='BRR'))
RP = 100
set.seed(1)
MSEP_df = data.frame(RP=1:RP,MSEP_PFR=NA,MSEP_FR=NA,lamb_o=NA)
for(p in 1:100)
{
 Pos_tst = sample(n,0.20*n)
 X_F_tr = X_BS[-Pos_tst,]; n_tr = dim(X_F_tr)[1]
 y_tr = y[-Pos_tst]; y_tst = y[Pos_tst]
 #FR
 dat_df = data.frame(y=y,X=X_BS)
 A_F = lm(y~.,data=dat_df[-Pos_tst,])
 yp_tst = predict(A_F,newdata = dat_df[Pos_tst,])
 MSEP_df$MSEP_FR[p] = mean((y_tst-yp_tst)^2)
 #PFR with first derivative
 A_PFR = cv.glmnet(x =X_Fa[-Pos_tst,],y = y[-Pos_tst] ,alpha = 0,
  nfolds=5,lambda=lambda/n_tr,penalty.factor=dv,
  standardize=FALSE,maxit=1e6)
 #plot(A_PFR)
 MSEP_df$lamb_o[p] = A_PFR$lambda.min
 yp_tst = predict(A_PFR,newx=X_Fa[Pos_tst,], s="lambda.min")[,1]
 MSEP_df$MSEP_PFR[p] = mean((y_tst-yp_tst)^2)
 #BGLR
 y_NA = y
 y_NA[Pos_tst] = NA
 A_BGLR = BGLR(y_NA,ETA= ETA,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR[p] = mean((y_tst-yp_tst)^2)
 A_BGLR = BGLR(y_NA,ETA= ETA_NP,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR_NP[p] = mean((y_tst-yp_tst)^2)
 cat('Partition = ', p,'\n')
}
MSEP_df
#Mean and SD of MSEP across 100 RP
Tab = apply(MSEP_df[,-1],2,function(x)c(mean(x),sd(x)))
Tab
```

=== 附录 4(例 14.6)

它与例 14.5 所用 R 代码相同,但现在需要在相应预测变量中加入环境设计矩阵:

```
rm(list=ls(all=TRUE))
library(fda)
#Example 14.6
load('dat_ls.RData')
#Phenotypic data
dat_F = dat_ls$dat_F
head(dat_F)
yv = dat_F$y
n = length(yv)
#Wavelengths data
dat_W = dat_ls$dat_WL
colnames(dat_W)[1:8]
head(dat_W)[,1:8]
#Wavelengths used
Wv = as.numeric(substring(colnames(dat_W)[-(1:2)],2))
#Reflectance in each individual
X_W = unique(dat_W[,-(1:2)])
X_W = scale(X_W,scale=FALSE)
#Reflectance behavior as a function of wavelength for 10 individuals
W = matrix(Wv,nr=length(Wv),nc=60,byrow = FALSE)
matplot(W,t(X_W),xlab='Wavelengths',ylab='Reflectance',
 col=dat_W$Env,pch=1,cex=0.5)
#Number of Fourier and B-spline basis functions to represent the covariable
#function
nbFo = 29
nbBSo = 16
#-----
#Functional regression with Fourier and B-splines
#---
#Computing X for Fourier representation with L1 = 21 Fourier basis functions
#for the beta function
L1 = 21
P = diff(range(Wv))
Psi_F = create.fourier.basis(range(Wv), nbasis = nbFo,
  period = P)
SF_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_F,lambda=0,
  Lfdobj = 0)
Phi_F = create.fourier.basis(range(Wv), nbasis = L1,
  period = P)
Q = inprod(Phi_F,Psi_F)
c_mat = t(SF_mat$fd$coefs)
X_F = c_mat%*%t(Q)
dim(X_F)
#Computing X for B-spline representation with L1 = 21 B-spline basis functions
#for the beta function
L1 = 21
Psi_BS = create.bspline.basis(range(Wv), nbasis = nbBSo)
SBS_mat = smooth.basisPar(argvals = Wv,
  y =t(X_W), fdobj = Psi_BS,lambda=0,
  Lfdobj = 0)
Phi_BS = create.bspline.basis(range(Wv), nbasis = L1,
  norder= 4)
Q = inprod(Phi_BS,Psi_BS)
c_mat = t(SBS_mat$fd$coefs)
X_BS = c_mat%*%t(Q)
dim(X_BS)
#----
#Smoothing estimation using Fourier representation for the functional
#covariable and L1 = 21 Fourier basis functions for the beta function
#----
par(mfrow=c(1,2))
library(glmnet)
#Penalization with first derivate
P_mat_F = eval.penalty(Phi_F,Lfdobj=1)
ei_P = eigen(P_mat_F)
gamma = ei_P$vectors
dv = ei_P$values
dv = ifelse(dv<1e-10,0,dv)
X_Fa = X_F%*%gamma
#Grid of lambda values obtained by varying the proportion of variance explained
#by the functional predictor
lamb_FR_f<-function(Xa,dv,K=100,li=1e-1,ls=1-1e-12)
{
 Pos = which(dv<1e-10)
 D_inv = diag(1/dv[-Pos])
 PEV = seq(li,ls,length=K)
 Xa = Xa[,-Pos]
 lambv = (1-PEV)/PEV*mean(diag(Xa%*%D_inv%*%t(Xa)))
 lambv = exp(seq(min(log(lambv)),max(log(lambv)),length=K))
 sort(lambv,decreasing = TRUE)
}
lambda = lamb_FR_f(X_Fa,dv,K=1e2)
y=yv
library(BGLR)
#Linear predictor specification in BGLR for the PBFR model
Pos = which(dv>0)
#Matrix design for the non-penalized columns of X^a
X_Fa1 = X_Fa[,-Pos]
#Matrix design for the penalized columns of X^a
X_Fa2 = X_Fa[,Pos]%*%diag(1/sqrt(dv[Pos]))
#Matrix design of environment
X_E = model.matrix(~0+Env,data=dat_F)[,-1]
#Linear predictor to PBFR + Env effect
ETA = list(list(X=X_E,model='FIXED'),list(X=X_Fa1,model='FIXED'),list(X=X_Fa2,model='BRR'))
# Linear predictor to BFR + Env effect
ETA_NP = list(list(X=X_E,model='FIXED'),list(X=X_F[,1],
  model='FIXED'),list(X=X_F[,-1],model='BRR'))
#Random cross-validation
RP = 100
set.seed(1)
MSEP_df = data.frame(RP=1:RP,MSEP_PFR=NA,MSEP_FR=NA,lamb_o=NA)
for(p in 1:RP)
{
 Pos_tst = sample(n,0.20*n)
 X_F_tr = X_F[-Pos_tst,]; n_tr = dim(X_F_tr)[1]
 y_tr = y[-Pos_tst]; y_tst = y[Pos_tst]
 #FR
 dat_df = data.frame(y=y,X=X_F)
 A_F = lm(y~.,data=dat_df[-Pos_tst,])
 yp_tst = predict(A_F,newdata = dat_df[Pos_tst,])
 MSEP_df$MSEP_FR[p] = mean((y_tst-yp_tst)^2)
 #PFR with first derivative
 A_PFR = cv.glmnet(x =X_Fa[-Pos_tst,],y = y[-Pos_tst] ,alpha = 0,
  nfolds=5,lambda=lambda/n_tr,
  penalty.factor=dv,
  standardize=FALSE,maxit=1e6)
 MSEP_df$lamb_o[p] = A_PFR$lambda.min
 yp_tst = predict(A_PFR,newx=X_Fa[Pos_tst,], s="lambda.min")[,1]
 MSEP_df$MSEP_PFR[p] = mean((y_tst-yp_tst)^2)
 #BGLR
 y_NA = y
 y_NA[Pos_tst] = NA
 A_BGLR = BGLR(y_NA,ETA= ETA,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR[p] = mean((y_tst-yp_tst)^2)
 A_BGLR = BGLR(y_NA,ETA= ETA_NP,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR_NP[p] = mean((y_tst-yp_tst)^2)
 cat('Partition = ', p,'\n')
}
MSEP_df
#Mean and SD of MSEP across 10 RP
Tab = apply(MSEP_df[,-1],2,function(x)c(mean(x),sd(x)))
Tab
#---
#Smoothing estimation using B-spline representation for the functional
#covariable and L1 = 21 B-spline basis functions for the beta function
#---
library(glmnet)
#Penalization with first derivate
P_mat_F = eval.penalty(Phi_BS,Lfdobj=1)
ei_P = eigen(P_mat_F)
gamma = ei_P$vectors
dv = ei_P$values
dv = ifelse(dv<1e-10,0,dv)
X_Fa = X_BS%*%gamma
#Grid of lambda values obtained by varying the proportion of variance explained
#by the functional predictor
lamb_FR_f<-function(Xa,dv,K=100,li=1e-1,ls=1-1e-12)
{
 Pos = which(dv<1e-10)
 D_inv = diag(1/dv[-Pos])
 PEV = seq(li,ls,length=K)
 Xa = Xa[,-Pos]
 lambv = (1-PEV)/PEV*mean(diag(Xa%*%D_inv%*%t(Xa)))
 lambv = exp(seq(min(log(lambv)),max(log(lambv)),length=K))
 sort(lambv,decreasing = TRUE)
}
lambda = lamb_FR_f(X_Fa,dv,K=1e2)
#Random cross-validation
y=yv
library(BGLR)
Pos = which(dv>0)
X_Fa1 = X_Fa[,-Pos]
X_Fa2 = X_Fa[,Pos]%*%diag(1/sqrt(dv[Pos]))
#Matrix design of environment
X_E = model.matrix(~0+Env,data=dat_F)[,-1]
#Linear predictor to PBFR + Env effect
ETA = list(list(X=X_E,model='FIXED'),list(X=X_Fa1,model='FIXED'),
  list(X=X_Fa2,model='BRR'))
#Linear predictor to BFR + Env effect
ETA_NP = list(list(X=X_E,model='FIXED'),list(X=X_BS,model='BRR'))
RP = 100
set.seed(1)
MSEP_df = data.frame(RP=1:RP,MSEP_PFR=NA,MSEP_FR=NA,lamb_o=NA)
for(p in 1:100)
{
 Pos_tst = sample(n,0.20*n)
 X_F_tr = X_BS[-Pos_tst,]; n_tr = dim(X_F_tr)[1]
 y_tr = y[-Pos_tst]; y_tst = y[Pos_tst]
 #FR
 dat_df = data.frame(y=y,X=X_BS)
 A_F = lm(y~.,data=dat_df[-Pos_tst,])
 yp_tst = predict(A_F,newdata = dat_df[Pos_tst,])
 MSEP_df$MSEP_FR[p] = mean((y_tst-yp_tst)^2)
 #PFR with first derivative
 A_PFR = cv.glmnet(x =X_Fa[-Pos_tst,],y = y[-Pos_tst] ,alpha = 0,
  nfolds=5,lambda=lambda/n_tr,penalty.factor=dv,
  standardize=FALSE,maxit=1e6)
 #plot(A_PFR)
 MSEP_df$lamb_o[p] = A_PFR$lambda.min
 yp_tst = predict(A_PFR,newx=X_Fa[Pos_tst,], s="lambda.min")[,1]
 MSEP_df$MSEP_PFR[p] = mean((y_tst-yp_tst)^2)
 #BGLR
 y_NA = y
 y_NA[Pos_tst] = NA
 A_BGLR = BGLR(y_NA,ETA= ETA,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR[p] = mean((y_tst-yp_tst)^2)
 A_BGLR = BGLR(y_NA,ETA= ETA_NP,nIter=1e4, burnIn = 1e3,verbose=FALSE)
 yp_tst = A_BGLR$yHat[Pos_tst]
 MSEP_df$MSEP_BGLR_NP[p] = mean((y_tst-yp_tst)^2)
 cat('Partition = ', p,'\n')
}
MSEP_df
#Mean and SD of MSEP across 100 RP
Tab = apply(MSEP_df[,-1],2,function(x)c(mean(x),sd(x)))
Tab
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Cardot H, Sarda P (2006) Linear regression models for functional data. In: Sperlich S, Härdle W, Aydınlı G (eds) The art of semiparametrics. Contributions to statistics. Physica-Verlag HD],
  [\[2\]], [Górecki T, Krzyśko M, Waszak Ł, Wołyński W (2018) Selected statistical methods of data analysis for multivariate functional data. Stat Pap 59(1):153–182],
  [\[3\]], [Hastie T, Tibshirani R, Friedman J (2009) The elements of statistical learning: data mining, inference, and prediction. Springer, USA],
  [\[4\]], [Montesinos-López OA, Montesinos-López A, Crossa J, de Los Campos G, Alvarado G, Mondal S, Rutkoski J, González-Pérez L, Burgueño J (2017a) Predicting grain yield using canopy hyperspectral reflectance in wheat breeding data. Plant Methods 13(4). https://doi.org/10.1186/s13007-016-0154-2],
  [\[5\]], [Montesinos-López A, Montesinos-López OA, Cuevas J, Mata-López WA, Burgueño J, Mondal S, Huerta J, Singh R, Autrique E, González-Pérez L, Crossa J (2017b) Genomic Bayesian functional regression models with interactions for predicting wheat grain yield using hyper-spectral image data. Plant Methods 13(62). https://doi.org/10.1186/s13007-017-0212-4],
  [\[6\]], [Perperoglou A, Sauerbrei W, Abrahamowicz M, Schmid M (2019) A review of spline function procedures in R. BMC Med Res Methodol 19(46):1–16],
  [\[7\]], [Quarteroni A, Sacco R, Saleri F (2000) Numerical mathematics. Springer],
  [\[8\]], [Ramsay J, Hooker G, Graves S (2009) Functional data analysis with R and MATLAB. Springer],
  [\[9\]], [Ruppert D, Wand MP, Carroll RJ (2003) Semiparametric regression. Cambridge University Press, Cambridge],
  [\[10\]], [Shizgal BD, Jung JH (2003) Towards the resolution of the Gibbs phenomena. J Comput Appl Math 161(1):41–65],
  [\[11\]], [Usset J, Staicu AM, Maity A (2016) Interaction models for functional regression. Comput Stat Data Anal 94:317–329. https://doi.org/10.1016/j.csda.2015.08.020],
)

