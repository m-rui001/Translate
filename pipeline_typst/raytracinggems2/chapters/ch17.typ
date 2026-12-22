// 第 17 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(17, [在 DirectX Raytracing 中使用无绑定资源])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Matt Pettineo Ready At Dawn Studios
]
Matt Pettineo Ready At Dawn Studios

#heading(level: 2)[摘要]
Direct3D 12 中的资源绑定可能复杂且难以正确实现,尤其与 DirectX Raytracing 结合时。本章解释如何用无绑定(bindless)技术让着色器全局访问所有资源,从而简化应用与着色器代码,并开启新技术。

#heading(level: 2)[17.1　引言]
在 Direct3D 12 出现前,GPU 纹理与缓冲资源通过简单的 CPU 驱动绑定模型访问:GPU 资源访问能力通常暴露为固定的一组"槽位",

绑定到逻辑 GPU 管线的特定阶段,并由 API 函数允许把资源视图"绑定"到某个槽位。这类绑定模型适合早期 GPU,

资源可自由嵌入用户定义数据结构。这种灵活性在传统渲染中非常有用,

#heading(level: 2)[17.2　DXR 的传统绑定]
与 D3D12 其余部分一样,DXR 用根签名指定如何向着色器程序提供资源。根签名

#fig([图 17-2], [D3D12 中传统资源绑定的示例。根签名包含两个条目……], image("../figures/ch17_fig02.png", width: 11.98cm))
#note([缓冲视图(CBV)。])
占用 32 字节(#h(0pt, weak: true);D3D12\_SHADER\_IDENTIFIER\_SIZE\_IN\_BYTES#h(0pt, weak: true);),且必须位于 32 字节对齐偏移(#h(0pt, weak: true);D3D12\_SHADER\_IDENTIFIER\_SIZE\_IN\_BYTES#h(0pt, weak: true);)。

```
  struct ShaderIdentifier
  {
     uint8_t Data[D3D12_SHADER_IDENTIFIER_SIZE_IN_BYTES] = { };

     ShaderIdentifier() = default;
     explicit ShaderIdentifier(const void* idPointer)
     {
        memcpy(Data, idPointer, D3D12_SHADER_IDENTIFIER_SIZE_IN_BYTES);
     }
  };

  struct HitGroupRecord
  {
     ShaderIdentifier ID;
     D3D12_GPU_DESCRIPTOR_HANDLE SRVTableA = { };
     D3D12_GPU_DESCRIPTOR_HANDLE SRVTableB = { };
     uint32_t Padding1 = 0; // Ensure that CBV has 8-byte alignment.
     uint64_t CBV = 0;
     uint8_t Padding[8] = { }; // Needed to keep shader ID at
                         // 32-byte alignment
  };
```
对于含大量网格与材质的复杂场景,局部根签名方法很快变得笨拙且易错。在 CPU 上填充命中着色器表时生成局部根签名参数最直接,但若需频繁支持动态参数会消耗宝贵 CPU 周期;它也使着色器程序受限于旧版 D3D 的局限:必须预先知道命中着色器所需资源集,且着色器须使用静态资源绑定。用计算着色器在 GPU 上生成着色器表可实现更 GPU 驱动的渲染,但比 CPU 实现更难编写、验证与调试,且不能消除着色器和动态选择资源的限制。两种方法与 DXR 1.1 新增的内联光线追踪根本不兼容(局部根签名不再可用),因此通用渲染场景需限制更少的绑定方案以使用新 RayQuery API。

#heading(level: 2)[17.3　D3D12 中的无绑定资源]
无绑定技术让着色器程序可全局访问当前所有已加载资源,而非只限于小子集。D3D12 支持对所有使用着色器可见描述符堆的资源类型进行无绑定访问:SRV、CBV、UAV 与采样器;但各类型有不同限制,主要取决于设备暴露的 #h(0pt, weak: true);D3D12\_RESOURCE\_BINDING\_TIER#h(0pt, weak: true);。17.5 节详述这些限制,这里主要聚焦 SRV,因其通常构成着色器访问资源的大头,其余概念也很容易推广。在 D3D12 中启用无绑定资源的关键是把根签名设置为通过单个根参数暴露整个描述符堆,最直接的是添加类型为 #h(0pt, weak: true);D3D12\_ROOT\_PARAMETER\_TYPE\_DESCRIPTOR\_TABLE#h(0pt, weak: true); 的参数,

带一个无界描述符范围:

```
  // Unbounded range of descriptor SRV to expose the entire heap
  D3D12_DESCRIPTOR_RANGE1 srvRanges[1] = {};
  srvRanges[0].RangeType = D3D12_DESCRIPTOR_RANGE_TYPE_SRV;
  srvRanges[0].NumDescriptors = UINT_MAX;
  srvRanges[0].BaseShaderRegister = 0;
  srvRanges[0].RegisterSpace = 0;
  srvRanges[0].OffsetInDescriptorsFromTableStart = 0;
  srvRanges[0].Flags = D3D12_DESCRIPTOR_RANGE_FLAG_DESCRIPTORS_VOLATILE;

  D3D12_ROOT_PARAMETER1 params[1] = {};

  // Descriptor table root parameter
  params[0].ParameterType = D3D12_ROOT_PARAMETER_TYPE_DESCRIPTOR_TABLE;
  params[0].ShaderVisibility = D3D12_SHADER_VISIBILITY_ALL;
  params[0].DescriptorTable.pDescriptorRanges = srvRanges;
  params[0].DescriptorTable.NumDescriptorRanges = 1;
```
构建渲染命令列表时,把 #h(0pt, weak: true);ID3D12DescriptorHeap#h(0pt, weak: true);::#h(0pt, weak: true);GetGPUDescriptorHandleForHeapStart#h(0pt, weak: true);() 返回的句柄传给 #h(0pt, weak: true);SetGraphicsRootDescriptorTable#h(0pt, weak: true);() 或 #h(0pt, weak: true);SetComputeRootDescriptorTable#h(0pt, weak: true);(),即可让整个堆内容对着色器可用。这样描述符可放在堆中任意位置而无需划分。着色器中访问特定资源描述符可用描述符索引技术:HLSL 中先声明某类着色器资源(如 Texture2D)的数组,再用普通整数索引。最简单的方式是用常量缓冲把描述符索引传给着色器,如图 17-3。

```
  Texture2D GlobalTextureArray[] : register(t0);
  SamplerState MySampler : register(s0);

  struct MyConstants
  {
     uint TexDescriptorIndex;
  };
  ConstantBuffer <MyConstants > MyConstantBuffer : register(b0);

  float4 MyPixelShader(in float2 uv : UV) : SV_Target0
  {
     uint texDescriptorIndex = MyConstantBuffer.TexDescriptorIndex;
     Texture2D myTexture = GlobalTextureArray[texDescriptorIndex];
     return myTexture.Sample(MySampler, uv);
  }
```
#fig([图 17-3], [用法无绑定技术访问 SRV 描述符的示例。根签名含一个根 CBV,指向包含全局描述符堆中描述符 32 位索引的常量块;在无绑定设置下,描述符], image("../figures/ch17_fig03.png", width: 11.98cm))
#note([着色器所需资源无需在描述符堆中连续,也无需按着色器访问或声明顺序排列。])
要让此例工作,只需确保根签名的描述符表参数映射到着色器中 Texture2D 数组使用的 t0 寄存器;若映射正确,着色器实际上可访问整个全局描述符堆(至少所有能映射到 Texture2D 类型的描述符)。当前 HLSL 的限制之一:需为每种要访问的 HLSL 资源类型声明单独数组,且各自使用不重叠的寄存器映射。简单办法是为每个资源数组使用不同寄存器空间,从而继续使用无界数组而不必在着色器中编译数组大小。

```
    Texture2D Tex2DTable[] : register(t0, space0);
    Texture2D<uint4> Tex2DUintTable[] : register(t0, space1);
    Texture2DArray Tex2DArrayTable[] : register(t0, space2);
    TextureCube TexCubeTable[] : register(t0, space3);
    Texture3D Tex3DTable[] : register(t0, space4);
    Texture2DMS <float4> Tex2DMSTable[] : register(t0, space5);
    ByteAddressBuffer RawBufferTable[] : register(t0, space6);
    Buffer<uint> BufferUintTable[] : register(t0, space7);
    // ... and so on
```
注意不仅不同类型资源(如 Texture2D 与 Texture3D)需分开数组,同一 HLSL 资源类型的不同返回类型(用 C++ 模板语法)也可能需要分开数组。

上例同时有 Texture2D 与 Texture2D\<uint4\>(无返回类型的纹理隐含返回 float4)。要支持所有 DXGI 纹理格式,就不可避免地需要多种返回类型的纹理,因为某些格式要求着色器以特定返回类型声明 HLSL 资源。下表列出 DXGI\_FORMAT 枚举中各格式修饰符对应的返回类型:UNORM→float、SNORM→float、FLOAT→float、UINT→uint、SINT→int。分开资源数组与寄存器空间绑定的后果是根签名中每个声明数组都要有对应描述符范围;幸运的是可在单个根参数中堆叠多个无界描述符范围,因此每个根签名只需绑定一次全局描述符堆:

```
  D3D12_DESCRIPTOR_RANGE1 ranges[NumDescriptorRanges] = {};
  for(uint32_t i = 0; i < NumDescriptorRanges; ++i)
  {
     ranges[i].RangeType = D3D12_DESCRIPTOR_RANGE_TYPE_SRV;
     ranges[i].NumDescriptors = UINT_MAX;
     ranges[i].BaseShaderRegister = 0;
     ranges[i].RegisterSpace = i;
     ranges[i].OffsetInDescriptorsFromTableStart = 0;
     ranges[i].Flags = D3D12_DESCRIPTOR_RANGE_FLAG_DESCRIPTORS_VOLATILE;
  }

  D3D12_ROOT_PARAMETER1 params[1] = {};

  // Descriptor table root parameter
  params[0].ParameterType = D3D12_ROOT_PARAMETER_TYPE_DESCRIPTOR_TABLE;
  params[0].ShaderVisibility = D3D12_SHADER_VISIBILITY_ALL;
  params[0].DescriptorTable.pDescriptorRanges = ranges;
  params[0].DescriptorTable.NumDescriptorRanges = 1;
```
这样可把无绑定访问扩展到多种缓冲与纹理资源;甚至可把资源数组声明在单个头文件中并包含到需要访问资源的着色器。但 #h(0pt, weak: true);StructuredBuffer#h(0pt, weak: true); 或 ConstantBuffer 这类通常以用户定义结构体为模板参数的类型怎么办?

这些类型的排列实际上无穷多,无法在共享头文件中预定义。一种处理方式是保留一些额外描述符表范围供单个着色器程序使用:例如在根签名中用寄存器空间 100–107 定义八个额外描述符范围;需要访问自定义结构类型 #h(0pt, weak: true);StructuredBuffer#h(0pt, weak: true); 的着色器只需声明绑定到某个保留寄存器空间的数组:

```
    // Define an array of our custom buffer type assigned to
    // one of our reserved register spaces.
    StructuredBuffer <MyStruct> MyBufferArray[] : register(t0, space100);

    MyStruct AccessMyBuffer(uint descriptorIndex , uint bufferIndex)
    {
      StructuredBuffer <MyStruct> myBuffer = MyBufferArray[descriptorIndex];
      return myBuffer[bufferIndex];
    }
```
原先的描述符索引示例从常量缓冲取索引,这是 CPU 代码把索引传给着色器的直接方式,通过在绘制或分发前填充常量缓冲甚至可模拟传统绑定。但传递描述符索引并不限于常量缓冲——它们只是简单整数,几乎可放在任何地方。例如可用 #h(0pt, weak: true);StructuredBuffer#h(0pt, weak: true); 保存场景中所有已加载材质对应的描述符索引集合,着色器用材质索引取对应集合;也可把索引写入 UINT 格式渲染目标纹理!可以把这些索引视为资源句柄,甚至视为授予资源内容访问权的指针。编写使用描述符索引的着色器时,必须始终判断索引是否一致(uniform):一致是指某描述符在一次绘制、分发或命中\/未命中\/任意命中\/相交着色器调用中所有线程取值相同。原示例中索引来自常量缓冲,因此所有像素着色器线程使用

#note([编程中 uniform 指在特定 warp 或 wavefront 内取值相同。])
相同索引,视为一致。但若索引不是来自常量缓冲,而是作为插值从顶点着色器传入,则索引值可在像素着色器线程间变化,此时为不一致(nonuniform)。D3D12 允许不一致描述符索引,但需特殊处理:为确保结果正确,索引在用于数组索引前须传给 #h(0pt, weak: true);NonUniformResourceIndex#h(0pt, weak: true); 内建函数,通知驱动索引可能变化,驱动可能插入额外指令以在 SIMD 执行环境中正确处理。在多数现有 GPU 架构上,额外开销与架构相关线程组(warp\/wavefront)内的发散程度成正比,因此要审慎使用非一致索引。同时须注意省略 #h(0pt, weak: true);NonUniformResourceIndex#h(0pt, weak: true); 时结果未定义,可能在某架构上正确而在其他架构上出现图形瑕疵。除为着色器增加灵活性外,无绑定描述符索引还能简化渲染引擎的应用代码:按索引访问天然提供对堆中所有描述符的稀疏访问,无需让某着色器的描述符集合在堆中连续。维护连续描述符表常需复杂且昂贵的 CPU 管理,尤其在描述符需随数据变化更新时。常见例子是 CPU 更新缓冲(旧版 D3D 中称动态缓冲):CPU 不能在 GPU 读取时写入,因此常用双缓冲或环形缓冲避免并发访问同一内存;但"切换"到新内部缓冲需同时切换描述符(若不用根描述符),导致现有描述符表失效,通常需对整个表做版本化,

或耗费 CPU 周期更新引用该缓冲的所有表。无绑定技术下不再担心连续表:某缓冲内容变化时只需更新堆中的一个描述符。仍需注意不要更新正被 GPU 命令引用的描述符堆,但可在全局层通过轮换 N 个全局描述符堆(N 为渲染器允许的最大在途帧数)解决;只要缓冲各版本的描述符始终位于全局堆中相同偏移,着色器就能用同一持久描述符索引继续访问。实际应用见 GitHub 上 DXRPathTracer \[9\] 中 #h(0pt, weak: true);StructuredBuffer#h(0pt, weak: true);::Map() 的实现。

#heading(level: 2)[17.4　DXR 中的无绑定资源]
无绑定技术在通用场景很有用,但与光线追踪结合时优势才真正显现:全局访问所有纹理与缓冲非常适合追踪可能与整个场景任意几何相交的射线,也是使用 DXR 1.1 内联追踪的事实地要求。本节以简单路径追踪器为例,用无绑定技术访问几何缓冲与逐材质纹理;完整源码与 Visual Studio 工程见 GitHub \[7\]。路径追踪器流程:每帧调用 DispatchRays 为屏幕每像素启动一线程;每线程向场景追踪一条相机射线;最近命中着色器中从几何缓冲和材质纹理确定表面属性;命中着色器计算太阳与局部光源的直接光照,投射阴影射线确定可见性;命中着色器递归追踪另一条射线收集其他表面的间接光照。

#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [未命中着色器采样程序化天空模型;使用 alpha 测试的材质运行任意命中着色器采样不透明度纹理;原始光线生成线程完成后,渐进更新浮点累积纹理中的辐射度。由于用无绑定技术访问资源,可完全省去局部根签名,整个 DispatchRays 调用只用单个全局根签名,含:覆盖整个着色器可见描述符堆的 SRV 描述符表(各资源类型范围重叠);场景加速结构的根 SRV 描述符;包含累积纹理描述符的 UAV 描述符表(脚注 2:支持 D3D12\_RESOURCE\_BINDING\_TIER\_3 的设备也可用无绑定 UAV);含 CPU 在 DispatchRays 前填好的全局常量的根 CBV;另一个含运行时 UI 应用设置常量的根 CBV。因无需局部根签名,可完全跳过向状态对象添加 D3D12\_LOCAL\_ROOT\_SIGNATURE 子对象及把局部根签名与导出关联的 D3D12\_SUBOBJECT\_TO\_EXPORTS\_ASSOCIATION 子对象;每条着色器记录只需含着色器标识符,没有局部根签名参数。路径与几何相交时需计算光照响应,因此要在交点正确重建表面属性。法线与 UV 等由逐顶点属性导出的属性,],
  )
]
#note([目前所有支持 DXR 的 GPU 均如此;但本章路径追踪器只对 SRV 使用无绑定技术。])
命中着色器需访问顶点与索引缓冲以找出相关三个三角形顶点并插值。为此创建 #h(0pt, weak: true);StructuredBuffer#h(0pt, weak: true);,元素定义如下:

```
    struct GeometryInfo
    {
       uint VertexOffset; // Can alternatively be descriptor indices
                      // to unique vertex/index buffer SRVs
       uint IndexOffset;
       uint MaterialIndex; // Assumes a single global buffer, could also
                      // have a descriptor index for the buffer
                      // and then another index into that buffer
       uint PadTo16Bytes; // For performance reasons, not required
    };
```
缓冲为构建加速结构时提供的每个 #h(0pt, weak: true);D3D12\_RAYTRACING\_GEOMETRY\_DESC#h(0pt, weak: true); 创建一个元素。

```
    struct Material
    {
       uint Albedo;
       uint Normal;
       uint Roughness;
       uint Metallic;
       uint Opacity;
       uint Emissive;
    };
```
此结构中每个 uint 是全局描述符堆中某描述符的索引,使命中着色器可访问这些……

索引是 CBV 描述符的索引,其布局由各命中着色器解释;也可是一组异构……

```
  const uint geoInfoBufferIndex = GlobalCB.GeoInfoBufferIndex;
  StructuredBuffer <GeometryInfo > geoInfoBuffer;
  geoInfoBuffer = GeometryInfoBuffers[geoInfoBufferIndex];
  const GeometryInfo geoInfo = geoInfoBuffer[GeometryIndex()];
```
取得被命中网格的相关数据后,可插值重建表面属性:

```
  MeshVertex GetHitSurface(
     in HitAttributes attr, in GeometryInfo geoInfo)
  {
     float3 barycentrics;
     barycentrics.x = 1 - attr.barycentrics.x - attr.barycentrics.y;
     barycentrics.y = attr.barycentrics.x;
     barycentrics.z = attr.barycentrics.y;
```
```
       StructuredBuffer <MeshVertex> vertexBuffer;
       vertexBuffer = VertexBuffers[GlobalCB.VertexBufferIndex];
       Buffer<uint> indexBuffer;
       indexBuffer = BufferUintTable[GlobalCB.IndexBufferIndex];

       const uint primId = PrimitiveIndex();
       const uint id0 = indexBuffer[primId * 3 + geoInfo.IndexOffset + 0];
       const uint id1 = indexBuffer[primId * 3 + geoInfo.IndexOffset + 1];
       const uint id2 = indexBuffer[primId * 3 + geoInfo.IndexOffset + 2];

       const MeshVertex vtx0 = vertexBuffer[id0 + geoInfo.VertexOffset];
       const MeshVertex vtx1 = vertexBuffer[id1 + geoInfo.VertexOffset];
       const MeshVertex vtx2 = vertexBuffer[id2 + geoInfo.VertexOffset];

       return BarycentricLerp(vertex0, vertex1, vertex2, barycentrics);
    }
```
对于由纹理定义的表面属性,必须取得对应材质定义并采样标准纹理:

```
    StructuredBuffer <Material> materialBuffer;
    materialBuffer = MaterialBuffers[GlobalCB.MaterialBufferIndex];
    const Material material = materialBuffer[geoInfo.MaterialIndex];

    Texture2D albedoMap = Tex2DTable[material.Albedo];
    Texture2D normalMap = Tex2DTable[material.Normal];
    Texture2D roughnessMap = Tex2DTable[material.Roughness];
    Texture2D metallicMap = Tex2DTable[material.Metallic];
    Texture2D emissiveMap = Tex2DTable[material.Emissive];

    // Sample textures and compute final surface attributes.
```
注意这里仅用一个命中着色器、无需任何局部根签名,就能采样任意纹理集合……

#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [对局部光源采样直接光照并为每个光源投射阴影射线;；选择采样漫反射或镜面 BRDF:漫反射在表面法线周围半球按余弦权重随机采样,镜面从可见微面法线分布中随机采样并据此反射;；递归求值采样方向的入射辐射度;；达到最大路径长度时终止,或用俄罗斯轮盘赌终止低吞吐射线。未命中着色器只需采样程序化天空模型以提供场景辐射度:采样缓存了每个世界方向辐射度的立方体贴图,其描述符索引通过全局常量缓冲传入着色器。例外是从相机直接发射的主射线:此时还要采样程序化太阳的发射辐射度使太阳在渲染图中可见;表面发射的次级射线跳过此步,因为直接光照已对太阳做重要性采样。],
  )
]
```
  [shader("miss")]
  void MissShader(inout PrimaryPayload payload)
  {
     const float3 rayDir = WorldRayDirection();

     TextureCube skyTexture = TexCubeTable[RayTraceCB.SkyTextureIdx];
     float3 radiance = 0.0f;
     if(AppSettings.EnableSky)
        radiance = skyTexture.SampleLevel(SkySampler , rayDir, 0).xyz;

     if(payload.PathLength == 1)
     {
        float cosSunAngle = dot(rayDir, RayTraceCB.SunDirectionWS);
        if(cosSunAngle >= RayTraceCB.CosSunAngularRadius)
           radiance = RayTraceCB.SunRenderColor;
     }

     payload.Radiance = radiance;
  }
```
为支持使用 alpha 测试的植被,提供任意命中着色器采样不透明度贴图,若射线相交应丢弃则忽略。不透明度贴图按与命中着色器相同的方式从材质数据取得:

```
    [shader("anyhit")]
    void AnyHitShader(inout PrimaryPayload payload, in HitAttributes attr)
    {
       const uint geoInfoBufferIndex = GlobalCB.GeoInfoBufferIndex;
       StructuredBuffer <GeometryInfo > geoInfoBuffer;
       geoInfoBuffer = GeometryInfoBuffers[geoInfoBufferIndex];

       const GeometryInfo geoInfo = geoInfoBuffer[GeometryIndex()];
       const MeshVertex hitSurface = GetHitSurface(attr, geoInfo);

       StructuredBuffer <Material> materialBuffer;
       materialBuffer = MaterialBuffers[GlobalCB.MaterialBufferIndex];
       const Material material = materialBuffer[geoInfo.MaterialIndex];

       // Standard alpha testing
       Texture2D opacityMap = Tex2DTable[material.Opacity];
       if(opacityMap.SampleLevel(MeshSampler , hitSurface.UV, 0).x < 0.35f)
          IgnoreHit();
    }
```
#heading(level: 2)[17.5　使用无绑定技术的实际影响]
如上所示,在 D3D12 渲染器中使用无绑定技术有很多切实益处,无论渲染器是否用 DXR 做光线追踪还是坚持传统光栅化。但广泛采用前也应注意若干缺点与实际影响。

#heading(level: 3)[17.5.1　最低硬件要求]
使用无绑定技术前,先了解其最低硬件要求。截至本章写作时,所有支持 DXR 的硬件都支持 #h(0pt, weak: true);D3D12\_RESOURCE\_BINDING\_TIER\_3#h(0pt, weak: true);,可对所有着色器可访问资源类型使用无绑定技术,因此 DXR 下无需担心底层硬件或驱动不支持对无界 SRV、UAV 或采样器表动态索引。但若编写支持旧显卡的通用 D3D12 引擎,需考虑旧硬件支持的功能。

D3D12 暴露的描述符堆与表抽象暗示它们只运行在能从内存读描述符的硬件上(故着色器可使用任意描述符),但 API 实际上也通过合规驱动支持旧 D3D11 时代硬件。这类硬件属 Tier 1 资源绑定,设备在 #h(0pt, weak: true);D3D12\_FEATURE\_DATA\_D3D12\_OPTIONS#h(0pt, weak: true); 的 #h(0pt, weak: true);ResourceBindingTier#h(0pt, weak: true); 中报告 #h(0pt, weak: true);D3D12\_RESOURCE\_BINDING\_TIER\_1#h(0pt, weak: true);。Tier 1 设备把绑定的 SRV 描述符表大小限制为 D3D11 支持的最大 SRV 数(128),远少于多数引擎同时加载的纹理\/缓冲数;因此除某些特殊情况外,Tier 1 通常视为无法使用无绑定技术。截至本章写作时,基于 NVIDIA Fermi(GTX 400\/500)、Intel Gen 7.5(Haswell)与 Gen 8(Broadwell)的 GPU 报告 Tier 1 \[10\]。Tier 2 硬件在访问 SRV 描述符方面基本无限制:SRV 表可跨满堆大小(100 万),足以包含典型引擎中所有着色器可读资源,故视为 SRV 无绑定可用;Tier 2 还可绑定整个采样器描述符堆(上限 2048),典型场景下采样器无绑定也够用。但仍有局限:CBV 描述符表最大 14,UAV 描述符表最大 64,且要求所有绑定的 CBV\/UAV 表含有效已初始化描述符。截至本章写作时,仅 NVIDIA Kepler(GTX 600\/700)报告 Tier 2。4 最新硬件报告 Tier 3,移除同时绑定的 UAV 与 CBV 数量限制,允许 CBV\/UAV 表绑定整个堆,也不再要求表中仅含有效初始化描述符。限制移除后,Tier 3 可对所有着色器可访问资源(SRV、UAV、CBV 与采样器状态)无绑定,

#note([最早 D3D12 驱动中的资源绑定问题,后续驱动已完整支持 Tier 3。])
提供最大自由度与灵活性。截至本章写作时,NVIDIA Maxwell(GTX 900)、Pascal(GTX 1000)、Volta(Titan V)、Turing(RTX 2000\/GTX 1600)、Ampere(RTX 3000)以及 Intel Gen 9(Skylake)、Gen 9.5(Kaby Lake)、Gen 11(Ice Lake)、Gen 12(Tiger Lake)均报告 Tier 3;所有支持 D3D12 的 AMD 硬件(包括 GCN 1–5 与较新 RDNA GPU)也报告 Tier 3。

#heading(level: 3)[17.5.2　校验与调试工具]
D3D12 含可选调试校验层,在开发中极有价值:启用后可报告 API 使用错误、着色器使用无效描述符、资源转换屏障错误或缺失等问题。但无绑定应用难以做这类校验:传统绑定中所有所需描述符在连续描述符表里,校验层可跟踪 CPU 侧 API 调用确定一次绘制或分发将访问的描述符集合,检查其是否指向有效资源及是否已转换到正确状态;无绑定应用一次绘制\/分发访问的描述符集合不再能从 CPU 侧 API 调用看出,只能跟随 GPU 精确执行流计算最终用于访问描述符的索引。为此 D3D12 有特殊的基于 GPU 的校验层(GBV),调用 ID3D12Debug1::#h(0pt, weak: true);SetEnableGPUBasedValidation#h(0pt, weak: true);() 启用后,校验层会修补已编译的着色器二进制,插入把所访问描述符记录到隐藏缓冲的指令,之后再检查该缓冲内容校验描述符内容与资源状态。这使 GBV 成为无绑定渲染器开发的实际必需。但着色器修补会显著增加管线状态对象(PSO)创建时间,修补后的着色器也带来额外

GPU 性能开销,因此一般建议仅必要时使用。RenderDoc、PIX、NVIDIA Nsight Graphics 等 GPU 调试工具在解决开发期 bug 时也极有价值,但同样面临无绑定应用问题:无法仅靠拦截 CPU 侧 API 调用确定访问的描述符\/资源集合;没有该信息,工具可能报告通过全局描述符表绑定的所有资源,对无绑定应用而言很可能是整个描述符堆。幸运的是,PIX 有解决方案:分析捕获时用类似 GBV 的技术确定一次绘制或分发的访问描述符集合,从而在 State 视图中恰当显示这些资源,提供类似传统绑定的调试体验。但要注意,当绘制或分发内描述符索引不一致时,访问资源集合可能非常庞大。

#heading(level: 3)[17.5.3　崩溃与未定义行为]
无绑定技术提供极大自由度与灵活性,也带来 nuevos 类别的 bug 可能。传统绑定中访问无效描述符也可能,但描述符表在 CPU 填充,通常更易避免;无绑定把整个描述符堆暴露给着色器,bug 导致访问无效描述符的机会更多。这些描述符索引很像 CPU 上 C\/C++ 指针:灵活但容易访问无效对象。着色器访问无效描述符时结果未定义:可能读到垃圾资源数据造成图形瑕疵,也可能触发致命错误使 D3D12 设备进入移除状态。由于行为不可预测,建议尽可能利用 D3D 校验层与引擎内校验。类似 NULL 指针,可保留已知值如 uint32\_t(-1) 作为"无效"描述符索引,用于初始化含索引的结构,并编写调试代码在数据传给 GPU 前断言索引有效。

还可在 GPU 侧着色器代码中访问前校验索引,但把校验结果报告给程序员更复杂。为帮助调试设备移除,建议在渲染器内实现 GPU 崩溃检测与报告系统,理想情况下能告知崩溃或挂起时 GPU 正在执行哪条命令,并可能提供设备移除的具体原因。D3D12 内置 Device Removed Extended Data(DRED)\[3\] 可协助收集此信息:启用后 DRED 自动向命令列表插入"面包屑",崩溃后回读可确定 GPU 实际完成了哪些命令;其底层机制也可由应用手动触发以自建 GPU 进度跟踪。NVIDIA 另提供专有 Aftermath 库 \[4\],在 NVIDIA GPU 上可提供更多细节,尤其当着色器带调试信息编译时,可给出设备移除时正在执行的着色器源码级信息。

#heading(level: 2)[17.6　即将到来的 D3D12 特性]
17.3 节实现 D3D12 无绑定资源时,我们描述了添加重叠描述符范围和无界 HLSL 资源类型数组的具体步骤,使着色器可全局访问所有资源。该过程相当笨拙且受限,增加不少样板代码,且难以扩展到 #h(0pt, weak: true);StructuredBuffer#h(0pt, weak: true); 与 ConstantBuffer 模板类型的有效无限排列。现有设置可用,但人们当然希望未来能简化无绑定资源实现。幸运的是,微软在 Shader Model 6.6 \[8\] 中发布了一组 HLSL 扩展,新特性通过新对象 #h(0pt, weak: true);ResourceDescriptorHeap#h(0pt, weak: true); 与 #h(0pt, weak: true);SamplerDescriptorHeap#h(0pt, weak: true); 提供了访问已绑定描述符堆内描述符的极大简化语法:

```
    StructuredBuffer <Material> materialBuffer;
    materialBuffer = ResourceDescriptorHeap[GlobalCB.MaterialBufferIndex];
    const Material material = materialBuffer[geoInfo.MaterialIndex];
```
```

  Texture2D albedoMap = ResourceDescriptorHeap[material.Albedo];
  Texture2D normalMap = ResourceDescriptorHeap[material.Normal];
  Texture2D roughnessMap = ResourceDescriptorHeap[material.Roughness];
  Texture2D metallicMap = ResourceDescriptorHeap[material.Metallic];
  Texture2D emissiveMap = ResourceDescriptorHeap[material.Emissive];

  SamplerState matSampler = SamplerDescriptorHeap[material.SamplerIdx];
```
新语法完全消除了声明 HLSL 资源类型无界数组的需要,也无需在根签名中添加描述符表范围与根参数;唯一要求是根签名使用最新 D3D12 头文件中的新标志 #h(0pt, weak: true);D3D12\_ROOT\_SIGNATURE\_FLAG\_CBV\_SRV\_UAV\_HEAP\_DIRECTLY\_INDEXED#h(0pt, weak: true); 创建。这些新功能大大减少早期着色器模型下使用无绑定技术的样板与摩擦。预计新着色器模型广泛可用后,新语法将成为主导方法,旧语法最终会被弃用。不过我们认为这并未根本改变无绑定技术的总体利弊,采用前仍应考虑本章前面讨论的权衡。

#heading(level: 2)[17.7　结论]
本章展示了如何在 DirectX Raytracing 语境下使用无绑定技术,并讨论其各种益处与实际影响。希望选择无绑定的理由很明确,尤其对未来使用 DXR 1.1 内联追踪的渲染技术。无绑定技术将长期存在,很可能成为未来 API 与图形硬件的核心特性。当前开发中,程序员可自由选择在整个渲染器中全面采用,或仅在特定场景选择性使用。完整示例见 GitHub 上的 DXRPathTracer 仓库 \[9\]:它是一个充分利用无绑定技术访问只读资源的简单 DXR 路径追踪器,应用与着色器源码齐全,工程在安装 Visual Studio 2019 的支持 DXR 的 Windows 10 PC 上易于编译运行。

#heading(level: 2)[参考文献]
#refentry("[1]", [Barrett, S. Sparse Virtual Textures. https:\/\/silverspaceship.com\/src\/svt\/, 2008. Accessed September 6, 2020.])
#refentry("[2]", [Bolz, J. OpenGL bindless extensions. https:\/\/developer.download.nvidia.com\/opengl\/tutorials\/bindless\_graphics.pdf, 2009. Accessed May 16, 2020.])
#refentry("[3]", [Kristiansen, B. New in D3D12—DRED helps developers diagnose GPU faults. https:\/\/devblogs.microsoft.com\/directx\/dred\/, January 24, 2019. Accessed August 23, 2020.])
#refentry("[4]", [NVIDIA. NVIDIA Nsight Aftermath SDK. https:\/\/developer.nvidia.com\/nsight-aftermath, 2020. Accessed February 2, 2021.])
#refentry("[5]", [NVIDIA. Unreal engine sun temple scene. https:\/\/developer.nvidia.com\/ue4-sun-temple. Accessed June 10, 2021.])
#refentry("[6]", [Pettineo, M. Bindless texturing for deferred rendering and decals. https: \/\/therealmjp.github.io\/posts\/bindless-texturing-for-deferred-rendering-and-decals\/, March 25, 2016. Accessed May 16, 2020.])
#refentry("[7]", [Pettineo, M. DXR Path Tracer. https:\/\/github.com\/TheRealMJP\/DXRPathTracer, 2018. Accessed May 2, 2020.])
#refentry("[8]", [Roth, G. Announcing HLSL Shader Model 6.6. https:\/\/devblogs.microsoft.com\/directx\/hlsl-shader-model-6-6\/, April 20, 2021. Accessed April 24, 2021.])
#refentry("[9]", [TheRealMJP. DXRPathTracer. https:\/\/github.com\/TheRealMJP\/DXRPathTracer. Accessed June 10, 2021.])
#refentry("[10]", [Wikipedia. Feature levels in Direct3D. https:\/\/en.wikipedia.org\/wiki\/Feature\_levels\_in\_Direct3D, 2015. Accessed August 5, 2020.])
#refentry("[11]", [Wyman, C. and Marrs, A. Introduction to DirectX Raytracing. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 21–47. Apress, 2019.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
