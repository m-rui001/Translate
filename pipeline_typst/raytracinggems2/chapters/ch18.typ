// 第 18 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(18, [WebRays：Web 上的光线追踪])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Nick Vitsas、Anastasios Gkaravelis、Andreas A. Vasilakis、Georgios Papaioannou;雅典经济与商业大学、Phasmatic
]
#heading(level: 2)[摘要]
本章介绍 WebRays,一个面向万维网的 GPU 加速射线求交引擎,旨在为现代浏览器提供灵活易用、鲁棒高性能的射线求交测试编程接口。涵盖设计考量、最佳实践及若干光线追踪任务的用法示例。

#heading(level: 2)[18.1　引言]
传统上光线追踪用于高端桌面\/服务器上的制作与交互可视化渲染,依赖专用原生接近底层的库 \[2, 5\]。如今 Web 是最普及、协作、便捷、平台无关的视觉信息载体,只需联网设备上的浏览器即可,无需额外软件。Web 的潜力促使 Khronos 发布 WebGL 规范,标准化多数新消费设备与浏览器的图形加速能力,ThreeJS、BabylonJS 等框架应运而生 \[4\];但这些方案明确为光线追踪流行前的通用光栅图形设计,目前尚未暴露支持客户端 GPU 加速光线追踪的功能。

#fig([图 18-1], [用 WebRays 实现的单向路径追踪器渲染的航天站场景(追踪深度 4)。], image("../figures/ch18_fig01.png", width: 11.98cm))
WebRays 填补此空白,力求对底层图形(或计算)API 做尽量薄的抽象。沿用现代光追引擎设计,WebRays 提供易用且显式的 API,以轻量加速结构支持 Web 应用的射线\/三角形求交;它不打算实现特定图像合成管线,而是提供光追支持框架,既可作实现多种渲染管线\/算法的核心 API,也可作为补充工具与光栅图形方案和谐共存并增强之(图 18-1)。这通过与独立求交过程及标准着色器内单次光追函数调用的双向访问实现。API 原型已成功用于 Rayground 平台 \[7\]:Rayground 是开放跨平台在线集成开发沙盒与教育资源,用于快速原型与交互演示光追算法,提供类似标准 GPU 光追管线的编程体验,可在浏览器中自定义基本光追阶段。

#fig([图 18-2], [波前与巨核光线追踪概念模型。左:光线追踪由简单并行步骤组成;除求交外所有阶段均可在主机或设备侧执行。右:单一整体内核负责整个追踪过程。], image("../figures/ch18_fig02.png", width: 11.98cm))
本章介绍系统架构与编程接口设计,并以代码片段给出代表性示例。

#heading(level: 2)[18.2　框架架构]
支持射线求交加速的现代 API(如 DXR、OptiX \[2, 5\])向开发者提供显式控制,在资源管理与控制流上给予最大自由;WebRays 目标类似。

#heading(level: 3)[18.2.1　设计目标]
我们想把光追带进现代浏览器,无特定条件或例外、平台无关;力求独立于特定专门或低层图形 API。用户用不透明句柄引用引擎资源,内部存储类型信息只用于帮助实现最佳性能。WebRays 同时支持两种光追方式:；波前:批量追踪任意射线批次的简单通用执行模型。

#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [巨核:在 GPU 着色器内做光线追踪的编程接口。波前追踪把整个过程分为小离散阶段(对应特定内核),依次并行执行(图 18-2 左);],
  )
]
巨核方法只启动一个内核,求交、可见性、着色等都在其中完成(图 18-2 右),使用户代码贴近底层算法、对程序员友好,但现代流处理器上可能因执行路径与访问模式差异大而出现占用率与发散问题。两种方法设计考量不同,都需支持;WebRays 中完全由应用逻辑决定,也可结合。为此 API 提供 JavaScript 主机接口与后端着色语言(GLSL)设备接口;性能敏感部分用 C++ 写并编译为 WebAssembly。WebRays 不是独立图像合成管线,不引入特定着色模型与材质属性,不强制特定合成算法;也不写响应特定事件的内核,开发者可自建管线(需更多自写"胶水"代码)。有了通用完整的支持,甚至可在其上封装兼容流行光追框架的 API。它目前支持三角形图元。

#heading(level: 3)[18.2.2　主机侧 API]
JavaScript API 通过标准 Web 开发流程访问,用法类似多数射线求交引擎:用户提交三角形网格,在 CPU 上构建加速结构并上传 GPU 加速求交;API 在主机与设备侧用句柄引用这些结构。用户分配并填充适当格式的射线缓冲来"提交"射线求交,求交\/遮挡结果通过求交缓冲返回;分配由用户管理以完全控制 GPU 内存。为支持波前,主机 API 提供函数接收一批射线、并行求交并写入正确格式的缓冲;结果无需离开 GPU,可直接被着色器使用或读回 CPU。


#heading(level: 3)[18.2.3　设备侧 API]
设备侧 API 允许写巨核与混合渲染方案,最大挑战是灵活不侵入地提供几何数据与光追功能。与早期 OpenGL 类似,当前 Web 可编程图形管线以源码字符串配置着色器;WebRays 中构成设备侧求交 API 的着色器代码是引擎自动生成的字符串,开发者可通过 API 调用获取并前置到自己源码。该代码提供着色器内求交例程及访问相交对象几何属性的辅助函数。我们不想再加一层着色器抽象,以免不适合已有图形应用;所有调用与变量隔离在各自命名空间避免冲突。WebRays 为内部数据结构分配 GPU 资源,需绑定到用户程序;通常通过着色器绑定位置从主机传设备,API 提供函数返回绑定表(需绑定资源的名称、类型、值)。WebRays 当前基于 WebGL 2.0,下文涉及 WebGL 细节与最佳实践,熟悉任一 OpenGL 版本大有帮助。

#heading(level: 3)[18.2.4　引擎核心]
WebGL 2.0 设备侧计算用片元着色器实现;内存分配与共享须经标准纹理。WebRays 与应用间交换内存(如传射线缓冲求交并接收结果)用适当格式纹理,WebGL 2.0 多渲染目标支持使过程顺畅。求交引擎与应用通过操作同一 WebGL 上下文互通;WebRays 透明公开内存需求、布局与绑定以帮助管理 GPU 资源。这些决策使引擎与应用紧密配合,并让光线追踪资源始终驻留 GPU 以获得最大性能。


#heading(level: 3)[18.2.5　加速数据结构]
从外部源加载几何留给应用代码(类似现代 API \[2, 5\])。WebRays 针对三角形网格优化,这是三维模型最常见表示。API 支持两类加速数据结构(ADS):顶层(场景范围)加速结构 TLAS 与底层(逐对象)加速结构 BLAS。TLAS 可含一个或多个 BLAS;把同一 BLAS 以不同变换矩阵多次插入 TLAS 即可实例化。内部结构不向用户暴露,库内部为三角形数据分配\/释放 GPU 资源。我们采用包围体层次(BVH),在性能与构建成本间平衡已证明其价值;具体用宽 BVH \[8\] 的自定义变体,对非相干射线性能良好。

#heading(level: 2)[18.3　用 WEBRAYS 编程]
基本控制流:setup、init、update、execute,由执行模型与算法决定:；Setup:应用获取 WebRays 主机 API 函数句柄(18.3.1)。；Init:依据场景几何创建 ADS(18.3.2);波前求交还需分配并填充射线与求交缓冲(18.3.3)。

#fig([图 18-3], [上:波前与巨核光追的基本 WebRays 应用控制流,黑色为两管线共有步骤;下:WebRays API 暴露的基本函数摘要及其与各应用阶段的映射。], image("../figures/ch18_fig03.png", width: 11.98cm))
#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [Update:实际构建(或更新)ADS,同步 CPU 与 GPU 内存(18.3.2);巨核追踪需在编译前把动态生成的设备侧代码前置到用户片元着色器。；Execute:生成射线(18.3.4),在填充视口的矩形绘制通道(波前)或直接在用户片元着色器(巨核,18.3.6)中处理相交;结束后结果可在多通道中复用,循环此周期。],
  )
]
#heading(level: 3)[18.3.1　设置]
用户指定运行时启用 WebGL 的 canvas,API 通过单个 JS 文件加载:

```
    <body>
     <canvas id="canvas" width="640" height="480"></canvas>
    </body>
    <script src="webrays.js"></script>
```
设备侧渲染访问都经 WebGL,还需获取 WebGL 上下文:

```
    var gl = document.querySelector("#canvas").getContext("webgl2");
```
提供新建的 WebGL 上下文初始化求交引擎上下文:

```
  var wr = new WebRays.WebGLIntersectionEngine(gl);
```
此后可分别用 gl 与 wr 做光栅化与光线追踪。

#heading(level: 3)[18.3.2　填充加速数据结构]
追踪前先为网格几何构建 BLAS。以下假设网格已用外部库加载,其网格类提供顶点、法线、纹理坐标缓冲及步长:

```
  function build_blas_ads(mesh) {
    let blas = wr.CreateAds({ type: "BLAS" });
    let shape = wr.AddShape(blas,
                      mesh.vertex_data , mesh.vertex_stride ,
                      mesh.normal_data , mesh.normal_stride ,
                      mesh.uv_data , mesh.uv_stride,
                      mesh.face_data);
    return [blas, shape];
  }
```
每个顶点位置与法线为 float\[3\],纹理坐标对为 float\[2\];索引缓冲 API 期望 int\[4\],xyz 为各三角形顶点在属性缓冲中的偏移,w 为用户提供且求交时始终可用,可存材质索引、纹理索引等。blas 为不透明句柄,可传给主机\/设备 API。用户可向单个 BLAS 加多个形状;返回的 shape 句柄由引擎用于识别 BLAS 内的特定几何组。TLAS 创建类似,但用户通过句柄把现有 BLAS 实例加入 TLAS:

```
  let blases = [];
  let tlas = wr.CreateAds({ type: "TLAS" });
  for (mesh in meshes) {
     let [blas, shape] = build_blas_ads(mesh);
     let instance = wr.AddInstance(tlas, blas, mesh.transform);
     blases.push(blas);
  }
```
实例变换可稍后用返回的实例句柄更新:

```
    wr.UpdateInstance(tlas, instance, transform);
```
至此尚未向 GPU 提交任何几何资源,须调用以下函数提交并完成结构创建:

```
    let flags = wr.Update();
```
返回的 flags 表示设备侧访问代码字符串或绑定是否受更新影响;建议每帧调用,无实际更新时无额外成本,有重大变化时可据此响应。例如 flags 指示设备侧 API 变化时,应重新获取设备侧代码与绑定:

```
    let accessor_code = wr.GetSceneAccessorString();
    let bindings = wr.GetSceneAccessorBindings();
```
accessor 代码是普通字符串,编译前前置到用户着色器;绑定主要在渲染时程序调用阶段相关。

#heading(level: 3)[18.3.3　射线与求交缓冲]
WebRays 内部射线结构类似《光线追踪精粹》"什么是射线?"章 \[6\]。求交数据为紧缩表示,不打算让用户直接读取,但可传给着色器内 API 函数取相交属性;遮挡数据只表明射线自定义区间内是否找到几何对象。射线缓冲需两个 vec4 条目:vec4(origin,tmin) 与 vec4(direction,tmax)。求交与遮挡缓冲用整数缓冲。因光追常需高精度运算,API 提供辅助函数提示最佳存储与内部纹理格式:

```
  let dimensions = [width, height];
  let ray_req = wr.RayBufferRequirements(dimensions);
  let intersect_req = wr.IntersectionBufferRequirements(dimensions);
  let occlusion_req = wr.OcclusionBufferRequirements(dimensions);
  let origins = tex2d_alloc(ray_req);
  let directions = tex2d_alloc(ray_req);
  let intersections = tex2d_alloc(intersect_req);
  let occlusions = tex2d_alloc(occlusion_req);
```
前面代码分配两个 vec4 缓冲存射线信息、两个整数缓冲存求交与遮挡结果。返回的需求结构含缓冲类型、格式与尺寸;引擎支持一维\/二维缓冲,取决于传入数组维度;二维缓冲天然适合图像合成,例如 WebGL 实现中常见缓冲由适当格式二维纹理支持,tex2d\_alloc 即应用辅助函数。

#heading(level: 3)[18.3.4　射线生成]
射线缓冲可在主机 JS 代码或 GPU 着色器填充,依应用性能特性选择。最简单高效是用原生图形 API:WebGL 无计算着色器,故在匹配射线批大小的特定视口中用片元着色器绘制填充矩形的视口生成射线\/处理相交数据;虽可在主机用读像素操作填充并读回,但总在 GPU 做更好。例如 WebGL 中纹理支持的射线缓冲可作帧缓冲渲染目标,用片元着色器写射线属性:

```
  origin_OUT = vec4(origin, tmin);
  direction_OUT = vec4(direction, tmax);
```
新填充纹理可传给 WebRays 作射线缓冲,或供管线其他阶段使用。注意中间存储射线不是求交必需:用设备侧 API,可在单着色器内生成、求交并消费射线——典型用途是阴影射线(18.4.3),结果立即可用。


#heading(level: 3)[18.3.5　主机侧求交]
WebRays 提供主机侧求交与遮挡查询:求交返回最近命中信息(编码为 ivec4);遮挡查询用于二值可见性,因任意命中即终止而更快。

```
    let rays = [origins, directions];
    wr.QueryIntersection(ads, rays, intersections , dimensions);
    wr.QueryOcclusion (ads, rays, occlusions , dimensions);
```
API 期望的 ads 即加速结构创建时主机侧创建的句柄;origins 与 directions 为格式化并填充好的射线缓冲纹理,intersections 与 occlusions 为相应格式的求交缓冲纹理。

#heading(level: 3)[18.3.6　设备侧求交]
设备侧 API 支持着色器内求交查询及访问相交对象几何属性,提供 #h(0pt, weak: true);wr\_QueryIntersection#h(0pt, weak: true); 与 #h(0pt, weak: true);wr\_QueryOcclusion#h(0pt, weak: true); 两个变体,参数为已创建 ADS 的句柄;#h(0pt, weak: true);wr\_QueryOcclusion#h(0pt, weak: true); 返回可见性测试结果,#h(0pt, weak: true);wr\_QueryIntersection#h(0pt, weak: true); 返回编码于单个 ivec4 的最近交点,可传给其他访问函数取插值位置、法线、纹理参数、重心坐标等。以下实现基本光线投射渲染器的着色器演示用法:主射线命中可在着色器计算(第 8–10 行)或取自之前单独着色器调用(第 12 行);ads uniform 可视为单个 int,用适当 glUniform 传给着色器。


```
  uniform int ads;
  uniform sampler2D origins;
  uniform sampler2D directions;
  uniform isampler2D intersections;
  ...
  ivec2 coords = ivec2(gl_FragCoord.xy);
  // Case 1: Query primary ray intersections.
  vec4 origin = texelFetch(origins, coords, 0);
  vec4 direction = texelFetch(directions , coords, 0);
  ivec4 hit = wr_QueryIntersection(ads, origin, direction, tmax);
  // Case 2: Or obtain already calculated primary ray hits.
  ivec4 hit = texelFetch(intersections , coords, 0);
  ...
  // Miss
  if (!wr_IsValidIntersection(hit)) {
    color_OUT = ...
    return;
  }
  // Intersect
  ivec4 face = wr_GetFace(ads, hit);
  vec3 geom_normal = wr_GetGeomNormal(ads, hit);
  vec3 normal = wr_GetInterpolatedNormal(ads, hit);
  vec3 position = wr_GetInterpolatedPosition(ads, hit);
  ...
  // Shade intersected point
  color_OUT = ...
```
#heading(level: 2)[18.4　用例]
本节说明如何用 WebRays 实现若干基础与现代图像合成光追应用,展示其通用设计与高性能可用于纯光追(18.4.1、18.4.2)与混合渲染(18.4.3)。图 18-4 给出多设备实验计时,让读者感受预期性能。完整示例源码见本书配套仓库,从极简到中等复杂,帮助开发者入门;另简要介绍基于 WebRays 的交互式光追算法创作平台 Rayground(18.4.4)。

#fig([图 18-4], [多种桌面与笔记本 GPU 设备的预期性能。计时为各用例总帧时间(毫秒),含着色、求交与后处理;场景以原生 1024×768 渲染。], image("../figures/ch18_fig04.png", width: 11.98cm))
#align(center, image("../figures/ch18_eq05.png", width: 8.88cm))
#heading(level: 3)[18.4.1　环境光遮蔽]
环境光遮蔽是非物理精确光照技术,因相对简单高效在游戏业很流行。用光追可在法线周围半球随机采样着色点的可见性来估计。以下片元着色器演示 WebRays 可见性查询:sample\_count 为重要性采样方向数,dmax 为近场范围;着色点位置与法线来自 18.3.6 节光线投射示例,也可通过前向光栅化等其他方式得到。Fireplace 场景近场 1.5 m 的结果见图 18-5 左。

```
    ...
    float occlusion = 0.0;
    for (int s = 0; s < sample_count; s++) {
     vec3 direction = CosineSampleHemisphere(normal);
     bool occluded = wr_QueryOcclusion(ads, position, direction, dmax);
     occlusion += occluded ? 1.0 : 0.0;
    }
    occlusion /= float(sample_count);
    // Ambient lighting visualization
    color_OUT = vec4(vec3(1.0 - occlusion), 1.0);
```
#heading(level: 3)[18.4.2　路径追踪]
路径追踪用蒙特卡洛模拟估计渲染方程积分,是优雅的方法;支持并采样各类光传输路径,产生精确照片级图像。

#fig([图 18-5], [WebRays 中的蒙特卡洛积分。左:Fireplace 场景的光线追踪近场环境光遮蔽;中\/右:带下一事件估计的单向路径追踪器(追踪深度 4)用于 Fireplace(中)与 ToyCar 模型(右)。], image("../figures/ch18_fig06.png", width: 11.98cm))
用 WebRays 可按波前或巨核方式开发路径追踪器。因 WebGL 缺少无绑定资源,材质应打包进共享缓冲、纹理打包进图集以减少绑定。以下用波前方式实现带下一事件估计的单向路径追踪器:针孔相机生成射线,用相交图元的图元与材质 ID 解析交。

```
  [origins, dirs] = Generate(camera); // Get primary rays.
  while(depth < depthmax) {
    // Ray intersection test
    wr.QueryIntersection (ads, [origins, dirs], hits, dimensions);
    // Get new shadow and outgoing rays.
    [origins, occ_dirs, dirs] = ResolveIntersections(hits);
    // Shadow rays test
    wr.QueryOcclusion(ads, [origins, occ_dirs], occs, dimensions);
    // Compute local illumination.
    ResolveDirectIllumination(hits, occs);
    depth++; // Increase path length.
  }
```
#h(0pt, weak: true);ResolveIntersections#h(0pt, weak: true); 负责填充下一条出射射线缓冲与阴影射线缓冲;启动单个二维内核即可高效完成,用多渲染目标填充射线纹理缓冲:最后两张纹理对应阴影射线与离交出射射线,第一张纹理存两射线共同的起点。

```
  vec3 wo = -direction_IN.xyz;
  vec3 origin = wr_GetInterpolatedPosition(ads, hit);
  vec3 normal = wr_GetGeomNormal(ads, hit);
```
```
    float light_distance;
    vec3 shadow_ray, wi;
    LightSample(origin, /*out*/shadow_ray , /*out*/light_distance);
    BxDF_Sample(origin, wo, /*out*/wi, /*out*/scattering_pdf);

    direction_OUT = vec4(wi, tmax);
    shadow_direction_OUT = vec4(shadow_ray , light_distance - RAY_EPSILON);

    origin += normal * RAY_EPSILON;
    origin_OUT = vec4(origin, RAY_EPSILON);
```
执行后纹理分别传给 #h(0pt, weak: true);QueryIntersection#h(0pt, weak: true); 与 QueryOcclusion;#h(0pt, weak: true);ResolveDirectIllumination#h(0pt, weak: true); 依据遮挡结果与交点的 BxDF 计算直接光照。

```
    vec3 origin = wr_GetInterpolatedPosition(ads, hit);
    vec3 Li = LightEval(origin, light, wi, light_pdf, light_dis);
    ...
    vec3 Ld = vec3(0.0);
    int occlusion = texelFetch(occlusions , coords, 0).r;
    if(occlusion == 0) {
     vec3 BxDF = BxDF_Eval(origin, wo, wi);
     Ld += throughput * BxDF * NdL * Li / light_pdf;
    }
    color_OUT = vec4(Ld, 0.0);
```
图 18-1 与图 18-5 中\/右展示该高效路径追踪实现如何为室内外场景计算全局光照图像。

#heading(level: 3)[18.4.3　混合渲染]
Web 渲染通常用基于光栅化的延迟或前向着色管线;WebRays 让桌面与移动浏览器都可用光追,可替换或补充典型光栅管线的部分组件,提升图像质量。

#heading(level: 2)[环境光遮蔽]
实时应用中,静态场景可预计算环境光遮蔽,或用 G-buffer 屏幕空间信息实时计算近场环境光遮蔽;屏幕空间技术依赖视角,无法捕捉屏幕外或被其他几何遮挡对象的遮蔽。光追可计算准确环境光遮蔽而无这些缺点:着色点位置与法线可从 G-buffer 重建,再按 18.4.1 节估计。


#heading(level: 2)[阴影]
光追阴影边界准确锐利,可处理任意形状光源等复杂光照,优于实时图形常用的阴影贴图 \[1\]。混合渲染器中着色点位置可从 G-buffer 光栅化或深度预通道的深度缓冲重建,再向光源投射任意数量遮挡射线检查可见性。

```
  // Shadow ray computation
  vec3 origin = ReconstructPositionFromDepthBuffer();
  float distance;
  vec3 direction;
  LightSample(origin, /*out*/direction, /*out*/distance);
  // Shadow visibility test
  bool occluded = wr_QueryOcclusion(ads, origin, direction, distance);
  float visibility = occluded ? 0.0 : 1.0;
```
遮挡查询在首个图元相交处终止,很快;alpha 测试几何需更复杂命中内核考虑透明;通过对光源面积采样方向可轻松得到软阴影。图 18-6 左为远处光源对细几何产生的软阴影,中为带纹理面光源产生的彩色软阴影。

#heading(level: 2)[反射与折射]
反射与透射产生的复杂光路径很难用光栅管线计算,光追能鲁棒处理;混合管线中从深度缓冲重建位置,向材质属性定义的反射\/透射瓣内随机方向发射射线并追踪,对每个命中点求值着色再发射新射线,递归至基于所需光路数的最大深度 depthmax。

#fig([图 18-6], [WebRays 混合渲染。左中:Tree 与 Mosaic 场景的准确软阴影;右:Kitchen Table 场景捕获的反射与透射事件(追踪深度 6)。], image("../figures/ch18_fig07.png", width: 11.98cm))
以下代码在单着色器内递归,用着色器内 #h(0pt, weak: true);wr\_QueryIntersection#h(0pt, weak: true); 追踪射线,每个命中点求值并发射新射线,未命中则终止。结果见图 18-6 右。

```
    // Geometry information computation
    vec3 position = ReconstructPositionFromDepthBuffer();
    vec3 normal = ReconstructNormalFromGBuffer();
    BxDF bxdf = ReconstructMaterialFromGBuffer();
    vec3 wo = normalize(u_camera_pos - position);

    // Compute new ray based on the material.
    vec3 wi, throughput = vec3(1.0), color = vec3(0.0);
    Sample_bxdf(bxdf, normal, wo, /*out*/wi, /*out*/throughput);

    while(depth < depthmax) {
     ivec4 hit = wr_QueryIntersection(ads, position, wi, tmax);
     if (!wr_IsValidIntersection(hit)) { // Miss
       color += throughput * EvaluateEnvironmentalMap(wi);
       break;
     }
     else { // Surface hit
       position = wr_GetInterpolatedPosition(ads, hit);
       normal = wr_GetInterpolatedNormal(ads, hit);
       bxdf = GetMaterialFromIntersection(hit);
       wo = -wi;

       vec3 Ld = EvaluateDirectLight(position, normal, bxdf, wo);
       color += throughput * Ld;

       Sample_bxdf(bxdf, normal, wo, /*out*/wi, /*out*/throughput);
     }
     depth++;
    }
    color_OUT = color;
```
#fig([图 18-7], [左:Rayground 界面,含预览窗口与着色器编辑器;右:该平台在线创建的两个代表性光追项目:Whitted 光线追踪与随机路径追踪。], image("../figures/ch18_fig08.png", width: 11.98cm))
#heading(level: 3)[18.4.4　光线追踪原型平台]
WebRays 部署于 Rayground 平台核心(https:\/\/www.rayground.com),提供便于快速原型光追算法的高层框架:暴露一个声明式阶段与四个可编程阶段。声明式阶段用户用简单形状图元与材质属性描述场景,场景提交 WebRays 构建并遍历加速结构;四个可编程阶段为标准 generate、hit、miss 与 post-process 事件。图形界面含预览窗口与着色器编辑器两部分,预览画布交互提供视觉反馈,用户实时修改源码(图 18-7)。

#heading(level: 2)[18.5　结论与未来工作]
我们介绍了 WebRays——能在 Web 上提供照片级三维图形的 GPU 加速射线求交框架。通用设计使其适应从简单求交查询到复杂可视化的广泛需求。当然,API 的底层性质需用户写不少样板代码;未来计划提供封装抽象 API,建模更受约束但流行的可编程光追管线;并关注 Web GPU 加速图形进展,计划在浏览器支持 WebGPU 后提供其后端实现,以标准方式普遍表达光追,惠及整个在线三维图形业。

#heading(level: 2)[致谢]
本工作由 Epic Games 的 Epic MegaGrants 资助。ToyCar 模型由 Guido Odendahl 创建,取自 Khronos Group 仓库;San Miguel(使用其 Tree 模型)与 Fireplace 场景取自 McGuire 计算机图形档案 \[3\];其余场景由作者创建。

#heading(level: 2)[参考文献]
#refentry("[1]", [Eisemann, E., Schwarz, M., Assarsson, U., and Wimmer, M. Real-Time Shadows. A K Peters\/CRC Press, 1st edition, 2011. DOI: 10.1201\/b11030.])
#refentry("[2]", [Haines, E. and Akenine-Möller, T. Ray Tracing Gems: High-Quality and Real-Time Rendering with DXR and Other APIs. Apress, 2019. DOI: 10.1007\/978-1-4842-4427-2.])
#refentry("[3]", [McGuire, M. Computer graphics archive. https:\/\/casual-effects.com\/data, 2017.])
#refentry("[4]", [Mwalongo, F., Krone, M., Reina, G., and Ertl, T. State-of-the-art report in Web-based visualization. Computer Graphics Forum, 35(3):553–575, 2016. DOI: 10.1111\/cgf.12929.])
#refentry("[5]", [Parker, S. G., Bigler, J., Dietrich, A., Friedrich, H., Hoberock, J., Luebke, D., McAllister, D., McGuire, M., Morley, K., Robison, A., and Stich, M. OptiX: A general purpose ray tracing engine. ACM Transations on Graphics, 29(4):66:1–66:13, July 2010. DOI: 10.1145\/1778765.1778803.])
#refentry("[6]", [Shirley, P., Wald, I., Akenine-Möller, T., and Haines, E. What is a ray? In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 15–19. Apress, 2019.])
#refentry("[7]", [Vitsas, N., Gkaravelis, A., Vasilakis, A.-A., Vardis, K., and Papaioannou, G. Rayground: An online educational tool for ray tracing. In Eurographics 2020—Education Papers, pages 1–8, 2020. DOI: 10.2312\/eged.20201027.])
#refentry("[8]", [Ylitie, H., Karras, T., and Laine, S. Efficient incoherent ray traversal on GPUs through compressed wide BVHs. In Proceedings of High Performance Graphics, HPG ’17, 4:1–4:13, 2017. DOI: 10.1145\/3105762.3105773.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
