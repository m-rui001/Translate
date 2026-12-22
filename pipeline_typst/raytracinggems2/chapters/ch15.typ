// 第 15 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(15, [揭开着色器绑定表的面纱])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Will Usher Intel Corporation
]
#heading(level: 2)[摘要]
当射线命中场景中的几何时,光线追踪硬件需要确定调用哪个着色器来做相交测试或着色计算,着色器绑定表(SBT)提供这一信息。SBT 是把场景中每个几何与一组着色器函数句柄及其参数关联起来的查找表,每组句柄与参数称为着色器记录。几何被射线命中时,主机侧与设备侧指定的参数共同决定调用哪条记录。DirectX Raytracing、Vulkan KHR Ray Tracing 与 OptiX 三个 GPU 光线追踪 API 都用 SBT 在追踪射线时运行用户代码。这些 API 对 SBT 的设置与索引方式提供极大灵活性,但正因如此,SBT 成为新用户最棘手的部分:错误的 SBT 访问常导致崩溃或难查的 bug,而 API 间细微命名差异也让知识迁移困难。本章比较各 API 的 SBT 异同,以建立统一编程模型理解,并讨论若干常见场景配置与示例。

#heading(level: 2)[15.1　着色器绑定表]
着色器绑定表(SBT)包含追踪场景时可能调用的全部着色器,以及调用时传入的内嵌参数。每组着色器函数句柄与内嵌参数称为着色器记录。SBT 中可存三类记录:光线

#fig([图 15-1], [光线追踪管线示意。(a) 光线生成着色器计算], image("../figures/ch15_fig01.png", width: 11.98cm))
```
并通过调用 TraceRay 追踪射线；遍历期间射线与图元测试，
```
#note([加速结构叶节点;(b) 使用自定义图元时调用相交着色器计算交;(c) 启用任意命中且找到交时调用;(d) 遍历完成后若找到交且启用最近命中则调用;(e) 未找到交时调用未命中着色器。])
```
着色器可随后把控制权返回 TraceRay 调用者或递归追踪。
```
生成记录、命中组记录与未命中记录。每条光线生成记录提供光线生成着色器句柄,它是光线追踪器入口,通常负责生成并追踪射线。命中组记录提供几何被射线命中时调用的着色器函数,可含相交、任意命中、最近命中三个句柄,在遍历的不同阶段调用。未命中记录提供射线未命中任何几何时调用的着色器。光线追踪器可有多条射线类型(如主射线与阴影射线),通常为每种类型提供不同命中组与未命中记录;例如相交着色器对主射线须求最近交,对阴影射线只要确定是否有交即可,可能更快。图 15-1 示出各着色器在管线中被调用的位置。

#heading(level: 3)[15.1.1　光线生成记录]
光线生成记录由单个光线生成着色器句柄及其内嵌参数组成。光线生成着色器是渲染器入口,通常生成并向场景追踪射线(图 15-1a)。各 API 也提供着色器访问全局参数的方式:全局或频繁更新的参数可通过全局参数传递,其他静态数据可直接放在光线生成记录参数中。虽可向 SBT 写多条光线生成记录,但任一单次启动只能调用一条。

#heading(level: 3)[15.1.2　命中组记录]
命中组记录可指定三个着色器函数句柄及内嵌参数,内嵌参数由三个着色器共享:；相交:使用自定义几何时必需,负责计算射线与自定义图元的交;当射线与自定义几何包围盒相交时调用,测试其是否与几何相交(图 15-1b);内置图元类型无需相交着色器。；任意命中:找到相交时调用,用于过滤不需要的相交(图 15-1c),例如 alpha 镂空纹理中丢弃与镂空区域的相交。；最近命中:遍历结束并找到交点时调用(图 15-1d),通常对几何着色或把表面属性返回调用者,并可追踪额外射线。三个着色器都是可选的,可指定或留空,取决于命中组关联的几何及追踪对应射线类型时的射线标志。特定几何调用哪个命中组

取决于创建几何和追踪射线时指定的多个参数,见 15.2.1 节。

#heading(level: 3)[15.1.3　未命中记录]
未命中记录由单个未命中着色器句柄及内嵌参数组成,射线未命中对象时调用(图 15-1e)。每种射线类型通常提供一条未命中记录:主射线可返回背景色,阴影射线可标记为未遮挡。不过追踪时可分别指定未命中记录类型与命中组射线类型以增加灵活性,例如用于阴影射线优化(见 15.4.3 节)。

#heading(level: 2)[15.2　着色器记录索引计算]
设置 SBT 与场景几何的主要难点在于理解二者的耦合:几何被射线命中时调用哪条记录?调用哪条记录由实例参数、TraceRay 调用参数以及该几何在 BLAS 中的顺序决定,这些参数在场景建立与管线执行的不同阶段分别在主机和设备上设置,较难看清交互。

#heading(level: 3)[15.2.1　命中组记录]
被渲染场景可含多个实例,每个引用一个 BLAS;每个 BLAS 含一个或多个几何的数组,每个几何由内置三角形、其他内置图元或用于自定义图元的 AABB 组成。几何在 BLAS 几何数组中的索引是几何 ID(GID),可用于在 SBT 命中组记录数组中偏移。每个实例可指定命中组数组中的起始偏移 Ioffset,指明其 BLAS 各几何的命中组记录子数组起点。TraceRay 还可指定影响索引的参数:射线的额外 SBT 偏移 Roffset(通常称为射线类型)以及各几何命中组记录间的 SBT 步长 Rstride(通常称为射线类型数)。注意《光线追踪精粹》的 DXR 章 \[12\] 使用略有

#fig([图 15-2], [简单单射线类型光线追踪器中各几何调用的命中组记录(Roffset=0、Rstride=1)。场景几何按被命中时调用的记录着色。兔子使用第一条], image("../figures/ch15_fig02.png", width: 11.98cm))
#note([命中组记录(Ioffset=0);茶壶与 Lucy 实例 Ioffset=1,使用兔子之后的记录;茶壶与 Lucy 几何各有记录,按 GID 访问。])
不同的命名:Roffset 称 Iray,Rstride 称 Gmult。这里改名以强调它们在调用 TraceRay 时指定。命中组记录索引为 HGindex = Ioffset + Roffset + Rstride × GID (15.1),HG = addByteOffset(&HG\[0\], HGstride × HGindex) (15.2),其中 &HG\[0\] 是命中组记录数组起始地址,HGstride 是记录间字节步长。注意 Ioffset 不与 Rstride 相乘;使用多种射线类型(Rstride\>1)时,计算各实例 Ioffset 通常需计入该因子。图 15-2 展示单射线类型小场景中各几何关联的命中组。

#heading(level: 3)[15.2.2　未命中记录]
未命中记录索引更简单:TraceRay 接收未命中记录表索引 Rmiss。虽然许多追踪器为每种射线类型用不同记录,使 Roffset=Rmiss,但并非必须,两参数独立指定。位置计算:Mindex=Rmiss (15.3),M=addByteOffset(&M\[0\], Mstride × Mindex) (15.4),其中 &M\[0\] 为未命中记录表起始地址,Mstride 为字节步长。

#heading(level: 2)[15.3　API 具体细节]
有了统一术语讨论 SBT 及影响其索引的参数后,我们看各 GPU 光线追踪 API 如何指定这些参数。除术语外,最大差异在于内嵌参数如何传入 SBT 及可嵌入哪些类型。GID 在各 API 中设置方式相同,即几何在 BLAS 数组中的索引。

#heading(level: 3)[15.3.1　DIRECTX RAYTRACING]
本章只聚焦 SBT 与索引相关 API 方面;DXR 更多信息见《光线追踪精粹》DXR 章 \[12\]、SIGGRAPH DXR 课程 \[11\]、MSDN DXR 文档 \[4\]、DXR HLSL 文档 \[5\] 与 DXR 规范 \[6\]。

#heading(level: 2)[内嵌着色器记录参数]
DXR 支持在 SBT 中嵌入指向 GPU 对象(缓冲、纹理)的 8 字节句柄,或成对的 4 字节常量;单个 4 字节常量必须填充到 8 字节,多个 4 字节常量应配对以避免多余填充。内嵌参数到 HLSL 着色器寄存器的映射由局部根签名指定。

#heading(level: 2)[实例参数]
DXR 实例由以下结构指定。

```
    typedef struct D3D12_RAYTRACING_INSTANCE_DESC {
       FLOAT Transform[3][4];
       UINT InstanceID : 24;
       UINT InstanceMask : 8;
       UINT InstanceContributionToHitGroupIndex : 24;
       UINT Flags : 8;
       D3D12_GPU_VIRTUAL_ADDRESS AccelerationStructure;
    } D3D12_RAYTRACING_INSTANCE_DESC;
```
影响 SBT 索引的参数:；#h(0pt, weak: true);InstanceContributionToHitGroupIndex#h(0pt, weak: true);:实例的 SBT 偏移 Ioffset。；InstanceMask:不决定调用哪条命中组,但可通过屏蔽跳过整个实例的遍历。

#heading(level: 2)[TRACE RAY 参数]
HLSL TraceRay 可在光线生成、最近命中与未命中着色器中调用。它接收加速结构、遍历配置的射线标志、实例掩码、影响 SBT 索引的参数、射线以及由最近命中\/任意命中\/未命中着色器更新的载荷。

```
    Template<payload_t>
    void TraceRay(RaytracingAccelerationStructure AccelerationStructure ,
              uint RayFlags,
              uint InstanceInclusionMask ,
              uint RayContributionToHitGroupIndex ,
              uint MultiplierForGeometryContributionToHitGroupIndex ,
              uint MissShaderIndex ,
              RayDesc Ray,
              inout payload_t Payload);
```
影响索引的参数:；#h(0pt, weak: true);InstanceInclusionMask#h(0pt, weak: true);:掩码与各实例 InstanceMask 按位与,非零才遍历该实例。；#h(0pt, weak: true);RayContributionToHitGroupIndex#h(0pt, weak: true);:射线的 SBT 偏移 Roffset。

#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [MultiplierForGeometryContributionToHitGroupIndex:射线的 SBT 步长 Rstride。；MissShaderIndex:未命中着色器记录索引 Rmiss。],
  )
]
#heading(level: 3)[15.3.2　VULKAN KHR 光线追踪]
更多文档见第 16 章、扩展规范 \[2, 3\] 与 #h(0pt, weak: true);GLSL\_EXT\_Ray\_Tracing#h(0pt, weak: true); 扩展 \[1\]。

#heading(level: 2)[着色器记录与参数]
Vulkan 把内嵌参数当作缓冲块,支持普通存储缓冲可传的多数类型(运行时大小数组除外)。着色器中通过 shaderRecordEXT 布局的缓冲类型访问内嵌参数。Vulkan 也可借 #h(0pt, weak: true);GLSL\_EXT\_buffer\_reference2#h(0pt, weak: true); 通过 SBT 传缓冲句柄:用 #h(0pt, weak: true);vkGetBufferDeviceAddress#h(0pt, weak: true); 取地址并作为 8 字节常量写入 SBT。下面最近命中着色器演示直接把几何索引与顶点缓冲引用写入 SBT,并用 #h(0pt, weak: true);GLSL\_EXT\_scalar\_block\_layout#h(0pt, weak: true); 允许缓冲中采用类 C 布局。

```
  layout(buffer_reference , buffer_reference_align=8, scalar)
  buffer VertexBuffer {
     vec3 v[];
  };

  layout(buffer_reference , buffer_reference_align=8, scalar)
  buffer IndexBuffer {
     uvec3 i[];
  };

  layout(shaderRecordEXT , std430) buffer SBT {
     VertexBuffer vertices;
     IndexBuffer indices;
  };

  void main() {
     const uvec3 idx = indices.i[gl_PrimitiveID];
     const vec3 va = vertices.v[idx.x];
     const vec3 vb = vertices.v[idx.y];
     const vec3 vc = vertices.v[idx.z];
     // ...
  }
```
#heading(level: 2)[实例参数]
Vulkan 实例结构与 DXR 内存布局一致:

```
    struct VkAccelerationStructureInstanceKHR {
       VkTransformMatrixKHR transform;
       uint32_t instanceCustomIndex : 24;
       uint32_t mask : 8;
       uint32_t instanceShaderBindingTableRecordOffset : 24;
       VkGeometryInstanceFlagsKHR flags : 8;
       uint64_t accelerationStructureReference;
    };
```
影响索引的参数:；#h(0pt, weak: true);instanceShaderBindingTableRecordOffset#h(0pt, weak: true);:SBT 偏移 Ioffset。；mask:不决定调用哪条命中组,但可屏蔽跳过实例。

#heading(level: 2)[TRACE RAY 参数]
#h(0pt, weak: true);GLSL\_EXT\_ray\_tracing#h(0pt, weak: true); 的 traceRayEXT 可在光线生成、最近命中与未命中着色器调用,接收加速结构、射线标志、实例掩码、SBT 索引参数、射线及待更新载荷的索引。

```
    void traceRayEXT(accelerationStructureEXT topLevel,
                 uint rayFlags,
                 uint cullMask,
                 uint sbtRecordOffset ,
                 uint sbtRecordStride ,
                 uint missIndex,
                 vec3 origin,
                 float Tmin,
                 vec3 direction,
                 float Tmax,
                int payload);
```
影响索引的参数:；cullMask:与各实例 mask 按位与,零则忽略实例。；sbtRecordOffset:射线的 SBT 偏移 Roffset。

#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [sbtRecordStride:SBT 步长 Rstride。；missIndex:未命中着色器索引 Rmiss。与 HLSL 不同,射线载荷是着色器输入\/输出变量,payload 的值选择所用变量。例如:],
  )
]
```
  struct RayPayload {
     vec3 hit_pos;
     vec3 normal;
  };
  layout(location = 0) rayPayloadEXT RayPayload payload;
```
#heading(level: 3)[15.3.3　OPTIX]
OptiX \[8\] 更多文档见 OptiX 7 编程指南 \[7\] 与 SIGGRAPH OptiX 7 课程 \[10\]。

#heading(level: 2)[着色器记录与参数]
OptiX 支持在 SBT 中嵌入任意结构体,可含 CUDA 设备指针(指向缓冲)或纹理句柄。调用 #h(0pt, weak: true);optixGetSbtDataPointer#h(0pt, weak: true); 可取得指向当前记录内嵌参数的指针,返回 SBT 中着色器句柄之后部分的 void\*。

#heading(level: 2)[实例参数]
OptiX 实例由 OptixInstance 结构指定:

```
  struct OptixInstance {
     float transform[12];
     unsigned int instanceId;
     unsigned int sbtOffset;
     unsigned int visibilityMask;
     unsigned int flags;
     OptixTraversableHandle traversableHandle;
     unsigned int pad[2];
  };
```
影响索引的参数:；sbtOffset:SBT 偏移 Ioffset。；visibilityMask:不决定调用哪条命中组,但可屏蔽跳过实例。

#heading(level: 2)[TRACE RAY 参数]
optixTrace 可在光线生成、最近命中与未命中着色器调用,接收加速结构、射线标志、实例掩码、SBT 索引参数、射线,以及最多 8 个通过寄存器按引用传递、可被命中\/未命中着色器修改的 4 字节无符号值。要传大于 32 字节(8×4)的结构体,可把指向调用着色器栈变量的指针拆成两个 32 位整数,在着色器中重组。

```
    void optixTrace(OptixTraversableHandle handle,
                float3 rayOrigin,
                float3 rayDirection ,
                float tmin,
                float tmax,
                float rayTime,
                OptixVisibilityMask visibilityMask ,
                unsigned int rayFlags,
                unsigned int SBToffset,
                unsigned int SBTstride,
                unsigned int missSBTIndex ,
                // Up to 8 4-byte values to be passed
                // through registers.
                // Unsigned int& p0-p7
    )
```
影响索引的参数:；visibilityMask:与各实例 visibilityMask 按位与,零则忽略实例。；SBToffset:射线的 SBT 偏移 Roffset。；SBTstride:步长 Rstride。；missSBTIndex:未命中着色器索引 Rmiss。

#heading(level: 2)[15.4　常见着色器绑定表配置]
统一术语与 API 映射后,下面以 API 无关方式讨论若干常见配置。示例中命中组记录在 SBT 中紧密排列;但

#fig([图 15-3], [含两种射线类型、两个实例的基础光线追踪器的命中组记录。其中一个实例的 BLAS 有两个几何。记录按场景中使用它的几何着色。射线以 Rstride=2 追踪,], image("../figures/ch15_fig03.png", width: 11.98cm))
实践中记录间可能需要填充,取决于 API 与内嵌参数。

#heading(level: 3)[15.4.1　基础光线追踪器]
示例用两种射线类型,每个几何每种类型有一个命中组(Rstride=2):第一类 Roffset=0 为主射线,第二类 Roffset=1 为阴影射线。主命中组的最近命中着色器通过载荷计算并返回表面法线与材质 ID;阴影命中组在载荷中标记遮挡。两组共用同一任意命中着色器,过滤 alpha 镂空纹理中透明部分的相交。每种射线类型都有未命中记录:主射线返回背景色,阴影射线标记未遮挡。命中组记录见图 15-3。此例每个实例有唯一 BLAS,因而有唯一几何集;记录按实例及 BLAS 内几何顺序写入,实例间不共享命中组,

#note([主射线以 Roffset=0 追踪,阴影射线以 Roffset=1 追踪。])
因此实例 i 的 SBT 偏移为 I\_i\_offset = I\_{i−1}\_offset + I\_{i−1}\_geom × Rstride (15.5),I\_0\_offset=0 (15.6),其中 I\_i\_geom 为实例 i 所用 BLAS 的几何数。

#heading(level: 3)[15.4.2　以相同命中组参数实例化 BLAS]
常见实例化用法是把同一网格(BLAS)以相同材质参数(内嵌着色器参数)放在场景多处;可让这些实例共享一条命中组记录,从而不增大 SBT。改为给每个唯一的实例化对象分配一个 SBT 偏移,同一对象的实例用相同 Ioffset。实例偏移分两步计算:先找出唯一实例化对象,构建唯一偏移列表 UI\_i\_offset = UI\_{i−1}\_offset + UI\_{i−1}\_geom × Rstride (15.7),UI\_0\_offset=0 (15.8)。每个唯一对象 i 的记录从其唯一偏移 UI\_i\_offset 开始写入,其各实例用该偏移共享记录。图 15-4 展示三个实例、两种射线类型的两只兔子共享同一偏移:I0offset=I1offset=UI0offset=0 (15.9);茶壶与 Lucy 的下一个唯一对象偏移为 I2offset=UI1offset=2。

#fig([图 15-4], [15.4.3 渲染不透明几何时去掉阴影命中组], image("../figures/ch15_fig04.png", width: 11.98cm))
#note([由使用它的场景几何着色;射线以 Rstride=2 追踪,主射线 Roffset=0,阴影射线 Roffset=1。])
只渲染不透明几何时,可用射线标志跳过阴影射线的任意命中与最近命中着色器:追踪阴影射线时假定被遮挡,用未命中着色器标记未遮挡;阴影命中组不再被调用,可从 SBT 省略。每个几何只有一个命中组后,Roffset、Rstride、Rmiss 将不同:主射线与阴影射线都以 Roffset=0、Rstride=1 追踪,而主射线 Rmiss=0、阴影射线 Rmiss=1,即阴影射线引用主射线命中组,但标志跳过最近命中\/任意命中。遍历阴影射线时只有未命中时调用未命中着色器;使用内置硬件加速图元时,被遮挡的阴影射线完全由硬件处理,遍历期间不运行着色器。图 15-5 展示该布局。对自定义几何同样可行(阴影射线会使用主命中组的相交着色器);但若能实现只检测是否有交的更快阴影测试,最好仍为阴影射线提供单独命中组。

#fig([图 15-5], [无阴影命中组的光线追踪器命中组记录。主射线与阴影射线均以 Roffset=0、Rstride=1 追踪,阴影射线标志跳过最近命中与任意命中;主射线 Rmiss=0,阴影射线则], image("../figures/ch15_fig05.png", width: 11.98cm))
#note([Rmiss=1;此配置中阴影射线假定被遮挡,由未命中着色器标记未遮挡。])
#heading(level: 3)[15.4.4　最小单或多命中组光线追踪器]
若场景所有几何使用相同命中组着色器,可只用一个共享命中组构成最小 SBT:要求所有几何用同一最近命中着色器,以及(若用)同一相交与任意命中着色器。参数不按几何嵌入记录,而存于全局可访问内存,用实例、几何、图元 ID 取回。所有实例 Ioffset=0;实例 ID 与 SBT 偏移分开指定,使每个实例仍可指定不同 ID 查找其几何数据。射线以 Rstride=0 追踪,抵消 BLAS 内 GID 的额外偏移。图 15-6 展示主\/阴影命中组分开时的布局;结合 15.4.3 节可只用一个命中组。因参数不嵌入 SBT,从全局内存取数据可能需更多带宽,但这简化了把光线追踪管线接入已把几何存于全局缓冲的无绑定光栅化器的过程。

#fig([图 15-6], [所有几何共用主\/阴影命中组的光线追踪器记录。所有射线以 Rstride=0 追踪,抵消 GID 偏移;阴影射线仍以 Roffset=1 追踪以], image("../figures/ch15_fig06.png", width: 11.98cm))
#note([访问阴影命中组;所有对象参数存全局可访问缓冲,用实例、几何、图元 ID 索引。])

#heading(level: 3)[15.4.5　动态更新 SBT]
以上示例聚焦静态场景(程序开始时填充并上传一次 SBT)。但实时应用或动态场景中,每次场景变化都重分配、填充、上传整个 SBT 会耗费不必要带宽并影响性能,在场景频繁变化的游戏中尤甚。SBT 本身只是 GPU 上用作几何命中组记录查找表的缓冲,记录不必紧密排列也不必填满缓冲。可实现线性分配器,在实例进出场景时为其记录分配内存:分配大缓冲并在其中子分配,进入场景的实例请求 I\_i\_geom × Rstride 条记录

#fig([图 15-7], [可用线性分配器管理 SBT 记录以处理动态场景,无需每次变化都重分配和重填整个 SBT。示例以两种射线类型展示用该方法更新], image("../figures/ch15_fig07.png", width: 11.98cm))
#note([SBT 随对象进出更新:(a) 第 0 帧只有兔子和猴子,部分填充记录缓冲;(b) 第 1 帧茶壶与 Lucy 进入,占用末尾四条;(c) 第 2 帧猴子离开,留下未用内存。])
分配起点即实例偏移 I\_i\_offset。每条记录仍需相同步长 HGstride,场景中可能用到的每个着色器都必须在管线创建时包含。图 15-7 展示动态场景三帧内对象进出时的更新。

#heading(level: 2)[15.5　小结]
本章给出跨 GPU 光线追踪 API 的统一 SBT 模型,并以一致方式介绍给新开发者;结合示例帮助理解 SBT 编程模型,也通过统一术语与 API 映射帮助熟悉某些 API 的开发者迁移知识。对新手,建议从 15.4.1 节基础示例开始,在自己的渲染器中实现以获取实践经验。本章未深入内存对齐、步长、记录间填充等 API 细节,网站上的交互式 SBT 构建工具 \[9\] 可用于探索:可创建 SBT、向记录添加参数、设置场景并虚拟追踪射线,观察各几何调用哪些记录。

#heading(level: 2)[参考文献]
#refentry("[1]", [Khronos. GLSL ray tracing extension specification. https:\/\/github.com\/KhronosGroup\/ GLSL\/blob\/master\/extensions\/ext\/GLSL\_EXT\_ray\_tracing.txt, 2021. Accessed February 3, 2021.])
#refentry("[2]", [Khronos. Vulkan acceleration structure specification. https:\/\/www.khronos.org\/registry\/vulkan\/specs\/1.2- extensions\/man\/html\/VK\_KHR\_acceleration\_structure.html, 2021. Accessed February 3, 2021.])
#refentry("[3]", [Khronos. Vulkan raytracing pipeline specification. https:\/\/www.khronos.org\/registry\/vulkan\/specs\/1.2- extensions\/man\/html\/VK\_KHR\_ray\_tracing\_pipeline.html, 2021. Accessed February 3, 2021.])
#refentry("[4]", [Microsoft. Direct3D 12 Raytracing documentation. https:\/\/docs.microsoft.com\/en-us\/windows\/win32\/direct3d12\/direct3d-12-raytracing, 2021. Accessed February 3, 2021.])
#refentry("[5]", [Microsoft. Direct3D 12 Raytracing HLSL shaders. https:\/\/docs.microsoft.com\/en- us\/windows\/win32\/direct3d12\/direct3d-12-raytracing-hlsl-shaders, 2021. Accessed February 3, 2021.])
#refentry("[6]", [Microsoft. DirectX Raytracing (DXR) functional spec. https:\/\/microsoft.github.io\/DirectX-Specs\/d3d\/Raytracing.html, 2021. Accessed February 3, 2021.])
#refentry("[7]", [NVIDIA. OptiX 7 programming guide. https:\/\/raytracing-docs.nvidia.com\/optix7\/guide\/index.html, 2021. Accessed February 3, 2021.])
#refentry("[8]", [Parker, S. G., Robison, A., Stich, M., Bigler, J., Dietrich, A., Friedrich, H., Hoberock, J., Luebke, D., McAllister, D., McGuire, M., and Morley, K. OptiX: A general purpose ray tracing engine. ACM Transactions on Graphics, 29(4):66:1–66:13, 2010. DOI: 10.1145\/1778765.1778803.])
#refentry("[9]", [Usher, W. The RTX shader binding table three ways. https:\/\/www.willusher.io\/graphics\/2019\/11\/20\/the-sbt-three-ways, November 20, 2019.])
#refentry("[10]", [Wald, I. and Parker, S. G. OptiX 7 course. Course at SIGGRAPH, https:\/\/gitlab.com\/ingowald\/optix7course, 2019. Accessed February 3, 2021.])
#refentry("[11]", [Wyman, C., Hargreaves, S., Shirley, P., and Barré-Brisebois, C. Introduction to DirectX Raytracing. ACM SIGGRAPH Course, http:\/\/intro-to-dxr.cwyman.org, 2018.])
#refentry("[12]", [Wyman, C. and Marrs, A. Introduction to DirectX Raytracing. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 3. Apress, 2019.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
