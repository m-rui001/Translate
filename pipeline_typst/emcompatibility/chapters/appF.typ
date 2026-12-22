#import "../template.typ": *
#import "../figures.typ": *

#h1[附录 F　积分变换]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  傅里叶是一首数学诗。\ 
  ——开尔文勋爵
]

本附录以紧凑形式介绍最常用的积分变换。积分变换用于把时域信号变换到频域，或用于控制系统与滤波器设计。

#h2[F.1　傅里叶级数]

傅里叶级数应用于连续周期信号。频谱是离散的。信号 $x(t)$ 的复傅里叶系数 $c_n$ 的计算公式如下 [2]：

#eqn("F.1", $ x(t) = sum_(n = -infinity)^infinity c_n · e^(j omega_0 n t) $)
#eqn("F.2", $ c_n = 1/T · integral_0^T x(t) · e^(-j omega_0 n t) · d t $)

$omega_0 = 2 pi f_0$，$f_0 = 1\/T$，其中 $T$ [s] 是信号 $x(t)$ 的周期长度，$f_0$ [Hz] 是信号 $x(t)$ 的基波，$omega_0$ [rad] 是信号 $x(t)$ 的基波角频率，$j = sqrt(-1)$，$n$ 表示第 $n$ 次谐波频率 $[0, 1, 2, ...]$。

#h2[F.2　傅里叶变换]

傅里叶变换应用于连续非周期信号。频谱是连续的。信号 $x(t)$ 的傅里叶变换与逆傅里叶变换公式如下 [2]：

#eqn("F.3", $ X(omega) = integral_(-infinity)^infinity x(t) · e^(-j omega t) · d t $)
#eqn("F.4", $ x(t) = 1/(2 pi) · integral_(-infinity)^infinity X(omega) · e^(j omega t) · d omega $)

其中 $X(omega)$ 是 $x(t)$ 的傅里叶变换（频谱），$omega$ 为角频率 [rad]，$j = sqrt(-1)$，$t$ 为时间 [s]。

#h2[F.3　离散傅里叶变换（DFT）]

离散傅里叶变换应用于离散周期信号。频谱是离散的。DFT 也通过周期延拓时域非周期信号使其可用 DFT 计算，从而应用于非周期信号。DFT 是迄今现代傅里叶分析最常用的方法。快速傅里叶变换（FFT）是计算 DFT 的快速算法（若块长度 $N$ 是 2 的幂）[1]。

#eqn("F.5", $ X[k] = sum_(n = 0)^(N-1) x[n] · e^(-j (2 pi f_s)/N k n), quad k = 0, 1, 2, ..., N - 1 $)
#eqn("F.6", $ x[n] = 1/N · sum_(k = 0)^(N-1) X[k] · e^(j (2 pi f_s)/N k n), quad n = 0, 1, 2, ..., N - 1 $)

$omega_k = (2 pi f_s)/N k$，$f_s = 1\/T_s$，其中 $X$ 是 $x$ 的频谱，$X[k]$ 是频谱在 $omega_k$ 处的第 $k$ 个样本。$x[n]$ 是离散时间信号第 $n$ 个样本的幅度，采样时间为 $T_s$ [s]，采样频率为 $f_s$ [Hz]。在数字信号处理文献中，$f_s$ [Hz] 常设为 1，DFT 与 IDFT 方程简化为：

#eqn("F.7", $ X[k] = sum_(n = 0)^(N-1) x[n] · e^(-j 2 pi/N k n), quad k = 0, 1, 2, ..., N - 1 $)
#eqn("F.8", $ x[n] = 1/N · sum_(k = 0)^(N-1) X[k] · e^(j 2 pi/N k n), quad n = 0, 1, 2, ..., N - 1 $)

$omega_k = (2 pi)/N k$，$f_s = 1$，$T_s = 1$。

#h2[F.4　离散时间傅里叶变换（DTFT）]

离散时间傅里叶变换应用于离散非周期信号。频谱是连续的。DTFT 可视为 DFT 长度 $N$ 趋于无穷大的形式 [1]。

#eqn("F.9", $ X(dot omega) = sum_(n = -infinity)^infinity x[n] · e^(-j dot omega n) $)
#eqn("F.10", $ x[n] = 1/(2 pi) integral_(-pi)^pi X(dot omega) · e^(j dot omega n) · d dot omega $)

$dot omega = omega T_s$，$f_s = 1\/T_s$，其中 $X$ 是 $x$ 的频谱，$x[n]$ 是离散时间信号第 $n$ 个样本的信号幅度，采样时间为 $T_s$ [s]，采样频率为 $f_s$ [Hz]。$dot omega$ 表示连续归一化弧度频率变量 $[-pi ... +pi]$。$dot omega$ 是角频率 $omega$ [rad] 与采样时间 $T_s$ [s] 的乘积。

#h2[F.5　拉普拉斯变换]

拉普拉斯变换与傅里叶分析一样属于积分变换群。此处为完整起见提及。拉普拉斯变换用于系统分析（例如控制系统、滤波器），而傅里叶变换用于信号分析 [1]。

#eqn("F.11", $ X(s) = cal(L){x(t)} = integral_(-infinity)^infinity x(t) · e^(-s t) · d t $)

$s = sigma + j omega$，其中 $X$ 是 $x$ 的拉普拉斯变换，$t$ [s] 是时间（实变量），$s = sigma + j omega$ 是复变量，其实部为 $sigma$，虚部为角频率 $omega$ [rad]。当 $sigma = 0$ 时，拉普拉斯变换退化为傅里叶变换。

#h2[F.6　Z 变换]

单边 Z 变换从 $n = 0$ 开始（而非 $n = -infinity$，因为信号通常定义为从时间 $n = 0$ 开始，且滤波器常被假设为因果），是拉普拉斯变换的时间离散对应，$z = e^(s T_s) = e^((sigma + j omega) T_s)$ [1]。

#eqn("F.12", $ X[z] = sum_(n = 0)^infinity x[n] · z^(-n) $)

$z = e^(s T_s)$，$s = sigma + j omega$，$f_s = 1\/T_s$，其中 $X$ 是 $x$ 的 Z 变换，$z$ 是复变量，$x[n]$ 是离散时间信号第 $n$ 个样本，采样时间为 $T_s$ [s]，采样频率为 $f_s$ [Hz]。

#h2[参考文献]

#ref-entry[[1] Julius Orion Smith III. State Administration for Market Regulation (SAMR). Stanford University – Center for Computer Research in Music and Acoustics (CCRMA). Feb. 26, 2021. URL: https://ccrma.stanford.edu/~jos/.]
#ref-entry[[2] Clayton R. Paul. Introduction to electromagnetic compatibility. 2nd edition. John Wiley & Sons Inc., 2008.]
