// 第 43 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(43, [高效无偏的 GPU 体积路径追踪])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Nikolai Hofmann、Alex Evans　NVIDIA
]
Nikolai Hofmann、Alex Evans　NVIDIA

#heading(level: 2)[摘要]
我们提出一组提高高质量体积路径追踪性能的优化，构建在无偏体积采样技术（即空碰撞追踪器 \[16, 8, 15\]）之上，体素数据存于 OpenVDB \[14, 13\] 树中。所提优化在现代 GPU 上总体实现 2× 到 3× 加速，内存占用约降低 6.5×。改进主要源于：用多级数字微分分析器（DDA）\[1, 11, 6\] 步进预先计算的边界网格；用密集间接纹理替换 OpenVDB 树顶层（类似虚拟纹理 \[3, 4, 17\]），同时保留一定稀疏性；以及用 GPU 支持的块压缩对体素数据量化编码。最后，我们考察各项优化的单独效果，涵盖随机过滤、密集间接纹理、压缩体素数据与单级……

#align(center, image("../figures/ch43_eq02.png", width: 11.26cm))
#note([相对基线实现的足迹,质量无明显损失(PSNR\>50 dB)。])
#fig([图 43-2], [一条穿过体积的路径示例：用距离采样沿主路径找到碰撞顶点；在每个顶点，透射率估计计算从光源到达的光子比例，沿阴影光线采样。], image("../figures/ch43_fig03.png", width: 14.50cm))
#heading(level: 2)[43.1　背景]
渲染体积数据（如图 43-1）是内存与计算密集型任务，综述见 Novák 等人 \[15\]。左图云由 1000 × 680 × 1224 密度值网格表示，若每体素存 32 位浮点需 3.3 GB；OpenVDB \[14\] 用树结构紧凑编码常数区域，仅需 585.2 MB。通过仔细量化，我们基于序列化的 OpenVDB 表示（NanoVDB \[12\]）重新编码为三张纹理，合计 86.7 MB，代价是一些量化误差；误差小到在渲染结果中不可见（43.5.3 节讨论），同时改善随机体积查找性能。数据结构须高效支持两个基本查询：距离采样与透射率估计——前者确定体积内散射事件之间路径段长度，后者计算光线段无交互穿过体积的概率，透射率用于估计阴影光线上的分数可见性（图 43-2）。在密度恒为 µc 的均匀介质中，无偏距离采样器很直接：按透射率的累积分布函数（Beer–Lambert 定律 \[9\]）对自由飞行距离 t 重要性采样：$F(t) = 1 – e^(–µ c t)$。　(43.1)

#fig([图 43-3], [局部与全局上界：空碰撞方法通过引入虚构介质使体积区域均匀化，把密度补成各区域分段常数；细分越细，这些上界越紧，被拒绝的样本越少。], image("../figures/ch43_fig04.png", width: 11.98cm))
#note([加入虚构物质。])
于是可用均匀随机数 ξ∈\[0,1) 采样自由路径：t = –ln(1 – ξ)\/µc。　(43.2)　对空间变化（非均匀）体积，须扩展该方案。我们用 delta tracking \[19\] 做自由路径采样、ratio tracking \[16\] 做透射率估计。两者核心思想都是通过引入不影响光传输的额外虚构物质使介质均匀化：用空碰撞密度填充最大（上界）µmax 与真实密度 µr 之间的空隙：µn(x) = µmax – µr(x)，从而可像均匀体积一样解析采样自由飞行距离。为恢复正确分布，每个碰撞必须按空物质与真实物质之比随机归类为空碰撞或真实碰撞：$p_("null") = µ n(x)/(µ r(x) + µ n(x))$。　(43.3)　我们希望最小化 $p_("null")$（这类碰撞是“浪费的工作”），即最小化 µmax：不用单一全局最大值，而把空间细分为更小区域并为每区域预计算局部 µmax，更紧密跟随 µr(x)（图 43-3）。这虽减少被拒的空碰撞，但光线须在每个区域边界分裂，以免离开计算上界的区域；分裂引入运行时开销，抵消更紧边界的收益。以典型分辨率与样本数渲染一帧路径追踪，这些算法需数亿次体积密度……

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 43-1　。]
```
    Dense Volume Range Texture Indirection Texture Atlas Texture
```
#fig([图 43-4], [用二维示例说明数据结构:稠密体积(左)被划分……], image("../figures/ch43_fig05.png", width: 12.67cm))
……求值。为使其在执行时间与内存带宽上都尽可能高效，下面给出一种对 GPU 友好的体积数据存储与查询数据结构。

#heading(level: 2)[43.2　压缩数据结构]
我们用三张纹理稀疏存储体积数据：图集纹理、间接纹理与最小\/最大范围纹理。类似 Crassin 等 \[4\] 并遵循 NanoVDB \[12\] 叶大小，把含数据的 8 × 8 × 8 体素组（如密度值）称为一个砖块，砖块打包进图集纹理。图集中的偏移存于密集间接纹理，它如页表般把空间位置链接到图集中的数据砖块；该方案处理稀疏性，也称虚拟纹理 \[17, 10\]。我们预计算并在范围纹理中存储每砖块体素的最小\/最大值（称 minorant 与 majorant），用该范围把图集纹理中的值缩放到 \[0, 1\]，从而以较低位深（如 UNORM 格式的 16 或 8 位，或硬件支持的块压缩 BC4 的 4 位）编码高动态范围值。在密度恒定区域（minorant = majorant，含空空间），砖块范围为 0，无需在图集中存唯一数据：间接纹理只需指向地址 0，其内容因空范围被忽略。数据结构概览见图 43-4。代码均在体素索引空间给出，任一轴一个单位对应相邻体素间距；体积查找对应清单 43-1 的 HLSL 代码。

#note([从图集省略;间接纹理编码每个砖块在图集中的位置。])
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 43-1　稀疏体积查找例程(HLSL)。]
```
    float lookup(int3 index) {
       int3 brick = index >> 3;
       float2 range = rangetex[brick]; // (minorant, majorant)
       uint3 ptr = indirecttex[brick].xyz;
       float value_unorm = atlastex[(ptr.xyz << 3) + (index & 7)].x;
       return value_unorm * (range.y - range.x) + range.x;
    }
```
间接纹理编码为 RGBA8Uint,范围纹理为 RGFloat16,图集纹理……

间接纹理编码为 RGBA8Uint，范围纹理为 RGFloat16，图集纹理用 BC4 硬件压缩。总内存成本为 W×H×D + (N × 256) 字节，其中 N 为体积内空间变化砖块数。由于有损量化体素数据，该格式不太适合存储或模拟；但对密度场渲染，砖块级重缩放确保视觉影响极小（43.5.3 节评估）。虽然叶数据比 NanoVDB 树中等价 float32 数据紧凑 8×，后者的树结构比我们的密集间接与范围纹理方案更紧凑，故总体内存节省约 6.5×。若体积非常稀疏，第二级间接（进一步仿照 NanoVDB 树）可进一步降低存储，代价是查找例程更复杂。

#heading(level: 2)[43.3　过滤与范围膨胀]
平滑插值离散密度网格的常见方法是三线性或三三次插值。软件执行成本显著，而 GPU 纹理单元只对可直接寻址（即密集）纹理支持三线性过滤。可通过在每砖块边界冗余存储体素 \[4\] 绕过，但这会因重复边界带来 8³\/7³ ≈ 1.49× 内存开销，或在那些位置回退软件过滤而损失性能。我们改为在点采样前把查找点随机抖动 ±0.5 体素，等价于对线性插值重要性采样——概率密度函数与插值因子相互抵消；高样本数下“随机过滤”结果与三线性过滤相同而成本更低。噪声评估见 43.5.2 节。

#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 43-3　被拒样本代价高，因为它对应多次……]
无论采用何种过滤方案，邻近砖块的值可能因滤波核宽度而“泄漏”进来，使过滤后的值超出中心砖块预计算范围。Ratio tracking 要求每砖块 majorant 是严格上界 \[16\]；即便使用放宽该要求的加权 ratio tracker \[8\]，若 majorant 不保守也会增大方差。为此我们在覆盖砖块原 8³ 足迹周围一圈体素的 10³ 体积上预计算砖块 majorant。对核半径仅半体素的三线性或随机三线性过滤，这允许抖动样本中心多位于砖块外半个体素。我们利用这种轻微“过度膨胀”在数字微分分析器（DDA）中取更大步长。

#heading(level: 2)[43.4　DDA 遍历]
距离采样与透射率估计都需让光线穿过体积寻找碰撞。先采样目标光学厚度：$τ_("target") = – ln(1 – ξ)$。然后用 DDA \[1\] 访问与光线相交的所有砖块，累积其（暂定）光学厚度 $τ_("brick") = µ_("brick", "max")  ×  "dt"$（dt 为光线与砖块相交段长度）。若累积光学厚度超过采样目标，沿光线回退直到精确匹配（图 43-5a），即找到暂定碰撞；随后做过滤密度查找并与局部 majorant 比较，随机决定是否接受为真实碰撞。距离采样时返回沿光线第一个真实碰撞的距离；估计透射率时按真实与虚构物质之比调整当前估计。若空碰撞被拒，重新采样目标光学厚度重启遍历。算法持续到采样出距离、透射率估计被俄罗斯轮盘中止或离开体积。实现最优遍历性能的关键是步长与上界紧致度的平衡：小砖块上界准确、浪费样本少，但 DDA 步小、光线分裂多；大砖块让 DDA 移动快，但拒绝率高。

#fig([图 43-5], [左：DDA 沿光线以步长 $(t_1, t_2, t_3)$ 遍历，每段完全位于一个砖块内。累积各砖块 majorant $τ_("sum") = τ_1 + τ_2 + τ_3$ 直到超过 $τ_("target")$，最后回退一步 $(t_4)$ 到 $τ_("sum")$ 恰匹配 $τ_("target")$ 的点。右：遍历时规则 DDA 需五次……], image("../figures/ch43_fig06.png", width: 11.98cm))
#align(center, image("../figures/ch43_eq07.png", width: 11.84cm))
#note([步数(黑色交点);因对膨胀砖块边界(沿行进方向外扩 0.5 体素)求交,DDA 只需三步(绿色交点);且不精确落在砖块边界,提高数值稳定性。])

#fig([图 43-6], [与图 43-1 同一视角下每路径平均体积与 majorant 查找次数，映射自 \[0, 150\]。当跨越更大的上界网格时，所需体积查找数可显著减少，尤其对空区域。], image("../figures/ch43_fig08.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 43-2　使用放大半体素砖块的 DDA 步进例程（HLSL）。]
```
  float stepDDA(float3 ro, float3 ri, float3 pos, int mip) {
     const float dim = 8 << mip;
     const float3 ofs = ri * (((ri >= 0.f) ? dim + 0.5f : -0.5f ) - ro);
     const float3 tmax = floor(pos * (1.f / dim)) * dim * ri + ofs;
     return min(tmax.x, min(tmax.y, tmax.z));
  }
```
#note([\[(a) 对 (d)\];但 mip 级别选得太大导致频繁回溯时查找数增加 (e);多级 DDA 通过局部调整步长以最少查找完成 (f);(a) 中所有查找为全体积查找,而 DDA 变体多为仅需一次而非三次纹理采样的 majorant 查找。])

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 43-3　基于 DDA 的体积采样例程（HLSL）。两行红色代码是……]
```

```
#note([需在每步动态选择 mip 级别。])
```
    float tauToGo = -log(1.f - random());
    float mip = 3;
    float3 invRayDir = 1.0 / rayDir;
    while (/* Inside volume */) {
       float3 pos = rayOrigin + t * rayDir;
       float majorant = lookupMajorant(pos, round(mip));
       float nextt = stepDDA(rayOrigin, invRayDir, pos, round(mip));
       mip = min(3.f, mip + 0.33);
       float dt = nextt - t;
       float dtau = majorant * dt;
       t = nextt;
       tauToGo -= dtau;
       if (tauToGo > 0) continue; // No collision, skip ahead
       mip = max(0.f, mip - 2);
       t += dt * tauToGo / dtau; // Step back to collision
       float density = lookup(rayOrigin + t * rayDir);
       if (random() * majorant < density) { /* Handle real collision */ }
       tauToGo = -log(1.f - random()); // Null collision, continue
    }
```
#heading(level: 2)[43.5　结果]
下面将本方法与基线实现比较，考察所获加速与压缩率相对图像数值误差的程度，汇总于表 43-1。

#heading(level: 3)[43.5.1　基线]
基线为无偏路径追踪器：用 NanoVDB 查找 float32 密度值，delta tracking 做距离采样，ratio tracking 做透射率估计，均用全局 majorant；追踪至多三次多次散射弹射，每个路径顶点射一条阴影光线，对场景光源重要性采样，并用多重重要性采样对下一事件估计的意外命中与采样光源命中加权。通过 Henyey–Greenstein \[5\] 相位函数实现各向异性散射（评估中取 g = 0，即各向同性）。质量基线用软件三线性过滤平滑离散规则网格；性能基线选随机过滤而非三线性（因其对性能影响大）。图像误差用 FLIP \[2\] 感知度量（另见第 19 章）与峰值信噪比（PSNR）评估，与每像素 32,000 样本的收敛图像比较。

#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 43-1　时间（毫秒）在 NVIDIA RTX 3090 上测量，指每像素一个样本、1920 × 1080、三次多次（各向同性）散射弹射的渲染……]
Moana 云（图 43-1 左）　变体　时间　MB　÷时间　×MB　FLIP　PSNR　基线 Q（三线性）38.9 585.2 0.29 1.00 0.00000 +inf　基线 P（随机）11.1 585.2 1.00 1.00 0.00501 56.23 dB　纹理（16 位）9.2 292.3 1.21 0.50 0.00501 56.23 dB　纹理（8 位）9.1 153.9 1.22 0.26 0.00589 55.89 dB　纹理（BC4）9.2 86.7 1.21 0.15 0.00738 54.34 dB　BC4，DDA mip 0 5.9 86.7 1.88 0.15 0.00811 51.99 dB　BC4，DDA mip 1 4.5 86.7 2.47 0.15 0.00806 52.08 dB　BC4，DDA mip 2 4.3 86.7 2.58 0.15 0.00805 52.12 dB　BC4，DDA mip 3 5.3 86.7 2.09 0.15 0.00804 52.16 dB　BC4，DDA 自适应 3.9 86.7 2.85 0.15 0.00809 52.07 dB

#align(center, image("../figures/ch43_eq09.png", width: 11.84cm))
```
使用 float32 编码并三线性滤波的 NanoVDB(BaselineQ)保证质量,用随机
```
#note([过滤(BaselineP)以提性能;比较基线与不同量化\/DDA 遍历变体的性能与内存;FLIP \[2\] 与 PSNR 由 32000 样本收敛图计算。])
#heading(level: 3)[43.5.2　随机采样]
从八次加权体积查找（三线性插值）改为一次随机抖动采样，是所有优化中单次加速最大的，约 3.5×；它不引入收敛图像偏倚，结果几乎不可区分（PSNR 56.23 dB），即使低样本数差异也可忽略。比较 32 spp 下软件三线性与随机三线性过滤，二者相对收敛结果的 PSNR 差异小于 0.1 dB（图 43-7）。

#heading(level: 3)[43.5.3　量化纹理表示]
按 43.2 节把 NanoVDB float32 数据重新编码为纹理。图 43-8 单独考察每纹素 16 位（UNORM16）、8 位（UNORM8）与 4 位（BC4）的量化误差。后续步骤选用压缩最多的 BC4，因其表示最紧凑（6.5× 压缩）且质量与性能无明显损失。无论纹理压缩与否都有高质量，这是有价值的结果，因为内存常是体渲染的限制因素，尤其当渲染含多帧驻留内存的体积动画时。

#fig([图 43-7], [(b) 随机过滤方案与 (a) 32 spp 三线性基线实现结果几乎不可区分。我们相对 32,000 样本收敛参考计算 FLIP \[2\] 与 PSNR。注意……], image("../figures/ch43_fig10.png", width: 11.98cm))
#fig([图 43-8], [有损压缩引入的单独数值误差，相对未压缩 32 位编码评估，使用全局 majorant 与随机过滤；在 32,000 样本收敛图像上计算 FLIP \[2\] 与 PSNR。为可见，显示灰度……], image("../figures/ch43_fig11.png", width: 11.98cm))
#align(center, image("../figures/ch43_eq12.png", width: 11.66cm))
#note([不可察觉。])

#heading(level: 3)[43.5.4　带局部 majorant 的单级与多级 DDA]
如图 43-6 所示，局部 majorant 的分辨率与渲染性能紧密相关：较粗网格可取更大步长，但边界更松、可能导致回退。我们测量范围纹理不同 mip 层的耗时，局部 majorant 在 $8  ×  2^"level" + 2$ 纹素砖块上计算（level ∈ \[0, 3\]）。最优层高度依赖场景，Moana 云为 level = 2（图 43-6d）。按 43.4 节每步动态选择 mip 层，获得最大加速并自动适应不同场景规模。

#heading(level: 2)[43.6　结论]
我们展示了如何优化现有无偏体积路径追踪技术以用于现代 GPU，相比基线实现取得 2×–3× 加速并约降低 6.5× 内存占用；并证明有损压缩方案引入的误差几乎不可察觉，从而以很小代价实现体积资产的高质量渲染。

#heading(level: 2)[参考文献]
#refentry("[1]", [Amanatides, J. and Woo, A. A fast voxel traversal algorithm for ray tracing. In Eurographics 1987—Technical Papers, pages 3–10, 1987. DOI: 10.2312\/egtp.19871000.])
#refentry("[2]", [Andersson, P., Nilsson, J., Akenine-Möller, T., Oskarsson, M., Åström, K., and Fairchild, M. D.FLIP: A difference evaluator for alternating images. Proceedings of the ACM on Computer Graphics and Interactive Techniques (HPG 2020), 3(2):15:1–15:23, 2020. DOI: 10.1145\/3406183.])
#refentry("[3]", [Beyer, J., Hadwiger, M., Möller, T., and Fritz, L. Smooth mixed-resolution GPU volume rendering. In Proceedings of the Fifth Eurographics\/IEEE VGTC Conference on Point-Based Graphics, pages 163–170, 2008.])
#refentry("[4]", [Crassin, C., Neyret, F., Lefebvre, S., and Eisemann, E. Gigavoxels: Ray-guided streaming for efficient and detailed voxel rendering. In Proceedings of the 2009 Symposium on Interactive 3D Graphics and Games, pages 15–22, 2009.])
#refentry("[5]", [Henyey, L. G. and Greenstein, J. L. Diffuse radiation in the galaxy. The Astrophysical Journal, 93:70–83, 1941.])
#refentry("[6]", [Hofmann, N., Bogendörfer, P., Stamminger, M., and Selgrad, K. Hierarchical multi-layer screen-space ray tracing. In Proceedings of High Performance Graphics, pages 1–10. 2017.])
#refentry("[7]", [JangaFX. Free VDB simulations created with EmberGen. https:\/\/jangafx.com\/software\/embergen\/download\/free-vdb-animations\/, 2020. Acessed December 10, 2020.])
#refentry("[8]", [Kutz, P., Habel, R., Li, Y. K., and Novák, J. Spectral and decomposition tracking for rendering heterogeneous volumes. ACM Transactions on Graphics (Proceedings of SIGGRAPH 2017), 36(4):111:1–111:16, 2017. DOI: 10.1145\/3072959.3073665.])
#refentry("[9]", [Lambert, J. H. Photometria sive de mensura et gradibus luminis, colorum et umbrae. Klett, 1760.])
#refentry("[10]", [Lefohn, A. E., Sengupta, S., Kniss, J., Strzodka, R., and Owens, J. D. Glift: Generic, efficient, random-access GPU data structures. ACM Transactions on Graphics, 25(1):60–99, 2006. DOI: 10.1145\/1122501.1122505.])
#refentry("[11]", [Museth, K. Hierarchical digital differential analyzer for efficient ray-marching in openvdb. In ACM SIGGRAPH 2014 Talks, 40:1. 2014. DOI: 10.1145\/2614106.2614136.])
#refentry("[12]", [Museth, K. NanoVDB: A GPU-friendly and portable VDB data structure for real-time rendering and simulation. In ACM SIGGRAPH 2021 Talks, 2021. In submission.])
#refentry("[13]", [Museth, K. VDB: High-resolution sparse volumes with dynamic topology. ACM Transactions on Graphics, 32(3):27:1–27:22, 2013. DOI: 10.1145\/2487228.2487235.])
#refentry("[14]", [Museth, K., Lait, J., Johanson, J., Budsberg, J., Henderson, R., Alden, M., Cucka, P., Hill, D., and Pearce, A. OpenVDB: An open-source data structure and toolkit for high-resolution volumes. In ACM SIGGRAPH 2013 Courses, 19:1. 2013. DOI: 10.1145\/2504435.2504454.])
#refentry("[15]", [Novák, J., Georgiev, I., Hanika, J., and Jarosz, W. Monte Carlo methods for volumetric light transport simulation. Computer Graphics Forum (Proceedings of Eurographics—State of the Art Reports), 37(2):551–576, May 2018. DOI: 10.1111\/cgf.13383.])
#refentry("[16]", [Novák, J., Selle, A., and Jarosz, W. Residual ratio tracking for estimating attenuation in participating media. ACM Transactions on Graphics (Proceedings of ACM SIGGRAPH Asia 2014), 33(6):179:1–179:11, Nov. 2014. DOI: 10.1145\/2661229.2661292.])
#refentry("[17]", [Van Waveren, J. M. P. and Hart, E. Using virtual texturing to handle massive texture data. Presentation at GPU Technology Conference, https:\/\/www.nvidia.com\/content\/GTC-2010\/pdfs\/2152\_GTC2010.pdf, September 21, 2010.])
#refentry("[18]", [Walt Disney Animation Studios. Data sets: Clouds. https:\/\/www.disneyanimation.com\/data-sets\/?drawer=\/resources\/clouds\/, 2020. Acessed December 10, 2020.])
#refentry("[19]", [Woodcock, E, Murphy, T, Hemmings, P, and Longworth, S. Techniques used in the GEM code for Monte Carlo neutronics calculations in reactors and other systems of complex geometry. In Applications of Computing Methods to Reactor Problems, ANL-7050, page 557, 1965.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
