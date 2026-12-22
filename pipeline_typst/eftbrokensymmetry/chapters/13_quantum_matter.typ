#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第13章　量子物质中的破缺时空对称性

有了第 12 章提出的时空对称性非线性实现,我们现在可以构造低能有效场论(EFT)。正如我已经偶尔强调的,自发破缺时空对称性的 EFT 机制不如内部对称性那样成熟。因此,我无法像第 8 章那样给出有效拉格朗日量的显式一般表达式。相反,我将以算法方式描述基本框架,然后计算几个说明性示例。

在本章中,我只考虑对称群 $G$ 已知且由微观动力学决定的系统。这是到目前为止全书的隐含假设。然而,有些物理系统的低能物理可能具有额外对称性,这种对称性本身可以但不必自发破缺。这种对称性通常称为演生对称性,出现在诸如流体或固体等经典系统中。我将在下一章详细讨论这类演生对称性及其自发破缺。

在 13.1 节的一些预备工作之后,13.2 节开始综述自发破缺时空对称性的 EFT。这里处理的是序参量在所有空间点上的取值属于对称群同一条轨道的系统。这只需要对内部对称性的设置做最小修改,但已经涉及与时空对称性相关的一些微妙之处。一个主要问题是 Nambu–Goldstone(NG)变量 $pi^a$ 的数目依赖于实现给定对称破缺模式的序参量的选择。这意味着某些准 NG 变量并非对称破缺模式本身所必需。在 12.3.2 节中,我曾暗示这类场可能是也可能不是物理的。如果它们是物理的,则必然在谱中激发有能隙模式,而不是真正的 NG 模式。我将通过 13.3 节的几个例子说明这种二分法。然后讨论逆希格斯约束(IHC)作为消除这类虚假自由度的一种操作方案。

序参量可以以先验任意方式依赖坐标的一般情形在 13.4 节考虑。这里可用于构造 EFT 的方法似乎最不成熟。因此我将不得不满足于仔细讨论一维序参量调制的特殊情况,并辅以几个说明性例子。

== 13.1 构造有效作用量的基本构件

在第 8 章中,我已说明自发破缺内部对称性的 NG 玻色子的有效作用量总是可以用相应的 Maurer–Cartan(MC)形式表示。我尚未见到时空对称性情形下等价命题的任何证明。不过我将采用通常的假设,认为这仍然成立。

=== 13.1.1 Maurer–Cartan 形式

回忆我们一般处理的是一组玻色场 $psi^i$,取值于靶流形 $cal(M)$。时空被视为可能是弯曲的 $D$ 维流形 $cal(M)$,由局部坐标 $x^mu$ 参数化。合在一起,$psi^i$ 与 $x^mu$ 张成乘积流形 $cal(M) times cal(M)$。为避免过度重复,我不再回顾时空对称性标准非线性实现的所有细节。请读者参阅 12.3 节以刷新记忆。我只强调时空点 $x in cal(M)$ 的各向同性群 $H_x$ 以及点 $(psi, x) in cal(M) times cal(M)$ 的各向同性群 $H_((psi,x))$ 的重要作用。对选定的固定 $psi_0 in cal(M)$,陪集空间 $H_0 \/ H_((psi_0,0))$ 张成 $cal(M) times {0} tilde.eq cal(M)$ 的子流形,由 NG 坐标 $pi^a$ 参数化。这些坐标一般伴随一组物质变量 $chi^rho$。合在一起,$(pi^a, chi^rho, x^mu)$ 构成 $cal(M) times cal(M)$ 上的一整套局部坐标。

让我们首先关注变量 $(pi^a, x^mu)$,它们对于成功实现时空对称性的非线性实现是必需的。我将把它们联合表示为

#eqn("13.1", $ U(pi, x) equiv T_x U(pi) , $)

其中 $T_x$ 是把时空原点输运到点 $x$ 的固定纯时空变换(参见 12.2 节)。此外,$U(pi)$ 是陪集空间 $H_0 \/ H_((psi_0,0))$ 中一个元素的矩阵表示。由 (12.15),任意 $g in G$ 对 $(pi^a, x^mu)$ 的作用可以紧凑地表示为

#eqn("13.2", $ U(pi, x) arrow.r^g U(pi'(pi, g_0(x,g)), X(x,g)) = g U(pi,x) h(pi, g_0(x,g))^(-1) , $)

其中 $g_0(x,g) = T_(X(x,g))^(-1) g T_x$。此外,$pi'(pi, g_0(x,g))$ 与 $h(pi, g_0(x,g))$ 由 (12.10) 定义。现在可以通过

#eqn("13.3", $ omega(pi,x) &equiv -i U(pi,x)^(-1) dif U(pi,x) \ = -i U(pi)^(-1) dif U(pi) + U(pi)^(-1) (-i T_x^(-1) dif T_x) U(pi) . $)

引入 MC 形式。仅依赖于 $pi^a$ 的第一部分在内部对称性分析中已很熟悉。第二部分是新的,它以某种尚不清楚的方式反映对称性对时空的作用。式 (13.2) 诱导出 MC 形式的如下变换,

#eqn("13.4", $ omega(pi,x) arrow.r^g omega(pi'(pi,g_0), X(x,g)) = h(pi,g_0) omega(pi,x) h(pi,g_0)^(-1) - i h(pi,g_0) dif h(pi,g_0)^(-1) , $)

其中为简洁起见我省略了 $g_0(x,g)$ 的宗量。

为了更好地理解 MC 形式的结构,我们需要做一点离题。根据时空对称性的定义,坐标 $x^mu$ 的变换与场变量 $psi^i$(或 $pi^a, chi^rho$)无关。因此可以把 $G$ 的作用限制到时空流形上,在那里它由映射 $x^mu arrow.r^g x'^mu equiv X^mu(x,g)$ 定义。在这种限制作用下,时空表现为齐性空间 $cal(M) tilde.eq G \/ H_0$。这意味着流形有如下局部同胚,

#eqn("13.5", $ G tilde.eq H_((psi_0,0)) times H_0 \/ H_((psi_0,0)) times G \/ H_0 tilde.eq H_((psi_0,0)) times H_0 \/ H_((psi_0,0)) times cal(M) . $)

对三个群 $G, H_0, H_((psi_0,0))$ 的李代数采用显然记号,相应的切空间同构为

#eqn("13.6", $ frak(g) tilde.eq frak(h)_((psi_0,0)) ⊕ frak(h)_0 \/ frak(h)_((psi_0,0)) ⊕ frak(g) \/ frak(h)_0 . $)

这里 $frak(h)_0 \/ frak(h)_((psi_0,0))$ 与 $frak(g) \/ frak(h)_0$ 应视为相应切空间的简写;在不加进一步限定时,它们本身不是李代数。

我之前假定至少陪集空间 $H_0 \/ H_((psi_0,0))$ 是可约化的。这保证 $frak(h)_((psi_0,0))$ 与 $frak(h)_0 \/ frak(h)_((psi_0,0))$ 在 $H_((psi_0,0))$ 的伴随作用下都是不变子空间。下面我需要更强的假设,即直和 (13.6) 的三个分量在 $H_((psi_0,0))$ 的伴随作用下都保持不变。若 $H_((psi_0,0))$ 紧致则这一点有保证,但一般必须视为附加假设。

#subhead[例 13.1]

让我们检验这一假设对 12.4 节算出的非线性实现例子是否成立。在具有内部对称群 $G_"int"$ 的洛伦兹标量理论情形(12.4.1 节),我们有 $H_((psi_0,0)) tilde.eq S O(d,1) times H_"int"$。只要陪集空间 $G_"int" \/ H_"int"$ 本身可约化,切空间 $frak(h)_0 \/ frak(h)_((psi_0,0)) tilde.eq frak(g)_"int" \/ frak(h)_"int"$ 自然在 $H_((psi_0,0))$ 的伴随作用下不变。同样,$G\/H_0 tilde.eq cal(M) tilde.eq RR^D$ 的切空间 $frak(g)\/frak(h)_0$ 携带 $S O(d,1)$ 的矢量表示。也不难检验 12.4.2 与 12.4.3 节的例子同样满足关于分解 (13.6) 的假设。

伽利略对称性的情形(12.4.4 节)最为非平凡。这里对易关系 $[P_r, K_s] = i delta_(r s) Q$ 意味着由动量算符分量张成的 $d$ 维空间并不携带伽利略推动表示。因此推动不应包含在各向同性子群 $H_((psi_0,0))$ 中。如 12.4.4 节所示,出路是引入矢量序参量 $A_mu$,它给出一个矢量 NG 变量 $xi^r$,携带推动的非线性实现。于是 $H_(((psi_0,A_0),0))$ 为 $S O(d)$ 或 $S O(d) times U(1)_Q$。在这两种情况下,$G$ 的李代数 $frak(g)$ 都像 (13.6) 那样自然分解为 $H_(((psi_0,A_0),0))$ 的不变子空间。这一观察进一步支持用辅助 NG 场矢量 $xi^r$ 对伽利略推动作数学实现。我将在 13.3.3 节回到这一点。

为了用物理学中更常见的语言重新表述上述基本假设,我们需要对称性生成元的记号。类比第 7 章对内部对称性的处理,我将把张成 $frak(g)$ 的基的生成元记为 $Q_(A,B,dot.c)$。张成 $frak(h)_((psi_0,0))$ 基的子集记为 $Q_(alpha,beta,dot.c)$。类似地,$frak(h)_0 \/ frak(h)_((psi_0,0))$ 的基记为 $Q_(a,b,dot.c)$。最后,互补空间 $frak(g)\/frak(h)_0$ 的基我用记号 $P_(mu,nu,dot.c)$。在固定基 $Q_A$ 中,李代数 $frak(g)$ 的结构由结构常数 $f_(A B)^C$ 通过 $[Q_A,Q_B]=i f_(A B)^C Q_C$ 定义。于是,直和 (13.6) 的所有分量携带 $H_((psi_0,0))$ 表示的假设限制 $Q_alpha$ 的对易子为

#eqn("13.7", $ [Q_alpha,Q_beta] = i f_(alpha beta)^gamma Q_gamma, quad [Q_alpha,Q_b] = i f_(alpha b)^c Q_c, quad [Q_alpha,P_mu] = i f_(alpha mu)^nu P_nu . $)

李代数 $frak(g)$ 余下的对易子取一般形式

#eqn("13.8", $ [Q_a,Q_b] &= i (f_(a b)^gamma Q_gamma + f_(a b)^c Q_c), \ [Q_a,P_mu] &= i (f_(a mu)^beta Q_beta + f_(a mu)^b Q_b + f_(a mu)^nu P_nu), \ [P_mu,P_nu] &= i (f_(mu nu)^alpha Q_alpha + f_(mu nu)^a Q_a + f_(mu nu)^lambda P_lambda) . $)

$[Q_a,Q_b]$ 中没有 $f_(a b)^mu P_mu$ 项,因为所有 $Q_alpha$ 与 $Q_a$ 合起来张成 $frak(h)_0$ 的基。至于 $P_mu$,现阶段我们不需要假定它们彼此对易,也不必是平移生成元。

现在可以回到 MC 形式。按其定义 (13.3),$omega equiv omega^A Q_A$ 是 $H_0\/H_((psi_0,0)) times cal(M)$ 上取值于 $G$ 李代数 $frak(g)$ 的(局部定义的) 1-形式。它由对应于 (13.6) 右边三个空间的三个部分组成,

#eqn("13.9", $ omega &equiv omega_parallel + omega_perp + omega_P, \ omega_parallel &equiv omega^alpha Q_alpha, quad omega_perp equiv omega^a Q_a, quad omega_P equiv e^(ast mu) P_mu . $)

$omega_parallel$ 与 $omega_perp$ 的记号遵循第 7 章对内部对称性约定的惯例。正比于生成元 $P_mu$ 的 $omega_P$ 分量在这里是新的。由于 $frak(h)_0\/frak(h)_((psi_0,0))$ 与 $frak(g)\/frak(h)_0$ 在 $H_((psi_0,0))$ 伴随作用下都不变,变换规则 (13.4) 分解为

#eqn("13.10", $ omega_parallel(pi,x) &arrow.r^g h(pi,g_0) omega_parallel(pi,x) h(pi,g_0)^(-1) - i h(pi,g_0) dif h(pi,g_0)^(-1), \ omega_perp(pi,x) &arrow.r^g h(pi,g_0) omega_perp(pi,x) h(pi,g_0)^(-1), \ omega_P(pi,x) &arrow.r^g h(pi,g_0) omega_P(pi,x) h(pi,g_0)^(-1) . $)

仿照第 7 章,现在可以进一步展开技术细节,包括例如 $G$ 对坐标 $(pi^a,x^mu)$ 作用的显式表达式,或 $omega(pi,x)$ 外微分的 MC 方程。不过即使这些很直接,我也不准备这样做,因为我们不需要这些细节。让我们转向 MC 形式各部分的物理解释。

=== 13.1.2 场的协变导数

(13.3) 中 MC 形式的第一部分 $-i U(pi)^(-1) dif U(pi)$ 显然取值于李代数 $frak(h)_0$。因此 $omega_P$ 不含任何正比于 $dif pi^a$ 的贡献。换言之,对 $H_0\/H_((psi_0,0))$ 中任意固定点 $pi^a$,$omega_P$ 是切片 ${pi} times cal(M) tilde.eq cal(M)$ 上良定义的 1-形式,

#eqn("13.11", $ e^(ast mu)(pi,x) equiv e^(ast mu)_nu (pi,x) dif x^nu . $)

按假设,$G$ 在时空 $cal(M)$ 上的作用是传递的。这意味着在 $pi^a=0$ 处,$omega_P(0,x)=(-i T_x^(-1) dif T_x)^mu P_mu$ 的分量张成 $cal(M)$ 的整个余切空间。由连续性,在 $H_0\/H_((psi_0,0))$ 原点 $pi^a=0$ 的某个邻域内也必然如此。我们得出结论:对固定 $pi^a$,1-形式 $e^(ast mu)(pi,x)$ 在时空流形 $cal(M)$ 上定义一个(局部)余标架。当然我们可以自由使用 $cal(M)$ 上任何(局部)标架或余标架。不过由于 $omega_P$ 在 $G$ 下具有像 (13.10) 所示的协变变换性质,坚持使用它会更方便。这也就事后证明了用 $e^(ast mu)$ 表示 $omega_P$ 分量的记号。

接下来考察 MC 形式的 $omega_perp$ 部分,

#eqn("13.12", $ omega^a(pi,x) equiv omega^a_b(pi) dif pi^b + omega^a_mu(pi,x) dif x^mu . $)

$omega^a_b$ 来自 (13.3) 中的 $-i U(pi)^(-1) dif U(pi)$ 项,因此与时空间坐标无关。然而完整的 1-形式 $omega_perp$ 同时含有来自 $H_0\/H_((psi_0,0))$ 与 $cal(M)$ 余切空间的分量。因此与内部对称性情形不同,它不能被解释为给出 $H_0\/H_((psi_0,0))$ 上的余标架。

此时回忆我们最终希望把 $pi^a$ 当作场。这些场自然定义从 $cal(M)$ 到 $H_0\/H_((psi_0,0))$ 的映射,把任意 $x in cal(M)$ 送到 $pi^a(x) in H_0\/H_((psi_0,0))$。稍形式化地说,可以视这些场为从 $cal(M)$ 到 $H_0\/H_((psi_0,0)) times cal(M)$ 的映射,给 $x in cal(M)$ 指定数对 $(pi^a(x), x^mu)$。这使得可以把 $H_0\/H_((psi_0,0)) times cal(M)$ 上的微分形式拉回 $cal(M)$。于是余标架 (13.11) 变为 $e^(ast mu)(pi(x), x) = e^(ast mu)_nu(pi(x),x) dif x^nu$。更有趣的是 (13.12) 到 $cal(M)$ 的拉回,

#eqn("13.13", $ omega^a(pi(x),x) = [omega^a_b(pi(x)) partial_mu pi^b(x) + omega^a_mu(pi(x),x)] dif x^mu . $)

这显然携带 NG 场 $pi^a(x)$ 导数的信息。为提取 NG 场的协变导数 $nabla_mu pi^a$,我们把时空 1-形式 $omega^a(pi(x),x)$ 在余标架 $e^(ast mu)(pi(x),x)$ 中分解,

#eqn("13.14", $ omega^a equiv (nabla_mu pi^a) e^(ast mu) = (nabla_mu pi^a) e^(ast mu)_nu dif x^nu . $)

与 (13.13) 比较得到

#eqn("13.15", $ nabla_mu pi^a(x) = [omega^a_b(pi(x)) partial_nu pi^b(x) + omega^a_nu(pi(x),x)] e^nu_mu(pi(x),x) , $)

其中 $e^nu_mu(pi,x) equiv e^nu_mu(pi,x) partial_nu$ 是 $cal(M)$ 上与 $e^(ast mu)(pi,x)$ 对偶的局部标架。协变导数也可以紧凑地写成 $nabla_mu pi^a = omega^a(e_mu)$。

这里我对协变导数使用与附录 A.5 中相同的符号 $nabla_mu$,但这两个对象似乎并不相同。让我澄清差异。首先,(13.15) 右边第一项不只是 $pi^a$ 的梯度投影到标架 $e_mu$。额外因子 $omega^a_b$ 以及 $omega^a_nu$ 项是保证在 $G$ 作用下协变所需的。特别地,即使 $G$ 是内部对称群,$omega^a_b$ 因子也非平凡。其次,我们这里并未在 $cal(M)$ 上引入使 $nabla_mu pi^a$ 在最大结构群 $G L(dim cal(M))$ 下协变的全能联络。由 (13.10) 可知,我们只允许由结构群 $H_((psi_0,0))$ 的表示所诱导的局部标架变换。该程序旨在给出 NG 场的 $G$-不变 EFT。尽管使用了协变导数,下面构造的 EFT 在 $cal(M)$ 的一般坐标变换下并不协变。

(13.9) 中尚未讨论的 MC 形式剩余部分是 $omega_parallel$。正如变换规则 (13.10) 所暗示的,它充当取值于 $frak(h)_((psi_0,0))$ 的联络。我们通过拉回到 $cal(M)$ 来定义联络的时空分量,

#eqn("13.16", $ omega_parallel(pi(x),x) equiv omega^alpha_mu(pi(x),x) Q_alpha dif x^mu . $)

于是对于按 $H_((psi_0,0))$ 的表示 $D$ 线性变换的物质场 $chi^rho$(参见 (12.10)),协变导数可定义为

#eqn("13.17", $ nabla_mu chi^rho(x) equiv [partial_nu chi^rho(x) + i omega^alpha_nu(pi(x),x) D(Q_alpha)^rho_sigma chi^sigma(x)] e^nu_mu(pi(x),x) . $)

这推广了我们在 8.2.4 节内部对称性背景中构造的协变导数。

最后检验 NG 场与物质场的导数 (13.15)、(13.17) 在何种精确意义下协变。为此,考虑 $G$ 中无限接近单位的元素 $g approx e + i epsilon^A Q_A$,其中 $epsilon^A$ 是一组小常参数。由 (12.10) 连同 $g_0(x,g)=T_(X(x,g))^(-1) g T_x$ 定义的元 $h(pi,g_0(x,g)) in H_((psi_0,0))$ 在 $epsilon^A$ 线性阶下读作

#eqn("13.18", $ h(pi,g_0(x,g)) approx e + i epsilon^A k_A^alpha(pi,x) Q_alpha . $)

这里 $k_A^alpha(pi,x)$ 是一组可按 7.3 节指导计算但无需显式算出的函数。容易检验 (13.10) 最后两行现在转化为无穷小变换

#eqn("13.19", $ delta omega^a(pi,x) &= -epsilon^A k_A^alpha(pi,x) f_(alpha b)^a omega^b(pi,x), \ delta e^(ast mu)(pi,x) &= -epsilon^A k_A^alpha(pi,x) f_(alpha nu)^mu e^(ast nu)(pi,x) . $)

由标架 $e_mu$ 与余标架 $e^(ast mu)$ 的对偶性,后者的变换给出 $delta e^mu = epsilon^A k_A^alpha f_(alpha nu)^mu e^nu$。装备这些辅助恒等式后,我们得到协变导数 (13.15) 与 (13.17) 的无穷小变换,

#eqn("13.20", $ delta(nabla_mu pi^a) &= epsilon^A k_A^alpha (-f_(alpha b)^a nabla_mu pi^b + f_(alpha mu)^nu nabla_nu pi^a), \ delta(nabla_mu chi^rho) &= epsilon^A k_A^alpha [i D(Q_alpha)^rho_sigma nabla_mu chi^sigma + f_(alpha mu)^nu nabla_nu chi^rho] . $)

协变导数线性变换。这使得可以用张量代数与表示论的常规方法,由(可能更高阶的)协变导数构造 $G$-不变拉格朗日量密度。

#subhead[例 13.2]

回想 12.4.2 节算出的例子。这里 $G tilde.eq RR^+ ⋉ S O(d,1)$ 作用在一组相对论标量上,其中 $S O(d,1)$ 是庞加莱群,$RR^+$ 表示时空坐标的标度变换。假设系统基态携带均匀凝聚,自发破缺标度不变性。我们相应地选择破坏膨胀群 $RR^+$ 的 $psi_0 in cal(M)$。于是 $H_((psi_0,0)) tilde.eq S O(d,1)$,而 $H_0 tilde.eq RR^+ times S O(d,1)$。

先忽略可能的物质场,关注参数化陪集空间 $H_0\/H_((psi_0,0)) tilde.eq RR$ 的膨胀子场 $pi$。取 $x^mu$ 为标准闵可夫斯基坐标,$P_mu$ 为能量–动量算符。流形 $H_0\/H_((psi_0,0)) times cal(M) tilde.eq RR^(d+2)$ 自然由 $U(pi,x)=e^(i x dot P) e^(i pi D)$ 参数化。借助对易关系 $[D,P_mu]=-i P_mu$,计算 MC 形式

#eqn("13.21", $ omega(pi,x) &equiv -i U(pi,x)^(-1) dif U(pi,x) = D dif pi + e^(-pi) P dot dif x . $)

从第二项提取时空余标架 $e^(ast mu)=delta_nu^mu e^(-pi) dif x^nu$ 及相应的对偶标架 $e^mu=delta^mu_nu e^pi partial^nu$。对偶标架可用作标度不变协变导数算符 $nabla_mu$。

为产生作用量,我们还需要体积元。最容易的办法是用余标架在闵可夫斯基时空上构造体积形式,

#eqn("13.22", $ "vol" = e^(ast 0) ∧ dots.c ∧ e^(ast d) = e^(-(d+1)pi) dif x^0 ∧ dots.c ∧ dif x^d . $)

膨胀子的一般庞加莱与标度不变有效作用量于是读作

#eqn("13.23", $ S_"eff"{pi} = integral dif^(d+1) x e^(-(d+1)pi) L_"eff"(nabla pi, nabla nabla pi, dots.c) . $)

拉格朗日量 $L_"eff"$ 的构造方式是:先写出用 $pi$ 的导数表示的最一般洛伦兹不变算符,然后把所有 $partial_mu$ 替换为 $nabla_mu$。

== 13.2 内部对称性的扭曲序参量

我们已经来到可以开始处理具有自发破缺时空对称性的具体系统这一点。如上所述,我将始终假设有效作用量可以仅由 MC 形式构造。因此任何声称找到了最一般不变作用量的论断都必须相应地理解。即使在这种受限意义下,构造最一般有效作用量也并不总是直接了当。为取得进一步进展,把所考虑系统的范围缩小会比较方便。

本节将详细阐述 12.4.1 节算出的非线性实现例子。简要回顾:假设对称群分解为 $G tilde.eq G_"s.t." times G_"int"$,其中 $G_"s.t."$ 与 $G_"int"$ 分别表示时空与内部。此外,假设靶流形 $cal(M)$ 由一组场 $psi^i$ 参数化,这些场在 $F_i(psi,x,g_"s.t.")=psi^i$ 对所有 $g_"s.t." in G_"s.t."$ 成立的意义下是标量。这等价于要求 $G_"s.t."$ 是纯时空对称性。

同样,$G_"int"$ 是内部的,即 $F_i(psi,x,g_"int")$ 与 $x^mu$ 无关且对所有 $g_"int" in G_"int"$ 有 $X^mu(x,g_"int")=x^mu$。对称群 $G$ 在标准坐标 $(pi^a, chi^rho, x^mu)$ 上的作用于是由 (12.19) 给出。时空原点的各向同性群为 $H_0 tilde.eq H_"s.t." times G_"int"$,时空流形 $cal(M)$ 等价于齐性空间 $G_"s.t." \/ H_"s.t."$。类似地,$(psi_0,0) in cal(M) times cal(M)$ 的各向同性群是 $H_"s.t." times H_"int"$,因此 $H_0\/H_((psi_0,0)) tilde.eq G_"int"\/H_"int"$。

现在我再做一个额外的、重要的假设。选择参考点 $psi_0 in cal(M)$,使其代表时空原点处序参量的实际值,$chevron.l psi^i(0) chevron.r = psi_0^i$。假设在 $cal(M)$ 上由此得到的标准坐标中,所有物质场的真空期望值(VEV)$chevron.l chi^rho(x) chevron.r$ 为零。这等价于要求序参量完全由 VEV $chevron.l pi^a(x) chevron.r$ 指定。不同时空点处的序参量取值位于 $cal(M)$ 中 $G_"int"$ 的同一条轨道上。于是数学上可以一致地从 EFT 中完全消去物质场。毕竟,它们预期在谱中激发有能隙模式,在足够低能量下可以忽略。

#subhead[例 13.3]

考虑单个实相对论标量场 $phi$ 的理论,具有内部连续平移对称性 $(phi,x^mu) arrow.r (phi + epsilon, x^mu)$。这对应于 $G_"s.t." tilde.eq I S O(d,1)$,$H_"s.t." tilde.eq S O(d,1)$,$G_"int" tilde.eq RR$。对任意参考点 $phi_0$ 的选择,内部各向同性群都是平凡的,$H_"int" tilde.eq {e}$。此时唯一的自由度即 $phi$ 本身,属于 NG 类型。没有物质型变量。因此所有 $chi^rho$ 的 VEV 为零的假设平凡满足。

稍微不那么平凡的例子是复相对论标量 $phi$,在 $G_"int" tilde.eq U(1)$ 通过 $(phi,x^mu) arrow.r (e^(i epsilon)phi,x^mu)$ 作用下。对任意非零 $phi_0 in CC$,同样有 $H_"int" tilde.eq {e}$。场自然由其模与相位参数化,$phi=rho e^(i theta)$,其中 $theta$ 是唯一的 NG 变量。只要 $chevron.l rho(x) chevron.r equiv rho_0$ 为常数,$rho$ 就可以换成一个 VEV 为零的物质场,即 $chi equiv rho - rho_0$。另一方面,相位的 VEV $chevron.l theta(x) chevron.r$ 可以具有任意坐标依赖。这类序参量描述相对论超流体。

舍弃物质场相当于把基本设置限制到流形 $H_0\/H_((psi_0,0)) times cal(M) tilde.eq G_"int"\/H_"int" times G_"s.t."\/H_"s.t."$。此后我只考虑平坦时空,使 $G_"s.t."$ 拥有一组 $D$ 个彼此对易的平移生成元 $P_mu$。采用参数化 $U(pi,x)=e^(i x dot P) U(pi)$,MC 形式变为

#eqn("13.24", $ omega(pi,x) = -i U(pi)^(-1) dif U(pi) + P dot dif x . $)

时空余标架变为平凡的,$e^(ast mu)=delta_nu^mu dif x^nu$,无需区分标架指标与坐标基指标。MC 形式 (13.24) 的 $omega_parallel$ 与 $omega_perp$ 部分由内部对称性固定。因此可以复用第 7 章积累的大量信息来计算它们。

到目前为止,除了要求所有 $chevron.l chi^rho(x) chevron.r$ 消失外,我没有对序参量的坐标依赖做任何假设。序参量是否破坏任何时空对称性,与 EFT 自由度集合 $pi^a$、它们在 $G$ 下的变换或 MC 形式无关。然而正如我们将看到的,魔鬼在细节中。

=== 13.2.1 旧设置的新特征

一致的低能 EFT 设置需要若干要素到位。首先是有一组定义良好、与所有被忽略的高能模式很好分离的自由度。这通常由破缺对称性保证。这些低能自由度应映射到稳定基态的正能激发。若不满足这一条件,就说明我们没有识别出正确的基态。最后,在没有进一步物理输入时,必须在有效拉格朗日量中包含所有与给定对称性一致的算符。通常存在无穷多个这样的算符。因此需要一种组织原则来决定哪些算符相关、哪些可以忽略:幂次计数。

*基态稳定性*　参考点 $psi_0^i equiv chevron.l psi^i(0) chevron.r$ 的选择对应于 $chevron.l pi^a(0) chevron.r = 0$,或 $chevron.l U(pi(0)) chevron.r = e$。实际序参量定义从 $cal(M)$ 到陪集空间 $G_"int"\/H_"int"$ 的映射,$chevron.l U(pi(x)) chevron.r equiv U_0(x)$。非平凡的坐标依赖表明序参量是扭曲的。重要的是,并非每个 $U_0(x)$ 的选择都物理一致。必要条件是该 $U_0(x)$ 是 EFT 能量泛函的局部极小。分两步检验很直接。第一,$U_0(x)$ 应是定态,即运动方程(EoM)的解;关于 EoM 的细节参见 8.3 节。第二,该态附近小涨落的谱应只含正能激发。

#subhead[例 13.4]

回想例 6.5 引入的螺旋磁态,

#eqn("13.25", $ chevron.l bold(n)(x,t) chevron.r = (cos k z, sin k z, 0) , $)

其中 $k$ 是正常数。这里序参量是 $bold(n) in S O(3)\/S O(2) tilde.eq S^2$。它在空间上扭曲,形成沿 $z$ 轴取向的螺旋,螺距 $2 pi \/ k$。在例 9.10 中我已证明,该序参量在附加 Dzyaloshinskii–Moriya(DM) 相互作用的铁磁体 EFT 中使能量极小。$k$ 的精确值由 DM 项的耦合固定。

确保基态稳定性是低能 EFT 构造的固有部分。这一要求在本书第三部分对内部对称性的分析中已隐含存在。真空 $pi^a=0$ 是 EoM 的解,这一点由有效拉格朗日量中没有线性于 $pi^a$ 的项保证。这类项通常被非线性实现的对称性禁止。只有在一个例外例子即 Galileon 理论类(10.3.2 节)中,我通过舍弃蝌蚪算符人为强制消除了线性项。此外,小涨落下的稳定性通过固定有效拉格朗日量中双线性于 $pi^a$、分别带两个时间或空间导数的部分的符号来保证。

*幂次计数*　最终我们希望通过 NG 场 $tilde(pi)^a(x)$ 参数化 EFT,使得 $chevron.l tilde(pi)^a(x) chevron.r = 0$。这样容易区分基态与其涨落。通常方便地把矩阵变量 $U(pi)$ 分解为

#eqn("13.26", $ U(pi(x)) equiv U_0(x) U(tilde(pi)(x)) . $)

这保持了 $tilde(pi)^a$ 在 $G_"int"$ 作用下简单的变换规则。事实上,与 (12.19) 比较可见

#eqn("13.27", $ U(tilde(pi)) arrow.r^g_"int" U(tilde(pi)'(tilde(pi),g_"int")) = (U_0^(-1) g_"int" U_0) U(tilde(pi)) h_"int"(tilde(pi),g_"int")^(-1) . $)

换言之,$G_"int"$ 的左乘作用只是被 $U_0^(-1)$ 共轭。

面临的挑战是,若盲目遵循第 8 章的机制,得到的有效拉格朗日量中导数是作用在 $U(pi)$ 而不是 $U(tilde(pi))$ 上。若对称破缺 $G_"int" -> H_"int"$ 的特征长度尺度远小于基态 $U_0(x)$ 变化的尺度,这不是问题。这种层级对称破缺例如出现在螺旋磁体中。事实上 FeGe 中的螺旋螺距约为 $70 "nm"$ [1],远长于形成磁有序的晶格尺度。在这类系统中,$U(tilde(pi)(x))$ 与 $U_0(x)$ 的导数都可以视为小量并一起计数。然而如果序参量具有短距离变化,就需要不同的幂次计数。使 EFT 具有预言力的精确幂次计数方案最好逐例考虑。

=== 13.2.2 案例研究:相对论超流体

从对称性的观点看,超流体是内部 $U(1)$ 对称性自发破缺的有序物质相。因此我们需要一个在此对称性下带荷的序参量。最简单的选择是复标量场 $phi$,通过 $(phi,x^mu) arrow.r (e^(i epsilon)phi,x^mu)$ 携带 $G_"int" tilde.eq U(1)$ 作用。我们假定由于微观动力学,该场获得非零 VEV。但这还不够。我们希望真空描述物质,即 $U(1)$ 荷密度非零的态。在洛伦兹不变标量理论中,均匀非零荷密度的态对应于随时间变化的 VEV,

#eqn("13.28", $ chevron.l phi(x) chevron.r equiv phi(x) = phi_0 e^(-i mu t) . $)

常数 $phi_0$ 与 $mu$ 不失一般性可取为正。超流体的场论观点导论见 [2] 第 3 章。

同一超流态也可以以重新定义拉格朗日量为代价用常序参量表示。事实上,引入新标量场 $Phi(x) equiv e^(i mu t) phi(x)$,则我们的超流态变为 $chevron.l Phi(x) chevron.r = phi_0$。作为场重定义的结果,$partial_0 phi = (partial_0 - i mu) Phi$。这与我之前的观察(见例 8.7)一致:由化学势 $mu$ 参数化的平衡态在拉格朗日形式中可以用恒定背景规范场 $A_mu=(mu,0)$ 描述。现在很清楚,序参量 (13.28) 对应于静止的超流体。利用洛伦兹不变性,作匀速运动的超流态同样可以由恒定的类时 $A_mu$ 参数化,或等价地由 VEV $phi(x)=phi_0 e^(-i A dot x)$ 参数化。

正如例 13.3 所见,凝聚 (13.28) 满足我们构造具有扭曲序参量系统 EFT 的技术假设。这里 $U(pi(x))=e^(i pi(x) Q)$,其中 $pi(x)$ 是 $phi(x)$ 的相位,$Q$ 是 $G_"int" tilde.eq U(1)$ 的生成元。NG 场在内部对称性下变换为 $pi arrow.r pi + epsilon$。MC 形式 (13.24) 简化为 $omega(pi,x)=Q dif pi + P dot dif x$。舍弃本身准不变的蝌蚪算符 $pi$ 后,最一般的庞加莱与 $U(1)$ 不变有效作用量可写为

#eqn("13.29", $ S_"eff"{pi} = integral dif^D x L_"eff"(partial pi, partial partial pi, dots.c) . $)

有效拉格朗日量 $L_"eff"$ 是 $pi$ 导数的一个任意函数,其中所有洛伦兹指标都以洛伦兹不变方式缩并。

让我们检验试探基态 $chevron.l pi(x) chevron.r = -mu t$ 满足 EoM。这来自 EoM 与内部 $U(1)$ 对称性诺特流守恒的等价性;等价性的证明见例 4.2。由凝聚 (13.28) 携带的流必然为常数,因此对任意 $phi_0$ 与 $mu$ 取值都自动守恒。

接下来处理幂次计数。我将紧跟 9.1.1 节的逻辑,那里建立了相对论 EFT 的幂次计数方案。一个新的复杂之处是我们先验并不知道化学势 $mu$ 有多大,因而不知道 $partial_mu pi$ 是否可视为小量。因此不能天真地把有效拉格朗日量按 $pi$ 的导数展开。不过可以利用每个 $pi$ 在拉格朗日量中总是至少携带一个“持久”导数,只对其余导数计数这一事实。这有道理:通过 (13.26) 引入涨落场 $tilde(pi)$,即 $pi(x) equiv tilde(pi)(x) - mu t$,任何更高阶导数都会杀掉化学势,从而直接捕捉 $tilde(pi)$ 的变化。

为形式化这一观察,把有效拉格朗日量展开为

#eqn("13.30", $ L_"eff"[pi] = sum_(n >= 0) L_"eff"^((n))[pi] , $)

其中 $L_"eff"^((n))$ 收集所有具有 $n$ 个额外导数的洛伦兹不变算符。现在考虑对给定可观测量有贡献的一般费曼图 $bold(Gamma)$。记 $I$ 为 $bold(Gamma)$ 中内传播子数,$E$ 为外腿数,$L$ 为圈数,$V_n$ 为来自每个 $L_"eff"^((n))$ 的相互作用顶点数。考虑傅里叶表示,其中该图是外腿上能量–动量的齐次函数。圈积分总共贡献 $D L$ 个能量–动量幂,内传播子贡献 $-2 I$ 个幂。每个场上的持久导数给出 $2 I + E$ 个能量–动量幂。最后,额外导数合计为 $sum_(n >= 0) n V_n$。合计得到图的朴素次数

#eqn("13.31", $ "deg" bold(Gamma) = D L + E + sum_(n >= 0) n V_n . $)

对任意给定可观测量,$E$ 固定且 $"deg" bold(Gamma) >= E$。领头阶(LO)贡献来自 $L=0$ 且对所有 $n >= 1$ 有 $V_n=0$ 的图。相应地,相对论超流体的 LO 有效拉格朗日量为 $L_"eff"^((0))$:它是 $partial_mu pi$ 的任意洛伦兹不变函数。下一领头阶(NLO)拉格朗日量需要两个额外导数,$n=2$。对任意 $D >= 3$,对任意可观测量的 NLO 贡献对应于 $"deg" bold(Gamma)=E+2$,由树级($L=0$)图组成,其中一个相互作用顶点来自 $L_"eff"^((2))$,所有其余顶点来自 $L_"eff"^((0))$。有趣的是,圈图的贡献只在导数展开超出 NLO 后才开始重要。最重要的是,在任意有限次数,只需要有限个拉格朗日量 $L_"eff"^((n))$ 和有限个费曼图。这使幂次计数方案自洽且具有预言力。

LO 拉格朗日量可以是 $partial_mu pi$ 的任意洛伦兹不变函数,这看起来仍然麻烦。它必然含有无穷多个未知参数,这样的 EFT 怎么会有用?为回答这个问题,注意使这类拉格朗日量洛伦兹不变的方式只有一种,即把 $partial_mu pi$ 上的洛伦兹指标两两缩并。于是把基态与涨落分离后,LO 拉格朗日量变为

#eqn("13.32", $ L_"eff"^((0))[tilde(pi)] = P((partial_mu pi)^2) = P((partial_0 tilde(pi) - mu)^2 - (nabla tilde(pi))^2) , $)

其中 $P$ 是某个尚未知的函数。在超流基态中,拉格朗日量化为化学势的函数 $P(mu)$。这可以通过勒让德变换与平衡态的能量密度联系,

#eqn("13.33", $ H_"eff"^((0))|_(tilde(pi)=0) equiv U(mu) = mu P'(mu) - P(mu) . $)

撇号表示 $P$ 对其宗量的导数。这里还使用了 $partial L_"eff"^((0)) \/ partial(partial_0 pi) = -partial L_"eff"^((0)) \/ partial mu$ 以及 $chevron.l pi(x) chevron.r = -mu t$。式 (13.33) 看起来似曾相识:$P(mu)$ 可以解释为零温超流体的热力学压强,$P'(mu) equiv n(mu)$ 作为 $U(1)$ 荷密度。我们的主要结果因此是:零温超流体的 LO EFT (13.32) 完全由热力学物态方程固定 [3]。

为了体会 EFT 的物理内容,让我们把 (13.32) 展开到 NG 场的二阶,

#eqn("13.34", $ L_"eff"^((0))[tilde(pi)] tilde.eq P(mu) + (P''(mu)) / 2 (partial_0 tilde(pi))^2 - (P'(mu)) / (2 mu) (nabla tilde(pi))^2 + dots.c . $)

这表明 NG 玻色子以相速度

#eqn("13.35", $ v = sqrt((P'(mu)) / (mu P''(mu))) = sqrt((n) / (mu) (dif mu) / (dif n)) = sqrt((dif P) / (dif U)) , $)

传播,其中使用了热力学关系 $dif U = mu dif n$ 与 $dif P = n dif mu$。值得注意的是,零温超流体 NG 玻色子的相速度与流体动力学声速由同一表达式 (13.35) 给出。

#subhead[例 13.5]

为说明这些一般结果,考察 $d=3$ 维中由相对论(狄拉克)费米子组成的稠密物质 [3]。只要粒子间相互作用足够弱且质量足够小,其物态方程可以很好地近似为无质量费米子自由气体的物态方程,

#eqn("13.36", $ P(mu) = (mu^4) / (12 pi^2), quad n(mu) = (mu^3) / (3 pi^2), quad U(mu) = (mu^4) / (4 pi^2) . $)

假设费米子间相互作用是吸引的,使它们在自旋单态 $s$ 波中形成库珀对。费米面附近的费米准粒子随后获得能隙,在足够低能量下退耦。系统的低能物理简化为标量库珀对凝聚的动力学。这是费米超流体的一个例子。根据 (13.32),这类系统的低能 EFT 由 NG 场的多项式 LO 拉格朗日量支配,

#eqn("13.37", $ L_"eff"^((0))[tilde(pi)] = 1 / (12 pi^2) [1/2 ((partial_0 tilde(pi) - mu)^2 - (nabla tilde(pi))^2)] . $)

NG 玻色子以速度 $v = 1 \/ sqrt(3)$ 传播,这是弱相互作用超相对论粒子气体的特征。注意这种情况下系统的微观能量尺度由化学势本身设定。与 $U(1)$ 对称性自发破缺相关的尺度被假定小得多,这由库珀对的弱束缚保证。因此 $mu$ 在任意合理意义上都不能当作小参数处理。

== 13.3 矢量模式:相关的、无关的与非物理的

如上一章所示,同一对称破缺模式可以用不同序参量选择实现。对内部对称性,这种歧义无害。另一方面,对时空对称性,它可能导致表面上具有不同数目 NG 变量的非线性实现。例如,超流序参量 (13.28) 以相当非平凡的方式破坏时空与内部对称性的组合。首先它显然破坏洛伦兹推动。其次它把时间平移与内部 $U(1)$ 对称性破坏到“对角”子群,其中由时间平移产生的相位由 $U(1)$ 旋转补偿。在 13.2.2 节的设置中,这一切都隐式考虑了。但正如 12.4.3 节指出,添加一个次级矢量序参量来表示 $U(1)$ 对称性诺特流的 VEV 可能是有意义的。这需要引入一个额外的 NG 场矢量。类似地,我们在 12.4.4 节看到,若添加对应于伽利略推动的 NG 变量矢量,伽利略对称性的非线性实现更容易实现。

这些观察提出明显的问题。额外的矢量 NG 变量仅仅是方便的数学工具,还是对应于谱中实际模式?如果它们是物理的,其确切性质是什么?为回答这些问题,我现在将演算几个物理上不同的例子,从非线性实现到具体有效作用量。有了额外洞察后,我将在 13.3.4 节尝试得出一般结论。

=== 13.3.1 相关的:螺旋磁体

让我们从熟悉的系统开始,其中矢量场结果激发一个物理无能隙 NG 模式。这将为讨论矢量 NG 模式的作用设定基准。同时,它将提供 EFT 超出 13.2 节所涵盖系统类别的第一个例子。我已在第 9 章详细处理自旋系统。此外我多次提到螺旋磁体的奇特例子。因此不再花时间回顾基本唯象,而直接开始基于对称性的分析。

我们谈论的是对称性由三维空间中的亚里士多德群 $G tilde.eq S O(3) ⋉ RR^4$ 描述的凝聚态系统。与第 9 章不同,我不再包含额外的自旋旋转内部对称性。它被自旋–轨道耦合破坏,后者在螺旋磁有序形成中起关键作用。序参量是局域磁化密度,它在空间旋转下是矢量,因此 $cal(M) tilde.eq RR^3$。我们当然关心磁化非零的有序态物理。这固定两个各向同性群 $H_0 tilde.eq S O(3)$ 与 $H_((psi_0,0)) tilde.eq S O(2)$。此情形下的局部流形分解 (13.5) 变为

#eqn("13.38", $ G tilde.eq S O(2) times S^2 times RR^4 . $)

与 NG 变量上对称性非线性实现相关的子流形是 $H_0\/H_((psi_0,0)) times cal(M) tilde.eq S^2 times RR^4$。我将用平移算符 $T_(x,t)=e^(i t H) e^(i x dot P)$ 参数化时空。陪集空间 $S^2$ 由两个局部坐标 $pi^a$ 参数化,编码在取值于 $S O(3)$ 的矩阵 $U(pi)$ 中。

固定基本设置后,可以从 (13.3) 读出 MC 形式,

#eqn("13.39", $ omega(pi,x) &= -i U(pi)^(-1) dif U(pi) + H dif t + U(pi)^(-1)(P dot dif x) U(pi) \ &= -i U(pi)^(-1) dif U(pi) + H dif t + P_r [U(pi)^(-1)]^r_s dif x^s . $)

第二个等式来自动量算符在 $S O(3)$ 伴随作用下携带其矢量表示。使用 (13.9),随后识别时空余标架的基,

#eqn("13.40", $ e^(ast 0)(pi,x) = dif t , quad e^(ast r)(pi,x) = [U(pi)^(-1)]^r_s dif x^s . $)

MC 形式的 $omega_perp$ 部分完全来自 $-i U(pi)^(-1) dif U(pi)$,即由 $omega^a(pi)=omega^a_b(pi) dif pi^b$ 给出。NG 变量 $pi^a$ 的相关协变导数用 (13.15) 提取,

#eqn("13.41", $ nabla_0 pi^a = omega^a_b(pi) partial_0 pi^b, quad nabla_r pi^a = omega^a_b(pi) U(pi)^s_r partial_s pi^b . $)

在 $H_((psi_0,0)) tilde.eq S O(2)$ 的作用下,这些分解为不可约多重态

#eqn("13.42", $ nabla_0 pi^a, quad nabla_alpha pi^a, quad delta_(a a') nabla_a pi^(a') , quad epsilon_(a b) delta_(a a') nabla_a pi^b, quad delta_(a a') nabla_a pi_b + delta_(b a') nabla_a pi_a - delta_(a b) delta_(c c') nabla_c pi^c . $)

(13.42) 第一行的是单态,第二行前两项在 $S O(2)$ 下按矢量变换。最后,(13.42) 最后一项按 $S O(2)$ 的无迹对称张量变换。它也是二维实表示,但与矢量表示相比携带 $S O(2)$ 的双重电荷。把不可约多重态组合成保持 $H_((psi_0,0)) tilde.eq S O(2)$ 不变的有效拉格朗日量时,这一点很重要。

在构造有效作用量之前,还需要考虑幂次计数。这里与 13.2.2 节超流体不同,我假定序参量的空间变化缓慢。这允许应用每个(协变)导数计一次的朴素方案。EFT 于是由导数数目最少的算符支配。方便的做法是用陪集空间的单位矢量参数化 $bold(n)(pi) in S^2$ 表示有效拉格朗日量。它与 $U(pi)$ 通过 $bold(n)(pi)=U(pi) bold(n)_0$ 联系,其中 $bold(n)_0 in S^2$ 是任意但固定的参考矢量。使用 $bold(n)$ 变量的好处是使整个 $H_0 tilde.eq S O(3)$ 不变性显然可见。舍弃表面项后,至多含两个导数的最一般不变拉格朗日量由

#eqn("13.43", $ L_"eff"^((1,0)) &= c_1^((1,0)) bold(n) dot (nabla times bold(n)), \ L_"eff"^((2,0)) &= c_1^((2,0)) delta^(r s) partial_r bold(n) dot partial_s bold(n) + c_2^((2,0)) (nabla dot bold(n))^2 + c_3^((2,0)) [bold(n) dot (nabla times bold(n))]^2 \ &quad + c_4^((2,0)) (nabla dot bold(n)) [bold(n) dot (nabla times bold(n))], \ L_"eff"^((1,1)) &= c_1^((1,1)) partial_0 bold(n) dot [(bold(n) dot nabla) bold(n)], \ L_"eff"^((0,2)) &= c_1^((0,2)) (partial_0 bold(n))^2 . $)

组成。

(13.43) 中所有算符显然在空间旋转下不变。不那么明显的是,至多两个导数的区域不存在其他代数独立贡献。这来自基于 MC 形式的 formalism,但在使用 $bold(n)$ 场的语言中并不容易检验。让我至少澄清为什么一些显然的候选算符不给出新东西。

从 $L_"eff"^((2,0))$ 开始,不存在 $(nabla times bold(n))^2$ 型算符,因为除去表面项它等于 $delta^(r s) partial_r bold(n) dot partial_s bold(n) - (nabla dot bold(n))^2$。同样,$[bold(n) times (nabla times bold(n))]^2$ 算符不存在,它等于 $(nabla times bold(n))^2 - [bold(n) dot (nabla times bold(n))]^2$。其他候选算符可以用单位矢量场 $bold(n)$ 恒等式 $(bold(n) dot nabla) bold(n) = -bold(n) times (nabla times bold(n))$ 消去。最后,$L_"eff"^((1,1))$ 中没有 $partial_0 bold(n) dot (nabla times bold(n))$,因为它本身就是表面项。类似推理表明,使用二阶协变导数如 $delta_(a a') nabla_0 nabla_a pi^(a')$ 或 $delta_(a a') nabla_alpha nabla_a pi^(a')$ 也不会产生新算符。

$L_"eff"^((1,0))$ 具有单个空间导数,这是来自矢量序参量的新特征。不存在具有单个时间导数的不变算符。不过由第 9 章可知,内部 $S U(2)$ 自旋对称性与空间旋转不变性允许一个准不变拉格朗日量,

#eqn("13.44", $ L_"eff"^((0,1)) = c_1^((0,1)) (epsilon_(a b) bold(n)^a partial_0 bold(n)^b) / (1 + bold(n)^3) , $)

其中 $a,b in {1,2}$。由于不含空间导数,它在同时作用于 $bold(n)$ 与空间坐标的 $H_0 tilde.eq S O(3)$ 下也准不变。最后注意,余标架 (13.40) 给出标准体积测度 $dif^3 x dif t$,这得益于 $U(pi)$ 是 $S O(3)$ 值矩阵。这也就事后证明了从 (13.43) 中舍弃表面项是合理的,并使包含 (13.44) 这样的准不变拉格朗日量真正成为可能。

在耦合 $c_1^((0,1))$ 非零的铁磁体中,每个时间导数计为两个空间导数(详细论证见 9.2.1 节)。于是可以丢弃 $L_"eff"^((1,1))$ 与 $L_"eff"^((0,2))$ 作为次级项。即使作了这种简化,$L_"eff"^((1,0))$、$L_"eff"^((0,1))$ 与 $L_"eff"^((2,0))$ 中仍有六个独立算符。为使 EFT 物理后果分析可行,还需再走一步来减少拉格朗日量。即真实材料中的自旋–轨道相互作用通常远弱于其他相互作用。因此把所有把自旋与轨道旋转锁定在一起的算符耦合,即 $c_1^((1,0))$、$c_2^((2,0))$、$c_3^((2,0))$、$c_4^((2,0))$,当作小量是合理的。形式上把它们都计为导数展开的一阶,则整个 LO(二阶)有效拉格朗日量仅为

#eqn("13.45", $ L_"eff"^"LO" = -M (epsilon_(a b) bold(n)^a partial_0 bold(n)^b) / (1 + bold(n)^3) - (rho_s) / 2 delta^(r s) partial_r bold(n) dot partial_s bold(n) - (2 pi rho_s) / (lambda_"DM") bold(n) dot (nabla times bold(n)) . $)

这里我已切换到有效耦合的物理记号:$M$ 为局域磁化密度,$rho_s$ 为自旋刚度,$lambda_"DM"$ 为 DM 相互作用的长度尺度。后者是导数展开 LO 处自旋–轨道耦合效应剩下的全部。

我已在例 9.10 中证明 DM 相互作用不可避免地导致基态形成螺旋结构。不失一般性可以选择笛卡尔坐标系使得

#eqn("13.46", $ chevron.l bold(n)(x,t) chevron.r equiv bold(n)_0(x) = (cos k z, sin k z, 0) , $)

其中 $k equiv 2 pi \/ lambda_"DM"$。接下来关注激发谱。第一步是遵循 (13.26) 的逻辑重新参数化场,

#eqn("13.47", $ bold(n)(x,t) equiv mat(cos k z, -sin k z, 0; sin k z, cos k z, 0; 0, 0, 1) bold(N)(x,t) . $)

变量 $bold(N)(x,t)$ 仍是单位矢量。此外在基态中它是常数,$chevron.l bold(N)(x,t) chevron.r equiv bold(N)_0=(1,0,0)$。这允许用 $bold(N)$ 的 $N^2$ 与 $N^3$ 分量识别基态附近的独立涨落。

用 $bold(N)$ 表示拉格朗日量 (13.45) 的任务有点 tedious,最终结果也不优雅。因此跳过直接了当的细节,只写出拉格朗日量中双线性于 $N^2, N^3$ 的部分。除去表面项,

#eqn("13.48", $ L_"eff"^"LO" tilde.eq (rho_s) / 2 (N^2, N^3) mat(nabla^2, Delta(z); -Delta(z), nabla^2 - k^2) vec(N^2, N^3) + dots.c , $)

其中

#eqn("13.49", $ Delta(z) equiv -(M) / (rho_s) partial_0 + (4 pi) / (lambda_"DM") [(cos k z) partial_1 + (sin k z) partial_2] . $)

激发谱由 (13.48) 中矩阵微分算符的零模决定。由于显式的坐标依赖,这是一个复杂问题。因此我满足于一些说明螺旋磁体奇特性质的简单观察。首先,具有单个时间导数的算符存在使两个自由度 $N^2, N^3$ 彼此正则共轭。谱因此应由单一类型磁振子组成,就像没有 DM 相互作用的均匀铁磁体一样。沿螺旋轴传播的特殊情形下可以显式计算磁振子色散关系。此时单粒子波函数与 $x,y$ 坐标无关,于是 $Delta -> -(M \/ rho_s) partial_0$。对时间与 $z$ 坐标作傅里叶变换,得到作为动量函数的能量,

#eqn("13.50", $ E(p_z) = (rho_s) / M |p_z| sqrt(p_z^2 + k^2) . $)

物理动量 $p_z$ 应远小于与铁磁有序形成相关的长度尺度之倒数,该尺度可视为 $sqrt(rho_s)$。这定义了 EFT 的有效范围。然而在此范围内有两种定性不同的区间。在长波极限 $p_z << k$,(13.50) 很好地近似为 $E(p_z) approx (k rho_s \/ M) |p_z|$。色散关系是线性的。相应单粒子态是 $N^3 approx 0$ 的线偏振自旋波。这对应于在局域垂直于 $bold(n)_0(x)$ 方向上的 $x y$ 平面内的自旋振荡。另一方面,在中间波长 $k << p_z << sqrt(rho_s)$,(13.50) 转为 $E(p_z) approx (rho_s \/ M) p_z^2$。这再现了 9.2.2 节找到的标准铁磁磁振子谱。物理上这意味着这样短距离的自旋振荡对基态的螺旋结构不敏感。磁振子在垂直于局域磁化 $bold(n)_0(x)$ 的平面内圆偏振。

我们结束对螺旋磁性的漫游。我们发现了非常有趣的物理,但到目前为止对谱中 NG 模式的数目与类型尚无意外。为此,我们将利用在这里积累的经验探索另一个迷人物理系统:液晶。

=== 13.3.2 无关的:近晶相液晶

液晶是一种引人入胜的奇特物质态;完整论述见 [4]。液晶有序的基本要素是强各向异性的微观组成单元。这通常是细长的有机分子或聚合物,具有刚性棒状结构。有序基态源于分子几何排列破坏空间平移或旋转不变性,或二者兼有。

我将主要关注两种简单液晶相之间的相互作用:向列相与近晶相(更精确地说是近晶-A 相)。在向列相中,微观组成单元沿共同方向排列,但其空间位置仍如普通液体那样无序。见图 13.1 左面板。在近晶相中,排列保持,组成单元还额外组织成平行层。然而每层内部位置仍无序;见图 13.1 右面板。这两相都具有定义排列轴的序参量,可以视为“无向矢量”。描述近晶相还需要第二个序参量来解释介质的层状结构。

支配液晶物理的微观对称性与具有自旋–轨道耦合的自旋系统相同,$G tilde.eq S O(3) ⋉ RR^4$。从较简单的向列相开始,其靶空间是 $cal(M) tilde.eq RR^3 \/ ZZ_2$,其中 $RR^3$ 中任意矢量与其相反矢量等同。这设置几乎与 13.3.1 节相同,因此可以大量复用其中发展的 EFT。$cal(M)$ 的全局结构从 $RR^3$ 变为 $RR^3\/ZZ_2$ 会影响介质中拓扑缺陷的性质。然而就序参量小涨落的动力学而言,我们只需施加反射 $bold(n) -> -bold(n)$ 下的不变性。这首先杀掉准不变拉格朗日量 (13.44),因为液晶中没有 $c_1^((0,1))$ 耦合可以测量的“磁化”对应物。此外,(13.43) 中的 $c_4^((2,0))$ 与 $c_1^((1,1))$ 项因对 $bold(n)$ 为奇而消失。在尊重空间宇称的材料中,最后可以丢弃 $c_1^((1,0))$ 项。总之,向列相序参量涨落的 LO 拉格朗日量由 $c_1^((2,0))$、$c_2^((2,0))$、$c_3^((2,0))$ 与 $c_1^((0,2))$ 算符组成。不过文献中更常用的空间导数算符基略有不同,

#eqn("13.51", $ L_"eff"^"LO" > -1/2 {K_1 (nabla dot bold(n))^2 + K_2 [bold(n) dot (nabla times bold(n))]^2 + K_3 [bold(n) times (nabla times bold(n))]^2} . $)

这种参数化的优点是存在使 (13.51) 中除一个算符外全部消失的场构型。常序参量 $chevron.l bold(n)(x) chevron.r equiv bold(n)_0$ 均匀态的全局稳定性因此要求所有耦合 $K_(1,2,3)$ 为正。为完整起见补充,它们通过 $K_1=-2(c_1^((2,0))+c_2^((2,0)))$、$K_2=-2(c_1^((2,0))+c_3^((2,0)))$、$K_3=-2 c_1^((2,0))$ 与 (13.43) 中参数相关,相差分部积分。

与螺旋磁体情形不同,我不使用拉格朗日量 (13.51) 分析向列相激发谱。因为要得到物理正确的动力学图像,需要考虑矢量变量 $bold(n)$ 与流体动力学自由度之间的相互作用([6] 的 8.5 节)。毕竟我们谈论的是液体。不过我们受限的设置足以对比向列相与近晶-A 相中的 NG 自由度。

为描述近晶态,需要额外序参量来解释图 13.1 右面板所示的层状结构。这可以用单个实标量场 $phi(x)$ 完成。介质的层于是定义为 $phi$ 的常数等值面。跨过一个分子层平移使 $phi(x)$ 改变固定量;我将使用使增量等于 $2 pi$ 的 $phi(x)$ 归一化。有趣的是,这一图像意味着存在一个新的演生对称性。即为了识别近晶相的各层,附着的 $phi$ 值无关紧要。若把 $phi(x)$ 平移一个常数,没有任何等值面改变。因此近晶相液晶的 EFT 应在内部对称性 $(bold(n),phi,x^mu) arrow.r (bold(n), phi+epsilon, x^mu)$ 下不变。这是我们首次看到由介质空间分布产生的演生对称性;我将在第 14 章更系统地论述这类对称性。近晶相的完整对称群于是为 $G tilde.eq [S O(3) ⋉ RR^4] times RR$。相应各向同性群为 $H_0 tilde.eq S O(3) times RR$ 与 $H_((psi_0,0)) tilde.eq S O(2)$。EFT 的自由度由陪集空间 $H_0\/H_((psi_0,0)) tilde.eq S^2 times RR$ 决定。

近晶相基态中两个序参量的取值相互关联。如图 13.1 所示,分子的排列轴 $bold(n)_0$ 垂直于整个平行层堆叠。此外各分子层等距排列。这意味着梯度 VEV $chevron.l nabla phi(x) chevron.r$ 是一个平行于 $bold(n)_0$ 的非零常矢量。我将采用记号

#eqn("13.52", $ chevron.l phi(x,t) chevron.r = k bold(n)_0 dot bold(x) , $)

其中参数 $k$ 定义相邻层间距 $2 pi \/ k$。

平移对称性 $RR$ 保证 $phi(x)$ 只能以导数形式进入有效拉格朗日量。作为旋转标量,其协变导数为

#eqn("13.53", $ nabla_0 phi = partial^0 phi, quad nabla_r phi = U(pi)^s_r partial_s phi , $)

其中 $U(pi)$ 仍是通过 $bold(n)(pi)=U(pi) bold(n)_0$ 与 $bold(n)$ 相联系的矩阵。此外使用了先前导出的余标架 (13.40),它不受添加标量场 $phi(x)$ 的影响。这些协变导数在有效拉格朗日量中的出现受各向同性群 $H_((psi_0,0)) tilde.eq S O(2)$ 与反射 $bold(n)->-bold(n)$ 限制。还应加上 $phi -> -phi$ 下的离散对称性,它与 $phi$ 的内部平移一样保持近晶相层的识别。在这些约束下,$phi(x)$ 对 LO 有效拉格朗日量的贡献归结为

#eqn("13.54", $ L_"eff"^"LO" > c_0 (partial_0 phi)^2 + c_parallel (bold(n) dot nabla phi)^2 + c_perp (bold(n) times nabla phi)^2 . $)

为使 $nabla phi$ 与 $bold(n)$ 的排列在能量上优先,空间梯度耦合 $c_parallel$ 与 $c_perp$ 应满足 $c_perp < c_parallel$。

现在把论证反过来,看背景 (13.52) 如何影响矢量场 $bold(n)$。不失一般性设 $bold(n)_0=(0,0,1)$,于是 $bold(n)$ 的两个独立涨落对应于 $n_1$ 与 $n_2$。这把 (13.54) 化简为

#eqn("13.55", $ L_"eff"^"LO" > -(c_parallel - c_perp) k^2 [(n_1)^2 + (n_2)^2] . $)

由于耦合的稳定性约束,$c_parallel - c_perp > 0$。因此这里有明确定义的正定质量项,用于 $bold(n)$ 的涨落。

让我们暂停体会这一结果的蕴含。在向列相中,我们处理的是两个 NG 自由度,通过单位矢量 $bold(n)$ 参数化陪集空间 $S^2$。在近晶相中,我们把陪集空间扩展到 $S^2 times RR$。相应的新 NG 变量参数化 $phi$ 在其 VEV (13.52) 附近的涨落。鉴于 $phi$ 只以导数进入有效拉格朗日量,它必然与谱中一个 NG 模式耦合。然而与此同时,$bold(n)$ 的涨落获得能隙。添加额外 NG 场把 NG 模式数从两个减少为一个!

为理解发生了什么事,仅考虑序参量 (13.52)。作为空间矢量,梯度 $nabla phi$ 除了自发破缺 $phi$ 的内部平移对称性以及沿 $bold(n)_0$ 方向的平移外,还自发破缺空间旋转。于是可以把 $chevron.l bold(n)(x) chevron.r equiv bold(n)_0$ 视为次级序参量,因为它不破坏任何被 $chevron.l phi(x) chevron.r$ 保持的对称性。这使 $bold(n)$ 模式冗余:要重现近晶相的对称破缺模式并不需要它的存在。因此 $bold(n)$ 的涨落不受对称性保护而获得能隙。

这是我在第 12 章已经提醒读者的一个问题的显式实现。真正无能隙 NG 自由度的数目(一个)由对称破缺模式固定。然而包含在 $bold(n)(x)$ 中的额外准 NG 模式是物理的,并可作为近晶相基态的低激发出现。液晶的向列相与近晶相由连续(二阶)相变分隔。在相变点尺度 $k$ 消失。相应地,相变附近 $bold(n)$ 型涨落的能隙很小,它们需要包含在低能 EFT 中。

远离相变处,我们预期有能隙模式对低能物理影响很小。在这一区域,应可以仅用 $phi(x)$ 构造近晶相 EFT。这可以通过两种不同方式得到。一种可能从 (13.51) 与 (13.54) 的组合出发,把矢量 $bold(n)$ 积分掉。另一种可能是从头构造仅含 $phi(x)$ 的 EFT。后者可以说更直接但预言性较弱,因为 EFT 的有效耦合将与 (13.51)、(13.54) 中的无关。为说明起见,我仍选择后者,因为它突出近晶相 NG 模式的物理。

寻找满足内部平移对称性 $RR$ 的标量场 $phi$ 的 EFT 这一任务与 13.2.2 节的构造非常相似,但有两个差别。第一个差别较小。与 13.2.2 节不同,我们不施加完整庞加莱不变性,而只施加亚里士多德对称性。所得有效拉格朗日量类似 (13.29),是 $phi(x)$ 导数的函数,其中空间指标以保持空间旋转不变性的方式缩并。第二个差别至关重要:我们希望 EFT 稳定各向异性近晶态 (13.52)。为此用 NG 场 $pi(x)$ 参数化 $phi(x)$ 的涨落,使 $phi(x,t)=k bold(n)_0 dot bold(x) + pi(x,t)$。构造拉格朗日量的基本旋转不变构件是 $(nabla phi)^2=k^2+2 k bold(n)_0 dot nabla pi + (nabla pi)^2$。丢弃常数部分,有效拉格朗日量中每个场一个导数的部分将是 $partial_0 pi$ 与 $k bold(n)_0 dot nabla pi + (nabla pi)^2\/2$ 的一般函数。有效拉格朗日量的静态部分双线性于 NG 场 $pi(x)$ 的部分于是包含在

#eqn("13.56", $ L_"eff" > c_1 [k bold(n)_0 dot nabla pi + ((nabla pi)^2) / 2] + c_2 [k bold(n)_0 dot nabla pi + ((nabla pi)^2) / 2]^2 + dots.c . $)

省略号包括双线性于 $pi(x)$ 但每个场含多于一个导数的算符。这类算符的领头者是 $c_3 (nabla^2 phi)^2 = c_3 (nabla^2 pi)^2$。

值得注意的是,$c_1$ 算符被禁止。最容易的理解方式是把梯度 $nabla phi$ 视为矢量场 $bold(A) equiv nabla phi$。静态拉格朗日量中每个 $phi$ 一个导数的部分于是只是 $bold(A)$ 的函数。若相应哈密顿量密度在如 (13.52) 所暗示的非零 $chevron.l bold(A) chevron.r = k bold(n)_0$ 处有极小,则其极小处的 Hessian 矩阵必须有两个零模。这正是我们早在 3.1 节证明的质量矩阵本征值语言下的 Goldstone 定理。因此为使近晶态 (13.52) 在 EFT 内稳定,拉格朗日量 (13.56) 不得包含任何在垂直于 $bold(n)_0$ 的 $pi$ 梯度部分中二次的项。正是稳定性判据与自发破缺的旋转不变性共同禁止了 $c_1$ 算符。

我们得出结论:双线性拉格朗日量的领头贡献由 $(partial_0 pi)^2$、$(nabla_parallel pi)^2$ 与 $(nabla_perp^2 pi)^2$ 算符组成,其中 $parallel$ 与 $perp$ 表示对平行与垂直于 $bold(n)_0$ 方向的投影。这提示一种不寻常的各向异性幂次计数。为使所有这些算符在同阶贡献,时间导数应与 $nabla_parallel$ 和 $nabla_perp^2$ 具有相同计数次数。横向梯度更高效力的存在对近晶相在非零温度下的稳定性有深远影响。我将把更详细讨论及这一观察的进一步推广留到第 15 章。

=== 13.3.3 非物理的:非相对论超流体

探索矢量模式作用的最后一个例子将是非相对论超流体。这里我们先验知道可以仅用标量自由度构造 EFT。所需做的只是取 13.2.2 节发展的相对论超流体 EFT 并作非相对论极限。不过从头构造非相对论版本 EFT 是有启发性的。

开始前回忆 12.4.4 节伽利略对称性的基本性质。$d$ 维空间伽利略群的李代数包括空间与时间平移生成元 $P_r$、$H$ 以及空间旋转生成元 $J_(r s)$。此外还有伽利略推动矢量生成元 $K_r$。我从一开始就添加中心荷 $Q$,其本征值衡量非相对论质量。这把伽利略群变成 Bargmann 群。合起来,对称群局部结构的非平凡部分由对易关系

#eqn("13.57", $ [H,K_r] = i P_r, quad [P_r,K_s] = i delta_(r s) Q . $)

决定。$J_(r s)$ 的对易子由旋转不变性固定,这里不需要。此处未列出的所有其他对易子为零。数学上,Bargmann 群具有结构 $G tilde.eq S O(d) ⋉ { RR^d_K ⋉ [RR^D times U(1)_Q] }$。除平移外所有对称变换都保持时空原点不动,因此其各向同性群为 $H_0 tilde.eq [S O(d) ⋉ RR^d_K] times U(1)_Q$。平移本身由算符 $T_(x,t) equiv e^(i t H) e^(i x dot P)$ 表示。

为描述超流有序,需要携带内部 $U(1)_Q$ 子群非平凡作用的序参量。与相对论超流体类似,最简单选择是复标量场 $psi$。对任意 $psi_0 != 0$,相应各向同性群为 $H_((psi_0,0)) tilde.eq S O(d) ⋉ RR^d_K$。然而如前指出,这不令人满意,因为它违反我们对 $G$ 李代数 $frak(g)$ 分解 (13.6) 的要求。即算符 $P_r$ 与 $H$ 张成 $frak(g)\/frak(h)_0$ 的基,但并不携带 $H_((psi_0,0))$ 表示。出路是添加次级序参量 $A_mu equiv (A_0, bold(A))$,它在伽利略推动下按矢量变换。选择 $A^mu_0=(a,bold(0))$ 且 $a != 0$ 可解释为指定超流体静止系中 $U(1)_Q$ 荷密度。它把各向同性子群进一步约化到 $H_(((psi_0,A_0),0)) tilde.eq S O(d)$。陪集空间 $H_0\/H_(((psi_0,A_0),0)) tilde.eq RR^d_K times U(1)_Q$ 可由 NG 变量 $pi$ 与 $xi^r$ 通过 $U(pi,xi) equiv e^(i pi Q) e^(i xi dot K)$ 参数化。在此参数化中,速度为 $bold(v)$ 的伽利略推动作用于 NG 变量与时空坐标如下:

#eqn("13.58", $ e^(i bold(v) dot bold(K)) (pi, xi, bold(x), t) = (pi + bold(v) dot bold(x) + v^2 t \/ 2, xi + bold(v), bold(x) + bold(v) t, t) . $)

所有构件就绪,现在可以计算 MC 形式 (13.3),

#eqn("13.59", $ omega(pi,xi,bold(x),t) = Q[dif pi - xi dot dif bold(x) + (1/2) xi^2 dif t] + bold(K) dot dif xi + H dif t + bold(P) dot (dif bold(x) - xi dif t) . $)

MC 形式的 $omega_parallel$ 部分是平凡的。由 $omega_P = H dif t + bold(P) dot (dif bold(x) - xi dif t)$ 提取时空余标架 $e^(ast 0)=dif t$ 与 $e^(ast r)=delta_s^r (dif x^s - xi^s dif t)$。$e^(ast r)$ 中的 $delta_s^r xi^s dif t$ 项不影响时空体积形式,因此可以用体积测度 $dif^d x dif t$ 把有效拉格朗日量转为有效作用量。为构造 NG 场的协变导数,还需要与上述余标架对偶的时空标架,

#eqn("13.60", $ e_0^0 = 1, quad e_0^r = xi^r, quad e_r^0 = 0, quad e_r^s = delta_r^s . $)

然后借助 (13.15) 从 MC 形式 (13.59) 的 $omega_perp$ 部分提取 $pi$ 与 $xi^r$ 的协变导数,

#eqn("13.61", $ nabla_0 pi &= partial_0 pi + xi dot nabla pi - xi^2 \/ 2, quad nabla_r pi = delta_r^s (partial_s pi - xi_s), \ nabla_0 xi^r &= (partial_0 + xi dot nabla) xi^r, quad nabla_s xi^r = delta_s^u partial_u xi^r . $)

显式检验所有这些协变导数在伽利略推动 (13.58) 下不变是一个容易的练习。由于它们形式简单,无需区分标架指标与坐标基指标。下面我将乐意使用 $nabla_r pi = partial_r pi - xi_r$ 与 $nabla_s xi^r = partial_s xi^r$。

遵照非线性实现的一般机制,也可以添加物质场,组织成 $H_(((psi_0,A_0),0)) tilde.eq S O(d)$ 的线性多重态。由 (13.17),物质场 $chi^rho$ 的协变导数将是 $nabla_0 chi^rho = (partial_0 + xi dot nabla) chi^rho$ 与 $nabla_r chi^rho = partial_r chi^rho$。这开启了把(几乎)任何具有亚里士多德对称性的非相对论理论提升为伽利略不变理论的可能性。事实上回忆本书第三部分主要处理亚里士多德 EFT,其中我们手动施加线性实现的旋转不变性。什么阻止我们引入辅助矢量场 $xi^r$ 并处处替换 $partial_0 -> nabla_0 equiv partial_0 + xi dot nabla$? 对于严格不变拉格朗日量这当然可行。(朴素替换 $partial_0 -> nabla_0$ 可能破坏在对称变换下移动一个总时间导数项的拉格朗日量的准不变性。)唯一美中不足之处是我们对 $xi^r$ 场没有基于亚里士多德 EFT 的 NG 自由度的物理解释。更确切地说,$xi^r$ 应视为携带 NG 模式的介质局域速度;组合 $partial_0 + xi dot nabla$ 常称为物质导数。第 8 章构造的亚里士多德 EFT 描述介质静止系中的低能物理。同样的话也适用于相对论系统。在那里,添加洛伦兹推动 NG 场允许把亚里士多德理论提升为在完整庞加莱群下不变的理论。

有了基本构件,可以继续构造超流体的 EFT。紧跟 13.2.2 节的相对论对应物,先固定幂次计数方案。我们再次把 $partial_0 pi$ 与 $nabla pi$ 都计为零阶。为使 (13.61) 中协变导数具有一致计数次数,必须给 $xi^r$ 也赋零阶。任何作用于 $pi$ 或 $xi^r$ 的其他导数于是为一阶。由此在导数展开 LO,可以忽略 $nabla_mu xi^r$。LO 拉格朗日量将是旋转不变算符 $nabla_0 pi$ 与 $delta^(r s) nabla_r pi nabla_s pi$ 的某个函数。这强调 $xi^r$ 场仅是辅助的,不代表独立自由度。事实上,它进入 LO 拉格朗日量时没有导数,可通过施加其 EoM 代数消去,

#eqn("13.62", $ (partial_r pi - xi_r) (partial L_"eff"^((0))) / (partial(nabla_0 pi)) - 2 (partial L_"eff"^((0))) / (partial(delta^(s u) nabla_s pi nabla_u pi)) = 0 . $)

自然解是 $xi = nabla pi$,它使 LO 拉格朗日量的两个构件变为 $nabla_0 pi -> partial_0 pi + (nabla pi)^2\/2$ 与 $nabla_r pi -> 0$。当然,若方括号中表达式消失,(13.62) 也可以满足。这将意味着 LO 拉格朗日量只依赖于 $nabla_0 pi + (1/2) delta^(r s) nabla_r pi nabla_s pi = partial_0 pi + (nabla pi)^2\/2$。无论哪种方式,最终都得到仅用 $pi$ 表示的相同 LO 拉格朗日量。

最后回忆超流基态可由复标量场随时间变化的 VEV 描述。这对应于 $chevron.l pi(x) chevron.r = -mu t$,其中 $mu$ 是化学势。此背景附近的涨落可以用场 $tilde(pi)$ 参数化,使 $pi(x)=tilde(pi)(x)-mu t$。再次类比 13.2.2 节,我们得出结论:伽利略不变超流体的 LO 有效拉格朗日量为

#eqn("13.63", $ L_"eff"^((0))[tilde(pi)] = P(mu - partial_0 tilde(pi) - (nabla tilde(pi))^2\/2) . $)

函数 $P(mu)$ 表示零温平衡超流体的热力学压强。

#subhead[例 13.6]

作为新 EFT 的简单应用,把拉格朗日量 (13.63) 展开到 NG 场 $tilde(pi)$ 的二阶。除去表面项,得到

#eqn("13.64", $ L_"eff"^((0))[tilde(pi)] tilde.eq P(mu) + (P''(mu)) / 2 (partial_0 tilde(pi))^2 - (P'(mu)) / 2 (nabla tilde(pi))^2 + dots.c . $)

这立即给出 NG 玻色子的相速度,

#eqn("13.65", $ v = sqrt((P'(mu)) / (P''(mu))) = sqrt((dif P) / (dif n)) , $)

其中 $n(mu) equiv P'(mu)$ 应解释为超流体的质量密度。这与 (13.35) 的相对论结果 $v=sqrt(dif P \/ dif U)$ 一致,因为在非相对论极限中能量密度 $U(mu)$ 化为静止质量密度。注意尽管形式如此,EFT (13.63) 描述具有线性色散关系的 A 型 NG 模式。这也就事后证明了把时间与空间导数同等计数的幂次计数方案。

结束非相对论超流体讨论之前,我还欠一笔债。即构造 EFT 时我默认有效拉格朗日量严格不变。拉格朗日量是否也可以包含某些准不变贡献?这个问题的答案出人意料地丰富,但幸运的是不影响 LO 拉格朗日量 (13.63)。

如 8.1 节指出,破缺内部对称性的准不变拉格朗日量由相对李代数上同调分类。这一优雅结果是否经受得住时空对称性非线性实现的所有复杂细节尚不清楚。不过让我们大胆 leap of faith 看它会导向何处。我们于是寻找闭的、$H_0$ 不变的 $(D+1)$-形式。先把 MC 形式 (13.59) 按各生成元分解为分量,

#eqn("13.66", $ omega_Q = dif pi - xi dot dif bold(x) + (1/2) xi^2 dif t, quad omega_K^r = dif xi^r, quad omega_H = dif t, quad omega_P^r = dif x^r - xi^r dif t . $)

现在取这些 1-形式的 $D+1$ 个的外积。整个各向同性群 $H_0$ 下的不变性通过以旋转不变方式缩并矢量指标保证。挑战来自闭性要求。为此注意反映生成元间对易关系 (13.57) 的 MC 方程,

#eqn("13.67", $ dif omega_Q = delta_(r s) omega_P^r ∧ omega_K^s, quad dif omega_K^r = 0, quad dif omega_H = 0, quad dif omega_P^r = omega_H ∧ omega_K^r . $)

这些提示一组 $d+1$ 个自然闭的、旋转不变的 $(D+1)$-形式,

#eqn("13.68", $ Omega_(D+1)^((n)) &equiv 1 / (d!) epsilon_(r_1 dots.c r_d) omega_H ∧ omega_Q ∧ omega_K^(r_1) ∧ dots.c ∧ omega_K^(r_n) ∧ omega_P^(r_(n+1)) ∧ dots.c ∧ omega_P^(r_d) \ &= 1 / (d!) epsilon_(r_1 dots.c r_d) dif t ∧ (dif pi - xi dot dif bold(x)) ∧ dif xi^(r_1) ∧ dots.c ∧ dif xi^(r_n) ∧ dif x^(r_(n+1)) ∧ dots.c ∧ dif x^(r_d) , $)

其中 $n=0,dots.c,d$。相应有效拉格朗日量等价于这些 $(D+1)$-形式的 $D$-形式势,即满足 $dif Omega_D^((n)) = Omega_(D+1)^((n))$ 的 $Omega_D^((n))$。这些 $D$-形式势显然不唯一,因为它们可以加上任意 $(D-1)$-形式的外微分而不改变。一个合适选择是

#eqn("13.69", $ Omega_D^((n)) = -1 / (d!) epsilon_(r_1 dots.c r_d) [dif t ∧ ( pi dif xi^(r_1) ∧ dots.c ∧ dif xi^(r_n) ∧ dif x^(r_(n+1)) ∧ dots.c ∧ dif x^(r_d) \ + (n) / (2(d-n+1)) xi^2 dif xi^(r_1) ∧ dots.c ∧ dif xi^(r_(n-1)) ∧ dif x^(r_n) ∧ dots.c ∧ dif x^(r_d))] . $)

希望检验这一点的读者可能发现以下恒等式有用,

#eqn("13.70", $ epsilon_(r_1 dots.c r_d) dif xi^s ∧ dif xi^(r_1) ∧ dots.c ∧ dif xi^(r_(n-1)) ∧ dif x^(r_n) ∧ dots.c ∧ dif x^(r_d) \
  = -(d-n+1) / n epsilon_(r_1 dots.c r_d) dif x^s ∧ dif xi^(r_1) ∧ dots.c ∧ dif xi^(r_n) ∧ dif x^(r_(n+1)) ∧ dots.c ∧ dif x^(r_d) . $)

接下来通过施加与上面相同的约束 $xi = nabla pi$ 来消去辅助场 $xi^r$。经过一些运算,$D$-形式势 (13.69) 随后给出 $(d+1)$ 个准不变拉格朗日量(调整了整体归一化),

#eqn("13.71", $ L_"quasi"^((n)) = epsilon_(r_1 dots.c r_n u_(n+1) dots.c u_d) epsilon_(s_1 dots.c s_n u_(n+1) dots.c u_d) pi product_(i=1)^n (partial_(r_i) partial_(s_i) phi) . $)

拉格朗日量 (13.71) 的形式应该令人想起什么。事实上,除了把时空指标换成空间指标,这些正是 Galileon 拉格朗日量 (10.54)。相似性并非偶然。Galileon 对称性 (10.53) 的常数部分与线性部分的生成元 $Q, K_mu$ 以及能量–动量算符 $P_mu$ 满足对易关系 $[P_mu,K_nu]=i g_(mu nu) Q$。这与 Bargmann 代数中中心扩张的对易子相同。我们因此一石二鸟,把 Galileon 拉格朗日量的起源解释为这一构造的副产品。

回到 (13.71) 的物理内容。$n=0$ 拉格朗日量 $L_"quasi"^((0))$ 是蝌蚪算符。为保持 EFT 稳定必须丢弃。$n=1$ 拉格朗日量经分部积分等价于 $(nabla pi)^2$。尽管表面如此,它已包含在 LO 有效拉格朗日量 (13.63) 中。即它是 $partial_0 pi + (nabla pi)^2\/2$ 的一部分,其中 $partial_0 pi$ 本身是表面项。最后,所有 $n >= 2$ 的准不变拉格朗日量 (13.71) 每个场含多于一个导数。因此它们只在超流体 EFT 导数展开的更高、次级阶贡献。

=== 13.3.4 逆希格斯约束

具体例子的分析给了我们足够经验来体会与自发破缺时空对称性相关的更广泛微妙谱系。让我们重新评估所学到的,特别是关于矢量场的作用。我必须提醒读者这一问题尚未完全解决。因此下面讨论的内容与组织必然比书中其他地方更主观。

在内部对称性情形,情况很清楚。破缺对称生成元与低能 EFT 中的 NG 场之间是一一对应。EFT 本身的构造相当流水线化。所需知道的只是对称破缺模式。如第 8 章所示,寻找 EFT 然后归结为求解有效拉格朗日量中张量耦合的某些线性代数约束。拉格朗日量对 NG 场的泛函依赖完全由对称性固定。

在自发破缺时空对称性情形,我们希望也能同样做。这一愿望正是我在 12.3.2 节已提到的不可知论非线性实现背后的动机。在此框架中,从每个自发破缺对称生成元一个独立的 NG 场开始。抽象群空间中所有生成元的作用按构造彼此独立。然而这导致令人惊讶的观察:最终与无能隙激发耦合的场数目可能低于破缺生成元数。我现在将概述仅根据破缺生成元数目朴素预言的 NG 场数如何被减少的种种机制。这将为 6.1 节描绘并在图 6.1 总结的直观图像增添细微差别。不同机制列于图 13.2。

*对称性的冗余*　局部等价的两个对称性必然导致序参量完全相同的涨落。这是所有机制中最简单也是最重要的,我已把整章第 11 章用于它。其优点在于这种冗余可以在经典对称变换层面检验。不需要特定序参量选择或相应对称破缺模式的知识。例子见 11.3 节。

*序参量涨落的冗余*　沿决策树向下,下一个可能性是某些对称性局部不同,但导致序参量等价的涨落。这种类型的例子是螺旋磁体;细节见例 6.5。这里由于序参量的矢量性质,空间平移与旋转并非平凡冗余。然而由于序参量的特殊空间调制,三个独立破缺对称生成元只导致两种不同涨落类型。这类冗余需要序参量的详细知识,但仍可按 6.3.1 节方法直接探测。

上述两类冗余都由第 12 章标准非线性实现自动考虑。这保证从所开始携带对称性作用的任何场获得一一参数化。然而有时有利的是添加辅助准 NG 场,即使事先已知它们不对应独立物理自由度。我们在 13.3.3 节看到了例子。其中矢量场 $xi^r$ 的非物理性表现在可以用其 EoM 代数消去它。这种程序虽然物理上肯定正确,但在导数展开 LO 以外可能变得极其繁琐。另一种替代方案允许在开始构造有效拉格朗日量之前就代数消去 $xi^r$ [7]。事实上,注意 (13.61) 中的协变导数 $nabla_r pi$ 线性于 $xi_r$ 且其上没有导数。令其为零得到 $xi=nabla pi$,这是 EFT 所有对称性下协变的代数条件。这是 IHC 的一个例子。施加 IHC 把我们带回仅用标量 $pi$ 的伽利略对称性非线性实现。然而伽利略推动下的不变性仍自动实现。伽利略不变拉格朗日量可以用相同构件 (13.61) 构造,同时手动仅施加空间旋转不变性。后者可用标准张量方法保证。

非相对论超流体中的辅助场 $xi^r$ 与伽利略推动相关联。在这一具体情形中,相应准 NG 模式显然是非物理的。不过似乎普遍成立的是:没有观测到的单粒子 NG 态以推动为唯一相关破缺对称性。奇怪的是,推动的 Goldstone 定理可以由连续谱中的态而非稳定玻色准粒子饱和,如费米液体中那样 [8,9]。文献 [10] 提出了一类数学一致、具有起源于推动对称性的 NG 玻色子的 EFT。

用 EoM 或 IHC 消去辅助矢量场必须导致具有相同泛函形式的 EFT。唯一差别可能在于有效耦合的识别,但这些通常随后通过把 EFT 预言与选定可观测量匹配来确定。这使两种方法完全等价。使用经典 EoM(或一般地在圈级把辅助场积分掉)的优点是物理透明。另一方面,IHC 通常在技术上更简单。缺点是没有找到合适 IHC 的通用算法。通常必须遵循直觉并结合对具体问题的洞察。关于其中一些陷阱的讨论见 [11]。

*来自次级序参量的有能隙模式*　消去任一类冗余后,我们回到 12.3 节发展的时空对称性标准非线性实现。这里所有场,无论 NG 场 $pi^a$ 还是物质场 $chi^rho$,都描述独立物理自由度。除自发破缺平移对称性的可能 NG 模式外,NG 变量分类为陪集空间 $H_0\/H_((psi_0,0))$ 上的坐标。然而可能存在不同序参量选择导致相同对称破缺模式但不同陪集空间 $H_0\/H_((psi_0,0))$,从而不同数目的 NG 变量。这种可能性源于时空对称性情形中各向同性群 $H_0$、$H_((psi_0,0))$ 与未破缺子群 $H_phi$ 之间的区别。

一个唯象相关的例子是 13.3.2 节讨论的近晶相液晶。(这类相对论例子见 [12]。)让我们归纳推广在那里观察到的情况。假设存在次级序参量,可以在不影响对称破缺模式的情况下从 EFT 中移除。则相应 NG 变量并非破缺对称性所要求存在。同理,谱中相应模式不受对称性保护而获得能隙。

这里构造 EFT 有两种选择。若可以事先识别次级序参量,可以从一开始就丢弃它。所得给定对称破缺模式的最小非线性实现于是只包含真正 NG 场。相应地,EFT 描述的所有模式都无能隙,即真正 NG 玻色子。或者可以从包含次级序参量的非线性实现出发。额外准 NG 场随后是动力学的,与谱中有能隙模式耦合。如果需要,可以通过其 EoM 或施加合适 IHC 消除这些场。

#subhead[例 13.7]

让我们更仔细看近晶相液晶(13.3.2 节)。这里主序参量是 $chevron.l phi(x,t) chevron.r = k bold(n)_0 dot bold(x)$。它破坏不保持由 $bold(n)_0$ 定义的排列轴的旋转。此外它破坏沿 $bold(n)_0$ 的平移连同 $phi(x)$ 的演生平移对称性,保留到“对角”子群。总共有三个自发破缺对称生成元。其中一个对应于 EFT (13.56) 描述的真正 NG 模式。此外有两个有能隙模式,可以视为次级序参量 $chevron.l bold(n)(x) chevron.r = bold(n)_0$ 的涨落。

假设从包含全部三个自由度的 EFT 出发。在向列–近晶相变附近甚至可能是可取的,此时矢量场 $bold(n)(x)$ 激发的模式变为无能隙。但若决定消除有能隙模式,需要协变 IHC。为此注意 (13.53) 中的协变导数 $nabla_r phi$ 在各向同性群 $H_((psi_0,0)) tilde.eq S O(2)$ 作用下分解为单态 $nabla_alpha phi$ 与双重态 $nabla_a phi$。条件 $nabla_a phi=0$ 在近晶相所有对称性下协变,并且对 $pi^a$ 是代数的。用更人性的记号,它等价于 $bold(n) times nabla phi=0$。此 IHC 的解在整体符号外是 $bold(n)=nabla phi \/ |nabla phi|$。

事实上,IHC 能做的不仅是消除不需要的自由度。根据 (13.20),从 MC 形式 $omega_perp$ 部分提取的 NG 场 $pi^a$ 的协变导数,相对于 $H_((psi_0,0))$ 的某个线性表示,完全像物质场那样变换。约束 $nabla_a phi=0$ 可对 $pi^a$ 求解这一事实意味着雅可比矩阵 $partial(nabla_a phi)\/partial pi^b$ 非奇异,至少在参考点 $pi^a=0$ 附近如此。因此可以不把它设为零,而把 $nabla_a phi equiv chi_a$ 当作新场变量取代 EFT 中的 $pi^a$。我们得出结论:有能隙自由度与普通物质场不可区分。这正是它们可以在不破坏破缺对称性非线性实现的情况下从 EFT 中移除的根本原因。同理,破缺对称性不强迫它们保持无能隙也就不足为奇。

同样推理适用于伽利略不变超流体(13.3.3 节)。即使不想从 EFT 中消除辅助场 $xi^r$,仍可以把它换成 $chi equiv xi - nabla pi$。这在伽利略推动下不变,并像线性实现各向同性群 $S O(d)$ 的矢量表示中的物质场那样变换。以下观察是普遍的 [14]:每当一组准 NG 场可以通过施加某些 IHC 从 EFT 中消除时,也可以保留它们并换为一组物质场。从准 NG 场到物质场的改变是非奇异的场重定义。这由 IHC 代数可解保证。

上述三种机制之间的区别关键取决于破坏系统对称性的序参量类型。因此在基于不可知论非线性实现的朴素 EFT 内无法区分这些情景。必须接受 EFT 的某些准 NG 自由度与有能隙态耦合的可能性。在 EFT 内部无法判断这些态是物理的还是仅 EFT 设置的赝象。这提示当时空对称性时,对称破缺模式本身不够限制性。要获得更详细洞察,需要额外低能数据如序参量。进一步讨论见 [15,16]。

*序参量要求的有能隙模式*　到目前为止,不导致独立 NG 自由度的生成元总可以通过检查经典对称变换与序参量识别。有趣的是故事并未结束。有些理论具有与有能隙模式耦合的准 NG 场,而这些模式不能通过丢弃次级序参量来丢弃。例子与更多细节见 [17]。此时仍可用 EoM 或合适选择的 IHC 消除这类场。然而应预期所得最小对称性非线性实现涉及依赖 NG 场导数的广义局域变换。只要坚持仅使用点对称性,就不可能通过约化序参量恢复最小非线性实现。在这个意义上,有能隙模式的存在是以局域序参量描述对称破缺模式所要求的。

上述所有情景(总结于图 13.2)中,IHC 起突出作用。因此重要的是强调它们只是技术工具。我们总可以选择使用基于不可知论非线性实现或第 12 章标准非线性实现的完整 EFT。只需接受 EFT 可能包含某些有能隙模式。这些在足够低能量下当然变得无关。真正 NG 自由度集合由对称破缺模式无歧义固定。

实践中如何选择 IHC 本身是一门艺术。上面举的例子都仁慈地简单。不过有一条根植于 MC 形式表达式 (13.3) 的有用经验法则。即若对易子 $[P_mu,Q_a]$ 包含 $Q_b$,则 NG 场 $pi^a$ 线性且无导数地出现在 MC 形式的 $omega^b$ 分量中。因此似乎可以通过令 $omega^b$(或包含它的 MC 形式分量不可约多重态)为零来消除 $pi^a$。然而这一朴素算法需要进一步条件才能工作 [18],并且敏感依赖于场参数化的确切选择 [19]。因此知道是否选择施加某些 IHC 对理论低能物理没有影响是令人安慰的。

== 13.4 平移不变性的真正破缺

到目前为止我假设无论对称破缺模式如何,低能物理由生活在陪集空间 $H_0\/H_((psi_0,0))$ 上的 EFT 描述。如所见,这适用于序参量在所有时空点的取值位于对称群同一条轨道上的系统。可能存在的任何物质场 $chi^rho$ 随后可以忽略。在本章最后一节,我将简述考虑一般坐标依赖序参量涨落所需的改变。第 12 章发展的时空对称性非线性实现即使在一般情形也仍然有效。这是因为构造并不依赖作为时空函数的序参量,而只依赖代表点 $psi_0 in cal(M)$ 的选择。同理,13.1 节关于 MC 形式与协变导数所说的一切仍适用。

新的复杂之处是现在必须显式把物质场 $chi^rho(x)$ 纳入游戏。它们可能包含未被 $H_0\/H_((psi_0,0))$ 陪集空间探测到的 NG 自由度,即自发破缺平移的自由度。我们面临的挑战是找到使平移 NG 模式存在显然可见的物质场参数化。截至写作本书时,似乎不存在在其他(可能自发破缺的)对称性存在下能完成此任务的通用参数化。因此我只在由无其他特征的序参量破坏时空对称性的最简单情形中勾勒基本思想。

=== 13.4.1 序参量的一维调制

为进一步简化问题,考虑理论中单个实标量场 $phi(x)$,理论在纯时空对称群 $G$ 下不变。这可以是亚里士多德群或包括伽利略群、庞加莱群等推动在内的其扩展。各向同性群 $H_0$ 包含线性作用于时空坐标的变换,即旋转与推动。对任意 $phi_0 in RR$ 选择,各向同性群 $H_((phi_0,0)) tilde.eq H_0$ 使陪集空间 $H_0\/H_((phi_0,0))$ 平凡。没有 NG 变量,唯一自由度即 $phi$ 本身,属于物质类型。

现在假设 VEV $chevron.l phi(x) chevron.r$ 沿空间中某一特定方向变化。为在需要时保持庞加莱(或伽利略)协变性,我将用一个固定类空矢量 $n_mu$ 刻画此优选方向。我们的时空对称破缺序参量于是由单变量函数 $phi$ 定义,使得

#eqn("13.72", $ chevron.l phi(x) chevron.r equiv phi(n dot x) . $)

最终我们希望把 $phi(x)$ 换成体现沿 $n_mu$ 方向平移自发破缺的 NG 场 $pi(x)$。继续之前,让我强调序参量 (13.72) 通常也破坏旋转以及(若存在)洛伦兹或伽利略推动。然而这些从不显式进入我们的设置。对标量场,我们已知空间旋转与推动都是第 11 章意义上的后继对称性。因此它们的非线性实现将自动由同一 NG 场 $pi(x)$ 照顾。

让我们从单变量函数的一个纯数学问题开始。我把该变量称为 $z$,以区别于时空或空间坐标 $x^mu$ 与 $x^r$。假设给定函数 $phi(z)$“破坏平移不变性”,即严格单调,$phi'(z) != 0$。我们想以体现平移不变性破缺的方式参数化 $phi(z)$ 的“涨落”。为此把函数图像沿 $z$ 轴局域平移 $pi(z)$。这通过 $phi.alt(z) equiv phi(z - pi(z))$ 唯一定义新函数 $phi.alt(z)$,见图 13.3。由于假定的 $phi(z)$ 严格单调,对固定 $phi(z)$,$pi(z)$ 与 $phi.alt(z)$ 之间的映射是一一对应的。

这个小技巧可以推广到任意 $D$ 维时空,只要 $phi$ 如假设只沿一个特定方向变化。与时空所有其他方向对应的坐标在 $phi.alt$ 与 $pi$ 的映射中起固定参数的作用。于是我假设 (13.72) 中的 $phi(n dot x)$ 是其宗量的严格单调函数。这是沿 $n_mu$ 的平移在每个时空点自发破缺所必需的。标量场 $phi.alt(x)$ 随后可换成由以下隐式定义的 $pi(x)$:

#eqn("13.73", $ phi.alt(x) equiv phi(n dot x - pi(x)) . $)

由 (13.72) 定义的函数 $phi$ 显然依赖坐标选择。例如 $phi(n dot x)$ 与 $phi(n dot x + c)$(任意 $c in RR$)描述同一序参量,只相差沿 $n_mu$ 的坐标平移。这是平移对称破缺的标志。引入 NG 场 $pi(x)$ 使得可以把固定函数 $phi$ 映射到标量场 $phi.alt$。这要求在时空变换(无论是平移、旋转还是推动)下,NG 场变换为

#eqn("13.74", $ pi'(x') = pi(x) + n' dot x' - n dot x . $)

在空间平移的特殊情形 $x -> x + epsilon$,这归结为 $pi'(x+epsilon,t)=pi(x,t)-bold(n) dot epsilon$,其中 $bold(n)$ 是 $n_mu$ 的空间部分。把 NG 场平移常数是自发破缺阿贝尔对称性的典型现象。我们方向正确。

参数化确定后,我们希望构造与所有存在对称性一致的最一般有效作用量。因为最初没有 NG 变量,MC 形式 (13.3) 简化为 $P dot dif x$。这给出平凡时空余标架 $e^(ast mu)=delta_nu^mu dif x^nu$。此外由 (13.17),物质场 $phi.alt$ 的协变导数是平凡的,$nabla_mu phi.alt = delta_mu^nu partial_nu phi.alt$。因此不变作用量可以通过取任意不显式依赖时空坐标的拉格朗日量密度构造。它可以包含 $phi.alt(x)$ 及任意数目导数(包括零)。导数指标应以保持线性实现群 $H_0$ 的方式缩并。对相对论即庞加莱不变理论,任意洛伦兹不变拉格朗日量密度 $L_"eff"[phi.alt]$ 都可以。

看起来我们没有取得多少进展。特别地,到目前为止我们没有了解到有效拉格朗日量可能如何依赖 NG 场 $pi(x)$。然而还有两个要求尚未处理。第一是序参量 (13.72) 至少是 EFT 能量泛函的局部极小。这将约束有效拉格朗日量可能的形式。第二个要求是有一致的幂次计数方案,使我们能判断拉格朗日量中哪些算符最重要。为理解利害所在,最好算一个说明性例子。

=== 13.4.2 案例研究:畴壁的涨落

遵循 [20] 第 5 章,考虑相对论标量场理论模型类

#eqn("13.75", $ L_"eff" = 1/2 (partial_mu phi.alt)^2 - V(phi.alt) , $)

其中 $V(phi.alt)$ 是势函数,为稳定性要求有下界。不妨假设 $min V(phi.alt)=0$。模型的经典 EoM 读作

#eqn("13.76", $ □ phi.alt + (dif V(phi.alt)) / (dif phi.alt) = 0 . $)

假设势至少有简并的极小值。则 EoM 有在极小值之间插值的畴壁(或扭结)解 $phi$。这类解依赖单个空间坐标,我记为 $z$,并在 $z -> plus.minus infinity$ 时趋于势的相应极小值。约化到单变量 $z$ 后,EoM (13.76) 有第一积分 $(1/2)(dif phi.alt \/ dif z)^2 - V(phi.alt)$。对畴壁解,该第一积分为零,因为 $z -> plus.minus infinity$ 时 $phi(z)$ 趋于常数使 $lim_(z->plus.minus infinity) V(phi(z))=0$。这把 EoM 约化为 $phi(z)$ 的如下一阶微分方程,

#eqn("13.77", $ phi'(z) = plus.minus sqrt(2 V(phi(z))) . $)

$phi$ 上的撇号表示对其宗量的导数。

#subhead[例 13.8]

最常见的标量势之一是双阱势,

#eqn("13.78", $ V(phi.alt) equiv (lambda) / 2 (phi.alt^2 - v^2)^2 , $)

其中 $lambda$ 与 $v$ 是正常数。简单计算给出相应畴壁解,在 $phi.alt = plus.minus v$ 的极小之间插值,

#eqn("13.79", $ phi(z) = plus.minus v tanh[sqrt(lambda) v (z - z_0)] . $)

这里 $z_0$ 是积分常数,决定畴壁中心 $phi(z_0)=0$ 的位置。畴壁宽度由 $1\/(sqrt(lambda) v)$ 给出。

另一个唯象上重要的势的例子是

#eqn("13.80", $ V(phi.alt) equiv m^2 v^2 (1 - cos(phi.alt / v)) , $)

其中 $m$ 与 $v$ 是正常数。这例如出现在量子色动力学的低能有效理论 (9.21) 中,当限制到中性 $pi$ 介子时。在此实现中,$m$ 对应 $pi$ 介子质量 $m_pi$,$v$ 对应 $pi$ 介子衰变常数 $f_pi$。势 $V(phi.alt)$ 现在是周期的,极小位于 $phi.alt=2 n pi v$,对任意 $n in ZZ$。连接两个相邻极小的畴壁解是

#eqn("13.81", $ phi(z) = 4 v arctan exp[plus.minus m (z - z_0)] . $)

此情形畴壁宽度由质量参数固定为 $1\/m$。

例 13.8 中两个具体畴壁解都满足我们关于在一维调制的破缺平移序参量的判据。我们最终希望导出畴壁涨落的低能 EFT。朝此目标第一步是使用一般参数化 (13.73),取 $n dot x=z$。势项 (13.75) 随后可用 (13.77) 消除,拉格朗日量变为

#eqn("13.82", $ L_"eff" = [phi'(z - pi)]^2 [1/2 (partial_mu pi)^2 - (1 - partial_z pi)] . $)

$1 - partial_z pi$ 部分对作用量的贡献只是边界项,与 $pi(x)$ 的局域变化无关。即 $integral dif z [phi'(z-pi)]^2 (1-partial_z pi) = integral_(tilde(z)_-)^(tilde(z)_+) dif tilde(z) [phi'(tilde(z))]^2$,其中 $tilde(z) equiv z - pi(x)$,$tilde(z)_plus.minus equiv lim_(z->plus.minus infinity) tilde(z)$。丢弃这一贡献,剩下如下有效作用量 [16]

#eqn("13.83", $ S_"eff"{pi} = 1/2 integral dif^D x [phi'(z - pi(x))]^2 [partial_mu pi(x)]^2 . $)

EFT (13.83) 显然如我们所愿描述导数耦合的 NG 场 $pi(x)$。然而由于畴壁背景 $phi(z)$ 的显式出现,它仍不令人完全满意。甚至不清楚 EFT 的准粒子谱是什么。为此利用线性化于 NG 场的 EoM,

#eqn("13.84", $ □ pi(x) - (2 phi''(z)) / (phi'(z)) partial_z pi(x) approx 0 , $)

其中符号 $approx$ 表示线性近似。方便地切换到序参量的线性涨落,$chi(x) equiv phi.alt(x) - phi(z)$。线性化 EoM (13.84) 于是变换为

#eqn("13.85", $ □ chi(x) + (phi'''(z)) / (phi'(z)) chi(x) approx 0 , quad chi(x) approx -phi'(z) pi(x) . $)

作为简单检验,注意畴壁解满足 $phi'''\/phi' = dif^2 V(phi)\/dif phi^2$。式 (13.85) 随后直接把拉格朗日量 (13.75) 展开到 $chi(x)$ 的二阶即可得到。式 (13.85) 的形式允许对时间与横向空间坐标(统称 $x_perp$)作傅里叶变换。用能量 $E$ 与横向动量 $bold(p)_perp$ 参数化平面波解,

#eqn("13.86", $ chi(bold(x)_perp,z,t) = hat(chi)(z) exp(-i E t + i bold(p)_perp dot bold(x)_perp) , $)

剖面函数 $hat(chi)(z)$ 解一维本征值问题

#eqn("13.87", $ [-partial_z^2 + (phi'''(z)) / (phi'(z))] hat(chi)(z) = (E^2 - p_perp^2) hat(chi)(z) . $)

为体会此方程对单粒子态的 content,让我们回到例 13.8 引入的两个具体势选择。两种情形为简单起见只考虑中心在 $z_0=0$ 的解 $phi(z)$。

#subhead[例 13.9]

对双阱势及相应畴壁解 (13.79),$phi'''(z)\/phi'(z) = 2 lambda v^2 [2 - 3 upright("sech")^2(sqrt(lambda) v z)]$。引入无量纲坐标 $Z equiv sqrt(lambda) v z$,把 (13.87) 变为

#eqn("13.88", $ [-partial_Z^2 - 6 / (cosh^2 Z)] hat(chi)(Z) = ((E^2 - p_perp^2) / (lambda v^2) - 4) hat(chi)(Z) . $)

左边算符是 Pöschl–Teller 哈密顿量的特例,$H_n equiv -partial_Z^2 - n(n+1)\/cosh^2 Z$,其中 $n in NN$ 为正整数。该哈密顿量的谱众所周知;参见例如 [21] 第 11 章。有 $n$ 个束缚态,本征值为 $-n^2, -(n-1)^2, dots.c, -1$。谱的连续部分覆盖开区间 $(0,infinity)$。在关心的 $n=2$ 情形,本征值 $-4$ 的基态给出 $E=|bold(p)_perp|$。相应剖面函数为 $hat(chi)(Z) ∝ 1\/cosh^2 Z$。此解在 $z$ 方向局域于畴壁附近。它在横向以无质量相对论色散关系作为平面波传播。$H_2$ 本征值为 $-1$ 的上束缚态给出 $E^2=p_perp^2+3 lambda v^2$。其剖面函数为 $hat(chi)(Z) ∝ sinh Z \/ cosh^2 Z$。此解也局域于畴壁并只在横向传播,但具有非零质量 $sqrt(3 lambda) v$。最后,Pöschl–Teller 哈密顿量谱的连续部分可用动量变量 $p_z$ 参数化,使得 $z -> plus.minus infinity$ 时 $hat(chi)(z) ∝ exp(i p_z z)$。相应能量为 $E^2=p_perp^2+p_z^2+4 lambda v^2$。这描述在整空间传播的畴壁离域涨落。它们具有质量为 $2 sqrt(lambda) v$ 的相对论色散关系。

对余弦势及其畴壁解 (13.81),$phi'''(z)\/phi'(z)=m^2[1-2 upright("sech")^2(m z)]$。用无量纲坐标 $Z equiv m z$,本征值问题 (13.87) 变为

#eqn("13.89", $ [-partial_Z^2 - 2 / cosh^2 Z] hat(chi)(Z) = ((E^2 - p_perp^2) / m^2 - 1) hat(chi)(Z) . $)

左边又是 Pöschl–Teller 哈密顿量之一 $H_1$。其唯一束缚态剖面函数为 $hat(chi)(Z) ∝ 1\/cosh Z$。这是局域于畴壁、在横向以无质量相对论色散 $E=|bold(p)_perp|$ 传播的态。此 Pöschl–Teller 哈密顿量谱的连续部分再次对应于畴壁的离域涨落。其色散关系为 $E^2=p_perp^2+p_z^2+m^2$。远离畴壁时,它们描述质量 $m$ 的粒子在体空间传播。

现在可以得出一些一般结论。从任何具有简并极小的势 $V(phi.alt)$ 开始,畴壁解都将在 $z$ 方向局域。线性化 EoM (13.84) 总允许平面波解,在横向以无质量色散关系 $E=|bold(p)_perp|$ 传播,且纵向剖面为常数 $hat(pi)(z) ∝ 1$。由 (13.85),这对应于 $hat(chi)(z) ∝ phi'(z)$。此解的存在由自发破缺平移不变性保证。事实上,$hat(pi)(z)$ 为常数表明这正是我们要找的 NG 玻色子。它不在 $z$ 方向传播,因为 $z$ 方向平移完全破缺,因此没有物理动量 $p_z$ 标记单粒子态。NG 模式只沿平移仍未破缺的方向传播。

第二个观察是存在在体空间传播的类平面波解连续谱。远离畴壁处 $phi(z)$ 趋于 $V(phi.alt)$ 的极小值 $phi_0$,这些是简单平面波 $hat(chi)(z) ∝ exp(i p_z z)$。它们具有平方质量为 $V''(phi_0)$ 的相对论色散关系。事实上,把拉格朗日量 (13.75) 在均匀解 $chevron.l phi.alt(x) chevron.r = phi_0$ 附近展开就能猜到这一点。除 NG 模式与体平面波连续谱外,方程 (13.85) 还可能有局域于畴壁、只在横向传播的其他解。这些对应于 (13.87) 左边一维哈密顿量的激发束缚态。这类沿畴壁传播的有质量激发的存在取决于势 $V(phi.alt)$ 的具体选择。

先验并不明显为什么 $hat(pi)(z) ∝ 1$ 的 NG 模式必然是最低激发,即为什么畴壁解稳定。为理解这一点,不妨设 $phi.alt(x)$ 在 $z$ 方向单调,并通过配方从下方估计其能量,

#eqn("13.90", $ &integral dif^(d-1) x_perp dif z [1/2 (partial_0 phi.alt)^2 + 1/2 (nabla_perp phi.alt)^2 + 1/2 (partial_z phi.alt)^2 + V(phi.alt)] \ &= integral dif^(d-1) x_perp dif z [1/2 (partial_0 phi.alt)^2 + 1/2 (nabla_perp phi.alt)^2 + 1/2 (phi.alt' minus.plus sqrt(2 V(phi.alt)))^2 plus.minus phi.alt' sqrt(2 V(phi.alt))] \ &>= integral dif^(d-1) x_perp integral_(phi.alt_-)^(phi.alt_+) dif phi.alt sqrt(2 V(phi.alt)) , $)

其中 $phi.alt_plus.minus equiv lim_(z->plus.minus infinity) phi.alt(x)$。这一估计称为 Bogomolny 界,表明满足 (13.77) 的静态解在 $z -> plus.minus infinity$ 固定边界条件的场构型类中使单位横向体积的能量极小。

我们发现 EFT (13.83) 不可避免地同时描述平移 NG 玻色子与特定有能隙激发。鉴于 (13.83) 通过场重定义等价于原模型 (13.75),这不足为奇。人们可能天真地预期仅含 NG 模式的 EFT 可以通过对 $z$ 积分提取。毕竟我们发现 $pi(x)$ 的 NG 解完全与 $z$ 无关。然而插入 $z$ 无关的 $pi(bold(x)_perp,t)$ 使得可以在 $phi'(z-pi)$ 中平移 $z$ 坐标,从而把 (13.83) 约化为

#eqn("13.91", $ S_"eff"{pi} = 1/2 integral dif z [phi'(z)]^2 integral dif^(d-1) x_perp dif t [(partial_0 pi)^2 - (nabla_perp pi)^2] . $)

这是描述畴壁上自由表面波的非相互作用理论。我们得出结论:EFT (13.83) 中 NG 模式之间的所有相互作用都由有能隙模式媒介。

把 NG 模式与有能隙激发 disentangle 的问题与用导数展开组织 EFT 贡献的能力有关。此外到目前为止我们被迫使用源自所选模型势 $V(phi.alt)$ 的特定畴壁解 $phi(z)$。我们更希望得到模型无关的 EFT,其中基态稳定性与幂次计数的存在仅充当约束。现在我将在一个受 8.2 节背景规范不变性方法启发的框架中联合处理这些问题。

=== 13.4.3 来自背景规范不变性的有效作用量

使用背景规范方法导出自发破缺平移的 EFT 这一思想已在多个背景中使用,包括暴胀宇宙学 [22] 与超导 [23]。这里我将 loosely 遵循 [16] 的阐述。我们寻找 $z$ 方向自发破缺平移的 NG 模式的有效作用量 $S_"eff"{pi}$。本着 8.2 节的精神,先通过添加一组背景规范场把物理对称性提升为局域不变性。局域化时空平移导致时空微分同胚群。相应背景场的确切选择受物理对称性与场内容约束。对相对论标量场理论,可以用时空度规 $g_(mu nu)(x)$ 使规范作用量 $S_"eff"{pi,g}$ 微分同胚不变。

度规在时空流形微分同胚 $x^mu -> x'^mu(x) equiv x^mu + epsilon^mu(x)$ 下的变换由逆微分同胚的推前给出;参见附录 A.3.1。这必须辅以 NG 场 $pi(x)$ 的变换规则。为保持标量场 $phi.alt(x)$ 与固定函数 $phi(z)$ 之间的关系 $phi.alt(x)=phi(z-pi(x))$,$pi(x)$ 应变换为

#eqn("13.92", $ pi'(x') = pi(x) + epsilon^z(x) . $)

现在可以通过选择微分同胚 $epsilon^mu(x) = -delta_z^mu pi(x)$ 消除 NG 场。稍滥用记号,我把此操作记为 $T_(-pi)$。这把作用量约化为 $S_"eff"{pi,g}=S_"eff"{0,T_(-pi) g}$。作用量对复合规范场 $(T_(-pi) g)_(mu nu)$ 的依赖受固定点 $pi=0$ 的剩余微分同胚群不变性约束。这些是(可能依赖 $z$ 的) $(D-1)$ 维微分同胚且 $epsilon^z(x)=0$。一旦找到最一般允许作用量 $S_"eff"{0,T_(-pi) g}$,平坦闵可夫斯基时空中的 EFT 可通过把 $g_(mu nu)(x)$ 设为闵可夫斯基度规恢复。

为约束 $S_"eff"{0,T_(-pi) g}$ 的形式,方便地把 $z$ 坐标与其他时空坐标分离。我用小写 Fraktur 指标 $m,n,dots.c$ 表示后者。使用度规的逆 $g^(mu nu)(x)$ 而不是 $g_(mu nu)(x)$ 本身也更实际。度规在微分同胚下的变换随后分解为

#eqn("13.93", $ g'^(m n) &= g^(a b)(delta_a^m + partial_a epsilon^m)(delta_b^n + partial_b epsilon^n) + g^(a z)(delta_a^m + partial_a epsilon^m) partial_z epsilon^n \ &quad + g^(z b) partial_z epsilon^m (delta_b^n + partial_b epsilon^n) + g^(z z) partial_z epsilon^m partial_z epsilon^n, \ g'^(m z) &= g^(a b)(delta_a^m + partial_a epsilon^m) partial_b epsilon^z + g^(a z)(delta_a^m + partial_a epsilon^m)(1 + partial_z epsilon^z) \ &quad + g^(z b) partial_z epsilon^m partial_b epsilon^z + g^(z z) partial_z epsilon^m (1 + partial_z epsilon^z), \ g'^(z z) &= g^(a b) partial_a epsilon^z partial_b epsilon^z + g^(a z) partial_a epsilon^z (1 + partial_z epsilon^z) \ &quad + g^(z b)(1 + partial_z epsilon^z) partial_b epsilon^z + g^(z z)(1 + partial_z epsilon^z)^2 . $)

为简洁起见我省略了 $g^(mu nu)(x)$ 与 $g'^(mu nu)(x')$ 的宗量 $x$ 与 $x'$。$g^(z m)$ 的变换规则类似于 $g^(m z)$。

在 $epsilon^z(x)=0$ 的受限 $(D-1)$ 维微分同胚下,$g^(z z)(x)$ 像标量一样行为,$g'^(z z)(x')=g^(z z)(x)$。另一方面,$g'^(m z)=g^(alpha z)(delta_alpha^m + partial_alpha epsilon^m)$ 同时依赖 $g^(m z)$ 与 $g^(z z)$。最后,$g'^(m n)=g^(alpha beta)(delta_alpha^m+partial_alpha epsilon^m)(delta_beta^n+partial_beta epsilon^n)$ 依赖所有 $g^(m n), g^(m z), g^(z n)$ 与 $g^(z z)$。这提示我们构造微分同胚不变作用量的主要构件将是

#eqn("13.94", $ (T_(-pi) g)^(z z) &= g^(a b) partial_a pi partial_b pi - 2 g^(a z) partial_a pi (1 - partial_z pi) + g^(z z)(1 - partial_z pi)^2 \ &= g^(z z) - 2 g^(z alpha) partial_alpha pi + g^(alpha beta) partial_alpha pi partial_beta pi , $)

其中 $(T_(-pi) g)^(z z)$ 的宗量为 $tilde(x)^mu equiv x^mu - delta_z^mu pi(x)$。$tilde(x)^mu$ 的 $z$ 分量即 $tilde(z) equiv z - pi(x)$,本身在时空微分同胚下不变,因此可以无限制地出现在有效作用量中。最后,有效作用量也可以包含 $(T_(-pi) g)^(m z)$ 与 $(T_(-pi) g)^(m n)$。这些不是标量,因此只能通过更高导数张量如黎曼曲率张量进入。允许的几何结构讨论见 [22] 附录 A。就我们的目的而言,主要结论是有效作用量在低能主导的部分将包含在

#eqn("13.95", $ S_"eff"{pi,g} &= integral dif^D tilde(x) "vol"(T_(-pi) g)(tilde(x)) f(tilde(z), (T_(-pi) g)^(z z)(tilde(x))) \ &= integral dif^D x "vol"(g)(x) f(z - pi(x), (T_(-pi) g)^(z z)(tilde(x))) . $)

这里 $f$ 是两个变量的一般光滑函数。对于(类时)洛伦兹号差度规,体积测度 $"vol"(g)$ 等于 $sqrt((-1)^d det g)$;参见附录 A.7.2。

#subhead[例 13.10]

用具体选择 $f(u,v) equiv (1/2)[phi'(u)]^2 (v - 1)$ 并随后回到平坦闵可夫斯基时空,给出

#eqn("13.96", $ S_"eff"{pi} = 1/2 integral dif^D x [phi'(z - pi)]^2 [(partial_mu pi)^2 - 2(1 - partial_z pi)] . $)

这重现了先前的模型结果 (13.82)。

使用组合 $(T_(-pi) g)^(z z) + 1$ 更容易对 NG 场导数作系统展开,它在平坦时空极限趋于 $2 partial_z pi + (partial_mu pi)^2$。这提示把 (13.95) 中函数 $f(u,v)$ 按 $v+1$ 的幂展开。在 $v+1$ 因而在导数的二阶以内,有 $f(u,v)=c_0(u)+c_1(u)(v+1)+c_2(u)(v+1)^2+dots.c$,这转化为闵可夫斯基时空作用量

#eqn("13.97", $ S_"eff"{pi} = integral dif^D x {c_0(z-pi) + c_1(z-pi)[2 partial_z pi + (partial_mu pi)^2] + c_2(z-pi)[2 partial_z pi + (partial_mu pi)^2]^2 + dots.c} . $)

这就是我们一直在寻找的低能 EFT。还需阐明函数 $c_i(z-pi)$ 的一致性约束。为此把 (13.97) 中拉格朗日量展开到 NG 场的二阶,

#eqn("13.98", $ L_"eff"[pi] = c_0(z) + [-c_0'(z) + 2 c_1(z) partial_z] pi + 1/2 [c_0''(z) - 2 c_1'(z) partial_z] pi^2 + c_1(z)(partial_mu pi)^2 + 4 c_2(z)(partial_z pi)^2 + dots.c . $)

体稳定性要求没有线性于 $pi$ 的项。这导致约束

#eqn("13.99", $ c_0'(z) + 2 c_1'(z) = 0 . $)

事实上甚至可以要求 $c_0(z)+2 c_1(z)=0$,因为 $c_0(z)$ 的任何常数偏移都可从 (13.97) 中丢弃。例 13.10 中对 $f(u,v)$ 的选择确实满足这一更强关系,其中 $c_0(u)=-[phi'(u)]^2$ 且 $c_1(u)=(1/2)[phi'(u)]^2$。有了约束 (13.99),(13.98) 第二行第一项自动消失,拉格朗日量除表面项外归结为 $c_1(z)(partial_mu pi)^2 + 4 c_2(z)(partial_z pi)^2$。因此相应能量泛函有下界的必要条件(虽不必然充分)是

#eqn("13.100", $ c_1(z) >= 0 quad "且" quad c_1(z) >= 4 c_2(z) quad "对任意" z in RR . $)

到目前为止我没有对剖面函数 $c_i(z)$ 作任何具体选择或性质假设。有效作用量 (13.97) 定义相对论系统中 $z$ 方向自发破缺平移 NG 模式的一般 EFT。特别地,(13.97) 中函数 $c_i(z)$ 不必来自如畴壁等拓扑非平凡背景。然而若情况确实如此,我们预期它们在 $z$ 方向局域于有限范围。NG 模式随后将对应于表面波并只沿横向传播。我现在想利用一般 EFT (13.95) 对非相互作用近似 (13.91) 之外的这些表面波物理有所阐明。为此切换到 $tilde(x)^mu$ 坐标较方便。即 $pi(x)$ 衡量畴壁在 $z$ 方向由局域涨落引起的位移。几何上,畴壁的动力学状态因此可视为 $RR^D$ 中由 $tilde(z)$ 常数值定义的双曲面。

用简写 $tilde(g) equiv T_(-pi) g$,这个 $D$ 维度规的行列式可以分解为 $det tilde(g) = (tilde(g)^(z z))^(-1) det tilde(g)_perp$。这里 $tilde(g)_(m n)$ 是 $tilde(g)_(mu nu)$ 到 $x^m$ 的 $(D-1)$ 维空间的投影,正是体洛伦兹度规在 $RR^D$ 中诱导的畴壁上度规。$det tilde(g)$ 的分解来自分块矩阵的数学性质 [24]。把这一观察与约束 $c_0(z)+2 c_1(z)=0$ 结合,把 (13.95) 第一行变为

#eqn("13.101", $ S_"eff"{pi,g} = integral dif^D tilde(x) "vol"(tilde(g))(tilde(x)) times {c_0(tilde(z)) + (c_0(tilde(z))) / 8 + c_2(tilde(z))[tilde(g)^(z z)(tilde(x)) + 1]^2 + dots.c} . $)

到目前为止,除了在 $tilde(g)^(z z)+1$ 中幂展开的截断外,这是 (13.95) 的精确改写。现在取平坦时空极限。同时限制到场与 $tilde(z)$ 坐标无关,这适合 NG 模式。这使得对 $tilde(z)$ 的积分可以独立于 NG 场进行。我们于是得到畴壁上表面波的有效 $(D-1)$ 维理论,除高阶修正外具有形式

#eqn("13.102", $ S_"eff" = integral dif z c_0(z) integral dif^(d-1) x_perp dif t "vol"(tilde(g))(bold(x)_perp,t) + dots.c . $)

在此近似中,畴壁涨落的 EFT 完全几何化,由诱导度规固定,

#eqn("13.103", $ tilde(g)_(m n) = g_(m n) - partial_m pi partial_n pi, quad "vol"(tilde(g)) = sqrt(1 - g^(m n) partial_m pi partial_n pi) . $)

$"vol"(tilde(g))$ 的表达式来自矩阵行列式的所谓 Weinstein–Aronszajn 恒等式。读者可能认出这是我们在 10.3.1 节遇到的 Dirac–Born–Infeld(DBI) 理论。畴壁剖面剩下的全部只是 (13.102) 中的整体 prefactor。

#subhead[例 13.11]

Prefactor $integral dif z c_0(z)$ 除整体符号外衡量单位横向体积的畴壁能量,即其表面张力。对模型类 (13.75),它等于 $-integral dif z [phi'(z)]^2$;另见 (13.90)。对具有畴壁解 (13.79) 的双阱势,这给出 $-(4/3) sqrt(lambda) v^3$。对具有相应畴壁 (13.81) 的余弦势,类似地得到 $-8 m^2 v$。

$(D-1)$ 维理论 (13.102) 显然只描述我们想要的 NG 模式;13.4.2 节找到的有能隙模式消失了。代价是 $D$ 维洛伦兹对称性现在以超出我们时空对称性范式的非平凡方式实现;参见 (10.50)。

所有在 $D$ 维体空间中传播的模式都有能隙这一事实对 EFT (13.102) 的有效性至关重要。有些物理系统中体模式自然无能隙,例如两种不混溶超流体被界面分隔时。这时把体模式积分掉使界面上表面波的 EFT 非局域。这导致表面模式的分式幂色散关系 $E(p) ∝ |p|^(3\/2)$。从 EFT 角度详细讨论见 [25]。

=== 13.4.4 其他可能应用

讨论空间平移自发破缺时,我故意只勾勒一般方法然后聚焦特定类型系统来说明。不过该设置还有若干自然、物理动机的修改或推广。现在至少简要提及一些可能途径。

*序参量的周期调制*　数学上最简单修改是单个无其他特征实序参量,其剖面 $phi(z)$ 或 $c_0(z)$ 在空间非局域。最有趣情形是 $phi(z)$ 为 $z$ 的周期函数。此时物理定性改变。线性涨落的本征值问题 (13.87) 没有束缚态。相反其连续谱具有能带结构。仍应有自发破缺平移的 NG 模式,但它将采取晶格背景 $phi(z)$ 上声波(声子)的形式。在 $phi(z)$ 由彼此远离的局域扭结组成的极限,$z$ 方向声传播来自局域在各扭结上态之间的隧穿。

低低声子激发色散关系的详细结构同样有趣。即空间旋转自发破缺禁止 (13.97) 中的 $c_1$ 项。结果有效拉格朗日量的导数展开从纵向导数 $partial_z$ 二阶开始,但横向梯度 $nabla_perp$ 四阶开始 [16]。我们已在近晶相液晶中看到同样行为(13.3.2 节),我将在第 15 章回到其物理蕴含。

*其他时空对称性*　另一个自然可能是考虑在一维空间调制的实序参量系统,但时空对称性不同于庞加莱。这尤其适用于任何凝聚态系统。只要有具体微观模型,分析沿 13.4.2 节相同步骤进行。不过也可以采用 13.4.3 节基于背景规范不变性的模型无关方法。这要求把理论耦合到合适时空几何。基本讨论见 [16] 附录 A。关于非洛伦兹几何更完整(数学上也更高级)的综述见 [26]。

*额外自由度*　可能还希望研究平移不变性自发破缺与其他(可能内部)破缺对称性并存。所需场参数化随后遵循 12.3 节一般标准非线性实现并结合 13.4.1 节式的平移 NG 场识别。背景规范不变性方法可能再次有帮助。然而其应用依赖我们通过添加合适背景规范场同时规范所有相关对称性的能力。若无进一步限定,这先验没有保证。最后,也有时空平移在多个方向自发破缺的物理系统。此时 13.4.1 节背后的想法在拥有足够多数目场以唯一参数化序参量涨落的条件下仍可能适用。

#figcetz("13.1", [向列相与近晶-A 相有序的示意图。向列相由相互排列的无向棒组成,位置无序;近晶-A 中棒进一步组织成层。], fig_13_1())
#figcetz("13.2", [使与无能隙真正 NG 模式耦合的物理 NG 场数低于陪集空间生成元数的各种机制。], fig_13_2())
#figcetz("13.3", [严格单调函数 $phi(z)$ 涨落的两种参数化。], fig_13_3())

== 参考文献

#refs[
#ref(1)[Y. Togawa, Y. Kousaka, K. Inoue, J.i. Kishine, J. Phys. Soc. Jpn. 85, 112001 (2016). https://doi.org/10.7566/JPSJ.85.112001]
#ref(2)[A. Schmitt, *Introduction to Superfluidity: Field-theoretical Approach and Applications*. Lecture Notes in Physics, vol. 888 (Springer, Berlin, 2015). https://doi.org/10.1007/978-3-319-07947-9]
#ref(3)[D.T. Son, https://arxiv.org/abs/hep-ph/0204199]
#ref(4)[P.G. de Gennes, J. Prost, *The Physics of Liquid Crystals* (Clarendon Press, Oxford, 1993)]
#ref(5)[L. Radzihovsky, T.C. Lubensky, Phys. Rev. E83, 051701 (2011). https://doi.org/10.1103/PhysRevE.83.051701]
#ref(6)[P.M. Chaikin, T.C. Lubensky, *Principles of Condensed Matter Physics* (Cambridge University Press, Cambridge, 1995). https://doi.org/10.1017/CBO9780511813467]
#ref(7)[E. Ivanov, V.I. Ogievetsky, Theor. Math. Phys. 25, 1050 (1975). https://doi.org/10.1007/BF01028947]
#ref(8)[I.Z. Rothstein, P. Shrivastava, J. High Energy Phys. 05, 014 (2018). https://doi.org/10.1007/JHEP05(2018)014]
#ref(9)[L. Alberte, A. Nicolis, J. High Energy Phys. 07, 076 (2020). https://doi.org/10.1007/JHEP07(2020)076]
#ref(10)[A. Nicolis, R. Penco, F. Piazza, R. Rattazzi, J. High Energy Phys. 06, 155 (2015). https://doi.org/10.1007/JHEP06(2015)155]
#ref(11)[B. Finelli, J. High Energy Phys. 03, 075 (2020). https://doi.org/10.1007/JHEP03(2020)075]
#ref(12)[I. Kharuk, A. Shkerin, Phys. Rev. D98, 125016 (2018). https://doi.org/10.1103/PhysRevD.98.125016]
#ref(13)[T. Hayata, Y. Hidaka, Phys. Rev. D91, 056006 (2015). https://doi.org/10.1103/PhysRevD.91.056006]
#ref(14)[T. Brauner, H. Watanabe, Phys. Rev. D89, 085004 (2014). https://doi.org/10.1103/PhysRevD.89.085004]
#ref(15)[A. Nicolis, R. Penco, F. Piazza, R.A. Rosen, J. High Energy Phys. 11, 055 (2013). https://doi.org/10.1007/JHEP11(2013)055]
#ref(16)[Y. Hidaka, T. Noumi, G. Shiu, Phys. Rev. D92, 045020 (2015). https://doi.org/10.1103/PhysRevD.92.045020]
#ref(17)[S. Endlich, A. Nicolis, R. Penco, Phys. Rev. D89, 065006 (2014). https://doi.org/10.1103/PhysRevD.89.065006]
#ref(18)[R. Klein, D. Roest, D. Stefanyszyn, J. High Energy Phys. 10, 051 (2017). https://doi.org/10.1007/JHEP10(2017)051]
#ref(19)[I.N. McArthur, J. High Energy Phys. 11, 140 (2010). https://doi.org/10.1007/JHEP11(2010)140]
#ref(20)[N. Manton, P. Sutcliffe, *Topological Solitons* (Cambridge University Press, Cambridge, 2004). https://doi.org/10.1017/CBO9780511617034]
#ref(21)[K.T. Hecht, *Quantum Mechanics* (Springer-Verlag, New York, 2000). https://doi.org/10.1007/978-1-4612-1272-0]
#ref(22)[C. Cheung, P. Creminelli, A.L. Fitzpatrick, J. Kaplan, L. Senatore, J. High Energy Phys. 03, 014 (2008). https://doi.org/10.1088/1126-6708/2008/03/014]
#ref(23)[K. Samokhin, Phys. Rev. B81, 224507 (2010). https://doi.org/10.1103/PhysRevB.81.224507]
#ref(24)[P.D. Powell, https://arxiv.org/abs/1112.4379]
#ref(25)[H. Watanabe, H. Murayama, Phys. Rev. D89, 101701 (2014). https://doi.org/10.1103/PhysRevD.89.101701]
#ref(26)[E. Bergshoeff, J. Figueroa-O'Farrill, J. Gomis, SciPost Phys. Lect. Notes 69 (2023). https://doi.org/10.21468/SciPostPhysLectNotes.69]
]
