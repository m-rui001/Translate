// 第 47 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(47, [用子集重要性采样在《雷神之锤 2》中做光源采样])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Tobias Zirr Karlsruhe Institute of Technology
]
#heading(level: 2)[摘要]
在路径追踪中,要快速计算高质量光照,好的随机光源采样与光栅图形中的光源剔除同样重要。为在《雷神之锤 2》中启用路径追踪,评估了多种方案;本章描述最终进入公开发布的光源采样方案,并讨论其与较新方法(ReSTIR \[4\]、实时路径引导 \[11\]、随机 lightcuts \[19\])的关系。最后利用离线渲染的降方差技术,扩展随机光源采样以支持多重重要性采样(MIS):结果算法可视为近期连续 MIS 框架 \[34\] 中提出的随机 MIS 变体;为此我们推导额外理论,引入伪边缘 MIS(pseudo-marginal MIS),仅对采样过程的部分变量边缘化即可有效降方差。

#heading(level: 2)[47.1　引言]
Q2VKPT 项目由 Christoph Schied \[25\] 创建,利用光追把所有类型光传输的模拟与滤波统一带入可玩游戏,以理解当前可行性与未来光追游戏图形待做之事。光追 GPU 带来新可能,但用好光追不易:仅光追不会自动产生真实图像;路径追踪可真实模拟光在虚拟场景中的传播散射,但朴素路径追踪优雅强大却昂贵、需长时间才稳定。即使用跨帧跨像素复用信息的自适应滤波 \[26,7,27\](类似 TAA),仍须控制方差以高效产生干净稳定图像。

#fig([图 47-1], [Q2VKPT 每像素一采样的路径追踪,有\/无降噪(用 ASVGF \[27\])。对所有光源均匀采样导致着色与阴影质量差(左,有\/无降噪均如此)。], image("../figures/ch47_fig01.png", width: 12.46cm))
#note([Q2VKPT 公开版实现分层重采样重要性采样(RIS) \[30,5\],在随机光量子集内做光与材质贡献的近似乘积重要性采样(中)。])
蒙特卡洛路径追踪追踪连接相机与光源的随机光路;光追解析可见性。要让着色估计稳健(少量路径样本高效收敛),随机路径须良好代表实际光照,即好重要性采样(IS)使路径密度贴合光传输分布,但很难:完美 IS 需预先预测通过任意散射的间接光分布。Q2VKPT 沿用离线电影渲染惯例 \[13,6,14,9\],路径追踪配合额外光源采样(下一事件估计 NEE)为每表面可靠找到相关光源:每个可见表面点追两条射线——一条阴影射线射向随机光源的随机点,该发射点采样须代表场景整体照明(采样特定发射体的概率正比其着色贡献,这是本章重点);另一条按材质散射比例采样的随机方向递归累积多次反弹。与实时光栅中的光剔除类似,每表面选对光源对画质关键:选错太频繁导致估计极不可靠,逼降噪器压掉离群值,也抹掉路径追踪本应产生的细节。

估计(NEE),以可靠找到每表面相关光源:每个可见表面点追两条射线……

#heading(level: 2)[47.2　概述]
本章介绍 Q2VKPT 中常数时间光源采样算法:用分层采样每帧每像素从可能很长的相关光源列表中取固定大小随机子集,故随时间快速命中所有光源;层化采样配合列表恰当局部性使子集代表场景完整光照;子集内可按精确估计的各光源影响在受控时间预算内做重要性采样。相比 ReSTIR \[4\] 等较新方法,本方法更原始、较不最优,但独立于时空数据结构(47.3)—ReSTIR 如何适配多次反弹留待未来研究。开发中也测试受电影制作启发的层次光源采样 \[10,20,19\]:层次聚类可一次估计多光源影响,快速排除远处暗光与方向错误光;但经验表明估计难精确(47.3)。

本章另一挑战是把 MIS 与子集采样结合。MIS 对限制常见情形(近处反射发射体的高光、紧邻被照面的发射体)方差关键;无 MIS 需激进钳制,可能损害路径追踪的物理外观。我们基于随机 MIS 框架(近期连续 MIS 提出)提出伪边缘 MIS,仅用随机子集的现成信息有效降方差,无需昂贵全边缘化概率密度。

#heading(level: 2)[47.3　背景]
游戏与电影场景可含大量光源,光源采样长期是学术与制作研究主题。目标是对所有光源 $L_l$（$l = 0, …, K − 1$）求和，它们从 $y ∈ L_l$ 向着色点 $x$（法线 $n$、BSDF $f_r$、视图方向 $o$）发光：

#align(center)[#text(size: 9.5pt)[$L_l$, $l = 0$]]
对所有着色点与大量光源精确计算太贵;蒙特卡洛积分对每着色点仅在一个随机光源的一个随机点上计算被积函数随机变量 F,使 $E[F]=L_(o):$

#note([yl(x) 把 x 投影到其正交平面。])
只要对所有有非零贡献的光源点采样概率非零,任何采样策略皆可:除以随机选光源概率 $P(L_(l))$ 与在 $L_l$ 上选点密度 $p(y|L_(l))$ 并补偿样本出现频率,期望中抵消。为快速得好估计需限制 F 对 $L_o$ 的偏差(方差 V\[F\]):当光源与 y 在贡献高处常被采样时可实现;理想是采样密度抵消着色被积函数 \[29\],使 F 对任意样本恒等于正确结果。

47.3.1 光源重采样:为在实时路径追踪中实现重要性采样,Bikker \[2\] 用重采样重要性采样(RIS) \[30,5\]:先采候选光源点集,再依贡献比例采最终点。Bitterli 等 \[4\] 的 ReSTIR 多方式优化:基于蓄水池采样 \[8\],不存候选点,任何时刻只保留一个暂定最终点;重采样结果可跨像素乃至多帧分层复用。通过时空分布采样努力,ReSTIR 快速对大量光源与候选发射体做重要性采样,低开销得高质量低方差着色。Q2VKPT 公开版的随机光量子集采样无 MIS 类似 Bikker 方法,但加入层化采样使屏幕误差分布更好、随机变量更少、避免在光源上生成大量候选点(47.4.3)。内部也试过蓄水池采样避免显式存候选贡献(47.4.4),但削弱蓝噪声伪随机数的收益,故公开版未用。本方法可扩展支持 MIS \[31\],有效降低方差及钳制导致能量损失,尤其反射材质;相比 ReSTIR 更原始,但易处理间接照明无需改动。

#heading(level: 3)[47.3.2　层次光源采样]
Shirley 等 \[29\] 描述不同光源形状采样策略;为减需考虑的光源数,把重要性预计算存八叉树。离线渲染常把光源组织为树后随机遍历 \[13,18\] 做多光源重要性采样;依性能权衡用高质量 BVH、混合质量两级 BVH \[21\] 或构建快的线性 BVH(LBVH)\[19\] 层次聚类。难点是从粗层聚合信息估计多光贡献:着色点靠近光簇甚至在其中时,各光贡献强依赖位置朝向。Estevez 与 Kulla \[10\] 用可靠性启发补贡献估计,估计不可靠就收集所有子树;随机 lightcuts \[19\] 结合 light cuts \[33\] 与光采样层次。变体在可靠性启发、选择光数、数据结构上不同,综述见 Moreau 与 Clarberg \[20\]、Estevez 与 Kulla \[10\]。实时渲染常在引入偏差下限制发光范围 \[28,3,14\] 减少考虑光数。Q2VKPT 试过类似 Moreau 与 Clarberg \[20\] 的光层次并改 Estevez 与 Kulla \[10\] 启发到实时,但缺自适应分裂(遇不可靠估计需遍历所有子树),算法难稳健,聚合估计常失败产生可见噪声;调优后先分裂再随机遍历的两阶段并行可能适用某些 GPU 应用,但随机树遍历造成非相干访存;动画中树更新可使分裂质量指标与拓扑剧变,采样质量时域不一致。我们更简单的子集选择避免这些问题。


#heading(level: 3)[47.3.3　样本复用与引导]
类似 ReSTIR 跨多像素帧分布重要性采样,更一般场景也有缓存复用信息:如光重要性分布重要性缓存 \[15\](渲染前在场景稀疏表面点分布)。缓存已用于直接 \[6\] 与间接 \[32,22\] 照明生产渲染。Dittebrandt 等 \[11\] 用数据结构与压缩支持在线学习实时光采样分布(也适用间接反弹),展示 Quake 2 RTX 结果。引导、学习、缓存、复用的典型挑战是相似性检测、适用性与过期;本章简单方法避开这些。

#heading(level: 2)[47.4　随机光量子集采样]
阴影射线追踪成本仍高,故沿用路径追踪惯例每着色点只选一个光源。看似可跳过许多光源着色计算,但那会产生大量噪声:仍须近似所有候选光源的贡献,才能按贡献比例选光 \[29\],使 MC 样本值接近正确结果。本节挑战是减少需近似贡献的光源数,同时保持采样每光概率约正比其相对所有光的贡献。

Q2VKPT 中每着色点有一(可能很长)相关发射体列表,由加载时为每级几何簇(BSP 节点)构建的潜在可见集(PVS)生成,附近动态光运行时追加。关卡相关光列表构建是游戏开发者已知问题(基于邻近启发并行网格\/簇剔除、PVS 等)。为缩短相关光索引列表 J,把 K 个相关光源贡献分成 S 部分,每部分遍历 K\/S 索引 $J_s$:

#align(center, image("../figures/ch47_eq02.svg", width: 3.00cm))
由此构造 MC 估计器 $F_s$:先随机选子集 $J_s$,再只从该子集采光索引 l:


#heading(level: 3)[47.4.1　实用跨步式子集]
Q2VKPT 用最大长度 R 的固定大小子集,把 K 个相关光索引列表分成 S=⌈K\/R⌉ 个子集。若 J 小则只有一个子集,采样最优。为让长子集保持代表性,用跨步选择(图 47-2):以变化起始偏移 s 取每第 S 个光:

#fig([图 47-2], [光源采样对每着色点从完整光列表的跨步"代表"子集做重要性采样,实现近似乘积重要性采样。], image("../figures/ch47_fig03.svg", width: 11.98cm))
理由:Q2VKPT 光几何来自关卡层次空间划分,空间共位发射体常内存共位,故跨步子集仍能反映其空间分布;而用一个偏移 s 选子集可享低差异随机变量之利:同一随机变量先选 S 个子集之一,再重映射区间以复用其值采样子集内光源;若每光源映射一个随机变量区间(按贡献比例),噪声呈现低差异点的规整抖动图案。

#heading(level: 3)[47.4.2　最坏情况方差分析]
$F_s$ 值可与理想估计器 F\* 比较(对所有相关光按 $"PDF" p(Y|L_(l))P(l|J)$ 做重要性采样):

#align(center, image("../figures/ch47_eq04.svg", width: 12.34cm))

#heading(level: 3)[47.4.3　两次扫描算法]
清单 47-1 为直接实现伪代码(图 47-2):光列表连接为数组 `light_pointers`;着色点 x 的 PVS 簇给索引范围 $["light"_("list", "begin"),"light"_("list", "end"));"light"_("contrib")$ 预测光源贡献(47.4.5)。先把 K 个光按步长 S 分成 $R="MAX"_("SUBSET", "LENGTH")$ 的代表子集,每 S 个光进同一子集;随机选起始偏移 $"subset"_("offset")$ 选子集;第一循环计算子集各光保守贡献权重存 $"is"_("weights")$ 并求和得归一化常数;之后随机阈值按贡献比例选一光,第二循环重迭代存权重直到前缀权重达阈值;最后算采样概率,乘发射体采点 PDF 得最终光源采样 PDF。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 47-1　用随机变量 ξ1 两次扫描从跨步随机子集采样光源。]
```

```
#align(center, image("../figures/ch47_eq05.svg", width: 4.46cm))
```
   S = light_list_end–light_list_begin
            MAX_SUBSET_LEN
    subset_stride = S
    subset_offset = ⌊ξ1 * S⌋
   ξ1 = ξ1 * S - ⌊ξ1 * S⌋

    total_weights = 0
    float is_weights[MAX_SUBSET_LEN]

    light_idx = light_list_begin + subset_offset
    for (i = 0; i < MAX_SUBSET_LEN; ++i) {
       if (light_idx >= light_list_end) {
          break
       }
       w = light_contrib(v, p, n, light_pointers[light_idx])
       is_weights[i] = w
       total_weights += w

       light_idx += subset_stride
    }

   ξ1 *= total_weights
    mass = 0

    light_idx = light_list_begin + subset_offset
    for (i = 0; i < MAX_SUBSET_LEN; ++i) {
       if (light_idx >= light_list_end) {
          break
       }
       mass = is_weights[i]

       ξ1 -= mass
       if not (ξ1 > 0) {
          break
       }
       light_idx += subset_stride
    }

    probability = mass / (total_weights * S)
    return (light_pointers[light_idx], probability)
```
#heading(level: 3)[47.4.4　一次扫描算法]
中间存储贡献权重会增寄存器\/内存压力;可避免存储与两次遍历(代价可能层化较差,如用蓝噪声时)。用增量采样(蓄水池采样 \[8\])保持相同概率但重新分配 ξ1 值域:每迭代光决定保留已选光或换为当前光;清单 47-2 为一次扫描伪代码。阈值 τ 保证最终保留概率仍正比贡献权重:给定步 i 选 $L_i$ 概率 $P_(s)(L_(i))=1−τ,$最终 $P(L_(i))=w_(i)/(Σ_(j) w_(j))$。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 47-2　用随机变量 ξ1 一次扫描从跨步随机子集采样光源。]
```

```
#align(center, image("../figures/ch47_eq06.svg", width: 4.47cm))
```
  S = light_list_end–light_list_begin
          MAX_SUBSET_LEN
  subset_stride = S
  subset_offset = ⌊ξ1 * S⌋
  ξ = ξ1 * S - ⌊ξ1 * S⌋

  selected = (light_idx: -1, mass: 0)
  total_weights = 0

  light_idx = light_list_begin + subset_offset
  for (i = 0; i < MAX_SUBSET_LEN; ++i) {
     if (light_idx >= light_list_end) {
        break
     }
     w = light_contrib(v, p, n, light_pointers[light_idx])
     if (w > 0) {
        τ = total_weights
           total_weights+w
        total_weights += w

        if (ξ1 < τ ) {
           ξ1 /= τ
        } else {
           selected = (light_pointers[light_idx], w)
           ξ1 = ξ1–τ
               1–τ
        }
        ξ1 = clamp(ξ1, 0, MAX_BELOW_ONE) // Avoid numerical problems.
     }

     light_idx += subset_stride
  }

  probability = selected.mass / (total_weights * S)
  return (selected.light, probability)
```

#heading(level: 3)[47.4.5　预测光源贡献]
预测单光源 $L_l$ 对着色点 x 的贡献本身是挑战(取决于材质、可见性、形状);可见性不可预测故忽略(ReSTIR、实时路径引导有所改进)。预测无阴影贡献用简单启发:先对光源中心求 BRDF,把光方向裁到表面地平线;为防高反射材质峰值误导,限制材质粗糙度;所有光源是三角形,通过把三角形投影到 x 周围球面算立体角(精确公式见 Arvo \[1\]);为保守界定余弦,构造法线 n 与朝地平线上最高光源顶点方向的点积。

更精确任意 BRDF 预测可参近期研究,如对面积光 \[16\] 与线光 \[17\] 用线性变换余弦(LTC)精确解析估计无阴影着色;单光源最优采样策略及相应解析积分 PDF 仍在研究,近年面积光 \[23\]、球光 \[24\] 有进展。

#heading(level: 2)[47.5　用伪边缘 MIS 降方差]
光源采样典型问题:高反射材质难预测光着色贡献(依可见性):

$f(y)=f_(r)(o,x,i)n^T i V(x,y)L_(l)(x,y)$ 对这类 BSDF 即使同一光源不同点 y 也差很大,使 $R_(L_(l)) f(y)"dy"$ 依赖光源精确形状与可见性。生产渲染常把此类着色交给其他采样技术,如按材质散射剖面采样方向光线找光。本节把此策略适配到 Q2VKPT 实时光源采样。

#heading(level: 3)[47.5.1　多重重要性采样]
MIS \[31\] 启发式决定信任哪种采样技术:每个贡献 f(y) 的样本点 y 可单独定由光采样(权重 w1)或 BSDF 采样(权重 w2)估计的比例;两技术以不同分布 p1(y)、p2(y) 生成同一点 y,加权和仍收敛到所需着色(式 47.11–47.12)。

#eqn("47.11", [ $ E_(p_2 (y_2) p_1 (y_1)) [ sum_(i=1)^2 w_i (y_i) frac(f(y_i), p_i (y_i)) ] = integral_(cal(L)) integral_(cal(L)) sum_(i=1)^2 w_i (y_i) f(y_i) product_(j != i) underbrace(p_j (y_j) dif y_j, integral_(cal(L)) p_j (y_j) dif y_j = 1) dif y_i $ ])

#eqn("47.12", [ $ = sum_(i=1)^2 integral_(cal(L)) w_i (y_i) f(y_i) dif y_i = integral_(cal(L)) (underbrace(sum_(i=1)^2 w_i (y_i), =1)) f(y) dif y. $ ])

平衡启发式权重 $w_(i)(y)=p_(i)(y)/Σ_(j) p_(j)(y)$ 可保留两者优点,且无论用哪种策略生成 y MC 估计形式相同:

#eqn("47.13", [ $ w_i (y) frac(f(y), p_i (y)) = frac(f(y), sum_j p_j (y)). $ ])

#heading(level: 3)[47.5.2　随机多重重要性采样]
下面把 BSDF 采样加入 Q2VKPT 光采样并适配 MIS,对光泽材质某些难例显著减噪与降噪器瑕疵(图 47-5)。挑战:算 MIS 权重分母 p1(y)+p2(y) 需知道从所有子集 $J_s$ 采样的边缘 PDF,而非仅一个子集;跨步方案中若射线以 p2 击中光,算 p1 至少需看该光源所在子集全部光。为免开销构造广义随机 MIS,避开对所有采点方式的边缘化(近期连续 MIS \[34\] 与广义离散 MIS \[12\] 讨论):设 $I_U$ 由均匀随机变量 $U=(u_1..u_(R))∈[0,1]^R$ 构造的子集,平衡启发式只对随机子集对应技术应用(式 47.14–47.15)。

#eqn("47.14", [ $ E_(p_2 (y_2 | U) p_1 (y_1 | U) p(U)) [ sum_(i=1)^2 frac(f(y_i), p_1 (y_i | U) + p_2 (y_i)) ] &= integral_(cal(U)) integral_(cal(L)) integral_(cal(L)) sum_(i=1)^2 frac(f(y_i), p_1 (y_i | U) + p_2 (y_i)) p_i (y_i | U) underbrace(p(U), =1) \
  &quad product_(j != i) underbrace(p_j (y_j | U) dif y_j, integral_(cal(L)) p_j (y_j | U) dif y_j = 1) dif y_i dif U $ ])

#eqn("47.15", [ $ &= integral_(cal(U)) sum_(i=1)^2 integral_(cal(L)) frac(f(y_i), p_1 (y_i | U) + p_2 (y_i)) underbrace(p_i (y_i | U) dif y_i, "注：" thin p_2 (y | U) = p_2 (y)) dif U \
  &= integral_(cal(L)) (underbrace(integral_(cal(U)) dif U, =1)) f(y) dif y. $ ])

#note([但注意这种朴素随机化可能使 MIS 权重对降方差失效:BSDF 采样击中不在当前随机子集 $I_U$ 中的光源时 p1(y|U)=0,MIS 实际失效。])


#heading(level: 3)[47.5.3　伪边缘 MIS]
为好的降方差须确保随机子集也帮助 BSDF 命中的光源。关键洞见:不必在全边缘化或全随机化间选择,可只对一个随机变量边缘化:若子集内各光各用一个随机变量 $u_(j)$ 选,可对 u1 边缘化同时复用其他随机变量选的源信息(式 47.16–47.18)。p1(y|U) 对 u1 边缘化简单,结果 PDF 只依 u1 是否把 l 加入 $I_U$;各事件概率乘相应 p1 值。只要保证任何 l 都能被 u1 选中,边缘密度 ∫p1(y|U)du1 对 BSDF 找到的任意 y∈$L_l$ 非零。

#eqn("47.16", [ $ E_(p_2 (y_2 | U) p_1 (y_1 | U) p(U)) [ sum_(i=1)^2 frac(f(y_i), integral_([0,1]) p_1 (y_i | U) dif u_1 + p_2 (y_i)) ] \
  &= integral_(cal(U)) sum_(i=1)^2 integral_(cal(L)) frac(f(y_i), underbrace(integral_([0,1]) p_1 (y_i | U) dif u_1 + p_2 (y_i), "注：不依赖" u_1)) p_i (y_i | U) dif y_i dif U $ ])

#align(center)[#text(size: 8.8pt, fill: luma(70))[(见式 47.14 与 47.15）]]

#eqn("47.17", [ $ = integral_([0,1])^(R-1) sum_(i=1)^2 integral_(cal(L)) frac(f(y_i), integral_([0,1]) p_1 (y_i | U) dif u_1 + p_2 (y_i)) (underbrace(integral_([0,1]) p_i (y_i | U) dif u_1, "注：" thin integral_([0,1]) p_2 (y | U) dif u_1 = p_2 (y))) dif y_i dif (u_2, ...) $ ])

#eqn("47.18", [ $ = integral_(cal(L)) (underbrace(integral_([0,1])^(R-1) dif (u_2, ...), =1)) f(y) dif y. $ ])


#heading(level: 3)[47.5.4　分层伪边缘 MIS]
完全独立采子集 $I_U$ 有缺点：同一光源可能不必要被选两次。用分层简化边缘化并可靠提高密度：定义分层随机子集 $J_U := J_("iS" + floor(u_("iS")))$，$i ∈ N_0$（47.19），即每个 $u_i$ 在长度为 $S$ 的跨步内选索引；图 47-3 示意。对给定 $y$，对负责选 $L_k$（$y ∈ L_k$）的 $u_j$ 边缘化：$p_1(y|U)$ 非零仅当 $J_U$ 在对应跨步 $[j S, (j+1) S)$ 含该光；$∫ p_1 dif u_j = (1/S) p_1(y|U)$，设 $u_j$ 使 $l ∈ J_U$（47.20）。这实际对不同 $y ∈ L$ 做不同边缘化，但式 47.18 推导在把 $L$ 积分分区域后仍成立，各区抵消不同边缘 PDF。

#fig([图 47-3], [为支持 MIS,随机光量子集在每个跨步内独立随机化;可计算 BSDF 射线命中发射体的附加采样权重:用命中发射体替换对应跨步所选光。], image("../figures/ch47_fig13.png", width: 11.98cm))






#heading(level: 2)[47.6　随机光量子集 MIS]
实现伪边缘 MIS 需改变随机采子集方式,使每个光采样子集都能容易构造类似等概率子集必含光追命中的特定发射体:在光列表每跨步独立随机(式 47.19),使每子集存在另一等概率子集在相应跨步用命中发射体替换其中一光(图 47-3)。清单 47-3 在光采样中识别该跨步并额外跟踪子集中除命中发射体跨步外所有光的总权重。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 47-3　用随机变量 ξ1 做光采样并提供 MIS 加权 BSDF 射线命中所需信息。]
```

```
#align(center, image("../figures/ch47_eq14.svg", width: 4.47cm))
```
  S = light_list_end–light_list_begin
          MAX_SUBSET_LEN
  subset_stride = S

  selected = (light_idx: -1, mass: 0)
  total_weights = 0

  // Additional information and randomization for MIS
  hit_caught = not hit_emitter
  other_weights = 0 // Weights excluding hit_emitter stride
  pending_weight = 0
  FastRng small_rnd(seed: ξ1, mod: S)

  light_offset = light_list_begin
  for (i = 0; i < MAX_SUBSET_LEN; ++i) {
     light_idx = light_offset + small_rnd()
     if (light_idx >= light_list_end) {
        // Detect if hit_emitter is in current stride.
        hit_caught ||= light_offset < light_list_end
                   && light_pointers[light_offset] <= hit_emitter
        break
     }
     w = light_contrib(v, p, n, light_pointers[light_idx])
     // Accumulate all weights outside hit_emitter's stride.
     wo = w
     if (not hit_caught && hit_emitter <= light_pointers[light_idx]) {
        // Is the emitter in this or the last stride?
        if (light_pointers[light_offset] <= hit_emitter)
           wo = 0 // This stride
        else
           pending_weight = 0 // Last stride
        hit_caught = true // Found hit_emitter
     }
     other_weights += pending_weight
     pending_weight = wo

     if (w > 0) {
        τ = total_weightstotal_weights+w ; total_weights += w

        if (ξ1 < τ ) { ξ1 /= τ }
        else { selected = (light_pointers[light_idx], w); ξ1 = ξ1–τ }
                                                  1–τ
        ξ1 = clamp(ξ1, 0, MAX_BELOW_ONE)
     }
     light_offset += subset_stride
  }
  // Compute pseudo-marginal probability of sampling hit_emitter.
  if (hit_caught)
     other_weights += pending_weight
  hit_w = light_contrib(v, p, n, hit_emitter)
  hit_probability = hit_w / ((other_weights + hit_w) * S)

  probability = selected.mass / (total_weights * S)
  return (selected.light, probability , hit_probability)
```
#heading(level: 3)[47.6.1　各跨步独立选光]
为每跨步独立采一光,用快速线性同余生成器(FastRng)每次迭代生成 \[0,S−1\] 整数(第 15 行);只用一个浮点随机数(如上节增量方案)通常不可行,因跨步宽与计数稍大就可能超随机位数。

#heading(level: 3)[47.6.2　识别命中发射体跨步]
射线偶然(如 BSDF 采样)命中发射体后,须识别其在光采样中的子集跨步,并用命中发射体权替换对应重要性权重。跟踪发射体在场景所有光列表中的偏移不易(真实应用有多个光列表)。解决:强制列表中发射体按内存地址(任意顺序)排序;排序后光采样中与子集其他光简单指针比较即可推断可能含 $"hit"_("emitter")$ 的跨步(清单 47-3 第 18、23 行),得仅含非重叠跨步光子集的权重和 `other_weights`;结合 $"hit"_(w)+"other"_("weights")$ 可算 MIS 所需伪边缘概率(第 48 行)。

#heading(level: 2)[47.7　结果与讨论]
所有变体在 NVIDIA GeForce RTX 2070、1920×1080 实时运行,帧时间 11–17 ms(含降噪)。实现在开源 Q2VKPT 项目 \[25\](基于 Vulkan 硬件光追扩展)。展示未滤波每像素一采样路径追踪输出(一次间接反弹)及用时空滤波变体 \[27\] 的输出。

#fig([图 47-4], [不同随机子集大小的光源重要性采样,每像素一采样,未滤波(上)与 ASVGF 降噪(下);子集越大采样质量越高,在更多样本与……], image("../figures/ch47_fig15.png", width: 12.49cm))
#note([光源;均匀采样下即使钳制路径追踪也高方差,因光源随机远近、在或不在高光焦点;导致结果不稳定,即使时域滤波仍运动闪烁;随机子集重要性采样有效降方差,即使 1 spp 也接近收敛。])
#heading(level: 3)[47.7.1　运行时间]
路径追踪一次间接反弹、子集大小 8 时 7–9 ms\/帧;按 47.6 每跨步单独偏移随机化比 47.4 规则间隔随机化多约 0.1 ms;启用 MIS 再加 1–1.5 ms(需计算跟踪额外量及 BSDF 命中点额外发射体纹理访问)。

#heading(level: 3)[47.7.2　子集大小]
图 47-4 显示子集大小影响质量,展示好重要性采样如何改善 MC 路径追踪:小随机子集每加一光噪声显著减少。Q2VKPT 选 8 平衡质量与性能,降噪后效果稳定;未优化实现中从 8 到 16 加 1 ms,到 32 再加 1.5 ms,到 64 再加 3 ms。

#fig([图 47-5], [有\/无 MIS 加权 BSDF 样本的光源采样,每像素一采样,未滤波(上)与降噪(下)。如预期,伪边缘 MIS 降低 RMSE(上排数字);上排插图显示 MIS 弥补光……], image("../figures/ch47_fig16.png", width: 12.49cm))
#note([仅光采样会低估贡献且太难采到地面光;无 MIS 需钳制样本以在运动下稳健降噪;下排插图:伪边缘 MIS 所需额外随机化破坏屏幕空间像素误差分层,运动下降噪略不稳。])
#heading(level: 3)[47.7.3　多重重要性采样]
MIS(光采样发射体与 BSDF 命中发射体)效果见图 47-5、47-6。两类情形 MIS 弥补光采样典型不足:第一,高光中心附近且发射体邻近时,发射体不同点评分差异大,近似乘积重要性采样无法预测整体精确贡献而给出误导权重;第二,紧邻发射体处距离平方反比使单个发射点贡献无界。两种情况下 MIS 识别 BSDF 采样更好(其密度良好覆盖高光峰与近点),故光样本降权、BSDF 样本升权,稳定估计。

#fig([图 47-6], [同图 47-5,有\/无 MIS 加权 BSDF 样本,每像素一采样;未滤波(上)与降噪(下),内嵌 RMSE。], image("../figures/ch47_fig17.png", width: 12.49cm))
#heading(level: 3)[47.7.4　分层]
无 MIS 的分层子集采样(47.4)配层化随机变量(蓝噪声点)效果好(图 47-7 左);加伪边缘 MIS(47.6)后不再如此:所需额外随机化破坏凸随机变量区间与光源对应,毁掉分层收益;图 47-7 中可见白噪声典型团块(独立随机变量)。降噪输出更高方差多数情况抵消 MIS 收益,故可能最好用无 MIS 版并在未来改进乘积重要性估计;图 47-7 右为修正分层问题的有偏 MIS 变体,代价是不可预测系统误差。

#heading(level: 2)[47.8　结论]
重要性采样与 MIS 等降方差技术不仅离线关键,在低样本实时路径追踪中更关键。对 Q2VKPT,即使简单重采样方法用小的随机场景光照子集也带来巨大质量提升;实时 MC 渲染加降噪的可行性取决于此类方差控制策略,因其直接影响帧缓冲中可用于重建正确稳定结果的可靠信息量。比我们方法更新的 ReSTIR \[4\]、实时路径引导 \[11\] 迈向更稳健技术,某些情况几乎不需降噪;期待结合稳健性与通用性产生更可靠多用途渲染算法。本章探索给 Q2VKPT 光采样加 MIS 的利弊:提出伪边缘随机 MIS 改善近似乘积重要性采样失败的难角例,但用例中因失去分层收益而作用有限;未来更成熟实时光采样与乘积重要性采样技术可能使其过时,但希望伪边缘随机 MIS 为穷举替代 PDF 时间有限的其他降方差设计提供启发。

#fig([图 47-7], [左:分层子集采样配蓝噪声点效果好,误差在屏幕空间良好扩散;中:无偏伪边缘 MIS 无法受益于分层随机变量,噪声呈典型团块……], image("../figures/ch47_fig18.png", width: 11.98cm))
#note([白噪声典型团块;纯光采样并发展更精确乘积重要性采样可能是未来更有前景方向;右列:可验证额外随机化是元凶,禁用它得到有偏结果但恢复屏幕空间分层;仅当每层子集足够代表整体照明时外观相似,实践中不可预测偏差可能不理想。])


#heading(level: 2)[致谢]
感谢 Christoph Schied、Addis Dittebrandt、Christoph Peters 关于光采样与 Q2VKPT 的讨论。Q2VKPT 由 Christoph Schied \[25\] 构建,感谢其贡献机会;其他贡献者:Johannes Hanika、Addis Dittebrandt、Florian Reibold、Stephan Bergmann、Emanuel Schrade、Alisa Jung、Christoph Peters。

#heading(level: 2)[参考文献]
#refentry("[1]", [Arvo, J. Stratified sampling of spherical triangles. In Proceedings of the 22nd Annual Conference on Computer Graphics and Interactive Techniques, pages 437–438, 1995. DOI: 10.1145\/218380.218500.])
#refentry("[2]", [Bikker, J. Ray Tracing for Real-Time Games. PhD thesis, Technische Universiteit Delft, 2012.])
#refentry("[3]", [Bikker, J. Real-time ray tracing through the eyes of a game developer. In IEEE Symposium on Interactive Ray Tracing, page 1, 2007. DOI: 10.1109\/RT.2007.4342583.])
#refentry("[4]", [Bitterli, B., Wyman, C., Pharr, M., Shirley, P., Lefohn, A., and Jarosz, W. Spatiotemporal reservoir resampling for real-time ray tracing with dynamic direct lighting. ACM Transactions on Graphics (Proc. SIGGRAPH), 39(4):148:1–148:17, 2020. DOI: 10.1145\/3386569.3392481.])
#refentry("[5]", [Burke, D., Ghosh, A., and Heidrich, W. Bidirectional importance sampling for direct illumination. In Proceedings of the Sixteenth Eurographics Conference on Rendering Techniques, pages 147–156, 2005.])
#refentry("[6]", [Burley, B., Adler, D., Chiang, M. J.-Y., Driskill, H., Habel, R., Kelly, P., Kutz, P., Li, Y. K., and Teece, D. The design and evolution of Disney’s Hyperion renderer. ACM Transactions on Graphics, 37(3):33:1–33:22, 2018. DOI: 10.1145\/3182159.])
#refentry("[7]", [Chaitanya, C. R. A., Kaplanyan, A. S., Schied, C., Salvi, M., Lefohn, A., Nowrouzezahrai, D., and Aila, T. Interactive reconstruction of Monte Carlo image sequences using a recurrent denoising autoencoder. ACM Transactions on Graphics, 36(4):98:1–98:12, 2017. DOI: 10.1145\/3072959.3073601.])
#refentry("[8]", [Chao, M.-T. A general purpose unequal probability sampling plan. Biometrika, 69(3):653–656, 1982.])
#refentry("[9]", [Christensen, P., Fong, J., Shade, J., Wooten, W., Schubert, B., Kensler, A., Friedman, S., Kilpatrick, C., Ramshaw, C., Bannister, M., et al. RenderMan: An advanced path-tracing architecture for movie rendering. ACM Transactions on Graphics, 37(3):30:1–30:21, 2018. DOI: 10.1145\/3182162.])
#refentry("[10]", [Conty Estevez, A. and Kulla, C. Importance sampling of many lights with adaptive tree splitting. Proceedings of the ACM on Computer Graphics and Interactive Techniques, 1(2):25:1–25:17, 2018. DOI: 10.1145\/3233305.])
#refentry("[11]", [Dittebrandt, A., Hanika, J., and Dachsbacher, C. Temporal sample reuse for next event estimation and path guiding for real-time path tracing. In Eurographics Symposium on Rendering—DL-Only Track, pages 39–51, 2020. DOI: 10.2312\/sr.20201135.])
#refentry("[12]", [Elvira, V., Martino, L., Luengo, D., and Bugallo, M. F. Generalized multiple importance sampling. Statistical Science, 34(1):129–155, 2019. DOI: 10.1214\/18-STS668.])
#refentry("[13]", [Fascione, L., Hanika, J., Leone, M., Droske, M., Schwarzhaupt, J., Davidovič, T., Weidlich, A., and Meng, J. Manuka: A batch-shading architecture for spectral path tracing in movie production. ACM Transactions on Graphics, 37(3):31:1–31:18, 2018. DOI: 10.1145\/3182161.])
#refentry("[14]", [Georgiev, I., Ize, T., Farnsworth, M., Montoya-Vozmediano, R., King, A., Lommel, B. V., Jimenez, A., Anson, O., Ogaki, S., Johnston, E., Herubel, A., Russell, D., Servant, F., and Fajardo, M. Arnold: A brute-force production path tracer. ACM Transactions on Graphics, 37(3):32:1–32:12, 2018. DOI: 10.1145\/3182160.])
#refentry("[15]", [Georgiev, I., Krivanek, J., Popov, S., and Slusallek, P. Importance caching for complex illumination. Computer Graphics Forum, 31(2pt3):701–710, 2012. DOI: 10.1111\/j.1467-8659.2012.03049.x.])
#refentry("[16]", [Heitz, E., Dupuy, J., Hill, S., and Neubelt, D. Real-time polygonal-light shading with linearly transformed cosines. ACM Transactions on Graphics (Proc. SIGGRAPH), 35(4):41:1–41:8, July 2016. DOI: 10.1145\/2897824.2925895.])
#refentry("[17]", [Heitz, E. and Hill, S. Linear-light shading with linearly transformed cosines. In W. Engel, editor, GPU Zen Advanced Rendering Techniques, pages 137–162. Black Cat Publishing, 2017.])
#refentry("[18]", [Keller, A., Wächter, C., Raab, M., Seibert, D., van Antwerpen, D., Korndörfer, J., and Kettner, L. The iray light transport simulation and rendering system. In ACM SIGGRAPH 2017 Talks, 34:1–34:2, 2017. DOI: 10.1145\/3084363.3085050.])
#refentry("[19]", [Lin, D. and Yuksel, C. Real-time stochastic lightcuts. Proceedings of the ACM on Computer Graphics and Interactive Techniques (Proceedings of I3D 2020), 3(1):5:1–5:18, 2020. DOI: 10.1145\/3384543.])
#refentry("[20]", [Moreau, P. and Clarberg, P. Importance sampling of many lights on the GPU. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 255–283. Apress, 2019.])
#refentry("[21]", [Moreau, P., Pharr, M., and Clarberg, P. Dynamic many-light sampling for real-time ray tracing. In High-Performance Graphics 2019—Short Papers, 2019. DOI: 10.2312\/hpg.20191191.])
#refentry("[22]", [Müller, T., Gross, M., and Novák, J. Practical path guiding for efficient light-transport simulation. Computer Graphics Forum, 36(4):91–100, 2017. DOI: 10.1111\/cgf.13227.])
#refentry("[23]", [Peters, C. BRDF importance sampling for polygonal lights. ACM Transactions on Graphics (Proc. SIGGRAPH), 38(4), July 2021. To appear.])
#refentry("[24]", [Peters, C. and Dachsbacher, C. Sampling projected spherical caps in real time. Proceedings of the ACM on Computer Graphics and Interactive Techniques, 2(1):1:1–1:16, June 2019. DOI: 10.1145\/3320282.])
#refentry("[25]", [Schied, C. Q2VKPT. http:\/\/brechpunkt.de\/q2vkpt\/, with source code at https:\/\/github.com\/cschied\/q2vkpt, 2019.])
#refentry("[26]", [Schied, C., Kaplanyan, A., Wyman, C., Patney, A., Chaitanya, C. R. A., Burgess, J., Liu, S., Dachsbacher, C., Lefohn, A., and Salvi, M. Spatiotemporal variance-guided filtering: Real-time reconstruction for path-traced global illumination. In Proceedings of High Performance Graphics. ACM, 2017.])
#refentry("[27]", [Schied, C., Peters, C., and Dachsbacher, C. Gradient estimation for real-time adaptive temporal filtering. Proceedings of the ACM on Computer Graphics and Interactive Techniques, 1(2):24:1–24:16, 2018. DOI: 10.1145\/3233301.])
#refentry("[28]", [Schmittler, J., Pohl, D., Dahmen, T., Vogelgesang, C., and Slusallek, P. Realtime ray tracing for current and future games. In ACM SIGGRAPH 2005 Courses, 23–es, 2005. DOI: 10.1145\/1198555.1198762.])
#refentry("[29]", [Shirley, P., Wang, C., and Zimmerman, K. Monte Carlo techniques for direct lighting calculations. ACM Transactions on Graphics, 15(1):1–36, 1996. DOI: 10.1145\/226150.226151.])
#refentry("[30]", [Talbot, J., Cline, D., and Egbert, P. Importance resampling for global illumination. In Proceedings of the Eurographics Workshop on Rendering, pages 139–146, 2005. DOI: 10.2312\/EGWR\/EGSR05\/139-146.])
#refentry("[31]", [Veach, E. and Guibas, L. J. Optimally combining sampling techniques for Monte Carlo rendering. In pages 419–428, 1995.])
#refentry("[32]", [Vorba, J., Karlík, O., Šik, M., Ritschel, T., and Křivánek, J. On-line learning of parametric mixture models for light transport simulation. ACM Transactions on Graphics (Proc. SIGGRAPH), 33(4):101:1–101:11, 2014. DOI: 10.1145\/2601097.2601203.])
#refentry("[33]", [Walter, B., Fernandez, S., Arbree, A., Bala, K., Donikian, M., and Greenberg, D. P. Lightcuts: A scalable approach to illumination. ACM Transactions on Graphics, 24(3):1098––1107, 2005. DOI: 10.1145\/1073204.1073318.])
#refentry("[34]", [West, R., Georgiev, I., Gruson, A., and Hachisuka, T. Continuous multiple importance sampling. ACM Transactions on Graphics, 39(4):136:1–136:12, 2020. DOI: 10.1145\/3386569.3392436.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
