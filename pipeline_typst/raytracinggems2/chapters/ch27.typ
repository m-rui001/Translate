// 第 27 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(27, [光线追踪贴花])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Wessam Bahnassi　NVIDIA
]
Wessam Bahnassi　NVIDIA

#heading(level: 2)[摘要]
本章讨论在光线追踪中实现贴花的几种不同方法：使用三角网格还是程序化几何，以及每表面点支持单贴花还是多贴花；还讨论生产中使用贴花的额外特性及若干可能的优化。讨论辅以性能测量，让读者了解不同光线追踪技术的成本，希望能启发你为贴花或其他适用的光线追踪效果选择最佳技术。

#heading(level: 2)[27.1　引言]
27.1　引言

#fig([图 27-2], [贴花可由一个盒与投影方向描述。盒决定投影纹理在场景中的覆盖范围与大小。], image("../figures/ch27_fig02.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 27-2　）。视贴花用途与属性而定，也可能偏好其他形式化描述（见 27.5.3 节）。]
讨论 DXR 渲染引擎中的贴花,涵盖公式、场景……

#heading(level: 2)[27.2　贴花形式化]
贴花最常由一张纹理与一个有向盒描述，盒指定贴花投影的位置与朝向，与盒相交的任何表面都应接收该贴花（图 27-2）。

目标是在渲染管线的正确时机把贴花纹理传输到目标表面。一种方式是以贴花纹理而非基础表面纹理渲染受影响表面三角形的覆盖层：需计算贴花盒与目标几何的交，生成一组裁剪后的三角形，其纹理坐标正确映射贴花纹理；但这是老方法，存在性能与精度问题。延迟渲染器出现的另一种方式是先渲染 G-buffer，再在光照前光栅化贴花盒：被光栅化贴花盒覆盖的像素执行像素着色器，检查世界位置是否确实位于贴花盒内；若是则计算贴花纹理坐标并采样贴花，采样值覆盖 G-buffer 值，然后照常进行光照通道。这样贴花容易修改反照率之外的 G-buffer 通道，例如覆盖法线与高光，实现材质老化、凹痕等比颜色替换更有趣的效果。该方法也适用于混合延迟光线追踪渲染器，因为此类渲染器仍保留标准延迟着色的 G-buffer 通道，用 G-buffer 避免追踪主光线；但光线追踪的反射与表面需用不同方式把贴花应用到光线追踪结果，这是本章其余部分的重点。

世界位置确实落在贴花盒内;若是,着色器计算贴花纹理……

#heading(level: 2)[27.3　光线追踪贴花]
DXR 把场景划分为由底层加速结构（BLAS）描述的图元或网格，这些图元在场景中一个或多个位置实例化，顶层加速结构（TLAS）存储实例信息。除三角网格外，BLAS 还可用简单轴对齐包围盒（AABB）描述程序化图元，在光线追踪时用求交着色器程序化求值形状。DXR 表示还可携带若干指定对象额外属性的标志，特别关注 OPAQUE 标志（可同时指定在 BLAS 与 TLAS 两级）。在 DXR 1.0（即 DispatchRays()）中，图元被光线击中时可用局部根签名驱动 DXR 在 closest-hit 或 any-hit 着色器执行期间自动绑定图元特定资源；但 DXR 1.1 的 TraceRayInline() 风格光线追踪没有该设施，资源访问通常通过全局资源与资源数组手动完成。本章把每个贴花信息存入结构体，并把所有贴花放入 #h(0pt, weak: true);StructuredBuffer#h(0pt, weak: true); 供着色器访问；贴花可用其索引标识，需要时获取属性。

下面代码给出支持替换表面反照率与法线纹理的贴花结构示例：

```
  struct Decal
  {
     // World space to "unit box" space
     float4x3 world2DecalUnit;

     // Index in array of textures (-1 means unused)
     int albedo, normal;
  };
  StructuredBuffer <Decal> scene_decals : register(t0);
```
按前述贴花形式化，可构建仿射变换矩阵，把单位盒 (–0.5, –0.5, –0.5)–(0.5, 0.5, 0.5) 变换到特定尺寸、朝向与位置的世界空间盒，代表贴花在场景中的投影盒。该矩阵的逆矩阵存入代码清单的 world2DecalUnit 成员。采样贴花时，用 world2DecalUnit 变换接收表面点（世界空间）；若该点确实在贴花盒内，变换后的 XYZ 坐标须落在 \[–0.5, 0.5\]。为生成 \[0, 1\] UV 坐标，把变换后的 x、y 加 0.5 作为纹理采样 UV。这一步也可合并进 world2DecalUnit，但点是否在贴花内的检查须相应调整（有效范围变为 \[0, 1\]）。下一节聚焦确定哪些贴花投射到场景中哪些点。

#heading(level: 3)[27.3.1　追踪单个贴花]
给定场景中表面一点，需知道是否有贴花盒覆盖该点。这是点是否在体积内的问题，DXR 1.0 与 1.1 API 都不原生支持。下面讨论回答该问题的方法。通过求交贴花盒面判断点在体积内：一种方式是从表面点射出一条光线，检查是否击中任何贴花盒的内表面。为此场景须如下设置。

贴花网格构建为轴对齐单位盒（边长 1），由 12 个三角形组成；三角形绕序须一致以便区分盒内侧与外侧。例如用顺时针绕序并使三角形面朝盒外，假定单位盒的 Z+ 轴为贴花投影方向；为该网格构建 BLAS。实例化贴花时，每个加入 TLAS 的实例都引用同一贴花 BLAS，用变换矩阵缩放、旋转和定位单位盒网格以匹配所需放置。贴花实例须携带用户定义掩码值，以便只追踪贴花而不击中 DXR 场景中其他实体（#h(0pt, weak: true);D3D12\_RAYTRACING\_INSTANCE\_DESC#h(0pt, weak: true); 的 InstanceMask 成员）；InstanceID 字段应能映射到贴花 #h(0pt, weak: true);StructuredBuffer#h(0pt, weak: true); 索引，以便光线追踪返回后可访问贴花信息。回答点是否在贴花内：定义 DXR 光线查询从所问表面点出发，沿某方向（如 (0, 0, 1)），光线长度可设为场景中最大贴花盒的对角线；查询忽略正面，并用实例掩码只追踪贴花。包含该点的贴花会调用 closest-hit 着色器，通过光线载荷回传贴花索引。遗憾的是，直接依赖该设置返回结果可能误报：光线查询可能击中贴花盒内侧，即使该盒并不包含所问点（图 27-3）。因此须验证返回的贴花盒是否包含表面点；若不包含，继续追踪光线直到长度耗尽。也可用 any-hit 着色器做同样验证，使 closest-hit 结果总是有效：对光线击中的每个贴花盒内面调用 any-hit 着色器，仅当验证盒包含表面点时才报告命中。注意贴花不能在 BLAS 与 TLAS 使用 #h(0pt, weak: true);D3D12\_RAYTRACING\_GEOMETRY\_FLAG\_OPAQUE#h(0pt, weak: true); 与 #h(0pt, weak: true);D3D12\_RAYTRACING\_INSTANCE\_FLAG\_FORCE\_OPAQUE#h(0pt, weak: true);，否则不会调用 any-hit 着色器。

#fig([图 27-3], [贴花被错误识别为覆盖表面：从表面点发出的光线击中了贴花盒内面；仅此测试不足以得到正确包含答案。], image("../figures/ch27_fig03.png", width: 11.98cm))
#heading(level: 2)[用求交着色器判断点在体积内]
另一种方式是用 DXR 求交着色器。如前所述，程序化（AABB）图元需要求交着色器；关键在于，对查询中与光线相交或包含光线的任何 AABB，DXR 都必须执行求交着色器。为此须对先前设置作两点关键改动：第一，场景 TLAS 改用程序化 BLAS 替代前述三角网格 BLAS，程序化 BLAS 的 AABB 范围设为 \[–0.5, –0.5, –0.5\]–\[0.5, 0.5, 0.5\]；这次程序化 BLAS 可使用 #h(0pt, weak: true);D3D12\_RAYTRACING\_GEOMETRY\_FLAG\_OPAQUE#h(0pt, weak: true);，InstanceMask 与 InstanceID 同前填写。第二，TLAS 中贴花实例条目的命中组须引用同时使用 closest-hit 与求交着色器的 #h(0pt, weak: true);ProceduralPrimitiveHitGroup#h(0pt, weak: true);。求交着色器实际不必做任何计算，因为贴花盒与程序化 BLAS AABB 完全一致：若求交着色器被调用，说明光线确实击中了贴花盒。因此求交代码只需 ReportHit(RayTCurrent(), 0, attr);。

closest-hit 着色器接收报告命中并用 InstanceID() 直接填充载荷贴花 ID。由于光线完全位于程序化图元 AABB 内时也会调用求交着色器，光线查询现可用极短光线：RayDesc 的 Direction 设为 (0, 0, 1)、TMin 为 0、TMax 设很小值（如 0.00001）；也可用 #h(0pt, weak: true);RAY\_FLAG\_ACCEPT\_FIRST\_HIT\_AND\_END\_SEARCH#h(0pt, weak: true);，因为最多找一个贴花。该方法更优雅且快得多，因为一次光线查询即可确定答案（无论正负），无须着色器侧循环。因此若引擎可接受每表面同一时刻仅一个贴花，推荐此法。若预期多贴花重叠，此法不仅无法正确组合结果，而且结果可能不可预测：同一周围贴花中任意一个被返回，导致闪烁与噪声。支持多贴花需更多工作，下节说明。

#heading(level: 3)[27.3.2　追踪并混合多个贴花]
当艺术上单贴花不够时，可扩展支持在同一点混合多个贴花；显然会增加成本，所以前面详述了单贴花支持。增加成本未必值得，届时单贴花也可凑合。支持多贴花的一大挑战是处理顺序：“替换”混合公式不可交换，贴花须以正确顺序与底层表面颜色混合。下面讨论两种正确顺序的多贴花方法。

#heading(level: 2)[有限排序贴花]
可扩展 27.3.1 节的程序化 AABB 技术支持多于一个贴花，同时希望保留其性能优势。

唯一限制是必须设定每点最大贴花数。第一处改动是几何标志：；避免 BLAS 与 TLAS 使用 #h(0pt, weak: true);D3D12\_RAYTRACING\_GEOMETRY\_FLAG\_OPAQUE#h(0pt, weak: true); 与 #h(0pt, weak: true);D3D12\_RAYTRACING\_INSTANCE\_FLAG\_FORCE\_OPAQUE#h(0pt, weak: true);；；在程序化 BLAS 指定 #h(0pt, weak: true);D3D12\_RAYTRACING\_GEOMETRY\_FLAG\_NO\_DUPLICATE\_ANYHIT\_INVOCATION#h(0pt, weak: true);。

第二处改动是命中组设置：程序化命中组改用 any-hit 着色器而非 closest-hit，光线查询可用 #h(0pt, weak: true);RAY\_FLAG\_SKIP\_CLOSEST\_HIT\_SHADER#h(0pt, weak: true);（因为不需要）；其余仍为之前极短光线设置，甚至仍可用 #h(0pt, weak: true);RAY\_FLAG\_ACCEPT\_FIRST\_HIT\_AND\_END\_SEARCH#h(0pt, weak: true);。any-hit 着色器现在对包含光线的每个贴花盒调用，须收集结果并回报给光线查询：为允许多次调用，着色器持续调用 IgnoreHit() 直到最大允许贴花数耗尽，然后调用 #h(0pt, weak: true);AcceptHitAndEndSearch#h(0pt, weak: true);()。若 any-hit 调用顺序保证特定次序，可在调用时直接采样并混合；但 DXR 下调用顺序不可预测，必须收集命中并排序以遵守正确混合顺序。把支持的最大贴花数限制为小值 n（如 2 或 3），可在载荷中放 n 个贴花 ID 数组，any-hit 每次调用填一个；小最大值也允许用简单 O(n²) 排序快速排序结果。光线查询返回后，载荷中若干贴花 ID 按正确顺序排序、采样并混合。

#heading(level: 2)[无限排序贴花]
另一支持多贴花且不维护排序列表的方法，是利用 DXR 本身已支持所需顺序的机制：最近命中光线查询可保证有序结果。回到 27.3.1 节的三角网格贴花 BLAS 设置，但需改动：贴花网格 BLAS 指定 #h(0pt, weak: true);D3D12\_RAYTRACING\_GEOMETRY\_FLAG\_OPAQUE#h(0pt, weak: true);；光线查询剔除背面（#h(0pt, weak: true);RAY\_FLAG\_CULL\_BACK\_FACING\_TRIANGLES#h(0pt, weak: true);），并交换光线起点与终点——光线从离表面点最远处射向表面点。混合时在循环中执行光线查询直到耗尽光线长度：每次 closest hit 采样贴花并与表面混合，然后从上次命中继续光线；耗尽或不再命中时，所有适用贴花已按正确顺序累积混合。该方法通用且能正确处理无限多重叠贴花，但因循环中反复投射光线开销大而慢得多。

#heading(level: 2)[27.4　贴花采样]
视艺术需求，贴花系统可采用简单纹理混合（如用贴花纹理 alpha 通道），或提供更复杂的材质图求值选项。后者 DXR 支持可调用着色器：每个贴花可关联可调用着色器，在由贴花在表面点投影算出的 UV 地址处求值贴花通道（如反照率与法线）及其混合值。

#heading(level: 2)[27.5　优化]
本节给出控制本章各方法性能的若干笔记与想法。

#heading(level: 3)[27.5.1　光线长度]
对依赖三角网格 BLAS 的方法，建议光线长度取场景中任何贴花盒最长对角线，以覆盖贴花盒角略触表面的最坏情形。缺点有二：CPU 须跟踪贴花盒对角线长度并更新全场景最大值；最大值可能被一个异常大的贴花驱动，使所有贴花追踪光线长度增大。若成为问题，引擎可跟踪与各网格相交的贴花，把其中最大贴花对角线长度存入网格信息；着色器从该网格表面投射贴花光线时用该值，检测到无贴花的网格可完全跳过贴花光线投射。

#heading(level: 3)[27.5.2　分离 TLAS]
贴花查询应忽略 DXR 场景中其他实体类型。目前为止建议用实例掩码把查询限制为贴花；另一种方式是把所有贴花放入与主场景分开的 DXR 场景，即构建仅含贴花的 TLAS，并绑定到独立于主场景 #h(0pt, weak: true);RayTracingAccelerationStructure#h(0pt, weak: true); 的 HLSL 变量。分离好处有二：TLAS 更新可与主场景分开，CPU 侧填充与 GPU 侧构建可并行；遍历贴花 TLAS 的光线无需经过无关场景元素（如世界网格）构成的层次，更多贴花光线可更早退出，甚至无需触及任何 BVH 节点。该思路还开启后续高级用例。但在光线追踪期间在两个不同 TLAS 数据集间切换可能造成缓存抖动，反而损害性能，故建议先用代表性场景实验测量收益。


#heading(level: 3)[27.5.3　更紧的 BLAS]
另一影响所有三角网格 BLAS 方法的优化是为贴花内容使用更贴合的几何：例如贴花纹理有效纹素主要受圆形限制（如圆形烧焦痕）时，圆柱网格 BLAS 比盒网格更合适。更紧形状减少对不必要纹素的处理，对大面积贴花可能抵消更复杂 BLAS 的成本。

#heading(level: 3)[27.5.4　求值顺序]
最后，按贴花叠加在表面上的描述可能意味着应在底层表面材质求值之后求值贴花；但求值顺序可以颠倒：先求值贴花，再求值底层表面材质。这样若贴花完全覆盖某通道（如反照率），就无须为底层表面点材质求值该通道。该优化有望平衡场景贴花求值成本，剩下的昂贵部分只有与表面部分混合的贴花（贴花与表面材质通道都需求值并混合）。

#heading(level: 2)[27.6　高级特性]
制作中贴花放置有时因场景密集而困难：设计师调整贴花盒只影响某网格，却碰到同区域其他网格；或贴花盒被游戏中运动物体穿过，运动物体也被贴花覆盖。这些情况常引出制作贴花系统的重要特性：包含列表（inclusion lists）——为场景每个网格指定列表，引用唯一允许投射到该网格的贴花，其他贴花若不在列表中则忽略。光线追踪贴花可通过贴花光线查询的实例掩码支持，但掩码位数有限，场景即使只有一百个对象也不够扩展。前面提到可把贴花放入与主场景 TLAS 分开的 TLAS；现在进一步推进：可扩展的包含列表方案是为每个网格的包含列表使用单独 TLAS。场景所有网格的贴花 TLAS 可作为 #h(0pt, weak: true);RayTracingAccelerationStructure#h(0pt, weak: true); 数组绑定到着色器；例如数组第 0 项含世界全部贴花，后续项对应带包含列表的网格。网格只需在着色器中携带其对应贴花 TLAS 索引，并在该 TLAS 中投射贴花光线。下面伪代码说明该思路：

与主场景 TLAS 分开的 TLAS;现在进一步推广这一思想……

```
  struct Mesh
  {
     float4x3 object2World;
     ...
     // 0 if this mesh doesn't use an inclusion list
     uint decalSceneIndex;
  };
  RayTracingAccelerationStructure decalScenes[] : register(t10);

  // ... During shading code of the mesh, trace decals that
  // are applicable to this mesh only.
  TraceRay(decalScenes[mesh.decalSceneIndex], ...);
```
#heading(level: 2)[27.7　补充说明]
27.7　补充说明

#heading(level: 2)[27.8　性能]
本章各方法在 DXR 场景中测试：场景为著名的 Sponza，由三角网格构成，共 261,978 个三角形；测试应用生成多达 36,582 个贴花并随机散布到 Sponza 网格表面，以突出贴花成本、便于比较不同方法。示例应用见本书 GitHub 源代码仓库。表 27-1 给出 NVIDIA RTX 3080 上稳定运行的性能数据。“No decals”为无光线追踪贴花的基础场景，场景 TLAS 仅含 Sponza 网格；“Combined TLAS”列使用单个 TLAS 同时含网格与贴花实例，用实例掩码指定追踪网格或贴花；“Dedicated TLAS”列使用两个 TLAS（一个场景网格、一个仅含贴花实例，见 27.5.2 节）。行标题表示贴花光线追踪方法：“Single”与“Multi”表示每表面点支持单\/多贴花；“Mesh”与“AABB”表示贴花盒用三角网格 BLAS 还是 AABB 程序化盒；“CHS”表示在 TraceRay 外循环使用 closest-hit 着色器结果；“Any-hit”表示用 any-hit 着色器替代循环。表显示用着色器手动循环 TraceRay 的两种方法开销巨大，应避免；AABB 方法性能最佳……

#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 27-1　在 NVIDIA RTX 3080 上收集的性能结果。]
合并 TLAS　专用 TLAS　无贴花 0.71 ms 0.71 ms　单\/网格\/CHS 12.40 ms 12.73 ms　单\/网格\/Any-hit 1.31 ms 1.28 ms　单\/AABB 0.81 ms 0.77 ms　多\/网格\/CHS 12.08 ms 11.05 ms　多（最多 3）\/AABB 0.84 ms 0.80 ms

……并只在基础光线追踪场景成本上增加很小开销；在不太夸张的贴花场景中，贴花光线追踪性能几乎不可察觉。表还显示使用专用贴花 TLAS 的明显好处，强烈建议尝试该技术或其 27.6 节所述扩展版本。


#heading(level: 2)[27.9　结论]
本章描述贴花及其公式,讨论多种方法……

#heading(level: 2)[参考文献]
#refentry("[1]", [Lengyel, E. Applying decals to arbitrary surfaces. In M. A. DeLoura, editor, Game Programming Gems 2. Volume 2, pages 411–415. Charles River Media, 2001.])
#refentry("[2]", [Persson, E. Volume decals. https:\/\/www.humus.name\/index.php?page=3D&ID=83, October 4, 2009. Accessed January 19, 2021.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
