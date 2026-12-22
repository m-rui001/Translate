// 第 40 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(40, [用 RTX 可见性掩码加速布尔可见性操作])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Dirk Gerrit van Antwerpen、Oliver Klehm　NVIDIA
]
Dirk Gerrit van Antwerpen、Oliver Klehm　NVIDIA

#heading(level: 2)[摘要]
检查或展示精细场景时，常需裁剪掉部分几何体以更好观察模型内部。虽然可直接对几何体裁剪，但这是昂贵复杂的操作，常阻碍交互式可视化。本章讨论如何用 NVIDIA OptiX API 加速复杂布尔可见性操作：方法无需任何几何预处理，并支持实时使用任意可见性形状进行任意布尔裁剪操作。本章所有思想同样适用于 DirectX Raytracing 与 Vulkan Ray Tracing。

几何体。any-hit 程序可调用 #h(0pt, weak: true);optixIgnoreIntersection#h(0pt, weak: true); 跳过交点，从而用于实现几何体的挖空与部分可见性。自定义 any-hit 程序虽灵活，但会中断固定功能 RTX 光线遍历，带来可观开销 \[1\]。另一方面，OptiX 还提供访问固定功能 RTX 硬件加速的 8 位可见性掩码 \[3, 2\]：应用可为每个 OptiX 实例指定自定义可见性掩码；类似地为每条追踪光线通过 optixTrace 参数指定自定义光线可见性掩码。若对某实例可见性条件 (ray.mask & instance.mask) != 0 为假，遍历时剔除该实例。因此可见性掩码可指定沿光线与哪些实例求交。掩码 8 位可编码八个独立可见性组：构建加速结构时用实例可见性掩码把每个实例分配到任意或所有组，传给 optixTrace 的逐光线掩码指定该光线可见的组。对一次 optixTrace 调用，每个实例要么完全可见要么完全不可见，故掩码本身无法表达裁剪所需的部分可见性。

#heading(level: 2)[40.2　概述]
本章将基于硬件加速可见性掩码实现高效的实例部分可见性方法：用任意可见性形状与布尔值可见性函数指定实例的部分可见性，并在此基础上实现高层追踪操作——通过组合多次 optixTrace 调用并在 any-hit 程序中求值布尔可见性函数来与部分可见实例求交；随后展示如何通过硬件加速实例与光线可见性掩码消除 any-hit 程序调用来加速该操作；给出实际示例，说明如何把任意布尔值可见性函数近似为八个任意硬件加速布尔值可见性表达式的析取来加速；最后讨论如何在嵌套的、部分裁剪的实心实例端盖（cap）上解析材质。

#fig([图 40-2], [一个形状把空间划分为定义良好的内外区域；多个形状共同把空间划分为多个区域。左：简单形状。中左：复杂形状但内外区域定义良好。中右：无效形状，因为……], image("../figures/ch40_fig02.png", width: 11.98cm))
#note([内部与外部区域定义不清;右:两个形状把空间分为四区域。])
#heading(level: 2)[40.3　部分可见性]
本节展示如何指定实例在整个空间中的部分可见性。最一般地，实例可见性可定义为依赖空间位置的任意布尔值函数：实例可见区域函数为真，否则为假。本方法中这些可见性恒定的区域直接由最多 N 个形状对三维空间的分割指定；每个形状表面由一个实例定义（通常不同于要定义可见性的实例），须把所有空间划分为定义良好的内外区域，即每个形状必须是无边界的可定向流形（图 40-2）。N 个形状共同把三维空间划分成最多 2^N 个区域；每个区域恰由其位于其内部的形状集合定义——换言之，任意形状子集隐式定义一个区域。由于实例可见性在区域内恒定，实例要么在该区域处处可见，要么处处不可见。给定这些可见区域，可见性函数可表达为关于区域所处形状集合的布尔值函数。

#heading(level: 2)[40.4　遍历]
上节用形状集合与以形状子集为参数的布尔值可见性函数指定了实例可见性。现在展示如何构建尊重实例可见性的高层追踪操作：先用 any-hit 程序求值每个实例的最终可见性；下一节再用可见性掩码进一步加速并避免调用 any-hit 程序。

#fig([图 40-3], [光线穿过三个区域直至找到最近可见命中。场景有两个形状 S0、S1 与三个物体 M0、M1、M2，对应可见性函数……], image("../figures/ch40_fig03.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 40-1　Listing 40-1. 穿过可见性恒定区域的 ray marching 循环。]
```
  // March through regions.
  while( true )
  {
    // Find the nearest shape surface (region boundary) or visible hit point.
    {instance,t} = optixTrace( ... tmin, tmax, /*visibilityMask*/ 0xFF, ...,
                        /*payload*/ shapeSet );

    if( miss )
     return false; // Report miss.

    if( instance.isSolid )
     return true; // Report hit.

    // We hit a shape surface; update the shape set.
    shapeSet ^= (1u << instance.shapeIndex);
    // Continue in adjacent region.
    tmin = t;
  }
```
#align(center, image("../figures/ch40_eq04.png", width: 3.95cm))
我们的追踪操作从一个形状表面 ray-march 到下一个，直到击中可见几何体（图 40-3），即反复对形状表面与场景实例做光线追踪。穿过区域时算法跟踪当前区域所处形状集合 S；当光线最近命中形状表面时，更新 S——加入或移除对应形状，再继续穿过相邻区域。为高效，用大小为 N 的位向量跟踪 S，每形状一位：第 i 位为 1 表示 Si ∈ S。这实际上把形状数限制为固定 N，但使增删形状如翻转位一样简单（清单 40-1）。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 40-2　Listing 40-2. 可见性 any-hit 程序。]
```
    __global__ void __anyhit__trace()
    {
     // Load current shape set from payload.
     const unsigned int shapeSet = optixGetPayload_0();

     // Perform arbitrary software visibility test for current instance using
         shape set.
     if( !instance.evalVisibilityFunction( shapeSet ) )
       optixIgnoreIntersection(); // Skip invisible hit and return.

     // ...
    }
```
实例可见性最终在 any-hit 程序中通过针对当前形状集合 S 求值实例可见性函数确定（清单 40-2）：形状集合位向量作为光线数据载荷的一部分传给 any-hit 程序。由于构造上 S 在每个区域内恒定，每个实例的可见性在区域内也恒定。注意实例可见性函数可通过着色器绑定表（SBT）修改——要么为其几何索引不同 any-hit 程序，要么用 SBT 记录中实例特定数据参数化可见性函数（SBT 设置详见第 15 章与 OptiX 文档 \[3\]）。

#heading(level: 2)[40.5　作为布尔可见性函数的可见性掩码]
到目前为止忽略了可见性掩码，而选择在 any-hit 程序中求值实例可见性。这虽灵活，但当场景大片几何不可见时可能频繁调用 many any-hit 而代价很高。为加速，希望在其 any-hit 程序被调用前借助实例与光线可见性掩码剔除不可见实例。可把 OptiX 可见性掩码测试解释为对八个布尔变量 b0,…,b7 的布尔可见性函数 V′\_i 求值：在当前变量真值赋值下若函数为假则剔除实例。传给 optixTrace 的光线可见性掩码编码这八个变量的真值赋值（每变量一位）；实例可见性掩码把实例布尔可见性函数编码为逻辑析取（布尔变量的逻辑 OR），变量对应位为 1 时出现在析取中。例如实例可见性掩码 0b00010001 编码可见性函数 b0 ∨ b4。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 40-3　Listing 40-3. 用可见性掩码加速可见性测试。]
```
    // Re-evaluate the Boolean variables b0 . . . b7.
    visibilityMask = B(shapeSet);

    // Find region boundary or nearest visible hit point.
    {instance,t} = optixTrace( ... tmin, tmax, visibilityMask , ...,
                        /*payload*/ shapeSet );
```
#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 40-1　BI 与 BE 下的可见性函数示例及对应加速可见性函数。]
借助此，可为某实例 i 用可见性掩码指定保守的加速可见性函数 V′\_i 来加速实例可见性函数 V\_i。若 V\_i 应可见时 V′\_i 从不剔除实例，则 V′\_i 相对 V\_i 保守；但它可能未能剔除不可见实例（假阳性），即 V\_i(S) ⇒ V′\_i(B(S))，其中 B 是把形状集合 S 映射到组成光线可见性掩码的八个布尔变量 b0…b7 的任意映射（清单 40-3）。

注意可见性函数 V\_i 与加速可见性函数 V′\_i 特定于每个实例，但映射 B 是全局定义的。B 的选择决定加速可见性函数能多好地近似实例可见性函数，任何假阳性都带来 any-hit 程序开销。最简单的映射 B 是恒等映射 B\_I：直接用当前形状集合作可见性掩码，即当前区域位于形状 Si 内时布尔变量 b\_i 为真。这允许部分可见性，但把形状数限制为 8，且把可见区域限制为形状的并集——只能近似形状的交，完全无法表达形状的否定。表 40-1 给出恒等映射下无法（精确）加速的实例可见性函数示例。

可见性函数　在 B\_I 下加速　在 B\_E 下加速　V0 = ¬S0 无　V′0 = E0　V1 = S0 ∧ S1 V′1 = S0 或 V′1 = S1　V′1 = E1　V2 = S0 ∧ S1 ∨ S2 V′2 = S0 或 V′2 = S1 ∨ S2　V′2 = E1 ∨ E2　V3 = ¬S0 ∨ S1 ∨ S2 无　V′3 = E0 ∨ E1 ∨ E2

#align(center, image("../figures/ch40_eq05.png", width: 11.67cm))
#note([V3 无法加速,而 V1、V2 只能近似;在映射 BE 下,通过精心选择加速表达式 Ei 可完全加速所有函数;使用这些可见性函数的示例场景见图 40-4。])
#fig([图 40-4], [左：光线穿过含三个形状与四个对象、可见性函数使用形状合取与否定的场景：V0 = ¬S0，V1 = S0 ∧ S1，V2 = S0 ∧ (S1 ∨ S2)，V3 = ¬S0 ∨ S1 ∨ S2。右：四个对象及其可见性函数的可视化，灰色区域表示可见性函数为真。], image("../figures/ch40_fig06.png", width: 11.98cm))
#align(center, image("../figures/ch40_eq07.png", width: 11.84cm))
```
灰色区域表示可见性函数求值为 true 的区域。
```
我们改为提出更灵活的映射 B\_E：每个变量 b\_i 由关于形状的任意逻辑表达式 E\_i 定义，每个实例可见性函数 V\_i 是这些表达式某子集的析取，该析取可由加速可见性函数 V′\_i 完美表示。由于映射 B 只在形状表面由软件求值，这些逻辑表达式不受硬件功能限制，可包含形状的合取与否定等 OptiX API 不原生支持的操作（图 40-4）。换言之，只要所有可见性函数都能表达为八个共享加速布尔表达式的析取（这八个表达式可自由选择），可见性函数就完全硬件加速；若某些函数只能保守近似为这些表达式的析取，则仍部分硬件加速，但依赖 any-hit 程序做精确测试。表 40-1 给出用表达式表达图 40-4 可见性函数的示例；表 40-2 给出使用 B\_E 映射时图 40-4 遍历光线的算法内部状态逐步演化。

#heading(level: 2)[40.6　加速表达式]
上节介绍了加速布尔表达式。本节给出形状数 N 较小时定义与求值这些表达式的一种高效方式：利用形状集合 S 的位向量编码。N 个形状上任意逻辑表达式的真值表大小为 2^N；用 2^N 位向量表示实例可见性函数 V\_i 的真值表。S 的位向量编码可方便地索引真值表并查找当前形状集合的可见性赋值。该方法只对较小 N 实用，但求值非常高效。我们取 N = 5，使真值表可用单个 32 位字表示；清单 40-4 给出 any-hit 程序中的实现。更大的 N 需用稀疏格式跟踪集合 S 与表达式真值表，求值更复杂。还需把实例可见性函数分解为给定加速表达式 E\_j 的析取：同样用 2^N 位向量表示每个 E\_j 的真值表，把可见性函数真值表与表达式真值表结合分解（清单 40-5）。注意添加重言式作为表达式 E\_7，保证任何可见性函数至少可被保守近似。剩下是映射 B\_E 本身实现：类似用形状集合索引真值表，把形状集合映射到 OptiX 可见性掩码（清单 40-6）。如何选择最优表达式集以表示场景所有实例可见性函数取决于应用与可见性函数类型，一般最优选择是 NP 时间复杂度的。若编译时未知可见性函数、需运行时选择，可用贪心近似快速找合理集合：例如朴素选取 7 个最常见可见性函数加 1 个回退重言式作为 8 个表达式；另一种直接方法选取可视性函数字面量中出现最频繁的 3 个形状，用其 2³ = 8 种唯一逻辑组合作为加速表达式，其他形状触发 any-hit 软件回退；更高级方法会识别并利用字面量间公共逻辑关系。

#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 40-2　图 40-4 中光线穿过区域直到找到命中时算法演化（使用表 40-1 的可见性函数与 B\_E 映射）……]
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 40-4　Listing 40-4. 回退可见性 any-hit 程序。]
```
  __global__ void __anyhit__trace()
  {
    // Load current shape set from payload.
    const unsigned int shapeSet = optixGetPayload_0();

    // Expand shape set to standard unit bit vector (i.e., exactly 1 bit set).
    unsigned int shapeSetMask = 1 << (31 - shapeSet);

    // Perform software visibility test.
    if( ( instance.assignment & shapeSetMask ) == 0 )
     optixIgnoreIntersection(); // Skip invisible hit and return.

    // ...
  }
```
形状集合 S　shapeSet　visibilityMask　为真的表达式　可见对象　000 001 E0 M0　S0 001 000 无 无　S0, S2 101 100 E2 M2, M3　S0, S1, S2 111 110 E1, E2 M1, M2, M3　S1, S2 110 001 E0 M0　S2 100 001 E0 M0　000 001 E0 M0

```
每个遍历区域显示形状集 S、变量 shapeSet 与 visibilityMask
```
每个遍历区域显示形状集合 S、清单 40-3 的 shapeSet 与 visibilityMask 变量、为真的加速表达式及所得可见对象集合。

#heading(level: 2)[40.7　实心端盖]
借助形状与可见性函数，可高效跳过被裁剪实例的交点；但可能还需为仅部分裁剪掉的实心实例着色。到目前，此类实例表面只会部分可见，实心几何看起来是空心的——形状表面切过部分可见实心几何处不会出现端盖。可选地，可记录此类端盖上的命中（图 40-5）。端盖总是形状表面的一部分：形状表面上命中点属于端盖，当且仅当该命中点位于形状表面一侧可见、另一侧不可见的实心实例内，即实心实例的可见性在形状表面处翻转。可对任一实例用表面两侧形状集合求值可见性函数检查其可见性是否变化（清单 40-7）。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 40-5　Listing 40-5. 为图 40-4 对象设置实例可见性掩码。]
```
  // Generic 32-bit masks for 5 shapes (only 3 are used in this sample)
  const unsigned int MASK_TRUE = 0b11111111111111111111111111111111u;
  const unsigned int MASK_S0 = 0b01010101010101010101010101010101u;
  const unsigned int MASK_S1 = 0b00110011001100110011001100110011u;
  const unsigned int MASK_S2 = 0b00001111000011110000111100001111u;
  const unsigned int MASK_S3 = 0b00000000111111110000000011111111u;
  const unsigned int MASK_S4 = 0b00000000000000001111111111111111u;

  // Array of truth tables of all accelerated expressions
  const unsigned int masks[8] = {
   ~MASK_S0, // E0 = ¬S0
    MASK_S0 & MASK_S1, // E1 = S0 ∧ S1
    MASK_S0 & MASK_S2, // E2 = S0 ∧ S2
    // ...
    // Add tautology to guarantee that all functions can be approximated.
    MASK_TRUE // E7 = 1
  };

  // Map a truth table mask to a disjunction of RTX-accelerated expressions.
  void setupInstance( Instance &instance, unsigned int assignment )
  {
    unsigned int visibilityMask = 0;
    unsigned int joinedMask = 0;

    // Enable all implying clauses.
    for( unsigned int i = 0; i < 8; ++i )
    {
     // masks[i] -> assignment
     if( ( ~assignment & masks[i] ) == 0 )
     {
       joinedMask |= masks[i];
       visibilityMask |= ( 1 << i );
     }
    }

    // Check for biconditional.
    if( joinedMask != assignment )
    {
       // Instance visibility functions cannot be exactly expressed using
          accelerated expressions. Set tautology expression and force
          anyhit program for software fallback.
     visibilityMask |= ( 1 << 7 );
     instance.flags |= OPTIX_INSTANCE_FLAG_ENFORCE_ANYHIT;
    }

    instance.assignment = assignment;
    instance.visibilityMask = visibilityMask;
  }

  // ...
  // Try to express instance visibility functions as disjunction of RTX-
      accelerated expressions.
  setupInstance( M0, ~MASK_S0 ); // V0 = ¬S0
  setupInstance( M1, MASK_S0 & MASK_S1 ); // V1 = S0 ∧ S1
                                                 ( )
  setupInstance( M2, MASK_S0 & (MASK_S1 | MASK_S2) ); // V2 = S0 ∧ S1 ∨ S2
  setupInstance( M3, ~MASK_S0 | MASK_S1 | MASK_S2 ); // V3 = ¬S0 ∨ S1 ∨ S2
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 40-6　Listing 40-6. 用任意逻辑表达式把形状集合映射为可见性掩码。]
```
    // Map shape set encoding to RTX visibility mask
    // using accelerated expressions.
    unsigned int B_E( unsigned int shapeSet )
    {
     unsigned int visibilityMask = 0;

     // Expand shape set to standard unit bit vector (i.e., exactly 1 bit set).
     unsigned int shapeSetMask = 1 << (31 - shapeSet);

     // Enable all conjunctions with matching visibility.
     for( unsigned int i = 0; i < 8; ++i )
     {
       // If shape set implies expression , enable conjunction.
       if( ( shapeSetMask & masks[i] ) != 0 )
       {
        visibilityMask |= ( 1 << i );
       }
     }

     return visibilityMask;
    }
                        S0
                                         S1
                             M0
                   M1 M2
                                     M3
```
#fig([图 40-5], [在嵌套、部分可见对象的端盖处记录命中并解析端盖材质；每区域光线段重新追踪以更新材质栈；形状 S0 上的端盖命中解析为材质 M2。对象可见性函数 V0 = S0 ∨ S1，V1 = ¬S0，V2 = (¬S0 ∧ S1) ∨ (S0 ∧ ¬S1)，V3 = ¬S0 ∧ S1。], image("../figures/ch40_fig08.png", width: 11.98cm))
#align(center, image("../figures/ch40_eq09.png", width: 11.02cm))
现在可检查表面命中点是否为包围实心实例的端盖，但仍需当前命中点处包围不可见实心对象的所有候选列表。我们用材质栈 \[5\] 跟踪：光线进入实心实例时压栈，离开时移除。注意除可见实心对象外，栈上还须跟踪不可见实心对象；不幸的是所有不可见实心对象在遍历时被剔除，不知道是否进入或离开了它们。解决办法是在 ray march 期间重新追踪穿过每区域的光线段（清单 40-8）：重追踪时强制所有不可见几何可见，用另一 any-hit 程序在重追踪光线段每个命中点更新材质栈；重追踪光线段按构造只与不可见几何相交。OptiX API 不保证沿光线交点 any-hit 程序调用顺序，因此简单按调用顺序压栈\/出栈可能导致实心对象嵌套错误；为此还跟踪材质栈上所有实心对象沿光线记录的最远命中距离，用它解决嵌套，从而用最后进入的实心对象材质为端盖着色（图 40-5 中网格 M2）。也可用用户指定优先级解决嵌套 \[4\]。正确解析端盖材质代价显著：每光线段都要重追踪，追踪调用数翻倍；不可见实心对象的 any-hit 调用进一步增加成本。但用 any-hit 程序远比 ray marching 穿过所有不可见命中轻量（后者每个穿过的不可见表面都会增加一次追踪调用）。注意不易把追踪与重追踪合并为单次调用：材质栈只应更新到下一个形状表面命中前的不可见命中，但 OptiX 调用顺序无保证，可能调用到形状表面之后，导致形状表面命中处材质栈无效；重追踪到形状表面命中的精确光线段可解决。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 40-7　Listing 40-7. 测试实心与形状实例的交是否产生端盖。]
```
  bool isCap( Instance &solidInstance , Instance &shapeInstance , unsigned int
      shapeSet )
  {
    unsigned int preShapeSet = shapeSet;
    unsigned int postShapeSet = shapeSet ^ shapeInstance.shapeMask;

    // Expand shape set to standard unit bit vector (i.e., exactly 1 bit set).
    unsigned int preShapeSetMask = 1 << (31 - preShapeSet);
    unsigned int postShapeSetMask = 1 << (31 - postShapeSet);

    bool preVisible, postVisible;
    preVisible = (solidInstance.assignment & preShapeSetMask) != 0;
    postVisible = (solidInstance.assignment & postShapeSetMask) != 0;

    return preVisible != postVisible;
  }
```

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 40-8　Listing 40-8. 带端盖检测的 ray marching。]
```
    // March through regions.
    while( true )
    {
     // Re-evaluate the Boolean variables b0 . . . b7.
     visibilityMask = B(shapeSet);

     // Find region boundary or nearest visible hit point.
     {instance,t} = optixTrace( ... tmin, tmax, visibilityMask | /*fallback*/ 0
         x80, ..., /*payload*/ shapeSet );

     if( !miss )
     {
       // Retrace ray segment to update material stack in anyhit program.
       {instance,t} = optixTrace( ... tmin, t, /*forced visibility*/ 0xFF,
          OPTIX_RAY_FLAG_ENFORCE_ANYHIT , ... );
     }

     if( miss )
       return none; // Report miss.

     if( instance.isSolid )
       return instance.solid; // Report solid hit.

     // We hit a shape surface.
     lastT = 0;
     capSolid = none;

     // Search last entered cap solid on the material stack.
     for( all solids on material stack )
     {
       // If the solid on the stack is a cap ...
       if( isCap( solid.instance, instance, shapeSet )
       {
        // ... and is farthest along the ray,
        if( solid.lastT > lastT )
        {
          // ... record the cap hit.
          lastT = solid.lastT;
          capSolid = solid;
        }
       }
     }

     if( capSolid is not none )
       return capSolid; // Report solid cap hit.

     // Update shape set.
     shapeSet ^= (1u << instance.shapeIndex);
     // Continue in adjacent region.
     tmin = t;
    }
```
#fig([图 40-6], [对从场景内相机出发的主光线，其材质栈与形状集合通过从场景外向光线原点追踪一条虚拟光线来初始化。], image("../figures/ch40_fig10.png", width: 11.98cm))
#heading(level: 2)[40.8　相机初始化]
到目前为止假定所有光线原点都在场景外，其形状集合 S 与材质栈可初始化为空。但实践中光线可从场景内任意处甚至不可见几何内出发：从着色命中点生成次级出射光线可直接沿用入射光线的最终材质栈与形状集合 S（图 40-6）；主光线则需特殊初始化。生成有效材质栈与形状集合的鲁棒方法是从场景外向相机原点追踪一条设置光线：遍历时正常更新形状集合与材质栈，但所有几何视为不可见，最终得到相机原点正确的形状集合与材质栈（图 40-6）。注意形状表面命中报告顺序不影响最终形状集合 S，且已知光线精确终点，故设置光线无需按区域 ray-march，可在单次 optixTrace 调用中用 any-hit 程序更新形状集合与材质栈。主相机光线常从公共相机原点（针孔相机）或附近（有限孔径相机）出发，可利用此点在单独通道中为相机原点生成一份初始材质栈与形状集合，供所有从相机出发的主光线共享；有限孔径相机仍需从公共相机原点向主光线在镜头上的实际起点追踪一条额外虚拟光线，但通常很短，远比每主光线重新生成初始化便宜。类似地，动画相机可在帧间通过从旧相机原点向新相机原点追踪单条虚拟光线廉价更新初始化，而不必每帧从头生成。


#heading(level: 2)[参考文献]
#refentry("[1]", [Dunn, A. Tips and tricks: Ray tracing best practices. NVIDIA Developer Blog, https:\/\/developer.nvidia.com\/blog\/rtx-best-practices\/, May 20, 2019. Accessed March 2, 2021.])
#refentry("[2]", [Microsoft. Instance masking. DirectX Raytracing (DXR) Functional Spec, https:\/\/microsoft.github.io\/DirectX-Specs\/d3d\/Raytracing.html\#instance-masking, 2018. Accessed March 2, 2021.])
#refentry("[3]", [NVIDIA. NVIDIA OptiX 7—Programming guide. https:\/\/raytracing-docs.nvidia.com\/optix7\/guide\/index.html, 2021. Accessed March 2, 2021.])
#refentry("[4]", [Schmidt, C. and Budge, B. Simple nested dielectrics in ray traced images. Journal of Graphics Tools, 7(2):1–8, 2002. DOI: 10.1080\/10867651.2002.10487555.])
#refentry("[5]", [Wächter, C. and Raab, M. Automatic handling of materials in nested volumes. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 139–148. Apress, 2019.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
