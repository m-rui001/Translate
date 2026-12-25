#import "../template.typ": *
#import "../cetz_figs.typ": *

= 附录A 微分几何基础

本书大部分依赖任何理论物理研究生都熟悉的数学背景，主要是高等微积分与基本群论。然而有些主题通过采取更几何的视角会大大得到阐明。例如，流形上的微分学与黎曼几何为定义自发破缺对称性有效场论的陪集空间性质提供了有用洞察。这在第 7 章讨论。同样，第 8 章算出的破缺内部对称性有效理论分类，通过使用流形上的微分学与 de Rham 上同调要素而大大简化。最后但同样重要，黎曼几何为第 10 章分析 Nambu–Goldstone 玻色子散射提供了实际上方便的语言。

本附录目的是给读者提供跟上本书这些较高级部分所需背景。我尽量使讨论初等，聚焦定性理解而非数学严格性。凡可能处，我论证新概念的必要性并激发其形式定义。这必然使阐述有偏向。我的方法对于熟悉量子场论、想发展高等微积分方法处理生活在流形上的场的人可能自然。不过附录也可独立于本书正文学习。与这里水平相近的更完整微分几何导论见 [1]。寻找对理论物理研究生仍可读的更透彻处理的读者可参阅 [2–4]。

== A.1 光滑流形

微分几何的基本概念是流形。这一抽象历史上源于对非欧几何与曲面几何的研究。形式上，$n$ 维流形 $cal(M)$ 是一个集合，带有可在局部一一映射到 $RR^n$ 的邻近（拓扑）概念。更精确地，假设存在一族数对 ${(U_i, phi_i)}$，其中 $U_i$ 是 $cal(M)$ 的开子集，$phi_i: U_i -> RR^n$ 是同胚（定义为连续、可逆且逆也连续的地图）。借用地图学术语，每个数对 $(U_i,phi_i)$ 称为图卡，所有图卡的集合称为图册。要求每个点 $x in cal(M)$ 至少属于一个集合 $U_i$。点 $phi_i(x) in RR^n$ 对应一个 $n$ 元实数 $x^a$,$a=1,dots.c,n$，称为 $x$ 的坐标。有点不严谨地把 $x in cal(M)$ 与其像 $phi_i(x)$ 甚至坐标 $x^a$ 等同是常见的，我将经常遵循此约定。

把点 $x in cal(M)$ 映射到其坐标既是福也是祸。一方面，坐标允许我们把普通微积分熟悉的结构引入流形。另一方面，可能无法用单个集合 $U_i$ 覆盖整个流形。坐标一般只在 $x$ 的某个邻域局部定义。因此必须能在两组坐标间切换。微分几何第一诫命是：无论我们在流形上构造什么结构，它都必须具有不依赖特定局部坐标选择的内在意义。

#subhead[例 A.1]

$cal(M)=RR^n$ 本身是 $n$ 维流形。它可以用单个坐标图卡 $(U,phi)=(RR^n,"id")$ 覆盖，对应于通常笛卡尔坐标。然而坐标也可以不同选择，这时单个图卡可能不足以覆盖整个 $RR^n$。例如考虑 $RR^2$，用极坐标 $(rho,theta)$ 代替笛卡尔坐标 $(x,y)$。映射

#eqn("A.1", $ (x,y) -> (rho,theta) equiv (sqrt(x^2+y^2), upright("sgn") y arccos(x / sqrt(x^2+y^2))) $)

在 $U=RR^2 without {(x,0) | x <= 0}$ 上连续可逆，使 $U$ 同胚于区域 $(0,+infinity) times (-pi,+pi) subset RR^2$。为覆盖整个平面 $cal(M)=RR^2$，至少还需添加一个图卡。

用局部坐标能做的第一件事是在 $cal(M)$ 上引入微分结构。选图卡 $(U_i,phi_i)$。定义 $U_i$ 上光滑实函数为映射 $f: U_i -> RR$，使 $f ∘ phi_i^(-1)$ 是 $phi_i(U_i) subset RR^n$ 上无限可微函数。当然希望光滑性概念独立于图卡选择。这通过要求任意两个重叠开集 $U_i,U_j$ 之间切换映射 $phi_i ∘ phi_j^(-1)$ 本身无限可微保证。定义在整个流形上的函数 $f: cal(M) -> RR$ 现在称为光滑的，若它在限制到任何单个坐标图卡时光滑。

#subhead[例 A.2]

在 $n$ 球面 $S^n$ 上定义局部坐标的一种方式是通过球极投影，见图 A.1。设想 $S^n$ 实现（嵌入）为 $RR^(n+1)$ 中以原点为中心的单位球面。嵌入由 $(x^1)^2+dots.c+(x^n)^2+z^2=1$ 隐式定义，其中 $(x^1,dots.c,x^n,z)$ 是 $RR^(n+1)$ 中笛卡尔坐标。给定点 $P in S^n$ 然后从北极 $N$ 投影到由 $z=0$ 定义的超平面 $RR^n$。$P$ 的像是点

#eqn("A.2", $ Q equiv (y^1,dots.c,y^n) = (x^1/(1-z), dots.c, x^n/(1-z)) . $)

集合 $(y^1,dots.c,y^n)$ 构成所需 $S^n$ 上局部坐标。这些坐标除北极 $N$ 本身外在整球面上良定义。为覆盖整个球面，需要另一个坐标片。这可通过从南极 $S$ 的类似投影定义。后者把 $P$ 映射到

#eqn("A.3", $ Q' equiv (y'^1,dots.c,y'^n) = (x^1/(1+z), dots.c, x^n/(1+z)) . $)

注意到

#eqn("A.4", $ |y| = (|x|)/(1-z) = sqrt((1+z)/(1-z)), quad |y'| = (|x|)/(1+z) = sqrt((1-z)/(1+z)) , $)

发现两组局部坐标通过反演联系，$y'^a = y^a \/ |y|^2$。这保证两坐标系在其都良定义处即 $S^n$ 去除两极后光滑过渡。

== A.2 流形上的线性结构

现在已知道流形上光滑函数是什么。由于主要目标是发展流形上的微积分，最终希望微分与积分这些函数。为能独立于局部坐标选择做到这一点，需要在流形上添加额外结构。

=== A.2.1 切矢量与矢量场

建立流形上微积分的第一步是定义函数的导数。在带笛卡尔坐标的 $RR^n$ 中，这自然导致偏导数概念。在一般流形 $cal(M)$ 上，没有这样优选的坐标系。出路是推广 $RR^n$ 中方向导数概念。于是对固定点 $x in U_i subset cal(M)$ 与一组系数 $v^1,dots.c,v^n$，定义作用于 $U_i$ 上光滑函数 $f$ 的线性算符 $v$:

#eqn("A.5", $ v = v^a partial/(partial x^a) : quad f -> v[f] equiv v^a (partial(f ∘ phi_i^(-1))) / (partial x^a) |_x . $)

这样的线性算符通常称为 $cal(M)$ 在 $x$ 处的切矢量。相应地，$x$ 处所有切矢量的集合称为 $cal(M)$ 在 $x$ 处的切空间，记作 $T_x cal(M)$。这里强调“切”只是约定。除非把 $cal(M)$ 想象为嵌入高维欧几里得空间的超曲面，否则无法给它字面几何意义。

定义 (A.5) 依赖固定坐标基中的分量 $v^a$,$partial_a equiv partial \/ partial x^a$。然而切矢量概念有独立于特定局部坐标选择的含义。只需记得在局部坐标改变时重新计算矢量分量，如下例所示。

#subhead[例 A.3]

假设通过通常规则 $(x,y)=(rho cos theta, rho sin theta)$ 把 $RR^2$ 中笛卡尔坐标 $x,y$ 换成极坐标 $rho,theta$。切空间的坐标基随后用偏导数链式法则转换，

#eqn("A.6", $ partial_rho = (cos theta) partial_x + (sin theta) partial_y, quad partial_theta = -(rho sin theta) partial_x + (rho cos theta) partial_y . $)

为使矢量 $v$ 独立于局部坐标选择而良定义，其在两坐标系中的分量 $(v^x,v^y)$ 与 $(v^rho,v^theta)$ 必须通过下式联系，

#eqn("A.7", $ v^rho = v^x cos theta + v^y sin theta, quad v^theta = -(v^x)/rho sin theta + (v^y)/rho cos theta . $)

若把 $partial_rho$ 与 $(1\/rho)partial_theta$ 分别当作径向与方位角方向单位矢量，这些结果与初等平面几何所给一致。

一般地，若把局部坐标 $x^a$ 光滑换为 $tilde(x)^a(x)$，新老坐标系中坐标基与矢量分量通过

#eqn("A.8", $ tilde(partial)_a = (partial x^b)/(partial tilde(x)^a) partial_b, quad tilde(v)^a = (partial tilde(x)^a)/(partial x^b) v^b . $)

联系。第一式只是链式法则，后者来自矢量 $v=v^a partial_a = tilde(v)^a tilde(partial)_a$ 独立于坐标选择的要求。注意 $partial tilde(x)^a \/ partial x^b$ 只是简写。若 $x^a$ 与 $tilde(x)^a$ 对应坐标映射 $phi_i,phi_j$，此记号表示 $phi_j ∘ phi_i^(-1)$ 的偏导数在 $phi_i(x) in RR^n$ 处取值。下面我将偶尔不加提醒地使用这种直观记号。

在大多数物理应用中，矢量场比单点 $x in cal(M)$ 处定义的（切）矢量更受关注。就像 $cal(M)$ 上实函数一样，自然要求矢量场随 $x$ 光滑变化。这最容易通过要求局部坐标片中分量 $v^a$ 本身是 $x$ 的光滑函数保证。也可以不指涉特定坐标定义矢量场。于是把它视为矢量族 $v(x) in T_x cal(M)$，使 $v(x)[f]$ 对 $cal(M)$ 上任意光滑“检验函数” $f$ 都是 $x$ 的光滑函数。

有了矢量场概念，简要回到切空间基的选择。在开集 $U_i$ 上定义局部坐标 $x^a$ 后，得到一组同样只在 $U_i$ 上良定义的坐标基场 $partial_a$。不过往往有利于有不受特定坐标片限制或根本不与特定坐标系联系的基。于是定义（局部）标架为定义在某开集 $U subset cal(M)$ 上的一组矢量场 $e_A$,$A=1,dots.c,n$，使得矢量集 ${e_A(x)}_(A=1)^n$ 在任意 $x in U$ 是 $T_x cal(M)$ 的基。任何矢量场随后可用其相对于标架的分量表示，$v(x)=v^A(x)e_A(x)$。我有时会用局部标架代替坐标基场；后者总可视为前者的特例。

把局部标架定义限制到 $cal(M)$ 的开子集并不像看起来那样无害。在整个 $cal(M)$ 上良定义标架的存在依赖 $cal(M)$ 的全局拓扑。即使在像二维球面 $S^2$ 这样简单的流形上，也没有处处非零的光滑矢量场！这是代数拓扑的“毛球定理”；初等讨论见 [1] 的 13.7 节。

第二个提醒是局部标架不只是乔装的坐标基。按基的定义，总可以把标架 $e_A$ 与任意坐标基 $partial_a$ 通过 $e_A=c_A^a partial_a$ 联系，其中 $c_A^a$ 是行列式非零的系数矩阵。然而一般不存在局部坐标 $y^A$,$A=1,dots.c,n$，使 $e_A = partial \/ partial y^A$。正如后面将证明，这只有在对所有 $A,B$ 与 $a$ 满足条件 $e_A[c_B^a]=e_B[c_A^a]$ 时才可能。

=== A.2.2 张量与张量场

一旦知道如何在流形上构造切矢量与矢量场，就能很快构造任意秩张量与张量场。虽然动机可能不如切矢量直接，几类张量对微分几何至关重要。首先，$cal(M)$ 在 $x$ 处的余切空间 $T_x^ast cal(M)$ 定义为 $T_x cal(M)$ 的对偶。其元素称为余切矢量或余矢量，是从 $T_x cal(M)$ 到 $RR$ 的线性映射。$T_x cal(M)$ 上坐标基 $partial_a$ 的对偶是 $T_x^ast cal(M)$ 上对偶坐标基，通常记作 $dif x^a$。因此 $dif x^a(partial_b)=delta_b^a$。任何余矢量对任何矢量的作用随后由线性性给出，可按分量表为

#eqn("A.9", $ omega = omega_a dif x^a, quad v = v^a partial_a quad arrow.r.double quad omega(v) = omega_a v^a, quad omega in T_x^ast cal(M), v in T_x cal(M) . $)

对偶坐标基的记号选择并非偶然。在 $x$ 邻域定义的任意光滑函数 $f$ 通过

#eqn("A.10", $ dif f(v) equiv v[f] = v^a (partial f)/(partial x^a), quad v in T_x cal(M) , $)

产生余矢量 $dif f$。我把 $f$ 当作局部坐标函数简化了记号；参见 （A.5）。按对偶基定义，$v^a=dif x^a(v)$。因此 $dif f=(partial f \/ partial x^a) dif x^a$，推广了普通微积分中函数微分。由此，把局部坐标从 $x^a$ 换为 $tilde(x)^a(x)$ 时，对偶坐标基与余矢量分量变换为

#eqn("A.11", $ dif tilde(x)^a = (partial tilde(x)^a)/(partial x^b) dif x^b, quad tilde(omega)_a = (partial x^b)/(partial tilde(x)^a) omega_b . $)

更高秩张量现在可用 $T_x cal(M)$ 与 $T_x^ast cal(M)$ 的张量积构造。一般地，$x in cal(M)$ 处 $(q,p)$ 型张量是 $(T_x cal(M))^(⊗ q) ⊗ (T_x^ast cal(M))^(⊗ p)$ 的元素。对微分几何与积分微积分特别重要的一类张量通过取 $T_x^ast cal(M)$ 的 $p$ 重反对称张量积得到，其中 $p$ 是正整数。此空间 $Omega_x^p cal(M)$ 的元素称为 $p$-形式，定义 $T_x cal(M)$ 上反对称多线性函数。注意 $Omega_x^1 cal(M)$ 与 $T_x^ast cal(M)$ 重合；余矢量的确认常称为 1-形式。$p$ 个余矢量 $omega_1,dots.c,omega_p$ 的反对称张量积紧凑地记为

#eqn("A.12", $ omega_1 ∧ dots.c ∧ omega_p equiv sum_pi "sgn" pi omega_(pi(1)) ⊗ dots.c ⊗ omega_(pi(p)) , $)

其中求和遍历指标 $1,dots.c,p$ 的所有置换 $pi$。用此记号，可把一般元素 $omega in Omega_x^p cal(M)$ 写在对偶坐标基中为

#eqn("A.13", $ omega = 1/(p!) omega_(a_1 dots.c a_p) dif x^(a_1) ∧ dots.c ∧ dif x^(a_p), quad omega_(a_1 dots.c a_p) = omega(partial_(a_1),dots.c,partial_(a_p)) . $)

$p$-形式分量的表达式是 1-形式关系 $omega_a=omega(partial_a)$ 的直接推广。

方程 (A.12) 不只是有用简写。它可以延拓为对任意次数形式都线性且结合的操作：外积。有了对偶坐标基展开 (A.13)，线性与结合性要求任意两个形式 $omega in Omega_x^p cal(M)$ 与 $sigma in Omega_x^q cal(M)$ 映为 $(p+q)$-形式

#eqn("A.14", $ omega ∧ sigma = 1/(p! q!) omega_(a_1 dots.c a_p) sigma_(b_1 dots.c b_q) dif x^(a_1) ∧ dots.c ∧ dif x^(a_p) ∧ dif x^(b_1) ∧ dots.c ∧ dif x^(b_q) . $)

同样结果也可以用不依赖坐标的方式，通过作用在一组检验矢量 $v_1,dots.c,v_(p+q) in T_x cal(M)$ 上表达，

#eqn("A.15", $ &(omega ∧ sigma)(v_1,dots.c,v_(p+q)) \ &= 1/(p! q!) sum_pi "sgn" pi omega(v_(pi(1)),dots.c,v_(pi(p))) sigma(v_(pi(p+1)),dots.c,v_(pi(p+q))) , $)

其中 $pi$ 现在遍历 $1,dots.c,p+q$ 的置换。形式作为多线性映射的反对称性意味着外积是分次反对易的，

#eqn("A.16", $ omega ∧ sigma = (-1)^(p q) sigma ∧ omega, quad omega in Omega_x^p cal(M), sigma in Omega_x^q cal(M) . $)

装备外积的直和 $⊕_(p=0)^n Omega_x^p cal(M)$ 具有结合代数结构：外（ Grassmann）代数。这里 $Omega_x^0 cal(M)$ 等同于 $RR$，且直和在 $p=n$ 终止；由反对称性，$n$ 维流形上不存在 $p>n$ 的 $p$-形式。

另一个将证明有用的形式操作是内积。它把任意矢量 $v in T_x cal(M)$ 指定线性映射 $iota_v: Omega_x^(p+1) cal(M) -> Omega_x^p cal(M)$，定义为

#eqn("A.17", $ iota_v omega(v_1,dots.c,v_p) equiv omega(v,v_1,dots.c,v_p), quad v_1,dots.c,v_p in T_x cal(M) , $)

对任意 $omega in Omega_x^(p+1) cal(M)$。虽然此定义不依赖坐标，内积分量记号特别简单，相当于用 $v$ 与 $(p+1)$-形式 $omega$ 缩并，$(iota_v omega)_(a_1 dots.c a_p) = v^b omega_(b a_1 dots.c a_p)$。由于形式反对称，内积反对易，即对任意两切矢量 $u,v$ 有 $iota_u ∘ iota_v = -iota_v ∘ iota_u$。此外，固定任意 $v$ 的 $iota_v$ 是 Grassmann 代数的反导子：对任意 $p$-形式 $omega$ 与 $q$-形式 $sigma$ 有

#eqn("A.18", $ iota_v(omega ∧ sigma) = (iota_v omega) ∧ sigma + (-1)^p omega ∧ (iota_v sigma) . $)

事实上，内积性质已完全由要求它是反导子且在 1-形式 $omega$ 上化为 $iota_v omega=omega(v)$ 固定。

到目前为止本小节讨论限于单点 $x in cal(M)$ 处定义的张量。不过完全可以类比由不同点切矢量构造矢量场，构造任意 $(q,p)$ 型张量场。

#subhead[例 A.4]

度规 $g$ 是 $(0,2)$ 型对称张量场，使 $g(x) in T_x^ast cal(M) dot.o T_x^ast cal(M)$ 对任意 $x in cal(M)$ 是正定双线性形式。例如 $RR^n$ 作为欧几里得空间装备度规 $g=delta_(a b) dif x^a ⊗ dif x^b$，其中 $x^a$ 是笛卡尔坐标。度规当然可用 (A.11) 换到任何其他坐标。例如在 $RR^3$ 中可能想换到球坐标 $(r,theta,phi)$，由 $(x,y,z)=(r sin theta cos phi, r sin theta sin phi, r cos theta)$ 定义。度规随后取形式

#eqn("A.19", $ g = dif r ⊗ dif r + r^2 dif theta ⊗ dif theta + r^2 sin^2 theta dif phi ⊗ dif phi . $)

有兴趣的读者将在 A.6 节找到更多关于度规张量的内容。

把 $p$-形式提升为张量场导致微分 $p$-形式概念。就像矢量场，我们有自由选择不同于局部坐标诱导的微分 $p$-形式基。于是（局部）余标架是定义在某开集 $U subset cal(M)$ 上的一组微分 1-形式 $e^(ast A)$，使 1-形式集 ${e^(ast A)(x)}_(A=1)^n$ 在任意 $x in U$ 张成 $Omega_x^1 cal(M)$ 的基。任何标架 $e_A$ 通过要求 $e^(ast A)(e_B)=delta_B^A$ 诱导唯一对偶余标架 $e^(ast A)$（反之亦然）。上面回顾的 $p$-形式所有性质都可立即通过替换 $partial_a -> e_A$、$dif x^a -> e^(ast A)$、$omega_(a_1 dots.c a_p) -> omega_(A_1 dots.c A_p)$ 提升到微分 $p$-形式的标架分量。同样的话适用于任意 $(q,p)$ 型张量场。

#subhead[例 A.5]

用球坐标 $(theta,phi)$ 参数化二维球面 $S^2$。仿照例 A.4，这允许通过把 (A.19) 限制到固定径向变量 $r=1$ 在 $S^2$ 上定义度规，

#eqn("A.20", $ g = dif theta ⊗ dif theta + sin^2 theta dif phi ⊗ dif phi . $)

矢量场

#eqn("A.21", $ e_theta equiv partial_theta, quad e_phi equiv 1/(sin theta) partial_phi $)

随后构成正交归一标架，$g(e_A,e_B)=delta_(A B)$，在良定义处成立。相应对偶余标架是 $e^(ast theta)=dif theta$ 与 $e^(ast phi)=sin theta dif phi$。由这两个 1-形式，自然可构造 2-形式

#eqn("A.22", $ omega = e^(ast theta) ∧ e^(ast phi) = sin theta dif theta ∧ dif phi . $)

人们可能想把标架 $(e_theta,e_phi)$ 视为定义球面上用于积分的面积元。然而正如 A.7 节将解释，流形上的积分用微分形式进行。对二维球面，正是微分 2-形式 (A.22) 承担定义适当面积元的工作。

== A.3 流形之间与之上的映射

A.1 节看到如何定义流形 $cal(M)$ 上光滑函数为从 $cal(M)$ 到 $RR$ 的映射。这一光滑性概念容易推广到两个流形 $cal(M)$ 与 $cal(N)$ 之间的映射。对连续映射 $f: cal(M) -> cal(N)$，总可在 $cal(M)$ 上选图卡 $(U,phi)$，在 $cal(N)$ 上选图卡 $(V,chi)$，使 $f(U) subset V$。映射随后称为光滑的，若 $chi ∘ f ∘ phi^(-1)$ 无限可微。是同胚的光滑映射 $f: cal(M) -> cal(N)$ 称为微分同胚。

=== A.3.1 推前与拉回

流形之间光滑映射自然诱导相应（余）切空间之间线性映射。由于切矢量是作用于局部定义检验函数的微分算符，首先必须检查映射 $f: cal(M) -> cal(N)$ 如何影响后者。从图 A.2 清楚，通过“连接箭头”，任意检验函数 $g: cal(N) -> RR$ 可转为函数 $g ∘ f: cal(M) -> RR$。这足以联系两流形上切矢量。形式上，从切矢量 $v in T_x cal(M)$ 出发，把它映到切矢量 $f_ast v in T_(f(x)) cal(N)$，使

#eqn("A.23", $ f_ast v[g] equiv v[g ∘ f] $)

对 $cal(N)$ 上 $f(x)$ 邻域定义的任意检验函数 $g$ 成立。像 $f_ast v$ 称为 $v$ 被 $f$ 的推前。假设 $cal(M)$ 上 $x$ 邻域有坐标 $x^a$,$cal(N)$ 上 $f(x)$ 邻域有坐标 $y^b$。由链式法则，$x$ 处坐标基矢量映为

#eqn("A.24", $ f_ast (partial/(partial x^a)) = (partial f^b)/(partial x^a) partial/(partial y^b) , $)

其中 $f^b$ 是 $f(x)$ 第 $b$ 坐标的简写。这看起来几乎像变量变换。因此值得强调流形 $cal(M)$ 与 $cal(N)$ 不必有相同维数，故映射 $f$ 不必可逆。

#subhead[例 A.6]

再次考虑带球坐标 $(theta,phi)$ 的二维球面，定义映射 $f: S^2 -> RR^3$ 为自然嵌入，把点 $(theta,phi) in S^2$ 送到 $(x,y,z)=(sin theta cos phi, sin theta sin phi, cos theta) in RR^3$。则 (A.24) 给出

#eqn("A.25", $ f_ast partial_theta &= (cos theta cos phi) partial_x + (cos theta sin phi) partial_y - (sin theta) partial_z, \ f_ast partial_phi &= -(sin theta sin phi) partial_x + (sin theta cos phi) partial_y . $)

这把球面切矢量“实现”为 $RR^3$ 中矢量。同样策略可用于通过把任意光滑流形嵌入更高维欧几里得空间，给其切矢量以字面几何解释。

一旦知道如何联系到 $cal(M)$ 与 $cal(N)$ 的切矢量，便可用余切空间对偶性质对余矢量做同样的事。“连接箭头”策略提示余切空间之间映射方向与 $f_ast$ 相反。于是把 $omega in T_(f(x))^ast cal(N)$ 指定余矢量 $f^ast omega in T_x^ast cal(M)$，使

#eqn("A.26", $ f^ast omega(v) equiv omega(f_ast v) quad "对任意" v in T_x cal(M) . $)

出于显然原因，像 $f^ast omega$ 称为 $omega$ 被 $f$ 的拉回。链式法则告诉我们，来自对偶坐标基的余矢量映为

#eqn("A.27", $ f^ast dif y^b = (partial f^b)/(partial x^a) dif x^a , $)

这看起来又只是变量变换，但实际上远不止于此。

沿着同样推理，可以对任意 $(q,0)$ 型张量定义推前 $f_ast$，对任意 $(0,p)$ 型张量定义拉回 $f^ast$。一般地，对混合 $(q,p)$ 型张量不可能定义二者之一。类似地，一般不能把逐点映射 $f_ast: T_x cal(M) -> T_(f(x)) cal(N)$ 提升为矢量（或张量）场的推前。当两个点 $x_1,x_2 in cal(M)$ 在 $f$ 下有相同像时出现问题。我们的规定 (A.23) 将天真地试图给单点 $f(x_1)=f(x_2)$ 指定两个不同切矢量。拉回不存在此问题，它可从 $(0,p)$ 型张量延拓到任意光滑映射 $f$ 的张量场。

当 $f$ 是微分同胚时，上述两个问题都消失。此情形 $cal(M)$ 与 $cal(N)$ 之间有局部良定义的一一映射。推前 $f_ast$ 是各自切空间之间的同构，拉回 $f^ast$ 是各自余切空间之间的同构。通过组合 $f_ast: T_x cal(M) -> T_(f(x)) cal(N)$ 与 $(f^(-1))^ast: T_x^ast cal(M) -> T_(f(x))^ast cal(N)$，可把 $cal(M)$ 上任意张量（场）映到 $cal(N)$ 上张量（场）。

#subhead[例 A.7]

例 A.4 在 $RR^n$ 上引入欧几里得度规 $g=delta_(a b) dif x^a ⊗ dif x^b$，其中 $x^a$ 是笛卡尔坐标。此度规可被任何通过光滑映射 $f$ 嵌入 $RR^n$ 为超曲面的流形 $cal(M)$ 拉回。$cal(M)$ 上所选局部坐标 $y^a$ 中的诱导度规由 (A.27) 得出，

#eqn("A.28", $ f^ast g = delta_(a b) (partial f^a)/(partial y^c) (partial f^b)/(partial y^d) dif y^c ⊗ dif y^d . $)

这就证明了先前对二维球面上度规使用的表达式 （A.20）。同样方式，可把 $RR^n$ 上定义的任何微分形式拉回到嵌入流形 $cal(M)$。例如二维球面上面积 2-形式 (A.22) 有优雅表示。请读者作为练习检验：(A.22) 可由拉回 $RR^3$ 中 2-形式

#eqn("A.29", $ 1/2 bold(r) dot (partial_a bold(r) times partial_b bold(r)) dif x^a ∧ dif x^b $)

恢复，其中 $bold(r)=(x,y,z)$，点与叉分别表示三维矢量的通常点积与叉积。常用滥用记号把二维球面上面积 2-形式简单用定义 $S^2$ 嵌入 $RR^3$ 的单位三维矢量 $bold(n)$ 替换上面 $bold(r)$ 表示。于是可把 $S^2$ 上面积 2-形式简单写成 $(1\/2) bold(n) dot (dif bold(n) times dif bold(n))$。

=== A.3.2 矢量场的流

A.2.1 节强调切矢量概念除非把流形 $cal(M)$ 嵌入高维欧几里得空间，否则没有字面几何解释。不过可以通过矢量场 $v$ 在 $cal(M)$ 上诱导的流来可视化它。想象流形充满液体，把 $v(x)$ 想成 $x in cal(M)$ 处液体速度。然后可从液体各个粒子的轨迹提取矢量场信息。

现在形式化此概念。需要实参数 $t in RR$ 衡量液体运动“时间”。接着把单个粒子轨迹想成曲线 $gamma: RR -> cal(M)$，满足一阶微分方程

#eqn("A.30", $ (dif f(gamma(t)))/(dif t) = v[f]|_(gamma(t)) $)

对任意检验函数 $f: cal(M) -> RR$ 成立。这只是粒子轨迹与速度关系 $dif gamma^a \/ dif t = v^a(gamma(t))$ 的不依赖坐标版本。通过选择初始条件 $gamma(0)=x$ 并改变 $x in cal(M)$，得到一族轨迹，定义映射 $phi_(v,t): cal(M) -> cal(M)$。用液体类比，$phi_(v,t)(x)$ 是 $t=0$ 时在 $x$ 的粒子在时刻 $t$ 的位置。对光滑矢量场 $v$，流方程 (A.30) 保证有（局部）唯一解。因此固定 $v,t$ 的映射 $phi_(v,t)$ 是 $cal(M)$ 上微分同胚。我们于是可用它把张量从 $cal(M)$ 一点推到另一点。这称为 Lie 输运。

#subhead[例 A.8]

考虑 $RR^2$ 中矢量场 $v=-y partial_x + x partial_y$。流方程 (A.30) 容易求解并给出

#eqn("A.31", $ x(t) = x_0 cos t - y_0 sin t, quad y(t) = x_0 sin t + y_0 cos t , $)

其中 $P_0=(x_0,y_0)$ 是流起点，见图 A.3。由推前定义 (A.23) 或直接由 (A.24)，我们看到 $P_0$ 处坐标基 $(partial_x,partial_y)$ 被输运到

#eqn("A.32", $ phi_(v,t ast) partial_x = (cos t) partial_x + (sin t) partial_y, quad phi_(v,t ast) partial_y = -(sin t) partial_x + (cos t) partial_y $)

在 $P=(x(t),y(t))$ 处。$v$ 生成的流对应于 $RR^2$ 绕原点旋转角 $t$。事实上，通过 $(x,y)=(rho cos theta, rho sin theta)$ 换到极坐标 $(rho,theta)$ 可见 $v=partial_theta$。改变切空间基后，(A.32) 被识别为 $P_0$ 与 $P$ 处坐标基之间的平凡映射，即 $phi_(v,t ast) partial_rho|_(P_0) = partial_rho|_P$ 与 $phi_(v,t ast) partial_theta|_(P_0) = partial_theta|_P$。这是一般规则特例：当 $v$ 是坐标基场之一时，$x$ 处所有坐标基矢量都输运到 $phi_(v,t)(x)$ 处相应坐标基矢量。

作为另一例子，可选 $v=x partial_x + y partial_y$。此情形得到

#eqn("A.33", $ x(t) = x_0 e^t, quad y(t) = y_0 e^t , $)

相应地

#eqn("A.34", $ phi_(v,t ast) partial_x = e^t partial_x, quad phi_(v,t ast) partial_y = e^t partial_y . $)

这是坐标基场生成 Lie 输运的另一说明。只需注意在极坐标中 $v=rho partial_rho = partial_(log rho)$。选择局部坐标 $(log rho,theta)$ 把 (A.34) 重现为 $(partial_(log rho),partial_theta)$ 从 $P_0$ 到 $P$ 的平凡输运。

Lie 输运对在流形上实现对称性起关键作用。事实上，固定 $v$ 改变 $t$ 的映射 $phi_(v,t)$ 构成 $cal(M)$ 上单参数变换群。群结构相当于显然性质

#eqn("A.35", $ phi_(v,t) ∘ phi_(v,s) = phi_(v,t+s), quad phi_(v,0)="id", quad phi_(v,t)^(-1) = phi_(v,-t) . $)

可把它想成 $RR$ 通过 $cal(M)$ 上变换加法群的“表示”。将此概念推广到其他（有限或李）群很直接。形式上，群 $G$ 在 $cal(M)$ 上的作用定义为 $cal(M)$ 上一组微分同胚 $T_g$，尊重 $G$ 的群结构，

#eqn("A.36", $ T_(g_1) ∘ T_(g_2) = T_(g_1 g_2), quad T_e = "id", quad (T_g)^(-1) = T_(g^(-1)), quad g,g_1,g_2 in G . $)

对任意李群 $G$，可限制到特定单参数子群。这由 (A.30) 映为表示 $G$ 相应生成元在 $cal(M)$ 上的矢量场。结合 (A.35)，推出矢量场与 $cal(M)$ 上单参数变换群之间一一对应。

=== A.3.3 Lie 导数

Lie 输运的实际效用由于必须求解流的一组耦合一阶微分方程 (A.30) 而受限。通常更方便考虑张量场在 $v$ 生成的无穷小变换下的变化。这一变化形式化地编码在 Lie 导数中，对给定张量场 $T$ 定义为

#eqn("A.37", $ cal(L)_v T equiv -(dif (phi_(v,t ast) T))/(dif t)|_(t=0) = lim_(epsilon -> 0) (T - phi_(v,epsilon ast) T)/epsilon . $)

整体负号是约定，来自 $(phi_(v,epsilon ast) T)(x)$ 对应于 $T$ 在 $phi_(v,-epsilon)(x)$ 处的值被映射 $phi_(v,epsilon)$ 推到 $x$。

看看这对矢量场如何运作。目前实际地（即使隐含地）依赖局部坐标是方便的。矢量场 $v$ 随后成为线性微分算符。流方程 (A.30) 反过来有 $phi_(v,t)$ 用 $v$ 的（路径有序）指数表示的形式解，隐式给出

#eqn("A.38", $ f(phi_(v,t)(x)) = e^(v t) f(x) . $)

推前定义 (A.23) 现在告诉我们，对任意检验函数 $f$ 与矢量场 $u$,$phi_(v,t ast) u[f] = u[f ∘ phi_(v,t)] = u[e^(v t) f]$。若从 $u(x)$ 出发，这将给出 $phi_(v,t ast) u$ 在 $phi_(v,t)(x)$ 处的值。为找到 $phi_(v,t ast) u$ 在 $x$ 处的值，把 (A.38) 反解为 $f(x)=e^(-v t) f(phi_(v,t)(x))$。这导致

#eqn("A.39", $ phi_(v,t ast) u = e^(-v t) u e^(v t), quad "故" quad cal(L)_v u = [v,u] , $)

其中我引入 $v$ 与 $u$ 作为微分算符的对易子，也称 Lie 括号。这样的对易子只有用局部坐标表达才有意义。然而 (A.37) 定义的 Lie 导数不依赖坐标。因此 Lie 括号也独立于坐标选择而良定义。

暂停思考 Lie 括号的意义。第一，作为形式对易子，它在 $cal(M)$ 上矢量场空间上定义李代数结构。此李代数的 Jacobi 恒等式等价于 Lie 导数的 Leibniz（乘积）法则，

#eqn("A.40", $ cal(L)_u [v,w] = [cal(L)_u v,w] + [v, cal(L)_u w] . $)

如果取特殊矢量场集，它们是李群 $G$ 在 $cal(M)$ 上作用的生成元，会怎样？不意外地发现这些场的 Lie 括号重现 $G$ 的李代数 $frak(g)$。不做形式证明，只展示简单说明性例子。

#subhead[例 A.9]

例 A.8 引入生成 $RR^2$ 绕原点旋转的矢量场。这容易提升到 $RR^3$，那里有绕笛卡尔坐标轴的三个独立旋转，由

#eqn("A.41", $ v_x = y partial_z - z partial_y, quad v_y = z partial_x - x partial_z, quad v_z = x partial_y - y partial_x . $)

生成。它们的 Lie 括号

#eqn("A.42", $ [v_x,v_y] = -v_z, quad [v_y,v_z] = -v_x, quad [v_z,v_x] = -v_y , $)

重现 $RR^3$ 中无穷小旋转李代数 $frak(s o)(3)$。进一步推广到 $RR^n$ 很直接，归结为考虑矢量场集 $v_(a b) equiv x_a partial_b - x_b partial_a$,$a,b=1,dots.c,n$。

第二，有了坐标基，容易给出矢量场 Lie 导数的分量一般表达式，

#eqn("A.43", $ (cal(L)_v u)^a = v^b partial_b u^a - u^b partial_b v^a = v[u^a] - u[v^a] . $)

后一表达式澄清了我在 A.2.1 节末尾关于坐标基场与（局部）标架关系的评论。即坐标基场集 ${partial_a}_(a=1)^n$ 总有消失的 Lie 括号。因此存在局部坐标 $y^A$ 使标架 ${e_A}_(A=1)^n$ 可表为 $e_A=partial \/ partial y^A$ 的必要条件是对所有 $A,B$ 有 $[e_A,e_B]=0$。结果表明该条件也充分；证明见 [5] 第 9 章。

现在回到 Lie 导数一般讨论。利用已对矢量场知道的结果可将其作用于其他张量场。例如取 1-形式 $omega$ 与检验矢量场 $u$。利用拉回定义 (A.26) 连同 (A.38) 的反式，得到

#eqn("A.44", $ (phi_(v,t ast) omega)(phi_(v,t ast) u) = (phi_(v,-t)^ast omega)(phi_(v,t ast) u) = e^(-v t) omega(u) . $)

把 Lie 导数一般定义 (A.37) 与 Leibniz 法则结合立刻导致

#eqn("A.45", $ (cal(L)_v omega)(u) = v[omega(u)] - omega([v,u]) . $)

事实上，同样推理可原封不动应用于任意微分 $p$-形式。对一组检验矢量场 $u_1,dots.c,u_p$，得到

#eqn("A.46", $ (cal(L)_v omega)(u_1,dots.c,u_p) = v[omega(u_1,dots.c,u_p)] - sum_(i=1)^p omega(u_1,dots.c,u_(i-1),[v,u_i],u_(i+1),dots.c,u_p) . $)

对一般 $(q,p)$ 型张量，用坐标基分量更方便。可把张量 $T$ 想成作用在一组检验矢量场与 1-形式上的多线性映射。把 Leibniz 法则与 （A.39）、（A.45） 结合，经过一些运算得到

#eqn("A.47", $ (cal(L)_v T)_(a b dots.c)^(m n dots.c) &= v^l partial_l T_(a b dots.c)^(m n dots.c) + T_(a b dots.c)^(l n dots.c) partial_l v^m + T_(a b dots.c)^(m l dots.c) partial_l v^n + dots.c \ &quad - T_(l b dots.c)^(m n dots.c) partial_a v^l - T_(a l dots.c)^(m n dots.c) partial_b v^l - dots.c . $)

通常把此恒等式延拓到 $(q,p)=(0,0)$ 特殊情形即 $cal(M)$ 上函数。此情形 Lie 导数与先前的方向导数重合，$cal(L)_v f=v[f]$。

结束本节前提及一个有用恒等式，它把微分形式的 Lie 导数与 (A.17) 定义的内积联系起来。对两个矢量场 $u,v$，有

#eqn("A.48", $ cal(L)_u ∘ iota_v - iota_v ∘ cal(L)_u = iota_([u,v]) . $)

这是 Leibniz 法则的另一变体，容易改写为对任意检验 $p$-形式 $omega$ 有 $cal(L)_u(iota_v omega) = iota_([u,v]) omega + iota_v(cal(L)_u omega)$。证明通过结合内积定义 (A.17) 与 (A.46) 进行。

== A.4 外微分

到目前为止我试图或多或少平等对待任意 $(q,p)$ 型张量场。然而正如 A.2.2 节已暗示，在所有这些张量中（微分） $p$-形式有特殊地位。本节将在微分形式 Grassmann 代数上引入新的微分结构。其核心概念是外微分，它是把 $p$-形式转为 $(p+1)$-形式的类导数操作。这一工具对流形上大部分微分与积分 calculus 极为重要。引入外微分有几种方式，在抽象性、优雅性与技术简单性之间平衡不同。虽然似乎没有唯一且直观简单的定义，我至少尝试简要比较不同方法。

考虑微分 $p$-形式 $omega$ 与一组 $p+1$ 个检验矢量场 $v_i$。可定义 $omega$ 的外微分为唯一 $(p+1)$-形式 $dif omega$，使

#eqn("A.49", $ &dif omega(v_1,dots.c,v_(p+1)) = sum_(i=1)^(p+1) (-1)^(i+1) v_i[omega(v_1,dots.c,hat(v)_i,dots.c,v_(p+1))] \ &quad + sum_(i<j) (-1)^(i+j) omega([v_i,v_j], v_1,dots.c,hat(v)_i,dots.c,hat(v)_j,dots.c,v_(p+1)) $)

对任意检验场选择成立，帽子表示省略该宗量。此定义显然独立于局部坐标选择，但不完全直观。因此尝试用简单情形展开其内容。首先对 0-形式即 $cal(M)$ 上函数，(A.49) 简单给出 $dif f(v)=v[f]$。这与先前函数微分定义 (A.10) 一致。其次对 1-形式 $omega$ 与 2-形式 $Omega$ 分别得到

#eqn("A.50", $ dif omega(u,v) &= u[omega(v)] - v[omega(u)] - omega([u,v]), \ dif Omega(u,v,w) &= u[Omega(v,w)] + v[Omega(w,u)] + w[Omega(u,v)] \ &quad - Omega([u,v],w) - Omega([v,w],u) - Omega([w,u],v), $)

对任意检验矢量场 $u,v,w$ 成立。越来越清楚对任意 $p$-形式 $omega$,$dif omega$ 只含两类贡献；(A.49) 中求和确保 $dif omega$ 作为矢量场上多线性映射保持完全反对称。可以证明（见 [6] 第 36 章）,(A.49) 把方向导数概念从函数推广到 $p$-形式。这解释 (A.49) 第一行。其第二行使 $dif omega$ 局域，使 $dif omega(v_1,dots.c,v_(p+1))_x$ 只依赖检验矢量场在点 $x$ 的值，与其导数无关。

从坐标基中选取检验矢量场 $v_i$ 并使用 $p$-形式分量展开 (A.13)，得到

#eqn("A.51", $ dif omega = 1/(p!) (partial_b omega_(a_1 dots.c a_p)) dif x^b ∧ dif x^(a_1) ∧ dots.c ∧ dif x^(a_p) . $)

实践中这是计算微分形式外微分最容易的方式。它使外微分基本性质显然可见，

#eqn("A.52", $ dif^2 omega equiv dif(dif omega) = 0 $)

对任意 $p$-形式 $omega$ 成立。此外它可用作 (A.49) 的替代定义，技术上简单且相当直观。此方法缺点是对象 (A.51) 定义的实际存在性及其独立于局部坐标选择并不显然。证明这一点需要额外努力。

#subhead[例 A.10]

$omega$ 是 0-形式即 $cal(M)$ 上函数情形，$dif omega$ 分量为 $(dif omega)_a=partial_a omega$。这推广普通矢量微积分中 $RR^n$ 函数梯度。另一方面若 $omega$ 是 1-形式，由 (A.51) 立即得到 $dif omega$ 分量

#eqn("A.53", $ (dif omega)_(a b) = partial_a omega_b - partial_b omega_a . $)

这似乎推广 $RR^3$ 中矢量场旋度概念。此解释的麻烦在于 $omega$ 与 $dif omega$ 都不是矢量场。A.6.5 节将看到如何绕过此问题。

像 (A.53) 这样的反对称导数在物理中常见。若 $bold(A)=A_a dif x^a$ 表示电磁场势，则 (A.53) 是对应场强张量 $F=dif A$ 的分量。此情形外微分基本性质 (A.52) 编码电磁场熟悉的 Bianchi 恒等式，

#eqn("A.54", $ partial_c F_(a b) + partial_a F_(b c) + partial_b F_(c a) = 0 . $)

外微分与我们遇到的其他微分形式操作良好互联。例如用坐标定义 (A.51) 容易证明外微分是微分形式 Grassmann 代数的反导子。于是对任意 $p$-形式 $omega$ 与 $q$-形式 $sigma$,

#eqn("A.55", $ dif(omega ∧ sigma) = dif omega ∧ sigma + (-1)^p omega ∧ dif sigma . $)

另一方面，无坐标定义 (A.49) 更容易表明外微分与拉回“对易”，因而与 Lie 导数对易。这意味着对任意光滑映射 $f: cal(M) -> cal(N)$、$cal(N)$ 上微分形式 $omega$ 与矢量场 $v$，有

#eqn("A.56", $ dif(f^ast omega) = f^ast(dif omega), quad dif(cal(L)_v omega) = cal(L)_v(dif omega) . $)

内积、Lie 导数与外微分构成微分形式上三个类导数操作。第一个使形式次数减一，第二个不变，最后增加一。有一个简单恒等式把它们都带到一起，也许由于其内在美通常称为“Cartan 魔法公式”，

#eqn("A.57", $ cal(L)_v = iota_v ∘ dif + dif ∘ iota_v quad "或" quad cal(L)_v omega = iota_v(dif omega) + dif(iota_v omega) , $)

对任意 $p$-形式 $omega$ 与矢量场 $v$ 成立。证明是 (A.49) 无坐标定义、微分形式 Lie 导数 (A.46) 与内积定义 (A.17) 的直接组合。注意 Cartan 魔法公式连同 $dif ∘ dif=0$ 如何立即蕴含 (A.56) 中第二个恒等式。

#subhead[例 A.11]

这里有一个稍高级、与本书主题紧密相关的例子。取李群 $G$ 引入如下对象，称为 Maurer–Cartan（MC）形式，

#eqn("A.58", $ omega equiv -i g^(-1) dif g equiv omega^A Q_A, quad g in G , $)

其中 $Q_A$ 是 $G$ 的李代数 $frak(g)$ 的生成元。为赋予此定义意义，应把 $g in G$ 想成 $G$ 上一组函数，返回 $g$ 在某忠实表示中的矩阵元。本书正文恒等式 （7.30）、（7.31） 保证 $omega$ 取值于李代数 $frak(g)$。因此分量 $omega^A$ 构成 $G$ 上一组良定义 1-形式。

鉴于 $G$ 作为流形的维数等于其李代数维数，1-形式 $omega^A$ 在 $G$ 上提供全局良定义余标架。外微分 $dif omega^A$ 因此应是 $omega^B ∧ omega^C$ 的线性组合。事实上，短计算表明 $dif omega^A$ 用 $omega^B ∧ omega^C$ 表示反映 $G$ 作为李群的代数结构，

#eqn("A.59", $ dif omega &= -i dif g^(-1) ∧ dif g = i g^(-1) dif g ∧ g^(-1) dif g = -i omega ∧ omega , \ dif omega^A &= 1/2 f_(B C)^A omega^B ∧ omega^C , $)

其中 $f_(B C)^A$ 是 $G$ 的结构常数。这称为 MC 方程。

结束外微分快速概述前，顺便提另一种定义外微分的方式。这可能讨好偏好公理化方法的读者。即外微分结果是 Grassmann 代数唯一反导子，在 0-形式上化为普通微分并满足基本性质 （A.52）。对可能偏好更几何定义的读者，还有另一种可能。它与流形上的积分密切相关，我将在 A.7 节回到它。

== A.5 仿射联络

为在流形上发展成熟微分 calculus，必须能够不仅微分函数，还微分矢量与张量场。尽管术语，先前引入的两个“导数”都不适合。第一，Lie 导数 $cal(L)_v$ 实际不具有我们期望导数的性质，因为对 $v$ 不局域。给定张量场 $T$ 在 $x in cal(M)$ 处 $cal(L)_v T$ 的值不仅依赖 $v(x)$，还依赖其导数，由 (A.47) 清楚可见。第二，外微分只对微分形式定义，不对其他张量定义。为对任意类型张量场有良定义导数概念，需要在流形上添加结构。

为看所需结构可能是什么，考虑最简单情形即检验矢量场 $u$。可能想先求其分量 $u^A$ 在所取局部标架 $e_A$ 中，然后取它们沿固定矢量场 $v$ 的方向导数 $v[u^A]$。然而这有问题。标架 $e_A$ 选择任意且可局部改变。这是场论中所谓“规范自由”的特征。$u$ 的方向导数必须是独立于这种“规范选择”的良定义矢量场。$v[u^A]e_A$ 不是，因此 $v[u^A]$ 不能是良定义矢量场的分量。类比物理，问题可通过引入规范场修正。

=== A.5.1 协变导数

现在形式化上述观察。$T_x cal(M)$ 的基 $e_A(x)$ 可被随 $x$ 光滑变化的任意非奇异线性变换改变。在这样的变换下，基矢量与切矢量 $u$ 分量变为

#eqn("A.60", $ tilde(e)_A = e_B (P^(-1))^B_A, quad tilde(u)^A = P^A_B u^B, quad P in G L(n) . $)

群 $G L(n)$ 是我们的规范群；微分几何中通常称结构群。流形 $cal(M)$ 上任意几何良定义对象必须在 (A.60) 型规范变换下不变。场论已知为有良定义场导数概念，需要规范场或规范联络。微分几何中此对象称为仿射联络。在给定标架中，它构成一组 1-形式 $Omega^A_B$。把它们当作取值于矩阵的 1-形式 $Omega$ 的矩阵元，基变换 (A.60) 对仿射联络的作用可紧凑定义为

#eqn("A.61", $ tilde(Omega) = P Omega P^(-1) + P dif P^(-1), quad P in G L(n) . $)

这类似场论熟悉的（非阿贝尔）规范变换。

1-形式族 $Omega^A_B$ 携带一个矢量与一个余矢量标架指标。尽管记号暗示，对象 $e_A ⊗ e^(ast B) ⊗ Omega^A_B$ 不是 $cal(M)$ 上良定义 $(1,2)$ 型张量场。这是 (A.61) 第二项的结果。仿射联络因此与所选局部标架密不可分。

类比场论，现在按分量定义矢量场 $u$ 沿 $v$ 的方向协变导数 $nabla_v u$,

#eqn("A.62", $ (nabla_v u)^A equiv v[u^A] + Omega^A_B(v) u^B . $)

容易检验分量 $(nabla_v u)^A$ 在局部基变换 (A.60) 下像 $u^A$ 一样变换。因此方向协变导数 $nabla_v u equiv (nabla_v u)^A e_A$ 是独立于标架选择的 $cal(M)$ 上良定义矢量场。此外 $nabla_v u$ 对 $v$ 显然线性且局域。因此可把 $v$ 分离出来，只保留编码 $u$ 相对于局部标架变化的张量对象。这通过设 $(nabla_v u)^A = v^B (nabla_(e_B) u)^A equiv v^B (nabla_B u)^A$ 实现，其中

#eqn("A.63", $ (nabla_B u)^A = e_B[u^A] + Gamma_(B C)^A u^C, quad Gamma_(B C)^A equiv Omega^A_C(e_B) = (nabla_B e_C)^A , $)

$Gamma_(B C)^A$ 是 Christoffel 符号。它们独立于 $u$，刻画流形与局部标架的几何。

场论类比允许立即写出任意 $(q,p)$ 型张量场协变导数。不同类型张量按结构群不同表示变换，由作用于矢量的基本表示 (A.60) 诱导。因此可把适当仿射联络表示插入 (A.62) 重用。例如 $(0,0)$ 型张量场即 $cal(M)$ 上函数对局部标架改变无感。这对应 $G L(n)$ 平凡表示。协变导数随后归结为 $nabla_v f=v[f]$。对一般 $(q,p)$ 型张量 $T$ 得到

#eqn("A.64", $ (nabla_v T)_(A B dots.c)^(K L dots.c) &= v[T_(A B dots.c)^(K L dots.c)] + Omega^K_I(v) T_(A B dots.c)^(I L dots.c) + Omega^L_I(v) T_(A B dots.c)^(K I dots.c) + dots.c \ &quad - T_(I B dots.c)^(K L dots.c) Omega^I_A(v) - T_(A I dots.c)^(K L dots.c) Omega^I_B(v) - dots.c . $)

仿照 (A.63)，这也可重写为独立于矢量场 $v$ 的形式，

#eqn("A.65", $ (nabla_C T)_(A B dots.c)^(K L dots.c) &= e_C[T_(A B dots.c)^(K L dots.c)] + Gamma_(C I)^K T_(A B dots.c)^(I L dots.c) + Gamma_(C I)^L T_(A B dots.c)^(K I dots.c) + dots.c \ &quad - T_(I B dots.c)^(K L dots.c) Gamma_(C A)^I - T_(A I dots.c)^(K L dots.c) Gamma_(C B)^I - dots.c . $)

#subhead[例 A.12]

$RR^n$ 中 $e_A$ 自然选择是笛卡尔坐标中的坐标基。此基中可设 $Omega=0$，使 $nabla_v u=v[u^A]e_A$。这表达初等矢量微积分已知事实：$e_A$ 是全局良定义常矢量基。通过 (A.60) 换到另一局部标架 $tilde(e)_A$ 诱导非平凡联络，$tilde(Omega)=P dif P^(-1)$。这刻画新标架在 $RR^n$ 中的“变化”。短运算得到 Christoffel 符号用 $P$ 导数表示，

#eqn("A.66", $ tilde(Gamma)_(B C)^A = -(dif P P^(-1))^A_C (tilde(e)_B) = -(P^(-1))^E_C tilde(e)_B[P^A_E] \ &= -(P^(-1))^D_B (P^(-1))^E_C e_D[P^A_E] = -(P^(-1))^D_B (P^(-1))^E_C partial_D P^A_E . $)

方程 (A.63) 与 (A.65) 随后允许用任意曲线坐标中的分量计算 $RR^n$ 中矢量与张量导数。

=== A.5.2 曲率与挠率

可以进一步增强与场论的类比。其中用规范联络构造相应场强，以规范协变方式编码规范场信息。几何语言中，这导致流形上曲率 2-形式

#eqn("A.67", $ R^A_B equiv dif Omega^A_B + Omega^A_C ∧ Omega^C_B . $)

矩阵元 $R^A_B$ 可组合成单个对象 $R equiv e_A ⊗ e^(ast B) ⊗ R^A_B$。与取值于矩阵的联络 1-形式 $Omega$ 不同，这是 $cal(M)$ 上良定义 $(1,3)$ 型张量场，独立于局部标架选择。因此它携带流形内禀几何信息。曲率 2-形式通过方向协变导数对易子联系：

#eqn("A.68", $ (nabla_u nabla_v w - nabla_v nabla_u w - nabla_([u,v]) w)^A = R^A_B(u,v) w^B , $)

其中 $u,v,w$ 是矢量场。此恒等式直接由协变导数定义 (A.62) 并使用 (A.50) 第一行得出。利用 (A.64)，还可立即推广到任意张量场 $T$ 协变导数对易子，

#eqn("A.69", $ [nabla_u, nabla_v] T - nabla_([u,v]) T)_(A B dots.c)^(K L dots.c) &= R^K_I(u,v) T_(A B dots.c)^(I L dots.c) + dots.c + R^L_I(u,v) T_(A B dots.c)^(K I dots.c) \ &quad - T_(I B dots.c)^(K L dots.c) R^I_A(u,v) - T_(A I dots.c)^(K L dots.c) R^I_B(u,v) - dots.c . $)

仿射联络还产生另一个刻画流形几何的良定义张量场。即对偶余标架 $e^(ast A)$ 的元素在 (A.60) 下像矢量分量一样变换。于是可平行于 (A.62) 定义余标架的协变外微分，

#eqn("A.70", $ T^A equiv dif e^(ast A) + Omega^A_B ∧ e^(ast B) . $)

这称为挠率 2-形式。它是一组 2-形式，其分量在结构群下像矢量变换。因此 $T equiv e_A ⊗ T^A$ 是良定义 $(1,2)$ 型张量。挠率 2-形式满足类似 (A.68) 的恒等式，

#eqn("A.71", $ (nabla_u v - nabla_v u - [u,v])^A = T^A(u,v) . $)

由于 $dif ∘ dif=0$，可能预期通过再取一次（协变）外微分找到曲率与挠率 2-形式约束。事实上基于 （A.67）、（A.70） 定义的短运算导致所谓 Bianchi 恒等式，

#eqn("A.72", $ dif R^A_B + Omega^A_C ∧ R^C_B - R^A_C ∧ Omega^C_B &= 0 , \ dif T^A + Omega^A_B ∧ T^B &= R^A_B ∧ e^(ast B) . $)

#subhead[例 A.13]

使用例 A.11 引入的 MC 形式，可获得李群几何洞察。在李群 $G$ 上引入仿射联络的最简单方式是在 (A.58) 定义余标架 $omega^A$ 中设 $Omega^A_B=0$。定义 (A.67) 随后告诉我们曲率 2-形式消失。然而挠率 2-形式不消失。由定义 (A.70) 与 MC 方程 (A.59)，得到 $T^A=(1/2) f_(B C)^A omega^B ∧ omega^C$，其中 $f_(B C)^A$ 是 $G$ 的结构常数。

但使 $Omega$ 平凡不是唯一可选联络。给定李群 $G$ 上可用结构，例如可尝试

#eqn("A.73", $ lambda(tilde(Omega))^A_B equiv lambda f_(B C)^A omega^C , $)

其中 $lambda in RR$ 是参数。此类联络包括先前平凡情形 $lambda=0$。利用 MC 方程 (A.59)，发现

#eqn("A.74", $ lambda(tilde(R))^A_B &= (lambda/2)(f_(B E)^A f_(C D)^E + lambda f_(E C)^A f_(B D)^E) omega^C ∧ omega^D , \ lambda(tilde(T))^A &= (1/2 - lambda) f_(B C)^A omega^B ∧ omega^C . $)

若不对结构常数 $f_(B C)^A$ 施加任何约束，一般只有回到特殊情形 $lambda=0$ 才能使曲率 2-形式消失。另一方面，可设 $lambda=1\/2$ 使挠率 2-形式消失。然而不能使两个 2-形式同时消失。一般非阿贝尔李群因此作为流形具有非平凡几何。

引入仿射联络的原始动机是照顾任意选择局部标架的自由。这很大程度上是我到目前为止完全用无坐标语言表述本节的原因。不过可以用局部坐标重新表述协变导数、曲率与挠率定义及性质。这使本节一些方程略微简化。于是 (A.65) 中基矢量 $e_C$ 作用变成偏导数，(A.65) 转为

#eqn("A.75", $ (nabla_c T)_(a b dots.c)^(k l dots.c) &= partial_c T_(a b dots.c)^(k l dots.c) + Gamma_(c i)^k T_(a b dots.c)^(i l dots.c) + Gamma_(c i)^l T_(a b dots.c)^(k i dots.c) + dots.c \ &quad - T_(i b dots.c)^(k l dots.c) Gamma_(c a)^i - T_(a i dots.c)^(k l dots.c) Gamma_(c b)^i - dots.c . $)

这里 Christoffel 符号由 (A.63) 的坐标基等价版本定义，

#eqn("A.76", $ Gamma_(b c)^a = (nabla_b partial_c)^a quad "或" quad nabla_b partial_c = Gamma_(b c)^a partial_a . $)

连同 (A.70)，这表明挠率张量对应于坐标基中 Christoffel 符号的反对称部分，

#eqn("A.77", $ Gamma_(b c)^a - Gamma_(c b)^a = (nabla_b partial_c - nabla_c partial_b)^a = T^a(partial_b,partial_c) equiv T_(b c)^a . $)

最后，曲率张量恒等式 (A.68) 左边归结为协变导数简单对易子，因此

#eqn("A.78", $ (nabla_b nabla_c u - nabla_c nabla_b u)^a = R^a_d(partial_b,partial_c) u^d equiv R^a_(d b c) u^d . $)

同样，(A.69) 给出坐标基中任意张量场协变导数对易子，

#eqn("A.79", $ (nabla_c nabla_d T - nabla_d nabla_c T)_(a b dots.c)^(k l dots.c) &= R^k_(i c d) T_(a b dots.c)^(i l dots.c) + R^l_(i c d) T_(a b dots.c)^(k i dots.c) + dots.c \ &quad - T_(i b dots.c)^(k l dots.c) R^i_(a c d) - T_(a i dots.c)^(k l dots.c) R^i_(b c d) - dots.c . $)

== A.6 黎曼几何

到目前为止我对微分几何的阐述很大程度上是非历史的。我有意只引入发展流形微积分初等概念严格必要的结构。因此在流形上定义张量场、Lie 导数与形式外微分只需要基本微分结构。第一次需要新的附加结构是在上一节。那里看到仿射联络概念如何自然从计算张量场（协变）导数的需要产生。

然而正如“几何”一词希腊起源所示，该学科早期进展很大程度由测量距离的实际问题驱动。当所讨论流形表示物理空间或时空时，距离概念非常自然。即使在更抽象的流形实现中，也常具有比单纯拓扑更精细的定量邻近概念。本节目的是引入测量流形上距离所需结构。尽管锚定于几何，我们将看到这也给发展流形微积分的探索提供进一步有用工具。

=== A.6.1 黎曼度规

由于前面已提及度规概念，直接以形式定义开始。流形 $cal(M)$ 上黎曼度规 $g$ 是 $(0,2)$ 型张量场，使对任意 $x in cal(M)$,$g(x)$ 是 $T_x cal(M)$ 上对称正定双线性形式。见例 A.4 与 A.5。装备黎曼度规的流形称为黎曼流形。通常用给定余标架或对偶坐标基中分量表示度规，

#eqn("A.80", $ g = g_(A B) e^(ast A) ⊗ e^(ast B) = g_(a b) dif x^a ⊗ dif x^b , $)

其中 $g_(A B)=g(e_A,e_B)$,$g_(a b)=g(partial_a,partial_b)$。黎曼度规按构造在切矢量与矢量场上局部给出内积。实际方便有内积简写，

#eqn("A.81", $ chevron.l u,v chevron.r equiv g(u,v) = g_(A B) u^A v^B , $)

其中 $u,v$ 是任意矢量场。

某些应用黎曼度规公理太严格。通过去掉正定性要求，只坚持 $g$ 作为双线性形式非退化，得到称为伪黎曼度规的推广。同样，装备伪黎曼度规的流形称为伪黎曼流形。这一更广概念在广义相对论中有重要应用，其假设物理时空为洛伦兹流形。后者按定义具有号差 $(-,+,+,dots.c)$ 或 $(+,-,-,dots.c)$ 的度规，取决于约定。本节大部分内容经偶尔小调整适用于黎曼与伪黎曼流形。不过在本书背景中伪黎曼流形作用较小。因此满足于这一提醒，下面只聚焦黎曼流形。

说明度规效用前，值得思考其定义本身。它究竟如何与流形上两个不同点的距离相关？第一，度规定义上逐点作用于切矢量。第二，切矢量本身定义为局部检验函数上的微分算符。为把抽象形式论与测量距离的接地气问题联系，有助于回忆 A.3.2 节引入的矢量场 $v$ 生成的流概念。可把 $chevron.l v,v chevron.r$ 解释为与 (A.30) 定义的曲线（轨迹）$gamma(t)$ 相切的矢量长度平方。在 $v$ 生成流的液体类比中，$sqrt((chevron.l v,v chevron.r))$ 成为液体粒子速度。点 $x_(1,2)=gamma(t_(1,2))$ 沿曲线 $gamma(t)$ 测量的距离随后自然定义为积分，

#eqn("A.82", $ dif_(gamma)(x_1,x_2) equiv integral_(t_1)^(t_2) sqrt((chevron.l v,v chevron.r))|_(gamma(t)) dif t . $)

此距离独立于轨迹参数化选择，即独立于液体粒子走轨迹的速度。因此它是曲线 $gamma$ 作为 $cal(M)$ 上点集的内在性质。

现在知道如何测量 $cal(M)$ 上曲线长度，定义点 $x_1,x_2 in cal(M)$ 距离为 $dif_(gamma)(x_1,x_2)$ 最小可能值。这是变分 calculus 问题，导致 $gamma(t)$ 的二阶微分方程（见 [1] 11.5.1 节）,

#eqn("A.83", $ (dif^2 gamma^a)/(dif t^2) + hat(Gamma)_(b c)^a (dif gamma^b)/(dif t) (dif gamma^c)/(dif t) = 0 . $)

这里系数集 $hat(Gamma)_(b c)^a$ 由黎曼度规决定，

#eqn("A.84", $ hat(Gamma)_(b c)^a equiv 1/2 g^(a d)(partial_b g_(d c) + partial_c g_(b d) - partial_d g_(b c)) , $)

其中 $g^(a b)$ 是 $g_(a b)$ 逆矩阵的矩阵元。方程 (A.83) 称为测地线方程。其左边与 $v^a=dif gamma^a \/ dif t$ 的协变导数 $nabla_v v$ 相似并非偶然。系数 (A.84) 是黎曼流形 $cal(M)$ 上一个特殊联络的 Christoffel 符号，称为 Levi-Civita（LC）联络。$hat(Gamma)_(b c)^a$ 对其下指标对称这一事实由 (A.77) 意味着 LC 联络挠率为零。给定黎曼流形可支持许多不同仿射联络。然而 LC 联络独特之处在于无挠且使流形度规协变常（见 [2] 7.4 节）,

#eqn("A.85", $ (hat(nabla)_c g)_(a b) = partial_c g_(a b) - g_(d b) hat(Gamma)_(c a)^d - g_(a d) hat(Gamma)_(c b)^d = 0 . $)

#subhead[例 A.14]

LC 联络的起源可用初等术语理解。想象流形 $cal(M)$ 光滑嵌入某个 $n > dim cal(M)$ 的 $RR^n$。随后可依赖几何直觉，通过嵌入 $f: cal(M) -> RR^n$ 把 $cal(M)$ 切矢量“实现”为 $RR^n$ 中矢量，如例 A.6。我擅自把 $cal(M)$ 切矢量与其推前像等同。

假设想定义 $cal(M)$ 上矢量场 $u$ 沿矢量场 $v$ 的导数。为此需比较给定点 $x in cal(M)$ 处 $u(x)$ 与 $u(x + epsilon v)$，其中简写 $x + epsilon v$ 表示 $cal(M)$ 上坐标为 $x^a + epsilon v^a(x)$ 的点。不能直接这样做，因为 $cal(M)$ 在 $x$ 与 $x + epsilon v$ 处切空间不同。替代做法是把矢量 $u(x)$ 作为 $RR^n$ 中常矢量输运到 $x + epsilon v$，然后投影回超曲面 $cal(M)$。此程序图示见图 A.4。

最容易的是使用 $cal(M)$ 上关于 $RR^n$ 欧几里得度规正交归一的标架 $e_A$。到 $cal(M)$ 的投影随后通过取 $u(x)$ 与 $e_A(x + epsilon v)$ 内积实现。这导致 $cal(M)$ 上协变导数定义

#eqn("A.86", $ (nabla_v u)^A(x) = lim_(epsilon -> 0) (u^A(x + epsilon v) - chevron.l e_A(x + epsilon v), u(x) chevron.r)/epsilon . $)

与 (A.63) 比较可识别相应 Christoffel 符号，

#eqn("A.87", $ Gamma_(B C)^A = -chevron.l partial_B e_A, e_C chevron.r = chevron.l e_A, partial_B e_C chevron.r , $)

其中 $partial_B e_A(x)$ 定义为 $lim_(epsilon -> 0) [e_A(x + epsilon e_B) - e_A(x)]\/epsilon$。于是我们以编码正交归一标架 $e_A$ 作为 $RR^n$ 中矢量集变化的方式，在 $cal(M)$ 上定义了诱导仿射联络。容易用 (A.71) 检验此仿射联络无挠。此外由 $cal(M)$ 上诱导度规 $g_(A B)=chevron.l e_A,e_B chevron.r=delta_(A B)$，用 (A.65) 容易检验联络 (A.87) 使度规协变常。利用 $RR^n$ 中嵌入，因此找到了 $cal(M)$ 上（唯一） LC 联络。

顺带一提，回忆 $cal(M)$ 不同点切矢量比较是通过把它们作为 $RR^n$ 中常矢量“输运”实现。这一直觉位于常用仿射联络几何图像即平行输运背后。一般地，张量场 $T$ 称为沿矢量场 $v$ 平行输运，若 $nabla_v T=0$。测地线方程 (A.83) 随后描述切矢量沿曲线平行输运的曲线。因此 (A.83) 解有对偶解释：最短（更精确说极值）或“最直”路径。详见例如 [2] 7.2 节。

度规显然提供关于黎曼流形内禀几何的关键信息。然而它对流形微积分也无价，因为它允许联系不同类型张量。初等线性代数已知固定 $x in cal(M)$ 的矢量空间 $T_x cal(M)$ 与其对偶 $T_x^ast cal(M)$ 有相同维数。因此它们必然同构。然而不先在两空间固定基就没有自然方式建立同构。这里度规来救场。它允许定义两个互逆音乐同构，$flat: T_x cal(M) -> T_x^ast cal(M)$ 与 $sharp: T_x^ast cal(M) -> T_x cal(M)$，并延拓为矢量场与 1-形式之间同构。于是任意矢量场 $v$ 映为其降 $v^flat$，它是使

#eqn("A.88", $ v^flat(u) equiv chevron.l v,u chevron.r quad "对任意矢量场" u $)

成立的 1-形式。反之，任意微分 1-形式 $omega$ 映为其升 $omega^sharp$，它是使

#eqn("A.89", $ chevron.l omega^sharp, v chevron.r equiv omega(v) quad "对任意矢量场" v $)

成立的矢量场。大多数理论物理学家熟悉这些映射分量形式，

#eqn("A.90", $ v_A = g_(A B) v^B, quad omega^sharp A = g^(A B) omega_B . $)

这些对应通常用度规及其逆升降低指标。这些操作向其他类型张量推广直接，不详述。

物理文献中通常用相同符号表示张量与其在 $flat$ 或 $sharp$ 下的像，只通过指标位置区分。在受限意义上，甚至可以把矢量与其 $flat$ 像或 1-形式与其 $sharp$ 像等同。假设在 $cal(M)$ 上选择正交归一标架，即标架 $e_A$ 使 $chevron.l e_A,e_B chevron.r=delta_(A B)$。则由 (A.88),$flat$ 把此基映为相应对偶基，$e_A^flat=e^(ast A)$。同样对应适用于逆同构，$(e^(ast A))^sharp=e_A$。由线性性，任意矢量分量不受 $flat$ 影响，任意 1-形式分量不受 $sharp$ 影响。

=== A.6.2 黎曼度规的等距

全书致力于对称性及其在量子场论中后果。但流形情形对称性是什么意思？我已在 A.3.2 节指出群 $G$ 可通过 $cal(M)$ 上一组变换（微分同胚）作用于流形 $cal(M)$。然而并非 $cal(M)$ 上每个变换都是对称性。为此变换应在某种意义上尊重流形结构。微分几何中最常见对称性类型是保持流形黎曼度规的对称性。

形式上，微分同胚 $f: cal(M) -> cal(M)$ 称为等距，若它保持 $cal(M)$ 上黎曼度规不变，$f^ast g=g$。等价地，可要求检验矢量场 $u,v$ 的内积不受 $f$ 推前影响，

#eqn("A.91", $ chevron.l f_ast u, f_ast v chevron.r_(f(x)) = chevron.l u,v chevron.r_x quad "对任意" x in cal(M) . $)

黎曼流形等距集在映射复合下构成群 $G$。此群可以离散甚至平凡，也可以连续。然而除非对流形 $cal(M)$ 结构有额外洞察，一般不容易直接确定给定流形 $cal(M)$ 的等距群 $G$。

当 $G$ 是李群时任务容易得多。可聚焦度规在无穷小变换下的对称性。与 A.3.3 节讨论一致，这相当于求解条件 $cal(L)_xi g=0$，其中 $xi$ 是表示等距群在 $cal(M)$ 上生成元的矢量场。这称为 Killing 矢量场，简称 Killing 矢量。对 $xi$ 条件等价于其分量的一组齐次线性偏微分方程。这些通常比 (A.91) 容易求解。实践中常方便使用基于 LC 联络而非 Lie 导数的替代不变性表述，

#eqn("A.92", $ cal(L)_xi g = 0 quad <==> quad (hat(nabla)_a xi^flat)_b + (hat(nabla)_b xi^flat)_a = 0 . $)

随后先解 1-形式 $xi^flat$，再对 $xi^flat$ 作用 $sharp$ 恢复 Killing 矢量场 $xi$。

#subhead[例 A.15]

为说明，求 $RR^n$ 中欧几里得度规 $g=delta_(a b) dif x^a ⊗ dif x^b$ 的连续等距。为简单省去 $xi$ 上标 $flat$，并利用欧几里得度规 LC 联络在笛卡尔坐标中平凡，(A.92) 变为

#eqn("A.93", $ partial_a xi_b + partial_b xi_a = 0 . $)

因此 $partial_a xi_b$ 对其两指标必须反对称。反复利用此点连同二阶偏导数对称性，推断

#eqn("A.94", $ partial_a partial_b xi_c = -partial_a partial_c xi_b = partial_b partial_c xi_a = -partial_b partial_a xi_c = -partial_a partial_b xi_c . $)

因此 $xi_a$ 所有二阶偏导数必须消失。此结论对任意黎曼流形有漂亮推广。基本遵循同样推理，发现

#eqn("A.95", $ hat(nabla)_a hat(nabla)_b xi_c = xi_d R^d_(a b c) quad "或" quad hat(nabla)_a hat(nabla)_b xi^c = R^c_(b a d) xi^d , $)

其中 $R^d_(a b c)$ 是 LC 联络曲率张量。（A.95） 中外层协变导数通过把 $hat(nabla)_b xi_c$ 当二阶张量定义。

连同 (A.93),$xi_a$ 二阶偏导数为零意味着欧几里得度规 Killing 方程 (A.92) 最一般解为

#eqn("A.96", $ xi_a(x) = alpha_a + beta_(a b) x^b . $)

这里 $alpha_a$ 是一组常数，$beta_(a b)$ 是常反对称矩阵。这对应无穷小平移与旋转组合，合起来生成欧几里得群 $I S O(n)$。

Killing 方程只给等距群 $G$ 李代数信息。整个群重构因此受李群与李代数对应通常歧义之苦。此外 (A.92) 基于流形 $cal(M)$ 度规结构局部信息。$cal(M)$ 全局拓扑可能只选择 (A.92) 解的子代数。下面改自 [3] 4.6 节的例子说明这一微妙性。

#subhead[例 A.16]

集合 $Lambda equiv {(c_1,dots.c,c_n) | c_a in ZZ}$ 在 $RR^n$ 中定义整数坐标点阵。商集 $RR^n \/ Lambda$ 是 $n$ 维环面 $T^n$。在局部笛卡尔坐标中，$T^n$ 上欧几里得度规形式与 $RR^n$ 相同，$g=delta_(a b) dif x^a ⊗ dif x^b$。因此 Killing 方程 (A.92) 产生与例 A.15 相同的局部解李代数。然而并非所有解 (A.96) 都是 $T^n$ 上良定义 1-形式。事实上矩阵 $beta_(a b)$ 必须为零；环面没有连续旋转对称性。此外 $T^n$ 连续平移对称性不同于 $RR^n$。环面为 $U(1)^(times n)$，欧几里得空间为 $RR^n$。此外环面有离散旋转等距群，对应于点阵 $Lambda$ 的点群。这类离散等距当然完全不被 Killing 方程 (A.92) 捕捉。

=== A.6.3 曲率张量的对称性

进一步发展黎曼几何基础前，先离题整理曲率张量 $R_(A B C D)$ 一些有用性质。它在任意局部标架中通过 $R^A_B(u,v)=R^A_(B C D) u^C v^D$ 定义，其中 $u,v$ 任意矢量场。由 $R^A_B$ 作为 2-形式定义立即得出的第一性质是反对称性，

#eqn("A.97", $ R^A_B(u,v) = -R^A_B(v,u) quad "或" quad R_(A B C D) = -R_(A B D C) . $)

这对流形上任何联络的曲率张量成立。

接下来是一对要求联络无挠的关系。不过联络不必度规兼容，流形也不必先装备度规。挠率为零时，Bianchi 恒等式 (A.72) 第二个化为 $R^A_B ∧ e^(ast B)=0$。这转化为

#eqn("A.98", $ R^A_B(u,v) w^B + R^A_B(v,w) u^B + R^A_B(w,u) v^B &= 0 , \ R_(A B C D) + R_(A C D B) + R_(A D B C) &= 0 , $)

顺便也称为（第一或代数）Bianchi 恒等式。同样，(A.72) 第一行导致

#eqn("A.99", $ (nabla_u R)^(A B)(v,w) + (nabla_v R)^(A B)(w,u) + (nabla_w R)^(A B)(u,v) &= 0 , \ (nabla_E R)_(A B C D) + (nabla_C R)_(A B D E) + (nabla_D R)_(A B E C) &= 0 , $)

称为第二或微分 Bianchi 恒等式。无坐标证明需要一定运算，结合 (A.72) 与 (A.50) 以及由 (A.71) 在无挠时得到的恒等式 $nabla_u v - nabla_v u=[u,v]$。

有黎曼度规时，LC 联络曲率张量（黎曼曲率张量）有进一步性质使其特别对称。揭示这些性质起点是关系

#eqn("A.100", $ u[chevron.l v,w chevron.r] = hat(nabla)_u chevron.l v,w chevron.r = chevron.l hat(nabla)_u v,w chevron.r + chevron.l v, hat(nabla)_u w chevron.r . $)

这直接由协变导数 Leibniz 法则与 LC 联络度规兼容得出。反复应用 (A.100)，用 (A.68) 容易证明

#eqn("A.101", $ chevron.l z, R(u,v) w chevron.r = -chevron.l w, R(u,v) z chevron.r . $)

这里 $u,v,w,z$ 是任意矢量场，$R(u,v)w$ 是 $e_A R^A_B(u,v) w^B$ 简写。用度规降低曲率张量第一指标后，(A.101) 获得特别简单的分量形式，

#eqn("A.102", $ R_(A B C D) = -R_(B A C D) . $)

最后，结合 (A.102) 与代数 Bianchi 恒等式 (A.98) 表明 $(0,4)$ 型张量 $R_(A B C D)$ 在交换两对指标下对称，

#eqn("A.103", $ chevron.l z, R(u,v) w chevron.r = chevron.l v, R(w,z) u chevron.r quad "或" quad R_(A B C D) = R_(C D A B) . $)

=== A.6.4 测地法坐标

虽然微分几何一般语言很大程度上无坐标，但往往方便诉诸针对手头问题定制的特定坐标。例如欧几里得空间中全局笛卡尔坐标有特权作用。在一般黎曼流形上，同样可引入“局部笛卡尔”坐标 $x^a$（细节见 [7] 第 5 章）。这些坐标定义在任意选择点 $x_0 in cal(M)$ 周围，具有如下性质。第一，点 $x_0$ 本身映到原点，即 $x_0^a=0$。第二，$x_0$ 处黎曼度规归结为标准欧几里得度规，$g_(a b)(x_0)=delta_(a b)$。（任何其他选择只是改变 $T_(x_0)^ast cal(M)$ 的基。）第三，度规所有一阶导数 $partial_c g_(a b)$ 从而 LC 联络 Christoffel 符号 $hat(Gamma)_(b c)^a$ 在 $x_0$ 处消失。最后，通过 $x_0$ 的测地线即 (A.83) 解是直线 $gamma^a(t)=v^a t$，对某固定矢量 $v in T_(x_0) cal(M)$。

这样的法坐标可以用上述最后性质在 $x_0$ 邻域显式（虽有些形式化）构造。任意选择切空间 $T_(x_0) cal(M)$ 的基 $e_a$。对任意矢量 $v equiv v^a e_a in T_(x_0) cal(M)$，把 $gamma_v$ 记为满足初始条件 $gamma^a(0)=0$ 与 $dif gamma(0)\/dif t=v$ 的测地线。点 $gamma_v(t)$ 的法坐标定义为 $x^a=v^a t$。

法坐标使检验涉及 LC 联络协变导数的某些微分几何恒等式容易。例如 (A.47) 立即看出等价于

#eqn("A.104", $ (cal(L)_v T)_(a b dots.c)^(m n dots.c) &= v^l (hat(nabla)_l T)_(a b dots.c)^(m n dots.c) + T_(l n dots.c)^(a b dots.c) (hat(nabla)_m v)^l + T_(m l dots.c)^(a b dots.c) (hat(nabla)_n v)^l + dots.c \ &quad - T_(l b dots.c)^(m n dots.c) (hat(nabla)_l v)^a - T_(a l dots.c)^(m n dots.c) (hat(nabla)_l v)^b - dots.c . $)

事实上，在任意所选点 $x_0$，法坐标使 Christoffel 符号消失，于是 (A.104) 与 (A.47) 一致。由于 (A.104) 两边都是 $cal(M)$ 上良定义张量，恒等式随后对任意局部坐标选择成立。

#subhead[例 A.17]

作为说明，考虑黎曼度规的 Lie 导数，

#eqn("A.105", $ (cal(L)_v g)_(a b) = g_(c b) (hat(nabla)_a v)^c + g_(a c) (hat(nabla)_b v)^c . $)

这里 (A.104) 第一项因度规协变常而消失。这立即恢复 (A.92) 中 Killing 方程两种表述等价性。

也许更重要的是，法坐标允许系统地把 $g_(a b)(x)$ 按 $x^a$ 幂展开为 $x_0$ 处黎曼曲率张量及其协变导数的幂级数。到坐标四阶，级数读作

#eqn("A.106", $ & g_(a b)(x) = g_(a b)(0) - 1/3 x^c x^d R_(a c b d)(0) \
  & quad - 1/6 x^c x^d x^e (hat(nabla)_e R)_(a c b d)(0) \
  & quad - 1/20 x^c x^d x^e x^f (hat(nabla)_e hat(nabla)_f R)_(a c b d)(0) \
  & quad + 2/45 x^c x^d x^e x^f R_(a c g d)(0) R^g_(e b f)(0) + dots.c , $)

其中我用度规降低了 $R_(a b c d)$ 第一指标。（A.106） 推导是技术性的，故跳过细节。感兴趣读者可在 [8] 找到易懂形式的论证与更多结果汇编。

局部对称空间是一类特殊黎曼流形，其黎曼曲率张量一阶协变导数（因而所有更高协变导数）消失。见 [7] 第 10 章特别定理 10.19。对这类流形，$g_(a b)(x)$ 可用 $x_0$ 处曲率张量闭形式表出。再次跳过细节，最终结果读作

#eqn("A.107", $ g_(a b)(x) = g_(a c)(0) [(sin^2 hat(R)(x)) / (hat(R)(x))]^c_b = g_(a c)(0) sum_(k=0)^infinity ((-1)^k 2^(2 k+1))/((2 k+2)!) [hat(R)(x)^k]^c_b , $)

其中 $hat(R)^a_b(x) equiv R^a_(c b d)(0) x^c x^d$。

=== A.6.5 Hodge 星

利用 $sharp$ 同构，度规诱导内积可以从矢量场延拓到 1-形式。于是对任意两个 1-形式 $omega,sigma$，设

#eqn("A.108", $ chevron.l omega,sigma chevron.r equiv chevron.l omega^sharp, sigma^sharp chevron.r = g_(A B) omega^sharp A sigma^sharp B = g^(A B) omega_A sigma_B . $)

这又延拓到任意（相同）次数 $p$ 的两个微分形式 $omega,sigma$,

#eqn("A.109", $ chevron.l omega,sigma chevron.r equiv 1/(p!) g^(A_1 B_1) dots.c g^(A_p B_p) omega_(A_1 dots.c A_p) sigma_(B_1 dots.c B_p) . $)

要看微分形式内积有何用，先选正交归一标架 $e_A$。然后用相应对偶余标架定义新顶维形式（$n$-形式）

#eqn("A.110", $ "vol" equiv e^(ast 1) ∧ dots.c ∧ e^(ast n) . $)

对任意其他局部标架 $tilde(e)_A = e_B (P^(-1))^B_A$,$P in G L(n)$，得到 $"vol"(tilde(e)_1,dots.c,tilde(e)_n) = det P^(-1)$。这对应由矢量 $tilde(e)_A$ 定义平行多面体的（定向）体积。$n$-形式 (A.110) 称为体积形式，故记号 $"vol"$。只要两个局部标架有相同定向，即 $det P$ 为正，体积形式可在新对偶余标架 $tilde(e)^(ast A)$ 中表为

#eqn("A.111", $ "vol" = det P^(-1) tilde(e)^(ast 1) ∧ dots.c ∧ tilde(e)^(ast n) = sqrt(tilde(g)) tilde(e)^(ast 1) ∧ dots.c ∧ tilde(e)^(ast n) . $)

这里 $tilde(g)$ 是新余标架中度规矩阵表示的行列式，$tilde(g)_(A B)=(P^(-1 T) P^(-1))_(A B)$。

标架 $e_A$ 一般只在局部定义。因此需把定义 (A.110) 应用于覆盖流形 $cal(M)$ 的开集图册。为使体积形式在 $cal(M)$ 整体上良定义且非零，必须确保相互重叠图卡上局部标架有相同定向。这样的图册与一组同定向局部标架的存在是可定向流形的定义性质。

现在进入本小节主要思想。在任意点 $x in cal(M)$,$p$-形式与 $(n-p)$-形式空间 $Omega_x^p cal(M)$ 与 $Omega_x^(n-p) cal(M)$ 维数相同，都是 $binom(n,p)$，因此同构。为定义这些空间之间自然同构并延拓为微分 $p$-形式与 $(n-p)$-形式之间同构，需要内积 (A.109) 与体积形式 （A.110）。给定 $p$-形式 $omega$ 随后映为唯一 $(n-p)$-形式 $star omega$，使

#eqn("A.112", $ sigma ∧ (star omega) = chevron.l sigma, omega chevron.r "vol" $)

对任意检验 $p$-形式 $sigma$ 成立。内积用于使 (A.112) 对 $omega,sigma$ 都线性。同样，体积形式充当参照 $n$-形式以比较 $sigma ∧ (star omega)$。线性算符 $star$ 称为 Hodge 星，$star omega$ 称为 $omega$ 的 Hodge 对偶。$p=0$ 特殊情形，(A.112) 给出体积形式简单无坐标定义，$"vol"=star 1$。

定义 (A.112) 无坐标且优雅，但不很透明。实际目的几乎总更方便用 Hodge 对偶分量表达式，

#eqn("A.113", $ star omega = sqrt(g)/(p!(n-p)!) g^(A_1 B_1) dots.c g^(A_p B_p) omega_(A_1 dots.c A_p) epsilon_(B_1 dots.c B_n) e^(ast B_(p+1)) ∧ dots.c ∧ e^(ast B_n) . $)

这里 $epsilon_(A_1 dots.c A_n)$ 是完全反对称 LC 符号，当 $A_1,dots.c,A_n$ 是 $1,dots.c,n$ 偶置换时为 $+1$，奇置换时为 $-1$，否则为 0。不要把它与 Levi-Civita 张量 $sqrt(g) epsilon_(A_1 dots.c A_n)$ 混淆，后者由 (A.111) 给出体积形式分量。

显然两次应用 Hodge 星把 $p$-形式 $omega$ 映到另一 $p$-形式 $star star omega$。不那么显然但容易检验的是两形式相差一个符号，

#eqn("A.114", $ star star omega = (-1)^(p(n-p)) omega, quad "或等价地" quad star^(-1) omega = (-1)^(p(n-p)) star omega . $)

作为微分形式 Grassmann 代数上同构，Hodge 星可用于共轭定义在形式上的其他线性映射。这类共轭算符最重要例子是余微分 $delta$。它通过用额外约定负号共轭 $dif$ 在 $p$-形式上定义，

#eqn("A.115", $ delta omega equiv (-1)^p star^(-1) dif star omega = (-1)^(n p + n + 1) star dif star omega . $)

由共轭与 (A.52) 得出 $delta ∘ delta=0$。然而与 $dif$ 本身不同，余微分不是 Grassmann 代数反导子。

也可以同样方式共轭内积 （A.17）。不过这不会导致新有趣算符。事实上结合 (A.17) 与 (A.113)，容易检验对任意 $p$-形式 $omega$ 与矢量场 $v$,

#eqn("A.116", $ (-1)^p star^(-1) iota_v star omega = v^flat ∧ omega . $)

最后可类似共轭 Lie 导数 $cal(L)_v$。由于 Cartan 魔法公式 (A.57)，结果由 $dif$ 与 $iota_v$ 共轭固定。不过不太有启发性，因此不展示进一步细节。

现在回到余微分。它与 $dif$ 一起提供强有力工具箱，推广普通矢量微积分熟悉的大部分微分结构。外微分本身推广 $RR^n$ 中标量场梯度和 $RR^3$ 中矢量场旋度，如例 A.10 指出。这导致矢量微积分积分定理的深远推广，我将在 A.7 节讨论。在 $RR^n$ 中还有把矢量场转为标量的散度算符。可以在任意可定向流形 $cal(M)$ 上通过组合降 $flat$ 与余微分构造这样的映射。于是对任意矢量场 $v$,

#eqn("A.117", $ "div" v equiv -delta v^flat = 1/(sqrt(g)) partial_a (sqrt(g) v^a) = (hat(nabla)_a v)^a , $)

其中 $g$ 现在表示度规在对偶坐标基 $dif x^a$ 中矩阵表示的行列式。（A.117） 最后表达式隐含假设 LC 联络 （A.84）。倒数第二表达式是 $p$-形式余微分分量形式的特例，

#eqn("A.118", $ (delta omega)_(a_2 dots.c a_p) = -1/(sqrt(g)) partial_(b_1) [sqrt(g) (omega^sharp)^(b_1 dots.c b_p) g_(a_2 b_2) dots.c g_(a_p b_p)] . $)

这直接由 (A.113) 与 (A.115) 经一些运算得出。最后但同样重要，通过 $(div v) "vol" = cal(L)_v "vol"$ 计算矢量场散度还有另一种相当优雅方式。这是多元微积分熟悉事实的无穷小版本：坐标变换下积分中体积测度按变换雅可比改变。

#subhead[例 A.18]

分量表达式 (A.118) 容易看出为什么余微分不是 Grassmann 代数反导子。若 $delta$ 满足类似 (A.55) 恒等式，则例如对任意 0-形式 $f$ 与 $p$-形式 $omega$ 将有

#eqn("A.119", $ delta(f ∧ omega) = delta f ∧ omega + f ∧ delta omega = f ∧ delta omega . $)

这里用了对任意 0-形式 $f$ 有 $delta f=0$ 的事实，这是 $dif$ 在任意 $n$-形式消失的推论。但 (A.119) 不可能正确，因为 (A.118) 清楚表明 $delta(f ∧ omega)$ 必须同时依赖 $f$ 与其导数。

#subhead[例 A.19]

物理系统连续对称性的诺特流是无散度矢量场 $J$，即 $delta J^flat=0$。后一条件自然推广到任意“$p$-形式流” $cal(J)$ 的 $delta cal(J)=0$。这样的广义守恒律通过诺特定理联系到所谓 $(p-1)$-形式对称性 [9]。额外洞察来自把守恒条件 $delta cal(J)=0$ 等价写成 $dif star cal(J)=0$。即若 $cal(J)$ 是守恒 $p$-形式流，$cal(K)$ 是守恒 $q$-形式流，则 $(2 n-p-q)$-形式 $star cal(J) ∧ star cal(K)$ 的外微分由 (A.55) 消失。因此 $star(star cal(J) ∧ star cal(K))$ 是 $(p+q-n)$-形式流，也守恒。这样只要 $p+q>n$，就可用已知广义守恒律构造新守恒律 [10]。

最后，组合 $dif$ 与 $delta$ 可构造把 $p$-形式映到 $p$-形式的“二阶微分算符”。原则上可分别考虑 $dif ∘ delta$ 与 $delta ∘ dif$，但特别感兴趣的是它们的和，

#eqn("A.120", $ Delta equiv (dif + delta)^2 = dif ∘ delta + delta ∘ dif . $)

由 (A.117) 立即得出在 0-形式上这归结为

#eqn("A.121", $ Delta f = -1/(sqrt(g)) partial_a (sqrt(g) g^(a b) partial_b f) = -g^(a b) hat(nabla)_a hat(nabla)_b f , $)

其中第二表达式再次需要 LC 联络。因此 $Delta$ 是拉普拉斯算符向可定向黎曼流形上微分形式的推广。它称为 Laplace–de Rham 算符，或称 Hodge 拉普拉斯。

== A.7 流形上的积分

到目前为止只讨论流形上微分结构及相关概念。终于该处理 calculus 另一基本要素：积分。类比 $RR^n$ 多元微积分，可能想积分给定流形 $cal(M)$ 上函数。没有全局良定义笛卡尔坐标特权，积分形式结果更自然。我将在下一小节说明。若流形具有度规结构，则可绕过形式积分抽象概念，把积分微分形式本性扫到地毯下。这导致用度规决定体积测度定义积分，是 A.7.2 节主题。

=== A.7.1 可定向流形

流形上良定义积分概念必须有独立于坐标选择的几何意义。随便选坐标 $x^a$ 并通过类似

#eqn("A.122", $ integral_(cal(M)) f equiv integral_(phi(cal(M))) (f ∘ phi^(-1))(x) dif^n x quad "(错误)" , $)

定义函数 $f: cal(M) -> RR$ 积分没有意义，其中 $phi: cal(M) -> RR^n$ 是（可能只局部定义的）坐标映射。即使添加正确考虑坐标变化的积分测度也无法修正这一朴素尝试。问题在于没有流形上进一步结构，没有唯一测度可用于此目的。

结果表明微分形式拥有所需全部要素。考虑 $n$ 维流形 $cal(M)$ 上 $n$-形式 $omega$。在所选局部坐标中，它由 (A.13) 给出，

#eqn("A.123", $ omega = 1/(n!) omega_(a_1 dots.c a_n) dif x^(a_1) ∧ dots.c ∧ dif x^(a_n) = omega_(1 dots.c n) dif x^1 ∧ dots.c ∧ dif x^n . $)

坐标从 $x^a$ 换为 $tilde(x)^a(x)$ 时，单个独立分量 $omega_(1 dots.c n)(x)$ 按坐标变换雅可比的逆变换，$tilde(omega)_(1 dots.c n)(tilde(x)) = |partial tilde(x)\/partial x|^(-1) omega_(1 dots.c n)(x)$。因此似乎只需剥离 (A.123) 中因子 $dif x^1 ∧ dots.c ∧ dif x^n$ 并把 $omega_(1 dots.c n)(x)$ 作为 $RR^n$ 上函数积分。坐标变换时，$omega_(1 dots.c n)$ 变换恰好抵消欧几里得体积测度 $dif^n x$ 产生的雅可比。

不过油膏里有两苍蝇。第一，细看发现虽然 $omega_(1 dots.c n)$ 确实按坐标变换雅可比逆改变，欧几里得测度 $dif^n x$ 按其绝对值改变。同一问题另一表现是 $dif^n x$ 在坐标任意置换下不变，而 $dif x^1 ∧ dots.c ∧ dif x^n$ 因而 $omega_(1 dots.c n)$ 在奇置换下变号。另一说法，$(dif x^1 ∧ dots.c ∧ dif x^n)(v_1,dots.c,v_n)$ 返回 $RR^n$ 中检验矢量 $v_1,dots.c,v_n$ 定义平行多面体的定向体积。第二相关问题是很少在流形上有全局定义坐标系。必须确保能一致缝合 $omega$ 在各坐标片上的积分。这要求重叠片中坐标系有相同定向。要使之根本可能，流形 $cal(M)$ 必须可定向。即使在可定向流形上，仍有选择全局定向自由。固定定向要求把坐标变换限制到正雅可比者。最终，$n$-形式积分将依全局定向选择定义到符号。

如何缝合 $omega$ 在各坐标片上积分需更仔细考虑。想法是“三角剖分”流形，使剖分每格位于单个坐标片中。实施此策略，先定义这种初等格在 $RR^n$ 中对应什么。$p$-单纯形 $(P_0,dots.c,P_p)$,$0 <= p <= n$，是点集 $P_0,dots.c,P_p in RR^n$ 的凸包（即包含它们的最小凸集）。为使积分三角剖分方法成功，接着需能把两个或多个单纯形拼在一起。这通过定义集合 $C_p$ 完成，其元素称为 $p$-链，是不同 $p$-单纯形形式线性组合。

引入 $p$-单纯形动机是希望三角剖分给定流形 $cal(M)$。因此只考虑系数 $plus.minus 1$ 单纯形线性组合似乎最自然。不过允许任意实系数会方便，从而使 $C_p$ 成为实矢量空间。这样做的好处将在 A.8 节引入 $p$-链对偶结构即微分形式时显现。

为微分形式积分，需定义 $p$-单纯形定向。可通过令 $(P_(pi(0)),dots.c,P_(pi(p)))$ 与 $("sgn" pi)(P_0,dots.c,P_p)$ 等同实现，对指标 $0,dots.c,p$ 任意置换 $pi$。用此约定现在也可定义 $p$-单纯形定向边界。这通过边界算符形式化，它是线性映射 $partial_p: C_p -> C_(p-1)$，使

#eqn("A.124", $ partial_p(P_0,dots.c,P_p) equiv sum_(i=0)^p (-1)^i (P_0,dots.c,P_(i-1),P_(i+1),dots.c,P_p) . $)

边界算符基本性质是连续应用两次给零，$partial_(p-1) ∘ partial_p=0$。

最终希望通过把单纯形从 $RR^n$ 提升到 $cal(M)$ 构造流形三角剖分。为此只需考虑一个标准 $p$-单纯形 $s_p$ 在 $RR^n$ 中。定义 $P_0$ 在原点，所有其他顶点在正笛卡尔半轴上距原点单位距离。顶点 $P_i$ 的笛卡尔坐标因此为 $P_i^a=delta_i^a$。现在可取任意光滑映射 $f: s_p -> cal(M)$。其像 $sigma_p equiv f(s_p)$ 称为 $cal(M)$ 上奇异 $p$-单纯形。延拓地， $cal(M)$ 上奇异 $p$-链 $c$ 是形式线性组合

#eqn("A.125", $ c = sum_i c_i sigma_p^i = sum_i c_i f^i(s_p) quad "其中" c_i in RR , $)

$sigma_p^i$ 是奇异 $p$-单纯形。最后奇异 $p$-单纯形边界通过用同一映射 $f$ 提升 $s_p$ 边界定义，$partial_p sigma_p equiv f(partial_p s_p)$。

经过相当长的形式步骤系列，终于准备定义流形 $cal(M)$ 上积分。事实上能做比原先预期更多，即对任意 $0 <= p <= n$ 在 $cal(M)$ 上任意奇异 $p$-链如 (A.125) 上积分 $p$-形式。任务先通过线性性约化到单个奇异 $p$-单纯形。然后利用定义奇异 $p$-单纯形的映射把积分拉回到 $RR^p$。最终对任意 $p$-形式 $omega$ 与奇异 $p$-链 $c$ 设

#eqn("A.126", $ integral_c omega equiv sum_i c_i integral_(sigma_p^i) omega, quad integral_(sigma_p^i) omega equiv integral_(s_p) f^(i ast) omega equiv integral_(s_p) (f^(i ast) omega)_(1 dots.c p)(x) dif^p x . $)

为实现定义流形上形式积分原目标，还需阐明如何把 $n$ 维流形 $cal(M)$ 表为奇异 $n$-链。显然这样做有很大自由，但要把 $cal(M)$ 与 $n$-链 $c=sum_i c_i sigma_n^i$ 等同，后者必须满足若干条件。第一，单纯形 $sigma_n^i$ 必须无重叠覆盖整个 $cal(M)$。第二，每个 $sigma_n^i$ 应位于单个坐标片。第三，若 $sigma_n^i$ 映到标准 $n$-单纯形 $s_n$ 的局部坐标系 $x^a$ 与流形 $cal(M)$ 全局定向兼容，应设 $c_i=1$。若定向相反，须设 $c_i=-1$。实践中这一切比看起来容易，如下例所示。

#subhead[例 A.20]

$S^2$ 上球坐标 $(theta,phi)$ 取值于 $RR^2$ 中开矩形 $(0,pi) times (0,2 pi)$，覆盖整个 $S^2$ 除一条选定子午线外。2-形式 $omega=sin theta dif theta ∧ dif phi$ (A.22) 积分随后等于

#eqn("A.127", $ integral_(S^2) omega = integral_0^(2 pi) dif phi integral_0^pi sin theta dif theta = 4 pi , $)

即单位球面积。此例表明实际不必真正三角剖分积分区域。把它切成开集、每个由单个坐标图卡映到 $RR^n$ 中多胞形就足够。后续多胞形三角剖分是形式步骤，无需显式执行。例子还表明即使单个坐标图卡不覆盖整流形也行，覆盖到低维子集就足够。

所有必要定义就绪，直接进入流形积分 calculus 最重要结果：Stokes 定理。设 $c$ 是可定向流形 $cal(M)$ 上奇异 $(p+1)$-链，$omega$ 是 $p$-形式。则

#eqn("A.128", $ integral_c dif omega = integral_(partial_(p+1) c) omega . $)

证明见例如 [2] 6.1 节。Stokes 定理把普通微积分与矢量微积分许多熟知结果纳入同一框架并进一步推广。这些包括 $RR$ 中微积分基本定理、$RR^n$ 中线积分梯度定理、$RR^2$ 中面积分 Green 定理、$RR^3$ 中曲面积分同名 Stokes 定理以及 $RR^n$ 中体积分 Gauss 定理。

Stokes 定理与我在 A.4 节末尾暗示的外微分几何定义之间有迷人联系。即 $p$-形式 $omega$ 的外微分可通过 $omega$ 在某个是 $(p+1)$-链边界的“无穷小” $p$-链上积分无坐标定义。这推广 $RR^3$ 中用矢量场通过无穷小体积元表面通量定义散度的通常定义。关键问题随后是断言这种定义一致性；详见 [11] 第 36 章。在此意义上，外微分可精确定义为使 Stokes 定理 (A.128) 成立。于是该定理与其说是积分 calculus 非平凡结果，不如说源于在流形上定义正确微分结构的非凡巧妙。

#subhead[例 A.21]

在 (A.126) 中，$p$-形式 $omega$ 积分通过用定义奇异 $p$-单纯形 $sigma_p$ 的映射 $f: s_p -> cal(M)$ 把 $omega$ 拉回到 $RR^p$ 得到。此想法可推广到任意两流形之间映射（见 [3] 7.8 节）。考虑两流形 $cal(M)$ 与 $cal(N)$ 及光滑映射 $f: cal(M) -> cal(N)$。则对 $cal(N)$ 上任意 $p$-形式 $omega$ 与 $cal(M)$ 上奇异 $p$-链 $c$，有

#eqn("A.129", $ integral_(f(c)) omega = integral_c f^ast omega . $)

这种通过拉回积分微分形式在场论中常见。此背景中 $f$ 可视为定义在区域 $cal(M)$ 上取值于靶流形 $cal(N)$ 的场。

现在假设 $cal(M)$ 是无边界 $n$ 维流形，$omega$ 是 $cal(N)$ 上 $n$-形式使 $dif omega=0$。则 $integral_(cal(M)) f^ast omega$ 是拓扑不变量，即在 $f$ 光滑形变下值不变。要知为何，把形变 $f -> tilde(f)$ 想成函数族 $f_t$，其中 $t in [0,1]$ 是形变参数，$f_0=f,f_1=tilde(f)$。形式上，$f_t$ 定义光滑映射从 $tilde(cal(M)) equiv [0,1] times cal(M)$ 到 $cal(N)$。由于 $cal(M)$ 本身无边界，可把 $tilde(cal(M))$ 视为柱体，其在 $t=0$ 与 $t=1$ 的“底”微分同胚于 $cal(M)$。利用 Stokes 定理发现

#eqn("A.130", $ integral_(cal(M)) tilde(f)^ast omega - integral_(cal(M)) f^ast omega &= integral_(cal(M)) f_1^ast omega - integral_(cal(M)) f_0^ast omega \ &= integral_(partial_(n+1) tilde(cal(M))) f_t^ast omega = integral_(tilde(cal(M))) dif(f_t^ast omega) = 0 . $)

最后一步用了外微分与拉回对易 (A.56) 与假设 $dif omega=0$。$integral_(cal(M)) f^ast omega$ 在 $f$ 光滑形变下不变也可从 (A.129) 左边理解。这里被积函数 $omega$ 固定，但积分区域 $f(cal(M))$ 形变。把参数 $t$ 从 0 调到 1 时，$f_t(cal(M))$ 扫过 $cal(N)$ 中奇异 $(n+1)$-链，边界为 $f_0(cal(M))$ 与 $f_1(cal(M))$。援引 Stokes 定理与假设 $dif omega=0$ 再次断言 $integral_(f(cal(M))) omega$ 在 $f$ 光滑形变下不变。

=== A.7.2 黎曼流形

初次接触时，流形上积分微分形式方法可能显得抽象。然而若流形 $cal(M)$ 配备黎曼度规，有概念上更简单替代。如 A.6.5 节解释，度规在流形上诱导自然体积形式 （A.110）。对任意光滑函数 $f: cal(M) -> RR$,$f "vol"$ 随后是 $cal(M)$ 上良定义 $n$-形式，可用于定义 $f$ 在 $cal(M)$ 上积分，

#eqn("A.131", $ integral_(cal(M)) f equiv integral_(cal(M)) f "vol" = integral_(cal(M)) f(x) sqrt(g(x)) dif^n x . $)

最后坐标表达式由 (A.111) 得出，物理中常用于弯曲空（时）间积分。通向此表达式的路径也可视为 Hodge 对偶自然结果，它把 0-形式 $f$ 映到 $n$-形式 $star f = f star 1 = f "vol"$。

数学中通常定义 $n$ 维流形 $cal(M)$ 上体积形式为在 $cal(M)$ 上处处非零的任意 $n$-形式。随后证明体积形式存在等价于 $cal(M)$ 可定向要求（见 [3] 6.3 节）。我在 A.6.5 节给的体积形式定义更具限制性，因为它与 $cal(M)$ 上度规结构绑定。这种体积形式在正交归一标架中归一化为 1。因此可把它想成在 $cal(M)$ 上局部定义 $RR^n$ 通常体积测度的推广。

对更严格读者补充两个提醒。第一，坐标可能只在局部定义。此时必须划分流形并分别对各坐标片应用 （A.131）。第二，表达式 (A.131) 可能显得不如 (A.126) 一般，后者对任意 $0<=p<=n$ 的 $p$-形式与奇异 $p$-链良定义。不过容易把 (A.131) 推广到 $cal(M)$ 任意子流形 $cal(N)$ 上函数积分。只需用 $cal(N)$ 在 $cal(M)$ 中嵌入把 $cal(M)$ 上度规 $g$ 拉回到 $cal(N)$。$cal(N)$ 上积分随后按 (A.131) 用 $cal(N)$ 上诱导度规定义。

#subhead[例 A.22]

通过计算流形上曲线长度说明 (A.131) 用法。曲线由光滑映射 $gamma: RR -> cal(M)$ 定义，我们关心线段 $Gamma equiv {gamma(t) | t in [t_1,t_2]}$ 长度。把 $t$ 当作曲线坐标，通过

#eqn("A.132", $ gamma^ast g = g_(a b) (dif gamma^a)/(dif t) (dif gamma^b)/(dif t) dif t ⊗ dif t $)

把 $cal(M)$ 上度规 $g$ 拉回到 $Gamma$。所关心线段长度随后为

#eqn("A.133", $ l = integral_Gamma = integral_(t_1)^(t_2) sqrt(g_(a b) (dif gamma^a)/(dif t) (dif gamma^b)/(dif t)) dif t . $)

这与先前作为公设的沿曲线距离 (A.82) 一致。

== A.8 同调与上同调

到目前为止微分几何大部分讨论限于流形局部性质。然而已看到流形全局拓扑可能对本来局部定义结构加限制。例如 $cal(M)$ 上可能没有全局良定义标架。此外 $cal(M)$ 全局拓扑可能禁止 Killing 方程某些解，从而缩小 $cal(M)$ 等距群；见例 A.16。

拓扑是数学广阔领域，我无意自包含覆盖哪怕其最基础内容。相反，以简要介绍与本书主题相关的拓扑某些方面结束附录。如 15.3 节强调，自发对称破缺与有序介质中缺陷存在紧密相关。缺陷分类历史上是拓扑在物理中第一个主要应用。Mermin 经典论文 [12] 给出物理友好导论到拓扑相关分支即同伦论。也见 [2] 第 4 章更数学阐述。在本书中同伦论作用边缘。完全不熟悉该主题的读者可只掌握上述文献前面同伦群基本定义。这里将涵盖 de Rham 上同调要素。这巧妙地把流形 $cal(M)$ 全局拓扑与 $cal(M)$ 上微分形式解析性质联系。上同调论在构造自发破缺对称性系统作用量中起重要作用。因此对本书第三、第四部分高度相关。

=== A.8.1 奇异同调

先从稍间接方式回忆 A.7.1 节引入的奇异链概念。$cal(M)$ 上奇异 $p$-链实矢量空间，此后更精确记为 $C_p(cal(M),RR)$，在边界算符 (A.124) 作用下形成序列，

#eqn("A.134", $ dots.c arrow.r^(partial_(p+2)) C_(p+1)(cal(M),RR) arrow.r^(partial_(p+1)) C_p(cal(M),RR) arrow.r^(partial_p) C_(p-1)(cal(M),RR) arrow.r^(partial_(p-1)) dots.c . $)

空间 $C_p(cal(M),RR)$ 无限维。不过可识别源于 $C_p(cal(M),RR)$ 的某些有限维空间，携带 $cal(M)$ 拓扑信息。为此先引入 $p$-闭链子空间 $Z_p(cal(M),RR) equiv ker partial_p$，即没有边界的 $p$-链。同样，$p$-边界子空间 $B_p(cal(M),RR) equiv im partial_(p+1)$ 由是某个 $(p+1)$-链边界的 $p$-链组成。由于基本性质 $partial_p ∘ partial_(p+1)=0$，任何 $p$-边界都是 $p$-闭链。换言之，$B_p(cal(M),RR)$ 是 $Z_p(cal(M),RR)$ 子空间。商空间

#eqn("A.135", $ H_p(cal(M),RR) equiv Z_p(cal(M),RR) \/ B_p(cal(M),RR), quad 0 <= p <= n , $)

称为 $cal(M)$ 的第 $p$ 同调群。奇迹般地，尽管 $Z_p$ 与 $B_p$ 都无限维，此空间有限维。粗略说，$H_p(cal(M),RR)$ 是由 $cal(M)$ 中互不等价、无边界且自身不是任何 $(p+1)$ 维子流形边界的 $p$ 维子流形张成的形式矢量空间。

#subhead[例 A.23]

要看同调群如何联系 $cal(M)$ 拓扑，看非常简单例子有好处。首先，二维球面同调群为

#eqn("A.136", $ H_0(S^2,RR) tilde.eq RR, quad H_1(S^2,RR) tilde.eq 0, quad H_2(S^2,RR) tilde.eq RR . $)

$H_0(S^2,RR)$ 群反映 $S^2$ 连通事实。即 $S^2$ 上 0-链是 $S^2$ 上点及其形式线性组合。对任意两点 $P_1,P_2 in S^2$，形式差 $P_1-P_2$ 是连接它们的 1-链（曲线）边界。因此任意 0-链在添加 0-边界意义下等于 $S^2$ 上单点倍数。同时任意 0-链平凡是 0-闭链。因此 $H_0(S^2,RR)$ 一维。论证显然推广表明一般 $H_0(cal(M),RR) tilde.eq RR^k$，其中 $k$ 是 $cal(M)$ 连通分支数。

$H_1(S^2,RR)$ 平凡反映 $S^2$ 上没有不是某个 2-链（面积）边界的 1-闭链（闭曲线）。最后关于 $H_2(S^2,RR)$，显然 $S^2$ 上有一个不是 2-边界的 2-闭链即球面本身。$H_2(S^2,RR) tilde.eq RR$ 形式化观察：$S^2$ 上任意 2-闭链可形变为 $S^2$ 或其倍数。不证明地补充，上面二维球面同调群结果易推广到任意正 $n$ 的 $n$ 球面，

#eqn("A.137", $ H_0(S^n,RR) tilde.eq H_n(S^n,RR) tilde.eq RR, quad H_p(S^n,RR) tilde.eq 0 quad "对任意" 0 < p < n . $)

看另一个简单例子，二维环面 $T^2$,

#eqn("A.138", $ H_0(T^2,RR) tilde.eq RR, quad H_1(T^2,RR) tilde.eq RR^2, quad H_2(T^2,RR) tilde.eq RR . $)

零阶与二阶同调群背后推理与二维球面相同。$H_1(T^2,RR)$ 两个独立生成元来自把圆绕环面缠绕使其“内部”不位于环面上的两种方式。与球面一样，(A.138) 只是更一般陈述特例，对任意正 $n$ 的 $n$ 环面成立（不证明）,

#eqn("A.139", $ H_p(T^n,RR) tilde.eq RR^((n),(p)) quad "对任意" 0 <= p <= n . $)

顺带一提，同调群维数可组合成刻画流形拓扑的单一量：Euler 示性数，

#eqn("A.140", $ chi(cal(M)) equiv sum_(p=0)^n (-1)^p dim H_p(cal(M),RR) . $)

对 $n$ 球面与 $n$ 环面，有 $chi(S^n)=1+(-1)^n$ 与 $chi(T^n)=0$。

上面例子给出奇异同调概念背后基本几何直觉。但绝未解释如何实际求比球面更难 visualize 的流形同调群。如何计算同调群问题属于代数拓扑。物理导向文献通常遇到较老单纯同调概念。这使通过流形“三角剖分”求同调群成为可能，虽不直接。感兴趣读者可在 [2] 第 3 章找到更多细节。我将直接进行同调与 $cal(M)$ 上微分形式 Grassmann 代数联系。

=== A.8.2 de Rham 上同调

拓扑同调概念如何联系微分形式？基本思想是 $cal(M)$ 上任意 $p$-形式 $omega$ 可视为 $cal(M)$ 上奇异 $p$-链上线性函数，

#eqn("A.141", $ omega : c -> (c,omega) equiv integral_c omega, quad c in C_p(cal(M),RR) . $)

因此 $omega$ 可与 $C_p(cal(M),RR)$ 对偶空间 $C_p^ast(cal(M),RR)$ 元素等同。此外可在微分形式上建立“对偶”于 (A.134) 的结构，

#eqn("A.142", $ dots.c arrow.l^(dif) Omega^(p+1) cal(M) arrow.l^(dif) Omega^p cal(M) arrow.l^(dif) Omega^(p-1) cal(M) arrow.l^(dif) dots.c , $)

其中 $Omega^p cal(M)$ 记 $cal(M)$ 上微分 $p$-形式空间。类比 (A.134)，定义 $p$-上闭链空间 $Z^p(cal(M)) equiv ker dif|_(Omega^p cal(M))$ 为外微分消失的 $p$-形式组成。这类形式通常称为闭的。同样，$p$-上边界空间 $B^p(cal(M)) equiv im dif|_(Omega^(p-1) cal(M))$ 由等于某个 $(p-1)$-形式外微分的 $p$-形式组成。这类形式称为恰当的。由基本性质 (A.52)，每个恰当形式自动闭，因此 $B^p(cal(M))$ 是 $Z^p(cal(M))$ 子空间。商空间

#eqn("A.143", $ H^p(cal(M)) equiv Z^p(cal(M)) \/ B^p(cal(M)), quad 0 <= p <= n , $)

称为 $cal(M)$ 的第 $p$ de Rham 上同调群。根据 Poincaré 引理，每个闭 $p$-形式 $omega$ 可局部写成 $(p-1)$-形式 $sigma$ 的外微分，$omega=dif sigma$；证明与大量例子见 [3] 第 9 章。de Rham 上同调分类 Poincaré 引理全局有效性的障碍。因此它让我们获得 $cal(M)$ 流形全局拓扑信息。

看 de Rham 上同调与（奇异）同调联系，考虑 $p$-闭链 $c$ 与闭 $p$-形式 $omega$。Stokes 定理 (A.128) 保证若把 $omega$ 移动一个恰当 $p$-形式，或把 $c$ 移动一个 $p$-边界，$omega$ 在 $c$ 上积分不变。换言之，对任意 $(p-1)$-形式 $sigma$ 与任意 $(p+1)$-链 $d$,

#eqn("A.144", $ integral_(c + partial d)(omega + dif sigma) &= integral_c omega + integral_c dif sigma + integral_(partial d) omega + integral_(partial d) dif sigma \ &= integral_c omega + integral_(partial c) sigma + integral_d dif omega + integral_d dif(dif sigma) = integral_c omega , $)

其中为简洁我省略边界算符下标。这说明积分 $integral_c omega$ 只依赖 $c$ 作为 $H_p(cal(M),RR)$ 元素的等价类以及 $omega$ 作为 $H^p(cal(M))$ 元素的等价类。

由 (A.141) 定义的配对 $(c,omega)$ 因此表示 $H_p(cal(M),RR) times H^p(cal(M))$ 上双线性函数。de Rham 定理断言当流形 $cal(M)$ 紧致时，此双线性映射非退化。这意味着 $(c,omega)$ 对所有闭 $p$-形式 $omega$ 消失当且仅当 $c$ 是 $p$-边界；对所有 $p$-闭链 $c$ 消失当且仅当 $omega$ 恰当。立即推出空间 $H_p(cal(M),RR)$ 与 $H^p(cal(M))$ 同构。

双线性映射 $(c,omega)$ 建立（奇异）同调与（de Rham）上同调之间对偶。

对偶陈述高度非平凡。它只适用于商空间 $H_p(cal(M),RR)$ 与 $H^p(cal(M))$，不分别适用于 $p$-闭链与 $p$-上闭链（闭 $p$-形式）空间，或 $p$-边界与 $p$-上边界（恰当 $p$-形式）空间。幸运的是，所有不同 $p$-链类中最感兴趣的是同调群 $H_p(cal(M),RR)$。de Rham 定理随后允许用微分形式外微分 calculus 计算流形同调群。

#subhead[例 A.24]

任何流形上没有 $(-1)$-形式，因此没有恰当 0-形式。于是 $H^0(cal(M))$ 由所有闭 0-形式组成。对 $f in Omega^0 cal(M)$ 应为闭的条件 $dif f=0$ 成立当且仅当 $f$ 是分段常数函数，即在 $cal(M)$ 每个连通分支上为常数。结果 $H^0(cal(M))$ 计数 $cal(M)$ 连通分支。这与先前 $H_0(cal(M),RR)$ 结果及 de Rham 定理一致。

为说明更高次上同调群，考虑二维球面 $S^2$。由例 A.23 与 de Rham 定理知 $H^2(S^2) tilde.eq H_2(S^2,RR) tilde.eq RR$，这保证存在一个线性独立 2-形式其在 $S^2$ 上积分非零。这可自然选体积形式 （A.22）。另一方面，$S^2$ 第一 de Rham 上同调群平凡，因为 $H_1(S^2,RR)$ 平凡。得出结论：二维球面上 Poincaré 引理对 1-形式全局成立；任何闭 1-形式必然恰当。

比二维球面更有趣的是二维环面 $T^2$。这里由例 A.23 推出 $H^1(T^2) tilde.eq H_1(T^2,RR) tilde.eq RR^2$。容易猜两个独立非平凡闭 1-形式是什么。只需把 $T^2$ 想成笛卡尔积 $S^1 times S^1$。这给出 $T^2$ 上自然角坐标 $theta^(1,2) in (0,2 pi)$。形式 $dif theta^1,dif theta^2$ 闭但不恰当，因为角坐标非全局良定义。另一看法是把 $H_1(T^2,RR)$ 基 $c_a$ 想成绕环面的两个独立圆。则 $omega^a equiv dif theta^a \/ (2 pi)$ 是对应 $H^1(T^2)$ 对偶基，意义是 $(c_a,omega^b)=delta_a^b$。至于 $H^2(T^2) tilde.eq H_2(T^2,RR) tilde.eq RR$，同样容易猜其单个生成元可取 $dif theta^1 ∧ dif theta^2$，即环面上体积形式。

上述观察易推广到任意正 $n$ 的 $n$ 环面。只需把 $T^n$ 想成 $(S^1)^(times n)$ 并引入 $n$ 个角变量 $theta^a$,$a=1,dots.c,n$。随后预期 $T^n$ 第 $p$ de Rham 上同调群由 $dif theta^(a_1) ∧ dots.c ∧ dif theta^(a_p)$ 型 $p$-形式集生成，其中 $a_1,dots.c,a_p$ 是不同指标集。这表明 $H^p(T^n) tilde.eq RR^((n),(p))$，让我们理解同调相应结果 （A.139）。

#subhead[例 A.25]

例 A.21 表明闭形式可用于构造拓扑不变量。考虑定义在 $n$ 维流形 $cal(M)$ 上取值于靶流形 $cal(N)$ 的光滑映射 $f: cal(M) -> cal(N)$。若 $cal(M)$ 无边界且 $omega$ 是 $cal(N)$ 上闭 $n$-形式，则积分 $integral_(cal(M)) f^ast omega$ 在 $f$ 光滑形变下不变。但若 $omega$ 恰当，则 $f^ast omega$ 也恰当，其 $cal(M)$ 上积分由 Stokes 定理必然消失。因此非平凡拓扑不变量只能来自 $cal(N)$ 上非平凡上同调等价类。

拓扑不变量简单例子由 $S^2$ 上体积形式 (A.22) 提供。考虑定义在 $RR^2$ 上取值于 $S^2$ 的函数。遵循例 A.7 记号，用单位矢量 $bold(n): RR^2 -> S^2$ 表示函数。物理中 $bold(n)$ 可表示例如二维（反）铁磁体构型。现在假设函数在无穷远趋于常数。可把无穷远当作单点，有效把 $RR^2$ 变为紧致无边界流形。（通常说把 $RR^2$ 拓扑紧化为 $S^2$。）用 $S^2$ 上体积形式用 $bold(n)$ 表示并拉回到 $RR^2$，得到拓扑不变量

#eqn("A.145", $ w[bold(n)] = 1/(4 pi) integral_(RR^2) bold(n) dot (partial_x bold(n) times partial_y bold(n)) dif x dif y , $)

其中 $x,y$ 是 $RR^2$ 中笛卡尔坐标。归一化因子 $1\/(4 pi)$ 是约定的，确保 $w[bold(n)]$ 只取整数值。这是把 $bold(n)$ 当作映射 $S^2 -> S^2$ 的 Brouwer 度。

以 de Rham 上同调进一步有趣性质的闪电总结结束附录。好奇读者可在 [2] 6.4 节找到更多细节。对 $n$ 维紧致流形 $cal(M)$，把 $p$-形式 $omega$ 与 $(n-p)$-形式 $sigma$ 配对定义为双线性映射

#eqn("A.146", $ (omega,sigma) -> integral_(cal(M)) omega ∧ sigma . $)

容易看出若 $cal(M)$ 无边界且 $omega,sigma$ 都闭，积分结果只依赖 $omega,sigma$ 作为 $H^p(cal(M))$ 与 $H^(n-p)(cal(M))$ 元素各自等价类。此外，(A.146) 作为双线性映射 $H^p(cal(M)) times H^(n-p)(cal(M)) -> RR$ 结果非退化。因此空间 $H^p(cal(M))$ 与 $H^(n-p)(cal(M))$ 同构。这一事实称为 Poincaré 对偶。

#subhead[例 A.26]

已在例 A.24 看到同构 $H^p(cal(M)) tilde.eq H^(n-p)(cal(M))$ 起作用。不过 Poincaré 对偶也允许得出一般有效结论。例如对任意紧致连通无边界流形 $cal(M)$，它告诉我们 $H^n(cal(M)) tilde.eq H^0(cal(M)) tilde.eq RR$。让我们在 $cal(M)$ 为黎曼特例中展开此陈述意义。则任意 $n$-形式 $omega$ 表为 $omega=star f$，其中 $f$ 是 $cal(M)$ 上某函数。单个非平凡 $n$-闭链等价类代表可取 $cal(M)$ 本身。由 de Rham 定理，$omega$ 因此恰当当且仅当 $integral_(cal(M)) f=0$。恰当性意味着 $omega=star f = dif sigma$ 对某 $(n-1)$-形式 $sigma$。这导致

#eqn("A.147", $ f = star dif sigma = (-1)^n delta star sigma = (-1)^(n-1) "div"(star sigma)^sharp , $)

其中用了 (A.114) 以及余微分与散度定义。说白了，函数 $f$ 是某矢量场散度当且仅当 $f$ 在 $cal(M)$ 上积分为零。这推广物理中常用陈述。

有时所讨论流形具有笛卡尔积结构 $cal(M) times cal(N)$。$cal(M)$ 上任意微分形式 $omega$ 可提升到 $cal(M) times cal(N)$。形式上用投影 $pi_M: cal(M) times cal(N) -> cal(M)$ 把点 $(x,y)$ 映到 $x in cal(M)$ 完成。则对任意 $omega in Omega^q cal(M)$,$pi_M^ast omega$ 是 $cal(M) times cal(N)$ 上 $q$-形式。类似地，$cal(N)$ 上形式用投影 $pi_N: cal(M) times cal(N) -> cal(N)$ 提升。现在对 $cal(M)$ 上任意闭 $q$-形式 $omega$ 与 $cal(N)$ 上任意闭 $r$-形式 $sigma$,$pi_M^ast omega ∧ pi_N^ast sigma$ 是 $cal(M) times cal(N)$ 上闭 $(q+r)$-形式。此外 $pi_M^ast omega ∧ pi_N^ast sigma$ 上同调等价类只依赖 $omega$ 与 $sigma$ 的等价类。因此若知道 $cal(M)$ 与 $cal(N)$ 的 de Rham 上同调群，可获得 $cal(M) times cal(N)$ 一些信息。更非平凡的是，$cal(M) times cal(N)$ 上所有上同调生成元事实上都可用此方式恢复。这由 Künneth 公式表达，

#eqn("A.148", $ H^p(cal(M) times cal(N)) tilde.eq ⊕_(q+r=p) H^q(cal(M)) ⊗ H^r(cal(N)) , $)

其中 $⊗$ 表示矢量空间张量积。

#subhead[例 A.27]

圆 $S^1$ de Rham 上同调群为 $H^0(S^1) tilde.eq H^1(S^1) tilde.eq RR$。前者来自 $S^1$ 连通，后者最容易由 Poincaré 对偶得出。用 Künneth 公式 (A.148)，现在可递归构造 $n$ 环面所有 de Rham 上同调群。看二维环面 $T^2 tilde.eq S^1 times S^1$ 如何运作。零阶上同调群当然是 $RR$，因为环面连通。一阶上同调群为

#eqn("A.149", $ H^1(S^1 times S^1) tilde.eq [H^0(S^1) ⊗ H^1(S^1)] ⊕ [H^1(S^1) ⊗ H^0(S^1)] tilde.eq RR ⊕ RR tilde.eq RR^2 . $)

二阶上同调群类似

#eqn("A.150", $ H^2(S^1 times S^1) tilde.eq H^1(S^1) ⊗ H^1(S^1) tilde.eq RR ⊗ RR tilde.eq RR . $)

同样推理随后归纳证明 $n$ 环面 de Rham 上同调群为 $H^p(T^n) tilde.eq H^p((S^1)^(times n)) tilde.eq RR^((n),(p))$，正如例 A.24 所猜。

de Rham 上同调群与同伦群之间有简单关系，可用于从后者推导前者。精确陈述由 Hurewicz 定理提供（见 [4] 22.3 节）。设 $cal(M)$ 是紧致流形，$pi_p(cal(M))$,$p>1$ 是第一个非消失同伦群。则 $H^p(cal(M))$ 是第一个非消失 de Rham 上同调群（非零次数），且若把后者当作实矢量空间有 $H^p(cal(M)) tilde.eq pi_p(cal(M))$。附加假设 $pi_1(cal(M))$ 阿贝尔时，同样陈述对 $p=1$ 也成立。用对第 8 章有效作用量分类高度相关例子说明此定理用法。

#subhead[例 A.28]

稍用同伦论可求齐性空间 $G\/H$ 第二 de Rham 上同调群，其中 $G,H$ 是李群。需要同伦论的是同伦群正合列（见 [12] 第 9 节）,

#eqn("A.151", $ dots.c arrow.r pi_k(G) arrow.r pi_k(G\/H) arrow.r pi_(k-1)(H) arrow.r pi_(k-1)(G) arrow.r dots.c . $)

这意味着若 $pi_k(G)$ 与 $pi_(k-1)(G)$ 都平凡，则 $pi_k(G\/H) tilde.eq pi_(k-1)(H)$。假设 $G$ 紧致且单连通，$H$ 连通。则 $pi_1(G) tilde.eq pi_0(G) tilde.eq {e}$，因此 $pi_1(G\/H) tilde.eq pi_0(H) tilde.eq {e}$。齐性空间本身单连通。

接着用任意紧致连通李群 $pi_2(G)$ 平凡事实（[13] 附录 B）。因此 $pi_2(G\/H) tilde.eq pi_1(H)$。但已确立 $G\/H$ 单连通。Hurewicz 定理随后告诉我们 $H^1(G\/H) tilde.eq 0$ 且 $H^2(G\/H) tilde.eq pi_2(G\/H) tilde.eq pi_1(H)$。总结：设 $G$ 是紧致单连通李群，$H$ 是其连通子群。则齐性空间 $G\/H$ 第二 de Rham 上同调群作为实矢量空间同构于 $pi_1(H)$。由于按假设 $H$ 紧致，这意味着 $G\/H$ 第二 de Rham 上同调群生成元与 $H$ 的 $U(1)$ 因子一一对应 [14]。

#figcetz("A.1", [从北极 $N$ 对 $n$ 球面 $S^n$ 的球极投影（此处为 $n=1$）。], fig_A_1())
#figcetz("A.2", [流形 $cal(M)$ 与 $cal(N)$ 之间的光滑映射 $f$ 局部示意。], fig_A_2())
#figcetz("A.3", [由矢量场 $v = -y partial_x + x partial_y$ 生成的 Lie 输运。], fig_A_3())
#figcetz("A.4", [嵌入高维空间时不同点切矢量的比较示意。], fig_A_4())

#heading(level: 2)[参考文献]

#refs[
#ref(1)[M. Stone, P. Goldbart, *Mathematics for Physics: A Guided Tour for Graduate Students* (Cambridge University Press, Cambridge, UK, 2009). https://doi.org/10.1017/CBO9780511627040]
#ref(2)[M. Nakahara, *Geometry, Topology and Physics* (Institute of Physics Publishing, Bristol, 2003)]
#ref(3)[M. Fecko, *Differential Geometry and Lie Groups for Physicists* (Cambridge University Press, Cambridge, UK, 2006). https://doi.org/10.1017/CBO9780511755590]
#ref(4)[T. Frankel, *The Geometry of Physics: An Introduction* (Cambridge University Press, Cambridge, UK, 2012). https://doi.org/10.1017/CBO9781139061377]
#ref(5)[J.M. Lee, *Introduction to Smooth Manifolds* (Springer Science+Business Media, New York, 2013). https://doi.org/10.1007/978-1-4419-9982-5]
#ref(6)[T. Needham, *Visual Differential Geometry and Forms* (Princeton University Press, Princeton, 2021)]
#ref(7)[J.M. Lee, *Introduction to Riemannian Manifolds* (Springer International Publishing, Cham, 2018). https://doi.org/10.1007/978-3-319-91755-9]
#ref(8)[L. Brewin, Class. Quant. Grav. 26, 175017 (2009). https://doi.org/10.1088/0264-9381/26/17/175017]
#ref(9)[D. Gaiotto, A. Kapustin, N. Seiberg, B. Willett, J. High Energy Phys. 02, 172 (2015). https://doi.org/10.1007/JHEP02(2015)172]
#ref(10)[T. Brauner, J. High Energy Phys. 04, 045 (2021). https://doi.org/10.1007/JHEP04(2021)045]
#ref(11)[V.I. Arnold, *Mathematical Methods of Classical Mechanics* (Springer, New York, 1989). https://doi.org/10.1007/978-1-4757-2063-1]
#ref(12)[N.D. Mermin, Rev. Mod. Phys. 51, 591 (1979). https://doi.org/10.1103/RevModPhys.51.591]
#ref(13)[S. Weinberg, *The Quantum Theory of Fields*, vol. II (Cambridge University Press, Cambridge, UK, 1996). https://doi.org/10.1017/CBO9781139644174]
#ref(14)[E. D'Hoker, Nucl. Phys. B451, 725 (1995). https://doi.org/10.1016/0550-3213(95)00265-T]
]