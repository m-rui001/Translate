// 第 46 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(46, [《控制》中的光线追踪])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Juha Sjöholm、Paula Jukarainen NVIDIA;Tatu Aalto Remedy Entertainment
]
Juha Sjöholm、Paula Jukarainen NVIDIA;Tatu Aalto Remedy Entertainment

#heading(level: 2)[摘要]
本章描述《控制》中如何使用光线追踪,解释不透明与透明反射、近场间接漫反射光照、接触阴影等光追效果及为其定制的降噪器;这些效果实现卓越画质同时保持实时帧率。

#heading(level: 2)[46.1　引言]
2019 年发售的《控制》是最早使用光追的游戏之一,以多种方式用光追提升画质;采用光栅与光追结合的混合渲染:

#fig([图 46-2], [《控制》启用光追效果的一帧简化分解,示出光栅与光追分别用于不同目的。], image("../figures/ch46_fig02.png", width: 11.98cm))
光追用于不透明与透明反射、近场间接漫反射光照、接触阴影;结合展示光追可在实时游戏中达到新真实感水平。图 46-2 为简化帧分解;引言解释引擎公共特性,其余章节详述各效果与降噪实现及实时优化;突出两个反复出现的关键策略:；尽可能缩短射线以减少非相干性。；以恰当精度着色非相干射线,既减噪又提性能。

#heading(level: 3)[46.1.1　NORTHLIGHT 引擎]
《控制》用 Remedy 自研 Northlight 引擎,采用带无绑定材质系统的延迟光照,简化光追效果(追踪并着色次级射线,见 46.2–46.4 节)实现优化,也允许每像素对选定光源追踪阴影射线(46.5 节)。引擎还支持对所有材质近似统一参数化与着色模型用于射线命中着色,对非相干射线尤其有效(46.2.2)。

#heading(level: 3)[46.1.2　预计算全局光照]
Northlight 支持预计算基于体素的全局光照(Aalto \[1\]),在优化光追反射与间接漫反射中起关键作用(46.2.3、46.4)。预计算由路径追踪器基于静态对象与选定光源执行,关卡 GI 数据存于稀疏体积纹理;给定位置可用分辨率由美术创作;用世界位置与方向向量采样,结果为该位置给定方向朝向半球的辐照度。


#heading(level: 3)[46.1.3　加速数据结构构建]
所有光追通道共用同一加速结构;构建重要原则是使用与光栅化相同的几何 LOD,避免自相交并尽可能给光追更多细节;设计目标是比光栅后屏幕空间技术更准确。选择对象时对场景对象做扩展相机视锥剔除以收集可能贡献的对象;包含所有不透明与多数 alpha 测试对象,部分 alpha 植被省略(视觉收益小却增加成本);以不透明网格渲染的粒子也包含;混合对象与粒子排除但无显著视觉问题;为发现透明表面以在其上渲染反射,混合对象用特殊剔除掩码插入结构(46.3.1)。为减内存与缓存流量,所有静态加速结构做 DXR 压缩。蒙皮网格用计算着色器把蒙皮顶点输出到缓冲再作为三角形几何表示;重建更新经调制以改善总性能,但每帧光栅与光追网格匹配;所有构建在异步计算队列执行(图 46-2)。

#heading(level: 3)[46.1.4　光源聚类]
着色镜面反射或间接漫反射命中需知哪些光源影响命中位置;评估所有场景灯光不可能(关卡可有数千动态光)。光栅已有屏幕 tile 光剔除,但不适合射线命中;光追效果另执行光源聚类通道:在视图空间对轴对齐三维网格单元剔除灯光,网格尺寸有限且匹配光追范围;聚类通道把影响每网格单元的光源索引存纹理;着色命中时处理与命中位置匹配单元的光源列表。

#heading(level: 2)[46.2　反射]
《控制》中光追镜面反射实现直接:依视图方向与 G-buffer 表面属性每像素生成反射射线;匹配光追与光栅几何 LOD 避免自相交;因从深度重建世界位置不准确,射线原点加按像素深度缩放朝相机并沿法线的偏置;除天空像素外每像素追一条射线。使用 GGX 镜面 BRDF,表面粗糙度空间变化;设计目标是反射在所有内容一致工作(图 46-3)。下面描述平衡画质与性能的技术:射线长度、未命中回退、命中着色质量是关键。图 46-4 为工作流。

#heading(level: 3)[46.2.1　以变化射线长度追踪反射射线]
每像素射线方向从 GGX 分布重要性采样;粗糙度越高邻像素方向越不相干,图像噪声与计算成本越高。为避免会在降噪中被去除的噪声并降成本,

#fig([图 46-3], [左:屏幕空间反射;右:光追反射,细节更准确;已应用 46.6 节降噪。], image("../figures/ch46_fig03.png", width: 11.98cm))
#fig([图 46-4], [光追反射渲染总体流程。], image("../figures/ch46_fig04.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 46-5　最大粗糙度 1.0 的表面,射线]
反射射线长度依表面粗糙度限制(图 46-5):粗糙度 0 时约 200 m,随粗糙度增至 1 线性\/指数降至约 3 m,经实验选为视觉合理;为使反射对象靠近反射面时平滑出现,还对射线长度施加基于像素索引的随机变化,隐藏未命中\/命中切换瑕疵。

46.2.2 统一命中着色:着色 G-buffer 时《控制》有多种材质变体与特殊模型(角色皮肤、眼、发),但光追命中着色对所有材质使用基于简单参数化 PBR 的统一变体(46.1.1),

#fig([图 46-5], [反射射线长度随粗糙度变化:左粗糙度低、方向分布相干时生成更长射线;右粗糙度高、方向分布发散时用更短射线。], image("../figures/ch46_fig05.png", width: 11.99cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 46-1　用于 alpha 测试的单一任意命中着色器伪代码。]
```
  uint material = GetHitMaterialID();
  uint3 vertexIndices = GetHitVertexIndices();
  float2 uv = InterpolateHitUV(barycentrics , vertexIndices);
  float alpha = SampleMaterialAlpha(material, uv);

  if (alpha < 0.5f)
     IgnoreHit();
```
#note([非相干。])
因此 DXR 中只需一个任意命中与一个最近命中着色器(清单 46-1)。统一路径虽近似但在实践中视觉合理,简化开发并尤其对非相干射线与 alpha 测试有满足性能,也减噪输出;命中着色结果是到达 G-buffer 表面的辐射度,经 46.6 节降噪后应用到接收面。

#heading(level: 3)[46.2.3　用于射线未命中的预计算全局光照]
镜面反射射线未命中时,用预计算 GI(46.4 节)近似射线方向来的辐射度:在未命中射线末端采样该数据(图 46-6),把所得半球辐照度转为平均辐射度作近似。这不准确(仅静态几何与灯光、分辨率有限、辐照度转平均辐射度可漏光),但实践视觉合理。

#fig([图 46-6], [未命中射线的预计算 GI 使用:左反射射线命中对象并着色;右射线未命中太远对象,在末端采样 GI 近似入射辐射度。], image("../figures/ch46_fig06.png", width: 11.98cm))
#note([采样 GI 数据得半球辐照度,再转为平均辐射度。])

#heading(level: 3)[46.2.4　命中与未命中的统一全局光照采样]
进一步统一:命中与未命中部分走同一代码路径,因 GI 数据用于近似命中的第二次反弹与未命中的第一次反弹——命中在命中位置采 GI 作第二反弹近似,故命中\/未命中处理不在 hit\/miss 着色器内。着色在光追通道后的单独计算通道进行,减少缓存压力(尤其非相干射线):命中着色器解析几何法线与纹理坐标并连命中位置、材质 ID 存纹理供着色通道;命中位置存视图空间以用半精度浮点;未命中用特殊材质 ID 标记。清单 46-2 为统一 GI 采样着色概览。

#heading(level: 2)[46.3　透明反射]
许多关卡含大量玻璃窗、内墙及玻璃表面物品(挂钟、海报框),在其上加光追反射是不错补充;不同情况反射见图 46-7。下面说明如何识别接收光追反射的透明表面、生成反射射线并把结果应用到接收面。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 46-2　对命中与未命中执行 GI 采样的着色通道伪代码。]
```

```
#fig([图 46-7], [左:透明表面基于环境贴图的反射;右:光追反射,细节显著更准确。], image("../figures/ch46_fig07.png", width: 12.49cm))
#note([与未命中。])
```
  float originDepth = DecodeGBufferDepth();
  float3 position = DecodeHitOrMissPosition();
  uint material = DecodeHitMaterialID();
  float3 normal = DecodeHitNormal();
  float2 uv = DecodeHitUV();
  bool isHit = isMaterialHit(material);

  float3 rayDirection = ReconstructRayDirection(originDepth , position);
  float3 irradiance = SampleGI(isHit, position, normal, rayDirection);
  float3 radiance;

  if (isHit) {
     radiance = ShadeHit(position, normal, rayDirection , material, uv,
         irradiance);
  }
  else {
     radiance = ConvertToAverageRadiance(irradiance);
  }

  WriteOutput(radiance);
```

#fig([图 46-8], [光追透明反射渲染总体流程。], image("../figures/ch46_fig08.png", width: 11.98cm))
#fig([图 46-9], [先对透明对象追踪主射线发现透明表面,再对最近找到表面追踪递归反射射线;主射线长度受光栅不透明深度限制。], image("../figures/ch46_fig09.png", width: 12.47cm))
#heading(level: 3)[46.3.1　发现透明表面]
《控制》用光追找透明表面:主射线只对透明对象追踪,长度依光栅不透明深度缓冲限制以只发现可见表面(图 46-9);若命中透明表面,按表面属性生成反射射线,否则标记该像素无透明表面。替代方案是光栅透明 G-buffer 再据此追次级射线,但光追方案性能有竞争力:主射线方向天然相干、处理统一简单。透明对象与其他对象插入同一加速结构但用不同剔除掩码;也试过单独结构,但总体性能差异不大,为简单用公共结构。总性能为加速结构构建与……

发现透明表面后本可继续主射线发现下一透明表面,但为性能透明反射限最近表面;更多层会令额外反射射线成本过高。

#heading(level: 3)[46.3.2　追踪透明反射射线]
反射射线依主射线命中生成,每像素一条(同不透明反射);求表面法线并应用法线贴图,但忽略粗糙度,反射方向始终完美镜面反射无随机化,从而避免另一次降噪。游戏中多数透明表面其实是镜面反射体,视觉无困扰;光追无自动纹理 LOD,需近似 LOD 采样法线贴图,否则法线贴图反射方向某些情况很噪;基于世界空间像素大小的简单 LOD 足够。反射射线限长 60 m(游戏多为室内不常到达,但为稳定性能仍设);超限后用关闭光追时的环境立方体贴图;接近限长时从光追结果渐淡到立方体贴图结果避免突变。命中着色与不透明反射相同,单独计算通道用视图空间聚类剔除的动态光做简化统一着色。虽透明不支持粗糙反射,丰富法线细节偶尔导致非常不相干的方向,增加非相干访存与缓存压力(碎玻璃是典型挑战,射击游戏常见)。

#fig([图 46-10], [左:预计算 GI 以屏幕空间遮蔽调制后应用到不透明表面;右:在预计算 GI(以光追遮蔽调制)之外再在表面应用光追动态间接漫反射。], image("../figures/ch46_fig10.png", width: 12.47cm))
#heading(level: 3)[46.3.3　向光栅透明表面添加反射]
从反射方向来的入射辐射度不立即应用到表面;透明表面实际着色在单独光栅通道:入射辐射度与透明表面深度一起存纹理;光栅化着色透明对象时比较着色表面深度与纹理深度,匹配则用存储辐射度代替环境立方体贴图反射。这解耦了反射着色与反射面着色,并允许用与关闭光追时相同的前向着色光栅方法渲染透明表面。

#heading(level: 2)[46.4　近场间接漫反射光照]
《控制》光追间接漫反射实现与镜面反射相似,但因它还替代用屏幕空间遮蔽调制预计算 GI,有两方面:既作光追环境光遮蔽,又实际评估动态间接漫反射光照。

#fig([图 46-11], [基于 G-buffer 生成间接漫反射射线,长度有限;未命中时应用预计算 GI 而非命中表面辐射度,使效果兼具光追环境光遮蔽与动态间接光。], image("../figures/ch46_fig11.png", width: 11.98cm))
#note([遮蔽与动态间接漫反射照明。])
按 Lambert 漫反射 BRDF 用余弦分布从光栅 G-buffer 生成射线,限长 1 m;短射线擅长解析动态遮挡物遮挡,远处静态大对象遮挡已预计算在 GI 数据(未命中时应用,图 46-11);命中时用命中表面辐射度代替。评估辐射度时忽略镜面 BRDF 以消除噪声(每像素一射线近似半球漫反射积分时方向相关高光可带来大量噪声);命中用预计算 GI 近似第二反弹,类似镜面反射实现部分统一的命中\/未命中处理——无论命中与否都执行 GI 采样;着色在单独计算通道用简化统一材质参数化\/着色模型及视图空间光聚类结果。

#heading(level: 2)[46.5　接触阴影]
传统阴影贴图可能因分辨率不足或偏置产生阴影痤疮;虽有缓解方法,光追是从根本上避免这些问题的省力方式。

#fig([图 46-12], [接触阴影渲染总体流程。], image("../figures/ch46_fig12.png", width: 11.98cm))
光追阴影精确解可见性,但对数百光源可能不实际,尤其大场景需长射线;阴影贴图在大尺度上好而快,光追阴影擅长短射线,何不结合?结合可高画质高性能:阴影贴图处理多数,光追用很短射线补细节。图 46-12 方案:为所有投影光源渲染常规阴影贴图;选少数光源做接触阴影并追(非半透明)可见性;可见性缓冲降噪后用于光照(46.6.2);最终用阴影贴图与降噪接触阴影共同着色。

#heading(level: 3)[46.5.1　光源选择]
光源用视锥体剔除,光照延迟;主光照通道记录每像素最大强度点光\/聚光灯;无点光\/聚光覆盖的像素留空;这些光在主光照忽略,稍后用光追接触阴影与阴影贴图可见性加入;若最大强度缓冲有光就对它追接触阴影。图 46-13 示例:黑色区域无点光\/聚光。

#heading(level: 3)[46.5.2　追踪接触阴影]
追踪简单:从当前像素世界位置向选定光源追射线;为软阴影,用光源半径内偏移抖动方向。

#fig([图 46-13], [聚光灯索引存红通道,点光索引存绿通道;这些光不总覆盖全屏,通常少数不同光占主导。], image("../figures/ch46_fig13.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 46-14　。]
聚光与点光都视为球形光,产生软半影但带噪声,需降噪;也可多追射线,但一像素一射线配良好降噪器与短距离效果好。方向偏移先采样蓝噪声纹理得随机种子,采样同心圆盘,乘光半径后用光正交基抖动方向;仅对相机视锥内不透明表面追接触阴影;命中\/未命中着色器返回二值可见性与命中距离 hitT 并存储;聚光与点光可见性写入同一缓冲不同通道。结果比较见图 46-14。

《控制》只对两个最重要光源计算光追阴影,限射线长度且每像素一射线;性能与视觉影响很好。

#fig([图 46-14], [左:基础阴影贴图;右:接触阴影补充地板与其他对象接触处细节。], image("../figures/ch46_fig14.png", width: 11.98cm))
#heading(level: 2)[46.6　降噪]
降噪是光追效果必要部分:许多效果基于蒙特卡洛积分天然含噪;通常以性能换质量,但好降噪器可兼得。降噪从各效果的光线生成着色器开始:抖动方向所用随机噪声会影响含噪图外观,差噪声生成器会留下可识别图案;着色射线时就丢弃噪声源可简化降噪,如避免粗糙面非相干射线、用平滑预计算数据代替稀疏射线得干净图。但并非所有噪声可避免,不同效果需不同滤波。

《控制》为反射、间接漫反射、接触阴影分别实现降噪器;输入略有不同,受益于不同滤波方法;受 SVGF \[5\] 启发。

#heading(level: 3)[46.6.1　反射与间接漫反射降噪器]
减噪措施:粗糙面短射线、未命中采预计算 GI、透明反射作镜面;方向用世界位置随机噪声抖动减屏幕相关;间接漫反射同样。两降噪器最相似共用多数代码但分通道执行:先有萤火虫滤波(嵌入时域通道)钳制尖峰高强度,采源纹理强度并用低 mip 平均亮度钳制,两效果用不同 mip 与常数;然后与上帧空间滤波结果做常规时域累积(清单 46-3);反射降噪器用方差钳制 \[4\]。时域后空间滤波:反射每方向(水平\/垂直)执行两次,间接漫反射三次;每样本带权重,权重依效果变,最后加权解析最终色;最后一次空间迭代再与首次时域结果做一次时域累积。空间后为降噪信号加回 Fresnel 分量(两者),解调 Fresnel 使待降噪信号更干净。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 46-3　时域滤波。]
```
    void TemporalFilter(...) {
       // Read source: reflections or indirect diffuse illumination.
       float3 finalColor = sourceTexture.Load(uint3(position, 0));
       // Filter high frequencies using lower mip levels of sourceTexture.
       finalColor = clampIntensity(finalColor);
       float2 previousUv = reprojectToPreviousFrame(position);
       float3 previousColor = historyColor.SampleLevel(sampler, previousUv , 0.0
          f);
       float temporalWeight = <user-defined-maximum >;
       temporalWeight *= isDepthValid(currentDepth , previousDepth);
       temporalWeight *= getVelocityWeight(currentUv, previousUv);
    #if RELECTIONS
       previousColor = doVarianceClip(previousColor);
    #endif
       finalColor = lerp(finalColor , previousColor , temporalWeight);
       targetTexture[position] = finalColor;
    }
```

#heading(level: 2)[加权选项]
空间滤波用多种加权:除时域累积,还用一组依效果的滤波器;权重经调优,多依表面属性验证\/加权并用手选常数。反射降噪器用双边权重、滤波权重 \[5\]、基于命中距离的权重、方差钳制与平滑度权重;粗糙反射主要用预计算 GI 降噪,故可用表面属性(深度、法线、粗糙度)双边滤波。间接漫反射噪声大得多,滤波更宽松:主要限制可接受数据距离而非严格按表面属性丢弃;用双边权重、滤波权重与命中信息权重。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 46-4　空间滤波。]
```
  void SpatialFilter(...) {

     // Initialize pixel position, pixel UV, previous position, etc.
     ...
     float currentWeight = 1.0f;
     float sampleWeights[4] = { 1.0f, 1.0f, 1.0f, 1.0f };
     float3 currentColor = sourceTexture.Load(position);

     currentWeight *= getWeightsUsingBilateralFilter(...);
     currentWeight *= getWeightsUsingFilterWeights(...);

     for (int i = 0; i < 4; ++i) { // Samples from neighborhood
        sampleColor[i] = sourceTexture.Load(position + extentOffset(i + 1));
        // Apply a number of filters depending on
        // which effect we are denoising.
        sampleWeights[i] *= getWeightsUsingFilterA(...);
        sampleWeights[i] *= getWeightsUsingFilterB(...);
        sampleWeights[i] *= getWeightsUsingFilterC(...);
        ...
     }

     // Resolve samples.
     currentColor *= currentWeight;
     for (int i = 1; i < 4; ++i) {
        sampleColor[i] *= sampleWeights[i];
     }

     float3 finalColor = currentColor;
     for (int i = 1; i < 4; ++i) {
        finalColor += sampleColor[i];
     }

     // Normalize with total weight from this pass.
     finalColor *= inv(currentWeight + length(sampleWeights));

     // Do one more temporal pass.
     if (isLastIteration) {
        // Same logic as before
        ...
        finalColor = lerp(finalColor , previousColor , temporalWeight);
     }
     targetTexture[position] = finalColor;
  }
```
图 46-15、46-16 分别示反射与间接漫反射降噪结果。

#heading(level: 2)[双边权重]
双边权重从深度、法线、平滑度、材质 ID 缓冲带偏移采四样本,各样本集算权重再合并(清单 46-5)。

#fig([图 46-15], [含噪(左)与降噪(右)反射缓冲比较。], image("../figures/ch46_fig15.png", width: 11.98cm))
#fig([图 46-16], [含噪(左)与降噪(右)间接漫反射缓冲比较。], image("../figures/ch46_fig16.png", width: 11.98cm))
46.6.2 接触阴影降噪器:接触阴影光线生成着色器为降噪做两准备:用蓝噪声作方向偏移随机种子;写出 hitT 与可见性。随机种子采样同心圆盘,乘光半径偏移方向;hitT 稍后降噪用。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 46-5　双边权重。]
```
  void getBilateralWeight(...) {
     float depth0 = depthBuffer.Load(position);
     float depth1 = depthBuffer.Load(position + offset1);
     float depth2 = depthBuffer.Load(position + offset2);
     ...
     // Repeat for other buffers.
     float4 weightDepth = abs(depth0 - float4(depth1, depth2, depth3, depth4)
         );
     ...
     // Repeat for other sample sets.
     float4 finalWeight = 1.0f;
     finalWeight *= max(<user-defined-min>, saturate(1.0f - weightDepth * <
         user-defined-multiplier >));
     ...
     // Repeat for other weights.
     return finalWeight;
  }
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 46-6　阴影滤波。]
```
  LightData centerLight; // Fill LightData struct.
  ...
  centerLight.sigma = GetRadiusInWorld(worldPos, centerLight.worldPosition ,
      lightRadius , centerLight.hitT) * 0.6666f;

  for (int i = 1; i < filterSize; i += filterStepSize) {
     samplePosition = position + int2(-i,-i) * filterDirection;
     DenoisePixel(denoisedVisibility , sumOfWeights , centerLight ,
         samplePosition , currentDepth , positionInWorld);
     samplePosition = position + int2(i, i) * filterDirection;
     DenoisePixel(denoisedVisibility , sumOfWeights , centerLight ,
         samplePosition , currentDepth , positionInWorld);
  }

  denoisedVisibility /= sumOfWeights;
  denoisedVisibility = saturate(denoisedVisibility);

  // Write out denoisedVisibility.
```
阴影降噪器(清单 46-6)类似反射\/间接漫反射降噪器:先时域滤波(重投影成功则上帧可见性与当前帧累积),后针对阴影定制的空间滤波:知道哪个光命中哪像素并可访问该光信息,可高效降噪。

空间滤波深受 Story 与 Liu \[2\] 的 Gameworks 空间阴影滤波启发;可分离,每方向执行

#fig([图 46-17], [光半径可用 hitT 投影到阴影表面。], image("../figures/ch46_fig17.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 46-7　投影光半径。]
```
    float GetRadiusInWorld(float3 surfacePosition , float3 lightPosition , float
       lightRadius , float hitT) {
       float3 surfaceToLight = lightPosition - surfacePosition;
       float3 hitPosition = surfacePosition + hitT * normalize(surfaceToLight);
       float hitDistance = length(lightPosition - hitPosition);
       float lightHalfFov = asin(lightRadius / hitDistance);
       return tan(lightHalfFov) * hitT;
    }
```
一次。空间滤波思想:每像素检查哪个光可能产生阴影,近似把光半径投影到被遮蔽表面,用该信息加权邻样本。权重用高斯权重,sigma 由世界空间光半径算 \[3\]。先初始化滤波核,取当前像素(中心)光数据:世界光位置、半径、索引、可见性、hitT、Gaussian 偏差。

```
    struct LightData {
       float3 lightPositionInWorld;
       float hitT;
       float lightRadius;
       float sigma;
       float visibility;
       uint lightIndex;
    };
```
Gaussian 偏差由投影光半径算(图 46-17):用表面位置、光位置、hitT(清单 46-7)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 46-8　DenoisePixel。]
```
  void DenoisePixel(inout float denoisedVisibility , inout float sumOfWeights ,
      LightData centerLight , LightData centerPoint , uint2 sampePosition ,
      float centerDepth , float3 positionInWorld) {

     // Check point light and spotlight indices at sample pixel.
     uint sampleLightIndex = GetLightIndex(sampePosition);
     float sampleDepth = GetDepth(sampePosition);

     // Sample raw contact shadow buffer.
     float sampleVisibility = GetVisibility(sampePosition);

     // Check sample validity in depth.
     uint isValid = IsValid(sampleDepth , centerDepth) ? 1 : 0;

     float sampleWeight = 0.0f;
     float distanceSampleToCenter = length(positionInWorld -
         samplePositionInWorld);

     // We can use this sample if it's visibility data is
     // from the same light as the center.
     if (sampleLightIndex == centerLight.index && isValid) {
        // Calculate Gaussian weight in world space.
        sampleWeight = GetWeightInWorld(distanceSampleToCenter , centerLight)
            ;
     }

     denoisedVisibility += sampleVisibility * sampleWeight;
     sumOfWeights += sampleWeight;
  }
```
初始化后可采样:核半径 8 像素,步长 2 像素;每步调 DenoisePixel,采样本像素可见性并按深度与光索引验证(清单 46-8);若与核中心同光则可用。

只有样本来自中心像素同一光源才可用;理论上最大强度光缓冲每像素可来自不同光(场景多光),此时无法降噪(每像素可见性来自不同光),幸好《控制》不常见。每个有效样本算到核中心世界空间距离并算高斯权重:

```
  float GetWeightInWorld(float length, float sigma) {
     if (sigma == 0.0f)
        return (length == 0.0f) ? 1.0f : 0.0f;
     return exp(-(length * length) * rcp(2.0f * sigma * sigma));
  }
```
#fig([图 46-18], [左:含噪;右:降噪。上:聚光灯阴影;中:几个点光阴影;下:合并阴影缓冲。], image("../figures/ch46_fig18.png", width: 11.98cm))
全部滤波步骤后写出降噪可见性用于光照;结果见图 46-18。

#heading(level: 2)[46.7　性能]
光追性能逐帧变化,取决于透明表面屏幕覆盖与接触阴影选定光覆盖。我们在 RTX 3090、2560×1440 下捕获两代表帧(图 46-19):所有光追效果共约 8.9 ms(总帧 19 ms)与 7.1 ms(总帧 16 ms),含追踪、着色命中结果与降噪;占帧时间显著比例,但光追实现原本不可能的效果并大幅增强真实感。

#fig([图 46-19], [在 RTX 3090、2560×1440 捕获用于性能测量的两帧。], image("../figures/ch46_fig19.png", width: 11.98cm))
#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 46-1　各光追效果耗时(RTX 3090,2560×1440);加速结构构建异步不计入总成本。]
表 46-1 显示各通道耗时:降噪常与追踪相当甚至更久。追踪性能主要依赖射线数与帧几何内容,降噪仅依渲染分辨率;降噪耗时与追踪相当听起来多,但实践在性能与画质间良好平衡:增加射线数显著影响性能(从 1 到 2 rays\/pixel 常使追踪时间翻倍,但对画质影响可能不大)。我们认为较低射线数配领域专用降噪器是当前画质与性能的最佳平衡。

(表格:通道\/帧1 ms\/帧2 ms):加速结构构建(异步)0.6\/1.0;反射追踪 1.0\/1.4;反射着色 1.4\/1.1;反射降噪 0.8\/0.8;透明反射追踪 0.8\/0.3;透明反射着色 0.7\/0.1;间接漫反射追踪 0.8\/0.7;间接漫反射着色 0.8\/0.6;间接漫反射降噪 1.1\/1.0;接触阴影追踪 0.8\/0.4;接触阴影降噪 0.7\/0.7;总计 8.9\/7.1。

#heading(level: 2)[46.8　结论]
本章展示如何在混合渲染器实现光追反射、近场间接漫反射与接触阴影:通过仔细调优输入信号并设计领域专用降噪器,使这些效果达到适合上市游戏的画质与性能。《控制》首发令人满意;光追可增强也用于无硬件光追平台的现有渲染管线,无需大费周章即可带来传统光栅不可能实现的细节与准确性;效果与实现契合游戏,期待未来项目利用光追。

#heading(level: 2)[参考文献]
#refentry("[1]", [Aalto, T. The latest graphics technology in Remedy’s Northlight engine. Presentation at Game Developers Conference, https:\/\/www.dropbox.com\/s\/ni32kzk0twjzwo0\/RemedyRenderingGDC18.pptx?dl=0, 2018.])
#refentry("[2]", [Gruen, H., Roza, M., and Story, J. “Shadows” of the Tomb Raider: Ray tracing deep dive. Presentation at Game Developers Conference, https:\/\/www.gdcvault.com\/play\/1026163\/-Shadows-of-the-Tomb, 2019.])
#refentry("[3]", [Mehta, S., Wang, B., and Ramamoorthi, R. Axis-aligned filtering for interactive sampled soft shadows. ACM Transactions on Graphics, 31(6):163:1–163:10, 2012. DOI: 10.1145\/2366145.2366182.])
#refentry("[4]", [Salvi, M. An excursion in temporal supersampling. Presentation at Game Developers Conference, 2016.])
#refentry("[5]", [Schied, C., Kaplanyan, A., Wyman, C., Patney, A., Chaitanya, C. R. A., Burgess, J., Liu, S., Dachsbacher, C., Lefohn, A., and Salvi, M. Spatiotemporal variance-guided filtering: Real-time reconstruction for path-traced global illumination. In Proceedings of High Performance Graphics, 2:1–2:12, 2017.])
#refentry("[6]", [Smal, N. and Aizenshtein, M. Real-time global illumination with photon mapping. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 24, pages 409–436. Apress, 2019.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
