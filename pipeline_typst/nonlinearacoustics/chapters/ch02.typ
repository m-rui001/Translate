#import "../template.typ": *

= 第 2 章　参数 B/A

#align(center)[#text(size: 9.5pt, fill: luma(90))[Robert T. Beyer] ]

== 2.1 引言

比值 B/A 如今已成为非线性声学领域的一个常用术语，它起源于将介质中压强的变化按密度的变化作泰勒级数展开。这些变化是在可逆、绝热且化学成分恒定的条件下进行的。在非线性声学中，现行记号也许最早由 Fox 和 Wallace（1954）采用。#footnote[更早之前，Biquard（1936）曾报道过一个等价的比值，归功于 Langevin 在 1923 年的讲演，其中涉及将密度按压强作泰勒级数展开的系数，以及将压强作为质点速度的函数展开的系数。利用这些系数，Langevin 得到了非线性系数 $beta$ 的表达式，与今天所用的相同（见 1.4 节末）。在这一时期之前，非线性声学的重点在于理想气体中的传播，对于理想气体，显式状态方程是已知的，因此无需泰勒级数展开。] 这些作者还指出了一个并非总被注意到的事实，即展开应当在绝热条件下进行。量 B/A 正比于泰勒级数中二次项系数与线性项系数之比。因此，它表征了对于任意流体声速的主要有限振幅贡献。它对行波平面波传播速度的影响通过非线性系数 $beta = 1 + B/2A$ 体现出来。

== 2.2 定义

将状态方程 $P = P(rho, s)$ 沿等熵线 $s = s_0$ 作泰勒级数展开，得

#eqn("2.1")[$ P - P_0 = (partial P)/(partial rho)_(s,0)(rho - rho_0) + 1/(2!) (partial^2 P)/(partial rho^2)_(s,0)(rho - rho_0)^2 + dots $]

其中 $P$ 和 $rho$ 分别为压强和密度，$P_0$ 和 $rho_0$ 为它们的未扰动值或环境值，$s$ 为比熵。式（2.1）中的偏导数 $(partial P / partial rho)_s$、$(partial^2 P / partial rho^2)_s$ 等均在未扰动状态 $(rho_0, s_0)$ 处取值；这由下标 0 表示，本章中对偏导数的环境值均采用同样的记号。式（2.1）可以更简洁地写成

#eqn("2.2")[$ p = A rho/rho_0 + B/(2!) (rho/rho_0)^2 + C/(3!) (rho/rho_0)^3 + dots $]

其中 $p = P - P_0$ 为声压，$rho' = rho - rho_0$ 为超密度，且

#eqn("2.3")[$ A = rho_0 (partial P)/(partial rho)_(s,0) equiv rho_0 c_0^2, $]

#eqn("2.4")[$ B = rho_0^2 (partial^2 P)/(partial rho^2)_(s,0), $]

#eqn("2.5")[$ C = rho_0^3 (partial^3 P)/(partial rho^3)_(s,0). $]

等熵小信号声速 $c_0$ 由式（2.3）定义。热传导引起的熵变在式（3.3）中予以考虑。

按照式（2.3）和（2.4）中的定义测量比值 B/A，

#eqn("2.6")[$ B/A = rho_0/c_0^2 (partial^2 P)/(partial rho^2)_(s,0), $]

需要绝热地改变密度以测量压强的变化，由于液体压缩性很低，这是一项困难的任务。因此需要 B/A 的其他定义（Beyer, 1960, 1997）。下面用声速 $c$ 的变化来表示，其中 $c$ 由 $c^2 = (partial P / partial rho)_s$ 定义。一种替代形式来自写出 $(partial^2 P / partial rho^2)_s = (partial c^2 / partial rho)_s = 2 c^3 (partial c / partial P)_s$，将其代入式（2.6）得

#eqn("2.7")[$ B/A = 2 rho_0 c_0 (partial c)/(partial P)_(s,0). $]

压强的改变必须足够平缓且足够迅速，以维持等熵条件，这可以借助声波来实现。另一种替代形式来自将式（2.7）中的导数展开为 $(partial c / partial P)_s = (partial c / partial P)_T + (partial T / partial P)_s (partial c / partial T)_P$，其中 $T$ 为温度；写出 $(partial T / partial P)_s = (partial rho^(-1) / partial s)_P = (partial rho^(-1) / partial T)_P / (partial s / partial T)_P$，其中 $1/rho$ 为比体积；并引入热力学量的标准定义，得

#eqn("2.8")[$ B/A = 2 rho_0 c_0 (partial c)/(partial P)_(T,0) + (2 alpha_T c_0 T_0)/c_p (partial c)/(partial T)_(P,0) equiv (B/A)_1 + (B/A)_2, $]

其中 $alpha_T = rho_0 (partial rho^(-1) / partial T)_(P,0)$ 为体热膨胀系数，$c_p$ 为定压比热。$C/A$ 的表达式还有另一种形式（Coppens et al., 1965）：

#eqn("2.9")[$ C/A = 3/2 (B/A)^2 + 2 rho_0^2 c_0^3 (partial^2 c)/(partial P^2)_(s,0). $]

在非线性声学中很少需要 $C/A$ 的值，已报道的也非常少。

将上述结果与理想气体沿等熵线的状态方程展开相比较是有启发意义的，理想气体的每个系数都是显式已知的：

#eqn("2.10")[$ P/P_0 = (rho/rho_0)^gamma = (1 + rho'/rho_0)^gamma = 1 + gamma rho'/rho_0 + gamma/(2!)(gamma - 1)(rho'/rho_0)^2 + gamma/(3!)(gamma - 1)(gamma - 2)(rho'/rho_0)^3 + dots $]

其中 $gamma$ 为比热比。将式（2.2）与（2.10）逐项比较，得 $c_0^2 = gamma P_0 / rho_0$，

$ B/A = gamma - 1, $
#eqn("2.11")[$ C/A = (gamma - 1)(gamma - 2) $]
等等。每当用无损耗流体方程描述有限振幅声传播时（如 3.3 节），并且处处略去高阶非线性项（只保留二次项以解释有限振幅现象），就可以用一条简单的规则在理想气体与任意流体结果之间进行换算：凡出现 $gamma$ 的地方，都按式（2.11）用 $(1 + B/A)$ 替换。然而，采用这一做法时须谨慎，因为式（2.10）本身若不先消去环境压强 $P_0$，就不能按原样作此变换。

理想气体实际上是一类更普遍流体的特例，这类流体的等熵线由 Tait–Kirkwood 方程（Sullivan, 1981）描述：
#eqn("2.12")[$ P + P_0 = (rho/rho_0)^nu $]
其中 $P_0$ 与 $nu$ 沿任一特定等熵线均为常数。#footnote[Rayleigh（1910）关于有限振幅声波解的综述中也出现了一个等价的方程，即其式（19）。] 所有这类流体都有 $B/A = nu - 1$、$C/A = (nu - 1)(nu - 2)$，等等。然而，一般而言，指数 $nu$ 与流体的比热比之间并无联系。

关于液体 $B/A$ 的预期值，可从 Nomoto（1966）基于 Rao（1940）针对非强缔合液体的规则 $M c^(1/3) / rho = "const"$（其中 $M$ 为分子量）所作的分析中获得启示。Nomoto 由此导出关系式 $(1/c_0)(partial c / partial T)_(P, 0) = -3 alpha_T$ 与 $(1/c_0)(partial c / partial P)_(T, 0) = 3 kappa_T$，其中 $kappa_T$ 为等温压缩系数。这些关系给出 $(B/A)_1 = 6 gamma$、$(B/A)_2 = 6(1 - gamma)$，因而 $B/A = 6$，其中 $gamma$ 仍为比热比。虽然 $B/A$ 实际上并非常数，但下表中所列液体与生物组织的 $B/A$ 值大多位于 5–10 范围内，与 Nomoto 的预测名义上相符。此外，可得 $(B/A)_2 / (B/A)_1 = gamma^(-1) - 1$，这表明由于大多数液体的 $gamma$ 仅略大于 1，$(B/A)_2$（由等压温度变化引起）对 $B/A$ 的贡献是 $(B/A)_1$（由等温压强变化引起）的一个小的负修正，实际情况往往如此。最后，双原子气体的 $gamma = 1.4$ 由式（2.11）给出 $B/A = 0.4$，这表明状态方程中的非线性对液体比对气体重要得多。

Ballou（1965）注意到许多液体的 $B/A$ 值与声速的倒数之间存在关联。对当时可得数据作最佳拟合，得到 $B/A = 1.2 times 10^4 c_0^(-1) - 0.5$，其中声速 $c_0$ 的单位为米每秒。尽管 Hartmann（1979）的工作为该规则提供了一定的理论依据，但后续研究对 Ballou 规则提出了质疑（Sehgal et al., 1990）。

== 2.3 $B/A$ 的物理解释

$B/A$ 在声学中的意义在于它对声速的影响。利用关系 $c^2 = (partial P / partial rho)_s$，由式（2.2）可得
#eqn("2.13")[$ c^2/c_0^2 = 1 + B/A rho/rho_0 + C/(2A) (rho/rho_0)^2 + dots.c $]
取平方根并作二项式展开，得
#eqn("2.14")[$ c/c_0 = 1 + B/(2A) rho/rho_0 + 1/4 (C/A - 1/2 (B/A)^2) (rho/rho_0)^2 + dots.c $]
因此，参数 $B/A$ 决定了对小信号声速 $c_0$ 的最低阶有限振幅修正的相对重要性。对于行波平面波，线性关系 $rho / rho_0 = u / c_0$（其中 $u$ 为质点速度）可代入式（2.14）右端第二项，略去高阶项后得
#eqn("2.15")[$ c = c_0 + (B/2A) u $]
当使用式（2.11）的关系时，此式与式（1.23）一致。此外，由式（1.27），行波平面波的传播速度变为
#eqn("2.16")[$ (dif x / dif t)|_u = c_0 + beta u, quad beta = 1 + B/2A $]
其中 $beta$ 称为非线性系数。在源处为正弦的平面波的激波形成距离为 $overline(x) = 1 / (beta epsilon k)$，其中 $epsilon = u_0 / c_0$，$u_0$ 为源处的峰值质点速度，$k$ 为相应的波数［式（4.22）］。因此，$beta$ 是介质声非线性的重要量度［另见式（3.15）–（3.17）］。

== 2.4 $B/A$ 的测定

这里我们简要回顾几种曾用于测定 $B/A$ 的方法。在已报道的各种方法的全部测量中，精度很少优于 5%。使用 2.6 节各表中的数据时应牢记这一点。

=== 2.4.1 热力学方法

测量 $B/A$ 最常用的方法——大概也是最精确的——是测量声速随静水压强和温度的变化，并利用式（2.8）。式（2.8）中的各量（两个偏导数除外）在热力学文献中已对许多液体给出。于是问题归结为测量声速对温度和压强的依赖关系。关于恒定压强下声速随温度变化的数据很多，但恒定温度下声速随压强变化的数值却很难获得。#footnote[报道了若干种有机液体（未列于下文表 2.1 中）声速随压强等温变化的文献包括 Richardson 和 Tait（1957）、Eden 和 Richardson（1960）、Belinskii 和 Ergopulo（1968）以及 Hawley 等（1970）的工作。] 尽管如此，基于热力学方法得到的 $B/A$ 值似乎是关于该参数的所有数据中最可靠的，常被用作与其他方法所得值进行比较的标准。

=== 2.4.2 有限振幅方法

当有限振幅平面波在介质中传播时，它会发生畸变，从而产生高次谐波。在距 $x = 0$ 处的正弦平面波源足够近的区域，即二次谐波压强幅值 $p_2$ 仍远大于所有更高阶谱分量的压强幅值的区域，其解为［Thuras et al., 1935；另见式（4.270），其中 $alpha_2 = 4 alpha_1$］
#eqn("2.17")[$ p_2 = (1 + B/2A) (p_0^2 omega)/(2 rho_0 c_0^3) f(x), quad f(x) = (e^(-2 alpha_1 x) - e^(-alpha_2 x))/(alpha_2 - 2 alpha_1) $]
其中 $p_0$ 为峰值声压，$omega$ 为源处的角频率，$alpha_1$ 与 $alpha_2$ 分别为基频和二次谐波频率处的衰减系数。对式（2.17）第一式求逆，得
#eqn("2.18")[$ B/A = (p_2 / p_0^2) (4 rho_0 c_0^3)/(p_0 omega f(x)) - 2 $]
此法的困难在于需要对源幅值 $p_0$ 进行独立测量。Hiedemann 及其学生们曾频繁使用此法（Adler and Hiedemann, 1962），后来 Dunn 及其研究组以更高精度使用了此法（Law et al., 1981）。在这两项工作中都忽略了衰减，此时 $f(x) = x$。吸收对这一测量的影响

Dunn 等人（1981）考虑了这一因素，他们基于假设 $|alpha_1 - alpha_2/2| x <= 1$ 引入了近似式 $f(x) approx x exp[-(alpha_1 + alpha_2/2) x]$。这一近似通常适用于生物组织，因为其衰减系数往往近似与频率成正比，因而 $alpha_2 approx 2 alpha_1$。Bjørnø（1986）的论文对相关进展作了很好的综述。

=== 2.4.3 相位比较法

Zhu 等人（1983）在式（2.7）的基础上发展了一种测定 $B/A$ 的相位比较法。他们在静水压力绝热变化的条件下测量了超声猝发声的传播时间。这些时间是通过将猝发声的相位 $phi$（以弧度计）与参考信号的相位进行比较而测得的。所得公式为

#eqn("2.19")[$ B/A = -2 rho_0 c_0^3 (omega x) (partial phi)/(partial P)_(s,0) $]

其中 $x$ 为猝发声的传播距离。

=== 2.4.4 水溶液方法

Sarvazyan 等人（1990）发展了一种差分方法，用于测量小浓度溶质对蛋白质和氨基酸水溶液 $B/A$ 值的影响[另见 Chalikian 等人（1992）]。通过对式（2.8）求导，他们得到

#eqn("2.20")[$ Delta(2 rho_0 c_0 chi) = 1/chi (partial c)/(partial P)_(T,0) + ([c] + [rho]) (partial c)/(partial P)_(T,0) + alpha_(T_0) T_0/(rho_0 c_(p_0)) 1/chi (partial c)/(partial T)_(P,0) + ([c] + [alpha_T] - [c_p]) (partial c)/(partial T)_(P,0) $]

其中 $chi$ 为溶液的浓度。带下标 0 的系数对应于溶剂的环境值，而 $Delta$ 表示其后的量为溶液值与溶剂值之差。带方括号的量分别是声速、密度、热膨胀系数和定压热容的相对比增量，定义为

$ Delta[c] = (Delta c)/(chi c_0), quad Delta[rho] = (Delta rho)/(chi rho_0), quad Delta[alpha_T] = (Delta T)/(chi alpha_(T_0)), quad Delta[c_p] = (Delta c_p)/(chi c_(p_0)). $

该研究组还成功地使用小得多的测量腔进行声速测量，所需液体不足 1 cc。

=== 2.4.5 不互溶混合物方法

Everbach 等人（1991）描述了一种计算由任意数目不互溶液体组成的混合物的有效 $B/A$ 值的方法。这里令 $rho$ 为混合物的密度，$v = 1/rho$ 为相应的比容。混合物的第 $i$ 种组分具有质量分数 $M_i = m_i/m$，其中 $m_i$ 为该组分的质量，$m = sum_(i=1)^n m_i$ 为 $n$ 组分混合物的总质量。若各组分之间既无相互作用也不互溶，则体积必须按如下方式求和：

#eqn("2.21")[$ v = sum_(i=1)^n M_i v_i, $]

其中 $v_i$ 为第 $i$ 种组分的比容。由于质量分数与压力无关，故有

#eqn("2.22")[$ (partial v)/(partial P)_s = sum_(i=1)^n M_i (partial v_i)/(partial P)_s, quad (partial^2 v)/(partial P^2)_s = sum_(i=1)^n M_i (partial^2 v_i)/(partial P^2)_s. $]

现在利用基本关系式

#eqn("2.23")[$ (partial v)/(partial P)_s = -1/(rho^2 c^2), quad (partial^2 v)/(partial P^2)_s = 2/(rho^3 c^4) (1 + rho/(2 c^2) (partial^2 P)/(partial rho^2)_s), $]

这些关系式既适用于混合物整体，也分别适用于 $n$ 种组分中的每一种[式（2.23）中第二式的解释见式（3.18）]。将式（2.23）代入式（2.22），在平衡条件下将后者合并，并利用式（2.6）中 $B/A$ 的定义，得到

#eqn("2.24")[$ beta = sum_(i=1)^n V_i/(rho_i c_i^2) - 2 sum_(i=1)^n (V_i beta_i)/(rho_i^2 c_i^4), $]

其中 $beta = 1 + B/2A$ 为混合物的有效非线性系数，$beta_i = 1 + (B/2A)_i$ 为第 $i$ 种组分的系数，与之相应的体积分数为 $V_i = (rho/rho_i) M_i$，$rho_i$ 和 $c_i$ 分别为环境密度和小信号声速。式（2.24）已被应用于生物材料和含气泡液体（Everbach, 1989）。在后一种情形中，气泡的存在大大增强了非线性，从而增大了 $B/A$ 的值[见式（5.66）和图 5.8]。

== 2.5 各向同性固体中的非线性

对各向同性固体中的纵波也可以导出非线性系数。当与剪切波传播模式的耦合可以忽略时（即对于近似平面型的压缩波，例如指向性声束中的压缩波），可以导出与流体中声波方程形式相同的模型方程，只是非线性系数换为[Gol'dberg（1961）；另见式（9.23）]

#eqn("2.25")[$ beta = -(3/2 + A + 3B + C)/(rho_0 c_l^2), $]

其中 $c_l$ 为小信号纵波声速，$A$、$B$ 和 $C$ 为 Landau 和 Lifshitz（1986）定义的三阶弹性（TOE）常数。对于流体，这些系数变为 $A = 0$、$B = -A$、$C = (A - B)/2$，其中 $A = rho_0 c_l^2$，于是式（2.25）化为 $beta = 1 + B/2A$，正如所要求的（Kostek 等人，1993）。利用表 9.1 中给出的关系式，式（2.25）可以用 TOE 常数的多种其他记号改写。Breazeale 和 Philip（1984）综述了测量 TOE 常数的实验方法。

== 2.6 表

综上所述，由

#eqn("2.26")[$ beta = cases((gamma + 1)/2 \, "气体", 1 + B/2A \, "液体", -(3/2 + A + 3B + C)/(rho_0 c_l^2) \, "固体") $]

定义的非线性系数是衡量行波传播中有限振幅效应的主要量度，该系数的值部分地由给定介质状态方程中的非线性决定。对于空气这类双原子气体，$gamma = 1.4$，因而 $beta = 1.2$；对于蒸馏水，在温度 20 °C 时 $B/A = 5.0$，因而 $beta = 3.5$。本节给出的表列出了选定液体（表 2.1）、液化气体（表 2.2）、生物组织（表 2.3）以及蛋白质和氨基酸水溶液（表 2.4）的 $B/A$ 值。

#tab("2.1")[流体 B/A 的数值。除非另有说明，数值均为大气压下的结果。水–乙二醇混合物的数据取自 Swamy 等（1975b）的表 II，其余所有数据取自 Beyer（1997）的表 3-1。]

#tab("2.2")[液化气体的 B/A。]

#tabnote[据 Swamy 等（1975a）的表 I–IV]

#tab("2.3")[各种生物组织的 B/A。]

#tabnote[据 Bjørnø（1986）的表 2.1]

a Therm. = 热力学法；F.A. = 有限振幅法

文献编号：1. Zhu 等（1983）；2. Law 等（1981）；3. Law 等（1983）；4. Dunn 等（1981）；5. Sehgal 等（1984）；6. Cobb（1982）；7. Lewin 和 Bjørnø（1983）；8. Law 等（1985）；9. Dunn 等（1984）

#tab("2.4")[25 °C 水溶液中蛋白质（a）与氨基酸（b）的非线性参数 B/A 的比增量。]

#tabnote[据 Sarvazyan 等（1990）的表 I 和表 II]

Hearmon（1979）汇编了多种各向同性固体的三阶弹性常数（TOE）实测值，Winkler 与 Liu（1996）则特别针对岩石和合成材料作了汇编。由此得到的均匀各向同性固体的 $beta$ 值在量级上与液体相似。然而，流体的 $beta$ 除极端情形（例如临界点附近；Thompson, 1984）外均为正值，而某些固体的 $beta$ 为负，例如熔融石英和 Pyrex 玻璃［在这些材料中，按照式（2.16）第一式，波形陡化的方向与流体相反］。岩石的微观非均匀特征可使 $beta$ 的幅值增大若干数量级。

== 参考文献

- Adler, L., and Hiedemann, E. A. (1962). Determination of the nonlinearity parameter B/A for water and m-Xylene. J. Acoust. Soc. Am. 34, 410–412.
- Ballou, J. F. (1965). An experimental determination of the parameter of nonlinearity for four indium–bismuth molten alloys. Sc.M. thesis, Brown University.
- Belinskii, B. A., and Ergopulo, E. V. (1968). Investigation of the ultrasonic parameters of m-cresol and ethylene glycol as a function of the state parameters of the medium. Sov. Phys. Acoust. 14, 94–96.
- Beyer, R. T. (1960). Parameter of nonlinearity in fluids. J. Acoust. Soc. Am. 32, 719–721.
- Beyer, R. T. (1997). Nonlinear Acoustics. (Acoustical Society of America, New York), Chap. 3.
- Biquard, P. (1936). Sur l’absorption des ondes ultra-sonores par les liquides. Ann. Physique (Ser. 11) 6, 195–304.
- Bjørnø, L. (1986). Characterization of biological media by means of their nonlinearity. Ultrasonics 24, 254–259.
- Breazeale, M. A., and Philip, J. (1984). Determination of third-order elastic constants from ultrasonic harmonic generation measurements. In Physical Acoustics, Vol. 17, W. P. Mason, ed. (Academic Press, New York).
- Chalikian, T. V., Sarvazyan, A. P., Funck, Th., Belonenko, V. N., and Dunn, F. (1992). Temperature dependences of the acoustic nonlinearity parameter B/A of aqueous solutions of amino acids. J. Acoust. Soc. Am. 91, 52–58.
- Cobb, W. N. (1982). Measurement of the acoustic nonlinearity parameter for biological media. Ph.D. dissertation, Yale University.
- Coppens, A. B., Beyer, R. T., Seiden, M. B., Donohue, J., Guepin, F., Hodson, R. H., and Townsend, C. (1965). Parameter of nonlinearity in fluids. II. J. Acoust. Soc. Am. 38, 797–804.
- Dunn, F., Law, W. K., and Frizzell, L. A. (1981). Nonlinear ultrasonic wave propagation in biological materials. Proceedings of IEEE 1981 Ultrasonics Symposium, Vol. 1, B. R. McAvoy, ed. (IEEE, New York), pp. 527–532.
- Dunn, F., Law, W., and Frizzell, L. (1984). The nonlinearity parameter B/A of biological media. Proceedings of the 10th International Symposium on Nonlinear Acoustics, A. Nakamura, ed. (Teikohsha, Kadoma, Japan), pp. 221–225.
- Eden, H. F., and Richardson, E. G. (1960). The propagation of ultrasonics in organic liquids under pressure. Variation of specific heat ratio and viscosity with pressure. Acustica 10, 309–315.
- Everbach, E. C. (1989). Tissue composition determination via measurement of the acoustic nonlinearity parameter. Ph.D. thesis, Yale University.
- Everbach, E. C., Zhu, Z., Jiang, P., Chu, B. T., and Apfel, R. E. (1991). A corrected mixture law for B/A. J. Acoust. Soc. Am. 89, 446–447.
- Fox, F. E., and Wallace, W. A. (1954). Absorption of finite amplitude sound waves. J. Acoust. Soc. Am. 26, 994–1006.
- Gol’dberg, Z. A. (1961). Interaction of plane longitudinal and transverse elastic waves. Sov. Phys. Acoust. 6, 306–310.
- Hartmann, B. (1979). Potential energy effects on the sound speed in liquids. J. Acoust. Soc. Am. 65, 1392–1396.
- Hawley, S., Allegra, J., and Holton, G. (1970). Ultrasonic-absorption and sound-speed data for nine liquids at high pressures. J. Acoust. Soc. Am. 47, 137–143.
- Hearmon, R. F. S. (1979). The elastic constants of crystals and other anisotropic materials; The third- and higher-order elastic constants. In Landolt–Börnstein: Numerical Data and Functional Relationships in Science and Technology, Group III, Vol. 11, K.-H. Hellwege and A. M. Hellwege, eds. (Springer, New York), pp. 245–286.
- Kostek, S., Sinha, B. K., and Norris, A. N. (1993). Third-order elastic constants for an inviscid fluid. J. Acoust. Soc. Am. 94, 3014–3017.
- Landau, L. D., and Lifshitz, E. M. (1986). Theory of Elasticity, 3rd ed. (Pergamon, New York), pp. 106–107.

#openaccess[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。该协议允许以任何媒介或格式使用、共享、改编、分发和复制本章，只要给予原作者和来源适当的署名，提供知识共享许可协议的链接，并注明是否作了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名行中另有说明。如果材料未包含在本章的知识共享许可协议中，且您的预期用途不被法律法规允许或超出了允许的用途，您需要直接从版权持有者处获得许可。]

- Law, W. K., Frizzell, L. A., and Dunn, F. (1981). Ultrasonic determination of the nonlinearity parameter B/A for biological media. J. Acoust. Soc. Am. 69, 1210–1212.
- Law, W. K., Frizzell, L. A., and Dunn, F. (1983). Comparison of thermodynamic and finite amplitude methods of B/A measurement in biological materials. J. Acoust. Soc. Am. 74, 1295–1297.
- Law, W. K., Frizzell, L. A., and Dunn, F. (1985). Determination of the nonlinearity parameter B/A of biological media. Ultrasound Med. Biol. 11, 307–318.
- Lewin, P. A., and Bjørnø, L. (1983). Acoustic non-linearity parameters in tissue characterization. Ultrasonic Imaging 5, 170(A).
- Nomoto, O. (1966). Nonlinearity parameter of the "Rao liquid." J. Phys. Soc. Japan 21, 569–571.
- Rao, M. R. (1940). A relation between velocity of sound in liquid and molecular volumes. Ind. J. Phys. 14, 109–116.
- Rayleigh, Lord (1910). Aerial plane waves of finite amplitude. Proc. Roy. Soc. A 84, 247–284.
- Richardson, E. G., and Tait, R. I. (1957). Ratios of specific heat and high-frequency viscosities in organic liquids under pressure, derived from ultrasonic propagation. Phil. Mag. 2, 441–454.
- Sarvazyan, A. P., Chalikian, T. V., and Dunn, F. (1990). Acoustic nonlinearity parameter B/A of aqueous solutions of some amino acids and proteins. J. Acoust. Soc. Am. 88, 1555–1561.
- Sehgal, C. M., Bahn, R. C., and Greenleaf, J. F. (1984). Measurement of the acoustic nonlinearity parameter B/A in human tissues by a thermodynamic method. J. Acoust. Soc. Am. 76, 1023–1029.
- Sehgal, C. M., Errabolu, R. L., and Greenleaf, J. F. (1990). Interrelationship between acoustic nonlinearity and sound speed in biological tissues. In *Frontiers of Nonlinear Acoustics: 12th ISNA*, M. F. Hamilton and D. T. Blackstock, eds. (Elsevier, London), pp. 402–407.
- Sullivan, D. A. (1981). Historical review of real-fluid isentropic flow models. J. Fluids Eng. 103, 258–267.
- Swamy, K. M., Narayana, K. L., and Swamy, P. S. (1975a). A study of B/A in liquified gases as a function of temperature and pressure from ultrasonic velocity measurements. Acustica 32, 339–341.
- Swamy, K. M., Narayana, K. L., and Swamy, P. S. (1975b). Non-linear acoustical properties of liquids and liquid mixtures. Acustica 33, 52–54.
- Thompson, P. A. (1984). *Compressible-Fluid Dynamics* (Maple Press, New York), Sec. 5.2 [in which Eq. (5.8) is equivalent to Eq. (3.18) in the present text].
- Thuras, A. L., Jenkins, R. T., and O'Neil, H. T. (1935). Extraneous frequencies generated in air carrying intense sound waves. J. Acoust. Soc. Am. 6, 173–180.
- Winkler, K. W., and Liu, X. (1996). Measurements of third-order elastic constants in rocks. J. Acoust. Soc. Am. 100, 1392–1398.
- Zhu, S., Roos, M. S., Cobb, W. N., and Jensen, K. (1983). Determination of the acoustic nonlinearity parameter B/A from phase measurements. J. Acoust. Soc. Am. 74, 1518–1521.

#openaccess[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。该协议允许以任何媒介或格式使用、共享、改编、分发和复制本章内容，前提是恰当地注明原作者和来源，提供知识共享许可协议的链接，并注明是否作了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议之内，除非在材料的署名行中另有说明。如果材料未包含在本章的知识共享许可协议中，且您的预期用途不被法律法规所允许或超出了允许的使用范围，您需要直接从版权持有者处获得许可。]
