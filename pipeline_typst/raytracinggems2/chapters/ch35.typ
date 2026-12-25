// 第 35 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(35, [Blobby 的光线追踪])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Manuele Sabbadin、Marc Droske　Weta Digital
]
#heading(level: 2)[摘要]
粒子在电影制作渲染中广泛用于各种效果。Blobbies（又称 metaballs）是很有用的图元，可衔接流体主体与快速运动的飞溅粒子之间的中间状态，并为液滴提供几何变化。各向异性可更好地表示细线结构。对此类精细几何结构做细分容易产生几何伪影，尤其在强运动模糊下，快门期间表面可能严重扭曲，或拓扑变化难以表示。解析地与等值面求交在鲁棒性与精度上有优势；直接在原始表示上操作可给出高度准确的空间与时间导数，用于过滤镜面高光。本章介绍一些算法工具，以鲁棒高效地与支持各向异性及高阶运动模糊的 blobby 表面求交。

#heading(level: 2)[35.1　动机]
特效元素的高质量渲染（图 35-1）要求在各种尺度上鲁棒准确地表示几何细节。细喷雾可用体积和粒子表示，而流体主体可成功应用形态表面化技术 \[8\]。隐式表面的高频细节，尤其在运动下，会给基于细分的技术带来挑战：扭曲与拓扑变化可能需要大量运动步来掩盖，并需特别小心避免潜在自相交造成的伪影。此外高曲率与法线随时间变化使镜面高光难以解析；空间 \[6, 11\] 与时间 \[10\] 抗锯齿技术可给出很好结果，它们依赖表面导数估计法线变化以转化为 Beckmann 粗糙度并计算光线微分。特别地，我们依赖可靠计算至多二阶及混合导数，这本身具有挑战性。Blobby 表面由 Blinn \[1\] 首次提出，基于给定粒子周围核函数的组合给出等值面的解析定义（图 35-2），所得表面光滑，可由带参数的紧凑点集表示，运动在拉格朗日表述下表达自然。但其基本形式更适合分子可视化而非流体：外表起伏，难以表示细结构。Blobby 定义可轻松扩展到各向异性表面化 \[12\]，克服这些问题，使其成为各种飞溅与液滴的 compelling 建模表示。由于表面由相互作用的粒子隐式定义，鲁棒高效求交需额外小心。我们介绍实践中使用光线追踪 blobby 的一些要素：；重新审视各向异性 blobby 粒子；；面向区间细化方法 \[9\] 定制的 BVH 遍历；；计算单个 blobby 函数的紧致边界。

#fig([图 35-1], [Blobby 在视觉特效中大量用于表示水花;各向异性……], image("../figures/ch35_fig01.png", width: 11.98cm))

#fig([图 35-2], [三个各向异性粒子形成的 blobby 场及相应等值面（绿）。每个粒子关联一个内球（橙）与一个包围球（蓝，包含支撑区域的最小球）。], image("../figures/ch35_fig02.svg", width: 11.98cm))
#heading(level: 2)[35.2　各向异性 blobby]
Blobby 粒子 Bi 由定义在时间 \[t0, t1\] 与空间上的隐式场 $ψ_i : [t_0, t_1]  ×  R^d → R$ 表示。一组 blobby 按如下方式定义隐式场 ϕ(t, x)：ϕ(t, x) = Σ ψi(t, x) – T，　(35.1)

其中 T 是影响不同 blobby 混合的阈值参数（图 35-2）。为可视化 ϕ，我们关心等值面 M(t) = {ϕ(t, ·) = 0}。聚焦经典 blobby 变体：ψi(t, x) = (1 – ‖x – xi(t)‖²\/Ri²)³（‖x – xi‖ \< Ri），否则为 0，　(35.2)　其中 xi(t) 定义粒子在时刻 t 的中心，Ri 为影响区域半径，即 blobby Bi 的包围半径。这很容易推广到各向异性粒子：ψi(t, x) = k(g(x – xi(t), x – xi(t)))，其中 k(y) = (1 – y)³，　(35.3)　g 为标量积 gA(u, v) = ⟨Au, Av⟩，编码各向异性与尺寸。特别地，对单位基 b0, b1, b2 与半径 R0, R1, R2，可令

$"Ai" = "diag"(1/R_0, 1/R_1, 1/R_2)  ·  [b_0 b_1 b_2]^T$。Ri 可依 T 轻松选取，使孤立 blobby 的等值面成为具有指定轴长 r1, r2, r3 的椭球。各向异性粒子情形下包围半径定义为 {R0, R1, R2} 的最大值；还定义内半径 ri 为 blobby Bi 不受其他 blobby 影响时包含于等值面内的最大球半径，等于 {r1, r2, r3} 最小值。形状算子 S、法线的时间导数、交点距离导数（见 \[10\]）等均可由水平集函数的基本导数 ∂tϕ、∇xϕ、Hess ϕ、∂t∇xϕ 轻松获得。形状算子对应 Weingarten 映射的矩阵表示：S = (1\/‖∇xϕ‖) P\[∇xϕ\] Hessϕ P\[∇xϕ\]，其中 P\[v\] = (id – v ⊗ v)，　(35.4)　可用于计算法线沿方向 v 的导数 DvN = S v。令 gi(t, x) = ⟨Ai(x – xi(t)), Ai(x – xi(t))⟩，则例如 ∂t∇xψi(t, x) = k″(gi) ∂t gi ∇x gi + k′(gi) ∂t∇x gi，　(35.5)　其中 ∂t gi(t, x) = –2⟨A(x – xi(t)), A ∂t xi(t)⟩，$∇ x "gi"(t, x) = 2A^T A(x – "xi"(t))$，$∂ t ∇ x "gi"(t, x) = –2A^T A ∂ t "xi"(t)$。　(35.6)　运动模糊仅表示为粒子中心 xi(t) 依赖 t 的参数形式。方程易扩展为支持时间相关度量 A(t) 以表示振荡或旋转。

#heading(level: 2)[35.3　BVH 与高阶运动模糊]
我们用经典 BVH 存储 blobby 并识别支撑区域与光线段重叠的粒子。每个 blobby 在 BVH 中表示为球（各向异性情形也如此，见 35.4 节），存储包围半径 Ri 与内半径 ri；为处理运动，还存储 t0 时刻速度 vi 与加速度 ai，从而表示高阶运动模糊而非仅线性运动。构建 BVH 时，包围盒须尽可能紧贴实际……

#fig([图 35-3], [高阶运动边界：给定包含输入曲线控制点的边界 B1、B2、B3，B12(t) = (1 – t)B1 + tB2 与 B23(t) = (1 – t)B2 + tB3 是 de Casteljau 插值第一次迭代两个控制点的边界……], image("../figures/ch35_fig03.svg", width: 11.98cm))
#note([B(t)=(1−t)B12(t)+tB23(t) 含时刻 t 的曲线求值。])
……几何体。物体运动时任务更棘手：最简单的包含整个轨迹的包围盒在快速运动下会因特定光线时刻的边界松而低效。更好的方案是利用速度与加速度在叶节点按时间插值边界，并把运动传播到树上层。线性运动模糊可在遍历时按光线时间线性插值包围盒 \[3\]，边界比包住整个运动路径紧得多。由于 de Casteljau 算法是线性插值的迭代版本，可轻松扩展到高阶 Bézier 插值：用控制点定义控制包围盒并在遍历中做 Bézier 插值（图 35-3）。因此只需把由速度 v 与加速度 a 在 \[0, 1\] 上定义的运动抛物线 xi(t) = pi(0) + t vi + (1\/2)t² ai　(35.7)　转换为 Bézier 形式：Bi(t) = (1 – t)² Pi,0 + 2(1 – t)t Pi,1 + t² Pi,2。　(35.8)　基变换为 Pi,0 = xi(0) = pi，Pi,1 = (1\/2)vi + Pi,0，Pi,2 = (1\/2)ai + vi + pi = xi(1)。由此得到每个叶节点控制点的边界，定义三个 Bézier 控制包围盒；与线性插值情形一样，控制包围盒向根聚合。

得到叶节点,定义三个 Bézier 控制包围盒;类似地……

#heading(level: 2)[35.4　求交方法]
定义光线 r = (o, d)，原点 o、方向 d、限制 \[smin, smax\]，参数化 r(s) = o + s d。我们希望确定最小交点距离 $s_("int")$ ；0，即满足 $ϕ(t, r(s_("int"))) = 0$ 的最小 s∈\[smin, smax\]，命中点记为 h。若沿光线的区间 I 内 ϕ(t, r(s)) 同时取正负值且单调，可用任意求根方法在 I 内找 h。可考虑包含全部 blobby 的包围盒并与光线求交，得到第一个区间猜测，再迭代二分直到满足条件。理论上可行，但实践中不可行：定义隐式场 ϕ 的 blobby 数量可能非常大，每次求值 ϕ(t, x) 需累加所有 blobby 贡献，而求根算法需在光线上多个不同点多次求值 ϕ。鉴于核函数支撑有限，只有少数 blobby 对 ϕ(t, x) 有贡献；自然可把 blobby 限制为包围盒与 r 相交者，但仍可能考虑大量离 h 太远而无贡献的 blobby。我们的目标是找到求根算法所需的 blobby 集合 A（包含所有 ψi(t, h) ≠ 0 的 Bi），同时尽可能丢弃更多。主要步骤：1. 确定 A 与区间初猜 I0 ⊆ \[smin, smax\]；2. 按从前到后顺序迭代细化 I0，直到得到恰含一个根的区间 In；3. 在 In 内求根（用标准迭代求根算法）。

#note([脚注 1:用 s 参数化射线,避免与时间 t 冲突。])
#heading(level: 3)[35.4.1　确定活动 blobby]
如前述，对 blobby Bi 可定义两个半径：包围半径 Ri（影响区域：‖x – xi‖ ；Ri 时 ψi(x) = 0）与内半径 ri（不受其他 blobby 影响时包含于其等值面内的最大球半径），分别关联包围球 $S_("bound"),i$ 与内球 $S_("inner"),i$。每次把光线 r 与 Bi 求交可得到四个值：$S_(i)[min]$、$S_(i)[max]$、$s_(i)[min]$、$s_(i)[max]$——前两者是光线与包围球两交点的 s 值，后两者对应内球交点。注意即使各向异性情形我们也对球求交，因为球求交比光线-椭球快。为保守剔除节点，取 Ri 为包围椭圆长半轴、ri 为内椭圆短半轴。确定考虑哪些 blobby 及区间 I0 时须区分两种情况：光线指向内部（如内部反射或向内透射）还是外部。两种情况都避免把 r 不与 $S_("bound"),i$ 相交的 Bi 加入 A。此外 BVH 遍历优先靠近光线原点的节点，如清单所示：

```
    void VisitChildren(Stack& S, Ray r, Node n) {
       float t0 = r.GetNearHitpointBounding(n.Child[0]);
       float t1 = r.GetNearHitpointBounding(n.Child[1]);

       int furthest = 0;
       if (t1 > t0) furthest = 1;

       if (r.IntersectBounding(n.Child[0]) && r.IntersectBounding(n.Child[1]))
          {
          S.Push(n.Child[furthest]);
          S.Push(n.Child[1 - furthest]);
          return;
       }
       if (r.IntersectBounding(n.Child[0]))
          S.Push(n.Child[0]);
       if (r.IntersectBounding(n.Child[1]))
          S.Push(n.Child[1]);
    }
```
#heading(level: 2)[朝向正面的追踪]
从外部击中等值面时，可断言：若击中 blobby Bi 的内球 $S_("inner"),i$，则无须把任何比 r 原点更远、且其包围球 $S_("bound"),j$ 不与 $S_("inner"),i$ 相交的节点 Bj 加入 A——因为 blobby Bj 无法影响命中点附近的隐式场（且因更远不能覆盖它）。只需检查：若 $S_(j)[min]$ ；$s_(i)[min]$ 则丢弃 Bj。下面清单给出光线原点在等值面外时找最近命中的简单实现，用栈记录遍历状态：

距 r 原点更远且其包围球 $S_("bound"),j$ 不与 $S_("inner"),i$ 相交。

```
（代码清单）
```
#heading(level: 2)[朝向背面的追踪]
从内部击中等值面时，不能沿用上述论证：击中内球 $S_("inner"),i$ 时，满足 $S_(j)[min]$ ；$s_(i)[min]$ 的节点未必不贡献于确定 h。例如一条相互连接的 blobby 链，光线从链一侧出发时须遍历所有 blobby 才能检测出口（图 35-9）。此时可用较弱条件丢弃沿光线部分 blobby：设 Bi 为 A 中 $S_(i)[max]$ 最大的节点；若所有仍待访问节点 Bj 都满足 $S_(j)[min]$ ；$S_(i)[max]$，就可停止收集节点，因为我们必然已在其间离开。与前一情形的关键区别是：前者可丢弃单个 blobby 并继续访问栈中其他节点，而这里只能确定整个访问何时可终止，无法确定某个具体粒子能否丢弃——因为栈中条目未按 S\[min\] 排序，后续才访问的节点可能使当前节点变为活动，即使它实际上太远而无贡献（图 35-9）。

我们在图 35-13 数据集上测试，并与收集沿光线全部 blobby 的版本比较：所提技术使渲染时间加速 24%。可以用堆替代栈，使算法每次迭代考虑最近条目并更早停止访问；这确是一种可选优化，但更新堆的额外成本未必值得。下面清单给出原点在等值面内时找最近命中的简单实现；为检查能否终止遍历，栈中每项现在保存插入时距光线原点的最小距离。

```
（代码清单）
```
#fig([图 35-4], [左：为更好说明创建集合 A 时须考虑的不同情形，我们使用由四个 blobby 构成的数据集，其包围球 $S_("bound", i)$ 相交……], image("../figures/ch35_fig04.svg", width: 11.98cm))
#align(center, image("../figures/ch35_eq05.svg", width: 11.70cm))
#note([对;绿色表示等值面;每个 blobby 用不透明色表示内球、半透明色表示包围球;右:BVH 使 B1、B2 共享父节点 N1,B3、B4 共享 N2。])
须更新 VisitChildren()，使每个新栈项压入 MinDistanceFromOrigin：取旧最小距离（当前栈顶的 MinDistanceFromOrigin）与将压入节点距离之较小值。对一般节点 n，做法如下：

```
  float minValue = S.Top().MinDistanceFromOrigin;
  S.Push(n, min(minValue, r.GetNearHitpointBounding(n)));
```
#heading(level: 2)[示例]
下面用图形说明算法如何工作。使用图 35-4 的 blobby 配置，改变光线原点与方向以呈现最常见情形：图 35-5 至 35-7 为从等值面外击中，图 35-8 至 35-10 为原点在等值面内。所有图中用虚线轮廓表示遍历结束时不属于集合 A 的 blobby（如图 35-6 中节点 B4）。

#heading(level: 3)[35.4.2　区间细化]
由集合 A 易得区间 I0 = \[min0, max0\]：只需让 r 与集合中所有 blobby 求交并如下计算边界：$"min0" = "Min"(S_(i)[min]) ∀"Bi"∈ A$，$"max0" = "Max"(S_(i)[max]) ∀"Bi"∈ A$。　(35.9)

#fig([图 35-5], [最简单情形：光线与内球 $S_("inner", i)$ 相交且……], image("../figures/ch35_fig06.svg", width: 11.98cm))
#fig([图 35-6], [与 B1 相交但未与其内球相交时，无法为后续交点设上界，因为不知道 B1 是否贡献于确定命中点。访问 N1 时，下一个处理的 blobby 为 B2，其……], image("../figures/ch35_fig07.svg", width: 11.98cm, height: 5.57cm))
#note([同理;处理 N2 并命中 B3 内球时,把 s3\[min\] 上界并在下次迭代丢弃 B4(因 S4\[min\]\>s3\[min\]);活动节点集含 B1、B2、B3,即使 B2 不贡献命中点。])
为保证区间 Ii 恰含一个根，充分条件是 ϕ 单调且区间两端符号不同。为隔离根，可使用著名的区间细化方法（如 \[7, 4\]）：连续细化光线段直到 s ↦ ϕ(t, r(s)) 远离零有界且单调（不含多根），即关于 s 的导数保证不为零。细化可用二分或区间 Newton 法 \[2\]（利用导数边界）。

#fig([图 35-7], [从外部命中时最不幸情形：光线 r 与许多……], image("../figures/ch35_fig08.svg", width: 11.98cm))
#fig([图 35-8], [从内部击中时，只有栈中所有条目都更远于当前上界才能停止……], image("../figures/ch35_fig09.svg", width: 11.98cm, height: 5.83cm))
#note([比较对象为 B2,其包围球不与 B1 相交;遍历可立即停止。])

#fig([图 35-9], [本例说明外部光线的准则为何不适用于内部光线：击中 B1 内球时取 S1\[max\] 为上界，B2 不与内球相交，若从外部命中会丢弃该节点继续；内部则……], image("../figures/ch35_fig10.svg", width: 11.98cm))
#fig([图 35-10], [内部光线的不幸情形：很快击中等值面，但有一条很长的连接 blobby 链，算法无法先验知道 B2 与……], image("../figures/ch35_fig11.svg", width: 11.98cm, height: 5.81cm))
#fig([图 35-9], [。], image("../figures/ch35_fig12.svg", width: 11.98cm, height: 5.72cm))
因此，对给定光线 r(s) = o + s d，求交距离区间依赖在任意子区间 \[smin, smax\] 上计算 f(s) = ϕ(t, r(s)) 及其导数 f′(s) 的边界；细化效率取决于边界紧致程度。

#fig([图 35-11], [通过识别单调区间计算 ψ 沿光线的边界。], image("../figures/ch35_fig13.svg", width: 11.98cm))
虽然可用区间算术 \[4\] 计算边界，但往往产生过松边界。我们改为计算单个 ψi 的紧致边界（图 35-11），再通过加法组合聚合；并利用 ψi ；0 事实提前终止“边界是否含根”的检查。计算 ψi 紧致边界可利用众所周知的事实：单调函数的边界由端点值给出。为简化，假定 o 位于中心 xi(t) 到光线的（关于 gA 的）投影处：

gA(xi(t) – o, d) = 0，　(35.10)

通过计算投影并相应平移 \[smin, smax\]。定义 α = gA(o – xi, o – xi)，β = gA(d, d)，则要找到 f(s) = k(α + s²β) = (1 – α – s²β)³ 的边界。由式 35.10 易见 f 的支撑为 \[–ξ, ξ\]，ξ = √((1 – α)\/β)；f 在 \[–ξ, 0\] 单调增、在 \[0, ξ\] 单调减，拐点在 –ζ、0、ζ（ζ = ξ\/√5，见图 35-11 右）。因此在 I = \[smin, smax\] 上计算 f 的边界，等价于在子区间 \[–ξ, 0\] ∩ I 与 \[0, ξ\] ∩ I 的端点求值；f′ 的边界类似，在裁剪到 I 的值 –ξ、–ζ、0、ζ、ξ 处求 f′。

#heading(level: 2)[注释]
值得一提：可把活动 blobby 存入区间树以加速区间细化每次迭代的所有候选查询；但由于前述限制 A 增长的策略，实现中未确认区间树在实践中能否摊销成本。此外，聚合 ψi 边界判断 ϕ(t, r(·)) 是否可能含根时，可利用所有 ψi 非负：若部分和的下界大于 –T，则它不会从远离零的状态恢复，因此不含根。对 GPU 实现，每条光线收集活动集 A 的方法不可行，因为元素数量无界；但区间细化方法也可在 any-hit 程序中即时累积区间边界（另见 \[9\]），按 35.4.1 节调整 smax。内部光线的策略原则上可行，但需修改栈以跟踪所有元素的最小距离。

#heading(level: 2)[35.5　结果]
我们在两个数据集上应用该光线追踪算法。第一场景由 500 个 blobby 组成，位置随机分布于单位半径球内，每个粒子带初速度与加速度。图 35-12 展示 BVH 如何高效渲染高阶运动模糊，以及沿表面连续导数的好处：我们用导数应用 Tessari 等人 \[10\] 的时间抗锯齿技术。第二资产由 1,221,370 个粒子组成，由模拟水碗爆炸并用类似 Yu 与 Turk \[12\] 的方法表面化生成。图 35-13 展示各向异性如何改善爆炸产生的细水线形状。我们用 Manuka \[5\] 在 24 CPU、1920 × 1080 分辨率的机器上运行全部测试。第一场景平均每秒 130 万条光线；第二资产中粒子重叠更多，平均每秒 236,000 条光线。

#fig([图 35-12], [上：由 500 个各向异性粒子组成的数据集静态帧。下：对单个粒子应用高阶运动模糊后的细节；右侧利用导数应用时间抗锯齿 \[10\]。], image("../figures/ch35_fig14.svg", width: 11.98cm))
#fig([图 35-13], [水碗爆炸情形中，水形成薄壁与细线图案；各向异性有助于保持这些结构的正确形状。上图对比各向异性与各向同性情形，其余图像展示……], image("../figures/ch35_fig15.png", width: 11.98cm))
#note([细水线细节,右侧为其导数。])
#heading(level: 2)[致谢]
感谢 Louis-Daniel Poulin 在特效渲染讨论中极有帮助的投入。

#heading(level: 2)[参考文献]
#refentry("[1]", [Blinn, J. A generalization of algebraic surface drawing. ACM Transactions on Graphics, 1(3):235–256, 1982. DOI: 10.1145\/357306.357310.])
#refentry("[2]", [Capriani, O., Hvidegaard, L., Mortensen, M., and Schneider, T. Robust and efficient ray intersection of implicit surfaces. Reliable Computing, 6:9–21, 2000. DOI: 10.1023\/A:1009921806032.])
#refentry("[3]", [Christensen, P. H., Fong, J., Laur, D. M., and Batali, D. Ray tracing for the movie ‘Cars’. In 2006 IEEE Symposium on Interactive Ray Tracing, pages 1–6, 2006. DOI: 10.1109\/RT.2006.280208.])
#refentry("[4]", [Díaz, J. E. F. Improvements in the Ray Tracing of Implicit Surfaces Based on Interval Arithmetic. PhD thesis, Universitat de Girona, 2008.])
#refentry("[5]", [Fascione, L., Hanika, J., Leone, M., Droske, M., Schwarzhaupt, J., Davidovič, T., Weidlich, A., and Meng, J. Manuka: A batch-shading architecture for spectral path tracing in movie production. ACM Transactions on Graphics, 37(3):31:1–31:18, Aug. 2018. DOI: 10.1145\/3182161.])
#refentry("[6]", [Kaplanyan, A. S., Hill, S., Patney, A., and Lefohn, A. Filtering distributions of normals for shading antialiasing. In Proceedings of High Performance Graphics, pages 151–162, 2016.])
#refentry("[7]", [Knoll, A. Ray Tracing Implicit Surfaces for Interactive Visualization. PhD thesis, School of Computing, Utah University, 2009.])
#refentry("[8]", [Museth, K. A flexible image processing approach to the surfacing of particle-based fluid animation (invited talk). In K. Anjyo, editor, Mathematical Progress in Expressive Image Synthesis I: Extended and Selected Results from the Symposium MEIS2013, pages 81–84. Springer Japan, 2014. DOI: 10.1007\/978-4-431-55007-5\_11.])
#refentry("[9]", [Singh, J. M. and Narayanan, P. J. Real-time ray-tracing of implicit surfaces on the GPU. IEEE Transactions on Visualization and Computer Graphics, 16(2):261–272, 2010. DOI: 10.1109\/TVCG.2009.41.])
#refentry("[10]", [Tessari, L., Hanika, J., Dachsbacher, C., and Droske, M. Temporal normal distribution functions. In Eurographics Symposium on Rendering—DL-only Track, pages 1–12, 2020. DOI: 10.2312\/sr.20201132.])
#refentry("[11]", [Tokuyoshi, Y. and Kaplanyan, A. S. Improved geometric specular antialiasing. In ACM SIGGRAPH Symposium on Interactive 3D Graphics and Games, 8:1–8:8, 2019. DOI: 10.1145\/3306131.3317026.])
#refentry("[12]", [Yu, J. and Turk, G. Reconstructing surfaces of particle-based fluids using anisotropic kernels. ACM Transactions on Graphics, 32(1):5:1–5:12, Feb. 2013. DOI: 10.1145\/2421636.2421641.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
