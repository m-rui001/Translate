// 第 16 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(16, [Vulkan 光线追踪入门])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Matthew Rusch、Neil Bickford、Nuno Subtil NVIDIA
]
Matthew Rusch、Neil Bickford、Nuno Subtil NVIDIA

#heading(level: 2)[摘要]
现代图形 API 为硬件加速光线追踪提供高性能、低层访问。这种控制力与灵活性伴随复杂性与微妙之处,给开发者带来挑战。本章介绍利用硬件加速光线追踪能力的一种途径:Vulkan 与其光线追踪扩展。

#heading(level: 2)[16.1　引言]
读过第一本《光线追踪精粹》的读者或许记得其中有一章标题相似:"DirectX 光线追踪入门"\[15\]。本章在精神与结构上与之非常相似。

这是一份在 Vulkan API 语境下的光线追踪简要介绍。消费级光线追踪加速硬件于 2018 年问世,随后公布了多种可编程访问硬件的方式,其中之一是通过 Vulkan API 扩展。2020 年末,官方跨平台 Vulkan Ray Tracing(VKR)扩展定稿并发布。本章假设读者熟悉 Vulkan 核心 API,或至少具备 Direct3D 12、主机图形 API 等现代低层图形 API 的经验,并掌握光线追踪基础。本章聚焦光线追踪管线与加速结构;VKR 扩展还包含用于光线查询的 #h(0pt, weak: true);VK\_KHR\_ray\_query#h(0pt, weak: true);,允许在片元、计算等非光线追踪着色器阶段进行光线追踪,类似 DXR Tier 1.1 的内联光线追踪;本章不讨论光线查询,相关资料见章末补充材料。

#heading(level: 2)[16.2　概述]
现代利用 GPU 的图形编程长期是一门跨学科工作:需要线性代数与笛卡尔几何等数学基础,需要 CPU 侧 API 构造来协调渲染任务,还需熟悉着色器与固定功能操作等 GPU 侧操作。本章将介绍这些必要部分,并结合本书代码所附的示例光线追踪应用展示其实际应用。现代图形 API 语境下的实时光线追踪可分解为三个高层概念:其一是光线追踪管线,包含执行与状态信息,管线包含光线分发期间执行的着色器,也描述了它们如何交换数据;其二是加速结构(AS),这是组织并抽象场景几何的空间数据结构,

使场景遍历更高效,为光线追踪与求交测试加速;最后是着色器绑定表(SBT),本质上是大量着色器引用与交错的对象数据组成的大数组,定义管线内光线追踪着色器、各自资源与场景几何之间的关系。16.3 节准备软硬件环境;16.4–16.6 节讲解核心着色概念、组件及如何编写光线追踪着色器;16.7–16.8 节介绍 CPU 侧初始化 Vulkan 及创建光线追踪所需对象(包括加速结构构建与着色器编译);16.9–16.10 节用这些概念填充光线追踪管线与着色器绑定表;16.11 节展示如何绑定所需管线对象并分发光线。

#heading(level: 2)[16.3　入门]
启动光线追踪应用所需的环境配置极少。部分依赖平台:需要支持 Vulkan 的平台,以及编译 Vulkan 代码的方式。Vulkan SDK 1.2.162.0 及以后版本已完整支持 Vulkan 光线追踪扩展(包括校验与工具链),可从 LunarG Vulkan SDK 网站下载 \[8\]。还需要支持 Vulkan 与光线追踪扩展的硬件和驱动,多家厂商均有提供。互联网上还有大量示例与资料可补充本章内容,见 16.12 节"其他资源"与参考文献。

#heading(level: 2)[16.4　Vulkan 光线追踪管线]
GPU 光线追踪管线(图 16-2)与传统光栅化图形管线很不一样。

#fig([图 16-2], [Vulkan 光线追踪管线图,示出着色器阶段之间的交互。], image("../figures/ch16_fig02.png", width: 11.98cm))
相似之处在于它也有多个独立、可编程、供开发者控制渲染的阶段。但光线追踪管线使用一组不同的着色器,它们之间以不同方式交互,并引入射线与射线载荷等新的基础概念,对着色器运行起关键作用,也促成阶段间通信。#h(0pt, weak: true);VK\_KHR\_ray\_tracing\_pipeline#h(0pt, weak: true); 扩展提供光线追踪管线与着色器阶段功能。光线追踪着色器阶段如下:

光线生成着色器是光线追踪管线的起点,类似计算着色器,但额外能通过 HLSL 的 TraceRay()(GLSL 中 traceRayEXT())指定并发射光线;它们通常以最多三维的规则索引网格启动。TraceRay() 向场景投射单条光线测试相交,过程中可能触发其他着色器,这些着色器进一步处理并将结果返回光线生成着色器。未命中着色器在光线不与任何几何相交时执行,可从环境贴图采样或只返回颜色;它与最近命中着色器都能通过调用 TraceRay() 递归发射光线。最近命中着色器是命中组中三类着色器之一,在光线上最近的命中点调用;Vulkan 光线追踪管线可使用多个最近命中着色器,具体使用哪个由管线的着色器绑定表与所追踪的加速结构决定。着色器在此进行光照计算、材质求值等,可说是管线中最接近片元着色器的角色。最后两种着色器是可选的:相交着色器用于求射线与用户自定义几何的交,射线\/三角形相交有内置支持因而无需相交着色器;光线穿过场景可能与多个图元相交,任意命中着色器在每个相交处执行,可丢弃相交(例如通过纹理查找做 alpha 测试,若取出的值不满足条件则忽略该相交);默认任意命中着色器是直通,将相交信息返回遍历引擎以确定最近相交。上述编程模型从程序员视角每次只考虑一条光线,光线彼此隔离、互不交互,但求值一条光线轨迹时执行的各着色器阶段可通过射线载荷通信。射线载荷是用户定义的任意结构,在 HLSL 中作为 inout

参数传给 TraceRay(),在 GLSL 中通过 rayPayloadEXT\/rayPayloadInEXT 变量传递。命中与未命中着色器可修改该结构,从而在阶段间传递信息并最终回到光线生成函数,后者据此把结果写入内存。

#heading(level: 2)[16.5　HLSL\/GLSL 支持]
Vulkan 光线追踪需要对 GLSL 与 HLSL 的一些扩展以暴露新功能,这些功能在编译到 SPIR-V 时向着色器开放。

#heading(level: 3)[16.5.1　GLSL]
GLSL 着色器启用 #h(0pt, weak: true);GLSL\_EXT\_ray\_tracing#h(0pt, weak: true); 扩展 \[3\] 即可访问光线追踪功能。新增若干存储限定符:rayPayloadEXT 声明带存储的射线载荷变量,通常是保存命中着色器所需射线属性的小结构体,也用于把命中信息返回给追踪光线的着色器,可用于任何能调用 TraceRay() 的阶段;rayPayloadInEXT 声明输入射线载荷变量,不带存储(存储预期由另一阶段用 rayPayloadEXT 分配),可用于 TraceRay() 执行期间能调用的任何阶段,调用者与被调用者的变量类型必须匹配;hitAttributeEXT 声明保存射线\/图元相交数据的变量,仅当管线包含自定义相交着色器时才需显式声明,默认三角形相交使用隐式的 hitAttributeEXT 变量布局,即包含交点重心坐标的 vec2;命中属性对任意命中与最近命中着色器只读,仅在相交着色器中可读写,相交着色器中使用该限定符时隐式分配存储。该扩展还定义了许多内建变量与函数,最常用的如下:

gl\_LaunchIDEXT 与 #h(0pt, weak: true);gl\_LaunchSizeEXT#h(0pt, weak: true); 标识光线生成着色器启动网格中的线程;#h(0pt, weak: true);gl\_PrimitiveIDEXT#h(0pt, weak: true); 与 #h(0pt, weak: true);gl\_InstanceIDEXT#h(0pt, weak: true); 在最近命中、任意命中或相交着色器处理相交时标识图元;gl\_HitTEXT 包含沿光线的相交 t 值(最近命中与任意命中着色器中可访问)。此外还定义了若干内建函数,最常用的是发起光线遍历的 traceRayEXT(),可从光线生成、最近命中与未命中着色器调用。完整规范见 Khronos \[3\]。

#heading(level: 3)[16.5.2　HLSL]
微软 DirectX Shader Compiler(DXC)支持从 HLSL 源着色器生成 SPIR-V 字节码,并通过对等效 DXR 语言原语的映射扩展支持 #h(0pt, weak: true);KHR\_ray\_tracing#h(0pt, weak: true);,从而让 DXR 着色器可在 Vulkan 上运行。

#heading(level: 2)[着色器阶段]
与像素、顶点着色器阶段不同,光线追踪着色器阶段没有显式的新 profile 名称,所有光线追踪阶段都用 lib\_6\_3 或 lib\_6\_4 目标 profile 编译。阶段由入口点上的注解标识:\[shader("raygeneration")\] 声明光线生成着色器入口,类似地有相交着色器 \[shader("intersection")\]、命中着色器 \[shader("closesthit")\] 或 \[shader("anyhit")\]、未命中着色器 \[shader("miss")\]。

#heading(level: 2)[内建变量与函数]
DXR 与 GLSL 为光线追踪着色器声明了非常相似的内建变量集合,语义相近。GitHub 上的 DXC 仓库 \[9\] 包含 HLSL 与 SPIR-V 映射的详尽文档。

#heading(level: 2)[着色器记录缓冲与局部根签名]
DXR 与 #h(0pt, weak: true);VK\_KHR\_ray\_tracing\_pipeline#h(0pt, weak: true); 的一个重要差异是逐对象资源绑定。两者都定义着色器记录表,可存储特定几何实例与着色器阶段组合专属的数据。DXR 中记录表可包含常量值与资源绑定信息(局部根签名),而 Vulkan 只允许常量值,没有与局部根签名对等的图元。因此移植到 Vulkan 时,利用局部根签名做逐记录资源绑定的 DXR 着色器需改为仅在着色器记录中使用常量值。记录中的常量通过注解 \[\[vk::#h(0pt, weak: true);shader\_record\_nv#h(0pt, weak: true);\]\] 暴露给 HLSL,该注解只能用于常量缓冲声明;它及所有 \[\[vk::\*\]\] 命名约定的注解都是 Vulkan 专属,但编译到 DXIL 时会被忽略,因此同一份着色器代码可同时用于 Vulkan 与 DXR。

#heading(level: 2)[16.6　光线追踪着色器示例]
下面以用光线追踪计算环境光遮蔽(AO)的 GLSL 代码为例,结果见图 16-3。系统使用一个光线生成着色器与一个未命中着色器,没有其他类型的光线追踪着色器。光线生成着色器每像素调用一次,每次先查找像素对应的世界空间位置与法线,再初始化射线载荷并追踪一条光线;利用"未命中着色器仅在光线报告无相交时调用"这一点,未命中着色器在载荷中置位表示该方向未被遮挡,光线生成着色器随后读载荷判断是否被遮挡。射线载荷结构定义在 ao\_shared.h 中,供光线生成与未命中着色器共同包含(清单 16-1)。

#fig([图 16-3], [用本章示例代码生成的光线追踪环境光遮蔽。], image("../figures/ch16_fig03.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-1　ao\_shared.h。]
```
    struct RayPayload // Define a ray payload.
    {
     float hitSky; // 0 = occluded, 1 = visible
    };
The ray generation shader sets hitSky to 0, then calls traceRayEXT(). If
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-2　ao.rmiss 中的 GLSL 未命中着色器。]
```
    #version 460
    #extension GL_EXT_ray_tracing : require
    #extension GL_GOOGLE_include_directive : require
    #include "ao_shared.h"

    layout(location = 0) rayPayloadInEXT RayPayload pay;

    void main()
    {
     pay.hitSky = 1.0f;
    }
The ray generation shader wraps traceRayEXT() in a function called
ShadowRay(), which will return 1 if the given direction was occluded from the
```
被调用时,未命中着色器访问射线载荷并把 hitSky 置 1(清单 16-2)。

给定原点时把结果写入输出图像位置 0,否则为 0。光线生成着色器也从 GLSL 位置 0 访问射线载荷(清单 16-3)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-3　ao.rgen 中载荷与 ShadowRay 的定义。]
```
  #version 460
  #extension GL_EXT_ray_tracing : require
  #extension GL_GOOGLE_include_directive : require
  #include "ao_shared.h"

  // A location for a ray payload (we can have multiple of these)
  layout(location = 0) rayPayloadEXT RayPayload pay;

  float ShadowRay(vec3 orig, vec3 dir)
  {
    pay.hitSky = 0.0f; // Assume ray is occluded
    traceRayEXT(
       scene, // Acceleration structure
       // Ray flags, here saying "ignore any-hit shaders and
       // closest-hit shaders, and terminate the ray on the
       // first found intersection"
       gl_RayFlagsOpaqueEXT | gl_RayFlagsSkipClosestHitShaderEXT |
          gl_RayFlagsTerminateOnFirstHitEXT ,
       0xFF, // 8-bit instance mask
       0, // SBT record offset
       0, // SBT record stride for offset
       0, // Miss index
       orig, // Ray origin
       0.0, // Minimum t-value
       dir, // Ray direction
       1000.0, // Maximum t-value
       0); // Location of payload
    return pay.hitSky;
  }
With this in place, ambient occlusion can be computed by calling ShadowRay()
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-4　。]
```
The GetPixelInfo() function is a user-implemented function that returns a
```
每像素以随机方向追踪并取平均,如所示

像素对应的世界空间位置与法线,以及它显示的是物体还是天空(后者不需追踪)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-4　ao.rgen 中通过追踪光线计算环境光遮蔽。]
```
    layout(..., r8) uniform image2D imageAO; // Output AO image
    layout(...) uniform accelerationStructureEXT scene; // Built AS

    void main()
    {
     // Determine this pixel's world-space position and normal,
     // whether by using ray tracing or using data from a G-buffer.
     uvec2 pixel = gl_LaunchIDEXT.xy;
     bool pixelIsSky; // Does the pixel show the sky (not a mesh)?
     vec3 pos, norm; // AO rays from where?
     GetPixelInfo(pixel, pixelIsSky , pos, norm);
     if(pixelIsSky){
       // Don't compute ambient occlusion for the sky.
       imageStore(imageAO, ivec2(pixel), vec4(1.0));
       return;
     }

     // Avoid self-intersection.
     pos = OffsetPositionAlongNormal(pos, norm);

     // Compute ambient occlusion.
     float aoColor = 0.0;
     for(uint i = 0; i < 64; i++) // Use 64 rays.
       aoColor += ShadowRay(pos, GetRandCosDir(norm)) / 64.0;
     imageStore(imageAO, ivec2(pixel), vec4(aoColor));
    }
```
#heading(level: 2)[16.7　主机初始化概述]
此前聚焦于光线遍历期间发生的事及如何编写 GPU 在遍历期间执行的代码;

初始化过程虽长,但其中大部分 API 都可由 Vulkan 光线追踪面临的巨大挑战来理解。

#heading(level: 2)[16.8　Vulkan 光线追踪设置]
系统可能有多块 GPU,各自支持的 Vulkan 扩展集合可能不同,因此光线追踪应用需选择支持所需扩展的物理设备。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-5　查找支持光线追踪管线的物理设备。]
```
    VkPhysicalDevice physicalDevice = VK_NULL_HANDLE;
    std::vector<const char*> deviceExtensions =
    {VK_KHR_ACCELERATION_STRUCTURE_EXTENSION_NAME ,
     VK_KHR_DEFERRED_HOST_OPERATIONS_EXTENSION_NAME ,
     VK_KHR_RAY_TRACING_PIPELINE_EXTENSION_NAME};

    // Find a physical device that supports all above extensions.
    for(VkPhysicalDevice consideredDevice : physicalDevices)
    {
     // Get the list of extensions the device supports.
     uint32_t numExtensions;
     NVVK_CHECK(vkEnumerateDeviceExtensionProperties(
       consideredDevice , nullptr, &numExtensions , nullptr));

     std::vector<VkExtensionProperties >
       extensionProperties(numExtensions);
     NVVK_CHECK(vkEnumerateDeviceExtensionProperties(consideredDevice ,
       nullptr, &numExtensions , extensionProperties.data()));

     if(AreExtensionsIncluded(deviceExtensions , extensionProperties))
     {
       physicalDevice = consideredDevice;
       break;
     }
    }

    assert(physicalDevice != VK_NULL_HANDLE);
devices on the system, then select a VkPhysicalDevice that supports
VK_KHR_acceleration_structure, VK_KHR_deferred_host_operations, and
VK_KHR_ray_tracing_pipeline using
vkEnumerateDeviceExtensionProperties().
In Listing 16-5, NVVK_CHECK() prints a message and throws an error if it was
given a VkResult other than VK_SUCCESS, and AreExtensionsIncluded()
```
NVVK\_CHECK() 在收到除 VK\_SUCCESS 外的 VkResult 时打印信息并抛错;#h(0pt, weak: true);AreExtensionsIncluded#h(0pt, weak: true);() 返回其第一参数中的所有字符串是否包含在第二参数的 #h(0pt, weak: true);VkExtensionProperties#h(0pt, weak: true); 向量中。接着,清单 16-6 将扩展了 #h(0pt, weak: true);VkPhysicalDeviceRayTracingPipelinePropertiesKHR#h(0pt, weak: true); 的 #h(0pt, weak: true);VkPhysicalDeviceProperties2#h(0pt, weak: true); 传给 #h(0pt, weak: true);vkGetPhysicalDeviceProperties2#h(0pt, weak: true);(),得到光线追踪管线属性(含 16.10 节所用的 SBT 属性)。然后构造包含 #h(0pt, weak: true);VkPhysicalDeviceFeatures2#h(0pt, weak: true);、#h(0pt, weak: true);VkPhysicalDeviceAccelerationStructureFeaturesKHR#h(0pt, weak: true); 与 #h(0pt, weak: true);VkPhysicalDeviceRayTracingPipelineFeaturesKHR#h(0pt, weak: true); 的结构链,查询

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-6　查询物理设备光线追踪属性。]
```
  VkPhysicalDeviceProperties2 physicalDeviceProperties{
      VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_PROPERTIES_2};
  VkPhysicalDeviceRayTracingPipelinePropertiesKHR rtPipelineProperties{
      VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_RAY_TRACING_PIPELINE_PROPERTIES_KHR};
  physicalDeviceProperties.pNext = &rtPipelineProperties;
  vkGetPhysicalDeviceProperties2(physicalDevice , &physicalDeviceProperties);
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-7　。]
```

```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-7　查询特性并创建 VkDevice。]
```
  VkPhysicalDeviceFeatures2 features2{
      VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_FEATURES_2};
  VkPhysicalDeviceVulkan12Features features12{
      VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_2_FEATURES};
  VkPhysicalDeviceVulkan11Features features11{
      VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_1_FEATURES};
  VkPhysicalDeviceAccelerationStructureFeaturesKHR asFeatures{
      VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_ACCELERATION_STRUCTURE_FEATURES_KHR};
  VkPhysicalDeviceRayTracingPipelineFeaturesKHR rtPipelineFeatures{
      VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_RAY_TRACING_PIPELINE_FEATURES_KHR};

  features2.pNext = &features12;
  features12.pNext = &features11;
  features11.pNext = &asFeatures;
  asFeatures.pNext = &rtPipelineFeatures;

  // Query supported features.
  vkGetPhysicalDeviceFeatures2(physicalDevice , &features2);

  // Create the Vulkan device.
  VkDeviceCreateInfo deviceCreateInfo{VK_STRUCTURE_TYPE_DEVICE_CREATE_INFO};
  deviceCreateInfo.enabledExtensionCount = uint32_t(deviceExtensions.size());
  deviceCreateInfo.ppEnabledExtensionNames = deviceExtensions.data();
  deviceCreateInfo.pEnabledFeatures = nullptr;
  deviceCreateInfo.pNext = &features2;
  deviceCreateInfo.queueCreateInfoCount = 1;
  deviceCreateInfo.pQueueCreateInfos = &queueInfo;
  NVVK_CHECK(vkCreateDevice(
    physicalDevice , &deviceCreateInfo , nullptr, &device));
```
支持哪些特性。用扩展列表与该结构链作为要启用的特性列表创建 VkDevice,如所示。

最后获取各扩展函数的地址。例如本章示例用 #h(0pt, weak: true);vkGetDeviceProcAddr#h(0pt, weak: true);() 加载 #h(0pt, weak: true);vkCmdTraceRaysKHR#h(0pt, weak: true);(),并定义调用该函数指针的包装(清单 16-8)。完整函数列表从略,见 \[12, nvvk\/extensions\_vk.cpp, 第 815 行\]。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-8　加载并调用由光线追踪管线扩展添加的函数。]
```
    PFN_vkCmdTraceRaysKHR pfn_vkCmdTraceRaysKHR
     = (PFN_vkCmdTraceRaysKHR)
       getDeviceProcAddr(device, "vkCmdTraceRaysKHR");

    VKAPI_ATTR void VKAPI_CALL vkCmdTraceRaysKHR(
     VkCommandBuffer commandBuffer ,
     const VkStridedDeviceAddressRegionKHR* pRaygenShaderBindingTable ,
     const VkStridedDeviceAddressRegionKHR* pMissShaderBindingTable ,
     const VkStridedDeviceAddressRegionKHR* pHitShaderBindingTable ,
     const VkStridedDeviceAddressRegionKHR* pCallableShaderBindingTable ,
     uint32_t width,
     uint32_t height,
     uint32_t depth)
    {
     assert(pfn_vkCmdTraceRaysKHR);
     pfn_vkCmdTraceRaysKHR(
     commandBuffer ,
     pRaygenShaderBindingTable ,
     pMissShaderBindingTable ,
     pHitShaderBindingTable ,
     pCallableShaderBindingTable ,
     width,
     height,
     depth);
    }
```
#heading(level: 3)[16.8.1　加速结构]
初始化 VkDevice 后,下一步是指定场景几何并据此构建光线追踪加速结构。光线追踪依赖求射线\/场景交。设想一个含 n 个三角形的网格,朴素算法逐三角形测试需 O(n),对大场景过于昂贵;加速结构如包围体层次(BVH)按三角形在网格中的位置将其分组为包围盒树(图 16-4),利用树结构可把给定射线的潜在相交数大减,例如从 O(n) 到 O(log n)。由于三维场景通常含多个对象,Vulkan 用两级加速结构格式,可表示具有不同变换与材质属性的对象实例:顶层加速结构(TLAS)是实例的加速结构,每个实例指向一个底层加速结构(BLAS),并含该实例化 BLAS 的仿射变换矩阵、24 位

#fig([图 16-4], [左:七个三角形图元使用包围体层次的一种可能底层加速结构;右:该 BLAS 的树表示。], image("../figures/ch16_fig04.png", width: 11.98cm))
#fig([图 16-5], [三个实例指向两个底层结构之一的顶层加速结构。BLAS 0 含三角形几何,BLAS 1 含包围自定义球体图元的 AABB(使用相交着色器)。TLAS 含两个实例。], image("../figures/ch16_fig05.png", width: 12.49cm))
实例 ID 与 32 位着色器偏移索引。多个实例可指向同一 BLAS。BLAS 可以是三角形加速结构或轴对齐包围盒(AABB)加速结构:前者适合网格;后者的每个 AABB 表示一个程序化对象,由对应相交着色器定义而非网格。每当射线与 AABB 相交,设备就调用对应相交着色器确定射线是否以及在哪与程序化对象相交。

#note([BLAS 0 的一个实例与 BLAS 1 的一个实例。])
这种两级方法在构建灵活性与遍历性能间取得良好平衡:可只重建变形网格的个别 BLAS 而不重建整个场景,动画实例变换只需重建 TLAS。构建 BLAS 或 TLAS 时,先描述对象(三角形、AABB 或实例),再调用 #h(0pt, weak: true);vkCmdBuildAccelerationStructuresKHR#h(0pt, weak: true);() 在 GPU 上生成加速结构。由于描述与表示几何的方式众多,描述场景是构建加速结构的首要挑战。几何会随时间变化,因此加速结构常需修改:对象变化时可在重建与重新拟合间选择。拓扑或图元数量变化时必须重建;仅移动图元而不增删时可选重新拟合,它保留树结构且更快,但追踪可能不如重建高效。下面介绍如何构建加速结构,并概述重新拟合与压缩。

#heading(level: 2)[底层加速结构构建]
BLAS 与 TLAS 构建都含六步:1. 获取几何缓冲的主机或设备地址。2. 用一个或多个 #h(0pt, weak: true);VkAccelerationStructureGeometryKHR#h(0pt, weak: true); 描述实例几何(指向三角形、AABB 或实例图元),并用 #h(0pt, weak: true);VkAccelerationStructureBuildRangeInfoKHR#h(0pt, weak: true); 给出图元数与偏移。3. 确定 AS 及构建所需暂存空间的最坏情况内存需求。4. 创建空的加速结构及其底层 VkBuffer。5. 分配暂存空间。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-9　使用 VkAccelerationStructureGeometryTrianglesDataKHR 指定三角形网格数据。]
```
VkAccelerationStructureGeometryTrianglesDataKHR.
  std::vector<float> objVertices = ...;
  std::vector<uint32_t> objIndices = ...;
  VkDeviceAddress vertexBufferAddress = ...;
  VkDeviceAddress indexBufferAddress = ...;

  VkAccelerationStructureGeometryTrianglesDataKHR triangles{
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_GEOMETRY_TRIANGLES_DATA_KHR};
  triangles.vertexFormat = VK_FORMAT_R32G32B32_SFLOAT;
  triangles.vertexData.deviceAddress = vertexBufferAddress;
  triangles.vertexStride = 3 * sizeof(float);
  triangles.indexType = VK_INDEX_TYPE_UINT32;
  triangles.indexData.deviceAddress = indexBufferAddress;
  triangles.maxVertex = uint32_t(objVertices.size() - 1);
  triangles.transformData = {0}; // No transform
```
6. 用填好的 #h(0pt, weak: true);VkAccelerationStructureBuildSizesInfoKHR#h(0pt, weak: true); 与范围信息调用 #h(0pt, weak: true);vkCmdBuildAccelerationStructuresKHR#h(0pt, weak: true);() 将几何构建进加速结构。这些函数也可一次构建多个加速结构或在主机而非设备上构建;主机构建有助于跨系统进一步并行,但并非所有实现都支持。清单 16-9 至 16-15 演示把网格顶点与索引缓冲上传到设备并用 #h(0pt, weak: true);vkGetBufferDeviceAddress#h(0pt, weak: true);() 获取设备地址后,在设备上构建单个 BLAS 与 TLAS。先创建 #h(0pt, weak: true);VkAccelerationStructureGeometryTrianglesDataKHR#h(0pt, weak: true);(清单 16-9),指定顶点与可选索引的位置、格式和长度;transformData 可指向主机或设备上的 #h(0pt, weak: true);VkTransformMatrixKHR#h(0pt, weak: true);(3×4 仿射变换矩阵),在构建 BLAS 前变换顶点,也可零初始化为单位变换。

另外,把每个顶点的 X 分量设为浮点 NaN 可把三角形标记为非活动(与活动相对);类似地,把 AABB 最小顶点的 X 分量设为 NaN 可标记其为非活动。非活动对象对所有射线视为不可见,不应出现在加速

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-10　用 VkAccelerationStructureGeometryKHR 封装几何数据。]
```
    VkAccelerationStructureGeometryKHR geometry{
       VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_GEOMETRY_KHR};
    geometry.geometryType = VK_GEOMETRY_TYPE_TRIANGLES_KHR;
    geometry.geometry.triangles = triangles;
    geometry.flags = VK_GEOMETRY_OPAQUE_BIT_KHR;
Next, create a VkAccelerationStructureBuildRangeInfoKHR object that
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-11　在 VkAccelerationStructureBuildRangeInfoKHR 中列出要访问的数据范围。]
```
  VkAccelerationStructureBuildRangeInfoKHR.
    VkAccelerationStructureBuildRangeInfoKHR rangeInfo;
    rangeInfo.firstVertex = 0;
    rangeInfo.primitiveCount = uint32_t(objIndices.size() / 3);
    rangeInfo.primitiveOffset = 0;
    rangeInfo.transformOffset = 0;
```
结构中。但创建加速结构后再在活动与非活动间切换对象需要重建而非重新拟合(见 16.8.2 节)。用 #h(0pt, weak: true);VkAccelerationStructureGeometryKHR#h(0pt, weak: true);(在 C 中实现多态,表示三角形、AABB 或实例数据)指向上述 #h(0pt, weak: true);VkAccelerationStructureGeometryTrianglesDataKHR#h(0pt, weak: true);;并加标志禁用该几何上的任意命中着色器以提升追踪性能(清单 16-10)。

指定从哪个顶点开始构建、AS 中的图元数(三角形、AABB 或实例)以及顶点、索引与变换矩阵缓冲的字节偏移(清单 16-11)。

要查询最坏情况内存需求与暂存空间,先部分填写 #h(0pt, weak: true);VkAccelerationStructureBuildGeometryInfoKHR#h(0pt, weak: true);,再调用 #h(0pt, weak: true);vkGetAccelerationStructureBuildSizesKHR#h(0pt, weak: true);()(清单 16-12)。#h(0pt, weak: true);VkAccelerationStructureBuildGeometryInfoKHR#h(0pt, weak: true); 指向要构建进 BLAS 的几何数组及构建设置:此处设置为 BLAS(而非 TLAS)、构建(而非重新拟合)、偏好快速追踪(而非快速构建)。接着创建用作加速结构底层内存的缓冲,使用 #h(0pt, weak: true);ACCELERATION\_STRUCTURE\_STORAGE#h(0pt, weak: true);、#h(0pt, weak: true);SHADER\_DEVICE\_ADDRESS#h(0pt, weak: true); 与 STORAGE\_BUFFER 用途位。此例中,

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-12　部分指定 VkAccelerationStructureBuildGeometryInfoKHR 并]
```

```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-13　分配加速结构。]
```
  // Allocate a buffer for the acceleration structure.
  bufferBLAS = allocator.createBuffer(
    sizeInfo.accelerationStructureSize ,
    VK_BUFFER_USAGE_ACCELERATION_STRUCTURE_STORAGE_BIT_KHR
    | VK_BUFFER_USAGE_SHADER_DEVICE_ADDRESS_BIT
    | VK_BUFFER_USAGE_STORAGE_BUFFER_BIT);

  // Create an empty acceleration structure object.
  VkAccelerationStructureCreateInfoKHR createInfo{
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_CREATE_INFO_KHR};
  createInfo.type = buildInfo.type;
  createInfo.size = sizeInfo.accelerationStructureSize;
  createInfo.buffer = bufferBLAS.buffer;
  createInfo.offset = 0;
  NVVK_CHECK(vkCreateAccelerationStructureKHR(
    device, &createInfo, nullptr, &blas));

  buildInfo.dstAccelerationStructure = blas;
```

```
  VkAccelerationStructureBuildGeometryInfoKHR buildInfo{
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_BUILD_GEOMETRY_INFO_KHR};
  buildInfo.flags = VK_BUILD_ACCELERATION_STRUCTURE_PREFER_FAST_TRACE_BIT_KHR;
  buildInfo.geometryCount = 1;
  buildInfo.pGeometries = &geometry;
  buildInfo.mode = VK_BUILD_ACCELERATION_STRUCTURE_MODE_BUILD_KHR;
  buildInfo.type = VK_ACCELERATION_STRUCTURE_TYPE_BOTTOM_LEVEL_KHR;
  buildInfo.srcAccelerationStructure = VK_NULL_HANDLE;
  // We will set dstAccelerationStructure and scratchData once
  // we have created those objects.

  VkAccelerationStructureBuildSizesInfoKHR sizeInfo{
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_BUILD_SIZES_INFO_KHR};
  vkGetAccelerationStructureBuildSizesKHR(
    // The device
    device,
    // Build on device instead of host.
    VK_ACCELERATION_STRUCTURE_BUILD_TYPE_DEVICE_KHR ,
    // Pointer to build info
    &buildInfo,
    // Array of number of primitives per geometry
    &rangeInfo.primitiveCount ,
    // Output pointer to store sizes
    &sizeInfo);
```
allocator 是内存分配器,即 NVIDIA DesignWorks 示例 \[11\] 中 nvvk::AllocatorDma 内存子分配类的实例。然后创建使用该缓冲的加速结构 #h(0pt, weak: true);vkCreateAccelerationStructureKHR#h(0pt, weak: true);(),并把它加入 buildInfo(清单 16-13)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-14　创建暂存缓冲。]
```
    nvvk::Buffer scratchBuffer = allocator.createBuffer(
     sizeInfo.buildScratchSize ,
       VK_BUFFER_USAGE_SHADER_DEVICE_ADDRESS_BIT
     | VK_BUFFER_USAGE_STORAGE_BUFFER_BIT);
    buildInfo.scratchData.deviceAddress
     = GetBufferDeviceAddress(device, scratchBuffer.buffer);
Finally, call vkCmdBuildAccelerationStructuresKHR() with an infoCount of
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-15　调用 vkCmdBuildAccelerationStructuresKHR。]
```
    VkAccelerationStructureBuildRangeInfoKHR* pRangeInfo = &rangeInfo;
    vkCmdBuildAccelerationStructuresKHR(
     cmdBuffer, // The command buffer to record the command
     1, // Number of acceleration structures to build
     &buildInfo, // Array of ...BuildGeometryInfoKHR objects
     &pRangeInfo); // Array of ...RangeInfoKHR objects
```
然后分配暂存数据缓冲,并在 buildInfo 中使用其设备地址(清单 16-14)。

以 infoCount 为 1 记录构建加速结构的命令。由于该函数接收 #h(0pt, weak: true);VkAccelerationStructureBuildRangeInfoKHR#h(0pt, weak: true); 指针数组,需事先取得指向 rangeInfo 的指针(清单 16-15)。

命令缓冲完成后加速结构即构建完毕。可提交并并行运行多个加速结构构建,但两个构建不能同时使用同一暂存空间或目标加速结构。因此多 acceleration structure 构建有两种选择:分配任一单个结构所需的最大暂存空间,并用管线屏障串行化构建;或为所有结构一次性构建分配足够暂存空间并去掉屏障。若设备支持间接构建,还可用 #h(0pt, weak: true);vkCmdBuildAccelerationStructuresIndirectKHR#h(0pt, weak: true);() 由设备指定构建信息。

#heading(level: 2)[顶层加速结构构建]
TLAS 由实例构建,每个实例含一个 BLAS 的地址,因此先获取一个或多个 BLAS 的设备地址。清单 16-16 中 TLAS 只含单个实例。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-16　获取加速结构的设备地址。]
```
  VkAccelerationStructureDeviceAddressInfoKHR addressInfo{
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_DEVICE_ADDRESS_INFO_KHR};
  addressInfo.accelerationStructure = blas;
  VkDeviceAddress blasAddress
    = vkGetAccelerationStructureDeviceAddressKHR(
       device, &addressInfo);
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-17　指定实例。]
```
  // Zero-initialize.
  VkAccelerationStructureInstanceKHR instance{};
  // Set the instance transform to a 135-degree rotation around
  // the y-axis.
  const float rcpSqrt2 = sqrtf(0.5f);
  instance.transform.matrix[0][0] = -rcpSqrt2;
  instance.transform.matrix[0][2] = rcpSqrt2;
  instance.transform.matrix[1][1] = 1.0f;
  instance.transform.matrix[2][0] = -rcpSqrt2;
  instance.transform.matrix[2][2] = -rcpSqrt2;
  instance.instanceCustomIndex = 0;
  instance.mask = 0xFF;
  instance.instanceShaderBindingTableRecordOffset = 0;
  instance.flags = VK_GEOMETRY_INSTANCE_TRIANGLE_FACING_CULL_DISABLE_BIT_KHR;
  instance.accelerationStructureReference = blasAddress;
```
清单 16-17 展示用 #h(0pt, weak: true);VkAccelerationStructureInstanceKHR#h(0pt, weak: true); 指定实例。其 transform 字段是 3×4 仿射变换矩阵,可用于以不同变换实例化 BLAS;效果相当于每个顶点 (x,y,z) 被式 (16.1) 替换:

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-18　把一个实例的实例缓冲上传到 VkDevice 并等待其]
```

```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-19　指定 TLAS 构建的范围信息。]
```
    VkAccelerationStructureBuildRangeInfoKHR rangeInfo;
    rangeInfo.primitiveOffset = 0;
    rangeInfo.primitiveCount = 1; // Number of instances
    rangeInfo.firstVertex = 0;
    rangeInfo.transformOffset = 0;
```
与用设备上的三角形数据创建 BLAS 类似,在设备上创建实例缓冲并上传实例数组(清单 16-18);这也意味着实例缓冲可由 GPU 而非 CPU 写入。仍使用 nvvk::AllocatorDma 内存分配器抽象。上传后

```
```
并创建前述的 #h(0pt, weak: true);VkAccelerationStructureBuildRangeInfoKHR#h(0pt, weak: true);(清单 16-19)。

接着,与构建 BLAS 时用封装在 #h(0pt, weak: true);VkAccelerationStructureGeometryKHR#h(0pt, weak: true); 中的 #h(0pt, weak: true);VkAccelerationStructureGeometryTrianglesDataKHR#h(0pt, weak: true); 指向三角形数据类似,用 #h(0pt, weak: true);VkAccelerationStructureGeometryInstancesDataKHR#h(0pt, weak: true); 指向实例缓冲并封装在 #h(0pt, weak: true);VkAccelerationStructureGeometryKHR#h(0pt, weak: true); 中。此处 #h(0pt, weak: true);GetBufferDeviceAddress#h(0pt, weak: true);() 用 #h(0pt, weak: true);vkGetBufferDeviceAddress#h(0pt, weak: true);() 返回缓冲设备地址(清单 16-20)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-20　构造实例的 VkAccelerationStructureGeometryKHR。]
```
  VkAccelerationStructureGeometryInstancesDataKHR instancesVk{
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_GEOMETRY_INSTANCES_DATA_KHR};
  instancesVk.arrayOfPointers = VK_FALSE;
  instancesVk.data.deviceAddress = GetBufferDeviceAddress(device,
      bufferInstances.buffer);

  // Like creating the BLAS, point to the geometry (in this case, the
  // instances) in a polymorphic object.
  VkAccelerationStructureGeometryKHR geometry
  {VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_GEOMETRY_KHR};
  geometry.geometryType = VK_GEOMETRY_TYPE_INSTANCES_KHR;
  geometry.geometry.instances = instancesVk;
Finally, create the TLAS from the VkAccelerationStructureGeometryKHR
and VkAccelerationStructureBuildRangeInfoKHR structures in the same
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-21　分配并构建顶层加速结构。]
```
  // Create the build info: in this case, pointing to only one
  // geometry object.
  VkAccelerationStructureBuildGeometryInfoKHR buildInfo{
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_BUILD_GEOMETRY_INFO_KHR};
  buildInfo.flags = VK_BUILD_ACCELERATION_STRUCTURE_PREFER_FAST_TRACE_BIT_KHR;
  buildInfo.geometryCount = 1;
  buildInfo.pGeometries = &geometry;
  buildInfo.mode = VK_BUILD_ACCELERATION_STRUCTURE_MODE_BUILD_KHR;
  buildInfo.type = VK_ACCELERATION_STRUCTURE_TYPE_TOP_LEVEL_KHR;
  buildInfo.srcAccelerationStructure = VK_NULL_HANDLE;

  // Query the worst-case AS size and scratch space size based on
  // the number of instances (in this case, 1).
  VkAccelerationStructureBuildSizesInfoKHR sizeInfo{
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_BUILD_SIZES_INFO_KHR};
  vkGetAccelerationStructureBuildSizesKHR(
    device,
    VK_ACCELERATION_STRUCTURE_BUILD_TYPE_DEVICE_KHR ,
    &buildInfo,
    &rangeInfo.primitiveCount ,
    &sizeInfo);

  // Allocate a buffer for the acceleration structure.
  bufferTLAS = allocator.createBuffer(
    sizeInfo.accelerationStructureSize ,
    VK_BUFFER_USAGE_ACCELERATION_STRUCTURE_STORAGE_BIT_KHR
    | VK_BUFFER_USAGE_SHADER_DEVICE_ADDRESS_BIT
    | VK_BUFFER_USAGE_STORAGE_BUFFER_BIT);

  // Create the acceleration structure object.
  // (Data has not yet been set.)
  VkAccelerationStructureCreateInfoKHR createInfo {
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_CREATE_INFO_KHR};
```
再以与构建 BLAS 相同的方式从 #h(0pt, weak: true);VkAccelerationStructureGeometryKHR#h(0pt, weak: true); 与 #h(0pt, weak: true);VkAccelerationStructureBuildRangeInfoKHR#h(0pt, weak: true); 创建 TLAS,只是把 type 设为 #h(0pt, weak: true);VK\_ACCELERATION\_STRUCTURE\_TYPE\_TOP\_LEVEL\_KHR#h(0pt, weak: true);(清单 16-21)。

```
```
#heading(level: 3)[16.8.2　加速结构操作]
除从几何构建外,Vulkan 还支持几种加速结构操作。下面概述克隆、重新拟合(更新)、压缩、序列化与反序列化(BLAS 或 TLAS):

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-22　克隆加速结构。]
```
  VkAccelerationStructure src, dst;
  ...
  VkCopyAccelerationStructureInfoKHR copyInfo {
      VK_STRUCTURE_TYPE_COPY_ACCELERATION_STRUCTURE_INFO_KHR};
  copyInfo.src = src;
  copyInfo.dst = dst;
  copyInfo.mode = VK_COPY_ACCELERATION_STRUCTURE_MODE_CLONE_KHR;

  vkCmdCopyAccelerationStructureKHR(cmdBuf, &copyInfo);
```
#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [加速结构可克隆到另一加速结构,复制其数据。；若几何(三角形、AABB 或实例)变形但数量不变,可把加速结构重新拟合(更新)到新几何:比重建快,但更新后的结构追踪效率可能较低,适用于动画网格与场景。；加速结构可压缩:带压缩标志复制到另一加速结构,使其内存小于按最坏情况查询分配的大小(最坏情况界不紧时)。；加速结构可序列化到 VkBuffer,再在(可能不同的)设备上反序列化得到等效结构;例如 N 块设备并行路径追踪时,可并行构建、序列化并把结构传输到其余 N-1 块设备反序列化。序列化也用于核外光线追踪。下面展示设备上操作;Vulkan 也有主机端版本。],
  )
]
#heading(level: 2)[克隆加速结构]
如清单 16-22,创建 #h(0pt, weak: true);VkCopyAccelerationStructureInfoKHR#h(0pt, weak: true);。src 为源、dst 为目标,mode 为 #h(0pt, weak: true);VK\_COPY\_ACCELERATION\_STRUCTURE\_MODE\_CLONE\_KHR#h(0pt, weak: true);。随后用命令缓冲调用 #h(0pt, weak: true);vkCmdCopyAccelerationStructureKHR#h(0pt, weak: true);()。目标结构必须以与源相同的参数创建。

#heading(level: 2)[重新拟合加速结构]
若几何变化,只要满足以下条件即可重新拟合:；创建时带 #h(0pt, weak: true);VK\_BUILD\_ACCELERATION\_STRUCTURE\_ALLOW\_UPDATE\_BIT\_KHR#h(0pt, weak: true);;；几何数量未变;；更新 BLAS 时只发生变形;

#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [更新 BLAS 时 geometry.triangles.transformData 未从 NULL 变为非 NULL;；所有 flag、format、range、type 成员与上次构建时相同 \[5\]。例如顶点与 AABB 数量不得变、每次调用的索引缓冲内容(若有)必须一致、图元不得在活动与非活动间切换。对使用 BVH 的实现,这相当于重新拟合 BVH 节点以适应新几何,而不改树结构或内存量;通常比重建 BVH 快,但追踪效率可能较低,且变形越大效率下降越明显。因此有若干策略决定何时重建或重新拟合。Sjoholm \[13\] 建议重建 TLAS、把 BLAS 重建分摊到多帧、大而不规则变形后重建可见 BLAS,否则重新拟合或在可避免视觉错误时跳过更新。更新时调用 vkCmdBuildAccelerationStructuresKHR(),但把 srcAccelerationStructure 与 dstAccelerationStructure 都设为待更新结构,mode 设为 VK\_BUILD\_ACCELERATION\_STRUCTURE\_MODE\_UPDATE\_KHR。],
  )
]
#heading(level: 2)[压缩加速结构]
构建压缩 AS 分两阶段:第一阶段用允许压缩的标志构建到最坏大小缓冲;第二阶段等待构建完成,查询压缩后大小,分配该大小的 AS,把原 AS 复制过去,再释放原 AS。实践中宜把多个 AS 的第一阶段批量执行后再转入第二阶段。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-23　计算单个加速结构的压缩大小。]
```
  // Create the query pool with space for one AS compacted size query.
  VkQueryPoolCreateInfo qpci{VK_STRUCTURE_TYPE_QUERY_POOL_CREATE_INFO};
  qpci.queryCount = 1;
  qpci.queryType = VK_QUERY_TYPE_ACCELERATION_STRUCTURE_COMPACTED_SIZE_KHR;
  VkQueryPool queryPool;
  NVVK_CHECK(vkCreateQueryPool(
    device, &qpci, nullptr, &queryPool));

  (build the acceleration structure...)

  // Add a memory barrier to ensure that the acceleration structure build
  // finishes before querying the compacted size.
  VkMemoryBarrier barrier{VK_STRUCTURE_TYPE_MEMORY_BARRIER};
  barrier.srcAccessMask = VK_ACCESS_ACCELERATION_STRUCTURE_WRITE_BIT_KHR;
  barrier.dstAccessMask = VK_ACCESS_ACCELERATION_STRUCTURE_READ_BIT_KHR;
  vkCmdPipelineBarrier(
    cmdBuf,
    VK_PIPELINE_STAGE_ACCELERATION_STRUCTURE_BUILD_BIT_KHR ,
    VK_PIPELINE_STAGE_ACCELERATION_STRUCTURE_BUILD_BIT_KHR ,
    0,
    1, &barrier,
    0, nullptr,
    0, nullptr);

  // Write the compacted size to the query pool.
  vkCmdWriteAccelerationStructuresPropertiesKHR(
    cmdBuf, // Command buffer to record to
    1, &blas, // Array of acceleration structures
    VK_QUERY_TYPE_ACCELERATION_STRUCTURE_COMPACTED_SIZE_KHR ,
    queryPool, // The query pool
    0); // Index to start writing query results to

  (end, submit, and wait for the command buffer...)
```
第一阶段的结构创建时必须设置 #h(0pt, weak: true);VK\_BUILD\_ACCELERATION\_STRUCTURE\_ALLOW\_COMPACTION\_BIT\_KHR#h(0pt, weak: true);。记录构建命令后,记录管线屏障等待完成,再用指向 #h(0pt, weak: true);VK\_QUERY\_TYPE\_ACCELERATION\_STRUCTURE\_COMPACTED\_SIZE\_KHR#h(0pt, weak: true); 查询池的 #h(0pt, weak: true);vkCmdWriteAccelerationStructuresPropertiesKHR#h(0pt, weak: true);() 查询压缩后大小;该函数也可一次查询多个结构的压缩大小并写入查询池连续元素。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-24　创建加速结构的压缩副本。]
```
    VkCopyAccelerationStructureInfoKHR copyInfo {
       VK_STRUCTURE_TYPE_COPY_ACCELERATION_STRUCTURE_INFO_KHR};
    copyInfo.src = blas;
    copyInfo.dst = compactedBLAS;
    copyInfo.mode = VK_COPY_ACCELERATION_STRUCTURE_MODE_COMPACT_KHR;
    vkCmdCopyAccelerationStructureKHR(cmdBuffer, &copyInfo);
```
```
```
重要是检查 compactedSize 是否小于原始大小;若相同则无需压缩复制。接着创建缓冲至少 compactedSize 字节的目标结构,再用 #h(0pt, weak: true);vkCmdCopyAccelerationStructureKHR#h(0pt, weak: true);(),src 为未压缩结构、dst 为新结构、mode 为 #h(0pt, weak: true);VK\_COPY\_ACCELERATION\_STRUCTURE\_MODE\_COMPACT\_KHR#h(0pt, weak: true);(清单 16-24)。

#heading(level: 2)[序列化与反序列化加速结构]
序列化时先获取序列化数据大小:创建 #h(0pt, weak: true);VK\_QUERY\_TYPE\_ACCELERATION\_STRUCTURE\_SERIALIZATION\_SIZE\_KHR#h(0pt, weak: true); 类型的查询池,用该结构、查询池与上述 queryType 调用 #h(0pt, weak: true);vkCmdWriteAccelerationStructuresPropertiesKHR#h(0pt, weak: true);(),再从查询池读取大小。分配至少所需大小的内存后,调用 #h(0pt, weak: true);vkCmdCopyAccelerationStructureToMemoryKHR#h(0pt, weak: true);(),其 #h(0pt, weak: true);VkCopyAccelerationStructureToMemoryInfoKHR#h(0pt, weak: true); 的 src 设为加速结构、dst.deviceAddress 设为内存设备地址、mode 为 #h(0pt, weak: true);VK\_COPY\_ACCELERATION\_STRUCTURE\_MODE\_SERIALIZE\_KHR#h(0pt, weak: true);。随后可从设备内存取回序列化数据并在他处使用。在另一设备反序列化前先确认格式兼容:用设备、序列化数据指针与接收结果的 #h(0pt, weak: true);VkAccelerationStructureCompatibilityKHR#h(0pt, weak: true); 变量调用 #h(0pt, weak: true);vkGetDeviceAccelerationStructureCompatibilityKHR#h(0pt, weak: true);()(清单 16-25)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-25　判断序列化加速结构是否与设备兼容。]
```
  VkAccelerationStructureVersionInfoKHR versionInfo {
      VK_STRUCTURE_TYPE_ACCELERATION_STRUCTURE_VERSION_INFO_KHR};
  versionInfo.pVersionData = serializedStructure;

  VkAccelerationStructureCompatibilityKHR isCompatible;
  vkGetDeviceAccelerationStructureCompatibilityKHR(
    device, &versionInfo , &isCompatible);
```

若兼容性变量等于 #h(0pt, weak: true);VK\_ACCELERATION\_STRUCTURE\_COMPATIBILITY\_COMPATIBLE\_KHR#h(0pt, weak: true); 即兼容。反序列化时分配空间并上传数据,再分配至少原结构大小的结构,调用 #h(0pt, weak: true);vkCmdCopyMemoryToAccelerationStructureKHR#h(0pt, weak: true);();其 src.deviceAddress 指向设备上的序列化数据、dst 为目标结构、mode 为 #h(0pt, weak: true);VK\_COPY\_ACCELERATION\_STRUCTURE\_MODE\_DESERIALIZE\_KHR#h(0pt, weak: true);。

#heading(level: 2)[描述符集布局与管线布局]
回忆 Vulkan 中着色器通过描述符访问资源,描述符包含在从描述符池分配的描述符集中。描述符集布局类似函数签名,说明管线可通过描述符绑定访问哪些类型的描述符;管线使用管线布局,其中包含描述符集布局与推送常量范围。

#fig([图 16-6], [《雷神之锤 II RTX》中展示的 Vulkan 光线追踪。], image("../figures/ch16_fig06.png", width: 11.98cm))
Vulkan 光线追踪引入若干新着色器阶段,例如在让描述符绑定与推送常量对这些阶段可见时使用。新阶段标志有:#h(0pt, weak: true);VK\_SHADER\_STAGE\_RAYGEN\_BIT\_KHR#h(0pt, weak: true);(光线生成)、#h(0pt, weak: true);VK\_SHADER\_STAGE\_ANY\_HIT\_BIT\_KHR#h(0pt, weak: true);(任意命中)、#h(0pt, weak: true);VK\_SHADER\_STAGE\_CLOSEST\_HIT\_BIT\_KHR#h(0pt, weak: true);(最近命中)、#h(0pt, weak: true);VK\_SHADER\_STAGE\_MISS\_BIT\_KHR#h(0pt, weak: true);(未命中)、#h(0pt, weak: true);VK\_SHADER\_STAGE\_INTERSECTION\_BIT\_KHR#h(0pt, weak: true);(相交)、#h(0pt, weak: true);VK\_SHADER\_STAGE\_CALLABLE\_BIT\_KHR#h(0pt, weak: true);(可调用)。此外还引入顶层加速结构的新描述符类型 #h(0pt, weak: true);VK\_DESCRIPTOR\_TYPE\_ACCELERATION\_STRUCTURE\_KHR#h(0pt, weak: true);。清单 16-26 创建含三个存储缓冲与一个 TLAS 的描述符集布局,及容纳一个该布局描述符集的描述符池;生成管线布局与分配描述符集与无光线追踪的 Vulkan 相同。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-26　创建含光线追踪的 Vulkan 描述符集布局与描述符池。]
```

```
#note([着色器与对象。])
```
```
#heading(level: 3)[16.8.3　着色器编译]
Vulkan 中着色器包含在 SPIR-V 着色器模块中,一个模块可能含多个着色器入口点。SPIR-V 是

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-27　从 SPIR-V 字节码创建 Vulkan 着色器模块。]
```
    const size_t spirvSize = ...; // Length of SPIR-V bytecode in bytes
    const uint32_t* spirvData = ...; // Pointer to SPIR-V data from file

    VkShaderModuleCreateInfo createInfo {
       VK_STRUCTURE_TYPE_SHADER_MODULE_CREATE_INFO};
    createInfo.codeSize = spirvSize;
    createInfo.pCode = spirvData;

    NVVK_CHECK(vkCreateShaderModule(
     device, &createInfo, nullptr, &aoRgen));
```
中间表示格式,可由多种方式生成:GLSL 代码经 #h(0pt, weak: true);glslangValidator#h(0pt, weak: true); 独立进程或 shaderc 库;HLSL 代码经微软 DirectX Shader Compiler(DXC);C++ 代码经 Circle C++;Rust 代码经 rust-gpu。例如将含 GLSL 光线生成着色器的 ao.rgen 转为 ao.rgen.spv,可调用:

```
    glslangValidator --target-env vulkan1.2 -o ao.rgen.spv ao.rgen
```
此处 #h(0pt, weak: true);glslangValidator#h(0pt, weak: true); 由 .rgen 扩展名判定其为光线生成着色器,也可用 -S 标志指定。GLSL 文件只能有一个名为 main 的入口点,而 SPIR-V 模块入口点可重命名、可链接、其他语言也无此限制。光线追踪着色器阶段用与其他阶段相同的接口指定。SPIR-V 二进制块可按清单 16-27 创建 VkShaderModule。

#heading(level: 2)[16.9　创建 Vulkan 光线追踪管线]
前面介绍了 Vulkan 光线追踪管线的着色阶段,但它们只是管线的一部分。光线追踪管线

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-28　创建 VkPipelineShaderStageCreateInfo 表,使用三个着色器模块并分别指向 RayGen()、Miss() 与 CHS() 入口。]
```
shader modules and points to the RayGen() entry point of the first shader module, the Miss()
entry point of the second shader module, and the CHS() entry point of the third shader module.
  std::array<VkPipelineShaderStageCreateInfo , NumRtShaderStages > pssci{};

  pssci[RayGenIndex].sType =
      VK_STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_CREATE_INFO;
  pssci[RayGenIndex].module = primaryRayGenShader;
  pssci[RayGenIndex].pName = "RayGen";
  pssci[RayGenIndex].stage = VK_SHADER_STAGE_RAYGEN_BIT_KHR;

  pssci[MissIndex].sType =
      VK_STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_CREATE_INFO;
  pssci[MissIndex].module = missShader;
  pssci[MissIndex].pName = "Miss";
  pssci[MissIndex].stage = VK_SHADER_STAGE_MISS_BIT_KHR;

  pssci[ClosestHitIndex].sType =
      VK_STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_CREATE_INFO;
  pssci[ClosestHitIndex].module = closestHitShader;
  pssci[ClosestHitIndex].pName = "CHS";
```
还包括固定功能遍历阶段与管线布局。本节展示如何配置着色器与管线其余部分以创建 Vulkan 光线追踪管线对象。光线追踪管线对象是光线生成、相交、最近命中、任意命中与未命中着色器的可能很大的集合,加上一整套光线追踪专用参数;它们是图形与计算管线对象在光线追踪中的对应物,向运行时提供执行管线所需的全部着色器与配置。创建步骤:1. 加载并编译着色器为 VkShaderModule;2. 把着色器入口聚合为 #h(0pt, weak: true);VkPipelineStageCreateInfo#h(0pt, weak: true); 数组;3. 创建 #h(0pt, weak: true);VkRayTracingShaderGroupCreateInfoKHR#h(0pt, weak: true); 数组,最终用于填充着色器绑定表;4. 用这两个数组与管线布局通过 #h(0pt, weak: true);vkCreateRayTracingPipelinesKHR#h(0pt, weak: true);() 创建光线追踪管线。着色器编译代码见上节,清单 16-28 展示入口聚合。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-29　枚举着色器组数组元素,其中包含一个光线生成组]
```

```
#note([一个光线生成组、一个未命中组、一个命中组;生成组列出光线生成阶段索引;未命中组列出未命中阶段索引;命中组列出最近命中阶段索引,不使用任意命中或相交着色器。])
```
```
该数组描述着色阶段,后面用于填充 #h(0pt, weak: true);VkRayTracingPipelineCreateInfoKHR#h(0pt, weak: true);。接着填充 #h(0pt, weak: true);VkRayTracingShaderGroupCreateInfoKHR#h(0pt, weak: true); 数组(清单 16-29)描述着色器组。最后把两个数组及附加参数(若做递归光线追踪,注意 #h(0pt, weak: true);maxRecursionDepth#h(0pt, weak: true);)填入 #h(0pt, weak: true);VkRayTracingPipelineCreateInfoKHR#h(0pt, weak: true);,调用 #h(0pt, weak: true);vkCreateRayTracingPipelinesKHR#h(0pt, weak: true);() 创建管线(清单 16-30)。创建后可绑定管线对象并开始分发射线,但还需先了解着色器绑定表。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-30　创建光线追踪管线。]
```
  VkRayTracingPipelineCreateInfoKHR rtpci {
      VK_STRUCTURE_TYPE_RAY_TRACING_PIPELINE_CREATE_INFO_KHR};
  rtpci.stageCount = uint32_t(pssci.size());
  rtpci.pStages = pssci.data();
  rtpci.groupCount = uint32_t(rtsgci.size());
  rtpci.pGroups = rtsgci.data();
  rtpci.maxRecursionDepth= 1;
  rtpci.libraries.sType = VK_STRUCTURE_TYPE_PIPELINE_LIBRARY_CREATE_INFO_KHR;
  rtpci.layout = pipelineLayout;

  NVVK_CHECK(vkCreateRayTracingPipelinesKHR(
    device, // The VkDevice
    VK_NULL_HANDLE , // Don't request deferral
    1, &rtpci, // Array of structures
    nullptr, // Default host allocator
    &rtPipeline)); // Output VkPipelines
```
#fig([图 16-7], [《德军总部:新血脉》中的 Vulkan 光线追踪。], image("../figures/ch16_fig07.png", width: 11.98cm))
#heading(level: 2)[16.10　着色器绑定表]
最后尚未详述的核心概念是着色器绑定表(SBT)。它指定当射线与特定几何实例相交时执行哪些着色器以及在这些条件下使用哪些资源,在 16.2 节中作为着色器引用数组及交错的逐对象数据被引入,定义

#fig([图 16-8], [着色器绑定表示例。], image("../figures/ch16_fig08.png", width: 12.47cm))
光线追踪着色器(或管线)、各自资源与场景几何之间的关系。典型场景中对象使用多种着色器、材质与资源;由于射线可能与场景中任意对象相交,所有着色器与材质数据都必须能从 SBT 访问,这显著区别于按材质排序提交绘制调用的光栅图形管线与工作流。本节简要介绍 Vulkan 光线追踪中的 SBT,更全面讨论见第 15 章。Vulkan 中 SBT 是一个 VkBuffer,包含一组记录,由着色器句柄后跟内联应用定义数据组成,这里称为着色器记录。记录共享相同步长,必须足够容纳最大着色器资源集。着色器句柄决定给定记录运行哪些着色器,应用定义数据以着色器存储缓冲对象(HLSL)或 shaderRecordEXT 缓冲块(GLSL)提供给着色器。函数调用参数、着色器管线与加速结构共同决定在何种情形使用哪条记录。应用数据常含资源索引、缓冲设备地址与数值常量。图 16-8 示例 SBT 含四条记录:一条光线生成、一条未命中、两个命中组;命中组对应场景中不同着色信息的对象,由最近命中着色器与可选的相交和任意命中着色器组成。该 SBT 虽可用,但比实际应用简单。SBT 是实时光线追踪最复杂的部分之一,开发者常

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-31　计算 SBT 的有效大小与步长。]
```
  // The number of groups
  auto groupCount = uint32_t(rayTracingShaderGroupCreateInfo.size());
  // The size of a program identifier
  uint32_t groupHandleSize = rtPipelineProperties.shaderGroupHandleSize;

  // Compute the actual size needed per SBT entry by rounding up to the
  // alignment needed. Nvh::align_up(a,b) rounds a up to a multiple of b.
  uint32_t groupSizeAligned = nvh::align_up(groupHandleSize ,
      rtPipelineProperties.shaderGroupBaseAlignment);

  // Bytes needed for the SBT
  uint32_t sbtSize = groupCount * groupSizeAligned;
```
API 用下列公式基于函数参数与加速结构数据计算 SBT 中命中组记录地址,BLAS 与 TLAS 都会影响计算,函数参数可来自主机或着色器:

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-32　从光线追踪管线获取着色器句柄并写入 SBT。]
```
    // Fetch all the shader handles used in the pipeline.
    // This is opaque data, so we store it in a vector of bytes.
    std::vector<uint8_t> shaderHandleStorage(sbtSize);
    NVVK_CHECK(vkGetRayTracingShaderGroupHandlesKHR(
     device, // The device
     rtPipeline, // The ray tracing pipeline
     0, // Index of the group to start from
     groupCount, // The number of groups
     sbtSize, // Size of the output buffer in bytes
     shaderHandleStorage.data()); // The output buffer

    // Allocate a buffer for storing the SBT.
    rtSBTBuffer = allocator.createBuffer(
     sbtSize,
     VK_BUFFER_USAGE_TRANSFER_SRC_BIT
       | VK_BUFFER_USAGE_SHADER_DEVICE_ADDRESS_BIT
       | VK_BUFFER_USAGE_SHADER_BINDING_TABLE_BIT_KHR ,
     VK_MEMORY_PROPERTY_HOST_VISIBLE_BIT
       | VK_MEMORY_PROPERTY_HOST_COHERENT_BIT);

    // Map the SBT buffer and write in the handles.
    void* mapped = allocator.map(rtSBTBuffer);
    auto* pData = reinterpret_cast <uint8_t*>(mapped);
    for(uint32_t g = 0; g < groupCount; g++)
    {
     memcpy(pData,
       shaderHandleStorage.data() + g * groupHandleSize ,
       groupHandleSize);
     pData += groupSizeAligned;
    }
    allocator.unmap(rtSBTBuffer);
```
下一步获取管线中各着色器组的句柄,为 SBT 分配设备内存并把句柄复制进去(清单 16-32)。

关于 SBT 创建有几点注意:第一,SBT 中着色器类型没有顺序要求,光线生成、命中与未命中组可任意排列;其次,注意对齐:组句柄大小不保证等于着色器组对齐大小。使用 #h(0pt, weak: true);VkPhysicalDeviceRayTracingPipelinePropertiesKHR#h(0pt, weak: true); 中字段,SBT 对齐完整要求如下:

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-33　绑定光线追踪管线、描述符集与推送常量。]
```
  vkCmdBindPipeline(cmdBuffer,
    VK_PIPELINE_BIND_POINT_RAY_TRACING_KHR ,
    rtPipeline);

  vkCmdBindDescriptorSets(cmdBuffer,
    VK_PIPELINE_BIND_POINT_RAY_TRACING_KHR ,
    rtPipelineLayout , 0, 1, &rtDescriptorSet , 0, 0);

  vkCmdPushConstants(cmdBuffer, rtPipelineLayout ,
    VK_SHADER_STAGE_ALL , 0,
    sizeof(rtConstants), &rtConstants);
The Vulkan command to dispatch rays, vkCmdTraceRaysKHR(), requires a
```
#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [步长须大于 shaderGroupHandleSize(容纳组句柄);；步长必须是 shaderGroupHandleAlignment 的倍数;],
    [#text(fill: accent)[•]], [步长必须小于 maxShaderGroupStride;；每个 VkStridedDeviceAddressRegionKHR 区域首元素地址必须是 shaderGroupBaseAlignment 字节的倍数。],
  )
]
#heading(level: 2)[16.11　光线分发]
加速结构构建、着色器加载、光线追踪管线与着色器绑定表就绪后,应用即可分发射线:先绑定管线及所需描述符集与推送常量(清单 16-33,与前面示例略有不同)。

#h(0pt, weak: true);vkCmdTraceRaysKHR#h(0pt, weak: true);() 需要命令缓冲句柄、各着色器阶段类型对应的 SBT 区域与三维网格分发维度。每个区域通过填写 #h(0pt, weak: true);VkStridedBufferRegionKHR#h(0pt, weak: true); 并传指针指定(清单 16-34)。若支持间接分发,还可用 #h(0pt, weak: true);vkCmdTraceRaysIndirectKHR#h(0pt, weak: true);() 由设备指定分发大小。记得包含必要的同步(如管线屏障),示例见清单 16-35。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-34　指定跨步缓冲区域并分发射线。]
```
    VkStridedBufferRegionKHR rayGenRegion = {};
    rayGenRegion.buffer = shaderBindingTable;
    rayGenRegion.offset = shaderTableRecordSize * RayGenGroupIndex;
    rayGenRegion.size = rayTracingProperties.shaderGroupHandleSize;

    VkStridedBufferRegionKHR missRegion = {};
    missRegion.buffer = shaderBindingTable;
    missRegion.offset = shaderTableRecordSize * MissGroupIndex;
    missRegion.size = rayTracingProperties.shaderGroupHandleSize;

    VkStridedBufferRegionKHR hitRegion = {};
    hitRegion.buffer = shaderBindingTable;
    hitRegion.offset = shaderTableRecordSize * HitGroupIndex;
    hitRegion.size = shaderTableRecordSize * numHitRecords;
    hitRegion.stride = shaderTableRecordSize;

    VkStridedBufferRegionKHR callableRegion = {};

    vkCmdTraceRaysKHR(cmdBuffer,
     &rayGenRegion ,
     &missRegion,
     &hitRegion,
     &callableRegion ,
     width, height, 1);
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 16-35　在光线追踪管线着色器写入之间记录内存屏障]
```

```
#note([阶段与着色器从计算着色器管线阶段读取。])
```
```
#heading(level: 2)[16.12　其他资源]
Vulkan 光线追踪相对较新,但有大量资源可补充本章。Khronos 示例仓库 \[4\] 对初学者很友好;NVIDIA DesignWorks 示例 \[11\] 含不同复杂度示例 \[2, 6, 7\],有助于缓解从小例子进一步学习的陡峭曲线。还有开发者博客讨论最佳实践、避免

开发陷阱及借助工具简化开发调试 \[10, 13\]。研究 Falcor \[1\] 或更大游戏引擎等现有实现也很有启发,有助于规划新框架,这方面有很大的架构贡献空间。扩展知识的一个好方法是研究基础教程并为之添加阴影或反射等效果。开始时循序渐进可避免被主题固有复杂性淹没。最后,参与社区、补充 Vulkan 规范、提交 bug 等任何融入生态的方式都是学习并帮助他人学习的好途径。

#heading(level: 2)[16.13　结论]
Vulkan 结合光线追踪扩展为有抱负的程序员提供强大能力。本章介绍启动 Vulkan 光线追踪应用所需基础。即便精简到最小,Vulkan 光线追踪应用仍相当复杂;熟悉基础后,强烈建议开发者跟上 Vulkan API 与调试分析工具的最新进展。

#heading(level: 2)[致谢]
感谢 Martin-Karl Lefrançois 对示例的帮助,以及在 16.8.1 节构建原始加速结构创建代码;Mathias Heyer 与 Detlef Roettger 澄清了并行 BLAS 构建的可能性。

#heading(level: 2)[参考文献]
#refentry("[1]", [Benty, N., Yao, K.-H., Clarberg, P., Chen, L., Kallweit, S., Foley, T., Oakes, M., Lavelle, C., and Wyman, C. The Falcor real-time rendering framework. https:\/\/github.com\/NVIDIAGameWorks\/Falcor, Aug. 2020.])
#refentry("[2]", [Bickford, N. vk\_mini\_path\_tracer. https:\/\/github.com\/nvpro-samples\/vk\_mini\_path\_tracer, Dec. 14, 2020. Accessed May 26, 2021.])
#refentry("[3]", [Khronos Group. GLSL\_EXT\_ray\_tracing. https:\/\/github.com\/KhronosGroup\/GLSL\/blob\/ master\/extensions\/ext\/GLSL\_EXT\_ray\_tracing.txt, Nov. 20, 2020. Accessed Feb. 1, 2021.])
#refentry("[4]", [Khronos Group. Vulkan-samples. https:\/\/github.com\/KhronosGroup\/Vulkan-Samples. Accessed Feb. 1, 2021.])
#refentry("[5]", [Khronos Group. Vulkan specification. https:\/\/www.khronos.org\/registry\/vulkan\/specs\/1.2-extensions\/html\/vkspec.html. Accessed Feb. 1, 2021.])
#refentry("[6]", [Lefrançois, M.-K. OpenGL Interop—Raytracing. https:\/\/github.com\/nvpro-samples\/gl\_vk\_raytrace\_interop, Dec. 3, 2019. Accessed Feb. 1, 2021.])
#refentry("[7]", [Lefrançois, M.-K., Gautron, P., Bickford, N., and Akeley, D. NVIDIA Vulkan Ray Tracing tutorials. https:\/\/nvpro-samples.github.io\/vk\_raytracing\_tutorial\_KHR\/, Mar. 31, 2020. Accessed Feb. 1, 2021.])
#refentry("[8]", [LunarG. Vulkan. https:\/\/vulkan.lunarg.com\/. Accessed Feb. 23, 2021.])
#refentry("[9]", [Microsoft. DirectX shader compiler. https:\/\/github.com\/Microsoft\/DirectXShaderCompiler. Accessed Feb. 1, 2021.])
#refentry("[10]", [Mihut, A. Exploring ray tracing techniques in Wolfenstein: Youngblood. Khronos Group, https:\/\/www.khronos.org\/blog\/vulkan-ray-tracing-best-practices-for-hybrid- rendering, Nov. 23, 2020. Accessed May 26, 2021.])
#refentry("[11]", [NVIDIA. NVIDIA DesignWorks samples. https:\/\/github.com\/nvpro-samples. Accessed Feb. 23, 2021.])
#refentry("[12]", [NVIDIA. Nvpro-core. NVIDIA DesignWorks Samples, https:\/\/github.com\/nvpro-samples\/nvpro\_core. Accessed Feb. 23, 2021.])
#refentry("[13]", [Sjoholm, J. Best practices: Using NVIDIA RTX ray tracing. NVIDIA Developer Blog, https:\/\/developer.nvidia.com\/blog\/best-practices-using-nvidia-rtx-ray-tracing\/, Aug. 10, 2020. Accessed Feb. 23, 2021.])
#refentry("[14]", [Wächter, C. and Binder, N. A fast and robust method for avoiding self-intersection. In E. Haines and T. Akenine-Möller, editors, chapter 6, pages 77–85. Apress, 2019.])
#refentry("[15]", [Wyman, C. and Marrs, A. Introduction to DirectX Raytracing. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 3, pages 21–47. Apress, 2019.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
