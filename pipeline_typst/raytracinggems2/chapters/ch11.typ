// 第 11 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(11, [用实时光线追踪处理半透明])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Tianyi “Tanki” Zhang　NVIDIA
]
#heading(level: 2)[摘要]
半透明是实时渲染中的难题。尽管光栅化中已有多种处理半透明的技术，但由于屏幕空间之外的几何表面信息有限，结果远不令人满意。例如多层 alpha 混合实现并不简单，且在许多情况下仍会失败，更不用说折射、吸收等基于物理的半透明效果。本章概述借助硬件加速光线追踪的半透明渲染效果。光线追踪使光栅化不可能实现的技术成为可能，同时也改进了其他技术。我们将展示如何在光线追踪中实现透明度，并讨论正确性与准确性之间的权衡。本章重点不是解释不同算法，而是实现；为简便起见使用 DirectX Raytracing（DXR）术语，但方法同样适用于 Vulkan。

#heading(level: 2)[11.1　半透明材料的分类]
谈半透明时，无论怎样定义材质模型的参数化，都可分成两大类。一类是基于物理的半透明材料，通过物理属性——散射系数 σs 与吸收系数 σa——建模，通常用于描述参与介质。σs 描述每单位距离发生外散射事件的概率，σa 表示光在介质中每行进单位距离被吸收的概率 \[3\]。光穿过体积时会发生不同事件（图 11-1）。在真实三维世界中，所有物体及其间空间都有一定体积，可基于这些体积内的距离定义散射与吸收。

#fig([图 11-1], [能量穿过参与介质时发生的不同事件 \[1\]。], image("../figures/ch11_fig01.png", width: 11.98cm))
#fig([图 11-2], [光击中带不透明度的表面时，容易想象成部分能量穿过表面。本示例中表面不透明度为 0.7，即 70% 能量被反射，其余 30% 直接穿过表面。], image("../figures/ch11_fig02.png", width: 11.98cm))
但在虚拟世界中，并非所有物体都是封闭几何体——即光线穿过几何体时会出现一对交点：先击中正面，再击中背面。渲染没有体积的几何体（如四边形、圆盘）时，假定一个厚度即可得到物理上合理的结果。另一类基于不透明度的非物理材质在游戏引擎中广泛采用：用单个浮点不透明度 α 表示表面的“透明”程度，如图 11-2 所示。不透明度越低，表面越透明。渲染半透明材料的核心思想称为 alpha 混合；光栅化管线中有许多不同方法，各有优劣 \[1\]。

#heading(level: 2)[11.2　概述]
图 11-3 是渲染器需要处理的常见示例。理想方法是射出一条在场景中反弹的光线，并沿途生成更多次级光线，确保所有贡献来源都被充分采样；但这需要远超实时渲染器所能承受的时间。因此实时渲染把半透明分解为不同效果，在具有不同假设的不同通道中分别处理，并跳过对结果保真度贡献有限的部分。

#fig([图 11-3], [光线穿过场景时，主光线发生折射进入物体，离开物体时再次折射，并击中带散射材质的物体。渲染器需通过对光源采样等计算所有点处的辐射亮度……], image("../figures/ch11_fig03.png", width: 11.98cm))
#note([计算可见性项以得到射线携带的总吞吐。])
为给该示例着色，我们先采用路径追踪风格的半透明通道（11.3 节），它能很好地处理“清澈”材料——即只有吸收（或不透明度）而无散射的材料。11.5 节介绍处理半透明材料可见性的方案，也可直接用于渲染透明阴影。

#heading(level: 2)[11.3　单一半透明通道]
为实时渲染器处理半透明效果的一个良好起点，是加入路径追踪式的半透明通道：每像素射出一条主光线穿过场景，在进入或离开几何体时折射，直到达到最大弹射次数或击中不透明表面。图 11-4a 展示该通道中一条光线如何穿过场景。主光线从相机出发击中半透明表面，我们用入射光辐射亮度为表面着色；随后按折射率（IoR）折射并进入几何体。光线在几何体内部时，还可采样距离与相位函数来估计单次散射事件。光线从另一侧离开几何体时，对命中点着色，并按 Beer–Lambert 定律评估基于吸收的透射率。遗憾的是，上述朴素方法在实时中会产生许多明显视觉伪影。一个典型例子是用户把一片玻璃放在相机前（图 11-5）：所有不透明物体都在前向半透明通道之前由延迟通道着色，并且出于性能考虑，渲染器通常只计算直接光照等基础能量贡献。若要让半透明物体后方的不透明物体保持同样保真度，该通道需调用各种效果的全部算法，代价会迅速变得很高。改善该问题的一个技巧是：尽可能获取前序不透明物体着色通道合成好的输出辐射亮度缓冲区，而不必每次都重新着色命中点。可用 G-buffer 中的信息（对象 ID、世界位置、法线等）检验命中点的多种属性，判断光线是否击中了包含在 G-buffer 中的内容。见清单 11-1。

#fig([图 11-4], [(a) 二维半透明通道中光传输示例。球与立方体为半透明，三角形为不透明；为保持图面简洁只画了少数代表性路径。(b) 主渲染管线只着色不透明物体，并把结果存入……], image("../figures/ch11_fig04.png", width: 11.98cm))
#fig([图 11-5], [(a) 仅有不透明物体的场景，视线一部分被薄玻璃片遮挡，且半透明光线击中不透明物体时未获取 G-buffer。(b) 无玻璃片的参考图。(c) 当半透明路径击中……], image("../figures/ch11_fig05.png", width: 11.98cm))
#note([G-buffer;本例两条射线命中同一点;无需再次着色,渲染器可直接从 G-buffer 取辐射度利用已有结果。])
考虑性能时,渲染器通常只计算漫反射等基本能量贡献。

#note([不透明对象时程序检查几何与材质属性并尝试取 G-buffer 辐射度;图中"过曝"线条不是瑕疵,而是玻璃切片内底面。])
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 11-1　Listing 11-1. 递归路径追踪式半透明路径的伪代码。]
```
    void TraceTranslucency(RayDesc ray, inout float3 throughput , inout float3
       radiance, int depth)
    {
       if(depth > MAX_DEPTH) return;
       HitInfo hit = TraceRay(ray, ...);
       float3 directLightingOutgoingRadiance = shaderHit(hit);
          // Direct lighting
       if(hit.isBackHit) {
          throughput *= exp(-hit.absorptionCoefficient * hit.hitT);
       }
       radiance += throughput * directLightingOutgoingRadiance;

       RayDesc reflectionRay = getReflectionRay(ray, hit);
       TraceTranslucency(reflectionRay , throughput , radiance, depth + 1);
       RayDesc refractionRay = getRefractionRay(ray, hit);
       TraceTranslucency(refractionRay , throughput , radiance, depth + 1);
    }

    void TranslucentRayGen()
    {
       uint2 pixelIndex = DispatchRaysIndex().xy;
       RayDesc ray = GetPrimaryFromPixel(pixelIndex);
       float3 totalRadiance = 0;
       TraceTranslucency(ray, float3(1, 1, 1), totalRadiance , 0);
       OutputToTexture(pixelIndex, totalRadiance);
    }
```
#heading(level: 2)[11.4　管线设置]
11.4　管线设置

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 11-2　Listing 11-2. 必要的管线设置。]
```
  // Setup on the CPU side

  ///// This part should be shared between CPU and GPU. /////
  #define INSTANCE_OPAQUE (1<<0)
  #define INSTANCE_TRANSLUCENT (1<<1)
  #define INSTANCE_IS_SOMETHING_ELSE (1<<2)
  //----------------------end shared code---------------------//

  // CPU
  D3D12_RAYTRACING_INSTANCE_DESC opaqueInstance , translucentInstance;
  opaqueInstance.InstanceMask |= INSTANCE_OPAQUE;
  translucentInstance.InstanceMask |= INSTANCE_TRANSLUCENT;
  // ...

  // GPU
  // Only trace opaque geometries.
  uint rayMask = INSTANCE_OPAQUE;
  // Trace opaque and translucent geometries.
  // uint rayMask = INSTANCE_OPAQUE | INSTANCE_TRANSLUCENT;

  TraceRay(sceneAcc, flags, rayMasks, /*other arguments*/);
```
渲染器需要能调用只追踪渲染管线中部分几何体的 TraceRay()，才能实现 11.3 节的通道。这需要两步：首先渲染器要能对材质分类，并判断对象实例具有何种材质；其次着色器要能访问该信息并过滤掉不需要的几何体。见清单 11-2。#h(0pt, weak: true);D3D12\_RAYTRACING\_INSTANCE\_DESC#h(0pt, weak: true); 中的 InstanceMask 字段可用于第一项任务：它是构建加速结构几何体实例时声明的 8 位掩码，用户可用这些位对几何体分类。TraceRay() 的参数之一是 #h(0pt, weak: true);InstanceInclusionMask#h(0pt, weak: true);，驱动会检查 !((#h(0pt, weak: true);InstanceInclusionMask#h(0pt, weak: true); & InstanceMask) & 0xff) 以跳过某些实例。渲染器可利用此特性决定接受哪些类别，其余在遍历时忽略。这是过滤几何体最快的方式，并提供逐光线级别的细粒度控制。唯一缺点是只有 8 位可用，在生产渲染器中可能很快耗尽。渲染器还可把逐几何体数据绑定为每个命中着色器的局部根签名的一部分。另一种存储类别信息的方式是把它作为几何体数据的一部分：运行时用户可把类别作为载荷传入，或将其配置为绑定到通道的全局常量数据。通过在 any-hit 着色器中有条件地调用 IgnoreHit()，渲染器可过滤几何体，但会有 any-hit 调用的开销。这种方式系统灵活性最大，代价是开销增加。虽然可通过强制执行 #h(0pt, weak: true);RAY\_FLAG\_FORCE\_OPAQUE#h(0pt, weak: true); 光线标志减少部分开销，但若实例调用许多不同的 closest-hit 着色器，频繁的指令缓存未命中仍会造成较大性能损失；此外还放弃了通过 any-hit 着色器处理额外逻辑的机会。

#heading(level: 2)[11.5　半透明材料的可见性]
我们将介绍允许物体部分遮挡光线的透明阴影（如图 11-6），区别于物体要么完全遮光、要么完全透光的传统阴影。因此可见性项不再是二值 0 或 1，而是 0 到 1 之间的连续……

#fig([图 11-6], [两个相互重叠的透明盒。主要挑战之一是正确处理可见性项，包括落在透明几何体上的透明阴影。], image("../figures/ch11_fig06.png", width: 11.98cm))
……浮点值。这使半透明物体能投射彩色阴影，提高真实感，并带来光栅化单色阴影贴图无法实现的艺术效果。可见性衰减（现实中的透射率）发生在光穿过体积、部分能量被吸收时。由于半透明材料试图在没有体积的情况下描述不透明度，计算可见性项的一种方式是把颜色与不透明度混合。无论材质模型如何，设表面不透明度为 α，则可见性可表示为 (1 – α)。注意 α 通常表示单个浮点数，但也可以是三个浮点数，分别表示 RGB 各通道的不透明度。给定若干物体的不透明度 α0, α1, …, αn，总可见性为 v = Π(1 – αi)。　(11.1)

与渲染透明物体时的 alpha 混合不同（图 11-7），注意 1 – v（即总不透明度 α）与顺序无关。这对实现很有利，因为渲染器可利用 any-hit 着色器（其沿光线的调用顺序任意），而不必按从前到后的顺序逐条投射光线。清单 11-3 展示计算可见性的设置。光线载荷存储总可见性 v，初始为……

#fig([图 11-7], [透明阴影的颜色取决于光源还剩多少能量，结果与顺序无关。为演示，示例中的光线上画了三条色光束，分别代表 R、G、B 通道……], image("../figures/ch11_fig07.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 11-3　Listing 11-3. 可见性光线设置：载荷与 raygen 着色器。]
```
  struct Payload
  {
     float3 accumulatedVisibility;
     float hitT;
  };
  struct HitInfo;
  float3 TraceVisibilityRay(HitInfo hit)
  {
     Payload payload;
     payload.accumulatedVisibility = float3(1, 1, 1);
     payload.hitT = 0;
     RayDesc shadowRay = CreateShadowRayFromHit(hit);
     // It is fine to use RAY_FLAG_ACCEPT_FIRST_HIT_AND_END_SEARCH.
     TraceRay(shadowRay, ..., RAY_FLAG_ACCEPT_FIRST_HIT_AND_END_SEARCH , ...,
         payload);
     return payload.accumulatedVisibility;
  }
```
#note([表面,能量按表面不透明度衰减。])
……1。值得一提的是，#h(0pt, weak: true);RAY\_FLAG\_ACCEPT\_FIRST\_HIT\_AND\_END\_SEARCH#h(0pt, weak: true); 在此设置下仍有效：一旦可见性降为 0 或光线击中任何不透明物体，遍历立即终止。若没有该标志，即使光线已击中不透明物体后的透明物体，仍会继续测试。另一种提高性能的替代方案是限制半透明命中的最大次数，代价是产生一些伪影。我们计算材质属性得到不透明度 αi，并令 v = v \* (1 – αi)。只要新的 v 大于 0，就调用 IgnoreHit()，但仍更新命中信息，确保通过载荷仍获得正确的最近命中信息（清单 11-4）。这种设置可能带来两种结果……

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 11-4　Listing 11-4. 可见性光线设置：any-hit 着色器。]
```
    [shader("anyhit")]
    void ahs(Payload payload)
    {
       // geometryData is constant data that bound to the shader with
       // geometry instance data.
       // Each any-hit shader includes the corresponding material shader logic.
       float3 opacity = materialOpacity(geometryData);
       float3 visibility = float3(1, 1, 1) - opacity;
       payload.accumulatedVisibility *= visibility;
       if(payload.hitT == 0) {
          payload.hitT = RayCurrent();
       } else {
          payload.hitT = min(payload.hitT, RayCurrent());
       }
       if(any(payload.accumulatedVisibility > 0)) {
          IgnoreHit();
       }
    }
```
……情况：若光线上没有任何物体，或所有命中都在 any-hit 着色器中被忽略（想象只击中半透明物体），将调用 miss 着色器；若某条光线在 any-hit 着色器中被接受，或击中任何不透明几何体，则调用 closest-hit 着色器，此时 v 不会被更新——开发者需在这些情况下把 v 设为 0。若更希望覆盖命中信息，也可选择覆盖（清单 11-5）。遍历过程中，对非不透明几何体的所有潜在命中会依次调用 any-hit 着色器，尽管规范并不保证光线原点与最大距离之间的潜在命中只调用一次，这提供了优化遍历的机会；因此该设置在若干边缘情形下可能失败。虽然可用 #h(0pt, weak: true);D3D12\_RAYTRACING\_GEOMETRY\_FLAG\_NO\_DUPLICATE\_ANYHIT\_INVOCATION#h(0pt, weak: true); 获得正确结果，我们为总体保持更好的遍历性能而选择不用。失败时结果会偏暗，但迄今未观察到这种情况。扩展该设置还可实现随机不透明度。为保持本节简洁，跳过随机不透明度算法 \[2\] 的说明，假定读者理解其实现。该管线用一条光线渲染可见性缓冲区，大约每个表面调用一次 any-hit 着色器；要渲染 16 样本可见性缓冲区，先投射一条带 16 个 hitT 的光线。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 11-5　Listing 11-5. 可见性光线设置：closest-hit 着色器与 miss 着色器。]
```
  [shader("closesthit")]
  void chs(Payload payload)
  {
     // If we want to get the first opaque closest hit
     payload.hitT = RayCurrent();
     payload.accumulatedVisibility = 0;
  }

  [shader("miss")]
  void miss(Payload payload)
  {
     if(payload.hitT == 0) {
        payload.hitT = 1.f / 0.f; // Set to INF.
     }
  }
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 11-6　Listing 11-6. 16 样本随机不透明度光线设置。]
```
  struct VisPayload
  {
     float hitT[16];
  };
  void ahs(VisPayload payload)
  {
     // geometryData is constant data that bound to the shader with
     // geometry instance data.
     // Each any-hit shader includes the corresponding material shader logic.
     float opacity = materialOpacity(geometryData);
     for(int i = 0; i < 16; i++) {
        // Pass i as additional seed.
        bool opaque = opacity > random01(i);
        if(opaque) {
           if(payload.hitT[i] == 0) {
              payload.hitT[i] = RayCurrent();
           } else {
              payload.hitT[i] = min(payload.hitT[i], RayCurrent());
           }
        }
     }
     IgnoreHit();
  }
```
any-hit 着色器将随机数与不透明度比较 16 次，为每个条目决定是否把候选视为命中，然后更新对应 hitT 并调用 IgnoreHit()；命中距离随后存入缓冲区。清单 11-6 展示如何用单条光线调用 16 个样本计算最终颜色。追踪光线后，只需把 16 个样本求和并应用 alpha 校正，如清单 11-7。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 11-7　Listing 11-7. 16 样本随机不透明度着色通道。]
```
    struct ShadePayload
    {
       float3 finalColor[16];
       float hitT[16]
    }
    void ahs(ShadePayload payload)
    {
       // geometryData is constant data that bound to the shader with
       // geometry instance data.
       // Each any-hit shader includes the corresponding material shader logic.
       float opacity = materialOpacity(geometryData);
       float3 color = materialColor(geometryData);
       // Fetch 16 hitT and compare against the current T.
       float visibility = sampleVisibility(DispatchRayIndex().xy, RayCurrent())
          ;
       for(int i = 0; i < 16; i++) {
          // Pass i as additional seed.
          bool opaque = opacity > random01(i);
          if(opaque) {
             if(payload.hitT[i] == 0) {
                payload.hitT[i] = RayCurrent();
                payload.finalColor[i] = visibility * color * opacity;
             } else {
                payload.finalColor[i] = payload.hitT[i] < RayCurrent() ?
                   payload.finalColor[i] : visibility * color * opacity;
                payload.hitT[i] = min(payload.hitT[i], RayCurrent());
             }
          }
       }
       IgnoreHit();
    }
```
#heading(level: 2)[11.6　结论]
我们是否已用光线追踪解决了实时渲染中的半透明问题？绝对没有，它仍是一个开放问题。除前述内容外，更大的挑战是体积散射。本章没有介绍统一方案，原因很简单：实时领域并不存在统一方案，只能做不同假设和估计，渲染所能承受的效果。引入光线追踪的最大收益是为开发者工具箱增加了一件额外工具，使他们能轻松访问屏外几何信息，这是许多高级效果所必需的。虽说“硬件加速光线追踪引入后魔法般解决一切”肯定言过其实，但我们确实能把部分注意力从繁琐的引擎侧基础设施工作上移开，让渲染管线获得一些屏外信息——例如各种阴影贴图……

……技术、反射捕获等。可以预期，更复杂地使用光线追踪管线也将推动硬件架构演进，以帮助应对我们面临的挑战。

#heading(level: 2)[致谢]
作者希望本章实用，若对读者有所启发和帮助便算成功。感谢 NVIDIA 的 Omniverse RTX 渲染器团队——一支兼具实时与离线渲染专业人士的技术团队；没有团队内的精彩讨论，许多技术不会成为现实。也感谢朋友 Alan Wolfe、Blagovest Taskov、Daqi Lin、Eugene D’Eon 与 Tiantian Xie 审阅本章，以及分篇编辑 Per Christensen 编辑本章。所有渲染结果均由 Omniverse RTX 渲染器在实时模式（实现结果）或路径追踪模式（参考）下生成。

#heading(level: 2)[参考文献]
#refentry("[1]", [Akenine-Möller, T., Haines, E., and Hoffman, N. Real-Time Rendering. A K Peters\/CRC Press, 4th edition, 2018.])
#refentry("[2]", [Enderton, E., Sintorn, E., Shirley, P., and Luebke, D. Stochastic transparency. IEEE Transactions on Visualization and Computer Graphics, 17(08):1036–1047, 2011. DOI: 10.1109\/TVCG.2010.123.])
#refentry("[3]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann, 3rd edition, 2016.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
