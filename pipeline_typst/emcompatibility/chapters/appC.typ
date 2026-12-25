#import "../template.typ": *
#import "../figures.typ": *

#h1[附录 C　矢量]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  自然定律不过是上帝的数学思想。\ 
  ——欧几里得，几何学之父
]

本附录简要介绍欧几里得矢量几何。电磁学需要欧几里得矢量几何，因为我们必须处理矢量场。

#h2[C.1　矢量定义]

矢量是有向线段，具有两个性质：方向与大小。图 C.1 给出直角坐标系中矢量 $arrow(A)$ 及其投影矢量 $arrow(A)_x$、$arrow(A)_y$、$arrow(A)_z$，单位矢量为 $arrow(a)_x$、$arrow(a)_y$、$arrow(a)_z$ [1]。

#fig("C.1", [直角坐标系中的单个矢量], image("../figures/figC.1.svg", width: 42%))

#h2[C.2　矢量之和]

矢量 $arrow(A)$ 与 $arrow(B)$ 之和见图 C.2。矢量加法满足交换律 [1]；即：

#eqn("C.1", $ arrow(A) + arrow(B) = arrow(B) + arrow(A) $)

#fig("C.2", [两个矢量之和], image("../figures/figC.2.svg", width: 48%))

#h2[C.3　矢量与标量相乘]

矢量 $arrow(A)$ 与标量 $k$（标量只有大小没有方向）相乘时，矢量 $arrow(A)$ 改变其大小。此外，若标量为负，矢量 $arrow(A)$ 还改变方向（方向反转，见图 C.3）[1]。

#fig("C.3", [矢量与标量相乘], image("../figures/figC.3.svg", width: 60%))

#h2[C.4　矢量点积]

点积——也称标量积——满足交换律，定义为 [1]：

#eqn("C.2", $ arrow(A) · arrow(B) = arrow(B) · arrow(A) = |arrow(A)| |arrow(B)| cos(phi_(A B)) $)

其中：

#dlist((
  ([$|arrow(A)|$], [矢量 $arrow(A)$ 的大小]),
  ([$|arrow(B)|$], [矢量 $arrow(B)$ 的大小]),
  ([$phi_(A B)$], [矢量 $arrow(A)$ 与 $arrow(B)$ 之间的最小夹角 [rad]]),
))

矢量点积的结果是标量（图 C.4）。标量积可解释为矢量大小 $|arrow(A)|$ 与矢量 $arrow(B)$ 在 $arrow(A)$ 上投影大小之积，或可解释为矢量大小 $|arrow(B)|$ 与矢量 $arrow(A)$ 在 $arrow(B)$ 上投影大小之积。

#fig("C.4", [用于点积的投影], image("../figures/figC.4.svg", width: 44%))

#h2[C.5　矢量叉积]

矢量 $arrow(A)$ 与 $arrow(B)$ 的矢量叉积定义为 [1]：

#eqn("C.3", $ arrow(A) × arrow(B) = - arrow(B) × arrow(A) = |arrow(A)| |arrow(B)| sin(phi_(A B)) arrow(a)_n $)

其中：

#dlist((
  ([$|arrow(A)|$], [矢量 $arrow(A)$ 的大小]),
  ([$|arrow(B)|$], [矢量 $arrow(B)$ 的大小]),
  ([$phi_(A B)$], [矢量 $arrow(A)$ 与 $arrow(B)$ 之间的最小夹角 [rad]]),
  ([$arrow(a)_n$], [垂直于包含 $arrow(A)$ 与 $arrow(B)$ 平面的单位矢量]),
))

矢量叉积 $arrow(A) × arrow(B)$ 的方向由右手定则确定（图 C.5）：拇指指向叉积的第一个矢量方向，食指指向叉积的第二个矢量方向，最后中指指向叉积 $arrow(a)_n$ 的方向。对于 $arrow(Z) = arrow(X) × arrow(Y)$ 的右手定则见图 C.6。

#fig("C.5", [两个矢量的叉积], image("../figures/figC.5.svg", width: 38%))

#fig("C.6", [以 200 瑞士法郎纸币示意的右手定则 [2]], image("../figures/figC.6.png", width: 70%))

#h2[参考文献]

#ref-entry[[1] Clayton R. Paul and Syed A. Nasar. Introduction to electromagnetic fields. McGraw-Hill, 1982.]
#ref-entry[[2] Zürich (Schweiz) Schweizerische Nationalbank. Die 200-Franken-Note. Oct. 21, 2021. URL https://www.snb.ch/de/iabout/cash/series9/design_series9/id/cash_series9_design_200.]
