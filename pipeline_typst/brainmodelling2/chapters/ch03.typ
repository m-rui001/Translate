// 第 3 章 CSF 空间的分割、网格生成与建模
#import "../template.typ": *
#import "refs_ch03.typ": refs-ch03

= 第 3 章　脑脊液空间的分割、网格生成与建模

#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Martin Hornkjøl、Lars Magnus Valnes、Jørgen S. Dokken]
]

#notebox[
  #text(weight: "bold", fill: c-main-d)[摘要]　本章的目标是展示如何从大脑的表面三角剖分走向脑脊液（CSF）流动的建模。具体而言，模型将包括蛛网膜下腔、脑室系统，以及脑室中由脉络丛产生的 CSF。CSF 被建模为遵循 Stokes 方程，进而用有限元框架 FEniCS 和迭代求解器求解。计算得到的速度场与现有的实验和计算研究吻合良好。
]

== 3.1　引言

在医学研究与患者护理中，钆基对比剂等示踪剂被用作监测体液流动并推断体内溶质输运的替代手段。针对脑内溶质输运的具体研究，示踪剂通过腰椎鞘内注射引入受试者。示踪剂随脑脊液（CSF）从脊髓蛛网膜下腔（SAS）输运至脑（Ringstad et al., 2017）。在不同时间点用 T1 加权磁共振成像监测示踪剂的输运。由这些图像可知，CSF 流动在不同疾病中有所不同（Eide et al., 2021）。因此，患者个体化建模的需求显而易见，因为对大队列开展长时间跨度的详细研究并不可行。

已有若干计算模型被开发用于研究脑内示踪剂的输运（Valnes et al., 2020; Zapf et al., 2022）。这些模型考虑了示踪剂在脑组织中的细胞外扩散输运。然而，多项研究已经认识到流体流动在示踪剂输运中的重要性（Ray et al., 2021; Vinje et al., 2023），它们把医学图像与计算扩散模型进行比较，并得出结论：细胞外扩散不足以解释示踪剂在脑内的输运。

很少有研究同时考虑 CSF 流动与 SAS 中示踪剂的输运。Vinje 等（2019）考虑了中脑导水管中的 CSF 流动以及呼吸对 CSF 流动的影响。Hornkjøl 等（2022）是少数此类研究之一，采用了同时建模 CSF 与脑组织的多物理场方法。这些模型的计算成本更高，因为它们需要在分离的迭代方法或单体系统中求解多个偏微分方程。然而，要完整理解示踪剂输运的底层物理过程，这些模型可能是必需的。

在本章中，我们考虑 Hornkjøl 等（2022）研究的一个简化版本：利用通过 Valnes 和 Mardal（2024）所述方法得到的患者个体化表面，对 SAS 与脑室中的流体流动建模。特别注意的是确保脑室与 SAS 在传入 Surface-Volume-Meshing Toolkit（Mardal et al., 2022）的表面中被正确分辨。我们将用 Stokes 方程对流体流动建模，采用有限元方法离散，并在 FEniCS 中实现（Alnæs et al., 2015; Baratta et al., 2023）。

== 3.2　CSF 空间中流体流动的模型

假定 CSF 遵循 Stokes 方程，因为雷诺数非常低且流动为层流（Daversin-Catty et al., 2020; Mestre et al., 2018）。Stokes 方程可写为

#eq("3.1a", $ mu nabla^2 u - nabla p = 0 quad "in" Omega_F, $, above: 0.5em, below: 0.12em)
#eq("3.1b", $ nabla dot.op u = g quad "in" Omega_F, $, above: 0.12em, below: 0.12em)
#eq("3.1c", $ u = 0 quad "in" Omega_P, $, above: 0.12em, below: 0.12em)
#eq("3.1d", $ u = 0 quad "on" Gamma_(F P), $, above: 0.12em, below: 0.12em)
#eq("3.1e", $ mu nabla u dot.op n - p n = 0 quad "on" partial Omega_(p s), $, above: 0.12em, below: 0.12em)
#eq("3.1f", $ u = 0 quad "on" partial Omega without partial Omega_(p s), $, above: 0.12em, below: 0.55em)

其中 $Omega_F$ 为 CSF 区域，$Omega_P$ 为脑组织，$mu = 0.8 "mPa"$ 为水的黏度。式 (3.1b) 中的函数 $g$ 依赖空间位置，表示脉络丛（$Omega_(c p)$）中 CSF 的源/产生者（Weed, 1914）：

#eq("3.2", $ g = cases(0 & "in" Omega_F without Omega_(c p), g & "in" Omega_(c p)) $)

脉络丛是位于脑室内的毛细血管与细胞网络（Damkier et al., 2013）。本章只考虑侧脑室。关于脑室系统更详尽的介绍，参见 Rognes 等（2024，第 1 章）。

在 SAS 中测得的速度相当大，小鼠中的搏动速度为 10–40 μm/s（Bedussi et al., 2018; Mestre et al., 2018）。在人类中，枕骨大孔处测得约 5 cm/s 的搏动速度（Bradley et al., 2016）。在人类中测得 1–2 mmHg/m 的微小压力梯度，使用该值的计算研究表明，脑室系统和表面血管周围间隙中的整体速度约为 1 μm/s（Vinje et al., 2019）。这些 CSF 空间速度与脑实质中的速度形成鲜明对比，后者通常在 0.2 μm/min 量级（Nicholson, 2001; Rosenberg et al., 1980）。这促使我们把实质中的速度设为零，如式 (3.1c) 和 (3.1d) 所示。

图 3.1 突出了本章仿真中的重要区域。脉络丛为黄色。

#figimg("3.1", [脑的不同区域，包括 SAS、皮层灰质（CGM）、脑组织（BT）、脑室（V）与脉络丛（CP）。我们把脑组织和皮层灰质视为固体。因此流体只允许存在于 SAS、脑室和脉络丛中。], "figures/fig3_1.png", width: 54%)

傍矢状窦被选为流出通路，即式 (3.1e)，Hornkjøl 等（2022）也如此处理。也可以考虑其他可能的流体流出通路，例如筛板（Hladky and Barrand, 2014）。傍矢状窦表面允许自由流动，如图 3.2 所示。颅骨的其余部分由式 (3.1f) 施加无滑移条件。

== 3.3　流体流动仿真的网格创建

本节旨在创建由脑组织与 CSF 空间共同组成的网格。本章使用的大多数方法已在 Valnes 和 Mardal（2024，第 2 章）中详细描述。不过，我们还要补充获得适用于流体流动仿真的网格所需的额外步骤。

#figimg("3.2", [左图可视化脑周围的流体空间。右图显示仿真中考虑的各种界面。这里选择傍矢状窦作为出口，CP/V 表示脑室内与产生 CSF 的脉络丛之间的内部界面。], "figures/fig3_2.png", width: 86%)

=== 3.3.1　脉络丛

由于脉络丛是 CSF 的产生者，必须在网格中被正确分辨。它既可以表示为边界条件（排除脉络丛所在区域），也可以表示为流体区域中的源项。然而，为脉络丛设置合适的边界条件颇具挑战。因此，我们将其建模为 CSF 的一部分，并假定脉络丛产生 CSF 的速率为 0.5 L/天（Pardridge, 2016）。

脉络丛是薄结构，在磁共振图像中往往无法很好分辨。这导致 FreeSurfer 并不总能生成连续的分割，脉络丛可能位于脑组织内部而非脑室内。若发生这种情况，流体体积的网格划分会导致由小/扁四面体组成的退化网格。这些四面体又会导致非物理的仿真结果。为解决这些问题，可以在 Freeview 中手动分割脉络丛。不过这并非易事，应与专业人员合作完成。本章的模型使用 Valnes 和 Mardal（2024，第 2.3 章）所述的 `get_surface --choroid-plexus` 脚本。所得脉络丛表面见图 3.1。

=== 3.3.2　通过合并表面构建完整脑网格

我们的目标是创建带有边界 SAS 的脑网格。我们以 Valnes 和 Mardal（2024，第 2 章）创建的表面为起点，并做少量调整以满足需要。完整脚本及所有必要的 stl 文件 `create_mesh.py` 可在网上找到（Hornkjøl, 2024）。

首先，我们将以下表面载入 SVM-Tk：白质 `white.stl`、左半球软脑膜表面 `lh.pial.stl`、右半球软脑膜表面 `rh.pial.stl`、作为 SAS 边界的硬脑膜 `dura.stl`、脑室 `ventricles.stl`、左侧脉络丛 `lh.choroid.stl` 和右侧脉络丛 `rh.choroid.stl`。

在某些情况下，SAS 太薄而难以在网格中分辨。为确保包含一些 SAS，我们把 SAS 表面扩张几毫米。这可以用 SVM-Tk 中的 `adjust_boundary` 命令完成：

```python
bounding_surface.adjust_boundary(2)
```

数值 2 以输入网格的单位表示，在我们这里是毫米。我们还调用 Valnes 和 Mardal（2024，第 2.4.1 节）中的 `repair_surface` 方法修复表面中可能的缺陷。或者，也可以把 `adjust_boundary` 设为更小的值，使表面扩张得更少。

中脑导水管通常是网格中最薄的部分，连接第三和第四脑室。因此，我们希望把导水管作为独立子域加入，以便在 3.3.3 节中进行局部细化；为此我们创建导水管表面。这需要知道导水管的坐标。我们首先在 ParaView 中打开脑室表面文件并选择 `Hover Points On`，它会显示光标悬停点的坐标。我们在表面上选取两个点，分别表示导水管的顶部和底部，命名为 `p1` 和 `p2`。然后复制一份脑室表面并利用 `clip_aqueduct` 函数。该函数在 `p1` 和 `p2` 附近寻找垂直切口，再用这些切口裁剪脑室表面以创建导水管表面。结果见图 3.3；执行该过程的代码如下：

```python
aqueduct = svm.Surface(ventricles)
p1 = svm.Point_3(-7.0, -23.0, 4.0)
p2 = svm.Point_3(-6.9, -30.2, -5.6)
aqueduct = clip_aqueduct(ventricles, p1, p2)
```

构建好必要的表面后，我们可以把网格划分为六个子域，即 SAS、皮层灰质、其余脑组织、脑室、脉络丛和中脑导水管。带说明的代码见 Hornkjøl（2024），详细解释见 Mardal 等（2022，第 3 章与第 4.1 节）。

#figimg("3.3", [标记为独立子域的中脑导水管。], "figures/fig3_3.png", width: 62%)

=== 3.3.3　网格分辨率与细化

当把网格用于某个应用时，考虑其分辨率十分重要。这在诸如中脑导水管和 SAS 这样的薄区域尤为关键。若考察穿过这种薄区域的二维切片，并观察到所有顶点都位于流体—组织或流体—颅骨边界上，流动实际上就会被阻断。为避免这一点，可以在这些区域细化网格。制作更细网格的方法有多种：要么在生成网格时让 SVM-Tk 处理网格分辨率，要么在网格创建后对其进行细化。只要表面分辨得足够好，使用 SVM-Tk 以外的外部工具来细化网格往往更有利，因为：

#glistx((
  [SVM-Tk 不使用分布式计算来生成网格。],
  [SVM-Tk 不支持自适应网格细化。],
))

对于自适应和并行网格细化，可以使用 Plaza 和 Carey（2000）的算法，该算法已在 FEniCS（Alnæs et al., 2015）和 DOLFINx（Baratta et al., 2023）中实现。FEniCS 的脚本见（Mardal et al., 2022，第 4.5 章），而 DOLFINx 中类似细化例程的脚本见 Hornkjøl（2024）中的文件 `refine_mesh.py`。

== 3.4　有限元形式的实现

本节介绍如何在 DOLFINx（Baratta et al., 2023）中实现 3.2 节的方程。首先展示如何把 CSF 空间提取为单独的网格，用于流体流动仿真。

=== 3.4.1　载入网格并添加标记

SVM-Tk 可以生成 `.mesh` 文件，这些文件可用 meshio（Schlömer, 2024）转换为 `.xdmf` 文件。关于如何用 meshio 进行此转换的细节，见 Hornkjøl（2024）。另一种方法是直接从 `svmtk.Domain` 对象读取数据，从而直接连接 DOLFINx 与 SVM-Tk。我们利用函数 `unpack_mesh` 提取必要的分量。

```python
points, cells, markers, facets, f_markers = unpack_mesh(domain)
```

然后可把网格保存为 `.npz` 后再在 DOLFINx 中构造：

```python
filename = "brain_with_CSF.npz"
numpy.savez(filename, points=points, cells=cells,
            cell_tags=markers, facets=facets, facet_tags=f_markers)
```

以下代码把网格分布到 Python 脚本启动时指定的进程数上：

```python
domain, ct, ft = read_from_svmtk_npz(MPI.COMM_WORLD, filename)
```

这里 `ct` 是包含 SVM-Tk 子域标记的 `dolfinx.mesh.MeshTags` 对象，`ft` 是包含表面标记的 `dolfinx.mesh.MeshTags` 对象。

在 3.2 节中我们规定应通过傍矢状窦流出。然而，从 SVM-Tk 载入的 `facet_tags` 中并没有标注这一点。我们使用 Hornkjøl（2024）中的 `extend_facet_marker_with_outlet` 把傍矢状窦标记为流出边界。

```python
ft = extend_facet_marker_with_outlet(
    domain, ft, x_bounds=(-28, 4), y_bounds=(-100, 11), z_bound=40)
```

=== 3.4.2　子域的提取

本章不打算建模脑组织内的力学。因此，我们用 `dolfinx.mesh.create_submesh` 提取流体体积。

```python
fluid_markers = (1, 4, 5, 6)  # Markers for the fluid regions
fluid_cells = ct.indices[np.isin(ct.values, fluid_markers)]
mesh, c_map, v_map, _ = dolfinx.mesh.create_submesh(
    domain, ct.dim, fluid_cells)
cell_tags = transfer_meshtags_to_submesh(
    domain, ct, mesh, v_map, c_map)
facet_tags = transfer_meshtags_to_submesh(
    domain, ft, mesh, v_map, c_map)
```

变量 `mesh` 将作为后续小节中的计算域。此外，我们用 Hornkjøl（2024）中的 `transfer_meshtags_to_submesh` 把标记从完整网格转移到子网格，因为边界条件以及指定 (3.2) 中的 $g$ 都需要这些标记。

=== 3.4.3　求解 Stokes 问题

网格读入 DOLFINx 后，我们首先为速度与压力创建适当的 inf-sup 稳定有限元空间。

```python
cell = mesh.basix_cell()
P2 = element("Lagrange", cell, 2, shape=(3,))
P1 = element("Lagrange", cell, 1)
taylor_hood = mixed_element([P2, P1])
W = dolfinx.fem.functionspace(mesh, taylor_hood)
```

我们在 SAS 的所有单元上定义积分测度 `dx`，它可以限制到从 SVM-Tk 读入的任意标记。

```python
dx = ufl.Measure("dx", domain=mesh, subdomain_data=cell_tags)
```

`P2` 构造函数中的 `shape` 参数表示速度场应有多少个分量。接着，我们计算要在脉络丛中施加的 CSF 产生量。如前所述，采用 Pardridge（2016）的估计值并转换为适合仿真的单位。

```python
cp_marker = 5  # Integer id for choroid plexus
comm = mesh.comm
choroid_plexus_volume = dolfinx.fem.form(1*dx(cp_marker))
vol = comm.allreduce(dolfinx.fem.assemble_scalar(
    choroid_plexus_volume), op=MPI.SUM)
g_source = dolfinx.fem.Constant(mesh, production_value/vol)
```

Stokes 方程 (3.1a) 与 (3.1b) 的变分形式按标准方式得到：用检验函数与试探函数相乘并分部积分。出口条件 (3.1e) 是自然边界条件，因此不包含在变分形式中。我们用统一形式语言（UFL）（Alnæs et al., 2014）表示变分形式。

```python
mu = dolfinx.fem.Constant(mesh, water_viscosity)
(u, p) = ufl.TrialFunctions(W)
(v, q) = ufl.TestFunctions(W)
a = mu * ufl.inner(ufl.grad(u), ufl.grad(v)) * dx
a -= ufl.div(v) * p * dx
a -= q * ufl.div(u) * dx
L = -g_source * q * dx(cp_marker)
```

我们如下施加无滑移边界条件 (3.1d) 与 (3.1f)：

```python
W0 = W.sub(0)
V, _ = W0.collapse()
no_slip = dolfinx.fem.Function(V)
bcs = []
mesh.topology.create_connectivity(2, 3)
for marker in noslip_markers:
    facets = facet_tags.find(marker)
    fixed_dofs = dolfinx.fem.locate_dofs_topological(
        (W0, V), 2, facets)
    bcs.append(dolfinx.fem.dirichletbc(no_slip, fixed_dofs, W0))
```

由于 SAS 空间复杂，所形成的线性系统条件数非常高，进而导致迭代求解器的收敛性变差。为缓解这一点，我们为 Stokes 方程组装一个标准预条件子（Mardal and Winther, 2011）。以下代码片段展示如何组装该预条件子：

```python
P = mu * ufl.inner(ufl.grad(u), ufl.grad(v)) * dx
P += (1.0 / mu) * p * q * dx
p_compiled = dolfinx.fem.form(P)
P = dolfinx.fem.petsc.assemble_matrix(p_compiled, bcs=bcs)
P.assemble()
```

我们使用以 BoomerAMG（Henson and Yang, 2002）预条件的极小残差（MINRES）Krylov 子空间方法，高效地迭代求解线性方程组：

```python
opts = {"ksp_type": "minres", "pc_type": "hypre",
        "pc_hypre_type": "boomeramg",
        "ksp_error_if_not_converged": True,
        "ksp_atol": 1e-6, "ksp_rtol": 1e-6}
problem = dolfinx.fem.petsc.LinearProblem(
    a, L, bcs=bcs, petsc_options=opts)
problem.solver.setOperators(problem.A, P)
wh = problem.solve()
```

注意，在上面的代码片段中，我们把预条件子附加到了倒数第二行的线性问题上。

== 3.5　结果

流体域由 2 453 870 个四面体和 546 542 个顶点组成。速度函数空间有 11 518 224 个自由度，而压力空间有 546 542 个自由度。线性问题用 MINRES 方法迭代 1155 次求解，停止准则使用预条件后的残差范数。如此高的迭代次数是因为在复杂各向异性几何中 inf-sup 条件会退化（Chizhonkov and Olshanskii, 2000）。事实上，预条件矩阵的条件数估计为 927 000。还需要进一步工作来改进迭代求解器的收敛性，例如使用更先进的预条件子，如约束平衡区域分解预条件子（Li and Widlund, 2006）。速度场的流线见图 3.4。我们观察到最薄的中脑导水管处峰值约为 3.3 mm/s，SAS 中约为 2–4 μm/s。图 3.4 显示了速度大小的截面。速度场在脉络丛中有源，并流经脑室系统，在枕大池处出流进入 SAS。从那里，速度场向上扩散穿过 SAS，并从傍矢状窦流出。该模型得到的速度与 Bedussi 等（2018）、Mestre 等（2018）的小鼠实验研究结果相似，也与先前的仿真（Vinje et al., 2019）吻合良好。峰值内存使用量为 120 GB RAM，仿真分布在 20 个 CPU 上运行。

#figimg("3.4", [在网格上用 Stokes 方程计算得到的 CSF 速度场大小。网格经过剖切，使第三、第四脑室与中脑导水管可见。图的标度做了截断，最大速度截为 0.06 mm/s，以便看到脑室外的速度场。], "figures/fig3_4.png", width: 66%)

== 3.6　结论

本章展示了如何从大脑的表面三角剖分走向 CSF 空间中的流体流动仿真。得到的速度场与先前的工作和实验研究一致。这里所做的工作可以扩展到探索分子向脑内的输运。Hornkjøl 等（2022）正是这样做的：他们利用本章所述方法创建脑网格，计算由脉络丛产生 CSF 引起的速度场，并进一步用对流—扩散方程对分子输运建模。在假定实质中速度为零的情况下，该区域中的分子输运完全由扩散驱动，而在 CSF 空间中则同时存在扩散与对流。其他效应（如弥散）可通过修改扩散系数等方式加入。这项工作表明，SAS 在清除颅内区室溶质方面起着重要作用。本文工作另一个可能的扩展（Hornkjøl et al. (2022) 未涉及）是质疑实质中速度为零的假设：把实质视为多孔材料并求解 Biot–Stokes 方程，以考察它如何影响速度场与分子输运。

== 参考文献

#reflist(refs-ch03)
