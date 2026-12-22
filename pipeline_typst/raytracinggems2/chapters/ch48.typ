// 第 48 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(48, [《堡垒之夜》中的光线追踪])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  摘要
]
摘要

#heading(level: 2)[ABSTRACT]
本章描述《堡垒之夜》第 15 赛季随游戏发布的若干 Unreal Engine 4 光追效果实现细节,深入探讨光追反射与全局光照,包括目标、实际考量、挑战与优化技术。

#heading(level: 2)[48.1　引言]
UE4 中的 DXR 于 2018 年 GDC 首次在 Lucasfilm Star Wars 短片《Reflections》中与 ILMxLAB 和 NVIDIA 合作展示;一年后 UE4 首个光追实现于

UE 4.22 发布。最初工程团队重功能完成与稳定性而非实时图形性能,故第一年半光追更多用于建筑、汽车、影视等企业应用;UE4 光追实现详见《光线追踪精粹》第一卷《Cinematic Rendering in UE4 with Real-Time Ray Tracing and Denoising》\[10\]。随 2018 年以来软硬件大幅进步,游戏光追可行性迅速提高,UE4 授权方开始在游戏等要求高帧率的应用中包含光追效果。2020 年初 UE 光追从 beta 转生产,团队决定在挑战性条件下试炼:《堡垒之夜》规模巨大且有许多让游戏光追难实现的特性——内容创建管线定义明确,不能为拥抱光追而改;内容更新频繁,不能为特定版本调参,任何修改须较长期且未来更新正确。本章解释 Epic 光追团队如何在《堡垒之夜》第 15 赛季实现光追:挑战、权衡与方案。

#heading(level: 2)[48.2　目标]
主目标是随《堡垒之夜》发布光追,既提升视觉又实战检验 UE4 光追技术。技术初始目标:在 8 核 CPU(i7-7000 系列或同级)与 NVIDIA 2080 Ti 上运行,要求:；帧率 60 FPS;；分辨率 1080p;；光追效果:阴影、环境光遮蔽、反射。项目中的改进帮助达成更宏大目标:光追反射、全局光照、降噪新进展加 NVIDIA DLSS 集成,使更高分辨率和更复杂光照(光追全局光照 RTGI)成为可能。美术与内容方面不追求外观剧变,目标是在关键光照效果上消除部分屏幕空间瑕疵、提升观感;《堡垒之夜》是非照片级游戏,希望避免光追与光栅观感差异过大。


#heading(level: 2)[48.3　挑战]
性能上,初始测试显示启用光追时 CPU 与 GPU 都远未达目标:目标硬件 CPU 平均约 24 ms\/帧,峰值超 30 ms;GPU 部分场景够快,复杂光照场景 30–40 ms\/帧;树木等大量动态几何病态场景约 100 ms\/帧。还有内容管线挑战:《堡垒之夜》资产量极大且更新极频繁,不能为光追改资产外观(内容团队负担不可接受),如考虑加标志设置对象是否投射反射射线,但扩展性差;任何改进须自动适用于所有现有与未来内容。游戏观感也是挑战:非照片级,多数表面高度漫反射,反射除水面外不重要;众多美术与工程师多年调内容与避免屏幕空间光栅瑕疵。在不能改内容下让光追出彩很难。另一挑战:光追使用的渲染 API(RHI)非默认——默认 DirectX 11,而 DXR 需 DirectX 12,故启用光追走测试明显更少的代码路径,暴露非光追专属但需修复的稳定性与性能问题;改进 DX12 RHI 是此项目最积极副作用之一。最后自设限制:项目所有技术须不改 UE4 代码库直接纳入;Epic 项目不得定制引擎代码,长期维护单一引擎的好处胜过困难。


#heading(level: 2)[48.4　技术]
本节介绍项目中改进或全新开发的最重要技术。

#heading(level: 3)[48.4.1　反射]
光追反射在 UE 中已用于影视渲染 \[10\];《堡垒之夜》第 15 赛季是 Epic 首次在游戏使用。此前用例虽要实时性能,但目标与游戏不同:电影演示常 24 Hz、1080p 可用高端 GPU;堡垒目标至少 60 Hz 1080p(DLSS 4K)、2080 Ti。需优化与取舍:制作面向游戏的实验光追反射实现,沿用原反射着色器主要思想,但舍弃多反弹反射、反射中半透明材质、物理清漆等高端特性。图 48-2 比较新光追反射、屏幕空间反射、无反射。

#fig([图 48-2], [反射渲染模式比较。], image("../figures/ch48_fig02.png", width: 11.98cm))
#fig([图 48-3], [使用排序延迟材质求值的反射管线。], image("../figures/ch48_fig03.png", width: 11.98cm))
#heading(level: 2)[算法概述]
UE 反射管线用排序延迟材质求值(图 48-3):先依 G-buffer 生成反射射线,追踪找最近表面及材质 ID;按材质 ID\/着色器排序命中点;再用排序后命中点派发另一光追通道,用完整 RTPSO 做材质求值与光照。排序目的是提高材质着色器执行相干性(SIMD 效率):反射射线随机,屏幕邻近像素常命中相距远、不同材质的表面。

#fig([图 48-4], [不同粗糙度阈值级别与对应 GPU 性能。绿:中反射质量预设 roughness\<0.35,0.7 ms;黄:高预设 \<0.55,1.28 ms;红:史诗预设 \<0.75,1.72 ms;品红:剔除 roughness\>0.75,2.09 ms。计时为 RTX 3090、1920×1080。], image("../figures/ch48_fig04.png", width: 11.98cm))
#align(center, image("../figures/ch48_eq05.png", width: 11.19cm))
#note([分辨率。])
不同材质命中点落入同一 GPU wave 会使性能大致按唯一材质数比例下降;理论上 DXR 等高层 API 可自动排序,但当时驱动\/硬件未实现;应用层显式排序显著提升性能 \[1\]。

#heading(level: 2)[光线生成]
反射射线依 G-buffer 用 GGX 分布采样生成 \[7\];省 GPU 时间用粗糙度阈值决定是否改用简单环境贴图查找。阈值对应堡垒反射质量参数:中\/高\/史诗预设为 0.35\/0.55\/0.75;roughness\>0.75 全部剔除(性能成本对视觉提升过高);另有低预设只在水中启用光追反射。图 48-4 为预设可视化与 GPU 性能。因《堡垒之夜》内容非按光追反射设计,多数资产为屏幕空间


#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 48-1　反射粗糙度重映射函数 HLSL 代码。]
```
    float ApplySmoothBias(float Roughness, float SmoothBias)
    {
       // SmoothStep-like function for Roughness values
       // lower than SmoothBias, original Roughness otherwise.
       float X = saturate(Roughness / SmoothBias);
       return Roughness * X * X * (3.0 - 2.0 * X);
    }
```
#fig([图 48-5], [roughness 重映射函数图。], image("../figures/ch48_fig06.png", width: 11.98cm))
反射(屏幕空间反射用纯镜面射线故很锐)而制作,简单粗糙度阈值会剔除多数本应显粗糙\/漫反射表面的屏幕空间反射,导致物理光追反射多数时候很闷。不能手动调全部材质;清单 48-1 的自动方案在 GGX 采样时偏置粗糙度使表面略更亮:重映射把低于某阈值的粗糙度推向 0,高值不变,保留材质粗糙度贴图贡献不裁剪并全程光滑。堡垒用 bias=0.5(观感与物理精度平衡);额外收益是镜面反射射线更相干更快。图 48-6 比较不同平滑偏置。

```
ApplySmoothBias(Roughness,0.5) 使原本光滑的表面更光滑,
```
#note([更光滑,同时保持较粗糙表面不变。])
#fig([图 48-6], [不同平滑偏置的视觉效果。], image("../figures/ch48_fig07.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 48-2　材质 ID 收集最近命中着色器。]
```
  struct FDeferredMaterialPayload
  {
     float HitT; // Ray hit depth or -1 on miss
     uint SortKey; // Material ID
     uint PixelCoord; // X in low 16 bits, Y in high 16 bits
  };

  [shader("closesthit")]
  DeferredMaterialCHS(
     FDeferredMaterialPayload Payload,
     FDefaultAttributes Attributes)
  {
     Payload.SortKey = GetHitGroupUserData(); // Material ID
     Payload.HitT = RayTCurrent();
  }
```

#heading(level: 2)[材质 ID 收集]
UE 初始反射光追用专门轻量 PSO:一个光线生成、一个简单未命中、一个公共极小最近命中着色器(清单 48-2),只找最近交不产生着色开销。

结果按 64×64 tile 顺序写入延迟材质载荷缓冲供排序。射线排序:计算着色器按材质 ID 排序命中点,以 64×64 屏幕 tile(4096 像素)为块分桶而非全排序;桶数=每 tile 像素数\/预期线程组大小,如 4096\/32=128 个桶。全景可有更多材质(平均堡垒 RTPSO 约 500 材质),但一个 tile 不可能全含;若一 tile 超 128 材质也无法完美相干分组,增桶数除降低材质 ID→桶 ID 冲突外提升不大,实践中未见效率提升。分桶为单计算通道,每 tile 一线程组,用 groupshared 存中间结果:1. 读延迟材质缓冲;2. 原子计数每桶元素数;3. 前缀和算排序索引;4. 写回同一缓冲供材质求值。原射线派发索引须全管线保留并由命中着色器从载荷读(不能在原未排序光线生成着色器外使用 #h(0pt, weak: true);DispatchRaysIndex#h(0pt, weak: true);())。图 48-7\/8 显示排序有效减发散:典型帧多数 wave 只含单一材质着色器;GPU 性能收益依场景:多数射线命中同材质或天空时可能无收益甚至因排序开销变慢,高粗糙度表面复杂场景加速可高达 3×,堡垒平均约 1.6×。除水外所有反射都用排序;水面反射射线高度相干且多命中天空,排序收益小。

#fig([图 48-7], [射线排序提高 SIMD 执行效率的可视化。深蓝为无需材质着色器的 wave(命中天空或被粗糙度阈值剔除);更亮颜色表示 wave 含 1……], image("../figures/ch48_fig08.png", width: 11.98cm))
#fig([图 48-8], [RTX 3090、1920×1080 上排序性能比较。], image("../figures/ch48_fig09.png", width: 11.98cm))
#heading(level: 2)[材质求值]
材质求值从初始光线生成阶段写的缓冲读射线参数,但缩短射线只覆盖先前命中三角形附近小段,再用 TraceRay 调用完整材质着色器。发现尽管多追踪一条射线,比单块反射管线中朴素 TraceRay 显著更快。UE 用平台专用 API 直接启动最近命中着色器(可行时免遍历成本);PC 另一可行方案是用 DXR callable 着色器做所有最近命中断点着色,用任意命中做着 alpha 掩码求值,但有权衡(所有光线生成着色器须显式经载荷把命中参数传给 callable)。缩短射线在当时是性能与简洁的良好折衷。尽量避免任意命中着色器处理是重要优化;但游戏场景确有反射中须正确显示的 alpha 掩码材质。实践发现绝大多数反射射线命中完全不透明材质或 alpha 掩码材质的不透明部分(如树叶掩码实心部分),故可在最近命中着色器求不透明度并写进射线载荷:初始光追都用 #h(0pt, weak: true);RAY\_FLAG\_FORCE\_OPAQUE#h(0pt, weak: true);,光线生成再决定是否需不带该标志的"全功能"射线(清单 48-3)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 48-3　光线生成着色器中 alpha 掩码材质射线剔除伪代码。]
```
    TraceRay(TLAS, RAY_FLAG_FORCE_OPAQUE , ..., Payload);
    if (GBuffer.Roughness <= Threshold && Payload.IsTransparent())
    {
       TraceRay(TLAS, RAY_FLAG_NONE , ..., Payload);
    }
```

堡垒对任意命中粗糙度阈值激进设 0.1:植被等 alpha 掩码材质在粗糙表面反射中按完全不透明渲染;只有近完美镜面才显示正确 alpha 镂空(图 48-9)。虽是质量让步但在堡垒实践中良好;收益依场景,平均约 1.2× 加速,部分场景近 2×;FORCE\_OPAQUE 的收益足以抵偿典型帧重追部分射线成本。

#heading(level: 2)[光照]
UE 光追效果中直接光照主要在光线生成与未命中着色器间拆分;只有发光与间接光来自最近命中(可能读纹理或光照贴图)。光线生成着色器含带网格剔除与光形状采样的光源循环;反射中光源阴影总用光追(非阴影贴图)。

#fig([图 48-9], [任意命中材质求值可视化:绿为命中不透明几何或 alpha 掩码不透明部分的反射射线(最近命中报告);黄为因粗糙度跳过非透明光追……], image("../figures/ch48_fig10.png", width: 11.98cm))
#note([阈值;红色区域追踪了非不透明射线;RTX 3090、1920×1080 下启用不透明射线优化为 1.8 ms,未启用 2.4 ms。])
光源辐照度在未命中着色器计算:不用阴影的光源仍走公共 TraceRay 路径,设 TMin=TMax、#h(0pt, weak: true);InstanceInclusionMask#h(0pt, weak: true);=0 强制未命中;类似 callable 但避免光线生成着色器进出切换;这样精简光线生成代码、提高占用率与所有目标平台性能,并改善光照 SIMD 效率(同 wave 射线可能命中不同材质:材质求值发散但光照处再汇合)。材质排序不能完全解决发散(很难总填满 wave,有部分利用);把光照留在光线生成使最近命中着色器更小,有助迭代速度、模块化与补丁大小。UE 对所有光追效果用单一公共材质命中着色器与单一主材质射线载荷(清单 48-4),类似前向 vs 延迟的权衡(G-buffer 为不同阶段提供不透明接口并允许解耦\/热插拔算法),代价是较大 G-buffer 或载荷内存。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 48-4　UE4 标准光追材质射线载荷。]
```
    struct FPackedMaterialClosestHitPayload
    {
       float HitT // 4 bytes
       uint PackedRayCone; // 4 bytes
       float MipBias; // 4 bytes
       uint RadianceAndNormal[3]; // 12 bytes
       uint BaseColorAndOpacity[2]; // 8 bytes
       uint MetallicAndSpecularAndRoughness; // 4 bytes
       uint IorAndShadingModelIDAndBlendingModeAndFlags; // 4 bytes
       uint PackedIndirectIrradiance[2]; // 8 bytes
       uint PackedCustomData; // 4 bytes
       uint WorldTangentAndAnisotropy[2]; // 8 bytes
       uint PackedPixelCoord; // 4 bytes
    }; // 64 bytes total
```
#heading(level: 2)[光源剔除]
除优化材质求值成本,还需平衡照明反射面成本:堡垒广阔世界使大量光可能影响表面,表面常接近被多达 256 盏光影响(反射支持上限),需只选有意义影响的光。方案用世界对齐、以相机为中心的三维网格光源剔除;大世界需权衡 cell 大小:大 cell 剔除效率差,小 cell 覆盖区域不实际;折中用随到相机距离指数增大的 cell,各轴独立缩放以便组成网格:近相机 8 m³(2×2×2)小 cell,100 m 处仍离散;简化数学还让前两层同大小。图 48-10 示二维布局;清单 48-5 为计算任意世界位置 cell 的 HLSL。图 48-11 示最终表示:GPU 三级结构——最上网格,每 cell 128 位,编码最多 11 个 10 位索引列表或计数+辅助缓冲偏移;辅助缓冲存光太多的 cell 索引;最下为索引所指光参数结构化缓冲;清单 48-6 示如何取索引;网格与辅助缓冲每帧由计算着色器剔除光源生成。

#fig([图 48-10], [光源网格二维切片,示最近四环 cell。], image("../figures/ch48_fig11.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 48-5　光源网格 cell 寻址 HLSL。]
```
  int3 ComputeCell(float3 WorldPosition)
  {
     float3 Position = WorldPos - View.WorldViewOrigin;
     Position /= CellScale;

     // Use symmetry about the viewer.
     float3 Region = sign(Position);
     Position = abs(Position);

     // Logarithmic steps with the closest cells being 2x2x2 scale units
     Position = max(Position, 2.0f);
     Position = min(log2(Position) - 1.0f, (CellCount/2 - 1));

     Position = floor(Position);
     Position += 0.5f; // Move the edge to the center.
     Position *= Region; // Map it back to quadrants.

     // Remap [-CellCount/2, CellCount/2] to [0, CellCount].
     Position += (CellCount / 2.0f);

     // Clamp to within the volume.
     Position = min(Position, (CellCount - 0.5f));
     Position = max(Position, 0.0f);

     return int3(Position);
  }
```
#fig([图 48-11], [网格 cell 直接寻址光缓冲或偏移到光索引数组以处理复杂 cell。], image("../figures/ch48_fig12.png", width: 11.98cm))

#heading(level: 3)[48.4.2　全局光照]
全局光照最初不是堡垒光追需求;UE4.22 作为实验算法发布时暴力 GI 对实时不实际,只适合交互与影视帧率;UE4.24 改写为 final gather 算法。持续开发、严格光照约束、降噪与上采样带来的大幅质量改进,使 final gather 成为堡垒实时 GI 候选。本节概述两算法及达实时性能的技术改进与优化;图 48-12 示游戏内效果。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 48-6　获取网格 cell 光索引的 HLSL。]
```
  int GetLightIndex(int3 Cell, int LightNum)
  {
     int LightIndex = -1; // Initialized to invalid
     const uint4 LightCellData = LightCullingVolume[Cell];

     // Whether the light data is inlined in the cell
     const bool bPacked = (LightCellData.x & (1 << 31)) > 0;

     const uint LightCount = bPacked ? (LightCellData.w >> 20) & 0x3ff
                       : LightCellData.x;

     if (bPacked)
     {
        // Packed lights store 3 lights per 32-bit quantity.
        uint Shift = (LightNum % 3) * 10;
        uint PackedLightIndices = LightCellData[LightNum / 3];
        uint UnpackedLightIndex = (PackedLightIndices >> Shift) & 0x3ff;

        if (LightNum < LightCount)
        {
           LightIndex = UnpackedLightIndex;
        }
     }
     else
     {
        // Non-packed lights use an external buffer
        // with the offset in the cell data.
        if (LightNum < LightCount)
        {
           LightIndex = LightIndices[LightCellData.y + LightNum];
        }
     }
     return LightIndex;
  }
```
#heading(level: 2)[暴力法]
实验暴力算法用蒙特卡洛积分求解渲染方程漫反射互反射分量 \[8\];从 G-buffer 依光栅深度位置世界法线生成漫反射射线,类似环境光遮蔽;但不止投射可见性射线统计天空遮蔽,还投更贵射线,调用最近命中着色器求次级表面材质信息。

#fig([图 48-12], [堡垒 Risky Reels 应用光追全局光照前后;注意草到烧烤架的反弹光。], image("../figures/ch48_fig13.png", width: 11.98cm))
除昂贵最近命中着色器求值,算法还须对次级表面施加直接光照:不用传统光源循环,而用下一事件估计(NEE)随机过程按概率选候选光(光选择),再类似传统光采样采出射方向;构造阴影射线测试着色点对所选光可见性,成功连到光源则记录漫反射光照。NEE 每射线成本低于传统循环,因只评估候选光子集;NEE 通常每次调用选一光源,也可再随机过程抽多个 NEE 样本:降每射线方差并摊薄昂贵材质求值射线成本;实践每材质求值射线抽两 NEE 样本效果好(清单 48-7)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 48-7　下一事件估计。]
```
  float3 CalcNextEventEstimation(
     float3 ShadingPoint ,
     inout FPayload Payload,
     inout FRandomSampleGenerator RNG,
     uint SampleCount
  )
  {
     float3 ExitantRadiance = 0;
     for (uint NeeSample = 0; NeeSample < SampleCount; ++NeeSample)
     {
        uint LightIndex;
        float SelectionPdf;
        SelectLight(RNG, LightIndex , SelectionPdf);

        float3 Direction;
        float Distance;
        float SamplePdf;
        SampleLight(LightIndex , RNG, Direction, Distance, SamplePdf);

        RayDesc Ray = CreateRay(ShadingPoint , Direction, Distance);
        bool bIsHit = TraceVisibilityRay(TLAS, Ray);
        if ( !bIsHit )
        {
           float3 Radiance = CalcDiffuseLighting(LightIndex , Ray, Payload);
           float3 Pdf = SelectionPdf * SamplePdf;
           ExitantRadiance += Radiance / Pdf;
        }
     }
     ExitantRadiance /= SampleCount;

     return ExitantRadiance;
  }
```
依美术允许最大反弹数,暴力算法可从次级表面再发漫反射射线延伸路径;后续反弹受俄罗斯轮盘早停控制。影视部门默认两反弹;这样算的 GI 与路径追踪器接近,但同样需高样本才收敛;强降噪核助平滑,但依光照与环境仍需 16–64 spp 才足够;问题在于每帧投多条材质求值射线很快低于交互帧率,只适合影视烧录。图 48-13 示开发关卡应用。

#fig([图 48-13], [开发测试环境中的暴力全局光照技术,以每像素两样本、屏幕分辨率 50% 渲染;注意黄色……], image("../figures/ch48_fig14.png", width: 11.98cm))
```
  environment, rendered with two samples per pixel at ScreenResolution = 50. Note the yellow
```
#note([附近墙到灌木的红色渗色。])
Final Gather

#heading(level: 2)[为保留暴力积分器优点,2019 年 9 月算法被改进以为 Archviz Interior Rendering 示例 \[4\] 以 24 Hz 影视帧率渲染漫反射互反射。关键洞见:把昂贵材质求值射线转为较便宜可见性射线——把材质求值射线在连续帧时间切片:每像素只一采样调暴力积分器,用上帧模拟数据累积,仿佛真发了期望 spp;累积上帧数据需样本重投影,上帧数据失效时可能严重鬼影。为协调差异,用 primary path reconnection \[6\] 复用已追踪路径:上帧路径数据缓存于中间结构"gather points",每 gather point 编码次级表面位置、记录辐照度、路径创建 PDF;像素世界位置也缓存,用于测试下帧重投影复用判据。Gather point 缓冲作循环缓冲,长度由算法 spp 决定。]


类似 Bekaert 等 \[2\],发射次级可见性射线测试路径重连成功;需携带出射辐射度与活动着色点从上帧模拟创建 gather point 的概率密度;与 NEE 类似,成功重连记录 gather point 漫反射光照。每帧独立通道派发一波漫反射射线,执行流类似暴力但把光照数据写到次级 gather point 缓冲:记录次级表面位置、随机光求值的漫反射出射辐射度、从模拟生成该点概率密度,并提供原始创建点以拒绝不满足当前帧复用判据的点。据此可向这些点投射路径重连事件并纳入缓存光照求值;gather points 通道用与光追反射相同的排序延迟材质求值管线加速(清单 48-8)。gather points 生成后执行 final gather 通道:遍历当前像素所有关联 gather points 并重投影到活动帧;重投影成功者可路径重连——发可见性射线尝试连接着色点世界位置与 gather point 世界位置,成功则着色点记录该点漫反射光照。发现仍需约 16 次路径重连才有良好质量。图 48-14、表 48-1 比较两方法视觉与耗时。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 48-8　单个 gather 样本缓存于 gather points 结构化缓冲,其中……]
```

```
#note([尺寸由通道分辨率与每像素样本决定;为省空间,gather point 的辐照度场封装辐照度与创建 PDF。])
```
  ApplySmoothBias(Roughness, 0.5). This makes surfaces that are already smooth even
```
final gather 限一次漫反射互反射反弹;可通过允许在某事件随机创建 gather point 扩展到多反弹,但为简选一反弹;人为限反弹既降耗时又降方差,鉴于技术总体昂贵是合适折衷;但相机\/对象大幅运动时重投影与路径重连失败会使收敛慢于暴力法。

#fig([图 48-14], [两种全局光照算法结果。上:暴力法;下:final gather 法;为清晰以屏幕百分比 100 渲染。], image("../figures/ch48_fig15.png", width: 11.98cm))
#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 48-1　图 48-14 全局光照通道 GPU 时间;用 NVIDIA RTX 2080 Ti、屏幕百分比 50。]
```

```
#note([每像素一样本(左)与 16 样本(右);为可视化提亮。])
SPP:暴力法\/ Final Gather(ms):1:19.78\/11.63;2:46.95\/13.39;4:121.33\/13.49;8:259.48\/15.86;16:556.31\/20.15。

```

```
#heading(level: 2)[对《堡垒之夜》的可行性]
UE4.24 发布后不久光追 GI 开发暂停(UE5 技术全面开发,不再想扩展终将与新方案竞争的算法);但 DLSS \[11,3,9\] 引发新讨论:早期堡垒测试关卡实验显示 DLSS 性能模式下整套光追着色器可跑约 50 FPS;光追阴影、AO、反射、天光、GI 算法接近发布预算。但正式地图复杂得多,尤其 GI 的原始随机光选择无法应对堡垒大量活动光,即使改进光选择,显著样本噪声(多来自室内照明)使 final gather 难采用;开发中其他功能目标也变:最显著决定是只对太阳(平行光)启用光追阴影;推论是 GI 也可类似排除——把 GI 限太阳,消除光选择算法低效,大面积光采样问题也消失;NEE 样本调为 1 避免第二条阴影射线成本进一步节省。功能集大幅精简后光追 GI 似可行。



#heading(level: 2)[改进]
虽砍掉大量算法需求,为堡垒部署 final gather 仍因性能与采样问题有挑战:显然需更粗分辨率才能进预算,预期需半分辨率或更低;但低分辨率通常需更多重连事件减噪,与时间策略冲突(时间滞后增加时重连成功概率下降),对堡垒快节奏游戏依赖时间历史困难。遂试验扩展 gather point 重投影与路径重连策略:简单的世界重投影改进为时变相机投影以提升快速相机运动稳定性。

#fig([图 48-15], [堡垒 Misty Meadows 应用光追 GI 前后;注意屋顶到建筑的红色渗色。], image("../figures/ch48_fig16.png", width: 11.98cm))
虽然 final gather 初版利用 gather points 时域路径重投影,但预期还需空间与时间复用以增有效 spp;此前空间实验失败,且如 Bekaert 等 \[2\] 已示:常规邻域重建核会呈现强烈结构化噪声(尽管最终误差降低)。进一步实验暂停,同时需解决通用降噪问题:原 GI 降噪器全分辨率工作良好但低分辨率快速退化;NVIDIA 提供 SVGF \[13\] 实现,证明是游戏规则改变者:SVGF 对降采样含噪图容忍度更高、结果优于内置降噪器,轻松接受新空间路径重连策略的结构化噪声并生成悦目结果、提高有效 spp。不幸 SVGF 上采样到所需分辨率时在高反照率表面有渗色瑕疵(图 48-15);虽不频繁但在 Sweaty Sands 兴趣点常见(图 48-16),需处理;紧迫期限下实现上采样预通道让 G-buffer 关联不混淆滤波器;未来若他项目用 SVGF 望解决其高昂成本。表 48-2 为 final gather 迭代改进分解,表 48-3 为各通道成本:限 GI 为平行光并避免光选择显著省成本;DLSS 允许分数尺度显著加速;限 NEE 一样本中等加速;空间重连配 SVGF 重新引入维护时域稳定成本;SVGF 在半与四分之一分辨率均悦目,对应高\/低质量设置。

#fig([图 48-16], [堡垒 Sweaty Sands 应用光追 GI 前后;共享邻域样本产生强结构瑕疵,但 SVGF 仍能重建平滑结果并抑制时域瑕疵。], image("../figures/ch48_fig17.png", width: 11.98cm))


#heading(level: 3)[48.4.3　CPU 优化]
#heading(level: 2)[GPU 缓冲管理]
分析启用光追的 CPU 成本时发现 D3D12 数据缓冲管理需改进:大量

#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 48-2　对图 48-15 应用的渐进改进;最后两项对应当前 GI 高\/低用户设置;RTX 2080 Ti、1080p GPU 时间。]
#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 48-3　渲染图 48-15 的逐通道成本;SVGF 成本恒定,因需运行上采样预通道到所需 DLSS 分辨率;RTX 2080 Ti、1080p。]
改进\/时间(ms):final gather 基线 10.25;仅平行光 6.14;1 NEE 样本 5.59;DLSS 性能模式 2.52;空间重连 2.78;SVGF 降噪 4.42;屏幕百分比 25% 3.22。

通道\/低质量(ms)\/高质量(ms):gather point 追踪 0.18\/0.23;gather point 排序 0.02\/0.03;gather point 着色 0.49\/0.92;final gather 追踪 0.49\/1.18;SVGF 2.03\/2.03。

时间花在游戏期间因网格流送创建销毁加速结构数据缓冲;简单优化:从专用堆子分配而非单个 committed\/placed 资源——因加速结构缓冲须保持 D3D12 #h(0pt, weak: true);RAYTRACING\_ACCELERATION\_STRUCTURE#h(0pt, weak: true); 状态,暂存缓冲保持 #h(0pt, weak: true);UNORDERED\_ACCESS#h(0pt, weak: true);,无状态转换与逐缓冲状态跟踪;还省内存(placed 资源 64K 对齐,多数缓冲更小)。须确保游戏期间不创建 committed 资源(实测可致 100+ ms CPU 尖峰);UE4 D3D12 后端缓冲池调整以支持 TLAS\/BLAS 数据大分配(增大最大分配)。

用于压缩信息回读的缓冲以 placed 资源从专用堆池化子分配;另一问题:几乎所有静态 BLAS 缓冲先临时全尺寸创建再压缩;压缩需回读最终大小并复制到新压缩缓冲,可致大量碎片与浪费;堡垒因时间限制未实现池去碎片,后为 UE5 实现。

#heading(level: 2)[动态光追几何]
另一 CPU 瓶颈:更新 BLAS 前收集更新场景所有动态网格——每网格运行计算着色器生成当帧动态顶点数据,再用临时顶点数据更新\/重新拟合 BLAS;单帧可派发数百次 dispatch 与 build,每次 dispatch 可能用不同计算着色器\/输出顶点缓冲,切换着色器\/状态与绑定不同参数带来大量 CPU 开销。先按着色器排序动态几何更新请求仍不够;切换缓冲与内部资源状态转换也开销;多数动态网格(角色、可变形物)每帧需更新,更新顶点无需持久保存,故可用瞬态逐帧缓冲并简单线性子分配,最小化状态跟踪;每次 dispatch 写缓冲不同部分,无需 UAV 屏障;最后并行生成动态几何更新命令列表与 BLAS 更新命令列表,隐藏惊人的 #h(0pt, weak: true);BuildRaytracingAccelerationStructure#h(0pt, weak: true); CPU 成本。

#heading(level: 2)[构建着色器绑定表]


最大 CPU 成本(远超其他)是为每场景与 RTPSO 构建 SBT;UE 不用持久着色器资源描述符表,所有绑定每帧手工收集并复制到单一共享描述符堆。为减复制成本引入多级缓存:最大收益来自对相同着色器与资源的 SBT 条目去重(同材质用于不同网格或同网格多实例);UE 把着色器资源绑定分成高层"Uniform Buffers"表,典型着色器引用三四个(view、vertex factory、material 等),每个又含纹理\/缓冲\/采样器引用;只需看高层 uniform buffer 即可缓存 SBT 记录而无需查内容;低层缓存在描述符堆中去重实际资源描述符数据,主要需去重采样器描述符(单个 D3D12 采样器堆仅 2048 项且一次只能绑一个);D3D12 CopyDescriptors 成本约等于或大于描述符哈希与哈希表查找插入;最后并行构建 SBT 记录,但加线程收益迅速递减:仍想去重故每线程需本地缓存避免同步,全局描述符堆空间由各线程原子按块分配,降低缓存效率并增总槽数;发现四五个工作线程是并行 SBT 生成最佳点。

#heading(level: 2)[几何剔除]
简单有效加速 CPU 与 GPU 的技术:对当前帧无关实例整个跳过;光追中场景每对象都可能影响画面,但现实中许多对象贡献可忽略。最初试剔除相机后方超过某距离的几何,但对象大覆盖时一帧被拒下帧被接受会闪;改为剔除也考虑实例包围球投影面积,只有足够小才丢弃;简单改动消除闪烁并大幅提速,平均每帧省 2–3 ms。



#heading(level: 2)[DLSS]
NVIDIA DLSS 集成对性能至关重要,使启用光追 GI 及更分辨率光追游戏成为可能;引擎改动已在公开 UE4 代码库 \[5\],UE4 DLSS 插件已在 Unreal Engine Marketplace \[12\]。

#heading(level: 2)[48.5　堡垒过场动画]
虽游戏内启用光追花时间,堡垒团队从早期就把光追用于过场预告与营销内容;转光追管线让美术减少迭代时间、提升整体质量,也帮有离线渲染背景的灯光美术加速学习 UE(已熟悉类似工具);有趣的是这些影视作品虽用例不同、质量要求高于游戏,却用与游戏相同的技术与资产制作。

#heading(level: 2)[48.6　结论]
光追随《堡垒之夜》第 15 赛季(2020 年 9 月)发布,达成比初始更宏大目标;项目多层挑战但成功:游戏启用光追更好看,所有改进已入 UE4 公开代码库 \[5\]。工作未完:实时可扩展仍有开放问题,包括需每帧更新的大量动态几何、需多反弹的复杂光传输、大量动态光场景;这些需图形社区多年努力。Epic 工程团队将继续改进项目技术与路线图上新方法,目标是让光追适用于任何游戏或实时图形应用。



#heading(level: 2)[致谢]
感谢 Epic 渲染团队帮助反馈:Yujiang Wang、Guillaume Abadie、Chris Bunner、Michal Valiant、Marcus Wassmer、Kim Libreri 及所有贡献 UE 光追的工程师;感谢堡垒美术:Jordan Walker、Mike Mulholland、Andrew Harris、Juan Collado、Kirsten Todd、Paul Mader、Alex Gonzalez、Luke Tannenbaum、Maddie Duque、Tim Elek 等;感谢制作与 QA 团队支持:Scott James、Paul Oakley、Shak Khavarian、Kirstin Riddle、Katie McGovern、Petra Pintar、Ari Patrick、Brandon Grable、Stan Hormell、Will Fissler、Zachary Wilson 等;也感谢本书编辑的建议与洞见。

#heading(level: 2)[参考文献]
#refentry("[1]", [Aalto, T. Bringing ray tracing into Remedy’s Northlight engine. https:\/\/www.youtube.com\/watch?v=ERlcRbRoJF0, Nov. 22, 2018. Accessed May 05, 2021.])
#refentry("[2]", [Bekaert, P., Sbert, M., and Halton, J. Accelerating path tracing by re-using paths. In Proceedings of the 13th Eurographics Workshop on Rendering, pages 125–134, 2002.])
#refentry("[3]", [Edelsten, A., Jukarainen, P., and Patney, A. Truly next-gen: Adding deep learning to games and graphics. Presentation at Game Developers Conference, https:\/\/www.gdcvault.com\/browse\/gdc-19\/play\/1026184, 2019.])
#refentry("[4]", [Epic Games. New Archviz interior rendering sample project now available! https:\/\/www.unrealengine.com\/en-US\/blog\/new-archviz-interior-rendering-sample- project-now-available, Dec. 19, 2019.])
#refentry("[5]", [Epic Games. Unreal Engine source code repository. https:\/\/www.unrealengine.com\/en-US\/ue4-on-github, Jan. 1, 2021.])
#refentry("[6]", [Fascione, L., Hanika, J., Heckenberg, D., Kulla, C., Droske, M., and Schwarzhaupt, J. Path tracing in production: Part 1: Modern path tracing. In ACM SIGGRAPH 2019 Courses, 19:1–19:113, 2019. DOI: 10.1145\/3305366.3328079.])
#refentry("[7]", [Heitz, E. Sampling the GGX distribution of visible normals. Journal of Computer Graphics Techniques, 7(4):1–13, 2018. http:\/\/jcgt.org\/published\/0007\/04\/01\/.])
#refentry("[8]", [Kajiya, J. T. The rendering equation. 20(4), 1986.])
#refentry("[9]", [Liu, E. DLSS 2.0: Image reconstruction for real-time rendering with deep learning. Presentation at Game Developers Conference, https:\/\/www.gdcvault.com\/play\/1026697\/DLSS-Image-Reconstruction-for-Real, 2020.])
#refentry("[10]", [Liu, E., Llamas, I., Cañada, J., and Kelly, P. Cinematic rendering in UE4 with real-time ray tracing and denoising. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 19, pages 289–319. Apress, 2019.])
#refentry("[11]", [NVIDIA. Deep Learning Super Sampling (DLSS). https:\/\/www.nvidia.com\/en-us\/geforce\/technologies\/dlss\/, 2019. Accessed December 19, 2019.])
#refentry("[12]", [NVIDIA. DLSS plugin for Unreal Engine 4. Unreal Engine Marketplace, https:\/\/www.unrealengine.com\/marketplace\/en-US\/product\/nvidia-dlss, Feb. 10, 2021.])
#refentry("[13]", [Schied, C., Kaplanyan, A., Wyman, C., Patney, A., Chaitanya, C. R. A., Burgess, J., Liu, S., Dachsbacher, C., Lefohn, A., and Salvi, M. Spatiotemporal variance-guided filtering: Real-time reconstruction for path-traced global illumination. In Proceedings of High Performance Graphics, 2:1–2:12, 2017. DOI: 10.1145\/3105762.3105770.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
