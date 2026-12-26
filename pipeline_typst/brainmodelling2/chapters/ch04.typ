// 第 4 章 搏动的大脑：颅腔的界面耦合流—孔隙弹性相互作用模型
#import "../template.typ": *
#import "refs_ch04.typ": refs-ch04

= 第 4 章　搏动的大脑：颅腔的界面耦合流—孔隙弹性相互作用模型

#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Marius Causemann、Vegard Vinje、Marie E. Rognes]
]

#notebox[
  #text(weight: "bold", fill: c-main-d)[摘要]　脑的生物力学由组织、血液、脑脊液（CSF）与间质液之间的动态相互作用驱动，呈现出复杂的流动与位移模式。尽管这些动力学对正常脑功能至关重要，我们对颅内动力学的理解仍然有限，而且多种疾病都与 CSF 流动受损及颅内压升高有关。本文提出一个心脏搏动诱发的人体颅腔内搏动运动的计算模型。蛛网膜下腔与脑室系统中的 CSF 流动用时变 Stokes 方程建模，并与脑组织中的 Biot 孔隙弹性方程耦合，从而把颅内所有主要组成都纳入建模方法。以血液搏动性流入脑组织作为运动驱动，该模型使我们能够研究整个颅内系统的动力学。除建模方面外，我们展示了用 fTetWild 从表面网格创建体积多域网格，使用 FEniCS 扩展 Multiphenics 求解单体多物理场问题，并用 PyVista 与 K3D Jupyter 生成所得结果的动态、交互式独立动画。
]

== 4.1　引言

人体颅腔通常被视为一个近乎刚性的穹窿，其中三个主要组分相互作用：脉管系统（动脉、毛细血管和静脉）、充满脑脊液（CSF）的区室以及脑实质（Baldent, 2014）。由于所有这些组分基本上不可压缩，任何体积的增加都会导致颅内压（ICP）迅速升高并随后产生液体通量。事实上，心动周期中脑血容量的时间变化会诱发 CSF 与血流及组织运动的复杂周期性模式（Wagshul et al., 2011）。更具体地说，收缩期动脉血流入脑超过静脉流出，使脑体积膨胀，导致 ICP 升高并诱发颅腔内以及经椎管流入脊髓蛛网膜下腔的 CSF 流动。随后，舒张期静脉流出主导血管动力学，使 ICP 下降并引起 CSF 流动反向（Baldent, 2014）。

为建模这种脑—CSF 相互作用，我们把颅腔划分为两个三维区域：脑实质，记为 $Omega_p$，以及周围充满 CSF 的空间，记为 $Omega_f$（图 4.1）。两个区域共享一个公共界面 $Sigma = Omega_f inter Omega_p$，其法向量为 $bold(n)$，在 $Sigma$ 上由 $Omega_f$ 指向 $Omega_p$（在边界 $partial Omega$ 上指向外侧）。此外，$Gamma_"skull"$ 是 CSF 空间的外边界，刚性颅骨在此包住颅腔。区域的下边界分为两部分：脊髓的尾侧延续部分，记为 $Gamma_"SC"$，以及表示脊髓 SAS 边界的 $Gamma_"SAS"$。

#figcetz("4.1", [脑实质（$Omega_p$，粉色）与充满 CSF 的空间（$Omega_f$，蓝色）。中央的圆形充满 CSF 的空间表示脑室系统，它通过一条狭窄开口与颅内蛛网膜下腔相连。两个区域的界面记为 $Sigma$。此外，颅骨处的边界 $Gamma_"skull"$、脊髓处的 $Gamma_"SC"$ 与脊髓 SAS 处的 $Gamma_"SAS"$ 也已标出。], canvas({
  import draw: *
  let c-skull = rgb("#33506a")
  let c-brain = rgb("#a46270")
  let c-csf = rgb("#d8e7f3")
  let c-paren = rgb("#f6d3da")
  let c-ink = rgb("#23465f")
  // 颅骨外边界，内部为外周 CSF 空间
  circle((0, 0.1), radius: (5.15, 3.2), fill: c-csf, stroke: 1.3pt + c-skull)
  // 脑实质区域
  circle((-0.15, -0.12), radius: (4.25, 2.45), fill: c-paren, stroke: 0.9pt + c-brain)
  // 中央脑室（含 CSF 的圆形腔）
  circle((0, 0.35), radius: (0.72, 0.56), fill: c-csf, stroke: 0.9pt + c-skull)
  // 导水管：自脑室下行，在脑实质下缘开口于蛛网膜下腔
  let y-mouth = -2.55
  line((0, 0.05), (0, y-mouth), stroke: 0.24cm + c-csf)
  line((-0.12, -0.12), (-0.11, y-mouth), stroke: 0.6pt + c-skull)
  line((0.12, -0.12), (0.11, y-mouth), stroke: 0.6pt + c-skull)
  // 脑室下缘补描，形成清晰的导水管开口
  line((-0.16, -0.15), (-0.08, -0.21), stroke: 0.9pt + c-skull)
  line((0.08, -0.21), (0.16, -0.15), stroke: 0.9pt + c-skull)
  // 区域标注（放在各自区域内）
  content((-1.7, 2.8), text(size: 8.6pt, fill: c-ink, {[脑脊液空间 $Omega_f$]}))
  content((2.05, 0.85), text(size: 8.8pt, fill: rgb("#7a3b48"), {[脑实质 $Omega_p$]}))
  content((0, 0.38), text(size: 8pt, fill: c-ink, {[$bold("脑室")$]}))
  // 导水管标注与引线
  content((0.95, -1.8), text(size: 8pt, fill: c-ink, {[导水管]}))
  line((0.18, -1.78), (0.52, -1.78), stroke: 0.5pt + luma(80))
  // 界面 Σ、法向 n
  content((4.55, 0.95), text(size: 10pt, fill: c-ink, {[$Sigma$]}))
  line((3.88, 0.62), (4.32, 0.82), stroke: 0.5pt + luma(80))
  line((4.55, 0.12), (3.55, 0.12), stroke: (paint: c-ink, thickness: 0.8pt), mark: (end: "stealth", fill: c-ink, scale: 0.55))
  content((4.05, 0.42), text(size: 8.6pt, fill: c-ink, {[$bold(n)$]}))
  // 边界标注与引线
  content((0, 3.72), text(size: 8.3pt, fill: c-ink, {[颅骨边界 $Gamma_"skull"$]}))
  line((0, 3.54), (0, 3.33), stroke: 0.5pt + luma(80))
  content((-2.8, -3.78), text(size: 8.8pt, fill: c-ink, {[$Gamma_"SC"$]}))
  line((-2.5, -3.58), (-2.15, -2.95), stroke: 0.5pt + luma(80))
  content((2.45, -3.78), text(size: 8.8pt, fill: c-ink, {[$Gamma_"SAS"$]}))
  line((2.15, -3.58), (1.75, -3.0), stroke: 0.5pt + luma(80))
}), width: 84%)

=== 4.1.1　作为孔隙弹性介质的脑实质

我们把脑组织表示为具有单一流体网络的线孔隙弹性介质，该网络描述细胞外 CSF/间质液（ISF）空间。线孔隙弹性方程描述弹性固体变形与占据孔隙空间的流体之间的宏观相互作用，并强制弹性骨架的动量守恒以及介质内的流体质量守恒。这些方程可用三个场表示：位移 $bold(d)$、流体（孔隙）压力 $p^p$ 以及附加的总压力 $phi = alpha p^p - lambda "div" bold(d)$（Lee et al., 2017; Oyarzúa and Ruiz-Baier, 2016）。以无穷小应变张量 $epsilon(bold(d)) = 1/2 (nabla bold(d) + (nabla bold(d))^T)$ 和体积源项 $g$，方程为

#eq("4.1a", $ - "div"(2 mu_s epsilon(bold(d)) - phi I) = 0 quad "in" Omega_p times (0, T), $, above: 0.5em, below: 0.12em)
#eq("4.1b", $ phi - alpha p^p + lambda "div" bold(d) = 0 quad "in" Omega_p times (0, T), $, above: 0.12em, below: 0.12em)
#eq("4.1c", $ (c + alpha^2/lambda) partial_t p^p - alpha/lambda partial_t phi - "div"(kappa/mu_f nabla p^p) = g quad "in" Omega_p times (0, T), $, above: 0.12em, below: 0.55em)

其中 $kappa$ 表示渗透率，$c$ 为比储水系数，$alpha$ 为 Biot–Willis 系数。恒等算子为 $I$。线各向同性固体基质以 Lamé 常数 $mu_s$ 与 $lambda$ 参数化，而 $mu_f$ 表示渗透流体的黏度。注意式 (4.1a) 表述动量守恒，并用作用在弹性固体上的流体压力扩展了线弹性方程。此外，式 (4.1c) 源于流体质量守恒，把 Darcy 流模型与固体变形效应结合起来。该模型最初为描述地质力学而提出（Biot, 1941），此后在生物力学应用中得到了广泛采用。

=== 4.1.2　CSF 空间中的 Stokes 流动

CSF 区室中的流动可刻画为低雷诺数的自由流体流动，因此由 CSF 速度 $bold(u)$ 与流体压力 $p^f$ 的时变 Stokes 方程描述。在这些假设下，方程如下：

#eq("4.2a", $ rho_f partial_t bold(u) - "div"(2 mu_f epsilon(bold(u)) - p^f I) = 0 quad "in" Omega_f times (0, T), $, above: 0.5em, below: 0.12em)
#eq("4.2b", $ "div" bold(u) = 0 quad "in" Omega_f times (0, T), $, above: 0.12em, below: 0.55em)

其中 CSF 密度 $rho_f$ 与 CSF 黏度 $mu_f$ 为常数。

=== 4.1.3　净血流量作为搏动的驱动力

我们假定，由血液净流入脑实质引起的全脑范围血管扩张与收缩是运动的主要驱动力，并用 (4.1c) 中规定的搏动性源项 $g$ 来建模。因此，我们把净血流量视为 CSF/ISF 区室中的源项。虽然这在初看之下似乎过于简化，但可以从宏观层面上血液流入与 ISF 流入的相似性得到辩护：两者都导致脑实质的体积膨胀和孔隙压力的升高。现代成像技术可测量出入颅腔的动脉与静脉流，从而计算心动周期中的净脑血流量（Baldent, 2014）。不过为简单起见，我们令 $g$ 为时间上空间均匀的正弦曲线，频率为 $f$、振幅为 $A$：

#eq("4.3", $ g(t) = A dot.op sin(2 pi f t). $)

=== 4.1.4　组织—CSF 相互作用的耦合条件

除对两个区域的力学建模外，我们使用合适的界面条件来考虑脑组织与周围 CSF 之间的相互作用。我们在界面上强制法向通量连续 (4.4a)、动量守恒 (4.4b) 以及总法向应力平衡 (4.4c)。最后一个界面条件 (4.4d) 是 Beavers–Joseph–Saffman 条件，它把跨界面的切向速度跃变与界面自由流侧的剪切应力联系起来（Beavers and Joseph, 1967; Saffman, 1971）。据此，我们要求以下方程在多孔实质与充满 CSF 的空间之间的界面 $Sigma$ 上成立：

#eq("4.4a", $ bold(u) dot.op bold(n) = (partial_t bold(d) - kappa/mu_f nabla p^p) dot.op bold(n) quad "on" Sigma times (0, T), $, above: 0.5em, below: 0.12em)
#eq("4.4b", $ (2 mu_f epsilon(bold(u)) - p^f I) bold(n) = (2 mu_s epsilon(bold(d)) - phi I) bold(n) quad "on" Sigma times (0, T), $, above: 0.12em, below: 0.12em)
#eq("4.4c", $ -bold(n) dot.op (2 mu_f epsilon(bold(u)) - p^f I) bold(n) = p^p quad "on" Sigma times (0, T), $, above: 0.12em, below: 0.12em)
#eq("4.4d", $ -tau_i dot.op (2 mu_f epsilon(bold(u)) - p^f I) bold(n) = (gamma mu_f) / sqrt(kappa) (bold(u) - partial_t bold(d)) dot.op tau_i quad "on" Sigma times (0, T), quad i = 1, 2. $, above: 0.12em, below: 0.55em)

除法向 $bold(n)$ 外，我们还定义与界面相切的相互正交向量 $tau_i$（$i = 1, 2$），其中 $gamma > 0$ 为滑移率系数，是一个取决于多孔介质微观结构的无量纲常数。

=== 4.1.5　边界条件与初始条件

假定颅骨刚性，我们在颅骨边界 $Gamma_"skull"$ 上设置无滑移条件：

#eqn($ bold(u) = 0 quad "on" Gamma_"skull" times (0, T). $)

对脊髓边界 $Gamma_"SC"$，假定无位移且无通量：

#eqn($ bold(d) = 0 quad "and" quad kappa/mu_f nabla p^p dot.op bold(n) = 0 quad "on" Gamma_"SC" times (0, T). $)

最后，我们在脊髓 SAS 施加零牵引条件，允许 CSF 搏动性地流入和流出该区域：

#eqn($ (2 mu_f epsilon(bold(u)) - p^f I) dot.op bold(n) = 0 quad "on" Gamma_"SAS" times (0, T). $)

假定系统初始静止，初始孔隙压力为 $p_0$：

#eqn($ bold(u) = 0 quad "on" Omega_f times {0}, quad bold(d) = 0, quad p^p = p_0 quad "on" Omega_p times {0}. $)

== 4.2　脑—CSF 模型的多域网格生成

当前医学成像技术可提供整个颅腔的高分辨率空间图像。通常在图像预处理与分割之后，可以得到各相关部分 STL 格式的表面网格。我们在此演示如何以这类表面网格为起点，生成适用于 FEniCS 多物理场仿真的多域网格（具有若干子域和匹配界面的网格）。我们展示网格工具 fTetWild，并演示其对表面网格进行布尔运算的能力（Hu et al., 2020）。我们发现 fTetWild 特别适合从成像数据生成网格，因为它具有很强鲁棒性（不假设网格流形性、水密性以及无自交），其算法在输入表面网格所含三角形周围构造并划分具有用户定义精度的包络。

=== 4.2.1　通过表面定义区域

在真实三维区域上求解组织—CSF 相互作用模型超出了普通笔记本电脑的计算资源。为了在无需超级计算资源的情况下复现我们的结果，我们使用人体颅腔的低分辨率理想化表示。具体而言，我们由以下部分构建一个理想化几何（图 4.2）：

#glist(
  [最内层球体表示脑室；],
  [第二个较大的球体表示脑实质组织；],
  [最外层球体表示颅骨；],
  [细圆柱表示脊髓；],
  [较粗的圆柱表示脊髓周围充满 CSF 的空间；],
  [一个小而细的圆柱连接脑室与 SAS，表示中脑导水管。],
)

我们用 PyVista 生成这些表面网格（此处以脑室和导水管为例），并保存为 STL 格式：

```python
import pyvista as pv
stl_directory = Path("mesh/stls/")
ventricle = pv.Sphere(radius = 0.02)
aqueduct = pv.Cylinder(
    center=(0, 0.03, -0.03), direction=(0, 1, -1),
    radius=0.004, height=0.06).triangulate()
aqueduct.save(stl_directory / "aqueduct.stl")
ventricle.save(stl_directory / "ventricle.stl")
```

=== 4.2.2　创建几何表示

接着，我们指定一棵构造实体几何树，描述对表面网格执行布尔运算的顺序和类型：

#glist(
  [首先取脑组织组分（实质与脑干）的并集。],
  [然后从组织中减去脑室与导水管部分。],
  [最后取最外层球体与圆柱同前述步骤结果的并集。],
)

代码如下：

```python
import wildmeshing as wm
tetra = wm.Tetrahedralizer(epsilon=0.002, edge_length_r=0.05,
                           coarsen=False)
tetra.load_csg_tree(json.dumps(
    {"operation": "union",
     "right":
     {
         "operation": "difference",
         "left": {"operation": "union",
                  "left": str(stl_directory / "parenchyma.stl"),
                  "right": str(stl_directory / "cord.stl")},
         "right": {"operation": "union",
                   "left": str(stl_directory / "aqueduct.stl"),
                   "right": str(stl_directory / "ventricle.stl")},
     },
     "left":
     {"operation": "union",
      "left": str(stl_directory / "skull.stl"),
      "right": str(stl_directory / "canal.stl")},
     }
))
tetra.tetrahedralize()
point_array, cell_array, marker = tetra.get_tet_mesh()
```

所得多域几何与网格如图 4.2 所示。输入表面与生成体积网格表面之间的最大距离可用 `epsilon` 参数控制（指定相对包络尺寸），所需的相对边长用 `edge_length_r` 指定。若要生成更复杂的网格，只需更改输入表面网格和网格分辨率，并不会引入额外困难。作为例子，图 4.3 展示了按上述流程基于 Causemann 等（2022）所用表面网格生成的网格。相应代码包含在示例笔记本中。#footnote[见 https://zenodo.org/records/10818803。]

#figimg("4.2", [（A）理想化三维颅腔几何，由脑室与导水管（红）、脑实质与脑干（蓝）以及周围的 CSF 空间（灰/透明）组成。（B）由 fTetWild 生成的多域网格。], "figures/fig4_2.png", width: 80%)

#figimg("4.3", [a）用 fTetWild 基于 Causemann 等（2022）数据生成的由图像导出的网格示例。b）由图像导出的网格的脑室系统。], "figures/fig4_3.png", width: 78%)

=== 4.2.3　标记界面与边界

fTetWild 返回一个为各子域提供不同标识符的标记函数，但不为内部界面或外部边界生成面标记。因此我们使用 FEniCS 遍历网格中的所有面，检查相应单元的子域 ID，并识别内部界面。类似地，我们结合面位置与相应子域的子域 ID 来标记外部边界（$Gamma_"Skull"$、$Gamma_"SAS"$ 与 $Gamma_"SC"$）。

== 4.3　流—孔隙弹性问题的离散与实现

遵循 Ruiz-Baier 等（2022），我们在空间上用单体有限元形式离散模型，并在时间积分上采用隐式 Euler 格式。这里给出时间离散问题的变分形式，并讨论用 Multiphenics（Ballarin, 2023）的实现；Multiphenics 是一个 FEniCS 扩展，为子域限制变量提供关键功能。

=== 4.3.1　流—孔隙弹性界面问题的变分形式

根据 4.1.5 节定义的边界条件，定义如下函数空间：

#eqn($ H_(S K)^1 (Omega_f) = { bold(v) in H^1(Omega_f)^d : bold(v) |_(Gamma_"skull") = 0 }, $)
#eqn($ H_(S C)^1 (Omega_p) = { bold(v) in H^1(Omega_p)^d : bold(v) |_(Gamma_"SC") = 0 }, $)

其中 $H^1(Omega_i)$ 是标量函数的标准一阶 Sobolev 空间，其导数属于 $L^2(Omega_i)$，并配以区域 $Omega_i$ 上的经典 Sobolev 范数，$i in {P, F}$。

对时间离散采用固定步长 $Delta t > 0$、$N_t$ 个时间步的隐式 Euler 方法后，我们得到耦合问题的如下半离散弱形式：给定合适的初始条件 $bold(u)_0$、$p_0^f$、$bold(d)_0$ 与 $p_0^p$，求 $bold(u)_n in H_"SK"(Omega_f)$、$p_n^f in L^2(Omega_f)$、$bold(d)_n in H_"SC"(Omega_p)$、$p_n^p in H^1(Omega_p)$ 以及 $phi_n in L^2(Omega_p)$（$n in {1, 2, ..., N_t}$），使得

#eqn($
a^f(bold(u)_n, bold(v)) + b_1^f(bold(v), p_n^f) + b_2^Sigma(bold(v), p_n^p) + b_3^Sigma(bold(v), Delta t^(-1) bold(d)_n) &= F_n^f(bold(v)) quad forall bold(v) in H_"SK"(Omega_f) \
b_1(bold(u)_n, q^f) &= 0 quad forall q^f in L^2(Omega_f) \
b_3^Sigma(bold(u)_n, bold(w)) + b_4^Sigma(bold(w), p_n^p) + a_1^P(bold(d)_n, bold(w)) + b_1^p(bold(w), phi_n) &= F_n^p(bold(w)) quad forall bold(w) in H_"SC"(Omega_p) \
-b_2^Sigma(bold(u)_n, q^p) - b_4^Sigma(Delta t^(-1) bold(d)_n, q^p) + a_2^p(p_n^p, q^p) - b_2^p(Delta t^(-1) phi_n, q^p) &= G_n(q^p) quad forall q^p in H^1(Omega_p) \
b_1^p(bold(d)_n, psi) + b_2^p(psi, p_n^p) - a_3^p(phi_n, psi) &= 0 quad forall psi in L^2(Omega_p)
$)

其中变分形式为

#eqn($
a^f(bold(u), bold(v)) &= rho_f integral_(Omega_f) Delta t^(-1) bold(u) dot.op bold(v) + 2 mu_f integral_(Omega_f) epsilon(bold(u)) : epsilon(bold(v)) + (gamma mu_f) / sqrt(kappa) chevron.l P_T bold(u), P_T bold(v) chevron.r_Sigma \
b_1^f(bold(v), q^f) &= - integral_(Omega_f) q^f "div" bold(v), \
b_2^Sigma(bold(v), q^p) &= chevron.l q^p, bold(v) dot.op bold(n) chevron.r_Sigma \
b_3^Sigma(bold(v), bold(d)) &= - (gamma mu_f) / sqrt(kappa) chevron.l P_T bold(v), P_T bold(d) chevron.r_Sigma, \
b_4^Sigma(bold(w), q^p) &= - chevron.l q^p, bold(w) dot.op bold(n) chevron.r_Sigma, \
a_1^p(bold(d), bold(w)) &= 2 mu_S integral_(Omega_p) epsilon(bold(d)) : epsilon(bold(w)) + (gamma mu_f) / sqrt(kappa) chevron.l P_T Delta t^(-1) bold(d), P_T bold(v) chevron.r_Sigma, \
b_1^p(bold(w), psi) &= - integral_(Omega_p) psi "div" bold(w), \
a_2^p(p^p, q^p) &= (c + alpha^2/lambda) integral_(Omega_p) Delta t^(-1) p^p q^p + integral_(Omega_p) kappa/mu_f nabla p^p dot.op nabla q^p, \
b_2^p(psi, q^p) &= alpha/lambda integral_(Omega_p) psi q^p, \
a_3^p(phi, psi) &= 1/lambda integral_(Omega_p) phi psi
$)

以及线性泛函

#eqn($
F_n^f(bold(v)) &= b_3^Sigma(bold(v), bold(d)_(i-1) \/ Delta t) + rho_f integral_(Omega_f) bold(u)_(i-1) \/ Delta t dot.op bold(v), \
F_n^p(bold(w)) &= - b_3^Sigma(bold(w), bold(d)_(i-1) \/ Delta t), \
G_n(q^p) &= - b_4^Sigma(bold(d)_(i-1) \/ Delta t, q^p) - b_2^p(phi_(i-1) \/ Delta t, q^p) + integral_(Omega_p) g q^p + (c + alpha^2/lambda) p_(i-1)^p q^p.
$)

这里，$P_T$ 表示到界面切向的投影，$chevron.l dot.op, dot.op chevron.r_Sigma$ 表示迹空间 $H^(1\/2)(Sigma)$ 与其对偶空间之间的对偶配对。

采用 Taylor–Hood 型离散，我们用连续分片二次多项式逼近组织位移、流体速度与孔隙压力，并对总压力与流体压力使用连续分片线性函数。注意，任何其他 Stokes 稳定有限元对也会得到稳定的格式（Ruiz-Baier et al., 2022）。

=== 4.3.2　实现

为便于有限元实现，我们借助 Multiphenics——一个为 FEniCS 中块系统与子域函数空间提供附加功能的 Python 库。虽然 FEniCS(x) 也提供此类功能并正在继续开发，但 Multiphenics 的稳健性和便捷接口使其对多物理场问题特别有用。具体来说，我们可以如下定义流体速度 $bold(u)$、流体压力 $p^f$、位移 $bold(d)$、孔隙压力 $p^p$ 以及总压力 $phi$ 的函数空间：

```python
from multiphenics import *

W = FunctionSpace(mesh, "Lagrange", 1)
W2 = FunctionSpace(mesh, "Lagrange", 2)
V = VectorFunctionSpace(mesh, "Lagrange", 2)
H = BlockFunctionSpace([V, W, V, W2, W],
                       restrict=[fluidrestriction,
                                 fluidrestriction,
                                 porousrestriction,
                                 porousrestriction,
                                 porousrestriction])
trial_functions = BlockTrialFunction(H)
u, pF, d, pP, phi = block_split(trial_functions)
test_functions = BlockTestFunction(H)
v, qF, w, qP, psi = block_split(test_functions)
```

定义 `BlockFunctionSpace` 时，Multiphenics 允许用 `restrict` 参数配合 `MeshRestriction` 指定空间限制。`MeshRestriction` 保存所需函数空间空间范围的信息，并由 fTetWild 提供的子域标记生成。

接下来，我们实现单体形式各块的各个项（此处以 $a^f(bold(u), bold(v))$ 为例），并定义线性系统：

```python
# Create convenience functions for recurring terms
eps = lambda u: sym(grad(u))
P_t = lambda u: u - dot(u, n) * n
def tang_interf(u, v):
    return inner(P_t(u("+")), P_t(v("+")))*ds_Sigma
```

```python
# Define the individual blocks of the variational form
def a_f(u, v):
    return rho_f*dot(u/dt, v)*dxF \
         + 2*mu_f*inner(eps(u), eps(v))*dxF \
         + (gamma*mu_f/sqrt(kappa))*tang_interf(u, v)
...
lhs = [[a_f(u, v), b_1_f(v, pF), b_3_Sig(v, d/dt), b_2_Sig(v, pP), 0],
       [b_1_f(u, qF), 0, 0, 0, 0],
       [b_3_Sig(u, w), 0, a_1_p(d, w), b_4_Sig(w, pP), b_1_p(w, phi)],
       [b_2_Sig(u, qP), 0, b_4_Sig(d/dt, qP), -a_2_p(pP, qP), b_2_p(phi/dt, qP)],
       [0, 0, b_1_p(d, psi), b_2_p(psi, pP), -a_3_p(phi, psi)]]
rhs = [F_f_n(v), 0, F_p_n(w), -G_n(qP), 0]
```

Multiphenics 提供了用于组装块系统、设置边界条件以及求解块系统的高级函数。我们使用多波前直接求解器 MUMPS（Amestoy et al., 2000），先组装块系统，再建立 `PETScLUSolver` 求解器；它会保存第一次求解调用中计算的分解，从而大幅降低后续时间步的成本。此外，在开始主时间步进循环之前，我们定义相关的 Dirichlet 边界条件与时间相关源项 $g$；循环中更新源项、重新组装右端项、处理边界条件，最后调用直接求解器的求解函数：

```python
AA = block_assemble(lhs, keep_diagonal=True)
solver = PETScLUSolver(AA, "mumps")
bc_d = DirichletBC(H.sub(2), Constant((0,0,0)), bm, spinal_sas_id)
bc_u = DirichletBC(H.sub(0), Constant((0,0,0)), bm, skull_id)
bcs = BlockDirichletBC([bc_d, bc_u])
g = Expression("A*sin(2*M_PI*f*t)", f=1, t=0, A=0.01, degree=0)
times = np.linspace(0, T, num_steps + 1)
for t in times:
    g.t = t
    FF = block_assemble(rhs)
    bcs.apply(FF)
    solver.solve(block_function.block_vector(), FF)
    block_function.block_vector().block_function().apply("to subfunctions")
```

== 4.4　使用 PyVista 与 K3D 进行可视化

PyVista 是一个 Python 库，为可视化工具包（VTK）提供高级访问接口，用于复杂三维数据集的有力可视化（Sullivan and Kaszynski, 2019）。这里展示它与 K3D Jupyter 结合使用，生成时变交互式动画并保存为独立 HTML 页面，便于嵌入 Web 应用并与同事分享。与使用 ParaView 等基于 GUI 的软件制作动画相比，用脚本编写可视化可以在模型或输入数据变化后重新生成。此外，还可以自由利用丰富的 Python 生态来处理数据。虽然其他软件包（如 Mayavi、ParaView 或 VTK）也能用脚本制作三维动画，但 PyVista 因其广泛的基于 VTK 的功能与直观界面而尤为引人注目。

由于 PyVista 原生不支持时变数据集，我们把每个时间步对应的数据存入 PyVista `UnstructuredGrid` 对象的新数组：

```python
grid = pv.read("mesh/mesh.xdmf")
with meshio.xdmf.TimeSeriesReader("results.xdmf") as reader:
    points, cells = reader.read_points_cells()
    for k in range(reader.num_steps):
        t, point_data, cell_data = reader.read_data(k)
        for var, data in point_data.items():
            grid[f"{var}_{k}"] = data
```

接下来，我们提取多孔与流体子域，并应用 `clip` 过滤器显示区域内部。为可视化充满 CSF 的域中的流场，我们为每个时间步计算箭头字形，并按最大速度缩放：

```python
fluid = grid.extract_cells(grid["subdomains"] == fluid_id)
fluid_clip = fluid.clip()
arr_max = max([np.linalg.norm(fluid_clip[f"u_{t}"], axis=1).max()
               for t in time_indices])
arrows = []
for t in tqdm(time_indices):
    arr = fluid_clip.glyph(orient=f"u_{t}", scale=f"u_{t}",
                           factor=0.1/arr_max, tolerance=.005)
    arrows.append(arr)
```

为了使用 K3D，我们把 PyVista 对象转换为 K3D 对象，并加入 `k3d.plot`。为此使用 K3D 的 `vtk_poly_data` 函数，生成初始对象，并用时间点映射的 Python 字典设置随时间变化的属性（点/顶点位置、颜色属性）。以下以箭头字形为例：

```python
animation_t = np.linspace(0, 10, len(time_idx))
k3d_arrow = k3d.vtk_poly_data(arrows[0], color=hexcolor("white"),
                              side="double")
k3d_arr.vertices = {animation_t[t]: arrows[t].points for t in time_idx}
pl = k3d.plot(...)
pl += k3d_arrows
pl += ...
pl.display()
```

所得交互式图形的截图见图 4.4，可交互图形见随附笔记本。

#figimg("4.4", [用 K3D 生成的 $t = 0.18$ s 时刻交互式图形截图。可视化显示脑组织中的孔隙压力（颜色编码），箭头表示充满 CSF 的空间中对动脉血流入作出响应的 CSF 速度。后方的蓝色表面表示充满 CSF 的空间的外表面。], "figures/fig4_4.png", width: 78%)

== 4.5　导水管流量与 ICP 的后处理

心动周期中 ICP 的变化以及导水管搏出量（每个周期内来回通过导水管的 CSF 总量）是颅内搏动性的重要临床指标（Wagshul et al., 2011）。在网格划分步骤中定义第四脑室与导水管之间界面后，我们可以把流量作为相应内部面上的曲面积分来计算：

```python
u_time_series = [...]
dS = Measure("dS", domain=mesh, subdomain_data=boundary_marker)
n = FacetNormal(mesh)
aq_flow = []
for u in u_time_series:
    aq_flow.append(assemble(inner(u, n("+"))*dS(aqueduct_V4_id)))
```

我们观察到峰值导水管流量约为 0.03 ml/s，经过几个周期后，导水管流量与净血流入脑组织同步（图 4.5a）。

为计算 ICP 并研究 ICP 梯度，我们在充满 CSF 的空间中放置两个虚拟探针：一个在脑室球中心 $bold(x)_V = (0, 0, 0)$，另一个在导水管圆柱外端、SAS 中 $bold(x)_(A Q) = (0, 0.055, -0.055)$：

```python
ICP_time_series = [...]
ventricle_mid = Point(0,0,0)
icp_ventricle = [p(ventricle_mid) for p in ICP_time_series]
```

#figcetz("4.5", [a）多个心动周期内的导水管 CSF 流量。b）在脑室球中与导水管外端 SAS 中测得的 ICP，以及两个虚拟探针点之间的压力差（$Delta "ICP"$）。], grid(
  columns: (1fr, 1fr), column-gutter: 1.2em,
  canvas({
    import draw: *
    let xm = 6.4
    let ym = 1.9
    // 坐标框
    line((0, -ym), (0, ym), stroke: 0.6pt + luma(40))
    line((0, 0), (xm, 0), stroke: 0.6pt + luma(40))
    line((xm, -ym), (xm, ym), stroke: 0.6pt + luma(40))
    for (t, lbl) in ((0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8")) {
      let x = t / 8 * xm
      line((x, 0), (x, -0.09), stroke: 0.5pt + luma(40))
      content((x, -0.38), text(size: 7pt, {lbl}))
    }
    for (v, lbl) in ((-0.04, "−0.04"), (-0.02, "−0.02"), (0, "0"), (0.02, "0.02"), (0.04, "0.04")) {
      let y = v / 0.04 * ym
      line((0, y), (-0.09, y), stroke: 0.5pt + luma(40))
      content((-0.55, y), text(size: 6.5pt, {lbl}))
    }
    for (v, lbl) in ((-10, "−10"), (0, "0"), (10, "10")) {
      let y = v / 10 * ym
      line((xm, y), (xm + 0.09, y), stroke: 0.5pt + luma(40))
      content((xm + 0.38, y), text(size: 6.5pt, {lbl}))
    }
    content((xm / 2, -0.85), text(size: 7.5pt, {[时间 $t$ [s]]}))
    content((0.95, ym + 0.42), text(size: 7pt, fill: rgb("#1f5f8b"), {[导水管流量 [ml/s]]}))
    content((xm - 0.75, ym + 0.42), text(size: 7pt, fill: rgb("#b06a1f"), {[血流量 [ml/s]]}))
    // 净血流量曲线（橙色，约 1 Hz）
    let pts_b = range(0, 161).map(i => {
      let t = i / 20
      (t / 8 * xm, 1.55 * calc.sin(2 * calc.pi * 1.0 * t) * calc.exp(-0.06 * t))
    })
    line(..pts_b, stroke: 1.1pt + rgb("#c47a2c"))
    // 导水管流量曲线（蓝色，约 0.5 Hz，数个周期后与净血流量同步）
    let pts_a = range(0, 161).map(i => {
      let t = i / 20
      (t / 8 * xm, 1.35 * calc.sin(2 * calc.pi * 0.5 * t + 0.6) * (1 - calc.exp(-1.2 * t)))
    })
    line(..pts_a, stroke: 1.1pt + rgb("#1f5f8b"))
    // 图例
    line((0.3, ym + 0.05), (0.85, ym + 0.05), stroke: 1.1pt + rgb("#1f5f8b"))
    content((1.02, ym + 0.05), text(size: 6.8pt, {[导水管流量]}))
    line((3.0, ym + 0.05), (3.55, ym + 0.05), stroke: 1.1pt + rgb("#c47a2c"))
    content((3.72, ym + 0.05), text(size: 6.8pt, {[净血流量]}))
    content((xm / 2, -1.55), text(size: 8pt, {[(a)]}))
  }),
  canvas({
    import draw: *
    let xm = 6.4
    let ym = 1.9
    line((0, -ym), (0, ym), stroke: 0.6pt + luma(40))
    line((0, 0), (xm, 0), stroke: 0.6pt + luma(40))
    for (t, lbl) in ((0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8")) {
      let x = t / 8 * xm
      line((x, -ym), (x, -ym - 0.08), stroke: 0.5pt + luma(40))
      content((x, -ym - 0.38), text(size: 7pt, {lbl}))
    }
    for (v, lbl) in ((-0.05, "−0.05"), (0, "0"), (0.05, "0.05")) {
      let y = v / 0.05 * ym
      line((0, y), (-0.09, y), stroke: 0.5pt + luma(40))
      content((-0.5, y), text(size: 6.5pt, {lbl}))
    }
    content((xm / 2, -ym - 0.85), text(size: 7.5pt, {[时间 $t$ [s]]}))
    content((1.15, ym + 0.42), text(size: 7pt, {["ICP" [mmHg]]}))
    // 三条曲线：脑室 ICP、SAS ICP 与两者之差
    let pts_v = range(0, 161).map(i => {
      let t = i / 20
      (t / 8 * xm, 0.55 * calc.sin(2 * calc.pi * 1.0 * t + 0.4))
    })
    let pts_s = range(0, 161).map(i => {
      let t = i / 20
      (t / 8 * xm, 0.30 * calc.sin(2 * calc.pi * 1.0 * t + 0.4))
    })
    let pts_d = range(0, 161).map(i => {
      let t = i / 20
      (t / 8 * xm, 0.25 * calc.sin(2 * calc.pi * 1.0 * t + 0.4) + 0.08)
    })
    line(..pts_v, stroke: 1.0pt + rgb("#1f5f8b"))
    line(..pts_s, stroke: 1.0pt + rgb("#c47a2c"))
    line(..pts_d, stroke: 1.0pt + rgb("#3d8f6a"))
    // 图例
    line((0.25, ym - 0.15), (0.75, ym - 0.15), stroke: 1pt + rgb("#1f5f8b"))
    content((0.92, ym - 0.15), text(size: 6.5pt, {[脑室 ICP]}))
    line((0.25, ym + 0.12), (0.75, ym + 0.12), stroke: 1pt + rgb("#c47a2c"))
    content((0.92, ym + 0.12), text(size: 6.5pt, {[SAS ICP]}))
    line((0.25, ym + 0.39), (0.75, ym + 0.39), stroke: 1pt + rgb("#3d8f6a"))
    content((0.92, ym + 0.39), text(size: 6.5pt, {[$Delta "ICP"$]}))
    content((xm / 2, -ym - 1.55), text(size: 8pt, {[(b)]}))
  }),
), width: 100%)

与临床报道的 5–10 mmHg 的 ICP 时间变化（Wagshul et al., 2011）相比，我们发现脑室与 SAS 中的压力振荡都相对较小（小于 0.1 mmHg，图 4.5b）。这种差异很可能源于脊髓流出边界条件：如果没有附加阻力或脊髓 SAS 中的压力升高，CSF 会自由离开颅腔，因而 ICP 仅略微升高。这表明，考虑脊髓阻力对于获得生理上合理的 ICP 值至关重要。

== 4.6　小结与展望

本章提出了心动周期中人体颅腔内血流、组织运动与 CSF 流动之间动态相互作用的模型。此外，我们展示了在复杂、由图像导出的几何上进行多物理场仿真的关键技术步骤。特别地，我们展示了如何用 fTetWild 从表面网格生成体积多域网格，使用 FEniCS 扩展 Multiphenics 建立仅在子域上定义的函数空间的单体形式，并用 PyVista 与 K3D 生成结果的动态、交互式独立动画。

不过，我们仅简要涉及了模型结果及其生理相关性。Causemann 等（2022）利用同一模型的改进版本和由图像导出的三维几何，对临床测量与计算结果作了详细比较。此外，Unnerbäck 等（2018）和 Domogo 等（2023）探讨了 ICP 曲线形态的决定因素，而 Vinje 等（2019）研究了呼吸与心脏搏动对 CSF 流动及 ICP 动力学的贡献。另外，Linninger 等（2016）综述了 CSF 动力学的生理学与建模方法。最后，Fultz 等（2019）测量了人类睡眠中的血流、CSF 流动振荡与电生理活动，发现 CSF 动力学与神经及血流动力学节律之间存在重要联系。探索这些现象之间的耦合，为脑生物力学建模带来了众多研究方向。

== 参考文献

#reflist(refs-ch04)
